local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Geheimsoße"] = {
447873,
},
["Kleine Kumpelkekse"] = {
447874,
},
["Azj-Kahet-Spezial"] = {
447875,
456578,
},
["Geisterfisch-Schmaus"] = {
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
["Schattenerfüllter Gumbo"] = {
447878,
},
["Beutel des Balgsuchers"] = {
447888,
456864,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Hungerhaken"] = {
447900,
},
["Lord Zwielicht Mrrgglton junior"] = {
447902,
},
["Umbralamalgam"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Geschmolzener Mörser"] = {
447909,
447918,
449153,
449154,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["Tonsteinstürmer"] = {
447933,
},
["Sandsteinramolith"] = {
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
["Wilder Kieferkriecher"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Mitreiten - Aktiviert"] = {
447959,
},
["Mitreiten - Inaktiv"] = {
447960,
},
["Haltung - Surekisches Gedeihen"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["Düstere Berührung"] = {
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
["Vereinigende Flammen"] = {
447968,
},
["Plumpe Schnappklaue"] = {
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
["Tagschattentrank des rasanten Tempos"] = {
447975,
},
["Tagschattentrank der Chitinverteidigung"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Haltung - Surekische Dezimierung"] = {
447978,
},
["Düsternisschlag"] = {
447983,
},
["Inneres Lied"] = {
447989,
},
["Anomaliebeseitigungsprotokoll"] = {
447992,
},
["Schlafender Schlaf - Schinderalternative"] = {
447994,
},
["Strahlende Düsternis"] = {
447999,
448006,
451445,
451459,
451460,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["Schreibtisch verwenden"] = {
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
["Beutel mit Alchemieinnereien"] = {
448009,
462572,
},
["Herüberrufen"] = {
448010,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["Herbeirufung der Schattenflamme"] = {
448013,
448028,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["Schwacher Löwenfisch"] = {
448022,
},
["Düsterniseruption"] = {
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
["Haltung - Surekisches Sperrfeuer"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Licht verleihen"] = {
448040,
448086,
448087,
448088,
},
["[DNT] \"Here's the Plan\" - Bag of Betelsnax kill credit + conversation"] = {
448043,
},
["Delayed Credit [DNT]"] = {
448044,
448045,
},
["Kein automatischer Angriff"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Abgrundverderbnis"] = {
448057,
448064,
},
["Verhexung der Abscheulichkeit"] = {
448060,
448099,
448100,
},
["Boot anpingen - Ziel erreicht"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Leereeinschlag"] = {
448065,
448066,
448071,
1220608,
1220611,
1220614,
1233881,
1233882,
1233903,
1233905,
1233943,
1234077,
1234078,
1234090,
1247615,
1247616,
1262086,
1262087,
1277775,
1279518,
1279805,
1288181,
},
["Honigspucke"] = {
448067,
},
["Schwacher Löwenfisch - Schatzjagd"] = {
448073,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["Surekische Dezimierung"] = {
448090,
},
["Spielercharaktererfahrung"] = {
448095,
448400,
1247234,
1260881,
1261502,
},
["[DNT] Throw Hammer and Shield - 1"] = {
448108,
},
["[DNT] Throw Hammer and Shield - 2"] = {
448110,
},
["Seidenfalle"] = {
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
["Sublimierung"] = {
448119,
},
["Ensemble: Bademode für Tropensonnenaufgänge"] = {
448120,
},
["Ensemble: Rosa Tropenbadebekleidung"] = {
448121,
},
["Ensemble: Sonnige tropische Bademode"] = {
448123,
},
["Schwarzblut entziehen"] = {
448125,
},
["Wurmloch erzeugen"] = {
448126,
1247149,
},
["Portal zur Insel von Dorn"] = {
448128,
},
["Portal zu den Schallenden Tiefen"] = {
448129,
},
["Portal nach Heilsturz"] = {
448130,
},
["Portal nach Azj-Kahet"] = {
448131,
},
["Portal nach Lorenhall"] = {
448132,
474404,
1222984,
},
["Wurmlochgeneratorteleport"] = {
448133,
},
["Verblassender Ping"] = {
448153,
},
["Schockwellenbeben"] = {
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
["Blumenschmuck"] = {
448169,
},
["Düsterkugeln"] = {
448171,
448175,
448176,
448178,
462976,
462982,
},
["Kräftiges Gespinst"] = {
448174,
},
["Panzerhülle"] = {
448179,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["Schleimvermehrung"] = {
448185,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["Maschinenverteidigungseinheit 1-11"] = {
448188,
},
["[DNT] Front of the Line"] = {
448189,
},
["Lavaklumpen schleudern"] = {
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
["Kosmische Geschosse"] = {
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
["Irdenenwaffen anlegen"] = {
448205,
459397,
},
["Prototyp auslöschen"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["Spinnweben ausstoßen"] = {
448211,
448213,
448215,
},
["Panzerzuflucht"] = {
448212,
},
["Irdenentaschen anlegen"] = {
448221,
448222,
},
["Schleimsprüher"] = {
448224,
},
["Friendly Thak"] = {
448236,
},
["Abstoßende Salve"] = {
448247,
448248,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Videosequenz mit feststeckendem Luftschiff"] = {
448256,
},
["Umschlingender Ausbruch"] = {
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
["Freundlicher Thak - Schatzjagd"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Grabender Ansturm"] = {
448269,
448270,
448271,
448274,
1299130,
1299135,
1300083,
},
["Hilfebedürftig"] = {
448272,
},
["Faerin anpingen"] = {
448273,
460266,
463144,
463424,
},
["Abklingzeit von Licht"] = {
448275,
},
["Arsenal: Lodernde Teufelsfeuerwaffen"] = {
448277,
},
["Innerer Exitus"] = {
448278,
1271482,
},
["Leerenwunde"] = {
448279,
1254093,
},
["Notizen neu anordnen"] = {
448280,
448282,
},
["Medizinische Notizen des Entdeckers"] = {
448286,
454578,
},
["Munitionsnotizen des Entdeckers"] = {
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
["Widerhallende Verbindung"] = {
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
["Luftschiff Kampfjäger"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["Womp!"] = {
448341,
473149,
1217638,
},
["Käfersnacks platzieren"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Kanalisierung: Dunkle Wassermagie, Hände Vorzauber, Selbst"] = {
448345,
},
["Ätzende Spinnweben"] = {
448346,
},
["Eiszeitliche Detonation"] = {
448347,
449015,
},
["Brennender Wagen"] = {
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
["Blaubeerenexplosion"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Todesmasken"] = {
448364,
},
["Mangorowahnsinn"] = {
448367,
},
["Ultraorange"] = {
448368,
},
["Meeresausbruch"] = {
448369,
},
["Unheimliches Ungeheuer"] = {
448371,
448382,
448453,
},
["High Speaker Brinthe - Promotion - Title Override"] = {
448373,
},
["Gebunden durch Schicksal"] = {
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
["Ruf"] = {
448388,
},
["Säckchen mit sturmgeborenen Samenkörnern"] = {
448389,
},
["Begleitererfahrung"] = {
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
["Kaufpreis"] = {
448426,
},
["Gigaexplosion"] = {
448428,
449543,
469290,
469326,
469327,
471341,
471619,
1217953,
1218433,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["Surekische Anmut"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["Herausteleportieren"] = {
448440,
},
["Runenfesseln"] = {
448444,
},
["Unheimliches Brüllen"] = {
448449,
448452,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["Klebrig"] = {
448457,
448459,
468955,
},
["Kosmische Apokalypse"] = {
448458,
448460,
448461,
448464,
},
["Beißender Spott"] = {
448463,
448470,
},
["Holo-Strahl"] = {
448466,
},
["Todeskreischen"] = {
448468,
448469,
},
["Kaijubiss"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["Ängstliches Ungeheuer!"] = {
448479,
448481,
},
["Dunkles Gemetzel"] = {
448480,
448484,
450665,
450666,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["Schutz des Huldigers"] = {
448488,
448489,
448494,
448505,
448512,
448617,
462514,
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
["Angriffswurf"] = {
448514,
},
["Surekische Brutalität"] = {
448519,
},
["Buch der Inspiration des Lichts"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["BUMM!"] = {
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
["Pulsierender Schleim"] = {
448568,
448615,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["Leerenabsorbierung"] = {
448580,
},
["Leerenfels"] = {
448583,
452379,
},
["Boden ist unter Wasser"] = {
448587,
448605,
448611,
448801,
448804,
},
["Drohnen herbeiwinken"] = {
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
["Spielt Schachzug des Lichts"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Zauberfeuersphären"] = {
448601,
449849,
},
["Zauberfeuersphäre"] = {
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
["Anstachelndes Flüstern"] = {
448607,
448616,
},
["Tollkühne Zustellung"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[RP]Kerze entzündet"] = {
448620,
},
["Kanalisierung: Dunkle Wassermagie auf Ziel, Ziel ermächtigt"] = {
448626,
},
["Gegnerische Position"] = {
448631,
},
["Schildstampede"] = {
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
["Grabendes Beben"] = {
448644,
448650,
},
["Ich habe es geschafft!"] = {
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
["Fluch der Skardyn"] = {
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
["Anrufung: Arkaner Phönix"] = {
448658,
},
["Arkaner Phönix"] = {
448659,
},
["Säureblitz"] = {
448660,
448665,
449836,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Aufgeheizter Rucksack"] = {
448662,
},
["Käfig der Kobyss"] = {
448664,
},
["Combohagel"] = {
448667,
448668,
448670,
},
["Phantomernte"] = {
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
["Unterkrabbler der Witwe"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["[DNT] Axes"] = {
448683,
},
["Erbunterkrabbler"] = {
448685,
},
["Unterkrabbler des königlichen Hofs"] = {
448689,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Ätzender Niederschlag"] = {
448723,
448728,
},
["Schmutz entfernen"] = {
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
["Ensemble: Blauer Taucheranzug"] = {
448781,
},
["Ensemble: Tieftaucheranzug"] = {
448782,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Ensemble: Grüner Taucheranzug"] = {
448784,
},
["Ensemble: Kupfertaucheranzug"] = {
448785,
},
["Webspule"] = {
448786,
448811,
448893,
449092,
449093,
449160,
449457,
449467,
},
["Alte Texte der Irdenen"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["Heiliger Tribut"] = {
448791,
1246749,
},
["Abgenutzter Kampfleitfaden"] = {
448795,
},
["Konservierte Tränke"] = {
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
["Gossenermächtigung"] = {
448810,
},
["Kauterisierende Kerze"] = {
448815,
448819,
},
["Miefschuh"] = {
448821,
448823,
450757,
450760,
},
["Miefschuhe"] = {
448822,
},
["Maulwurfkäfig"] = {
448825,
448826,
448827,
448829,
},
["Krabbler"] = {
448836,
448838,
},
["Kanalisierung: Dunkle Wassermagie, Hände Vorzauber, Stehend, Selbst"] = {
448839,
},
["Dungeonbrowser"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["Kinder der Arathi - Schwerer Modus"] = {
448842,
},
["Blauer Reitfisch der Alten Götter"] = {
448845,
},
["Der Beobachter in den Wellen"] = {
448849,
},
["Kah, Legende der Tiefe"] = {
448850,
},
["Verderbter Tiefenlichtbehemoth"] = {
448851,
},
["Entweihender Wutausbruch"] = {
448852,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Lieferung fallen lassen"] = {
448855,
},
["Atomisierter Salinenschleim"] = {
448856,
},
["Handfeste Wut"] = {
448859,
450777,
},
["Eingeschworenenbefehle"] = {
448867,
},
["Verfluchter Glückstrank"] = {
448868,
459271,
},
["Seltsame Pheromone"] = {
448869,
},
["Felsstachel"] = {
448870,
448877,
448882,
},
["Uralte Fälle - Zauberwirker beschwören"] = {
448871,
},
["Uralte Fälle - Fernkämpfer beschwören"] = {
448872,
},
["Uralte Fälle - Nahkämpfer beschwören"] = {
448874,
},
["Kerzenhaufensteinbruch - Zauberwirker beschwören"] = {
448875,
},
["Pilzfußpolster"] = {
448876,
448879,
448881,
},
["Kerzenhaufensteinbruch - Nahkämpfer beschwören"] = {
448878,
},
["Kerzenhaufensteinbruch - Fernkämpfer beschwören"] = {
448880,
},
["Uralte Fälle - persönlichen Boss beschwören"] = {
448883,
},
["Kerzenhaufensteinbruch - persönlichen Boss beschwören"] = {
448884,
},
["Pilzfrische"] = {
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
["Feiger Stoß"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["Umbrablitz"] = {
448912,
1221207,
1236186,
1237745,
1242824,
1246881,
1262510,
1263264,
1271094,
1277360,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Kerzenermächtigung"] = {
448918,
},
["Erstaunliche Wunder"] = {
448924,
},
["Katalysator"] = {
448928,
1240814,
1266521,
1295818,
},
["Treuer Hut"] = {
448937,
448938,
454301,
},
["Gefesselter Schatten"] = {
448939,
},
["Beledars Brut"] = {
448941,
},
["Fass mit Glutbräu tragen"] = {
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
["Zinnoberroter Kaiserluchs"] = {
448978,
},
["Furchtloser Kaiserluchs"] = {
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
["Himmelsreitenglyphenresonanz"] = {
448988,
},
["Magie einsammeln"] = {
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
["Läuterung aufheben"] = {
449002,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["Schubkarre werfen"] = {
449032,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["Dringende Reparaturen"] = {
449036,
},
["Trishi"] = {
449046,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["Opfergrube - Zauberwirker beschwören"] = {
449054,
},
["Opfergrube - Fernkämpfer beschwören"] = {
449057,
},
["Opfergrube - Nahkämpfer beschwören"] = {
449058,
},
["Opfergrube - persönlichen Boss beschwören"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Lodernder Docht"] = {
449071,
449089,
450613,
450616,
450619,
},
["Drohne rufen"] = {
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
["Balliste abfeuern!"] = {
449087,
449105,
},
["Eifriges Geschick"] = {
449091,
},
["Regungsloses Stoßen"] = {
449101,
},
["Arsenal: Meeresgeborene Quel'Serrar-Klingen"] = {
449103,
},
["Arsenal: Feuergeborene Quel'Serrar-Klingen"] = {
449104,
},
["Empfindliches Gebräufass"] = {
449106,
},
["Florierendes Kunsthandwerk"] = {
449108,
},
["Laderschmettern"] = {
449110,
},
["Geschmiedete Hartnäckigkeit"] = {
449115,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["Kriegssäbler der Kor'kron"] = {
449126,
},
["Fassbrecher"] = {
449127,
},
["Kriegssäbler des Schwarzfelsklans"] = {
449132,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Gnadenlose Peitsche"] = {
449135,
449136,
449139,
},
["Schildwachenkriegswolf"] = {
449140,
},
["Schreinverteidiger von Goldrinn"] = {
449141,
},
["Kriegswolf der Kaldorei"] = {
449142,
},
["Neruberballiste"] = {
449144,
462034,
462523,
},
["[DNT] Ride Candlefly Dangling"] = {
449146,
},
["Feuer + Rauch + Ton"] = {
449147,
},
["Irdeneneigentum aufheben"] = {
449150,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Laderexplosion"] = {
449156,
},
["Interpretation"] = {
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
["Azeroths Erinnerungen"] = {
449161,
},
["Anmut der Maschine"] = {
449163,
},
["Fünffache Belohnungen"] = {
449164,
},
["Mythische Herausforderung"] = {
449166,
},
["Schlüsselsteinstufe festlegen: 2"] = {
449168,
1289311,
},
["Unterricht"] = {
449170,
},
["Schlüsselsteinstufe festlegen: 6"] = {
449171,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["Worgli der Besorgte"] = {
449173,
},
["Schlüsselsteinstufe festlegen: 4"] = {
449174,
},
["Schlüsselsteinstufe festlegen: 5"] = {
449175,
},
["Schlüsselsteinstufe festlegen: 7"] = {
449176,
},
["Schlüsselsteinstufe festlegen: 8"] = {
449177,
},
["Innere Schmiede"] = {
449178,
},
["Schlüsselsteinstufe festlegen: 9"] = {
449179,
},
["Schlüsselsteinstufe festlegen: 3"] = {
449180,
},
["Ursocs Geist"] = {
449182,
},
["Instinkte der Klaue"] = {
449184,
},
["Wissen des Hains"] = {
449185,
},
["Insel von Dorn - Zauberwirker"] = {
449186,
},
["Insel von Dorn - Nahkampf"] = {
449187,
},
["Insel von Dorn - Fernkampf"] = {
449188,
},
["Eichenhaut"] = {
449191,
},
["Süß duftende Sporen"] = {
449192,
},
["Flüssige Gestalt"] = {
449193,
},
["Insel von Dorn - persönlichen Boss beschwören"] = {
449194,
},
["Kostbare Blase"] = {
449196,
},
["Arachnophobia Cancel [DNT]"] = {
449199,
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
["Raffer"] = {
449229,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["Ätzende Fangzähne"] = {
449235,
449236,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["Transmutationsmeisterschaft von Khaz Algar"] = {
449238,
449949,
449950,
},
["Dagran - To Shadowvein - Quest Accept"] = {
449241,
},
["Objekt aktivieren - Geöffnet"] = {
449244,
449338,
449360,
462870,
},
["Toxisches Erblühen"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Entropische Rückgewinnung"] = {
449254,
},
["Ruf der Allianz"] = {
449256,
},
["Trompete des Rekruten"] = {
449257,
},
["Alter Maulwurf Rufus"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Docht"] = {
449264,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Karmesinrote Matschnase"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Giftbeschichtung"] = {
449273,
1307808,
1307809,
1307811,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Heranreifende Ermächtigung"] = {
449275,
},
["Hupsi"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Verwittertes Nordendsiegel"] = {
449284,
},
["Verdauender Speichel"] = {
449285,
456910,
471176,
1217441,
1217446,
1217526,
1236643,
1239793,
},
["Klein-Mannie"] = {
449286,
},
["Manakaskade"] = {
449293,
449314,
449322,
},
["Vorräte tragen: Stickstoff-behandelte Rak-Ush-Erde"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Edikt des Tempos"] = {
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
["Schatten der Zwietracht"] = {
449318,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["Chemische Explosion"] = {
449323,
464485,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["Lediglich ein Rückschlag"] = {
449330,
449336,
460565,
1246023,
},
["Edikt der Ausdauer"] = {
449340,
},
["Edikt des Eifers"] = {
449341,
},
["Edikt der Regeneration"] = {
449342,
},
["Edikt der Wut"] = {
449343,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["Anmut der Maschine - Einschlagsschaden"] = {
449348,
},
["Sonnenzornhinrichtung"] = {
449349,
},
["Leerenportalsprung"] = {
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
["Brustplatte und Zunderkasten platzieren"] = {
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
["Thrall-Kostüm"] = {
449364,
},
["Pinkhautgräber"] = {
449369,
},
["Blut und Donner!"] = {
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
["Kodex der Sonnenwanderer"] = {
449382,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["Werft die Netze aus!"] = {
449385,
449387,
449388,
},
["Synergetischer Gebräuterialisation"] = {
449386,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["Glorreiches Glühen"] = {
449394,
451073,
451223,
},
["Illidan-Kostüm"] = {
449395,
1253947,
},
["Ihr wisst nicht, was Euch erwartet"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Pirschertier"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["Kriegshorn des Rekruten"] = {
449406,
},
["Ruf der Horde"] = {
449407,
},
["[DNT] Spy Trail"] = {
449408,
},
["Amulett der Untergrundbestie"] = {
449410,
449710,
},
["Entflammender Ausstoß"] = {
449411,
451492,
},
["Den Moment genießen"] = {
449412,
},
["Schiefersteinramolith"] = {
449415,
},
["Ebenhautramolith"] = {
449416,
},
["Schieferramolith"] = {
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
["Teleport zur Scholomance"] = {
449424,
},
["Teleport zum Scharlachroten Kloster"] = {
449428,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["Geschmolzener Schauer"] = {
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
["Liebesräuber"] = {
449452,
449453,
449459,
},
["Gestohlenes Herz"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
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
["Teufelsfledermaus des geschmiedeten Gladiators"] = {
449466,
},
["Zerschmettertes Herz"] = {
449469,
449476,
},
["Scheuer Schnüffler"] = {
449472,
},
["Geschmolzener Funke"] = {
449474,
},
["Schnief"] = {
449475,
},
["Guacamull"] = {
449477,
},
["Lieb mich..."] = {
449480,
},
["Lieb mich nicht..."] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Schmelzfunkenlache"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Vorräte tragen: Killerkleintier-Kekse"] = {
449493,
},
["Vorräte tragen: Unzensierte Vermessungskarten"] = {
449500,
},
["Bündel des Fungianer-Mystikers"] = {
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
["Nostwins Rückholdienst"] = {
449508,
449510,
1225968,
1225969,
},
["Aschenholtzbrutzelstecher"] = {
449511,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Gluthonigfunkenstecher"] = {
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
["Teleport zum Heim des Wissens"] = {
449526,
},
["[DNT]Cosmetic Flavor"] = {
449529,
},
["Film abbrechen"] = {
449532,
453781,
1214020,
1217776,
1310045,
},
["[DNT] Fuel Loot Credit"] = {
449533,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Teleport to Start"] = {
449534,
},
["Geschmolzene Kette"] = {
449535,
},
["Sprungbereit"] = {
449537,
449538,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Blutiger Haken des Tiefenjägers"] = {
449541,
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Vorräte tragen: Gesalzener Kobyss-Schenkel"] = {
449547,
},
["Moschusprankenkalb"] = {
449550,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Zukunftsentzündung"] = {
449558,
},
["Meteorit"] = {
449559,
449560,
449562,
449569,
456137,
456139,
},
["Meteoritenbrand"] = {
449561,
449566,
},
["Nerubischer Giftpfeil"] = {
449563,
449892,
},
["Reparierende Flammen"] = {
449564,
},
["Quecksilbrige Kräuter"] = {
449571,
},
["Ominöse Kräuter"] = {
449572,
},
["Quecksilbrige Vereinigung"] = {
449573,
},
["Ominöse Vereinigung"] = {
449574,
},
["Flüchtige Vereinigung"] = {
449575,
},
["Vorräte tragen: Larven-Baumstämme"] = {
449576,
},
["Ensemble: Umhangständer des unbegrabenen Aspiranten"] = {
449577,
449755,
449773,
},
["Absichtliches Ausbrüten"] = {
449578,
},
["Heldentalente"] = {
449579,
},
["Vorräte tragen: Geschmuggelte Kriegsseide"] = {
449580,
},
["Tollkühnes Ausbrüten"] = {
449581,
449593,
449594,
449595,
},
["Leichter als Luft"] = {
449582,
449586,
449590,
449609,
},
["Vorräte tragen: Verleumderisches Erpressungsmaterial"] = {
449583,
},
["Ensemble: Umhangständer des unbegrabenen Gladiators"] = {
449588,
},
["Vorräte tragen: Oktobeeren-Nährstoffpulver"] = {
449589,
},
["Vorräte tragen: Modulare Panzerergänzungen"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["Rundmantie"] = {
449596,
},
["Ausweiden und zerlegen"] = {
449604,
},
["Vorräte tragen: Polyedrische Chancengeneratoren"] = {
449605,
},
["Vorräte tragen: \"Töpferteile\" (BRENNBAR)"] = {
449607,
},
["Vorräte tragen: Gästebuch mit Notizen"] = {
449608,
},
["Vorräte tragen: Blutschneckennutztiere"] = {
449611,
},
["Vorräte tragen: Brutosauruszügel"] = {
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
["Erinnerung an Al'ar"] = {
449619,
},
["Nekrolythenlehren"] = {
449620,
450563,
},
["Erinnerungen kombinieren"] = {
449621,
449623,
449628,
},
["Netzsprechen"] = {
449622,
},
["Seelenbannfluch"] = {
449624,
450538,
},
["Minischlange des Astralkaisers"] = {
449626,
},
["Lektionen in Entkräftung"] = {
449627,
},
["Eifer des Besessenen"] = {
449629,
},
["Tückischer Schnitter"] = {
449631,
449826,
},
["Sataiels Wille"] = {
449637,
},
["Erinnerungen durchtränken"] = {
449639,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Belagerungsfeuerbombe"] = {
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
["Leerenbrecher"] = {
449664,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["Uraltes Waffenöl"] = {
449666,
451302,
451437,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["Geschmolzener Streitkolben"] = {
449687,
457539,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Zwillingsklingenstoß"] = {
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
["Abschreckendes Heulen"] = {
449693,
},
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["Verheerende Schreckenswelle"] = {
449696,
449774,
},
["Durchdrungene Klingen"] = {
449697,
},
["Wunde der Giftklinge"] = {
449698,
},
["Blutige Seelenstärke"] = {
449701,
1291530,
},
["Freunde an dunklen Orten"] = {
449703,
},
["Wunde der Leerenklinge"] = {
449705,
449732,
},
["Ewige Knechtschaft"] = {
449707,
},
["Schwarmsignal"] = {
449711,
449713,
449716,
},
["Spinnweben des Entführers"] = {
449712,
},
["Larve füttern"] = {
449714,
449717,
449728,
},
["Werkzeugkasten beschwören"] = {
449718,
},
["Schutz der Sturmwehr"] = {
449721,
449724,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["Feuerscheinblitz"] = {
449726,
},
["Kokon zerstören"] = {
449730,
449745,
449746,
449748,
449749,
},
["Rohrreinigung"] = {
449761,
},
["Grasfresser"] = {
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
["Toxischer Hinterhalt"] = {
449776,
449786,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["Würmchentrainingslager"] = {
449789,
},
["Kristalline Koaleszenz"] = {
449792,
},
["Saftige Seele"] = {
449793,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["Göttlicher Strahlenkranz"] = {
449806,
},
["Rubinäugiger Hirschpanzer"] = {
449807,
},
["Kampfschale von Rak-Ush"] = {
449808,
},
["Grüner Hirschpanzer"] = {
449809,
},
["Hellbrauner Hirschpanzer"] = {
449810,
},
["Gebet zum Licht"] = {
449812,
449845,
},
["Schleifsand"] = {
449815,
},
["Notruf"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Überragende Macht"] = {
449821,
},
["Übertakteter Schlag"] = {
449828,
},
["Siedender Strom"] = {
449834,
449835,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Chat"] = {
449846,
449870,
449872,
449972,
1250558,
},
["Impaling Spike Visual"] = {
449850,
},
["Passrune der Spelunke"] = {
449854,
},
["Ereignis bei Abschluss von beiden Zielen"] = {
449855,
},
["Weltquest + Ruhm starten"] = {
449863,
},
["Alternative starten"] = {
449866,
},
["Waren der Arathi tragen"] = {
449867,
449868,
},
["Energiekompression"] = {
449874,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["Jadegeladener Blitz"] = {
449878,
},
["Räuberischer Instinkt"] = {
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
["Verfinsternder Horizont"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["Heulen des Alphas"] = {
449937,
},
["Schimmerndes Chaos"] = {
449938,
},
["Säureapokalypse"] = {
449940,
449943,
449944,
449945,
449959,
449962,
},
["Kryptische Anweisungen"] = {
449946,
449948,
},
["Nexuskonvergenz-Divergenz neu ausrichten"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Unkontrollierte Manaschmiedenemission"] = {
449952,
462341,
},
["Arkankristall"] = {
449953,
},
["Ätherische Machtverbindung"] = {
449954,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Frischer Schnitt"] = {
449960,
},
["Verbesserte dämonische Taktiken"] = {
449961,
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["Sumpfbolzen"] = {
449965,
470582,
},
["Rettungsseil"] = {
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
["Aufgeladener Anub'arash"] = {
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
["Zurücksetzungsaura für Splitterverfolgung"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Verderbtes Antlitz"] = {
449992,
},
["Stechender Schwall"] = {
449993,
},
["Symphonische Explosion"] = {
450003,
},
["Funke der Magi"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Aufgeladene Strangspinnerin Takazj"] = {
450008,
},
["Tiefe des Wahnsinns - Fernkämpfer beschwören"] = {
450016,
},
["Tiefe des Wahnsinns - Nahkämpfer beschwören"] = {
450017,
},
["Tiefe des Wahnsinns - Zauberwirker beschwören"] = {
450018,
},
["Tiefe des Wahnsinns - persönlichen Boss beschwören"] = {
450019,
},
["Energontransporterverteiler normalisieren"] = {
450025,
},
["Spinnnensprung"] = {
450039,
450045,
450061,
},
["Darmexplosion"] = {
450055,
},
["Erkundung: Insel von Dorn starten"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Erkundung: Die Schallenden Tiefen starten"] = {
450058,
},
["Erkundung: Heilsturz starten"] = {
450059,
},
["Erkundung: Azj-Kahet starten"] = {
450060,
},
["Theater starten"] = {
450062,
},
["Schnüffeln starten"] = {
450063,
},
["Mit Verbreitung des Lichts starten"] = {
450064,
},
["Bekanntheit"] = {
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
["In einem Gespinst gefangen"] = {
450075,
450076,
450808,
},
["Umklammerung der Tiefe"] = {
450082,
450087,
},
["Fluch der Entropie"] = {
450095,
},
["Manifestierte Angst"] = {
450096,
454556,
},
["Prismatischen Edelstein synchronisieren"] = {
450099,
},
["[DNT] AFK Aura"] = {
450112,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["Nxs Schattenschlag"] = {
450119,
},
["[DNT] Summon Loader"] = {
450120,
},
["Orkanansturm"] = {
450121,
450124,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["Toxinhagel"] = {
450125,
450126,
450127,
450764,
},
["Entropische Verwüstung"] = {
450129,
},
["Frostiger Hagel"] = {
450134,
450135,
450136,
},
["Trägheitsprotokolle"] = {
450139,
},
["Vxs Frostschlitzen"] = {
450151,
450158,
450340,
},
["Moorastansturm"] = {
450153,
450177,
450178,
},
["Rasche Reflexe"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Clear ZZ-01-47 Name Override on Abandon"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Weltenseelenresonanz"] = {
450173,
},
["Strahlende Überzeugung"] = {
450179,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["Blubbernder Sprung"] = {
450182,
450186,
468003,
},
["Größere Ausrichtung"] = {
450184,
},
["Klauenanfall"] = {
450196,
450200,
450205,
},
["Nethermunition"] = {
450206,
454004,
},
["Stellare Verstärkung"] = {
450212,
450214,
},
["Kernlegierung"] = {
450216,
},
["Aufgeladene Legierung"] = {
450217,
},
["Geheiligte Legierung"] = {
450218,
},
["Eisenklauenlegierung"] = {
450219,
},
["Ewiggeschmiedete Sabatons"] = {
450220,
},
["Ewiggeschmiedete Brustplatte"] = {
450221,
},
["Ewiggeschmiedeter Großgürtel"] = {
450222,
},
["Ewiggeschmiedeter Verteidiger"] = {
450223,
},
["Ewiggeschmiedeter Helm"] = {
450224,
},
["Ewiggeschmiedete Beinplatten"] = {
450225,
},
["Ewiggeschmiedete Unterarmschienen"] = {
450226,
},
["Ewiggeschmiedete Schulterstücke"] = {
450227,
},
["Ewiggeschmiedete Stulpen"] = {
450228,
},
["Ewiggeschmiedeter Stecher"] = {
450229,
},
["Ewiggeschmiedeter Dolch"] = {
450230,
},
["Ewiggeschmiedetes Langschwert"] = {
450231,
},
["Ewiggeschmiedete Kriegsgleve"] = {
450232,
},
["Ewiggeschmiedeter Streitkolben"] = {
450233,
},
["Ewiggeschmiedete Großaxt"] = {
450234,
},
["Geladenes Hexerschwert"] = {
450235,
},
["Geladene Runenaxt"] = {
450236,
},
["Geladener Kieferbrecher"] = {
450237,
},
["Geladenes Claymore"] = {
450238,
},
["Geladene Hellebarde"] = {
450239,
},
["Geladener Berster"] = {
450240,
},
["Geladener Verkünder"] = {
450241,
},
["Geladener Schlitzer"] = {
450242,
},
["Geweihte Schritte"] = {
450245,
455211,
455212,
455214,
},
["Beledars Bollwerk"] = {
450246,
457591,
457592,
457593,
},
["Entziehendes Stilett"] = {
450250,
453573,
458624,
458630,
},
["Eisenklauenstilett"] = {
450251,
},
["Eisenklauenlangdolch"] = {
450252,
},
["Eisenklauenschwert"] = {
450253,
},
["Eisenklauenschlagringe"] = {
450254,
},
["Eisenklauengroßstreitkolben"] = {
450255,
},
["Eisenklauenaxt"] = {
450256,
},
["Eisenklauengroßaxt"] = {
450257,
},
["Plattensabatons des Gräbers"] = {
450258,
},
["Plattenbrustpanzer des Gräbers"] = {
450259,
},
["Entwickelter Großgürtel des Gräbers"] = {
450260,
},
["Entwickelter Verteidiger des Gräbers"] = {
450261,
},
["Entwickelter Helm des Gräbers"] = {
450262,
},
["Entwickelte Beinplatten des Gräbers"] = {
450263,
},
["Plattenunterarmschienen des Gräbers"] = {
450264,
},
["Entwickelte Schulterstücke des Gräbers"] = {
450265,
},
["Entwickelte Stulpen des Gräbers"] = {
450266,
},
["Sichel des Gesellen"] = {
450267,
},
["Spitzhacke des Gesellen"] = {
450268,
},
["Kürschnermesser des Gesellen"] = {
450269,
},
["Nadelsatz des Gesellen"] = {
450270,
},
["Ledermesser des Gesellen"] = {
450271,
},
["Lederwerkzeuge des Gesellen"] = {
450272,
},
["Schmiedehammer des Gesellen"] = {
450273,
},
["Schmiedewerkzeugkasten des Gesellen"] = {
450274,
},
["Sichel des Kunsthandwerkers"] = {
450275,
},
["Spitzhacke des Kunsthandwerkers"] = {
450276,
},
["Kürschnermesser des Kunsthandwerkers"] = {
450277,
},
["Nadelsatz des Kunsthandwerkers"] = {
450278,
},
["Ledermesser des Kunsthandwerkers"] = {
450279,
},
["Lederwerkzeuge des Kunsthandwerkers"] = {
450280,
},
["Schmiedehammer des Kunsthandwerkers"] = {
450281,
},
["Schmiedewerkzeugkasten des Kunsthandwerkers"] = {
450282,
},
["Hammer des irdenen Meisters"] = {
450283,
},
["Geschmiedeter Rahmen"] = {
450284,
},
["Eisenklauenschleifstein"] = {
450285,
},
["Eisenklauenklingenstein"] = {
450286,
},
["Eisenklauengewichtsstein"] = {
450287,
},
["Einstellbarer Rahmen"] = {
450288,
},
["Gehärteter Rahmen"] = {
450289,
},
["Kerngeschmiedeter Reparaturhammer"] = {
450291,
455531,
},
["Kerngeschmiedeter Dietrich"] = {
450292,
455532,
},
["Brutstätte"] = {
450294,
450305,
450315,
473232,
},
["Kloster"] = {
450295,
450306,
450316,
},
["Kobold"] = {
450296,
450307,
450317,
},
["Gießerei"] = {
450297,
450308,
450318,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["Stadt der Fäden"] = {
450301,
450309,
450320,
},
["Metbrauerei Glutbräu"] = {
450302,
450310,
450321,
},
["Ara-Kara"] = {
450303,
450311,
450322,
},
["Morgenbringer"] = {
450304,
450312,
450323,
463434,
463437,
463445,
},
["Erweckungsmaschine"] = {
450314,
},
["Mal des Feuerlords"] = {
450325,
},
["Weltboss + Seltene"] = {
450326,
},
["Schlachtzug (Normal)"] = {
450328,
},
["Schlachtzug (Heroisch)"] = {
450329,
},
["Krachendes Momentum"] = {
450334,
450335,
450342,
},
["Königliche Webung"] = {
450337,
450341,
},
["Kerzenwerfer"] = {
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
["Kein Blick zurück"] = {
450373,
451447,
},
["Extrapolierte Schüsse"] = {
450374,
},
["Wächterpräzision"] = {
450375,
},
["Feuern und Nachladen"] = {
450376,
},
["Seitenlinie"] = {
450378,
450845,
},
["Belebender Impuls"] = {
450379,
451173,
},
["Augen zu"] = {
450381,
},
["Symphonisches Arsenal"] = {
450383,
451194,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["Gnadenlose Klinge"] = {
450400,
},
["+20 Angeln von Khaz Algar"] = {
450401,
},
["Flüsternder Windewurm"] = {
450402,
},
["[DND] Talk"] = {
450413,
},
["Verzögerungsaura"] = {
450414,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["Umbralinspiration"] = {
450418,
450419,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["Zähflüssige Tropfen"] = {
450424,
450425,
450439,
},
["Chibefähigung"] = {
450426,
},
["Kämpferinstinkte"] = {
450427,
},
["Speichelschuss"] = {
450428,
450430,
},
["Kollision des Kerzenleiters"] = {
450429,
},
["Letzter Aufstieg"] = {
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
["Frieden und Wohlstand"] = {
450448,
},
["Regenerierender Panzer"] = {
450449,
},
["Wilder Spurt"] = {
450450,
},
["Tektonisches Brüllen"] = {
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
["Warmer Winterhauchpulli"] = {
450467,
450525,
450649,
},
["Krachbummbesatzung"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["Altvater Winters Waffenset"] = {
450470,
450679,
450771,
},
["Expresszugset"] = {
450471,
450782,
450803,
},
["Arsenal: Höllenblütenkeule"] = {
450472,
},
["Arsenal: Höllenblütenhammer"] = {
450474,
},
["Arsenal: Höllenblütenmesser"] = {
450475,
},
["Arsenal: Höllenblütenzauberstab"] = {
450476,
},
["Arsenal: Höllenblütenstangenwaffe"] = {
450477,
},
["Arsenal: Höllenblütenschild"] = {
450478,
},
["Arsenal: Höllenblütenstab"] = {
450479,
},
["Arsenal: Höllenblütenbogen"] = {
450481,
},
["Arsenal: Höllenblütenkriegsgleve"] = {
450482,
},
["Arsenal: Höllenblütenschwert"] = {
450484,
},
["Arsenal: Höllenblütengroßschwert"] = {
450485,
},
["Arsenal: Höllenblütenaxt"] = {
450486,
},
["Arsenal: Höllenblütenzweig"] = {
450487,
},
["Baaah!"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["Erhebender Fels"] = {
450491,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["Schwächender Speichel"] = {
450505,
472128,
},
["Aspekt der Harmonie"] = {
450508,
450521,
450526,
450531,
450567,
450711,
450763,
450769,
},
["Wirbelnde Wut"] = {
450513,
450515,
},
["Umfang des Windes"] = {
450514,
},
["Netz des Anglers"] = {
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
["Sprunghafte Beweglichkeit"] = {
450520,
},
["Realität zerfetzen"] = {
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
["Ferngesteuerte Golems beschwören"] = {
450542,
},
["Eingewebte Aegis"] = {
450546,
},
["Bei Questannahme - Freyholtz - bei Annahme - Q2"] = {
450547,
},
["Jadegang"] = {
450552,
450553,
},
["Harmonie der Himmel"] = {
450558,
},
["Netzschrecken rufen"] = {
450568,
457949,
472002,
472158,
472159,
},
["Fluss des Chis"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["Netzschrecken"] = {
450573,
450575,
450578,
450592,
457943,
465878,
},
["Exkretauswurf"] = {
450605,
},
["Canos Kugel"] = {
450611,
452707,
452708,
},
["Glug Glugs Rakete"] = {
450621,
452718,
452719,
},
["Flinke Kunst"] = {
450622,
450627,
},
["Stück beendet"] = {
450623,
},
["Himmlische Entschlossenheit"] = {
450638,
},
["Toxified Veins"] = {
450660,
},
["Ätzende Reaktion"] = {
450661,
},
["Berstende Runen"] = {
450677,
450861,
450862,
450863,
},
["Gezackte Widerhaken"] = {
450681,
450710,
450712,
450714,
},
["Erzeimer tragen"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["\"Die 50 Verse der Abhärtung\""] = {
450696,
},
["\"Die 50 Verse des Strahlens\""] = {
450699,
},
["Innere Abhärtung"] = {
450706,
},
["Fokussierter Jähzorn"] = {
450707,
},
["Schutz der Hingabe"] = {
450719,
},
["Zorn der Hingabe"] = {
450721,
},
["Dynomacht"] = {
450726,
458302,
},
["Blitzausstoß"] = {
450729,
},
["Feuriger Fels"] = {
450730,
450741,
450742,
450744,
},
["[DNT] Baelgrim's Fall Phase"] = {
450732,
},
["[DNT] Level 60 XP Amp"] = {
450740,
},
["Grimmwebekäfig"] = {
450754,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Honigbolzen"] = {
450766,
},
["Keks eines Überlebenskünstlers"] = {
450770,
},
["Erkunden"] = {
450772,
450839,
450841,
},
["Geläutertes Wasser des Überlebenskünstlers"] = {
450774,
},
["Tiefensystem - Erbeuteter Schatz"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Wirbelfontäne"] = {
450779,
450785,
450788,
450797,
450799,
},
["Cheer [DNT]"] = {
450780,
},
["Schaufelhieb"] = {
450781,
},
["Parfümwurf"] = {
450783,
450784,
450791,
},
["Glutgiftsalve"] = {
450786,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Entropieblitz"] = {
450790,
450792,
450795,
},
["Heiltrank des Überlebenskünstlers"] = {
450794,
},
["Manatrank des Überlebenskünstlers"] = {
450802,
},
["Flinke Flamme"] = {
450807,
},
["Rotes Raketengewehr"] = {
450809,
450815,
450816,
450829,
},
["Mine aufschneiden"] = {
450817,
},
["Kerzenerleuchteter Schauer"] = {
450823,
},
["Spähender Schattenwerfer des Wesirs"] = {
450825,
},
["Lodernde Lohen"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["Kosmische Narbe"] = {
450834,
},
["Spähender Schattenwerfer des Generals"] = {
450837,
},
["Splitter kombinieren"] = {
450842,
},
["Sturmschleier lichten"] = {
450843,
},
["Spähender Schattenwerfer der Weberin"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["Harmonischer Schachzug"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["Unendliche Stacheln"] = {
450872,
450873,
450886,
450887,
450898,
},
["Manifestation"] = {
450875,
},
["Siegel des Priorats"] = {
450877,
},
["Reise durch die Schatten"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Bestärkt vom Licht"] = {
450882,
},
["Funkenstichwurf"] = {
450885,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["Ausgeglichene Strategie"] = {
450889,
451508,
451514,
},
["Käseaufprall"] = {
450890,
},
["Käse werfen"] = {
450891,
},
["Endloser Zug"] = {
450892,
},
["Käsewurffahrzeug"] = {
450893,
},
["Klumpig"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Tanggriff"] = {
450906,
},
["Sandtornado"] = {
450907,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Pfad der Wiederauferstehung"] = {
450912,
451084,
},
["Bluterfüllter Panzer"] = {
450914,
},
["Frischegeruch"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Griff des Berges"] = {
450924,
450929,
451696,
},
["Brutausbruch"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Fluch des Märtyrertums"] = {
450933,
},
["Glockenschlag der Verfolgung"] = {
450939,
},
["Glutansturm"] = {
450941,
450946,
450948,
450955,
},
["Werfen!"] = {
450953,
450954,
},
["Glutversengter Boden"] = {
450957,
},
["Jankys Feinstes"] = {
450959,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["Weg der Tausend Hiebe"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["Krachbummraser"] = {
450968,
450971,
450975,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Funkenspuckerkerze"] = {
450974,
450995,
},
["Old God Aura to Boss"] = {
450976,
},
["Stolz von Pandaria"] = {
450979,
},
["Existenz zertrümmern"] = {
450980,
451016,
451080,
},
["Starker Einschlag"] = {
450982,
451037,
451039,
},
["Schutz und Dienst"] = {
450984,
},
["Mit gutem Beispiel voran"] = {
450985,
451058,
472743,
},
["Allen Widrigkeiten zum Trotz"] = {
450986,
451061,
},
["Auge des Veteranen"] = {
450987,
},
["Effektives Training"] = {
450989,
},
["Präzise Kampfkunst"] = {
450990,
},
["Vorausschauendes Training"] = {
450992,
451230,
},
["Wachsame Beobachtung"] = {
450993,
451233,
},
["Weisheit der Mauer"] = {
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
["Gesplitterter Funke der Omen"] = {
450997,
},
["Willensbrecherstrahl"] = {
450998,
451001,
451004,
451005,
451010,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Kochen mit den Stahlstoßes."] = {
451000,
451187,
452293,
},
["Loderndes Öl"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["Einfluss des oppressiven Orators"] = {
451011,
},
["Klare Bestimmung"] = {
451017,
},
["Prügelladung"] = {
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
["Mantra der Hartnäckigkeit"] = {
451029,
},
["Aufsteigende Wut"] = {
451033,
},
["Mantra der Reinheit"] = {
451036,
451253,
451452,
},
["Arkane Seele"] = {
451038,
453413,
1223522,
},
["Tigerlebenskraft"] = {
451041,
},
["Gebrüll aus dem Himmel"] = {
451043,
452701,
},
["Honigschleimblitz"] = {
451044,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["Großherzige Gabe"] = {
451046,
451051,
451054,
451056,
},
["Gesundheit entziehen"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Wasserwurffahrzeug"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["Honigkumpel"] = {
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
["Surekischer Hammer"] = {
451069,
451072,
451422,
451908,
},
["Schlachtzug (Schlachtzugbrowser)"] = {
451081,
},
["Entropische Netze"] = {
451086,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["Arathibombe legen"] = {
451091,
},
["Arathibombendetonation"] = {
451094,
},
["Seidenpanzer"] = {
451097,
},
["Klebenova"] = {
451098,
},
["Aufbrechender Kokon"] = {
451104,
451107,
},
["Rage des Taktikers"] = {
451112,
},
["Erstarrter Schatten"] = {
451114,
471662,
},
["Abyssalexplosion"] = {
451119,
},
["Augen von Immol'thar"] = {
451127,
},
["Schwächlinge loswerden"] = {
451130,
451131,
451702,
},
["Wartungsüberladung"] = {
451169,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["Entropischer Rückstoß"] = {
451176,
},
["Stabilität"] = {
451179,
},
["Klares Ziel"] = {
451181,
},
["39,5-Tonnen-Schmettern"] = {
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
["Feuer beschwören 1"] = {
451191,
},
["Braune Laubwanze"] = {
451193,
},
["Feuer verschwinden lassen"] = {
451195,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["Kein Feuer"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Bericht des Meisterspions"] = {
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
["Sternlichtleitung"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["Leerenansturm"] = {
451218,
451221,
451222,
451252,
451295,
460051,
1223164,
1229175,
1232619,
1232621,
1232622,
1232628,
1235308,
},
["Einhüllende Schattenflamme"] = {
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
["Schattenflammenschlitzer"] = {
451241,
},
["Schattenhafter Zuwachs"] = {
451248,
},
["Geschenkgetümmel"] = {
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
["Dämonenwoge"] = {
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
["Stiefel"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Feuerblitznachwehen"] = {
451272,
451502,
},
["Stachelsturm"] = {
451273,
451277,
451362,
},
["Surekische Waffe"] = {
451279,
451283,
452055,
452056,
},
["Faulender Ansturm"] = {
451280,
451284,
451291,
},
["Faulender Schlick"] = {
451285,
451287,
},
["Holy Fire Flashbang - 2 [DNT]"] = {
451286,
},
["Schwarzes Bollwerk"] = {
451288,
451305,
451310,
459186,
},
["Stellare Trägheit"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["Batzen flüchtiges Blut"] = {
451292,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["Bewegungsschub"] = {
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
["Auge der Königin"] = {
451309,
},
["Erscheinung beschwören"] = {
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
["Geschmolzener Motor"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Unsteter Motor"] = {
451319,
461325,
},
["Reactive Toxin"] = {
451320,
},
["Stolen Loader (DNT)"] = {
451322,
},
["Teleportiert sich 5 Meter hinter das Ziel."] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Leerenexkursion"] = {
451332,
451333,
451335,
451510,
},
["Belastende Strapaze"] = {
451334,
},
["Tentakelhut umwandeln"] = {
451336,
},
["Kappe des obersten Anglers umwandeln"] = {
451337,
},
["Nats Trinkhut umwandeln"] = {
451338,
},
["Stiefel der Bucht umwandeln"] = {
451339,
},
["Alten abgewetzter Angelhut umwandeln"] = {
451340,
},
["Nat Pagles Extremanglerstiefel umwandeln"] = {
451341,
},
["Wettergegerbten Angelhut umwandeln"] = {
451342,
},
["Nats Hut umwandeln"] = {
451343,
},
["Dunkelmond-Anglermütze umwandeln"] = {
451344,
},
["Stampfer des angelnden Art umwandeln"] = {
451345,
},
["Sandalen des angelnden Art umwandeln"] = {
451346,
451348,
},
["Treter des angelnden Art umwandeln"] = {
451347,
},
["Gespräch: Wasserwerke repariert"] = {
451363,
},
["Verdünntes Toxin"] = {
451366,
451720,
451727,
453615,
},
["Tröstlicher Kerzenschein"] = {
451367,
451368,
},
["Ermächtigende Dunkelheit"] = {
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
["Stabilisieren!"] = {
451372,
451373,
451374,
451375,
},
["Perfekte Balance!"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["Tollkühne Taktik"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["Geistdurchbohrer"] = {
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
["Dunkles Ungetüm"] = {
451417,
},
["Signiertes Strategiehandbuch"] = {
451418,
},
["Nur ein Beutel Wachs"] = {
451419,
},
["Radiating Gloom"] = {
451420,
451450,
},
["Nautilussalve"] = {
451423,
451426,
451427,
451428,
451429,
},
["Erfolgsauftrag"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["Beifallsruf"] = {
451432,
451433,
},
["Erhabenheit des Phönix"] = {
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
["Kampfkunstkombi"] = {
451454,
451457,
},
["Zwirbel-Wirbel!"] = {
451461,
451464,
},
["Beorderte Elemente"] = {
451462,
451463,
451754,
},
["Allgemein defensiv, passiv - Stoff"] = {
451472,
456228,
},
["Zähflüssige Wiederherstellung"] = {
451473,
},
["Tauber-Sauber!"] = {
451474,
451475,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Tunnel durchbrechen"] = {
451483,
},
["Rauferfokus"] = {
451485,
},
["Himmelsreißer der Sureki"] = {
451486,
},
["Gezähmter Himmelsreißer"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Aufsteigender Himmelsreißer"] = {
451491,
},
["Mutiger Impuls"] = {
451495,
},
["Nullschmettern"] = {
451496,
451532,
451533,
451543,
},
["Tritt hervor..."] = {
451497,
},
["Buchsen-Luchsen!"] = {
451501,
},
["Schlagabfolge"] = {
451515,
},
["Ertappen"] = {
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
["Drehender Strudel"] = {
451524,
},
["Wissen des Verheerten Tempels"] = {
451529,
451859,
},
["Halbmondstahl"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["Verspielte Blase"] = {
451538,
},
["Scheues Schnellhufhainhorn beschwören"] = {
451541,
},
["Scheuen Höhlenbohrer beschwören"] = {
451542,
},
["Scheuen Kahetigräber beschwören"] = {
451547,
},
["Scheue Orkankrähe beschwören"] = {
451548,
},
["Scheuen Kaheitikrabbler beschwören"] = {
451549,
},
["Scheue qualmende Glutbiene beschwören"] = {
451550,
},
["Scheuen Kahetiunterkrabbler beschwören"] = {
451551,
},
["Scheues Schieferhorn beschwören"] = {
451552,
},
["Scheuen Sturmkluftwurm beschwören"] = {
451553,
},
["Scheuen Krolusk beschwören"] = {
451554,
},
["Scheuen Sturmwolf beschwören"] = {
451555,
},
["Scheuen Lauerer beschwören"] = {
451556,
},
["Scheuen Kahetisteinbohrer beschwören"] = {
451557,
},
["Scheue Sturmkrähe beschwören"] = {
451558,
},
["Scheuen Stahlklauenbohrer beschwören"] = {
451559,
},
["Scheuen Klingenhauerkrolusk beschwören"] = {
451560,
},
["Scheuen Mahlstromwolf beschwören"] = {
451561,
},
["Scheue Glutbiene beschwören"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["Abgelenkter Widerstand"] = {
451568,
},
["Schützender Sturmschleier"] = {
451570,
},
["Höchstfokussierter Jade"] = {
451573,
},
["Im Kampf verwundet"] = {
451575,
},
["Eins mit dem Wind"] = {
451576,
454484,
},
["[DNT] Aggro Pull"] = {
451578,
},
["Funkensalze werfen"] = {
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
["Lichtquell"] = {
451592,
451595,
451597,
},
["Ausstoßstrahl"] = {
451593,
451594,
451596,
451599,
451600,
451601,
452208,
464947,
471445,
471450,
},
["Cosmetic - Smoke / Spark - Base Attachment"] = {
451603,
},
["Fließende Schritte"] = {
451608,
},
["Netzbombenziel"] = {
451611,
},
["Zwielichtflamme"] = {
451612,
451613,
451617,
},
["Zwielichtglut"] = {
451614,
451615,
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["I.N.G.A. Energetisiert"] = {
451705,
},
["Haustierverkleidung"] = {
451707,
451708,
},
["[DNT] Set Visual"] = {
451731,
},
["Scheuen Eisenbalgmahlstromwolf beschwören"] = {
451733,
},
["Schleimige Membran"] = {
451734,
451736,
471669,
},
["Erfolgreiche Unterbrechung"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["Sturmreiterflugabzeichen"] = {
451742,
451748,
451750,
},
["Irdener Wappenrock"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Kraterschöpfer"] = {
451757,
},
["Explosive Genialität"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["Strahlende Flamme"] = {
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
["Kanonenkugel abfeuern"] = {
451775,
},
["Ausrüstung werfen"] = {
451778,
1288458,
1288459,
},
["Aggressionsmodul ablenken"] = {
451779,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["Ewiger Schrecken"] = {
451782,
451790,
451791,
451794,
451795,
451796,
451801,
},
["Düsteres Ritual"] = {
451783,
451784,
451785,
451788,
451789,
},
["Schutt zerstören"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Wildstoffmütze umwandeln"] = {
451797,
},
["Meisterhafte Wildstoffmütze umwandeln"] = {
451798,
},
["Abyssalleitungen"] = {
451802,
},
["Arsengrün"] = {
451804,
451813,
},
["Blähplatzer"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["Klebriger Sturm"] = {
451820,
451834,
451841,
},
["Sturmgebundenes Aufwertungsset anwenden"] = {
451821,
451824,
451825,
},
["Pulverisierendes Zerschmettern"] = {
451822,
},
["Doppelte Bedrohung"] = {
451823,
451835,
451839,
},
["Aufwertungsset des Verteidigers anwenden"] = {
451826,
451827,
451828,
},
["Doppellagiges Aufwertungsset anwenden"] = {
451829,
451830,
451831,
},
["Kataklysmische Evolution"] = {
451832,
452488,
},
["Restaurierter Kastenschlüssel"] = {
451838,
453185,
1219467,
1239571,
1254739,
1269905,
1269906,
1280013,
},
["Materie verschlingen"] = {
451840,
451847,
},
["Dachraketen"] = {
451842,
451852,
},
["Tiefbeuteschluchtquest"] = {
451844,
},
["Anomaler Eifer"] = {
451845,
},
["Seltener Tiefenschlüssel des Konvents der Tiefen erworben"] = {
451846,
},
["Königsviolett"] = {
451850,
451851,
},
["Karminrot"] = {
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
["Anomale Schatten"] = {
451866,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["Massenbeben"] = {
451871,
},
["Spontane Einäscherung"] = {
451875,
},
["Krebsführend"] = {
451876,
},
["Blauer Blitz"] = {
451877,
451885,
},
["Gewässer beködern"] = {
451878,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Bot montieren"] = {
451883,
451890,
},
["Ockergelb"] = {
451889,
451891,
},
["Grimmwebenkugel"] = {
451893,
451913,
451936,
452041,
452045,
},
["Anomale Ermächtigung"] = {
451895,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["Wachsschutz"] = {
451924,
},
["Anmut Beladars"] = {
451929,
451930,
451931,
},
["Azeritwoge: III"] = {
451934,
},
["Angeltagebuch - Erlernen - Trödelnder Häsling"] = {
451935,
},
["Umbralwind"] = {
451939,
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["Jadeschnelligkeit"] = {
451943,
},
["Angeltagebuch - Erlernen -Blutbarsch"] = {
451944,
},
["Angeltagebuch - Erlernen - Kristalliner Stör"] = {
451945,
},
["Angeltagebuch - Erlernen - Bismutbitterling"] = {
451946,
},
["Angeltagebuch - Erlernen - Dornischer Hecht"] = {
451947,
},
["Angeltagebuch - Erlernen - Stiller Flussbarsch"] = {
451948,
},
["Angeltagebuch - Erlernen - Arathorhammerfisch"] = {
451949,
},
["Angeltagebuch - Erlernen - Azj-Kahet-Slumhai"] = {
451950,
},
["Angeltagebuch - Erlernen - Goldkiemenforelle"] = {
451951,
},
["Angeltagebuch - Erlernen - Knabberelritze"] = {
451952,
},
["Angeltagebuch - Erlernen - Blasser Hüllenfisch"] = {
451953,
},
["Angeltagebuch - Erlernen - Majestätischer Dottyback"] = {
451954,
},
["Angeltagebuch - Erlernen - Tosender Anglersucher"] = {
451955,
},
["Angeltagebuch - Erlernen - Spiegelregenbogenfisch"] = {
451956,
},
["Angeltagebuch - Erlernen - Flüsternder Sterngucker"] = {
451957,
},
["Angeltagebuch - Erlernen - Blutroter Dornhai"] = {
451958,
451967,
},
["Angeltagebuch - Erlernen - Stacheliger Seerabe"] = {
451959,
},
["Angeltagebuch - Erlernen - Königinnenköderfisch"] = {
451960,
},
["Angeltagebuch - Erlernen - Verfluchter Geisterfisch"] = {
451961,
},
["Angeltagebuch - Erlernen - Kah, König der Tiefen"] = {
451962,
},
["Angeltagebuch - Erlernen - Eintrag"] = {
451969,
},
["Lavafaust"] = {
451971,
455136,
},
["Klobige Eingeweide abbrechen"] = {
451973,
},
["Kobyssmonster beschwören"] = {
451979,
},
["Kreegs kräftiges Gebräu"] = {
451981,
},
["Übungsverheerer"] = {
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
["Zähflüssiger Überfluss"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Lichtfragment"] = {
451999,
452001,
453956,
454051,
454299,
1248740,
},
["[DNT] Summon River Raft"] = {
452000,
},
["Ermutigen!"] = {
452002,
},
["Pfeifenpuzzle zurücksetzen"] = {
452006,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Kürzlich ermutigt"] = {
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
["Unterdrückende Flammen"] = {
452023,
452024,
},
["Play Success Sound - Happy"] = {
452026,
},
["Ensemble: Kupferornat der Irdenen"] = {
452029,
},
["Sturmspringer"] = {
452031,
452033,
452035,
452044,
},
["Dunkler Schmiss"] = {
452032,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Innereienernte"] = {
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
["Zähe Gerinnung"] = {
452054,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["Surekischer Enthaupter"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Zet-Zet startet Energiekammer neu"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["Zähe Manipulation"] = {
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
["Geronnene Dunkelheit"] = {
452099,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["Classic: Zeitwanderungsmarkierung"] = {
452107,
454925,
472070,
},
["Taktvoll"] = {
452108,
},
["Verteidigt"] = {
452111,
},
["Erinnerung an mich selbst"] = {
452114,
},
["Finsterer Reißzahn"] = {
452118,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["Erwachte Schatten"] = {
452121,
452127,
452144,
452145,
},
["Zufällig Elite-Aal auswählen"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Zufällig Elite-Schleimskelett auswählen"] = {
452124,
},
["Zufällig Elite-Krabbe auswählen"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Zufällig Elite-Makrura auswählen"] = {
452131,
},
["Zufällig Elite-Salamanther auswählen"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["Lasst sie die Stiefel spüren!"] = {
452142,
},
["Nerubischer Grabstein"] = {
452143,
},
["Eiersack"] = {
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
["Rigoroser Hieb"] = {
452151,
},
["Das war zu leicht!"] = {
452152,
},
["Kerzenscheinschild"] = {
452153,
},
["Wütende Heugabel"] = {
452158,
},
["Chemischer Spritzer"] = {
452160,
},
["Genesungsgespinst"] = {
452162,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["Klagelied des Untergangs"] = {
452164,
},
["Seidenlied"] = {
452171,
},
["Energieerfüllte Feuerhonigmilch"] = {
452172,
452182,
452202,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["Fanatischer Ansturm"] = {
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
["Weiser Witz"] = {
452183,
},
["Ausstoßprotokoll"] = {
452186,
},
["Leysicht"] = {
452187,
},
["Beutel mit wütenden Fungi"] = {
452191,
452197,
452199,
452200,
},
["Leytrinker"] = {
452196,
453758,
},
["Heureka"] = {
452198,
},
["Prallgefüllt mit Licht"] = {
452203,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["Ausgewählter Drachenschwarm"] = {
452212,
452213,
},
["Anomaler Scan"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Thundo"] = {
452223,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Schrei des Beutejägers"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["Blutgerinnsel"] = {
452237,
452239,
452245,
452299,
452313,
459379,
1300981,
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
["RP annähern"] = {
452249,
},
["Schwarzblutphiole"] = {
452261,
452262,
452263,
},
["Kreatur essen/hacken"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["Stufe??"] = {
452267,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Tiefenhainrose"] = {
452269,
},
["Meister des schnellen Kostümwechsels"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["Anomale Visionen"] = {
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
["Locus-Übertragung"] = {
452286,
452292,
},
["Strang des Fürsten"] = {
452288,
},
["Erdversklavung"] = {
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
["Passende Reittiere"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["Vermächtnis der Irdenen"] = {
452304,
},
["Gesegnete Klingenkunst"] = {
452306,
452308,
452309,
},
["Zeichen der Vergangenheit"] = {
452307,
},
["Infizierter Ausstoß"] = {
452314,
452317,
452320,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["Reittierassistenz"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Blitzregen"] = {
452334,
},
["Strang der Aufgestiegenen"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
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
["Sie beobachten Euch..."] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["Monströser Schrecken"] = {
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
["Strang der Königin"] = {
452360,
},
["Strang des Entzweiten"] = {
452361,
452365,
452366,
452800,
452801,
452804,
},
["Wildkralle beschwören"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Strang des Weisen"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Stabstoß"] = {
452378,
},
["Axt des Sturmverteidigers"] = {
452381,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Treibstoffsplitter kombinieren"] = {
452385,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["Reiter der Apokalypse - Auflösungszauber - Herein - Frost"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Reiter der Apokalypse - Auflösungszauber - Heraus - Frost"] = {
452390,
},
["Reiter der Apokalypse - Auflösungszauber - Herein - BLUT"] = {
452391,
},
["Reiter der Apokalypse - Auflösungszauber - Heraus - BLUT"] = {
452393,
},
["Reiter der Apokalypse - Auflösungszauber - Herein - VERFALL"] = {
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
["Welle der Entkräftung"] = {
452403,
453263,
},
["Streben nach Wut"] = {
452404,
},
["Fokussierter Hass"] = {
452405,
},
["Verbesserter Seelenreißer"] = {
452407,
},
["Gewaltsame Verwandlung"] = {
452409,
},
["Andauernde Folter"] = {
452410,
453314,
},
["Freigelassener Jähzorn"] = {
452411,
},
["Lehren des Leids"] = {
452412,
453236,
453239,
},
["Aufsteigendes Monster"] = {
452414,
452550,
},
["Dämonische Intensität"] = {
452415,
},
["Skorpionexplosion"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["Sprengstoff der Irdenen"] = {
452421,
},
["Notizen studieren"] = {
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
["Weberattenschätze"] = {
452446,
},
["Schatz: Weberattenschätze"] = {
452447,
},
["Schnellbeschwörung"] = {
452450,
},
["Reiter der Apokalypse - Auflösungszauber - Heraus - VERFALL"] = {
452453,
},
["Reiter der Apokalypse - Auflösungszauber - Herein - UNHEILIG"] = {
452455,
},
["Wanze platzieren"] = {
452465,
452510,
},
["Reiter der Apokalypse - Auflösungszauber - Heraus - UNHEILIG"] = {
452467,
},
["Erderneuerung"] = {
452468,
},
["Heilung der Risse"] = {
452469,
},
["Korb mit drakonischen Blumen"] = {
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
["Rubinblüte"] = {
452480,
},
["Azurlilie"] = {
452481,
},
["Viridianblume"] = {
452482,
},
["Obsidianiris"] = {
452483,
},
["Zeitberührtes Gänseblümchen"] = {
452484,
},
["Dämonische Verheerung"] = {
452486,
},
["Verzehrendes Feuer"] = {
452487,
456640,
},
["Zeichen der Verdammnis"] = {
452490,
462030,
469991,
},
["Durch die Flammen kämpfen"] = {
452494,
},
["Abyssischer Blick"] = {
452497,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Von tödlichem Effekt erfasst"] = {
452501,
},
["Dunkle Inbrunst"] = {
452502,
},
["Zuweisung der Schnittstelle"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["Paket der Weberin"] = {
452505,
},
["Kriegstruhe des Generals"] = {
452507,
},
["Heldengedenkstätten"] = {
452508,
},
["Kopfgelder und Denkmäler"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["[DNT] Greench Died"] = {
452517,
},
["List des Erfinders"] = {
452519,
},
["Steingeborenen Koloss beschwören"] = {
452520,
},
["Vollstreckerin der Königin beschwören"] = {
452521,
},
["Vorrat des Wesirs"] = {
452522,
},
["Diplomatischer Austausch"] = {
452523,
},
["Störung und Ausgrabung"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["Uralten T3 beschwören"] = {
452531,
},
["Uralten Wächter beschwören"] = {
452534,
},
["Sphäre des Astraleums"] = {
452535,
452547,
452554,
},
["Hand des Schicksals"] = {
452536,
},
["Schicksalsgebundene Münze (Zahl)"] = {
452538,
452917,
},
["Schicksalsgebundene Münze"] = {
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
["Flaggentimer"] = {
452551,
},
["Verderbte Seele beschwören"] = {
452553,
},
["Dunkle Wache beschwören"] = {
452564,
},
["Grausamer Intellekt"] = {
452565,
},
["Unrat hochwürgen"] = {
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
["Taro nehmen"] = {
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
["Ewigfadenspule"] = {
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
["Knoblauch schälen"] = {
452633,
},
["Taro würfeln"] = {
452634,
},
["Kräuter hacken"] = {
452635,
},
["Mangold schneiden"] = {
452636,
},
["Frage stellen: Höhle?"] = {
452637,
},
["Frage stellen: Rezept?"] = {
452638,
},
["Frage stellen: Gemüse?"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Fransenfederhippogryph"] = {
452643,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["Jagdbär der Amani"] = {
452645,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["Tragbaren Berufsmöglichkeitenprojektor beschwören"] = {
452647,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["Labortisch des Alchemisten"] = {
452655,
},
["Antineblinisch"] = {
452657,
},
["Klonker rufen!"] = {
452658,
452659,
},
["Erinnerungserscheinung"] = {
452660,
452663,
},
["Auf Klonker reiten"] = {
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
["Konzentrierte Explosion"] = {
452671,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["Pult des Verzauberers"] = {
452674,
},
["Werkbank des Tüftlers"] = {
452675,
},
["Zeichentisch des Schreibers"] = {
452676,
},
["Werkbank des Juweliers"] = {
452677,
},
["Lederverarbeiterwerkzeugbank"] = {
452678,
},
["Arbeitstisch des Schneiders"] = {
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
["Kochfeuergefahr"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["Nebli"] = {
452706,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Schroffi"] = {
452711,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Drachenöde - Szenarioaura des Eingesponnenen Kreuzfahrers"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["Beherrschendes Aufspießen"] = {
452730,
},
["Tod des Eingesponnenen Kreuzfahrers - Befreiten Kreuzfahrer beschwören"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Tod des Eingesponnenen Kreuzfahrers - Wegelagerer beschwören"] = {
452734,
},
["Eisenschreiterunterstützung"] = {
452735,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Scheue gewaltige Sturmschuppe beschwören"] = {
452749,
},
["Nekrotische Blase"] = {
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
["Kämpft um Halt!"] = {
452762,
453032,
},
["Strahlender Hieb"] = {
452764,
},
["Herzsuchender Gesundheitsinjektor"] = {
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
["Scheuen Dunkelstecher beschwören"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Scheuen Schreckensschwingenstecher beschwören"] = {
452776,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Elfenbeinfarbener Goliathus"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Andersweltliche Wut"] = {
452785,
},
["Scheue Kahetipanzerdrohne beschwören"] = {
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
["Mutation katalysieren"] = {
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
["Veränderlicher Panzer"] = {
452810,
452812,
452813,
},
["Zum Punkt springen"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["Weißsträhnes Pferd"] = {
452817,
},
["Erinnerung an uralte Waffen"] = {
452819,
452859,
453554,
},
["Mograines Pferd"] = {
452820,
},
["Memory VFX"] = {
452821,
},
["Nazgrims Pferd"] = {
452822,
},
["Trollbanns Pferd"] = {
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
["Mit Luchs anfreunden"] = {
452841,
},
["Flugblatt ausgeben"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Gesichtsgriff"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Tüfteleien"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Furchtbrechers Echo"] = {
452867,
452872,
},
["Übertaktete S.E.L.F.I.E.-Kamera"] = {
452869,
},
["Irdener Lieferbohrer"] = {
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
["Dampfnova"] = {
452884,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["Herzsuchender Gesundheitsinjektor {TEST}"] = {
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
["Dämonische Taktiken"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Herzsuchender Gesundheitsinjektor {TEST2}"] = {
452900,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Rasche Erschaffung"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Zermalmende Kiefer"] = {
452910,
},
["Zärtlich"] = {
452911,
452931,
},
["Schutz des Lampenanzünders"] = {
452915,
452918,
},
["Schicksalsgebundene Münze (Kopf)"] = {
452923,
456479,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["Dämonischer Gesundheitsstein"] = {
452930,
},
["Skardynverwandlung"] = {
452933,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["Triangulationsmatrix"] = {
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
["Zorn der Wurzeln"] = {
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
["Dämonischen Gesundheitsstein herstellen"] = {
452982,
452987,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["Radläuferunterstützung"] = {
452992,
},
["Ruft A-CHIMED-S!"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Energetisierter Familiar"] = {
452997,
454020,
},
["Verbesserte Berührung der Magi"] = {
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
["Gebundener Zorn"] = {
453027,
1233194,
},
["Call Down Beam Visual"] = {
453033,
},
["Flüchtige Agonie"] = {
453034,
453035,
},
["Trankbombeexplosion"] = {
453039,
},
["Leitfähige Verfolgung"] = {
453041,
453042,
453048,
453052,
},
["Entfernen..."] = {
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
["Leerenberührter Schmetterschlag"] = {
453062,
453064,
},
["Bandana [DNT]"] = {
453065,
},
["Ermächtigtes instabiles Gebrechen"] = {
453070,
453077,
},
["Klebrige Salve"] = {
453073,
},
["Kanalschildkröte von Dalaran"] = {
453076,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Verbesserter Schattenblitz"] = {
453080,
},
["Aufgegeben"] = {
453083,
},
["Schlamm ausstoßen"] = {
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
["Honiglache"] = {
453098,
453101,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["Umarmung des Beschwörers"] = {
453105,
},
["Gezackter Stein"] = {
453116,
453119,
453121,
},
["Schnitzerei"] = {
453120,
458980,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["Schleuderklumpen"] = {
453129,
453130,
473918,
473921,
473923,
473933,
},
["Ätzklumpen"] = {
453131,
},
["Belohnungsgrenze"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Gewickelte Spule"] = {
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
["Kollabierende Nacht"] = {
453140,
453141,
453153,
453154,
453171,
453173,
453184,
},
["[DNT] murroch saurolisk ping area"] = {
453143,
},
["Glutgiftsperrfeuer"] = {
453144,
453145,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["Hauchdünne Spinnweben"] = {
453149,
453152,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Coole Brille"] = {
453155,
},
["Beledars Einstimmung"] = {
453156,
},
["Fackel des Höhlenforschers"] = {
453163,
},
["Nekrotischer Stich"] = {
453164,
453174,
},
["Gerissene Grausamkeit"] = {
453172,
},
["Sprungverteidigungspunkt"] = {
453178,
},
["Wachs beisteuern"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Bruchklippen"] = {
453187,
453188,
453190,
453192,
},
["Fungusfeuerball"] = {
453191,
},
["Silberstreifenszepter"] = {
453193,
},
["Necro Warning (DNT)"] = {
453197,
},
["Ausstoßendes Beben"] = {
453200,
1217608,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["Luftröhre zerdrücken"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["Anhaltende Ausdünstungen"] = {
453211,
453377,
},
["Obsidianstrahl"] = {
453212,
453213,
453214,
453275,
453310,
},
["Belobigung der Thoriumbruderschaft"] = {
453215,
},
["Belobigung des Stamms der Zandalari"] = {
453217,
},
["Belobigung der Entweihten"] = {
453218,
},
["Belobigung des Bunds von Arathor"] = {
453219,
},
["Belobigung der Argentumdämmerung"] = {
453220,
},
["Belobigung der Holzschlundfeste"] = {
453221,
},
["Belobigung der Wintersäblerausbilder"] = {
453223,
},
["Belobigung der Ravasaurusausbilder"] = {
453225,
},
["Belobigung des Frostwolfklans"] = {
453226,
},
["Belobigung der Sturmlanzengarde"] = {
453227,
},
["Belobigung der Hydraxianer"] = {
453228,
},
["Belobigung des Kriegshymnenklans"] = {
453229,
},
["Belobigung der Silberschwingen"] = {
453230,
},
["Belobigung der Brut Nozdormus"] = {
453231,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Wurzelerneuerung"] = {
453242,
453252,
},
["Geplatztes Koagulum"] = {
453247,
},
["Wilde schwarze Kampfschildkröte"] = {
453255,
},
["Ride [DNT]"] = {
453256,
459719,
},
["Miniflammeo"] = {
453266,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["Trungalische Sporenbombe"] = {
453273,
453291,
453292,
},
["Alchemieabklingzeiten zurücksetzen"] = {
453274,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Trungalische Sporen"] = {
453277,
},
["Säckchen des Kuriers von Arathor"] = {
453281,
},
["Hauptmann der Sureki"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Rückkehrprotokolle aktivieren"] = {
453299,
},
["Radläufer beschwören"] = {
453300,
453301,
},
["Riesiger Saphirbrocken"] = {
453304,
},
["Tied Up (DNT)"] = {
453308,
},
["Pentagold-Prisma des Professors"] = {
453313,
},
["Großzügig!"] = {
453315,
},
["Aus der Stadt geworfen"] = {
453316,
453351,
453819,
459043,
459044,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Zuckerpilze"] = {
453324,
},
["Zurückgelassene Beute"] = {
453325,
},
["Teleport: Erweckungsmaschine"] = {
453336,
460387,
},
["Teleport: Vorhalle des Erwachens"] = {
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
["Erfolgszuhörer"] = {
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
["Erosionspolierte Steintafel"] = {
453381,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Erinnerung an Dornen"] = {
453386,
453390,
453396,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["Mal des Auslöschers"] = {
453391,
453392,
454666,
454673,
454677,
},
["[DNT] Tending the Bar"] = {
453397,
},
["Erinnerung an einen wilden Kampf"] = {
453401,
453410,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["Wirbelndes Feuer"] = {
453405,
},
["Wirbelnde Luft"] = {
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
["Unkraut jäten..."] = {
453417,
},
["Butterblumenhologramm"] = {
453419,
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
["Die Nebenwirkungen spüren"] = {
453425,
453427,
},
["Gewaltiges Glück"] = {
453428,
},
["Flüchtiger Schlamm"] = {
453429,
453431,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Lavaguss"] = {
453435,
453437,
},
["Goblineismine"] = {
453436,
453438,
},
["Instabile Präsenz"] = {
453439,
453442,
},
["[DNT]Dummy Test"] = {
453446,
},
["Vorhut der Gerechtigkeit"] = {
453451,
},
["Grenzfall"] = {
453457,
},
["Kürzlich bestraft"] = {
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
["Vom Winde verweht"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["Erinnerung an langes Leben"] = {
453485,
453486,
453557,
},
["Rekalibrierte Sicherungen"] = {
453488,
},
["[DNT] Drain Corpse"] = {
453489,
},
["Erinnerung an einen vorgetäuschten Tod"] = {
453490,
453492,
453555,
},
["Autotelefon"] = {
453491,
},
["Todespirscher"] = {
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
["Schockwellen der Sureki"] = {
453507,
453509,
},
["Taschengranate"] = {
453510,
453782,
},
["Verfallwirbel"] = {
453511,
453512,
453514,
},
["Verfallschmettern"] = {
453513,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["Strahlendes Akkordspielzeug"] = {
453517,
},
["Schattenzauberer"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Aderlasszerfleischung"] = {
453551,
},
["Erinnerung an wilde Kämpfe"] = {
453552,
},
["Königsviolett eingefärbt"] = {
453558,
},
["Karminrot eingefärbt"] = {
453561,
},
["Arsengrün eingefärbt"] = {
453566,
},
["Pakt der Ered'ruin"] = {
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
["Beledars Segen"] = {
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
["Markerschütterndes Schreien"] = {
453577,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Schaben"] = {
453580,
},
["Patsch!"] = {
453588,
453591,
},
["Verdammniswache"] = {
453590,
1251979,
},
["Blutwandern"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["Arkane Entkräftung"] = {
453598,
453599,
},
["Äthereinstimmung"] = {
453600,
453601,
453602,
458388,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Heißhunger"] = {
453604,
},
["Auslöschungsprotokoll"] = {
453611,
453612,
},
["Kerze in Haustiergröße"] = {
453621,
},
["Mönchsklassenset, Braumeister, 11.0, 2 Teile"] = {
453623,
},
["Mönchsklassenset, Braumeister, 11.0, 4 Teile"] = {
453624,
},
["Mönchsklassenset, Windläufer, 11.0, 4 Teile"] = {
453625,
454505,
},
["Mönchsklassenset, Windläufer, 11.0, 2 Teile"] = {
453626,
},
["Mönchsklassenset, Nebelwirker, 11.0, 4 Teile"] = {
453627,
},
["Mönchsklassenset, Nebelwirker, 11.0, 2 Teile"] = {
453628,
},
["Todesritterklassenset, Blut, 11.0, 2 Teile"] = {
453629,
},
["Todesritterklassenset, Blut, 11.0, 4 Teile"] = {
453630,
},
["Todesritterklassenset, Frost, 11.0, 4 Teile"] = {
453631,
},
["Todesritterklassenset, Unheilig, 11.0, 4 Teile"] = {
453632,
},
["Todesritterklassenset, Unheilig, 11.0, 2 Teile"] = {
453633,
},
["Todesritterklassenset, Frost, 11.0, 2 Teile"] = {
453634,
},
["Kriegerklassenset, Waffen, 11.0, 2 Teile"] = {
453636,
},
["Kriegerklassenset, Waffen, 11.0, 4 Teile"] = {
453637,
},
["Kriegerklassenset, Furor, 11.0, 4 Teile"] = {
453638,
},
["Kriegerklassenset, Furor, 11.0, 2 Teile"] = {
453639,
},
["Kriegerklassenset, Schutz, 11.0, 2 Teile"] = {
453640,
},
["Kriegerklassenset, Schutz, 11.0, 4 Teile"] = {
453641,
},
["Hexenmeisterklassenset, Gebrechen, 11.0, 4 Teile"] = {
453642,
},
["Hexenmeisterklassenset, Gebrechen, 11.0, 2 Teile"] = {
453643,
},
["Hexenmeisterklassenset, Dämonologie, 11.0, 2 Teile"] = {
453644,
},
["Hexenmeisterklassenset, Dämonologie, 11.0, 4 Teile"] = {
453645,
},
["Hexenmeisterklassenset, Zerstörung, 11.0, 4 Teile"] = {
453646,
},
["Hexenmeisterklassenset, Zerstörung, 11.0, 2 Teile"] = {
453647,
},
["Jägerklassenset, Treffsicherheit, 11.0, 2 Teile"] = {
453648,
},
["Jägerklassenset, Treffsicherheit, 11.0, 4 Teile"] = {
453650,
},
["Jägerklassenset, Tierherrschaft, 11.0, 4 Teile"] = {
453651,
},
["Jägerklassenset, Überleben, 11.0, 2 Teile"] = {
453652,
},
["Jägerklassenset, Überleben, 11.0, 4 Teile"] = {
453653,
},
["Jägerklassenset, Tierherrschaft, 11.0, 2 Teile"] = {
453654,
},
["Paladinklassenset, Vergeltung, 11.0, 2 Teile"] = {
453655,
},
["Paladinklassenset, Vergeltung, 11.0, 4 Teile"] = {
453656,
},
["Paladinklassenset, Schutz, 11.0, 2 Teile"] = {
453657,
},
["Priesterklassenset, Heilig, 11.0, 2 Teile"] = {
453658,
453677,
},
["Paladinklassenset, Heilig, 11.0, 4 Teile"] = {
453659,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Paladinklassenset, Schutz, 11.0, 4 Teile"] = {
453662,
},
["Druidenklassenset, Wächter, 11.0, 4 Teile"] = {
453664,
},
["Druidenklassenset, Wächter, 11.0, 2 Teile"] = {
453665,
},
["Druidenklassenset, Gleichgewicht, 11.0, 2 Teile"] = {
453666,
},
["Druidenklassenset, Gleichgewicht, 11.0, 4 Teile"] = {
453667,
},
["Druidenklassenset, Wiederherstellung, 11.0, 4 Teile"] = {
453668,
},
["Druidenklassenset, Wiederherstellung, 11.0, 2 Teile"] = {
453669,
},
["Druidenklassenset, Wildheit, 11.0, 2 Teile"] = {
453670,
},
["Ruferklassenset, Verstärkung, 11.0, 4 Teile"] = {
453671,
456220,
456221,
},
["Ruferklassenset, Verstärkung, 11.0, 2 Teile"] = {
453672,
},
["Ruferklassenset, Bewahrung, 11.0, 2 Teile"] = {
453673,
},
["Ruferklassenset, Bewahrung, 11.0, 4 Teile"] = {
453674,
},
["Ruferklassenset, Verheerung, 11.0, 4 Teile"] = {
453675,
},
["Ruferklassenset, Verheerung, 11.0, 2 Teile"] = {
453676,
},
["Priesterklassenset, Heilig, 11.0, 4 Teile"] = {
453678,
},
["Priesterklassenset, Disziplin, 11.0, 4 Teile"] = {
453679,
},
["Priesterklassenset, Disziplin, 11.0, 2 Teile"] = {
453680,
},
["Priesterklassenset, Schatten, 11.0, 2 Teile"] = {
453681,
},
["Priesterklassenset, Schatten, 11.0, 4 Teile"] = {
453682,
},
["Schamanenklassenset, Elementar, 11.0, 2 Teile"] = {
453684,
},
["Schamanenklassenset, Elementar, 11.0, 4 Teile"] = {
453685,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Definitiver Mord"] = {
453687,
453693,
},
["Wildheit von F'harg"] = {
453704,
},
["Schamanenklassenset, Wiederherstellung, 11.0, 2 Teile"] = {
453705,
},
["Schamanenklassenset, Wiederherstellung, 11.0, 4 Teile"] = {
453706,
},
["Dämonenjägerklassenset, Rachsucht, 11.0, 2 Teile"] = {
453707,
},
["Schamanenklassenset, Verstärkung, 11.0, 4 Teile"] = {
453708,
},
["Durchnässtes Schmettern"] = {
453709,
},
["Dämonenjägerklassenset, Rachsucht, 11.0, 4 Teile"] = {
453710,
},
["Dämonenjägerklassenset, Verwüstung, 11.0, 2 Teile"] = {
453711,
},
["Dämonenjägerklassenset, Verwüstung, 11.0, 4 Teile"] = {
453712,
},
["Schurkenklassenset, Meucheln, 11.0, 2 Teile"] = {
453713,
},
["Schurkenklassenset, Meucheln, 11.0, 4 Teile"] = {
453714,
},
["Schurkenklassenset, Gesetzlos, 11.0, 2 Teile"] = {
453715,
},
["Schurkenklassenset, Täuschung, 11.0, 2 Teile"] = {
453716,
},
["Schurkenklassenset, Täuschung, 11.0, 4 Teile"] = {
453717,
},
["Schurkenklassenset, Gesetzlos, 11.0, 4 Teile"] = {
453718,
},
["Magierklassenset, Frost, 11.0, 2 Teile"] = {
453719,
},
["Magierklassenset, Frost, 11.0, 4 Teile"] = {
453720,
},
["Magierklassenset, Feuer, 11.0, 4 Teile"] = {
453721,
},
["Magierklassenset, Feuer, 11.0, 2 Teile"] = {
453722,
},
["Magierklassenset, Arkan, 11.0, 2 Teile"] = {
453723,
},
["Magierklassenset, Arkan, 11.0, 4 Teile"] = {
453724,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Wort der Vorherrschaft"] = {
453726,
},
["Ewig brennende Zündung"] = {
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
["Verstärkte Zustandsveränderung"] = {
453729,
},
["Strahlender Gesang"] = {
453731,
},
["Brackiges Erbrochenes"] = {
453732,
453733,
453747,
453748,
453757,
453760,
453761,
},
["Tangplosion"] = {
453735,
453736,
453738,
453745,
453749,
458788,
},
["Salz treten"] = {
453739,
},
["Treuer Hund"] = {
453741,
},
["Luftverteidigungskugeln"] = {
453742,
453743,
453750,
453756,
453767,
},
["Schnelldocht-Instantkerzenset"] = {
453753,
453759,
},
["Heiligfeuerpein"] = {
453763,
},
["Heiligfeuernova"] = {
453766,
},
["Leytrinkerecho"] = {
453770,
457507,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["Titanenflammen"] = {
453776,
},
["Manifestierte Macht"] = {
453783,
},
["Ramolith des irdenen Weihekandidaten"] = {
453785,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["Ermächtigte Wogen"] = {
453799,
},
["Explosives Gebräu"] = {
453810,
},
["Sammelwerkzeuge"] = {
453812,
463323,
},
["Versteckte Chaoskomponente"] = {
453813,
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["Königlicher Faden"] = {
453820,
453825,
},
["Versteckte Chaosabklingzeit"] = {
453823,
},
["Energiezyklus"] = {
453828,
},
["Erweckungsruf"] = {
453840,
453841,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Konzentrierte Infusion"] = {
453844,
},
["Resonanzenergie"] = {
453845,
453846,
453850,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["Bergsprung"] = {
453854,
453855,
},
["Eingesponnenes Opfer"] = {
453856,
},
["Rache des Ozeans"] = {
453863,
453871,
455635,
},
["[DNT] Donating Aura"] = {
453866,
},
["Handelsinspektor"] = {
453873,
},
["Seelen hervorbringen"] = {
453875,
453882,
453885,
453892,
453965,
455667,
},
["Militantes Grün"] = {
453876,
453878,
453879,
},
["Glutbräureserve"] = {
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
["Informieren"] = {
453893,
},
["Mitternachtsviolett"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Haranirverwandlung"] = {
453896,
456427,
468982,
474041,
},
["Sporenlied"] = {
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
["Riesenfußtritt"] = {
453906,
},
["Dämonische Brutalität"] = {
453908,
},
["Kuller"] = {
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
["Perfektionierte Form"] = {
453917,
},
["Unaufhörliche Schreie"] = {
453918,
453936,
453943,
},
["Kosmische Infusion"] = {
453920,
1234571,
},
["Truhe des adeligen Aufputzes"] = {
453922,
455871,
},
["Kupferchen"] = {
453923,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Kriegsmeutengebundene Schlachtausrüstung des Abenteurers"] = {
453929,
},
["Kleidung des Skelettkönigs"] = {
453930,
},
["Superstar"] = {
453932,
},
["Käuflicher restaurierter Kastenschlüssel"] = {
453933,
467093,
1224304,
},
["Ermäßigter restaurierter Kastenschlüssel"] = {
453934,
467087,
},
["Schlüpft..."] = {
453937,
},
["Mit Netzen gefesselt"] = {
453941,
},
["Mini ToS [DNT]"] = {
453952,
},
["Tracht des goldenen Lordregenten"] = {
453961,
},
["Resonanzkristallklumpen"] = {
453963,
467198,
},
["Blutrote Aristokratenkleidung"] = {
453966,
},
["Schrei der Kriegsmatrone"] = {
453967,
},
["Blutige Wut"] = {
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
["H.U.N.D.I. beschwören"] = {
453977,
},
["H.U.N.D.I."] = {
453978,
453979,
453988,
},
["Massenbeschwörung von Knuddeln"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Kürzliche Verabreichung"] = {
453996,
},
["Willensbrecherschub"] = {
453997,
},
["Alhainrs Packen"] = {
453998,
},
["Anhaltende Kraft"] = {
454001,
454002,
},
["Schläfriges H.U.N.D.I."] = {
454005,
},
["Siedende Lava"] = {
454013,
454215,
454216,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["Sturmrufer"] = {
454021,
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
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Spezialauftrag freigeschaltet"] = {
454041,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Strahlende Akkorde"] = {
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
["Zünftige Erfrischung"] = {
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
["Zünftig satt"] = {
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
["Schlickladung"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Gewitter herbeirufen"] = {
454200,
454202,
},
["Wiederherstellende Wurzelbindung"] = {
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
["Tosende Lava"] = {
454283,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Verlockendes Los"] = {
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
["Rohr des irdenen Klempners"] = {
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
["Haltetruhe"] = {
454309,
},
["Stachelweben"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Großkatzenpfeife"] = {
454320,
454490,
},
["Moorfalle"] = {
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
["Glücksbringer der Flamme"] = {
454349,
454354,
454356,
},
["Strahlender Ruhm"] = {
454353,
458359,
462048,
},
["Wogende Strömungen"] = {
454372,
454376,
},
["Sengender Schlick"] = {
454374,
},
["Verbesserte unheilvolle Euphorie"] = {
454378,
},
["Donnerndes Schmettern"] = {
454383,
454384,
454386,
},
["Ingenieurskunstabklingzeiten zurücksetzen"] = {
454387,
},
["Verfluchte Hacke"] = {
454396,
454404,
454405,
461368,
},
["Exquisiter Weberstoffballen"] = {
454397,
},
["Unga"] = {
454403,
454415,
454420,
454458,
},
["Spinnenseidenlarve klicken"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Herstellen: Hand"] = {
454409,
},
["Herstellen: Kopf"] = {
454410,
},
["Herstellen: Taille"] = {
454413,
},
["Herstellen: Handgelenk"] = {
454414,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Schicksal auslosen"] = {
454419,
454421,
},
["Das abgetrennte Säckchen"] = {
454431,
455548,
},
["Unerbittlicher Marsch"] = {
454432,
},
["Ankunft des Todes"] = {
454433,
457333,
457343,
},
["Schicksalsbestimmt"] = {
454435,
},
["Stinkendes Erbrochenes"] = {
454440,
},
["Algarischer Angler werden"] = {
454441,
},
["Angelfertigkeit und Ihr"] = {
454442,
},
["Stiller Flussbarsch"] = {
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
["Luftschiff: Flügel 05 - Laternenflügel"] = {
454473,
},
["Luftschiff: Heck 02 - Mehrfachauspuff"] = {
454474,
},
["Luftschiff: Front 05 - Laterne"] = {
454475,
},
["Luftschiff: Spitze 03 - Zeppelin"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Luftschiff: Rumpffarbe 01 - Braun"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["Regen des Kreuzzugs"] = {
454481,
454486,
454487,
454500,
},
["[DNT] Wardstone Death"] = {
454482,
},
["Erhabener Segen"] = {
454483,
454494,
},
["Tigerschläge"] = {
454485,
},
["Zwielichtgewürzter Barsch"] = {
454497,
455542,
},
["Wildheit des Tigers"] = {
454502,
454508,
},
["Missgestaltete Zersplitterung"] = {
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
["Verbesserte Chiffren"] = {
454547,
},
["Verbessertes Mahlen"] = {
454548,
},
["Verbesserte Tinten"] = {
454549,
},
["Verbesserte Verträge"] = {
454550,
},
["Verbesserte Schriftstücke"] = {
454551,
},
["Verbesserte Vantusrunen"] = {
454552,
},
["Truhe des Schauspielamateurs"] = {
454553,
},
["Truhe des Schauspielnovizen"] = {
454554,
},
["Truhe des Schauspielexperten"] = {
454555,
},
["Küssen"] = {
454567,
},
["Kelch werfen"] = {
454572,
454573,
},
["Wandteppich werfen"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Bootsflug"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["Verschlingende Verfolgung"] = {
454596,
454598,
454599,
},
["Tragendes Ölfass"] = {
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
["Mechanisches Versagen"] = {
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
["Klingen-Rhapsodie"] = {
454628,
454665,
},
["Schrottmagneten umschalten"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["Mittagsstunde"] = {
454637,
},
["Verschlingender Refrain"] = {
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
["Böenradius anzeigen"] = {
454654,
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
["Erdennova"] = {
454675,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["Skardynschwarm - Bodenaufprall des Sprungangriffs"] = {
454678,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Sternenberührtes Fellknäuel"] = {
454682,
},
["Ansprache"] = {
454689,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Aus Asche auferstehen"] = {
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
["Spinngewebe"] = {
454700,
454722,
},
["Gehärtete Kruste"] = {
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
["Wilder Tobsuchtsanfall"] = {
454718,
454719,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["Schwerkraftschmettern"] = {
454725,
1229033,
1231937,
1238713,
1238726,
},
["Fleisch haltender Luchs"] = {
454727,
},
["Hummeln im Hintern"] = {
454729,
454732,
454736,
458133,
},
["Wärme spenden"] = {
454733,
},
["Klimpernder Beutel Gold"] = {
454738,
1282128,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Angenehme Größe"] = {
454740,
},
["Sabber"] = {
454741,
},
["Karte verteilen"] = {
454743,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Gewebe spinnen"] = {
454751,
},
["Uupsiebiss"] = {
454764,
},
["Summoning (DNT)"] = {
454768,
},
["Teleport zu den Archiven (MA)"] = {
454773,
},
["Seelenverschmelzung"] = {
454774,
},
["Teleport zurück nach Dornogal (MA)"] = {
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
["Blitzummantelung"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Gedankenzapfen"] = {
454798,
},
["Flackernder Flammenhalter"] = {
454799,
454954,
454961,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Ingenieurskunsttasche"] = {
454801,
},
["Alchemietasche"] = {
454802,
},
["Juwelierskunsttasche"] = {
454803,
},
["Bergbautasche"] = {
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
["Hammer der Gelegenheit"] = {
454817,
454849,
454850,
454852,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["Überwältigender Griff"] = {
454822,
454824,
},
["Boshaftes Knabbern"] = {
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
["Baron Braunspyß Startenergie"] = {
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
["Infektiöse Krallen"] = {
454840,
454841,
},
["Nullmagie"] = {
454842,
},
["Knapp verpasst"] = {
454843,
454847,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["Verkümmerte Hülle"] = {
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
["Lebhaftigkeit"] = {
454857,
454859,
455391,
463611,
},
["Ansteckende Wunde"] = {
454860,
472330,
},
["Lebhaftigkeit des Feuers"] = {
454862,
},
["Kleine antimagische Hülle"] = {
454863,
},
["Irdenenspieße"] = {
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
["Takt'isches Gespinst"] = {
454876,
},
["Takt'ikbolzen"] = {
454877,
},
["Glyphe 'Hieb'"] = {
454885,
468603,
},
["Takt'ikstreich"] = {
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
["Hand heben"] = {
454895,
454896,
454898,
},
["Teslaturm"] = {
454899,
},
["Teslapeitsche"] = {
454900,
},
["Zerrissener Zorn"] = {
454901,
454902,
454903,
454904,
454906,
},
["Teslaspule tragen"] = {
454908,
},
["Teslaspule einsetzen"] = {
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
["Voltaikwoge"] = {
454919,
},
["Gallestau"] = {
454927,
454944,
},
["Stärke des Tigers"] = {
454943,
},
["Spinnrad der Webvandalen"] = {
454947,
454956,
},
["Spießfleisch"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Beben - Ton"] = {
454955,
},
["Teufelsbeute"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Harmonischer Ton"] = {
454963,
454966,
458031,
458063,
458064,
},
["Harmonischer Oberton"] = {
454964,
454971,
},
["Eine Ein-Irdenen-Show"] = {
454967,
},
["Hauptbühne"] = {
454968,
},
["Erinnerungen des Klosters"] = {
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
["Lebhaftigkeit der Schatten"] = {
454975,
},
["Lebhaftigkeit der Natur"] = {
454976,
},
["Lebhaftigkeit des Frosts"] = {
454977,
},
["Lebhaftigkeit des Lichts"] = {
454978,
},
["Lebhaftigkeit des Arkanen"] = {
454979,
},
["Lebhaftigkeit der Kraft"] = {
454980,
},
["Lebhaftigkeit des Jahrmarkts"] = {
454982,
},
["Arkane Reichweite"] = {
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
["Spitzhacke des Algariwettkämpfers"] = {
454997,
},
["Dolch des Algariwettkämpfers"] = {
454998,
},
["Szepter des Algariwettkämpfers"] = {
454999,
},
["Schild des Algariwettkämpfers"] = {
455000,
},
["Axt des Algariwettkämpfers"] = {
455001,
},
["Spieß des Algariwettkämpfers"] = {
455002,
},
["Großschwert des Algariwettkämpfers"] = {
455003,
},
["Schwert des Algariwettkämpfers"] = {
455004,
},
["Gewehr des Algariwettkämpfers"] = {
455005,
},
["Lampe des Algariwettkämpfers"] = {
455006,
},
["Säule des Algariwettkämpfers"] = {
455007,
},
["Stab des Algariwettkämpfers"] = {
455008,
},
["Hartnäckigkeit des Wächters"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Tückischer Hechtsprung"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["Auren nach Bezeichnung abbrechen"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["Geburtstag von WoW"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["Schlingennetz"] = {
455026,
455032,
},
["Beschwörung verschwinden lassen"] = {
455030,
470536,
1282646,
1288456,
},
["Dunkelheit aus Licht"] = {
455033,
},
["Kribbler beschwören"] = {
455035,
455036,
},
["Flauschie beschwören"] = {
455037,
455038,
},
["Gustavo beschwören"] = {
455041,
455042,
},
["Angriff im Morgengrauen"] = {
455043,
},
["Flagge aufsammeln"] = {
455045,
},
["Auftrag starten"] = {
455055,
460809,
460922,
1224372,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Meckermasche"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Gefräßiger Netzblitz"] = {
455069,
},
["Macht des Waldes"] = {
455070,
},
["Schnelle Injektion"] = {
455072,
},
["Von Sporen befallen"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["Beharrlichkeit des Skarabäusfürsten"] = {
455078,
455080,
},
["Adept des schwarzen Ochsen"] = {
455079,
},
["Erhöhte Wachsamkeit"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Aufgeladener Schmetterpanzerskarabäus"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["Woge des Sturms"] = {
455088,
455089,
},
["Faden nehmen"] = {
455092,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Spannungsentladung"] = {
455096,
455097,
470532,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["Energiepartikel"] = {
455107,
},
["Sengende Salve"] = {
455108,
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
["Dunkle Flut"] = {
455120,
455125,
455127,
455128,
455175,
455275,
},
["Permafrostlanzen"] = {
455122,
460590,
},
["Leitfähige Energie"] = {
455123,
},
["Erwachende Stürme"] = {
455129,
455130,
462131,
1238133,
},
["Segen des Phönix"] = {
455134,
455137,
},
["Bedrohlicher Magus"] = {
455135,
},
["Elixier der Entschlossenheit"] = {
455139,
455179,
455180,
},
["[DNT]Truffle Scented"] = {
455142,
},
["Akrobatische Attacken"] = {
455143,
455144,
},
["[DNT] Collect Page"] = {
455145,
455151,
},
["Adoptiert Marmorherzramolith"] = {
455146,
},
["Die Konsole neu starten"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Boshafter Schredderbiss"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Brut rufen"] = {
455158,
455164,
},
["Nachtdunst"] = {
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
["Lebhafte Rache"] = {
455163,
},
["[DNT] EPE RTC"] = {
455165,
},
["Unterweltführer"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["Vulkanischer Einschlag"] = {
455174,
455178,
455181,
},
["Gedankenschlürfer"] = {
455184,
},
["Lebhafte Welle"] = {
455185,
},
["Lebhafte Zerstörung"] = {
455187,
},
["Sperrfeuer der Vernichtung"] = {
455188,
455196,
455198,
456148,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["Todesknospe"] = {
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
["Gedankenschlürfen"] = {
455197,
455283,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Erstarrtes Leerenfleisch"] = {
455201,
},
["Minenschmettern"] = {
455202,
455203,
},
["Anzeige Folgen"] = {
455205,
},
["Abwerfender Ansturm"] = {
455207,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["Poison Trap (DNT)"] = {
455210,
},
["Happenfütterung"] = {
455215,
},
["Verseuchte Wasser"] = {
455219,
455220,
},
["Absaugende Draufschläge"] = {
455223,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["Kristalle"] = {
455225,
455226,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Mod Speed 500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Überraschend leichtes Holz tragen"] = {
455247,
},
["Holzschwung"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Zusammenballen"] = {
455256,
},
["Sturmheim"] = {
455257,
},
["Val'sharah"] = {
455258,
},
["Tiragardesund"] = {
455259,
472122,
},
["Sporenfeld"] = {
455260,
455278,
455298,
455302,
},
["Drustvar"] = {
455261,
1262217,
},
["Sturmsangtal"] = {
455262,
},
["Revendreth"] = {
455264,
},
["Ardenwald"] = {
455265,
},
["Zereth Mortis"] = {
455266,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["Ebenen von Ohn'ahra"] = {
455271,
},
["Gabe der reinen Flamme"] = {
455272,
455429,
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
["Süße Eklipse"] = {
455290,
455297,
455541,
},
["Uraltes Konstrukt"] = {
455291,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["Insgesamt verursachte Heilung"] = {
455294,
},
["Einlagern..."] = {
455295,
455303,
},
["Insgesamt verursachter Schaden"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["Persönlich verursachte Heilung an Ikarus"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Persönlich verursachter Schaden an Ikarus"] = {
455312,
},
["Belebendes Gift"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["Bis Abbruch Über-DoT"] = {
455320,
},
["Holztreffer"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Finsterstammeintopf"] = {
455325,
455331,
455335,
},
["Aufgedeckte Chaosmine"] = {
455327,
455328,
},
["Entschlossenheit des Tiefenforschers"] = {
455329,
1249691,
},
["Fluch von Silberwasser"] = {
455330,
},
["Ein Fass nach dem anderen!"] = {
455333,
},
["Taschendiebstahl: Blubberndes Wachs"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Nehmt mich hoch!"] = {
455342,
455343,
},
["Insgesamt verursachte Heilung an Ikarus"] = {
455347,
},
["Insgesamt verursachter Schaden an Ikarus"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Kxs Frost"] = {
455351,
},
["Gezackte Knochenstacheln"] = {
455352,
},
["Flüchtige Scharfmaulstahlhaut beschwören"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["Nxs Schatten"] = {
455361,
455362,
455364,
},
["Proklamation der Königin"] = {
455363,
},
["Dunkle Detonation"] = {
455374,
461480,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["Zahnradschlag"] = {
455380,
},
["Toxische Berührung"] = {
455384,
},
["Pheromonwolken"] = {
455385,
},
["Gefolgschaft der Verdammnis"] = {
455386,
},
["Abyssischer Nachhall"] = {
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
["Faulende Infektionen"] = {
455396,
},
["Schwärende Sense"] = {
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
["Flagge der Irdenen"] = {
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
["Atrophische Herabsetzung"] = {
455415,
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["Schwindende Kerze des Höhlenforschers"] = {
455419,
},
["Kerze des Höhlenforschers"] = {
455420,
455427,
455440,
455444,
},
["Besänftigung..."] = {
455421,
},
["Befreite Kaulquappen"] = {
455422,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Ausgezeichnet ausgeweidete Muskeln"] = {
455424,
},
["Kaulquappen beschwören"] = {
455425,
},
["Trügerischer Kobyssköder"] = {
455426,
},
["Barrierendiffusion"] = {
455428,
},
["Harpuneneinschlag"] = {
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["Leuchtende Arathorinsignie"] = {
455432,
455433,
455434,
},
["Kerzenvertrauter"] = {
455435,
455445,
455448,
455453,
},
["Instabiler Kraftanzugkern"] = {
455436,
455441,
455454,
455455,
455456,
},
["Zielerfassung eingeschränkt"] = {
455439,
},
["Anzünden!"] = {
455443,
455480,
},
["Lichtbrand entziehen"] = {
455446,
},
["Nicht so behagliche Flamme"] = {
455447,
455479,
},
["Mal von Shatug"] = {
455449,
},
["Mal von F'harg"] = {
455450,
},
["Schnelldochts schneller Dochtsprint"] = {
455451,
},
["Emblem der Schattenweberin der Kaheti"] = {
455452,
455467,
},
["Tödliche Bewahrung"] = {
455461,
455466,
455470,
455474,
},
["Dunkles Ritual der Schattenweberin der Kaheti"] = {
455464,
},
["Entzogenes Licht"] = {
455468,
},
["Stinkende Alphakerze"] = {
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
["Widerliches Wachs"] = {
455481,
},
["Abnehmbarer Zahn"] = {
455484,
},
["Tödliche Schläge"] = {
455485,
},
["Düsterer Schlitzer"] = {
455489,
455491,
},
["Blutiges Toben"] = {
455490,
},
["Arathi-Buchsammlung"] = {
455494,
},
["Tiefsitzender Durst"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Strategieexperte"] = {
455499,
},
["Goldleuchten-Weihrauchschwenker"] = {
455500,
},
["Brutale Konsequenz"] = {
455501,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Lebloses Relikt der Nekrotischen Fäulnis"] = {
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
["Gewobene Morgendämmerung"] = {
455521,
455522,
457627,
},
["Gewobene Abenddämmerung"] = {
455523,
457628,
457630,
457655,
},
["Morgengespinstweben"] = {
455526,
455527,
},
["Dämmergespinstweben"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["Blühende Gaumenfreude"] = {
455544,
},
["Giftige Stacheln"] = {
455546,
1217535,
1217549,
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
["Windsäule"] = {
455558,
},
["Hochgradig explosiv"] = {
455559,
455560,
455562,
455565,
455567,
455568,
469386,
470033,
},
["Erdwut"] = {
455564,
},
["Teuflische Opfergabe"] = {
455569,
},
["Gambit des Hundemeisters"] = {
455572,
455611,
455615,
455621,
},
["Sicherer Tod"] = {
455573,
},
["Blutinvokation"] = {
455576,
},
["Anstachelnde Schatten"] = {
455577,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["Ewige Verdammnis"] = {
455585,
},
["Alhainrs Schädel"] = {
455591,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["Zeitverlorenes Relikt"] = {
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
["Reliktblut von Zekvir"] = {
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
["Relikt der Empfindungsfähigkeit"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Niffenunterstützung"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Kurbelwellenangriff"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Giesel Gigaschock"] = {
455618,
},
["Trianguliert"] = {
455620,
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
["Raue Winde"] = {
455631,
},
["Glühglühkappe"] = {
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
["Schleier der Ertrunkenen"] = {
455639,
455642,
},
["Schattige Essenz"] = {
455640,
455643,
455653,
455654,
455966,
},
["[DNT] Widget Controller"] = {
455645,
},
["Ungerührt und befeuchtet"] = {
455646,
},
["Mächtiger Legionshieb"] = {
455647,
},
["Gestohlenes Boot besorgen"] = {
455648,
455652,
},
["Dunkle Umarmung"] = {
455656,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Fährt gestohlenes Boot"] = {
455659,
},
["Packende Schatten"] = {
455662,
458840,
459541,
1225385,
},
["Geschichtsfinder"] = {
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
["Echo der Azj'Aqir"] = {
455674,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["Angriff von unten"] = {
455676,
455682,
455686,
},
["Umbralgitter"] = {
455679,
},
["Kuriosität"] = {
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
["Umhüllende Dunkelheit"] = {
455793,
},
["Geflüster des Seidenhofs"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["Macht von Cenarius"] = {
455797,
455801,
},
["Fluch der Tentakel"] = {
455800,
455802,
455806,
},
["Riss herbeirufen"] = {
455809,
},
["Kohlkopf zerschmettern"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["Kohl ernten"] = {
455815,
},
["Mantel des Lichts"] = {
455818,
},
["Verbot des Ernters"] = {
455819,
},
["Ungewöhnlicher Schatz"] = {
455820,
455840,
},
["Verbotene Injektion"] = {
455821,
},
["Seltener Schatz"] = {
455826,
},
["Epischer Schatz"] = {
455827,
},
["Weberschnur der Algari"] = {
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
["Trüffelsuche mit Hirschpanzer"] = {
455845,
},
["Geschunden und verschrammt"] = {
455847,
},
["Mal der Paranoia"] = {
455849,
},
["Mal der Wut"] = {
455850,
},
["Instabile Formation"] = {
455854,
455856,
},
["Zersetzendes Stampfen"] = {
455860,
},
["[DNT] Caustic Drone"] = {
455867,
},
["Bioaktive Stacheln"] = {
455870,
457599,
},
["Winzlingsform"] = {
455874,
},
["Rekonstitutionsnova"] = {
455878,
},
["Resonierender Strom"] = {
455879,
455883,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["Findet den Schatz"] = {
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
["Aufgeladener Sturmrufer"] = {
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
["Azeritstoß"] = {
455893,
},
["Malüberprüfer"] = {
455897,
455898,
},
["Bauchstich"] = {
455901,
1217675,
1283406,
},
["Sickernder Glibber"] = {
455904,
},
["Brühender Atem"] = {
455909,
455913,
},
["Geladener Sturmschlag"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["Geronnener Glibber"] = {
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
["Präzises Aufspießen"] = {
455923,
455925,
455926,
455930,
},
["Rückkehr in den Hort"] = {
455927,
455929,
459289,
},
["Panzer des Kommandanten"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["Verderbtes Rülpsen"] = {
455943,
},
["Absolute Klarheit"] = {
455945,
456499,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Gestohlene Lichtbombe"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["Zerbrochener Stein"] = {
455971,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["Konsole reparieren"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["Findet einen Schatz"] = {
455982,
463933,
},
["Splitterschauer"] = {
455984,
455985,
455986,
456091,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["Frostbann"] = {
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
["In der Zeit fixiert"] = {
455995,
},
["Zerschmetterter Frost"] = {
455996,
},
["Anub'arashs Startenergie"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["[DNT] Smoke and Sparks on Console"] = {
456007,
456029,
456030,
456031,
456032,
456033,
},
["Möglichkeitenprojektor reparieren"] = {
456017,
},
["Erobert die Lüfte - Anfänge"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Festflitzer"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["Angeltrophäe"] = {
456034,
},
["Zischflitz-Sicherheitsgleiter"] = {
456035,
},
["Zischflitz-Booster-Pack"] = {
456036,
456041,
},
["Zekvirs Einfluss"] = {
456037,
464346,
},
["Zischflitz-Sturzflug"] = {
456039,
456040,
},
["Erobert die Lüfte - gemütlicher Aufstieg"] = {
456042,
},
["Erobert die Lüfte - über die Unendlichkeit hinaus"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Weltquests von Rak-Ush Hirschpanzer freigeschaltet"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Verkrustete Dunkelmondkarte"] = {
456068,
},
["Klebrige Fäden"] = {
456072,
460789,
460798,
460799,
460808,
},
["Abyssales Ermatten"] = {
456101,
},
["Polymorphische Übersetzung: Nerubisch"] = {
456122,
},
["Stacheliger Panzer"] = {
456124,
},
["Algari-Sucherfaden"] = {
456126,
},
["Algari-Anglerfaden"] = {
456127,
},
["Gewürze werfen"] = {
456129,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Ozeanatem"] = {
456135,
456136,
},
["Vulkanisches Aufwogen"] = {
456142,
},
["Was ist eine Weberschnur der Algari?"] = {
456150,
},
["Angeltagebuch - Erlernen - Was ist eine Weberschnur der Algari?"] = {
456151,
},
["Sucherfaden"] = {
456152,
},
["Angeltagebuch - Erlernen - Sucherfaden"] = {
456153,
},
["Anglerfaden"] = {
456154,
},
["Angeltagebuch - Erlernen - Anglerfaden"] = {
456155,
},
["Gekonnter Köder"] = {
456156,
1303623,
},
["Blutiger Köder"] = {
456157,
458864,
},
["[DNT] Summon History Holder"] = {
456160,
},
["Halb teleportiert"] = {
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
["Unterirdische Eruption"] = {
456171,
456172,
},
["Anomalie untersuchen"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["Unbeständige Transposition"] = {
456176,
},
["[DNT] history de-summon ping"] = {
456178,
},
["Angelfest von Mereldar"] = {
456180,
},
["Angeltagebuch - Erlernen - Angelfest von Mereldar"] = {
456181,
},
["Zorn des Kreuzzugs"] = {
456183,
},
["Plündern + Quest abschließen"] = {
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
["Insel von Dorn"] = {
456200,
456588,
459835,
},
["Die Schallenden Tiefen"] = {
456201,
456589,
459814,
},
["Heilsturz"] = {
456202,
456590,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Skybox: Sha des Zorns"] = {
456206,
456207,
},
["Gorribals Mal"] = {
456214,
},
["Geisterfischfluch"] = {
456216,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["Rekombobulierung aktivieren"] = {
456225,
},
["Allgemein defensiv, passiv - Leder"] = {
456226,
},
["Allgemein defensiv, passiv - Kette"] = {
456227,
},
["Auren aufheben"] = {
456232,
},
["Leerenfleisch speien"] = {
456233,
},
["Kletterkonter"] = {
456234,
},
["Stechendes Delirium"] = {
456235,
456245,
},
["Kryogenische Kammer"] = {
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
["Der lange Winter"] = {
456240,
},
["Diskombobuliert"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Teleportmissgeschick"] = {
456251,
456260,
},
["Kettenverderbnis"] = {
456253,
},
["Glühwürmchenleuchtfeuer"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Zertrennendes Dreschen"] = {
456265,
},
["Klettererfolg"] = {
456266,
},
["Beeilung, Beeilung!"] = {
456267,
},
["Kletterprüfer"] = {
456268,
},
["Tangfaust"] = {
456269,
},
["Schnappinduktion"] = {
456270,
},
["Heroisches Schlitzen"] = {
456284,
},
["Duell abgeschlossen"] = {
456285,
},
["Odyssee abgeschlossen"] = {
456287,
},
["Komödie abgeschlossen"] = {
456288,
},
["Melodrama abgeschlossen"] = {
456289,
},
["Tragödie abgeschlossen"] = {
456290,
},
["Salve des Aufsehers"] = {
456292,
456298,
},
["Eingewebte Erzablagerung überladen"] = {
456294,
},
["Spindelspinnen beschwören"] = {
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
["Spindelspinne"] = {
456307,
},
["Infernale Fragmentierung"] = {
456310,
},
["\"Geschichtsdetektor\""] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["Grimmweberbombardement"] = {
456317,
456324,
456329,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Verdunkelnder Schlag"] = {
456319,
},
["Dunkelfeuernova"] = {
456321,
},
["Giftspieß"] = {
456326,
},
["Wachsklumpen"] = {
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
["Zombiehorde beschwören"] = {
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
["Diener ermächtigen"] = {
456362,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["Erschafft Wachsklumpen"] = {
456367,
},
["Normalisieren"] = {
456390,
456392,
},
["[DNT] Cave Aura"] = {
456391,
},
["Aufmerksamer Angler"] = {
456407,
},
["Geisterfisch werfen"] = {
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
["Zerschmetterndes Fegen"] = {
456420,
458277,
458295,
464442,
},
["Archaisches Dilemma"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["Üble Phiole voll Kahetigalle"] = {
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
["Üble Phiolengalle"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Arkane Kuppel"] = {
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
["Warnung zum Verlassen des Gebiets"] = {
456460,
},
["[DNT]Abductor Web Beam"] = {
456462,
},
["Zitroniger Schwung"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["Lorenerschöpfung"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Stahlstoß - Erschaffungsaura"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Frostfeuer-Essenz"] = {
456476,
456534,
},
["Visionsgestalt"] = {
456478,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["Götze der brutalen Kraft"] = {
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
["Säureübersätes Ei"] = {
456501,
},
["Verformtes Ei"] = {
456502,
},
["Zwitscherndes Ei"] = {
456503,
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
["KC: Bösen Zwilling beschwören"] = {
456512,
},
["Zerbrechliches Gefängnis"] = {
456518,
},
["Docht entzünden"] = {
456523,
},
["Kampfkuriositäten"] = {
456542,
},
["Unterstützungskuriositäten"] = {
456543,
},
["Pileusfreude"] = {
456572,
},
["Tolle Taschentarte"] = {
456573,
},
["Aufmerksamer Köder"] = {
456586,
1303624,
},
["Königsköder"] = {
456587,
},
["Hüllenfischschatz"] = {
456592,
},
["Segen der Goldkiemen"] = {
456596,
},
["Trüben Edelstein sammeln"] = {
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
["Wärmebehandlung"] = {
456605,
},
["Verbundener Stromkreis"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Edelstein wärmebehandeln"] = {
456610,
},
["Warteschlange für Königin Ansurek"] = {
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
["Matrix platzieren"] = {
456624,
456631,
456633,
},
["Auf Prügler reiten"] = {
456625,
460112,
},
["Viele Kugeln"] = {
456627,
456630,
456634,
456689,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["Zutritt verboten!"] = {
456632,
456650,
},
["Königliches Netz"] = {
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
["Miniatur"] = {
456651,
459049,
459053,
459058,
472184,
},
["Geladene Sturmwoge"] = {
456652,
},
["[DNT] Root Mount"] = {
456661,
},
["Blasen kanalisieren"] = {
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
["[DNT] Flag Intro Quests"] = {
456687,
},
["Blutbefleckter Segen"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["Obsidianstampfen"] = {
456696,
456697,
456701,
},
["Unheiliger Befehlshaber"] = {
456698,
},
["Steigender Zorn"] = {
456700,
},
["[DNT] Codex Appearance"] = {
456705,
},
["Zornesschmettern"] = {
456714,
},
["Phasenwandeln"] = {
456717,
},
["Schattenwunde"] = {
456719,
1256547,
},
["Kältefalle"] = {
456722,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["Macht der Freundschaft!"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["Gestolpert!"] = {
456727,
},
["Hunde des Krieges!"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["Hydroschalenregeneration"] = {
456735,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["Astrale Sicht"] = {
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
["Rückkehr zum Licht"] = {
456750,
},
["Verderbender Tentakel"] = {
456752,
},
["Superflammenstoß!"] = {
456753,
},
["Kampfgebrüll!"] = {
456755,
},
["Eingeweide greifen"] = {
456757,
},
["Gesteigerter Zorn"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["Totemzorn!"] = {
456763,
},
["Zwielichtwind"] = {
456765,
456769,
456773,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Faerins Schild tragen"] = {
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
["Schachzug des Lichts lokale Storyversion"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["Spritz!"] = {
456788,
456789,
456792,
456793,
472688,
1215906,
1215908,
},
["Anhänger der geschmiedeten Legende"] = {
456798,
},
["Susis Röster"] = {
456800,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Verhängnisvolles Schmettern"] = {
456803,
},
["Schimmerlingsammler"] = {
456805,
},
["Raketensprungrucksack"] = {
456807,
456809,
},
["Macht der Totems!"] = {
456808,
456821,
},
["I.N.G.A.s Startenergie"] = {
456814,
},
["Bodenbrecherfausthagel"] = {
456817,
456818,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["Orweynas Schwingen"] = {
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
["Blasenheilung!"] = {
456833,
},
["Die Stadt umgestalten"] = {
456834,
},
["Schleier aus dem Jenseits"] = {
456843,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["Makroraketenmassaker"] = {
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
["Ohrenwachsblitz"] = {
456862,
},
["Frostbomben"] = {
456863,
456870,
456871,
},
["Grimmwebefesseln"] = {
456866,
},
["Erdungsnetz"] = {
456867,
},
["Azeroths Schmerz"] = {
456872,
456887,
456890,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2 Hammer der Gelegenheit"] = {
456878,
},
["Vermrgln!"] = {
456883,
1257926,
},
["Königlicher Seidenflügel"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["Dimensionstransfer"] = {
456894,
},
["Verkümmernde Salve"] = {
456895,
},
["Hammer schmieden"] = {
456900,
456901,
},
["Schwerter schmieden"] = {
456902,
456904,
},
["Kopfschwung"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["Koboldtunnel zerstört"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["Vollgespritzt"] = {
456912,
1282272,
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
["Brennende Verkümmerung"] = {
456939,
},
["Abscheuliche Grausamkeit"] = {
456943,
1245633,
1245664,
},
["Dämonenfeuermeisterschaft"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["Geschenk des Sonnenkönigs"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["Zünftig satt werden"] = {
456961,
1219179,
},
["Teleport to Pocket Dimension (DNT)"] = {
456964,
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
["Auswahl des Inselereignisses"] = {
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
["Mal des Todespirschers"] = {
457052,
457129,
457157,
1273061,
},
["Zur Strecke bringen"] = {
457054,
457193,
},
["Einzelner Fokus"] = {
457055,
457236,
1269406,
},
["Dunkelste Nacht"] = {
457058,
457280,
469637,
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
["Instabile Risse"] = {
457064,
},
["Habt Ihr gewonnen?"] = {
457065,
},
["Impuls der Verzweiflung"] = {
457067,
457115,
},
["Blutverfolgung"] = {
457068,
},
["Towel in Hand [DNT]"] = {
457069,
},
["Harmonisierung"] = {
457072,
457101,
1245447,
1245926,
},
["Waffe auf Schulter"] = {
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
["Aufkommende Magma"] = {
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
["Willkürliche Flammen"] = {
457114,
},
["Bewegliches Ziel"] = {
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
["Schwarzmeerkanone"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["Zorn des Aspekts"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Schwarzmeerwelle"] = {
457148,
},
["Geschmiedete Siegesflagge"] = {
457156,
},
["Dunkle Stöße"] = {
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
["Eisige Lebenskraft"] = {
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
["Rhythmus des Kampfes"] = {
457257,
457271,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["Zorn von Azeroth"] = {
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
["Ich gebe Euch einen Schub!"] = {
457276,
464168,
467063,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Gezackter Haizahn"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["Zorneswirbel"] = {
457328,
457337,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["Söhne der Flamme"] = {
457341,
457348,
},
["Lauschen"] = {
457345,
460991,
473360,
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["Zur Ernte markiert"] = {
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
["Ensemble: Kupfertuch des irdenen Abenteurers"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Honig hochwürgen"] = {
457398,
457462,
},
["Skepsis"] = {
457399,
},
["Herzhafte pikante Knabberer"] = {
457401,
},
["Herzhaftes Filet mit Ingwerglasur"] = {
457402,
},
["Herzhafter Salzseewolf"] = {
457403,
},
["Herzhafte Tiefenflossenbulette"] = {
457404,
},
["Herzhafte süßscharfe Suppe"] = {
457405,
},
["Herzhafter Bratfisch und Pommes"] = {
457406,
},
["Herzhafte Meeresfrüchte mit Salzkruste"] = {
457407,
},
["Herzhafte marinierte Lenden"] = {
457408,
},
["Herzhafter brutzelnder Honigbraten"] = {
457409,
},
["Herzhafte gefüllte Höhlenpaprika"] = {
457410,
},
["Herzhafter Anglerschmaus"] = {
457411,
},
["Herzhafte Rippchenspieße"] = {
457412,
},
["Herzhaftes Fleisch und Kartoffeln"] = {
457413,
},
["Herzhafte süßsaure Fleischbällchen"] = {
457414,
},
["Herzhaftes zartes Zwielichtdörrfleisch"] = {
457415,
},
["Herzhaftes Imbissmahl"] = {
457416,
},
["Herzhaftes Mykoprachtrisotto"] = {
457417,
},
["Zünftige T1-Mahlzeit"] = {
457418,
},
["Zünftige T2-Mahlzeit"] = {
457419,
},
["Zekvirs Verderbnis"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Sandsturm herbeizaubern"] = {
457423,
},
["Unstetes Geflüster"] = {
457426,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Staubteufel herbeizaubern"] = {
457434,
},
["Ensemble: Strahlender Aufputz des Plünderfürsten"] = {
457435,
},
["Netherbeschwörungen"] = {
457438,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Gezeitenstürme"] = {
457442,
},
["Verschlingt"] = {
457445,
},
["Waffen der Eroberung: Kontrolle"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["Zekvirs Griff"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["Umbralfontäne"] = {
457470,
457498,
457501,
},
["Rückkehr von Königin Ansurek"] = {
457471,
1214080,
},
["Unbezwungen"] = {
457473,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["Wache des Gezeitenrufers"] = {
457481,
457493,
457496,
},
["Zünftige T4.2-Mahlzeit"] = {
457482,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["Rudelführer der Grizzlyhügel"] = {
457485,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["Herzhafter Alles-im-Eintopf"] = {
457487,
},
["Schwingen der zerschmetterten Trauer"] = {
457489,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Faden entwirren"] = {
457497,
457500,
457634,
457635,
},
["Pfahlramme"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Krug mit eingelegten Gurken"] = {
457509,
},
["Leerenbrechender Schuss"] = {
457510,
457511,
1220779,
1220780,
},
["Blutiges Strategem"] = {
457512,
},
["Zekvirs Befall"] = {
457516,
457519,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Hold Teacup [DNT]"] = {
457527,
},
["Herzhafte feurige Fischstäbchen"] = {
457528,
},
["Allerias Unterstützung"] = {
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
["Wasserkugel herbeizaubern"] = {
457557,
},
["Verbindung des dunklen Netzes"] = {
457564,
},
["Wasserkugeln spucken"] = {
457565,
},
["Gefrorene Gefangenschaft"] = {
457567,
},
["Teleport Back (DNT)"] = {
457568,
},
["Archaische Offenbarung"] = {
457577,
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["Lexikon der Mysterien"] = {
457587,
457596,
},
["Verteidigungsprotokoll aktivieren"] = {
457588,
},
["Eingehüllt in Licht"] = {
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
["Gallegetränkte Eingeweide"] = {
457597,
457598,
457900,
},
["Vantusrune: Ulgrax der Verschlinger"] = {
457610,
457611,
},
["Queen Summon - Sound Only"] = {
457631,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Wolkenkrähenaufwind"] = {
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
["Goldener Krokilisk des Plünderfürsten"] = {
457650,
},
["Kamera für Schachzug des Lichts"] = {
457653,
},
["Strahlender Krokilisk von Bierfässchen"] = {
457654,
},
["Mitternachtskrokilisk des Plünderfürsten"] = {
457656,
},
["Sengender Funken"] = {
457657,
457658,
1254645,
1254649,
},
["Verwitterter Krokilisk des Plünderfürsten"] = {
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
["Insignie des Zeloten der Sureki"] = {
457683,
},
["Eid des Zeloten der Sureki"] = {
457684,
457686,
},
["Bilgewasserbravour"] = {
457685,
457687,
},
["Claudius"] = {
457689,
},
["Neugeborene Wolkenkrähe FX"] = {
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
["Mahlstromwoge"] = {
457727,
},
["Zündende Funken"] = {
457728,
457729,
},
["Erfolgreiche Reise"] = {
457731,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Selbstgebraute Phiole des Blinzelns"] = {
457733,
},
["Hitzeschimmer"] = {
457735,
458964,
},
["Shadow Teleport Visual Only [DNT]"] = {
457736,
},
["Windender Schwarmsack"] = {
457737,
457740,
},
["Teufelsschaden"] = {
457741,
},
["[DNT] Excavating"] = {
457743,
},
["Elementarfusionsbombe"] = {
457757,
},
["Verlasst diesen Ort"] = {
457758,
},
["EXPLOSION"] = {
457768,
458421,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["Laut vorlesen"] = {
457786,
},
["Gestohlenes Boot"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["Rasenden Schwarmbot beschwören"] = {
457793,
},
["Taktischen Schwarmbot beschwören"] = {
457794,
},
["Unterstützungsschwarmbot beschwören"] = {
457795,
},
["Neu versorgt"] = {
457797,
},
["Aufstellbare Kampfvorräte"] = {
457800,
458829,
},
["Ritualbrand"] = {
457804,
457813,
1297624,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["Windbändigerturm"] = {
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
["Siegel des vergifteten Pakts"] = {
457815,
457918,
},
["Cosmetic - Reading"] = {
457822,
},
["Goblinhandsignalfeuer tragen"] = {
457837,
},
["Goblinhand aufstellen"] = {
457838,
},
["Goblinhand"] = {
457839,
457840,
457841,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["Arbeiter anstacheln"] = {
457853,
},
["Lauerndes Durchbohren"] = {
457858,
457867,
457868,
457869,
},
["Säurepanzerung"] = {
457877,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["Denkmal der Kaheti"] = {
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
["Wind im Rücken"] = {
457913,
},
["Aufstellbarer Windbändigerturm"] = {
457916,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Frische Erholung"] = {
457924,
},
["Giftiges Potenzial"] = {
457925,
},
["Aufstellbare Erholungsstation"] = {
457926,
},
["Toxinschock"] = {
457928,
},
["Fass der Erholung"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["Erstickendes Echo"] = {
457938,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Gliederschreddertornado"] = {
457947,
457948,
},
["Zekvirs wachsamer Blick"] = {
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
["Hot Rod beschwören"] = {
457968,
},
["[DNT] Summon Grimla"] = {
457970,
},
["Zekvirs Wut"] = {
457971,
457973,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["Schwere Kanone beschwören"] = {
457980,
458851,
},
["Geringe Ewigfadenspule"] = {
457983,
},
["Kleine Ewigfadenspule"] = {
457984,
},
["Große Ewigfadenspule"] = {
457986,
},
["Massenhalluzination"] = {
457987,
},
["Sickerndes Bruchstück"] = {
457988,
458013,
},
["Gefräßiges Emporstoßen"] = {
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
["Gedankenklaue"] = {
458003,
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["Brecherstrahl"] = {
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
["Unheilvolle Berührung"] = {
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
["Verbesserte Heimsuchung"] = {
458034,
},
["Unheilvolles Omen"] = {
458041,
458043,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Noggenfoggers halbluxuriöses Elixier"] = {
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
["Wasserschredder"] = {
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
["Meereszornunwetter"] = {
458069,
460072,
470516,
},
["Krustenausbruch"] = {
458077,
458084,
458085,
458108,
},
["Aufladung des Sturmreiters"] = {
458079,
458082,
458083,
458088,
458089,
458130,
458254,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["Bösartiges Zerfleischen"] = {
458096,
1281543,
},
["Klingenkunst des Pirschers"] = {
458097,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["Verbleibende Leben"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Gletscherschlitzer"] = {
458106,
},
["Moment mal..."] = {
458107,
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
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Packendes Zerfleischen"] = {
458115,
1281547,
},
["Objekt wegtreten"] = {
458118,
458121,
},
["Beinarbeit des Jägers"] = {
458122,
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["Pheromone für Seideneinstecktuch"] = {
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
["Pheroflucht"] = {
458140,
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["Einfluss des Wesirs"] = {
458146,
},
["Verbrennende Salve"] = {
458147,
},
["Kaskadierender Geysir"] = {
458149,
458157,
458165,
458181,
458185,
},
["Verwandlungsmaske"] = {
458155,
458162,
},
["Weberfassade"] = {
458164,
},
["Geschätzter Bürger"] = {
458170,
},
["Spinnwebentinktur des Giftigen Dahns"] = {
458171,
},
["Call CFP [DNT]"] = {
458172,
},
["Einsicht des Generals"] = {
458174,
},
["Expertise des Generals"] = {
458175,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["Pheromone der Königin"] = {
458178,
459199,
},
["Gerüchtekarte: Spionage"] = {
458179,
},
["Netztierleine"] = {
458182,
},
["Schatzkarte: Weberattenschatz"] = {
458186,
},
["Gerüchtekarte: Kopfgeld"] = {
458187,
},
["Schatzkarte: Vergessenes Denkmal"] = {
458188,
},
["Gerüchtekarte: Störung"] = {
458189,
},
["Schatzkarte: Kahetiausgrabung"] = {
458190,
},
["Panzerschutz"] = {
458192,
458215,
458216,
465758,
1250021,
},
["Talas Leerenpanzer"] = {
458198,
458199,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["Überladene Laser"] = {
458209,
458217,
458220,
458695,
},
["Bed [DNT]"] = {
458210,
},
["Stellt Euch mir"] = {
458214,
},
["Flaggen aufspüren"] = {
458218,
458222,
458223,
458224,
458225,
1216727,
1216728,
1216730,
1216732,
1235183,
1248085,
1270975,
1270979,
1271110,
1271113,
1271115,
1271118,
1271120,
1271122,
1271123,
1271133,
1271140,
1271143,
1271148,
1271157,
1271165,
1271166,
1271167,
1271170,
1271174,
1271175,
1271176,
1271178,
1271179,
1271181,
1271182,
1271183,
1271185,
1271186,
1271187,
1271188,
1297189,
1297212,
1297218,
1297219,
1297221,
1297222,
1298345,
1300059,
1313826,
1313831,
1313868,
1313873,
1313876,
1313878,
1313879,
1313880,
1313881,
1313882,
1313883,
1313884,
1313885,
1313886,
1313887,
1313888,
1313889,
1313890,
1313891,
1313893,
1313894,
1313895,
1313898,
1313899,
1313900,
1313901,
1313902,
1313903,
1313904,
1313905,
1313911,
1313913,
1313914,
1313915,
1313916,
1313917,
1313919,
1313920,
1313921,
1313922,
1313954,
1313955,
1313956,
1320592,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Nest des Königlichen Seidenflügels"] = {
458229,
458230,
},
["Zekvirs Elan"] = {
458238,
458243,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["Schaumstrahl"] = {
458256,
458260,
},
["Der Realität entrissen"] = {
458265,
458362,
460675,
},
["Wogender Blitz"] = {
458266,
458267,
},
["Kosmisches Simulakrum"] = {
458272,
458340,
460452,
460453,
},
["Nicht kalibrierte Funken"] = {
458288,
},
["Todesschwellen"] = {
458289,
},
["Dunkelrissexplosion"] = {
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
["Düsternisleitung"] = {
458301,
458303,
458356,
468584,
},
["Kapitänin Garrick"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["Muschelgraben"] = {
458308,
},
["Kriegsherrin Breka Grimmaxt"] = {
458309,
},
["Crenna Erdentochter"] = {
458313,
},
["Henry Garrick"] = {
458314,
},
["Zufall"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["Titanischer Einschlag"] = {
458319,
458320,
458327,
458329,
},
["Anhänger"] = {
458324,
},
["Ausweichender Tanz"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["Diamantener Mechanzug"] = {
458335,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Meredy Weidmannsheil"] = {
458342,
},
["Shuja Grimmaxt"] = {
458346,
},
["Austin Haxwart"] = {
458348,
},
["Kybel"] = {
458349,
},
["Attack NPC [DNT]"] = {
458360,
},
["Hot Rod beschwören, zurücksetzen 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Dornengespickt"] = {
458372,
458376,
459154,
},
["Berittene Verteidigung"] = {
458374,
},
["Echo des Funken der Magi"] = {
458375,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Selbst Ihr habt Grenzen"] = {
458386,
},
["Entsetzliche Dämpfe"] = {
458406,
458408,
},
["Aufspießendes Horn"] = {
458409,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["Schneiden!"] = {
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
["Lotusinfusion"] = {
458431,
},
["Düsterhorn"] = {
458434,
},
["Inspirierte Intelligenz"] = {
458437,
},
["Nerub'ar-Flugüberwachung"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Abscheuliche Tinktur"] = {
458475,
},
["Thrombotische Tinktur"] = {
458476,
},
["Dornenbedeckt"] = {
458483,
},
["Farbe der Manaleiste überschreiben - Rot"] = {
458490,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Toxinklingen"] = {
458504,
458505,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Neu einbinden"] = {
458507,
},
["Kosmischer Riss"] = {
458509,
462541,
462552,
462554,
462558,
462562,
462578,
462579,
1231097,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["Leuchtender nerubischer Katalysatorstein"] = {
458517,
},
["Krabblertaxi fahren"] = {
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
["Anub'arash-Plüschfigur"] = {
458562,
458622,
},
["Knochensammler"] = {
458572,
},
["Takazjs Lieblingssüßigkeit"] = {
458596,
458779,
},
["Fesselndes Lied"] = {
458602,
458606,
458763,
458766,
},
["Dem Lied widerstehen"] = {
458607,
},
["Plüschfigurextraknopf"] = {
458609,
},
["Tapferkeitssteinebeutel des Tiefenforschers"] = {
458611,
},
["Reagenzienbeutel des Tiefenforschers"] = {
458612,
},
["Täschchen mit Resonanzkristallen des Tiefenforschers"] = {
458613,
},
["Goldbeutel des Tiefenforschers"] = {
458614,
},
["Plüschfigur werfen"] = {
458615,
},
["Geschmolzene Fangzähne"] = {
458616,
458625,
},
["[DNT]Slime Burst"] = {
458618,
},
["Zuhause ist's am schönsten"] = {
458619,
},
["Lasst sie kochen"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["Heiß, heiß, heiß!"] = {
458644,
},
["Schallstörer"] = {
458645,
458655,
458772,
},
["Fluchnebel"] = {
458646,
458648,
},
["Den Tag retten"] = {
458650,
},
["Vulkanische Bomben"] = {
458651,
458657,
458659,
},
["Sonnenblume - Erschaffungsaura"] = {
458652,
},
["Auralia - Erschaffungsaura"] = {
458658,
},
["Bo"] = {
458660,
},
["Schwenkbar"] = {
458661,
},
["Gefangener Arathi"] = {
458663,
},
["Gefangener Wachsschwanz"] = {
458664,
},
["Gefangene Eingeschworene"] = {
458665,
},
["Arkane Laser"] = {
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
["Vantusrune: Der blutgebundene Schrecken"] = {
458701,
458709,
},
["Vantusrune: Sikran, Hauptmann der Sureki"] = {
458702,
458710,
},
["Vantusrune: Rasha'nan"] = {
458703,
458711,
},
["Vantusrune: Brutverderber Ovi'nax"] = {
458704,
458712,
},
["Vantusrune: Nexusprinzessin Ky'veza"] = {
458705,
458713,
},
["Vantusrune: Der Seidenhof"] = {
458706,
458714,
},
["Vantusrune: Königin Ansurek"] = {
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
["Stufe ?"] = {
458732,
1260976,
},
["Leerenberührter Panzer"] = {
458735,
},
["Call Rannan  [DNT]"] = {
458736,
},
["Venture-Co.-Verkleidung"] = {
458737,
},
["Verknöchertes Vitriol"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["Schwefelbolzen"] = {
458770,
},
["Süßigkeitenextraknopf"] = {
458773,
},
["Süßigkeit werfen"] = {
458774,
},
["Aufdeckungsaura der Liebe"] = {
458789,
},
["Wüteriche rufen"] = {
458792,
458795,
},
["Band der Freundschaft abbrechen"] = {
458797,
},
["Überladene Erde"] = {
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
["Sengende Zurechtweisung"] = {
458804,
},
["Noggenfogger Deluxe zusammenmischen"] = {
458811,
},
["Noggenfoggers immerwährendes Elixier"] = {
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
["Titel: Zeuge der Kirin Tor"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Astrales Toben"] = {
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
["Schattendreher"] = {
458834,
458836,
},
["Unterdrückungsausbruch"] = {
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
["Throw Weapon [DNT]"] = {
458858,
},
["Angelfestabzeichen"] = {
458859,
},
["KI-GEHIRN IGNORIEREN"] = {
458861,
},
["Jetpack-im-Kasten"] = {
458865,
},
["Lauernder Ruf"] = {
458866,
458867,
458868,
458869,
458870,
458871,
},
["Energetisierte Freiheit"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["Verheerender Zorn"] = {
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
["Eisenklauenverstärktes Werkzeug"] = {
458929,
458930,
458931,
},
["Eisenklauengeschärfte Waffe"] = {
458932,
458933,
458934,
},
["Eisenklauenbeschwerte Waffe"] = {
458935,
458936,
458937,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Illusion auflösen"] = {
458977,
},
["Ensemble: Zerlumpter Erntegolem"] = {
458981,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Manipulation"] = {
459007,
459008,
459010,
459011,
459985,
1262062,
1263624,
},
["Gespinst - Ausdehnen und Schrumpfen"] = {
459014,
},
["Jetpack-aus-dem-Kasten"] = {
459017,
459045,
463760,
},
["Allianzjubel"] = {
459018,
459019,
459020,
},
["Ensemble: Geflickter Erntegolem"] = {
459021,
},
["Terrasse der Majestät"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Schleime töten"] = {
459042,
},
["Wagen mit Erz beschwören"] = {
459057,
459062,
},
["Kiste zurücklassen"] = {
459063,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Hordengebrüll"] = {
459078,
459079,
459080,
},
["Ensemble: Schmutziger Erntegolem"] = {
459081,
},
["Ensemble: Abgenutzter Erntegolem"] = {
459082,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["Massaker der Val'kyr"] = {
459171,
459490,
459493,
},
["Schlüsselsteinaffix hinzufügen: Fokussiert"] = {
459174,
},
["Schlüsselsteinaffix hinzufügen: Dornenbedeckt"] = {
459175,
},
["Schlüsselsteinaffix hinzufügen: Tollkühn"] = {
459176,
},
["Schlüsselsteinaffix hinzufügen: Eingestimmt"] = {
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
["Nerubischer Edelsteinweber"] = {
459187,
},
["Hand von Reshkigaal"] = {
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
["Verstärkte Wachspanzerung"] = {
459206,
},
["Teilweise aufgeladener Holostein"] = {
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
["Schriftrolle des Momentums"] = {
459222,
459227,
},
["Momentum aufbauen"] = {
459224,
},
["[DNT] Dome Visuals"] = {
459226,
},
["Volles Momentum"] = {
459228,
},
["Hochgeschwindigkeitseinschlag"] = {
459231,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Getötet - Konvoiwache"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Boss Endkampf Rückstoß 2. Rückstoß"] = {
459253,
464208,
},
["Ladersignal"] = {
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
["Getötet - Krabblertaxi"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["Kosmische Splitter"] = {
459273,
},
["Stärkende Vereinigung"] = {
459281,
},
["Betretet die Schallenden Tiefen"] = {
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
["Abgefüllte Brillanz"] = {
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
["Netzverbreiter"] = {
459307,
1224766,
},
["Die Aufsteigenden Weiten"] = {
459311,
},
["Hot Rod beschwören, zurücksetzen 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Kili-zar-Arena"] = {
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
["Meisterschaft des Zeitläufers"] = {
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
["Titan verschwinden lassen"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Klettern abbrechen"] = {
459357,
},
["Schattenwerfer aktivieren"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Beständige Unstabilität"] = {
459376,
459461,
},
["Vereinigter Schatten"] = {
459391,
},
["In kritischem Zustand"] = {
459404,
},
["Unersättliche Gebrechen"] = {
459440,
},
["Innere Blutung"] = {
459444,
},
["Motorrad fahren"] = {
459445,
},
["Schreibtisch der Aufseherin"] = {
459446,
459447,
},
["Gefütterte Rüstung"] = {
459450,
},
["<DNT> Burst of Experience"] = {
459451,
},
["Flammen des Ruhms"] = {
459453,
459469,
459472,
459475,
459586,
460633,
466040,
466042,
467230,
472030,
474193,
1219245,
1248723,
1253416,
1269224,
1269225,
1271943,
1283787,
1316486,
1316487,
1327684,
1327689,
1327693,
1327702,
1327742,
1327748,
1327749,
},
["[DNT] Shortcut 02"] = {
459454,
},
["Instinkte des Spähers"] = {
459455,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Teerbedeckte Bindungen"] = {
459460,
},
["Tarnanzug"] = {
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
["Augenblick der Gelegenheit"] = {
459488,
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["Renos zufällige Wurzeln"] = {
459500,
},
["Renos zufällige Betäubung"] = {
459501,
},
["Gezackte Spitzen"] = {
459502,
},
["Renos zufällige Bombe"] = {
459503,
},
["Ätzende Bombe"] = {
459504,
459505,
459510,
459516,
},
["Entzündendes Leuchtfeuer"] = {
459506,
},
["Territoriale Instinkte"] = {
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
["Notfallsalbe"] = {
459517,
459521,
},
["Dismount Rider [DNT]"] = {
459518,
},
["Sprungangriff in der Nähe"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["Webrahmen"] = {
459523,
},
["Tödlicher Pfeil"] = {
459524,
459772,
459773,
},
["Gewebeexplosion"] = {
459525,
459526,
},
["Unnatürliche Ursachen"] = {
459527,
459529,
},
["Schleier des Infiltrators"] = {
459531,
},
["Rauflustig"] = {
459533,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["Spezielles Arsenal"] = {
459542,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["Nichts für ungut"] = {
459546,
459547,
},
["[DNT] Wold Shutdown"] = {
459548,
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
["Phantomreichweite"] = {
459559,
},
["Werkzeug suchen"] = {
459563,
1224323,
1224326,
},
["Mega-Retter 21 Plus"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["Basiliskenkragen"] = {
459571,
459575,
459597,
},
["[DNT] Hail Wagon"] = {
459573,
},
["Automatischer Greifhaken des Bilgewasserkartells"] = {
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
["Beschafft Besitzurkunde des Garbagio"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Tödliches Zielen"] = {
459585,
},
["Mega-Retter 21 Plusifizieren"] = {
459588,
1224351,
},
["Zum Reden bringen"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["Nerubischer Amboss"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["Chitinpanzerung"] = {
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
["Surekischer königlicher Edelstein"] = {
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
["Öl speien"] = {
459666,
459669,
459671,
459674,
459678,
468545,
},
["[DNT] cancel zipline aura"] = {
459675,
},
["Unerträgliche Perfektion"] = {
459676,
},
["Phasenkäfig"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["Eins mit dem Fungus"] = {
459686,
459707,
},
["Explosives Toxin"] = {
459689,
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
["Nekrotischer Kessel"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["Rohre zurücksetzen"] = {
459724,
},
["Ruf des Meisterjägers"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["Fenryr beschwören"] = {
459733,
459735,
},
["Hati beschwören"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["Ansteckende Reagenzien"] = {
459741,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["Schwarzblutbehälter"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["Zum nahe gelegenen Hafen von Sturmwind teleportieren"] = {
459749,
459750,
459752,
},
["Bummkugel"] = {
459754,
465484,
465557,
1221380,
},
["Zur Blockade von Dranosh'ar teleportieren"] = {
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
["Kosmische Rückstände"] = {
459782,
459785,
459831,
},
["Durchbohrende Schüsse"] = {
459783,
},
["Al'ars goldene Asche"] = {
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
["Schnellfeuerbeschuss"] = {
459800,
},
["Kleinwildjäger"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Macht des Donnerkönigs"] = {
459809,
},
["Goblin helfen"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["Durchtrennte Stränge"] = {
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
["Schwefelgefütterte Taschen"] = {
459828,
459830,
459834,
},
["Ingenieure absorbieren"] = {
459833,
459836,
},
["Pfeilschneller Orkan"] = {
459839,
459841,
},
["Gewährung von Gefährtenfortschritt"] = {
459840,
1222901,
},
["Fahrender Fausthieb"] = {
459842,
},
["Granatenjongleur"] = {
459843,
470488,
470492,
1253246,
},
["Aufspießende Stacheln"] = {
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
["Seite hinzufügen"] = {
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
["Gnadenloser Schlag"] = {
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
["Symbiotisches Adrenalin"] = {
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
["Unerbittliche Urzeitwildheit"] = {
459922,
459962,
},
["Schattenseidenfluch"] = {
459923,
},
["Sensenklauen"] = {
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
["GBBG-Scanner"] = {
459930,
},
["Durch den Dreck wühlen"] = {
459935,
},
["Scherbenweltgift"] = {
459939,
459941,
459954,
},
["Biker rufen"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Jetpack-Spritztour"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["Szene starten [MMD]"] = {
459951,
460128,
},
["Wrest"] = {
459957,
459958,
},
["Flankenvorteil"] = {
459964,
},
["Kostümwechsel: Kobold"] = {
459965,
},
["Kostümwechsel: Irdener General"] = {
459966,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Kostümwechsel: Lampenanzünder"] = {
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
["Bombentrip"] = {
459974,
459978,
464841,
1216574,
1216577,
1216870,
1218558,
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
["Betäubungsmittel für Kodos"] = {
459983,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Wogender Schwarm"] = {
459986,
},
["Betäubungsmittel für Teufelssaurier"] = {
459991,
},
["Heiße Räder"] = {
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
["99-G-Genickbrecher"] = {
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
["Kostümwechsel: Kobyss"] = {
460019,
},
["Anspannen"] = {
460020,
},
["Brodelnde Galle"] = {
460023,
},
["Kostümwechsel: Irdener Held"] = {
460025,
},
["Kostümwechsel: Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Nach Mitarbeiterzufriedenheit erkundigen"] = {
460037,
460042,
},
["Wartungsschock"] = {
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
["Spitzhacke aufheben"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["Krallendrescher"] = {
460057,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["Luftansturm"] = {
460063,
460065,
},
["[DNT] Torch Activation"] = {
460066,
},
["Verdammnissturm"] = {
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
["Wetthacken"] = {
460077,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Bergbauplätze"] = {
460080,
},
["Wimpel der ungebundenen Legende"] = {
460082,
},
["Wimpel des ungebundenen Strategen"] = {
460083,
},
["Das Wahre"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Rangliste überprüfen"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["Für die Horde"] = {
460095,
1277849,
},
["Tötet alles, was sich bewegt!"] = {
460096,
},
["Vol'jin-Kostüm"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["Erdtreffer"] = {
460102,
},
["Plakat verbrennen"] = {
460104,
},
["Mannoroths Hauer"] = {
460105,
},
["Lok'tar Ogar!"] = {
460113,
460713,
},
["Was für eine Magie ist das?"] = {
460114,
},
["Hinfort"] = {
460115,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Kanister tragen"] = {
460125,
468668,
469892,
},
["Schuldenmarker geben"] = {
460131,
},
["Explosiver Schatz"] = {
460132,
},
["Schuldenmarker zurückgeben"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Kriecherminenschwarm"] = {
460138,
},
["Khadgar-Kostüm"] = {
460147,
},
["Wir kämpfen gemeinsam!"] = {
460148,
},
["Hört auf"] = {
460149,
},
["Genn-Graumähne-Kostüm"] = {
460151,
},
["Das ist meiner!"] = {
460154,
},
["Ihr könnt Euch nicht vor mir verstecken!"] = {
460155,
},
["Schnellstart"] = {
460156,
460158,
462314,
469974,
1213591,
},
["E.M.P.-Mörser"] = {
460159,
460163,
460165,
460178,
},
["Widerwärtiger Ausstoß"] = {
460164,
469993,
},
["Gallywix-Kostüm"] = {
460166,
},
["Das ist Euch hoffentlich 'ne Lehre!"] = {
460167,
},
["Diese Stadt gehört mir"] = {
460168,
},
["Sagt hallo zu meinem kleinen Freund!"] = {
460169,
},
["Gewinnlinie"] = {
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
["Mit Macht erfüllen"] = {
460191,
},
["Szene starten [MMC]"] = {
460192,
},
["Prähistorischer Komet"] = {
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
["Schattenhafte Verzerrung"] = {
460218,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["An Land gespült"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["Lichtwachsling"] = {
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
["Splittsturm"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Rezensionskarten für Speisende anfordern"] = {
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
["Rezensionskarten einsammeln"] = {
460259,
},
["Partikel des unerbittlichen Zorns"] = {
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
["Aufsteigender Drachenfeger"] = {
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
["Beute des Tiefenforschers"] = {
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
["Verdrängende Bruchstücke"] = {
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
["Fahrzeug benutzen - Sitz 2 - Dunkeleisen von oben"] = {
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
["Toxische Effusion"] = {
460347,
460348,
460349,
460350,
},
["Partikel der überreizten Paranoia"] = {
460356,
460357,
463502,
},
["Leerendegeneration"] = {
460358,
460359,
},
["Spinnnensprungvermeidung"] = {
460361,
},
["Dimensionsgrenzen"] = {
460378,
},
["Orweyna beschwören"] = {
460397,
460398,
1264634,
},
["Varian-Wrynn-Kostüm"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["Die Spielregeln haben sich geändert"] = {
460410,
},
["Zurück mit Euch!"] = {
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
["Rand der bindenden Netze"] = {
460425,
},
["[DNT] Beledar's Influence"] = {
460428,
},
["Maschinenöl"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["Glücksroller!"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["V.O.G.E.L. aktivieren"] = {
460463,
},
["V.O.G.E.L. deaktivieren"] = {
460467,
},
["Hand der Provokation"] = {
460468,
463161,
463164,
},
["Der Volltreffer"] = {
460472,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["Zutaten werfen"] = {
460484,
460832,
460834,
1214692,
1214701,
1265970,
1265972,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["R.A.N.H.O.L.E.N."] = {
460491,
},
["Scan auf Waffensicherheitskonformität"] = {
460493,
},
["Daten hochladen"] = {
460495,
},
["Systemintegritätsmetrik"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["Eimerrüstung"] = {
460518,
460519,
},
["Tarneimer"] = {
460520,
},
["Schwarzfaust-Kostüm"] = {
460524,
},
["Diebischer Hieb"] = {
460525,
},
["Der Ofen verschlingt Euch!"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["Das ist alles?"] = {
460530,
},
["Genutztes Sternenlicht"] = {
460531,
},
["Brennt - Ihr sollt alle BRENNEN!"] = {
460532,
},
["Erschöpftes Sternenlicht"] = {
460536,
},
["Feuer mit Rauch"] = {
460537,
},
["Gul'dan-Kostüm"] = {
460538,
},
["Weg mit dieser Plage!"] = {
460539,
},
["Kostümwechsel: Neruber"] = {
460540,
},
["Kostümwechsel: Maschinenflüsterer"] = {
460541,
},
["Bringen wir es zu Ende!"] = {
460542,
},
["Illegale Politur"] = {
460544,
},
["Velen-Kostüm"] = {
460546,
},
["Schraubenschlüssel tragen"] = {
460547,
},
["Und alle werden sich im Lichte vereinen"] = {
460548,
},
["Zeigt Euch!"] = {
460549,
},
["Durotan-Kostüm"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["Dieser Hitzkopf..."] = {
460559,
},
["Kael'thas-Kostüm"] = {
460563,
},
["Das war ein Kinderspiel"] = {
460564,
},
["Arthas-Kostüm"] = {
460570,
},
["Dreifachkonzentriertes Glutbräu"] = {
460571,
460579,
460606,
},
["Frostgram hungert..."] = {
460572,
},
["Wie lange könnt Ihr Euch noch wehren?"] = {
460573,
},
["Die Hoffnung schwindet..."] = {
460574,
},
["Abgehärteter Kampfluchs"] = {
460575,
},
["Tirion-Kostüm"] = {
460578,
},
["Ihr müsst zum... Aschenbringer... werden"] = {
460580,
},
["Helft... mir..."] = {
460581,
},
["Verbrecherischer Fungus"] = {
460584,
},
["Kostüm: Professor Seuchenmord"] = {
460586,
},
["Großartige Nachricht, Freunde!"] = {
460588,
},
["Das war unerwartet!"] = {
460589,
},
["Unbeaufsichtigte Schmuggelware"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Garrosh-Höllschrei-Kostüm"] = {
460626,
},
["Ich bin unbesiegbar"] = {
460627,
},
["Ich bin Euer Tod"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Chen-Sturmbräu-Kostüm"] = {
460644,
},
["Kinder! Benehmt Euch!"] = {
460645,
},
["Oh. Sind wir etwa schon da?"] = {
460646,
},
["Rollen wir los!"] = {
460647,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Kapitänin Lancekat"] = {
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
["Frostknallwurf"] = {
460668,
1214847,
1223814,
1239307,
},
["Mächtiger BadaBUMM!"] = {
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
["Blitzeinschlag auf leitenden Boden"] = {
460670,
},
["Lasst es sein"] = {
460681,
},
["Anduin-Wrynn-Kostüm"] = {
460682,
},
["Verwalter beschwören"] = {
460689,
},
["HILFE!"] = {
460691,
},
["Dies ist der Preis, den Ihr zahlen müsst!"] = {
460695,
},
["Kosmisches Simulakrum anpingen"] = {
460696,
},
["RÜCKZUG!"] = {
460701,
},
["Kosmisches Simulakrum anpingen (Bewegung)"] = {
460702,
},
["Das geht zu weit!"] = {
460704,
},
["Baine-Bluthuf-Kostüm"] = {
460705,
},
["Ebenhorn-Kostüm"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["Wir sollten wirklich weiter"] = {
460708,
},
["Gemeinsam werden wir Eure Finsternis verbannen!"] = {
460709,
},
["Saurfang-Kostüm"] = {
460710,
},
["Wir sind die wahre Macht Kalimdors"] = {
460711,
},
["Ich bin zu alt für diesen Blödsinn"] = {
460712,
},
["Tyrande-Kostüm"] = {
460714,
},
["Unsere Feinde werden unseren Zorn noch kennenlernen"] = {
460715,
},
["Elune-adore"] = {
460716,
},
["Wir werden sie alle töten"] = {
460717,
},
["Magni-Kostüm"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["Ich werde meinen Hammer brauchen"] = {
460722,
},
["Das klingt nicht gut..."] = {
460723,
},
["Kämpft für Azeroth"] = {
460729,
},
["Gibt es Neuigkeiten?"] = {
460730,
},
["Bolvar-Kostüm"] = {
460731,
},
["Steingebundenen beschwören"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["Tiefenarbeiter beschwören"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["Friedensbewahrer beschwören"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["Kunsthandwerker beschwören"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["Sturmreiter beschwören"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["Maschinenflüsterer beschwören"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["Archivar beschwören"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["Freyschwörer beschwören"] = {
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
["Verpuffung"] = {
460787,
460812,
460814,
461994,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["Hologrammemitter"] = {
460796,
},
["Kamerawackeln - Gering, subtiler"] = {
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
["Orweynas Mal"] = {
460817,
},
["Aufgedeckte Beute"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Kosmetischer Wind"] = {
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
["[DNT] Glow - All Classes"] = {
460882,
},
["[DNT] Heroes of Old Bronze Shader"] = {
460888,
},
["Überhitzte Spule"] = {
460891,
472938,
},
["Entfernungshemmer der Kriegsmeutenbank"] = {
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
["Unstete Weberei"] = {
460920,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["Sprecht mit Lehrensucher Cho"] = {
460935,
473765,
474136,
1215622,
},
["Lehrensuche verlassen"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Azeritader"] = {
460944,
},
["Azerit abbauen"] = {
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
["Blitz!"] = {
460967,
460968,
},
["Prototyp untersuchen"] = {
460969,
},
["Stufenaufstiegskampagne überspringen"] = {
460971,
1279190,
1291689,
},
["Dunkel laminiertes Chassis"] = {
460973,
460985,
},
["Theotar-Kostüm"] = {
460978,
},
["Tässchen Tee, mh?"] = {
460979,
},
["Wie unhöflich!"] = {
460980,
},
["Denathrius-Kostüm"] = {
460981,
},
["Na, was haben wir denn hier?"] = {
460983,
},
["Aktionsgruppe klonen"] = {
460986,
},
["(DNT) Water Elemental - Summon"] = {
460987,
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
["Furorion-Kostüm"] = {
460996,
},
["Nun denn. Bringen wir's hinter uns"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["Puh! Ich habe Matsch in den Stiefeln. Bäh!"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["Nozdormu-Kostüm"] = {
461002,
},
["Ein andermal vielleicht"] = {
461003,
},
["Die Zeit drängt"] = {
461004,
},
["Kalecgos-Kostüm"] = {
461007,
},
["Nicht heute!"] = {
461009,
},
["Klare Himmel und starke Winde"] = {
461010,
},
["Randale um den warmen Ruhestein - Beim Annehmen"] = {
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
["Wasserelementar kontrollieren"] = {
461016,
},
["Geschichtenpunkt"] = {
461017,
},
["Mächtige Frostnova"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Blasengeysir/Relikthorter"] = {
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
["Drehen für den Sieg!"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["Stilles Nachdenken"] = {
461063,
},
["Bedienerleuchte"] = {
461066,
},
["Betrug entdeckt!"] = {
461068,
464776,
},
["Belohnung: Schock und Flamme"] = {
461083,
464772,
},
["Belohnung: Schock und Bombe"] = {
461091,
464801,
},
["Jaina-Kostüm"] = {
461094,
},
["Ihr habt es so gewollt"] = {
461095,
},
["Blasengeysir"] = {
461096,
},
["Belohnung: Münze und Schock"] = {
461101,
464809,
},
["Gunst der Alten Götter"] = {
461112,
},
["Schwankende Spanne"] = {
461118,
461119,
},
["Verlorene Gunst"] = {
461122,
},
["Dunkle Prophezeiung"] = {
461126,
461128,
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
["Relikthorter"] = {
461175,
461182,
461184,
461186,
461204,
},
["Belohnung: Flamme und Bombe"] = {
461176,
464804,
},
["Anfangszauber der Phase 2"] = {
461194,
},
["Anfangszauber der Phase 3"] = {
461195,
},
["Aufgeladener Anub'arash P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Aufgeladene Strangspinnerin Takazj P2"] = {
461200,
},
["Aufgeladene Strangspinnerin Takazj P3 Erste Schlaufe"] = {
461201,
},
["Ermächtigte Zeitkrümmung"] = {
461202,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["Aufgeladener Anub'arash P3"] = {
461212,
},
["Aufgeladene Strangspinnerin Takazj P3 Zweite Schleife"] = {
461213,
},
["[TEMPLATE] UI Event Toast"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Hervorbrechende Beschwörung"] = {
461236,
},
["Hervorbrechende boshafte Spinnlinge"] = {
461238,
},
["Aufgeladene Geschosse"] = {
461251,
1221926,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["Spielerei des Konsortiums"] = {
461260,
},
["Geistesblitz"] = {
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
["Netherflux"] = {
461264,
1233443,
1233452,
},
["Wahrheit obsiegt"] = {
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
["Vollendung"] = {
461278,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Schrott tragen"] = {
461310,
},
["Schrottsammler"] = {
461311,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["Schrott aufheben"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["Fackel von Pyrreth"] = {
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
["Ensemble: Ewiges Gewand der Nemesis"] = {
461365,
},
["Ensemble: Ewige Rüstung des Richturteils"] = {
461366,
},
["Ensemble: Ewige Blutfangrüstung"] = {
461367,
},
["Ensemble: Ewige Schlachtrüstung des Zorns"] = {
461369,
},
["Ensemble: Ewige Schlachtrüstung des erhabenen Akolythen"] = {
461370,
},
["Ensemble: Ewige Rüstung des Erdwächters"] = {
461371,
},
["Ensemble: Ewige Rüstung des Drachenjägers"] = {
461372,
},
["Ensemble: Ewige Rüstung der zehn Stürme"] = {
461374,
},
["Ensemble: Ewige Gewänder der Transzendenz"] = {
461375,
},
["Ensemble: Ewiges Ornat des Netherwinds"] = {
461376,
},
["Ensemble: Ewige Rüstung von Sturmgrimm"] = {
461377,
},
["Ensemble: Ewige Rüstung des Netherpirschers"] = {
461378,
},
["Ensemble: Ewige Rüstung des bleichen Reiters"] = {
461379,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["Belohnung: Flamme und Münze"] = {
461389,
464806,
},
["Flamme und Münze"] = {
461390,
},
["Sturmwind"] = {
461393,
470994,
},
["Belohnung: Münze und Bombe"] = {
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
["Kollabierende Nova"] = {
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
["Handzettel gegen Gallywix"] = {
461431,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["KC: Mit Nagerlein sprechen"] = {
461436,
},
["Kostenloses Wachs"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["Portal nach Dornogal"] = {
461443,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Handzettel lesen"] = {
461448,
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Rubinsplitter"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Resonante Kugeln"] = {
461453,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Energierekonstitution"] = {
461457,
},
["Wogende Hitze"] = {
461460,
},
["Objekt gekauft"] = {
461462,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Explosive Flucht"] = {
461472,
461473,
},
["Rollender Müll"] = {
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
["Nolas Gebet"] = {
461481,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["Kultivierte Gifte"] = {
461487,
461492,
461501,
461504,
461507,
461950,
},
["Winzkäppchensporen"] = {
461488,
},
["Bombe aufheben"] = {
461494,
},
["Goblinhandsignalfeuer aufheben"] = {
461495,
},
["Teslaspule aufheben"] = {
461497,
},
["Seil ziehen"] = {
461503,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Statische Wolke"] = {
461515,
},
["Water Visual [DNT]"] = {
461527,
},
["Gesehen!"] = {
461539,
},
["Müllhaufen"] = {
461545,
464850,
464859,
},
["Waffenentfernung"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["Mehr Unrat"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["Bluteruption"] = {
461553,
},
["Alexstrasza-Kostüm"] = {
461556,
},
["Bewahrt die Hoffnung"] = {
461557,
},
["Glaubt Ihr, ich gebe eine gute Mutter ab?"] = {
461558,
},
["Grüße."] = {
461559,
},
["Begreift Ihr es nicht?"] = {
461560,
},
["Sylvanas-Kostüm"] = {
461561,
},
["Praktisch"] = {
461562,
},
["Wir werden die Allianz in die Knie zwingen"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Triefendes Schmettern"] = {
461577,
461842,
461923,
461989,
1263399,
},
["Flugüberwachung der Neruber"] = {
461583,
},
["Gabe der Erdgeborenen"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, mein loyaler Champion"] = {
461592,
},
["Ich treffe immer ins Schwarze"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["Ihr hattet Eure Gelegenheit zur Flucht"] = {
461597,
},
["Ich weiß, was getan werden muss"] = {
461599,
},
["Katalogisieren abgeschlossen"] = {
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
["Harter Kampf"] = {
461639,
},
["Naturheilung"] = {
461703,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Maschinenzauberstab"] = {
461757,
461759,
461774,
},
["G.R.W."] = {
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
["Tödliche Reaktion"] = {
461788,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["Glyphe des Schreckens"] = {
461799,
461831,
461834,
461846,
},
["Geschrumpft!"] = {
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
["Signale senden"] = {
461816,
},
["Noggenfogger Deluxe geben"] = {
461823,
},
["Netzbombenüberprüfer"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Phasenbetäubung"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["Wöchentliche Aktivität"] = {
461848,
1239744,
},
["Xal'ataths Verrat"] = {
461852,
},
["Xal'ataths Handel"] = {
461870,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Sickernde Transfusion"] = {
461876,
},
["Axthieb"] = {
461882,
},
["Bolzen verschießen!"] = {
461883,
461912,
},
["Balliste besetzen"] = {
461887,
},
["Beschattet"] = {
461890,
469970,
},
["Einen Pakt schmieden"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["Beschatten"] = {
461908,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Nach Säurebolzen rufen"] = {
461915,
},
["Xal'ataths Handel: Aszendenz"] = {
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
["Nach Frostsplitterbolzen rufen"] = {
461954,
},
["Nach Stachelbolzen rufen"] = {
461955,
},
["Säurebolzen"] = {
461963,
461964,
462002,
462024,
462551,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["Cancel Fade Out + In (Until Canceled)"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Kriegsmeutenvertrag"] = {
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
["Funke der Vermächtnisse"] = {
462005,
},
["Frostsplitterbolzen"] = {
462006,
462016,
462025,
462608,
471179,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Stachelbolzen"] = {
462017,
462018,
462026,
462607,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["Geflüster von Azj-Kahet"] = {
462028,
462029,
},
["Implosionsfalle"] = {
462031,
462032,
462033,
},
["Dungeon"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Nachtflutkiesel"] = {
462051,
462060,
},
["Glücklicher Stein"] = {
462052,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Sonnenfunkenkerze"] = {
462056,
462057,
},
["Käferkokelkerze"] = {
462120,
462124,
},
["Blubbernde Mykoprachtkultur"] = {
462121,
},
["Blütenpulver"] = {
462122,
},
["Ersticktes Licht"] = {
462129,
},
["Antippen"] = {
462130,
},
["Knien kanalisieren"] = {
462133,
},
["Späherkarte der Dracheninseln"] = {
462136,
},
["Tötung (Gnadenstoß)"] = {
462140,
462239,
462240,
},
["Leuchtkäferköder"] = {
462145,
},
["Energieebbe"] = {
462147,
},
["Bewegung üben"] = {
462152,
},
["Gesundheitsstein verwenden"] = {
462156,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Schmutziger Stein"] = {
462169,
},
["Berufenen beschwören"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Bester Freund"] = {
462172,
462173,
},
["Speis und Trank"] = {
462177,
470284,
470480,
471335,
},
["Herzhafter Sushiteller"] = {
462211,
},
["Herzhaftes Festmahl des göttlichen Tags"] = {
462212,
},
["Herzhaftes Festmahl der Mitternachtsmaskerade"] = {
462213,
},
["[DNT][DNT] Happy Face Aura"] = {
462217,
},
["[DNT][DNT] Detect Happy Face Aura"] = {
462218,
},
["Ausweiden (Gnadenstoß)"] = {
462241,
462242,
462243,
462244,
462247,
462248,
},
["Blutiger Auswurf"] = {
462267,
463897,
464604,
464605,
464610,
464612,
464615,
464616,
1302047,
},
["Säurebolzen tragen"] = {
462269,
},
["Frostsplitterbolzen tragen"] = {
462270,
},
["Stachelbolzen tragen"] = {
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
["Kalecgos' Spiegelbilder"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["Das Ungehörige"] = {
462306,
},
["Suche nach Überlebenden"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["Feurige Kristallisierung"] = {
462320,
462326,
462328,
462329,
462330,
},
["Kleine Ebbe"] = {
462336,
},
["Kleine Flut"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Cyrces Reif"] = {
462342,
468666,
1215495,
1281243,
},
["Ambush! (DNT)"] = {
462343,
},
["Lebendiges Magma"] = {
462346,
462348,
469762,
469764,
},
["Bombenkette"] = {
462347,
462436,
462437,
462451,
},
["Kristallgeschmiedeten Kessel gewähren"] = {
462350,
},
["Brodelndes Magma"] = {
462351,
462352,
},
["Elementarwiderstand"] = {
462368,
462568,
},
["Phasenfalle"] = {
462382,
1246577,
1246724,
},
["Aufholen: Aufputz der Nerub'ar"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Trank des Rattensprachverständnisses"] = {
462407,
},
["Uralte Runen"] = {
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
["Erster Aszendent"] = {
462440,
},
["Vorratstruhe der Bilgeratten"] = {
462442,
},
["Präeminenz"] = {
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
["Reaktiver Schutz"] = {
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
["Entrepreneur AG"] = {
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
["Rubingeschenk"] = {
462499,
},
["Energie verzauberten Eisens"] = {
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
["Dunkles Gebet"] = {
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
["Heulen des Rudels"] = {
462515,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Citrin der brüllenden Kriegskönigin"] = {
462526,
462964,
469397,
},
["Citrin des Meeresbodenleviathans"] = {
462527,
462963,
468990,
},
["Citrin des legendären Kapitäns"] = {
462528,
462962,
},
["Geweihter Citrin des Seefahrers"] = {
462530,
462960,
},
["Bardischer Citrin des alten Salzes"] = {
462531,
462959,
},
["Citrin des Sturmkanals"] = {
462532,
462958,
468422,
},
["Runenverzierter Citrin des Windsängers"] = {
462534,
465963,
},
["Runenverzierter Citrin des Tiefenbewohners"] = {
462535,
465962,
},
["Runenverzierter Citrin des Sturmbringers"] = {
462536,
465961,
},
["Citrin des Untermeeraufsehers"] = {
462538,
462953,
},
["Citrin des Schwallmatrosen"] = {
462539,
462952,
},
["Knisternder Citrin des Donnerfürsten"] = {
462540,
462951,
},
["Kein Kampf, verschwinden lassen"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["Kosmischer Niederschlag"] = {
462564,
462566,
462567,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["Portal ins Schattenhochland"] = {
462573,
1244524,
},
["Max A fx Test - Defile"] = {
463211,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["Brille des Spinnenfreunds"] = {
462576,
},
["Mod Scale 80%"] = {
462591,
},
["Mod Scale 60%"] = {
462592,
},
["Experte in spe Goldmine"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["Mod Scale 20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Komm, Fischi, Fischi!"] = {
462612,
},
["Kann Balliste laden"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Schwärmerei"] = {
462617,
},
["Portal nach Silbermond"] = {
462618,
1234255,
1258128,
1262778,
1278017,
1286187,
},
["Ausbrechen!!"] = {
462624,
},
["In das Portal greifen"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["RP Chat Bubble on Moira (MMD)"] = {
462629,
},
["Eingehüllt in Dunkelheit"] = {
462642,
462646,
463441,
463443,
},
["[DNT] Arena Leash Cosmetics"] = {
462645,
},
["[DNT] Dummy Cosmetic Aura (KGR)"] = {
462648,
471261,
},
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Xal'ataths Handel: Leerengebunden"] = {
462670,
462671,
462828,
463409,
463410,
1263417,
1263419,
1263422,
1272895,
},
["Wachs schnappen"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["Kristall des Vergessens"] = {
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
["Klein-Docht herbeiwinken"] = {
462682,
462683,
},
["Disoriented (DNT)"] = {
462688,
},
["Spontane Explosion"] = {
462690,
462706,
},
["Zwiesprache mit Azeroth halten"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["Klein-Docht verschwindet"] = {
462705,
},
["Reichhaltige Wachsader"] = {
462732,
462738,
462749,
462751,
},
["Klein-Docht"] = {
462733,
},
["Bluterfüllte Schläge"] = {
462735,
},
["Schwarzblutwunde"] = {
462737,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["Donnerschlagschutz"] = {
462742,
462757,
462760,
},
["Skardynschwarm"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Frequenzfuror"] = {
462747,
},
["Stein und Fels"] = {
462756,
462809,
462924,
},
["Umschließende Kälte"] = {
462762,
1258862,
},
["Arktischer Schneesturm"] = {
462764,
462765,
462767,
},
["RP Chat Bubble on Moira (MMC)"] = {
462766,
},
["Prüfung des brennenden Lichts"] = {
462768,
462783,
},
["RP Chat Bubble on Magni (MDH)"] = {
462769,
},
["Vermessungsstrahl"] = {
462770,
462771,
462776,
},
["Defekter Verteidigungsturm"] = {
462772,
462782,
462786,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["Liest..."] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["Aufsteigende Luft"] = {
462791,
},
["Ermächtigte Verstärkungen"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Verwandlung bannen"] = {
462801,
},
["Rückrückstoß"] = {
462804,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Überlegenheit des Wesirs"] = {
462806,
},
["Genie der Weberin"] = {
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
["Bollwerk des Generals"] = {
462821,
462823,
},
["~Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["Schild des Feuerlords"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Fusion der Elemente"] = {
462840,
},
["Barriere der Brutmutter"] = {
462842,
},
["Bollwerk des Lichkönigs"] = {
462849,
},
["Schuss ins Blaue"] = {
462859,
},
["Elementareinigkeit"] = {
462866,
},
["Unvergängliche Elemente"] = {
462867,
},
["Kästen der Königin"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Hübschen Crog beschwören"] = {
462878,
},
["Hübscher Crog"] = {
462880,
},
["Arkane Umschlingung"] = {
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
["Garnison errichten: Artefakt, Allianz"] = {
462919,
},
["Garnison errichten: Artefakt, Horde"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Medpack werfen"] = {
462931,
},
["Arachnoform"] = {
462934,
},
["Routinemäßige Instandhaltung"] = {
462936,
462938,
},
["Gizmo der Reine"] = {
462942,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["Brut von Bael'Gar"] = {
462966,
462967,
},
["Geschmolzenes Herz"] = {
462968,
463115,
463130,
463149,
},
["Riesenstoß"] = {
462974,
466824,
},
["Niederer Ursturmelementar"] = {
462990,
},
["Niederer Urfeuerelementar"] = {
462991,
},
["Niederer Feuerelementar"] = {
462992,
},
["Niederer Sturmelementar"] = {
462993,
},
["Schwarzblutinfusion"] = {
462998,
},
["Wachshauptader"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Normale Belohnung bereits erhalten"] = {
463021,
},
["Gewaltiger Grrloc"] = {
463025,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Dröhnendes Zerschmettern"] = {
463052,
},
["Stahlsplittergranate"] = {
463055,
},
["Blutrünstiges Kichern"] = {
463058,
463061,
464996,
},
["Entropische Ermächtigung"] = {
463062,
},
["Loyal"] = {
463070,
},
["[DNT] You've done it now"] = {
463072,
},
["Weltenseelenpartikel"] = {
463076,
463089,
},
["Parrlok"] = {
463079,
},
["Erderschütternder Ansturm"] = {
463081,
463084,
463088,
463093,
463094,
463099,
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
["Zauberwarteschlange: Relikt von Uldum"] = {
463114,
},
["Kaltflammensturm"] = {
463133,
},
["Meadery Transition [DNT]"] = {
463147,
},
["Gummi"] = {
463148,
},
["Zauberwarteschlange: Branns episches Ei"] = {
463151,
},
["Zuschnappende Leine"] = {
463153,
},
["Kahetiausgrabung"] = {
463166,
},
["Hat Auftrieb"] = {
463167,
1217135,
},
["Dynamit mit Zielhilfe III"] = {
463169,
469796,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["Hirschübersprung"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Feuriger Abpraller"] = {
463182,
463183,
},
["Massenbombardement"] = {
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
["Zauberwarteschlange: Uraltes Waffenöl"] = {
463197,
},
["Beschützer der Nebel"] = {
463208,
},
["Expeditionsbeute"] = {
463212,
463213,
},
["Hülle brechen"] = {
463216,
463222,
},
["Animaschlitzer"] = {
463217,
},
["Windtür"] = {
463225,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["Gesplittert"] = {
463227,
1241149,
},
["Zauberwarteschlange: Gryphadins Kampfharnisch"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Nebelschutz"] = {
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
["AZR für wichtige Fähigkeit"] = {
463240,
463241,
},
["Wagnisbot 9000"] = {
463242,
},
["Dampfschub"] = {
463243,
463246,
},
["Lungerbot 9000"] = {
463251,
},
["Orweyna unterstützen"] = {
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
["Pakte freischalten"] = {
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
["Zweifelhafte Vitalität"] = {
463329,
},
["Durchgeknallt"] = {
463331,
466093,
467542,
472990,
1216193,
1216194,
1217752,
1217756,
},
["Orweynas Ritual"] = {
463333,
463340,
},
["Fähigkeit: Gewebter Kokon"] = {
463343,
},
["Stadtgeflüster"] = {
463344,
463372,
463385,
},
["Pheromone: Hochhöhlen"] = {
463345,
463386,
},
["Schätze: Weberattenschätze"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["Die Bitte der Weberin"] = {
463348,
},
["Bekanntheit zahlt sich aus"] = {
463349,
463378,
463390,
},
["KI-Ziel gefunden"] = {
463350,
},
["Sturmgewitterüberladung"] = {
463351,
},
["Weltbuff: Genie der Weberin"] = {
463354,
},
["Das Vermächtnis der Weberin"] = {
463355,
},
["Reittier: Unterkrabbler der Witwe"] = {
463358,
},
["Titel: Seidensänger"] = {
463359,
},
["Durchtrennter Faden des Spionagemeisters"] = {
463360,
463493,
},
["Weltbuff: Unterweisung der Weberin"] = {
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
["Trank der intensiven Emotionen"] = {
463364,
},
["Trank der Wahrheit"] = {
463368,
},
["Rasha'nan"] = {
463369,
463398,
},
["Testmarkierungen"] = {
463370,
},
["Fähigkeit: Schwere Munition"] = {
463371,
},
["Pheromone: Die Stränge"] = {
463374,
},
["Schätze: Vergessene Denkmäler"] = {
463375,
},
["Der Befehl des Generals"] = {
463376,
},
["Weltbuff: Phalanx des Generals"] = {
463377,
},
["Weltbuff: Bollwerk des Generals"] = {
463379,
},
["Die Verurteilung des Generals"] = {
463380,
},
["Reittier: Erbunterkrabbler"] = {
463381,
},
["Titel: Anub"] = {
463382,
},
["Durchtrennter Faden des Gruftlords"] = {
463383,
463497,
},
["Fähigkeit: Instabile Substanz"] = {
463384,
},
["Schätze: Kahetiausgrabungen"] = {
463387,
},
["Das Flehen des Wesirs"] = {
463388,
},
["Weltbuff: Grips des Wesirs"] = {
463389,
},
["Weltbuff: Überlegenheit des Wesirs"] = {
463391,
},
["Die Entschlossenheit des Wesirs"] = {
463392,
},
["Reittier: Unterkrabbler des königlichen Hofs"] = {
463393,
},
["Titel: Hand des Wesirs"] = {
463394,
},
["Durchtrennter Faden des Exekutors"] = {
463395,
463498,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Felsbeleber"] = {
463405,
463623,
463947,
474679,
1216891,
1216896,
},
["Infusion des Frosts"] = {
463408,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["Frostklumpen"] = {
463418,
463419,
463420,
},
["Böser Affe"] = {
463427,
463431,
464124,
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
["Gipfel der Entropie"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["Entropische Verwundbarkeit"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["Seismische Verwundbarkeit"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["Flammengeysir beschwören"] = {
463470,
463486,
463515,
},
["Sterbende Eruption"] = {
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
["Ruhestein des berüchtigten Fadens"] = {
463481,
},
["Souveniershut des Seefahrers"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["Versengender Wind"] = {
463495,
463501,
463505,
463644,
463977,
},
["Sichtgrenze"] = {
463508,
},
["Handwerkstisch im Nest der Weberin"] = {
463509,
463510,
},
["[DNT] Button"] = {
463511,
},
["Gerüchtekarte"] = {
463513,
},
["Gerüchtekartenbündel"] = {
463514,
},
["Paktschatzkarte"] = {
463516,
},
["Schatzkartenbündel"] = {
463517,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["Prismatischer Segen"] = {
463525,
},
["Rubinsegen"] = {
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
["Muskelspiel!"] = {
463533,
},
["Obsidiansegen"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["Zertreten!"] = {
463539,
},
["[DNT] Alarm Visual"] = {
463540,
},
["Smaragdsegen"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["Azursegen"] = {
463545,
},
["Arkane Interferenz"] = {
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
["[DNT] Update Name"] = {
463575,
},
["Erfahrungsleiste anzeigen"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["Verdichtetes Gift"] = {
463602,
463603,
1282403,
1282408,
1299781,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["Kaffee"] = {
463616,
},
["Der Schatz der Weberin"] = {
463619,
},
["Rastlose Kiesel beschwören"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["Dampfimmunität"] = {
463637,
},
["Elementarbelebung"] = {
463642,
},
["Die scheußliche Statue muss weg"] = {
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
["Der Schatz des Generals"] = {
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
["Der Schatz des Wesirs"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["Eingabesequenz"] = {
463672,
470840,
470841,
},
["Hinfort damit!"] = {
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
["Minenwahrnehmung - auftauchen"] = {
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
["(DNT) Jaina Summons Boats"] = {
463735,
},
["[DNT] RP Chat Bubble on Moira"] = {
463739,
},
["Provoziert!"] = {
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
["Leuchtaugenbrille"] = {
463749,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["Ölflut"] = {
463753,
463754,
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
["Ausführungsmodul"] = {
463769,
463899,
},
["Xal'ataths Handel: Vergessen"] = {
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
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["Ruhelose Steine beschwören"] = {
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
["Chemische Lache"] = {
463831,
464473,
464489,
},
["Donnertrommelsalve"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
474322,
},
["Tödliche Anziehung"] = {
463847,
463848,
463849,
464609,
},
["Golem-Turbogang"] = {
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
["Kaja'mit tragen"] = {
463880,
},
["Strahlenpistole halten"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Bröckelnde Decke"] = {
463891,
},
["Chaotischer Funke"] = {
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
["Verbleibende Elektrizität"] = {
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
["Bohrer testen"] = {
463922,
},
["Lehrensuchewahl"] = {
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
["Xal'atath beginnen"] = {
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
["Zu Chromie zurückkehren"] = {
463934,
463935,
463937,
463938,
472149,
},
["Fingerhuts flinke Pheromone"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Lehrensuche"] = {
463943,
467444,
467445,
1216497,
},
["Dampfdruck entfesseln"] = {
463949,
},
["Teilweise geschrumpft"] = {
463950,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Feuerklumpen"] = {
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
["Buh"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Dem Ruf folgen"] = {
463984,
1232933,
1290448,
},
["Ungenehmigte Programmanpassung"] = {
463988,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Verteilter Angriff"] = {
463992,
464030,
},
["Fallen gelassenes Paket"] = {
463994,
464712,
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
["V.O.G.E.L.-Beobachtung"] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Scan läuft"] = {
464034,
464042,
},
["Fragmentierte Zeit"] = {
464041,
464115,
},
["Abschlusszauber für \"Die schönen Dinge im Leben\""] = {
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
["Stich von Rubenstein"] = {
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
["Würstchen werfen"] = {
464082,
},
["Burger werfen"] = {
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
["Joel Heißrakete helfen"] = {
464104,
},
["Cole Heißrakete helfen"] = {
464105,
},
["Relikt der Kristallverbindungen"] = {
464106,
},
["<DNT> Cancel Auras"] = {
464107,
},
["Sande der Macht"] = {
464111,
464118,
},
["Portal zu den Dracheninseln"] = {
464117,
464137,
},
["Lärmbelastung"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Kiefersplosion"] = {
464140,
465114,
469452,
},
["Opalgrube beim Akzeptieren"] = {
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
["RP Chat Bubble on Lufsela"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["Paktschatzkartenbündel"] = {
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
["Phasenfalle auslösen"] = {
464217,
464221,
},
["Ray Gun Explodes Knockbback (DNT)"] = {
464219,
},
["Dunkles Herz"] = {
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
["Erhitzter Abfall"] = {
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
["Raketenbohrer"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["Stechpuppier"] = {
464273,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["Maulwurfross"] = {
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
["Explosion des Waffenvorrats"] = {
464294,
},
["Arsenal: Wappen des Königreichs"] = {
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
["Schleim getjostet"] = {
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
["Machtwort: Erholung"] = {
464344,
},
["Portale in die Feuerlande öffnen"] = {
464372,
},
["Brennenden Geist beschwören"] = {
464373,
464374,
465000,
470486,
470487,
},
["Flammenwandler beschwören"] = {
464377,
464378,
},
["Feuerteufel beschwören"] = {
464380,
464381,
470247,
},
["Explosiver Treffer"] = {
464382,
464918,
1215025,
1215026,
1215042,
},
["Flammendes Schrapnell"] = {
464392,
},
["Feuereruptionsgranate"] = {
464394,
467415,
},
["Elektromagnetische Sortierung"] = {
464399,
464559,
464589,
465453,
},
["[DNT] Durability Checker"] = {
464400,
},
["Flamme des Hüters"] = {
464417,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Gebietende Aura"] = {
464425,
464426,
},
["Schusslinie"] = {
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
["Bär der harmonischen Grüße"] = {
464443,
},
["Kleiner Abfallhaufen"] = {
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
["Geschoss außerhalb der Grenzen"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["Flammensymbol"] = {
464475,
472308,
472812,
},
["Schocksymbol"] = {
464476,
464554,
472095,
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
["Münzensymbol"] = {
464482,
472309,
472811,
},
["Fließband bestücken"] = {
464483,
},
["Bombensymbol"] = {
464484,
472310,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["Gerinnende Trägheit"] = {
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
["Speichel entziehen"] = {
464523,
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["Schwelende Aura"] = {
464532,
},
["Die Generalsstandarte"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Herausforderung zum Übungskampf"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Portal zur Insel Mechagon"] = {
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
["Sieg im Übungskampf"] = {
464544,
},
["Portal nach Maldraxxus"] = {
464547,
1215143,
},
["Negationssymbol"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Ray Gun Explodes Visual (DNT)"] = {
464551,
},
["Schockierendes Ableben"] = {
464552,
},
["Scatter Items Visual Spanner (DNT)"] = {
464553,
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
["Striegeln"] = {
464561,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["Die Toten befehligen"] = {
464563,
464564,
464565,
464566,
464567,
464568,
464569,
},
["Zehenschlitzen"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Büchsenschuss"] = {
464581,
},
["Unzuverlässiger Goblinwellenschredder"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Schallwolke"] = {
464584,
1213817,
},
["Spotlight Small [DNT]"] = {
464585,
},
["[DNT] Echoes Visible Aura"] = {
464596,
},
["[DNT] Cancel: Echoes Visible Aura"] = {
464598,
},
["[DNT]Complete Tracking Quest"] = {
464599,
},
["Lanzenansturm"] = {
464600,
},
["Grogbombe"] = {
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
["Notiz geworfen"] = {
464632,
},
["Spirituelles Räucherwerk"] = {
464634,
},
["Messer geworfen"] = {
464635,
},
["Siechendes Gift"] = {
464643,
464646,
},
["Kraftvoller Hydrostrahl"] = {
464647,
},
["Drehende Walzen"] = {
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
["Dramatisch innehalten"] = {
464649,
},
["Fortsetzen"] = {
464652,
1285473,
},
["Flammenwalzen"] = {
464660,
},
["Wutentbrannter Götze"] = {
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
["Schockwalzen"] = {
464668,
},
["Münzenwalzen"] = {
464670,
},
["Bombenwalzen"] = {
464671,
},
["Herausforderndes Quieken"] = {
464672,
},
["Negationswalzen"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Wutwalzen"] = {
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
["Aufräumeskorte"] = {
464691,
},
["Goldmarke"] = {
464698,
},
["Golems inaktiv"] = {
464699,
},
["Heißluftballon"] = {
464704,
464706,
},
["Goldene Eintrittskarte"] = {
464705,
},
["Walzen zurücksetzen"] = {
464707,
},
["Segelgeschwader"] = {
464708,
},
["Brutaler Kopfstoß"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["Zocknudel"] = {
464721,
},
["Skedgit Glutfransen"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["Geschärfte Stacheln"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Walzen starten"] = {
464742,
},
["Skorbutschlitzen"] = {
464744,
},
["Walzen entfernen"] = {
464745,
},
["Schaufelziehen"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Zocknudels langsamer Fall"] = {
464752,
468262,
},
["Besatzung zusammenrufen"] = {
464753,
},
["Geschwader - Inaktiv"] = {
464754,
},
["Geschwader - Aktiviert"] = {
464755,
},
["Unheilvolles Gebrüll"] = {
464757,
},
["Flügelmann"] = {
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
["Zorn der Feuerlande"] = {
464769,
468304,
470493,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["Portalanker beschwören"] = {
464771,
464812,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["Portal in die Feuerlande öffnen"] = {
464775,
},
["Cyrces Reif verstärken"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Verweilender Niederschlag"] = {
464799,
464800,
},
["Todesstoß geschehen lassen"] = {
464807,
464813,
},
["Kiem'el"] = {
464808,
},
["Todesstoß versetzen"] = {
464811,
464952,
464979,
468504,
468596,
},
["Goldmines Fluchtgefährt"] = {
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
["Beuteradar"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["Skarmorak besiegt"] = {
464824,
},
["Großer Abfallhaufen"] = {
464826,
466006,
},
["I.N.G.A. besiegt"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Polierter Gallykies"] = {
464833,
},
["Rostiger Gallykies"] = {
464834,
},
["Vergoldeter Gallykies"] = {
464835,
},
["Geölter Gallykies"] = {
464836,
},
["Blutiger Gallykies"] = {
464837,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Reiter der Düsternisverschmolzenen"] = {
464843,
464845,
1219508,
1219509,
},
["Verfolgermech der Düsternisverschmolzenen"] = {
464844,
464846,
},
["Nach hinten blicken"] = {
464848,
},
["Nach vorn blicken"] = {
464849,
470961,
470962,
},
["Eingegraben"] = {
464851,
1213885,
1285935,
},
["Abfallhaufen"] = {
464853,
464854,
464856,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Weggeworfene Gewalt-o-Bombe"] = {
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
["Bluterfüllter Herzdurchbohrer"] = {
464870,
464871,
},
["Bombenwerk"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Neuralvergrößerer"] = {
464886,
},
["Netzwall"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Schemenborn"] = {
464927,
},
["Schattenhafter Schlag"] = {
464928,
},
["Ermächtigungsstrom"] = {
464934,
},
["Einsatzbereit"] = {
464940,
1294741,
},
["Kristalline Verschiebung"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Gunst ersuchen"] = {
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
["Miasmastrom"] = {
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
["Boshafte Flut"] = {
464984,
},
["Übermitteln"] = {
464985,
464986,
},
["Verzerrungsimpuls"] = {
464990,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["Dokumentieren"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["Dokumentarkamera"] = {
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
["Explosiver Blick"] = {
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
["Zeterndes Brüllen"] = {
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
["Die Gelddruckerei"] = {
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
["Xal'ataths Handel: Verschlingen"] = {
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
["Es ihm zeigen"] = {
465055,
465058,
},
["Magmaknall"] = {
465065,
465067,
465068,
465321,
},
["Eisenbrandmal"] = {
465070,
},
["Zerreißender Hieb"] = {
465071,
465102,
},
["Magmaguss"] = {
465072,
465073,
465074,
465329,
},
["Kaiserliche Wache rufen"] = {
465077,
465078,
465556,
465558,
},
["Botschafter des Schattenhammers rufen"] = {
465079,
465081,
465126,
},
["Brandwachenzerstörer beschwören"] = {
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
["Ratte am Spieß"] = {
465125,
},
["Verbündetes Volk: Irdene"] = {
465129,
},
["Feurige Welle"] = {
465130,
465446,
465466,
465467,
470223,
470301,
471694,
1222312,
},
["Ratte am LANGEN Spieß"] = {
465133,
},
["Rissessenz"] = {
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
["Platziert Köder..."] = {
465148,
},
["Schrumpfgerättreffer"] = {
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
["Schrumpfgerät werfen"] = {
465153,
465154,
470319,
470320,
1221354,
1221355,
},
["Münze und Bombe"] = {
465156,
465158,
},
["Flamme und Bombe"] = {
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
["Einarmiger Bandit"] = {
465163,
},
["Dickes Ende"] = {
465165,
465167,
466203,
1214182,
1214183,
},
["Schreckliche Schläge"] = {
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
["Goblingravigewehr"] = {
465170,
465171,
},
["Sengende Darbietung"] = {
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
["Blutfessel"] = {
465190,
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
["Avatar von Ragnaros"] = {
465209,
},
["Bitte an den Feuerlord"] = {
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
["Bummkugeln"] = {
465219,
466225,
1219493,
},
["Gunst der Mutigen"] = {
465222,
},
["Blutzehnt"] = {
465223,
1305444,
1306199,
1306200,
1306201,
1306305,
1306317,
1306727,
},
["Gefäßriss"] = {
465228,
},
["Überschall-o-Knall"] = {
465232,
},
["Goldgeschmückter Händlerbrutosaurus"] = {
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
["Gravitationsmassifizierung"] = {
465245,
465291,
465293,
},
["Zauber umkehren: Transportmittel benutzen"] = {
465246,
},
["Bein zerfetzen"] = {
465247,
},
["Blutige Verjüngung"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Monte Gazlowe Bericht erstatten"] = {
465254,
},
["Stellt Euch Rosenknospe vor"] = {
465255,
465409,
468194,
468202,
1223616,
},
["Fundament 1 - Erschaffungsaura"] = {
465256,
},
["Daten einstellen"] = {
465259,
465260,
467726,
467727,
467728,
467729,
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
["Fleisch durchlöchern"] = {
465261,
465370,
},
["Herzschuss"] = {
465271,
},
["Ver-dammtes Wasser"] = {
465279,
468261,
468975,
},
["Ballwurfschatten"] = {
465281,
},
["Schmuggelware durchsuchen"] = {
465282,
},
["Ballziel"] = {
465285,
},
["Ziel beschwören"] = {
465286,
},
["[DNT] Summon Crab"] = {
465288,
},
["Fang!"] = {
465297,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["Bräusteins Siegel präsentieren"] = {
465303,
},
["Nullziel beschwören"] = {
465307,
},
["Mit Betrug zum Gewinn!"] = {
465309,
},
["Leibwachenschutz"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["Spielt Ball"] = {
465312,
473391,
1217088,
},
["Heiß, heißer, am heißesten"] = {
465322,
465325,
465388,
465457,
},
["Tollwütiger Ansturm"] = {
465328,
471442,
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
["Animasauger"] = {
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
["Blutender Niedergang"] = {
465343,
1310571,
},
["[DNT] Jump Up"] = {
465345,
},
["Sortiert"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["Im Wiederbelebungspunkt"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["Täglicher Messwert"] = {
465357,
},
["Einstimmen"] = {
465360,
468644,
},
["[DNT] Attune Credit"] = {
465361,
},
["[DNT] Empower Credit"] = {
465364,
},
["Heuschreckenfluch"] = {
465369,
465373,
466164,
466166,
466181,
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
["Reshiibänder"] = {
465386,
},
["Streugeschosse"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["Kristallschwäche"] = {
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
["Wegwerfen"] = {
465406,
},
["Schnellbauweise"] = {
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
["Ziegel werfen"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["Schießt auf mich"] = {
465429,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["Verbundene Maschinen"] = {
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
["Ultimative Rüstung Mk. II"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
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
["Müll schaufeln"] = {
465460,
465465,
},
["SCHROTT gestartet"] = {
465473,
},
["Wertgegenstand zurückgeben"] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Hundemeister Tod"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
466645,
},
["[DNT] Riding the Bike"] = {
465480,
},
["[DNT] Bubbles Jump"] = {
465486,
},
["Blubbischmettern"] = {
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
["Paparazzikamera"] = {
465500,
},
["Dokumentationskamera"] = {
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
["Arsenal: Goldene Wappen des Königreichs"] = {
465518,
},
["Putter"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["Putter bereithalten"] = {
465523,
},
["Konzentriertes Zusehen"] = {
465524,
},
["Caddie-Kiste"] = {
465527,
},
["Schädlicher Regen"] = {
465529,
465530,
465531,
},
["Kristalldeutung"] = {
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
["Papierkram erledigen"] = {
465543,
},
["Einlochen"] = {
465554,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["Zur Schauderhöhle beitragen"] = {
465565,
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Zum Abfluss beitragen"] = {
465572,
465669,
},
["Zum Versunkenen Hort beitragen"] = {
465574,
465671,
},
["Mod Scale 30%"] = {
465575,
},
["Verstreute Auszahlung"] = {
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
["Explosiver Volltreffer"] = {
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
["Batterieentladung"] = {
465599,
465602,
465603,
1214538,
1216607,
1216610,
1216611,
1216612,
},
["Batterieblitz"] = {
465604,
},
["Angerollt!"] = {
465611,
},
["Destroy Item [DNT]"] = {
465613,
},
["Schlingenschuss"] = {
465615,
1218635,
},
["Bronzedrachenfeiertitel: Wanderer/-in der Grizzlyhügel"] = {
465629,
},
["Bronzedrachenfeiertitel: Überlebende/r der Pestländer"] = {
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
["Umherschweben"] = {
465638,
},
["Blizzard-Bling"] = {
465642,
},
["Jubiläumsballons"] = {
465643,
},
["Hellblauer Ballon"] = {
465644,
},
["Dunkelblauer Ballon"] = {
465645,
},
["Goldballon"] = {
465646,
},
["Buch"] = {
465654,
},
["[ETS] Szene starten"] = {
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
["Funkenhieb"] = {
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
["Unangekündigte Inspektion"] = {
465680,
465681,
465682,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["Herausforderungsmodus - Regelmäßigen Affix deaktivieren"] = {
465692,
},
["Dracthyraufseher - Erschaffungsaura"] = {
465695,
},
["Erfassungsgerät"] = {
465697,
471229,
471338,
},
["Dracthyrfilm"] = {
465698,
},
["Appell des Aases"] = {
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
["Elende Hyäne beschwören"] = {
465711,
},
["Leichenvogel beschwören"] = {
465712,
},
["Wattleistung"] = {
465713,
},
["Testring"] = {
465714,
},
["Betäubender Ausbruch"] = {
465715,
465772,
465773,
},
["Grässlicher Schrei"] = {
465718,
},
["Segen des Wasserwandelns"] = {
465722,
},
["Misstöne"] = {
465723,
},
["Ketten der Folter"] = {
465724,
},
["Unerschütterliches Brüllen"] = {
465740,
465749,
},
["Müllhalde"] = {
465741,
465743,
},
["Dumpfe Gewalt-o-plosion"] = {
465747,
},
["Robbenhieb"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["Stasis-Dracthyr - Erschaffungsaura"] = {
465756,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["Spielmanipulation!"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Sengende Dämpfe"] = {
465763,
},
["Wartungszyklus"] = {
465765,
},
["Rollende Kohle"] = {
465767,
465770,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Krabbentanz"] = {
465771,
},
["Überbrückungssequenz"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Spielautomat"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Mampfender Kiefer"] = {
465796,
},
["Rückkehrziel abschließen"] = {
465800,
},
["Klippenspannergift"] = {
465804,
},
["Magie zerstören"] = {
465805,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["Mütterliche Wut"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Lethargisches Toxin"] = {
465813,
},
["Sensenspalter"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Aufbruch der Furchtloser Funke"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["Kreuzfeuer"] = {
465822,
465824,
465826,
},
["Heiße Walzen"] = {
465823,
465825,
},
["Blut verzerren"] = {
465827,
465830,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["Schweinische Hartnäckigkeit"] = {
465832,
},
["Kolossaler Zusammenstoß"] = {
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470032,
470034,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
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
["Krabbi"] = {
465844,
465845,
},
["[ARS] Szene starten"] = {
465846,
},
["Bombenhülse"] = {
465847,
466007,
1219588,
1219627,
1219628,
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
["\"Dogg-Saron\"-Kostüm"] = {
465854,
},
["Blut vereinigen"] = {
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
["Arathikanone"] = {
465869,
},
["Ätzende Spucke"] = {
465870,
},
["Blutbatzen"] = {
465871,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Die Astralen beginnen"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Flamme des Arathiunterhalters"] = {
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
["Brennende Bö"] = {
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
["Gravischlick"] = {
465917,
},
["Bedrohlicher böser Batzen Bomben"] = {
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
["Gravigriff"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["Flammender Aufwind"] = {
465954,
465956,
466556,
466559,
},
["Entfachte Funken"] = {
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
["Batterien laden"] = {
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
["Turboblitz"] = {
465978,
465980,
465982,
466088,
466121,
1219724,
},
["Glückszahl-7-Walzen"] = {
465983,
},
["Umweltfreundlich"] = {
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
["Purpurn gepanzerter Knurrer"] = {
465999,
},
["Unrator der Düsternisverschmolzenen"] = {
466000,
},
["Knochenzermalmer der Schwarzmeer AG"] = {
466001,
},
["Violett gepanzerter Knurrer"] = {
466002,
},
["[DNT] Trigger Radius"] = {
466008,
},
["Leuchtendo der Lodernde"] = {
466011,
},
["Donnertrommelfehlzündung"] = {
466012,
},
["Ockerfarbene Zustellungsrakete"] = {
466013,
},
["Liefermodul des Dampfdruckkartells"] = {
466014,
},
["Oberskimmer Spezial"] = {
466016,
},
["Innovationsermittler"] = {
466017,
},
["Verwüster der Düsternisverschmolzenen"] = {
466018,
},
["Schwarzmeerschredder Deluxe Mk. 2"] = {
466019,
},
["Personalisierter Goblinverschrotter"] = {
466020,
},
["Violetter Goblinschredder"] = {
466021,
},
["Ko-ordinator der Venture Company"] = {
466022,
},
["Anlagenbefürworter"] = {
466023,
},
["Bombardierer des Bilgewasserkartells"] = {
466024,
},
["Margenmanipulator"] = {
466025,
},
["Geborgene Flugmaschine des Goblingeldsacks"] = {
466026,
},
["Spionagedrohne der Düsternisverschmolzenen"] = {
466027,
},
["Supergrüne Flugmaschine"] = {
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
["Respekt für das Theater"] = {
466035,
},
["Atem des untoten Hunds"] = {
466043,
},
["Leichenfeuer"] = {
466044,
466045,
},
["Konzentrierter Sog"] = {
466050,
},
["Brann Bronzebart"] = {
466052,
},
["Roboter"] = {
466053,
},
["Void Excursion [DNT]"] = {
466055,
},
["Gravitationsverschiebung"] = {
466056,
},
["Leerenglas beschwören"] = {
466059,
},
["Todesfeuerexplosion"] = {
466060,
},
["X-trem-Feuerwerfer"] = {
466067,
466068,
466069,
471703,
},
["Schleimhut"] = {
466070,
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
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Play with Dog (Hufton)"] = {
466099,
},
["Moschusansturm"] = {
466101,
466102,
},
["Kirschbombe"] = {
466110,
466112,
466119,
466180,
},
["Rotjetonabwehr"] = {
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
["Lieferung tragen"] = {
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
["Gobtrotter des Tiefenforschers"] = {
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
["Lehrensucher Cho eine Frage stellen"] = {
466138,
},
["Teufelsfledermaus des geachteten Gladiators"] = {
466144,
},
["Boshafter Zitteraal"] = {
466145,
466146,
},
["Bedrohlichster bösester Bombenbeschuss"] = {
466151,
1218546,
1218550,
1218554,
1218556,
},
["Böses außerplanmäßiges Bumm"] = {
466153,
},
["Explosionsverbrennung"] = {
466154,
},
["Pionierpäckchen"] = {
466155,
466158,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Restenergie des Kristalls"] = {
466160,
},
["700-kg-\"Blindgänger\""] = {
466165,
466185,
466204,
466248,
466251,
468190,
468200,
},
["Blaujetonabwehr"] = {
466167,
466168,
466174,
466205,
466284,
466285,
466288,
},
["Goldjetonabwehr"] = {
466170,
466171,
466176,
466209,
466238,
},
["Violettjetonabwehr"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Blauduh"] = {
466179,
},
["Beulenfluch"] = {
466182,
466186,
466187,
466191,
},
["Donnerboxhieb"] = {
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
["Leerenessenz kanalisieren"] = {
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
["Choice Menu [DNT]"] = {
466226,
},
["Lochflagge"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Teletransfer"] = {
466235,
1218418,
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Müllsammlung"] = {
466239,
466244,
470445,
470446,
},
["Grau"] = {
466241,
},
["Fokussierte Detonation"] = {
466246,
1217291,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Rückstoß 499"] = {
466260,
},
["Dunkeleisenbomben"] = {
466265,
},
["[DNT][DNT] Rain"] = {
466271,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["Kraftvoll schlagen"] = {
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
["Zur Geschichte zurückkehren"] = {
466325,
},
["Elektrifiziertes Schloss"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Zickzacker"] = {
466338,
},
["Streuschlagkanister"] = {
466340,
466345,
466419,
471603,
1213156,
},
["Verschmolzene Kanister"] = {
466341,
466344,
466489,
466577,
},
["Tick-tack-Kanister"] = {
466342,
466578,
466580,
466581,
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
["Strahlende Präsenz"] = {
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
["Moment des Zwielichts"] = {
466371,
},
["Oberhaupt"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Nach dem Rechten sehen"] = {
466378,
466433,
},
["Vulkangestein"] = {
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
["Portal nach K'aresh"] = {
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
["Satt und inspiriert"] = {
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
["Ephemere Stasis"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Instabile Rakete"] = {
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
["Gestankswolke"] = {
466429,
},
["Schwarzblutbiss"] = {
466432,
},
["Schloss überbrückt"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Oberhaupt: Mug"] = {
466459,
},
["Oberhaupt: Zee"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Instabiler Raketenrucksack"] = {
466464,
},
["Frostsprengerstiefel"] = {
466470,
466476,
1221079,
1223236,
1232971,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["Frostsprengerspeer"] = {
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
["Geschmolzene Hand"] = {
466492,
466493,
},
["Hydrakälte"] = {
466495,
},
["[ph] Detonate Bomb"] = {
466497,
},
["Schattenwort: Nemesis"] = {
466502,
466504,
470604,
},
["Defibrillatoren"] = {
466506,
},
["Feuerbombe detonieren lassen"] = {
466507,
},
["Sturmzornfingerpistole"] = {
466508,
466509,
467253,
470245,
1221302,
1223254,
1225931,
1225933,
},
["Sturmzornwolke"] = {
466515,
466516,
466517,
468052,
471023,
471031,
},
["Flüssiggoldschlagring"] = {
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
["Metallblech"] = {
466524,
},
["Rummel um die Band"] = {
466527,
466534,
1218082,
1218083,
},
["Inspirierter Champion"] = {
466529,
},
["Goblinlenkrakete"] = {
466532,
467379,
467380,
467381,
467418,
468817,
1216188,
},
["Instabile Kriecherminen"] = {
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
["Ich bin ein Gnom"] = {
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
["Mit den Armen fuchteln"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["Miniverdammnis"] = {
466575,
},
["Mini-Kaz"] = {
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
["Elektroblitz"] = {
466588,
},
["Explosivmunitionsentsorgung"] = {
466590,
466591,
466592,
},
["[DNT] All Complete"] = {
466598,
},
["Leerenlaser"] = {
466602,
},
["[ph] Void Triple Laser Line"] = {
466605,
},
["Wird aktiviert..."] = {
466614,
466894,
466912,
},
["Schutzpanzerung"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["Teleport ins Arathihochland"] = {
466618,
1260320,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Schreddertreibstoff"] = {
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
["Strolchs Boxenpfeife"] = {
466646,
},
["RP-Sprechblase über Arathihandwerker"] = {
466648,
},
["Teleport: Tanaris"] = {
466651,
},
["Boxenbot Ritzelfix"] = {
466652,
},
["Treibstoff knapp"] = {
466654,
},
["Treibstoff leer"] = {
466656,
},
["Leerenraketenbeschuss"] = {
466657,
466659,
466660,
466661,
},
["[Do not Use][DNT]PH.Cone"] = {
466667,
466702,
466714,
467733,
469669,
},
["Schrottfeld 9001"] = {
466671,
},
["Schrottfeldvortex"] = {
466673,
},
["Portal ins Sturmsangtal"] = {
466678,
},
["Kartenhaus"] = {
466680,
466681,
},
["Rennzeiten: Raketenrennen"] = {
466683,
},
["Rennzeiten: Haldenhüpfer"] = {
466684,
},
["Rennzeiten: Schrottladenchance"] = {
466685,
},
["Rennzeiten: Tellerwäschertriumph"] = {
466686,
},
["Chrombustionsbombenanzug"] = {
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
["Echo laden"] = {
466700,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Jetpack zum Exotenmarkt"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["Alter Gott"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["Totem des Wachens"] = {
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
["Durchbruch!"] = {
466722,
468026,
470405,
1221231,
},
["Mülltauchen"] = {
466725,
466737,
466742,
466743,
470986,
470988,
470989,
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
["Pfad des Auserwählten"] = {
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
["Schrottplatzschmettern"] = {
466750,
},
["Wärme ablassen"] = {
466751,
466752,
1216775,
1228032,
},
["Höhleneingang zerschmettern"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Goblinrettung"] = {
466758,
},
["Betastart"] = {
466765,
},
["Ensemble: Mitternächtliche Kopfbedeckung des Streuners"] = {
466766,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Roter Casinojeton"] = {
466768,
466770,
},
["Kommunikatorin Ve'nari"] = {
466769,
466817,
467242,
467243,
},
["RP-Sprechblase über Angorla"] = {
466773,
},
["Ensemble: Azurblaue Kopfbedeckung des Streuners"] = {
466775,
},
["Ensemble: Sepiafarbene Kopfbedeckung des Streuners"] = {
466776,
},
["Ensemble: Grasgrüne Kopfbedeckung des Streuners"] = {
466777,
},
["Ensemble: Bewölkte Kopfbedeckung des Streuners"] = {
466778,
},
["Ensemble: Dunkle Kopfbedeckung des Streuners"] = {
466779,
},
["Ensemble: Tarnfarbene Kopfbedeckung des Streuners"] = {
466781,
},
["Ensemble: Ziegelrote Kopfbedeckung des Streuners"] = {
466782,
},
["Ensemble: Lebhafte Kopfbedeckung des Streuners"] = {
466783,
},
["Ensemble: Verblasste Kopfbedeckung des Streuners"] = {
466784,
},
["Ensemble: Eisblaue Kopfbedeckung des Streuners"] = {
466785,
},
["Ensemble: Pinke Kopfbedeckung des Streuners"] = {
466786,
},
["Ensemble: Karottenrote Kopfbedeckung des Streuners"] = {
466787,
},
["Blauer Casinojeton"] = {
466788,
466795,
},
["Ensemble: Rosige Kopfbedeckung des Streuners"] = {
466789,
},
["Ensemble: Pflaumenblaue Kopfbedeckung des Streuners"] = {
466790,
},
["Ensemble: Purpurrote Kopfbedeckung des Streuners"] = {
466791,
},
["Ensemble: Violette Kopfbedeckung des Streuners"] = {
466792,
},
["Ensemble: Aquatische Kopfbedeckung des Streuners"] = {
466793,
},
["Ensemble: Schneeweiße Kopfbedeckung des Streuners"] = {
466796,
},
["Ensemble: Sonnengelbe Kopfbedeckung des Streuners"] = {
466797,
},
["Violetter Casinojeton"] = {
466798,
466801,
},
["Goldener Casinojeton"] = {
466803,
466805,
},
["Chaosgeschmiedeter Greif"] = {
466811,
},
["Chaosgeschmiedeter Hippogryph"] = {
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
["Experimentelle Phiolen"] = {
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
["Schockbeschuss"] = {
466834,
466955,
},
["Machtschmettern"] = {
466835,
466836,
466837,
472215,
},
["Chaosgeschmiedete Unheilschwinge"] = {
466838,
},
["Chaosgeschmiedeter Windreiter"] = {
466845,
},
["Räumtrupp"] = {
466849,
},
["Plumpsen"] = {
466852,
466856,
},
["Ich bin in der Band!"] = {
466854,
},
["Licht!"] = {
466855,
474164,
474173,
474177,
474178,
},
["Kaltblütiges Kalkül"] = {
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
["Widerhallender Gesang"] = {
466866,
},
["Vogelspezialisierung"] = {
466867,
},
["Mal des Spähers"] = {
466872,
471429,
1215057,
1219616,
1223759,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Aszendenz"] = {
466873,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Leerengebunden"] = {
466874,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Vergessen"] = {
466875,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Verschlingen"] = {
466876,
},
["Schlüsselsteinaffix hinzufügen: Xal'ataths List"] = {
466877,
},
["Meeresböe"] = {
466878,
466893,
},
["Schlüsselsteinaffix hinzufügen: Tücke des Herausforderers"] = {
466879,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Schwarzblutstrom"] = {
466889,
467031,
},
["Mehr Trianglocke"] = {
466897,
},
["Hintergrundsänger"] = {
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
["Roadieoperationen"] = {
466900,
},
["Schrei des Hetzers"] = {
466904,
},
["Schwindender Wirklichkeitsbezug"] = {
466905,
},
["Aufputschmittel"] = {
466908,
466929,
},
["KEINE ZUGABEN"] = {
466911,
466915,
470469,
},
["Auge des Runenmagiers"] = {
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
["N.U.K.U.L.A.R.-Bombe"] = {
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
["Erneuter Versuch"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["[GTS] Szene starten"] = {
466936,
},
["Notfallteleporter"] = {
466946,
},
["Aussteigen!"] = {
466949,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Egoüberprüfung"] = {
466956,
466958,
467011,
1222542,
1223995,
1225926,
},
["Defekter Schocker"] = {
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
["Goldschlagring"] = {
466976,
},
["RP-Sprechblase über Goblinhandwerker"] = {
466988,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Schlickimpuls"] = {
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
["Leerengesogen"] = {
467007,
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
["Kaja'Cola-Träger"] = {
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
["Goblomagnetische Hüpfgranate"] = {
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
["Einschlagsumwandlungsmatrix"] = {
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
["Eierfeuer"] = {
467032,
},
["B3U13RÄUB-R"] = {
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
["Rückentwickelte Goblintodesbombe"] = {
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
["Absurd großer Magnet"] = {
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
["Raketenausrüstung mit Biotreibstoff"] = {
467036,
1214882,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Angeklopfter Erweiterungschip"] = {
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
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Müll tragen (Goblin)"] = {
467043,
},
["Schlickpfütze"] = {
467046,
467051,
},
["Großer Panzerschutz"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Geprüftes Ego"] = {
467064,
1220835,
},
["Riffzorn"] = {
467065,
},
["Kristall auslaugen"] = {
467069,
},
["Letzte Glut"] = {
467070,
},
["Transport zum Hof"] = {
467071,
467072,
467074,
471039,
},
["Goblinluftschiff: Rumpffarbe 1 - Grün"] = {
467076,
},
["Ve'nari-Paketlieferung"] = {
467078,
},
["Goblinluftschiff: Oben 1 - Ballon"] = {
467080,
},
["Goblinluftschiff: Front 1 - Harpune"] = {
467081,
},
["Goblinluftschiff: Heck 1 - Rohre"] = {
467082,
},
["Goblinluftschiff: Flügel 1 - Flammenwerfer"] = {
467083,
},
["Kriegsmeutengebundene Schlachtausrüstung des Veteranen"] = {
467089,
1224320,
},
["Die Schwankende Spanne"] = {
467091,
},
["Kriegsmeutenlagerplatz - Nachtsturzsanktum"] = {
467092,
},
["Beständige Spannung"] = {
467094,
467128,
1216966,
1217120,
1217122,
1217126,
1219022,
},
["Kristall reparieren"] = {
467095,
},
["Tiefenbot 7001"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["In Ring sockeln"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["Aus Ring lösen"] = {
467115,
},
["Alaenras Wächter"] = {
467118,
467119,
},
["Ewigkeitschemikalien"] = {
467121,
467124,
467138,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["Gesichtsloser"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["Bronzedrachenfeiertitel: Enthusiast von Classic"] = {
467151,
},
["Bronzedrachenfeiertitel: Enthusiast der Scherbenwelt"] = {
467152,
},
["Bronzedrachenfeiertitel: Enthusiast von Nordend"] = {
467153,
},
["Bronzedrachenfeiertitel: Enthusiast des Kataklysmus"] = {
467154,
},
["Bronzedrachenfeiertitel: Enthusiast von Pandaria"] = {
467155,
},
["Bronzedrachenfeiertitel: Enthusiast von Draenor"] = {
467156,
},
["Bronzedrachenfeiertitel: Enthusiast der Verheerten Inseln"] = {
467157,
},
["Bronzedrachenfeiertitel: Enthusiast von Zandalar"] = {
467158,
},
["Bronzedrachenfeiertitel: Enthusiast von Kul Tiras"] = {
467159,
},
["Bronzedrachenfeiertitel: Enthusiast der Schattenlande"] = {
467160,
},
["Bronzedrachenfeiertitel: Enthusiast der Dracheninseln"] = {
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
["Knochentrommlerbeschuss"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467174,
467175,
},
["Flaschendienst"] = {
467178,
467179,
467180,
},
["Überbrückungsfehlschlag"] = {
467185,
},
["Versuch der Überbrückung"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["Ein Ei?"] = {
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
["Goldener Tropfen"] = {
467202,
},
["Geschmolzene Herrschaft"] = {
467210,
467212,
467213,
467215,
},
["Flink wie die Jagd"] = {
467222,
1215315,
1215316,
},
["Reines Gold"] = {
467225,
},
["In Glas setzen"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Würfelglück"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Durchlöcherte Dunkelheit"] = {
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
["Killerrabatt"] = {
467246,
467247,
},
["Siegel des Zauberbrechers"] = {
467248,
},
["Herr Muntermacher"] = {
467250,
467251,
474743,
474753,
},
["Schleimbedeckt!"] = {
467252,
},
["[DNT] Cosmetic Fel Transform"] = {
467254,
},
["Sanity Decrease (DNT)"] = {
467256,
467257,
467258,
},
["Schwindenden Wirklichkeitsbezug abbrechen"] = {
467261,
},
["Wahnsinn verringern"] = {
467262,
},
["Wahnsinnsausbruch"] = {
467272,
},
["Explosiver Sieg"] = {
467285,
467292,
},
["Experimenteller Flugsack"] = {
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
["Verwendet die Erfindung!"] = {
467300,
},
["Spektralbeschwörung"] = {
467302,
467313,
},
["Aufgesprengt!"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Tritt des aufziehenden Windes"] = {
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
["Füttert die Königin"] = {
467314,
},
["[DNT] Debug - Blaring Drop"] = {
467315,
},
["Jadeermächtigung"] = {
467316,
467317,
},
["Körperlose Rückkopplung"] = {
467319,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["Geisterhaftes Gebrechen"] = {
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
["Kanister"] = {
467371,
467372,
1213585,
1217284,
1217285,
1230346,
1281743,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Leerenköder platzieren"] = {
467384,
},
["Werkzeugkasten der Irdenen"] = {
467392,
},
["Leerenbossexplosion"] = {
467393,
},
["Gob-Gleiter"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Zwingende Verbannung"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Signal zurückverfolgen"] = {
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
["Gefangener Pirscher"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["Kriecherlasso: Interaktionszauber"] = {
467429,
},
["[DNT] Abandoned"] = {
467435,
},
["Wieder eine glückliche Landung"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["Zementschuhe"] = {
467441,
1219399,
1219400,
},
["Cholos"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["Feuerringe"] = {
467458,
467463,
467464,
},
["Tiefenbot 7001 rufen"] = {
467465,
467470,
},
["Meister Lock-und-Stock"] = {
467469,
467485,
1215637,
},
["Arathikristallkasten"] = {
467490,
},
["Präzisionssprengung"] = {
467492,
},
["Hochdruck-Rrreinigung"] = {
467496,
467618,
1220433,
},
["Massenvernichtung"] = {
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
["Schallschmettern"] = {
467501,
467510,
467560,
467564,
467565,
},
["N.U.K.U.L.A.R.-Zielmarkierer"] = {
467516,
471518,
},
["Dröhnender Absturz"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["Pfad der Wasserwerke"] = {
467546,
},
["Pfad der Azeritveredelung"] = {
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
["Widerwärtige Wolke"] = {
467574,
467576,
},
["11.0.7 Zone der Leere - Spielercharaktersteuerung - Zügel ergreifen"] = {
467579,
},
["Instabiler Leerensplitter"] = {
467585,
467587,
},
["Bereit zum Sprung"] = {
467589,
467593,
},
["Die Elfen beginnen"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["Leerensplitterdetonation"] = {
467594,
},
["Zombiestampfer"] = {
467596,
467597,
},
["Schattenschmiedefackel"] = {
467601,
467607,
467622,
},
["Schallkanone"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["Gedankenbarriere"] = {
467616,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["Bereit zum Zerfetzen"] = {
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
["Äthervision"] = {
467633,
467634,
467636,
},
["Verdoppeln"] = {
467635,
1216565,
1216569,
},
["Infizierter Stachel"] = {
467637,
467638,
467641,
},
["Grässliches Heulen"] = {
467639,
},
["Schattenschmiedekohlenpfanne"] = {
467640,
467643,
467645,
467649,
469950,
},
["Die Glocke schlägt"] = {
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
["Warnender Rückstoß"] = {
467662,
},
["Warnung des Sammlers"] = {
467664,
},
["Anschwellende Flut"] = {
467665,
},
["Ensemble: Stoffrüstung des blutroten Aspiranten"] = {
467668,
},
["Ensemble: Lederrüstung des blutroten Aspiranten"] = {
467669,
},
["Ensemble: Kettenrüstung des blutroten Aspiranten"] = {
467670,
},
["Ensemble: Plattenrüstung des blutroten Aspiranten"] = {
467671,
},
["Ensemble: Todesritterrüstung des blutroten Gladiators"] = {
467672,
},
["Ensemble: Dämonenjägerrüstung des blutroten Gladiators"] = {
467673,
},
["Ensemble: Druidenrüstung des blutroten Gladiators"] = {
467674,
},
["Ensemble: Ruferrüstung des blutroten Gladiators"] = {
467675,
},
["Ensemble: Jägerrüstung des blutroten Gladiators"] = {
467676,
},
["Ensemble: Magierrüstung des blutroten Gladiators"] = {
467677,
},
["Ensemble: Mönchsrüstung des blutroten Gladiators"] = {
467678,
},
["Ensemble: Paladinrüstung des blutroten Gladiators"] = {
467679,
},
["Ensemble: Priesterrüstung des blutroten Gladiators"] = {
467680,
},
["Ensemble: Schurkenrüstung des blutroten Gladiators"] = {
467681,
},
["Ensemble: Schamanenrüstung des blutroten Gladiators"] = {
467682,
},
["Ensemble: Hexenmeisterrüstung des blutroten Gladiators"] = {
467683,
},
["Ensemble: Kriegerrüstung des blutroten Gladiators"] = {
467684,
},
["Elite-Ensemble: Todesritterrüstung des blutroten Gladiators"] = {
467685,
},
["Elite-Ensemble: Dämonenjägerrüstung des blutroten Gladiators"] = {
467686,
},
["Elite-Ensemble: Druidenrüstung des blutroten Gladiators"] = {
467687,
},
["Elite-Ensemble: Ruferrüstung des blutroten Gladiators"] = {
467688,
},
["Elite-Ensemble: Jägerrüstung des blutroten Gladiators"] = {
467689,
},
["Elite-Ensemble: Magierrüstung des blutroten Gladiators"] = {
467690,
},
["Elite-Ensemble: Mönchsrüstung des blutroten Gladiators"] = {
467691,
},
["Elite-Ensemble: Paladinrüstung des blutroten Gladiators"] = {
467692,
},
["Elite-Ensemble: Priesterrüstung des blutroten Gladiators"] = {
467693,
},
["Elite-Ensemble: Schurkenrüstung des blutroten Gladiators"] = {
467694,
},
["Elite-Ensemble: Schamanenrüstung des blutroten Gladiators"] = {
467695,
},
["Elite-Ensemble: Hexenmeisterrüstung des blutroten Gladiators"] = {
467696,
},
["Elite-Ensemble: Kriegerrüstung des blutroten Gladiators"] = {
467697,
},
["Arsenal: Waffen des blutroten Aspiranten"] = {
467698,
},
["Arsenal: Waffen des blutroten Gladiators"] = {
467699,
},
["Elite-Arsenal: Waffen des blutroten Gladiators"] = {
467700,
},
["Mechanischer Anzug ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["Graberumms"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Rechtschaffener Stoß"] = {
467717,
},
["Düsterpfeile"] = {
467718,
467749,
},
["Zügel in die Hand nehmen"] = {
467722,
467833,
467864,
},
["Mechaechsenlinie"] = {
467734,
467744,
},
["Kanonisiert"] = {
467750,
467759,
467761,
},
["Maulwurfmaschine einsetzen"] = {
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
["Laterne des verlorenen Vrykul"] = {
467767,
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["Tugendhafte Tatkraft"] = {
467771,
},
["Neuer Tiefengefährte"] = {
467772,
},
["Fromme Verfolgung"] = {
467773,
467779,
467780,
1224540,
1224541,
},
["Capos geschmolzener Schlagring"] = {
467774,
473626,
},
["Team Leuchtendo"] = {
467775,
1221293,
},
["Arbeit erledigt!"] = {
467776,
},
["Blitzschlagleiter"] = {
467778,
468226,
},
["Team Torq"] = {
467783,
1221300,
},
["Pylon überladen"] = {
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
},
["Gorillalinie"] = {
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
["Teleport: Die Wasserwerke"] = {
467798,
},
["Incinerator"] = {
467802,
467811,
467817,
467822,
},
["Manarochen beschwören"] = {
467806,
},
["Schlüsselsteinkarte festlegen: Operation: Schleuse"] = {
467808,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Abfangender Sturmangriff"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Zone der Leere - Bewegungsunfähigkeit"] = {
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
["Leerenbombe halten"] = {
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
["Zügel wieder übernehmen"] = {
467857,
467859,
},
["Morgensonnenschäumer"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Essensschlacht"] = {
467862,
467876,
},
["Wedeltanz"] = {
467867,
467977,
467980,
},
["Falle der Ödnisbewohner"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Untotenruf"] = {
467886,
468018,
468022,
},
["Mjammjam"] = {
467887,
},
["Büßender Ansturm"] = {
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
["Antorus, der Brennende Thron"] = {
467894,
},
["Antischwerkraftfeld"] = {
467895,
467898,
},
["Schwarze Bogensehne"] = {
467897,
},
["Leuchtendos größter Fan"] = {
467901,
},
["Torqs größter Fan"] = {
467903,
},
["VERBESSERN"] = {
467904,
467905,
},
["Schwärende Leere"] = {
467907,
},
["Düsterpulver"] = {
467911,
467912,
467913,
467914,
467922,
472084,
},
["Hot-Rod-Truhe"] = {
467920,
},
["Wieder entfachte Pflicht"] = {
467921,
467932,
467933,
},
["Leerenrissbann"] = {
467923,
},
["Direkte Verbindung"] = {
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
["Erhaltendes Wasser"] = {
467931,
},
["Läuternder Sturm"] = {
467935,
468546,
},
["Mechaechse besiegt"] = {
467940,
},
["Ensemble: Stoffrüstung des Obsidianaspiranten"] = {
467943,
},
["Ensemble: Lederrüstung des Obsidianaspiranten"] = {
467944,
},
["Ensemble: Kettenrüstung des Obsidianaspiranten"] = {
467945,
},
["Ensemble: Plattenrüstung des Obsidianaspiranten"] = {
467946,
},
["Ensemble: Todesritterrüstung des Obsidiangladiators"] = {
467947,
},
["Ensemble: Dämonenjägerrüstung des Obsidiangladiators"] = {
467948,
},
["Ensemble: Druidenrüstung des Obsidiangladiators"] = {
467949,
},
["Ensemble: Ruferrüstung des Obsidiangladiators"] = {
467950,
},
["Ensemble: Jägerrüstung des Obsidiangladiators"] = {
467951,
},
["Ensemble: Magierrüstung des Obsidiangladiators"] = {
467952,
},
["Ensemble: Mönchsrüstung des Obsidiangladiators"] = {
467953,
},
["Ensemble: Paladinrüstung des Obsidiangladiators"] = {
467954,
},
["Ensemble: Priesterrüstung des Obsidiangladiators"] = {
467955,
},
["Ensemble: Schurkenrüstung des Obsidiangladiators"] = {
467956,
},
["Ensemble: Schamanenrüstung des Obsidiangladiators"] = {
467957,
},
["Ensemble: Hexenmeisterrüstung des Obsidiangladiators"] = {
467958,
},
["Ensemble: Kriegerrüstung des Obsidiangladiators"] = {
467959,
},
["Elite-Ensemble: Todesritterrüstung des Obsidiangladiators"] = {
467960,
},
["Elite-Ensemble: Dämonenjägerrüstung des Obsidiangladiators"] = {
467961,
},
["Elite-Ensemble: Druidenrüstung des Obsidiangladiators"] = {
467962,
},
["Elite-Ensemble: Ruferrüstung des Obsidiangladiators"] = {
467963,
},
["Elite-Ensemble: Jägerrüstung des Obsidiangladiators"] = {
467964,
},
["Elite-Ensemble: Magierrüstung des Obsidiangladiators"] = {
467965,
},
["Elite-Ensemble: Mönchsrüstung des Obsidiangladiators"] = {
467966,
},
["Elite-Ensemble: Paladinrüstung des Obsidiangladiators"] = {
467967,
},
["Elite-Ensemble: Priesterrüstung des Obsidiangladiators"] = {
467968,
},
["Elite-Ensemble: Schurkenrüstung des Obsidiangladiators"] = {
467969,
},
["Elite-Ensemble: Schamanenrüstung des Obsidiangladiators"] = {
467970,
},
["Elite-Ensemble: Hexenmeisterrüstung des Obsidiangladiators"] = {
467971,
},
["Elite-Ensemble: Kriegerrüstung des Obsidiangladiators"] = {
467972,
},
["Arsenal: Waffen des Obsidiangladiators"] = {
467973,
467974,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["Richter Landro retten"] = {
467985,
467986,
468007,
468010,
1223583,
},
["Verkleidung als Lorenhallhalunke"] = {
467987,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorilla besiegt"] = {
467993,
},
["Seelenabweichung"] = {
467996,
},
["Blubbernder Rausch"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["[UNUSE]Axt werfen"] = {
468005,
468024,
468032,
},
["Elite-Arsenal: Waffen des Obsidiangladiators"] = {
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
["Umschnallrakete"] = {
468016,
},
["Sturmgebundene Rune des Runenmagiers"] = {
468033,
472636,
472637,
},
["Kugel des Nachtflutwellenbeugers"] = {
468034,
472336,
472337,
},
["Verfluchter Piratenschädel"] = {
468035,
472228,
472232,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Triumphales Säckchen geschnitzter Lorenhallwappen"] = {
468040,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["Festtagsbündel runenverzierter Lorenhallwappen"] = {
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
["Versammelndes Gebrüll"] = {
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
["Goblingreifkette"] = {
468063,
468064,
},
["Magnetomech des Schrottmaestros"] = {
468068,
},
["Auf und davon"] = {
468073,
},
["Aus Zeppelin springen"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Ensemble: Stoffrüstung des tiefgrünen Aspiranten"] = {
468085,
},
["Ensemble: Lederrüstung des tiefgrünen Aspiranten"] = {
468086,
},
["Ensemble: Kettenrüstung des tiefgrünen Aspiranten"] = {
468087,
},
["Ensemble: Plattenrüstung des tiefgrünen Aspiranten"] = {
468088,
},
["Ensemble: Todesritterrüstung des tiefgrünen Gladiators"] = {
468089,
},
["Ensemble: Dämonenjägerrüstung des tiefgrünen Gladiators"] = {
468090,
},
["Ensemble: Druidenrüstung des tiefgrünen Gladiators"] = {
468091,
},
["Ensemble: Ruferrüstung des tiefgrünen Gladiators"] = {
468092,
},
["Ensemble: Jägerrüstung des tiefgrünen Gladiators"] = {
468093,
},
["Ensemble: Magierrüstung des tiefgrünen Gladiators"] = {
468094,
},
["Ensemble: Mönchsrüstung des tiefgrünen Gladiators"] = {
468095,
},
["Ensemble: Paladinrüstung des tiefgrünen Gladiators"] = {
468096,
},
["Ensemble: Priesterrüstung des tiefgrünen Gladiators"] = {
468097,
},
["Ensemble: Schurkenrüstung des tiefgrünen Gladiators"] = {
468098,
},
["Ensemble: Schamanenrüstung des tiefgrünen Gladiators"] = {
468099,
},
["Ensemble: Hexenmeisterrüstung des tiefgrünen Gladiators"] = {
468100,
},
["Ensemble: Kriegerrüstung des tiefgrünen Gladiators"] = {
468101,
},
["Elite-Ensemble: Todesritterrüstung des tiefgrünen Gladiators"] = {
468102,
},
["Elite-Ensemble: Dämonenjägerrüstung des tiefgrünen Gladiators"] = {
468103,
},
["Elite-Ensemble: Druidenrüstung des tiefgrünen Gladiators"] = {
468104,
},
["Elite-Ensemble: Ruferrüstung des tiefgrünen Gladiators"] = {
468105,
},
["Elite-Ensemble: Jägerrüstung des tiefgrünen Gladiators"] = {
468106,
},
["Elite-Ensemble: Magierrüstung des tiefgrünen Gladiators"] = {
468107,
},
["Elite-Ensemble: Mönchsrüstung des tiefgrünen Gladiators"] = {
468108,
},
["Elite-Ensemble: Paladinrüstung des tiefgrünen Gladiators"] = {
468109,
},
["Elite-Ensemble: Priesterrüstung des tiefgrünen Gladiators"] = {
468110,
},
["Elite-Ensemble: Schurkenrüstung des tiefgrünen Gladiators"] = {
468111,
},
["Elite-Ensemble: Schamanenrüstung des tiefgrünen Gladiators"] = {
468112,
},
["Elite-Ensemble: Hexenmeisterrüstung des tiefgrünen Gladiators"] = {
468113,
},
["Elite-Ensemble: Kriegerrüstung des tiefgrünen Gladiators"] = {
468114,
},
["Arsenal: Waffen des tiefgrünen Gladiators"] = {
468115,
468116,
},
["Elite-Arsenal: Waffen des tiefgrünen Gladiators"] = {
468117,
},
["Resonante Echos"] = {
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["In Gedanken versunken"] = {
468122,
1293351,
},
["Frage stellen"] = {
468124,
1215711,
1242675,
1263291,
1281995,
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
["Brennendes Wehweh"] = {
468145,
},
["Beutel verwitterter Lorenhallwappen"] = {
468148,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Säckchen geschnitzter Lorenhallwappen"] = {
468151,
474279,
},
["Bündel runenverzierter Lorenhallwappen"] = {
468153,
},
["Lathe Faceter"] = {
468158,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["Leviathanaxt"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["Besitzurkunde des Garbagio aushändigen"] = {
468171,
470946,
},
["Bummschrotschuss"] = {
468173,
468176,
468933,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Leberhachée"] = {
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
["Was ist das für ein Ticken?"] = {
468193,
},
["Transportmittelrückstoß"] = {
468203,
},
["Gezimmerte Himmelsschlange"] = {
468205,
},
["Zündendes Feuer"] = {
468207,
468214,
468216,
468223,
468486,
468487,
468489,
468490,
},
["Verwundbarkeit erkannt"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["Nutzt Erfindung"] = {
468213,
},
["Gezimmertes Himmelsschlängelchen"] = {
468228,
},
["Schlitzende Preise"] = {
468229,
},
["Versunkene Woge"] = {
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
["Standort überprüfen"] = {
468243,
468244,
468419,
468420,
468423,
468424,
},
["Aufsteigend"] = {
468245,
468248,
},
["Sucht nach einem neuen Bienenstockstandort."] = {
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
["Ver-dammt!"] = {
468276,
468608,
},
["Legt die Füße hoch!"] = {
468290,
},
["Gemütlicher Gartenstuhl"] = {
468291,
},
["Ungeschliffen"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Azeroths Entschlossenheit"] = {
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
["Fischichs Gunst"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["Auswurfstrahl"] = {
468326,
},
["Karazhanschmarotzer"] = {
468338,
},
["Rucksack durchsuchen..."] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["Verzauberter Zaubertuchteppich"] = {
468353,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["Riss aktivieren"] = {
468366,
},
["Mal der Gejagten"] = {
468370,
468371,
},
["Stuhl reiten"] = {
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
["Der Sprecherszene"] = {
468390,
},
["Nadelkissen"] = {
468392,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["Brutales Durchbohren"] = {
468405,
},
["Königinnenaktualisierung"] = {
468406,
468410,
},
["Königin anpingen"] = {
468413,
},
["Zielscheibenwindstoß"] = {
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
["Waldläuferzielscheibe"] = {
468426,
},
["Fass voller Kram"] = {
468432,
468437,
472292,
},
["Wogender Wind"] = {
468439,
468440,
468442,
471805,
1213229,
1213233,
1279961,
1279996,
},
["Gib laut!"] = {
468449,
},
["Jenseits des Grabes"] = {
468450,
1289360,
},
["Sanktum der Herrschaft"] = {
468451,
},
["Die Last tragen"] = {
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
["Neuen Energietrank ermächtigen"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["Axtabweisend"] = {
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
["Miasmapeitsche"] = {
468518,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["Vortexsturm"] = {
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
["Prallvoll"] = {
468549,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Raumgänger beschwören"] = {
468551,
},
["Abstoßen"] = {
468561,
1245888,
1263528,
1269902,
},
["Nicht ganz tot"] = {
468565,
},
["Geschmiedete Hoffnung"] = {
468566,
},
["Regelmäßige vollständige Heilung eigener Gesundheit"] = {
468568,
},
["Eisenhöllenschlag"] = {
468569,
},
["Herold der Stürme"] = {
468571,
},
["Nass"] = {
468573,
},
["Geplante Katastrophe"] = {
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
["Doppelschmettern"] = {
468579,
468580,
},
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["Ermächtigende Peitsche"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Nagafluch"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Ver-dammtes Geröll"] = {
468604,
468606,
},
["Glyphe 'Tigerklaue'"] = {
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
["Springender Funke"] = {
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
["Trotziges Brüllen"] = {
468617,
},
["Reißen"] = {
468622,
},
["Großes Reißen"] = {
468623,
},
["Großes Zerfetzen"] = {
468624,
},
["Geladenes Medium"] = {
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
["Stolperdraht der Ödnisbewohner"] = {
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
["Stolperdraht entschärfen"] = {
468650,
},
["Schwarzblutbombardement"] = {
468651,
470302,
},
["Anzeigen"] = {
468652,
1286089,
1286092,
},
["[DNT]Summon Keets"] = {
468657,
},
["Elementares Blutbad"] = {
468658,
468660,
472312,
},
["Schockwasser"] = {
468661,
468723,
468741,
},
["[DNT]Keets Explsion"] = {
468662,
},
["Elementarkatastrophe"] = {
468663,
468665,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["Schwarzfelstiefen (Normaler Schlachtzug)"] = {
468675,
468676,
},
["Krabsplosion"] = {
468679,
468680,
},
["[DNT] Attune Explode"] = {
468681,
},
["Verbesserter Kristallscanner"] = {
468682,
471161,
},
["Bumerangschraubenschlüssel"] = {
468691,
},
["Dunkeleisendynamit"] = {
468692,
468795,
468796,
},
["Unkontrollierte Zerstörung"] = {
468694,
469708,
},
["Schlangenhautköcher"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["Schlängelnde Schläge"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Schlangenrhythmus"] = {
468703,
},
["Schlangensegen"] = {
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
["Ekliger klebriger Schleim"] = {
468716,
468721,
},
["Astralzündung"] = {
468717,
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
["Zephyriumladung"] = {
468727,
},
["Mug übernimmt das Kommando"] = {
468728,
},
["Glibberschmettern"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["Fundbürotruhe auspacken"] = {
468732,
},
["Horn von Hammerfall"] = {
468739,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["Wirbelnde Sterne"] = {
468743,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Kristalline Kraft"] = {
468745,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["Kristalliner Stoß"] = {
468754,
},
["Bazookabeschuss"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["Spritzstampfen"] = {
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
["Gigatod"] = {
468791,
},
["Zee übernimmt das Kommando"] = {
468794,
},
["Grüne Schärpe"] = {
468797,
},
["Betrügen"] = {
468801,
},
["Erbarmungsloses Emporstoßen"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Gigaschock"] = {
468811,
468812,
468813,
468815,
468824,
468831,
468863,
469083,
469084,
1218332,
},
["In die Luft fliegen"] = {
468814,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Springende Funken"] = {
468841,
468846,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["Limo"] = {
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
["Aufzug DeLux"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["Roter Asphalt"] = {
468872,
469794,
469829,
1263617,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Doppelwums-Schuss"] = {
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
["Erschütternde Unterdrückung"] = {
468886,
468907,
468920,
470656,
},
["Entsperren"] = {
468888,
471160,
471162,
471163,
471164,
471165,
471166,
471167,
471168,
471169,
471170,
471190,
471193,
471197,
471198,
471199,
1217419,
1219211,
1219533,
1228225,
1248091,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Memorisches Erwachen"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Ohrenspalter"] = {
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
["Erbarmungsloser Befehl"] = {
468931,
468935,
},
["Schraubschlüsselschlag"] = {
468932,
},
["Sonnensucherpilz"] = {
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
["RUHE!"] = {
468940,
},
["Entsiegeln"] = {
468941,
1223691,
1223692,
1265303,
},
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["Herabblicken"] = {
468957,
},
["Wunderkugel"] = {
468958,
468968,
468970,
470762,
473032,
473034,
473040,
},
["Astronomischer Einschlag"] = {
468960,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["Kreischende Dezibel"] = {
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
["Wehklagende Pfeifen"] = {
469001,
469002,
},
["Kanone der Schattenwache"] = {
469003,
},
["Sternenhagel"] = {
469004,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["Skiff der Schattenwache"] = {
469011,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["Ralia Traumsucher"] = {
469014,
},
["Zutatenquestgeber aufrechterhalten"] = {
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
["Symphonie der Schreie"] = {
469030,
},
["Blick des Schreckens"] = {
469031,
469032,
},
["Schattenwort: Angst"] = {
469034,
469035,
469099,
471266,
471268,
},
["Schreckens-Crescendo"] = {
469038,
},
["Panikanfall"] = {
469039,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["Peinigende Folter"] = {
469041,
469074,
469108,
469117,
469124,
},
["[DNT] Interrupt Proc"] = {
469042,
},
["Sengendes Schrapnell"] = {
469043,
469052,
472333,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["Bronzedrachenfeiertitel: Schürfer des Geschmolzenen Kerns"] = {
469046,
},
["Bronzedrachenfeiertitel: Absolvent von Karazhan"] = {
469048,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["Leuchtender Schutz"] = {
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
["Vrykulrune"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["Gesichtsschmelze"] = {
469119,
},
["Kristalline Abwesenheit"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Spielobjekt, regelmäßiger Despawn"] = {
469130,
470622,
},
["Machtakkord"] = {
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
["Mechanische Trümmer"] = {
469192,
},
["Identifikationsschild von Knackerrakete J-16"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["Knackerrakete J-16"] = {
469200,
469281,
469282,
},
["Bergungsgut von oben!"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Brutale Keule"] = {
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
["Probenwurf"] = {
469242,
469243,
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
["Briefe"] = {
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
["Würdiges Opfer"] = {
469279,
469283,
},
["Gigaspulen"] = {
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
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Sabotierte Steuerung"] = {
469297,
1220669,
1220848,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["Trümmer erschaffen"] = {
469300,
469323,
},
["Ross der Freiheit"] = {
469304,
},
["Feuerwerk tragen"] = {
469307,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["Widerstand gegen das Böse"] = {
469317,
},
["Auslöschende Lohe"] = {
469318,
469572,
},
["Feuerwerksfahrzeug"] = {
469319,
},
["Gerechter Schutz"] = {
469321,
},
["Antlitz des Lichts"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Erfülltes Glutbräu"] = {
469338,
},
["Eingesponnene Axt"] = {
469339,
},
["Zerschmetternde Resonanz"] = {
469340,
},
["Axt des Totengräbers"] = {
469341,
},
["Opallilie"] = {
469342,
},
["Jadeperle"] = {
469343,
},
["Geschmolzener Donner"] = {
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
["Aufgeladene Gigabombe"] = {
469360,
469362,
469373,
469390,
469395,
1218500,
},
["Gigabombe werfen"] = {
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
["Explosiver Sprengkörper"] = {
469375,
469377,
469378,
469384,
469592,
470047,
470049,
470158,
},
["Trägt Bummkugel!"] = {
469381,
469412,
},
["Bummkugel anstupsen"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Getragene Gigabombe"] = {
469387,
},
["Perforierende Wunde"] = {
469391,
469393,
},
["Tiefer Bass"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Nachhallende Impro"] = {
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
["GigaBUMM!"] = {
469404,
1223905,
},
["Ausruf!"] = {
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
["Göttliche Sporen"] = {
469409,
},
["Gerechte Belohnung"] = {
469411,
469413,
},
["Lichtbringer"] = {
469416,
469421,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Kostüm ablegen"] = {
469424,
},
["Resonanzwelle"] = {
469425,
469426,
469427,
470964,
471221,
},
["Resonanzwellen"] = {
469429,
},
["Cyrces Zephir"] = {
469431,
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["Inspirierte Wache"] = {
469439,
},
["Heilige Atempause"] = {
469445,
},
["Absolute Aegis"] = {
469447,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Handgelenksrüstung herstellen"] = {
469454,
},
["Taillenrüstung herstellen"] = {
469455,
},
["Schulterrüstung herstellen"] = {
469456,
},
["Beinrüstung herstellen"] = {
469457,
},
["Kopfrüstung herstellen"] = {
469458,
},
["Handrüstung herstellen"] = {
469459,
},
["Brustrüstung herstellen"] = {
469461,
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
["Schwarzer Volltreffer"] = {
469473,
469474,
469594,
469595,
469625,
},
["Göttliche Reichweite"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["Schlickklauen"] = {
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
["Höhlenaura"] = {
469498,
469500,
},
["Rechtschaffenes Schlitzen"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["Tontest"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["Inhyldir die Verfluchte"] = {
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
["Flammende Wirbelstürme"] = {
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
["Schattenfang"] = {
469610,
},
["Gehärtetes Banner der Algari"] = {
469612,
},
["Geachtetes Banner der Algari"] = {
469613,
},
["Freies Banner der Algari"] = {
469614,
},
["[Saison] Banner der Algari"] = {
469615,
},
["Prestigeträchtiges Banner des geschmiedeten Champions"] = {
469616,
},
["Prestigeträchtiges Banner des geachteten Champions"] = {
469617,
},
["Prestigeträchtiges Banner des astralen Champions"] = {
469618,
},
["[Saison] Prestigeträchtiges Banner des Champions"] = {
469619,
},
["Schleichender Schatten"] = {
469620,
},
["Miniverstärker tragen"] = {
469639,
},
["Miniverstärker abwerfen"] = {
469640,
469641,
},
["Gießt Pflanze"] = {
469643,
},
["Waffentest"] = {
469645,
},
["Orweynas Zorn"] = {
469649,
469747,
469810,
473911,
473952,
473968,
},
["Zu viel Rummel..."] = {
469650,
469662,
1218045,
},
["Zerstörerische Wurzeln"] = {
469654,
},
["Trankfortschritt"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["Ensemble: Ornat des Zauberbinders von Kaltarra"] = {
469657,
},
["Ensemble: Kampfplatte des Jotunheimberserkers"] = {
469658,
},
["Ensemble: Kampfplatte der Todesbringerin der Ymirjar"] = {
469659,
},
["Ensemble: Paket des Spähers von Brunnhildar"] = {
469660,
},
["Ensemble: Zierrat des Pirschers der Drakkari"] = {
469661,
},
["Ensemble: Gewänder des Hexenmeisters des Schattenmondklans"] = {
469663,
},
["Ensemble: Gewandung des Priesters der Auchenai"] = {
469664,
},
["Ensemble: Gewandung von Telhamant Anachoret"] = {
469665,
},
["Ensemble: Schlachtausrüstung des Mystikers der Felsfäuste"] = {
469666,
},
["Ensemble: Schlachtausrüstung des cenarischen Heilers"] = {
469667,
},
["Echoverzerrung"] = {
469671,
469705,
},
["Prügel"] = {
469692,
},
["[DNT] Brawl Aura"] = {
469693,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["Im Kampf gestählt"] = {
469701,
469703,
469704,
469814,
469822,
},
["Unkontrollierter Brand"] = {
469715,
469719,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Spuckschluck"] = {
469721,
469811,
469812,
},
["Gedankenstrom"] = {
469722,
469723,
469724,
},
["Gigasteuerung"] = {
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
["Feuerwerk halten"] = {
469749,
},
["Zutat benötigt!"] = {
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
["Kauterisierendes Magma"] = {
469765,
},
["Gigabombendetonation"] = {
469767,
469795,
469808,
},
["Herz von Roccor"] = {
469768,
},
["Eiserne Stärke"] = {
469769,
},
["Gesegnete Berufung"] = {
469770,
},
["Ansturm anführen"] = {
469780,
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
["Für die Allianz"] = {
469801,
472307,
1267100,
},
["Taschensand"] = {
469802,
},
["Blasenbölker"] = {
469816,
469818,
},
["Krabumms"] = {
469824,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Transkribiert Forschungsdaten"] = {
469827,
},
["Gäste Geschichte - Geschichte 01"] = {
469830,
},
["Megalavabeschuss"] = {
469833,
469835,
469842,
469851,
469864,
},
["Betört!"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["Gäste Geschichte - Geschichte 02"] = {
469837,
},
["Gäste Geschichte - Geschichte 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Wächte - Eule - 'Dissolve In'"] = {
469845,
},
["Wächter - Eule - 'State Out'"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200Kerze fallen lassen"] = {
469853,
},
["|cffFFD200Lufttotem fallen lassen"] = {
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
["Schwarzfelstiefen (Schlachtzugsbrowser)"] = {
469866,
469867,
469868,
},
["Ansturm des Schnitters"] = {
469870,
},
["Blitzpuls"] = {
469871,
},
["Schnelles statisches Fliegen"] = {
469875,
},
["Stachelschuppen"] = {
469880,
},
["Feuer verfeinern"] = {
469882,
469883,
},
["Autoritäre Zurechtweisung"] = {
469886,
},
["Auge von Kezan"] = {
469888,
469889,
},
["Frostfeuersplitter"] = {
469890,
},
["Erde ebnen"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["Kristalline Ladung"] = {
469897,
},
["Schrottabwurf"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["Golemgetriebe"] = {
469915,
},
["Trott'rels Rufrune"] = {
469922,
},
["[DNT] Fireworks"] = {
469923,
},
["Geisterhafter Hinterhalt"] = {
469924,
},
["Geschmolzener Eisenfeind"] = {
469933,
},
["Magmastoß"] = {
469934,
469935,
},
["Führungsstock der Weisheit"] = {
469936,
},
["Geleitet von kritischen Treffern"] = {
469937,
},
["Geleitet von Tempo"] = {
469938,
},
["Geleitet von Meisterschaft"] = {
469941,
},
["Geleitet von Vielseitigkeit"] = {
469942,
471531,
},
["Verweilende Anmut"] = {
469945,
469946,
469947,
469948,
},
["[DNT] Barge Interact"] = {
469949,
},
["Feuriger Stachel"] = {
469951,
},
["[DNT] General Angerforge"] = {
469953,
},
["Blitzerfüllt"] = {
469956,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Zerbrochen"] = {
469965,
469966,
469967,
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
["Bei der Arbeit"] = {
469977,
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
["Abmurksblockbarriere"] = {
469981,
472481,
1214843,
1214850,
1215504,
},
["[DNT]Rouse Worker"] = {
469983,
},
["Gehärteter Gewitterpelz"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Tropischer Spritzer"] = {
470008,
},
["Heldenhafter Tritt"] = {
470013,
},
["Tieftöner beschwören"] = {
470019,
},
["Signaturzauber"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Echostampfen"] = {
470025,
473689,
},
["Messerwürgerranken"] = {
470038,
470039,
470041,
470043,
472794,
472819,
472858,
473508,
},
["Kristallzerschmettern"] = {
470040,
},
["Torqs großer roter Knopf"] = {
470042,
470286,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["S.A.D."] = {
470055,
},
["Voltaiklohe"] = {
470057,
1259101,
},
["Vereinigendes Wasser"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Bingokarte markieren"] = {
470086,
},
["Pfütze geschmolzenes Gold"] = {
470088,
470089,
1218432,
},
["Getrenntes Duo"] = {
470090,
470091,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["Mengenbad"] = {
470094,
470095,
470099,
470100,
},
["Instabiler Prototyp"] = {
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
["Züchtiger Stoß"] = {
470116,
},
["Spielzeugschwert und -schild"] = {
470119,
},
["Kriegsgleve von Azzinoth"] = {
470130,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Zeitung austragen"] = {
470135,
470139,
},
["Unheiliger Sturz"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Becher"] = {
470142,
},
["Kleines Sägeblatt"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["Festgebissen"] = {
470154,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["Grässliche Wunde"] = {
470159,
},
["Magmainfusion"] = {
470164,
},
["Volle Ladung"] = {
470167,
},
["Diebe der Sirene"] = {
470169,
},
["Schwingen der Sirene"] = {
470170,
},
["Sprengtrupp"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Gezeitenkanalisierung"] = {
470178,
},
["Aufwallender Sturm"] = {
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
["Segen des Meeresbewohners"] = {
470197,
},
["Feuerflöhe"] = {
470200,
470209,
470228,
},
["Magma schleudern"] = {
470210,
},
["Ätzende Hitze"] = {
470211,
},
["Magisches Geschoss"] = {
470215,
},
["Arkane Verbindung"] = {
470216,
},
["Entsetzlicher Griff"] = {
470217,
},
["Flüsternder Wahnsinn"] = {
470221,
},
["Häretisches Magma"] = {
470227,
},
["Schattenlavakanalisierung"] = {
470229,
},
["Göttliche Nachricht"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["Schwarzmeernetz"] = {
470236,
},
["Flohbad"] = {
470238,
},
["Luftschiff der Arathi"] = {
470239,
},
["Dunkler Fluch"] = {
470243,
},
["Mehrere Feuerteufel beschwören"] = {
470244,
},
["Hummeln im Hintern!"] = {
470248,
470251,
470252,
470253,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Von einer Vision geplagt"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["Schwarze Schmiere"] = {
470276,
},
["Schlick speien"] = {
470277,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Seehorn beschwören"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Dreckblitz"] = {
470290,
},
["Schlundreise"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["Schwarmwirbel"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["Gewaltsames Ausreißen"] = {
470308,
470321,
},
["Flohbadfass-Steuerung"] = {
470313,
},
["Flohbadfass-Einsatzzähler"] = {
470315,
},
["Ungelöstes Amethystrunenschloss"] = {
470322,
},
["Weg da!"] = {
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["Explosives Ableben"] = {
470330,
},
["Rasendes Graben"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Supergeladen"] = {
470344,
},
["Superlader"] = {
470347,
},
["Brechende Woge"] = {
470351,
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
["Wassersphäre"] = {
470371,
470372,
1293208,
1293209,
},
["Müllrammbock"] = {
470382,
470384,
470385,
470393,
470906,
},
["Alarmierendes Kreischen"] = {
470397,
},
["Drückt Knöpfe!"] = {
470404,
},
["Befreiter Bürger"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Für ein Gemälde posieren"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["Hilfshighlight-Elementar"] = {
470418,
},
["Blitzschlag-Highlight"] = {
470419,
},
["Kettenblitzschlag-Highlight"] = {
470420,
},
["Flammenschock-Highlight"] = {
470421,
},
["Lavaeruption-Highlight"] = {
470422,
},
["Erdschock-Highlight"] = {
470423,
},
["Erdbeben-Highlight"] = {
470424,
},
["Sturmhüter-Highlight"] = {
470425,
},
["Sturmelementar-Highlight"] = {
470426,
},
["Aszendenz-Highlight"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["Reise des Tiefenforschers - Erfahrung"] = {
470431,
1258137,
1309854,
},
["Umwandeln"] = {
470432,
},
["Gespenstische Macht"] = {
470433,
},
["Zustellung auf der letzten Meile"] = {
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
["Müll verdichten"] = {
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
["Jagd mit einem Fuchs"] = {
470461,
470463,
470482,
},
["Rüstung zerlegen"] = {
470464,
470465,
},
["Rüstung wieder zusammensetzen"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Heiligfeuerschlag"] = {
470471,
},
["Versengende Sühne"] = {
470472,
},
["Netzschlag"] = {
470473,
},
["Klebrige Verbindung"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["Säurekorrosion"] = {
470477,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["Tückischer Wurf"] = {
470489,
},
["Unerbittliche Stürme"] = {
470490,
470491,
},
["Bomblets ausgeben"] = {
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
["Prächtiger Wächter"] = {
470511,
},
["Sturm verlassen"] = {
470514,
470521,
470530,
471413,
1216157,
},
["Netzfesseln"] = {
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
["Signal triangulieren"] = {
470520,
1219637,
1219638,
},
["Sturm naht"] = {
470523,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["Susi Bolzschraub"] = {
470533,
},
["Zu weiß verblassen"] = {
470538,
1215146,
1227753,
1246614,
1279402,
1287304,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Zwillingsblatt"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["Verbesserte Rasche Heilung"] = {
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
["Erneuernde Woge"] = {
470562,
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
["Frostfeuerausstoß"] = {
470596,
},
["Schattenwort: Nekrose"] = {
470599,
470600,
470601,
470625,
},
["Anhaltende Nekrose"] = {
470603,
},
["Strahlende Infusion"] = {
470605,
470606,
470607,
470623,
},
["Strahlendes Verbrennen"] = {
470608,
},
["Verstand zerrüttende Schreie"] = {
470609,
},
["Verstand zerrüttender Schrei"] = {
470610,
470611,
470615,
470616,
470617,
470618,
470619,
470620,
},
["Eiternde Nekrose"] = {
470624,
},
["Arkane Dornen"] = {
470628,
},
["Sengender Dolch"] = {
470634,
470636,
},
["Vulkansalve"] = {
470649,
470650,
470651,
470652,
},
["Magmaschock"] = {
470658,
},
["Zwangsinduktion"] = {
470668,
},
["Goblingetriebe"] = {
470673,
},
["Goblinischer Mechanokern"] = {
470674,
},
["Ultimativer Noggenfogger Deluxe"] = {
470675,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Fettfeuersalve"] = {
470684,
},
["Mech-a-Rasen"] = {
470686,
470691,
470693,
470695,
},
["Gebundenen Leerendiener beschwören"] = {
470689,
},
["Kapern"] = {
470694,
},
["Leerenübergriff"] = {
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
["Schimmerndes Zerschmettern"] = {
470726,
},
["Gaszerstäuber"] = {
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
["Ablationsstrahl"] = {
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
["Kaja'mitfäuste"] = {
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
["Kaja'Biss"] = {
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
["Anstrengendes Geplapper"] = {
470776,
470801,
},
["Kristalle ausrichten"] = {
470777,
470779,
},
["Verborgen"] = {
470781,
1234057,
1283334,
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
["Singenden Citrin herausziehen"] = {
470821,
},
["Giftschlamm"] = {
470831,
470839,
470843,
},
["Spawn cast [DNT]"] = {
470838,
},
["Sabbersalve"] = {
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
["Blutwerfer"] = {
470855,
473840,
1215532,
1215537,
},
["Phase Lock"] = {
470861,
470862,
},
["Held des Volkes entfernen"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Schwärender Aufwärtshaken"] = {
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
["Flohbefall"] = {
470877,
},
["Dramatischer Auftritt"] = {
470878,
1251293,
1251350,
},
["Reshiiumhang"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["Motor: Pozziks Standardmodell"] = {
470881,
},
["Motor: GNZ Luftmeister 9000"] = {
470882,
},
["Motor: G77C Ultra"] = {
470883,
},
["Werkstatt öffnen"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Mit zusätzlichen Feuerwerkskörpern hantieren"] = {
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
["Phantomstöße"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["Verteiltes Feuerwerk"] = {
470905,
},
["Beglaubigungsdokument"] = {
470911,
},
["Razeshi B."] = {
470914,
},
["Zeitungsbündel"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Zeitungslieferung-Ping"] = {
470922,
},
["Tägliche Pause - Frühlingsbringer"] = {
470927,
},
["Räder: Profil-Weg"] = {
470928,
},
["Räder: 22H-Rennreifen"] = {
470929,
},
["Räder: GE86 Voran"] = {
470931,
},
["Turbo: Wildbenzin Mk. 0"] = {
470932,
},
["Beglaubigungsurkunde einsammeln"] = {
470933,
},
["Turbo: Handbremse"] = {
470934,
},
["Turbo: Kesseldampf"] = {
470935,
},
["Standardhupe"] = {
470938,
},
["Der Brummer"] = {
470939,
1223295,
},
["Die ganze Blaskapelle"] = {
470940,
1223299,
},
["Die alte langsame Tröte"] = {
470941,
1223294,
},
["Irrsinnige Melodien"] = {
470942,
1223296,
},
["Gefiederte Raserei"] = {
470943,
},
["Aspekt der Hydra"] = {
470945,
},
["[DNT] Costumed"] = {
470951,
},
["Macht abscheren"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Rattern"] = {
470960,
},
["Drachenstampfen"] = {
470967,
},
["Spielercharaktere aus dem Dungeon teleportieren"] = {
470968,
470969,
1217414,
1258907,
},
["Glyphe 'Arkaner Familiar'"] = {
470970,
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["Letzter Aufruf"] = {
470974,
1250126,
},
["<DNT> Learn Mount"] = {
470975,
},
["Blitzschutz"] = {
470976,
},
["Überladene Elektrowelle"] = {
470979,
},
["Ätzende Flatulenz"] = {
470981,
},
["Transitbehörden-Freibeuter"] = {
470984,
},
["Fahrzeugtreffer-Ping"] = {
470985,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["Biokuppelstabilisator"] = {
470993,
},
["Billigung der Seelenschreiberin"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["Alchemie von Midnight"] = {
471003,
471016,
},
["Schmiedekunst von Midnight"] = {
471004,
471017,
},
["Kochkunst von Midnight"] = {
471005,
471018,
1257771,
},
["Verzauberkunst von Midnight"] = {
471006,
471019,
},
["Ingenieurskunst von Midnight"] = {
471007,
471020,
},
["Angeln von Midnight"] = {
471008,
471021,
1225340,
1257770,
},
["Inschriftenkunde von Midnight"] = {
471010,
471025,
},
["Juwelierskunst von Midnight"] = {
471011,
471026,
},
["Lederverarbeitung von Midnight"] = {
471012,
471027,
},
["Bergbau von Midnight"] = {
471013,
471028,
},
["Kürschnerei von Midnight"] = {
471014,
471029,
},
["Schneiderei von Midnight"] = {
471015,
471030,
},
["Kräuterkunde von Midnight"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["Beglaubigungsurkunde"] = {
471049,
},
["Folgt dem Lied"] = {
471053,
471054,
471474,
},
["Leuchtendos Pilotenlicht"] = {
471057,
471142,
},
["Gangzwingers Fernsteuerung"] = {
471058,
471059,
},
["K'areshitor"] = {
471060,
471061,
471062,
},
["Spieloplatt"] = {
471063,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Traditionelle Aszendenz"] = {
471066,
},
["Glyphe 'Traditionelle Aszendenz'"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Bummwürste"] = {
471070,
471071,
471072,
},
["Allerias Leerenjägerfalle"] = {
471079,
},
["Defekter Trällerer"] = {
471081,
471082,
},
["Knöchelschnapper"] = {
471088,
471467,
471470,
471477,
},
["Angelrute ausrüsten"] = {
471090,
},
["Magenzerstörung"] = {
471091,
471093,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["Haustier 1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["Haustier 2"] = {
471099,
},
["Haustier 3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["Haustier 1 ABBRECHEN"] = {
471105,
},
["Haustier 2 ABBRECHEN"] = {
471106,
},
["Haustier 3 ABBRECHEN"] = {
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
["Knirschi"] = {
471121,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["Agent der Sirene"] = {
471123,
},
["Vertrag: Die Kartelle von Lorenhall"] = {
471128,
471130,
471131,
471132,
},
["Charaktersäuberungsaktion"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["pscar test trinket 2"] = {
471140,
},
["[DND] Greench Pet Summon"] = {
471144,
},
["Seelenkrank"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Bargus' Höhleneinsturz"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Klagt schrecklich"] = {
471187,
},
["Batterie reparieren"] = {
471191,
1223933,
},
["Dieb der Sirene"] = {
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
["Megamagnet des Schrottmaestros"] = {
471211,
471212,
1219661,
1219662,
},
["Flaschendienst des Garbagio"] = {
471213,
471214,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Klitzekleine Keilerei"] = {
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
["Bei Questannahme - Xal'atath"] = {
471220,
},
["Klippenspannerblitz"] = {
471223,
},
["Gatlingkanone"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["Blitzfangzahn"] = {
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
["Wächtersturm"] = {
471240,
471241,
},
["Schrott sammeln"] = {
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
["Golfschlag"] = {
471256,
},
["Warnschuss"] = {
471257,
},
["Energieerfüllter Blitzschlag"] = {
471258,
},
["Luftabwehr der Leere"] = {
471262,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Sturmberührte Klaue"] = {
471282,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["Blitzraserei"] = {
471285,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["Bulliges Dreschen"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["Beulenmacher Typ II"] = {
471299,
471308,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["Leerenmetamorphose"] = {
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
["Greift verzweifelt"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Abscheuliche Verseuchung"] = {
471316,
473602,
},
["Gestählter Geist 1"] = {
471317,
},
["Gestählter Geist 2"] = {
471318,
},
["Gestählter Geist 3"] = {
471320,
},
["Gestählter Geist 4"] = {
471321,
},
["Gestählter Geist 5"] = {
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
["Insta-Busch 9000"] = {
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
["Erfassen"] = {
471344,
1224403,
},
["Aufs Ziel"] = {
471348,
474257,
},
["Angeltagebuch - Erlernen - \"Gold\"-Fisch"] = {
471349,
},
["Obsidianpfeilspitze"] = {
471350,
},
["Mehr Saft!"] = {
471352,
1215975,
1215979,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Transmogrifikation erlernen: Schaufel der Deckhand"] = {
471354,
},
["Transmogrifikation erlernen: Ruder der Deckhand"] = {
471356,
471357,
},
["Blitzwut"] = {
471358,
471370,
},
["\"Gold\"-Fisch"] = {
471359,
},
["Abschluss der Quest"] = {
471360,
},
["No Winner BCT [DNT]"] = {
471362,
},
["Lorenhall"] = {
471365,
},
["Dehnbare Bogensehne"] = {
471366,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["Blairs Goldfischbörse"] = {
471368,
},
["Präzisionsdetonation"] = {
471369,
474199,
},
["Transmogrifikation erlernen: Sturmerprobter Kopfabtrenner des Plünderfürsten"] = {
471377,
},
["Transmogrifikation erlernen: Sturmerprobtes Rapier des Plünderfürsten"] = {
471378,
},
["Transmogrifikation erlernen: Sturmerprobter Entersäbel des Plünderfürsten"] = {
471379,
},
["Transmogrifikation erlernen: Sturmerprobtes Siegel des Plünderfürsten"] = {
471380,
},
["Transmogrifikation erlernen: Sturmerprobte Handkanone des Plünderfürsten"] = {
471381,
},
["Flugsack des Testpiloten"] = {
471383,
},
["Transmogrifikation erlernen: Schneidige Kappe des Ersten Maats"] = {
471384,
},
["Transmogrifikation erlernen: Schneidige Kopfbedeckung des Ersten Maats"] = {
471385,
},
["Transmogrifikation erlernen: Sturmerprobter Dreispitz des Plünderfürsten"] = {
471386,
},
["Transmogrifikation erlernen: Alte Augenklappe des Plünderfürsten"] = {
471387,
},
["Transmogrifikation erlernen: Alter Hut des Plünderfürsten"] = {
471388,
},
["Transmogrifikation erlernen: Sturmerprobte Schiftung des Plünderfürsten"] = {
471389,
},
["Transmogrifikation erlernen: Sturmerprobtes Tuch des Plünderfürsten"] = {
471390,
},
["Transmogrifikation erlernen: Sturmerprobte Weste des Plünderfürsten"] = {
471391,
},
["Transmogrifikation erlernen: Sturmerprobte Manschetten des Plünderfürsten"] = {
471392,
},
["Transmogrifikation erlernen: Sturmerprobte Langfinger des Plünderfürsten"] = {
471393,
},
["Transmogrifikation erlernen: Sturmerprobter Hüftgurt des Plünderfürsten"] = {
471395,
},
["Transmogrifikation erlernen: Sturmerprobte Beinkleider des Plünderfürsten"] = {
471396,
},
["Transmogrifikation erlernen: Sturmerprobte Dreckkratzer des Plünderfürsten"] = {
471397,
},
["Drohne beschwören"] = {
471398,
1216105,
},
["Unerbittlicher Metallwirbel"] = {
471403,
471506,
471507,
471508,
471509,
471510,
471849,
471853,
},
["Pirat der Schwarzmeer AG"] = {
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
["Drohne verschwinden lassen"] = {
471410,
},
["Sturmgebeutelt"] = {
471412,
},
["Energiegeladene Klaue"] = {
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
["Dunkle Beschichtung"] = {
471423,
1216557,
},
["Fokussiertes Unwetter"] = {
471424,
471425,
},
["Konzentriertes Sperrfeuer"] = {
471426,
},
["Verbesserte Optimierung"] = {
471427,
},
["Genauigkeit durch Quantität"] = {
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
["Fluch des verlorenen Erbes"] = {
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
["Bolzschraubs Bräter"] = {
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
["Funkelknack"] = {
471479,
473464,
},
["Zauber erlernen: Funkelknack"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Feuerscheinschlag"] = {
471490,
},
["Ursols Schutz"] = {
471491,
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["Bleibende Worte"] = {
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
["Zeichen des Entdeckers"] = {
471521,
},
["Glyphe 'Energetische Aszendenz'"] = {
471527,
},
["Energetische Aszendenz"] = {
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
["Zeitige Summbiene"] = {
471538,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Mugs Mummkrug"] = {
471548,
474376,
},
["Flackernde Laterne"] = {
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
["Phasentauchen"] = {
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
["Metzelmeister"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Thrayir, Augen der Sirene"] = {
471562,
},
["Hallradio"] = {
471567,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["Mechadrohnen mobilisieren"] = {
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
["Aufruhr!"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Eisenschmiedenexpress"] = {
471605,
473705,
1293516,
},
["Xal'ataths Blick"] = {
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
["Teleport nach Eisenschmiede"] = {
471608,
},
["Mittlerverkleidung"] = {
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
["Todeszähler für Arenaboss"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Sturmrausch"] = {
471620,
471621,
471622,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Comboangriff"] = {
471633,
},
["Himmelsbeschuss"] = {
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
["Inferno-Werfer 3000"] = {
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
["Übertragungsbefehle"] = {
471652,
471659,
1216413,
},
["Lichtaus"] = {
471653,
},
["Ansteigende Leistung"] = {
471654,
},
["Lichkönig beginnen"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Erhöhte Verteidigung"] = {
471660,
},
["Konstante Salve"] = {
471663,
471670,
471674,
471677,
471678,
},
["Flink wie die Nacht"] = {
471664,
471672,
472224,
472226,
472227,
},
["Offensiv: Himmelsbeschuss"] = {
471665,
},
["Purpurrote Granate"] = {
471671,
},
["Immunität gegen 'Umklammerung der Tiefe'"] = {
471676,
},
["Ve'naris Portationsmarker"] = {
471679,
1220617,
1224021,
},
["Stärke der Tiefe"] = {
471681,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["ThermalZelle"] = {
471687,
471688,
},
["Kleinkraftwerk"] = {
471689,
471690,
},
["ElektroSchild-3000"] = {
471692,
},
["Übertakten!"] = {
471693,
},
["Hakenkralle"] = {
471696,
},
["Zauber erlernen: Hakenkralle"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["Schallgedämpfter Raketenwerfer"] = {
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
["Korallennachwuchs"] = {
471732,
},
["Regenerierende Algen"] = {
471733,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Tang abwerfen"] = {
471736,
471738,
471739,
471740,
1217456,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Meeresatem"] = {
471744,
},
["Zauber erlernen: Mitternachtskrokilisk des Plünderfürsten"] = {
471747,
},
["Thermalbatterie"] = {
471749,
471856,
471869,
},
["Gewagtes Geschenk"] = {
471751,
},
["Gunst des Kaisers"] = {
471761,
},
["Ensemble: Stoffrüstung des geschmiedeten Aspiranten"] = {
471764,
},
["Ensemble: Lederrüstung des geschmiedeten Aspiranten"] = {
471765,
},
["Ensemble: Kettenrüstung des geschmiedeten Aspiranten"] = {
471766,
},
["Ensemble: Plattenrüstung des geschmiedeten Aspiranten"] = {
471767,
},
["Ensemble: Todesritterrüstung des geschmiedeten Gladiators"] = {
471768,
},
["Ensemble: Dämonenjägerrüstung des geschmiedeten Gladiators"] = {
471769,
},
["Ensemble: Druidenrüstung des geschmiedeten Gladiators"] = {
471770,
},
["Ensemble: Ruferrüstung des geschmiedeten Gladiators"] = {
471771,
},
["Ensemble: Jägerrüstung des geschmiedeten Gladiators"] = {
471772,
},
["Ensemble: Magierrüstung des geschmiedeten Gladiators"] = {
471773,
},
["Ensemble: Mönchsrüstung des geschmiedeten Gladiators"] = {
471774,
},
["Ensemble: Paladinrüstung des geschmiedeten Gladiators"] = {
471775,
},
["Ensemble: Priesterrüstung des geschmiedeten Gladiators"] = {
471776,
},
["Ensemble: Schurkenrüstung des geschmiedeten Gladiators"] = {
471777,
},
["Ensemble: Schamanenrüstung des geschmiedeten Gladiators"] = {
471778,
},
["Ensemble: Hexenmeisterrüstung des geschmiedeten Gladiators"] = {
471779,
},
["Ensemble: Kriegerrüstung des geschmiedeten Gladiators"] = {
471780,
},
["Ensemble: Todesritterrüstung des geschmiedeten Elitegladiators"] = {
471781,
},
["Ensemble: Dämonenjägerrüstung des geschmiedeten Elitegladiators"] = {
471782,
},
["Ensemble: Druidenrüstung des geschmiedeten Elitegladiators"] = {
471783,
},
["Ensemble: Ruferrüstung des geschmiedeten Elitegladiators"] = {
471784,
},
["Ensemble: Jägerrüstung des geschmiedeten Elitegladiators"] = {
471785,
},
["Ensemble: Magierrüstung des geschmiedeten Elitegladiators"] = {
471786,
},
["Ensemble: Mönchsrüstung des geschmiedeten Elitegladiators"] = {
471787,
},
["Ensemble: Paladinrüstung des geschmiedeten Elitegladiators"] = {
471788,
},
["Ensemble: Priesterrüstung des geschmiedeten Elitegladiators"] = {
471789,
},
["Ensemble: Schurkenrüstung des geschmiedeten Elitegladiators"] = {
471790,
},
["Ensemble: Schamanenrüstung des geschmiedeten Elitegladiators"] = {
471791,
},
["Ensemble: Hexenmeisterrüstung des geschmiedeten Elitegladiators"] = {
471792,
},
["Ensemble: Kriegerrüstung des geschmiedeten Elitegladiators"] = {
471793,
},
["Ensemble: Stoffrüstung des geachteten Aspiranten"] = {
471794,
},
["Ensemble: Lederrüstung des geachteten Aspiranten"] = {
471795,
},
["Ensemble: Kettenrüstung des geachteten Aspiranten"] = {
471796,
},
["Plauderschnabel"] = {
471798,
473459,
},
["Zauber erlernen: Plauderschnabel (Haustier)"] = {
471799,
},
["Rennzeiten: Halsbrecherblitz"] = {
471801,
},
["Rennzeiten: Schrottplatzspurt"] = {
471802,
},
["Rennzeiten: Casinokurs"] = {
471803,
},
["Rennzeiten: Grundgekrabbel"] = {
471804,
},
["Turbulente Pfeile"] = {
471810,
472635,
474681,
1253977,
},
["Knallfrosch"] = {
471811,
},
["Ensemble: Plattenrüstung des geachteten Aspiranten"] = {
471812,
},
["Ensemble: Todesritterrüstung des geachteten Gladiators"] = {
471813,
},
["Ensemble: Dämonenjägerrüstung des geachteten Gladiators"] = {
471814,
},
["Ensemble: Druidenrüstung des geachteten Gladiators"] = {
471815,
},
["Ensemble: Ruferrüstung des geachteten Gladiators"] = {
471816,
},
["Ensemble: Jägerrüstung des geachteten Gladiators"] = {
471817,
},
["Ensemble: Magierrüstung des geachteten Gladiators"] = {
471818,
},
["Ensemble: Mönchsrüstung des geachteten Gladiators"] = {
471819,
},
["Ensemble: Paladinrüstung des geachteten Gladiators"] = {
471820,
},
["Ensemble: Priesterrüstung des geachteten Gladiators"] = {
471821,
},
["Ensemble: Schurkenrüstung des geachteten Gladiators"] = {
471822,
},
["Ensemble: Schamanenrüstung des geachteten Gladiators"] = {
471823,
},
["Ensemble: Hexenmeisterrüstung des geachteten Gladiators"] = {
471824,
},
["Ensemble: Kriegerrüstung des geachteten Gladiators"] = {
471825,
},
["Ensemble: Todesritterrüstung des geachteten Elitegladiators"] = {
471826,
},
["Ensemble: Dämonenjägerrüstung des geachteten Elitegladiators"] = {
471827,
},
["Ensemble: Druidenrüstung des geachteten Elitegladiators"] = {
471828,
},
["Ensemble: Ruferrüstung des geachteten Elitegladiators"] = {
471829,
},
["Ensemble: Jägerrüstung des geachteten Elitegladiators"] = {
471830,
},
["Ensemble: Magierrüstung des geachteten Elitegladiators"] = {
471831,
},
["Ensemble: Mönchsrüstung des geachteten Elitegladiators"] = {
471832,
},
["Ensemble: Paladinrüstung des geachteten Elitegladiators"] = {
471833,
},
["Ensemble: Priesterrüstung des geachteten Elitegladiators"] = {
471834,
},
["Ensemble: Schurkenrüstung des geachteten Elitegladiators"] = {
471835,
},
["Ensemble: Schamanenrüstung des geachteten Elitegladiators"] = {
471836,
},
["Ensemble: Hexenmeisterrüstung des geachteten Elitegladiators"] = {
471837,
},
["Ensemble: Kriegerrüstung des geachteten Elitegladiators"] = {
471838,
},
["Verdrahtung reparieren"] = {
471841,
471845,
},
["Heftiger Durchfluss"] = {
471843,
471846,
471847,
471850,
471854,
471855,
471857,
},
["Erinnerungen entziehen"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["RP Scene 2 Convo"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Heulen des Rudelführers"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["RP Scene No Casino Convo"] = {
471880,
},
["Wyvernheulen"] = {
471881,
1222271,
},
["RP Scene Wrong Way Convo"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["RP Scene 3 Convo"] = {
471890,
},
["Mod Scale 95-105%"] = {
471891,
},
["Listige Ratte"] = {
471893,
},
["Laborratte"] = {
471895,
},
["Säuregetränkte Ratte"] = {
471896,
},
["Tiefenschabe"] = {
471897,
},
["Alchemieausfluss"] = {
471898,
1221526,
},
["Quetscher"] = {
471899,
},
["Glotzi"] = {
471900,
},
["Strolchi"] = {
471901,
},
["Schieber"] = {
471902,
},
["Grinser"] = {
471903,
},
["Lafen"] = {
471904,
},
["Throw Junk [DNT]"] = {
471905,
},
["Schrott mit Potenzial"] = {
471906,
},
["Trottel"] = {
471907,
},
["Krabbe der Venture Co."] = {
471908,
},
["Bombenhülsenkrabbe"] = {
471909,
},
["Höhlenkrabbe"] = {
471910,
},
["Kajakrabbe"] = {
471911,
},
["Tropenfrosch"] = {
471912,
},
["Nur Müll"] = {
471913,
},
["Fahlpanzerkrabbe"] = {
471917,
},
["Raketenfaust"] = {
471918,
},
["Fassschubser der Schwarzmeer AG"] = {
471920,
},
["Vertreter der Venture Co."] = {
471921,
},
["Mister TIEFENFORSCHER"] = {
471922,
1213429,
},
["Persönlicher Pionier"] = {
471923,
},
["Handlanger des Dampfdruckkartells"] = {
471924,
},
["Schrottschlepper des Bilgewasserkartells"] = {
471925,
},
["Leckendes Rohr"] = {
471928,
473212,
},
["Zersetzender Schauer"] = {
471931,
473328,
},
["Shed-Ling Mk. II"] = {
471932,
},
["Minileuchtendo"] = {
471933,
},
["Limette Robogacker"] = {
471934,
},
["Megamechagorilla"] = {
471935,
},
["Ultrahüpfer EX"] = {
471937,
},
["Scharlachroter Mechasaurier"] = {
471939,
},
["Professor Prügel"] = {
471940,
},
["Mechaziesel"] = {
471941,
},
["Wellenbrechermechasaurier"] = {
471942,
},
["Federgetriebenes Quak-o-tron"] = {
471943,
},
["Smaragdgrüner Mechasaurier"] = {
471944,
},
["Minitorq"] = {
471945,
},
["Eisenhuhn"] = {
471946,
},
["Krokopulenz"] = {
471948,
},
["RP Scene 4 Convo"] = {
471949,
},
["RP Scene 5 Convo"] = {
471950,
},
["RP Scene 6 Convo"] = {
471955,
},
["RP Scene Halfway Convo"] = {
471956,
},
["RP Scene 7 Convo"] = {
471958,
471989,
},
["Ensemble: Stoffrüstung des astralen Aspiranten"] = {
471959,
},
["Ensemble: Lederrüstung des astralen Aspiranten"] = {
471960,
},
["Ensemble: Kettenrüstung des astralen Aspiranten"] = {
471961,
},
["Ensemble: Plattenrüstung des astralen Aspiranten"] = {
471962,
},
["Ensemble: Todesritterrüstung des astralen Gladiators"] = {
471963,
},
["Ensemble: Dämonenjägerrüstung des astralen Gladiators"] = {
471964,
},
["Ensemble: Druidenrüstung des astralen Gladiators"] = {
471965,
},
["Ensemble: Ruferrüstung des astralen Gladiators"] = {
471966,
},
["Ensemble: Jägerrüstung des astralen Gladiators"] = {
471967,
},
["Ensemble: Magierrüstung des astralen Gladiators"] = {
471968,
},
["Ensemble: Mönchsrüstung des astralen Gladiators"] = {
471969,
},
["Ensemble: Paladinrüstung des astralen Gladiators"] = {
471970,
},
["Ensemble: Priesterrüstung des astralen Gladiators"] = {
471971,
},
["Ensemble: Schurkenrüstung des astralen Gladiators"] = {
471972,
},
["Ensemble: Schamanenrüstung des astralen Gladiators"] = {
471973,
},
["Ensemble: Hexenmeisterrüstung des astralen Gladiators"] = {
471974,
},
["Ensemble: Kriegerrüstung des astralen Gladiators"] = {
471975,
},
["Ensemble: Todesritterrüstung des astralen Elitegladiators"] = {
471976,
},
["Ensemble: Dämonenjägerrüstung des astralen Elitegladiators"] = {
471977,
},
["Ensemble: Druidenrüstung des astralen Elitegladiators"] = {
471978,
},
["Ensemble: Ruferrüstung des astralen Elitegladiators"] = {
471979,
},
["Ensemble: Jägerrüstung des astralen Elitegladiators"] = {
471980,
},
["Ensemble: Magierrüstung des astralen Elitegladiators"] = {
471981,
},
["Ensemble: Mönchsrüstung des astralen Elitegladiators"] = {
471982,
},
["Ensemble: Paladinrüstung des astralen Elitegladiators"] = {
471983,
},
["Ensemble: Priesterrüstung des astralen Elitegladiators"] = {
471984,
},
["Ensemble: Schurkenrüstung des astralen Elitegladiators"] = {
471985,
},
["Ensemble: Schamanenrüstung des astralen Elitegladiators"] = {
471986,
},
["Ensemble: Hexenmeisterrüstung des astralen Elitegladiators"] = {
471987,
},
["Ensemble: Kriegerrüstung des astralen Elitegladiators"] = {
471988,
},
["RP Scene 8 Convo"] = {
471991,
},
["RP Scene 9 Convo"] = {
471994,
},
["Goldzahnbiss"] = {
471996,
472069,
},
["Licht und Schatten"] = {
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
["RP Scene 10 Convo"] = {
472007,
},
["RP Scene 11 Convo"] = {
472008,
},
["Arsenal: Waffen des geschmiedeten Aspiranten"] = {
472010,
},
["Arsenal: Waffen des geschmiedeten Gladiators"] = {
472011,
},
["Arsenal: Waffen des geschmiedeten Elitegladiators"] = {
472012,
},
["Arsenal: Waffen des geachteten Aspiranten"] = {
472013,
},
["Arsenal: Waffen des geachteten Gladiators"] = {
472014,
},
["Arsenal: Waffen des geachteten Elitegladiators"] = {
472015,
},
["RP Scene 12 Convo"] = {
472016,
},
["Lorenhallvorräte"] = {
472017,
},
["Energiegeladene Maßlosigkeit"] = {
472019,
},
["Arsenal: Waffen des astralen Aspiranten"] = {
472021,
},
["Arsenal: Waffen des astralen Gladiators"] = {
472022,
},
["Arsenal: Waffen des astralen Elitegladiators"] = {
472023,
},
["RP Scene 13 Convo"] = {
472024,
},
["RP Scene 14 Convo"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["RP Scene 15 Convo"] = {
472027,
},
["Blut-Ex"] = {
472028,
472177,
472179,
472183,
472193,
472203,
1219478,
1222347,
},
["RP Scene 16 Convo"] = {
472029,
},
["RP Scene 17 Convo"] = {
472033,
},
["RP Scene 18 Convo"] = {
472034,
},
["RP Scene 19 Convo"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Heißes Durcheinander"] = {
472056,
472057,
},
["Singende Runen"] = {
472065,
},
["TBC: Zeitwanderungsmarkierung"] = {
472067,
},
["WLK: Zeitwanderungsmarkierung"] = {
472068,
},
["Eingerastet: Schock"] = {
472075,
},
["Eingerastet: Münze und Bombe"] = {
472076,
},
["Instabiles Tempo"] = {
472077,
472085,
472086,
},
["Eingerastet: Flamme"] = {
472078,
},
["Eingerastet: Münze"] = {
472079,
},
["Eingerastet: Bombe"] = {
472080,
},
["Eingerastet: Münze und Schock"] = {
472082,
},
["Eingerastet: Flamme und Bombe"] = {
472083,
},
["Eingerastet: Flamme und Münze"] = {
472087,
},
["Eingerastet: Schock und Bombe"] = {
472088,
},
["Eingerastet: Schock und Flamme"] = {
472089,
},
["Skelette erwecken"] = {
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
["Goblinboss"] = {
472100,
472101,
1216936,
},
["Entkräftender Schlag"] = {
472111,
},
["Nicht eingerastet"] = {
472123,
},
["Turbo-Entzug 5000"] = {
472125,
472127,
472350,
472580,
},
["Singuläre Säuberungskunde 3"] = {
472152,
},
["Die große Nummer"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["Teufelsfledermaus des astralen Gladiators"] = {
472157,
},
["Singuläre Säuberungskunde 2"] = {
472160,
},
["Wacher Geist 2"] = {
472163,
},
["Wacher Geist 3"] = {
472164,
},
["Gedankenpuls"] = {
472165,
},
["Schrottfeld 9001 - Überladung"] = {
472167,
},
["[DNT] Ping Bargus"] = {
472168,
472690,
},
["Schrottfeld 9001 - Aufladung"] = {
472170,
472171,
},
["Schrottfeld 9001 - Drohende Überladung"] = {
472172,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Vesheens Willen brechen"] = {
472192,
},
["Tüpfelchen"] = {
472194,
},
["Sturmwurf"] = {
472198,
472199,
472207,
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
["Hubroboter einsetzen"] = {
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
["Umverlegungsmodul"] = {
472219,
1215463,
1217281,
},
["Sengende Bosheit"] = {
472220,
472222,
1221259,
1221791,
},
["Goldmines zwielichtiges Wassertotem"] = {
472221,
},
["Galvanisierte Bosheit"] = {
472223,
472225,
1221256,
1221790,
},
["Goldmines neues Erdtotem"] = {
472230,
},
["Sprengbrands Brüllkanone"] = {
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
["Ermächtigt Alleria"] = {
472240,
},
["[DNT] - disable flying"] = {
472249,
},
["Alleria ermächtigen"] = {
472250,
},
["Verunreinigungen eingedämmt"] = {
472251,
472252,
},
["Mondwerfer"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Goldmines repariertes Feuertotem"] = {
472260,
},
["Leerensturm überleben!"] = {
472262,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["Verschmutzungsentferner tragen"] = {
472275,
},
["Verschmutzungsentferner werfen"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["Verunreinigungen tragen"] = {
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
["Aufregung"] = {
472291,
1214164,
},
["Funkenschlagzündung"] = {
472295,
472296,
472297,
472306,
1214687,
1218338,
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
["Arator unterstützen"] = {
472318,
},
["11.0 Delves - Nerubian01 - Stuck Goblin Flailing (Hufton)"] = {
472319,
},
["Veteran von Eisenschmiede"] = {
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
["Vesheens Macht widerstehen"] = {
472328,
472344,
},
["Aufgebrachter Stoß"] = {
472329,
},
["Vermessener Boden"] = {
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
["Schock und Bombe"] = {
472346,
472347,
473030,
473140,
473141,
},
["Pazifistenausrüstung"] = {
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
["Düstere Beschwörung"] = {
472352,
},
["Göttliche Prozession"] = {
472361,
},
["Branns Perspektive"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["Nichts wie raus da!"] = {
472365,
},
["Weg von den Netzen da"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Johnny Imba"] = {
472369,
},
["Goldmines überstrapaziertes Lufttotem"] = {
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
["Geschichte pausieren"] = {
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
["Leitfähige Woge"] = {
472389,
},
["Holding Clothes [DNT]"] = {
472427,
},
["Durchdringende Kraftimplosion"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["Prediger"] = {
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
["Lebende Rose"] = {
472439,
},
["Netzhakenexperiment"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["Hallöchen!"] = {
472445,
},
["Bewusstlosen Goblin tragen"] = {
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
["Bequemer Hut"] = {
472456,
1283801,
},
["Nagakanalisierung"] = {
472459,
},
["Geschosslader"] = {
472460,
},
["Rückgreifer der Düsternisverschmolzenen"] = {
472461,
472462,
},
["Greifgreifer 9000"] = {
472464,
},
["[DNT] Rage"] = {
472469,
},
["Ekelhafter Treibstoff"] = {
472474,
472475,
472510,
472511,
},
["Bärenzorn"] = {
472476,
472478,
},
["Ensemble: Wahrlich herzliche Schultern"] = {
472477,
},
["Feger der Liebeshexe"] = {
472479,
},
["Schadensklassenmodifikatoren"] = {
472483,
1266068,
1266075,
},
["Feger von Silbermond"] = {
472487,
},
["Feger der Zwielichthexe"] = {
472488,
},
["Feger der Himmelshexe"] = {
472489,
},
["Einstellen"] = {
472491,
472612,
472613,
472614,
},
["[DNT]Radiant Light Cancel Flying Aura"] = {
472502,
},
["[DNT] Drain Reshii"] = {
472503,
},
["Ensemble: Herzliche Schultern der Himmelshexe"] = {
472509,
},
["Ensemble: Herzliche Schultern der Zwielichthexe"] = {
472514,
},
["Vantusrune: Lorenhall"] = {
472516,
1222234,
1222239,
},
["Vantusrune: Befreiung von Lorenhall"] = {
472517,
472534,
472535,
472951,
},
["[DNT] Lifeless"] = {
472520,
},
["Vantusrune: Chromkönig Gallywix"] = {
472521,
472591,
},
["11.1 Delves - Nerubians01 - V05 - Hookshot: Pt 2. Jump Charge (Hufton)"] = {
472522,
},
["Gefängnis des Erderschütterers"] = {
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
["Vom Totheslasor getroffen"] = {
472532,
1216151,
},
["Marmaduke"] = {
472536,
},
["Vantusrune: Strolch und die Gangzwinger"] = {
472541,
472604,
},
["Spielercharakter abschießen"] = {
472543,
},
["Flüchtige Leere"] = {
472547,
472549,
},
["Zorn des Wyvern"] = {
472550,
472552,
},
["Entschärfer steuern"] = {
472557,
472646,
},
["Müll rausbringen"] = {
472565,
472657,
474166,
},
["Auf gelben Knopf hämmern"] = {
472572,
},
["Auf roten Knopf hämmern"] = {
472573,
},
["Auf grünen Knopf hämmern"] = {
472574,
},
["Auf blauen Knopf hämmern"] = {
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
["Entschärfungsprotokoll"] = {
472587,
},
["Failure Damage [DNT]"] = {
472588,
},
["Arkane Strahlung"] = {
472589,
472767,
1219248,
},
["Leere manifestieren"] = {
472590,
472667,
474416,
474417,
474418,
},
["Vantusrune: Mug'Zee, Wachleitung"] = {
472592,
472598,
},
["Vantusrune: Einarmiger Bandit"] = {
472593,
472599,
},
["Vantusrune: Ritzelkrämer Lockenstock"] = {
472594,
472600,
},
["Vantusrune: Stix Kojenschrotter"] = {
472595,
472601,
},
["Vantusrune: Rik Resonanz"] = {
472596,
472602,
},
["Vantusrune: Kessel des Gemetzels"] = {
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
["Schweinschreiter"] = {
472639,
472640,
},
["Profitmaximierbergbaubot M.A.X. 9000 einsetzen"] = {
472641,
472643,
472644,
472645,
472851,
},
["Test Hotfix bug 10/2/24"] = {
472655,
},
["Erpressung"] = {
472659,
1224443,
},
["Böenschlag"] = {
472663,
},
["Blitzbö"] = {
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
["Holding Remote Control [DNT]"] = {
472680,
472698,
1215166,
},
["Spielercharakter abgeschossen"] = {
472684,
},
["Flotte Sohle aufs Parkett legen"] = {
472693,
},
["Schöpfung ermächtigen"] = {
472700,
},
["Helfer"] = {
472701,
},
["Umbralwelle"] = {
472706,
474422,
474423,
474425,
1214546,
1214550,
1214608,
},
["Panzerdeckung"] = {
472707,
472708,
472710,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Punkteaushang"] = {
472711,
},
["Einsatz erhöhen"] = {
472718,
472720,
472721,
},
["Polierte Schuhe"] = {
472719,
},
["Knallbonbon"] = {
472725,
},
["Pferdehaarleine"] = {
472729,
472731,
},
["Entkräftendes Kreischen"] = {
472732,
472733,
472736,
472739,
472791,
474170,
1219491,
},
["4r831755CHU7Z-Inspektion"] = {
472737,
472748,
},
["Knallbonbon ziehen"] = {
472738,
},
["Spritzender Auswurf"] = {
472745,
472746,
472747,
472754,
472758,
474129,
},
["Die Lied des Wellenbrechers"] = {
472752,
},
["In Käferteile zerteilen"] = {
472756,
},
["Goblinkiste werfen"] = {
472760,
},
["Leerenextraktion"] = {
472764,
1322632,
},
["Schleimiger Spritzer"] = {
472768,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["Behälter mit hochprofitablem Schlick"] = {
472770,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["Kiste mit mäßig profitablem Schlick"] = {
472772,
},
["Schachtel mit leicht profitablem Schlick"] = {
472773,
},
["[DNT] Eingebetteter Kristall"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Verspritzte Galle"] = {
472776,
472777,
},
["Spark Visual [DNT]"] = {
472778,
},
["Outline Validation [DNT]"] = {
472780,
},
["Marke: Schock"] = {
472783,
},
["Boshafter Schockblitz"] = {
472784,
},
["Sturm geladen"] = {
472787,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Wuchtiger Ruck"] = {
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
["Brannspringen"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Kill Credit: Tafel"] = {
472804,
},
["Ermüdender Entzug"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Profitmaximierbergbaubot M.A.X. 9000"] = {
472814,
},
["Regelmäßiger Flammenwerferschaden"] = {
472816,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["Marke: Flamme"] = {
472828,
},
["Münze"] = {
472830,
},
["Marke: Münze"] = {
472832,
},
["Marke: Bombe"] = {
472837,
},
["Brandbombardement"] = {
472839,
472844,
472845,
472846,
472847,
},
["Verpasster Ruck"] = {
472841,
},
["Messerwürgerbruch"] = {
472843,
},
["Nettes Seilkunststück"] = {
472848,
473716,
473721,
474076,
},
["Bombenmarke einwerfen"] = {
472868,
},
["Unterstützung: Leerenriss"] = {
472869,
},
["Überlebensnotizen des Entdeckers"] = {
472873,
472874,
},
["Annäherungsaufladung"] = {
472875,
472884,
472887,
472890,
},
["Alle Spawns aufräumen"] = {
472876,
},
["Schockmarke einwerfen"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["Flammenmarke einwerfen"] = {
472886,
},
["Knochenhacker"] = {
472888,
474065,
},
["Münzmarke einwerfen"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["G.R.A.V.-Handschuh"] = {
472908,
472909,
472914,
473039,
473044,
473050,
},
["80 Prozent Gesundheit"] = {
472911,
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
["Jäger - Rudelführer - Bärenbeschwörung - Auflösen"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Schock und Flamme"] = {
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
1278071,
1278239,
},
["Zufälliger Arkanstrahl - Visual"] = {
472950,
},
["Schließkassette der Nemesis"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["Fahrzeugleiste - Vorwärts"] = {
472968,
},
["Haften"] = {
472970,
473006,
473007,
473008,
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
["Breeeennt!"] = {
472989,
},
["Reputation"] = {
472995,
1249784,
1260591,
},
["Lehrensuche löschen"] = {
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
["Portal nach Mmarl"] = {
472997,
},
["Dynamitbeladene Spule"] = {
472999,
473027,
},
["Premiumwährungsspule"] = {
473002,
},
["[DNT] Mech Debuff"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["Explosives Schrapnell"] = {
473009,
},
["Premiumwährung"] = {
473017,
},
["Ensemble: Glänzende Gewänder der Himmel"] = {
473025,
},
["Ensemble: Strahlende Gewänder der Himmel"] = {
473026,
},
["Münze und Schock"] = {
473029,
473142,
473143,
474664,
},
["Dominierender Rhythmus"] = {
473035,
473037,
1216646,
},
["Durchbohrende Wurzel"] = {
473046,
473047,
},
["Rauschende Flut"] = {
473051,
473052,
},
["Erfrischungen suchen"] = {
473056,
},
["Blutbiss"] = {
473067,
},
["Leichenreiniger"] = {
473069,
},
["Den Sumpf erwecken"] = {
473070,
473081,
},
["Blutspeien"] = {
473071,
473076,
},
["Kochendes Schwarzblut"] = {
473072,
},
["Unterhaltung bieten!"] = {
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
["Säureleck"] = {
473086,
},
["Nistende Bombenhülsen"] = {
473087,
},
["Tollwütige Flamingos"] = {
473088,
},
["Abgelaufenes Essen"] = {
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
["Schlammlawine"] = {
473112,
473114,
473116,
473126,
1217802,
},
["Schaufel der Deckhand"] = {
473118,
},
["Ruder der Deckhand"] = {
473120,
},
["Sturmerprobter Kopfabtrenner des Plünderfürsten"] = {
473121,
},
["Sturmerprobtes Rapier des Plünderfürsten"] = {
473122,
},
["Sturmerprobter Entersäbel des Plünderfürsten"] = {
473123,
},
["Sturmerprobtes Siegel des Plünderfürsten"] = {
473124,
},
["Sturmerprobte Handkanone des Plünderfürsten"] = {
473125,
},
["Felsenhund Mica"] = {
473127,
},
["Geplünderter Papagei"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["Bombenhaufen"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["Sowiezis altmodischer Wellenbrecher"] = {
473137,
},
["Kristallmatrixausrichtung"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Pilotenlichtaufladung"] = {
473147,
},
["Scheinwerfer (skaliert für Kreatur)"] = {
473150,
},
["Explored (DNT)"] = {
473151,
},
["Flaschenstein"] = {
473162,
473163,
},
["Hyperspule"] = {
473164,
},
["Rasche Extraktion"] = {
473168,
473176,
473177,
},
["Ölig satt"] = {
473173,
473181,
473183,
473184,
},
["Schlagring"] = {
473179,
},
["Bronzegoblinwellenschredder"] = {
473188,
},
["Azeriteruption"] = {
473196,
473198,
1213138,
1227386,
},
["Trophäe platzieren"] = {
473204,
1226254,
1226257,
1226258,
},
["Unheimliche Präsenz"] = {
473206,
},
["Summon Slimes [DNT]"] = {
473208,
},
["Gewompt!"] = {
473209,
},
["Aktivieren - Runenschmettern"] = {
473210,
},
["Donnerstockbeschuss"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Maximale Leistung"] = {
473227,
},
["Hot Rod beschwören, zurücksetzen 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Unterstützer zusammenrufen"] = {
473239,
},
["Schlagzeilenramme"] = {
473242,
473243,
473246,
},
["RP Scene 0001 Jetpacks"] = {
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
["Mengenzerstreuung"] = {
473258,
},
["Gebundenen Kriecher beschwören"] = {
473272,
},
["Gebundenen Beobachter beschwören"] = {
473274,
},
["Erfindungen aktivieren!"] = {
473276,
1215199,
1221320,
},
["Bronzebarts Braunbär"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["Wellenwirbler 2000"] = {
473282,
},
["Gefährliches Wrack"] = {
473284,
},
["Exzessive Elektrifizierung"] = {
473287,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["Wanderer Liu"] = {
473300,
},
["[DNT] Geological Report"] = {
473301,
},
["Landratte"] = {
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
["Bärenkostüm"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["Zäher Schlamm"] = {
473330,
473332,
473343,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Verstärkter Blitzangriff"] = {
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
["Wyvernkostüm"] = {
473340,
},
["die Geschätzte"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Regelmäßiges Schwarzblutgeschoss"] = {
473346,
},
["Blutfreisetzung"] = {
473347,
473348,
1270258,
1270261,
},
["Elektrozermalmen"] = {
473351,
473836,
473838,
},
["Pheromonzerstäuber"] = {
473352,
473353,
474033,
474034,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["Portal nach Westfall"] = {
473366,
474319,
},
["Präzision des Adlers"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["Spannungsteilung"] = {
473376,
},
["Kugelhölle"] = {
473378,
},
["[DNT] Artifact Visible"] = {
473381,
},
["Ohne Zielfernrohr"] = {
473385,
},
["Schrottschuss"] = {
473388,
1218448,
},
["Schützende Leere"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["Für Zauberwirken rekonfigurieren"] = {
473400,
},
["Für Nahkampf rekonfigurieren"] = {
473401,
},
["Betrüger!"] = {
473402,
},
["G.O.L.E.M. Jr."] = {
473407,
},
["Minenfeld"] = {
473415,
1283525,
1283529,
1283552,
1283564,
1283614,
1289671,
1289750,
},
["Kristall untersuchen"] = {
473418,
},
["Alleria während eines Angriffs beschwören"] = {
473422,
},
["Alleria während eines Angriffs"] = {
473423,
},
["Finsternis folgen"] = {
473430,
},
["Zischsaft"] = {
473434,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["Teleport - Tor der Untergehenden Sonne"] = {
473442,
473542,
},
["Teleport - Mogu'shanpalast"] = {
473444,
473559,
},
["Teleport - Scharlachrote Hallen"] = {
473445,
473560,
},
["Teleport - Scharlachrotes Kloster"] = {
473446,
473562,
},
["Teleport - Scholomance"] = {
473447,
473563,
},
["Teleport - Shado-Pan-Kloster"] = {
473452,
473564,
},
["Teleport - Belagerung des Niuzaotempels"] = {
473455,
473565,
},
["Teleport - Brauerei Sturmbräu"] = {
473456,
473566,
},
["Teleport - Tempel der Jadeschlange"] = {
473457,
473567,
},
["Teleport - Mogu'shangewölbe"] = {
473458,
473569,
},
["Teleport - Herz der Angst"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Teleport - Terrasse des Endlosen Frühlings"] = {
473462,
473572,
},
["Teleport - Thron des Donners"] = {
473463,
473573,
},
["Teleport - Schlacht um Orgrimmar"] = {
473465,
473575,
},
["Garstkiemengestank"] = {
473468,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["'Finsternis folgen' abbrechen"] = {
473471,
},
["Janis Müllhaufen"] = {
473472,
},
["Gammelige Garstkieme"] = {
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
["Überladung des Sogs"] = {
473489,
},
["Aus dem Tod, Leben."] = {
473491,
1221200,
},
["Walzen drehen"] = {
473492,
},
["Schlechte Medizin"] = {
473494,
1244943,
},
["Hat vor Kurzem betrogen"] = {
473497,
},
["Himmelsdorn reiten"] = {
473502,
473503,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Ölgetränkt"] = {
473507,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Schmaus der Verdammten"] = {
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
["Pssssst!"] = {
473518,
},
["Windläuferköcher"] = {
473523,
},
["Leerer Tank"] = {
473531,
1214332,
},
["Beute untersuchen"] = {
473535,
},
["Quelle der Dunkelheit"] = {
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
["Schläfriger Liu"] = {
473547,
},
["Nullbombe"] = {
473548,
1215922,
1215929,
1215932,
1215937,
1215941,
1215949,
1219334,
1243600,
1243619,
1244594,
},
["R.D.F.F.K."] = {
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
["Aufzug nach unten"] = {
473582,
},
["Runen des Abschieds"] = {
473585,
},
["Kammer verlassen"] = {
473586,
},
["Batterie tragen"] = {
473587,
473592,
473807,
1294429,
},
["Hält Scharfschützengewehr"] = {
473593,
},
["Schatz!"] = {
473597,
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
["Dunkelwandler"] = {
473627,
},
["Geladene Batterie werfen"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["Wartungsintensiv"] = {
473636,
473638,
},
["Zerschmetterte Phiole"] = {
473648,
473649,
},
["Rummelfieber!"] = {
473655,
473797,
1218060,
},
["Leerenspeer"] = {
473661,
1223889,
},
["Pulsierendes Kreischen"] = {
473663,
473668,
473672,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["Prismatische Scheibe"] = {
473675,
},
["Bärenansturm"] = {
473677,
473678,
},
["Bärenstampfen"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["Zahnradsturm"] = {
473684,
473686,
},
["Kinetisches explosives Gel"] = {
473688,
473690,
473713,
473719,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Elektrogeladene Geräte"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["Elektrogeladene Pistole"] = {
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
["Beschädigter Sprengkörper"] = {
473738,
},
["Meeksi Wuschelpelz"] = {
473739,
},
["Totale Dunkelheit"] = {
473740,
473769,
},
["Meeksi Weichtatz"] = {
473741,
},
["Meeksi Rolltatze"] = {
473743,
},
["Meeksi Teebüschel"] = {
473744,
},
["Meeksi Bräudieb"] = {
473745,
},
["Macht verwenden"] = {
473746,
},
["Konsole einschalten - KIzauber"] = {
473749,
},
["Schneller Tritt"] = {
473753,
},
["Übung beginnen"] = {
473760,
473761,
473762,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["Die Flucht - Finale"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["Feuer austreten"] = {
473770,
},
["Spaltendes Schlitzen"] = {
473772,
},
["Müllbeutel durchsuchen"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Konsole einschalten"] = {
473775,
},
["Stinkende Fontäne"] = {
473776,
473782,
473784,
473786,
},
["Kobaltblaue Uhrwerkstracht"] = {
473777,
},
["Goldene Uhrwerkstracht"] = {
473778,
},
["Grüne Uhrwerkstracht"] = {
473779,
},
["Violette Uhrwerkstracht"] = {
473780,
},
["Macht verwenden - KIzauber"] = {
473783,
},
["Katze gerettet!"] = {
473785,
},
["Rummelrabatz"] = {
473791,
},
["Taplist Aura [DNT]"] = {
473792,
},
["Rummelrabatz!"] = {
473793,
473796,
},
["Spawn Rare [DNT]"] = {
473798,
},
["SCHROTT beendet"] = {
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
["Batterie fallen lassen"] = {
473808,
473809,
},
["Aura des Zeloten"] = {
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
["Offensiv: Aura des Zeloten"] = {
473811,
},
["Zelotenpein"] = {
473816,
473817,
473821,
473825,
1214911,
},
["Leere kanalisieren"] = {
473829,
1251403,
},
["Narathe beschwören"] = {
473833,
},
["Narathes Schutz"] = {
473834,
1221590,
},
["Winde nach backbord"] = {
473842,
},
["Winde nach steuerbord"] = {
473843,
},
["Schattenreißen"] = {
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
["Wilde alabasterfarbene Kampfschildkröte"] = {
473861,
},
["Schlabberstampfer"] = {
473876,
},
["Vollgeschlabbert"] = {
473878,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Reschlabbifizierung"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Schlabbsorptionsschild"] = {
473904,
1297307,
},
["Urtum der Lehren"] = {
473909,
},
["Leerenverteidigungsmatrix platzieren"] = {
473917,
},
["Schleim ausstoßen"] = {
473924,
473925,
473927,
},
["Grüne Uhrwerkvorrichtungenkollektion"] = {
473926,
},
["Teufelsverfolgung"] = {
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
["Aufziehwauwau"] = {
473942,
},
["Aufziehbello"] = {
473945,
},
["Essenz fleddern"] = {
473949,
473950,
},
["\"Knuddelente\""] = {
473953,
},
["Flammenlaser einsetzen"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["Feuerlaser"] = {
473957,
473958,
473979,
},
["Kartenhai"] = {
473961,
473964,
473973,
},
["Essenzsuche"] = {
473967,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["Koboldpriesterfreund"] = {
473974,
},
["Kaja'Cola X-trem"] = {
473977,
},
["Megadose Kaja'Cola X-trem"] = {
473978,
},
["Multipack Kaja'Cola"] = {
473980,
473981,
473985,
},
["Schützende Rinde"] = {
473992,
},
["Schwarzblutblitz"] = {
473993,
},
["Orgrimmarexpress"] = {
473999,
474000,
1293517,
},
["Bohrbeben"] = {
474004,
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
["Beschwerdebehältnis 9000"] = {
474020,
474058,
},
["Spieleraussehen kopieren"] = {
474022,
},
["Ultrapasteurisierter Fleischersatz"] = {
474023,
474027,
1220579,
},
["Auf Kiste setzen"] = {
474024,
474139,
1215460,
1223054,
1244066,
1244080,
1281675,
},
["Kiste der Arathi"] = {
474025,
},
["Kundenbergungsharpunen"] = {
474029,
474030,
},
["Leerenschmettern"] = {
474031,
474032,
1239663,
1239667,
1240989,
},
["Verbleibende Leerenenergie"] = {
474044,
},
["Hügellandexpress"] = {
474066,
474077,
474078,
},
["Zauberwarteschlange: Bronzebarts Braunbär"] = {
474067,
},
["Giftiger Rotz"] = {
474069,
474072,
},
["Zauberwarteschlange: Blitzverbindung"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Zum Hügelland teleportieren"] = {
474073,
},
["Wuchtiges Hacken"] = {
474075,
},
["Schwarzblutsammler"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["Prismatischer Schnappdrache"] = {
474086,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["Kerze läutern"] = {
474091,
474093,
474094,
474120,
},
["Septisches Anschwellen"] = {
474092,
474098,
474125,
},
["Abfallentsorgungslizenz"] = {
474096,
},
["Müllrückstoß"] = {
474097,
},
["Vorratskiste von Heilsturz"] = {
474100,
},
["Blutgeschoss 3"] = {
474101,
},
["Fluch der Dunkelheit"] = {
474102,
474105,
474151,
1215803,
1215849,
1219505,
1253834,
},
["Türkises Schnappdrachenleckerli"] = {
474103,
},
["Matschiges Schnappdrachenleckerli"] = {
474106,
},
["Tintiges Schnappdrachenleckerli"] = {
474108,
},
["In Kaja'Cola geschmortes Schnappdrachenleckerli"] = {
474109,
},
["Sturmerfülltes Schnappdrachenleckerli"] = {
474110,
},
["Majestätisches Schnappdrachenleckerli"] = {
474111,
},
["Blutrotes Schnappdrachenleckerli"] = {
474112,
},
["Sandiges Schnappdrachenleckerli"] = {
474113,
},
["Kanister des Mechmeisteringenieurs"] = {
474119,
474130,
474140,
1216391,
},
["Brisenfeder rufen"] = {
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
["Münzgeschoss 3"] = {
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
["Heilsturzkiste abstellen"] = {
474144,
},
["Heilsturzkiste werfen"] = {
474145,
},
["Noire Royale"] = {
474147,
1215104,
1215125,
1215147,
},
["Massenblüte"] = {
474149,
},
["Warbreaker FX TEST"] = {
474158,
},
["Zäher Biss"] = {
474160,
},
["Abfall"] = {
474165,
},
["Schwarzblut fallen lassen"] = {
474200,
474205,
},
["Giftige Zusätze"] = {
474203,
474209,
474211,
474212,
},
["Transkribiertes Tagebuch aus Kul Tiras erschaffen"] = {
474207,
},
["Hält kaum zusammen"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["Schwarzinfusion"] = {
474238,
1216919,
1217464,
1230289,
1230557,
1230560,
},
["Leerer Magen"] = {
474251,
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
["Geschütze überladen"] = {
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
["Bohrschlag"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Instabile Formel"] = {
474282,
474283,
},
["Mummraserei"] = {
474285,
},
["Schwungrad"] = {
474289,
474291,
474301,
474302,
},
["Teerfass abstellen"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Absolute Finsternis"] = {
474305,
},
["Sofortiger Tod"] = {
474307,
},
["Abgrundgriff"] = {
474312,
474314,
474317,
474320,
474321,
474325,
474326,
474329,
474332,
},
["[DNT] Reset Camp Assignment Quest Spell"] = {
474323,
},
["ReverseCast: Challenge Matriarch [DNT]"] = {
474327,
474328,
},
["Schreddifizierung"] = {
474336,
474337,
1219721,
},
["Wuterzeugung"] = {
474340,
},
["Aufladeprotokoll"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["Sägeklinge der Schreddifizierung"] = {
474350,
474351,
},
["[DNT]Void Wall"] = {
474358,
},
["Drohnen einsetzen"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["Verlorener-Verstand-Folgenanzeige"] = {
474368,
},
["Drängeln und drücken"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Ritzelreiber"] = {
474406,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["Optional Credit [DNT]"] = {
474411,
},
["Asche verstreuen"] = {
474413,
474433,
474443,
},
["Energieabsorbierer"] = {
474415,
},
["Tiefenforscherverkleidung"] = {
474420,
},
["Kanisterstrahlung"] = {
474424,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Requisite - Palme 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Requisite - zerstört"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["Gerissenheit"] = {
474440,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Nemesis-Angreifer zurückgeschlagen"] = {
474446,
1255265,
},
["Kanisterdetonation"] = {
474447,
},
["Rumpelnder Einschlag"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Megaschlag"] = {
474451,
474453,
},
["Finger von Gul'dan"] = {
474457,
474462,
1218203,
},
["Wie schick!"] = {
474460,
474468,
},
["Regenerierender Schock"] = {
474463,
},
["Leicht verstrahlt"] = {
474467,
474470,
},
["Immunität gegen 'Abgrundgriff'"] = {
474469,
},
["Handlanger des Garbagio"] = {
474471,
},
["Exquisite Schließkassette"] = {
474472,
474474,
},
["Verlockung der Leere"] = {
474475,
474482,
},
["Startenergie"] = {
474477,
1253889,
1253919,
},
["Energieschub durch Aufladen"] = {
474479,
},
["Instabiler Mech"] = {
474480,
},
["Auflader"] = {
474488,
},
["Frisch abgetrocknet"] = {
474491,
474493,
},
["Abstoßendes Schmettern"] = {
474496,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Mengenbeseitiger"] = {
474514,
474517,
},
["Herzstillstandsgift"] = {
474515,
1216589,
1216590,
1223560,
1223607,
1266545,
},
["Taucheranzug"] = {
474520,
474533,
},
["Packende Geisterhand"] = {
474522,
474523,
474531,
474537,
},
["Schreckliche Wunden"] = {
474526,
1223676,
1253954,
1278133,
1303804,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["Kreis der Wildnis"] = {
474530,
},
["Superflieger"] = {
474535,
1218205,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Requisite - Treffer erlitten"] = {
474538,
},
["Kreis der Himmel"] = {
474541,
},
["Lebenskraft des Bären"] = {
474542,
},
["Tödliche Linie"] = {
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
["Wiederholbares Ereignis - Durchtriebene Duos - Requisite - Blumentopf 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Silberne Gleitscheibe"] = {
474560,
},
["Gestohlene Gleitscheibe"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Große Implosion"] = {
474575,
474647,
474649,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Requisite - Palmenlampe"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["Pneumatische Stiefel"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["Mondfestgewand"] = {
474638,
},
["Mondfestgewand - Pink"] = {
474639,
},
["Mondfestgewand - Violett"] = {
474640,
},
["Mondfestgewand - Türkis"] = {
474641,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["Unterstützung: Brisenfeder rufen"] = {
474653,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Aessinas Erneuerung"] = {
474678,
474683,
},
["Elektrogeladener Impuls"] = {
474687,
},
["Grumpling freischalten"] = {
474688,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Grumpling beschwören"] = {
474690,
},
["Grumplinge beschwören"] = {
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
["Giftschnecke"] = {
474700,
474702,
474709,
1217352,
},
["Der beste Angriff"] = {
474710,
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
["Leere geläutert"] = {
474725,
},
["Jemandes Einfluss"] = {
474726,
},
["Dämonenaura"] = {
474741,
},
["Inhyldirs Ansturm"] = {
474745,
},
["Einsamer Begleiter"] = {
474746,
474747,
474751,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["Elektrogeladener Schild"] = {
474755,
1222948,
},
["Szene mit Renzik und Gazlowe"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Expresslieferung"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Fokus des Sukkubus"] = {
734275,
1213827,
},
["Peitschenhieb"] = {
789793,
},
["Leuchtende Offenbarung"] = {
936051,
1049296,
},
["Teufelsdurchdrungene Fracht"] = {
1201553,
1217099,
1217100,
1219631,
},
["Klippenspannerjunges verängstigen"] = {
1213135,
},
["Aura des verängstigten Wyvernjungen"] = {
1213137,
},
["Pulsierendes Azerit"] = {
1213142,
},
["Faulsäure"] = {
1213150,
1213151,
1213152,
},
["Elektrisierter Boden"] = {
1213153,
1213154,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Goldrückgabe"] = {
1213162,
},
["Harpunendurchbohren"] = {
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
["Harpune wieder aufladen"] = {
1213179,
1213182,
},
["Harpune wieder unter Druck setzen"] = {
1213181,
},
["Goldene Aura"] = {
1213193,
1216798,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Goldene Hybris"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Fragment nehmen"] = {
1213203,
1213216,
1213217,
1213219,
},
["Experimenteller Fehlschlag"] = {
1213205,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["Verzaubertes Gold"] = {
1213239,
},
["[DNT] Ping Nearby"] = {
1213249,
1214074,
1223228,
1237126,
},
["Schlagbohrer"] = {
1213270,
},
["Instabile Ausgrabung"] = {
1213285,
1213320,
},
["Tank unter Druck setzen"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Dr. Schrottheil"] = {
1213303,
1213423,
1213424,
1213431,
1214057,
1214140,
1214908,
},
["Blitzknall"] = {
1213327,
},
["Klassischer Tiefenforscherspruch"] = {
1213330,
},
["Angefügt"] = {
1213337,
1215597,
},
["Glas"] = {
1213338,
1217728,
1217729,
},
["Manuelle Abschaltung"] = {
1213345,
},
["Pilot von Mister TIEFENFORSCHER"] = {
1213350,
1220967,
1220969,
},
["Kreischsäge"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["Alphasystem"] = {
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
["Massiver Schock"] = {
1213374,
},
["RP-Sprechblase über Gazlowe"] = {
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
["Teufelsfeuerkugel"] = {
1213409,
1220578,
1220580,
1263156,
},
["Geisel anpingen"] = {
1213416,
},
["Kodex des Archivars"] = {
1213428,
},
["Starke Augen"] = {
1213430,
},
["Spiegelkabinettlinse"] = {
1213432,
1213433,
1213434,
1214603,
},
["Klemmbrett und Feder halten"] = {
1213435,
1217298,
1224427,
},
["Goblinglibbergranate"] = {
1213436,
1213437,
1213438,
1214609,
},
["WoW Remix: Legion"] = {
1213439,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Ich durchdrehen"] = {
1213497,
1217971,
},
["Anhängen"] = {
1213508,
1215345,
1215599,
},
["Glyphe 'Zwielichtpistolenschuss'"] = {
1213512,
1213567,
1213581,
},
["Glyphe 'Goldpistolenschuss'"] = {
1213514,
1213568,
1213582,
},
["Glyphe 'Admiralpistolenschuss'"] = {
1213515,
1213569,
1213583,
},
["Glyphe 'Aschenwindpistolenschuss'"] = {
1213517,
1213556,
1213561,
},
["Lied des Glaubens"] = {
1213528,
},
["Teleport nach Lorenhall"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["Energetisierender Riss"] = {
1213543,
},
["Beständige Glyphenvorlage"] = {
1213549,
},
["Automatischer Fußbombenspender"] = {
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
["Mechasaurus-Schnellbaukasten"] = {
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
["Geheiligte Beobachtung"] = {
1213557,
},
["Glyphe 'Blutsegelpistolenschuss'"] = {
1213570,
1213584,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Perfekte Instinkte"] = {
1213597,
},
["Geheiligte Auslegung"] = {
1213612,
1213974,
},
["Elektroentladung"] = {
1213614,
1213618,
},
["Verstohlenheitsschlag"] = {
1213615,
1213703,
1284123,
},
["22H-Rennreifen"] = {
1213620,
},
["Raketenregen"] = {
1213621,
1213642,
1213648,
1213654,
1213667,
1213668,
},
["Anfängerset des Tiefenforschers"] = {
1213630,
1246296,
1269869,
1298425,
},
["Tiefenforschertasche der kosmetischen Überraschung"] = {
1213632,
1246295,
1269871,
1298426,
1316982,
},
["Verschlingerdämonenjäger"] = {
1213636,
1256964,
1256968,
},
["Große Schmetterei"] = {
1213641,
},
["Elektrische Felder"] = {
1213652,
},
["Unzufriedener Gast"] = {
1213658,
},
["Dekorativer Gartenflamingo"] = {
1213663,
},
["Toxingeißel"] = {
1213671,
},
["Poltergeistjagd"] = {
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
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["Erdmalmer"] = {
1213694,
1213695,
1215850,
1215852,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Nicht erhörter Anruf"] = {
1213700,
1213838,
},
["Zeppelinbeschuss"] = {
1213704,
1213772,
1213790,
},
["[UNUSED] Jumbo Void Laser"] = {
1213750,
},
["Sakraditkompass"] = {
1213753,
},
["Kernwiederverwertungseinheit"] = {
1213757,
1213758,
1213760,
1214704,
1214741,
},
["Notfallheilungsbot"] = {
1213764,
},
["AI Brains - Talk, Question, Yes, No - Pt 02  [DNT]"] = {
1213765,
1282473,
},
["Summon Object (DNT)"] = {
1214194,
},
["AI Brains - Talk, Question, Yes, No - Pt 01 - Breakable [DNT]"] = {
1213766,
1284816,
},
["Beobachtungen des Archivars"] = {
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
["Hoffnungsloser Fluch"] = {
1213776,
1289690,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Spirituelle Präsenz"] = {
1213779,
1213780,
1250990,
1265128,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["Turm"] = {
1213783,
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
["Grün gefärbt"] = {
1213794,
1214330,
},
["Lila gefärbt"] = {
1213796,
1214333,
},
["Genagelt"] = {
1213803,
},
["Nagelpistole"] = {
1213805,
},
["Kann Metamorphose"] = {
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
["Knisterschrei"] = {
1213821,
},
["Hart färben und sterben"] = {
1213823,
1213824,
1213825,
},
["Krabblerbiss"] = {
1213831,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Müll - Highlight"] = {
1213836,
},
["Energieschloss"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Ensemble: Unentzündeter wachsgewobener Schmuck"] = {
1213839,
},
["Ensemble: Mykonische Schale"] = {
1213840,
},
["Ensemble: Ketten des stygischen Meers"] = {
1213842,
},
["Ensemble: Aegis der verborgenen Sterne"] = {
1213843,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Überschüssige Post"] = {
1213857,
},
["Arsenal: Waffen von Heilsturz"] = {
1213858,
},
["Öliges Ärgernis"] = {
1213859,
1213860,
1214576,
},
["Ritzelfix' feuriger Abgang"] = {
1213865,
},
["Tschöhö"] = {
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
["Post austragen"] = {
1213883,
1213911,
1213920,
1213942,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Teebüschelzähmer"] = {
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
["Elendes Speien"] = {
1213928,
1213932,
1213959,
1213961,
},
["Vollbauchrolltatze"] = {
1213933,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["Menge auseinandertreiben"] = {
1213950,
},
["Auf unzuverlässigem Goblinwellenschredder reiten"] = {
1213954,
},
["Geschmolzene Kanone"] = {
1213965,
1213969,
1214043,
1216244,
1216275,
},
["Schwarzblutkanone"] = {
1213966,
1214025,
},
["Archivierungsprotokoll"] = {
1213973,
},
["Hymne der Flamme"] = {
1213975,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Sprengstoff der Düsternisverschmolzenen"] = {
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
["Detonation der Düsternisverschmolzenen"] = {
1213988,
},
["[DNT] Panic Portal"] = {
1213989,
},
["Voltaisches Abbild"] = {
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
["Elektroschild"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["Ausfrieren"] = {
1214015,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Leistungsabfall"] = {
1214022,
1215376,
1215382,
1215541,
},
["Loser Haken"] = {
1214023,
},
["Netzbombe tragen"] = {
1214026,
},
["Sturmangriffsziele zerstören"] = {
1214030,
1214031,
},
["Ätherische Fesseln"] = {
1214032,
1214034,
1214038,
1282054,
1282055,
},
["Sturmgebrannte Beute"] = {
1214033,
},
["Strom angeschlossen"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Energie zu Schilden umleiten"] = {
1214052,
1217667,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Bräusteins Untergeordnete"] = {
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
["Territorialer Schrei"] = {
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
["Lorenhall - Kaja'mit - Zauberwirker"] = {
1214106,
},
["Lorenhall - Kaja'mit - Nahkampf"] = {
1214107,
},
["Lorenhall - Kaja'mit - Distanz"] = {
1214108,
},
["Lorenhall - Kartelle - Distanz"] = {
1214109,
},
["Lorenhall - Kartelle - Zauberwirker"] = {
1214111,
},
["Lorenhall - Kartelle - Nahkampf"] = {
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
["Lorenhall - Kaja'mit - persönlichen Boss beschwören"] = {
1214116,
},
["Lorenhall - Kartelle - persönlichen Boss beschwören"] = {
1214119,
},
["Aufsteigende Macht"] = {
1214123,
1220717,
},
["Tretbare Zeitbombe"] = {
1214126,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Ratten-tastische Töne"] = {
1214129,
1214134,
},
["Zeitgesteuerte Explosion"] = {
1214130,
},
["Megamechakräfte kombinieren"] = {
1214131,
},
["Lodernder Einschlag"] = {
1214133,
1217351,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Julzeitträume"] = {
1214142,
},
["Zeitbombenwerfer"] = {
1214147,
1214148,
1214149,
1217885,
},
["Medium"] = {
1214153,
1214154,
1214219,
1253625,
1253637,
1253654,
1253656,
1266599,
1270600,
1292463,
},
["Der Jastordiamant"] = {
1214161,
1214822,
},
["Weapons [DNT]"] = {
1214167,
},
["[DNT] Give Snapdragon Treat"] = {
1214175,
},
["Fackellicht"] = {
1214180,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["ALT ALT"] = {
1214189,
},
["Test Removal (DNT)"] = {
1214191,
},
["Netz laden"] = {
1214192,
},
["Mailroom Flavor - Mail Chute 01 - Activate Object [DNT]"] = {
1214193,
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
["Gestohlene Waren"] = {
1214202,
1214231,
},
["Relikt versiegeln"] = {
1214203,
1216190,
},
["Schamanenverstärkung"] = {
1214207,
},
["Dunkle Dämpfe"] = {
1214209,
},
["Übungskampf"] = {
1214210,
1224699,
1224707,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Kraterbildung"] = {
1214217,
1214222,
1214226,
},
["Fernsteuerungsteleporter"] = {
1214227,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Panzerung der Armageddonklasse"] = {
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
["Wurzelwall"] = {
1214237,
},
["Schale härten"] = {
1214238,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Kaja'Macht"] = {
1214250,
1214252,
1219679,
},
["Nimmt Bestellungen auf"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["Begeistert!"] = {
1214260,
},
["Gedankenstoßstrahl"] = {
1214262,
1214344,
},
["Schleimgeysir"] = {
1214264,
},
["Schwarzblutspritzer"] = {
1214265,
1214267,
},
["Landungseffektwähler"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Sakraditchronik"] = {
1214287,
},
["Konzentration des Schmiedemeisters"] = {
1214288,
},
["Leerensammler"] = {
1214311,
1214312,
},
["Wegstoßen!"] = {
1214313,
1214314,
1223347,
1223407,
},
["Leerensporensammler"] = {
1214316,
},
["Erdungsblitz"] = {
1214317,
1214318,
1214319,
1214320,
},
["Entfernt Apparat der Schattenwache"] = {
1214321,
},
["Miniatursplitter des amorphen Relikts"] = {
1214334,
},
["[DNT] Destroy Items"] = {
1214335,
1214461,
1221459,
1221460,
1224575,
1246565,
},
["Splitter des Pfeilspitzengötzen aus Porzellan"] = {
1214336,
},
["Bomben legen"] = {
1214337,
},
["Bombenhaufenexplosion"] = {
1214338,
1214341,
1214343,
},
["Splitter des nicht so unverwüstlichen Eisengötzen"] = {
1214339,
},
["Kuriositätensplitter"] = {
1214342,
},
["Revolution!"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1214356,
1248331,
},
["Massive Splitter des amorphen Relikts"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["[DNT] Game Points"] = {
1214354,
},
["Ephemeraverschiebung"] = {
1214358,
1214367,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["Schwarzblutwelle"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["TOTALE ZERSTÖRUNG!!!"] = {
1214369,
1214448,
1214590,
1230347,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Hält Chons Gebräu"] = {
1214396,
1214516,
1214517,
},
["Hält Chens Gebräu"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Rad einstellen"] = {
1214433,
1214452,
},
["Ensemble: Gewänder des Runenschreibers"] = {
1214435,
},
["Ensemble: Blutspäherrüstung"] = {
1214436,
},
["Ensemble: Ornat des Hydraschlächters"] = {
1214437,
},
["Ensemble: Rüstung des Gezeitenbrechers"] = {
1214438,
},
["Ensemble: Gewand des abenteuerlustigen Lampenanzünders"] = {
1214439,
},
["Ensemble: Gewand des geheiligten Reisenden"] = {
1214441,
},
["Dämonenfeuerinfusion"] = {
1214442,
},
["Ensemble: Gemütliche Kleidung des Strandparadieses"] = {
1214443,
},
["Ensemble: Sonnengetränkte Kleidung"] = {
1214444,
},
["Ensemble: Kleidung des eingerosteten Rabauken"] = {
1214445,
},
["Ensemble: Gemütliche Kleidung des Südmeerkreuzfahrers"] = {
1214446,
},
["Ensemble: Bergungsausrüstung"] = {
1214447,
},
["[DNT] Give Meat"] = {
1214449,
},
["Ensemble: Uniform des erweckten Botschafters"] = {
1214450,
},
["Arthas Transform [DNT]"] = {
1214456,
1216626,
1218333,
},
["Blutwirbler"] = {
1214458,
1214812,
},
["Trickschuss"] = {
1214464,
1214468,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["Leerenleine"] = {
1214469,
1247512,
1250719,
1282779,
1282783,
},
["Heilendes Gebet"] = {
1214471,
},
["Übungsstoß"] = {
1214474,
},
["Stolz des Prinzen"] = {
1214476,
},
["Gekonnte Rückhand"] = {
1214478,
},
["Finstere Beschichtungen"] = {
1214483,
},
["Blutige Attacke"] = {
1214486,
},
["Wartet auf Bedienung"] = {
1214487,
},
["Ensemble: Gewand des Bilgeschrubbers"] = {
1214488,
},
["Ensemble: Gestohlene Kleidung des Seefahrers"] = {
1214489,
},
["Ensemble: Salzbefleckte Tracht"] = {
1214490,
},
["Vernichtende Bewertung"] = {
1214492,
1257877,
1257981,
},
["Brennt nicht"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Blutkanone"] = {
1214503,
1214505,
},
["Goblinsche Genialität"] = {
1214504,
},
["Portaleffekt: Leerensturm"] = {
1214506,
},
["Portal: Leerensturm"] = {
1214507,
1225695,
},
["Arbeitsunfall"] = {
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
["Schreibtisch-in-der-Kiste"] = {
1214519,
},
["Fressende Leere"] = {
1214523,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["In Phasenenergie verwandeln"] = {
1214525,
1214526,
},
["Phasenbeobachtung"] = {
1214528,
},
["Cata: Zeitwanderungsmarkierung"] = {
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
["Walzen"] = {
1214544,
},
["Blaubeerenexplosion Deluxe"] = {
1214551,
1248417,
},
["Würstchen am LANGEN Spieß"] = {
1214552,
},
["Betäubungswalzen"] = {
1214553,
},
["Austernausbruch Omega"] = {
1214555,
1248415,
},
["Ultraorange Ultimativ"] = {
1214556,
1248410,
},
["Explosive Fixierung"] = {
1214558,
1214562,
},
["Schädelwalzen"] = {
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
["Mangorowahnsinn Extra"] = {
1214574,
1248416,
},
["Kaja Klassik-Originalgeschmack"] = {
1214575,
1248409,
},
["Kaja'Cola-Energietief"] = {
1214577,
1248411,
},
["Kaja'Cola-Zuckerrausch"] = {
1214578,
1248412,
},
["Kaja'Cola-Geschmacksüberflutung"] = {
1214579,
1248413,
},
["Kaja'Cola-Zuckerschock"] = {
1214580,
1248414,
},
["Leerenpartikel"] = {
1214582,
1214610,
1214619,
1247805,
1247806,
},
["Jetzt neu, das Goblingehäuse Deluxe!"] = {
1214585,
},
["Turbulenter Runenschlüssel"] = {
1214587,
},
["Zyklonischer Runenschlüssel"] = {
1214588,
},
["Strömender Runenschlüssel"] = {
1214589,
},
["Wirbelnder Runenschlüssel"] = {
1214592,
},
["Donnernder Runenschlüssel"] = {
1214593,
},
["Kaja'Cola-Fanabzeichen"] = {
1214596,
},
["Leerenpartikel A"] = {
1214597,
},
["Goblinschnorchel"] = {
1214605,
},
["Teufelswurm beschwören"] = {
1214606,
1214613,
},
["Bedrohlichere bösere Bombenexplosion"] = {
1214607,
1214611,
1214616,
1214642,
1216444,
1216445,
},
["Aura abbrechen: Bewusstlosen Goblin tragen"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Brüllende Versammlung"] = {
1214620,
1214625,
},
["Poolbombe"] = {
1214621,
},
["Sockel für Leerenpartikel"] = {
1214627,
},
["Goldrutsche"] = {
1214643,
},
["Teufelslicht"] = {
1214646,
},
["Mists: Zeitwanderungsmarkierung"] = {
1214654,
},
["Provozierendes Knurren"] = {
1214656,
},
["Blutiges Schmettern"] = {
1214657,
},
["Warlords: Zeitwanderungsmarkierung"] = {
1214658,
},
["Gold!"] = {
1214660,
},
["Premium-Schildtechnologie"] = {
1214670,
1214672,
},
["Azeritnachbeben"] = {
1214673,
},
["Kaja'mitbolzen"] = {
1214674,
},
["Schütteln und sprühen"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Spitzhackenschmettern"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["Elektrogeladene Waffen"] = {
1214689,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["Legion: Zeitwanderungsmarkierung"] = {
1214713,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["Medizin sprühen"] = {
1214729,
1214732,
},
["Cosmic Empowerment"] = {
1214734,
},
["Demoralisierender Spott"] = {
1214738,
1214739,
},
["Überladene Raketen"] = {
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
["Schadhafte Kugel des Archivars"] = {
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
["Maximalverzerrung"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Transmogrifizieren"] = {
1214783,
1214790,
1214794,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["Mechanokernverstärker"] = {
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
["Wiederholbares Ereignis - Durchtriebene Duos - Gegner - Schadenserfassung"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Aura abbrechen: Medizin sprühen"] = {
1214797,
},
["Rammbohrer"] = {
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
["In Antifrostschutzschredder einsteigen"] = {
1214820,
1214821,
},
["Ich war das!"] = {
1214823,
},
["Nein, ich war das!"] = {
1214826,
},
["Rückkopplungsneutralisator"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Behälter schleudern"] = {
1214834,
},
["3D-Biodrucker"] = {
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
["Frostknallbombe"] = {
1214837,
},
["Frostknall"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Schmutzige Pfütze"] = {
1214842,
1214845,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["Winde des mysteriösen Glücks"] = {
1214848,
1287282,
},
["Leeres Nest"] = {
1214849,
},
["Schredder steuern"] = {
1214854,
},
["Frostknalldetonation"] = {
1214855,
1214870,
},
["Farbe: Neutral"] = {
1214860,
},
["Farbe: Taumel-Blau"] = {
1214861,
},
["Farbe: Goblingrün"] = {
1214862,
},
["Antifrostschutzrakete"] = {
1214863,
1214877,
},
["Farbe: Tiefrot"] = {
1214865,
},
["Farbe: Gelbes Kuchengelb"] = {
1214866,
},
["Pyro-Party-Paket"] = {
1214872,
1214878,
1214910,
},
["Gewalttätige Manifestation"] = {
1214874,
},
["Eisige Schritte"] = {
1214889,
},
["Biotreibstoff"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Geringe Schwerkraft"] = {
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
["Wiederholbares Ereignis - Durchtriebene Duos - Punkte - Aktuell (während des Kampfs)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Himmelsjäger von Nachtsturz"] = {
1214920,
},
["Kanister sammeln"] = {
1214923,
},
["Schneckenatem"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["Einzigartig"] = {
1214933,
},
["Ärger im Doppelpack"] = {
1214934,
},
["Sprengmeister 3000"] = {
1214939,
1214941,
1214945,
1215195,
},
["Ur'zulfleischreißer"] = {
1214940,
},
["Bohrerbeben"] = {
1214943,
1214952,
},
["Brutling von Sinestra"] = {
1214946,
},
["Entschlossener Feger"] = {
1214954,
},
["Schwarzschauer"] = {
1214961,
1214962,
1214968,
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Kupfermähnenqilen"] = {
1214974,
},
["[DNT] Engulfing Flames"] = {
1214976,
1214983,
1214999,
},
["Anschwellender Bogen"] = {
1214991,
},
["Ungeziefertod"] = {
1214992,
1214995,
1214997,
1214998,
1215000,
},
["Instrument"] = {
1215001,
},
["Karte"] = {
1215003,
1224752,
},
["Horn der Meere"] = {
1215004,
1215008,
},
["Energieform zerstört"] = {
1215005,
},
["Blitzturm"] = {
1215006,
1218299,
},
["Energieform zerstört - Teleportieren"] = {
1215007,
},
["Schleimtanker aktivieren"] = {
1215009,
},
["Bombentrank"] = {
1215011,
},
["Schleimtanker fahren"] = {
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
["Dieser hier, Boss?"] = {
1215015,
},
["Energieimpuls"] = {
1215017,
},
["Schleimsauger"] = {
1215018,
1215019,
1215020,
1223213,
},
["Partikelerschaffung"] = {
1215027,
1243126,
},
["Partikelerschaffung A"] = {
1215028,
},
["Partikelerschaffung B"] = {
1215029,
},
["Partikelerschaffung C"] = {
1215030,
},
["Partikelerschaffung D"] = {
1215031,
},
["Mördermal"] = {
1215032,
},
["Langluntenraketen"] = {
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
["Lebensverbindungsnotfallaktivierung"] = {
1215051,
1215066,
},
["Platinprügel"] = {
1215065,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Schub freigeschaltet"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["Pazifistische Rakete"] = {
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
["Cocktail der Düsternisverschmolzenen"] = {
1215084,
},
["Friedensfeuer"] = {
1215086,
1215982,
},
["[DNT] Electrified Water"] = {
1215088,
},
["Ausweichtaktiken"] = {
1215090,
},
["DPS-Klassenset, Distanz, 11.1, 2 Teile"] = {
1215097,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Gestählter Geist - Sturmwind"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["Schweigetrank"] = {
1215127,
1215134,
1215135,
1215272,
1215276,
1215287,
},
["Pazifistenlandung"] = {
1215129,
},
["Magierklassenset, Feuer, 11.1, 2 Teile"] = {
1215132,
},
["Magierklassenset, Frost, 11.1, 2 Teile"] = {
1215133,
},
["Magierklassenset, Arkan, 11.1, 2 Teile"] = {
1215136,
},
["Gestählter Geist - Orgrimmar"] = {
1215138,
},
["Friedensfeuerspucker"] = {
1215139,
},
["Goldener Fallschirm"] = {
1215140,
1215144,
1215149,
},
["Verschüttetes Getränk"] = {
1215153,
1215154,
1215158,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["Schwarzblutparasit"] = {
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
["Lokalisierer für zu sichere Ausrüstung"] = {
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
["Schwarzschauersterne"] = {
1215203,
},
["RP Scene 0013 War Tank Crash"] = {
1215207,
},
["Sabotagezone"] = {
1215208,
1215209,
},
["Expeditionskompass"] = {
1215211,
},
["Räuchergefäß des Priorats"] = {
1215214,
},
["Arathizunderkasten"] = {
1215215,
},
["Luftschiffbaupläne"] = {
1215216,
},
["Fackel des Lampenanzünders"] = {
1215217,
},
["Flusskugel der Freyschwörer"] = {
1215219,
},
["Tragbare Astrokugel"] = {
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
["Permanentes Totstellen (Keine Animation, betäubt, nicht aufspürbar)"] = {
1215236,
1217923,
},
["Blaue Nova - Überträgt"] = {
1215237,
},
["Papas prächtiger Putter"] = {
1215238,
1215321,
},
["Göttlichkeit"] = {
1215241,
1216314,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["Ewige Heiligkeit"] = {
1215245,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["Ensemble: Gewänder des verdrehten Hains"] = {
1215252,
},
["Ensemble: Kampfplatte des Zwielichtzeloten"] = {
1215261,
},
["Ensemble: Gewand des Zwielichtjägers"] = {
1215262,
},
["Ensemble: Ornat des Zwielichtakolythen"] = {
1215263,
},
["Zerstreuendes Licht"] = {
1215265,
1215266,
},
["Energieform beschwören - Teleportieren"] = {
1215269,
},
["Weggeworfene Panzerung"] = {
1215274,
},
["Heilige Schnelligkeit"] = {
1215275,
},
["Absurd großer Schild"] = {
1215277,
1215331,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Tor öffnen"] = {
1215280,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Tor schließen"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Einfluss von N'Zoth"] = {
1215284,
1215285,
},
["Zu sichere Ausrüstung lokalisieren"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Heldentumkanisterprototyp"] = {
1215305,
1215320,
},
["Ensemble: Gewänder des Priesters von Karabor"] = {
1215307,
},
["Ensemble: Ornat des Konstrukteurs von Shattrath"] = {
1215310,
},
["Ensemble: Jagdausrüstung des Klippenpirschers von Gorgrond"] = {
1215311,
},
["Location Credit [DNT]"] = {
1215312,
},
["Ensemble: Plattenschutz des Anachoreten des Schattenmondklans"] = {
1215314,
},
["Mechfreundin Maya"] = {
1215317,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Anzeige verbleibender Zeit"] = {
1215318,
},
["Priesterklassenset, Heilig, 11.1, 2 Teile"] = {
1215319,
1215533,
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
["Tosende Energie"] = {
1215325,
},
["Schildalarm Version 0.76"] = {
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
["Papa wäre stolz"] = {
1215336,
},
["Klappererbombe"] = {
1215337,
},
["Ensemble: Gewand des Invasionspirschers"] = {
1215340,
},
["Ensemble: Ausrüstung des Schlachtheilers der Verheerten Küste"] = {
1215342,
},
["Ensemble: Ausrüstung des Drachenjägers"] = {
1215343,
},
["Ensemble: Schlachtausrüstung des Drekirjarkriegers"] = {
1215344,
},
["Versicherung!"] = {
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
["Chaotischer Überfluss"] = {
1215350,
},
["Atomarer Regoblinierer"] = {
1215362,
},
["Atomar regobliniert"] = {
1215363,
},
["Kaltgetränke präsentieren"] = {
1215364,
},
["Kaja'Cola-Enthusiast"] = {
1215373,
},
["Disteldestillat"] = {
1215381,
},
["Bester Sonnentropfen"] = {
1215386,
1219516,
1219517,
1219518,
1223585,
},
["Ungeduldiger Gast"] = {
1215398,
},
["Getränksgeschoss"] = {
1215399,
},
["Mechastampfen"] = {
1215401,
1215403,
},
["Ensemble: Ornat des erweckten Irdenen"] = {
1215407,
},
["Ensemble: Ornat des steingebundenen Irdenen"] = {
1215408,
},
["Glibbergeschoss"] = {
1215414,
},
["Klebriger Schlick"] = {
1215415,
1216729,
},
["[DNT]Sleep Aura"] = {
1215416,
},
["Zeppelinseil"] = {
1215419,
},
["Archivarenchassis"] = {
1215422,
},
["Laterne des Maschinisten"] = {
1215458,
},
["Glitzernder Edelstein"] = {
1215459,
},
["Erweckte Vorratskiste"] = {
1215461,
},
["Datenbank des Archivars"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["Glitzernder Kammersplitter"] = {
1215470,
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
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
["Vorpalstoß"] = {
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
["Priesterklassenset, Disziplin, 11.1, 2 Teile"] = {
1215500,
},
["Druidenklassenset, Wiederherstellung, 11.1, 2 Teile"] = {
1215502,
},
["Kumpanen signalisieren"] = {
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
["Schamanenklassenset, Wiederherstellung, 11.1, 2 Teile"] = {
1215538,
},
["Mönchsklassenset, Nebelwirker, 11.1, 2 Teile"] = {
1215543,
},
["Schraube locker"] = {
1215547,
1216508,
1216509,
1216511,
1216513,
},
["Ruferklassenset, Bewahrung, 11.1, 2 Teile"] = {
1215549,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Unbewaffneter Zorn"] = {
1215560,
},
["Gleich explodierendes Feuerwerk"] = {
1215564,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["Durchtrennt den Draht!"] = {
1215566,
},
["<DNT> Not On Job"] = {
1215571,
},
["Manaabzüge"] = {
1215572,
1215573,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["Explosives Geschenk"] = {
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
["Fehlerhafte Verkabelung"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["Kreislauf der Prädation"] = {
1215601,
},
["Explodierendes Feuerwerk"] = {
1215603,
1215604,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Mönchsklassenset, Nebelwirker, 11.1, 4 Teile"] = {
1215609,
},
["Ruferklassenset, Bewahrung, 11.1, 4 Teile"] = {
1215610,
},
["Schamanenklassenset, Wiederherstellung, 11.1, 4 Teile"] = {
1215611,
},
["Überlegt"] = {
1215612,
},
["Paladinklassenset, Heilig, 11.1, 4 Teile"] = {
1215613,
},
["Bereit zu bestellen"] = {
1215614,
},
["Druidenklassenset, Wiederherstellung, 11.1, 4 Teile"] = {
1215619,
},
["Priesterklassenset, Disziplin, 11.1, 4 Teile"] = {
1215621,
1217031,
},
["Priesterklassenset, Heilig, 11.1, 4 Teile"] = {
1215623,
},
["Magierklassenset, Arkan, 11.1, 4 Teile"] = {
1215624,
},
["Magierklassenset, Frost, 11.1, 4 Teile"] = {
1215629,
},
["Magierklassenset, Feuer, 11.1, 4 Teile"] = {
1215632,
},
["Jägerklassenset, Treffsicherheit, 11.1, 2 Teile"] = {
1215633,
},
["Jägerklassenset, Tierherrschaft, 11.1, 2 Teile"] = {
1215634,
},
["Hobgoblin Paint Bucket Hold [DNT]"] = {
1215640,
1215648,
},
["Tür!"] = {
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
["Jägerklassenset, Tierherrschaft, 11.1, 4 Teile"] = {
1215644,
},
["Jägerklassenset, Treffsicherheit, 11.1, 4 Teile"] = {
1215645,
},
["Bestellung aufnehmen"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Schamanenklassenset, Elementar, 11.1, 2 Teile"] = {
1215675,
},
["Schamanenklassenset, Elementar, 11.1, 4 Teile"] = {
1215676,
},
["Schlickbombe"] = {
1215677,
1215684,
1215686,
},
["Hexenmeisterklassenset, Gebrechen, 11.1, 2 Teile"] = {
1215678,
},
["Hexenmeisterklassenset, Dämonologie, 11.1, 2 Teile"] = {
1215679,
},
["Hexenmeisterklassenset, Zerstörung, 11.1, 2 Teile"] = {
1215680,
},
["Hexenmeisterklassenset, Zerstörung, 11.1, 4 Teile"] = {
1215681,
},
["Hexenmeisterklassenset, Dämonologie, 11.1, 4 Teile"] = {
1215682,
},
["Hexenmeisterklassenset, Gebrechen, 11.1, 4 Teile"] = {
1215683,
},
["Ruferklassenset, Verheerung, 11.1, 2 Teile"] = {
1215687,
},
["Ruferklassenset, Verstärkung, 11.1, 2 Teile"] = {
1215689,
},
["Präzisionszielerfassung"] = {
1215690,
},
["Ruferklassenset, Verstärkung, 11.1, 4 Teile"] = {
1215691,
},
["Ruferklassenset, Verheerung, 11.1, 4 Teile"] = {
1215692,
},
["Glibberschuss"] = {
1215693,
},
["Druidenklassenset, Gleichgewicht, 11.1, 2 Teile"] = {
1215695,
},
["Druidenklassenset, Gleichgewicht, 11.1, 4 Teile"] = {
1215698,
},
["Priesterklassenset, Schatten, 11.1, 2 Teile"] = {
1215702,
},
["Priesterklassenset, Schatten, 11.1, 4 Teile"] = {
1215703,
},
["Pulsierende Dunkelheit"] = {
1215705,
1215706,
1223211,
1223212,
},
["Paladinklassenset, Vergeltung, 11.1, 2 Teile"] = {
1215707,
},
["Paladinklassenset, Vergeltung, 11.1, 4 Teile"] = {
1215709,
},
["Schamanenklassenset, Verstärkung 11.1, 2 Teile"] = {
1215710,
},
["Schamanenklassenset, Verstärkung, 11.1, 4 Teile"] = {
1215712,
},
["Kriegerklassenset, Waffen, 11.1, 2 Teile"] = {
1215713,
},
["Kriegerklassenset, Furor, 11.1, 2 Teile"] = {
1215714,
},
["Kriegerklassenset, Furor, 11.1, 4 Teile"] = {
1215715,
},
["Kriegerklassenset, Waffen, 11.1, 4 Teile"] = {
1215716,
},
["Mönchsklassenset, Windläufer, 11.1, 2 Teile"] = {
1215717,
},
["Mönchsklassenset, Windläufer, 11.1, 4 Teile"] = {
1215718,
},
["Schurkenklassenset, Meucheln, 11.1, 2 Teile"] = {
1215719,
},
["Schurkenklassenset, Gesetzlos, 11.1, 2 Teile"] = {
1215720,
},
["Schurkenklassenset, Täuschung, 11.1, 2 Teile"] = {
1215721,
},
["Schurkenklassenset, Täuschung, 11.1, 4 Teile"] = {
1215722,
},
["Schurkenklassenset, Meucheln, 11.1, 4 Teile"] = {
1215724,
},
["Schurkenklassenset, Gesetzlos, 11.1, 4 Teile"] = {
1215725,
},
["Todesritterklassenset, Unheilig, 11.1, 2 Teile"] = {
1215726,
},
["Todesritterklassenset, Frost, 11.1, 2 Teile"] = {
1215727,
},
["Todesritterklassenset, Unheilig, 11.1, 4 Teile"] = {
1215728,
},
["Todesritterklassenset, Frost, 11.1, 4 Teile"] = {
1215729,
1222722,
},
["Jägerklassenset, Überleben, 11.1, 2 Teile"] = {
1215730,
},
["Dämonenjägerklassenset, Verwüstung, 11.1, 2 Teile"] = {
1215731,
},
["Unvermeidbares Opfer"] = {
1215732,
1217055,
},
["Druidenklassenset, Wildheit, 11.1, 2 Teile"] = {
1215734,
},
["Druidenklassenset, Wildheit, 11.1, 4 Teile"] = {
1215735,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["Letzter Wille"] = {
1215747,
1215748,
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
["Hydrierte Mooswolle"] = {
1215759,
},
["Ladung gesammelt"] = {
1215761,
1215770,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["Goblomagnetischer Einschlag"] = {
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
["Batterien tragen"] = {
1215775,
},
["Arkanes Knistern"] = {
1215784,
},
["Goblinaufarbeitung"] = {
1215789,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Feuerwerksaura"] = {
1215794,
},
["Recht rüpelhafte Rakete"] = {
1215806,
1215809,
},
["Held des Volkes"] = {
1215815,
1215821,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Kamera"] = {
1215827,
},
["Dunkle Entität"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["Gesammelte Energie einholen"] = {
1215854,
},
["Unstete Woge"] = {
1215855,
1237099,
1257103,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["Megamagnetisieren"] = {
1215858,
1216503,
1216504,
},
["Zahnradschmetterer"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Boden anschreien"] = {
1215875,
},
["Kristallines Schlitzen"] = {
1215877,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Animatronik"] = {
1215882,
},
["Flößchen"] = {
1215883,
1222909,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Animatronik - Dampfventil"] = {
1215886,
},
["Taschentotheslasor"] = {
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
["Verschlingende Entropie"] = {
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
["Mit gesammelter Energie erfüllen"] = {
1215900,
},
["Stürmischer Einschlag"] = {
1215903,
},
["Gemetzelgeschütz"] = {
1215905,
1215907,
1215909,
},
["Verwundbarkeit für verschlingende Entropie"] = {
1215911,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Animatronik - Zahnrad erzeugen"] = {
1215913,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Animatronik - loses Zahnrad"] = {
1215914,
},
["<DNT> Create Trait Config"] = {
1215936,
},
["Steak schneiden"] = {
1215955,
},
["Bebenklaue"] = {
1215957,
},
["Käse schneiden"] = {
1215968,
},
["Steak"] = {
1215972,
},
["Käse"] = {
1215974,
},
["Druidenklassenset, Wächter, 11.1, 2 Teile"] = {
1215986,
},
["Paladinklassenset, Schutz, 11.1, 2 Teile"] = {
1215987,
},
["Druidenklassenset, Wächter, 11.1, 4 Teile"] = {
1215988,
},
["Paladinklassenset, Schutz, 11.1, 4 Teile"] = {
1215989,
},
["Dämonenjägerklassenset, Rachsucht, 11.1, 2 Teile"] = {
1215990,
},
["Dämonenjägerklassenset, Rachsucht, 11.1, 4 Teile"] = {
1215991,
},
["Todesritterklassenset, Blut, 11.1, 2 Teile"] = {
1215992,
},
["Todesritterklassenset, Blut, 11.1, 4 Teile"] = {
1215993,
},
["Kriegerklassenset, Schutz, 11.1, 2 Teile"] = {
1215994,
},
["Kriegerklassenset, Schutz, 11.1, 4 Teile"] = {
1215995,
},
["Mönchsklassenset, Braumeister, 11.1, 2 Teile"] = {
1215996,
},
["Mönchsklassenset, Braumeister, 11.1, 4 Teile"] = {
1215997,
},
["Darbietungsgeschoss"] = {
1215998,
1224307,
},
["Darbietung!"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["Sturmböensprung"] = {
1216042,
1283371,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["Nullexplosion"] = {
1216048,
1247419,
1247495,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["Entropieexplosion"] = {
1216055,
1271065,
1271066,
},
["Ve'nari sieht Seelensplitter"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Punkte - Nach dem Kampf"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["Jägerklassenset, Überleben, 11.1, 4 Teile"] = {
1216064,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["Verunreinigter Bereich"] = {
1216073,
1216074,
1216077,
},
["Essensgeschoss"] = {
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
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["Warteschlange für den Chromkönig"] = {
1216094,
},
["Rückkehr vom Chromkönig"] = {
1216095,
},
["Ornamente des Perlmuttschmetterlings"] = {
1216097,
},
["Feuerwerkhut"] = {
1216099,
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Scheinwerfer"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Besonders helle Glühbirne"] = {
1216112,
},
["Bergfontäne"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["Körperloser Schrei"] = {
1216124,
1216126,
1226783,
},
["Rüstungsscherer"] = {
1216132,
},
["Rüstung abscheren"] = {
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Stinkbombe fallen lassen"] = {
1216136,
},
["Vielstrebiger Furor"] = {
1216142,
1216143,
},
["Schattenpunkt unter Beschuss nehmen"] = {
1216145,
1216146,
},
["Besonders geniale Idee"] = {
1216147,
},
["Ornamente des Frühlingsschmetterlings"] = {
1216148,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Ornamente des blutfarbenen Monarchfalters"] = {
1216150,
},
["Ornamente des Mitternachtsschmetterlings"] = {
1216152,
},
["Wirkungsloser Trank"] = {
1216158,
},
["Gut hydriert"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Initialisierung"] = {
1216161,
},
["Explodierten Zünder aufstellen"] = {
1216162,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Explodierter Zünder"] = {
1216166,
},
["Imposante Stärke"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["Vergifteter Kiefer"] = {
1216170,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["Vergiftetes Blut"] = {
1216172,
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
["Siegesserie!"] = {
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
["Solider Würfel"] = {
1216185,
},
["Erhöhen"] = {
1216195,
1246103,
1309596,
1309597,
},
["Triefende Leere"] = {
1216203,
1219494,
1219567,
1225550,
1225551,
1225562,
1231754,
1231755,
1259239,
1268840,
},
["WQ - Complex 04 - Barrage Mana Forge 03  - Dummy to Mana Forge Bunny [DNT]"] = {
1216205,
},
["Hobgoblin Crystal Bucket Hold (Top Only) [DNT]"] = {
1216206,
},
["Echo von N'Zoth"] = {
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
["Glück"] = {
1216209,
1233389,
1233573,
1296680,
},
["Vergoldeter Schatz"] = {
1216211,
1221100,
},
["Rummel"] = {
1216212,
},
["Pech"] = {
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
["Zerspringender Schild"] = {
1216233,
},
["Geplünderte Artefakte"] = {
1216235,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["Zerschmetterte Splitter"] = {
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
["Lüftungsstrahlen"] = {
1216282,
1216286,
1216397,
1216402,
},
["Ablenkender Floßmingo"] = {
1216285,
},
["Diebesglück"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Taschendieb"] = {
1216300,
},
["Megaverbundsmunition"] = {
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
["Kostenlose Probe der Schwarzmeer AG"] = {
1216305,
},
["Purpurrote Gleve"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["Schrotthappen"] = {
1216334,
},
["Teergeschütz"] = {
1216339,
1216344,
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["Mit leichter Berührung"] = {
1216393,
1216394,
},
["Verschämtes Buch"] = {
1216398,
},
["Inhaftiert"] = {
1216400,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Punktebonus"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Produktverteilung"] = {
1216411,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Lodernder Strahl"] = {
1216414,
1216415,
},
["Sha-verzerrte Wolkenschlange"] = {
1216422,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Unveröffentlichter schlüpfriger Romantikschmöker"] = {
1216424,
1216427,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["Schlüpfrige Romantikauflösungen!"] = {
1216428,
1216429,
},
["Sha-verzerrter Reittiger"] = {
1216430,
},
["Sha-verzerrtes Teeservice"] = {
1216435,
},
["Machtlenkung"] = {
1216457,
},
["Flüchtiger Kampfrausch"] = {
1216459,
},
["Präziser Schnitt"] = {
1216462,
},
["Aufgeschlitzt"] = {
1216467,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["Stromschlagmatrix"] = {
1216491,
1216495,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["Auszahlung!"] = {
1216498,
1219264,
},
["Bombenfeld"] = {
1216505,
1216515,
1216516,
1216619,
},
["Aufgeladenes Aufwertungsset anwenden"] = {
1216517,
1216518,
1216519,
},
["Aufgeladenes Aufwertungsset"] = {
1216520,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["Königlicher flammender Feuerfalke"] = {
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
["Wachstum precasten"] = {
1216560,
},
["Heiterkeit"] = {
1216564,
},
["'Blutdurst' zurücksetzen"] = {
1216567,
},
["'Wütender Schlag' zurücksetzen"] = {
1216568,
},
["Teufelsgeschosse"] = {
1216570,
1216571,
},
["Gorilla Fan Cosmetic"] = {
1216575,
},
["[DNT]Generic Full Energy (35 sec)"] = {
1216588,
},
["Heiliger Hain"] = {
1216591,
},
["Zorn von Kezan"] = {
1216593,
},
["Lebenskraft von Kezan"] = {
1216594,
},
["Finanzierung"] = {
1216601,
},
["Rattenzahngift"] = {
1216603,
1216604,
1216605,
1216606,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Spitzelentsorgungseinheit"] = {
1216623,
1216688,
1216690,
1219401,
},
["Verdächtiger Energietrank"] = {
1216625,
1216650,
},
["Aquarium des Garbagio"] = {
1216628,
1216629,
},
["Dekontaminieren"] = {
1216631,
},
["Truhenspiel"] = {
1216632,
},
["Fischstäbe"] = {
1216634,
1219402,
},
["Den Fischen nahe"] = {
1216635,
1216700,
},
["<DNT> Arrow Renderer"] = {
1216636,
},
["Shahatas Speer"] = {
1216644,
1216645,
},
["Übermäßige Verunreinigungen"] = {
1216652,
1216656,
1216662,
},
["Eindringlinge offenbaren"] = {
1216654,
1216659,
},
["Kisten platzieren"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["Bei den Fischen geschlafen"] = {
1216669,
},
["Gold in der Hand"] = {
1216671,
},
["Jumboleerenstrahl"] = {
1216674,
1216679,
},
["Flammende Flammen"] = {
1216687,
},
["Trigger Line [DNT]"] = {
1216689,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Glubtok-Teleport (50% Gesundheit)"] = {
1216704,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["Abgründiges Volt"] = {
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
["Schildwarnung"] = {
1216717,
},
["Treibstoffkanister"] = {
1216731,
1216738,
1216739,
1216740,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["Überraschung aus Landros Beutekiste"] = {
1216746,
},
["Brenneruhr"] = {
1216749,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Kanalisieren: Schriftrolle lesen"] = {
1216754,
},
["GROSSE Brenneruhr"] = {
1216761,
1238804,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Schleimtaucherbrille"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["Neue Lackierung"] = {
1216778,
1216779,
1216780,
1216781,
1216782,
},
["Sturmangriff nach vorne"] = {
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Pfad des Trennschalters"] = {
1216786,
},
["Öl tragen"] = {
1216788,
},
["Rote Aura"] = {
1216796,
},
["Blaue Aura"] = {
1216797,
},
["Violette Aura"] = {
1216799,
},
["Aura!"] = {
1216800,
},
["Fracht tragen"] = {
1216801,
1223422,
1223430,
},
["Polarisierungsgenerator"] = {
1216802,
1216887,
1216893,
1217355,
1217357,
1217358,
},
["Klemmbrett tragen"] = {
1216803,
},
["Da ist die Tür"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["Giga-Raketenschmettern"] = {
1216812,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["Leerenpulsar"] = {
1216815,
1216821,
1216853,
1216858,
1216943,
},
["Pilzblitz"] = {
1216819,
1270461,
1300609,
},
["Happs!"] = {
1216823,
1253148,
},
["Blut deformieren"] = {
1216826,
1216833,
},
["Leinenauradepot"] = {
1216829,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["Säureverderben"] = {
1216831,
1216834,
1216838,
1216842,
1216843,
},
["Alles oder nichts!"] = {
1216837,
1216841,
},
["Schraubenschlüssel halten"] = {
1216846,
},
["Markierender Pfeil"] = {
1216851,
},
["Schwerfällige Wut"] = {
1216852,
},
["Stärkende Flammen"] = {
1216860,
1266253,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Jubelbombe"] = {
1216867,
},
["Kanalisieren: Buch lesen"] = {
1216868,
},
["Kanalisieren: Leerenfels beschwören"] = {
1216869,
},
["Gesichtslosenmaske der Mannigfaltigkeiten"] = {
1216877,
1216878,
1216880,
},
["Aus-reich-end Schläge"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Kaja'Cola Megaleicht"] = {
1216884,
},
["Deaths (DNT)"] = {
1216886,
},
["\"Neugestaltung\""] = {
1216894,
},
["Kontrolle des Traumes - Rücksetzungs-Tracker"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["Tägliche Pause - Ferrfont"] = {
1216902,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["Positivpolarisierung"] = {
1216911,
1221001,
1223141,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["Flammende Stagnation"] = {
1216913,
},
["Verlängerte Finanzierung"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Ominöse Ölrückstände"] = {
1216916,
1216921,
1216922,
},
["Gigaverstärkung"] = {
1216923,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Spezialisierungszurücksetzung für Schmiedekunst von Khaz Algar"] = {
1216927,
},
["Sporenverbreitung"] = {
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
["Negativpolarisierung"] = {
1216934,
1221002,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["Großer Auftritt des Lorenbosses"] = {
1216937,
},
["Fraktalbruch"] = {
1216941,
},
["Sengende Teufelsflamme"] = {
1216945,
1287627,
},
["Widerwärtige Flammen"] = {
1216950,
},
["Leerenkugeln"] = {
1216964,
},
["Polarisierungsexplosion"] = {
1216965,
1216989,
},
["Schattenwurf"] = {
1216967,
1243942,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["Zurück an die Arbeit!"] = {
1216970,
},
["Schlafen (größere Zs)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Wattleistung (Müllversion)"] = {
1216977,
},
["Kürzlich durch 'Schneesturm' verletzt"] = {
1216988,
},
["[DNT]Energize Earth"] = {
1216990,
},
["Ungesehene offenbaren"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["Seelensplitter der K'aresh"] = {
1216999,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["Spezialisierungszurücksetzung für Alchemie von Khaz Algar"] = {
1217009,
},
["Xal'ataths Handel: Pulsare"] = {
1217015,
1217019,
1272894,
},
["Spezialisierungszurücksetzung für Verzauberkunst von Khaz Algar"] = {
1217020,
},
["Spezialisierungszurücksetzung für Ingenieurskunst von Khaz Algar"] = {
1217022,
},
["Spezialisierungszurücksetzung für Kräuterkunde von Khaz Algar"] = {
1217023,
},
["Spezialisierungszurücksetzung für Inschriftenkunde von Khaz Algar"] = {
1217024,
},
["Spezialisierungszurücksetzung für Juwelierskunst von Khaz Algar"] = {
1217025,
},
["Spezialisierungszurücksetzung für Lederverarbeitung von Khaz Algar"] = {
1217026,
},
["Spezialisierungszurücksetzung für Bergbau von Khaz Algar"] = {
1217027,
},
["Spezialisierungszurücksetzung für Kürschnerei von Khaz Algar"] = {
1217028,
},
["Spezialisierungszurücksetzung für Schneiderei von Khaz Algar"] = {
1217029,
},
["Spezialisierungszurücksetzung für Schmiedekunst von Midnight"] = {
1217033,
1306101,
},
["Spezialisierungszurücksetzung für Alchemie von Midnight"] = {
1217034,
1306100,
},
["Spezialisierungszurücksetzung für Verzauberkunst von Midnight"] = {
1217035,
1306102,
},
["Spezialisierungszurücksetzung für Ingenieurskunst von Midnight"] = {
1217036,
1292554,
1306103,
},
["Spezialisierungszurücksetzung für Kräuterkunde von Midnight"] = {
1217037,
1306104,
},
["Spezialisierungszurücksetzung für Inschriftenkunde von Midnight"] = {
1217038,
1306105,
},
["Spezialisierungszurücksetzung für Juwelierskunst von Midnight"] = {
1217039,
1306106,
},
["Spezialisierungszurücksetzung für Lederverarbeitung von Midnight"] = {
1217040,
1306107,
},
["Spezialisierungszurücksetzung für Bergbau von Midnight"] = {
1217041,
1306108,
},
["Spezialisierungszurücksetzung für Kürschnerei von Midnight"] = {
1217042,
1306109,
},
["Spezialisierungszurücksetzung für Schneiderei von Midnight"] = {
1217043,
1306110,
},
["Spezialisierungszurücksetzung für Schmiedekunst der Dracheninseln"] = {
1217044,
},
["Spezialisierungszurücksetzung für Alchemie der Dracheninseln"] = {
1217045,
},
["Spezialisierungszurücksetzung für Verzauberkunst der Dracheninseln"] = {
1217046,
},
["Spezialisierungszurücksetzung für Ingenieurskunst der Dracheninseln"] = {
1217047,
},
["Spezialisierungszurücksetzung für Kräuterkunde der Dracheninseln"] = {
1217048,
},
["Spezialisierungszurücksetzung für Inschriftenkunde der Dracheninseln"] = {
1217049,
},
["Spezialisierungszurücksetzung für Juwelierskunst der Dracheninseln"] = {
1217050,
},
["Spezialisierungszurücksetzung für Lederverarbeitung der Dracheninseln"] = {
1217051,
},
["Spezialisierungszurücksetzung für Bergbau der Dracheninseln"] = {
1217052,
},
["Spezialisierungszurücksetzung für Kürschnerei der Dracheninseln"] = {
1217053,
},
["Spezialisierungszurücksetzung für Schneiderei der Dracheninseln"] = {
1217054,
},
["Fußblaster"] = {
1217083,
1217115,
1217231,
1219004,
1219005,
1219054,
1219055,
},
["Astrale Energie"] = {
1217091,
},
["Astraler Schutz"] = {
1217096,
1251553,
},
["Verschlingende Verhexung"] = {
1217097,
},
["Astrales Schröpfen"] = {
1217101,
1223417,
1223419,
1251545,
},
["Vorteil des Heckenschützen"] = {
1217102,
1217104,
},
["Astrale Rekonstitution"] = {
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
["Windfall"] = {
1217136,
},
["Anhänger der geachteten Legende"] = {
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
["Stabilen Holzstuhl sammeln"] = {
1217181,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Dose treten"] = {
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
["Netherleitung"] = {
1217199,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Frühlingsrollen"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Herzhafte Baos"] = {
1217212,
},
["Krabbe mit Soße"] = {
1217213,
},
["C.H.E.T.T.-Liste"] = {
1217214,
1219071,
1219077,
1219079,
1219241,
1220582,
},
["Normaler Hut"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["Nekrorochenlasso: Interaktionszauber"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["Satt und zufrieden"] = {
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
["Karmesinroter Schredderpanzer"] = {
1217235,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Keezas R.D.F.F.K. aufheben"] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["Hauptgewinner!!!"] = {
1217245,
},
["Keezas R.D.F.F.K."] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["Rekalibrieren..."] = {
1217248,
},
["Leere Taschen"] = {
1217249,
},
["Anvisieren..."] = {
1217251,
},
["FEUER!!!"] = {
1217254,
1217258,
1218416,
1218417,
1218422,
1224131,
},
["Bullies Deterred - Start Conversation [DNT]"] = {
1217256,
},
["Bullies Deterred - Start Conversation OR Ping Golem [DNT]"] = {
1217257,
},
["Angebohrt"] = {
1217261,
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
["Wieder einen im Sack"] = {
1217290,
1217837,
},
["Verzögertes Knistern"] = {
1217292,
1217293,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["Phasenkugel"] = {
1217305,
},
["S.P.H.Ä.R.E."] = {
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
["Tritt gegen das Schienbein"] = {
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
["Selfie schießen!"] = {
1217326,
},
["Eindringender Schrei"] = {
1217327,
1217330,
1217331,
1231850,
},
["Arator den Erlöser beschwören"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Verlorene Stute des verrückten Jahrmarkts"] = {
1217340,
},
["Lebhaftes Dunkelmondstreitross"] = {
1217341,
},
["Violettes Dunkelmondstreitross"] = {
1217342,
},
["Schneeweißes Dunkelmondstreitross"] = {
1217343,
},
["Bösartige Welle"] = {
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
["Filter auswählen"] = {
1217354,
},
["Zees Ganovenhotline"] = {
1217356,
1217829,
},
["Zündungsexplosion"] = {
1217359,
},
["Wertlose Verehrungen"] = {
1217361,
1217362,
1217368,
1217369,
},
["Vorratsschutzspule"] = {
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
["Meinen Agenten anrufen"] = {
1217418,
1217433,
},
["Geist von Rotkralle beschwören"] = {
1217422,
1217425,
1217440,
1217443,
},
["Geist von Odo dem Blindseher beschwören"] = {
1217423,
1217426,
1217442,
1217444,
},
["Prügeljack rufen"] = {
1217427,
},
["Ausdünnung der Herde"] = {
1217429,
1217430,
},
["Taschenass rufen"] = {
1217431,
},
["Schlangenaugen rufen"] = {
1217432,
},
["Zum Töten geboren"] = {
1217434,
},
["Meinen Vermittler anrufen"] = {
1217435,
1217449,
},
["Meine Mutter anrufen"] = {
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
["Befehle des Kapitäns"] = {
1217461,
1217463,
},
["Raumzeitriss"] = {
1217462,
},
["Etriggs Erinnerungen"] = {
1217469,
1217486,
1217534,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["Zusammenbringen"] = {
1217475,
},
["Beleidigen"] = {
1217479,
},
["Teleportation aus Etriggs Rückblende"] = {
1217483,
},
["Plitschplatsch"] = {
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
["Kurzwahl"] = {
1217510,
},
["Partyrakete"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Fetenaufmischerrakete"] = {
1217513,
1217514,
1223124,
1223126,
},
["Schlammgewand des Waldbewohners"] = {
1217517,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Alphahiebe"] = {
1217524,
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
["Teufelsfressen"] = {
1217547,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["Voll Saft!"] = {
1217564,
1217797,
1218233,
1220988,
},
["Kostenlose Probe aktivieren"] = {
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
["Gut vernetzt"] = {
1217583,
},
["Turalyons Geschichte"] = {
1217585,
1217586,
1217599,
},
["Schmetterlingsgewand des Waldbewohners"] = {
1217591,
},
["Blütengewand des Waldbewohners"] = {
1217592,
},
["Wurzelgewand des Waldbewohners"] = {
1217593,
},
["Flüsternde Wellen"] = {
1217598,
1217600,
1223524,
},
["Lothars Fluch"] = {
1217609,
1217620,
1217621,
},
["Ermächtigter Leerenspeer"] = {
1217611,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["Durchtriebene Duos"] = {
1217613,
1240336,
},
["Schnellbeweger der Raffinerie"] = {
1217614,
},
["Großen Schreckenspirscher rufen"] = {
1217615,
},
["Dämonenhunger"] = {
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
["Therazanes Widerstandskraft"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["RP Scene Tribute Convo"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Flucht-Drachenfalke"] = {
1217631,
},
["Rasereiblitz"] = {
1217634,
},
["Fleischmahl"] = {
1217635,
1217643,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Animatronik - Zahnrad geschnappt"] = {
1217637,
},
["Einführung von Shadowlands"] = {
1217640,
},
["Fraktionen von Shadowlands"] = {
1217641,
},
["Einführung von Dragonflight"] = {
1217642,
},
["Dragonflight - Amirdrassil gepflanzt"] = {
1217644,
},
["Dragonflight - Iridikron und das Dunkle Herz"] = {
1217645,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1217647,
},
["Arkanomatrixatomisierer"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Nächsten fixieren"] = {
1217657,
},
["Gerinnende Pampe"] = {
1217658,
1217659,
},
["Geronnene Pampe"] = {
1217660,
},
["Womp! Womp! Womp!"] = {
1217665,
},
["Elementarfeuerraptorverwandlung"] = {
1217668,
},
["Elementarfrostraptorverwandlung"] = {
1217669,
},
["Elementarblitzraptorverwandlung"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Leerenspritzer"] = {
1217673,
},
["Stichfächer"] = {
1217676,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["Im Eimer"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Verzauberte Kerze platzieren"] = {
1217691,
},
["Kerzen halten"] = {
1217692,
},
["Zeit zum Prügeln"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["Zeit zum Abstechen"] = {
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
["Bündel Kerzen aufheben"] = {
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
["Zeit zum Schießen"] = {
1217721,
},
["Gekonnter Schuss"] = {
1217723,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Kuchen schneiden"] = {
1217730,
},
["Dämonenfeuerwirbel"] = {
1217731,
},
["Falkenbazooka"] = {
1217732,
},
["Kuchen"] = {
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
["Fungusspur"] = {
1217744,
1217745,
},
["Objekt tragen"] = {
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
["Ghulgeburt"] = {
1217759,
},
["Chef G"] = {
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
["Mod Speed -5% bis 5%"] = {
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
["Menschenjäger"] = {
1217788,
},
["Schwere Verletzung"] = {
1217789,
},
["Geschmolzene Schlacke beschwören"] = {
1217804,
1217805,
1217806,
},
["Totems halten"] = {
1217807,
},
["Lufttotem aufstellen"] = {
1217815,
},
["Feurige Kiefer"] = {
1217817,
1217819,
1217821,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["Handlangertruppe, Abfahrt!"] = {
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
["Ensemble: Vorlage"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Teile herstellen"] = {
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
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["Experimenteller Goblin-Treibstoffzuschlag"] = {
1217891,
1218267,
1218268,
1218269,
1218270,
1218272,
},
["Runden Wollteppich sammeln"] = {
1217904,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Stärkung - Jubelbombe bei Interaktion"] = {
1217908,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Geheimnisvollen Ranzen öffnen"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["Dunkelbrand"] = {
1217913,
1217915,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["Schmuggelware sammeln"] = {
1217916,
},
["Große Spinnweben"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Punktwerte"] = {
1217924,
},
["Aufgabe erledigt!"] = {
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
["Dämon freilassen"] = {
1217937,
},
["Lichtdurchdrungen"] = {
1217938,
1258659,
1258662,
},
["Lebensschreiter"] = {
1217941,
},
["Anlaufen"] = {
1217943,
},
["Lean [DNT]"] = {
1217957,
},
["Geladene Pistole"] = {
1217960,
1217963,
1217983,
},
["Verborgene Pistole"] = {
1217961,
},
["Schimmernebelfreiläufer"] = {
1217965,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Gewalt-o-plodiert"] = {
1217975,
},
["Slime Pool [DNT]"] = {
1217976,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Kombinationskanister"] = {
1217987,
},
["Lieferung werfen"] = {
1217991,
},
["Perlmuttschmetterling"] = {
1217994,
},
["Lichtpuls"] = {
1217996,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Wirksames Mutagen"] = {
1218003,
1218004,
},
["Ketzeraufspürer"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Krabbabummsperrfeuer"] = {
1218008,
1218017,
1218021,
1218024,
1218029,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Scheinwerfer, groß"] = {
1218011,
},
["Rubinschmetterling"] = {
1218012,
},
["Frühlingsschmetterling"] = {
1218013,
},
["Nachthofkurier"] = {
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
["Schließkassette der Deckhand"] = {
1218030,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Luft-O-Mat"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Krabbabummrückschlag"] = {
1218036,
},
["Eingewebte Granaten"] = {
1218039,
1218041,
1218042,
1218043,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Urzeitlicher Sturm"] = {
1218047,
1218090,
1218125,
},
["Stärke der Handlangertruppe"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Goldlunte"] = {
1218061,
},
["Verseuchter Larvenausbruch"] = {
1218063,
},
["Smaragdschnecke"] = {
1218069,
},
["Ensemble: Kunterbuntes Maskenset"] = {
1218079,
},
["Refraktionsmodul"] = {
1218084,
},
["Entfesselter Orkan"] = {
1218088,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Missfallen der Meute"] = {
1218096,
1218098,
1218102,
1219484,
},
["Teleport: Operation: Schleuse"] = {
1218105,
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
["Schlüsselsteinaffix hinzufügen: Xal'ataths Handel: Pulsare"] = {
1218110,
},
["Urzeitliches Feuer"] = {
1218113,
},
["Urzeitlicher Frost"] = {
1218116,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Schrottsägen"] = {
1218127,
1218140,
},
["Brennende Kerzen"] = {
1218130,
1218131,
1218132,
1218133,
1218135,
},
["Explosives Pulver"] = {
1218150,
1218151,
},
["Brennende Wrackteile"] = {
1218153,
1219470,
},
["Banner des Dampfdruckkartells"] = {
1218160,
},
["Banner der Schwarzmeer AG"] = {
1218161,
},
["Banner der Venture Co."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Schmiedeeisernen Kronleuchter mit drei Kerzen sammeln"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Schmiedeeiserne Stehlampe sammeln"] = {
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
["\"Abfallsammlung\""] = {
1218173,
1218174,
},
["Zahltag"] = {
1218175,
},
["Müllschuss"] = {
1218177,
},
["Leerenerfüllte Scheiterhaufenbrandexplosion"] = {
1218186,
1218190,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Accountdaten erhöhen"] = {
1218192,
},
["Charakterdaten erhöhen"] = {
1218193,
},
["Leerenerfülltes Scheiterhaufenbrandöl"] = {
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
["Metallisches Zermalmen"] = {
1218202,
},
["Gebundenen Schrecken der Leere beschwören"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Gebundenen Leerenpirscher beschwören"] = {
1218208,
},
["Heraufskalieren 1"] = {
1218213,
},
["Heraufskalieren 2"] = {
1218214,
},
["Heraufskalieren 3"] = {
1218215,
},
["Kanisterkanalisierung"] = {
1218222,
},
["Magnetische Raserei"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["Leerenvernarbter Greif"] = {
1218229,
},
["Nexusfraktur"] = {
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
["Unkontrollierte Wattzahl"] = {
1218250,
},
["Fieses Niesen"] = {
1218252,
1218261,
1218263,
1218265,
},
["Spielzeugfeuerblitz"] = {
1218257,
},
["Riesenschlag"] = {
1218258,
},
["Mechaverschrotter einsetzen"] = {
1218259,
},
["Spielzeugfunkenblitz"] = {
1218260,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Winziger Schlag"] = {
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
["Teufelsboden"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["Käferhirn"] = {
1218293,
},
["Irgendetwas stimmt nicht"] = {
1218294,
1218298,
},
["Noggenfoggers Riesenauslese"] = {
1218297,
},
["Noggenfoggers Zwergenauslese"] = {
1218300,
},
["Autobewerberprototyp"] = {
1218301,
1218304,
},
["Leerengeschmiedeter Hengst"] = {
1218305,
},
["Leerenvernarbte Rudelmutter"] = {
1218306,
},
["Leerenvernarbter Windreiter"] = {
1218307,
},
["Elektropunkturtestmodell"] = {
1218310,
1218315,
},
["Noggenfoggers Frischeauslese"] = {
1218311,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Ny'alothischer Schattenwurm"] = {
1218314,
},
["Verderbnis der Aspekte"] = {
1218316,
},
["Leerenkristallpanther"] = {
1218317,
1226650,
},
["Leerensplosion"] = {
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
["Donnernder Zorn"] = {
1218335,
1218336,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Instabiles Schrapnell"] = {
1218342,
},
["Verbesserte Bluttechnologie"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Mengenteiler"] = {
1218353,
1218354,
1218355,
1218356,
},
["Ensemble: Umhang des ewigen Potenzials"] = {
1218357,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Werkstatt des Chaos"] = {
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
["Zeitflackern"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Auge des Chaos"] = {
1218378,
},
["Leerenvernarbter Papagei"] = {
1218379,
},
["Leerenvernarbter Skorpid"] = {
1218381,
},
["Leerenvernarbtes Weitschreiterküken"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Mysteriöse Schnelligkeit"] = {
1218388,
1296483,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Waffe auswählen"] = {
1218391,
},
["Bazooka der Düsternisverschmolzenen"] = {
1218392,
1218398,
},
["Schockrute der Düsternisverschmolzenen"] = {
1218393,
1218399,
},
["Knallfrösche der Düsternisverschmolzenen"] = {
1218394,
1218400,
},
["Kraftwumme der Düsternisverschmolzenen"] = {
1218395,
1218401,
},
["Nackenschlitzer der Düsternisverschmolzenen"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Als Beute markiert"] = {
1218405,
1263168,
},
["Ritualabschirmung"] = {
1218407,
1259928,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Punkte - Siegpunkte, Bonus (nach Kampf)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Sägeblatt werfen"] = {
1218412,
1218413,
},
["Authentische Muschelsuppe à la Lorenhall"] = {
1218414,
},
["Persönlicher Fischkutter"] = {
1218420,
1218424,
1218425,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Laden-aus-der-Kiste"] = {
1218435,
1218436,
},
["Schrott kauen"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Eisenfratze des Maschinengoblins"] = {
1218442,
},
["Fulminantes Gebrüll"] = {
1218447,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Mysteriöser Flinkschlag"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["Fix Notizen machen"] = {
1218459,
},
["Müllhaufensalve"] = {
1218461,
1218462,
},
["Schluckauf des Maschinengoblins"] = {
1218463,
},
["Zugemüllt"] = {
1218464,
},
["Unterhaltung"] = {
1218467,
},
["Rausschmeißer"] = {
1218468,
1219499,
1254486,
},
["Große Fratze des Maschinengoblins"] = {
1218469,
},
["Machine Gob's Iron Bonk"] = {
1218470,
},
["Brüllendes Lachen des Maschinengoblins"] = {
1218471,
},
["Dammtiefe"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Streubombenkanister"] = {
1218488,
1218489,
1218490,
1218491,
1218492,
1218493,
1220445,
1220446,
},
["Entladene Gigabombe"] = {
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
["Mysteriöse Zähigkeit"] = {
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
["Gigaexplosionsrückstände"] = {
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
["Gigaladung"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["Anspruch auf den täglichen Bonus"] = {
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
["Schwerer Stab der Variablen"] = {
1218526,
1218529,
1219455,
},
["Essenzschmaus"] = {
1218534,
1218538,
1221013,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Punktwerte, Bonus"] = {
1218536,
},
["Gezinktes Kartenspiel"] = {
1218537,
1219158,
},
["Wachenwall"] = {
1218539,
},
["Schale"] = {
1218540,
},
["Zone beschwören"] = {
1218541,
},
["Kein Anspruch auf den täglichen geheimnisvollen Bonus"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Ausstoßzone"] = {
1218552,
1218557,
1219466,
1219471,
1224082,
1246113,
},
["Fressnapf"] = {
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
["Einschlag einer Balliste der Sureki"] = {
1218561,
},
["Mit dem Lasso eingefangener Nekrorochen"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Schweren Stab der Variablen fallenlassen"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["Lorenhallmuschel"] = {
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
["Energieschneider"] = {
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
["Stromspulenprototyp"] = {
1218600,
1218704,
1218706,
1219081,
1221324,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Kalte Umarmung des Todes"] = {
1218603,
},
["Schwere Stab der Variablen"] = {
1218607,
},
["Rauswerfen"] = {
1218610,
},
["Schwindende Seele"] = {
1218614,
},
["Schattenflakfeuer"] = {
1218621,
1218633,
1219000,
1219002,
},
["Bühne"] = {
1218622,
},
["Versetzungsmatrix"] = {
1218625,
1218626,
1227910,
},
["Zermürbte Seele"] = {
1218627,
},
["Raketen des Durcheinanders"] = {
1218631,
1218696,
},
["Entfernt die Barriere"] = {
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
["Blutsteine"] = {
1218692,
1218698,
},
["Blutstein erschaffen"] = {
1218702,
},
["Hypergeladen"] = {
1218708,
},
["Explosion nach Explosion"] = {
1218712,
},
["Explosives Adrenalin"] = {
1218713,
},
["Improvisierter Zephyriumschrittmacher"] = {
1218714,
},
["Kurze Explosionspause"] = {
1218715,
},
["K.U.-J.O.s Flammendüsen"] = {
1218716,
1219410,
},
["Ablassen"] = {
1218717,
},
["Ensemble: Ornat der auserwählten Toten"] = {
1218718,
1218719,
1218720,
1218721,
},
["Ensemble: Aus Karazhan geborgene Ketten"] = {
1218734,
},
["Ensemble: Ornat des Immerflammenwissens"] = {
1218739,
1218740,
1218741,
1218742,
},
["Ensemble: Gewänder des Läuterers"] = {
1218743,
1218744,
1218745,
1218746,
},
["Ensemble: Vermächtnis von Azj'Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Ensemble: Gewänder des zweiten Gesichts"] = {
1218751,
1218752,
1218753,
1218754,
},
["Ensemble: Tracht des Astralhüters"] = {
1218755,
1218756,
1218757,
1218758,
},
["Ensemble: Gewänder der umhüllten Dissonanz"] = {
1218759,
1218760,
1218761,
1218762,
},
["Ensemble: Schlachtrüstung der Verdammnisklinge"] = {
1218763,
1218764,
1218765,
1218766,
},
["Ensemble: Adlerkrallenschlachtrüstung"] = {
1218767,
1218768,
1218769,
1218770,
},
["Ensemble: Ornat der gefesselten Elemente"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Ensemble: Schreckenswyrmkampfplatte"] = {
1218776,
1218777,
1218778,
1218779,
},
["Ensemble: Kampfplatte des Hochlords"] = {
1218780,
1218781,
1218782,
1218783,
},
["Ensemble: Kriegsplatte des Obsidianaspekts"] = {
1218784,
1218785,
1218786,
1218787,
},
["Ensemble: Ornat des arkanen Gewitters"] = {
1218788,
1218789,
1218790,
1218791,
},
["Ensemble: Gewänder der blinden Absolution"] = {
1218792,
1218793,
1218794,
1218795,
},
["Ensemble: Diabolische Gewandung"] = {
1218796,
1218797,
1218798,
1218799,
},
["Ensemble: Rüstung des Dämonenbanns"] = {
1218800,
1218801,
1218802,
1218803,
},
["Ensemble: Sturmherzgewandung"] = {
1218804,
1218805,
1218806,
1218807,
},
["Ensemble: Xuens Schlachtrüstung"] = {
1218808,
1218809,
1218810,
1218811,
},
["Ensemble: Rüstung des beißenden Schlächters"] = {
1218812,
1218813,
1218814,
1218815,
},
["Ensemble: Rüstung des Wildpirschers"] = {
1218816,
1218817,
1218818,
1218819,
},
["Ensemble: Ornat des Himmelsbrechers"] = {
1218820,
1218821,
1218822,
1218823,
},
["Ensemble: Rüstung des Grabwärters"] = {
1218824,
1218825,
1218826,
1218827,
},
["Ensemble: Rüstung des strahlenden Lichtbringers"] = {
1218828,
1218829,
1218830,
1218831,
},
["Ensemble: Rüstung des Titanenansturms"] = {
1218832,
1218833,
1218834,
1218835,
},
["Ensemble: Runengebundenes Ornat"] = {
1218836,
1218837,
1218838,
1218839,
},
["Ensemble: Gewandung des güldenen Seraphs"] = {
1218840,
1218841,
1218842,
1218843,
},
["Ensemble: Ornat des grimmigen Inquisitors"] = {
1218844,
1218845,
1218846,
1218847,
},
["Ensemble: Gewänder des Teufelstöters"] = {
1218848,
1218849,
1218850,
1218851,
},
["Ensemble: Bärenfellschlachtrüstung"] = {
1218852,
1218853,
1218854,
1218855,
},
["Ensemble: Chi-Jis Schlachtrüstung"] = {
1218856,
1218857,
1218858,
1218859,
},
["Ensemble: Tracht des schneidigen Strolchs"] = {
1218860,
1218861,
1218862,
1218863,
},
["Ensemble: Gewand des Schlangenpirschers"] = {
1218864,
1218865,
1218866,
1218867,
},
["Ensemble: Gewand der ehrwürdigen Geister"] = {
1218868,
1218869,
1218870,
1218871,
},
["Ensemble: Rüstung des Schreckensritus"] = {
1218872,
1218873,
1218874,
1218875,
},
["Ensemble: Kampfplatte der Lichtspeerspitze"] = {
1218876,
1218877,
1218878,
1218879,
},
["Ensemble: Schlachtrüstung des Kolosses"] = {
1218880,
1218881,
1218882,
1218883,
},
["Ensemble: Gewänder des Aaswebers"] = {
1218884,
},
["Ensemble: Schlachtrüstung des Netherscheusals"] = {
1218885,
},
["Ensemble: Schuppenrüstung der Ered'ruin"] = {
1218886,
},
["Ensemble: Xorothianische Plattenrüstung"] = {
1218887,
},
["Ensemble: Gewänder der Manaversengten"] = {
1218888,
},
["Ensemble: Terrortuch der Seehexe"] = {
1218889,
},
["Ensemble: Mondfallroben"] = {
1218890,
},
["Ensemble: Schlachtrüstung des Schreckensbalgpirschers"] = {
1218891,
},
["Ensemble: Nachtbalgmantel"] = {
1218892,
},
["Ensemble: Zinnobertalknochenbalg"] = {
1218893,
},
["Ensemble: Ketten des umklammernden Albtraums"] = {
1218894,
},
["Ensemble: Ketten von Helheim"] = {
1218895,
},
["Ensemble: Bindungen der Dunkelwache"] = {
1218896,
},
["Ensemble: Silberplattenrüstung aus Suramar"] = {
1218897,
},
["Ensemble: Metall des Tauchers von Jandvik"] = {
1218898,
},
["Ensemble: Sonnenplattenrüstung des Leylinienbeschützers"] = {
1218899,
},
["Ensemble: Gewand der entliehenen Seelen"] = {
1218900,
},
["Ensemble: Blutschwurgewänder"] = {
1218901,
},
["Ensemble: Gewandung der ewigen Nacht"] = {
1218902,
},
["Ensemble: Bindungen des hungernden Fleisches"] = {
1218903,
},
["Ensemble: Dürstende Bälge"] = {
1218904,
},
["Ensemble: Nachtpirschergewand"] = {
1218905,
},
["Ensemble: Rüstung der Auserwählten des Himmelsvaters"] = {
1218906,
},
["Ensemble: Rabenstahlrüstung"] = {
1218907,
},
["Ensemble: Schuppenrüstung der verschlingenden Nacht"] = {
1218908,
},
["Ensemble: Ehrengeschmiedete Rüstung der Tapferkeit"] = {
1218909,
},
["Ensemble: Blutgeschmiedete Kampfplattenrüstung"] = {
1218910,
},
["Ensemble: Nachtgeschmiedete Teufelsplatte"] = {
1218911,
},
["Ensemble: Tiefgrüne Roben des Traumschreibers"] = {
1218912,
},
["Ensemble: Lodernde Roben des Traumschreibers"] = {
1218913,
},
["Ensemble: Gewänder des Traumbehüters"] = {
1218914,
},
["Ensemble: Gewänder des Traumsuchers"] = {
1218915,
},
["Ensemble: Gewänder der Nachtrune"] = {
1218916,
},
["Ensemble: Gewänder der Erdrune"] = {
1218917,
},
["Ensemble: Gewänder der Himmelsrune"] = {
1218918,
},
["Ensemble: Goldener Töternarbenschutz"] = {
1218919,
},
["Ensemble: Silberner Töternarbenschutz"] = {
1218920,
},
["Ensemble: Teufelsblutgetränkte Schlachtrüstung"] = {
1218921,
},
["Ensemble: Schlachtgewand des Seeräubers"] = {
1218922,
},
["Ensemble: Schlachtgewand des Lichtungsräubers"] = {
1218923,
},
["Ensemble: Brigantine der Himmelswiege"] = {
1218926,
},
["Ensemble: Brigantine der Meereswiege"] = {
1218928,
},
["Ensemble: Schlachtschuppenrüstung des Jarls"] = {
1218929,
},
["Ensemble: Ausrüstung des Smaragddrachenjägers"] = {
1218930,
},
["Ensemble: Ausrüstung des Rubindrachenjägers"] = {
1218931,
},
["Ensemble: Teufelsgezeichnete Schuppen"] = {
1218932,
},
["Ensemble: Runenrüstung der Sonnenwiege"] = {
1218933,
},
["Ensemble: Drachenschuppen vom Höhengipfel"] = {
1218934,
},
["Ensemble: Drachenschuppen des Traumwalds"] = {
1218935,
},
["Ensemble: Drachenschuppen des Erdbrechers"] = {
1218936,
},
["Ensemble: Drachenschuppen des Feuerwurms"] = {
1218937,
},
["Ensemble: Kampfhörner des Jarls"] = {
1218939,
},
["Ensemble: Kriegsharnisch des Sturmchampions"] = {
1218940,
},
["Ensemble: Kriegsharnisch der Val'kyr"] = {
1218941,
},
["Ensemble: Smaragdplattenrüstung des Traumverteidigers"] = {
1218942,
},
["Ensemble: Geflügelte Plattenrüstung des Champions von Valhalas"] = {
1218943,
},
["Ensemble: Argusurüstung des Dämonenfluchs"] = {
1218944,
},
["Ensemble: Stygische Bälge"] = {
1218945,
},
["Ensemble: Opfergewand von Eredath"] = {
1218946,
},
["Ensemble: Kampfplatte der antorischen Wache"] = {
1218947,
},
["Ensemble: Tradition der Lichtgeschmiedeten – Heiliges Gold"] = {
1218949,
},
["Ensemble: Tradition der Lichtgeschmiedeten – Holosteinbesetzt"] = {
1218950,
},
["Ensemble: Tradition der Lichtgeschmiedeten – Blutrote Rache"] = {
1218951,
},
["Ensemble: Tradition der Shal'dorei – Weingartenrot"] = {
1218952,
},
["Ensemble: Runensprecherornat von Hrydshal"] = {
1218953,
},
["Ensemble: Mondsicheltalgewand"] = {
1218954,
},
["Ensemble: Weinrotes königliches Gewand"] = {
1218955,
},
["Ensemble: Ornat der Leyliniengelehrten"] = {
1218956,
},
["Ensemble: Hochbergbälge"] = {
1218957,
},
["Ensemble: Haustvaldlederrüstung"] = {
1218958,
},
["Ensemble: Zobelfellgewänder"] = {
1218959,
},
["Ensemble: Ausrüstung des Llothienstreuners"] = {
1218960,
},
["Ensemble: Schreckensdornrüstung"] = {
1218961,
},
["Ensemble: Schuppen der unvergessenen Ewigkeit"] = {
1218962,
},
["Ensemble: Sturmgeborene Laminarrüstung"] = {
1218963,
},
["Ensemble: Flussschuppen vom Hochberg"] = {
1218964,
},
["Ensemble: Knochenschützer des Donnergipfels"] = {
1218965,
},
["Ensemble: Kleidung des Absolventen von Nar'thalas"] = {
1218966,
},
["Ensemble: Kampfplatte von Kal'delar"] = {
1218967,
},
["Ensemble: Totenornat der Vrykul"] = {
1218968,
},
["Ensemble: Stoffrüstung des Verdammnisklägers"] = {
1218969,
},
["Ensemble: Lederrüstung des Arinorhüters"] = {
1218970,
},
["Ensemble: Kettenrüstung des Oronaarjüngers"] = {
1218971,
},
["Ensemble: Plattenrüstung der Prätoriumwache"] = {
1218972,
},
["Ensemble: Ornat der zerschlagenen Priesterschaft"] = {
1218973,
},
["Ensemble: Lederrüstung der Lunarseuche"] = {
1218974,
},
["Ensemble: Schreinbrecherschlachtrüstung"] = {
1218975,
},
["Ensemble: Kriegsplatte des Mondbrechers"] = {
1218976,
},
["Ensemble: Stygische Seide"] = {
1218977,
},
["Ensemble: Garothikampfplatte"] = {
1218978,
},
["Posifiziert"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Per Arkantransporter reisen"] = {
1219009,
1219119,
1241535,
1241544,
},
["Negifiziert"] = {
1219011,
},
["Angezeigte Aura anwenden"] = {
1219015,
},
["Passagier im 99-G-Genickbrecher"] = {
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
["Bewegungssteuerung arkanes Sieb"] = {
1219032,
1219033,
},
["Jetzt wird's heiß"] = {
1219035,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["Polarisierte Katastrophexplosion"] = {
1219047,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extraktion eingesammelt"] = {
1219050,
},
["Schaltkreisneustart"] = {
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
["Myi Koo beschwören"] = {
1219070,
1228043,
},
["Wirbelnder Abgrund"] = {
1219074,
1219075,
1219078,
1219210,
1234562,
1234563,
1234811,
1234845,
},
["Sengender Biss"] = {
1219088,
1219089,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Pflanzenexplosion"] = {
1219092,
},
["Müllcontainer werfen"] = {
1219094,
1219096,
1219097,
1219116,
1219117,
},
["Schlammgetragen"] = {
1219102,
},
["Gigaschocks Schockkappe"] = {
1219103,
},
["Sanikopter der Düsternisverschmolzenen"] = {
1219104,
1220488,
1220539,
1220592,
1220605,
1220641,
},
["Präventives Manöver"] = {
1219122,
},
["Schoßkäfer"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Ausweidendes Schlitzen"] = {
1219163,
},
["Leerenrückstände beschwören"] = {
1219167,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["Herbei, Ihr Leut'"] = {
1219180,
1219181,
},
["[DNT] Ping Unit"] = {
1219186,
},
["Die Oasenanzeige"] = {
1219196,
},
["Myi-Koo-Hieb"] = {
1219197,
},
["Ist er nicht niedlich?!"] = {
1219202,
1219203,
},
["Berserkergebrüll"] = {
1219209,
1227751,
},
["Adoptiert einen Schoßkäfer!"] = {
1219213,
1219214,
},
["Spendet!"] = {
1219215,
},
["Spendet an die Oase!"] = {
1219216,
},
["Kommt zur Oase"] = {
1219218,
},
["Kommt zur Oase!"] = {
1219219,
},
["Venture muckt auf, Zeitlinienszene"] = {
1219220,
},
["Atomisieren"] = {
1219223,
1221110,
1226334,
1246120,
1260890,
},
["Myi-Koo-Blocker"] = {
1219251,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Arkanokanone der Auslöschung"] = {
1219263,
1219346,
1219347,
1219439,
1233999,
1252407,
},
["Geißel der Aspekte"] = {
1219265,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Verstärker zerstören"] = {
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
["Gallykies-Schädlingsvernichter"] = {
1219278,
1219279,
1219280,
1219281,
1229331,
},
["Experimentelle Panzerung"] = {
1219283,
1225927,
1225928,
},
["Kumpanen rufen"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["Gigaladungssteuerung"] = {
1219287,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Letzter Ausweg des Müllzauberers"] = {
1219294,
1219296,
1219301,
1219314,
},
["Treibstoffbehälter tragen"] = {
1219297,
},
["Vertrag zur Lohnverdoppelung"] = {
1219298,
},
["Abfallkalypse"] = {
1219299,
},
["Überladene Blitze"] = {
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
["Mmm, Tacos..."] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Ereignis: Arthas erschaffen"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Strahlende Elektrizität"] = {
1219318,
1219319,
1219322,
1227443,
},
["Schicksalsumkehr"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Leerenmasse beschwören"] = {
1219328,
},
["Fraktion: Allianz"] = {
1219330,
},
["Gallykies-Finalschlag"] = {
1219331,
1219333,
},
["Swimming [DNT]"] = {
1219332,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Nullbombe - Umkehren"] = {
1219336,
},
["Kommerzialisiererverkleidung"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Assassinen anpingen"] = {
1219349,
},
["Potente Manarückstände"] = {
1219354,
1223313,
},
["Feurige Landung"] = {
1219366,
1252548,
},
["Verzierten Steinkamin sammeln"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Schrottraketen"] = {
1219384,
1219385,
1219386,
},
["Rache der Fische"] = {
1219391,
1219398,
},
["Fischplumpser"] = {
1219393,
1219395,
},
["Sabbernder Schleim"] = {
1219405,
},
["Bund der Tierherrschaft"] = {
1219416,
1219417,
},
["Niedrigentropielegierungen"] = {
1219430,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Beweis hervorheben"] = {
1219435,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Manifestierte Matrizen"] = {
1219449,
1219450,
1219459,
1226752,
},
["[DNT] Diruj Void Glass Explode"] = {
1219451,
},
["Macht, dass Ihr hier wegkommt!"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Spezialität des Chefkochs"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Zeppelinschild"] = {
1219464,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
1224479,
1224542,
},
["\"Wissensbombe\""] = {
1219477,
},
["Rissklauen"] = {
1219482,
1219535,
},
["Offen"] = {
1219488,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["VFX"] = {
1219495,
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Tourgespräch abbrechen"] = {
1219502,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Beeindruckt"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Vernichtender Beschuss"] = {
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
["Bindender Wurfspeer"] = {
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
["Sphärenstoß"] = {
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
["ReverseCast: Herausforderung"] = {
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
["Verkörperlichen"] = {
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
["<DNT> Package"] = {
1219589,
},
["Spur des tintengebundenen Kodex"] = {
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
["Abgründige Rückhand"] = {
1219598,
1219599,
},
["Vergrößert von Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Notausgangsknopf"] = {
1219608,
},
["Hakenruck"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Altmodische Weichtatze"] = {
1219626,
},
["Zauberbuchbegleiter"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Rückhandziel"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["Weather Test"] = {
1219653,
1257561,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["\"Feuerfester\" Wumms"] = {
1219656,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["\"Schockfeste\" Limo"] = {
1219665,
},
["Zum Lager teleportieren"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Vom Kurs abgekommen"] = {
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
["Überheblichkeit"] = {
1219684,
1219685,
1219690,
},
["Verstärkter Mechanoid"] = {
1219687,
1223364,
},
["Schlüsselsteinlegende erhalten"] = {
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
["Unter ihrer Macht"] = {
1219699,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Gefleckte schwarze Reitziege"] = {
1219705,
},
["Arthas beginnen"] = {
1219709,
1285801,
},
["Aufgeladener Blitz"] = {
1219712,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Unbewaffneter Angriff"] = {
1219715,
1248474,
},
["Frontalkollision"] = {
1219717,
},
["Azurschnelligkeit"] = {
1219723,
},
["Auf der Suche..."] = {
1219725,
},
["Omhüter"] = {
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
["Leerenfall"] = {
1219746,
1253304,
1256301,
1256302,
1256322,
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
["Kristalline Rückhand"] = {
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
["Chaotische Offenbarung"] = {
1220388,
1220389,
1220393,
},
["Heißer Co'latee"] = {
1220391,
},
["Zerschmetternde Rückhand"] = {
1220394,
1220395,
1227376,
1239848,
},
["Angebohrt!"] = {
1220396,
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
["Turbogeladen"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turboaktivierung"] = {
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
["Leerenmeteor"] = {
1220469,
1220484,
},
["Schrottmaestros fauliger Müll"] = {
1220481,
1220483,
},
["Überladener Überfall"] = {
1220482,
1220485,
},
["Protokoll: Reinigen"] = {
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
["Plünderer des Kartells Xy"] = {
1220493,
},
["Eruptives Gefüge"] = {
1220494,
1220500,
},
["Eisenschmiedeblasen abbrechen"] = {
1220495,
},
["Orgrimmarblasen abbrechen"] = {
1220504,
},
["Kreischende Brutalität"] = {
1220506,
},
["Abgründiges Wums!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["Schmale Innenwand sammeln"] = {
1220524,
},
["Innentür aus Orgrimmar sammeln"] = {
1220525,
},
["Innenwand aus Orgrimmar sammeln"] = {
1220526,
},
["Mehr Schwarzblut, Zeitlinienszene"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["Einer zu viel"] = {
1220531,
1220590,
},
["Instabile Splitterbombe"] = {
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
["Von Zwietracht zerfressen"] = {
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
["Runde Innensäule aus Orgrimmar sammeln"] = {
1220575,
},
["Quadratische Innensäule aus Orgrimmar sammeln"] = {
1220576,
},
["Torentia herausfordern"] = {
1220583,
},
["Zur Brennenden Steppe"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Innensäule aus Sturmwind sammeln"] = {
1220599,
},
["Schmale Innenwand aus Sturmwind sammeln"] = {
1220600,
},
["Innenwand aus Sturmwind sammeln"] = {
1220601,
},
["Innentür aus Sturmwind sammeln"] = {
1220603,
},
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["Siegel verbrauchen"] = {
1220609,
1220766,
},
["Bronzekraft"] = {
1220615,
},
["Trank genommen"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Dose mit Stärkungen"] = {
1220620,
},
["Flasche der Unsichtbarkeit"] = {
1220621,
1234058,
},
["Torentias Siegel verbrauchen"] = {
1220622,
},
["Phiole der Heilung"] = {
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
["Identitätsprüfung"] = {
1220636,
1220638,
1220709,
1223908,
},
["Identitätsklon"] = {
1220639,
},
["Leerengeschunden"] = {
1220640,
},
["Abgehärtete Schlüsselsteine"] = {
1220643,
},
["Zum \"Wiederverwerten\" markiert"] = {
1220648,
},
["Verstörender Sand der Zeit"] = {
1220660,
},
["Verstörende Sande der Zeit"] = {
1220661,
1220690,
1232931,
},
["Korrupte Loyalität"] = {
1220663,
},
["Überladenes Schmettern"] = {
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
["Bestelltes Essen genommen"] = {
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
["Instabile Arkanglyphe"] = {
1220727,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Explosiver Ruhestein"] = {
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
["Mysteriöse Wiederbelebung"] = {
1220736,
},
["[DNT] Singed"] = {
1220737,
},
["Überladene Barriere"] = {
1220739,
1220755,
1220758,
1221107,
},
["Der Wiederverwerter"] = {
1220752,
1220757,
1221313,
},
["Bär ausgerüstet"] = {
1220753,
},
["Torq zum Mitnehmen"] = {
1220759,
1220760,
},
["Kanister des Mechingenieurs"] = {
1220761,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Detonation des Strippenziehers"] = {
1220763,
},
["Leuchtendo zum Mitnehmen"] = {
1220767,
1220768,
},
["RP-Sprechblase über Gazlowe MBB"] = {
1220771,
},
["Teufelslord beschwören"] = {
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
["Selbstsichernde Manschettenbombe"] = {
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
["Sozialverträgliche Trinkgeldtruhe"] = {
1220786,
},
["Großzügige Trinkgeldtruhe"] = {
1220787,
},
["Extravagante Trinkgeldtruhe"] = {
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
["Finderlohn"] = {
1220833,
1220837,
1220838,
1220839,
},
["Krabbumm"] = {
1220834,
},
["Leitungsverleger des Garbagio"] = {
1220840,
},
["Steuerungsschmelze"] = {
1220846,
},
["Violettisiert"] = {
1220849,
},
["Grünisiert"] = {
1220851,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Hungrige Müllmilbe"] = {
1220857,
},
["Spieleraussehen löschen"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["RP-Sprechblase über Grimla VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["C.H.E.T.T."] = {
1220870,
1221183,
},
["Mysteriöser Großbrand"] = {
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
["Mysteriöser Systemschock"] = {
1220895,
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
["Überfliegerkawummstein des Garbagio"] = {
1220989,
},
["Mysteriöse Frostfessel"] = {
1220992,
},
["Frostgebunden"] = {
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
["Mysteriöse Bebensplitter"] = {
1221007,
},
["Bebensplitter"] = {
1221008,
1221014,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Kanalisierung: 'Arkanstrahl' auf Ziel"] = {
1221015,
1252706,
1270441,
},
["Kanalisieren: Schatten mit Arkan fangen"] = {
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
["Kanalisieren: Bereich mit Arkan erfüllen"] = {
1221023,
},
["Gefängnis der Astralen gefangen"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Feuersturmbrandmal"] = {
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
["Engpass bei Kaja'Cola-Sechserpacks"] = {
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
["Klatschbestätigungsgespräch"] = {
1221077,
},
["X-TREM-Transportsystem"] = {
1221078,
1221102,
1221138,
},
["Preisgekrönter Lack des Eroberers"] = {
1221088,
},
["Preisgekrönte Lackfarbe des Eroberers"] = {
1221091,
},
["Verführen"] = {
1221101,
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
["Sturzrad-Absteigen"] = {
1221112,
},
["Saftiger Burger"] = {
1221113,
},
["\"Herausfordernder\" mickriger Fisch"] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Herzhafte Keule"] = {
1221116,
},
["Kuchen von einem Fan"] = {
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
["Prächtiger K'arroc"] = {
1221132,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["Schallender Ritualmatsch"] = {
1221145,
},
["Schlammecho"] = {
1221146,
1221151,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Hufeisen aufnehmen"] = {
1221153,
1221157,
1221158,
1221159,
},
["A.S.M.R.-Prototyp"] = {
1221155,
},
["Metamorphosis Duration"] = {
1221169,
},
["Sturzrad-Rufe"] = {
1221175,
},
["Verfluchtes Hufeisen"] = {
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
["Woge der mysteriösen Weisheit"] = {
1221184,
},
["Dunkles Spucken"] = {
1221186,
},
["Saisonaler Dungeon"] = {
1221188,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Punkte - während des Kampfs"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["Zo'kita-Schutzausrüstung"] = {
1221202,
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Midnight-Skalierungsaura"] = {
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
["Mister TIEFENFORSCHER aktivieren"] = {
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
["Ihr Monster..."] = {
1221232,
},
["Die Weberin"] = {
1221233,
1238123,
1259730,
},
["Der General"] = {
1221234,
1238125,
1259734,
},
["Der Wesir"] = {
1221235,
1238126,
1259735,
},
["Belobigung der Durchtrennten Fäden"] = {
1221237,
1238127,
1259728,
},
["Lorenhall-Weltquest"] = {
1221239,
},
["[DNT] Debug - Blowout Knockback"] = {
1221240,
},
["Sturmanspringen"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Schild schmieden"] = {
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
["Forscher von Lorenhall"] = {
1221265,
},
["Stink"] = {
1221268,
},
["Weltbosse"] = {
1221269,
},
["Zo'kitafrucht pflücken"] = {
1221279,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Punkte - Nach dem Kampf, Bonus"] = {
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
["Obere Fußketten"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Biodruck I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Kanalisierung: 'Leerenstrahl' auf Ziel"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Ensemble: Der Klügste in der Stadt"] = {
1221358,
},
["Kürzlich gewaschen"] = {
1221374,
},
["Garbagiolizenzierte Marke"] = {
1221381,
},
["Lorenhallvorratskiste"] = {
1221382,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Biodruck II"] = {
1221399,
1221400,
},
["Leerruferbindung"] = {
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
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
},
["Ensemble: Der Raffinierteste in der Stadt"] = {
1221443,
},
["Ensemble: Der Listigste in der Stadt"] = {
1221444,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
