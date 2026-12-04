local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Tempo"] = {
23978,
1286345,
},
["Verwandlung"] = {
118,
12824,
12825,
12826,
29124,
},
["Verlangsamen"] = {
11436,
13747,
18972,
19137,
22356,
24415,
1240686,
1303350,
},
["Khadgars Öffnung"] = {
10165,
10166,
},
["Magiebannung"] = {
19476,
21076,
},
["Arkane Wucht"] = {
568,
},
["Essen herbeizaubern"] = {
10144,
10145,
},
["Magie dämpfen"] = {
8450,
8451,
10173,
10174,
19714,
},
["Verjüngung"] = {
28722,
28723,
28724,
1219706,
1219707,
1219708,
},
["Regeneration"] = {
401417,
456485,
},
["Unsichtbarkeit"] = {
23452,
1227700,
},
["Magie verstärken"] = {
8455,
10169,
10170,
},
["Mal des Jägers"] = {
1130,
14323,
14324,
14325,
1213268,
},
["Arkane Explosion"] = {
1449,
1300992,
8437,
8438,
8439,
9433,
10201,
10202,
11975,
13745,
15253,
15453,
19712,
21073,
22271,
22460,
22938,
23413,
25679,
26192,
26643,
27989,
28450,
30096,
368186,
441454,
449907,
1231648,
1235421,
1241325,
1242252,
1294442,
1304398,
},
["Arkane Intelligenz"] = {
10156,
10157,
16876,
364161,
},
["Manaschild"] = {
1463,
8494,
8495,
10191,
10192,
10193,
17740,
17741,
412116,
412118,
412120,
412121,
412122,
412123,
},
["Salve"] = {
1510,
14294,
14295,
22908,
1279715,
1279719,
1279721,
},
["Leuchtfeuer"] = {
1543,
1279692,
},
["Wutanfall"] = {
3019,
},
["Verschwinden"] = {
24699,
24700,
1234595,
},
["Auferstehung"] = {
1294281,
},
["Gegenzauber"] = {
15122,
19715,
20537,
20788,
1233255,
},
["Mehrfachschuss"] = {
14443,
18651,
20735,
21390,
1286183,
},
["Fluch aufheben"] = {
15729,
30281,
},
["Sternenfeuer"] = {
2912,
8949,
8950,
8951,
9875,
9876,
21668,
463285,
},
["Arkaner Schuss"] = {
3044,
14281,
14282,
14283,
14284,
14285,
14286,
14287,
},
["Schnellfeuer"] = {
3045,
},
["Manajadestein herbeizaubern"] = {
3552,
},
["Teleportieren: Stormwind"] = {
3561,
},
["Teleportieren: Ironforge"] = {
3562,
},
["Teleportieren: Undercity"] = {
3563,
},
["Teleportieren: Darnassus"] = {
3565,
},
["Teleportieren: Thunder Bluff"] = {
3566,
},
["Teleportieren: Orgrimmar"] = {
3567,
},
["Geist der Vergangenheit beschwören"] = {
3652,
},
["Erschütternder Schuss"] = {
5116,
17174,
22914,
27634,
1236191,
},
["Mana entziehen"] = {
17008,
17243,
17682,
},
["Arkane Geschosse"] = {
7269,
7270,
8416,
8417,
8418,
8419,
10211,
10212,
10273,
10274,
15735,
15736,
15790,
15791,
22272,
22273,
25346,
31751,
1303498,
1303499,
},
["Heilende Berührung"] = {
28848,
},
["Wasser herbeizaubern"] = {
10138,
10139,
10140,
},
["Steinhaut"] = {
29154,
},
["Magische Rüstung"] = {
6117,
22782,
22783,
},
["Adlerauge"] = {
6197,
},
["Entscheidungsschlag"] = {
455987,
455989,
457191,
457612,
461330,
},
["Stille"] = {
1224125,
},
["Verwandlungsstrahl"] = {
6965,
},
["Schwäche aufdecken"] = {
23577,
23578,
},
["Arkanes Geschoss"] = {
7268,
1308937,
},
["Rekombobulieren"] = {
27677,
},
["Teleporter"] = {
20682,
},
["Geringe Welle der Heilung"] = {
28850,
},
["Vergrößern"] = {
24109,
},
["Beschwören"] = {
22995,
1221575,
},
["Mondfeuer"] = {
8927,
8928,
8929,
9833,
9834,
9835,
15798,
20690,
21669,
22206,
23380,
24957,
26386,
27737,
429823,
1280468,
1316474,
1323651,
1331079,
},
["Manacitrin herbeizaubern"] = {
10053,
},
["Manarubin herbeizaubern"] = {
10054,
},
["Große Unsichtbarkeit"] = {
10228,
16380,
},
["Sternensplitter"] = {
10797,
19296,
19299,
19302,
19303,
19304,
19305,
22822,
22823,
27636,
},
["Arkanschlag"] = {
10833,
16067,
22893,
22920,
22940,
24857,
42896,
400573,
400574,
400586,
1214029,
1239696,
1239697,
1239699,
1239700,
1300176,
1300177,
},
["Arkanes Feingefühl"] = {
11210,
},
["Arkane Konzentration"] = {
11213,
},
["Arkaner Fokus"] = {
11222,
},
["Arkaner Geist"] = {
11232,
},
["Portal: Ironforge"] = {
11416,
},
["Portal: Orgrimmar"] = {
11417,
},
["Portal: Undercity"] = {
11418,
28146,
},
["Portal: Darnassus"] = {
11419,
},
["Portal: Thunder Bluff"] = {
11420,
},
["Verhexung"] = {
457326,
},
["Entkräften"] = {
1240750,
},
["Arkane Macht"] = {
12042,
},
["Hervorrufung"] = {
12051,
1303599,
},
["Freizaubern"] = {
12536,
16246,
},
["Erleuchtung"] = {
412324,
412325,
412326,
},
["Verwandlungsheilen"] = {
12939,
},
["Wachsen"] = {
16711,
24244,
1266369,
},
["Feuer- und Arkanreflektierschild"] = {
13022,
},
["Fehlfunktion"] = {
1241329,
},
["Präzision"] = {
29438,
},
["AOD"] = {
13716,
},
["Arkanblitz"] = {
13748,
13901,
15124,
15230,
15254,
15451,
15979,
20720,
20829,
25055,
1240682,
1241506,
1327506,
},
["Adrenalinrausch"] = {
28753,
},
["Prinzessin beschwört Portal"] = {
13912,
},
["Ablenkender Schuss"] = {
14274,
15629,
15630,
15631,
15632,
20736,
},
["Mondleuchtfeuer"] = {
15788,
},
["Blackhand-Veteranen beschwören"] = {
15792,
},
["Blackhand-Schreckenswirker beschwören"] = {
15794,
},
["Ruchloser Angriff 000"] = {
16070,
},
["Chromatisches Chaos"] = {
16337,
},
["Aufgeladener Arkanblitz"] = {
16570,
},
["Fluch von Shahram"] = {
16597,
},
["Wille von Shahram"] = {
16598,
},
["Segen von Shahram"] = {
16599,
},
["Macht von Shahram"] = {
16600,
},
["Faust von Shahram"] = {
16601,
},
["Shahram"] = {
16604,
16606,
},
["Spezialbräu"] = {
16712,
},
["Geisterhaft"] = {
16713,
440072,
441739,
1238358,
},
["Magie verschlingen"] = {
17012,
},
["Arkanem widerstehen"] = {
17175,
},
["Illusionäres Gespenst beschwören"] = {
17231,
},
["Purpurroten Scharfschützen beschwören"] = {
17279,
},
["Beherrschung"] = {
17405,
1222581,
},
["Krückstock des Sklaventreibers"] = {
17494,
},
["Arkanschutz"] = {
21892,
},
["Leichenexplosion"] = {
409423,
},
["Arkanfokus"] = {
17633,
},
["Onyxiawelpen beschwören"] = {
20171,
},
["Manakosten senken - Arkan"] = {
17915,
},
["Scharlachrote Illusion"] = {
17961,
},
["Allem widerstehen"] = {
18114,
},
["Fluch des rachsüchtigen Zentauren"] = {
18159,
},
["Kraft von Arko'narin"] = {
18163,
},
["Manaregeneration erhöht"] = {
18378,
18379,
20959,
21359,
21360,
21361,
21362,
21363,
21364,
21365,
21366,
21618,
21619,
21620,
21621,
21622,
21623,
21624,
21625,
21626,
21627,
21628,
21629,
21630,
21631,
21632,
21633,
21634,
21635,
21636,
21637,
21638,
21639,
21640,
21641,
21642,
21643,
21644,
23212,
23795,
25114,
26647,
},
["Absitzschlag"] = {
18396,
},
["Gegenzauber - zum Schweigen gebracht"] = {
18469,
1329552,
},
["Fluch von Hakkar"] = {
18502,
},
["Teleportieren: Moonglade"] = {
18960,
},
["Onyxiaschuppenumhang"] = {
22684,
},
["Sperrfeuer"] = {
1326083,
},
["Aura des Volltreffers"] = {
19506,
20905,
20906,
1299346,
1299348,
},
["Schatten- und Frostreflektierschild"] = {
19595,
},
["Shazzrahs Fluch"] = {
19713,
461343,
465194,
465195,
},
["Arkane Bombe"] = {
462664,
466283,
},
["Legionär der Pechschwingen beschwören"] = {
19824,
},
["Wächter von Nefarian beschwören"] = {
19829,
},
["Magiereflexion"] = {
20223,
20619,
},
["Sternenregen"] = {
20687,
26540,
429820,
439748,
439753,
439755,
439756,
449431,
457847,
1213250,
1271759,
1271898,
1286114,
1288390,
1294725,
1294728,
1300361,
},
["Machtschild 500"] = {
20705,
},
["Sandatem"] = {
20716,
20717,
},
["Dornenschaden +3"] = {
20886,
},
["Dornenschaden +2"] = {
20887,
},
["Dornenschaden +1"] = {
20888,
},
["Dornenschaden +4"] = {
20889,
},
["Verdrehte Reflexion"] = {
21063,
},
["Schadenschild"] = {
21075,
},
["Verbesserte arkane Intelligenz"] = {
21088,
},
["Vergeltendes Schmettern"] = {
21091,
},
["Verbesserte Seelenstärke"] = {
21093,
},
["Wille von Ragnaros"] = {
21134,
},
["Arkanes Vakuum"] = {
21147,
},
["Atombomben-Attrappe"] = {
21912,
},
["Gizlocks Attrappe Despawn"] = {
21934,
},
["Mal der Auserwählten"] = {
21970,
},
["Netherwindfokus"] = {
22008,
},
["Elementarschild"] = {
22277,
22278,
22279,
22280,
22281,
},
["Brutkraft: Bronze"] = {
22642,
},
["Glitzern (Rot)"] = {
22518,
},
["Glitzern (Blau)"] = {
22576,
},
["Glitzern (Grün)"] = {
22577,
463004,
},
["Glitzern (Schwarz)"] = {
22578,
},
["Glitzern (Orange)"] = {
22579,
},
["Glitzern (Gelb)"] = {
22580,
},
["Glitzern (Lila)"] = {
22581,
},
["Ruf des Eskhandar"] = {
22648,
461990,
},
["Eskhandar beschwören"] = {
22649,
463512,
},
["Arkanelementar"] = {
22697,
},
["Manaeruption beschwören"] = {
22939,
},
["Portal von Immol'thar"] = {
22950,
},
["Portal von Shazzrah"] = {
23138,
23139,
461344,
},
["Brutgebrechen: Bronze"] = {
23170,
},
["Zeitstopp"] = {
23171,
367699,
367701,
367719,
},
["Kopie von Manaregeneration erhöht"] = {
23211,
},
["Zeitraffer"] = {
23310,
23312,
},
["Geschwindigkeit"] = {
23451,
},
["Manawoge"] = {
27777,
},
["Wilde Verwandlung"] = {
23603,
402686,
},
["Arkane Detonation"] = {
23722,
467447,
},
["Wille von Hakkar"] = {
24178,
},
["Servant of Hakkar DND"] = {
24184,
},
["Arkanwiderstand"] = {
27540,
1215514,
},
["Piratenkostüm"] = {
24708,
24709,
},
["Ninjakostüm"] = {
24710,
24711,
},
["Lepragnomkostüm"] = {
24712,
24713,
},
["Schrecken einjagen"] = {
24753,
},
["Skelettkostüm"] = {
24723,
},
["Fledermauskostüm"] = {
24732,
},
["Geistkostüm"] = {
24735,
24736,
},
["Irrwischkostüm"] = {
24740,
470868,
},
["Süßes oder Saures"] = {
24755,
},
["Erhöhte Manaregeneration"] = {
25115,
},
["Erhöhte Manaregeneration und Heilung"] = {
25116,
},
["Arkane Eruption"] = {
25672,
},
["Manabestie beschwören"] = {
25681,
25682,
25683,
},
["Manabestie beschwörens"] = {
25684,
},
["Mystische Trennung"] = {
25768,
},
["Zauberwucht"] = {
25907,
1214279,
},
["Deserteur"] = {
26013,
},
["Eingraben"] = {
26381,
},
["Geflüster des C'Thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Glitzern (Keine Farbe)"] = {
26388,
26390,
},
["Mondfestteleportkappe: Stormwind"] = {
26406,
},
["Mondfestteleportkappe: Ironforge"] = {
26408,
},
["Mondfestteleportkappe: Darnassus"] = {
26409,
},
["Mondfestteleportkappe: Undercity"] = {
26410,
},
["Mondfestteleportkappe: Thunder Bluff"] = {
26412,
},
["Mondfestteleportkappe: Orgrimmar"] = {
26414,
},
["Mondfestteleport: Moonglade"] = {
26448,
},
["Mondfestteleport: Darnassus"] = {
26450,
},
["Mondfestteleport: Moonglade (Selbst)"] = {
26451,
},
["Mondfestteleport: Ironforge"] = {
26452,
},
["Mondfestteleport: Orgrimmar"] = {
26453,
},
["Mondfestteleport: Stormwind"] = {
26454,
},
["Mondfestteleport: Thunder Bluff"] = {
26455,
},
["Mondfestteleport: Undercity"] = {
26456,
},
["Manareduzierung 3%"] = {
27514,
},
["Erfüllt mit chromatischer Macht"] = {
27675,
},
["Der wilde Sturm"] = {
449934,
},
["Gabe der Natur"] = {
27782,
27783,
27784,
27798,
},
["Fehlgeschlagene Verwandlung"] = {
28406,
},
["Geisterblick"] = {
28469,
},
["Seele einfangen"] = {
28679,
},
["Umarmung der Witwe"] = {
28732,
},
["Nicht dort"] = {
28762,
},
["Transformed"] = {
29001,
29002,
29003,
},
["Glowy (iCoke Promotion)"] = {
29042,
},
["Meister der Elemente"] = {
29077,
},
["Magische Vereinnahmung"] = {
29441,
},
["Ihr seid ein Zombie!"] = {
43869,
},
["Fahrzeug benutzen"] = {
57346,
},
["Zombie stirbt"] = {
61454,
},
["Bronzeatem"] = {
366995,
367001,
367004,
367009,
},
["Temporale Beschleunigung"] = {
367756,
367792,
},
["Bronzeblitz"] = {
367788,
367795,
367796,
},
["Arkane Fäulnis"] = {
370099,
},
["Zerspringende Illusion"] = {
370148,
1214777,
1214871,
},
["Rune des Glücks"] = {
370603,
384135,
},
["Geschosssalve"] = {
400589,
467409,
},
["Arkanbeschuss"] = {
400610,
},
["Zeitenleuchtfeuer"] = {
400735,
},
["Chronomantische Heilung"] = {
401405,
433455,
},
["Rasche Regeneration"] = {
401460,
},
["Zeit zurückdrehen"] = {
401462,
},
["Lebende Flamme"] = {
401556,
401558,
},
["Verwandlung geheilt"] = {
402010,
418334,
},
["Chaosblitz"] = {
403629,
},
["Wasserbombe"] = {
403680,
403683,
404805,
404806,
},
["Finsternis"] = {
408248,
},
["Traumzustand"] = {
408258,
},
["Schlechte Tarnung"] = {
411993,
},
["Großen Fluch aufheben"] = {
412113,
},
["Massenregeneration"] = {
412510,
},
["Zauberfrostblitz"] = {
412532,
},
["Eingestimmt"] = {
1259691,
},
["Von Mondfeuer getroffener Mondstein"] = {
415003,
},
["Ungeladen"] = {
415004,
},
["Aufgeladen"] = {
415005,
1270842,
},
["Sternensog"] = {
417157,
1280472,
},
["Glitzern (Rotschwarze Augen)"] = {
420710,
},
["Wüstentrugbild"] = {
420818,
},
["Trugbild"] = {
420825,
1231629,
1231633,
},
["Trugbildblinzeln"] = {
420843,
},
["Pfad ohne Schritte"] = {
421063,
421084,
},
["Arkane Woge"] = {
425124,
},
["Chronostatische Bewahrung"] = {
436516,
436517,
443369,
},
["Zerlegen"] = {
435467,
442206,
},
["Geblinzelt"] = {
428865,
},
["Qualfeuerblitz"] = {
428878,
},
["Zeitanomalie"] = {
428885,
428888,
428895,
},
["Veränderlicher Schuppentalisman"] = {
429340,
},
["Erhöhte Manaregeneration und Zaubertrefferwert"] = {
430406,
},
["Verworrene Kausalität"] = {
432069,
},
["Verständnisamulette beschwören"] = {
435849,
},
["Tigerbluttalisman"] = {
436377,
},
["Verteidigungsprotokoll: Auf Nimmerwiedersehen"] = {
436534,
},
["Transportmittel benutzen"] = {
438487,
1251232,
},
["Mechpilotentransformation (Rot)"] = {
438505,
},
["Mechpilotentransformation (Blau)"] = {
438602,
},
["Mechpilotentransformation (Grün)"] = {
438603,
},
["Mechpilotentransformation (Grau)"] = {
438604,
},
["Meerwasser herbeizaubern"] = {
443635,
},
["Prismatische Muschel"] = {
445801,
},
["Blinzelgeschoss"] = {
448809,
},
["Gebrüll des Traums"] = {
446706,
},
["Belebende Wasser"] = {
446783,
446785,
446786,
446792,
},
["Dispel Shadows (DNT)"] = {
449010,
},
["Plötzliche Einsicht"] = {
450554,
},
["Donnerstampfen"] = {
455991,
457614,
459290,
},
["Mondsichelkracher"] = {
455994,
457613,
461352,
},
["Selbstlos"] = {
456399,
},
["Epochenende"] = {
456463,
1234320,
},
["Gesichter schmelzen"] = {
456549,
},
["Zerstörung des Vernichters"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nethernova"] = {
460401,
},
["Ruf des Kernhunds"] = {
461267,
},
["S03 - Gegenstand - T2 - Druide - Wiederherstellung, Bonus für 2 Teile"] = {
467099,
},
["Arkane Einsicht"] = {
467404,
},
["Simulakrum beseitigen"] = {
468466,
},
["Echos des Verrats"] = {
468784,
},
["DNT"] = {
1302207,
1305122,
1305137,
1307660,
1307667,
1308019,
1309013,
1321337,
1321339,
1321343,
},
["Chronorettung"] = {
1218699,
},
["Spektralfänge"] = {
1220836,
},
["Verfluchte Spinnweben"] = {
1220843,
1220844,
1220845,
},
["Portal"] = {
1221051,
},
["Zauberflamme"] = {
1221416,
},
["Einschläfernder Stoß"] = {
1231614,
},
["Einschläfern"] = {
1231616,
},
["Ehrgeiz"] = {
1232043,
},
["Tödliche Konvergenz"] = {
1232244,
},
["Langsam"] = {
1236220,
},
["Vitalität entziehen"] = {
1240738,
},
["Mana ausstoßen"] = {
1240921,
1240938,
},
["Arkankaskade"] = {
1241359,
},
["Fokussierter Schlag"] = {
1241501,
1241514,
},
["Begrenzendes Mana"] = {
1241515,
1241523,
1241524,
},
["Arkaner Zauberschutz"] = {
1241695,
},
["Transfusion"] = {
1242163,
},
["Äonenkraft"] = {
1249119,
},
["Refugium der Shen'dorei"] = {
1253151,
},
["Fauler Atem"] = {
1253722,
},
["Allschlag"] = {
1256138,
1256139,
1256140,
1256141,
1256142,
1256143,
1256144,
1256145,
1256146,
1256147,
1256148,
},
["Fillion Flamebreeze retten"] = {
1258428,
1258429,
1258446,
},
["Manaeruption"] = {
1259243,
1263333,
},
["Manavereinigung"] = {
1259246,
},
["Leylinie lesen"] = {
1259705,
},
["Hirsch tragen"] = {
1260626,
1260639,
1260686,
},
["Entzogenes Mana"] = {
1263284,
},
["Uralte Kraft"] = {
1265634,
},
["Von Macht aufgebläht"] = {
1269428,
},
["Portal: Valanaar"] = {
1269466,
},
["Lunarfeuer"] = {
1270650,
},
["Lunarverfall"] = {
1270803,
},
["Lunarausstoß"] = {
1270830,
1300844,
1300846,
},
["Lunarentlüftung"] = {
1271100,
},
["Lunarmarkierung"] = {
1271351,
1294888,
},
["Kollabierender Stern"] = {
1271357,
1271414,
},
["Astralbollwerk"] = {
1271632,
},
["Arkaner Zorn"] = {
1280471,
1326079,
1326080,
1326081,
1326082,
},
["Lunarruf"] = {
1280530,
},
["Lunarspur"] = {
1280533,
},
["Mondschlag"] = {
1280540,
},
["Königliches Mandat"] = {
1288015,
1288016,
1288020,
1288021,
1288024,
},
["Umbralbollwerk"] = {
1288387,
},
["Mondkaskade"] = {
1288388,
1294848,
},
["Mondbombardement"] = {
1288389,
1288391,
1288392,
},
["Leuchtender Strahl"] = {
1288490,
1300821,
},
["Astrale Schwäche"] = {
1289131,
},
["Arkanes Portal"] = {
1290875,
},
["Avianas Segen der Feder"] = {
1292399,
},
["Wachsamkeit des Erzmagisters"] = {
1293736,
},
["Shader"] = {
1293760,
},
["Schutz"] = {
1294331,
},
["Überlebensausrüstung für die Luftfahrt"] = {
1294674,
},
["Lunardurchdringung"] = {
1294683,
1294684,
1300678,
},
["Umbraldurchdringung"] = {
1294690,
},
["Auge des Einflusses"] = {
1297082,
},
["Teleportieren: Dalaran"] = {
1297659,
1308652,
},
["[DNT] TEST - DELETE - Increased Mana Regen"] = {
1297685,
},
["Viele"] = {
1298533,
},
["Leuchtend (Untotes Schlachtross)"] = {
1298750,
},
["Ende der Weisheit"] = {
1300140,
},
["Mondschatten"] = {
1300438,
},
["Lunarsättigung"] = {
1300875,
},
["Erschöpfter Verstand"] = {
1302206,
},
["Krafterfüllt"] = {
1302247,
},
["Geschnittener Geist"] = {
1302342,
},
["Verbotene Magie"] = {
1302360,
},
["Manaling beschwören"] = {
1304455,
},
["Astraea's Promise UNUSED"] = {
1306691,
},
["Lunare Raserei"] = {
1306794,
1306811,
},
["Prisma der Dualität"] = {
1308132,
},
["Arkangefährten beschwören"] = {
1267189,
},
["Passiver Schaden über Zeit"] = {
1315859,
},
["Anpassung der Kreatur-Zaubertrefferchance"] = {
1319206,
},
["Zunehmender Mond"] = {
1319378,
},
["Anpassung des Kreatur-Tempos"] = {
1319446,
},
["Manaleere"] = {
1324282,
},
["Arkaner Ausflug"] = {
1324306,
},
["Papageienmorph"] = {
1300996,
},
["Arkaner Furor"] = {
1301001,
},
["Arkangespenst beschwören"] = {
1301011,
},
["Geschrumpft"] = {
1301019,
},
["Fluch des Kielholers"] = {
1301023,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
