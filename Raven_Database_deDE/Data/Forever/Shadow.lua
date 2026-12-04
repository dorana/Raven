local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Manasauger"] = {
401984,
401988,
467666,
467667,
},
["Fear (NYI)"] = {
16,
},
["Betäuben"] = {
20310,
},
["Geringe Unsichtbarkeit"] = {
7870,
},
["Editor Test Spell"] = {
68,
},
["Verkrüppeln"] = {
11443,
12552,
20812,
29212,
402808,
1238366,
1239241,
1250426,
},
["Zauberstein"] = {
128,
},
["Unsichtbarkeit entdecken"] = {
11743,
16882,
},
["Verderbnis"] = {
7648,
11671,
11672,
16402,
18376,
21068,
23439,
23642,
28309,
468242,
1213450,
1219428,
1223963,
},
["Ruf der Leere"] = {
271,
},
["Spott"] = {
26281,
},
["Schattenhaut"] = {
409,
},
["Schattenhaut II"] = {
410,
},
["Schattenhaut III"] = {
411,
},
["Gedankenbesänftigung"] = {
453,
8192,
10953,
},
["Wyatt Test"] = {
514,
28601,
28605,
},
["Wildgeist"] = {
440580,
},
["Verblassen"] = {
586,
9578,
9579,
9592,
10941,
10942,
},
["Schattenwort: Schmerz"] = {
10892,
10893,
10894,
11639,
14032,
15654,
17146,
19776,
23268,
23952,
24212,
27605,
450646,
1226589,
},
["Gedankenkontrolle"] = {
10911,
10912,
11446,
1213332,
},
["Furcht"] = {
1283934,
12096,
12542,
22678,
26070,
26580,
27641,
27990,
29168,
30001,
30002,
411959,
469521,
469793,
469879,
1213452,
1222563,
1247087,
1271593,
1323802,
1324448,
1324451,
1324453,
1313471,
},
["Schattenblitz"] = {
686,
1283362,
1106,
7641,
9613,
11659,
11660,
11661,
12471,
12739,
14122,
15232,
15472,
15537,
16410,
16783,
17393,
17434,
17435,
17509,
18111,
18164,
19728,
19729,
20298,
20791,
20807,
20816,
20825,
21077,
21141,
22336,
22677,
24668,
26006,
29317,
29640,
350026,
402790,
429434,
446258,
446361,
450659,
460749,
461279,
461280,
1225482,
1226282,
1248147,
1293421,
1302768,
1303228,
1289322,
},
["Dämonenhaut"] = {
687,
20798,
},
["Wichtel beschwören"] = {
688,
11939,
23503,
462863,
1320183,
},
["Blutsauger"] = {
7651,
11699,
11700,
12693,
16608,
17173,
17238,
17620,
18557,
18817,
20743,
24300,
24435,
24618,
27994,
403677,
403685,
403686,
403687,
403688,
403689,
1213864,
1213873,
1310087,
},
["Teufelsjäger beschwören"] = {
691,
23500,
},
["Terror (TEST)"] = {
692,
},
["Seelenstein herstellen"] = {
20022,
20752,
20755,
20756,
20757,
},
["Leerwandler beschwören"] = {
697,
12746,
23501,
},
["Ritual der Beschwörung"] = {
698,
1229506,
1326140,
},
["Schlaf"] = {
8399,
9159,
12098,
15970,
20663,
20669,
20989,
24664,
450662,
460756,
462058,
462577,
1222578,
},
["Fluch der Schwäche"] = {
1283361,
7646,
11707,
11708,
11980,
12493,
12741,
17227,
18267,
21007,
},
["Fluch der Tollkühnheit"] = {
704,
7658,
7659,
11717,
16231,
1225841,
},
["Dämonenrüstung"] = {
11733,
11734,
11735,
12956,
13787,
},
["Verbannen"] = {
710,
8994,
18647,
24466,
27565,
457569,
465352,
1324462,
1324463,
},
["Sukkubus beschwören"] = {
712,
8722,
23502,
},
["Inkubus beschwören"] = {
713,
},
["Lebenslinie"] = {
11693,
11694,
11695,
16569,
},
["Gedankenbombe"] = {
2797,
},
["Schattenschutz"] = {
7235,
7241,
7243,
7244,
10957,
10958,
16874,
},
["Omen der Pein"] = {
11711,
11712,
11713,
},
["Fluch der Torheit"] = {
1010,
},
["Opferung"] = {
7812,
19438,
19440,
19441,
19442,
19443,
},
["Dämon unterwerfen"] = {
1098,
11725,
11726,
20882,
1324468,
},
["Schattennova II"] = {
1112,
},
["Chaos-Schild"] = {
1116,
},
["Seelendieb"] = {
1120,
8288,
8289,
11675,
},
["Inferno"] = {
24670,
},
["Aderlass"] = {
11687,
11688,
11689,
31818,
468029,
},
["Fluch der Sprachen"] = {
1302039,
11719,
12889,
13338,
15470,
25195,
402794,
444046,
},
["Gedankensicht"] = {
10909,
450108,
1221421,
1221422,
},
["Zauberstein herstellen"] = {
17727,
17728,
},
["Berührung der Schwäche"] = {
2652,
2943,
19249,
19251,
19252,
19253,
19254,
19261,
19262,
19264,
19265,
19266,
28598,
},
["Seelendiebstahl"] = {
2689,
2690,
},
["Manabrand"] = {
2691,
8129,
8131,
10874,
10875,
10876,
11981,
12745,
13321,
14033,
15785,
15800,
15980,
17615,
17630,
20817,
22189,
22936,
22947,
25779,
26046,
26049,
27992,
28301,
29310,
348789,
1213331,
},
["Schattenstab"] = {
27338,
},
["Verschlingende Seuche"] = {
2944,
19276,
19277,
19278,
19279,
19280,
},
["Dunkles Opfer"] = {
1277324,
1277325,
1277326,
1277327,
1277328,
},
["Stalvans Fluch"] = {
3105,
},
["Elizas Wache beschwören"] = {
3107,
},
["Berührung des Todes"] = {
3108,
},
["Gegenwart des Todes"] = {
3109,
},
["Krankheitsberührung"] = {
3234,
},
["Ranziges Blut"] = {
3322,
},
["Thules Fluch"] = {
3237,
},
["Seuchenwolke"] = {
3256,
12001,
15728,
},
["Wilde Wut"] = {
3258,
7072,
},
["Berührung von Rabenklaue"] = {
3263,
},
["Thules Segen"] = {
3269,
},
["Erschöpft"] = {
3271,
},
["Dire Wolf (TEST)"] = {
3362,
},
["Thules Wut"] = {
3387,
},
["Seelenzerreißung"] = {
3405,
},
["Gedanken verseuchen"] = {
3429,
1303209,
},
["Wandernde Seuche"] = {
3436,
3439,
8247,
27857,
450606,
450607,
450640,
},
["Versklaven"] = {
3442,
},
["Geistdiebstahl"] = {
3477,
},
["Nachtseeles Klagelied"] = {
3485,
},
["Ohrenbetäubendes Kreischen"] = {
3589,
1309823,
},
["Schlange von Dalaran beschwören"] = {
3615,
},
["Schwarzer Pfeil"] = {
3674,
14296,
20733,
},
["Qual"] = {
3716,
7809,
7810,
7811,
11774,
11775,
446391,
1231012,
},
["Zauberschutz von Laze - Passiv"] = {
3825,
},
["Zauberschutz von Laze"] = {
3826,
},
["Verzehrende Wut"] = {
4514,
7750,
},
["Essenz extrahieren"] = {
4538,
},
["Schattenwiderstand"] = {
27535,
28769,
1215512,
},
["Welkberührung"] = {
4974,
11442,
13483,
},
["Leerwandler"] = {
5108,
460201,
},
["Ruf des Grabes"] = {
5137,
12020,
17831,
},
["Mana entziehen"] = {
11703,
11704,
25671,
25676,
25754,
26457,
26559,
26639,
1215779,
1215781,
1216500,
1216501,
1324196,
1324200,
1324229,
},
["Thistlenettles Zug"] = {
5219,
},
["Leerwandlerwächter"] = {
5252,
},
["Verfluchte Klinge"] = {
5271,
462228,
},
["Schreckensgeheul"] = {
5484,
17928,
},
["Sicht verdunkeln"] = {
5514,
},
["Gesundheitsstein herstellen"] = {
6201,
11729,
11730,
23813,
23814,
23815,
28023,
},
["Teufelsross beschwören"] = {
5784,
},
["Bansheefluch"] = {
5884,
16867,
17105,
1306983,
},
["Schattenmacht"] = {
1280262,
1280265,
},
["Nostalgie"] = {
6199,
},
["Schattenzauberschutz"] = {
11739,
11740,
},
["Blutreißers Totem"] = {
6239,
},
["Blutpakt"] = {
6307,
7804,
7805,
11766,
11767,
},
["Rückkopplung"] = {
6347,
13896,
19267,
19268,
19269,
19270,
19271,
19273,
19274,
19275,
447549,
},
["Verführung"] = {
6358,
},
["Besänftigender Kuss"] = {
6360,
7813,
11784,
11785,
},
["Ilkruds Wächter"] = {
6487,
},
["Bebende Erde"] = {
469065,
},
["Entscheidungsschlag"] = {
455987,
455989,
457191,
457612,
461330,
},
["Rache"] = {
435112,
},
["Schreckliches Kreischen"] = {
6605,
},
["Stille"] = {
15487,
1224125,
1324427,
},
["Mal der Schande"] = {
6767,
},
["Todesmantel"] = {
6789,
17925,
17926,
28412,
1324459,
},
["Totenbett"] = {
6894,
},
["Dornenfluch"] = {
6909,
6910,
16247,
16248,
1304472,
1304473,
},
["Schattenhornfluch"] = {
6922,
},
["Brustschmerzen"] = {
6945,
447555,
},
["Fluch der Herzschinder"] = {
6946,
},
["Fluch der Herzschinder Proc"] = {
6947,
},
["Blutegel"] = {
6958,
24437,
},
["Verlassene Fertigkeit: Schwerter"] = {
7038,
},
["Verlassene Fertigkeit: Äxte"] = {
7039,
},
["Verlassene Fertigkeit: Dolche"] = {
7040,
},
["Verlassene Fertigkeit: Streitkolben"] = {
7041,
},
["Verlassenenfertigkeit: Stäbe"] = {
7042,
},
["Verlassene Fertigkeit: Bogen"] = {
7043,
},
["Verlassene Fertigkeit: Schusswaffen"] = {
7044,
},
["Verlassene Fertigkeit: 2H-Äxte"] = {
7045,
},
["Verlassene Fertigkeit: 2H-Streitkolben"] = {
7046,
},
["Verlassene Fertigkeit: 2H-Schwerter"] = {
7047,
},
["Verlassene Fertigkeit: Verteidigung"] = {
7048,
},
["Verlassene Fertigkeit: Feuer"] = {
7049,
},
["Verlassene Fertigkeit: Frost"] = {
7050,
},
["Verlassene Fertigkeit: Heilig"] = {
7051,
},
["Verlassene Fertigkeit: Schatten"] = {
7053,
},
["Verlassene Fertigkeiten"] = {
7054,
},
["Spukgeister"] = {
7057,
},
["Schattenschleier"] = {
7068,
},
["Wütende Aura"] = {
7069,
},
["Kreischen der Vergangenheit"] = {
7074,
},
["Einschüchterung"] = {
7093,
},
["Fluch der Besserung"] = {
7098,
15730,
15731,
},
["Fluch der Heilung"] = {
7099,
},
["Verpestende Fäulnis"] = {
7102,
7103,
},
["Dunkles Wiederherstellen"] = {
7106,
},
["Wolfwache-Worg beschwören"] = {
7107,
},
["Antimagischer Schild"] = {
7121,
1301635,
},
["Blutzapfer"] = {
7122,
},
["Arugals Gabe"] = {
7124,
},
["Wankelmut"] = {
7127,
},
["Schattenhafen"] = {
7136,
7586,
7587,
},
["Teufelstampfen"] = {
7139,
},
["Schwäche aufdecken"] = {
7140,
},
["Dunkles Angebot"] = {
7154,
24804,
1216119,
1218375,
},
["Seelenentzug"] = {
7290,
1286301,
},
["Seelensauger"] = {
7295,
},
["Erschrecken"] = {
7399,
},
["Heulende Wut"] = {
7481,
7483,
7484,
},
["Schlächtersauger"] = {
7485,
7486,
},
["Kahlen Worg rufen"] = {
7487,
},
["Sabbernden Worg rufen"] = {
7488,
},
["Werwolfschrecken rufen"] = {
7489,
},
["Leereblitz"] = {
7588,
21066,
22709,
},
["Arugals Fluch"] = {
7621,
},
["Gedanken beherrschen"] = {
7645,
14515,
15859,
20604,
20740,
429687,
429688,
1213356,
},
["Verhexung von Rabenklaue"] = {
7655,
7656,
7657,
},
["Transformation"] = {
7671,
},
["Klagender Toter"] = {
7713,
},
["Gemeinsame Bande"] = {
7761,
},
["Schmerzenspeitsche"] = {
7814,
7815,
7816,
11778,
11779,
11780,
15968,
15969,
21987,
},
["Opfer verwandeln"] = {
7821,
},
["Klonen"] = {
7952,
14146,
27890,
},
["Naralex' Alptraum"] = {
7967,
},
["Mana neutralisieren"] = {
7994,
},
["Druidenschlummer"] = {
8040,
},
["Schläfrig"] = {
8064,
},
["Gedankenschlag"] = {
8092,
8102,
8103,
8104,
8105,
8106,
10945,
10946,
10947,
13860,
15587,
17194,
17287,
20830,
26048,
425233,
426493,
474402,
1213336,
1222574,
1232743,
1326990,
},
["Psychischer Schrei"] = {
8122,
8124,
10888,
10890,
13704,
15398,
22884,
26042,
27610,
437928,
},
["Verwirrtheit"] = {
8140,
},
["Superunsichtbar"] = {
1221579,
},
["Kettenbrand"] = {
8211,
24684,
441450,
},
["Vergrößern"] = {
22710,
},
["Lauft weg!"] = {
8225,
},
["Verfluchtes Blut"] = {
8267,
8268,
},
["Gedankenbeben"] = {
8272,
},
["Blutfluch"] = {
8282,
1283087,
12279,
15042,
16098,
24673,
446362,
},
["Entfernung der Verhexung von Rabenklaue"] = {
8320,
},
["Maschine steuern"] = {
8345,
},
["Puls absaugen"] = {
8433,
8434,
},
["Beschwören"] = {
8677,
},
["Sklavensauger"] = {
8809,
},
["Zauberschutz von Zanzil"] = {
8834,
},
["Zauberschutz von Zanzil - Passiv"] = {
8833,
},
["Verhexung der Schwäche"] = {
9035,
19281,
19282,
19283,
19284,
19285,
25816,
},
["Schattenblitzsalve"] = {
9081,
14887,
15245,
17228,
20741,
21341,
22665,
22878,
25586,
27382,
27383,
27646,
27831,
28407,
28448,
28599,
429429,
438350,
460753,
460754,
462590,
469156,
1220515,
1242440,
1280356,
1327251,
},
["Tiefer Schlaf"] = {
9256,
469155,
},
["Schattenschaden erhöhen 16"] = {
9324,
},
["Schattenschaden erhöhen 17"] = {
9325,
},
["Schattenschaden erhöhen 19"] = {
9326,
},
["Schattenschaden erhöhen 20"] = {
9327,
},
["Schattenschaden erhöhen 21"] = {
9328,
},
["Seelen-Siphon"] = {
9373,
18371,
},
["Rissleuchtfeuer"] = {
9614,
462498,
},
["Schattenpanzer"] = {
9657,
1283366,
},
["Thaumaturgie - Kanal"] = {
21029,
},
["Rekonstruieren"] = {
10260,
},
["Glibber"] = {
10267,
},
["Dezimieren"] = {
13459,
},
["Wiederaufbauen"] = {
10345,
13951,
},
["Geistschock"] = {
10794,
},
["Seelenexplosion"] = {
1264600,
},
["Flammen des Chaos"] = {
10857,
},
["Ilifars Ruf"] = {
10865,
},
["Felculars Ruf"] = {
10867,
},
["Seelenbiss"] = {
11016,
},
["Teufelsjäger der Witherbark beschwören"] = {
11017,
},
["Zauberschutz von Zum'rah"] = {
11088,
1294256,
1294258,
},
["Zauberschutz von Zum'rah - Passiv"] = {
11087,
},
["Tod und Verfall"] = {
11433,
},
["Knochenrüstung"] = {
11445,
16431,
18828,
1220517,
1266680,
},
["Fluch der Elemente"] = {
402792,
440892,
1311676,
1311677,
1311680,
},
["Gesundheitsstein herstellen (erheblich)"] = {
20018,
23819,
23820,
23821,
},
["Antu'sul's Rettung"] = {
11890,
},
["Wärterabkömmling"] = {
11893,
},
["Antu'suls Diener"] = {
11894,
},
["Fluch der Schreckensfelsoger"] = {
11960,
11961,
},
["Entkräften"] = {
11963,
1240749,
1288558,
},
["Schattenschild"] = {
12040,
18137,
19308,
19309,
19310,
19311,
19312,
22417,
28376,
28377,
28378,
28379,
28380,
28381,
28382,
450654,
},
["Puff"] = {
12244,
},
["Schaden verstärken"] = {
12248,
12738,
},
["Fluch von Tuten'kash"] = {
12255,
},
["Verhexung von Jammal'an"] = {
12479,
12480,
12483,
},
["Gebrechlichkeit"] = {
12530,
446364,
1223265,
},
["Grollflosse"] = {
12545,
12546,
},
["Schatz-Horde beschwören"] = {
12554,
},
["Schatz-Horde beschwören' - Bild"] = {
12564,
},
["Erleuchtung"] = {
12655,
},
["Seelenverzehrung"] = {
12667,
},
["Hukkus Wächter"] = {
12790,
446360,
},
["Mordreshs Schild"] = {
12843,
},
["Wahnsinn verursachen"] = {
12888,
24327,
26079,
474400,
1289434,
},
["Tiefer Schlummer"] = {
12890,
},
["Kraftfeldzusammenbruch"] = {
13235,
},
["Furchtsturm der Feuermägen"] = {
13488,
},
["Fluch der Totenwaldfelle"] = {
13583,
},
["Unerträgliche Schmerzen Proc"] = {
13616,
23771,
},
["Unerträgliche Schmerzen"] = {
13619,
},
["Schattensturm"] = {
14297,
26546,
26555,
},
["Auraschock"] = {
14538,
},
["Schattenschaden erhöhen 23"] = {
14793,
},
["Schattenschaden erhöhen 24"] = {
14794,
},
["Fluch der Pein"] = {
14868,
14875,
17771,
18266,
18671,
462250,
1233077,
},
["Fehlgeschlagener Schattenblitz"] = {
14871,
},
["Schattenwirken"] = {
15258,
},
["Blackout"] = {
15269,
},
["Willensentzug"] = {
15271,
},
["Vampirumarmung"] = {
15286,
15290,
461966,
1237618,
},
["Gedankenschinden"] = {
15407,
16568,
17165,
17311,
17312,
17313,
17314,
18807,
22919,
23953,
26044,
26143,
28310,
29407,
368292,
368315,
412526,
474204,
474268,
1215740,
},
["Schattengestalt"] = {
15473,
16592,
22917,
426223,
1213334,
},
["Kadaverwürmer"] = {
16143,
},
["Band der Seelen"] = {
16243,
22743,
},
["Entkräftende Berührung"] = {
16333,
},
["Spukphantome"] = {
16336,
},
["Steinschwingengargoyles beschwören"] = {
16381,
},
["Stichschatten"] = {
16429,
1238321,
},
["Seelenzapfer"] = {
16430,
24619,
},
["Hammer des Richters"] = {
16451,
},
["Wehklagen der Banshee"] = {
16565,
16868,
},
["Besudelte Gedanken"] = {
16567,
},
["Durchdringendes Kreischen"] = {
16576,
26378,
},
["Schattenschock"] = {
16583,
17234,
17289,
17399,
17439,
18663,
19460,
20603,
22575,
24458,
24459,
24616,
30138,
1320509,
},
["Dunkles Geflüster"] = {
16587,
},
["Dunkle Besserung"] = {
19775,
364908,
},
["Create Item Visual (DND)"] = {
16633,
},
["Großdrachen heilen"] = {
16637,
},
["Smokey"] = {
16714,
16715,
},
["Absaugender Draufschlag"] = {
16793,
},
["Verzauberndes Schlaflied"] = {
16798,
},
["Bansheekreischen"] = {
16838,
},
["Rache des Vorfahren"] = {
16939,
},
["Blutraserei"] = {
445286,
},
["Magie verschlingen"] = {
19505,
19658,
19731,
19732,
19733,
19734,
19735,
19736,
462868,
1302511,
},
["Verfall"] = {
446393,
446810,
449379,
},
["Schattenbarriere"] = {
17151,
1238320,
1238891,
1239100,
},
["Scharlachroten Hund beschwören"] = {
17164,
},
["Schattenschuss"] = {
17171,
1283365,
18649,
},
["Fluch der Rache"] = {
17213,
},
["Ziggurat ausbauen"] = {
17224,
17236,
17237,
17239,
17240,
17241,
17242,
},
["Besitz ergreifen"] = {
17244,
19832,
23014,
},
["Balnazzar transformieren"] = {
17288,
},
["Der schwarze Schlaf"] = {
17446,
},
["Unheilige Aura"] = {
17466,
17467,
27987,
27988,
28340,
28341,
},
["Todespakt"] = {
17471,
17472,
17698,
1242446,
},
["Totenerweckung"] = {
17473,
17475,
17476,
17477,
17478,
17479,
17480,
1242436,
1242441,
1242442,
1242443,
1242444,
},
["Leichenexplosion"] = {
17616,
},
["Auferstandenen Lakaien beschwören"] = {
17618,
},
["Klage der Seelen"] = {
17631,
28459,
28460,
},
["Bildprojektion"] = {
17652,
},
["Marduks Fluch"] = {
17692,
},
["Entweihende Aura"] = {
17695,
17697,
},
["Verzehrende Schatten"] = {
17715,
17716,
24614,
24615,
},
["Großer Zauberstein"] = {
17729,
},
["Erheblicher Zauberstein"] = {
17730,
},
["Leiden"] = {
17735,
17750,
17751,
17752,
1270427,
},
["Fluch der Seuchenratte"] = {
17738,
},
["Schatten verzehren"] = {
17767,
17850,
17851,
17852,
17853,
17854,
},
["Illusionen beschwören"] = {
17773,
},
["Katastrophe"] = {
1232291,
},
["Schattenverwundbarkeit"] = {
17794,
},
["Schleier des Schattens"] = {
17820,
22687,
23224,
24674,
28440,
455350,
460755,
},
["Schattenbrand"] = {
17877,
18867,
18868,
18869,
18870,
18871,
},
["Manakosten senken - Schatten"] = {
17912,
},
["Schattentrance"] = {
17941,
},
["Verwüstung"] = {
1272973,
},
["Absaugende Berührung"] = {
18152,
462665,
},
["Fluch der Erschöpfung"] = {
18223,
},
["Lebensentzug"] = {
18265,
18879,
18880,
18881,
28542,
1242957,
1266011,
},
["Fluch verstärken"] = {
18288,
},
["Gesundheit wegsaugen"] = {
18653,
18654,
},
["Effekt des Omens der Verdammnis"] = {
18662,
},
["Teufelsbeherrschung"] = {
18708,
},
["Seele verschlucken"] = {
18759,
18761,
},
["Dämonische Opferung"] = {
18788,
},
["Teufelsausdauer"] = {
18790,
},
["Berührung des Feuers"] = {
18791,
},
["Teufelsenergie"] = {
18792,
},
["OLDSoul Link Effect"] = {
18814,
},
["Dunkle Energie"] = {
18948,
},
["Seelenverbindung"] = {
19028,
25228,
},
["Zaubersperre"] = {
19244,
19647,
24259,
},
["Uralter Schrecken"] = {
19365,
},
["Uralte Verzweiflung"] = {
19369,
},
["Uralte Hysterie"] = {
19372,
},
["Panik"] = {
19408,
461125,
},
["Raserei"] = {
21340,
1327978,
},
["Besudeltes Blut"] = {
19478,
19479,
19652,
19653,
19654,
19655,
19656,
19660,
},
["Paranoia"] = {
19480,
},
["Antimagieschild"] = {
19645,
24021,
},
["Drohende Verdammnis"] = {
19702,
460931,
},
["Lucifrons Fluch"] = {
19703,
460932,
465192,
465193,
},
["Gehennas' Fluch"] = {
19716,
461232,
461233,
463269,
463275,
},
["Dunkler Stoß"] = {
19777,
22574,
},
["Lebensdiebstahl"] = {
20004,
},
["Unheiliger Fluch"] = {
20006,
},
["Berserker"] = {
23397,
},
["Aegis des Ragnaros"] = {
20620,
},
["Vampir-Aura"] = {
20809,
20810,
},
["Fluch der Stämme"] = {
21048,
},
["Seele fangen"] = {
21054,
},
["Mal von Kazzak"] = {
21056,
21058,
},
["Verdrehte Reflexion"] = {
21064,
},
["Verderbte Furcht"] = {
21330,
},
["Reaktives Verblassen"] = {
21976,
},
["Hexenmeisterschrecken"] = {
21898,
},
["Einhüllende Schatten"] = {
27860,
},
["Blauer Strahl"] = {
22203,
470052,
1253931,
1270602,
},
["Trigger Blauer Strahl"] = {
22205,
},
["Purpurhände"] = {
22313,
},
["Fluch der Machtlosigkeit"] = {
22371,
1235328,
},
["Starke Schmerzen"] = {
22478,
},
["Schattenflamme"] = {
22539,
22682,
22992,
22993,
368942,
426320,
1219429,
1228049,
},
["Opfern"] = {
22651,
},
["Nefarians Barriere"] = {
22663,
},
["Schattenblinzeln"] = {
22664,
22668,
22669,
22670,
22671,
22672,
22673,
22674,
22675,
22676,
22681,
},
["Schattenbefehl"] = {
22667,
},
["Dröhnendes Gebrüll"] = {
445498,
},
["Geist von Runn Tum"] = {
22735,
},
["Verdammniswache beschwören"] = {
22865,
},
["Netherwandler beschwören"] = {
22876,
},
["Auge von Immol'thar"] = {
22899,
22909,
},
["Körpertausch"] = {
22900,
22901,
},
["Peitsche der Unterwerfung"] = {
23016,
},
["Crystal Prison Dummy DND"] = {
23019,
},
["Ritualglockenaura"] = {
23117,
},
["Segen des schwarzen Marsches"] = {
23120,
},
["Brutgebrechen: Schwarz"] = {
23154,
},
["Schreckensross herbeirufen"] = {
23161,
},
["Dämonische Raserei"] = {
1221576,
},
["Demoralisieren"] = {
402811,
},
["Grässlicher Schrecken"] = {
23275,
},
["Schattensense"] = {
23278,
},
["Dämonische Verdammnis"] = {
23298,
},
["Kopie eines Schattenblitzes"] = {
23305,
},
["Schattenschwinges Schatten"] = {
23340,
23394,
},
["Ungewollte Transformation"] = {
23398,
},
["Verdorbene Heilung"] = {
23401,
23402,
},
["Wilde Magie"] = {
23410,
},
["Paralysieren"] = {
23414,
},
["Segen des Siphons"] = {
23418,
},
["Verdorbene Totems"] = {
23424,
23425,
},
["Höllenbestien beschwören"] = {
23426,
23427,
},
["Verdorbene Waffe"] = {
23436,
},
["Seelensplitter herstellen"] = {
23464,
},
["Gesundheitsstein herstellen (schwach)"] = {
23517,
23518,
23519,
},
["Gesundheitsstein herstellen (gering)"] = {
23520,
23521,
23522,
},
["Versammlungssteinbeschwörung"] = {
23598,
},
["Wirbelnder Nether"] = {
1237317,
},
["Sayges dunkles Schicksal der Stärke"] = {
23735,
1304782,
},
["Sayges dunkles Schicksal der Beweglichkeit"] = {
23736,
1304780,
},
["Sayges dunkles Schicksal der Ausdauer"] = {
23737,
1304778,
},
["Sayges dunkles Schicksal der Willenskraft"] = {
23738,
1304775,
},
["Meister der Dämonologie"] = {
23759,
23760,
23761,
23762,
23784,
23785,
23830,
23831,
23832,
427739,
1214098,
1214100,
1214101,
1214102,
},
["Sayges dunkles Schicksal der Intelligenz"] = {
23766,
1304772,
},
["Sayges dunkles Schicksal der Rüstung"] = {
23767,
1304771,
},
["Sayges dunkles Schicksal des Schadens"] = {
23768,
1304769,
},
["Sayges dunkles Schicksal des Widerstands"] = {
23769,
1304767,
},
["Gesundheitsstein herstellen (groß)"] = {
23816,
23817,
23818,
},
["Gedankenerschöpfung"] = {
23958,
28727,
29051,
},
["Geistexplosion"] = {
24050,
24051,
},
["Voodoogeist beschwören"] = {
24052,
},
["Eier ausbrüten"] = {
24083,
},
["Gehirnwäsche"] = {
24261,
},
["Totem der Gehirnwäsche beschwören"] = {
24262,
},
["Irrbilder von Jin'do"] = {
24306,
},
["Schemengestalt von Jin'do beschwören"] = {
24308,
},
["Bluttrinker"] = {
24324,
},
["Verdorbenes Blut"] = {
24328,
444253,
444255,
444261,
444273,
444280,
444284,
444285,
444286,
444290,
444291,
469105,
469110,
469114,
469115,
},
["Arkanwiderstand"] = {
28770,
},
["Blutrichter"] = {
24617,
},
["Wahnsinnige Leerwandler beschwören"] = {
24622,
},
["Van'Cleef beschwören"] = {
24623,
},
["Mutanus den Verschlinger beschwören"] = {
24624,
},
["Aku'mai beschwören"] = {
24625,
},
["Kanonenmeister Willey beschwören"] = {
24626,
},
["Postmeister Malown beschwören"] = {
24627,
},
["Amnennar den Kältebringer beschwören"] = {
24628,
},
["Geisterschatten beschwören"] = {
24810,
1213998,
1214003,
},
["Geist anlocken"] = {
24811,
1213996,
1214002,
},
["Schattenblitzwirbel"] = {
24820,
24821,
24822,
24823,
24834,
24835,
24836,
24837,
24838,
1213997,
},
["Schwarzer Saphir"] = {
24893,
},
["Verderbnis der Erde"] = {
24910,
},
["Frostgrab"] = {
367718,
},
["Schattenschwäche"] = {
25183,
},
["Schwingen der Verzweiflung"] = {
25260,
},
["Mana absaugen"] = {
25755,
},
["Gedankenzersplitterung"] = {
25774,
},
["Seelenkorruption"] = {
25805,
},
["Alptraumkreatur"] = {
25806,
},
["Furchterregendes Kreischen"] = {
25815,
},
["Aura der Furcht"] = {
25820,
26641,
28313,
28315,
1294620,
},
["Dunkles Starren"] = {
26029,
},
["Verringerte Schattenblitzkosten des Verdammnisrufers"] = {
26117,
},
["Zauberschadensbonus des Sturmrufers"] = {
26119,
},
["Entweiht"] = {
27177,
},
["Entweihen"] = {
27178,
27183,
27192,
27193,
27194,
27195,
27196,
27197,
27198,
27199,
27200,
},
["Schattenwut"] = {
27286,
},
["Heiligwiderstand"] = {
27536,
1215513,
},
["Baron Rivendares Seelenentzug"] = {
27640,
},
["Knochendiener beschwören"] = {
27687,
27690,
27691,
27692,
27693,
},
["Knochenschild"] = {
27688,
},
["Knochenmagier beschwören"] = {
27695,
27696,
27697,
27698,
27699,
},
["Schattenspalt"] = {
27810,
},
["Leerenschlag"] = {
27812,
467839,
467840,
467841,
},
["Geißelstoß"] = {
28265,
},
["Sargeras Odem"] = {
28342,
28352,
},
["Schleier der Dunkelheit"] = {
28350,
1236265,
1236339,
},
["Geister von Naxxramas beschwören"] = {
28389,
},
["Ketten von Kel'Thuzad"] = {
28408,
28409,
28410,
},
["Aura der Pein"] = {
28413,
},
["Schattenexplosion"] = {
28447,
},
["Dunkler Schlag"] = {
28457,
28458,
},
["Test Curse of Agony"] = {
28608,
},
["Elementarverwundbarkeit"] = {
28772,
},
["Mal"] = {
28836,
},
["Zone der Leere"] = {
28863,
431681,
431688,
431690,
1238785,
1238926,
},
["Verzehrung"] = {
28865,
1239256,
},
["Lichohrfeige"] = {
28873,
},
["Geist von Mograine beschwören"] = {
28928,
},
["Geist von Blaumeux beschwören"] = {
28931,
},
["Geist von Korth'azz beschwören"] = {
28932,
},
["Geist von Zeliek beschwören"] = {
28934,
},
["Maibaum"] = {
29134,
29160,
},
["Stygischer Griff"] = {
29164,
1219270,
1220520,
},
["Gedankenverneblung"] = {
29184,
29185,
29194,
29195,
29196,
29197,
29198,
29199,
29201,
},
["Unausweichliches Schicksal"] = {
29204,
438501,
},
["Fluch des Seuchenfürsten"] = {
29213,
},
["Zorn des Seuchenfürsten"] = {
29214,
},
["Kanalisierung von Kel'Thuzad"] = {
29422,
29423,
},
["Würgeseuche"] = {
30079,
30080,
30081,
},
["Beschworener Wichtel"] = {
30794,
},
["Beschworene Sukkubus"] = {
30795,
},
["Beschworener Leerwandler"] = {
30796,
},
["Beschworener Teufelsjäger"] = {
30797,
},
["Eigene Furcht"] = {
31365,
},
["Schattengeist"] = {
34433,
440054,
},
["Ihr seid ein Zombie!"] = {
43869,
},
["Zombie stirbt"] = {
61454,
},
["Beschworener Inkubus"] = {
366816,
},
["Obsidianatem"] = {
366994,
367000,
367003,
367007,
},
["Geschosstest"] = {
367674,
367675,
},
["Flammenfleck"] = {
367717,
},
["Schattenflammenblitz"] = {
367708,
367710,
},
["Obsidianblitz"] = {
367870,
367871,
367872,
},
["Blendende Asche"] = {
367873,
},
["Verderbter Schuss"] = {
367890,
},
["Verderbte Spule"] = {
368216,
},
["Verderbte Waffe"] = {
368228,
},
["Brandmal des Schattens"] = {
368519,
},
["Visionen des Wahnsinns"] = {
370066,
370067,
},
["Ritualdolch"] = {
370877,
},
["Vorsorgephylakterium"] = {
370417,
},
["Verderbter Wetzstein"] = {
370575,
},
["Essenz von C'Thun"] = {
370767,
},
["[DNT] Essence of C'Thun"] = {
370961,
},
["Diener des Chaos"] = {
371206,
},
["Schattenwort: Tod"] = {
401955,
401962,
1309595,
1309598,
1309633,
1309635,
1309636,
},
["Kriechende Schatten"] = {
401990,
401991,
},
["Schwarz"] = {
402368,
},
["Vampirberührung"] = {
402668,
402779,
},
["Auge der Leere"] = {
402789,
426506,
},
["Fluch der Schatten"] = {
402791,
},
["Homunculi"] = {
402799,
402801,
402802,
426502,
426503,
426504,
},
["Erodieren"] = {
402818,
},
["Geißelung"] = {
402906,
},
["Heimsuchung"] = {
403501,
403506,
434001,
1269554,
1269872,
1293693,
1293694,
},
["Chaosblitz"] = {
403629,
},
["Schattenspalten"] = {
403835,
403839,
403840,
403841,
403842,
403843,
403844,
403848,
403851,
403852,
1219099,
1238307,
},
["Inspirationsvorbild"] = {
407880,
407881,
},
["Blutopfer"] = {
1294645,
},
["Runenlegen"] = {
409064,
435450,
448995,
461272,
461333,
462504,
462509,
},
["Schmerz und Leid"] = {
409076,
},
["Fluch von Blackfathom"] = {
411956,
411973,
411978,
},
["Schattengeschoss"] = {
411990,
411991,
411992,
411995,
412009,
413052,
426069,
426070,
426197,
426198,
426199,
426496,
426498,
1238315,
1238316,
1238317,
1238318,
1238319,
1238910,
1238912,
},
["Schattenhieb"] = {
412072,
412079,
412080,
1231011,
},
["Leerenermächtigung"] = {
412114,
412248,
412296,
412421,
412443,
413045,
429329,
430587,
},
["Marsch der Murlocs"] = {
412270,
412272,
412427,
412456,
412466,
},
["Immerwährende Gebrechen"] = {
412698,
},
["Unterbrechen"] = {
412787,
},
["Infernalischer Schlag"] = {
412790,
},
["Tanz des Tückischen"] = {
412798,
},
["Gedankenexplosion"] = {
413259,
},
["Gedankenbrand"] = {
413260,
},
["Brennen"] = {
1227180,
},
["Schleichender Nachtmahr"] = {
447585,
},
["Schattenwache"] = {
421248,
466219,
466266,
},
["Verfluchte Entdeckung"] = {
421322,
},
["Willkürlicher Ausbruch"] = {
423253,
},
["Pest der Leere"] = {
425204,
},
["Kugeln des Schattens"] = {
425234,
460750,
},
["Kugeln des Schattens, visuell 2"] = {
425236,
460751,
},
["Kugeln des Schattens, visuell 3"] = {
425237,
460752,
},
["Schattenhafte Ketten"] = {
425239,
425265,
426494,
426495,
},
["Traumfresser"] = {
425462,
},
["Dämonische Anmut"] = {
425463,
430025,
},
["Zerlegen"] = {
435467,
442206,
},
["Verängstigt"] = {
425891,
},
["Anrufung"] = {
426241,
426246,
426247,
426331,
454197,
454427,
},
["Grimoire der Synergie"] = {
426303,
},
["Trugbild bannen"] = {
426429,
},
["Manifestierende Träume"] = {
426487,
426489,
},
["Nichts als Schmerz"] = {
426764,
},
["Fluch der Verwundbarkeit"] = {
427143,
},
["Pandemie"] = {
427712,
},
["Pyrolyse"] = {
427713,
},
["Instabiles Gebrechen"] = {
427717,
427719,
1219436,
1242971,
1242972,
},
["Teufelswache beschwören"] = {
427733,
427748,
},
["Beschworene Teufelswache"] = {
427735,
},
["Seelenqual"] = {
427742,
},
["Läuterungspfütze"] = {
427751,
},
["Erdrückende Dunkelheit"] = {
427774,
},
["Sickernde Schatten"] = {
428482,
},
["Elementare Instabilität"] = {
429390,
},
["Ätzbecken"] = {
428733,
},
["Leerenreißzahn"] = {
429353,
},
["Schattenpfütze"] = {
429391,
429394,
},
["Zweig der Schatten"] = {
429407,
},
["Gedankenstachel"] = {
431655,
},
["Verzweiflung"] = {
431670,
},
["Ritualopfer"] = {
432106,
},
["Kanalisierung"] = {
432330,
432439,
438262,
},
["Spiegelbild"] = {
433918,
},
["Schattenritual der Opferung"] = {
434869,
469010,
},
["Blutgebundenes Opfer"] = {
436343,
},
["Blutnova"] = {
436346,
444050,
},
["Blutrefugiumsopfer"] = {
436372,
},
["Blutsturmopfer"] = {
436380,
},
["Blutlichtopfergabe"] = {
436382,
},
["Blutsturm"] = {
436413,
},
["Blutstrang"] = {
436471,
},
["Höllenbestieneinschlag"] = {
436479,
},
["Verteidigungsprotokoll: Auf Nimmerwiedersehen"] = {
436534,
},
["Seelenernte"] = {
1242853,
},
["Portal der Beschwörung"] = {
437311,
},
["Wandelnder Alptraum"] = {
437398,
},
["Aasschwarm"] = {
437475,
437479,
1231836,
1231838,
1234722,
1234809,
},
["Kreischende Furcht"] = {
437532,
1231885,
},
["Die Schwachen ausbeuten"] = {
437648,
1231645,
},
["Unterdrückende Finsternis"] = {
437739,
1231777,
},
["Tödliche Peitsche"] = {
437847,
},
["Peinigende Schwäche"] = {
437868,
},
["Schattenpredigt: Schmerz"] = {
437927,
},
["Höllische Rüstung"] = {
440882,
},
["Mal des Chaos"] = {
461615,
},
["Blubberndes Blut"] = {
443940,
443953,
},
["Geisterketten"] = {
443964,
443975,
},
["Furchterregendes Heulen"] = {
443990,
},
["Wahnsinn"] = {
444039,
},
["Blut abzapfen"] = {
444132,
},
["Skelettartig"] = {
444165,
},
["Mit Wahnsinn schlagen"] = {
445080,
},
["Glühender Wahnsinn"] = {
445081,
},
["Wiederkehrender Alptraum"] = {
445867,
},
["Auge von Ysera"] = {
445870,
},
["Düsternis"] = {
445875,
447578,
447579,
447580,
447581,
460725,
460726,
460727,
460728,
},
["Instabiles Fass"] = {
445940,
},
["An Eurer Angst laben"] = {
446090,
},
["Aura des paralysierenden Schreckens"] = {
446091,
},
["Der Alptraum"] = {
446093,
},
["Blutzeremonie der Atal'ai"] = {
449414,
449420,
},
["Ungebundene Seele"] = {
446287,
},
["Leidvolles Verwelken"] = {
446292,
},
["Blinzelgeschoss"] = {
446295,
},
["Tote aufwecken"] = {
446296,
447588,
447890,
448779,
},
["Vertrautes Chaos"] = {
446299,
},
["Traumwelten entwerfen"] = {
446301,
},
["Dreifachblitz"] = {
448574,
},
["Echos des Wahnsinns"] = {
446528,
},
["Echos des Irrsinns"] = {
446541,
},
["Echos des Verkommenen"] = {
446572,
},
["Verseuchter Schuss"] = {
446573,
},
["Echos des Schreckens"] = {
446577,
},
["Traumernte"] = {
448642,
448653,
},
["Echos der Furcht"] = {
446597,
},
["Echos der Verdammten"] = {
446618,
},
["Echos des Verderbten"] = {
446630,
},
["Ruf der Arena"] = {
446722,
},
["Durst nach Blut"] = {
446725,
},
["Visual Effect (DNT)"] = {
447947,
},
["Fluch der Verdammnis"] = {
449432,
},
["Böswilligkeit"] = {
449920,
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
["Schmerzensdurst"] = {
457573,
},
["Ewige Mitternacht"] = {
458590,
458872,
458877,
458878,
466169,
466255,
1235190,
},
["Laschenkurbel verstärken"] = {
459197,
},
["Doppeldruckapparat beugen"] = {
459198,
462467,
},
["Sicherungssperre des Rundumfeldsystems"] = {
459200,
},
["Schattenritual der großen Opferung"] = {
459837,
459845,
},
["Kel'Thuzads Schutz"] = {
460362,
},
["Nethernova"] = {
460401,
},
["Abgrundaura"] = {
460402,
},
["Schattenflammenfuror"] = {
461252,
},
["Rauch"] = {
467801,
},
["Willen ausnutzen"] = {
467632,
},
["Aufhören!"] = {
467748,
},
["Los!"] = {
467766,
},
["Seelenessenz"] = {
468062,
},
["Heimtückischer Stoß"] = {
468076,
},
["Dämonische Zerstörung"] = {
468543,
},
["Sense des Chaos"] = {
469220,
1219101,
},
["Leerenwandeln"] = {
469224,
},
["Verführung der Schatten"] = {
469225,
},
["Von Teufeln gejagt"] = {
469227,
469228,
},
["Jäger des Chaos"] = {
469229,
},
["Dämonische Ägide"] = {
470279,
},
["Umbralschlitzer"] = {
470280,
1222570,
},
["Bindender Schatten"] = {
470457,
470458,
470462,
1222206,
1222361,
1222362,
},
["(DNT) Darkness Test"] = {
471513,
},
["(DNT) Darkness Test - Fog of War"] = {
471514,
},
["Dunkles Schicksal des Schadens"] = {
473450,
},
["Feuerwasserkessel"] = {
1217520,
1217545,
},
["Schatten"] = {
474565,
1293816,
},
["Fluch der Verzweiflung"] = {
1213256,
1214956,
},
["Fluch des Verfalls"] = {
1220926,
},
["[DNT] Blinding Admiration"] = {
1215743,
1217289,
},
["Blendende Bewunderung"] = {
1215744,
1215745,
},
["Drückende Finsternis"] = {
1221278,
},
["Warlock Pet Healup [DNT]"] = {
1217350,
},
["Teuflische Durchdringung"] = {
1217424,
},
["Der rote Tod"] = {
1217694,
},
["Ruhe"] = {
1218091,
},
["Lebendige Dunkelheit"] = {
1218366,
1236340,
},
["Schattenausbruch"] = {
1219024,
},
["Blutseuche"] = {
1219121,
},
["Frostfieber"] = {
1219124,
},
["Mal des Blutes"] = {
1219153,
1219161,
},
["Erdrückende Verzweiflung"] = {
1219243,
},
["Einhüllende Finsternis"] = {
1219397,
},
["Haschende Geister"] = {
1219741,
1219744,
1219814,
1224315,
},
["Anstürmende dunkle Reiter"] = {
1220715,
1220900,
1223264,
1223266,
},
["Körperlosen Geist sichern"] = {
1220908,
},
["Illusion der Folter"] = {
1220912,
1220913,
1220928,
1220929,
1221134,
1221136,
1221427,
1227268,
},
["Nekrotischer Hauch"] = {
1220920,
1220922,
1220924,
},
["Überwältigender Schrecken"] = {
1220921,
},
["Astralangriff"] = {
1220938,
},
["Verschnaufpause"] = {
1221076,
},
["Furchteinflößende Lehre"] = {
1221571,
},
["Verdammnis"] = {
1221577,
},
["Mal des Meisters"] = {
1221578,
},
["Letzte Riten"] = {
1223048,
},
["[DNT] Torment's Rage"] = {
1224324,
},
["Dämonische Energien"] = {
1243028,
},
["Omen der Verwüstung"] = {
1243339,
},
["Nekrotische Aura"] = {
1225419,
},
["Unvergänglicher Schmerz"] = {
1225484,
},
["Schneller als der Tod"] = {
1262243,
1262307,
1262309,
1262310,
1262312,
1262315,
1262316,
1262317,
},
["Reagenzwirtschaft"] = {
1262636,
1262638,
1262643,
1262647,
1262650,
1262654,
1262662,
},
["Schnöder Mammon"] = {
1227207,
},
["Aassalve"] = {
1227421,
},
["Ziel erfassen"] = {
1228000,
},
["Ziel erfassen 2"] = {
1228001,
},
["Göttliche Reichweite"] = {
1228008,
},
["Schatten des Todes"] = {
1228237,
},
["Schlafen"] = {
1326114,
},
["Auslöschen"] = {
1230206,
},
["Gut festhalten"] = {
1230579,
1230647,
},
["Blutflamme"] = {
1230716,
1230809,
},
["Teufelsdämpfe"] = {
1230992,
},
["Qualvolle Zurechtweisung"] = {
1231010,
},
["Dunkelzeichenklinge"] = {
1231027,
1235705,
1235708,
},
["Gelüftete Geheimnisse"] = {
1231095,
1231273,
},
["Gesetze erlassen"] = {
1231399,
},
["Fluch der Scham"] = {
1231509,
},
["Fäulniskrankheit"] = {
1231580,
},
["Ertränkendes Flachwasser"] = {
1231592,
},
["Verlockung des Flachwassers"] = {
1231594,
},
["Aschewelle"] = {
1231654,
},
["Exitus"] = {
1231651,
},
["Willensstarker Schattenblitz"] = {
1243090,
},
["Stechender Schatten"] = {
1238322,
},
["Teufelsholz"] = {
1240692,
},
["Teufelsflammen"] = {
1240710,
},
["Unterbrochen"] = {
1241057,
},
["Erntefluch"] = {
1242913,
},
["Wiederaufgewerteter Schattenblitz"] = {
1243064,
},
["Willkürlicher Schattenblitz"] = {
1243067,
},
["Willkommener Schattenblitz"] = {
1243068,
},
["Widertauglicher Schattenblitz"] = {
1243070,
},
["Widersinniger Schattenblitz"] = {
1243071,
},
["Wimmelnder Schattenblitz"] = {
1243072,
},
["Widerlicher Schattenblitz"] = {
1243073,
},
["Wichtiger Schattenblitz"] = {
1243074,
},
["Widersprüchlicher Schattenblitz"] = {
1243076,
},
["Widerspenstiger Schattenblitz"] = {
1243077,
},
["Wartender Schattenblitz"] = {
1243079,
},
["Wirkungsvoller Schattenblitz"] = {
1243080,
},
["Widerstrebender Schattenblitz"] = {
1243081,
},
["Wirkungsloser Schattenblitz"] = {
1243082,
},
["Witziger Schattenblitz"] = {
1243083,
},
["Wiederholter Schattenblitz"] = {
1243084,
},
["Wilder Schattenblitz"] = {
1243088,
},
["Wirrer Schattenblitz"] = {
1243089,
},
["Schwächen"] = {
1243229,
1290040,
},
["Flüchten"] = {
1243419,
1270031,
1282693,
},
["Besorgt"] = {
1243461,
},
["Fluch des Heiligen"] = {
1244967,
},
["Alptraumhafte Detonation"] = {
1246362,
1246364,
1246365,
1246367,
},
["FX Test Aura"] = {
1248633,
},
["Beschwörungsdesorientierung"] = {
1249755,
},
["Furchtsam"] = {
1249834,
},
["Rissportal"] = {
1249845,
1308461,
},
["Nethergriff"] = {
1249950,
1250419,
},
["Fliegt davon!"] = {
1257055,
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
["Menhirstudium"] = {
1258447,
},
["Totenbeschwörung"] = {
1302109,
},
["Portal öffnen"] = {
1259412,
},
["Berührung des Grabes"] = {
1260198,
},
["Mod Pet Spell Power Test"] = {
1260248,
},
["Faulende Spucke"] = {
1263738,
},
["Markiert"] = {
1263807,
},
["Entdeckung"] = {
1263808,
},
["Bürde des Kriegs"] = {
1263998,
1263999,
},
["Vierfachkopter"] = {
1264001,
},
["Erscheinung"] = {
1264530,
1266050,
1269135,
},
["Arkane Animation"] = {
1268813,
},
["Verschleiernder Blitz"] = {
1269404,
},
["Schriller Schrei"] = {
1269546,
},
["Seelenreißen"] = {
1269555,
1286298,
1286299,
},
["Fragmentierte Seele"] = {
1269557,
},
["Seelenbindung"] = {
1270498,
},
["Verlangsamungsbegrenzung"] = {
1270593,
},
["Umbralfeuer"] = {
1270651,
},
["Umbralverfall"] = {
1271007,
},
["Umbralausstoß"] = {
1271008,
},
["Umbralentlüftung"] = {
1271047,
},
["Umbralmarkierung"] = {
1271352,
1294874,
},
["Umbralkollaps"] = {
1271567,
1294914,
1294915,
1294929,
},
["Nervenzerreißender Nebel"] = {
1271816,
},
["Leylinienkonvergenz"] = {
1271952,
},
["Elementarkonvergenz"] = {
1271953,
},
["Zwielichtermächtigung"] = {
1286699,
1322318,
},
["Spektrales Verwunden"] = {
1288462,
},
["[DNT] Shadow Bolt Visual"] = {
1288793,
},
["Schattenschlot"] = {
1289431,
1289433,
},
["Gequälter Verstand"] = {
1289435,
},
["Erblühende Fäulnis"] = {
1289531,
1289532,
},
["Anvilmars Fluch"] = {
1292602,
},
["Verfluchtes Murlocauge"] = {
1292675,
},
["Grimmiger Fetisch"] = {
1293308,
},
["Dämonisches Brandmal"] = {
1293696,
1293697,
},
["Nebelfäulnis"] = {
1293928,
},
["Singularität"] = {
1293989,
1293991,
},
["Schattenpeitsche"] = {
1294431,
},
["Thekas letzter Atemzug"] = {
1294626,
},
["Umbraldurchdringung"] = {
1294692,
},
["Gravitationstrichter"] = {
1294928,
},
["Transplanare Dislokation"] = {
1296330,
},
["Zephras Cosmetic Vortex"] = {
1296344,
},
["Entzug des Totenbeschwörers"] = {
1299735,
},
["Woge der Totengebeine"] = {
1299746,
},
["Angekettete Essenz"] = {
1300241,
},
["Mondschatten"] = {
1300437,
},
["Lähmende Furcht"] = {
1300784,
},
["Schwarm beschwören"] = {
1302760,
},
["Fluch der Twilight"] = {
1305819,
},
["Bollwerk der verlorenen Jahreszeiten"] = {
1306678,
1306679,
},
["Seelenriss"] = {
1307288,
},
["Linker Hauer von Umbrinoth"] = {
1309321,
},
["Rechter Hauer von Umbrinoth"] = {
1309323,
},
["Verderbte Heilung"] = {
1310993,
},
["Peitsche des dunklen Reiters"] = {
1315077,
1330858,
},
["Passiver Schaden über Zeit"] = {
1315859,
},
["Zermürben"] = {
1316697,
},
["Emblem der drachischen Macht"] = {
1318930,
},
["Anpassung der Kreatur-Zaubertrefferchance"] = {
1319206,
},
["Anpassung des Kreatur-Tempos"] = {
1319446,
},
["Fäulnisheilung"] = {
1321586,
},
["Leichenhacker"] = {
1322305,
},
["Fluch der Verwüstung"] = {
1324473,
},
["Balnazzar-Verwandlung"] = {
1326154,
},
["Dunkle Inspiration"] = {
1326168,
},
["Hoggers Ketten"] = {
1326548,
1326550,
},
["Leerenblitz"] = {
1327241,
},
["Konvertieren"] = {
1280259,
},
["Furchteinflößendes Heulen"] = {
1282071,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
