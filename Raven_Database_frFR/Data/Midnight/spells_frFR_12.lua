local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Cosmetic - Pest Remover Fireball Always misses"] = {
271576,
},
["Poudre noire spéciale"] = {
271583,
},
["Faire Allez, Loh !"] = {
271587,
273013,
273014,
273015,
273016,
273017,
276195,
},
["Invocation de Loh"] = {
271589,
},
["Queue for Islands (Heroic Difficulty)"] = {
271591,
271592,
},
["Queue for Islands (Mythic Difficulty)"] = {
271593,
271594,
},
["Send Event - Quests Accepted - Shealds"] = {
271597,
},
["Golden Serpent Emerge State"] = {
271598,
},
["Disparition de Loh"] = {
271599,
279626,
},
["Avancer"] = {
271600,
272080,
},
["Tourner à droite de 30°"] = {
271603,
},
["Tourner à gauche de 30°"] = {
271604,
},
["Tourner à droite de 45°"] = {
271606,
},
["Tourner à gauche de 45°"] = {
271607,
},
["Parchemin de déflagration"] = {
271608,
271781,
271938,
292149,
},
["Éruption tentaculaire"] = {
271609,
},
["Invocation de combattant kultirassien"] = {
271610,
},
["Allez, Loh !"] = {
271611,
271760,
},
["Credit - Northern Effigy"] = {
271619,
},
["Petite propagation de feu"] = {
271621,
},
["Propagation de feu verticale"] = {
271622,
},
["Propagation de feu moyenne"] = {
271623,
},
["Dessiner"] = {
271626,
271630,
284630,
},
["Boîte à musique de dame Malvoie"] = {
271631,
271683,
},
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Invocation d’élémentaires de givre"] = {
271637,
271638,
271641,
271643,
271644,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Sombre révélation"] = {
271640,
271684,
271967,
271968,
273365,
273435,
273437,
273438,
1298304,
1298317,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
},
["Chien du magma sombrefer"] = {
271646,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["World - Meteor Soaked Visual (Self, Until Cancelled)"] = {
271651,
},
["Ne me ciblez pas"] = {
271653,
},
["Mort de la gueule de Shul-Nagruth"] = {
271654,
},
["Flotteur gangrené"] = {
271655,
},
["Pêche de l’Outreterre"] = {
271656,
271657,
},
["Pêche du Norfendre"] = {
271658,
271659,
},
["Pêche de Cataclysm"] = {
271660,
271661,
},
["Pêche de Pandarie"] = {
271662,
271663,
},
["Crabe"] = {
271666,
},
["Banc de poisson"] = {
271667,
},
["Accord cacophonique"] = {
271671,
},
["Pêche de Legion"] = {
271672,
271673,
},
["Objectif"] = {
271674,
276663,
276664,
292001,
},
["Pêche de Kul Tiras"] = {
271675,
271719,
},
["Pêche de Zandalar"] = {
271677,
271720,
},
["Sainte Lumière"] = {
271678,
271679,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Accord harmonieux"] = {
271682,
},
["Dummy Aura: Tall Vertical Fire"] = {
271687,
},
["Doublon de marin"] = {
271688,
},
["Dummy Aura: Smoke Plume 2x"] = {
271690,
},
["Requin"] = {
271697,
},
["Échec - Réinitialisation de la position"] = {
271699,
},
["Goudron en feu"] = {
271703,
},
["Chevaucher le cheval de bois"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Vaudou sombre"] = {
271712,
},
["Heurt élémentaire"] = {
271713,
},
["Expulsion volatile"] = {
271715,
271716,
},
["Jaina Talking Head"] = {
271717,
271718,
},
["Dissolve In"] = {
271721,
},
["Accélération de la monture de Razzbam"] = {
271722,
},
["Attaque de joute"] = {
271723,
},
["Déracinement d’un arbrisseau"] = {
271725,
},
["Déracinement d’arbrisseau réussi"] = {
271727,
},
["Récupérer le broyeur"] = {
271728,
271729,
271864,
271885,
},
["Crissements de pneu"] = {
271730,
407831,
407837,
407840,
},
["Pousser l’objet"] = {
271733,
},
["Geyser de naphte"] = {
271735,
},
["Conversation: Nisha Arrives"] = {
271736,
},
["Réquisition d’une machine de guerre"] = {
271738,
},
["Dire à Zallestrasza de se transformer"] = {
271739,
},
["Ping Dragon for Ride"] = {
271742,
},
["Brennadam Square Tank Phasing"] = {
271745,
},
["Explosion d’azérite"] = {
271748,
271751,
271753,
283718,
},
["Return Home END Aura"] = {
271750,
},
["Frappe d’altitude"] = {
271754,
},
["Choper le butin"] = {
271755,
},
["Essence de maître de vol"] = {
271756,
},
["Souffle d’azérite"] = {
271757,
},
["Recharge du laser"] = {
271758,
},
["Réserves de roquettes"] = {
271761,
},
["Crachat de ruminant"] = {
271762,
275611,
},
["Crocs de givre"] = {
271765,
},
["Caisse"] = {
271767,
271773,
},
["Barre d’énergie de colère"] = {
271771,
271775,
},
["Choc d’azérite"] = {
271779,
275456,
},
["Factionnaire"] = {
271783,
298200,
},
["Lancer de pièces"] = {
271784,
271785,
271796,
1217286,
},
["Protection de factionnaire"] = {
271789,
},
["Invocation de l’esprit de Zalazane"] = {
271791,
271792,
},
["Grenade percutante"] = {
271793,
271794,
},
["Glaive de Vol’jin"] = {
271795,
275713,
},
["Réparation sur le terrain"] = {
271797,
271800,
},
["Clic"] = {
271798,
311324,
},
["Clac"] = {
271799,
},
["Fonte du foudrargent"] = {
271802,
},
["Balayage de Rez’okun"] = {
271804,
271805,
},
["Couteaux expéditifs"] = {
271806,
},
["Arranger le plateau de jeu"] = {
271807,
},
["Crescendo éploré"] = {
271808,
},
["Traitement"] = {
271809,
354278,
},
["Hymne d’espérance"] = {
271810,
},
["Déflagration de sirène"] = {
271812,
},
["Infusion d’ombre"] = {
271814,
308083,
440626,
1277554,
1293968,
1298490,
},
["Faire le plein"] = {
271819,
},
["Grosse épée"] = {
271821,
},
["Action 4"] = {
271825,
},
["Action 5"] = {
271826,
},
["Rengainer"] = {
271827,
},
["Choix : Zuldazar"] = {
271828,
},
["Choix : Vol’dun"] = {
271829,
},
["Choix : Nazmir"] = {
271830,
},
["Flétri"] = {
271835,
},
["Sauter du bateau"] = {
271838,
273578,
273581,
},
["Décoction toxique"] = {
271845,
271846,
271849,
},
["Jus de liane épineuse"] = {
271847,
},
["Return Home Remove END Aura"] = {
271848,
},
["Credit - Ferry Taken"] = {
271850,
},
["Summon Ai'twen, Exit End"] = {
271853,
},
["Payer pour gagner"] = {
271859,
271867,
},
["Vents de l’ombre"] = {
271868,
271869,
},
["Malédiction du Dominus"] = {
271870,
},
["Bénir les lingots de foudrargent"] = {
271871,
274894,
},
["Aura d’esprit d’os"] = {
271872,
},
["Aimant en fer à cheval"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217533,
1217551,
},
["Barrage abyssal"] = {
271887,
271888,
271891,
},
["Sang statique"] = {
271890,
271894,
271895,
272582,
},
["Terminer l’escorte"] = {
271892,
},
["Cosmetic - SitGround + UseStanding (Sethrak Crystal) Breakable"] = {
271897,
},
["Send Event - Quests Accepted - Maokka"] = {
271900,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab)"] = {
271901,
},
["Provoquer la cible de Talanji"] = {
271908,
},
["Provoquer la cible de Thalyssra"] = {
271909,
},
["Provoquer la cible de Rokhan"] = {
271910,
},
["Provoquer la cible de Sansa"] = {
271911,
},
["Provoquer la cible de Nathanos"] = {
271912,
},
["Provoquer la cible de Malcom"] = {
271913,
},
["Nova de tonnerre"] = {
271914,
},
["Téléportation : Ulterres"] = {
271921,
1285987,
},
["Canon d’azérite"] = {
271925,
273378,
277750,
277751,
277752,
282689,
284398,
284576,
284577,
286915,
286916,
286917,
304188,
304191,
304200,
},
["Fin glaciale"] = {
271927,
},
["Witch Power FX"] = {
271928,
},
["Dummy Frost Aura"] = {
271929,
},
["Autodestruction armée"] = {
271932,
},
["War Machine Cleanup"] = {
271935,
},
["Pousser la plaque d’identification"] = {
271937,
},
["Tête de pont"] = {
271940,
292060,
},
["Fin"] = {
271942,
293630,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Invocation de sac au trésor"] = {
271947,
},
["Kill Player VO"] = {
271949,
271950,
},
["Embuscade - Rexxar"] = {
271951,
},
["Defeated VO"] = {
271957,
},
["Marquer la cible du canon"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Dreadbite Cover Spell"] = {
271970,
},
["Apparition de tortues"] = {
271972,
292075,
},
["Volonté de Rezan"] = {
271975,
271976,
},
["Apparition d’oiseaux"] = {
271980,
},
["Volonté de la reine banshee"] = {
271981,
271982,
},
["Inverser le temps"] = {
271984,
},
["Journal de pêche"] = {
271990,
},
["Invocation d’enfant vulpérin (rose)"] = {
271995,
},
["Invocation d’enfant vulpérin (rouge)"] = {
271996,
},
["Invocation d’enfant vulpérin (orange)"] = {
271997,
},
["Invocation d’enfant vulpérin (blanc)"] = {
271998,
},
["Dévorer la tortue"] = {
272003,
272050,
292201,
292277,
292850,
},
["Fureur des Vulpérins"] = {
272007,
},
["Spawn Crabs"] = {
272010,
},
["Crocs de démon"] = {
272013,
},
["Nappe de ténèbres"] = {
272014,
272015,
272024,
273360,
273361,
1309385,
},
["Absorption par les ténèbres"] = {
272018,
274387,
},
["lnvocation de sac au trésor - Activation"] = {
272020,
},
["Corruptor's Pact Previs and Whisper"] = {
272023,
},
["Send Event - Vorrik Runs to Rakjan Peak"] = {
272029,
},
["8.0 Town Crier - Just Scroll"] = {
272039,
},
["Post Boss 3 Cinematic"] = {
272049,
},
["Check if quests have all been accepted"] = {
272051,
},
["Ankunda's Bite Charging 1"] = {
272052,
},
["Ankunda's Bite Charging 2"] = {
272053,
},
["Serpent"] = {
272054,
272070,
272085,
272086,
},
["Bésicles synthétiques AZ3-R1-T3"] = {
272056,
272057,
272058,
},
["Lunettes à engrenages AZ3-R1-T3"] = {
272059,
272060,
272061,
},
["Verres bifocaux bioniques AZ3-R1-T3"] = {
272062,
272063,
272064,
},
["Binocles orthogonaux AZ3-R1-T3"] = {
272065,
272066,
272067,
},
["Rugissement de Rezan"] = {
272071,
},
["Void Wail Previs"] = {
272074,
},
["Moving"] = {
272075,
},
["Coin Missile 1"] = {
272078,
},
["Drunk Cosmetic"] = {
272079,
},
["Se déplacer à gauche"] = {
272081,
},
["Se déplacer à droite"] = {
272082,
},
["Se déplacer"] = {
272083,
272096,
},
["Bannière bénie"] = {
272084,
272099,
},
["Synergistic Growth"] = {
272087,
},
["S’équiper du heaume"] = {
272088,
},
["Coup assommant"] = {
272098,
},
["Carrying Lumber"] = {
272105,
},
["Invocation de Neunœil"] = {
272108,
272194,
},
["Rayon d’oblitération"] = {
272109,
272110,
272115,
274113,
279887,
279896,
280935,
},
["Send Event - Quests Completed - Moxie"] = {
272112,
},
["Libération de l’âme perdue"] = {
272116,
},
["Faveur de Gonk"] = {
272118,
277236,
},
["Faveur de Pa’ku"] = {
272119,
277124,
285976,
},
["Bénédiction de la bannière"] = {
272120,
},
["Faveur d’Akunda"] = {
272121,
277146,
},
["Faveur de Kimbul"] = {
272123,
277163,
285978,
},
["Fruit du dragon"] = {
272124,
},
["Atténuateur d’intrusion magique"] = {
272126,
280732,
280733,
280734,
},
["Faveur de Krag’wa"] = {
272128,
277119,
278297,
285979,
},
["Partir pour Lordaeron"] = {
272129,
272130,
},
["Espace"] = {
272134,
},
["Game Object Position Finder"] = {
272135,
},
["Volée de fer"] = {
272136,
272140,
272168,
272231,
272232,
272236,
272252,
277429,
277432,
277434,
277435,
277436,
277437,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Activer les œufs mythiques"] = {
272139,
},
["Vision voilée"] = {
272145,
},
["Despawn Brother Alen"] = {
272152,
},
["AI Cast - Drain Power"] = {
272153,
},
["Send Event: Start Boss Fight"] = {
272154,
272155,
},
["Credit Dummy"] = {
272169,
},
["Multi-lation"] = {
272172,
},
["Saut avec glissade"] = {
272173,
},
["Sphère d’oubli"] = {
272177,
272394,
272404,
272407,
272409,
284944,
435313,
435314,
435854,
435874,
436724,
},
["Paré au combat"] = {
272184,
},
["La voie, elle est libre"] = {
272185,
},
["Jaillissement d’azérite"] = {
272190,
272191,
274310,
277317,
277345,
285237,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Assaut d’ombre"] = {
272196,
272197,
452988,
},
["Invocation de fantôme vengeur"] = {
272201,
},
["Investigation Target Visual"] = {
272204,
272217,
272218,
},
["Investigation Target Mirror Image"] = {
272206,
272208,
272210,
272219,
272220,
272221,
272222,
},
["Tubercule attirant"] = {
272207,
},
["Déracinement de turbercule réussi"] = {
272209,
},
["Tubercule douteux"] = {
272211,
},
["Farmhand Ping"] = {
272223,
},
["AI Cast - Unlocking Cage"] = {
272224,
},
["Déverrouiller"] = {
272225,
352846,
363810,
},
["Protection du nid"] = {
272235,
},
["Gueule des profondeurs"] = {
272243,
},
["S’échouer"] = {
272245,
},
["Invocation d’âme instable"] = {
272247,
},
["Âme instable"] = {
272248,
318893,
318894,
339639,
1249198,
1281512,
},
["Crocs déferlants"] = {
272249,
},
["Agitation de la terre"] = {
272250,
272255,
},
["Téléportation : Atal’Dazar"] = {
272256,
},
["Rancune naine"] = {
272259,
},
["Téléportation : Repos des rois"] = {
272261,
1289778,
},
["Téléportation : Port-Liberté"] = {
272262,
},
["Téléportation : sanctuaire des Tempêtes"] = {
272263,
},
["Téléportation : siège de Boralus"] = {
272264,
272265,
},
["Fureur de la mère de la guerre"] = {
272266,
},
["Téléportation : temple de Sephraliss"] = {
272267,
1289782,
},
["Téléportation : Le Filon"] = {
272268,
},
["Téléportation : tréfonds Putrides"] = {
272269,
},
["Téléportation : Tol Dagor"] = {
272270,
},
["Téléportation : manoir Malvoie"] = {
272271,
},
["Peau des tempêtes durcie"] = {
272278,
},
["Téléportation : Uldir"] = {
272280,
},
["Écrasement sombre"] = {
272283,
},
["Sortir du canon"] = {
272286,
},
["Souvenir non désiré"] = {
272287,
272371,
},
["Téléportation : D.A.M.E."] = {
272288,
},
["Téléportation : élémentaire de sang"] = {
272289,
},
["Téléportation : Zek’voz"] = {
272290,
},
["Téléportation : dévoreur fétide"] = {
272291,
},
["Téléportation : Zul"] = {
272292,
},
["Téléportation : Mythrax"] = {
272293,
},
["Téléportation : G’huun"] = {
272294,
},
["Prime traquée"] = {
272295,
272296,
},
["Cosmetic - Guard Stance while Walking"] = {
272298,
273268,
275258,
},
["Rakjan l’Indompté"] = {
272299,
273979,
},
["Retour au pic de Rakjan"] = {
272300,
273983,
280980,
},
["Lightning Bomb - NOT USED"] = {
272302,
},
["Charge de Vorrik"] = {
272305,
},
["Kill Credit: Burn Stockpiles"] = {
272306,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Sethrak Explosion (Final Barrier Death)"] = {
272308,
},
["Création d’objets"] = {
272309,
},
["Tête de Tongo"] = {
272310,
},
["Sceau du destin implacable"] = {
272311,
272314,
363804,
},
["Ire de Zul"] = {
272313,
363806,
},
["Ecluser la potion"] = {
272315,
},
["Téléportation vers la baie du Léviathan"] = {
272316,
},
["Dragon RP Flight Exclusion Aura"] = {
272317,
},
["Dragon RP Flight Exclusion Aura Cancel"] = {
272318,
},
["Send Event - Vorrik Gets Charged Up"] = {
272319,
},
["Kill Credit: Meijani Protected"] = {
272321,
},
["Conversation: Akunda's Blessing"] = {
272330,
},
["Annuler le portage"] = {
272334,
},
["Souvenir fracturé"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Expulsion d’azérite"] = {
272342,
},
["Morsure obscure"] = {
272345,
1222242,
1222341,
1227768,
},
["Tourment intérieur"] = {
272346,
314556,
},
["Ventilation d’azérite"] = {
272349,
272350,
},
["Poings du brise-siège"] = {
272353,
},
["Libération nocive"] = {
272355,
},
["Débris de gobeur de boue"] = {
272357,
},
["Mod Scale -23%"] = {
272359,
},
["Débordant de puissance"] = {
272360,
},
["Poussière de gobeur de boue"] = {
272362,
},
["Impact surpuissant de Vorrik"] = {
272363,
},
["Jet de poix"] = {
272364,
},
["Reconquête de l’âme"] = {
272365,
},
["Dire à Zallestrasza d’arrêter sa canalisation"] = {
272372,
},
["Jet de dague"] = {
272379,
},
["Ankunda's Bite Charging 0"] = {
272381,
},
["Dans la file d’attente"] = {
272386,
},
["Tient un canon"] = {
272389,
},
["Invocation de croggs de guerre"] = {
272390,
272391,
},
["Appel de croggs de guerre"] = {
272392,
},
["Val Oublié"] = {
272395,
},
["Kill Credit: Jamil"] = {
272400,
},
["Kill Credit: Jol"] = {
272401,
},
["Jet à ricochets"] = {
272402,
},
["Ombre de Bwonsamdi"] = {
272403,
},
["Reformation"] = {
272406,
272408,
},
["Harpon traîneur"] = {
272412,
272413,
272416,
},
["Akunda's Bite Spawn Dummy Visual"] = {
272414,
},
["Despawn Bwonsamdi and Torga Summons"] = {
272417,
272833,
},
["Téléportation vers le sommet de l’ascenseur"] = {
272419,
281598,
284953,
},
["Marquage d’artillerie"] = {
272421,
272422,
272425,
272426,
304913,
471578,
471579,
471580,
},
["Invocation de la Ligue d’Arathor"] = {
272423,
272424,
},
["Kill Credit Bot Buster Bomb"] = {
272429,
},
["Orbe - Victime"] = {
272431,
},
["Assaut d’en haut"] = {
272432,
403573,
403612,
403734,
403787,
},
["Morsure gangrenée"] = {
272435,
},
["Lame déchiqueteuse"] = {
272437,
272444,
},
["Morsure aux cent visages"] = {
272439,
},
["Satin des abysses brodé"] = {
272440,
},
["Lancer l’oignon"] = {
272442,
},
["Invocation des donneurs de quête"] = {
272448,
},
["Lames conductrices"] = {
272452,
272453,
272454,
272455,
},
["Crever le ciel"] = {
272458,
},
["Goal (Kelp)"] = {
272459,
},
["Uppercut osseux"] = {
272461,
},
["Sables de dissimulation"] = {
272462,
272464,
},
["Invocation de krolusk de monte"] = {
272465,
},
["Lame de Cœur-Noir"] = {
272466,
},
["Fragment d’existence"] = {
272467,
272480,
272487,
},
["Heurt abyssal"] = {
272469,
},
["Chauve-souris pestiférée de Fossoyeuse"] = {
272472,
},
["Appel du croc"] = {
272473,
272474,
},
["Parchemin de purification"] = {
272476,
},
["Secourir"] = {
272477,
272883,
273186,
273712,
321938,
328166,
355169,
367294,
370409,
370412,
370665,
370666,
370667,
374286,
383420,
383739,
397277,
411226,
420217,
455967,
1237051,
},
["AE Credit"] = {
272479,
},
["Potamodonte de guerre vicieux"] = {
272481,
},
["Assaut enraciné"] = {
272486,
272489,
272490,
272493,
},
["Appel de l’âme en peine de sorcière"] = {
272494,
272500,
},
["Annuler la barricade"] = {
272499,
272509,
272514,
},
["Return Home START Aura"] = {
272501,
},
["Return Home Remove START Aura"] = {
272503,
},
["Piège d’herboriste - Épave"] = {
272510,
},
["Corruption virulente"] = {
272513,
273486,
273540,
277081,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Volée de feuilles tranchantes"] = {
272516,
275774,
278045,
339921,
},
["Kill Credit: Get Dressed"] = {
272517,
},
["Morsure cramoisie"] = {
272518,
},
["Credit Conversation"] = {
272519,
},
["Fail Conversation"] = {
272521,
},
["Descente de l’ascenseur"] = {
272524,
},
["Façonnable"] = {
272529,
323964,
},
["Découpé"] = {
272530,
},
["Lancer l’appât"] = {
272531,
272534,
272548,
451854,
},
["Annulation des mauvaises marques"] = {
272532,
},
["Ruine imminente"] = {
272533,
272536,
272541,
272543,
272544,
279566,
364348,
387158,
},
["Ténèbres surnaturelles"] = {
272537,
},
["Bouclier de Rakera"] = {
272545,
},
["Saccage de bananes"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Aura: Can Click Pot"] = {
272549,
},
["Aura: Can Click Small Bowls"] = {
272550,
},
["Aura: Can Click Powder"] = {
272551,
},
["Aura: Can Click Sea Urchin Brine"] = {
272552,
},
["Aura: Can Click Scroll"] = {
272553,
},
["Kill Credit: Big Jar"] = {
272555,
},
["Scène de Port-du-Pont"] = {
272556,
},
["Kill Credit: Scroll"] = {
272557,
},
["Kill Credit: Spices"] = {
272558,
},
["Kill Credit: Urchin Brine"] = {
272559,
},
["Kill Credit: Pot"] = {
272560,
},
["Invocation de Jol"] = {
272561,
},
["Cosmetic - WAHang01 Breakable - With Shackles"] = {
272562,
},
["Invocation de Jamil"] = {
272563,
},
["Toki Talk Leave End"] = {
272565,
},
["Tranche-pétale"] = {
272566,
278044,
278880,
278883,
339922,
},
["Carburant volatil"] = {
272568,
273199,
444355,
},
["Manger l’appât"] = {
272569,
},
["Risques de noyade"] = {
272571,
},
["Trigger Lilian"] = {
272573,
},
["Mâchouille de crogg"] = {
272576,
},
["Signal"] = {
272578,
272580,
},
["Carburant combustible"] = {
272584,
272586,
277735,
},
["Morsure de l’acier"] = {
272585,
},
["Blessures putréfiées"] = {
272588,
},
["Sea Mine Toss Activate"] = {
272589,
},
["Emprise abyssale"] = {
272592,
474312,
474314,
474317,
474320,
474321,
474325,
474326,
474329,
474332,
1283937,
1283940,
1283941,
1283943,
1283945,
1303400,
1303406,
1303593,
1303595,
},
["A Ping"] = {
272595,
},
["B Ping"] = {
272596,
},
["Abandonner Q:51696"] = {
272597,
},
["Sea Mine Activate Remove Aura"] = {
272598,
},
["Criteria 1 Complete"] = {
272599,
},
["Criteria 2 Complete"] = {
272600,
},
["Criteria 3 Complete"] = {
272601,
},
["Criteria 4 Complete"] = {
272602,
},
["Criteria 5 Complete"] = {
272603,
},
["Reverse Cast Ride Vehicle, Seat 2 (Do Not Face)"] = {
272606,
},
["Regard aliénant"] = {
272609,
272635,
272653,
293957,
314205,
},
["Toki Talk Leave Early"] = {
272624,
},
["Modifier la couleur de la barre d’énergie"] = {
272625,
272626,
272627,
272830,
284225,
284429,
290273,
290392,
290536,
292658,
299970,
301659,
301660,
301661,
321255,
341160,
360944,
388184,
},
["Invocation d’un petit tortollan"] = {
272629,
272630,
},
["Maillet ravageur"] = {
272631,
},
["Téléportation vers Tiragarde"] = {
272636,
274191,
},
["Invocation de Kiro"] = {
272637,
317991,
},
["Cosmetic - Alpha State 20%"] = {
272638,
},
["Cosmetic - Alpha State 30%"] = {
272639,
},
["Cosmetic - Alpha State 35%"] = {
272640,
},
["Cosmetic - Alpha State 15%"] = {
272641,
275236,
},
["Coup de patte de poulet"] = {
272645,
},
["Renverser le combat"] = {
272649,
272650,
},
["Commandement de familier"] = {
272651,
},
["Bilge Rat Party Intro Conversation"] = {
272660,
281340,
},
["Prévient les joueurs de la récolte d’âmes"] = {
272661,
},
["Crochet en fer"] = {
272662,
454546,
},
["Blood Clone Cosmetic"] = {
272663,
340292,
},
["Burning Soul Cosmetic Visual"] = {
272666,
},
["Blood Clone Cosmetic Death"] = {
272667,
},
["Hemet Nesingwary"] = {
272671,
},
["Simulacre de sang"] = {
272672,
272674,
},
["Supplanter Commandement de familier"] = {
272676,
},
["Robustesse de l’ours"] = {
272679,
388035,
392956,
},
["Vapeur de sang"] = {
272680,
},
["Coupures profondes"] = {
272684,
272685,
1267216,
},
["Invocation de l’esprit de Rastakhan"] = {
272687,
},
["Restauration de l’esprit"] = {
272688,
272694,
},
["Quitter le démolisseur cramoisi"] = {
272691,
272692,
},
["[DNT] Flight to Leave Boost Scenario"] = {
272701,
},
["Cancel Aura: Rastakhan's Spirit"] = {
272702,
},
["Invocation de vengeance vaudou"] = {
272706,
},
["Monter sur le korlusk"] = {
272715,
},
["Mâchoire dentelée"] = {
272717,
272726,
},
["Citadelle glacée"] = {
272718,
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Assiette de Jacasse ramassée"] = {
272722,
},
["Nourriture de Jacasse ramassée"] = {
272725,
},
["Arrivée au sanctum de Vorrik"] = {
272727,
},
["Interact (Summon Battle Krolusk WAT)"] = {
272729,
},
["Ride WAT Battle Krolusk - Player (Reverse Cast)"] = {
272730,
},
["Destin purulent"] = {
272738,
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Amas de feux de brousse"] = {
272742,
272743,
272744,
272745,
272760,
336895,
336896,
336899,
336900,
},
["Rage primitive"] = {
272748,
272749,
272753,
},
["Invocation d’épines"] = {
272752,
},
["Boss Emote + Screen Shake"] = {
272754,
},
["Sang du cœur"] = {
272762,
272763,
272764,
},
["Invocation d’un cercueil"] = {
272765,
},
["Consumer Servant Ping"] = {
272768,
},
["Trigger Attack Me"] = {
272769,
272849,
},
["Le Noirsillage"] = {
272770,
},
["Invocation de Mini Abominus"] = {
272771,
},
["Invocation de cap’taine Ti’Biscuit"] = {
272772,
},
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Appel au ralliement"] = {
272774,
272972,
272973,
272974,
273004,
},
["Moment de repos"] = {
272775,
272776,
},
["Totem du soleil"] = {
272779,
272784,
},
["Lueur pénétrante"] = {
272780,
272782,
272783,
},
["Téléportation derrière vous"] = {
272786,
},
["Dialogue brûlant"] = {
272788,
288371,
},
["Loot Bag"] = {
272789,
},
["Breuvage bouillant"] = {
272792,
272797,
337119,
383698,
},
["Invocation de profanateurs"] = {
272800,
272803,
},
["Essence fongique"] = {
272802,
272805,
272807,
},
["Poings de fer"] = {
272804,
272806,
},
["Invocation d’un défenseur d’Arathor"] = {
272808,
},
["Invocation d’un arbalestrier d’Arathor"] = {
272809,
},
["Invocation d’un fidèle d’Arathor"] = {
272810,
},
["AI Cast - Repairing"] = {
272812,
272814,
320085,
338877,
338888,
338890,
338891,
338892,
338893,
338894,
338895,
338896,
338897,
338898,
},
["Ragoût de Lameule"] = {
272816,
},
["Frappe des Loas"] = {
272826,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Piétiner les faibles"] = {
272836,
272837,
272838,
},
["Soul Count - First Check"] = {
272839,
},
["Invocation d’un arbalestrier profanateur"] = {
272841,
},
["Invocation d’un fantassin profanateur"] = {
272842,
},
["Invocation d’un prêtre des ombres profanateur"] = {
272843,
},
["Send Event - Rhan'ka Runs out of Dead Man's Pass"] = {
272845,
},
["Acceptation de la maîtresse des mensonges"] = {
272846,
},
["Trigger Prototype Shredder"] = {
272850,
},
["Appel d’un surveillant"] = {
272852,
272854,
},
["Bombe maléficiée"] = {
272853,
272856,
1317482,
},
["Libérer le mineur"] = {
272855,
},
["Cosmetic Thin Man Begging"] = {
272860,
},
["Appel des copains"] = {
272861,
},
["Lame à mille tranchants"] = {
272864,
272865,
456790,
456791,
},
["Voie étoilée"] = {
272871,
272872,
272873,
},
["Affichage des instructions - À gauche"] = {
272876,
},
["Affichage des instructions - Avancer"] = {
272878,
},
["Affichage des instructions - À droite"] = {
272879,
},
["Affichage des instructions - Tirer"] = {
272882,
},
["Tonneau en perce"] = {
272884,
272900,
},
["Affichage des instructions - Effacer"] = {
272886,
},
["Anders Test Spell 2"] = {
272887,
},
["Gonk en marche"] = {
272889,
},
["Illumination insupportable"] = {
272891,
272892,
272893,
},
["Puissance du vengeur"] = {
272898,
272903,
272904,
},
["Tirs à la chaîne"] = {
272902,
272905,
},
["Ramasser le fusil"] = {
272907,
},
["Force partagée"] = {
272908,
},
["Freins"] = {
272910,
372217,
},
["Set Post-Fight Phase"] = {
272912,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Credit - Alliance  Stuff  Destroyed"] = {
272918,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Slow Fall + Safe Fall"] = {
272921,
310963,
348053,
},
["Rot de sang"] = {
272924,
273038,
273666,
273668,
273678,
273776,
430549,
},
["Ping Slain Hunter"] = {
272926,
},
["Flammes d’empressement"] = {
272932,
272933,
272934,
},
["Summon Stalker"] = {
272939,
},
["Morsure d’ombre"] = {
272944,
272945,
387322,
387327,
},
["File d’attente pour les îles (JcJ)"] = {
272946,
272947,
},
["Arène bondée"] = {
272948,
272949,
},
["JcJ"] = {
272950,
},
["Effect"] = {
272951,
},
["Périodique"] = {
272952,
328005,
328759,
331360,
336104,
1236817,
},
["Zulsan's Skull (On Scorpid)"] = {
272953,
},
["Activation de l’énigme du trésor"] = {
272954,
},
["Combustion accélérée"] = {
272955,
272956,
272957,
},
["Bassin virulent"] = {
272958,
},
["Rupture virulente"] = {
272959,
},
["Glace compactée"] = {
272968,
272969,
272970,
},
["Rempart de lumière"] = {
272976,
272977,
272979,
},
["Foudre volcanique"] = {
272978,
272980,
272981,
},
["Piège à bulles"] = {
272982,
354625,
},
["Douleur délectable"] = {
272983,
272985,
272986,
272987,
343011,
343013,
343014,
1265857,
},
["Envoyer les sœurs"] = {
272984,
},
["Totem du serpent supérieur"] = {
272988,
285172,
},
["8.0 Carry Cannon Ball"] = {
272990,
},
["Amorce primordiale"] = {
272992,
273005,
273006,
},
["Mur runique mogu"] = {
273020,
},
["Doug Test - Akunda"] = {
273021,
},
["Azérite"] = {
273023,
273459,
273460,
275760,
275762,
295051,
296707,
302867,
},
["Souffle de martyr"] = {
273027,
273032,
273034,
273035,
},
["Rune mogu violette"] = {
273041,
},
["Effacer le dernier ordre"] = {
273042,
},
["Collecte du carburant"] = {
273043,
273044,
},
["Transfusion de sombre sang"] = {
273046,
},
["Maintien de l’invocation du déchiqueteur"] = {
273049,
},
["Téléportation d’aide de berserker"] = {
273051,
},
["Headhunter Assist Visual"] = {
273052,
273053,
},
["Dissolution de boss vaincu"] = {
273054,
},
["Buffet du petit-déjeuner"] = {
273057,
},
["Client de la Défense d’or"] = {
273058,
},
["Sort rituel"] = {
273060,
},
["Marche de l’esprit"] = {
273062,
273719,
296637,
441574,
441576,
441577,
441578,
1288761,
1288764,
1292540,
1310216,
1316746,
},
["Invocation de Zolani"] = {
273064,
},
["Invocation de Rezan"] = {
273065,
},
["Couverture : invocation de tout le monde"] = {
273066,
},
["Rude Ping to Zallestrasza"] = {
273067,
},
["Zallestrasza Stuns Rude DK"] = {
273068,
},
["Ping Units 01"] = {
273069,
},
["Ping Units 02"] = {
273070,
},
["Invocation d’un chasseur de trésors"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Surveiller la queue"] = {
273073,
},
["Invocation d’âmes"] = {
273081,
273082,
273083,
273084,
273085,
1289040,
},
["Ritual Effects"] = {
273087,
},
["Cimetière de pointes d’os"] = {
273088,
273089,
273090,
},
["Froid latent"] = {
273093,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["Abjecte création"] = {
273095,
273096,
},
["8.0 Carry Large Chest"] = {
273097,
},
["8.0 Carry Two Chest Stack"] = {
273098,
},
["Commentaire d’Eddard l’Édenté"] = {
273099,
},
["Commentaire de Darrie le Couperet"] = {
273100,
},
["Commentaire de Balor la Trouvaille"] = {
273101,
},
["Commentaire de trésor des Lamineurs de Moxi"] = {
273102,
},
["Éveil de fer"] = {
273103,
},
["Hidden Tracking Explosive Aura"] = {
273106,
},
["RowStand- Right  (DNT)"] = {
273107,
},
["RowStand- Left  (DNT)"] = {
273108,
},
["Barre d’énergie cosmétique"] = {
273111,
},
["Simulacre de sang surpuissant"] = {
273114,
273115,
273116,
274411,
},
["Distance Test"] = {
273117,
},
["Totem de cavité"] = {
273118,
},
["Cavité"] = {
273123,
273125,
1229329,
1229330,
},
["Pacifique"] = {
273126,
},
["Abandon Q:51696"] = {
273127,
273128,
},
["Balise inspirante"] = {
273130,
},
["Grâce régénératrice"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Décharge d’anguille"] = {
273133,
},
["Auras fortifiantes"] = {
273134,
},
["Bombe artisanale"] = {
273135,
273155,
},
["Bouclier du roi"] = {
273139,
},
["Marteau de soins"] = {
273142,
},
["Téléportation : île inconnue"] = {
273144,
273688,
},
["Lames brûlantes"] = {
273145,
},
["Courroux furieux"] = {
273148,
},
["Possession de sang"] = {
273151,
},
["Fureur de Rezan"] = {
273153,
273790,
273792,
273794,
281834,
429228,
429229,
429233,
},
["Ordre de Rezan"] = {
273154,
},
["Échec du défi de Jani"] = {
273156,
},
["Invocation d’un rejeton de Merephta"] = {
273159,
},
["Libre"] = {
273161,
279573,
285868,
},
["Archaeology Test FX"] = {
273162,
},
["Bond béni"] = {
273164,
273170,
273173,
273174,
},
["Téléportation : table de file d’attente des fronts de guerre de la Horde"] = {
273166,
},
["Rescue NOT USED"] = {
273168,
},
["Auto-complétion"] = {
273169,
293929,
293995,
293997,
360711,
360712,
360715,
360722,
360724,
360744,
360748,
},
["Sang furieux"] = {
273172,
},
["Cosmetic - SitGround (With Shackles) Breakable"] = {
273175,
},
["Consécration bénie"] = {
273178,
},
["Enchaînement béni"] = {
273181,
273182,
},
["Invocation d’une gelée sale"] = {
273184,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Hanging Cosmetic"] = {
273194,
},
["Invocation de Poda"] = {
273195,
},
["Invocation d’un aigle"] = {
273196,
},
["Sang amalgamé"] = {
273198,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Matrice instable"] = {
273203,
},
["Invocation de Poutou"] = {
273215,
},
["À ciel ouvert"] = {
273216,
},
["Vigueur compatissante"] = {
273217,
},
["Libération de la bulle"] = {
273219,
},
["Sang sauvage"] = {
273220,
},
["Aura de haut fait"] = {
273224,
},
["Choix de zone - Tête de pont de Kul Tiras"] = {
273227,
},
["Choix : rade de Tiragarde"] = {
273228,
},
["Choix : Drustvar"] = {
273229,
},
["Choix : vallée Chantorage"] = {
273230,
},
["Armure infernale"] = {
273236,
273237,
273238,
273239,
320331,
320334,
},
["Mur d’étincelles"] = {
273241,
273242,
273252,
},
["Claim Embassy - Cancel Scene"] = {
273246,
347126,
},
["Murs d’étincelles"] = {
273249,
},
["Gueule affamée"] = {
273254,
273255,
},
["Totem bouillonnant"] = {
273256,
273358,
},
["Cor val’kyr"] = {
273258,
},
["Téléportation des duellistes"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Regard de poulet mort"] = {
273261,
},
["Brouillard de rage"] = {
273262,
273263,
273264,
},
["Bogues volatiles"] = {
273271,
273285,
273300,
287928,
},
["Champ polarisé"] = {
273272,
273274,
1311792,
},
["Invocation d’un compagnon animal"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Cisaille d’essence"] = {
273282,
274693,
},
["Poison latent"] = {
273283,
273284,
273286,
273289,
378015,
378016,
},
["Approche"] = {
273287,
311756,
355114,
1262747,
1294585,
1294587,
1294588,
},
["Pouls grondant"] = {
273288,
},
["Technique du lever de soleil"] = {
273291,
273292,
273298,
273299,
275673,
},
["Huile de poisson aromatique"] = {
273293,
},
["Feu grégeois"] = {
273294,
},
["Abandon de Sur Loa route"] = {
273303,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Protéger et sévir"] = {
273307,
273308,
390786,
390787,
},
["Sévir"] = {
273312,
},
["Sanctuaire béni"] = {
273313,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Moissonneur de pensées"] = {
273319,
273320,
288340,
288342,
288343,
288365,
406788,
},
["Pensées moissonnées"] = {
273321,
},
["Surcharge du bouclier de foudre"] = {
273323,
},
["Tempête mentale"] = {
273326,
273327,
273329,
273330,
288460,
288466,
},
["Brumes débordantes"] = {
273328,
273334,
273348,
273354,
388511,
388512,
388513,
388514,
},
["Préchauffage"] = {
273331,
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Férocité indomptée"] = {
273338,
273339,
},
["Griffure féroce"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Instincts magistraux"] = {
273344,
273349,
},
["Rapidité de l’eaugure"] = {
273345,
},
["Hiver sans fin"] = {
273346,
273347,
},
["Éclat de sang"] = {
273350,
},
["Activation de l’œil gauche"] = {
273351,
},
["Activation de l’œil droit"] = {
273352,
},
["Restauration coordonnée"] = {
273353,
273355,
},
["Interception des Arcanes"] = {
273356,
},
["Pouvoir de la lune"] = {
273367,
273389,
273390,
288216,
},
["Totem éruptif"] = {
273373,
273377,
},
["Jaina and Zul RTC"] = {
273374,
273375,
},
["Réparer le Cœur d’Azeroth"] = {
273376,
},
["Claim Embassy - Thalyssra"] = {
273380,
},
["Trigger Goblins"] = {
273383,
},
["Aperçu de Zandalar"] = {
273387,
273603,
},
["Liens d’aile-de-drake"] = {
273392,
},
["Essence consommée"] = {
273397,
},
["Chancre effroyable"] = {
273402,
273403,
273404,
},
["Téléportation dans la vallée Chantorage, Vigie de Garde-Mer"] = {
273408,
279495,
279579,
},
["La malédiction de Jani"] = {
273416,
},
["Vengeance de la nuit"] = {
273418,
273419,
273424,
},
["Collecte des barils de naphte"] = {
273427,
},
["Azerite Residue Credit"] = {
273441,
},
["Retirer le chapeau du marchand troll"] = {
273447,
},
["Siphonnage d’ichor"] = {
273456,
273493,
},
["Décharge due à une défaillance"] = {
273457,
273462,
},
["Invocation d’un canoë"] = {
273458,
},
["Frappes chancelantes"] = {
273464,
273468,
273469,
387624,
387625,
389975,
},
["Clé à molette"] = {
273471,
413733,
1216845,
},
["Rétrécissement aléatoire"] = {
273474,
},
["Invocation de grenouilles"] = {
273478,
},
["Pouvoir du vent"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Tourner la lame"] = {
273488,
},
["Invocation d’une sorcière dansante"] = {
273491,
},
["Activer l’essence du vide"] = {
273494,
},
["Choc oblitérateur"] = {
273496,
273538,
273552,
273554,
273675,
},
["Cosmetic Candle Rune"] = {
273497,
},
["Spores rafraîchissantes"] = {
273498,
273500,
},
["Raging Tornado (DNT)"] = {
273503,
},
["Accès de compassion"] = {
273513,
387786,
},
["Monter l’élémentaire"] = {
273518,
273519,
},
["Trépas inévitable"] = {
273521,
273522,
273525,
334319,
334320,
334463,
363466,
364452,
364453,
},
["Brûlure ombreuse"] = {
273523,
273524,
273526,
405798,
405802,
1246219,
},
["Frappe fouisseuse"] = {
273527,
273534,
273566,
376266,
376272,
376274,
457455,
457458,
457461,
1233144,
1233159,
1233184,
},
["Péon orc : furtif"] = {
273528,
},
["Immersion de Frappe fouisseuse"] = {
273531,
},
["Protection brûlante"] = {
273533,
},
["Sombre libération"] = {
273537,
273539,
281007,
281008,
},
["Crogg des tréfonds Putrides"] = {
273541,
},
["Cercler"] = {
273542,
},
["Portail abyssal"] = {
273544,
273587,
277607,
277608,
314032,
314033,
},
["Divinité déterminée"] = {
273553,
273555,
},
["Transfusion d’ichor"] = {
273556,
},
["Doute de l’esprit"] = {
273559,
},
["Récolte huileuse"] = {
273562,
},
["Gros sac d’azérite"] = {
273564,
},
["En train de tuer"] = {
273567,
},
["Alimenté par le sang"] = {
273568,
},
["Matraquage"] = {
273569,
},
["Balayages frénétiques"] = {
273570,
273577,
},
["Standard Shot - Loaded"] = {
273571,
},
["Cluster Shot - Loaded"] = {
273573,
},
["Porter l’azérite"] = {
273583,
},
["Flux et reflux"] = {
273597,
},
["Invocation d’un jeune cobra gardien"] = {
273600,
273839,
},
["Dégâts de lance-flammes"] = {
273602,
274591,
},
["Chercheur d’os"] = {
273605,
},
["Brouillard mental"] = {
273612,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Coup de forge"] = {
273614,
},
["Salve de feu sacré"] = {
273616,
},
["Téléportation : Zuldazar"] = {
273617,
274051,
278127,
281344,
281350,
281352,
},
["Islands Scene - Horde End"] = {
273618,
},
["Rotmaw Cosmetic Spawn in Burrow"] = {
273620,
},
["Rotmaw Cosmetic Spawn in Burrow Cancel"] = {
273621,
},
["Récupération du pouvoir !"] = {
273625,
273690,
273691,
},
["Consommer l’énergie"] = {
273628,
},
["Horde Intro Conversation"] = {
273629,
},
["Horde Outro Conversation"] = {
273631,
},
["Massette en bois"] = {
273634,
},
["Guardian Self Ping"] = {
273635,
},
["Alliance Outro Conversation"] = {
273636,
},
["Alliance Intro Conversation"] = {
273637,
},
["Fusée pour Tertrebois"] = {
273645,
},
["Jet d’épines"] = {
273650,
301940,
},
["Bond tectonique"] = {
273654,
273656,
320789,
1215242,
},
["Cadavre"] = {
273655,
273659,
388370,
},
["Anomalie tectonique"] = {
273665,
},
["Crampon parasite"] = {
273667,
276784,
},
["Kill Credit: Tend Plants"] = {
273669,
},
["Invocation d’un crogg"] = {
273670,
273687,
274790,
274791,
},
["AI Cast - Watering"] = {
273679,
},
["Planification méticuleuse"] = {
273682,
273684,
273685,
273702,
273703,
273705,
273709,
},
["Araignées ardentes"] = {
273689,
273693,
273698,
},
["Bloodthirsty Crawg Spawn Vis"] = {
273692,
},
["Téléportation : Boralus"] = {
273695,
274093,
275056,
279520,
281354,
281355,
281356,
281403,
287200,
289284,
292017,
307320,
},
["Islands Scene - Alliance Start"] = {
273696,
},
["Islands Scene - Alliance End"] = {
273697,
},
["Lord Waycrest Dummy Absorb"] = {
273699,
},
["Invocation d’un renfort de mêlée"] = {
273707,
273708,
},
["Nazmani Crusher Spawn Vis"] = {
273711,
},
["Opportunité"] = {
273714,
},
["Explosion de citerne"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Exploration des îles"] = {
273741,
},
["Self Destruct Check"] = {
273744,
},
["Tumulte huileux"] = {
273747,
},
["Update Player Phase/Auras After 3 Sec"] = {
273752,
},
["Drustvar Credit"] = {
273758,
},
["Tiragarde Credit"] = {
273759,
},
["Stormsong Credit"] = {
273760,
},
["Zuldazar Credit"] = {
273761,
},
["Nazmir Credit"] = {
273762,
},
["Vol'dun Credit"] = {
273763,
},
["Perforation d’ombre"] = {
273775,
},
["Baron des queues de saurolisque"] = {
273779,
},
["Source de Vide"] = {
273780,
277591,
},
["Larmes de Bwonsamdi"] = {
273781,
},
["Absorption de Vide"] = {
273783,
273784,
273785,
273786,
273787,
273788,
464188,
},
["Ping Nathanos"] = {
273795,
273796,
285189,
285245,
289249,
},
["Racine noueuse"] = {
273797,
},
["Gravure de Maokka"] = {
273798,
273799,
},
["Se téléporter hors du bâtiment"] = {
273804,
273805,
273806,
273807,
273808,
276698,
281840,
},
["Réveil de Xalzaix"] = {
273810,
273811,
273831,
},
["Sarbacane des Sephraks"] = {
273812,
},
["Sujet : Falstad Marteau-Hardi"] = {
273814,
},
["Cruche coassante"] = {
273815,
},
["Sujet : arcaniste Valtrois"] = {
273816,
},
["Petit de Rezan"] = {
273818,
273821,
273828,
},
["Totem sanguin"] = {
273819,
},
["Cancel Aura: Maintain Lost Farmer (CAM)"] = {
273820,
},
["Invocation de Nathanos"] = {
273822,
277445,
289953,
},
["Infusion chancre-née"] = {
273823,
},
["Nathanos est proche"] = {
273824,
},
["Secrets des profondeurs"] = {
273829,
273830,
273832,
273833,
273840,
273841,
273842,
273843,
273856,
273857,
},
["Transfusion contaminée"] = {
273834,
273835,
273836,
},
["Détruire la cargaison"] = {
273837,
},
["Prison des âmes"] = {
273851,
},
["Danse des morts"] = {
273852,
},
["Revenant restauré"] = {
273854,
},
["Fétiche de l’esprit tourmenté"] = {
273855,
},
["Nazmani Bloodhexer Spawn Vis"] = {
273861,
},
["Invocation d’un renfort lanceur de sorts"] = {
273862,
273863,
},
["Flèche chargée"] = {
273864,
},
["Invocation d’un poulet vengeur"] = {
273869,
},
["Griffes déchiqueteuses"] = {
273871,
273892,
1238247,
1241217,
1257364,
1260191,
1264341,
1290568,
1294338,
},
["Invocation de pierre"] = {
273876,
},
["Effacer le suivi de quête"] = {
273885,
273886,
273888,
},
["Appel du sang"] = {
273889,
273893,
274098,
274099,
274119,
274122,
},
["Summon Nathanos and Trigger"] = {
273895,
},
["Trait putréfiant"] = {
273896,
},
["Balayage de ronces"] = {
273900,
},
["Créer une flasque de breuvage abandonné"] = {
273903,
},
["Pièges de Griffe-d’acier"] = {
273904,
},
["Piège de Griffe-d’acier"] = {
273905,
273908,
273909,
},
["Lightning Visual 1"] = {
273906,
},
["Water Visual 1"] = {
273912,
},
["Déflagration crépusculaire"] = {
273914,
},
["L’autre côté"] = {
273917,
},
["Bombe sanglante"] = {
273920,
273921,
273927,
277084,
277085,
277087,
277108,
},
["Exit Jamboya Boat Early"] = {
273923,
277514,
},
["Cosmetic - Perched Pterrordax"] = {
273924,
},
["Coupure gênante"] = {
273930,
},
["Sujet : chasseur des ombres Ty’jin"] = {
273931,
},
["Étape de recette"] = {
273932,
},
["Écrémage"] = {
273934,
},
["Nord géographique"] = {
273935,
},
["Esprits galvanisés"] = {
273942,
},
["Disarm Cosmetic"] = {
273943,
},
["Salve du Vide"] = {
273944,
273945,
276894,
283903,
432959,
1230903,
1236425,
1236426,
1240401,
1242171,
1242173,
1242189,
1269563,
},
["Visions de folie"] = {
273949,
273950,
273951,
274004,
274016,
274052,
1282609,
},
["Poigne des morts"] = {
273952,
273977,
273980,
273984,
},
["Lunette de longue-vue"] = {
273955,
},
["Tolérance alchimique"] = {
273956,
},
["Giclée sanglante"] = {
273958,
273959,
273961,
277089,
277090,
277091,
},
["Battre les œufs"] = {
273960,
273962,
},
["Gousse de vanille"] = {
273963,
},
["Nuage de farine"] = {
273967,
273968,
},
["Tourbillon de lait"] = {
273969,
},
["Cuisson finale"] = {
273970,
},
["Sujet : Hobart Martelutte"] = {
273971,
},
["Sujet : magistère Umbric"] = {
273972,
},
["Sujet : John J. Keeshan"] = {
273973,
},
["Volonté du Loa"] = {
273974,
273975,
},
["Trait pâtissier"] = {
273982,
},
["Bris de cristal"] = {
273986,
315146,
352836,
},
["_JKL - Stamp Test"] = {
273989,
},
["Ajouter un compteur"] = {
273990,
},
["Vitesse des esprits"] = {
273991,
273992,
},
["Parti pêcher"] = {
273993,
428420,
},
["Déflagration pyrrhique"] = {
273995,
},
["Aura de cristal"] = {
273998,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Brasier de l’incendiaire"] = {
274000,
274001,
},
["Appel de Lamineur"] = {
274002,
},
["Magnitude de fusion"] = {
274003,
},
["Curse of Jani Clean-up"] = {
274010,
274011,
},
["Sujet : Kelsey Etinçacier"] = {
274013,
},
["Sujet : Lilian Voss"] = {
274015,
},
["Ping Summons: End Rakjan WQ"] = {
274026,
},
["Rayon réducteur infaillible"] = {
274031,
},
["Trigger Blood Wave"] = {
274033,
274039,
},
["Cosmetic - Tidesage Book"] = {
274046,
},
["Sang médullaire"] = {
274057,
},
["Lady's Fate Reset on Abandon"] = {
274058,
},
["Zappeur éventreur"] = {
274059,
},
["Le stratagème du roi"] = {
274060,
},
["Profondeurs déferlantes"] = {
274063,
274064,
274080,
277601,
277602,
277603,
288697,
288698,
288699,
304848,
},
["Rugissement monstrueux"] = {
274065,
303192,
399024,
1262497,
},
["The King's Gambit - Abandon"] = {
274066,
},
["Taloc Barrier Visual"] = {
274067,
},
["Contagion glaciale"] = {
274070,
274071,
274074,
},
["Piqûre de cactus"] = {
274077,
},
["Bond miam miam"] = {
274078,
},
["Supérulence"] = {
274081,
274373,
},
["Disparition de tique de sang"] = {
274082,
},
["Anneau de Brasse-Gueule"] = {
274086,
},
["Tourbillon acéré"] = {
274090,
},
["Mushroom Visual Aura"] = {
274091,
294496,
347529,
},
["Cosmetic Self - Roll -> Run"] = {
274096,
},
["Combat de Loa"] = {
274097,
274335,
},
["Malédiction de l’Exaltée"] = {
274100,
},
["Déploiement d’engin de siège"] = {
274101,
},
["Assimilation complète"] = {
274105,
274106,
303895,
},
["Choix de la Horde"] = {
274107,
},
["Réparer l’engin de siège"] = {
274109,
279276,
279277,
283506,
},
["Orbes conducteurs"] = {
274110,
274111,
274112,
},
["Siege Trigger"] = {
274114,
279613,
},
["Abandon du planeur"] = {
274116,
274139,
274189,
},
["Bombardement de canon de siège"] = {
274117,
279478,
},
["Mort de prêtre des mers"] = {
274130,
},
["Offrir du vin de sang des Mort-aux-Dents"] = {
274131,
},
["Offrir de la bière ambrée des Bois-Blancs"] = {
274132,
},
["Offrir de l’hydromel de Mildenhall"] = {
274133,
},
["Offrir du schnaps de la pointe du Crochet"] = {
274134,
},
["Offrir de l’eau-de-vie de pomme de Brennadam"] = {
274135,
},
["Offrir de la vodka de sombracine amère"] = {
274136,
},
["Offrir « Aurore Boréale »"] = {
274137,
},
["Offrir du café mousseux du major"] = {
274138,
},
["Invocation de Bec-Galant"] = {
274145,
274146,
},
["Bec-Galant"] = {
274150,
},
["Eau trouble"] = {
274152,
},
["Fragment d’énergie"] = {
274153,
278894,
},
["Pas dans l’eau"] = {
274154,
274157,
274159,
276907,
276908,
},
["Ceinture de navrecorne cloutée"] = {
274155,
274162,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Ride Boat (Horde)"] = {
274161,
},
["Contrôle des eaux"] = {
274163,
274164,
},
["Désactivation du conduit"] = {
274166,
},
["Point de corruption"] = {
274168,
},
["Ténèbres imminentes"] = {
274169,
},
["Earth Visual 1"] = {
274171,
},
["Earth Visual 2"] = {
274173,
},
["Invocation de Gronde-Plume"] = {
274176,
274178,
},
["Nature Visual 1"] = {
274177,
},
["Permanent Feign Death (Blood Pool)"] = {
274182,
},
["Nature Visual 2"] = {
274188,
},
["World Quest Boat (Horde)"] = {
274193,
},
["Boat Ride (Exit)"] = {
274194,
274497,
},
["Lancement de grenades sous-marines"] = {
274197,
},
["Zul P1 Energy Controller"] = {
274198,
},
["Zul Override Display Power"] = {
274199,
},
["Invocation de l’IU de sorts de Gronde-Plume"] = {
274200,
1250311,
1290940,
},
["Invocation de Gronde-Plume, réinitialisation"] = {
274204,
1250312,
1290942,
},
["Énergie épuisée"] = {
274205,
1283554,
},
["Ossements réanimés"] = {
274210,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Levée des ténèbres"] = {
274212,
},
["Depth Charges (On Land)"] = {
274214,
},
["Tenue de parade du vent arrière"] = {
274216,
},
["Ruse des sœurs de la mer"] = {
274218,
},
["Atours de Venimord"] = {
274219,
},
["Venin de prédateur"] = {
274220,
},
["Loa détaché"] = {
274221,
},
["Achèvement validé"] = {
274222,
274223,
},
["Sortie de ranishu"] = {
274224,
},
["Armure de grondement du tonnerre"] = {
274225,
},
["Éclair statique"] = {
274226,
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Contrôle d’escorte de Rastakhan"] = {
274227,
},
["Voile de l’oubli"] = {
274230,
274761,
},
["Trait abyssal"] = {
274231,
},
["Plaque de tempête de sable"] = {
274233,
},
["Sables changeants"] = {
274234,
277440,
375655,
375657,
375664,
413984,
},
["Haleine rance"] = {
274237,
},
["Chevaucher le ranishu"] = {
274238,
},
["Harnois de bataille frénétique"] = {
274239,
},
["Frénésie sauvage"] = {
274240,
451276,
},
["The King's Gambit - Clean up"] = {
274241,
},
["Kill Credit: Vision of Sailor's Memory"] = {
274244,
},
["Vide corrompu"] = {
274247,
274248,
},
["Storm Feather Return Home Aura"] = {
274250,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
},
["Nova conductrice"] = {
274257,
},
["Expulsion statique"] = {
274258,
274259,
},
["Thorns Visual 1"] = {
274263,
},
["Essence de Rakera"] = {
274266,
},
["Essence de Kaja"] = {
274267,
},
["Thorns Visual 1 Target"] = {
274268,
},
["Essence de Vorrik"] = {
274269,
},
["Vagues de sang"] = {
274270,
},
["Désir de mort"] = {
274271,
274272,
274274,
274315,
275433,
275991,
},
["Proie de Lilian"] = {
274273,
},
["Sanglier de monte"] = {
274275,
},
["Aggro Ping"] = {
274286,
373732,
373749,
373755,
373758,
},
["Gardien sanguin"] = {
274288,
274301,
},
["Âme ardente"] = {
274289,
280012,
352325,
352572,
},
["Modelage de l’azérite"] = {
274300,
274319,
},
["Foudre plasmique"] = {
274302,
},
["Fire Visual Pygmy 1"] = {
274303,
},
["Fire Visual Pygmy 2"] = {
274304,
},
["Sautilleur"] = {
274306,
},
["8.0 Nazmir - Uldir Raid Exterior - Fog Creature - Cosmetic"] = {
274307,
},
["Invocation de fantassins"] = {
274308,
},
["Ravageur sanglant"] = {
274309,
274312,
274313,
274314,
},
["Invocation de fusiliers"] = {
274316,
},
["Invocation d’un prêtre"] = {
274317,
},
["Invocation d’un chevalier"] = {
274320,
},
["Effusion de sang"] = {
274321,
274324,
321530,
321538,
420061,
1272099,
},
["Fusée de transport"] = {
274332,
274510,
},
["Ping Nest"] = {
274340,
},
["Animancien"] = {
274344,
274345,
274346,
389711,
391234,
},
["Impact du Vide d’eaugure"] = {
274347,
},
["Ça va être votre tour !"] = {
274350,
390925,
},
["Rage de Rezan"] = {
274351,
274352,
},
["Invocation de Taptaf"] = {
274353,
274427,
},
["Cible du canon"] = {
274354,
},
["Dégorgement sanguin"] = {
274358,
},
["Requiem des abysses"] = {
274359,
274364,
274365,
274367,
},
["Bouclier d’embruns"] = {
274360,
},
["Fear Trigger"] = {
274361,
},
["Sang dégorgé"] = {
274363,
},
["Tir de boulet de canon"] = {
274372,
451775,
},
["Gâteaux sortis du four de Marie"] = {
274375,
274376,
276214,
},
["Déloyauté"] = {
274377,
314599,
},
["Protection surnaturelle"] = {
274379,
},
["Invocation d’un revenant restauré"] = {
274380,
},
["Pièges à rats"] = {
274383,
274384,
274386,
274389,
295942,
295943,
295944,
295945,
},
["Fidèle protecteur"] = {
274388,
274391,
274395,
},
["Ruisselant de sang"] = {
274396,
},
["Brasier solaire"] = {
274397,
274398,
274399,
},
["Fente de duelliste"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Invocation d’Halford"] = {
274402,
},
["Water Visual 2"] = {
274403,
},
["Water Visual 2 Target"] = {
274404,
},
["Water Visual 3"] = {
274405,
},
["Flame Cosmetic"] = {
274407,
},
["Sable montant"] = {
274410,
},
["Paix de l’esprit"] = {
274412,
274416,
274823,
},
["Cast Spell - Return to Shore"] = {
274415,
274504,
},
["Fureur de la jungle"] = {
274424,
274425,
274426,
},
["Mort d’Idej"] = {
274428,
},
["Tic-tac incessant"] = {
274429,
},
["Tic"] = {
274430,
},
["Tac"] = {
274431,
},
["Reverdissement"] = {
274432,
274436,
287247,
},
["Cisaille de trombe"] = {
274434,
},
["Danse de mort"] = {
274441,
274442,
274443,
390713,
459567,
459572,
},
["Vision infaillible"] = {
274444,
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Get Threat List and Gain Power"] = {
274449,
},
["C’est à boire qu’il nous faut !"] = {
274451,
274469,
},
["Ciseaux en main"] = {
274457,
},
["Chambre du Cœur"] = {
274461,
296042,
301770,
304236,
},
["Zul Test Aura"] = {
274468,
},
["Trash Chute Visual State"] = {
274470,
},
["Frénésie du berserker"] = {
274472,
},
["Vermines"] = {
274473,
},
["Chauve-souris de monte"] = {
274474,
288709,
},
["Invocation d’un raptor squelette"] = {
274477,
274478,
},
["Servants of the Darkness: Huln Highmountain Transform while in Vehicle for Voice"] = {
274479,
},
["Raptor squelette"] = {
274480,
},
["Minions of the Darkness: Oenia Skyhorn Transform while in Vehicle for Voice"] = {
274481,
},
["Roll Dash UNUSED"] = {
274482,
},
["Banane kajafiée"] = {
274484,
274573,
274575,
},
["Water Visual 4"] = {
274489,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Ride Boat (Alliance)"] = {
274492,
},
["World Quest Boat (Alliance)"] = {
274495,
},
["En-cas de flagellant"] = {
274498,
},
["J’ai un p’tit creux !"] = {
274499,
},
["Invocation du sergent Ermey"] = {
274506,
},
["Invocation du soldat James"] = {
274508,
},
["Lancement de quête"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279267,
279477,
279521,
280217,
286356,
286414,
286670,
286757,
287033,
287115,
318308,
325642,
339093,
345483,
345488,
345734,
345735,
348733,
349867,
360028,
362891,
365454,
389706,
394401,
398560,
400524,
439987,
},
["Mutated Mass Cast Slow"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["Corruption Pod Death Visual"] = {
274519,
},
["Cosmetic, Mining State"] = {
274524,
},
["Dynamite - Override Aura"] = {
274528,
},
["Flamethrower - Override Aura"] = {
274529,
},
["Dynamite - Cancel Override Aura"] = {
274531,
},
["Flamethrower - Cancel Override Aura"] = {
274532,
},
["Vous avez un goût immonde !"] = {
274533,
},
["Éruption de la matrice"] = {
274534,
274536,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Langue ancienne"] = {
274540,
274542,
274543,
274544,
274545,
274546,
274549,
274551,
274552,
274553,
274676,
287588,
287591,
287592,
1213826,
1267080,
1267081,
},
["Explantion !"] = {
274541,
},
["Succomber au Vide"] = {
274554,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
},
["Brume revitalisante"] = {
274569,
},
["Projection percutante"] = {
274579,
},
["Dotted Circle Cosmetic"] = {
274580,
323745,
323747,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["Roulé-boulé"] = {
274584,
337294,
388810,
},
["Brumes revigorantes"] = {
274586,
425804,
},
["Outrepasser la collision"] = {
274587,
274588,
288949,
288950,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Destruction de flagellant"] = {
274592,
},
["Pression des Arcanes"] = {
274594,
},
["Honorer"] = {
274595,
381256,
},
["Maître du feu"] = {
274596,
274597,
274598,
},
["Canoë troll"] = {
274600,
274602,
279476,
290634,
290635,
292912,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["Repoussement du bouclier de sang de Taloc"] = {
274607,
283842,
},
["Hippogriffe de Teldrassil"] = {
274610,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["Bénédiction d’officier eaugure"] = {
274615,
274618,
},
["Protocole de désactivation à distance"] = {
274616,
},
["Transformation de Réprouvé"] = {
274626,
},
["Porte une caisse d’azérite"] = {
274627,
},
["Bénédiction mineure de Côtefer"] = {
274631,
},
["Recherche en forge"] = {
274637,
},
["Inspir-1-génieur"] = {
274644,
},
["Déflagration enragée"] = {
274645,
274648,
},
["Lien sombre"] = {
274646,
289165,
289168,
329326,
329431,
1223253,
},
["Cosmetic Wind State"] = {
274649,
},
["Détection de personnage-joueur"] = {
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["Rayon de câble noir"] = {
274671,
},
["Un mur de fer - Abandon"] = {
274684,
},
["Symbole de peur"] = {
274685,
},
["Potion d’azérite"] = {
274688,
},
["Cosmetic Swiftness Ward"] = {
274689,
},
["Cosmetic Reinforcing Ward"] = {
274690,
},
["Récolte de foudrargent banal"] = {
274691,
},
["Sur la pointe des pieds"] = {
274692,
274694,
274695,
274696,
},
["Prédiction du lieu"] = {
274699,
},
["Traînée de poussière"] = {
274702,
277372,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["Bâton de Vorrik (main droite)"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["Bâton de mandeciel volé"] = {
274708,
},
["Frappe de mandeciel"] = {
274709,
},
["Déchaîner le Vide"] = {
274710,
274711,
},
["Vide distordu"] = {
274712,
274714,
},
["Appel de la reine"] = {
274715,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
281119,
},
["Breaking Chains (VISUAL)"] = {
274718,
},
["Voile de secrets"] = {
274719,
},
["Spores putréfiées"] = {
274721,
},
["Carte du bac"] = {
274724,
},
["Invocation d’Arthur Alizé"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["Sombre arrivée"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Rictus du Crâne-Ricanant"] = {
274739,
},
["Zèle de la Lame-Ardente"] = {
274740,
},
["Férocité du Loup-de-Givre"] = {
274741,
},
["Puissance des Rochenoire"] = {
274742,
},
["Send Earl-E Home"] = {
274745,
},
["Bombe explose-tonneau"] = {
274754,
278654,
},
["Annuler la vision télépathique"] = {
274759,
},
["Invocation d’un masque tiki enchanté"] = {
274760,
},
["Force d’esprit"] = {
274762,
274771,
274774,
361502,
387276,
},
["Explosion de flambe-rhum"] = {
274770,
},
["Griffe massive"] = {
274772,
330455,
1222642,
},
["Invocation de Momie"] = {
274776,
},
["Triturer avec un bâton"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["Invocation de Shandris"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
315381,
},
["Explosifs de Nisha"] = {
274788,
},
["Annuler l’alizé"] = {
274789,
},
["Utiliser le feu"] = {
274793,
},
["Attention"] = {
274800,
353845,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Régénérescence"] = {
274813,
274814,
},
["Étreinte apaisante"] = {
274819,
},
["Porte les cendres de Vol’jin"] = {
274821,
},
["Esprit de liberté"] = {
274826,
},
["Appel des rois"] = {
274831,
},
["Fureur d’Azuréthos"] = {
274839,
274840,
274841,
},
["Vision : l’accord"] = {
274843,
},
["Vision : la Horde"] = {
274844,
},
["Vision : le chef de guerre"] = {
274845,
},
["Ancré - Téléportation de retour"] = {
274846,
},
["Rapidité de ralliement"] = {
274847,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Procession de Vol’jin"] = {
274850,
283061,
283062,
},
["Maître Gadrin"] = {
274851,
},
["Princesse Talanji"] = {
274852,
},
["Petrify Bomb Bunny Visual"] = {
274853,
},
["Vision: The Bargain - Clean Up"] = {
274855,
},
["Vision: The Horde - Clean Up"] = {
274856,
},
["Vision: The Warchief - Clean Up"] = {
274857,
},
["Jet fracassant"] = {
274860,
274861,
274862,
274890,
},
["Poings recouverts de glace"] = {
274888,
274889,
},
["Tempête givrante"] = {
274895,
374624,
374625,
1297365,
},
["Pointe de pergélisol"] = {
274896,
274900,
},
["Téléportation : abysses"] = {
274897,
},
["Invocation de Krag’wa"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["Brume levante"] = {
274909,
274912,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["Soutien de l’Alliance"] = {
274919,
},
["Despawn Sheep"] = {
274927,
},
["Abysses infinis"] = {
274928,
274929,
274932,
},
["Bombe - métamorphose"] = {
274930,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["Invocation d’effet aléatoire"] = {
274935,
},
["Générateur de menace"] = {
274938,
},
["Portail de l’avant-poste"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["Aide de Krag’wa"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["Chevaucher Krag’wa"] = {
274946,
},
["Lancer l’opération Royauté"] = {
274947,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["Très bientôt !"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["Piétinement rageur"] = {
274965,
368376,
368377,
368379,
},
["Armure d’esprit"] = {
274969,
},
["Souffle des ténèbres"] = {
274972,
},
["Fil ensorcelé résistant"] = {
274973,
279182,
},
["Transfert déflagrant"] = {
274975,
},
["Globe de vie"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["Parasite congestionné"] = {
274983,
275053,
},
["Interruption du combat"] = {
274985,
274987,
274988,
},
["Éruption ultime"] = {
274989,
},
["Lésions explosives"] = {
274990,
274999,
},
["Eaux putrides"] = {
274991,
275014,
275051,
},
["Surpuissance du sang"] = {
274994,
},
["Invocation de Katherine"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["Vomi de rhum"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["Échos assourdissants"] = {
275008,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["Flaque de sang"] = {
275017,
},
["Tient un pistolet"] = {
275018,
},
["Shadow Channelling V2"] = {
275020,
},
["Chevaucher le griffon"] = {
275021,
293087,
293092,
298495,
298497,
304498,
326307,
373563,
421770,
},
["Charge incontrôlable"] = {
275022,
275023,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
423420,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
},
["Mâchoire monstrueuse"] = {
275026,
},
["Corruption coagulée"] = {
275027,
275057,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["Amaraina saphir"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Grondement bestial"] = {
275034,
333929,
1223079,
},
["Récompense prestigieuse des Klaxxi"] = {
275036,
},
["Morsure givrée"] = {
275037,
},
["Zone de danger"] = {
275039,
},
["Lance des marées zeth’jir"] = {
275041,
275042,
},
["Ire de Bwonsamdi"] = {
275046,
},
["Mot de Bwonsamdi"] = {
275047,
301757,
},
["Adhérent des abysses"] = {
275050,
275116,
},
["Rênes d’électrocution"] = {
275052,
},
["Ire de Krag’wa"] = {
275054,
},
["Apparition de parasite"] = {
275055,
},
["Téléportation : port des Rapines"] = {
275058,
},
["Pierrelette"] = {
275059,
},
["Houle de sang"] = {
275064,
275065,
},
["Lasso à alpaga électrifié sans danger"] = {
275066,
275071,
275073,
},
["Essence de soins"] = {
275083,
},
["Gemme d’acquiescement"] = {
275089,
},
["Soutien de sentinelle"] = {
275093,
},
["Face Dest"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
287332,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["Griffe pourrie"] = {
275110,
},
["Rossée infectieuse"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Combiner les fragments abyssaux"] = {
275121,
},
["Flacon d’invisibilité"] = {
275122,
276676,
276702,
280850,
280863,
280864,
280871,
},
["Atterrissage de vampire"] = {
275124,
275126,
},
["Really Go Fishin' Credit"] = {
275125,
},
["Invisibilité vampirique"] = {
275127,
280355,
},
["Ours avec poisson"] = {
275128,
},
["Masse corpulente"] = {
275129,
},
["Décollage de vampire"] = {
275130,
},
["Harli le Véloce"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["P3 Transition Visual"] = {
275138,
275151,
275152,
275153,
},
["Invocation de Flicka"] = {
275139,
275202,
280616,
},
["Peau runique"] = {
275140,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["Scène de transition de Jaina"] = {
275145,
275146,
281359,
281361,
},
["Choix de l’Alliance"] = {
275150,
285975,
},
["Calme étouffant"] = {
275154,
301952,
},
["Pulvérisation de fracturation"] = {
275155,
275157,
},
["Appel de Zujothgul"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["Artères durcies"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["Allez, on creuse ! (Vers le haut)"] = {
275169,
},
["Corruption irrésistible"] = {
275173,
275204,
},
["Beuglement sonore"] = {
275175,
275177,
},
["Allez, on creuse ! (Vers le bas)"] = {
275176,
},
["Crachat rocheux"] = {
275178,
},
["Crachat de joyaux"] = {
275179,
275181,
},
["Crachat sablonneux"] = {
275183,
},
["Malfurion revient"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Cœur hypertrophié"] = {
275203,
275205,
275209,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Carry Crate"] = {
275211,
284050,
284903,
},
["Frappe scindante"] = {
275212,
},
["Offrande du Vide"] = {
275213,
1242042,
},
["Barrière vampirique"] = {
275214,
},
["Explosion vampirique"] = {
275221,
275674,
280340,
},
["Souffle de fée"] = {
275222,
280620,
280621,
280622,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Cosmetic - Eel Submerged"] = {
275229,
},
["Libération du villageois"] = {
275237,
},
["Désentoilage"] = {
275240,
},
["Cage de ronces"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Fire Visual Yaungol 1"] = {
275249,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["Lâcher l’azérite"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["Jeter dans le Vide"] = {
275265,
},
["Pêche à la mouche"] = {
275266,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Collecte d’azérite"] = {
275278,
},
["Collecte en cours…"] = {
275279,
275280,
278722,
278723,
311733,
311734,
312965,
312966,
},
["Portail du Vide ouvert"] = {
275282,
1288101,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["Arrivée à Atal’Dazar"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["Invocation de Delaryn"] = {
275294,
},
["Téléportation au palais des Plaisirs"] = {
275299,
},
["Gallywix trouvé"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["Détachage…"] = {
275306,
281256,
281257,
},
["Essayer d’ouvrir le coffre de Sweete"] = {
275309,
},
["Invocation du magistère Umbric"] = {
275312,
},
["Vents de la nature"] = {
275322,
275323,
},
["Enlever le coquillage"] = {
275331,
},
["Pousser les coquillages"] = {
275332,
},
["Dummy Interact"] = {
275333,
},
["Pulvérisation brillante"] = {
275342,
},
["Projection nocturne"] = {
275343,
},
["Explosion assombrie"] = {
275345,
},
["Carapace rigide"] = {
275350,
275351,
275352,
275354,
},
["Pilier résonnant"] = {
275360,
275362,
},
["Colère tonitruante"] = {
275363,
275365,
},
["Minuscule masque vaudou"] = {
275369,
},
["Calamité en cascade"] = {
275372,
275376,
275378,
},
["Écho des élémentaires"] = {
275381,
462864,
},
["Élémentaire de braise"] = {
275385,
},
["Étincélémentaire"] = {
275386,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Potentiel explosif"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["Aura de l’abysse"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["Poudrière"] = {
275425,
275429,
387259,
387263,
428019,
431708,
},
["Goule inférieure"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["Chance de bloquer augmentées"] = {
275434,
},
["Lance d’azérite"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["Mâchoires de lave"] = {
275442,
419374,
},
["Minuscule casque de plongée"] = {
275446,
},
["Hurlement volcanique"] = {
275453,
275455,
275457,
},
["Invocation d’un élémentaire d’azérite"] = {
275454,
},
["Mort affamé"] = {
275460,
275461,
},
["Bombe impie"] = {
275462,
},
["Révélations divines"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["Piège à bête de chair"] = {
275464,
275465,
},
["Invocation d’une bête de chair"] = {
275467,
308209,
327207,
},
["Tourment sans fin"] = {
275476,
275485,
326039,
328673,
},
["Lumière intérieure"] = {
275477,
275481,
275483,
342809,
342813,
344009,
355897,
386553,
386556,
386568,
451894,
1261111,
1261113,
1261159,
1261160,
},
["Au Bistroll des Forêts : yeux de masque zandalari"] = {
275482,
},
["Surprise !"] = {
275486,
318791,
318859,
318873,
320566,
1241884,
},
["Pourriture de G’huun"] = {
275487,
},
["Guérison croissante"] = {
275488,
275495,
275499,
275502,
},
["Soulèvement d’azérite"] = {
275491,
275493,
275494,
},
["Réactivation de la matrice énergétique"] = {
275492,
},
["Justice indomptable"] = {
275496,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["Précision orbitale"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["Post-élémentaire de sang"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["Conduit d’azérite"] = {
275523,
},
["Problème vestimentaire"] = {
275524,
275565,
},
["Présentoir"] = {
275526,
},
["Epreuve de puissance"] = {
275529,
275531,
275532,
275540,
},
["Restes de costume"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["Profondeur des ombres"] = {
275541,
275542,
275544,
451308,
},
["Calibration du canal de communication"] = {
275547,
},
["Confirmation de l’orientation de l’instrument"] = {
275548,
},
["Déplacement avec le marsouin"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["Appel de l’esprit"] = {
275555,
},
["Murmures de G’huun"] = {
275556,
},
["Scène d’explosion de Vol’dun"] = {
275559,
},
["Adrénaline flamboyante"] = {
275560,
},
["Fourrure embrasée"] = {
275561,
275562,
},
["Mains engourdies"] = {
275566,
},
["Zap de cristal de lien"] = {
275567,
},
["Bêler"] = {
275569,
},
["Pelage épais"] = {
275573,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["Armés jusqu’aux dents"] = {
275576,
384124,
},
["Earth Visual 3"] = {
275578,
},
["Fire Visual Ogre 1"] = {
275579,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["Projectile de crapaud"] = {
275585,
},
["Entrer dans le Vide"] = {
275587,
280944,
},
["Téléportation à bord de la Rédemption du vent"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["Déchirement d’armure"] = {
275597,
277307,
357107,
357370,
},
["« Sublimé »"] = {
275598,
},
["Invocation de Gebish Activotron"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["Litanie dévote"] = {
275602,
391209,
},
["Deadliest Cache: Desummon Sinker"] = {
275603,
281336,
},
["Terreur absolue"] = {
275607,
390919,
},
["Brouter"] = {
275610,
},
["Fumée d’azérite"] = {
275613,
275614,
275616,
},
["Lancer de bulle"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["Serpent de sang de Nazjatar"] = {
275623,
},
["Scène de retour de Fuzbert"] = {
275625,
},
["Souffle du sanctuaire"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Coups pulvérisants"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
387996,
},
["_JKL - Scaling Test"] = {
275635,
},
["Brûle-pieds"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["Lancer de feuilles"] = {
275641,
},
["Lancer de boule de feu"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Lancer rocheux"] = {
275665,
},
["Rugissement époustouflant"] = {
275671,
},
["Expulsion givrée"] = {
275675,
304213,
},
["Lever Test"] = {
275676,
},
["Inferno d’azérite"] = {
275678,
},
["Coffre volé"] = {
275679,
},
["Choc rocheux"] = {
275680,
},
["Fureur débridée"] = {
275681,
},
["Récompense de conquête"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["Coup de pied de chèvre"] = {
275688,
},
["Rêves aliénants"] = {
275690,
275717,
275718,
},
["Invocation de Trombecœur de transport"] = {
275691,
},
["Invocation de Flynn Bellebrise"] = {
275695,
283812,
283813,
430243,
430244,
},
["Pensées subversives"] = {
275700,
},
["Croissance de la citrouille"] = {
275711,
275714,
275715,
},
["Arc de feu"] = {
275719,
},
["Activation du téléporteur"] = {
275721,
310196,
},
["Murmures des Damnés"] = {
275722,
275725,
275726,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["Propulseurs fuse-haut NX-01"] = {
275731,
},
["Tenir la citrouille"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Invocation de Trombecœur"] = {
275741,
},
["Projection venimeuse"] = {
275743,
276219,
434133,
434135,
434137,
461630,
1288228,
1288231,
1288236,
},
["Faux"] = {
275746,
327953,
343616,
343617,
343619,
343620,
343621,
},
["Crochet paralysant"] = {
275748,
},
["Vérifier si la quête d’Ingrid est terminée"] = {
275751,
},
["Test Dummy Aura - BJI"] = {
275754,
},
["Oculaire révélateur portable"] = {
275755,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Essaim grouillant"] = {
275772,
},
["Ronces urticantes"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Luth dans le dos"] = {
275785,
},
["Grosses bombes"] = {
275786,
275799,
275800,
275803,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["Mojo de Krag’wa"] = {
275790,
},
["Annuler le mojo de Krag’wa"] = {
275791,
},
["Frappe d’immolation"] = {
275793,
},
["Aura de lave"] = {
275797,
275798,
345521,
345522,
},
["Téléportation : donjon Portvaillant"] = {
275801,
},
["Grosse bombe"] = {
275805,
},
["Cri galvanisant"] = {
275826,
},
["Propulseurs fuse-haut NX-02"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Mortar Protection Aura"] = {
275831,
275856,
},
["Ping Questgivers"] = {
275833,
},
["Enduit de venin cuisant"] = {
275835,
},
["Pterreurdactyle cobalt"] = {
275837,
},
["Traqueur des marais capturé"] = {
275838,
},
["Jauge de corruption"] = {
275839,
},
["Rase-dunes volduni"] = {
275840,
},
["Grouillante de sang de l’Expédition"] = {
275841,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["Décharge de fureur des marées"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["Mortier d’Ar’gorok"] = {
275852,
275870,
},
["Vents de Pa’ku"] = {
275857,
286408,
},
["Griffon sombre des Malvoie"] = {
275859,
},
["Blindage renforcé"] = {
275860,
275864,
275867,
1220894,
},
["Garde-côte chantorage"] = {
275866,
},
["Éclaireur des mers des Portvaillant"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Peau de foudre"] = {
275874,
},
["Bottes-fusées : fusées de Coda"] = {
275875,
},
["Appareil inconnu"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["Vent cinglant"] = {
275880,
328540,
},
["Tirs nourris"] = {
275884,
275885,
367570,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Capitulation de duel"] = {
275891,
},
["Lacération de Kimbul"] = {
275895,
},
["Lame des ombres"] = {
275896,
279752,
279754,
},
["Peau étincelante"] = {
275900,
},
["Endurance du Colossal"] = {
275901,
},
["Simon affronté"] = {
275902,
},
["Groin de cochon"] = {
275903,
},
["Cadavre trouvé"] = {
275904,
},
["Griffes tordues"] = {
275906,
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["Turbo-truffe"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["Redémarrage des protections"] = {
275913,
},
["Restauration du propulseur de réorigination"] = {
275914,
},
["Marché de Bwonsamdi"] = {
275915,
275916,
284245,
288186,
289422,
289424,
289918,
},
["Hurlement résonnant"] = {
275917,
275918,
342862,
342863,
342864,
342865,
342866,
403319,
410247,
},
["Door Click Prevention"] = {
275920,
},
["Eau étouffante"] = {
275922,
},
["Projection glacée"] = {
275923,
},
["Étreinte des Ténébrants"] = {
275924,
275926,
},
["Tourbillon dentelé"] = {
275927,
275993,
},
["Décomposition lancinante"] = {
275929,
275930,
275931,
},
["Puissance tumultueuse"] = {
275934,
275935,
275936,
},
["Bile de lave"] = {
275940,
},
["Port des Rapines vers le vaisseau amiral"] = {
275954,
},
["Port des Rapines vers le vaisseau"] = {
275955,
},
["Vaisseau amiral pour le port des Rapines"] = {
275956,
},
["Vaisseau pour le port des Rapines"] = {
275957,
},
["Vaisseau à vaisseau amiral"] = {
275958,
},
["Vaisseau amiral à vaisseau"] = {
275959,
},
["Crachat d’os"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["Crachat terrestre"] = {
275962,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["Renvoi de fumée"] = {
275967,
},
["Traînée de vapeur"] = {
275971,
},
["Pics brumeux"] = {
275975,
276025,
280386,
388682,
},
["Invocation d’un Murloc mort"] = {
275977,
},
["Fumée nocive"] = {
275982,
275985,
},
["Auto-Complete"] = {
275988,
278037,
283830,
},
["Échappement déflagrant"] = {
275990,
},
["Projection de catalyseur"] = {
275992,
275994,
275999,
},
["Nova du Crépuscule"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["Foudre abyssale"] = {
276003,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["Écorchure"] = {
276007,
276027,
},
["Geyser de vapeur"] = {
276008,
276011,
276015,
276019,
},
["Salve dévastatrice"] = {
276010,
276016,
276017,
276035,
},
["Minion of Zul Autoattack Override"] = {
276013,
},
["Calmar volant"] = {
276018,
},
["Mâchoires de fer"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["Messager funeste"] = {
276023,
},
["Truffe violette"] = {
276024,
},
["Annulation d’attaque auto séide de Zul"] = {
276032,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["Grondement squelettique"] = {
276037,
276038,
},
["Décadence"] = {
276040,
296840,
},
["Truffe délicieuse"] = {
276041,
},
["Invocation d’un brise-lame"] = {
276045,
},
["Infestation sismique"] = {
276046,
276053,
276055,
},
["Aspersion venimeuse"] = {
276048,
276054,
276159,
},
["Tempête sacrée"] = {
276050,
276060,
},
["Marque du dauphin"] = {
276058,
},
["Glyphe du dauphin"] = {
276059,
},
["Créer un crâne"] = {
276065,
334787,
},
["Crâne de Troll"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["Crâne en gueule"] = {
276071,
334812,
344717,
},
["Fil empoisonné"] = {
276072,
276076,
276083,
},
["Invocation de crâne de Troll"] = {
276074,
},
["Invocation de jeune pterreurdactyle"] = {
276078,
},
["Portée de la mort"] = {
276079,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["Marque du saute-vagues"] = {
276087,
},
["Glyphe du saute-vagues"] = {
276088,
},
["Pierre divinatoire"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Monticule de neige"] = {
276092,
1237804,
},
["Présence sanguine"] = {
276093,
276094,
},
["Piège entropique"] = {
276095,
276097,
},
["Dagues lacérantes"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["Le véritable chef de Zandalar"] = {
276119,
},
["Marque de l’humble voltigeur"] = {
276120,
},
["Glyphe de l’humble voltigeur"] = {
276121,
281323,
},
["As de Bourrasques"] = {
276124,
},
["Deux de Bourrasques"] = {
276125,
},
["Trois de Bourrasques"] = {
276126,
},
["Quatre de Bourrasques"] = {
276127,
},
["Cinq de Bourrasques"] = {
276128,
},
["Six de Bourrasques"] = {
276129,
},
["Sept de Bourrasques"] = {
276130,
},
["Huit de Bourrasques"] = {
276131,
},
["Bourrasque suffocante"] = {
276132,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["As de Marées"] = {
276136,
},
["Deux de Marées"] = {
276137,
},
["Trois de Marées"] = {
276138,
},
["Quatre de Marées"] = {
276139,
},
["Cinq de Marées"] = {
276140,
},
["Six de Marées"] = {
276141,
},
["Sept de Marées"] = {
276142,
},
["Huit de Marées"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Marées régénératrices"] = {
276146,
},
["Point du jour"] = {
276152,
276153,
276154,
},
["Écorce crevassée"] = {
276155,
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
},
["Carrying Rug"] = {
276172,
},
["Pas plus près"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Prendre le crâne"] = {
276175,
334821,
},
["Application d’équipement"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["As de Fonds"] = {
276187,
},
["Deux de Fonds"] = {
276188,
},
["Trois de Fonds"] = {
276189,
},
["Quatre de Fonds"] = {
276190,
},
["Cinq de Fonds"] = {
276191,
},
["Six de Fonds"] = {
276192,
},
["Sept de Fonds"] = {
276193,
},
["Huit de Fonds"] = {
276194,
},
["Fonds insondables"] = {
276196,
276199,
},
["Donner de la crème glacée"] = {
276201,
},
["Lancer de chou"] = {
276203,
277335,
331465,
331472,
429919,
},
["As de Blocus"] = {
276204,
},
["Deux de Blocus"] = {
276205,
},
["Trois de Blocus"] = {
276206,
},
["Quatre de Blocus"] = {
276207,
},
["Cinq de Blocus"] = {
276208,
},
["Six de Blocus"] = {
276209,
},
["Sept de Blocus"] = {
276210,
},
["Huit de Blocus"] = {
276211,
},
["Invocation de B.O.U.M.B.A."] = {
276212,
},
["Chevaucher Vol-au-Vent"] = {
276220,
276221,
276700,
276761,
276906,
276909,
277173,
277175,
278321,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["Bénédiction des eaux"] = {
276226,
},
["Micro-missiles"] = {
276229,
276231,
276234,
1214800,
},
["Bateau de la Horde"] = {
276232,
},
["Dissimulation de Kelsey"] = {
276235,
},
["Dissimulation de Keeshan"] = {
276236,
},
["Chair de palourde d’eau douce"] = {
276237,
},
["Annulation de Dissimulation de Kelsey"] = {
276238,
},
["Annulation de Dissimulation de Keeshan"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["Env"] = {
276245,
},
["Event"] = {
276251,
281395,
298250,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["Bourse en peau des tempêtes"] = {
276256,
},
["Herbicide manuel"] = {
276257,
},
["Rayon tentaculaire de calmar"] = {
276261,
},
["Projection de calmar"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
},
["Coup projeté"] = {
276268,
312884,
},
["Search offices credit"] = {
276275,
},
["Décharge parasitaire"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Croissance parasite"] = {
276281,
},
["Ouragan tranchant"] = {
276282,
276286,
},
["Heurtoir tourbillonnant"] = {
276292,
},
["Lire le contrat"] = {
276293,
276298,
},
["Jaillissement congestionné"] = {
276299,
},
["Sauvetage de calmar"] = {
276300,
},
["Livre tes pensées"] = {
276303,
276304,
},
["Lecture détaillée"] = {
276305,
},
["Lecture en diagonale"] = {
276306,
},
["Lecture rapide"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["Bottes de saut de Kelsey"] = {
276421,
},
["Cacher les faux documents"] = {
276423,
},
["Soif dévorante"] = {
276424,
401443,
},
["Ping Nightborne"] = {
276430,
},
["Chair en putréfaction"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Despawn Loh"] = {
276437,
},
["Résidu abyssal"] = {
276440,
},
["Bottes de marche sur l’eau de Kelsey"] = {
276442,
},
["8.0 Islands - Questgiver - Royston - Volatile Cure-all"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["8.0 Islands - Questgiver - Royston - Knife"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["8.0 Islands - Questgiver - Aerin - Volatile Cure-all"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["8.0 Islands - Questgiver - Aerin - Knife"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["8.0 Islands - Questgiver - Arwan - Volatile Cure-all"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["8.0 Islands - Questgiver - Arwan - Knife"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["8.0 Islands - Questgiver - Brunold - Volatile Cure-all"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["8.0 Islands - Questgiver - Brunold - Knife"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["8.0 Islands - Questgiver - Burgle - Volatile Cure-all"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["8.0 Islands - Questgiver - Burgle - Knife"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["8.0 Islands - Questgiver - Deshi - Volatile Cure-all"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["8.0 Islands - Questgiver - Deshi - Knife"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["8.0 Islands - Questgiver - Flickerwick - Volatile Cure-all"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["8.0 Islands - Questgiver - Flickerwick - Knife"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["8.0 Islands - Questgiver - Frankie - Volatile Cure-all"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["8.0 Islands - Questgiver - Frankie - Knife"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["8.0 Islands - Questgiver - Gimzy - Volatile Cure-all"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["8.0 Islands - Questgiver - Gimzy - Knife"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["8.0 Islands - Questgiver - Gregg - Volatile Cure-all"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["8.0 Islands - Questgiver - Gregg - Knife"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["Invocation de Zelling"] = {
276895,
284460,
},
["8.0 Islands - Questgiver - Grubby - Volatile Cure-all"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["8.0 Islands - Questgiver - Grubby - Knife"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["8.0 Islands - Questgiver - Karyn - Volatile Cure-all"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["8.0 Islands - Questgiver - Karyn - Knife"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["8.0 Islands - Questgiver - Longpaws - Volatile Cure-all"] = {
276541,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["8.0 Islands - Questgiver - Longpaws - Knife"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["8.0 Islands - Questgiver - Manape - Volatile Cure-all"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["8.0 Islands - Questgiver - Manape - Knife"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["8.0 Islands - Questgiver - Nizhoni - Volatile Cure-all"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["8.0 Islands - Questgiver - Nizhoni - Knife"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["8.0 Islands - Questgiver - Old Li - Volatile Cure-all"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["8.0 Islands - Questgiver - Old Li - Knife"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["8.0 Islands - Questgiver - Spooner - Volatile Cure-all"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["8.0 Islands - Questgiver - Spooner - Knife"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["8.0 Islands - Questgiver - Sylvester - Volatile Cure-all"] = {
276583,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["8.0 Islands - Questgiver - Sylvester - Knife"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["8.0 Islands - Questgiver - Taz'anga - Volatile Cure-all"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["8.0 Islands - Questgiver - Taz'anga - Knife"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["8.0 Islands - Questgiver - Tinny - Volatile Cure-all"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["8.0 Islands - Questgiver - Tinny - Knife"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["8.0 Islands - Questgiver - Tweets - Volatile Cure-all"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["8.0 Islands - Questgiver - Tweets - Knife"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["8.0 Islands - Questgiver - Two-Socks - Volatile Cure-all"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["8.0 Islands - Questgiver - Two-Socks - Knife"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["8.0 Islands - Questgiver - Two-Socks - Shovel"] = {
276621,
},
["8.0 Islands - Questgiver - Two-Socks - Torch"] = {
276622,
},
["8.0 Islands - Questgiver - Valero - Volatile Cure-all"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["8.0 Islands - Questgiver - Valero - Knife"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["8.0 Islands - Questgiver - Vizio - Volatile Cure-all"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["8.0 Islands - Questgiver - Vizio - Knife"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["8.0 Islands - Questgiver - Yuke - Volatile Cure-all"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["8.0 Islands - Questgiver - Yuke - Knife"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["Suppression de Résidu abyssal"] = {
276654,
},
["Liens du sang"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Rappel du sang"] = {
276659,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["Ombre déchaînée"] = {
276672,
332668,
332936,
341590,
},
["Éruption de tempête active"] = {
276673,
281450,
281454,
},
["Récolter la tempête"] = {
276674,
},
["Explosion de Face de calmar"] = {
276678,
},
["Dissipation de camouflage"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Glaive de Vol’jin ensanglanté"] = {
276686,
},
["Purification des citoyens de Havrebrune"] = {
276687,
},
["Création de faille du Vide"] = {
276689,
},
["Soins aquatiques à genoux"] = {
276690,
},
["La brume se dissipe"] = {
276693,
},
["Limites"] = {
276697,
},
["Pa’ku rit"] = {
276703,
},
["Points de contrôle"] = {
276705,
},
["Ping Dark Iron"] = {
276708,
},
["Checkpoint"] = {
276709,
328615,
377625,
377626,
},
["Célébration"] = {
276711,
423788,
423790,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["Téléportation vers la Grande mer"] = {
276740,
277510,
},
["Rage titanesque"] = {
276749,
394329,
},
["Invocation de Vol-au-Vent"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["Cogner le singe"] = {
276757,
},
["Cogner les singes"] = {
276758,
},
["Tempête de lave"] = {
276762,
276763,
276765,
376768,
376774,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
},
["Vide consumé"] = {
276768,
472765,
1228003,
1322634,
1322635,
},
["Démolir la barrière"] = {
276769,
},
["Causons"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["Invocation de Falstad"] = {
276782,
},
["Invocation de combattant pirate"] = {
276786,
},
["Arc fulgurant"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["Arrache le poulpe"] = {
276797,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["Boomerang rudimentaire"] = {
276804,
276810,
},
["Champignon sinispore"] = {
276805,
276814,
},
["Chardon vivace"] = {
276806,
276813,
},
["Filet rudimentaire"] = {
276807,
276811,
},
["Rocher lourd"] = {
276808,
276812,
},
["Lance rudimentaire"] = {
276809,
276815,
},
["Eau profonde"] = {
276816,
313173,
313186,
313187,
313190,
},
["Generic Ping to Self"] = {
276818,
336798,
342313,
372251,
372252,
372253,
372255,
1244495,
},
["Lampe frontale éteinte"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["Lampe frontale"] = {
276821,
287238,
},
["Vers l’objectif"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["Retour à Boralus"] = {
276830,
278273,
},
["Aigle de monte"] = {
276831,
276910,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["Parachute furtif gnome"] = {
276835,
},
["Parachute d’urgence"] = {
276838,
339156,
},
["Armes argentées"] = {
276840,
276846,
276852,
},
["Swiftwing Abilities - Go to Crimson Squall"] = {
276841,
},
["Swiftwing Abilities - Return + Drops"] = {
276842,
},
["Swiftwing Abilities - Bombing Run"] = {
276844,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["Robo-défense gobeline"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["Moissonneur-batteur"] = {
276858,
281384,
},
["Tome de cendre et d’argent"] = {
276859,
276891,
},
["Méga-bombe"] = {
276860,
},
["Déferlante d’oubli"] = {
276863,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["Vigueur de l’inquisiteur"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["Trait d’ambre"] = {
276892,
304376,
313630,
313680,
},
["Zelling est proche"] = {
276897,
},
["Arme vivante"] = {
276905,
276912,
276922,
},
["Sous l’eau"] = {
276916,
387359,
},
["Stress"] = {
276919,
277034,
},
["Summon Swiftwing - Extra Action Button"] = {
276920,
},
["Barrière voilée"] = {
276924,
},
["Belles bombes de blattes"] = {
276928,
},
["Appel de Falstad"] = {
276935,
},
["Jaillissement sanguin"] = {
276936,
276938,
276958,
},
["Sadisme"] = {
276939,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Cause perdue"] = {
276943,
},
["Dévoration d’existence"] = {
276944,
},
["Créer une gourde"] = {
276947,
},
["Dissimulation de Halford"] = {
276949,
},
["Annulation de Dissimulation de Halford"] = {
276951,
},
["Créer une gourde vide"] = {
276952,
},
["Figé de terreur"] = {
276953,
},
["Supprimer la gourde"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["Sublimation sanguine"] = {
276962,
},
["Planeur de secours"] = {
276964,
276967,
},
["Élan de confiance"] = {
276969,
},
["Flacon mystique"] = {
276970,
},
["Chaudron mystique"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["Rituel de déverrouillage"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Swiftwing Abilities - Empty (Cancel)"] = {
276982,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["Clarté"] = {
276989,
349029,
1216178,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Bouillonnement explosif"] = {
276994,
277005,
277007,
277092,
277094,
},
["Indicator Aura"] = {
277002,
},
["Le décor est planté"] = {
277013,
},
["La Complainte de la Banshee"] = {
277018,
},
["Swiftwing Abilities - Go To Banshee's Wail"] = {
277019,
},
["Swiftwing Abilities - Escort (Cancel)"] = {
277021,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Water Trail (Cosmetic)"] = {
277028,
},
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["Âme de brume"] = {
277040,
},
["Salve saumâtre"] = {
277042,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["Invocation d’Halford Verroctone"] = {
277053,
277054,
},
["Invocation de bouillonnement explosif"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["Dissimulation de Halford sur les ponts inférieurs"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["Récolte funèbre"] = {
277079,
377514,
1235261,
1242654,
1244519,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["Piétinement gluant"] = {
277109,
387481,
},
["Validation de carpe d’eau"] = {
277110,
},
["Frappe vertébrale"] = {
277114,
},
["Filet hameçonné"] = {
277115,
280491,
},
["Rot Slime Cosmetic"] = {
277117,
},
["Malédiction d’impuissance"] = {
277118,
},
["Infection vivante"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["Offrir l’essence abjecte"] = {
277122,
},
["Portail : Strangleronce"] = {
277125,
},
["Portail : fjord Hurlant"] = {
277126,
},
["Plongée en haute mer"] = {
277129,
279891,
},
["Remplacement d’animation de descente"] = {
277136,
},
["Pourriture suintante"] = {
277147,
277148,
},
["Rapport de reconnaissance"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Ténèbres murmurantes"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["Annulation de l’invocation d’Halford"] = {
277159,
},
["Ping de loyaliste de Zul"] = {
277160,
284337,
},
["Brume fétide"] = {
277167,
},
["Descente et téléportation"] = {
277168,
277172,
277174,
277184,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Ping Flynn et Taelia, JdR"] = {
277180,
},
["Insigne de gladiateur"] = {
277181,
277182,
345229,
345230,
},
["Écusson de gladiateur"] = {
277185,
345228,
},
["Emblème de gladiateur"] = {
277187,
345231,
357596,
},
["Marteau hardi"] = {
277188,
},
["Nova radieuse"] = {
277195,
430218,
430224,
430226,
},
["En joue"] = {
277198,
279937,
},
["Ping Orphan"] = {
277200,
},
["Annulation de flacon d’invisibilité"] = {
277205,
},
["La Sinueuse"] = {
277212,
},
["Abandon du Bon Corleone"] = {
277213,
},
["Définir l’icône de vignette"] = {
277217,
277222,
},
["Trait givre-sort"] = {
277218,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["Frappe-sort"] = {
277221,
},
["Âme tourmentée"] = {
277225,
347017,
386251,
386309,
1291793,
1291794,
1291795,
1306916,
},
["Biolumi-nuisance"] = {
277227,
},
["Gagné par la corruption"] = {
277232,
},
["Charge bondissante d’orbe de sang"] = {
277240,
},
["Casque de plongée solide"] = {
277241,
279190,
},
["Symbiote de G’huun"] = {
277242,
277261,
277264,
277566,
},
["Summon Pursuit 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Trait corrupteur"] = {
277250,
364649,
404904,
404905,
},
["Balles en azérite"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Invocation de Pike et Taelia"] = {
277256,
277257,
277263,
},
["Explosion 1"] = {
277258,
},
["Explosion 2"] = {
277262,
},
["Explosion 3"] = {
277265,
},
["Conversation finale"] = {
277266,
},
["Explosion 4"] = {
277267,
},
["Délivrance de la pression"] = {
277268,
},
["Chapitre 2"] = {
277270,
},
["Destruction ténébreuse"] = {
277274,
277275,
317545,
317546,
},
["Destruction naturelle"] = {
277276,
277277,
},
["Destruction solaire"] = {
277278,
277279,
},
["Destruction arcanétique"] = {
277280,
277281,
},
["Appuyée sur la faux de jardinage"] = {
277283,
},
["Explosif improvisé"] = {
277289,
},
["Coutelas rouillé"] = {
277301,
},
["Marteau rebondissant"] = {
277305,
},
["Trait sorcesang"] = {
277308,
},
["Entaille terrestre"] = {
277310,
277311,
289585,
289586,
},
["Ping Undead Refugee RP (Bank)"] = {
277313,
},
["Blocker: Do Not Spawn Additional Deckhands For Me Yet"] = {
277314,
},
["Spawn Deckhand For Me"] = {
277316,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["Lueur jaune"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["Effet visuel de mort"] = {
277337,
},
["Chassé par l’équipage"] = {
277341,
},
["Soulagement"] = {
277343,
312749,
314342,
321046,
321052,
321054,
333724,
333751,
333756,
333757,
348559,
},
["Jaillissement d’azérite mineur"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Venin tourbillonnant"] = {
277347,
},
["Examine les livres"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["Invocation de Poodad"] = {
277360,
},
["Souffle tempête-de-sort"] = {
277361,
},
["Ancre personnelle"] = {
277362,
277406,
277425,
},
["Subjugation surpuissante"] = {
277365,
},
["Trap Triggered"] = {
277367,
319446,
354273,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["Trap - Ride"] = {
277377,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["Bombe d’azérite"] = {
277387,
277390,
277686,
277946,
281161,
},
["Invocation de Geya’rah"] = {
277388,
277389,
},
["Fracasse-sort"] = {
277391,
},
["Flèches d’ombrelien"] = {
277392,
},
["Charge chercheuse"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["Absorption de projectile d’azérite"] = {
277401,
277408,
277410,
277411,
278690,
278701,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
287807,
},
["Piquants d’azérite perforants"] = {
277414,
277417,
},
["Notes de Zenbaro"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Trapped! (Cancel)"] = {
277421,
},
["Volée de rhum explosif"] = {
277422,
277423,
277426,
},
["Toxine prédatrice"] = {
277424,
277431,
},
["Ignorer la sécurité"] = {
277439,
},
["Tir d’azérite"] = {
277441,
299723,
},
["Ombre de Gorak Tul"] = {
277443,
},
["Summon Bunny Trap"] = {
277444,
},
["Rébellion"] = {
277447,
},
["Artillerie d’azérite"] = {
277450,
277465,
},
["Prolongation !"] = {
277451,
1213139,
1213656,
},
["Invocation d’un objet de prime"] = {
277453,
277456,
},
["Baa’l"] = {
277461,
278060,
278061,
},
["Plaie des héros"] = {
277463,
},
["Production d’air"] = {
277467,
},
["Micro-gestion"] = {
277472,
},
["Chair à pâté"] = {
277475,
277477,
},
["Sectionnement"] = {
277476,
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Bond lacérant"] = {
277478,
277487,
1239651,
1239652,
},
["Rune d’accélération"] = {
277484,
277485,
},
["Croissance instable"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["Choc affaiblissant"] = {
277491,
336834,
1236957,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Summon Falstad (Rescue)"] = {
277504,
},
["Final Scene"] = {
277512,
},
["Choc surprise"] = {
277515,
},
["Tome-nade"] = {
277520,
},
["Héritage des Malvoie"] = {
277522,
},
["Toucher les ailes"] = {
277531,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["Allume la mèche !"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["Administrer le remède"] = {
277546,
},
["Ensemble : habit des eaugures"] = {
277554,
311272,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["Épuisement alchimique"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["Bateau d’accostage"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["Déchirure sanguinaire"] = {
277569,
},
["Bouclier vrykul"] = {
277570,
449827,
},
["Chili de Haw’li"] = {
277572,
},
["Volée meurtrière"] = {
277577,
277579,
},
["Jonction d’esprit"] = {
277582,
},
["Brûlure de chili"] = {
277583,
},
["Expulsion sanguine"] = {
277589,
277590,
},
["Pousser la pierre runique"] = {
277609,
},
["Barrage du serpent"] = {
277611,
},
["Water Wall (Caster Only)"] = {
277612,
},
["Invasion"] = {
277614,
279483,
280771,
280774,
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
291261,
291262,
291629,
295055,
295057,
},
["Déflagration de Martelutte"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["Question désarmante"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["Brûler le bois"] = {
277628,
},
["Nova sorcesang"] = {
277633,
},
["Morsure du cobra"] = {
277634,
277635,
277916,
},
["Résistance à l’épreuve"] = {
277636,
278122,
278124,
386029,
386030,
},
["Fureur infinie"] = {
277638,
278130,
278134,
413622,
413623,
},
["Onde sismique"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["Bouche-trou de puissance"] = {
277641,
},
["Chaos absolu"] = {
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["Visée précise"] = {
277651,
277957,
277959,
},
["Bestialité"] = {
277653,
277966,
277969,
},
["Sillon de braises"] = {
277656,
277700,
277703,
},
["Crues bienfaisantes"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["Tunnel de glace"] = {
277663,
277902,
277904,
},
["Bénédiction de Niuzao"] = {
277665,
278535,
},
["Résonance ancestrale"] = {
277666,
277926,
277942,
277943,
},
["Afflux de vie"] = {
277667,
278564,
286276,
287472,
399226,
399230,
418167,
418247,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280369,
280370,
280371,
280452,
280942,
281418,
299913,
320642,
335397,
337177,
339271,
339496,
345174,
353941,
},
["Coup de pied circulaire fulgurant"] = {
277669,
278707,
278710,
},
["Noyer le passé"] = {
277670,
277924,
281255,
},
["Choc synaptique"] = {
277671,
277958,
277960,
313182,
313184,
319309,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Incandescence rayonnante"] = {
277674,
278138,
278142,
278145,
278147,
},
["Défense judicieuse"] = {
277675,
278573,
278574,
278642,
},
["Incursion expéditive"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Droit divin"] = {
277678,
278519,
278523,
},
["Don d’absolution"] = {
277680,
},
["Lumière éternelle"] = {
277681,
1249233,
},
["Apparitions malveillantes"] = {
277682,
},
["MOTHER Trash Start"] = {
277688,
},
["Son de cloche"] = {
277689,
281716,
},
["MOTHER Trash End"] = {
277690,
},
["Pre Faceless Devourer"] = {
277691,
277693,
},
["Pre Zul"] = {
277692,
277694,
},
["Pre Disc Boss Intro"] = {
277696,
},
["Pre Disc Boss Cats Intro"] = {
277697,
},
["Pre Disc Boss Selfies"] = {
277698,
},
["Pre Blood Elemental"] = {
277699,
},
["Cherche-lumière de fer"] = {
277704,
},
["Swiftwing Abilities - Start Bombing Run"] = {
277710,
},
["Tenue rituelle"] = {
277712,
},
["Outre"] = {
277713,
},
["Swiftwing Abilities - Bombing Run (Cancel Both)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["Pierre de foyer de Hurlevent"] = {
277745,
},
["Mother Override Display Power"] = {
277746,
},
["Voile d’arcaniste"] = {
277748,
},
["Lueur sur les eaux"] = {
277749,
278064,
},
["Au final, c’est pas si mal"] = {
277753,
},
["Volonté du saccage-dragons"] = {
277755,
277756,
},
["Amélioration de vitesse"] = {
277757,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
281157,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["Volonté de G’huun"] = {
277768,
277770,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["Aspect de félidé"] = {
277773,
},
["Limon primordial"] = {
277775,
},
["Aspect d’accipitridé"] = {
277776,
},
["Aspect de théropode"] = {
277777,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["Rugissement de la troupe"] = {
277799,
},
["Dépose la bombe"] = {
277807,
},
["Peste gélifiée"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Hôte de G’huun"] = {
277816,
},
["Lames sauvages"] = {
277817,
277818,
},
["Orbe arctique"] = {
277824,
277825,
},
["Dagues gelées"] = {
277829,
277862,
},
["Antivenin"] = {
277863,
1292823,
},
["Couteau"] = {
277866,
279413,
282785,
},
["Venin glacial"] = {
277870,
388304,
},
["Valero"] = {
277873,
},
["Brunold"] = {
277874,
},
["Aerin"] = {
277875,
},
["Lapsus"] = {
277876,
},
["Royston"] = {
277877,
},
["Rase-bottes"] = {
277878,
},
["Péppi"] = {
277879,
},
["Gimzy"] = {
277880,
},
["Frankie"] = {
277881,
},
["TwoSocks"] = {
277882,
},
["Karyn"] = {
277883,
},
["Barbe-Infâme"] = {
277885,
},
["Sylvester"] = {
277886,
},
["Deshi"] = {
277887,
},
["Lumèche"] = {
277888,
},
["Piko"] = {
277889,
},
["Vizio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Li l’Ancien"] = {
277892,
},
["Yuké"] = {
277893,
},
["Longues-Pattes"] = {
277894,
},
["Nizhoni"] = {
277895,
},
["Taz’anga"] = {
277896,
},
["Manape"] = {
277897,
},
["Arwan"] = {
277898,
},
["Increased Auto Attack Crit"] = {
277903,
},
["Récompense de clémence"] = {
277906,
},
["Zone de poursuite"] = {
277908,
277919,
},
["Invocation d’un engin de siège"] = {
277910,
279618,
303496,
},
["Enchaînement aspergeant"] = {
277917,
},
["Carry Azerite Chuck"] = {
277918,
279682,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["Tornade de shurikens"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["8.0 Stormsong - Aura [DNT] - 00 - (MDE)"] = {
277929,
},
["Fettered Sea Jelly"] = {
277930,
},
["Marmite de soupe de tortue"] = {
277931,
},
["8.0 Stormsong - Aura [DNT] - 03 - (MDE)"] = {
277932,
},
["8.0 Carry Two Rag Dolls"] = {
277933,
},
["Sabertron Activate"] = {
277934,
},
["8.0 Stormsong - AOE Effect [DNT] - 01- (MDE)"] = {
277935,
},
["Soap Bubbles"] = {
277936,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["Poupées de chiffon"] = {
277940,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["Trombecœur"] = {
277945,
},
["14e anniversaire de WoW"] = {
277952,
},
["Ensemble : armure jouet"] = {
277955,
277956,
},
["Porte un harpon"] = {
277962,
},
["Fardeau insoutenable"] = {
277971,
353435,
353436,
},
["Trait de boue"] = {
277974,
1287586,
},
["Salve de traits de boue"] = {
277975,
},
["Jaillissement viral"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Malédiction venimeuse"] = {
277981,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["Éventail de lames empoisonnées"] = {
277991,
},
["Invocation de San’layn"] = {
277993,
},
["Enchaînement nocif"] = {
277996,
289650,
323623,
343353,
},
["Surcharge de puissance"] = {
277997,
278008,
302197,
302201,
302204,
389179,
},
["Activation de la boîte à secret de Yogg-Saron"] = {
278000,
278001,
},
["Récompense - Haut fait - Dévoreur fétide"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["Chassé par les San’layn"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Light on the Waters, ping RP"] = {
278011,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["Annuler glas lugubre"] = {
278016,
},
["Servobras sous tension"] = {
278017,
278018,
},
["Override Display Power"] = {
278021,
279748,
279749,
},
["Retrait de heaume"] = {
278025,
},
["Rune 01 Activated"] = {
278030,
},
["Rune 02 Activated"] = {
278031,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
},
["Rune 04 Activated"] = {
278034,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["Bateau vers Funesterre"] = {
278041,
},
["Repoussement de Magni"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["Arrivée empreinte de Lumière"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["Sculpte-sang"] = {
278053,
},
["Ensemble d’actions"] = {
278054,
},
["Orbe de sculpte-sang chargé"] = {
278055,
},
["Explosion de sang volatil"] = {
278057,
451292,
},
["Bottes-fusées"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["Élan titanesque"] = {
278067,
},
["Surcharge titanesque"] = {
278070,
382822,
},
["Dreven Personal Phase"] = {
278071,
},
["Morsure de foudre"] = {
278072,
1290797,
1308838,
},
["Rune 01 State Toggle"] = {
278073,
},
["Fardeau partagé"] = {
278075,
},
["Inoculation d’anticorps mutants"] = {
278081,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["Anticorps mutants"] = {
278086,
278088,
278102,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["Contrecoup runique"] = {
278094,
402884,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["TEST - Always Storm Sky - Debug Mode"] = {
278099,
},
["Val’kyr"] = {
278107,
},
["Prouesse critique"] = {
278108,
278109,
},
["Infection terrassante"] = {
278110,
},
["Seringue d’infirmité consanguine"] = {
278112,
},
["Retrait de Val’kyr"] = {
278114,
},
["Apprentissage de Val’kyr"] = {
278116,
},
["Chambre du Cœur atténuée"] = {
278129,
283760,
},
["Sabre tempête-d’acier"] = {
278131,
278132,
278133,
},
["Invocation de requin"] = {
278136,
},
["Frappe de marteau-tempête"] = {
278137,
278189,
278191,
},
["Corpuscule frénétique"] = {
278140,
},
["Traînée de poussière d’ancre personnelle"] = {
278141,
},
["Frénésie furieuse"] = {
278144,
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Coup frénétique"] = {
278148,
},
["Gros sabots"] = {
278149,
},
["Régression systématique"] = {
278152,
},
["Segments de Vide"] = {
278153,
},
["Puissance rémanente"] = {
278154,
345905,
},
["Puissante rémanente de Xalzaix"] = {
278155,
},
["Puissance débridée"] = {
278156,
},
["Regard de Xalzaix"] = {
278158,
279924,
293822,
},
["Voile de Xalzaix"] = {
278159,
},
["Tentacule de G’huun vaincu"] = {
278161,
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["Bateau depuis Funesterre"] = {
278165,
},
["Invocation de Trombecœur pour le transport"] = {
278168,
},
["Invocation de cercueil"] = {
278170,
278171,
},
["Cosse d’épines"] = {
278173,
278174,
},
["Ronces lacérantes"] = {
278175,
},
["Invocation de feu follet"] = {
278179,
282627,
282628,
282631,
284643,
284658,
},
["Lianes enserrantes"] = {
278180,
278181,
358170,
358171,
},
["Destination… Zeb’ahari"] = {
278187,
},
["Destination… Retour à Atal’Gral"] = {
278197,
},
["Souffle terrestre"] = {
278198,
285200,
285231,
},
["Pelote de ronces"] = {
278200,
278202,
},
["Regard oblitérateur"] = {
278201,
278764,
},
["Bâton de foudre"] = {
278205,
278206,
278207,
301502,
301503,
311249,
311250,
356703,
359032,
372142,
372839,
374873,
374875,
386178,
386179,
386180,
396282,
396284,
396289,
396290,
443471,
443472,
443473,
443498,
443503,
1249381,
1316412,
1316413,
1316415,
},
["Protection des San’layn"] = {
278208,
},
["Vol de San’layn"] = {
278211,
},
["Rênes"] = {
278216,
285621,
286334,
},
["Diriger"] = {
278217,
},
["Vocation du Vide"] = {
278218,
307376,
},
["Transe du Vide"] = {
278220,
},
["Check Bobber"] = {
278221,
},
["Aiguillons d’écorce"] = {
278227,
},
["Fureur du seigneur de la forêt"] = {
278231,
},
["Tremblement d’écran"] = {
278233,
345525,
362049,
419124,
423303,
425482,
437959,
472050,
1226538,
1245710,
1251161,
1251162,
1251163,
1308245,
},
["La pomme croquée"] = {
278234,
},
["Bénédiction de la mer"] = {
278235,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Chèvre morte"] = {
278241,
},
["Pierre de foyer de Grandpère Hiver"] = {
278244,
},
["La Risée écarlate"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Tempête de tranchefeuille"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Tempête aviaire"] = {
278251,
},
["Bénédiction de la Lumière éternelle"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Cavalier mort"] = {
278259,
},
["Vibro-amélioré"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Sagesse du seigneur de la forêt"] = {
278267,
},
["Fire Dissolve In"] = {
278268,
},
["Avion de Péppi"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["Bwonsamdi choisi"] = {
278278,
},
["Krag’wa choisi"] = {
278282,
},
["Téléporter les personnages-joueurs hors du donjon"] = {
278283,
470968,
470969,
1217414,
},
["Bénédiction de l’éternité"] = {
278285,
},
["Force de Kraulok"] = {
278287,
278288,
},
["Invocations abyssales"] = {
278289,
278294,
},
["Walk Replacement"] = {
278291,
},
["Maïs pourri"] = {
278292,
},
["Invocation de messager terrestre"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["Patate pourrie"] = {
278299,
},
["Pomme pourrie"] = {
278300,
312264,
312310,
313135,
317252,
},
["Citrouille pourrie"] = {
278301,
},
["Orange pourrie"] = {
278302,
},
["Melon pourri"] = {
278304,
},
["Ail pourri"] = {
278305,
},
["Navet pourri"] = {
278306,
},
["Courge pourrie"] = {
278307,
},
["Banane pourrie"] = {
278308,
},
["Morsure de la tombe"] = {
278316,
},
["Sillage du malheur"] = {
278317,
},
["Cri du capitaine gobelin"] = {
278319,
},
["Recouvert de singes"] = {
278320,
},
["Entaille puissante"] = {
278322,
400439,
},
["Epieu de chasse"] = {
278323,
},
["Répulsion du Vide"] = {
278332,
312712,
},
["Hymne angoissant"] = {
278343,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278346,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278686,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["Souillure infâme"] = {
278350,
386931,
},
["Haine sanglante"] = {
278356,
278359,
},
["Fureur hérissée"] = {
278364,
},
["Torche imbibée de poix"] = {
278367,
},
["Lumière diffuse"] = {
278369,
401503,
},
["Nuit noire"] = {
278373,
457058,
457280,
469637,
},
["Aiguisé"] = {
278376,
},
["Cruauté augmentée"] = {
278377,
278831,
},
["Sombre intensité"] = {
278378,
278379,
},
["Tempête aquatique"] = {
278381,
278382,
},
["Tempête roussie"] = {
278383,
},
["Appel de la trombe"] = {
278385,
},
["Instincts au cœur gelé"] = {
278388,
278389,
},
["Destination… Xibala"] = {
278391,
},
["Destination… Port de Zuldazar"] = {
278395,
},
["Tranche-artère"] = {
278396,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Téléportation du déchiqueteur au départ"] = {
278399,
},
["Vent impétueux"] = {
278400,
278403,
410873,
410997,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
279728,
},
["Ping Luci to Move"] = {
278405,
},
["Éruption vengeresse"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Chant de marins discordant"] = {
278410,
278412,
},
["Détecteur d’azérite de fortune"] = {
278411,
},
["Détecteur de poisson en monélite"] = {
278413,
},
["Lin battu par les marées grossièrement tricoté"] = {
278414,
},
["Éperons en foudrargent"] = {
278415,
},
["Pioche de mineur magnétique"] = {
278416,
},
["Pierre à aiguiser en platine"] = {
278417,
},
["Bâton de désenchantement"] = {
278418,
},
["Lentille kaléidoscopique"] = {
278419,
},
["Potion de pistage des herbes"] = {
278420,
},
["Offrande funéraire égarée"] = {
278421,
},
["Encrier cramoisi"] = {
278422,
},
["Corne de ralliement en ambre"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["Récupération de l’annihilateur de bestioles"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["Notes de chimiste"] = {
278428,
},
["Kimbul choisi"] = {
278446,
278797,
},
["Akunda choisi"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["Canalisation de gardien"] = {
278457,
},
["Reconstruction d’effigie"] = {
278474,
278476,
278602,
},
["Arme runique éternelle"] = {
278479,
278534,
278543,
},
["Givre funeste"] = {
278480,
278603,
},
["Ulcérations"] = {
278482,
},
["Tribut"] = {
278483,
1225027,
1225035,
1225036,
1225037,
},
["Ossements des damnés"] = {
278484,
279502,
279503,
},
["Ultime surprise"] = {
278489,
279606,
},
["Lames assoiffées"] = {
278493,
278729,
278736,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Planeur de tempête"] = {
278499,
},
["Rayon de rage pure"] = {
278500,
279442,
},
["Cycle de liens"] = {
278502,
278766,
278769,
389718,
},
["Soleil de plomb"] = {
278505,
279070,
},
["Fragments lunaires"] = {
278507,
279641,
415169,
},
["Mains de chirurgien"] = {
278508,
},
["Lacérations frénétiques"] = {
278509,
279468,
279471,
},
["Régénération sanglante"] = {
278510,
279536,
279537,
},
["Courroux du gardien"] = {
278511,
279540,
279541,
},
["Saumon de minuit"] = {
278512,
278517,
},
["Gangrène"] = {
278514,
},
["Malaria"] = {
278516,
},
["Prendre une canette de Kaja’Cola"] = {
278518,
},
["Deadliest Cache: Summon Hook"] = {
278520,
},
["Deadliest Cache: Summon Line"] = {
278521,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["Canette de Kaja’Cola extra fort"] = {
278524,
},
["Lancer une canette de Kaja’Cola extra fort"] = {
278525,
278526,
},
["Chef de meute"] = {
278528,
452155,
452195,
},
["Frénésie dévorante"] = {
278529,
279607,
297896,
297897,
298424,
298428,
305915,
310402,
310403,
313720,
315194,
384724,
384725,
384764,
388473,
388474,
388954,
455281,
458920,
467137,
1264670,
1264678,
1264755,
1307765,
1307768,
},
["Rechargement rapide"] = {
278530,
431156,
1272136,
},
["Survie en terre hostile"] = {
278532,
279589,
},
["Combat singulier"] = {
278533,
279591,
279593,
},
["Étincelle galvanisante"] = {
278536,
279080,
279081,
},
["Écho explosif"] = {
278537,
},
["Propagation enflammée"] = {
278538,
279084,
},
["Esprit avivé"] = {
278539,
279715,
383499,
383501,
},
["Étreinte algide"] = {
278542,
279684,
279685,
},
["Le Banc de Sable"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Fétiche d’âme"] = {
278551,
278556,
278561,
278563,
278567,
},
["Tout le monde sur le pont !"] = {
278552,
278555,
278568,
1239350,
1239859,
},
["Pierre de foyer du Cavalier sans tête"] = {
278559,
},
["Enseignements de Niuzao"] = {
278569,
278767,
383714,
383733,
},
["Plaies et furoncles"] = {
278570,
},
["Actions insaisissables"] = {
278571,
279605,
387046,
387047,
},
["Bras fatigués"] = {
278572,
},
["Bottes à bout renforcé"] = {
278575,
},
["Elévation spirituelle"] = {
278576,
279603,
},
["Soudoyer à l’aide de bonbons"] = {
278578,
},
["Tacle glissé"] = {
278579,
278621,
278644,
},
["Frappes méridiennes"] = {
278580,
391330,
},
["Tooltip Test"] = {
278588,
},
["Amarrage forcé"] = {
278592,
278601,
278604,
},
["Grâce du justicier"] = {
278593,
278784,
278785,
},
["Éveil de l’aube"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["Poussée de bouclier"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["Détermination de l’avant-garde"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Personal Clone Desummon"] = {
278616,
280853,
},
["Inquisiteur implacable"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["Sermon condescendant"] = {
278629,
278904,
313267,
},
["Luminescence rémanente"] = {
278643,
279245,
390685,
},
["Mot de guérison"] = {
278645,
},
["Taloc Override Display Power"] = {
278647,
},
["Faveur de Jani"] = {
278650,
288579,
288614,
},
["Flamme sacrée"] = {
278655,
279434,
444548,
451604,
451605,
451606,
},
["Phénix spectral"] = {
278656,
},
["Carton rouge"] = {
278660,
278669,
278673,
},
["Chœur dément"] = {
278661,
279572,
},
["Asphyxie sournoise"] = {
278666,
279703,
385478,
394664,
},
["Torrent de plumes"] = {
278672,
278679,
331047,
331048,
},
["Frappe Carentan"] = {
278674,
},
["Paradis perdu"] = {
278675,
278962,
},
["Botte secrète"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["Nectar bizarre"] = {
278678,
},
["Prélude à la danse"] = {
278681,
278981,
382505,
470677,
470678,
},
["Pression des profondeurs"] = {
278682,
},
["Fatalité inexorable"] = {
278683,
279720,
305128,
321432,
407295,
407341,
407343,
407346,
407347,
407348,
411784,
},
["Harmonie naturelle"] = {
278697,
279027,
281823,
443442,
},
["Force profane"] = {
278698,
},
["Lancer de grog"] = {
278699,
278702,
278706,
283125,
283138,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Vague abyssale"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["Appel de Wa’mundi"] = {
278712,
},
["Constitution abjecte"] = {
278714,
},
["Esprits jaillissants"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["Dynamisation rapide"] = {
278716,
},
["Préhension de sang"] = {
278717,
278724,
278742,
278746,
},
["Pressure Point (Passive)"] = {
278718,
},
["Tempête fracassante"] = {
278719,
279513,
279515,
},
["Soubresaut fébrile"] = {
278721,
1260209,
},
["Appel effroyable"] = {
278727,
279650,
},
["Supplantation de l’annihilateur de bestioles"] = {
278728,
},
["Fait une offrande"] = {
278730,
},
["Écho sonique"] = {
278731,
},
["Lame aiguisée"] = {
278734,
312415,
318001,
},
["Météore démoniaque"] = {
278737,
387396,
},
["Savoir interdit"] = {
278738,
279665,
279666,
300053,
300055,
324113,
324114,
355811,
356029,
359015,
371352,
371356,
371357,
371358,
389840,
389842,
394766,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["Supplantation de la bombe de farine"] = {
278739,
},
["Chœur de sirènes"] = {
278743,
278744,
},
["Tumulte retentissant"] = {
278747,
278931,
387569,
387570,
},
["Enfer chaotique"] = {
278748,
279672,
279673,
},
["Désespoir poignant"] = {
278755,
},
["Cœur d’Azeroth renforcé"] = {
278756,
},
["Rage débordante"] = {
278757,
278840,
278841,
},
["Déluge intrépide"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["Supplantation des phéromones d’abeille"] = {
278759,
},
["Représailles cruelles"] = {
278760,
278991,
278999,
},
["Forteresse inébranlable"] = {
278765,
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Zandalar Arena Reaction Trigger - Low Health"] = {
278770,
},
["Zandalar Arena Reaction Trigger"] = {
278771,
},
["Ravage plasmique"] = {
278772,
278773,
},
["Arène - déclencheur de réaction (santé basse)"] = {
278775,
},
["Arène - déclencheur de réaction"] = {
278776,
},
["Présence horrifiante"] = {
278777,
},
["Examine le corail"] = {
278778,
},
["Boit goulûment"] = {
278779,
},
["Engin de distorsion gnome"] = {
278780,
279275,
},
["Sang gargouillant"] = {
278781,
278783,
278787,
},
["Collecte des phéromones d’abeille"] = {
278782,
},
["Récupération de la dynamite"] = {
278791,
},
["Destruction d’épine de l’âme"] = {
278792,
},
["Annuler tous les sorts de scène d’Azeroth"] = {
278793,
},
["Looted Treasure"] = {
278794,
},
["Ping Amaki Trolls"] = {
278798,
},
["Ordre du roi-lichen"] = {
278799,
278802,
278805,
},
["Activation du projecteur"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Raie de la Grande mer"] = {
278803,
},
["Ruse du Lion"] = {
278806,
},
["Eau empoisonnée"] = {
278811,
},
["Grâce du Lion"] = {
278812,
278815,
},
["Flaque paralysante"] = {
278816,
},
["Piège de l’ambre"] = {
278818,
279558,
},
["Filet épais"] = {
278822,
},
["Spirale de morilles"] = {
278825,
},
["Guide de Battle for Azeroth"] = {
278833,
281576,
},
["Deuillemousse a faim"] = {
278837,
278847,
},
["Éruption sanguine"] = {
278848,
278850,
278853,
278857,
278861,
},
["Portail : Hurlevent, quais"] = {
278851,
},
["Dédicace de livre"] = {
278858,
},
["Gelure des runes"] = {
278859,
278862,
},
["Réaction de sang de mer"] = {
278863,
},
["Turbo-chargé"] = {
278864,
278865,
},
["Tranche et crache"] = {
278866,
},
["Pylône électrique mécanique"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["Lancer de verre tiki"] = {
278872,
278879,
},
["Voile spectral"] = {
278873,
},
["Antennes conductrices"] = {
278874,
278875,
},
["Tentacule venimeux"] = {
278876,
278877,
},
["Rosée bourdonnante"] = {
278878,
},
["Hémorragie violente"] = {
278881,
278884,
278886,
278890,
278893,
},
["Supplantation du seau de lait"] = {
278892,
},
["Piège d’herboristerie - Épine de sirène - Alliance"] = {
278896,
},
["Grain en bouteille"] = {
278897,
278898,
},
["Invocation d’insectes de sang"] = {
278899,
},
["Piège d’herboristerie - Épine de sirène - Horde"] = {
278900,
},
["Abdomen de luisant"] = {
278903,
},
["Bioluminescent"] = {
278905,
291111,
291113,
291115,
291118,
291120,
441340,
},
["Écaille brise-pierres"] = {
278907,
},
["Empennage infaillible"] = {
278908,
278930,
},
["Dent finement crantée"] = {
278909,
278911,
},
["Archéologie de Battle for Azeroth"] = {
278912,
},
["Lancer de poisson-globe luminescent"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Prison de runes fantomatiques"] = {
278914,
},
["Fétiche crâne sinistre"] = {
278915,
},
["Pierre de foyer de Heyman"] = {
278916,
278949,
},
["Laitance gélatineuse"] = {
278918,
},
["Send Pike Event"] = {
278921,
},
["Offrir du fouette-troll"] = {
278922,
},
["Offrir du punch des cavernes"] = {
278923,
},
["Offrir du bwonzombie"] = {
278924,
},
["Offrir du gin de Zul"] = {
278925,
},
["Kul Tiras Arena Crowd Boos (Sound Only)"] = {
278926,
},
["Désamorçage"] = {
278927,
285353,
298538,
298555,
298557,
440034,
},
["Offrir du mojo’ito"] = {
278928,
},
["Offrir du jus de Jani"] = {
278929,
},
["Offrir de l’Amani Mule"] = {
278932,
},
["Effusion détonante"] = {
278933,
278934,
},
["Kul Tiras Arena Crowd Cheers (Sound Only)"] = {
278937,
305253,
},
["Illusion malveillante"] = {
278938,
278995,
},
["Champignon statique"] = {
278939,
},
["Balayage violent"] = {
278947,
289384,
403790,
},
["Griffes bondissantes"] = {
278948,
278950,
},
["Esprit déliquescent"] = {
278961,
},
["Lightning Dissolve Out"] = {
278965,
283844,
},
["Deckstrier flamboyant"] = {
278966,
},
["Charge ailée"] = {
278967,
},
["Disparition de Jaina"] = {
278970,
278983,
278984,
},
["Présence démoralisante"] = {
278972,
278974,
},
["Éclair dans la tempête"] = {
278977,
278978,
},
["Méduse des vagues"] = {
278979,
},
["Souffle dans le cor"] = {
278987,
},
["Rage sanguinaire"] = {
278990,
},
["Sujet : Shandris Pennelune"] = {
278996,
},
["Coupe"] = {
279003,
306389,
328799,
1218540,
1222853,
},
["Attaque cardiaque"] = {
279007,
341966,
},
["Pulvérisation d’essence"] = {
279013,
},
["Choc cardiaque"] = {
279014,
279015,
279016,
},
["Vase enflammée"] = {
279017,
417498,
1301198,
},
["Teleport + Abandon"] = {
279018,
},
["Premier fragment trouvé"] = {
279021,
},
["Deuxième fragment trouvé"] = {
279022,
},
["Troisième fragment trouvé"] = {
279023,
},
["Quatrième fragment trouvé"] = {
279024,
},
["Invocation d’ensorceleuse"] = {
279025,
280244,
280273,
280275,
},
["Harmonie naturelle : Feu"] = {
279028,
},
["Harmonie naturelle : Givre"] = {
279029,
},
["Projection de carburant"] = {
279031,
279032,
292902,
},
["Harmonie naturelle : Nature"] = {
279033,
},
["Drapeau du canoë de Zem’lan"] = {
279038,
},
["Fusées G6 !"] = {
279040,
279041,
},
["Drones réparateurs d’élite L3"] = {
279044,
},
["World Quest Boat (Empty)"] = {
279046,
},
["Arène - déclencheur de réaction (agonie, santé basse)"] = {
279047,
},
["Invocation d’un ara de monte"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["Retrait du flacon d’invisibilité"] = {
279053,
},
["Éruption de pétrole brut"] = {
279055,
279064,
279068,
},
["Armement mystique animé"] = {
279057,
279059,
},
["Coup de chope"] = {
279060,
303467,
305027,
},
["Tonneau cible gnolle"] = {
279063,
},
["Biscuit pour familier spectral"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["Accélération du temps"] = {
279067,
403912,
405671,
},
["Au rythme de la musique"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Invocation de totem de fête"] = {
279072,
},
["Méduse disco"] = {
279073,
},
["Foyer d’Akunda"] = {
279076,
},
["Brasier d’Akunda"] = {
279077,
},
["Le coup d’État"] = {
279079,
279082,
},
["Crâne de voyageur"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["Dans le Zocalo"] = {
279085,
},
["Loa piégé"] = {
279086,
},
["Terrasse de l’Artisanat"] = {
279088,
},
["Le début de la fin"] = {
279089,
},
["Plongée profonde"] = {
279090,
},
["Gosier mouillé"] = {
279091,
},
["Combustion des bestioles"] = {
279092,
},
["Fait partie de l’Alliance"] = {
279099,
},
["Lancer un engin explosif"] = {
279100,
},
["Afficher Vorrik dans la grotte"] = {
279102,
},
["Sauver le pterreurdactyle"] = {
279103,
},
["Annuler le camouflage"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
332271,
},
["Elekk de monte"] = {
279119,
},
["Invocation d’engin explosif"] = {
279120,
},
["Engin explosif"] = {
279121,
},
["Skybox Aura"] = {
279122,
},
["Phasing"] = {
279123,
279124,
279125,
279126,
279127,
279128,
},
["Lamotte"] = {
279129,
},
["Diriger le sous-marin"] = {
279130,
279131,
},
["Flèche d’immolation"] = {
279135,
},
["Pulvérisateur de graisse"] = {
279137,
402237,
},
["Barrissement d’appel"] = {
279139,
279144,
},
["Invocation d’elekk de guerre"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["Potion de bataille d’Intelligence"] = {
279151,
279162,
279163,
279164,
},
["Potion de bataille d’Agilité"] = {
279152,
279159,
279160,
279161,
},
["Potion de bataille de Force"] = {
279153,
279168,
279169,
279170,
},
["Potion de bataille d’Endurance"] = {
279154,
279165,
279166,
279167,
},
["Crawg Eating"] = {
279156,
},
["Planque de Heyman"] = {
279158,
},
["Brutus"] = {
279171,
},
["Combat à mort"] = {
279172,
279193,
279194,
},
["Aérosol de crème solaire"] = {
279173,
},
["Siège de Boralus"] = {
279174,
},
["Invocation de caisse en fer"] = {
279175,
279176,
},
["Repos des rois"] = {
279178,
},
["Laisser mourir le passé"] = {
279198,
},
["Coup de clé à molette"] = {
279199,
468932,
},
["Anguille abyssale"] = {
279205,
},
["Bourdon des alizés"] = {
279206,
},
["Épervier de Corlain"] = {
279207,
},
["Porcelet de Drustvar"] = {
279208,
},
["Queue-de-coton frénétique"] = {
279209,
},
["Glisseuse croc-de-fiel"] = {
279210,
},
["Ara à grandes ailes"] = {
279211,
},
["Chien de prairie mécanique"] = {
279212,
},
["Jeune maccarbre"] = {
279213,
},
["Petit navrecorne"] = {
279214,
},
["Croque-mollets zandalari"] = {
279215,
},
["Larve de sanguivore"] = {
279216,
},
["Tragg le Curieux"] = {
279217,
},
["Mini Ben’fon"] = {
279218,
},
["Avorton ranishu"] = {
279219,
},
["Petit de Jani"] = {
279220,
},
["Crapaud des marécages"] = {
279221,
},
["Maléficieur maudit"] = {
279224,
372390,
},
["Bébé saurolisque"] = {
279225,
},
["Papillonneur bleu"] = {
279226,
},
["Pinceur d’eau douce"] = {
279227,
},
["Grenouille cramoisie"] = {
279228,
},
["Taverne de Torga"] = {
279229,
},
["Bernard-l’hermite spiralé"] = {
279230,
},
["Guêpe aiguillon des sables"] = {
279231,
},
["Cou’pa"] = {
279232,
},
["Flagellant carnivore"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Plus de boum"] = {
279235,
},
["Débris d’explosion"] = {
279236,
},
["Fléau de Zem’lan"] = {
279237,
279324,
},
["Champion des vulpérins"] = {
279238,
279327,
},
["Chevaucheur des dunes"] = {
279239,
279240,
279241,
279242,
279328,
},
["Lymphe écœurante"] = {
279244,
},
["Étourdir l’esprit"] = {
279246,
},
["Par le pouvoir des Loas !"] = {
279251,
280779,
},
["Chaleur rayonnante"] = {
279252,
},
["Carapace calcifiée"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["Nul n’est censé les ignorer"] = {
279257,
},
["Marathon de bibition"] = {
279258,
},
["Schiste chatoyant"] = {
279259,
},
["Lancer d’engrenages"] = {
279260,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
},
["Flag Rosaline Story"] = {
279265,
279798,
279799,
},
["Flancs argentés"] = {
279266,
},
["Requiné"] = {
279268,
},
["Charmeur"] = {
279270,
},
["Ouverture de la porte entoilée"] = {
279271,
},
["Doigt transperçant"] = {
279272,
},
["L’école de la pterreur"] = {
279273,
},
["Paku’ai"] = {
279274,
},
["Mortalité brutale"] = {
279278,
296146,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
308760,
312447,
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
406782,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
411184,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["[DNT] Large Boat Jump"] = {
279287,
281560,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
279295,
279296,
279297,
279298,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Révèle le désespoir"] = {
279301,
},
["Fureur du wyrm de givre"] = {
279302,
279303,
279306,
279307,
371747,
410790,
1229418,
1229441,
1256635,
1256655,
1265384,
},
["Organisation de la Torcanata"] = {
279304,
},
["Ranishu glouton"] = {
279305,
279310,
},
["Eau-de-lune des Parlépines"] = {
279308,
},
["La vie trouve toujours son chemin… vers la mort !"] = {
279309,
},
["Contre-espionnage de la 7e Légion"] = {
279311,
},
["Donner un gâteau aux fruits secs au brutosaure"] = {
279312,
},
["Récolte de champignons"] = {
279314,
},
["Contre-espionnage zandalari"] = {
279315,
279377,
279378,
279380,
},
["Gravé dans la pierre en lettres de sang"] = {
279316,
},
["Vraiment se faire la main"] = {
279317,
279376,
},
["La vengeance est un plat qui se mange vite"] = {
279318,
279375,
},
["Apocalypse des plus efficaces"] = {
279319,
279374,
},
["Bref répit"] = {
279320,
},
["On s’incline bien bas"] = {
279321,
},
["Les joies du vert"] = {
279322,
},
["Pêcheur des sables expert"] = {
279323,
},
["Émule de Vorrik"] = {
279325,
},
["Flag Ancel Chat"] = {
279326,
},
["Pilleur des sables"] = {
279329,
},
["Bombe écologique"] = {
279330,
},
["These Hills Sing"] = {
279333,
},
["La truffe dans la peau"] = {
279335,
},
["Essaim de moucherons"] = {
279336,
},
["La sombre essence d’accomplissement"] = {
279337,
},
["Téléportation vers Stromgarde"] = {
279340,
279518,
279519,
285403,
285404,
},
["Urgentiste"] = {
279341,
},
["Crise de nerfs"] = {
279342,
368396,
368416,
368477,
449201,
449202,
},
["+20 à l’ingénierie de Kul Tiras"] = {
279347,
},
["+20 à l’ingénierie de Zandalar"] = {
279349,
},
["Escroquerie au long cours"] = {
279353,
},
["Il pleut sur Port-Liberté"] = {
279358,
},
["Assistant numérique"] = {
279359,
},
["Légendes des Eaugures"] = {
279360,
},
["Gantelet obstiné"] = {
279361,
},
["Sporobombe"] = {
279363,
279367,
},
["Dégradation et déshonneur"] = {
279364,
},
["Goutte d’azérite"] = {
279365,
},
["Ensorcelant"] = {
279366,
281875,
352610,
352619,
},
["Gobeuse mécanique"] = {
279368,
},
["Cache mortelle"] = {
279369,
},
["Tarentule géante"] = {
279371,
},
["Reine cobra"] = {
279372,
},
["Assemblage de Smilotron"] = {
279373,
},
["Ça brille !"] = {
279379,
},
["Téléportation vers Ar’gorok"] = {
279382,
279499,
279500,
285379,
285380,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
279698,
279710,
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Gorak Tul Exit [DNT]"] = {
279388,
},
["Sort de secours"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["Flag Icon Unlock"] = {
279398,
},
["Peau antique"] = {
279399,
279400,
},
["Lancer de grenade !"] = {
279404,
279409,
},
["Armure de ferrailleur vulpérin"] = {
279407,
},
["Bannière de bataille volduni"] = {
279408,
},
["Dur-à-cuire"] = {
279411,
},
["Mélodie apaisante"] = {
279412,
331852,
331904,
331905,
345812,
346013,
},
["Front de guerre : la bataille de Stromgarde"] = {
279414,
279443,
},
["Frénésie de peste"] = {
279415,
1259132,
1259141,
1259143,
},
["Pièce du boucher"] = {
279416,
279426,
},
["Soldat aguerri"] = {
279423,
},
["Ornithosaure perdu"] = {
279433,
},
["Bébé crogg"] = {
279435,
},
["Ébranlement sismique"] = {
279438,
279439,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
410292,
},
["De part en part"] = {
279447,
},
["Demander des comptes"] = {
279448,
},
["Flash d’appareil photo"] = {
279451,
},
["Tir étrangleur"] = {
279452,
279453,
},
["Falcilusk du conquérant"] = {
279454,
},
["Mustang des hautes-terres"] = {
279456,
},
["Mustang des hautes-terres dressé"] = {
279457,
},
["Flûte égarée"] = {
279458,
},
["Sourire éclatant"] = {
279462,
279463,
},
["Vengeur du Crépuscule"] = {
279466,
},
["Bondisseur rochecorne"] = {
279467,
},
["Molosse éternel de Qinsho"] = {
279469,
},
["Frappes des mers"] = {
279470,
279472,
},
["Navrecorne pâle"] = {
279474,
},
["Hache runique sombre"] = {
279479,
},
["Bouleversement temporel"] = {
279482,
},
["Souvenir"] = {
279486,
315116,
335957,
335967,
336285,
340425,
340429,
434318,
442980,
443034,
443060,
457305,
457321,
457876,
1304189,
},
["En flammes"] = {
279489,
279491,
279494,
279501,
279925,
369921,
369924,
386682,
424836,
424838,
1227580,
1227581,
1301417,
},
["Lance-filet automatique 5000"] = {
279490,
},
["Rejouer la menace trolle de sang"] = {
279493,
},
["Launch Unlock Scenario"] = {
279496,
},
["Une sorcière !"] = {
279509,
279545,
},
["Brume de sang"] = {
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["Taillade sauvage"] = {
279527,
},
["Genn"] = {
279530,
},
["Promenade submergée"] = {
279535,
381321,
},
["Fine gâchette"] = {
279538,
321293,
},
["Houle d’eau salée"] = {
279539,
279542,
279543,
},
["Frappe d’ancrage"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["Crinière épaisse"] = {
279552,
279555,
340605,
384721,
},
["Lame du roi"] = {
279554,
},
["Feu à proximité"] = {
279562,
},
["Raptor albinos véloce"] = {
279569,
},
["Miasme asphyxiant"] = {
279575,
},
["Tique de l’effroi buveuse de sang"] = {
279576,
},
["Lames tournoyantes"] = {
279581,
279582,
279584,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["P’tit âne"] = {
279608,
},
["Arrache-Crâne"] = {
279611,
},
["Bombardement d’Ar’gorok"] = {
279612,
},
["Lunes jumelles"] = {
279620,
281847,
},
["Effet portail : Astranaar"] = {
279623,
},
["Portail : Astranaar"] = {
279624,
},
["Arachnée duveteuse"] = {
279631,
},
["Jeune pousse aldrusienne"] = {
279638,
},
["Comptoir de bar"] = {
279639,
281819,
},
["Esprit décidé"] = {
279642,
279646,
279647,
279648,
289335,
},
["Effluence du Vide"] = {
279643,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Dormir assis"] = {
279653,
},
["Minuscule orbe de Titan"] = {
279657,
},
["Virus endémique"] = {
279660,
279661,
279662,
},
["Épidémie contagieuse"] = {
279663,
},
["Bile sanglante"] = {
279664,
},
["Porter un morceau d’azérite"] = {
279668,
},
["Infection bactérienne"] = {
279669,
},
["Clone de sang corrompu"] = {
279675,
279694,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["Adoré(e) - Mascotte"] = {
279683,
},
["Galeux"] = {
279686,
},
["Nox"] = {
279695,
},
["Pointeur laser"] = {
279704,
279711,
279713,
312050,
340811,
},
["Ragepépie"] = {
279723,
},
["Vileplume"] = {
279724,
},
["Teleport to the Wind's Redemption (Fly In Backup)"] = {
279727,
},
["Invocation de gardien élémentaire"] = {
279730,
279755,
279756,
279757,
},
["Préparez-vous à livrer bataille !"] = {
279737,
290165,
},
["Essence d’invocation"] = {
279740,
279758,
279764,
279792,
},
["Parchemin de rappel somptueux"] = {
279741,
},
["Vérité profonde"] = {
279742,
},
["Energy Gain [DNT]"] = {
279747,
},
["Entrer dans la taupe mécanique"] = {
279750,
280906,
280907,
280908,
280909,
280910,
280911,
280912,
280913,
280914,
280915,
280916,
280917,
280918,
280919,
280920,
280921,
280922,
280923,
280924,
281049,
281586,
281698,
288150,
398460,
438396,
438397,
438398,
438399,
438400,
438401,
438402,
438403,
438404,
438405,
438406,
470848,
470850,
1281026,
},
["Sortir de la taupe mécanique"] = {
279753,
288162,
},
["Souris mécanique"] = {
279765,
},
["Don d’Ulfar"] = {
279766,
},
["Peau de maccarbre"] = {
279767,
},
["Prime du gladiateur menaçant"] = {
279772,
},
["Prime du duelliste menaçant"] = {
279773,
281083,
281087,
281091,
281804,
},
["Prime du rival menaçant"] = {
279774,
281085,
281089,
281093,
281802,
},
["Prime du prétendant menaçant"] = {
279775,
281084,
281088,
281092,
281803,
},
["Soins du bosquet"] = {
279778,
279779,
279793,
383193,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["Jet d’ossement"] = {
279786,
279791,
},
["Destin expéditif"] = {
279787,
279794,
279801,
279805,
},
["Abandon de quête : De grog ou de force"] = {
279789,
},
["Prime du combattant menaçant"] = {
279790,
281086,
281090,
281094,
281801,
},
["Gros coup de bélier"] = {
279803,
},
["Chevaucheur marteau-hardi"] = {
279817,
},
["Croissance nourrissante"] = {
279818,
},
["Dans Bulbo"] = {
279819,
},
["Invocation de Bulbo"] = {
279820,
},
["Racines d’écorcefer"] = {
279821,
},
["Chevaucheur de griffon"] = {
279823,
},
["Armure d’Élune"] = {
279828,
},
["Potentiel igné"] = {
279829,
279830,
},
["Dans la main de Bourrique"] = {
279832,
},
["Invocation de Bourrique"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["Saut fracassant"] = {
279847,
453585,
453586,
453589,
},
["Invocation d’arbre de vie"] = {
279849,
281466,
281467,
281518,
281519,
},
["Assaut glacial"] = {
279854,
279855,
279856,
378947,
379024,
379029,
},
["Impact anormal"] = {
279867,
},
["Redoutaile fanécorce"] = {
279868,
},
["Rayon Prométhée"] = {
279870,
279871,
279932,
},
["Déluge de Lumière"] = {
279872,
279873,
279874,
},
["Commandant suprême"] = {
279878,
279879,
279884,
279885,
305599,
},
["Rapidité de Torga"] = {
279882,
},
["Breuvage de Lèvecoude"] = {
279888,
},
["Retour au mur marin"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["Tient des clés"] = {
279898,
},
["Forme de maccarbre"] = {
279903,
},
["Attribution du flacon d’invisibilité"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Fusée détonante"] = {
279909,
279911,
279913,
},
["Atterrissage en catastrophe"] = {
279912,
305464,
325136,
1281745,
},
["Frappes de la paume"] = {
279918,
279921,
279922,
392970,
392972,
392973,
},
["Arrêt de scénario"] = {
279919,
279920,
},
["Lien de terre"] = {
279926,
279927,
279928,
395061,
},
["Fozlin"] = {
279929,
},
["Gazouillis"] = {
279930,
340067,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Amorce de brasero"] = {
279934,
},
["Parfait"] = {
279935,
},
["Ascenseur - Hauteur"] = {
279936,
},
["Invocation d’un thane-enclume"] = {
279938,
279939,
},
["Création de la formule"] = {
279944,
},
["P’tit gars"] = {
279945,
},
["Fusil à l’épaule"] = {
279951,
},
["Souillebedon"] = {
279963,
},
["Téléportation vers le bas de l’ascenseur"] = {
279964,
},
["Pourriture nocive"] = {
279965,
279994,
},
["Renforcement du Cœur"] = {
279969,
279970,
279971,
279990,
280025,
280083,
280087,
280100,
280150,
280153,
280156,
280442,
280584,
295708,
296483,
296764,
302907,
304787,
},
["Visage spectral"] = {
279977,
},
["Masque du Syndicat"] = {
279983,
},
["Sac de nourriture vide"] = {
279984,
},
["Lancer de caillou magique rigolo"] = {
279989,
279995,
},
["Renforcement du Cœur d’Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Pouvoir de Ragnaros"] = {
279993,
},
["Malédiction malecarde"] = {
279997,
},
["Kul Tiras: Skip Intro"] = {
279998,
},
["Gestion du rituel"] = {
280004,
280067,
280068,
},
["Gestion du rituel : étape 1"] = {
280005,
},
["Gestion du rituel : étape 2"] = {
280006,
},
["Attrape-âme drust"] = {
280007,
},
["Utiliser l’attrape-âme"] = {
280008,
},
["Plaque trempée dans les flammes"] = {
280009,
},
["À couvert"] = {
280014,
280169,
280170,
},
["Balayage de jambe"] = {
280016,
280182,
280184,
280187,
397899,
},
["Destrier galant"] = {
280017,
280189,
280191,
280192,
},
["Détournement de magie"] = {
280018,
280198,
},
["Cancel Shredder Summon"] = {
280019,
},
["Mantelet voilé"] = {
280020,
280199,
280200,
280201,
},
["Esprit de la meute"] = {
280021,
280203,
280205,
},
["Puissance désespérée"] = {
280022,
280207,
280208,
},
["Moment de gloire"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["Renforcer le Cœur"] = {
280028,
280102,
},
["Aura d’attendrissement"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Corde de rappel - Haut"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["Déverrouiller le coffre"] = {
280046,
376925,
},
["Donner une pastèque primitive au brutosaure"] = {
280050,
},
["Donner une brochette de serpent au brutosaure"] = {
280051,
},
["Glacière de Froiderage"] = {
280053,
},
["Écho du temps"] = {
280057,
281224,
281225,
281629,
},
["Plaque forge-profonde"] = {
280058,
},
["Plaque de Rochenoire"] = {
280059,
},
["Membre fétide"] = {
280061,
297575,
297580,
},
["Confusion de masse"] = {
280062,
297421,
},
["Moustache de rat grigri"] = {
280064,
},
["Charme de lapin"] = {
280065,
},
["Cola Pieds-Légers"] = {
280070,
},
["Barre Pif Paf"] = {
280071,
},
["Boule de gomme à la menthe verte"] = {
280073,
},
["Chips « saines »"] = {
280074,
},
["Étoile de Fer kor’kronne"] = {
280075,
280076,
},
["Arrêter le glas"] = {
280077,
},
["Arrêter la lanterne"] = {
280078,
},
["Arrêter le sang"] = {
280079,
},
["Dislocation d’armure"] = {
280080,
},
["Chevalière abandonnée"] = {
280081,
},
["Forme de Val’kyr"] = {
280082,
},
["Gong fanécorce"] = {
280084,
280086,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Longue-vue bricolée"] = {
280091,
},
["Augmentation du niveau d’objet du Cœur d’Azeroth"] = {
280094,
295717,
295720,
},
["Téléportation à la Semonce de Talanji"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["Kelsey arrive"] = {
280103,
},
["Sort de suivi"] = {
280105,
},
["Brume de lien d’âme"] = {
280106,
281123,
297160,
},
["Quête"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
456530,
},
["Drapeau de suivi"] = {
280114,
1260255,
},
["Clé de cellule abandonnée"] = {
280118,
280124,
},
["Souffler dans le cor"] = {
280120,
},
["Kostume de Kovork"] = {
280121,
},
["Machines de guerre"] = {
280125,
},
["Hache de guerre enterrée"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Épervier apprivoisé"] = {
280130,
},
["Invocation de Kelsey"] = {
280131,
311852,
},
["Morion de Molok"] = {
280133,
},
["Boisson Flamméclair"] = {
280134,
},
["Ailes de fer"] = {
280135,
280136,
},
["Invocation d’un canon sephrak"] = {
280145,
},
["Trotteur des dunes"] = {
280151,
},
["Parchemin malecarde"] = {
280152,
280158,
},
["Buzz"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Barrage de bombes"] = {
280163,
280662,
280663,
280984,
282825,
},
["Charme maccarbre"] = {
280164,
280171,
289319,
289320,
289327,
},
["Robo-scie Imprévisible Pyromaniaque"] = {
280168,
},
["Auto-cicatrisant personnel"] = {
280172,
},
["Condensateur d’allumage synaptique"] = {
280174,
},
["Bidule de normalisation relationnelle"] = {
280178,
},
["Absorb-o-tron personnel"] = {
280181,
280660,
280661,
},
["Mini tour de siège"] = {
280185,
},
["Mini machine de guerre"] = {
280188,
},
["Tour de siège miniature"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Machine de guerre miniature"] = {
280196,
},
["Téléportation sur l’Appel de Gral"] = {
280215,
},
["Récolter l’azérite"] = {
280216,
},
["Retouche de l’arme renforcée par l’azérite"] = {
280220,
},
["Téléportation vers le port de Boralus"] = {
280222,
},
["Invocation d’oiseau nettoyé"] = {
280225,
},
["Téléportation vers le port de Zandalar"] = {
280228,
289902,
293685,
},
["Oiseau nettoyé"] = {
280239,
},
["Apocalypse efficace"] = {
280267,
280268,
280269,
},
["Coup déchaîné amélioré"] = {
280270,
383854,
},
["Sorcisson"] = {
280271,
280276,
},
["Aura revitalisante"] = {
280279,
},
["Sorcisson malecarde"] = {
280282,
},
["Dague surprise"] = {
280284,
280285,
280286,
},
["Prompte vengeance"] = {
280288,
280289,
280290,
280291,
},
["Libérer le feu follet"] = {
280297,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Tambour rituel oomgot"] = {
280308,
},
["Désintégration de feu follet"] = {
280309,
},
["Tressage de jeune maccarbre"] = {
280310,
},
["Morsure enténébrée"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Explodarteur 5000"] = {
280327,
280328,
280329,
},
["Jeune solécaille"] = {
280331,
},
["Tunnelier pierre-de-sang"] = {
280332,
},
["Rodéo"] = {
280333,
355917,
355918,
355940,
},
["Bufflon croupe-musquée"] = {
280334,
},
["Jeune saumécaille"] = {
280335,
},
["Jeune kunchong"] = {
280336,
},
["Glisseur froide-lumière"] = {
280337,
},
["Tique voru’kar"] = {
280338,
},
["Vulpera Kid - Helmet"] = {
280349,
},
["Conversation: Into the Dunes"] = {
280354,
},
["Paralysie spirituelle"] = {
280358,
},
["Possession fantomatique"] = {
280360,
},
["Suppression de possession fantomatique"] = {
280364,
},
["Frère d’armes"] = {
280366,
280376,
417887,
},
["Étourdissement"] = {
280372,
311722,
338719,
347999,
375949,
382437,
385486,
386438,
386439,
391205,
396002,
406276,
410217,
418004,
419140,
421159,
442293,
444416,
448977,
451984,
453018,
461005,
463406,
463855,
465528,
469959,
473338,
1214201,
1215194,
1215704,
1217304,
1220897,
1222735,
1222894,
1234701,
1235707,
1236587,
1240079,
1245280,
1248465,
1248466,
1250074,
1250075,
1254899,
1256130,
1263583,
1272244,
1283974,
1287544,
1287582,
1288328,
1289584,
1291560,
1291583,
1293856,
1297796,
1298568,
1304390,
1306221,
1323256,
1330715,
1330831,
1330837,
},
["Kill Credit: Event Complete"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["Explosion tonitruante"] = {
280380,
280383,
280384,
386410,
389313,
390745,
},
["Poussée intensifiée"] = {
280385,
},
["Rayon de possession fantomatique"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["Fendoir à viande"] = {
280392,
},
["Kul t’y valse"] = {
280401,
280535,
280537,
280538,
},
["Reflux des marées"] = {
280402,
280403,
280404,
428952,
454519,
471862,
471863,
},
["Rite de sang"] = {
280407,
280408,
280409,
},
["Provoquer la meute"] = {
280410,
280411,
280412,
280413,
},
["Armure ancestrale des Mag’har\013\010"] = {
280416,
},
["Armure ancestrale des Sombrefer"] = {
280417,
},
["Salve d’azérite"] = {
280418,
280437,
280612,
280613,
288144,
288145,
303351,
},
["Réparation de l’Enclume noire"] = {
280420,
},
["Effroi écrasant"] = {
280422,
281439,
351117,
351118,
357886,
},
["Renforcement du cœur"] = {
280424,
},
["Chaleur d’affliction"] = {
280425,
1290798,
1290803,
},
["Monstruosité repoussante"] = {
280428,
},
["Sables tourbillonnants"] = {
280429,
280432,
280433,
366091,
366092,
366097,
},
["Déchaînement du Cœur"] = {
280431,
},
["Tourment du roi drust"] = {
280434,
280435,
280445,
280446,
},
["Ping Cogbutton"] = {
280438,
},
["Navire à l’horizon"] = {
280448,
280449,
},
["Glisse sensationnelle"] = {
280456,
},
["Tout schuss"] = {
280457,
},
["Pentes glissantes"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["Orbe d’harmonie"] = {
280461,
280490,
},
["Vague sacrée"] = {
280462,
393811,
456100,
456940,
},
["Porte un glaive"] = {
280464,
},
["Régler l’énergie"] = {
280465,
},
["Course d’entraînement"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["Complainte de la Banshee nécessaire"] = {
280477,
},
["Régler l’énergie sur 0"] = {
280479,
},
["Quest RP"] = {
280480,
},
["Démontage du pont"] = {
280487,
},
["Glaive perforant"] = {
280488,
},
["À la traîne - Compteur"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["Apparence d’Umbric"] = {
280511,
},
["Allume la mèche"] = {
280513,
288201,
},
["Feinte et esquive"] = {
280515,
},
["Pointe torve"] = {
280521,
},
["Sceau sinistre"] = {
280523,
},
["Menace effroyable"] = {
280525,
280526,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["Tient la coupe kultirassienne"] = {
280529,
},
["Téléportation d’Umbric"] = {
280536,
},
["Peau renforcée"] = {
280541,
},
["Semelle de pas légers"] = {
280542,
},
["Plaque d’acier pliée"] = {
280543,
},
["Pointes à ressort"] = {
280544,
280545,
},
["Runes ensorcelées"] = {
280546,
},
["Pendentif en coquillage arc-en-ciel"] = {
280547,
},
["Attaquer un ennemi proche"] = {
280548,
},
["Breuvage de capacité"] = {
280549,
},
["Détermination des points de vie (aléatoire 30%-55%)"] = {
280552,
},
["Plaque d’armure solide"] = {
280553,
},
["Archive des Titans"] = {
280555,
280708,
280709,
},
["Matrice laser"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Supplantation de la couleur d’énergie"] = {
280563,
},
["Ordre de préférence"] = {
280564,
},
["Doux butin"] = {
280566,
281850,
281852,
281986,
},
["Matrice de réorigination"] = {
280573,
281237,
},
["Mort du flambe-ciel"] = {
280575,
280576,
280589,
},
["Gloire au combat"] = {
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Fureur de représailles"] = {
280579,
280785,
280787,
280788,
},
["Puissance combinée"] = {
280580,
280848,
281959,
},
["Volonté collective"] = {
280581,
280830,
280837,
},
["Concentration du combattant"] = {
280582,
280816,
280817,
282724,
},
["Lancer des bouteilles"] = {
280585,
280586,
},
["Toutes les torches allumées"] = {
280592,
281061,
},
["Ajustement de la torche"] = {
280593,
280594,
280595,
281039,
},
["Résolution de Sylvanas"] = {
280598,
280806,
280809,
280810,
},
["Invocation d’eaugure"] = {
280599,
280600,
},
["Éjection !"] = {
280602,
296308,
387989,
471468,
1304110,
},
["Vérification de l’unicité"] = {
280608,
352230,
},
["Crue subite"] = {
280614,
280615,
390290,
},
["Rainette gyro-ressort"] = {
280617,
},
["Sanguivore boursouflé"] = {
280618,
},
["Poulpi"] = {
280619,
},
["Puissance du libérateur"] = {
280623,
280851,
280852,
},
["Dernière offrande"] = {
280624,
280860,
280861,
280862,
357122,
},
["Front uni"] = {
280626,
280856,
280858,
334752,
334753,
},
["Précision du champ de bataille"] = {
280627,
280854,
280855,
282720,
},
["Dévouement à Anduin"] = {
280628,
280872,
280874,
280876,
},
["Bougie cire-moustache"] = {
280632,
},
["Fébrilette"] = {
280635,
},
["Spécialité de Fourbipolis"] = {
280639,
},
["Arrête-cœur gobevert"] = {
280640,
},
["Vision du temps"] = {
280641,
},
["Augmentation de normalisation"] = {
280653,
},
["Diminution de normalisation"] = {
280654,
},
["Bobine d’allumage"] = {
280655,
280846,
280847,
},
["R.I.P."] = {
280656,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["S.O.I.N."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Canalisation lunaire"] = {
280664,
286743,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["Connaissances de l’almanach du mielénaire"] = {
280670,
},
["Haubert barbare en fer"] = {
280671,
},
["Œil critique de Landoi"] = {
280672,
},
["Garde prudente"] = {
280675,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["Shurikens cachés"] = {
280717,
},
["Technique secrète"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["Renvoi de Grogalet"] = {
280726,
},
["Carapasseau"] = {
280727,
},
["Sire Pinceur"] = {
280728,
},
["Gangreserre frénétique"] = {
280729,
},
["Coursier purecœur"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Énergisant"] = {
280751,
},
["Backup Spell"] = {
280758,
},
["Briseur de siège"] = {
280772,
280773,
},
["Riding Transport"] = {
280781,
},
["Sombre ascension"] = {
280800,
313264,
314312,
391109,
},
["Accrochage…"] = {
280825,
},
["Bannière de guerre de héros d’Orgrimmar"] = {
280827,
},
["Bannière de guerre de champion de Hurlevent"] = {
280828,
},
["Sabotage…"] = {
280835,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
},
["Puissance des Orcs"] = {
280841,
},
["Puissance des Trolls"] = {
280842,
},
["Puissance des Taurens"] = {
280843,
},
["Puissance des Sin’dorei"] = {
280845,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["Force des humains"] = {
280866,
},
["Force des Elfes de la nuit"] = {
280867,
},
["Force des Nains"] = {
280868,
},
["Force des Draeneï"] = {
280869,
},
["Force des Gnomes"] = {
280870,
},
["Contes des Loas"] = {
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Inv"] = {
280903,
},
["Enter Mole Machine"] = {
280928,
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Désolé, mon pote."] = {
280985,
281414,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["Retrait de la rage"] = {
281038,
},
["Coursier sangreforge prestigieux"] = {
281044,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["[DNT] Brannon is Near"] = {
281072,
},
["Balise marine"] = {
281073,
281082,
281097,
},
["Utiliser le charme de contrôle supérieur"] = {
281095,
},
["Engin instable"] = {
281104,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["Sous contrôle de l’Alliance"] = {
281114,
281115,
},
["Sous contrôle de la Horde"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["Esprit des Kaldorei"] = {
281126,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["Pièce de huit"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Azerite Wound (DNT)"] = {
281136,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["Cartes à jouer cassables"] = {
281139,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["Explosions du bateau"] = {
281155,
281156,
281163,
},
["PvP Supply Drop Open - Horde Wins"] = {
281158,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Throw Paper Zeppelin"] = {
281169,
},
["Mission improbable : aura de gardien de Krokk"] = {
281172,
},
["Invocation de Parlépine"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["Invocation de protecteur de Haut-Roc"] = {
281176,
},
["Tourment de G’huun"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["Invocation de cheval de bât"] = {
281192,
281193,
},
["Pennon glorieux"] = {
281194,
281215,
281216,
412524,
},
["Parachute."] = {
281197,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["Réserve de bananes"] = {
281227,
},
["Chariot de sabres d’abordage"] = {
281228,
},
["Bière des Mort-aux-Dents"] = {
281229,
},
["Festin de Sweete"] = {
281230,
},
["Maîtrise de la brume"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Lil' War Machine Focus (DNT)"] = {
281233,
},
["Lil' War Machine (DNT)"] = {
281234,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["Atterrissage rapide"] = {
281240,
281413,
},
["Goût exotique"] = {
281241,
},
["Suicide (DNT)"] = {
281243,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Disparition des esprits"] = {
281246,
340509,
},
["Bouée"] = {
281247,
408580,
408814,
409286,
413395,
463167,
1217135,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Test Spell Token - Enchantment (DNT)"] = {
281260,
},
["Ambassadeur ogre"] = {
281266,
},
["Fourneau de naphte yaungol"] = {
281286,
},
["Globe lumineux jinyu"] = {
281288,
},
["Jouer la scène : les pirates se replient."] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Déguisement de Trogg"] = {
281298,
},
["Hozenifié"] = {
281302,
},
["Masque de singe squelette"] = {
281303,
},
["Créer une banane bien mûre"] = {
281306,
},
["Preload Personal Phase"] = {
281307,
},
["Port"] = {
281309,
281310,
281313,
281498,
},
["Doug Test - Rampage"] = {
281316,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["Vigueur des Alizés"] = {
281329,
},
["Scène : bagnards en cavale - Bateau de fuite"] = {
281331,
},
["Deadliest Cache: Hide Sinker"] = {
281333,
},
["In Water"] = {
281334,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Invocation d’un admirateur"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["Écho drust"] = {
281392,
},
["Portail : Dazar’alor"] = {
281402,
},
["Téléportation : Dazar’alor"] = {
281404,
289283,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
283546,
},
["Battleboar Cleanup"] = {
281408,
},
["[DNT]"] = {
281417,
308902,
311808,
462788,
463520,
463522,
464267,
464268,
464269,
464270,
464282,
464306,
464307,
465748,
467614,
468084,
472290,
472904,
472928,
472930,
1227720,
1227722,
1234567,
1249747,
1249749,
1253794,
1259649,
1259650,
1259792,
1260494,
1261764,
1261821,
1261923,
1261943,
1261983,
1262016,
1262024,
1262723,
1262724,
1263068,
1263089,
1263090,
1263096,
1263612,
1264574,
1264888,
1266169,
1266179,
1266204,
1266303,
1267114,
1269196,
1269975,
1269987,
1270014,
1270069,
1270152,
1270202,
1270332,
1270334,
1270339,
1270493,
1270657,
1270961,
1271334,
1271445,
1271534,
1271535,
1276605,
1277652,
1280053,
1281069,
1281976,
1282229,
1282579,
1282878,
1284479,
1284481,
1285203,
1285436,
1285438,
1285439,
1285440,
1288370,
1289308,
1298308,
1298383,
1298435,
1298436,
1302244,
1302288,
1302557,
1303156,
1303976,
1304013,
1306451,
1306487,
1310159,
1314979,
1314984,
1315026,
1321372,
1321685,
1321693,
1321982,
1328397,
1328398,
1328421,
1328528,
},
["Sceller"] = {
281423,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
},
["Kam Xi’raff"] = {
281457,
},
["Esprits bienveillants"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["[DNT] Malfurion Arrival"] = {
281478,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["Loyauté de l’éveilleur"] = {
281495,
},
["Leçons de l’espace-temps"] = {
281496,
},
["Cibler la bestiole la plus proche"] = {
281502,
},
["Catalyseur instable"] = {
281514,
281515,
281516,
281517,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Tête parlante"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["Amélioration du processus"] = {
281543,
281797,
},
["Regard scrutateur de Landoi"] = {
281544,
281545,
},
["Épiphanie de Landoi"] = {
281546,
},
["Compilation ambitieuse du choc tellurique"] = {
281547,
},
["Non contestée"] = {
281561,
},
["Zul Spawn"] = {
281562,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283856,
283857,
283858,
283859,
285447,
285449,
285450,
285456,
285458,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["Apprendre Guide de Battle for Azeroth"] = {
281577,
284751,
},
["Blood Screen Effect"] = {
281578,
},
["Clear the Deck"] = {
281579,
},
["Start Shell Game [DNT]"] = {
281580,
},
["Ajout"] = {
281581,
336124,
417162,
417164,
417165,
417169,
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1256170,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1283695,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Recrutement de grunts"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["Lanceur de haches de la Horde"] = {
281594,
281596,
},
["Fin du spectacle !"] = {
281601,
281602,
281603,
},
["Effacer"] = {
281604,
1246506,
},
["La tour à ciel ouvert"] = {
281613,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["Tavernier"] = {
281632,
},
["Anduin Throne Sit"] = {
281643,
},
["Essence du champ d’honneur"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1282573,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["Fantassin de l’Alliance"] = {
281653,
281656,
},
["Fusilier de l’Alliance"] = {
281658,
281660,
},
["Prêtre de l’Alliance"] = {
281662,
281664,
},
["Chevalier de l’Alliance"] = {
281666,
281668,
},
["Recruter des troupes"] = {
281669,
},
["[DNT] Finale Summons"] = {
281673,
281674,
281675,
281676,
281677,
281678,
281679,
281680,
281682,
281683,
281684,
281685,
281686,
281687,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Leurre de la Main d’argent"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Bouclier des tempêtes tourbillonnantes"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Essence marquée par la guerre"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
},
["Traqueur de mort de géode en trillium"] = {
281709,
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["Tranchant de la mort"] = {
281711,
281712,
},
["Récompense de la mort"] = {
281713,
},
["Bile vile"] = {
281720,
281721,
},
["Brise-Marine"] = {
281723,
281724,
},
["Inspecte-poussière du capitaine"] = {
281725,
},
["Ceinturon en chaîne d’ancre"] = {
281726,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["Module de précision"] = {
281791,
},
["Condensateur à itérations"] = {
281792,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["Rouage d’efficacité"] = {
281794,
},
["Circuit adaptatif"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Alizés"] = {
281841,
281842,
281843,
281844,
},
["Belle journée de Bwonsamdi"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["Bounds"] = {
281859,
},
["Boulder"] = {
281860,
281861,
281862,
281863,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Sifflet de maître de vol amélioré : fronts de guerre"] = {
281872,
},
["Je suis un faux maître de vol"] = {
281877,
291836,
},
["Test Pet"] = {
281878,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["Sabre de guerre noir vicieux"] = {
281887,
},
["Sabre de guerre blanc vicieux"] = {
281888,
},
["Cheval d’os blanc vicieux"] = {
281889,
},
["Cheval d’os noir vicieux"] = {
281890,
},
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["Fusées bondissantes de Grizzek"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Charge d’azérite"] = {
281906,
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["Poisson secret"] = {
281910,
345099,
},
["Balayages meurtriers"] = {
281913,
281914,
},
["File d’attente pour Sombrivage"] = {
281915,
},
["Ombres de la chasse"] = {
281919,
},
["Atterrissage de super-héros"] = {
281923,
},
["Zeppelin en feu"] = {
281924,
},
["Annuler la météo"] = {
281929,
},
["Embuscade fatale"] = {
281932,
},
["Primate en colère"] = {
281938,
},
["Porte Chibo"] = {
281941,
281945,
},
["Témérité avérée"] = {
281942,
},
["Brouilleur de robots"] = {
281944,
281947,
286455,
290091,
},
["Lâcher Chibo"] = {
281946,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Balle flamboyante"] = {
281949,
},
["Gifle civilisée"] = {
281950,
},
["Appât des cent lieues"] = {
281953,
293394,
},
["Renfort aérien"] = {
281954,
},
["FX - Test - Mind Blast + Stun"] = {
281957,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["Poisson-globe venimeux"] = {
281964,
281976,
281977,
281988,
},
["Désactiver la mine"] = {
281966,
},
["Flammes captivantes"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["Piranhado"] = {
281983,
281984,
281985,
281990,
281996,
},
["Poison de poisson-globe"] = {
281993,
},
["Chibo blessé"] = {
281994,
},
["Soin déferlant"] = {
281998,
284505,
},
["Marées guérisseuses"] = {
281999,
1238147,
},
["Erics Test"] = {
282000,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Fracassé"] = {
282010,
430555,
},
["Retour au combat"] = {
282015,
},
["Touché par l’amour"] = {
282020,
282021,
282022,
},
["Flèche d’amour"] = {
282024,
282027,
},
["Attaque de la main gauche"] = {
282028,
},
["Sabot de fer de Niuzao"] = {
282029,
},
["Frappe plurilatérale"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["Feu dans les brumes"] = {
282031,
288639,
},
["Cercle d’hostilité"] = {
282032,
284146,
284656,
284668,
290308,
},
["Serpent de jade"] = {
282033,
284155,
284157,
284159,
290721,
},
["Lanceur de feu"] = {
282034,
},
["Phénix flamboyant"] = {
282040,
},
["Reflets de l’esprit"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Non démasqué"] = {
282070,
},
["Marteau vertueux"] = {
282073,
},
["Maillet divin"] = {
282074,
282077,
287439,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["Avatar de la Lumière"] = {
282078,
282091,
},
["Pacte des Loas"] = {
282079,
282080,
},
["Frappe dé-dérobante"] = {
282081,
},
["Combo bestial"] = {
282082,
289556,
},
["Choc bestial"] = {
282083,
283078,
},
["Mucus putride"] = {
282084,
306806,
306807,
326176,
},
["BOUM-O-MATIC 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["Léchage"] = {
282087,
290290,
411409,
},
["Morceau d’étoffe"] = {
282088,
},
["Marteau du vengeur"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["Don du vent"] = {
282098,
288304,
288305,
290570,
},
["Tempête dénudante"] = {
282099,
282100,
282101,
282102,
282103,
},
["Dégâts de Feu périodiques"] = {
282106,
},
["Courroux de Pa’ku"] = {
282107,
282109,
282118,
282827,
283690,
},
["Incarnation héroïque : chevalier de la peste"] = {
282111,
},
["Vengeance tenace"] = {
282112,
},
["Infiltration"] = {
282119,
303381,
303398,
307002,
327354,
360337,
360496,
360498,
360516,
360601,
360602,
360678,
360680,
360759,
361528,
363172,
365157,
365158,
440319,
457883,
461166,
},
["Rétablissement de l’énergie alternative"] = {
282120,
},
["Fureur abominable"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["Yeux perçants"] = {
282133,
303372,
323554,
362738,
},
["Maléfice rampant"] = {
282135,
282136,
283193,
290572,
290573,
290610,
},
["Musc attrayant"] = {
282137,
},
["Offre tentante"] = {
282138,
},
["Plein gaz"] = {
282141,
},
["Proposition titillante"] = {
282145,
},
["Peste putréfiante"] = {
282146,
322490,
322491,
322492,
329112,
329116,
341565,
},
["Évacuation d’urgence"] = {
282150,
},
["Canon désintégrant"] = {
282153,
282182,
283004,
287851,
287890,
288166,
289928,
290502,
290704,
},
["Brise-siège divin"] = {
282154,
},
["Courroux de Gonk"] = {
282155,
282830,
290700,
},
["Pierre de Vide"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Mande-tempête"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
291370,
291376,
291441,
291453,
},
["Brassards du combattant sinistre en satin"] = {
282164,
282165,
282166,
},
["Ceinture du combattant sinistre en satin"] = {
282168,
282169,
282170,
},
["Trident des océans"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
1230804,
},
["Sentinelle kaldorei"] = {
282173,
282274,
},
["Pantalon du combattant sinistre en satin"] = {
282175,
282176,
282177,
},
["Heurt retentissant"] = {
282179,
282180,
289055,
311116,
363879,
363884,
363934,
372971,
372973,
},
["Écho retentissant"] = {
282181,
},
["Sabotage des bombes de peste"] = {
282189,
},
["Missile traqueur mégatomique"] = {
282190,
282212,
282213,
282215,
},
["Mitaines du combattant sinistre en satin"] = {
282191,
282192,
282193,
},
["Bottes du combattant sinistre en satin"] = {
282194,
282195,
282196,
},
["Porte une bombe de peste"] = {
282197,
282232,
},
["Potion des marées"] = {
282198,
},
["Invocation de Barbillon"] = {
282200,
},
["Abomination In Combat Spells"] = {
282201,
},
["Cape du combattant sinistre en satin"] = {
282204,
282275,
282276,
},
["Potion des tempêtes"] = {
282219,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Potion des orages"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["Harpon de Sombreflux"] = {
282234,
282239,
282240,
},
["Primatraqueur 3000"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["Lancer de bombe de peste"] = {
282238,
341407,
},
["Primatraquage"] = {
282243,
},
["Pousser le chariot de mine"] = {
282244,
},
["Drew's Test Spell"] = {
282246,
},
["Archer kaldorei"] = {
282251,
282267,
},
["Chasseur kaldorei"] = {
282253,
282273,
},
["Druide de la Branche"] = {
282256,
282272,
},
["Alchimiste réprouvée"] = {
282258,
282279,
},
["Lancier réprouvé"] = {
282260,
282280,
},
["Nécrogarde réprouvé"] = {
282262,
282282,
},
["Fusilleur réprouvé"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["Arc du combattant sinistre"] = {
282277,
282278,
282281,
},
["Incarnation héroïque : gardien du Bosquet"] = {
282284,
},
["Garde-bras du combattant sinistre en mailles"] = {
282287,
282288,
282289,
},
["Sangle du combattant sinistre en mailles"] = {
282290,
282291,
282292,
},
["Orbe de Sombreflux"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Invocation d’une chimère kaldorei"] = {
282300,
},
["Chimère kaldorei"] = {
282301,
282304,
},
["Jambières du combattant sinistre en mailles"] = {
282302,
282303,
282305,
},
["Gantelets du combattant sinistre en mailles"] = {
282306,
282307,
282308,
},
["Bottines du combattant sinistre en mailles"] = {
282309,
282310,
282311,
},
["Garde-bras du combattant sinistre en cuir"] = {
282312,
282313,
282314,
},
["Sangle du combattant sinistre en cuir"] = {
282318,
282319,
282320,
},
["Jambières du combattant sinistre en cuir"] = {
282321,
282322,
282323,
},
["Gantelets du combattant sinistre en cuir"] = {
282324,
282325,
282326,
},
["Bottines du combattant sinistre en cuir"] = {
282327,
282328,
282329,
},
["Racines enlaçantes"] = {
282332,
},
["Giberne de bombes fumigènes"] = {
282333,
282350,
},
["Nettoyage des bombes fumigènes"] = {
282335,
},
["Forme de géant des mers"] = {
282336,
287619,
},
["Bâton intuitif du combattant sinistre"] = {
282343,
282344,
282345,
},
["Gardien grunt"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Utiliser les canons du vaisseau"] = {
282357,
},
["Relâchement de pression"] = {
282362,
301552,
301556,
301569,
437129,
473245,
},
["Invocation d’un griffon des Portvaillant"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["Tonique formidable de Mirjam"] = {
282368,
},
["Incarnation héroïque : abomination"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Primate enragé"] = {
282379,
},
["Primate furieux"] = {
282380,
},
["Glaive de sentinelle"] = {
282381,
284213,
290163,
290164,
290174,
},
["Forme de sorcière naga"] = {
282383,
},
["Fraction d’esprit"] = {
282384,
},
["Forme de makrura"] = {
282385,
287686,
},
["Déflagration aphotique"] = {
282386,
283524,
},
["Forme de crabe pirate"] = {
282387,
287613,
},
["Chasseresse"] = {
282388,
},
["Servo-griffes"] = {
282393,
282394,
},
["Donner du fer"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Donner du bois"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Champ de force gnome"] = {
282401,
},
["Impulsion électrique"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
453848,
453852,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Écailles des tempêtes"] = {
282422,
282436,
283678,
283687,
},
["Chou vert mûr"] = {
282426,
},
["Légumes délicieux"] = {
282429,
},
["Entraîner des troupes"] = {
282445,
284910,
},
["Courroux de Kimbul"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Invocation de robo-bombes à mèche courte"] = {
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Explosion vaudou"] = {
282467,
282468,
282469,
282471,
},
["Invocation de griffon du Hautevague"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["Réparation du temps"] = {
282473,
},
["Autel des Aïeux"] = {
282478,
282849,
},
["Lances"] = {
282481,
1288800,
1293620,
},
["Chrono-accélération"] = {
282482,
},
["Spores du bosquet"] = {
282483,
},
["Invocation de leurre sup3r puissant"] = {
282485,
},
["Invocation de lanceur de glaives"] = {
282490,
},
["Réquisition de troupes"] = {
282494,
},
["Inhalation profonde"] = {
282499,
290289,
},
["Ping Assassin"] = {
282504,
},
["Rappel temporel"] = {
282505,
282506,
},
["Enserrement de liane"] = {
282507,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Miranda's Test Aura"] = {
282512,
},
["Portail temporel"] = {
282513,
411957,
1220764,
},
["Figure de l’au-delà"] = {
282515,
287817,
},
["Sup3r souffle"] = {
282516,
},
["Écho terrifiant"] = {
282517,
},
["Invocation de Sup3r c4b0t mod. X8.0"] = {
282519,
},
["Spectre de la mort"] = {
282523,
282526,
},
["Inventez !"] = {
282525,
282539,
282591,
298196,
298221,
},
["Transformation de l’invisible"] = {
282527,
430713,
},
["Renforcement par la mort"] = {
282533,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["Agent du trépas"] = {
282540,
},
["Heurt mortel"] = {
282543,
282544,
},
["Écho mortel"] = {
282545,
},
["Iron Stores - Can Collect"] = {
282550,
},
["Tremblement du Vide"] = {
282552,
},
["Armurerie"] = {
282557,
285157,
},
["Recruté"] = {
282559,
},
["Sombre héraut"] = {
282561,
},
["Promesses de pouvoir"] = {
282562,
282566,
287770,
},
["Oublier la fabrication de bandages de secourisme - Couture absente"] = {
282563,
},
["Oublier la préparation de sérum anti-venin de secourisme - Alchimie absente"] = {
282564,
},
["Ivre de lune"] = {
282574,
},
["Invocation de canon de siège"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["Réserves de ressources"] = {
282577,
},
["Error - Too Much Wood"] = {
282579,
},
["Summon Siege Cannon - Aura"] = {
282580,
},
["Error - No Wood to Collect"] = {
282581,
},
["Lueur de brasier"] = {
282583,
},
["Paillettes de Delormi"] = {
282587,
},
["Assaut cérébral"] = {
282589,
285154,
},
["Plaies béantes"] = {
282592,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Autel"] = {
282598,
285156,
},
["Barrage de bombes de peste"] = {
282602,
282612,
},
["Portail : ancienne route marchande"] = {
282603,
},
["Éruption d’azérite instable"] = {
282604,
},
["Oublier la fabrication de loofa orné de plumes - Couture absente"] = {
282606,
},
["Arbre des âges"] = {
282607,
},
["Arbre d’éternité"] = {
282608,
},
["Révélation indicible"] = {
282617,
282619,
282623,
},
["Étincelle de l’ancien"] = {
282620,
282622,
1290635,
},
["Témoins de la Fin"] = {
282621,
283540,
291580,
291582,
},
["Déflagration d’azérite instable"] = {
282624,
},
["Invocation de Braise"] = {
282626,
},
["Forme incomplète"] = {
282630,
361934,
362020,
},
["Courroux de Krag’wa"] = {
282633,
282635,
282636,
282683,
284709,
},
["Hibou chatoyant"] = {
282662,
282663,
},
["Gear Pile Effect"] = {
282665,
},
["Pacte des tourmentés"] = {
282675,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Destrier de Kul Tiras"] = {
282682,
},
["Galop du bosquet"] = {
282687,
},
["Restauration du trident"] = {
282688,
},
["Cri horrifiant"] = {
282690,
305378,
},
["Azérite brûlante"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["Trouver la relique de l’océan"] = {
282698,
282712,
282714,
},
["Projection de foudre"] = {
282700,
282706,
},
["Enrôler le soldat"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Invocation de la montgolfière de Krépitaboum"] = {
282708,
},
["Lancer de bombe"] = {
282710,
287021,
465750,
1250502,
},
["Repaire de pirates"] = {
282711,
},
["Gaz pollinisant"] = {
282713,
},
["Dans la dague"] = {
282717,
},
["Prendre le portail"] = {
282722,
282987,
},
["Taxi Path Test"] = {
282725,
},
["Porte la bannière de guerre de la Horde"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["Recouvert par la peste"] = {
282735,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Carapace ombreuse"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["Tempête d’annihilation"] = {
282742,
282743,
284583,
284601,
286754,
286755,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["Le tissu du temps"] = {
282746,
},
["Baguette d’enchantement d’Iwen"] = {
282748,
287494,
},
["Protection des océans"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["Sorts de dragon féerique hors combat"] = {
282754,
},
["Incarnation héroïque : dragon féerique"] = {
282756,
},
["Sorts de dragon féerique en combat"] = {
282757,
},
["Altar Combat Area"] = {
282758,
},
["Petite bannière de guerre de la Horde"] = {
282759,
},
["Bombes prêtes"] = {
282760,
},
["Bombes disparues"] = {
282761,
282762,
},
["Crachat lunaire"] = {
282763,
},
["Étourdissement de golem inerte"] = {
282764,
},
["Réenchantement de veilleur des marées"] = {
282765,
},
["Débris animé"] = {
282767,
},
["Clair de lune paisible"] = {
282768,
},
["Enchantement de veilleur des marées"] = {
282769,
},
["Étreinte océanique"] = {
282770,
282777,
282788,
282940,
},
["Peau de Naga"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["Tir de char"] = {
282776,
},
["Cover Spell"] = {
282783,
282791,
283571,
283763,
283879,
},
["Couper"] = {
282784,
327194,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Trigger Pa'ku's Wrath"] = {
282789,
},
["Retrait de bannière"] = {
282790,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["Administrer le remède instable"] = {
282794,
},
["Remède instable"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Lumière féerique"] = {
282798,
},
["Vol du dragon féerique"] = {
282799,
},
["Placage en platine"] = {
282801,
299869,
},
["Calice du combattant sinistre ciselé"] = {
282803,
282804,
282805,
},
["Discombobulateur du combattant sinistre"] = {
282806,
282807,
282808,
},
["Destructeur tempête-d’acier du combattant sinistre"] = {
282809,
282810,
282811,
},
["Fraction d’angoisse"] = {
282812,
282813,
282814,
282817,
},
["Dévoration des pensées"] = {
282818,
282819,
318771,
},
["Fire - large Cosmetic"] = {
282821,
},
["Invocation de Pa’ku"] = {
282822,
},
["Cri des disparus"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
},
["Camoufleur 55 volé"] = {
282824,
},
["Barrière anti-foudre gobeline"] = {
282826,
},
["Invocation de mine rampante"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
470541,
470547,
470558,
470559,
},
["Marche puissante"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
},
["Construire un lanceur de glaives"] = {
282838,
},
["Invocation d’un orphelin"] = {
282839,
283612,
1227484,
1227485,
1228497,
1230155,
1230183,
1230185,
},
["Sifflet d’orphelin kultirassien"] = {
282840,
},
["Armure arctique"] = {
282841,
287282,
287284,
287418,
},
["Invocation de lanceur Akunda"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Sceptre ensorceleur du combattant sinistre"] = {
282851,
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Arme d’hast du combattant sinistre"] = {
282859,
282860,
282861,
},
["Perforeuse du combattant sinistre"] = {
282862,
282863,
282864,
},
["Sorcelame du combattant sinistre"] = {
282865,
282866,
282867,
},
["Fracasseur du combattant sinistre"] = {
282868,
282869,
282870,
},
["Sabre d’abordage du combattant sinistre"] = {
282871,
282872,
282873,
},
["Bombardement de glaives"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["Bouclier du combattant sinistre"] = {
282876,
282878,
282879,
},
["Effondrement abyssal"] = {
282886,
284809,
},
["Stoppeur de mine"] = {
282888,
},
["Garde-bras du combattant sinistre en plaques"] = {
282889,
283237,
283238,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["Portail disponible"] = {
282899,
},
["Pilonneur à piston"] = {
282900,
282942,
282943,
},
["Effet portail : Grottes du Temps"] = {
282905,
},
["Carry Stone"] = {
282906,
},
["Capture Point Credit"] = {
282911,
334875,
},
["Relique de l’antiquité"] = {
282912,
283157,
},
["Harmonisation du Vide"] = {
282913,
},
["Harmonisation de l’océan"] = {
282916,
},
["Remplissage !"] = {
282917,
},
["Invocation de Dori’thur"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["Interdiction de toucher"] = {
282924,
},
["Annuler Dori’thur"] = {
282925,
},
["Flavor Spell"] = {
282928,
},
["Bris d’azérite"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Exemple"] = {
282930,
363587,
},
["Invocation de la tisse-temps Delormi"] = {
282931,
},
["La tisse-temps Delormi est proche"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["Flammes du châtiment"] = {
282939,
283063,
287513,
287659,
},
["Invocation d’un coffre d’azérite"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Donner la lettre"] = {
282950,
},
["Saboteur proche"] = {
282951,
},
["Inspection…"] = {
282953,
282954,
282955,
},
["Je-te-vois 2000"] = {
282957,
},
["Détection d’espion activée"] = {
282967,
},
["Libération de l’océan"] = {
282968,
},
["Porte des caisses"] = {
282973,
454194,
470659,
470660,
},
["La sup3r clé"] = {
282975,
},
["Aura chronologique"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["Invocation de hellion gobelin"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["Invocation de chauve-souris de monte"] = {
282990,
},
["Invocation de Ruyl Sterne"] = {
282991,
282992,
},
["Invocation de Russell le Barde"] = {
282993,
282994,
},
["Barrage mélodieux"] = {
282995,
282996,
},
["Invocation d’Erma Milforth"] = {
282997,
282998,
},
["Laisse de ravasaure"] = {
283000,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["On Deck Cosmetic"] = {
283003,
},
["Invocation d’une sentinelle de périmètre reconfigurée"] = {
283007,
},
["Saut dans les flaques"] = {
283017,
283018,
},
["Embruns marins"] = {
283024,
283064,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["Éjection de roquette"] = {
283038,
1217190,
},
["Trigger Infinite Shade of Delormi Exit"] = {
283047,
},
["Invocation d’Hadès Prescott"] = {
283057,
283058,
},
["Unholy Aura"] = {
283060,
},
["Phasing Aura"] = {
283068,
283937,
},
["Feu mégatomique"] = {
283069,
},
["Invocation d’une faille temporelle"] = {
283074,
},
["Bouclier en sel marin"] = {
283080,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Commander les canonniers"] = {
283082,
283083,
},
["Canonniers de la Horde en attente"] = {
283084,
},
["Sup3r module : mannequin d’entraînement"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Sup3r module : robo-bombes à mèche courte"] = {
283098,
283399,
},
["Canalisation de la tisse-temps Delormi"] = {
283099,
},
["Sup3r module : c4b0t mod. X8.0"] = {
283100,
283401,
},
["Pointe de trident"] = {
283101,
284416,
},
["Manche de trident"] = {
283102,
284417,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["Explosion de méca"] = {
283113,
},
["Fusil-grill de la KapitalRisk"] = {
283117,
283118,
},
["Incarnation héroïque : banshee"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["Coup de grain"] = {
283124,
},
["Pose d’une bombe d’azérite"] = {
283128,
},
["Éruption tombale"] = {
283130,
},
["Augmentation du portail temporel"] = {
283131,
},
["Diminution du portail temporel"] = {
283132,
},
["Souffle des Non-morts"] = {
283136,
},
["Renforcer la relique"] = {
283139,
283141,
},
["Force des Nés-au-Tombeau"] = {
283140,
},
["Magnéto-bras"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["Sur le pont"] = {
283144,
},
["Élan tourmenté"] = {
283147,
},
["Invocation d’un gyrocoptère de l’Alliance"] = {
283148,
283162,
},
["Monter la chimère"] = {
283150,
},
["Marque des Nés-au-Tombeau"] = {
283151,
283152,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["Invocation d’un bébé griffon"] = {
283159,
},
["Chevaucher le bébé griffon"] = {
283160,
},
["Crabe géant"] = {
283161,
283164,
},
["Mitrailleuse de bord"] = {
283165,
283166,
},
["Canalisation de pré-portail de la tisse-temps Delormi : Grottes du temps"] = {
283168,
},
["Ping Timeweaver Delormi - Activate Channel"] = {
283169,
},
["Ping Timeweaver Delormi - Deactivate Channel"] = {
283170,
},
["Chevaucher Misha"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["Tisse-temps Delormi - Canalisation de 3s"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["Bond arqué"] = {
283182,
283183,
283184,
},
["Haches plein les mains"] = {
283186,
283203,
283205,
},
["Fracasse-cuve"] = {
283188,
},
["Frappe de l’ancre"] = {
283190,
},
["Lecture de parchemin"] = {
283191,
430024,
},
["Drêche"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["Conversation : déclaration"] = {
283195,
},
["Délai"] = {
283197,
332778,
345449,
415243,
439107,
461613,
469599,
},
["Annuler la conversation : déclaration"] = {
283198,
},
["Déferlante froide"] = {
283199,
286117,
286167,
},
["Corde d’amarrage"] = {
283200,
283201,
283204,
},
["Sortir"] = {
283202,
302724,
440945,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["Déflagration d’azérite dirigée"] = {
283213,
283214,
283220,
283221,
283224,
},
["Tenir la flamme pourpre"] = {
283217,
284718,
},
["Cri de ralliement !"] = {
283222,
283223,
305509,
305510,
},
["Incarnation héroïque : dryade"] = {
283225,
},
["Sorts de dryade hors combat"] = {
283226,
},
["Sorts de dryade en combat"] = {
283227,
},
["Conversation : instructions"] = {
283228,
},
["Infusion de Bwonsamdi"] = {
283232,
},
["Poison forestier"] = {
283233,
},
["Lance verdoyante"] = {
283234,
},
["Main de la mer"] = {
283235,
284525,
},
["Sangle du combattant sinistre en plaques"] = {
283239,
283240,
283241,
},
["Grèves du combattant sinistre en plaques"] = {
283242,
283243,
283244,
},
["Gantelets du combattant sinistre en plaques"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Bottes du combattant sinistre en plaques"] = {
283249,
283250,
283251,
},
["Conversation : en grève"] = {
283253,
},
["Navire pour le quai du Trident"] = {
283254,
283607,
},
["Azérite - Butin médiocre"] = {
283255,
},
["Canalisation de féticheur"] = {
283256,
},
["Canalisation de marcheur des esprits"] = {
283257,
},
["Lianes nuisibles"] = {
283258,
},
["Crabe effrayant"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["Exit Iron Star (Teleport)"] = {
283267,
},
["Sorts de l’étoile de Fer"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Apply Phase"] = {
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
356700,
},
["Renforcement de la nature"] = {
283277,
},
["Faveur de la Nature"] = {
283278,
283279,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["Canalisation de la prêtresse maléficieuse"] = {
283283,
},
["Invocation du conseiller Belgrum"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["Maintien du conseiller Belgrum invoqué"] = {
283289,
},
["Throw Fight Credit"] = {
283292,
},
["Enable Aura (DNT)"] = {
283295,
283296,
283297,
283387,
283389,
287789,
},
["Invocation d’un pterreurdactyle apprivoisé"] = {
283313,
283317,
},
["Bien équipé"] = {
283315,
},
["Crabe couronné"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["Piloter le M.E.G.A."] = {
283322,
283325,
283334,
283335,
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
285182,
285183,
},
["Tempête périodique"] = {
283323,
283344,
},
["Ascension !"] = {
283327,
301912,
369954,
370397,
},
["Propulsion d’eau"] = {
283328,
283346,
283357,
},
["Pousser la flèche"] = {
283329,
},
["Bourse de bastonnade"] = {
283330,
},
["Vol vers Drustvar"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["Faveur de l’amiral"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["Monte de faucon-dragon"] = {
283348,
285614,
},
["Trot rapide"] = {
283349,
},
["Joyeuse gambade"] = {
283353,
},
["Bourse de bastonneur - GG Ingénierie"] = {
283354,
},
["Bourse de bastonneur - Seigneur Sylysthrel"] = {
283364,
},
["Bourse de bastonneur - Xan-Sallish"] = {
283365,
},
["Inquisiteur Notley"] = {
283366,
},
["Cœur d’épines"] = {
283368,
283370,
284554,
},
["Void Monster Visual"] = {
283369,
},
["Charge de Misha"] = {
283373,
283641,
},
["Piétinement azéritique"] = {
283374,
283382,
283385,
},
["Invocation d’Augustus Faucon"] = {
283378,
283379,
},
["Massacre d’azérite"] = {
283395,
283396,
},
["Sup3r module : leurre sup3r puissant"] = {
283403,
},
["Charge de gigavolts"] = {
283411,
288806,
288810,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["Téléportation vers l’étude de Madoran"] = {
283416,
},
["Téléportation vers le Vieux Forgefer"] = {
283418,
},
["Poussée maximum"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["Expertise technique"] = {
283430,
},
["Lancer la chemise"] = {
283434,
283451,
285329,
},
["Invocation d’un panneau"] = {
283455,
291486,
354894,
},
["Vulnérabilité à l’Ombre"] = {
283493,
330725,
},
["Vulnérabilité à la peste"] = {
283495,
},
["Clé à molette gobeline réquisitionnée"] = {
283502,
},
["Esprits souffrants"] = {
283504,
},
["Lancer un petit pain aux ambregraines"] = {
283511,
},
["Renforcement de Xal’atath"] = {
283517,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["Transition de vol draconique infinie"] = {
283531,
},
["Forme d’élan"] = {
283536,
425281,
1303884,
},
["Forme d’oiseau"] = {
283537,
},
["Forme d’otarie"] = {
283539,
},
["Canalisation de Delormi infinie"] = {
283545,
},
["Ultime trépas"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Canalisation de Delormi infinie (3 s)"] = {
283550,
},
["Malédiction du trépas"] = {
283552,
283554,
},
["Lame sacrée"] = {
283572,
283573,
},
["Frost Nova Credit"] = {
283575,
},
["Time Portal Despawn"] = {
283577,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283589,
283591,
},
["Pilotage de gyrocoptère"] = {
283594,
283599,
386968,
},
["Invocation de Jaina pour la traversée"] = {
283603,
},
["Retrait de maintien d’invocations"] = {
283605,
},
["Disparition des clones"] = {
283611,
334281,
339330,
339416,
341336,
341400,
341634,
344636,
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Cerf-volant dragon pilotable"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Sifflet d’orphelin zandalari"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["Explosion divine"] = {
283626,
436051,
448427,
},
["Foi aveuglante"] = {
283650,
283651,
},
["Retourneur à ressort"] = {
283653,
},
["Plaquage bondissant"] = {
283654,
283657,
291327,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["Invocation d’un croisé sombreforgé"] = {
283663,
},
["Invocation d’une disciple ointe"] = {
283664,
},
["Attaque de toutes les unités"] = {
283666,
},
["Tempête cramoisie"] = {
283668,
1247227,
},
["Pierre de Vide trouvée"] = {
283669,
},
["Appel de la chimère"] = {
283683,
283684,
},
["Courroux d’Akunda"] = {
283685,
283692,
286811,
286821,
},
["Sceau de pureté"] = {
283686,
},
["Battement rapide"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["Ressac makarien"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["Péon de rang 2"] = {
283705,
},
["Sceau de sauvegarde"] = {
283709,
283780,
},
["Péon senior"] = {
283710,
},
["Péon en chef"] = {
283711,
},
["Ballon en forme de cheval"] = {
283740,
},
["Ballon en forme de Murloc"] = {
283741,
},
["Ballon en forme de loup"] = {
283744,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Planque des péons"] = {
283761,
},
["Maniement d’un canon"] = {
283765,
},
["Ping Arthas"] = {
283766,
},
["Enchaîné par Arthas"] = {
283767,
},
["Jaillissement de tempête"] = {
283769,
283793,
283794,
},
["Invocation de banshee"] = {
283782,
397479,
397480,
421088,
421089,
421091,
421092,
421093,
421094,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["Esprit de Vol’jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Lumière du champion"] = {
283795,
},
["Invocation de Mètre"] = {
283796,
},
["Baine Sabot-de-Sang"] = {
283798,
},
["Ping Self - Explode"] = {
283800,
},
["Cosmetic Time Bubble"] = {
283801,
},
["Ping Time Bubble - Deactivate"] = {
283802,
},
["Decrowned"] = {
283806,
},
["Radiation de corps noir"] = {
283809,
},
["Invocation de Leeroy Jenkins"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Visual Aura"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["Incarnation héroïque : MÉCAzérite"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["Locomotion expérimentale"] = {
283826,
},
["Réveiller l’ancien"] = {
283827,
},
["Exploseur MÉCA"] = {
283829,
},
["NanoMÉCAS"] = {
283831,
},
["Nanocombustion"] = {
283837,
283838,
284762,
},
["Activation des propulseurs"] = {
283840,
},
["Reset Quest"] = {
283843,
},
["Invocation d’un prisonnier de l’Alliance"] = {
283847,
},
["Invocation de prisonnier de l’Alliance"] = {
283848,
},
["Lithia Mech [DNT]"] = {
283849,
283850,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
298406,
298498,
},
["Abatage"] = {
283877,
288660,
},
["Foreur forcené"] = {
283880,
},
["Paquet de bombes"] = {
283884,
},
["Invocation de Mekkanivelle"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["Vaporisation du canon"] = {
283893,
},
["Désenchantement interrompu"] = {
283896,
},
["Spirit of Vol'jin - Clean Up"] = {
283898,
},
["Xal Talk 01"] = {
283906,
},
["Shadowy Ghost Visual State, Blue"] = {
283907,
294848,
},
["Appel de Xal"] = {
283908,
},
["Plan d’évasion de Rhan’ka"] = {
283910,
},
["Chant funeste sombrécaille"] = {
283911,
},
["Sifflet de maître de vol amélioré : front de guerre de Sombrivage"] = {
283919,
285261,
},
["Porter le bol"] = {
283920,
},
["Charge de lancier"] = {
283921,
},
["Xal Talk 02"] = {
283922,
},
["Xal Talk 03"] = {
283923,
},
["Xal Talk 04"] = {
283924,
},
["Xal Talk 05"] = {
283925,
},
["Xal Talk 06"] = {
283926,
},
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["Défendre Jaina Portvaillant"] = {
283931,
},
["Defending Jaina Proudmoore"] = {
283932,
},
["Jugement : Piété"] = {
283933,
},
["Bénédiction de pureté"] = {
283934,
283936,
},
["Bénédiction de prudence"] = {
283940,
},
["Xal Talk 07"] = {
283943,
},
["Xal Talk 08"] = {
283944,
},
["Xal Talk 09"] = {
283945,
},
["Xal Talk 10"] = {
283946,
},
["Flot de flammes"] = {
283947,
285479,
291163,
291166,
295025,
299046,
299048,
325512,
325513,
325514,
327800,
328060,
328061,
328139,
328140,
328142,
328143,
328148,
328149,
328150,
328152,
328154,
328155,
328251,
328300,
328303,
328304,
328307,
396769,
396770,
396771,
414154,
450399,
473054,
1217030,
},
["Summon Exploding Magmite Dummy Spell"] = {
283954,
},
["Libération du pouvoir du sceau"] = {
283955,
},
["Invocation d’éclat de magma instable"] = {
283956,
},
["Invocation de prisonnier de la Horde"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Teleport: Horde Duo"] = {
283971,
},
["Teleport: Alliance Duo"] = {
283972,
},
["Teleport: Monkey Boss"] = {
283973,
283974,
},
["Scenario Teleport"] = {
283975,
},
["Fiche de pari"] = {
283982,
},
["Fournitures volées"] = {
283983,
},
["Haut-de-forme maculé de sang"] = {
283984,
},
["Triangle amoureux"] = {
283987,
291791,
},
["Surendetté"] = {
283989,
291793,
},
["Seigneur Sylysthrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Énorme sac d’âmes"] = {
283993,
},
["Parchemin ténébreux"] = {
283994,
},
["Aveux signés"] = {
283995,
},
["Dissipation de Talanji"] = {
283998,
},
["Âme"] = {
283999,
291794,
413043,
},
["Cœur"] = {
284000,
291795,
},
["Chapeau"] = {
284001,
291796,
421635,
},
["Meilleur enchérisseur"] = {
284002,
},
["Roi-liche"] = {
284003,
},
["Monstre d’ombre invisible"] = {
284004,
},
["Épée ornée de joyaux"] = {
284005,
},
["Petit pain aux ambregraines à moitié mangé"] = {
284006,
},
["Fibres de robe rouge"] = {
284007,
},
["Espionne de l’Alliance"] = {
284010,
},
["Possession par un démon"] = {
284011,
291799,
},
["Ennui"] = {
284012,
291800,
417892,
},
["Forme de brutosaure"] = {
284013,
},
["Contrefaçon"] = {
284014,
291801,
},
["Forme d’ornithosaure"] = {
284015,
},
["Fade to Black and Teleport"] = {
284016,
284019,
284450,
},
["Vol à l’étalage"] = {
284017,
291802,
353145,
353146,
353164,
353165,
353168,
353169,
353170,
353208,
355430,
355431,
},
["Crachat du zeppelin"] = {
284020,
},
["Chef de la fosse Nichafric"] = {
284022,
},
["Maître d’ombre Skrizzik"] = {
284023,
},
["Libbiara Coursechancre"] = {
284024,
},
["Témoignage"] = {
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
},
["Je ne sais pas"] = {
284026,
291807,
},
["Déploiement de robot étourdisseur"] = {
284042,
284049,
287691,
288410,
},
["Fire Lob Aura"] = {
284054,
},
["Tir en cloche enflammé"] = {
284055,
284335,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["Épreuve du feu"] = {
284058,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["Marche parmi les ombres"] = {
284063,
},
["Racines sauvages"] = {
284071,
284109,
284110,
284122,
284123,
},
["Disparition de phase personnelle"] = {
284079,
313650,
364970,
365083,
367020,
},
["Caché dans un tonneau"] = {
284080,
},
["Faisceau rubis"] = {
284081,
284105,
284422,
},
["Rayon du MÉCAzérite"] = {
284082,
284127,
284128,
284133,
},
["À découvert"] = {
284085,
430199,
430240,
},
["Base aqueuse"] = {
284086,
},
["Défense réussie"] = {
284089,
},
["Corruption du Puits de soleil"] = {
284090,
},
["Armure ancestrale des Zandalari\013\010"] = {
284091,
294134,
},
["Send Event - Recruit Ignis"] = {
284092,
},
["Armure ancestrale de Kul Tiras"] = {
284093,
294135,
},
["Plonger en sécurité"] = {
284095,
286123,
},
["Regard des Loas"] = {
284098,
},
["Procès"] = {
284099,
291770,
},
["AzerMEK Lazer Area"] = {
284100,
284102,
},
["Maintien d’invocation"] = {
284103,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
439074,
},
["Invocation de Talanji"] = {
284104,
285363,
},
["Invocation de racines"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["Conversation : commandant Mokor"] = {
284115,
},
["Conversation : gardelame Sonji"] = {
284119,
},
["Ping Spell"] = {
284124,
},
["Lithia Clear Mechs [DNT]"] = {
284125,
},
["AzerMEK Beam Channeling"] = {
284129,
},
["Quest Credit: Bitterstone Quarry Captured"] = {
284130,
},
["Voiture"] = {
284132,
},
["Prime du prétendant sinistre"] = {
284134,
284136,
284137,
284138,
284139,
},
["Targeted by AzerMEK Beam"] = {
284140,
},
["Kali - Cone Area Test Spell"] = {
284142,
},
["Ouverture de trésor"] = {
284143,
},
["Propulseurs lourds"] = {
284145,
},
["Des qui-brille !"] = {
284147,
284148,
},
["Invocation d’un souvenir fracturé"] = {
284150,
},
["Quest Credit: Gloomtide Strand Captured"] = {
284156,
},
["Fade Out + In (Until Canceled)"] = {
284160,
},
["Voltaic Flash Visual"] = {
284161,
},
["Éclair voltaïque"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["Décharge de surrégime"] = {
284177,
},
["Explosion de zeppelin"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Balayage décourageant"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["Annuler les quêtes"] = {
284187,
311763,
323458,
},
["Soutaillon un jour"] = {
284195,
},
["Bannière des Soutaillons"] = {
284199,
284343,
459996,
},
["Changement temporel instable"] = {
284206,
},
["Prime du combattant sinistre"] = {
284207,
284208,
284209,
284210,
284211,
},
["Fondu au noir et téléportation"] = {
284222,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["Aura de gardien d’Azala"] = {
284229,
},
["Aura de gardien de Liam"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["Escalade"] = {
284235,
365311,
388277,
417664,
417670,
431667,
435425,
440041,
1226763,
1293627,
1293642,
1293645,
1293648,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["Vin de Nomi"] = {
284238,
},
["Jet de cadavre"] = {
284241,
284242,
284246,
284247,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Paint Sprayers - Green"] = {
284248,
},
["Teleport LFG Dungeon"] = {
284249,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["Invocation de Brynja"] = {
284261,
284413,
286656,
},
["Redirection magique"] = {
284264,
},
["Porte bébé Torga"] = {
284265,
},
["Cancel Summon Brynja"] = {
284272,
},
["Invocation de Vorrik"] = {
284274,
},
["Contrat : 7e Légion"] = {
284275,
284292,
284293,
284294,
},
["Lien d’âmes"] = {
284276,
284280,
297020,
297021,
422994,
1231130,
},
["Contrat : Brigade de l’Honneur"] = {
284277,
284295,
284296,
284297,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["Conversation : bienvenue"] = {
284281,
},
["Invocation d’un deuxième familier"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["On Ship A"] = {
284286,
},
["On Ship B"] = {
284287,
},
["Xal’atath, lame de l’Empire noir"] = {
284289,
},
["Invocation de Sephraliss"] = {
284300,
},
["Fouet de tempête"] = {
284302,
284305,
},
["Charge inspirante"] = {
284308,
286193,
287870,
460033,
},
["Frénésie de Soutaillon"] = {
284309,
},
["Pas de dégâts de chute"] = {
284310,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["Salve des marées"] = {
284316,
},
["Annuler la tempête"] = {
284317,
},
["Prime du rival sinistre"] = {
284318,
284319,
284320,
284321,
284322,
},
["Prime du duelliste sinistre"] = {
284323,
284324,
284325,
284326,
284327,
},
["Prime de l’élite sinistre"] = {
284328,
},
["Kill Event"] = {
284329,
},
["Heavy Ash + Embers"] = {
284331,
},
["Inspiring Charge - End"] = {
284336,
286203,
287875,
},
["Invocation de Jani"] = {
284339,
},
["Purifier les restes"] = {
284340,
},
["Yeux rouges luminescents"] = {
284344,
},
["On ne tire pas"] = {
284348,
},
["Ordre à Brynja"] = {
284351,
286658,
286667,
},
["Réanimation de forestier-sombre"] = {
284353,
284364,
284386,
284387,
291133,
291135,
},
["Minage murloc"] = {
284355,
284356,
},
["Paroles d’Akunda"] = {
284357,
284358,
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
299653,
},
["Tempête des mers"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["Mort-vivant"] = {
284377,
},
["Bwonsamdi énergisé"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["Tentation de la mer"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["Chant tentateur"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["Trépas de la mer"] = {
284407,
},
["Enchantement de noyau d’énergie runique"] = {
284415,
},
["Étincelles"] = {
284432,
322812,
1237894,
1265002,
1265659,
1265660,
1265661,
1265662,
1265663,
1265664,
1265665,
1265666,
},
["Choc de chi"] = {
284434,
},
["Invocation d’un orbe de givre"] = {
284435,
},
["Sceau de rétribution"] = {
284436,
284440,
284445,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["Fût enflammé"] = {
284442,
284759,
},
["Scène de la mort de Vol’jin"] = {
284444,
},
["Collecter les âmes"] = {
284447,
},
["Chanson de Chi Ji"] = {
284451,
284453,
286367,
286368,
286369,
286370,
},
["Téléportation au Loch Modan"] = {
284452,
},
["Royaume de la mort"] = {
284455,
},
["Les trois font la paire"] = {
284456,
},
["Éléments déchaînés"] = {
284463,
434271,
434272,
434276,
434282,
434287,
434290,
434297,
434305,
434306,
434307,
434308,
434309,
434331,
434332,
434333,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["Balise"] = {
284464,
330889,
},
["Terre déchaînée"] = {
284465,
398883,
398941,
},
["Feu déchaîné"] = {
284467,
408094,
},
["Sceau de vindicte"] = {
284469,
},
["Maléfice mortel"] = {
284472,
},
["Jugement : Rétribution"] = {
284474,
},
["Vortex des esprits"] = {
284475,
284478,
284479,
},
["Void Stone Combat Area End"] = {
284477,
},
["Libérer le moissonneur"] = {
284482,
},
["Discussion"] = {
284483,
449846,
449870,
449872,
449972,
1250558,
},
["Loa Wrath Controller (Mythic)"] = {
284484,
},
["Téléportation au royaume de la mort"] = {
284486,
},
["Bouclier vert"] = {
284487,
},
["Onde de vindicte"] = {
284488,
},
["Trigger Krag'wa's Wrath"] = {
284490,
},
["Désactivation du bouclier vert"] = {
284491,
},
["Trigger Bwonsamdi's Wrath"] = {
284492,
284690,
},
["Toxine tachycardique"] = {
284493,
},
["Cancel Death Phase"] = {
284494,
},
["Spawn Nugg/Jussho"] = {
284497,
},
["Mass Teleport Effect"] = {
284498,
},
["Cosmetic - Void Base"] = {
284499,
},
["Crache-boulons"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["Final de Xal"] = {
284504,
},
["Protocole de réparation"] = {
284507,
286309,
300171,
},
["Désactivation du bouclier rouge"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["Tachycardie"] = {
284519,
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Renvoi d’esprit"] = {
284521,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["End Multi-Sided Strike"] = {
284526,
},
["Diamant du protecteur inébranlable"] = {
284527,
},
["Appel de la foi aveuglante"] = {
284528,
},
["Bouclier mauve"] = {
284532,
},
["Désactivation du bouclier mauve"] = {
284534,
},
["Invocation d’un fantôme du Châtiment"] = {
284540,
},
["Invocation d’un fantôme de la Fureur"] = {
284542,
},
["Invocation d’un fantôme du Massacre"] = {
284543,
},
["Invocation d’un fantôme de la Désolation"] = {
284544,
284545,
},
["Diamant déchargé"] = {
284546,
},
["Rempart solaire"] = {
284547,
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["Bouclier jaune"] = {
284551,
},
["Désactivation du bouclier jaune"] = {
284553,
},
["Bouclier bleu"] = {
284555,
},
["Améthyste du roi de l’Ombre"] = {
284558,
},
["Désactivation du bouclier bleu"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["Saphir du vent arrière"] = {
284567,
},
["Bouclier orange"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["Désactivation du bouclier orange"] = {
284572,
},
["Pour Anasterian !"] = {
284579,
},
["Trigger Aura"] = {
284580,
284581,
435417,
},
["Red Queen - Room One"] = {
284585,
},
["Tir d’azérite nourri"] = {
284589,
289994,
},
["Bombardement d’azérite"] = {
284590,
},
["Abandon du pouvoir"] = {
284598,
},
["Désenchantement minutieux"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["Éveil d’esprit"] = {
284608,
},
["Rubis d’animus concentré"] = {
284611,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Originaire du royaume de la mort"] = {
284613,
},
["Animus concentré"] = {
284614,
284624,
},
["Vol du balcon"] = {
284615,
290410,
},
["Rogatons quelconques"] = {
284623,
},
["Main libre"] = {
284626,
},
["Désenchantement de relique drust"] = {
284627,
285279,
285506,
},
["Xal quitte la Dague"] = {
284629,
},
["Positionnement du trident"] = {
284634,
},
["Positionnement de la couronne"] = {
284635,
},
["Positionnement de la pierre"] = {
284636,
},
["Maniement d’un lance-harpon"] = {
284637,
},
["Flammes d’A’lar"] = {
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["Océan vide"] = {
284642,
},
["Topaze de soleil brillant"] = {
284645,
},
["Dague vide"] = {
284646,
},
["Aura of Krag'wa"] = {
284647,
284650,
284655,
},
["Invocation d’A’lar"] = {
284648,
},
["Invocation d’Ash’alah"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["Confrontation de vaisseaux"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["Sceau de purification"] = {
284662,
284676,
286537,
290448,
290450,
},
["Courroux de Bwonsamdi"] = {
284663,
284666,
284673,
284687,
286672,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["Création de bière brune naine"] = {
284667,
},
["Éclair de phénix"] = {
284669,
},
["Cancel Summon Wisp"] = {
284670,
},
["Ping Sira"] = {
284677,
285188,
286729,
},
["Bond météoritique"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["Bannière naga"] = {
284698,
},
["Forme de pierre renforcée"] = {
284699,
284913,
285650,
},
["Contrôleur de bombardement"] = {
284714,
284717,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Crystal Aura"] = {
284731,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["Débordement nécrotique"] = {
284748,
284749,
284750,
285252,
},
["Ultra-magnétique"] = {
284753,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["Nanocombustion Notify Caster"] = {
284758,
},
["Vague calamiteuse"] = {
284760,
288696,
},
["Renforcement des marées"] = {
284765,
286563,
288114,
},
["Aggro Convo"] = {
284771,
284777,
284778,
284779,
},
["Temps de recharge de conversation"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["Esprits moroses"] = {
284786,
},
["Autel des Tempêtes"] = {
284792,
},
["Tonnerre bouillonnant"] = {
284793,
},
["Luminescence tombale"] = {
284796,
},
["Cadence des sans-os"] = {
284797,
},
["Incandescence indécente !"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Aura brillante"] = {
284802,
},
["C.O.M.P.L.O.T."] = {
284811,
289248,
},
["Quitter le M.E.G.A."] = {
284813,
},
["Émeraude de racines terrestres"] = {
284814,
},
["Construire une catapulte de peste des Réprouvés"] = {
284819,
},
["Death Convo"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["Escorte de Sef Iwen"] = {
284829,
},
["Détonation brûlante"] = {
284831,
284846,
289915,
289916,
376200,
401525,
401628,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Activation Area Aura"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["Bombardement de peste"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["Toucher de fin de vie"] = {
284851,
295479,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["Renforcement des marées supérieur"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["Mur de brume"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["Régulateur de vaisseau"] = {
284880,
},
["Opale de rage déchaînée"] = {
284881,
},
["La haie qui se taille"] = {
284885,
292332,
292333,
292985,
294954,
},
["Cercle de Vide"] = {
284892,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["Larry Rep Dude 1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar de la souffrance"] = {
284901,
284902,
284909,
},
["Porter le métal ancien"] = {
284908,
},
["Bond de météores"] = {
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Invasion de crapauds"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
},
["Reprise de l’avant-poste"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Souffrance de masse"] = {
284935,
284936,
284939,
},
["Lamentation de cupidité"] = {
284941,
284942,
},
["Prison de la Gardienne"] = {
284946,
284947,
284948,
284949,
315383,
},
["Glaive de Maiev"] = {
284951,
284952,
},
["Perroquet mort"] = {
284954,
},
["Porter le métal en fusion"] = {
284955,
},
["Guide de Maiev"] = {
284956,
},
["Fin de la souffrance"] = {
284957,
},
["Quitter les ombres"] = {
284962,
284963,
},
["Vol'jin Escorted"] = {
284964,
},
["Téléportation vers l’ascenseur"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Lantern Aura"] = {
284970,
284980,
},
["Purified Shard of the Scale - Equip Effect - New Version 8.1"] = {
284971,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["Gain de niveau : entraînement terminé"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
285011,
},
["Mise en position de Laminaria"] = {
284993,
},
["Poudre zombie"] = {
284994,
284995,
292269,
},
["Larry Rep Dude 1 est proche."] = {
284996,
},
["Poings bardés de varech"] = {
284997,
285378,
},
["Forgez !"] = {
284999,
285001,
},
["Bardé de varech"] = {
285000,
285002,
},
["Totem de poudre zombie"] = {
285003,
},
["Rétrospective"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["Bave de crapaud empoisonnée"] = {
285010,
},
["Prévenir Nathanos"] = {
285012,
285013,
},
["Cancel Signal Nathanos"] = {
285016,
},
["Ire des profondeurs"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["Shiny Shard of the Scale - Equip Effect - New Version 8.1"] = {
285023,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["Larry Rep Dude 2"] = {
285035,
},
["Larry Rep Dude 2 est proche."] = {
285036,
},
["Cancel Auras (DNT)"] = {
285043,
353496,
354014,
354301,
363285,
},
["Toxine de crapaud"] = {
285044,
},
["Création de minerai de foudrargent non sanctifié"] = {
285051,
},
["Silence, créature mortelle !"] = {
285057,
},
["Paralysé par l’admiration"] = {
285059,
},
["Don de N’Zoth"] = {
285061,
295689,
313334,
313609,
},
["Don donné"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["Mare glaciale"] = {
285075,
},
["Maintien de Brann invoqué"] = {
285076,
},
["Braies des abysses rehaussées"] = {
285077,
},
["Gants des abysses rehaussés"] = {
285078,
},
["Bottes en brumécaille rehaussées"] = {
285079,
},
["Grèves en brumécaille rehaussées"] = {
285080,
},
["Ceinturon tempête-d’acier rehaussé"] = {
285081,
},
["Garde-jambes tempête-d’acier rehaussés"] = {
285082,
},
["Bottes des tempêtes rehaussées"] = {
285083,
},
["Jambières des tempêtes rehaussées"] = {
285084,
},
["Braies des abysses fortifiées"] = {
285085,
},
["Gants des abysses fortifiés"] = {
285086,
},
["Bottes en brumécaille fortifiées"] = {
285087,
},
["Grèves en brumécaille fortifiées"] = {
285088,
},
["Ceinturon tempête-d’acier fortifié"] = {
285089,
},
["Garde-jambes tempête-d’acier fortifiés"] = {
285090,
},
["Bottes des tempêtes fortifiées"] = {
285091,
},
["Jambières des tempêtes fortifiées"] = {
285092,
},
["Braies des abysses trempées"] = {
285093,
},
["Gants des abysses trempés"] = {
285094,
},
["Bottes en brumécaille trempées"] = {
285095,
},
["Grèves en brumécaille trempées"] = {
285096,
},
["Ceinturon tempête-d’acier trempé"] = {
285097,
},
["Garde-jambes tempête-d’acier trempés"] = {
285098,
},
["Bottes des tempêtes trempées"] = {
285099,
},
["Jambières des tempêtes trempées"] = {
285100,
},
["Houle de mer"] = {
285118,
285125,
287900,
288258,
290692,
290693,
290694,
},
["Réinitialisation de Noirceur d’encre"] = {
285137,
},
["GreenReset"] = {
285138,
},
["Affliction instable - Contagion"] = {
285149,
},
["Retourneur d’adversaire"] = {
285150,
285152,
285153,
},
["Grande salle"] = {
285159,
},
["Bastion"] = {
285160,
},
["Forteresse"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["Déchirure de l’oubli"] = {
285180,
285185,
285210,
285214,
285225,
285226,
},
["Lames détachables"] = {
285191,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Flétrissure mortelle"] = {
285195,
289926,
},
["Jet de buisson de ronces"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["Lanceur de mines"] = {
285199,
},
["Puissance d’un chef"] = {
285208,
285216,
},
["Invocation de Lyana"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Monter sur Ash’alah"] = {
285217,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Cleansing"] = {
285240,
},
["Plaquage fracassant"] = {
285250,
407125,
},
["Invocation d’un élémentaire des marées"] = {
285257,
},
["Xal'atath Consumes"] = {
285258,
},
["Tient une tête d’Orc"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["Don supprimé"] = {
285278,
297664,
},
["Vagues brûlantes"] = {
285280,
285281,
},
["Throw Orc Head"] = {
285282,
},
["Propulseurs de Gallywix"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["Flots glaçants"] = {
285292,
285302,
285305,
},
["Activation du G.P.G."] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["Éclairer la voie"] = {
285295,
285486,
285937,
452895,
452903,
452905,
460269,
},
["Ready to Use the Lantern"] = {
285296,
},
["Lieu de sa chute"] = {
285298,
},
["Confronter Bwonsamdi"] = {
285300,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
},
["Armée de Rakera"] = {
285309,
},
["Voile de murmures"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Orage électrocutant"] = {
285319,
285321,
285322,
},
["Order Flyers (DNT)"] = {
285320,
},
["Exhumation des restes"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["Régénération surnaturelle"] = {
285333,
},
["Volatiles zandalari"] = {
285336,
},
["Brouillard mystérieux"] = {
285341,
},
["Sillage galvanisant"] = {
285342,
285348,
},
["Potion humanisante"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["Yeux de N’Zoth plongeant dans la folie"] = {
285345,
285932,
285951,
286110,
295737,
},
["Déferlement de feu"] = {
285346,
285347,
285349,
285355,
290212,
},
["Complainte de la tempête"] = {
285350,
285426,
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["Amateur de chemises"] = {
285357,
},
["Aide de Talanji"] = {
285358,
},
["Regard perçant de N’Zoth"] = {
285359,
285367,
},
["Zénith de la Dame blanche"] = {
285360,
},
["Pierre de foyer d’ancien lunaire"] = {
285362,
},
["Talanji et Baine"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["Fondu au blanc"] = {
285369,
321242,
470538,
1215146,
1227753,
1246614,
1279402,
1287304,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["Yeux de N’Zoth"] = {
285376,
},
["Mine de C0M84T"] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["Colère primitive"] = {
285381,
468881,
},
["Enveloppe de varech"] = {
285382,
},
["Renvoyer Baine et Talanji"] = {
285387,
},
["Jets d’écope"] = {
285388,
285468,
318587,
1216282,
1216286,
1216397,
1216402,
},
["Annuler Baine et Talanji"] = {
285389,
},
["Champ électromagnétique"] = {
285391,
285888,
291142,
291143,
291144,
291145,
303430,
303433,
303436,
},
["Confrontation de la Val’kyr"] = {
285392,
285395,
},
["Annuler Vol’jin"] = {
285396,
},
["Lien vaudou"] = {
285397,
285401,
},
["Oblivion Sphere Exploit Stop"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["Energized Remnant Visual"] = {
285419,
},
["Porte de la mort de Bwonsamdi"] = {
285421,
285422,
285439,
285480,
},
["Pierre de foyer ravissante de Colportecœur"] = {
285424,
},
["Invocation de reliquat énergisé"] = {
285425,
},
["Feu des brumes"] = {
285428,
},
["Moine - Héroïque seulement"] = {
285430,
},
["Fabrication d’équipement"] = {
285433,
},
["Le couteau dans la plaie"] = {
285436,
},
["Canon lance-flammes « caché »"] = {
285437,
285440,
285443,
294977,
},
["Lumière stellaire pétrifiante"] = {
285441,
285442,
},
["Don de N’Zoth : obscurité"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["Discom-BOMBE-ulateur"] = {
285454,
285460,
},
["Anneau de glace"] = {
285459,
287198,
287199,
288213,
290036,
305501,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Flux glacé"] = {
285471,
285472,
},
["Lance-chemises"] = {
285473,
285474,
},
["Éruption de kaja’mite"] = {
285475,
285476,
},
["Férocité des Skrogs"] = {
285482,
285483,
},
["Prêt à utiliser la lanterne"] = {
285487,
285938,
},
["Racines enveloppantes"] = {
285488,
285613,
286416,
286499,
286776,
},
["Puissance des Noiregueules"] = {
285489,
285490,
},
["Confrontation du roi-liche"] = {
285491,
285492,
287930,
},
["Lancer la quête suivante"] = {
285493,
286592,
287178,
},
["Touché par la lune"] = {
285495,
285496,
},
["Fierté des Gurubashi"] = {
285499,
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Baril de munitions"] = {
285507,
285508,
285566,
292899,
292900,
},
["Laisse d’abomination"] = {
285510,
},
["Poster à une baliste"] = {
285511,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
},
["Costume de tête de dragon bleu"] = {
285519,
},
["Costume de tête de dragon vert"] = {
285520,
},
["Costume de corps de dragon bleu"] = {
285521,
},
["Costume de corps de dragon vert"] = {
285522,
},
["Costume de queue de dragon bleu"] = {
285523,
},
["Costume de queue de dragon vert"] = {
285524,
},
["Rune de Vantus : championne de la Lumière"] = {
285535,
285553,
},
["Rune de Vantus : Grong"] = {
285536,
285554,
},
["Rune de Vantus : les maîtres du jadefeu"] = {
285537,
285555,
289195,
289196,
},
["Rune de Vantus : Opulence"] = {
285538,
285556,
},
["Rune de Vantus : conseil des Élus"] = {
285539,
285557,
},
["Rune de Vantus : roi Rastakhan"] = {
285540,
285558,
},
["Rune de Vantus : Grand Bricoleur Mekkanivelle"] = {
285541,
285559,
},
["Rune de Vantus : Rempart tempétueux"] = {
285542,
},
["Rune de Vantus : dame Jaina Portvaillant"] = {
285543,
285561,
},
["Rune de Vantus : rempart tempétueux"] = {
285560,
},
["Terreur inexplicable"] = {
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Bile corrosive"] = {
285565,
388349,
460976,
470612,
1292185,
},
["Virmen"] = {
285568,
286187,
},
["Post-combustion"] = {
285569,
},
["Tir flétrissant"] = {
285570,
285866,
},
["\"The Dead of Night\" Start"] = {
285571,
},
["Éclair des tombes"] = {
285572,
288693,
},
["Évaluer l’ennemi"] = {
285573,
285574,
},
["Coup de pied de vermine levé"] = {
285579,
},
["Téléportation au trésor zandalari"] = {
285580,
},
["Saut héroïque"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["Bouclier de Vargul mâle"] = {
285589,
},
["Sceau de Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["Rune de Vantus : bataille de Dazal’alor"] = {
285591,
285639,
285640,
285641,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Éveil sombre"] = {
285599,
285807,
286784,
453271,
},
["Invis Self"] = {
285601,
},
["Lien ombreux"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["Grandifié"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
},
["Rituel val’kyr"] = {
285625,
},
["Défense du rituel val’kyr"] = {
285626,
285627,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Annulation du rituel val’kyr"] = {
285633,
},
["Patte du tigre"] = {
285634,
},
["Don de N’Zoth : hystérie"] = {
285638,
285642,
},
["Hurlement de bataille"] = {
285643,
393731,
},
["Masque tiki enchanté"] = {
285644,
},
["Esprits de Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
},
["Tourment insatiable"] = {
285652,
295609,
},
["Nourri par les indignes"] = {
285653,
285676,
},
["Détonation foudroyante"] = {
285654,
},
["Élimination de la menace de l’autre bateau"] = {
285656,
},
["Cœur du primatraqueur"] = {
285658,
285659,
285661,
},
["Décharge du cœur du primatraqueur"] = {
285660,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["Écrasé"] = {
285671,
289858,
294928,
300895,
342396,
361941,
364000,
364015,
},
["Lame élagueuse"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Purge des ténèbres"] = {
285677,
},
["Jeune requin de Coiffedague"] = {
285678,
},
["Ça chauffe !"] = {
285682,
},
["Donner un coup de pied au requin"] = {
285684,
},
["Don de N’Zoth : démence"] = {
285685,
},
["Acide explosif"] = {
285691,
},
["Periodic Energy Check"] = {
285692,
},
["Matrice d’invisibilité statique"] = {
285693,
285731,
},
["Sorts de bombardier d’acide"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["Leurre hareng écarlate"] = {
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["Frozen Solid Summon"] = {
285709,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["Éclat de Vesara"] = {
285724,
285729,
285730,
287498,
},
["Allumer une charge"] = {
285725,
289951,
289952,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["Éclipse brûlante"] = {
285738,
285812,
404513,
404515,
404516,
404517,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["Activation de pédestal"] = {
285744,
},
["Invocation d’un hippogriffe"] = {
285745,
311750,
337767,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287024,
287056,
292143,
309818,
350756,
417553,
},
["Talanji désarçonnée"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["Évasion de Tol Dagor"] = {
285755,
},
["Glaive de gardienne"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Warn Players of Release Seal (Retribution) - Frida"] = {
285768,
},
["Warn Players of Release Seal (Reckoning) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["Invocation d’Usha Crève-Oeil"] = {
285772,
285778,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["Transformation en Portvaillant"] = {
285783,
285796,
286083,
},
["Traqueur gobelin"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["Détection de brigade gob"] = {
285786,
285787,
285788,
285789,
},
["Ordres d’attaque"] = {
285790,
},
["Contrôle de la vitesse de l’eau"] = {
285797,
},
["Tueur d’avatar"] = {
285798,
},
["Marker Flag Ping"] = {
285802,
},
["Extracteur d’azérite"] = {
285806,
285848,
},
["Asticoteur à Gobelins"] = {
285809,
285824,
},
["Déploiement de l’extracteur"] = {
285811,
285850,
},
["Appel de gardien immortel"] = {
285820,
286165,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["Extraire l’azérite"] = {
285836,
285837,
285854,
285856,
},
["Moral du chef"] = {
285838,
},
["Jump Starting"] = {
285839,
},
["Apply Equipment"] = {
285842,
},
["Tarentule des Carmines"] = {
285843,
},
["Gardes proches"] = {
285847,
285849,
285851,
285852,
285872,
},
["Coup de pied débilitant"] = {
285855,
286486,
},
["Coup de pied haut"] = {
285857,
},
["Placer Xal’atath"] = {
285862,
},
["Grotte de Grong"] = {
285863,
},
["Contrôler le M.E.C.H."] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["Grong est proche"] = {
285876,
},
["Confusion mentale"] = {
285878,
285879,
286706,
286708,
287931,
},
["Amélioration de l’avant-poste"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["Mutilation brutale"] = {
285893,
285894,
289489,
},
["Xal’atath nourrie"] = {
285896,
},
["Rune de Vantus : la cabale insatiable"] = {
285897,
285900,
},
["Rune de Vantus : Uu’nat, héraut du Vide"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["Rune de Vantus : Creuset des Tempêtes"] = {
285902,
285925,
285926,
285927,
},
["Teleport Pad"] = {
285905,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Bénédiction de la guerrière de la Nuit"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["Posture de fatigue"] = {
285920,
285922,
},
["Tir en cloche haut"] = {
285921,
},
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
},
["Water Channel Omni"] = {
285934,
},
["Vents de hâte"] = {
285945,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["Drapeau de marqueur"] = {
285955,
},
["Horde Crate Visual"] = {
285957,
},
["Riche en fer"] = {
285958,
285959,
290186,
},
["Invocation de Grong"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["Vitalité rafraîchissante"] = {
285966,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["Armée zandalari"] = {
285970,
},
["Écorce brisée"] = {
285971,
},
["Canon désintégrant en boucle"] = {
285972,
},
["Faveur des Loas"] = {
285974,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["Grong"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["Grondement féroce"] = {
285994,
285996,
285998,
290574,
290575,
},
["Esprits d’or"] = {
285995,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["Frappez-moi !"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["Canalisation d’or"] = {
286026,
},
["Stun Bot Self Destruct Timer"] = {
286030,
286034,
},
["Pierre de foyer du noble jardinier"] = {
286031,
},
["Détonation d’or"] = {
286033,
286035,
286038,
286039,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["Projection d’or"] = {
286040,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Teleport: Treasure Guardian"] = {
286043,
},
["Teleport: Loa Council"] = {
286044,
},
["Teleport: King Rastakhan"] = {
286045,
},
["Teleport: Mekkatorque"] = {
286048,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Festin sanguicellaire"] = {
286050,
287108,
287110,
287112,
},
["Surrégime"] = {
286051,
},
["Teleport: Sea Priest Harbor"] = {
286052,
},
["Teleport: Jaina"] = {
286053,
},
["Un montant de dégâts méchamment élevé"] = {
286059,
},
["Heroes Active Aura"] = {
286076,
},
["Adieu les Portvaillant"] = {
286078,
286151,
},
["Lien de Manapouf : Gnomeregan"] = {
286079,
},
["Entrer dans Tol Dagor"] = {
286080,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Invocation d’Umbric"] = {
286093,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
},
["Summon Umbric"] = {
286096,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["Waiting"] = {
286102,
},
["Sabotage !"] = {
286105,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["Purge des ombres"] = {
286119,
436130,
1218018,
1218019,
},
["Kill Credit: Marker Reached"] = {
286120,
},
["Ombres réplicantes"] = {
286121,
286130,
286131,
286175,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["Fin de la barrière"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["Jet bonus du champ de bataille"] = {
286134,
},
["Peut se transformer"] = {
286136,
290258,
},
["Mise à jour des techniques"] = {
286141,
},
["Toucher de N’Zoth"] = {
286146,
},
["Marqueur visible"] = {
286150,
},
["Clé orange"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["Plateforme de téléporteur"] = {
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Holding Treasure Sack + Pirate Flag (Kul Tiran Skinny Male)"] = {
286173,
},
["Bannière des Voiles-de-Brume"] = {
286177,
},
["Calibrage"] = {
286178,
440722,
440726,
440727,
458102,
460961,
1232058,
1232059,
1232060,
},
["Kill Credit: Core Calibrated"] = {
286188,
},
["Poulet violet"] = {
286192,
},
["Méga-étourdissement"] = {
286194,
},
["Purple Visual"] = {
286195,
},
["Frénésie des Voiles-de-Brume"] = {
286196,
},
["Aura de la bannière"] = {
286197,
},
["Use GPG Target Mirror Image"] = {
286198,
286205,
286238,
286240,
},
["Use GPG 1 Target Mirror Image"] = {
286199,
286239,
286243,
},
["Use GPG Target Visual"] = {
286201,
286237,
286241,
},
["Esprit flottant"] = {
286202,
},
["Green Visual"] = {
286214,
},
["Ressort vert"] = {
286215,
},
["Yellow Visual"] = {
286217,
},
["Vis jaune"] = {
286219,
},
["Grandification"] = {
286220,
286228,
286248,
286559,
},
["Blue Visual"] = {
286223,
},
["Caravane en route"] = {
286224,
},
["Rouage bleu"] = {
286226,
},
["Décret de la Lumière"] = {
286229,
286231,
286232,
395605,
},
["PvP Flag - Alliance Cosmetic"] = {
286233,
},
["PvP Flag - Horde Cosmetic"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversation: Marker Reached"] = {
286246,
},
["Waiting: Not Recommended"] = {
286251,
},
["Conversation: Not Recommended"] = {
286252,
},
["Conversation: Noted"] = {
286253,
},
["Waiting: Noted"] = {
286254,
},
["Téléportation : sanctum de Sef Iwen"] = {
286255,
},
["Voile-de-Brume un jour"] = {
286257,
},
["Invocation d’un pirate des Voiles-de-Brume"] = {
286258,
},
["Shield Generator Spawn Visual"] = {
286259,
},
["Lantern Target Visual Mirror Image"] = {
286261,
286264,
286286,
},
["Lantern Target Visual"] = {
286265,
286266,
286287,
286288,
},
["Cap’taine Ti’Biscuit"] = {
286268,
},
["Conversation: He's Big!"] = {
286273,
},
["Cape usée"] = {
286277,
},
["Enracinement"] = {
286278,
},
["Barrage des Voiles-de-Brume"] = {
286280,
},
["Shield Generator Killed Debuff"] = {
286282,
},
["Shield Generator Killed Debuff Tester"] = {
286283,
},
["Kill Shield Generator"] = {
286285,
},
["Grandement endommagé"] = {
286289,
},
["Gardien - Suivi de vie"] = {
286291,
},
["AI Cast - Cannon Barrage"] = {
286293,
},
["Salve de roquettes"] = {
286295,
},
["Empreinte du Vide"] = {
286296,
},
["Coup convaincant"] = {
286305,
},
["Départ de Sylvanas"] = {
286308,
},
["Summon Mole Machine 01"] = {
286311,
},
["Summon Mole Machine 02"] = {
286312,
},
["Pilotage de bombardier prototype"] = {
286323,
},
["Invocation de garde du feu"] = {
286325,
286359,
},
["Pierre de foyer de cracheur de feu"] = {
286331,
},
["Signal des canonniers"] = {
286332,
},
["Sauvegarde du gladiateur"] = {
286341,
286342,
288756,
293809,
},
["Bijou maudit du gladiateur"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["Recouvert de miel"] = {
286351,
},
["Waiting: Enough for Now"] = {
286352,
},
["Pierre de foyer de fêtard de la fête des Brasseurs"] = {
286353,
},
["Apeuré !"] = {
286363,
},
["Appel depuis le Vide"] = {
286371,
287124,
},
["Frisson de la mort"] = {
286373,
357278,
357279,
357282,
357283,
450331,
454371,
454379,
1252813,
1252816,
},
["Scroll Visual"] = {
286376,
},
["Attaque à la lance"] = {
286377,
286386,
286389,
286391,
},
["Tranquillisé"] = {
286380,
},
["Tourte au miel"] = {
286381,
},
["Puissance empyréenne"] = {
286390,
286392,
286393,
326732,
326733,
},
["Invocation de moissonneur"] = {
286398,
},
["Tenu par un moissonneur"] = {
286406,
},
["Points de vie de Jaina à 70%"] = {
286411,
287968,
},
["Ping Mortar"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["Cancel Personal Phase"] = {
286419,
286456,
},
["Groupe d’abordage tribord"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["Dispersion spirituelle"] = {
286430,
},
["Cœur nécrotique"] = {
286431,
286433,
286434,
},
["Décharge du cœur nécrotique"] = {
286435,
},
["Tempête tourbillonnante de jade"] = {
286436,
286439,
},
["Portail interdimensionnel pour mascottes"] = {
286438,
},
["Océan"] = {
286442,
286444,
},
["Attrait de la Nature"] = {
286445,
},
["Furie de la Lumière"] = {
286447,
286740,
415731,
415732,
415735,
415736,
},
["Combo nécrotique"] = {
286450,
289568,
},
["Réaction de l’océan"] = {
286457,
},
["Réaction de la tempête"] = {
286458,
},
["Conversation: Abort!"] = {
286460,
},
["Énergiser le robot"] = {
286462,
286463,
286720,
286722,
},
["Déploiement des générateurs de bouclier"] = {
286465,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Mécantule"] = {
286472,
286478,
286514,
},
["Frappe énergisée"] = {
286473,
},
["Stun Bot Death Visual"] = {
286479,
},
["Choc anti-piratage"] = {
286480,
286516,
},
["Petit lézard-tonnerre"] = {
286482,
},
["Petit de Pa’ku"] = {
286483,
},
["Rejeton de Krag’wa"] = {
286484,
},
["Conversation: Enough for Now"] = {
286485,
},
["Esprits harmonieux"] = {
286487,
286488,
},
["Flammes rampantes"] = {
286501,
},
["Invocation d’un tir de canon"] = {
286506,
},
["Tourbillon de haches effroyables"] = {
286509,
},
["Quête acceptée"] = {
286515,
},
["Téléportation : Mekkanivelle"] = {
286519,
},
["Fort Daelin Assassination Phasing"] = {
286522,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Conversation: My Choice"] = {
286535,
},
["Invocation de l’âme du prêtre des marées"] = {
286544,
},
["Invocation de l’âme de la prêtresse des marées"] = {
286545,
},
["Morsure de Morfil"] = {
286546,
},
["Transmutation : herbes en objets à ancre"] = {
286547,
},
["Light's Judgment (DNT)"] = {
286557,
},
["Voile des marées"] = {
286558,
},
["Zéphyr de Talanji"] = {
286564,
286566,
},
["Ombres de la discorde"] = {
286567,
},
["Bannissement de Talanji"] = {
286568,
},
["Musique de la Horde dans le goulet des Chanteguerres"] = {
286572,
},
["Rien de personnel"] = {
286573,
286579,
286581,
289467,
},
["Cafard mécanique"] = {
286574,
},
["Musique de l’Alliance dans le goulet des Chanteguerres"] = {
286575,
},
["Rat lépreux"] = {
286576,
},
["Scepter Swapped Credit"] = {
286578,
},
["Chien d’alarme"] = {
286582,
},
["Jambes à son cou !"] = {
286583,
},
["Musique de préparation"] = {
286584,
},
["Danse de Chi Ji"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["Tenir la lance"] = {
286590,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Décharge de gigavolts"] = {
286597,
286646,
287757,
},
["AI Cast - Gyrocopter Bomb"] = {
286598,
},
["Signal aux pilotes de gyrocoptère"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Grappling Hook Rope Effect"] = {
286604,
286620,
},
["Houle torrentielle"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Trigger Raal"] = {
286611,
},
["Mole Machine Cosmetics"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["Dilution sanguicellaire"] = {
286630,
},
["Reconstruction sanguicellaire"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Teleport: Zuldazar Raid"] = {
286635,
},
["Canalisation de portail de l’Exodar"] = {
286636,
},
["Teleport: Crucible of Storms"] = {
286637,
},
["Reliques de pouvoir"] = {
286638,
286639,
286642,
286643,
},
["Send Event: Flying Machine Arrives"] = {
286640,
},
["Play Blood Moon Cinematic"] = {
286641,
},
["Invocation sanguicellaire"] = {
286644,
},
["Thermo-dégradation sanguicellaire"] = {
286647,
},
["Pousser vers l’avant"] = {
286648,
},
["Chromatographie sanguicellaire"] = {
286649,
},
["Recalibrage sanguicellaire"] = {
286651,
},
["Tannerie sanguicellaire"] = {
286652,
},
["Altération sanguicellaire"] = {
286654,
},
["Trainned Pterrordax - Exit at Target"] = {
286655,
290081,
},
["Jeter une citrouille"] = {
286661,
286681,
},
["Scenario Complete"] = {
286662,
299154,
},
["Wipe Teleport"] = {
286663,
288396,
288397,
},
["Expulsion sanguicellaire"] = {
286665,
},
["Jeter un navet"] = {
286682,
},
["Jeter une courge"] = {
286683,
},
["Jeter une carotte"] = {
286684,
},
["Invocation d’Élune"] = {
286687,
286691,
},
["Regard de Bwonsamdi"] = {
286699,
},
["Invocation d’un noyau d’énergie"] = {
286702,
286712,
},
["Rayon sentinelle"] = {
286703,
298245,
298247,
310986,
401089,
1277013,
},
["Canalisation de nature omni"] = {
286705,
},
["Canalisation de portail de Pandarie"] = {
286709,
},
["Délévitateur X-52"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Brewmaiden Despawn Control Aura"] = {
286718,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Esprit rappelé"] = {
286724,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["Fausse attaque"] = {
286734,
},
["Protocole anti-piratage"] = {
286735,
},
["Fureur des braises"] = {
286737,
},
["Rejoindre le rivage"] = {
286738,
},
["Bénédiction de l’Ordre des Braises"] = {
286739,
},
["Choc nécrotique"] = {
286742,
},
["Always Hit Effect Flag Test"] = {
286745,
},
["Always Hit Effect Flag Test (Heartbeat Resist)"] = {
286746,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["Courroux de la guerrière de la Nuit"] = {
286777,
289156,
289157,
289159,
},
["Trépas dirigé"] = {
286779,
},
["Aboiement terrifiant"] = {
286780,
},
["Jeté périodique de caisse"] = {
286781,
},
["Injonction de Bwefya"] = {
286782,
},
["Munitions d’azérite"] = {
286783,
286800,
286801,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["Minichar araignée"] = {
286790,
},
["Lame pesteuse"] = {
286802,
286803,
286805,
},
["Soin de Brunepatte"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["File d’attente pour Sombranche"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["File d’attente pour les Gardiens tourmentés"] = {
286813,
},
["File d’attente pour la Faille d’Aln"] = {
286814,
},
["File d’attente pour les Arcqueducs"] = {
286815,
},
["File d’attente pour l’Athenaeum royal"] = {
286816,
},
["File d’attente pour la Nocteflèche"] = {
286817,
},
["File d’attente pour l’ascension du Traître"] = {
286818,
},
["File d’attente pour le Jugement des Valeureux"] = {
286819,
},
["File d’attente pour les portes de l’enfer"] = {
286820,
},
["File d’attente pour les Salles des Lamentations"] = {
286822,
},
["File d’attente pour la Chambre de l’Avatar"] = {
286823,
},
["File d’attente pour la chute du Trompeur"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["File d’attente pour la Brèche de Lumière"] = {
286826,
},
["File d’attente pour la Descente interdite"] = {
286827,
},
["File d’attente pour la Fin de l’espoir"] = {
286828,
},
["File d’attente pour le Siège du Panthéon"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["Chaînes infernales"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["Âme en peine maccarbre"] = {
286837,
},
["Conversation : plainte"] = {
286839,
},
["Impulsion résonante"] = {
286840,
},
["Éruption résonante"] = {
286842,
286843,
1237117,
1237125,
},
["Focalisation résonante"] = {
286844,
286848,
},
["Renforcement du sceptre"] = {
286849,
},
["File d’attente pour la bataille de Sombrivage"] = {
286850,
},
["Aller à Sombrivage"] = {
286852,
},
["Interact (Summon Bon Voyage 6000)"] = {
286853,
286891,
},
["Portail : port de Zuldazar"] = {
286854,
},
["Goblin Rocket - Player (Reverse Cast)"] = {
286858,
},
["Annuler la conversation : plainte"] = {
286859,
},
["Tour en fusée"] = {
286860,
},
["Cascade résonante"] = {
286861,
286862,
286888,
368742,
368751,
368754,
368884,
},
["Lancement de bombardier"] = {
286863,
},
["Verres bifocaux bioniques ondulés"] = {
286864,
},
["Verres bifocaux bioniques V1V-4C-1T3"] = {
286865,
},
["Verres bifocaux bioniques V1V-4C-1T3 chargés"] = {
286866,
},
["Lunettes à engrenages ondulées"] = {
286867,
},
["Lunettes à engrenages V1V-4C-1T3"] = {
286868,
},
["Lunettes à engrenages V1V-4C-1T3 chargées"] = {
286869,
},
["Binocles orthogonaux ondulés"] = {
286870,
},
["Binocles orthogonaux V1V-4C-1T3"] = {
286871,
},
["Binocles orthogonaux V1V-4C-1T3 chargés"] = {
286872,
},
["Bésicles synthétiques ondulées"] = {
286873,
},
["Bésicles synthétiques V1V-4C-1T3"] = {
286874,
},
["Bésicles synthétiques V1V-4C-1T3 chargées"] = {
286875,
},
["Canonnade"] = {
286876,
286885,
286892,
},
["Force React: Terrace of the Chosen"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["Fiole de flamme"] = {
286898,
},
["Focalisation élémentaire"] = {
286899,
395694,
},
["Bouclier résonant"] = {
286900,
},
["Contrecoup résonant"] = {
286901,
},
["Geyser instable"] = {
286902,
286903,
298106,
},
["Déclenchement d’arme"] = {
286908,
},
["Canalisation du Vide omni"] = {
286909,
286910,
},
["Activer (invocation du bombardier expérimental de Pozzik)"] = {
286912,
},
["Drew Test"] = {
286914,
358608,
},
["Pierre d’alchimiste des marées"] = {
286921,
},
["Pierre d’alchimiste robuste"] = {
286922,
},
["Pierre d’alchimiste éternelle"] = {
286923,
},
["Capitaine Hartford"] = {
286924,
},
["Pozzik's Bomber - Player (Reverse Cast)"] = {
286925,
},
["Tour en bombardier de Pozzik"] = {
286926,
},
["Domination de l’élémentaire"] = {
286927,
290658,
},
["Rare"] = {
286928,
396396,
},
["Pterrordax Fly to String ID Point"] = {
286929,
},
["Souvenir perdu"] = {
286930,
286937,
286939,
286941,
287003,
},
["Élite rare"] = {
286931,
},
["Warn Players of Release Seal (Retribution) - Ra'wani"] = {
286934,
},
["Warn Players of Release Seal (Reckoning) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["Explosion moyenne"] = {
286942,
},
["Léthargie entropique"] = {
286944,
},
["Armure ancestrale des Barbe-de-Bronze"] = {
286946,
290845,
},
["Armure ancestrale des Sin’dorei"] = {
286948,
290839,
},
["Tonnerre tectonique"] = {
286949,
286967,
286976,
},
["Rp Start Credit"] = {
286950,
290135,
},
["Rp Done Credit"] = {
286951,
297056,
298340,
},
["Téléportation vers le transporteur aérien"] = {
286952,
},
["Pointes épineuses"] = {
286953,
290480,
},
["Murloc titan"] = {
286955,
},
["Régénération élémentaire"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
},
["En pilotage automatique"] = {
286964,
313079,
},
["Out of Bounds! (Teleport)"] = {
286966,
},
["Out of Bounds (Warning)"] = {
286968,
},
["Out of Bounds! (Periodic - Warning)"] = {
286969,
344602,
344631,
344649,
},
["Contrôler un élémentaire d’eau"] = {
286970,
},
["Cancel: On Autopilot"] = {
286972,
},
["Bourrasque explosive"] = {
286973,
306289,
307041,
307047,
310205,
323777,
374080,
1259804,
},
["Lost Memory 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Lost Memory 2"] = {
286984,
},
["Lost Memory 3"] = {
286985,
},
["Lost Memory 4"] = {
286986,
},
["Braises brûlantes"] = {
286987,
286988,
370819,
},
["Braise déchaînée"] = {
286989,
},
["Army Leaves (DNT)"] = {
286990,
},
["Poing des marées"] = {
286997,
},
["Cargo Bot Aura"] = {
287001,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
289946,
289947,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Spawn Shield Visual"] = {
287025,
},
["Contrebandier"] = {
287028,
287113,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["Balayage de pièces"] = {
287037,
405491,
},
["Guide du Vide"] = {
287050,
},
["Météo de Tempestion"] = {
287051,
},
["Re-discombobulateur"] = {
287052,
},
["Fureur de Xuen"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["Invocation maléfique"] = {
287059,
287060,
},
["Chevaucher Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Flèches noires"] = {
287064,
287066,
287067,
287068,
287069,
287075,
289968,
290023,
},
["Départ de Tol Dagor"] = {
287065,
1216229,
1217895,
},
["Accumulation de puissance"] = {
287070,
},
["Or liquide"] = {
287072,
287073,
401246,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["Ordre de Xal’atath"] = {
287076,
},
["Membre de la brigade de citoyens"] = {
287079,
},
["Sifflet de la brigade de citoyens"] = {
287080,
},
["Fissure de givre"] = {
287082,
287083,
287084,
},
["Positionnement du bois"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["Positionnement de la soie"] = {
287088,
},
["Positionnement de noyau d’énergie runique"] = {
287089,
},
["Contrôler une bête de combat"] = {
287090,
287091,
305069,
},
["Encourager un feu follet"] = {
287092,
},
["Conséquences féroces"] = {
287093,
287097,
},
["Filet de chasseur"] = {
287094,
},
["Dompter un ours"] = {
287095,
},
["Générateur de tunnel spatiotemporel"] = {
287098,
287226,
287952,
288232,
},
["Pincement au cœur"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["Fauchage effroyable"] = {
287109,
287116,
287147,
},
["Téléportation mal évaluée"] = {
287114,
},
["Réparations d’urgence"] = {
287118,
291077,
305129,
362308,
432837,
449036,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["Conviction vertueuse"] = {
287126,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
},
["Casque de plongée prêté"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["Combat mortel"] = {
287143,
},
["Droit de passage"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["Canon du bombardier prototype"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["Piloter le sous-marin"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["Discombobulation"] = {
287167,
456247,
1216627,
},
["Explosion de réserves de munitions"] = {
287168,
},
["Salve électrisante"] = {
287169,
},
["Infusion du vaudou"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["Communion avec le vent"] = {
287177,
451576,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
287186,
},
["Canalisation de portail de Shattrath"] = {
287187,
288540,
},
["Groupe d’abordage bâbord"] = {
287188,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Canalisation de portail d’Azsuna"] = {
287193,
288451,
},
["Zone de combat - Absolution"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["Gardien fantassin"] = {
287197,
},
["Torpille de feu"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["Nuage de peste"] = {
287214,
287215,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["Evil Twin Force Cast"] = {
287222,
},
["Farouche"] = {
287224,
347840,
},
["Tir d’artillerie du M.E.C.H."] = {
287227,
287228,
},
["Rayon de rituel"] = {
287230,
},
["Casque de domination"] = {
287231,
},
["Dilution aqueuse"] = {
287234,
},
["Reconstruction aqueuse"] = {
287235,
},
["Explosion de gaz chancreux"] = {
287236,
},
["Ritual Beam (Yellow/Black)"] = {
287241,
},
["Ritual Beam (Red/Black)"] = {
287242,
},
["Arsenal prototype"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Récolte précoce"] = {
287251,
287253,
287255,
},
["Yéti lié"] = {
287252,
},
["Gros calibre"] = {
287256,
},
["Source de mana"] = {
287259,
287260,
287261,
},
["Lueur de lumière"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
414593,
416618,
416619,
418339,
},
["Invocation aqueuse"] = {
287270,
},
["Chromatographie aqueuse"] = {
287271,
},
["Recalibrage aqueux"] = {
287272,
},
["Tannerie aqueuse"] = {
287273,
},
["Altération aqueuse"] = {
287274,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["Thermo-dégradation aqueuse"] = {
287279,
},
["Indignation de dragonnet de givre"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
},
["Cristal de mana récupéré"] = {
287287,
},
["Fiole des faux-fuyants"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["Faim de la fin"] = {
287291,
287292,
},
["Remonté"] = {
287297,
289186,
},
["Royaume de N’Zoth"] = {
287298,
},
["Illuminer"] = {
287299,
292878,
294468,
294469,
294470,
417970,
417971,
},
["Marée montante"] = {
287300,
287302,
467665,
},
["Jouer Lune de sang"] = {
287304,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["Twilight Reagent Visual"] = {
287311,
},
["Suivi des joueurs dans la zone de siège"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Summon: Tiki Army (Bunny)"] = {
287318,
},
["Attend Furie sanguinaire"] = {
287323,
287324,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Roquette défensive"] = {
287329,
287335,
287341,
},
["Promesse de délivrance"] = {
287336,
287337,
287340,
},
["Lune de sang"] = {
287339,
355995,
360258,
},
["Téléportation vers l’invocateur"] = {
287344,
},
["Mine rampante - Abandonner le véhicule"] = {
287345,
},
["Armée de tikis"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["Invocation : armée de tikis (masque des esprits)"] = {
287352,
},
["Examiner"] = {
287354,
301174,
301187,
316350,
323998,
327321,
347872,
355104,
355105,
386618,
386644,
1214928,
1214936,
1233653,
1260750,
},
["Révélation soudaine"] = {
287355,
287356,
287360,
360513,
},
["Grunt contaminé"] = {
287358,
},
["Invocation : armée de tikis (masque des ombres)"] = {
287359,
},
["Invocation : armée de tikis (masque de puissance)"] = {
287361,
},
["Poix brûlante"] = {
287363,
287365,
287896,
287921,
290889,
},
["Proctor"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Taillade des ombres"] = {
287369,
296447,
361057,
362653,
362654,
},
["Puissance oppressante"] = {
287370,
287478,
},
["Esprits de la folie"] = {
287371,
287453,
},
["Invocation de ressources"] = {
287382,
287532,
287533,
287534,
},
["Invocation de fer"] = {
287387,
287388,
287389,
287390,
},
["Vile rune"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["Commandement de péon"] = {
287401,
287403,
},
["Roquette perforante"] = {
287404,
},
["Lance-roquettes perforant"] = {
287408,
},
["Masque des ombres"] = {
287409,
},
["Canalisation de portail de Boralus"] = {
287413,
},
["Rune purificatrice"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["Faille corrompue"] = {
287417,
},
["Renouveau angélique"] = {
287419,
},
["Tunnel du Vide"] = {
287423,
},
["Fléau du voleur"] = {
287424,
},
["Escalader"] = {
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
},
["Masque des esprits"] = {
287429,
},
["Canalisation de portail de Lune-d’Argent"] = {
287432,
},
["Trait givrant"] = {
287437,
375401,
375573,
391825,
},
["Déplacement chaotique"] = {
287438,
289383,
290369,
291146,
},
["Potion de l’œil révélateur"] = {
287443,
287447,
287448,
287449,
},
["Change Seats (DNT)"] = {
287451,
},
["Cœur de givre"] = {
287460,
287461,
289220,
289221,
},
["Masque de puissance"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["Commandement des mines"] = {
287464,
},
["Ombre d’Élune"] = {
287467,
287468,
287471,
},
["Prière pour les défunts"] = {
287469,
},
["Canalisation de portail de Zandalar"] = {
287470,
},
["Fournitures livrées"] = {
287474,
287572,
},
["Fournitures lâchées"] = {
287475,
287477,
287483,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["Fournitures 1"] = {
287491,
},
["Fournitures 2"] = {
287492,
},
["Formule : Baguette d’enchantement d’Iwen"] = {
287499,
},
["Fournitures 3"] = {
287500,
},
["Fournitures 4"] = {
287501,
},
["Fournitures 5"] = {
287502,
},
["Tigre alpha"] = {
287503,
287504,
},
["Venin toxique"] = {
287505,
},
["Arpente-vent"] = {
287506,
290500,
290501,
357633,
},
["Rugissement de dévastation mentale"] = {
287507,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["Effusion surnaturelle"] = {
287511,
},
["Écorce brûlée"] = {
287520,
},
["Ka-boum !"] = {
287525,
287526,
},
["Chasseur de tempêtes"] = {
287527,
287528,
},
["Sac d’explosifs"] = {
287530,
290190,
},
["Invocation de fureur de marée"] = {
287536,
},
["Tourbe corrompue"] = {
287538,
287539,
288483,
},
["Invocation de chancrelin"] = {
287551,
287552,
287553,
},
["Protection enveloppante"] = {
287566,
287568,
287603,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["Atterrissage gobelin"] = {
287574,
},
["Renvoyer le péon"] = {
287578,
289253,
289275,
},
["Tourner les pages"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["Orbe de sang"] = {
287593,
},
["Invocation de sentinelle V-013773"] = {
287595,
},
["Commandement de matelot"] = {
287596,
287597,
},
["Chaînes de gyrocoptère"] = {
287598,
},
["Points de pression"] = {
287599,
450432,
457389,
},
["Conduire un char araignée"] = {
287600,
},
["Autodestruction du lance-roquettes"] = {
287601,
},
["Rempart des anciens"] = {
287604,
287605,
},
["Poings de fureur démente"] = {
287606,
},
["Autodestruction ciblant le lance-roquettes"] = {
287607,
},
["Déraciné"] = {
287608,
},
["Ingénierie gnome supérieure"] = {
287614,
},
["Voie de Niuzao"] = {
287615,
287616,
287623,
},
["En attente de Niuzao"] = {
287617,
},
["Commentaire de Xal’atath"] = {
287620,
},
["Invocation d’un ravasaure apprivoisé"] = {
287621,
},
["Animation"] = {
287624,
287629,
302570,
302650,
307951,
307970,
307972,
309410,
312785,
317355,
318069,
327108,
328112,
328174,
347749,
350898,
387730,
1303334,
1311855,
},
["Poigne du givre"] = {
287626,
},
["Régénération d’arbre - Phase 1"] = {
287627,
},
["Aspirateur à azérite"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["Décoctions d’apothicaire"] = {
287631,
287633,
},
["Tir magnétique"] = {
287632,
287666,
},
["Éclats de chaos"] = {
287637,
287656,
287658,
287660,
387386,
387387,
387390,
},
["Peste d’apothicaire"] = {
287638,
},
["Baume d’apothicaire"] = {
287639,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Lames résonnantes"] = {
287649,
287650,
287653,
},
["Entrer dans la vision de N’Zoth"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Faim sans fin"] = {
287662,
287664,
287665,
287668,
287669,
287674,
297255,
297294,
297302,
362576,
362581,
362582,
1303124,
},
["Turbopoings"] = {
287681,
},
["Forme de Naga"] = {
287684,
},
["Pour le Dieu du sang !"] = {
287688,
},
["Lien aveugle"] = {
287692,
287693,
},
["Invocation de Zekhan"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["Réparation d’urgence"] = {
287697,
430128,
430148,
},
["Stratagème supérieur"] = {
287699,
287700,
287701,
},
["Pluies abondantes"] = {
287702,
},
["Monter à bord du bateau de contrebandier"] = {
287704,
},
["Déferlante de tirs"] = {
287707,
287711,
287715,
336867,
336869,
391559,
391561,
},
["Monte à bord"] = {
287709,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["Mort refusée"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["Bonté de l’Empyrée"] = {
287729,
287730,
287731,
387791,
387792,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["Santé mentale - barre d’énergie"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["Orbe de force"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["Manœuvres d’évasion !"] = {
287751,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Rider Visual"] = {
287755,
},
["Transformation de Trogg"] = {
287756,
287758,
290530,
},
["Fureur de Tonneraan"] = {
287768,
287801,
287802,
},
["Vigilance de N’Zoth"] = {
287769,
301125,
},
["Inversion du mal"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["Sortez !"] = {
287772,
},
["Pulsar arcanique"] = {
287773,
287784,
287790,
305179,
},
["Ankh ancien"] = {
287774,
287775,
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["Rituel de foudre"] = {
287779,
287783,
},
["Traversée du pont de glace"] = {
287782,
},
["Objective Complete - Incursions (Update Auras/Phase)"] = {
287785,
},
["Pompe à carburant gobeline"] = {
287787,
},
["Fusil gobelin"] = {
287791,
466973,
466974,
},
["Faculté d‘adaptation"] = {
287803,
287805,
287808,
287809,
287810,
287811,
},
["Taupe mécanique contaminée"] = {
287812,
},
["Percer la coque"] = {
287814,
288268,
},
["Jet de peste"] = {
287815,
},
["Utilisation du canon à main improvisé"] = {
287816,
},
["Repli tactique"] = {
287818,
287821,
287827,
304116,
},
["Volonté de Krag’wa"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Terreur de l’esprit"] = {
287822,
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["Infusion secrète"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["Canon à main improvisé"] = {
287838,
287868,
},
["Visuel de drapeau de marqueur"] = {
287839,
},
["Pacte de Bwonsamdi"] = {
287840,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Pacte de bwonsamdi"] = {
287841,
},
["Inversion d’incantation d’image miroir"] = {
287844,
310783,
},
["Roquettes gobelines"] = {
287847,
289280,
},
["Charge surchargée"] = {
287850,
},
["Mégacanon"] = {
287854,
287855,
287881,
},
["Épuisé"] = {
287863,
289019,
324378,
324448,
325953,
346361,
353259,
366855,
366856,
1288858,
},
["Mouvements de Valtrois"] = {
287865,
287866,
},
["Sanctuaire des Ombres"] = {
287869,
},
["Bannière des Volduni"] = {
287871,
},
["Faille de la mort"] = {
287872,
288048,
289893,
318999,
319091,
319126,
360702,
360703,
360704,
360705,
360706,
360742,
},
["Frénésie volduni"] = {
287873,
},
["Explosion de bestiole"] = {
287877,
287885,
},
["Siège !"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["Renforcement de la tempête"] = {
287887,
363783,
},
["Renforcement de la tempête supérieur"] = {
287889,
},
["Mitraille de mouton"] = {
287891,
},
["Ça sent le brûlé !"] = {
287895,
287922,
},
["Appui sur un bouton"] = {
287897,
287899,
287918,
287919,
},
["A.G.I.L. activé"] = {
287915,
287916,
290042,
290051,
290052,
},
["Surcharge intensive"] = {
287917,
},
["Lame fauchante"] = {
287926,
},
["Lien d’eau"] = {
287927,
},
["Signal au mouton détonant"] = {
287929,
},
["Vulpérin un jour"] = {
287932,
},
["Invocation d’un Vulpérin"] = {
287933,
},
["Remède de la nature"] = {
287938,
287940,
},
["Vents puissants"] = {
287939,
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["Bling Bling"] = {
287945,
},
["Vindicte ultime"] = {
287947,
290786,
355614,
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["Temps de recharge de A.G.I.L."] = {
287967,
},
["[DNT] Windwrap State"] = {
287969,
},
["Invocation d’une tornade de sable"] = {
287971,
},
["Annulation du véhicule"] = {
287975,
},
["AI Cast - Dousing Totem"] = {
287977,
},
["Totem d’extinction"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["Racines d’Onu"] = {
287983,
},
["Croissance paisible"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["Attaque du familier"] = {
287988,
},
["Invocation d’un chien chancreux"] = {
287990,
},
["Tambour"] = {
287992,
1279933,
1315981,
},
["Brume horrifique"] = {
287994,
},
["Voile électrique"] = {
287995,
},
["Bébé raptor zandalari"] = {
287996,
},
["Courvite"] = {
287997,
},
["Sublimé"] = {
287998,
296484,
},
["Miroir de destin lié"] = {
287999,
291170,
},
["Ping Plumeria Freed"] = {
288001,
},
["Murmure de N’Zoth"] = {
288002,
288005,
300022,
300023,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
},
["Grimpeur"] = {
288006,
},
["Aviah - Exit at End"] = {
288007,
},
["Tanzil"] = {
288009,
},
["Nacelle corsaire"] = {
288013,
},
["Périlleux"] = {
288017,
},
["Sorcier"] = {
288018,
},
["Plainte"] = {
288019,
},
["Chaotique"] = {
288020,
},
["Barrière de diamant"] = {
288024,
288034,
295643,
},
["Entrée du personnage-joueur dans le donjon"] = {
288025,
},
["Pain aux fruits rouges"] = {
288027,
288028,
288029,
},
["Steak assaisonné avec des patates"] = {
288030,
288032,
288033,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["Incantation de familier Dévorer la magie"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["Cible marquée"] = {
288037,
288038,
},
["Éclair des marées"] = {
288040,
},
["Élémentaire déferlant"] = {
288045,
288046,
288083,
},
["Incantation de verrou magique de familier"] = {
288047,
},
["Goutte d’eau déferlante"] = {
288052,
},
["Explosion flétrissante"] = {
288053,
367503,
367504,
367705,
},
["Véritable perroquet"] = {
288054,
},
["Férocité déchaînée"] = {
288056,
288060,
389603,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["À l’affût"] = {
288079,
288146,
288158,
288202,
302331,
324222,
324238,
324241,
324245,
324257,
324264,
},
["Lame froide, sang chaud"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["Météore chaotique"] = {
288081,
288082,
},
["Explosion déferlante"] = {
288086,
396037,
396038,
},
["Rastakhan - Pièce lumineuse"] = {
288088,
},
["Me cacher"] = {
288089,
},
["Rastakhan - Pièce sombre"] = {
288092,
},
["Invocation d’un élémentaire de tempête de sable"] = {
288093,
},
["Rupture de peste"] = {
288094,
289163,
},
["Transfert à l’entracte"] = {
288096,
},
["Braises fumantes"] = {
288101,
288102,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["Racines immobilisantes"] = {
288108,
},
["Ire of the Deep Orb Visual"] = {
288110,
},
["Icecrown Arrival Aura"] = {
288112,
},
["Coup de bec incendiaire"] = {
288116,
1307095,
},
["Bec incendiaire"] = {
288120,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["Présence d’esprit"] = {
288121,
288125,
288126,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["Désactiver le robot étourdisseur"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["Jailor of the Damned - Abandon"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["Pterrordax - Exit at End"] = {
288140,
},
["Griffes de dragon"] = {
288149,
},
["Mise à l’épreuve"] = {
288151,
},
["Appel de jeune dragonnet"] = {
288153,
},
["Placer la lanterne"] = {
288155,
288157,
288512,
},
["R.A.G.E."] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["Faiblesse azéritique"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["Passif"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
428569,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["Canons armés"] = {
288168,
},
["Réveil glacial"] = {
288170,
},
["Potion des états mouvants"] = {
288176,
},
["Potion de durabilité"] = {
288182,
},
["Remplace mains nues par attaque de moine"] = {
288185,
},
["Volée d’étincelles"] = {
288188,
383917,
383935,
384351,
},
["Marque des tempêtes"] = {
288190,
288192,
},
["Marque des mers"] = {
288191,
288195,
},
["Dû de Bwonsamdi"] = {
288193,
},
["Marché de Bwonsamdi honoré"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["Arrêt du maniement d’un canon"] = {
288208,
},
["Rite mortuaire"] = {
288217,
288290,
328362,
328363,
},
["Glace réfringente"] = {
288219,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["Régler le niveau de la clé mythique sur 14"] = {
288227,
},
["Régler le niveau de la clé mythique sur 13"] = {
288228,
},
["Régler le niveau de la clé mythique sur 12"] = {
288229,
},
["Régler le niveau de la clé mythique sur 11"] = {
288230,
},
["Régler le niveau de la clé mythique sur 10"] = {
288231,
},
["Lier la clé mythique au donjon Atal’Dazar"] = {
288235,
},
["Fournir des explosifs"] = {
288236,
},
["Lier la clé mythique au donjon Port-Liberté"] = {
288237,
},
["Lier la clé mythique au donjon Repos des rois"] = {
288239,
},
["Lier la clé mythique au donjon Sanctuaire des Tempêtes"] = {
288241,
},
["Lier la clé mythique au donjon Siège de Boralus"] = {
288242,
},
["Lier la clé mythique au donjon Temple de Sephraliss"] = {
288243,
},
["Lier la clé mythique au donjon Le Filon"] = {
288244,
},
["Spawn of Laminaria Controller"] = {
288245,
},
["Lier la clé mythique au donjon Tréfonds Putrides"] = {
288246,
},
["Lier la clé mythique au donjon Tol Dagor"] = {
288247,
},
["Lier la clé mythique au donjon Manoir Malvoie"] = {
288248,
},
["Ajouter l’affixe Infesté à la clé mythique"] = {
288250,
},
["Rupture de flamme"] = {
288256,
},
["La spéciale Zéboulon"] = {
288270,
288272,
},
["Fuite de vapeur"] = {
288271,
288334,
},
["Archimage de glace"] = {
288274,
},
["Butin de guerre"] = {
288275,
},
["Vitesse maximale"] = {
288279,
},
["Fureur de Yu’lon"] = {
288282,
},
["Invocation de Yu’lon"] = {
288283,
289521,
296783,
},
["Sol arctique"] = {
288297,
288408,
288409,
288510,
},
["Panneau dévissé"] = {
288299,
},
["Salve nécrotique"] = {
288300,
317367,
451268,
},
["Lune noire"] = {
288301,
288302,
288303,
1249382,
1316435,
1316437,
1316438,
1329044,
1329112,
1329114,
1329115,
1329136,
1329140,
1329162,
},
["Bris d’os"] = {
288306,
288316,
288318,
288359,
},
["Forcer le créateur de démon à me chevaucher"] = {
288310,
430386,
1287920,
},
["Répandeur de peste"] = {
288314,
},
["Éclats glaciaires de test"] = {
288322,
},
["Éclats glaciaires"] = {
288324,
288325,
303779,
303781,
303782,
},
["Réparation du téléporteur"] = {
288326,
},
["Griffe rasoir de Kimbul"] = {
288328,
288330,
288332,
288333,
},
["Attracteur de gorens rouillé de Kaz"] = {
288335,
},
["Invocation de goren"] = {
288336,
},
["Évacuation de chaleur"] = {
288337,
288338,
288366,
},
["Rayon glacial"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["Pile de gorens !"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["Circuits énergisés"] = {
288356,
},
["Invocation de familier mine rampante"] = {
288357,
},
["Impulsion énergisée"] = {
288360,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["La spéciale Zéboulon prête"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["Dévastation ombreuse"] = {
288381,
288382,
},
["Mers vengeresses"] = {
288392,
289905,
},
["Magie des Arcanes"] = {
288398,
288399,
},
["Appel de technique de corsaire à bâbord"] = {
288401,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["Pompe à carburant gnome"] = {
288404,
},
["Ability Callout Corsair on the Port Side"] = {
288405,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Jump Starting (DNT)"] = {
288413,
},
["Magus de la mort"] = {
288417,
288544,
290187,
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["Invocation d’une âme funeste"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["Patte-Noire"] = {
288438,
},
["Sélection de la santé mentale"] = {
288439,
},
["Invocation d’une furie des tempêtes"] = {
288440,
},
["Chute de glace"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
337415,
337416,
337417,
337418,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Jaina RP Intro"] = {
288447,
},
["Invocation de Kelsey dans un char"] = {
288448,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["Frappe de l’enclume"] = {
288452,
288455,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["Folie : Terrifié"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
},
["Canalisation de portail d’A’shran"] = {
288462,
},
["Invocation d’esprit de Bien-né"] = {
288463,
288464,
},
["Proxy - Joueur"] = {
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Ping Teammate"] = {
288469,
},
["Despawn Player Proxy"] = {
288470,
},
["Commandes"] = {
288472,
},
["Marker Flag Visual"] = {
288474,
},
["Aura de résistance à l’Ombre"] = {
288477,
288509,
295668,
295669,
},
["Libération de l’âme funeste !"] = {
288478,
},
["Doomsoul Visuals"] = {
288480,
},
["Sentinelle de Sombrivage"] = {
288486,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Don de bois"] = {
288490,
},
["Expulsion de flamme"] = {
288491,
},
["Cadavre roussi"] = {
288492,
},
["Chimère d’Orneval"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["Kodo effrayé"] = {
288499,
},
["Sabre-de-nuit acajou"] = {
288503,
},
["Sabre-de-nuit kaldorei"] = {
288505,
},
["Sabre-de-nuit sable"] = {
288506,
},
["Doomsoul Area Trigger"] = {
288508,
},
["Butin poussé"] = {
288513,
291208,
297222,
297226,
297263,
},
["Annulation : sorts de l’âme funeste (lancement)"] = {
288514,
},
["Nourriture pour ravasaure"] = {
288515,
288528,
288680,
},
["Explosion de l’âme funeste"] = {
288519,
288547,
288678,
},
["Cœur gobelin en fusion"] = {
288520,
},
["Tornade cinglante"] = {
288526,
288534,
},
["Fondu"] = {
288527,
},
["Radiance Aura"] = {
288541,
288543,
},
["Death FX"] = {
288542,
288556,
},
["Dominé par le Vide"] = {
288550,
},
["Vie féerique"] = {
288555,
},
["Folie : Embrouillé"] = {
288559,
},
["Affecté par la folie"] = {
288566,
},
["Mettre fin au rituel"] = {
288567,
323946,
323947,
324050,
},
["Annulation : sorts de l’âme funeste en l’air"] = {
288568,
},
["Intuition primitive"] = {
288570,
288571,
288573,
},
["Ping \"Where Hope Dies\" Actors"] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Summon Storm Feather Gyrphon - Exit"] = {
288578,
},
["Recherche de tribut"] = {
288580,
288593,
},
["Bourrasque de Cyclarus"] = {
288582,
},
["Bondisseuse des marais bleue"] = {
288587,
},
["Bondisseuse des marais jaune"] = {
288589,
},
["Détective Ray"] = {
288592,
},
["Cœurs"] = {
288594,
288607,
},
["Goutte d’eau d’Hydrath"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Tréant semperardent"] = {
288597,
},
["Méduse du Vide"] = {
288598,
},
["Ralentissement supérieur"] = {
288599,
},
["Zur’aj le Fourbu"] = {
288600,
},
["Carte de reconnaissance de la 7e Légion"] = {
288601,
288605,
},
["Carte de reconnaissance de la Brigade de l’Honneur"] = {
288602,
288608,
},
["Exhumation de magie"] = {
288606,
},
["Aspect de Jani"] = {
288610,
288632,
},
["Jani Laugh"] = {
288611,
},
["Jani accept tribute"] = {
288612,
},
["Carrying Munitions  Ready to Toss"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Vengeance Aura"] = {
288624,
288638,
},
["Lancer de tribut"] = {
288625,
},
["Transport de tribut"] = {
288626,
},
["Voler tout ce qui brille"] = {
288630,
1259737,
},
["Gloire de l’aube"] = {
288634,
288636,
392958,
392959,
},
["Partie 2"] = {
288643,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["Recommencer : âme funeste (téléportation)"] = {
288648,
},
["Assemblage du Vide"] = {
288649,
},
["Purge des Loas"] = {
288650,
},
["Arrêter le maniement d’un lance-harpon"] = {
288655,
},
["Tribune de Jaina"] = {
288662,
290269,
},
["Lance fracassante"] = {
288665,
288666,
288671,
288799,
298270,
323056,
337120,
337124,
337126,
339724,
},
["Vaporisateur de brume"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["Bulles nettoyeuses"] = {
288677,
},
["Épluchage de pomme de terre"] = {
288679,
},
["Griffon pour le marché des Alizés"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["Meute du Vide"] = {
288689,
},
["Invocation d’un ravasaure né du Vide"] = {
288690,
},
["\"Spell Components\" Complete"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["Feindre la mort de Mekkanivelle"] = {
288708,
},
["Hippocampe marin"] = {
288711,
},
["Noble-bois peau-roche"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Aile de l’effroi assoiffée de sang"] = {
288714,
},
["Image prismatique"] = {
288715,
288734,
288747,
289589,
},
["Chute de feu"] = {
288716,
288717,
288718,
},
["Chasseuse gorgée de sang"] = {
288720,
},
["Écailles-de-tonnerre insulaire"] = {
288721,
},
["Jument ressuscitée"] = {
288722,
},
["Army Moving (DNT)"] = {
288730,
},
["Disparition à la mort"] = {
288732,
},
["Intangibilité"] = {
288733,
},
["Krolusk rubécaille"] = {
288735,
},
["Krolusk azurécaille"] = {
288736,
},
["Invocation d’un feu follet en colère"] = {
288737,
288738,
},
["Rocher ricochant"] = {
288739,
288741,
},
["Sabre-de-lune de prêtresse"] = {
288740,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["Protection de la nature"] = {
288744,
290056,
454027,
454029,
1247255,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Pouvoir de séduction"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["Transformation chaotique"] = {
288754,
388112,
},
["Planche de surf en bois noueux"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["Bouclier occultant"] = {
288761,
},
["Technologie de camouflage gnome"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["Anim Replacement"] = {
288773,
441716,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["Glaive kaldorei"] = {
288778,
288779,
288782,
},
["Âme consentante"] = {
288783,
350137,
},
["Transport de sac"] = {
288787,
1247153,
},
["Zone de radiation de gigavolts"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["Libération de Corsandre"] = {
288797,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Sorts de chimère"] = {
288821,
},
["Annuler les sorts de chimère"] = {
288823,
},
["Canon de bombardier réglementaire"] = {
288824,
288825,
292542,
},
["Ruée rugissante améliorée"] = {
288826,
},
["Mucus électrifié"] = {
288827,
288877,
},
["Appel de raptor"] = {
288828,
},
["Systèmes de survie"] = {
288831,
},
["Canon désintégrant Mod. II"] = {
288832,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Mordre le tas de viande"] = {
288835,
},
["Regard de prédateur"] = {
288836,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Lancer de marchandises"] = {
288840,
288842,
290355,
356706,
},
["Étreinte démoniaque"] = {
288843,
},
["Âme ressuscitée"] = {
288844,
},
["Lame runique sanglante"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["Ruse de nécromancie"] = {
288848,
1278154,
},
["Maître des sutures"] = {
288849,
1281529,
},
["Juke-box de Meera"] = {
288851,
288865,
},
["Résurrection d’abomination"] = {
288853,
1237676,
1242608,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["Boîte à musique de Meera"] = {
288862,
290701,
},
["Bébé peau-roche"] = {
288867,
},
["Hurleuse aile-de-cuir"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["Goule pourrissante"] = {
288870,
},
["Bois de Sombrebois récolté"] = {
288871,
288881,
},
["Faveur des Val’kyrs"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["Bébé dos-épineux"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["Heure de la moisson"] = {
288878,
288880,
288882,
},
["Jeune ombreplume"] = {
288889,
},
["Guette-brune albinos"] = {
288890,
},
["Frappe écliptique"] = {
288891,
},
["Salve de traits du Vide"] = {
288892,
288909,
},
["Bourdonneur piquefeu"] = {
288895,
},
["Primate mort-vivant"] = {
288900,
},
["Seigneur Jappington"] = {
288901,
},
["Primate nécrotique"] = {
288902,
},
["Primate funeste"] = {
288905,
},
["Fouette-Langue"] = {
288910,
},
["Griffouille"] = {
288914,
},
["Horrifiant"] = {
288915,
},
["Jeune dragonnet écailles-de-tonnerre"] = {
288916,
},
["Octopode cramoisi"] = {
288919,
},
["Toucher du bois"] = {
288923,
},
["Détonation nécrotique"] = {
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
470602,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["Décomposition éruptive"] = {
288930,
},
["Toc, toc… toc"] = {
288931,
},
["Santé mentale - réduction de la santé mentale en zone négative"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["Radiation de gigavolts"] = {
288939,
288940,
288982,
},
["Allumer un feu de camp"] = {
288945,
},
["Récupération de santé mentale"] = {
288946,
289298,
294167,
316459,
1226774,
},
["Accord perfide"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["Tome des sombres murmures imprégné de sang"] = {
288956,
},
["Drain arcanique"] = {
288957,
1246233,
1295980,
},
["Murmures en crescendo"] = {
288958,
},
["Résilience mentale"] = {
288961,
},
["Émergence de mort-vivant"] = {
288965,
},
["Défrichement"] = {
288967,
288972,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["Plénitude du chaos"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["Sur le qui-vive"] = {
288979,
288985,
288988,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["Invocation d’une vile hurleuse"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Toucher des Val’kyr"] = {
288998,
289051,
},
["Bois lourd"] = {
289000,
},
["Bois plus lourd"] = {
289001,
},
["Bois très lourd"] = {
289003,
},
["Exit Doomsoul (End - No Teleport)"] = {
289005,
},
["Scream Sound FX"] = {
289006,
},
["Malédiction de cupidité"] = {
289009,
289011,
289016,
},
["Recouvert de peste"] = {
289012,
290224,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["Vile hurleuse"] = {
289017,
289018,
},
["Énorme"] = {
289023,
456648,
459050,
459054,
459059,
472185,
1232624,
},
["Forme de projectile"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["Première offrande de Jani"] = {
289039,
},
["Bois extrêmement lourd"] = {
289040,
},
["Vindicte de la cupidité"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["Jani choisi"] = {
289059,
},
["Invocation d’un singe"] = {
289060,
},
["Souffle d’Akunda"] = {
289064,
289860,
},
["Peur simiesque"] = {
289065,
},
["Safe Path [DNT]"] = {
289066,
},
["Appel du chevaucheur de chauve-souris"] = {
289074,
289075,
},
["Invocation d’une baliste"] = {
289076,
1255435,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["M.E.G.A."] = {
289083,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["Saccage-vent de Dazar’alor"] = {
289101,
},
["Abandonner la bête de combat"] = {
289102,
},
["Jonc orné d’un œil du kraken"] = {
289105,
},
["Main de la mort"] = {
289131,
289137,
289140,
},
["Cor de guerre des Chanteguerres"] = {
289133,
},
["Cor de guerre des Réprouvés"] = {
289134,
},
["Exit Doomsoul (Abandon - No Teleport)"] = {
289135,
},
["Canalisation de portail de Dalaran"] = {
289141,
},
["Loa Wrath Controller (Heroic)"] = {
289152,
},
["Éruption d’or"] = {
289155,
411161,
},
["Xal’atath réveillée"] = {
289161,
},
["Implacabilité éternelle"] = {
289162,
},
["Faveur de la guerrière de la Nuit"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["Soumission de feu follet"] = {
289167,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["Jonc orné d’un œil du kraken imprégné"] = {
289174,
},
["Jonc orné d’un œil du kraken blasonné"] = {
289175,
},
["Jonc orné d’un œil du kraken déferlant"] = {
289179,
},
["Jonc orné d’un œil du kraken fougueux"] = {
289180,
},
["Jonc orné d’un œil du kraken éternel"] = {
289181,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["Capuche de rechange de forestier-sombre"] = {
289184,
291147,
291148,
},
["Mythic Soul Controller"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["Rune de Vantus : Grong le Revenant"] = {
289193,
289194,
},
["Breuvage enivrant"] = {
289197,
},
["Retour à Bashal’Aran"] = {
289198,
289201,
},
["Barrage de glace"] = {
289199,
289208,
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["Férocité non-vivante"] = {
289200,
289213,
},
["Glaive sombre"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["Libérer l’abomination"] = {
289203,
},
["Gaz de Varech’thar"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["Jaina Iceberg Transition"] = {
289244,
},
["Diriger le navire pendant le bombardement"] = {
289246,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Images prismatiques"] = {
289254,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["Invocation d’ancien"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["Gardienne des âmes : Brynja"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
289282,
},
["RPPM Debug 2"] = {
289285,
289286,
},
["RPPM Debug 3"] = {
289287,
289288,
},
["RPPM Debug 4"] = {
289289,
289290,
},
["Lancer bestial"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["Fixation de robot étourdisseur"] = {
289297,
},
["Avatar de la vengeance latente"] = {
289299,
},
["Vengeance latente"] = {
289304,
289306,
311979,
},
["Bestial Throw Target"] = {
289307,
},
["Glyphe des marées"] = {
289311,
289312,
289313,
},
["Accès de sauvagerie"] = {
289314,
289315,
},
["Stratégie de désengagement"] = {
289322,
289323,
289324,
},
["Transformation en élémentaire des marées"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Crabe teigneux"] = {
289330,
},
["Vol de Spumelevier"] = {
289333,
289460,
},
["Résidu de mana"] = {
289336,
289338,
},
["Ancre à main"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
},
["Appel d’Akunda"] = {
289350,
},
["Glyphe du Sillage des tempêtes"] = {
289351,
289356,
},
["Transformation d’élémentaire d’eau chantorage"] = {
289358,
},
["Chouette mornenuit"] = {
289359,
},
["Appel de Kimbul"] = {
289360,
},
["Despawn Shredder"] = {
289361,
},
["Invocation pandémique"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Vengeance de Teldrassil"] = {
289371,
289374,
289375,
},
["Traquenard lacérant"] = {
289372,
289373,
450196,
450200,
450205,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["Accumulation de blizzard"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["Bontroll de neige"] = {
289382,
289413,
},
["Griffure d’âme"] = {
289385,
},
["Sang givrant"] = {
289387,
440470,
441298,
441433,
},
["Mur de souffrance"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Explosion chaotique"] = {
289393,
290358,
426171,
1214959,
},
["Mort de Rastakhan"] = {
289394,
314558,
},
["Coffre au trésor caché"] = {
289395,
289396,
289398,
289402,
},
["Terminer la quête validée"] = {
289404,
},
["Neige ramassée"] = {
289405,
289408,
289411,
},
["Étoile dorée"] = {
289409,
},
["Impact bestial"] = {
289412,
},
["Appel de Gonk"] = {
289417,
},
["Maléfice de masse"] = {
289419,
},
["Appel de Pa’ku"] = {
289420,
},
["Fureur de Pa’ku"] = {
289421,
},
["Fardeau de la mort"] = {
289423,
},
["Immunité au piétinement"] = {
289426,
},
["Enchaînement infectieux"] = {
289430,
},
["Chevaucher avec classe"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["Réceptacle drust"] = {
289435,
289441,
289442,
289443,
},
["Interact  (Summon Stolen Krolusk WAT)"] = {
289436,
},
["Remplissage de réceptacle"] = {
289438,
289450,
289451,
289452,
289453,
},
["Un véritable raz-de-marée"] = {
289444,
290394,
},
["Réceptacle drust rempli"] = {
289446,
},
["Bouillonnement"] = {
289449,
},
["Interact  (Summon Armored Ram WAT)"] = {
289454,
},
["Snow Mound Parent"] = {
289456,
},
["Interact  (Summon Sturdy Warhorse WAT)"] = {
289457,
},
["Vision bichromatique"] = {
289458,
},
["Éventail de glaives"] = {
289459,
},
["Test Throw"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Snow Mound Child"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Lurker Be'loa appearance"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["Écho d’Élune"] = {
289474,
},
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
},
["Souffle enveloppant"] = {
289480,
325209,
358560,
},
["Vérification de familier"] = {
289481,
},
["Vengeance de masse"] = {
289483,
289485,
289486,
289492,
314745,
},
["Bloc glacial"] = {
289488,
289853,
289855,
},
["Éruption brûlante"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["Totem hurlesable"] = {
289503,
289505,
},
["Totem hurlesable (apparition)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["Bond pulvérisant"] = {
289509,
289510,
447139,
447141,
447145,
},
["Bombe de magma"] = {
289516,
289517,
289518,
358482,
358484,
358486,
358488,
369538,
370780,
370803,
370806,
370807,
372926,
373438,
376259,
388601,
389104,
},
["Lustre incandescent"] = {
289522,
289523,
289590,
},
["Brillance incandescente"] = {
289524,
},
["Froidure éternelle"] = {
289525,
289526,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["Boîte à musique de Portvaillant"] = {
289531,
289532,
},
["Buffet de petit-déjeuner de la Défense d’or"] = {
289533,
289534,
290762,
},
["Bol de poisson-globe luminescent"] = {
289536,
291106,
291121,
291122,
},
["Dragon surprise"] = {
289542,
},
["Passe"] = {
289552,
},
["Vaguerage glaciaire"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["Intro de vignette"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["Fin de vignette"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["Dé-rapetisser"] = {
289571,
},
["À la charge !"] = {
289572,
323965,
},
["Transfert de l’essence"] = {
289573,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Set Scale to Master's Scale"] = {
289580,
},
["Pour le roi !"] = {
289596,
290352,
418180,
418184,
},
["Volée"] = {
289599,
289601,
289602,
289745,
289821,
295496,
295499,
295500,
308299,
360646,
360647,
360648,
384791,
388909,
400456,
438317,
438322,
448891,
1246087,
1253605,
1253607,
},
["Profondeurs bouillonnantes"] = {
289600,
289617,
289618,
289619,
289621,
},
["Robot gorille reconstruit"] = {
289604,
},
["Araignée mécanique reconstruite"] = {
289605,
},
["Jeune albatros"] = {
289606,
},
["Issue de secours"] = {
289616,
309963,
321335,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Chauve-souriceau cramoisi"] = {
289622,
},
["Le plus gros des ferrages"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["Corbeau cobalt"] = {
289629,
},
["Stun Bot Victory Immunity"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["Anguille abyssale violette"] = {
289633,
},
["Coup d’épée"] = {
289636,
},
["Bruce"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Électro-bouclier"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["Frappe coassante"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["Power"] = {
289667,
289668,
289669,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
343868,
344613,
344687,
344831,
344871,
344902,
345279,
345280,
346061,
346418,
346514,
347675,
347725,
347979,
},
["Piqué de pterreurdactyle"] = {
289674,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["Frappes d’électrochoc"] = {
289696,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["Amplification d’électrochoc"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
303150,
},
["Frappe d’électrochoc"] = {
289705,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["Parachute gobelin"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["Appel de Krag’wa"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["Inspiration de Labordée"] = {
289736,
289770,
289775,
},
["Générateur de champ défensif"] = {
289737,
},
["Crawler Mine: Leaving Area Warning"] = {
289740,
289769,
289787,
},
["Champ défensif"] = {
289742,
357738,
},
["[DNT] Ulfar 01"] = {
289746,
},
["Verrouillé par la lumière"] = {
289747,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Griffe chargée"] = {
289768,
289771,
466296,
466298,
},
["Péon vivant"] = {
289773,
},
["Clair de lune incendiaire"] = {
289774,
},
["Rayonnement doré"] = {
289776,
},
["Nitro-propulseurs"] = {
289777,
},
["Champ de force défensif"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["Fabriquer une araignée mécanique"] = {
289815,
},
["Fabriquer un gorille mécanique"] = {
289816,
},
["Protocole protecteur"] = {
289817,
},
["Course de Grong"] = {
289819,
},
["Frappe décroissante"] = {
289822,
},
["Fureur de la nuit"] = {
289823,
},
["Tirer la lance"] = {
289836,
},
["Malace Pénombre"] = {
289842,
},
["Tir rapide !"] = {
289845,
},
["Marche des esprits"] = {
289849,
},
["Crawler Mine Mission Area"] = {
289851,
},
["Explosion de piège de feu"] = {
289854,
289856,
289857,
},
["À balles de guerre"] = {
289859,
461805,
},
["Éclipse"] = {
289862,
289865,
289868,
289871,
434645,
442395,
442495,
463606,
463607,
464258,
1237690,
1237691,
1239669,
1244606,
1244607,
1244861,
1245079,
1251008,
1251013,
1251015,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["Tempête de frime"] = {
289864,
289867,
},
["Maître lancier"] = {
289869,
},
["Chaîne d’éclairs en or"] = {
289870,
},
["Technique peaufinée"] = {
289872,
},
["Blink to Intermission Spot"] = {
289886,
},
["Bombardier de peste"] = {
289887,
},
["Lanceur de glaive"] = {
289888,
},
["Mort omniprésente"] = {
289890,
289892,
},
["Reverse General Trigger 9"] = {
289891,
291941,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["Portail d’arrivée"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["Portail de départ"] = {
289909,
453730,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Enter Tol Dagor"] = {
289923,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Fermer"] = {
289933,
291164,
324814,
352977,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["Poussière cristalline"] = {
289940,
472146,
1292553,
1298109,
},
["Player Test"] = {
289942,
},
["Ballista Barrel Safety Check"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["Rayon d’élémentaire des marées"] = {
289966,
},
["Téléportation à la terrasse"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["Tourbillon chargé"] = {
289980,
289981,
289983,
289988,
289989,
},
["Breuvage des dix terres"] = {
289982,
},
["Désenchantement"] = {
289991,
291239,
370357,
1242447,
1242448,
1242449,
1242540,
1242541,
1254594,
1254598,
1254599,
1258267,
1258268,
},
["Téléportation dans le monde des esprits"] = {
289992,
},
["Santé mentale - perte toutes les secondes"] = {
289995,
},
["Bulbe volatil"] = {
289997,
289999,
290004,
290012,
290013,
},
["Règles du combat"] = {
290008,
290009,
290010,
},
["Combustion de bulbe volatil"] = {
290016,
290017,
},
["Mal à l’aise"] = {
290019,
},
["Décret de la reine : Renvoi"] = {
290026,
290027,
},
["Enchantement primordial"] = {
290028,
},
["Poudre de la tombée du jour"] = {
290031,
},
["Hymne de zèle"] = {
290032,
},
["Beuglement galvanisant"] = {
290033,
},
["Annulation de vol de Spumelevier"] = {
290034,
},
["As des as de Gnomeregan"] = {
290039,
},
["Arcanes omni"] = {
290040,
},
["Balayage de lance"] = {
290045,
393426,
},
["Zandalar pour toujours !"] = {
290047,
},
["Invocation d’image prismatique"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["Estomac plein"] = {
290068,
302936,
},
["Transformation effrayante"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["Iceberg percuté"] = {
290075,
},
["Close Door"] = {
290076,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["Bris de givre"] = {
290087,
290166,
},
["Entrave de lumière"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
308165,
},
["Réciter le sort"] = {
290094,
},
["Livres volants"] = {
290095,
1259827,
1259833,
1303812,
},
["Laser défensif"] = {
290104,
},
["Noyau purifié"] = {
290113,
361489,
},
["Eject Passenger 4"] = {
290116,
},
["Eject Passenger 5"] = {
290117,
},
["Siphon d’encre"] = {
290118,
},
["Extraction de joyau"] = {
290119,
},
["Focalisation de Lumière"] = {
290120,
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
},
["Sup3r-construction"] = {
290121,
},
["Summon Mount (DNT)"] = {
290122,
},
["Plan : Marteau de forge khaz’gorien"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
},
["Rêveur sylvestre"] = {
290132,
},
["Familier vulpin"] = {
290133,
},
["Gorus, cochon porte-bonheur"] = {
290134,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Feu d’artifice Puissance de la Horde"] = {
290151,
},
["Feu d’artifice Fierté du lion"] = {
290152,
300368,
307956,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Transmorphoseur éthérien"] = {
290154,
290215,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["Zone de tir"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Mindwarper Control Visual"] = {
290184,
},
["Marche de Boulette"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["Acclamations périodiques"] = {
290198,
290199,
},
["Annulation de Racines enveloppantes"] = {
290200,
},
["Pleine floraison"] = {
290213,
421419,
426775,
426855,
429673,
},
["Bénédiction des flèches"] = {
290216,
},
["Bénédiction des flèches supérieure"] = {
290217,
},
["Puissante bénédiction des flèches"] = {
290220,
},
["Escape from Tol Dagor"] = {
290221,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["Grenade de peste décontaminée"] = {
290225,
},
["Et que ça tourne !"] = {
290226,
290251,
290262,
290265,
},
["Front de guerre : la bataille de Sombrivage"] = {
290228,
290253,
},
["Frappe de monnaie"] = {
290234,
290235,
},
["Marquer le maître comme non invoqué"] = {
290238,
},
["Expertise du Grand Bricoleur"] = {
290240,
},
["Voie dorée"] = {
290243,
290244,
339114,
339119,
377128,
377129,
},
["Lumière de la Mer"] = {
290249,
},
["Don ancestral"] = {
290254,
290641,
},
["Jockey mécanique"] = {
290255,
290256,
},
["Propulseurs endommagés"] = {
290259,
},
["Munitions intactes"] = {
290260,
},
["Tenir le heaume"] = {
290261,
359486,
},
["Don des Loas"] = {
290263,
290264,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["Transformation du totem d’air"] = {
290274,
291066,
},
["Énergie maximale"] = {
290275,
},
["Souvenir de Bien-né"] = {
290279,
},
["Souvenir de Bien-née"] = {
290280,
290283,
},
["Fureur de la guerrière de la Nuit"] = {
290285,
319712,
338295,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["Mervaile 2.0"] = {
290328,
},
["Retirer une gemme"] = {
290333,
},
["Couronne d’opulence"] = {
290334,
},
["Goût de la victoire"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Scène de la caméra du procès"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["Bris ombreux"] = {
290360,
},
["Bris voilé"] = {
290361,
},
["Souvenirs du commandant résolu"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["Ambre du couchant"] = {
290364,
290397,
},
["Saphir d’illumination"] = {
290365,
},
["Vents algides du commandant"] = {
290366,
},
["Émeraude de vigueur"] = {
290367,
},
["Love Heart [DNT]"] = {
290368,
},
["Diamant de subsistance"] = {
290370,
},
["Topaze étoilée"] = {
290371,
},
["Tourmaline crépitante"] = {
290372,
},
["Bouillie anti-magie"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["Bénédiction de floraison"] = {
290376,
},
["Rage téméraire"] = {
290377,
365187,
369806,
369807,
370094,
},
["Rocher de vie"] = {
290378,
},
["Terminer"] = {
290379,
290382,
290384,
290386,
290388,
290390,
1285472,
},
["Effet de ralentissement"] = {
290409,
},
["Téléportation vers le transport"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Aura de gardien de Zekhan"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["Téléportation vers la mesa de Mireloin"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["Robot de bataille champion"] = {
290460,
},
["Mécano-poing"] = {
290462,
},
["Foulée énergisée"] = {
290463,
401477,
},
["Brouilleur de robots de bataille"] = {
290465,
},
["Armure ancestrale des Shu’halo."] = {
290470,
},
["Boudin de Boralus"] = {
290471,
290472,
290473,
},
["Modificateur de blocage"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["Service à thé ensorcelant"] = {
290483,
290790,
291140,
291141,
},
["Main du protecteur"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Invocations de sanctuaire antique"] = {
290503,
},
["Spectral"] = {
290506,
344739,
346603,
},
["Téléportation au vol du bombardier"] = {
290509,
},
["Destruction de barrière"] = {
290510,
},
["Targeting Aura"] = {
290511,
},
["Défié récemment"] = {
290512,
},
["Particule de puissance ancienne"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Coup de foudre 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["Diminué"] = {
290556,
351605,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Pièces manquantes"] = {
290576,
},
["Couteau de Bwonsamdi"] = {
290578,
},
["Saisie du plus proche"] = {
290585,
290589,
1217657,
},
["Pétoire instable"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["Arme 4"] = {
290588,
290611,
290612,
290638,
},
["Kneel + Use"] = {
290590,
},
["Re-dynamiseur de robots"] = {
290594,
290600,
291809,
298667,
},
["Transmorphed"] = {
290597,
290598,
290883,
290884,
290906,
290907,
290909,
290910,
290916,
290917,
290919,
290920,
290922,
290923,
290925,
290926,
290928,
290929,
290931,
290932,
290934,
290935,
290937,
290938,
290940,
290941,
290943,
290944,
290946,
290947,
290949,
290950,
290952,
290953,
290956,
290957,
290959,
290960,
290962,
290963,
290965,
290966,
290968,
290969,
290974,
290975,
290977,
290978,
290980,
290981,
290983,
290984,
290986,
290987,
290989,
290990,
290992,
290993,
290995,
290996,
290998,
290999,
291001,
291002,
291004,
291005,
291007,
291008,
291010,
291011,
291013,
291014,
291016,
291017,
291019,
291020,
291022,
291023,
291025,
291026,
291028,
291029,
291031,
291032,
291034,
291035,
291037,
291038,
291040,
291041,
291043,
291044,
291046,
291047,
291049,
291050,
291052,
291053,
291055,
291056,
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Navrecorne de croisé"] = {
290608,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["Cœurs flottants"] = {
290620,
333622,
382291,
},
["Clean Up"] = {
290622,
290708,
344667,
},
["Prison de pierre"] = {
290623,
353983,
373777,
1304171,
},
["Paralysie nécrotique"] = {
290624,
308511,
},
["Décomposition progressive"] = {
290625,
332125,
},
["Hurlement débilitant"] = {
290626,
472732,
472733,
472736,
472739,
472791,
474170,
1219491,
},
["Lanceur de feux d’artifice azéritique"] = {
290627,
291134,
},
["Storm"] = {
290629,
},
["Earth"] = {
290630,
},
["Fire"] = {
290631,
},
["Choose Weapon (DNT)"] = {
290632,
},
["Recevoir l’épée"] = {
290633,
292237,
},
["Bannière de guerre de ralliement"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["Visuel de pluie guérisseuse"] = {
290646,
},
["Trigger Player Mirroring"] = {
290647,
},
["Connaissances obscures"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["Pièces détachées"] = {
290661,
405592,
408136,
},
["Portail vers Zuldazar"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["Impact d’étincelle"] = {
290668,
},
["Orgrimmar : Portail de la Horde vers Zuldazar"] = {
290670,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["Destruction de navire"] = {
290682,
},
["Activation du mécanisme de détresse"] = {
290683,
},
["Victoire à Cuisson : impossible"] = {
290687,
},
["Lueur dorée"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["Mouche marine dorée"] = {
290697,
290703,
290707,
},
["Téléportation à Uldir"] = {
290698,
290842,
},
["Accepter Démasquer le faux boss"] = {
290702,
},
["Despawn Mechs"] = {
290706,
},
["Invocation du méca"] = {
290709,
},
["« Améliorateur mental » gobelin"] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["Unité aérienne R-21/X"] = {
290718,
},
["Anneau de fiançailles en azérite"] = {
290719,
},
["Hurlement foudroyant"] = {
290720,
},
["Mouche marine de germination"] = {
290727,
290748,
290750,
},
["Mouche marine rayonnante"] = {
290728,
290746,
290751,
},
["Recevoir le bâton"] = {
290729,
292698,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["Esprit entravé"] = {
290743,
298069,
298267,
300054,
},
["Lueur d’azérite"] = {
290745,
},
["Lueur herbeuse"] = {
290747,
},
["Mouche marine boursouflée"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["Attaque orque"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["Téléporteur de sortie"] = {
290763,
292712,
362201,
364414,
},
["Invocation du méca 2"] = {
290765,
},
["Invocation du méca 3"] = {
290766,
},
["Despawn Mechs 2"] = {
290767,
},
["[DNT] Vignette Intro"] = {
290769,
},
["Mode de combat"] = {
290772,
},
["Mode déplacement"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["Réinitialiser le combat contre l’Orc"] = {
290782,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Narguer"] = {
290797,
1304558,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["Délire cacophonique"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["Entrer dans la chambre forte"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Fenêtre de construction : tourelle incendiaire 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["État du monde"] = {
290830,
300757,
300935,
},
["Near Boat"] = {
290836,
},
["On Accept Conversation"] = {
290837,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["Donner des devises (100) - tourelle incendiaire 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["Création de minerai chauffé"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["Schéma : Sup3r clé"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["Fabrication de l’enclume"] = {
290870,
},
["Façonnage du métal"] = {
290874,
291238,
291248,
291251,
1258334,
},
["Troll Canoe"] = {
290876,
},
["Appliquer 1 pièce < 10"] = {
290877,
},
["Évasion glaciale"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["Puissance limitée"] = {
290888,
},
["Tenue du procès"] = {
290891,
},
["Appliquer 10 pièces (apparition)"] = {
290893,
},
["Appliquer 10 pièces (ravitaillement)"] = {
290894,
},
["Attacher le dino"] = {
290897,
},
["Puissance des océans"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Glow OLD DELETE"] = {
290899,
},
["Garde à vous !"] = {
290901,
290904,
},
["DEBUG - Look Right"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["Réinitialiser le combat contre Jenkins"] = {
290914,
},
["Sélection spirituelle"] = {
290973,
},
["Invocation de collision de mur"] = {
291059,
291219,
},
["Corrosion mortelle"] = {
291060,
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["Contournement manuel"] = {
291065,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
},
["Spirit Event - Swoop"] = {
291071,
},
["Spirit Event - Plainstrider"] = {
291072,
},
["Spirit Event - Gazelle"] = {
291073,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["Pierre d’alchimiste sanguicellaire"] = {
291084,
},
["Pierre d’alchimiste imprégnée"] = {
291085,
},
["Pierre d’alchimiste ornée"] = {
291086,
},
["[DNT] Solving"] = {
291088,
},
["Bésicles synthétiques imprégnées"] = {
291089,
},
["Bésicles synthétiques ornées"] = {
291090,
},
["Lunettes à engrenages imprégnées"] = {
291091,
},
["Lunettes à engrenages ornées"] = {
291092,
},
["Verres bifocaux bioniques imprégnés"] = {
291093,
},
["Verres bifocaux bioniques ornés"] = {
291094,
},
["Binocles orthogonaux imprégnés"] = {
291095,
},
["Binocles orthogonaux ornés"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["Maîtriser le diablosaure"] = {
291124,
},
["Jouer la cinématique"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["Électrocuter"] = {
291132,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["Play Music"] = {
291152,
291157,
291158,
291159,
291160,
291161,
},
["Armée"] = {
291154,
441767,
453441,
},
["Mise à jour des caractéristiques v2"] = {
291155,
},
["Armement"] = {
291162,
291555,
441766,
472815,
1294841,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["Robot-visseur à répétition énergisé"] = {
291178,
},
["Clé équipée"] = {
291179,
303142,
473144,
},
["Contournement mécanique"] = {
291180,
},
["Prêt à percer"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Turn In Circle - UNUSED"] = {
291186,
},
["Scrapper Zap Visual"] = {
291187,
},
["Zap de ferrailleur"] = {
291188,
291190,
292481,
},
["Invocation de tourne-boulon rouillé"] = {
291189,
},
["Spare Parts (Visual)"] = {
291191,
},
["Examiner le robot"] = {
291192,
},
["Serrage"] = {
291194,
},
["Créer 3 pièces détachées"] = {
291195,
},
["Chargé d’électricité"] = {
291196,
401223,
},
["Fenêtre de construction : station de recharge 1"] = {
291197,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["M. Lapince"] = {
291203,
},
["Loup mécanique tué"] = {
291204,
291205,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Activations de console du portail"] = {
291209,
},
["Zappeur de café"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Donner des pièces détachées (250) - station de recharge 1"] = {
291213,
},
["Carabec"] = {
291214,
},
["Crapette"] = {
291215,
},
["Donner une cellule énergétique (1) - station de recharge 1"] = {
291216,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["Infusion à l’azérite"] = {
291221,
},
["Dracco"] = {
291223,
},
["Arc-en-ciel"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["Le Refuge"] = {
291226,
},
["Bombardement arcanique brutal"] = {
291228,
291229,
},
["Annulation du monde des esprits"] = {
291232,
},
["Chargement de cellule énergétique"] = {
291234,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["Fin de la quête « Droit au cœur », ancienne chambre"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Déguisement de Grizzek"] = {
291244,
},
["Invocation de Trogg"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Recyclé"] = {
291254,
},
["Invocation de boss trogg"] = {
291255,
},
["Électrifié"] = {
291258,
300952,
303864,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["Métal chauffé - Dissolution"] = {
291265,
},
["Spawn Heated Metal"] = {
291266,
},
["Suivre le chef"] = {
291269,
},
["Khaz'gorian Anvil - Dissolve In"] = {
291270,
},
["Effets de gelée squelette"] = {
291271,
},
["Activation de la console"] = {
291272,
444901,
473775,
1231394,
},
["Invocation du gyrocoptère de l’expédition"] = {
291274,
},
["Légumes infestés"] = {
291275,
},
["Citrouille mogu infestée"] = {
291277,
},
["Chasseur Akana"] = {
291281,
294052,
},
["Enclume créée"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["Oily Visual"] = {
291290,
429330,
},
["Rayon de sceau"] = {
291291,
},
["Invocation de métal brûlant"] = {
291292,
},
["Code Breaker"] = {
291294,
},
["Esprit protégé"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["Salinite rougeoyante"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["Salinite ambre"] = {
291304,
},
["Salinite jade"] = {
291305,
},
["Salinite azur"] = {
291309,
},
["Salinite pourpre"] = {
291310,
},
["Donner l’enclume"] = {
291312,
},
["Libérer Ormhun"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["Pièces de robot"] = {
291315,
291333,
291379,
291393,
291997,
},
["Folie : Grommellements incontrôlés"] = {
291317,
},
["Quitter la vision"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["Folie : Paranoïa"] = {
291337,
},
["Cosmetic - Falconer Aura"] = {
291340,
},
["Folie : Buveur de sang"] = {
291341,
},
["Invocation d’une bougie"] = {
291342,
},
["Cosmetic - Altar Aura"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Cristal placé"] = {
291350,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["Supprimer le camouflage"] = {
291359,
},
["Minage de salinite"] = {
291360,
},
["Poly-transmogrifié"] = {
291362,
},
["Calice sanctifié de marcheur des esprits"] = {
291371,
},
["Lumière clarifiante"] = {
291374,
},
["Fenêtre de construction : foreuse 1"] = {
291375,
},
["Donner des pièces détachées (25) - foreuse 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
295950,
},
["Vomissement sombre"] = {
291382,
},
["[DNT] Boss Emote"] = {
291383,
},
["Donner une cellule énergétique (1) - foreuse 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["Invocation de Darius"] = {
291389,
291390,
292331,
},
["Déversement sombre"] = {
291394,
291400,
},
["Déroulement du câble alpha"] = {
291395,
294916,
},
["Câble alimenté - rayon"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["Déroulement du câble alimenté terminé"] = {
291398,
},
["Déflagration indicible"] = {
291406,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["Aura de déflagration indicible"] = {
291408,
},
["Choix sombre/indicible"] = {
291409,
},
["Sapinette mécanique"] = {
291410,
},
["Mouchettes mécaniques"] = {
291414,
},
["Aigrette mécanique"] = {
291415,
291418,
},
["Échappement sombre"] = {
291416,
},
["Lai du vieux marin"] = {
291417,
},
["À livre ouvert - Abandon de sort"] = {
291419,
},
["Torrent ombreux"] = {
291420,
291422,
291423,
291428,
291438,
409612,
409613,
409614,
409615,
409616,
1294023,
},
["Invocation d’un corgi"] = {
291424,
},
["Invocation d’un festin"] = {
291425,
},
["Invocation d’un poulet"] = {
291426,
},
["Invocation d’un frelon"] = {
291427,
},
["Invocation d’une tortue"] = {
291429,
},
["Invocation d’un robot"] = {
291430,
},
["Invocation d’une méduse"] = {
291431,
},
["Invocation d’un crapaud"] = {
291432,
},
["Branchement du câble alpha"] = {
291433,
},
["Vestiges ombreux"] = {
291434,
},
["Nappe de santé mentale"] = {
291435,
293072,
},
["Sélectionner un indice"] = {
291439,
},
["Touche-à-tout"] = {
291442,
333910,
},
["Race alliée : Trolls zandalari"] = {
291443,
},
["Sécurité"] = {
291444,
291445,
},
["Câble alimenté - annulation"] = {
291446,
},
["Câble alimenté - étincelles"] = {
291448,
},
["Forage exploratoire"] = {
291454,
297332,
300938,
},
["Câble alimenté - projectiles"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["Déroulement du câble bêta"] = {
291458,
},
["Branchement du câble bêta"] = {
291461,
},
["Création de selle vicieuse"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["Brûlure arcanique"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["Coup de maître"] = {
291481,
},
["Gas Trap"] = {
291482,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["Mécaraignée rouillée"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger Test"] = {
291495,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["Action supplémentaire : décharge"] = {
291505,
},
["Soutien de l’ancêtre"] = {
291508,
305138,
305140,
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["Perle de sang"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
},
["Griffe-de-Pierre"] = {
291513,
},
["Esprit incontrôlable"] = {
291515,
},
["Masquer la scène du joueur"] = {
291516,
},
["Comète"] = {
291517,
},
["Défense de D.A.M.E."] = {
291518,
},
["Annuler la défense de D.A.M.E."] = {
291519,
},
["Red"] = {
291520,
},
["Blue"] = {
291522,
},
["[DNT] Phase Prereq"] = {
291523,
},
["Piège à ferraille"] = {
291524,
291552,
291554,
378041,
396650,
},
["Purple"] = {
291525,
},
["Green"] = {
291526,
},
["Yellow"] = {
291527,
},
["Cosmetic - Wave Spawn"] = {
291529,
291539,
291612,
},
["Exit"] = {
291531,
},
["Baoh Xi"] = {
291533,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["Cherche-vent azur"] = {
291537,
},
["Raie des vagues des Affranchis"] = {
291538,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["Abandonner le livre"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["Esprit de la source"] = {
291547,
},
["Couvelin kor’thik"] = {
291548,
},
["Aiguillonneur de Luisambre"] = {
291549,
},
["Add Key (DNT)"] = {
291550,
},
["Rejeton de Garalon"] = {
291553,
},
["Brise-tempête"] = {
291558,
},
["Explosion de piège à ferraille"] = {
291559,
396658,
},
["Orgueillin vorace"] = {
291560,
},
["Bonheur"] = {
291561,
},
["Cosmetic - Throw Flowers"] = {
291562,
},
["Invocation de terre asservie"] = {
291563,
},
["Tenue de Troggeur"] = {
291564,
},
["Bondir dans la mêlée"] = {
291569,
},
["Coffre-fort verrouillé"] = {
291572,
},
["Brisé par la tempête"] = {
291576,
},
["Explosion d’or"] = {
291578,
},
["Chaînes makruras"] = {
291581,
},
["Confronting Bwonsamdi"] = {
291583,
},
["Pile d’or"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Inert Voodoo Mask Aura"] = {
291587,
},
["Servos de projection holographique"] = {
291589,
},
["Hati ressuscité"] = {
291590,
292689,
},
["Robot disloqué"] = {
291591,
},
["Lien tonnant"] = {
291592,
292690,
},
["Enchantement de masque vaudou"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["Supprimer le souvenir"] = {
291595,
},
["Noyau d’énergie cybergénique-500S"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["Bloc d’alimentation d’urgence"] = {
291600,
},
["Trousse de réparation d’urgence"] = {
291601,
},
["Cosmetic Look Spell"] = {
291605,
},
["Quitter le monde des esprits"] = {
291607,
},
["Purification des souvenirs"] = {
291610,
471034,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["Carré VIP de Bizmo"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["Cité d’or"] = {
291619,
},
["Réenchantement"] = {
291620,
},
["Armure ancestrale des Shu’halo"] = {
291621,
},
["Nation marine"] = {
291622,
},
["Colonie d’anguilles"] = {
291623,
291811,
291830,
291831,
},
["Modifié pour une vitesse accrue"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["Dur à cuire"] = {
291628,
291843,
},
["Client Scene - Intro - Teleport Player to Book Dungeon"] = {
291641,
},
["Donner des devises (100) - engin de récupération"] = {
291761,
},
["Défense du pylône"] = {
291768,
},
["Fenêtre de construction : engin de récupération inactif"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Réenchantement de masque vaudou"] = {
291781,
},
["Contrôlé par la vision"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["Clé de robot-coffre"] = {
291788,
},
["Gramophone de Mécarouille"] = {
291789,
},
["Fibres de veste noire"] = {
291797,
},
["Espion de la Horde"] = {
291798,
},
["Crachat du salon VIP"] = {
291803,
},
["Seigneur Winifred Browne"] = {
291804,
},
["Maître d’ombre O’Flannerty"] = {
291805,
},
["Grant Lazarby"] = {
291806,
},
["Submit"] = {
291808,
},
["Minuteur d’évènement"] = {
291810,
304938,
},
["Mécanique (peut être réparé)"] = {
291834,
},
["Orbe de plasma"] = {
291835,
291915,
},
["Invocation d’orbe de plasma"] = {
291837,
},
["Égide Nano-arcanique à Neutralisation Ultrasonique Ypérisée"] = {
291838,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Suppression du lieur d’esprit"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["Retrait de menottes"] = {
291851,
},
["Coups sur la porte"] = {
291852,
},
["À court d’énergie"] = {
291853,
},
["Remplacement de la cellule énergétique"] = {
291854,
300431,
},
["Accepter Résoudre le mystère"] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["Traçage"] = {
291859,
291929,
291971,
291978,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["Lancer une mécano-friandise"] = {
291863,
},
["Minage makrura"] = {
291866,
},
["Mécano-friandise"] = {
291869,
},
["Invocation du maître-bricoleur Suprétincelle"] = {
291870,
291871,
298181,
},
["Cube de bric-à-brac"] = {
291872,
},
["Calibrage du propulseur de vol"] = {
291873,
},
["Invocation de Gila Filkistouch"] = {
291876,
291877,
},
["Impulsion explosive"] = {
291878,
},
["Invocation d’archéo-bricologue"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["Entrer dans la chambre forte partie 3"] = {
291886,
},
["Tir vers la gauche"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Destroying"] = {
291891,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["Drain de santé mentale"] = {
291897,
291898,
295957,
306358,
307255,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["Tir vers l’avant"] = {
291905,
},
["Tir vers la droite"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["Minerai d’azérite"] = {
291924,
},
["Fureur destructrice"] = {
291926,
298473,
352263,
352595,
352596,
352844,
352854,
408737,
408757,
},
["Bénédiction de Goldrinn"] = {
291927,
},
["Mégadécharge"] = {
291928,
291939,
292064,
292264,
292267,
},
["À l’abri derrière la ferraille"] = {
291931,
291937,
291940,
},
["Base du nuage de poussière terrestre d’Ouroboros"] = {
291935,
},
["Base du nuage de poussière arcanique d’Ouroboros"] = {
291936,
},
["Traînée"] = {
291938,
1325430,
1325551,
1325605,
},
["Tracer"] = {
291942,
},
["Ouverture de la première porte"] = {
291945,
},
["Expulsion de flammes"] = {
291946,
291949,
1219086,
1219087,
},
["Pomme de terre cuite"] = {
291947,
},
["Essence du désespoir"] = {
291948,
},
["Colère montante"] = {
291950,
},
["Endommager les cubes"] = {
291951,
295497,
296095,
},
["Détruire les cubes"] = {
291952,
296096,
},
["Ferraille explosive"] = {
291953,
419926,
419929,
419930,
419931,
},
["Tenue de Gronderoche"] = {
291956,
},
["Téléportation vers Mécagone (sécurisée)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["Déflagration d’IEM"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["Technologie furtive"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["Bond explosif"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
430687,
},
["Monologue odieux"] = {
291974,
},
["Membrane riche en oxygène"] = {
291977,
},
["Transporteur ultra-sécurisé : Mécagone"] = {
291981,
291987,
},
["Téléportation vers Mécagone (planeur)"] = {
291983,
},
["Planeur de secours ultra-sécurisé"] = {
291985,
},
["Téléportation vers Mécagone (sommet de la montagne)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["Porte une boîte à outils"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["Marqueur de début"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["Chemin correct"] = {
292002,
},
["Fontaine d’eau"] = {
292003,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["Contrat sur le sang : effusion de sang"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Client Scene - Intro - Hide Player"] = {
292016,
},
["Disparition de fantôme"] = {
292019,
},
["Folie : Jambes de plomb"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Louange"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["A apporté sa contribution aux tourelles incendiaires"] = {
292046,
},
["Armure ancestrale de Gilnéas"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["A apporté sa contribution aux stations de recharge"] = {
292049,
},
["A apporté sa contribution aux foreuses"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["Invocation du compagnon de technicien ferrailleur"] = {
292053,
},
["Déplacement à gauche"] = {
292057,
346940,
},
["Déplacement à droite"] = {
292058,
346938,
},
["Équipement de guerrier"] = {
292059,
},
["Piège à graisse"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["Avant-poste"] = {
292067,
},
["Moulin"] = {
292068,
},
["Fondeur"] = {
292069,
},
["Forgeron"] = {
292070,
},
["Lancement"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Cosmetic - Carry Body"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["Contrôleur de camelo-bot"] = {
292078,
},
["Globule de graisse"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmetic - Holy Channel"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["Pierre de foyer de l’avant-poste"] = {
292103,
},
["Canon du chasseur-tueur"] = {
292104,
310444,
},
["Arthur Alizé"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["Téléportation : Tourment"] = {
292112,
},
["Reprendre ses esprits"] = {
292113,
292580,
},
["Coffre scintillant"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["Despawn Animkit"] = {
292118,
},
["Pas à gauche"] = {
292122,
},
["Pas à droite"] = {
292123,
},
["Azérite détectée"] = {
292124,
},
["Profondeurs Obscures"] = {
292127,
},
["Cosmetic - Sacred Flames"] = {
292129,
},
["Biomasse rayonnante"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["Création de clone de Nola"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Épine toxique"] = {
292159,
292162,
292167,
298052,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
},
["Naga Ping"] = {
292184,
},
["Folie : Fuite de l’esprit faible"] = {
292186,
},
["Varech tigré"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["Déguisement de Cachal"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["Maintien en place"] = {
292198,
},
["Invocation d’un écureuil curieux"] = {
292204,
},
["Nuage bioluminescent"] = {
292205,
302135,
},
["Laser d’azérite"] = {
292206,
},
["Laser d’azérite : rang 4"] = {
292207,
},
["Conduite inappropriée"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["Ne réveillez pas Naralex"] = {
292214,
},
["Recrutement de sujet"] = {
292215,
299495,
300117,
},
["Détermination des points de vie (aléatoire 15%-25%)"] = {
292219,
},
["Demande de soins"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Fureur de la tempête"] = {
292225,
388424,
388425,
},
["Tacos à gogo"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Filaments bioélectriques"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["Explosion littorale"] = {
292234,
},
["Client Scene - Outro - Spawn Avatar"] = {
292236,
},
["Boss 1 Stone"] = {
292239,
},
["Entomophobie"] = {
292240,
},
["Avatar Spawn Cosmetic"] = {
292241,
},
["Folie : Œil trompé"] = {
292244,
},
["Impulsion bioélectrique"] = {
292245,
292246,
},
["Arène"] = {
292248,
292293,
297014,
427256,
442633,
1227534,
1227590,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["Annulation de perte de conscience"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["Prêt à être mangé"] = {
292253,
},
["Apparition de sanglant"] = {
292254,
},
["Sombre excès"] = {
292260,
292261,
},
["Lancer de carapace de tortue"] = {
292263,
292287,
},
["Réaction à l’activation de la console"] = {
292265,
},
["Remous électriques"] = {
292270,
292279,
},
["Étape 0 : sélectionner l’eau"] = {
292271,
},
["Étape 0 : sélectionner le feu"] = {
292272,
},
["Étape 0 : sélectionner la terre"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Rescue Ping"] = {
292281,
292289,
},
["Étape 1 : sélectionner l’eau"] = {
292283,
},
["Étape 1 : sélectionner le feu"] = {
292284,
},
["Étape 1 : sélectionner la terre"] = {
292285,
},
["Étape 1 : ne rien sélectionner"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["Protocole : quatre-vingt-dix-neuf"] = {
292290,
},
["No Melee"] = {
292291,
},
["Auto-dégâts 1%"] = {
292292,
},
["Ping Mylune"] = {
292296,
},
["Étape 2 : réinitialiser les sélections"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["Guetteurs des abysses"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["Tueurs des abysses"] = {
292310,
293001,
453916,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["Invocation du chef"] = {
292314,
},
["Chef à proximité"] = {
292315,
},
["Client Scene - Outro - Setup"] = {
292317,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["Contrat sur le sang : garde de sang"] = {
292320,
292321,
},
["Contrat sur le sang : oubli"] = {
292322,
292323,
},
["Mini zappeur de ferrailleur"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["Placer le réceptacle drust"] = {
292338,
},
["Appel de Stanley"] = {
292339,
},
["Pas encore d’avion"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["Supercollisionneur"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["Activation de portail"] = {
292355,
302470,
318094,
318095,
318096,
318097,
318098,
472482,
472486,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["Étreinte d’Akunda"] = {
292359,
292474,
},
["Étreinte de Bwonsamdi"] = {
292360,
292380,
},
["Étreinte de Pa’ku"] = {
292361,
292463,
},
["Étreinte de Gonk"] = {
292362,
},
["Étreinte de Kimbul"] = {
292363,
292473,
},
["Étreinte de Krag’wa"] = {
292364,
292486,
},
["Sceller le Cauchemar"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["Maillet des peaux tempétueuses"] = {
292677,
292686,
293076,
},
["Forcer incantation - Repoussement de défaite"] = {
292370,
292498,
292505,
},
["Truc-o-matic breveté de Pascal-R01"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["Retirer du scénario"] = {
292382,
306688,
315326,
346586,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["Scénario en cours"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["Raie des vagues ankoïenne"] = {
292407,
},
["Hygrophyte de roche"] = {
292408,
},
["Baiser du serpent"] = {
292409,
},
["Fleur du roi"] = {
292410,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["Raie boursouflée azshari"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["Racine de vase"] = {
292423,
},
["Feuille de mer"] = {
292424,
},
["Fleur des marées"] = {
292425,
},
["[DNT] Start Ping"] = {
292428,
},
["Ajouter au scénario"] = {
292429,
1286248,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Scénario d’échec"] = {
292436,
},
["Scénario de clôture"] = {
292438,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Piste-sang"] = {
292441,
292442,
},
["Couvert de graisse"] = {
292443,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["Inspiration vertueuse"] = {
292460,
},
["Fenêtre de construction : quête de la foreuse"] = {
292464,
},
["Sanctuaire de l’arène"] = {
292465,
420518,
},
["Chapeau de sorcier"] = {
292466,
},
["[DNT] Boat Stops"] = {
292471,
},
["Fenêtre de construction : circuit"] = {
292476,
},
["A apporté sa contribution au circuit"] = {
292477,
},
["Donner des pièces détachées (25) - circuit"] = {
292478,
},
["Donner une cellule énergétique (1) - circuit"] = {
292479,
},
["Invocation de molosse-o-tron énergisé"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["Étreinte des Loas"] = {
292492,
292751,
292752,
296451,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["Défense de caisse - Arène"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["Défense de caisse - Sanctuaire de l’arène"] = {
292504,
},
["Fluide nettoyant"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["Invocation du chef-de-fusée"] = {
292511,
292512,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["Lancer les rouages et les ressorts"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["Lancer les batteries"] = {
292524,
},
["Lancer le liquide instable"] = {
292525,
},
["Lancement d’explosifs"] = {
292526,
452423,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Ingrédient C requis"] = {
292531,
},
["Ingrédient B requis"] = {
292532,
},
["Ingrédient A requis"] = {
292533,
},
["Ingrédient D requis"] = {
292534,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Armure ancestrale de Gnomeregan"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["Masque d’Orc"] = {
292543,
},
["Lanterne du festival de l’explorateur"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["Prise de parole d’Arthur"] = {
292559,
292561,
292583,
},
["Étreinte broyeuse"] = {
292563,
292565,
292566,
292570,
292571,
292572,
301141,
},
["Une complainte tragique"] = {
292574,
},
["Un point de vue différent"] = {
292577,
},
["Feu de camp proche"] = {
292579,
},
["Particules énergisées"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["Cuirasse de fer"] = {
292592,
},
["Énergie volée"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Folie : Noyade"] = {
292612,
},
["Donner des ressources (20) - didacticiel de la foreuse"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["Donner des ressources (1) - didacticiel de la foreuse"] = {
292618,
},
["Reform FX"] = {
292619,
},
["Foreuse terminée"] = {
292620,
},
["Race alliée : Kultirassiens"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["Invocation d’Alarian"] = {
292631,
292632,
},
["Ping Alarian"] = {
292634,
},
["Projectiles de foudre"] = {
292637,
292638,
},
["Rematérialiser Hati"] = {
292639,
292660,
},
["Transformation de l’esprit de Hati"] = {
292642,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["Nimbus de la tempête"] = {
292648,
295157,
295812,
},
["Aide pour apprivoiser Hati"] = {
292651,
},
["Pluie de nimbus"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["Matérialisé"] = {
292665,
},
["Folie : À nu"] = {
292667,
},
["Livraison spéciale de Riquette"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292674,
},
["Donner des ressources (75) - didacticiel de la foreuse"] = {
292676,
},
["Delormi Teleport Cosmetic 01"] = {
292679,
},
["Delormi Teleport Cosmetic - Spawn Point"] = {
292680,
},
["Santé mentale perdue"] = {
292681,
420067,
},
["Delormi Teleport Cosmetic 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["Quête ajoutée"] = {
292688,
},
["Champ d’annulation"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["Invocation de microbot bouclier"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["Lame de fureur"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["Barrage d’énergie"] = {
292713,
368076,
368077,
368243,
},
["Enquête druidique"] = {
292715,
292940,
},
["Jaune : base"] = {
292723,
},
["Jaune : v1"] = {
292724,
},
["Jaune : v2"] = {
292725,
},
["Jaune : v3"] = {
292726,
},
["Rouge : base"] = {
292727,
},
["Rouge : v1"] = {
292728,
},
["Rouge : v2"] = {
292729,
},
["Rouge : v3"] = {
292730,
},
["Essence de Choc des Titans"] = {
292731,
},
["Invocation d’une essence de Hati"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["M.O.D.E. D.É.M.E.N.T."] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["Recevoir la masse à deux mains"] = {
292753,
},
["Renvoi de Hati"] = {
292754,
},
["Recevoir la carabine de chasse"] = {
292755,
},
["Donjon de combat de mascottes : Stratholme"] = {
292759,
302082,
},
["Essence d’Œil de l’aigle"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["Raccommodage temporel - Fil synchrone de Delormi"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["Essence du tonnerre d’elekk"] = {
292786,
},
["Essence du canon Hurefeu"] = {
292788,
},
["Essence de la morsure du serpent"] = {
292790,
},
["Essence du sacrifice de Hati"] = {
292792,
},
["Réveil des crabes"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleport to Caverns of Time - Cosmetic"] = {
292797,
},
["Délai du didacticiel de déplacement"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["Cacher les autres personnages-joueurs"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["Le mécacréateur"] = {
292808,
},
["Réinitialisation du chronomètre"] = {
292809,
},
["Migration de crabes"] = {
292811,
},
["Nettoyage de migration"] = {
292812,
},
["Sarah's Test 9.0 Missile"] = {
292813,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["Vol avec Plumes"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["Esprit brouillé"] = {
292826,
1216901,
},
["Imprégnation de ténèbres"] = {
292828,
},
["End"] = {
292829,
293109,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Portal Effect: Fate's End"] = {
292834,
},
["Téléportation : étage A"] = {
292835,
298271,
},
["Téléportation : étage B"] = {
292836,
},
["Téléportation : étage C"] = {
292837,
},
["Téléportation : étage D"] = {
292838,
},
["Téléportation : étage E"] = {
292839,
},
["Téléportation : étage F"] = {
292840,
},
["Téléportation : étage du boss A"] = {
292842,
},
["Téléportation : étage du boss B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["À l’aide !"] = {
292853,
292854,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Seam Stress - Trigger Portal Rift"] = {
292861,
},
["Sous toutes les coutures - Abandon du sort"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["Invocation de Néri"] = {
292865,
301804,
301805,
},
["Bouclier chronologique"] = {
292868,
},
["Home Sweet Home Ping"] = {
292869,
},
["Transformation infinie"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["Attaque de gelée"] = {
292873,
},
["Ciblage de gelée"] = {
292874,
},
["Passif de gelée"] = {
292876,
},
["Invocation d’un escargot bleu"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Debugging Feathers"] = {
292882,
},
["Morsure de requin-baleine"] = {
292883,
},
["Mise en place"] = {
292885,
},
["En attente de saisie"] = {
292886,
},
["Invocation d’une gelée affamée"] = {
292887,
},
["Déroulement du câble delta"] = {
292905,
},
["NRJ-100"] = {
292906,
},
["Éclat de glace corrompu"] = {
292907,
},
["Toucher glacé du Vide"] = {
292908,
},
["Surcharge des systèmes !"] = {
292915,
474437,
},
["Erreur 37"] = {
292916,
},
["Appuyer sur n’importe quelle touche"] = {
292917,
294076,
},
["Branchement du câble delta"] = {
292918,
},
["Vider le cache"] = {
292919,
},
["Redémarrer le système"] = {
292920,
},
["Tourment éternel"] = {
292926,
295777,
318449,
318450,
318451,
318464,
350075,
355790,
358962,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["Sol de givre-ombre"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["Fil synchrone"] = {
292946,
},
["Patron : Fil synchrone"] = {
292948,
},
["Cosmetic - Channel Arcane"] = {
292949,
397427,
},
["Chris Test Repair"] = {
292951,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["Illusion de lapin"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["Illusion de feu d’artifice"] = {
292956,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
348442,
362556,
367037,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
406027,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Re-Energized OLD DELETE"] = {
292969,
},
["Eau bouillante"] = {
292970,
},
["Manifestation infâme - Émergence"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["Évacuation générale"] = {
292978,
},
["Indicateur d’énergie"] = {
292979,
325852,
331565,
},
["Disciple de N’Zoth"] = {
292981,
292982,
307234,
307235,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["Transport Plumes"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["Création des races primordiales"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Création du codex de Dungard"] = {
292995,
},
["Éruption aliénante"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["Appel de Néri"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
293533,
},
["Level 2 Aura"] = {
293003,
293538,
},
["Level 3 Aura"] = {
293004,
293539,
},
["Level 4 Aura"] = {
293005,
293540,
},
["Level 5 Aura"] = {
293006,
293541,
},
["Flairer la piste"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
351514,
352905,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["Portail : ambassade de Hurlevent"] = {
293013,
1242136,
},
["Coffre de l’Armurerie"] = {
293018,
},
["Don éternel d’Azeroth"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["Essence cœur-de-flammes"] = {
293020,
},
["Appel de Vim"] = {
293021,
293213,
293243,
},
["Appel de Poën"] = {
293022,
293212,
293234,
},
["Choisir un ami"] = {
293023,
},
["Endurance d’Obléron"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["Endurance d’Obléron x2"] = {
293026,
},
["Endurance d’Obléron x3"] = {
293027,
},
["Protection inébranlable"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["Impulsion incapacitante"] = {
293031,
296203,
300009,
300010,
},
["Invocation de la Lieuse-de-Vie"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["Jugement de Mécagone"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["Traction de gelée"] = {
293034,
293497,
},
["Manger la cible"] = {
293035,
},
["NRJ-100 - bobine Tesla"] = {
293038,
},
["Escargot consommé"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["Bâton cassé"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Donner les peaux au personnage-joueur"] = {
293049,
},
["Écureuil terrifié"] = {
293051,
},
["Épine tranchante"] = {
293053,
374619,
},
["Crachat givré"] = {
293055,
},
["Algorithme de détection"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["Explosion énergétique"] = {
293062,
360644,
385959,
448219,
1224809,
1242273,
},
["Murs croulants"] = {
293063,
293064,
293065,
},
["Patron : Maillet des peaux tempétueuses"] = {
293067,
},
["Cellule énergétique chargée"] = {
293070,
},
["Traces de pattes suspectes"] = {
293071,
368125,
},
["Helpful NPCS"] = {
293077,
},
["POUET !"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["Chevaucher Aviash"] = {
293096,
},
["Participer à la course"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["Plus de véhicules"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["Tambour de pouvoir primordial"] = {
293135,
},
["Routine : suralimentation"] = {
293136,
},
["Suralimenté"] = {
293142,
},
["Chariotte la Terrible"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Aspire-vairon"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Supprimer les améliorations de l’Armurerie"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["Rayon accablant 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["Quitter le véhicule (console 1 - téléportation)"] = {
293235,
},
["Quitter le véhicule (console 1 - effacer l’état du monde)"] = {
293236,
},
["Invocation d’un aquarium à vairons"] = {
293249,
},
["Une tortue a atteint l’océan"] = {
293252,
},
["Tuyau de tri des vairons"] = {
293260,
},
["Proxy - Joueur (console 1)"] = {
293265,
343957,
},
["Sélection du véhicule en cours"] = {
293318,
},
["Proxy - Joueur (console 2)"] = {
293327,
},
["Proxy - Joueur (console 3)"] = {
293328,
},
["Proxy - Joueur (console 4)"] = {
293329,
},
["Proxy - Joueur (console 5)"] = {
293330,
},
["Proxy - Joueur (console 6)"] = {
293333,
},
["Proxy - Joueur (console 7)"] = {
293334,
},
["Proxy - Joueur (console 8)"] = {
293336,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["Quitter le véhicule (console 2 - téléportation)"] = {
293353,
},
["Quitter le véhicule (console 3 - téléportation)"] = {
293355,
},
["Quitter le véhicule (console 4 - téléportation)"] = {
293356,
},
["Quitter le véhicule (console 5 - téléportation)"] = {
293357,
},
["Quitter le véhicule (console 6 - téléportation)"] = {
293358,
},
["Quitter le véhicule (console 7 - téléportation)"] = {
293359,
},
["Quitter le véhicule (console 8 - téléportation)"] = {
293360,
},
["Quitter le véhicule (console 2 - effacer l’état du monde)"] = {
293363,
},
["Quitter le véhicule (console 3 - effacer l’état du monde)"] = {
293364,
},
["Quitter le véhicule (console 4 - effacer l’état du monde)"] = {
293365,
},
["Quitter le véhicule (console 5 - effacer l’état du monde)"] = {
293367,
},
["Quitter le véhicule (console 6 - effacer l’état du monde)"] = {
293368,
},
["Quitter le véhicule (console 7 - effacer l’état du monde)"] = {
293369,
},
["Quitter le véhicule (console 8 - effacer l’état du monde)"] = {
293370,
},
["Terminer la course (état du monde)"] = {
293388,
},
["Hypnose prismatique"] = {
293404,
},
["Niveau 1"] = {
293406,
318648,
352894,
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Niveau 2"] = {
293407,
352895,
424519,
448922,
461220,
1260942,
1260943,
1260944,
1286723,
1321496,
1321497,
},
["Niveau 3"] = {
293408,
352896,
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Niveau 4"] = {
293409,
},
["Niveau 5"] = {
293410,
},
["Cancel Level Selection Auras"] = {
293411,
},
["Bobine Tesla 1 bleue - zone"] = {
293415,
},
["Charge 1"] = {
293417,
},
["Un passage sauvage dans les limbes du temps : supprime l’aura et lance la quête"] = {
293440,
},
["Essence océanique"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["Bobine Tesla 2 - zone"] = {
293457,
},
["Charge 2"] = {
293460,
},
["Bobine Tesla 3 - zone"] = {
293466,
},
["Charge 3"] = {
293471,
},
["Bobine Tesla 4 - zone"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["Ruée fulgurante propulsée"] = {
293482,
293595,
},
["Circuit : ligne d’arrivée (vérification des résultats)"] = {
293484,
},
["Étourdi !"] = {
293485,
316298,
316326,
},
["Circuit : ligne d’arrivée (1re place)"] = {
293486,
},
["Explosion cyclotronique"] = {
293491,
},
["Fanatisme naissant"] = {
293503,
},
["Niveau 6"] = {
293508,
},
["Cauchemars manifestes"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["Odeur de poisson"] = {
293511,
},
["Dématérialisateur harmonique"] = {
293512,
306393,
312058,
},
["Circuit : ligne d’arrivée (2e place)"] = {
293515,
},
["Circuit : ligne d’arrivée (3e place)"] = {
293518,
},
["Circuit : ligne d’arrivée (4e place)"] = {
293520,
},
["Circuit : ligne d’arrivée (5e place)"] = {
293521,
},
["Circuit : ligne d’arrivée (6e place)"] = {
293522,
},
["Circuit : ligne d’arrivée (7e place)"] = {
293523,
},
["Circuit : ligne d’arrivée (8e place)"] = {
293524,
},
["Rubis brisé"] = {
293527,
},
["Célérité du félin"] = {
293529,
},
["Disparition des véhicules sur le circuit"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["Placement du tube-ventouse"] = {
293537,
},
["Recharge Rallyvari"] = {
293548,
},
["Jeune Tortollan - Bonjour"] = {
293552,
},
["Vague électrique"] = {
293573,
293577,
293578,
293579,
},
["Charge de Chariotte"] = {
293574,
},
["Attaque impétueuse"] = {
293580,
341349,
},
["Enflammé !"] = {
293593,
312466,
},
["Traînée de feu"] = {
293594,
},
["Communion avec Élune"] = {
293603,
},
["Étincelle de Titan"] = {
293613,
},
["Essence de rage"] = {
293614,
293615,
},
["Oxygénation automatique"] = {
293620,
},
["Placer l’appât"] = {
293637,
444903,
},
["Pierre de transport de Silas"] = {
293642,
},
["Résonance instable"] = {
293653,
293665,
1228446,
1228453,
},
["Battage de l’eau"] = {
293656,
},
["Résonance instable : tempête"] = {
293661,
},
["Résonance instable : océan"] = {
293662,
},
["Résonance instable : Vide"] = {
293663,
},
["Autonomie neurale"] = {
293664,
},
["Étincelle envahissante"] = {
293666,
293830,
293835,
293839,
293841,
},
["Faire disparaître l’oculus"] = {
293668,
},
["Explosion de plaque funeste"] = {
293669,
},
["Tronçonneuse"] = {
293670,
},
["Lunettes à poissons secrets"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["Téléportation à Atal’gral"] = {
293674,
},
["Téléportation au Campement de naufragés"] = {
293675,
},
["Téléportation à Xibala - Alliance"] = {
293676,
},
["Téléportation au poste de Troc-Écailles"] = {
293679,
},
["Glaives à lames tronçonneuses"] = {
293680,
},
["Téléportation au trek de Nesingwary"] = {
293681,
},
["Téléportation dans le jardin des Loas"] = {
293682,
},
["Téléportation vers l’île du Croc"] = {
293684,
},
["Téléportation au temple du Prophète"] = {
293686,
},
["Téléportation au Grand Sceau"] = {
293687,
},
["Téléportation à la Mugambala"] = {
293688,
},
["Téléportation au kraal des Bêtes de guerre"] = {
293689,
},
["Téléportation à Xibala - Horde"] = {
293690,
},
["Téléportation à Zeb’ahari"] = {
293693,
},
["Glaives à lames tronçonneuses rengainés"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["Bip-Bip l’Imbattable"] = {
293711,
},
["Long-pas"] = {
293712,
},
["Capture de poisson"] = {
293714,
293771,
300924,
345056,
391129,
1295441,
1310280,
1310292,
},
["Générateur interne"] = {
293717,
293718,
},
["Suivi d’alimentation de morvophage"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Échelle : -15%"] = {
293787,
},
["Bruit de grand huit - Lent"] = {
293788,
},
["Bruit de grand huit - Moyen"] = {
293789,
},
["Bruit de grand huit - Rapide"] = {
293790,
},
["Bruit de grand huit - Très rapide"] = {
293791,
},
["Bruit de grand huit - Grimpée"] = {
293792,
},
["Bruit de grand huit - Frein ponctuel"] = {
293793,
},
["Bruit de grand huit - Départ ponctuel"] = {
293794,
},
["Fiole de guérison perpétuelle de Silas"] = {
293795,
},
["Sombre corruption"] = {
293796,
293924,
295155,
300709,
307516,
},
["Bruit de grand huit - Tout effacer"] = {
293797,
},
["Téléportation à Fort-Victoire"] = {
293799,
},
["Téléportation au guet de Rougechamp"] = {
293800,
},
["Glyphe d’illumination de Dalaran"] = {
293801,
},
["Téléportation aux ruines de Zul’jan"] = {
293802,
},
["Téléportation aux ruines de Zo’bal"] = {
293803,
},
["Téléportation à Glaucombe"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["Assister à la destruction de Theramore"] = {
293807,
398925,
},
["Explosion d’essence"] = {
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["Téléportation à la crique du Bois mort"] = {
293811,
},
["Téléportation au sanctuaire des Dévoués"] = {
293812,
},
["Téléportation à l’avant-poste des Sables brûlés"] = {
293813,
},
["Téléportation au port de Ruinepierre"] = {
293815,
},
["Téléportation au sanctum de Vorrik"] = {
293816,
},
["Téléportation au refuge Tortaka"] = {
293817,
},
["Téléportation au repaire des Vulpérins"] = {
293818,
},
["Phasé"] = {
293819,
304387,
},
["Téléportation au temple d’Akunda"] = {
293820,
},
["Téléportation à Port-Banal"] = {
293821,
},
["Bruit de grand huit - Descente abrupte ponctuelle"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["Giga-torgnole"] = {
293827,
},
["Morvophage 1 nourri"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
},
["Lightning Orb Visual"] = {
293832,
},
["Arc protecteur"] = {
293833,
},
["Cœur de la tempête"] = {
293834,
293855,
},
["Cœur de l’océan"] = {
293836,
293857,
},
["Cœur du Vide"] = {
293837,
293860,
},
["Téléportation à l’avant-poste de Cramefol"] = {
293842,
},
["Planeur de l’Alliance"] = {
294383,
},
["Téléportation à la crique Pincevase"] = {
293843,
},
["Téléportation au poste Vent-Vif"] = {
293844,
},
["Téléportation au rivage Déboisé"] = {
293845,
},
["Téléportation à la pointe du Gibet"] = {
293846,
},
["Téléportation au camp des Marchands"] = {
293847,
},
["Téléportation à Havrebrune"] = {
293848,
},
["Téléportation à Ferté-d’Arom"] = {
293849,
},
["Téléportation à Butte-du-Faucon"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["Activation de l’écureuil antipersonnel"] = {
293854,
},
["Téléportation à la cime du Guetteur"] = {
293856,
},
["Écureuil antipersonnel"] = {
293861,
},
["Échelle supérieure !"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Communion avec la Terre-Mère"] = {
293864,
},
["Plaque funeste"] = {
293867,
},
["Invocation de microbot amplificateur"] = {
293868,
293869,
},
["Téléportation à Port-du-Pont"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["Téléportation à la pointe du Naufragé"] = {
293872,
},
["Téléportation à Passegué"] = {
293873,
},
["Champ d’amplification"] = {
293874,
293886,
},
["Téléportation au pavillon Kennings"] = {
293875,
},
["Téléportation au domaine Norwington"] = {
293876,
},
["Téléportation au poste des Barges"] = {
293877,
},
["Téléportation au port des Rapines"] = {
293878,
},
["Téléportation au guet Poing-de-Pierre"] = {
293879,
},
["Téléportation à l’avant-poste Tombebois"] = {
293880,
},
["Téléportation au marché des Alizés"] = {
293881,
},
["Téléportation à la colline de la Vigie"] = {
293882,
},
["Téléportation au glacier Déclinant."] = {
293883,
},
["Téléportation à la tanière du Loup"] = {
293885,
},
["Jet de bouclier"] = {
293894,
},
["Superchargé"] = {
293896,
299168,
},
["Bruit de grand huit - Descente"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["Désactiver la surbrillance des contours"] = {
293901,
},
["Hériter de l’épée et du bouclier"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["Téléportation au guet de Cornepierre"] = {
293904,
},
["Téléportation à la pâture des Hautes-Collines"] = {
293905,
},
["Téléportation au surplomb de Cassefer"] = {
293906,
},
["Téléportation à la grotte de Versevent"] = {
293907,
},
["Téléportation au camp Croc-de-Guerre"] = {
293908,
},
["Téléportation au creux Mornebroche"] = {
293909,
},
["Téléportation au rivage des Chercheurs"] = {
293910,
},
["Téléportation à Fort Daelin"] = {
293912,
},
["Téléportation au hameau du Meunier"] = {
293913,
293918,
},
["Téléportation au Reflux mort"] = {
293914,
},
["Téléportation à Brennadam"] = {
293915,
},
["Téléportation à l’hydromellerie Mildenhall"] = {
293916,
},
["Téléportation au croisement des Marées"] = {
293917,
},
["Fuite d’énergie"] = {
293921,
1219227,
1228079,
},
["Le roi-boulon"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["Inanis Spell Ping"] = {
293942,
},
["Kul Tiras : passer l’intro"] = {
293943,
},
["Potion de prospérité de Silas"] = {
293945,
293946,
},
["Dans l’Armurerie"] = {
293950,
},
["Immobilisation par les ombres"] = {
293955,
},
["Pierre de l’Antre"] = {
293956,
294113,
294114,
},
["Vitalité augmentée"] = {
293958,
},
["Drain de vitalité"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
},
["Invocation de robot-ferrailleur énergisé"] = {
293972,
},
["Garrosh : invocation de véhicule"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["Évènement spirituel : gazelle"] = {
293976,
},
["Évènement spirituel : trotteur des plaines"] = {
293977,
},
["Évènement spirituel : rapace"] = {
293983,
},
["Évènement spirituel : kodo"] = {
293984,
},
["Hériter de la magie des Arcanes"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["Roquette hautement explosive"] = {
293996,
303157,
},
["Boîte à musique des Chercheurs"] = {
294001,
},
["Confection de tambours"] = {
294002,
},
["Chant du Chercheur"] = {
294003,
296057,
},
["Départ à l’amiable"] = {
294004,
},
["Masque à gaz trogg"] = {
294006,
},
["Lancement de roquettes hautement explosives"] = {
294015,
},
["Vitalité déstabilisée"] = {
294017,
},
["Casque trogg 1"] = {
294019,
},
["Invocation de robot-vermine énergisé (minus)"] = {
294021,
},
["Invocation de robot-ferrailleur énergisé (minus)"] = {
294023,
},
["Invocation de microbot énergisé (minus)"] = {
294024,
},
["Couvert d’huile"] = {
294025,
},
["Souffle huileux"] = {
294026,
},
["Frappes effrénées"] = {
294029,
1217377,
},
["Détermination des points de vie (aléatoire 75%-100%)"] = {
294030,
},
["Tête d’étincelles"] = {
294033,
},
["En colère !"] = {
294036,
472335,
},
["Sautortillage"] = {
294037,
},
["Mordragon royal"] = {
294038,
},
["Carapateur claquedos"] = {
294039,
},
["Téléportation au repaire de Neltharion (scénario C. d’A.)"] = {
294040,
295056,
295069,
},
["Supprimer l’épée et le bouclier"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["Invocation de gardien : Corne-d’Ebène"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["Chariotte explosive"] = {
294051,
},
["Robot mort"] = {
294054,
},
["Téléportation hors du chemin du Rêve d’émeraude"] = {
294057,
},
["Roquettes hautement explosives"] = {
294058,
294098,
304319,
396183,
},
["Invocation de molosse-o-tron énergisé (minus)"] = {
294059,
},
["Murmures de N’Zoth"] = {
294060,
300734,
300736,
321426,
},
["Coup de bec aérien"] = {
294061,
294064,
294073,
},
["Invocation de robot-ferrailleur énergisé (élite - tête d’étincelles)"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["Téléportation vers les hautes-terres du Crépuscule"] = {
294068,
300131,
302182,
},
["Souffle de carottes nauséabond"] = {
294070,
},
["Hériter de la magie de mêlée"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["Videz le cache !"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["Redémarrez le système !"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["Supprimer la magie de mêlée"] = {
294090,
},
["Je vous ai à l’œil"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["Carottes"] = {
294094,
294095,
294099,
294102,
},
["Excédent d’énergie"] = {
294096,
1292280,
1297959,
1297960,
1297965,
},
["NRJ-100 - dégâts périodiques"] = {
294097,
},
["Exsanguiné"] = {
294100,
328897,
356372,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Mâchoires métalliques"] = {
294107,
298894,
331548,
},
["Glaivezooka"] = {
294108,
},
["Fermer la fissure"] = {
294116,
294118,
294125,
294132,
294595,
},
["Pierre d’éléments"] = {
294117,
},
["Siphon d’ombre"] = {
294119,
295312,
},
["Visière du premier-né"] = {
294130,
},
["Équipe rouge"] = {
294136,
295934,
295935,
},
["Armes d’Obléron"] = {
294138,
362182,
},
["Tambours confectionnés"] = {
294139,
294344,
},
["Étreinte de la folie"] = {
294140,
294141,
295026,
},
["Pouvoir primordial : célérité du félin"] = {
294142,
},
["Mécanotigre X-995"] = {
294143,
},
["Hériter des techniques de paladin"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["Supprimer les techniques de paladin"] = {
294146,
},
["Commentaire de robot-visseur"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["Retard sur soi et invocation 1"] = {
294153,
},
["Pouvoir primordial : fureur de la bête"] = {
294155,
},
["Néant accablant"] = {
294157,
294158,
},
["Pouvoir primordial : endurance de la tortue"] = {
294161,
},
["Enchant Test Aura"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Force maudite"] = {
294165,
355062,
358260,
},
["Portail vers la réalité"] = {
294166,
300584,
302198,
302200,
302202,
302219,
303297,
},
["Pouvoir primordial"] = {
294168,
},
["Tir critique"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["Charge massive"] = {
294173,
295932,
295933,
335744,
335748,
335756,
335761,
396600,
396601,
468884,
468904,
468912,
468926,
468929,
},
["Réveil du Vide"] = {
294176,
294191,
294196,
},
["Rebut enflammé"] = {
294180,
294227,
},
["Spark - Visual Only"] = {
294181,
382460,
403653,
},
["Vérification de gelée affamée"] = {
294182,
},
["Emplacement de barre d’actions 01"] = {
294184,
},
["Jury - Swear In"] = {
294186,
294487,
},
["Téléportation du Crépuscule"] = {
294188,
},
["Emplacement de barre d’actions 02"] = {
294189,
},
["Emplacement de barre d’actions 03"] = {
294190,
},
["Learn Spell Slot 02"] = {
294192,
295573,
},
["Pointeur laser pour mécanotigre"] = {
294193,
},
["Techniques de bâton"] = {
294194,
295658,
},
["Brise-monde d’obsidienne"] = {
294197,
},
["Évent à vapeur furtif"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Fiole détoxifiante"] = {
294202,
},
["Guérison draconique"] = {
294204,
294210,
300294,
363986,
376247,
},
["Flaque de peinture"] = {
294205,
295370,
},
["Mini Nefarian"] = {
294206,
},
["Grelot"] = {
294211,
},
["Dummy Aura Spell"] = {
294217,
},
["Rêve du Vide"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["Piétinement du creuset"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["Dottie"] = {
294231,
},
["Vérification du drain de la batterie"] = {
294233,
},
["Activation de la tour de sécurité"] = {
294235,
},
["Plessage sombre"] = {
294236,
},
["Peint en orange"] = {
294248,
},
["Peint en bleu"] = {
294249,
406953,
},
["Peint en vert"] = {
294250,
318198,
406954,
},
["Pièces volées obtenues"] = {
294251,
},
["Pousse d’arbre"] = {
294252,
},
["Viande séchée électrique"] = {
294253,
},
["Étincepierre chargée"] = {
294254,
},
["Protocole échine-de-fer"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["Balle en caoutchouc"] = {
294256,
294710,
294712,
295535,
295538,
},
["Fez tissevolt"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["Vitesse fulgurante"] = {
294264,
338395,
},
["Exposition glaciale"] = {
294265,
296570,
300549,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Limace de mer visqueuse"] = {
294274,
},
["Loutre visqueuse"] = {
294275,
},
["Octopode visqueux"] = {
294276,
},
["Long-croc visqueux"] = {
294277,
},
["Anguille visqueuse"] = {
294278,
},
["Chasseur sombre visqueux"] = {
294279,
},
["Bernard-l’hermite visqueux"] = {
294280,
},
["Porte une caisse (Gnome)"] = {
294281,
},
["Saut griffu"] = {
294283,
294284,
294286,
},
["Jury - Réaction"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["Tempête de griffes"] = {
294288,
294289,
},
["Traitement des déchets"] = {
294290,
294291,
1213148,
1213149,
},
["Un frisson vous parcourt l’échine"] = {
294293,
},
["Gain de vitalité"] = {
294295,
},
["Épices secrètes"] = {
294296,
295694,
298397,
313174,
},
["Refaçonnage"] = {
294297,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["Vol de pantalon"] = {
294300,
},
["Voler l’armure"] = {
294301,
301067,
301069,
472906,
1219443,
},
["Pas ombreux"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["Vol de gants"] = {
294306,
},
["Vol de chaussures"] = {
294307,
},
["Armure volée"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["Mérou luminescent"] = {
294314,
},
["Anguille luminescente"] = {
294318,
},
["Méduse luminescente"] = {
294319,
},
["Téléportation vers le repos de l’Ancien"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["Trouver Thisalee"] = {
294323,
},
["Méga foreuse"] = {
294324,
1215409,
1215410,
},
["Poussée irascible"] = {
294325,
},
["Essence d’entrain"] = {
294331,
},
["Buveur d’âme"] = {
294332,
294333,
295005,
469638,
},
["Harpon dentelé"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Essence de vigueur"] = {
294340,
},
["Submerger les éclats"] = {
294348,
294350,
},
["Déchets instables"] = {
294349,
},
["Invocation d’un chef ancestral"] = {
294352,
294357,
294358,
294359,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["Vairons en conserve"] = {
294360,
},
["Vague de souffrance"] = {
294362,
336262,
},
["Poursuivre la piste"] = {
294364,
294382,
294452,
294457,
},
["Klaxon tonitruant"] = {
294367,
294374,
},
["Melon"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["Flamme spirituelle"] = {
294375,
},
["Toxine de veuve"] = {
294376,
},
["Repousse"] = {
294377,
294485,
315437,
},
["Ancien talisman tauren"] = {
294378,
},
["Ramener le navrecorne chez lui"] = {
294381,
295555,
},
["Planeur de la Horde"] = {
294384,
},
["Prise de parole de Thisalee"] = {
294385,
294386,
294390,
},
["Notes de recherche luminescentes"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["Bombe de toile"] = {
294391,
294398,
294403,
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["Hydrophilie"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["Barrage discordant"] = {
294401,
294402,
294405,
},
["Orbe du terminus"] = {
294410,
},
["Requin terrestre G99.99"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["Fourrage ballonnant"] = {
294422,
298372,
},
["Détonation de Fourrage ballonnant"] = {
294423,
},
["Transport de Pupille-Rouge"] = {
294425,
294474,
},
["Invocation de Worgen"] = {
294426,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["Rot incendiaire"] = {
294438,
395115,
},
["Le meurtrier vicieux"] = {
294440,
},
["Morvophage 2 nourri"] = {
294442,
},
["Morvophage 3 nourri"] = {
294443,
},
["Morvophage 4 nourri"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["Approche du loup"] = {
294450,
},
["Appel des araignées"] = {
294454,
294460,
},
["Menace détectée"] = {
294455,
294739,
294740,
401078,
},
["Désynchronisation"] = {
294458,
294478,
362313,
415863,
418619,
},
["Enjoliver"] = {
294459,
294467,
},
["Se fait traîner"] = {
294461,
317436,
},
["Détérioration en plongée"] = {
294462,
},
["Butin 1"] = {
294463,
},
["Butin 2"] = {
294464,
},
["Butin 3"] = {
294465,
},
["Butin 4"] = {
294466,
},
["Départ de Rupert"] = {
294476,
},
["Pensée détachée"] = {
294477,
294483,
},
["Lame de scie équipée"] = {
294486,
294703,
},
["Cible disponible"] = {
294489,
294490,
344516,
},
["Sable phasé"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["Vol de temps"] = {
294499,
294500,
294502,
},
["Invocation de sautillons"] = {
294501,
},
["Flammes de la Nature"] = {
294509,
294581,
294583,
294866,
},
["Lancer de melons"] = {
294511,
},
["Invocation d’un vendeur"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["Éruption cauchemardesque"] = {
294516,
},
["Rugissement phasique"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["Ensemble : atours de bastonneur"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["Renforcement d’obsidienne"] = {
294525,
304495,
},
["Cheval de l’Alliance"] = {
294529,
296275,
},
["Maléfice insidieux"] = {
294530,
},
["Nova d’âme explosive"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["Essence reconstituée"] = {
294536,
},
["Aura de déplacement - annulée quand le personnage-joueur se déplace"] = {
294538,
},
["Aura de déplacement - annulée quand le personnage-joueur CESSE de se déplacer"] = {
294539,
},
["Lubrifiant « non toxique »"] = {
294540,
},
["Poursuite !"] = {
294543,
},
["Coriace !"] = {
294544,
},
["Frénésie !"] = {
294546,
375359,
},
["Début du rappel des déplacements"] = {
294547,
},
["Tempête de clés"] = {
294554,
294556,
294558,
294559,
},
["Maintien : Corne-d’Ebène"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["Baguette de sourcier"] = {
294562,
344590,
348708,
},
["Amélioration de l’esprit"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Présence régénératrice de Mylune"] = {
294567,
},
["Défense-de-Fer de seigneur des bêtes"] = {
294568,
},
["Loup de guerre de seigneur des bêtes"] = {
294569,
},
["Jour 1"] = {
294570,
},
["Éclaboussure dévorante"] = {
294573,
},
["Commande de la salle des portails"] = {
294574,
},
["Marche-faille"] = {
294575,
294596,
294612,
294614,
344157,
347617,
347618,
347619,
347620,
350397,
360808,
360810,
1256011,
1269641,
},
["Pointes d’Obléron"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["Bond de Hati"] = {
294580,
},
["Léchouille électrique"] = {
294582,
},
["Retournement !"] = {
294585,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Pointes d’Obléron x2"] = {
294587,
},
["Pointes d’Obléron x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Vents d’Obléron"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["Vents d’Obléron x2"] = {
294593,
},
["Vents d’Obléron x3"] = {
294594,
},
["Talisman d’Obléron"] = {
294597,
298369,
298382,
303845,
347946,
},
["Feindre la mort permanent (PAS d’étourdissement, impossible à pister, insensible)"] = {
294598,
311106,
321120,
407682,
413028,
1272763,
},
["Incendie électrique"] = {
294599,
294613,
298355,
},
["Talisman d’Obléron x2"] = {
294600,
},
["Talisman d’Obléron x3"] = {
294601,
},
["Éphémères d’Obléron"] = {
294602,
298371,
298384,
303847,
347947,
},
["Éphémères d’Obléron x2"] = {
294603,
},
["Éphémères d’Obléron x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["Modification"] = {
294606,
},
["Bassin de mort"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["Venin d’Obléron"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["Venin d’Obléron x2"] = {
294610,
},
["Venin d’Obléron x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Altering - TEST SPELL"] = {
294616,
},
["Téléportation depuis le repaire de Neltharion (scénario C. d’A.)"] = {
294621,
295059,
},
["Potion de soins côtière de bastonneur"] = {
294622,
},
["Création d’un consommable"] = {
294624,
},
["Potion de bataille d’Agilité de bastonneur"] = {
294625,
},
["Potion de bataille de Force de bastonneur"] = {
294626,
},
["Potion de bataille d’Intelligence de bastonneur"] = {
294627,
},
["Invocation de gardien - Avatar de l’effusion de sang"] = {
294628,
},
["Invocation de gardien - Avatar de la garde de sang"] = {
294629,
},
["Invocation de gardien - Avatar de l’oubli"] = {
294630,
},
["Téléportation du scénario"] = {
294631,
},
["Avatar de l’effusion de sang"] = {
294632,
},
["Avatar de l’oubli"] = {
294633,
},
["Avatar du garde de sang"] = {
294634,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
},
["Écrasement cramoisi"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Trait sanguin"] = {
294643,
},
["Invocation de charognard rase-casse"] = {
294644,
},
["Brute prête"] = {
294646,
},
["Griffes tressaillantes"] = {
294652,
},
["Moissonneur arachnoïde - provocation"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["Araignée zappée"] = {
294661,
},
["Zap d’araignée"] = {
294664,
294679,
},
["Recommandation des parias arakkoa"] = {
294666,
},
["Azérite durcie"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Recommandation de l’ordre des Éveillés"] = {
294671,
},
["Apprivoiser Hati"] = {
294672,
},
["Recommandation de la Société de Conservation de Gentepression"] = {
294675,
},
["Recommandation des Traquesabres"] = {
294678,
},
["Recommandation des Orcs loups-de-givre"] = {
294680,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["Croissance radieuse"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["Invocation de Goldrinn"] = {
294691,
},
["Lavage de chaussette"] = {
294692,
},
["Sanctuaire de Gonk"] = {
294694,
},
["Bénédiction de la Montagne errante"] = {
294695,
},
["Sanctuaire d’Akunda"] = {
294696,
},
["Sanctuaire de Bwonsamdi"] = {
294697,
},
["Sanctuaire de Kimbul"] = {
294698,
},
["Sanctuaire de Krag’wa"] = {
294699,
},
["Sanctuaire de Pa’ku"] = {
294700,
},
["Recommandation du Conseil des exarques"] = {
294702,
},
["Recommandation des Orcs du Crâne-Ricanant"] = {
294704,
},
["Recommandation de la Défense sha’tari"] = {
294705,
},
["Égide vitale"] = {
294706,
},
["Récupération de conque"] = {
294708,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Poisson ballonné"] = {
294714,
295297,
},
["Marque toxique"] = {
294715,
295285,
302589,
},
["Nid"] = {
294716,
366625,
367446,
},
["Pet"] = {
294717,
},
["Imprégnation du Cœur d’Azeroth"] = {
294718,
300948,
},
["Énigme en bouteille"] = {
294719,
294720,
356916,
356917,
},
["Peut utiliser la carapace de tortue"] = {
294721,
},
["Arme de poing scintillante"] = {
294722,
},
["Pièce de monnaie contrefaite"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["Marques chimériques"] = {
294726,
294733,
294734,
294735,
},
["Interaction (invocation du véhicule de la main de Navarrogg)"] = {
294727,
},
["Conversion des méritants"] = {
294728,
},
["Main de Navarogg"] = {
294729,
},
["Ride Vehicle - Hand of Navarrogg"] = {
294730,
},
["File d’attente pour la bataille de Stromgarde (mode héroïque)"] = {
294731,
300241,
},
["Roche particulièrement dense"] = {
294732,
},
["Charge de la batterie"] = {
294744,
},
["Coup estropiant"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["Bottes du combattant notoire en plaques"] = {
294748,
294749,
294750,
},
["Gantelets du combattant notoire en plaques"] = {
294751,
294752,
294753,
},
["Grèves du combattant notoire en plaques"] = {
294754,
294755,
294756,
},
["Bouclier du combattant notoire"] = {
294757,
294758,
294759,
},
["Sangle du combattant notoire en plaques"] = {
294760,
294761,
294762,
},
["Garde-bras du combattant notoire en plaques"] = {
294763,
294764,
294765,
},
["Sabre d’abordage du combattant notoire"] = {
294766,
294767,
294768,
},
["Fracasseur du combattant notoire"] = {
294769,
294770,
294771,
},
["Sorcelame du combattant notoire"] = {
294772,
294773,
294774,
},
["Perforeuse du combattant notoire"] = {
294775,
294776,
294777,
},
["Arme d’hast du combattant notoire"] = {
294778,
294779,
294780,
},
["Sceptre ensorceleur du combattant notoire"] = {
294781,
294782,
294783,
},
["Discombobulateur du combattant notoire"] = {
294784,
294785,
294786,
},
["Destructeur tempête-d’acier du combattant notoire"] = {
294787,
294788,
294789,
},
["Calice du combattant notoire ciselé"] = {
294790,
294791,
294792,
},
["Bâton intuitif du combattant notoire"] = {
294793,
294794,
294795,
},
["Bottines du combattant notoire en cuir"] = {
294796,
294797,
294798,
},
["Gantelets du combattant notoire en cuir"] = {
294799,
294800,
294801,
},
["Jambières du combattant notoire en cuir"] = {
294802,
294803,
294804,
},
["Sangle du combattant notoire en cuir"] = {
294805,
294806,
294807,
},
["Garde-bras du combattant notoire en cuir"] = {
294808,
294809,
294810,
},
["Bottines du combattant notoire en mailles"] = {
294811,
294812,
294813,
},
["Gantelets du combattant notoire en mailles"] = {
294814,
294815,
294816,
},
["Jambières du combattant notoire en mailles"] = {
294817,
294818,
294819,
},
["Sangle du combattant notoire en mailles"] = {
294820,
294821,
294822,
},
["Garde-bras du combattant notoire en mailles"] = {
294823,
294824,
294825,
},
["Arc du combattant notoire"] = {
294826,
294827,
294828,
},
["Cape du combattant notoire en satin"] = {
294829,
294830,
294831,
},
["Bottes du combattant notoire en satin"] = {
294832,
294833,
294834,
},
["Mitaines du combattant notoire en satin"] = {
294835,
294836,
294837,
},
["Pantalon du combattant notoire en satin"] = {
294838,
294839,
294840,
},
["Ceinture du combattant notoire en satin"] = {
294841,
294842,
294843,
},
["Brassards du combattant notoire en satin"] = {
294844,
294845,
294846,
},
["Carapace terrestre"] = {
294849,
403681,
},
["Plante anodine"] = {
294850,
},
["Alliés appelés"] = {
294851,
},
["Museleur"] = {
294852,
},
["Activation de la plante"] = {
294853,
},
["Déclencheur de conversation"] = {
294854,
296217,
296299,
},
["Floraison explosive"] = {
294855,
294860,
},
["Maîtrise du tracé - Cercle"] = {
294857,
},
["Maîtrise du tracé - Carré"] = {
294858,
},
["Maîtrise du tracé - Triangle"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["Fontaine d’huile"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["Balle de calibre 12"] = {
294864,
},
["Décoction caustique"] = {
294872,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["Tempête robotique"] = {
294884,
294890,
},
["Corne de Murloc assourdissante"] = {
294886,
},
["Fichu de Glouton"] = {
294887,
294888,
294889,
294891,
},
["Étincelles de tempête robotique"] = {
294892,
294894,
294896,
},
["Pétoire de force"] = {
294897,
},
["Donner des pièces détachées (25) - foreuse 2"] = {
294898,
},
["Donner une cellule énergétique (1) - foreuse 2"] = {
294899,
},
["Fenêtre de construction : foreuse 2"] = {
294900,
},
["Activation de la haie"] = {
294905,
},
["Sphère incapacitante"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["Hati"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["Anima de mort"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["Tir lesté"] = {
294927,
},
["Mâchoire ardente"] = {
294929,
294961,
},
["Perle de mana instable"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["Kvaldir"] = {
294937,
294973,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["Lâcher la cellule énergétique"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["Hors pair"] = {
294955,
},
["Branchement du câble gamma"] = {
294958,
},
["Déroulement du câble gamma"] = {
294959,
},
["Anima de vie"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["Substance visqueuse malodorante"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["Bloqueur de fuite"] = {
294975,
},
["Gelée proche"] = {
294976,
},
["Prenez mes affaires"] = {
294978,
},
["Lâcher la cellule énergétique vide"] = {
294981,
294983,
},
["Engin à propulsion submersible"] = {
294985,
},
["Gelée à méduse"] = {
294986,
294994,
},
["Lâcher les pièces détachées"] = {
294987,
294988,
},
["Fer’os"] = {
294989,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["Le Creuset"] = {
294996,
},
["Le Creuset - Fin"] = {
294997,
},
["Manger de la viande"] = {
294998,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Hachis de viande"] = {
295013,
},
["Déguisement de Métaleux"] = {
295014,
},
["Éclat de focalisation apogide"] = {
295017,
},
["Sels odorants"] = {
295018,
},
["Irradiation à l’azérite"] = {
295019,
299990,
},
["Regard fixe"] = {
295022,
},
["Brûle-buisson 9000"] = {
295028,
295030,
},
["Naga"] = {
295031,
},
["Projection de gazole"] = {
295032,
295034,
295035,
},
["Dérobade de forgeron"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["Invocation de P0UL3T énergisé"] = {
295039,
},
["Étage suivant"] = {
295040,
344374,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Réparation de la balise de transport"] = {
295041,
},
["Calice gangrené"] = {
295042,
},
["Arme 2"] = {
295043,
},
["Invocation d’océan hyper-comprimé"] = {
295044,
296238,
424067,
424071,
},
["Océan hyper-comprimé"] = {
295045,
},
["Toucher de l’éternité"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["Soigner la plaie"] = {
295052,
296708,
302868,
391310,
},
["Deep in the Core - Deepholm Arrival Credit"] = {
295060,
295061,
},
["Dés magiqués"] = {
295062,
},
["Galaxie cérébrale"] = {
295064,
},
["Gain d’énergie périodique"] = {
295065,
299956,
306936,
319661,
322803,
},
["Afflux de fantasmes"] = {
295067,
},
["Abondance de fantasmes"] = {
295068,
},
["Fantasmes accrus"] = {
295070,
},
["Fantasmes considérables"] = {
295071,
},
["Bourse de fantasmes"] = {
295072,
},
["Sacoche de fantasmes"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["Nuage fantasmatique"] = {
295080,
295081,
295083,
295085,
295095,
},
["Potion de vision d’ombre"] = {
295084,
307196,
},
["Incarcération ultime"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["Broyage d’échine"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["Pensées obscurcies"] = {
295092,
},
["Poën"] = {
295097,
},
["Ponction des ténèbres"] = {
295099,
},
["Recommandation des Chasseurs de têtes de Vol’jin"] = {
295101,
},
["Recommandation de la Main du prophète"] = {
295102,
},
["Jet lent"] = {
295109,
295150,
},
["Esquive artistique"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["Trophées étincelants"] = {
295112,
},
["Lame étincelante"] = {
295113,
},
["Éclat sang-de-vie"] = {
295114,
309562,
},
["Thumper Thump - Big Add"] = {
295115,
},
["Invocation d’un gros ver"] = {
295116,
},
["Téléportation vers Orgrimmar (Fort-du-Gouffre)"] = {
295121,
295122,
295300,
},
["Mrrl est proche"] = {
295124,
},
["Invocation de Mrrl"] = {
295125,
},
["Rétrécit et retrouve sa taille (5 s)"] = {
295126,
},
["Nerfs solides"] = {
295127,
},
["Neutralisation de la menace"] = {
295128,
295130,
350496,
350498,
350502,
356090,
356092,
356098,
356101,
356103,
},
["Vitalité de l’abîme"] = {
295131,
295134,
},
["Sillage décapant"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Barrage accablant"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["Effigie d’obsidienne"] = {
295139,
},
["État de corruption"] = {
295140,
},
["Bracelet-bouclier"] = {
295145,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["Blindage réfléchissant"] = {
295147,
},
["Réparer le relais de transport"] = {
295148,
},
["Au-delà de la mort"] = {
295149,
},
["Commerçant aidé"] = {
295152,
},
["Déversement de naphte"] = {
295153,
295172,
},
["Arpenteur des profondeurs"] = {
295154,
295167,
295221,
},
["Résonance de la veine du monde"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["Décharge étendue"] = {
295161,
},
["Royaume de la peur"] = {
295173,
},
["Lien malveillant"] = {
295175,
295178,
},
["Contrecoup du Vide"] = {
295176,
432805,
},
["Bassin de naphte"] = {
295177,
},
["Retrait de harpon"] = {
295180,
},
["Enflammer l’huile"] = {
295181,
},
["Piratage du relais d’annulateur"] = {
295184,
},
["Harnais de rat de l’Antre"] = {
295185,
295187,
295190,
342780,
},
["Fenêtre de construction : tourelle incendiaire 2"] = {
295191,
},
["Fenêtre de construction : tourelle incendiaire 3"] = {
295192,
},
["Pacte éternel"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["Fenêtre de construction : tourelle incendiaire 4"] = {
295194,
},
["Fenêtre de construction : tourelle incendiaire 5"] = {
295195,
},
["Fenêtre de construction : tourelle incendiaire 6"] = {
295196,
},
["Fenêtre de construction : tourelle incendiaire 7"] = {
295197,
},
["Donner des devises (100) - tourelle incendiaire 2"] = {
295200,
},
["Donner des devises (100) - tourelle incendiaire 3"] = {
295201,
},
["Donner des devises (100) - tourelle incendiaire 4"] = {
295202,
},
["Donner des devises (100) - tourelle incendiaire 5"] = {
295203,
},
["Donner des devises (10) - tourelle incendiaire 6"] = {
295204,
},
["Donner des devises (10) - tourelle incendiaire 7"] = {
295205,
},
["Relais de transport d’annulateur"] = {
295207,
},
["Murlocs terrifiants"] = {
295218,
},
["Plongeon à travers la barrière"] = {
295224,
295237,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["Blessure affaiblissante"] = {
295242,
331982,
333703,
333709,
},
["Je suis une conque"] = {
295247,
},
["Royaume de l’aliénation"] = {
295249,
},
["Essence de l’iris de focalisation"] = {
295253,
298618,
298620,
298621,
298623,
},
["Vague déferlante"] = {
295254,
295257,
295279,
295280,
420163,
420165,
420270,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["Rayon d’azérite focalisé"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["Robot-bête désactivé"] = {
295259,
},
["Activation du robot-bête"] = {
295265,
295266,
298600,
},
["Liquide amniotique"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["Explosion amniotique"] = {
295276,
298459,
},
["Manifestation infâme"] = {
295287,
},
["Barilator de Mécarouille"] = {
295288,
},
["Grenade à ferraille"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
},
["Lâcher de conque"] = {
295292,
},
["Annuler la vidéo"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Tesla Coil Beam Cosmetic (C to A)"] = {
295316,
295326,
},
["Flamme du Vide"] = {
295318,
},
["Tesla Coil Beam Cosmetic (A to B)"] = {
295321,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["Détresse psychique"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["Téléportation aux salles Écarlates"] = {
295330,
449426,
},
["Book and Pen Visual"] = {
295331,
},
["Réverbération écrasante"] = {
295332,
300817,
304829,
},
["Sombre au-delà"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Invocation de gardien - Archiviste de l’effusion de sang"] = {
295344,
},
["Invocation de gardien maintenue - Archiviste de l’effusion de sang"] = {
295345,
},
["Lancer d’ordures"] = {
295359,
298485,
298491,
300525,
300547,
300560,
303221,
316690,
324127,
324129,
324147,
324150,
372486,
472555,
472576,
472578,
1243267,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["Bloc d’alimentation de robot-bête"] = {
295362,
},
["Flamme concentrée"] = {
295368,
295384,
},
["Flammes concentrées"] = {
295373,
295374,
295375,
295376,
295377,
295378,
295379,
295380,
299349,
299353,
302564,
},
["Griffe-de-givre cuirassé"] = {
295386,
},
["Destrier robe-sanglante"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["Lance d’oubli"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Brochette d’unagi"] = {
295402,
303788,
},
["Invocation d’un harpon"] = {
295404,
},
["Impact de bouclier de terre"] = {
295407,
},
["Don insidieux"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["Protection du marin"] = {
295411,
295423,
296456,
},
["Débordement de poison"] = {
295417,
295421,
},
["Téléportation : Gol Koval"] = {
295424,
},
["Émergence noirâtre"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["Angoisse déliée"] = {
295427,
295428,
295866,
},
["Vigueur éphémère"] = {
295430,
295431,
},
["Détecteur de robot-visseur"] = {
295434,
},
["Récupération de harpon"] = {
295435,
},
["Dévoration aveugle"] = {
295440,
295962,
297668,
},
["Longe mentale"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["Douleur fantôme"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["Ensemble : armure de la voie amarante"] = {
295447,
},
["Forme de la meute"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["Helpful NPCs Pt 2"] = {
295455,
},
["Donner une cellule énergétique (1) - engin de récupération"] = {
295456,
},
["Auto-dégâts 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["Ensemble : cotte de mailles de la chasse intemporelle"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["Roi de la montagne"] = {
295470,
},
["Ensemble : tenue de combat du Rêve sans repos"] = {
295471,
},
["Échelle : 40%"] = {
295472,
},
["Échelle : -30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["Échelle : 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["Fin du temps de recharge de la pierre de foyer"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["Soigner Mak"] = {
295514,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Ascension de la tour"] = {
295518,
305167,
320688,
320967,
},
["Chiffon de Hati"] = {
295523,
},
["Powen"] = {
295549,
},
["Creuser dans le passé - Zoé Encrenage place le livre"] = {
295551,
},
["Étalon fantôme"] = {
295556,
},
["Échelle : -20%"] = {
295566,
},
["Échelle : -10%"] = {
295567,
},
["Techniques d’épée et bouclier"] = {
295572,
},
["Œufs électrifiés"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["Ensemble : tenue de parade de lien d’esprit paisible"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Traits gelés et empoisonnés"] = {
295601,
},
["[DNT] Ping Statues"] = {
295603,
},
["Obliterate"] = {
295604,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["Tégument de corail d’eau froide"] = {
295610,
},
["Gaz de corail d’eau froide"] = {
295612,
},
["Bourgeon de corail d’eau froide"] = {
295614,
},
["Trait gelé et empoisonné"] = {
295616,
295619,
295731,
},
["Colère des Ailerons-de-sang"] = {
295625,
296415,
},
["Coffre de l’Antre"] = {
295627,
295628,
295629,
295630,
},
["Coffres debug"] = {
295631,
},
["S’équiper du bouclier"] = {
295646,
},
["Périodique - mise à jour de l’aura de zone lors du changement de niveau"] = {
295648,
},
["Porter la ceinture"] = {
295649,
},
["Annuler les cumuls de colère"] = {
295650,
295651,
},
["Incrémenter"] = {
295652,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura de miséricorde"] = {
295654,
295655,
},
["Recevoir la masse"] = {
295656,
},
["Recevoir le bâton magique"] = {
295657,
295659,
},
["Retourner dans la zone"] = {
295660,
},
["Porter le tabard"] = {
295661,
},
["Porter les gants"] = {
295662,
},
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["Choisir 3 armes"] = {
295665,
},
["Vision ardente de N’Zoth"] = {
295666,
300261,
305075,
},
["Recevoir le bâton des Arcanes - délai"] = {
295673,
},
["Recevoir le bâton des Arcanes"] = {
295674,
},
["Création de butin"] = {
295683,
},
["Recevoir la carabine - délai"] = {
295684,
},
["Recevoir la carabine"] = {
295685,
},
["Recevoir la baguette - délai"] = {
295686,
},
["Recevoir la baguette"] = {
295687,
},
["Techniques de soutien"] = {
295688,
},
["Recevoir la hache - délai"] = {
295691,
},
["Recevoir la hache"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["Acier riveté"] = {
295716,
},
["Restriction de voyage par portail"] = {
295721,
},
["Forge débloquée"] = {
295726,
297321,
},
["Pêche en océan comprimé"] = {
295727,
},
["Forge du Cœur"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Porter un coffre"] = {
295730,
296158,
310856,
326780,
326784,
},
["Idole dorée"] = {
295732,
},
["Retrait de lance"] = {
295734,
295735,
404144,
},
["Changement de style de combat"] = {
295739,
},
["Changement de rôle"] = {
295740,
},
["Barrière de vacuité surpuissante"] = {
295746,
300015,
300016,
},
["Énergie nulle"] = {
295747,
295748,
295844,
295845,
295846,
296000,
297384,
298281,
298282,
298284,
467233,
467286,
467287,
467289,
467291,
},
["Barrière de vacuité"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["Rage des récifs"] = {
295752,
467065,
},
["Suivi de quête quotidienne"] = {
295753,
},
["Flamme du purificateur"] = {
295754,
295755,
300707,
316599,
},
["Moteur du progrès perpétuel"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["Moteur de Hâte"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Moteur de Coup critique"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Moteur de Maîtrise"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["Lance d’eau"] = {
295779,
295799,
295808,
430811,
430816,
430820,
432079,
},
["Lancement de l’évènement de duel"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["Inversion"] = {
295791,
304872,
394584,
396011,
1296195,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["Jet d’appât"] = {
295793,
},
["Sang envenimé"] = {
295796,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["Pre-Hide UI"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["Sang envenimé - Dynamisation"] = {
295804,
},
["Sang envenimé - Dépense d’énergie"] = {
295805,
},
["Cancelled Cutscene, Trigger Everything"] = {
295806,
},
["Flaque de nimbus"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Division psychotique"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["Éclairs foudroyants"] = {
295818,
396313,
396659,
396660,
396661,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Impulsion conductrice"] = {
295822,
},
["Post Intro Conversation"] = {
295824,
315773,
318334,
318432,
},
["Arc conducteur"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["Changement de phase - Contrôle de l’Alliance"] = {
295830,
},
["Changement de phase - Contrôle de la Horde"] = {
295832,
},
["Brasero de lumière"] = {
295833,
338707,
338709,
},
["Force vitale condensée"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
302352,
},
["Pointe d’azérite"] = {
295835,
295856,
302555,
},
["Gardien d’Azeroth"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["Exuvie"] = {
295858,
305066,
},
["Vitesse de démolisseur"] = {
295859,
296979,
},
["Ghost Chains (DNT)"] = {
295864,
},
["Armes de démolisseur"] = {
295865,
304865,
},
["Explosif d’azérite"] = {
295867,
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Garde d’escorte"] = {
295876,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["Totem de dissimulation"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["Supprimer Néri"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["Tempête ancienne"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["Saleté de rats !"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["Rayon d’annihilation"] = {
295939,
296043,
303246,
1223740,
1223743,
1223749,
1223750,
1223751,
},
["Leçon du long-voyant"] = {
295948,
},
["Fluide de carapace-luisante"] = {
295949,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["Purification de zone"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["Égide croulante"] = {
295963,
298391,
308204,
},
["Miasme étrange"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["Fantasme protecteur"] = {
295969,
295971,
},
["Expedition Gyrocopter - Exit at Start"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["Écho d’Azeroth"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Sol écrasé"] = {
295985,
295988,
335549,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["Vis à percussion"] = {
295989,
295990,
},
["Puissance chancelante"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Kill Credit: Chum collected"] = {
295996,
},
["Couronne d’obstination"] = {
295997,
308203,
},
["Obstination"] = {
295998,
},
["Aliénation caustique"] = {
295999,
296014,
296015,
},
["Expedition Gyro Copter - Exit at End"] = {
296002,
},
["Bénédiction du Vol draconique rouge"] = {
296008,
297204,
},
["Emprunter le taxi"] = {
296009,
447077,
463681,
463697,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["Invocation de taxi"] = {
296011,
296024,
349039,
},
["Effroi irrépressible"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["Impulsion d’annihilation"] = {
296025,
},
["Temps pluvieux"] = {
296026,
},
["Recharge du cristal"] = {
296027,
},
["Attaque éclair du conquérant"] = {
296033,
296438,
},
["Archonte de justice"] = {
296034,
296441,
},
["Coque de protection"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["Balayage triomphant"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["L’Éternelle Marée montante"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["Fondation de la justice"] = {
296053,
},
["Impulsion noire"] = {
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["Ailes de la justice"] = {
296079,
},
["Détraquée"] = {
296080,
301491,
303540,
463331,
},
["Artifice du temps"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["Balayage rafraîchissant"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["Rupture mentale"] = {
296084,
},
["Apprendre Ambidextrie"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["Résonance : Persévérance du bailli"] = {
296092,
},
["Cosmetic - Nightmare Aura"] = {
296093,
},
["Statu quo"] = {
296094,
299882,
299883,
},
["Rachat d’esprit"] = {
296097,
},
["Invocation d’un esprit torturé"] = {
296099,
},
["Tenue d’Élise Cherchétoile"] = {
296100,
},
["Recevoir le grand bouclier - délai"] = {
296107,
},
["Recevoir le grand bouclier"] = {
296108,
},
["Tas de débris"] = {
296110,
},
["Téléportation vers Mécagone (baie des Bonnes Affaires)"] = {
296111,
},
["Botte lourde usée"] = {
296112,
296113,
},
["Coup de botte"] = {
296114,
},
["Santé mentale en péril"] = {
296115,
},
["Tenue de Reno Jackson"] = {
296116,
},
["Ennemi puissant - Visibilité et conversation"] = {
296117,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["Téléportation vers le port de Zandalar (sous-marin mécagonien)"] = {
296119,
},
["Incantation de nature (omni)"] = {
296121,
420836,
},
["Filet de pêche emmêlé"] = {
296122,
296123,
},
["Renforcement d’émeraude"] = {
296126,
298161,
},
["Résonance : Enveloppement du bailli"] = {
296127,
},
["Balayage tenace"] = {
296129,
},
["Résonance : Maîtrise du bailli"] = {
296132,
},
["Ailes écrasantes"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319486,
319958,
319959,
319960,
344970,
},
["Le Puits d’existence"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["Collecteur de métaux rares"] = {
296137,
},
["Rayon défensif"] = {
296139,
},
["Cœur de sismide"] = {
296140,
347975,
},
["Connaissance de la mortalité"] = {
296141,
},
["Veine d’osménite"] = {
296143,
296144,
296145,
},
["Gisement d’osménite"] = {
296147,
296148,
296149,
},
["Explosion d’évent"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["Lance vengeresse"] = {
296151,
},
["Résonance : Volonté de l’imperator"] = {
296152,
},
["Circle Test"] = {
296153,
},
["Lance véloce"] = {
296156,
},
["Lance surchargée"] = {
296157,
},
["Résonance : Dépit de l’imperator"] = {
296160,
},
["Lance de soins"] = {
296161,
},
["Déracinement d’algues"] = {
296164,
},
["Missile en métal rare 3"] = {
296165,
},
["Temps de recharge du didacticiel de la pierre de foyer"] = {
296166,
},
["Poutre recouverte d’algues"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["Lance d’âme"] = {
296170,
},
["Missile en métal rare 1 (pièces détachées)"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Lancer de baies"] = {
296174,
1249627,
},
["Porter un tonneau (azérite) et s’agenouiller"] = {
296175,
},
["Perturber la barrière"] = {
296176,
},
["Charge de feu"] = {
296177,
445209,
445210,
445211,
445214,
},
["Charge d’évitement"] = {
296179,
},
["Porter de l’azérite et s’agenouiller"] = {
296180,
},
["Charge chatoyante"] = {
296181,
},
["Résonance : Voie du Conquérant"] = {
296183,
},
["Charge sélective"] = {
296185,
},
["Férocité de l’exécuteur"] = {
296186,
},
["Missile en métal rare 1"] = {
296187,
296311,
},
["Porter une pile de bombes et s’agenouiller"] = {
296188,
},
["Scission de vitalité"] = {
296190,
},
["Porter du Kaja’Cola et s’agenouiller"] = {
296191,
},
["Porter un moteur (Horde de Fer) et s’agenouiller"] = {
296194,
},
["Propulseur (sans flammes)"] = {
296196,
},
["Propulseur (flammes uniquement)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Scintillement d’écaille d’ange"] = {
296206,
},
["Graine d’Eonar"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["Essence du Cœur"] = {
296208,
298554,
},
["Robot-factionnaire"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["Déclenchement du robot-factionnaire"] = {
296216,
296444,
},
["Explosion orange"] = {
296222,
},
["Conduit de vitalité"] = {
296223,
296225,
296228,
296229,
296230,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["Suc"] = {
296226,
},
["Conduit de vitalité (inutilisé)"] = {
296231,
},
["Color Hater Attacker Ping"] = {
296236,
},
["L’antichrome attaque le personnage-joueur"] = {
296237,
},
["Décomprimé"] = {
296239,
},
["Impact du chasseur-tueur"] = {
296244,
},
["Rune des tempêtes"] = {
296245,
},
["Récolte de venin"] = {
296246,
408046,
408066,
},
["Tambour (zandalari)"] = {
296248,
},
["Torche des profondeurs"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["Toxine de mordragon"] = {
296254,
296897,
},
["Poussée de L’aide d’un frère"] = {
296256,
},
["Ouverture du royaume de la peur"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["Piratage"] = {
296260,
298693,
304630,
},
["Griffes ensanglantées"] = {
296261,
296263,
385737,
},
["Purifier le totem"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["Breloque à miroir"] = {
296271,
296273,
},
["Frapper le boss"] = {
296272,
},
["Invocation de Pronk"] = {
296274,
},
["Résonance : Polyvalence de l’archonte"] = {
296277,
},
["Téléportation anti-intrus"] = {
296279,
},
["Archonte infini"] = {
296280,
},
["Archonte flamboyant"] = {
296282,
},
["Invocation d’élémentaires corrompus"] = {
296283,
296293,
296312,
},
["Archonte durable"] = {
296284,
},
["Invocation - commande"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Archonte furieux"] = {
296288,
},
["Accumulation de rage"] = {
296289,
},
["Résonance : Vol de l’archonte"] = {
296290,
},
["Étreinte de la justice"] = {
296291,
},
["Brutalisé"] = {
296297,
},
["Charmant chapeau de Murloco"] = {
296301,
296435,
},
["Apprendre Baguettes"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["Débris prismatique"] = {
296307,
},
["Âme prismatique"] = {
296309,
},
["Cellule d’anima pillée"] = {
296316,
},
["Quête de perfection"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Activation du casseur Oméga"] = {
296323,
},
["Vision de perfection"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["Annulation de colère"] = {
296329,
},
["Clarté lunaire"] = {
296334,
296475,
},
["Déclenchement d’aura"] = {
296335,
296352,
},
["Aux aguets"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["Subjuguer l’esprit"] = {
296355,
},
["Hurlement de fureur"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Reconnaissance du palais"] = {
296360,
300994,
303749,
305280,
},
["Subjuguer l’essence"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["Subjuguer l’âme"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["Barre d’énergie - grande bobine Tesla"] = {
296382,
},
["Chargement de la barre d’énergie - grande bobine Tesla"] = {
296384,
},
["Récepteur radio crypté"] = {
296386,
},
["Radio jetable"] = {
296387,
},
["Amélioration électroétourdissante"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["Siphon de portail"] = {
296395,
296402,
296406,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["Âme des tempêtes"] = {
296408,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["Invocation de sir Finley Mrrgglton"] = {
296410,
296411,
},
["Aura de vision double"] = {
296412,
},
["Invocation d’un factionnaire aileron-de-sang"] = {
296416,
},
["Tornade arcanique"] = {
296419,
296421,
304068,
304070,
},
["Micro-propulseur GG-118"] = {
296420,
296426,
},
["Invocation d’un hydromancien aileron-de-sang"] = {
296425,
},
["Explosion arcanique"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["La classe avant tout"] = {
296429,
},
["Invocation d’un crabe"] = {
296431,
361043,
373504,
},
["Faucilles"] = {
296436,
},
["Bain d’acide"] = {
296439,
},
["Longe d’énergie"] = {
296450,
330884,
330894,
},
["Poursuite vorace"] = {
296452,
402914,
403039,
426662,
426663,
},
["Volatilisation"] = {
296454,
341907,
341918,
},
["Piège de vent"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
360156,
1266491,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["Véhicule zinc furtif des Mécanos"] = {
296463,
},
["Relais de renfort"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["Téléportation vers le port de Zuldazar (véhiculé)"] = {
296466,
},
["Interagir (invocation de zinc furtif des Mécanos)"] = {
296467,
},
["Bris de corail"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["Héritage du grand prêtre"] = {
296485,
313892,
},
["Altération géoclimatique stationnaire"] = {
296486,
296574,
},
["Choix ultime"] = {
296493,
},
["Héritage de Lame-de-l’ombre"] = {
296499,
313836,
},
["Héritage du généralissime"] = {
296502,
313843,
},
["Héritage du seigneur de bataille"] = {
296503,
313857,
},
["Héritage du tueur"] = {
296504,
313821,
},
["Héritage du seigneur de la mort"] = {
296507,
313850,
},
["Bestiole grouillante"] = {
296510,
},
["Bobine Tesla"] = {
296511,
305038,
305040,
305041,
454912,
},
["Super bombe 9000"] = {
296513,
},
["Brèche mentale"] = {
296515,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["Durée de la batterie du robot de condamnation de zone"] = {
296517,
},
["Griffes avides"] = {
296525,
296593,
},
["Attaque de Harpies"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["Attaque de Harpies - téléportation"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["Réduction de points de vie"] = {
296531,
},
["Explosion - A.T.O.M.I.Q. Mod. II"] = {
296533,
296541,
304719,
},
["Excroissance de corail"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["Poison de spiraline"] = {
296539,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["Poing des flots"] = {
296546,
296566,
},
["Armure en coquillage conique"] = {
296547,
},
["Imp Despawn"] = {
296557,
},
["Énergie statique tenace"] = {
296560,
},
["Corruption du sol"] = {
296561,
},
["Bouclier de puissance"] = {
296571,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Summon Rejuv Power Up"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Summon Berserking Power Up"] = {
296584,
},
["Summon Speed Power Up"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Prêt à partir"] = {
296590,
},
["Summon Haste Power Up"] = {
296591,
},
["Summon Defense Power Up"] = {
296592,
},
["Requin-baleine express"] = {
296594,
305379,
},
["ARGOS-371"] = {
296595,
296597,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["Tambour (Hobgobelin)"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
297205,
303386,
313503,
},
["Purification des éclats"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Apparition de Gral"] = {
296621,
},
["Crochet pélagique"] = {
296623,
},
["[DNT] Ping Device"] = {
296628,
},
["Téléportation vers Mécagone (sous-marin de la Horde)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["Assemblage"] = {
296635,
298060,
299619,
307281,
315738,
323564,
358278,
359607,
359716,
360521,
366956,
370297,
370298,
370299,
401085,
405896,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Destroying Statue Credit"] = {
296638,
},
["Extraction de liane"] = {
296639,
371037,
},
["Projectile en pierre runique"] = {
296640,
},
["Rayon de flagellant"] = {
296642,
413987,
429600,
441534,
},
["Projection de flagellant"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Déploiement de robot de condamnation de zone"] = {
296645,
302167,
304805,
304859,
304861,
},
["Flottabilité"] = {
296648,
},
["Contrôle de guetteur"] = {
296649,
296652,
},
["Amélioration (rapide)"] = {
296655,
},
["Amélioration (lente)"] = {
296656,
},
["Interagir (utiliser le réacteur dorsal pour gagner la plage)"] = {
296657,
297451,
},
["Propulseur (avec flammes)"] = {
296658,
},
["Annulation : Propulseur (avec flammes)"] = {
296659,
},
["Vague ondulante"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["Balance"] = {
296665,
},
["Barre de mouvement"] = {
296666,
},
["Vers la Loi"] = {
296667,
},
["Appendice en maraude"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["Téléportation vers le Maelström"] = {
296681,
},
["Téléportation hors du Maelström"] = {
296682,
},
["Résonance : Pas fracassant"] = {
296683,
},
["Jugement ardent"] = {
296684,
},
["Propulseur (avec flammes - lancé depuis un véhicule)"] = {
296685,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interagir (utiliser le réacteur dorsal pour gagner le sous-marin)"] = {
296690,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["Secousse retentissante"] = {
296698,
},
["Fureur des vents"] = {
296701,
304098,
400460,
},
["Conflagration sacrée"] = {
296702,
},
["Séparation des pouvoirs"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Interaction (invocation de disque du gardien)"] = {
296720,
},
["Disque du gardien"] = {
296721,
},
["Conduire le véhicule - disque du gardien"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Frappe des balanes"] = {
296725,
},
["Corail tranchant"] = {
296726,
296752,
302534,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Éruption venimeuse"] = {
296729,
296732,
1294656,
1294965,
1294968,
1294997,
},
["Téléportation : sommet de la flèche"] = {
296730,
297103,
},
["Système de défense de la bobine Tesla"] = {
296731,
},
["Soigner le géomancien"] = {
296749,
},
["Démontage du poisson"] = {
296750,
},
["Transcender les limites"] = {
296755,
},
["Briseur de santé mentale"] = {
296756,
},
["Amélioration d’objet"] = {
296758,
297032,
301701,
301772,
306008,
306011,
306012,
},
["Faucon solegrâce"] = {
296759,
},
["Canalisation du Cœur"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Balance of Power"] = {
296767,
296768,
},
["Tentacules lestés"] = {
296769,
296854,
296857,
296873,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
305261,
305262,
},
["Lancer CTR : réjouissances de Magni"] = {
296773,
296775,
},
["Conduit arcanique"] = {
296774,
297938,
301647,
301648,
},
["Courroux du roi-soleil"] = {
296778,
321866,
},
["Élu du roi-soleil"] = {
296779,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mécacycle modèle W"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Fers à monture gonflables"] = {
296790,
296863,
299971,
301413,
},
["Faveur de Chi Ji"] = {
296793,
299726,
},
["Flamme de l’espoir"] = {
296794,
426958,
429604,
429633,
436975,
},
["Équilibre de la puissance"] = {
296795,
296797,
1287063,
1287075,
1287076,
1287096,
1290872,
1290936,
1293956,
1293957,
1293967,
1294229,
1294230,
1294283,
1294284,
},
["File d’attente"] = {
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["Folie : Peur du noir"] = {
296798,
},
["Regard des zélés"] = {
296799,
},
["Module de piège A.T.O.M.I.Q."] = {
296801,
296803,
},
["Invocation de Chi Ji"] = {
296802,
},
["Étendard de bataille de Ramkahen"] = {
296804,
296806,
296808,
},
["Toxines territoriales"] = {
296807,
296812,
296836,
296853,
},
["Folie : Peur de la mort"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Bénédiction de la Grue"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["Invocation de Niuzao"] = {
296818,
296819,
296820,
},
["Freinage d’urgence"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["Menace périodique"] = {
296831,
},
["Suicide instantané"] = {
296832,
326096,
455323,
1253906,
1255709,
},
["Dogme obsessionnel"] = {
296833,
296834,
},
["Âme-morte"] = {
296835,
1251828,
1251833,
},
["Caparaçon confortable de chevaucheur"] = {
296837,
299293,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Équipement réparé"] = {
296845,
},
["Aura oppressante"] = {
296846,
296847,
},
["Verdict radical"] = {
296850,
296851,
296852,
1246488,
},
["Vitesse maximum"] = {
296855,
},
["Lecture du texte"] = {
296862,
},
["Planque de Gazleu"] = {
296867,
},
["Croissance accélérée"] = {
296868,
369920,
},
["Kill Credit - Brake"] = {
296869,
},
["Explosion démesurée"] = {
296870,
},
["Stase du Crépuscule"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["Invocation de Skaggit"] = {
296878,
296917,
299857,
},
["Invocation de Jack le Marteau"] = {
296879,
297554,
299859,
},
["Invocation d’ingénieur des Mécanos 1"] = {
296880,
},
["Invocation d’ingénieur des Mécanos 2"] = {
296881,
},
["Invocation d’ingénieur des Mécanos 3"] = {
296882,
},
["Entrée dans la chambre forte"] = {
296883,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Déchaînement de puissance"] = {
296894,
302465,
349918,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["Au bord de la folie"] = {
296921,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["Ouverture des chambres de croissance"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["Poudre aux yeux A.T.O.M.I.Q."] = {
296925,
296927,
296928,
},
["Arc d’azérite"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["Hologramme matérialisé"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["Arcana latent"] = {
296962,
296971,
305190,
},
["Encre conductrice"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["Renforcement de la forge"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Warning"] = {
296969,
},
["Malmener l’âme"] = {
296978,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["Jouet"] = {
296982,
296989,
},
["Création de jouet"] = {
296984,
},
["Jouet dans la gueule"] = {
296985,
300563,
},
["Invocation de jouet"] = {
296986,
},
["Disparition (tous)"] = {
296987,
445908,
},
["Saisie de jouet"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["À la recherche de civils"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["Téléportation vers Silithus"] = {
297010,
297269,
297270,
301590,
301591,
316727,
321713,
321714,
460271,
},
["Aller ailleurs"] = {
297011,
},
["Dévasté"] = {
297012,
313985,
},
["Ancrage dans la réalité"] = {
297013,
1224413,
1224417,
1225521,
1225522,
},
["Cri du Père de la meute"] = {
297016,
},
["Chaîne de souffrance brisée"] = {
297022,
},
["Chaîne de souffrance"] = {
297023,
297036,
297038,
297104,
305188,
},
["Écho d’âme"] = {
297024,
297025,
297026,
297028,
297031,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["Orbe de mort"] = {
297041,
297046,
297047,
297111,
},
["Formidable Étancheur de Soif et Terrasseur d’Inanition Normalisé"] = {
297048,
297105,
297106,
297107,
},
["Invocation de tourmentins"] = {
297049,
297052,
297062,
304193,
389877,
},
["Sceau ancien"] = {
297051,
297114,
297115,
297305,
300822,
300825,
300826,
389170,
389438,
389442,
},
["Marque d’ombre"] = {
297054,
297146,
297148,
310024,
310025,
319304,
319305,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Statue en ivoire"] = {
297060,
},
["Œil de Theras"] = {
297061,
},
["Élixir de Slen"] = {
297067,
},
["Créer un schéma de noyau d’énergie"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["Répression des faibles"] = {
297072,
297073,
297076,
},
["Kakavia parfumée"] = {
297074,
297075,
297077,
},
["« Big Mec » de Méca-Nodal"] = {
297078,
297079,
297080,
},
["Tielle de pomme de terre"] = {
297081,
297082,
297083,
},
["Rissole frite des abysses"] = {
297084,
297085,
297086,
},
["Biltong"] = {
297087,
297088,
297089,
},
["Parachute de selle"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["Sang de l’ennemi"] = {
297108,
297120,
297122,
297969,
297970,
297971,
298182,
298183,
298273,
298277,
299039,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["Tremblement d’écran auto"] = {
297110,
368230,
1275674,
1304446,
},
["Sceau de puissance"] = {
297113,
297306,
299178,
300551,
300828,
300829,
385450,
},
["Gain de puissance"] = {
297121,
298031,
305475,
309606,
310179,
319016,
319311,
353701,
386219,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["Frénésie vengeresse"] = {
297131,
297138,
},
["Contre-mesure défensive"] = {
297133,
299428,
300996,
303941,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["Spectateur"] = {
297145,
299996,
299998,
299999,
300000,
},
["Maculé de sang"] = {
297147,
297162,
297168,
297177,
297178,
298274,
298275,
},
["Appel de la Mère de la meute"] = {
297149,
297151,
},
["Renforcement des lumières"] = {
297150,
},
["Frappe de l’oubli"] = {
297153,
},
["Charme abandonné"] = {
297154,
},
["Baguette du Vide"] = {
297155,
},
["Dériveur de la Décharge"] = {
297157,
},
["Bêtes des profondeurs"] = {
297158,
},
["Fenêtre de construction : foreuse 3"] = {
297167,
},
["Effet de transition entre étages"] = {
297170,
},
["Lancer d’échantillon"] = {
297171,
},
["Aliénation imminente"] = {
297173,
},
["Orbe d’inversion"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["Esprit égaré"] = {
297176,
302896,
316864,
316865,
319927,
322092,
337068,
474309,
},
["Donner des pièces détachées (25) - foreuse 3"] = {
297179,
},
["Gifle humide"] = {
297194,
430149,
},
["Flamme émeraude"] = {
297195,
},
["Cortège royal"] = {
297196,
},
["Serveuse"] = {
297197,
},
["Azérite apparente"] = {
297201,
297203,
297206,
},
["Incinération instable"] = {
297202,
297213,
297245,
313271,
},
["Lier les infidèles"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["Collecte d’esprit"] = {
297209,
},
["Invocation d’un élémentaire du Vide inférieur"] = {
297215,
},
["Donner une cellule énergétique (1) - foreuse 3"] = {
297216,
},
["Puissance favorisée"] = {
297217,
},
["Magie favorisée"] = {
297218,
},
["Esprit collecté"] = {
297219,
},
["Éclair distordu"] = {
297220,
},
["Fuite de gaz"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Baiser ténébreux"] = {
297236,
297268,
297271,
},
["Totem de faim sans fin"] = {
297237,
},
["Corail régénératif"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Esprit restauré"] = {
297241,
305074,
313478,
},
["Coup de corne"] = {
297242,
297418,
375058,
393820,
},
["Gaz résiduel"] = {
297244,
297252,
},
["Esprit égaré collecté"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Visage d’esprit égaré"] = {
297258,
297260,
},
["Abjuration aquatique"] = {
297267,
},
["Fluide luminescent"] = {
297273,
},
["Invocation de fluide luminescent"] = {
297274,
},
["Rituel d’Alexstrasza"] = {
297275,
},
["Rituel de Merithra"] = {
297276,
},
["Rituel de Kalecgos"] = {
297277,
},
["Rituel de Corne-d’Ebène"] = {
297278,
},
["Annuler l’aura de rituel"] = {
297279,
},
["Powen libéré"] = {
297280,
},
["Rituel de Chromie"] = {
297281,
},
["Algue collante"] = {
297282,
},
["Secoue le poil"] = {
297284,
},
["Appel du drake noir"] = {
297285,
},
["Protocole d’évacuation"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["Harmonisation de la forge"] = {
297289,
},
["Champ de vision d’esprit égaré"] = {
297291,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["Invocation de gardien - Rupert"] = {
297296,
298935,
},
["Invocation de gardien - Brok"] = {
297297,
297298,
},
["Trait désaltérant"] = {
297303,
},
["Corruption des marées"] = {
297307,
},
["Vol de vitalité"] = {
297310,
1301641,
1301644,
},
["Rafale du Vide"] = {
297315,
},
["Push Conversation"] = {
297317,
},
["Excès de zèle"] = {
297319,
297320,
297323,
},
["Onde violente"] = {
297325,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["Invocation de factionnaires"] = {
297331,
},
["Brasier huileux"] = {
297339,
},
["Lancer de pierre immense"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Aura de niveau 6"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Aura de niveau 7"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Aura de niveau 8"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Aura de niveau 9"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Aura de niveau 10"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Aura de niveau 11"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Aura de niveau 12"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Aura de niveau 13"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Aura de niveau 14"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Aura de niveau 15"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Aura de niveau 16"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["Aura de niveau 17"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Aura de niveau 18"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Aura de niveau 19"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Aura de niveau 20"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Aura de niveau 21"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Aura de niveau 22"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Aura de niveau 23"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Aura de niveau 24"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Aura de niveau 25"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["Anima de vie et de mort"] = {
297365,
298286,
298287,
298288,
},
["Aura de niveau 26"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Aura de niveau 27"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Aura de niveau 28"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Aura de niveau 29"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Aura de niveau 30"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Revers de fortune"] = {
297371,
339495,
339498,
},
["Revers de fortune supérieur"] = {
297372,
},
["En formation"] = {
297373,
297377,
298022,
298050,
303123,
303179,
303180,
303182,
303188,
303199,
303203,
303227,
303245,
303247,
325073,
325443,
348392,
408811,
408813,
408838,
},
["Imprégnation de la forge du Cœur"] = {
297374,
},
["Esprit de préservation"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["Fortune déterminée"] = {
297376,
},
["Breuvage désaltérant"] = {
297379,
298012,
303241,
},
["Invocation de couvée"] = {
297381,
297400,
420028,
1307133,
1307135,
},
["Rompre les rangs"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["Mis en place initiale du sceau"] = {
297386,
},
["Esprit lâché"] = {
297387,
},
["Flaque de graisse"] = {
297389,
},
["Dans la vision"] = {
297394,
297408,
307783,
},
["Repoussement et mort des Troggs"] = {
297395,
},
["Lancer de grenades sauvage"] = {
297399,
297401,
298874,
298875,
},
["Brûlatiseur 5000"] = {
297405,
},
["Esprit dévoué"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["Clés des entraves"] = {
297413,
},
["Refus de formation"] = {
297419,
},
["Fureur de Torcali"] = {
297420,
297422,
},
["Électrocution de Trogg"] = {
297424,
},
["Vision de Hurlevent"] = {
297427,
},
["Nager"] = {
297428,
},
["Javelot de Suramar"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Choix des sorts de Corsandre"] = {
297437,
},
["Conque - visuel"] = {
297438,
},
["Conque - sans visuel"] = {
297439,
304380,
},
["Cosmetic - Fence Aura"] = {
297441,
},
["Brochette d’appât"] = {
297445,
},
["Essence de souffle du dragon"] = {
297446,
},
["Crocs sanglants"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
429852,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["À pointes"] = {
297454,
},
["Coup de nageoire"] = {
297456,
297459,
},
["[DNT] Despawn All"] = {
297462,
},
["Soudeuse par points"] = {
297463,
297467,
},
["Propulseur (avec flammes + animations - Hobgobelin)"] = {
297464,
},
["Attaquez-les !"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Aura de niveau 1"] = {
297469,
297501,
297599,
297629,
297661,
},
["Aura de niveau 2"] = {
297470,
297503,
297600,
297630,
297669,
},
["Aura de niveau 3"] = {
297471,
297504,
297601,
297631,
297670,
},
["Aura de niveau 4"] = {
297472,
297505,
297602,
297632,
297671,
},
["Aura de niveau 5"] = {
297473,
297506,
297603,
297633,
297674,
},
["Nelu trouvée"] = {
297502,
},
["Délicieuse saucisse"] = {
297517,
},
["Prince Erazmin trouvé"] = {
297518,
298190,
},
["Flammes intenses"] = {
297537,
297539,
390530,
458775,
458778,
},
["Poison corrodant"] = {
297538,
},
["Baguette du roi-tonnerre"] = {
297545,
},
["Mort du héraut"] = {
297549,
},
["Powen trouvé"] = {
297550,
},
["Sandel trouvé"] = {
297552,
},
["Invocation de Riquette"] = {
297553,
},
["Récupération de venin"] = {
297559,
},
["Petit de Torcali"] = {
297560,
},
["Conque d’extérieur cachée"] = {
297561,
},
["Manger une saucisse"] = {
297563,
297963,
303240,
},
["Peine ajournée"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Ring of Hostility"] = {
297568,
},
["Ethereal Transmorpher"] = {
297571,
},
["Besogne de Murloc"] = {
297573,
},
["Défense de sismide"] = {
297576,
297577,
297579,
300318,
},
["État Mécagnome"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["Obéissez ou souffrez"] = {
297585,
303124,
},
["Arsenal d’azérite"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Portrait de l’unité d’escorte"] = {
297589,
},
["Totem d’ambre"] = {
297590,
},
["Ping Stolen Tech"] = {
297596,
297597,
},
["Isolez-vous"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
[" Tout petit pincement"] = {
297662,
},
["Pincement broyeur"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["Barre d’énergie de violent coup chargé"] = {
297689,
297701,
},
["A apporté sa contribution à la plateforme de lancement"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Donner des devises (20) - plateforme de lancement 1"] = {
297704,
},
["Fenêtre de construction : plateforme de lancement 1"] = {
297705,
},
["Donner des devises (20) - plateforme de lancement 2"] = {
297707,
},
["Donner des devises (20) - plateforme de lancement 3"] = {
297708,
},
["Donner des devises (20) - plateforme de lancement 4"] = {
297709,
},
["Donner des devises (20) - plateforme de lancement 5"] = {
297710,
},
["Donner des devises (20) - plateforme de lancement 6"] = {
297711,
},
["Donner des devises (20) - plateforme de lancement 7"] = {
297712,
},
["Fenêtre de construction : plateforme de lancement 2"] = {
297714,
},
["Fenêtre de construction : plateforme de lancement 3"] = {
297715,
},
["Fenêtre de construction : plateforme de lancement 4"] = {
297716,
},
["Fenêtre de construction : plateforme de lancement 5"] = {
297717,
},
["Fenêtre de construction : plateforme de lancement 6"] = {
297718,
},
["Fenêtre de construction : plateforme de lancement 7"] = {
297719,
},
["Menottes du subjugateur"] = {
297721,
297722,
},
["Coup de pince"] = {
297728,
298945,
314325,
314866,
316830,
316831,
444377,
445819,
1227499,
},
["Plaques de sabots de pas léger"] = {
297729,
299712,
301412,
},
["Fusée d’appoint de Mécarouille"] = {
297735,
1299345,
},
["Trotteurs aquatiques des Hameçonneurs"] = {
297744,
297871,
299583,
},
["Appel de Kritch"] = {
297802,
},
["Étouffe"] = {
297806,
298037,
},
["Geyser du Vide"] = {
297819,
},
["Substance visqueuse toxique"] = {
297821,
297913,
298223,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["Choc à ressort"] = {
297825,
297826,
},
["Étincelle puissante"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["Outils de voleur enchantés"] = {
297833,
},
["Vague toxique"] = {
297834,
},
["Confluence"] = {
297835,
},
["Nettoyage de chair"] = {
297837,
297839,
388952,
388953,
},
["Confrontation de la Folie"] = {
297838,
},
["En phase avec le Vide"] = {
297840,
},
["Supplication"] = {
297842,
297848,
303166,
},
["Confronter la Folie"] = {
297845,
},
["Invocation de P.O.G.O."] = {
297847,
},
["Crystallum orbis"] = {
297849,
},
["Tir de ferraille en fusion"] = {
297853,
297855,
},
["Invocation de recycleur"] = {
297856,
},
["Décharge de ferraille"] = {
297858,
469900,
469901,
},
["Boumeur de Fourbidubas"] = {
297860,
297974,
},
["Cercle pointillé"] = {
297864,
297865,
},
["Attrapez-moi !"] = {
297867,
297881,
},
["Invocation de sup3r-bobine"] = {
297870,
},
["Prêt à attraper"] = {
297874,
},
["Greffe de Mobius"] = {
297876,
297877,
297878,
298838,
},
["Invocation de bêtes de chair"] = {
297879,
},
["Énergie effervescente"] = {
297882,
297883,
297899,
},
["Aura de phase de route"] = {
297888,
},
["Dressage de petit"] = {
297889,
},
["Rejet d’éponge"] = {
297894,
},
["Cœur maudit"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["Pulvérisateur assainissant"] = {
297901,
297904,
298133,
},
["Final Decree Visual"] = {
297905,
},
["Naga caché"] = {
297906,
},
["Assister à l’attaque"] = {
297908,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["Souvenir val’kyr"] = {
297921,
},
["Barrière de balanes"] = {
297923,
},
["Vue"] = {
297933,
},
["Désir éperdu"] = {
297934,
304260,
},
["Souvenirs douloureux"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["Saturation du Vide"] = {
297939,
},
["Harpon prêt"] = {
297940,
},
["Dérivateur électronique à distance"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["Sortie du personnage-joueur du donjon"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["Allié transporté"] = {
297950,
},
["Lancer punitif"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Annuler Substance visqueuse toxique"] = {
297954,
},
["Invocation de décrets"] = {
297960,
},
["Infestation de folie"] = {
297962,
},
["Dévorer les armes d’Obléron"] = {
297966,
},
["Invocation d’escorte kyriane"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["Baguette de délugion"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["Jauge de suffocation"] = {
297980,
303051,
303232,
},
["Décret : Dernier mot"] = {
297984,
},
["Dévoreur d’Obléron"] = {
297988,
},
["Accord de Hâte"] = {
297989,
297994,
298016,
},
["Fracas dévastateur"] = {
297990,
297992,
397515,
397534,
408109,
408967,
},
["Accord de Polyvalence"] = {
297991,
297993,
297999,
},
["Accord de Maîtrise"] = {
297995,
298001,
298002,
},
["Position du personnage-joueur"] = {
297996,
297997,
},
["Ping Rupert and Brok"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Évacuation des huiles usées de la ville de Mécagone"] = {
298007,
},
["Accord de Coup critique"] = {
298009,
298010,
298011,
},
["Trait algide"] = {
298014,
},
["Ping Passenger 1"] = {
298019,
322439,
},
["Annulation de l’incantation du siège 3"] = {
298023,
},
["Ping Passenger 3"] = {
298024,
},
["Cogne-proie"] = {
298026,
},
["Voile de la reine"] = {
298030,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["Toucher des abysses"] = {
298033,
299243,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Verrou tellurique des arcanes"] = {
298047,
298565,
298654,
298657,
298659,
},
["Verrou runique des arcanes"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["Gain de niveau"] = {
298051,
341545,
463622,
1293923,
1298939,
1319504,
1319506,
1333369,
1333371,
1333376,
},
["Giclée"] = {
298054,
298055,
298056,
298057,
},
["Téléportation vers le dernier étage"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["Projection holographique"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Pierre de foyer à numérisation holographique"] = {
298068,
299411,
},
["Puissance resplendissante"] = {
298072,
},
["Ichor suintant"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Rayon chaotique"] = {
298079,
},
["Invocation de Shaw"] = {
298089,
},
["Aura de sécurité cachée pour En formation"] = {
298090,
},
["Annulation du maintien d’invocations"] = {
298091,
305506,
305921,
},
["Nouvelle assiette"] = {
298096,
298129,
303242,
},
["Coup de robot-ferrailleur"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Lutte anti-incendie"] = {
298101,
298118,
},
["Entaille ombreuse"] = {
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["Bunny Kill"] = {
298108,
},
["Enduit benthique"] = {
298109,
},
["Javelot"] = {
298110,
298113,
298114,
},
["Orbe des flots"] = {
298111,
298115,
298116,
},
["Orbes de foudre"] = {
298119,
298120,
298121,
298132,
},
["Recouvert de substance visqueuse"] = {
298124,
298125,
298259,
303530,
},
["Auto-téléportation substance visqueuse"] = {
298126,
},
["Couverture du robot à substance visqueuse"] = {
298127,
},
["Aura de Traits gelés et empoisonnés"] = {
298128,
},
["Système de transmission protocolaire"] = {
298134,
},
["Poulet-fusée de secours"] = {
298136,
299099,
374206,
374207,
},
["Coffre de combat"] = {
298137,
437770,
437771,
437772,
},
["Insigne de la Résistance de Mécarouille"] = {
298138,
298151,
420222,
},
["Réquisitions de Mécarouille"] = {
298140,
},
["Routine : optimisation"] = {
298141,
299464,
306242,
},
["Zin’anthide"] = {
298142,
298143,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Potion de bataille d’Agilité excellente"] = {
298146,
298729,
298730,
298731,
},
["Potion de bataille d’Intelligence excellente"] = {
298152,
298741,
298742,
298743,
},
["Potion de bataille d’Endurance excellente"] = {
298153,
298747,
298748,
298749,
},
["Potion de bataille de Force excellente"] = {
298154,
298750,
298751,
298752,
},
["Potion peau-d’acier excellente"] = {
298155,
298734,
298735,
298736,
},
["Piqûre insensibilisante"] = {
298156,
},
["Potion de reconstitution"] = {
298157,
298737,
298738,
298740,
},
["Fuites d’énergie"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["Paralysie pétrifiante"] = {
298164,
},
["Annulation du renforcement partiel d’émeraude"] = {
298165,
},
["Brûlure soudaine"] = {
298571,
299085,
},
["Annulation du renforcement total d’émeraude"] = {
298166,
},
["Égide des profondeurs"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["Dispositif d’écho explosif"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["Conversation : troupes de Nagas"] = {
298177,
},
["Données d’écho explosif"] = {
298179,
298203,
},
["Sup3r module : P.O.G.O."] = {
298188,
298255,
},
["Sup3r module : sup3r-bobine"] = {
298189,
298257,
},
["Sup3r module : recycleur"] = {
298191,
298256,
},
["Inébranlable"] = {
298193,
298197,
298204,
298351,
298352,
299274,
299277,
431885,
},
["Zone de combat"] = {
298194,
298195,
354030,
},
["Inversion mentale"] = {
298201,
},
["Ruée de Murlocs !"] = {
298206,
},
["Protocole de transfert"] = {
298208,
},
["Jet de venin"] = {
298209,
331842,
},
["Compression de venin"] = {
298210,
},
["Couvert de cartes"] = {
298211,
},
["Trait de vase"] = {
298212,
338011,
339925,
},
["Un ami géant"] = {
298217,
298361,
},
["Greffier du verdict"] = {
298218,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["Potion de proximité renforcée"] = {
298225,
298726,
298727,
298728,
},
["Effet de gel de la vision"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["Invocation de l’amiral Garrick"] = {
298233,
},
["Invocation de gardien - Cork"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["Départ de géant"] = {
298237,
303827,
},
["Interagir (invocation de Symétrie)"] = {
298239,
},
["Déguisement d'ogre"] = {
298241,
},
["Fluide d’incubation"] = {
298242,
298306,
298314,
},
["Raid sans talent"] = {
298243,
},
["Monture Symétrie"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["Améliorez !"] = {
298253,
},
["Terre apaisée"] = {
298254,
},
["Porte un cube de déchets"] = {
298258,
310961,
},
["Décret : Peine ajournée"] = {
298260,
},
["Décret : En formation"] = {
298261,
},
["Décret : Isolez-vous"] = {
298262,
},
["Décret : Obéissez ou souffrez"] = {
298263,
},
["Immunité à la substance visqueuse toxique"] = {
298264,
},
["Rêves lucides"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
},
["Pierre immense"] = {
298272,
},
["Trident prêt"] = {
298276,
},
["Disqualifié"] = {
298293,
326160,
328807,
},
["Lien de la Pierre-des-Marées"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Retour auprès d’Aqualyse"] = {
298308,
},
["Cancel Auras"] = {
298313,
298315,
305604,
330759,
347989,
},
["Potion de détermination inflexible"] = {
298317,
298744,
298745,
298746,
},
["Lance chargée"] = {
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["KRISPYR"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["Limon bioluminescent"] = {
298336,
},
["Écraser le robot"] = {
298345,
},
["Marée explosive"] = {
298356,
},
["Souvenir des rêves lucides"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["Lumière bioluminescente"] = {
298358,
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["Chevaucher un géant"] = {
298362,
},
["Lancer de carapace"] = {
298364,
},
["Impact spirituel"] = {
298366,
},
["Mollie"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["Ajouter l’affixe Revenant à la clé mythique"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Sombre indulgence"] = {
298394,
372972,
},
["Invocation du prince Erazmin"] = {
298395,
},
["Mise en garde : Exécution des décrets"] = {
298401,
},
["Avertir les personnages-joueurs de la poussée de fanatisme"] = {
298402,
},
["Arrivée des renforts"] = {
298403,
},
["Force téméraire"] = {
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Pouvoir de l’essence"] = {
298423,
},
["Œuf écrasé"] = {
298426,
367459,
},
["Sève vivante"] = {
298429,
302659,
},
["Projection amniotique"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["Illumination de machiniste"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["Barre d’énergie de la vague toxique"] = {
298432,
298434,
},
["Restauration océanique"] = {
298437,
298438,
298512,
298515,
300786,
},
["Multiplicateur de force"] = {
298439,
298440,
300690,
300691,
300788,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Protégé par Gazleu"] = {
298451,
},
["La Force libérée"] = {
298452,
298453,
298455,
298456,
298457,
299321,
299322,
299323,
299324,
299376,
299378,
},
["Protégé par le maître-bricoleur Suprétincelle"] = {
298454,
},
["Frappe aérienne de Gazleu"] = {
298460,
},
["Bombe de peinture - orange"] = {
298469,
},
["[DNT] Arcane State"] = {
298470,
},
["Bombe de peinture - bleue"] = {
298471,
},
["Apparitions de jeune sondefiel"] = {
298472,
},
["Descente de chute d’eau"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["Casque trogg 2"] = {
298478,
300625,
},
["Arme miteuse de Trogg 1"] = {
298479,
},
["Arme miteuse de Trogg 2"] = {
298480,
},
["Arme miteuse de Trogg 3"] = {
298481,
},
["Casque trogg 3"] = {
298482,
},
["Impact de lancer de déchets (MDE)"] = {
298483,
},
["Frappe aérienne de Suprétincelle"] = {
298487,
},
["Invocation de Genn"] = {
298489,
302562,
302563,
},
["Invocation maintenue : assaut - Pierre-des-Marées"] = {
298492,
},
["Repérer un sceau ancien"] = {
298496,
},
["Pierre-des-Marées en sécurité"] = {
298500,
303750,
},
["Destruction de catapulte"] = {
298501,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Eternal Exhaustion"] = {
298508,
298509,
},
["Toxine mentale aqiri"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["Faveur du Vol bleu"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["Biodégradation"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["Chef d’essaim"] = {
298532,
},
["Pour l’Essaim !"] = {
298533,
},
["Transform: Kalecgos"] = {
298537,
},
["Drain de sceau ancien"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["Ennemis vaincus"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["Incubateur immense"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["Étreinte du dragon"] = {
298556,
},
["Réverbérations rémanentes"] = {
298561,
},
["Fissure cassante"] = {
298562,
},
["Tremblements violents"] = {
298563,
},
["Puissance du Pourfendeur"] = {
298564,
298568,
},
["Énergiser le sceau ancien"] = {
298567,
},
["Âme drainée"] = {
298569,
335550,
339251,
},
["Arme miteuse de Trogg 4"] = {
298570,
},
["Tempête tectonique"] = {
298572,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["Résonance terrestre"] = {
298576,
298578,
},
["Drain de sceau"] = {
298577,
},
["Achever l’excavation"] = {
298579,
},
["Ébranler les fondations"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Repoussement"] = {
298584,
298585,
371298,
371347,
376615,
382813,
384828,
384904,
386547,
387579,
387580,
387648,
393341,
396876,
397245,
397246,
397247,
398110,
412066,
421815,
427093,
429797,
431278,
433510,
435265,
435286,
435291,
435292,
435294,
435296,
435297,
435298,
439920,
463778,
465855,
465857,
1213773,
1213818,
1216092,
1217627,
1226804,
1252434,
1255377,
1256558,
1257615,
1260080,
1264165,
1266558,
1277453,
1287667,
1287986,
1293601,
1319824,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Heurt totémique"] = {
298590,
},
["Dard luminescent"] = {
298594,
298595,
305337,
305404,
},
["Regard de Zharessa"] = {
298599,
299413,
},
["Le Creuset des flammes"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["Aura électrique"] = {
298612,
},
["Rune de Vantus : commandant abyssal Sivara"] = {
298622,
298629,
},
["Rune de Vantus : Palais Éternel"] = {
298625,
298639,
298647,
298648,
},
["Rune de Vantus : Radiance d’Azshara"] = {
298631,
298640,
},
["Rune de Vantus : béhémoth des flots noirs"] = {
298632,
298642,
},
["Rune de Vantus : dame Corsandre"] = {
298633,
298643,
},
["Rune de Vantus : Orgozoa"] = {
298635,
298644,
},
["Rune de Vantus : cour de la reine"] = {
298636,
298645,
},
["Rune de Vantus : Za’qul, héraut de Ny’alotha"] = {
298637,
298646,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Marée revitalisante"] = {
298641,
305451,
},
["Bassin corrompu"] = {
298649,
},
["Terrain instable"] = {
298650,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["Redirection de l’énergie"] = {
298655,
},
["Position défensive"] = {
298670,
420508,
1235831,
},
["Pièces détachées gratuites"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["Création de crabe"] = {
298684,
},
["Harmonie thermique"] = {
298685,
},
["Absorption de fluides"] = {
298689,
},
["Chaînes de servitude"] = {
298691,
298701,
298704,
298770,
},
["Bénédiction d’Ahune"] = {
298692,
},
["Zap de porte-bobine"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["Élémentaire corrompu"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["Détecteur de métaux"] = {
298700,
},
["Générateur de sillage"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["Chasseur-tueur vaincu"] = {
298709,
},
["Système d’oxygénation auxiliaire"] = {
298710,
},
["Prêt avec seau"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["Méga zap"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["Beuglement vivifiant"] = {
298719,
},
["[DNT] Skeleton Break"] = {
298720,
},
["Poudre du Crépuscule"] = {
298721,
},
["Enchantement des marées"] = {
298722,
},
["Mise à jour des interactions du personnage-joueur après 1 s"] = {
298724,
},
["Invocation de Theronar"] = {
298733,
},
["Dragon attaqué"] = {
298753,
},
["Attaque de dragon"] = {
298755,
},
["Surcharge sismique"] = {
298765,
},
["Invocation d’ennemi"] = {
298766,
301790,
},
["Les montagnes tomberont"] = {
298767,
381726,
},
["Piétinement de domination"] = {
298774,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Target Dummy"] = {
298784,
},
["Sceau d’azérite"] = {
298785,
298802,
298805,
},
["Orbes arcaniques"] = {
298787,
385971,
385974,
386544,
387691,
396817,
},
["Fantasme astral"] = {
298789,
},
["Lancer le seau"] = {
298791,
313251,
313252,
},
["Opale sombre polyvalente"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["Spinelle des sables rapide"] = {
298796,
},
["Bluet de mer magistral"] = {
298797,
},
["Lazulite de lave mortelle"] = {
298798,
},
["Œil de léviathan de Force"] = {
298799,
},
["Œil de léviathan d’Agilité"] = {
298800,
},
["Œil de léviathan d’Intelligence"] = {
298801,
},
["Secret de la flamme vivante"] = {
298803,
},
["Invocation de tas de viande"] = {
298804,
298809,
298817,
},
["Consumé par la flamme"] = {
298806,
298810,
298811,
298813,
422641,
426962,
426963,
},
["Feindre la mort avec animations spéciales"] = {
298807,
328382,
},
["Attaque de dragon - téléportation"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["Profanation de sceau"] = {
298822,
298824,
298825,
},
["Système de secours antigravité"] = {
298823,
},
["Conférer de l’animus à Krelun"] = {
298827,
},
["Krelun"] = {
298828,
},
["Conversion au Vide"] = {
298829,
},
["Attaque de dragon terminée"] = {
298830,
},
["Glissade électrique"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
},
["Mettre fin à la visite"] = {
298834,
298944,
299125,
},
["Flacon supérieur des courants"] = {
298836,
298842,
298843,
298845,
},
["Flacon supérieur des profondeurs infinies"] = {
298837,
298846,
298847,
298848,
},
["Flacon supérieur du vaste horizon"] = {
298839,
298850,
298851,
298852,
},
["Flacon supérieur du ressac"] = {
298841,
298853,
298854,
298855,
},
["Tentacules flagellants"] = {
298856,
298857,
298866,
312258,
},
["Sceau profané"] = {
298858,
298868,
},
["Flacon mystique supérieur"] = {
298859,
},
["Chaudron mystique supérieur"] = {
298860,
298861,
298862,
298863,
298864,
},
["Simulateur d’océan"] = {
298869,
},
["Tempête lacérante"] = {
298870,
},
["Lien de chaman"] = {
298871,
306322,
306323,
306324,
306325,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
