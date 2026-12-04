local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Ping faveur imposante"] = {
1300757,
},
["Mojo erratique"] = {
1300767,
},
["Encercler la proie"] = {
1300771,
1300772,
1300773,
1300774,
1300775,
1301510,
1301514,
1315341,
},
["Progéniture grouillante"] = {
1300776,
},
["Reptile venimeux"] = {
1300777,
},
["Horreur enroulée indigo"] = {
1300778,
},
["Tortilleur rubis"] = {
1300779,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Sauts dans les cerceaux"] = {
1300796,
},
["[DNT] Health Pickup"] = {
1300799,
},
["[DNT] Ping Health Pickup"] = {
1300801,
},
["[DNT] Hide Health Pickup"] = {
1300802,
},
["Frappe souillée"] = {
1300803,
1303446,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Éteindre l’encens"] = {
1300836,
},
["Test – positions d’Anneaux spectraux"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Force vitale corrompue"] = {
1300869,
1300871,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Rituel du crochet"] = {
1300872,
1300876,
1300881,
1300885,
1300886,
1301063,
},
["[DNT] Open Portal"] = {
1300874,
},
["[DNT] Remove Escape Aura from Self"] = {
1300878,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Snake"] = {
1300880,
},
["Crochet renforsssé"] = {
1300888,
1300892,
},
["Reconfiguration…"] = {
1300889,
},
["Venin rituel"] = {
1300894,
1300901,
},
["Force vitale purifiée"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Force vitale consommée"] = {
1300907,
},
["Consommation de force vitale"] = {
1300908,
1300944,
1302895,
1302897,
},
["[DNT] Widget Showing"] = {
1300911,
},
["12.1 Delves - Ethereals02 - V04 - Ping: Current Target"] = {
1300914,
},
["[DNT] Vine Grip Personal Success State"] = {
1300917,
},
["[DNT] Scenario Over"] = {
1300921,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Stun"] = {
1300923,
},
["[DNT] Widget Not Showing"] = {
1300929,
},
["Ensemble : atours du phénix auroral"] = {
1300978,
},
["Torrent sanguin"] = {
1300980,
1300982,
1300985,
1300997,
1306821,
1308540,
},
["Récupérer un perchoir du phénix auroral"] = {
1300983,
},
["Masque d’arène"] = {
1300989,
1300995,
1300998,
},
["[DNT] Ball Pop"] = {
1301004,
},
["Achievement Aura Fire"] = {
1301040,
1301042,
},
["Achievement Aura Shadow"] = {
1301044,
1301048,
},
["Explosion d’ammolite"] = {
1301049,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Toucher mortel achevé"] = {
1301056,
},
["Souffle de chancre"] = {
1301070,
},
["Invocation de venin de serpent solide"] = {
1301072,
},
["Souffle de ruine"] = {
1301074,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["Marque de repérage : Tir rapide"] = {
1301098,
},
["Ensemble : habits des disciples de Jan’alai"] = {
1301099,
},
["Ensemble : tenue de combat des disciples d’Halazzi"] = {
1301100,
},
["Ensemble : cotte de mailles des disciples d’Akil’zon"] = {
1301101,
},
["Ensemble : harnois de guerre des disciples de Nalorakk"] = {
1301102,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Éclipse octuple"] = {
1301108,
1301479,
1305870,
1305873,
1305874,
1305876,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Hurlement stygien"] = {
1301110,
},
["Frénésie du serpent"] = {
1301115,
},
["Crochets saisissants"] = {
1301117,
1301118,
1311588,
1311589,
1311611,
1311612,
1311613,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulacre"] = {
1301143,
1301144,
1301147,
1301152,
},
["Apothéose impie"] = {
1301148,
1301210,
1301295,
1329236,
},
["Congrégation assoiffée de sang"] = {
1301149,
1301151,
1308476,
1308478,
},
["Épine rampante"] = {
1301157,
1310150,
1310213,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake"] = {
1301162,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Snake"] = {
1301164,
},
["[DNT] In Scenario"] = {
1301165,
},
["[DNT] Split Health"] = {
1301169,
},
["[DNT] Combine Health"] = {
1301171,
},
["Promotion de taverne"] = {
1301172,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["Éclair d’eau toxique"] = {
1301182,
},
["Ténèbres instables"] = {
1301184,
1301194,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Mue d’ombre"] = {
1301190,
1301196,
1301197,
1301213,
1304819,
1304824,
1304915,
1304923,
1304924,
1320150,
},
["Émissions toxiques"] = {
1301191,
1301193,
},
["Sacrifice venimeux"] = {
1301192,
1301631,
1301646,
1301652,
},
["Contamination profanatrice"] = {
1301199,
1301202,
},
["Oyez, oyez !"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonie de Sephraliss"] = {
1301240,
1301245,
1301253,
1301254,
1301256,
},
["Arsenal : armements des Loas"] = {
1301243,
},
["Élue de la Lumière"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Cadeaux corrosifs"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Membrane putride"] = {
1301268,
1308275,
},
["Codex corrosif"] = {
1301269,
1301287,
1301290,
1301291,
1303004,
1303005,
1303006,
1310903,
1310913,
1310915,
1310916,
1310917,
1310918,
1310919,
1310920,
1310921,
1310922,
1310923,
1310924,
1311055,
1311091,
1311092,
1311093,
1311094,
1311095,
1311096,
1311097,
1311098,
1311099,
1311100,
1311101,
1311102,
1311103,
1311104,
1311105,
1311106,
1311107,
1311108,
1311109,
1311110,
1311111,
1311112,
1311113,
},
["Griffes maculées de sang"] = {
1301286,
},
["Esprit de Jan’alai"] = {
1301289,
1301300,
1301324,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["Serpents"] = {
1301312,
1301368,
1301369,
1301370,
1301372,
1304263,
1304265,
1304266,
},
["Étreinte du roi"] = {
1301314,
1301356,
1301357,
1301358,
1301359,
},
["Prince malicieux"] = {
1301316,
1301352,
1313396,
},
["Lumivore"] = {
1301317,
1301333,
1301334,
1301336,
},
["Traqueurs nocturnes"] = {
1301318,
},
["Traqueur nocturne"] = {
1301319,
1301381,
},
["Grouillant corrompu"] = {
1301331,
},
["Cage enflammée"] = {
1301332,
1301349,
1301371,
},
["Appel de sylveline"] = {
1301337,
1301338,
1301339,
},
["Coupe claire"] = {
1301350,
1301353,
},
["Égide amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Cheat Death"] = {
1301382,
},
["Rasaile aqir"] = {
1301393,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Extraction de malédiction"] = {
1301408,
1301412,
},
["Ravenous Doomscale Cosmetic Spawn"] = {
1301472,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Patate chaude"] = {
1301477,
},
["Gisements maudits"] = {
1301480,
},
["Argent brillant maudit"] = {
1301486,
},
["Idole d’Ula’tek"] = {
1301489,
},
["Cuivre éclatant maudit"] = {
1301492,
},
["Étain ombreux maudit"] = {
1301494,
},
["Surcharge de gisements maudits"] = {
1301495,
},
["Toxigenèse"] = {
1301497,
1301498,
1301499,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Sombre métamorphose"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1301608,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["Éclair de poison accumulé"] = {
1301564,
1301595,
1302140,
},
["Dent déchaussée"] = {
1301586,
},
["Commencer le rituel effroyable"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Récupérer un nid d’oiseau confortable"] = {
1301617,
},
["Shrapnel embrasé"] = {
1301619,
},
["Herbe maudite"] = {
1301643,
},
["Feuille-d’argent maudite"] = {
1301647,
},
["Azeracine maudite"] = {
1301649,
},
["Lys de mana maudit"] = {
1301651,
},
["Sanguironce maudite"] = {
1301654,
},
["Tranquillette maudite"] = {
1301655,
},
["Surcharge d’herbe maudite"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Garde-but"] = {
1301666,
1301671,
1301687,
},
["Ponction de sang"] = {
1301686,
1301689,
},
["Récupérer un incubateur de faucons-dragons de Lune-d’Argent"] = {
1301691,
},
["Récupérer une cage de mascotte de la marche de l’Ouest"] = {
1301698,
},
["Récupérer une cage de mascotte de la Croisée"] = {
1301700,
},
["Récupérer une cage de mascotte rudimentaire"] = {
1301704,
},
["Récupérer un aquarium de la ménagerie de Breanni"] = {
1301723,
},
["Récupérer un nénuphar luméclat confortable"] = {
1301725,
},
["Récupérer un socle de fidèle mascotte"] = {
1301730,
},
["Mot bénit"] = {
1301732,
1301739,
},
["Yeux aériens"] = {
1301740,
},
["Blocage de l’étourdissement causé par les attaques automatiques"] = {
1301772,
},
["Cendres ombreuses"] = {
1301775,
},
["Plateforme C détruite"] = {
1301795,
1311126,
},
["Plateforme B détruite"] = {
1301796,
1311124,
},
["Plateforme D détruite"] = {
1301797,
1311127,
},
["Plateforme E détruite"] = {
1301798,
1311129,
},
["Gerbe acide"] = {
1301800,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Défense du cœur"] = {
1301816,
1301820,
1317688,
},
["Aileronce chevêche"] = {
1301817,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Queue liquide"] = {
1301829,
},
["Salve de traits de Lumière"] = {
1301834,
},
["Fin ophidienne"] = {
1301835,
},
["Rugissement du champion"] = {
1301848,
},
["Apprentissage du livre"] = {
1301850,
},
["Hache assoiffée de sang"] = {
1301851,
1301964,
},
["Déchirure d’esprit"] = {
1301863,
},
["[DNT]Generic Power Bar Color - Green/Poison"] = {
1301884,
},
["[DNT] Push Bonus Objective"] = {
1301885,
1313554,
},
["[DNT]Generic Full Energy (60 sec)"] = {
1301886,
},
["Sauvetage de familier"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Recouvrement de corruption"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["Familier ensorcelant"] = {
1301935,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Récupérer une urne en peau d’écailles emballée"] = {
1301939,
},
["Récupérer une urne vile-balafre fissurée"] = {
1301942,
},
["Récupérer une urne crochet-caustique enchantée"] = {
1301944,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["Venin crochevif"] = {
1301971,
},
["[DNT] Corruption Creep - 3 yd"] = {
1301972,
},
["[DNT] Corruption Creep - 5 yd"] = {
1301973,
},
["[DNT] Corruption Creep - 7 yd"] = {
1301975,
},
["[DNT] Corruption Creep - 10 yd"] = {
1301976,
},
["[DNT] Skip Totem Objective"] = {
1301979,
},
["Venin crocherage"] = {
1301984,
},
["Luxuriants"] = {
1301989,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Venin accablant"] = {
1301995,
},
["Récupérer un râtelier d’armes vile-balafre"] = {
1302004,
},
["Familier d’archimage"] = {
1302008,
},
["[DNT] Mephitic Cloud"] = {
1302016,
},
["Broyage spirituel"] = {
1302028,
},
["Amani, à moi !"] = {
1302036,
},
["Points d’apparition"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Régurgitation sanglante"] = {
1302047,
},
["Emprise d’esprit"] = {
1302052,
},
["Tertius"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["Secundus"] = {
1302060,
},
["Primus"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["Coup de volée…"] = {
1302080,
},
["Esprit vagabond"] = {
1302081,
},
["Viscosité"] = {
1302083,
1302100,
1302280,
},
["Chaxxramas"] = {
1302084,
},
["Chat’Thuzad"] = {
1302088,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Chamkahen"] = {
1302094,
},
["Amiaoubisath"] = {
1302095,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["Croâ !"] = {
1302099,
},
["Récupérer un reliquaire serpentin scellé"] = {
1302103,
},
["|cnIQ4:noyau du Vide nébuleux|h|R"] = {
1302116,
},
["Réaction instinctive"] = {
1302117,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["Timide !"] = {
1302141,
1302146,
},
["[DNT] Spawn Health Pickup - 1"] = {
1302142,
},
["[DNT] Spawn Health Pickup - 2"] = {
1302143,
},
["[DNT] Cleansing Tracker Aura"] = {
1302148,
},
["Casse-croûtes !"] = {
1302149,
1302150,
1302159,
1302163,
},
["Maléfice latent"] = {
1302152,
1302153,
1311964,
1311979,
1311980,
1311981,
1311982,
},
["Hash’ey menu"] = {
1302155,
1302156,
1305610,
},
["[DNT] Player Cleansing Tracker Hack"] = {
1302157,
},
["[DNT] Apply Cleansing Tracker to Players"] = {
1302162,
},
["[DNT] Player Wave Mult"] = {
1302169,
},
["[DNT] Player Cleansing Mult"] = {
1302171,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Bougie de maléfices"] = {
1302216,
},
["Baume de mouches"] = {
1302221,
},
["Placement de l’appât à hydre"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Prière"] = {
1302243,
},
["Feuillet de l’Omnium"] = {
1302265,
},
["Afflux du Tourment"] = {
1302287,
1302289,
},
["Siphon des faibles"] = {
1302291,
1302292,
1302296,
1302298,
1302299,
1302300,
},
["Set Target 31 [DNT]"] = {
1302313,
},
["Set Target 32 [DNT]"] = {
1302314,
},
["Set Target 33 [DNT]"] = {
1302315,
},
["Set Target 34 [DNT]"] = {
1302316,
},
["Set Zone 5 [DNT]"] = {
1302317,
},
["Tissage du Vide"] = {
1302333,
1302334,
1302335,
1302336,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["Venez découvrir la taverne sous-marine !"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Explosion stygienne"] = {
1302487,
1302489,
},
["Tout le monde flotte"] = {
1302494,
},
["Mixture écumante"] = {
1302499,
},
["Lien d’Ula’tek"] = {
1302504,
1302505,
1302516,
1303189,
1303347,
1303440,
},
["Récit de Valeera"] = {
1302509,
1302678,
1302694,
1303229,
},
["[DNT] Wave Multiplier Hack Aura"] = {
1302512,
},
["[DNT] Cleansing Multiplier Hack Aura"] = {
1302515,
},
["Ténèbres éthérées"] = {
1302519,
},
["Protection de vague d’écume pestilentielle"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Gain de corruption"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Mucus virulent"] = {
1302577,
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Poison maudit"] = {
1302580,
1302758,
1302763,
1303474,
},
["<DNT> 300"] = {
1302581,
},
["<DNT> 400"] = {
1302582,
},
["<DNT> 500"] = {
1302583,
},
["<DNT> 600"] = {
1302585,
},
["<DNT> 700"] = {
1302586,
},
["<DNT> 800"] = {
1302587,
},
["<DNT> 900"] = {
1302588,
},
["<DNT> 1000"] = {
1302589,
},
["Obscurité du crépuscule"] = {
1302590,
1302592,
},
["Geyser de miasmes"] = {
1302600,
1302831,
1302840,
1302844,
1302845,
1303476,
},
["Peste corrosive"] = {
1302602,
1302776,
1303475,
},
["Charge infâme"] = {
1302616,
1302618,
1302619,
},
["Bénédiction d’Ula’tek"] = {
1302646,
},
["Quitter l’histoire"] = {
1302647,
1302651,
1303434,
},
["[DNT]I See You"] = {
1302685,
},
["[DNT]Teleport Players To Self"] = {
1302688,
1302690,
},
["Imbibition venimeuse"] = {
1302689,
1302693,
},
["[DNT]Place Skull Right"] = {
1302713,
},
["[DNT]Place Skull Left"] = {
1302714,
},
["Destroy Door Cosmetic"] = {
1302755,
1302784,
},
["Feu féroce"] = {
1302778,
},
["Ping Ofi [DNT]"] = {
1302786,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Spawn [FX]"] = {
1302789,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Interact"] = {
1302790,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Summon (Hufton)"] = {
1302792,
},
["Pièges putrides"] = {
1302794,
1302795,
1302796,
1302802,
},
["Courant ascendant embrasé"] = {
1302804,
1302805,
},
["Coup venimeux"] = {
1302813,
},
["Appât à tête-de-serpent d’Ula’tek"] = {
1302819,
1302820,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Confinement des Loas"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Brûlure toxique"] = {
1302842,
1312262,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Entaille suppurante"] = {
1302856,
1302865,
1302867,
},
["Confinement des Loas : Halazzi"] = {
1302860,
},
["Confinement des Loas : Akil’zon"] = {
1302861,
},
["Confinement des Loas : Jan’alai"] = {
1302862,
},
["Confinement des Loas : Nalorakk"] = {
1302863,
},
["Brèche perforante"] = {
1302872,
},
["Yah ! Yah !"] = {
1302879,
},
["Grondement venimeux"] = {
1302884,
1302914,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["Récupérer une tente tortollane traditionnelle"] = {
1302899,
},
["Récupérer un étui à parchemin tortollan vieilli"] = {
1302901,
},
["Récupérer un panneau tortollan bleu"] = {
1302903,
},
["Récupérer une pile de varech jauni"] = {
1302905,
},
["Récupérer un râtelier de pêche rustique"] = {
1302907,
},
["Récupérer un varech jauni suspendu"] = {
1302909,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Allumer le brasero de Jan’alai"] = {
1302928,
1308381,
},
["Rempart éclatant"] = {
1302952,
},
["Destruction d’œufs"] = {
1302953,
},
["Décompte de gros œufs détruits"] = {
1302954,
},
["Garde-tortilleur"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Prélèvement de venin"] = {
1302969,
1302981,
1302984,
},
["Crachat virulent"] = {
1302971,
1302972,
1302979,
1302982,
1307408,
1307409,
1307410,
1311997,
1311998,
1311999,
1315298,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Traque : Malédiction de l’île"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Push Loot - Treasure Picker [DNT]"] = {
1303035,
},
["[DNT] Dead Civilians"] = {
1303038,
},
["Bond chasseur"] = {
1303039,
1303155,
1310473,
1314883,
1314884,
1314885,
},
["[DNT] Cosmetic - Drink"] = {
1303040,
},
["[DNT] Cosmetic - Right Arm, Head - Eat"] = {
1303041,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Spawn [Area Trigger + FX]"] = {
1303043,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Boss"] = {
1303046,
},
["Chute-venin"] = {
1303047,
1303128,
1303442,
1305931,
1305934,
1305938,
1305940,
1306004,
},
["[DNT]Submerge"] = {
1303055,
},
["Lame maudite de Jaktu"] = {
1303056,
},
["Malédiction de Jaktu"] = {
1303058,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower Chest to Base"] = {
1303080,
},
["Spit out Rewards [DNT]"] = {
1303081,
},
["The Imposter: Skip Stealth Gauntlet 01 [DNT]"] = {
1303084,
},
["Ghostly Mixture [DNT]"] = {
1303088,
},
["Invocation des flancs d’Ula’tek"] = {
1303096,
1303099,
1303100,
},
["Choc aérien"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["La bénédiction de l’île"] = {
1303107,
},
["Disparition des flancs d’Ula’tek"] = {
1303112,
1303123,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Activation de classe"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["Contrat : forces de Zul’jarra"] = {
1303144,
1303146,
1303151,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["Disparition !"] = {
1303150,
1303152,
1303191,
1303213,
},
["[DNT] Val - Ch1 Q02 - Wave Combat Aura"] = {
1303158,
},
["[DNT] Power Bar Color"] = {
1303167,
1305045,
},
["Radiance divine"] = {
1303168,
1303169,
1303188,
1313963,
1314098,
1314099,
},
["Rune de Vantus : Nek’zali l’Entortillâme"] = {
1303172,
1303180,
},
["Rune de Vantus : sentinelles inhumées"] = {
1303173,
1303181,
},
["Rune de Vantus : explorateurs tortollans"] = {
1303174,
1303182,
},
["Rune de Vantus : Vashnik"] = {
1303175,
1303183,
},
["Rune de Vantus : Sszorak"] = {
1303176,
1303184,
},
["Rune de Vantus : Vexhul et Ithraz"] = {
1303177,
1303185,
},
["Rune de Vantus : Zul’jan"] = {
1303178,
1303186,
},
["Rune de Vantus : Ula’tek"] = {
1303179,
1303187,
},
["Recherchez le chercheur ou la chercheuse sur le rivage !"] = {
1303203,
1303206,
},
["Offrande enflammée"] = {
1303221,
1303225,
},
["Lucas Test Gateway"] = {
1303231,
},
["Offrande mystérieuse"] = {
1303259,
},
["Destruction dorée"] = {
1303267,
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["Le sssentier du serpent"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Flux vivifiant"] = {
1303284,
},
["Brumes de dissimulation"] = {
1303285,
},
["CM : butins"] = {
1303287,
},
["Masque amani ancien"] = {
1303320,
},
["Serpentogénèse"] = {
1303330,
1311499,
1311500,
},
["Fende-crâne"] = {
1303337,
1303342,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Prison d’âme (cosmétique)"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Récupérer une épée pour enfant d’Arathor"] = {
1303363,
},
["Récupérer des bougies suspendues kobolds"] = {
1303370,
},
["Or incandescent"] = {
1303372,
1303374,
},
["Rempart barbelé"] = {
1303378,
1307346,
1307363,
1307538,
},
["[DNT]Hatchling Trigger Aura"] = {
1303384,
},
["[DNT]Hatchling Trigger Aura Right"] = {
1303387,
},
["[DNT]Hatchling Trigger Aura Left"] = {
1303390,
},
["Record personnel"] = {
1303395,
},
["Egg Destroyed Cosmetic"] = {
1303398,
},
["Fenêtre de construction : festins"] = {
1303404,
},
["Corne d’abondance amani copieuse"] = {
1303407,
},
["Cueillette des Loas copieuse"] = {
1303408,
},
["Festin de connaissance copieux"] = {
1303409,
},
["Défaut : affaibli"] = {
1303410,
},
["Tête liquide"] = {
1303413,
1311817,
},
["Piqûre pétrifiante"] = {
1303414,
1303415,
1303416,
1305162,
1305163,
},
["Retour à la case départ"] = {
1303438,
},
["Feu de camp douillet"] = {
1303439,
},
["Blessure grave"] = {
1303451,
},
["Shrapnel venimeux"] = {
1303452,
1303453,
1303454,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Rancune sanguine"] = {
1303479,
},
["Bile cramoisie"] = {
1303483,
},
["Piétinement caustique"] = {
1303486,
},
["Démonstration affligeante"] = {
1303494,
},
["Embrochage brutal"] = {
1303496,
},
["Apparition de panneaux"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Perturbation d’essence"] = {
1303535,
},
["Insensible aux effets de repoussement"] = {
1303536,
},
["Champignons rebondissants"] = {
1303546,
},
["Portail de poison"] = {
1303547,
},
["Lames virevoltantes"] = {
1303548,
},
["Aérospores"] = {
1303550,
},
["Enduit d’Ula’tek"] = {
1303581,
1303582,
},
["Harpon sancteforge"] = {
1303597,
},
["Réseau de transposeurs de manaforge"] = {
1303600,
},
["Ponts de portails"] = {
1303602,
},
["Glisse-failles"] = {
1303604,
},
["Marchandises de technomancie"] = {
1303605,
},
["Ensemble : armure distinguée de traque-proie"] = {
1303606,
},
["Ensemble : armure robuste de traque-proie"] = {
1303607,
},
["Ensemble : armure élégante de traque-proie"] = {
1303608,
},
["Ensemble : armure luxueuse de traque-proie"] = {
1303609,
},
["Matrice toxique"] = {
1303620,
1310718,
1310719,
1310736,
1310737,
1310738,
1311881,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Sélection de délice saumuré"] = {
1303630,
},
["Récupérer un couvercle de caisse de Lune-d’Argent robuste"] = {
1303636,
},
["Récupérer un bougeoir sin’dorei mystérieux"] = {
1303639,
},
["Récupérer une boussole dorée de Lune-d’Argent"] = {
1303642,
},
["Récupérer une caisse de Lune-d’Argent robuste"] = {
1303645,
},
["Récupérer une jarre sin’dorei sculptée dans la pierre"] = {
1303654,
},
["Récupérer une sacoche sin’dorei décorée"] = {
1303657,
},
["Récupérer un bouclier décoratif des Chevaliers de sang"] = {
1303660,
},
["Récupérer un piège de filet lesté"] = {
1303663,
},
["Croissance et brillance de l’œuf"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["Poisson à trois yeux"] = {
1303722,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Stake, Double Beam"] = {
1303723,
},
["[DNT] Venom Snare Channel"] = {
1303725,
},
["Cosmetic Healing Touch Effect (Self)"] = {
1303792,
},
["Cosmetic Healing Touch (Channel)"] = {
1303795,
},
["Jouer à cache-cache"] = {
1303800,
1303814,
1305377,
},
["Porter des lances"] = {
1303818,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Tenir le couteau à découper"] = {
1303828,
},
["Jeter de la terre"] = {
1303831,
},
["Récurage du sol (avec brosse et bulles) (Elfe)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["Sphère d’ombre"] = {
1303935,
},
["Nuanceur bleu"] = {
1303937,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Beuglement féroce"] = {
1303951,
},
["Lien agité"] = {
1303955,
},
["Nuanceur arcanique"] = {
1303969,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Tornade de venin"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Nécrogarde"] = {
1304028,
1304030,
},
["Régénération fantomatique"] = {
1304033,
1304498,
1311082,
},
["Piquesprit"] = {
1304035,
1304040,
},
["Horreurs indicibles"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Canard mécanique classique"] = {
1304105,
},
["Canard mécanique aquatique"] = {
1304106,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Bouclier de renvoi"] = {
1304135,
},
["Canalisation de Lumière"] = {
1304211,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["Arsenal : armes perdues de la Traque"] = {
1304280,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Récupérer un cercueil d’auxiliaire royal"] = {
1304312,
},
["Aura visuelle de tumeur malveillante"] = {
1304329,
},
["Hurlement toxique"] = {
1304373,
1304374,
},
["Répudiation exsangue"] = {
1304378,
},
["Changement de phase de test Intervalle 01 -> Étape 02"] = {
1304385,
},
["Arsenal : armes perdues de traque-proie"] = {
1304394,
},
["Attirer Croc-de-Peste"] = {
1304469,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Faire face à un personnage-joueur aléatoire"] = {
1304503,
},
["Floraison imminente"] = {
1304543,
1304544,
1304545,
},
["Vestige entortillâme"] = {
1304581,
},
["Apparition de blocs"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Perle céruléenne"] = {
1304657,
},
["Perle immorale"] = {
1304663,
},
["Perle d’ambre"] = {
1304665,
},
["Perle liée par la malédiction"] = {
1304667,
},
["Perle chancreuse"] = {
1304670,
},
["Réticule corrosif"] = {
1304693,
},
["Récupérer une effigie écailleuse de traque-proie"] = {
1304700,
},
["Récupérer une effigie à crochets de traque-proie"] = {
1304706,
},
["Récupérer un buste à crochets de traque-proie"] = {
1304708,
},
["Récupérer une effigie de terreur de traque-proie"] = {
1304711,
},
["Récupérer un buste écailleux de traque-proie"] = {
1304713,
},
["Récupérer un buste de terreur de traque-proie"] = {
1304715,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Verroterie inquiétante"] = {
1304752,
},
["Appel d’un poisson à trois yeux"] = {
1304786,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Arène spectrale"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Gladiateurs spectraux"] = {
1304856,
},
["Submersion d’hash’ey"] = {
1304891,
},
["Brume totémique"] = {
1304894,
},
["Émergence d’hash’ey"] = {
1304896,
},
["Invisibilité d’hash’ey"] = {
1304904,
},
["Possession d’une urne"] = {
1304919,
},
["Cicatrice du Vide"] = {
1304949,
1304950,
1304951,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Esprit corrodé"] = {
1305004,
1310494,
},
["Manipulation de corrosion"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Poison projeté"] = {
1305067,
1305068,
1307364,
1307365,
},
["Convocation de la cour des fées"] = {
1305069,
1305073,
1307605,
1307606,
1307607,
1307608,
1307609,
1307610,
},
["Chardon"] = {
1305074,
1308709,
1308710,
1308712,
},
["Vents spectraux"] = {
1305075,
},
["Feu des Faë"] = {
1305076,
1305078,
1305079,
1329030,
},
["Éveil de la reine"] = {
1305082,
},
["Maîtrise des couvées"] = {
1305084,
},
["Sœur de la liane"] = {
1305088,
1305089,
1307627,
1307628,
1307629,
},
["Pillage des caveaux"] = {
1305107,
},
["Étoile dorée attachable"] = {
1305146,
},
["Immense fierté"] = {
1305147,
},
["R0CKY-FL0TTY"] = {
1305148,
},
["Saumâtre"] = {
1305160,
},
["Bénédiction torsadée"] = {
1305165,
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Sorcécaille pâle"] = {
1305199,
},
["Mime-feuille braise à crête"] = {
1305204,
},
["Mime-feuille aquatique à crête"] = {
1305206,
},
["Mime-feuille verdoyant à crête"] = {
1305207,
},
["Mime-feuille pourpre à crête"] = {
1305209,
},
["Coups forge-terre"] = {
1305215,
1305217,
},
["Inspiration amani"] = {
1305218,
},
["Ensemble : costume d’assassin de Ravenholdt"] = {
1305221,
},
["Coups tectoniques"] = {
1305223,
},
["Haut-le-cœur"] = {
1305224,
1305354,
1305378,
1305380,
},
["Coup tectonique"] = {
1305225,
},
["Ensemble : costume d’assassin ombrépine"] = {
1305229,
},
["Pouvoir divin"] = {
1305230,
},
["Ensemble : costume d’assassin croc-de-sang"] = {
1305231,
},
["Ensemble : costume d’assassin du clair de lune"] = {
1305232,
},
["Ensemble : armure de chevalier de la mort du gladiateur venimeux d’élite"] = {
1305235,
},
["Ensemble : armure de chasseur de démons du gladiateur venimeux d’élite"] = {
1305236,
},
["Ensemble : armure de druide du gladiateur venimeux d’élite"] = {
1305237,
},
["Ensemble : armure d’évocateur du gladiateur venimeux d’élite"] = {
1305238,
},
["Ensemble : armure de chasseur du gladiateur venimeux d’élite"] = {
1305239,
},
["Ensemble : armure de mage du gladiateur venimeux d’élite"] = {
1305240,
},
["Ensemble : armure de moine du gladiateur venimeux d’élite"] = {
1305241,
},
["Ensemble : armure de paladin du gladiateur venimeux d’élite"] = {
1305242,
},
["Ensemble : armure de prêtre du gladiateur venimeux d’élite"] = {
1305243,
},
["Ensemble : armure de voleur du gladiateur venimeux d’élite"] = {
1305244,
},
["Ensemble : armure de chaman du gladiateur venimeux d’élite"] = {
1305245,
},
["Ensemble : armure de démoniste du gladiateur venimeux d’élite"] = {
1305246,
},
["Ensemble : armure de guerrier du gladiateur venimeux d’élite"] = {
1305247,
},
["Arsenal : armes du gladiateur venimeux d’élite"] = {
1305248,
},
["Ensemble : armure du tirailleur venimeux en étoffe"] = {
1305249,
},
["Ensemble : armure du tirailleur venimeux en cuir"] = {
1305250,
},
["Ensemble : cotte de mailles du tirailleur venimeux"] = {
1305251,
},
["Ensemble : armure de plaques du tirailleur venimeux"] = {
1305252,
},
["Arsenal : armes de l’aspirant venimeux"] = {
1305253,
},
["Ensemble : armure de chevalier de la mort du gladiateur venimeux"] = {
1305254,
},
["Ensemble : armure de chasseur de démons du gladiateur venimeux"] = {
1305255,
},
["Ensemble : armure de druide du gladiateur venimeux"] = {
1305256,
},
["Ensemble : armure d’évocateur du gladiateur venimeux"] = {
1305257,
},
["Ensemble : armure de chasseur du gladiateur venimeux"] = {
1305258,
},
["Ensemble : armure de mage du gladiateur venimeux"] = {
1305259,
},
["Ensemble : armure de moine du gladiateur venimeux"] = {
1305260,
},
["Ensemble : armure de paladin du gladiateur venimeux"] = {
1305261,
},
["Ensemble : armure de prêtre du gladiateur venimeux"] = {
1305262,
},
["Ensemble : armure de voleur du gladiateur venimeux"] = {
1305263,
},
["Ensemble : armure de chaman du gladiateur venimeux"] = {
1305264,
},
["Ensemble : armure de démoniste du gladiateur venimeux"] = {
1305265,
},
["Ensemble : armure de guerrier du gladiateur venimeux"] = {
1305266,
},
["Arsenal : armes du gladiateur venimeux"] = {
1305267,
},
["Ensemble : armure du belliciste venimeux en étoffe"] = {
1305268,
},
["Ensemble : armure du belliciste venimeux en cuir"] = {
1305269,
},
["Ensemble : cotte de mailles du belliciste venimeux"] = {
1305270,
},
["Ensemble : armure de plaques du belliciste venimeux"] = {
1305271,
},
["Arsenal : armes du belliciste venimeux"] = {
1305272,
},
["[DNT]PTR Spotlight"] = {
1305298,
},
["[DNT]Dummy Despawn Ping"] = {
1305303,
},
["[DNT]Multiple Dummy Aura"] = {
1305326,
},
["[DNT]Place Skull Intro"] = {
1305345,
},
["Don du venin"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Empressement crochâme"] = {
1305360,
},
["Venin crochâme"] = {
1305361,
},
["Venin malveillant"] = {
1305367,
1305368,
},
["Enfants arathis – cible 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Dévoration de chair"] = {
1305374,
},
["Force dévorée"] = {
1305376,
},
["Tempête corrosive"] = {
1305382,
1305383,
1305384,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Déchirure nécrotique"] = {
1305391,
},
["Cavaleur"] = {
1305392,
},
["Récupérer un brasero du Crépuscule"] = {
1305401,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["Récupérer une lanterne suspendue de la brasserie Brune d’Orage"] = {
1305414,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Grâce lumineuse"] = {
1305428,
},
["Bannir les ténèbres"] = {
1305429,
1305430,
},
["Récupérer un bock dracthyr purifié"] = {
1305431,
},
["Récupérer une coupe gobeline purifiée"] = {
1305436,
},
["Cadence empoisonnée"] = {
1305440,
},
["Grrloc géant"] = {
1305612,
},
["Élévation d’ailesprit"] = {
1305613,
},
["Mort cachée (proc)"] = {
1305626,
},
["Âme déchaînée"] = {
1305631,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["Cri angoissé"] = {
1305650,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Glandes à venin instables"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Destruction cosmétique"] = {
1305681,
1305685,
},
["[DNT] Transform 12PM_Primitive_Defense_Hammer01"] = {
1305691,
},
["[DNT] Transform 12PH_Opulent_Candelabra02"] = {
1305693,
},
["[DNT] Transform 12BE_BloodElf_Lighting_Candle02"] = {
1305694,
},
["[DNT] Transform 12PH_Folk_Candelabra02"] = {
1305695,
},
["[DNT] Transform 12TR_Amani_Cooking_Pitcher01"] = {
1305696,
},
["Téléportation d’aide de berserker V2"] = {
1305707,
},
["Collection : masque mogu"] = {
1305708,
},
["Agitation désespérée"] = {
1305709,
},
["Marque du Titan noir"] = {
1305711,
},
["Collection : masque de sorcière"] = {
1305719,
},
["Angoisse erratique"] = {
1305727,
},
["Collection : masque tol’vir"] = {
1305740,
},
["Plaquettes toxiques"] = {
1305741,
1305744,
},
["Collection : masque d’abomination"] = {
1305743,
},
["Collection : masque de sha"] = {
1305746,
},
["Collection : masque de tréant"] = {
1305747,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["Ensemble : panoplie de marche-brasier"] = {
1305755,
},
["Ensemble : harnais de traqueur des brumes"] = {
1305756,
},
["Ensemble : tenue de combat de chevauche-vent"] = {
1305757,
},
["Ensemble : harnois de guerre de porte-serment"] = {
1305758,
},
["Arsenal : armes amani"] = {
1305759,
},
["Protection du détortillé"] = {
1305773,
1305830,
1305837,
1305838,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["Restitution d’éclat d’âme"] = {
1305798,
},
["[DNT] Squirrel Toss"] = {
1305800,
1305809,
},
["[DNT] Squirrel Charge - Pick Up"] = {
1305813,
1305814,
1305815,
},
["[DNT] Force Visible"] = {
1305816,
},
["Descente sanglante"] = {
1305821,
1305822,
1305825,
},
["Doomscale Spawned Fail Stage 02"] = {
1305823,
},
["Trait coagulant"] = {
1305826,
1305832,
1305833,
1307614,
},
["Piétinement ophidien"] = {
1305851,
1305852,
},
["Malveillance ombreuse"] = {
1305853,
},
["Malveillance explosive"] = {
1305854,
},
["Purge volatile"] = {
1305877,
1305878,
1306086,
1308464,
1312967,
1316355,
1316356,
1316357,
},
["Récupérer un incubateur d’œufs sssifflants"] = {
1305879,
},
["[DNT] Roar"] = {
1305885,
1305886,
},
["AI Brain - Gnarldin - NPCs Interact: Initiator Behavior (Hufton)"] = {
1305892,
},
["AI Brain - Gnarldin - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1305899,
},
["[DNT] Set Energy to 80"] = {
1305905,
},
["Murmures venant de l’Autre côté"] = {
1305910,
},
["AI Brain - Gnarldin - NPCs Interact - Initiator: Submerge and AI Advert"] = {
1305925,
},
["[DNT] Large Rock Interact [1]"] = {
1305929,
},
["[DNT] Soulcoil FX - Uncoiling"] = {
1305932,
},
["Rejeton assoiffé de sang"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Souvenir oublié"] = {
1305951,
},
["Ensemble : atours ensorceleurs hivernaux"] = {
1305953,
},
["Bannière des enfants d’Ula’tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Gobie suintant"] = {
1305972,
1305984,
},
["Crâne gloussant"] = {
1305973,
1305985,
1309188,
},
["Esturgeon grotesque"] = {
1305975,
1305986,
},
["Flet aux mille yeux"] = {
1305976,
1305987,
},
["Noyaux du Vide nébuleux"] = {
1305977,
},
["Bécasse de mer bicéphale"] = {
1305978,
1305988,
},
["Baudroie ignoble"] = {
1305979,
1305989,
},
["Signe des Vols draconiques"] = {
1305981,
},
["Ensemble : atours ensorceleurs moussus"] = {
1306002,
},
["Collecter un symbole d’Halazzi, Loa de la chasse"] = {
1306005,
},
["Ensemble : atours ensorceleurs sélénites"] = {
1306009,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Ensemble : atours ensorceleurs écarlates"] = {
1306013,
},
["Test de sort déclenché"] = {
1306018,
},
["Ensemble : atours ensorceleurs automnaux"] = {
1306025,
},
["Récupérer un astéroïde aggloméré"] = {
1306027,
},
["Récupérer une bougie de rituel de l’Entortillâme"] = {
1306029,
},
["Récupérer une boîte aux lettres d’explorateur égaré"] = {
1306032,
},
["Récupérer une source à crochets venimeux"] = {
1306036,
},
["Récupérer un trophée doré de l’abîme Venimeux"] = {
1306039,
},
["Récupérer un trophée argenté de l’abîme Venimeux"] = {
1306041,
},
["Récupérer un trophée resplendissant de l’abîme Venimeux"] = {
1306043,
},
["Récupérer un pilier de l’île Annelée"] = {
1306045,
},
["Ensemble : atours ensorceleurs empourprés"] = {
1306050,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Lâcher le rocher"] = {
1306071,
1311720,
1311721,
},
["Explosion ailée sauvage"] = {
1306074,
},
["Implosion isolée"] = {
1306077,
1309532,
1309535,
},
["[DNT] Fairy Controller"] = {
1306091,
},
["Vigueur renouvelée"] = {
1306118,
},
["Cadavre calcifié"] = {
1306119,
1318329,
},
["Trouver un poisson"] = {
1306122,
},
["Titre : fidèle de la Lumière"] = {
1306123,
1307647,
},
["Ping de retrait de Soulèvement"] = {
1306130,
},
["Sol nécrotique"] = {
1306135,
},
["[DNT] Orweyna Grant EAB"] = {
1306146,
1306148,
1306149,
},
["Pouvoir divin : tempête"] = {
1306159,
},
["AI Brain - Gnarldin, Boar - SpellVisual: EmoteWork w/ Dust Cloud"] = {
1306163,
},
["[DNT] GI Message Cleansing Complete"] = {
1306176,
},
["Ping Ritual Bunny [DNT]"] = {
1306179,
},
["[DNT] Playing"] = {
1306184,
1306188,
1306189,
1306190,
1306191,
},
["Despawn Ritual Bunny Clone [DNT]"] = {
1306187,
},
["[DNT] Trigger Orweyna VO Encounter Fail"] = {
1306196,
},
["Crochet-Sinueux"] = {
1306197,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Ralliement des ancêtres"] = {
1306220,
},
["Mangeur malpropre"] = {
1306226,
1306227,
1306307,
1306330,
1306345,
},
["Éjection de putréfaction"] = {
1306231,
1306233,
1306244,
1306254,
1306261,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Invocation d’écho d’Azta’rec"] = {
1306256,
},
["Grâce de Kulzi"] = {
1306259,
1306260,
},
["Portée de l’échelle"] = {
1306263,
},
["Récupérer un pilier de l’autel crochu"] = {
1306276,
},
["Pas lourds"] = {
1306278,
1306279,
},
["Nouveaux poisons"] = {
1306290,
},
["Venin tournoyant"] = {
1306293,
1306295,
1306298,
1306306,
1306310,
},
["[DNT] Pong"] = {
1306296,
},
["[DNT] Doorway"] = {
1306302,
},
["[DNT] Bone Pile Boundary Trigger"] = {
1306313,
},
["Ensemble : grande tenue de faucon-dragon affolé par le venin"] = {
1306321,
},
["Destruction des œufs de la plateforme centrale"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Explosion avariée"] = {
1306347,
},
["Nostand"] = {
1306348,
},
["Ensemble : atours de lynx affolé par le venin"] = {
1306354,
},
["Ensemble : écailles d’aigle affolé par le venin"] = {
1306355,
},
["Ensemble : garde d’ours affolé par le venin"] = {
1306358,
},
["Possession d’un bol"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Spill [UNUSED]"] = {
1306377,
},
["Faim naissante"] = {
1306382,
1306383,
},
["Juvénile graisseux"] = {
1306387,
1306388,
},
["Œuf gras"] = {
1306389,
1316950,
},
["Doigts glissants"] = {
1306393,
},
["Haut fait commencé"] = {
1306395,
},
["Feu discordant"] = {
1306413,
1306414,
1306415,
},
["Quête terminée : Potentiel prismatique"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Possession d’une torche"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["Récupérer un parchemin tortollan perdu"] = {
1306457,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Maléfice : faucon-dragon"] = {
1306489,
1306491,
1307029,
},
["Récupérer un pin de Zul’Aman"] = {
1306493,
},
["Récupérer un glaive de maître-forge amani"] = {
1306496,
},
["Récupérer un râtelier de maître-forge amani"] = {
1306497,
1306559,
},
["Récupérer une truite enchantée des Chants éternels"] = {
1306500,
},
["Récupérer un harpon amani torsadé"] = {
1306501,
1306566,
},
["Récupérer une bouteille de capitaine d’exception"] = {
1306502,
},
["Récupérer une lampe d’extérieur en étherlume"] = {
1306503,
1306570,
},
["Récupérer un lapis amani perçant"] = {
1306504,
1306574,
},
["Récupérer une fresque amani commémorative"] = {
1306505,
},
["Récupérer une tablette amani gravée"] = {
1306506,
1309662,
},
["Récupérer un grenat amani grondant"] = {
1306507,
1309668,
},
["Récupérer un râtelier en peau de serpent étirée"] = {
1306509,
1306587,
},
["Récupérer un Moby monté"] = {
1306510,
1306589,
},
["Récupérer des draps roulés"] = {
1306511,
},
["Récupérer un sac à bandoulière tortollan"] = {
1306512,
1306595,
},
["[DNT] Increase Drumming"] = {
1306548,
1306593,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["Récupérer une lance décorative de maître-forge amani"] = {
1306554,
},
["Récupérer une fausse giclée de venin"] = {
1306557,
},
["Récupérer un masque maléficieux intense"] = {
1306561,
},
["Récupérer un poisson de puits du Vide enchanté"] = {
1306564,
},
["Récupérer un bateau en bouteille des Portvaillant"] = {
1306568,
},
["Récupérer un couchage de la Lame du Crépuscule"] = {
1306591,
},
["Récupérer une olivine amani opalescente"] = {
1306598,
},
["Arsenal : armes affolées par le venin"] = {
1306601,
},
["[DNT] Trigger Liadrin VO Ssscavenging"] = {
1306602,
},
["[DNT] Trigger Liadrin VO Fetid Roar"] = {
1306606,
},
["[DNT] Trigger Liadrin VO Regurgitate"] = {
1306612,
},
["[DNT] Trigger Liadrin VO Triple Shot"] = {
1306614,
},
["[DNT] Trigger Liadrin VO Encounter Failure"] = {
1306615,
},
["[DNT] Trigger Liadrin VO Encounter Success"] = {
1306616,
},
["[DNT] Trigger Liadrin VO Aggro"] = {
1306617,
},
["[DNT] Trigger Liadrin VO Player Killed"] = {
1306621,
},
["Guillotine parfaite"] = {
1306624,
},
["Teinture de logis violette"] = {
1306629,
},
["Fragment affolé par le venin"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Jaillissement crochet-venin"] = {
1306639,
},
["Teinture de logis noire"] = {
1306642,
},
["Serpent vaincu"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["[DNT]Zul'jan Transform Amani Nuke"] = {
1306652,
},
["Amulette de Naj’kula"] = {
1306654,
1306655,
1306656,
},
["[DNT] Boss 2 Trash Event Boss Invisible Cosmetic"] = {
1306658,
},
["[DNT] Boss 2 Trash Event Count Defeated Snakes"] = {
1306659,
},
["Spinning Weapon VFX"] = {
1306670,
1306671,
},
["Appel des vagues"] = {
1306673,
1306674,
1309613,
},
["Détecteur d’écrabouillage"] = {
1306688,
1310034,
1311983,
},
["Ula’took"] = {
1306694,
},
["Teinture de voyage tortollane"] = {
1306702,
},
["Coffre de voyage tortollan"] = {
1306703,
},
["Foyer de cuisson compact"] = {
1306704,
},
["Fondue demi-carapace"] = {
1306705,
},
["Souvenirs anciens de la mer"] = {
1306706,
},
["Babiole en verre marin"] = {
1306707,
},
["Réverbère en verre marin"] = {
1306708,
},
["Présentoir tortollan vide"] = {
1306709,
},
["Présentoir d’apothicaire tortollan"] = {
1306710,
},
["Présentoir de maçonnerie tortollan"] = {
1306711,
},
["Présentoir de collection tortollan"] = {
1306712,
},
["Sac en cuir marin"] = {
1306713,
},
["Sacoche en cuir marin"] = {
1306714,
},
["Bâche tortollane"] = {
1306715,
},
["Registre tortollan"] = {
1306716,
},
["Combiner des fragments de masque du maléfice troll"] = {
1306733,
},
["Récupérer une fresque « Invocation d’Ula’tek »"] = {
1306738,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Totem malveillant"] = {
1306746,
1306818,
1306819,
1306820,
},
["[DNT]Iku Transform"] = {
1306747,
},
["[DNT]Cover Despawn"] = {
1306748,
1306752,
},
["[DNT] Increase Max Health"] = {
1306766,
1308849,
},
["Récupérer une tasse à thé k’areshi"] = {
1306767,
},
["Récupérer une coupe de pierre draeneï"] = {
1306771,
},
["Portail de la couvée"] = {
1306774,
},
["Saut et charge vers emplacement"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Teinture de logis bleue"] = {
1306796,
},
["Teinture de logis marron"] = {
1306797,
},
["Teinture de logis verte"] = {
1306799,
},
["Teinture de logis orange"] = {
1306801,
},
["Teinture de logis rouge"] = {
1306802,
},
["Teinture de logis blanche"] = {
1306803,
},
["Teinture de logis jaune"] = {
1306804,
},
["Sceau d’Halazzi"] = {
1306805,
1313741,
},
["Sceau de Nalorakk"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Sceau de Jan’alai"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Trombe imminente"] = {
1306822,
},
["Vents régénérants"] = {
1306823,
},
["Explosion émergente"] = {
1306830,
1306831,
},
["Récupérer la fresque « Rage d’entravement »"] = {
1306832,
},
["Énergie du Vide instable"] = {
1306834,
1306842,
1306843,
1306867,
},
["Récupérer la fresque « L’Éveil de la faim »"] = {
1306839,
},
["Rituel totémique"] = {
1306844,
},
["Lève-carapace"] = {
1306848,
1306849,
1306850,
1306851,
},
["Afflux toxique"] = {
1306852,
1306853,
},
["Rayon toxique"] = {
1306854,
1306855,
1306856,
},
["Protection de garde"] = {
1306857,
1306858,
1306859,
1307405,
1307406,
1309824,
1311818,
},
["Potion de retour venimeux"] = {
1306865,
1307435,
},
["Infestation par le Vide"] = {
1306868,
},
["Infestation du Vide"] = {
1306869,
1307016,
},
["Parchemin tortollan en lambeaux"] = {
1306870,
},
["Orage sanguin"] = {
1306872,
1306876,
1313532,
1313533,
},
["[DNT]Player leave combat trigger"] = {
1306874,
},
["[DNT] Circle Aura"] = {
1306882,
},
["[DNT]Zul'jan Ritual"] = {
1306883,
},
["[DNT]Amani Sacrifice"] = {
1306884,
1306885,
},
["Comté-de-l’Or"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Phase 2 – Fin"] = {
1306904,
},
["Fossoyeuse"] = {
1306910,
1322545,
1322546,
},
["[DNT] Afflicted Soul Push Loot"] = {
1306917,
},
["[DNT] Tormented Soul Push Loot"] = {
1306918,
},
["[DNT] Drum Sound"] = {
1306921,
},
["Établissement d’un campement de Lune-d’Argent"] = {
1306929,
},
["Souvenir du passé de Lune-d’Argent"] = {
1306938,
},
["Bannière illustre de championnat venimeux"] = {
1306978,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Petit poisson"] = {
1306999,
1307046,
},
["DES ESSAIMS !"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Aqir d’élite"] = {
1307015,
},
["Tissetoiles"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Effets de naissance de l’esprit"] = {
1307041,
},
["Grosse vague"] = {
1307045,
1307047,
1307048,
1307049,
1307062,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Assaisonnement épicé"] = {
1307078,
},
["Pillage d’armes"] = {
1307085,
},
["Voir grand"] = {
1307087,
1307092,
},
["Frappe de garde-mort"] = {
1307088,
},
["Poids de la cupidité"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Cieux écrasants"] = {
1307102,
1307108,
1307113,
1307142,
1307150,
},
["Imbibition venimeuse supérieure"] = {
1307114,
1307115,
},
["Griffe pourrissante"] = {
1307119,
1307120,
},
["Invocation de cobras"] = {
1307122,
1307147,
},
["Dissolution de chair"] = {
1307131,
},
["Jaillissement visqueux"] = {
1307134,
1307138,
1307146,
},
["Échos spectraux"] = {
1307139,
1307143,
},
["Empressement du prédateur"] = {
1307141,
},
["Imperturbable"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Victime d’un enlèvement"] = {
1307160,
},
["Foulée du Vide"] = {
1307163,
1307217,
},
["Textes turgescents"] = {
1307164,
1307180,
},
["Éventail de crochets"] = {
1307169,
1307280,
},
["Torrent de venin"] = {
1307170,
},
["Repos grandiloquent"] = {
1307194,
1307196,
},
["Empreinte liée à la terre"] = {
1307202,
1307205,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Giclée de venin"] = {
1307222,
},
["Soins de prêtresse"] = {
1307233,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Annihilation de voile du Vide"] = {
1307283,
1307323,
},
["Laser tellurique"] = {
1307304,
1307422,
1307434,
},
["Récupérer un crâne entortillâme"] = {
1307311,
},
["Récupérer une mâchoire entortillâme"] = {
1307313,
},
["Récupérer un autel de la corrosion"] = {
1307326,
},
["Ki’clak"] = {
1307328,
},
["Visage entoilé"] = {
1307353,
},
["Trigger Jeytha 02"] = {
1307355,
},
["ENLEVEZ-MOI ÇA !"] = {
1307357,
},
["Criez"] = {
1307360,
},
["Instincts meurtriers"] = {
1307361,
},
["[DNT] Ignited"] = {
1307377,
},
["Allumage de torche"] = {
1307379,
},
["File d’attente pour Le cœur d’Ula’tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Paiement"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Assaut fervent"] = {
1307438,
1307539,
1307540,
1307542,
1307550,
1312370,
1312371,
1312372,
1312373,
1312374,
},
["Phalange militante"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Hymne de l’impérissable"] = {
1307441,
1307522,
1307523,
1307524,
1307525,
1307528,
},
["Venithe insidieuse"] = {
1307442,
},
["Délivrance venimeuse"] = {
1307444,
1311917,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Activation de hauts faits"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Raffinage de verre cristallin |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Raffinage de pierre voile-de-brune |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["Ruine du seigneur des maléfices"] = {
1307470,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Piétinement foudroyant"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Briser le mur de glace"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["[DNT] Puck Root"] = {
1307541,
},
["Masque ardent"] = {
1307545,
1307548,
},
["Frappes spirituelles"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Envenimement de masse"] = {
1307567,
},
["Barrière entortillâme"] = {
1307578,
1307650,
},
["Cloche emplumée"] = {
1307581,
1307582,
},
["Crachat brûlant"] = {
1307600,
1307603,
},
["Coquille nocive"] = {
1307612,
1307613,
1307617,
},
["Collecter un trophée de chasse aqir"] = {
1307620,
},
["Œufs frémissants"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Éclaboussure nocive"] = {
1307635,
},
["Inoffensif"] = {
1307636,
},
["Influence de la Némésis"] = {
1307638,
},
["Purificateur latent"] = {
1307640,
1307641,
1307767,
},
["[DNT] Energy Generation"] = {
1307642,
1307708,
},
["Influence perturbatrice"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Lame de la matriarche des Chevaliers de sang"] = {
1307646,
},
["[DNT]Check encounter"] = {
1307648,
},
["AI Brain - Ula'tek, T3 - Spell Visual: Sleep"] = {
1307681,
},
["Skeleton Pirate Name Override [DNT]"] = {
1307682,
1307683,
1307684,
1307685,
1307686,
1307687,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Fish: Summon"] = {
1307688,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Banana: Summon"] = {
1307691,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Banana"] = {
1307692,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Fish"] = {
1307695,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Fish"] = {
1307705,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Banana"] = {
1307706,
},
["[DNT] Energy Nil"] = {
1307709,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Terrain d’entraînement – Arène"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Étui de hache aiguisée"] = {
1307775,
1307776,
1307781,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Sombre redirection"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Traque venimeuse"] = {
1307823,
},
["Volatilité débordante"] = {
1307833,
},
["Citrus"] = {
1307843,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Récupérer une petite dalle en bois"] = {
1307851,
},
["Récupérer une grande dalle en bois"] = {
1307853,
},
["Récupérer une petite dalle triangulaire en bois"] = {
1307855,
},
["Récupérer une grande dalle triangulaire en bois"] = {
1307857,
},
["Récupérer une colonne ronde haute en bois"] = {
1307859,
},
["Récupérer une colonne ronde courte en bois"] = {
1307861,
},
["Récupérer une colonne carrée courte en bois"] = {
1307863,
},
["Récupérer une colonne carrée haute en bois"] = {
1307865,
},
["Récupérer une petite dalle murale en bois"] = {
1307867,
},
["Récupérer une grande dalle murale en bois"] = {
1307869,
},
["Récupérer un escalier large en bois"] = {
1307871,
},
["Récupérer un escalier en colimaçon en bois"] = {
1307873,
},
["Grenouille venimeuse"] = {
1307875,
},
["Expéditions sur l’île Annelée"] = {
1307877,
},
["Incident de rituel"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["Piétinement vorace"] = {
1307894,
1307899,
1307915,
1310413,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Marmite à bougie des Dédales"] = {
1307900,
},
["Creuse-truc kobold"] = {
1307901,
},
["Décoction de chaudron"] = {
1307902,
},
["Siège-truc kobold"] = {
1307903,
},
["Sur-lumière sur-éclairante"] = {
1307904,
},
["Petite bougie des Dédales"] = {
1307905,
},
["Coups critiques maudits par le venin"] = {
1307906,
1307910,
1317036,
},
["Bougie moyenne des Dédales"] = {
1307907,
},
["Grande bougie des Dédales"] = {
1307908,
},
["Triple grande bougie des Dédales"] = {
1307909,
},
["Cage à bougies"] = {
1307911,
},
["Trésor kobold brûlant"] = {
1307912,
},
["Cabane kobold coriace"] = {
1307913,
},
["Caisse kobold confortable"] = {
1307914,
},
["Corde longuemèche"] = {
1307917,
},
["Corde longuemèche pendante"] = {
1307918,
},
["Corde longuemèche suspendue"] = {
1307920,
},
["Maîtrise maudite par le venin"] = {
1307922,
1307923,
},
["Livre d’histoires"] = {
1307925,
},
["Hâte maudite par le venin"] = {
1307927,
1307928,
},
["Murloc en peluche"] = {
1307929,
},
["Jeter la peluche"] = {
1307930,
1307932,
},
["Joie"] = {
1307933,
1307934,
},
["[DNT] Check Cultists"] = {
1307935,
},
["[DNT] Missed"] = {
1307937,
},
["[DNT] Cosmetic FX"] = {
1307938,
},
["Récupérer une bâche tortollane"] = {
1307947,
},
["Récupérer une sacoche d’érudition tortollane"] = {
1307950,
},
["Récupérer un sac en cuir marin"] = {
1307953,
},
["Récupérer un présentoir de collection tortollan"] = {
1307955,
},
["Récupérer un présentoir de maçonnerie tortollan"] = {
1307957,
},
["Récupérer un présentoir d’apothicaire tortollan"] = {
1307960,
},
["Récupérer un présentoir tortollan vide"] = {
1307963,
},
["Récupérer un réverbère en verre marin"] = {
1307965,
},
["Récupérer une babiole en verre marin"] = {
1307968,
},
["Récupérer des souvenirs anciens de la mer"] = {
1307970,
},
["Récupérer une fondue demi-carapace"] = {
1307972,
},
["Récupérer un foyer de cuisson compact"] = {
1307974,
},
["Récupérer un coffre de voyage tortollan"] = {
1307976,
},
["Récupérer une teinture de voyage tortollane"] = {
1307978,
},
["Récupérer une marmite à bougie des Dédales"] = {
1307980,
},
["Récupérer un creuse-truc kobold"] = {
1307982,
},
["Récupérer un siège-truc kobold"] = {
1307984,
},
["Récupérer une sur-lumière sur-éclairante"] = {
1307986,
},
["Récupérer une petite bougie des Dédales"] = {
1307988,
},
["Récupérer une bougie moyenne des Dédales"] = {
1307990,
},
["Récupérer une grande bougie des Dédales"] = {
1307992,
},
["Récupérer une triple grande bougie des Dédales"] = {
1307994,
},
["Récupérer une cage à bougies"] = {
1307996,
},
["Récupérer un trésor kobold brûlant"] = {
1307998,
},
["Récupérer une cabane kobold coriace"] = {
1308000,
},
["Récupérer une caisse kobold confortable"] = {
1308002,
},
["Récupérer une corde longuemèche"] = {
1308004,
},
["Récupérer une corde longuemèche pendante"] = {
1308006,
},
["Récupérer une corde longuemèche suspendue"] = {
1308008,
},
["Recommandation d’Abdumati"] = {
1308010,
},
["Pierre de Gral grasse et visqueuse"] = {
1308012,
},
["Saumon de minuit de 22 kg"] = {
1308013,
},
["Perche du Vide pourrissante"] = {
1308014,
},
["Gestation de masse"] = {
1308036,
1308037,
1308038,
},
["Couvée rampante"] = {
1308039,
1308040,
1308391,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Repoussement de masse"] = {
1308064,
1308078,
1320438,
},
["Jeytha Dummy 05 (DNT)"] = {
1308072,
},
["[DNT] Cursed Curios - Scenario Entry - Void"] = {
1308073,
},
["Jeytha Dummy 06 (DNT)"] = {
1308077,
},
["Fouisseurs aqir"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["Coup bas empoisonné"] = {
1308100,
},
["[DNT] Cursed Curios - Scenario Entry - Nerubian"] = {
1308112,
},
["Repeatable Treasure - Cover Spell [DNT"] = {
1308115,
},
["[DNT] Screen Effect - Nerubians"] = {
1308119,
},
["Décideur d’affixes"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Monstres entoilés"] = {
1308139,
},
["Cytotoxine"] = {
1308148,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Conduit des rêves"] = {
1308176,
},
["[DNT] Cursed Curios - Scenario Entry - Dragonkin"] = {
1308260,
},
["(DNT)"] = {
1308262,
},
["[DNT] Cursed Curios - Scenario Entry - Old Gods"] = {
1308274,
},
["Récupérer une caisse de la fête des Brasseurs"] = {
1308292,
},
["Récupérer une bannière de la fête des Brasseurs traditionnelle"] = {
1308294,
},
["Récupérer une clôture de la fête des Brasseurs"] = {
1308296,
},
["Récupérer un piquet de la fête des Brasseurs"] = {
1308298,
},
["Récupérer une couronne suspendue de la fête des Brasseurs"] = {
1308300,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, A"] = {
1308305,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, B"] = {
1308306,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, C"] = {
1308307,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, D"] = {
1308308,
},
["Représailles malveillantes"] = {
1308311,
1308321,
1308323,
},
["Ping Reset to Trapped Spirits on Boss Despawn [DNT]"] = {
1308312,
},
["Ping Reset to Trapped Thaze'ala on Boss Despawn [DNT]"] = {
1308313,
},
["Ping Reset to Dead Phase 1 Boss on Phase 2 Boss Despawn [DNT]"] = {
1308314,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Event"] = {
1308315,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Periodic"] = {
1308316,
},
["[DNT] Destroy Water and Corruption"] = {
1308322,
},
["12.1 Delves - Fungarians03 - V04 - Altar, Dupe: Area Trigger, Periodic > Targeting > Missile"] = {
1308331,
},
["[DNT] Holiday - Outfit"] = {
1308347,
},
["Éveil de la couvée"] = {
1308355,
1308356,
1308481,
1308482,
},
["Évêque sanglant"] = {
1308368,
1322480,
1329151,
},
["Explosion viscérale"] = {
1308385,
1308386,
1308389,
},
["Fusée d’appoint de Mécarouille perdue dans la phase"] = {
1308395,
},
["Appel entendu"] = {
1308399,
1308647,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Annulation : propulseur"] = {
1308408,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Quête du terrain d’entraînement"] = {
1308434,
1308654,
},
["[DNT]Malacrass Intro"] = {
1308443,
},
["[DNT]Malacrass Transform"] = {
1308444,
},
["Allocutaire"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
},
["Couverture d’ombre"] = {
1308499,
},
["[DNT] Amani Exile's Words"] = {
1308500,
},
["[DNT] Worn Tablet"] = {
1308501,
},
["[DNT] Abandoned Tablet"] = {
1308502,
},
["Malédiction !"] = {
1308503,
},
["[DNT] Message in a Bottle"] = {
1308504,
},
["[DNT] Oily Black Stone"] = {
1308505,
},
["[DNT] Forum Rules"] = {
1308506,
},
["[DNT] Survival Journals"] = {
1308507,
},
["[DNT] Zandalari Logbook"] = {
1308508,
},
["[DNT] Profaned Plaque"] = {
1308509,
},
["Tranchant contaminé"] = {
1308512,
1308518,
},
["Esprit garde farouche"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Maudit expulsé"] = {
1308538,
1308549,
1308566,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["Fosse du Carnage"] = {
1308544,
},
["Absorption de malédiction"] = {
1308552,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Fragment d’éclat d’ombre"] = {
1308559,
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Colère détortillée"] = {
1308583,
1308711,
},
["Potion de non-mort liquide"] = {
1308590,
1308593,
1308594,
},
["Un froid ancien"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Apparition de joyaux"] = {
1308613,
},
["Froid revigorant"] = {
1308624,
},
["Taille de géant – 300 %"] = {
1308642,
},
["Enracinement logesang"] = {
1308655,
},
["À glacer le sang"] = {
1308659,
},
["Sang des Dieux très anciens"] = {
1308670,
1316679,
},
["Fragment d’éclipse"] = {
1308671,
1308672,
1308673,
1308674,
1314849,
},
["Éclat perdu"] = {
1308675,
},
["Lame des Entortillâmes maudite"] = {
1308693,
},
["Froid débilitant"] = {
1308699,
},
["Pousses d’esprit"] = {
1308717,
},
["Bon repos"] = {
1308719,
},
["Assaut rageracine"] = {
1308722,
1308737,
1308747,
},
["Immunité de boss de raid – effet de purge d’immunités"] = {
1308723,
},
["Bière de l’au-delà"] = {
1308734,
},
["Expulsion de la malédiction"] = {
1308755,
},
["[DNT] Set Weekly Bit"] = {
1308759,
},
["[DNT]Zul'jan RP Completed Checker"] = {
1308774,
},
["[DNT] Scenario Entry Credit"] = {
1308776,
},
["[DNT] Scenario Entry Credit Aura"] = {
1308780,
},
["[DNT]Nek'zali Spawn Checker"] = {
1308783,
1308787,
},
["[DNT] Corruption Cancellation - Cover"] = {
1308795,
},
["Familier masque maléficieux ardent"] = {
1308804,
},
["Invocation d’un familier masque maléficieux ardent"] = {
1308805,
},
["Bouclier de racines"] = {
1308826,
},
["Surmenage"] = {
1308827,
},
["Appât déroutant"] = {
1308829,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Annulation d’Averse de sang"] = {
1308871,
},
["Porte du Néant"] = {
1308872,
1308873,
1308874,
1308878,
1308879,
1310702,
},
["Éclats du Néant"] = {
1308880,
1308881,
},
["[DNT] Death Teleport Checker"] = {
1308925,
},
["[DNT] Death Teleport - 1"] = {
1308926,
},
["Open Index of Anguish (DNT)"] = {
1308928,
},
["[DNT] Death Teleport - 2"] = {
1308932,
},
["Suppression de fatigue"] = {
1308938,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Bourse corrodée de sous-pièces d’archéologue"] = {
1308957,
},
["Familier masque maléficieux gelé"] = {
1308967,
1309122,
},
["Familier masque maléficieux foudroyant"] = {
1308968,
},
["Invocation d’un familier masque maléficieux foudroyant"] = {
1308972,
},
["Invocation d’un familier masque maléficieux gelé"] = {
1308981,
1309121,
},
["Vents algides d’Atal’Utek"] = {
1308984,
},
["Generic Spell"] = {
1308998,
1313420,
1313667,
1314381,
1314387,
1314394,
1314397,
1314434,
1314435,
1314451,
1314534,
1314535,
1314536,
1314537,
1314538,
1314539,
1314844,
1314909,
1315222,
1315223,
1315224,
1315225,
1315525,
1315786,
1315787,
1316706,
1316707,
1316739,
1316793,
1316795,
1316796,
1316798,
1317008,
1317009,
1317010,
1317287,
1317289,
1317568,
1318271,
1318272,
1318313,
1318382,
1319361,
1320151,
1320152,
1320167,
1320168,
},
["Emprise inéluctable"] = {
1309006,
1309008,
},
["Amadouer la gelée"] = {
1309022,
},
["Griffe éclaboussante"] = {
1309040,
1309055,
1309056,
},
["Rappel de venin"] = {
1309057,
},
["Interruption de purge"] = {
1309065,
},
["[DNT] Cursed Curios - Get Status"] = {
1309084,
},
["[DNT] Cursed Sarcophagus Aura"] = {
1309087,
},
["[DNT] Curse Energy Deposit"] = {
1309095,
1309096,
},
["Récupérer une bougie multicolore"] = {
1309097,
},
["[DNT] Corruption Cancellation - 5"] = {
1309126,
},
["[DNT] Corruption Cancellation - 15"] = {
1309129,
},
["[DNT]Hidden Amani Spirit"] = {
1309130,
},
["[DNT] Corruption Cancellation - 25"] = {
1309131,
},
["[DNT] Corruption Cancellation - 35"] = {
1309132,
},
["[DNT] Corruption Cancellation - 45"] = {
1309133,
},
["[DNT] Corruption Cancellation - 55"] = {
1309134,
},
["[DNT] Corruption Cancellation - 65"] = {
1309136,
},
["[DNT] Corruption Cancellation - 75"] = {
1309137,
},
["Quest Generic - CoreFX Utility Stand Here - Quest Area Trigger [DNT]"] = {
1309138,
},
["Monture venimeuse de joaillerie"] = {
1309139,
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Indice"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Sécrétion caustique"] = {
1309174,
1309211,
1309218,
1309235,
},
["P’tit balèze"] = {
1309175,
},
["Kyste virulent"] = {
1309255,
},
["Secousse sauvage"] = {
1309260,
1309264,
},
["Venithe ascendante"] = {
1309282,
},
["Garde de commandant"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Ascendant forgé dans le venin"] = {
1309290,
1309291,
1309292,
},
["[DNT] Disable Culture Interacts"] = {
1309294,
},
["[DNT]Su'mekaya Comforted"] = {
1309299,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["[DNT] 12.1 Raid - Sound Squisher"] = {
1309306,
},
["[DNT]Rah'ven Comforted"] = {
1309307,
},
["[DNT]Babooi'jin Comforted"] = {
1309308,
},
["[DNT]Vola'ni Comforted"] = {
1309311,
},
["Charme d’inversion"] = {
1309312,
},
["[DNT]Momo'jin Comforted"] = {
1309313,
},
["[DNT]Haka'li Comforted"] = {
1309314,
},
["[DNT]Jino'ka Comforted"] = {
1309316,
},
["[DNT]Kora'man Comforted"] = {
1309317,
},
["Chevaucheur ensorceleur hivernal"] = {
1309340,
},
["Tempête grouillante"] = {
1309352,
1309361,
1309367,
1309383,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["[DNT] Portal Part 2"] = {
1309370,
},
["[DNT] Portal Part 3"] = {
1309372,
},
["[DNT] Candle 2. Blue Flame"] = {
1309384,
},
["[DNT] Brewfest Serving Platter"] = {
1309386,
},
["Serpent étrangleur"] = {
1309387,
},
["Rituel d’inversion"] = {
1309390,
},
["Tortollan Glasses [DNT]"] = {
1309392,
},
["Pirate Crew (Bandana, Blue) [DNT]"] = {
1309393,
},
["Tortollan Eyepatch [DNT]"] = {
1309396,
},
["EXP du périple du labyrinthe"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
},
["Tornade virulente"] = {
1309415,
1309416,
},
["[DNT] Reverse Frog Missile"] = {
1309417,
},
["[DNT] Frog Storm"] = {
1309419,
1309650,
},
["[DNT] Plinth 2. Blue Flame"] = {
1309424,
},
["[DNT] Use Charm Indicator"] = {
1309427,
},
["[DNT] Miniboss Totem Check For Achievement Aura"] = {
1309433,
},
["Fragment de bouclier de la porte-lumière"] = {
1309434,
1309441,
1309526,
1309682,
},
["Nightmare I [DNT]"] = {
1309444,
},
["Hard I [DNT]"] = {
1309447,
},
["Nightmare II [DNT]"] = {
1309448,
},
["Hard II [DNT]"] = {
1309449,
},
["Nightmare III [DNT]"] = {
1309453,
},
["Hard III [DNT]"] = {
1309456,
},
["[DNT] Naga Boss - Entrance Spell 01 - Jump"] = {
1309458,
},
["Récupérer une couette lisérée de Ruisselune"] = {
1309460,
},
["Récupérer un panier de fleurs de la ferme des Jansen"] = {
1309464,
},
["Récupérer un fauteuil à bascule de la colline des Sentinelles"] = {
1309466,
},
["Récupérer un extracteur à jus du verger de Demont"] = {
1309469,
},
["Flaque nocive"] = {
1309471,
},
["Récupérer une lampe des moissons de la marche de l’Ouest"] = {
1309473,
},
["Récupérer une selle des écuries Maxwell"] = {
1309475,
},
["Récupérer un tracteur de Torquelada"] = {
1309477,
},
["Récupérer un tapis d’automne tissé des Saldean"] = {
1309479,
},
["Récupérer un trio de citrouilles de la ferme de Froncebouille"] = {
1309481,
},
["Récupérer un chapelet d’épis de la ferme des Molsen"] = {
1309484,
},
["Récupérer un vieux lierre rampant de Ruisselune"] = {
1309486,
},
["Récupérer un cabanon de ferme de la marche de l’Ouest"] = {
1309489,
},
["Récupérer une table de pique-nique de la colline des Sentinelles"] = {
1309492,
},
["Récupérer une vieille fenêtre diurne de Ruisselune"] = {
1309494,
},
["Images réfractives"] = {
1309497,
},
["Venithes ascendantes"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Étrange"] = {
1309519,
},
["[DNT] Inverted Infusion Totem"] = {
1309528,
},
["[DNT] Devolving"] = {
1309537,
1309538,
1313161,
},
["[DNT] Naga Boss - Entrance Spell 03"] = {
1309542,
1309543,
},
["[DNT] Null Space Entry"] = {
1309560,
1309561,
},
["Vérification des personnages-joueurs – 100 m"] = {
1309566,
1309571,
},
["Paquet de bataillon d’écus de brume héroïques"] = {
1309600,
},
["Paquet de bataillon d’écus de brume de vétéran"] = {
1309609,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Rage d’hash’ey"] = {
1309632,
},
["Nettoyage de poisson"] = {
1309656,
},
["Récupérer une fresque « Regard maudit d’Ula’tek »"] = {
1309657,
},
["Récupérer une barricade de défense venimeuse"] = {
1309683,
},
["Invoquer le mutagéniteur menaçant – Son uniquement"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Marque d’Halazzi"] = {
1309717,
},
["Mutation virulente"] = {
1309738,
1309742,
1310544,
1310554,
1310555,
1312487,
1312496,
1312565,
},
["[DNT] Speach Blocker"] = {
1309743,
},
["À genoux et tenir une torche"] = {
1309750,
},
["Venin mutagène"] = {
1309758,
1309759,
1309953,
1309956,
1309959,
1310498,
1310691,
},
["Réfraction"] = {
1309786,
1309787,
},
["Réfraction amplifiée"] = {
1309793,
},
["Tame Beast - DEBUG"] = {
1309800,
},
["Restes dérangeants"] = {
1309802,
1310094,
1310095,
},
["Ping Commander [DNT]"] = {
1309815,
},
["Push Loot - Corrosive Coin [DNT]"] = {
1309817,
},
["Blessed Victory [DNT]"] = {
1309825,
},
["Victoire bénie"] = {
1309826,
1309827,
},
["Piste d’Halazzi"] = {
1309828,
},
["Charme de force de Nalorakk"] = {
1309830,
},
["Plumes d’Akil’zon"] = {
1309831,
},
["Soutien de souvenir"] = {
1309839,
},
["Rite de la flamme de Jan’alai"] = {
1309844,
},
["Carreau meurtrier"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Cachet de l’éclipse imminente"] = {
1309868,
},
["Empêcher la fin"] = {
1309909,
1309963,
},
["Composant de rituel"] = {
1309910,
},
["Starvation Effigy FX"] = {
1309911,
},
["[DNT] Tokens"] = {
1309912,
},
["<DNT> Enter Follower Dungeon - Altar of Fangs"] = {
1309915,
},
["Rugissement algide"] = {
1309919,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Application de composant"] = {
1309923,
},
["Récupérer des souvenirs envoûtants de la mer"] = {
1309929,
},
["Guillotine !"] = {
1309940,
1309944,
},
["Récupérer un étui à parchemin tortollan protégé"] = {
1309942,
},
["Hiver rude"] = {
1309947,
1309951,
1309964,
},
["Récupérer une ébauche de chercheur"] = {
1309948,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Nettoyage des flaques de cire"] = {
1309960,
},
["Cire nettoyée"] = {
1309961,
},
["[DNT] Ping Wax Sculptor: Cool Rock [cost: 1]"] = {
1309966,
},
["[DNT] Ping Wax Sculptor: Boot [cost: 1]"] = {
1309968,
},
["[DNT] Ping Wax Sculptor: Cooler Rock [cost: 1]"] = {
1309971,
},
["[DNT] Ping Wax Sculptor: Cheese [cost: 1]"] = {
1309972,
},
["[DNT] Ping Wax Sculptor: Goblet [cost: 1]"] = {
1309974,
},
["[DNT] Spirit Cosmetic"] = {
1309977,
1310223,
},
["[DNT] Summon Cursed Spirit"] = {
1309984,
},
["[DNT] Summon Uncursed Spirit"] = {
1309985,
},
["Élixir de mutation"] = {
1310012,
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Malédiction corrompue"] = {
1310017,
},
["Aide de sentinelle antique"] = {
1310018,
},
["Poursuite démente"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Fracture de relique"] = {
1310027,
1310028,
1310031,
1311587,
},
["Masque effrayant"] = {
1310032,
},
["Téléportation (en fin de combat)"] = {
1310035,
1310036,
1310037,
1310634,
},
["Téléportation (en cas de victoire au combat)"] = {
1310038,
1310039,
1310040,
},
["Leurre inquiétant"] = {
1310061,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Fléau couvacide"] = {
1310088,
},
["Ripaille"] = {
1310096,
},
["Détonation corrompue"] = {
1310105,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Rempart amani septentrional"] = {
1310125,
},
["Fusée de traque"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["Avant-poste amani oriental"] = {
1310136,
},
["[DNT] Cutscene Viewed"] = {
1310145,
},
["[DNT] Flightmaster Interact"] = {
1310172,
1310174,
1310175,
1310176,
1310177,
1310178,
},
["Ensemble : costume sombre de chasse à la sorcière"] = {
1310182,
},
["Ensemble : costume sylvestre de chasse à la sorcière"] = {
1310187,
},
["Ensemble : costume ensanglanté de chasse à la sorcière"] = {
1310188,
},
["Ensemble : costume d’ivoire de chasse à la sorcière"] = {
1310192,
},
["Récupérer un paillasson de la BlizzCon"] = {
1310204,
},
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Autel de la corrosion"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["[DNT] Warm Hands"] = {
1310231,
},
["Pierre de foyer essaimante"] = {
1310234,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Transformation de pierre de foyer essaimante"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Regel rapide"] = {
1310248,
},
["Lame-phénix luminescente"] = {
1310252,
1310255,
1310258,
},
["Mélange inachevé"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["Flammes d’Ula’tek"] = {
1310287,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Apparition de butin"] = {
1310312,
},
["Vide curatif"] = {
1310324,
},
["Annulation des scènes"] = {
1310351,
},
["Atrophie toxique"] = {
1310358,
1310547,
1310666,
1310974,
},
["Les caveaux d’Atal’Utek"] = {
1310359,
},
["Dette de sang"] = {
1310372,
},
["Quêtes répétables"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Vitesse modifiée : 100 %"] = {
1310383,
},
["Ensemble : uniforme de chef de cuisine"] = {
1310399,
},
["Collecter un sceau de Kith’ix"] = {
1310400,
},
["Tentacule de l’horreur distordue"] = {
1310404,
1310446,
1310830,
},
["Ensemble : uniforme de sous-chef"] = {
1310405,
},
["Ensemble : uniforme de grillardin"] = {
1310406,
},
["Ensemble : uniforme de maître pâtissier"] = {
1310409,
},
["Ensemble : uniforme de saucier"] = {
1310410,
},
["Ensemble : uniforme de chef cuistot"] = {
1310411,
},
["Puissance dévastatrice"] = {
1310414,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Attitude amicale"] = {
1310432,
},
["Rune de Vantus : Nymrissa Mande-vagues"] = {
1310437,
1310439,
},
["Ghost Visual Cosmetics"] = {
1310452,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["Lumière inférieure de Jan’alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Cascade toxique"] = {
1310511,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Réinitialisation du combat de Mannoroth"] = {
1310545,
},
["Appel des Skardyns"] = {
1310549,
},
["Résister"] = {
1310550,
},
["Vernis venimeux de conquérant"] = {
1310575,
},
["Laque venimeuse de conquérant"] = {
1310578,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Arsenal : armes de l’équipe de reconnaissance 7"] = {
1310620,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Terrain d’entraînement"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Préparatifs sanglants"] = {
1310665,
},
["Préparatifs enflammés"] = {
1310670,
},
["Préparatifs enténébrés"] = {
1310672,
},
["Conscription glacée"] = {
1310674,
1310682,
1310688,
},
["Trait de venin"] = {
1310680,
1310683,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Carquois de l’équipe de reconnaissance 7"] = {
1310689,
},
["Horions statiques"] = {
1310692,
1310693,
},
["Résonance malveillante"] = {
1310732,
1310733,
1310734,
1310744,
1312132,
},
["[DNT]Bronze Affix Block Marker"] = {
1310743,
},
["[DNT] Arrow Renderer"] = {
1310749,
},
["[DNT] Arrow"] = {
1310750,
},
["Heurts lourds"] = {
1310754,
1310755,
},
["Énergie nécrotique"] = {
1310756,
1310757,
1310758,
},
["Explosion purulente"] = {
1310763,
},
["Ramasser la larme de Jan’alai"] = {
1310768,
},
["Transporter la larme de Jan’alai"] = {
1310771,
1327707,
},
["Amuse-gueule croustillant"] = {
1310824,
1310825,
},
["Pierre de foyer maudite des forêts"] = {
1310840,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Soupe somptueuse"] = {
1310952,
1310955,
},
["Amas savoureux"] = {
1310956,
1310957,
},
["Collecter un tapis en zhévrin"] = {
1310965,
},
["Quête terminée – Venithe déverrouillée"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Dessert gélatineux"] = {
1310977,
1310978,
},
["Anneau funeste"] = {
1310985,
1310986,
1310987,
1310988,
},
["Masque de Loa des ours"] = {
1311005,
},
["Masque de Loa des lynx"] = {
1311006,
},
["Masque de Loa des faucons-dragons"] = {
1311008,
},
["[DNT] Toss Ball"] = {
1311009,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Jump"] = {
1311013,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Finish"] = {
1311016,
},
["Pêche maudite"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Possession de Hoji"] = {
1311066,
1311078,
},
["Récupérer un ancien tome d’Uldaman"] = {
1311069,
},
["Récupérer une statue d’Uldaman brisée"] = {
1311071,
},
["[DNT] I dropped you"] = {
1311076,
},
["Clou acéré"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["Ensemble : couvre-chef noir de narration"] = {
1311548,
},
["Ensemble : couvre-chef sombre de narration"] = {
1311549,
},
["Ensemble : couvre-chef vert de narration"] = {
1311550,
},
["Ensemble : couvre-chef cramoisi de narration"] = {
1311552,
},
["Ensemble : couvre-chef bleu de narration"] = {
1311553,
},
["Ensemble : couvre-chef marron de narration"] = {
1311554,
},
["Ensemble : couvre-chef blanc de narration"] = {
1311555,
},
["Zul’jan"] = {
1311566,
},
["[DNT] Credit Visual Cover"] = {
1311577,
},
["[DNT] Credit Visual"] = {
1311578,
},
["Nervure chancreuse"] = {
1311600,
1311602,
1311609,
1317955,
},
["Broyeur de hache"] = {
1311619,
},
["[DNT] AI Controller"] = {
1311636,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Invocation d’autel de Gouffre"] = {
1311713,
},
["Orbe de perturbation"] = {
1311726,
1311747,
1311750,
1311752,
},
["Explosion perturbante"] = {
1311730,
},
["Mains poussiéreuses"] = {
1311761,
},
["Invocation d’un archer squelette"] = {
1311773,
},
["Éruption d’os"] = {
1311774,
1311775,
},
["Malédiction de coopération"] = {
1311795,
1311798,
1311800,
},
["Contrôleur de lien de masque"] = {
1311796,
},
["Gestionnaire de combat"] = {
1311811,
1311813,
1311816,
},
["Récupérer du fil venimeux"] = {
1311824,
},
["Récupérer un globule venimeux"] = {
1311828,
},
["Récupérer un champignon puant d’Atal’Utek"] = {
1311831,
},
["Récupérer du lierre d’Atal’Utek"] = {
1311833,
},
["Anneau de sang"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Animation de boucher"] = {
1311846,
1311847,
},
["Flanquer"] = {
1311848,
1311849,
},
["[DNT] Birth"] = {
1311856,
1313987,
1313988,
1313989,
1313990,
1314006,
1314008,
1322690,
1322691,
1322692,
1322693,
1322694,
},
["Réanimation de morts-vivants"] = {
1311857,
1311860,
1314348,
1314357,
},
["Récupérer un parchemin mural de rituel sinistre"] = {
1311878,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Sombres vagues"] = {
1311923,
1311933,
},
["Pierre de foyer de tissombre"] = {
1311934,
},
["Entrer dans le raid de l’abîme Venimeux en mode histoire"] = {
1311939,
},
["Récupérer une cache corrosive"] = {
1311944,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Voracité hédonique"] = {
1311969,
},
["Récupérer un conte du premier chef de guerre"] = {
1311970,
1311972,
},
["[DNT] Exit Vehicle Teleport"] = {
1311990,
1311991,
},
["[DNT] Cancel Staff"] = {
1311993,
1311994,
1311995,
1311996,
},
["Phase 2 terminée"] = {
1312000,
},
["Émote aléatoire lors du « plongeon » d’œuf funécaille"] = {
1312001,
},
["[DNT] Dust-Hands [Marker]"] = {
1312003,
},
["[DNT] Highlight Drop Icon"] = {
1312004,
},
["[DNT] Clear Dust-Hands [Marker]"] = {
1312005,
},
["[DNT] Cancel Force Visible"] = {
1312006,
},
["[DNT] Cancel Carry Auras"] = {
1312014,
},
["Lumière de Jan’alai"] = {
1312018,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Grondement d’âme"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Cascade de feu"] = {
1312068,
1312072,
1312073,
1312075,
1312076,
1312077,
},
["Première transition"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Voilesprit"] = {
1312131,
},
["Modifier la couleur de la barre de mana (Sacré)"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Acides explosifs"] = {
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Heurtoir d’éveil"] = {
1312146,
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["Jaune d’œuf rance"] = {
1312150,
},
["Collecter un capturêve imprégné d’anima"] = {
1312186,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Collecter un pylône sancteforge protégé"] = {
1312254,
},
["Dummy Cast on Area Trigger Creator"] = {
1312263,
},
["[DNT] Lighting"] = {
1312265,
},
["[DNT] Break Stone"] = {
1312322,
1312323,
},
["[DNT]Hoji Whirlwind"] = {
1312349,
},
["[DNT]Hoji Roll"] = {
1312350,
},
["[DNT]Hoji Confused"] = {
1312351,
},
["[DNT] DEBUG"] = {
1312365,
},
["Couche miasmatique"] = {
1312366,
},
["Lames divines"] = {
1312377,
1312379,
1312382,
1312383,
},
["Posture d’attaque"] = {
1312389,
},
["Nettoyage des caveaux"] = {
1312393,
},
["Bouclier défaillant"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Moteur surchargé"] = {
1312418,
},
["Sujet masqué"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Détonation sismique"] = {
1312423,
1312481,
1313027,
1313484,
},
["Imprégnation ultime [PH]"] = {
1312426,
},
["Préparation à la téléportation"] = {
1312471,
1315411,
},
["[DNT] Teleport - 1a"] = {
1312494,
},
["[DNT] Teleport - 2a"] = {
1312497,
},
["[DNT] Teleport - 2b"] = {
1312498,
},
["[DNT] Teleport - 2c"] = {
1312499,
},
["[DNT] Teleport - 3a"] = {
1312500,
},
["[DNT] Teleport - 3b"] = {
1312501,
},
["[DNT] Teleport - 3c"] = {
1312502,
},
["[DNT] Teleport - 3d"] = {
1312503,
},
["[DNT] Teleport - 3e"] = {
1312504,
},
["[DNT] Wave Aimer"] = {
1312568,
},
["Embaumer"] = {
1312569,
},
["[DNT] Targeted"] = {
1312601,
},
["Ula'tek Death Cosmetic"] = {
1312638,
},
["[DNT] Shadow Door"] = {
1312652,
},
["[DNT] Poison Door"] = {
1312654,
},
["[DNT] Absorb Souls"] = {
1312691,
1312703,
1312708,
1312711,
},
["[DNT] F Off Centaurs"] = {
1312742,
},
["Collecter un écran holographique décoratif sancteforge"] = {
1312748,
},
["[DNT] VFX Ghost Gas"] = {
1312750,
},
["[DNT] Beacon"] = {
1312831,
},
["[DNT] Use Reagent Indicator"] = {
1312837,
},
["[DNT] Reagent Applied"] = {
1312844,
},
["Contrôle d’assemblages"] = {
1312848,
1312911,
},
["Rituel d’embaumement"] = {
1312850,
},
["Collecter une bougie simple de la Sanssaint"] = {
1312906,
},
["Porte des âmes"] = {
1312937,
},
["Collecter une bougie enchantée de la Sanssaint"] = {
1312941,
},
["Collecter une bougie malecarde"] = {
1312944,
},
["Collecter un épouvantail sinistre"] = {
1312952,
},
["Collecter une citrouille souriante de la Sanssaint allumée"] = {
1312960,
},
["Collecter une citrouille souriante de la Sanssaint éteinte"] = {
1312978,
},
["Vous regarde"] = {
1312989,
},
["Collecter un chapeau de sorcière sanglé"] = {
1312990,
},
["Courroux impétueux"] = {
1312998,
},
["Collecter un crâne luminescent éternel"] = {
1313001,
},
["Collecter des marques rituelles malecardes"] = {
1313004,
},
["Collecter une bannière malecarde inquiétante"] = {
1313006,
},
["Collecter un attrape-cauchemars malecarde élaboré"] = {
1313008,
},
["Collecter un attrape-cauchemars malecarde"] = {
1313011,
},
["Visuel de rocher"] = {
1313032,
1313485,
},
["Collecter un étendard sancteforge suspendu"] = {
1313036,
},
["Collecter une tour holographique sancteforge"] = {
1313038,
},
["Collecter une barricade holographique sancteforge"] = {
1313040,
},
["Collecter un parapet holographique sancteforge"] = {
1313042,
},
["Collecter un bouclier holographique sancteforge"] = {
1313045,
},
["Collecter un autel en pierre doré"] = {
1313048,
},
["Collecter une sancteforge resplendissante"] = {
1313050,
},
["Collecter une lampe en argunite suspendue"] = {
1313052,
},
["Collecter un bougeoir en argunite"] = {
1313054,
},
["Collecter une lampe en argunite sur pied"] = {
1313056,
},
["Collecter un établi d’artisanat d’Érédath"] = {
1313058,
},
["Collecter un dépôt de cristaux d’argunite"] = {
1313060,
},
["Collecter une réserve d’argunite brute"] = {
1313062,
},
["Collecter une réserve d’argunite sculptée"] = {
1313064,
},
["Collecter un réservoir sancteforge chatoyant"] = {
1313066,
},
["Collecter une pierre à meuler sancteforge resplendissante"] = {
1313068,
},
["Collecter une balise de rappel sancteforge"] = {
1313070,
},
["Collecter une console de contrôle sancteforge"] = {
1313073,
},
["Collecter une réplique de la couronne du triumvirat"] = {
1313075,
},
["Collecter un cristal d’argunite doré"] = {
1313077,
},
["Collecter un cristal d’argunite céladon"] = {
1313079,
},
["Collecter un cristal d’argunite améthyste"] = {
1313081,
},
["Collecter une dalle en empyrium renforcé"] = {
1313083,
},
["Collecter un rouleau en tisse-lumière décoratif"] = {
1313085,
},
["Collecter un anneau de mana solaire"] = {
1313087,
},
["Collecter un étendard sancteforge de cérémonie"] = {
1313089,
},
["Collecter un plan de travail d’Érédath"] = {
1313091,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["Sombre unité"] = {
1313123,
1313125,
1313126,
},
["Rappel du Vindicaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Scellage par le venin"] = {
1313135,
},
["Collecter un chapeau de sorcière arachnéen"] = {
1313159,
},
["Collecter un panier de pommes flottantes"] = {
1313172,
},
["Collecter une citrouille hurlante de la Sanssaint allumée"] = {
1313175,
},
["Collecter une citrouille ogre de la Sanssaint allumée"] = {
1313177,
},
["Collecter un seau de bonbons rempli"] = {
1313179,
},
["Collecter une citrouille hurlante de la Sanssaint éteinte"] = {
1313181,
},
["Collecter une citrouille ogre de la Sanssaint éteinte"] = {
1313184,
},
["Collecter des marques rituelles malecardes élaborées"] = {
1313186,
},
["Collecter un sanctuaire malecarde inquiétant"] = {
1313188,
},
["Collecter un cercle de pierres malecarde"] = {
1313190,
},
["Collecter une bannière malecarde"] = {
1313192,
},
["Marque d’Ula’tek"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["Collecter une effigie malecarde menaçante"] = {
1313216,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["Broyeur taillé dans la pierre"] = {
1313280,
},
["Saute-rêves d’automne"] = {
1313284,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Kill Credit: Ula'tek Defeated"] = {
1313308,
},
["Bois de Verchardon"] = {
1313323,
},
["Bosquet de la cour de la Nuit"] = {
1313325,
},
["Sombrehavre"] = {
1313326,
1318344,
1318345,
},
["Expédition de Gris-Sillage"] = {
1313327,
},
["Chaudron funécaille"] = {
1313355,
},
["Guetteur des bois patte-de-l’ombre"] = {
1313363,
},
["Grâce du sacré"] = {
1313377,
1313427,
1313430,
},
["Collecter un Pépé épouvantail"] = {
1313383,
},
["Collecter une effroyable tête du cavalier"] = {
1313385,
},
["Froid givrant"] = {
1313391,
1313393,
1313395,
},
["Sang fluide"] = {
1313422,
1314178,
1314273,
},
["Ensemble : costume de contrebande de Drustvar"] = {
1313434,
},
["Ensemble : costume de contrebande ligemer"] = {
1313435,
},
["Ensemble : costume de contrebande des quais"] = {
1313436,
},
["Ensemble : tenue de parade de patrouille du village"] = {
1313437,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["Poignée de sucreries"] = {
1313454,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Chancrécaille hurlant"] = {
1313473,
},
["Jonction holographique draeneï"] = {
1313520,
},
["Sancteforge resplendissante"] = {
1313521,
},
["Établi d’artisanat d’Érédath"] = {
1313522,
},
["Rouleau en tisse-lumière décoratif"] = {
1313524,
},
["Réservoir sancteforge chatoyant"] = {
1313525,
},
["Lampe en argunite suspendue"] = {
1313526,
},
["Balise de rappel sancteforge"] = {
1313527,
},
["Venin ingéré"] = {
1313529,
},
["Expulsion acide"] = {
1313531,
},
["Cauchemars errants"] = {
1313564,
1313565,
1313567,
},
["[DNT] Chop Wood"] = {
1313590,
},
["Collecter un champanima faë"] = {
1313595,
},
["[DNT] Storyteller Idle"] = {
1313599,
1332147,
1332148,
1332149,
1332210,
},
["[DNT] Begin Storyteller Encounter"] = {
1313600,
},
["Ensemble : veste automnale de couture"] = {
1313607,
},
["Ensemble : tenue protocolaire de couture"] = {
1313608,
},
["Ensemble : veste marine de couture"] = {
1313609,
},
["Ensemble : veste chêne de couture"] = {
1313610,
},
["Ensemble : veste gris-rose de couture"] = {
1313611,
},
["Ensemble : veste bordeaux de couture"] = {
1313612,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Récupérer la façade de grange d’automne de la marche de l’Ouest"] = {
1313651,
},
["Récupérer la façade de grange de printemps de la marche de l’Ouest"] = {
1313655,
},
["Récupérer une vieille fenêtre nocturne de Ruisselune"] = {
1313663,
},
["Gestation rampante"] = {
1313754,
},
["Sort générique"] = {
1313755,
1313966,
},
["Venin bouillant"] = {
1313757,
1313758,
1315342,
1315343,
},
["Serres d’Akil’zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Peste aggravée"] = {
1313769,
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
1313781,
1313782,
},
["Trotteur fongique porte-spores"] = {
1313788,
},
["Déchets magiques"] = {
1313800,
},
["Intégrité de la barrière"] = {
1313802,
},
["Siphon de barrière"] = {
1313803,
1313804,
},
["J’imothy"] = {
1313813,
},
["Apparition de sac du gardien de la clé"] = {
1313829,
1313830,
},
["Terreur des verrous"] = {
1313845,
},
["Rapidité d’Akil’zon"] = {
1313862,
1313937,
},
["[DNT] Sack Hold"] = {
1313869,
},
["[DNT] Storyteller Dissolve"] = {
1313870,
1323576,
},
["[DNT] Carry Book Stack"] = {
1313872,
},
["[DNT] Necromancer Spawn"] = {
1313874,
1313942,
},
["Férocité de Nalorakk"] = {
1313875,
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Trait d’effroi"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Soulagement de fatigue"] = {
1313931,
1313934,
},
["[DNT] Check and Set Passenger Type"] = {
1313933,
},
["[DNT] Necromancer Idle"] = {
1313976,
1314388,
},
["[DNT] set seat 1 - 02 Mailbox"] = {
1313999,
},
["[DNT] set seat 1 - 03 Vendor/Repair"] = {
1314000,
},
["[DNT] set seat 1 - 04 Transmog"] = {
1314001,
},
["[DNT] Plague Froth"] = {
1314155,
},
["Pisteur loyal de massacre"] = {
1314164,
},
["Motocross P’tit-pain Chô 4000"] = {
1314165,
},
["Motocross P’tit-pain Chô 4200"] = {
1314166,
},
["Motocross P’tit-pain Chô 4400"] = {
1314168,
},
["Motocross P’tit-pain Chô 4600"] = {
1314169,
},
["Messager de l’inquisition"] = {
1314175,
},
["Planeffroi cendré"] = {
1314189,
},
["Collecter une ronce nathriane rampante"] = {
1314217,
},
["Collecter une ronce nathriane fourchue"] = {
1314219,
},
["Collecter une grande racine de ronce nathriane"] = {
1314221,
},
["Collecter une petite racine de ronce nathriane"] = {
1314223,
},
["Collecter une ronce nathriane feuillue"] = {
1314225,
},
["Collecter une haie de fourrés nathrians"] = {
1314227,
},
["Collecter un pin solitaire du Malbois"] = {
1314229,
},
["Collecter une topiaire nathriane sphérique"] = {
1314231,
},
["Collecter un chêne nathrian souillé"] = {
1314233,
},
["Collecter un buisson nathrian souillé"] = {
1314235,
},
["Collecter un griffelier nathrian flambelumière"] = {
1314237,
},
["Collecter une racine nathriane flambelumière"] = {
1314239,
},
["Collecter un amas de lierre nathrian souillé"] = {
1314241,
},
["Collecter un buisson souillépine du marais des Affres"] = {
1314243,
},
["Collecter une fleur d’anima du marais des Affres"] = {
1314245,
},
["Collecter un chapourri nathrian fongique"] = {
1314247,
},
["Collecter une rose nathriane blême"] = {
1314249,
},
["Collecter un grand buisson lamépine nathrian"] = {
1314251,
},
["Collecter une pousse de racine-rubis nathriane"] = {
1314253,
},
["[DNT] set seat 2 - 01 AH"] = {
1314268,
},
["[DNT] set seat 2 - 02 Mailbox"] = {
1314270,
},
["[DNT] set seat 2 - 03 Vendor/Repair"] = {
1314271,
},
["[DNT] set seat 2 - 04 Transmog"] = {
1314272,
},
["[DNT] Naga - Cosmetic Eating"] = {
1314275,
},
["[DNT] Radiance"] = {
1314276,
1314277,
},
["[DNT] Dissolving"] = {
1314284,
},
["Conduit de vent spirituel"] = {
1314332,
},
["Vieille corde"] = {
1314334,
1314360,
},
["Renforcement malveillant"] = {
1314345,
},
["Conduit de terre spirituelle"] = {
1314346,
},
["Conduit de feu spirituel"] = {
1314350,
1314351,
1327390,
1327392,
1327393,
1327394,
},
["Conduit de brume spirituelle"] = {
1314353,
1314355,
},
["Collecter une lanterne de mur d’anima faë"] = {
1314361,
},
["Voile d’Halazzi"] = {
1314367,
1314389,
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Frappes du faucon"] = {
1314402,
1315100,
},
["Collecter une petite brousse d’ombre d’Ombrelune"] = {
1314477,
},
["Collecter un buisson de Valuun broussailleux"] = {
1314479,
},
["Collecter une feuillécaille de bourbier verdoyant"] = {
1314481,
},
["Collecter un lys étoilé mature"] = {
1314483,
},
["Collecter un hêtre embaari"] = {
1314485,
},
["Collecter un saule d’Ombrelune blême"] = {
1314487,
},
["Collecter une fleur recroquevillée du Cauchemarais"] = {
1314490,
},
["Collecter une haie de Karabor courbe"] = {
1314492,
},
["Collecter une haie de Karabor élaborée"] = {
1314494,
},
["Collecter une haie de Karabor"] = {
1314496,
},
["Collecter une fleur de lys des ténèbres"] = {
1314498,
},
["Collecter un lumipode des Ténombres"] = {
1314500,
},
["Collecter un hêtre de Karabor"] = {
1314502,
},
["Collecter un saule d’Ombrelune verdoyant"] = {
1314504,
},
["Collecter un hêtre de Chutelune"] = {
1314506,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["Collecter une enclume à anima"] = {
1314605,
},
["Collecter un cachet des Faë nocturnes restauré"] = {
1314607,
},
["Collecter une fleur de lanterne faë"] = {
1314610,
},
["Collecter un bosquetier céleste"] = {
1314612,
},
["Collecter une bannière de guerre vulpérine"] = {
1314614,
},
["Collecter une songefeuille céleste fleurie"] = {
1314616,
},
["Collecter une table faë en branchelune"] = {
1314618,
},
["Collecter une petite vignelune chatoyante"] = {
1314620,
},
["Collecter une caravane vulpérine en bois"] = {
1314622,
},
["Collecter une barricade de fortune de nomade endommagée"] = {
1314624,
},
["Collecter un tas de feuilles de sylvefronde"] = {
1314626,
},
["Collecter un cocon faë en branchelune"] = {
1314628,
},
["Collecter une fougère de sylvefronde luxuriante"] = {
1314630,
},
["Collecter une gourde à eau déformée de nomade"] = {
1314632,
},
["Collecter une lanterne d’acier de nomade"] = {
1314634,
},
["Collecter une grille pour feu de camp de nomade"] = {
1314636,
},
["Collecter un nécessaire de service de nomade"] = {
1314638,
},
["Collecter un traversin vulpérin rouge"] = {
1314640,
},
["Collecter une boîte aux lettres vulpérine"] = {
1314642,
},
["Collecter un coussin rond de nomade"] = {
1314644,
},
["Collecter un parchemin faë en branchelune"] = {
1314646,
},
["Collecter une forge d’acier de nomade"] = {
1314648,
},
["Collecter une barricade de fortune de nomade fortifiée"] = {
1314650,
},
["Collecter un mortier et pilon de nomade"] = {
1314652,
},
["Collecter un bol de service à couvercle de nomade"] = {
1314654,
},
["Collecter un bol de service de nomade"] = {
1314656,
},
["Collecter un pichet en pierre de nomade"] = {
1314658,
},
["Collecter un service de bols de nomade"] = {
1314660,
},
["Collecter une barricade de fortune de nomade renforcée"] = {
1314662,
},
["Collecter un perchoir de buse déserté"] = {
1314664,
},
["Collecter un parchemin vulpérin scellé"] = {
1314666,
},
["Collecter un réverbère en bois de nomade"] = {
1314668,
},
["Collecter une gourde à eau usée de nomade"] = {
1314670,
},
["Collecter une gourde à eau de nomade"] = {
1314672,
},
["Collecter une table en bois de nomade"] = {
1314674,
},
["Collecter une urne en pierre de nomade"] = {
1314676,
},
["Collecter un service à rafraîchissements de nomade"] = {
1314678,
},
["Collecter un coussin vulpérin bleu"] = {
1314680,
},
["Collecter un coussin vulpérin noir"] = {
1314682,
},
["Collecter un arbrisseau de grainétoile"] = {
1314684,
},
["Collecter une graine sauvage dormante"] = {
1314686,
},
["Collecter une caravane vulpérine ouvragée"] = {
1314688,
},
["Collecter une graine sauvage suspendue"] = {
1314690,
},
["[DNT] Look At - AI - Advert - Kid - Social - Conversation Advertise"] = {
1314706,
},
["[DNT] Kid - Conversation Aura"] = {
1314710,
},
["[DNT] Wander"] = {
1314711,
},
["Ensemble : tenue de légende de Rexxar"] = {
1314712,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["Voyageur béni par les Loas"] = {
1314715,
},
["Collecter une enclume de forge itinérante"] = {
1314719,
},
["Collecter un portail faë en branchelune"] = {
1314725,
},
["Collecter un arbre de sylvefronde penché"] = {
1314730,
},
["Collecter un lierre de sylvefronde suspendu"] = {
1314732,
},
["Collecter une branchelune céleste luxuriante"] = {
1314734,
},
["Collecter une orchidée céleste penchée"] = {
1314736,
},
["Collecter un cercle de champanima faë"] = {
1314738,
},
["[DNT] Big Shield"] = {
1314740,
},
["Agression déboussolée"] = {
1314745,
1314751,
},
["Armement de Loa"] = {
1314756,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Armement de Loa béni"] = {
1314773,
1314812,
1314813,
1314814,
1314815,
1314816,
1314817,
1314818,
1314819,
1314820,
1314821,
},
["Mystification"] = {
1314781,
},
["Récupérer un tome de la mer"] = {
1314786,
},
["Récupérer une origine de la Main d’argent"] = {
1314796,
},
["Récupérer une brève histoire des Titans"] = {
1314801,
},
["Ensemble : semblance surnaturelle hante-bois"] = {
1314836,
},
["Venin durci"] = {
1314837,
},
["Ensemble : semblance surnaturelle marche-glace"] = {
1314839,
},
["Ensemble : semblance surnaturelle rougeoyante"] = {
1314840,
},
["Ensemble : semblance surnaturelle de résurrection glacée"] = {
1314841,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Conduits spirituels de Loa"] = {
1314910,
},
["Salles du labyrinthe"] = {
1314915,
},
["Kindo’jan"] = {
1314916,
1318593,
},
["Rage ensanglantée"] = {
1314932,
},
["Grâce des Loas"] = {
1314938,
},
["[DNT] Burrowing Charge Overflow Cosmetics"] = {
1314949,
},
["[DNT] Set Passenger Type Cooldown Seat 1"] = {
1314966,
},
["[DNT] Set Passenger Type Cooldown Seat 2"] = {
1314967,
},
["[DNT] Storyteller Transform"] = {
1314980,
1314981,
1323665,
1323784,
1323834,
1323835,
},
["Lob de pourriture"] = {
1314991,
},
["Manifestation damnée par le sort"] = {
1315041,
},
["Éruption pestiférée"] = {
1315048,
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Cuiracier ursin"] = {
1315082,
1315094,
1315096,
},
["Œil de lynx"] = {
1315084,
1315099,
1315121,
},
["Frappe du faucon"] = {
1315111,
1315115,
},
["Collecter un amas de trèfle de Nagrand"] = {
1315126,
},
["Collecter du blé sauvage de Nagrand"] = {
1315128,
},
["Collecter un jeune arbre sentinelle"] = {
1315131,
},
["Collecter un arbre sentinelle de Cognefort"] = {
1315133,
},
["Collecter un arbre sentinelle errant"] = {
1315135,
},
["Collecter un chêne en bois spirituel mature"] = {
1315137,
},
["Collecter une souche de chêne en bois spirituel"] = {
1315139,
},
["Collecter une racine d’arbre sentinelle"] = {
1315141,
},
["Collecter un arbre sentinelle de Pierrecombe"] = {
1315143,
},
["Collecter un lys de Kalandrios"] = {
1315145,
},
["Collecter une plante à gousses d’Aborius"] = {
1315147,
},
["Collecter un rocher moussu de Gordawg"] = {
1315149,
},
["Collecter un lierre en cœur de Nagrand"] = {
1315151,
},
["Collecter un arbre sentinelle de Chanteciel"] = {
1315153,
},
["Collecter un carré d’herbe d’Incineratus"] = {
1315155,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumation par le ressentiment"] = {
1315202,
},
["Libram de la matriarche"] = {
1315208,
},
["Ailes de la matriarche"] = {
1315209,
},
["Glyphe des ailes de la matriarche"] = {
1315210,
},
["Double saut !"] = {
1315219,
},
["Attaques adverses interruptibles"] = {
1315220,
},
["Incantation : appuyer et maintenir"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Régénération spectrale"] = {
1315264,
},
["Dissimulation dans le brouillard"] = {
1315266,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["Frénésie chaotique"] = {
1315278,
1315279,
1315293,
},
["Enclume à anima"] = {
1315292,
},
["[DNT] Nightmare Visuals"] = {
1315306,
},
["[DNT] Hold Feed"] = {
1315324,
},
["[DNT] set seat 1 - 00 Empty"] = {
1315329,
},
["[DNT] set seat 2 - 00 Empty"] = {
1315331,
},
["Parchemin faë en branchelune"] = {
1315335,
},
["Collecter une parcelle de sous-bois de la Flore éternelle"] = {
1315337,
},
["Illusion titubante"] = {
1315370,
1315371,
1315374,
},
["Zyg’ee"] = {
1315373,
},
["[DNT] Ardenweald Screen and Weather Controller Spell - Cast"] = {
1315379,
},
["[DNT] Screen Effect 000"] = {
1315390,
},
["[DNT] Mount"] = {
1315404,
},
["[DNT] Sprite - Talk Loop"] = {
1315407,
},
["[DNT] Drained Vessel"] = {
1315415,
},
["Quest Completed (DNT)"] = {
1315418,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["Grille pour feu de camp de nomade"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["Renversement !"] = {
1315430,
1315431,
1315432,
},
["Panier de pommes flottantes"] = {
1315433,
},
["[DNT] Broken Vessel"] = {
1315434,
},
["[DNT] Dancing Vessel"] = {
1315438,
1315441,
1315454,
1328399,
},
["Chapeau de sorcière arachnéen"] = {
1315440,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Coussin rond de nomade"] = {
1315445,
},
["Parchemin vulpérin scellé"] = {
1315465,
},
["Forge d’acier de nomade"] = {
1315468,
},
["[DNT] Bomb Crate Ping"] = {
1315470,
},
["[DNT] Submerge - Emerge Loop"] = {
1315472,
},
["[DNT] Crucible - Void Shrine"] = {
1315477,
1315478,
1315724,
},
["Collecter un mystérieux piranha importé"] = {
1315492,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["Mains des âmes égarées"] = {
1315509,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Collecter une statue « Fierté de Hurlevent »"] = {
1315529,
},
["Spectral Coils"] = {
1315542,
1315543,
1315544,
1315545,
1315546,
1315547,
1315548,
1315549,
1315702,
1315705,
1315706,
},
["Foulée sanglante"] = {
1315558,
1315559,
1315560,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Collecter un murloc en peluche adorable"] = {
1315668,
},
["Collecter une peluche de loutrèke adorable"] = {
1315670,
},
["Collecter une peluche de louuuuuutrèke adorable"] = {
1315672,
},
["Collecter un Couic en peluche de Lillistrasza"] = {
1315674,
},
["Collecter une poupée en peluche adorable"] = {
1315676,
},
["Couic en peluche de Lillistrasza"] = {
1315691,
},
["Peluche de loutrèke adorable"] = {
1315719,
},
["Épreuve des âmes"] = {
1315721,
},
["Peluche de louuuuuutrèke adorable"] = {
1315728,
},
["Temps de recharge de l’échange du siège de droite"] = {
1315743,
},
["Temps de recharge de l’échange du siège de gauche"] = {
1315745,
},
["Poupée en peluche adorable"] = {
1315757,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["Murloc en peluche adorable"] = {
1315766,
},
["Collecter un tableau « La Gnoma Lisa »"] = {
1315776,
},
["Nova arachnéenne"] = {
1315833,
},
["Intro saut d’araignée"] = {
1315842,
},
["[DNT] Gnoll - Kicking Loop"] = {
1315860,
},
["<DNT> 12.0.7 Skip"] = {
1315888,
},
["[DNT] Hidden - Void Shrine"] = {
1315945,
1315951,
1316302,
1316309,
},
["Décret de Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["Collecter un grill amani à foyer ouvert"] = {
1315975,
},
["Collecter une bougie de maléfice amani"] = {
1315977,
},
["Collecter une ancienne fresque amani"] = {
1315979,
},
["Collecter un bougeoir amani corrodé"] = {
1315982,
},
["Collecter un canoë amani à défenses"] = {
1315984,
},
["Collecter une bouteille de piquette de Boralus"] = {
1316040,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Transformation du compagnon de Rexxar"] = {
1316093,
},
["Pièce de réapprovisionnement de Valdrakken"] = {
1316100,
},
["Déguisement de Misha"] = {
1316155,
},
["Déguisement de Souffleur"] = {
1316156,
},
["Collecter une plaque de balisage kyriane"] = {
1316161,
},
["Collecter un lierre cramoisi en courbé"] = {
1316163,
},
["Collecter une racine cramoisie tortueuse"] = {
1316165,
},
["Collecter un amas de chapeluisants drustvari"] = {
1316167,
},
["Collecter une souche basse de chêne cramoisi"] = {
1316169,
},
["Collecter de l’herbe de tertre flétrie"] = {
1316171,
},
["Collecter un champigère drustvari"] = {
1316173,
},
["Collecter un pin du Haut-Col lié par la neige"] = {
1316175,
},
["Collecter une sorcifougère drustvari luxuriante"] = {
1316177,
},
["Collecter un chêne cramoisi flétri"] = {
1316179,
},
["Collecter un grand chêne cramoisi"] = {
1316181,
},
["Collecter un chêne drustvari écarlate"] = {
1316183,
},
["Collecter un bois d’épineux drustvari écarlate"] = {
1316185,
},
["Collecter une souche basse de chêne drustvari"] = {
1316187,
},
["Collecter un parterre de feuilles drustvari"] = {
1316189,
},
["Collecter un amas de feuilles drustvari"] = {
1316191,
},
["Collecter un tonneau en bois-d’os ouvert"] = {
1316193,
},
["Collecter une pointe ossifiée maldraxxi"] = {
1316195,
},
["Collecter une chaise à haut dossier en bois-d’os"] = {
1316197,
},
["Collecter un cristal d’anima maldraxxi"] = {
1316199,
},
["Collecter un réseau de protection maldraxxi"] = {
1316201,
},
["Collecter un crâne de créature cornue maldraxxi"] = {
1316203,
},
["Collecter une bibliothèque flottante de liche"] = {
1316205,
},
["Collecter un parchemin de liche suspendu"] = {
1316207,
},
["Collecter un lotus élyséen luxuriant"] = {
1316209,
},
["Collecter un lotus en cœur élyséen"] = {
1316211,
},
["Collecter une couronnelle élyséenne verdoyante"] = {
1316213,
},
["Collecter un potamot élyséen clairsemé"] = {
1316215,
},
["Collecter une céliplume élyséenne balayée par le vent"] = {
1316217,
},
["Collecter un arbuste élyséen balayé par le vent"] = {
1316219,
},
["Collecter un célierre élyséen suspendu"] = {
1316221,
},
["Collecter un buisson de campanules élyséennes luxuriantes"] = {
1316223,
},
["Collecter une bulbiflore élyséenne"] = {
1316225,
},
["Collecter un lys élyséen luxuriant"] = {
1316227,
},
["Collecter une saule élyséenne balayée par le vent"] = {
1316229,
},
["Collecter une spirélie élyséenne ailée"] = {
1316231,
},
["Collecter un nénuphar élyséen radieux"] = {
1316233,
},
["Collecter de l’herbe élyséenne balayée par le vent"] = {
1316235,
},
["Collecter une célifronde élyséenne"] = {
1316237,
},
["Collecter un four kyrian à anima"] = {
1316239,
},
["Collecter des drapés kyrians étroits"] = {
1316241,
},
["Collecter une effigie de régisseur kyrian"] = {
1316243,
},
["Collecter une balise kyriane"] = {
1316245,
},
["Collecter un reliquaire runique kyrian"] = {
1316247,
},
["Collecter un étendard kyrian de cérémonie"] = {
1316249,
},
["Collecter une plateforme kyriane en verre ouvragée"] = {
1316251,
},
["Collecter un support d’alchimie venthyr"] = {
1316253,
},
["Collecter un bocal d’anima de confession"] = {
1316255,
},
["Collecter une bibliothèque voûtée de Tombe-Vice"] = {
1316257,
},
["Collecter un gibet du péché"] = {
1316259,
},
["Collecter une geôle du péché de Revendreth"] = {
1316261,
},
["Collecter une fenêtre nathriane"] = {
1316263,
},
["Collecter une clôture venthyr"] = {
1316265,
},
["Collecter un piquet venthyr"] = {
1316267,
},
["Collecter une table de salle à manger de Tombe-Vice"] = {
1316269,
},
["Collecter une petite fenêtre de Sombrehavre"] = {
1316271,
},
["[DNT] CustomSpell02 Shadow Channel"] = {
1316283,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Bear - Error"] = {
1316287,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Eagle - Error"] = {
1316292,
},
["[DNT] Drust Monster CustomSpell01"] = {
1316293,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Lynx - Error"] = {
1316294,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - DragonHawk - Error"] = {
1316295,
},
["Collecter une flaque de lave d’obsidienne"] = {
1316298,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Bibliothèque flottante de liche"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Support d’alchimie venthyr"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura d’autorité"] = {
1316390,
1316391,
},
["Givre paralysant"] = {
1316448,
1328989,
1332196,
},
["Délibération de Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["Infatigable"] = {
1316494,
},
["Jugement de Shadra"] = {
1316499,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Tempête du sacré"] = {
1316505,
1316506,
1316507,
1316510,
1316512,
1316816,
},
["[DNT] Push Candy"] = {
1316525,
},
["Récupérer un totem hurlant des Nage-Vents"] = {
1316532,
},
["[DNT] NAGA SHRINE - ACTIVATED"] = {
1316538,
1316691,
},
["[DNT] OLD GOD SHRINE - ACTIVATED"] = {
1316539,
1325215,
},
["[DNT] Decomposer Flier Self Channel"] = {
1316546,
},
["Récupérer des chandillusions d’Ayada"] = {
1316562,
},
["Récupérer un bassin du Jugement des Gardiennes"] = {
1316572,
},
["[DNT] Dream Visuals"] = {
1316593,
},
["[DNT] Summon Mushroom Pad"] = {
1316627,
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["Récupérer un mortier et pilon de l’expérimentateur onyx"] = {
1316633,
},
["Récupérer des caisses de fournitures de la Ligue des explorateurs"] = {
1316635,
},
["Récupérer un globe de la Ligue des explorateurs"] = {
1316637,
},
["Récupérer une loupe de la Ligue des explorateurs"] = {
1316639,
},
["Récupérer une corde enroulée de la Ligue des explorateurs"] = {
1316641,
},
["Récupérer une gourde de la Ligue des explorateurs"] = {
1316643,
},
["Récupérer des cartes de gobelote"] = {
1316645,
},
["Récupérer un jeu de gobelote"] = {
1316648,
},
["Récupérer un lot de dés de Gobelins et Grumelots"] = {
1316650,
},
["Récupérer un dé à quatre faces de Gobelins et Grumelots"] = {
1316652,
},
["Récupérer une caisse de ravitaillement de cartel vide"] = {
1316654,
},
["Récupérer un panneau de bouclier lumineux de Terremine"] = {
1316656,
},
["Récupérer une lanterne à bougie flottante de Suramar"] = {
1316658,
},
["Récupérer une jardinière à arc de Suramar"] = {
1316660,
},
["Récupérer un plateau de banquet de Suramar"] = {
1316662,
},
["Récupérer un tableau des recherches d’arcaniste"] = {
1316664,
},
["Récupérer une statue de ténacité de la Sylverêve"] = {
1316666,
},
["Récupérer une statue de férocité de la Sylverêve"] = {
1316668,
},
["Récupérer une statue d’équilibre de la Sylverêve"] = {
1316670,
},
["Récupérer une statue de rétablissement de la Sylverêve"] = {
1316672,
},
["Récupérer un bougeoir kraken de Chantorage"] = {
1316674,
},
["[DNT] Knock Up"] = {
1316738,
},
["Filaments de mort"] = {
1316742,
1316747,
1316750,
1316784,
},
["Malédiction du désespoir"] = {
1316782,
},
["[DNT] Seasworn Ritual"] = {
1316789,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Error"] = {
1316817,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Party Memebr - Error"] = {
1316819,
1320830,
},
["Piétinement divin"] = {
1316820,
1316821,
},
["Vague de conviction"] = {
1316822,
1316823,
1316824,
1316854,
1316859,
},
["Teleport (On Leave Combat)"] = {
1316834,
1316835,
},
["[DNT] Kill Credit: Potion"] = {
1316845,
},
["[DNT] Idle Aura"] = {
1316856,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
},
["Ouvrir le cercueil"] = {
1316958,
1316960,
},
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["Récupérer un grand chandelier de Dalaran"] = {
1317203,
},
["Récupérer un colis express, frais de port payés"] = {
1317210,
},
["Mass Gestation"] = {
1317237,
},
["[DNT] Hidden - Void Shrine - Complete (Ringing Bell)"] = {
1317267,
1317277,
1318157,
1324910,
},
["Griffe de venin"] = {
1317308,
},
["[DNT] Puck - Dance"] = {
1317312,
1328269,
1329180,
},
["[DNT] Tales of Valor"] = {
1317325,
},
["[DNT] Outfitter Supplies"] = {
1317326,
1327005,
},
["[DNT] Lost Relic"] = {
1317327,
},
["Armement de Loa vénéré"] = {
1317337,
1317339,
1317340,
1317342,
1317343,
1317344,
1317345,
1317346,
1317347,
1317348,
1317349,
1317350,
},
["Tableau des recherches d’arcaniste"] = {
1317428,
},
["Fragment d’âme mythique"] = {
1317439,
},
["Lance de traqueur"] = {
1317449,
},
["Récupérer une rune de gangrefeu du clan Ombrelune"] = {
1317453,
},
["Récupérer une rune de l’Étoile noire du clan Ombrelune"] = {
1317455,
},
["Récupérer un réverbère de la citadelle du Crépuscule"] = {
1317495,
},
["Récupérer un cercle runique azur de chasseur de mages"] = {
1317510,
},
["Ascendance maudite par le venin"] = {
1317581,
1317582,
},
["[DNT] Death Checker"] = {
1317585,
},
["Récupérer un coffre au trésor classique"] = {
1317682,
},
["Récupérer une fontaine zen de Pandarie"] = {
1317689,
},
["Récupérer un établi enchanté d’Ayada"] = {
1317701,
},
["Collecter une arche rituelle embaari"] = {
1317707,
},
["Toxic Incubation"] = {
1317723,
},
["Dardecœur"] = {
1317753,
1317754,
},
["Justicier despotique"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["Prière courroucée"] = {
1317884,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Miner toutes les mines"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["Mine explosive"] = {
1317950,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Chemin vertueux"] = {
1318019,
1318021,
1320649,
1320881,
1320882,
},
["[DNT] Crusader Kneel"] = {
1318042,
},
["[DNT] Purifier Channel"] = {
1318044,
},
["[DNT] 12.1.5 Labyrinth - Sound Squisher"] = {
1318091,
1318375,
},
["[DNT] Fresh Meat Warning Aura"] = {
1318116,
},
["Le gros boum-boum"] = {
1318122,
1318138,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["[DNT] Kill Commoner"] = {
1318152,
},
["[DNT] ArtMainLoop"] = {
1318156,
},
["[DNT] SkinningLoop"] = {
1318158,
},
["Attache toxique"] = {
1318180,
1318181,
},
["Grouilleur sombre"] = {
1318195,
1318197,
1318198,
},
["Manifestation de maccarbre"] = {
1318235,
1318239,
1318283,
1321033,
},
["[DNT] 12.1.5 Labyrinth - GENERIC - Rewards - Quest - Chamber Completion Tracker"] = {
1318241,
},
["[DNT] Backup Despawn"] = {
1318266,
},
["[DNT] Backup Despawn Check Aura"] = {
1318267,
},
["[DNT] Fall Damage Preventer"] = {
1318291,
},
["Bénédiction de protection de Liadrin"] = {
1318298,
},
["Coeur venimeux"] = {
1318312,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["Marque-page"] = {
1318377,
},
["[DNT] March of the Damned"] = {
1318378,
1318387,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 1. Charge"] = {
1318381,
},
["[DND] In Your Neighborhood During Holiday - Hallow's End"] = {
1318383,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 2. Charge Finish"] = {
1318392,
},
["[DNT] Vampire Channel"] = {
1318399,
},
["Obtenir du matériel de fantôme"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Fragment d’âme héroïque"] = {
1318437,
},
["Tête-à-tête légendaire : Kindo’jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["L’Arcaniste"] = {
1318454,
1331604,
},
["Le Tailleur"] = {
1318455,
1331586,
},
["Négation"] = {
1318467,
1318468,
1320010,
},
["Rééquilibrage explosif"] = {
1318472,
1318473,
},
["[DNT] Giant Bat Eat"] = {
1318510,
},
["[DNT] Broom Deliveries - Customer"] = {
1318515,
},
["[DNT] Ultimate Controller"] = {
1318519,
1318546,
},
["[DNT] Vampire - Hold Skull"] = {
1318536,
},
["[DNT] Combat Controller"] = {
1318551,
},
["L’Antiquaire"] = {
1318564,
1331608,
},
["Le Scribe"] = {
1318577,
1331606,
},
["Collecter un manoir hanté sinistronde"] = {
1318594,
},
["Égide des Chevaliers de sang"] = {
1318606,
1318612,
},
["Mort de personnage-joueur"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Assaut percutant"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Fracassement terrestre"] = {
1318810,
1318817,
1318829,
1318831,
1318833,
1318834,
1318858,
},
["Apparition personnalisée – Grenouille"] = {
1318812,
1318845,
},
["Salle du trésor du labyrinthe"] = {
1318816,
1318821,
1318830,
1319772,
1319790,
1319880,
1320089,
1320599,
1320600,
1320601,
},
["Professions Sparks - Zone Aura: Delete Spark [DNT]"] = {
1318842,
},
["Apparition personnalisée – Araignée"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Brume d’effroi"] = {
1318872,
1318873,
1318874,
1318876,
},
["Sabbat"] = {
1318891,
1318962,
1318963,
1318964,
1318965,
1318967,
1318969,
1318972,
1318978,
1318979,
1318984,
1318989,
1318990,
1318992,
1318993,
1318996,
1318998,
1319007,
1319052,
1319055,
1319166,
1319167,
1320119,
},
["[DNT] Cleanse Beam"] = {
1318898,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Mask Cleansed"] = {
1318980,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["Coven's Spider"] = {
1318991,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Coven's Frogs"] = {
1318999,
},
["Coven's Storm"] = {
1319008,
},
["Empennage sanglant"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Pépé épouvantail"] = {
1319019,
},
["Coven's Raven"] = {
1319043,
},
["[DNT] Spider - Spray Web"] = {
1319059,
},
["[DNT] Leaving Neighborhood - Alliance"] = {
1319121,
},
["[DNT] Leaving Neighborhood - Horde"] = {
1319122,
},
["mc Labyrinth ScenarioCleanUp"] = {
1319139,
1319141,
},
["Play RTC [DNT]"] = {
1319186,
},
["Vortex bourdonnant"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Bourbe toxique"] = {
1319270,
},
["Rune de Vantus : Kith’ix"] = {
1319284,
1319286,
},
["Griffes de l’Empire"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["Ensemble: tenue de voyage banale en velours"] = {
1319346,
},
["Ensemble: tenue de voyage banale noir charbon"] = {
1319347,
},
["Ensemble: tenue de voyage banale en lin"] = {
1319349,
},
["Ensemble: tenue de voyage banale en laine"] = {
1319350,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["Ensemble : collection de mantelets colorés de voyage"] = {
1319448,
},
["Ensemble : galerie de masques de sorcière du bois maudit"] = {
1319449,
},
["Ensemble : coiffes littéraires de noble"] = {
1319450,
},
["Cacher"] = {
1319465,
},
["[DNT] Negation"] = {
1319546,
},
["[DNT] Botani Nature Channel"] = {
1319556,
},
["[DNT] Fungarian Submerge"] = {
1319559,
},
["[DNT] Fungal Lasher Submerge"] = {
1319564,
},
["Test de clé de coffret réparée"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Fragments d’âme du labyrinthe"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["Molosse de chasse"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Clé amani archaïque"] = {
1319902,
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Retourner à Plumetombe"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
},
["Récupérer un népenthès de Zuldazar"] = {
1320032,
},
["Récupérer un attrape-proie de Zuldazar"] = {
1320034,
},
["Récupérer un palmier en éventail béni par les Loas"] = {
1320036,
},
["Récupérer un floréclat de Zuldazar"] = {
1320038,
},
["Récupérer une liane guetteuse de Zuldazar"] = {
1320040,
},
["Récupérer une bannière de Zuldazar en lierre"] = {
1320042,
},
["Récupérer une vigneracine torsadée de Zuldazar"] = {
1320044,
},
["Récupérer une vigneracine agrippeuse de Zuldazar"] = {
1320046,
},
["Récupérer une mousse murale zanchuli"] = {
1320048,
},
["Récupérer un palmier de Zuldazar en fleur"] = {
1320053,
},
["Récupérer une serre de Pa’ku"] = {
1320055,
},
["Récupérer une florécime de Zuldazar"] = {
1320057,
},
["Récupérer un épicimier de Zuldazar"] = {
1320059,
},
["Récupérer un assortiment de terreflores de Zuldazar"] = {
1320061,
},
["[DNT] Reverse Blood Beam"] = {
1320118,
},
["[DNT] Channel Storm"] = {
1320165,
},
["[DNT] Story Mode"] = {
1320233,
},
["[DNT] Conversation: Wrong Door"] = {
1320406,
1320435,
},
["[DNT] Credit: Soul Jar Scenario Complete"] = {
1320414,
},
["[DNT] Credit: Soul Jar Boss Scenario Complete"] = {
1320415,
},
["[DNT] Conversation: Disrupt Vilebranch"] = {
1320423,
},
["[DNT] Conversation: Soul Jars"] = {
1320424,
},
["[DNT] Conversation: Soul Jars Complete"] = {
1320427,
},
["[DNT] Ping: Transition to Spawn"] = {
1320442,
},
["Le Marchand"] = {
1320449,
1331605,
},
["Artisanes et artisans de Plumetombe"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Ciblage des adversaires"] = {
1320481,
},
["Mort et résurrection"] = {
1320500,
},
["Expérience et niveaux"] = {
1320502,
},
["[DNT] Ping: Den'zara Warning"] = {
1320506,
},
["[DNT] Conversation: Examine Effigy"] = {
1320507,
},
["[DNT] Move Target"] = {
1320515,
1320516,
1320517,
1320518,
1320519,
1320520,
1320521,
1320522,
1320524,
1320525,
},
["[DNT] Ultimate Cooldown Controller"] = {
1320539,
1320540,
1320542,
},
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["Technique ultime"] = {
1320712,
},
["Bon de la Singularité"] = {
1320729,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Bon de la tribu des Amani"] = {
1320744,
},
["Bon des Hara’ti"] = {
1320745,
},
["Bon de la cour de Lune-d’Argent"] = {
1320747,
},
["Bon des forces de Zul’jarra"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["Stégodon ancestral en harmonie"] = {
1320798,
},
["Stégodon ancestral crépitant"] = {
1320801,
},
["Stégodon de la jungle grondant"] = {
1320802,
},
["Stégodon primordial tonnant"] = {
1320803,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Plume spirituelle de Kinduru"] = {
1320854,
},
["(DNT) Unseelie Prince Controller"] = {
1320920,
},
["Bosse"] = {
1320926,
},
["Mastoc"] = {
1320950,
},
["Ronchon"] = {
1320954,
},
["Nippe"] = {
1320959,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Lancer un nœud"] = {
1320966,
},
["Camarade des neiges miniature"] = {
1320982,
},
["Plus de nœuds"] = {
1320999,
},
["[DNT] Tentacle Face Channel"] = {
1321011,
},
["[DNT] Intro Step 01"] = {
1321012,
},
["[DNT] Intro - Final Wave"] = {
1321015,
},
["[DNT] Faceless One Channel"] = {
1321018,
},
["[DNT] Umbral Champion"] = {
1321028,
},
["Monstre du royaume drust"] = {
1321035,
},
["Cosse de graine"] = {
1321047,
1321048,
1321049,
1321050,
1321055,
1321061,
1322984,
},
["[DNT] Area Clear"] = {
1321129,
},
["Générateur"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Funny Death Touch"] = {
1321753,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["Choc de Mobog"] = {
1321842,
1321872,
},
["Pin des crevasses"] = {
1321852,
1321853,
1321856,
},
["Attraper un arbre"] = {
1321858,
1321859,
1321925,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["Sucre d’orge à écorçomoteur d’Hiverrrnl"] = {
1321944,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Récupérer l’ornement de minuit"] = {
1322033,
},
["Récupérer un lit de chalet douillet"] = {
1322035,
},
["Brouillard de sang"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["Récupérer une chope de chalet douillet"] = {
1322105,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Récupérer un foyer de chalet douillet"] = {
1322118,
},
["Récupérer un panier pour mascotte de chalet douillet"] = {
1322121,
},
["Récupérer un sofa de chalet douillet"] = {
1322123,
},
["Récupérer une chaussette de chalet douillet"] = {
1322125,
},
["Récupérer la guirlande lumineuse jaune de chalet douillet"] = {
1322127,
},
["Récupérer un rideau de chalet douillet"] = {
1322129,
},
["Plongée dans les ténèbres"] = {
1322131,
},
["Récupérer un bain de Givre-d’Hiver"] = {
1322132,
},
["Récupérer un trône de Givre-d’Hiver"] = {
1322134,
},
["Récupérer un petit glaçon de Givre-d’Hiver"] = {
1322136,
},
["Récupérer un grand glaçon de Givre-d’Hiver"] = {
1322138,
},
["Récupérer un morceau de glaçon de Givre-d’Hiver"] = {
1322141,
},
["Récupérer un bonhomme de neige de Givre-d’Hiver"] = {
1322144,
},
["Récupérer un arbre enneigé de Givre-d’Hiver"] = {
1322146,
},
["Récupérer une fenêtre diurne de chalet douillet"] = {
1322148,
},
["Récupérer une fenêtre nocturne de chalet douillet"] = {
1322150,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["[DNT] Void Rings - 1. Aura Area Trigger"] = {
1322189,
},
["Invocation de mandemorts"] = {
1322193,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Void Rings - 3. Cancel"] = {
1322391,
},
["Torrent odieux"] = {
1322494,
},
["[DNT] Knock Up - Vertical"] = {
1322504,
},
["[DNT] Boss's Intimidation"] = {
1322575,
1322576,
},
["[DNT] Player Checker"] = {
1322647,
},
["[DNT] Vampire Bishop FX"] = {
1322671,
1323037,
},
["[DNT] Drust King Shield"] = {
1322701,
},
["[DNT] Vampire Bishop RP Actions"] = {
1322723,
1322827,
1328737,
},
["Récupérer une guirlande lumineuse blanche de chalet douillet"] = {
1322726,
},
["Récupérer une guirlande lumineuse bleue de chalet douillet"] = {
1322728,
},
["[DNT] Summon Li Li"] = {
1322737,
},
["[DNT] Floating Corpse"] = {
1322741,
1322811,
},
["[DNT] Vampire Bishop Progress RP"] = {
1322762,
},
["[DNT] Vampire Bishop Increment RP"] = {
1322763,
},
["Éruption malveillante"] = {
1322896,
1322906,
1322907,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Coup de siège"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["Grincement de dents"] = {
1323192,
1328843,
},
["Temporaile de l’Infini"] = {
1323203,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["Récupérer un escalier en colimaçon inversé en bois"] = {
1323264,
},
["Récupérer un rideau élégant noué à gauche"] = {
1323279,
},
["[DNT] Vampire Bishop Boss Intro"] = {
1323288,
1323317,
1323348,
1330557,
},
["[DNT] Vampire Bishop Boss Ready Channel"] = {
1323403,
},
["Tumeurs malveillantes"] = {
1323436,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Écho tempétueux"] = {
1323444,
1324713,
},
["[DNT] Weather and Screen Effects - Phase 2"] = {
1323531,
},
["[DNT] Clear Fatigue"] = {
1323653,
},
["[DNT] Warlord Idle"] = {
1323681,
},
["[DNT] Antiquarian Spotlight"] = {
1323896,
},
["[DNT] NPC Spotlight"] = {
1323981,
},
["Récupérer un canon de la Croisade écarlate"] = {
1324010,
},
["Récupérer un bouclier de la Croisade écarlate"] = {
1324012,
},
["Récupérer une tente de commandement de la Croisade d’argent"] = {
1324018,
},
["Récupérer une bannière de la Croisade écarlate"] = {
1324023,
},
["Récupérer un autel de la cathédrale Écarlate"] = {
1324025,
},
["Récupérer une enclume sculptée rohart"] = {
1324027,
},
["Récupérer une tente de la Croisade d’argent"] = {
1324029,
},
["Récupérer des étagères de bibliothèque de Karazhan"] = {
1324032,
},
["Récupérer une toile de fond de Romulo et Julianne"] = {
1324037,
},
["Récupérer une toile de fond du Petit Chaperon Rouge"] = {
1324039,
},
["Récupérer une toile de fond du voyage de Dorothée"] = {
1324044,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["Récupérer une réplique d’ancien en pierre"] = {
1324053,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["Récupérer une statue de bélier ammun’ari"] = {
1324065,
},
["Récupérer une statue de faucon rajh’ari"] = {
1324067,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["Récupérer une statue de chacal anub’ari"] = {
1324095,
},
["Récupérer une fontaine pyramidale de Ramkahen"] = {
1324104,
},
["Récupérer une source de pêche nageperle"] = {
1324111,
},
["Récupérer une fontaine lotus jinyu"] = {
1324113,
},
["Récupérer une boîte aux lettres jinyu"] = {
1324115,
},
["Récupérer une plante à bulle lumineuse nageperle"] = {
1324119,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["Récupérer un coffre au trésor azsh’ari"] = {
1324133,
},
["Récupérer un berceau à œufs de Dragon de Valdrakken"] = {
1324141,
},
["Récupérer un œuf de Dragon de bronze décoratif"] = {
1324146,
},
["Récupérer un œuf de Dragon noir décoratif"] = {
1324151,
},
["Récupérer un œuf de Dragon vert décoratif"] = {
1324153,
},
["Récupérer un œuf de Dragon rouge décoratif"] = {
1324155,
},
["Récupérer un œuf de Dragon bleu décoratif"] = {
1324157,
},
["Récupérer un plateau du palais Éternel"] = {
1324159,
},
["Récupérer un pilier de la bibliothèque du palais Éternel"] = {
1324161,
},
["Récupérer un réverbère vignecorail nazjatari"] = {
1324163,
},
["Récupérer un mannequin d’entraînement d’aspirant kyrian"] = {
1324167,
},
["Récupérer une arche de nécro-seigneur maldraxxi"] = {
1324170,
},
["Récupérer une fontaine des Faë nocturnes runique"] = {
1324172,
},
["Récupérer un réverbère venthyr imprégné d’anima"] = {
1324174,
},
["Récupérer une arche de passerelle de Valdrakken"] = {
1324178,
},
["Récupérer une arche de verre des jardins d’Unité"] = {
1324182,
},
["Récupérer un bougeoir marin"] = {
1324377,
},
["Collecter une cicatrice de maléfice malecarde"] = {
1324519,
},
["Récupérer un marqueur runique drust sculpté"] = {
1324521,
},
["Récupérer un pilier runique drust sculpté"] = {
1324523,
},
["Récupérer une effigie de maccarbre malecarde"] = {
1324525,
},
["Récupérer un mascaron d’eaugure en cuivre gauche"] = {
1324527,
},
["Récupérer un mascaron d’eaugure en cuivre droit"] = {
1324529,
},
["Récupérer des marques de maléfices malecardes"] = {
1324532,
},
["Récupérer des gravures de maléfices malecardes"] = {
1324534,
},
["Récupérer un cercle de pierres runiques malecarde"] = {
1324536,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Récupérer une chandelle malecarde"] = {
1324706,
},
["Récupérer un attrape-maléfices malecarde"] = {
1324709,
},
["Réaction tempétueuse"] = {
1324715,
},
["Exclusion {DNT}"] = {
1324800,
},
["Collect Gift Bow"] = {
1324804,
},
["Récupérer une guirlande de lumières du Voile d’hiver"] = {
1324808,
},
["Récupérer une longue guirlande de lumières du Voile d’hiver"] = {
1324813,
},
["Récupérer un grand cadeau blanc du Voile d’hiver"] = {
1324817,
},
["Récupérer une chaussette cousue du Voile d’hiver"] = {
1324823,
},
["Récupérer un petit sucre d’orge"] = {
1324828,
},
["Récupérer un petit cadeau vert du Voile d’hiver"] = {
1324831,
},
["Récupérer un grand cadeau rouge du Voile d’hiver"] = {
1324833,
},
["Récupérer un cadeau emballé rouge et or"] = {
1324835,
},
["Récupérer un petit cadeau rouge du Voile d’hiver"] = {
1324839,
},
["Récupérer un petit cadeau emballé vert"] = {
1324843,
},
["Récupérer des rideaux de théâtre d’amirauté"] = {
1324845,
},
["Récupérer des rideaux de théâtre glorieux"] = {
1324847,
},
["Récupérer des rideaux de théâtre royaux"] = {
1324849,
},
["Récupérer des rideaux de théâtre improvisés"] = {
1324851,
},
["Récupérer des rideaux de théâtre légers"] = {
1324853,
},
["Récupérer des rideaux de théâtre estudiantin"] = {
1324855,
},
["Récupérer des rideaux de théâtre traditionnels"] = {
1324857,
},
["Récupérer des rideaux de théâtre à rayures"] = {
1324859,
},
["Récupérer des rideaux de théâtre abîmés"] = {
1324861,
},
["Récupérer des rideaux de théâtre en lambeaux"] = {
1324863,
},
["Récupérer un poteau à cordon sucre d’orge"] = {
1324866,
},
["Récupérer un cordon sucre d’orge"] = {
1324872,
},
["Récupérer une chaussette rayée du Voile d’hiver"] = {
1324874,
},
["Récupérer un traîneau d’hiver orné"] = {
1324880,
},
["Récupérer une couronne du Voile d’hiver"] = {
1324882,
},
["Récupérer un cadeau emballé noir et or"] = {
1324885,
},
["Rune de renforcement"] = {
1324888,
},
["Récupérer une boîte-cadeau noir et or"] = {
1324893,
},
["Récupérer un nœud d’emballage violet"] = {
1324901,
},
["Rune de masse critique"] = {
1324904,
1325089,
1325140,
1325335,
1325357,
1325402,
1325427,
1325431,
1325432,
1325478,
1325540,
1325553,
1325566,
},
["Récupérer du gui du Voile d’hiver"] = {
1324907,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Chapitre de Sombrehavre"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Ensemble : nécessaire de chasse bat-le-désert"] = {
1325206,
},
["Récits du Conteur"] = {
1325221,
1325222,
1325223,
1325224,
},
["Raptor squelette réanimé"] = {
1325226,
},
["Chapitre de Verchardon"] = {
1325242,
},
["Chapitre de Gris-Sillage"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["Directions"] = {
1325378,
1325584,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Récompense musicale"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Chapitre de la cour de la Nuit"] = {
1325621,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - Appear"] = {
1325640,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - State"] = {
1325649,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - Appear"] = {
1325652,
},
["[DNT] Woods Witch Wisp - State"] = {
1325657,
},
["[DNT] Wilds  Witch Wisp - State"] = {
1325660,
},
["[DNT] Evening"] = {
1325694,
},
["Chute de neige"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Cadeau de la brigade"] = {
1325741,
},
["[DNT] Sound Cast - Thinking"] = {
1325778,
},
["[DNT] Sound Cast - Tired"] = {
1325780,
},
["[DNT] Wave Spawner Sounds"] = {
1325796,
},
["[DNT] Convert Bound Silver"] = {
1326133,
},
["Potion de barrière"] = {
1326211,
1326214,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["Récupérer une bougie rouge festive"] = {
1326321,
},
["[DNT] Sound Cast - Annoyed"] = {
1326352,
},
["[DNT] Sound Cast - Giggle"] = {
1326353,
},
["[DNT] Nightmare Despawn"] = {
1326489,
1326491,
},
["[DNT] Dream Spawn"] = {
1326496,
},
["[DNT] Wilds Witch - Fake Boss Disappear"] = {
1326500,
},
["[DNT]A Slightly Damp Gift"] = {
1326518,
},
["[DNT] Wisp Aura"] = {
1326542,
},
["[DNT] Cosmetic Crow Circle"] = {
1326558,
},
["[DNT] Sound Cast - Confused"] = {
1326580,
},
["[DNT] Ducats"] = {
1326592,
1328687,
},
["Ensemble : tenue de sport rouge et vert grinche"] = {
1326630,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["Récupérer un miroir maudit du Conteur"] = {
1326829,
},
["Récupérer un miroir du Conteur"] = {
1326834,
},
["Récupérer un miroir sinistre"] = {
1326838,
},
["Récupérer un miroir sanguinolent"] = {
1326842,
},
["Récupérer un miroir maléficié"] = {
1326844,
},
["Récupérer un miroir des Faë"] = {
1326846,
},
["[DNT] Wilds Witch - Crow Circle"] = {
1326855,
1327607,
},
["[DNT] Rifle Visual"] = {
1326873,
},
["[DNT] Open Chest"] = {
1326932,
},
["[DNT] Channel Ducats"] = {
1326935,
},
["[DNT] Ducat Missile"] = {
1326936,
},
["[DNT] Channel Silver"] = {
1326937,
},
["[DNT] Silver Missile"] = {
1326938,
},
["[DNT] Supply Missile"] = {
1326940,
1327215,
},
["[DNT] Supply Object"] = {
1326941,
},
["[DNT] Tale Object"] = {
1326943,
},
["[DNT] Tale Missile"] = {
1326944,
1327214,
},
["[DNT] Relic Object"] = {
1326945,
},
["[DNT] Relic Missile"] = {
1326946,
1327218,
},
["[DNT] Player Create"] = {
1326948,
1326949,
1326950,
},
["Récupérer un Pépé Plume-Prodigieuse"] = {
1326956,
},
["Incantation des bois sauvages"] = {
1327117,
},
["[DNT] Scribe Currency"] = {
1327150,
},
["[DNT] Murder in a Row"] = {
1327151,
},
["[DNT] Antiquarian Currency"] = {
1327152,
},
["Petit tome maléficié"] = {
1327156,
},
["Déferlement de sagesse légendaire"] = {
1327239,
},
["[DNT] Hide Object"] = {
1327293,
},
["Le sort de Plumetombe"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["Récupérer un terrier de chalet glacial"] = {
1328437,
},
["Récupérer un terrier de chalet douillet"] = {
1328439,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Récupérer un repaire Gangrâme"] = {
1329320,
},
["Collecter un avant-poste sancteforge de Hurlevent"] = {
1329323,
},
["Ensemble : armure brutale en argent"] = {
1329374,
},
["Ensemble : armure brutale en or"] = {
1329391,
},
["Ensemble : armure brutale en fer"] = {
1329413,
},
["Ensemble : armure brutale en acier"] = {
1329423,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Peur des araignées"] = {
1329771,
},
["Peur de perdre des dents"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Breuvages chargés"] = {
1330028,
},
["Mixtures fortifiantes"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Suivi du nombre de potions"] = {
1330107,
},
["Défense motivante"] = {
1330134,
1330136,
},
["[DNT] Guarding Tree Tutorial - Dropped Present"] = {
1330877,
},
["[DNT] Bird Taxi"] = {
1330910,
1330915,
},
["[DNT] Asked How to Help"] = {
1330978,
},
["Focalisation vampirique"] = {
1331078,
},
["Rétribution vampirique"] = {
1331080,
},
["Sang torrentiel"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Brouillard des Faë"] = {
1331313,
1331342,
1331371,
1331372,
},
["Breuvages des Faë"] = {
1331344,
},
["Portail vers la Z5"] = {
1331355,
},
["Protection des Faë"] = {
1331361,
},
["Brouillard revitalisant"] = {
1331367,
1331368,
},
["Brouillard pénétrant"] = {
1331432,
},
["Brouillard corrosif"] = {
1331461,
1331462,
},
["Désorientation embrumée"] = {
1331468,
1331470,
},
["Heurtoir indicible"] = {
1331562,
1331571,
1331579,
},
["Vitalité indicible"] = {
1331589,
},
["Orbe de concentration"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Concentration indicible"] = {
1331714,
},
["Heurtoir massif"] = {
1331716,
},
["Heurtoir frénétique"] = {
1331731,
1331732,
},
["Potentiel libéré"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Secousses effroyables"] = {
1331800,
1331802,
},
["[DNT] Sheathe"] = {
1332074,
1332075,
},
["[DNT] Cancel Tutorial Spell Highlights - Attacks"] = {
1332173,
},
["[DNT] Spell Tutorial Highlight Aura"] = {
1332177,
1332178,
1332181,
1332182,
1332183,
1332184,
1332217,
1332220,
1332221,
1332228,
1332230,
1332231,
},
["[DNT] Tutorial Highlight Spells - Basic Attacks"] = {
1332185,
},
["[DNT] Tutorial Highlight Spells - Spell 04"] = {
1332214,
},
["[DNT] Tutorial Highlight Spells - Spell 07"] = {
1332227,
},
["[DNT] Restore"] = {
1332251,
},
["Gather Souls"] = {
1332607,
},
["[DNT] Beckon Periodic"] = {
1333093,
},
["Glass Cannon"] = {
1333209,
},
["Quickening Pulse"] = {
1333213,
1333217,
},
["[DNT] The Heart - Supressed Aura"] = {
1333315,
},
["Récupérer une figurine réprouvée en carton"] = {
1309251,
},
["Récupérer une figurine humaine en carton"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["Communion avec l’Âme-monde"] = {
1302254,
},
["Vision fugace de l’Âme-monde"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["Collecter une salle Full_Layout_HalloweenManor_Prefab_L01"] = {
1316945,
},
["Collecter une grande table sinistronde"] = {
1317615,
},
["Collecter une table de nuit sinistronde"] = {
1317618,
},
["Collecter une chaise de salle à manger sinistronde"] = {
1317620,
},
["Collecter un canapé sinistronde"] = {
1317626,
},
["Collecter un petit tapis sinistronde"] = {
1317628,
},
["Collecter un tapis sinistronde"] = {
1317630,
},
["Collecter une table basse sinistronde"] = {
1317632,
},
["Collecter un grand piano sinistronde"] = {
1317634,
},
["Collecter un tentacule sinistronde"] = {
1317640,
},
["Collecter une ancre d’apparat sinistronde"] = {
1317642,
},
["Collecter des bougies enchantées sinistrondes"] = {
1317644,
},
["Collecter un chandelier sinistronde"] = {
1317646,
},
["Collecter un bougeoir sinistronde"] = {
1317650,
},
["Collecter un candélabre sinistronde"] = {
1317653,
},
["Collecter une bibliothèque sinistronde"] = {
1317655,
},
["Collecter une trappe de sol sinistronde"] = {
1317657,
},
["Collecter une grande bougie enchantée sinistronde"] = {
1317660,
},
["Collecter une bougie enchantée sinistronde"] = {
1317665,
},
["Collecter une petite bougie enchantée sinistronde"] = {
1317668,
},
["Collecter une fenêtre nocturne sinistronde"] = {
1318784,
},
["Collecter une fenêtre diurne sinistronde"] = {
1318786,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Récupérer un puits de vent"] = {
1282233,
},
["Récupérer des carillons des Sculpte-vents"] = {
1282234,
},
["Récupérer un étendard shen’dorei"] = {
1282235,
},
["Récupérer un rideau de Zéphras"] = {
1282236,
},
["Récupérer un oreiller shen’dorei fait main"] = {
1283496,
},
["Bernard-l’hermite rohart"] = {
1293028,
},
["Rune d’amélioration ligemarée"] = {
1295329,
},
["Invocation de rune d’amélioration ligemarée"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Palanquin du sire"] = {
1266982,
},
["Ensemble : tenue d’extérieur d’aventurier vétéran"] = {
1306128,
},
["Trou dans la glace"] = {
1294420,
1294446,
},
["Pêche dans un trou de glace"] = {
1294463,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
["Tente de pêche sur glace rohart"] = {
1295126,
},
["Roseron"] = {
1297823,
},
["Dame écarlate"] = {
1267077,
},
["Traquœil"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Faucon des flèches ombreux"] = {
1299156,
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
["Compagnon fidèle d’aventurier vétéran"] = {
1309376,
},
["Malice noire"] = {
1311627,
},
["Puits de vent shen’dorei"] = {
1309196,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Récupérer un puits de feu rohart"] = {
1309118,
},
["Récupérer un grill suspendu rohart"] = {
1309123,
},
["Récupérer un râtelier de matériel de pêche rohart"] = {
1309127,
},
["Fièregriffe céruléenne"] = {
1309109,
},
["[PH] Purple Cat Mount"] = {
1309110,
},
["[PH] Brown Cat Mount"] = {
1309112,
},
["[PH] White Blue Cat Mount"] = {
1309114,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
["Panse pleine"] = {
1320490,
1320491,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Récupérer un coffre sournois"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
