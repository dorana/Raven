local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Blutregen lässt nach"] = {
1308871,
},
["Nulltor"] = {
1308872,
1308873,
1308874,
1308878,
1308879,
1310702,
},
["Nullsplitter"] = {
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
["Erschöpfungsentfernung"] = {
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
["Korrodierter Lorenmünzenbeutel des Tiefenforschers"] = {
1308957,
},
["Gefrorener Hexmaskenfamiliar"] = {
1308967,
1309122,
},
["Donnernder Hexmaskenfamiliar"] = {
1308968,
},
["Donnernden Hexmaskenfamiliar beschwören"] = {
1308972,
},
["Gefrorenen Hexmaskenfamiliar beschwören"] = {
1308981,
1309121,
},
["Eisige Winde von Atal'Utek"] = {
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
["Unentrinnbarer Griff"] = {
1309006,
1309008,
},
["Lockender Schleim"] = {
1309022,
},
["Spratzklaue"] = {
1309040,
1309055,
1309056,
},
["Giftabsorption"] = {
1309057,
},
["Reinigungsunterbrechung"] = {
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
["Farbbegeisterte Kerze sammeln"] = {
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
["Giftige Juweliersfassung"] = {
1309139,
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Hinweis"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Ätzende Ausscheidung"] = {
1309174,
1309211,
1309218,
1309235,
},
["Kleina Kloppa"] = {
1309175,
},
["Schädelkichern"] = {
1309188,
},
["Virulente Zyste"] = {
1309255,
},
["Schmetterbeben"] = {
1309260,
1309264,
},
["Aufsteigender Giftstein"] = {
1309282,
},
["Schutz des Kommandanten"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Aufsteigend giftgeschmiedet"] = {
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
["Umkehramulett"] = {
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
["Reiter der winterlichen Hexenkerze"] = {
1309340,
},
["Schwarmsturm"] = {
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
["Würgeschlange"] = {
1309387,
},
["Ritualumkehr"] = {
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
["Labyrinthreise - Erfahrung"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
},
["Virulenter Wirbelsturm"] = {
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
["Schildfragment des Lichtbringers"] = {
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
["Gerahmte Decke aus Mondbruch sammeln"] = {
1309460,
},
["Blumenkorb von Jansens Hof sammeln"] = {
1309464,
},
["Schaukelstuhl der Späherkuppe sammeln"] = {
1309466,
},
["Entsafter aus Demonts Obstgarten sammeln"] = {
1309469,
},
["Erntelampe aus Westfall sammeln"] = {
1309473,
},
["Sattel von Maxwells Ställen sammeln"] = {
1309475,
},
["Traktor der Familie Drillzang sammeln"] = {
1309477,
},
["Saldeans herbstlich gewebten Teppich sammeln"] = {
1309479,
},
["Kürbistrio von Brauenwirbels Hof sammeln"] = {
1309481,
},
["Maisbeet von Molsens Hof sammeln"] = {
1309484,
},
["Kriechender Efeu aus Alt-Mondbruch sammeln"] = {
1309486,
},
["Bauernschuppen aus Westfall sammeln"] = {
1309489,
},
["Picknicktisch der Späherkuppe sammeln"] = {
1309492,
},
["Tageslichtfenster aus Alt-Mondbruch sammeln"] = {
1309494,
},
["Refraktierende Bilder"] = {
1309497,
},
["Aufsteigende Giftsteine"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Seltsam"] = {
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
["Nach Spielern suchen - 100 Meter"] = {
1309566,
1309571,
},
["Kriegsmeutengebundenes Paket mit Nebelwappen des Helden"] = {
1309600,
},
["Kriegsmeutengebundenes Paket mit Nebelwappen des Veteranen"] = {
1309609,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Zorn der Hash'ey"] = {
1309632,
},
["Fischsäuberung"] = {
1309656,
},
["Wandbild \"Verfluchter Blick von Ula'tek\" sammeln"] = {
1309657,
},
["Barrikade des toxischen Verteidigers sammeln"] = {
1309683,
},
["Beschwört drohenden Mutagenitor - Nur Sound"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Mal des Halazzi"] = {
1309717,
},
["Virulente Mutation"] = {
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
["Niederknien und Fackel halten"] = {
1309750,
},
["Mutagenes Gift"] = {
1309758,
1309759,
1309953,
1309956,
1309959,
1310498,
1310691,
},
["Gerechtigkeit des Lichts"] = {
1309762,
1309766,
1309782,
},
["Refraktion"] = {
1309786,
1309787,
},
["Verstärkte Refraktion"] = {
1309793,
},
["Tame Beast - DEBUG"] = {
1309800,
},
["Verstörende Überreste"] = {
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
["Geweihter Sieg"] = {
1309826,
1309827,
},
["Spur von Halazzi"] = {
1309828,
},
["Nalorakks Amulett der Stärke"] = {
1309830,
},
["Akil'zons Federn"] = {
1309831,
},
["Souvenirunterstützung"] = {
1309839,
},
["Ritual von Jan'alais Flamme"] = {
1309844,
},
["Tödlicher Bolzen"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Siegel der hereinbrechenden Finsternis"] = {
1309868,
},
["Das Ende abwenden"] = {
1309909,
1309963,
},
["Ritualreagenz"] = {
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
["Eisiges Gebrüll"] = {
1309919,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Reagenz anwenden"] = {
1309923,
},
["Betörende Erinnerungen an das Meer sammeln"] = {
1309929,
},
["Guillotiniert"] = {
1309940,
1309944,
},
["Geschützten tortollanischen Schriftrollenbehälter sammeln"] = {
1309942,
},
["Harscher Winter"] = {
1309947,
1309951,
1309964,
},
["Erstentwurf des Suchers sammeln"] = {
1309948,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Wachsflecken beseitigen"] = {
1309960,
},
["Wachs entfernen"] = {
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
["Knochen stören"] = {
1309983,
},
["[DNT] Summon Cursed Spirit"] = {
1309984,
},
["[DNT] Summon Uncursed Spirit"] = {
1309985,
},
["Mutierendes Elixier"] = {
1310012,
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Verdrehter Fluch"] = {
1310017,
},
["Hilfe des uralten Wächters"] = {
1310018,
},
["Irrsinnige Verfolgung"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Reliktbruch"] = {
1310027,
1310028,
1310031,
1311587,
},
["Gruselige Maske"] = {
1310032,
},
["Teleportieren (bei Kampf verlassen)"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teleportieren (bei erfolgreicher Begegnung)"] = {
1310038,
1310039,
1310040,
},
["Unheimlicher Köder"] = {
1310061,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Säurebrutgeißel"] = {
1310088,
},
["Gelabt"] = {
1310096,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Nördliches Amani-Bollwerk"] = {
1310125,
},
["Verfolgungsleuchtfeuer"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["Östlicher Amani-Außenposten"] = {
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
["Ensemble: Schattengewand des Hexenjägers"] = {
1310182,
},
["Ensemble: Waldgewand des Hexenjägers"] = {
1310187,
},
["Ensemble: Blutiges Gewand des Hexenjägers"] = {
1310188,
},
["Ensemble: Elfenbeingewand des Hexenjägers"] = {
1310192,
},
["BlizzCon-Fußmatte sammeln"] = {
1310204,
},
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altar der Korrosion"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["[DNT] Warm Hands"] = {
1310231,
},
["Ruhestein der Schwarmbrut"] = {
1310234,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Verwandlung: Ruhestein der Schwarmbrut"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Schnelles Zufrieren"] = {
1310248,
},
["Leuchtende Phönixklinge"] = {
1310252,
1310255,
1310258,
},
["Unvollendete Mixtur"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["Flammen von Ula'tek"] = {
1310287,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Heilende Leere"] = {
1310324,
},
["Szenen abbrechen"] = {
1310351,
},
["Giftiger Schwund"] = {
1310358,
1310547,
1310666,
1310974,
},
["Die Kammern von Atal'Utek"] = {
1310359,
},
["Blutschuld"] = {
1310372,
},
["Wiederholbare Quests"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Ensemble: Uniform des Küchendirektors"] = {
1310399,
},
["Siegel von Kith'ix sammeln"] = {
1310400,
},
["Tentakel des verderbten Schreckens"] = {
1310404,
1310446,
1310830,
},
["Ensemble: Uniform des Souschefs"] = {
1310405,
},
["Ensemble: Uniform des Grillkochs"] = {
1310406,
},
["Ensemble: Uniform des Konditors"] = {
1310409,
},
["Ensemble: Uniform des Soßenkochs"] = {
1310410,
},
["Ensemble: Uniform des Chefkochs"] = {
1310411,
},
["Verheerende Macht"] = {
1310414,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Auf Freundlich stellen"] = {
1310432,
},
["Vantusrune: Nymrissa Wellenrufer"] = {
1310437,
1310439,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["Geringes Licht von Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Toxische Kaskade"] = {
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
["Kampf mit Mannoroth zurücksetzen"] = {
1310545,
},
["Ruf des Skardyn"] = {
1310549,
},
["Giftiger Lack des Eroberers"] = {
1310575,
},
["Giftige Lackfarbe des Eroberers"] = {
1310578,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Arsenal: Waffen von Spähertrupp Sieben"] = {
1310620,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Ausbildungsgelände"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Blut vorbereiten"] = {
1310665,
},
["Feuer vorbereiten"] = {
1310670,
},
["Schatten vorbereiten"] = {
1310672,
},
["Eisiger Dienst"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Köcher von Spähertrupp Sieben"] = {
1310689,
},
["Statische Schocks"] = {
1310692,
1310693,
},
["Bösartiges Echo"] = {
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
["Heftige Schläge"] = {
1310754,
1310755,
},
["Nekrotische Energie"] = {
1310756,
1310757,
1310758,
},
["Fäulniseruption"] = {
1310763,
},
["Hebt Jan'alais Träne auf"] = {
1310768,
},
["Trägt eine Träne von Jan'alai"] = {
1310771,
1327707,
},
["Sturmwut"] = {
1310784,
},
["Knusprige Vorspeise"] = {
1310824,
1310825,
},
["Holzverfluchter Ruhestein"] = {
1310840,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Prächtige Suppe"] = {
1310952,
1310955,
},
["Schmackhafter Klumpen"] = {
1310956,
1310957,
},
["Zhevrahaut-Teppich sammeln"] = {
1310965,
},
["Abgeschlossene Quest - Giftstein freischalten"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Wackeldessert"] = {
1310977,
1310978,
},
["Ring des Todes"] = {
1310985,
1310986,
1310987,
1310988,
},
["Bärenloa-Maske"] = {
1311005,
},
["Luchsloa-Maske"] = {
1311006,
},
["Drachenfalkenloa-Maske"] = {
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
["Verfluchtes Angeln"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Von Hoji Besitz ergreifen"] = {
1311066,
1311078,
},
["Uralten Folianten aus Uldaman sammeln"] = {
1311069,
},
["Zerbrochene Statue aus Uldaman sammeln"] = {
1311071,
},
["[DNT] I dropped you"] = {
1311076,
},
["Scharfer Nagel"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["Ensemble: Schwarze Kopfbedeckung des Geschichtenerzählers"] = {
1311548,
},
["Ensemble: Dunkle Kopfbedeckung des Geschichtenerzählers"] = {
1311549,
},
["Ensemble: Grüne Kopfbedeckung des Geschichtenerzählers"] = {
1311550,
},
["Ensemble: Blutrote Kopfbedeckung des Geschichtenerzählers"] = {
1311552,
},
["Ensemble: Blaue Kopfbedeckung des Geschichtenerzählers"] = {
1311553,
},
["Ensemble: Braune Kopfbedeckung des Geschichtenerzählers"] = {
1311554,
},
["Ensemble: Weiße Kopfbedeckung des Geschichtenerzählers"] = {
1311555,
},
["Zul'jan"] = {
1311566,
},
["[DNT] Credit Visual Cover"] = {
1311577,
},
["[DNT] Credit Visual"] = {
1311578,
},
["Seuchenader"] = {
1311600,
1311602,
1311609,
1317955,
},
["[DNT] AI Controller"] = {
1311636,
},
["Strömende Woge"] = {
1311644,
1311679,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Tiefenaltar beschwören"] = {
1311713,
},
["Kugel der Unterbrechung"] = {
1311726,
1311747,
1311750,
1311752,
},
["Unterbrechender Schock"] = {
1311730,
},
["Hände abstauben"] = {
1311761,
},
["Knochenbogenschützen beschwören"] = {
1311773,
},
["Knocheneruption"] = {
1311774,
1311775,
},
["Fluch der Zusammenarbeit"] = {
1311795,
1311798,
1311800,
},
["Maskenverbindungssteuerung"] = {
1311796,
},
["Kampfmanager"] = {
1311811,
1311813,
1311816,
},
["Giftige Schnur sammeln"] = {
1311824,
},
["Giftige Kugel sammeln"] = {
1311828,
},
["Herben Pilz von Atal'Utek sammeln"] = {
1311831,
},
["Efeu von Atal'Utek sammeln"] = {
1311833,
},
["Ring des Blutes"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Schlächter beleben"] = {
1311846,
1311847,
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
["Ominöse Ritualwandschriftrolle sammeln"] = {
1311878,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Dunkle Wellen"] = {
1311923,
1311933,
},
["Ruhestein des Schattenwebers"] = {
1311934,
},
["Schlachtzug \"Giftiger Abgrund\" im Geschichtenmodus betreten"] = {
1311939,
},
["Korrodierte Kiste sammeln"] = {
1311944,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Hedonistisches Schlingen"] = {
1311969,
},
["Geschichte des ersten Kriegshäuptlings sammeln"] = {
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
["Phase 2 abgeschlossen"] = {
1312000,
},
["Zufälliges Verderbnisschuppenei Tunk-Emote"] = {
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
["Jan'alais Licht"] = {
1312018,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Seelenbrüllen"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["Feuerschock"] = {
1312030,
},
["Nekrotische Auflösung in"] = {
1312046,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Feuerkaskade"] = {
1312068,
1312072,
1312073,
1312075,
1312076,
1312077,
},
["Erster Übergang"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Farbe der Manaleiste überschreiben - Heilig"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Explosive Säuren"] = {
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Erweckender Schlag"] = {
1312146,
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["Ranziger Dotter"] = {
1312150,
},
["Animadurchfluteten Traumfänger sammeln"] = {
1312186,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Abgeschirmten lichtgeschmiedeten Pylon sammeln"] = {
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
["Miasmabeschichtung"] = {
1312366,
},
["Göttliche Klingen"] = {
1312377,
1312379,
1312382,
1312383,
},
["Angriffshaltung"] = {
1312389,
},
["Die Kammern läutern"] = {
1312393,
},
["Fehlerhafter Schild"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Motor überladen"] = {
1312418,
},
["Maskenanhänger"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Seismische Detonation"] = {
1312423,
1312481,
1313027,
1313484,
},
["Ultimative Infusion [PH]"] = {
1312426,
},
["Bereitet Teleport vor"] = {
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
["Einbalsamieren"] = {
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
["Dekorativen lichtgeschmiedeten Holoschirm sammeln"] = {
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
["Konstrukte befehligen"] = {
1312848,
1312911,
},
["Balsamierungsritual"] = {
1312850,
},
["Einfache Schlotternächtekerze sammeln"] = {
1312906,
},
["Seelentor"] = {
1312937,
},
["Verzauberte Schlotternächtekerze sammeln"] = {
1312941,
},
["Herzbann-Kerze sammeln"] = {
1312944,
},
["Gruselige Vogelscheuche sammeln"] = {
1312952,
},
["Grinsende Kürbislaterne mit Kerze sammeln"] = {
1312960,
},
["Nicht angezündete grinsende Kürbislaterne sammeln"] = {
1312978,
},
["Schaut Euch an"] = {
1312989,
},
["Hexenhut mit Schnalle sammeln"] = {
1312990,
},
["Ungestümer Zorn"] = {
1312998,
},
["Ewig geladenen Leuchtschädel sammeln"] = {
1313001,
},
["Herzbann-Ritualzeichen sammeln"] = {
1313004,
},
["Ominöses Herzbann-Banner sammeln"] = {
1313006,
},
["Ausgefeilten Herzbann-Verdammnisfänger sammeln"] = {
1313008,
},
["Herzbann-Verdammnisfänger sammeln"] = {
1313011,
},
["Fels, visuell"] = {
1313032,
1313485,
},
["Hängende lichtgeschmiedete Standarte sammeln"] = {
1313036,
},
["Lichtgeschmiedeten Holoturm sammeln"] = {
1313038,
},
["Lichtgeschmiedete Holobarrikade sammeln"] = {
1313040,
},
["Lichtgeschmiedete Holobrüstung sammeln"] = {
1313042,
},
["Lichtgeschmiedeten Holoschild sammeln"] = {
1313045,
},
["Vergoldeten Steinaltar sammeln"] = {
1313048,
},
["Schimmernde Lichtschmiede sammeln"] = {
1313050,
},
["Hängende Argunitlampe sammeln"] = {
1313052,
},
["Argunitwandleuchte sammeln"] = {
1313054,
},
["Stehende Argunitlampe sammeln"] = {
1313056,
},
["Werkbank des Eredath-Handwerkers sammeln"] = {
1313058,
},
["Argunitkristall-Lager sammeln"] = {
1313060,
},
["Rohargunit-Vorrat sammeln"] = {
1313062,
},
["Geschnitzten Argunit-Vorrat sammeln"] = {
1313064,
},
["Schimmernden lichtgeschmiedeten Kanister sammeln"] = {
1313066,
},
["Leuchtenden lichtgeschmiedeten Schleifstein sammeln"] = {
1313068,
},
["Lichtgeschmiedetes Rückrufsignal sammeln"] = {
1313070,
},
["Lichtgeschmiedete Steuerkonsole sammeln"] = {
1313073,
},
["Replik der Krone des Triumvirats sammeln"] = {
1313075,
},
["Goldenen Argunitkristall sammeln"] = {
1313077,
},
["Celadon-Argunitkristall sammeln"] = {
1313079,
},
["Amethyst-Argunitkristall sammeln"] = {
1313081,
},
["Verstärkte Empyriumkachel sammeln"] = {
1313083,
},
["Dekorativen lichtgewirkten Ballen sammeln"] = {
1313085,
},
["Solar-Manaring sammeln"] = {
1313087,
},
["Zeremonielle lichtgeschmiedete Standarte sammeln"] = {
1313089,
},
["Arbeitstisch aus Eredath sammeln"] = {
1313091,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["Dunkle Einheit"] = {
1313123,
1313125,
1313126,
},
["Rückruf zur Vindikaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Giftversiegelt"] = {
1313135,
},
["Spinnen-Hexenhut sammeln"] = {
1313159,
},
["Apfeltauchen-Eimer sammeln"] = {
1313172,
},
["Kreischende Kürbislaterne mit Kerze sammeln"] = {
1313175,
},
["Oger-Kürbislaterne mit Kerze sammeln"] = {
1313177,
},
["Vollen Eimer mit Süßigkeiten sammeln"] = {
1313179,
},
["Nicht angezündete kreischende Kürbislaterne sammeln"] = {
1313181,
},
["Nicht angezündete Oger-Kürbislaterne sammeln"] = {
1313184,
},
["Ausgefeilte Herzbann-Ritualzeichen sammeln"] = {
1313186,
},
["Ominösen Herzbann-Schrein sammeln"] = {
1313188,
},
["Herzbann-Steinkreis sammeln"] = {
1313190,
},
["Herzbann-Banner sammeln"] = {
1313192,
},
["Ula'teks Zeichen"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["Dräuendes Herzbann-Bildnis sammeln"] = {
1313216,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["Steingeschnitzter Zermalmer"] = {
1313280,
},
["Herbsttraumspringer"] = {
1313284,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Kill Credit: Ula'tek Defeated"] = {
1313308,
},
["Gründistelwald"] = {
1313323,
},
["Hain des Nachthofes"] = {
1313325,
},
["Dunkelhafen"] = {
1313326,
1318344,
1318345,
},
["Grauwachts Expedition"] = {
1313327,
},
["Verderbnisschuppenkessel"] = {
1313355,
},
["Waldhüter der Schattenpfoten"] = {
1313363,
},
["Heilige Anmut"] = {
1313377,
1313427,
1313430,
},
["Vogelscheuchen-Pepe sammeln"] = {
1313383,
},
["Grauenhaften Kopf des Reiters sammeln"] = {
1313385,
},
["Eiseskälte"] = {
1313391,
1313393,
1313395,
},
["Frostkugel"] = {
1313402,
1313448,
},
["Verdünntes Blut"] = {
1313422,
1314178,
1314273,
},
["Ensemble: Gewand des Drustvarschmugglers"] = {
1313434,
},
["Ensemble: Gewand des meeresverbundenen Schmugglers"] = {
1313435,
},
["Ensemble: Gewand des Hafenschmugglers"] = {
1313436,
},
["Ensemble: Ornat des Streifenpolizisten"] = {
1313437,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["Eine Handvoll Süßigkeiten"] = {
1313454,
},
["Zerspringen"] = {
1313456,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Kreischende Seuchenschuppe"] = {
1313473,
},
["Bohrender Ansturm"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Holokreuzung der Draenei"] = {
1313520,
},
["Schimmernde Lichtschmiede"] = {
1313521,
},
["Werkbank des Eredath-Handwerkers"] = {
1313522,
},
["Dekorativer lichtgewirkter Ballen"] = {
1313524,
},
["Schimmernder lichtgeschmiedeter Kanister"] = {
1313525,
},
["Hängende Argunitlampe"] = {
1313526,
},
["Lichtgeschmiedetes Rückrufsignal"] = {
1313527,
},
["Verschlucktes Gift"] = {
1313529,
},
["Ätzender Ausstoß"] = {
1313531,
},
["[DNT] Chop Wood"] = {
1313590,
},
["Fae-Animapilz sammeln"] = {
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
["Ensemble: Herbstfarbene Weste des Ausstatters"] = {
1313607,
},
["Ensemble: Förmliche Kleidung des Ausstatters"] = {
1313608,
},
["Ensemble: Marinefarbene Weste des Ausstatters"] = {
1313609,
},
["Ensemble: Eichenfarbene Weste des Ausstatters"] = {
1313610,
},
["Ensemble: Errötend graue Weste des Ausstatters"] = {
1313611,
},
["Ensemble: Weinversengte Weste des Ausstatters"] = {
1313612,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Herbstliche Scheunenfassade von Westfall sammeln"] = {
1313651,
},
["Frühlingshafte Scheunenfassade von Westfall sammeln"] = {
1313655,
},
["Nachtlichtfenster aus Alt-Mondbruch sammeln"] = {
1313663,
},
["Schlängelnde Reife"] = {
1313754,
},
["Generischer Zauber"] = {
1313755,
1313966,
},
["Brodelndes Gift"] = {
1313757,
1313758,
1315342,
1315343,
},
["Akil'zons Krallen"] = {
1313759,
1313761,
1319080,
1319081,
},
["Schreckliche Seuche"] = {
1313769,
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
1313781,
1313782,
},
["Sporenträger-Pilzschreiter"] = {
1313788,
},
["Magischer Abfall"] = {
1313800,
},
["Stabilität der Barriere"] = {
1313802,
},
["Barriere entleeren"] = {
1313803,
1313804,
},
["J'imothy"] = {
1313813,
},
["Tasche des uralten Schlüsselhüters erschaffen"] = {
1313829,
1313830,
},
["Schloss und Schlüssel"] = {
1313845,
},
["Akil'zons Schnelligkeit"] = {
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
["Nalorakks Wildheit"] = {
1313875,
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Schreckensblitz"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Erschöpfungslinderung"] = {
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
["Treuer Fährtenleser des Schlächters"] = {
1314164,
},
["Hot-Moto-Brötchenflitzer 4000"] = {
1314165,
},
["Hot-Moto-Brötchenflitzer 4200"] = {
1314166,
},
["Hot-Moto-Brötchenflitzer 4400"] = {
1314168,
},
["Hot-Moto-Brötchenflitzer 4600"] = {
1314169,
},
["Bote des Inquisitors"] = {
1314175,
},
["Aschener Schreckensgleiter"] = {
1314189,
},
["Kletterdornen aus Nathria sammeln"] = {
1314217,
},
["Geteilte Dornen aus Nathria sammeln"] = {
1314219,
},
["Große Nathria-Klingenwurzel sammeln"] = {
1314221,
},
["Kleine Nathria-Klingenwurzel sammeln"] = {
1314223,
},
["Blättrige Dornen aus Nathria sammeln"] = {
1314225,
},
["Dickichthecke aus Nathria sammeln"] = {
1314227,
},
["Einsame Fluchwaldkiefer sammeln"] = {
1314229,
},
["Kugelförmigen Nathria-Formschnitt sammeln"] = {
1314231,
},
["Sündenfleck-Eiche aus Nathria sammeln"] = {
1314233,
},
["Sündenfleck-Busch aus Nathria sammeln"] = {
1314235,
},
["Hellbrand-Klauenbusch aus Nathria sammeln"] = {
1314237,
},
["Hellbrand-Wurzel aus Nathria sammeln"] = {
1314239,
},
["Sündenfleck-Efeu aus Nathria sammeln"] = {
1314241,
},
["Endmorast-Sündenstecherbusch sammeln"] = {
1314243,
},
["Endmorast-Animablüte sammeln"] = {
1314245,
},
["Fungus-Faulhut aus Nathria sammeln"] = {
1314247,
},
["Blasse Nathria-Rose sammeln"] = {
1314249,
},
["Großen Nathria-Klingenbusch sammeln"] = {
1314251,
},
["Rubinwurzelwuchs aus Nathria sammeln"] = {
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
["Zu Asche verbrannt"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["Spirituelle Windleitung"] = {
1314332,
},
["Altes Seil"] = {
1314334,
1314360,
},
["Spirituelle Erdleitung"] = {
1314346,
},
["Spirituelle Feuerleitung"] = {
1314350,
1314351,
1327390,
1327392,
1327393,
1327394,
},
["Spirituelle Nebelleitung"] = {
1314353,
1314355,
},
["Fae-Animawand-Laterne sammeln"] = {
1314361,
},
["Halazzis Schleier"] = {
1314367,
1314389,
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Falkenschläge"] = {
1314402,
1315100,
},
["Kleines Schattenmondschemengebüsch sammeln"] = {
1314477,
},
["Überwucherten Valuunstrauch sammeln"] = {
1314479,
},
["Tiefgrünes Morastschuppenblatt sammeln"] = {
1314481,
},
["Voll entwickelte Sternenlilie sammeln"] = {
1314483,
},
["Embaari-Buchenbaum sammeln"] = {
1314485,
},
["Bleiche Schattenmondweide sammeln"] = {
1314487,
},
["Niedrige Nachtmarschblüte sammeln"] = {
1314490,
},
["Geschwungene Karaborhecke sammeln"] = {
1314492,
},
["Kunstvolle Karaborhecke sammeln"] = {
1314494,
},
["Karaborhecke sammeln"] = {
1314496,
},
["Schattenlilienblüte sammeln"] = {
1314498,
},
["Schummerglühkapsel sammeln"] = {
1314500,
},
["Karabor-Buchenbaum sammeln"] = {
1314502,
},
["Tiefgrüne Schattenmondweide sammeln"] = {
1314504,
},
["Mondsturz-Buchenbaum sammeln"] = {
1314506,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["Anima-betriebenen Amboss sammeln"] = {
1314605,
},
["Wiederhergestelltes Siegel der Nachtfae sammeln"] = {
1314607,
},
["Fae-Laternenblüte sammeln"] = {
1314610,
},
["Himmlischen Hainbusch sammeln"] = {
1314612,
},
["Kriegsbanner der Vulpera sammeln"] = {
1314614,
},
["Blühendes himmlisches Traumlaub sammeln"] = {
1314616,
},
["Fae-Mondzweigtisch sammeln"] = {
1314618,
},
["Kleine schimmernde Mondranke sammeln"] = {
1314620,
},
["Hölzernen Vulperawagen sammeln"] = {
1314622,
},
["Beschädigte behelfsmäßige Barrikade des Nomaden sammeln"] = {
1314624,
},
["Wildhain-Laubhaufen sammeln"] = {
1314626,
},
["Fae-Mondzweigkokon sammeln"] = {
1314628,
},
["Saftigen Wildhainfarn sammeln"] = {
1314630,
},
["Verzogene Wasserkalebasse des Nomaden sammeln"] = {
1314632,
},
["Stahllaterne des Nomaden sammeln"] = {
1314634,
},
["Lagerfeuergrill des Nomaden sammeln"] = {
1314636,
},
["Servierkram des Nomaden sammeln"] = {
1314638,
},
["Langes rotes Vulperakissen sammeln"] = {
1314640,
},
["Vulpera-Briefkasten sammeln"] = {
1314642,
},
["Rundes Kissen des Nomaden sammeln"] = {
1314644,
},
["Fae-Mondzweigrolle sammeln"] = {
1314646,
},
["Stahlschmiede des Nomaden sammeln"] = {
1314648,
},
["Verstärkte behelfsmäßige Barrikade des Nomaden sammeln"] = {
1314650,
},
["Mörser und Stößel des Nomaden sammeln"] = {
1314652,
},
["Abgedeckte Servierschüssel des Nomaden sammeln"] = {
1314654,
},
["Servierschüssel des Nomaden sammeln"] = {
1314656,
},
["Steinkrug des Nomaden sammeln"] = {
1314658,
},
["Schalensammlung des Nomaden sammeln"] = {
1314660,
},
["Befestigte behelfsmäßige Barrikade des Nomaden sammeln"] = {
1314662,
},
["Leeren Bussardhorst sammeln"] = {
1314664,
},
["Geschlossene Vulperaschriftrolle sammeln"] = {
1314666,
},
["Hölzernen Laternenmast des Nomaden sammeln"] = {
1314668,
},
["Abgenutzte Wasserkalebasse des Nomaden sammeln"] = {
1314670,
},
["Wasserkalebasse des Nomaden sammeln"] = {
1314672,
},
["Holztisch des Nomaden sammeln"] = {
1314674,
},
["Steinurne des Nomaden sammeln"] = {
1314676,
},
["Erfrischungsset des Nomaden sammeln"] = {
1314678,
},
["Blaues Vulperakissen sammeln"] = {
1314680,
},
["Schwarzes Vulperakissen sammeln"] = {
1314682,
},
["Sternsamen-Setzling sammeln"] = {
1314684,
},
["Schlummernden Wildsamen sammeln"] = {
1314686,
},
["Verzierten Vulperawagen sammeln"] = {
1314688,
},
["Hängenden Wildsamen sammeln"] = {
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
["Ensemble: Rexxars sagenumwobenes Gewand"] = {
1314712,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["Loageweihter Wanderer"] = {
1314715,
},
["Karawanen-Schmiedeamboss sammeln"] = {
1314719,
},
["Fae-Mondzweigtor sammeln"] = {
1314725,
},
["Lehnenden Wildhainbaum sammeln"] = {
1314730,
},
["Hängenden Wildhainefeu sammeln"] = {
1314732,
},
["Üppigen himmlischen Mondzweig sammeln"] = {
1314734,
},
["Lehnende himmlische Orchidee sammeln"] = {
1314736,
},
["Fae-Animapilzkreis sammeln"] = {
1314738,
},
["[DNT] Big Shield"] = {
1314740,
},
["Entfesselte Aggression"] = {
1314745,
1314751,
},
["Loawaffe"] = {
1314756,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Gesegnete Loawaffe"] = {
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
["Folianten des Meeres sammeln"] = {
1314786,
},
["Ursprung der Silbernen Hand sammeln"] = {
1314796,
},
["Eine kurze Geschichte der Titanen sammeln"] = {
1314801,
},
["Ensemble: Waldgeistgewand der Schreckgestalt"] = {
1314836,
},
["Härtendes Gift"] = {
1314837,
},
["Ensemble: Eisgängergewand der Schreckgestalt"] = {
1314839,
},
["Ensemble: Glimmendes Gewand der Schreckgestalt"] = {
1314840,
},
["Ensemble: Frostgeistgewand der Schreckgestalt"] = {
1314841,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Loageistleitungen"] = {
1314910,
},
["Labyrinthkammern"] = {
1314915,
},
["Kindo'jan"] = {
1314916,
1318593,
},
["Blutiger Wutanfall"] = {
1314932,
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
["Hexverfluchte Manifestation"] = {
1315041,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Eisenhaut des Bären"] = {
1315082,
1315094,
1315096,
},
["Luchsauge"] = {
1315084,
1315099,
1315121,
},
["Nagrand-Klee sammeln"] = {
1315126,
},
["Nagrand-Wildweizen sammeln"] = {
1315128,
},
["Jungen wachenden Baum sammeln"] = {
1315131,
},
["Wachenden Hochfels-Baum sammeln"] = {
1315133,
},
["Wandernden wachenden Baum sammeln"] = {
1315135,
},
["Ausgewachsene Geisterholzeiche sammeln"] = {
1315137,
},
["Geisterholzeichenstumpf sammeln"] = {
1315139,
},
["Wachende Baumwurzel sammeln"] = {
1315141,
},
["Wachenden Steinschlag-Baum sammeln"] = {
1315143,
},
["Kalandrios' Lilie sammeln"] = {
1315145,
},
["Aborius-Kapselpflanze sammeln"] = {
1315147,
},
["Moosbewachsenen Gordawg-Stein sammeln"] = {
1315149,
},
["Nagrand-Herzefeu sammeln"] = {
1315151,
},
["Wachenden Himmelssang-Baum sammeln"] = {
1315153,
},
["Incineratus-Grasfläche sammeln"] = {
1315155,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Vom Groll verzehrt"] = {
1315202,
},
["Buchband der Matriarchin"] = {
1315208,
},
["Flügel der Matriarchin"] = {
1315209,
},
["Glyphe \"Flügel der Matriarchin\""] = {
1315210,
},
["Doppelsprung!"] = {
1315219,
},
["Unterbrechbare gegnerische Angriffe"] = {
1315220,
},
["Zaubern per Gedrückthalten"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Spektrale Regeneration"] = {
1315264,
},
["Verborgen im Nebel"] = {
1315266,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["Chaotische Raserei"] = {
1315278,
1315279,
1315293,
},
["Chaotischer Einschlag"] = {
1315287,
},
["Anima-betriebener Amboss"] = {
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
["Fae-Mondzweigrolle"] = {
1315335,
},
["Immerblüten-Waldboden sammeln"] = {
1315337,
},
["Schlurfendes Phantom"] = {
1315370,
1315371,
1315374,
},
["Zyg'ee"] = {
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
["Lagerfeuergrill des Nomaden"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["Überrannt!"] = {
1315430,
1315431,
1315432,
},
["Apfeltauchen-Eimer"] = {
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
["Spinnen-Hexenhut"] = {
1315440,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Rundes Kissen des Nomaden"] = {
1315445,
},
["Geschlossene Vulperaschriftrolle"] = {
1315465,
},
["Stahlschmiede des Nomaden"] = {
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
["Gesprengt!"] = {
1315489,
},
["Mysteriösen importierten Piranha sammeln"] = {
1315492,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["Hände der Verlorenen"] = {
1315509,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["\"Stolz von Sturmwind\"-Statue sammeln"] = {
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
["Blutiger Schritt"] = {
1315558,
1315559,
1315560,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Geliebten Stoffmurloc sammeln"] = {
1315668,
},
["Geliebten Plüschottuk sammeln"] = {
1315670,
},
["Geliebten Plüschottuuuuuuk sammeln"] = {
1315672,
},
["Lillistraszas Glücksenten-Plüschtier sammeln"] = {
1315674,
},
["Geliebte Plüschpuppe sammeln"] = {
1315676,
},
["Lillistraszas Glücksenten-Plüschtier"] = {
1315691,
},
["Zah'ran beschwören"] = {
1315704,
},
["Geliebter Plüschottuk"] = {
1315719,
},
["Seelenprüfungen"] = {
1315721,
},
["Geliebter Plüschottuuuuuuk"] = {
1315728,
},
["Abklingzeit zum Wechseln des rechten Sitzplatzes"] = {
1315743,
},
["Abklingzeit zum Wechseln des linken Sitzplatzes"] = {
1315745,
},
["Geliebte Plüschpuppe"] = {
1315757,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["Geliebter Stoffmurloc"] = {
1315766,
},
["Gemälde \"Gnoma Lisa\" sammeln"] = {
1315776,
},
["Spinnennova"] = {
1315833,
},
["Spinnensprung - Intro"] = {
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
["Dekret von Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["Offenen Amanigrill sammeln"] = {
1315975,
},
["Hexkerze der Amani sammeln"] = {
1315977,
},
["Uraltes Wandbild der Amani sammeln"] = {
1315979,
},
["Verrostete Wandleuchte der Amani sammeln"] = {
1315982,
},
["Hauerbewehrtes Kanu der Amani sammeln"] = {
1315984,
},
["Boralus-Fuselflasche sammeln"] = {
1316040,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Transformation von Rexxars Begleiter"] = {
1316093,
},
["Valdrakkenvorratsmünze"] = {
1316100,
},
["Erscheinung von Misha"] = {
1316155,
},
["Erscheinung von Grummel"] = {
1316156,
},
["Wegmarkierungsplakette der Kyrianer sammeln"] = {
1316161,
},
["Gebogenen blutroten Efeu sammeln"] = {
1316163,
},
["Verdrehte blutrote Wurzel sammeln"] = {
1316165,
},
["Drustvar-Glühkappen sammeln"] = {
1316167,
},
["Kurzen blutroten Eichenstumpf sammeln"] = {
1316169,
},
["Verdorrtes Grabhügelkraut sammeln"] = {
1316171,
},
["Drustvar-Flachkappe sammeln"] = {
1316173,
},
["Schneebedeckte Hochwegkiefer sammeln"] = {
1316175,
},
["Üppigen Drustvar-Hexenfarn sammeln"] = {
1316177,
},
["Verdorrte blutrote Eiche sammeln"] = {
1316179,
},
["Große blutrote Eiche sammeln"] = {
1316181,
},
["Scharlachrote Drustvar-Eiche sammeln"] = {
1316183,
},
["Scharlachrotes Drustvar-Dornholz sammeln"] = {
1316185,
1324025,
},
["Kurzen Drustvar-Eichenstumpf sammeln"] = {
1316187,
},
["Drustvar-Blätterhaufen sammeln"] = {
1316189,
},
["Drustvar-Blätterklumpen sammeln"] = {
1316191,
},
["Offenes Knochenholzfass sammeln"] = {
1316193,
},
["Versteinerten Maldraxxi-Stachel sammeln"] = {
1316195,
},
["Hohen Knochenholzstuhl sammeln"] = {
1316197,
},
["Maldraxxischen Animakristall sammeln"] = {
1316199,
},
["Maldraxxi-Abschirmgitter sammeln"] = {
1316201,
},
["Gehörnten Maldraxxi-Wildtierschädel sammeln"] = {
1316203,
},
["Schwebende Lich-Bibliothek sammeln"] = {
1316205,
},
["Schwebende Lich-Schriftrolle sammeln"] = {
1316207,
},
["Üppigen elysischer Lotus sammeln"] = {
1316209,
},
["Elysischen Herzlotus sammeln"] = {
1316211,
},
["Tiefgrüne elysische Kronenblüte sammeln"] = {
1316213,
},
["Spärliches elysisches Teichkraut sammeln"] = {
1316215,
},
["Windgepeitschte elysische Himmelsfeder sammeln"] = {
1316217,
},
["Windgepeitschtes elysisches Gebüsch sammeln"] = {
1316219,
},
["Hängenden elysischen Himmelsefeu sammeln"] = {
1316221,
},
["Üppigen elysischen Glockenblumenbusch sammeln"] = {
1316223,
},
["Elysische Knollenblume sammeln"] = {
1316225,
},
["Üppige elysische Lilie sammeln"] = {
1316227,
},
["Windgepeitschte elysische Weide sammeln"] = {
1316229,
},
["Geflügelte elysische Spiralblume sammeln"] = {
1316231,
},
["Strahlende elysische Wasserlilie sammeln"] = {
1316233,
},
["Windgepeitschtes elysisches Gras sammeln"] = {
1316235,
},
["Elysischen Himmelsfarn sammeln"] = {
1316237,
},
["Anima-betriebenen kyrianischen Ofen sammeln"] = {
1316239,
},
["Schmale Tücher der Kyrianer sammeln"] = {
1316241,
},
["Kyrianisches Provost-Bildnis sammeln"] = {
1316243,
},
["Wegmarkierung der Kyrianer sammeln"] = {
1316245,
},
["Runenreliquiar von Nathria sammeln"] = {
1316247,
},
["Zeremonielle kyrianische Standarte sammeln"] = {
1316249,
},
["Verzierte kyrianische Glasplattform sammeln"] = {
1316251,
},
["Alchemieständer der Venthyr sammeln"] = {
1316253,
},
["Animakrug des Bekenners sammeln"] = {
1316255,
},
["Bogenbücherregal aus Sündensturz sammeln"] = {
1316257,
},
["Sünderkäfig sammeln"] = {
1316259,
},
["Revendreth-Sündergefängnis sammeln"] = {
1316261,
},
["Fenster aus Nathria sammeln"] = {
1316263,
},
["Venthyrzaun sammeln"] = {
1316265,
},
["Venthyrzaunpfahl sammeln"] = {
1316267,
},
["Sündensturz-Esstisch sammeln"] = {
1316269,
},
["Kleines Fenster aus Dunkelhafen sammeln"] = {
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
["Obsidian-Lavapfütze sammeln"] = {
1316298,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Schwebende Lich-Bibliothek"] = {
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
["Alchemieständer der Venthyr"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura der Autorität"] = {
1316390,
1316391,
},
["Lähmender Frost"] = {
1316448,
1328989,
1332196,
},
["Shadras Behutsamkeit"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["Unermüdlich"] = {
1316494,
},
["Shadras Urteil"] = {
1316499,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Heiliger Sturm"] = {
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
["Schreiendes Totem der Windflossen sammeln"] = {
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
["Ayadas Wachsillusionen sammeln"] = {
1316562,
},
["Urteilsbecken des Wächters sammeln"] = {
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
["Mörser und Stößel des Onyxforschers sammeln"] = {
1316633,
},
["Vorratskisten der Forscherliga sammeln"] = {
1316635,
},
["Globus der Forscherliga sammeln"] = {
1316637,
},
["Inspektionslupe der Forscherliga sammeln"] = {
1316639,
},
["Aufgerolltes Seil der Forscherliga sammeln"] = {
1316641,
},
["Feldflasche der Forscherliga sammeln"] = {
1316643,
},
["Spielaufbau des Glückspielgoblins sammeln"] = {
1316645,
},
["Spieldeck des Glückspielgoblins sammeln"] = {
1316648,
},
["Würfelset für Goblins & Grummel sammeln"] = {
1316650,
},
["Vierseitigen Würfel für Goblins & Grummel sammeln"] = {
1316652,
},
["Leere Vorratstonne des Kartells sammeln"] = {
1316654,
},
["Beleuchtetes Schild aus Lorenhall sammeln"] = {
1316656,
},
["Schwebende Kerzenscheinlaterne aus Suramar sammeln"] = {
1316658,
},
["Bogenlichttopf aus Suramar sammeln"] = {
1316660,
},
["Bankettplatte aus Suramar sammeln"] = {
1316662,
},
["Forschungstafel der Arkanistin sammeln"] = {
1316664,
},
["Statue der Hartnäckigkeit aus dem Hain der Träume sammeln"] = {
1316666,
},
["Statue der Wildheit aus dem Hain der Träume sammeln"] = {
1316668,
},
["Statue der Ausgeglichenheit aus dem Hain der Träume sammeln"] = {
1316670,
},
["Statue des Nachwachsens aus dem Hain der Träume sammeln"] = {
1316672,
},
["Wandleuchte des Sturmsangkraken sammeln"] = {
1316674,
},
["[DNT] Knock Up"] = {
1316738,
},
["Stränge des Untergangs"] = {
1316742,
1316747,
1316750,
1316784,
},
["Fluch der Verzweiflung"] = {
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
["Göttliches Stampfen"] = {
1316820,
1316821,
},
["Welle der Überzeugung"] = {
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
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["Großen Kronleuchter aus Dalaran sammeln"] = {
1317203,
},
["Premiumpaket, portofrei sammeln"] = {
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
["Giftklaue"] = {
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
["Verehrte Loawaffe"] = {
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
["Forschungstafel der Arkanistin"] = {
1317428,
},
["Mythisches Seelenfragment"] = {
1317439,
},
["Pirscherspeer"] = {
1317449,
},
["Teufelsfeuerrune des Schattenmondklans sammeln"] = {
1317453,
},
["Dunkelsternrune des Schattenmondklans sammeln"] = {
1317455,
},
["Laternenmast des Zwielichtzitadelle sammeln"] = {
1317495,
},
["Azurfarbenen Runenzirkel des Magierjägers sammeln"] = {
1317510,
},
["Giftverfluchte Aszendenz"] = {
1317581,
1317582,
},
["[DNT] Death Checker"] = {
1317585,
},
["Klassische Schatztruhe sammeln"] = {
1317682,
},
["Pandarischen Zenbrunnen sammeln"] = {
1317689,
},
["Ayadas verzauberten Arbeitstisch sammeln"] = {
1317701,
},
["Rituellen Embaaribogen sammeln"] = {
1317707,
},
["Toxic Incubation"] = {
1317723,
},
["Herzstich"] = {
1317753,
1317754,
},
["Despotischer Vollstrecker"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["Zorniges Gebet"] = {
1317884,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Alle meine Minen"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["Machen Bumm"] = {
1317950,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Schemenschutz"] = {
1317994,
1317997,
},
["Rechtschaffener Pfad"] = {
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
["Der große Bumm-Bumm"] = {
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
["Donnerstock"] = {
1318149,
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
["Giftige Verbindung"] = {
1318180,
1318181,
},
["Dunkles Krabbeln"] = {
1318195,
1318197,
1318198,
},
["Manifestation des Weidenmanns"] = {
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
["Liadrins Segen des Schutzes"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["falltürschließen"] = {
1318374,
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
["Geisterausrüstung erhalten"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Heroisches Seelenfragment"] = {
1318437,
},
["Ich kann das allein (sagenumwoben): Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["Die Arkanistin"] = {
1318454,
1331604,
},
["Der Ausstatter"] = {
1318455,
1331586,
},
["Negation"] = {
1318467,
1318468,
1320010,
},
["Explosive Restabilisierung"] = {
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
["Die Antiquarin"] = {
1318564,
1331608,
},
["Der Schreiber"] = {
1318577,
1331606,
},
["Verwunschenes Grimmflut-Anwesen sammeln"] = {
1318594,
},
["Aegis der Blutritter"] = {
1318606,
1318612,
},
["Spielercharakter gestorben"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Spawns"] = {
1318749,
1318750,
1318751,
1318752,
},
["Wuchtiger Angriff"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Erde brechen"] = {
1318810,
1318817,
1318829,
1318831,
1318833,
1318834,
1318858,
},
["Benutzerdefinierter Spawn - Frosch"] = {
1318812,
1318845,
},
["Schatzraum des Labyrinths"] = {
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
["Benutzerdefinierter Spawn - Spinne"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Schreckensnebel"] = {
1318872,
1318873,
1318874,
1318876,
},
["Zirkel"] = {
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
["Blutfedern"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Vogelscheuchen-Pepe"] = {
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
["Dröhnender Vortex"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Vantusrune: Kith'ix"] = {
1319284,
1319286,
},
["Klauen des Imperiums"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["Ensemble: Gewöhnliches Samtgewand des Reisenden"] = {
1319346,
},
["Ensemble: Gewöhnliches Kohlegewand des Reisenden"] = {
1319347,
},
["Ensemble: Gewöhnliches Leinengewand des Dorfbewohners"] = {
1319349,
},
["Ensemble: Gewöhnliches Wollgewand des Dorfbewohners"] = {
1319350,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["Sicheren Ort festlegen"] = {
1319417,
},
["Ensemble: Bunte Mantelsammlung des Reisenden"] = {
1319448,
},
["Ensemble: Maskengalerie der verfluchten Waldhexe"] = {
1319449,
},
["Ensemble: Literatenkappen des Adligen"] = {
1319450,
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
["Attrappe: Restaurierter Kastenschlüssel"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Seelenfragmente des Labyrinths"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Archaischer Amanischlüssel"] = {
1319902,
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Nach Tintengrab zurückkehren"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
},
["Kannenpflanze aus Zuldazar sammeln"] = {
1320032,
},
["Fleischfressende Pflanze aus Zuldazar sammeln"] = {
1320034,
},
["Loageweihte Fächerpalme sammeln"] = {
1320036,
},
["Berstende Blüte aus Zuldazar sammeln"] = {
1320038,
},
["Lauerranke aus Zuldazar sammeln"] = {
1320040,
},
["Bannerefeu aus Zuldazar sammeln"] = {
1320042,
},
["Windende Palme aus Zuldazar sammeln"] = {
1320044,
},
["Greifende Wurzelranke aus Zuldazar sammeln"] = {
1320046,
},
["Wandmoos der Zanchuli sammeln"] = {
1320048,
},
["Blühende Palme aus Zuldazar sammeln"] = {
1320053,
},
["Palme von Pa'ku sammeln"] = {
1320055,
},
["Wappenblüte aus Zuldazar sammeln"] = {
1320057,
},
["Dornenkronenbaum aus Zuldazar sammeln"] = {
1320059,
},
["Bodenblütenkollektion aus Zuldazar sammeln"] = {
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
["Der Händler"] = {
1320449,
1331605,
},
["Handwerker in Tintengrab"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Zielerfassung von Gegnern"] = {
1320481,
},
["Tod und Auferstehung"] = {
1320500,
},
["Erfahrung und Stufenaufstieg"] = {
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
["Ultimative Fähigkeit"] = {
1320712,
},
["Bescheinigung der Singularität"] = {
1320729,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Bescheinigung des Amanistamms"] = {
1320744,
},
["Bescheinigung der Hara'ti"] = {
1320745,
},
["Bescheinigung des Hofs in Silbermond"] = {
1320747,
},
["Bescheinigung von Zul'jarras Streitkräften"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["Eingestimmter uralter Stegodon"] = {
1320798,
},
["Knisternder uralter Stegodon"] = {
1320801,
},
["Grollender Dschungelstegodon"] = {
1320802,
},
["Donnernder urzeitlicher Stegodon"] = {
1320803,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Kindurus Federkiel des Verschwindens"] = {
1320854,
},
["(DNT) Unseelie Prince Controller"] = {
1320920,
},
["Stumpfi"] = {
1320926,
},
["Sumpfi"] = {
1320950,
},
["Rumpfi"] = {
1320954,
},
["Frumpfi"] = {
1320959,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Schleife werfen"] = {
1320966,
},
["Mickriger Schneefreund"] = {
1320982,
},
["Keine weiteren Schleifen"] = {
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
["Drustreichmonster"] = {
1321035,
},
["[DNT] Area Clear"] = {
1321129,
},
["Erschaffer"] = {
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
["Mobogs Schmettern!"] = {
1321842,
1321872,
},
["Schroffe Kiefer"] = {
1321852,
1321853,
1321856,
},
["Baum greifen"] = {
1321858,
1321859,
1321925,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["Winterrrgls pinienbetriebene Zuckerstangenkonstruktion"] = {
1321944,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Das Ornament der Mitternacht sammeln"] = {
1322033,
},
["Gemütliches Hüttenbett sammeln"] = {
1322035,
},
["Blutschleier"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["Gemütlichen Hüttenkrug sammeln"] = {
1322105,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Gemütlichen Hüttenkamin sammeln"] = {
1322118,
},
["Gemütliches Hüttenhaustierbett sammeln"] = {
1322121,
},
["Gemütliches Hüttensofa sammeln"] = {
1322123,
},
["Gemütliche Hüttenstrümpfe sammeln"] = {
1322125,
},
["Gemütliche gelbe Hüttenlichterkette sammeln"] = {
1322127,
},
["Gemütliche Hüttenvorhänge sammeln"] = {
1322129,
},
["In Dunkelheit gehüllt."] = {
1322131,
},
["Badewanne des Winterfrosts sammeln"] = {
1322132,
},
["Thron des Winterfrosts sammeln"] = {
1322134,
},
["Kleinen Eiszapfen des Winterfrosts sammeln"] = {
1322136,
},
["Großen Eiszapfen des Winterfrosts sammeln"] = {
1322138,
},
["Eiszapfenbrocken des Winterfrosts sammeln"] = {
1322141,
},
["Schneemann des Winterfrosts sammeln"] = {
1322144,
},
["Schneebedeckten Baum des Winterfrosts sammeln"] = {
1322146,
},
["Gemütliches Hüttentagesfenster sammeln"] = {
1322148,
},
["Gemütliches Hüttennachtfenster sammeln"] = {
1322150,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["[DNT] Void Rings - 1. Aura Area Trigger"] = {
1322189,
},
["Todesrufer beschwören"] = {
1322193,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Void Rings - 3. Cancel"] = {
1322391,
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
["Gemütliche weiße Hüttenlichterkette sammeln"] = {
1322726,
},
["Gemütliche blaue Hüttenlichterkette sammeln"] = {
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
["Heimtückische Eruption"] = {
1322896,
1322906,
1322907,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Belagerungshieb"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["Markeet des Ewigen"] = {
1323203,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["Eleganten links gebundenen Vorhang sammeln"] = {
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
["Bösartige Tumore"] = {
1323436,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Böengeborenes Echo"] = {
1323444,
1324713,
},
["Böengeborene Verbindung"] = {
1323450,
1323453,
1324718,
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
["Kanone des Scharlachroten Kreuzzugs sammeln"] = {
1324010,
},
["Schild des Scharlachroten Kreuzzüglers sammeln"] = {
1324012,
},
["Kommandozelt des Argentumkreuzzugs sammeln"] = {
1324018,
},
["Scharlachroten Kreuzzügler beschwören"] = {
1324023,
},
["Der Argentumkreuzzug"] = {
1324029,
},
["Bücherregal aus der Bibliothek von Karazhan sammeln"] = {
1324032,
},
["Kulisse von Romulo und Julianne sammeln"] = {
1324037,
},
["Rotkäppchen-Kulisse sammeln"] = {
1324039,
},
["Kulisse von Dorothees Reise sammeln"] = {
1324044,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["Steinältestenreplik sammeln"] = {
1324053,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["Widderstatue der Ammun'ar sammeln"] = {
1324065,
},
["Falkenstatue der Rajh'ar sammeln"] = {
1324067,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["Schakalstatue der Anub'ar sammeln"] = {
1324095,
},
["Pyramidenbrunnen aus Ramkahen sammeln"] = {
1324104,
},
["Brunnen des Perlflossenfischers sammeln"] = {
1324111,
},
["Lotusbrunnen der Jinyu sammeln"] = {
1324113,
},
["Briefpfahl der Jinyu sammeln"] = {
1324115,
},
["Blasenlampenranke der Perlflossen sammeln"] = {
1324119,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["Schatztruhe der Azsh'ari sammeln"] = {
1324133,
},
["Dracheneikerze aus Valdrakken sammeln"] = {
1324141,
},
["Dekoratives bronzenes Drachenei sammeln"] = {
1324146,
},
["Dekoratives schwarzes Drachenei sammeln"] = {
1324151,
},
["Dekoratives grünes Drachenei sammeln"] = {
1324153,
},
["Dekoratives rotes Drachenei sammeln"] = {
1324155,
},
["Dekoratives blaues Drachenei sammeln"] = {
1324157,
},
["Servierteller des Ewigen Palastes sammeln"] = {
1324159,
},
["Bibliothekssäule des Ewigen Palastes sammeln"] = {
1324161,
},
["Korallenrankenlaternenmast aus Nazjatar sammeln"] = {
1324163,
},
["Trainingsattrappe des Aspiranten der Kyrianer sammeln"] = {
1324167,
},
["Torbogen des maldraxxischen Nekrolords sammeln"] = {
1324170,
},
["Runenverzierten Brunnen der Nachtfae sammeln"] = {
1324172,
},
["Animadurchfluteten Laternenmast der Venthyr sammeln"] = {
1324174,
},
["Torbogen von Valdrakken sammeln"] = {
1324178,
},
["Glasbogen der Gärten der Einigkeit sammeln"] = {
1324182,
},
["Meereslichtwandleuchte sammeln"] = {
1324377,
},
["Herzbann-Hexnarbe sammeln"] = {
1324519,
},
["Drustgehauenen Runenmarker sammeln"] = {
1324521,
},
["Drustgehauene Runensäule sammeln"] = {
1324523,
},
["Herzbann-Weidenbildnis sammeln"] = {
1324525,
},
["Linken Kupfermaskaron des Gezeitenweisen sammeln"] = {
1324527,
},
["Rechten Kupfermaskaron des Gezeitenweisen sammeln"] = {
1324529,
},
["Herzbann-Hexzeichen sammeln"] = {
1324532,
},
["Herzbann-Hexmarkierung sammeln"] = {
1324534,
},
["Herzbann-Runensteinkreis sammeln"] = {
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
["Herzbann-Wachskerze sammeln"] = {
1324706,
},
["Herzbann-Hexfänger sammeln"] = {
1324709,
},
["Böengeborene Rückkopplung"] = {
1324715,
},
["Exclusion {DNT}"] = {
1324800,
},
["Collect Gift Bow"] = {
1324804,
},
["Kette mit Winterhauchlichtern sammeln"] = {
1324808,
},
["Lange Kette mit Winterhauchlichtern sammeln"] = {
1324813,
},
["Großes weißes Winterhauchgeschenk sammeln"] = {
1324817,
},
["Gestrickte Winterhauchsocke sammeln"] = {
1324823,
},
["Kleine Zuckerstange sammeln"] = {
1324828,
},
["Kleines grünes Winterhauchgeschenk sammeln"] = {
1324831,
},
["Großes rotes Winterhauchgeschenk sammeln"] = {
1324833,
},
["Vergoldetes rotes verpacktes Geschenk sammeln"] = {
1324835,
},
["Kleines rotes Winterhauchgeschenk sammeln"] = {
1324839,
},
["Kleines grünes verpacktes Geschenk sammeln"] = {
1324843,
},
["Admiralstheatervorhänge sammeln"] = {
1324845,
},
["Prächtige Theatervorhänge sammeln"] = {
1324847,
},
["Königliche Theatervorhänge sammeln"] = {
1324849,
},
["Improvisierte Theatervorhänge sammeln"] = {
1324851,
},
["Leichte Theatervorhänge sammeln"] = {
1324853,
},
["Schülertheatervorhänge sammeln"] = {
1324855,
},
["Traditionelle Theatervorhänge sammeln"] = {
1324857,
},
["Gestreifte Theatervorhänge sammeln"] = {
1324859,
},
["Ruinierte Theatervorhänge sammeln"] = {
1324861,
},
["Zerlumpte Theatervorhänge sammeln"] = {
1324863,
},
["Zuckerstangenseilpylon sammeln"] = {
1324866,
},
["Zuckerstangenseil sammeln"] = {
1324872,
},
["Gestreifte Winterhauchsocke sammeln"] = {
1324874,
},
["Verzierten Winterschlitten sammeln"] = {
1324880,
},
["Winterhauchkranz sammeln"] = {
1324882,
},
["Vergoldetes schwarzes verpacktes Geschenk sammeln"] = {
1324885,
},
["Rune der Ermächtigung"] = {
1324888,
},
["Vergoldetes schwarzes Geschenk sammeln"] = {
1324893,
},
["Violette Geschenkschleife sammeln"] = {
1324901,
},
["Rune der kritischen Masse"] = {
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
["Winterhauchmistelzweig sammeln"] = {
1324907,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Kapitel: Dunkelhafen"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Ensemble: Set des Wüstenwandererjägers"] = {
1325206,
},
["Erzählungen des Geschichtenerzählers"] = {
1325221,
1325222,
1325223,
1325224,
},
["Wiederbelebter Skelettraptor"] = {
1325226,
},
["Kapitel: Gründistelwald"] = {
1325242,
},
["Kapitel: Grauwacht"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Mit Musik erfüllte Belohnung"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Kapitel: Hof der Nacht"] = {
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
["Schneefall"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Beschenkt von der Brigade"] = {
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
["Trank der Barriere"] = {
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
["Festliche rote Kerze sammeln"] = {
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
["Ensemble: Rot-griesgrüner Trainingsanzug"] = {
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
["Verfluchten Spiegel des Geschichtenerzählers sammeln"] = {
1326829,
},
["Spiegel des Geschichtenerzählers sammeln"] = {
1326834,
},
["Unheimlichen Spiegel sammeln"] = {
1326838,
},
["Blutigen Spiegel sammeln"] = {
1326842,
},
["Verhexten Spiegel sammeln"] = {
1326844,
},
["Spiegel der Fae sammeln"] = {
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
["Altfeder Pepe sammeln"] = {
1326956,
},
["Wildwaldzauberformel"] = {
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
["Verhexter winziger Foliant"] = {
1327156,
},
["Woge der überlieferten Weisheit"] = {
1327239,
},
["[DNT] Hide Object"] = {
1327293,
},
["Das Schicksal von Tintengrab"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["Eisigen Hüttenbau sammeln"] = {
1328437,
},
["Gemütlichen Hüttenbau sammeln"] = {
1328439,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Brodelndes Gebräu"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Teufelsseelenhort sammeln"] = {
1329320,
},
["Sturmwindaußenposten der Lichtgeschmiedeten sammeln"] = {
1329323,
},
["Ensemble: Brutale Silberrüstung"] = {
1329374,
},
["Ensemble: Brutale Goldrüstung"] = {
1329391,
},
["Ensemble: Brutale Eisenrüstung"] = {
1329413,
},
["Ensemble: Brutale Stahlrüstung"] = {
1329423,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Angst vor verlorenen Zähnen"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Geladene Gebräue"] = {
1330028,
},
["Stärkende Mixturen"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Zähler für getrunkene Tränke"] = {
1330107,
},
["Motivierende Verteidigung"] = {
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
["Vampirischer Fokus"] = {
1331078,
},
["Vampirische Vergeltung"] = {
1331080,
},
["Strömendes Blut"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Faenebel"] = {
1331313,
1331342,
1331371,
1331372,
},
["Faetropfen"] = {
1331344,
},
["Portal nach Z5"] = {
1331355,
},
["Faeschutz"] = {
1331361,
},
["Durchdringender Nebel"] = {
1331432,
},
["Verloren im Nebel"] = {
1331468,
1331470,
},
["Unheimliches Schmettern"] = {
1331562,
1331571,
1331579,
},
["Unheimliche Vitalität"] = {
1331589,
},
["Fokuskugel"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Unheimlicher Fokus"] = {
1331714,
},
["Befreites Potenzial"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Schreckensbeben"] = {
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
["Bordgefertigte Figur der Verlassenen sammeln"] = {
1309251,
},
["Bordgefertigte Figur der Menschen sammeln"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["Zwiesprache mit der Weltenseele"] = {
1302254,
},
["Blitz der Weltenseele"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["Raum Full_Layout_HalloweenManor_Prefab_L01 sammeln"] = {
1316945,
},
["Große Grimmflut-Tafel sammeln"] = {
1317615,
},
["Grimmflut-Beistelltisch sammeln"] = {
1317618,
},
["Grimmflut-Esszimmerstuhl sammeln"] = {
1317620,
},
["Grimmflut-Couch sammeln"] = {
1317626,
},
["Kleinen Grimmflut-Teppich sammeln"] = {
1317628,
},
["Grimmflut-Teppich sammeln"] = {
1317630,
},
["Grimmflut-Sofatisch sammeln"] = {
1317632,
},
["Grimmflut-Flügel sammeln"] = {
1317634,
},
["Grimmflut-Tentakel sammeln"] = {
1317640,
},
["Grimmflut-Ausstellanker sammeln"] = {
1317642,
},
["Verzauberte Grimmflut-Kerzen sammeln"] = {
1317644,
},
["Grimmflut-Kronleuchter sammeln"] = {
1317646,
},
["Grimmflut-Wandleuchte sammeln"] = {
1317650,
},
["Grimmflut-Kandelaber sammeln"] = {
1317653,
},
["Grimmflut-Bücherregal sammeln"] = {
1317655,
},
["Grimmflut-Bodenluke sammeln"] = {
1317657,
},
["Große verzauberte Grimmflut-Kerze sammeln"] = {
1317660,
},
["Verzauberte Grimmflut-Kerze sammeln"] = {
1317665,
},
["Kleine verzauberte Grimmflut-Kerze sammeln"] = {
1317668,
},
["Grimmflut-Fenster bei Tag sammeln"] = {
1318784,
},
["Grimmflut-Fenster bei Nacht sammeln"] = {
1318786,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Windquell sammeln"] = {
1282233,
},
["Glockenspiel der Windformer sammeln"] = {
1282234,
},
["Standarte der Shen'dorei sammeln"] = {
1282235,
},
["Wandtuch aus Zephras sammeln"] = {
1282236,
},
["Handgemachtes Kissen der Shen'dorei sammeln"] = {
1283496,
},
["Einsiedlerkrebs der Tuskarr"] = {
1293028,
},
["Gezeitengebundene Verstärkungsrune"] = {
1295329,
},
["Gezeitengebundene Verstärkungsrune beschwören"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Die Sänfte des Grafen"] = {
1266982,
},
["Ensemble: Freizeitkleidung des erfahrenen Abenteurers"] = {
1306128,
},
["Eisloch"] = {
1294420,
1294446,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
["Eisfischerzelt der Tuskarr"] = {
1295126,
},
["Scharlachrote Lady"] = {
1267077,
},
["Augenpirscher"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Schattenfalke der Spitzen"] = {
1299156,
},
["Ensemble: Tracht des Shen'dorei-Magisters"] = {
1289402,
},
["Ensemble: Tracht des Shen'dorei-Friedensbewahrers"] = {
1289407,
},
["Ensemble: Tracht des Shen'dorei-Himmelsdeuters"] = {
1289417,
},
["Ensemble: Tracht des Eiferers der Al'Aketh"] = {
1289419,
},
["Treuer Gefährte des erfahrenen Abenteurers"] = {
1309376,
},
["Schwarze Bosheit"] = {
1311627,
},
["Windquell der Shen'dorei"] = {
1309196,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Feuergrube der Tuskarr sammeln"] = {
1309118,
},
["Hängegrill der Tuskarr sammeln"] = {
1309123,
},
["Angelausrüstungsständer der Tuskarr sammeln"] = {
1309127,
},
["Himmelblaue Stolzklaue"] = {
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
["Blutbedeckt"] = {
1315935,
},
["Gut ernährt"] = {
1320490,
1320491,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Verschlagene Truhe sammeln"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
