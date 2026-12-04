local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Thanikos beschwören"] = {
325962,
},
["Dimitris Ritual"] = {
325963,
},
["Schlundsprung zu Ve'nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
1224490,
1224520,
1224522,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Giftlinge"] = {
325975,
325977,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Ritualtod"] = {
325982,
},
["Zum Raum der Richterin teleportieren"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Gertie Jr. tragen"] = {
325989,
325996,
},
["'Gertie Jr. tragen 'abbrechen"] = {
325990,
325997,
},
["Tjosten vorbereiten"] = {
325992,
330687,
330689,
},
["Anima erhalten"] = {
325995,
},
["Marsch der Bußfertigen"] = {
325999,
328117,
328122,
328222,
328264,
328274,
328276,
328277,
},
["Unauffällig bleiben"] = {
326002,
},
["Leichenstrahl"] = {
326004,
326006,
326025,
},
["Entrüstung"] = {
326005,
332724,
332734,
332746,
332749,
},
["Holzhelm"] = {
326007,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Zersetzungslache"] = {
326016,
326308,
337182,
},
["Zersetzende Säure"] = {
326017,
326309,
},
["Mit Säure gefüllt"] = {
326018,
},
["Healing Aura [DNT]"] = {
326023,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Meisterschaftsphiole"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Quälende Flammen"] = {
326031,
357232,
357234,
357236,
},
["Unerbittliches Fressen"] = {
326032,
326047,
326050,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Geißel"] = {
326041,
355853,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["Widerstand stimulieren"] = {
326046,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Essenz destillieren"] = {
326052,
},
["Urzeitliche Welle"] = {
326059,
327161,
327162,
327163,
327164,
335941,
375982,
375984,
375985,
375986,
398809,
428332,
440347,
},
["Aus dem Raum der Richterin teleportieren"] = {
326060,
},
["Teleport: Haus der Augen"] = {
326061,
},
["Teleport: Haus der Rituale"] = {
326063,
},
["Ardenwaldruhestein"] = {
326064,
},
["Teleport: Haus der Seuchen"] = {
326065,
},
["Teleport: Sechsbeinpass"] = {
326071,
},
["Infusionskugel"] = {
326073,
326075,
335173,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Gabe der Infusorin"] = {
326078,
},
["Zu Behälter teleportieren"] = {
326084,
326086,
},
["Stechender Angriff"] = {
326090,
},
["Banner der vielzähligen Augen"] = {
326091,
},
["Animanetz"] = {
326094,
326138,
326139,
326538,
339612,
339613,
339614,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Beschwören: Todesreißer"] = {
326097,
326111,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Essenz von Lysonia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
1296482,
},
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
330612,
331575,
334565,
334578,
334740,
334807,
334813,
},
["Apolon beschwören"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon in Position"] = {
326112,
},
["Artemede in Position"] = {
326113,
},
["Artemede beschwören"] = {
326114,
},
["Teleport: Loch in der Wand"] = {
326115,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Innerhalb der Rennstrecke"] = {
326118,
},
["Baine Cosmetic"] = {
326121,
},
["Zertrümmerte Erinnerungen"] = {
326123,
326124,
},
["Nekrofeuerstoß"] = {
326125,
326126,
},
["Schleim tragen"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Andauerndes Leid"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Helm platzieren"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Käfig der Demut"] = {
326144,
326145,
},
["Durchdringende Erinnerung"] = {
326146,
329437,
362154,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Rammen!"] = {
326156,
326163,
},
["Realitätszersplitterung"] = {
326171,
326221,
327147,
334192,
},
["Lariontransportmittel rufen"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Anima formen"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["Umgefallen"] = {
326217,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Heimtückische Ängste"] = {
326227,
326261,
326262,
326264,
329436,
329439,
329440,
},
["Natürliche Weisheit"] = {
326228,
},
["Kriegsherrin Breka beschwören"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Horn erklingen lassen"] = {
326236,
326237,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Beschwören: Niya"] = {
326239,
},
["Beschwören: Traumweber"] = {
326240,
},
["Beschwören: Korayn"] = {
326241,
},
["Laute spielen"] = {
326244,
},
["Taktische Effekte"] = {
326246,
},
["Quest 4 beginnen"] = {
326250,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Beherrschen"] = {
326260,
326267,
345180,
345181,
359710,
360697,
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Seelen einfangen"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["Erkalten"] = {
326282,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Unvergleichliche Schläge"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Stasis Trap Teleport Self"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Kriegshorn des Barons"] = {
326314,
326315,
},
["Wuchtiger Schlag"] = {
326316,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Animaritual"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Konstruktkörper: \"Neena\""] = {
326379,
},
["Konstruktkörper: \"Gasbeutel\""] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Hinter Kael'thas teleportieren"] = {
326383,
326384,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Dampfschuppeneinäscherer"] = {
326390,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Getreue Wurfspeersalve"] = {
326392,
326393,
},
["Chaosfunkendeckung"] = {
326395,
},
["Der 16. Geburtstag von WoW"] = {
326396,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Konstruktkörper: \"Professor\""] = {
326406,
},
["Konstruktkörper: \"Zahnstocher\""] = {
326407,
},
["Konstruktkörper: \"Mama Tomalin\""] = {
326408,
},
["Zusammengenähter Überraschungskuchen"] = {
326411,
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Kyrianerflügel"] = {
326415,
},
["Hängen"] = {
326416,
359817,
359842,
359857,
359872,
440305,
448284,
1290353,
1290376,
},
["Wind der Weisheit"] = {
326419,
369687,
},
["Beständige Glut"] = {
326430,
461145,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Zum Transportraum teleportieren"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Sündenbeben"] = {
326438,
326440,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Vorsichtig entfernen"] = {
326445,
},
["Verbindung ermächtigen"] = {
326446,
326462,
326647,
},
["Animiertes Stück"] = {
326447,
},
["Stück schnappen"] = {
326449,
},
["Treue Tiere"] = {
326450,
},
["Sünde animieren"] = {
326451,
326452,
},
["Brennende Überreste"] = {
326456,
},
["Kranz werfen"] = {
326457,
326458,
},
["Verfinsterte Singularität"] = {
326461,
326465,
326472,
326473,
},
["Eingrabender Stachel"] = {
326464,
326575,
},
["Qual: Seelenschmiedehitze"] = {
326469,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Wiederverwertbaren Gegenstand beschwören"] = {
326481,
},
["Wiederverwertbaren Gegenstand einsammeln"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["[DNT] Quest Complete"] = {
326493,
332579,
461889,
469857,
469858,
469859,
1239296,
1239298,
1239299,
1239301,
1239477,
1246448,
1248018,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Seltsame Kugel"] = {
326494,
326496,
326497,
329252,
},
["Wiederverwertbarer Gegenstand"] = {
326495,
},
["Oribosteleport"] = {
326498,
326524,
329260,
329263,
329264,
339944,
347650,
347652,
347657,
347661,
},
["Schlüssel angewendet"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["Gezahnte Schiftung"] = {
326504,
326939,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["Erfinderische Fleischformung"] = {
326507,
326866,
},
["Heirmirs Arsenal: Unersättlicher Anhänger"] = {
326509,
326946,
},
["Heirmirs Arsenal: Blutstampfer"] = {
326511,
327158,
327159,
},
["Runengeschmiedete Sporen"] = {
326512,
327852,
},
["Säckchen der Knochenschmiedin"] = {
326513,
},
["Schmiedegeborene Träumereien"] = {
326514,
327140,
327654,
327676,
327677,
328225,
347831,
348272,
348303,
348304,
},
["[DNT] Anima Hands"] = {
326515,
},
["Chordy rufen"] = {
326517,
326525,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Signaturfähigkeit"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Flug zum Tempel des Mutes"] = {
326551,
},
["Beruhigender Ton"] = {
326552,
326555,
},
["Eipfleger Leh'go beschwören"] = {
326554,
},
["Brennende Verdammnis"] = {
326563,
326580,
},
["Play RTC: Maldraxxus Attack"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Seelengebundene Ausrüstung"] = {
326570,
},
["Teleport zur oberen Plattform"] = {
326571,
326587,
},
["Heirmirs Arsenal: Markgefüllter Edelstein"] = {
326572,
347690,
},
["testevent (DNT)"] = {
326573,
},
["Unsterblichen Schemen befreien"] = {
326576,
326577,
},
["Botschafter von Torghast"] = {
326579,
},
["Blutroter Schlaghagel"] = {
326583,
326584,
326586,
341473,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Reifsturm"] = {
326588,
326589,
},
["Leuchtfeuer reparieren"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Auge des Kerkermeisters:|CFFff2020 +1.000 |R"] = {
326596,
},
["|CFF1eff00Stygia|R testen"] = {
326601,
},
["Panzerpfeile"] = {
326602,
326606,
326610,
},
["Schnellstoßgeschoss"] = {
326603,
326621,
326622,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["[DNT] Activating Beacon"] = {
326605,
},
["In Stein verwandeln"] = {
326607,
326617,
1235270,
1235271,
1235762,
},
["[DNT] Chained Anims"] = {
326608,
},
["Kriegsschwert"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Erinnerungen stehlen"] = {
326619,
326633,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Steinadern"] = {
326632,
326636,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Ausweidender Spurt"] = {
326641,
326642,
326644,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Anima wiedergewonnen"] = {
326655,
},
["Indris Schlaflied"] = {
326656,
326662,
},
["Frommer Ausbruch"] = {
326657,
},
["Frömmigkeit"] = {
326658,
443126,
1246802,
},
["Schreckliche Barriere"] = {
326661,
},
["Von den Kyrianern ermächtigt"] = {
326663,
},
["Grüner Spritzer"] = {
326671,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Großmeisterruf"] = {
326682,
},
["Force Awesome In-Game Event"] = {
326685,
},
["Heiliger Speer"] = {
326686,
},
["Bürde der Sünde"] = {
326693,
326699,
326700,
338569,
361607,
361608,
361609,
365318,
365320,
},
["Hacken und Spalten"] = {
326694,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Nerf The Drust [DNT]"] = {
326704,
},
["Ermächtigung des Neids"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Läuternder Schmerz"] = {
326707,
326797,
326798,
327040,
337785,
},
["Kugelhalter"] = {
326711,
},
["Vehicle Aura"] = {
326720,
346154,
350341,
},
["Neidischer Beschuss"] = {
326721,
326722,
326723,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Schlafteleport"] = {
326728,
},
["Pollen verstreuen"] = {
326729,
},
["Heilende Hände"] = {
326734,
},
["Gunst des Ritualisten"] = {
326735,
},
["Gunst des Publikums"] = {
326736,
326738,
326740,
},
["Gunst des Klingenschwurs"] = {
326737,
},
["Gunst des Konstrukts"] = {
326739,
},
["Kheins Runenklinge"] = {
326741,
},
["Beutel voller gruseliger Krabbler"] = {
326750,
326751,
326752,
326753,
326754,
326755,
326762,
},
["Gruseliger Glibber"] = {
326763,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["PvP World Quest Kill Tracker"] = {
326767,
},
["Door of Shadows Cosmetic Dissolve In (Infinite Wave Creature)"] = {
326768,
},
["Steinbehüter"] = {
326771,
1235808,
1235809,
1237660,
1237670,
},
["Geisterdruiden in Bewegung"] = {
326772,
},
["Geisterdruiden in Bewegung abbrechen"] = {
326773,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Verbleibende Wärme"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Strahlende Wiederaufladung"] = {
326790,
},
["Bogen auf Ziel abfeuern"] = {
326800,
},
["Rune der Sanguination"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["Echo der Sünde"] = {
326807,
326810,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Kyrianische Waffen"] = {
326813,
},
["Maldraxxische Waffen"] = {
326814,
},
["Faewaffen"] = {
326815,
},
["Venthyrwaffen"] = {
326816,
},
["Aufwendiges Faehaintuch"] = {
326818,
},
["Ehrwürdiger kyrianischer Verteidiger"] = {
326819,
},
["Sagenumwobene maldraxxische Knochenklinge"] = {
326820,
},
["Uraltes Venthyrrelikt"] = {
326821,
},
["Erdrückende Präsenz"] = {
326825,
326826,
448843,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Panzer härten"] = {
326830,
},
["Dem Zweifel erliegen"] = {
326834,
328441,
334039,
},
["Grausamer Schlitzer"] = {
326835,
},
["Fluch der Unterdrückung"] = {
326836,
},
["Schlüssel fallen lassen"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Sünde zerstreuen"] = {
326846,
326847,
},
["Hindernde Brut"] = {
326848,
},
["Zerstreute Sünde"] = {
326849,
},
["Blutpreis"] = {
326851,
326857,
326858,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Ruinöses Bollwerk"] = {
326853,
326863,
},
["Teleport - Sinfall"] = {
326854,
},
["Rune des Zauberschutzes"] = {
326855,
326864,
326867,
333115,
356337,
},
["Beschwören: Sündensturztransportmittel"] = {
326856,
},
["Beschwörung aufrechterhalten: Sündensturztransportmittel"] = {
326859,
},
["Gefallener Orden"] = {
326860,
327001,
327004,
327005,
327006,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Nowhere to Hide: Ride Master Foreski Vehicle"] = {
326870,
},
["Plötzliche organische Störung"] = {
326871,
},
["Schleimtentakel"] = {
326872,
326873,
329667,
329673,
},
["Knöchelbisse"] = {
326874,
326875,
326878,
326879,
326922,
},
["Zerfetzte Knöchel"] = {
326876,
},
["Glimmerhufkirin"] = {
326877,
},
["Reitbarer Glimmerhufkirin"] = {
326880,
},
["Reitbarer Vulpinpirscher"] = {
326882,
},
["Reitbarer Larion"] = {
326883,
},
["Vulpinpirscher"] = {
326884,
},
["Larion"] = {
326885,
},
["Flüchtiges Sprinten"] = {
326886,
},
["Wilder Flug"] = {
326887,
},
["Eiskrone: Violetter Strahl"] = {
326893,
},
["Einfluss des Kerkermeisters"] = {
326894,
328048,
347790,
},
["Toten Venthyr absorbieren"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Prächtige Nebelillusion"] = {
326898,
},
["Steifarm"] = {
326900,
},
["Vom Steifarm getroffen"] = {
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Animagebundene Wickel"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
},
["Rune der Hysterie"] = {
326911,
326913,
326918,
333113,
},
["Einschränkende Zielerfassung"] = {
326912,
355426,
},
["Wachen der Venthyr absorbieren"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Dreiklingenstoß"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Feuriger Trick"] = {
326952,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Tobenden Gladiator beschwören"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Nekrotische Verbindung"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Welle der Seelen"] = {
326970,
326972,
326979,
327008,
327009,
434711,
435802,
439851,
442664,
443404,
455804,
455857,
},
["Tor schließen"] = {
326976,
350941,
},
["Rune des Ewigen Dursts"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Keltesh Absolution erteilen"] = {
326990,
},
["Dorniger Ring"] = {
326991,
338388,
338389,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Mischbaren Schlamm beschwören"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Fliegenfalle rufen"] = {
327002,
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Torghast: Hilfspfeil"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Hackender Schlaghagel"] = {
327023,
327024,
},
["Schlurfen"] = {
327029,
},
["Plötzliche Motivation"] = {
327030,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["Seelenschutz"] = {
327037,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Animakonflux geplündert"] = {
327048,
},
["Seidenwurmlarven halten"] = {
327049,
},
["Ewigkeitspanzerung geplündert"] = {
327050,
},
["Archonischen Resonator geplündert"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Gormling halten"] = {
327060,
},
["Aufladen des markgefüllten Edelsteins"] = {
327066,
},
["Verstärkung des markgefüllten Edelsteins"] = {
327069,
},
["Seelenfokus"] = {
327071,
327148,
327149,
},
["Trüber Edelstein"] = {
327073,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Schleimhappen"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
345681,
345689,
346107,
},
["Rune der Apokalypse"] = {
327082,
327087,
333116,
},
["Der Traum des Schattens"] = {
327083,
},
["Ende der Träume"] = {
327084,
},
["Konstrukt wiederherstellen"] = {
327090,
329065,
329066,
},
["Monströse Unterstützung"] = {
327091,
331389,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Faelinienstampfen"] = {
327104,
327195,
327257,
327264,
327276,
329481,
329578,
329604,
331840,
337436,
345727,
347480,
440169,
440196,
},
["Kaal wegstoßen, Teil 1"] = {
327106,
},
["Kaal wegstoßen, Teil 2"] = {
327109,
},
["Kaal wegstoßen, Teil 0"] = {
327111,
},
["Im Feuer gehärtet"] = {
327112,
},
["Im Traum"] = {
327113,
},
["Abgefüllte Manifestation"] = {
327114,
327120,
328087,
},
["Cancel Tempered by Fire Aura"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEBUG] Add Sin Stack"] = {
327124,
},
["[DEBUG] Remove Sin Stack"] = {
327126,
},
["Fleisch reparieren"] = {
327127,
327130,
327134,
327884,
},
["Sabriel die Knochenspalterin"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Zum Stein gerufen"] = {
327145,
},
["Schlundbodenebene"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["Zufriedene Blutstampfer"] = {
327160,
},
["Träume fangen"] = {
327166,
},
["Erster Gegner getötet"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Zu Boss 1 fliegen"] = {
327176,
345725,
},
["Spiegel reparieren"] = {
327180,
346455,
},
["Zum Anfang fliegen"] = {
327181,
},
["Bedrohung der verrottenden Spore"] = {
327182,
327254,
},
["Zu Boss 3 fliegen"] = {
327183,
327184,
},
["Monströs"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Totem"] = {
327191,
},
["Emote Work"] = {
327198,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Atticus rufen"] = {
327203,
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Atmosphäre: Schmuddelig"] = {
327214,
},
["Atmosphäre: Sauber"] = {
327215,
},
["Atmosphäre: Sicher"] = {
327216,
},
["Atmosphäre: Gefährlich"] = {
327217,
},
["Atmosphäre: Bescheiden"] = {
327218,
},
["Atmosphäre: Dekadent"] = {
327219,
},
["Atmosphäre: Aufregend"] = {
327220,
},
["Atmosphäre: Entspannt"] = {
327221,
},
["Atmosphäre: Leger"] = {
327222,
},
["Atmosphäre: Förmlich"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Befehl: Verheeren"] = {
327227,
},
["Seuchenrülpsen"] = {
327233,
327234,
327235,
327236,
327237,
327238,
327239,
327272,
},
["Rückgratschmettern"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Link"] = {
327245,
},
["Animaladung"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
339806,
340657,
350636,
350913,
},
["Zu Boss 4 fliegen"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Mal der Reue"] = {
327255,
},
["Anima ablassen"] = {
327256,
},
["Gormling werfen"] = {
327259,
339634,
346010,
},
["Gormlingseinschlag"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Geladene Animaexplosion"] = {
327262,
},
["Animafalle"] = {
327271,
327287,
327295,
327322,
327621,
327622,
},
["Elementarumleitung"] = {
327273,
327277,
327282,
},
["Grüner Kultistenstrahl"] = {
327279,
},
["Kaltfront"] = {
327284,
327327,
327330,
382110,
382113,
382114,
413275,
413292,
436573,
436574,
436575,
436577,
451989,
1316445,
1316446,
1316447,
},
["Richtiger Sprung"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1.500 Stygia"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["Rückmeldung: Steinkopf"] = {
327299,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["Rückmeldung: VIP 17"] = {
327303,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["Rückmeldung: VIP 18"] = {
327308,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["Rückmeldung: VIP 19"] = {
327313,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["Rückmeldung: VIP 20"] = {
327318,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["Frosthagel"] = {
327325,
327326,
327338,
},
["[DNT] Picking Up"] = {
327328,
},
["Waffe verzaubert"] = {
327331,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Zurückkehrenden Gormling beschwören"] = {
327337,
339636,
346011,
},
["Sauber"] = {
327340,
327447,
330275,
336512,
},
["Gefährlich"] = {
327342,
327449,
},
["Bescheiden"] = {
327343,
327450,
333163,
},
["Dekadent"] = {
327344,
327451,
},
["Ihm nach!"] = {
327345,
327350,
327423,
},
["Aufregend"] = {
327346,
327452,
333322,
},
["Entspannt"] = {
327347,
327453,
336502,
389629,
400592,
415842,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Leger"] = {
327348,
327454,
},
["Förmlich"] = {
327349,
327455,
335870,
},
["Temporale Krümmung"] = {
327351,
327355,
386539,
386540,
390627,
},
["Haselmaus Ecila"] = {
327352,
423852,
},
["Urgriff"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Leichenhund beschwören"] = {
327360,
333524,
},
["[DNT] Splints"] = {
327362,
},
["Fackel der Demut"] = {
327363,
},
["Beherrschung der Disziplinen"] = {
327365,
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Essbare Rotkappe"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
},
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Seuchenwinde"] = {
327391,
327392,
327394,
327395,
327398,
327431,
327543,
329964,
329966,
},
["Geteilte Agonie"] = {
327399,
327400,
327401,
327402,
328763,
1259825,
1272038,
},
["Riesige Massakerklaue"] = {
327405,
},
["Mojoinfusion"] = {
327406,
335032,
},
["Boshafte Kriegsspinne"] = {
327407,
327408,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Sphärenwandler"] = {
327412,
},
["Rebellische Faust"] = {
327413,
},
["Zweifel läutern"] = {
327417,
},
["Ihr wurdet gewarnt..."] = {
327421,
},
["Anmut des Einsamen"] = {
327425,
},
["Zersplitterte Vorherrschaft"] = {
327426,
327427,
},
["Zum Ardenwald reisen"] = {
327428,
},
["Berührung des Schlunds"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Blätter fallen"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Turbulente Anima"] = {
327462,
327464,
},
["Seuchenzustand"] = {
327466,
},
["Animaspritzer"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Dunkle Lanze"] = {
327481,
},
["Plague Cosmetic"] = {
327484,
},
["Runensammlung"] = {
327486,
},
["Seuchenkanalisierung"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Erweitertes Potenzial"] = {
327489,
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Gletscherfragmente"] = {
327492,
327498,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["In die Nacht"] = {
327507,
327530,
327533,
},
["Gefiederte Fesseln"] = {
327513,
},
["Sumpfstachel"] = {
327515,
},
["[DNT] Cauldron Escort"] = {
327522,
328597,
},
["Portal zur Bastion"] = {
327523,
462556,
},
["Schadensimmunität"] = {
327526,
1297619,
},
["Mittlerkäfigblase"] = {
327529,
},
["Motte beschwören"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Glorreiches Gebet"] = {
327536,
327562,
327563,
},
["Ätherischer Zunder"] = {
327541,
},
["Gefährlich argwöhnisch"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Marz rufen"] = {
327556,
327557,
},
["Mondbeere in Bewegung"] = {
327558,
},
["Mondbeere in Bewegung abbrechen"] = {
327559,
},
["Mondbeere gefolgt"] = {
327560,
},
["Play Movie - Teleport"] = {
327570,
},
["Strahl, linke Hand"] = {
327572,
},
["Mittlerkäfigstrahl"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Strahl, rechte Hand"] = {
327579,
},
["Rosenpustel rufen"] = {
327580,
331279,
351967,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Beschwören: Schmerz"] = {
327588,
},
["Nachtlilie entfernen"] = {
327592,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Blutwalzer"] = {
327615,
327616,
327619,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
342848,
342852,
342853,
345431,
345432,
345436,
345439,
345442,
345443,
345444,
346800,
346824,
346833,
346836,
},
["Pfeifen"] = {
327618,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Seelenbrecher"] = {
327646,
357925,
357927,
357929,
357931,
358273,
},
["Innere Zwietracht"] = {
327647,
327648,
},
["Willkommen im Ardenwald"] = {
327652,
},
["Faewächter"] = {
327661,
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Wächterfee"] = {
327694,
},
["Spriggan beschwören"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
472942,
473835,
473879,
473888,
473894,
473905,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239381,
1239463,
1239473,
1239474,
1240096,
1241605,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286152,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287007,
1287037,
1292409,
1292410,
1292411,
},
["Zornige Fee"] = {
327703,
342132,
},
["Gütige Fee"] = {
327710,
},
["Durch den Spiegel"] = {
327712,
338738,
},
["Zu hohe Abgabe"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Dunkelhafenkutsche fahren - Aufräumen"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Symbol"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Seelenbrecherfalle"] = {
327753,
327754,
327755,
336575,
336579,
},
["Hoffnungsbrecherwaffen"] = {
327758,
327759,
},
["Negationsbrunnen"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Erlass: Baronin Vashjs Gunst"] = {
327766,
},
["Erlass: Baronin Vashjs Hochachtung"] = {
327767,
},
["Lied des Untergangs"] = {
327768,
},
["Erlass: Baronin Vashjs Gabe"] = {
327769,
},
["Dissonante Glocken"] = {
327775,
327794,
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Bindende Sphäre"] = {
327778,
},
["Nachtjäger"] = {
327779,
327796,
327804,
327810,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["Hymne der Zerstörung"] = {
327780,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Unerschütterliche Entschlossenheit"] = {
327782,
327783,
327785,
329570,
1273148,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Unbeugsamer Schutz"] = {
327787,
327788,
327828,
334842,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Klagelied des Ruins"] = {
327793,
},
["Urnenanimationen"] = {
327798,
},
["Ermächtigte Urne"] = {
327803,
},
["Cork beschwören"] = {
327807,
327964,
},
["Geheimnisvolle Verbindung"] = {
327809,
327816,
327817,
367321,
},
["Night Hunter"] = {
327813,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Treantenspross"] = {
327824,
},
["Todespfefferfäulnis"] = {
327825,
327829,
},
["Verjüngender Zweig"] = {
327831,
343656,
343657,
},
["Baronin Vashjs Gunst"] = {
327847,
},
["Müll wegwerfen"] = {
327848,
469258,
},
["Baronin Vashjs Hochachtung"] = {
327850,
},
["Baronin Vashjs Segen"] = {
327856,
},
["Saronitsäckchen"] = {
327857,
330001,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Schutt durchsuchen"] = {
327867,
},
["Cork Blubberplopp"] = {
327873,
343534,
},
["Seuchenschnabel"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Ausbrechende Pein"] = {
327885,
1236962,
1236964,
1236965,
1236973,
},
["Crystal of Phantasms Cosmetics"] = {
327886,
},
["Kristall der Phantome"] = {
327887,
328133,
328171,
},
["NICHT VERWENDET"] = {
327888,
330020,
330061,
330074,
332167,
333908,
},
["Bwonsamdis Eifer"] = {
327893,
331547,
},
["Saronitschmettern"] = {
327897,
},
["Registrierung abgeschlossen"] = {
327898,
},
["Flüchtige Geister"] = {
327899,
340756,
340758,
},
["Dramatisches Posieren"] = {
327900,
},
["Flüchtigen Geist beschwören"] = {
327901,
},
["Fixate Cosmetics and Whisper"] = {
327903,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Mutwillige Zerstörung"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Ardenwaldsamen"] = {
327910,
342202,
347694,
347758,
347759,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Schattenschreckring"] = {
327920,
332039,
332074,
338978,
},
["Schattenschreckhalskette"] = {
327921,
332040,
332075,
338977,
},
["Mephiles umschlingen"] = {
327923,
},
["Bastionssamen"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Ascheghul"] = {
327936,
},
["Koloss auslaugen"] = {
327950,
327951,
},
["Sense"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Phiole voll kondensierter Anima"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Geläuterter Segen der Anmut"] = {
327974,
},
["Geläuterter Segen der Kraft"] = {
327975,
},
["Geläuterter Segen der Seelenstärke"] = {
327976,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Verbesserte Baumrinde"] = {
327993,
},
["Resonante Erhebung"] = {
327994,
},
["Unzusammenhängende Erinnerungen"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Mod Speed -20%"] = {
327998,
},
["Mod Speed 50%"] = {
327999,
},
["Sporen schleudern"] = {
328002,
342897,
},
["Müll tragen"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Bindender Pilz"] = {
328012,
329917,
340635,
340636,
340637,
340639,
},
["Fauliger Fungus"] = {
328013,
329918,
},
["Moorbrüten"] = {
328017,
},
["Blutlausansturm"] = {
328018,
},
["Seuchenbohren"] = {
328019,
329001,
329240,
},
["Seuchenbohrerbasis"] = {
328020,
},
["Verbessertes Mondfeuer"] = {
328023,
},
["Verbesserter Wildwuchs"] = {
328025,
},
["Carry Barrel, Blue Goo, Pour"] = {
328026,
},
["Carry Barrel, Blue Goo, With Kneeling"] = {
328027,
},
["Seuchensturz gefressen"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Anima verschießen"] = {
328034,
},
["Saronitbombardement"] = {
328038,
328039,
328040,
328043,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Kapseln im Wagen"] = {
328049,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Waffe kanalisieren"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Federfuror"] = {
328062,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Rüstung schnappen"] = {
328069,
},
["Schlingbiss"] = {
328072,
328084,
},
["Fahrzeug aufrechterhalten abbrechen"] = {
328073,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Fall der (Un)Würdigen"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Auslöschender Schuss"] = {
328080,
},
["Seelentodesexplosion"] = {
328092,
328822,
},
["Pestilenzblitz"] = {
328094,
432998,
},
["Fall der Unwürdigen"] = {
328096,
328098,
334015,
},
["Choofa"] = {
328097,
332649,
334756,
},
["Vergessener Schmiedehammer"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Fertige Runenklinge"] = {
328115,
},
["Reverse Cast Ride Seat 8"] = {
328121,
},
["Segen des Sommers"] = {
328123,
328620,
337438,
388007,
388009,
448227,
},
["Unsterblicher Stein"] = {
328124,
},
["Instabile Transformation"] = {
328125,
},
["Futter für die Flamme"] = {
328127,
328606,
329554,
329621,
329622,
329625,
329626,
329627,
329633,
330846,
330874,
330910,
333483,
335934,
336862,
342357,
350570,
350631,
350644,
391429,
391430,
},
["Kristall der Phantome zurückbringen"] = {
328134,
},
["Beeindruckender Einfluss"] = {
328136,
},
["Raid Rot Object Cosmetics"] = {
328157,
},
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Distanz aufrechterhalten"] = {
328165,
328168,
328182,
},
["Flag Flight Points"] = {
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Fungisturm"] = {
328176,
328177,
330422,
330423,
340480,
340481,
340492,
340633,
340634,
461446,
461447,
},
["Eisige Kälte"] = {
328179,
328181,
},
["Packende Infektion"] = {
328180,
},
["Outline State"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Unteroffizier Krashj"] = {
328191,
},
["Ausgehöhltes Fleddermaushorn"] = {
328192,
},
["Choofa abbrechen"] = {
328199,
},
["Drohende Präsenz"] = {
328203,
328205,
441181,
441201,
},
["Hammer des Bezwingers"] = {
328204,
335939,
375884,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["Klingensplittereis"] = {
328211,
328212,
},
["9.0 Ardenweald - Garden - Tutorial - Harvest Pod Kill Credit"] = {
328213,
},
["Schwarze Fanfare"] = {
328215,
328216,
328218,
328221,
328224,
},
["Dunkelschwingenrebellin"] = {
328220,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Wilde Geister"] = {
328231,
328757,
328837,
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos intro - Activate Bastion Gate - Credit"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Gräberwerkzeug"] = {
328241,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Zersplitternder Rubin"] = {
328254,
335540,
},
["Die Vergangenheit loslassen"] = {
328257,
328868,
328900,
},
["Immer voran"] = {
328258,
328925,
328926,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Fokussierendes Mantra"] = {
328261,
328738,
},
["Geläuterte Gewänder"] = {
328263,
},
["Band der Freundschaft"] = {
328265,
458791,
},
["Kampfmeditation"] = {
328266,
328908,
328913,
328917,
345861,
1243097,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Wildes Mal"] = {
328275,
},
["Segen der Jahreszeiten"] = {
328278,
329720,
329722,
388014,
388015,
388017,
395355,
440338,
},
["Segen des Winters"] = {
328281,
328506,
388011,
388012,
432602,
},
["Segen des Frühlings"] = {
328282,
388013,
},
["Flinkes Ausweichen"] = {
328286,
},
["Waffe segnen"] = {
328288,
328292,
328293,
},
["Gesegnete Waffe"] = {
328289,
328290,
},
["Kyrianische Monstrosität"] = {
328294,
},
["Große Besserung"] = {
328295,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Heilige Wiederherstellung"] = {
328301,
},
["Sepsis"] = {
328305,
328306,
337440,
347037,
385408,
394026,
440332,
1269128,
},
["Wurmloch A beschwören"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Wurmloch B beschwören"] = {
328312,
},
["Wurmlochteleport von A nach B"] = {
328313,
},
["Wurmlochteleport von B nach A"] = {
328315,
},
["Furorschlag"] = {
328318,
456278,
},
["Überladener Goliathkern"] = {
328321,
},
["Niederträchtiger Blitz"] = {
328322,
},
["Seelenflut"] = {
328323,
328377,
328378,
},
["Rekombobulierung"] = {
328324,
362730,
362732,
},
["Blutiger Wurfspeer"] = {
328325,
328351,
328392,
328393,
328396,
},
["Klammernde Spinne"] = {
328326,
},
["Kräftigende Anima"] = {
328328,
},
["Wand schrubben"] = {
328329,
},
["Dunkle Geheimnisse"] = {
328332,
328336,
},
["Schemen zur Arena teleportieren"] = {
328333,
},
["Versengender Auftritt"] = {
328337,
345775,
},
["Giftzahn rufen"] = {
328338,
328651,
},
["Ritualkreis"] = {
328346,
344211,
346453,
401445,
428052,
1259801,
},
["Sadistenchor"] = {
328348,
},
["Beschwören: Malmor"] = {
328349,
},
["Wächter aufrechterhalten: Malmor"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Beschwörung abgeschlossen"] = {
328355,
},
["Zeit zu gehen"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Giftdurchbohrer"] = {
328380,
328394,
328395,
334900,
},
["Geronnene Hülle"] = {
328383,
},
["Beschwörung intensiviert sich"] = {
328389,
},
["Entladene Anima"] = {
328398,
328399,
328404,
328406,
},
["Tarnlinge"] = {
328400,
328401,
328402,
},
["Tarnling"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Einhüllende Netze"] = {
328409,
328475,
},
["Kummervolle Bürde"] = {
328413,
},
["Wurmlochteleport von A nach B, Deckung"] = {
328422,
},
["Wurmlochteleport von B nach A, Deckung"] = {
328423,
},
["Sündenbehaftete Anima"] = {
328424,
328494,
},
["Runenklinge schmieden"] = {
328427,
},
["Mondbeerenschlag"] = {
328430,
},
["Beschwören: Furchtspinner"] = {
328433,
},
["Aura der Einschüchterung"] = {
328435,
},
["Dauerhafte Betäubung/Tod"] = {
328436,
},
["Dimensionenriss"] = {
328437,
328448,
328468,
328545,
342310,
362612,
362613,
362614,
362615,
362721,
364670,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Dauerhaft ertrunken/gehängt"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Anschwellendes Crescendo"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
328458,
334811,
336420,
351733,
},
["Ketten anheben"] = {
328456,
},
["Dauerhaft ertrunken/aufgespießt"] = {
328457,
334963,
334965,
343650,
343651,
},
["Dauerhaft aufgespießt/betäubt"] = {
328464,
},
["Himmlischer Sprung"] = {
328474,
328488,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Blick auf das Ziel"] = {
328477,
328479,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Kräftigende Dämpfe"] = {
328490,
},
["Feenduftkugel"] = {
328491,
328499,
},
["Großes Segenswort: Refugium"] = {
328492,
328493,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Gestohlene Erinnerungen"] = {
328504,
},
["Animaschmaus"] = {
328505,
},
["Segen des Dunkelsprechers"] = {
328507,
},
["Kriegsbemalung der Vorkai"] = {
328508,
},
["Schlummernetz"] = {
328511,
328513,
},
["Gormflüsterer"] = {
328515,
},
["Panzerwache beschwören"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
["Gnade der Archon"] = {
328521,
331963,
331965,
332422,
332463,
332645,
347460,
},
["Glühende Ansprache"] = {
328522,
},
["Sündenstein anbieten"] = {
328524,
},
["Göttlicher Aufstieg"] = {
328530,
329541,
329543,
387560,
},
["Schneidende Winde"] = {
328541,
389874,
391731,
397037,
433082,
433084,
433088,
433089,
433102,
433104,
433105,
433184,
433185,
433186,
435232,
435233,
435234,
435235,
435237,
435241,
435243,
435244,
435245,
435246,
435247,
435248,
435249,
435250,
435251,
435252,
435253,
435254,
1217407,
1217408,
1217409,
1217410,
1217411,
1217412,
1217413,
1248946,
},
["Schreckensgeschoss"] = {
328543,
328558,
341864,
},
["Nicht anvisierbar"] = {
328544,
},
["Statuenkollision"] = {
328551,
1237645,
},
["Kreuzfahrerin Renn beschwören"] = {
328552,
328554,
},
["Mueh'zalas Streitkräfte"] = {
328560,
328594,
333057,
},
["Ambush Phase"] = {
328561,
435506,
},
["Teleport: Die Burg des Meisters"] = {
328562,
},
["Teleport: Außenbereich von Sündensturz"] = {
328563,
},
["Ping Crusader Renn"] = {
328564,
328568,
},
["[DNT] Ping: Hidden Knives Complete"] = {
328565,
},
["Summon Quest Boss (DNT)"] = {
328569,
328570,
},
["Maw Explosion (DNT)"] = {
328571,
},
["Lodernde Woge"] = {
328573,
328574,
329509,
329515,
329518,
345215,
394775,
394785,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Schwelende Überreste"] = {
328578,
328579,
328600,
328658,
},
["Cleanup Area Triggers/Buffs"] = {
328581,
},
["Ruhm der Kyrianer"] = {
328582,
328587,
328588,
},
["Wichtkanalisierung"] = {
328589,
},
["Vorwärtstänzeln"] = {
328591,
333835,
343932,
344415,
},
["Rückwärtstänzeln"] = {
328592,
333836,
343933,
},
["Nach links gleiten"] = {
328595,
333837,
343931,
},
["Nach rechts schlenkern"] = {
328596,
333838,
343934,
},
["Macht wiederherstellen"] = {
328602,
},
["Endmorastentzug"] = {
328603,
},
["'Provost beschwören' erlernen"] = {
328604,
},
["Unvermeidlicher Konflikt"] = {
328605,
},
["Group Conversation: Ambush 3 Exit [DNT]"] = {
328608,
},
["Tribute Tracking Aura 02"] = {
328609,
},
["Conversation: Boss Spawn [DNT]"] = {
328611,
},
["Conversation: Boss Death [DNT]"] = {
328612,
},
["Sarah test"] = {
328613,
},
["Group Conversation: Ambush Boss Exit [DNT]"] = {
328617,
},
["Conversation: Speed Up [DNT]"] = {
328618,
},
["Ping: Start Boss [DNT]"] = {
328619,
},
["Theotar Diary: Blocker Aura [DNT]"] = {
328621,
},
["Segen des Herbstes"] = {
328622,
388010,
},
["Theotar Diary: Kind [DNT]"] = {
328623,
328676,
},
["Theotar Diary: Funny [DNT]"] = {
328624,
328677,
},
["Theotar Diary: Mean [DNT]"] = {
328625,
328675,
},
["Theotar Diary: Flirty [DNT]"] = {
328626,
328678,
},
["Theotar Diary: Serious [DNT]"] = {
328627,
328674,
},
["Theotar Diary: Read 01 [DNT]"] = {
328628,
},
["Theotar Diary: Read 02 [DNT]"] = {
328631,
},
["Theotar Diary: Read 03 [DNT]"] = {
328632,
},
["Theotar Diary: Read 04 [DNT]"] = {
328633,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["Trank gießen"] = {
328640,
328641,
},
["[DNT] Bors Death Ping"] = {
328642,
},
["[DNT] Bors Lich Ping"] = {
328643,
},
["[DNT] Becoming - To Lich or Not To Lich"] = {
328644,
},
["Adrestes beschwören"] = {
328647,
},
["Shandris Linger (DNT)"] = {
328649,
},
["Reset Interaction [DNT]"] = {
328650,
},
["[DNT] Yar Ping"] = {
328652,
},
["Brennende Fixierung"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Schwelendes Gefieder"] = {
328659,
329470,
341254,
},
["Sprudelnder Schleim"] = {
328660,
328661,
472679,
},
["Schleimbedeckt"] = {
328662,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Verbessertes Rollen"] = {
328669,
},
["Hastiges Provozieren"] = {
328670,
},
["Override Energy Bar Color + Energize (Orange)"] = {
328671,
},
["Theotar Diary: Clear All Writing Quests [DNT]"] = {
328672,
},
["9.0 Oribos intro - Activate Bastion Gate"] = {
328679,
},
["Tribute Tracking Aura 03"] = {
328681,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
328683,
357384,
},
["[DNT] Ping Steward 01"] = {
328694,
},
["[DNT] Ping Steward 02"] = {
328695,
},
["[DNT] Ping Steward 03"] = {
328696,
},
["[DNT] Ping Steward 04"] = {
328697,
},
["[DNT] Ping Steward 05"] = {
328698,
},
["[DNT] Ping Steward 06"] = {
328699,
},
["Klettern beginnen"] = {
328700,
},
["9.0 Maldraxxusbombe tragen"] = {
328701,
},
["Rankenleiter"] = {
328703,
328710,
},
["Schreiber"] = {
328706,
328707,
328709,
},
["Zerschmetterndes Blinzeln"] = {
328711,
328714,
328715,
328727,
328750,
},
["Play RTC: Audience with the Queen"] = {
328713,
328716,
},
["Kuppel des uralten Schattens"] = {
328718,
},
["Tödlicher Tanz"] = {
328725,
356608,
363736,
364438,
},
["Dunkler Lotus"] = {
328726,
328728,
328729,
328740,
},
["Straßenmedaillon"] = {
328730,
},
["Phönixglut"] = {
328731,
1264565,
},
["Luftritual"] = {
328734,
},
["Fragment des Strahlens"] = {
328735,
328737,
328753,
328754,
},
["Dunkelmond-Kartenset: Unbeugsamkeit"] = {
328741,
},
["Langsam nippen"] = {
328743,
},
["Play RTC: Soulbind with Nadjia"] = {
328744,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Abstoßendes Antlitz"] = {
328756,
},
["Energieniveau der Animaeichel"] = {
328765,
},
["Animaabsorption"] = {
328766,
328793,
},
["Verbesserte Überlebensinstinkte"] = {
328767,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Verschlingender Hinterhalt"] = {
328773,
},
["Fluch verstärken"] = {
328774,
},
["Seil halten"] = {
328775,
},
["Netzweberlied"] = {
328777,
328778,
328779,
328780,
328781,
328782,
},
["Edge of Annhiliation Cosmetic"] = {
328786,
349296,
},
["Seele tragen"] = {
328787,
330043,
},
["Seele werfen"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Weltzerbrechende Bewegungskraft"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Schneide der Vernichtung, erzwungene Bewegung"] = {
328801,
},
["Anima Acorn 01 Empty (DNT)"] = {
328802,
},
["[DNT] Teleport to Middle"] = {
328804,
},
["[DNT] Teleport to Bottom"] = {
328805,
},
["Anima Acorn 01 Full  (DNT)"] = {
328812,
},
["Anima Acorn 02 Empty (DNT)"] = {
328814,
},
["Anima Acorn 02 Full (DNT)"] = {
328816,
},
["Anima Acorn 03 Empty (DNT)"] = {
328817,
},
["Anima Acorn 03 Full (DNT)"] = {
328818,
},
["Anima Acorn 04 Empty (DNT)"] = {
328819,
},
["Anima Acorn 04 Full (DNT)"] = {
328820,
},
["Anima Acorn 05 Empty (DNT)"] = {
328821,
},
["Anima Acorn 05 Full (DNT)"] = {
328823,
},
["Anima Acorn Determiner (DNT)"] = {
328824,
},
["[DNT] Bolvar Stand"] = {
328827,
},
["Ping - Demoralized Soldier"] = {
328828,
328838,
328922,
},
["Acorn Filled (DNT)"] = {
328829,
},
["[DNT] Dummy Interact Aura"] = {
328830,
},
["Tanz des Schnitters"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Gebieterische Präsenz"] = {
328839,
330545,
330546,
355228,
355231,
1305007,
1305008,
},
["Steward Hold Broom (NOT SWEEPING ANIM)"] = {
328841,
},
["[DNT] Cancel Channel Anima (Ritual Bones)"] = {
328843,
},
["Sterbende Wut"] = {
328846,
},
["Pod Filled (DNT)"] = {
328849,
},
["[DNT] Cancel Revendreth Anima Beam"] = {
328850,
},
["[DNT] Anima Canister Ping"] = {
328851,
},
["In Eisen geschlagen"] = {
328852,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Schröpfender Biss"] = {
328857,
328887,
328912,
328914,
328915,
},
["Zayhad wecken"] = {
328862,
328881,
331633,
},
["Mondbeere abbrechen"] = {
328863,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Dunkle Geschosssalve"] = {
328869,
329401,
339911,
341390,
342160,
},
["Kriechende Sünden"] = {
328873,
328875,
328879,
328884,
},
["[DNT] Shard of Domination 02"] = {
328874,
359554,
},
["[DNT] Shard of Domination 03"] = {
328876,
359555,
},
["[DNT] Shard of Domination 04"] = {
328877,
359556,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Große Züchtigung"] = {
328885,
328889,
328890,
328894,
332871,
},
["Teleport: Kein Schlund"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["Eine goldene Perspektive"] = {
328891,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Remornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Aufkeimende Ambition"] = {
328902,
},
["Maldrazit zerstören"] = {
328905,
},
["Neidischer Schimmer"] = {
328906,
328981,
},
["[DEBUG] Teleport Downstairs"] = {
328907,
},
["Animiertes Schwert"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Blutverhüllung"] = {
328921,
340036,
343995,
},
["Faetransfusion"] = {
328923,
328928,
328930,
328933,
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Verwerfen"] = {
328931,
},
["Ihm nach"] = {
328932,
329099,
},
["Dunkle Magie beschwören"] = {
328938,
},
["Sprigganblume 02 beschwören"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["TEMP MAW RUN"] = {
328943,
},
["Animaeinschlag"] = {
328946,
328947,
},
["Bereich des Verfalls"] = {
328948,
328958,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["[DNT] Blood Loss"] = {
328961,
},
["Dünger"] = {
328965,
434586,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Weltenbrecherhammer zurückbringen"] = {
328972,
329775,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Animiertes Tempo"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["Eifrig"] = {
328983,
328987,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Ritual der Agonie"] = {
328985,
},
["Heftige Detonation"] = {
328986,
},
["Schreckenshund beschwören"] = {
328988,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Standing Portal Visual B"] = {
328990,
},
["Grounded Portal Visual B"] = {
328991,
},
["[DNT] Ping Chore 02"] = {
328992,
},
["[DNT] Ping Chore 03"] = {
328993,
},
["[DNT] Ping Chore 04"] = {
328995,
},
["[DNT] Ping Chore 05"] = {
328996,
},
["[DNT] Ping Chore 06"] = {
328997,
},
["Schatten sammeln abbrechen"] = {
328999,
},
["Echosonar"] = {
329002,
329005,
329362,
343022,
},
["Generalin Alver"] = {
329003,
333642,
},
["Signal zum Angriff geben"] = {
329006,
},
["Maestro"] = {
329009,
},
["Zum Rückzug rufen"] = {
329011,
},
["Stolze Sünden"] = {
329012,
},
["Stolze Lebensbegierde"] = {
329014,
},
["Stolze Manabegierde"] = {
329015,
},
["Besonders klebrige Spinnweben"] = {
329023,
},
["Quest Tracker Meatball"] = {
329025,
335483,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Begrenzter Heiligwiderstand"] = {
329028,
},
["Missile: Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329029,
},
["Periodic: Cast Missile (Flavor, Level Up) [DNT]"] = {
329030,
},
["Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329031,
},
["Kelch heben - Gräber"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Smaragdgrüner Schlummer"] = {
329042,
378424,
},
["Jetpack Cosmetic Jump"] = {
329043,
329050,
329051,
329052,
329053,
},
["Luxuriöse Feder"] = {
329049,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Schattenhafte Hasenpfote"] = {
329058,
},
["Schrumpfende Sporen"] = {
329059,
},
["Ausdauersporen"] = {
329060,
},
["Stärkende Sporen"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Beschwören: Mondbeere"] = {
329067,
},
["Water Walk Cosmetic"] = {
329068,
},
["Distance Check Aura"] = {
329069,
},
["Cancel Distance Check Aura"] = {
329070,
},
["Ping Fae to do Start Text (DNT)"] = {
329071,
},
["Ping Fae to do Leave Combat Text (DNT)"] = {
329072,
},
["Ping Fae to do Death Text (DNT)"] = {
329073,
},
["Hydra ausnehmen"] = {
329074,
329075,
},
["Credit - Nadjia is hiding [DNT]"] = {
329076,
},
["Update Zone Aura After 0.5 Sec (DNT)"] = {
329077,
345054,
},
["Nebliges Gebräu"] = {
329087,
},
["Saat der Ausrottung"] = {
329090,
},
["Beschwören: Verängstigter Sylvar"] = {
329091,
},
["Aufrechterhalten: Verängstigter Sylvar"] = {
329092,
},
["'Verängstigter Sylvar' abbrechen"] = {
329093,
},
["Beim Abbruch alles beenden"] = {
329094,
329403,
},
["Mittlerkurator, Kugel aufheben"] = {
329095,
},
["Spiegelteleport"] = {
329097,
329203,
329306,
329346,
329456,
332561,
336062,
338073,
338074,
},
["Broker Picked Up Orb Player Vehicle Record"] = {
329101,
},
["Schlachthorn"] = {
329102,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Telekinetischer Ansturm"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["[DNT] Kleia Vehicle"] = {
329114,
345564,
},
["[DNT] Kleia Vehicle Cancel"] = {
329115,
},
["[DNT] Mikanikos Vehicle"] = {
329117,
345565,
345570,
345571,
345724,
},
["[DNT] Mikanikos Vehicle Cancel"] = {
329118,
},
["Schatzbossplatzhalter"] = {
329119,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Teleport: Kelchdistrikt"] = {
329125,
},
["Blutsaugender Stich"] = {
329127,
},
["Portal zum Ardenwald"] = {
329128,
462480,
},
["Portal nach Revendreth"] = {
329130,
1251565,
},
["Portal nach Oribos"] = {
329132,
329135,
332557,
359412,
361238,
},
["[DNT] Bron Pet"] = {
329133,
},
["Saat der Ausrottung fallen lassen"] = {
329134,
},
["Kugelträgerverlangsamung"] = {
329137,
},
["[DNT] Start Encounter"] = {
329138,
329159,
329160,
343896,
343899,
343900,
343902,
343904,
343906,
343907,
343908,
343909,
343910,
},
["Ernteschlüssel"] = {
329140,
},
["Aufrechterhalten: Sprigganjagd"] = {
329141,
329148,
329150,
329152,
},
["Beschwören: Sprigganjagd"] = {
329143,
329149,
329153,
329154,
},
["Sprigganjagd abbrechen"] = {
329144,
},
["Seelengeschliffene Nieten"] = {
329146,
},
["Wächter beleben"] = {
329151,
},
["Deckung aufrechterhalten: Sprigganjagd"] = {
329155,
},
["Teleportdeckung"] = {
329157,
},
["Essenzregen"] = {
329162,
329164,
329166,
},
["Hydrodynamischer Beschleuniger"] = {
329169,
},
["Ich hatte Euch gewarnt..."] = {
329174,
},
["Spürt die Konsequenzen!"] = {
329175,
},
["Konsequenzen spüren"] = {
329176,
},
["Spinnchen!"] = {
329177,
},
["Splitter tragen"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Unheilvolle Resonanz"] = {
329204,
329205,
329206,
329221,
329231,
},
["Ungebundene Seelenstärke"] = {
329207,
},
["Gormling anlocken"] = {
329209,
},
["Gefräßige Schlachterklinge"] = {
329213,
329214,
},
["Schleimsprung"] = {
329215,
329216,
329217,
330026,
335128,
},
["Staff Orders Done [DNT]"] = {
329218,
},
["Ping Faun [DNT]"] = {
329219,
},
["Create Guest List Item [DNT]"] = {
329229,
},
["Credit - Elevator Used [DNT]"] = {
329230,
},
["Vorpalia befehligen"] = {
329235,
329236,
},
["Maske des reinen Schreckens"] = {
329237,
},
["Explosives Phantom"] = {
329241,
329242,
329281,
},
["Wurzel der Ausrottung"] = {
329243,
329769,
329770,
329773,
329832,
329982,
},
["Moonberry Ping Self"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Etagenportal"] = {
329265,
347653,
347656,
},
["Verformter Spiegel"] = {
329268,
335253,
},
["[DNT] Play Conversation"] = {
329269,
330878,
359479,
359785,
361129,
361325,
361861,
363802,
363930,
363931,
364054,
364055,
364057,
364067,
364071,
364081,
365077,
365078,
365280,
367957,
367958,
368006,
368705,
368711,
368753,
368827,
368886,
369122,
371661,
373695,
373696,
373718,
373848,
373849,
374072,
374434,
374838,
374970,
377627,
383322,
383449,
383456,
384107,
386234,
389109,
389110,
394380,
414329,
418406,
421347,
429209,
429210,
429212,
429213,
429218,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1239341,
1247300,
1247369,
1249264,
1250237,
1262046,
1279017,
1279055,
1279388,
1279389,
1279390,
1281315,
1287158,
1288556,
1288827,
1320857,
},
["[DNT] Credit: Shard 01"] = {
329270,
},
["[DNT] Credit: Shard 02"] = {
329271,
},
["[DNT] Credit: Shard 03"] = {
329272,
},
["[DNT] Credit: Shard 04"] = {
329273,
},
["Phantasmatische Detonation"] = {
329274,
},
["Kreischender Krug"] = {
329275,
329277,
329278,
347335,
},
["Credit - Other Books Found [DNT]"] = {
329279,
},
["[DNT] Event: Frozen Throne Phase Reset"] = {
329280,
},
["Revendreth Alpha Capper"] = {
329282,
},
["Umbralohrtrompete"] = {
329283,
},
["Credit - Book A (Divine) Found Credit  [DNT]"] = {
329285,
},
["Credit - Book B (Logic) Found Credit  [DNT]"] = {
329286,
},
["Credit - Book C (Varietals) Found Credit  [DNT]"] = {
329287,
},
["Musik der Bastion"] = {
329289,
344873,
344893,
344894,
344895,
344896,
344897,
344912,
},
["Kyrianische Harfe"] = {
329290,
},
["Kyrianische Instrumente: Gong der Güte"] = {
329291,
},
["Vorpalklingen"] = {
329292,
329297,
329311,
},
["Vorpalwunde"] = {
329293,
},
["Attrappe - nur friedlich"] = {
329294,
},
["Gefräßiges Miasma"] = {
329295,
329298,
329314,
330287,
330537,
330578,
330590,
332137,
332142,
332900,
339889,
1221190,
1221191,
},
["Schreckenszorn"] = {
329296,
},
["Reif des Pandämoniums"] = {
329300,
},
["Animasalve"] = {
329301,
329304,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Vorpalklingendeckung"] = {
329303,
},
["Nekrotischer Strahl"] = {
329308,
1318847,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Vorpalklinge"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Totstellen (Sitzen)"] = {
329320,
},
["Zerschmetterte Anima"] = {
329323,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["Grundlagen des Gräberbaus"] = {
329329,
},
["Anreichern"] = {
329331,
1281690,
},
["Zeternder Totenschädel"] = {
329335,
},
["Zorn des Kerkermeisters"] = {
329338,
329339,
347208,
1234582,
},
["Copy Item Visuals Example"] = {
329341,
},
["Finished Infusing (DNT)"] = {
329343,
},
["Credit: Speak with Korenth"] = {
329344,
},
["Signet der Gequälten Könige"] = {
329345,
335266,
347829,
382949,
382950,
},
["Harmonische Harfe"] = {
329348,
329354,
329472,
},
["Unbeugsame Phalanx"] = {
329352,
},
["No Drinking [DNT]"] = {
329355,
},
["Overburdened [DNT]"] = {
329359,
},
["Scoreboard [DNT]"] = {
329363,
},
["[INTERNAL, DNT] Blood Full"] = {
329371,
},
["[INTERNAL, DNT] Blood Empty"] = {
329372,
},
["Credit: Speak with Corl"] = {
329389,
},
["Credit: Speak with Corl 2"] = {
329390,
},
["Pirscherfalle"] = {
329392,
329393,
329394,
},
["Finsterste Geheimnisse"] = {
329396,
},
["Essenz binden"] = {
329397,
},
["Pandämonium"] = {
329398,
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Umbralentfesselung"] = {
329402,
},
["Schwarzer Regen"] = {
329404,
329407,
329409,
329410,
339905,
339906,
339907,
339908,
341353,
341460,
341478,
341479,
},
["Aufrechterhalten: Aufgebrachte Sylvar"] = {
329405,
},
["Beschwörung: Aufgebrachte Sylvar"] = {
329406,
},
["'Aufgebrachte Sylvar' abbrechen"] = {
329408,
},
["Cancel Phase Shift & Despawn"] = {
329412,
331832,
},
["Hervorbringen"] = {
329415,
},
["Todesernter"] = {
329416,
329417,
359117,
},
["Die verlorene Kunst der Spiegel"] = {
329427,
},
["Schuppen des Traumas"] = {
329428,
329429,
329457,
},
["Dunkelmond-Kartenset: Gier"] = {
329446,
},
["Gierige Lethargie"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Ogundimus Faust"] = {
329452,
329454,
},
["Theotars Teeservice"] = {
329473,
},
["Theotars Teetablett halten"] = {
329474,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Geschirr tragen"] = {
329477,
},
["Singende Steine des Kampfes"] = {
329482,
},
["Singende Steine der Tapferkeit"] = {
329483,
},
["Singende Steine der Einschüchterung"] = {
329484,
},
["Singende Steine des Mutes"] = {
329485,
},
["Singende Steine des Schreckens"] = {
329486,
},
["Paktfähigkeit des Ardenwalds"] = {
329487,
},
["Singende Steine der Zermürbung"] = {
329488,
},
["Singende Steine"] = {
329489,
},
["Schlummerholzband"] = {
329490,
329491,
329492,
},
["Katastrophale Windungen"] = {
329494,
329496,
},
["Lebensbarriere"] = {
329510,
},
["Abgetötete Erde"] = {
329534,
},
["Zufallseffekt"] = {
329535,
329546,
},
["Fauldornspross"] = {
329536,
329540,
329548,
},
["Essenz der Vorfahren"] = {
329537,
},
["Astralbollwerk"] = {
329538,
377933,
},
["Gesprungenes Reservoir"] = {
329539,
},
["Essenzüberlauf"] = {
329561,
},
["Reingelegt!"] = {
329562,
},
["Essenzborn beschwören"] = {
329565,
},
["Theotars Trinkspruchkelch"] = {
329568,
},
["Flammen des Kessels"] = {
329572,
378266,
},
["Phiole der beruhigenden Wasser"] = {
329573,
},
["Tsunamirelikt"] = {
329576,
329579,
330988,
},
["Flasche mit wirbelndem Mahlstrom"] = {
329580,
350121,
350122,
},
["Trinkspruchgast"] = {
329581,
},
["Fragment werfen"] = {
329582,
384279,
},
["Braufestbierbrezel herstellen"] = {
329583,
},
["Braufestbrezelschüssel"] = {
329585,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragmente der Obskurität"] = {
329588,
},
["Planare Dissonanz"] = {
329589,
},
["Elementarkern"] = {
329590,
329591,
329592,
},
["Braufestbierbrezel"] = {
329593,
},
["Tauschereignis 2 senden"] = {
329594,
},
["Lebensraubendes Seerosenblatt"] = {
329595,
329596,
330512,
},
["Sprengladung gezündet"] = {
329600,
},
["In Aufruhr"] = {
329610,
},
["Fungianische Kanalisierung"] = {
329611,
329818,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Entfesselte Flüchtigkeit"] = {
329618,
339552,
},
["Die Direktive des Kerkermeisters"] = {
329628,
},
["Fixate Ping Spell"] = {
329629,
},
["Dunkelschwingenassassine"] = {
329630,
330340,
330341,
330342,
},
["Transformation: Dunkelschwingenassassine"] = {
329631,
330343,
330344,
330345,
},
["Lichterfülltes Ei"] = {
329632,
},
["Partikel zusammenfügen"] = {
329634,
},
["Jägerkrallen"] = {
329635,
329642,
},
["Gehärtete Steingestalt"] = {
329636,
329808,
},
["Seelenschwächer"] = {
329645,
},
["Fahrzeug 1 benutzen"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Animaberührter Biss"] = {
329672,
},
["Kreischen aus dem Jenseits"] = {
329679,
},
["Ping - Soldier Talk"] = {
329683,
},
["Klagende Fratze"] = {
329689,
},
["Drakas Schlachthorn"] = {
329690,
350532,
350536,
350537,
350539,
350540,
350546,
355358,
},
["Gravimetrischer Störer"] = {
329692,
330742,
330744,
339672,
341765,
},
["Ausdauernder Geist"] = {
329693,
},
["GGO - FX Test Beam"] = {
329694,
},
["Crystal of Phantasms Cosmetic Missile"] = {
329695,
},
["Mit dem Chor beginnen"] = {
329697,
},
["Schwerer Rundumschlag"] = {
329698,
},
["[DNT] Ritual Gone Wrong Inclusion"] = {
329700,
},
["Schreckenskugel"] = {
329703,
329704,
329705,
},
["Kriechende Tentakel"] = {
329707,
329709,
329710,
},
["Blutroter Chor"] = {
329711,
329785,
329807,
329810,
344803,
344806,
344820,
},
["Schreckenskugelzielerfassung"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Versklavtes Konstrukt befreien"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Dunkelschwingenangreifer"] = {
329716,
342300,
342303,
342304,
},
["Transformation: Dunkelschwingenangreifer"] = {
329717,
342302,
342305,
342306,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Umgeleitete Anima"] = {
329724,
342802,
342814,
},
["Raureifblut"] = {
329726,
329728,
},
["Steinformen"] = {
329727,
},
["Unbesudelbare Wasser"] = {
329732,
329767,
},
["Ätzende Flüssigkeit"] = {
329737,
329756,
},
["Riss unterbrechen"] = {
329763,
},
["Teilweise Rekonstruktion"] = {
329766,
},
["Ketten der Verheerung"] = {
329768,
329771,
329772,
336735,
336736,
336737,
},
["Aszendentenphiole"] = {
329776,
330752,
},
["Phiole der Geduld"] = {
329777,
330749,
},
["Zugespitzter Mut"] = {
329778,
330511,
335171,
335172,
},
["Hallende Auszeichnung"] = {
329781,
330859,
},
["Verschlingerriss"] = {
329782,
356017,
356018,
356019,
356020,
},
["Läuterungsriten"] = {
329784,
330921,
330927,
},
["Straße der Prüfungen"] = {
329786,
330896,
},
["Peitsche des Todessehers"] = {
329789,
347646,
},
["Hysterischer Teleport"] = {
329790,
329871,
},
["Tapfere Stöße"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Jetpack ein"] = {
329792,
},
["Schlundratten auf Eis"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["Strang aus Zähnen und Krallen"] = {
329796,
},
["Verteidiger erschaffen"] = {
329797,
},
["Tiefenbebenstein"] = {
329798,
336739,
},
["Krautreif"] = {
329799,
},
["Stahlholzplatte"] = {
329800,
},
["Mondgeisteressenz"] = {
329802,
},
["Seuchengehärteter Balg"] = {
329803,
},
["Windströmung"] = {
329804,
},
["Schild der Geister"] = {
329805,
329806,
},
["Stachel des Eiswächters"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Affinitätssteine"] = {
329815,
334586,
334596,
334597,
334598,
},
["Flügel kosmetisch"] = {
329819,
},
["Reaktionsauslöser für Bastionsarena-PvP"] = {
329820,
},
["Todesglocke für Bastionsarena-PvP (nur Klang)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Armbrust animieren"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Saaten der Ausrottung"] = {
329834,
340787,
340788,
},
["Vernichtender Riss"] = {
329835,
332375,
},
["Anima Scoop"] = {
329837,
},
["Pflock"] = {
329842,
329881,
329882,
329884,
},
["Aufdeckungssicherheit"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Säckchen des Todessehers"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Überwältigende Depression"] = {
329867,
},
["Schattengrifftotem"] = {
329872,
329878,
331523,
331532,
331537,
},
["Arkaner Wirbelwind"] = {
329874,
},
["Kette lösen"] = {
329880,
},
["Geschwärzter Felsbrocken"] = {
329883,
329886,
},
["[DNT] Test"] = {
329891,
373355,
418250,
430110,
438001,
449362,
464459,
465327,
465876,
466293,
1223990,
1226309,
1230329,
1255782,
1264092,
1283963,
},
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
1300430,
1300447,
1302724,
1302725,
},
["Glimmr"] = {
329900,
},
["Transport nach Oribos"] = {
329911,
},
["Grow Cosmetic"] = {
329928,
329931,
330424,
},
["Transport zur Bastion"] = {
329932,
344960,
},
["Transport nach Maldraxxus"] = {
329935,
344961,
},
["Halsreif des Todessehers"] = {
329937,
329941,
},
["Transport zum Ardenwald"] = {
329942,
344962,
370341,
},
["Transport nach Revendreth"] = {
329945,
344963,
},
["Dimensionenriss, aktive Portale entfernen"] = {
329947,
},
["Transport zum Schlund"] = {
329948,
353627,
},
["Blut von Helden"] = {
329949,
329950,
},
["Trainiert"] = {
329954,
386578,
389616,
},
["Basaltgestalt abbrechen"] = {
329956,
},
["Granitgestalt abbrechen"] = {
329957,
},
["Petrusring"] = {
329959,
},
["Lycaras Handel"] = {
329960,
329961,
},
["Wütende Geister"] = {
329962,
1265958,
1265962,
1266022,
1266023,
1266027,
},
["Zügel des Todessehers"] = {
329963,
},
["Eid der Druiden"] = {
329968,
},
["Sylvatisches Amulett"] = {
329969,
},
["Orbitbrecher"] = {
329970,
383197,
1303480,
},
["[Internal, DNT] Cower Safety Infinite"] = {
329979,
},
["Client Scene Check (DNT)"] = {
329980,
},
["Movement Force Immunity Dummy"] = {
329981,
},
["Felsklaue"] = {
329985,
},
["Saroniterz"] = {
329988,
},
["Felshieb"] = {
329990,
},
["Tiefe Klarsicht"] = {
329991,
329992,
},
["Vorpalklingen, regelmäßiger Bosseffekt"] = {
329993,
},
["Lebende Gegner überprüfen"] = {
329995,
},
["+20 Ingenieurskunst der Schattenlande"] = {
329998,
},
["Ride Droman (DNT)"] = {
329999,
347085,
},
["Gräberdiener"] = {
330002,
330107,
330139,
330294,
330978,
},
["Hysterische List"] = {
330003,
},
["Schattenball"] = {
330004,
},
["Catch Player (DNT)"] = {
330007,
},
["Erfolgreicher Treffer"] = {
330009,
},
["Souls Small Placeholder"] = {
330015,
330017,
330018,
},
["Blocker Aura: Random Actions [DNT]"] = {
330028,
},
["Gorgoawehklage"] = {
330029,
330030,
341261,
347168,
},
["Silberschlüssel des Provosten"] = {
330032,
},
["Befehl: Massaker"] = {
330041,
330042,
},
["Kohlenpfannen der Seelenwache"] = {
330046,
},
["Ping Guests"] = {
330047,
},
["Cosmetic Hanging Chain"] = {
330050,
331278,
},
["Activate Brazier [DNT]"] = {
330051,
},
["Ride Stag (DNT)"] = {
330052,
330054,
332776,
},
["Ping Dredger [DNT]"] = {
330053,
},
["Schmetterschlag!"] = {
330055,
},
["Konzentrierte Seuche"] = {
330065,
330069,
330085,
330133,
},
["Okarina der Nebelruferin"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["[DNT] Hold Runeblade"] = {
330070,
},
["Waffenverfolger"] = {
330075,
},
["Unbändiger Wechselbalg"] = {
330080,
330131,
330729,
330730,
330733,
330734,
330747,
330748,
330761,
330762,
330764,
330765,
330768,
},
["Statue Tribute Tracking Aura 002 - Annaros"] = {
330083,
},
["Möchte bedient werden"] = {
330084,
},
["Braucht Essen"] = {
330086,
},
["Braucht ein Getränk"] = {
330087,
},
["Seuchensturz"] = {
330092,
1242616,
1271967,
1271974,
1271975,
1272116,
},
["Zufriedenheit verringern"] = {
330093,
},
["Zerschmettern erlauben"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Quelle der Pestilenz"] = {
330100,
330135,
},
["Charge (DNT)"] = {
330108,
330121,
},
["[DNT] Ping: Weapon Rack"] = {
330109,
},
["Transformation: Gräberdiener"] = {
330110,
},
["Essen servieren"] = {
330113,
470309,
470311,
},
["Haut Euch"] = {
330117,
},
["Linken Edelstein erhalten"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Getränke servieren"] = {
330123,
332818,
345368,
345370,
},
["Statue Tribute Tracking Aura"] = {
330124,
330732,
330930,
331020,
331025,
331394,
331397,
331424,
331682,
344036,
},
["Rechten Edelstein erhalten"] = {
330125,
},
["Linkes Auge"] = {
330127,
},
["Rechtes Auge"] = {
330128,
},
["Mondreiskuchen"] = {
330129,
},
["Arie der Nebelruferin"] = {
330132,
},
["Relikt der Vergangenheit I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Relikt der Vergangenheit II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Relikt der Vergangenheit III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Relikt der Vergangenheit IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Relikt der Vergangenheit V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Herz des Todessehers"] = {
330179,
330374,
},
["Call RTC: Move Into Combat Phase 2 [DNT]"] = {
330265,
},
["Kael'thas Prison: Beams [DNT]"] = {
330266,
344833,
344839,
},
["Call RTC: Move Into Combat Phase 2 - Credit [DNT]"] = {
330267,
},
["Call RTC: Move Out of Combat Phase 2 [DNT]"] = {
330268,
},
["Schlammratte"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Schlammratte bemerken"] = {
330273,
},
["Lycaras Schärpe"] = {
330274,
},
["Kill Credit: Kael'thas Released [DNT]"] = {
330277,
},
["Kael'thas Prison: Self [DNT]"] = {
330278,
},
["Souls Placeholder"] = {
330282,
},
["Starren des Verwüsters"] = {
330285,
330289,
},
["Beschworene Einheiten verschwinden lassen"] = {
330288,
},
["Unverwüstliche Macht"] = {
330292,
},
["Frostüberbleibsel"] = {
330296,
},
["Animadurchquerung"] = {
330297,
},
["[DNT] Delete Armor on Abandon"] = {
330300,
},
["[DNT] Ping - Thales"] = {
330302,
330310,
330311,
},
["Kneel + Bow"] = {
330303,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["Abgeprallt"] = {
330305,
330309,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Zersplitterte Erde"] = {
330316,
330317,
330318,
330319,
},
["Beeilt Euch!"] = {
330320,
},
["Unergründliches Quantengerät"] = {
330323,
330363,
330364,
330366,
330367,
330368,
330372,
330373,
330376,
330380,
347940,
347941,
348098,
},
["Reißender Windstoß"] = {
330324,
},
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Area Smoke [DNT]"] = {
330339,
},
["[DNT] Torture Soul"] = {
330358,
},
["[DNT] Attack Soul"] = {
330362,
330365,
330369,
},
["Seelen spüren"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Knüppel des Wächters"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Vampirisches Verschlingen"] = {
330390,
338358,
},
["Düstere Aura"] = {
330395,
330396,
},
["Hämorrhagischer Hieb"] = {
330400,
},
["Blendende Asche"] = {
330402,
},
["Wilde Explosion"] = {
330409,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Fleischreißerleine"] = {
330414,
},
["Verdammnispilzwachstum"] = {
330425,
},
["Flugtest"] = {
330431,
},
["Seele einfangen"] = {
330436,
},
["Waffenhand auflösen"] = {
330439,
},
["Schrei des Schweigens"] = {
330440,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
330450,
},
["Körperlicher Bodenriss"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330460,
330465,
},
["Toraura"] = {
330463,
339627,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Prophezeiung des Todes"] = {
330471,
330473,
330474,
330477,
},
["Gewundene Dornen"] = {
330475,
},
["Sprungansturm \"Rückstoß\""] = {
330476,
},
["Sofort tötendes Verschlingergeschoss"] = {
330486,
330488,
},
["Sofort tötende Zone"] = {
330489,
},
["Gargoylegriff"] = {
330491,
},
["[DNT] Death Plane P2"] = {
330498,
},
["[DNT] Ping: \"Draw Out the Darkness\" Started"] = {
330503,
},
["Kali - Test Enchant Weapons"] = {
330504,
},
["Korayn beschwören"] = {
330505,
330506,
330979,
},
["Verschlingerspucke"] = {
330510,
},
["Seele retten"] = {
330515,
330517,
331581,
331627,
341826,
342615,
363049,
363066,
},
["Erntehaken landen"] = {
330516,
},
["Bound Soul: Venthyr [DNT]"] = {
330519,
344827,
},
["Harvesting Hook Visual"] = {
330520,
},
["Soul Ritual: Soul to Well (Kael'thas) [DNT]"] = {
330522,
},
["Panzerplatten"] = {
330526,
357295,
},
["Fire Devourer Missile Cover"] = {
330527,
},
["Venthyr essen"] = {
330528,
},
["Kyrianischer Wurfspeer"] = {
330529,
330530,
342762,
},
["Beschwörung von Korayn abbrechen"] = {
330531,
},
["Gezackter Bolzen"] = {
330532,
},
["Steinstufe 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["Animaregulator platzieren"] = {
330548,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Maldraxxuskyrianerschild tragen"] = {
330550,
},
["Mojo des Spruchwirkers"] = {
330551,
330556,
330558,
330560,
},
["Lauscher auf!"] = {
330552,
330554,
},
["Frostiger Splitter"] = {
330553,
},
["Soul Ritual: Manifestation to Soul (Kael'thas) [DNT]"] = {
330557,
},
["Kou"] = {
330564,
},
["Koa"] = {
330567,
},
["Spinalpunktion"] = {
330568,
330582,
330587,
},
["Todesblitzriss"] = {
330569,
330571,
330574,
347854,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Kill Credit - Gurney"] = {
330572,
},
["Geschenk des Waldes"] = {
330573,
},
["Von Hipokos verfolgt"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Geschulte Augen"] = {
330577,
},
["Feuerjongleur"] = {
330579,
330584,
},
["Blutgebunden"] = {
330580,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
330591,
},
["Ping - Kua and Kou"] = {
330585,
},
["GGO - Test Spell - Aura"] = {
330588,
},
["River Soul Random Bark"] = {
330589,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Todesgottmaske"] = {
330596,
},
["Todesorkan"] = {
330597,
330605,
330606,
342939,
342941,
342949,
347858,
360707,
360708,
360709,
},
["Grauenvolles Toxin"] = {
330604,
330969,
440372,
452119,
},
["533L3N-F4LL3!"] = {
330607,
},
["Schwarze Geißel"] = {
330611,
},
["Hand der Zerstörung"] = {
330613,
330622,
330625,
330627,
330649,
333932,
337854,
337855,
337857,
361786,
361787,
361788,
361789,
361791,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Keine Bahre"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Vile Eruption Front Precast"] = {
330626,
},
["Riesen beschwören"] = {
330628,
330629,
330645,
},
["Gravitationsdynamo"] = {
330630,
350234,
},
["Jägerschlag"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Orischwimmer"] = {
330634,
},
["Both Ends Rear Precast"] = {
330637,
},
["Verlockender Käse"] = {
330638,
},
["Teleportierende Wurzeln"] = {
330639,
330644,
},
["Giftiger Stoß"] = {
330640,
330641,
330642,
330643,
1288662,
},
["Süßliche Säfte"] = {
330646,
},
["Konvokation der Trauer"] = {
330648,
330650,
330686,
330861,
330862,
330863,
330864,
330869,
330870,
330872,
344850,
},
["Cosmetic - Combat Wound Loop - Breakable"] = {
330651,
},
["Flasche mit Fusel"] = {
330652,
},
["Dornenumhang"] = {
330653,
330656,
},
["Schriften von Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Zweig von Lycara"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Sonderbares Dornendickicht"] = {
330670,
},
["Schaffernzünder"] = {
330671,
330674,
},
["Blutverschmierte Zähne"] = {
330672,
330673,
},
["Schafdetonation"] = {
330675,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Fire Venthyr Missile Cover"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Cosmetic Venthyr Missile"] = {
330692,
},
["Zersetzende Seuche"] = {
330700,
},
["Wachsende Furcht"] = {
330701,
330704,
330727,
},
["Verwesender Schmutz"] = {
330703,
},
["Ping Wracked Scout"] = {
330707,
},
["Transmogrifikationsillusion erlernen"] = {
330714,
},
["Eat Venthyr Cover"] = {
330715,
},
["Speer stehlen"] = {
330717,
},
["9.0 Maw - Outdoor - Impossible Burden - Passenger - Aura"] = {
330728,
},
["Make Key Active [DNT]"] = {
330735,
},
["Test Swim Animation"] = {
330738,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Animationsersatz"] = {
330756,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Unsterblichkeit"] = {
330770,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Lichphylakterium"] = {
330772,
330782,
330952,
},
["Innerer Aufruhr"] = {
330776,
330777,
330778,
330779,
330799,
330879,
348411,
},
["Schleimiger Kadaver"] = {
330785,
330786,
340702,
341022,
},
["Luftangriffe"] = {
330793,
330795,
330808,
330811,
330813,
},
["Ensemble: Stoffrüstung des gefürchteten Aspiranten"] = {
330794,
330798,
},
["[DNT] Mawsworn Lance Visual"] = {
330796,
},
["Cosmetic Channel Behavior"] = {
330797,
},
["[DNT] Kyrian Assault"] = {
330800,
334181,
335067,
},
["Ensemble: Lederrüstung des gefürchteten Aspiranten"] = {
330801,
330802,
},
["Ensemble: Kettenrüstung des gefürchteten Aspiranten"] = {
330803,
330805,
},
["Ensemble: Plattenrüstung des gefürchteten Aspiranten"] = {
330806,
330807,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Seele binden"] = {
330810,
},
["Geisterschritt"] = {
330814,
330816,
330817,
330895,
1238129,
1294059,
1294101,
1294123,
},
["Teleport: Vergessene Kammer"] = {
330818,
},
["Teleport: Verhüllte Zuflucht"] = {
330819,
},
["Animaregulator: Gegner beschwören"] = {
330820,
330834,
},
["Ensemble: Plattenrüstung des düsteren Aspiranten"] = {
330823,
330824,
},
["Ensemble: Kettenrüstung des düsteren Aspiranten"] = {
330825,
330826,
},
["Ensemble: Lederrüstung des düsteren Aspiranten"] = {
330827,
330828,
},
["Ensemble: Stoffrüstung des düsteren Aspiranten"] = {
330829,
330830,
},
["Skoldus beschwören"] = {
330832,
},
["Kyrianische Anmut"] = {
330833,
},
["Ensemble: Plattenrüstung des berüchtigten Aspiranten"] = {
330835,
330836,
},
["Ensemble: Kettenrüstung des berüchtigten Aspiranten"] = {
330837,
330838,
},
["Ensemble: Lederrüstung des berüchtigten Aspiranten"] = {
330839,
330840,
},
["Ensemble: Stoffrüstung des berüchtigten Aspiranten"] = {
330841,
330842,
},
["Eingang beschwören"] = {
330844,
},
["Überladene Leitungen"] = {
330847,
330849,
},
["Falsche Tanzschritte"] = {
330848,
347218,
347219,
},
["Schleichende Eiskälte"] = {
330855,
330858,
330860,
330888,
},
["Tricks der Wilden Jagd"] = {
330856,
},
["Summon Fly-Out Bat"] = {
330857,
},
["Dungeon verlassen"] = {
330865,
330866,
345721,
345723,
},
["Nekrotische Blitzsalve"] = {
330868,
},
["Geisterfrost"] = {
330875,
},
["Remornia P3 Transition"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Ekphoras' Erscheinen"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Abbild von Kaal beschwören"] = {
330892,
},
["Durchdringendes Verschwimmen vortäuschen"] = {
330893,
},
["Nach oben teleportieren"] = {
330902,
343197,
},
["Rottholzskarabäus"] = {
330904,
330906,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Trunk des Mitternachtsfeuers"] = {
330915,
330916,
},
["Tötungsnachrichten an Lufteinheiten senden"] = {
330917,
},
["Schläger beschwören"] = {
330918,
},
["Wütende Maske"] = {
330919,
333790,
342869,
342870,
342871,
},
["Verderbter Magieschlag"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
},
["Seelenbewahrer aktivieren"] = {
330929,
},
["Ensemble: Plattenrüstung des verderbten Gladiators"] = {
330932,
},
["Ensemble: Kettenrüstung des verderbten Gladiators"] = {
330933,
},
["Ensemble: Lederrüstung des verderbten Gladiators"] = {
330934,
},
["Ensemble: Stoffrüstung des verderbten Gladiators"] = {
330935,
},
["Finstere Reflexion"] = {
330939,
332909,
333979,
339178,
366166,
},
["Hemmender Schlag"] = {
330940,
},
["Eisiger Riss"] = {
330953,
330954,
330956,
341854,
},
["Seelenfrostsplitter"] = {
330958,
},
["Großartige Tanzschritte"] = {
330960,
},
["Tanzende Narren"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Kader des Kastellans"] = {
330965,
346788,
346795,
346796,
},
["Vom Sockel springen"] = {
330974,
},
["Sprungpilz"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
1268773,
},
["Schwebsporen"] = {
330976,
336326,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Stolz läutern"] = {
330980,
},
["Theater of Pain Abom Small RP Jump Charge"] = {
330981,
},
["Set Myskia Taplist"] = {
330983,
},
["Wildsamenträger"] = {
330984,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Sanfte Phase"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Geborgenen Prätor beschwören"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
},
["PHA7-YNX"] = {
330997,
331007,
},
["Zur Tanzfläche zurückkehren"] = {
331004,
},
["Eklig klebrig"] = {
331008,
331123,
331125,
},
["Pockensturm"] = {
331011,
},
["Counterspell (DNT)"] = {
331013,
331059,
332136,
332143,
},
["Beulenpocken"] = {
331016,
},
["Manifestierter Schrecken"] = {
331017,
331018,
331019,
340759,
},
["Lady Inerva Dunkelader"] = {
331022,
},
["Sünder anlocken"] = {
331023,
331391,
},
["Geborgener Prätor"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
},
["Visual"] = {
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371101,
371291,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
436657,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1286823,
1291361,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Missile: Summon Treasure Chest [DNT]"] = {
331037,
},
["Summon Treasure Chest [DNT]"] = {
331038,
},
["Anim Replacement - Walk over Run"] = {
331039,
},
["Read Floating Necromancy Book [DNT]"] = {
331040,
341438,
356368,
},
["Alle Bücher zerstören"] = {
331041,
},
["Emote: Fauchen"] = {
331043,
},
["Just Act Natural: Quest Abandon [DNT]"] = {
331049,
},
["Hide Missiles (DNT)"] = {
331050,
},
["Anima Dispersion (DNT)"] = {
331051,
},
["Mark of Humility: WMO Exit [DNT]"] = {
331055,
},
["You Go First: WMO Exit [DNT]"] = {
331056,
},
["Heart Destroy (DNT)"] = {
331057,
},
["Mark of Knowledge: WMO Exit [DNT]"] = {
331060,
},
["Cancel Personal Phase Trigger"] = {
331062,
},
["Gefiederexplosion"] = {
331066,
},
["Glibber werfen"] = {
331067,
331068,
331069,
331245,
331246,
331248,
331270,
331271,
331274,
331292,
331293,
331305,
331481,
340313,
340314,
340315,
},
["Schüler"] = {
331070,
331071,
331073,
331074,
331075,
331076,
331077,
331078,
331079,
331080,
331081,
331082,
331086,
331087,
331088,
331089,
331090,
331091,
331092,
331093,
331094,
331095,
331096,
331097,
},
["[DNT] Ping - Sharrex and Malkrex"] = {
331100,
},
["Klingenmeister Mevix beschwören"] = {
331101,
},
["Secutor Mevix beschwören"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
},
["Seelenverschmolzenes Konstrukt"] = {
331105,
331106,
331107,
331208,
332280,
},
["Schleimiger Überzug"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Test Swim Animation 02"] = {
331109,
},
["Seelennetz abbrechen"] = {
331112,
},
["Essenz des Ardenwalds"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Cosmetic - Drink Breakable (Venthyr Chalice) VISUAL BROKEN DO NOT USE"] = {
331115,
},
["Hold Chalice(Simple) - Venthyr [DNT]"] = {
331116,
},
["Bericht aus Klingenhügel"] = {
331118,
},
["Bericht der Blockade von Dranosh'ar"] = {
331121,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Super eklig klebrig"] = {
331126,
331127,
},
["Rankentrick"] = {
331132,
331142,
331723,
},
["Mod Scale 180%"] = {
331136,
},
["Barrieren niederreißen"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Hat einen Boggart getötet"] = {
331147,
},
["Qual: Auge von Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Qual: Fragmentierende Kräfte"] = {
331149,
331175,
331176,
331219,
},
["Wurzelbombe"] = {
331150,
331257,
},
["Qual: Atem des Kaltherzens"] = {
331151,
},
["Kaskadierende Vergeltung"] = {
331152,
331157,
331234,
},
["Qual: Mort'regars Echos"] = {
331153,
},
["Qual: Macht der Oberen Ebenen"] = {
331154,
},
["Dunkle Stärke"] = {
331155,
331156,
419664,
},
["Traumatische Macht"] = {
331160,
},
["Große blaue Faust"] = {
331161,
331163,
339391,
339392,
},
["Cancel Boggart Aura"] = {
331164,
},
["Kill Credit: Collector Location"] = {
331167,
},
["Kill Credit: Old Gate Location"] = {
331168,
},
["Consumption Prefight Visual"] = {
331169,
},
["Bericht der Fernwacht"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Durchschlagendes Zielfernrohr"] = {
331183,
342707,
},
["Knochenhaken"] = {
331185,
},
["Tarnung durchschauen"] = {
331189,
424301,
},
["Glamour"] = {
331191,
333755,
},
["Ängstliche Ratte"] = {
331194,
331195,
331196,
},
["Seelenschmiedeglut"] = {
331197,
331269,
336745,
336746,
352748,
352755,
352767,
354557,
358540,
},
["|CFF34ccebSchmuddelig|R"] = {
331198,
332259,
},
["|CFF34ccebSauber|R"] = {
331199,
332260,
},
["|CFFdb453dSicher|R"] = {
331200,
332261,
},
["|CFFdb453dGefährlich|R"] = {
331201,
332262,
},
["|CFF1b8729Bescheiden|R"] = {
331202,
332263,
},
["|CFF1b8729Dekadent|R"] = {
331203,
332264,
},
["|CFFfbdd52Entspannt|R"] = {
331204,
332266,
},
["|CFFfbdd52Aufregend|R"] = {
331205,
332267,
},
["|CFFfb95ffLeger|R"] = {
331206,
332268,
},
["|CFFfb95ffFörmlich|R"] = {
331207,
332269,
},
["Rücksichtsloser Sturmangriff"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
1217303,
},
["Geteilter Schmerz"] = {
331217,
},
["Adjust World State: Timer (JDA)"] = {
331221,
},
["Dämonische Entschlossenheit"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Fehlfunktion..."] = {
331239,
331244,
331247,
331250,
331326,
469575,
},
["Tiefe Verbindung"] = {
331249,
331251,
342079,
},
["Zauberauswahl für Echos des Gemetzels"] = {
331252,
},
["Kleias Perspektive"] = {
331259,
},
["[DNT] Spell Override"] = {
331260,
},
["First Totem Conversation"] = {
331261,
},
["Second Totem Conversation"] = {
331262,
},
["Steinscheusalsucher"] = {
331263,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Animaleuchtfeuer"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Nathanos' Finale"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Unverwüstlicher Schutz"] = {
331275,
},
["Jump Back Point 01"] = {
331276,
},
["Jump Back Point 02"] = {
331277,
},
["Test Script (DNT)"] = {
331280,
331327,
426143,
},
["Berstender Teer"] = {
331287,
},
["Seelenbrunnenextraktion"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Feder der Verschmähten"] = {
331296,
331297,
},
["Stygischer Vorschlaghammer"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Zerstörerischer Einschlag"] = {
331314,
332969,
},
["Wilder Schlaghagel"] = {
331316,
331319,
331320,
},
["Korayn ist in Bewegung"] = {
331317,
},
["'Korayn ist in Bewegung' abbrechen"] = {
331318,
},
["Oribos Teleport to Bastion TEMP"] = {
331323,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos Teleport to Revendreth TEMP"] = {
331328,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos Teleport to Ardenweald TEMP"] = {
331330,
333645,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Todesspeichel"] = {
331332,
331333,
331336,
},
["Oribos Teleport to Maldraxxus TEMP"] = {
331334,
},
["Oribos - Portal Between Floors - Maldraxxus - TEMP"] = {
331335,
},
["Versteinerte Tiernahrung"] = {
331338,
331339,
331350,
},
["Seuchenhieb"] = {
331340,
},
["Gefangene Seele erschaffen"] = {
331342,
},
["Freigiebige Seelen"] = {
331345,
},
["Unaufhaltsame Raserei"] = {
331347,
},
["Eingeschlossene Seele erschaffen"] = {
331348,
},
["Botschafterreserve"] = {
331354,
},
["Credit: Deliver Message"] = {
331364,
},
["Siegel von Skoldus"] = {
331367,
331368,
},
["Seelenstahlsprungfeder"] = {
331370,
331430,
},
["Revitalisierender Geist"] = {
331375,
},
["Spektralblitzsalve"] = {
331377,
},
["Kyrestia die Erstgeborene"] = {
331378,
},
["Schmieren"] = {
331379,
458422,
},
["Sauberkeitsstufe"] = {
331380,
336477,
},
["Ausgerutscht"] = {
331381,
391295,
},
["Gefahrenstufe"] = {
331382,
},
["Dekadenzstufe"] = {
331383,
},
["Aufregungsstufe"] = {
331384,
},
["Förmlichkeitsstufe"] = {
331385,
336486,
},
["Mönchsbonus"] = {
331386,
},
["Federn der hundert Schwärme"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Instabiler Kondensator"] = {
331396,
331398,
},
["Ausweichender Mantel"] = {
331401,
},
["Klein Eddie"] = {
331403,
331427,
331437,
331438,
},
["Konstruktverkleidung"] = {
331404,
331630,
},
["[DNT] Ping Aspirant"] = {
331405,
337454,
},
["[DNT] Ice Figure"] = {
331406,
331436,
331659,
},
["Blood and Glory Player Test"] = {
331408,
},
["GGO - Test Breath - Channel"] = {
331410,
},
["Kosmetisches Fleisch"] = {
331411,
},
["Mitgefühl, Klinge der Demut"] = {
331413,
331423,
331707,
334831,
},
["Bombe bauen"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Beobachter der sicheren Zone"] = {
331425,
},
["Technik des stürmischen Tigers"] = {
331426,
},
["Pralle Knospe"] = {
331428,
333748,
},
["Klein Eddie treten"] = {
331429,
331435,
},
["Stürmische Tigerschläge"] = {
331431,
},
["Geschmolzene Stygia sammeln"] = {
331434,
},
["Verstärkte Beinschienen"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Erhabene Dynastie"] = {
331442,
331446,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Klein Eddie rufen"] = {
331444,
},
["Leuchtende Runenklinge"] = {
331445,
331795,
},
["Dämonische Tendenz"] = {
331447,
},
["Rune beanspruchen"] = {
331450,
331567,
},
["Todespartikel erschaffen"] = {
331451,
},
["Standing Stone Hint Conversation"] = {
331452,
},
["Maze Door Hint Conversation"] = {
331453,
},
["Maze Mistake Hint Conversation"] = {
331454,
},
["Verstärkender Spiegel"] = {
331455,
331461,
},
["Animabehälter zerstören"] = {
331456,
},
["Zeitfenster für Tanzschritt"] = {
331458,
343903,
},
["Geschmolzene Stygia erschaffen"] = {
331459,
331468,
331867,
},
["Beschlagener Kristall"] = {
331463,
331464,
},
["Maze Mistake Taunt Conversation 1"] = {
331469,
},
["Maze Mistake Taunt Conversation 2"] = {
331470,
},
["Maze Mistake Taunt Conversation 3"] = {
331471,
},
["Maze Correct Answer Conversation 1"] = {
331473,
},
["Maze Correct Answer Conversation 2"] = {
331474,
},
["Maze Correct Answer Conversation 3"] = {
331475,
},
["Tasche mit Schlundrattenaugen"] = {
331476,
331477,
},
["Seltsamer Atem"] = {
331478,
},
["Dapper Defacing"] = {
331480,
331683,
},
["Move Guests [DNT]"] = {
331486,
331487,
331488,
331489,
331490,
331491,
331662,
},
["Tapferer Sturmangriff"] = {
331494,
331495,
331496,
331498,
},
["Zeichen der Klarsicht"] = {
331499,
331500,
331501,
331551,
331553,
},
["Devos"] = {
331505,
},
["Geisterwiege entfernen"] = {
331509,
},
["Technik der 36 Druckpunkte"] = {
331511,
},
["Schattenboxtreter"] = {
331512,
387638,
392982,
},
["Purzelnder Rollstein"] = {
331514,
},
["Seelenbewahrer verstärken"] = {
331516,
331571,
},
["Ruf der Reiter"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Freistellung"] = {
331527,
345811,
},
["Zersetzende Dosierung"] = {
331528,
331535,
331536,
},
["Mehr als verdienter Tritt"] = {
331529,
},
["Giftklinge"] = {
331530,
412235,
412240,
451758,
1239775,
1297620,
},
["Überladener Kanister"] = {
331538,
331540,
331541,
331544,
},
["[DNT] Rage Gain"] = {
331542,
353705,
359025,
},
["EXPLOSION!"] = {
331543,
},
["Käfigschlüssel"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Animakonstrukt"] = {
331549,
},
["[DNT] Channel on Collector"] = {
331568,
},
["[DNT] Event: Heroes"] = {
331570,
},
["Mist Caller Defeat Conversation"] = {
331572,
},
["Unerhörte Schuld"] = {
331573,
},
["Nebel auflösen"] = {
331574,
331578,
},
["Agent des Chaos"] = {
331576,
331866,
338836,
},
["Ausgezeichnete Beinarbeit"] = {
331577,
331868,
346035,
},
["Freunde in niederen Gefilden"] = {
331579,
},
["Akribische Vorbereitung"] = {
331580,
},
["Vertraut missliche Lagen"] = {
331582,
},
["Unerschrockener Duellant"] = {
331584,
382904,
384305,
},
["Animakonzentration"] = {
331585,
339522,
339525,
339527,
},
["Abenteuerlustig"] = {
331586,
331939,
375402,
394931,
},
["[DNT] Event: Souls"] = {
331587,
},
["Seelen ansengen"] = {
331592,
331604,
},
["Larve zerstampfen"] = {
331594,
},
["Final Closing RP Conversation"] = {
331599,
},
["Intro Tredova Conversation"] = {
331600,
},
["Squish Aura"] = {
331601,
},
["Banner der Unterdrückung"] = {
331603,
331606,
331613,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Schmiedefilter"] = {
331609,
332328,
333882,
333940,
},
["Geladener Zusatz"] = {
331610,
332336,
},
["Seelenstahlklammern"] = {
331611,
332505,
332506,
332507,
},
["Funkelnder Strömungskugelkern"] = {
331612,
332423,
},
["Trefferplan"] = {
331620,
331622,
383696,
},
["Gieriger Hunger"] = {
331624,
363737,
444947,
445017,
445263,
445264,
445265,
445270,
},
["Kaputter überspringender Zauber"] = {
331628,
},
["Brennende Larven"] = {
331629,
331631,
331632,
},
["Dunkler Vortrag"] = {
331634,
331636,
331637,
331638,
331639,
334741,
334742,
334743,
334824,
347425,
},
["Kommentar"] = {
331640,
},
["Konstellationskarte"] = {
331641,
},
["Todesberührtes Gebräu"] = {
331647,
331649,
},
["Rollende Chiwellen"] = {
331650,
331652,
347703,
},
["Verstärkte Proben"] = {
331654,
},
["Streich der Eleganz"] = {
331655,
},
["Korb tragen (Drust) und knien"] = {
331658,
},
["Schlechtes Karma"] = {
331660,
},
["Gestohlenes Wissen"] = {
331661,
331664,
331666,
331678,
364900,
},
["Rollende Tiger"] = {
331663,
331665,
},
["Tiger- und Kranichfiguren"] = {
331667,
346004,
},
["Tigerstil"] = {
331672,
443575,
},
["Kranichstil"] = {
331673,
443572,
446260,
446264,
},
["Seelengeschmiedeten Kern zerstören"] = {
331674,
331732,
},
["Verstärkung sammeln"] = {
331675,
331701,
1259635,
},
["Fatale fliegende Guillotine"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Verbleibende Verschmähte beseitigen"] = {
331685,
},
["Aufrechterhalten: Federleicht"] = {
331686,
},
["Beschwören: Federleicht"] = {
331687,
},
["Area Trigger Test"] = {
331691,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["[DNT] Summon Draven Lift"] = {
331700,
},
["Scharlachrotes Zeichen"] = {
331702,
331704,
331705,
331706,
331708,
},
["[DNT] Trigger Draven"] = {
331703,
},
["[DNT] Summon Life Burden"] = {
331709,
},
["Summon Niya  + Vehicle (DNT)"] = {
331710,
},
["Summon Cradle (DNT)"] = {
331711,
},
["[DNT] Channel Start Conversation + Cooldown Aura"] = {
331712,
},
["[DNT] Charge Blade"] = {
331713,
331716,
331744,
331746,
},
["Ping Featherlight [DNT]"] = {
331714,
},
["Cancel Maintain Featherlight"] = {
331715,
},
["Unterbrechender Schuss"] = {
331717,
331719,
},
["Unausweichlich (Spott zurücksetzen)"] = {
331722,
},
["Widerstandsfähiges Gefieder"] = {
331725,
337697,
338019,
},
["Regenerierende Materialien"] = {
331726,
332744,
332766,
},
["Catacomb Dungeon - General Draven Comments on Boss 01 Death"] = {
331727,
},
["PvP Mechanic Pet Saver Aura"] = {
331728,
},
["Summon Spriggan (DNT)"] = {
331729,
331733,
331734,
331750,
331751,
331752,
331753,
},
["Auf Verräter schießen"] = {
331730,
},
["Kill Credit: Sinstone Fragment"] = {
331731,
},
["Check Player Distance (DNT)"] = {
331735,
331755,
331757,
331758,
331761,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["Die große Enthüllung"] = {
331737,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Angst"] = {
331741,
1213134,
1261911,
},
["Aufbäumendes Toben"] = {
331743,
331745,
},
["Rückwärtstritt"] = {
331747,
331748,
331749,
},
["Glaubensprüfung"] = {
331754,
331843,
342932,
342945,
},
["Kill Credit: Catalyst Chosen"] = {
331756,
},
["[DNT] Transform + Override Name"] = {
331759,
},
["Puriangabe"] = {
331760,
},
["Nekrotischer Schild"] = {
331762,
339291,
347064,
1280264,
},
["Fesseln der Wächterin"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Schlüssel erstellen"] = {
331769,
341952,
},
["Anima Diverter Quest Flagging"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Linken Prätor reiten"] = {
331774,
},
["Rechten Prätor reiten"] = {
331775,
},
["Spielercharakter kommt bei Boss an"] = {
331777,
},
["Mitleidiger Angriff"] = {
331778,
331779,
331781,
},
["Fledderflügel reiten"] = {
331780,
},
["Konvokation des Verlusts"] = {
331782,
331783,
331784,
331785,
331786,
331787,
331788,
331789,
331790,
331791,
345001,
},
["Tür aufschließen"] = {
331794,
331798,
},
["Ansturm des Scharfrichters"] = {
331796,
331799,
331802,
},
["Konvokation des Schmerzes"] = {
331800,
331801,
331803,
331804,
331805,
331806,
331807,
331808,
331809,
331810,
345000,
},
["Leuchtende Explosion"] = {
331812,
},
["Göttlicher Ansturm"] = {
331813,
331814,
331815,
331817,
},
["Der Prinz kommt"] = {
331816,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Wirbelndes Sturmjuwel"] = {
331823,
331825,
},
["Rattamari"] = {
331826,
331828,
331829,
},
["Draven verfolgen"] = {
331827,
},
["Mit Füßen getreten"] = {
331830,
331831,
},
["Gleichgewicht des Ochsen"] = {
331834,
331835,
},
["Trägt eine Spore"] = {
331837,
},
["Spore werfen"] = {
331838,
},
["Korb fallen lassen"] = {
331839,
},
["Anima fokussieren"] = {
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
343749,
343750,
343751,
344366,
},
["Strahlende Explosion"] = {
331845,
},
["W4U"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
},
["Besänftigendes Lied"] = {
331852,
331904,
331905,
345812,
346013,
},
["Erstes Spielzeug gefunden"] = {
331857,
},
["Zweites Spielzeug gefunden"] = {
331858,
},
["Drittes Spielzeug gefunden"] = {
331859,
},
["Viertes Spielzeug gefunden"] = {
331860,
},
["Fünftes Spielzeug gefunden"] = {
331861,
},
["Sechstes Spielzeug gefunden"] = {
331862,
},
["Weiter Mantel"] = {
331865,
},
["Insigne der Nachtfae"] = {
331869,
},
["Berührung der Seuche"] = {
331871,
331874,
},
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["Horrorlandschaft"] = {
331895,
331925,
},
["[DNT] Outside Gate"] = {
331908,
},
["[DNT] Inside Gate"] = {
331912,
},
["[DNT] Trigger Conversation: Speak to Kleia 02"] = {
331914,
},
["[DNT] Trigger Conversation: Speak to Kleia 03"] = {
331915,
},
["Todeshaken"] = {
331916,
331917,
350557,
},
["Foliant der Schwertkunst"] = {
331921,
},
["Adjust World State: Bonus Score (JDA)"] = {
331924,
},
["Kill Credit: Might"] = {
331928,
},
["Kill Credit: Renewal"] = {
331929,
},
["Kill Credit: Power"] = {
331930,
},
["Supervirus"] = {
331931,
331959,
334974,
390283,
1242078,
1282554,
},
["Widersacher"] = {
331934,
},
["Sündenamalgam"] = {
331936,
331938,
331940,
331941,
331943,
331944,
331945,
331946,
331947,
331948,
331949,
331950,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332122,
332123,
},
["Kampfeuphorie"] = {
331937,
338838,
},
["Hoch hinauswollen"] = {
331960,
332265,
},
["Zorn von Aliothe"] = {
331961,
331964,
},
["Wunsch"] = {
331972,
},
["DNT WIP"] = {
331973,
},
["Seelenvoller Heiltrank"] = {
331974,
},
["Seelenvoller Manatrank"] = {
331978,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Entkräftende Verletzung"] = {
331982,
},
["Ping 20 (DNT)"] = {
331983,
},
["Gallspucker"] = {
331984,
331995,
},
["Reflection of Guilt Cosmetic Missile"] = {
331985,
},
["Ketten der Unterdrückung"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
359809,
359811,
362631,
434691,
434710,
434712,
440310,
},
["[DNT] Ping Kleia 01"] = {
331987,
},
["[INTERNAL, DNT] Rage Full"] = {
331988,
},
["Theater of Pain Arena Boss Defeated Conversation"] = {
331990,
},
["[INTERNAL, DNT] Rage Empty"] = {
331991,
},
["Splitterbombardement"] = {
331992,
332150,
336231,
340051,
},
["Raubgut"] = {
331994,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Monströses Gemisch"] = {
332001,
332004,
},
["Phantasma verschlingen"] = {
332002,
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Klagelied der Nebelruferin"] = {
332077,
},
["Marsch der Nebelruferin"] = {
332078,
},
["Ballade der Nebelruferin"] = {
332079,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Zersetzende Galle"] = {
332082,
},
["Selbstreinigungszyklus"] = {
332084,
},
["Heiliges Blocken"] = {
332121,
},
["Kriechender Verfall"] = {
332125,
},
["Horrorscape - TESTING"] = {
332131,
332132,
},
["Bröselnder Sündenstein"] = {
332134,
},
["Theater of Pain Warlord Boss Approach Conversation"] = {
332135,
},
["Theater of Pain Abom Boss Approach Conversation"] = {
332141,
},
["First Soulweb Conversation"] = {
332144,
},
["Second Soulweb Conversation"] = {
332146,
},
["Third Soulweb Conversation"] = {
332147,
},
["Play Sequenced Conversation"] = {
332148,
335811,
},
["Begegnungsbeginn"] = {
332151,
},
["Begegnung gescheitert"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Aufdrehen"] = {
332156,
332157,
332170,
},
["Zusätzliche Ausführungsstränge"] = {
332158,
},
["Hunger nach Phantasma"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Hungerstein"] = {
332163,
348768,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Animakatalysator"] = {
332173,
332174,
},
["Mordretha Cosmetic Spawn"] = {
332175,
},
["Credit: Speak with Korenth + Dance [DNT]"] = {
332176,
},
["[DNT] Death Plane P1"] = {
332178,
399503,
399506,
399508,
440442,
463732,
},
["Schleuderansturm"] = {
332180,
332254,
332289,
332293,
332399,
332442,
},
["Massenverschlingen"] = {
332181,
332273,
332292,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Struktureller Kollaps"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Blutbefleckter Dolch"] = {
332185,
332192,
},
["Quakender Beutel"] = {
332186,
332611,
},
["Spielercharaktertod"] = {
332187,
332188,
332189,
332193,
},
["Ausrüstung der Insel des Verbannten"] = {
332194,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Einstürzendes Fundament"] = {
332197,
332241,
},
["Phobische Pheromone"] = {
332199,
335177,
},
["Kristall der endlosen Versetzung"] = {
332200,
},
["Rauchender Splitter der Teleportation"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Gesang und Tanz"] = {
332204,
},
["Phiole unreinen Blutes"] = {
332206,
332207,
},
["Cancel All Conversations"] = {
332208,
347754,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Stolzierender Talkreischer"] = {
332210,
332218,
},
["Rostige Gargonkette"] = {
332211,
},
["Okkulter Emitter"] = {
332212,
},
["Glitzernde Gesichtscreme"] = {
332214,
},
["Ring Credit"] = {
332215,
345618,
},
["Abbrechen: alles"] = {
332221,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Z'rali entfernen"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
},
["Hinter Bluthack teleportieren"] = {
332230,
},
["Luftoffensive"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Ätherisches Öl"] = {
332232,
332234,
},
["Quietsch!"] = {
332235,
},
["Schlickgriff"] = {
332236,
},
["Sylvar beschwören"] = {
332240,
335579,
},
["Schattenblattrunenhirsch"] = {
332243,
},
["Runenhirsch des Erweckers"] = {
332244,
},
["Winterbornrunenhirsch"] = {
332245,
},
["Verzauberter Schattenblattrunenhirsch"] = {
332246,
},
["Verzauberter Runenhirsch des Erweckers"] = {
332247,
},
["Verzauberter Winterbornrunenhirsch"] = {
332248,
},
["Schimmernebelläufer"] = {
332252,
},
["Dämmerflatterardenmotte"] = {
332256,
},
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["Sprungauslöser"] = {
332270,
},
["Schwäche einschätzen"] = {
332272,
},
["Zum Schlund teleportieren"] = {
332274,
},
["|CFFfbdd52Bonuszufriedenheit|R"] = {
332276,
},
["|CFF34ccebBonuszeit|R"] = {
332277,
},
["Brutspinnweben"] = {
332282,
},
["[DNT] Ping - THales"] = {
332283,
},
["[DNT] Maw Portal"] = {
332284,
},
["Possession (DNT)"] = {
332285,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Verschlungene Essenz"] = {
332291,
1245842,
1245844,
1255546,
1262534,
1280655,
},
["Hungernde Schläge"] = {
332294,
332296,
},
["Wachsender Hunger"] = {
332295,
1229674,
},
["Fallen Tree - Heart - Normal Phase"] = {
332298,
},
["Fallen Tree - Heart - Phase Aura"] = {
332302,
},
["Cancel Fallen Tree - Heart - Phase Aura"] = {
332303,
},
["Himmelsschreitergleiter"] = {
332308,
342503,
},
["Segen des Sonnenreiters"] = {
332309,
},
["Sengende Nähe"] = {
332311,
341599,
341600,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Brutassassinen"] = {
332313,
333439,
333440,
333441,
},
["Todespartikel einsammeln"] = {
332315,
},
["Knochenernter"] = {
332316,
},
["Zerstörerisches Stampfen"] = {
332318,
332358,
332845,
347761,
},
["Knochenernte"] = {
332320,
332337,
332346,
},
["Kill Credit: Barrier"] = {
332322,
},
["In Between LightParam (Oribos to Bastion)"] = {
332323,
},
["Thralls Qual sehen"] = {
332324,
},
["Ping Sylvar"] = {
332325,
332555,
344065,
},
["Hingebungsvolles Opfer"] = {
332329,
332699,
},
["Stolzieren"] = {
332338,
332339,
},
["Paarungsruf"] = {
332341,
},
["[DNT] Speed Boost"] = {
332342,
421752,
425145,
1217502,
1241902,
1241903,
},
["Die Wilde Jagd"] = {
332344,
332345,
},
["Stabbed (DNT)"] = {
332347,
},
["Avoidance Visual"] = {
332352,
},
["Valeshrieker 10% credit [DNT]"] = {
332353,
},
["Donnernde Kakophonie"] = {
332354,
},
["CH03: Don't Need Teleporter POI Marker"] = {
332355,
},
["Valeshrieker 20% credit [DNT]"] = {
332356,
},
["Abandon Quest [DNT]"] = {
332359,
344094,
383030,
429497,
450010,
459172,
1219221,
},
["Boss Emote: Twig Snap! [DNT]"] = {
332363,
},
["Bird Tells player to cancel bird vehicle [DNT]"] = {
332364,
},
["Atem des uralten Drachen"] = {
332365,
332366,
332531,
332773,
},
["Geisterhafter Eisdrache"] = {
332367,
},
["Misty Forest Screen FX"] = {
332368,
},
["Verstohlenheitszielerfassung"] = {
332369,
},
["Verstohlenheitsschaden"] = {
332370,
},
["Mojo entziehen"] = {
332371,
},
["Anima aufspüren"] = {
332377,
332383,
332392,
346205,
},
["Rückstoßeffekt außerhalb der Arenagrenzen"] = {
332378,
345665,
},
["Fähigkeitsausruf: Heimtückische Brut"] = {
332380,
332381,
332382,
},
["Fähigkeitsausruf: Seuchenschmettern"] = {
332384,
332385,
332386,
},
["Fähigkeitsausruf: Schleimsprung"] = {
332389,
332391,
332395,
},
["Animakugel"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Schleiernetz"] = {
332397,
},
["Zerschmetterter Panzerhandschuh"] = {
332398,
},
["Seelenfresser des sündigen Gladiators"] = {
332400,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Entweihte Gebetsperlen"] = {
332407,
},
["Geflügeltes Medaillon"] = {
332409,
},
["Intro Walkway Out of Bounds Knockback"] = {
332411,
},
["Flüchtige Animadetonation"] = {
332412,
},
["[DNT] Sundancer Interact Cover"] = {
332418,
},
["[DNT] Ping Sundancer: One Aura"] = {
332419,
},
["[DNT] Ping Sundancer: Both Auras"] = {
332420,
},
["[DNT] Ping Sundancer: No Auras"] = {
332421,
},
["Eifriger Austausch"] = {
332427,
},
["Rodeo"] = {
332428,
355917,
355918,
355940,
},
["Fokussierte Vernichtung"] = {
332430,
348757,
},
["Mondbeerenflügel"] = {
332434,
},
["In Between LightParam (Bastion to Oribos)"] = {
332438,
},
["Bröckelndes Fundament"] = {
332443,
332444,
345987,
345988,
},
["In Between LightParam (Oribos to Revendreth)"] = {
332445,
},
["In Between LightParam (Revendreth to Oribos)"] = {
332447,
},
["Grab Ara'lon (DNT)"] = {
332454,
},
["Kriegsgezüchteter Tauralus"] = {
332455,
},
["Seuchenfäulnistauralus"] = {
332456,
},
["Knochenhuftauralus"] = {
332457,
},
["Auserwählter Tauralus"] = {
332460,
},
["Echo von Dresaelus"] = {
332461,
348957,
},
["Gepanzerter kriegsgezüchteter Tauralus"] = {
332462,
},
["Gepanzerter Seuchenfäulnistauralus"] = {
332464,
},
["Gepanzerter Knochenhuftauralus"] = {
332466,
},
["Gepanzerter auserwählter Tauralus"] = {
332467,
},
["Fegende Schlitzer"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Verseuchte Energie"] = {
332474,
},
["Oribosteleport nach Orgrimmar"] = {
332475,
1282337,
},
["Ping Theotar"] = {
332476,
},
["Pustelrückenbluthauer"] = {
332478,
},
["Blutstachel"] = {
332480,
},
["Wolkenhüpfer"] = {
332481,
338298,
},
["Schädeleber des Knochenspalters"] = {
332482,
},
["Blutrünstiger Bluthauer"] = {
332484,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Oribosteleport nach Sturmwind"] = {
332487,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Die Wilde Jagd rufen"] = {
332492,
337361,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Animahunger"] = {
332497,
},
["Anima aufzehren"] = {
332498,
},
["Kalibrieren..."] = {
332509,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["Brons Aufruf zum Handeln"] = {
332514,
333950,
333961,
334048,
358136,
359384,
},
["[DNT] Success State Aura"] = {
332515,
},
["Zenturionenanimarüstung"] = {
332516,
},
["Revier des Todes"] = {
332517,
332523,
335180,
348761,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Großer Wolkenhüpfer"] = {
332522,
338301,
},
["Artefakte ernten"] = {
332524,
},
["Animakanone"] = {
332525,
356100,
},
["Vitalisierender Blitz"] = {
332526,
},
["Maintain: Featherlight [DNT]"] = {
332527,
},
["Summon: Featherlight [DNT]"] = {
332528,
},
["Cancel: Featherlight [DNT]"] = {
332529,
},
["Frosch einsacken"] = {
332530,
},
["Grenzenlose Gegenwehr"] = {
332532,
},
["Seelengeschmiedetes Räuchergefäß"] = {
332534,
332536,
},
["Seelenberührte Zügel"] = {
332539,
},
["Uralte Urkunde der Ordnung"] = {
332540,
},
["Strahlende Essenz"] = {
332541,
},
["Seelenstahlhaspe"] = {
332542,
},
["Entropische Lache"] = {
332543,
350242,
},
["Ring der Befreiung"] = {
332545,
},
["Animiertes Arsenal"] = {
332546,
332547,
},
["Nekromantische Galle"] = {
332548,
},
["Boss-Emote für PvP-Mechanik"] = {
332549,
},
["Seelenberührung"] = {
332550,
},
["Fallender Schutt"] = {
332551,
332552,
332572,
332660,
332679,
341103,
341190,
341192,
341193,
347766,
347767,
347768,
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Absteigen und Interaktionen aktualisieren"] = {
332556,
},
["Agonie zufügen"] = {
332560,
},
["Sündensteine"] = {
332563,
},
["Patrol [DNT]"] = {
332564,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Festsetzender Speer"] = {
332568,
332569,
},
["Lichroben"] = {
332573,
},
["Manipulierte Truhe"] = {
332575,
332577,
437334,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Knochenwachstumssaft"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Unstillbare Klinge"] = {
332584,
377637,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Stygisches Ritual"] = {
332591,
353760,
},
["Theorie der Gerechtigkeit"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Ardenmottenverwandlung"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Verjüngende Brise"] = {
332599,
},
["Exterminator"] = {
332603,
332609,
},
["Credit Trigger Visual"] = {
332604,
},
["Durchbohrende Einsicht"] = {
332610,
},
["Allergenwolke"] = {
332613,
},
["Pestilenzwoge"] = {
332614,
332615,
332616,
332617,
348159,
},
["Zersplitternder Schmerz"] = {
332619,
332620,
332621,
332626,
333223,
339148,
},
["Tödlicher Tribut"] = {
332627,
},
["Pirscherschlinge"] = {
332628,
},
["Todesstoß mit einer Hand"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Ride Meat Hook Pet Saver"] = {
332633,
},
["Auf Fleischerhaken fahren"] = {
332634,
},
["Fleischerhaken verlassen"] = {
332637,
},
["Abandon Meat Hook Jump Charge"] = {
332638,
},
["Fleischerhakenlicht"] = {
332641,
},
["Traumstaub"] = {
332642,
417860,
418336,
425311,
},
["Massenversuchung"] = {
332643,
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Zauber aus Frostfeuer"] = {
332651,
},
["Zauber aus Frost"] = {
332652,
332653,
},
["Zauber aus Flammen"] = {
332654,
332655,
},
["Schimärenspeichel"] = {
332657,
332658,
332659,
338933,
},
["Zielerfassung von Glutexplosion aufheben"] = {
332663,
},
["Abandon Meat Hook Cancel Pet Saver"] = {
332667,
},
["Ruhmreicher Kampf"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Annäherung: Boss"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Zerschmetternde Eruption"] = {
332683,
332963,
332989,
359856,
359868,
359869,
364138,
},
["Bürde der Bußfertigkeit"] = {
332686,
},
["Augenbinde des gefallenen Kameraden"] = {
332691,
},
["Dunkle Auferstehung"] = {
332697,
332830,
333031,
1252852,
},
["Trap Armed [DNT]"] = {
332702,
},
["Rune Trap [DNT]"] = {
332704,
332709,
332711,
339383,
339384,
},
["[DNT] Absorb Power"] = {
332713,
332730,
},
["Bewegungskraft"] = {
332716,
},
["Schlitzen der Verschmähten"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Unheilvolle Explosion"] = {
332720,
332727,
332729,
332745,
332750,
},
["Top Barrier Visual"] = {
332721,
345060,
},
["Barriere treffen"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Schwächender Schmutz"] = {
332731,
},
["Scheusale beschwören"] = {
332732,
},
["Rachsucht schüren"] = {
332733,
332738,
332741,
332765,
},
["Schattensichellinse"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Überlegene Taktik"] = {
332753,
332922,
332926,
},
["Unverwüstlicher Körper"] = {
332755,
},
["Expeditionsleiter"] = {
332756,
332862,
},
["Kaal Stone Phase End Conversation"] = {
332757,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Cosmetic Can't Heal Kael'thas Shader"] = {
332760,
},
["Dezimierende Eruption"] = {
332761,
332763,
332774,
},
["Leerengeätzter Talisman"] = {
332762,
332764,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Arkane Harmonie"] = {
332769,
332777,
384455,
1244328,
},
["Großreinemachen"] = {
332770,
342989,
342990,
343578,
},
["Abgefüllter Schatten"] = {
332775,
332784,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Initialteleport"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Kuchen servieren"] = {
332783,
},
["Beweis der Reinheit"] = {
332785,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Zielsicherer Ansturm"] = {
332788,
},
["Durstig"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Fatale Finesse"] = {
332793,
332794,
332795,
332796,
332797,
},
["Flamme des Blutes"] = {
332799,
332802,
},
["Pendragons Visier"] = {
332800,
332801,
},
["Hammer des wahren Richturteils"] = {
332803,
},
["Urteil: Würdig"] = {
332805,
377746,
},
["Abzeichen des Wahnsinnigen Paragons"] = {
332806,
},
["Kaltherzfeder"] = {
332807,
333107,
},
["Pendragons zerschmetterte Aegis"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["Macht Platz!"] = {
332820,
},
["Eilige Lieferung"] = {
332821,
},
["Aura des Raums der Markgräfin"] = {
332823,
},
["Unreinheiten absorbieren"] = {
332824,
},
["Verjüngung der Wilden Jagd"] = {
332825,
},
["Skrupellose Schläge"] = {
332833,
332835,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflexion: Verheeren"] = {
332849,
333210,
},
["Resonieren"] = {
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
351340,
},
["Schleimhappen beschwören"] = {
332854,
332858,
339212,
339220,
},
["In Bluthacks Arena"] = {
332859,
},
["Schattensichelschutz"] = {
332861,
},
["Geerntet"] = {
332867,
343187,
},
["Falltürriss"] = {
332868,
332875,
332878,
332893,
},
["Leuchtendes Artefakt"] = {
332874,
},
["Gedankenergreifung"] = {
332877,
},
["Säckchen Seelenstaub"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Schreckliche Fledderschwinge"] = {
332882,
},
["Zielerfassung von 'Große Züchtigung' zurücksetzen"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Rauchender Aschehaufen"] = {
332887,
332896,
},
["Zorn des Ernters"] = {
332888,
332890,
332891,
},
["Erschöpftes Seelengefäß"] = {
332897,
},
["Spiegel"] = {
332898,
420179,
},
["Close [DNT]"] = {
332901,
},
["Bollwerkkreischer"] = {
332903,
},
["Fledderschwinge des Ernters"] = {
332904,
},
["Flieger des Endmorasts"] = {
332905,
},
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Verdorrtes Wurzelbündel"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Conversation: Draven Approaches"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Animalanze"] = {
332918,
332980,
332988,
},
["Gargon der Inquisition"] = {
332923,
},
["Blutverschmiertes Schüreisen"] = {
332924,
},
["Sündensturzgargon"] = {
332927,
},
["Sturmladung"] = {
332928,
332929,
332934,
384187,
384265,
384267,
},
["Gruftgargon"] = {
332932,
},
["Doing Ritual (DNT)"] = {
332933,
},
["Center Barrier Visual"] = {
332935,
},
["Victory Trigger Visual"] = {
332938,
},
["Mal des Heiligen Hammers"] = {
332939,
332940,
},
["Teleport abschließen"] = {
332945,
},
["Explosiver Pilz"] = {
332946,
},
["Pendragons Brosche"] = {
332947,
332948,
},
["Kampfgargon der Begierde"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Markkiefers Biss"] = {
332955,
},
["Leichenschocker"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Leichenschock"] = {
332960,
332983,
},
["Innerhalb der Grenzen"] = {
332961,
},
["Reiter, zum Angriff!"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Zerschmetternde Splitter"] = {
332965,
},
["Falltürriss, keine Aktionen"] = {
332970,
},
["Ping Ara'lon"] = {
332973,
},
["Hat einen Drust getötet"] = {
332974,
},
["[DNT] Marileth Flashback RP"] = {
332975,
},
["[DNT] Miso Flashback RP"] = {
332976,
},
["[DNT] Set World State: Boss 1"] = {
332977,
},
["[DNT] Icecrown Teleporter Visual"] = {
332978,
},
["Fesselnder Speer"] = {
332981,
332985,
332990,
337770,
338336,
},
["Lähmende Seuche"] = {
332984,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Auflösender Staub"] = {
332993,
},
["Nightmares (DNT)"] = {
332996,
332999,
},
["[DNT] Teleport: Icecrown Lower"] = {
332997,
},
["Summon: Attacker [DNT]"] = {
332998,
},
["Aspiranten auflösen"] = {
333001,
},
["Vulgäres Brandmal"] = {
333002,
},
["Fraktionsflagge"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Schlafgift"] = {
333009,
},
["Wildes Gift"] = {
333010,
409651,
},
["Rune des Klingenwächters"] = {
333011,
333192,
333240,
},
["Gift freisetzen"] = {
333015,
},
["Stradamas Aura"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Grabsteinkampfgargon"] = {
333021,
},
["Jainas Gefangennahme"] = {
333022,
},
["Kampfgargon Silessa"] = {
333023,
},
["Götze der verlorenen Seelen"] = {
333024,
},
["Treuer Fresser"] = {
333027,
},
["Verfluchte Handwickel"] = {
333029,
333037,
},
["Fiebernde Zauberformel"] = {
333030,
333049,
383810,
383811,
},
["Heilende Sporen"] = {
333032,
1246010,
1256523,
},
["Glasauge der Perfektion"] = {
333038,
},
["Unverwüstliche Fesseln"] = {
333041,
},
["Eingedämmte endlose Explosion"] = {
333042,
356259,
364938,
},
["Animakanister halten"] = {
333044,
},
["Beweis der Demut"] = {
333045,
},
["Falltürriss, sicheres Fallen"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Xandrias Griff"] = {
333059,
333062,
333065,
333092,
},
["Beweis des Mutes"] = {
333063,
},
["Kriegerbossleiche teleportieren"] = {
333064,
},
["Runenjäger"] = {
333067,
},
["Beweis der Weisheit"] = {
333068,
},
["Loyalitätsbeweis"] = {
333070,
334070,
},
["Kaltherzangriff"] = {
333071,
333072,
333088,
},
["Hexenmeisterbossleiche teleportieren"] = {
333073,
},
["Magierbossleiche teleportieren"] = {
333075,
},
["Fesselnde Aura"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Runenwaffenverzauberung"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lanze der Dunkelheit"] = {
333090,
333091,
},
["Instabiler Eindämmungskristall"] = {
333093,
},
["Medaillonzeremonie"] = {
333094,
333205,
333749,
334384,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Abendrot und Morgenrot"] = {
333121,
337746,
385125,
409436,
409439,
409441,
},
["Segen des Abends"] = {
333123,
337757,
385126,
443482,
458879,
470592,
1241945,
},
["Seuchenstein"] = {
333124,
},
["Käfigszene"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Trap Door RP  Necromancer Cosmetics"] = {
333138,
},
["Spielercharaktere zum Zentrum teleportieren"] = {
333139,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Ping Dreamweaver (DNT)"] = {
333142,
},
["Fungus: Quest Complete [DNT]"] = {
333143,
},
["Essenz herstellen"] = {
333144,
333147,
333149,
},
["Zielerfassung von 'Schnelle Stöße' zurücksetzen"] = {
333150,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Dreamweaver Convo (DNT)"] = {
333152,
345388,
},
["Dreamweaver Ping (DNT)"] = {
333154,
},
["Arena Floor Client Scene"] = {
333156,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Geschmolzener Himmelssturz"] = {
333167,
333170,
333182,
},
["Prüfung der Reinheit"] = {
333168,
},
["Instabiler Überzug"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Lichtparameter: Lobby"] = {
333183,
},
["Faeschleier"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Testaura"] = {
333187,
423784,
},
["Oberflächenaura + Zähler"] = {
333193,
},
["Cancel Interface Aura + Timer"] = {
333194,
},
["[DNT] Jump"] = {
333197,
448075,
1215853,
1219646,
1220491,
1287597,
1300804,
1313137,
1313760,
1313964,
1314191,
1319274,
},
["[DNT] Set World State: Win Encounter"] = {
333198,
},
["Nekrotische Aufruhr"] = {
333199,
333216,
1306112,
1306114,
1306115,
1306117,
1306205,
},
["[DNT] Leave Encounter"] = {
333200,
347051,
347052,
347057,
},
["Forge Permission Slip [DNT]"] = {
333202,
},
["Sengpilz"] = {
333203,
333204,
},
["[DNT] POI Condition"] = {
333208,
},
["Fußpolster des Herolds"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Erinnerungen konfrontieren"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Trank schleudern"] = {
333213,
},
["Amulett der Seelenstärke"] = {
333220,
333226,
337260,
},
["Unreinheiten läutern"] = {
333224,
},
["Unvergängliche Wut"] = {
333227,
355297,
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Tiefenechodreizack"] = {
333230,
336818,
337204,
345409,
},
["Sengender Tod"] = {
333231,
333292,
},
["Fesseln aktivieren"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Hornansturm"] = {
333234,
333235,
342589,
342590,
},
["Emotionelle Rückstände"] = {
333239,
},
["Rasender Tobsuchtsanfall"] = {
333241,
333242,
449339,
},
["Häscher"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Aszendentenbeschuss"] = {
333244,
333307,
333318,
361276,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Windreiter beschwören"] = {
333254,
398238,
403029,
},
["Aggro [DNT]"] = {
333257,
},
["Maldraxxische Wurfaxt"] = {
333259,
333260,
333272,
333273,
},
["Bauplan lernen"] = {
333263,
333378,
333380,
333383,
335616,
335623,
},
["Handwerk: Tiefenechodreizack"] = {
333265,
},
["Handwerk: Amulett der Seelenstärke"] = {
333266,
},
["Smoke [DNT]"] = {
333267,
414632,
1292091,
1303985,
},
["Smoke (Ground) [DNT]"] = {
333268,
},
["Interact (Send Event) - House Briarbane [DNT]"] = {
333269,
},
["Playing Lute [DNT]"] = {
333271,
},
["Wahnsinniger Ansturm"] = {
333276,
},
["Gepanzerte Rückbesinnung"] = {
333284,
344953,
},
["Geschwinde Rückbesinnung"] = {
333285,
},
["Voraussehende Rückbesinnung"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Todeswinde"] = {
333294,
333297,
},
["Bone Spear Cosmetic"] = {
333295,
335299,
},
["Fluch der Trostlosigkeit"] = {
333299,
333300,
333301,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Phiole instabiler Substanz"] = {
333311,
333379,
},
["Segen des Sonnenkönigs"] = {
333313,
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Taxi Path 1 to 2 Right"] = {
333317,
},
["Agthias Flamme"] = {
333320,
333363,
333364,
333365,
},
["Quest Complete: Flute [DNT]"] = {
333321,
},
["Quest Complete: Violin [DNT]"] = {
333323,
},
["Quest Complete: Lute [DNT]"] = {
333326,
},
["Verderbtes Saftholz"] = {
333327,
},
["Fossile Knochenfragmente"] = {
333334,
333337,
},
["Besänftigung"] = {
333338,
371844,
383198,
383199,
417555,
470325,
470327,
470331,
470332,
},
["Zersplitterter Elementarstab"] = {
333339,
333340,
},
["Resonierende Truhe"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Stundenglas des Seelenstaubs"] = {
333344,
},
["Kristallines Blatt"] = {
333348,
},
["Blutiger Dornenstängel"] = {
333349,
},
["Runtertreten"] = {
333350,
},
["Mutiger Geist"] = {
333351,
},
["Samen des ungezügelten Wachsens"] = {
333352,
356218,
358945,
364735,
},
["Blutbefleckter Handschuh"] = {
333355,
},
["Elementarverbunden"] = {
333357,
356250,
364734,
},
["Dunkle Bezauberung"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Phiole voll Lichfrost"] = {
333362,
344618,
345411,
},
["Kristallisiertes Elementarherz"] = {
333366,
333371,
333375,
},
["Verkleidung des Hauses Zornmeer"] = {
333367,
333369,
333370,
},
["Drustkanalisierung"] = {
333368,
},
["Phiole des Gleichmuts"] = {
333372,
344884,
344918,
345413,
},
["Geistgeschmiedete Aegis"] = {
333374,
343950,
343972,
344013,
345410,
},
["Tückisches Mal"] = {
333377,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["Ihr habt keinen Zutritt!"] = {
333384,
334050,
},
["Geladener Gast"] = {
333385,
},
["Toxischer Akkumulator"] = {
333388,
},
["Gier nach Futter!"] = {
333392,
342746,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Zenas Double"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Tanzen üben"] = {
333410,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Arroganter Ausbruch"] = {
333427,
},
["Wegezoll eintreiben"] = {
333435,
333436,
},
["Tötet den Spielercharakter"] = {
333446,
333447,
333448,
},
["Lich Wing Taxi Cosmetic"] = {
333451,
},
["Cancel Lich Wing Taxi Cosmetic and Pacify"] = {
333452,
},
["Taxi Path 1 to 2 Right - Return"] = {
333453,
},
["Taxi Path 1 to 2  Left"] = {
333454,
},
["Taxi Path 1 to 2  Left - Return"] = {
333455,
},
["Taxi Path - 2 Right to 3"] = {
333456,
},
["Taxi Path - 2 Right to 3 - Return"] = {
333457,
},
["Taxi Path - 2 Left to 3"] = {
333458,
},
["Taxi Path - 2 Left to 3 - Return"] = {
333459,
},
["Taxi Path - 3 to 4 Left"] = {
333460,
},
["Taxi Path - 3 to 4 Left - Return"] = {
333461,
},
["Taxi Path - 3 to 4 Right"] = {
333462,
},
["Taxi Path - 3 to 4 Right - Return"] = {
333463,
},
["Taxi Path - 4 Left to 5"] = {
333464,
},
["Taxi Path - 4 Left to 5 - Return"] = {
333465,
},
["Taxi Path - 4 Right to 5"] = {
333466,
},
["Taxi Path - 4 Right to 5 - Return"] = {
333467,
},
["Taxi Path - 5 to 6"] = {
333468,
333826,
},
["Taxi Path - 5 to 6 - Return"] = {
333469,
},
["Krone des Totengräbers"] = {
333471,
},
["Leiche untersuchen"] = {
333473,
333474,
333475,
333894,
444751,
},
["Bauchschlitzen"] = {
333477,
333478,
},
["Krankheit spucken"] = {
333479,
},
["Teufelsversengter Vertrag"] = {
333480,
},
["Wachsame Sinne"] = {
333490,
},
["Ara'lon"] = {
333491,
334451,
},
["Nekrotisches Sekret"] = {
333492,
},
["Interagieren (kampfbereiten Tauralus beschwören)"] = {
333494,
},
["Teufelsentzünder"] = {
333496,
333497,
},
["Schreckensrosenpollen"] = {
333498,
333542,
333597,
},
["Ta'lani beschwören"] = {
333499,
},
["Schurkenbonus"] = {
333500,
},
["Säckchen mit Seelenasche"] = {
333501,
},
["Schlüpfriger Gespenstermantel"] = {
333502,
},
["Erste Schritte"] = {
333503,
333504,
},
["Blutvergießender Stachel"] = {
333505,
},
["Unvergängliche Kettenverbindung"] = {
333506,
333507,
},
["Die letzte Klinge"] = {
333508,
},
["Schriftrolle der Warnung"] = {
333509,
},
["Schmierfett der Standfestigkeit"] = {
333510,
},
["Belebender Schattenstaub"] = {
333511,
340080,
382523,
},
["Ruhelose Onyxgeoden"] = {
333512,
},
["Erzeuger I"] = {
333513,
333514,
},
["Skip to Tribute [DNT]"] = {
333515,
},
["Problem 1: Losing Control [DNT]"] = {
333516,
},
["Problem 2: Losing Confidence [DNT]"] = {
333517,
},
["Problem 3: Confused [DNT]"] = {
333518,
},
["Iven führen"] = {
333519,
},
["Iven ermutigen"] = {
333520,
},
["Iven anleiten"] = {
333521,
},
["Drustmonsterkanalisierung"] = {
333525,
},
["Salbungsöl"] = {
333530,
},
["Herzdurchbohrender Wurfspeer"] = {
333533,
339375,
339378,
339510,
},
["Brunnen der Verjüngung"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Zusätzliche Angriffe"] = {
333537,
333540,
333541,
342055,
},
["Theater of Pain Storm Visual"] = {
333538,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Katalysator der Schöpfung"] = {
333545,
},
["Prätorresonanzsignal"] = {
333546,
},
["Seelensucherkristall"] = {
333547,
},
["Aschengefallener Schlüssel"] = {
333548,
},
["Demutswächter"] = {
333549,
336663,
},
["Köder 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Verbände"] = {
333552,
383884,
},
["Atem des Kaltherzens"] = {
333553,
},
["Drachenfeder"] = {
333554,
},
["[DNT] Ping Nearby Memory"] = {
333555,
},
["[DNT] Small Memories Trigger"] = {
333556,
},
["Ping - Stage 5 [DNT]"] = {
333557,
},
["[DNT] Transform Ping"] = {
333559,
},
["Pfad der Gier"] = {
333560,
333563,
333564,
347319,
},
["Alptraumranken"] = {
333561,
333608,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Sonni"] = {
333570,
420164,
1256770,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Mort'regars Echos"] = {
333575,
},
["Event Ends Conversation"] = {
333577,
333578,
333586,
333587,
333588,
333589,
},
["Macht der Oberen Ebenen"] = {
333579,
},
["Sündenritt!"] = {
333580,
},
["Zuckende Schlinge"] = {
333585,
},
["Amboss des Stolzbrechers"] = {
333598,
333599,
},
["Verschlingende Angriffe"] = {
333600,
333601,
334246,
334247,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Destillierte Sünde"] = {
333620,
333621,
},
["Besessenenverkleidung"] = {
333625,
339295,
},
["Knochenschinden"] = {
333630,
},
["Gequälte Echos"] = {
333631,
333632,
333633,
333634,
333637,
1294846,
},
["[DNT] Final Harvest Eligible"] = {
333636,
333639,
},
["[DNT] Final Harvest Ping"] = {
333638,
},
["Mordretha Cosmetics"] = {
333640,
},
["Oribos - Portal to Zones - Ardenweald - TEMP"] = {
333646,
},
["Scenario End [DNT]"] = {
333647,
333649,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
333658,
333659,
333660,
},
["Kill Credit: Autumnal Rise Investigated"] = {
333662,
},
["Despawn Bunny Clones [DNT]"] = {
333663,
},
["Theotars Furor"] = {
333666,
},
["Anims: Fly -> Swim (Stoneborn)"] = {
333667,
},
["Steigender Argwohn"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Schlundsprung zur Senke in Revendreth"] = {
333674,
333675,
},
["Totes Trio"] = {
333683,
333685,
333686,
},
["Gormsabber"] = {
333684,
},
["Haufen entfernen"] = {
333691,
333884,
},
["Hauchdünne Blase"] = {
333692,
403077,
},
["[DNT] Scroll 01"] = {
333694,
},
["[DNT] Scroll 02"] = {
333695,
},
["[DNT] Scroll 03"] = {
333696,
},
["[DNT] Scroll 04"] = {
333697,
},
["[DNT] Scroll 05"] = {
333698,
},
["[DNT] Scroll 06"] = {
333699,
},
["Diving Plank [DNT]"] = {
333700,
333702,
333970,
},
["[DNT] Send Event: Spawn Echo"] = {
333701,
},
["Entkräftende Wunde"] = {
333703,
333709,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Verfaulter Biss"] = {
333711,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Tückische Explosion"] = {
333716,
},
["Dunkelmond-Kartenset: Rast"] = {
333721,
},
["Ermunterter Geist"] = {
333723,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Knochenschlag"] = {
333728,
},
["Trollwache"] = {
333729,
},
["Teleport nach Tirna Vaal"] = {
333730,
},
["Sanfte Rast"] = {
333732,
},
["Gespinst der Rast"] = {
333734,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Betäubungsanimation"] = {
333741,
},
["Shared Ping 1 [DNT]"] = {
333744,
},
["Barrel Piles [DNT]"] = {
333746,
},
["Shared Ping 2 [DNT]"] = {
333750,
},
["Burrowing [DNT]"] = {
333752,
},
["Escape Tunnel [DNT]"] = {
333753,
},
["Shared Ping 3 [DNT]"] = {
333758,
},
["Lederschürze"] = {
333759,
333760,
},
["Jagdbola"] = {
333761,
},
["Phiole des ungesehenen Gifts"] = {
333763,
333764,
345373,
},
["Ablenkende Ladungen"] = {
333765,
333766,
333767,
348267,
},
["Grausige Kuriosität"] = {
333771,
333772,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Demütiger Blick"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Sehnengenähte Quasten"] = {
333786,
},
["Explosive Stärke"] = {
333791,
333792,
},
["Errötender Spinnling"] = {
333794,
},
["Zornling"] = {
333795,
},
["Gebundene Lichtbrut"] = {
333796,
346419,
},
["Belebter Foliant"] = {
333797,
},
["Abklingzeit von 'Brennender Erreger'/'Schleiminjektion'"] = {
333798,
},
["Urzeitlicher Sumpfling"] = {
333799,
},
["Belastete Seele"] = {
333800,
},
["Gefangenes Steinscheusal"] = {
333803,
},
["Hofbote"] = {
333804,
},
["Runter damit!"] = {
333810,
},
["Schreckenspollen"] = {
333811,
343889,
},
["Dal"] = {
333819,
},
["Uralter Foliant"] = {
333821,
},
["Balthazar reiten"] = {
333824,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Fungette beschwören"] = {
333828,
},
["Fungette"] = {
333829,
},
["Fungianischer Furor"] = {
333831,
},
["Fungettenverbündeter"] = {
333833,
},
["Reiche Ernte"] = {
333842,
333844,
},
["Gleichgewichtsstörender Schlag"] = {
333845,
},
["Rote Tinte"] = {
333846,
333847,
},
["Gormgris abgeben"] = {
333848,
},
["Abwracken und Tee trinken"] = {
333851,
333853,
},
["Pollen sammeln"] = {
333852,
417845,
},
["Kletterwuchs"] = {
333854,
347313,
},
["Haustiermaximum freischalten"] = {
333855,
},
["Abstoßendes Banner"] = {
333858,
333860,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["Abprallende Klinge"] = {
333861,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Düsteres Fledderschwingenjunges"] = {
333863,
},
["Blutrotes Fledderschwingenjunges"] = {
333865,
},
["Fernzugriff auf das Teleportationsnetzwerk"] = {
333866,
},
["Verfolgungszauber für das Teleportationsnetzwerk"] = {
333867,
},
["Violettes Fledderschwingenjunges"] = {
333868,
},
["Fernteleportationsnetzwerk"] = {
333873,
333886,
},
["Elysisches Leuchtfeuer"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
334123,
366725,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Dunkelmond-Kartenset: Fäulnis"] = {
333885,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Vorkainetz"] = {
333890,
351876,
},
["Hasserfüllter Fetisch"] = {
333891,
333892,
},
["Faeermächtigtes Elixier"] = {
333893,
},
["Teleportationsnetzwerk, Stufe 1"] = {
333896,
},
["Ekelhafte Absonderung"] = {
333897,
},
["Teleportationsnetzwerk, Stufe 2"] = {
333898,
},
["Teleportationsnetzwerk, Stufe 3"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Zerfallende Seele"] = {
333903,
333905,
333906,
333928,
334915,
},
["Prüfung der Loyalität"] = {
333909,
},
["Brandeisen"] = {
333911,
},
["Flamme der Hingabe"] = {
333912,
333959,
},
["Tückische Fleischwunde"] = {
333913,
},
["Schattenhafte Essenz"] = {
333917,
333926,
},
["Segen der Loyalität"] = {
333918,
333922,
333924,
},
["Feenlampe"] = {
333923,
},
["Wildwachstumskatalysator"] = {
333927,
},
["Elementarbiss"] = {
333931,
},
["Flopping [DNT]"] = {
333933,
},
["Hammer der Genesis"] = {
333935,
333943,
347685,
},
["Lebholzknauf"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Nekrotische Verzerrung"] = {
333944,
333962,
},
["Sickernde Anima"] = {
333945,
},
["Lieferanten absetzen"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Versteinerter Wildsamen"] = {
333949,
333953,
},
["Barsch tragen"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Dusty Burrows - Cave 2 - Phase Enter"] = {
333955,
},
["Dusty Burrows - Cave 2 - Phase Leave"] = {
333958,
},
["Brons Wacht"] = {
333963,
},
["Flugpunkt von Oribos lehren"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Spalten des Gladiators"] = {
333975,
347645,
},
["Reflexion: Massaker"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["Soul Absorb (DNT)"] = {
333982,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Ausmerzender Stoß"] = {
333985,
},
["Hektisches Hüpfen"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["Gormling tragen"] = {
333992,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Belastendes Geschäftsbuch"] = {
333996,
},
["Zerschmetternder Kopfstoß"] = {
333997,
445581,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Markierung aktualisieren"] = {
334001,
},
["Barriere des Tempels der Loyalität"] = {
334003,
},
["Schallender Sprung"] = {
334004,
334009,
334093,
334094,
334106,
334110,
334129,
337644,
339164,
339165,
342566,
344310,
},
["Immerwährender Sündenstein"] = {
334005,
},
["Kriegsbanner des Gladiators"] = {
334006,
334007,
340404,
},
["Z'rali Riding Player Mod Scale Aura"] = {
334011,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["Z'rali Rides Player Riding Aura"] = {
334014,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Blutrünstiger Sturmangriff"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Stygialeitung platzieren"] = {
334027,
},
["Bindungen des Aspiranten"] = {
334030,
334040,
},
["Sichtbarkeit des Tors"] = {
334031,
334032,
334258,
334259,
334260,
},
["Geschmolzener Angriff"] = {
334033,
},
["Instabiles Konstrukt"] = {
334034,
},
["Z'rali periodic Z Check"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["Geronnene Qual beschwören"] = {
334041,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Matriarchinnenhöhlen-Emote 2"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Böse Omen"] = {
334049,
1217882,
1217902,
},
["Gespräch abspielen"] = {
334052,
349551,
},
["Eitriger Ausbruch"] = {
334058,
347047,
472355,
},
["Zombiebrut"] = {
334062,
},
["Seele ausgraben"] = {
334063,
},
["Mentorschaft"] = {
334066,
334067,
334068,
334069,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["Schattenkern"] = {
334076,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Ein dunkler Gesang"] = {
334080,
334081,
335814,
335822,
},
["Release (DNT)"] = {
334086,
},
["Berstendes Toxin"] = {
334089,
334090,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["9.0 PvP-Macht"] = {
334108,
},
["[DNT] Ping Hand of Courage - Pause"] = {
334113,
},
["[DNT] Pause Control Aura"] = {
334114,
},
["[DNT] Stone Explosion"] = {
334117,
},
["Widerhallende Eruption"] = {
334130,
},
["Vantusrune: Graf Denathrius"] = {
334131,
334136,
},
["Vantusrune: Jäger Altimor"] = {
334132,
334137,
},
["Ruhiger Water"] = {
334138,
},
["Perlschwingenreiher"] = {
334139,
},
["[DNT] Malfunction"] = {
334140,
},
["Verschlingende Animilbe"] = {
334141,
},
["Gormhetzer"] = {
334142,
},
["Gormnadler"] = {
334143,
},
["Gormwurzelstecher"] = {
334144,
},
["Larvi"] = {
334145,
},
["Schleimer, als G'huun"] = {
334146,
},
["Hungriger Gormlinggräber"] = {
334149,
},
["Weidenbrise"] = {
334150,
},
["Gestirntes Traumfohlen"] = {
334151,
},
["Struppige Schimmermotte"] = {
334153,
},
["Staubiger Sporenflatterer"] = {
334154,
},
["Bernsteingelbe Glitzerschwinge"] = {
334155,
},
["Floofa"] = {
334156,
},
["Wolkenfedernestling"] = {
334157,
},
["Lebhafter Talkreischer"] = {
334158,
},
["Felsi"] = {
334159,
},
["Entwischer"] = {
334160,
},
["Todesblitzrisse"] = {
334162,
334163,
334167,
336911,
336922,
336924,
342931,
342933,
342934,
},
["Aufgewühlter Saft"] = {
334170,
334171,
334172,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Faetraumfänger herstellen"] = {
334176,
},
["Untergang des Todes"] = {
334177,
},
["Create Trigger"] = {
334178,
395866,
},
["Jainas Teleport"] = {
334184,
343882,
344947,
},
["Bonding (DNT)"] = {
334188,
},
["In Between LightParam (Oribos to Ardenweald)"] = {
334193,
},
["In Between LightParam (Ardenweald to Oribos)"] = {
334197,
334370,
},
["Kah-Delen-Klon erschaffen"] = {
334198,
},
["Seuche im Glas"] = {
334200,
},
["Soul Bond (DNT)"] = {
334201,
334202,
334232,
334233,
334235,
334237,
334238,
334240,
},
["Abklingzeit von Dunkelmond-Kartenset: Unbeugsamkeit aktiv"] = {
334206,
},
["Die Andre Seite"] = {
334211,
334218,
334220,
334222,
334224,
334227,
},
["[DNT] Disperse"] = {
334212,
},
["[DNT] Credit: Jailer's Forces Appear 01"] = {
334213,
},
["[DNT] Credit: Jailer's Forces Appear 02"] = {
334214,
},
["[DNT] Credit: Jailer's Forces Encroach"] = {
334215,
},
["Slow Missiles  (DNT)"] = {
334217,
},
["Abklingzeit von Dunkelmond-Kartenset: Fäulnis aktiv"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Abklingzeit von Dunkelmond-Kartenset: Rast aktiv"] = {
334249,
},
["Abklingzeit von Dunkelmond-Kartenset: Gier aktiv"] = {
334255,
},
["Im Licht gefangen"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Agonie extrahieren"] = {
334263,
},
["Kristallisiertes Sekret"] = {
334271,
},
["Conversation [DNT]"] = {
334272,
343557,
343561,
343570,
375316,
447928,
449894,
449898,
449899,
449900,
449901,
462649,
462650,
466430,
467136,
467147,
470150,
470151,
470180,
470181,
470191,
1213802,
1213806,
1213807,
1213808,
1213828,
1213880,
1213881,
1213944,
1213949,
1213962,
1241428,
1254361,
1256878,
1266186,
},
["Schlüsselgeschoss"] = {
334273,
339457,
341338,
344639,
},
["Ausgehungert"] = {
334274,
1275705,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Conversation Target"] = {
334279,
},
["Betäubendes Sekret"] = {
334284,
334285,
},
["Spiegelkontrolle"] = {
334286,
},
["Reizen"] = {
334287,
343298,
343299,
},
["Geschenk der Geduld"] = {
334289,
},
["Geschenk des Wissens"] = {
334291,
},
["Schwindlicht"] = {
334292,
},
["Geschenk der Einsicht"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
},
["Rune der Rituale"] = {
334300,
334327,
334328,
},
["Unvollkommene Verwandlung"] = {
334307,
},
["Kettenstürme"] = {
334308,
},
["Urteilsgabe"] = {
334310,
},
["Widerwärtiges Gebrechen"] = {
334311,
334339,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Trunk der Mittagsruhe"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Schwärende Fäulnis"] = {
334321,
334322,
338470,
348170,
445594,
445597,
},
["Motivierende Hiebe"] = {
334323,
334324,
},
["Prügelknüppel"] = {
334326,
},
["Rune der Konstrukte"] = {
334330,
334331,
334332,
},
["Kasten aufheben"] = {
334333,
},
["Übergroße Stiefel"] = {
334337,
},
["Grmpf!"] = {
334340,
},
["Selbstbewusst"] = {
334341,
},
["Begrenzte Kampfkünste"] = {
334343,
},
["Schlachtfeldinspiration"] = {
334344,
},
["Umfassende Kampfkünste"] = {
334345,
},
["Schlachtfeldehre"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Rieseneichel"] = {
334348,
334350,
},
["Notizbuch lesen"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Wildsamenwiege"] = {
334352,
},
["Mondsicht"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
},
["Stachelschlundhainmalmer"] = {
334364,
},
["Blasser Säureschlund"] = {
334365,
},
["Wilder Glimmerpelzstreuner"] = {
334366,
},
["Vorwärts"] = {
334368,
334374,
371200,
},
["Zurück"] = {
334369,
334375,
},
["Niya Linger (DNT)"] = {
334376,
},
["Explosives Pergament"] = {
334377,
334378,
},
["Versuchsobjekt befreien"] = {
334381,
},
["Phalynx der Loyalität"] = {
334382,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Phalynx der Demut"] = {
334386,
},
["Gefängnis zerschmettern"] = {
334389,
},
["Paktfähigkeit von Maldraxxus"] = {
334390,
},
["Phalynx des Mutes"] = {
334391,
},
["Trunk des schwindenden Zwielichts"] = {
334393,
334400,
},
["Pfählende Splitter"] = {
334394,
334489,
435144,
},
["Werkzeuge kombinieren"] = {
334397,
},
["Phalynx der Reinheit"] = {
334398,
},
["[DNT] Smoldering"] = {
334399,
},
["In Between LightParam (Maldraxxus to Oribos)"] = {
334401,
},
["In Between LightParam (Oribos to Maldraxxus)"] = {
334402,
},
["Ewiger Phalynx der Reinheit"] = {
334403,
},
["Ewiger Phalynx des Mutes"] = {
334406,
},
["Adliger Habitus"] = {
334407,
},
["Ewiger Phalynx der Loyalität"] = {
334408,
},
["Ewiger Phalynx der Demut"] = {
334409,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Konserviertes Eisenholzsamenkorn"] = {
334412,
},
["Rote Kopfkerze"] = {
334413,
},
["Gefrorener Stoß"] = {
334418,
334419,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Barriere des Wächters"] = {
334428,
},
["Faeillusion"] = {
334430,
},
["Barriere des Wachpostens"] = {
334431,
},
["Seelenbruchstück"] = {
334432,
},
["Silberwindlarion"] = {
334433,
},
["Mirror Teleport [DNT]"] = {
334434,
334437,
334441,
334442,
334445,
334446,
334449,
334450,
},
["Trank der ungewöhnlichen Stärke"] = {
334436,
},
["\"Geborgter\" Seelenstein"] = {
334438,
334439,
},
["Animarückstände"] = {
334443,
},
["Milbenmagnet"] = {
334444,
},
["Endmorastsalbe"] = {
334448,
},
["Entfesseltes Kreischen"] = {
334452,
},
["Feldreparatur"] = {
334453,
},
["Geheimnisvolle Spiegel"] = {
334454,
},
["Taschenglut"] = {
334458,
},
["Lautloser Geist"] = {
334459,
334460,
},
["Summon: Praetor [DNT]"] = {
334464,
},
["Summon: Elemental [DNT]"] = {
334465,
},
["Summon: Drust Man [DNT]"] = {
334466,
},
["Summon: Drust Female [DNT]"] = {
334467,
},
["Summon: Super Zombie [DNT]"] = {
334468,
},
["Summon: Spriggan Rare [DNT]"] = {
334469,
},
["Cosmetic Ritual Channel  (Omni)"] = {
334471,
},
["Mask 1: Outcast [DNT]"] = {
334472,
},
["Medium 1: Urn [DNT]"] = {
334473,
},
["Gormeiglibber"] = {
334477,
},
["Schleim klonen"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Schleimfurcht"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Todeswandler der Wiederherstellung"] = {
334482,
},
["Fetisch platzieren"] = {
334483,
},
["Fleisch trennen"] = {
334488,
},
["Schadensabsorptionsüberprüfung von Generalin Kaal"] = {
334492,
},
["Einschläfernder Schimmerstaub"] = {
334493,
334496,
339777,
},
["Schlundexplosion"] = {
334497,
},
["Festlicher rosa Hut"] = {
334499,
355383,
},
["Bryndaors Macht"] = {
334501,
334502,
},
["Band des Jägersmanns"] = {
334504,
334671,
334685,
335118,
344384,
344388,
344394,
344400,
},
["Schimmerstaubschlaf"] = {
334505,
339769,
},
["[DNT] Ping: First Clue"] = {
334506,
},
["[DNT] Ping: Second Clue"] = {
334507,
},
["[DNT] Ping: Third Clue"] = {
334508,
},
["Schlag des Kriegsherren"] = {
334509,
},
["Zum Theater der Schmerzen teleportieren"] = {
334510,
},
["Fressmaschine"] = {
334511,
},
["Schleimiges zehrendes Organ"] = {
334512,
345687,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Blutrote Runenwaffe"] = {
334525,
334526,
},
["Verlangsamendes Aufspießen"] = {
334529,
334530,
},
["Schild von Laguas"] = {
334532,
},
["Forschungsarbeiten werfen"] = {
334534,
},
["Schnabelschlitzen"] = {
334535,
},
["Tirnennzorn"] = {
334536,
334669,
334679,
},
["Faefestmaske"] = {
334537,
},
["Vorkaiansturm"] = {
334539,
334699,
334700,
334702,
334715,
},
["Schwindlermanöver"] = {
334540,
},
["Fluch der Versteinerung"] = {
334541,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Ersatzteilkiste"] = {
334545,
},
["Krone des Rechtschaffenen"] = {
334548,
},
["Herz des Emblems: Quest abgeschlossen"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Schreckensschuss"] = {
334567,
336605,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Elementarblitzschlag"] = {
334570,
},
["Linken Abzug treffen"] = {
334572,
334574,
},
["Erfolg, Totstellen"] = {
334573,
},
["Irdenes Zermalmen"] = {
334575,
407590,
407591,
407596,
407597,
407599,
407601,
},
["Rechten Abzug treffen"] = {
334576,
334577,
},
["Blutschattens Herrschaft"] = {
334580,
350914,
},
["Koltiras Gunst"] = {
334583,
334584,
},
["Seelengebundener Tyrann"] = {
334585,
},
["Ta'sarans Falle"] = {
334587,
334588,
},
["Bärenansturm - Einschlag"] = {
334590,
},
["Schnalle der Seelengeborenen"] = {
334592,
352140,
},
["Bärenansturm - Ansturm"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Drustverderbnis"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Gerechtigkeit von Kartell Ta"] = {
334603,
334648,
},
["Blatt auf dem Wasser"] = {
334604,
},
["Ersatzteile beschwören"] = {
334607,
334608,
},
["Geistlose Fixierung"] = {
334609,
},
["Beute jagen"] = {
334610,
383693,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Abgründige Detonation"] = {
334625,
334626,
343481,
1236343,
},
["Schwer zu findende Feentruhe"] = {
334627,
},
["Zerschmetterte Leitungen"] = {
334630,
334718,
},
["Geschenk werfen"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["In der Kanalisation"] = {
334638,
},
["Im Amphitheater"] = {
334639,
},
["Vorspeise"] = {
334640,
},
["Near Cliff [DNT]"] = {
334642,
},
["Speer der Pflicht"] = {
334643,
334649,
334652,
334659,
334684,
},
["Aschewolke"] = {
334645,
334647,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["Auf dem Trockenen"] = {
334654,
},
["Blumen verbrennen"] = {
334655,
},
["Fingerfood"] = {
334656,
334657,
},
["ExSPEERte"] = {
334658,
},
["Animaversetzter Schlag"] = {
334660,
},
["Verängstigte Schreie"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Geschenk untersuchen"] = {
334666,
},
["Undurchsichtige Asche"] = {
334667,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Seelenpirscherfalle werfen"] = {
334670,
347412,
},
["Seelenschlingen"] = {
334672,
},
["Zyklonische Chroniken"] = {
334677,
334680,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Faebanner"] = {
334694,
},
["[DNT] Player Summoned Portal"] = {
334698,
},
["[DNT] Enter Rift - Missile"] = {
334701,
335420,
},
["[DNT] Periodic"] = {
334703,
335419,
392059,
1249360,
1293573,
1298326,
},
["[DNT] Enter Rift - Dissolve"] = {
334707,
335421,
354693,
355469,
},
["Im Riss"] = {
334710,
1258064,
},
["[DNT] Transition Aura + Trigger Missile, Phase Aura, Teleport"] = {
334711,
},
["[DNT] Memorial Shrine Tracking Aura"] = {
334719,
},
["Beschädigte Zielerfassung"] = {
334721,
},
["Griff des Ewigwährenden"] = {
334722,
334724,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Pendragons Medaillon"] = {
334730,
334731,
},
["Verzweifelte Explosion"] = {
334733,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Düstere Omen"] = {
334735,
},
["Seelenschemen beschwören"] = {
334736,
},
["Summon: Rare [DNT]"] = {
334737,
},
["Winter Queen Dissolve In"] = {
334738,
},
["Ardenweald Dissolve In"] = {
334739,
},
["Zugang zu Torghast"] = {
334746,
},
["Vereinte Front"] = {
334752,
334753,
},
["Question [DNT]"] = {
334754,
},
["Essenzentzug"] = {
334755,
462263,
462264,
462266,
1257500,
},
["Schemen von Bargast"] = {
334757,
334758,
334759,
334785,
335301,
},
["Shades of Bargast Death Cosmetic"] = {
334760,
},
["Ping Dreamweaver"] = {
334762,
},
["Cosmetic - Healing Circle"] = {
334763,
},
["Herzreißer"] = {
334765,
},
["Toten Venthyr fressen"] = {
334766,
},
["Traumwebers Segen"] = {
334767,
},
["Foliant der Macht"] = {
334768,
386859,
400657,
},
["Herzblutung"] = {
334771,
},
["Dunkle Magie"] = {
334773,
},
["Geschwaderzusammenhalt"] = {
334776,
},
["Flaschen auf Tablett tragen"] = {
334777,
},
["Ping Sentry"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["Ich kann mein Haus von hier aus sehen"] = {
334782,
},
["Schädel"] = {
334788,
334822,
},
["Goldene Wolkenfeder"] = {
334789,
},
["Untodesbarriere"] = {
334791,
},
["Bargast befehligen"] = {
334792,
335126,
},
["Silberne Terokralle beschwören"] = {
334793,
},
["Blutenergie"] = {
334795,
1284727,
},
["Finstra"] = {
334796,
},
["Hellschuppenjunges"] = {
334798,
},
["Blood Beam (DNT)"] = {
334799,
},
["Beflügelnde Präsenz"] = {
334802,
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Spirituelles Wissen"] = {
334809,
},
["Schädel beschwören"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Spielercharakterschwächungen entfernen"] = {
334817,
},
["Drustbanner"] = {
334818,
},
["Schlundrattenfeuerball"] = {
334823,
},
["Flinke Hufe"] = {
334829,
354268,
1236565,
},
["Ping Niya"] = {
334830,
},
["Niyas Segen"] = {
334832,
},
["Angereicherte Faser"] = {
334833,
},
["Machtgetränkter Fetisch"] = {
334835,
},
["Reanimierter Schlurfer"] = {
334836,
},
["Reanimierten schlurfenden Schrecken beschwören"] = {
334837,
},
["Zauber überschreiben"] = {
334838,
334839,
334861,
334892,
},
["Schimmerblüte"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Nekrotisches Beschwören"] = {
334844,
334846,
},
["Eisige Füße"] = {
334845,
334849,
334866,
396713,
407581,
407582,
407648,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Gargonabrichtung"] = {
334850,
},
["Nekroschlag"] = {
334851,
},
["Versteinerndes Heulen"] = {
334852,
334889,
334919,
},
["Faeharfe spielen"] = {
334853,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Ätzender Dreck"] = {
334863,
334864,
357203,
},
["Effizienz des Jägers"] = {
334865,
},
["Todesreißer beschwören"] = {
334867,
},
["Korayns Segen"] = {
334869,
},
["Faetrommel spielen"] = {
334871,
},
["Schließkassette fallen lassen"] = {
334876,
334877,
},
["Klebriger Dreck"] = {
334878,
334882,
347411,
},
["Siegesansturm"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Ruf des Krieges"] = {
334885,
},
["Verzweifelnde Reflexion"] = {
334886,
},
["Bleibende Verzweiflung"] = {
334887,
},
["Rasendes Monstrum"] = {
334888,
334895,
334896,
},
["Azurblaues Sternblatt"] = {
334891,
},
["Gefleckter Traumpilz"] = {
334894,
},
["Seelenmarter"] = {
334897,
1216298,
1253700,
1253703,
},
["Gewissheit des Todes"] = {
334898,
},
["Schleimkugel"] = {
334902,
334903,
},
["Xandrias Angriff"] = {
334904,
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Unterdrückende Atmosphäre"] = {
334909,
334952,
334955,
},
["Spawn State Dead (No Anim)"] = {
334911,
},
["Umbralaufprall"] = {
334917,
334918,
334921,
},
["Stangenwaffe"] = {
334922,
},
["Elender Auswurf"] = {
334926,
334928,
},
["Zackenhieb"] = {
334929,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Vor Zorn berstend"] = {
334935,
334937,
},
["Grausamer Sprung"] = {
334939,
334942,
334945,
334953,
},
["Ping Healer"] = {
334946,
},
["Koloss erschaffen"] = {
334947,
},
["Räumliche Verschiebung"] = {
334951,
1216559,
},
["Beobachter Ryleth beschwören"] = {
334954,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Harmonische Resonanz"] = {
334959,
},
["Flammen des Mutes"] = {
334962,
335117,
335987,
335998,
345337,
},
["Zerschmettertes Fleisch"] = {
334964,
},
["Goliath: Offline"] = {
334966,
},
["Reizendes Kreischen"] = {
334967,
},
["Verdichten"] = {
334970,
334984,
},
["Essenzverschiebung"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Timer 1"] = {
334978,
},
["Timer 2"] = {
334979,
},
["Timer 3"] = {
334981,
},
["Blaue Glimmerfliege beschwören"] = {
334982,
},
["Blauen Ätherwyrm beschwören"] = {
334985,
},
["Hilfsbereite Glimmerfliege"] = {
334987,
},
["Seuchenvernichtung"] = {
334988,
342751,
},
["Rosa Glimmerfliege beschwören"] = {
334989,
},
["Olivgrüne Drachenschildkröte beschwören"] = {
334991,
},
["Perlenstrang"] = {
334992,
},
["Unerschütterlicher Wächter"] = {
334993,
},
["Knochenspeer"] = {
334995,
335296,
342675,
},
["PvP-Macht für Haustierkämpfe"] = {
334997,
},
["Stellarwolke"] = {
334999,
335000,
335001,
335002,
335003,
},
["[DNT] Cosmetic Missile"] = {
335006,
395568,
395569,
395570,
395571,
},
["Brutale Vitalität"] = {
335010,
384036,
},
["Glitzerstaub"] = {
335012,
345112,
345168,
345169,
},
["Übersteigertes Ego"] = {
335019,
},
["Arrogantes Spektakel"] = {
335020,
},
["Flüchtige Anima"] = {
335021,
341215,
349989,
},
["Wächter alarmieren"] = {
335023,
},
["Wille von Thros"] = {
335025,
},
["Holzstück werfen"] = {
335026,
335166,
},
["Gespräch zur Paktauswahl starten"] = {
335029,
},
["Toxischer Stolz"] = {
335030,
335031,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Sündensucher"] = {
335038,
335114,
335115,
335116,
335304,
},
["Holzstückeinschlag"] = {
335039,
},
["Arktisches Fleisch"] = {
335040,
},
["Präparierter Maldrazit"] = {
335041,
},
["Skelettbefehligung"] = {
335042,
335089,
350240,
},
["Goliathbollwerk"] = {
335047,
338639,
},
["Silberpanzerschnapper beschwören"] = {
335050,
},
["Todesfeueressenz"] = {
335051,
},
["Ungezügelte Gebrechen"] = {
335052,
},
["Goldtatzenwelpe"] = {
335053,
},
["Schwach leuchtende Glut"] = {
335054,
335057,
},
["Schneeweißchen"] = {
335056,
},
["EotJ: Set Points (0)"] = {
335058,
},
["Orangefarbenen Vulpin beschwören"] = {
335060,
},
["Roten Vulpin beschwören"] = {
335062,
},
["Kristallisierende Anima"] = {
335068,
335074,
},
["Negative Energiemarke"] = {
335069,
345693,
},
["Überwältigende Kraft!"] = {
335072,
},
["Kristallhammer schmieden"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Vergoldeter Water"] = {
335076,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Maldrazitüberzug"] = {
335079,
},
["Silbernen Kranich beschwören"] = {
335080,
},
["Maldrazit lädt sich wieder auf"] = {
335081,
},
["Verschlungener Water"] = {
335083,
},
["Ketten des Kerkermeisters"] = {
335084,
335086,
338906,
},
["Indigo"] = {
335085,
},
["Kühnes Himmelsfohlen"] = {
335087,
},
["Kleiner glatter Stachel"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Milchglassplitter"] = {
335095,
},
["Beeinflussbarer Fresser"] = {
335102,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Trümmer fallen lassen"] = {
335109,
},
["Trümmerabwurf"] = {
335110,
},
["Mal des Jägersmanns"] = {
335111,
335112,
335113,
},
["Margore befehligen"] = {
335119,
335120,
},
["Babyschleim beschwören"] = {
335121,
354829,
354859,
358997,
358998,
},
["Jagged Claws Dummy"] = {
335122,
},
["Schleim beansprucht"] = {
335124,
},
["Rip Soul Dummy"] = {
335125,
},
["Hecutis befehligen"] = {
335127,
335129,
},
["Flüssigmaterialakkumulator"] = {
335130,
335708,
},
["Rucksack erschaffen"] = {
335131,
},
["[DNT] Ritual Corpse - WADead04"] = {
335132,
},
["Crasher 1: Complete [DNT]"] = {
335133,
},
["[DNT] OmniChannel"] = {
335134,
},
["Crasher 2: Complete [DNT]"] = {
335135,
},
["Crasher 3: Complete [DNT]"] = {
335136,
},
["Crasher 4: Complete [DNT]"] = {
335137,
},
["Crasher 5: Complete [DNT]"] = {
335138,
},
["Mit Dreck bedeckt"] = {
335140,
335245,
335246,
344109,
346510,
},
["Knochenflicken"] = {
335143,
},
["[DNT] PriestChannel"] = {
335144,
},
["[DNT] Cosmetic Missiles"] = {
335145,
335146,
335147,
336501,
},
["Zeichen des Wirbelnden Nethers"] = {
335148,
},
["Zeichen der Geißel"] = {
335149,
},
["Zeichen des Zerstörers"] = {
335150,
},
["Zeichen der Nebel"] = {
335151,
},
["Zeichen des Eisens"] = {
335152,
},
["[DNT] Feign Death State"] = {
335153,
335162,
335163,
451019,
1224353,
},
["[DNT] Collapsed Goliath Buff"] = {
335154,
335155,
},
["[DNT] Fix Goliath"] = {
335156,
},
["Amulett aufladen"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["In versteckte Form verwandeln"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Play RTC: Wildseed Damaged"] = {
335179,
},
["Nebelgeschosse"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Rechte Ketten zu Kael'thas"] = {
335185,
},
["Linke Ketten zu Kael'thas"] = {
335186,
},
["Gefräßiges Schmettern"] = {
335187,
335193,
1216009,
1216013,
1237079,
1331742,
},
["Summoner Anima [DNT]"] = {
335188,
},
["Willen schwächen"] = {
335190,
},
["[DNT] Hide Chest for RP"] = {
335191,
},
["[DNT] Show Chest"] = {
335192,
},
["[DNT] Start Larion RP"] = {
335194,
},
["[DNT] Cancel Larion RP"] = {
335195,
},
["Verstärkte Fleischformung"] = {
335199,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Springer"] = {
335214,
1305392,
},
["Reiterhaken"] = {
335216,
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Eiserne Jungfrau"] = {
335225,
335226,
348465,
348680,
348681,
},
["Checkpoint Failed - Mistveil Tangle [DNT]"] = {
335227,
341992,
},
["Maw Testing"] = {
335228,
347132,
},
["Donnerfürst"] = {
335229,
385840,
},
["Aschene Dampfwalze"] = {
335232,
335234,
392536,
392537,
},
["Gieriges Schmettern"] = {
335233,
1216012,
1221152,
1221170,
1221174,
},
["Mobiles Spiegelset"] = {
335238,
335265,
},
["Der Wall"] = {
335239,
},
["Durst nach Anima"] = {
335240,
335432,
335434,
},
["Aschene Urne"] = {
335241,
335446,
},
["Bollwerke zerschlagen"] = {
335242,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Ve'nari beschwören"] = {
335249,
358144,
},
["Einschnürende Erinnerungen"] = {
335251,
},
["Der Gluthof"] = {
335252,
},
["Die Gräfin"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Vorstellungsschreiben"] = {
335258,
},
["Gnadenloser Knochenmahler"] = {
335260,
346574,
383316,
383317,
},
["[DNT] Teleport: The Maw"] = {
335262,
},
["[DNT] Teleport: Detrithos"] = {
335264,
},
["Blitz der Verschmähten"] = {
335268,
},
["Schlachtenfürst"] = {
335274,
346369,
346370,
386630,
386631,
386632,
},
["Zehnteintreiber"] = {
335276,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Kampfvernähter Roc"] = {
335280,
335288,
335701,
},
["Roc bändigen"] = {
335283,
},
["Zielsucher für 'Außer Kontrolle'"] = {
335285,
386627,
},
["Einschneidende Erkenntnis"] = {
335289,
335290,
335917,
335921,
346548,
},
["Fleisch in Panik"] = {
335291,
},
["Kettenverbindung"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Berstende Kette"] = {
335295,
},
["Riesenfäuste"] = {
335297,
335298,
},
["Schemen von Bargast, Energie"] = {
335302,
},
["Gezackte Fesseln"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Zielschutz für 'Versteinerndes Heulen'"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Aegis des Wächters"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Schlund von Thros"] = {
335316,
},
["Command Margore Conversation"] = {
335318,
},
["Command Bargast Conversation"] = {
335319,
},
["Command Hecutis Conversation"] = {
335320,
},
["Shadow Shift Conversation"] = {
335321,
},
["Versteckte Begierde"] = {
335322,
335324,
335375,
335377,
335396,
},
["[DNT] Rift FX"] = {
335323,
},
["Jump [DNT]"] = {
335325,
335329,
355821,
355825,
356428,
356454,
391911,
400951,
1256912,
},
["EotJ: Add Points (1000)"] = {
335333,
},
["Hoffnungsbrecher"] = {
335344,
357727,
361815,
361816,
361817,
361818,
364237,
},
["Hungernder Ausbruch"] = {
335351,
335445,
335447,
},
["Kettenschmettern"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Steinbeben"] = {
335361,
335371,
341101,
348698,
},
["[DNT] Leave Phase"] = {
335363,
335364,
},
["[DNT] Periodic Trigger"] = {
335366,
},
["Verschlungene Anima"] = {
335370,
350010,
},
["[DNT] Pillar Counter"] = {
335376,
},
["RTC: Meet the Countess [DNT]"] = {
335378,
335384,
},
["Losgerissene Seele, Bewegungsgeschwindigkeit"] = {
335379,
335381,
},
["Emote zum Erfolg des Spielercharakters"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Versagendes Fleisch"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Nekrotischer Einschlag"] = {
335399,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Eipfleger beschwören"] = {
335407,
},
["Hologramm + Name"] = {
335408,
},
["Bear and Dragon Conversation"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Versetzungsstoß"] = {
335412,
335413,
1284552,
1284554,
1284592,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Auge des Kerkermeisters: Leuchtfeuer der Seele"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Anhänger: Thela Seelenschlucker"] = {
335423,
},
["Seelenberührte Sporen"] = {
335424,
},
["Anhänger: Grub Grabgut"] = {
335425,
},
["Anhänger: Nerith Dunkelschwinge"] = {
335426,
},
["Anhänger: Steinschmeißer"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Anhängerin: Kaletar die Heilerin"] = {
335429,
},
["Anhänger: Ayeleth der Beraubte"] = {
335430,
},
["Archonsegen"] = {
335435,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Äonische Lyra"] = {
335437,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Goldene Feder"] = {
335441,
},
["Lord Herne nimmt Position ein"] = {
335442,
},
["Aschener Hunger"] = {
335448,
335449,
},
["Aschekriecher"] = {
335450,
},
["Ausbeuter"] = {
335451,
335452,
},
["Track Ashamane Pt 1 (DNT)"] = {
335453,
},
["Track Ashamane Pt 2 (DNT)"] = {
335454,
},
["Track Ashamane Pt 3 (DNT)"] = {
335455,
},
["Ausdauernder Schlag"] = {
335458,
},
["Zurückhaltende Kette"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Ermüdete Seele"] = {
335474,
335737,
},
["Auge des Kerkermeisters: Aktuell Stufe 05"] = {
335478,
},
["Battle for Azeroth ausgewählt"] = {
335482,
420122,
420123,
},
["Fledermausfratze"] = {
335484,
},
["Sinseeker Conversation"] = {
335488,
},
["[DNT] Summon Aspirant"] = {
335489,
},
["[DNT] Ping: Enter Trigger"] = {
335492,
},
["Trennendes Brüllen"] = {
335495,
335518,
335519,
335521,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Machtschwung"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Dunkelvorstoß"] = {
335501,
},
["Auge des Kerkermeisters: Tötungsbefehl"] = {
335503,
},
["Quest Tracker Stonehuck"] = {
335504,
},
["[DNT] Anima Crystal Shard Complete 02"] = {
335506,
},
["[DNT] Anima Crystal Shard Complete 03"] = {
335507,
},
["[DNT] Anima Crystal Shard Complete 04"] = {
335508,
},
["[DNT] Anima Crystal Shard Complete 05"] = {
335510,
},
["[DNT] Anima Crystal Shard Complete 06"] = {
335512,
},
["[DNT] Anima Crystal Shard Complete 07"] = {
335513,
},
["Leda's Promise (DNT)"] = {
335515,
},
["Spiegelfalle"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Eid der Ernter"] = {
335533,
335539,
},
["Quest Tracker Thela"] = {
335534,
},
["[DNT] Anima Crystal Shard Complete 08"] = {
335535,
},
["[DNT] Anima Crystal Shard Complete 09"] = {
335543,
},
["Empower Area [DNT]"] = {
335545,
},
["Explosion (DNT)"] = {
335547,
},
["Sophone's Promise (DNT)"] = {
335548,
},
["Seele ausgelaugt"] = {
335550,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Quest Tracker Kaletar"] = {
335554,
},
["Kadenz von Fujieda"] = {
335555,
335558,
383918,
383919,
},
["Pendel des bevorstehenden Untergangs"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Chakramwerfer"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Tasche mit Munition"] = {
335566,
356264,
364741,
},
["Todesmacher"] = {
335567,
},
["[DNT] Anima Crystal Shard Complete 14"] = {
335568,
},
["[DNT] Anima Crystal Shard Complete 15"] = {
335569,
},
["[DNT] Anima Crystal Shard Complete 16"] = {
335570,
},
["Taxi Path - Beat Boss"] = {
335571,
},
["[DNT] Anima Crystal Shard Complete 17"] = {
335572,
},
["Sylvar verschwinden lassen"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Leitstern des Aufgestiegenen"] = {
335576,
},
["Wache der Weisen"] = {
335577,
335704,
335839,
335842,
347580,
347581,
},
["Vesperglocke der Klarheit"] = {
335578,
335812,
347628,
356503,
},
["Quest Tracker Ayeleth"] = {
335580,
335585,
},
["Essenzborn tragen"] = {
335581,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Sofortige Auslöschung"] = {
335586,
346446,
348969,
348974,
353591,
359383,
},
["[DNT] Anima Crystal Shard Complete 20"] = {
335588,
},
["[DNT] Anima Crystal Shard Complete 21"] = {
335590,
},
["Handwerk: Amulett des Eifers"] = {
335591,
},
["Amulett des Eifers"] = {
335593,
335596,
338127,
},
["Wille des Berserkers"] = {
335594,
335597,
},
["Gegenwart ausgewählt"] = {
335595,
335807,
},
["Nachhall"] = {
335598,
341264,
394332,
414242,
},
["Bebende Schockwelle"] = {
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Leuchtpollensäckchen"] = {
335600,
},
["Silberglassplitter"] = {
335601,
},
["Amulett der Hartnäckigkeit"] = {
335602,
335603,
338075,
},
["Handwerk: Amulett der Hartnäckigkeit"] = {
335605,
},
["Zur Einziehung markiert"] = {
335606,
},
["Partikel des Blutdursts"] = {
335607,
},
["Bruchstück eines majestätischen Geweihs"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Anima eingezogen"] = {
335610,
},
["Kapsel des reinen Mondlichts"] = {
335611,
335614,
},
["[DNT] Anima Crystal Shard Complete 23"] = {
335613,
},
["[DNT] Anima Crystal Shard Complete 24"] = {
335615,
},
["Drinking Chalice (Sitting) [DNT]"] = {
335617,
},
["Amulett der Stärkung 4"] = {
335618,
},
["Amulett der Zwietracht"] = {
335619,
338128,
338129,
338130,
},
["Gezackte Pfeilspitze"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["Amulett der Stärkung 5"] = {
335624,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Amulett des Fokus"] = {
335626,
335845,
345032,
345034,
345035,
345036,
},
["[DNT] Anima Crystal Shard Complete 28"] = {
335627,
},
["[DNT] Anima Crystal Shard Complete 29"] = {
335628,
},
["Blutgetränkte Bogensehne"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Zielfernrohr des Todesboten"] = {
335632,
},
["[DNT] Anima Crystal Shard Complete 31"] = {
335634,
},
["[DNT] Anima Crystal Shard Complete 32"] = {
335636,
},
["[DNT] Anima Crystal Shard Complete 33"] = {
335638,
},
["[DNT] Anima Crystal Shard Complete 34"] = {
335639,
},
["[DNT] Anima Crystal Shard Complete 35"] = {
335640,
},
["Getrocknetes Bestienblut"] = {
335643,
},
["Weißes Pollenpartikel"] = {
335644,
},
["Perfekt erhaltenes Insekt"] = {
335645,
},
["Machterfüllter Stoß"] = {
335646,
},
["[DNT] Anima Crystal Shard Complete 36"] = {
335647,
},
["[DNT] Anima Crystal Shard Complete 37"] = {
335648,
},
["[DNT] Anima Crystal Shard Complete 38"] = {
335649,
},
["[DNT] Anima Crystal Shard Complete 39"] = {
335650,
},
["[DNT] Anima Crystal Shard Complete 40"] = {
335651,
},
["[DNT] Anima Crystal Shard Complete 41"] = {
335652,
},
["[DNT] Anima Crystal Shard Complete 42"] = {
335653,
},
["[DNT] Anima Crystal Shard Complete 43"] = {
335654,
},
["[DNT] Anima Crystal Shard Complete 44"] = {
335655,
},
["[DNT] Anima Crystal Shard Complete 45"] = {
335656,
},
["[DNT] Anima Crystal Shard Complete 46"] = {
335657,
},
["[DNT] Anima Crystal Shard Complete 47"] = {
335658,
},
["[DNT] Anima Crystal Shard Complete 48"] = {
335659,
},
["[DNT] Anima Crystal Shard Complete 49"] = {
335660,
},
["[DNT] Anima Crystal Shard Complete 50"] = {
335661,
},
["Taxi Path - Shortcut Forward"] = {
335662,
},
["Abkürzung vorwärts aktivieren"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Schriftrolle der Teleportation: Theater der Schmerzen"] = {
335671,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["Sky Battle RTC"] = {
335673,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Getrocknetes Blütenblatt"] = {
335689,
},
["Andere Hälfte"] = {
335691,
},
["Reverse Cast Other Half (DEMON CREATOR)"] = {
335692,
},
["Woge des Schmerzes"] = {
335694,
},
["Handwerk: Kyrianische Schmiedeausrüstung"] = {
335696,
},
["Abgeschirmtes Aufladen"] = {
335697,
335815,
335819,
},
["Oonars Arm"] = {
335698,
},
["Siegel der schmerzhaften Erinnerungen"] = {
335700,
335705,
},
["Zum Konservatorium der Königin reisen"] = {
335702,
},
["Konservatorium der Königin"] = {
335703,
335787,
344292,
344304,
},
["Verurteilten beschwören"] = {
335709,
335732,
335835,
},
["Befehl des Kerkermeisters"] = {
335710,
},
["Düstere Verzweiflung"] = {
335713,
},
["Harmonische Konvergenz"] = {
335714,
},
["Anhänger: Kythekios"] = {
335715,
},
["Revanche"] = {
335718,
335734,
},
["Hound Death Conversation 01"] = {
335722,
},
["Hound Death Conversation 02"] = {
335726,
},
["Hound Death Conversation 03"] = {
335727,
},
["Beschwörer fehlt, verschwinden lassen"] = {
335728,
},
["Animakrankheit"] = {
335730,
},
["Ermächtigter Wurf"] = {
335735,
335736,
},
["Unwohlsein"] = {
335738,
},
["Freundschaftsringe"] = {
335741,
},
["Anhängerin: Teliah"] = {
335742,
},
["Anhänger: Telethakas"] = {
335743,
},
["Massiver Ansturm"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Grow Aura"] = {
335745,
},
["Seelenbeschwörung"] = {
335746,
},
["Gehärtetes Rindenstück"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Korpulenter Knochenhauer"] = {
335753,
},
["Drahtspule"] = {
335754,
335757,
},
["Schädlicher Knochenhauer"] = {
335755,
},
["Seismischer Nachhall"] = {
335758,
335759,
335760,
382956,
424889,
},
["Leuchtender Netzweber"] = {
335762,
},
["Eine Melodie spielen"] = {
335763,
},
["Knochenweberjungtier"] = {
335764,
},
["Huschender Giftspucker"] = {
335765,
},
["Verschmolzenes Geistertröpfchen"] = {
335766,
},
["Unerbittliche Anziehung"] = {
335767,
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Energiefokussierkristall"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Walzende Venthyr"] = {
335773,
},
["Unnachgiebiger Schild"] = {
335774,
335775,
335776,
335777,
335778,
346693,
346694,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Suche nach Darion"] = {
335785,
},
["Vom Konservatorium der Königin reisen"] = {
335786,
},
["Quest Tracker Kythekios"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Quest Tracker Teliah"] = {
335799,
335818,
335830,
335841,
},
["Wilden Speer schleudern"] = {
335802,
},
["Wilden Speer tragen"] = {
335803,
},
["Mograines Truppen"] = {
335804,
},
["Bastion der Archon"] = {
335805,
335806,
335809,
335816,
},
["[DNT] Shielded Charging"] = {
335808,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Kyrianerangriff"] = {
335813,
},
["Klarer Ton"] = {
335820,
335821,
335826,
},
["Anima Ring [DNT]"] = {
335823,
},
["Wildtier betören"] = {
335825,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Mograine befreien"] = {
335829,
},
["Ausrüstung benutzen"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Friedhof"] = {
335838,
383269,
383313,
1242218,
1263602,
},
["Kummerfluch"] = {
335840,
335851,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Zerfallende Illusion"] = {
335848,
335850,
},
["Amulett der Energetisierung"] = {
335849,
},
["Amulett der Stärkung 7"] = {
335852,
335854,
},
["Mittlerteleport"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Öl der ätherischen Kraft"] = {
335861,
},
["Sündenstein zerstören"] = {
335862,
},
["Sündensteinschlag"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Klagelied der Dämmerung"] = {
335875,
},
["Klammernder Befall"] = {
335881,
335882,
340648,
340649,
},
["Flattern!"] = {
335883,
},
["Temels Rückkehr"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Irdene Harmonie"] = {
335886,
382020,
1271104,
},
["Post Darkreach [DNT]"] = {
335887,
},
["Urzeitlicher Flutenkern"] = {
335889,
382045,
},
["Flug aus dem Dunkelvorstoß"] = {
335890,
},
["Gezeitentotem des Geistwandlers"] = {
335891,
335892,
404522,
404523,
},
["Jonats Naturfokus"] = {
335893,
335894,
347815,
},
["Urzeitliche Lavaauslöser"] = {
335895,
335896,
},
["Wolfsknochen des Hexendoktors"] = {
335897,
},
["Botenfresser"] = {
335898,
},
["Vermächtnis der Frosthexe"] = {
335899,
335901,
},
["Allied Forces [dnt]"] = {
335905,
},
["'Unerbittliche Anziehung' abbrechen"] = {
335906,
},
["Hauptgericht"] = {
335908,
},
["Dessert"] = {
335909,
},
["Nekrotischer Wirbel"] = {
335918,
},
["Netzformen"] = {
335919,
},
["Seelennetz reparieren"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Legt den Schwur ab"] = {
335923,
},
["Bund des Schleims"] = {
335926,
},
["Geisterhuhn auf dem Kopf"] = {
335929,
},
["Geschärftes Urteil"] = {
335930,
},
["Gefrierender Impuls"] = {
335938,
335955,
335956,
},
["Gefrierende Gliedmaßen"] = {
335946,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Verschlingender Ausstoß"] = {
335954,
335968,
},
["Macht des Primus"] = {
335958,
335959,
335961,
361409,
361667,
},
["Klammer"] = {
335962,
345955,
},
["Dunkelvorstoß abbrechen"] = {
335964,
},
["Blubbernde Pustel"] = {
335966,
},
["Melvin der Schüchterne"] = {
335969,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Seuchenlauslarve"] = {
335972,
},
["Barrikadenkollision beschwören"] = {
335973,
},
["Leichenlauslarve"] = {
335974,
},
["Leuchtfeuer des Mutes"] = {
335975,
},
["Schlemmende Larve"] = {
335977,
},
["Zuckendes Rückgrat"] = {
335979,
},
["Rückgrat"] = {
335980,
338057,
},
["Seuchenfieber"] = {
335982,
},
["Lebensfresserbeschwörung"] = {
335985,
},
["Randomize Guests: Group A [DNT]"] = {
335989,
},
["Randomize Guests: Group B [DNT]"] = {
335990,
},
["Randomize Guests: Group C [DNT]"] = {
335991,
},
["Randomize Guests: Group D [DNT]"] = {
335992,
},
["Seelennetz verzaubern"] = {
335993,
},
["Sprungdämmerpilz"] = {
335994,
335995,
},
["Glasiger Geistpilz"] = {
335996,
},
["Schwelender Zorn"] = {
335997,
336000,
336004,
336007,
336008,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Der Bußfertige"] = {
336009,
336011,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Kampf entfernen"] = {
336017,
},
["Mikromant"] = {
336020,
},
["Invertebratenöl"] = {
336021,
},
["Schlickfühler"] = {
336022,
},
["Boss 01 RP Charge to Dest"] = {
336023,
},
["Zehennagel"] = {
336024,
},
["Boss 01 RP Knock Down"] = {
336025,
},
["Läuternder Löschpilz"] = {
336026,
},
["Flüchtiger Flinkpilz"] = {
336027,
},
["Harter Herzpilz"] = {
336028,
},
["Mu'dud"] = {
336030,
338058,
},
["Fäulnisflüglerbrummer"] = {
336031,
},
["Unkontrolliertes Erbrechen"] = {
336033,
},
["Quest Tracker Ispiron"] = {
336035,
},
["Markzahn"] = {
336036,
},
["Kahler Fledderflügel"] = {
336038,
},
["Grauenhafter Fledderflügel"] = {
336039,
1263383,
},
["Herzpilzblähungen"] = {
336040,
},
["Knochenvernähter Fleischroc"] = {
336041,
338052,
},
["Bulliger Todesroc"] = {
336042,
},
["Geistpilzschwindel"] = {
336043,
},
["Flinkpilzkrankheit"] = {
336044,
},
["Räuberischer Seuchenroc"] = {
336045,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Pustulöser Ausstoß"] = {
336051,
336052,
336056,
},
["Barrikade zerstören"] = {
336053,
336634,
},
["Forstpirscher"] = {
336054,
},
["Überlebensfertigkeiten"] = {
336055,
},
["Pustulöse Lache"] = {
336057,
336134,
345630,
},
["Verwurzelte Erinnerungen"] = {
336059,
344931,
344932,
},
["Schleimansturm"] = {
336061,
336090,
336105,
},
["Lavarückstrom des Windsprechers"] = {
336063,
336065,
378268,
378269,
},
["Unbeirrbarer Abendläufer"] = {
336064,
},
["Reflektierende Wolke"] = {
336069,
},
["In Tasche stecken"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Kaal Statue Stop Intro Conversation"] = {
336081,
},
["Grashaal Statue Stop Intro Conversation"] = {
336089,
},
["Gormling in einer Tasche tragen"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["Geld her!"] = {
336095,
336113,
336198,
},
["Gefangenes Nebeltrugbild"] = {
336097,
},
["Monstrosität töten"] = {
336099,
336106,
},
["Barricade Ping"] = {
336100,
},
["Instabile Animakapsel"] = {
336108,
},
["Remove Guardian Aura From Player"] = {
336112,
},
["Dunkelschwingenansturm"] = {
336114,
336115,
},
["Staubschlag"] = {
336116,
359902,
359904,
359905,
},
["Ritualermächtigung"] = {
336117,
336119,
1289191,
1289234,
1307171,
},
["Gormbeutel tragen"] = {
336118,
},
["Gormone"] = {
336123,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Zerschmetternde Schockwelle"] = {
336137,
},
["I Dreamed a Dream: Client-Side Scene"] = {
336138,
},
["Behaltet die Schuhe im Auge!"] = {
336140,
},
["Schattenflammenprisma"] = {
336142,
336143,
},
["Gemächlicher Gang"] = {
336147,
343296,
},
["Makelloser Stil"] = {
336150,
},
["WQ aktiv"] = {
336152,
},
["Frosch in Tasche stecken"] = {
336156,
},
["Drakas Reserven"] = {
336157,
},
["Schneller Träger"] = {
336159,
},
["Expressdienst"] = {
336160,
},
["Dichter Nebel"] = {
336177,
349998,
433026,
1238883,
},
["Roben des Kollaborateurs"] = {
336178,
342094,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Schub der Verzweiflung"] = {
336183,
},
["Erlesene Zutaten"] = {
336184,
},
["Chopping (DNT)"] = {
336186,
},
["Einzelgängerische Beute"] = {
336190,
336258,
},
["Unvergesslicher Sieg"] = {
336191,
336642,
},
["Seelenmeisterschaft - Kunsthandwerker"] = {
336194,
},
["Seelenmeisterschaft - Architekten"] = {
336195,
},
["Seelenmeisterschaft - Animaweber"] = {
336196,
},
["Seelenmeisterschaft - Alle"] = {
336197,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["Basalteruption"] = {
336206,
},
["[DNT] Pull Player"] = {
336207,
},
["Mittlerfalle"] = {
336208,
336209,
},
["Schwur des Soldaten"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Duellform"] = {
336219,
336236,
},
["Anhänger: Wonnenschwinge"] = {
336220,
},
["Anhängerin: Dämmerblatt"] = {
336221,
},
["Duellantenstoß"] = {
336222,
},
["Anhängerin: Karynmwylyann"] = {
336223,
},
["Anhänger: Chalkyth"] = {
336224,
},
["Anhänger: Lloth'wellyn"] = {
336226,
},
["Anhängerin: Yira'lya"] = {
336227,
},
["Hallende Verzweiflung"] = {
336228,
},
["Duellantenschuss"] = {
336234,
},
["Klatsch verbreiten"] = {
336238,
336391,
336457,
},
["Wohltuender Schatten"] = {
336239,
336808,
336885,
},
["Kultivierter Gaumen"] = {
336243,
},
["Zeichen der Anerkennung"] = {
336245,
337470,
337471,
},
["Schleimiges Stampfen"] = {
336246,
},
["Mittelpunkt der Party"] = {
336247,
},
["Quest Tracker Blisswing"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Schleimwurf"] = {
336253,
468725,
},
["Dreckausstoß"] = {
336255,
},
["Quest Tracker Duskleaf"] = {
336259,
},
["Quest Tracker Karynmwylyann"] = {
336261,
},
["Quest Tracker Chalkyth"] = {
336263,
},
["Mord'rethar Aura"] = {
336264,
},
["Quest Tracker Lloth'wellyn"] = {
336265,
},
["Blitzkonzentration"] = {
336266,
336267,
336269,
373474,
373475,
},
["Ausbrechende Wut"] = {
336270,
},
["Teleportkugel beschwören"] = {
336275,
},
["Explosiver Ärger"] = {
336277,
336279,
},
["Erinnerungen bergen"] = {
336278,
},
["[DNT] Set World State: Boss 2"] = {
336280,
},
["[DNT] Player Tier Choice: Boss 2"] = {
336281,
},
["[DNT] Player Tier Choice: Boss 3"] = {
336286,
},
["[DNT] Player Tier Choice: Boss 4"] = {
336287,
},
["[DNT] Player Tier Choice: Boss 5"] = {
336288,
},
["[DNT] Player Tier Choice: Boss 6"] = {
336289,
},
["[DNT] Player Tier Choice: Boss 7"] = {
336290,
},
["[DNT] Player Tier Choice: Boss 8"] = {
336291,
},
["Signal zum Vorrücken"] = {
336293,
350204,
},
["[DNT] Player Tier Choice: Boss 9"] = {
336294,
},
["[DNT] Player Tier Choice: Boss 10"] = {
336295,
},
["[DNT] Set World State: Boss 3"] = {
336297,
},
["[DNT] Set World State: Boss 4"] = {
336298,
},
["[DNT] Set World State: Boss 5"] = {
336299,
},
["[DNT] Set World State: Boss 6"] = {
336300,
},
["[DNT] Set World State: Boss 7"] = {
336302,
},
["[DNT] Set World State: Boss 8"] = {
336303,
},
["[DNT] Set World State: Boss 9"] = {
336304,
},
["[DNT] Set World State: Boss 10"] = {
336305,
},
["Wildsamenwurzelfaser"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Blutschmauserspinnling"] = {
336311,
},
["Harmonischer Apparat"] = {
336314,
},
["Eiskalter Sturm"] = {
336316,
336318,
336319,
336321,
336380,
},
["Frisch geschlüpfte Spinnlinge"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
},
["Tubbins' Glücksteekanne"] = {
336325,
},
["Anima einlagern"] = {
336327,
336456,
336767,
345706,
347555,
360537,
360634,
},
["Bounding Shroom [DNT]"] = {
336329,
336330,
336331,
336333,
336335,
336336,
},
["[DNT] Ping Gormlings"] = {
336346,
338487,
339622,
339731,
342118,
342119,
342120,
342121,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Feuerenergie"] = {
336358,
374031,
},
["Schleime beschwören"] = {
336361,
},
["Großzügiges Geschenk"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["TP Credit"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Instabiles Aufputschmittel"] = {
336369,
},
["Kauterisierende Schatten"] = {
336370,
336373,
459990,
459992,
},
["Kritischer Widerstand"] = {
336371,
336372,
},
["Brennender Klumpen"] = {
336374,
},
["[DNT] Return Hammer"] = {
336375,
},
["Großzügiges Geschenk geben"] = {
336376,
},
["Schadensabwendung"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Instabile Stygia"] = {
336383,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Versiegelte Essenzsphäre"] = {
336387,
},
["Last der Reue"] = {
336388,
336404,
},
["Beschwören: Schubkarre"] = {
336403,
},
["Den Tod voraussehen"] = {
336409,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Qualität"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["Todesfunke"] = {
336412,
},
["Die Fackel der Herausforderung"] = {
336414,
},
["Legendary Crafting - Rune 01 (DNT)"] = {
336419,
},
["Legendary Crafting - Rune 02 (DNT)"] = {
336421,
},
["Legendary Crafting - Rune 03 (DNT)"] = {
336422,
},
["Legendary Crafting - Rune 04 (DNT)"] = {
336423,
},
["Legendary Crafting - Rune 05 (DNT)"] = {
336424,
},
["Legendary Crafting - Rune 06 (DNT)"] = {
336425,
},
["Legendary Crafting - Rune 07 (DNT)"] = {
336426,
},
["Legendary Crafting - Rune 08 (DNT)"] = {
336427,
},
["Legendary Crafting - Rune 09 (DNT)"] = {
336428,
},
["Legendary Crafting - Rune 10 (DNT)"] = {
336429,
},
["Legendary Crafting - Rune 11 (DNT)"] = {
336430,
},
["Legendary Crafting - Rune 12 (DNT)"] = {
336431,
},
["Legendary Crafting - Armor - Boots (DNT)"] = {
336432,
},
["Legendary Crafting - Armor - Bracers (DNT)"] = {
336433,
},
["Legendary Crafting - Armor - Chest (DNT)"] = {
336434,
},
["Legendary Crafting - Armor - Gloves (DNT)"] = {
336435,
},
["Legendary Crafting - Armor - Head (DNT)"] = {
336436,
},
["Legendary Crafting - Armor - Neck (DNT)"] = {
336437,
},
["Legendary Crafting - Armor - Ring (DNT)"] = {
336438,
},
["Legendary Crafting - Armor - Cloak (DNT)"] = {
336439,
},
["Legendary Crafting - Armor - Shoulder (DNT)"] = {
336440,
},
["Legendary Crafting - Armor - Waist (DNT)"] = {
336441,
},
["Die Flamme der Herausforderung entzünden"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Massenkristallisieren"] = {
336448,
},
["Bollwerk von Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Innerer Furor"] = {
336452,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Unerbittliche Kälte"] = {
336460,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Schattenkernölbrand"] = {
336463,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Pulsierender Lichtschild"] = {
336465,
336850,
},
["'Gefrorener Griff', Gespräch"] = {
336468,
},
["Sprung der Himmel"] = {
336470,
},
["Fröstelnder Kern"] = {
336472,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Hofatmosphäre"] = {
336483,
336484,
},
["Untotenknochenasche"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Geweihte Kerze"] = {
336489,
},
["Zufriedenheit der Gäste und Tribut"] = {
336490,
},
["Gesamtpunktzahl"] = {
336491,
},
["Getrocknete Feuerblume"] = {
336492,
},
["Makelloses Laubblatt"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Verbundene Schicksale"] = {
336496,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Quest Complete: Court Gossip [DNT]"] = {
336503,
},
["[DNT] Dummy Ping"] = {
336504,
340859,
350759,
350781,
450814,
460235,
465263,
467038,
1219693,
1221651,
1221656,
1221667,
1224347,
1224402,
1224518,
1250001,
},
["Auffüllen"] = {
336506,
},
["Kristalline Reflexion"] = {
336507,
336509,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Flasche erschaffen"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Kleine Verhexung"] = {
336514,
336519,
},
["Gnadenloses Schlitzen"] = {
336515,
},
["Maldraxxische Runenaxt"] = {
336516,
},
["50% erhöhter kritischer Schaden/erhöhte kritische Heilung, Test"] = {
336518,
},
["10% shadow bolt crit damage % modifier"] = {
336521,
},
["Eisiger Antrieb"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Kleine Verhexung abbrechen"] = {
336525,
},
["Kalkulierte Schläge"] = {
336526,
},
["Bonus: Frisierspiegel"] = {
336527,
},
["Bonus: Trainingsattrappen"] = {
336528,
},
["Bonus: Bonus 18"] = {
336529,
},
["Bonus: Bonus 19"] = {
336530,
},
["Bonus: Glitschi"] = {
336531,
},
["Bonus: Bonus 21"] = {
336532,
},
["Visionen von Graf Denathrius"] = {
336533,
},
["Bonus: Der festliche Hut des Festherolds"] = {
336534,
},
["Bonus: Bonus 24"] = {
336535,
},
["Bonus: Bonus 25"] = {
336536,
},
["Bonus: Bonus 26"] = {
336537,
},
["Bonus: Bonus 27"] = {
336538,
},
["Bonus: Bonus 28"] = {
336539,
},
["Bonus: Bonus 29"] = {
336540,
},
["Bonus: Bonus 30"] = {
336541,
},
["Griff der Tiefe"] = {
336543,
},
["Chronomagische Translokation"] = {
336545,
},
["Maldraxxischer Runenstab"] = {
336546,
346551,
},
["Geweihtes Silberglas"] = {
336549,
},
["Maldraxxische Runenklinge"] = {
336550,
},
["Animaleitung"] = {
336551,
336555,
},
["Läuterndes Starren"] = {
336559,
336561,
},
["Verschlingender Strahl"] = {
336560,
336599,
336631,
337492,
337494,
337495,
358116,
358117,
358118,
},
["Sengende Anima"] = {
336563,
},
["Hammer der Läuterung"] = {
336566,
},
["Disharmonisches Heulen"] = {
336567,
},
["Eisbiss"] = {
336569,
},
["Rechtschaffener Zorn"] = {
336578,
1225949,
1253060,
},
["Dörrhainsteinling"] = {
336586,
336587,
},
["Wedel des Erweckers"] = {
336588,
},
["Wacht der Königinnenwache"] = {
336592,
336595,
336791,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Koordinierte Offensive"] = {
336598,
336602,
},
["Störende Schreie"] = {
336601,
},
["Leitung entsperren"] = {
336604,
},
["Seelensieberwurzeln"] = {
336606,
336608,
336609,
336610,
},
["Schreckensarmbrust"] = {
336611,
},
["Abgenutzter Lederriemen"] = {
336612,
},
["Schutz des Winters"] = {
336613,
382424,
},
["Verdunkelter Funke"] = {
336615,
336619,
},
["Xuens Band"] = {
336616,
345690,
392986,
393058,
},
["Timer für den Gluthof"] = {
336617,
336620,
336622,
336623,
},
["Bollwerk der Loyalität"] = {
336618,
336621,
},
["9.0 Maldraxxische Zwirnspule tragen"] = {
336624,
},
["Foliant der Bezwungenen"] = {
336625,
},
["Schleimrohr"] = {
336626,
347552,
},
["Klingenzwirnspule beschwören"] = {
336627,
},
["Ewige Stangenwaffe"] = {
336628,
336629,
},
["Erdender Atem"] = {
336632,
336637,
336638,
342330,
},
["Verschlingender Riss"] = {
336641,
336833,
336835,
336837,
337493,
337497,
358085,
358086,
358091,
358093,
358105,
440311,
440313,
440314,
440315,
440316,
440317,
454783,
},
["Kalibrierter Sextant"] = {
336643,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Skelett beschwören: Bollwerkkollision"] = {
336645,
},
["Rissnova"] = {
336646,
336648,
336653,
336654,
},
["Angst vor der Niederlage"] = {
336652,
},
["Prüfung: Manischer Mortimer"] = {
336655,
},
["Wiedergeborener Phönix geht"] = {
336658,
},
["Befehl: Toben"] = {
336659,
},
["Ein neuer Freund"] = {
336665,
},
["[DNT] Torch Activated"] = {
336670,
336682,
336683,
336684,
336685,
},
["Interact - Grouper [DNT]"] = {
336672,
},
["[DNT] Summon Trap"] = {
336673,
362598,
},
["Prüfung: Athanos"] = {
336675,
},
["Förmliche Teekanne"] = {
336676,
336689,
},
["Stefans förmlicher Tee"] = {
336681,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Needs Tea [DNT]"] = {
336690,
},
["Struggling Fish [DNT]"] = {
336691,
},
["'Seelengestalt' erlernen"] = {
336692,
},
["Herausforderungsbanner"] = {
336694,
},
["Befördert"] = {
336695,
340344,
},
["ReverseCast: Challenge (JDA)"] = {
336696,
336698,
340347,
},
["Legeres Duell"] = {
336697,
},
["Maintain: Moonberry [DNT]"] = {
336699,
},
["Summon: Moonberry [DNT]"] = {
336700,
353106,
},
["Cancel Maintain Moonberry [DNT]"] = {
336701,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Widerwärtiger Abfall"] = {
336710,
336712,
336713,
336715,
341242,
},
["Gefährlicher Animabehälter"] = {
336711,
},
["Trank der Stärkung"] = {
336714,
},
["Lodernde Knochenplatte"] = {
336716,
},
["Buch der Rituale"] = {
336717,
336718,
336719,
},
["Ritual der Schwäche"] = {
336720,
},
["Ritual des Verfalls"] = {
336721,
},
["Ritual des Schicksals"] = {
336722,
},
["Credit - Got Large Candle Stub [DNT]"] = {
336723,
},
["Credit - Got Small Candle Stub [DNT]"] = {
336724,
},
["Credit - Got Candle Drip [DNT]"] = {
336725,
},
["Geistige Bande"] = {
336726,
338060,
},
["Energieerfüllter Pfeil"] = {
336728,
336729,
},
["Elementares Gleichgewicht"] = {
336730,
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Flammender Untergang des Himmelsbrechers"] = {
336734,
378310,
},
["Tief verwurzelte Elemente"] = {
336738,
378270,
},
["Erinnerung der Ahnen"] = {
336741,
},
["Nesingwarys Fallenapparat"] = {
336743,
336744,
378759,
378761,
},
["Lautlose elysische Glocke"] = {
336750,
},
["Wilder Speer"] = {
336753,
336754,
},
["Manifestation binden"] = {
336756,
},
["Borstige Wiederherstellung"] = {
336757,
},
["Destabilisierter Panzer"] = {
336758,
337258,
},
["Dornenholzstab"] = {
336760,
},
["Berührung der Qual"] = {
336763,
},
["Jadeband"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["Erdende Woge"] = {
336777,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Schlüssel des Todessprechers"] = {
336784,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Corpse Tickler Launch to Player"] = {
336790,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Lähmender Fluss"] = {
336796,
336797,
336799,
},
["Taxi nach ganz oben"] = {
336800,
342640,
},
["Befallender Riss"] = {
336801,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Hohler Biss"] = {
336803,
355214,
},
["Flüchtiger Ausstoß"] = {
336804,
1236932,
1236933,
1237072,
1237074,
1243618,
},
["Raue Klauen"] = {
336810,
},
["Schlingendes Schmettern"] = {
336811,
},
["Prächtiger Nebel"] = {
336812,
388020,
},
["Beschädigte Ausrüstung"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Alphabefehl"] = {
336819,
378743,
},
["Seelen befreien"] = {
336820,
},
["Höllische Kaskade"] = {
336821,
336832,
},
["Kobrastich des Flammenschürers"] = {
336822,
336826,
},
["Entkräftendes Schmettern"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Tödlicher Hunger"] = {
336838,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Flamme der Schlacht"] = {
336841,
346746,
},
["Teufelsrisse"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Durchbohrende Fänge des Rylakjägers"] = {
336844,
336845,
},
["Herbeigezaubertes Abbild"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["9.0 Archäologiemacht"] = {
336848,
},
["Zielsicherheit der Adlerkralle"] = {
336849,
336851,
389449,
389450,
},
["Meisterflamme"] = {
336852,
},
["Stärkende Zutaten"] = {
336853,
336874,
},
["Verschlingender Kollaps"] = {
336854,
337496,
345636,
},
["Ping Tender"] = {
336855,
},
["Teuflische Waffen"] = {
336857,
336859,
1263935,
1263938,
},
["Besessener Spion"] = {
336860,
},
["Schlagendes Herz einer Monstrosität"] = {
336864,
336865,
336871,
},
["Glutfokus"] = {
336866,
},
["Täuschung des Schlangenpirschers"] = {
336870,
378888,
},
["Arkanes Genie"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Geheimnisse der unablässigen Wacht"] = {
336878,
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Verweilende Taubheit"] = {
336884,
336887,
},
["Netherpräzision"] = {
336886,
336889,
383782,
383783,
},
["Beschwörungsformel des Willensbrechers"] = {
336888,
},
["Schwindelerregende Akrobatik"] = {
336890,
336891,
},
["Erschreckendes Chaos"] = {
336893,
},
["Zwillinge der Sonnenpriesterin"] = {
336897,
373466,
},
["Mal des Scharfschützen"] = {
336898,
},
["Verwirrende Stöße des Rylakjägers"] = {
336901,
},
["Injektoren für latentes Gift"] = {
336902,
336903,
336904,
},
["Chelra der Klingenwall"] = {
336905,
336906,
},
["Knochenfragmente des Schlächters"] = {
336907,
336908,
347827,
},
["Der Festherold"] = {
336909,
},
["Gebäude: Gräberbecken"] = {
336912,
},
["Gebäude: Wachstube"] = {
336913,
347294,
},
["Personal: Gräberdekorateure"] = {
336914,
},
["Personal: Bühnencrew"] = {
336916,
},
["Personal: Botschafter"] = {
336918,
336937,
339146,
339147,
},
["Personal: Kellner"] = {
336925,
},
["Personal: Türsteher"] = {
336932,
},
["Adventures Debug - Revendreth"] = {
336944,
336989,
},
["Adventures Debug - Bastion"] = {
336954,
338323,
},
["Aktiver Vulkan"] = {
336955,
336956,
337156,
337188,
337196,
337198,
337199,
338289,
},
["Inaktive Vulkane"] = {
336957,
},
["Inaktiver Vulkan"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Glutspucke"] = {
336964,
},
["Animaderwisch"] = {
336966,
336968,
337009,
337013,
337269,
341643,
345655,
345656,
345658,
345659,
345660,
345661,
},
["Aus der Asche"] = {
336967,
336969,
342344,
369897,
369898,
369901,
377927,
377928,
377929,
377930,
377931,
377932,
410740,
410743,
1249722,
1249723,
1249724,
},
["Blendende Falle"] = {
336971,
336975,
336991,
},
["Andersweltliches Kreischen"] = {
336972,
346652,
},
["Kreischender Wahnsinn"] = {
336974,
},
["Bonus: Begrüßer"] = {
336980,
},
["Bonus: Vorspeisen"] = {
336981,
},
["Bonus: Animaverkostung"] = {
336982,
},
["Bonus: Gemütliche Sessel"] = {
336983,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Aufwertung: Gästeliste"] = {
336986,
336987,
336988,
},
["Enthüllte Anima"] = {
336990,
},
["Disziplin des Hains"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Gabe des Lichs"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Energiegriff"] = {
337006,
337679,
337711,
341713,
},
["Schlummer der Träumerin"] = {
337014,
},
["Animasamen"] = {
337015,
337024,
337175,
344447,
},
["Twigin Vehicle Enter"] = {
337019,
337740,
337895,
},
["Dunkler Regen"] = {
337021,
337026,
337027,
337028,
337029,
},
["[DNT] Cosmetic - Purity Beam 01"] = {
337022,
},
["[DNT] Cosmetic - Purity Beam 02"] = {
337023,
},
["[DNT] Bron Vehicle"] = {
337025,
343529,
},
["Sündenherz"] = {
337031,
},
["[DNT] Cosmetic - Purity Beam 03"] = {
337033,
},
["(DNT) Mikanikos FX Aura"] = {
337034,
344027,
},
["[DNT] Cosmetic - Lysonia Beam 01"] = {
337035,
},
["Animavortex"] = {
337036,
337115,
337118,
341649,
344443,
},
["Wissensgewinn"] = {
337039,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Wissen des Ritualisten"] = {
337041,
},
["Dornentransformation"] = {
337042,
},
["Relikt der dämonischen Synergie"] = {
337057,
337060,
},
["Zorn der Aufgestiegenen"] = {
337058,
},
["Venthyrklassenfähigkeit"] = {
337059,
},
["Bereichszugangssperre"] = {
337062,
},
["Aschegeschosssalve"] = {
337063,
},
["Vergessene Stimme"] = {
337064,
},
["Todesschemensalve"] = {
337072,
},
["Mikanikos' Gunst"] = {
337076,
},
["Mikanikos' Hochachtung"] = {
337077,
},
["Flinker Transfer"] = {
337078,
337079,
},
["Mikanikos' Gabe"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Einhüllende Resonanz"] = {
337082,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Akrobatisches Abrollen"] = {
337084,
},
["Erlass: Mikanikos' Gabe"] = {
337086,
},
["Entzogene Bösartigkeit"] = {
337087,
337090,
},
["Erlass: Mikanikos' Hochachtung"] = {
337088,
},
["Erlass: Mikanikos' Gunst"] = {
337089,
},
["Mondbeeres Gunst"] = {
337091,
},
["Mondbeeres Hochachtung"] = {
337092,
},
["Farbe"] = {
337093,
},
["Mondbeeres Gabe"] = {
337095,
},
["Pikende Dornenranken"] = {
337098,
},
["Belebung der aufgehenden Sonne"] = {
337099,
337101,
},
["Überwältigendes Klagelied"] = {
337102,
337109,
337112,
337121,
},
["Erlass: Lady Mondbeeres Gabe"] = {
337103,
},
["Erlass: Mondbeeres Hochachtung"] = {
337104,
},
["Erlass: Mondbeeres Gunst"] = {
337105,
},
["Ewige Agonie von Azj'Aqir"] = {
337106,
},
["Schreckensblitzsalve"] = {
337110,
},
["Animasturm"] = {
337116,
337117,
362132,
362135,
364868,
365180,
365181,
365191,
366232,
366233,
366234,
},
["Brühendes Gebräu"] = {
337119,
383698,
},
["Bösartiger Zorn"] = {
337122,
337125,
387013,
387014,
},
["Kryostase"] = {
337123,
382292,
},
["Notiz erschaffen"] = {
337127,
},
["Neuer Rekrut"] = {
337129,
342978,
},
["Todesschemen"] = {
337131,
},
["Prüfung: Echthra"] = {
337133,
},
["Himmlischer Enthusiasmus"] = {
337134,
},
["Implosives Potenzial"] = {
337135,
337139,
},
["Umgeleitete Energie"] = {
337136,
337137,
382270,
382272,
},
["Schreckensruf des grimmigen Inquisitors"] = {
337141,
337142,
342997,
},
["Eurydeas Amulett"] = {
337143,
337150,
},
["Gunst der Gräfin"] = {
337145,
},
["Mächte des gehörnten Alptraums"] = {
337146,
},
["Hochachtung der Gräfin"] = {
337147,
},
["Gabe der Gräfin"] = {
337148,
},
["Erlass: Gabe der Gräfin"] = {
337151,
},
["Erlass: Hochachtung der Gräfin"] = {
337152,
},
["Erlass: Gunst der Gräfin"] = {
337153,
},
["Nervenzerreißender Fokus"] = {
337154,
337155,
384042,
384043,
},
["Kummervolles Lied"] = {
337157,
},
["Volcano Cosmetic"] = {
337158,
},
["Brennender Kern der Spinnenbedrohung"] = {
337159,
337161,
},
["Tiefen des Wahnsinns"] = {
337162,
383922,
},
["Flicktisch beschwören"] = {
337165,
},
["Glut der Azj'Aqir"] = {
337166,
},
["Wahnsinn der Azj'Aqir"] = {
337169,
337170,
387400,
387409,
387413,
387414,
},
["Quest Complete: Ember Court Scenario [DNT"] = {
337171,
},
["Behälter des dunklen Willens"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["Ich bin ein Vogel"] = {
337179,
1231331,
},
["'Ich bin ein Vogel' abbrechen"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Kyrianerklassenfähigkeit"] = {
337187,
},
["Endloser Kummer"] = {
337189,
},
["Nekrolordklassenfähigkeit"] = {
337190,
},
["Nachtfaeklassenfähigkeit"] = {
337191,
339043,
},
["Mal der Magi"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Legende des Kranichs"] = {
337201,
},
["Arkaner Auftrieb"] = {
337202,
},
["Speer der Verbannung"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Geschmolzener Ansturm"] = {
337211,
337277,
},
["Screen FX"] = {
337213,
},
["Ping First Cave Clones"] = {
337216,
},
["Cosmetic Wall Busting"] = {
337219,
337233,
337236,
},
["Parasitäre Besänftigung"] = {
337220,
337235,
},
["Halbvergrabene Seele beschwören"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Flammenzuwachs"] = {
337224,
},
["Yu'lons Flüstern"] = {
337225,
337267,
337268,
388038,
388040,
388044,
},
["Verzerrende Agonie"] = {
337227,
},
["Adventures Debug - All"] = {
337229,
},
["Warlord Boss - PvP Mechanic - Loser Emote"] = {
337230,
},
["Adventures Debug - Maldraxxus"] = {
337232,
341313,
},
["Cancel Phase Shift & Cancel Bird"] = {
337234,
},
["Verbindung"] = {
337237,
337385,
337391,
337396,
1237007,
1302550,
},
["Vitalität trennen"] = {
337238,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Kunstwerk des Erzmagiers"] = {
337240,
337244,
},
["Nährendes Chi"] = {
337241,
337242,
387765,
387766,
},
["REUSE ME [DNT]"] = {
337243,
},
["Eisblocker"] = {
337248,
342056,
},
["Parasitäre Lähmung"] = {
337249,
337251,
},
["Ausweichender Schritt"] = {
337250,
343764,
},
["Parasitäre Kontrolle"] = {
337253,
337255,
},
["Statue der Steinlegion (Männlich)"] = {
337256,
},
["Sturm des Lichtbringers"] = {
337257,
383396,
383427,
423591,
},
["Marsch mit dem Ochsen"] = {
337264,
387219,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Glut der diabolischen Gewandung"] = {
337272,
},
["Mordretha Floor Test"] = {
337274,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Überprüfer hinzufügen"] = {
337283,
},
["Schlag voller Klarheit"] = {
337286,
},
["Sturmbräus letztes Fass"] = {
337288,
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Mächtiger Ausschank"] = {
337290,
337994,
},
["Kondensator des letzten Kaisers"] = {
337292,
392989,
1248213,
},
["Tolle Rolle"] = {
337294,
388810,
},
["Knochenmarkhopfen"] = {
337295,
392987,
},
["Tödliche Berührung"] = {
337296,
394123,
450832,
},
["Freude des Beschwörers"] = {
337298,
338321,
388661,
388663,
},
["Verzauberte Reflexionen"] = {
337301,
},
["Grausame Verachtung"] = {
337302,
383885,
},
["Weg der Fae"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Nekrotische Verseuchung"] = {
337307,
337308,
337309,
337311,
337312,
337316,
337318,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Gormproteinschub"] = {
337317,
},
["Gormquicheplatte"] = {
337319,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Meisterhafte Taktiken"] = {
337322,
337323,
337324,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Fluoreszenz"] = {
337327,
},
["Bestrahlter Schleim"] = {
337328,
},
["Hyperreaktiver Schleim"] = {
337329,
343566,
343567,
343572,
343576,
},
["Kreiseffekt"] = {
337330,
338839,
},
["Kreiseffekt abbrechen"] = {
337331,
},
["Rauschende Tigerklaue"] = {
337332,
393049,
},
["Entropische Wut"] = {
337333,
},
["Kiefers Himmelsgriff"] = {
337334,
337340,
344021,
358759,
},
["Himmelsgrifferschöpfung"] = {
337341,
},
["Chiexplosion"] = {
337342,
393056,
},
["Umwölkter Fokus"] = {
337343,
337476,
},
["Dreifachhauen"] = {
337349,
},
["Sechseckgitter"] = {
337355,
},
["Abscheulichkeit"] = {
337357,
},
["Prüfung: Kalisthene"] = {
337360,
},
["Todessplitter"] = {
337362,
337364,
337369,
337480,
339350,
339352,
339354,
339355,
342665,
},
["Fügsamkeit"] = {
337363,
348242,
},
["Inaktiver Zenturionenkern"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Geschmolzenes Phaedrum"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Einheit aufladen"] = {
337376,
},
["Kräftige Fee"] = {
337378,
},
["Verkümmerte Fee"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Fleischformung erlernen"] = {
337388,
},
["Thronräuberin Simona am Finsterwallturm treffen"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Seelenrisse"] = {
337397,
344781,
344856,
},
["Credit: \"Granny\" Slain (Backup)"] = {
337398,
},
["Credit: \"Nelwyn\" Confronted (Backup)"] = {
337400,
},
["Credit: Mire Tricksters Slain (Backup)"] = {
337401,
},
["Leben"] = {
337402,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Drustblütenummantelung"] = {
337405,
},
["Credit: Continued Down Road 1 (Backup)"] = {
337409,
},
["Credit: Speak With Upset Sylvar (Backup)"] = {
337410,
},
["Steinerne Verbindung"] = {
337412,
337465,
337467,
},
["Atem des Enders"] = {
337414,
},
["Herabstürzendes Eis"] = {
337415,
337416,
337417,
337418,
},
["Schattensplitterzorn"] = {
337419,
},
["Mentor rekrutiert"] = {
337421,
},
["Schattensplitterhieb"] = {
337422,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Gitter bewerten"] = {
337425,
337572,
337573,
337574,
340865,
},
["Unbearbeitete Pfeilspitzen"] = {
337426,
},
["Bündel Pirscherpfeilspitzen"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Rettet Gefangene"] = {
337442,
},
["Boss gefangen"] = {
337443,
},
["AICast: Queue (Tutorial) [DNT]"] = {
337447,
},
["Credit (DNT)"] = {
337449,
344959,
345941,
457956,
467577,
468056,
},
["Trapped FX"] = {
337453,
},
["Blume verschlingen"] = {
337457,
},
["Beschwören: Schlammbeckensammler"] = {
337461,
},
["Einblendungseffekt"] = {
337464,
},
["Zersplitternde Lanze Convo 01"] = {
337468,
},
["Zersplitternde Lanze Convo 02"] = {
337469,
},
["Träne des Morgens"] = {
337473,
337992,
337993,
387991,
387994,
387995,
},
["Graniteruption"] = {
337474,
428703,
428706,
428709,
},
["X'anshi, Rückkehr von Erzbischof Benedictus"] = {
337477,
},
["Splitterschüsse"] = {
337478,
337479,
339349,
},
["Xuens Schlachtrüstung"] = {
337481,
392993,
},
["Jadezündung"] = {
337483,
392979,
},
["Klagelied von Orophea"] = {
337485,
337486,
},
["Prüfung: Azaruux"] = {
337488,
},
["Zerstörendes Schmettern"] = {
337491,
},
["Halt erbitten"] = {
337499,
},
["Stock in Speichen"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Kollektive Qual"] = {
337504,
390152,
},
["Taste Test"] = {
337505,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Explosiver Animavorrat"] = {
337508,
},
["Blutiger Stich"] = {
337510,
398677,
},
["Glutlichtblitz"] = {
337511,
},
["Glutlichtlaterne"] = {
337512,
},
["Pergamentsturm"] = {
337513,
337530,
337531,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Immerflamme"] = {
337516,
},
["Ewigflammenlaterne"] = {
337517,
},
["Plötzliche Einsicht"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Schrei des Beobachters"] = {
337520,
},
["Toast: Crasher 2 (Boss) [DNT]"] = {
337521,
},
["Toast: Crasher 2 (Bar Fill) [DNT]"] = {
337522,
},
["Toast: Crasher 3 (Boss) [DNT]"] = {
337523,
},
["Toast: Crasher 3 (Bar Fill) [DNT]"] = {
337524,
},
["Toast: Crasher 4 (Boss) [DNT]"] = {
337525,
},
["Toast: Crasher 4 (Bar Fill) [DNT]"] = {
337526,
},
["Toast: Crasher 5 (Boss) [DNT]"] = {
337527,
},
["Toast: Crasher 5 (Bar Fill) [DNT]"] = {
337528,
},
["Halbriesenermächtigung"] = {
337532,
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Dunkelblicksegen"] = {
337534,
350726,
389708,
391345,
},
["Adretter Zylinder"] = {
337535,
},
["Swimsuit [DNT]"] = {
337536,
},
["Muck Jump Visuals [DNT]"] = {
337537,
},
["Delay Toggle (5 Min) [DNT]"] = {
337538,
},
["Gesetzlosenflagge"] = {
337540,
},
["Teufelsflammenverstärkung"] = {
337545,
337546,
389705,
393009,
},
["Vertrauenswürdige Puppe"] = {
337554,
},
["Rosa Puppe"] = {
337555,
},
["Geschmolzener Zorn"] = {
337557,
1258843,
},
["Chaotische Klingen"] = {
337567,
408122,
},
["Shaohaos Macht"] = {
337570,
},
["Chienergie"] = {
337571,
393057,
},
["Neue Fee"] = {
337575,
342612,
342613,
345434,
345685,
},
["Feenpflege"] = {
337582,
},
["Staubige Aura"] = {
337583,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["Der Steinschutz"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["Das Wahnsinnige Paragon"] = {
337594,
},
["Alptraumhaftes Heulen"] = {
337598,
337635,
337640,
339367,
},
["Uthers Hingabe"] = {
337600,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Ansids Bombe"] = {
337604,
},
["Ansids Sprengstoff"] = {
337605,
},
["Ladung scharf gemacht"] = {
337606,
},
["Animaliebhaber"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Detonationsladung"] = {
337610,
},
["Unausweichliche Konsequenzen"] = {
337612,
337816,
1234963,
},
["Unsteter Heuler"] = {
337613,
348027,
356914,
},
["Unstetes Heulen"] = {
337614,
348029,
356915,
},
["Kopiert mich"] = {
337615,
},
["Phylakterium der Schmerzen"] = {
337618,
},
["Polierter kyrianischer Schild"] = {
337619,
},
["Instabile Form"] = {
337620,
337622,
347980,
347981,
378965,
1277301,
},
["Befleckter kyrianischer Schild"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Neugeschmiedeter kyrianischer Schild"] = {
337626,
},
["Macht: Schmerz"] = {
337627,
337692,
},
["Phylakterium des Leidens"] = {
337628,
},
["Macht: Leid"] = {
337630,
337693,
},
["Phylakterium des Todes"] = {
337632,
},
["Macht: Tod"] = {
337634,
337695,
},
["Phylakterium der Zerstörung"] = {
337636,
},
["Macht: Zerstörung"] = {
337637,
337696,
},
["Schwung des Frontkämpfers"] = {
337638,
345046,
383314,
403081,
416869,
},
["Finnans Glück"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Instabiler Untergrund"] = {
337643,
344502,
},
["Brüchiger Knochenstaub"] = {
337645,
337646,
},
["Überwältigende Trübsal"] = {
337648,
},
["Großer nekrotischer Blitz"] = {
337649,
342867,
},
["Wort des Leidens"] = {
337650,
},
["Energieerzeugung"] = {
337652,
},
["Abhärtung der Tirnenn"] = {
337654,
},
["Der fünfte Schädel"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["Knochensturm!"] = {
337659,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Durchscheinendes Abbild"] = {
337661,
337662,
373446,
373447,
},
["Finale Zerstörung"] = {
337664,
},
["Gefahren ausgesetzt"] = {
337666,
344742,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Unentrinnbare Hinrichtung"] = {
337677,
},
["Anmutige Bewegung"] = {
337678,
343988,
390620,
},
["Das Richturteil des Magistrats"] = {
337681,
337682,
},
["Unbeständiger Teufelskern"] = {
337685,
},
["Fragmentierte Rückkopplung"] = {
337686,
},
["Teleport: Obere Ebene"] = {
337688,
},
["Teleport: Untere Ebene"] = {
337689,
},
["Beute unterjochen"] = {
337690,
337691,
},
["Butlervertrag"] = {
337694,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Eisige Abhärtung"] = {
337704,
},
["Yeros Dialog"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Großzügige Seele"] = {
337715,
337716,
373452,
373453,
},
["Herzsuchender Fangzahn"] = {
337719,
337720,
337721,
348048,
348049,
348050,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Energieleitung"] = {
337724,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Geladener Ausstoß"] = {
337726,
359313,
},
["Kerims Amulett der Verletzung"] = {
337728,
},
["Kerims Verletzung"] = {
337729,
},
["Ionisierte Kugel"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Fächer der Verwüstung"] = {
337734,
337735,
337758,
337769,
337776,
337975,
341868,
341869,
341870,
341901,
342142,
346723,
346724,
346725,
},
["[DNT] Taming Complete"] = {
337736,
},
["[DNT] Place Runic Keystone"] = {
337737,
},
["Steinzorn"] = {
337738,
},
["Steinbrechercombo"] = {
337739,
339645,
},
["Ekelhafter Schwall"] = {
337742,
337743,
337744,
},
["Feuriger Schwefel"] = {
337745,
337753,
337755,
337756,
337760,
337761,
345154,
},
["Inspiration des Lichts"] = {
337748,
337749,
373450,
},
["Rissiger Phantasmaköder"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Fledderflügel zähmen"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Macht den Anderen"] = {
337762,
},
["Verstärkter Panzer"] = {
337764,
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Verstärktes Ködergehäuse"] = {
337765,
},
["Amulett der Schnelligkeit"] = {
337766,
337794,
338384,
},
["Lichtsplitterexplosion"] = {
337768,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Infloreszenz des Sonnenbrunnens"] = {
337777,
392907,
398901,
},
["Kyrianer werden"] = {
337779,
360992,
},
["Nekrolord werden"] = {
337781,
361033,
},
["Venthyr werden"] = {
337782,
361039,
},
["Nachtfae werden"] = {
337784,
361041,
},
["Schmerztransformation"] = {
337786,
337787,
372991,
372994,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Entfesselter Schemen"] = {
337789,
},
["Verherrlichung"] = {
337790,
373042,
},
["Kahlrasiert"] = {
337791,
},
["Voller Haarschopf"] = {
337792,
},
["Nach hinten geschmiert"] = {
337795,
},
["Stachelig"] = {
337796,
},
["Kappe drauf"] = {
337797,
},
["Nackte Brust"] = {
337798,
},
["Moraapirschereffekte"] = {
337799,
},
["Kurzärmliges Hemd"] = {
337800,
},
["Langärmliges Hemd"] = {
337801,
},
["Schwarzer Farbstoff"] = {
337802,
},
["Blauer Farbstoff"] = {
337803,
},
["Grüner Farbstoff"] = {
337804,
},
["Roter Farbstoff"] = {
337805,
},
["Blauer Pigmentfarbstoff"] = {
337806,
},
["Grüner Pigmentfarbstoff"] = {
337807,
},
["Violetter Pigmentfarbstoff"] = {
337808,
},
["Seele quälen"] = {
337809,
338063,
340586,
345024,
345025,
346990,
},
["Roter Pigmentfarbstoff"] = {
337810,
},
["Fortwährender Geist"] = {
337811,
},
["Schattenbrecher, der Sonnenaufgang"] = {
337812,
337815,
},
["Nordquadrant"] = {
337813,
},
["Ostquadrant"] = {
337814,
},
["Südquadrant"] = {
337817,
},
["Westquadrant"] = {
337818,
},
["Schemen beschwören"] = {
337820,
337821,
},
["Beschleunigte Kälte"] = {
337822,
},
["Crowd (DNT)"] = {
337823,
344879,
350802,
359966,
},
["[DNT] Taming Step Credit"] = {
337826,
},
["Verängstigt und panisch"] = {
337827,
},
["[DNT] Announce Soothe"] = {
337828,
},
["[DNT] Announce Hold"] = {
337829,
},
["[DNT] Announce Praise"] = {
337830,
},
["Graviertes Siegel des heiligen Rächers"] = {
337831,
},
["Das geht vielleicht in Ordnung"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Schlüsselsteinkarte festlegen: Die Nekrotische Schneise"] = {
337836,
},
["Gut festhalten"] = {
337837,
},
["Zuflucht des Unermüdlichen Beschützers"] = {
337838,
},
["Schlüsselsteinkarte festlegen: Seuchensturz"] = {
337839,
},
["Schlüsselsteinkarte festlegen: Die Nebel von Tirna Scithe"] = {
337840,
},
["Schlüsselsteinkarte festlegen: Hallen der Sühne"] = {
337841,
},
["Schlüsselsteinkarte festlegen: Spitzen des Aufstiegs"] = {
337843,
},
["Schlüsselsteinkarte festlegen: Das Theater der Schmerzen"] = {
337844,
},
["Schlüsselsteinkarte festlegen: Die Andre Seite"] = {
337845,
},
["Schlüsselsteinkarte festlegen: Die Blutigen Tiefen"] = {
337846,
},
["Bollwerk des Rechtschaffenen Zorns"] = {
337847,
337848,
},
["Herrschaft der Endlosen Könige"] = {
337850,
},
["Herrschaft der Uralten Könige"] = {
337852,
},
["Flammenumhang"] = {
337859,
338600,
343026,
},
["Zentraler Quadrant"] = {
337860,
},
["Quadranten einrichten"] = {
337861,
},
["Strategie: Flankieren"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["Entfesselter Pyroklasmus"] = {
337865,
343025,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Steuerungsgerät"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Darion beschwören"] = {
337870,
},
["Gräberweltquest abgeschlossen"] = {
337873,
},
["Entropischer Fokus"] = {
337874,
337876,
},
["Leerenvernichter"] = {
337875,
},
["\"Geheimwaffe\" anwenden"] = {
337877,
},
["Kampffließzustand"] = {
337883,
},
["Ausdörrende Seuche"] = {
337884,
},
["Steuerungsmaßnahmen aktivieren"] = {
337885,
},
["[DNT] Bron Spawn Spell"] = {
337886,
},
["[DNT] Send Event: Fight Lost"] = {
337888,
},
["[DNT] Teleport Safety"] = {
337890,
344643,
344648,
},
["Schnelle Buße"] = {
337891,
372997,
},
["Fleisch"] = {
337892,
340376,
},
["Hack und Fleisch"] = {
337893,
337894,
},
["Stygiabelebung"] = {
337896,
},
["Stygiaerfüllt"] = {
337897,
},
["Flüchtige Existenz"] = {
337899,
337904,
346489,
346492,
},
["Leerennarbe"] = {
337900,
1304949,
1304950,
1304951,
},
["Leerennarben"] = {
337901,
337902,
337903,
},
["Mittlerportal"] = {
337905,
},
["Strategie: Enge Formation"] = {
337907,
337910,
337911,
338153,
},
["Verstärkte Zombifizierung"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Fokussierte Besserung"] = {
337914,
337939,
372354,
372355,
},
["Versuchsobjekt beschwören"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Instabile Düsternis"] = {
337918,
337919,
337920,
337922,
},
["Mordsurlaub"] = {
337921,
338056,
},
["Wirkstarke Säuredrüse"] = {
337927,
337928,
348025,
348026,
355602,
355603,
},
["ACHTUNG: Kontrolle instabil"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Vernichtender Stoß"] = {
337934,
337936,
},
["Schwerfällige Gestalt"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Flug zum Tremaculum"] = {
337944,
344167,
},
["Resonierende Worte"] = {
337947,
337948,
372309,
372313,
},
["Credit - Activated Right Pylon [DNT]"] = {
337949,
},
["Credit - Activated Left Pylon [DNT]"] = {
337951,
},
["Hunger nach Fleisch"] = {
337952,
},
["Mentale Erholung"] = {
337954,
337956,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Flug zum Bestienlabyrinth"] = {
337962,
},
["Astralschutz"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Mutiger Aufstieg"] = {
337966,
},
["Hyperlichtstrahl"] = {
337967,
346639,
},
["Gehärtete Knochen"] = {
337972,
337973,
},
["Erfrischende Wasser"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Steingeborenen beschwören"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Schwärende Transfusion"] = {
337979,
},
["Todesumarmung"] = {
337980,
},
["Vitalzuwachs"] = {
337981,
337984,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Ritual des Fleisches"] = {
337987,
},
["Immerfrost"] = {
337988,
337989,
376938,
376974,
},
["Flugnetzwerk"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Ausbrechender Zorn"] = {
337995,
},
["Explosive Wut"] = {
337996,
337997,
413584,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Xennirs Verstohlenheit"] = {
338006,
},
["Geschmolzene Woge"] = {
338008,
338010,
338020,
},
["Absorbierender Strahl"] = {
338016,
},
["Funkelnde Verschiebung"] = {
338017,
338112,
338114,
},
["Einsamer Schutz"] = {
338018,
},
["Bron beschwören"] = {
338021,
338132,
},
["Reizender Mottenstaub"] = {
338023,
338024,
338027,
},
["Schimmernder Flügelumhang"] = {
338029,
},
["Rauchpfeil"] = {
338031,
338032,
},
["Donnernde Pfoten"] = {
338033,
338036,
378075,
378076,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Einsame Meditation"] = {
338035,
},
["Konstruktkörper: \"Eisenphillip\""] = {
338037,
},
["Nebelhafter Schleier"] = {
338038,
},
["Konstruktkörper: \"Guillotine\""] = {
338039,
},
["Konstruktkörper: \"Sabrina\""] = {
338040,
},
["Einsamer Geist"] = {
338041,
},
["Kraft der Totems"] = {
338042,
381867,
},
["Konstruktkörper: \"Naxx\""] = {
338043,
},
["Weltzerbrechen"] = {
338044,
},
["Animasamenlicht"] = {
338045,
},
["Bindungen des Wohlbefindens"] = {
338046,
342173,
},
["Animasamen tragen"] = {
338047,
},
["Spirituelle Resonanz"] = {
338048,
},
["Mörderische Einäscherung"] = {
338049,
},
["Befehl der Aufseherin"] = {
338051,
338053,
},
["Verkrüppelnde Verhexung"] = {
338054,
338055,
},
["Sack mit Leckerlis für Twigin"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["Steinfleischfigur"] = {
338062,
338065,
338066,
347982,
347983,
347984,
},
["[DNT] Frozen Ground Initial Pool"] = {
338064,
},
["General Draven rufen"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Gruuls zertrümmerter Zehennagel"] = {
338072,
338076,
},
["Konzentrierter Zweifel"] = {
338080,
},
["[DNT] Initial Blistering Pool"] = {
338082,
},
["General Draven rufen, Gespräch"] = {
338087,
},
["Flüchtiger Wind"] = {
338089,
338093,
},
["Gehärtete schwere Klinge"] = {
338090,
},
["Weiche schwere Klinge"] = {
338091,
},
["Stolzerfüllte Handschellen"] = {
338094,
},
["Gehärtete Handfesselketten"] = {
338095,
},
["Weiche Handfesselketten"] = {
338096,
},
["Bindungsmanschetten"] = {
338097,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Ardenapfelkuchen"] = {
338100,
},
["Haferkuchenkruste"] = {
338101,
},
["Ardenapfelscheiben"] = {
338102,
},
["Immun gegen 'Ablenken'"] = {
338104,
},
["Provosteneintopf"] = {
338105,
},
["Graserknochenbrühe"] = {
338106,
},
["Gewürfeltes Gemüse"] = {
338107,
},
["Diener der Seuche"] = {
338109,
},
["Spinnendörrfleisch"] = {
338110,
},
["Dickes Spinnenfleisch"] = {
338113,
},
["Glutsoße"] = {
338115,
},
["Fleisch am Spieß"] = {
338116,
},
["Scharf angebratene Koteletts"] = {
338117,
},
["Zielsicherer Speer"] = {
338121,
},
["Unzerbrechlicher Kristall"] = {
338123,
},
["Ewigflammenfackel"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Niedrige Energie"] = {
338134,
},
["Ritual der Seelenverfolgung"] = {
338135,
338136,
338143,
},
["Versengte Leidenschaften"] = {
338138,
338140,
338141,
347687,
347688,
386954,
386956,
386959,
386963,
386965,
},
["Einsame Ermächtigung"] = {
338142,
},
["Summon Dogs [DNT]"] = {
338144,
342268,
342269,
},
["[DNT] Ping Group to Fight Borgulla"] = {
338145,
},
["Im Fahrzeugbereich"] = {
338149,
},
["Warnung!"] = {
338151,
},
["Rubinregen"] = {
338159,
338163,
338165,
338166,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Trank der Winterruhe"] = {
338190,
},
["Flüssiger Schlaf"] = {
338191,
},
["Pulverisierte Traumwurzel"] = {
338192,
},
["Fläschchen der bemessenen Disziplin"] = {
338194,
},
["Destillierte Entschlossenheit"] = {
338195,
},
["Pulverisierte Brisenblüte"] = {
338196,
},
["Destillat der grotesken Stärke"] = {
338198,
},
["Brutales Öl"] = {
338199,
},
["Zermalmte Knochen"] = {
338200,
},
["Elixier der Demut"] = {
338202,
},
["Kultivierte Unterwerfung"] = {
338203,
},
["Stacheldornsaft"] = {
338204,
},
["Rune der Auserwählten"] = {
338208,
338209,
338211,
},
["Aufgeladene Batterie"] = {
338210,
},
["Elektrisches Kabel"] = {
338212,
},
["Servohammer"] = {
338213,
},
["Kolbenmontagesatz"] = {
338214,
},
["Gehärtete Bolzen"] = {
338216,
},
["Knochenbewehrter Pfahlwerfer"] = {
338217,
},
["Knochenverstärkte Oxxeinröhren"] = {
338218,
},
["Handvoll Oxxeinbolzen"] = {
338219,
},
["Duellantenpistole"] = {
338220,
},
["Sinvyrlauf"] = {
338222,
},
["Sinvyrauslösemechanismus"] = {
338223,
},
["Den Sitz einnehmen"] = {
338224,
},
["Hymnarium der Erholung"] = {
338225,
},
["Schriftrolle der beruhigenden Lyrik"] = {
338226,
},
["Ardenbeertinte"] = {
338227,
},
["Anrufung der Pflicht"] = {
338228,
},
["Gedicht über die Pflicht"] = {
338229,
},
["Schillernde Tinte"] = {
338230,
},
["Litanei der Macht"] = {
338231,
},
["Schriftrolle der unnachgiebigen Stärke"] = {
338232,
},
["Nekrotische Tinte"] = {
338233,
},
["Sündenkatalog"] = {
338234,
},
["Schriftrolle der Züchtigung"] = {
338235,
},
["Stolze Tinte"] = {
338236,
},
["Erhöhte Spannungen"] = {
338237,
},
["Edelsteinbesetzter Armreif"] = {
338238,
},
["Gravierter Phaedrumreif"] = {
338239,
},
["Polierte Edelsteine"] = {
338240,
},
["Schimmernde Kyranithalskette"] = {
338241,
},
["Kyranithänger"] = {
338242,
},
["Soleniumdraht"] = {
338243,
},
["Verzierter Kristallring"] = {
338244,
},
["Ausgehöhlter Kristall"] = {
338245,
},
["Facettierter Kristall"] = {
338246,
},
["Finsterer Halsreif"] = {
338247,
},
["Schimmerndes Ornament"] = {
338248,
},
["Feine Sinvyrkette"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Gefärbtes Runenhirschleder"] = {
338253,
},
["Runenhirschlederriemen"] = {
338254,
},
["Lederköcher des Pirschers"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Stahlhautlederharnisch"] = {
338257,
},
["Stahlhautledergürtel"] = {
338258,
},
["Stahlhautlederriemen"] = {
338259,
},
["Knochenbeschlagene Faust"] = {
338260,
},
["Gesäuberter Balg"] = {
338262,
},
["Höfische Lederstiefel"] = {
338263,
},
["Geschundene Sohle"] = {
338264,
},
["Weichgemachtes Leder"] = {
338265,
},
["Camouflageumhang"] = {
338267,
},
["Ardenseidenstoffballen"] = {
338269,
},
["Ardenseidenstoff"] = {
338270,
},
["Gespinstgewebetunika"] = {
338271,
},
["Gespinstgewebeballen"] = {
338272,
},
["Gespinststoff"] = {
338273,
},
["Hydrasamen"] = {
338274,
},
["Heimsuchende Kapuze"] = {
338275,
},
["Düsterstoffballen"] = {
338276,
},
["Düsterstoff"] = {
338277,
},
["Dräuender Wandteppich"] = {
338278,
},
["Stolzstoffballen"] = {
338279,
},
["Stolzstoff"] = {
338280,
},
["Samen fallen lassen"] = {
338282,
430913,
430914,
},
["Anflehen"] = {
338294,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Feenfermate"] = {
338305,
},
["Erde und Himmel"] = {
338307,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Endloser Griff"] = {
338311,
338312,
},
["Bärenseele"] = {
338313,
},
["Erschütterte Wahrnehmung"] = {
338315,
},
["Aliothes Gabe"] = {
338317,
},
["Heimsuchende Erscheinungen"] = {
338319,
373200,
},
["Schlacht um das Winterschlafbecken abbrechen"] = {
338320,
},
["[DNT] Cleanse"] = {
338328,
},
["Umarmung der Erde"] = {
338329,
},
["Unstillbarer Appetit"] = {
338330,
},
["Gedankenverschlinger"] = {
338332,
338333,
373202,
373204,
},
["Seelenfresser binden"] = {
338334,
338337,
342176,
342210,
},
["Frenetische Schatten"] = {
338338,
373426,
},
["Wirbelnde Strömungen"] = {
338339,
338340,
378094,
},
["Dissonante Echos"] = {
338342,
343144,
},
["Heilige Ansprache"] = {
338345,
372345,
},
["Fokus der Natur"] = {
338346,
382019,
},
["Gehegt"] = {
338349,
},
["Inquisitorsündensteine"] = {
338354,
},
["Quest Complete [DNT]"] = {
338356,
338826,
343739,
349796,
351087,
351105,
351106,
351107,
351176,
352893,
390818,
404948,
405840,
411875,
411876,
411878,
411879,
411880,
411881,
411882,
411883,
411884,
411885,
411886,
411887,
411888,
411889,
411890,
411891,
413020,
421689,
421745,
421779,
421780,
421787,
421789,
421790,
421792,
421793,
421794,
421795,
421796,
421797,
421798,
421799,
421800,
439942,
473722,
474680,
1223641,
1302388,
},
["Schrecklicher Vortex"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Vulkanrückstoß"] = {
338368,
},
["Plaudern"] = {
338369,
338373,
338376,
},
["ReverseCast: Small Talk (Speed) (JDA)"] = {
338370,
},
["Berühmter Reisender"] = {
338371,
358112,
},
["Berühmter Kämpfer"] = {
338372,
},
["ReverseCast: Small Talk (Fight) (JDA)"] = {
338374,
},
["Berühmter Überlebender"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Stärkungseffekte"] = {
338379,
},
["Magisches Bombardement"] = {
338382,
339221,
339222,
339225,
},
["Festtagsmütze"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Stärke des Blutes"] = {
338385,
},
["Provostendienst: Materiallagerung"] = {
338386,
},
["Gehärteter Stein"] = {
338391,
},
["Sündenschutz"] = {
338394,
338396,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Nachbild beschwören"] = {
338400,
338402,
338403,
},
["Auslaugender Hieb"] = {
338401,
},
["Wunden verschließen"] = {
338404,
},
["Sünden läutern"] = {
338405,
},
["Gletscherwinde"] = {
338407,
338408,
338412,
338416,
338418,
338420,
338421,
345147,
355055,
355056,
355058,
355059,
355061,
},
["+1 Schmiedekunst der Schattenlande"] = {
338413,
},
["Frisierspiegel"] = {
338414,
338443,
338497,
338585,
338586,
},
["Müßige Folter"] = {
338415,
342060,
},
["Spiegel verbergen"] = {
338417,
338584,
},
["+1 Alchemie der Schattenlande"] = {
338422,
},
["Spiegelbild einfangen"] = {
338423,
338583,
},
["+1 Kochkunst der Schattenlande"] = {
338424,
},
["+1 Verzauberkunst der Schattenlande"] = {
338425,
},
["+1 Ingenieurskunst der Schattenlande"] = {
338426,
},
["+1 Angeln der Schattenlande"] = {
338427,
},
["+1 Kräuterkunde der Schattenlande"] = {
338428,
},
["+1 Inschriftenkunde der Schattenlande"] = {
338430,
},
["+1 Juwelierskunst der Schattenlande"] = {
338431,
},
["+1 Lederverarbeitung der Schattenlande"] = {
338432,
},
["+1 Bergbau der Schattenlande"] = {
338433,
},
["+1 Kürschnerei der Schattenlande"] = {
338436,
},
["+1 Schneiderei der Schattenlande"] = {
338437,
},
["[DNT] Create Lesser Phial"] = {
338441,
},
["[DNT] Cooldown Aura"] = {
338442,
358511,
},
["Cancel All Vanity Auras"] = {
338444,
348832,
},
["Truhe des spektralen Geflüsters"] = {
338446,
},
["Seelenerfrischung"] = {
338447,
345606,
345607,
358523,
},
["Insektenvernichter"] = {
338448,
},
["Verlängerte Skelettarme"] = {
338449,
},
["Feinmaschiges Netz"] = {
338450,
},
["Paktfähigkeitsgeschosse beschwören"] = {
338451,
338478,
},
["Gebrochen"] = {
338452,
357990,
},
["Kolosse töten"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Quest oder Fahrzeug abbrechen"] = {
338476,
},
["Echo von Eonar"] = {
338477,
338489,
347458,
347660,
347662,
347663,
347665,
},
["Macht der Auserwählten"] = {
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
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Leuchteffekt"] = {
338484,
},
["Gormling Quest Invis"] = {
338485,
},
["Konvertierungstrance"] = {
338486,
},
["Entfesselte Raserei"] = {
338492,
338501,
376905,
376907,
},
["Spiegel halten"] = {
338499,
},
["Hellfunks Flaschenflamme"] = {
338502,
338505,
},
["Pakt zurücksetzen"] = {
338503,
},
["Morbide Fixierung"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Symbiotische Beziehung"] = {
338506,
338507,
474750,
474754,
474760,
1301638,
},
["Spektrale Ketten"] = {
338509,
338514,
},
["Faeflöte"] = {
338511,
338698,
339726,
339733,
},
["Blick des Todes"] = {
338512,
338515,
338524,
},
["Schwächendes Leiden"] = {
338516,
338523,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Schlachtlied"] = {
338518,
338522,
},
["Faeflöte besitzen"] = {
338519,
338521,
339727,
339729,
},
["Increase Danger [DNT]"] = {
338520,
},
["Red Trail [DNT]"] = {
338526,
},
["Anhängerin: Rahel"] = {
338527,
},
["Anhänger: Steinkopf"] = {
338528,
},
["Anhängerin: Simone"] = {
338529,
},
["Anhängerin: Verlorene Sibylle"] = {
338530,
},
["Anhängerin: Vulca"] = {
338531,
},
["Anhänger: Bogdan"] = {
338532,
},
["Anhängerin: Nemea"] = {
338534,
},
["Anhänger: Pelodis"] = {
338535,
},
["Anhängerin: Sika"] = {
338536,
},
["Anhängerin: Clora"] = {
338537,
},
["Anhänger: Apolon"] = {
338538,
},
["Anhänger: Bron"] = {
338539,
},
["Bindungen des Fleischformers"] = {
338540,
},
["Anhänger: Jünger Kosmas"] = {
338541,
},
["Illusion: Sündenzorn"] = {
338542,
},
["Anhängerin: Wächterin Kota"] = {
338543,
},
["Anhänger: Te'zan"] = {
338544,
},
["Anhänger: Meister Sha'lor"] = {
338547,
},
["Anhänger: Qadarin"] = {
338548,
},
["Anhängerin: Behüterin Vesperblüte"] = {
338552,
},
["Konvokation der Toten"] = {
338553,
},
["Illusion: Sündenschneide"] = {
338554,
},
["Anhängerin: Groonoomcrooek"] = {
338555,
},
["Visibility [DNT]"] = {
338557,
},
["Decrease Danger [DNT]"] = {
338558,
},
["Vanish Visual"] = {
338559,
},
["Lebensfresserentstehungsbecken"] = {
338562,
},
["Füttert die Bestie"] = {
338565,
338568,
338647,
338669,
342218,
342233,
342234,
342235,
342238,
342274,
},
["Schwelende Seuche"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Gesegnete Rüstung des Gefallenen"] = {
338570,
},
["Unfug aushecken"] = {
338576,
},
["Geteiltes Trauma"] = {
338581,
338582,
},
["Gemeißelte Statue"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Dem Tod trotzen"] = {
338596,
391757,
401304,
401305,
},
["Schlüssel des Folterers zerstören"] = {
338603,
},
["Bonuszufriedenheit"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Eid des Druidenältesten"] = {
338608,
338643,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Heimtückischer Blitz"] = {
338615,
},
["Pulsierende Fäulnisbrut"] = {
338616,
338620,
338623,
353747,
353748,
353749,
},
["Schutz des Adels"] = {
338618,
},
["Dunkle Entschlossenheit"] = {
338625,
},
["Animaschwingen"] = {
338626,
},
["Undurchdringliche Düsternis"] = {
338628,
},
["Kampfnullifizierer 07-X"] = {
338630,
},
["Schwarmform"] = {
338631,
},
["In Torghast blicken"] = {
338632,
},
["Neutralisieren!"] = {
338633,
},
["Kombiniertes Können"] = {
338634,
338635,
},
["Fleisch zerlegen"] = {
338636,
},
["Increase Calm [DNT]"] = {
338641,
},
["Increase Excitement [DNT]"] = {
338642,
},
["Testing Complete"] = {
338644,
},
["Glutmücken fangen"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Aufgezäumten Schemenhund beschwören"] = {
338650,
},
["Brutaler Griff"] = {
338651,
},
["Glutmücken auslöschen"] = {
338655,
},
["Hand animieren"] = {
338656,
340620,
340658,
},
["Kreislauf aus Leben und Tod"] = {
338657,
391969,
400320,
469012,
},
["Trunk der tiefen Konzentration"] = {
338658,
},
["Gestohlener Schemenhund"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Oneths klare Vision"] = {
338661,
339797,
},
["Todesaura"] = {
338662,
},
["Cosmetic Steward Sunglasses"] = {
338663,
},
["Ausbreitung"] = {
338664,
},
["Verzerrte Kognition"] = {
338666,
346468,
},
["Untätiger Schemenhund"] = {
338667,
},
["Urzeitlicher Arkanpulsar"] = {
338668,
338825,
338828,
393960,
393961,
},
["Schemenhund stehlen"] = {
338670,
348176,
},
["Teufelsverteidiger"] = {
338671,
},
["Förmliche Kleidung"] = {
338672,
},
["Legere Kleidung"] = {
338673,
},
["Empfehlungsschreiben für Premiumfestplaner"] = {
338674,
},
["Arbeitsmaterial erbeutet"] = {
338675,
},
["Seelenabsorption"] = {
338676,
},
["Hymne von Nathria: Sündseng"] = {
338677,
338683,
341728,
341730,
},
["Zähflüssige Tinte"] = {
338682,
},
["Hymne von Nathria: Immerschatten"] = {
338684,
338685,
341648,
341651,
},
["Hymne von Nathria: Dämmerhöhle"] = {
338686,
338687,
341637,
341638,
},
["Hymne von Nathria: Düsterschleier"] = {
338688,
338689,
341714,
341715,
},
["Glimmerhufaspekt"] = {
338691,
338692,
},
["Bz-z-zzt!"] = {
338699,
338700,
338701,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Schockerladung"] = {
338703,
},
["Energie übertragen"] = {
338704,
},
["Wildwachstumssetzling"] = {
338705,
347934,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Steingeborenenerscheinung"] = {
338711,
},
["Schützende Flammen"] = {
338714,
426313,
},
["Kaja'Grips!"] = {
338715,
},
["Zeremonienfackel"] = {
338718,
},
["Energiekonversionsmodul"] = {
338722,
},
["Energie ansammeln"] = {
338724,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Instabiler Zenturionenkern"] = {
338728,
},
["Geladene Anima"] = {
338729,
338731,
},
["Ewig schlagendes Herz"] = {
338733,
347966,
355663,
},
["Kern werfen"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["Ein wenig sprudelnde Würze"] = {
338736,
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
},
["Die örtliche Band bewerben"] = {
338740,
},
["Göttlicher Ruf"] = {
338741,
338748,
},
["Schlag des Schnitters"] = {
338742,
},
["Vitalitätsopfer"] = {
338743,
338746,
},
["Die Band bewerben"] = {
338745,
},
["Behälter deaktivieren"] = {
338749,
},
["Behälter aktivieren"] = {
338750,
},
["Hungernde rufen"] = {
338751,
338761,
},
["Majestätischer Runenhirsch"] = {
338752,
338753,
},
["Seelenfresser erschaffen"] = {
338759,
},
["Ausgeglitscht"] = {
338762,
},
["Rogi"] = {
338763,
},
["Schmuddler"] = {
338764,
1221339,
},
["Jeebs"] = {
338765,
},
["Schmitters"] = {
338766,
},
["Hicks"] = {
338767,
},
["Siffwart Schlammington III."] = {
338768,
},
["Belwi"] = {
338769,
},
["Wustur"] = {
338770,
},
["Krethi"] = {
338771,
},
["Plethi"] = {
338772,
},
["Grabwart"] = {
338773,
},
["Furgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Panns"] = {
338776,
},
["Verfolgung beginnen"] = {
338777,
},
["Drecki"] = {
338778,
},
["Dobb"] = {
338779,
},
["Fegi"] = {
338780,
},
["Kupferwart"] = {
338781,
},
["Seelenumhang des Assassinen"] = {
338784,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Abschirmende Worte"] = {
338787,
338788,
358829,
},
["Schmiedeausstoß"] = {
338789,
338790,
},
["Promote the Band [DNT]"] = {
338792,
},
["Zerschmetterte Wiederherstellung"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Groupie des Verschütteten Kelchs"] = {
338797,
},
["Roadie des Verschütteten Kelchs"] = {
338798,
},
["Teufelsfeuertempo"] = {
338799,
338804,
389846,
389847,
},
["Mein Name ist"] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Quest Abandon [DNT]"] = {
338827,
344844,
355470,
355471,
355472,
408142,
1298662,
},
["Üppige Infusion"] = {
338829,
392410,
},
["Die Lektion des Dunklen Titanen"] = {
338831,
},
["Vision des unendlichen Wachstums"] = {
338832,
},
["Gieriges Verschlingen"] = {
338835,
},
["Instabiler Auswurf"] = {
338840,
338844,
1269591,
1269775,
},
["Summon Covenant Bracer Missiles"] = {
338841,
},
["Summon Covenant  Bracer Missiles"] = {
338842,
338843,
},
["Knochenspalten"] = {
338846,
340385,
},
["Kriechendes Rückgrat"] = {
338848,
339122,
},
["Widerspenstige Überreste"] = {
338849,
339239,
339240,
339241,
339252,
},
["Herr der Gefallenen"] = {
338850,
},
["Schreiender Schädel"] = {
338851,
339121,
},
["Einpflanzen"] = {
338852,
338916,
440118,
455496,
},
["Verdorrte Winde"] = {
338854,
339039,
339040,
},
["Saat des Kummers"] = {
338855,
},
["Klagelied des gefallenen Sanktums"] = {
338856,
339023,
},
["Flitzeschlick"] = {
338860,
338861,
},
["Neid ernten"] = {
338862,
338869,
338874,
},
["Tanz der Schatten"] = {
338865,
338871,
},
["Steinhagel"] = {
338867,
369465,
369466,
},
["Schlammlache"] = {
338870,
1254064,
},
["Gehärteter Schlamm"] = {
338872,
},
["Konzentrierter Schmutz"] = {
338901,
338902,
338905,
},
["Wutbringer"] = {
338904,
338913,
},
["Zuflucht der Verdammten"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Hymne der Weisheit"] = {
338909,
},
["Hymne der Demut"] = {
338910,
},
["Hymne des Mutes"] = {
338912,
},
["Vortragen"] = {
338915,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Weltenrandfresser erschaffen"] = {
338919,
},
["Persönliche Luftfilterung"] = {
338920,
},
["Klebrige Ausscheidung"] = {
338921,
442627,
442628,
},
["Seelenschützerschnalle"] = {
338922,
353743,
},
["Hammer der Vergeltung"] = {
338925,
338931,
338932,
390523,
405397,
},
["Klagende Schatten"] = {
338926,
},
["Heilende Energien"] = {
338927,
},
["Fangt!"] = {
338934,
339033,
},
["Klingenblüten"] = {
338935,
1242912,
},
["Blattschneider"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["Getarnter Schutz"] = {
338945,
},
["Brandmal der Anklägerin"] = {
338947,
},
["V'laras Umhang der Täuschung"] = {
338948,
338949,
347985,
347986,
},
["Mal der Buße"] = {
338950,
},
["Schutzzauber bannen"] = {
338954,
},
["Säureinjektion"] = {
338955,
},
["Xandria beschwören"] = {
338961,
},
["Stachelangriff"] = {
338962,
338967,
},
["Dunkle Beichte"] = {
338964,
338999,
339005,
},
["Anima regenerieren"] = {
338965,
},
["Flüchtiger Körper"] = {
339006,
},
["Schwindelerregender Schrei"] = {
339007,
},
["Resonierender Körper"] = {
339010,
},
["Großes Bersten"] = {
339012,
341784,
},
["Schreckensemanationen"] = {
339015,
},
["Majestätischer Schlag"] = {
339016,
344933,
},
["Entkräftendes Mal"] = {
339018,
},
["Wilder Segen"] = {
339019,
},
["Drachenbiss"] = {
339021,
},
["Flüchtiges Abbild"] = {
339024,
347961,
},
["Resonierendes Abbild"] = {
339026,
347960,
},
["Belebender Biss"] = {
339028,
339031,
},
["Schwere Seele"] = {
339032,
},
["Erleichterte Seele"] = {
339034,
},
["Seele aufwiegen"] = {
339035,
},
["Paktberufungen"] = {
339036,
339037,
339038,
339041,
},
["Schwarmlinge anspornen"] = {
339042,
},
["Ruf der Herrschaft erschaffen"] = {
339047,
},
["Dämonische Bewährung"] = {
339048,
339051,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Andenken an Ursocs Wut"] = {
339056,
345048,
},
["Drittes Auge des Kerkermeisters"] = {
339058,
},
["Ermächtigter Abschuss"] = {
339059,
339061,
},
["Luffaversetzte Umarmung"] = {
339060,
},
["Vermächtnis des Schläfers"] = {
339062,
},
["Wille der natürlichen Ordnung"] = {
339063,
},
["[DNT] Pillar Respawn Knockback"] = {
339071,
},
["[DNT] Pillar Destruction FX"] = {
339072,
},
["[DNT] Clearquest: Death Gate"] = {
339074,
},
["Kommandoerscheinung"] = {
339076,
},
["Teleport: Gebiet B"] = {
339079,
},
["Wogende Anima"] = {
339080,
},
["Teleport: Gebiet C"] = {
339081,
},
["Szenarioauslöserbereich"] = {
339090,
339135,
339136,
},
["\"One-Way Ticket to the Heart\" Wrap Up, New Chamber"] = {
339092,
},
["[DNT] Set Accomplishment - Revendreth"] = {
339094,
},
["[DNT] Set Accomplishment - Maldraxxus"] = {
339095,
},
["[DNT] Set Accomplishment - Bastion"] = {
339096,
},
["[DNT] Set Accomplishment - Ardenweald"] = {
339097,
},
["Ping Ruiners"] = {
339101,
339117,
},
["Entflammende Anima"] = {
339102,
339103,
339106,
339107,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Scene 01 Convo"] = {
339108,
},
["Geistereinklang"] = {
339109,
},
["Erfüllter Adligenerlass"] = {
339111,
},
["Herzschneider"] = {
339112,
},
["Goldener Pfad"] = {
339114,
339119,
377128,
377129,
},
["Herzgeschosse"] = {
339115,
339116,
},
["Heart Warp-In"] = {
339118,
},
["Schemenverschiebung"] = {
339123,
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
["Reine Konzentration"] = {
339124,
},
["Kaiserliche Befugnis"] = {
339126,
},
["Immun gegen Wertestärkungszauber"] = {
339127,
},
["Teuflische Schnelligkeit"] = {
339130,
},
["Der Dunkelheit ergeben"] = {
339132,
339133,
},
["Gelüst des Eliteraubtiers"] = {
339139,
339140,
391881,
391882,
},
["Auge der furchteinflößenden Symmetrie"] = {
339141,
339142,
339143,
},
["Katzenaugenkuriosität"] = {
339144,
339145,
},
["In Dunkelheit verloren"] = {
339149,
389849,
},
["Gräbertrupps"] = {
339150,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Giftpfeile"] = {
339155,
},
["Kein Fallschirm"] = {
339158,
},
["Leichter Modus"] = {
339161,
},
["Schmutzfontäne"] = {
339168,
},
["Toxisches Miasma"] = {
339169,
339173,
},
["Kyrianer beschwören"] = {
339171,
358877,
},
["Weltrandteleport"] = {
339177,
},
["Giftiger Schwall"] = {
339179,
339180,
},
["Kettenschmettern (Bewegungsunfähigkeitseffekt)"] = {
339181,
},
["Elysisches Klagelied"] = {
339182,
},
["Essenzielle Extraktion"] = {
339183,
},
["Üppige Ernte"] = {
339185,
},
["Stürzende Wellen"] = {
339186,
339187,
382040,
382041,
},
["Kettenbluten"] = {
339189,
},
["[DNT] Kill Credit: Chest 2"] = {
339191,
},
["[DNT] Kill Credit: Chest 3"] = {
339192,
},
["[DNT] Kill Credit: Mantle"] = {
339198,
},
["Release Me (Drop Down)"] = {
339199,
},
["Mograine wegschicken"] = {
339200,
},
["Schleim schleudern"] = {
339201,
339202,
339203,
339208,
339725,
341239,
342742,
342768,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Lebender Schleim"] = {
339206,
343785,
343786,
343787,
},
["Fläschchen des abscheulichen Widerstands"] = {
339227,
},
["Tanz mit dem Schicksal"] = {
339228,
389978,
},
["Entblößte Wunde"] = {
339229,
410147,
},
["Gezackte Gleve"] = {
339230,
390154,
390155,
},
["Wachsendes Inferno"] = {
339231,
390158,
},
["Abomination - Visual - Prop - Engineer Pack"] = {
339233,
},
["Licht der Sühne"] = {
339234,
339235,
},
["Abomination - Visual - Prop - Wing Pack"] = {
339236,
},
["Visueller Pirscher"] = {
339238,
},
["Anhängerin: Ashraka"] = {
339245,
},
["Anhänger: Schlingbein"] = {
339246,
},
["Anhängerin: Talethi"] = {
339247,
},
["Anhänger: Xertora"] = {
339248,
},
["Anhänger: Rasselbeutel"] = {
339249,
},
["Anhänger: Velkein"] = {
339250,
},
["Bitte des Hochlords, Gespräch"] = {
339255,
},
["Sockelkollisionssteuerung"] = {
339258,
},
["Durchdringendes Urteil"] = {
339259,
},
["Boshafter Stoß"] = {
339260,
339263,
339266,
388644,
},
["Vorteil des Scharfschützen"] = {
339264,
339284,
},
["Leumund des Veteranen"] = {
339265,
339267,
},
["Geschirr des Lichts"] = {
339268,
},
["Entschlossene Barriere"] = {
339272,
389359,
},
["Innereiengeschosse"] = {
339277,
},
["Lysonias Ruf"] = {
339278,
},
["Eröffnen"] = {
339279,
426267,
},
["Geschmuggelte Truhe"] = {
339280,
},
["Angesammelte Vitalität"] = {
339282,
339298,
386613,
386614,
},
["[DNT] Apply Phase"] = {
339285,
},
["Mortanis' Verwandlung"] = {
339286,
},
["Innereien beschwören"] = {
339287,
},
["Blick in die Dunkelheit"] = {
339290,
339323,
},
["Böses ausrotten"] = {
339292,
460720,
},
["9.0 Oribos intro - Activate Revendreth Gate - Credit"] = {
339294,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Dornenranken der ewigen Kälte"] = {
339301,
339303,
339309,
},
["Explodierender Gorm"] = {
339302,
},
["'Schnelle Stöße', Rückwegsansturm"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal und Draven, Gespräch 1"] = {
339314,
},
["Widerhallende Segen"] = {
339316,
387801,
},
["Widerhallende Freiheit"] = {
339321,
394454,
},
["Widerhallender Schutz"] = {
339324,
387804,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Norgannons Klugheit"] = {
339340,
339443,
339445,
},
["Gemurmel im Dunkel"] = {
339343,
},
["Urteilsspruch der Richterin"] = {
339344,
339560,
339567,
339675,
},
["Sephuz' Proklamation"] = {
339348,
339463,
345675,
},
["Stabiler Phantasmaköder"] = {
339351,
339360,
},
["[DNT] Summon Oculus"] = {
339356,
339357,
},
["Resting Book [DNT]"] = {
339362,
},
["Huntsman Altimor Achievement - Margore Check"] = {
339363,
},
["Huntsman Altimor Achievement - Margore Complete"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Entsetzliche Bestrafung"] = {
339370,
},
["Undurchdringliches Chitin"] = {
339373,
},
["Nachstrom der Wahrheit"] = {
339374,
339376,
383350,
383351,
403695,
403696,
},
["Harmonie der Tortollaner"] = {
339377,
},
["Schemen des Terrors"] = {
339379,
},
["Entglitscht!"] = {
339394,
},
["Huntsman Altimor Achievement - Bargast Check"] = {
339395,
},
["Huntsman Altimor Achievement - Bargast Complete"] = {
339396,
},
["Verjüngender Wind"] = {
339399,
339400,
385539,
385540,
},
["Huntsman Altimor Achievement - Hecutis Check"] = {
339401,
},
["Sündenherzsalve"] = {
339402,
339405,
339407,
339409,
339410,
},
["Huntsman Altimor Achievement - Hecutis Complete"] = {
339403,
},
["Geht dem Fall nach!"] = {
339404,
429556,
},
["Case Closed [DNT]"] = {
339406,
},
["Dämonische Dynamik"] = {
339411,
339412,
},
["Vor der Gerechtigkeit verstecken"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Kosmetische Steingestalt"] = {
339421,
},
["Landungsanker"] = {
339422,
},
["Seelenverbrenner"] = {
339423,
339424,
391165,
391166,
391172,
},
["Hungernde Leere"] = {
339426,
339958,
339969,
339980,
345218,
345219,
445428,
},
["Hungernde Kugel"] = {
339427,
339490,
339493,
},
["Leiche losbinden"] = {
339428,
},
["Steinhüllendetonation"] = {
339430,
339437,
340038,
},
["Test - Set Kyrian"] = {
339431,
},
["Test - Set None"] = {
339432,
},
["Test - Set Necrolord"] = {
339433,
},
["Test - Set Night Fae"] = {
339434,
},
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Zauberworte"] = {
339436,
339438,
339477,
339491,
},
["[DNT] Ping Instructor"] = {
339442,
},
["Strafender Schlag"] = {
339444,
340043,
457854,
},
["[DNT] Ping Tap List"] = {
339449,
1258868,
},
["Sabrina rufen"] = {
339451,
339456,
},
["Federschatz"] = {
339452,
},
["Magiestoß des Dunkelpakts"] = {
339453,
339454,
339789,
339790,
},
["Verderbendes Starren"] = {
339455,
},
["Unverwüstlichkeit des Jägers"] = {
339459,
339461,
},
["Auftragsskulptur"] = {
339466,
},
["Folianten einsammeln"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Aufräumunterhaltung"] = {
339470,
},
["Atemlose Dunkelheit"] = {
339471,
339474,
339478,
341850,
},
["Holding Torch [DNT]"] = {
339473,
},
["Alle abbrechen"] = {
339479,
},
["Rollende Agonie"] = {
339481,
},
["Animaschinden"] = {
339483,
339489,
339514,
339519,
},
["Basaltschutz"] = {
339486,
},
["Ereignis erzeugen"] = {
339487,
345336,
359500,
374063,
},
["Granitschutz"] = {
339494,
},
["Push Covenant Choice for alts"] = {
339497,
},
["Push Covenant Choice Quest for Alts"] = {
339499,
},
["Konzentrierte Bosheit"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Ewige Schmiede -> Miris Kapelle"] = {
339504,
},
["Phantasmadämonenessenz"] = {
339507,
},
["Miris Kapelle -> Ewige Schmiede"] = {
339512,
},
["Pilzmine"] = {
339513,
340851,
},
["Glimmernde Verhüllung"] = {
339516,
},
["Glimmernder Staub"] = {
339517,
346438,
},
["Tugendhafter Befehl"] = {
339518,
339664,
339669,
383304,
383305,
383307,
},
["Geisterhaftes Theater der Schmerzen, visuell"] = {
339520,
},
["Prüfung: Alderyn und Myn'ir"] = {
339523,
},
["Echoes of Carnage Gladiator Dummy (1 targets 2)"] = {
339524,
},
["9.0 Maw - Torghast - Grant StatSoulkeeper"] = {
339526,
},
["Echoes of Carnage Gladiator Dummy (2 targets 1)"] = {
339530,
},
["Rechtfertigung des Templers"] = {
339531,
383274,
},
["Verzweifelte Ausrottung"] = {
339532,
339534,
339579,
},
["NPE - Horde - General Aura"] = {
339533,
},
["Ruf der Herrschaft"] = {
339536,
364359,
364731,
365592,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Stygia transmutieren"] = {
339541,
339549,
},
["[DNT] Ping Vehicle"] = {
339542,
1289157,
},
["[DNT] Fade to Black"] = {
339543,
339544,
339761,
339763,
351474,
351475,
360055,
360056,
365580,
365581,
366208,
366209,
366973,
366997,
369445,
422408,
422411,
447184,
473865,
473866,
1223128,
1247586,
1247587,
1247589,
1247590,
1293629,
},
["Echo der Schlacht"] = {
339550,
},
["Gladiatorenecho beschwören"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Lebenskraft des Geparden"] = {
339558,
},
["Echo der Schlacht verschwindet, puff"] = {
339561,
},
["Fed Oats (DNT)"] = {
339562,
},
["Verwelkte blutrote Rosen"] = {
339563,
},
["Strauß verwelkter blutroter Rosen"] = {
339565,
},
["Entflammter Geist"] = {
339570,
341741,
},
["Kriecher einsammeln"] = {
339571,
339572,
},
["Echos des Gemetzels"] = {
339573,
339575,
339759,
},
["Strauß blühender blutroter Rosen"] = {
339574,
},
["Ausdörrender Blitz"] = {
339576,
386976,
},
["Blutsgabe"] = {
339578,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Anima transmutieren"] = {
339581,
339648,
},
["Push Covenant Redemption Quest"] = {
339582,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Dämonenmaulkorb"] = {
339587,
339589,
388111,
394933,
1266329,
1266616,
},
["Sündenmähre Graumähne"] = {
339588,
},
["Steinhautfledderschwingenjunges"] = {
339590,
},
["Scharlachspitzenspinnling"] = {
339591,
},
["Verlorener Federkiel"] = {
339593,
},
["Blanchy Horseshoes (DNT)"] = {
339594,
},
["Watered Blanchy (DNT)"] = {
339595,
},
["Blanket for Blanchy (DNT)"] = {
339597,
},
["[DNT] Detection Circle"] = {
339598,
},
["Mordsbeute"] = {
339599,
345424,
345425,
},
["Aufbrechender Stein"] = {
339600,
339601,
339602,
},
["Steinige Rückhand"] = {
339604,
},
["Maw Infernous Defeated Convo"] = {
339616,
},
["Zerschmetternde Stärke"] = {
339617,
},
["Ende aller Hoffnung"] = {
339619,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Wächterin Blair beschwören"] = {
339630,
},
["Waldschlucker"] = {
339632,
},
["Kel'Thuzad Approach Convo"] = {
339633,
},
["Losgerissene Seele, Flächenschaden"] = {
339638,
},
["Wächter Lenuvas beschwören"] = {
339640,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Fleischfressende Pirscher"] = {
339656,
339673,
386194,
386195,
},
["Dekorationen auffüllen"] = {
339657,
},
["Spektrale Axt"] = {
339658,
339660,
},
["[DNT] Ping Acolyte"] = {
339659,
339662,
339666,
339667,
},
["Cleaning Complete: Decorations [DNT]"] = {
339661,
},
["Beißende Schatten"] = {
339663,
},
["Rubine anreichern"] = {
339665,
339702,
},
["Der Zinnengraf"] = {
339668,
339705,
},
["Sündensturzkreischer"] = {
339670,
353587,
},
["Flatterich"] = {
339671,
},
["Steini"] = {
339674,
},
["Blutlauslarve"] = {
339677,
},
["Schicksalswindungen"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Schwäche: Pustulöse Lache"] = {
339688,
},
["[DNT] DK Channel"] = {
339689,
},
["Instakill [DNT]"] = {
339691,
339696,
408587,
},
["Gefahr: Gefrierender Boden"] = {
339692,
},
["Wieder Kyrianer werden"] = {
339694,
360991,
},
["Gefräßiger Atem"] = {
339695,
339703,
},
["Glimmerlicht"] = {
339698,
339699,
339700,
},
["Heftiger Appetit"] = {
339704,
},
["Geisterhafter Ansturm"] = {
339706,
339751,
},
["Kill Credit: Verlorener Sündenstein"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Prächtiges Licht"] = {
339712,
339744,
390765,
392902,
392903,
},
["Stampedenrausch"] = {
339713,
340415,
},
["Bullenreiterecho beschwören"] = {
339714,
339887,
340366,
},
["[DNT] Summon Goliath"] = {
339715,
},
["[DNT] Dispel Disguise"] = {
339716,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Junger Morastkriecher"] = {
339722,
},
["Sternenlaterne"] = {
339723,
},
["Pulverisierender Meteor"] = {
339728,
342544,
},
["Unterhaltung auffüllen"] = {
339730,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Besserung der Träumerin"] = {
339735,
339738,
},
["Hellwach"] = {
339736,
415179,
},
["Zauber anwenden"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Ei aus dem Schlund"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["Eins mit dem Wildtier"] = {
339750,
},
["Wieder Venthyr werden"] = {
339755,
361037,
},
["Wieder Nekrolord werden"] = {
339756,
361036,
},
["Wieder Nachtfae werden"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Seele des Tyrannen"] = {
339766,
339784,
},
["Skip Oribos Intro (DNT)"] = {
339771,
},
["Pakterlösungsquest voranbringen"] = {
339773,
339774,
339775,
},
["[DNT] Kill Credit: Soulseeker Crystal Charged"] = {
339779,
},
["Primus Staff Cosmetic"] = {
339780,
},
["Get Horseshoe (DNT)"] = {
339785,
},
["Cleaning Complete: Refreshments [DNT]"] = {
339786,
},
["Erfrischungen auffüllen"] = {
339787,
},
["Oneths Wahrnehmung"] = {
339800,
},
["Verratener Zorn"] = {
339801,
339815,
339822,
339834,
},
["Rattenschwarm"] = {
339803,
},
["Schlundrattenzermalmen"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Stab des Primus ausgerüstet"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Sicherheit auffüllen"] = {
339839,
},
["Schlundrattenanspringen"] = {
339844,
354346,
},
["Teufelskommando"] = {
339845,
339848,
},
["Boden der Verschmähten"] = {
339846,
339847,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
339850,
351055,
},
["Toast: Amenities - Decoration 2 (Memories) [DNT]"] = {
339851,
},
["Toast: Amenities - Decoration 2 (Thief) [DNT]"] = {
339852,
},
["Toast: Amenities - Decoration 3 (Mirrors) [DNT]"] = {
339854,
},
["Toast: Amenities - Decoration 3 (Prisoners) [DNT]"] = {
339855,
},
["Toast: Amenities - Entertainment 1 (Quiz) [DNT]"] = {
339856,
},
["Toast: Amenities - Entertainment 1 (Ritual) [DNT]"] = {
339857,
},
["Toast: Amenities - Entertainment 2 (Cleaner) [DNT]"] = {
339858,
},
["Toast: Amenities - Entertainment 2 (Ride Gorm) [DNT]"] = {
339859,
},
["Toast: Amenities - Entertainment 3 (Band) [DNT]"] = {
339860,
},
["Toast: Amenities - Entertainment 3 (Dance) [DNT]"] = {
339861,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
339863,
351076,
},
["Toast: Amenities - Refreshment 2 (Food Fight) [DNT]"] = {
339864,
},
["Toast: Amenities - Refreshment 2 (Waiter) [DNT]"] = {
339865,
},
["Toast: Amenities - Refreshment 3 (Forage) [DNT]"] = {
339866,
},
["Toast: Amenities - Refreshment 3 (Planters) [DNT]"] = {
339867,
},
["Toast: Surprise 1 [DNT]"] = {
339868,
},
["Toast: Surprise 8 [DNT]"] = {
339875,
},
["Toast: Surprise 9 [DNT]"] = {
339876,
},
["Toast: Surprise 10 [DNT]"] = {
339877,
},
["Toast: Surprise 12 [DNT]"] = {
339879,
},
["Toast: Surprise 13 [DNT]"] = {
339880,
},
["Toast: Surprise 14 [DNT]"] = {
339881,
},
["Toast: Surprise 15 [DNT]"] = {
339882,
},
["Massive Animakugel"] = {
339883,
339884,
},
["Animainfektion"] = {
339885,
},
["Anima fressen"] = {
339886,
},
["Doppelzüngige Verwüstung"] = {
339890,
},
["Verschlingendes Schmettern"] = {
339891,
},
["Aschene Überreste"] = {
339892,
387252,
},
["Wiederholter Erlass"] = {
339895,
},
["Verbrennungsmotor"] = {
339896,
339986,
},
["Qual des Inquisitors"] = {
339900,
},
["Teleportereffekte"] = {
339902,
340888,
},
["Buße tun"] = {
339903,
},
["Markgräfin Sin'dane"] = {
339909,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Speer des Schicksals"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Nekromantische Spur"] = {
339918,
339968,
391964,
391979,
391980,
},
["Fokus des Scharfschützen"] = {
339920,
},
["Mantel des ewigen Sieges"] = {
339923,
},
["Brutale Geschosse"] = {
339924,
339928,
339929,
},
["Blubberndes Platschen"] = {
339930,
},
["Zerstörerischer Nachhall"] = {
339939,
},
["Quest Abandon - Audience with the Arbiter"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Gleichgewicht aller Dinge"] = {
339942,
339943,
339946,
394048,
394049,
394050,
},
["Phalynxbiss"] = {
339947,
},
["Gewaltige Ruhestörung"] = {
339948,
},
["Verwitterter Traumbinder"] = {
339949,
340049,
},
["Larionleckerli"] = {
339950,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Metallhieb"] = {
339954,
},
["Anima Spawn"] = {
339955,
},
["Schlundgebundenes Streitross"] = {
339956,
},
["Hand von Hrestimorak"] = {
339957,
},
["Dominantes Brüllen"] = {
339960,
},
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Befriedende Nebel"] = {
339966,
339978,
},
["Drittes Auge"] = {
339970,
},
["Tödliche Kette"] = {
339973,
},
["Pilz-Li"] = {
339976,
},
["Animaspurt"] = {
339977,
340139,
340141,
},
["Belesen"] = {
339979,
340020,
},
["Blattschwärmer"] = {
339981,
},
["Wurzli"] = {
339982,
},
["Stieling"] = {
339983,
},
["Ungezügelte Hingabe"] = {
339987,
339990,
387814,
387815,
},
["Waffenstillstand, Gespräch"] = {
339988,
},
["Blutschlingenteleport"] = {
339989,
},
["Auflösungsgespräch"] = {
339993,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
},
["Runenlichtspringer"] = {
339997,
},
["Nebelspringer"] = {
339998,
},
["Schimmergeästhorter"] = {
339999,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Sir Reginald"] = {
340002,
},
["Balmedars Erlösung, Gespräch"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Rachsüchtiger Schock"] = {
340006,
340007,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Animabollwerk"] = {
340011,
340015,
},
["Strafe der Schuldigen"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Sünden verschlingen"] = {
340019,
},
["Kel'Thuzad besiegt"] = {
340021,
},
["Gräberbutlerzertifizierung"] = {
340022,
},
["Resoluter Verteidiger"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Klagende Trauer"] = {
340026,
347751,
},
["Intensivierte Überprüfung"] = {
340028,
},
["Königlicher Erlass"] = {
340030,
340147,
},
["Geblendete Fixierung"] = {
340032,
},
["Potente Präzision"] = {
340033,
},
["Schulterstücke des Imperiums"] = {
340035,
},
["Explosive Steinhülle"] = {
340037,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Höllisches Brandmal"] = {
340041,
340045,
340048,
387475,
387476,
387478,
},
["Chiffre der Vertuschung"] = {
340046,
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Band der Raserei"] = {
340053,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Herzstecher"] = {
340058,
},
["Lycaras flüchtiger Blick"] = {
340059,
340060,
},
["Grübelbecken"] = {
340063,
},
["Criteria Check"] = {
340064,
},
["Fiep!"] = {
340067,
409378,
},
["Sündenbehafteter Todeswandler"] = {
340068,
},
["Organe speien"] = {
340071,
340072,
340073,
},
["Mal des Meisterassassinen"] = {
340076,
340094,
},
["Lebhafte Drachenfeder"] = {
340077,
},
["Winzige vergiftete Klinge"] = {
340078,
343474,
381800,
},
["Essenz des Blutzahns"] = {
340079,
},
["Bestechender Halunke"] = {
340081,
340426,
381797,
},
["Insigne von Zoldyck"] = {
340083,
},
["Notlösung des Dämmergängers"] = {
340084,
},
["Grünhauts Ruten"] = {
340085,
340573,
386823,
394131,
},
["Argliststalisman"] = {
340086,
340580,
},
["Verborgene Donnerbüchse"] = {
340088,
340587,
},
["Akaaris Seelenfragment"] = {
340090,
341111,
},
["Die Verdorbenen"] = {
340091,
341134,
382015,
394203,
},
["Sternfliegenspur"] = {
340093,
},
["Läuterungsleitungen"] = {
340095,
340098,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Sternfliege sammeln"] = {
340101,
},
["Animagebunden"] = {
340103,
340106,
},
["Prüfung: Craven Korinth"] = {
340105,
},
["Prüfung: Splitterborkalptraum"] = {
340108,
},
["Das Necro-mjam-nicon"] = {
340110,
340118,
340161,
340183,
340184,
341640,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Erzürnende Qual"] = {
340117,
},
["Dead End 3 [DNT]"] = {
340123,
},
["Dead End 4 [DNT]"] = {
340124,
},
["Dead End 5 [DNT]"] = {
340125,
},
["Return 2 [DNT]"] = {
340126,
},
["Return 3 [DNT]"] = {
340127,
},
["Return 4 [DNT]"] = {
340128,
},
["Return 5 [DNT]"] = {
340129,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Geisterhaften Streiter beschwören"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Windklingenwirbel"] = {
340144,
},
["Gürtelreparaturset"] = {
340145,
344041,
},
["Geladene Angriffe"] = {
340146,
340148,
},
["Sprung gen Himmel"] = {
340149,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Stygiasplitter"] = {
340152,
},
["Hochgewürgte Kyrianerflügel"] = {
340153,
340155,
340156,
},
["Himmelsspeer"] = {
340154,
340157,
},
["Leckerer Lederpilz"] = {
340158,
},
["Dienst in Stein"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Strahlender Atem"] = {
340160,
340163,
340469,
},
["Würziger Wertpilz"] = {
340162,
},
["Lehren sammeln"] = {
340164,
340181,
340187,
340195,
},
["Kristalleruption"] = {
340165,
},
["Fungusauftrieb"] = {
340167,
340173,
340178,
340179,
},
["Niedergetrampelt!"] = {
340168,
},
["[DNT] Lich Visual"] = {
340175,
},
["Runenbombenexplosion"] = {
340176,
},
["Augen des Lichs"] = {
340177,
},
["Phiole der ungezügelten Dunkelheit"] = {
340180,
340182,
},
["Der lange Sommer"] = {
340185,
},
["Lache des Glanzes"] = {
340189,
340470,
},
["Exanimationswunde"] = {
340190,
},
["Verjüngender Glanz"] = {
340191,
340471,
},
["Rechtschaffene Macht"] = {
340192,
340193,
},
["Besondere Zutaten"] = {
340196,
340198,
340199,
},
["Schlundröcheln"] = {
340197,
340201,
341617,
},
["Nekrolordruhestein"] = {
340200,
346060,
},
["Fluch von Renagals Pakt"] = {
340202,
},
["Geheiligte Einsicht"] = {
340203,
340212,
340214,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Fluch von Teramaniks Vermächtnis"] = {
340206,
},
["Animalichtblitz"] = {
340207,
},
["Verstecken und warten"] = {
340215,
340216,
340220,
},
["Läutende Klarheit"] = {
340218,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Ausgeruhte Seele"] = {
340222,
},
["Unerbittliches Zerfleischen"] = {
340224,
340226,
340228,
340236,
340240,
},
["Seelenzehnt"] = {
340229,
340238,
},
["Remove Aura-Learn Special Recipes - Alchemy Revendreth"] = {
340230,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Revendreth"] = {
340231,
},
["Remove Aura-Learn Special Recipes - Cooking Revendreth"] = {
340232,
},
["Remove Aura-Learn Special Recipes - Enchanting Ardenweald"] = {
340233,
},
["Remove Aura-Learn Special Recipes - Engineering Ardenweald"] = {
340234,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Revendreth"] = {
340235,
},
["Remove Aura-Learn Special Recipes - Leatherworking Revendreth"] = {
340237,
},
["Remove Aura-Learn Special Recipes - Tailoring Revendreth"] = {
340239,
},
["Schlammbeckenkochtopf"] = {
340241,
},
["Grant Covenant Spells (DNT)"] = {
340243,
},
["Remove Aura-Learn Special Recipes - Cooking Ardenweald"] = {
340244,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Ardenweald"] = {
340245,
},
["Remove Aura-Learn Special Recipes - Alchemy Ardenweald"] = {
340246,
},
["Remove Aura-Learn Special Recipes - Tailoring Ardenweald"] = {
340247,
},
["Remove Aura-Learn Special Recipes - Leatherworking Ardenweald"] = {
340248,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Ardenweald"] = {
340249,
},
["Remove Aura-Learn Special Recipes - Cooking Bastion"] = {
340250,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Bastion"] = {
340251,
},
["Remove Aura-Learn Special Recipes - Alchemy Bastion"] = {
340252,
},
["Remove Aura-Learn Special Recipes - Inscription Bastion"] = {
340253,
},
["Remove Aura-Learn Special Recipes - Engineering Bastion"] = {
340254,
},
["Remove Aura-Learn Special Recipes - Enchanting Bastion"] = {
340255,
},
["Remove Aura-Learn Special Recipes - Tailoring Bastion"] = {
340256,
},
["Remove Aura-Learn Special Recipes - Leatherworking Bastion"] = {
340257,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Bastion"] = {
340258,
},
["Remove Aura-Learn Special Recipes - Tailoring Maldraxxus"] = {
340259,
},
["Remove Aura-Learn Special Recipes - Leatherworking Maldraxxus"] = {
340260,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Maldraxxus"] = {
340261,
},
["Remove Aura-Learn Special Recipes - Inscription Maldraxxus"] = {
340262,
},
["Remove Aura-Learn Special Recipes - Engineering Maldraxxus"] = {
340263,
},
["Remove Aura-Learn Special Recipes - Enchanting Maldraxxus"] = {
340264,
},
["Remove Aura-Learn Special Recipes - Cooking Maldraxxus"] = {
340265,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Maldraxxus"] = {
340266,
},
["Remove Aura-Learn Special Recipes - Alchemy Maldraxxus"] = {
340267,
},
["Tödliche Dezimierung"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Remove Aura-Learn Special Recipes - Inscription Revendreth"] = {
340272,
},
["Schnellrezitation"] = {
340276,
},
["Chiffre der Dämpfung"] = {
340284,
},
["Zauberauswahl des Leutnants der Knochenwache"] = {
340287,
},
["Manifestation des Stolzes"] = {
340290,
340381,
340382,
340383,
},
["Pulsierender Schlamm"] = {
340293,
340294,
340295,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Verankerungsrunenbarriere"] = {
340297,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Zungenschläge"] = {
340300,
},
["Schleimschmettern"] = {
340301,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Giftige Absonderungen"] = {
340304,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Tiefnarbes Raserei"] = {
340308,
340309,
},
["Manieren des Ardenwalds"] = {
340312,
},
["Katastrophale Herkunft"] = {
340316,
},
["Faulheitszielerfassung"] = {
340317,
},
["Lustzielerfassung"] = {
340318,
},
["Gierzielerfassung"] = {
340319,
},
["Manieren der Bastion"] = {
340323,
},
["Hungerndes Herz"] = {
340325,
340330,
340332,
340335,
},
["Manieren von Maldraxxus"] = {
340326,
},
["Manieren von Revendreth"] = {
340327,
},
["Betäubender Butler"] = {
340328,
},
["Pause machen"] = {
340329,
},
["Goldene Habsucht"] = {
340331,
340422,
340423,
},
["Glänzende Raserei"] = {
340333,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Eisenphillip rufen"] = {
340340,
},
["Brandblasenschlamm"] = {
340341,
340342,
340343,
340345,
},
["Für eine Beförderung trainieren"] = {
340346,
},
["Seelenfresser"] = {
340348,
363324,
363331,
368566,
415010,
454949,
454950,
1247534,
},
["Einsicht des Duellanten"] = {
340349,
},
["Zugang zur Verdammnisfestung"] = {
340350,
},
["Zugang zum Bestienlabyrinth"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Treuer Rekrut"] = {
340360,
340362,
340442,
340443,
},
["Fluch von Demoltrovs Riten"] = {
340361,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Prüfung: Thran'tiok"] = {
340371,
},
["Blutiger Tobsuchtsanfall"] = {
340374,
340375,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Auserwählte des Nekrolords"] = {
340378,
},
["Befehl des Nekrolords"] = {
340379,
349928,
},
["Sabriels Schlitzen"] = {
340380,
340389,
},
["Prüfung: Nuuminuuru"] = {
340388,
},
["Reinigungsfetisch"] = {
340391,
340418,
},
["Schwere Hörner"] = {
340392,
},
["Verstört"] = {
340394,
457513,
},
["Drustgestalt"] = {
340397,
},
["Aufsitzen!"] = {
340399,
432170,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
},
["[DNT] Play Flute"] = {
340400,
},
["Druststrahl"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Blutrünstige Prahlerei"] = {
340407,
342466,
342489,
342494,
342495,
342595,
348097,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Verderbte Rückstände"] = {
340409,
340410,
340411,
340412,
},
["Focus Empowered [DNT]"] = {
340420,
},
["Blutzahn"] = {
340424,
},
["[DNT] Ping Group to Cancel Fight Against Borgulla"] = {
340427,
},
["[DNT] Ping Group to Finish Fight Against Borgulla"] = {
340428,
},
["Animazielerfassung"] = {
340432,
},
["Gabe von Sündensturz"] = {
340433,
},
["Fläschchen der ungezügelten Dunkelheit"] = {
340435,
340438,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancel Bloody Thrash Meteor Visual"] = {
340437,
},
["Quest Tracker Talethi"] = {
340440,
340447,
},
["Seuchenfass schleudern"] = {
340441,
340453,
},
["Quest Tracker Xertora"] = {
340444,
},
["Rauchbrenner der erstickenden Schatten"] = {
340445,
340585,
},
["Mal des Neids"] = {
340446,
},
["Tollars tanzende Gewänder"] = {
340448,
},
["Gestalt der Dunkelheit"] = {
340451,
},
["Quest Tracker Velkein"] = {
340455,
},
["Zahnstocher rufen"] = {
340465,
340466,
},
["Waffe einsammeln"] = {
340468,
1242253,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Hochkonzentrierte Anima"] = {
340477,
342322,
},
["Explosiver Fungisturm"] = {
340482,
},
["Lindern"] = {
340484,
345140,
},
["Linderungsstab"] = {
340485,
340486,
340491,
},
["Gelindert"] = {
340488,
},
["Kohlenpfannenwechsel"] = {
340490,
},
["Stachelbombardement"] = {
340493,
340494,
},
["Feurige Kohlenpfanne für Erfolg geschafft"] = {
340495,
},
["'Glutexplosion' für Erfolg geschafft"] = {
340496,
},
["Schwelende Kohlenpfanne für Erfolg geschafft"] = {
340499,
},
["Schreckliches Schmettern"] = {
340500,
427001,
427002,
427007,
451115,
451116,
451117,
},
["Lodernde Kohlenpfanne für Erfolg geschafft"] = {
340501,
},
["Befriedeter Geist"] = {
340502,
},
["Umbralsichelhorn"] = {
340503,
},
["Zerekriss"] = {
340505,
},
["Begleiter der Herrin"] = {
340506,
},
["Korinnas Befreiung"] = {
340507,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Aufspießender Blick"] = {
340512,
340528,
},
["[DNT] KT Ritual Channel"] = {
340513,
},
["[DNT] Convo: Reagents Placed"] = {
340515,
},
["[DNT] Coffer Opened"] = {
340518,
},
["[DNT] KT Stab"] = {
340521,
},
["[DNT] Event: KT Ritual Fails"] = {
340522,
},
["[DNT] Event: KT Calls Guards"] = {
340523,
},
["[DNT] Necromantic Feedback"] = {
340525,
},
["Borkenhart"] = {
340529,
},
["Smörgåsbord"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Nekromantische Rückkopplung"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Eigenartiges Fleisch"] = {
340539,
340547,
340548,
},
["Kraft des Bären"] = {
340540,
340541,
377842,
393903,
},
["Angeborene Entschlossenheit"] = {
340543,
377811,
},
["Regeneration anregen"] = {
340544,
},
["Unermüdliche Verfolgung"] = {
340545,
340546,
377801,
393897,
},
["Unaufhaltsames Wachstum"] = {
340549,
382559,
},
["Auf alles gefasst"] = {
340550,
},
["Unkontrollierte Aggression"] = {
340552,
},
["Rute des Peinigers"] = {
340554,
340650,
},
["Animazapfen sammeln"] = {
340557,
},
["Xy'mox, Phasenübergang"] = {
340558,
},
["Bewegte Erde"] = {
340561,
442412,
},
["Diabolischer Blutstein"] = {
340562,
340563,
},
["Giegerschmettern"] = {
340567,
},
["Borgullas Zorn"] = {
340568,
},
["Erstickende Schatten"] = {
340571,
1246589,
1246735,
},
["Activate Object - CustomSpell01"] = {
340572,
},
["Activate Object - CustomSpell04"] = {
340574,
345942,
345943,
345944,
345945,
345946,
},
["Activate Object - CustomSpell05"] = {
340575,
},
["Activate Object - CustomSpell06"] = {
340576,
},
["Activate Object - CustomSpell07"] = {
340577,
},
["Kontaminierter Pollen"] = {
340578,
340579,
},
["Quälerisches Schmettern"] = {
340581,
},
["Oberflächliche Einsicht"] = {
340582,
},
["Mäßige Einsicht"] = {
340583,
},
["Tiefgehende Einsicht"] = {
340584,
},
["Verzauberndes Auge"] = {
340590,
},
["Läuternder Ton"] = {
340592,
},
["Verwirrendes Schmettern"] = {
340593,
},
["Elender Rülpser"] = {
340594,
340596,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Tanz in den Schatten"] = {
340597,
},
["Seelenschemen, Gesundheitsüberprüfung"] = {
340599,
},
["Abschluss: Blutung"] = {
340601,
385951,
},
["Abschluss: Schwarzpulver"] = {
340603,
385948,
},
["Pierced Soul Ghost Visual"] = {
340604,
},
["Animabehälter einsammeln"] = {
340606,
},
["Gas ausstoßen"] = {
340611,
340625,
},
["Formation 1 richtig"] = {
340615,
},
["Augenblick der Klarsicht"] = {
340616,
392220,
1272262,
},
["Geringe Seele verschlingen"] = {
340617,
},
["Einkleiden"] = {
340618,
},
["Pflanzliche Wiederherstellung"] = {
340621,
},
["Quest Tracker Rattlebag"] = {
340624,
},
["Verrottend"] = {
340630,
},
["Formation 2 richtig"] = {
340632,
},
["Stinkende Pfütze"] = {
340638,
},
["Stinkend"] = {
340640,
340645,
340654,
},
["Todeshieb"] = {
340642,
342924,
},
["Tollars wildes Dreschen"] = {
340643,
340644,
340651,
340653,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Hammer Throw"] = {
340659,
},
["Chiffre der Aufblähung"] = {
340660,
340661,
340667,
340669,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Seltene Marken abgeben"] = {
340671,
},
["Kugel der erdrückenden Dunkelheit"] = {
340672,
340673,
},
["Tollars verstecktes Fläschchen der Stärkung"] = {
340676,
340677,
},
["Dankbarkeit des Provosten"] = {
340680,
},
["Wut veräußerlichen"] = {
340681,
340689,
340695,
340704,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Schleier der Düsternis"] = {
340685,
340687,
341719,
341720,
},
["Unermüdlicher Jäger"] = {
340686,
340688,
},
["Kalte Luft"] = {
340690,
},
["Veräußerlichte Wut"] = {
340693,
},
["Plötzlicher Überfall"] = {
340694,
340698,
384667,
1244483,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Fleischfresserinstinkt"] = {
340705,
390902,
},
["Präzise Ausrichtung"] = {
340706,
},
["Zorn des Firmaments"] = {
340708,
384656,
},
["Fetzen untersuchen"] = {
340709,
},
["Seng"] = {
340710,
},
["Kill Credit - Broker Corpse"] = {
340711,
},
["Entstellter Aufruhr"] = {
340712,
},
["Formation 3 richtig"] = {
340715,
},
["Karpal"] = {
340717,
},
["Kriegshetzer"] = {
340718,
},
["Umbralintensität"] = {
340719,
383195,
},
["Stellare Inspiration"] = {
340720,
383194,
},
["Turmtodesschabe"] = {
340721,
},
["Zischende Todesschabe"] = {
340722,
},
["Trenner"] = {
340723,
},
["Launische Eruption"] = {
340724,
},
["Gefräßige Gliedmaße"] = {
340725,
},
["Raserei der Baronin"] = {
340727,
},
["Fataler Griff"] = {
340728,
1256204,
1256210,
},
["Totentanzbombe"] = {
340729,
340730,
},
["Regenbogenansturm"] = {
340733,
340734,
340736,
},
["Trügerische Abbilder"] = {
340737,
340738,
},
["Dunkles Toxin"] = {
340739,
342904,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Sande der Verzweiflung"] = {
340742,
340744,
},
["Jimi"] = {
340743,
},
["Seltsam immaterieller Schlüssel"] = {
340745,
340747,
347967,
},
["Tückisches Toxin"] = {
340746,
},
["Dunkler Kern"] = {
340749,
},
["Blätter tragen"] = {
340752,
},
["Chromiezeit - Kick"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Greifarmprothese"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Umhang des Todes"] = {
340766,
},
["Chromies Teleportationsschriftrolle"] = {
340767,
341154,
341159,
341251,
341259,
341265,
},
["[DNT] Take Staff"] = {
340771,
340780,
},
["Tollars eigenwillige Scheuklappe"] = {
340774,
},
["In Nähe des Übungsedelsteins"] = {
340776,
},
["Eis auftauchen"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portal zum Apex der Herrschaft"] = {
340785,
340829,
},
["[DNT] Send Event - Borgulla"] = {
340790,
},
["[DNT] Fight Borgulla - Cover Spell"] = {
340791,
},
["Ping Spawner"] = {
340792,
},
["Schreckenslohensalve"] = {
340799,
342561,
},
["Eisiges Beben"] = {
340800,
},
["Zusammengekauertes Schnitzen"] = {
340801,
340804,
340830,
347972,
347973,
347974,
},
["Seismische Verschiebung"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Kraftvolles Brüllen"] = {
340816,
1255385,
},
["In der Dunkelheit kauern"] = {
340823,
},
["Seelensengen"] = {
340824,
340842,
},
["Einfacher Foliant der Knochenbindung"] = {
340825,
},
["Schlangendressur leicht gemacht"] = {
340826,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Ungezügelte Dunkelheit"] = {
340836,
},
["Guillotine rufen"] = {
340839,
},
["Portal vom Apex der Herrschaft"] = {
340840,
},
["Naxx rufen"] = {
340841,
},
["Rauer Überzug"] = {
340844,
340846,
},
["Stygische Greifkette"] = {
340845,
340853,
340868,
},
["Ernter der Schatten"] = {
340850,
340855,
340856,
340861,
},
["Bloßgestellt!"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Verschmähtenwort: Schild"] = {
340867,
340885,
},
["Grimmige Bindungen"] = {
340869,
340871,
},
["Überquellender Stolz"] = {
340873,
342332,
},
["Schreckensimpuls"] = {
340875,
1258798,
1258802,
},
["Hallender Ruf"] = {
340876,
},
["[DNT] Test Sound Anima Ardenweald"] = {
340878,
},
["Gasschlag"] = {
340879,
},
["Illusion: Gunst der Jagd"] = {
340881,
},
["Gasbeutel rufen"] = {
340882,
},
["Die Gefallenen rufen"] = {
340883,
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["Freuden des Fliegens"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Open Chamber Door [DNT]"] = {
340916,
},
["Gestaltloser Scharfrichter"] = {
340928,
340969,
},
["Schelmischer Schuss"] = {
340975,
357399,
},
["Professions - Reuse"] = {
341000,
},
["Force Door (DNT)"] = {
341077,
},
["Entflammende Schlundratte"] = {
341081,
341082,
},
["Ermächtigendes Gas"] = {
341083,
},
["Schwarmwirt"] = {
341095,
},
["Konstruktverstärkung"] = {
341096,
},
["Animastromstabilisator"] = {
341097,
341284,
},
["Erlösung des Todes"] = {
341098,
341100,
},
["Hände schärfen"] = {
341099,
},
["Fragmentierter Felsbrocken"] = {
341102,
341483,
},
["Todesblitzsalve"] = {
341104,
387411,
387412,
455839,
},
["Totale Finsternis"] = {
341106,
1240206,
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Astralansturm"] = {
341107,
},
["[DNT] Dragged"] = {
341112,
341119,
341121,
},
["[DNT] Summon Corpse"] = {
341113,
341123,
},
["Kräftig"] = {
341114,
341115,
391254,
},
["Kosmosschauer"] = {
341116,
341120,
341122,
341126,
},
["Flinkhuf"] = {
341117,
},
["Knochenschneider"] = {
341127,
},
["Mitfühlender Verlust"] = {
341128,
},
["Dienstgebunden"] = {
341129,
},
["Animaabstimmung"] = {
341132,
341135,
341186,
341253,
},
["Zuckende Schattententakel"] = {
341137,
341138,
341140,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Gepeinigte Explosion"] = {
341143,
352248,
},
["Pilzreifung"] = {
341144,
},
["Geschärfte Ermächtigung"] = {
341145,
},
["Sündenblitzsalve"] = {
341146,
},
["Freie Anima beschwören"] = {
341148,
341149,
341216,
341221,
341287,
341288,
},
["Gormauftauchen"] = {
341152,
},
["Stygisches Magma"] = {
341155,
341173,
343146,
},
["Spiegelprisma tragen"] = {
341158,
},
["Kalisthenes Herausforderung"] = {
341162,
341348,
},
["Sporen sammeln"] = {
341164,
},
["Mentale Agilität"] = {
341167,
},
["Weggeworfener Zauberfoliant"] = {
341169,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Sporenprobe sammeln"] = {
341172,
},
["Akolythenverkleidung"] = {
341175,
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Leerenraserei"] = {
341176,
341177,
469968,
1245952,
},
["Fähigkeitsausruf: Infektiöser Regen"] = {
341180,
},
["Den Professor rufen"] = {
341181,
},
["Pilz gefüttert"] = {
341182,
},
["Todesende"] = {
341184,
},
["Boss 04, Müllraum freigemacht"] = {
341195,
341201,
},
["Schlachtfeldeinfallsreichtum"] = {
341203,
341204,
},
["Späherkarte - Kyrianerauswahl abgeschlossen"] = {
341210,
},
["Armbrust der Schlundgebundenen"] = {
341212,
341220,
},
["Loyalen Gargon beschwören"] = {
341218,
},
["Späherkarte - Ardenwaldauswahl abgeschlossen"] = {
341224,
},
["Späherkarte - Maldraxxusauswahl abgeschlossen"] = {
341225,
},
["Späherkarte - Revendrethauswahl abgeschlossen"] = {
341227,
},
["Nidor Ocularis"] = {
341228,
},
["Geweih platzieren"] = {
341229,
},
["Überquellender Erfahrungsreichtum"] = {
341235,
},
["Mehr als ein guter Riecher"] = {
341236,
},
["Schatz des Zuchtmeisters"] = {
341237,
348233,
},
["Verbesserte Leerengestalt"] = {
341240,
},
["Kael'thas Dummy Data"] = {
341241,
},
["Kämmererchor"] = {
341245,
},
["Stechender Streich"] = {
341246,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Optimale Ruhe"] = {
341248,
341381,
},
["Grausige Wut"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Schattenweberbeschwörungsformel"] = {
341267,
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Plötzliche Frakturen"] = {
341272,
},
["Ausbreitende Dunkelheit"] = {
341273,
341282,
341291,
},
["Illusion: Unvergänglicher Geist"] = {
341276,
},
["Neu geboren"] = {
341280,
341448,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Oublions Chiffre"] = {
341286,
},
["Schlundkriecher"] = {
341289,
},
["Aschenmampfer"] = {
341292,
},
["Rasende Schlundratte"] = {
341293,
},
["Schlundpirscher"] = {
341295,
},
["Moment der Brillanz"] = {
341296,
},
["Torghastlauerer"] = {
341298,
},
["Meisterhaft gefertigte Schlinge des Manipulators"] = {
341300,
341304,
341351,
341352,
341520,
341521,
341522,
},
["Lavendelknabberer"] = {
341301,
},
["Remornias Wille"] = {
341302,
},
["Fragmentierte Trümmer"] = {
341305,
341306,
341307,
},
["Septischer Schock"] = {
341309,
},
["Peitschennarben"] = {
341310,
},
["Rekuperator"] = {
341312,
378996,
},
["Zur Winterkönigin bewegen"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Flüchtiger Geist"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Animasamen aufladen"] = {
341320,
},
["Animasammler beschwören"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Abwehrschuss"] = {
341323,
341346,
},
["Unkontrollierte Dunkelheit"] = {
341324,
341375,
343174,
},
["Kontrollierte Zerstörung"] = {
341325,
383669,
453268,
},
["Animawert"] = {
341343,
},
["Verdorrender Boden"] = {
341344,
},
["[DNT] Throw Spear"] = {
341345,
341568,
341573,
341574,
341575,
341577,
},
["Animakäfig in der Nähe"] = {
341347,
},
["Tödliches Doppelpack"] = {
341350,
},
["Unheilige Infusion"] = {
341358,
341456,
},
["Seelensucher"] = {
341359,
341455,
341486,
341487,
},
["Strom der Qual"] = {
341360,
341454,
341526,
341528,
},
["Gefrorene Flamme"] = {
341362,
341452,
341511,
341512,
341513,
341514,
},
["Schutz des Erzlichs"] = {
341365,
},
["Dämmergriff"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Reflektierender Panzer"] = {
341369,
},
["Aufsteigende Dunkelheit"] = {
341370,
},
["Schwindende Dunkelheit"] = {
341373,
},
["Bezichtigung"] = {
341374,
},
["Play RTC: Hand of Courage Death"] = {
341377,
},
["Tiefe Loyalität"] = {
341378,
},
["Schützendes Feld"] = {
341382,
341384,
341525,
341527,
348547,
},
["Endloser Durst"] = {
341383,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Sengende Züchtigung"] = {
341391,
341419,
341426,
341731,
341732,
341733,
},
["Sphärische Umleitung"] = {
341393,
341395,
341396,
341397,
},
["Spielercharakterphase/-auren nach 5 Sek. aktualisieren"] = {
341394,
},
["Bußfertigkeit beurteilen"] = {
341402,
341411,
},
["Vorsichtig heben"] = {
341403,
},
["Orbitalexplosion"] = {
341404,
341405,
341406,
1252522,
1252701,
},
["Seuchenbombe schleudern"] = {
341407,
},
["Anhänger: Secutor Mevix"] = {
341412,
},
["Anhängerin: Gunn Knochenschlinger"] = {
341413,
},
["Anhängerin: Rencissa der Dynamo"] = {
341414,
},
["Anhängerin: Khaliiq"] = {
341415,
},
["Vulgärer Verbündeter"] = {
341416,
341422,
},
["Anhänger: Seuchi"] = {
341417,
},
["Anhänger: Rathan"] = {
341418,
},
["Klinge des Zauberers"] = {
341420,
},
["Zwillingsseelen"] = {
341423,
},
["Mantel des Ritualisten"] = {
341424,
},
["Mieten"] = {
341425,
},
["Amethystinfärbemittel"] = {
341428,
},
["Schmiede der Bande aktivieren"] = {
341431,
},
["Bodeneffekt"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Konflux der Elemente"] = {
341446,
},
["Evolvierter Schwarm"] = {
341447,
},
["Spitze des Rudels"] = {
341450,
377835,
},
["Kind der Wildnis"] = {
341451,
},
["9.0 Pre-Launch Maw Affix"] = {
341462,
},
["Wurfbereit"] = {
341464,
},
["Ich will hoch geworfen werden!"] = {
341465,
},
["Ich will niedrig geworfen werden!"] = {
341466,
},
["Ich will nach links geworfen werden!"] = {
341467,
},
["Ich will nach rechts geworfen werden!"] = {
341468,
},
["Verzauberter Sonnenschirm"] = {
341469,
},
["Durch die Luft segeln"] = {
341470,
},
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Zerschmetterndes Schrapnell"] = {
341480,
341481,
},
["Fragmentierter Einschlag"] = {
341482,
341484,
},
["Blutlicht"] = {
341489,
343306,
343384,
344234,
344235,
346301,
},
["Die Blutlaterne"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Schattenhafte Erscheinungen"] = {
341491,
},
["Unsterbliche Todesschabe"] = {
341493,
},
["Verwesende Schlundratte"] = {
341494,
},
["Scharfklaue"] = {
341495,
},
["Ensemble: Vernähte Autorität von Maldraxxus"] = {
341496,
},
["Todessucher"] = {
341497,
},
["Ensemble erschaffen: Vernähte Autorität von Maldraxxus"] = {
341498,
},
["Ensemble: Vernähte Inbrunst von Maldraxxus"] = {
341499,
},
["Ensemble erschaffen: Vernähte Inbrunst von Maldraxxus"] = {
341500,
},
["Ensemble: Vernähte List von Maldraxxus"] = {
341501,
},
["Ensemble erschaffen: Vernähte List von Maldraxxus"] = {
341502,
},
["Ensemble: Vernähter Leitsatz von Maldraxxus"] = {
341503,
},
["Ensemble erschaffen: Vernähter Leitsatz von Maldraxxus"] = {
341504,
},
["Ein wiedervereinigtes Paar"] = {
341505,
341506,
341507,
341508,
},
["Zauser"] = {
341515,
},
["Jiggles"] = {
341516,
},
["Stachelschlundgormling"] = {
341519,
},
["In Schatten gehüllt"] = {
341529,
341530,
382515,
386165,
417623,
417651,
1308499,
},
["Schnelle Entscheidungen"] = {
341531,
382503,
},
["Ins Nichts auflösen"] = {
341532,
341533,
382514,
386237,
},
["Eilige Vorbereitung"] = {
341534,
378803,
},
["Auf alles vorbereitet"] = {
341535,
},
["Vergiftetes Katar"] = {
341536,
},
["Gut platzierter Stahl"] = {
341537,
},
["Zerfleddern, Zerfleischen"] = {
341538,
},
["Tödliche Gifte"] = {
341539,
},
["Gefahr hoch drei"] = {
341540,
1214935,
},
["Chancenberechnung"] = {
341546,
},
["Tiefere Dolche"] = {
341549,
341550,
382517,
383405,
},
["Bombardement der Steingeborenen"] = {
341555,
341558,
341561,
341563,
353233,
},
["Geplante Hinrichtung"] = {
341556,
382508,
},
["Stilettstakkato"] = {
341559,
382509,
},
["Durchlöcherte Adern"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Heulender Seelenkern"] = {
341576,
},
["Klagender Schuss"] = {
341580,
},
["Experimenteller Seuchenverbreiter"] = {
341582,
341588,
341613,
},
["Auge des Kerkermeisters, Todesstrafe"] = {
341584,
},
["Experimentellen Seuchenverbreiter ausleihen"] = {
341585,
},
["Experimentelle Flüssigkeit"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Schmerzensschrei"] = {
341596,
397892,
},
["Illusion: Unumstößliche Entschlossenheit"] = {
341598,
},
["Chor der toten Seelen"] = {
341602,
341645,
341646,
348979,
},
["[DNT] Perfect Strike"] = {
341603,
},
["[DNT] Perfect Sweep"] = {
341604,
},
["[DNT] Perfect Parry"] = {
341605,
355859,
},
["[DNT] Kill Credit: Perfect"] = {
341606,
355846,
},
["Schleierdurchdringende Sicht"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Zur Existenz zurückkehren"] = {
341614,
},
["Boost Experience - BfA / Shadowlands - Gryphon Teleport"] = {
341618,
},
["Entblößte Kognition"] = {
341623,
},
["Sonnenschirm der Gräfin"] = {
341624,
},
["Entblößtes Herz"] = {
341625,
},
["Seele verschwinden lassen"] = {
341626,
341633,
344948,
},
["Experimentelle Flüssigkeit anwenden"] = {
341627,
341628,
},
["Sonnenschirmfall"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Kill Credit: Focus Placed"] = {
341631,
},
["Experimentelle Überladung"] = {
341632,
},
["Farbwechselschleim"] = {
341635,
},
["Hofsündenmähre"] = {
341639,
},
["Seite 76 des Necro-mjam-nicon"] = {
341641,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Emenis wanderndes Fleisch"] = {
341650,
},
["Lasst uns Ball spielen!"] = {
341657,
341702,
},
["Ein Teil von vielen"] = {
341658,
341700,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Dankbare Larven"] = {
341664,
},
["Larvenspritzer"] = {
341666,
341668,
},
["Credit - Offered Invite to Paragon [DNT]"] = {
341667,
},
["Plummet [DNT]"] = {
341669,
341676,
341679,
431982,
},
["Katalysatorsameninfusion"] = {
341670,
},
["Gepanzertes Hauen"] = {
341672,
},
["Miniaturisiertes Phylakterium"] = {
341673,
341674,
},
["Stygischer Hieb"] = {
341675,
},
["Schicker schwarzer Sonnenschirm"] = {
341678,
},
["Animaverschlingen"] = {
341681,
341683,
341711,
},
["Verwitterter violetter Sonnenschirm"] = {
341682,
},
["Laterne beschwören"] = {
341686,
341687,
},
["Wurfkopf"] = {
341698,
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Hallender Verstärker"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Schreiende Statuetten"] = {
341721,
},
["Wut des eisigen Champions"] = {
341724,
341725,
377076,
377077,
},
["Seele besänftigen"] = {
341726,
350067,
},
["Stein wiederherstellen"] = {
341735,
},
["Reset Tracking Quests"] = {
341736,
348122,
},
["Auralfraktur"] = {
341737,
341738,
},
["Unwahrscheinlich veränderliche Kugel"] = {
341745,
},
["In Anima verwurzelt"] = {
341746,
},
["Überwältigendes Elend"] = {
341747,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Gewaltsames Entziehen"] = {
341751,
341752,
341759,
},
["Hängender Seelenfänger"] = {
341753,
341754,
341756,
},
["Klebrig!"] = {
341757,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Veränderliche Stärkung"] = {
341762,
341763,
},
["Flüchtige Kugel"] = {
341764,
341768,
},
["Kriegsflickdüsterhund"] = {
341766,
},
["Grabesstachel"] = {
341771,
},
["Uralte Nachricht"] = {
341773,
},
["Starkwinddunkelmähne"] = {
341776,
},
["Körperlose Welle"] = {
341780,
341783,
},
["Nekrolords"] = {
341782,
},
["Seuchenstecher"] = {
341785,
341786,
},
["Portal von Thros"] = {
341789,
},
["Seuchling rufen"] = {
341790,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Schlüsselaura"] = {
341794,
},
["Seuchling"] = {
341797,
},
["Brandmal der Instabilität"] = {
341798,
341799,
},
["Stygische Lache"] = {
341803,
341809,
341812,
346818,
},
["Bedächtiges Nachsinnen"] = {
341804,
341824,
343290,
},
["Entstellter Götze"] = {
341805,
},
["Verzerrtes Stundenglas"] = {
341813,
341814,
},
["Aegis der verlorenen Seelen"] = {
341817,
341818,
},
["Eitriger Spuk"] = {
341825,
},
["Stygischer Blitz"] = {
341828,
},
["Stygischer Ruf"] = {
341830,
341831,
341832,
341846,
341847,
341848,
},
["Success [DNT]"] = {
341834,
456756,
1231337,
1231652,
1231678,
},
["Stab des Primus"] = {
341836,
},
["Ruhm der Bastion"] = {
341837,
341838,
},
["Illusion: Transzendente Seele"] = {
341842,
},
["Samen ernten"] = {
341845,
},
["Illusion: Wilde Seele"] = {
341849,
},
["Schattenfrostatem"] = {
341856,
341858,
},
["Eisiger Schwung"] = {
341871,
341872,
},
["Unterkühlter Speichel"] = {
341883,
},
["Wutanfallgespräch"] = {
341888,
},
["Unheilige Inbrunst"] = {
341902,
341910,
},
["Aschentinte"] = {
341908,
},
["Schleimhautpigmente"] = {
341909,
},
["Gezackte Knochensäge"] = {
341911,
},
["Maske des Seuchenarzts"] = {
341912,
},
["Donnerpilz"] = {
341915,
341916,
341950,
},
["[DNT] Spear Override"] = {
341917,
},
["Übungswaffen"] = {
341925,
},
["[DNT] Sword and Board Override"] = {
341934,
},
["[DNT] Perfect Attack"] = {
341938,
342006,
},
["[DNT] Perfect Block"] = {
341940,
},
["[DNT] Perfect Bash"] = {
341943,
},
["[DNT] Bash Cover"] = {
341944,
},
["Essenzschröpfer"] = {
341951,
341953,
},
["Die spektralen Hände Arcadnes"] = {
341954,
341955,
},
["Lärm der Menge"] = {
341956,
},
["Erzwungene Reue"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Summon Emeni [DNT]"] = {
341963,
},
["Wachstum abgeschlossen"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Herzräuber"] = {
341968,
},
["Verdorrender Ausstoß"] = {
341969,
},
["Knolle des Nachthöflings"] = {
341971,
},
["Seelenexplosionstalisman"] = {
341973,
341976,
341978,
},
["Small Abom Caster Cosmetics"] = {
341974,
346223,
},
["Empower Area (Induction) [DNT]"] = {
341975,
},
["Anstrengungen in Eiskrone"] = {
341980,
},
["Weitere Anstrengungen"] = {
341981,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Übungsgewand"] = {
341985,
},
["Hammer des Schmieds"] = {
341987,
342042,
343068,
343410,
},
["Nekrotische Axt"] = {
341994,
},
["Bündel des Nachthöflings"] = {
341996,
},
["[DNT] Credit: Anima Siphoned (Medium)"] = {
341998,
},
["[DNT] Credit: Anima Siphoned (Large)"] = {
341999,
},
["Cosmetic - Cat Boots"] = {
342003,
},
["[DNT] Unarmed Override"] = {
342004,
},
["[DNT] Expecting Attack"] = {
342007,
},
["Arcadnes Mal des Schmauses"] = {
342008,
342024,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Sturm der Dolche"] = {
342010,
342014,
342020,
342140,
},
["[DNT] Expecting Kick"] = {
342011,
},
["[DNT] Perfect Dodge"] = {
342012,
},
["[DNT] Dodge Cover"] = {
342013,
},
["Treuer Steingeborener"] = {
342021,
342165,
342171,
348444,
},
["Arcadnes Ritualmaske"] = {
342023,
342025,
},
["Stinkendes Organ"] = {
342028,
342031,
},
["Glubscherfernglas"] = {
342032,
342035,
},
["Emenis Mordsurlaub"] = {
342033,
342087,
},
["Erinnerung wiederherstellen"] = {
342040,
367716,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Unheilvolle Klinge"] = {
342045,
342046,
342047,
342136,
342138,
},
["Gemeinsam stark"] = {
342051,
},
["Schlundgebundener Panzer"] = {
342057,
365594,
},
["Segen des Seelenbands"] = {
342059,
},
["Künstlerisch tätig"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Sprungsporen"] = {
342070,
342099,
342105,
},
["Echoortung"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Wieder ein Name von der Liste"] = {
342085,
},
["Schneefeld"] = {
342086,
1236194,
1236412,
1236427,
},
["Rudeltier rufen"] = {
342100,
},
["Anhänger: Molako"] = {
342101,
},
["Anhänger: Ispiron"] = {
342102,
},
["Anhängerin: Hala"] = {
342104,
},
["Slaycation Done [DNT]"] = {
342108,
},
["Remove TBYB Auras"] = {
342111,
},
["Barrier Target - Sound Only"] = {
342117,
344638,
345114,
345975,
346540,
347777,
347852,
369020,
},
["Venthyrsündenstein"] = {
342122,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["[DNT] Jail Backup"] = {
342128,
342129,
},
["Ping Defiled Engineer"] = {
342131,
},
["Regen der Weisheit"] = {
342141,
342143,
342148,
342150,
},
["Wankelmütig"] = {
342146,
},
["Free Transmog [DNT]"] = {
342151,
},
["Mit gutem Beispiel vorangehen"] = {
342156,
342181,
},
["Kolossaler Kern"] = {
342158,
},
["Kill Credit: Charge the Core"] = {
342161,
},
["Kern nehmen"] = {
342169,
1237139,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Das Konstrukt verkörpern"] = {
342174,
342179,
342183,
},
["Stinkende Böe"] = {
342182,
342184,
342185,
342186,
},
["Kern einsetzen"] = {
342188,
381331,
381333,
381334,
381335,
},
["Segen der Steingeborenen"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["Der Knopf"] = {
342193,
},
["Schlüssel des Hundemeisters"] = {
342195,
342220,
},
["[DNT] Balmedar's Portal"] = {
342197,
},
["[DNT] Summon Portal"] = {
342198,
413266,
},
["[DNT] Ping: Balmedar Open Portal"] = {
342201,
},
["Seelenverschmolzene auflösen"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Set Falir Tracking Quest"] = {
342211,
},
["Set Up Falir"] = {
342212,
},
["[DNT] Teleport: Seat of the Priumus"] = {
342213,
},
["Glenzu Original (DNT)"] = {
342214,
},
["[DNT] Force Demon Creator to Fade"] = {
342215,
351495,
},
["Extraglibberiger Gormschleim"] = {
342216,
342224,
},
["Begrüßung des gefallenen Prinzen"] = {
342217,
},
["Entspannt Euch!"] = {
342223,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Arkanes Echo"] = {
342231,
342232,
464515,
1228220,
1293543,
},
["Zu einem Duell herausfordern"] = {
342236,
},
["Rekrutenprüfung"] = {
342237,
},
["Eisstoß"] = {
342240,
384357,
466467,
466469,
470194,
},
["Meister der Zeit"] = {
342249,
},
["Tückisches Abschlachten"] = {
342253,
342254,
},
["Schattenstreitkräfte rufen"] = {
342256,
342257,
342258,
342259,
342260,
},
["ReverseCast: Duel (JDA)"] = {
342263,
},
["Feurige Adern"] = {
342266,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Unermüdliches Laufen"] = {
342270,
342309,
},
["Stolz des Sonnenkönigs"] = {
342272,
342273,
},
["Dank der Befreiten"] = {
342276,
},
["Nektar werfen"] = {
342279,
},
["Replizierende Anima"] = {
342282,
},
["Gier des Sonnenkönigs"] = {
342283,
342307,
},
["Nekrotische Kontrolle"] = {
342284,
342301,
},
["Stygia extrahieren"] = {
342285,
347666,
347667,
347669,
},
["Geringe Sünden und Leid"] = {
342287,
},
["Große Sünden und Leid"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Schlundriss"] = {
342292,
},
["Feuriger Impuls"] = {
342294,
},
["Kleiner Wolkenhaufen"] = {
342296,
},
["Broker Curator Phase 1 Spell Rotator"] = {
342297,
},
["Provostmechaniker"] = {
342298,
352323,
},
["Netz geben"] = {
342299,
},
["Ewige Einsicht"] = {
342314,
342315,
342316,
},
["Tachyonsprung"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Wollust des Sonnenkönigs"] = {
342318,
},
["Wollust"] = {
342319,
},
["Leicht konzentrierte Anima"] = {
342320,
},
["Legendary Crafting - Teach Recipes - Blacksmithing (DNT)"] = {
342323,
},
["Legendary Crafting - Teach Recipes - Jewelcrafting (DNT)"] = {
342324,
},
["Legendary Crafting - Teach Recipes - Leatherworking (DNT)"] = {
342325,
},
["Legendary Crafting - Teach Recipes - Tailoring (DNT)"] = {
342327,
},
["Accessoire ändern"] = {
342329,
},
["Herzlose Absorption"] = {
342331,
},
["Aufgestiegene Himmelsmähne"] = {
342335,
},
["Pilzsuche"] = {
342337,
},
["Wurmlochfalle"] = {
342338,
342339,
342340,
},
["Wurmlochkrankheit"] = {
342341,
},
["Giftling"] = {
342350,
},
["Cheliceras Lied"] = {
342351,
342352,
342353,
},
["Schwingt Euch in die Lüfte"] = {
342361,
342369,
377920,
396737,
441514,
},
["Bewegungsgeschwindigkeitserhöhung der flüchtigen Geister"] = {
342363,
342364,
},
["Verstohlen"] = {
342366,
343019,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Faekonzentration"] = {
342371,
},
["Faetentakel"] = {
342372,
342373,
},
["Verbleibende Qualen"] = {
342374,
},
["Bösartiges Nachsinnen"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Mythische Saaten der Ausrottung"] = {
342381,
},
["Nekromachtinfusion"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Schleimspritzen"] = {
342386,
},
["Verlorene Seuchenschleife der Baronin"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Fahrzeug 2 benutzen"] = {
342389,
},
["Maldos Seelensprenger"] = {
342390,
},
["Ausmerzendes Spalten"] = {
342391,
},
["Herausforderndes Stampfen"] = {
342392,
342393,
},
["Faeglückslaterne"] = {
342399,
},
["Furchterregender Flug"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Göttliche Fee"] = {
342402,
},
["Siegreiches Brüllen"] = {
342404,
},
["Traumgesponnene Pilze"] = {
342409,
},
["Handschuhe des Gedankenzauberers"] = {
342411,
},
["Ohrwurm"] = {
342412,
},
["Gebrochener Gedankenkreischer"] = {
342413,
342414,
},
["Talbadars Strategie"] = {
342415,
342416,
},
["Ingenieursrucksack"] = {
342418,
},
["Kettet sie an!"] = {
342419,
342420,
346955,
},
["Bedienungsanleitung"] = {
342421,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Rüstung des Klingentänzers"] = {
342423,
342426,
},
["Spritzer animageladenen Winds"] = {
342427,
342428,
},
["Animation überschreiben"] = {
342429,
360249,
360250,
376629,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Verbleibendes Sonnenpartikel"] = {
342432,
342433,
342434,
},
["Umarmung der Sonne"] = {
342435,
344412,
},
["Summon Soot (DNT)"] = {
342436,
},
["Unbändiges Gebräu"] = {
342444,
},
["Korrosive Kohlensäure"] = {
342445,
342446,
},
["Blumenkrone"] = {
342447,
},
["Strahlenkranz der Reinheit"] = {
342448,
},
["Ungefilterte Knochenbrühe"] = {
342453,
},
["Schädelschoner"] = {
342454,
},
["Rote Augenlinse"] = {
342455,
},
["Tanzfieber"] = {
342456,
342457,
342856,
342859,
342861,
345420,
347342,
347347,
347350,
347355,
347364,
347434,
347488,
},
["Faenachbeben"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Wurfspeerwirbel"] = {
342462,
342464,
},
["Vogel der Freude"] = {
342468,
},
["Kael'thas RP Teleport to Arena"] = {
342469,
},
["Profuse Anima"] = {
342470,
342471,
},
["Kael'thas RP Teleport Away"] = {
342473,
342475,
},
["Phönixflucht"] = {
342474,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Stygischer Dämpfer"] = {
342478,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Sechsmeilenrucksack"] = {
342483,
},
["Stygische Dämpfung"] = {
342484,
342485,
},
["Tellermeister Stue"] = {
342487,
342490,
},
["9.0 Maldraxxusteller tragen"] = {
342491,
},
["Beobachtungsleuchtfeuer platzieren"] = {
342492,
},
["Entstellte Aufruhr"] = {
342496,
342525,
},
["Bank Access [DNT]"] = {
342501,
},
["[DNT] Remove Items"] = {
342502,
447435,
},
["[DNT] Taming Failure Aura"] = {
342512,
},
["[DNT] Taming Failure Aura Remove Stack"] = {
342517,
},
["Psychisches Joch"] = {
342519,
},
["Himmlische Erfrischung"] = {
342520,
342521,
342523,
},
["Schüsse berechnen"] = {
342522,
},
["Allumfassende Schüsse"] = {
342526,
342529,
345635,
},
["Mail Access [DNT]"] = {
342527,
},
["[DNT] Abandon Flayedwing"] = {
342528,
},
["Lich Cosmetic Empowerment Channel"] = {
342533,
},
["Self Channel Cosmetic"] = {
342538,
},
["Neuraler Begleiterverstärker"] = {
342540,
342541,
},
["Schlundrattenstinkdrüse"] = {
342546,
342547,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Mit Schlundratten vollgefressen"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Versengte Finger"] = {
342552,
},
["Larvenauftauchen"] = {
342553,
},
["Monstrosität verlassen"] = {
342558,
},
["Stygia verzerren"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
342573,
344307,
344308,
},
["Erdbrocken"] = {
342574,
342576,
342577,
342578,
342588,
407865,
407868,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Deckung für Hornansturm"] = {
342591,
},
["Schemenrune beschwören"] = {
342592,
},
["Schemenrune"] = {
342593,
},
["Gave Revendreth Hat (DNT)"] = {
342594,
},
["Gave Maldraxxus Hat (DNT)"] = {
342596,
},
["Gave Bastion Hat (DNT)"] = {
342597,
},
["Gave Ardenweald Hat (DNT)"] = {
342598,
},
["Beute des sündigen Kämpfers"] = {
342602,
345506,
345507,
345508,
345509,
},
["Beute des sündigen Herausforderers"] = {
342603,
345510,
345511,
345512,
345513,
},
["Beute des sündigen Rivalen"] = {
342604,
345514,
345515,
345516,
345517,
},
["Beute des sündigen Duellanten"] = {
342605,
},
["Beute des sündigen Gladiators"] = {
342608,
},
["Immunität gegen 'Macht von Maldraxxus'"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Seele gerettet"] = {
342616,
},
["Monströser Stoß"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Kaal wegstoßen, Teil 0 v2"] = {
342624,
342627,
},
["Drustblüte"] = {
342625,
342628,
342646,
342649,
},
["Düstergormling"] = {
342631,
342633,
},
["Bösartige Näherei"] = {
342632,
342662,
},
["Veränderlicher Katalysator"] = {
342634,
},
["Duellsieger"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Eisernes Reittier"] = {
342638,
347220,
},
["Animabeladen"] = {
342647,
},
["Mit flüchtiger Anima beladen"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Flüchtige Animainfusion"] = {
342655,
},
["Flüchtige Anima aufzehren"] = {
342659,
},
["Extraktor ermächtigen"] = {
342661,
342663,
},
["Musophober Oberschenkelknochen"] = {
342664,
},
["Bernsteinardenmotte"] = {
342666,
},
["Schillernder Schwirrling"] = {
342667,
},
["Wüstenschwingenjäger"] = {
342668,
365050,
},
["Blasser majestätischer Cervid"] = {
342671,
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Vespidenflatterer"] = {
342678,
365046,
},
["Tiefensternaurelid"] = {
342680,
},
["Messerblatteruption"] = {
342681,
},
["Fresser beschwören"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Gorger Maintain Aura"] = {
342688,
342711,
342713,
342714,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["Schlundrattenjunges"] = {
342693,
},
["Mit Anima vollgestopft"] = {
342694,
},
["Schlundrattenmutter"] = {
342695,
},
["[DNT] Drop Shard"] = {
342696,
},
["Mit flüchtiger Anima vollgestopft"] = {
342697,
},
["Flüchtige Animainfektion"] = {
342698,
},
["Schlüsselsteinaffix hinzufügen: Stolz"] = {
342699,
},
["Flüchtige Anima fressen"] = {
342700,
},
["Verrottender Sturm"] = {
342701,
342703,
342704,
342705,
342706,
},
["Instabiles Fleisch"] = {
342710,
342717,
},
["Steinzornausstoß"] = {
342712,
342722,
},
["Play RTC: Centerpiece Upgrade"] = {
342716,
342724,
},
["Upgrade Heart of the Forest 01 to 02 Credit [DNT]"] = {
342718,
},
["Upgrade Heart of the Forest 01 to 02 [DNT]"] = {
342719,
},
["Upgrade Heart of the Forest 02 to 03 Credit [DNT]"] = {
342720,
},
["Upgrade Heart of the Forest 02 to 03 [DNT]"] = {
342721,
},
["Stygischer Zwang"] = {
342725,
},
["Sorgenrenner beschwören"] = {
342726,
},
["Sorgenrenner besteigen"] = {
342727,
342756,
},
["Angemessen gekleidet"] = {
342730,
},
["Unersättliches Schmausen"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Permanentes Totstellen (Keine Todesanimation)"] = {
342734,
},
["Die Flickwerke"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Unersättlicher Hieb"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Kryogenisches Einfrieren"] = {
342747,
342755,
},
["Gefrorene Nerven"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Weinende Bürde"] = {
342752,
},
["Klammernder Nebel"] = {
342757,
342758,
},
["Schriftrolle der Blasen"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Schlundgebundenen Nötiger untersuchen"] = {
342769,
},
["Ausrottungssaaten"] = {
342770,
342776,
342777,
},
["Xennirs Schleier"] = {
342773,
},
["Macht der Verschmähten"] = {
342778,
342784,
342790,
},
["Kristallisierte Träume"] = {
342779,
342783,
},
["Markgraf Krexus' Tribut"] = {
342785,
342786,
},
["Leiche werfen"] = {
342787,
},
["Geschmuggelter Wildsamen"] = {
342789,
},
["Schattenlandemini: Großmeister Vole"] = {
342791,
},
["Präsentationssockel für Schattenlandemini: Großmeister Vole"] = {
342792,
},
["Murmelnder Schal"] = {
342793,
342796,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Krummer Schlüssel"] = {
342799,
342801,
},
["Bester Freund des Konstrukts"] = {
342803,
342811,
342825,
},
["Möglichkeitsmatrix"] = {
342815,
},
["Glevenorkan"] = {
342817,
342857,
1244557,
},
["Maske des Verkümmerns"] = {
342818,
342819,
},
["Naht"] = {
342821,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Schwerer Modus abgeschlossen"] = {
342828,
342975,
},
["End Scene Event (DNT)"] = {
342831,
},
["Overseer Story Gossip (DNT)"] = {
342832,
},
["Grand Theft Shadehound Credit"] = {
342836,
},
["[DNT] Shadowlands - Sound Squisher"] = {
342837,
},
["Rucksack von Sammler Kash"] = {
342841,
},
["Rucksack des sicheren Fallens"] = {
342842,
},
["Klebrige Katze"] = {
342845,
},
["Schmetterlinge"] = {
342846,
},
["Rhythmus von Revendreth"] = {
342847,
},
["Macht entfesseln"] = {
342854,
},
["Echokreischen"] = {
342862,
342863,
342864,
342865,
342866,
},
["Stasisschild"] = {
342874,
},
["Vom Wissen verweht"] = {
342878,
342880,
},
["Beschworener geborgener Prätor - Fahrzeug verlassen"] = {
342879,
},
["Zwielichtstaub"] = {
342886,
},
["Trank des ungehinderten Übertritts"] = {
342887,
},
["Ungehinderter Übertritt"] = {
342890,
},
["Ladungsexplosion"] = {
342892,
},
["Ominöses Starren"] = {
342893,
},
["Herausforderer der Aufgestiegenen"] = {
342894,
},
["Intellektuellenmonokel"] = {
342895,
},
["Giftiges Lecken"] = {
342896,
388747,
},
["Ersatzwaffe"] = {
342899,
},
["Unbegrenzte Seele der Macht"] = {
342901,
},
["Tramper"] = {
342902,
},
["Schleimauswurf"] = {
342906,
342907,
411808,
411811,
411813,
},
["9.0 - Schattenlande - Flug zur Bastion"] = {
342908,
},
["Notleuchtfeuer"] = {
342909,
342910,
},
["Kolossaler Energiestoß"] = {
342911,
},
["Klauenwache herbeirufen"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Ping Shandris"] = {
342917,
342918,
},
["Frostschlitzen"] = {
342922,
},
["Schwärende Klinge"] = {
342925,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Legendary Crafting - Finished - Cancel Auras"] = {
342930,
},
["Jagdstatus: Beute"] = {
342940,
},
["Jagdstatus: Jäger"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Projizierte Präsenz"] = {
342950,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Statusüberprüfung für Jagdbelohnungen"] = {
342959,
342960,
},
["Hundespurt"] = {
342963,
342965,
},
["Beginnen"] = {
342976,
472364,
1215063,
1215064,
},
["Osseinbarriere"] = {
342980,
},
["Stränge der Reinheit"] = {
342981,
342983,
342993,
342996,
},
["Falsche Antwort"] = {
342982,
345057,
1287951,
},
["Steinböenbildnis"] = {
342985,
},
["Tadel der Beobachterin"] = {
342987,
},
["Whisper [DNT]"] = {
342994,
},
["Blinder Hieb"] = {
343005,
},
["Unwillkommener Gast"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Jagdbelohnungen"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Verbesserter Teufelsrausch"] = {
343017,
},
["Tödlicher Sturzflug"] = {
343020,
343021,
},
["Second Sky Battle RTC"] = {
343030,
},
["Vorbereitungsteleport"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Send Event - Arena Greeting"] = {
343034,
343066,
},
["Entfesseltes Arkana"] = {
343041,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["[DNT] Bugfix Spell"] = {
343045,
343760,
343761,
343762,
343901,
343962,
343985,
344204,
344381,
348028,
1235309,
1235311,
},
["Magischer Panzer"] = {
343046,
},
["Cleanup Aura"] = {
343049,
},
["Set Ohm Tracking Quest"] = {
343051,
},
["Ohm vorbereiten"] = {
343052,
},
["Leichenbohrer"] = {
343053,
},
["Leichenmadenstrahl"] = {
343054,
},
["Schneidender Stoß"] = {
343055,
},
["Läuterungskanone"] = {
343056,
354667,
},
["Meisterhoffnungsbrecher"] = {
343061,
},
["Eisenpanzer"] = {
343062,
},
["Göttlicher Sturmangriff"] = {
343064,
343065,
343071,
343079,
},
["Lebensblitz"] = {
343069,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Eingegrabene Leiche"] = {
343074,
343075,
},
["Gehärteter Stachel"] = {
343078,
343080,
343081,
},
["Paragonschlitzen"] = {
343083,
},
["Abprallender Shuriken"] = {
343085,
343086,
},
["Tränen des Kummers"] = {
343091,
343092,
343093,
343094,
},
["Stygischer Atem"] = {
343098,
},
["Mal des Handwerkers I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Mal des Handwerkers II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Stechende Kälte"] = {
343101,
388929,
389058,
389278,
389285,
389286,
},
["Mal des Handwerkers III"] = {
343102,
343186,
343192,
343201,
343677,
343695,
},
["Mal des Handwerkers der Angeketteten Insel"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["Ein Echo im Dunkeln"] = {
343106,
},
["Vesperglockenläuten"] = {
343107,
},
["Großer Sieg"] = {
343108,
},
["Geringer Sieg"] = {
343109,
},
["Erlösung für den Erlöser"] = {
343114,
343116,
345633,
},
["Siegel des Kreuzfahrers"] = {
343115,
385723,
385728,
416770,
416771,
},
["Richturteil der Rechtschaffenheit"] = {
343117,
},
["Trauerndes Klagelied"] = {
343119,
},
["Atticus"] = {
343123,
},
["Epischer Riesenschatz"] = {
343124,
},
["Sündenseelenbollwerk"] = {
343126,
343135,
},
["Seelenfolter"] = {
343129,
343130,
},
["Rückkehr an die Oberfläche"] = {
343133,
},
["Dunkle Axt"] = {
343138,
},
["Heißkaltes Gemisch"] = {
343148,
},
["Verächtliches Stampfen"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Seelengefrierende Rune"] = {
343158,
343166,
343172,
},
["Wirbelkäfer"] = {
343161,
},
["Hervorbrechender Stein"] = {
343162,
343164,
343319,
},
["Da wirbelt der Käfer"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["A Mournblade Born Conversation"] = {
343176,
},
["The Jailer's Grasp Conversation"] = {
343178,
},
["The Jailer's Grasp 02 Conversation"] = {
343179,
},
["Verbesserte Frostnova"] = {
343183,
},
["Stärke des Feuers"] = {
343191,
},
["Dröhnende Verdammnis"] = {
343203,
},
["Verbesserter Chaosstoß"] = {
343206,
},
["Fokussiertes Spalten"] = {
343207,
},
["Blamierter Streiter"] = {
343210,
},
["Trainingsprojektion"] = {
343213,
343218,
},
["Rissige Knochenfragmente"] = {
343220,
},
["Hohle Knochen"] = {
343221,
},
["Ruf des Sonnenkönigs"] = {
343222,
},
["Stygia anzapfen"] = {
343224,
343613,
},
["Totem des Feuerelementars"] = {
343226,
},
["Stiller Ritt"] = {
343227,
343234,
346704,
},
["Blaues Taxi"] = {
343229,
343254,
345938,
},
["Federgetriebene Knochentasche"] = {
343231,
},
["Verbessertes Schreddern"] = {
343232,
},
["Stygischer Überrest"] = {
343236,
343623,
},
["Brodelnde Giftpusteln"] = {
343237,
},
["Explosive Entzündung"] = {
343239,
},
["Berserker: Verheeren"] = {
343240,
},
["Medizin der Wildnis"] = {
343242,
384784,
},
["Hilfreiche Projektion"] = {
343243,
},
["Unterbrechende Geschosse"] = {
343244,
459976,
},
["Reserveinjektoren für Gift"] = {
343245,
},
["Flucht aus der Realität"] = {
343249,
343250,
343539,
343543,
394110,
394112,
},
["Vergifteter Rausch"] = {
343251,
},
["Schlachtschleuder"] = {
343255,
343256,
},
["Letztes Kapitel"] = {
343258,
},
["Abomination - Visual - Prop - Faction Flag"] = {
343260,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["Lohn der Sünde"] = {
343270,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abomination - Visual - Prop - Plague Pack"] = {
343277,
},
["Abomination - Visual - Prop - Hitchhiker"] = {
343278,
},
["Abomination - Visual - Prop - Sticky Cat"] = {
343279,
},
["Abomination - Visual - Prop - Butterflies"] = {
343280,
},
["Abomination - Visual - Prop - Armor Plating"] = {
343281,
},
["Abomination - Visual - Prop - Intellectuals Monocle"] = {
343282,
},
["Abomination - Visual - Prop - Spare Weapons"] = {
343283,
},
["Abomination - Visual - Prop - Magician's Hat"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Teetisch"] = {
343286,
},
["Schlundratte verschlingen"] = {
343297,
},
["Status für fliegende Seele"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Granitflügel"] = {
343302,
},
["Brief diktieren"] = {
343305,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Blutiger Schild"] = {
343309,
},
["Blutiges Zertrümmern"] = {
343313,
},
["Stein erwecken"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Fluch von Hargitas"] = {
343316,
343317,
343318,
},
["Fluch von Caramain"] = {
343320,
343321,
},
["Fluch von Moldovaak"] = {
343322,
343323,
343324,
},
["Fluch von Sindrel"] = {
343325,
343326,
},
["[DNT] Riding Aura"] = {
343327,
349773,
351276,
355341,
},
["[DNT] - Flavor 1"] = {
343328,
451304,
},
["[DNT] - Flavor 2"] = {
343329,
343800,
451919,
},
["[DNT] - Flavor 3"] = {
343330,
452139,
},
["[DNT] - Flavor 4"] = {
343331,
452173,
},
["[DNT] - Flavor 5"] = {
343332,
465988,
},
["[DNT] - Flavor 6"] = {
343333,
465991,
},
["[DNT] - Flavor 7"] = {
343334,
},
["[DNT] - Flavor 8"] = {
343335,
},
["[DNT] - Flavor 9"] = {
343336,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] - Flavor 11"] = {
343338,
},
["[DNT] - Flavor 20"] = {
343339,
},
["[DNT] - Flavor 12"] = {
343340,
},
["[DNT] - Flavor 13"] = {
343341,
},
["[DNT] - Flavor 14"] = {
343342,
},
["[DNT] - Flavor 15"] = {
343343,
},
["[DNT] - Flavor 16"] = {
343344,
},
["[DNT] - Flavor 17"] = {
343345,
},
["[DNT] - Flavor 18"] = {
343346,
},
["[DNT] - Flavor 19"] = {
343347,
},
["[DNT] Lantern Riding"] = {
343349,
},
["[DNT] Lantern Teleport Self"] = {
343352,
},
["[DNT] Cancel Lantern Aura"] = {
343354,
},
["Ich Hunger!"] = {
343356,
},
["Gasbeschleuniger"] = {
343357,
343358,
},
["Gasdämpfe"] = {
343359,
},
["Eitrige Stöße"] = {
343360,
343362,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Lia vorbereiten"] = {
343363,
},
["Unersättliche Schrecken"] = {
343365,
343367,
343368,
344761,
344762,
344764,
},
["Gräber freigeben"] = {
343373,
348799,
},
["Präsenz des Königs"] = {
343376,
},
["Stachelpeitschen"] = {
343377,
},
["Präzise kalibriertes Chronometer"] = {
343378,
},
["Andauernder Schmerz"] = {
343379,
},
["Durstige Giftphiole"] = {
343380,
},
["Ordentliche Phiolentasche"] = {
343381,
},
["Schattenversetzte Waffen"] = {
343382,
343383,
},
["Überfließender Animakäfig"] = {
343385,
343387,
343388,
},
["Lautlose Fußpolster"] = {
343389,
343390,
343391,
},
["Schimmernde Umhangzipfel"] = {
343392,
343439,
},
["Anima reißen"] = {
343393,
343397,
},
["Gargoyleherz"] = {
343399,
343401,
},
["Steinstrickerei"] = {
343400,
},
["Sinvyrteeservice"] = {
343403,
},
["Jedem Wetter gewachsen"] = {
343404,
343405,
347523,
},
["Hundeabwehrplatten"] = {
343406,
343407,
},
["Schnelligkeit des Kuriers"] = {
343408,
343409,
},
["Den Knochensturm entfesseln"] = {
343411,
},
["Bußwillige Schnitte"] = {
343412,
343413,
343414,
343437,
343438,
},
["Zackiges Gefühl!"] = {
343440,
},
["Schwach leuchtender Samen"] = {
343441,
},
["Drapierter Prismenschal"] = {
343442,
343444,
},
["Gefühl der Unverwundbarkeit!"] = {
343443,
},
["Flinkes Gefühl!"] = {
343445,
},
["Quecksilbermischung"] = {
343446,
},
["Stark fühlen!"] = {
343447,
},
["GROSSartiges Gefühl!"] = {
343448,
},
["Wickel des fließenden Potenzials"] = {
343449,
347525,
},
["Schreckenserfüllter Schlummersand"] = {
343450,
343779,
},
["Aderfetzer"] = {
343451,
343770,
391978,
},
["Gedämpftes Metronom"] = {
343452,
343782,
},
["Schwach leuchtenden Samen werfen"] = {
343453,
343457,
},
["Himmlische Waffenketten"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Klingenschlagring"] = {
343456,
},
["Faefußlappen"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Skalen der Ordnung"] = {
343461,
343825,
},
["Gestaffeltes Stampfen"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
},
["Knochenbrecherschild"] = {
343470,
344423,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
343477,
471098,
},
["[DNT] Test of Faith Damage Amp"] = {
343480,
},
["[DNT] Send Trigger to Cudgelface"] = {
343482,
},
["Chromies Aufruf"] = {
343485,
343486,
},
["Boshafter Schemen"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Verteidigungsprojektion"] = {
343500,
},
["Körperlose Bindungen"] = {
343501,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Neue Rekrutin"] = {
343512,
343515,
},
["Stürmisch"] = {
343516,
343517,
343520,
343522,
343533,
343732,
343733,
344429,
345898,
},
["[DNT] Waypoint 01"] = {
343523,
344591,
},
["[DNT] Waypoint 02"] = {
343524,
344592,
},
["[DNT] Waypoint 03"] = {
343525,
344593,
},
["[DNT] Waypoint 04"] = {
343526,
344594,
},
["Activate Mirror (DNT)"] = {
343547,
},
["Kampferprobter Aquilon"] = {
343550,
},
["Alles verzehrende Bosheit"] = {
343553,
},
["Sorgfältig abgefülltes Weihwasser"] = {
343562,
},
["Die Eingeschworenen"] = {
343563,
},
["Unberührtes Wasser sammeln"] = {
343579,
},
["Erholsame Resonanz"] = {
343580,
},
["Aus Nekropole teleportieren"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Unterworfenen Reiher beschwören"] = {
343595,
},
["Stygiaausbruch"] = {
343604,
343605,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["Grausame Rune"] = {
343611,
343612,
343615,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Stygisches Klagelied"] = {
343625,
343633,
},
["Mark 1"] = {
343628,
},
["Mark 2"] = {
343629,
},
["Mark 3"] = {
343630,
},
["Plündern von Stoffen der Schattenlande"] = {
343634,
},
["Grausame Zurechtweisung"] = {
343636,
},
["Valis' Geschoss beschwören"] = {
343637,
},
["Grausame Ankunft"] = {
343638,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Himmlische Harmonie"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
},
["Mal des Handwerkernovizen"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Kettenspalten"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Banner erheben"] = {
343666,
344444,
},
["Raserei des Eroberers"] = {
343672,
},
["Meisterschaft: Schattenweben"] = {
343690,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Schlüsselsteinaffix hinzufügen: Stürmisch"] = {
343700,
},
["Schlüsselsteinaffix hinzufügen: Boshaft"] = {
343701,
},
["Schlüsselsteinaffix hinzufügen: Inspirierend"] = {
343702,
},
["Reset Phase"] = {
343703,
355905,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Klagelied des Herolds"] = {
343705,
},
["Überwältigende Trauer"] = {
343706,
343709,
343710,
},
["Seelen einstimmen"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Elender Blitz"] = {
343716,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Steinkopfs bester Kumpel"] = {
343719,
},
["Bote der Demut"] = {
343720,
},
["Letzte Abrechnung"] = {
343721,
343723,
},
["Gelernte Lektionen"] = {
343728,
},
["Innere Besinnung"] = {
343729,
},
["Beruhigender Atem"] = {
343737,
},
["Kochbedarf, Verfolgung"] = {
343740,
},
["Verbessertes reinigendes Gebräu"] = {
343743,
},
["Bananenüberraschung"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Hemmender Ausstoß"] = {
343748,
347066,
347093,
},
["Weitwinkelkoch"] = {
343756,
},
["Plötzliches Ableben"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Einladung: Choofa"] = {
343780,
},
["Einladung: Großmeister Vole"] = {
343781,
},
["Ewig purzelnder Stein"] = {
343788,
343789,
348722,
},
["Federwolke"] = {
343790,
343791,
343792,
},
["Abgefüllter Wind"] = {
343793,
343794,
},
["Gelenkbänder des Zenmeisters"] = {
343795,
343796,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Lich Boss Shortcut [DNT]"] = {
343799,
},
["Fokussierte Lebensanima"] = {
343816,
},
["Amulett des ewigen Winters"] = {
343817,
},
["Himmlisches Lasso"] = {
343822,
343823,
343824,
},
["Herabziehen"] = {
343826,
},
["Stinkender Glibber"] = {
343827,
},
["Schwere Klinge"] = {
343828,
},
["Beherrschender Griff"] = {
343830,
},
["[DNT] Passenger Begin Riding Bron"] = {
343831,
345671,
},
["[DNT] Passenger Begin Riding Mikanikos"] = {
343832,
},
["Pressen"] = {
343833,
1231426,
1266800,
1283802,
1287548,
},
["[DNT] Follow Trigger"] = {
343834,
},
["Weltquest abschließen - Alchemie, Ardenwald"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Gut vermischt"] = {
343839,
},
["Weltquest abschließen - Alchemie, Bastion"] = {
343841,
},
["Weltquest abschließen - Alchemie, Maldraxxus"] = {
343843,
},
["Weltquest abschließen - Alchemie, Revendreth"] = {
343844,
},
["Weltquest abschließen - Schmiedekunst, Bastion"] = {
343845,
},
["Weltquest abschließen - Schmiedekunst, Maldraxxus"] = {
343846,
},
["Weltquest abschließen - Schmiedekunst, Revendreth"] = {
343847,
},
["Weltquest abschließen - Schmiedekunst, Ardenwald"] = {
343848,
},
["Weltquest abschließen - Kochkunst, Revendreth"] = {
343849,
},
["Weltquest abschließen - Kochkunst, Bastion"] = {
343850,
},
["Weltquest abschließen - Kochkunst, Maldraxxus"] = {
343851,
},
["Weltquest abschließen - Kochkunst, Ardenwald"] = {
343852,
},
["Weltquest abschließen - Verzauberkunst, Bastion"] = {
343853,
},
["Weltquest abschließen - Verzauberkunst, Maldraxxus"] = {
343854,
},
["Weltquest abschließen - Verzauberkunst, Revendreth"] = {
343855,
},
["Weltquest abschließen - Verzauberkunst, Ardenwald"] = {
343856,
},
["Weltquest abschließen - Ingenieurskunst, Ardenwald"] = {
343857,
},
["Weltquest abschließen - Ingenieurskunst, Bastion"] = {
343858,
},
["Weltquest abschließen - Ingenieurskunst, Maldraxxus"] = {
343859,
},
["Weltquest abschließen - Ingenieurskunst, Revendreth"] = {
343860,
},
["Weltquest abschließen - Inschriftenkunde, Revendreth"] = {
343861,
},
["Weltquest abschließen - Inschriftenkunde, Maldraxxus"] = {
343862,
},
["Weltquest abschließen - Inschriftenkunde, Bastion"] = {
343863,
},
["Weltquest abschließen - Inschriftenkunde, Ardenwald"] = {
343864,
},
["Weltquest abschließen - Juwelierskunst, Revendreth"] = {
343866,
},
["Weltquest abschließen - Juwelierskunst, Maldraxxus"] = {
343867,
},
["Weltquest abschließen - Juwelierskunst, Bastion"] = {
343869,
},
["Weltquest abschließen - Juwelierskunst, Ardenwald"] = {
343870,
},
["Weltquest abschließen - Lederverarbeitung, Revendreth"] = {
343871,
},
["Weltquest abschließen - Lederverarbeitung, Maldraxxus"] = {
343872,
},
["Weltquest abschließen - Lederverarbeitung, Bastion"] = {
343873,
},
["Weltquest abschließen - Lederverarbeitung, Ardenwald"] = {
343874,
},
["Weltquest abschließen - Schneiderei, Revendreth"] = {
343875,
},
["Weltquest abschließen - Schneiderei, Maldraxxus"] = {
343876,
},
["Weltquest abschließen - Schneiderei, Bastion"] = {
343877,
},
["Weltquest abschließen - Schneiderei, Ardenwald"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Gezackter Riss"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Hasserfüllter Schlaghagel"] = {
343893,
343894,
},
["Seelenbesudelung"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Bildnis der Seelenbesudelung"] = {
343898,
},
["Sein wachsames Auge"] = {
343922,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (summoned)"] = {
343955,
},
["Sündensteinverbindung"] = {
343960,
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Val'kyrverbindung"] = {
343963,
345928,
345929,
345930,
},
["Todeseffekte"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Festgefroren"] = {
343980,
1265778,
},
["Spiritforged Aegis"] = {
343984,
},
["Push Bar Fill"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Flugpunkt lehren: Heldenrast"] = {
344010,
},
["[DNT] Equip Spiritforged Aegis"] = {
344014,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (summoned)"] = {
344017,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (summoned)"] = {
344018,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (summoned)"] = {
344024,
},
["[DNT] Summon Sylvar"] = {
344025,
344038,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (summoned)"] = {
344028,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (spawned)"] = {
344029,
},
["Leihrakete"] = {
344032,
},
["Noggenfoggers Leihrakete"] = {
344034,
},
["Treasure"] = {
344042,
344043,
344044,
344045,
344046,
344047,
344048,
344049,
},
["Sturmrüstung der Auserwählten"] = {
344051,
},
["Vertiefendes Band"] = {
344052,
344053,
344057,
344059,
344060,
344061,
344068,
344069,
344070,
344072,
344073,
344074,
344076,
344077,
344078,
344079,
344080,
344081,
344087,
344088,
344089,
344090,
344091,
344093,
353870,
353871,
353886,
353887,
354025,
354026,
354129,
354130,
354195,
354196,
354204,
354205,
354252,
354253,
354257,
354258,
},
["Auslöser für treibenden Kummer"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Gefräßiger Stachel"] = {
344063,
344153,
344154,
344155,
344158,
},
["Verstärkte Wickel"] = {
344066,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Unstete Runen"] = {
344075,
},
["Dundaes Hut"] = {
344095,
},
["Schöne Kerzenanrichte"] = {
344096,
},
["Abgerichtete Leichenläuse"] = {
344097,
},
["Angelereignis"] = {
344098,
},
["Eierhut"] = {
344101,
},
["Festlicher Schirm"] = {
344107,
},
["Angelausrüstung"] = {
344108,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (summoned)"] = {
344115,
},
["Synaptische Rückkopplung"] = {
344117,
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Machtvolle Schnellklinge"] = {
344128,
344130,
},
["[DNT] Kill Credit: Tidy Sparring Area"] = {
344132,
},
["[DNT] Clear Tracking Quest"] = {
344140,
344142,
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
344144,
344145,
362558,
},
["Ansteckende Schleimeindämmung"] = {
344147,
},
["Reinigende Formel"] = {
344148,
344149,
344150,
},
["Flug nach Calcis"] = {
344160,
},
["Flug zu Zovaals Kessel"] = {
344161,
350396,
},
["Flug zum Tiegel"] = {
344165,
},
["Risssprungsockel"] = {
344169,
},
["Rissmüde"] = {
344171,
},
["Gefälschter Glücksbringer"] = {
344177,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Ehre und Eroberung"] = {
344182,
},
["Stufe 60"] = {
344202,
},
["Kugelaufprall"] = {
344203,
},
["Heilende Motte"] = {
344205,
},
["Zehrende Infusion"] = {
344221,
344225,
344227,
344229,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (summoned)"] = {
344223,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (summoned)"] = {
344224,
},
["Schlachtgebundener Kriegshund"] = {
344228,
},
["Blutiger Jahrgang"] = {
344231,
344232,
},
["Managebundener Spiegel"] = {
344243,
344244,
344245,
},
["Credit - Finished Art RP [DNT]"] = {
344246,
},
["Wache platzieren"] = {
344266,
},
["Scene End  (DNT)"] = {
344267,
344386,
},
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Gezackte Schneide"] = {
344311,
344312,
},
["Unheilvolle Schatten"] = {
344313,
344315,
344830,
345556,
345557,
345558,
},
["Geschwindigkeitstrank des Psychopompos"] = {
344314,
344316,
},
["Unheilvolle Vergeltung"] = {
344317,
344318,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacones Collected"] = {
344326,
},
["[DNT] Animacone Collected 01"] = {
344327,
},
["[DNT] Cancel Animacones Collected"] = {
344328,
},
["[DNT] Tranquil Pools Bonus Objective Completed"] = {
344329,
},
["[DNT] Animacone Collected 02"] = {
344331,
},
["[DNT] Animacone Collected 03"] = {
344332,
},
["[DNT] Animacone Collected 04"] = {
344333,
},
["Glyphe 'Das Schnelle Chamäleon'"] = {
344335,
344336,
},
["Das Schnelle Chamäleon"] = {
344337,
},
["Glyphe 'Das Aquatische Chamäleon'"] = {
344338,
344340,
},
["Das Aquatische Chamäleon"] = {
344339,
},
["Glyphe 'Das Luftchamäleon'"] = {
344341,
344342,
},
["Das Luftchamäleon"] = {
344343,
},
["Sture Wache"] = {
344345,
347673,
},
["Geöltes Gefieder"] = {
344350,
},
["Geisterimpuls"] = {
344351,
},
["Gleichmutsstaub"] = {
344353,
},
["Unnatürliche Bosheit"] = {
344358,
389811,
},
["Beschütze und diene"] = {
344359,
1268932,
1268936,
1268939,
1269163,
1269579,
1269584,
1269592,
},
["Entschlossenheit des Befreiers"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Sonnenschirm geben"] = {
344406,
352284,
},
["Aufgezäumter Schemenhund"] = {
344410,
},
["Die Gepeinigten rufen"] = {
344411,
346487,
},
["Kammer der Richterin"] = {
344420,
351743,
},
["Beruhigende Asche"] = {
344428,
},
["Asche werfen"] = {
344430,
},
["Gorgoaqual"] = {
344431,
358325,
},
["Zu Euren Diensten"] = {
344432,
},
["Ascheeinschlag"] = {
344433,
},
["Klagende Qual"] = {
344435,
},
["Qual der Erinnerungssuche"] = {
344436,
},
["Erinnerungsextraktion"] = {
344440,
},
["[DNT] Fixate Warning"] = {
344445,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Seelenschlacke"] = {
344449,
344458,
344460,
344462,
},
["Shared: Mirror Visuals (Dissolve Out Only) [DNT]"] = {
344450,
},
["[DNT] Unleash Missile"] = {
344468,
},
["Kugelexplosion"] = {
344469,
344470,
},
["Schattenweben"] = {
344471,
},
["Rohe Macht"] = {
344472,
346380,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Vision bannen"] = {
344490,
},
["Hallende Eruption"] = {
344495,
344496,
344500,
344682,
344685,
344710,
344718,
344719,
},
["Margore freilassen, Gespräch"] = {
344499,
},
["Ersatzherz"] = {
344508,
},
["Ersatzhirn"] = {
344509,
},
["Ersatzauge"] = {
344511,
},
["Ersatzfuß"] = {
344512,
},
["Ersatzmagen"] = {
344513,
},
["Ensemble: Winterbornkriegsborke"] = {
344518,
},
["Ensemble: Winterbornverkleidung"] = {
344519,
},
["Ensemble: Winterborngewandung"] = {
344520,
},
["Ensemble: Winterbornornat"] = {
344521,
},
["Ensemble: Kriegsborke des Konservators"] = {
344522,
},
["Ensemble: Verkleidung des Konservators"] = {
344523,
},
["Ensemble: Gewandung des Konservators"] = {
344524,
},
["Ensemble: Ornat des Konservators"] = {
344525,
},
["Arsenal: Winterbornwaffen"] = {
344526,
},
["Edikt der Ewigen"] = {
344530,
344532,
344536,
344537,
},
["Wandelbarer Vielflächner"] = {
344531,
},
["Erhöhter Geruchssinn"] = {
344533,
},
["Venthyretikette"] = {
344551,
},
["Maldraxxische Protokolle"] = {
344555,
},
["Ardenwaldetikette"] = {
344556,
},
["Bastionsetikette"] = {
344557,
},
["Schwarzer Schlammfarbstoff"] = {
344558,
},
["Blauer Schlammfarbstoff"] = {
344559,
345904,
},
["Grüner Schlammfarbstoff"] = {
344560,
},
["Blubbernder Schlammfarbstoff"] = {
344561,
},
["Lederne Gräberkappe"] = {
344562,
},
["Stachelhaarschnitt"] = {
344563,
},
["Wallender Haarschnitt"] = {
344564,
},
["Klassischer Haarschnitt"] = {
344565,
},
["Langärmliges Wams"] = {
344568,
},
["Kurzärmliges Wams"] = {
344569,
},
["Jungfleddermaus"] = {
344570,
},
["Sündenmährenpony"] = {
344571,
},
["Knolliger Nekrorochen"] = {
344574,
},
["Verseuchter Nekrorochen"] = {
344575,
},
["Befallener Nekrorochen"] = {
344576,
},
["Gebundener Schemenhund"] = {
344577,
},
["Korridorkriecher"] = {
344578,
},
["Tiefe Reflexion"] = {
344580,
},
["Verblassende Erinnerungssplitter"] = {
344581,
344582,
344583,
},
["Teleport: Oribos"] = {
344587,
},
["Lädierte Lehren"] = {
344588,
},
["Außerhalb der Begrenzung (Warnung)"] = {
344601,
344652,
428935,
449230,
},
["Portaleffekt: Oribos"] = {
344603,
359475,
},
["Szene erschaffen"] = {
344604,
344826,
344940,
},
["Kerkerkettenzug"] = {
344607,
},
["Tutorial Removal (DNT)"] = {
344616,
344619,
344622,
344630,
344633,
344635,
},
["[DNT] PVP Chaos"] = {
344624,
},
["Todesermächtigung"] = {
344625,
344626,
344629,
},
["Rennschubkarre"] = {
344646,
},
["Lichfrostnova"] = {
344650,
},
["Maw Death Handler"] = {
344654,
},
["Hallende Verwundbarkeit"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Schattenflammenriss"] = {
344658,
344748,
},
["Gieriger Fresser"] = {
344659,
},
["Turalyon Throne Sit"] = {
344660,
},
["Zuflucht"] = {
344661,
},
["Fläschchen des Zerfalls"] = {
344671,
344672,
344673,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (spawned)"] = {
344674,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (spawned)"] = {
344675,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (spawned)"] = {
344676,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (spawned)"] = {
344677,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (spawned)"] = {
344678,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (spawned)"] = {
344679,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (spawned)"] = {
344680,
},
["Steinlegionär"] = {
344686,
},
["Pestilenzverhexung"] = {
344713,
},
["Grabeskälte"] = {
344715,
},
["Schlangenzauberschutze"] = {
344720,
},
["Widerhallende Vernichtung"] = {
344721,
},
["Schreckensfeuergefäß"] = {
344732,
349857,
},
["Widerhallende Explosion"] = {
344740,
1309148,
1309150,
1309151,
},
["Pestilenzschutz"] = {
344741,
},
["Actions on Azeroth: Alonsus Quest Complete Guardian Aura"] = {
344749,
},
["Mondberührter Netherwelpe"] = {
344755,
},
["Seelenband: Pelagos"] = {
344756,
345645,
},
["Seelenband: Kleia"] = {
344757,
345646,
},
["Seelenband: Mikanikos"] = {
344758,
345648,
},
["Signatur- und Klassenfähigkeit der Kyrianer erlernen"] = {
344763,
},
["Schädelpilz"] = {
344766,
},
["Krone der Unwürdigen"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Reservoiranima gewähren"] = {
344780,
},
["Obszönitätsrichter"] = {
344785,
},
["Obszönitätsbuße"] = {
344786,
344787,
344788,
344789,
344790,
},
["Sündensteinbeschaffung"] = {
344791,
},
["Federkiel des Archivars"] = {
344792,
},
["Sündensteinbeauftragung"] = {
344793,
},
["Helm der Beherrschten"] = {
344795,
},
["Rückenpilze"] = {
344796,
},
["Energieloser Gravitationsrucksack"] = {
344797,
},
["Schultersprossen"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Engelsgleiche List"] = {
344802,
},
["Reset Alts Covenant History"] = {
344804,
},
["Reset ALL Covenant History"] = {
344805,
},
["Reset Covenant Switch for Alts"] = {
344807,
},
["Night Fae - Reset Covenant Switch for Alts"] = {
344808,
},
["Kyrian - Reset Covenant Switch for Alts"] = {
344809,
},
["Venthyr - Reset Covenant Switch for Alts"] = {
344810,
},
["Necrolords - Reset Covenant Switch for Alts"] = {
344811,
},
["Night Fae - Reset ALL Covenant History"] = {
344812,
359349,
359819,
},
["Kyrian - Reset ALL Covenant History"] = {
344813,
359348,
359820,
},
["Venthyr - Reset ALL Covenant History"] = {
344815,
359347,
359821,
},
["Necrolord - Reset ALL Covenant History"] = {
344816,
359346,
359823,
},
["[DNT] Carry Crate"] = {
344822,
1290500,
1313863,
},
["[DNT] Hold Sack"] = {
344823,
370791,
},
["[DNT] Read Scroll"] = {
344824,
},
["Gelbe Aura"] = {
344829,
},
["Complete Objective [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
},
["Disharmonisches Klagelied"] = {
344847,
344848,
},
["Treibender Kummer, Vorhersage"] = {
344853,
344855,
},
["Despawn Calling Summons"] = {
344877,
364286,
368889,
},
["Zersplittertes Herz von Al'ar"] = {
344900,
344907,
344909,
344910,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["Büschel schwelendes Gefieder"] = {
344915,
344916,
344917,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Konzentrierter Schmerz"] = {
344925,
344926,
344927,
344928,
},
["Neu positionieren"] = {
344929,
461092,
461097,
461116,
461117,
466604,
1217879,
1266207,
1266214,
},
["Videosequenz für Shadowlands abspielen"] = {
344964,
},
["Seelenband: Seuchenerfinder Marileth"] = {
344967,
345650,
},
["Seelenband: Emeni"] = {
344968,
},
["Seelenband: Knochenschmiedin Heirmir"] = {
344969,
345649,
},
["Elendsregen"] = {
344986,
344987,
344988,
},
["Verkalken"] = {
345002,
405930,
},
["9.0 Maldraxxus - Arena Safety Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Tödliche Inquisition"] = {
345011,
},
["Behälterüberbrückung"] = {
345013,
},
["Lauerndes Raubtier"] = {
345019,
345020,
345113,
},
["Seele quälen, Szene"] = {
345022,
},
["Ring des Schutzes"] = {
345023,
345026,
345027,
345028,
345412,
345978,
},
["Szene: SiT"] = {
345033,
},
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Seelenverschmolzenes Konstrukt - Fahrzeug verlassen"] = {
345041,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Ersatzstab"] = {
345052,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Schwerer Modus"] = {
345065,
},
["Adjutantenbefehligung"] = {
345066,
},
["Plünderbares Objekt beschwören"] = {
345069,
345070,
},
["Flüchtigen Animavorrat beschwören"] = {
345072,
},
["Instabile Animakapsel beschwören"] = {
345073,
},
["Explosiven Animavorrat beschwören"] = {
345074,
},
["Gefährlichen Animabehälter beschwören"] = {
345075,
},
["Stoisches Animafeld"] = {
345076,
345084,
},
["Animafeld des Meisters"] = {
345077,
345083,
},
["Animafeld des Kriegstreibers"] = {
345078,
345082,
},
["Kräftigendes Animafeld"] = {
345079,
345081,
},
["Schüler bereit"] = {
345085,
345087,
345088,
345089,
345090,
345091,
345092,
345093,
345094,
345095,
345096,
345097,
},
["Abklingzeit des Schülers"] = {
345086,
},
["Arsenal: Waffen des Flickmeisters"] = {
345098,
},
["Die Lulatsche rufen"] = {
345100,
},
["Gefiederte Freunde"] = {
345107,
},
["Die Jagd rufen"] = {
345110,
},
["Wilddornen"] = {
345111,
345207,
},
["Gewand des unergründlichen Exilanten"] = {
345124,
345125,
},
["Spell Reflect Test"] = {
345127,
},
["Spektrophasischer Einwegreanimator"] = {
345130,
345179,
348477,
},
["Adel verpflichtet"] = {
345138,
345199,
345213,
345252,
345254,
345258,
345259,
345260,
345350,
345555,
},
["[DNT] Jailer Holds Baine"] = {
345139,
},
["Stygia Collected (DNT)"] = {
345141,
},
["Sengende Splitter"] = {
345142,
345143,
345151,
},
["Echos des Elends"] = {
345145,
345146,
345148,
345149,
345150,
345152,
345153,
},
["Dankbarer Segen"] = {
345155,
},
["Gekühlte Flammen"] = {
345156,
345157,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Herausforderung von Zo'Sorg"] = {
345161,
345162,
345921,
345922,
345923,
},
["Niederlage in Herausforderung von Zo'Sorg"] = {
345163,
345164,
},
["Effekte für Artefaktabgabe"] = {
345165,
},
["Verborgenes Artefakt entdeckt"] = {
345171,
},
["Complete Daily Rep Tracking Quest"] = {
345184,
},
["[DNT] Maw Channel Omni Hover"] = {
345192,
},
["Soul Ward (DNT)"] = {
345197,
345198,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
345200,
358832,
},
["Kel'Thuzads Amulett"] = {
345203,
},
["Seelenzündung"] = {
345211,
345214,
345251,
369197,
369215,
423611,
},
["Play Flute - Dredgers (DNT)"] = {
345222,
1222966,
1222972,
},
["Provosten beschwören"] = {
345224,
},
["Jäger beschwören"] = {
345225,
},
["Lulatsch beschwören"] = {
345226,
},
["Runenbeschriebene Waffe"] = {
345233,
345234,
},
["[DNT] Flying Spawn"] = {
345235,
},
["Seelen freilassen"] = {
345240,
345276,
345277,
345278,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
357219,
357220,
357221,
1271067,
1271075,
1314358,
},
["Souls Released (DNT)"] = {
345241,
},
["Reverse Cast: Attack1H (Target Parry) [DNT]"] = {
345247,
},
["Reverse Cast: Attack1H (Target CombatWound) [DNT]"] = {
345248,
},
["Cosmetic - Attack1HPierce (Target CombatWound) [DNT]"] = {
345249,
},
["Reverse Cast: Attack1HPierce (Target CombatWound) [DNT]"] = {
345250,
},
["Duel: Victory [DNT]"] = {
345253,
},
["Special1H>CombatWound [DNT]"] = {
345255,
},
["Tribut an Krexus"] = {
345256,
345257,
345269,
345270,
345271,
345272,
},
["Duel: Defeat [DNT]"] = {
345261,
},
["Reverse Cast: Special1H (Target CombatWound) [DNT]"] = {
345262,
},
["Krexxus Ping"] = {
345268,
},
["Schlachtruf von Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Ewigkeitsblitz"] = {
345286,
345287,
},
["[DNT] Pulse Threat"] = {
345288,
345290,
345830,
},
["Knockback Self 3 [DNT]"] = {
345289,
},
["Pechklauen"] = {
345293,
},
["Zum Wurzelkeller reisen"] = {
345294,
},
["Zur Abgelegenen Grotte reisen"] = {
345295,
},
["Zu den Fernen Teichen reisen"] = {
345296,
},
["Zu Arkelios' Trost reisen"] = {
345297,
},
["Zur Vergessenen Zuflucht reisen"] = {
345298,
},
["Zum Unterwald reisen"] = {
345299,
345300,
345301,
},
["In der Nekropole"] = {
345303,
},
["Wein werfen"] = {
345304,
},
["Wacht des Kerkermeisters"] = {
345312,
},
["Glyphe der Assimilierung"] = {
345319,
345320,
345500,
},
["Halsschlitzen"] = {
345321,
},
["Ping Instructor"] = {
345322,
},
["Gabe des Champions"] = {
345323,
},
["Besonnenheit"] = {
345325,
},
["Treffe Euch"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Schweigen des Grabes"] = {
345328,
345329,
345331,
},
["[DNT] Player Buff Enable Spear"] = {
345330,
},
["[DNT] Player Buff Enable Phial"] = {
345332,
},
["[DNT] Player Buff Enable Ring"] = {
345333,
},
["[DNT] Player Buff Enable Vial"] = {
345334,
},
["Aufladungen"] = {
345338,
},
["Todesstille"] = {
345340,
},
["Natürlicher Schwung"] = {
345341,
345342,
345343,
},
["Entkräftende Anima"] = {
345344,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["Copy Me"] = {
345348,
345386,
},
["Schreiende Qual"] = {
345353,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Aufladungen abbrechen"] = {
345356,
},
["Hasserfüllte Kette"] = {
345357,
},
["Hasserfüllte Wut"] = {
345361,
},
["Schlickinfusion"] = {
345364,
},
["Repariert..."] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Bis einer weint!"] = {
345384,
},
["Katalysatorsamen"] = {
345387,
},
["Illusion: Hingebungsvoller Geist"] = {
345392,
},
["Kyrianischer Ruhestein"] = {
345393,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Portal Guardian Cosmetic"] = {
345395,
},
["Blutige Welle"] = {
345397,
455655,
},
["Herausforderung des Paragons"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Flag Quest - Neena Cage"] = {
345404,
},
["Altar der Herrschaft"] = {
345405,
},
["Stolz entblößen"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Barmherziger Inquisitor"] = {
345419,
},
["Geächtet"] = {
345421,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["[DNT] Corpse Catcher"] = {
345438,
1243400,
1243402,
},
["[DNT] Ping Brokers"] = {
345440,
},
["Symbiotischer Schild"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Kul Tiranische Fähre freischalten"] = {
345450,
},
["Wächterfeenfermate"] = {
345451,
},
["Zornige Feenfermate"] = {
345452,
345456,
},
["Gütige Feenfermate"] = {
345453,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Maw Intro - Corpse Scene 01"] = {
345460,
},
["Riesenknabbern"] = {
345461,
},
["Phiole der Fäulnis"] = {
345464,
345465,
},
["Verflüssigender Schlamm"] = {
345466,
},
["Maw Intro - Corpse Scene 02"] = {
345467,
},
["Maw Intro - Corpse Scene 03"] = {
345468,
},
["[DNT] Flag Tracking Event"] = {
345470,
345472,
345473,
345475,
345476,
345477,
345478,
345479,
345480,
},
["Gunst der Archon"] = {
345474,
345484,
345485,
345502,
345537,
345538,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["Ungebundene Realität"] = {
345482,
},
["\"Der Preis der Information\" vorantreiben"] = {
345486,
},
["Apparat für räumliche Neuausrichtung"] = {
345487,
},
["Endlos teilbarer Schleim"] = {
345489,
345490,
},
["\"Fragen an die Einheimischen\" vorantreiben"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["Giftiger Blitz"] = {
345494,
345495,
},
["[DNT] Contrivance Protection"] = {
345518,
},
["Menge keucht"] = {
345519,
},
["Handschuhschmettern"] = {
345520,
357081,
358748,
365723,
},
["Große Feuernova"] = {
345523,
},
["Verwirrung des verrückten Magiers"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Überladene Animabatterie"] = {
345530,
},
["Animafeldemitter"] = {
345531,
345533,
345534,
},
["Nekrotische Flammen"] = {
345532,
},
["Himmlische Woge"] = {
345541,
345544,
},
["Fledderflügeltoxin"] = {
345545,
345546,
345547,
},
["Ersatzfleischerhaken"] = {
345548,
},
["Geladenes Phylakterium"] = {
345549,
},
["Wiederherstellung des Phylakteriums"] = {
345550,
},
["Brodelndes Phylakterium"] = {
345551,
},
["Stygischer Schild"] = {
345554,
407787,
407816,
413760,
},
["Lebensband"] = {
345561,
371908,
},
["Säckchen der scheußlichen Diener"] = {
345567,
},
["Scheußlicher Diener"] = {
345568,
345640,
346032,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Kopf entfernt"] = {
345579,
345597,
},
["Pyroklastischer Schock"] = {
345594,
},
["Wertlose Hülle"] = {
345596,
},
["Flag Quest (DNT)"] = {
345600,
},
["[DNT] Lucille Untied"] = {
345601,
},
["[DNT] [ASC] - The Blade is Forged"] = {
345602,
345911,
},
["Toss A Seed Aura [ DNT]"] = {
345610,
},
["[DNT] The Jailer's Grasp"] = {
345611,
345612,
},
["Stygischer Sturm"] = {
345613,
345616,
},
["Segen des Gleichmuts"] = {
345615,
345620,
345634,
},
["Kopf genommen"] = {
345619,
},
["Play Arbiter Intro Movie"] = {
345622,
},
["Reue"] = {
345632,
},
["Monstroxplosion"] = {
345638,
},
["Seelenband: Niya"] = {
345641,
},
["Seelenband: Traumweber"] = {
345643,
},
["Seelenband: Jagdhauptmann Korayn"] = {
345644,
},
["Seelenband: Prinzessin Emeni"] = {
345651,
},
["Seelenband: General Draven"] = {
345652,
372692,
},
["Seelenband: Theotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Berührung des Aspiranten"] = {
345666,
345667,
345668,
},
["[DNT] Snapped"] = {
345670,
},
["Fleischinfusion"] = {
345672,
345673,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Siegervorteil"] = {
345686,
345688,
345691,
},
["Example - On Mount Specific"] = {
345692,
},
["Faeschnelligkeit"] = {
345694,
345696,
},
["Phiole der spektralen Essenz"] = {
345695,
},
["Eingeweide des verdichteten Hasses"] = {
345697,
},
["Gefallen getan"] = {
345702,
},
["Vorräte auffüllen"] = {
345703,
418332,
},
["Spektraler Ausbruch"] = {
345704,
},
["Brandmal der Sühne"] = {
345709,
345710,
},
["Kyrianische Schmiedeausrüstung"] = {
345713,
},
["Zum Venthyr werden"] = {
345715,
},
["Kehrt um!"] = {
345717,
345718,
},
["Restrictive Targeting"] = {
345720,
353530,
},
["Gruppe versammelt"] = {
345722,
},
["Visual Effect [DNT]"] = {
345731,
},
["\"Torghast weiter erkunden\" vorantreiben"] = {
345733,
},
["\"Auf der Suche nach Thrall\" vorantreiben"] = {
345736,
},
["Eins mit den Schatten"] = {
345737,
},
["Spektralsense"] = {
345739,
},
["Provostenfederling"] = {
345740,
},
["Verirrter Federling"] = {
345741,
},
["Larionspringer"] = {
345742,
},
["Larionjunges"] = {
345744,
},
["Ewig prasselnde Feuerstelle"] = {
345745,
},
["[DNT] Gurney Visual"] = {
345752,
},
["Bahre einsetzen"] = {
345753,
},
["Mittlerkörperrüstung"] = {
345756,
347993,
},
["Provostenpostbeutel"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Vergoldeter Abakus"] = {
345760,
},
["Eindämmungsprotokoll"] = {
345766,
347925,
},
["Wächter der Fae"] = {
345769,
345771,
},
["Schmuggelware beschlagnahmen"] = {
345770,
345996,
345997,
346006,
346096,
},
["Faeheilung"] = {
345772,
},
["Faesegen"] = {
345773,
},
["Blicken"] = {
345780,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Handwerkszeuggürtel"] = {
345786,
},
["[DNT] Ring"] = {
345792,
},
["Ensemble: Stoffrüstung des gefürchteten Gladiators"] = {
345794,
345796,
},
["Ensemble: Lederrüstung des gefürchteten Gladiators"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Ensemble: Kettenrüstung des gefürchteten Gladiators"] = {
345800,
345831,
},
["Seelenlassender Rubin"] = {
345801,
},
["[DNT] Jaina Teleport"] = {
345813,
},
["[DNT] Jaina Teleport: Thrall"] = {
345816,
},
["[DNT] Jaina Teleport: Mograine"] = {
345817,
},
["[DNT] Jaina Teleport: DK 01"] = {
345818,
},
["[DNT] Jaina Teleport: DK 02"] = {
345819,
},
["[DNT] Stack Counter"] = {
345821,
},
["[DNT] Stack Counter 01"] = {
345822,
},
["[DNT] Stack Counter 02"] = {
345823,
},
["[DNT] Stack Counter 03"] = {
345824,
},
["[DNT] Stack Counter 04"] = {
345825,
},
["[DNT] Prince Renathal - Abandon"] = {
345826,
},
["[DNT] Threat +60% and Pulse 100"] = {
345827,
},
["Finsterer Kodex"] = {
345828,
345858,
345859,
345877,
},
["Prädestination"] = {
345829,
},
["Ensemble: Plattenrüstung des gefürchteten Gladiators"] = {
345833,
345835,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Ensemble: Plattenrüstung des düsteren Gladiators"] = {
345836,
345838,
},
["Provosten rufen"] = {
345837,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Ensemble: Kettenrüstung des düsteren Gladiators"] = {
345840,
345841,
},
["Ensemble: Lederrüstung des düsteren Gladiators"] = {
345842,
345843,
},
["Ensemble: Stoffrüstung des düsteren Gladiators"] = {
345844,
345845,
},
["Ensemble: Plattenrüstung des berüchtigten Gladiators"] = {
345846,
345847,
},
["Ensemble: Kettenrüstung des berüchtigten Gladiators"] = {
345849,
345850,
},
["Ensemble: Lederrüstung des berüchtigten Gladiators"] = {
345851,
345852,
},
["Ensemble: Stoffrüstung des berüchtigten Gladiators"] = {
345853,
345854,
},
["Fokussierte Raserei"] = {
345862,
1244544,
},
["Mal der Reinheit"] = {
345863,
},
["Flüstern des Todes"] = {
345864,
345963,
},
["Sicherheitsvorkehrungen"] = {
345869,
345870,
363164,
363165,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Todeswelle"] = {
345876,
345889,
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["[DNT] In Jail"] = {
345891,
},
["Medaillon des Dienstes"] = {
345894,
},
["Jiggles Lieblingsspielzeug"] = {
345897,
345907,
345908,
},
["Kevins Partyvorräte"] = {
345899,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Vesperglocke der Anrufung"] = {
345912,
345916,
},
["[DNT] Afterlives: Revendreth"] = {
345913,
},
["Dredger: Hold Paper Airplane [DNT]"] = {
345920,
},
["Fish Head on Invis Stalker [DNT]"] = {
345924,
},
["Plötzliches Anhalten"] = {
345926,
362515,
362516,
},
["Regenerierende Schleimphiole"] = {
345939,
},
["[DNT] Player Appearance"] = {
345940,
345948,
345949,
345950,
345952,
345953,
},
["Ping Slime"] = {
345947,
345959,
345960,
},
["Arsenal: Waffentruhe des Zweifels"] = {
345956,
},
["Arsenal: Waffentruhe der Weisheit"] = {
345958,
},
["Wächst..."] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Quest Tracker Croman"] = {
345969,
},
["Arsenal: Waffen des ehrfürchtigen Aspiranten"] = {
345972,
},
["Klasse"] = {
345974,
},
["Essenzextraktion"] = {
345980,
},
["Essenzextraktor"] = {
345981,
},
["Summon Baby Slime"] = {
345983,
},
["Schleierstofftasche"] = {
345985,
},
["Beutel aus lichtloser Seide"] = {
345986,
},
["Angriffsprotokoll"] = {
345991,
345993,
345994,
345995,
},
["Armierte Sicherheit"] = {
345992,
346195,
346201,
346204,
348274,
348366,
348731,
},
["Inaktiv machen"] = {
345999,
1317846,
},
["[DNT] Test Cooldowns"] = {
346005,
},
["Pakttutorials überspringen"] = {
346015,
346016,
346017,
346018,
},
["Pläne: Schattenschreckrüstung"] = {
346019,
},
["Vorlagen: Schattenschreckschmuck"] = {
346020,
},
["Muster: Knochenschmetternde Rüstung"] = {
346021,
},
["Muster: Umbralederrüstung"] = {
346022,
},
["Muster: Gramschleierrüstung"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Korb der Fülle"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Tribut des Phylakteriums"] = {
346040,
},
["Schlösser aufbrechen"] = {
346047,
},
["Schlundgeschmiedete Waffen"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
354538,
},
["Chiffrierte Sicherheit"] = {
346058,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Indikator für aktives Portal"] = {
346065,
1242879,
},
["Indikator für orangenes Zielportal"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Indikator für gelbes Zielportal"] = {
346068,
},
["Indikator für grünes Zielportal"] = {
346069,
},
["Indikator für blaues Zielportal"] = {
346070,
},
["Indikator für violettes Zielportal"] = {
346071,
},
["Aktives Portal anzeigen"] = {
346072,
},
["Indikator für orangenes Zielportal anzeigen"] = {
346073,
},
["Indikator für gelbes Zielportal anzeigen"] = {
346074,
},
["Indikator für grünes Zielportal anzeigen"] = {
346075,
},
["Indikator für blaues Zielportal anzeigen"] = {
346077,
},
["Indikator für violettes Zielportal anzeigen"] = {
346078,
},
["[DNT] Summon Devourer"] = {
346079,
},
["[DNT] Reverse Cast"] = {
346081,
449505,
},
["Show Red Portal Area Trigger"] = {
346082,
},
["Show Orange Portal Area Trigger"] = {
346083,
},
["Show Yellow Portal Area Trigger"] = {
346085,
},
["Show Green Portal Area Trigger"] = {
346086,
},
["Show Blue Portal Area Trigger"] = {
346087,
},
["Show Purple Portal Area Trigger"] = {
346088,
},
["Rüstung der Herrschaft"] = {
346095,
},
["Festlicher Globgrog"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Festliche Devos"] = {
346100,
},
["Festlicher Denathrius"] = {
346101,
},
["Festlicher Rat des Blutes"] = {
346102,
346110,
},
["Windwalker Monk Two-Hand Adjustment"] = {
346104,
},
["Trennendes Unheil"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Play Spotlight Bunny Stab World Backup [DNT]"] = {
346108,
},
["Gesichtsumarmung"] = {
346109,
},
["Schattenwirken"] = {
346111,
},
["Schattenwirken, passiver Dienereffekt"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Scherende Schwünge"] = {
346116,
346876,
346877,
},
["Leereneingeweide"] = {
346117,
},
["[DNT] Force Cast"] = {
346118,
},
["[DNT] Summon Mite"] = {
346119,
},
["[DNT] Place Egg"] = {
346120,
},
["Ensemble: Gewänder der Disharmonischen"] = {
346126,
},
["Ensemble: Kluft der Disharmonischen"] = {
346128,
},
["Ensemble: Kette der Disharmonischen"] = {
346129,
},
["Ensemble: Kriegsplatte der Disharmonischen"] = {
346131,
},
["Viridianphasenjäger"] = {
346136,
},
["Schleimschlange"] = {
346141,
},
["Festliche Corrus"] = {
346144,
},
["Festlicher Fäulnissprecher"] = {
346146,
},
["Festlicher Langzweig"] = {
346147,
},
["Festlicher Zelgar"] = {
346148,
},
["Festlicher Thonar"] = {
346149,
},
["Festlicher Skoldus"] = {
346153,
},
["Missile, Then Ride"] = {
346155,
},
["Festliche Seelenmasse"] = {
346156,
},
["Festlicher Kosarus"] = {
346158,
},
["Festlicher Mallear"] = {
346159,
},
["Festlicher Wächter"] = {
346161,
},
["Festliche Hüter des Todes"] = {
346162,
},
["Festlicher Wächter der Seelen"] = {
346163,
},
["Festlicher Binder Baritas"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
},
["Taschenportal des Bediensteten: Bastion"] = {
346167,
},
["Taschenportal des Bediensteten: Oribos"] = {
346168,
},
["Taschenportal des Bediensteten: Ardenwald"] = {
346170,
},
["Taschenportal des Bediensteten: Maldraxxus"] = {
346171,
},
["Taschenportal des Bediensteten: Revendreth"] = {
346173,
},
["On the Hunt (DNT)"] = {
346174,
},
["Festlicher Synod"] = {
346175,
},
["Verschleppt"] = {
346176,
346882,
1307160,
},
["Festlicher Kromwell"] = {
346178,
},
["Verschleppen"] = {
346180,
346892,
1307153,
1307155,
},
["\"Bezaubernder Aufgestiegener\""] = {
346181,
},
["\"Fliegende Fee\""] = {
346182,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Seelenschuss"] = {
346186,
346189,
},
["Target (DNT)"] = {
346187,
},
["Lucy"] = {
346192,
},
["Clear Stun (DNT)"] = {
346194,
},
["Clear Personal Phase (DNT)"] = {
346196,
},
["Cover (DNT)"] = {
346197,
},
["Wall (DNT)"] = {
346198,
358338,
},
["Tutorial verlassen"] = {
346199,
346200,
453420,
453430,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Lösungsmittel vorantreiben"] = {
346213,
},
["Sanktumsreservoir aktivieren"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Zugang zu Torghast: Die Gewundenen Korridore"] = {
346217,
},
["Blaue Lichtbasis"] = {
346218,
},
["Gelbe Lichtbasis"] = {
346220,
},
["Rote Lichtbasis"] = {
346222,
},
["Verdichtetes Leid"] = {
346224,
346225,
},
["Haustierleine der Schlundgebundenen"] = {
346226,
},
["Schwelende Stygia"] = {
346227,
346228,
346229,
},
["Shutoff Valve"] = {
346231,
},
["Expressversand"] = {
346232,
346233,
346355,
346356,
346357,
346371,
1285160,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Spriggantrickser"] = {
346236,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Unberechenbare Benommenheit"] = {
346239,
346376,
},
["Animaheilung"] = {
346240,
346241,
},
["Entschlossenheit brechen"] = {
346243,
1228438,
1228439,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Junges streicheln"] = {
346258,
},
["Mut streicheln"] = {
346259,
},
["Winterlaubspriggan"] = {
346260,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Dunklere Natur"] = {
346263,
346264,
347837,
},
["Display (DNT)"] = {
346271,
346272,
346273,
347351,
347522,
},
["Dummy (DNT)"] = {
346274,
346275,
347299,
},
["Eindämmungskugel"] = {
346276,
346277,
346281,
346282,
346290,
363148,
363155,
},
["Mawrat Strike (DNT)"] = {
346283,
346284,
},
["Gefährliche Flüssigkeiten"] = {
346286,
},
["Postsendung: Gefährliche Flüssigkeiten"] = {
346287,
},
["Postsendung"] = {
346288,
346289,
346291,
346292,
346381,
346382,
},
["Rundschreiben"] = {
346293,
346294,
346741,
346742,
347346,
},
["Schließkassette"] = {
346299,
346300,
346302,
},
["Heftiger Aufruhr"] = {
346303,
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Fleisch knabbern"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Seele versorgen"] = {
346310,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Laterne der Kraft"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Seelenhaufen"] = {
346317,
},
["Laternensengen"] = {
346318,
},
["Umschlingende Falle"] = {
346320,
346323,
346325,
},
["Berührung von Maldraxxus"] = {
346321,
},
["Mittlergeschenk"] = {
346326,
},
["Mittler befreien"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Vergossene Flüssigkeiten"] = {
346329,
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["Scheusalsschwarm"] = {
346332,
346394,
},
["[DNT] Animate Trap"] = {
346333,
},
["Open Cage (DNT)"] = {
346334,
},
["[DNT]  Rope"] = {
346335,
346337,
346341,
},
["Nörgelnd"] = {
346338,
},
["Desintegrationswelle"] = {
346339,
},
["Unbändige Wildheit"] = {
346340,
391709,
391710,
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Beschweren"] = {
346344,
},
["Play RTC: Activate Adventures"] = {
346345,
346580,
346582,
346633,
},
["Quiekender Schwall"] = {
346347,
346360,
},
["Ungezieferflut"] = {
346348,
},
["Rattenkugel"] = {
346349,
346350,
346351,
},
["Sinseeker Soak Visual"] = {
346352,
346353,
346354,
},
["Barrage - 0.25 Seconds - (STM)"] = {
346358,
},
["Broker Barrage (DNT)"] = {
346359,
},
["Entkräftigt"] = {
346361,
1221402,
},
["Broker Teleport Out  (DNT)"] = {
346366,
},
["Cast: EmoteTalk or EmotePoint [DNT]"] = {
346368,
},
["[DNT] Summon Mites"] = {
346378,
366314,
},
["Felskieferbeschützer"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Animaentzugsgeschoss"] = {
346384,
},
["Cone Line Test"] = {
346388,
},
["Vanishing (DNT)"] = {
346391,
},
["Dubioser Handel"] = {
346392,
},
["Re-Direct (DNT)"] = {
346393,
},
["Scenario Trigger Area"] = {
346397,
},
["Return to the Mortal Realm [DNT]"] = {
346398,
346399,
},
["Kill Credit - Spewer Valve"] = {
346400,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
},
["Instabile Waren"] = {
346403,
346947,
347248,
352542,
356374,
369133,
369134,
1257733,
},
["Paket werfen"] = {
346404,
369138,
},
["Package Jump Charge"] = {
346405,
346406,
369140,
369141,
},
["Pet Whirlwind/Sleep/MountSpecial"] = {
346407,
},
["Pet Mount Special"] = {
346408,
},
["Pet Whirlwind"] = {
346409,
},
["Wilder Strom"] = {
346410,
346411,
346413,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Dunkler Handel"] = {
346415,
},
["Handel abgeschlossen"] = {
346416,
},
["Make Active"] = {
346417,
},
["Paket zugestellt"] = {
346420,
},
["Erzwungener Kampf"] = {
346425,
},
["Warnung zu 'Teuflische Waffen'"] = {
346426,
},
["Titanische Einsicht"] = {
346427,
},
["Warnung zu Todesschemen"] = {
346430,
},
["Ausmerzende Klingen"] = {
346431,
346433,
346439,
},
["Tank Threat Modifier"] = {
346434,
},
["[DNT] Verify Code"] = {
346435,
},
["[DNT] Left Rein"] = {
346440,
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
346441,
356665,
375628,
1235628,
},
["Schlachtzugswarnung für Urtz"] = {
346443,
346445,
346448,
},
["Todesseher beschwören"] = {
346451,
},
["Schlachtzugswarnung für Drolkrad"] = {
346452,
},
["Weiß"] = {
346454,
},
["Active Mirror [DNT]"] = {
346456,
},
["Heiß!"] = {
346458,
},
["Gletscherzorn"] = {
346459,
346469,
346525,
352999,
353808,
362566,
},
["Rachsüchtige Seele"] = {
346460,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Schlachtzugswarnung für Devmorta"] = {
346464,
},
["Schlachtzugswarnung für Ti'or"] = {
346465,
},
["Verdächtige Aktivitäten"] = {
346470,
},
["Eingabeverarbeitung"] = {
346471,
},
["Play RTC: Activate Anima Conductor"] = {
346472,
346595,
346641,
346645,
},
["[DNT] Code Display"] = {
346474,
346475,
346476,
346477,
346478,
},
["Schmerzhafter Ausbruch"] = {
346483,
},
["Ruf der Gepeinigten"] = {
346484,
346485,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
352653,
},
["Spektraler Flügelschutz"] = {
346495,
},
["Himmelskette"] = {
346496,
346546,
346552,
347226,
347230,
},
["Köder: Gruppenmitglieder"] = {
346497,
},
["Play RTC: Activate Path of Ascension"] = {
346498,
},
["Play RTC: Activate Teleportation Network"] = {
346501,
346568,
346583,
},
["Geplünderte Seele"] = {
346507,
},
["Paketprügel"] = {
346509,
},
["[DNT] Solution Display"] = {
346515,
346516,
346517,
346518,
346519,
346535,
346553,
346555,
346556,
346557,
},
["Mit Kruor bedeckt"] = {
346520,
},
["Mit Eiter bedeckt"] = {
346521,
},
["Gefrorene Zerstörung"] = {
346530,
348744,
356957,
356958,
},
["Sieg von Remornia"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["Stygische Rune der Vergessenheit"] = {
346539,
},
["Stygische Vergessenheit"] = {
346541,
},
["Sin'danes Zorn"] = {
346549,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Gleitscheibe von Tazavesh"] = {
346554,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Waffe überziehen"] = {
346564,
},
["Gestohlene Erkenntnis"] = {
346565,
346566,
},
["Verankerte Himmelskette"] = {
346569,
},
["Erfahrungsanpassung"] = {
346571,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Anchored Check (DNT)"] = {
346577,
},
["Chain Immune (DNT)"] = {
346581,
},
["Schleimkatzenfortbewegungsmittel"] = {
346587,
354528,
},
["Play RTC: Activate Abomination Factory"] = {
346601,
},
["Seelenpeintoxin"] = {
346604,
},
["Buch tragen"] = {
346606,
385229,
},
["Schmerz ausstrahlen"] = {
346607,
346610,
346611,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Phasenschröpfer"] = {
346615,
},
["Geschröpfte Qual"] = {
346616,
346626,
},
["Flugpunkt lehren: Düstere Wehr"] = {
346617,
},
["Flugpunkt lehren: Flüchtlingslager"] = {
346618,
},
["Flugpunkt lehren: Dunkelhafen"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Unersättliches Knabbern"] = {
346624,
},
["Leere Seele"] = {
346625,
},
["Schemenhund wütend machen"] = {
346627,
},
["Strafender Stoß"] = {
346629,
354857,
},
["Kyrianerflugpunktwissen"] = {
346635,
},
["Venthyrflugpunktwissen"] = {
346636,
},
["Nekrolordflugpunktwissen"] = {
346637,
},
["Nachtfaeflugpunktwissen"] = {
346638,
},
["Play RTC: Activate Ember Court"] = {
346640,
},
["Play RTC: Activate Teleport Network"] = {
346646,
346647,
},
["Play RTC: Activate Queen's Conservatory"] = {
346648,
},
["Magischer Schabernack"] = {
346649,
452533,
1236603,
},
["[DNT] Fox Ping"] = {
346650,
},
["Stolze Eruption"] = {
346655,
346656,
346657,
346658,
346660,
346661,
},
["Stygisches Bombardement"] = {
346659,
346662,
346689,
346691,
},
["Handwerk: Handwerkszeuggürtel"] = {
346666,
},
["Handwerk: Amulett der Zwietracht"] = {
346667,
},
["Handwerk: Amulett des Fokus"] = {
346668,
},
["Handwerk: Amulett der Schnelligkeit"] = {
346669,
},
["Handwerk: Himmlische Erfrischung"] = {
346670,
},
["Handwerk: Vergoldeter Abakus"] = {
346671,
},
["Handwerk: Medaillon des Dienstes"] = {
346672,
},
["Handwerk: Phiole des Gleichmuts"] = {
346673,
},
["Handwerk: Ring des Schutzes"] = {
346674,
},
["Handwerk: Himmelsschreitergleiter"] = {
346675,
},
["Handwerk: Geistgeschmiedete Aegis"] = {
346676,
},
["Handwerk: Provostpostbeutel"] = {
346677,
},
["Handwerk: Vesperglocke der Anrufung"] = {
346678,
},
["Handwerk: Phiole voll Lichfrost"] = {
346679,
},
["Handwerk: Fußpolster des Herolds"] = {
346680,
},
["Seelenstacheln"] = {
346681,
346685,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Soul Spikes Damage Listener"] = {
346682,
},
["Stygischer Ausstoß"] = {
346688,
},
["Duellantenriposte"] = {
346690,
},
["Pflichtbewussten Diener rufen"] = {
346692,
346695,
346696,
346698,
},
["Glockenspiel herstellen"] = {
346699,
},
["Emotereaktion"] = {
346700,
},
["Sündenstein beschwören"] = {
346702,
},
["Sühne des Entführers"] = {
346707,
},
["Sühne des Entweihers"] = {
346708,
},
["Sühne des Verräters"] = {
346710,
},
["Sühne des Entehrten"] = {
346711,
},
["Sühne des Rachsüchtigen"] = {
346712,
347284,
347288,
},
["Sühne des Tyrannen"] = {
346713,
},
["Sühne der Archivare"] = {
346714,
},
["Sühne des Verschwörers"] = {
346715,
},
["Sühne des Räubers"] = {
346716,
},
["Sühne des Aufgestiegenen"] = {
346717,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenade"] = {
346719,
365072,
},
["Gebetsbereich"] = {
346720,
},
["Ping Alexandros"] = {
346721,
},
["Stygische Infektion"] = {
346722,
1294993,
1294994,
1295022,
1295080,
1298817,
1299950,
},
["Effekte von Garrosh"] = {
346726,
},
["Repair Bell [DNT]"] = {
346729,
346873,
346894,
346896,
346898,
346900,
346902,
346904,
346906,
346908,
},
["Glocke reparieren"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Himmelsketten"] = {
346733,
},
["Klappernder Biss"] = {
346737,
},
["Permanentes Totstellen (Dunkle Blutlache und Fliegen, keine Animation)"] = {
346738,
},
["Bell Duration [DNT]"] = {
346739,
},
["[DNT] Stanikos Aura"] = {
346743,
},
["Debug (DNT)"] = {
346744,
397078,
},
["Lauer"] = {
346747,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Verfällt"] = {
346750,
375942,
376140,
378060,
383173,
383358,
},
["Schemensabber"] = {
346751,
346752,
346753,
346754,
346755,
},
["Ve'rayn Summon (DNT)"] = {
346756,
346757,
},
["Ping Ve'rayn (DNT)"] = {
346759,
},
["Gain Conduit Energy [DNT]"] = {
346760,
356732,
},
["Krönender Schlag"] = {
346761,
},
["Sterilisierungszyklus"] = {
346766,
366826,
366827,
},
["Stygischer Entführer"] = {
346767,
346769,
},
["Plötzliche Entführung"] = {
346771,
346773,
346779,
346780,
},
["Himmelsketten platzieren"] = {
346772,
},
["Give Loot (DNT)"] = {
346774,
},
["Forschung horten"] = {
346781,
347019,
},
["Sündensteinkurier"] = {
346782,
},
["Schlüssel zu den Gruften"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Auge des Kerkermeisters: Geflügelte Entführer"] = {
346789,
},
["Sündenberührte Klinge"] = {
346790,
346792,
346793,
346794,
},
["Channeling"] = {
346804,
346806,
346815,
},
["Zerfetzendes Gebrüll"] = {
346807,
355256,
1307109,
},
["Sinstone Chest Looted [DNT]"] = {
346816,
},
["[DNT] Tormented"] = {
346817,
346855,
},
["Jagdgründe"] = {
346820,
},
["Maw Dissolve In"] = {
346821,
},
["Exitusschlag"] = {
346822,
},
["Wütendes Spalten"] = {
346823,
},
["Teleport & Despawn"] = {
346825,
},
["Sterilisierendes Feld"] = {
346828,
},
["Seelenmal"] = {
346835,
348177,
348178,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Talisman des bestimmten Trotzes"] = {
346841,
346849,
346850,
346864,
},
["Alchemistischer Rückstand"] = {
346844,
},
["[DNT] Power Phase: 2"] = {
346851,
},
["[DNT] Power Phase: 3"] = {
346852,
},
["[DNT] Ping Soul"] = {
346858,
},
["Open (DNT)"] = {
346860,
},
["Mal des Kerkermeisters"] = {
346871,
346875,
348168,
348169,
348187,
},
["Geflügelte Entführung"] = {
346880,
346881,
},
["Zwei linke Füße"] = {
346891,
346912,
346932,
},
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Endloses Geflüster"] = {
346914,
},
["Seelenstabilisierender Talisman"] = {
346917,
},
["Zorn des Kastellans"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Verzerrter Schmerz"] = {
346937,
346939,
},
["Kiefer halten"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Schmerz manifestieren"] = {
346944,
346945,
},
["Postsendung: Instabile Waren"] = {
346946,
},
["Aktive Portalsteuerung"] = {
346948,
},
["Armbrust erschaffen"] = {
346951,
},
["Läuterung durch Feuer"] = {
346957,
346959,
346960,
346964,
347036,
348359,
348360,
359415,
},
["Heranreifender Splitter"] = {
346958,
346982,
},
["Läuterndes Feld"] = {
346961,
},
["Postanweisung"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["Fleischformungsaktivierungsoverlay"] = {
346968,
346970,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Seelenschleier"] = {
346972,
},
["Heranreifende Seele"] = {
346977,
},
["Kettenbrief"] = {
346979,
346981,
346984,
347025,
347071,
},
["Ermächtigte Verteidigung"] = {
346980,
347015,
1234686,
},
["Zermalmte Rüstung"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Reaktives Schleimfleisch"] = {
346989,
},
["Torment Vessel RP"] = {
346993,
},
["Hochtechnisierte Verlagerung"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["Aussicht halten"] = {
346998,
},
["Give Conjured Refreshment [DNT]"] = {
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Konstruktfähigkeit"] = {
347013,
},
["Titanische Dekonversion"] = {
347014,
347028,
},
["Dummy Magic Nuke"] = {
347018,
},
["Zeichen des Ungesehenen"] = {
347020,
},
["Enger vernähen"] = {
347024,
347050,
},
["[DNT] Wave Tracking Aura"] = {
347026,
358821,
358822,
},
["[DNT] To the Moon"] = {
347027,
},
["Kettenbrief V2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Stygische Infusion"] = {
347042,
},
["Kettenbriefwirbel"] = {
347043,
},
["Stygische Verderbnis"] = {
347044,
},
["[DNT] Jen's Test Trigger"] = {
347056,
},
["[DNT] Cleanup on Abandon"] = {
347061,
},
["[DNT] Mikanikos Vehicle Self Targetted"] = {
347063,
},
["[DNT] Bron Vent VFX"] = {
347067,
},
["Stygische Runenwandlung"] = {
347073,
},
["Eingeschlossene Risswandereressenz"] = {
347080,
},
["Wort des Rückrufs"] = {
347086,
350687,
352763,
352764,
355318,
357919,
358713,
},
["Kristalliner Ansturm"] = {
347090,
},
["Titanenschmettern"] = {
347094,
395299,
395301,
},
["Stygische Detonation"] = {
347095,
347096,
},
["Sicherheitsschild"] = {
347097,
},
["Rockjaw Protector Summon (DNT)"] = {
347098,
},
["Außerdimensionale Taschen"] = {
347107,
},
["Reif des Vorrangs"] = {
347108,
},
["Lupe des bezaubernden Charmes"] = {
347109,
},
["Rangabzeichen: Akquisiteur"] = {
347110,
},
["Gefäß der unglückseligen Geister"] = {
347111,
},
["Apokalypsenkatalysator"] = {
347112,
347133,
347144,
},
["Ritualprisma des Glücks"] = {
347113,
},
["Ossiumschrecken angreifen"] = {
347127,
},
["Hüllenbrecher"] = {
347128,
426741,
},
["Geschwärzte Klauen"] = {
347130,
347131,
},
["Exposure - Right"] = {
347134,
},
["Exposure - Top"] = {
347135,
},
["Exposure - Left"] = {
347136,
},
["Exposure - Bottom"] = {
347137,
},
["Exposure - Top Right"] = {
347138,
},
["Exposure - Top Left"] = {
347139,
},
["Exposure - Bottom Left"] = {
347140,
},
["Exposure - Bottom Right"] = {
347141,
},
["Welle des Verzagens"] = {
347143,
347145,
347146,
},
["Elendsleitung"] = {
347147,
347186,
},
["Dreiertechnik"] = {
347150,
347152,
348706,
348707,
352343,
1245751,
1245752,
1245756,
},
["Hakenhieb"] = {
347151,
348058,
353595,
353596,
},
["Fokussierte Abscheu"] = {
347154,
},
["Tosende Sturmbö"] = {
347156,
347157,
},
["Konstruiertes Brüllen"] = {
347161,
},
["Winde der Unendlichkeit"] = {
347162,
347382,
347383,
347398,
347401,
347521,
},
["Monstrosität - Mama Tomalin"] = {
347169,
},
["Kill Credit: Mawrat"] = {
347170,
},
["Heard Covenant Flavor Callout"] = {
347171,
},
["Bastionsflasche werfen"] = {
347172,
},
["Extrazuckriges Fischfestmahl"] = {
347174,
347175,
347176,
347177,
},
["Festtagssingen"] = {
347182,
347183,
1290303,
1331099,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Festtagsgeschenk"] = {
347190,
347192,
},
["Festtagsfreude verbreiten"] = {
347191,
},
["Opfer des Ältesten"] = {
347193,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Schutz des Ältesten"] = {
347195,
},
["Stanikos beschwören"] = {
347196,
},
["Theotars endlose Rosen"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Romantische Kerzen"] = {
347201,
},
["Romantische Beleuchtung"] = {
347202,
},
["Theotars verlockendes Duftwasser"] = {
347203,
},
["Theotars verlockendes Parfüm"] = {
347204,
},
["Zusammengeflickte Faust"] = {
347209,
},
["Von Gewalt getrieben"] = {
347213,
347214,
383103,
383104,
},
["Fanatische Barriere"] = {
347223,
},
["Flankenschritt"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Ungewöhnlich schnelle Schlundratte"] = {
347231,
},
["Schlundberührtes Miasma"] = {
347232,
348065,
},
["Phantasmatischer Infusor"] = {
347233,
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Belebte Levitationskette"] = {
347241,
},
["Schattenhafte Verwundung"] = {
347242,
},
["Dumpfer Schrei"] = {
347243,
},
["Abyssisches Abscheren"] = {
347244,
},
["Stygische Leere"] = {
347245,
347246,
347247,
},
["Herr der Leichenfliegen"] = {
347250,
},
["Segelnde Klingenschwinge"] = {
347251,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Boshafter Kriegsquaker"] = {
347255,
347256,
},
["Party Hat [DNT]"] = {
347257,
347258,
},
["Afterimage Cosmetics"] = {
347262,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Exclusion [DNT]"] = {
347267,
},
["Verlagerer"] = {
347268,
347272,
347275,
347276,
347300,
347301,
347302,
347303,
347309,
347310,
347311,
347312,
347426,
347729,
347730,
347731,
347732,
347803,
347804,
347805,
347806,
347821,
347823,
347824,
347825,
347838,
347994,
347996,
348261,
348262,
358783,
1245210,
},
["Ketten der Ewigkeit"] = {
347269,
347554,
347556,
350280,
354173,
},
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["Raubtierheulen"] = {
347283,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Permanentes Totstellen (Blutlache)"] = {
347289,
},
["Flüchtige Seele"] = {
347290,
},
["Echo der Vergessenheit"] = {
347291,
347292,
347454,
347512,
347518,
352997,
355386,
355387,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["Progenitorerschaffungszauber"] = {
347304,
},
["Energieentzug des Progenitorwächters"] = {
347305,
},
["Fusionsfeuer"] = {
347314,
},
["Energierefraktion: Offensiv"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Verstärkungsstrahl: Offensiv"] = {
347330,
347331,
},
["Störungsimpuls"] = {
347337,
},
["Desintegrierte Realität"] = {
347361,
},
["Blick des Kerkermeisters"] = {
347369,
347939,
348313,
348314,
352342,
352344,
352346,
353630,
353636,
},
["Dance Area Trigger"] = {
347376,
},
["Langfingrige Skeletthand"] = {
347378,
},
["Grapple Point"] = {
347379,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Limbus"] = {
347384,
},
["Verlagerer platzieren"] = {
347392,
1245377,
1246898,
},
["Verlagerer werfen"] = {
347396,
347397,
347997,
},
["Aufwühlung"] = {
347404,
356310,
356314,
},
["[DNT] Dionae Defeated"] = {
347406,
},
["Dimensionales Abgleiten"] = {
347407,
347408,
347410,
347773,
},
["Nach verlorenen Erinnerungen suchen"] = {
347413,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Summon Hand Pet (DNT)"] = {
347420,
},
["Tödliche See"] = {
347422,
347423,
354497,
},
["Sichere Rückkehr zur Küste"] = {
347430,
347431,
},
["Arsenal: Waffen des gefürchteten Gladiators"] = {
347437,
347438,
},
["Arsenal: Waffen des gefürchteten Aspiranten"] = {
347439,
347440,
},
["Arsenal: Waffen des düsteren Aspiranten"] = {
347441,
347442,
},
["Arsenal: Waffen des düsteren Gladiators"] = {
347443,
347444,
},
["Arsenal: Waffen des berüchtigten Aspiranten"] = {
347445,
347446,
},
["Arsenal: Waffen des berüchtigten Gladiators"] = {
347447,
347448,
},
["Arsenal: Waffen des verderbten Aspiranten"] = {
347449,
347450,
},
["Arsenal: Waffen des verderbten Gladiators"] = {
347451,
347452,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Besonders zitroniges Zitronenkrautfilet"] = {
347455,
347457,
},
["Generische Gottheit"] = {
347456,
},
["Auge des Kerkermeisters: Nicht Stufe 5"] = {
347459,
},
["Shuri"] = {
347481,
347485,
347610,
352241,
354447,
1245579,
1245580,
1245583,
},
["Wespagantua"] = {
347491,
},
["Gegenstandsstufe für ungewertetes PvP"] = {
347492,
347503,
356141,
356142,
},
["Skelett tot"] = {
347502,
},
["The Final Pieces - Quest Kill Credit (DNT)"] = {
347506,
},
["Diener wiederbeleben"] = {
347507,
},
["Besonders opulentes Dunkelmond-Festmahl"] = {
347508,
347509,
347510,
347511,
},
["Heckenschützensalve"] = {
347516,
347517,
348551,
},
["Random Package Visual (Ardenweald)"] = {
347530,
},
["Random Package Visual (Bastion)"] = {
347531,
},
["Random Package Visual (Maldraxxus)"] = {
347532,
},
["Random Package Visual (Venthyr)"] = {
347533,
},
["Random Package Visual (Gold)"] = {
347534,
},
["Random Package Visual (Weapons)"] = {
347535,
},
["Gezähmter Zerfleischer"] = {
347536,
},
["Flugüberprüfung"] = {
347540,
347547,
},
["Cancel Fade (DNT)"] = {
347541,
},
["Boss Death [DNT]"] = {
347542,
},
["Boss Despawn [DNT]"] = {
347543,
},
["End Wave 1 [DNT]"] = {
347544,
},
["End Wave 2 [DNT]"] = {
347545,
},
["Start Wave 1 [DNT]"] = {
347546,
},
["Waldläuferschuss"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Waldläuferin (Bogen)"] = {
347560,
},
["Sprigganisieren"] = {
347565,
347573,
},
["[DNT] Delayed Credit: Calcis Escort"] = {
347574,
},
["[DNT] Credit: Calcis Escort"] = {
347575,
},
["[DNT] Bron Aggro Aura"] = {
347593,
},
["[DNT] Bron Immune CC Aura"] = {
347595,
},
["Wachenneutralisierer"] = {
347596,
},
["Von der Kutsche überfahren"] = {
347598,
358841,
},
["Gespür für durchflutete Rubine"] = {
347600,
347601,
},
["Mal der Banshee"] = {
347607,
467902,
},
["Sylvanas"] = {
347608,
348143,
349938,
350903,
350904,
350905,
350906,
350943,
351863,
351890,
351928,
352206,
352311,
352312,
352845,
353660,
353687,
354968,
354970,
355073,
355148,
355347,
355348,
355369,
355488,
355490,
355491,
355537,
356562,
356848,
356849,
356850,
356902,
357041,
357097,
357098,
357101,
357104,
357105,
357722,
357723,
357724,
357725,
357734,
357758,
357762,
357765,
357766,
357887,
358485,
358550,
358586,
358703,
358794,
358806,
358815,
358816,
358817,
358844,
358985,
359062,
359429,
359430,
359431,
366539,
400215,
421832,
},
["[DNT] Mikanikos Aura Transfer"] = {
347612,
},
["Schnellklinge"] = {
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["[DNT] Dummy Do Nothing"] = {
347624,
},
["Energieklinge"] = {
347632,
347633,
},
["Energiestern"] = {
347635,
347636,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Phalynx beschwören"] = {
347644,
},
["Seed of the Abyss"] = {
347648,
},
["Denathrius' Privileg"] = {
347649,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Anima Charge"] = {
347658,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Schattendolch"] = {
347670,
348089,
353935,
467741,
467745,
},
["Hungernder Nebel"] = {
347671,
347679,
347683,
347712,
347715,
347733,
347737,
347740,
347747,
347755,
352987,
353058,
354080,
354087,
354093,
356064,
},
["Nekrotische Wache"] = {
347674,
},
["[DNT] Maw VFX Test Controller"] = {
347689,
},
["[DNT] Maw VFX Test"] = {
347691,
347692,
347693,
347695,
347697,
347699,
},
["General Dravens Macht"] = {
347698,
347700,
},
["Create Backpack"] = {
347701,
},
["Verlagerer zurückrufen"] = {
347705,
347706,
347708,
347998,
},
["Kill Credit: Security Selected [DNT]"] = {
347707,
},
["Kill Credit: Refreshment Selected [DNT]"] = {
347709,
},
["Kill Credit: Entertainment Selected [DNT]"] = {
347710,
},
["Kill Credit: Decoration Selected [DNT]"] = {
347711,
},
["Brieföffner"] = {
347716,
},
["Spaltungskern"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["Rennhuhn"] = {
347727,
347728,
347743,
},
["Portal Dissolve Out"] = {
347734,
358807,
},
["Paket öffnen"] = {
347738,
},
["Tiere freilassen"] = {
347739,
},
["Music (DNT)"] = {
347753,
347890,
347892,
},
["Relikt der Ersten"] = {
347760,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Express"] = {
347771,
},
["Expresszone"] = {
347772,
},
["Spamfilter"] = {
347775,
},
["Hand des Kerkermeisters"] = {
347795,
353618,
},
["Hakenpfeil"] = {
347807,
351000,
},
["Beryllsplitterfell"] = {
347810,
},
["Saphirwolkenfackel"] = {
347812,
},
["Feuerkammphönix"] = {
347813,
},
["Postschuss"] = {
347814,
347822,
},
["Aschener Katalysator"] = {
347819,
390370,
390371,
},
["Ziellinie"] = {
347830,
1285729,
},
["Verlangsamte Zeit"] = {
347850,
358791,
},
["[DNT] 9.0 Shadowlands - Steward Song Controller - RTPC Aura"] = {
347853,
},
["[DNT] Credit: Cauldron Escort"] = {
347856,
347857,
},
["[DNT] Flash"] = {
347863,
},
["Immun."] = {
347865,
},
["[DNT] Crowd Meter"] = {
347900,
},
["Verschleierte Verstärkung"] = {
347901,
},
["Postwurfsendung"] = {
347902,
347903,
},
["Runecarver RTC - Breaking Free - Broadcast (DNT)"] = {
347911,
},
["Dummy Package Missile"] = {
347922,
},
["Cosmetic Letter Spit"] = {
347931,
347932,
},
["Spy Reveal Enabled"] = {
347937,
},
["Zerschmettertes Paket werfen"] = {
347938,
347942,
},
["Post zerstören"] = {
347956,
347959,
},
["Schutz des Hüters"] = {
347958,
},
["Rotierende Körperrüstung"] = {
347964,
347992,
353422,
365745,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Turm Zehn"] = {
347988,
347990,
347991,
352787,
354172,
},
["Kriegsfürst stürmt gegen Tür"] = {
347995,
},
["Sprach vor Kurzem"] = {
348000,
},
["Ping Random Unique Customer"] = {
348001,
348002,
},
["Inhaftieren"] = {
348003,
},
["Poststempel"] = {
348008,
},
["Waldläuferin (Dolch)"] = {
348010,
},
["Sack halten"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["Zornig"] = {
348022,
1266326,
},
["[DNT] Switch Seats"] = {
348030,
398956,
398957,
},
["Push Loot"] = {
348047,
},
["Augenblitz"] = {
348054,
348070,
348737,
348981,
351141,
355747,
358271,
},
["VO Aura"] = {
348057,
},
["Verzerrtes Samophlang"] = {
348059,
},
["Positives Samophlangen"] = {
348060,
348061,
},
["Beschleunigte Zeit"] = {
348062,
348171,
415089,
},
["Körperlose mystische Hände"] = {
348063,
348068,
348073,
356919,
},
["Nach Spielzeug & Haustieren suchen"] = {
348066,
},
["Seelenfraktur"] = {
348071,
348072,
348076,
358611,
358613,
358616,
362565,
},
["Angriffslanze"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["Verstärkung: Verteidigungsmatrix"] = {
348082,
},
["[DNT] Dummy Spell"] = {
348086,
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Eye of the Jailer: Add Points"] = {
348090,
},
["Erde anrufen"] = {
348092,
348093,
351840,
351841,
352842,
354575,
354576,
354577,
355064,
},
["Nötigung"] = {
348095,
348096,
},
["Animaturm"] = {
348101,
348104,
348110,
348111,
348112,
},
["Entzieht Anima..."] = {
348103,
},
["Animaturm A"] = {
348105,
},
["Schlundboni"] = {
348106,
352276,
},
["Animaturm B"] = {
348113,
},
["Animaturm C"] = {
348114,
},
["Animaturm D"] = {
348115,
},
["Schlundboni läutern"] = {
348116,
348120,
},
["Stygischer Auswurf"] = {
348117,
348118,
350066,
},
["Kultivierter Gast"] = {
348119,
},
["Neu armieren"] = {
348124,
348372,
},
["Reitzauber rechts"] = {
348126,
353415,
},
["Rechts neu armieren"] = {
348127,
},
["Vollständig armiert"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
},
["Körperrüstung"] = {
348130,
348282,
353220,
},
["Gesangbuch des Pfades"] = {
348135,
348140,
348141,
},
["Lyra der Heiligen Aufgaben"] = {
348136,
348137,
},
["Heilige Glocke des Ausbilders"] = {
348138,
348139,
367896,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Jeremys Szene mit Text"] = {
348144,
},
["Aufreißen"] = {
348145,
353375,
353417,
353418,
353419,
353504,
353510,
353519,
358431,
443921,
444045,
451378,
1233984,
1233986,
1266190,
},
["Bansheegestalt"] = {
348146,
350564,
352690,
353224,
359361,
},
["Eis kanalisieren"] = {
348147,
348148,
351837,
351838,
352843,
354476,
354573,
354574,
355060,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Geronnene Woge"] = {
348160,
},
["Wanderndes Urtum"] = {
348162,
},
["Gehärtete Zeit"] = {
348173,
348174,
348695,
},
["Privates Gespräch starten"] = {
348184,
348185,
348188,
},
["Persönliche Phase"] = {
348194,
},
["POI Information 001"] = {
348200,
},
["POI Information 002"] = {
348202,
},
["POI Information 003"] = {
348204,
},
["POI Information 004"] = {
348205,
},
["POI Information 005"] = {
348206,
},
["POI Information 006"] = {
348207,
},
["POI Information 007"] = {
348208,
},
["POI Information 008"] = {
348209,
},
["POI Information 009"] = {
348210,
},
["POI Information 010"] = {
348211,
},
["POI Information 011"] = {
348212,
},
["POI Information 012"] = {
348213,
},
["POI Information 013"] = {
348214,
},
["POI Information 014"] = {
348215,
},
["POI Information 015"] = {
348216,
},
["POI Information 016"] = {
348217,
},
["POI Information 017"] = {
348218,
},
["POI Information 018"] = {
348219,
},
["POI Information 019"] = {
348220,
},
["POI Information 020"] = {
348221,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Safety"] = {
348227,
},
["Ruhende Tapferkeit"] = {
348236,
},
["Conversation (DNT)"] = {
348237,
348238,
348239,
348240,
351988,
372695,
373289,
394756,
1287506,
1287713,
1287918,
1292167,
1292168,
1292176,
1292181,
1292183,
1292186,
},
["Chromie Time Ejection"] = {
348248,
},
["Rasterinitialisierung"] = {
348253,
},
["Auf Stacheln"] = {
348256,
348257,
},
["Spike Floor Precast Anim"] = {
348258,
},
["Spike Floor Cast Anim"] = {
348259,
},
["Stachelpirscher aktivieren"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Zielvernichtung"] = {
348273,
348384,
},
["Armieren"] = {
348276,
348524,
},
["Boni läutern"] = {
348287,
348288,
},
["Schlundbonus"] = {
348289,
},
["Großer Turm"] = {
348291,
},
["Kleiner Turm"] = {
348292,
},
["[DNT] Boundary Fallback"] = {
348294,
},
["[DNT] Boundary Crowd Shove"] = {
348295,
},
["[DNT] Crowd Checker"] = {
348296,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["Waldläuferschlag"] = {
348299,
},
["Stachelfallenwelle"] = {
348301,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Stachelmuster 1: Alternierendes Schachbrett"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["Regentanz!"] = {
348330,
1214135,
1214453,
1214454,
1214455,
1214457,
},
["Regenüberbrückung"] = {
348332,
},
["Refraktionsfeld"] = {
348334,
348339,
348340,
348353,
},
["[DNT] Energy Regen"] = {
348336,
},
["Stachelmuster 2: Kollabierendes Quadrat"] = {
348351,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Eindämmungszellenboden"] = {
348358,
},
["Mirror Teleport"] = {
348362,
},
["Stacheliger Ball"] = {
348363,
350806,
350872,
},
["Jeremy's Test Path Spell"] = {
348368,
},
["Jeremy's Test Taxi Path Visual Start"] = {
348369,
},
["Jeremy's Test Taxi Path Visual End"] = {
348370,
},
["[DNT] Hit Notes"] = {
348375,
},
["[DNT] Despawn Timer"] = {
348376,
},
["[DNT] Hold Aura"] = {
348377,
},
["Energiekernerschaffungszauber"] = {
348378,
},
["Verstärkungsstrahl: Verteidigung"] = {
348379,
348380,
},
["Verteidigungsmatrixgeschosse"] = {
348381,
348382,
348383,
},
["Stachelrempler"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
362421,
},
["Azerite Aura Removal"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Schlüssel der Augen"] = {
348408,
},
["Legendäres Handwerk"] = {
348409,
},
["Erinnerung an N'Zoth"] = {
348416,
},
["Durchdringendes Geheul"] = {
348428,
445207,
},
["Abbild kopieren"] = {
348429,
348430,
362419,
362420,
},
["Seelensplitter entfernen"] = {
348431,
349021,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["Umgehungscode: Helvete"] = {
348437,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["Umgehungscode: Lys"] = {
348447,
},
["Umgehungscode: Skog"] = {
348449,
},
["Umgehungscode: Fryse"] = {
348450,
},
["Umgehungscode: Morke"] = {
348451,
},
["[DNT] Yellow Rune Pick Up"] = {
348452,
},
["[DNT] Green Rune Pick Up"] = {
348453,
},
["[DNT] Blue Rune Pick Up"] = {
348454,
},
["[DNT] Purple Rune Pick Up"] = {
348455,
},
["Flammengrifffalle"] = {
348456,
348460,
348461,
359261,
359487,
},
["Tachyonsprung links"] = {
348457,
},
["Tachyonsprung rechts"] = {
348458,
},
["Seelenmine"] = {
348462,
359110,
359111,
},
["Flammengriffausbruch"] = {
348463,
356870,
},
["Ve'naris Anhaltender Schleier"] = {
348464,
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Regelmäßige Bewegungskraft"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Wachsamer Verteidiger"] = {
348472,
},
["Griff der Qual"] = {
348474,
350144,
350145,
350151,
},
["Stachelige Verdammnis"] = {
348475,
},
["Spektrophasischer Reanimationsfehlschlag"] = {
348478,
},
["Idle Anim Replacement"] = {
348480,
1240591,
},
["Gekerbter Axtkopf"] = {
348482,
},
["Angelaufenes Medaillon"] = {
348483,
348484,
348485,
},
["Explodierende Munition"] = {
348497,
},
["Pulverfasswurf"] = {
348501,
348502,
},
["Schallender Hammer"] = {
348508,
348513,
348520,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["Blutgefüllter Egel"] = {
348511,
348512,
},
["[DNT] Orange Verification Aura"] = {
348514,
},
["[DNT] Blue Verification Aura"] = {
348515,
},
["[DNT] Purple Verification Aura"] = {
348516,
},
["[DNT] Bypass Channel Orange"] = {
348521,
},
["[DNT] Bypass Channel Yellow"] = {
348522,
},
["[DNT] Bypass Channel Green"] = {
348525,
},
["[DNT] Bypass Channel Blue"] = {
348526,
},
["[DNT] Bypass Channel Purple"] = {
348527,
},
["Teleport: Die Nekrotische Schneise"] = {
348529,
},
["Teleport: Seuchensturz"] = {
348531,
},
["Teleport: Nebel von Tirna Scithe"] = {
348533,
},
["Teleport: Spitzen des Aufstiegs"] = {
348535,
},
["Teleport: Theater der Schmerzen"] = {
348536,
},
["Teleport: Die Andre Seite"] = {
348537,
},
["Teleport: Die Blutigen Tiefen"] = {
348538,
},
["Auffüllendes Elixier des Lebens"] = {
348541,
348542,
348543,
},
["[DNT] Titan Console Display"] = {
348544,
},
["Kugel der Auffüllung"] = {
348545,
348546,
348548,
},
["[DNT] Break Free"] = {
348549,
},
["[DNT] Guitar EAB"] = {
348552,
},
["[DNT] Interact with Instrument"] = {
348553,
},
["Override Energy Bar Color (Grey)"] = {
348555,
},
["Grummelbeutel"] = {
348560,
},
["Plappergei"] = {
348561,
},
["[DNT] Note Stacks"] = {
348563,
},
["Getränk werfen"] = {
348566,
},
["Jazzig"] = {
348567,
350319,
},
["Ewiges Zwischenspiel"] = {
348568,
},
["Seelenschmettern"] = {
348578,
348579,
356035,
389985,
1242284,
},
["Stacheln aktivieren"] = {
348583,
},
["Kill Credit: Soulbind with Dreamweaver"] = {
348589,
},
["Kill Credit: Soulbind with Korayn"] = {
348590,
},
["Stachelmustervermittler"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Zwergensprung"] = {
348601,
},
["Animafäulnis"] = {
348603,
348743,
},
["Blitzbecken"] = {
348606,
348608,
},
["Macht des Hinterlands"] = {
348611,
348612,
348613,
},
["Hammerang"] = {
348614,
348615,
348616,
348657,
348658,
348659,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Teleblinzeln"] = {
348625,
},
["Entweihender Schuss"] = {
348626,
348627,
350652,
356377,
356378,
356379,
},
["Stygia aufspüren"] = {
348628,
},
["Dunkle Hervorrufung"] = {
348629,
352530,
354162,
355124,
355125,
355449,
},
["Visual (DNT)"] = {
348630,
},
["Stygia entziehen"] = {
348633,
348713,
348714,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Rückkehr der Verdammten"] = {
348638,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Hereinbrechende Dunkelheit"] = {
348648,
348649,
348650,
1246584,
1246730,
},
["Dark Evocation Cosmetic"] = {
348651,
357954,
},
["Seelensplitter aufheben"] = {
348652,
348653,
},
["Zum Sockel springen"] = {
348664,
},
["Intermission Spike Trap On Enter (DEPRECATED)"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["Soul Ignition (Test)"] = {
348718,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Cosmetic Arm Left"] = {
348728,
},
["Cosmetic Arm Right"] = {
348729,
},
["Cosmetic Arms Both"] = {
348730,
},
["Push Torment Chamber: Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
},
["Boshafter Kriegsgorm"] = {
348769,
348770,
},
["Cosmetic Spawn Spell"] = {
348781,
359107,
},
["Bedrohungseinschätzung"] = {
348784,
},
["Phylakterium betreten"] = {
348785,
352190,
354539,
},
["Wutenergieleiste"] = {
348786,
},
["Phylakterium"] = {
348787,
348790,
352199,
},
["Kantarisches Protoschloss"] = {
348792,
365840,
366107,
},
["Phylakterium verlassen"] = {
348794,
351923,
351924,
352194,
354591,
},
["Verdunkelter Hagel"] = {
348797,
348798,
},
["Stygischer Dunkelschild"] = {
348805,
},
["Open Window: Tuskarr Foundation [DNT]"] = {
348849,
},
["Choice: Fishing Raft (Tuskarr) [DNT]"] = {
348850,
},
["Choice: Dummy [DNT]"] = {
348851,
},
["Angelfloß der Tuskarr"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Herbe Robbenmilch"] = {
348855,
},
["Ahnenräucherwerk"] = {
348857,
},
["Schlafangeln"] = {
348858,
},
["Fishing Raft (Construction) [DNT]"] = {
348860,
},
["Site: Foundation (Tuskarr) [DNT]"] = {
348861,
},
["Summon: Platform (Tuskarr) [DNT]"] = {
348862,
},
["Summon: Banner (Tuskarr) [DNT]"] = {
348863,
},
["Summon: Spell Focus (Tuskarr) [DNT]"] = {
348864,
},
["Summon: Fish Rack (Tuskarr) [DNT]"] = {
348866,
},
["Nekrotische Kohäsion"] = {
348867,
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Medien"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Dest Selector [DNT]"] = {
348888,
},
["Mit extremem Scharfschützengewehr heranzoomen"] = {
348893,
},
["Extremes Scharfschützengewehr"] = {
348894,
348914,
348918,
348922,
348937,
348938,
348939,
348941,
348945,
348950,
348956,
348973,
},
["Summon: Fishing Pole (Tuskarr) [DNT]"] = {
348895,
},
["Summon: Small Basket (Tuskarr) [DNT]"] = {
348897,
},
["Summon: Large Basket (Tuskarr) [DNT]"] = {
348898,
},
["Summon: Tacklebox (Tuskarr) [DNT]"] = {
348899,
},
["Fishing Raft (Built) [DNT]"] = {
348901,
},
["Construction Done: Ping [DNT]"] = {
348902,
},
["Gramchitin"] = {
348904,
},
["Construction Finished [DNT]"] = {
348906,
},
["Ätherischer Wildsamen"] = {
348908,
348909,
},
["Eisiger Wildsamen"] = {
348910,
348911,
},
["Summon: Fishing Raft (Interact) [DNT]"] = {
348913,
},
["Summon: Tuskarr Fisher [DNT]"] = {
348917,
348920,
},
["Summon: Foreman (Tuskarr) [DNT]"] = {
348924,
},
["Summon: Fish Lamppost (Tuskarr) [DNT]"] = {
348927,
},
["Raft Launch [DNT]"] = {
348932,
},
["Periodic: On Water Check [DNT]"] = {
348934,
},
["Remove: 2 Infused Rubies [DNT]"] = {
348935,
},
["Mit extremem Scharfschützengewehr herauszoomen"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Kettensplittergranate"] = {
348963,
},
["Teufelsspinnernest"] = {
348964,
},
["Kettensplitterexplosion"] = {
348965,
348966,
348967,
348968,
},
["Immune"] = {
348970,
},
["Unheilvoller Nebel"] = {
348971,
},
["Teleport zu den Hallen der Sühne -> SÜDEN"] = {
348975,
},
["Teleport zu den Hallen der Sühne -> NORDEN"] = {
348976,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Fesseln des Kriegstreibers"] = {
348985,
350415,
},
["Fessel des Kriegstreibers"] = {
348986,
348987,
348988,
348989,
348990,
350485,
350778,
350927,
351133,
352769,
353197,
353198,
358842,
},
["Confirm [DNT]"] = {
348991,
348993,
348994,
348995,
348996,
348997,
348998,
348999,
349000,
349001,
358681,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
359566,
},
["[DNT] Energy Timer"] = {
349004,
},
["Bieten"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Gebot abgeben"] = {
349017,
},
["Gebot zurückziehen"] = {
349019,
},
["Summon: Choice Interact (Tuskarr) [DNT]"] = {
349023,
},
["Summon: Construction Interact (Tuskarr) [DNT]"] = {
349024,
},
["Summon: Vignette (Fishing Raft) [DNT]"] = {
349025,
},
["Gitarrenriff"] = {
349026,
},
["Titanischer Todesblick"] = {
349028,
349030,
349031,
349035,
352811,
352812,
352814,
352826,
},
["Objective: Collect Wood [DNT]"] = {
349032,
},
["Objective: Collect Rope [DNT]"] = {
349033,
},
["Objective: Collect Fishing Gear [DNT]"] = {
349034,
},
["Summon: Wood Pile (Tuskarr) [DNT]"] = {
349036,
},
["Summon: Rope (Tuskarr) [DNT]"] = {
349037,
},
["Summon: Fishing Gear (Tuskarr) [DNT]"] = {
349038,
},
["Check: Wood Pile (Tuskarr) [DNT]"] = {
349040,
},
["Check: Rope (Tuskarr) [DNT]"] = {
349041,
},
["Check: Fishing Gear (Tuskarr) [DNT]"] = {
349042,
},
["Free Conduit Energy [DNT]"] = {
349043,
},
["Baustellenschlepper"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Mechanischen Drachen beschwören"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portal nach Tristessa"] = {
349076,
},
["Nullifizierungsgranate"] = {
349087,
},
["Energiekäfig"] = {
349091,
357150,
357832,
},
["Darkmoon Dance Competition - Play Scene - Normal Difficulty"] = {
349094,
},
["Summon: Lord Renard[DNT]"] = {
349097,
},
["Bogenstrahlen"] = {
349101,
},
["Echo der Schattenlande"] = {
349102,
},
["Ententanz"] = {
349103,
349633,
},
["Turbodreher"] = {
349104,
349635,
},
["Siegesfaust"] = {
349105,
349636,
},
["Piekfeine Menschenverkleidung"] = {
349107,
365767,
},
["Rückzieher"] = {
349108,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["Teleport!"] = {
349116,
366105,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Mechanischer Drache, Sinkflug"] = {
349128,
349227,
349491,
},
["Mechanischer Drache, Steigflug"] = {
349129,
349224,
349489,
},
["Strahlender Blitz"] = {
349141,
},
["Seil tragen"] = {
349144,
},
["Angelausrüstung tragen"] = {
349148,
},
["Fürst Renards Gefolge"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Mechanischer Drache"] = {
349155,
},
["Mechanical Dragon - Climb Trigger"] = {
349165,
},
["Mechanical Dragon - Volume1 - Main"] = {
349173,
},
["Mechanical Dragon - Path X-2"] = {
349174,
},
["Mechanical Dragon - Upper to Mid Via Offramp"] = {
349175,
},
["Blutiger Segen"] = {
349176,
},
["[DNT] Southeast Arrival"] = {
349182,
},
["[DNT] Southwest Arrival"] = {
349183,
},
["[DNT] North Arrival"] = {
349188,
},
["Remove Disguise Allowed [DNT]"] = {
349245,
},
["Cancel All Auras [DNT]"] = {
349251,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Disguise and Summon (dnt)"] = {
349254,
},
["Mechanical Dragon - Volume2"] = {
349255,
},
["Summon: Lady Renata [DNT]"] = {
349256,
},
["Mechanical Dragon - Path 2-3"] = {
349257,
},
["Phase 2 Intro Conversation"] = {
349268,
},
["Ranseur werfen"] = {
349270,
},
["Ranseur bereit"] = {
349271,
},
["Ranseur bereitmachen"] = {
349273,
},
["Phase 2 Robot Activation Conversation"] = {
349280,
},
["Construction Done: Remove Auras [DNT]"] = {
349281,
},
["Whistlewind Monitor [DNT]"] = {
349282,
349348,
},
["Whistlewind Hook [DNT]"] = {
349291,
349303,
349329,
},
["Amalgam des Zorns beschwören"] = {
349294,
},
["Windpfeifhaken"] = {
349300,
349378,
349430,
349462,
},
["Visuals: Carrying Rope [DNT]"] = {
349304,
},
["Visuals: Carrying Wood [DNT]"] = {
349312,
},
["Visuals: Carrying Fishing Gear [DNT]"] = {
349314,
},
["Windstromhaken"] = {
349315,
},
["Schnurrbart verpassen!"] = {
349322,
349323,
349352,
349353,
349369,
349371,
349524,
349525,
349526,
366478,
366515,
366527,
},
["Edge of Annihilation Weapon Cosmetic"] = {
349333,
},
["Objective: Kill Attackers [DNT]"] = {
349334,
},
["Objective: Kill Boss [DNT]"] = {
349335,
},
["Controller: Defend [DNT]"] = {
349336,
},
["Baustellenwache"] = {
349338,
},
["Ring der Entschlossenheit"] = {
349342,
349343,
},
["[DNT] Ring of Determination - Down"] = {
349349,
},
["[DNT] Ring of Determination - Up"] = {
349350,
},
["[DNT] Entered Ring"] = {
349357,
},
["Glockenschub"] = {
349396,
349453,
},
["Mittlerdurchquerungsverstärker"] = {
349397,
},
["Verderbnistransformation"] = {
349405,
},
["Herrschaftsketten"] = {
349419,
349451,
349458,
352317,
352318,
352319,
356650,
356769,
},
["Check: Wave Attackers (Tuskarr) [DNT]"] = {
349421,
},
["Summon: Murloc (Melee) [DNT]"] = {
349423,
},
["Summon: Murloc (Caster) [DNT]"] = {
349424,
},
["Check: Boss (Tuskarr) [DNT]"] = {
349427,
},
["Summon: Murloc King [DNT]"] = {
349433,
},
["[DNT] Race Won"] = {
349442,
368176,
},
["Cancel Alleria Moustache override [DNT]"] = {
349454,
},
["Cancel Bird Moustache Override [DNT]"] = {
349455,
},
["[DNT] Race Started"] = {
349460,
},
["Salandria beschwören"] = {
349465,
},
["Salandria ausbilden"] = {
349466,
},
["Ping Vandellor"] = {
349468,
},
["Ping Salandria"] = {
349476,
},
["Finsteres Läuten"] = {
349477,
349481,
},
["Maßlose Fresssucht"] = {
349496,
349498,
349628,
349629,
350013,
},
["Windkugel"] = {
349503,
},
["Credit: Valley of Heroes 01 [dnt]"] = {
349509,
},
["Credit: Valley of Heroes 00 [dnt]"] = {
349511,
},
["Credit: Valley of Heroes 02 [dnt]"] = {
349513,
},
["Credit: Valley of Heroes 03 [dnt]"] = {
349514,
},
["Objective: Stomp Pests [DNT]"] = {
349516,
},
["Baustellenausrotter"] = {
349517,
},
["Controller: Stomp [DNT]"] = {
349518,
},
["Check: Pests (Tuskarr) [DNT]"] = {
349519,
},
["Summon: Rat [DNT]"] = {
349520,
},
["Summon: Snail [DNT]"] = {
349521,
},
["Ungeziefer zerstampfen"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Ungeziefer wegtreten"] = {
349530,
349531,
},
["Site: Foundation (Gnoll Monster) [DNT]"] = {
349541,
},
["Choice: Cages (Gnoll Monster) [DNT]"] = {
349543,
},
["Cages (Construction) [DNT]"] = {
349545,
},
["Cages (Built) [DNT]"] = {
349546,
},
["Summon:  Platform (Gnoll) [DNT]"] = {
349548,
},
["[DNT] Brew 1"] = {
349549,
},
["[DNT] Ranseur Discussion"] = {
349550,
},
["Scanner halten"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Schubdüsen des mechanischen Drachen"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Aegis des Schutzes"] = {
349562,
372298,
403654,
},
["Auf Streitross aufsitzen"] = {
349567,
},
["Mechanical Dragon - Upper to Mid - Dive"] = {
349583,
},
["Mechanical Dragon - Upper To Mid - Dive"] = {
349592,
},
["Mechanical Dragon - Path 1-1b Cut Right"] = {
349596,
},
["Mechanical Dragon - Volume1 - Cut Right"] = {
349608,
},
["[DNT] Push Engraver"] = {
349611,
},
["Credit: General Hammond [dnt]"] = {
349622,
},
["Winthorpe Windpfeife"] = {
349631,
349649,
},
["Gefräßiger Verzehr"] = {
349637,
},
["Griff des Hungers"] = {
349653,
349658,
349663,
},
["Azeritschuss des mechanischen Drachen"] = {
349665,
349673,
349732,
349742,
349758,
},
["[DNT] Final Strike"] = {
349670,
},
["[DNT] Ping Thurgaden"] = {
349676,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["Summon: Gnoll Foreman [DNT]"] = {
349749,
},
["Summon: Construction Table (Gnoll Monster) [DNT]"] = {
349751,
},
["Summon: Cage (Gnoll) [DNT]"] = {
349752,
},
["Summon: Banner (Gnoll) [DNT]"] = {
349756,
},
["Summon: Barrel (Gnoll) [DNT]"] = {
349763,
},
["Summon: Crate (Gnoll) [DNT]"] = {
349764,
},
["Summon: Bag (Gnoll) [DNT]"] = {
349765,
},
["Summon: Awning (Gnoll) [DNT]"] = {
349766,
},
["Objective: Workers [DNT]"] = {
349768,
},
["Controller: Workers (Monster) [DNT]"] = {
349769,
},
["Check: Gnoll Worker (Monster) [DNT]"] = {
349770,
},
["Saxofonsolo"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Trompetengleiten"] = {
349789,
},
["Einschätzungsbericht"] = {
349793,
},
["GGO - Test - Line Attack"] = {
349795,
},
["Großer Verzehr"] = {
349797,
349798,
349800,
349801,
349803,
349808,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["_JKL - test"] = {
349810,
},
["Test Item Creation"] = {
349812,
},
["Zenturionenteil"] = {
349820,
349828,
349833,
},
["Konstruktteil"] = {
349821,
349822,
349825,
349829,
349830,
349831,
349832,
349834,
349835,
349837,
349838,
353764,
},
["Boshafter Kriegspirscher"] = {
349823,
349824,
},
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Energiebarrierenmatrix"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Nekrotischer Ansturm"] = {
349845,
1296213,
1296229,
1296230,
1296385,
1296387,
1296392,
1296436,
},
["Überladenen Zenturianer steuern"] = {
349846,
},
["Überladenen Zenturio beschwören"] = {
349847,
349849,
},
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Benutzeroberfläche für nekrotisches Bollwerk beschwören"] = {
349851,
},
["Animablüte"] = {
349852,
350417,
350430,
350432,
350434,
},
["Strahlender Aufstieg"] = {
349853,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Gugel der Beeinflussung"] = {
349859,
},
["Stygiadelirium"] = {
349864,
},
["Seelen aufrechterhalten"] = {
349870,
349871,
},
["Stygiatensor"] = {
349872,
},
["Vollständig geladener Schuss"] = {
349874,
350288,
350289,
350425,
},
["[DNT] Rampart Loc 1"] = {
349875,
},
["[DNT] Rampart Loc 2"] = {
349876,
},
["Schmerzkegel A"] = {
349879,
},
["Schmerzkegel B"] = {
349880,
},
["Schmerzkegel C"] = {
349881,
},
["Schmerzkegel D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Schmerzkegelauswähler"] = {
349888,
},
["[DNT] No Parry"] = {
349892,
},
["[DNT] Client A - Perdition Hold"] = {
349894,
349903,
},
["[DNT] Client B - Perdition Hold"] = {
349896,
349904,
},
["[DNT] Client C - Perdition Hold"] = {
349899,
349905,
},
["[DNT] Client D - Perdition Hold"] = {
349901,
},
["Runenversetzung"] = {
349906,
},
["Kugel der Qual"] = {
349908,
349909,
350676,
},
["Kette des Hüters"] = {
349910,
349920,
},
["[DNT] Uther Vehicle"] = {
349914,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Verwitterter Runenstein"] = {
349916,
349917,
351074,
},
["Test Sound - Broker Music Short Activate B [DNT]"] = {
349925,
},
["Test Sound - Broker Music Hero Aura [DNT]"] = {
349926,
},
["Stygiadämpfung"] = {
349931,
350884,
},
["Geißelungsprotokoll"] = {
349933,
349934,
349940,
349942,
},
["Edler Brüffelch"] = {
349935,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Bernsteingelbe Flatterlibelle"] = {
349943,
},
["Thoriumhaarnadel"] = {
349944,
349996,
},
["Cancel Aura - Bastion"] = {
349945,
},
["[DNT] Battle of Ardenweald Completed"] = {
349947,
},
["[DNT] Summon Shackler"] = {
349957,
349958,
349959,
349963,
349964,
},
["Schlacht um den Ardenwald beenden"] = {
349960,
359263,
},
["Schlacht um den Ardenwald verlassen"] = {
349961,
},
["Schlacht um den Ardenwald betreten"] = {
349973,
351736,
},
["Zerekrissschuss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Zerrende Ketten"] = {
349978,
349979,
355180,
356009,
356010,
356073,
358609,
358760,
},
["Seite einfügen"] = {
349982,
349983,
349984,
},
["Gequälte Eruptionen"] = {
349985,
352933,
},
["Entlüftungsprotokoll"] = {
349987,
},
["Modifikator 1"] = {
349991,
},
["Modifikator 2"] = {
349992,
},
["Modifikator 3"] = {
349993,
},
["Gegnermodifikator 1"] = {
349994,
},
["Gegnermodifikator 2"] = {
349995,
},
["Ruhm der Himmelsfeste"] = {
350005,
},
["Heruntergezogen"] = {
350006,
350009,
},
["Gargolmars zerschmetterte Hand"] = {
350007,
},
["Trotzige Seele"] = {
350011,
},
["Agathas ewige Klinge"] = {
350012,
350016,
350017,
350018,
350024,
350027,
350031,
350032,
350700,
355551,
},
["[DNT] Attendant Work"] = {
350029,
},
["Fragmentierte Seele"] = {
350034,
353069,
354002,
354004,
421873,
1221010,
},
["Arthuras zerschmetternder Blick"] = {
350036,
350038,
350039,
350040,
355670,
356075,
},
["Freiliegender Animakern"] = {
350037,
},
["Warteschlange für die Hallen der Quarantäne"] = {
350042,
},
["Warteschlange für den Blutigen Abstieg"] = {
350043,
},
["Warteschlange für das Herz der Verderbnis"] = {
350044,
},
["Ätzende Anima"] = {
350045,
},
["Warteschlange für die Verteidigung von Dazar'alor"] = {
350046,
},
["Warteschlange für den Handel mit dem Tod"] = {
350047,
},
["Warteschlange für Sieg oder Tod"] = {
350048,
},
["Warteschlange für die Schlacht von Dazar'alor"] = {
350049,
},
["Warteschlange für den Fall des Imperiums"] = {
350050,
},
["Warteschlange für die Macht der Allianz"] = {
350051,
},
["Warteschlange für den Tiegel der Stürme"] = {
350052,
},
["Warteschlange für den großen Empfang"] = {
350053,
},
["Warteschlange für die Tiefen der Ergebenen"] = {
350054,
},
["Warteschlange für den Kreis der Sterne"] = {
350055,
},
["Warteschlange für die Vision des Schicksals"] = {
350056,
},
["Warteschlange für die Hallen der Hingabe"] = {
350057,
},
["Warteschlange für das Geschenk des Fleisches"] = {
350058,
},
["Warteschlange für den Wachtraum"] = {
350059,
},
["Uraltes Geröll"] = {
350060,
350061,
350063,
},
["Klinge der Wellenskorn"] = {
350065,
},
["Griff der Bösartigkeit"] = {
350076,
350077,
350080,
350082,
350694,
353332,
355123,
357810,
357811,
},
["Aradnes stürzender Schlag"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350098,
350099,
350674,
355715,
355717,
355722,
355726,
355727,
355728,
},
["Ausgerüstet"] = {
350079,
},
["Wirbelnde Vernichtung"] = {
350086,
350090,
},
["Den Punkt verteidigen"] = {
350088,
350153,
362482,
},
["[DNT] Battle Ring"] = {
350092,
467650,
1236925,
1236929,
},
["[DNT] Battle Ring Attacker Ping"] = {
350094,
1236931,
},
["Explosion der Agonie"] = {
350096,
350100,
350110,
350691,
},
["Ketten der Verdammnis"] = {
350101,
350102,
},
["Todgeweiht"] = {
350103,
350563,
},
["Brynjas trauriges Klagelied"] = {
350104,
350107,
350109,
350111,
351139,
351142,
},
["Agent"] = {
350105,
},
["Leidgeplagte Stätte"] = {
350112,
350152,
},
["[NYI] Hot Streak"] = {
350113,
350115,
},
["Necro Dissolve In"] = {
350114,
1296477,
},
["Schlundrattentöter"] = {
350116,
350590,
},
["Seele eines Archons"] = {
350117,
350119,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Phantastisch"] = {
350127,
},
["Phantastische Macht"] = {
350128,
},
["Dunkle Technik"] = {
350129,
350131,
350133,
},
["Banner platziert"] = {
350139,
},
["Siegelring des Leergespensts"] = {
350140,
},
["Leergespenst"] = {
350141,
350142,
358930,
451234,
451235,
455316,
1279165,
1279281,
},
["Annhyldes strahlende Aegis"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Position verteidigen"] = {
350156,
350194,
},
["Kutsche des Prinzen beschwören"] = {
350160,
},
["Kutsche des Prinzen"] = {
350161,
353343,
353352,
353359,
},
["Schicksalskonjunktion"] = {
350167,
350169,
350207,
350355,
350421,
353043,
353425,
353426,
353427,
355509,
},
["Torghast XP Display [DNT]"] = {
350170,
},
["Gestohlenes Phantasma"] = {
350177,
350257,
},
["Daschlas mächtiger Einschlag"] = {
350179,
350183,
350184,
350185,
},
["Phantasma zurückholen"] = {
350182,
350266,
359341,
},
["Erinnerung betreten"] = {
350186,
350187,
350192,
},
["Instabiles Phantasma"] = {
350188,
},
["Qualenergieleiste"] = {
350189,
},
["Beschwören: Phantasmadieb"] = {
350190,
350420,
},
["Unendlicher Stoß"] = {
350202,
350205,
},
["Persönlicher Pfeil"] = {
350203,
},
["Wiederholtes Schlitzen"] = {
350206,
358644,
},
["Boshafte Fixierung"] = {
350209,
},
["Pain Cone Previs"] = {
350210,
350214,
350215,
350216,
},
["Pain Cone Pre Vis Missile"] = {
350211,
},
["Gnädig"] = {
350218,
350230,
352819,
353284,
354498,
},
["Magmahäuschen"] = {
350219,
},
["Nacktschnecke des heißen flüssigen Magmas"] = {
350220,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Keine Gnade"] = {
350223,
442612,
442613,
472660,
},
["Ch 3 Notes (DNT)"] = {
350224,
},
["Phase 3 Trigger"] = {
350225,
350226,
},
["Zonengeschoss in den Himmel"] = {
350227,
421646,
421661,
},
["Zersetzungstrank"] = {
350233,
350237,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Überprüfung"] = {
350238,
350271,
350523,
},
["Echo of Pain Cone Previs"] = {
350244,
350245,
350246,
},
["Erschöpfte Teslaspule"] = {
350248,
},
["Runenentferner"] = {
350250,
350251,
350253,
350256,
350258,
350259,
350589,
350593,
350594,
},
["Reiner Elementarkern"] = {
350252,
350262,
350263,
},
["Gewonnen!"] = {
350254,
},
["Ritual der Ertrunkenen"] = {
350261,
},
["Stapel abbrechen"] = {
350264,
350265,
},
["Schutz des Beschwörers"] = {
350267,
350269,
},
["Schlundgebundenentransformation"] = {
350268,
},
["Phylactery Exclusion Target"] = {
350272,
},
["Glacial Spike Near Death Cosmetic"] = {
350273,
},
["Wilden Schemenhund beschwören"] = {
350274,
},
["Wilder Schemenhund"] = {
350275,
},
["Gepanzerte Hülle"] = {
350276,
},
["Helgebundenenumwandlung"] = {
350279,
},
["Dauerhafte Rückmeldung"] = {
350282,
},
["Seelenerfüllter Schuss"] = {
350283,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Lied der Auflösung"] = {
350286,
350287,
},
["Nekrotischer Sprung"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Formlose Masse"] = {
350342,
350343,
357154,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
},
["Schwingen der Wut"] = {
350365,
350374,
352756,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Nachhallender Refrain"] = {
350385,
350462,
352752,
352753,
},
["Kummervolle Prozession"] = {
350388,
350390,
},
["Fragmentierter Ausbruch"] = {
350389,
350391,
350492,
},
["Sichtgeschützt"] = {
350395,
},
["Stygiahandwerk"] = {
350398,
},
["Stygiabarren"] = {
350399,
},
["Übersetzt"] = {
350405,
350406,
},
["Play RTC"] = {
350410,
351659,
351660,
352824,
353843,
359651,
359732,
361291,
361718,
362530,
363699,
364774,
364959,
},
["Höllschrei"] = {
350411,
350797,
350798,
351946,
357776,
},
["Energieüberprüfung"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Der abyssische Ritt: Wächteraura für abyssisches Seepferdchen"] = {
350416,
},
["Ambossphase"] = {
350418,
},
["Klinge des Ruins"] = {
350422,
350448,
},
["Schlundratten beschwören"] = {
350428,
350431,
},
["Theotars Eierjagd"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Getrennte Verbindung"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Verbunden"] = {
350440,
1239611,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Offensivverstärkung"] = {
350444,
350445,
},
["Cancel 350445"] = {
350446,
},
["Energierefraktion: Defensiv"] = {
350450,
350513,
},
["Ei-nzigartige Diplomatie"] = {
350451,
},
["Durchbohrende Linse"] = {
350453,
350803,
358526,
},
["Instabile Überladung"] = {
350457,
},
["[DNT] Soul Shader"] = {
350460,
},
["Verwandlung ermächtigen"] = {
350463,
352611,
357008,
},
["Ruf der Val'kyr"] = {
350467,
350744,
351288,
351301,
351304,
355597,
355713,
},
["End Ritual [DNT]"] = {
350471,
},
["Skyjas Treue"] = {
350472,
356066,
356067,
356068,
},
["Moratorium"] = {
350473,
350481,
},
["[DNT] Hopper Ping"] = {
350474,
},
["[DNT] Blocker Aura"] = {
350476,
464636,
},
["Distanzauslöser"] = {
350477,
},
["Annäherung"] = {
350478,
350526,
350533,
},
["Vektor des Archivars"] = {
350479,
},
["Schlundkanalisierung"] = {
350480,
350696,
},
["Essenz verbinden"] = {
350482,
350483,
350486,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Punkte beanspruchen"] = {
350487,
},
["Verbleibende Böswilligkeit"] = {
350489,
350490,
},
["Bedrohungsneutralisierung"] = {
350496,
350498,
350502,
356090,
356092,
356098,
356101,
356103,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["Nekrotischer Angriff"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Zeitverdopplung"] = {
350517,
358974,
1240213,
1240214,
},
["Unerbittliche Qual"] = {
350518,
350520,
410511,
410515,
410517,
},
["Schreckenslordinfiltrator"] = {
350521,
350527,
350531,
351511,
352431,
352432,
352433,
352447,
359943,
364876,
},
["[DNT] Push Horn"] = {
350522,
},
["[DNT] Kill Credit - Enter Altar of Domination"] = {
350528,
},
["Zurück an die Front"] = {
350535,
},
["Fragmente des Schicksals"] = {
350541,
350542,
350550,
352744,
356758,
356767,
},
["[DNT] Anim State: Hold"] = {
350543,
},
["Die Nekropole bemannen"] = {
350547,
},
["Bansheetötung"] = {
350552,
},
["Splitter des Schicksals"] = {
350553,
350555,
357159,
1224868,
1237184,
},
["Ruf der Ewigkeit"] = {
350554,
350568,
350810,
350819,
350832,
351213,
353041,
353430,
356065,
357116,
357732,
357736,
},
["Cosmetic - Sleep (Zzz only) - Small Zs [Break on Movement/Combat]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Körperlose Beschwörung"] = {
350571,
},
["Muss gestriegelt werden"] = {
350573,
},
["Wassereimer halten"] = {
350574,
},
["Knochenborger"] = {
350575,
350576,
350577,
350578,
},
["Bansheesprung"] = {
350581,
},
["Kleias Schild"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Augen der Zerekriss"] = {
350587,
},
["Täuschung aufdecken"] = {
350591,
},
["Quest abgeschlossen: Täglich"] = {
350595,
359319,
},
["Beschwören: Fledderflügel"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Brennender Käfig"] = {
350603,
},
["Hoffnungslose Lethargie"] = {
350604,
350606,
},
["Gebt Euch zu erkennen, Schreckenslord!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Beschwörung abbrechen: Fledderflügel"] = {
350612,
},
["Schlundgebundene rufen"] = {
350615,
},
["Unsterblich verwundet"] = {
350616,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Schmerzphantom B beschwören"] = {
350622,
},
["Schmerzphantom C beschwören"] = {
350623,
},
["Schmerzphantom D beschwören"] = {
350624,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Agonienova"] = {
350629,
},
["Ganz Ohr"] = {
350630,
},
["Agonienovaaura"] = {
350632,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Theotars inspirierender Tee"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
},
["NSC Fackel jonglieren (jongliert)"] = {
350639,
},
["NSC Fackel jonglieren II"] = {
350640,
},
["Reverse Ride Danica (DNT)"] = {
350643,
},
["[DNT] Spawn Visuals"] = {
350645,
368952,
369167,
369253,
1219472,
},
["Brandmal der Qual"] = {
350647,
350648,
350736,
353746,
354293,
},
["Trotz"] = {
350650,
351773,
358053,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Gitarrenspieler"] = {
350654,
},
["Trompeter"] = {
350655,
},
["Saxofonist"] = {
350656,
},
["Schlagzeuger"] = {
350657,
},
["Schmerzphantomenergieleiste"] = {
350659,
},
["Auffüllpflichten"] = {
350667,
},
["Aura der Bosheit"] = {
350671,
350672,
354439,
354440,
354441,
354475,
354535,
354632,
},
["Energieprüfung für Schmerzphantom (100)"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Schreckenslordjagdtrupp"] = {
350683,
},
["Kael'thas beschwören"] = {
350684,
},
["Verzehrbare Seele"] = {
350685,
350686,
350688,
350697,
350699,
},
["Stygiarückstände"] = {
350690,
},
["Baronin Vashj beschwören"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Ermächtigte Ketten"] = {
350702,
},
["Archivieren"] = {
350704,
350705,
},
["Dämmerzustand"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Archivarsquests der Phase 2 beginnen"] = {
350709,
},
["Träge Verderbnis"] = {
350713,
351835,
},
["Diplomatischer Gesandter"] = {
350714,
},
["Schleimiger Ritt"] = {
350715,
350716,
350718,
},
["Kevin"] = {
350719,
351050,
},
["Herold von Theotars Flamme"] = {
350722,
},
["Aufsteigende Galle"] = {
350723,
350724,
},
["Schleim reiten"] = {
350725,
350728,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Hornimprovisation"] = {
350731,
359291,
},
["Beseitigungsmuster"] = {
350735,
},
["Maw Power (Start at 45)  [DNT]"] = {
350739,
},
["Maw Power (Start at 00)  [DNT]"] = {
350740,
},
["Maw Power (Start at 80)  [DNT]"] = {
350741,
},
["Energize (Fills in 45s) [DNT]"] = {
350742,
},
["Energize (Fills in 70s/50s for N and LFR) [DNT]"] = {
350743,
},
["Skyjas Vorstoß"] = {
350745,
},
["Schleimgeschoss"] = {
350749,
350750,
357013,
},
["Flug zur Himmelsfeste"] = {
350751,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Vernichtendes Starren"] = {
350763,
350764,
351189,
351413,
351421,
},
["Stärke der Verdammten"] = {
350765,
},
["[DNT] Kill Credit: Kill Objective"] = {
350767,
350895,
354452,
},
["[DNT] Teleport to Bastion"] = {
350768,
354423,
354454,
357688,
},
["Val'kyr schröpfen"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["Rausgeschmissen!"] = {
350775,
},
["[DNT] Instrument Sheath Visuals"] = {
350776,
},
["[DNT] Vehicle Invis - Hide Driver"] = {
350784,
},
["[DNT] Summon"] = {
350789,
350791,
350792,
350793,
350794,
350795,
368517,
368772,
368780,
368782,
368784,
368786,
368872,
368878,
368879,
368880,
369087,
369115,
369120,
369121,
369171,
375098,
375482,
399781,
399794,
399795,
399796,
399981,
406544,
407080,
408765,
408766,
417262,
418772,
419191,
419513,
421587,
425826,
425973,
426005,
431529,
434229,
435649,
435716,
436013,
436025,
437179,
437211,
437213,
437217,
441726,
444447,
456794,
456796,
459660,
463041,
1221333,
1225510,
1227138,
1227139,
1231785,
1250160,
1250410,
1267130,
1268712,
1279053,
1279386,
1279391,
1279393,
1281343,
1281367,
1281369,
1281430,
1287203,
1287218,
1297430,
1297434,
1297436,
1298356,
1298358,
1301828,
},
["[DNT] Vocal Area Trigger Visual"] = {
350790,
},
["Entfesselte Tyrannei"] = {
350801,
358843,
},
["Kollabierende Energie"] = {
350804,
},
["Letzte Stunde"] = {
350805,
350811,
350838,
350841,
350843,
1253805,
},
["Elend des Kerkermeisters"] = {
350808,
350809,
352559,
355756,
},
["Elendsverbreitung"] = {
350816,
351827,
355753,
355754,
},
["Bonusbeute: Verhüllende Essenz"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Animatische Barriere"] = {
350824,
350825,
},
["Echo der Ewigkeit"] = {
350826,
},
["Todesverbindung"] = {
350828,
351143,
351155,
354772,
},
["Körperlose Seele"] = {
350829,
354015,
354042,
},
["Start Stitching [DNT]"] = {
350833,
},
["Stitching [DNT]"] = {
350834,
350863,
350864,
350887,
350888,
357838,
},
["Echos des Schmerzes"] = {
350835,
357733,
},
["Decrement Aura Stack [DNT]"] = {
350836,
},
["[DNT] Death Plane"] = {
350840,
362386,
366746,
385600,
427195,
427196,
429985,
465059,
1234589,
1325797,
1325803,
},
["[DNT] Kill Credit: Champion Chosen"] = {
350845,
},
["Verwüstungsstrahl"] = {
350846,
350847,
355914,
358610,
},
["Winslow Schwan beschwören"] = {
350848,
350879,
},
["Fliegenfalle beschwören"] = {
350849,
350883,
},
["Furunkelmeister Yetch beschwören"] = {
350850,
350881,
},
["Fluss der Seelen"] = {
350851,
},
["Kearnen die Klinge beschwören"] = {
350852,
350859,
},
["Schlitzerflosse beschwören"] = {
350853,
350886,
},
["Hyperlichtschock"] = {
350854,
350856,
350858,
350860,
350875,
350885,
351080,
351493,
356499,
},
["Schnelldurchlauf"] = {
350855,
},
["Bansheeschleier"] = {
350857,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Verfluchte Macht"] = {
350865,
},
["Herausforderungstöter"] = {
350871,
350873,
},
["Zur Exoramas teleportieren"] = {
350874,
},
["Zur Oberfläche teleportieren"] = {
350876,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Dienertöter"] = {
350880,
350882,
},
["Primus Dissolve In"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Jagen mit Khaliiq"] = {
350896,
350897,
},
["Animation"] = {
350898,
387730,
1303334,
},
["Auge des Metzen"] = {
350899,
351414,
},
["Verzauberung entziehen"] = {
350900,
},
["Furunkelschlag"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Balsam für die Seele"] = {
350909,
350910,
350911,
356775,
356776,
},
["Instrument stehlen"] = {
350915,
},
["Sicherheitsschmettern"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Champion des Todes"] = {
350918,
350930,
},
["Progenitorrelikt"] = {
350920,
354492,
},
["Diebentstehungseffekte"] = {
350925,
},
["Phantasma entziehen"] = {
350928,
},
["Phantasmatischer Schutz"] = {
350931,
},
["Schlundtor"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Entstehungseffekt"] = {
350934,
},
["Brustplatte der erweckten Knochen"] = {
350935,
351433,
},
["Gedächtnisausrüstung"] = {
350936,
351687,
351697,
351698,
351699,
351700,
351703,
},
["Ve'nari Summon (DNT)"] = {
350937,
350938,
},
["Sitzen und saufen"] = {
350939,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Saufen"] = {
350947,
},
["Korthia Scene (DNT)"] = {
350949,
},
["Ping Ve'nari (DNT)"] = {
350950,
},
["Eye of the Jailer Scene (DNT)"] = {
350953,
},
["Find Clue Credit [DNT]"] = {
350954,
},
["Ve'nari Check for Player Distance (DNT)"] = {
350957,
},
["Stachelmuster 3: Vier Quadranten"] = {
350965,
},
["Stachelmuster 4: Umgekehrt gekreuzt"] = {
350966,
},
["Klagelied des Schreckens"] = {
351043,
351044,
},
["Klang des Schmerzes"] = {
351045,
},
["Ersatzschlag"] = {
351047,
352796,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["Schleimiges Ende"] = {
351053,
},
["Relikte verlagern"] = {
351061,
},
["Aus Szenarien entfernen"] = {
351065,
},
["Regelmäßiger Rückstoß"] = {
351069,
},
["Belüftende Erschütterung"] = {
351070,
},
["Beschwören: Transportschwinge"] = {
351071,
351072,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["Beschwören: Kleia"] = {
351083,
351084,
352266,
352267,
},
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Reliktverbindung"] = {
351088,
},
["Sohlenschorf"] = {
351089,
351913,
351914,
351915,
351917,
},
["Widerstandsfähige Näherei"] = {
351093,
351921,
351922,
},
["Energiefragmentierung"] = {
351095,
351096,
351098,
351099,
351101,
},
["Beschwörung abbrechen: Kleia"] = {
351097,
},
["Welle des Todes"] = {
351100,
},
["Phase Transition"] = {
351102,
351104,
},
["Shurikenblitz"] = {
351119,
351120,
351121,
351122,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Gunst des Drachen"] = {
351135,
352153,
352166,
352168,
352174,
352485,
352699,
354236,
354237,
354320,
},
["Cutscene Test (DNT)"] = {
351137,
},
["Kodex des erneuerten Elans"] = {
351138,
},
["Stachelmuster 5: Säulen in zufälligen Reihen"] = {
351144,
},
["Die Seele einfangen"] = {
351145,
351206,
351209,
351210,
},
["Gemeinsam besser"] = {
351146,
352498,
352527,
358879,
472357,
},
["Pfad der Ergebenen"] = {
351147,
352874,
352875,
352876,
},
["Neu gefundene Entschlossenheit"] = {
351149,
352916,
352917,
352918,
},
["Grobiane rufen"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Ping Kleia"] = {
351152,
352864,
},
["[DNT] Despawn Escort"] = {
351161,
351162,
},
["Erste Kreatur beschwören"] = {
351164,
},
["Zweite Welle starten"] = {
351165,
351183,
351184,
},
["[DNT] Summon Kah-Than"] = {
351166,
351167,
351367,
351368,
},
["[DNT] Dismiss Kah-Than"] = {
351168,
351681,
},
["Speer des wahrhaftigen Herzens"] = {
351169,
351170,
351188,
351936,
356062,
356552,
356553,
358878,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Peitschender Schlag"] = {
351178,
351179,
351181,
},
["Peitschende Wunde"] = {
351180,
},
["Stachelmuster 6: Reihen in zufälligen Richtungen"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Ermächtigte Mittlerblitze"] = {
351196,
},
["Käfige anheben"] = {
351203,
},
["Chelraenthüllungsfeier"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Chelraenthüllungsfeier aufräumen"] = {
351208,
},
["Sterbendes Leid"] = {
351215,
351994,
},
["Quälende Zugabe"] = {
351216,
351218,
351219,
351220,
351227,
351576,
351577,
351578,
351579,
352304,
352667,
354584,
},
["Kill Credit - True Heart Spear"] = {
351217,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Zerfetzte Seele"] = {
351229,
351230,
351231,
351232,
352066,
356276,
356281,
357785,
357788,
},
["Antlitz"] = {
351239,
367996,
368437,
372014,
1253994,
1253995,
1254008,
},
["Aspirant"] = {
351242,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
},
["Maintain Guardians [DNT]"] = {
351249,
},
["With Moonberry [dnt]"] = {
351250,
},
["With Cudgelface [dnt]"] = {
351251,
},
["[DNT] Kill Ping Kah-Than"] = {
351254,
},
["[DNT] Artifact Ping Kah-Than"] = {
351255,
351256,
351257,
351258,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["Horn schmieden"] = {
351260,
},
["Forging Minigame Tracking Aura (DNT)"] = {
351261,
1221244,
1253481,
},
["Forging Minigame Failed (DNT)"] = {
351262,
1221248,
1253084,
},
["Add Flux (DNT)"] = {
351263,
},
["Add Bone Dust (DNT)"] = {
351264,
},
["Add Mead (DNT)"] = {
351265,
},
["Trigger Flux Visual (DNT)"] = {
351266,
1221294,
},
["Trigger Bone Dust Visual (DNT)"] = {
351267,
},
["Trigger Mead Visual (DNT)"] = {
351268,
},
["Remove a Stack of Forging Minigame Tracking Aura (DNT)"] = {
351269,
1221297,
1253170,
},
["Trigger Remove Flux (DNT)"] = {
351270,
},
["Trigger Remove Bone Dust (DNT)"] = {
351271,
},
["Trigger Remove Mead (DNT)"] = {
351272,
},
["Credit - Horn Bindings Placed [DNT]"] = {
351273,
},
["Bind Ilskahorn (DNT)"] = {
351274,
},
["Waren tragen"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Schlund"] = {
351279,
352902,
},
["Draka - Spawn Aura"] = {
351280,
},
["Send Event: Dredger Pickup [DNT]"] = {
351282,
},
["PH Leather Glove Cantrip"] = {
351283,
},
["PH Leather Gloves Cantrip"] = {
351284,
},
["Renathals Zorn"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Rearm Aura Check"] = {
351289,
},
["Geschützturm beschwören"] = {
351290,
},
["Sent Game Event to Spawn Clone"] = {
351294,
},
["Schlundsicherer Sonnenschirm"] = {
351295,
},
["Sengende Glut"] = {
351296,
351298,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Szene: Mal'Ganis Gastauftritt"] = {
351303,
},
["Verfluchte Lebenskraft"] = {
351307,
},
["Erste Technik"] = {
351308,
351316,
},
["[DNT] Sound Loop Middle"] = {
351309,
},
["[DNT] Sound Loop End"] = {
351310,
},
["Destroying (DNT)"] = {
351311,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Anima Collector"] = {
351313,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Kugel des Zerfalls"] = {
351317,
351327,
},
["Dragging Attendant (DNT)"] = {
351318,
351321,
},
["[DNT] Cypher: Glyphic (Basic)"] = {
351322,
},
["Permanent Feign Death (Untrackable)"] = {
351325,
},
["Steingeborenenillusion"] = {
351329,
},
["Navrataal beschwören"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Navrataal reiten"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Die Enttarnung des Schicksalsschreibers"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Summon Painphantom"] = {
351349,
351350,
351351,
351774,
351775,
351776,
},
["Transferal (DNT)"] = {
351352,
},
["Kugeln des Zerfalls beschwören"] = {
351353,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["Neues Spiel"] = {
351370,
1252128,
},
["[DNT] Ping Kah-Than Quest Done"] = {
351373,
},
["[DNT] Nothing Happens"] = {
351374,
},
["[DNT] Fractal Lore (Very Small)"] = {
351375,
},
["Mal von Kaltherz"] = {
351378,
},
["Mal von Skoldus"] = {
351379,
},
["Mal der Frakturkammern"] = {
351382,
},
["Wiedergeborene Flamme"] = {
351385,
},
["Mal der Seelenschmieden"] = {
351390,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Mal von Mort'regar"] = {
351396,
},
["Mal der Oberen Ebenen"] = {
351397,
},
["Gesplitterter Stab"] = {
351398,
},
["Abneigung"] = {
351399,
355294,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Mezzonisches Protoschloss"] = {
351405,
366042,
366106,
},
["Überlassenes Leittier der Donnerrückgrate"] = {
351408,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Animastromteleporter"] = {
351448,
},
["Riposte der ersten Technik"] = {
351450,
},
["Lethargischer Fokus"] = {
351452,
},
["Spiel neu beginnen"] = {
351453,
351478,
351842,
351942,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Steckspiel"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Sehr verwirrt"] = {
351465,
},
["Zenturio reiten"] = {
351467,
351468,
},
["Schlundaura"] = {
351473,
},
["Segen der flinken Seele"] = {
351486,
},
["Die Hoffnung stirbt zuletzt"] = {
351489,
353192,
},
["Der 17. Geburtstag von WoW"] = {
351490,
},
["Den Pfad erleuchten"] = {
351491,
352981,
},
["Zenturioschuss"] = {
351494,
351508,
},
["Schreckenslord - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Übernatürliche Ladung"] = {
351527,
351531,
351561,
},
["Rose werfen"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Segen der widerstandsfähigen Seele"] = {
351534,
},
["Blessing of the Vengeful Soul [DEPRECATED]"] = {
351549,
},
["Schwächende Stöße"] = {
351550,
},
["Animaweitschuss"] = {
351553,
351622,
},
["Knopf am Griff drücken"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Gesplitterter Stab 2"] = {
351566,
},
["Gesplitterter Stab 3"] = {
351568,
},
["Alles ausprobieren!"] = {
351569,
},
["Mondbeeres Trick"] = {
351572,
351688,
351848,
352729,
353364,
},
["Schreckenslord - Solivane"] = {
351573,
},
["Schreckenslord - Nadras"] = {
351574,
},
["Encore of Torment Previs"] = {
351584,
351585,
351586,
351587,
},
["Gefäß der Qualen"] = {
351588,
},
["Schmutz"] = {
351589,
351591,
351603,
},
["Ping Heirmir (DNT)"] = {
351590,
351595,
},
["First Anima Trail (DNT)"] = {
351604,
},
["[DNT] Kill Credit: Anima Channeler"] = {
351606,
},
["[DNT] Kill Credit: Anima Gate Controller"] = {
351608,
},
["Animabombardement"] = {
351609,
},
["[DNT] Loaded"] = {
351611,
},
["[DNT] Play Beam Scene"] = {
351614,
},
["[DNT] Summon Devourer Mauler"] = {
351617,
},
["[DNT] Interact Anima Fissure - Effects"] = {
351619,
},
["Pfählende Stacheln"] = {
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Dracthyrgestalt"] = {
351624,
},
["[DNT] Use Item"] = {
351627,
351882,
351883,
351884,
351885,
351886,
351887,
351888,
351889,
},
["Leap to Battle (DNT)"] = {
351628,
},
["Schaden bei unterkühlten Zielen ODER Schaden bei eingefrorenen Zielen"] = {
351635,
},
["Makelloser Amethystklunkerwurm"] = {
351636,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Waren fallen lassen"] = {
351645,
},
["Hyperlichtnova"] = {
351646,
351665,
},
["Primus's Message (DNT)"] = {
351648,
},
["[DNT] Periodic Riding Check"] = {
351656,
},
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
},
["Glocke heranteleportieren"] = {
351678,
},
["Flüchtiges Säckchen"] = {
351679,
351682,
367901,
367902,
},
["Schicksal herbeirufen"] = {
351680,
351685,
353044,
},
["Narben der Bestimmung"] = {
351690,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Teleport: Spiegel 1A"] = {
351695,
},
["Händler"] = {
351704,
352124,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Seele halten"] = {
351708,
},
["Teleport: Spiegel 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teleport: Spiegel 2A"] = {
351712,
},
["Teleport: Spiegel 2B"] = {
351713,
},
["Teleport: Spiegel 3B"] = {
351714,
},
["Teleport: Spiegel 4B"] = {
351715,
},
["Teleport: Spiegel 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teleport: Spiegel 4A"] = {
351720,
},
["Verstärkt: Unaufhaltsam"] = {
351721,
351722,
351725,
363245,
363246,
},
["Reliktwiederherstellung"] = {
351723,
352332,
356978,
356979,
356980,
356989,
356991,
356992,
356993,
356994,
356996,
356997,
356999,
357000,
357001,
357002,
357005,
357006,
357007,
357009,
357010,
},
["Summon: Anima Wyrm"] = {
351737,
351739,
},
["Turmgladiator"] = {
351738,
},
["Zauberfolge des ermächtigten Mittlers"] = {
351740,
},
["Cancel Summon: Anima Wyrm"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["[DNT] End Fatescribe Phase"] = {
351745,
},
["[DNT] Reveal Abandon"] = {
351746,
},
["Immer Zeit für ein Teekränzchen"] = {
351747,
353334,
},
["Das Leben ist nur die Vorspeise"] = {
351748,
353365,
},
["Focused Light Beam [DNT]"] = {
351749,
351805,
351806,
351807,
351812,
351813,
351814,
351815,
354241,
},
["Partyaufmerksamkeiten"] = {
351750,
354024,
359040,
401048,
401049,
},
["Fluch des Seelenrückstands"] = {
351753,
},
["Matrixsignal"] = {
351754,
},
["Matrix Beacon (DNT)"] = {
351755,
387759,
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
},
["Tiefenflut"] = {
351759,
},
["Eisumhüllung"] = {
351762,
},
["Phase 01"] = {
351763,
351764,
351765,
},
["[DNT] Dreadlord Change"] = {
351772,
},
["[DNT] Quest Accept Ping Kah-Than"] = {
351777,
},
["[DNT] Ready For Ruins"] = {
351778,
354437,
},
["Peinigende Nova"] = {
351779,
351787,
351794,
},
["[DNT] Dummy Aura"] = {
351780,
395415,
403197,
410782,
431827,
432619,
436281,
450717,
450722,
450723,
450724,
456443,
458323,
459847,
464690,
464891,
464892,
464898,
464900,
464901,
464902,
464913,
1223575,
1223576,
1223577,
1224516,
1228286,
1233100,
1234715,
1235772,
1235773,
1235774,
1235823,
1240294,
1240467,
1240490,
1240491,
1240492,
1250464,
1250465,
1250466,
1253943,
1300972,
},
["[DNT] Cave Found Ping Kah-Than"] = {
351781,
},
["Portal from Korthia Hub to Ve'nari TEMP(DNT)"] = {
351782,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["[DNT] Is Search Complete"] = {
351786,
},
["Transfer Failure (DNT)"] = {
351788,
},
["[DNT] Journal Ping Kah-Than"] = {
351789,
},
["[DNT] Incense Ping Kah-Than"] = {
351790,
},
["[DNT] Ruins Complete Ping Kah-Than"] = {
351791,
},
["Transfersicherheitsprotokoll"] = {
351792,
},
["Credit - Aural Sequencer 1 Placed [DNT]"] = {
351795,
},
["Credit - Aural Sequencer 2 Placed [DNT]"] = {
351796,
},
["Credit - Aural Sequencer 3 Placed [DNT]"] = {
351797,
},
["Feathers Found [DNT]"] = {
351798,
},
["Ping Helya to React (DNT)"] = {
351800,
},
["Maw Power (Give +40 Energy)  [DNT]"] = {
351801,
},
["Übernatürliche Macht"] = {
351809,
},
["Start RTC: Maw Boss Death"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Blockeraura"] = {
351822,
362592,
362595,
362596,
362597,
368394,
375608,
409869,
418063,
418645,
426614,
432368,
451262,
1216154,
1219454,
1234032,
1271846,
1291420,
},
["Boss Dead [DNT]"] = {
351823,
},
["Animahamsterer"] = {
351828,
351829,
351830,
351831,
353225,
353226,
},
["[DNT] Revealed Ping Fatescribe"] = {
351839,
},
["Hidden FX [DNT]"] = {
351846,
353054,
},
["Langschwanzdynaratten"] = {
351847,
},
["Ätherische Verschleierung"] = {
351849,
457022,
},
["Dynarattenkrankheit"] = {
351850,
},
["Ethereal Cloak Button [DNT]"] = {
351851,
},
["Dynarattenexplosion"] = {
351852,
351859,
},
["Hear Plan Credit [DNT]"] = {
351853,
},
["Disguise Obtained Credit [DNT]"] = {
351854,
},
["Cosmetic - Alpha State 0% (while Dead) (MDE)"] = {
351858,
},
["Ausgangsportal des Phylakteriums"] = {
351860,
},
["Nicht bewegen"] = {
351865,
},
["Chaotische Mixturen"] = {
351866,
},
["Welle der Heimsuchung"] = {
351869,
351870,
352271,
354070,
359134,
},
["Schröpfende Stöße"] = {
351871,
382258,
},
["Rachsüchtige Zerstörung"] = {
351875,
352292,
352293,
},
["Korayns Speer"] = {
351878,
},
["Force Cast [DNT]"] = {
351879,
},
["Jump to Caster [DNT]"] = {
351880,
},
["Zorn verfolgen"] = {
351881,
352005,
},
["Temporalrausch"] = {
351896,
403540,
405926,
405941,
405943,
406243,
406284,
406367,
406393,
406396,
406492,
406498,
},
["Stachelhaut"] = {
351897,
},
["Entfernung chaotischer Mixturen"] = {
351898,
},
["Seelenflusshuhn"] = {
351899,
352919,
353996,
},
["Gatamatos beschwören"] = {
351900,
351901,
351906,
},
["Andira beschwören"] = {
351902,
},
["Belohnungen"] = {
351903,
},
["In Scenario (DNT)"] = {
351904,
},
["Enter the Phylactery"] = {
351908,
},
["Seele untersuchen"] = {
351909,
351910,
},
["Würdige Seele"] = {
351911,
},
["Appear (DNT)"] = {
351925,
},
["So'leahs Geheimtechnik"] = {
351926,
351927,
351952,
351953,
368509,
368510,
368512,
368513,
},
["Warm Up Primus Scenario - (STM)"] = {
351929,
},
["[DNT] Periodic Wave Spawn Control Aura"] = {
351930,
},
["Schmerzbringer"] = {
351931,
358270,
},
["Mawsworn Invis (DNT)"] = {
351932,
},
["Interact (Summon Tubbins) [DNT]"] = {
351933,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Tubbins kommt zur Rettung!"] = {
351935,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Schiebepuzzle"] = {
351944,
},
["Clue 1 Credit [DNT]"] = {
351947,
},
["Clue 2 Credit [DNT]"] = {
351949,
},
["Clue 3 Credit [DNT]"] = {
351950,
},
["Clue 4 Credit [DNT]"] = {
351951,
},
["Hochwertiges Ziel"] = {
351956,
},
["Streitkolben aufladen"] = {
351959,
},
["Statischer Streitkolben"] = {
351961,
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Ritual des Hofs der Ernter"] = {
351964,
},
["Jailer Beam (DNT)"] = {
351965,
},
["Unstete Energien"] = {
351966,
351971,
351973,
351974,
353400,
453331,
453332,
453333,
453335,
},
["Schmerzphantom beschwören"] = {
351968,
},
["Schicksal neu ausrichten"] = {
351969,
353428,
357739,
},
["Bloodlet Tracker - Girs"] = {
351970,
},
["Blut des Rudels"] = {
351977,
},
["Bloodlet Tracker - Frekki"] = {
351980,
},
["Bloodlet Tracker - Hrodvetni"] = {
351981,
},
["Bloodlet Tracker - Vargir"] = {
351982,
},
["Bloodlet Tracker - Vanargun"] = {
351983,
},
["Betrügerische Legitimation"] = {
351986,
351987,
},
["Ankerschuss"] = {
351995,
352345,
},
["Tee servieren"] = {
351996,
},
["Theotars Aszendenztee"] = {
351997,
},
["Medaillon des Zorns"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Überreste A beschwören"] = {
352006,
352007,
352008,
},
["Überreste B beschwören"] = {
352009,
352010,
},
["Überreste C beschwören"] = {
352011,
},
["Überreste D beschwören"] = {
352012,
},
["Gepeinigt"] = {
352014,
1250739,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Seelenpeiniger"] = {
352016,
352037,
352074,
354165,
354166,
},
["Energiekern A aktivieren"] = {
352017,
},
["Lavabeschwörung"] = {
352018,
},
["Sprung zum Sockel endet"] = {
352024,
},
["Unnatürliche Magie"] = {
352027,
352033,
363239,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Nekrotische Woge"] = {
352051,
362778,
394698,
},
["Stachelige Bälle"] = {
352052,
358989,
359400,
359495,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Überwachungsprotokoll"] = {
352054,
354245,
355165,
393816,
},
["Xandria landet"] = {
352056,
},
["Push Cash"] = {
352058,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Soldaten anspornen"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Webstuhl der Schicksale"] = {
352075,
352088,
352232,
352235,
352236,
352237,
352243,
352244,
352762,
352765,
352991,
353006,
353007,
353015,
353499,
353549,
353576,
353583,
353600,
356513,
356514,
359356,
},
["Aufzug nach oben"] = {
352076,
354967,
356555,
473581,
},
["[DNT] In Combat Ping"] = {
352077,
},
["[DNT] Out of Combat Ping"] = {
352079,
},
["[DNT] Cower Trigger"] = {
352080,
},
["Brauchbare Legitimation"] = {
352081,
352091,
},
["Zuckende Pusteln"] = {
352086,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["Marsch der Verlassenen"] = {
352090,
352092,
352094,
352096,
352899,
352900,
352901,
359354,
},
["Geschwader der Kyrianer"] = {
352093,
352111,
},
["Ermächtigung von Torghast"] = {
352101,
},
["Segen der Ahnen"] = {
352105,
352106,
352107,
},
["Zähflüssige Spur"] = {
352108,
352427,
},
["Wogende Manöver"] = {
352109,
352561,
352562,
},
["Kevins Schlammling"] = {
352110,
352500,
358127,
},
["Massenrückholung"] = {
352112,
},
["Von der Qual befreit"] = {
352113,
352114,
},
["Fadenscheinige Verkleidung"] = {
352115,
},
["Ermächtigte Beharrlichkeit"] = {
352118,
352577,
352594,
},
["[DNT] Ground Visuals"] = {
352119,
},
["[DNT] Merchant Trade Area Visuals"] = {
352120,
},
["[DNT] Prepurchase Glow"] = {
352121,
},
["[DNT] Player Trade EAB"] = {
352122,
},
["Handwerkswaren"] = {
352123,
},
["Glanzloser Opal"] = {
352125,
},
["Fadenscheiniger Stoff"] = {
352127,
},
["Altbackenes Brot"] = {
352128,
1280854,
},
["Billige Gewürze"] = {
352129,
},
["Beschädigtes Fläschchen"] = {
352130,
},
["Gesprungener Kriegshammer"] = {
352131,
},
["Abgenutztes Tagebuch"] = {
352132,
},
["Gewöhnliche Trommel"] = {
352133,
},
["Staubiger Schädel"] = {
352134,
},
["Bansheeschrei"] = {
352141,
352142,
352143,
352144,
352147,
355935,
357330,
358023,
358026,
},
["Luft ausstoßen"] = {
352157,
352982,
},
["Flug in den Schattenlanden"] = {
352177,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Flammengeschmiedeter Kern"] = {
352181,
},
["Spektrometer des Seelenglanzes"] = {
352186,
352938,
352939,
352940,
358379,
},
["Reaktives Umrüsten"] = {
352187,
352789,
352790,
352791,
352792,
},
["Auslaufender Animabeschleuniger"] = {
352188,
353248,
353349,
360277,
},
["Im Phylakterium"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Seelenfragment sammeln"] = {
352196,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Vollgestopfte Tasche"] = {
352201,
359108,
1244017,
},
["Cancel Carrying Venari Bag (DNT)"] = {
352202,
},
["Asked Ve'nari About Bag (DNT)"] = {
352203,
},
["Quest Launch - Overhearing Here [DNT]"] = {
352204,
},
["Mal'Ganis' Enthüllung"] = {
352207,
},
["Got Newly Forged Horn (DNT)"] = {
352210,
},
["Grässliche Mischung"] = {
352214,
352216,
352220,
352238,
352257,
352258,
352269,
355155,
},
["Schreie der Gequälten"] = {
352215,
358327,
},
["[DNT] Spirit Transform"] = {
352217,
352218,
352219,
352221,
352222,
358869,
358870,
},
["Gequältes Stampfen"] = {
352223,
358328,
},
["Primusszenario verlassen"] = {
352224,
},
["Wächterhaltung"] = {
352226,
},
["The Nathrezim - OnAbandon"] = {
352227,
},
["Teeschubkarre"] = {
352228,
352294,
},
["Instabile Verdammnis"] = {
352229,
352234,
363249,
},
["Animawyrm"] = {
352245,
352246,
361261,
362921,
362922,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Mal'Ganis' Niederlage"] = {
352253,
354213,
354221,
},
["Beschwören: Marileth"] = {
352254,
352255,
},
["Select Conversation [DNT]"] = {
352256,
369108,
},
["Ritual des Schmerzes"] = {
352259,
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
},
["Expressheilung"] = {
352270,
352273,
},
["Expresszustellung"] = {
352274,
},
["Die Steinlegion"] = {
352275,
},
["Move to Front of Primus (DNT)"] = {
352277,
},
["Starken Herzens"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Starken Geistes"] = {
352282,
},
["Gubbins' Kampfsonnenschirm"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Choofas Ruf"] = {
352289,
},
["Geschmacksprobe"] = {
352295,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Temels Mission"] = {
352299,
},
["Gormblutgift"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Hand von Bahmethra"] = {
352309,
},
["Kettenglieder von Bahmeht"] = {
352310,
},
["Animazapfen"] = {
352315,
},
["Gezeichnete Seele"] = {
352316,
365445,
},
["Credit - Ve'nari Consulted About Maw [DNT]"] = {
352324,
},
["Ve'nari Consulted Conversation [DNT]"] = {
352326,
},
["Flammen der Seelenschmiede"] = {
352327,
352331,
},
["[DNT] Learn Bananas"] = {
352329,
},
["Unterjocht!"] = {
352335,
},
["TALK TO sTONEWRIGHT cREDITt [DNT]"] = {
352339,
},
["Tapferkeitsblitz"] = {
352347,
},
["Offensive der Verdammten"] = {
352348,
},
["Hexhalma"] = {
352351,
},
["Ping Ve'nari Debug (DNT)"] = {
352352,
},
["[DNT] Incoming Appearance"] = {
352353,
},
["Unvergänglicher Zorn"] = {
352355,
354848,
},
["Missile: Ground [DNT]"] = {
352359,
},
["Seelenschmiedenpräsenz"] = {
352360,
},
["Kaltherzpräsenz"] = {
352364,
},
["Regenerative Steinhaut"] = {
352365,
352802,
},
["Geschickte Schritte"] = {
352366,
354050,
354051,
354052,
},
["Phasenverschobene Gestalt"] = {
352367,
},
["Überrest vergessener Qualen"] = {
352368,
352571,
352573,
352575,
352576,
352578,
352579,
},
["Pfad zum Schildschlüssel"] = {
352369,
352412,
},
["Pfad des Schildschlüssels"] = {
352370,
},
["Tödlicher Fehler"] = {
352373,
354053,
354054,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Mort'regarpräsenz"] = {
352377,
},
["Überrest: Macht der Oberen Ebenen"] = {
352382,
352384,
352473,
353651,
353653,
353654,
353655,
353657,
},
["Energiekern aktivieren"] = {
352383,
},
["Energetisierendes Band"] = {
352385,
},
["Strahlende Energie"] = {
352386,
352394,
},
["Überrest: Mort'regars Echos"] = {
352387,
352389,
352491,
353668,
353671,
353672,
353673,
353674,
},
["Griff des Folterers"] = {
352388,
352425,
},
["Rissschläge"] = {
352390,
352393,
355331,
},
["Aufsichtsbeamte versammeln"] = {
352391,
},
["Überrest: Seelenschmiedehitze"] = {
352392,
352397,
352398,
353676,
353678,
353679,
353680,
353681,
358892,
},
["Modifizierter Greifhaken"] = {
352396,
352401,
352413,
406255,
441731,
1243006,
},
["Copy"] = {
352399,
},
["Clone Me!"] = {
352402,
},
["Sündige Bewahrung"] = {
352405,
352882,
},
["Einschüchterungstaktiken"] = {
352415,
353210,
353211,
},
["Al'dalils Sprungangriff"] = {
352416,
},
["Schlachtfeldpräsenz"] = {
352417,
352858,
},
["[DNT] Portal Visual"] = {
352418,
356525,
358479,
358685,
427697,
446560,
451020,
1226766,
1269294,
1318521,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Winziger Eilementar in einem Umschlag"] = {
352429,
352436,
352452,
352540,
},
["Blocker: Already Poisoned [DNT]"] = {
352434,
},
["Maldraxxischer Wurf"] = {
352438,
357780,
},
["Rudiment der Ursprünge"] = {
352439,
352443,
352444,
352445,
},
["Lässiger Wurf"] = {
352440,
},
["Beinspalter der Wilden Jagd"] = {
352441,
},
["Gräberblumenkrone"] = {
352442,
},
["Zähflüssiger Überzug"] = {
352448,
352451,
},
["Missile: Random [DNT]"] = {
352454,
363011,
363896,
},
["Grieving Visuals (DNT)"] = {
352455,
},
["Überraschungsparty!"] = {
352456,
},
["Cancel Grieving (DNT)"] = {
352457,
},
["Credit - Tears of the Damned Collected  [DNT]"] = {
352458,
},
["Done: Ping Temel [DNT]"] = {
352459,
},
["Mondbeeres persönliches Willkommensgeschenk"] = {
352460,
352642,
},
["Mondbeeres Willkommensgeschenk"] = {
352461,
352640,
354711,
},
["On Upper Ramparts [DNT]"] = {
352462,
},
["[DNT] Death Plane Suicide"] = {
352464,
352466,
352467,
353943,
363081,
369263,
395208,
409996,
451729,
451753,
1222808,
},
["[DNT] Heart of the Tarragrue"] = {
352468,
},
["[DNT] Cosmetic Kyrian Flying Faked Attack"] = {
352487,
},
["[DNT] Ping Defender"] = {
352488,
},
["[DNT] Cosmetic Stoneborn Flying Faked Attack"] = {
352490,
},
["Altar Activate [DNT]"] = {
352499,
352525,
},
["Ermutigung der Überlebenden"] = {
352502,
352857,
352861,
},
["Verbundene Herzen"] = {
352503,
352871,
352881,
},
["Lead Ritual Wagon [dnt]"] = {
352505,
355221,
},
["Leading wagon [dnt]"] = {
352507,
},
["[DNT] Cosmetic Abomination Faked Attack"] = {
352509,
},
["Winter Queen's Blessing - Summon Creature"] = {
352510,
},
["Kevins Zorn"] = {
352520,
352528,
352533,
352534,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
},
["Kevins Hilfe"] = {
352536,
},
["[DNT] Ire Visual"] = {
352537,
},
["Second Anima Trail (DNT)"] = {
352539,
},
["Stinki großziehen"] = {
352541,
},
["Voll ausgewachsen"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Summon: Stinky [DNT]"] = {
352545,
352711,
},
["Gegner erschaffen"] = {
352557,
},
["Stilvolles i-Tüpfelchen"] = {
352565,
},
["[DNT] Summon Bell Loc D"] = {
352566,
},
["[DNT] Summon Bell Loc E"] = {
352567,
},
["[DNT] Summon Bell Loc D - Delay"] = {
352568,
},
["[DNT] Summon Bell Loc E - Delay"] = {
352569,
},
["Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
352570,
360001,
389756,
431183,
},
["Vorwärtsstürmen"] = {
352581,
},
["Tal-Galan beschwören"] = {
352582,
},
["Niyas Stab"] = {
352583,
},
["Ritualvorräte"] = {
352585,
352586,
354826,
355195,
},
["Kah-Rev beschwören"] = {
352587,
},
["Ewiger Ruin"] = {
352588,
},
["Schildwachenbombardement"] = {
352592,
352593,
},
["Ermächtigtes Toben"] = {
352595,
352596,
},
["Tal-Yor beschwören"] = {
352597,
352598,
},
["Tal-Rahl beschwören"] = {
352599,
352600,
},
["Unerklärliche Macht"] = {
352601,
352602,
352603,
352604,
352605,
352606,
},
["Vashjs Enthüllungsszene"] = {
352608,
},
["Zeit zum Feiern"] = {
352609,
352618,
},
["Bezaubernd"] = {
352610,
352619,
370425,
},
["Perfekte Sicht"] = {
352612,
},
["Immer im Rampenlicht"] = {
352613,
352620,
},
["Bebrillt"] = {
352614,
352621,
},
["Lässig aussehen"] = {
352615,
352622,
},
["Etwas leichte Lektüre"] = {
352616,
352623,
},
["Trendsetter"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Leichen fressen"] = {
352627,
},
["Aufgefressen"] = {
352628,
406991,
1271301,
},
["Kill Credit: Eat Corpse [DNT]"] = {
352629,
},
["Gorm Chains [DNT]"] = {
352630,
},
["Qualgeschoss"] = {
352632,
353045,
},
["Qualgeschoss A"] = {
352633,
352637,
},
["Qualgeschoss B"] = {
352634,
352638,
},
["Qualgeschoss C"] = {
352635,
352639,
},
["Qualgeschoss D"] = {
352636,
352641,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Unterstützen"] = {
352645,
352646,
467002,
1227813,
1232135,
},
["Bei Ritual helfen"] = {
352647,
},
["Trigger Tyrande Combat"] = {
352648,
},
["Herzsucher der Waldläuferin"] = {
352649,
352650,
352651,
352652,
352663,
443993,
444001,
444131,
},
["Torment Shackle Cosmetic"] = {
352654,
352656,
352657,
},
["Qualfesseln"] = {
352658,
},
["Cosmetic Pursuit Beam"] = {
352659,
},
["Spähdrohne erschaffen"] = {
352660,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Vashjs Enthüllungsszene abgeschlossen"] = {
352662,
},
["Spähdrohnenfeuer"] = {
352664,
352665,
365305,
365307,
},
["Sicht der Ernter"] = {
352669,
},
["Collect Sigil Credit [DNT]"] = {
352670,
},
["Cover Spell (DNT)"] = {
352673,
1290608,
},
["Ping Rescuees (DNT)"] = {
352675,
},
["Blubbi großziehen"] = {
352679,
},
["Wurzi großziehen"] = {
352680,
},
["Kriechi großziehen"] = {
352681,
},
["Glibbri großziehen"] = {
352682,
},
["Schatti großziehen"] = {
352683,
},
["Gezogen"] = {
352684,
353255,
},
["Summon: Shadow [DNT]"] = {
352685,
352706,
},
["Summon: Goo Goo [DNT]"] = {
352686,
352707,
},
["Summon: Roots [DNT]"] = {
352687,
352708,
},
["Summon: Creep [DNT]"] = {
352688,
352709,
},
["Summon: Bubbles [DNT]"] = {
352689,
352710,
},
["Ping Guardians (DNT)"] = {
352693,
},
["Runenklinge laden"] = {
352696,
},
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Betriebsunfallprävention"] = {
352703,
352754,
},
["Beiläufige Umleitung"] = {
352705,
},
["Air Battle [DNT]"] = {
352721,
358743,
358756,
375228,
},
["Area Trigger: Circle Ground [DNT]"] = {
352722,
376695,
400058,
400060,
403258,
406338,
406350,
406383,
406384,
},
["Turn in Gorm [DNT]"] = {
352723,
},
["Dark Ascended Conversation"] = {
352726,
},
["Bubbles [DNT]"] = {
352727,
},
["Soul Devourer Conversation [DNT]"] = {
352730,
},
["Dreadbark Elder Conversation [DNT]"] = {
352731,
},
["Intercessor Conversation [DNT]"] = {
352732,
},
["Malleus Conversation [DNT]"] = {
352733,
},
["Deadsoul Mass Conversation [DNT]"] = {
352735,
},
["Ectoplasmic Devourer Conversation [DNT]"] = {
352736,
},
["Open Vault (DNT)"] = {
352739,
},
["Unvergänglicher Schattenhund"] = {
352742,
},
["Belebte Finger beschwören"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Helfende Hände"] = {
352760,
352761,
1255591,
},
["Grobe Hände"] = {
352766,
},
["Explodierende Glut"] = {
352768,
},
["Rächer"] = {
352771,
352783,
362629,
363183,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Wachträume"] = {
352779,
353477,
358122,
378935,
378959,
},
["Verwegene Träume"] = {
352782,
353472,
},
["Traumerforscher"] = {
352786,
353353,
353354,
},
["Unausgewogener Rissstein"] = {
352788,
352795,
352915,
353628,
354799,
},
["Glutdreschen"] = {
352793,
},
["Besänftigt"] = {
352794,
361217,
456858,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Riss verlassen"] = {
352798,
355691,
},
["Gesammelt"] = {
352799,
422938,
},
["Hinterhalt der Vorkai"] = {
352800,
353077,
353138,
353733,
353773,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Strategem der Wilden Jagd"] = {
352805,
353254,
353286,
353793,
},
["Jagdeuphorie"] = {
352806,
353203,
},
["Animafokus"] = {
352807,
},
["Die Zeit ist abgelaufen"] = {
352808,
},
["Brüderliche Blutsbande"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["[DNT] Grant Keystone"] = {
352816,
},
["Mondbeeres Trick: Schrumpfen"] = {
352817,
},
["Mondbeeres Trick: Vergrößern"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Tal-Galans Teleport"] = {
352822,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["Kugel der Überprüfung"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Schleiergefangen"] = {
352829,
},
["Knöpfchen tragen"] = {
352832,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Seele einkerkern"] = {
352838,
358227,
},
["Vorsichtig hochheben"] = {
352839,
},
["Heranreifender Schemen"] = {
352841,
},
["Seelen einkerkern"] = {
352847,
352850,
},
["Ertränkender Stoß"] = {
352849,
},
["Moriaz die Rote"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["Wiedervereint"] = {
352859,
},
["Knöpfchen"] = {
352860,
},
["Beute des entfesselten Rivalen"] = {
352862,
355026,
355033,
355036,
355040,
},
["Beute des entfesselten Kämpfers"] = {
352863,
355028,
355034,
355037,
355042,
},
["Beute des entfesselten Herausforderers"] = {
352866,
355025,
355031,
355035,
355038,
},
["Beute des entfesselten Gladiators"] = {
352867,
},
["Übergroßes Zubeißen"] = {
352868,
},
["Beute des entfesselten Duellanten"] = {
352869,
},
["Schlammlingkleidung"] = {
352870,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Sanftmütig"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["Stock 2"] = {
352895,
},
["Stock 3"] = {
352896,
},
["Stock 4"] = {
352897,
},
["Stock 5"] = {
352898,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["[DNT] Maw Fire Instakill"] = {
352922,
},
["Himmelshauthornschreiter"] = {
352926,
},
["Magma sammeln"] = {
352934,
352935,
352945,
},
["Unbeirrt"] = {
352937,
352941,
352942,
352943,
352944,
355332,
},
["Selbstwiederherstellung"] = {
352946,
352947,
352948,
},
["Gute Reflexe"] = {
352949,
354590,
},
["Klingendrahtfalle"] = {
352953,
},
["Animaabgestimmt"] = {
352959,
352960,
},
["Elitetöter"] = {
352961,
352963,
352964,
},
["Schicksalsmanipulation"] = {
352966,
352967,
352968,
356164,
},
["Animaplünderer"] = {
352972,
355374,
355375,
355626,
},
["Punkteheld"] = {
352973,
},
["Ermächtigte Nova"] = {
352975,
358000,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Durch die Elemente ermächtigt"] = {
352985,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Mondbeeres Schatten"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Kraftvoller Mechanismus"] = {
353016,
353017,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Summon Hostile"] = {
353031,
},
["Gelehrten Roh-Suir beschwören"] = {
353034,
},
["Seelenfresser des entfesselten Gladiators"] = {
353036,
},
["Kosmischer Sternenregen"] = {
353038,
353062,
360890,
360892,
360893,
360894,
360896,
},
["Torment Missile Garrosh"] = {
353046,
},
["Torment Missile B"] = {
353047,
},
["Torment Missile C"] = {
353048,
},
["Torment Missile D"] = {
353049,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Maintain Summon: Scholar Roh-Suir"] = {
353057,
},
["Klaustrophobisch"] = {
353059,
353060,
363708,
},
["Klaustrophobie"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Klingenfalle"] = {
353067,
353068,
},
["Die Ängstlichen jagen"] = {
353070,
},
["Cosmic Starfall"] = {
353074,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Ausgerüstet - Machtgewinn"] = {
353089,
},
["Knopf bereit"] = {
353095,
353558,
},
["Hebel bereit"] = {
353096,
353559,
},
["Kopfnuss bereit"] = {
353097,
353560,
},
["Benebelnder Schlag"] = {
353100,
413538,
416809,
},
["Devotion Aura"] = {
353101,
},
["Aktentaschenhieb"] = {
353104,
},
["Wachsamer Blick"] = {
353108,
353270,
353441,
1254622,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Natur bewahren"] = {
353114,
362486,
},
["Lebendige Flut"] = {
353115,
},
["Verstärkende Formel"] = {
353118,
},
["Thanatophobie"] = {
353119,
353121,
355712,
355714,
},
["Abgestumpft"] = {
353120,
},
["Finsterstes Schicksal"] = {
353122,
353123,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Arkanosphäre"] = {
353128,
353129,
353132,
361382,
361383,
361384,
397622,
397623,
397624,
397689,
397690,
397693,
397694,
397697,
397698,
},
["Fesselnder Energiestoß"] = {
353133,
},
["Gefangenen retten"] = {
353135,
},
["Restraining Blast"] = {
353136,
},
["Summon Defiance Acolyte"] = {
353137,
},
["Verzweifelter Angriff"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Ladendieb"] = {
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
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Neuausrichtung im Uhrzeigersinn"] = {
353149,
358123,
},
["Neuausrichtung gegen den Uhrzeigersinn"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["Schicksalsfragment"] = {
353160,
353162,
353179,
353182,
353507,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["Rufer"] = {
353167,
462075,
},
["Jagd mit Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Stygischer Nebel"] = {
353174,
353175,
353183,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Friedenswirker"] = {
353181,
353313,
353319,
353331,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Seuchi befehligen"] = {
353186,
},
["Seuchi als Diener"] = {
353187,
},
["Leitstab einstimmen"] = {
353188,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Improvisiertes Schicksal"] = {
353193,
353194,
353195,
},
["Fessel des Kriegstreibers oben rechts"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Ablenkende Illusion"] = {
353201,
},
["Minimon"] = {
353204,
353206,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["Wahrer Schlundgänger"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Relocate"] = {
353219,
},
["Trommelrhythmus"] = {
353221,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Feenbombardement"] = {
353228,
},
["Energieerfüllter Ätherwyrm"] = {
353230,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["Machtentladung"] = {
353245,
353252,
353256,
353291,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Daschlas mächtiger Amboss"] = {
353253,
355854,
},
["Aquilon kontrollieren"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Feld genehmigter Kommunikation"] = {
353262,
353340,
},
["Gleitscheibe des Kartellmeisters"] = {
353263,
},
["Gleitscheibe des Treuhänders Xy"] = {
353264,
},
["Vandals Gleitscheibe"] = {
353265,
},
["Tee des Wahnsinnigen Herzogs"] = {
353266,
354016,
354017,
354018,
},
["Bücherfalle!"] = {
353267,
353268,
353320,
353471,
},
["Genehmigte Kommunikation"] = {
353269,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Tal-Galans Prüfung"] = {
353274,
353275,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
["[DNT] RTC Bastion"] = {
353277,
},
["Teleportzentrum"] = {
353278,
},
["Animazerstreuung"] = {
353281,
},
["Segen der Nekrolords"] = {
353287,
},
["Läuternder Ausbruch"] = {
353312,
1253638,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Scharfäugig"] = {
353321,
353322,
353323,
353376,
353377,
353399,
353482,
353483,
353484,
353485,
353486,
353488,
353497,
353522,
353524,
353533,
353537,
353538,
355075,
355078,
355083,
355084,
355086,
355088,
355091,
355092,
355093,
},
["Schnecken zerstampfen"] = {
353324,
353326,
},
["Seelenruin"] = {
353328,
},
["Mondbeeres Trick: Schnecke"] = {
353333,
},
["Tooltip"] = {
353335,
353337,
353338,
353339,
353341,
353344,
353345,
353346,
353347,
353356,
353357,
353358,
362231,
362233,
362234,
362235,
440513,
},
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Trap rp [KRB]"] = {
353351,
},
["Verstärkungstore"] = {
353355,
},
["Arkantraum"] = {
353360,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Quest abgeschlossen: Peiniger"] = {
353372,
},
["Schlitzohr"] = {
353373,
353374,
353450,
},
["Animaextrapolation"] = {
353378,
},
["Machtausstrahlung"] = {
353379,
353382,
353383,
353384,
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Dunkler Einschlag"] = {
353386,
},
["Stulpe entfernen"] = {
353387,
},
["Schicksalsbrutanomalie"] = {
353388,
353512,
},
["Joch entfernen"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Schuss des Auges des Kerkermeisters"] = {
353394,
353395,
},
["Schussrückstand"] = {
353396,
353397,
353403,
353404,
},
["Anomale Explosion"] = {
353398,
},
["Kanalisierung des Auges des Kerkermeisters"] = {
353401,
},
["Summon Interactable Aquilon"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Verhörmethoden"] = {
353411,
355145,
},
["Boss Summon"] = {
353412,
},
["Aufgerissene Trümmer"] = {
353413,
},
["Elan"] = {
353421,
1222832,
1222836,
},
["Sicherheitsvorkehrung"] = {
353424,
},
["Bürde der Bestimmung"] = {
353431,
353432,
353433,
353434,
353516,
353927,
353928,
354889,
356733,
356734,
},
["Überwältigende Bürde"] = {
353435,
353436,
},
["Zeitloser mechanischer Drachling"] = {
353442,
},
["Brennende Entweihung"] = {
353443,
353444,
},
["Raserei der Monstrosität"] = {
353447,
353546,
364754,
},
["Kupferrückenätherwyrm"] = {
353451,
},
["Cancel Auras By Label (DNT)"] = {
353454,
353494,
354525,
354563,
354567,
357468,
},
["Ermächtigten schlundgebundenen Fessler verwandeln"] = {
353455,
},
["Rubinklunkerwurm"] = {
353456,
},
["Türkisklunkerwurm"] = {
353457,
},
["Topasklunkerwurm"] = {
353458,
},
["[DNT] Uther Corrupted"] = {
353459,
},
["Gurgl"] = {
353460,
},
["Cancel Convo (DNT)"] = {
353461,
354509,
354523,
371262,
397506,
410370,
438648,
438649,
438650,
438652,
},
["Ermächtigten schlundgebundenen Seelenwächter verwandeln - Abbrechen"] = {
353462,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Überlastet"] = {
353464,
1243947,
},
["Animastromteleporterverbindung"] = {
353465,
},
["Sadistisches Ergötzen"] = {
353466,
357588,
358095,
359168,
},
["Säurefalle"] = {
353467,
1265551,
},
["Büchersäurefalle!"] = {
353469,
353470,
},
["Template [DNT]"] = {
353473,
390484,
},
["[DNT] Ping Dests"] = {
353476,
},
["Blocker Aura: No Hint Conversation [DNT]"] = {
353478,
},
["Novabrand"] = {
353481,
},
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Verbotener nekromantischer Foliant"] = {
353492,
356351,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Jagd mit Huln abbrechen"] = {
353500,
},
["Cosmetic Maw Missile"] = {
353505,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Thiernax' Rettungsmission"] = {
353521,
},
["Druidengeister abliefern"] = {
353523,
},
["Gizmo"] = {
353525,
386356,
},
["Seltenheit"] = {
353528,
},
["Futter"] = {
353529,
},
["Bringt mir einen Eisengolem"] = {
353534,
356422,
356426,
356430,
},
["Fail Conversation Trigger"] = {
353536,
353539,
353563,
353564,
353565,
},
["Geist retten"] = {
353543,
},
["Transport nach Korthia"] = {
353544,
},
["Geschlüpft"] = {
353550,
372488,
1302252,
},
["Trotztyrannen beschwören"] = {
353551,
353552,
353626,
},
["Mit Trotz erfüllen"] = {
353554,
353562,
},
["Nachteil"] = {
353567,
},
["Invasiver Brummer"] = {
353569,
},
["Unvergänglichkeitsstachel"] = {
353570,
},
["NAME"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Beschützer der Verlorenen"] = {
353575,
},
["Summon: Cat [DNT]"] = {
353579,
},
["Summon: Corgi [DNT]"] = {
353580,
},
["Summon: Frog [DNT]"] = {
353581,
},
["Panikportal"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Hook Swipe (Ride Vehicle)"] = {
353593,
},
["Zu Thiernax schicken"] = {
353597,
},
["Ping Druid Spirits (Despawn) [DNT]"] = {
353598,
},
["Cancel Ethereal Cloak (DNT)"] = {
353599,
},
["Prüfung des Wahrsagers"] = {
353603,
353604,
353605,
},
["Das Auge blenden"] = {
353606,
},
["Cleanup Spawns [DNT]"] = {
353612,
},
["Q03 - Quest Complete [DNT]"] = {
353613,
},
["Guard Stand 2/Ready 2HL"] = {
353615,
},
["Surging Orb 1"] = {
353616,
},
["Kugel zerstören"] = {
353619,
},
["Insektenplage"] = {
353621,
353633,
},
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Queue Jump"] = {
353634,
},
["Portal Test (DNT)"] = {
353637,
},
["Packender Panzerhandschuh"] = {
353638,
},
["Eisengriff"] = {
353639,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Kräftigendes Feld"] = {
353642,
354175,
},
["Goldauge"] = {
353644,
},
["Mampfi"] = {
353645,
},
["Kollabierender Stern, Rückstoßeffekt"] = {
353647,
},
["Auge der Allsicht"] = {
353648,
},
["Auge der Auslöschung"] = {
353649,
},
["Vergoldeter Dunkelritter"] = {
353656,
},
["Schlundgebundener Diener"] = {
353658,
},
["Mord'al Abendstern"] = {
353659,
},
["Rook"] = {
353661,
},
["Korthianisches Exemplar"] = {
353663,
},
["Moosrückengromit"] = {
353664,
},
["Domestizierter Aunian"] = {
353665,
},
["Knirschzahn"] = {
353666,
},
["Treibender Blitz"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Umschmieden"] = {
353683,
474698,
},
["Playtesting"] = {
353684,
354763,
354771,
365113,
367370,
367371,
381494,
381495,
381502,
381503,
381504,
},
["Instabiler Zuwachs"] = {
353685,
353693,
353696,
354966,
},
["Wetterveränderung des ermächtigten Mittlers"] = {
353689,
356452,
},
["Studieren"] = {
353692,
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392063,
392118,
392779,
392780,
392781,
392782,
392783,
392784,
392785,
392786,
392787,
392788,
392789,
392923,
393123,
393124,
393125,
393126,
393127,
393128,
393129,
393130,
393131,
393132,
393133,
393134,
393135,
393136,
393137,
393138,
393139,
393140,
393141,
393142,
393144,
393145,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409538,
409540,
409544,
409545,
409547,
409549,
409550,
409551,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
453883,
454023,
454355,
454358,
454451,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1258394,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
1294335,
1294802,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294816,
1294818,
1294819,
1309200,
1309202,
},
["Worthy Check [DNT]"] = {
353698,
},
["Throw Ingredient (DNT)"] = {
353700,
1221262,
1253292,
},
["Machtüberschreiben/Maximum"] = {
353702,
353776,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["Ungehobelt"] = {
353706,
383765,
},
["[DNT] Leap"] = {
353707,
413611,
413644,
447281,
455267,
},
["Hunting Mawsworn: Spawn Attackers [DNT]"] = {
353712,
},
["Von Dromanin Aliothe gejagt"] = {
353717,
},
["Blutige Extraktion"] = {
353721,
353727,
353728,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
},
["Verdammnispeitsche"] = {
353724,
},
["Verdammnisleitung beschwören"] = {
353730,
353751,
},
["Verstärkt: Verdammnisleitungen"] = {
353736,
353757,
363207,
},
["Animaschatz aufspüren"] = {
353737,
},
["Gepeinigte Schreie"] = {
353741,
353752,
353754,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Kael'thas & Vashj Banter 001"] = {
353766,
353789,
},
["Kael'thas & Vashj Banter 002"] = {
353767,
},
["Kael'thas & Vashj Banter 003"] = {
353768,
353804,
},
["Kael'thas & Vashj Banter 004"] = {
353771,
},
["[DNT] Conduit Cleanup"] = {
353774,
},
["[DNT] Kill Credit: Place Soul Shard"] = {
353775,
},
["Energetisierendes Abbild"] = {
353784,
353785,
},
["Cancel Carrying Ilskahorn (DNT)"] = {
353790,
},
["Guard Stand 3/Ready 2HL"] = {
353792,
},
["Zenturionenteile"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["Choofas Spritztour"] = {
353796,
},
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Staff Visual"] = {
353805,
1288883,
},
["Summon Choofa [DNT]"] = {
353806,
},
["Summon Awool [DNT]"] = {
353809,
},
["Summon Slanknen [DNT]"] = {
353810,
},
["Summon Rury  [DNT]"] = {
353811,
},
["Sleeping [DNT]"] = {
353814,
},
["Schwarzer Drachenfalke"] = {
353815,
},
["Jetzt aber schnell!"] = {
353817,
},
["Cancel Disguise Aura"] = {
353818,
},
["Endgültiges Urteil"] = {
353822,
353823,
364748,
},
["Getränk tragen"] = {
353826,
},
["[DNT] Lockout Aura"] = {
353827,
356327,
368816,
369882,
430954,
},
["Helyas Nachricht"] = {
353828,
},
["Deliver Helya's Message Button [DNT]"] = {
353829,
},
["Credit - Helya's Message Delivered [DNT]"] = {
353830,
},
["Cancel Helya Message Button (DNT)"] = {
353831,
},
["Hyperlichtblitz"] = {
353836,
354297,
356303,
357196,
361027,
366182,
366706,
},
["[DNT] Eligible Aura"] = {
353837,
},
["[DNT] Cancel Entered Room"] = {
353839,
},
["Slanknens salziger Schauer"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Grenze des Kampfbereichs"] = {
353847,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Irrwische der Erinnerung"] = {
353852,
},
["Verstärkt: Reflektierend"] = {
353853,
353861,
353869,
363225,
363709,
},
["Ein winziger Winterstab"] = {
353855,
},
["Ardenwildling"] = {
353856,
},
["Herbstwildling"] = {
353857,
},
["Winterwildling"] = {
353858,
},
["Sommerwildling"] = {
353859,
},
["Frühjahrswildling"] = {
353860,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Cosmetic Broker Teleport [DNT]"] = {
353865,
},
["Obsidiangrabschwinge"] = {
353866,
},
["Grabschwinge von Sündensturz"] = {
353872,
},
["Bleiche Grabschwinge"] = {
353873,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Elysischer Aquilon"] = {
353875,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Aquilon der Verschmähten"] = {
353877,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
},
["Aquilon des Aszendenten"] = {
353880,
},
["Rasende Übertragung"] = {
353882,
364755,
},
["Maldraxxische Leichenfliege"] = {
353883,
},
["Majestätische Leichenfliege"] = {
353884,
},
["Schlachtfeldschwärmer"] = {
353885,
},
["Nal'ragas Chase 01"] = {
353888,
353889,
},
["Nal'ragas Chase 02"] = {
353890,
353891,
},
["Nal'ragas Chase 03"] = {
353892,
353895,
},
["Awool: Area Trigger [DNT]"] = {
353894,
},
["Awools verjüngende Winde"] = {
353896,
353900,
353953,
},
["Awool: Fly [DNT]"] = {
353897,
},
["Awool: Jump Charge [DNT]"] = {
353898,
},
["Ensemble: Kluft des reinen Geistes"] = {
353899,
},
["Ensemble: Kluft des Zwielichtshains"] = {
353901,
},
["Ensemble: Kluft des herbstlichen Versprechens"] = {
353902,
},
["Ensemble: Kluft der Azurdämmerung"] = {
353903,
},
["Verdammniswandlertrophäensockel"] = {
353904,
},
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Ensemble: Gewänder von Marileths Helfer"] = {
353907,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Ensemble: Gewänder des Totenbeschwörerinitianden"] = {
353909,
},
["Ensemble: Gewänder des Fronttotenbeschwörers"] = {
353910,
},
["Rurys schläfriger Tobsuchtsanfall"] = {
353911,
353919,
},
["Ensemble: Gewänder des abtrünnigen Totenbeschwörers"] = {
353912,
},
["Ensemble: Höfisches Erntergewand"] = {
353914,
},
["Ensemble: Gewänder des Hofinquisitors"] = {
353915,
},
["Ensemble: Gewand der sündhaften Venthyr"] = {
353916,
},
["Ensemble: Gewänder des sündhaften Inquisitors"] = {
353917,
},
["Ensemble: Renathals Schlachtfeldgewand"] = {
353918,
},
["Ensemble: Renathals Feldinquisitorgewänder"] = {
353920,
},
["Ensemble: Strahlendes Hofgewand"] = {
353921,
},
["Ensemble: Gewänder des erlösten Inquisitors"] = {
353922,
},
["Ensemble: Ornat des aufstrebenden Aspiranten"] = {
353923,
},
["Ensemble: Ornat des ergebenen Aspiranten"] = {
353924,
},
["Ensemble: Ornat des Schlachtfeldboten"] = {
353925,
},
["Ensemble: Ornat des verschmähten Aspiranten"] = {
353926,
},
["Bann der Banshee"] = {
353929,
353930,
354374,
357882,
},
["Schicksalszerrung"] = {
353931,
354265,
354281,
},
["Play RTC: Defeat of EOTJ (DNT)"] = {
353932,
},
["Listening to Wrap Up (DNT)"] = {
353933,
},
["Good News Wrap Up (DNT)"] = {
353934,
},
["Donnernder Fokustee"] = {
353936,
407058,
},
["Wichtige Sachen erschaffen"] = {
353944,
442459,
},
["Verstärkt: Inspirierend"] = {
353945,
353946,
353947,
353949,
363203,
363205,
},
["Flag Quests"] = {
353954,
354020,
354155,
354156,
354157,
356441,
358753,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
},
["Need Special Buff [DNT]"] = {
353959,
},
["Ruhm gewähren"] = {
353960,
},
["[DNT] Spawn Portal"] = {
353961,
},
["Medien gewähren"] = {
353962,
},
["Betreten"] = {
353963,
354793,
370557,
1276102,
},
["Frostgrams Seelen"] = {
353964,
},
["Herzsucher der Banshee"] = {
353965,
353966,
353967,
353968,
353969,
},
["Beherzter Stoß"] = {
353971,
},
["Bannpfeile"] = {
353972,
354011,
},
["veronica test"] = {
353980,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Tod der Wächtermonstrosität"] = {
353995,
},
["Gebunden und gefangen"] = {
353997,
},
["Vertrag: Vorstoß des Todes"] = {
353999,
354000,
},
["Troops March (DNT)"] = {
354007,
},
["Schätze von Nathria"] = {
354013,
},
["Eine winzige Phiole mit Schleim"] = {
354019,
},
["Choofa gibt ihnen auf die Nuss!"] = {
354022,
354035,
},
["Toast"] = {
354027,
354067,
354094,
356246,
356432,
356596,
356597,
357992,
357993,
357994,
358449,
358450,
},
["Choofa: Throw Acorn [DNT]"] = {
354028,
},
["Choofa: Ping Bunny [DNT]"] = {
354029,
},
["[DNT] Ping Harpoon"] = {
354031,
355094,
},
["Eisige Weiten"] = {
354033,
},
["Harpune aufheben"] = {
354044,
},
["Sigil Collected Credit [DNT]"] = {
354046,
},
["Tapfere Harpune"] = {
354047,
354048,
354119,
},
["Trotzig"] = {
354055,
},
["Krrprripripkraaks revitalisierender Gesang"] = {
354056,
354057,
},
["Futter?"] = {
354059,
},
["Ping Critter"] = {
354062,
354063,
354111,
358786,
358787,
},
["50% Intermission Trigger"] = {
354064,
},
["Energetisierendes Band, Verzögerung"] = {
354065,
},
["Intermission Trigger"] = {
354066,
},
["Zorn der Banshee"] = {
354068,
357526,
357527,
357692,
},
["Kleintierstapel"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Läuterungsprotokollsperre"] = {
354072,
},
["Plünderer beschwören"] = {
354073,
432676,
432677,
},
["Kleintierstapel starten"] = {
354074,
354075,
354092,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
362007,
368590,
368881,
369102,
375101,
398954,
399792,
406547,
407657,
416099,
417266,
417283,
419424,
419425,
425829,
425980,
426007,
426812,
430301,
432312,
434235,
434751,
435543,
437210,
444238,
456920,
1231796,
1248477,
1249267,
1250234,
1250243,
1282854,
},
["[DNT] Jump Charge"] = {
354084,
1249612,
1295192,
1295204,
1295550,
1295551,
},
["Mit Kleintier arbeiten"] = {
354090,
},
["Kah-Rev Comments (DNT)"] = {
354095,
},
["Kleintierangebote"] = {
354096,
},
["Boss Emote Passed Points 0 @ Threat List"] = {
354100,
},
["Durch Futter motiviert"] = {
354101,
},
["Glückliches Kleintier"] = {
354102,
},
["Unerbittliche Heimsuchung"] = {
354103,
354107,
354151,
354159,
355388,
355389,
355390,
355391,
358929,
358938,
358940,
358941,
},
["Kleintierstapel hinzufügen"] = {
354104,
354106,
},
["Sehr glückliches Kleintier"] = {
354105,
},
["Toter Plünderer"] = {
354108,
},
["Sündhaftes Schwelgen"] = {
354109,
364816,
},
["Ilskahorn Visuals (DNT)"] = {
354113,
},
["Seelenaffinität"] = {
354115,
355435,
355779,
357564,
364815,
},
["Unerträglicher Kummer"] = {
354116,
354117,
354127,
},
["Himmlische Geister"] = {
354118,
364819,
},
["Aufmerksamkeit heischend"] = {
354120,
},
["Kleintier Futter anbieten"] = {
354121,
},
["Ungezügelter Schwarm"] = {
354123,
364818,
391951,
},
["[DNT] Generic Ride"] = {
354126,
},
["Sündhafte Woge"] = {
354131,
364933,
383241,
383242,
},
["Steinlegion beschwören"] = {
354132,
},
["Ilskahorn verwenden"] = {
354133,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Drachengleiten"] = {
354136,
354144,
},
["Einreißen"] = {
354145,
354146,
354147,
},
["Immunität des Herolds"] = {
354148,
},
["Untergang des Herolds"] = {
354149,
},
["Totenseelengespensteraufdeckung"] = {
354150,
},
["Maintain: Wasps [DNT]"] = {
354152,
},
["Summon Wasp 1 [DNT]"] = {
354153,
},
["Summon Wasp 2 [DNT]"] = {
354158,
},
["Illusion Effect [DNT]"] = {
354160,
},
["35% Intermission Trigger"] = {
354169,
},
["Aufgewühltes Nadlernest"] = {
354171,
},
["Wütende Nadler"] = {
354174,
},
["Vernichtende Niederlage"] = {
354176,
},
["Nekrotische Hülle"] = {
354177,
},
["Beschwören: Aldermeigh"] = {
354182,
354183,
},
["Destroy Ilksahorn (DNT)"] = {
354184,
},
["Harmonisches Echo"] = {
354186,
354189,
364853,
384683,
384685,
},
["Ein winziger Sündenstein"] = {
354188,
},
["Ping Aldermeigh"] = {
354193,
},
["Beschwörung abbrechen: Aldermeigh"] = {
354194,
},
["Ein winziges Paar Schwingen"] = {
354214,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
