local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Ensemble: Der Härteste in der Stadt"] = {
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
["Erfreut, Euch käsenzulernen?"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Phantomschritt"] = {
1221474,
1221475,
},
["Woge der K'areshi"] = {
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
["Spielercharakteraura: Ruf der Legenden"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["Trinkt aus!"] = {
1221516,
},
["Fluidum Sexus"] = {
1221521,
},
["Auf Hob"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Rattenmodus"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Unberechenbares Ritual"] = {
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
["Schlechter Schlick"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Seelenbombardement"] = {
1221556,
1221558,
1221559,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Seelengeflecht"] = {
1221563,
1221565,
1236327,
1236376,
1297633,
1303916,
1309624,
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
["Ewiger Elan"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Fungi erwecken"] = {
1221622,
1221756,
1221758,
1221901,
1300034,
1300035,
},
["Pilzling"] = {
1221639,
},
["Beweise vorlegen"] = {
1221643,
1221683,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Sprung des Jägers"] = {
1221676,
},
["Speer der Lichtspitze"] = {
1221677,
1221678,
1221692,
1221696,
1221705,
1221706,
1221748,
},
["Sprung des Weitenpirschers"] = {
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
["Unternehmerischer Schredderpanzer"] = {
1221694,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["Seuchenschuss"] = {
1221717,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["Repariert Transmogrifizierer"] = {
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
["Süßes Schnuckelchen"] = {
1221768,
},
["Kiste fallen lassen"] = {
1221775,
},
["Faulige Faust"] = {
1221781,
1222289,
},
["Platzende Pusteln"] = {
1221787,
1222278,
1281443,
},
["Sonnengesegnete Armbrust"] = {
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
["Wiederholbares Ereignis - Durchtriebene Duos - Countdown-Start bestätigen"] = {
1221842,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Countdown starten"] = {
1221846,
},
["Sattel aufnehmen"] = {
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
["Tasche aufnehmen"] = {
1221879,
},
["Zerfetzte Wolfsreiterausrüstung"] = {
1221899,
},
["Teppich untersuchen"] = {
1221920,
},
["Mug'Zee"] = {
1221941,
},
["Leerenerscheinen"] = {
1221942,
1227907,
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
["Platzender Pilz"] = {
1221965,
1221974,
1286106,
},
["Fäulnisblitz"] = {
1221970,
},
["Und verurteilen"] = {
1221973,
},
["Pilzruf"] = {
1221990,
},
["Sporensprung"] = {
1222006,
1222011,
1222037,
1222124,
1222272,
},
["Self Ultra-Slow"] = {
1222022,
},
["Gewand des Waldwaschbären"] = {
1222040,
},
["Waldgewand des Grauwolfs"] = {
1222041,
},
["Gewand des flinken Fuchses"] = {
1222043,
},
["Gewand des Fuchses von Gilneas"] = {
1222045,
},
["Kosmischer Stachel"] = {
1222085,
},
["Schwärende Ranken"] = {
1222088,
1222091,
1222122,
1222125,
},
["Netherspurt"] = {
1222098,
1222100,
1222103,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Regenbogentornado"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Windende Ranken"] = {
1222129,
},
["Tiere des Behausungsdistrikts der Horde: Schlafen"] = {
1222146,
},
["Logik"] = {
1222154,
},
["Tiere des Behausungsdistrikts der Horde: Fressen"] = {
1222156,
},
["Tiere des Behausungsdistrikts der Horde: Arbeiten"] = {
1222157,
},
["Testvignettenblitz"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Verrottende Pusteln"] = {
1222176,
1222284,
},
["An kostenlosem Essen teilnehmen"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Stupsen"] = {
1222210,
},
["Zorn des Verschlingers"] = {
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
["Sporadisches Wachstum"] = {
1222264,
1222279,
1222513,
1295050,
},
["Wilder Bund"] = {
1222265,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["Hupen!"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Fungusritual"] = {
1222311,
1222316,
1222353,
1222405,
},
["Unsteter Strom"] = {
1222329,
},
["<DNT> Delay T15"] = {
1222340,
},
["Fäulnishieb"] = {
1222352,
1222368,
1222369,
},
["Runderneuerter Raketengleiter"] = {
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
["Kriecher reizen"] = {
1222371,
1222382,
1222519,
},
["Durchatmen!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Versand & Logistik: Zeitprüfung"] = {
1222388,
},
["Versand & Logistik: Auftragsserie"] = {
1222389,
},
["Oberhaupt: Mug'Zee"] = {
1222408,
1225932,
},
["Infizierte Spucke"] = {
1222470,
},
["Giftlache"] = {
1222484,
},
["Success Heal [DNT]"] = {
1222489,
},
["Platzender Verdammnispilz"] = {
1222495,
},
["Flüssigkeitsleck"] = {
1222510,
1222514,
1222515,
},
["Parierbemalung"] = {
1222534,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Bummpilze"] = {
1222566,
1222586,
1222594,
},
["NEUES goblinisches heißes Eisen"] = {
1222622,
1222637,
},
["Bullige Klaue"] = {
1222642,
},
["Bummpilz"] = {
1222654,
1222661,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Kreuzbefruchtung"] = {
1222684,
},
["Giftaura"] = {
1222692,
1222693,
1247420,
1247423,
},
["Fungustoben"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
},
["Unbewaffnete Kampfhaltung"] = {
1222727,
},
["Bewaffnete Kampfhaltung"] = {
1222733,
},
["Magie-Kampfhaltung"] = {
1222740,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Zupack-Kampfhaltung"] = {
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
["Punktezähler"] = {
1222751,
},
["Trefferpunkt abziehen"] = {
1222754,
},
["Leerenkaskade"] = {
1222755,
1222756,
1222758,
1227247,
},
["Trefferpunkt addieren"] = {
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
["Rasende Schwünge"] = {
1222827,
1222828,
1311850,
},
["Überladene Spulen"] = {
1222831,
1222842,
1222846,
},
["Wegwerfwürstchen"] = {
1222833,
},
["Einweggrill"] = {
1222834,
},
["Wegwerfhamburger"] = {
1222835,
1224444,
1224445,
},
["Lorenhallkiste"] = {
1222837,
},
["Ananasmartinibecher zum Sammeln"] = {
1222839,
},
["Halb verzehrtes Mittagessen"] = {
1222840,
},
["Hacker"] = {
1222853,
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
["RP Scene 0013 War Tank Destroyed"] = {
1222869,
},
["Streng limitierter Raketenschwimmer"] = {
1222880,
},
["RP Scene 0013 War Tank Jump"] = {
1222881,
},
["Kunsthandwerkskelch-Schwimmer"] = {
1222884,
},
["Biologisch produzierter Wallensteinfiletschwimmer"] = {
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
["Leerengier"] = {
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
["Gabe des Meeres"] = {
1222913,
1227082,
},
["Erschöpfte Leerengier"] = {
1222915,
},
["Geschnappte Ratte"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Unsägliche Leerengier"] = {
1222921,
},
["Verstärkte Leerengier"] = {
1222926,
},
["Ätherfragment"] = {
1222947,
},
["Freyas Träume"] = {
1222954,
},
["Mimirons Sauseraketen"] = {
1222955,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Pascal der Wunderwelpe"] = {
1222968,
},
["Auf Ungeziefer eingestimmter optischer Visualisierer"] = {
1222969,
},
["Helm 01 festlegen"] = {
1222973,
},
["Grüne Murlocverkleidung"] = {
1222978,
},
["Graue Fuchsverkleidung"] = {
1222979,
},
["Graue Haiverkleidung"] = {
1222980,
},
["Wegteleportieren"] = {
1222981,
1222983,
},
["Überladungspylon"] = {
1222985,
1222986,
1222987,
},
["Zertrümmerungskaskade"] = {
1222999,
},
["Umarmung von K'aresh"] = {
1223000,
1227001,
},
["<DNT> Random Line"] = {
1223003,
},
["Transportmittel sofort vernichten"] = {
1223004,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Grabende Eruption"] = {
1223006,
1223007,
1223008,
1226289,
1226290,
1226291,
1227777,
1227779,
1227789,
},
["Zum Lager teleportieren (aus Kuppel)"] = {
1223011,
},
["Erfülltes Kraut überladen"] = {
1223014,
},
["Untätig: ReadyFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Seismischer Einmal-Sprungkolben"] = {
1223018,
},
["Ensemble: Sturmbräus Sammlung"] = {
1223019,
},
["Niederträchtiger Angriff"] = {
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
["Garbagio-Treuekarte"] = {
1223041,
},
["Von Leerenschild geschützter K'arroc"] = {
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
["Detaillierte Baupläne"] = {
1223055,
},
["Arkane Turbine"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Straßenlaterne"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Bummkugel-Putter"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Ausstempeln"] = {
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
["Nemesis beschwören"] = {
1223092,
1223094,
1223107,
},
["Bombenangriff"] = {
1223093,
},
["Zerschmetternder Tobsuchtsanfall"] = {
1223096,
1225203,
},
["Harmonieblume"] = {
1223099,
1223101,
},
["Rotdorn"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Azerwurz"] = {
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
["Argentumblatt"] = {
1223129,
1223138,
},
["Strom'kars Macht"] = {
1223131,
},
["Manalilie"] = {
1223132,
1223139,
},
["Golem überladen"] = {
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
["Üppige Kräuter"] = {
1223140,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Üppiges Argentumblatt"] = {
1223146,
},
["Üppige Harmonieblume"] = {
1223148,
},
["Üppige Manalilie"] = {
1223149,
},
["Üppige Azerwurz"] = {
1223150,
},
["Üppiger Rotdorn"] = {
1223151,
},
["Entropisches Miasma"] = {
1223160,
1225327,
},
["Göttliche Wut"] = {
1223161,
1223163,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["Über die volle Distanz gehen"] = {
1223170,
1248358,
},
["Gesichtslosenmaske der Nemesis"] = {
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
["Schrecken des Ödlands"] = {
1223187,
},
["Verdrahtung zerreißen"] = {
1223188,
},
["Schrecken der Nacht"] = {
1223191,
1301313,
},
["Drohendes Vergessen"] = {
1223196,
1223202,
1235042,
1235045,
1239650,
},
["Leerenstich"] = {
1223205,
1223206,
1223343,
1253670,
},
["Entropische Konjunktion"] = {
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
["Chaotischer Energiepuls"] = {
1223219,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Arkanschlick"] = {
1223234,
1223235,
},
["Große Turmexplosion"] = {
1223239,
},
["Samen von Midnight pflanzen"] = {
1223244,
},
["Waffe anbieten"] = {
1223258,
},
["Hunger nach Macht"] = {
1223260,
1269942,
1279206,
},
["Eskalierende Verderbnis"] = {
1223261,
1223290,
1227032,
},
["Ungezügelter Zorn des Erdwächters"] = {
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
["Laut und deutlich"] = {
1223292,
},
["Gravitationskugeln"] = {
1223298,
1263982,
1310025,
},
["Rohre zerfetzen"] = {
1223302,
},
["Auszeit!"] = {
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
["Unzerstörbares Band"] = {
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
["Elektrostatische Wette"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["Auf einem Falkenschreiter"] = {
1223345,
},
["Falkenschreiter abbrechen"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Botverfolgung"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["Ausfallsicherung"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Ausfallsicherung anwenden"] = {
1223378,
1223449,
1223509,
},
["Leerengalle"] = {
1223390,
1225196,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Lichtblütenaktivierung"] = {
1223400,
1282188,
},
["Schlacht um die Brücke betreten"] = {
1223409,
},
["Heilende Strahlung"] = {
1223415,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Schlacht um die Brücke verlassen"] = {
1223434,
},
["Plunder durchsuchen"] = {
1223435,
1223438,
},
["Die Wildnis erhebt sich"] = {
1223436,
1223441,
1223444,
},
["Schlacht um die Brücke beenden"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Astrale Wache"] = {
1223453,
},
["Abhandlung über das Wissen des Rates"] = {
1223471,
1223472,
1223473,
},
["Aura Spalte A"] = {
1223483,
},
["Aura Spalte B"] = {
1223484,
},
["Aura Spalte C"] = {
1223485,
},
["Aura Spalte D"] = {
1223486,
},
["Aura Spalte E"] = {
1223489,
},
["Aura Spalte F"] = {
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
["\"Harmloser\" XL-Scharfschützenentferner"] = {
1223510,
1223511,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Fackelträger"] = {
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
["Destabilisierte Leere"] = {
1223532,
1223549,
1223551,
1223623,
1225145,
},
["Teufelsstein"] = {
1223534,
1223536,
1223537,
},
["Leerenglasverunreinigung"] = {
1223542,
},
["Bindemittel"] = {
1223543,
},
["Unheilvolles Messglas"] = {
1223544,
},
["Seidene Opfergabe"] = {
1223545,
},
["Sehnsuchtsvolles Fluchmal"] = {
1223546,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Exquisites Gemälde"] = {
1223553,
1223554,
1223555,
},
["Pssst!"] = {
1223557,
1270750,
1270762,
1270763,
},
["Herzstillstandsdolch"] = {
1223562,
1223563,
},
["Teufelswyrmei"] = {
1223569,
1223570,
1223571,
},
["Portal in das Atrium"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Heruntergefallenes Essen"] = {
1223593,
},
["Energiegeladene Abwehr"] = {
1223597,
},
["Skrogzahn"] = {
1223600,
1223601,
1223603,
1223604,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Astrale Erschöpfung"] = {
1223611,
},
["Astrale Barriere"] = {
1223612,
1226567,
1226569,
},
["Astrale Barrikade"] = {
1223614,
},
["Verfluchter Blick"] = {
1223615,
1223620,
1223634,
1223661,
1258656,
1258657,
1258658,
},
["Fackel ablegen"] = {
1223622,
},
["Fallen lassen und wälzen"] = {
1223626,
},
["Rausrufen"] = {
1223627,
},
["Test der Feuerkanalisierung"] = {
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
["Synaptischer Nexus"] = {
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
["Merkwürdige Kreaturen"] = {
1223678,
},
["Tick-Tack-Kanister"] = {
1223680,
1229328,
},
["Kürzlich gestreichelt"] = {
1223681,
1311821,
},
["Haustier"] = {
1223682,
1241073,
},
["Torentias Ambition"] = {
1223685,
},
["Severums Hunger"] = {
1223686,
},
["Geliebt doch geflohen"] = {
1223693,
},
["Erzwungener Sonnenschein"] = {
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
["Lauffeuerarsenal"] = {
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
["Blendspritzer"] = {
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
["Mit Konsole interagiert"] = {
1223729,
},
["Sprengstofffässer"] = {
1223744,
},
["Goblinprobleme"] = {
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
["Schlangen anlocken"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Augenmörser"] = {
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
["Verdreifachung"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["Die Wildnis herausfordern"] = {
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
["Zeichen von Azeroth"] = {
1223878,
},
["Wildniswahrnehmung"] = {
1223879,
1225704,
},
["Augenbeschuss"] = {
1223880,
1223881,
1223882,
1223883,
1223885,
1245616,
},
["Geistextraktion"] = {
1223884,
},
["Geheiligter Foliant des Abtes"] = {
1223886,
1223887,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Eigenschaften"] = {
1223896,
1241417,
1313331,
},
["Geheiligter Foliant des Zeloten"] = {
1223898,
1223899,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["Geheiligter Foliant des Kreuzfahrers"] = {
1223901,
1223902,
},
["Geheiligter Foliant des Klerikers"] = {
1223903,
1223904,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Nichts verschwenden"] = {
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
["Hand des Lichts"] = {
1223935,
},
["Strahlende Überbleibsel tragen"] = {
1223938,
},
["Leben kanalisieren"] = {
1223940,
1225832,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Phasenschmaus"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
1224009,
},
["Kanalisiertes Leben"] = {
1223945,
1224570,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Vinnie-Option - Berühmt"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["Ergebenen"] = {
1223952,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Kosmischer Stich"] = {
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
["Strahlende Überbleibsel fallen lassen"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Essenzvereinigung"] = {
1223967,
},
["Ausgetrocknete Schlange wässern"] = {
1223969,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Verbitterung"] = {
1223976,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Stärkung - Jubelbombe - Beinahe berühmt"] = {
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
["Aus der Zeit gefallen"] = {
1223994,
1245304,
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
["Wiederholbares Ereignis - Durchtriebene Duos - Vinnie-Option - Duoliebling"] = {
1224008,
},
["Reinigender Blitz"] = {
1224018,
1241680,
1242130,
1251721,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Vinnie-Option - Duoliebling, Underdog"] = {
1224023,
},
["Mystische Peitsche"] = {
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
["Ensemble: Plattenrüstung des Schrottsammlers"] = {
1224030,
},
["Advert (DNT)"] = {
1224031,
1282577,
},
["Ensemble: Explosionsgestählte Waffen"] = {
1224035,
},
["Ensemble: Nitrobeschlagene Ausrüstung"] = {
1224038,
},
["Ensemble: Giftinjektionsharnisch"] = {
1224040,
},
["Arsenal: Waffen von Lorenhall"] = {
1224041,
},
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["Magische Gießkanne"] = {
1224045,
},
["Magisches Gießen"] = {
1224047,
1303849,
},
["Managleiter des Tiefenforschers"] = {
1224048,
},
["Konsole deaktivieren"] = {
1224049,
},
["Kondensator sabotieren"] = {
1224052,
},
["Überladene Leere"] = {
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
["Strahlende Verjüngung"] = {
1224063,
},
["Glyphe 'Käuzchen'"] = {
1224066,
1234336,
1234337,
1234338,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Ensemble: Sturmbräus sha-verzerrte Sammlung"] = {
1224080,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Erfolgsfortschritt - Verbindungen"] = {
1224085,
},
["Leerenabsonderungen"] = {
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
["Schrapnellgeschoss"] = {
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
["Verkleidungen bannen"] = {
1224106,
},
["Mauer schließen"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Trägt Kohle in sich"] = {
1224119,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Requisite - Gabe für Verbindungen"] = {
1224121,
},
["Astraler Griff"] = {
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
["Astrales Luftschiff: Flügel 1 - Kanister"] = {
1224293,
},
["Astrales Luftschiff: Heck 1 - Energiedüsen"] = {
1224294,
},
["Astrales Luftschiff: Front 1 - Emitter"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Astrales Luftschiff: Spitze 1 - Quadgleiter"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Spezielle Darbietung"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["Unterhaltsam"] = {
1224312,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Astrales Luftschiff: Rumpffarbe 1 - Leere"] = {
1224319,
},
["Geschichten der Tapferkeit"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Glänzender Schleifstein"] = {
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
["Glänzender Gewichtsstein"] = {
1224332,
1224333,
1230759,
},
["Glänzender Klingenstein"] = {
1224334,
1224335,
1230760,
},
["Glänzender Reparaturhammer"] = {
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
["Aufgebrachte Schlangen besänftigen"] = {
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
["Überladener Pionier"] = {
1224386,
},
["Elektrischer Pionier"] = {
1224387,
1225325,
1240361,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["Leerentor"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
1283270,
1283275,
1283328,
1283329,
},
["Kosmetisch - Fallschirm"] = {
1224396,
1224397,
1224398,
},
["Feuerwerksspritzer"] = {
1224399,
1224450,
},
["Dimensionale Instabilität"] = {
1224409,
1226326,
},
["Realitätsanker"] = {
1224413,
1224417,
1225521,
1225522,
},
["Zum Abendessen rufen"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Geretteter Zivilist"] = {
1224423,
},
["Gravitationsbombe werfen"] = {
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
["Silbermondgast"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Schnitt der Schreckensklinge"] = {
1224456,
},
["Schattenbeben"] = {
1224457,
1228149,
1234053,
1234054,
},
["Aegis des Schattenwandlers"] = {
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
["Zu den Ergebenen gehörend"] = {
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
["Geretteten Zivilisten beschwören"] = {
1224473,
1224485,
1224487,
},
["Verängstigen Bürger beschwören"] = {
1224475,
1224484,
1224486,
},
["[Do not use]Last Devotion"] = {
1224477,
},
["Strahlende Inspiration"] = {
1224480,
},
["Verängstigen Zivilisten beschwören"] = {
1224488,
},
["Geretteten Bürger beschwören"] = {
1224489,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Fallschirmsprung"] = {
1224491,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Fallschirmsprung, Start"] = {
1224493,
},
["Fallschirmsprung"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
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
["Wiederholbares Ereignis - Durchtriebene Duos - Fallschirmsprung, Landung"] = {
1224508,
},
["Toy Return Limiter [DNT]"] = {
1224509,
1227967,
},
["Toy Return Jump [DNT]"] = {
1224512,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["Terminas' Herrschaft"] = {
1224533,
},
["Gesichtslosenmaske der Rachsucht"] = {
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
["Leerenresonanz"] = {
1224544,
1242018,
1242021,
},
["Zeckengelage"] = {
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
["Schwärende Lichtblütenwurzeln"] = {
1224562,
},
["Tock die Uhrdogge"] = {
1224569,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["Emotestatus - Tanzen"] = {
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
["Phasensperre"] = {
1224584,
1242978,
},
["Kill Credit Rescue"] = {
1224587,
},
["Würgegriff des Lichts"] = {
1224603,
},
["Kosmetisch - Sonnenbrille der Bediensteten"] = {
1224642,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["Zerglingangriff"] = {
1224656,
1224665,
},
["Zerglingansturm"] = {
1224657,
1224666,
1224667,
},
["Zerglingangriff mit regelmäßigem Schaden"] = {
1224658,
1224660,
1224664,
},
["Passive Zerglingfähigkeit"] = {
1224659,
1224661,
1224663,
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
["Schwimmspurt"] = {
1224693,
1256703,
},
["Drachenfalke des Sonnenbrunnens beschwören"] = {
1224696,
1224705,
},
["Atemanzeige"] = {
1224700,
1271613,
1271614,
1271615,
1271620,
1289396,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Leerenschattierer"] = {
1224714,
1224717,
1236880,
1236881,
1245735,
1245736,
1253824,
1264285,
1264466,
1287728,
1304213,
},
["Läuterndes Schmettern"] = {
1224719,
1224733,
},
["Mauer zerschmettern"] = {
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
["Dekret: Eidgebunden"] = {
1224731,
1224734,
},
["Geschützter Kern"] = {
1224736,
1224749,
1231234,
},
["Eidgebunden"] = {
1224737,
1239997,
},
["Leuchtendes widerstandsfähiges Samenkorn pflanzen"] = {
1224738,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Drachenfalke des Sonnenbrunnens"] = {
1224751,
},
["Urtümliches widerstandsfähiges Samenkorn pflanzen"] = {
1224758,
},
["Wildes widerstandsfähiges Samenkorn pflanzen"] = {
1224759,
},
["Arkanböen"] = {
1224762,
1224763,
1224765,
},
["Eidbrecher"] = {
1224764,
},
["Knecht des Königs"] = {
1224767,
1249240,
1252449,
},
["Leerenloch beschwören"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Leerenlochangeln"] = {
1224771,
},
["Meeresvortex"] = {
1224773,
1303632,
},
["Wirbelndes Licht"] = {
1224774,
1224821,
},
["Halskette der Ergebenen"] = {
1224775,
},
["Herrschaft der Unterwerfung"] = {
1224776,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Ping für Klon beschwören"] = {
1224786,
},
["Wacht des Nexuskönigs"] = {
1224792,
1234816,
1234819,
1234948,
1250899,
},
["Bestellt"] = {
1224805,
},
["Bezwingen"] = {
1224812,
1224814,
1224815,
1224816,
1233492,
1233702,
1299509,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["Faols Segen"] = {
1224826,
1228382,
1284956,
1291029,
},
["Leerenberührtes Fragment"] = {
1224856,
1224916,
1224917,
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["Fünf-Sterne-Bewertung!"] = {
1224863,
},
["Schicksalsgebunden"] = {
1224865,
1225003,
1228380,
1245141,
},
["Fraktalbilder"] = {
1224867,
1225099,
1227760,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Siegel des Seelenbrechers"] = {
1224870,
1225149,
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Lichtverschmolzene Kräuter"] = {
1224877,
},
["Urtümliche Kräuter"] = {
1224878,
},
["Wildkräuter"] = {
1224879,
},
["Leerenkräuter"] = {
1224880,
},
["Lichtverschmolzenes Argentumblatt"] = {
1224882,
},
["Lichtverschmolzene Harmonieblume"] = {
1224883,
},
["Lichtverschmolzene Manalilie"] = {
1224884,
},
["Lichtverschmolzene Azerwurz"] = {
1224885,
},
["Lichtverschmolzener Rotdorn"] = {
1224886,
},
["Urtümliches Argentumblatt"] = {
1224887,
},
["Urtümliche Harmonieblume"] = {
1224888,
},
["Urtümliche Manalilie"] = {
1224889,
},
["Urtümliche Azerwurz"] = {
1224890,
},
["Urtümlicher Rotdorn"] = {
1224891,
},
["Wildes Argentumblatt"] = {
1224892,
},
["Wilde Harmonieblume"] = {
1224893,
},
["Wilde Manalilie"] = {
1224894,
},
["Wilde Azerwurz"] = {
1224895,
},
["Wilder Rotdorn"] = {
1224896,
},
["Leerengebundenes Argentumblatt"] = {
1224897,
},
["Leerengebundene Harmonieblume"] = {
1224898,
},
["Leerengebundene Manalilie"] = {
1224899,
},
["Leerengebundene Azerwurz"] = {
1224900,
},
["Leerengebundener Rotdorn"] = {
1224901,
},
["Behältnis des Ministers der Arathi"] = {
1224902,
},
["Unterdrückungsbereich"] = {
1224903,
1224992,
1225015,
1250098,
1250105,
},
["Den Eid beschwören"] = {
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
["Überspringendes Mana"] = {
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
["Kosmischer Flug"] = {
1224969,
1224971,
1224975,
},
["Feiner Kaffee"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Drachen befehligen"] = {
1225009,
},
["Befehl: Köpfen"] = {
1225010,
1234904,
},
["Ätherische Splitter"] = {
1225011,
1225028,
1225054,
1225078,
1225107,
1270352,
},
["Befehl: Belagern"] = {
1225016,
},
["Schwankende Heldentaten"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Läuternder Blitz"] = {
1225025,
},
["Tribut"] = {
1225027,
1225035,
1225036,
1225037,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["Geringe Rune der Zwielichtverwüstung"] = {
1225074,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["Portal zur Oase"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["Energetisierender Schock"] = {
1225113,
1225125,
},
["Stasismine"] = {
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
["Bösartiger Auszug"] = {
1225126,
1226727,
1226728,
1226729,
1227578,
1227584,
1227585,
},
["Lichtverschmolzenes Kraut überladen"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Urtümliches Kraut überladen"] = {
1225137,
},
["Heilender Hub"] = {
1225138,
},
["Leerengebundenes Kraut überladen"] = {
1225144,
},
["Wildkraut überladen"] = {
1225150,
},
["Phiole zertreten"] = {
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
["Zeremonieller Dolch"] = {
1225162,
1225174,
1225175,
1225179,
},
["Anomale Entladung"] = {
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
["Thalassischer Phönixschwanz"] = {
1225182,
},
["Fundament 6 wiederholbar abgeschlossen"] = {
1225188,
},
["Fundament 2 wiederholbar abgeschlossen"] = {
1225189,
},
["Fundament 3 wiederholbar abgeschlossen"] = {
1225190,
},
["Fundament 4 wiederholbar abgeschlossen"] = {
1225191,
},
["Fundament 1 wiederholbar abgeschlossen"] = {
1225192,
},
["Welle der Stille"] = {
1225193,
1225201,
1225205,
1244569,
1244570,
},
["Fundament 5 wiederholbar abgeschlossen"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Fundament 7 wiederholbar abgeschlossen"] = {
1225197,
},
["Ausgestoßene Seele"] = {
1225199,
1242304,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Manalüftung"] = {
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
["Schrecken des Unbekannten"] = {
1225218,
1225221,
1225226,
1225308,
1235815,
1239691,
},
["Manaausstoß"] = {
1225219,
},
["Phase 3 Tor"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Auszug zu dunklen Beschwörungen"] = {
1225232,
},
["Auszug zu Opferritualen"] = {
1225233,
1227565,
},
["Auszug zum prophezeiten Tode"] = {
1225234,
1227551,
},
["Kaltflammenschlachtrüstung"] = {
1225236,
},
["Smaragdgewand der Lavageborenen"] = {
1225238,
},
["Kampfplatte der Lavageborenen"] = {
1225239,
},
["Citringewand der Lavageborenen"] = {
1225242,
},
["Wyrmfisch"] = {
1225244,
},
["Sin'doreischwärmer"] = {
1225245,
1225259,
},
["Blutjäger"] = {
1225246,
1225274,
},
["Verdrehter Tetra"] = {
1225247,
1225280,
},
["Sonnenbrunnenfisch"] = {
1225248,
1225278,
},
["Glücklicher Loa"] = {
1225249,
1225284,
},
["Hohlbarsch"] = {
1225250,
1225267,
},
["Zarte Leuchtfinne"] = {
1225251,
1225281,
},
["Warpweiser"] = {
1225252,
1225279,
1235207,
1235208,
1235210,
},
["Pilzhecht"] = {
1225253,
1225276,
},
["Nullnichtigfisch"] = {
1225254,
1225268,
},
["Schimmernder Stachelfisch"] = {
1225255,
1225272,
},
["Wackelkugelfisch"] = {
1225256,
},
["Erneuerter Singfisch"] = {
1225257,
1225277,
},
["Ominöser Oktopus"] = {
1225258,
1225273,
},
["Blütenfinnenpfrille"] = {
1225260,
1225266,
},
["Schimmersirene"] = {
1225261,
1225271,
},
["Blutguppy"] = {
1225262,
1225275,
},
["Luchsfisch"] = {
1225263,
1225270,
},
["Immersangforelle"] = {
1225264,
1225283,
},
["Wurzelkrabbe"] = {
1225269,
1235172,
},
["Arkanwyrmfisch"] = {
1225282,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Stammkunde"] = {
1225298,
1225299,
1225300,
},
["Schnelles Essen"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Kosmischer Sprung"] = {
1225305,
},
["Leerenansturmrückstoß"] = {
1225307,
},
["Stabile Anomalie"] = {
1225309,
1225569,
},
["Entropic Consumption NOT USED"] = {
1225311,
},
["Leerengier ansammeln"] = {
1225312,
},
["Galaktisches Schmettern"] = {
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
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
1248128,
1248132,
1248210,
},
["Gestärkte Flüchtigkeit"] = {
1225318,
},
["[DNT] Webbed State"] = {
1225320,
},
["Immersangwald"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul'Aman"] = {
1225335,
},
["Harandar"] = {
1225337,
},
["Glänzendes Kupfer"] = {
1225343,
},
["Arators Schutz"] = {
1225346,
1225401,
1225403,
1225446,
1231211,
1238155,
1260770,
},
["Umbralzinn"] = {
1225347,
},
["Brillantes Silber"] = {
1225348,
},
["Reiches glänzendes Kupfer"] = {
1225349,
},
["Glänzendes Kupferflöz"] = {
1225350,
},
["Lichtverschmolzenes glänzendes Kupfer"] = {
1225351,
},
["Leerengebundenes glänzendes Kupfer"] = {
1225352,
},
["Wildes glänzendes Kupfer"] = {
1225353,
},
["Urtümliches glänzendes Kupfer"] = {
1225354,
},
["Reiches brillantes Silber"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Brillantes Silberflöz"] = {
1225357,
},
["Lichtverschmolzenes brillantes Silber"] = {
1225359,
},
["Urtümliches brillantes Silber"] = {
1225361,
},
["Leerengebundenes brillantes Silber"] = {
1225362,
},
["Wildes brillantes Silber"] = {
1225363,
},
["Reiches Umbralzinn"] = {
1225365,
},
["Umbralzinnflöz"] = {
1225366,
},
["Lichtverschmolzenes Umbralzinn"] = {
1225367,
},
["Wildes Umbralzinn"] = {
1225368,
},
["Urtümliches Umbralzinn"] = {
1225369,
},
["Leerengebundenes Umbralzinn"] = {
1225370,
},
["Greifnetz"] = {
1225375,
},
["Schattenwerferprojektion"] = {
1225380,
},
["Arators Wacht"] = {
1225383,
},
["Arator-Auslöseaura"] = {
1225384,
},
["In Reparatur"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Erfülltes Vorkommen überladen"] = {
1225392,
},
["Bereich auswählen"] = {
1225400,
},
["Schicksal zurückfordern"] = {
1225404,
1225440,
1225450,
1226848,
},
["Phasenkrümmung"] = {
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
["Schicksalsaegis"] = {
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
["Bossausweichrückstoß"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Brennendes heiliges Feuer"] = {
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
["Nachbarschaftssatzung veröffentlichen"] = {
1225512,
},
["Interagieren (reitfertigen Falkenschreiter beschwören)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Tollkühne Experimente"] = {
1225518,
},
["Schwarzblutlachen"] = {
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
["Die Barmherzigkeit des Lichts"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Nalorakks Totem aufzehren"] = {
1225541,
},
["Nalorakks Zorn"] = {
1225545,
1250567,
1258222,
1258223,
},
["Hilfe der Loa"] = {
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
["Auszahlung"] = {
1225559,
},
["Botaniker - Biene auf dem Kopf"] = {
1225564,
},
["Abgetrennte Leere"] = {
1225570,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Visionenwandeln"] = {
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
["Aln'haras Geschenk"] = {
1225578,
1225579,
1225580,
1225664,
1238438,
1238445,
},
["Seelenruf"] = {
1225582,
1235213,
},
["Körperbild"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Markierung Spalte A"] = {
1225594,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Abgrundfischen"] = {
1225598,
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Körper verschwinden lassen"] = {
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
["Atemanzeige – Passiver Rückgang"] = {
1225603,
},
["Lichtblütenverderbnis"] = {
1225605,
},
["Atemanzeige – 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Auslassstrahl"] = {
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
["Seelenfeuerkonvergenz"] = {
1225616,
1225623,
1225624,
1225626,
1225629,
1235120,
1249065,
1249068,
},
["Welt im Zwielicht"] = {
1225634,
1249203,
1249213,
1249216,
1249217,
1249234,
1249235,
},
["Scheiterhaufen, visuell"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Stattliches Dunkel"] = {
1225642,
},
["Zwielichtstacheln"] = {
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
["Standhafter Wächter"] = {
1225672,
},
["Wütendes Zerspringen"] = {
1225673,
},
["Prohibition"] = {
1225675,
},
["Rutaani"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Urtümliche Ranken"] = {
1225681,
},
["Markierung Spalte B"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Markierung Spalte C"] = {
1225686,
},
["Markierung Spalte D"] = {
1225687,
},
["Markierung Spalte E"] = {
1225688,
},
["Markierung Spalte F"] = {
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
["Kurz ratlos"] = {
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
["Tauchgang starten"] = {
1225742,
1225743,
1256208,
},
["Zurück zum Spielbereich teleportieren [Prototyp]"] = {
1225748,
},
["Auge von Sethraliss öffnen"] = {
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
["Motor: Gesteuerter Gondler"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Kürschnerei - Despawn Ping"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Chihuahua beschwören - Anzeige festlegen"] = {
1225768,
},
["Stätte des Schattens"] = {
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
["Rückzahlung"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Auge ermächtigen"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Urtümliches Vorkommen überladen"] = {
1225817,
},
["Lichtverschmolzene Vorkommen überladen"] = {
1225818,
},
["Wilde Vorkommen überladen"] = {
1225819,
},
["Leerengebundene Vorkommen überladen"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["Kosmetisch, visuell"] = {
1225828,
},
["Lichtblütenenergie"] = {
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
["Trank der Unverwundbarkeit"] = {
1225843,
1296728,
1331903,
},
["Zuggefühl"] = {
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
["Große Rune der widerhallenden Leere"] = {
1225873,
},
["Violette Murlocverkleidung"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Rote Fuchsverkleidung"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Blaue Haiverkleidung"] = {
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
["Die Schwachen ausradieren"] = {
1225895,
1277402,
},
["Leerengehärtete Schuppen"] = {
1225897,
},
["Leerengehärtetes Leder"] = {
1225901,
},
["Leerengehärteter Balg"] = {
1225902,
},
["Leerengehärtete Panzerung"] = {
1225903,
},
["Edler leerengehärteter Balg"] = {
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
["Arkane Technomantie"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Leere Batterie"] = {
1225937,
1225973,
},
["Lichtblütendiffusor"] = {
1225939,
},
["Urtümlicher Diffusor"] = {
1225940,
},
["Wilder Diffusor"] = {
1225941,
},
["Leerendiffusor"] = {
1225942,
},
["Majestätischer Immersangköder"] = {
1225943,
1226226,
},
["Majestätischer Zul'Amanköder"] = {
1225944,
1226227,
},
["Majestätischer Harandarköder"] = {
1225945,
1226228,
},
["Majestätischer Leerensturmköder"] = {
1225946,
1226229,
},
["Quest starten: Immersang"] = {
1225947,
},
["Großer Wildtierköder"] = {
1225948,
1226230,
},
["Transportbatterie"] = {
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
},
["Quest starten: Zul'Aman"] = {
1225957,
},
["Quest starten: Harandar"] = {
1225958,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Quest starten: Leerensturm"] = {
1225963,
},
["Quest starten: Arator"] = {
1225964,
},
["Überspringende Translokation"] = {
1225966,
},
["Verschlingender Schleim"] = {
1225974,
1252058,
1303526,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Schutz des Bronze"] = {
1225990,
},
["Nähen"] = {
1225992,
1232549,
},
["Halazzis Tarnung"] = {
1225999,
},
["Jan'alais Flamme"] = {
1226010,
1235180,
1235507,
},
["Sternentöterschwinger"] = {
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
["Sternentöternova"] = {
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
["Mit dem Lasso eingefangene Rochen verschwinden lassen"] = {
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
["Septarischer Knoten"] = {
1226062,
},
["Verformter Biss"] = {
1226064,
},
["Reiche Vorkommen"] = {
1226065,
},
["Flözvorkommen"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Lichtverschmolzene Vorkommen"] = {
1226068,
},
["Wilde Vorkommen"] = {
1226069,
},
["Urtümliche Vorkommen"] = {
1226070,
},
["Leerengebundene Vorkommen"] = {
1226072,
},
["<DNT> Gespräch abspielen"] = {
1226078,
},
["Arkane Taschenuhr"] = {
1226081,
},
["Unbeständiger Kristallnexus"] = {
1226088,
},
["Kristallnexus"] = {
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
["Pulverisierende Schockwelle"] = {
1226104,
},
["Gabe von Sethraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Chronokorsar"] = {
1226144,
},
["Sammler aktivieren"] = {
1226152,
1231570,
},
["Sammler und Manaschmiede zurücksetzen"] = {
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
["Köder für glückliche Loa"] = {
1226157,
1235312,
1237964,
},
["Zauberschutz des Amanianglers"] = {
1226159,
1237919,
1237920,
},
["Blutjägerköder"] = {
1226160,
1235486,
1237974,
},
["Köder für ominösen Oktopus"] = {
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
["Weltenwandererration"] = {
1226166,
},
["Potpourri der Quel'dorei"] = {
1226168,
1259657,
},
["Blühendes Festmahl"] = {
1226169,
1237104,
1259656,
},
["Bento des Champions"] = {
1226170,
},
["Königlicher Braten"] = {
1226171,
},
["Geschmorter Blutjäger"] = {
1226172,
},
["Purpurrote Calamares"] = {
1226173,
},
["Schmackhafter geräucherter Tetra"] = {
1226174,
},
["Harandarfeier"] = {
1226175,
1259658,
},
["Butterwurzelkrabbe"] = {
1226176,
},
["Glitzerspieße"] = {
1226177,
},
["Null-und-Nichtig Spezial"] = {
1226178,
},
["Sonnengebratene Leuchtfinne"] = {
1226179,
},
["Leerengeküsste Fischröllchen"] = {
1226180,
},
["Verdrehte Weisenflügel"] = {
1226181,
},
["Teufelsgeküsstes Filet"] = {
1226182,
},
["Arkanoschnitzel"] = {
1226183,
},
["Potpourri des Zwielichtanglers"] = {
1226184,
},
["Zauberfeuerfilet"] = {
1226185,
},
["Weisenfinne"] = {
1226186,
},
["Gebratene Blütenfinne"] = {
1226187,
},
["Immersangpudding"] = {
1226188,
},
["Sonnenbrunnen Supreme"] = {
1226189,
},
["Teufelsbeerenfeigen"] = {
1226190,
},
["Herdflammenschmaus"] = {
1226191,
},
["In Blutdisteln gewickelte Schnitzel"] = {
1226192,
},
["Manalilientee"] = {
1226193,
},
["Argentumblatttee"] = {
1226194,
},
["Rotdorntee"] = {
1226195,
},
["Harmonieblumentee"] = {
1226196,
},
["Azerwurztee"] = {
1226197,
},
["Blütenspieße"] = {
1226198,
},
["Manaerfüllter Eintopf"] = {
1226199,
},
["Gewürzkekse"] = {
1226200,
},
["Silbermondmahl"] = {
1226201,
},
["Sammlerpotpourri"] = {
1226202,
},
["Kleines Sandwich"] = {
1226203,
},
["Tragbarer Snack"] = {
1226204,
},
["Erwachende Runen"] = {
1226222,
1226231,
1226233,
1226245,
1226249,
1226252,
1227667,
1227750,
},
["Majestätisches Wildtier aus Immersang beschwören"] = {
1226234,
},
["Majestätisches Wildtier aus Zul'Aman beschwören"] = {
1226235,
},
["Majestätisches Wildtier aus Harandar beschwören"] = {
1226236,
},
["Majestätisches Wildtier des Leerensturms beschwören"] = {
1226237,
},
["Großes Wildtier beschwören"] = {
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
["Daneben!"] = {
1226243,
},
["Fanatismus des Lichts"] = {
1226256,
},
["Frisch eingewickelt"] = {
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
["Entropisches Heulen"] = {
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
["Grausames Kommando"] = {
1226285,
1226287,
},
["Portal betreten"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Beschwörendes Bellen"] = {
1226294,
1226295,
1226297,
1226301,
1226302,
1226307,
1226329,
},
["Verschlingender Wicht"] = {
1226298,
},
["Vertilger"] = {
1226299,
},
["Drrrdgl"] = {
1226305,
},
["Geist heraufbeschwören"] = {
1226308,
1248700,
},
["Infusionsleine"] = {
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
["Netherbespannter Langbogen"] = {
1226316,
1242279,
1242281,
1242285,
1258844,
},
["Lebende Seide"] = {
1226318,
1226322,
1226366,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Arkanes Sekret"] = {
1226321,
1235797,
1243771,
1245318,
},
["Titanische Vision"] = {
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
["Titanische Ausrichtung"] = {
1226333,
1226348,
},
["Kreisender Tod"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Stab der Auflösung"] = {
1226342,
1227632,
1227636,
1227638,
1258836,
},
["Warpschnitter"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Belobigung des Glutordens"] = {
1226352,
},
["Belobigung der Prachtmeeradmiralität"] = {
1226353,
},
["Belobigung der Sturmwacht"] = {
1226356,
},
["Belobigung der 7. Legion"] = {
1226361,
},
["Zwielichtnarbe"] = {
1226362,
1226363,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["Belobigung der Ankoaner der Meeresklinge"] = {
1226379,
},
["(DNT) Kill Credit"] = {
1226382,
},
["Dunkler Orbit"] = {
1226384,
},
["Sammler aktiviert"] = {
1226386,
},
["Irrender Schock"] = {
1226389,
1226398,
1237734,
1239139,
1244109,
},
["Belobigung von Talanjis Expedition"] = {
1226390,
},
["Belobigung der Voldunai"] = {
1226391,
},
["Belobigung der Eidgebundenen"] = {
1226392,
},
["Überinfusionssprengung"] = {
1226394,
1226395,
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["Belobigung des Zandalariimperiums"] = {
1226399,
},
["Belobigung der Entfesselten"] = {
1226400,
},
["Massenbindung"] = {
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
["Belobigung der Champions von Azeroth"] = {
1226403,
},
["Stattliches Bild"] = {
1226404,
},
["Belobigung der tortollanischen Sucher"] = {
1226405,
},
["Belobigung des Rostbolzenwiderstands"] = {
1226410,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Ada die Süßeste"] = {
1226412,
},
["Sternenzerschmettert"] = {
1226413,
1226417,
1226418,
1226420,
},
["Belobigung des Abkommens von Uldum"] = {
1226419,
},
["Strahlender Kaiserluchs"] = {
1226421,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["Nullriss"] = {
1226441,
1226443,
1227209,
},
["Verwundetes Schicksal"] = {
1226444,
},
["Hallende Aegis"] = {
1226445,
1226505,
},
["Aspekt der Schuppen"] = {
1226448,
},
["Aspekt der Fänge"] = {
1226450,
},
["Bösartige Ermächtigung"] = {
1226469,
1314345,
},
["Mondgesegnete Vorratstruhe sammeln"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Cenarische Sichtblende sammeln"] = {
1226472,
},
["Luxusbett aus Val'sharah sammeln"] = {
1226473,
},
["Rechteckigen cenarischen Teppich sammeln"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Schreibtisch der Kaldorei sammeln"] = {
1226476,
},
["Seelenvereinigung"] = {
1226478,
1235769,
1243479,
1245957,
},
["Pfad des vollen Hauses"] = {
1226482,
},
["Ritual unterbrochen"] = {
1226492,
},
["Splitter der Naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Frühlingsigel der Ernte"] = {
1226511,
},
["Heilig ermächtigte Zone"] = {
1226512,
},
["Erdwühlerminen"] = {
1226516,
1226573,
},
["Sphärensprung"] = {
1226525,
1226596,
1226598,
1236601,
},
["Verzauberter Waldlandwanderer"] = {
1226531,
},
["Winterigel der Ernte"] = {
1226532,
},
["Herbstigel der Ernte"] = {
1226533,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Versteckort"] = {
1226541,
},
["Terrorschacht"] = {
1226542,
1226579,
},
["Schwärmerbresche"] = {
1226543,
1226577,
},
["Spiralgewebe"] = {
1226544,
1226583,
},
["Tiefenfestung"] = {
1226545,
1226570,
},
["Fungusphantasterei"] = {
1226546,
1226571,
},
["Mykomantenhöhlen"] = {
1226547,
1226575,
},
["Kriegvals Kräftigung"] = {
1226548,
1226572,
},
["Die Wasserwerke"] = {
1226549,
1226578,
},
["Erdsturz"] = {
1226550,
1226576,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Nachtsturzsanktum"] = {
1226552,
1226568,
},
["Seitenstraßenschleuse"] = {
1226553,
1226588,
},
["Ausgrabungsstätte 9"] = {
1226555,
1226584,
},
["Im Gras verbergen"] = {
1226556,
},
["Archivangriff"] = {
1226558,
1226599,
},
["Astraler Bildmodus"] = {
1226559,
},
["Astrales S.E.L.F.I.E"] = {
1226561,
},
["Im Gras verborgen"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["Rauchwolke der Shul'ka"] = {
1226604,
},
["Detektorreaktion"] = {
1226622,
},
["Kosmisches Fragment"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Scharfe Sauce des Hotels Inkontinental"] = {
1226665,
1226666,
1226667,
1226668,
},
["Kartellüberbrückungskabel"] = {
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
["In den Flammen"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Den Sonnenbrunnen erhalten"] = {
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
["Leuchtstiel beschwören"] = {
1226714,
},
["Regelmäßiges Schattengeschoss"] = {
1226717,
},
["Seidenfessel"] = {
1226721,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Arkanes Überschreiben"] = {
1226724,
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Portalwächter"] = {
1226733,
},
["Seelenschreiberin - Tot"] = {
1226736,
},
["Kaltflammenkernmäre"] = {
1226740,
},
["Wietschi"] = {
1226743,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Geheiligter Foliant"] = {
1226749,
1226754,
1226755,
1226756,
1226757,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Belohnungstruhe - bereits geöffnet"] = {
1226759,
},
["Großer Rabe des Propheten"] = {
1226760,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Zum Lager teleportieren - aus Kuppel (Befehl)"] = {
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
["[DNT] Pet Detection"] = {
1226784,
},
["Beschwörer zwingen, Transportmittel zu benutzen"] = {
1226787,
},
["Entropischer Terror"] = {
1226788,
},
["Vom Riss berührt"] = {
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
["Wey'nans Zauberschutz"] = {
1226822,
1226835,
1226987,
1228028,
},
["Lichtholzsplitter zerbrechen"] = {
1226825,
},
["Seelenfetzerkugel"] = {
1226827,
1241090,
},
["[DNT] End Q02a"] = {
1226828,
},
["Edelsteinsplitter"] = {
1226831,
},
["Trauermelodie"] = {
1226839,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Kernmäre der Teufelsgeborenen"] = {
1226851,
},
["Geschmolzene Kernmäre"] = {
1226855,
},
["Kernmäre der Lavageborenen"] = {
1226856,
},
["Nexusrückschlag"] = {
1226859,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Nutzbares Transportmittel - Fahren (Hauptschlüssel)"] = {
1226860,
},
["Urzeitlicher Zaubersturm"] = {
1226862,
1226867,
1226875,
1226876,
1226877,
1226908,
1230115,
},
["Für das hoffnungsvolle Licht"] = {
1226872,
1226873,
},
["Sternenkollision"] = {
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
["Schwindende Magie"] = {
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
["Teleskop der Archäologischen Akademie sammeln"] = {
1226898,
},
["Seidenwürfel"] = {
1226900,
},
["Ernteschnitt"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Ungebundener Raum"] = {
1226906,
},
["Dimensionsschreddern"] = {
1226909,
1227005,
1227020,
},
["Krabblerins Sicherheitskerze"] = {
1226910,
1226914,
},
["Mit Seide gefüllter Behälter"] = {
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
["Stufe 1 + Transfer"] = {
1226925,
},
["Stufe 2 + Transfer"] = {
1226926,
},
["Stufe 3 + Transfer"] = {
1226927,
},
["Stufe 4 + Transfer"] = {
1226928,
},
["Stufe 5 + Transfer"] = {
1226929,
},
["Stufe 6 + Transfer"] = {
1226930,
},
["Stufe 7 + Transfer"] = {
1226932,
},
["Stufe 8 + Transfer"] = {
1226933,
},
["Stufe 9 + Transfer"] = {
1226934,
},
["Stufe 10 + Transfer"] = {
1226935,
},
["Stufe 11 + Transfer"] = {
1226936,
},
["Alnstaubreaktionen"] = {
1226939,
},
["Verlorene Legenden – Erneut akzeptieren"] = {
1226940,
},
["Fürchtet die Dunkelheit"] = {
1226941,
1315479,
1315587,
},
["Mister Mans"] = {
1226942,
},
["Bittere Dunkelheit"] = {
1226943,
},
["<Zum Kampf phasenverschoben>"] = {
1226944,
},
["Blinder Wahnsinn"] = {
1226946,
},
["Drückende Dunkelheit"] = {
1226947,
},
["Düsternisschild"] = {
1226948,
},
["<DNT> Channel Beam"] = {
1226953,
},
["Arkane Bisse"] = {
1226954,
1226955,
},
["Abyssisches Auflodern"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Zorn der Leere"] = {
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
["Großer Rabe des Erzmagiers"] = {
1226983,
},
["Synchronisierung"] = {
1226993,
1226996,
1227037,
},
["Im Schutz der Dunkelheit"] = {
1226995,
},
["Kreuzzug aufhalten"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Liadrins Licht"] = {
1227007,
1227009,
},
["Sande von K'aresh"] = {
1227013,
1227014,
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
["Leerenfessel"] = {
1227026,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Fessel beschwören"] = {
1227028,
},
["Durchtriebenes Banner"] = {
1227030,
},
["Arkane Kultivierung"] = {
1227031,
1231542,
1231699,
1231702,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Grüngeflechtkanalisierung"] = {
1227041,
},
["Leerenklingenhinterhalt"] = {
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
["Knuspern"] = {
1227061,
},
["Siegerpodest"] = {
1227063,
},
["Leerenbedeckt"] = {
1227065,
1232179,
},
["Scharfes Dreistbällchen"] = {
1227066,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["AuwEI"] = {
1227069,
1271972,
},
["Von Zul'jarra begleitet"] = {
1227071,
},
["Siegerpodest, Höchstpunktzahl"] = {
1227073,
},
["Maß nehmen: Durchschnittliche Gegenstandsstufe"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Terrorschildkröte"] = {
1227076,
},
["Leerengeboren"] = {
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
["Zauber aus dem entweihten Notizbuch wirken"] = {
1227100,
},
["Essenz verderben"] = {
1227102,
1255438,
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
["Angepingter Erweiterungschip"] = {
1227114,
},
["Halazzis Segen"] = {
1227122,
1235249,
1235499,
1250998,
},
["Schutz der Heiligen Flamme"] = {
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
["Windende Welle"] = {
1227140,
1227163,
1227226,
1227227,
},
["Runensteinereignisinkrement"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["In Eurer Nachbarschaft"] = {
1227147,
},
["Aura des Schmerzes"] = {
1227151,
1227154,
},
["Leerenköder"] = {
1227158,
1227174,
1235967,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["Schmiedeeisernen Kronleuchter sammeln"] = {
1227187,
},
["Herold von Sa'bak"] = {
1227192,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Kosmischer Einschlag"] = {
1227197,
1227264,
1300372,
},
["Große Rune der unendlichen Sterne"] = {
1227206,
},
["Senns Schild"] = {
1227208,
1232974,
},
["Portal zum Knotenpunkt der Amani"] = {
1227213,
},
["Unersättliches Emporstoßen"] = {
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
["Bellamys Schild"] = {
1227243,
},
["Anführer"] = {
1227246,
},
["Phasenschritt"] = {
1227250,
},
["Sa'baks Gesegneter"] = {
1227251,
},
["Magische Projektion"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Instabiler Speichel"] = {
1227259,
},
["Durchbohrender Draht"] = {
1227261,
1227263,
1227265,
1227742,
1237212,
1237907,
1245602,
1250388,
},
["Vernichtender Seelenkampf"] = {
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
["Arkanruneninfusion"] = {
1227284,
1227285,
1227329,
1237103,
},
["Faols Schild"] = {
1227287,
1232975,
},
["Große Rune der klaffenden Wunde"] = {
1227288,
},
["Große Rune der entstellten Gliedmaße"] = {
1227294,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Scheinwerfer, angewinkelt"] = {
1227307,
},
["Große Rune des Leerenrituals"] = {
1227311,
},
["Phase 4"] = {
1227318,
1239420,
},
["Genährt"] = {
1227319,
1227566,
},
["Phase 4 Verheerte Sonne"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Arkanprojektor"] = {
1227322,
1227324,
},
["Sammler deaktiviert"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Hegen"] = {
1227327,
1258161,
1258323,
},
["Sammler aufgeladen"] = {
1227332,
},
["Bevorstehende Apokalypse"] = {
1227338,
1227707,
},
["Dreck aufwühlen"] = {
1227341,
1227342,
},
["Rasereistrahl"] = {
1227344,
},
["Astraler Kataklysmus"] = {
1227347,
1227348,
1237131,
1237134,
},
["Leona Dunkelstreifer beschwören"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Schmetterpanzer"] = {
1227367,
1227373,
},
["Kristalleinhüllung"] = {
1227378,
},
["Leerenbrut"] = {
1227381,
1250138,
},
["Banner der Strahlen der Flamme"] = {
1227383,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Teleport Phase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Spott zurücksetzen"] = {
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
["Flüchtige Ermächtigung"] = {
1227413,
1235627,
1235629,
},
["Arkaner Disruptor"] = {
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
["Hungernde Präsenz"] = {
1227420,
1251978,
},
["Starren von oben"] = {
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
["Erwachender Runenspurenleser"] = {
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
["Gebrochener Runenspender"] = {
1227451,
},
["Gewinn!"] = {
1227452,
},
["Großer Gewinn!"] = {
1227453,
},
["Größerer Gewinn!"] = {
1227454,
},
["Verliert!"] = {
1227455,
},
["Große Niete!"] = {
1227456,
},
["Plagerverwandlung"] = {
1227461,
},
["Plagersprung"] = {
1227465,
1227467,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Feuerwerkspanzer verlassen"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Erweckungsritual"] = {
1227477,
1227479,
1227668,
},
["Leerentornado"] = {
1227482,
},
["Elixier brauen"] = {
1227497,
1232845,
1304120,
},
["Waisenkind aus Khaz Algar rufen"] = {
1227498,
},
["Plagerkreischen"] = {
1227500,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Ermächtigende Pheromone"] = {
1227511,
},
["Lichtholz tragen"] = {
1227519,
},
["Shul'kas Stacheln"] = {
1227521,
},
["Amarakks Intervention"] = {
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
["Fliegender Tod"] = {
1227533,
1275631,
},
["Kampfringangreifer-Beschwörung"] = {
1227536,
},
["Lichtholzwurfspeer"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Verschlingender Kosmos"] = {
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
["Dunkler Rausch"] = {
1227558,
1238708,
1238709,
1255625,
1255626,
},
["Siechender Frost"] = {
1227560,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Spielzeug - Banner - In Kuppel - Bedrohung"] = {
1227561,
},
["Unerbittlicher Zorn"] = {
1227563,
},
["Kiste tragender Naga (Schwimmen)"] = {
1227569,
},
["Wache halten"] = {
1227570,
1227625,
},
["Leona anpingen - Roman'ta besiegt"] = {
1227575,
},
["Pflanzenstampfer"] = {
1227577,
},
["Juwelenstöße"] = {
1227582,
},
["Juwelenstoß"] = {
1227586,
},
["Winterheulen"] = {
1227587,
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
["Spaßverteiler der entropischen Konjunktion"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Netherhärtender Spaßverteiler"] = {
1227607,
},
["Fragwürdiger Tentakel"] = {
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
["Mod Scale 200-300%"] = {
1227630,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Falkenschreiter verscheuchen"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["combat target: Rutaani (DNT)"] = {
1227645,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["Ritualphase beginnen"] = {
1227649,
1227969,
},
["Schattenvertreiber"] = {
1227652,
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
["Fäuste des Leerenfürsten"] = {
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
["Splitterschlag"] = {
1227676,
},
["Kiste tragender Naga (Stehen)"] = {
1227678,
},
["Carl keulen"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Hungernder Hieb"] = {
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
["Splitterschlag-Blocker"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Instabile Auslöschung"] = {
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
["Seidenansturm"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["Rückhandziel-Pirscher"] = {
1227698,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Öl aus Drachenfalkenasche auftragen"] = {
1227708,
1227709,
1227711,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Verdichtete Leerenschwinge"] = {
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
["Spektralgestalt"] = {
1227721,
1229378,
},
["Alnstaub anwenden"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["Die Flamme ruft"] = {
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
["Maske der Nemesis neu schmieden"] = {
1227781,
},
["Arkane Empörung"] = {
1227782,
1227784,
1233978,
1243908,
},
["Invasionen aus dem Jenseits"] = {
1227786,
},
["Keine Herausforderung"] = {
1227787,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Lichtholzermächtigt"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Schattenkiefer"] = {
1227814,
},
["Rachsüchtig"] = {
1227821,
},
["Innehalten und bewerten"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["Holzkrug sammeln"] = {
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
["Dornische Stein- und Käseplatte sammeln"] = {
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
["Offenen Folianten des Zwielichtnihilismus sammeln"] = {
1227842,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["Folianten des Zwielichtnihilismus sammeln"] = {
1227844,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["Essenzimplosion"] = {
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
["Überschüssige Masse"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Sprecht mit Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Entropische Schockwelle"] = {
1227881,
},
["Reliktstrahl"] = {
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
["Einfaches Himmelsreiten"] = {
1227912,
},
["Leerentod"] = {
1227913,
},
["Häppchenhäcksler 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Arkanostoffballen"] = {
1227926,
},
["Überlebendes Besatzungsmitglied"] = {
1227929,
},
["Wurzelwandeln"] = {
1227930,
1227931,
1228145,
1238686,
1260226,
1260227,
1266797,
1307042,
1307043,
},
["Arkanoweberei"] = {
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
["Hinterhalt: Fischiges Schmettern"] = {
1227945,
},
["Ritualauswirkungen"] = {
1227946,
1227951,
1227952,
1227953,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Reittier der Haranir beschwören"] = {
1227957,
1227960,
},
["Maskenform"] = {
1227959,
},
["Alnstaubwurf"] = {
1227965,
},
["Bomberangriffbenutzeroberfläche"] = {
1227966,
},
["Reittier der Haranir"] = {
1227968,
},
["Leerensplitter tragen"] = {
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
["Sieht gut aus!"] = {
1227993,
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
["Gut beleuchtetes Sofa des Inkontinental sammeln"] = {
1227997,
},
["Gut beleuchtete Couch des Inkontinental sammeln"] = {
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
["Staub hinzufügen – Links"] = {
1228013,
},
["Links Staub hinzufügen"] = {
1228014,
},
["Mehr hinzufügen"] = {
1228015,
1228018,
1228022,
},
["Viel hinzufügen"] = {
1228016,
1228019,
1228023,
},
["In der Mitte Staub hinzufügen"] = {
1228017,
},
["Staub hinzufügen – Mitte"] = {
1228020,
},
["Rechts Staub hinzufügen"] = {
1228021,
},
["Staub hinzufügen – Rechts"] = {
1228024,
},
["Sammelt aufladen"] = {
1228027,
},
["Auf Rune stehen"] = {
1228029,
},
["Peinigender Griff"] = {
1228030,
1228031,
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
["Fahren"] = {
1228045,
1228098,
1228111,
1234720,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["Sonnenfeuerseidenballen"] = {
1228060,
},
["Sonnenfeuerseidenweberei"] = {
1228062,
1228064,
},
["Ruft die Schattenwache zusammen"] = {
1228065,
1230568,
},
["Nexusprinz"] = {
1228067,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Nexusstrahlen"] = {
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
["Letztes Ritual"] = {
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
["Wächter anpingen"] = {
1228106,
1248598,
1249172,
1258567,
1265597,
},
["Beeinflussen"] = {
1228107,
},
["Netherbrecher"] = {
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
["Meisterschaft des Leerenbinders"] = {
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
["Knüppelsturm"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Runenkriegshorn"] = {
1228128,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Podium - Messwert wählen - Punkterekord"] = {
1228137,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Podium - Messwert wählen - Letzte Punktzahl"] = {
1228138,
},
["Krokilisk wiedereinführen"] = {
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
["Gast möchte etwas trinken"] = {
1228159,
1240302,
},
["Verstummender Sturm"] = {
1228161,
1228166,
1228168,
1228188,
},
["Dimensionsatem"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1236874,
1237068,
},
["Schwärmendes Ungeziefer"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Uralte Glocke des unablässigen Geläuts"] = {
1228177,
1228183,
},
["Getränk servieren"] = {
1228185,
1240300,
},
["Verfluchte Glocke des unablässigen Geläuts"] = {
1228199,
1228200,
},
["Lila Torf"] = {
1228204,
},
["Giftige Injektion"] = {
1228205,
},
["Gemeinsame Schwerkraft"] = {
1228207,
1247217,
1247218,
},
["Astralernte"] = {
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
["Arkane Manifestation"] = {
1228211,
1229160,
},
["Astrales Zeichen"] = {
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
["Astrale Truhe öffnen"] = {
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
["Hunger des Königs"] = {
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
["Königliche Wache"] = {
1228284,
},
["Portalstein"] = {
1228297,
},
["Ensemble: Gewand des Geistbringers"] = {
1228299,
},
["Fischplosion"] = {
1228301,
},
["Sichtlich verborgen"] = {
1228305,
},
["Wiedereinstimmung"] = {
1228306,
},
["Riesenadler rufen"] = {
1228313,
},
["Tektonische Verwerfung"] = {
1228314,
1228316,
1228318,
1228319,
},
["Ensemble: Gewand des Seelenbringers"] = {
1228320,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Ensemble: Gewand der Geistrune"] = {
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
["Ensemble: Gewand der Seelenrune"] = {
1228326,
},
["Szenario: Nachtsturz"] = {
1228329,
},
["Arsenal: Geistberührte Sammlung"] = {
1228332,
},
["Flüssige Wahrsagung"] = {
1228333,
1229230,
},
["Arsenal: Seelenberührte Sammlung"] = {
1228334,
},
["Reine Energiefaser"] = {
1228338,
},
["Reine Präzisionsfaser"] = {
1228342,
},
["Reine Geschicklichkeitsfaser"] = {
1228343,
},
["Reine chronomantische Faser"] = {
1228344,
},
["Wahnsinn der Leere"] = {
1228345,
},
["Unfassbarer Schlag"] = {
1228347,
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Unfassbare Schläge"] = {
1228351,
},
["Beutejagdanzeige"] = {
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
["Elementiumfaust"] = {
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
["Om’Stos Bündel"] = {
1228383,
},
["Om'stos Bündel"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Mal der Macht"] = {
1228450,
1228454,
},
["Resonanzanfälligkeit"] = {
1228458,
},
["Beuteanzeige"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Resonierende Detonation"] = {
1228465,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Gleve anlegen"] = {
1228474,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["Leerenportal öffnen"] = {
1228477,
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
["Westlicher Teleporter"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Skibbles rufen"] = {
1228496,
},
["Beute aufspüren"] = {
1228498,
1228499,
1289356,
},
["Titanischer Sturmschuss"] = {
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
["Unterwürfige Schatten"] = {
1228516,
},
["Beschützer des Risses"] = {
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
["Östlicher Teleporter"] = {
1228530,
},
["Adarus anpingen - Rausgeworfen!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Leerenvernarbter Luchs"] = {
1228865,
},
["Ballen aus hellem Leinen"] = {
1228939,
},
["Machtgetränkter Ballen aus hellem Leinen"] = {
1228940,
},
["Verband aus hellem Leinen"] = {
1228941,
},
["Krone des Märtyrers"] = {
1228942,
},
["Handschuhe des Märtyrers"] = {
1228943,
},
["Hüfttuch des Märtyrers"] = {
1228944,
},
["Bindungen des Märtyrers"] = {
1228945,
},
["Gewänder des Märtyrers"] = {
1228946,
},
["Gamaschen des Märtyrers"] = {
1228947,
},
["Pantoffeln des Märtyrers"] = {
1228948,
},
["Mantel des Märtyrers"] = {
1228949,
},
["Seidenschleier des Anhängers"] = {
1228950,
},
["Höfischer Helm"] = {
1228951,
},
["Höfische Handschuhe"] = {
1228952,
},
["Höfischer Gürtel"] = {
1228953,
},
["Höfische Handgelenke"] = {
1228954,
},
["Höfische Robe"] = {
1228955,
},
["Höfische Hose"] = {
1228956,
},
["Höfische Pantoffeln"] = {
1228957,
},
["Höfischer Umhang"] = {
1228958,
},
["Höfische Schultern"] = {
1228959,
},
["Sonnenfeuerseidenfutter"] = {
1228960,
1230364,
1241711,
1286623,
},
["Arkanostofffutter"] = {
1228961,
1229511,
1230205,
1283697,
},
["Alchemieschutzanzug des eleganten Handwerkers"] = {
1228962,
},
["Kochhut des eleganten Handwerkers"] = {
1228963,
},
["Verzaubererhut des eleganten Handwerkers"] = {
1228964,
},
["Fischerhut des eleganten Handwerkers"] = {
1228965,
},
["Kräuterkundehut des eleganten Handwerkers"] = {
1228966,
},
["Schneiderrobe des eleganten Handwerkers"] = {
1228967,
},
["Alchemieschürze aus hellem Leinen"] = {
1228968,
},
["Chefkochmütze aus hellem Leinen"] = {
1228969,
},
["Verzaubererhut aus hellem Leinen"] = {
1228970,
},
["Fischerhut aus hellem Leinen"] = {
1228971,
},
["Kräuterkundehut aus hellem Leinen"] = {
1228972,
},
["Schneiderrobe aus hellem Leinen"] = {
1228973,
},
["Zauberfaden aus Sonnenfeuerseide"] = {
1228974,
1229437,
1229442,
},
["Zauberfaden aus Arkanostoff"] = {
1228975,
1229450,
1229452,
1229453,
1229454,
},
["Zauberfaden aus hellem Leinen"] = {
1228976,
1229456,
1229457,
},
["Rucksack aus machtgetränktem hellem Leinen"] = {
1228977,
},
["Reagenziensäckchen aus hellem Leinen"] = {
1228978,
},
["Reagenzienrucksack aus Arkanostoff"] = {
1228979,
},
["Rucksack aus Sonnenfeuerseide"] = {
1228980,
},
["Sonnenfeuerarmschienen"] = {
1228981,
},
["Sonnenfeuerumhang"] = {
1228982,
},
["Sonnenfeuertreter"] = {
1228983,
},
["Arkanostoffumhang"] = {
1228985,
},
["Arkanostofftreter"] = {
1228986,
},
["Sonnenfeuerschärpe"] = {
1228987,
1241503,
1241522,
},
["Arkanostoffkordel"] = {
1228988,
1241529,
},
["Stoffbänder des thalassischen Wettkämpfers"] = {
1228989,
},
["Stoffumhang des thalassischen Wettkämpfers"] = {
1228990,
},
["Stoffhandschuhe des thalassischen Wettkämpfers"] = {
1228991,
},
["Stoffkapuze des thalassischen Wettkämpfers"] = {
1228992,
},
["Stoffgamaschen des thalassischen Wettkämpfers"] = {
1228993,
},
["Stoffschärpe des thalassischen Wettkämpfers"] = {
1228994,
},
["Stoffschulterpolster des thalassischen Wettkämpfers"] = {
1228995,
},
["Stofftreter des thalassischen Wettkämpfers"] = {
1228996,
},
["Stofftunika des thalassischen Wettkämpfers"] = {
1228997,
},
["Gardinen aus Silbermond"] = {
1229000,
},
["Üppiger Telogrusteppich"] = {
1229001,
},
["Luxuriöses Silbermondsitzpolster"] = {
1229002,
},
["Vornehmes Bett aus Silbermond"] = {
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
["Schutzbrechen"] = {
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
["Matsch!"] = {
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
["Ausgelöster Schutz"] = {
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
["Runden Teppich der Verlassenen sammeln"] = {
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
["Ritualdolch anbieten"] = {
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
["Teleporter fertiggestellt"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Teleporterverwandlung"] = {
1229183,
},
["Astraler Energieumwandler"] = {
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
["Managetönte Brille"] = {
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
["Sonderbares Gerät"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Hatarang"] = {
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
["Nether-Overlay-Matrix"] = {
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
["Temporalentschleunigungskristall"] = {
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
["Ramponierte Aegis"] = {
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
["Audioverstärkungskristall"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Rückenwindleiter"] = {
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
["Tintenwolke"] = {
1229229,
},
["Leona anpingen - Q02 - Quest-Annahmegespräch 2. Ping"] = {
1229231,
},
["Leona anpingen - Q02 - Quest-Annahmegespräch 1. Deckung verzögern"] = {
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
["Schutzbrecher erschöpfen"] = {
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
["Vorgenährt"] = {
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
["Ätherische Böe"] = {
1229262,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Blutwachenteufelsfledermaus"] = {
1229264,
},
["Segen des Überflusses"] = {
1229266,
1229501,
1229681,
1276576,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Ätherischer Zephyr"] = {
1229270,
},
["Blutjägerteufelsfledermaus"] = {
1229276,
},
["Auferstandene Teufelsfledermaus"] = {
1229278,
},
["Aschenpestteufelsfledermaus"] = {
1229283,
},
["[DNT] Arathi Armor"] = {
1229285,
},
["Vergessene Teufelsfledermaus"] = {
1229286,
},
["Thief Appears [DNT]"] = {
1229287,
},
["Elende Teufelsfledermaus"] = {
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
["Botenluchs"] = {
1229295,
},
["Belohnung der Strahlen der Flamme"] = {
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
["Jagd nach Beute"] = {
1229363,
},
["Geruch der Beute"] = {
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
["Einzeltasten-Assistent"] = {
1229376,
},
["Schmankerl"] = {
1229381,
},
["Häppchen"] = {
1229382,
},
["Kanalisiert: Betäuben-Essen"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["Aufnahmestabilisierung"] = {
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
["Mittelpunkt der Aufmerksamkeit"] = {
1229421,
},
["Mittelpunkt der Aufmerksamkeit (Stufe 2)"] = {
1229422,
},
["Mittelpunkt der Aufmerksamkeit (Stufe 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Schrittzähler"] = {
1229445,
},
["Schrittzähler (Stufe 2)"] = {
1229447,
},
["Schrittzähler (Stufe 3)"] = {
1229448,
},
["Schrittzähler (Stufe 4)"] = {
1229449,
},
["Unbesiegbar (2-mal)"] = {
1229458,
},
["Unbesiegbar (3-mal)"] = {
1229459,
},
["Höhlensplitterstrahl"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["Mehr anstrengen!"] = {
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
["Wiederholbares Ereignis - Durchtriebene Duos - Podium - Messwert wählen - Längste Überlebensdauer"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Podium - Messwert wählen - Höchster Meterwert"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Podium - Messwert wählen - Neuste Meter"] = {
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
["Beschleunigtes Erschaffen"] = {
1229502,
1230088,
1230094,
},
["Berstendes Spinnenei"] = {
1229507,
},
["Überflussstärkungseffekt - Controller"] = {
1229514,
},
["Sonnengesegneter Schmiedehammer"] = {
1229598,
},
["Sonnengesegnetes Ledermesser"] = {
1229599,
},
["Sonnengesegnetes Kürschnermesser"] = {
1229600,
},
["Sonnengesegnete Spitzhacke"] = {
1229601,
},
["Sonnengesegnete Sichel"] = {
1229602,
},
["Sonnengesegneter Schmiedewerkzeugkasten"] = {
1229603,
},
["Sonnengesegnete Lederwerkzeuge"] = {
1229604,
},
["Sonnengesegneter Nadelsatz"] = {
1229605,
},
["Thalassischer Schmiedehammer"] = {
1229606,
},
["Thalassisches Ledermesser"] = {
1229607,
},
["Thalassisches Kürschnermesser"] = {
1229608,
},
["Thalassische Spitzhacke"] = {
1229609,
},
["Thalassische Sichel"] = {
1229610,
},
["Thalassischer Schmiedewerkzeugkasten"] = {
1229611,
},
["Thalassische Lederwerkzeuge"] = {
1229612,
},
["Thalassischer Nadelsatz"] = {
1229613,
},
["Urgeschmiedete Großaxt"] = {
1229614,
},
["Dämmerungsgeschmiedeter Spalter"] = {
1229615,
},
["Dämmerungsgeschmiedeter Kriegsstreitkolben"] = {
1229616,
},
["Urgeschmiedeter Schlagring"] = {
1229617,
},
["Dämmerungsgeschmiedete Klinge"] = {
1229618,
},
["Dämmerungsgeschmiedete Schneide"] = {
1229619,
},
["Dämmerungsgeschmiedetes Ritualmesser"] = {
1229620,
},
["Blutgehärtete Stulpen"] = {
1229621,
},
["Blutgehärtete Schulterstücke"] = {
1229622,
},
["Blutgehärtete Armschienen"] = {
1229623,
},
["Blutgehärtete Gamaschen"] = {
1229624,
},
["Blutgehärtete Kesselhaube"] = {
1229625,
},
["Blutgehärtetes Bollwerk"] = {
1229626,
},
["Blutgehärteter Großgürtel"] = {
1229627,
},
["Blutgehärtete Brustplatte"] = {
1229628,
},
["Blutgehärtete Beinschützer"] = {
1229629,
},
["Schwert des thalassischen Wettkämpfers"] = {
1229630,
},
["Großschwert des thalassischen Wettkämpfers"] = {
1229631,
},
["Spieß des thalassischen Wettkämpfers"] = {
1229632,
},
["Spalter des thalassischen Wettkämpfers"] = {
1229633,
},
["Bollwerk des thalassischen Wettkämpfers"] = {
1229634,
},
["Maxime des thalassischen Wettkämpfers"] = {
1229635,
},
["Messer des thalassischen Wettkämpfers"] = {
1229636,
},
["Spitzhacke des thalassischen Wettkämpfers"] = {
1229637,
},
["Plattenarmschützer des thalassischen Wettkämpfers"] = {
1229638,
},
["Plattentaillenschutz des thalassischen Wettkämpfers"] = {
1229639,
},
["Plattenschulterstücke des thalassischen Wettkämpfers"] = {
1229640,
},
["Plattenhelm des thalassischen Wettkämpfers"] = {
1229641,
},
["Plattenstulpen des thalassischen Wettkämpfers"] = {
1229642,
},
["Plattensabatons des thalassischen Wettkämpfers"] = {
1229643,
},
["Plattenschienbeinschützer des thalassischen Wettkämpfers"] = {
1229644,
},
["Plattenbrustpanzer des thalassischen Wettkämpfers"] = {
1229645,
},
["Zerhacker des Weltenwanderers"] = {
1229646,
},
["Abschied des Magisters"] = {
1229647,
},
["Blutritterkriegsklinge"] = {
1229648,
},
["Blütengeschmiedete Klaue"] = {
1229649,
},
["Ritualmesser des Magisters"] = {
1229650,
},
["Manaschwert des Magisters"] = {
1229651,
},
["Blutrittergnade"] = {
1229652,
},
["Blutritterantrieb"] = {
1229653,
},
["Spaltbeil des Magisters"] = {
1229654,
},
["Blütengeschmiedete Großaxt"] = {
1229655,
},
["Ultimatum des Zauberbrechers"] = {
1229656,
},
["Kriegsgleve des Zauberbrechers"] = {
1229657,
},
["Klinge des Zauberbrechers"] = {
1229658,
},
["Gnade des Weltenwanderers"] = {
1229659,
},
["Entschlossenheit des Zauberbrechers"] = {
1229660,
},
["Mantel des Zauberbrechers"] = {
1229661,
},
["Armschienen des Zauberbrechers"] = {
1229662,
},
["Beinschützer des Zauberbrechers"] = {
1229663,
},
["Bedeckung des Zauberbrechers"] = {
1229664,
},
["Zurechtweisung des Zauberbrechers"] = {
1229665,
},
["Gurt des Zauberbrechers"] = {
1229666,
},
["Obdach des Zauberbrechers"] = {
1229667,
},
["Marsch des Zauberbrechers"] = {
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
["Leerenflammenrad"] = {
1229679,
},
["Todesradsitz aus Eberhaut"] = {
1229680,
},
["Schädelsensenlenker"] = {
1229682,
},
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["Pulsierender Leerenkristall"] = {
1229690,
},
["Leerengeschmiedeter Reihenvierzylindermotor"] = {
1229691,
},
["Todesradauspuffsystem"] = {
1229702,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Podium - Messwert wählen - Neuste - Gegenstandsstufe"] = {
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
["Lichtblütenbefall"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Einsicht des Arkanostoffs"] = {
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
["Pünktliche Portalwartung"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Singfeder"] = {
1229755,
},
["Seelenspross"] = {
1229853,
},
["Lumiflux"] = {
1229855,
},
["Perfektioniertes Zahnrad"] = {
1229856,
},
["Geschmiertes Zahnrad"] = {
1229857,
},
["Einheitliches Zahnrad"] = {
1229858,
},
["Fluxuszahnrad"] = {
1229859,
},
["Ewigkeitskernflitzschleier"] = {
1229862,
},
["Ewigkeitskernschutzbrille"] = {
1229863,
},
["Ewigkeitskernspäherbrille"] = {
1229864,
},
["Ewigkeitskernsichtschutz"] = {
1229865,
},
["Ewigkeitskernarmriegel"] = {
1229866,
},
["Ewigkeitskernbindung"] = {
1229867,
},
["Ewigkeitskernkettenreife"] = {
1229868,
},
["Ewigkeitskernradbänder"] = {
1229869,
},
["Ätherlichtaugenbinde"] = {
1229870,
},
["Ätherlichtoptik"] = {
1229871,
},
["Ätherlichtvisionsschleier"] = {
1229872,
},
["Ätherlichtsonnenschutz"] = {
1229873,
},
["Ätherlichtseidenmanschetten"] = {
1229874,
},
["Ätherlichtbänder"] = {
1229875,
},
["Ätherlichtarmreife"] = {
1229876,
},
["Ätherlichtarmschutz"] = {
1229877,
},
["Ätherlichtsanftstepper"] = {
1229878,
},
["Ätherlichtlaufstiefel"] = {
1229879,
},
["Ätherlichtklapperer"] = {
1229880,
},
["Ätherlichtstampfer"] = {
1229881,
},
["Stoffbrille der Quel'dorei"] = {
1229882,
},
["Lederoptik der Quel'dorei"] = {
1229883,
},
["Kettenschleier der Quel'dorei"] = {
1229884,
},
["Visier der Quel'dorei"] = {
1229885,
},
["Seidenmanschetten der Quel'dorei"] = {
1229886,
},
["Bänder der Quel'dorei"] = {
1229887,
},
["Armreife der Quel'dorei"] = {
1229888,
},
["Armschutz der Quel'dorei"] = {
1229889,
},
["Sanftstepper der Quel'dorei"] = {
1229890,
},
["Laufstiefel der Quel'dorei"] = {
1229891,
},
["Klapperer der Quel'dorei"] = {
1229892,
},
["Stampfer der Quel'dorei"] = {
1229893,
},
["Stirnlampe der Sin'dorei"] = {
1229894,
},
["Hobbyrute des Weltenwanderers"] = {
1229895,
},
["Schrottmultifunktionswerkzeug"] = {
1229896,
},
["Vergoldeter Sicherheitshelm der Sin'dorei"] = {
1229897,
},
["Klemme des Weltenwanderers"] = {
1229898,
},
["Steinranzen des Weltenwanderers"] = {
1229899,
},
["Stoffschere des Weltenwanderers"] = {
1229900,
},
["Schrottblechvisier"] = {
1229901,
},
["Angelrute der Sin'dorei"] = {
1229902,
},
["Turboschrottmultifunktionswerkzeug"] = {
1229903,
},
["Sicherheitshelm des Weltenwanderers"] = {
1229904,
},
["Klemme der Sin'dorei"] = {
1229905,
},
["Gute alte Schrotttasche"] = {
1229906,
},
["Schere der Sin'dorei"] = {
1229907,
},
["Stoffbrille des thalassischen Wettkämpfers"] = {
1229908,
},
["Lederoptik des thalassischen Wettkämpfers"] = {
1229909,
},
["Kettenvisier des thalassischen Wettkämpfers"] = {
1229910,
},
["Plattenschutz des thalassischen Wettkämpfers"] = {
1229911,
},
["Stoffmanschetten des thalassischen Wettkämpfers"] = {
1229912,
},
["Lederbänder des thalassischen Wettkämpfers"] = {
1229913,
},
["Kettenbindungen des thalassischen Wettkämpfers"] = {
1229914,
},
["Plattenbindungen des thalassischen Wettkämpfers"] = {
1229915,
},
["Glücksanhänger"] = {
1229916,
1246298,
1246299,
},
["M3DDY im Taschenformat"] = {
1229917,
1246312,
},
["Kinetischer Fußzünder"] = {
1229919,
1246302,
1246303,
1246304,
1246305,
1246306,
1246307,
1246308,
},
["HU5H der lässige Welpe"] = {
1229921,
1259648,
},
["B1P der Seelenversenger"] = {
1229922,
1246309,
1279407,
},
["Notfallseelenverbindung"] = {
1229923,
1247510,
1259644,
1259645,
1259646,
},
["M3DDY"] = {
1229924,
1286390,
},
["W-4CHHUND"] = {
1229926,
1259647,
},
["Verdächtiger roter Knopf"] = {
1229927,
},
["Wurmlochgenerator: Quel'Thalas"] = {
1229928,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Ewigkeitskernflinkfüße"] = {
1229935,
},
["Ewigkeitskernstichwickel"] = {
1229936,
},
["Ewigkeitskernturboketten"] = {
1229937,
},
["Ewigkeitskernschmierplatten"] = {
1229938,
},
["Sienatinte"] = {
1230016,
},
["Munselltinte"] = {
1230017,
},
["Kodifizierte Azerwurz"] = {
1230018,
},
["Seelenchiffre"] = {
1230019,
},
["Hobbynudelholz"] = {
1230020,
},
["Mischrute des Hobbyalchemisten"] = {
1230021,
},
["Federkiel des Hobbyschreibers"] = {
1230022,
},
["Nudelholz der Sin'dorei"] = {
1230023,
},
["Mischrute des Sin'doreialchemisten"] = {
1230024,
},
["Federkiel der Sin'dorei"] = {
1230025,
},
["Thalassische Schmiedekunstabhandlung"] = {
1230026,
},
["Thalassische Bergbauabhandlung"] = {
1230027,
},
["Thalassische Kräuterkundeabhandlung"] = {
1230028,
},
["Thalassische Juwelierskunstabhandlung"] = {
1230029,
},
["Thalassische Verzauberkunstabhandlung"] = {
1230030,
},
["Thalassische Lederverarbeitungsabhandlung"] = {
1230031,
},
["Thalassische Inschriftenkundeabhandlung"] = {
1230032,
},
["Thalassische Schneidereiabhandlung"] = {
1230033,
},
["Thalassische Alchemieabhandlung"] = {
1230034,
},
["Thalassische Kürschnereiabhandlung"] = {
1230035,
},
["Thalassische Ingenieurskunstabhandlung"] = {
1230036,
},
["Thalassisches Schreiben der Schnellklinge"] = {
1230037,
},
["Thalassisches Schreiben der Unvergleichlichkeit"] = {
1230038,
},
["Thalassisches Schreiben der Harmonischen"] = {
1230039,
},
["Thalassisches Schreiben des Feuersturms"] = {
1230040,
},
["Thalassisches Schreiben des Hitzeschocks"] = {
1230041,
},
["Thalassisches Schreiben der Aurora"] = {
1230042,
},
["Thalassisches Schreiben der Gewandtheit"] = {
1230043,
},
["Thalassisches Schreiben der Wahrnehmung"] = {
1230044,
},
["Thalassisches Schreiben der Finesse"] = {
1230045,
},
["Thalassisches Schreiben der Herstellungsgeschwindigkeit"] = {
1230046,
},
["Thalassisches Schreiben der Mehrfachherstellung"] = {
1230047,
},
["Thalassisches Schreiben des Einfallsreichtums"] = {
1230048,
},
["Thalassisches Schreiben der Genialität"] = {
1230049,
},
["Vantusrune: Strahlend"] = {
1230050,
1276340,
1276471,
1276718,
1277389,
},
["Vertrag: Der Hof in Silbermond"] = {
1230051,
1241690,
1241691,
},
["Vertrag: Der Amanistamm"] = {
1230052,
1241981,
1241984,
},
["Vertrag: Die Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Vertrag: Die Singularität"] = {
1230054,
1241983,
1241986,
},
["Baton des Faunahüters"] = {
1230055,
},
["Gehstock des Florahüters"] = {
1230056,
},
["Lampe des Wurzelhüters"] = {
1230057,
},
["Vertrauen des Faunahüters"] = {
1230058,
},
["Pikenstab von Aln'hara"] = {
1230059,
},
["Stock von Aln'hara"] = {
1230060,
},
["Laterne von Aln'hara"] = {
1230061,
},
["Zweigbogen von Aln'hara"] = {
1230062,
},
["Lampe des thalassischen Wettkämpfers"] = {
1230064,
},
["Stab des thalassischen Wettkämpfers"] = {
1230065,
},
["Säule des thalassischen Wettkämpfers"] = {
1230066,
},
["Emblem des thalassischen Wettkämpfers"] = {
1230067,
},
["Inbrunstinsigne des thalassischen Wettkämpfers"] = {
1230068,
},
["Medaillon des thalassischen Wettkämpfers"] = {
1230069,
},
["Dunkelmondherrschaft: Blut"] = {
1230070,
},
["Dunkelmondherrschaft: Fäulnis"] = {
1230071,
},
["Dunkelmondherrschaft: Jagd"] = {
1230072,
},
["Dunkelmondherrschaft: Leere"] = {
1230073,
},
["Dunkelmondsiegel: Blut"] = {
1230074,
},
["Dunkelmondsiegel: Fäulnis"] = {
1230075,
},
["Dunkelmondsiegel: Jagd"] = {
1230076,
},
["Dunkelmondsiegel: Leere"] = {
1230077,
},
["Umschreiben: Leere"] = {
1230078,
},
["Schreiben: Leere"] = {
1230079,
},
["Umschreiben: Fäulnis"] = {
1230080,
},
["Schreiben: Fäulnis"] = {
1230081,
},
["Umschreiben: Jagd"] = {
1230082,
},
["Schreiben: Jagd"] = {
1230083,
},
["Umschreiben: Blut"] = {
1230084,
},
["Schreiben: Blut"] = {
1230085,
},
["Zauber aus dem wiederhergestellten Notizbuch wirken"] = {
1230096,
1240764,
},
["11.1.7 Lorewalking - Elves - Mind Flay"] = {
1230101,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Diebischer Huscher"] = {
1230104,
},
["Neubewertung"] = {
1230111,
},
["Ende des Ereignisses"] = {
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
["Maß nehmen: Am Schrottigsten"] = {
1230131,
},
["Maß nehmen: Längster Überlebenslauf"] = {
1230133,
},
["Maß nehmen: Längste Zeit im Scheinwerferlicht"] = {
1230134,
},
["Maß nehmen: Meiste Meter zurückgelegt"] = {
1230135,
},
["Maß nehmen: Schrottig"] = {
1230136,
},
["Maß nehmen: Länge des aktuellen Überlebenslaufs"] = {
1230138,
},
["Maß nehmen: Zeit im Scheinwerferlicht"] = {
1230139,
},
["Maß nehmen: Zurückgelegte Meter letzte Runde"] = {
1230140,
},
["Test Aura [DNT]"] = {
1230141,
},
["Destien rufen"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Tötungssträhne"] = {
1230153,
1230916,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Tödliche Zerbrechlichkeit"] = {
1230168,
},
["Wächteraura von Destien"] = {
1230175,
},
["Wächteraura von Fadian"] = {
1230176,
},
["Wächteraura von Skibbles"] = {
1230177,
},
["Wächteraura von Kitzy"] = {
1230178,
},
["Fadian beschwören"] = {
1230182,
},
["Kitzy rufen"] = {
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
["Severums Siegel verbrauchen"] = {
1230214,
},
["Goblinjäger beschwören"] = {
1230220,
},
["Heulende Klingen"] = {
1230223,
1231082,
1231083,
},
["Experimentelle Probe"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Phase Transition P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Seelenflammenopfer"] = {
1230237,
1230240,
},
["Manaschmiedentranslokator"] = {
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
["Schutz ausrichten"] = {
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
["Dracthyrrufer beschwören"] = {
1230260,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Seelenfesseln des Beobachters"] = {
1230281,
1230285,
1231065,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Nordwinde"] = {
1230284,
},
["Pheromon extrahieren"] = {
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
["Flüchtende Zivilisten"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Strahlender Scharfsinn"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Flinker Peridot"] = {
1230437,
},
["Tödlicher Peridot"] = {
1230439,
},
["Meisterhafter Peridot"] = {
1230440,
},
["Vielseitiger Peridot"] = {
1230441,
},
["Makelloser flinker Peridot"] = {
1230442,
},
["Makelloser tödlicher Peridot"] = {
1230443,
},
["Makelloser meisterhafter Peridot"] = {
1230444,
},
["Makelloser vielseitiger Peridot"] = {
1230445,
},
["Flinker Lapis"] = {
1230446,
},
["Tödlicher Lapis"] = {
1230447,
},
["Meisterhafter Lapis"] = {
1230448,
},
["Vielseitiger Lapis"] = {
1230449,
},
["Makelloser flinker Lapis"] = {
1230450,
},
["Makelloser tödlicher Lapis"] = {
1230451,
},
["Makelloser meisterhafter Lapis"] = {
1230452,
},
["Makelloser vielseitiger Lapis"] = {
1230453,
},
["Flinker Amethyst"] = {
1230454,
},
["Tödlicher Amethyst"] = {
1230455,
},
["Meisterhafter Amethyst"] = {
1230456,
},
["Vielseitiger Amethyst"] = {
1230457,
},
["Makelloser flinker Amethyst"] = {
1230458,
},
["Makelloser tödlicher Amethyst"] = {
1230459,
},
["Makelloser meisterhafter Amethyst"] = {
1230460,
},
["Makelloser vielseitiger Amethyst"] = {
1230461,
},
["Flinker Granat"] = {
1230462,
},
["Tödlicher Granat"] = {
1230463,
},
["Meisterhafter Granat"] = {
1230464,
},
["Vielseitiger Granat"] = {
1230465,
},
["Makelloser flinker Granat"] = {
1230466,
},
["Makelloser tödlicher Granat"] = {
1230467,
},
["Makelloser meisterhafter Granat"] = {
1230468,
},
["Makelloser vielseitiger Granat"] = {
1230469,
},
["Mächtiger Immersangdiamant"] = {
1230470,
1258209,
},
["Tellurischer Immersangdiamant"] = {
1230471,
1258210,
},
["Stoischer Immersangdiamant"] = {
1230472,
},
["Undurchschaubarer Immersangdiamant"] = {
1230473,
},
["Kaleidoskopisches Prisma"] = {
1230474,
},
["Linse der Sin'dorei"] = {
1230475,
},
["Sonnenglasphiole"] = {
1230476,
},
["Prismatische Fokusiris"] = {
1230477,
1251906,
1252383,
1252389,
1252411,
},
["Stabilisierender Juwelenschultergürtel"] = {
1230478,
1251905,
},
["Ring des Loaanbeters"] = {
1230479,
1251904,
},
["Peridotprisma von Harandar"] = {
1230481,
},
["Amanilapisprisma"] = {
1230482,
},
["Finsteramethystprisma"] = {
1230483,
},
["Blutgranatprisma"] = {
1230484,
},
["Meisterlicher Ring der Sin'dorei"] = {
1230485,
},
["Meisterliches Amulett der Sin'dorei"] = {
1230486,
},
["Signet der Segen von Azeroth"] = {
1230487,
1251902,
},
["Thalassischer Phönixhalsreif"] = {
1230488,
1251815,
},
["Strahlender Kupferring"] = {
1230489,
},
["Nächtliches Amulett"] = {
1230490,
},
["Silbermondfokussplitter"] = {
1230491,
},
["Silbermondkopflupe"] = {
1230492,
},
["Leistungsstarke Letternlupe"] = {
1230493,
},
["Zweistärkenbrille des beherzten Biographen"] = {
1230494,
},
["Sin'doreikristall des Verzauberers"] = {
1230495,
},
["Juwelierskopflupe der Sin'dorei"] = {
1230496,
},
["Verbesserte Rechtshänderlupe"] = {
1230497,
},
["Brille des Sin'doreischreibers"] = {
1230498,
},
["Kelch des Monologs"] = {
1230499,
1235258,
1235264,
1235266,
},
["Entschlossener Heliotrop"] = {
1230500,
},
["Kognitiver Heliotrop"] = {
1230501,
},
["Ausdauernder Heliotrop"] = {
1230502,
},
["Siegelring des thalassischen Wettkämpfers"] = {
1230503,
},
["Amulett des thalassischen Wettkämpfers"] = {
1230504,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["Manaopfer"] = {
1230513,
1230529,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Glubtok"] = {
1230514,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Walden"] = {
1230516,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Silberlein"] = {
1230518,
},
["Nexussprengung"] = {
1230923,
1232115,
1232129,
1232208,
1232209,
1232212,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Gargolmar"] = {
1230519,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Thespia"] = {
1230520,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Dampfhammer"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Chronolord"] = {
1230523,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Broggok"] = {
1230524,
},
["11.1.5 Wiederholbares Ereignis - Durchtriebene Duos - Verfolgung - Boss besiegt - Blutrippe"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Gegen die Dunkle Horde"] = {
1230541,
1230542,
},
["Projektor nehmen"] = {
1230543,
},
["Sporenbefleckt"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Knabberchen"] = {
1230550,
1230555,
1268690,
},
["Leerenfleisch"] = {
1230553,
1230556,
},
["\"Herausfordernder\" Hotdog"] = {
1230570,
},
["Gasgefüllt"] = {
1230575,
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
["Rennzeiten: Oasenturbogang"] = {
1230599,
},
["Astralkern"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Buch im Hundemaul"] = {
1230607,
},
["Betäubungsstulpen"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Nullbombe - Überschreiben"] = {
1230622,
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Seltsame Infektion"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Bündel runenverzierter Astralwappen"] = {
1230660,
},
["Säckchen geschnitzter Astralwappen"] = {
1230662,
1245639,
},
["Beutel verwitterter Astralwappen"] = {
1230663,
},
["Glorreiche Sammlung vergoldeter Astralwappen"] = {
1230665,
},
["Feierliches Bündel runenverzierter Astralwappen"] = {
1230667,
},
["Triumphales Säckchen geschnitzter Astralwappen"] = {
1230668,
},
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Spaghettifizierung"] = {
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
["Rechtschaffener Glauben"] = {
1230685,
},
["Kehren wir zurück"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Befohlene Wachsamkeit"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Kosmisches Zerschmettern"] = {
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
["Leere verschlungen"] = {
1230707,
},
["Sandteufel"] = {
1230713,
1230714,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Viele Handzettel verteilen"] = {
1230718,
},
["Glänzender Kupferbarren"] = {
1230761,
},
["Dämmerlichtlegierung"] = {
1230762,
},
["Sterlinglegierung"] = {
1230763,
},
["Thalassischer Meisterschmiedehammer"] = {
1230765,
},
["Flinke Füße der Mördergasse"] = {
1230766,
1237361,
1237362,
},
["Palisade des Rittmeisters"] = {
1230767,
1237608,
1239399,
},
["Angelhaken der Mördergasse"] = {
1230768,
1237874,
1237882,
1250528,
1250529,
},
["Sonnengeschmiedeter Schmiedehammer"] = {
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
["Bronzedrachen beschwören"] = {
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
["Camberons erklärt seinen Kessel"] = {
1230805,
},
["Heilige Ausrüstung"] = {
1230810,
1230813,
},
["Entropisches Extrakt"] = {
1230854,
},
["Kompositflora"] = {
1230855,
1248781,
},
["Wundersamer Synergist"] = {
1230856,
},
["Kessel des Leerenlichttranks"] = {
1230857,
},
["Bewahrung des Lichts"] = {
1230858,
1235568,
},
["Trank der Tollkühnheit"] = {
1230859,
1236994,
1248832,
},
["Destillat der hemmungslosen Hingabe"] = {
1230860,
1236998,
1237154,
1248834,
},
["Urtümlicher Stein der Weisen"] = {
1230861,
1244876,
},
["Trank der verschlungenen Träume"] = {
1230862,
1239479,
1248831,
},
["Trank des Fanatismus"] = {
1230863,
1238443,
1248796,
},
["Amaniextrakt"] = {
1230864,
1263074,
},
["Lichtverschmolzener Manatrank"] = {
1230865,
1236648,
1244942,
},
["Silbermondheiltrank"] = {
1230866,
1234768,
},
["Leerenumwobene Tinktur"] = {
1230867,
1248839,
},
["Erfrischungsserum"] = {
1230868,
},
["Potenzial des Lichts"] = {
1230869,
1236616,
1243219,
},
["Haranirphiole der Finesse"] = {
1230870,
1236767,
},
["Haranirphiole der Genialität"] = {
1230872,
1239755,
1248848,
},
["Haranirphiole der Wahrnehmung"] = {
1230873,
1236763,
1248849,
},
["Kessel der Fläschchen der Sin'dorei"] = {
1230874,
},
["Fläschchen des thalassischen Widerstands"] = {
1230875,
1235057,
},
["Fläschchen der Magister"] = {
1230876,
1235108,
1248845,
},
["Fläschchen der Blutritter"] = {
1230877,
1235110,
1248842,
},
["Fläschchen der Zerschmetterten Sonne"] = {
1230878,
1235111,
1248840,
},
["Boshaftes thalassisches Fläschchen der Ehre"] = {
1230883,
1239355,
},
["Alchemistenstein des Magisters"] = {
1230885,
1280591,
},
["Tonikum der Erleuchtung"] = {
1230886,
},
["Transmutieren: Partikel der wilden Magie"] = {
1230887,
},
["Transmutieren: Partikel reiner Leere"] = {
1230888,
},
["Transmutieren: Partikel urtümlicher Energie"] = {
1230889,
},
["Transmutieren: Lichtpartikel"] = {
1230890,
},
["Kasten mit Steinen"] = {
1230891,
},
["Kräuterbouquet"] = {
1230892,
1248784,
},
["Edelsteinschwarm"] = {
1230893,
1248787,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Lothraxions heilige Flamme"] = {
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
["GM3 betreten"] = {
1230920,
},
["Äthernova"] = {
1230921,
1233699,
1233700,
1233701,
},
["Awakening Runes"] = {
1230925,
},
["Status: In Fertigung"] = {
1230928,
},
["Ätherwelle"] = {
1230929,
},
["Nexusexplosion"] = {
1230932,
},
["Hochburg der Domanaar"] = {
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
["Fass aus Elodor sammeln"] = {
1230952,
},
["Kiste von Argus sammeln"] = {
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
["Rechteckigen Teppich aus Lordaeron sammeln"] = {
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
["Stachelkohlenpfanne der Verlassenen sammeln"] = {
1230976,
},
["Große Stachelkohlenpfanne der Verlassenen sammeln"] = {
1230977,
},
["Motor einbauen"] = {
1230981,
},
["Auspuff einbauen"] = {
1230982,
},
["Batterie einbauen"] = {
1230983,
},
["Sitz einbauen"] = {
1230984,
},
["Räder einbauen"] = {
1230985,
},
["Lenker einbauen"] = {
1230986,
},
["Zauber erlernen: Leerenfeuertodesrad"] = {
1230987,
1231019,
},
["Gewöhnliche Manifestation"] = {
1230993,
1230994,
1230995,
},
["Spaltung"] = {
1231004,
1231005,
1231194,
},
["Arkane Manifestation beschwören"] = {
1231006,
1231007,
1231008,
},
["Astrale Woge"] = {
1231009,
1236207,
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
["Aufprall!"] = {
1231032,
},
["Explosion des Leerenmotors"] = {
1231033,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["Mod Scale 105-130%"] = {
1231038,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["Bewegen?"] = {
1231041,
},
["Waffen!"] = {
1231042,
},
["Ungebundene Energie"] = {
1231043,
},
["Handgefertigtes Spielzeug anbieten."] = {
1231045,
},
["[DNT] Scry Departure Teleport Cover"] = {
1231052,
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
["Schwanzschnippser"] = {
1231061,
},
["Schnellstart im Überfluss"] = {
1231062,
},
["Zur Extraktion markieren"] = {
1231063,
},
["Zurück in den Kampf!"] = {
1231064,
},
["Champion von Azmerloth"] = {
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
["Gewundener Sternfresserköder"] = {
1231090,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Erschöpfte Batterie der K'areshi"] = {
1231099,
1231104,
1231107,
},
["Flinkpfote"] = {
1231110,
},
["Sonderbare Hilfe"] = {
1231115,
},
["Armee beschwören"] = {
1231116,
},
["Sonderbares Leben"] = {
1231117,
},
["Sonderbarer Schub"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Sondieren von Midnight"] = {
1231127,
},
["Zermahlen von Midnight"] = {
1231132,
},
["Nullatem"] = {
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
["Auslöschungsklauen"] = {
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
["Verhüllendes Manatuch"] = {
1231217,
1231221,
},
["Verhüllender Manaschutz"] = {
1231220,
},
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["Schwarzblutbläser"] = {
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
["Drückt auf den Knopf!"] = {
1231257,
},
["Teufelsfeuerkern"] = {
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
["Feuerwerk!"] = {
1231271,
},
["Aufgedeckt!"] = {
1231279,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Stinkende Immunisierung"] = {
1231291,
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
["Leerenseher beschwören"] = {
1231300,
},
["Assassine der Schattenwache"] = {
1231307,
},
["Ungebundene Waffe ausrüsten"] = {
1231308,
1231354,
},
["Windgriff"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Zerschmetterter Kern"] = {
1231328,
1231334,
},
["Rudelversammlung"] = {
1231333,
1241599,
},
["Relikt der Macht"] = {
1231340,
1232265,
},
["Relikt beschwören"] = {
1231344,
1231345,
},
["Uralter Wahnsinn"] = {
1231346,
1304485,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Manaverschlingen"] = {
1231352,
1231363,
},
["Angeeignete S.E.L.F.I.E.-Kamera"] = {
1231357,
},
["Manaschmaus"] = {
1231360,
1231361,
1242628,
1242629,
1244644,
},
["Regelmäßig folgen"] = {
1231364,
},
["Signal für Kuri"] = {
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
["Maske erhalten"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Antlitz kopieren"] = {
1231374,
},
["Zur Konsole bewegen"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Phasengehärtet"] = {
1231396,
},
["Seidenexplosion"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Turbulente Leere"] = {
1231412,
},
["Zurückgelassene Landmine"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Schwelende Hingabe"] = {
1231437,
},
["Sprengstoffbeseitigung"] = {
1231440,
1231627,
},
["Nicht schleichend"] = {
1231442,
1235117,
},
["Irrläuferexplosion"] = {
1231443,
1231446,
1231478,
1231496,
},
["Umbralstampfer"] = {
1231445,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Zarats Kopf holen"] = {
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
["Überfressene Explosion"] = {
1231494,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["Überfressen"] = {
1231497,
},
["Schockers Schocker"] = {
1231499,
1238945,
},
["Rachsüchtiger Furor"] = {
1231506,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["Eleganten gepolsterten Stuhl sammeln"] = {
1231527,
},
["Eleganten gepolsterten Schemel sammeln"] = {
1231528,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
},
["Elegante Holzkommode sammeln"] = {
1231531,
},
["Kleinen eleganten Beistelltisch sammeln"] = {
1231532,
},
["Verzierten Waffenständer sammeln"] = {
1231533,
},
["Elegantes Elfenfass sammeln"] = {
1231534,
},
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["Offene elfische Holztruhe sammeln"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["Primäre Sequenz"] = {
1231567,
1231568,
1231569,
1237322,
},
["Konsole starten"] = {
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
["Mit Leuchtfeuer markieren"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["Sturmschleuder"] = {
1231584,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Leerenschwarm"] = {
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
["Schwärmende Leere"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["Angesport"] = {
1231626,
},
["Seht!"] = {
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
["Tretbombe"] = {
1231631,
1231749,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Aufgewühlte Sande"] = {
1231664,
},
["Miniatursandgarten der Reshi"] = {
1231665,
},
["Tang stampfen"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["Zerdrücken"] = {
1231671,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Berechnete Genesung"] = {
1231690,
},
["Ungebundener Ansturm"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Wickelschnitter"] = {
1231701,
},
["Löscht die Sterne aus"] = {
1231716,
1231717,
1232391,
},
["Activate Manaforge 01"] = {
1231718,
},
["Sammler herbeirufen"] = {
1231719,
1231720,
1254321,
},
["Konsole: Sammler aktivieren"] = {
1231721,
1231722,
1231723,
},
["Boss energetisieren"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["Ensemble: Runensprecher-Tücher"] = {
1231729,
},
["Ensemble: Sturmgeborene Wickel"] = {
1231730,
},
["Ensemble: Capes der Legionsjäger"] = {
1231731,
},
["Ensemble: Umhänge des verlorenen Kämpfers"] = {
1231732,
},
["Ensemble: Umhänge des verlorenen Gladiators"] = {
1231733,
},
["Ensemble: Schleier von Azj'Aqir"] = {
1231734,
},
["Ensemble: Druidenfelltücher"] = {
1231735,
},
["Ensemble: Schleier der verlorenen Todeswyrms"] = {
1231736,
},
["Ensemble: Umhänge des Teufelskämpfers"] = {
1231737,
},
["Ensemble: Umhänge des Eisenhautgladiators"] = {
1231738,
},
["Ensemble: Umhänge des seidenen Wissens"] = {
1231739,
},
["Ensemble: Feinste Seidenumhänge aus Dalaran"] = {
1231740,
},
["Ensemble: Tücher der verschlingenden Nacht"] = {
1231741,
},
["Ensemble: Prächtige Tücher der Eredar"] = {
1231742,
},
["Ensemble: Argusumhänge des Dämonenfluchs"] = {
1231743,
},
["Ensemble: Umhänge der antorischen Wache"] = {
1231744,
},
["Ensemble: Kampfcapes der Eredar"] = {
1231745,
},
["Ensemble: Umhänge der grünen Berge"] = {
1231746,
},
["Kosten"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Mutter aller Bomben"] = {
1231757,
1231762,
},
["Manadickicht"] = {
1231760,
1231761,
1233160,
1233372,
1233792,
},
["Wiederholbares Ereignis - Durchtriebene Duos - Erfolg: Genügend Grabsteine erschaffen"] = {
1231766,
},
["Zu Krasus' Landeplatz fliegen"] = {
1231771,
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
["Arkane Verlangsamung"] = {
1231799,
},
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["Licht des Erlösers"] = {
1231808,
},
["Unkontrolliert"] = {
1231811,
},
["Transportmittel zerstört - Teleport"] = {
1231812,
1232471,
1232629,
},
["Dryade erscheint"] = {
1231815,
},
["Zauberschutz inspizieren"] = {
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
["Ruft die Bösewichte raus"] = {
1231828,
},
["Ruft die Bösewichte raus 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Ruft die Bösewichte raus 3"] = {
1231831,
},
["Manazelle platzieren"] = {
1231846,
},
["Verschlingender Blick"] = {
1231847,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Phantomschlitzer"] = {
1231849,
},
["Fragmentierter Schlüsselstein"] = {
1231856,
},
["Ein-/ausblenden"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Schutzbrecher einstimmen"] = {
1231862,
1231864,
},
["Versteinerungsfluch"] = {
1231867,
},
["Absorb Test"] = {
1231870,
},
["Schockwellenschlag"] = {
1231871,
1240005,
},
["Lanzenwurf"] = {
1231875,
},
["Aus der Zukunft teleportieren"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["Zurück in die Zukunft"] = {
1231881,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Flurteppich aus Sturmwind sammeln"] = {
1231895,
},
["Kernfunkenpfählung"] = {
1231915,
1231917,
1231919,
1231923,
1257112,
1257113,
1257114,
1257115,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Wächteraura von Skibbles entfernen"] = {
1231928,
},
["Leerenspeien"] = {
1231935,
1239677,
1278983,
},
["Arsenal: Kinderwaffenset der Sturmwindwache"] = {
1231936,
},
["Arsenal: Kinderwaffenset der Orgrimmarwache"] = {
1231938,
},
["Skibbles' Schwert"] = {
1231943,
},
["Seidentropfen"] = {
1231944,
},
["Destiens Brille"] = {
1231945,
1234028,
},
["Barrierentausch"] = {
1231949,
},
["Wickel einstimmen"] = {
1231954,
1231955,
1237240,
},
["Seide verzaubern"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Fadians Bot"] = {
1231965,
},
["Fadians Raketenbohrerbild"] = {
1231966,
},
["Fadians Gespinst"] = {
1231967,
},
["Getragenes Klemmbrett des Sicherheitsdienstes"] = {
1231968,
1263159,
},
["Verpackt das Essen!"] = {
1231970,
},
["Nerubische Seidenweberei"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Wächteraura von Destien entfernen"] = {
1231974,
},
["Wächteraura von Fadian entfernen"] = {
1231975,
},
["Wächteraura von Kitzy entfernen"] = {
1231976,
1234241,
},
["Vielseitige Arkanokristallformation"] = {
1231978,
},
["Azsharas Springflut"] = {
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
["Auf Stuhl schlafen"] = {
1231996,
1303845,
},
["Ungebundene Xy'bucha"] = {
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
["Visionen"] = {
1232011,
},
["Gezackte Fäuste"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Mampfadars Lieblingsschleife"] = {
1232024,
},
["Beuteaffix: Absitzen!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Schriftrolle im Katzenmaul"] = {
1232061,
},
["Böenerprobtes Gewand"] = {
1232072,
},
["Nebelgehülltes Gewand"] = {
1232075,
},
["Regentagegewand"] = {
1232081,
},
["Wasserdichtes Gewand"] = {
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
["Modesünde"] = {
1232110,
},
["Die Spitze erklimmen"] = {
1232123,
1232124,
1232174,
},
["Nexusschrapnell"] = {
1232130,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Wirken von Ausfallsicherung"] = {
1232147,
},
["Seelensaugen"] = {
1232149,
1247301,
1254820,
},
["Umarmung des Sturms"] = {
1232189,
},
["Schiftung des ersten Satyrs"] = {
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
["Echo des Pirschers"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Erwachende Manifestationen"] = {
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
["Echo des Holzfällers"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Schattenhandel-Importwaren"] = {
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
["Schattenhandel-Importware"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Tee trinken"] = {
1232236,
1232264,
1246810,
1249583,
1249586,
1282991,
},
["Temporalgegenschlag"] = {
1232259,
1232262,
1234417,
1234418,
1234419,
1234420,
1234421,
1257172,
},
["Schwebendes Buch"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["Lebensraub der Besserung"] = {
1232290,
1232298,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Freundliches Feuer"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Seid nett und spielt fair"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Zur Zielbeanspruchung senden"] = {
1232314,
},
["Nullmantelung"] = {
1232315,
1263269,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Versiegelt die Schmiede"] = {
1232327,
1232329,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Sammleraufladung entfernen"] = {
1232342,
},
["Leerenschrei"] = {
1232343,
1232348,
1232359,
},
["Lady Liadrin - Drachenfalke"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Schurke erscheint"] = {
1232357,
},
["Erstickende Leere"] = {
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
["Ensemble: Mitternachtsschwarzer Trainingsanzug"] = {
1232362,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
},
["Ensemble: Azurblauer Trainingsanzug"] = {
1232368,
},
["Ensemble: Sepiafarbener Trainingsanzug"] = {
1232370,
},
["Ensemble: Grasfarbener Trainingsanzug"] = {
1232371,
},
["Ensemble: Wolkiger Trainingsanzug"] = {
1232372,
},
["Ensemble: Tiefer Trainingsanzug"] = {
1232373,
},
["Ensemble: Tarnfarbener Trainingsanzug"] = {
1232374,
},
["Ensemble: Backsteinfarbener Trainingsanzug"] = {
1232375,
},
["Schreckensmörser"] = {
1232399,
1232403,
1232404,
1232405,
1285636,
},
["Instabile Woge"] = {
1232407,
1232408,
1232409,
1232410,
},
["Spiegelnde Arkanokristallformation"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Tödliche Arkanokristallformation"] = {
1232418,
},
["Meisterhafte Arkanokristallformation"] = {
1232419,
},
["Hungriger Splitter aus uraltem Mana"] = {
1232420,
},
["Energiegeladener Leykristall"] = {
1232421,
},
["Blüte des Smaragdgrünen Traums"] = {
1232422,
},
["Manaedelstein der Kirin Tor"] = {
1232423,
},
["Gesegneter Argunit"] = {
1232424,
},
["Verstärkter Arkanokristallsplitter"] = {
1232425,
},
["Machtvoller Arkanokristallsplitter"] = {
1232426,
},
["Remixzeit"] = {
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
["Abgekämpft"] = {
1232434,
},
["Ressourcen einlagern"] = {
1232437,
1235665,
1240498,
1240499,
},
["Ensemble: Grasgrüner Trainingsanzug"] = {
1232439,
},
["Ensemble: Verblichener Trainingsanzug"] = {
1232440,
},
["Ensemble: Karottenfarbener Trainingsanzug"] = {
1232441,
},
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
},
["Ensemble: Rosiger Trainingsanzug"] = {
1232443,
},
["Ensemble: Pflaumenfarbener Trainingsanzug"] = {
1232444,
},
["Ensemble: Purpurner Trainingsanzug"] = {
1232445,
},
["Ensemble: Violetter Trainingsanzug"] = {
1232446,
},
["Ensemble: Aquatischer Trainingsanzug"] = {
1232447,
},
["Ensemble: Verschneiter Trainingsanzug"] = {
1232448,
},
["Ensemble: Sonniger Trainingsanzug"] = {
1232449,
},
["Buchtmöwe erscheint"] = {
1232451,
},
["[DNT] Lock Conversation Ping - Delay"] = {
1232452,
},
["Reset Visual"] = {
1232453,
},
["Ewige Macht"] = {
1232454,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1252790,
1257586,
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
["Der Sammler lebt"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Griff des Nichts"] = {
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
1280872,
},
["Manaschmiede abschalten"] = {
1232468,
},
["Furcht vor Möwen"] = {
1232469,
},
["Kal'shin"] = {
1232474,
1232475,
1232635,
},
["Epochenandenken"] = {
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
["Verächtlich"] = {
1232506,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Arkaner Sammler"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Arathor anweisen, Leerenelf zu unterstützen"] = {
1232531,
},
["Festlichen Heißluftballon platzieren"] = {
1232532,
1232535,
},
["Arathor anweisen, Leerenelf NICHT MEHR zu unterstützen"] = {
1232537,
},
["Konsole"] = {
1232540,
},
["Strahlende Macht"] = {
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
["Rückstoß-Auslöser"] = {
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
["Volatiler Ausbruch"] = {
1232606,
1232607,
1232611,
1232623,
1232634,
1243151,
1243351,
},
["Säulen des Lichts"] = {
1232616,
},
["Säule der Lichter"] = {
1232617,
},
["Doppeltes Leiden"] = {
1232618,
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
["Scheunenraserei"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["Skiff des Azurblauen Meeres"] = {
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
["Lichtabwehr"] = {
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
["Festlicher Heißluftballon"] = {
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
["Zerschlagene Aegis"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["Loom'ithars lebende Seide"] = {
1232719,
1232721,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["Xy'guts beschwören"] = {
1232723,
},
["Flüchtige Energie"] = {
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
["Lindormis Hilfe"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Pfeife des Einsiedlers"] = {
1232731,
},
["Xy'guts aufrechterhalten"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Wildsprecher"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Astrales Fass tragen"] = {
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
["Kristallische Fleischwunden"] = {
1232760,
},
["[DNT] Shrouding Allies"] = {
1232763,
},
["Brutschreckensruf"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Verbleibende Wunden"] = {
1232774,
},
["Befehl des Nexuskönigs"] = {
1232776,
},
["Verbündete verbergen"] = {
1232777,
},
["Umbralruf"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Dunkler Stich"] = {
1232781,
1244874,
1244879,
1244902,
},
["Berstendes Nichts"] = {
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
["Emote - Unbewaffneter Angriff"] = {
1232785,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["Infusionsüberladung"] = {
1232792,
},
["[IGC] Der Sturz"] = {
1232793,
},
["Araz' Ritualschmiede"] = {
1232797,
1232802,
},
["Metallhaufen"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Obliterumportal"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["\"Geliehene\" Artefaktwaffe"] = {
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
["Nachbarschaftsinitiative"] = {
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
["Sprengradius anzeigen"] = {
1232886,
1263829,
},
["[DNT] Hieron Read Idle"] = {
1232887,
},
["Phänomenale kosmische Macht"] = {
1232888,
},
["Lycaras Inspiration"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Wickelraffer"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Blut von K'aresh"] = {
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
["Hallende Seele"] = {
1232941,
},
["Relikt"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["Koruths Schild"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Unvergleichliche Präzision"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Kriegsmeutenreinigung"] = {
1232960,
1232961,
},
["Bergfausts Schild"] = {
1232962,
},
["Phasenbild"] = {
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
["Gestohlene Technik wiederbeschaffen"] = {
1232984,
1233169,
1248988,
1249000,
},
["Hol (Adler)"] = {
1232995,
},
["Tödliche Sprengung"] = {
1233014,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Leerensogverseuchung"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
1258965,
},
["Dunkle Singularität"] = {
1233073,
1233075,
1233076,
1233299,
1233300,
1233301,
1241296,
1243628,
},
["Raben reiten"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Flüstern der Leere"] = {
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
["Finale Phase der Manaschmiede deaktivieren"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["Läuternder Blitzschlag"] = {
1233110,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["Muttern und Bolzen tragen"] = {
1233115,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["Tränke wiederverwerten"] = {
1233129,
},
["Fläschchen wiederverwerten"] = {
1233130,
},
["Entropisches Leuchtmittel"] = {
1233132,
},
["Wurzelgebundener Bottich"] = {
1233133,
},
["Sonnenrauchräuchergefäß"] = {
1233135,
},
["Rissstein"] = {
1233136,
},
["Konservierungsmittel der Haranir"] = {
1233137,
},
["Silbermondturmbrunnen"] = {
1233138,
},
["[DNT] Void Debuff"] = {
1233140,
},
["Standarte der astralen Legende"] = {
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
["Phasenstreifen"] = {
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
["Unterdrückung des Zauberschutzes der Erdung"] = {
1233189,
},
["Zauberschutz der Erdung"] = {
1233190,
1233193,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Synthesesynergie"] = {
1233201,
1233203,
1233205,
1233206,
},
["Blauen Ingmar beschwören"] = {
1233210,
1233211,
},
["Gewöhnliche Passform"] = {
1233212,
},
["Ungewöhnliche Passform"] = {
1233213,
},
["Gewöhnliche Hexe"] = {
1233215,
},
["Seltene Hexe"] = {
1233216,
},
["Ungewöhnliche Hexe"] = {
1233217,
},
["Epische Hexe"] = {
1233219,
},
["Legendäre Hexe"] = {
1233221,
},
["Große Rune der Zwielichtverwüstung"] = {
1233223,
},
["Seltener Schlächter"] = {
1233228,
},
["Ungewöhnlicher Schlächter"] = {
1233229,
},
["Legendärer Schlächter"] = {
1233234,
},
["Epischer Schlächter"] = {
1233235,
},
["Gewöhnlicher Schlächter"] = {
1233236,
},
["Flüchtigen Import beschwören"] = {
1233240,
1233241,
1233244,
1233245,
},
["Nachtelfendruide erscheint"] = {
1233242,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["Blutelfenpaladin erscheint"] = {
1233252,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Pustelbersten"] = {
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
["Ansturmstoß"] = {
1233259,
},
["Activate Manaforge 02"] = {
1233260,
},
["Dateninformationssicherungsbehältnis"] = {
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
["Akkretionsscheibe"] = {
1233266,
1233292,
1233397,
1252456,
},
["Maus beschwören"] = {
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
["Kafaccino anbieten"] = {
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
["Sonnenfinsternis"] = {
1233346,
},
["Wickel zerreißen"] = {
1233352,
},
["Mondfinsternis überschreiben"] = {
1233353,
},
["Geringe Rune der widerhallenden Leere"] = {
1233355,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Genesungsgebräu"] = {
1233357,
},
["Vehementer Verbrenner"] = {
1233360,
1234084,
1234087,
},
["Bräuflut"] = {
1233364,
1233366,
1233367,
1233368,
1233370,
},
["Geringe Rune der unendlichen Sterne"] = {
1233375,
},
["Vernichtender Arkanokern"] = {
1233384,
1240896,
1241847,
1241899,
},
["Geringe Rune der klaffenden Wunde"] = {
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
["Geringe Rune der entstellten Gliedmaße"] = {
1233392,
},
["Geringe Rune des Leerenrituals"] = {
1233394,
},
["Wahnsinniges Kreischen"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["Manasplitter"] = {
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
["Hält eine Maus"] = {
1233446,
1233449,
1234003,
},
["Arkane Essenz"] = {
1233450,
1233477,
},
["Rollende Raserei"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Umbralverbindung"] = {
1233470,
1233482,
1233953,
1235862,
1237844,
},
["Reißen und schneiden"] = {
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
["Blutrune"] = {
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
["Mauspaste"] = {
1233499,
},
["Umbralk'arroc"] = {
1233511,
},
["K'arrocflinkschwinge"] = {
1233516,
},
["Lavendelblauer K'arroc"] = {
1233518,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Holy Dissolve In"] = {
1233527,
1233824,
1278134,
},
["Wichtige Ausrüstung erschaffen"] = {
1233528,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["Verteidigung schreddern"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["Teppich beschwören"] = {
1233538,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["Der Knochengefrierer"] = {
1233542,
},
["Erzählstundenteppich beschwören"] = {
1233544,
},
["Rubinroter Leerenkrabbler"] = {
1233546,
},
["Ätzender Leerenkrabbler"] = {
1233547,
},
["Erzählstundenteppich freigeben"] = {
1233548,
},
["Unnachgiebiges Netherprisma"] = {
1233553,
1233556,
1239674,
},
["Vorräte stehlen"] = {
1233555,
},
["Dichte"] = {
1233557,
},
["Blauer Ingmar"] = {
1233559,
},
["Neugieriger Schieferrücken"] = {
1233561,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Ungewöhnlicher Inquisitor"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
},
["Holzverarbeitung"] = {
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
["Silberschlagpfeil"] = {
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
["Erzählstundenpublikum"] = {
1233604,
},
["Erzählstundenzone erschaffen"] = {
1233611,
},
["Beeren tauschen"] = {
1233612,
},
["Xe'ras Umarmung"] = {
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
["Holz erschaffen"] = {
1233635,
1233638,
},
["Nach Hause teleportieren"] = {
1233637,
},
["Schmackhafte Pilzsuppe"] = {
1233641,
},
["Netherprisma"] = {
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
["Legendäre Passform"] = {
1233686,
},
["Seltene Passform"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Silberrückstände"] = {
1233689,
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Nadia eskortieren"] = {
1233697,
},
["Nadia beschwören"] = {
1233698,
},
["Boshafte Schatten"] = {
1233773,
},
["Narans Immerscheibe"] = {
1233775,
1233783,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Hallende Dunkelheit"] = {
1233778,
1239279,
1243870,
1281706,
1281707,
},
["Nadias wachsames Auge"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Weist Nadia an, Euch zu heilen"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Vereistes Terrain"] = {
1233786,
},
["Dunkle Hand"] = {
1233787,
1233789,
1233790,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Phasenverschobener Astralbogen"] = {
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
["Luchs fangen"] = {
1233806,
1233821,
},
["Narans Segen"] = {
1233808,
},
["Leerenüberreste"] = {
1233825,
1242553,
},
["Risswanderung"] = {
1233833,
1233843,
1248003,
1248004,
1256011,
1269641,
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
["Geist verzerren"] = {
1233857,
1233862,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Nullkorona"] = {
1233865,
1233867,
1233887,
1238183,
1242567,
},
["Weist Nadia an, 'Langsamer Fall' zu wirken"] = {
1233874,
},
["Wind Visual"] = {
1233875,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Weist Nadia zum Endpunkt neben Alleria"] = {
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
["Verteidigungszustand"] = {
1233902,
1233957,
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
["Driften"] = {
1233916,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
1250213,
},
["Lana'thels blutrote Kaskade"] = {
1233925,
},
["Die zürnende Leere"] = {
1233929,
},
["Zürnende Leere"] = {
1233931,
1233941,
},
["Aus der Zukunft"] = {
1233932,
},
["Weist auf den befreiten Leerenelf"] = {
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
["Schwarzmeerschwinger"] = {
1233980,
},
["Weist auf astrales Kanonenfutter"] = {
1233985,
},
["Dunkle Klinge"] = {
1233992,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Gebrüll des Luchses"] = {
1233995,
},
["Bergbauwerkzeug halten"] = {
1234001,
},
["Wind des Adlers"] = {
1234004,
},
["Stabilisatorstrahl"] = {
1234009,
},
["Heilige Ramme"] = {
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
["Erdspalterschlag"] = {
1234021,
1235123,
1253268,
1270428,
},
["Environment Test"] = {
1234023,
},
["Portal: Rückkehr nach Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Manarevitalisierung"] = {
1234059,
1234311,
},
["Bräuhieb"] = {
1234060,
},
["Bräubrut"] = {
1234064,
1234065,
},
["Fleischhaufen"] = {
1234070,
},
["Haustier anlocken, Deckung geben"] = {
1234072,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["Leerenverblassen"] = {
1234079,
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
["Bärenhautteppich aus Loch Modan sammeln"] = {
1234094,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["Stabile Holzbank sammeln"] = {
1234097,
},
["[DNT] [AUTOGEN] Add Decor 1123 To Storage"] = {
1234098,
},
["[DNT] Scrying Outline Effect"] = {
1234103,
},
["Arbeitseimer des Peons sammeln"] = {
1236865,
},
["[DNT] Scrying Outline Target - Friendly"] = {
1234104,
},
["Witzige Kerze tragen"] = {
1234107,
},
["Witzige Kerze"] = {
1234108,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Worgenkrieger erscheint"] = {
1234115,
},
["Kuppel der Vorhut (Klein)"] = {
1234122,
},
["Kuppel der Vorhut (Groß)"] = {
1234125,
},
["Selbst in alle Phasen versetzen"] = {
1234135,
},
["Manarochensammlung abgeschlossen"] = {
1234190,
},
["Manarochensammlung verlassen"] = {
1234191,
},
["Haus verlassen"] = {
1234193,
},
["Pilzhaufen"] = {
1234216,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["Fußbombe mitten ins Gesicht"] = {
1234219,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Zwergenmagier erscheint"] = {
1234222,
},
["Packbeutel"] = {
1234223,
},
["Gravitationsverzerrung"] = {
1234242,
},
["Zermalmende Schwerkraft"] = {
1234243,
1234248,
},
["Gravitation umkehren"] = {
1234244,
1234249,
1234252,
1243571,
1243577,
1243580,
1243581,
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
["Multi-Boss-Bonus"] = {
1234250,
},
["Ritual der Nachtgeborenen"] = {
1234258,
1234259,
1234260,
1247803,
},
["Kosmische Zerbrechlichkeit"] = {
1234266,
},
["Illusion aufdecken"] = {
1234272,
1248257,
},
["Nach Bel'ameth segeln"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
1263415,
},
["Bogen präsentieren"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Mondbrunnenopfergabe"] = {
1234279,
1234288,
1248262,
},
["Thas'alann präsentieren"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Seelenstärke des Hochbergs"] = {
1234286,
1234432,
1234433,
1234434,
1234435,
1234683,
},
["Imperatus beschwören"] = {
1234289,
},
["Imperatus aufrechterhalten"] = {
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
["Durch die Leere verlangsamt"] = {
1234297,
},
["Blaa"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["Leerenschwingendrachenfalke"] = {
1234303,
},
["Lichtschwingendrachenfalke"] = {
1234305,
},
["Trotziger Gemütszustand"] = {
1234308,
},
["Trotzige Inspiration"] = {
1234309,
},
["Photonenexplosion"] = {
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
["Geisteruption"] = {
1234348,
},
["Arkane Inspiration"] = {
1234351,
1242146,
},
["Ich bin meine Narben!"] = {
1234357,
1234358,
1234359,
1234360,
1234361,
1241996,
1242022,
},
["Berührung der Bosheit"] = {
1234362,
1234363,
1234364,
1234365,
1234366,
1242992,
1245385,
},
["Drogbarspan"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Flamme von Valhallas"] = {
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
["Seelen des Krächzens"] = {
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
["Katastrophales Erwachen"] = {
1234438,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["Dunkle Feger"] = {
1234524,
1234534,
},
["Managebundenes Äthertor"] = {
1234526,
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Kosmischer Schlund"] = {
1234529,
1234533,
1234902,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Astralisieren"] = {
1234535,
},
["Leerensprung"] = {
1234538,
1234555,
1248206,
1248207,
},
["Dimensionsstrahlen"] = {
1234539,
1234541,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Silberbruchkatastrophe"] = {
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
["Flammenstich"] = {
1234558,
},
["Silberschlagbeschuss"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
1276210,
1276211,
},
["Ungebundener Sternenesser"] = {
1234573,
},
["Bindungen"] = {
1234576,
1234577,
1234578,
},
["Flatterhoffnung"] = {
1234588,
},
["Unheilsfedern"] = {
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
["Stehenden verzierten Waffenständer sammeln"] = {
1234621,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["Robusten Haranirstuhl sammeln"] = {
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
["Roten Teppich aus Dazar'alor sammeln"] = {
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
["Edelsteinbesetzte Immersanglaterne sammeln"] = {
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
["Blauen Teppich aus Dazar'alor sammeln"] = {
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
["Zandalariwaffenständer sammeln"] = {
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
["Astraler Angriffspylon"] = {
1234674,
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Astraler Verteidigungspylon"] = {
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
["Rasendes Gebrüll"] = {
1234681,
1235118,
},
["Steinerne Stärke"] = {
1234685,
},
["Reshiikristallfragmente"] = {
1234687,
},
["Schattenbindungslanze"] = {
1234688,
1234705,
1234777,
1234786,
1237877,
},
["Reshiihamornisierung"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Getreideschroter"] = {
1234697,
1240481,
},
["Kampf der Ren'dorei"] = {
1234710,
},
["Säubert die Kammer"] = {
1234713,
1234733,
1235510,
},
["Astrale Antenne"] = {
1234714,
1239640,
1239641,
},
["Freier frostiger Reliktplatz"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Urzeitliches Schmettern"] = {
1234729,
},
["Leerenosmose"] = {
1234735,
},
["Verrotteter Pilz"] = {
1234740,
1245569,
},
["Lichtholzbolzen abfeuern"] = {
1234742,
1238911,
1277655,
1277765,
},
["Fischkorb erschaffen"] = {
1234748,
},
["Grundsteinschmettern"] = {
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
["Rüstungsspezialisierung"] = {
1234769,
},
["Tiefensogschmettern"] = {
1234771,
1234783,
1234787,
},
["Kalt serviert"] = {
1234772,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Alle EABs nach Bezeichnung abbrechen"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Fruchtbarer Lehm"] = {
1234782,
1234802,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Barriere verstärken"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Den Widrigkeiten trotzen"] = {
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
["Zorn des Sumpfes"] = {
1234810,
},
["Bösartiger Leerenkrabbler"] = {
1234820,
1234821,
},
["Ixthal der Beobachtling"] = {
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
["Lichtsäerspurt"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
1235546,
},
["Gravitationssog"] = {
1234853,
1234919,
1234920,
1234923,
},
["Heimtückische Aura"] = {
1234855,
1250695,
},
["Grausiges Streitross der Banshee"] = {
1234859,
},
["Licht zurückbringen"] = {
1234861,
},
["Leerenkontrolle"] = {
1234867,
1234868,
1234869,
1287503,
},
["Manamotivation"] = {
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
["Nexuskollaps"] = {
1234906,
},
["Dimensionsspalten"] = {
1234907,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Freier dämonischer Reliktplatz"] = {
1234912,
},
["Freier eiserner Reliktplatz"] = {
1234913,
},
["Freier flammender Reliktplatz"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["Die Leere: Schöpfung"] = {
1234921,
1234925,
},
["Haftbefehl"] = {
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
["Temperatursteuerung"] = {
1234938,
1240468,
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
["Faulige Präsenz"] = {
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
["Ätherische Verstärkung"] = {
1234969,
},
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
},
["Grandioser Grrloc"] = {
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
["Diamantit-Leerenkern"] = {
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
["Prise Hopfen hinzufügen"] = {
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
["Einfallsreiche Maßnahmen"] = {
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
["Rote rechte Hand"] = {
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
["Unbeugsame Haltung"] = {
1235047,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Animabenetzte Klinge"] = {
1235055,
},
["Animabefleckte Rüstung"] = {
1235060,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Marine"] = {
1235081,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Überquellende Vorräte"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Aufsteigendes Reshii"] = {
1235114,
1238981,
1238982,
},
["Herzhaftes Brüllen"] = {
1235125,
1235127,
},
["Knochenstachelschlag"] = {
1235129,
1235192,
},
["Scherben der Leere"] = {
1235130,
1235136,
},
["Wurzelbeben"] = {
1235131,
1235135,
1235142,
},
["Hervorbrechende Wurzeln"] = {
1235134,
},
["Kriegskeule"] = {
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
["Vergessen manipulieren"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Wurzelkrabben beschwören"] = {
1235168,
},
["1237974"] = {
1235169,
},
["Jan'alais Segen"] = {
1235170,
1235186,
1235508,
},
["Uralter Wuchs"] = {
1235171,
1235175,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Astrales Stadium"] = {
1235176,
},
["Leerengebeutelt"] = {
1235182,
},
["Abandon Vehicle (0.3 sec)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Manaaufnahme"] = {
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
["Runden Elfenteppich sammeln"] = {
1235196,
},
["Rechteckigen Elfenteppich sammeln"] = {
1235197,
},
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["Leerenkomet"] = {
1235200,
1235201,
1235202,
1249141,
1270866,
1270868,
1270869,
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
["Umarmung der Seelenbinderin"] = {
1235218,
1235425,
1235633,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["Anomaler Faden"] = {
1235221,
1235238,
1235239,
1235485,
},
["Mal des unablässigen Zorns"] = {
1235225,
1235946,
},
["Angleranomalie beschwören"] = {
1235228,
},
["Kosmische Leerenauflösung in"] = {
1235229,
},
["Abenteuerpaketüberraschung von Khaz Algar"] = {
1235243,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Luchsschlag"] = {
1235250,
},
["Phasenrausch"] = {
1235256,
1235259,
1235260,
1235267,
1235268,
1235269,
1235281,
},
["Ensemble: Prophetisches Gewand des Großmeisters"] = {
1235265,
},
["Schreie eines vergessenen Himmels"] = {
1235272,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
},
["Ensemble: Tiefengewand des Großmeisters"] = {
1235277,
},
["Ensemble: Königliches Gewand des Großmeisters"] = {
1235280,
},
["Ensemble: Rauchgewand des Großmeisters"] = {
1235282,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["Wasserrad der Tauren sammeln"] = {
1235288,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["Herstellungssimulakrum"] = {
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
["Drustdornen"] = {
1235297,
1235298,
1242781,
1242791,
},
["Getöteter von Dalaran"] = {
1235300,
},
["Bürde der Schuld"] = {
1235301,
1269937,
},
["Umbraltor"] = {
1235302,
1235463,
1235466,
1235467,
},
["Umarmung der Vorbotin"] = {
1235303,
1235468,
1243348,
},
["Suppe servieren"] = {
1235314,
1240306,
},
["Brezel servieren"] = {
1235315,
1235668,
1240303,
1240545,
},
["Gast möchte Suppe"] = {
1235319,
1240308,
},
["Gast möchte eine Brezel"] = {
1235323,
1235667,
1240309,
1240544,
},
["Blüte des Wassermanns"] = {
1235333,
},
["Phase Transition None"] = {
1235338,
1261012,
1295074,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["Siegel der kosmischen Jagd"] = {
1235360,
},
["Kosmisches Gefängnis"] = {
1235370,
},
["Scherbe von Beledar tragen"] = {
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
["Geduldig belohnt"] = {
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
["Naazindhris Mystische Peitsche"] = {
1235387,
1239809,
1239810,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Ungebundene Grafiken"] = {
1235398,
},
["Glücklicher Schneemann"] = {
1235401,
},
["Knochengespickt"] = {
1235405,
},
["Geschenk beschwören"] = {
1235406,
},
["Gunst der Reshii"] = {
1235409,
1249651,
1254904,
1254905,
1254906,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Leitstern platzieren"] = {
1235412,
},
["Schelmisches Geschenk beschwören"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Düsterbrunnen"] = {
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
["Rechteckigen Tisch aus Lorenhall sammeln"] = {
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
["Schickimicki-Schreibtisch des Kartellführers sammeln"] = {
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
["Teppich mit Zhevrastreifen sammeln"] = {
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
["Verstärkte Holztruhe sammeln"] = {
1235453,
},
["Teppich aus Donnerfels sammeln"] = {
1235454,
},
["Teppich der Anhöhe der Ältesten sammeln"] = {
1235455,
},
["Nach links gebundene Vorhänge aus Silbermond sammeln"] = {
1235456,
},
["Nach rechts gebundene Vorhänge aus Silbermond sammeln"] = {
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
["Gebräu abliefern"] = {
1235475,
1236298,
1240541,
1240543,
},
["Gebräu"] = {
1235477,
1236299,
1240540,
1240542,
},
["Suppe"] = {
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
["Brezel abliefern"] = {
1235482,
1236218,
1240520,
1240523,
},
["Brezel"] = {
1235483,
1236219,
1240521,
1240522,
},
["Blütenkugel"] = {
1235484,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Astrophysischer Strahl"] = {
1235490,
1235491,
1237089,
1237097,
1237098,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Im Busch verstecken"] = {
1235496,
},
["Alles verschlingender Nukleus"] = {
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
["Dichtes Blätterdach"] = {
1235509,
1265395,
},
["Verschneiter Hochbergadler"] = {
1235513,
},
["[DNT] [AUTOGEN] Add Decor 1286 To Storage"] = {
1235515,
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
["Taurenwindmühle sammeln"] = {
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
["Brandmal des Zorns"] = {
1235527,
},
["Hopfen hinzufügen"] = {
1235528,
1235547,
1240483,
1240488,
},
["Maul der Leere"] = {
1235531,
1237929,
1238128,
},
["Keinen Hopfen mehr hinzufügen"] = {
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
["Phasenmodulation"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Etwas Hopfen hinzufügen"] = {
1235540,
1240493,
},
["Phasenanpassung"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Eiszeitliche Folter"] = {
1235548,
1235549,
},
["Hinterhältiger Projektor"] = {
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
["Lichtblumenstrahl"] = {
1235564,
1235574,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portal zum Behausungsdistrikt der Horde"] = {
1235590,
1288632,
},
["Portal zum Behausungsdistrikt der Allianz"] = {
1235595,
1288631,
},
["Akil'zons Segen"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Kanalisiert Akil'zons Macht"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Unerbittliche Jagd"] = {
1235614,
},
["Heiligblitz"] = {
1235616,
1238063,
1263697,
},
["Kanalisiert Halazzis Macht"] = {
1235618,
},
["Kanalisiert Jan'alais Macht"] = {
1235619,
},
["Singularitätsausbruch"] = {
1235622,
1235624,
1235631,
},
["Schwarzes Auge"] = {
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
["Dornenklinge"] = {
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
["Blendender Fanatismus"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Brezel fallenlassen"] = {
1235671,
1236300,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Zerbrochene Welt"] = {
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
["Glorie der endlosen Jagd"] = {
1235683,
1235685,
},
["Präsenz der Domanaar"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Erschöpfung der Domanaar"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Ensemble: Gefiederte Sammlung des Erzmagiers"] = {
1235693,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Ensemble: Gefiederte Sammlung des Propheten"] = {
1235696,
},
["Energie auf 10% setzen"] = {
1235701,
},
["Anzeige laden"] = {
1235709,
},
["Teig kneten"] = {
1235710,
1235846,
1240507,
},
["Aufhören, den Teig zu kneten"] = {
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
["Das Nichts"] = {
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
["Eleganten gepolsterten Diwan sammeln"] = {
1235725,
},
["Adding Hops [DNT]"] = {
1235727,
},
["Lichtsättigung"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Vom Asteroiden gefallen"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Lichtblütenüberwucherung"] = {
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
["Prophetisches Brett des Großmeisters"] = {
1235756,
},
["Galaktischer Druck"] = {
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
["Tiefblaues Brett des Großmeisters"] = {
1235763,
},
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["Ätherischer Pylon"] = {
1235778,
1235780,
1235821,
1235835,
},
["Handvoll Hopfen hinzufügen"] = {
1235781,
1240494,
},
["Splitternder Froststachel"] = {
1235783,
1235786,
1235792,
1235795,
},
["Mit Schattenjoch versehen"] = {
1235785,
1250729,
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
["Plasmariss"] = {
1235798,
},
["Verteidigungsring"] = {
1235799,
},
["Arkane Vitalität"] = {
1235801,
1235804,
},
["Königliches Brett des Großmeisters"] = {
1235803,
},
["Rauchiges Brett des Großmeisters"] = {
1235806,
},
["Lichtverbrannte Erde"] = {
1235814,
1235828,
},
["Groteskes Streitross der Verlassenen"] = {
1235817,
},
["Streitross der heulenden Banshee"] = {
1235819,
},
["Verwunschener Renner"] = {
1235820,
},
["Add Load Need [DNT]"] = {
1235824,
},
["Rune der Verwandlung"] = {
1235825,
1235830,
},
["Geschwader befehligen"] = {
1235843,
1237036,
1237081,
1252613,
1260745,
1261393,
1261395,
},
["Kneten"] = {
1235845,
1240514,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Fackel der Ödnisbewohner"] = {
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
["Salz hinzufügen"] = {
1235857,
1240505,
},
["Teig backen"] = {
1235860,
1240504,
},
["Verteidigung platzieren"] = {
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
["Topf umrühren"] = {
1235866,
1235867,
1240525,
1240529,
},
["Mit Umrühren aufhören"] = {
1235868,
1240535,
},
["Triefendes Chaos"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Gegen den Uhrzeigersinn rühren"] = {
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
["Im Uhrzeigersinn rühren"] = {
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
["Lichtbarrikade"] = {
1235968,
1244096,
},
["Rachsüchtige Leerenbarriere"] = {
1235973,
},
["Korbhund"] = {
1235978,
},
["Bildwackeleffekte (alle innerhalb von 40 Metern)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["Vertrag: Der Bund von K'aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Brust - Zeichen von Nalorakk"] = {
1236054,
},
["Helm - Lebensraubzauber"] = {
1236055,
},
["Helm - Ermächtigter Lebensraubzauber"] = {
1236056,
},
["Stiefel - Gewandtheit des Luchses"] = {
1236057,
},
["Ring - Amanimeisterschaft"] = {
1236058,
},
["Ring - Augen des Adlers"] = {
1236059,
},
["Ring - Zul'jins Meisterschaft"] = {
1236060,
},
["Schultern - Flug des Adlers"] = {
1236061,
},
["Schultern - Akil'zons Schnelligkeit"] = {
1236062,
},
["Werkzeug - Amaniwahrnehmung"] = {
1236063,
},
["Werkzeug - Amanieinfallsreichtum"] = {
1236064,
},
["Waffe - Halazzis Stärke"] = {
1236065,
},
["Waffe - Jan'alais Präzision"] = {
1236066,
},
["Waffe - Berserkerwut"] = {
1236067,
},
["Brust - Zeichen des Wurzelhüters"] = {
1236068,
},
["Brust - Zeichen der Weltenseele"] = {
1236069,
},
["Helm - Segen der Geschwindigkeit"] = {
1236070,
},
["Helm - Ermächtigter Segen der Geschwindigkeit"] = {
1236071,
},
["Stiefel - Shaladrassils Wurzeln"] = {
1236072,
},
["Ring - Zorn der Natur"] = {
1236073,
},
["Ring - Furor der Natur"] = {
1236074,
},
["Schultern - Anmut der Natur"] = {
1236075,
},
["Schultern - Amirdrassils Anmut"] = {
1236076,
},
["Werkzeug - Haranirfinesse"] = {
1236077,
},
["Werkzeug - Mehrfachherstellung der Haranir"] = {
1236078,
},
["Waffe - Weltenseelenwiege"] = {
1236079,
},
["Waffe - Weltenseelenaegis"] = {
1236080,
},
["Waffe - Weltenseelenhartnäckigkeit"] = {
1236081,
},
["Brust - Mal des Magisters"] = {
1236082,
},
["Helm - Rune der Vermeidung"] = {
1236083,
},
["Helm - Ermächtigte Rune der Vermeidung"] = {
1236084,
},
["Stiefel - Jagd des Weltenwanderers"] = {
1236085,
},
["Ring - Thalassisches Tempo"] = {
1236086,
},
["Ring - Thalassische Vielseitigkeit"] = {
1236087,
},
["Ring - Inbrunst von Silbermond"] = {
1236088,
},
["Ring - Hartnäckigkeit von Silbermond"] = {
1236089,
},
["Schultern - Thalassische Erholung"] = {
1236090,
},
["Schultern - Heilung von Silbermond"] = {
1236091,
},
["Werkzeug - Gewandtheit der Sin'dorei"] = {
1236092,
},
["Werkzeug - Genialität der Ren'dorei"] = {
1236093,
},
["Waffe - Flammen der Sin'dorei"] = {
1236094,
},
["Waffe - Scharfsinn der Ren'dorei"] = {
1236095,
},
["Verteidigungen platzieren"] = {
1236096,
1236113,
1236114,
1236117,
},
["Waffe - Arkane Meisterschaft"] = {
1236097,
},
["Illusorische Verzierung: Blühendes Licht"] = {
1236098,
1236743,
1291455,
1291459,
},
["Illusorische Verzierung: Umarmung der Natur"] = {
1236099,
1236744,
1291464,
1291466,
},
["Illusorische Verzierung: Leerenberührt"] = {
1236100,
1236745,
1291460,
1291465,
},
["Geladene Blitze"] = {
1236108,
1236109,
1236110,
1241244,
},
["Kauterisierende Blitze"] = {
1236115,
1236118,
1236122,
1241245,
},
["Schild auslaugen"] = {
1237842,
1251306,
1254246,
},
["[DNT] - Destroy Item & remove auras - Soup Bag"] = {
1236120,
1236293,
1240531,
1240532,
},
["Kritische Kette"] = {
1236123,
1236142,
1236272,
1241246,
},
["Funkenexplosion"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Sanktuariosprachen"] = {
1236133,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Samen übergeben"] = {
1236180,
},
["Rune der Sprengkraft"] = {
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
["Galaktischer Flug"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Alleria Windläufer"] = {
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["Arkanoabwehr"] = {
1236228,
1236229,
},
["Geringe Zeitkrümmung"] = {
1236231,
1260277,
},
["Dünenbrechersprung"] = {
1236244,
1236247,
1236251,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Rechteckigen eleganten Tisch sammeln"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
1236992,
},
["Vorpalspalten"] = {
1236256,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Shaohaos Weisenschlange"] = {
1236262,
},
["Schlittern und schlottern"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Zorn des Blizzards"] = {
1236289,
1236323,
},
["Suppe fallenlassen"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Ensemble: Gewand des Aschenwindschmugglers"] = {
1236309,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Rune der Stasis"] = {
1236322,
1236575,
},
["Kanalisiert Nalorakks Macht"] = {
1236325,
},
["Nächstes Abenteuer anzeigen"] = {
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
["Angriffsvorbereitung"] = {
1236342,
},
["Hafendetektivhaken"] = {
1236346,
},
["Segen von Nalorakk"] = {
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
["Verbündeten erneuern"] = {
1236386,
},
["Barrierenschutz"] = {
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
["Freudenzauber - Haranir"] = {
1236464,
},
["Runenverzierte glänzende Kupferrute"] = {
1236486,
},
["Runenverzierte brillante Silberrute"] = {
1236487,
},
["Runenverzierte funkelnde Thoriumrute"] = {
1236488,
},
["Stab des thalassischen Spruchwirkers"] = {
1236489,
},
["Großer Fokus des Magisters"] = {
1236490,
},
["Thalassisches Phönixöl"] = {
1236491,
1237006,
1237008,
},
["Öl der Morgendämmerung"] = {
1236492,
1237001,
1237002,
1237014,
1237016,
},
["Schärfezauber des Schmugglers"] = {
1236493,
1237003,
1237004,
1237009,
1237010,
1237012,
1237013,
},
["Kosmischer Atem"] = {
1236497,
1236548,
1251624,
},
["Sturmarionzitadelle"] = {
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
["Eleganten Mandelholztisch sammeln"] = {
1236505,
},
["Hafendetektivhaken 2"] = {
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
["Teufelserkennung"] = {
1236550,
1238072,
},
["In Leere gehüllt"] = {
1236551,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Teufelssinne"] = {
1236553,
},
["[DNT] Ping Weak Spot"] = {
1236554,
},
["Komische Leerenauflösung in + schwupps"] = {
1236555,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Grizzlerfell"] = {
1236564,
},
["Geschärfte Reißzähne"] = {
1236566,
1264774,
1264775,
},
["Hold Anim"] = {
1236569,
},
["Arkanes Bollwerk"] = {
1236572,
1260783,
1293661,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Einfacher Verjüngungstrank"] = {
1236590,
},
["Kleine Kammer 1 beschwören"] = {
1236595,
1236596,
},
["Arkane Wiederherstellung"] = {
1236600,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Von der Leere verschlungen"] = {
1236610,
},
["Bücher tragen"] = {
1236611,
},
["Silber und Leere"] = {
1236612,
1236621,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["Mini-B3U13RÄUB-R"] = {
1236623,
1236625,
},
["Arkanes Schwinden"] = {
1236627,
},
["Kürbisse werfen"] = {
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
["Gabe von Elune"] = {
1236644,
1249464,
},
["Relikt der Befreiung"] = {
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
["Blutdornwurzeln"] = {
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
["Ensemble: Gewand des Blutsegelschmugglers"] = {
1236651,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Den Riss einreißen"] = {
1236657,
},
["Ensemble: Schaurige Sammlung der Banshee"] = {
1236660,
},
["Ensemble: Groteske Sammlung der Verlassenen"] = {
1236661,
},
["Ensemble: Sammlung der heulenden Banshee"] = {
1236662,
},
["Ensemble: Verwunschene Gewänder"] = {
1236663,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["Gefangen genommen"] = {
1236668,
1239676,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Ensemble: Gewand des Stillwasseranglers"] = {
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
["Leerenrekonstitution"] = {
1236692,
},
["Schattenhafte Auflösung"] = {
1236693,
1237677,
},
["Schatten stabilisiert"] = {
1236694,
},
["Zertrümmerte Teile"] = {
1236699,
},
["Ewiges Geflecht"] = {
1236703,
1236705,
1236710,
1236910,
},
["Mal des Magisters"] = {
1236707,
1236708,
},
["Dornenruferbrüllen"] = {
1236709,
1236715,
1236731,
},
["Singularitätsfragment"] = {
1236714,
1236716,
},
["Kleine Kammer 2 beschwören"] = {
1236718,
1236719,
},
["Vom Kern ermächtigt"] = {
1236720,
1266014,
1272071,
},
["Jan'alais Präzision"] = {
1236724,
1236725,
1241722,
},
["Weltenseelenhartnäckigkeit"] = {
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
["Halazzis Stärke"] = {
1236733,
1236734,
1241721,
},
["Weltenseelenwiege"] = {
1236735,
1236736,
1241724,
1242003,
},
["Weltenseelenaegis"] = {
1236737,
1236738,
1241725,
1242032,
1242035,
1261443,
},
["Flammen der Sin'dorei"] = {
1236739,
1236740,
1241728,
},
["Scharfsinn der Ren'dorei"] = {
1236741,
1236742,
1241710,
},
["Tiefgrünes Stampfen"] = {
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
["Arkangeysir"] = {
1236770,
1236774,
1236778,
1236779,
1236780,
1236782,
},
["Innere Flamme"] = {
1236776,
1242745,
1242747,
},
["Gehauen"] = {
1236781,
},
["Brüchiger Nexus"] = {
1236784,
},
["Leerenerfüllter Nexus"] = {
1236785,
},
["Leerenkugeleruption"] = {
1236788,
},
["Unauffällig verhalten"] = {
1236796,
1236797,
1236798,
},
["Macht der Domanaar"] = {
1236804,
},
["Genialität der Domanaar"] = {
1236805,
},
["Gunst der Dryade"] = {
1236807,
1236851,
1236853,
1252024,
},
["Macht absorbieren"] = {
1236811,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Aufgeladener Energiekern"] = {
1236824,
},
["Ensemble: Seglertracht der goldenen Flotte"] = {
1236826,
},
["Zum Sprung bereitmachen"] = {
1236829,
},
["Springt!"] = {
1236831,
1238951,
1239382,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Erschöpfter Kern"] = {
1236835,
1237766,
1259146,
1259147,
},
["Dateninformationssicherungsbehältnisspeicherkarte"] = {
1236836,
},
["Geübter Stoß"] = {
1236849,
},
["Orcischen Zaun sammeln"] = {
1236854,
},
["Architektentisch von Frostwall sammeln"] = {
1236855,
},
["Planungstisch des orcischen Kriegsherren sammeln"] = {
1236856,
},
["Werkbank des Kriegshymnenklans sammeln"] = {
1236857,
},
["Orcisches gebändertes Fass sammeln"] = {
1236858,
},
["Weinfass sammeln"] = {
1236859,
},
["Transportkiste aus Holz sammeln"] = {
1236860,
},
["Rennerspielzeug eines Kindes sammeln"] = {
1236861,
},
["Hocker des orcischen Holzfällers sammeln"] = {
1236862,
},
["Gebänderten Hocker des Frostwolfklans sammeln"] = {
1236863,
},
["Orcische Pritsche sammeln"] = {
1236864,
},
["Grillpfanne des Kochs von Zuldazar sammeln"] = {
1236866,
},
["Wandregal der Zandalari sammeln"] = {
1236867,
},
["Ensemble: Kleidung vom Händler des Zocalos"] = {
1236868,
},
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["Streicheln...?"] = {
1236883,
},
["Vantusrune: Manaschmiede Omega"] = {
1236886,
1236887,
1236888,
1236889,
1236890,
1236891,
1236908,
},
["Vantusrune: Plexuswache"] = {
1236892,
1236900,
},
["Vantusrune: Loom'ithar"] = {
1236893,
1236901,
},
["Vantusrune: Seelenbinderin Naazindhri"] = {
1236894,
1236902,
},
["Vantusrune: Schmiedeweber Araz"] = {
1236895,
1236903,
},
["Vantusrune: Die Seelenjäger"] = {
1236896,
1236904,
},
["Vantusrune: Fraktillus"] = {
1236897,
1236905,
},
["Vantusrune: Nexuskönig Salhadaar"] = {
1236898,
1236906,
},
["Vantusrune: Dimensius der alles Verschlingende"] = {
1236899,
1236907,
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
["Entzündung der Gefallenen"] = {
1236934,
},
["Kritische Überladung"] = {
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
["Macht absorbiert"] = {
1236951,
},
["Skiff"] = {
1236952,
},
["Verzehrender Speichel"] = {
1236958,
1236959,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Heller Funke"] = {
1236974,
1236983,
},
["Verseuchter Köcher"] = {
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
["Falkenschreiterjungtier"] = {
1236986,
},
["Mondlicht sammeln"] = {
1236989,
},
["Mondlichtdurchdringung"] = {
1236990,
},
["Ermächtigte Seele"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Schutz der Morgendämmerung"] = {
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
["Gefäß des heulenden Ossuariums sammeln"] = {
1237022,
},
["Gaunahs mystische Polterurne sammeln"] = {
1237023,
},
["Vergessene Urne der Amani sammeln"] = {
1237024,
},
["Zerschlagene Ritualurne der Amani sammeln"] = {
1237025,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["Geläuterte Trollurne sammeln"] = {
1237028,
},
["Beschädigte Graburne der Amani sammeln"] = {
1237029,
},
["Zerstörte Ritualurne der Amani sammeln"] = {
1237030,
},
["Zertrümmerte Ritualurne der Amani sammeln"] = {
1237031,
},
["Leerenpirscherstich"] = {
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
["Gewaltinfusion"] = {
1237044,
1239595,
1239597,
},
["Befehl der Domanaar"] = {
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
["Lichtwutraserei"] = {
1237073,
1237075,
1263420,
},
["Ätherische Ermächtigung"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Rückstoßender Schutz"] = {
1237085,
},
["Lichtholzwaffe tragen"] = {
1237087,
1263750,
},
["Nullblickwoge"] = {
1237088,
1237226,
},
["Blutrünstiger Blick"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["Zerschmetternde Schritte"] = {
1237093,
},
["Phasenenergie"] = {
1237094,
1237095,
1237096,
1238017,
},
["Weltseelenverzehrung"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Entfesselte Detonation"] = {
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
["Teleport: Biokuppel Al'dani"] = {
1237124,
},
["Bärengötze"] = {
1237132,
1237133,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Vorpal-Überladung"] = {
1237137,
1237140,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Schlüsselsteinkarte festlegen: Biokuppel Al'dani"] = {
1237145,
},
["Strahlungsring"] = {
1237146,
1237160,
},
["Leere entziehen"] = {
1237153,
1265999,
1266000,
},
["Tribut der Leere"] = {
1237157,
1263342,
},
["Ausbrechender Fanatismus"] = {
1237158,
},
["Risssimulakrum"] = {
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
["Bärengötze aktivieren"] = {
1237170,
},
["Zersplitterte Schicksale"] = {
1237186,
},
["Zersplittertes Schicksal"] = {
1237188,
},
["Überwältigender Durst"] = {
1237193,
},
["Übersprießen"] = {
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
["Pfad der Biokuppel"] = {
1237215,
},
["Langsam gepilzt"] = {
1237219,
},
["Stechender Sandsturm"] = {
1237220,
1237224,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Flusswiederherstellung"] = {
1237225,
},
["Flink gepilzt"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Funkelnd gepilzt"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Klein gepilzt"] = {
1237237,
},
["Drakonische Inspiration"] = {
1237241,
},
["Strömende Kraft"] = {
1237246,
},
["Suche in allen Welten"] = {
1237247,
},
["Leerenbombardement"] = {
1237253,
1254853,
1254854,
1254858,
1255176,
1299891,
},
["Hemmender Wurf"] = {
1237256,
},
["Ätzende Pfütze"] = {
1237257,
1237258,
},
["Zone ermächtigen"] = {
1237259,
},
["Ungebundener Rückzug"] = {
1237261,
1237288,
},
["Totem der Strömung"] = {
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
["Temporalzyklus"] = {
1237269,
},
["Hortweben"] = {
1237272,
1237285,
1237286,
1237307,
1237309,
1237310,
1237339,
1237903,
},
["Koronaler Auswurf"] = {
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
["Macht leihen"] = {
1237293,
1237294,
1237298,
1237299,
},
["Gammaexplosion"] = {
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
["Schlüsselsteinaffix hinzufügen: Sande der Zeit"] = {
1237331,
},
["<DNT> Stun Ultradon"] = {
1237332,
},
["Der Hunger"] = {
1237847,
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
["Haranir – Verbündetes Volk"] = {
1237342,
},
["Permanentes Totstellen (Lichtblüte, Luchs)"] = {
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
["Permanentes Totstellen (Lichtblüte, Drachenfalke)"] = {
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
["Überwachen"] = {
1237368,
1261696,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["Pilze erscheinen lassen"] = {
1237371,
},
["Fuchsjunges von K'aresh - Orange"] = {
1237372,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Veridianischer Dornschweif"] = {
1237377,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["Rauflustiger Dornschweif"] = {
1237379,
},
["Arkanokonstruktbeschuss"] = {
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
["Deflektoren des Gassenläufers"] = {
1237486,
},
["Versicherung des Gassenläufers"] = {
1237487,
},
["Flinker Handschutz des Gassenläufers"] = {
1237488,
},
["Hexgewobener Strang"] = {
1237489,
},
["Lederstiefel des thalassischen Wettkämpfers"] = {
1237490,
},
["Lederbrustharnisch des thalassischen Wettkämpfers"] = {
1237491,
},
["Lederhandschuhe des thalassischen Wettkämpfers"] = {
1237492,
},
["Ledermaske des thalassischen Wettkämpfers"] = {
1237493,
},
["Lederbeinkleider des thalassischen Wettkämpfers"] = {
1237494,
},
["Lederschulterpolster des thalassischen Wettkämpfers"] = {
1237495,
},
["Ledergürtel des thalassischen Wettkämpfers"] = {
1237496,
},
["Ledergelenkbänder des thalassischen Wettkämpfers"] = {
1237497,
},
["Wurzelwickel des Weltenbaums"] = {
1237498,
},
["Ledertunika des Schmugglers"] = {
1237499,
},
["Lederfußpolster des Schmugglers"] = {
1237500,
},
["Verstärkte Handschuhe des Schmugglers"] = {
1237501,
},
["Verstärkte Kapuze des Schmugglers"] = {
1237502,
},
["Verstärkte Hose des Schmugglers"] = {
1237503,
},
["Verstärkter Schulterschutz des Schmugglers"] = {
1237504,
},
["Verstärkte Bindung des Schmugglers"] = {
1237505,
},
["Lederarmbänder des Schmugglers"] = {
1237506,
},
["Jacke des Silbermondagenten"] = {
1237507,
},
["Schleichschuhe des Silbermondagenten"] = {
1237508,
},
["Handlappen des Silbermondagenten"] = {
1237509,
},
["Bedeckung des Silbermondagenten"] = {
1237510,
},
["Gamaschen des Silbermondagenten"] = {
1237511,
},
["Mantelung des Silbermondagenten"] = {
1237512,
},
["Werkzeuggürtel des Silbermondagenten"] = {
1237513,
},
["Deflektoren des Silbermondagenten"] = {
1237514,
},
["Handschutz des Waldläufergenerals"] = {
1237515,
},
["Bänder des Axtschleuderers"] = {
1237516,
},
["Stammplatte des Weltenwächters"] = {
1237517,
},
["Wurzelpantoffeln des Weltenwächters"] = {
1237518,
},
["Rindenschnalle des Weltenwächters"] = {
1237519,
},
["Kettentunika des thalassischen Wettkämpfers"] = {
1237520,
},
["Kettenstampfer des thalassischen Wettkämpfers"] = {
1237521,
},
["Kettenhandschutz des thalassischen Wettkämpfers"] = {
1237522,
},
["Kettengugel des thalassischen Wettkämpfers"] = {
1237523,
},
["Kettengamaschen des thalassischen Wettkämpfers"] = {
1237524,
},
["Kettenschulterklappen des thalassischen Wettkämpfers"] = {
1237525,
},
["Kettengurt des thalassischen Wettkämpfers"] = {
1237526,
},
["Kettenmanschetten des thalassischen Wettkämpfers"] = {
1237527,
},
["Schuppenweste des Spähers"] = {
1237528,
},
["Schuppenstiefel des Spähers"] = {
1237529,
},
["Polierte Stulpen des Spähers"] = {
1237530,
},
["Polierte Schädelkappe des Spähers"] = {
1237531,
},
["Polierte Beinschützer des Spähers"] = {
1237532,
},
["Polierte Schiftung des Spähers"] = {
1237533,
},
["Poliertes Wickeltuch des Spähers"] = {
1237534,
},
["Schuppenarmschienen des Spähers"] = {
1237535,
},
["Späherweste des Weltenwanderers"] = {
1237536,
},
["Messerkrallen des Weltenwanderers"] = {
1237537,
},
["Geschärfte Klauen des Weltenwanderers"] = {
1237538,
},
["Unerschütterliches Antlitz des Weltenwanderers"] = {
1237539,
},
["Verstärkte Hüftplatten des Weltenwanderers"] = {
1237540,
},
["Prachtvolle Schwingen des Weltenwanderers"] = {
1237541,
},
["Trophäengürtel des Weltenwanderers"] = {
1237542,
},
["Plattenarmschienen des Weltenwanderers"] = {
1237543,
},
["Rüstungsset des Waldjägers"] = {
1237544,
},
["Rüstungsset des Blutritters"] = {
1237545,
},
["Rüstungsset des thalassischen Spähers"] = {
1237546,
},
["Leerenberührte Trommeln"] = {
1237547,
1243972,
},
["Mütze des Chemikers"] = {
1237548,
},
["Alchemistenhut der Sin'dorei"] = {
1237549,
},
["Mischkappe des thalassischen Alchemisten"] = {
1237550,
},
["Schürze des Schmiedelehrlings"] = {
1237551,
},
["Schmiedemeisterbedeckung der Sin'dorei"] = {
1237552,
},
["Ornat des thalassischen Eisenbändigers"] = {
1237553,
},
["Handschützer des Tüftlers"] = {
1237554,
},
["Ingenieurhandschuhe der Sin'dorei"] = {
1237555,
},
["Stulpen des thalassischen Schrottmeisters"] = {
1237556,
},
["Säckchen des Immersangbotanisten"] = {
1237557,
},
["Kräuterkundigenrucksack der Sin'dorei"] = {
1237558,
},
["Wiege des thalassischen Kräuterhüters"] = {
1237559,
},
["Schürze des Juwelenschmiedlehrlings"] = {
1237560,
},
["Juweliersbedeckung der Sin'dorei"] = {
1237561,
},
["Große Bedeckung des thalassischen Edelsteinformers"] = {
1237562,
},
["Bedeckung des Balgarbeiters"] = {
1237563,
},
["Lederformerkittel der Sin'dorei"] = {
1237564,
},
["Ornat des thalassischen Balgformers"] = {
1237565,
},
["Rucksack des Kürschners"] = {
1237566,
},
["Jägertasche der Sin'dorei"] = {
1237567,
},
["Arbeitstasche des thalassischen Wildsuchers"] = {
1237568,
},
["Kappe des Kürschners"] = {
1237569,
},
["Kopfbedeckung des Immersangjägers"] = {
1237570,
},
["Lieber auf Nummer sicher gehen"] = {
1237851,
},
["Schreitermütze des thalassischen Wildsuchers"] = {
1237571,
},
["Schuppengewebter Balg"] = {
1237572,
},
["Erfüllter schuppengewebter Balg"] = {
1237573,
},
["Rüstungsbänder der Sin'dorei"] = {
1237574,
},
["Silbermondwaffenwickel"] = {
1237575,
},
["Gesegnetes Schuppentieramulett"] = {
1237577,
1244243,
1259060,
},
["Ursporenbindung"] = {
1237578,
1244276,
1259124,
1259127,
},
["Verschlingende Bänder"] = {
1237579,
1244238,
1259213,
1259216,
1259229,
},
["Schutz der Shul'ka"] = {
1237583,
1237587,
},
["Ätherischer Sieg"] = {
1237584,
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["Schleier der Leere"] = {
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
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Realitätsgebunden"] = {
1237610,
1237620,
},
["Schutz der Palisade"] = {
1237611,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Mal des Waldläuferhauptmanns"] = {
1237614,
1237623,
1237625,
1259856,
1259861,
1259863,
1260010,
1260100,
},
["Überquellende Leere"] = {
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
["Kohle von Jan'alai"] = {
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
["Monderleuchteter Nachtsäbler"] = {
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
["Zum Düsterbrunnen teleportieren"] = {
1237675,
},
["Stabilen Wandständer sammeln"] = {
1237678,
},
["Stabilen Kamin sammeln"] = {
1237679,
},
["Rustikalen Hocker sammeln"] = {
1237680,
},
["Eisenkettenkronleuchter sammeln"] = {
1237681,
},
["Eisenverstärkte Tür sammeln"] = {
1237682,
},
["Hauerbewehrten Pavillon sammeln"] = {
1237683,
},
["Nachtgeborenenkamin sammeln"] = {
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
["Sonnenuhr aus Silbermond sammeln"] = {
1237693,
},
["Massenauswurf"] = {
1237694,
},
["Sternenstaubnova"] = {
1237695,
},
["Trümmerfeld"] = {
1237696,
},
["Entropischer Zorn"] = {
1237697,
1237698,
1237699,
1237700,
},
["Ebenweiße Wutmähne"] = {
1237703,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Verdrehter Kreuzzug"] = {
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
["Silberschlagquerschläger"] = {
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
["Überladenes Mana"] = {
1237718,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Verbünden!"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Velaryns Seele"] = {
1237735,
1237743,
1237750,
},
["Sühne der Palisade"] = {
1237736,
},
["Nullrisse"] = {
1237737,
},
["Auftauchen aus dem Wirbelnden Nether"] = {
1237738,
},
["Von Mana verschlungen"] = {
1237739,
1237740,
1237753,
1238243,
},
["Echos von Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Belagerungsturm"] = {
1237746,
},
["Adarus' Seele"] = {
1237754,
1237765,
1237767,
},
["Ilyssas Seele"] = {
1237756,
1237758,
1237760,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Wiederhallende Herbeirufung"] = {
1237769,
1237770,
1238867,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Schwerer Zug"] = {
1237772,
},
["Luchsraserei"] = {
1237774,
},
["Band der Zerschmetterten Seele"] = {
1237777,
},
["Orcischen Zeichentisch des Schreibers sammeln"] = {
1237782,
},
["Kleines lila Sitzkissen aus Suramar sammeln"] = {
1237783,
},
["Runden Teppich aus Gilneas sammeln"] = {
1237784,
},
["Malerkissen aus Silbermond sammeln"] = {
1237785,
},
["Kleines Sitzkissen aus Silbermond sammeln"] = {
1237786,
},
["Dreieckiges Sitzkissen aus Silbermond sammeln"] = {
1237788,
},
["Rundes Sitzkissen aus Silbermond sammeln"] = {
1237789,
},
["Kissenrolle aus Silbermond sammeln"] = {
1237790,
},
["Nach links gebundene Ledervorhänge sammeln"] = {
1237791,
},
["Geschlossene Ledervorhänge sammeln"] = {
1237792,
},
["Ledernen Querbehang sammeln"] = {
1237793,
},
["Zurückgebundene volkstümliche Vorhänge sammeln"] = {
1237794,
},
["Geschlossene volkstümliche Vorhänge sammeln"] = {
1237795,
},
["Robusten volkstümlichen Querbehang sammeln"] = {
1237796,
},
["Erholsame Holzbank sammeln"] = {
1237797,
},
["Lichterfüllten Brunnen sammeln"] = {
1237798,
},
["Winzige Schickimicki-Goblinlichterkette sammeln"] = {
1237799,
},
["Kleine Schickimicki-Goblinlichterkette sammeln"] = {
1237800,
},
["Herabhängende Schickimicki-Goblinlichterkette sammeln"] = {
1237801,
},
["Sehr lange Schickimicki-Goblinlichterkette sammeln"] = {
1237802,
},
["Lange Schickimicki-Goblinlichterkette sammeln"] = {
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
["Türkises Sitzkissen aus Suramar sammeln"] = {
1237809,
},
["Lila Sitzkissen aus Suramar sammeln"] = {
1237810,
},
["Kleines rotes Sitzkissen aus Suramar sammeln"] = {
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
["Anziehungspunkt zeigen"] = {
1237852,
},
["Erdbrecherschlag"] = {
1237855,
1237856,
},
["Umarmung der gesplitterten Seele"] = {
1237859,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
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
["Entfernte Überladung"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Eingraben..."] = {
1237884,
},
["Dornenblüte"] = {
1237885,
1238467,
1238474,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Schleierzerreißendes Brüllen"] = {
1237893,
1238078,
1238079,
},
["Händlerwagen aus Surwich sammeln"] = {
1237895,
},
["Kissen des Priesters von Sethraliss sammeln"] = {
1237896,
},
["Nackenrolle der Sethrak sammeln"] = {
1237897,
},
["Runden elfischen Tisch sammeln"] = {
1237898,
},
["Eleganten Wandbehang sammeln"] = {
1237899,
},
["Elfisches Blumenfenster sammeln"] = {
1237900,
},
["Majestätischen Lichtholztisch sammeln"] = {
1237901,
},
["Kiste der Amani tragen"] = {
1237908,
},
["Beschworenes Spiegelbild umkehren"] = {
1237909,
},
["Hinter feindlichen Linien"] = {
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
["Astraler Brannmorpher"] = {
1237944,
1237975,
1237983,
1237984,
},
["Brann-Bronzebart-Kostüm"] = {
1237945,
},
["Ensemble: Glutwindornat"] = {
1237957,
},
["Ensemble: Rüstung des Zeitpirschers"] = {
1237958,
},
["Ensemble: Rüstung der Lebensbinderin"] = {
1237959,
},
["Ensemble: Hirschhauptrüstung"] = {
1237960,
},
["Ensemble: Folterrüstung"] = {
1237961,
},
["Ensemble: Grimmgeschmiedete Rüstung"] = {
1237962,
},
["Wurzelkrabbenköder"] = {
1237963,
},
["Ensemble: Klingenbesetzte Schlachtrüstung des Scharfrichters"] = {
1237966,
},
["Ensemble: Höllenfeuergewandung"] = {
1237967,
},
["Ensemble: Flammenpeitschenrüstung"] = {
1237968,
},
["Ensemble: Rüstung des Schattenschlachters"] = {
1237969,
},
["Ensemble: Gewänder der sengenden Strahlung"] = {
1237970,
},
["Ensemble: Rüstung des Blutverteidigers"] = {
1237972,
},
["Ensemble: Todesberührte Schlachtrüstung"] = {
1237973,
},
["Temporal geladen"] = {
1237978,
},
["Blumen erscheinen lassen"] = {
1237981,
},
["Brannmorpht"] = {
1237986,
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
["Stärkender Heiltrank"] = {
1238009,
1238010,
},
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Zauberklingensengen"] = {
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
["Risswahn"] = {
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
["Auf frischer Tat ertappt"] = {
1238027,
},
["Wieder dabei!"] = {
1238028,
},
["Haltet durch!"] = {
1238034,
},
["Werde es... nicht schaffen..."] = {
1238035,
},
["Ich krieg hin, was Euch belastet."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["He! Seid vorsichtig."] = {
1238038,
},
["Steht da nicht so rum!"] = {
1238040,
},
["Ionisierender Schlag"] = {
1238042,
},
["Gabe von Aln"] = {
1238045,
},
["Etwas knapp für meinen Geschmack!"] = {
1238046,
},
["Zeit, alles zu geben!"] = {
1238048,
},
["Der alte Brann deckt Euch den Rücken!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Zorn der Mutter"] = {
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
["Wächter abgelenkt"] = {
1238055,
},
["Ritual der Trennung"] = {
1238056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Sporenstacheln"] = {
1238084,
1238085,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Wilder Stampfer"] = {
1238091,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Bestialisch"] = {
1238100,
},
["Versammelnd"] = {
1238101,
},
["Fallensteller"] = {
1238102,
},
["Reich"] = {
1238103,
},
["Objekt werfen"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Energiespule"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Lichtblütenbestäubung"] = {
1238158,
},
["Kopf der Brutmutter sammeln"] = {
1238162,
},
["Pyromeisterschaft"] = {
1238171,
1238187,
},
["Pollenwoge"] = {
1238173,
},
["Sammel-/Beute-Ereignis"] = {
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
["Durchbohrende Erde"] = {
1238189,
1238231,
},
["Verzweifeltes Erblühen"] = {
1238190,
1238200,
1238203,
1255420,
},
["Flüchtiger Riss"] = {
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
["Der Tieferforscher im Inneren"] = {
1238213,
},
["Arkandorfässer tragen"] = {
1238227,
},
["Saatschuss"] = {
1238232,
},
["Verfluchend"] = {
1238241,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Zul'jarra beschwören"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["Der Morgenbrunnen"] = {
1238254,
1242592,
},
["Wirbelnder Geist"] = {
1238255,
1320845,
},
["Echo von Xal'atath, Klinge des Schwarzen Imperiums"] = {
1238260,
},
["Dornklauensprung"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Ansteigende Kraft"] = {
1238266,
},
["Schreckensscheusalling"] = {
1238270,
},
["Neutraler Beobachter"] = {
1238271,
},
["Penumbraschrecken"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Beobachter, Baby (Blau) - kein Symbol"] = {
1238274,
},
["Hüter Gaz'kreth Jr."] = {
1238275,
},
["Weisheit der Ahnen"] = {
1238279,
},
["Runenverzierte Waffe"] = {
1238281,
1238673,
},
["Xanthous Sogmilbe"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Türkisfarbene Sogmilbe"] = {
1238284,
},
["Schnelles Ende"] = {
1238286,
},
["Leere Schüssel tragen"] = {
1238288,
1249993,
},
["Tödliche Absicht"] = {
1238295,
},
["Gehässiger Zollwandler"] = {
1238328,
},
["Wurm, kosmisch - Kleintier (Rot)"] = {
1238329,
},
["Palek'ti, der Schlund des Nichts"] = {
1238330,
},
["Schimmernder Zollwandler"] = {
1238331,
},
["Anmutiges kosmisches Rochenjunges"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Wissbegieriges kosmisches Rochenjunges"] = {
1238335,
},
["Dämmerungsdieb"] = {
1238336,
},
["Herr Langbein"] = {
1238337,
},
["Heka'Tarnos, Säer von Zwietracht"] = {
1238338,
},
["Bücherregal aus Val'sharah sammeln"] = {
1238339,
},
["Kleines Bücherregal aus Val'sharah sammeln"] = {
1238340,
},
["Kupferfarbener Schoßkäfer"] = {
1238341,
},
["Tisch des Kaldoreikoches sammeln"] = {
1238342,
},
["Waschbecken der Kaldorei sammeln"] = {
1238343,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["Zocalogetränke sammeln"] = {
1238345,
},
["Himmelblauer Schoßkäfer"] = {
1238346,
},
["Rundes gestepptes Kissen sammeln"] = {
1238347,
},
["Gesteppte Kissenrolle sammeln"] = {
1238348,
},
["Eisenbeschlagenes Holzfenster sammeln"] = {
1238349,
},
["Reizendes Sitzkissen sammeln"] = {
1238350,
},
["Kariertes reizendes Sitzkissen sammeln"] = {
1238351,
},
["Donnertotembrennofen sammeln"] = {
1238352,
},
["Seebärenkamin sammeln"] = {
1238353,
},
["Aufgerollte Schriftrolle sammeln"] = {
1238355,
},
["Fassbräufuror"] = {
1238362,
},
["Gemälde \"Aspekte in den Wolken\" sammeln"] = {
1238364,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["Lichtschlundstrahlen"] = {
1238368,
1238463,
},
["Gemälde \"Wasserfallheim\" sammeln"] = {
1238371,
},
["Kleines Bücherregal aus Silbermond sammeln"] = {
1238372,
},
["Vitrine der Sin'dorei sammeln"] = {
1238374,
1285933,
},
["Bücherregal der Bibliothek von Silbermond sammeln"] = {
1238375,
},
["Kandelaber der Blutelfen sammeln"] = {
1238377,
},
["Holzstuhl aus Silbermond sammeln"] = {
1238378,
},
["Vorratstruhe der Archäologischen Akademie sammeln"] = {
1238379,
},
["Rechteckigen Teppich der Sin'dorei sammeln"] = {
1238380,
},
["Langen Teppich der Sin'dorei sammeln"] = {
1238381,
},
["Runden Teppich der Sin'dorei sammeln"] = {
1238382,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["Runden Tisch aus Silbermond sammeln"] = {
1238385,
},
["Langen Tisch aus Silbermond sammeln"] = {
1238388,
},
["Nachbildung einer Maulwurfmaschine der Dunkeleisenzwerge sammeln"] = {
1238389,
},
["Winterhauchbaum sammeln"] = {
1238390,
},
["Gesammelte Schriften der Arathi sammeln"] = {
1238391,
},
["Juwelenbesetzten Kelch des Ratsvorstehers sammeln"] = {
1238393,
},
["Literatur von Dornogal sammeln"] = {
1238394,
},
["Literatur von Taelloch sammeln"] = {
1238395,
},
["Literatur von Gundargaz sammeln"] = {
1238396,
},
["Wilde violette Glockenblumen sammeln"] = {
1238397,
},
["Rankende violette Glockenblumen sammeln"] = {
1238398,
},
["Gebogene violette Glockenblumen sammeln"] = {
1238399,
},
["Algarische Salatpflanze sammeln"] = {
1238400,
},
["G.L.Ü.C.K.-Automat des Garbagio sammeln"] = {
1238401,
},
["Raketenunangetriebene Rakete sammeln"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Sitzsack aus Lorenhall sammeln"] = {
1238404,
},
["Gemütliches Vierrohrbett sammeln"] = {
1238405,
},
["Bücherregal aus Lorenhall sammeln"] = {
1238406,
},
["\"Eleganten\" Rasenflamingo sammeln"] = {
1238407,
},
["Rostige Flickenwanne sammeln"] = {
1238408,
},
["Verstärkten Goblinschirm sammeln"] = {
1238409,
},
["Wandregal aus Lorenhall sammeln"] = {
1238410,
},
["Rostende Schraubbank sammeln"] = {
1238411,
},
["Federgetriebenen Stuhl aus Lorenhall sammeln"] = {
1238412,
},
["Runden Tisch aus Lorenhall sammeln"] = {
1238413,
},
["Müllfeuerfass sammeln"] = {
1238414,
},
["Schickimicki-Goblinlichterkette zur Haustruhe hinzufügen"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Zaun aus Lorenhall sammeln"] = {
1238417,
},
["Zaunpfahl aus Lorenhall sammeln"] = {
1238418,
},
["Sehr zuverlässigen Laternenmast aus Lorenhall sammeln"] = {
1238419,
},
["Rostiges Vorratsfass sammeln"] = {
1238420,
},
["Rostige Vorratstruhe sammeln"] = {
1238422,
},
["Schredderradtruhe sammeln"] = {
1238423,
},
["Raketengetriebenen Brunnen sammeln"] = {
1238424,
},
["Marktbude aus Lorenhall sammeln"] = {
1238425,
},
["Sammelsurium des Kahetiräubers sammeln"] = {
1238426,
},
["Kriechenden Eckenefeu sammeln"] = {
1238427,
},
["Kleinen Buchsbaumbusch sammeln"] = {
1238428,
},
["Kleine Ansammlung Mohnblumen sammeln"] = {
1238429,
},
["Verzauberten Kandelaber der Blutelfen sammeln"] = {
1238430,
},
["Gemälde \"Rand von Val'sharah\" sammeln"] = {
1238431,
},
["Folianten der Silbermondintrigen sammeln"] = {
1238432,
},
["Holzkasten der Schattenschmiede sammeln"] = {
1238433,
},
["Weidenkorb sammeln"] = {
1238434,
},
["Leeren Weidenkorb sammeln"] = {
1238435,
},
["Stabiles Holzbett sammeln"] = {
1238437,
},
["Schneidender Sturzflug"] = {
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
["Vernarbte Schläge"] = {
1238462,
},
["Weltstufe Heroisch"] = {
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
["Stabilen Holzsarg sammeln"] = {
1238473,
},
["Offenen Holzsarg sammeln"] = {
1238475,
},
["Hölzernen Sargdeckel sammeln"] = {
1238476,
},
["Stabile Holzinnentür sammeln"] = {
1238477,
},
["Goldhainfenster sammeln"] = {
1238478,
},
["Greifenhorst sammeln"] = {
1238479,
},
["Kleinen Obstteller sammeln"] = {
1238480,
},
["Großen Steinbrunnen sammeln"] = {
1238481,
},
["Kleinen Steinbrunnen sammeln"] = {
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
["Leeren Marktstand aus Sturmwind sammeln"] = {
1238487,
},
["Moment des Verlangens"] = {
1238488,
1238495,
},
["Stand eines Bohnenverkäufers von Sturmwind sammeln"] = {
1238489,
},
["Obst- und Gemüsestand aus Sturmwind sammeln"] = {
1238490,
},
["Stand eines Gewürzhändlers von Sturmwind sammeln"] = {
1238491,
},
["Geschenk von Gilneas sammeln"] = {
1238492,
},
["Geheimnisvolle Bücherregalwand sammeln"] = {
1238493,
},
["Reizenden Lorbeerbaum sammeln"] = {
1238494,
},
["Holztisch mit Tischläufer sammeln"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Stabilen Holztisch sammeln"] = {
1238498,
},
["Stabiles Bücherregal aus Holz sammeln"] = {
1238500,
},
["Hohes stabiles Bücherregal aus Holz sammeln"] = {
1238501,
},
["Gewebter Schutz"] = {
1238502,
},
["Offenes stabiles Zelt sammeln"] = {
1238503,
},
["Stabiles schützendes Zelt sammeln"] = {
1238504,
},
["Stabilen überdachten Wagen sammeln"] = {
1238505,
},
["Stabilen offenen Wagen sammeln"] = {
1238506,
},
["Stabilen Planwagen sammeln"] = {
1238507,
},
["Gemälde \"Schlucht bei Sonnenaufgang\" sammeln"] = {
1238508,
},
["Stabiles Holzregal sammeln"] = {
1238509,
},
["Gut gebauten Brunnen sammeln"] = {
1238510,
},
["Stabile Holzschubkarre sammeln"] = {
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
["Stabile Holzinnensäule sammeln"] = {
1238516,
},
["Schlichte Innenwand sammeln"] = {
1238517,
},
["Schlichte Innentür sammeln"] = {
1238519,
},
["Schlichte schmale Innenwand sammeln"] = {
1238520,
},
["Kommode aus Suramar sammeln"] = {
1238521,
},
["Studiertisch der Sin'dorei sammeln"] = {
1238522,
},
["Hauerbewehrten Kamin sammeln"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Deckenspinnennetz sammeln"] = {
1238525,
},
["Gewölbtes Spinnennetz sammeln"] = {
1238526,
},
["Kleines baumelndes Spinnennetz sammeln"] = {
1238527,
},
["Großes baumelndes Spinnennetz sammeln"] = {
1238528,
},
["Säulenspinnennetz sammeln"] = {
1238529,
},
["Große Hochbergtrommel sammeln"] = {
1238530,
},
["Lederzaun der Tauren sammeln"] = {
1238531,
},
["Zaunpfahl der Tauren sammeln"] = {
1238532,
},
["Suppentopf der Tauren sammeln"] = {
1238533,
},
["Getrockneten Weißwassermais sammeln"] = {
1238534,
},
["Zurückgelassenes Bücherregal sammeln"] = {
1238535,
},
["Alnstaubimmunisierung"] = {
1238538,
1239029,
1285991,
},
["Dunkelschiffslaterne sammeln"] = {
1238539,
},
["Ritualtrommel der Zandalari sammeln"] = {
1238542,
},
["Zandalariwandleuchte sammeln"] = {
1238543,
},
["Schädelfeuerlampe der Zandalari sammeln"] = {
1238544,
},
["Zaun aus Zuldazar sammeln"] = {
1238545,
},
["Zaunpfahl aus Zuldazar sammeln"] = {
1238546,
},
["Akunda den Wandteppich sammeln"] = {
1238547,
},
["Wandteppich der Zanchuli sammeln"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Bett aus Karabor sammeln"] = {
1238551,
},
["Bücherregal der Draenei sammeln"] = {
1238552,
},
["Kugelförmigen Formschnitt der Draenei sammeln"] = {
1238553,
},
["Draenische Aufbewahrungstruhe sammeln"] = {
1238556,
},
["Hängende Draenethystlampe sammeln"] = {
1238557,
},
["Dunkeleisenkohlepfanne sammeln"] = {
1238558,
},
["Expeditionszelt der Dunkeleisenzwerge sammeln"] = {
1238559,
},
["Teller des hungrigen Menschen sammeln"] = {
1238560,
},
["Büchersturm der Tirisgarde sammeln"] = {
1238561,
},
["Orcische Holzbank sammeln"] = {
1238562,
},
["Kochtopf von Draenor sammeln"] = {
1238563,
},
["Stockbett des Schwarzfelsklans sammeln"] = {
1238564,
},
["Schließkassette des Schwarzfelsklans sammeln"] = {
1238565,
},
["Wandleuchte aus Orgrimmar sammeln"] = {
1238566,
},
["Kampfemblem der Horde sammeln"] = {
1238567,
},
["Waffenständer des Schwarzfelsklans sammeln"] = {
1238568,
},
["Orcgeschmiedete Waffen sammeln"] = {
1238569,
},
["Bücherregal der Frostwölfe sammeln"] = {
1238570,
},
["Signalkohlenpfanne aus Durotar sammeln"] = {
1238571,
},
["Hängende Kohlenpfanne aus Durotar sammeln"] = {
1238573,
},
["Orcischen Zaunpfahl sammeln"] = {
1238574,
},
["Fußbank des Kriegshymnenklans sammeln"] = {
1238575,
},
["Runden Tisch des Frostwolfklans sammeln"] = {
1238576,
},
["Orcischen Gemeinschaftsherd sammeln"] = {
1238577,
},
["Axt-Dartscheibe des Frostwolfklans sammeln"] = {
1238578,
},
["Gemälde \"Der gefallene Erzmagier\" sammeln"] = {
1238579,
},
["Gemälde \"Die letzte Studie\" sammeln"] = {
1238580,
},
["Stacheliger Schild"] = {
1238581,
1238588,
},
["Gemälde \"Nacht über dem Juwelenverzierten Anwesen\" sammeln"] = {
1238582,
},
["Uralten hohen Elfenlehnstuhl sammeln"] = {
1238585,
},
["Hochbergtotem sammeln"] = {
1238586,
},
["Kohlenpfanne aus Donnertotem sammeln"] = {
1238587,
},
["Steinbullenkanu sammeln"] = {
1238589,
},
["Korb der Weißwasserschnellen sammeln"] = {
1238590,
},
["Kleine Hochbergtrommel sammeln"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Kohlenpfanne des Kriegerhelden sammeln"] = {
1238593,
},
["Flusswindungsnetz sammeln"] = {
1238594,
},
["Flusswindungskrug sammeln"] = {
1238595,
},
["Aufbewahrungstruhe der Tauren sammeln"] = {
1238596,
},
["Aufbewahrungstruhe der Himmelshörner sammeln"] = {
1238597,
},
["Vertikale Taurenwindmühle sammeln"] = {
1238598,
},
["Banner der Bansheekönigin sammeln"] = {
1238599,
},
["Gebändertes Fass aus Lordaeron sammeln"] = {
1238600,
},
["Inaktiven Seuchenkanister sammeln"] = {
1238601,
},
["Holzstuhl aus Tirisfal sammeln"] = {
1238602,
},
["Stachelstuhl der Verlassenen sammeln"] = {
1238603,
},
["Gebänderte Kiste aus Lordaeron sammeln"] = {
1238604,
},
["Offene gebänderte Kiste aus Lordaeron sammeln"] = {
1238605,
},
["Laterne aus Lordaeron sammeln"] = {
1238606,
},
["Hängelaterne aus Lordaeron sammeln"] = {
1238608,
},
["Seuchenfeuerlaterne sammeln"] = {
1238609,
},
["Hängende Seuchenfeuerlaterne sammeln"] = {
1238610,
},
["Beschlagenen Tisch der Verlassenen sammeln"] = {
1238612,
},
["Kriegsplanungstisch der Verlassenen sammeln"] = {
1238613,
},
["Langen Tisch der Verlassenen sammeln"] = {
1238614,
},
["Großes Kriegszelt der Verlassenen sammeln"] = {
1238615,
},
["Kleines Kriegszelt der Verlassenen sammeln"] = {
1238616,
},
["Wandleuchte aus Lordaeron sammeln"] = {
1238618,
},
["Seuchenfeuerwandleuchte sammeln"] = {
1238619,
},
["Fackel aus Lordaeron sammeln"] = {
1238620,
},
["Seuchenfeuerfackel sammeln"] = {
1238621,
},
["Stacheltruhe aus Unterstadt sammeln"] = {
1238622,
},
["Stachelwaffenständer aus Lordaeron sammeln"] = {
1238624,
},
["Hummerteller nach Boralus-Art sammeln"] = {
1238625,
},
["Kugelsaat"] = {
1238626,
1238630,
1238638,
1238642,
},
["Goldenes Zandalaribett sammeln"] = {
1238627,
},
["Bank des müden Trolls sammeln"] = {
1238628,
},
["Bücherregal von Gonk sammeln"] = {
1238629,
},
["Rikscha der Zandalari sammeln"] = {
1238631,
},
["Hocker aus Zuldazar sammeln"] = {
1238632,
},
["Schmiede aus Dazar'alor sammeln"] = {
1238633,
},
["Bwonsamdis goldenen Gong sammeln"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Götzen von Rezan, Loa der Könige, sammeln"] = {
1238637,
},
["Götzen von Pa'ku, Herrin der Winde, sammeln"] = {
1238639,
},
["Marktzelt aus Dazar'alor sammeln"] = {
1238641,
},
["Kleine Maske von Bwonsamdi, Loa der Gräber, sammeln"] = {
1238643,
},
["Auf der Hut"] = {
1238644,
1238656,
},
["Goldenen Altar des Loas sammeln"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Vergoldeten Zandalaritisch sammeln"] = {
1238647,
},
["Rotes Zelt aus Dazar'alor sammeln"] = {
1238649,
},
["Venthyrfolianten der unverziehenen Sünden sammeln"] = {
1238650,
},
["Sarg aus Brill sammeln"] = {
1238651,
},
["Sargdeckel aus Brill sammeln"] = {
1238652,
},
["Zaun aus Lordaeron sammeln"] = {
1238653,
},
["Zaunpfahl aus Lordaeron sammeln"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Beschlagenen Holzstuhl sammeln"] = {
1238657,
},
["Pandarenkochtisch sammeln"] = {
1238658,
},
["Pandarensteinmauer sammeln"] = {
1238659,
},
["Pandarensitzhocker sammeln"] = {
1238661,
},
["Quadratischen Pandarentisch sammeln"] = {
1238662,
},
["Pandarenholztisch sammeln"] = {
1238663,
},
["Gilnearisches Holzbett sammeln"] = {
1238664,
},
["Gilnearische Bank sammeln"] = {
1238665,
},
["Gilnearischen Kessel sammeln"] = {
1238666,
},
["Hühnerstall der Worgen sammeln"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Gilnearisches Partyfass sammeln"] = {
1238669,
},
["Steinlampe der Zandalari sammeln"] = {
1238670,
},
["Große Maske von Bwonsamdi, Loa der Gräber, sammeln"] = {
1238671,
},
["Verschmolzene Form"] = {
1238672,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Unterirdischer Jäger"] = {
1238677,
},
["Frostgebundener Wille"] = {
1238680,
},
["Ätherschritt"] = {
1238684,
},
["Festmahl des Elends"] = {
1238687,
1238725,
1249737,
},
["Leerenglassplitter"] = {
1238693,
},
["Wurzelwandeln: Rückkehr"] = {
1238695,
},
["Leerenglasbarriere"] = {
1238697,
},
["Invasive Kultivierung"] = {
1238698,
},
["Leonas Bericht über Adarus für Verena"] = {
1238707,
},
["Epischer Inquisitor"] = {
1238717,
},
["Seltener Inquisitor"] = {
1238718,
},
["Legendärer Inquisitor"] = {
1238722,
},
["Epische Passform"] = {
1238723,
},
["Gewöhnlicher Inquisitor"] = {
1238724,
},
["Schlackenbasilisk"] = {
1238729,
},
["Stuhl aus Orgrimmar sammeln"] = {
1238730,
},
["Rustikale Kohlenpfanne sammeln"] = {
1238731,
},
["Essenzspalten"] = {
1238737,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Seelenformer"] = {
1238739,
},
["Äthertanz"] = {
1238741,
1238745,
1238748,
},
["Knöcheltrenner"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Nierenbohrer"] = {
1238747,
},
["Leberstich"] = {
1238749,
},
["Erhöhte Kohlenpfanne von Frostwall sammeln"] = {
1238752,
},
["Robusten Haranirhandkarren sammeln"] = {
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
["Eleganten verzauberten Frisiertisch sammeln"] = {
1238757,
},
["Hungerbildnis"] = {
1238760,
},
["Entzugsentladung"] = {
1238761,
1238762,
1238763,
},
["Erderschütternder Speer"] = {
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
["Kessel der Echos"] = {
1238789,
},
["Überladene Tiefen"] = {
1238795,
},
["Verlorene Legenden – Abgeschlossen"] = {
1238797,
},
["[DNT] Cosmetic Rutaani Holy Missile Area Units"] = {
1238800,
},
["[DNT] Cosmetic Rutaani Missile Area Lashers Only"] = {
1238802,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["[DNT] Cosmetic Rutaani Use With Channel Hands Aura"] = {
1238808,
},
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["Wau!"] = {
1238814,
1241247,
},
["Typ des Gegners und Kontrollverlusteffekte"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Schneller Spektraldrachenfalke"] = {
1238827,
},
["Echobeschuss"] = {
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
["Zersplitterter Stoß"] = {
1238840,
},
["Hymne des Abschieds"] = {
1238846,
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Meisterschaft: Das Monster tief drinnen"] = {
1238855,
},
["Weltstufe Normal"] = {
1238856,
1238862,
1305100,
},
["Rasende Wurzeln"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["Wiederhallender Gewittersturm"] = {
1238873,
1238874,
1238875,
1238878,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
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
["Die Schutzzauber"] = {
1238899,
},
["Grabesmeisterschaft"] = {
1238900,
1238902,
},
["Meisterwerk"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Umbralbombardement"] = {
1238909,
},
["Treibgutschnitter"] = {
1238913,
},
["Kleiner roter Knopf"] = {
1238914,
1238939,
1238940,
1246977,
},
["Winziger Schneefreund"] = {
1238915,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Leitung nutzen"] = {
1238924,
1238928,
},
["Nachttisch aus Orgrimmar sammeln"] = {
1238933,
},
["Robuste Holztruhe sammeln"] = {
1238935,
},
["Breite reizende Couch sammeln"] = {
1238936,
},
["Eisenverstärkten Schrank sammeln"] = {
1238937,
},
["Kamin der Volltrefferhütte sammeln"] = {
1238938,
},
["Goblinfalle beschwören"] = {
1238941,
},
["Fallenstellergeschoss"] = {
1238942,
1238952,
1238953,
},
["Aln'haras Zorn"] = {
1238946,
1239054,
},
["Runenverzierten Traumwebermondstein sammeln"] = {
1238948,
},
["Holzschreibtisch des Arbeiters sammeln"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Knochenschmelzen"] = {
1238954,
1238956,
1238960,
1238964,
1238968,
},
["Ein Besucher erscheint!"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["Verstärkungen sind nahe!"] = {
1238963,
1241048,
},
["DNT Rally Portal"] = {
1238965,
},
["Rachsüchtiger Schwur"] = {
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
["Beeren sammeln"] = {
1239001,
1247920,
1247941,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
},
["Hauerbewehrtes Bett aus Orgrimmar sammeln"] = {
1239012,
},
["Eisenverstärkten Standspiegel sammeln"] = {
1239013,
},
["Schattiges Fenster aus Suramar sammeln"] = {
1239014,
},
["Kunstvolles Fenster aus Suramar sammeln"] = {
1239015,
},
["Achteckiges Ockerfenster sammeln"] = {
1239016,
},
["Ockerfenster der Metbrauerei sammeln"] = {
1239017,
},
["Verziertes Ockerfenster sammeln"] = {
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
["Leerenniederschlag"] = {
1239036,
1239037,
1239039,
},
["Nachspiel"] = {
1239041,
1239044,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Lachsteich"] = {
1239051,
1239053,
1239214,
1239218,
},
["Sechster Sinn"] = {
1239058,
1239120,
1239121,
1239122,
1239151,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Köstlicher Blumenstrauß"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
1239163,
},
["Spielzeug erlernen: Echo des Xal'atath, Klinge des Schwarzen Imperiums"] = {
1239072,
1239110,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["Knöchelschuss"] = {
1239079,
},
["Aspekt des Endes"] = {
1239080,
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
1239183,
},
["Gravitationskollaps"] = {
1239089,
1239095,
1239098,
1255453,
},
["Geringe Waffe"] = {
1239091,
1239276,
1239282,
},
["Translokator der Schattenwache"] = {
1239107,
},
["Betäubend"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["Irgendetwas stimmt hier nicht"] = {
1239126,
},
["Kosmische Beruhigung"] = {
1239134,
},
["Kosmisches Verbrennen"] = {
1239137,
},
["Leerenlichtwoge"] = {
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
["Leitung zerschmettern"] = {
1239141,
},
["Klein Daz'ti"] = {
1239142,
},
["Kritischer Abschluss"] = {
1239144,
},
["Axt gefällig?"] = {
1239145,
1239147,
},
["Gast von Zul'Aman"] = {
1239146,
},
["Überladen..."] = {
1239148,
1264537,
1264629,
},
["Segen: Nalorakks Zwang"] = {
1239152,
1239223,
1239295,
},
["Tiefere Wunden"] = {
1239153,
},
["Pfad des alles Verschlingenden"] = {
1239155,
},
["Segen: Halazzis Tücke"] = {
1239158,
1239217,
1239293,
},
["Innenwand aus Bel'ameth sammeln"] = {
1239159,
},
["Runde Innensäule aus Bel'ameth sammeln"] = {
1239160,
},
["Innentür aus Bel'ameth sammeln"] = {
1239161,
},
["Schmale Innenwand aus Bel'ameth sammeln"] = {
1239162,
},
["Segen: Akil'zons Sturm"] = {
1239164,
1239215,
1239292,
},
["Elementarüberfluss"] = {
1239170,
},
["Segen: Jan'alais Immerflamme"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Segen: Immerflamme"] = {
1239178,
},
["Tosend"] = {
1239182,
},
["Runde Innensäule aus Silbermond sammeln"] = {
1239185,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["Schmale Innenwand aus Silbermond sammeln"] = {
1239192,
},
["Innenwand aus Silbermond sammeln"] = {
1239193,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Sengend"] = {
1239200,
},
["Stürmend"] = {
1239203,
},
["Kosmische Verbindung"] = {
1239211,
1239213,
},
["Zauberschutz der Raserei"] = {
1239216,
},
["Sturm der Raserei"] = {
1239224,
1239226,
},
["Todesstudium"] = {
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
["Dunkles Echo"] = {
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
["Kreuz des Eroberers"] = {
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
["Leerenwachen"] = {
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
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["Äpfel sammeln"] = {
1239300,
},
["Verlockender Duft"] = {
1239302,
1239349,
},
["Sammelt Vorräte"] = {
1239303,
},
["Verteilt Vorräte"] = {
1239304,
},
["Elixier werfen"] = {
1239306,
},
["Elixier werfen (Einschlag)"] = {
1239308,
},
["Entropischer Bruch"] = {
1239309,
1239310,
1239312,
1239316,
},
["Schwerer Nebel"] = {
1239318,
1239347,
1239606,
},
["Blut von Aspor"] = {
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
["Frostwallschmiede sammeln"] = {
1239337,
},
["Signalkohlenpfanne der Ahnen sammeln"] = {
1239338,
},
["Gilnearischen Problemlöser sammeln"] = {
1239339,
},
["Rankgerüst des gilnearischen Adligen sammeln"] = {
1239340,
},
["Rosenbogen sammeln"] = {
1239342,
},
["Gilnearische Steinmauer sammeln"] = {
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
["Verseuchter Pfeil"] = {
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
["Phasenstabilisierung"] = {
1239358,
},
["Gravitationszephyr"] = {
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
["Gravitationsanomalie"] = {
1239363,
1251384,
1272378,
},
["Chromatische Eruption"] = {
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
["Verweilender Tod"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Chromatisches Spritzen"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Schneeball reiten"] = {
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
["Kosmische Offensive"] = {
1239401,
1239494,
},
["Rauchlaterne aus Bradenbach sammeln"] = {
1239402,
},
["Dornenbedeckten Brunnen aus Bradenbach sammeln"] = {
1239404,
},
["Hold Sack [DNT]"] = {
1239411,
},
["Teleport Phase 4"] = {
1239417,
},
["Sog wird überladen..."] = {
1239418,
1239419,
1242886,
},
["Versenkt dieses Ziel!"] = {
1239426,
1239427,
},
["Gilnearischen Pranger sammeln"] = {
1239430,
},
["Expeditionszelt aus Surwich sammeln"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Stilles Örtchen des kleinen Wolfs sammeln"] = {
1239433,
},
["Gilnearischen Holztisch sammeln"] = {
1239434,
},
["Gilnearisches Wandregal sammeln"] = {
1239435,
},
["Gilnearischen Schaukelstuhl sammeln"] = {
1239436,
},
["Verfallenden Holzzaun sammeln"] = {
1239437,
},
["Bank aus Bel'ameth sammeln"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Elfische Tempelkohlenpfanne sammeln"] = {
1239440,
},
["Ready Anim [DNT]"] = {
1239441,
},
["Harmonische Welle"] = {
1239442,
1239443,
1270958,
1271011,
1271045,
},
["Feuriger Abschied"] = {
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
["Königliches Antlitz"] = {
1239480,
},
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["Potentielle Energie"] = {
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
["Nahrungsgabe"] = {
1239489,
},
["Opfergabe annehmen"] = {
1239491,
},
["Chaotischer Übergriff"] = {
1239492,
1239493,
},
["Chromie erscheint"] = {
1239496,
},
["Traurige Leier"] = {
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
["Phase 1,2,3 Leichen"] = {
1239501,
},
["Silberschuss"] = {
1239502,
1260723,
},
["Leichen"] = {
1239505,
1241708,
1258851,
},
["Opfergabe erschaffen"] = {
1239511,
},
["Essenz zeichnen"] = {
1239513,
},
["Ätherschmettern"] = {
1239514,
1239516,
1239521,
},
["Einschenken"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["Innentür aus Silbermond sammeln"] = {
1239527,
},
["Ein Portal erscheint!"] = {
1239530,
1239712,
},
["Schwacher Nebel"] = {
1239531,
1239532,
1247638,
1247639,
},
["Kosmische Wüste"] = {
1239533,
},
["Chromie verschwindet"] = {
1239534,
},
["Nachschlag"] = {
1239537,
},
["Verschlingen: Zeichen der Flamme"] = {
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
["Dämonische Intelligenz"] = {
1239569,
},
["Schädel zerschmettern"] = {
1239575,
},
["Anhaltendes Welken"] = {
1239577,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Schüssel mit Fisch tragen"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Schnelle Prognose"] = {
1239608,
1246798,
1246799,
},
["Visionäre Geschwindigkeit"] = {
1239609,
},
["Filigrane Mondlampe sammeln"] = {
1239613,
},
["Holzpavillon sammeln"] = {
1239614,
},
["Steinbrunnen sammeln"] = {
1239615,
},
["Runden Kopfstein aus Elwynn sammeln"] = {
1239616,
},
["Kopfstein aus Elwynn sammeln"] = {
1239617,
},
["Kopfsteinpaar aus Elwynn sammeln"] = {
1239618,
},
["Kopfsteingruppe aus Elwynn sammeln"] = {
1239619,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Lichterfüllt"] = {
1239622,
},
["Geschnitzten Holzbartisch sammeln"] = {
1239623,
},
["Vorräte entfernen"] = {
1239642,
},
["Lichtwahn"] = {
1239648,
1242550,
1243188,
1247753,
1247960,
1247981,
1253902,
1253903,
1255708,
1255710,
},
["Raue Küsse"] = {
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
["Bürokratenschreibtisch aus Orgrimmar sammeln"] = {
1239679,
},
["Kamin des Gezeitenweisen sammeln"] = {
1239680,
},
["Holzhacken"] = {
1239682,
},
["Lichtholzsplitter"] = {
1239684,
},
["Lichtholzsplitter werfen"] = {
1239685,
},
["Tobende Dämonenseele"] = {
1239689,
},
["Noch ein Portal erscheint!"] = {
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
["Seelenstreich"] = {
1239714,
1269049,
},
["Erinnerungskristall der K'areshi"] = {
1239717,
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["Höher!"] = {
1239719,
},
["Frostrachen"] = {
1239722,
},
["Flackertor"] = {
1239725,
1239752,
1256937,
},
["Von Möbeln Besitz ergreifen"] = {
1239730,
1239734,
1239968,
1247401,
1247402,
},
["Lichtblütenvortex"] = {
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
["Flackertor beschwören"] = {
1239749,
},
["PORTALSTURM!"] = {
1239753,
},
["Seelen aufspießen"] = {
1239754,
1239757,
1239758,
1239761,
},
["Seelenschritt"] = {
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
["Wächter abbrechen"] = {
1239765,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Erdknacker"] = {
1239768,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Terraformen"] = {
1239789,
1239797,
1250081,
1250091,
},
["Zerschmetterte Erinnerung der Naaru"] = {
1239790,
},
["Mystisches Schmettern"] = {
1239792,
},
["Spielercharakter anfeuern"] = {
1239801,
},
["Verwandelte Erde"] = {
1239802,
1239804,
},
["Lichtbrand des Vortex"] = {
1239806,
},
["Federbett aus Shala'nir sammeln"] = {
1239813,
},
["Steinzaun der Kaldorei sammeln"] = {
1239814,
},
["Steinzaunpfahl der Kaldorei sammeln"] = {
1239815,
},
["Gepolsterten Sitzplatz der Kaldorei sammeln"] = {
1239816,
},
["Runden Elfentisch sammeln"] = {
1239817,
},
["Wandregal der Kaldorei sammeln"] = {
1239818,
},
["Schatz der Kaldorei sammeln"] = {
1239819,
},
["Fass aus Bel'ameth sammeln"] = {
1239820,
},
["Wütender Wächter"] = {
1239821,
},
["Lichtfeuer"] = {
1239824,
1239825,
1256260,
},
["Halbmondlaternenmast sammeln"] = {
1239827,
},
["Lichtfeuerstrahlen"] = {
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
["Himmelsstoß"] = {
1239855,
1239856,
1282766,
},
["Kryowoge"] = {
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
["Eiskalter Zorn"] = {
1239874,
1297723,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Gestaltwandel: Mondkin"] = {
1239882,
1260585,
},
["Gestaltwandel: Haranir"] = {
1239883,
},
["Gestaltwandel: Bär"] = {
1239885,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Zauber des Eifers"] = {
1239928,
1239929,
},
["Zauber der Kompetenz"] = {
1239930,
1239931,
},
["Zauber der Unbändigkeit"] = {
1239932,
1239933,
},
["Zauber der Anpassungsfähigkeit"] = {
1239935,
1239936,
},
["Riesenzauber der Fledermaus"] = {
1239937,
1239938,
},
["Riesenzauber des Mungos"] = {
1239940,
1239941,
},
["Schrein der Hash'ey"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Ungebundener Ausbruch"] = {
1239963,
1239967,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["Brennende Ehre"] = {
1239970,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["Ungebundener Fokus"] = {
1239973,
1239974,
},
["Leerengeschütz"] = {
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
["Gabe der Eidschwörer"] = {
1240000,
1240578,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["Eidschwörerbarriere"] = {
1240002,
},
["Ungerüsteter Todeshauerteufelseber"] = {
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
["Kessel des Mitternachtsfläschchens vorbereiten"] = {
1240019,
1240195,
},
["Heilungswort: Ruhm"] = {
1240020,
},
["Für die Bruderschaft!"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Unendliches Potenzial"] = {
1240028,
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
["Gesegneter Klingensturm"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
},
["Überwuchertes Rankgerüst der Arathi sammeln"] = {
1240035,
},
["Leerenverderbten Brunnen sammeln"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Fokus des Silbermondsanktums sammeln"] = {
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
["Meeresgeweihter Schrein"] = {
1240082,
},
["Brauerballon"] = {
1240088,
},
["Konstruktionsfenster: Kessel des Mitternachtsfläschchens"] = {
1240090,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Zeitbomben"] = {
1240102,
},
["Belobigung der Rajani"] = {
1240103,
},
["Ihr werdet bemerkt"] = {
1240110,
},
["Arkane Umleitung"] = {
1240115,
1297390,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Schattenklon beschwören"] = {
1240119,
},
["Leitstern entleeren"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Eigene Bildwackeleffekte - Stark + Chatemote + Bosserscheinung"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Eigene Bildwackeleffekte - Schwach"] = {
1240132,
},
["Eigene Bildwackeleffekte - Schwach + Chatemote"] = {
1240133,
},
["Titanische Fragmentverschmelzung"] = {
1240134,
1245245,
1245252,
1245271,
},
["Eigene Bildwackeleffekte - Mittel + Chatemote"] = {
1240135,
},
["Eigene Bildwackeleffekte - Mittel"] = {
1240136,
},
["Leerengeprägt"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Gebräu des Schlächters"] = {
1240148,
1246677,
},
["Ehrenhafte Wachsamkeit"] = {
1240157,
},
["Macht des Kosmos"] = {
1240158,
},
["Regenerierende Dämpfe"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Himmlisches Feuer"] = {
1240185,
},
["Verschlingerpakt"] = {
1240187,
1241345,
},
["Formt die Sterne"] = {
1240188,
},
["Verrottende Präsenz"] = {
1240190,
1240232,
},
["Soul Shear - NYI"] = {
1240192,
},
["Biss des Verschlingers"] = {
1240201,
1241532,
1241534,
},
["Leerenblicksegen"] = {
1240202,
1241922,
},
["Fokussierter Strahl"] = {
1240203,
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
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["Vergängliche Flamme"] = {
1240217,
},
["Expressruhestein des P.O.S.T.-Meisters"] = {
1240219,
},
["Kessel des Mitternachtstranks vorbereiten"] = {
1240225,
1240267,
},
["Leerengeborener Schwärmer"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["Gebrochene Erde"] = {
1240233,
},
["Peitschende Böe"] = {
1240235,
},
["Tosendes Sprühen"] = {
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
["Plagerteleport"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["Weisenwallfenster sammeln"] = {
1240268,
},
["Schwebende azurblaue Laterne sammeln"] = {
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
["Ätherischer Brannmorpher"] = {
1240273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_RootPortal01.m2"] = {
1240274,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier02.m2"] = {
1240275,
},
["Geläuterte Sin'doreikerze sammeln"] = {
1240276,
},
["Verzierten Kronleuchter aus Silbermond sammeln"] = {
1240277,
},
["Geläuterte schwebende Laterne sammeln"] = {
1240278,
},
["Elunes Herausforderung"] = {
1240283,
1240285,
},
["Bebendes Toben"] = {
1240286,
1240815,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Totale Zerstörung"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Tor bauen"] = {
1240320,
1248062,
},
["Verstörende Visionen"] = {
1240332,
1243069,
},
["[dnt] trigger volatile energy reservoir"] = {
1240335,
},
["[DNT] Test spell"] = {
1240349,
},
["Abyssischer Zusammenstoß"] = {
1240352,
},
["[DNT] Activate Abductor Gate"] = {
1240353,
},
["Orangefarbenes Sitzkissen aus Suramar sammeln"] = {
1240354,
},
["Rotes Sitzkissen aus Suramar sammeln"] = {
1240355,
},
["Refraktierte Entropie (gebrochen)"] = {
1240356,
},
["Energiekristallstrahl"] = {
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
["Besudelte Berührung"] = {
1240373,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Vollgestopfte Explosion"] = {
1240376,
},
["Gebieterisch"] = {
1240379,
},
["Gebieterisch ermächtigt"] = {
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
["Wahnsinnweben"] = {
1240394,
},
["Besudelnder Atem"] = {
1240395,
1240397,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Blick der Blitzmutter"] = {
1240406,
},
["Gebet der Blitzmutter"] = {
1240407,
},
["Blitzgeweihte Spitze"] = {
1240408,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Flüchtige Woge"] = {
1240434,
1240437,
1240440,
},
["Schattenklon erscheint"] = {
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
["Herausforderungsraum beschwören"] = {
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
["Hochlehnigen Stuhl aus Orgrimmar sammeln"] = {
1240463,
},
["Eisenverstärkten Holzständer sammeln"] = {
1240464,
},
["Gesteppten Lederteppich sammeln"] = {
1240465,
},
["Brezel fallen lassen"] = {
1240546,
},
["Neblig"] = {
1240553,
},
["Cancel Volatile Surge"] = {
1240564,
},
["Verpilzt"] = {
1240569,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Tachyonrutsch"] = {
1240576,
},
["Schickimicki-Goblinlichterkette sammeln"] = {
1240580,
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
["Perlkrolusk"] = {
1240632,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Pylonenzerstörung"] = {
1240693,
},
["Arkannadel des Manaschneiders"] = {
1240700,
},
["Instabiler Kollaps"] = {
1240703,
},
["Astralbrand"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Schlitzende Verfolgung"] = {
1240714,
1240717,
1240718,
1240726,
},
["Ätherplatte"] = {
1240725,
1241382,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
},
["Holztisch aus Bel'ameth sammeln"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Handwerkerzelt aus Bel'ameth sammeln"] = {
1240746,
},
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["Zauberbrand"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Verdorrte Ranke herausziehen"] = {
1240769,
},
["Pilze entfernen"] = {
1240775,
},
["Teufelserwecker"] = {
1240777,
1240778,
1247691,
},
["Unterdrückt"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
},
["Kleines Zelt aus Bel'ameth sammeln"] = {
1240787,
},
["Kleinen Holzhocker sammeln"] = {
1240788,
},
["Großen Holztisch mit Tischläufer sammeln"] = {
1240789,
},
["Kleinen Holznachttisch sammeln"] = {
1240790,
},
["Geschnitzte Holzkiste sammeln"] = {
1240791,
},
["Stabilen Waffenständer sammeln"] = {
1240792,
},
["Hölzernen Kerzenleuchter sammeln"] = {
1240793,
},
["Großen stabilen Holztisch sammeln"] = {
1240794,
},
["Verzierten Zwergenfolianten sammeln"] = {
1240795,
},
["Offene geschnitzte Holzkiste sammeln"] = {
1240796,
},
["Filigrane Mondwandleuchte sammeln"] = {
1240797,
},
["Schattenschmiedewandleuchte sammeln"] = {
1240798,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Eitrige Klauen"] = {
1240802,
},
["Energiegeladenes Schmettern"] = {
1240811,
1240820,
1240821,
1240837,
},
["Abyssisches Kreischen"] = {
1240828,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["Nach links"] = {
1240838,
},
["Nach rechts"] = {
1240839,
},
["Nach oben"] = {
1240840,
},
["Nach unten"] = {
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
["Phasenverschiebende Herbeirufung"] = {
1240904,
1240915,
1241172,
1241174,
},
["Verbesserte Finsternis"] = {
1240906,
},
["Meteoriten"] = {
1240907,
1240913,
},
["Vernichtende Arkanoexplosion"] = {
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
["Erratischer Beschuss"] = {
1240925,
1240998,
1241000,
},
["Flackerndes Tor"] = {
1240991,
1240995,
},
["Arkaner Schwindel"] = {
1240993,
},
["Ungebetene Macht"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Schneeball, Despawn-Effekt"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Geheul aus der Hölle"] = {
1241014,
},
["Letzte Warnung"] = {
1241023,
1241032,
1258336,
},
["Gefallenen erwecken"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Neuer Lebensmut"] = {
1241035,
},
["Furcht der Gefallenen"] = {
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
["Schreckliches Dreschen"] = {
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
["Schwert fallenlassen"] = {
1241066,
},
["Geister des Tals"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Verlagerter Verschlinger"] = {
1241070,
},
["Sthaarbs' letztes Mahl"] = {
1241076,
},
["Gabe des Assassinen"] = {
1241078,
},
["[Do not use]Soulfire Convergence"] = {
1241084,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Traumsporen"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Niuzaos Entschlossenheit"] = {
1241097,
1241109,
},
["Talent des Assassinen"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Anzeige verlassen"] = {
1241111,
},
["Flackernder Torteleport"] = {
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
["Refraktierte Entropie"] = {
1241137,
},
["In einer sichereren Zeit"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Ranziger Ansturm"] = {
1241155,
1241176,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Schreie der Verdammten"] = {
1241157,
1241160,
1241161,
1241177,
},
["Lichtfeder"] = {
1241162,
1243559,
1270306,
1282400,
1282401,
1282407,
},
["Leerenfeder"] = {
1241163,
1243560,
1270309,
1282409,
1282410,
1282411,
},
["Gewalt anwenden"] = {
1241164,
},
["Leerenlager: Schleierschriftrollen"] = {
1241165,
1241166,
},
["Virulente Seuche (Ausbruch)"] = {
1241167,
},
["Schreckensseuche (Ausbruch)"] = {
1241171,
},
["Sprießenden Laternenmast sammeln"] = {
1241181,
},
["Kurze Bank aus Orgrimmar sammeln"] = {
1241183,
},
["Eisenverstärkte Kiste sammeln"] = {
1241184,
},
["Wetterfesten Holztisch sammeln"] = {
1241185,
},
["Ledergebänderte Holzbank sammeln"] = {
1241186,
},
["Gabe der Wiederherstellung"] = {
1241187,
},
["Endlose Dunkelheit"] = {
1241188,
},
["Reshii-Verstärkung"] = {
1241190,
},
["Gabe der Schnelligkeit"] = {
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
["Lichterkette aus Boralus sammeln"] = {
1241202,
},
["Gemütliche lederbespannte Bank sammeln"] = {
1241203,
},
["Großes Bücherregal aus Orgrimmar sammeln"] = {
1241204,
},
["Kleinen Lederteppich sammeln"] = {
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
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Wacht der Matriarchin"] = {
1241219,
},
["Explosive Inokulation"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Arkanostoffzierrat"] = {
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
["Hexfürstenstab"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["Streitwagen OC91"] = {
1241263,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Leerenlichtwut"] = {
1241267,
1241268,
},
["Klingenschlund"] = {
1241278,
},
["Dornenschuppen"] = {
1241279,
1241281,
1241629,
1241630,
1260792,
1260793,
},
["Aschenes Ei"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Glut von Belo'ren"] = {
1241282,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Kühnheit des Arkanostoffs"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Arkanes Eingraben"] = {
1241294,
1241297,
1241307,
1241310,
1241312,
1241330,
},
["Vision der wahren Bestimmung"] = {
1241295,
},
["Stürmendes Spalten"] = {
1241298,
1241299,
1241308,
1241309,
},
["Arkanoschild"] = {
1241303,
1255450,
},
["Kraftenergiekapsel"] = {
1241314,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Fallende Leere"] = {
1241317,
1250982,
1250993,
1250994,
},
["Gebändertes Stachelfass sammeln"] = {
1241323,
},
["Vermächtnisstein der wahren Bestimmung – Vision"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Todessturz"] = {
1241333,
1241875,
1246709,
},
["Staubspulengraben"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
},
["Leerensturz"] = {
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
["Vision der göttlichen Führung"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Balkenplattform aus Sturmwind sammeln"] = {
1241365,
},
["Dämonischer Ruhestein"] = {
1241367,
},
["Leuchtfeuer des Chaos"] = {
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
["Runde Plattform aus Sturmwind sammeln"] = {
1241383,
},
["Große Plattform aus Sturmwind sammeln"] = {
1241384,
},
["Kleine Plattform aus Sturmwind sammeln"] = {
1241385,
},
["Dreiecksplattform aus Sturmwind sammeln"] = {
1241386,
},
["Balkenplattform aus Silbermond sammeln"] = {
1241387,
},
["Große Plattform aus Silbermond sammeln"] = {
1241388,
},
["Kleine Plattform aus Silbermond sammeln"] = {
1241389,
},
["Dreiecksplattform aus Silbermond sammeln"] = {
1241390,
},
["Runde Plattform aus Silbermond sammeln"] = {
1241391,
},
["Balkenplattform aus Bel'ameth sammeln"] = {
1241392,
},
["Große Plattform aus Bel'ameth sammeln"] = {
1241393,
},
["Kleine Plattform aus Bel'ameth sammeln"] = {
1241394,
},
["Dreiecksplattform aus Bel'ameth sammeln"] = {
1241395,
},
["Runde Plattform aus Bel'ameth sammeln"] = {
1241396,
},
["Balkenplattform aus Orgrimmar sammeln"] = {
1241397,
},
["Runde Plattform aus Orgrimmar sammeln"] = {
1241398,
},
["Große Plattform aus Orgrimmar sammeln"] = {
1241399,
},
["Kleine Plattform aus Orgrimmar sammeln"] = {
1241400,
},
["Dreiecksplattform aus Orgrimmar sammeln"] = {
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
["Ausweichende Neupositionierung"] = {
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
["Temporaler Rückzug"] = {
1241425,
},
["Trauerschlag"] = {
1241427,
},
["Inarius' Streitross"] = {
1241429,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Gletschergrab"] = {
1241463,
1241464,
1241468,
1241533,
1241556,
},
["Azurfeuermal"] = {
1241500,
1241543,
1241550,
1241555,
1241559,
1241563,
},
["Strahlende Feuersbrunst"] = {
1241502,
},
["Ruf der Rechtschaffenen"] = {
1241511,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Leere des Düsterbrunnens"] = {
1241518,
},
["Hauptstadtportale öffnen"] = {
1241527,
},
["Scharfsinnige Eingebung"] = {
1241530,
},
["Brennender Glaube"] = {
1241531,
},
["Verwunschener Schlummer"] = {
1241536,
1241539,
},
["Läuten der Himmel"] = {
1241542,
},
["Segen des Sonnenbrunnens"] = {
1241545,
1241552,
1241653,
},
["Strategische Ausbildung der Zwielichtklinge"] = {
1241557,
1249102,
},
["Active Ambush [DNT]"] = {
1241561,
},
["Das Schattenbollwerk"] = {
1241564,
},
["Welkdämmerwoge"] = {
1241565,
1241568,
1241572,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Fixierter Hinterhalt"] = {
1241591,
},
["Arkanes Spucken"] = {
1241596,
},
["Schwärende Bisse"] = {
1241598,
1241628,
},
["Rachsüchtige Entschlossenheit"] = {
1241600,
},
["Zermürbende Kaskade"] = {
1241602,
1242243,
1242246,
1242248,
1242249,
1242490,
},
["Bereit, Tazavesh, den Verhüllten Markt, zu betreten"] = {
1241604,
1241859,
1241861,
},
["Verfluchter Beschuss"] = {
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
["Schriftrolle des Widerstandes"] = {
1241625,
1249543,
},
["Sonnenfeuerseidener Zierrat"] = {
1241632,
},
["Leerenlichtedikt"] = {
1241640,
1241678,
},
["Prankenhiebsprünge"] = {
1241641,
1241644,
1241647,
},
["Lichtedikt"] = {
1241646,
1261217,
1265781,
},
["Leerwandler opfern"] = {
1241648,
},
["Bindung beschaffen"] = {
1241650,
},
["Ensemble: Lana'thels blutrote Bekleidung"] = {
1241657,
},
["Schattengequält"] = {
1241658,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["Traumsimulakrum"] = {
1241669,
1242507,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Predigten der Weisheit"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Leerenedikt"] = {
1241676,
1261218,
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Blühende Synthese"] = {
1241685,
},
["Schattenklauenhieb"] = {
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
["Überzahl"] = {
1241705,
},
["Marsch des Wahnsinns"] = {
1241707,
1244158,
},
["Leichen Phase 4"] = {
1241709,
},
["Seraphimbarriere"] = {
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
["Rostwurzelteufelsschnuter"] = {
1241750,
},
["Gabe erbitten"] = {
1241752,
1241814,
1252196,
},
["Portalinfusion"] = {
1241753,
1241776,
1241777,
1241778,
1242162,
1242185,
},
["Portal der Schattenwache"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["Düsterzahnteufelsschnuter"] = {
1241756,
},
["Gabe des Pakts"] = {
1241757,
},
["Geniale Einsicht"] = {
1241759,
},
["Moderfellteufelsschnuter"] = {
1241760,
},
["Präzision des Drachenfalken"] = {
1241761,
},
["Furioser Fokus"] = {
1241762,
},
["Rauhornteufelsschnuter"] = {
1241763,
},
["Hartnäckigkeit der Natur"] = {
1241764,
},
["Manarohr"] = {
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
["Selbstsynthese"] = {
1241773,
},
["Tobendes Schmettern"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["Schwarzblutgetränkte Klauen"] = {
1241779,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["Lichtgesegnete Klaue"] = {
1241783,
1241799,
},
["Halazzis Klauen"] = {
1241784,
},
["Dali"] = {
1241794,
},
["Verfluchter Steingötze"] = {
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
["Trägt eine Stangenwaffe"] = {
1241816,
1243148,
},
["Zeitverzerrter Obelisk der Schnelligkeit"] = {
1241820,
},
["Meeressphäre"] = {
1241823,
},
["Zeitverzerrter Obelisk der Wiederherstellung"] = {
1241825,
},
["Zeitverzerrter Obelisk des Assassinen"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Wellenschreiten"] = {
1241830,
},
["Reaktionstraining der Zwielichtklinge"] = {
1241835,
},
["Lichtfeld"] = {
1241838,
1241840,
},
["\"Brennt\""] = {
1241839,
},
["Essenz von Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Unheilige Hingabe"] = {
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
["Überrumpelt"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Verlangsamte Reflexe"] = {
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
["Trägt einen Ballistenbolzen"] = {
1241928,
},
["Portalprobleme"] = {
1241931,
},
["Leerenlichtkonvergenz"] = {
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
["Seelenimmolation"] = {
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
["Nach Verbündeten suchen"] = {
1241944,
},
["Hydra opfern"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Segen der Erfrischung"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Erfrischende Kugel"] = {
1241956,
},
["Gabe der Brutalität"] = {
1241957,
},
["Ring der Fäulnis"] = {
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
["Nach Gefangenen suchen"] = {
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
["Zeitbombe der K'areshi"] = {
1241991,
1242024,
1242033,
},
["Lichtfederkiel"] = {
1241992,
1242093,
1242232,
1263430,
},
["Gabe des Herausforderers"] = {
1241993,
},
["Liniendetektor"] = {
1241994,
},
["Echos des Schicksals"] = {
1242000,
1242006,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Versucht, die Falle zu entschärfen"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Plötzliche Feuersbrunst"] = {
1242009,
},
["Explosive Glut"] = {
1242010,
1246574,
},
["Beschworene Flammenschwinge"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Macht mich kaputt"] = {
1242017,
},
["Schatteneruptionslanze"] = {
1242028,
1242041,
1242045,
1242048,
1242070,
},
["Unheilvolles Zucken"] = {
1242030,
},
["Zwillingsechos"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Gabe der Leere"] = {
1242042,
},
["Katzengoldkrawall"] = {
1242043,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Ausgehöhlten Kürbis aus Harandar sammeln"] = {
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
["Verkorkte Kalebasse mit Quellwasser sammeln"] = {
1242058,
},
["Kräuterregal der Haranir sammeln"] = {
1242059,
},
["Schleifscheibe der Schattenschmiede sammeln"] = {
1242063,
},
["Tischsäge der Dunkeleisenzwerge sammeln"] = {
1242064,
},
["Bücherregal aus Eisenschmiede sammeln"] = {
1242065,
},
["Kleines Bücherregal aus Eisenschmiede sammeln"] = {
1242066,
},
["Laternenmast des Schwarzfelsklans sammeln"] = {
1242067,
},
["Lichterfüllten Rundbau sammeln"] = {
1242068,
},
["Ansteigende Aggressivität"] = {
1242072,
1242074,
},
["Kontamination"] = {
1242073,
1269352,
1269355,
},
["Rötliche Pigmentschale der Haranir sammeln"] = {
1242079,
},
["Durchnässte Pigmentschale der Haranir sammeln"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Leerenfederkiel"] = {
1242091,
1242094,
1242234,
1263435,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
},
["Bücherregal aus Kharanos sammeln"] = {
1242104,
},
["Gestohlenen Sitzplatz aus Eisenschmiede sammeln"] = {
1242105,
},
["Hängelaterne aus Thelsamar sammeln"] = {
1242106,
},
["Holztisch aus Eisenschmiede sammeln"] = {
1242107,
},
["Quadratischen Sturmlanzentisch sammeln"] = {
1242108,
},
["Runden Zwergentisch sammeln"] = {
1242109,
},
["Verzierten Tisch aus Eisenschmiede sammeln"] = {
1242110,
},
["Baufälligen Wildhammerbrunnen sammeln"] = {
1242111,
},
["Überwucherten Wildhammerbrunnen sammeln"] = {
1242112,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Traumweben"] = {
1242114,
1242115,
1242116,
},
["Dunkeleisenkronleuchter sammeln"] = {
1242117,
},
["Galvanische Flut"] = {
1242118,
},
["Wachende Raserei"] = {
1242119,
1242122,
1242125,
},
["Phönixfeuer"] = {
1242127,
1242129,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Seelenfraß"] = {
1242133,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Sonnenbadstrahl"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Nachwirkung des Morgenbrunnens"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Trägt Erstversorgung"] = {
1242168,
},
["Nekrotischer Mantel"] = {
1242172,
1242174,
1242175,
1242178,
1256194,
},
["Eleganten rechts gebundenen Vorhang sammeln"] = {
1242176,
},
["Seuche des Lichthüters"] = {
1242180,
1242200,
1242213,
1254046,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["Erdrückend"] = {
1242182,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Wilder Aufruhr"] = {
1242192,
1275887,
},
["Potenzial entziehen"] = {
1242193,
1242201,
1245476,
1253738,
1253741,
},
["Brennende Nachwirkungen"] = {
1242208,
1242212,
1242222,
},
["Teleportationskrankheit"] = {
1242233,
},
["Nostwins Ungeduld"] = {
1242240,
},
["Seuchenvermehrung"] = {
1242244,
},
["Zeitläufer"] = {
1242245,
1243496,
},
["Treibstoffbindung"] = {
1242250,
},
["Ominöses Portal"] = {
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
["Zähflüssiger Saft"] = {
1242254,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Erfüllte Federkiele"] = {
1242260,
1282768,
1282776,
},
["Schattenfellbraudieb"] = {
1242265,
},
["Königliche Leerenschwinge"] = {
1242272,
},
["Niederen Ghul verschwinden lassen"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["Ruf der Legion: Höllischer Inquisitor"] = {
1242276,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["Blutiger Auslass"] = {
1242278,
1242282,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["Herr der Toten"] = {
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
["Großen Ätherkristall sammeln"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Atmosphärischen Ätherkristall sammeln"] = {
1242302,
},
["Windende Schneise"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Verkleidung eines Zwielichtklingenkultisten"] = {
1242307,
1246263,
},
["Gnomisches W.E.R.K.Z.E.U.G. sammeln"] = {
1242327,
},
["Automatisierten Wächter von Gnomeregan sammeln"] = {
1242328,
},
["Inaktiven industriellen Gnomgreifer sammeln"] = {
1242329,
},
["Mechanischen gnomischen Laternenmast sammeln"] = {
1242330,
},
["Redundanten Rückgewinnungsturm sammeln"] = {
1242331,
},
["Hängendes Flutlicht aus Mechagon sammeln"] = {
1242332,
},
["Nahrungsverteiler der Mechagnome sammeln"] = {
1242333,
},
["Gnomische Mega-Teslaspule sammeln"] = {
1242334,
},
["Gnomische Teslaspule sammeln"] = {
1242335,
},
["Kronleuchter aus Eisenschmiede sammeln"] = {
1242336,
},
["Stahlemblem von Eisenschmiede sammeln"] = {
1242337,
},
["Zaunpfahl aus Eisenschmiede sammeln"] = {
1242338,
},
["Zaun aus Eisenschmiede sammeln"] = {
1242339,
},
["Geschwindigkeitsschröpfer"] = {
1242340,
1242341,
1242342,
},
["Auf den Äther eingestimmt"] = {
1242344,
1242345,
1242346,
},
["Seelengesättigte Verstärkung"] = {
1242347,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Arkaner Tsunami"] = {
1242357,
1245422,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Kleine Notfallwarnleuchte sammeln"] = {
1242361,
},
["Notfallwarnleuchte sammeln"] = {
1242362,
},
["Augenlichtlampe aus Mechagon sammeln"] = {
1242363,
},
["Künstliche Miniatursonne aus Mechagon sammeln"] = {
1242364,
},
["Gnomischen Sicherheitsflammenwerfer sammeln"] = {
1242365,
},
["Reizende Couch sammeln"] = {
1242366,
},
["Großes H.E.I.M.-Zahnrad sammeln"] = {
1242367,
},
["Ruf der Legion: Höllische Schinderin"] = {
1242368,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Höllischer Sprung"] = {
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
["Erratischer Riss"] = {
1242388,
1243941,
1244112,
1246616,
},
["Höllischer Seelenraub"] = {
1242390,
},
["Ruf der Legion: Höllischer Kerkermeister"] = {
1242391,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Brutale Explosion"] = {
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
["Questgespräch von Hüter Arator annehmen"] = {
1242435,
},
["Präzisionskopflupe des Magierauges"] = {
1242461,
},
["Kristalllinse des thalassischen Schreibers"] = {
1242462,
},
["Makellose Textuntersucher"] = {
1242463,
},
["Eingestimmtes thalassisches Runenprisma"] = {
1242464,
},
["Leerendurchströmte Schneide"] = {
1242465,
1242466,
},
["Gelassene Vitalität"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["[DNT] Voidling"] = {
1242494,
},
["Verhängnisvoll"] = {
1242495,
},
["Katastrophal"] = {
1242496,
},
["Gedankenschlagecho"] = {
1242498,
},
["KristyTest"] = {
1242505,
},
["Warnung, außerhalb des Gebiets!"] = {
1242508,
},
["Kosmischer Ruhestein"] = {
1242509,
1261068,
},
["Nicht auf der Seite"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Dünenflieger rufen"] = {
1242521,
1244891,
},
["Ist ein Besen"] = {
1242527,
},
["Weist Arator an, von Quests zurückzukehren"] = {
1242544,
},
["Phantomklauen"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Sichel des Verfalls"] = {
1242561,
1282565,
},
["Dunkelschlundwüter"] = {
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
["Schwärende Verderbnis"] = {
1242601,
},
["Zeitverzerrter Obelisk der Brutalität"] = {
1242607,
},
["Zeitverzerrter Obelisk der Leere"] = {
1242609,
},
["Zeitverzerrter Obelisk des Herausforderers"] = {
1242610,
},
["Zeitverzerrter Obelisk des Pakts"] = {
1242611,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Verdammniswachenherausforderer beschwören"] = {
1242621,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["Tiefgrüne Sucher"] = {
1242648,
1258588,
},
["Lichtblütenatem"] = {
1242664,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Anbrechende Dunkelheit"] = {
1242666,
},
["Blütenfäule"] = {
1242691,
1242749,
1242969,
},
["Alleria helfen"] = {
1242696,
1242709,
},
["Harmonien synchronisieren"] = {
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
["Anlegen des Blutelfenwachenschilds erzwingen"] = {
1242746,
1303836,
},
["Ermächtigter Lebensraubzauber"] = {
1242751,
1242754,
1242755,
1242760,
},
["Unwürdiger Wirt"] = {
1242752,
},
["Tosende Woge"] = {
1242757,
1242761,
1242767,
1242785,
},
["Verbesserter Seelenformer"] = {
1242763,
},
["Zerpeitschen"] = {
1242766,
},
["Süße Freiheit"] = {
1242768,
1244307,
},
["[DNT] Test Sound Water Underwater Bolt Large"] = {
1242771,
},
["Ermächtigte Rune der Vermeidung"] = {
1242772,
1242773,
1242774,
},
["Weltenwandererschritt"] = {
1242775,
},
["Verschlungener Astraler"] = {
1242777,
1242780,
},
["Phantombedrohung"] = {
1242779,
},
["Arkanes Peitschen"] = {
1242784,
},
["Umbralatrium, Tag 1"] = {
1242786,
},
["Rasendes Schlitzen"] = {
1242790,
1242797,
1242810,
},
["Flammeninkubation"] = {
1242792,
1283491,
},
["Ermächtigter Segen der Geschwindigkeit"] = {
1242798,
1242799,
1242800,
1242807,
},
["Lichtflammen"] = {
1242803,
},
["Vergänglicher Feuerwind"] = {
1242804,
1242812,
},
["Kleines Bücherregal aus Orgrimmar sammeln"] = {
1242811,
},
["Stabiles Holzrankgerüst sammeln"] = {
1242813,
},
["Leerenflammen"] = {
1242815,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Lebendige Masse"] = {
1242823,
1242989,
},
["Seele stehlen"] = {
1242825,
1242826,
1242827,
1242828,
1242829,
1242830,
1242962,
1249995,
},
["Reshiienergie aufnehmen"] = {
1242841,
1242842,
},
["Unerwarteter Schatz"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Bootsfahrer"] = {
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
["Parasitenausstoß"] = {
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
["Aln'haras Blüte"] = {
1242855,
},
["Wiederhallende Hiebe"] = {
1242860,
1242868,
1242869,
1242887,
1242976,
1256331,
},
["Eingeflößte Zweifel"] = {
1242862,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI Brains - DruidCatRake"] = {
1242870,
},
["Schreie eines vergessenen Himmels: An'xoth"] = {
1242875,
},
["Aktiviertes Portal"] = {
1242877,
},
["Abgrundgravitation"] = {
1242881,
},
["Knirschende Blütenblätter"] = {
1242889,
1242890,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Schreie eines vergessenen Himmels: An'zuq"] = {
1242895,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Schreie eines vergessenen Himmels: An'shuul"] = {
1242897,
},
["Abgrundimplosion"] = {
1242901,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["Seelennova"] = {
1242903,
},
["Asche von Belo'ren"] = {
1242904,
},
["[DNT] Warning Decal"] = {
1242906,
},
["Jadeinfusion"] = {
1242910,
},
["Der Segen der Kaplanin"] = {
1242914,
1243075,
},
["Verbotene Techniken"] = {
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
["Frachtzug"] = {
1242921,
},
["Echo von Nalorakk"] = {
1242953,
},
["Zusammenhalt"] = {
1242955,
1242960,
},
["Leerenwut"] = {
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
["Strahlende Echos"] = {
1242981,
},
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["Lichtecho"] = {
1242991,
1243021,
1243022,
1245974,
},
["Schattenausstoß"] = {
1242993,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["Zorn des Kriegsgottes"] = {
1243002,
1243011,
1243015,
1243025,
1243029,
1243273,
1243488,
},
["Lichtgeschmiedeter Mechanzug"] = {
1243003,
},
["Momentus' Beharrlichkeit"] = {
1243005,
1243008,
},
["Ungebundener Stich"] = {
1243010,
1243019,
1243023,
1243027,
},
["Geschwindigkeit des Jägers"] = {
1243012,
1266524,
},
["Sandeinschlag"] = {
1243017,
},
["Doppelklauen"] = {
1243020,
},
["Gnomischen Zaunpfahl sammeln"] = {
1243031,
},
["Gnomischen Zaun sammeln"] = {
1243032,
},
["Perpetuum-Mobile-Kiste sammeln"] = {
1243033,
},
["Schraubenversiegeltes Dampffass sammeln"] = {
1243034,
},
["Selbstversiegelndes Dampffass sammeln"] = {
1243035,
},
["Kleine mechanische Kiste sammeln"] = {
1243036,
},
["Bolzenstuhl sammeln"] = {
1243037,
},
["Kleines H.E.I.M.-Zahnrad sammeln"] = {
1243038,
},
["Gnomischen Zahnradstapel sammeln"] = {
1243039,
},
["Deaktivierten Atomaren Rekalibrierer sammeln"] = {
1243040,
},
["Mechatruhe zur Mechalagerung sammeln"] = {
1243041,
},
["Arsenalständer aus Mechagon sammeln"] = {
1243042,
},
["Robusten Hextisch sammeln"] = {
1243043,
},
["Langen lederbespannten Tisch sammeln"] = {
1243044,
},
["Offene Kommode aus Orgrimmar sammeln"] = {
1243045,
},
["Standspiegel der Klingenschlucht sammeln"] = {
1243046,
},
["Brunnen der Klingenschlucht sammeln"] = {
1243047,
},
["Picknicktisch des Holzfällers sammeln"] = {
1243048,
},
["Langen robusten Tisch sammeln"] = {
1243049,
},
["Bartisch der Klingenschlucht sammeln"] = {
1243050,
},
["Offenes gebändertes Stachelfass sammeln"] = {
1243051,
},
["Offene eisenverstärkte Kiste sammeln"] = {
1243052,
},
["Hängendes Relikt"] = {
1243061,
},
["Das Schicksal der Verschlungenen"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Bürde des Krieges"] = {
1243078,
1249100,
},
["Strömender Geist"] = {
1243104,
},
["Verstörende Vision"] = {
1243105,
1243113,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Zerstreuende Nebel"] = {
1243110,
1243112,
},
["Körperlose Warpklaue"] = {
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
["Aufstocken"] = {
1243129,
},
["Strahlende Klauen"] = {
1243131,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Körperloser Warpstoß"] = {
1243133,
},
["Leerenpartikel B"] = {
1243134,
},
["Leerenpartikel C"] = {
1243135,
},
["Leerenpartikel D"] = {
1243136,
},
["Racheprügel"] = {
1243140,
1243141,
1243142,
1243340,
},
["Aura abbrechen: Phasentauchen"] = {
1243146,
},
["Blühender Sturzflug"] = {
1243149,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Weg der Schlange"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Segen: Siegreiche Gesundheit"] = {
1243161,
1273317,
},
["In Begleitung von Chana und Iz'ken"] = {
1243163,
},
["Eindämmungsriss"] = {
1243165,
1243272,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Segen: Sieg der Entspannung"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Segen: Siegreiche Wellen"] = {
1243173,
1273348,
},
["Segen: Die Gegenwart des Siegers"] = {
1243174,
1276083,
},
["Segen: Handel des Sieges"] = {
1243175,
1273359,
},
["Segen: Sieg durch Hinterlist"] = {
1243176,
1273372,
},
["Segen: Ansturm des Überflusses"] = {
1243177,
1273402,
},
["Segen: Sieg um jeden Preis"] = {
1243178,
1273699,
1283756,
},
["Segen: Siegreiches Wachstum"] = {
1243179,
1274177,
},
["Segen: Ewige Jagd"] = {
1243184,
1273318,
},
["Segen: Jagd nach Einfachheit"] = {
1243185,
1273339,
},
["Segen: Hingebungsvolle Anpassung"] = {
1243186,
1277714,
},
["Segen: Garantierter Ertrag"] = {
1243187,
1276094,
},
["Segen: Handel der Jagd"] = {
1243189,
1273360,
},
["Segen: Die listige Jagd"] = {
1243190,
1273391,
},
["Segen: Ernteführer"] = {
1243191,
1273404,
1281578,
},
["Segen: Wagnis des Raubtiers"] = {
1243192,
1274009,
1280904,
},
["Segen: Geduldiger Jäger"] = {
1243193,
1274308,
1274311,
},
["Segen: Flamme der Vitalität"] = {
1243194,
1273324,
},
["Segen: Fließende Flamme"] = {
1243195,
1277707,
},
["Segen: Lebhafte Flamme"] = {
1243196,
1273353,
},
["Segen: Verzaubernde Flamme"] = {
1243197,
1276099,
},
["Segen: Handel des Feuers"] = {
1243198,
1273361,
},
["Segen: Schleichende Flamme"] = {
1243200,
1273395,
},
["Segen: Erntetempo"] = {
1243201,
1273405,
},
["Segen: Unersättliches Glas"] = {
1243202,
1273696,
},
["Segen: Ewigflamme"] = {
1243203,
1274391,
1274452,
},
["Segen: Zermürbungskrieg"] = {
1243204,
1273332,
},
["Segen: Krieg gegen Bedrohungen"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Segen: Krieg gegen die Strömungen"] = {
1243206,
1273354,
},
["Segen: Kriegsbeute"] = {
1243207,
1276107,
},
["Segen: Handel des Krieges"] = {
1243208,
1273362,
},
["Segen: Kriegsvorbereitungen"] = {
1243209,
1273399,
},
["Segen: Überflusspermanenz"] = {
1243210,
1273457,
1273519,
1273535,
},
["Segen: Tollkühnes Festmahl"] = {
1243211,
1274138,
},
["Segen: Kommandoerfahrung"] = {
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
["Dunkler Schleim"] = {
1243220,
1243270,
},
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["Vereesa ist in der Nähe"] = {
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
["Lichtblütensucher"] = {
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
["Gebiet überwachen"] = {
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
["Vereesa ist in der Nähe (Aufräumen)"] = {
1243279,
},
["Instabile Entropie"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Nullsturmstoß"] = {
1243304,
1243305,
},
["Bombenangriff, ClientScene"] = {
1243313,
},
["Aethas ist in der Nähe"] = {
1243321,
1243324,
},
["K'areshintro"] = {
1243322,
},
["Aethas ist in der Nähe (Aufräumen)"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["Manifestation der Leere"] = {
1243333,
1243591,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["Silbersonnenabkommen"] = {
1243335,
},
["Leerendurchflutung"] = {
1243336,
1258534,
1264038,
},
["Zo'ya"] = {
1243337,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Qual des Lichts"] = {
1243342,
1254235,
},
["Ungerührter Taucher"] = {
1243343,
},
["Schleierbruchflügelschlag"] = {
1243346,
1243347,
1243508,
1250171,
1250173,
},
["Abflug"] = {
1243349,
},
["Florale Phänomene"] = {
1243352,
},
["Banner des Zwergendistrikts sammeln"] = {
1243353,
},
["Grummelschlafsack sammeln"] = {
1243354,
},
["Hauerbewehrten Kerzenhalter sammeln"] = {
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
["Prachtvollen elfischen Wandvorhang sammeln"] = {
1243360,
},
["Dekanter aus der Mördergasse sammeln"] = {
1243361,
},
["Thalassischen Sonnenwein mit Selbstausschank sammeln"] = {
1243362,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Gegner-Hacking I"] = {
1243365,
},
["Gegner-Hacking II"] = {
1243366,
},
["Gegner-Hacking III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["Mulchen!"] = {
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
["Schattenfürst Vesheen ausspionieren"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Schallende Wut"] = {
1243405,
1243408,
1243447,
1255485,
1261976,
1262063,
1265855,
},
["Zu Phase 02 springen"] = {
1243406,
},
["Verschlingender Satz"] = {
1243409,
1243470,
1243473,
},
["Zu Phase 03 springen"] = {
1243410,
},
["Warplanzenstoß"] = {
1243411,
},
["Zu finaler Phase springen"] = {
1243420,
},
["Gnomisches dampfgetriebenes Bett sammeln"] = {
1243422,
},
["Gnomischen Zahnradtisch sammeln"] = {
1243423,
},
["Doppelzahnradtisch sammeln"] = {
1243424,
},
["Karamell-Minze-Nudelgericht sammeln"] = {
1243425,
},
["Teetasse des eleganten Dracthyrs sammeln"] = {
1243426,
},
["Dekorativen Gluthonigtopf sammeln"] = {
1243427,
},
["Dornischen Steinebraten in Scheiben sammeln"] = {
1243428,
},
["Käseähnlichen Gastfreundschaftsziegel der Irdenen sammeln"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Elegante Kissenrolle sammeln"] = {
1243431,
},
["Phasenanschluss"] = {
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
["Kugelmeisterschaft"] = {
1243435,
1272960,
},
["Seitenschlag"] = {
1243443,
1243446,
},
["Schwur der Vergeltung"] = {
1243448,
},
["Leerenkonvergenz"] = {
1243453,
1247738,
1252112,
1270009,
1270263,
},
["Wilder Wirbel"] = {
1243462,
1243464,
1243782,
},
["Startklar machen"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Die Kriegspanzerung reiten"] = {
1243467,
},
["Kopflose Frechheit"] = {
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
["Jagd auf die Schwachen"] = {
1243482,
1243483,
1249998,
1249999,
},
["Khadgars Technik"] = {
1243492,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Krötoffelstampf"] = {
1243501,
1243521,
},
["Aegwynns Technik"] = {
1243507,
},
["Ausufernde Einsicht"] = {
1243542,
},
["Das Silbersonnenabkommen - Aufräumen"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Sengender Berg"] = {
1243556,
1243566,
1243567,
},
["Überwältigender Ansturm"] = {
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
["Verspotten"] = {
1243572,
1243959,
1286225,
1286229,
},
["Dämmergrimmluchs"] = {
1243582,
},
["Leerengeschmiedeter Aufseher"] = {
1243589,
},
["Wilder Grimmluchs"] = {
1243593,
},
["Wurzelpirschergrimmluchs"] = {
1243597,
},
["Elfenbeingrimmluchs"] = {
1243598,
},
["Widget Test"] = {
1243626,
},
["Gedankenschlagsalve"] = {
1243639,
1243642,
},
["Grummeldeckenrolle sammeln"] = {
1243650,
},
["Hohen stabilen Holzstuhl sammeln"] = {
1243651,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Geschickte Stöße"] = {
1243658,
},
["Hallende Stimme"] = {
1243660,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Verbleibender Fluch"] = {
1243673,
1243674,
},
["Kopfjagd: Die Seelenjäger"] = {
1243675,
},
["Kopfjagd: Nexuskönig Salhadaar"] = {
1243676,
},
["Kopfjagd: Schmiedeweber Araz"] = {
1243677,
},
["Kopfjagd: Schrecken der Schmiede"] = {
1243678,
},
["Kopfjagd: Dimensius der alles Verschlingende"] = {
1243679,
},
["Triumphales Säckchen mit Morgenlichtwappen des Champions"] = {
1243680,
},
["Feierliches Paket mit Morgenlichtwappen des Helden"] = {
1243682,
},
["Glorreiche Sammlung mit Morgenlichtwappen der Mythen"] = {
1243683,
},
["Kopfjagd: Loom'ithar"] = {
1243684,
},
["Tasche mit Morgenlichtwappen des Veteranen"] = {
1243685,
1272085,
},
["Säckchen mit Morgenlichtwappen des Champions"] = {
1243686,
},
["Paket mit Morgenlichtwappen des Helden"] = {
1243687,
},
["Zerbrochener Raum"] = {
1243689,
1243690,
1243692,
1243693,
1243694,
},
["Raumfragment"] = {
1243695,
1243696,
1243697,
1243698,
1243699,
},
["Aegis wird zerschlagen"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Trank der Arkanistin"] = {
1243710,
1266554,
1326902,
1326922,
1329662,
},
["Barrikade"] = {
1243715,
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["<DNT> Despawn Target"] = {
1243716,
},
["Instabile Sporen"] = {
1243725,
1243727,
1244177,
1245336,
1245337,
1245383,
},
["Spornado"] = {
1243728,
1243737,
},
["Lichtpfeil"] = {
1243733,
},
["Titel: Ganz sicher kein Kultist/Ganz sicher keine Kultistin"] = {
1243738,
},
["Unterbrechendes Beben"] = {
1243743,
},
["Permanent Feign Death (Desaturate, Void Dissolve)"] = {
1243745,
},
["Eisige Lache"] = {
1243751,
1243752,
},
["Unersättlicher Abgrund"] = {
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
["Hängende Manakohlenpfanne sammeln"] = {
1243761,
},
["Halazzis Blick"] = {
1243762,
1243764,
},
["Sporensucher"] = {
1243763,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Small Test Memento"] = {
1243778,
},
["Gnomischer Zaun"] = {
1243780,
},
["Gnomischer Zaunpfahl"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Mechanischer gnomischer Laternenmast"] = {
1243788,
},
["Perpetuum-Mobile-Kiste"] = {
1243793,
},
["Arsenalständer aus Mechagon"] = {
1243801,
},
["Nahrungsverteiler der Mechagnome"] = {
1243803,
},
["Pollen der Belebung"] = {
1243806,
},
["Tobende Raserei"] = {
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Im Wasser von Har'kuai baden"] = {
1243809,
},
["Kriegspanzerung verlassen"] = {
1243816,
},
["Parapoden von Azhiccar"] = {
1243818,
},
["Mit Halazzi sprechen"] = {
1243826,
1243827,
},
["Milbe von Azhiccar"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Milbenschmaus"] = {
1243843,
},
["Feuerholz stapeln"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Leerenlichtausbruch"] = {
1243866,
},
["Leerenernte"] = {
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
["Ruf des Waldläufergenerals"] = {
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
["Energiekugelunterdrückung"] = {
1243882,
},
["Nekrotische Hexweben"] = {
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
["Fauler Federsturm"] = {
1243900,
1249474,
1249475,
1256157,
1256247,
},
["Kraft von Azeroth"] = {
1243903,
1246714,
1246739,
},
["Large Test Memento"] = {
1243906,
},
["Tobendes Schmettern – Ziel"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Leereninvasionswetter"] = {
1243923,
},
["Trunk der Macht"] = {
1243926,
},
["Zangarpilzfläche sammeln"] = {
1243930,
},
["Gewölbte Holzbank sammeln"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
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
["Durchtriebener Faulstrunk"] = {
1243961,
},
["Strahlendes Reißen"] = {
1243963,
1243967,
},
["Federkiel eintauchen"] = {
1243971,
},
["Rüstungsset des Waldjägers anwenden"] = {
1243975,
1243976,
},
["Rüstungsset des thalassischen Spähers anwenden"] = {
1243977,
1243978,
},
["Rüstungsset des Blutritters anwenden"] = {
1243979,
1243980,
},
["Strahlender Riss"] = {
1243987,
},
["Blendender Riss"] = {
1243988,
},
["Flackerklon-Spiegelbild"] = {
1243990,
},
["Federkiel des inspirierten Schreibers"] = {
1243994,
},
["Arkane Singularität"] = {
1244001,
},
["Mördergassematerialien"] = {
1244005,
1259297,
},
["Verzerrter Ernter der Schattenwache"] = {
1244007,
1246543,
1246544,
1246545,
1246868,
},
["Chaotisches Nethertor"] = {
1244008,
1246637,
1246649,
1246837,
1246851,
},
["Aufladezeit"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["Vorratskiste von K'aresh"] = {
1244013,
},
["Tazavesh, der Verhüllte Markt, Schwerer Modus"] = {
1244018,
},
["Unvergängliche Glut"] = {
1244019,
1244022,
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Wurzelwächterornat"] = {
1244021,
},
["Verbessertes Einäschern"] = {
1244025,
},
["Gewebtes Schicksal"] = {
1244029,
1244057,
},
["Raummanipulation"] = {
1244031,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Flackerklon"] = {
1244038,
1244046,
1244050,
},
["Heilig ausblenden"] = {
1244042,
1283589,
},
["Vorratskiste der Mittler"] = {
1244065,
},
["Elixierprobenablage"] = {
1244067,
},
["Logbuch des Dockmeisters"] = {
1244068,
},
["Verbesserte Eisbarriere"] = {
1244069,
},
["Sengendes Sonnenlicht"] = {
1244070,
},
["Zolllampe der Tazaveshi"] = {
1244071,
},
["Schmuggelware"] = {
1244073,
},
["Quandrix des Kartells Xy"] = {
1244074,
},
["Raumkonsole"] = {
1244076,
},
["Rollende Schockwelle"] = {
1244077,
},
["Biokuppelmodell"] = {
1244081,
},
["Tragbarer Energiekäfig"] = {
1244082,
},
["K'aresh-Energievase"] = {
1244083,
},
["K'aresh-Runengeschoss"] = {
1244084,
},
["Astraler Stand"] = {
1244085,
1248030,
},
["Eingreifen"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Temporale Neuausrichtung"] = {
1244090,
1244092,
1244093,
},
["Überjustierte K'areshibrille"] = {
1244099,
},
["Tinte?"] = {
1244103,
},
["Kafapresse sammeln"] = {
1244104,
},
["Aegwynns Amulett"] = {
1244105,
},
["Manaseide spinnen"] = {
1244106,
},
["Medivhs Amulett"] = {
1244107,
},
["Gletscherbollwerk"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["Unsichtbarer Pfad des Phasenpirschers"] = {
1244113,
},
["Folianten der Schattenschmiedelist sammeln"] = {
1244117,
},
["Folianten der Pandarenweisheit sammeln"] = {
1244118,
},
["Folianten des Draeneiglaubens sammeln"] = {
1244119,
},
["Arbeitsnotizen des Schreibers sammeln"] = {
1244120,
},
["Gemälde \"Einladende Speisekammer\" sammeln"] = {
1244121,
},
["Gemälde \"Frucht des Arcan'dor\" sammeln"] = {
1244122,
},
["Gemälde \"Erhebt Eure Augen\" sammeln"] = {
1244123,
},
["Gemälde \"Gesunde Beschwörung\" sammeln"] = {
1244124,
},
["Gemälde \"Die Seerosen\" sammeln"] = {
1244125,
},
["Gemälde \"Zerbrochene Stufen\" sammeln"] = {
1244126,
},
["Gemälde \"Durch das Portal\" sammeln"] = {
1244127,
},
["Gemälde \"Lächelnde Sonnen\" sammeln"] = {
1244128,
},
["Gemälde \"Perspektive der Shu'halo\" sammeln"] = {
1244129,
},
["Gemälde \"Omen des Gezeitenweisen\" sammeln"] = {
1244130,
},
["Gemälde \"Schicksal allen Lebens\" sammeln"] = {
1244131,
},
["Folianten der Unverwüstlichkeit der Verlassenen sammeln"] = {
1244132,
},
["Gemälde \"Tee und Sünde\" sammeln"] = {
1244133,
},
["Gemälde \"Lichträcher\" sammeln"] = {
1244134,
},
["Offenen Folianten der Drachenhingabe sammeln"] = {
1244135,
},
["Folianten des verlorenen Drachen sammeln"] = {
1244136,
},
["Folianten der Erkenntnisse der Archäologischen Akademie sammeln"] = {
1244137,
},
["Aufzeichnungen des Schreibers der Kaheti sammeln"] = {
1244138,
},
["Folianten der Edikte der Irdenen sammeln"] = {
1244139,
},
["Breite lederbespannte Bank sammeln"] = {
1244140,
},
["Wandspiegel der Klingenschlucht sammeln"] = {
1244141,
},
["Wassertrog des Bauern sammeln"] = {
1244142,
},
["Heugefüllten stabilen Futtertrog sammeln"] = {
1244143,
},
["Gemeißelte Steinbank sammeln"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Stabile Kohlenpfanne sammeln"] = {
1244146,
},
["Straßenlaterne der Gründerspitze sammeln"] = {
1244147,
},
["Laternenmast der Gründerspitze sammeln"] = {
1244148,
},
["Stabilen Futtertrog sammeln"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Hauerbewehrte Hängeleuchte sammeln"] = {
1244151,
},
["Hornbewehrtes gebändertes Fass sammeln"] = {
1244152,
},
["Offenes hornbewehrtes gebändertes Fass sammeln"] = {
1244153,
},
["Lange Bank aus Orgrimmar sammeln"] = {
1244154,
},
["Grobe gebänderte Kiste sammeln"] = {
1244155,
},
["Offene grobe gebänderte Kiste sammeln"] = {
1244156,
},
["Play Movie (DNT)"] = {
1244159,
},
["Riesiges Auge"] = {
1244164,
1310469,
},
["Nexuseruption"] = {
1244165,
1244170,
},
["Entropische Aufruhr"] = {
1244171,
},
["Ewige Macht synchronisieren"] = {
1244172,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Forschungsförderung"] = {
1244174,
1248762,
1248763,
1248764,
},
["Tarnung des Phasentauchers"] = {
1244178,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Kristy Test"] = {
1244185,
},
["Schattenhandelsöldner"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Ensemble: Bademode der Leerenbindung"] = {
1244197,
},
["Dimensius der alles Verschlingende - Geschichtenmodus"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Astrale Belagerung"] = {
1244208,
1247731,
},
["Gesplitterter Funke des Sternenlichts"] = {
1244210,
},
["Leerenreinigung"] = {
1244220,
},
["Entsetzlicher Atem"] = {
1244221,
1244225,
1255595,
1255612,
1255979,
1257842,
1280242,
},
["Klinge des Verschlingers"] = {
1244222,
},
["Stuhlschlag"] = {
1244227,
},
["Dunkles Ultimatum"] = {
1244229,
},
["Rollende Qual"] = {
1244235,
1244237,
1277769,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Donnergratelekk"] = {
1244247,
},
["Durchbruch"] = {
1244249,
1244252,
1244265,
1244964,
},
["Arkane Belagerungsexplosion"] = {
1244251,
1244255,
},
["Gefriereindämmung"] = {
1244257,
1244294,
},
["Glutversengter Elekk"] = {
1244259,
},
["Leerengeschliffener Elekk"] = {
1244260,
},
["Legionsgeschmiedeter Elekk"] = {
1244261,
},
["Giergrube"] = {
1244262,
1244263,
},
["Xorothianische Forschung"] = {
1244266,
},
["Stechender Biss"] = {
1244267,
},
["Jademonument"] = {
1244268,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Menge verspotten"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Arsenal: Astrale Waffen"] = {
1244280,
},
["Geübtes Chaos"] = {
1244284,
},
["Besserbeißer"] = {
1244292,
},
["Süßes Leiden"] = {
1244295,
},
["Splitterschatten"] = {
1244302,
1244303,
},
["Boot fahren"] = {
1244304,
},
["Phasenleiter"] = {
1244306,
1250111,
},
["Strömende Energie"] = {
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
["Überladene Geschosse"] = {
1244329,
1277009,
},
["Fäulnis"] = {
1244332,
1244334,
1245051,
1245055,
1253222,
},
["Sonnenstrom"] = {
1244333,
1260788,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["Lichtverbrennung"] = {
1244345,
1244348,
},
["Kolossaler Wurf"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Verfluchte Tore"] = {
1244353,
1244501,
1244541,
},
["Schattenfluchflügelschlag"] = {
1244356,
1244357,
1244359,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["Kleinen Holztisch mit Tischläufer sammeln"] = {
1244372,
},
["Kleinen stabilen Holztisch sammeln"] = {
1244373,
},
["Pipe Test Repro"] = {
1244375,
},
["Nullzone"] = {
1244380,
1244390,
1244672,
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
["Resonantes Epochenandenken"] = {
1244387,
},
["Perfektioniertes Epochenandenken"] = {
1244388,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Zubeißen verfügbar"] = {
1244393,
},
["Zubeißen nicht verfügbar"] = {
1244394,
},
["Bedrohung gegenüber"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Ballistenbolzen"] = {
1244400,
1244616,
1254318,
1254320,
1254322,
},
["Ballisteneinschlag"] = {
1244401,
},
["Augenglas des Essenzjägers"] = {
1244402,
},
["Manageschmiedete Ätherzelle"] = {
1244405,
1245397,
},
["Symbiotische Äthergaze"] = {
1244406,
1245429,
1245431,
},
["Körperloser Essenzverschlinger"] = {
1244410,
1247205,
1247207,
},
["Klagelied des Todes"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Nullbruch"] = {
1244413,
},
["Verzerrter Managrimmling"] = {
1244417,
1247081,
1247297,
1247500,
1247511,
},
["Überwältigender Puls"] = {
1244419,
},
["Schülererschaffungszauber"] = {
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
["Meisterlich gefertigten Pilzpflanztrog sammeln"] = {
1244426,
},
["Versiegelten Pilzkrug sammeln"] = {
1244427,
},
["Offenen Pilzkrug sammeln"] = {
1244428,
},
["Elegantes Sitzkissen sammeln"] = {
1244429,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["Ensemble: Azurblaues Gewand des Teufelsreiters"] = {
1244438,
},
["Ensemble: Mode des fanatischen Teufelsrasers"] = {
1244440,
},
["Ensemble: Höllenfeuergewand des Teufelshäschers"] = {
1244442,
},
["Ensemble: Arkanes Gewand des Teufelshäschers"] = {
1244445,
},
["Schattenwache, zu mir!"] = {
1244448,
},
["eject (hufton)"] = {
1244450,
},
["Sozialanzeige"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Sozial erschöpft"] = {
1244458,
},
["Verbesserte Verwüstung"] = {
1244460,
},
["Die Schatten herbeirufen"] = {
1244461,
1244462,
1244464,
1244465,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Sturmarionkern"] = {
1244467,
},
["Die Schatten"] = {
1244472,
1250052,
1250943,
},
["Mit den Schatten verschmelzen"] = {
1244473,
1244477,
1244859,
},
["List des Panthers"] = {
1244475,
1280316,
1280352,
},
["Giftspeichel"] = {
1244478,
1301104,
},
["Biokuppel Al'dani"] = {
1244479,
},
["Echsenhände"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Entlassen"] = {
1244485,
1244486,
1244491,
1244492,
},
["Lehren der Man'ari"] = {
1244490,
},
["Geschmiedetes Echo"] = {
1244502,
},
["Bewegliche Schatten"] = {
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
["Blutbespritzt"] = {
1244532,
},
["Dornenzahn"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Kampfeswut"] = {
1244547,
1244550,
1244553,
},
["Himmelssplitter anbieten"] = {
1244548,
1244549,
1269912,
},
["Leerenspeichel"] = {
1244556,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["Leerenimpfung"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
},
["Mushanklößchenstapel sammeln"] = {
1244573,
},
["Kleinen Stuhl aus Orgrimmar sammeln"] = {
1244574,
},
["Teller mit Drachenkebab sammeln"] = {
1244575,
},
["Teller mit gerösteter Flussbestie sammeln"] = {
1244576,
},
["Teller mit Blütenfrüchten aus Valdrakken sammeln"] = {
1244577,
},
["Teller mit Brüffelchrippchen sammeln"] = {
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
["Rustikalen Harandartopf sammeln"] = {
1244588,
},
["Leuchtenden Fäulnispilz sammeln"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["[DNT] Test Sound Water Bubbling Bolt Medium"] = {
1244593,
},
["Kreischender Ton"] = {
1244596,
},
["Rückkehr in die Schatten"] = {
1244601,
1250857,
},
["Vielversprechende Sporen"] = {
1244614,
},
["Leerenglas"] = {
1244617,
},
["Dezimieren!"] = {
1244620,
},
["Runenfraktur"] = {
1244623,
},
["Vorsichtig ernten"] = {
1244624,
},
["Blühendes Licht"] = {
1244628,
},
["Schallschlag"] = {
1244630,
1244633,
1244634,
},
["Aufschlitzende Klauen"] = {
1244632,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["Strahlende Sucher"] = {
1244660,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["Auf gesatteltem Falkenschreiter aufsitzen"] = {
1244807,
},
["Übelriechender Atem"] = {
1244834,
1258594,
},
["Ehrenrunde"] = {
1244862,
},
["Leerenstabilisator"] = {
1244869,
},
["Feuersee"] = {
1244877,
1244885,
1244890,
1244918,
},
["Leuchtfeuer des Retters"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Zange des Veredlers"] = {
1244880,
1277820,
},
["Hammer des Veredlers"] = {
1244881,
1277821,
},
["Meißel des Veredlers"] = {
1244884,
1277822,
},
["Astrale Lorbeeren"] = {
1244887,
},
["Sphärenjäger rufen"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Partikel reiner Leere"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["Brutales Schmettern!"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["VO Testing"] = {
1244904,
},
["Runenwunde"] = {
1244906,
1244910,
},
["Runengleve"] = {
1244907,
1270858,
},
["Aufspießender Meißel"] = {
1244914,
1277824,
},
["Reißen des Veredlers"] = {
1244919,
1277823,
},
["Zerstörerisches Schnellfeuer"] = {
1244928,
},
["Geologisches Feldtagebuch"] = {
1244930,
},
["Kontrollliste für kleine Freuden"] = {
1244932,
},
["Schülerschreck"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Partikel urtümlicher Energie"] = {
1244939,
},
["Lichtpartikel"] = {
1244940,
},
["Zorn von Alythess"] = {
1244941,
1244947,
},
["Shadra beschwören"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Elegante geschnitzte Tür sammeln"] = {
1244954,
},
["Elfisches Waldrebengerüst sammeln"] = {
1244955,
},
["Shadra [DNT]"] = {
1244961,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["Anomaliesammler"] = {
1244969,
1244971,
1244973,
},
["Schreckenssumpframme"] = {
1244974,
},
["Mal von Ruvaraad"] = {
1244977,
1244983,
1244990,
},
["Anomaliegeschoss"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Nach einen Sturmhammer rufen"] = {
1244991,
},
["Signalkohlenpfanne der Pandaren sammeln"] = {
1245016,
},
["Pult des Pandarengelehrten sammeln"] = {
1245017,
},
["Bücherregal des Pandarengelehrten sammeln"] = {
1245019,
},
["Räuchergefäß des Jadetempels sammeln"] = {
1245020,
},
["Apexistor sammeln"] = {
1245021,
},
["Sockel aus Dalaran sammeln"] = {
1245023,
},
["MUTTERs titanische Kohlenpfanne sammeln"] = {
1245024,
},
["List des Weltenwanderers"] = {
1245025,
},
["Gefangenes Auge von N'Zoth sammeln"] = {
1245026,
},
["Bücherregal des Lehrensuchers sammeln"] = {
1245027,
},
["Pandarenspeisekammer sammeln"] = {
1245028,
},
["Dunkles Massaker"] = {
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1245039,
1245171,
1245203,
1246204,
1290002,
},
["Kranke Tentakel"] = {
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
["Missklang der Manifestation"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Verweilender Teufelsblick"] = {
1245090,
1245094,
1245116,
1245122,
1245163,
1245166,
1246913,
1246915,
},
["Farbbecken"] = {
1245091,
},
["Astraler Boss"] = {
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
["Improvisierter arkaner Sprengsatz"] = {
1245134,
1245136,
1245137,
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
["Verstandvernichtendes Odium"] = {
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
["Verheerung der Leere"] = {
1245153,
1245155,
},
["Ky'vezas großer Auftritt"] = {
1245156,
},
["[DNT] Shell reward"] = {
1245159,
},
["Raubtiernatur"] = {
1245173,
1245174,
1245178,
1245180,
},
["Dunkelpartikel"] = {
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
["Belastende Verderbnis"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
},
["Schauriges Streitross des kopflosen Reiters"] = {
1245197,
},
["Makabres Streitross des kopflosen Reiters"] = {
1245198,
},
["Brennendes Streitross des kopflosen Reiters"] = {
1245202,
},
["Trägt verfluchte Bildnisse"] = {
1245204,
},
["Geheiligtes Streitross des kopflosen Reiters"] = {
1245205,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
},
["Eisentor des Drachenmals sammeln"] = {
1245211,
},
["Pandarensteinpfosten sammeln"] = {
1245212,
},
["Steinernen Pandarenlaternenmast sammeln"] = {
1245213,
},
["Drachen des Roten Kranichs sammeln"] = {
1245214,
},
["Hängende Papierlaternen sammeln"] = {
1245215,
},
["Glückbringende Hängelaterne sammeln"] = {
1245216,
},
["Kochtopf von Halbhügel sammeln"] = {
1245217,
},
["Brunnen aus Pel'zin sammeln"] = {
1245218,
},
["Bank des Gasthauses Zum Glücklichen Reisenden sammeln"] = {
1245220,
},
["Drachenbrunnen des Jadetempels sammeln"] = {
1245221,
},
["Sturmbräugebräufass sammeln"] = {
1245222,
},
["Pandarenheilerteppich sammeln"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Sockel aus Katmogu sammeln"] = {
1245225,
},
["Kugel der Macht aus Katmogu sammeln"] = {
1245226,
},
["Zeitlosen Klößchenwagen sammeln"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Duellflagge der Allianz sammeln"] = {
1245229,
},
["Duellflagge der Horde sammeln"] = {
1245230,
},
["Schildwachenflagge der Silberschwingen sammeln"] = {
1245231,
},
["Flagge des Kriegshymnenklans sammeln"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Erdwühlerminenlore sammeln"] = {
1245234,
},
["Tiefbeutekristall sammeln"] = {
1245235,
},
["Deaktivierte Sphärenkanone der K'areshi sammeln"] = {
1245236,
},
["Pandarenkamin sammeln"] = {
1245237,
},
["Duellflagge des Herausforderers sammeln"] = {
1245253,
},
["Schlachtfeldbanner der Allianz sammeln"] = {
1245254,
},
["Verstärktes Allianzbanner sammeln"] = {
1245255,
},
["Schlachtfeldbanner der Horde sammeln"] = {
1245256,
},
["Verstärktes Hordebanner sammeln"] = {
1245257,
},
["Unangefochtenes Schlachtfeldbanner sammeln"] = {
1245258,
},
["Schlachtfeldflagge des Nethersturms sammeln"] = {
1245259,
},
["Ermächtigung des Berserkers sammeln"] = {
1245260,
},
["Rätselhaften lila Kristall sammeln"] = {
1245261,
},
["Ermächtigung des Heilers sammeln"] = {
1245262,
},
["Ermächtigung des Läufers sammeln"] = {
1245263,
},
["Bett des weisen Pandaren sammeln"] = {
1245264,
},
["Ermächtigung des Wächters sammeln"] = {
1245265,
},
["Chaotische Ermächtigung sammeln"] = {
1245266,
},
["Geheimnisvolle Ermächtigung sammeln"] = {
1245267,
},
["Zangarmarschenlaternenmast sammeln"] = {
1245268,
},
["Kleines Zangarpilzbeet sammeln"] = {
1245269,
},
["Robustes Zangarregal sammeln"] = {
1245270,
},
["Orangefarbenen Zangarmarschenbaum sammeln"] = {
1245272,
},
["Leuchtende Zangarpilzschale sammeln"] = {
1245273,
},
["Leuchtenden Zangarpilzbecher sammeln"] = {
1245274,
},
["Blauen Zangarmarschenbaum sammeln"] = {
1245275,
},
["Grünen Zangarmarschenbaum sammeln"] = {
1245276,
},
["Violetten Zangarmarschenbaum sammeln"] = {
1245277,
},
["Verdorrten Zangarmarschenbaum sammeln"] = {
1245278,
},
["Leuchtenden verdorrten Zangarmarschenbaum sammeln"] = {
1245279,
},
["Pulsierenden Zangarpilz sammeln"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Galaktisches leerenvernarbtes Banner sammeln"] = {
1245285,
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
["Überwältigendes Vergessen"] = {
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
["Track Pets"] = {
1245325,
1245326,
},
["Apparataktivierer"] = {
1245329,
1245331,
1245334,
1245335,
},
["Glorreiche Rechtschaffenheit"] = {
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
["Vision der Heiligkeit"] = {
1245354,
},
["Geschmückter Greif von Nordaeron"] = {
1245357,
},
["Fluggreif des Hochschamanen"] = {
1245358,
},
["Glutgefiederter Hochlandgreif"] = {
1245359,
},
["Himmelsführer der Glutschwinge"] = {
1245361,
},
["Urtümlicher Einstich"] = {
1245362,
},
["Zu einem \"Übungskampf\" herausfordern"] = {
1245366,
},
["Störrischer Brisenschreiter"] = {
1245370,
},
["[DNT] Override Spells"] = {
1245373,
},
["Arkanjäger"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Lichtblütenschlinge"] = {
1245387,
},
["Höllischer Schlitzer"] = {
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
["Zauber umkehren: Sitz 1 nutzen (Kidnap Target String ID)"] = {
1245415,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["Düsternisfeld"] = {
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
["K'areshileerenstein"] = {
1245440,
},
["[DNT] Flying Timer"] = {
1245441,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Himmlischen Schweber anpingen"] = {
1245444,
1245445,
},
["Verderbte Vernichtung"] = {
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
["[PH] Shieldbloom"] = {
1245454,
},
["Seuchensporenausbruch"] = {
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
["Bombenspore"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["Tribut des Schnitters"] = {
1245470,
1245523,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["Verhext!"] = {
1245472,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Erus' Aggression"] = {
1245477,
1245561,
},
["Fäkulenter Schleim"] = {
1245482,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Fokuslinse"] = {
1245490,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Tritt-der-aufgehenden-Sonne-Prüfung"] = {
1245502,
},
["Wirbelnder-Kranichtritt-Prüfung"] = {
1245503,
},
["Blackout-Tritt-Prüfung"] = {
1245504,
},
["Tigerklauenprüfung"] = {
1245506,
},
["Wenalos Tempotrank"] = {
1245507,
},
["Meisterschaftsstärkung"] = {
1245513,
},
["Ilomais Elixier der Gewandtheit"] = {
1245515,
},
["Nayelis kritische Salbe"] = {
1245516,
},
["Karmesinroter Leerenflieger"] = {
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
["Erlittener Schaden um 90% verringert [DNT]"] = {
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
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Pilzgedankenfäule"] = {
1245537,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Energie zurücksetzen"] = {
1245546,
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["Düsternisberührt"] = {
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
["Kristallisierte Erinnerung"] = {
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
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Waffen abbrechen"] = {
1245589,
},
["Quälendes Extrakt"] = {
1245592,
1252451,
},
["Faulige Explosion"] = {
1245593,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Stand des Nachtgeborenenhändlers sammeln"] = {
1245601,
},
["Luxusschlafsofa von Suramar sammeln"] = {
1245603,
},
["Astraler Auerochse"] = {
1245604,
},
["Büchersammlung aus Suramar sammeln"] = {
1245605,
},
["Nachtgeborenenbank sammeln"] = {
1245606,
},
["Arkweintheke sammeln"] = {
1245607,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Pigmente des Windes"] = {
1245621,
},
["Pulverdruck"] = {
1245629,
},
["Rotdornsturm"] = {
1245635,
},
["Manalilienwindstoß"] = {
1245636,
},
["Verstärkte Manifestation"] = {
1245640,
},
["Argentumwinde"] = {
1245642,
},
["Rakzahn"] = {
1245645,
1245647,
1245652,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["Im Sattel!"] = {
1245649,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Monstrosität unterdrücken"] = {
1245651,
},
["Auseinanderbauen"] = {
1245653,
},
["Lackierte Pandarenkiste sammeln"] = {
1245655,
},
["Zelt vom Gipfel der Ruhe sammeln"] = {
1245656,
},
["Zeremonienglocke von Shaohao sammeln"] = {
1245657,
},
["Elan des Jägers"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Bombensporen"] = {
1245662,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Kobold hervorbringen"] = {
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
["Fraktillus"] = {
1245688,
},
["[dnt] Mushrooms to Cauldron"] = {
1245691,
},
["Hungernde Sporen"] = {
1245696,
1245700,
1245702,
},
["Alnsicht"] = {
1245698,
1264920,
1266686,
},
["Runenstein, visuell"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Alnschleier"] = {
1245727,
1270820,
1276114,
},
["Verderbte Federn"] = {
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
["[DNT]Multi-Interrupt Initial Teleportation"] = {
1245744,
},
["Nahende Erschöpfung"] = {
1245745,
},
["Schlickfleisch"] = {
1245746,
},
["Alnstaubenergie"] = {
1245748,
},
["Seuchenhuthieb"] = {
1245749,
},
["Singularitätslinse"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["Blutiger Befehl"] = {
1245767,
1245779,
},
["Blutzoll"] = {
1245769,
},
["Seuchenwurzeleruption"] = {
1245772,
1245780,
1245790,
1245791,
},
["Leerenfäule"] = {
1245773,
},
["Jähzorn von Aspor"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Echo der Prädation"] = {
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
["Erschallen"] = {
1245825,
1245826,
1247670,
},
["Kosmische Kugel"] = {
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
["Runensteinwahl"] = {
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
["Bröckelndes Geröll"] = {
1245846,
},
["Zah'ran"] = {
1245850,
1272093,
1296394,
},
["[DNT] Cancel Aura + Clear Tracking Quest"] = {
1245853,
},
["Alnstaubessenz"] = {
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
["Fangen (Teil 1)"] = {
1245865,
1303834,
},
["Fangen (Teil 2)"] = {
1245866,
},
["Umkreisende Materie"] = {
1245874,
1245925,
1246001,
},
["Wird beschworen"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Ensemble: Schaurige Sammlung des Reiters"] = {
1245880,
},
["Halazzis kleiner Segen"] = {
1245881,
},
["Jan'alais kleiner Segen"] = {
1245884,
},
["Halazzis großer Segen"] = {
1245885,
},
["Linderung"] = {
1245891,
1245923,
},
["Laterne der Nachtgeborenen sammeln"] = {
1245894,
},
["Zaunpfahl aus Suramar sammeln"] = {
1245895,
},
["Wandleuchte aus Suramar sammeln"] = {
1245896,
},
["Sitzplatz der Shal'dorei sammeln"] = {
1245897,
},
["Großen traditionellen Teppich der Shal'dorei sammeln"] = {
1245898,
},
["Verzierten Tisch aus Suramar sammeln"] = {
1245899,
},
["Verzierten Tisch aus Suramar mit Tischläufer sammeln"] = {
1245900,
},
["Quadratischen Tisch aus Suramar sammeln"] = {
1245901,
},
["Quadratischen Tisch aus Suramar mit Tischläufer sammeln"] = {
1245902,
},
["Kleinen Tisch aus Suramar mit Tischläufer sammeln"] = {
1245903,
},
["Juwelierstisch der Nachtgeborenen sammeln"] = {
1245904,
},
["Traditionellen Teppich der Shal'dorei sammeln"] = {
1245905,
},
["Runden Teppich der Shal'dorei sammeln"] = {
1245906,
},
["Wandregal der Nachtgeborenen sammeln"] = {
1245907,
},
["Zaun aus Suramar sammeln"] = {
1245908,
},
["Eindämmungszelle aus Suramar sammeln"] = {
1245909,
},
["Straßenlaterne aus Suramar sammeln"] = {
1245910,
},
["Vorratstruhe aus Suramar sammeln"] = {
1245912,
},
["Himmelssplitter werfen"] = {
1245915,
},
["Macht des Nachtbrechers"] = {
1245916,
1254007,
},
["Niederreißen"] = {
1245922,
},
["Einstimmungskapsel"] = {
1245927,
1245936,
1245942,
},
["Niederlage"] = {
1245929,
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
["Eine kleine Hilfe"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Grenzenlos"] = {
1245947,
1249247,
1249248,
},
["Vergänglicher Segen"] = {
1245950,
},
["Kalgorg reiten"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Tapferer Kreuzzug"] = {
1245979,
1246042,
1246142,
},
["Explosive Sphären"] = {
1245980,
1245997,
1245999,
1246002,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Dornische Stein- und Käseplatte"] = {
1245993,
},
["Käseähnlicher Gastfreundschaftsziegel der Irdenen"] = {
1245994,
},
["Dornischer Steinebraten in Scheiben"] = {
1245995,
},
["Echos"] = {
1245996,
},
["Funguszorn"] = {
1245998,
},
["Versteckten Schatz aufschließen"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["Lichtglut"] = {
1246008,
},
["Leerenglut"] = {
1246009,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Masse verlieren"] = {
1246020,
},
["Kraft verlieren"] = {
1246021,
},
["Abgestimmter Ausfluss"] = {
1246022,
},
["Zerschmetterte Erscheinung"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Ensemble: Makabre Sammlung des Reiters"] = {
1246036,
},
["Schwärendes Verwunden"] = {
1246038,
},
["Ensemble: Brennende Sammlung des Reiters"] = {
1246039,
},
["Ensemble: Geheiligte Sammlung des Reiters"] = {
1246041,
},
["Voller Antrieb"] = {
1246044,
1246048,
},
["Omegagetrieben"] = {
1246053,
},
["Quintessenz"] = {
1246056,
1246094,
1246463,
1260753,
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
["Befehl: Dominanz ausüben"] = {
1246061,
1246164,
1246253,
},
["Abyssische Stangenwaffe"] = {
1246065,
1246068,
},
["Abyssischer Klingensturm"] = {
1246066,
1246067,
},
["Fenster aus Suramar sammeln"] = {
1246069,
},
["Offenes Zelt der Shal'dorei sammeln"] = {
1246070,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Skelettdrachenkopf der Volltrefferhütte sammeln"] = {
1246075,
},
["Rissling"] = {
1246076,
},
["Zorn von Silbermond"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Tiefenforscherhauptquartier"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["Kristallfragment"] = {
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
["Loyalität"] = {
1246099,
1247773,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Vereesa Signal geben"] = {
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
["Die echolose Flamme"] = {
1246116,
1246220,
1246251,
1255177,
},
["Tadelung des Lichts"] = {
1246117,
1246121,
},
["Todesereignismanager"] = {
1246119,
},
["Stasis von Suramar"] = {
1246123,
},
["Kreischender Quarz"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Ruf von Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["Ruf der Blüte"] = {
1246128,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Schattenklonschwächung"] = {
1246130,
},
["Ruf von Al'Akir"] = {
1246131,
},
["Rissschleier"] = {
1246132,
},
["Floraschwung"] = {
1246141,
},
["Berührung der Vergessenheit"] = {
1246143,
1246145,
},
["Bindung entfernen"] = {
1246144,
},
["Dornenrüstung"] = {
1246146,
1246147,
1260798,
1260799,
},
["Alnstaubaufruhr"] = {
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
["Heilender Nebel"] = {
1246150,
},
["Za'hran beschwören"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
},
["Wildwurzelweben"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263720,
1263741,
1263759,
},
["Erneut besessen"] = {
1246159,
},
["Leerenwoge"] = {
1246160,
1246161,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Kühnglut"] = {
1246166,
},
["Brennende Bildnisse"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Entropische Auflösung"] = {
1246175,
1247907,
1254018,
1254019,
},
["Echo der Erinnerung"] = {
1246176,
},
["Echo der gespeicherten Erinnerung"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Zielattrappe der Pandaren sammeln"] = {
1246181,
},
["Aura der Besserung"] = {
1246184,
1246221,
},
["Flackertor aktiviert"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Brutales Zuschnappen"] = {
1246209,
},
["Wurzelpeitsche"] = {
1246212,
},
["Frostschmetterer"] = {
1246216,
},
["Manaknistern"] = {
1246217,
},
["Plötzlicher Schrecken"] = {
1246218,
},
["Umbralbrand"] = {
1246219,
},
["Überspringende Stromladung"] = {
1246222,
},
["Quälendes Flüstern"] = {
1246223,
1250492,
},
["Erstickende Stürme"] = {
1246226,
},
["Erschütternder Frost"] = {
1246232,
},
["Verrottendes Gebrechen"] = {
1246234,
},
["Schwelender Schatten"] = {
1246235,
},
["Beschworener Fallenbot"] = {
1246236,
},
["Beschworener Leerenpirscher"] = {
1246237,
},
["Beschworener Kriecher"] = {
1246238,
},
["Beschworener Kriegsbär"] = {
1246239,
},
["Beschworener Sturm"] = {
1246240,
},
["Beschworener Drachenfalke"] = {
1246241,
},
["Beschworener Hainkrabbler"] = {
1246242,
},
["Beschworene Lichtbrut"] = {
1246243,
},
["Beschworenes Leergespenst"] = {
1246244,
},
["Beschworener Leerwandler"] = {
1246245,
},
["Beschworener Ghul"] = {
1246246,
},
["Beschworener Manageist"] = {
1246247,
},
["Beschworener Drustspringer"] = {
1246248,
},
["Beschworener Schatten"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
},
["Traditionellen Braufestkrug sammeln"] = {
1246265,
},
["Zielattrappe der Venthyr sammeln"] = {
1246266,
},
["Drakonischen Steintisch sammeln"] = {
1246267,
},
["Fünfeckigen Steintisch sammeln"] = {
1246268,
},
["Wandleuchte aus Valdrakken sammeln"] = {
1246269,
},
["Gebändertes Fass aus Valdrakken sammeln"] = {
1246270,
},
["Vorratstruhe aus Valdrakken sammeln"] = {
1246271,
},
["Lange Vorratstruhe aus Valdrakken sammeln"] = {
1246272,
},
["Zaun aus Valdrakken sammeln"] = {
1246273,
},
["Zaunpfahl aus Valdrakken sammeln"] = {
1246274,
},
["Grüne Vase aus Valdrakken sammeln"] = {
1246275,
},
["Gartenbrunnen aus Valdrakken sammeln"] = {
1246276,
},
["Teleskop aus Thaldraszus sammeln"] = {
1246277,
},
["Drakonisches Nistbett sammeln"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Kronleuchter aus Valdrakken sammeln"] = {
1246280,
},
["Folianten des fleißigen Dracthyrs sammeln"] = {
1246281,
},
["Literatur des blauen Drachenschwarms sammeln"] = {
1246282,
},
["Literatur des grünen Drachenschwarms sammeln"] = {
1246283,
},
["Literatur des roten Drachenschwarms sammeln"] = {
1246284,
},
["Runden drakonischen Teppich sammeln"] = {
1246285,
},
["Nicht tödlichen Einarmigen Banditen sammeln"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Den großen Hort sammeln"] = {
1246288,
},
["Portal zur Verdammnis sammeln"] = {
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
["Mini-Ärzteteam beschwören"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Medikalisieren"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Mini-Ärzteteam"] = {
1246320,
1246321,
},
["Spotlight (Scaled to Creature)(50% Alpha)"] = {
1246322,
},
["Phasenschneider"] = {
1246323,
1246324,
1246328,
1247713,
},
["Phasenflieger"] = {
1246325,
},
["Gedemütigt!"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Zweite Vision"] = {
1246331,
1246449,
},
["Dritte Vision"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Meddy beschwören"] = {
1246335,
},
["Knopf gedrückt"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Hordentiefen"] = {
1246340,
},
["Allianztiefen"] = {
1246341,
},
["Kinder verstecken lassen"] = {
1246342,
},
["Phasenbluttrank"] = {
1246344,
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Leerenverbindung"] = {
1246349,
1246350,
},
["Hunger aus dem Jenseits"] = {
1246357,
1248322,
},
["Galvanischer Schuss"] = {
1246359,
},
["Straßenweise"] = {
1246366,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Phasenjagd"] = {
1246369,
1246371,
},
["Morta'ka eingedämmt"] = {
1246370,
},
["Erweckt die Lichtblüte"] = {
1246372,
1246382,
1246527,
1246559,
},
["Überreste der Eroberung"] = {
1246374,
},
["Überreste der Entropie"] = {
1246375,
},
["Halb geschmiedete Klinge"] = {
1246376,
1257506,
},
["Herz des Verschlingers"] = {
1246377,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Lichtblütenbefleckt"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Nullreaktion"] = {
1246446,
},
["Erste Vision"] = {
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
["Risshieb"] = {
1246461,
1246462,
1258401,
},
["Dornbuschklinge"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Autorität des Himmels"] = {
1246481,
},
["Arkanomatrixsieb-Klangpirscher"] = {
1246489,
1246511,
},
["Dornenschritt"] = {
1246492,
1255669,
1255673,
1255674,
1255675,
1255676,
1255748,
1318772,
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
["Ultimative Klarheit"] = {
1246517,
1250548,
1250581,
},
["Nicht so astig"] = {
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
["Arkansiegel"] = {
1246530,
1246531,
},
["[DNT]hit by soul orb"] = {
1246532,
},
["Entropische Einheit"] = {
1246536,
1246537,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Nullbindung"] = {
1246541,
1246542,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Himmelsschocker"] = {
1246552,
1246755,
},
["Gemäßigte Seele"] = {
1246555,
},
["Spontane Immolation"] = {
1246556,
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["Umarmung der Sense"] = {
1246558,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
},
["Ewige Pflicht"] = {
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
["Mechabombe"] = {
1246575,
1246722,
},
["Implodierende Leere"] = {
1246576,
1246723,
},
["Nalorakks Gebrüll"] = {
1246578,
1246725,
},
["Leitendes Totem"] = {
1246579,
1246726,
},
["Herzsuchende Pfeile"] = {
1246581,
1246727,
},
["Bindende Wurzeln"] = {
1246582,
1246728,
},
["Plötzliche Eiskälte"] = {
1246586,
1246732,
},
["Wildes Mana"] = {
1246587,
1246733,
},
["Berstende Dornen"] = {
1246588,
1246734,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Konzentrierter Lichtstrahl"] = {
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
["Himmelsschnitzer"] = {
1246610,
1246758,
},
["Arkane Präzision"] = {
1246611,
1246757,
},
["Energiesplitter"] = {
1246612,
1246754,
},
["Tiefgrüner Befehl"] = {
1246617,
1246618,
1255371,
1255372,
1280661,
},
["Arsenal: Verwitterte Ausrüstung des Schattenhammers"] = {
1246619,
},
["Manasog überladen"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
},
["Wut des Waldes"] = {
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
["[DNT] 12.1.7 GM3 - System - Attributes"] = {
1246635,
},
["[DNT] 12.1.7 GM3 - System - Antiquarian"] = {
1246636,
},
["[DNT] Free Captive"] = {
1246638,
},
["Hellsehen aktivieren"] = {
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
["Yu'relens Elixier"] = {
1246655,
},
["Heilfläschchen"] = {
1246659,
},
["Lichtsaft"] = {
1246660,
1246753,
},
["Rend [DNT]"] = {
1246662,
},
["Infizierte Flügelspitzen"] = {
1246666,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Fokustrank"] = {
1246673,
1246702,
1293868,
},
["Blutiger Katalysator"] = {
1246674,
1251465,
1332061,
},
["Magische Tinktur"] = {
1246676,
},
["Trank des Wissens"] = {
1246679,
1296729,
1331902,
},
["Sprudelndes Gebräu"] = {
1246688,
1251425,
},
["Energietrank"] = {
1246707,
1319562,
1319597,
},
["Verängstigt."] = {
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
["Überzeugen"] = {
1246748,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Meisterschaft: Einfrieren und Zertrümmern"] = {
1246752,
},
["Magische Fessel"] = {
1246756,
1246997,
1247000,
1247001,
},
["Restleere"] = {
1246759,
},
["Verderbnis messen"] = {
1246762,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Vor Kurzem überprüft"] = {
1246770,
},
["Verderbt!"] = {
1246771,
},
["[DNT]hit by soul orb(current target)"] = {
1246772,
},
["Splitterimpuls"] = {
1246775,
1250008,
},
["Geisterblumentee"] = {
1246776,
1247739,
},
["Lagertisch der Klingenschlucht sammeln"] = {
1246777,
},
["Azurblauer Leerenflieger"] = {
1246781,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Gewandung des Lichtschreiters"] = {
1246785,
},
["Stellarkern"] = {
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
["Temporaler Riss"] = {
1246796,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Heka'tamos beschwören"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Verbessertes Zertrümmern"] = {
1246811,
},
["Leerenspore"] = {
1246813,
},
["Der Eine Ring"] = {
1246815,
},
["Schrank der Unverwundbarkeit"] = {
1246818,
},
["Sengendes Magma"] = {
1246821,
1246825,
},
["Endstation (Saison 3)"] = {
1246824,
},
["Kniesuchpfeil"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Verwelkte Pflanze - Peitscher"] = {
1246830,
},
["Pionier der Schattenwache"] = {
1246835,
},
["Stiefel der schnellen Blendung"] = {
1246841,
1246844,
},
["Arkane Barriere überladen"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Blühende Dornenranken"] = {
1246849,
1246852,
},
["Deck verschiedener Dinge"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fixieren antäuschen"] = {
1246857,
1246880,
},
["Essenz der Lichtblüte"] = {
1246858,
1246866,
1247036,
1247160,
1308388,
},
["Martinsfuror"] = {
1246861,
1246863,
},
["Void Elf Destroy Cannon [DNT]"] = {
1246864,
},
["Verwelkte Pflanze herausziehen"] = {
1246867,
},
["Akil'zon, Loa des Sieges"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Glas mit endloser Mayonnaise"] = {
1246876,
1246879,
},
["Beute überwältigen"] = {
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
["Einfluss der Trauer"] = {
1246887,
},
["Schattenhafte Amillarsphäre der Ren'dorei"] = {
1246889,
},
["Juwelenbesetzte Lyra der Sin'dorei"] = {
1246891,
},
["Funkelnde Hochgeborenenstatue"] = {
1246892,
},
["Nachbildung: Wandbild der Haranir"] = {
1246893,
},
["Leuchtendes Stundenglas der Sin'dorei"] = {
1246894,
},
["Glänzende Phönixharfe"] = {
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
["Belebte Hacke der Sin'dorei"] = {
1246902,
},
["Postarchiv der Ren'dorei"] = {
1246903,
},
["Quell des schimmernden Wassers"] = {
1246905,
},
["Belebter Hammer der Sin'dorei"] = {
1246906,
},
["Verzauberter Foliant thalassischer Magie"] = {
1246907,
},
["Wurzelflammenlagerfeuer"] = {
1246908,
},
["Thalassischer Sonnenwein mit Selbstausschank"] = {
1246909,
},
["Strahlender Nebel"] = {
1246910,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Fesselnde Verhexung"] = {
1246914,
},
["Schickes Kissen aus Silbermond"] = {
1246919,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Infusionspylonen"] = {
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
["Flusszustand"] = {
1246922,
1249540,
1331597,
},
["Ensemble: Zeremonielle Sammlung von Bronzebart"] = {
1246924,
},
["Ensemble: Zeremonielle Sammlung des Sprechers"] = {
1246928,
},
["Satteltasche des Leerenschreiters"] = {
1246929,
},
["Halazzi, Loa der Jagd"] = {
1246931,
},
["Jan'alai, Loa der Magie"] = {
1246932,
},
["Nalorakk, Loa des Krieges"] = {
1246933,
},
["Kulzi, Loa der Medizin"] = {
1246934,
},
["Filo, Loa der Kindheit"] = {
1246935,
},
["Pahk, Loa der Tiefen"] = {
1246936,
},
["Geprägter Fellteppich der Sin'dorei"] = {
1246937,
},
["Ledergebundenes Wandregal der Haranir"] = {
1246938,
},
["Himmelbett der Haranir"] = {
1246939,
},
["Einfacher Tisch der Haranir"] = {
1246940,
},
["Bestickter Haranirteppich"] = {
1246941,
},
["Robuster Haranirstuhl"] = {
1246942,
},
["Vornehmes Lederkissen der Haranir"] = {
1246943,
},
["Mot'amra, Loa der Pestilenz"] = {
1246944,
},
["Arkanoemitter bestücken"] = {
1246945,
},
["Ensemble: Zeremonielle Sammlung von Wildhammer"] = {
1246946,
},
["Arkanowoge"] = {
1246947,
},
["Ensemble: Zeremonielle Sammlung des Dunkeleisens"] = {
1246951,
},
["Blühende Galle"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
1285885,
1285892,
},
["Abysschlick"] = {
1246955,
},
["Urtümliches Echo"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Ping – Schleimkombi"] = {
1246962,
},
["Psychischer Schleier"] = {
1246965,
1246968,
},
["Umbralessentia"] = {
1246966,
},
["Schließkiste aus Sturmwind sammeln"] = {
1246969,
},
["Großen Holztisch aus Sturmwind sammeln"] = {
1246970,
},
["Holzbank aus Sturmwind sammeln"] = {
1246971,
},
["Holzhocker aus Sturmwind sammeln"] = {
1246972,
},
["Holztisch aus Sturmwind sammeln"] = {
1246973,
},
["Felsbrocken mit runder Oberfläche sammeln"] = {
1246974,
},
["Flachen Felsbrocken sammeln"] = {
1246975,
},
["Hügelfelsbrocken sammeln"] = {
1246976,
},
["Augen verbunden"] = {
1246980,
},
["Giftspeersalve"] = {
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
["Vorbote der Endzeit"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Verschmelzende Leere"] = {
1247018,
},
["Gerufen"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Überschüssige Nova"] = {
1247029,
},
["Seil einholen"] = {
1247034,
},
["Floreszenzausbruch"] = {
1247039,
},
["Astalors Herausforderung"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Hyperinfusion"] = {
1247045,
},
["Floreszenzschild"] = {
1247050,
},
["Macht der Lichtblüte"] = {
1247052,
},
["Frostiger Fokus"] = {
1247055,
},
["Elektrisierende Tentakel"] = {
1247056,
1247057,
},
["Translokator"] = {
1247065,
1247079,
},
["Wegweiser der Gründerspitze sammeln"] = {
1247068,
},
["Ziergleve der Kaldorei sammeln"] = {
1247069,
},
["Grummel-Kafaraffinerie sammeln"] = {
1247070,
1262463,
},
["Grummelzelt sammeln"] = {
1247071,
},
["Stapel Kafatassen sammeln"] = {
1247072,
},
["Kafasahnekännchen sammeln"] = {
1247073,
1262469,
},
["Aufsteller des Zauberkastens sammeln"] = {
1247074,
1262470,
},
["Dalaran-Kafatisch sammeln"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Stasispylon"] = {
1247083,
},
["Leerenwirbelwind"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Frostkegel"] = {
1247090,
},
["Von Schatten umhüllt"] = {
1247091,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["Geschenk des Technomanten"] = {
1247093,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Wandbild malen"] = {
1247108,
},
["Niedlich?"] = {
1247128,
},
["Gruselig?"] = {
1247129,
},
["Effiziente Gebete"] = {
1247131,
},
["Verwandlungsritual"] = {
1247134,
},
["Wurzellieferung!"] = {
1247135,
},
["Wurzeln Ruillas Willen unterwerfen"] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Spielercharakteraura"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Beute abschlachten"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Trauer zurückgeben"] = {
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
["[DNT] Hidden Altar - Door Visual"] = {
1247184,
},
["Verbrannten Peitscher heilen"] = {
1247185,
},
["Erschütternder Pfeil"] = {
1247196,
1247197,
},
["Das Land besänftigen"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["Fraktalklaue"] = {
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
["[DNT] Wastes Sparkle"] = {
1247250,
},
["Von der Natur beschützt"] = {
1247255,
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
["Russulas Anrufung"] = {
1247270,
},
["Wurzel der Welt"] = {
1247271,
},
["On'ohias Ruf"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Hoffnung des Himmels"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Läuternder Strahl"] = {
1247282,
},
["Chaos des Zeitläufers"] = {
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
["Trommel der erneuerten Bande"] = {
1247311,
1247625,
1247626,
1247627,
1247628,
1247951,
1269166,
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
["Fassständer aus Sturmwind sammeln"] = {
1247323,
},
["Geflochtenen Korb aus Westfall sammeln"] = {
1247324,
},
["Pavillon aus Sturmwind sammeln"] = {
1247325,
},
["Rankgerüst und Becken aus Sturmwind sammeln"] = {
1247326,
},
["Bewachsenen Torbogen aus Sturmwind sammeln"] = {
1247327,
},
["Hölzernes Plumpsklo sammeln"] = {
1247328,
},
["Regal des Kaldoreischreibers sammeln"] = {
1247329,
},
["Grillparty-Lagerfeuer sammeln"] = {
1247331,
},
["Sukkulente Palme der Klingenschlucht sammeln"] = {
1247332,
},
["Kampfkaktus der Klingenschlucht sammeln"] = {
1247333,
},
["Steppenläufer der Klingenschlucht sammeln"] = {
1247334,
},
["Palme der Klingenschlucht sammeln"] = {
1247335,
},
["Blaubeerbusch aus Nagrand sammeln"] = {
1247336,
},
["Funkienbusch des Brachlands sammeln"] = {
1247337,
},
["Feuerspeerbaum aus Azshara sammeln"] = {
1247338,
},
["Zähe Grasfläche der Klingenschlucht sammeln"] = {
1247339,
},
["Blühenden Kaktus aus Durotar sammeln"] = {
1247340,
},
["Akazie der Klingenschlucht sammeln"] = {
1247341,
},
["Ninarupa aus Elwynn sammeln"] = {
1247342,
},
["Gobbaum der Klingenschlucht sammeln"] = {
1247343,
},
["Sommerastern sammeln"] = {
1247344,
},
["Rosafarbenes Klingenschluchtkraut sammeln"] = {
1247345,
},
["Düsterrose sammeln"] = {
1247346,
},
["Dämmerbeerenbusch sammeln"] = {
1247347,
},
["Schattengebüsch des Dämmerwalds sammeln"] = {
1247348,
},
["Kriechenden Gitterefeu sammeln"] = {
1247349,
},
["Maulbeerbusch des Dämmerwalds sammeln"] = {
1247350,
},
["Geisterblüte sammeln"] = {
1247351,
},
["Rosafarbene gilnearische Rose sammeln"] = {
1247352,
},
["Morgenrotbusch aus Silbermond sammeln"] = {
1247353,
},
["Blühende Grünfläche der Gründerspitze sammeln"] = {
1247354,
},
["Herbstlaubhaufen sammeln"] = {
1247355,
},
["Jungen Kastanienbaum sammeln"] = {
1247356,
},
["Flammengebüsch der Klingenschlucht sammeln"] = {
1247357,
},
["Drakonischen Gedenkstein sammeln"] = {
1247358,
},
["Großen Spiegel des Drachen sammeln"] = {
1247359,
},
["Steinhocker aus Valdrakken sammeln"] = {
1247360,
},
["Goldenen Thron aus Valdrakken sammeln"] = {
1247361,
},
["Teeservice des eleganten Dracthyrs sammeln"] = {
1247362,
},
["Drachenhorttruhe sammeln"] = {
1247363,
},
["Marktzelt aus Valdrakken sammeln"] = {
1247364,
},
["Elfische Holztruhe sammeln"] = {
1247365,
},
["Schwarzkern"] = {
1247370,
1247375,
},
["Von Nalorakk auserwählt"] = {
1247374,
1267088,
1282836,
},
["Instabiles Totem"] = {
1247376,
1247516,
1306890,
1306893,
1309924,
1309925,
},
["Schleimiges Xylem"] = {
1247377,
1247644,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["Werkbank aus Sturmwind sammeln"] = {
1247389,
},
["Schreiberpult aus Nordhain sammeln"] = {
1247390,
},
["Juwelierszelt sammeln"] = {
1247391,
},
["Hölzerne Hundehütte sammeln"] = {
1247392,
},
["Bett des Allianzsoldaten sammeln"] = {
1247393,
},
["Händlerwagen aus Sturmwind sammeln"] = {
1247394,
},
["K'aresh-Weltquest"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portal zum Immersangwald"] = {
1247406,
},
["Portal nach Z2"] = {
1247407,
},
["Portal nach Z3"] = {
1247408,
},
["Portal nach Z4"] = {
1247409,
},
["Portal in den Spaß"] = {
1247410,
},
["Wurzelfäule"] = {
1247411,
},
["[DNT] Brain Channel - Nature Beam"] = {
1247414,
},
["Geschwächte Beute"] = {
1247415,
},
["Roter Schleier, bereit"] = {
1247421,
},
["Kühnlohe"] = {
1247422,
},
["Nullverzehrung"] = {
1247424,
},
["Kalter, scharfer Stahl"] = {
1247492,
},
["Untergangsprophet"] = {
1247499,
1253676,
1264087,
1265768,
},
["Untergangsprophetenphase"] = {
1247502,
},
["Lichtblütenstrahl"] = {
1247513,
1260803,
1285894,
},
["Üble Wurzel"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Seelenhäppchen"] = {
1247523,
},
["Sphärenzauberei"] = {
1247525,
},
["[DNT] Rootways - Portal"] = {
1247530,
},
["[DNT] Rootway Burst - Portal"] = {
1247532,
},
["Lichtblütenexplosion"] = {
1247536,
},
["Dämonischer Instinkt"] = {
1247538,
},
["Kristalline Brechung"] = {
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
["Erneuerter kritischer Trefferwert"] = {
1247568,
},
["Erneuertes Tempo"] = {
1247569,
},
["Erneuerte Meisterschaft"] = {
1247570,
},
["Erneuerte Vielseitigkeit"] = {
1247571,
},
["Nadia befreien"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Akil'zons Klarheit"] = {
1247577,
1301768,
},
["Halazzis Schnelligkeit"] = {
1247578,
},
["Jan'alais Wärme"] = {
1247579,
},
["Nalorakks Entschlossenheit"] = {
1247580,
},
["Arkanomatrixklang nimmt ab"] = {
1247585,
},
["Servieren"] = {
1247588,
1291417,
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
["Gravitationswelle"] = {
1247611,
1247612,
1250836,
1250838,
},
["Transmogrifikationsset anlegen"] = {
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
["Shadras Geschenk"] = {
1247624,
1248161,
},
["Stern im Glas"] = {
1247632,
1247681,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Eternus' Prüfung: Sande der Zeit"] = {
1247636,
1247643,
},
["Blütendornensalve"] = {
1247641,
1260790,
},
["Adarus' Ersatzaugenbinde"] = {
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
["Entspannenden goblinischen Strandstuhl mit Getränkehalter sammeln"] = {
1247660,
},
["Hocker von Amirdrassil sammeln"] = {
1247661,
},
["Bomber des Braufests"] = {
1247662,
},
["Hübsches elfisches Regal sammeln"] = {
1247666,
},
["Lichtsporenschuss"] = {
1247669,
},
["Ich sehe... rein gar nichts"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Kunstfertige Teleportfalle"] = {
1247687,
1247690,
},
["Modern"] = {
1247688,
},
["Harandar schützen und heilen"] = {
1247696,
},
["Verscheucht"] = {
1247701,
},
["Morataris Berechnung"] = {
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
["Aufholerfahrung löschen"] = {
1247718,
},
["Aufholerfahrung von The War Within starten"] = {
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
["Reifwirker"] = {
1247743,
},
["Schlechtwetter"] = {
1247744,
},
["Ensemble: Plattenrüstung des leerenvernarbten Hauptmanns"] = {
1247748,
},
["Ensemble: Schlachtrüstung des leerenvernarbten Hetzers"] = {
1247749,
},
["Ensemble: Tracht der leerenvernarbten Klinge"] = {
1247750,
},
["Ensemble: Wickel des leerenvernarbten Sehers"] = {
1247751,
},
["Eternus' Prüfung: Manifestierte Zeitwege"] = {
1247752,
1247755,
},
["Manifestierte Zeitwege"] = {
1247757,
1247758,
1247760,
1247761,
1255767,
},
["Gletschereinstimmung"] = {
1247759,
},
["Zeitwege destabilisieren"] = {
1247762,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Zeit destabilisieren"] = {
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
["Verbesserter Hagel"] = {
1247769,
},
["Ensemble: Bündel astraler Umhänge"] = {
1247772,
},
["Ende des Winters"] = {
1247775,
1280757,
},
["Ensemble: K'areshibänder-Vorrat"] = {
1247776,
},
["Kometenhagel!"] = {
1247778,
},
["Ensemble: Astrale Schärpensammlung"] = {
1247779,
},
["Zaun aus Elwynn sammeln"] = {
1247780,
},
["Zaunpfahl aus Elwynn sammeln"] = {
1247781,
},
["Essenswagen aus Goldhain sammeln"] = {
1247782,
},
["Kerzenhalter des Städtewanderers sammeln"] = {
1247783,
},
["Fass aus Nordhain sammeln"] = {
1247784,
},
["Hölzerne Vorratstruhe sammeln"] = {
1247785,
},
["Zeichentisch des Architekten sammeln"] = {
1247786,
},
["Waffenständer aus Sturmwind sammeln"] = {
1247787,
},
["Grasfläche von Elwynn sammeln"] = {
1247788,
},
["Grasfleck von Elwynn sammeln"] = {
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
["Präparierten Schaufelhauerkopf von Nesingwary sammeln"] = {
1247793,
},
["Präparierten Elchkopf von Nesingwary sammeln"] = {
1247794,
},
["Leerenverderbten Rundbau sammeln"] = {
1247795,
},
["Groben Holzstuhl sammeln"] = {
1247796,
},
["Kleine Grasfläche von Elwynn sammeln"] = {
1247797,
},
["[DNT] Hex Glow"] = {
1247801,
},
["Pulsierendes Echo"] = {
1247802,
},
["Hungrigen Söldner beschwören"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["Kotzplosion"] = {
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
["Abstoßendes Echo"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["Stabilisierte Zeit"] = {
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
["Zurzeit angelegte Transmogrifikationen löschen"] = {
1247917,
},
["Komische Leereneinblendung + Puff"] = {
1247918,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Umbralpeitsche"] = {
1247937,
1248006,
1248007,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portal zur Hassspitze"] = {
1247954,
1247959,
},
["Bürde des Verlusts"] = {
1247957,
},
["Verlust zurückgeben"] = {
1247958,
},
["Untergangsprophet: Option 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Untergangsprophet: Option 2"] = {
1247968,
},
["Untergangsprophet: Option 3"] = {
1247969,
},
["[DNT] Healing Wave"] = {
1247970,
},
["Lichtgezeichnete Flamme"] = {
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
["Mikroquell sammeln"] = {
1247977,
1247986,
},
["Eternus' Prüfung: Ewigkeitsdämmerung"] = {
1247979,
1247980,
},
["Übereifer"] = {
1247982,
},
["Ewigkeitsdämmerung"] = {
1247983,
},
["Auferstandener Geist"] = {
1247992,
1247995,
1247996,
1248005,
},
["Motivierter Mörder"] = {
1247993,
},
["Eternus' Prüfung: Zwielichtreflexionen"] = {
1247994,
1248051,
},
["Kühlkörper"] = {
1248002,
},
["Dunkler Terminus"] = {
1248009,
},
["Doppelzauberadept"] = {
1248014,
},
["Astrale Erkundung"] = {
1248015,
},
["Explosionsradius"] = {
1248016,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Stinkstiefel"] = {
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
["Reparaturprotokolle verfügbar"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Goldwolkenschlangen-Schatztruhe sammeln"] = {
1248037,
},
["Aufholwahl"] = {
1248038,
},
["Waffenständer der Fünf Sonnenaufgänge sammeln"] = {
1248039,
},
["Geräucherten Fisch vom Schrein der Fünf Sonnenaufgänge sammeln"] = {
1248040,
},
["Eintopfwagen der Familie Eisentatz sammeln"] = {
1248041,
},
["Eiserne Blendlaterne sammeln"] = {
1248042,
},
["Laternenmast aus Sturmwind sammeln"] = {
1248043,
},
["Nachbildung: Teufelsblutaltar sammeln"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Planungstisch der Fünf Sonnenaufgänge sammeln"] = {
1248046,
},
["Banner der Schwarzen Ernte sammeln"] = {
1248047,
},
["Folianten beschwören"] = {
1248048,
1257537,
},
["Im Folianten nachsehen"] = {
1248049,
1255165,
},
["Kugelbrecher"] = {
1248052,
},
["Zwielichtreflexionen"] = {
1248053,
1248054,
1249912,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Verschmolzene Essenz"] = {
1248064,
},
["Translokationsschub"] = {
1248066,
},
["Portal zur Kummerspitze"] = {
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
["Prachtgewand des Salzmantelfreibeuters"] = {
1248104,
},
["Netherverzerrter Setzling"] = {
1248105,
1248107,
1248307,
},
["Faser herausziehen"] = {
1248106,
},
["Blutvertrag"] = {
1248108,
1248109,
1249932,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["Instabile Singularität"] = {
1248112,
1248116,
1248121,
1248130,
1263984,
1264188,
1264191,
1282770,
},
["Portal zur Grube der Bosheit (Dungeon: Arena der Leerennarbe)"] = {
1248113,
1248117,
},
["Zwielichtspion"] = {
1248114,
},
["\"Vorbotin\" starten"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
1248125,
},
["Mit Blut bezahlt"] = {
1248126,
},
["Heilige Einblendung + Puff"] = {
1248127,
},
["Bleibt ein wenig - Familiendrama"] = {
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
["Lichtspurt"] = {
1248158,
},
["Beute behindern"] = {
1248159,
},
["Was gibt’s zum Essen"] = {
1248164,
},
["Klostergong sammeln"] = {
1248166,
},
["Bücherregal der Schreckensnarbe sammeln"] = {
1248167,
},
["Podium der Schreckensnarbe sammeln"] = {
1248168,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["Dolch im Rachen"] = {
1248172,
1249933,
},
["Zornige Tikimaske sammeln"] = {
1248176,
1306499,
},
["Geheimnisvolle Voodoomaske sammeln"] = {
1248177,
},
["Geistberührte Amanimaske sammeln"] = {
1248178,
},
["Tisch aus kosmischer Leere sammeln"] = {
1248179,
},
["Funkelnde Hochgeborenenstatue sammeln"] = {
1248180,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teleport: Mördergasse"] = {
1248186,
1253942,
1289775,
},
["Bleichborke rufen"] = {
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
["Kristallines Gift"] = {
1248205,
1270889,
},
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["Phasenstreich"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Ensemble: Flügeltücher der Hohlwache"] = {
1248215,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Ensemble: Boshafte Teufelsdecke des Aschenhunds"] = {
1248220,
},
["Ensemble: Federn der Adlermutter"] = {
1248221,
},
["Ensemble: Makellose Runenumhänge des Zauberwebers"] = {
1248223,
},
["Ensemble: Tücher des mitternächtlichen Herolds"] = {
1248224,
},
["Ensemble: Vergängliche Brillanz des Weissagers"] = {
1248225,
},
["Ensemble: Brise des gefallenen Sturms"] = {
1248226,
},
["Astre beschwören"] = {
1248227,
1248732,
},
["Ensemble: Vergoldete Umhänge des schillernden Bataillons"] = {
1248228,
},
["Ensemble: Erinnerungen an einen sterbenden Stern"] = {
1248230,
},
["Ensemble: Umhänge der plötzlichen Finsternis"] = {
1248231,
},
["Ensemble: Schals des kanalisierten Zorns"] = {
1248232,
},
["Ensemble: Allsehender Wahnsinn des Inquisitors"] = {
1248233,
},
["Ensemble: Umhänge der lebenden Waffe"] = {
1248234,
},
["Gewandung des Leerenschreiters"] = {
1248235,
},
["Wut der Seelenbinderin"] = {
1248236,
},
["Hängende Taurenkohlenpfanne sammeln"] = {
1248238,
},
["Unbegrenzte Möglichkeiten"] = {
1248240,
1248244,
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
1271557,
1271597,
1271708,
},
["Aggro in der Nähe"] = {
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
["Nach Silbermond segeln"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["Spitzenhorn der Kalu'ak"] = {
1248309,
},
["Ensemble: Gewandung des ungebundenen Sehers"] = {
1248310,
},
["Ensemble: Kluft der ungebundenen Klinge"] = {
1248311,
},
["Ensemble: Ausrüstung des ungebundenen Schlägers"] = {
1248312,
},
["Ensemble: Plattenharnisch des ungebundenen Hauptmanns"] = {
1248313,
},
["Hemmende Berührung"] = {
1248319,
1248323,
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Sonnensystemmodell der Schwarzen Ernte sammeln"] = {
1248330,
},
["Gefängnisstrahlen"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Beschädigter automatischer Fußbombenspender"] = {
1248340,
},
["Fliegt wie ein Adler"] = {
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
["Kosmische Flut"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Dreidimensionaler Fehldruck"] = {
1248428,
1248429,
},
["Beschädigte Raketenausrüstung mit Biotreibstoff"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["Rauchwandleuchte sammeln"] = {
1248448,
},
["Aura des Friedens"] = {
1248451,
1248452,
1250812,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Wechselwirkende Kraft"] = {
1248457,
},
["Sternenüberladung"] = {
1248479,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["Schriftrolle des Tempels von Zin-Malor"] = {
1248495,
},
["Astre ein Zeichen geben"] = {
1248496,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Gift des vergessenen Meisters"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Waffenleuchten"] = {
1248504,
1248653,
},
["Bodenlose Tasche voller Entropie"] = {
1248507,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Flugabwehrhaken"] = {
1248513,
},
["Bronzedrachenfeiertitel: Enthusiast von Khaz Algar"] = {
1248520,
},
["Sonnenwendfackel werfen"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["Keine Zeugen"] = {
1248595,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["[DNT] Spore Fog"] = {
1248600,
},
["Keine Zeugen - Auslösung"] = {
1248601,
},
["Sumpfkräuter mahlen"] = {
1248608,
1248609,
1281519,
1281520,
},
["Leerenprojektor der Ren'dorei"] = {
1248610,
},
["Laterne der Ren'dorei"] = {
1248611,
},
["Atmosphärischer Ätherkristall"] = {
1248612,
},
["Sterngucker der Ren'dorei"] = {
1248613,
},
["Kleine Telogruslampe"] = {
1248614,
},
["Fertigungsrahmen der Ren'dorei"] = {
1248615,
},
["Warpkugel der Ren'dorei"] = {
1248616,
},
["Stabiles Fass der Ren'dorei"] = {
1248619,
},
["Erholsame Bronzebank"] = {
1248620,
},
["Schwebender leerenberührter Foliant"] = {
1248621,
},
["Heimeliges Regal der Sin'dorei"] = {
1248622,
},
["Federkiel des lebhaften Komponisten"] = {
1248623,
},
["Offene Schriftrolle der Sin'dorei"] = {
1248624,
},
["Vergoldetes Buch von Immersang"] = {
1248625,
},
["Phönixfederkiel der Sin'dorei"] = {
1248626,
},
["Heimelige Wandregale"] = {
1248627,
},
["Wild hängende Schriftrolle"] = {
1248628,
},
["Wegweiser von Harandar"] = {
1248630,
},
["Prächtiges turmhohes Bücherregal"] = {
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
["Ehrt die Flamme"] = {
1248648,
},
["Kopfputz zusammenstellen"] = {
1248651,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Geisterausrüstung"] = {
1248660,
1263310,
},
["Zauberwarteschlange: Unerbittlich"] = {
1248662,
},
["Kosmisches Exoskelett"] = {
1248666,
1248667,
1265844,
},
["Rune platzieren"] = {
1248670,
},
["Mixtur für Todesriten hineingeben"] = {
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
["Beschleunigender Zauberschutz"] = {
1248689,
1271317,
},
["Despotischer Befehl"] = {
1248697,
1260808,
1260823,
1260835,
},
["Schutz der Geister"] = {
1248702,
},
["Himmelsfeuerferse"] = {
1248704,
1248705,
1248712,
},
["Aussaugende Mäuler"] = {
1248706,
1248708,
},
["Wein halten"] = {
1248707,
},
["Blutexplosion"] = {
1248711,
1248714,
},
["Kosmische Vitalität"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Sengende Sonnen"] = {
1248724,
1327760,
1327761,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Bösartiger Katalysator"] = {
1248741,
1248742,
1282509,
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
["Lichtfragmente"] = {
1248743,
},
["Schmetternde Fäuste"] = {
1248747,
},
["Winde des Zyklons"] = {
1248749,
},
["Stoß Chronogesuche"] = {
1248769,
},
["Unerschütterlicher Antrieb"] = {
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
["Verderbt das Blut"] = {
1248785,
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
["Beseitigt die Zeugen"] = {
1248793,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Zweckdienlicher Arkanokristallsplitter"] = {
1248795,
},
["K.-o.-Kriterium"] = {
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
["Leerengeschmiedetes Echo"] = {
1248816,
},
["{DNT} Teleport to Magni"] = {
1248821,
},
["Jadefeuerfäuste"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Wirbelnder Rhythmus"] = {
1248833,
1248835,
},
["Gewölbe des Wirbelsturms"] = {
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
["Ouroborischer Fluch"] = {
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
["Spektraler Verfall"] = {
1248857,
1251787,
1253779,
1266723,
},
["Mantelung der Sterne"] = {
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
["Todesverschlungenes Gefäß"] = {
1248863,
1248879,
1252864,
},
["Erlass des Sanktums"] = {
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
["Netherentropischer Kris"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Ätzender Gallenspeer"] = {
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
["Regungslose Nullwelle"] = {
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
["Mandat des heiligen Todes"] = {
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
["Ebenholzkrone der Unterwerfung"] = {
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
["Dunduns Gunst"] = {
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
["Seelenknackender Traumfänger"] = {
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
["Blühender Biss"] = {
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
["Glücksmünze"] = {
1248970,
1248971,
},
["Saubere Straßen von Dalaran"] = {
1248972,
},
["Absolutes Bannen"] = {
1248975,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Blühendes Schwingen"] = {
1248982,
1260797,
},
["Ununterbrochene Arbeit"] = {
1248984,
},
["Wildblüte"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["Ensemble: Abgetragene Gewandung des Schattenhammerkultisten"] = {
1248993,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Zauberstab der schrumpfenden Proportionen"] = {
1248999,
},
["Florafeuer"] = {
1249002,
1260785,
},
["Unterbrechbarer Schock"] = {
1249013,
1249021,
},
["Verdunkelnder Schritt"] = {
1249014,
1249020,
1249027,
1249043,
1252875,
1261560,
},
["Elementarschläge"] = {
1249016,
1249099,
1249161,
1249170,
},
["Fürchterlicher Schrei"] = {
1249017,
1255156,
1265940,
},
["Winziger Wutball"] = {
1249018,
},
["Musikalischer Winterhauchengel"] = {
1249023,
},
["Blühender Blitz"] = {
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
["Blühende Barriere"] = {
1249031,
1260796,
},
["Schwung links"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Schwung rechts"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Jetzt 'Schwung links' ausführen"] = {
1249045,
1331083,
},
["Jetzt 'Schwung rechts' ausführen"] = {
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
["Nachbildung: Verfluchte Schmiede der Nathrezim sammeln"] = {
1249083,
},
["Nachbildung: Die Schmiede von Odyn sammeln"] = {
1249084,
},
["Glevenständer der Illidari sammeln"] = {
1249085,
},
["Kohlenpfanne der Himmelsfeste sammeln"] = {
1249086,
},
["Kriegskarte der Himmelsfeste sammeln"] = {
1249087,
},
["Banner der Illidari sammeln"] = {
1249088,
},
["Schädelwache der Illidari sammeln"] = {
1249089,
},
["Banner der Valarjar sammeln"] = {
1249090,
},
["Partyfass der Valarjar sammeln"] = {
1249091,
},
["Schildwall der Valarjar sammeln"] = {
1249092,
},
["Schicksalsgebundene Münzewürfe"] = {
1249093,
},
["{DNT} Teleport to Ship"] = {
1249577,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Umbric befreien"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["Geschockt!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Wickel erhalten"] = {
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
["Ping Zul'jarra"] = {
1249131,
},
["Naneas Helm entfernen"] = {
1249132,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Arenarauchbombenaura"] = {
1249139,
},
["Kanalisierung: 'Leerenfokus' auf sich selbst"] = {
1249153,
},
["Strahl zur Leykanalisierung"] = {
1249158,
},
["Tontaub"] = {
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
["Nalorakk aktivieren"] = {
1249177,
},
["Schriftrolle der Macht"] = {
1249178,
},
["Lichtblütengestrüpp"] = {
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
["Paktgebunden"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Überquellender Geldbeutel"] = {
1249190,
},
["Unbändiges Unheil"] = {
1249194,
},
["Echo Death Cosmetic"] = {
1249199,
1249200,
},
["Gelage der Auserwählten"] = {
1249201,
1249202,
},
["Sturm auf das Unausweichliche"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Disharmonisches Brüllen"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Verbundenes Schicksal"] = {
1249215,
},
["Späherkarte der Teufelshammer sammeln"] = {
1249218,
},
["Wiederhergestellte Hoffnung"] = {
1249220,
},
["Submerge (DNT)"] = {
1249222,
},
["Blutschlitzen"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["Räuchergefäß des Bewahrers sammeln"] = {
1249225,
},
["Waffenständer der Dracthyr sammeln"] = {
1249226,
},
["Eleganten Teppich des Rufers sammeln"] = {
1249227,
},
["Opalbanner des Verstärkers sammeln"] = {
1249228,
},
["Drakonischen Handwerkertisch sammeln"] = {
1249229,
},
["Windreiterhorst sammeln"] = {
1249231,
},
["Speergestell der Himmelsfeste sammeln"] = {
1249232,
},
["Elfischen Standspiegel sammeln"] = {
1249242,
},
["Statue eines andächtigen Sin'dorei sammeln"] = {
1249243,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Dunkle Verwerfung"] = {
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
["Leerenbruch"] = {
1249257,
1253798,
1253838,
},
["Ermächtigte arkane Geschosse"] = {
1249258,
},
["Unterstützung der Hash'ey"] = {
1249259,
1249260,
},
["Umbralkollaps"] = {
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
["Schuld"] = {
1249270,
1316458,
1316459,
1316460,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["Glutspur"] = {
1249280,
1326683,
1326688,
1326721,
},
["Scheidender Schachzug"] = {
1249281,
1326511,
1326512,
1326529,
},
["Höllischer Chirurg"] = {
1249282,
1326743,
},
["Silberkugel"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Abgesägt"] = {
1249286,
1326953,
},
["Tödliche Bindung"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Tanz mit dem Teufel"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["Marschkosmetik"] = {
1249321,
1284667,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["Maximale Gesundheit"] = {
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
["{DNT} Teleport to Bronzebeards"] = {
1249335,
},
["[DNT] Kill Credit: Loa Open Arena Door"] = {
1249337,
},
["Essence Siphon"] = {
1249346,
},
["Maximaler Fokus"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Kritische Trefferchance"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Dämon gerufen"] = {
1249362,
1249366,
},
["Ausbildungsermüdung"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Argus' Outro"] = {
1249365,
1287397,
},
["Nachbildung: Foliant der Dämonengeheimnisse sammeln"] = {
1249367,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Salz und Schwefel"] = {
1249370,
1327008,
},
["Spinnenminen"] = {
1249371,
1327024,
},
["Vorhut grüßen"] = {
1249375,
},
["Peinigende Dornen"] = {
1249379,
1329613,
},
["Nokturne"] = {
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
["Aufgeblähte Kröten"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329201,
1329329,
},
["Lunarmotten"] = {
1249388,
1316399,
1332253,
1332257,
1332258,
},
["Omen der Nacht"] = {
1249389,
1316428,
1316429,
1328480,
1328500,
},
["Segnung des Kreuzfahrers"] = {
1249392,
},
["Blutiges Reliquiar"] = {
1249393,
},
["Rätselbox des Herolds"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Kritischer Trefferschaden"] = {
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
},
["Ausweichchance"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Orakelhafter Fisch"] = {
1249426,
},
["Harfe des Satyrs"] = {
1249427,
},
["Blatt des Weltenbaums"] = {
1249428,
},
["Familiar der Greisin"] = {
1249429,
},
["Spross des Riesen"] = {
1249431,
1332124,
},
["Unbeschwerter Schritt"] = {
1249434,
1249435,
},
["Sternensplitternova"] = {
1249454,
1251619,
1251627,
},
["Geisterblumenträumerei"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Abmachung: Kartell Zo"] = {
1249462,
1249463,
1291477,
},
["Abmachung: Kartell Ba"] = {
1249465,
1249466,
1291474,
},
["Abmachung: Kartell Om"] = {
1249467,
1249468,
1291475,
},
["Freudenzauber - Astrale"] = {
1249469,
},
["Toter Briefkasten des Kartells Zo"] = {
1249470,
},
["Toter Briefkasten des Kartells Ba"] = {
1249471,
},
["Toter Briefkasten des Kartells Om"] = {
1249472,
},
["Kartelltransmorpher"] = {
1249473,
},
["Aasfressersturzflug"] = {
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
["Erinnerung an Feuer"] = {
1249484,
},
["Awe'ohnas Pfad folgen"] = {
1249499,
},
["Venaris Portationsmarker"] = {
1249518,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Handwerkszeug"] = {
1249528,
1251603,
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
["Schriftrolle der Elemente"] = {
1249538,
},
["Elementarer Zorn"] = {
1249539,
},
["Schriftrolle der Fluidität"] = {
1249541,
},
["Verbesserter Schutz"] = {
1249547,
1249548,
1249549,
1249551,
1297073,
1319337,
},
["Verbesserung der Barriere"] = {
1249552,
1249553,
1249554,
1249555,
},
["Aufladung für Ausweichen"] = {
1249556,
1249557,
1249559,
},
["Aufladungen für Ausweichen"] = {
1249571,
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
["Ensemble: Die Winterkollektion des Adligen"] = {
1249608,
},
["Berührung des Elrendarsees"] = {
1249610,
},
["Ensemble: Die Winterkollektion des Seefahrers"] = {
1249611,
},
["Ensemble: Die Winterkollektion von Drustvar"] = {
1249614,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["Verheerende Sande"] = {
1249621,
},
["Ensemble: Leerenberührte Winterkollektion"] = {
1249622,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["Zenit"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Manabatterie"] = {
1249639,
1257124,
},
["Nullvernichtung"] = {
1249645,
1282745,
},
["Cerul beschwören"] = {
1249647,
},
["Nullschlitzen"] = {
1249652,
},
["Vorratssack der Amani sammeln"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Fungianisches Fass sammeln"] = {
1249656,
},
["Schwanzpatscher"] = {
1249657,
},
["Arkanobarriere"] = {
1249667,
1262564,
},
["Mit dem Feuer Zwiesprache halten"] = {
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
["Giftsog"] = {
1249684,
},
["Konisches Gespinst"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Knuffiger Netzspinner"] = {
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
["Fasern erhalten"] = {
1249703,
},
["[DNT] Test Sound Lightbloom Channel Omni"] = {
1249704,
},
["Leerenruptur"] = {
1249708,
1261246,
1261249,
1262036,
1263730,
1263964,
1263965,
1279889,
1279890,
1279931,
},
["[DNT] Dead Shredclaw"] = {
1249710,
},
["Eternus"] = {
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
["Erfüllte Federn"] = {
1249741,
1267007,
1283587,
},
["Mitternachtsflammen"] = {
1249748,
1250071,
},
["Warten auf Energie"] = {
1249752,
},
["Comboschläge: Tritt der aufgehenden Sonne"] = {
1249753,
},
["Comboschläge: Wirbelnder Kranichtritt"] = {
1249754,
},
["Comboschläge: Tigerklaue"] = {
1249756,
},
["Comboschläge: Blackout-Tritt"] = {
1249757,
},
["Comboschläge: Furorfäuste"] = {
1249758,
},
["Comboschläge: Schneidende Winde"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Comboschläge: Sturm, Erde und Feuer"] = {
1249762,
},
["Comboschläge: Zenitstampfen"] = {
1249763,
},
["Comboschläge: Knisternder Jadeblitz"] = {
1249764,
},
["Comboschläge: Wirbelnder Drachenschlag"] = {
1249765,
},
["Comboschläge: Schlag des Windlords"] = {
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
["Tiefgrüner Pfeil"] = {
1249782,
},
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["Comboschläge: Erhabene Leitung"] = {
1249790,
},
["Comboschläge: Berührung des Todes"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Gewölbtes Gespinst"] = {
1249795,
1288947,
},
["Zerschmetterter Himmel"] = {
1249796,
1249797,
},
["Stacheldraht"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Bringt es zu Ende"] = {
1249809,
1249810,
},
["Zuckerstangenbrigade"] = {
1249811,
1330937,
},
["Ritus der Jagd"] = {
1249812,
},
["Die Brigade bringen"] = {
1249813,
1330988,
},
["Taz'Rahs Einzug"] = {
1249814,
1249835,
1249992,
},
["Korrosiver Spritzer"] = {
1249820,
},
["Geschenkgeber der Nachbarschaft"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Obsidianspirale"] = {
1249832,
1249833,
},
["Straßenschild der Gründerspitze sammeln"] = {
1249842,
},
["Orientierungsschild der Gründerspitze sammeln"] = {
1249843,
},
["Kohlenpfanne des Verwüsters sammeln"] = {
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
["Segen der Rutaani"] = {
1249895,
},
["Segen der Fungianer"] = {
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
["Lieferbesen"] = {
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
["Vampirische Ernte"] = {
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
["Geerntete Kugel"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Arkane Aufladung sammeln"] = {
1249971,
},
["Sonnenwendfeuerwerk"] = {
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
["Verpflegung servieren"] = {
1249974,
},
["Vampirische Revitalisierung"] = {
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
["Schattenbannschlag"] = {
1249996,
1259220,
},
["Remixpunkteaura"] = {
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
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Wiederbelebungstimer"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Inspirierender Schlag"] = {
1250036,
},
["Medizinbeutel"] = {
1250037,
},
["Harmonische Combo"] = {
1250041,
},
["Echotechnik"] = {
1250042,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Geist fangen"] = {
1250058,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Geister gesammelt"] = {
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
["Ensemble: Waldkleidung des Dorfbewohners"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Goldenes Willkommen der Sin'dorei sammeln"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["[DNT] Skybox Test"] = {
1250097,
},
["Zungenwurf"] = {
1250100,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
},
["Ensemble: Küstenkleidung des Dorfbewohners"] = {
1250109,
},
["Ensemble: Landkleidung des Dorfbewohners"] = {
1250112,
},
["Ensemble: Stadtkleidung des Dorfbewohners"] = {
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
["Passivvergiftung"] = {
1250141,
1250216,
},
["Dämpfe der blutroten Phiole"] = {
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
["Eisstrahl"] = {
1250168,
1250170,
1250382,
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
["Unbeschwerte Beweglichkeit"] = {
1250187,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Krötenlaich"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Killerblasen"] = {
1250210,
},
["Fallen legen"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["Kleinen Holzschemel sammeln"] = {
1250219,
},
["Hauerbewehrtes Waffenregal sammeln"] = {
1250220,
},
["Leere Badewanne aus Orgrimmar sammeln"] = {
1250221,
},
["Runenverzierten Widmungsstein sammeln"] = {
1250222,
},
["Flugpunkt: Phasentauchen"] = {
1250235,
1255779,
},
["Teufelsrune des Schutzes"] = {
1250244,
1250251,
1250258,
},
["Phasentauchen verlassen"] = {
1250247,
1250255,
1257664,
1257665,
},
["Anomalie der Leere"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Unerschütterliche Last"] = {
1250270,
},
["Wichtelmeisterschaft"] = {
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
["Walgeprüftes Spitzenhorn"] = {
1250285,
},
["Schollenschreiterspitzenhorn"] = {
1250287,
},
["Felsschreiterspitzenhorn"] = {
1250288,
},
["Coffee Tray [DNT]"] = {
1250292,
},
["Okkultist"] = {
1250293,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["Phantomblüte"] = {
1250314,
},
["Frostkonditionierung"] = {
1250315,
},
["Üppige Phantomblüte"] = {
1250317,
},
["Antrieb des Giftmörders"] = {
1250318,
1250319,
},
["Der Lohn des Königsmords"] = {
1250325,
1250331,
},
["Waffenständer der Volltrefferhütte sammeln"] = {
1250326,
},
["Nachbildung: Foliant der Ahnen sammeln"] = {
1250327,
},
["Planungskarte der Schwarzen Klinge sammeln"] = {
1250328,
},
["Folianten der Schwarzen Klinge sammeln"] = {
1250329,
},
["Arbeitstisch aus Acherus sammeln"] = {
1250330,
},
["Waffenständer der Schwarzen Klinge sammeln"] = {
1250332,
},
["Gemälde \"Ewiges Herbstglück\" sammeln"] = {
1250343,
},
["Gemälde \"Herz von Quel'Thalas\" sammeln"] = {
1250344,
},
["Gemälde \"Zitadelle der unendlichen Leere\" sammeln"] = {
1250345,
},
["Gemälde \"Bollwerk des Waldes\" sammeln"] = {
1250346,
},
["Gemälde \"Das grüne Tiefendickicht\" sammeln"] = {
1250347,
},
["Nachbildung: Seelenschmiede von Acherus sammeln"] = {
1250348,
},
["Banner der Schwarzen Klinge sammeln"] = {
1250349,
1256817,
},
["Trostloses Vorkommen"] = {
1250351,
},
["Nachbildung: Altar der Ewigen Jagd sammeln"] = {
1250352,
},
["Bogenschießstand des Unsichtbaren Pfads sammeln"] = {
1250353,
},
["Nachbildung: Legenden der Jagd sammeln"] = {
1250354,
},
["Banner des Unsichtbaren Pfads sammeln"] = {
1250355,
},
["Reiches trostloses Vorkommen"] = {
1250356,
},
["Ausriss"] = {
1250358,
},
["Gerissene Schläge"] = {
1250359,
},
["Blasenkriechling"] = {
1250360,
},
["Seidenkriecher"] = {
1250361,
},
["Düsterkröte"] = {
1250362,
},
["Schuppenschnuggler"] = {
1250363,
},
["Elementare Schnelligkeit"] = {
1250364,
},
["Grünes Drachenfalkenjunges"] = {
1250365,
},
["Azurblauer Sporensegler"] = {
1250366,
},
["Lila Sumpfegel"] = {
1250367,
1267222,
},
["Grüner Sumpfegel"] = {
1250368,
},
["Schwarzes Schnappechsenjunges"] = {
1250369,
},
["Hellbraune Krötoffelquappe"] = {
1250371,
},
["Teuflischer Intellekt"] = {
1250372,
},
["Hellbrauner Hainkrabbler"] = {
1250373,
},
["Akiljunges"] = {
1250374,
},
["Geübte Rituale"] = {
1250375,
},
["Aura - Sturmfeder Rückkehr nach Hause"] = {
1250376,
1290943,
},
["Sturmfeder Rückkehr nach Hause, Aura entfernen"] = {
1250377,
1290944,
},
["Spektrale Illusion"] = {
1250378,
1250385,
},
["Verbesserte Implosion"] = {
1250384,
},
["Kerze der Tirisgarde sammeln"] = {
1250389,
},
["Gefechtskarte der Tirisgarde sammeln"] = {
1250390,
},
["Kohlenpfanne der Tirisgarde sammeln"] = {
1250391,
},
["Banner der Traumweber sammeln"] = {
1250392,
},
["Ableger der Saat der Zeitalter sammeln"] = {
1250393,
},
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Assassine enttarnt"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Voller Zitteraale"] = {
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
["Phasenverschobenes Reittier"] = {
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
["[DNT] Lyssabel Guardian Aura"] = {
1250473,
},
["[DNT] Steward Met"] = {
1250475,
},
["[DNT]Removing Disqualified Auras Cheat"] = {
1250479,
},
["Gallgebundener Ur'zul"] = {
1250481,
},
["Geisterhafter Ur'zul"] = {
1250482,
},
["Phasentauchreittier"] = {
1250484,
1250635,
},
["Hochwertiges Wildtier"] = {
1250486,
},
["Hochwertige Wildtiere suchen"] = {
1250491,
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
["Glutschwingenhitzewelle"] = {
1250508,
},
["Heimischer Phasentümmler"] = {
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
["Kern der Lichtspitze"] = {
1250527,
},
["Fläschchen des Frachtbeförderers"] = {
1250533,
},
["Echo des Ewigfluchs"] = {
1250541,
1264613,
1264626,
1264709,
},
["Siegel des Gedankendurchbohrers"] = {
1250546,
},
["Rare 04 - Solo - The Grudge Pit - Fungarian - Cosmetic Channel [DNT]"] = {
1250556,
},
["Vollstreckungsmandat der Leere"] = {
1250557,
},
["Happus' krummer Haken"] = {
1250561,
1254193,
1254328,
1255298,
1255379,
},
["Erbauliche Worte"] = {
1250562,
},
["Kroluks Kriegsbanner"] = {
1250563,
1255816,
},
["Xathuux' letztes Brüllen"] = {
1250564,
1254180,
},
["Engelsgleiche Berührung"] = {
1250565,
},
["Kernbruch"] = {
1250568,
1257692,
},
["Helm tragen"] = {
1250569,
},
["Nachbildung: Altar der Uralten Könige sammeln"] = {
1250570,
},
["Banner der Silbernen Hand sammeln"] = {
1250571,
},
["Flurteppich vom Sanktum des Lichts sammeln"] = {
1250572,
},
["Nachbildung: Buchband der Uralten Könige sammeln"] = {
1250573,
},
["Kandelaber vom Sanktum des Lichts sammeln"] = {
1250574,
},
["Denkmal für die Gefallenen der Silbernen Hand sammeln"] = {
1250575,
},
["Waffenständer der Silbernen Hand sammeln"] = {
1250576,
},
["Phasenverlorener Schieferrücken"] = {
1250578,
},
["Banner der Tirisgarde sammeln"] = {
1250579,
},
["Samen der verschlingenden Wildnis"] = {
1250580,
1259351,
1259352,
},
["Geleereplikator"] = {
1250584,
},
["Bereit zurückzuschlagen"] = {
1250586,
},
["Bindende Flamme"] = {
1250587,
1283373,
},
["Permafrostbehälter"] = {
1250588,
1260321,
},
["Kriechende Pest"] = {
1250589,
1264146,
1264156,
},
["Mykotische Medizin"] = {
1250591,
1264293,
},
["Grabstein der Gründerspitze sammeln"] = {
1250592,
},
["Kleinen Grabstein der Gründerspitze sammeln"] = {
1250593,
},
["Großen Grabstein der Gründerspitze sammeln"] = {
1250594,
1250595,
},
["Flüstern des Dämmergespensts"] = {
1250596,
1263445,
},
["Herz des Windes"] = {
1250599,
},
["Auge der ertränkenden Leere"] = {
1250601,
1255476,
},
["Gefäß der Seelen"] = {
1250602,
1265513,
},
["Setzling der Dämmerwurzel"] = {
1250604,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Energie wird umgeleitet..."] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Konsolenenergie"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Anomale Kraft"] = {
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
["Schwärmender Hunger"] = {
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
["Wildes Packen"] = {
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
["Arkanomatrixsieb"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["Leerenbrunnen der Netherlichtkonklave sammeln"] = {
1250677,
},
["Sockel der Konklave sammeln"] = {
1250678,
},
["Lichtbrunnen des Netherlichts sammeln"] = {
1250679,
},
["Beschworenen Altar des Wächters sammeln"] = {
1250680,
},
["Folianten der Verderbten sammeln"] = {
1250681,
},
["Fülle des Sammlers"] = {
1250683,
},
["Strahlende Bitte"] = {
1250684,
},
["Gieriger Abgesandter"] = {
1250685,
},
["Windende Obskurität"] = {
1250686,
},
["Eternus' Ehrgeiz"] = {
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
["Arkanes Ritual"] = {
1250706,
1279710,
},
["Nekrotische Konvergenz"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1263735,
1277556,
},
["Lady Marilins Arkweinreserve"] = {
1250711,
1257810,
1257884,
},
["Zaun reparieren"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Gebändigt... vorerst"] = {
1250720,
},
["Ewiger Nosh"] = {
1250721,
},
["Feuerblitzbeschuss"] = {
1250722,
},
["Was für Zwischendurch"] = {
1250723,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Mit Lichtjoch versehen"] = {
1250731,
},
["Nicht angezündete Laterne"] = {
1250734,
},
["Mentale Qual"] = {
1250735,
1250737,
},
["Angezündete Laterne"] = {
1250736,
},
["Drache der Thorignir"] = {
1250740,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Aura des Scharfsinns"] = {
1250745,
1250746,
},
["Sturmfeder beschwören, zurücksetzen (SELBST)"] = {
1250749,
1290953,
},
["Umarmung der Nacht"] = {
1250761,
},
["Bebend"] = {
1250766,
1250767,
1250959,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Zertrümmerndes Zwielicht"] = {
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
["Falsche Autonomie"] = {
1250806,
},
["Vorstandsentscheidung"] = {
1250807,
},
["Seelenlechzergift"] = {
1250808,
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Enthüllte Macht"] = {
1250817,
},
["Stärke der Entschlossenheit"] = {
1250820,
},
["Hasserfülltes Spalten"] = {
1250824,
},
["Decimus enthüllt"] = {
1250827,
},
["Leerenaussetzung"] = {
1250828,
1250832,
1273001,
},
["Krötoffhüpf"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Dunkle Erleuchtung"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Throw Shears [DNT]"] = {
1250852,
},
["Thron des Vrykulfürsten sammeln"] = {
1250856,
},
["Holokommunikator der Legion sammeln"] = {
1250858,
},
["Hängende Teufelsstahlkette sammeln"] = {
1250859,
},
["Teufelsfackel der Legion sammeln"] = {
1250860,
},
["Verderbnisgrube sammeln"] = {
1250861,
},
["Teufelskohlenpfanne der Legion sammeln"] = {
1250862,
},
["Schlüsselsteinaffix hinzufügen: Ewigkeitsdämmerung"] = {
1250864,
},
["Schlüsselsteinaffix hinzufügen: Manifestierte Zeitwege"] = {
1250865,
},
["Schlüsselsteinaffix hinzufügen: Zwielichtreflexionen"] = {
1250866,
},
["Ruhestein des Zeitläufers"] = {
1250878,
},
["Leysteinbasilisk"] = {
1250879,
},
["Teufelsschieferbasilisk"] = {
1250880,
},
["Aquamarinbasilisk"] = {
1250881,
},
["Schreckenspirscher der Illidari"] = {
1250882,
},
["Seuchenpirscher der Illidari"] = {
1250884,
},
["Hochlandurhorn"] = {
1250886,
},
["Ensemble: Schulterschützer des Sehers der Ödnisbewohner"] = {
1250890,
},
["Ensemble: Uralte Umhänge der Reshii"] = {
1250891,
},
["Narbe von Kathra'natir"] = {
1250892,
1250896,
1251118,
1279081,
1279084,
1322550,
},
["Flugblatt werfen"] = {
1250893,
1250895,
},
["Versessener Kommandant"] = {
1250897,
1281559,
},
["Der dunkle Erzengel"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Erinnerung an Ysera"] = {
1250906,
1250913,
},
["Zeitverzerrte Wyrmzungenessenz"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Hellseherisch"] = {
1250914,
},
["Zeitverzerrte Wyrmzunge"] = {
1250915,
},
["Schutz des Waldes"] = {
1250923,
},
["Schwingnetz"] = {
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
["Bronzewut"] = {
1250963,
},
["Valeera"] = {
1250964,
},
["[DNT] Mote of Bronze"] = {
1250965,
},
["Zurückstoßen"] = {
1250968,
1332069,
1332070,
},
["[DNT] Player Got Orb"] = {
1250970,
},
["Fesseln des Krieges"] = {
1250983,
},
["Comboschläge: Tritt des aufziehenden Windes"] = {
1250987,
},
["Dunkle Strahlung"] = {
1250991,
1285211,
1285504,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Kriegskarte von Silbermond"] = {
1251016,
},
["Zerquetschbar"] = {
1251020,
},
["Rissentstehung"] = {
1251021,
1258610,
1258611,
1258622,
},
["Gedankenbohren"] = {
1251029,
},
["Schmerzhafte Anrufung"] = {
1251030,
},
["Vertikale Teufelsstahlkette sammeln"] = {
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
["Richturteil des Verteidigers"] = {
1251045,
1251046,
1251049,
1251408,
1251427,
},
["Verbotene Gabel sammeln"] = {
1251048,
1262486,
},
["Erster Fehler"] = {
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
["Sturmbund"] = {
1251059,
1251069,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
},
["Zwillingsdisziplinen"] = {
1251077,
},
["Blutbefleckte Klingen"] = {
1251079,
1251081,
1251122,
},
["Währung"] = {
1251089,
1251296,
1251591,
1254073,
},
["Höllischer Hundemeister"] = {
1251090,
1251704,
},
["Blutende Schläge"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Luchsschleier"] = {
1251096,
},
["Toxin der Blutgruft"] = {
1251111,
1251113,
1251120,
1251997,
},
["Cancel {DNT}"] = {
1251117,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Gift und Reinheit"] = {
1251132,
},
["Fachmännischer Bergbau"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Ruhm gewährt"] = {
1251143,
},
["Schwächende Essenz"] = {
1251145,
},
["Fachmännisches Ernten"] = {
1251147,
1251148,
1251150,
1251151,
},
["Fachmännisches Entzaubern"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Fachmännische Kürschnerei"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Fürchterliches Schreien"] = {
1251172,
1270857,
},
["Folterbank der Legion sammeln"] = {
1251177,
},
["Teufelsfackel des Eredarlords sammeln"] = {
1251178,
},
["Hauerbewehrten Lederwandteppich sammeln"] = {
1251179,
},
["Bannerpelz der Klingenschlucht sammeln"] = {
1251180,
},
["Altar der Verderbten Flammen sammeln"] = {
1251181,
},
["Drakonischen Metallarbeiteramboss sammeln"] = {
1251182,
},
["Leylinienmatrix"] = {
1251183,
1251558,
1251579,
1251626,
1251804,
1251832,
1255817,
1265841,
},
["Nachbildung von Grathardormus Hammer sammeln"] = {
1251184,
},
["Gießkanne des grünen Daumens sammeln"] = {
1251185,
1262485,
},
["Drakonisches Auktionatorpult sammeln"] = {
1251186,
1262487,
},
["Obsidianwächterwimpel sammeln"] = {
1251187,
1262488,
},
["Dunkelkrallenwimpel sammeln"] = {
1251188,
},
["Geröstete Geißbockhaxe sammeln"] = {
1251189,
1262489,
},
["Drakonischen Händlerwagen sammeln"] = {
1251190,
1262490,
},
["Waage des Kunsthandwerkers sammeln"] = {
1251191,
},
["Kriegshortlehrkristall sammeln"] = {
1251192,
1262491,
},
["Uralte Weyrnvorrichtung sammeln"] = {
1251193,
},
["Regen des Überflusses"] = {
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
["Auftauchen aus der Leere"] = {
1251199,
},
["Phantome entreißen"] = {
1251201,
1251204,
},
["Öffnet ein Leerenportal"] = {
1251202,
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
["Baumspitzenhochbergadler"] = {
1251255,
},
["Leyfrostmanasäbler"] = {
1251257,
},
["Truhe des Überflusses öffnen"] = {
1251258,
},
["Schlüsselsteinaffix hinzufügen: Tyrannisch verstärkt"] = {
1251259,
},
["Gespräch in Welle 1"] = {
1251261,
},
["Gespräch in Welle 2"] = {
1251262,
},
["Gespräch in Welle 3"] = {
1251263,
},
["Nachtbrunnenmanasäbler"] = {
1251264,
},
["Arkbeerenmanasäbler"] = {
1251265,
},
["Teufelsvernarbter Manarochen"] = {
1251279,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["Blutreißermanarochen"] = {
1251281,
},
["Albinomanarochen"] = {
1251283,
},
["Leuchtender Manarochen"] = {
1251284,
},
["Zwielichtrenner"] = {
1251295,
},
["Goldener Sonnenrenner"] = {
1251297,
},
["Türkisrenner"] = {
1251298,
},
["Düsternisalptraum"] = {
1251300,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Bereit zum Entziehen"] = {
1251303,
},
["Startgespräch zur Ereignisvorbereitung"] = {
1251304,
},
["Knochenross des Triumphs"] = {
1251305,
},
["Knochenross des Blutvergießens"] = {
1251307,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["Knochenross der Seuche"] = {
1251309,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Knochenross des Vergessens"] = {
1251311,
},
["Von der Leere beansprucht"] = {
1251317,
1255751,
1255752,
1255753,
1265478,
},
["Handlungsimmunität"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Leerenteleport"] = {
1251332,
1293823,
1300994,
},
["Elfenverband"] = {
1251336,
},
["Düsterbrunnenstrahl"] = {
1251337,
},
["GLORREICHER ÜBERFLUSS"] = {
1251339,
},
["Verteidigungsproben"] = {
1251344,
},
["Seuchenharz"] = {
1251345,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Kissen der Feenkönigin"] = {
1251352,
},
["Sichtblende aus Silbermond sammeln"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Purpurrote Lichtholzsichtblende sammeln"] = {
1251355,
},
["Schattenvorstoß"] = {
1251358,
1251361,
1253312,
1253691,
1262776,
},
["Endlose Pein"] = {
1251359,
1251360,
},
["Heilung zur Hand"] = {
1251363,
},
["Besonders Flink"] = {
1251371,
},
["Versengender Feuerball"] = {
1251372,
},
["Adrenalinüberfluss"] = {
1251373,
},
["Trostlose Ernte"] = {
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
["Anhaltendes Aufputschmittel"] = {
1251377,
1332066,
},
["Raumanomalie"] = {
1251379,
},
["Runenpuzzle"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Schutzprisma"] = {
1251386,
1266508,
},
["Sonnenbrunnenstrahl"] = {
1251387,
},
["Schutzmatrix"] = {
1251388,
1251389,
1294321,
},
["Stürmischer Himmelssturz"] = {
1251391,
1264788,
},
["Langhörniger Zobeltalbuk"] = {
1251396,
},
["Granatfarbener Ruinprescher"] = {
1251397,
},
["Langhörniger Karghuftalbuk"] = {
1251398,
},
["Langhörniger Argustalbuk"] = {
1251399,
},
["Langhörniger Berylltalbuk"] = {
1251400,
},
["[DNT] Mechagon Haze"] = {
1251401,
},
["Verteidigungen kalibrieren"] = {
1251410,
},
["Verteidigungspositionen aktivieren"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Waffen im Ständer"] = {
1251423,
1295929,
},
["Waffen nehmen"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Brennende Blüte"] = {
1251432,
},
["Sonnenfeder der Amani"] = {
1251433,
},
["Photoschutz"] = {
1251435,
},
["Betäubungsmittel"] = {
1251441,
1332065,
},
["Schrank des ungekrönten Apothekers sammeln"] = {
1251442,
},
["Vorräte des ungekrönten Apothekers sammeln"] = {
1251443,
},
["Banner der Ungekrönten sammeln"] = {
1251444,
},
["Planungstisch der Ungekrönten sammeln"] = {
1251445,
},
["Nachbildung: Tiegel der Ungekrönten sammeln"] = {
1251446,
},
["Gestohlene Kopie der Blutchronik sammeln"] = {
1251447,
},
["Banner der Netherlichtkonklave sammeln"] = {
1251449,
},
["Nachbildung: Altar des Lichts und Schattens sammeln"] = {
1251450,
},
["Nachbildung: Wort der Konklave sammeln"] = {
1251451,
},
["Schriftrolle der Konklave sammeln"] = {
1251452,
},
["Gerüst des üppigen Gartens sammeln"] = {
1251453,
},
["Farbenfrohes pilziges Ei sammeln"] = {
1251454,
},
["Farbenfrohes getupftes Ei sammeln"] = {
1251455,
},
["Farbenfrohes gestreiftes Ei sammeln"] = {
1251456,
},
["Frühlingsblütendeckenlicht sammeln"] = {
1251457,
},
["Frühlingsblütenregal sammeln"] = {
1251458,
},
["Lähmgift"] = {
1251462,
1332064,
},
["Schmerz ist Schwäche"] = {
1251466,
1332062,
1332063,
},
["Zauberhaftes Talent"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Berserkerschmettern"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Notfalltor"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Selunes Sturmarionkern"] = {
1251503,
},
["Energie der Sonne"] = {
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
["Tückischer Biss"] = {
1251537,
},
["Astralen Schockpylon beschwören"] = {
1251540,
},
["Echo der Tapfersten"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Portal nach Tazavesh"] = {
1251551,
},
["Giftstacheln"] = {
1251556,
1251559,
},
["Valeera Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Schwarzes Augen beschwören"] = {
1251564,
},
["Dunduns Überfluss"] = {
1251566,
},
["Berserkergriff"] = {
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
["Marsch der Unendlichen"] = {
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
["Ping - Niedrige Gesundheit"] = {
1251584,
1264116,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[UNUSE]Wirbelwind"] = {
1251589,
},
["Flammenzahnpech"] = {
1251592,
1251595,
1251610,
1251614,
},
["Naloki"] = {
1251593,
},
["Arkane Erleuchtung"] = {
1251594,
1284782,
},
["Treffen der Ewigen mit Moratari"] = {
1251596,
1251602,
},
["Karminrote Kristallsäule sammeln"] = {
1251604,
},
["Karminroten Kristallkern sammeln"] = {
1251605,
},
["Karminrotes Kristallfragment sammeln"] = {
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
["Strahlende Erleuchtung"] = {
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
["Windrufer der Amani"] = {
1251630,
},
["Ensemble: Waldkollektion des Dorfbewohners"] = {
1251631,
},
["Zeitverzerrter Pyroschlag"] = {
1251632,
},
["Ensemble: Küstenkollektion des Dorfbewohners"] = {
1251633,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Ensemble: Landkollektion des Dorfbewohners"] = {
1251635,
},
["Ensemble: Stadtkollektion des Dorfbewohners"] = {
1251636,
},
["Drakonische Handwerkerschmiede sammeln"] = {
1251637,
},
["Kleinen Bartisch der Klingenschlucht sammeln"] = {
1251638,
},
["Elementaraltar des Mahlstroms sammeln"] = {
1251639,
},
["Nachbildung: Worte zu Wind und Erde sammeln"] = {
1251640,
},
["Sockel der Weisheit des Mahlstroms sammeln"] = {
1251641,
},
["Felle des Scharfsehers sammeln"] = {
1251642,
},
["Banner des Mahlstroms sammeln"] = {
1251643,
},
["Ping Wyrm [DNT]"] = {
1251646,
},
["Seide entziehen"] = {
1251647,
},
["Mitternachtskristall"] = {
1251650,
1251651,
1251652,
},
["Zwielichtkristall"] = {
1251653,
1251654,
1251655,
},
["Gehörnte Hängeleuchte sammeln"] = {
1251656,
},
["Echos binden"] = {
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
["Russulas Vision"] = {
1251679,
},
["Hochlandputer"] = {
1251680,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["Skurriler Truthahn"] = {
1251685,
},
["Ungebundener Schatten"] = {
1251686,
1251701,
},
["[DNT] - Fire"] = {
1251687,
},
["Auberginefarbener Kriegstruthahn"] = {
1251689,
},
["Preisgekrönter Truthahn"] = {
1251690,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["Wolkenbohrer"] = {
1251696,
},
["Frostfallhaingleiter"] = {
1251697,
},
["Siechtum Beschwören"] = {
1251709,
},
["Abgefüllte Wut"] = {
1251715,
1332058,
},
["Vereinter Stoß"] = {
1251717,
1251779,
},
["Zwei gegen viele"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Violetter Manawyrm"] = {
1251746,
},
["Quatapultieren"] = {
1251761,
},
["Zunderpuschelhaingleiter"] = {
1251762,
},
["Düsterzweighaingleiter"] = {
1251764,
},
["Blütenasthaingleiter"] = {
1251765,
},
["Ladungsrückstoß"] = {
1251767,
1251772,
1251785,
1257836,
1264681,
1282915,
},
["Blauer Manawyrm"] = {
1251770,
},
["Zorniger Manawyrm"] = {
1251771,
},
["Letzte Verfolgung"] = {
1251773,
1251775,
1251797,
1251811,
1256336,
1261361,
},
["Ein Brocken Bronze"] = {
1251776,
},
["Leerenmanawyrm"] = {
1251782,
},
["Kristall präsentieren"] = {
1251786,
},
["Kosmische Fraktur"] = {
1251789,
1251807,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Verschlingende Erde"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Standarte der Kompanie des Lichts"] = {
1251817,
1262496,
},
["Herz des uralten Hungers"] = {
1251822,
1262753,
},
["Akil'zons Aufwind"] = {
1251827,
},
["Explosiver Kern"] = {
1251837,
1251845,
},
["Richturteil der Rechtschaffenen"] = {
1251840,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
},
["Manifestierte Dunkelheit"] = {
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
["Gabe eines uralten Wächters"] = {
1251876,
1251877,
},
["Bemalte Holzreste sammeln"] = {
1251879,
},
["Haufen bemalter Holzreste sammeln"] = {
1251880,
},
["Cenarischen Torbogen sammeln"] = {
1251881,
},
["Späherkarte des Irdenen Rings sammeln"] = {
1251882,
},
["Mahlstromglockenspiel sammeln"] = {
1251884,
},
["Ensemble: Stoffrüstung des geschmiedeten Kriegstreibers"] = {
1251895,
},
["Ensemble: Lederrüstung des geschmiedeten Kriegstreibers"] = {
1251896,
},
["Ensemble: Kettenrüstung des geschmiedeten Kriegstreibers"] = {
1251897,
},
["Ensemble: Plattenrüstung des geschmiedeten Kriegstreibers"] = {
1251898,
},
["Arsenal: Waffen des geschmiedeten Kriegstreibers"] = {
1251899,
},
["Reiserucksack aus Bel'ameth sammeln"] = {
1251901,
},
["Leersteinbarriere"] = {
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
["Dämmerschrecken"] = {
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
["Lichtgeschmiedet"] = {
1251920,
},
["Smararrrgl"] = {
1251934,
},
["Tiefenwurzel"] = {
1251939,
},
["Einen Toast ausbringen"] = {
1251943,
},
["Zorniger Schlag"] = {
1251952,
},
["Wirbelsturmaxt"] = {
1251953,
1251982,
},
["Leersteinabschirmung"] = {
1251983,
1252022,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Sonnenblume untersuchen..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Uralte Wichtel"] = {
1252002,
},
["Uralter Wichtel"] = {
1252008,
},
["[DNT] Arcane Craft"] = {
1252016,
},
["Flüsternder Stuhl"] = {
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
["Heimgesucht?"] = {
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
["Ensemble: Stoffrüstung des geachteten Kriegstreibers"] = {
1252052,
},
["Ensemble: Lederrüstung des geachteten Kriegstreibers"] = {
1252055,
},
["Ensemble: Kettenrüstung des geachteten Kriegstreibers"] = {
1252056,
},
["Ensemble: Plattenrüstung des geachteten Kriegstreibers"] = {
1252057,
},
["Arsenal: Waffen des geachteten Kriegstreibers"] = {
1252059,
},
["Cosmetic Portal"] = {
1252060,
},
["Entropischer Lebensraub"] = {
1252062,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Ensemble: Stoffrüstung des astralen Kriegstreibers"] = {
1252066,
},
["Ensemble: Lederrüstung des astralen Kriegstreibers"] = {
1252068,
},
["Ensemble: Kettenrüstung des astralen Kriegstreibers"] = {
1252069,
},
["Ensemble: Plattenrüstung des astralen Kriegstreibers"] = {
1252070,
},
["Arsenal: Waffen des astralen Kriegstreibers"] = {
1252071,
},
["Dunkles Locken"] = {
1252072,
1252074,
1252076,
1252134,
1280168,
},
["Hinfort!"] = {
1252079,
1252081,
1252085,
},
["Leuchtet vor Überfluss"] = {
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
["Entwirrt Schaltkreise"] = {
1252086,
},
["Folianten freigeben"] = {
1252088,
},
["Ensemble: Gezeitengetränkte Schlachtrüstung"] = {
1252090,
},
["Fluch des Schreckens"] = {
1252095,
1260197,
},
["Schwerer Donner"] = {
1252096,
},
["Ranken schneiden"] = {
1252109,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Verzehrungsmal"] = {
1252114,
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Übungsbrett des Elektrikers von Lorenhall"] = {
1252121,
},
["Schlupfloch"] = {
1252124,
},
["Neubinden"] = {
1252125,
},
["Der Phönix erhebt sich"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Kristalljagd"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Nullzonenimplosion"] = {
1252157,
1285954,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["Sturmarionwartung beschwören"] = {
1252184,
},
["Mopp"] = {
1252187,
},
["Auserwählter Odyns"] = {
1252193,
},
["Himmlische Befehle"] = {
1252198,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Gunst der Segen von Azeroth"] = {
1252202,
},
["Singularitätsverschwörer beschwören"] = {
1252203,
},
["Egelschleier"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["Von Pein überkommen"] = {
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
["Magischer Haustierklicker"] = {
1252228,
},
["Entrance [DNT]"] = {
1252379,
1293663,
},
["Offenen Schattenmondschuppen sammeln"] = {
1252380,
},
["Draenischen Zaunpfahl sammeln"] = {
1252381,
},
["Draenisches Sitzkissen sammeln"] = {
1252382,
},
["Pandarischen Holzwagen sammeln"] = {
1252384,
1262462,
},
["Kafabecher des Kommandanten sammeln"] = {
1252385,
1262467,
},
["Kafabecher aus Keramik sammeln"] = {
1252386,
},
["Kafamühle aus Dalaran sammeln"] = {
1252387,
1262471,
},
["Bezwingender Schlag"] = {
1252390,
},
["Geist von K'aresh"] = {
1252394,
},
["Besticktes Zelt aus Embaari sammeln"] = {
1252395,
},
["Draenischen Holztisch sammeln"] = {
1252396,
},
["Quadratischen Draeneitisch sammeln"] = {
1252397,
},
["Schattenmondgewächshaus sammeln"] = {
1252398,
},
["Draenisches Holzwandregal sammeln"] = {
1252399,
},
["Arsenalständer aus Elodor sammeln"] = {
1252400,
},
["Teleskop des Draeneisternguckers sammeln"] = {
1252401,
},
["Draenethystlaterne sammeln"] = {
1252402,
},
["Mosaik \"Aufkeimende Hoffnung\" sammeln"] = {
1252403,
},
["Sprengblitz"] = {
1252409,
},
["Nullwerkexplosion"] = {
1252414,
1252417,
1252425,
1252429,
},
["Nova des Genies"] = {
1252416,
},
["Tobende Blitze (Entfesselt)"] = {
1252431,
},
["Kleinen Brunnen aus Karabor sammeln"] = {
1252441,
},
["Mondgesegnetes Fass sammeln"] = {
1252442,
},
["Draenisches Becken sammeln"] = {
1252443,
},
["Flegelsturm"] = {
1252450,
1252621,
1252622,
1252628,
1282676,
1282677,
1282678,
1282679,
},
["Spinner (Fahrzeug)"] = {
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
["Von Spinnweben befreien"] = {
1252478,
},
["Kletterranke"] = {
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
["Eilige Jagd"] = {
1252486,
},
["Konzentrierte Jagd"] = {
1252487,
},
["Meisterhafte Jagd"] = {
1252488,
},
["Vielseitige Jagd"] = {
1252489,
},
["Ölfleck beseitigen"] = {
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
["Segen des Capybara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["Zutaten gesammelt"] = {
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
["Weltenseele"] = {
1252540,
},
["Getrennt"] = {
1252541,
1312815,
},
["Schlachten!"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Karotte ausreißen"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["Fallende Schatten"] = {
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
["Traum betreten"] = {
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
["Zerschredderndes Anspringen"] = {
1252564,
1252567,
},
["Spule wickeln"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["Herumtreiben"] = {
1252587,
},
["Kugelerzeugung"] = {
1252593,
1252605,
},
["Fass durchwühlen"] = {
1252603,
1252619,
1252620,
},
["Geronnener Tod"] = {
1252611,
},
["Traum verlassen"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Wesen anlocken..."] = {
1252626,
},
["Befehl zum Hinterhalt!"] = {
1252629,
1252643,
1252644,
},
["Wellenzwicks Krone"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
},
["Azurdrachenfeuer"] = {
1252638,
},
["Liege aus Telredor sammeln"] = {
1252639,
},
["Kochgrill der Klingenschlucht sammeln"] = {
1252640,
},
["Runden Teppich von Argus sammeln"] = {
1252647,
},
["Rankgerüst des Draeneibauern sammeln"] = {
1252648,
},
["Draenischen Zaun sammeln"] = {
1252649,
},
["Emblem des Segens der Naaru sammeln"] = {
1252651,
},
["Draenethystwandleuchte sammeln"] = {
1252652,
},
["Große Draenethystlampe sammeln"] = {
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
["Foliant des Kampftrainings"] = {
1252671,
1253373,
},
["Seelen brechen"] = {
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
["Ins Getümmel"] = {
1252685,
1252686,
1252687,
1252688,
1252694,
1252697,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Nullvorhut"] = {
1252703,
},
["Illegaler kosmischer Emitter"] = {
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
["Myzeleinstimmung"] = {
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
["Pfad des Mungos"] = {
1252742,
},
["Ewiges Wissen"] = {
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
["Orbitalriss"] = {
1252757,
1252758,
},
["Lichtgebundene Passage"] = {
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
["Timeranzeige"] = {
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
["Bringt sie heim"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["Biologischer Sauger"] = {
1252797,
1252799,
},
["Wellenschnitt"] = {
1252798,
},
["Auslöschender Schlag"] = {
1252802,
1252806,
},
["Beutetropfen"] = {
1252809,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Halazzis Krallen"] = {
1252814,
},
["Jan'alais Flammen"] = {
1252817,
},
["Akil'zons Siegesschrei"] = {
1252818,
},
["Platzendes Beutebündel"] = {
1252822,
1252858,
},
["Entkräftende Erwiderung"] = {
1252824,
1252826,
},
["Dundun aufhalten"] = {
1252827,
},
["Leerenschnitt"] = {
1252828,
1255434,
},
["Qualvoller Schock"] = {
1252829,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Nalorakks Ruf zum Kampf"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Kommandokarte des Netherlichts sammeln"] = {
1252835,
},
["Hauerbewehrten Waffenständer sammeln"] = {
1252836,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Zackiges Rankgerüst aus Orgrimmar sammeln"] = {
1252839,
},
["Lederbespannte Bank sammeln"] = {
1252840,
},
["Ruhige Gewässer"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Argentumhaustiere erlernen"] = {
1252847,
},
["Seelenreißendes Brüllen"] = {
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
["Beherrschende Energie"] = {
1252856,
1260224,
1273087,
1281785,
},
["Zerfetzte Seelen"] = {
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
["Multi-Schrumpfstrahl"] = {
1252868,
},
["Draenische Schmiede sammeln"] = {
1252870,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["Beruhigender Regen"] = {
1252874,
},
["Verschlingen der Unwürdigen"] = {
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
["Waldwurzeln"] = {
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
["Arkane Klinge"] = {
1252909,
1252910,
1265561,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
},
["Draenethystlaternenmast sammeln"] = {
1252915,
},
["Großen Brunnen aus Karabor sammeln"] = {
1252916,
},
["Draenethystlichterkette sammeln"] = {
1252917,
},
["Eifriger Leerwandler"] = {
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
["Bezeichnung - Suchphase"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Überfluss im Überschuss"] = {
1252925,
},
["Zellstrahl"] = {
1252932,
},
["Realitätsbruch"] = {
1252933,
1254836,
},
["Vogelfutter verstreuen"] = {
1252934,
},
["Innerhalb der Kartengrenzen"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portal zur Silberwiesenzuflucht"] = {
1252940,
},
["Kugel absorbiert"] = {
1252941,
1252944,
},
["Lauffeuererfüllung"] = {
1252943,
1252947,
1252966,
1252976,
},
["Positionsprüfer"] = {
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
["Vertikale Zellenlinie"] = {
1252973,
},
["Verfinsternd"] = {
1252974,
1252975,
},
["Falkenschreiterjunges fangen"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Wasserausstoß"] = {
1253014,
},
["Abgrundfischen - Transportmittel"] = {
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
["Dämmerkristall"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1266945,
1285070,
1288058,
},
["Dreifaltigkeit des Dickichts"] = {
1253028,
},
["Glimmernd"] = {
1253031,
1254398,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Genutzter Zorn"] = {
1253035,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Leere Reliktkiste"] = {
1253042,
},
["Kiste durchsuchen"] = {
1253043,
},
["Schuppen"] = {
1253046,
},
["Leuchtfeuer entzünden"] = {
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Messerscharfe Klauen"] = {
1253053,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["Meisterschaft des Lichts"] = {
1253059,
},
["Genauigkeit des Lichts"] = {
1253062,
1285656,
},
["Schattenphalanx"] = {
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
["Überragende Präsenz"] = {
1253087,
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Flutkontrolle"] = {
1253093,
},
["Schildwache Mondschwinges Blick sammeln"] = {
1253095,
},
["Teufelsbrunnen sammeln"] = {
1253096,
},
["Stromschnellen"] = {
1253099,
},
["Morgenlichtbarriere"] = {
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
["Verdorrte Harzraptorpfote"] = {
1253110,
1255226,
},
["Verlorener Götze der Hash'ey"] = {
1253111,
1282913,
},
["Waldwakrapuku"] = {
1253112,
},
["Buchband des Leerenschnitters"] = {
1253113,
},
["Ewig zerfallender Leerenriss"] = {
1253114,
},
["Versiegelte Chaosurne"] = {
1253115,
1259442,
1259443,
},
["Geschenk des Lichts"] = {
1253116,
1259228,
1259741,
},
["Geweihter Kelch"] = {
1253117,
1259988,
},
["Entweihter Kelch"] = {
1253118,
},
["Weihe des heiligen Vergelters"] = {
1253119,
1260076,
1260079,
},
["Andenken des ruhmreichen Kreuzfahrers"] = {
1253120,
},
["Sporenfreisetzungsapparat"] = {
1253121,
},
["Gris-Gris der Zuversicht"] = {
1253122,
},
["Kastanienbrauner Renner"] = {
1253129,
},
["Schwefelrenner"] = {
1253130,
},
["Instabile Sprengvorrichtung"] = {
1253133,
},
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["Harpunentau – Kanalisieren"] = {
1253139,
1260097,
1293632,
1293634,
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
["Kugelfischblase"] = {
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
["Kugelerzeugungsschlag"] = {
1253188,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Sonnenblütenfunke"] = {
1253226,
},
["Nullmagiegeschosse"] = {
1253227,
1253228,
1253229,
1253230,
1253237,
},
["[DNT] Door VFX"] = {
1253235,
},
["Verderbnis des Vollgestopften"] = {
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
["Sonnenblütenrausch"] = {
1253252,
},
["Vorpalschmettern"] = {
1253254,
1281756,
},
["Wählt eine Schlagfähigkeit"] = {
1253258,
},
["Cell State 03"] = {
1253266,
1273135,
},
["Wurzelexplosion"] = {
1253267,
},
["Vorpalschnitt"] = {
1253269,
},
["Testdekoration sammeln"] = {
1253273,
},
["Areyns Elrendar Rouge"] = {
1253282,
1257808,
1257863,
},
["Zalenes Zwielichtbordeaux"] = {
1253287,
1257830,
1257894,
},
["Verlassen/Aufgeben"] = {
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
["Minimatscher 9000"] = {
1253296,
1253301,
},
["Sprinten erlernen"] = {
1253297,
},
["Sheris lachender Rosé"] = {
1253299,
1253300,
1257828,
1257892,
},
["Schwindelfluch"] = {
1253302,
1253303,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Stimmungsmacher"] = {
1253319,
1253323,
},
["Bösartiges Nachwachsen"] = {
1253320,
},
["Hartes Herz"] = {
1253322,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Mut des Jägers"] = {
1253329,
1254098,
},
["Limiens Arkaner Tropfen"] = {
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
["Kyrennas Khadgarimitat"] = {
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
["Landraelanis' Moschusmelonenwein"] = {
1253344,
1253345,
1257811,
1257885,
},
["Herons Vision vom Wolkenschreiten"] = {
1253347,
1256593,
1257801,
},
["Naras Schmetterlingsessenz"] = {
1253350,
1257824,
1257889,
},
["Nachtschimmers tanzender Merlot"] = {
1253352,
1257823,
1257888,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Vehns Schimmerschleier Blanc"] = {
1253354,
1257829,
1257893,
},
["Portal zum Sanktum des Lichts"] = {
1253355,
},
["Abgrundsäbel"] = {
1253357,
1265822,
},
["Dualität der Qual"] = {
1253358,
},
["Strahlendes Florett"] = {
1253359,
1266012,
},
["Instabiles Manamedaillon"] = {
1253360,
},
["Quarelastras blutige Liaison"] = {
1253361,
1257826,
1257891,
},
["Kometenhafter Aufstieg"] = {
1253377,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["Meteorischer Absturz"] = {
1253391,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["Pfad der Vernichtung"] = {
1253399,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["Aggregatzustand"] = {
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
["Schild erlernen"] = {
1253412,
},
["Himmlische Echos"] = {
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
["Herdenimmunität"] = {
1253431,
1253432,
1253434,
},
["Wila'ma, Loa der Reisenden"] = {
1253437,
},
["Shadra, Loa der Hinterlist"] = {
1253438,
},
["Dundun, Loa des Überflusses"] = {
1253439,
},
["Puul, Loa der Gefahr"] = {
1253440,
},
["Oe, Loa des Wachstums"] = {
1253441,
},
["Solarnova"] = {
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
["Hält eine Krötoffel"] = {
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
["Siechender Kreis"] = {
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
["Finsteres Echo"] = {
1253489,
},
["Logistikschriftrolle"] = {
1253492,
},
["Raubtierverderbnis"] = {
1253493,
1261203,
},
["Festmahl aus Immersang sammeln"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Dessertplatte aus Immersang sammeln"] = {
1253496,
},
["Goldnebeltrauben sammeln"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Üppigen Beerenkuchen sammeln"] = {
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
["Sonnenbruch"] = {
1253510,
},
["[DNT] Airborne"] = {
1253512,
},
["Abrechnung der Greisin"] = {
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
["Gesegnetes Siegel"] = {
1253547,
},
["Geweihter Stecken"] = {
1253548,
},
["Weltwurzel des Lichtgriffs"] = {
1253549,
},
["Nullifizierter Stecken"] = {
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
["Manakern erschöpft"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["Das blendende Tal"] = {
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
["Meistert die Dunkelheit"] = {
1253590,
1253591,
1253827,
1253845,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger"] = {
1253594,
},
["Lunarzorn"] = {
1253600,
1253609,
},
["[DNT] HS"] = {
1253602,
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
["Hochstapler!"] = {
1253611,
},
["Teamwork"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Arkanflut"] = {
1253614,
1291020,
1293598,
},
["Teammitglied Brakko"] = {
1253615,
},
["Hauskaufmoment"] = {
1253617,
1260705,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Zersprungene Schatten"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Teammittglied Tuktuk"] = {
1253632,
},
["Teammitglied Ziny"] = {
1253634,
},
["Schemenjagd"] = {
1253647,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Grimmwuchsunkrautvernichter"] = {
1253664,
1253666,
1253667,
1254708,
1254709,
},
["Rasche Auslöschung"] = {
1253668,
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
["Massengedankenschinden"] = {
1253677,
},
["Grauwachts Tagebuch"] = {
1253678,
},
["Void Add Spawn"] = {
1253679,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["Schutz der Zauberwache"] = {
1253683,
1253686,
1278049,
1284466,
},
["Banner der Fungianer sammeln"] = {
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
["Neurale Verbindung"] = {
1253705,
1253707,
1253709,
1253710,
1253773,
1271429,
1280215,
},
["Lederbespanntes Wandregal sammeln"] = {
1253706,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
},
["Hauerbewehrten Kronleuchter sammeln"] = {
1253713,
},
["Hauerbewehrte Wandleuchte sammeln"] = {
1253714,
},
["Wolfspelzteppich sammeln"] = {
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
["Fungianischen Sack sammeln"] = {
1253719,
},
["Eleganten Elfenkronleuchter sammeln"] = {
1253720,
},
["Vergoldeten Kronleuchter aus Silbermond sammeln"] = {
1253721,
},
["Große Pein"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Gnade des Nachtbrechers"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["Lunarsturm"] = {
1253732,
1253733,
1253734,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Rissanfälligkeit"] = {
1253744,
},
["Hat Artefaktfähigkeit erlernt"] = {
1253747,
},
["Sterngucker"] = {
1253750,
1253751,
},
["Kampf beitreten"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Leylinienfokussierer greifen"] = {
1253762,
},
["Kosmischer Bruch"] = {
1253764,
},
["Transportmittelkampf erlauben"] = {
1253766,
},
["Leylinienleitung reparieren"] = {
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
["Luminknospe"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["Offenes Feuer"] = {
1253807,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Brille des Leylinientechnikers"] = {
1253816,
1269720,
1277790,
},
["Andersweltlicher Fokus"] = {
1253817,
},
["Dark Star Cosmetics"] = {
1253818,
},
["Leylinien ausrichten"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Chaiselongue der Sin'dorei sammeln"] = {
1253829,
},
["Kann und wird nicht verfehlen"] = {
1253830,
},
["Geweihte Ausrüstung"] = {
1253831,
1253836,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Arkane Klauen"] = {
1253846,
},
["Strahlende Zerstreuung"] = {
1253848,
1253855,
1253864,
1253886,
1253890,
1253910,
1255503,
1282790,
},
["Leichenblüte"] = {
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
["Schrei des Gedankenverfalls"] = {
1253863,
1253872,
},
["[DNT] Maintain Range"] = {
1253866,
},
["Lanze des Himmels"] = {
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
["Konditionierung"] = {
1253887,
},
["Späherwacht"] = {
1253892,
1286400,
},
["Energieverbraucher"] = {
1253893,
},
["Hölzernen Pflanzentopf sammeln"] = {
1253894,
},
["Hölzernen Pflanzkasten sammeln"] = {
1253895,
},
["Zaun der Gründerspitze sammeln"] = {
1253896,
},
["Langen Zaun der Gründerspitze sammeln"] = {
1253897,
},
["Schubkarre der Klingenschlucht sammeln"] = {
1253898,
},
["Leerensternsalve"] = {
1253900,
1253901,
1253904,
},
["Sit [DNT]"] = {
1253912,
},
["Gleven des Himmels"] = {
1253915,
1253984,
1254076,
1254077,
},
["Ruhm des Imperators"] = {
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
["Verzierte Bank aus Eisenschmiede sammeln"] = {
1253922,
},
["Brillante Blütenblattschwinge"] = {
1253924,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["Leuchtende Blütenblattschwinge"] = {
1253927,
},
["Himmelblauer Sporengleiter"] = {
1253929,
},
["Aber ich weigere mich!"] = {
1253930,
},
["Unvollständig"] = {
1253935,
},
["Rötlicher Sporengleiter"] = {
1253938,
},
["Mungogeschosse"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Yakgroßes Maul"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Lichtgezeichnet"] = {
1253965,
},
["Leerenflug"] = {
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
["Böenschuss"] = {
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
["Nappeltritt"] = {
1253988,
},
["Schreie der Gefallenen"] = {
1253996,
1254175,
1254200,
1259729,
1259731,
1259733,
},
["Hinabwerfen"] = {
1253998,
},
["Ewiges Leid"] = {
1254010,
1254016,
1254025,
1254043,
},
["Bananenschlag!"] = {
1254013,
1254050,
},
["Leerenschwingen"] = {
1254020,
},
["Blutspucke"] = {
1254023,
},
["Schnurrstracks weiter"] = {
1254034,
},
["Raubtierverfolgung"] = {
1254035,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Bananenfalle"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Schlammschleuder"] = {
1254058,
1254060,
1254062,
1254063,
1254067,
},
["Erbe des Mitternachthimmels"] = {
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
["Äthertricks"] = {
1254074,
1254078,
},
["Gebrochene Projektion"] = {
1254081,
1254086,
},
["Schlammspritzer"] = {
1254084,
},
["Schattenfraktur"] = {
1254088,
1254299,
},
["Auf den Nether eingestimmt"] = {
1254092,
},
["Essenz aufgeben"] = {
1254096,
1257268,
1284797,
},
["Fass aus Boralus sammeln"] = {
1254099,
},
["Bücherregal des Gezeitenweisen sammeln"] = {
1254100,
},
["Holzschreibtisch mit Tischläufer sammeln"] = {
1254101,
},
["Stabilen Holzschreibtisch sammeln"] = {
1254102,
},
["Geöffneten Sack mit Röstkafa sammeln"] = {
1254104,
1262468,
},
["Versiegelten Sack mit Röstkafa sammeln"] = {
1254105,
},
["Espressomaschine aus Dalaran sammeln"] = {
1254106,
},
["Geläuterten Trollkrug sammeln"] = {
1254107,
},
["Horn-Trinkbecher der Amani sammeln"] = {
1254108,
},
["Horntasse der Amani sammeln"] = {
1254109,
},
["Pilzpergola sammeln"] = {
1254110,
},
["Lichtgeschmiedetes Phasensignal"] = {
1254117,
1254118,
},
["Singularitätseinbruch"] = {
1254159,
1254410,
1254411,
},
["Beißerchen"] = {
1254162,
},
["Umbraldolche"] = {
1254163,
},
["Laufen"] = {
1254165,
1254166,
1254167,
},
["Gebrochene Ausbreitung"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Kampf gegen die Schatten"] = {
1254191,
1254204,
},
["Schlüpfriger Saul"] = {
1254201,
},
["Stabiler Rückzug"] = {
1254202,
},
["Fischhändlerin May"] = {
1254207,
},
["Fischstäbchen-Keith"] = {
1254208,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Erdweber"] = {
1254210,
},
["Festliche Eve"] = {
1254212,
},
["Bündelbob"] = {
1254213,
},
["[DNT] Give Me Swirly Ball"] = {
1254218,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Unkontrollierte Entmaterialisierung"] = {
1254239,
},
["Fesselausbruch"] = {
1254240,
1254241,
},
["Sprungziel"] = {
1254242,
},
["Leerenrückstoß"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Tränen von L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Leerenprojektil"] = {
1254261,
},
["Dolche der Todesberührung"] = {
1254265,
},
["Sternensturz"] = {
1254291,
1254292,
1254293,
1254297,
},
["Aschestrahl"] = {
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
["Ausweichen erlernen"] = {
1254335,
},
["Hinterlist des Äthers"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["Instabiler Teufelsherzkristall"] = {
1254339,
1255200,
1266821,
},
["Projizierte Energie"] = {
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
["Schattenantrieb"] = {
1254370,
},
["Furchtbares Brüllen"] = {
1254373,
},
["Verhexte Krötoffel"] = {
1254376,
},
["Haustier der Wächtereule"] = {
1254381,
},
["Kosmische Sintflut"] = {
1254387,
1254388,
1254389,
},
["Kosmischer Schlick"] = {
1254392,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Krötoffelei"] = {
1254394,
},
["Krötoffelkanone"] = {
1254399,
},
["Pfad der Windläufer"] = {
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
["Ruhelose Masse"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Leerennarbenauslöschung"] = {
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
["Alles muss brennen"] = {
1254512,
},
["Wächter der Zeitwege"] = {
1254513,
},
["Kondensiertes Gelee"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Überlebenden markieren"] = {
1254519,
},
["Gallertartiger Schutz"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["Arkane Überladung!"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["Aufladekugel"] = {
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
["Pfad des dunklen Verfalls"] = {
1254551,
},
["Pfad der unerbittlichen Seuche"] = {
1254555,
},
["Pfad des höchsten Gipfels"] = {
1254557,
},
["Pfad der höhlenartigen Tiefen"] = {
1254559,
},
["Pfad des gebrochenen Kerns"] = {
1254563,
},
["Grausiges Kreischen"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["Pfad des ergebenen Magistrats"] = {
1254572,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Kristallentstehung"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["Energiefreisetzung"] = {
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
["Gepolsterten Stuhl der Admiralität sammeln"] = {
1254602,
},
["Zaun aus Boralus sammeln"] = {
1254603,
},
["Zaunpfahl aus Boralus sammeln"] = {
1254604,
},
["Transportkiste der Prachtmeers sammeln"] = {
1254605,
},
["Kleinen Tisch von Möbelmaat sammeln"] = {
1254606,
},
["Großen Tisch von Möbelmaat sammeln"] = {
1254607,
},
["Kronleuchter des Admirals sammeln"] = {
1254608,
},
["Kommode von Möbelmaat sammeln"] = {
1254609,
},
["Schiffsbugbücherregal sammeln"] = {
1254610,
},
["Hühnerstall aus Brennadam sammeln"] = {
1254611,
},
["Kupferlaterne der Admiralität sammeln"] = {
1254612,
},
["Fleischwolf aus Brennadam sammeln"] = {
1254613,
},
["Sturmsangwasserpumpe sammeln"] = {
1254614,
},
["Sturmsangherd sammeln"] = {
1254615,
},
["Tiragardeemblem sammeln"] = {
1254616,
},
["Bücherregal aus Boralus sammeln"] = {
1254617,
},
["Doppelbücherregal des Gezeitenweisen sammeln"] = {
1254618,
},
["Bett des Admirals sammeln"] = {
1254619,
},
["Stuhl von Möbelmaat sammeln"] = {
1254620,
},
["Tiefhängenden Kronleuchter des Admirals sammeln"] = {
1254621,
},
["Grünes Marktzelt aus Boralus sammeln"] = {
1254623,
},
["Strahlender Segen"] = {
1254624,
},
["Gerahmte Fackel der Gründerspitze sammeln"] = {
1254625,
},
["Langen alten Zaun der Gründerspitze sammeln"] = {
1254626,
},
["Alten Zaun der Gründerspitze sammeln"] = {
1254627,
},
["Zaunpfahl der Gründerspitze sammeln"] = {
1254628,
},
["Alten Zaunpfahl der Gründerspitze sammeln"] = {
1254629,
},
["Wasserrad der Gründerspitze sammeln"] = {
1254630,
},
["Belohnung des Schatzsuchers"] = {
1254631,
1293799,
},
["Kaputten Zaun der Gründerspitze sammeln"] = {
1254632,
},
["Alten kaputten Zaun der Gründerspitze sammeln"] = {
1254633,
},
["Disenchant [DNT]"] = {
1254634,
},
["Schwarze Flut"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Gepolsterten Stuhl sammeln"] = {
1254636,
},
["Sonnenkernzünder"] = {
1254638,
1257988,
1257989,
},
["Pilzbecken des üppigen Gartens sammeln"] = {
1254639,
},
["Sonnenflammenprisma"] = {
1254640,
1255504,
},
["Verfaulende Kugel"] = {
1254641,
1257925,
1257969,
},
["Donnernder Brunnen"] = {
1254642,
1254644,
},
["Erwachter Ungehorsam"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["Abprallendes Chakram"] = {
1254666,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["Feurige Kralle"] = {
1254671,
1254672,
},
["Feurige Aurora"] = {
1254673,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["Windklauen"] = {
1254676,
1254677,
},
["Wütender Wind"] = {
1254678,
1254679,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Lied des Windes"] = {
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
["Mechanopanzer reparieren"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Evasives Elixier"] = {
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
["Illusion brechen"] = {
1254707,
},
["Mitternachtseifer"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Verjüngender Regen"] = {
1254714,
},
["Zwielichtbollwerk"] = {
1254715,
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["Dämmerschleier"] = {
1254722,
1254929,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Hingabe des Zwielichts"] = {
1254724,
1254891,
},
["Auge der Offenbarung"] = {
1254731,
1254733,
1254751,
1254754,
1254755,
},
["Aus dem Krug trinken"] = {
1254732,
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
["Paranoider Stoß"] = {
1254760,
},
["Epochenblitzsalve"] = {
1254761,
1255423,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["Kastenschlüsselsplitter"] = {
1254774,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Boden schrubben (mit Schwamm + Blasen) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Klauenrausch"] = {
1254816,
},
["Fesselblitz"] = {
1254817,
},
["TEST - Material Orb"] = {
1254821,
},
["Herzlichtlauscher"] = {
1254822,
},
["Ausmusterung"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Teleport: Windläuferturm"] = {
1254840,
},
["Endloses Lied"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["Sturmsangkupferbrunnen sammeln"] = {
1254844,
},
["Tiragardeschatztruhe sammeln"] = {
1254846,
},
["Grünen Vorhang der Prachtmeers sammeln"] = {
1254847,
},
["Kupferne Wandleuchte des Gezeitenweisen sammeln"] = {
1254848,
},
["Versorgungsgüterüberraschung der K'areshi-Wissenschaftler-Mission"] = {
1254850,
},
["Nach rechts gebundene Ledervorhänge sammeln"] = {
1254852,
},
["Schlüsselsteinkarte festlegen: Windläuferturm"] = {
1254855,
},
["Verschlingende Nova"] = {
1254856,
},
["Vordertür der Gründerspitze sammeln"] = {
1254859,
},
["Zonenauswahl getroffen"] = {
1254861,
},
["Zonenauswahl zurückgesetzt"] = {
1254863,
},
["Astraltor"] = {
1254872,
1254873,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Forschungsüberschuss"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Warme Sommerwinde"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Hennenhalter"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Zwielichtstreich"] = {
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
["Macht des Zwielichts"] = {
1254889,
1254890,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["Hennenzählen"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
},
["Gemälde \"Der Hochexarch\" sammeln"] = {
1254913,
},
["Gemälde \"Die Waldläuferin der Leere\" sammeln"] = {
1254914,
},
["Gemälde \"Die Vorbotin\" sammeln"] = {
1254915,
},
["Gemälde \"Der Erlöser\" sammeln"] = {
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
["Entropischer Blitz"] = {
1254928,
},
["Ist Zaubernder"] = {
1254931,
},
["Totemischer Ruf"] = {
1254933,
1254934,
1254948,
},
["Unschädlich machen"] = {
1254937,
1254938,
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
["Ritualmagie wirken"] = {
1254947,
1255180,
},
["Ritual wirken"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Wurzeln einäschern"] = {
1254955,
},
["Feuriger Trickschuss"] = {
1254956,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Aufholen"] = {
1254960,
},
["Beerensammeln"] = {
1254962,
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
["Boshafter Strahl"] = {
1255152,
1261439,
1278899,
},
["Rückblick verlassen"] = {
1255153,
},
["Aufholerfahrung verlassen"] = {
1255154,
1255155,
1271820,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Leerengesättigt"] = {
1255158,
},
["Mechanischer Panther-Prototyp MK-0"] = {
1255159,
},
["Quell der Schemen"] = {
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
["Verdrehte Zeit"] = {
1255166,
},
["Explosiver Streuschuss"] = {
1255170,
1255171,
1255174,
},
["Stählerner Panther-Prototyp MK-0"] = {
1255179,
},
["Hängende Fledermaus"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["Bellamymarsch"] = {
1255193,
},
["Gestohlene Texte"] = {
1255197,
},
["Drachenfalken herbeirufen"] = {
1255202,
1255206,
},
["Dämonische Aufbewahrungstruhe sammeln"] = {
1255212,
},
["Seetaugliche Glocke aus Boralus sammeln"] = {
1255213,
},
["Gerahmten Teppich aus Dornogal sammeln"] = {
1255214,
},
["Theke der Steinlichtrast sammeln"] = {
1255215,
},
["Liege der Felsquellen sammeln"] = {
1255216,
},
["Badewanne der Felsquellen sammeln"] = {
1255217,
},
["Obsidiansturm"] = {
1255218,
},
["Stapel mit gestohlenen Texten"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["Arenafalle"] = {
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
["Beerenwirkung"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["Flammenruferdrachenfalke"] = {
1255237,
1255239,
},
["[DNT] Bee Hive"] = {
1255238,
},
["Sternfunkelnder Netherdrache"] = {
1255246,
},
["Teleport: Maisarakavernen"] = {
1255247,
},
["Schlüsselsteinkarte festlegen: Maisarakavernen"] = {
1255252,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Teufelsgeweihter Giftbrutbezwinger"] = {
1255264,
},
["Beeren pflücken"] = {
1255266,
},
["Zündende Flammen"] = {
1255267,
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
["Alngebundene Essenz"] = {
1255277,
1255460,
},
["Dickicht satter Ranken"] = {
1255278,
1255296,
1255333,
1255357,
1255367,
},
["Erste Ankerunterhaltung"] = {
1255280,
1255281,
1255282,
},
["Strahlende Narbe"] = {
1255310,
1255389,
1257746,
1277597,
},
["Flussruderbeere"] = {
1255331,
},
["Gabe der Blüte"] = {
1255332,
},
["heimgesucht"] = {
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
["Schlüsselsteinkarte festlegen: Die Grube von Saron"] = {
1255365,
},
["Teleportieren: Grube von Saron"] = {
1255366,
},
["Glücksbringer getragen"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Teleportieren: Nexuspunkt Xenas"] = {
1255391,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Schlüsselsteinkarte festlegen: Nexuspunkt Xenas"] = {
1255396,
},
["Immun gegen Kontrollverlust"] = {
1255397,
},
["Glücksbringer fallenlassen"] = {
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
["Kampfgildenpunsch der brutalen Heilung"] = {
1255411,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["Schlüsselsteinkarte festlegen: Terrasse der Magister"] = {
1255430,
},
["Teufelsgeweihter Kreischer des Schlächters"] = {
1255431,
},
["Kampfgildentonikum der Stärke"] = {
1255432,
},
["Teleport: Terrasse der Magister"] = {
1255433,
},
["Ballistenfahrzeug beschwören"] = {
1255435,
},
["Kampfgildentonikum der Beweglichkeit"] = {
1255439,
},
["Kampfgildentonikum der Intelligenz"] = {
1255440,
},
["Standfackel der Gründerspitze sammeln"] = {
1255442,
},
["Bebänderten Topf der Klingenschlucht sammeln"] = {
1255443,
},
["Gravierten Thron der Irdenen sammeln"] = {
1255445,
},
["Bank aus Freyholtz sammeln"] = {
1255446,
},
["Bücherregal aus Dornogal sammeln"] = {
1255447,
},
["Ruheplattform aus Bummelgau sammeln"] = {
1255448,
},
["Verachtungsschwingengestalt des Teufelsdruiden"] = {
1255451,
},
["Eifernder Hammer"] = {
1255452,
},
["Windende Dunkelheit"] = {
1255454,
1255455,
1255457,
},
["Teufelsgeweihter Wolfsfalke"] = {
1255456,
},
["Teufelsgeweihte Scheibe des Erzmagiers"] = {
1255463,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Drohende Gerechtigkeit"] = {
1255466,
1255468,
1255469,
},
["Teufelsgeweihter Begleiter des Großmeisters"] = {
1255467,
},
["Teufelsgeweihtes Streitross des Hochlords"] = {
1255471,
},
["Teufelsgeweihter Sucher des Hohepriesters"] = {
1255475,
},
["Teufelsgeweihtes Omen der Schattenklinge"] = {
1255477,
},
["Teufelsgeweihtes Sturmgewitter des Scharfsehers"] = {
1255478,
},
["Teufelsgeweihtes Schreckensross des Netherlords"] = {
1255480,
},
["Teufelsgeweihter Kriegswyrm"] = {
1255482,
},
["Zusammenrotten"] = {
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
["Laterne aus Fallsprung sammeln"] = {
1255490,
},
["Sitz aus Freyholtz sammeln"] = {
1255491,
},
["Tisch aus Freyholtz sammeln"] = {
1255492,
},
["Kohlenpfanne aus Dornogal sammeln"] = {
1255493,
},
["Hängelaterne aus Dornogal sammeln"] = {
1255494,
},
["Hängende Wandleuchte aus Dornogal sammeln"] = {
1255495,
},
["Laternenmast der Kernwegwache sammeln"] = {
1255496,
},
["Schneewalze"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Überwältigende Bedrohung"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Unvollendete Verzauberung eines Studenten"] = {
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
["Flammenprojektion"] = {
1255547,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Zauberschmierheft"] = {
1255549,
1255551,
1255552,
},
["Abgekupfertes uraltes Schriftstück"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Ist Vollstrecker"] = {
1255559,
},
["Kreuzfahrersturm"] = {
1255567,
},
["Unterbrechung 1"] = {
1255568,
1255571,
},
["Unterbrechung 2"] = {
1255572,
1255573,
},
["Unterbrechung 3"] = {
1255574,
1255575,
},
["Knirschende Leere"] = {
1255579,
1255680,
1255683,
},
["Abrechnung der Nacht"] = {
1255580,
1255581,
1255582,
1255583,
1320932,
},
["Nulleaus"] = {
1255592,
1255593,
},
["Umbralbeschuss"] = {
1255594,
1255624,
},
["Alchemieexperiment eines Studenten"] = {
1255596,
1255597,
1255598,
},
["Strahlende Morgendämmerung"] = {
1255622,
1255623,
1255627,
},
["Spektrale Rückstände"] = {
1255629,
},
["Morataris unendliche Weisheit"] = {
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
["Endless March Previs Portal"] = {
1255679,
1285065,
1285069,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protokoll der Gewalt"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Versorgungsprotokoll"] = {
1255687,
},
["Prädationsprotokoll"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Kristalline Verwerfung"] = {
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
["Leerenkugel ermächtigen"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Leerenfluch"] = {
1255701,
},
["Bollwerk errichten"] = {
1255702,
1271432,
},
["Schleim rufen"] = {
1255703,
1255705,
},
["Nachtsturz"] = {
1255713,
},
["Kettenwandregal der Irdenen sammeln"] = {
1255714,
},
["Lagerzelt des Fallsprungaußenpostens sammeln"] = {
1255715,
},
["Zaun der Algari sammeln"] = {
1255716,
},
["Zaunpfahl der Algari sammeln"] = {
1255717,
},
["Brunnen aus Freyholtz sammeln"] = {
1255718,
},
["Markteimer der Schmiedegründe sammeln"] = {
1255719,
},
["Vorratstruhe der Irdenen sammeln"] = {
1255720,
},
["Aufbewahrungstruhe der Metbrauerei sammeln"] = {
1255721,
},
["Ziel des Streiters der Irdenen sammeln"] = {
1255722,
},
["Nachbildung: Stasiskapsel der Erweckungsmaschine sammeln"] = {
1255723,
},
["Großes Fass aus Gundargaz sammeln"] = {
1255724,
},
["Vorratsfass der Metbrauerei sammeln"] = {
1255725,
},
["Getrocknete gilnearische Rosen sammeln"] = {
1255726,
},
["Kletterranke vom Hyjal sammeln"] = {
1255727,
1262464,
},
["Uralte Ritualschriftrolle der Zandalari sammeln"] = {
1255728,
1262465,
},
["Pylonfragment sammeln"] = {
1255729,
1262472,
},
["Inaktive filigrane Mondlampe sammeln"] = {
1255730,
},
["Verzierten Prachtmeeranker sammeln"] = {
1255731,
1262476,
},
["Elegantes elfisches Himmelbett sammeln"] = {
1255732,
},
["Juwelenbesetzte Elfentruhe sammeln"] = {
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
["Versengendes Strahlen"] = {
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
["Mitternachtsmanifestation"] = {
1255763,
1258744,
1259275,
},
["Aufgespießten Fisch halten"] = {
1255769,
},
["Abgewiesen"] = {
1255775,
1255776,
},
["Teufelsgeweihte Sichel des Zerrütters"] = {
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
["Schlüssel zur Arkantine"] = {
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
["Strahlender Sonnenstein"] = {
1255804,
1255947,
},
["Energetisierte Kerne"] = {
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
["Nullstrahl"] = {
1255819,
1255822,
1262623,
1262651,
1262656,
1262676,
1262688,
1262999,
1263057,
1283856,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Verderbte Klingen des gefallenen Königs"] = {
1255831,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Schwären"] = {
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
["Gravitationstrichter"] = {
1255851,
1255854,
1255855,
1285488,
1285591,
1285594,
1285595,
1285630,
1285936,
1285937,
1285938,
},
["Singularitätsportal"] = {
1255852,
},
["Glutschwingenverbrennung"] = {
1255853,
1255856,
1255857,
},
["Runensteinlieferung"] = {
1255859,
1303821,
},
["Zelt der Archäologischen Akademie sammeln"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Thron des Kriegsherrn der Horde sammeln"] = {
1255876,
},
["Vordertür aus Bel'ameth sammeln"] = {
1255877,
},
["Aquarium des Mondfeiernden sammeln"] = {
1255878,
},
["Kosmisches Geschoss"] = {
1255879,
},
["Schleim angelockt"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Umbrastrahl"] = {
1255884,
1255885,
1269935,
1269936,
},
["Hülle des Vergessens"] = {
1255886,
},
["Portal für Ausgeburt der Leere erscheint in"] = {
1255890,
},
["In Strahl auflösen"] = {
1255892,
1255910,
1255915,
1258162,
},
["Dunkle Hingabe"] = {
1255893,
1255896,
1256352,
},
["Lagerfeuer aus Tirisfal sammeln"] = {
1255900,
},
["Seuchenfeuerkerze sammeln"] = {
1255901,
},
["Nachbildung einer Bohrvorrichtung der Grollenden Einöde sammeln"] = {
1255902,
},
["Kronleuchter aus Gundargaz sammeln"] = {
1255903,
},
["Wiege des Mondfeiernden sammeln"] = {
1255904,
},
["Breite Kissenrolle des Mondfeiernden sammeln"] = {
1255905,
},
["Kissenrolle des Mondfeiernden sammeln"] = {
1255906,
},
["Sichtblende des Mondfeiernden sammeln"] = {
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
["Fokusziel"] = {
1255930,
},
["Beim Töten ausgelöste Effekte"] = {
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
["Erinnerung an Frost"] = {
1255967,
},
["Sichel des Zerrütters"] = {
1255968,
1255977,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Tauschen"] = {
1255971,
1264545,
1266608,
},
["Ihr seid raus!"] = {
1255972,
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
["Die Wurzeln entwirren"] = {
1255985,
},
["Verzierten Schminktisch des Mondfeiernden sammeln"] = {
1255991,
},
["Puderdose des Mondfeiernden sammeln"] = {
1255992,
},
["Bambuskanister des Mondfeiernden sammeln"] = {
1255993,
},
["Teetablett des Mondfeiernden sammeln"] = {
1255994,
},
["Teetasse des Mondfeiernden sammeln"] = {
1255995,
},
["Teekanne des Mondfeiernden sammeln"] = {
1255996,
},
["Teeservice des Mondfeiernden sammeln"] = {
1255997,
},
["Vase des Mondfeiernden mit Ahornzweig sammeln"] = {
1255998,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Düsterschritt"] = {
1256005,
1256006,
1256042,
1256132,
1286327,
},
["Schattenwandsprung"] = {
1256007,
},
["Unnachgiebiger Geist"] = {
1256016,
},
["Periodische Nullzone"] = {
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
["Tollkühner Eifer"] = {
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
["Schreckliche Macht"] = {
1256027,
1293726,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Lauernde Visionen"] = {
1256031,
},
["Atemanzeige - Sinkt um X"] = {
1256033,
},
["Atemanzeige - Sinkt um 5"] = {
1256036,
},
["Nullnichtig"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Auferstandener Schlächter"] = {
1256049,
},
["Falle: Sande der Zeit"] = {
1256050,
},
["Leerenloch"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Foto machen"] = {
1256054,
},
["Falkenblick Max Tarnknipser 90"] = {
1256056,
1256057,
1269952,
},
["Zerreißendes Aufspießen"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
},
["Ensemble: Teufelsgeweihtes Ornat des Sargereikommandanten"] = {
1256063,
},
["Ensemble: Lichtgebundenes Ornat des Sargereikommandanten"] = {
1256064,
},
["Ensemble: Höllengeschmiedetes Ornat des Sargereikommandanten"] = {
1256065,
},
["Ensemble: Leerengezeichnetes Ornat des Sargereikommandanten"] = {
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
["Harpunentaufinale"] = {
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
["Zeichen der Schattenlande"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Requisitenkrempel erschaffen"] = {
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
["Schattenschleiervernichtung"] = {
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
["Illusion: Teufelsbrecher"] = {
1256110,
},
["Köstliche Delikatesse"] = {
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
["Ans Essen denken"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Eisige Präsenz"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["Ensemble: Munition des Wellenskornjägers"] = {
1256149,
},
["Ensemble: Windläuferköcher"] = {
1256152,
},
["Arsenal: Waffen des teufelsgeschmiedeten Ritters"] = {
1256156,
},
["Ensemble: Mäntel des Nachtbrunnens"] = {
1256159,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Bedrohliches Antlitz"] = {
1256169,
},
["Exzentromagischer Impuls"] = {
1256171,
1266042,
},
["Umbralzorn"] = {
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
["Reglos"] = {
1256188,
1284069,
},
["Tauchgang beenden"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Übersicht zum Leylinienfokussierer"] = {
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
["Leylinienfokussierer installieren"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Trägt Leylinienfokussierer"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Ausgang - Bestätigungsaufruf"] = {
1256221,
},
["Atemanzeige - Steigt um X"] = {
1256226,
},
["Ick und Krick"] = {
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
["Saronitträger"] = {
1256255,
},
["Ritualbarriere"] = {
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
["Unheiliges Bersten"] = {
1256267,
1256323,
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Geborgenes gestohlenes Geschenk"] = {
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
["Geläuterte grobe Axt sammeln"] = {
1256290,
},
["Verehrten Tiefensteintisch sammeln"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Begrüßt das Ende"] = {
1256294,
1256309,
},
["Massenbeschleunigung"] = {
1256295,
},
["Überschüssige Infusion"] = {
1256299,
},
["Massive Teufelsdetonation"] = {
1256300,
},
["Leerenfallmeteor"] = {
1256303,
1256304,
1256305,
1256306,
1266127,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Nullwelle"] = {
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
["Beere fallenlassen"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["Totenbeschwörung"] = {
1256333,
1256385,
},
["Beere erschaffen"] = {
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
["Inhaltslosigkeit der Leere"] = {
1256351,
1280086,
},
["Weltenmörder"] = {
1256353,
1256616,
1256617,
1256618,
1256619,
1266123,
},
["Untote Eruption"] = {
1256354,
1256356,
1256357,
1256378,
1256381,
1256382,
1256383,
},
["Implodierender Stoß"] = {
1256355,
1280087,
},
["Verschlingende Essenz"] = {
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
["Gezacktes Reißen"] = {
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
["Verheißungsvoller Pixiu"] = {
1256380,
},
["In Licht getaucht"] = {
1256384,
},
["Das ewige Ei"] = {
1256391,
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
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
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
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2 to storage"] = {
1256422,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2 to storage"] = {
1256423,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01.m2 to storage"] = {
1256425,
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
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2 to storage"] = {
1256429,
},
["Elegante bedeckte Bank sammeln"] = {
1256430,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Elegante geschnitzte Bank sammeln"] = {
1256432,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Prachtvolles elfisches Bücherregal sammeln"] = {
1256434,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Nachbildung der Hoffnung des Himmels sammeln"] = {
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
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Gebundene Vorhänge aus Silbermond sammeln"] = {
1256442,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Schleierwurzelbrunnen sammeln"] = {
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
["Ausgegrabenen Sarkophagdeckel der Amani sammeln"] = {
1256448,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Ledergebundenes Wandregal der Haranir sammeln"] = {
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
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Rutaanisporenkapsel sammeln"] = {
1256461,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Ritualverfluchten Sarkophag sammeln"] = {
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
["Ausgegrabenen Sarkophagsockel der Amani sammeln"] = {
1256467,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Kleinen eleganten gepolsterten Stuhl sammeln"] = {
1256473,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Meisterhaften Grabstein der Sin'dorei sammeln"] = {
1256475,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Ehrenstein der Sin'dorei sammeln"] = {
1256479,
},
["Diamantehrenstein sammeln"] = {
1256482,
},
["Eleganten Elfenschreibtisch sammeln"] = {
1256484,
},
["Geschnitztes elfisches Bücherregal sammeln"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Prachtvolle Elfenbank sammeln"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Bestickten Stuhl des Sonnenzorns sammeln"] = {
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
["Wurzelgebundenen Bottich sammeln"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Wegweiser von Harandar sammeln"] = {
1256502,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Schattenkommunikation"] = {
1256512,
1256592,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["Verzehrende Wunde"] = {
1256519,
1256527,
},
["Benutzter Tiefentauchertank"] = {
1256521,
},
["Fluch der Zögerlichkeit"] = {
1256526,
},
["Unterbrechendes Heulen"] = {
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
["Abtrünnige Plünderin"] = {
1256544,
},
["Fleischgigantenstück"] = {
1256545,
1256585,
},
["Lichtgesegneter Bolzen"] = {
1256546,
1256559,
},
["Fleischstück"] = {
1256553,
1256560,
},
["Materie kollabieren"] = {
1256555,
1256580,
},
["Turmhoch"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Gebräu schlürfen"] = {
1256575,
},
["Verbotenes Opfer"] = {
1256576,
},
["Thalassiche Truhe sammeln"] = {
1256587,
},
["Astalors Wasserpfeife sammeln"] = {
1256588,
},
["Dekorflasche mit 590er Quel'Lithien-Rotwein sammeln"] = {
1256589,
},
["Diktiergerät der thalassischen Akademie sammeln"] = {
1256590,
},
["Weinregal der Sin'dorei sammeln"] = {
1256591,
},
["Garderobe aus Goldhain sammeln"] = {
1256595,
},
["Offenes Zelt aus Iskaara sammeln"] = {
1256596,
},
["Schmiedeamboss aus Iskaara sammeln"] = {
1256597,
},
["Kochtopf aus Iskaara sammeln"] = {
1256598,
},
["Hängelampenfisch aus Iskaara sammeln"] = {
1256599,
},
["Hängelaterne aus Iskaara sammeln"] = {
1256600,
},
["Stehlaterne aus Iskaara sammeln"] = {
1256601,
},
["Meditatives Räuchergefäß der Tuskarr sammeln"] = {
1256602,
},
["Krabbenfischerkorb der Tuskarr sammeln"] = {
1256603,
},
["Pelzbesetzten Arbeitstisch aus Iskaara sammeln"] = {
1256604,
},
["Postsack der Tuskarr sammeln"] = {
1256605,
1324027,
},
["Flossenteekanne aus Iskaara sammeln"] = {
1256606,
},
["Aufschnittplatte aus Iskaara sammeln"] = {
1256607,
},
["Legendären Suppentopf des großen Kinook sammeln"] = {
1256608,
},
["Bogen von Iskaara sammeln"] = {
1256609,
},
["Verschrammten orcischen Speer sammeln"] = {
1256610,
},
["Grollhufbalgteppich sammeln"] = {
1256611,
},
["Zerlesene Geschichte der Kriegshäuptlinge sammeln"] = {
1256612,
},
["Sandigen Vulperawandteppich sammeln"] = {
1256613,
},
["Schmetterlingslicht des üppigen Gartens sammeln"] = {
1256614,
},
["Frühlingsblütenkranz sammeln"] = {
1256615,
},
["Arsenal: Schwerter der Mo'arg"] = {
1256620,
},
["Arsenal: Knochensensen"] = {
1256623,
},
["Arsenal: Unsterbliche Streitkolben"] = {
1256624,
},
["Arsenal: Hornkolben der Mo'arg"] = {
1256625,
},
["Arsenal: Edelsteine der lichtgeschmiedeten Draenei"] = {
1256626,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Bedrohlicher Rausch"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Herausforderer Tuktuk"] = {
1256637,
},
["Herausforderer Ziny"] = {
1256639,
},
["Vampirischer Einstich"] = {
1256640,
1297863,
},
["Herausforderer Brakko"] = {
1256642,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["Kobaltfarbener Phasenjäger"] = {
1256677,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Alnsturm"] = {
1256681,
1256684,
},
["Schleier der Trauer"] = {
1256683,
},
["Verschlinger von Champions"] = {
1256685,
},
["Ewiger Stein"] = {
1256686,
},
["Arkanes Verschlingen"] = {
1256691,
1256693,
},
["Holz finden"] = {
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
["Thrall beginnen"] = {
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
["Bereit für die Arbeit!"] = {
1256736,
},
["Resonante Agonie"] = {
1256737,
},
["Ereigniszeit - Im Skript berechnen"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["Mörderischer Sprung"] = {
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
["Pein ermächtigen"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["Triefendes Relikt des ungeträumten Gottes"] = {
1256790,
},
["Template - Trinket - Use"] = {
1256791,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Aln'sharans Segen"] = {
1256798,
},
["Aln'sharans Geschenk"] = {
1256801,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["Ensemble: Kampfrüstung des Weltenentweihers"] = {
1256805,
},
["Kleinen Holzschrank sammeln"] = {
1256806,
},
["Kohleofen sammeln"] = {
1256807,
},
["Stabiles Holzwaschbecken sammeln"] = {
1256808,
},
["Stabile Holzbadewanne sammeln"] = {
1256809,
},
["Ensemble: Kampfrüstung des eifrigen Teufelsschleuderers"] = {
1256810,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Kunstpavillon sammeln"] = {
1256818,
},
["Immersangkristallglas sammeln"] = {
1256819,
},
["590er Quel'Lithien-Rotwein sammeln"] = {
1256820,
},
["Gemälde \"Silbermond im Sommer\" sammeln"] = {
1256821,
},
["Gemälde \"Die letzten Tage des Semesters\" sammeln"] = {
1256822,
},
["Gemälde \"Eine Brücke über ruhigem Wasser\" sammeln"] = {
1256823,
},
["Gemälde \"Familienporträt\" sammeln"] = {
1256824,
},
["Ungerahmtes Gemälde \"Brunch und ein Buch\" sammeln"] = {
1256825,
},
["Gemälde \"Immersang zur Blüte\" sammeln"] = {
1256826,
},
["Gemälde \"Die Kraft der Natur\" sammeln"] = {
1256827,
},
["Ungerahmtes Gemälde \"Beschützer des Flusses\" sammeln"] = {
1256828,
},
["Ungerahmtes Gemälde \"Isolation\" sammeln"] = {
1256829,
},
["Ungerahmtes Gemälde \"Die gefallenen Beschützer\" sammeln"] = {
1256830,
},
["Ungerahmtes Gemälde \"Immersang im Herbst\" sammeln"] = {
1256831,
},
["Ungerahmtes Gemälde \"Rückgewinnung\" sammeln"] = {
1256832,
},
["Gemälde \"Brunch und ein Buch\" sammeln"] = {
1256833,
},
["Gemälde \"Immersang im Herbst\" sammeln"] = {
1256834,
},
["Gemälde \"Isolation\" sammeln"] = {
1256835,
},
["Gemälde \"Rückgewinnung\" sammeln"] = {
1256836,
},
["Gemälde \"Das Licht blüht\" sammeln"] = {
1256837,
},
["Gemälde \"Die gefallenen Beschützer\" sammeln"] = {
1256838,
},
["Gemälde \"Beschützer des Flusses\" sammeln"] = {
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
["Flugpunkt: Sonnentötersanktum"] = {
1256854,
},
["Sich selbst übergießen"] = {
1256857,
},
["Bannfokus"] = {
1256860,
1269649,
},
["Entzaubernder Sprung"] = {
1256861,
1256885,
1269650,
},
["Antimagischer Pfeil"] = {
1256862,
1257283,
1269652,
},
["Uhrwerkwächter"] = {
1256863,
1269654,
},
["In der Nähe gefundener Möbel"] = {
1256866,
},
["Grunderprobter Tank"] = {
1256868,
},
["Nalorakks Sauerstofftank"] = {
1256869,
},
["Verstärkte Lötnähte"] = {
1256871,
},
["Tiefenschmiere"] = {
1256872,
},
["Pahks Grabenflossen"] = {
1256873,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Quälende Erschöpfung"] = {
1256881,
1257015,
1257016,
1261028,
1261030,
},
["Entzaubernde Lohe"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Disharmonischer Nebel"] = {
1256890,
},
["Himmlischer Zorn"] = {
1256894,
},
["Blick des Alnsehers"] = {
1256896,
},
["Kiste versiegeln"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Kernfunkenüberladung"] = {
1256921,
1257053,
1257126,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Lieferung"] = {
1256924,
1256925,
},
["Wurzelausbruch"] = {
1256933,
1256934,
},
["Flankiert"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["Ausliefern!"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["Kiste liefern!"] = {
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
["Verwundeter Künstler"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Aktive Sporen"] = {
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
["Lichtholz verderben"] = {
1257054,
},
["Abscheuliches Aas"] = {
1257058,
},
["Kernfunkenleiter"] = {
1257063,
1265319,
},
["Glanz der Rechtschaffenen"] = {
1257064,
1257066,
},
["Sternensplitterwelpling"] = {
1257069,
},
["Sandiges Vulperabanner sammeln"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Geläuterten groben Hammer sammeln"] = {
1257073,
},
["Leere Leinwand sammeln"] = {
1257074,
},
["Ungerahmtes Gemälde \"Das Licht blüht\" sammeln"] = {
1257075,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Offene stabile Holzkiste sammeln"] = {
1257077,
},
["Kernfunkenwoge"] = {
1257078,
1257079,
1257091,
1262499,
1265332,
1265334,
1284664,
},
["Auflebendes Aas"] = {
1257081,
},
["Geschmolzener Ausstoß"] = {
1257084,
1257086,
},
["Zehrendes Miasma"] = {
1257085,
1257087,
1258202,
1272102,
},
["Nekrotische Welle"] = {
1257088,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Verbleibendes Miasma"] = {
1257093,
1258192,
1276611,
},
["Bestätigter Abschuss"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Unsteter Schock"] = {
1257099,
1257105,
},
["Schaltkreissinn"] = {
1257100,
},
["Grämlicher Schattenball"] = {
1257104,
1260831,
},
["In einem Geplänkel"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["Wird entschärft..."] = {
1257119,
1264640,
1264642,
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
["Üble Krötoffel"] = {
1257161,
1257163,
1257164,
},
["Glücksbringersammeln"] = {
1257162,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Dekorationsbelohnung 'Die Waffen nieder' zur Haustruhe hinzufügen"] = {
1257166,
},
["Versunkenes Relikt"] = {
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
["Manifestation des Schemen"] = {
1257175,
1257197,
1318256,
1318258,
1318281,
1321031,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Insigne der Verheerten Inseln"] = {
1257179,
},
["\"Bleibt ein Weilchen und hört zu\" abbrechen"] = {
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
["Kreatur einsammeln"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Astraler Einschlag"] = {
1257216,
1257220,
1257221,
},
["Großer Magnet"] = {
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
["Auge der Vernichtung"] = {
1257299,
1257322,
1257327,
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["Leuchtpartikel"] = {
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
["Granaten der Düsternisverschmolzenen"] = {
1257344,
},
["Granate der Düsternisverschmolzenen"] = {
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
["Wurzelbeschuss"] = {
1257354,
1257355,
},
["Umbralatrium"] = {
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
["Blendendes Strahlen"] = {
1257367,
1257618,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Vernichtende Explosion"] = {
1257504,
1257510,
},
["Grausiger Schutz"] = {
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
["Kernfunkendetonation"] = {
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
["Staffelei des Sin'dorei-Künstlers sammeln"] = {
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
["Erblühen des Waldes"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["Zugriff verweigert"] = {
1257536,
},
["Zugriff verweigert!"] = {
1257539,
},
["Illidaritor"] = {
1257547,
},
["Umbralleuchtfeuer"] = {
1257548,
},
["Falle: Rauch und Spiegel"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Andenken an Epochenherausforderungen"] = {
1257555,
1282312,
},
["Opferaegis"] = {
1257556,
1257587,
1257592,
1257873,
1260820,
1260821,
1260824,
},
["Sprecht mit Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Leerenunterdrückt"] = {
1257562,
1284950,
},
["Portal: Argus [DNT]"] = {
1257564,
},
["Göttliche List"] = {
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
["Leerenfeuer"] = {
1257572,
1257573,
1257578,
1257583,
1257646,
},
["Fliegt"] = {
1257584,
},
["Fachmännischer Überflussbergbau"] = {
1257589,
},
["Flag Midnight Promotional"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["Dem Tod ins Auge sehen"] = {
1257600,
},
["Zwielichtkrachen"] = {
1257609,
1257637,
1260827,
1260829,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["Treibende Kugeln"] = {
1257651,
1263157,
1273030,
1281393,
1282537,
1309527,
},
["Schattenfrostsalve"] = {
1257653,
},
["Verweilender Frost"] = {
1257654,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["Unerwünschte Verwüstung"] = {
1257658,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Astraler Lack des Eroberers"] = {
1257668,
},
["Astrale Lackfarbe des Eroberers"] = {
1257669,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Stimmungsbringer"] = {
1257685,
},
["Kleines hauerbewehrtes Bett aus Orgrimmar sammeln"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Wurzelgewebte Tür sammeln"] = {
1257691,
},
["Verloren im Riss"] = {
1257694,
1257695,
1257696,
1258078,
},
["Echos neu entfacht - Abgeschlossen"] = {
1257702,
},
["Verlockende Blase"] = {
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
["TEST - ABUNDANCE"] = {
1257726,
},
["Tentakelmonster"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["Splittereruption"] = {
1257737,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Replik der Exodar"] = {
1257742,
1288866,
},
["1. Heilmittel beobachten"] = {
1257744,
},
["Kernfunkennova"] = {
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
["Fachmännische Kräuterkunde"] = {
1257756,
},
["Schneidereifachwissen"] = {
1257760,
},
["Fachmännische Alchemie"] = {
1257761,
},
["Fachmännische Schmiedekunst"] = {
1257762,
},
["Fachmännische Ingenieurskunst"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Zutatenspiel – Abdecken"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Fachmännische Lederverarbeitung"] = {
1257767,
},
["Fachmännische Inschriftenkunde"] = {
1257768,
},
["Fachmännische Juwelierskunst"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Halazziblitze"] = {
1257775,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Schredderkrallen"] = {
1257780,
1257781,
1257782,
1265819,
1270822,
},
["Fleischiges Monstrum"] = {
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
["Silbermondparade"] = {
1257796,
1259659,
},
["Falle: Sphäre der Leere"] = {
1257798,
},
["Geisterhafter Leerenschattierer"] = {
1257803,
},
["Isolierende Verhexung"] = {
1257806,
1257807,
1257813,
},
["Schwerer Bolzen"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Trampeln der Ahnen"] = {
1257839,
1257847,
1257853,
1257879,
},
["Fackel der Erinnerung"] = {
1257846,
},
["Zwitschern"] = {
1257858,
},
["Verfluchtes Bildnis"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["2. Heilmittel beobachten"] = {
1257867,
},
["3. Heilmittel beobachten"] = {
1257868,
},
["Wahnsinnige Hysterie"] = {
1257869,
},
["Urne platzieren"] = {
1257872,
},
["Schattenflammenermächtigung"] = {
1257874,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Uralte Samenkörner"] = {
1257878,
1257905,
1257906,
1276152,
1276516,
1276517,
},
["Umschattet"] = {
1257880,
},
["Zerschmetterte Maske"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Zerschmettern der Ahnen"] = {
1257895,
1257898,
},
["Trauer erschaffen"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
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
["Blutübertragenes Pathogen"] = {
1257927,
},
["Schmiedehammer der Klingenschlucht sammeln"] = {
1257929,
},
["Bergarbeiterspitzhacke der Klingenschlucht sammeln"] = {
1257930,
},
["Holzarbeiterhandsäge der Klingenschlucht sammeln"] = {
1257931,
},
["Handwerkermeißel der Klingenschlucht sammeln"] = {
1257932,
},
["Peonschaufel der Klingenschlucht sammeln"] = {
1257933,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["Labt Euch!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Leerenfolter"] = {
1257940,
},
["Blutgeboreneninfektion entfernen"] = {
1257941,
},
["Berührung des Erzmagiers"] = {
1257942,
1257947,
1257950,
1258036,
1258134,
},
["Teufelsgolem"] = {
1257949,
},
["Dreifach getestetes Dampfventil sammeln"] = {
1257951,
},
["Verrückte wissenschaftliche Entwürfe sammeln"] = {
1257952,
},
["Elektrische Sicherheitsverkabelung sammeln"] = {
1257953,
},
["Steuerkonsole aus Mechagon sammeln"] = {
1257954,
},
["Klemmenden Hebel sammeln"] = {
1257955,
},
["Turboprofi-Doppelhebel sammeln"] = {
1257956,
},
["Mechanische Anzeige sammeln"] = {
1257957,
},
["Duale mechanische Anzeige sammeln"] = {
1257958,
},
["Lebhafte Kolben sammeln"] = {
1257959,
},
["Stabilen Treibriemen sammeln"] = {
1257960,
},
["Blau-Glühlaterne sammeln"] = {
1257961,
},
["Mechanisches Z-205-Gerät sammeln"] = {
1257962,
},
["Gut geöltes Maschinenzahnrad sammeln"] = {
1257963,
},
["Improvisierten elektrischen Verbinder sammeln"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Miniaturaufladestation sammeln"] = {
1257966,
},
["Galvanisches Lagerungs- und Wartungsgerät sammeln"] = {
1257967,
},
["Frühlingsblütenhängestuhl sammeln"] = {
1257968,
},
["Heranreifende Energie"] = {
1257984,
},
["Schreckensflegel"] = {
1257986,
},
["Kontrolle"] = {
1257999,
},
["Adler der Blutfratzen beschwören"] = {
1258005,
},
["Zügeln"] = {
1258006,
1258007,
1258008,
},
["Hochziehen"] = {
1258010,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Worte rezitieren"] = {
1258014,
1258051,
},
["Segen des Loa"] = {
1258017,
},
["[DNT] Accept"] = {
1258022,
},
["Kafakoller"] = {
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
["[DNT]5 Murloc in bubble"] = {
1258027,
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
["Salben"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Leereneifer"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Set Need Value"] = {
1258076,
},
["Leichen schänden"] = {
1258077,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["Schatten stehlen"] = {
1258086,
},
["Unheimliche Wiederherstellung"] = {
1258092,
1258093,
1258095,
1258096,
1258097,
1258098,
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
["Dunduns Auserwählter"] = {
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
["Jeder für sich"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
1263365,
},
["Gewählte Falle: Leere"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Gewählte Falle: Rauch"] = {
1258126,
},
["Gewählte Falle: Sand"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["Verdichteter Wind"] = {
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
["Drei-Sterne-Bewertung"] = {
1258145,
},
["Ein-Stern-Bewertung"] = {
1258146,
},
["Schreckensportal"] = {
1258147,
1258157,
1258167,
},
["Windchakram"] = {
1258148,
1258152,
1258160,
},
["Klatsch!"] = {
1258149,
},
["Ritualkreis einbeschreiben"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["Verfluchtes Spucken"] = {
1258159,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Reue erschaffen"] = {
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
["Verlust erschaffen"] = {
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
["Kleinen quadratischen Tisch der Klingenschlucht sammeln"] = {
1258212,
},
["Wertvollen Schädel des Ogerchampions sammeln"] = {
1258213,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Mittlere Zellenlinie"] = {
1258224,
1258225,
},
["Hexerstecken der Blutfratzen"] = {
1258230,
1258246,
1258247,
},
["Nicht schon wieder"] = {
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
["Litanei des lichtblinden Zorns"] = {
1258275,
1263721,
1263727,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["Zeit, zu gleiten!"] = {
1258280,
},
["Hochziehen! Hochziehen!"] = {
1258281,
},
["Eine Fassrolle machen!"] = {
1258282,
},
["Leuchtfeuer des lichtblinden Zorns"] = {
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
["Metallformung"] = {
1258334,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Krempelkrämer"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Flucht aus Durnholde"] = {
1258342,
1260571,
},
["Glücksbringerbelohnung"] = {
1258346,
},
["Abyssale Besserung"] = {
1258347,
},
["[DNT] Self Ping"] = {
1258348,
},
["Requisiten entfernen"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Finder entfernen"] = {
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
["Singvogelattrappe beschwören"] = {
1258358,
},
["Loa beginnen"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Falle: Singvogel"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["Zur Burg zurückkehren"] = {
1258383,
},
["Überwältigende Infektion"] = {
1258385,
},
["Rasender Frosch"] = {
1258386,
1258389,
},
["Meisterschaft: Meister der Waffen"] = {
1258398,
},
["Grasberührt"] = {
1258402,
},
["Verbesserter Aspekt des Geparden"] = {
1258407,
},
["Bücher zurückgeben"] = {
1258408,
1258415,
},
["Holzfälleraxt der Klingenschlucht sammeln"] = {
1258421,
},
["Strahlende Leuchtkugel Ping"] = {
1258422,
},
["Strahlende Leuchtkugel"] = {
1258423,
1258424,
1258425,
1258427,
},
["Quälende Klinge"] = {
1258432,
1258433,
},
["Spaltschlag"] = {
1258435,
},
["Durchdringende Eiseskälte"] = {
1258437,
1283767,
},
["Sensenschlag"] = {
1258438,
},
["Frostbannschlag"] = {
1258439,
1258445,
1282170,
},
["Nekromantische Infusion"] = {
1258448,
1259791,
},
["Unsterblicher Bund"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Verrottende Hiebe"] = {
1258458,
1258459,
1262929,
1262930,
},
["Schlurfender Spurt"] = {
1258473,
},
["Magmawoge"] = {
1258475,
},
["Zur Gründerspitze teleportieren"] = {
1258476,
},
["Schreckenssumpfgraben"] = {
1258479,
},
["Zur Klingenschluchtküste teleportieren"] = {
1258484,
},
["Verbesserter Aspekt der Schildkröte"] = {
1258485,
},
["Mistmorastgriff"] = {
1258488,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Nächstes Zwitschern"] = {
1258493,
1258566,
},
["Welkender Transfer"] = {
1258498,
1260742,
1261329,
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
["Verschlingende Explosion"] = {
1258521,
1320906,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Erste Hilfe abbrechen"] = {
1258532,
},
["Instabiler Leerendurchwirker"] = {
1258535,
},
["Schlachtzug Leerenspitze im Geschichtenmodus betreten"] = {
1258536,
},
["Wyrms beschwören"] = {
1258537,
},
["Wyrm beschwören"] = {
1258538,
1258540,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Kostbarer Schmuck"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Überraschungsangriff"] = {
1258556,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["Donnerhufhimmelsross"] = {
1258573,
},
["Sturmgoldhimmelsross"] = {
1258574,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Nekrotische Verhexung"] = {
1258590,
1258604,
1258845,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["Abschlachten!"] = {
1258601,
1258616,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Einbruch der Dunkelheit"] = {
1258608,
},
["Fluch des Schattenfrosts"] = {
1258609,
},
["Ensemble: Schlachtrüstung der Triumviratshochwache"] = {
1258612,
},
["Kraftvoller Rückstoß"] = {
1258613,
1292135,
1320887,
},
["Ensemble: Vergessene Konservatoriumskleidung"] = {
1258614,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Ensemble: Ornat des Lichtsuchers von Eredath"] = {
1258617,
},
["Besonders griesgrämig!"] = {
1258618,
1282633,
},
["Belobigung des Hofs der Ernter"] = {
1258627,
},
["Belobigung der Wilden Jagd"] = {
1258629,
},
["Gieriges Gift"] = {
1258630,
},
["Belobigung der Unvergänglichen Armee"] = {
1258631,
},
["Belobigung der Aufgestiegenen"] = {
1258633,
},
["Belobigung von Ve'nari"] = {
1258634,
},
["Belobigung der Eingeschworenen"] = {
1258635,
},
["Belobigung des Hofs der Nacht"] = {
1258636,
},
["Belobigung des Gluthofs"] = {
1258637,
},
["Zerfetzende Tentakel"] = {
1258639,
1258641,
1258649,
1258663,
1258781,
1258789,
},
["Belobigung der Flickmeister"] = {
1258642,
},
["Nutzlose mechanische Sichtblende sammeln"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Belobigung von Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Belobigung des Vorstoßes des Todes"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Gemälde \"Immersanglaterne\" sammeln"] = {
1258651,
},
["Belobigung des Archivarskodex"] = {
1258652,
},
["Belobigung der Erleuchteten"] = {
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
["Tödlicher Verfall"] = {
1258667,
},
["Wirbelnde Strudel"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
1258677,
},
["Licht des kosmischen Crescendo"] = {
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
["Klingen der Unendlichkeit"] = {
1258746,
},
["Räumlicher Verfall"] = {
1258749,
},
["Egelexplosion"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Kürbiswerfer"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Geruchswall"] = {
1258794,
},
["Dreiköpfiges Schmettern"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Kampffähigkeit erlernen"] = {
1258800,
1258801,
},
["Rituelles Feuermal"] = {
1258806,
1258813,
1258823,
1262411,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Massiges Schmettern"] = {
1258808,
1258809,
},
["Zwillingskaiserpinguine"] = {
1258810,
1258811,
},
["Strom des Elends"] = {
1258817,
1258820,
1258826,
},
["Leereninschrift"] = {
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
["Skrupellose Klingen"] = {
1258831,
1258833,
},
["Ranzige Eruption"] = {
1258834,
1258839,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["[DNT] Flag Intro"] = {
1258848,
},
["Geisterblumentee mit Sonnenfrucht"] = {
1258850,
},
["P.O.S.T.-Assistent"] = {
1258852,
},
["Strom der Heiligen Pein"] = {
1258853,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Akzeptanz"] = {
1258861,
},
["Wurzelgewebtes Fenster sammeln"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["[DNT] Hold Head"] = {
1258879,
},
["Nekrotische Fessel"] = {
1258884,
1258888,
},
["Teldrassils Hartnäckigkeit"] = {
1258885,
},
["Nordrassils Klugheit"] = {
1258886,
},
["Amirdrassils Schnelligkeit"] = {
1258887,
},
["Shaladrassils Stärke"] = {
1258890,
},
["Pulsierende Fluten"] = {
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
["Tektonischer Kollaps"] = {
1258899,
},
["Repariert"] = {
1258900,
},
["Großen Klingenschluchtpavillon sammeln"] = {
1258902,
},
["Todeszorn"] = {
1258903,
},
["Zieht den Tod an"] = {
1258904,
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
["Fungusreißen"] = {
1258966,
},
["Fokussierte Aggression"] = {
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
["Struppschnabel"] = {
1258975,
},
["Arsenal: Odyns Speere"] = {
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
["Sturzgriff"] = {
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
["Raptorhieb"] = {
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
["Rissbeschwörung"] = {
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
["Falle: Singvogeltod"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Infernobogen"] = {
1259047,
},
["Kulzis Gunst"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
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
["Lavaschmettern"] = {
1259086,
},
["Zedschock!"] = {
1259087,
1259088,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
