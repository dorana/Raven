local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Todesberührung"] = {
5,
},
["Blizzard"] = {
10,
6141,
},
["Manasauger"] = {
1292706,
},
["Machtwort: Schild"] = {
17,
592,
600,
3747,
6065,
6066,
},
["Betäuben"] = {
56,
17308,
23454,
436473,
461579,
461628,
},
["Sprint (TEST)"] = {
47,
},
["Meucheln"] = {
25300,
},
["Tempo"] = {
65,
2379,
14530,
22863,
460455,
},
["Geringe Unsichtbarkeit"] = {
66,
3680,
20408,
},
["Heldenhafter Stoß"] = {
25286,
},
["Verkrüppeln"] = {
89,
18381,
},
["Zerstückeln"] = {
1324687,
},
["Zeitsprung"] = {
463001,
1221794,
},
["Eisketten"] = {
113,
512,
},
["Frostblitz"] = {
116,
205,
837,
7322,
13439,
25304,
1293790,
1298416,
},
["Verwandlung"] = {
28271,
28272,
434754,
},
["Frostnova"] = {
122,
865,
6131,
463448,
},
["Auge von Kilrogg"] = {
126,
},
["Zauberstein"] = {
1237152,
1237156,
1237159,
},
["Langsamer Fall"] = {
130,
12438,
},
["Wasseratmung"] = {
131,
7178,
11789,
1320643,
1324752,
},
["Unsichtbarkeit entdecken"] = {
132,
2970,
},
["Feuerball"] = {
133,
143,
145,
3140,
10578,
13438,
15662,
16413,
16415,
18082,
18199,
18796,
21159,
21162,
25306,
460342,
1299850,
},
["Feuerschild"] = {
11350,
20322,
20323,
20324,
20326,
20327,
},
["Erneuerung"] = {
139,
6074,
6075,
6076,
6077,
6078,
25315,
},
["Frostrüstung"] = {
7300,
7301,
},
["Verderbnis"] = {
172,
6222,
6223,
13530,
16985,
17510,
18088,
18656,
25311,
},
["Verlangsamen"] = {
246,
6146,
},
["Skelett beschwören"] = {
17490,
},
["Area Death (TEST)"] = {
265,
},
["Blitzschlagschild"] = {
324,
325,
905,
945,
},
["Welle der Heilung"] = {
332,
547,
913,
939,
959,
25357,
},
["Wucherwurzeln"] = {
339,
1062,
5195,
5196,
9852,
9853,
},
["Feuerbrand"] = {
707,
1094,
2941,
21142,
25309,
460335,
1316865,
},
["Spott"] = {
355,
},
["Reinigen"] = {
370,
},
["Blitzschlag"] = {
403,
529,
548,
915,
943,
13482,
13527,
14119,
18081,
18089,
19874,
23592,
23686,
434842,
1213417,
1292679,
1292851,
},
["Kettenblitzschlag"] = {
421,
16921,
21179,
461686,
461687,
463641,
463946,
468671,
},
["Trinken"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
29007,
468767,
1330734,
},
["Essen"] = {
433,
434,
435,
1127,
1129,
1131,
2639,
5004,
5007,
6410,
7737,
10256,
24005,
24707,
24869,
25660,
29008,
29073,
470362,
470369,
1225769,
1225771,
1225772,
1302229,
},
["Mana wiederherstellen"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
},
["Heiltrank"] = {
439,
440,
441,
2024,
4042,
17534,
450106,
450107,
},
["Braunes Pferd"] = {
458,
},
["Grauer Wolf"] = {
459,
},
["Aura der Hingabe"] = {
17232,
},
["Dornen"] = {
467,
782,
1075,
15438,
1213813,
1213816,
1312955,
},
["Schimmel"] = {
468,
16083,
},
["Rappe"] = {
470,
},
["Palomino-Hengst"] = {
471,
16082,
},
["Schecke"] = {
472,
},
["Ungeschick"] = {
5917,
},
["Geringen Fluch aufheben"] = {
475,
},
["Frostschild"] = {
476,
490,
6642,
},
["Wasserelementar"] = {
481,
766,
},
["Khadgars Öffnung"] = {
491,
857,
1302297,
},
["Göttlicher Schutz"] = {
498,
5573,
},
["Eisrüstung"] = {
7302,
7320,
},
["Geisterwolf"] = {
519,
2645,
},
["Vergiftung heilen"] = {
526,
26677,
},
["Magiebannung"] = {
527,
988,
16908,
},
["Krankheit heilen"] = {
528,
2870,
},
["Bezauberung (Besitz ergreifen)"] = {
530,
},
["Unerschütterlicher Wille"] = {
533,
575,
910,
},
["Schmelzschlag"] = {
534,
561,
900,
924,
952,
},
["Unsterbliche Stärke"] = {
537,
567,
},
["Krankheit neutralisieren"] = {
2871,
},
["Feuerwiderstand"] = {
541,
4057,
},
["Feuerzauberschutz"] = {
543,
},
["Wasserwandeln"] = {
546,
11319,
1299351,
},
["Gift neutralisieren"] = {
550,
},
["Krankheit aufheben"] = {
552,
},
["Astraler Rückruf"] = {
556,
},
["Geisterrüstung"] = {
560,
902,
},
["Erlösung"] = {
574,
7328,
},
["Schwarzer Wolf"] = {
578,
},
["Roter Wolf"] = {
579,
16080,
},
["Großer Waldwolf"] = {
580,
},
["Winterwolf"] = {
581,
},
["Heilige Pein"] = {
1299631,
1326019,
},
["Verblassen"] = {
1292765,
},
["Essen herbeizaubern"] = {
587,
597,
990,
6129,
8736,
28612,
},
["Inneres Feuer"] = {
588,
602,
1006,
},
["Schattenwort: Schmerz"] = {
589,
594,
970,
992,
2767,
},
["Göttliche Pein"] = {
591,
598,
984,
1004,
6060,
},
["Gebet der Heilung"] = {
596,
996,
25316,
},
["Omen der Verdammnis"] = {
603,
},
["Magie dämpfen"] = {
604,
},
["Gedankenkontrolle"] = {
605,
},
["Gedankenverfall"] = {
606,
},
["Heiliges Schmettern"] = {
13519,
},
["Geringes Heilen"] = {
2052,
2053,
},
["Schattenwort: Ungeschick"] = {
614,
999,
},
["Siegel der Macht"] = {
626,
653,
662,
},
["Heiliges Licht"] = {
639,
647,
1026,
1042,
3472,
25292,
},
["Gottesschild"] = {
642,
1020,
},
["Siedeblut"] = {
650,
655,
661,
},
["Großen Gesundheitsstein herstellen"] = {
657,
},
["Furcht"] = {
5782,
6213,
6215,
},
["Elixier der schwachen Verteidigung"] = {
673,
},
["Entwaffnen"] = {
11879,
13534,
},
["Schattenblitz"] = {
695,
705,
1088,
7617,
7619,
13440,
13480,
14106,
16408,
16409,
16784,
17483,
18138,
18205,
18211,
18214,
18217,
25307,
29626,
467740,
1292155,
1292158,
1293407,
1305398,
1312438,
},
["Dämonenhaut"] = {
696,
},
["Wichtel beschwören"] = {
1366,
},
["Blutsauger"] = {
689,
699,
709,
16375,
16414,
18084,
18815,
21170,
24585,
26693,
29155,
446317,
461683,
461684,
468184,
1213862,
1213874,
1214208,
1220711,
},
["Teufelsjäger beschwören"] = {
8176,
8712,
8717,
},
["Seelenstein herstellen"] = {
693,
},
["Leerwandler beschwören"] = {
1385,
7728,
9221,
9222,
25112,
},
["Schlaf"] = {
700,
1090,
3069,
9160,
448572,
461324,
},
["Feuerblitz"] = {
9233,
13441,
13442,
15599,
18086,
18112,
18833,
20270,
20312,
20313,
20314,
20315,
20316,
23267,
461695,
1292152,
1293980,
1300753,
1322295,
},
["Fluch der Schwäche"] = {
702,
1108,
6205,
8552,
},
["Dämonenrüstung"] = {
706,
1086,
},
["Sukkubus beschwören"] = {
1403,
8674,
9223,
9224,
},
["Inkubus beschwören"] = {
366881,
366894,
366902,
},
["Gelassenheit"] = {
740,
461718,
},
["Gift"] = {
8313,
13518,
16400,
16401,
17511,
18077,
18197,
18203,
18208,
21952,
1291663,
1309315,
1317583,
},
["Erste Hilfe"] = {
746,
1159,
3267,
3268,
7926,
7927,
10838,
10839,
18608,
18610,
23567,
23568,
23569,
23696,
24412,
24413,
24414,
30020,
470345,
1290863,
1290865,
1290867,
},
["Lebenslinie"] = {
755,
3698,
3699,
3700,
},
["Feuerstein"] = {
758,
17945,
17947,
17949,
},
["Manaachat herbeizaubern"] = {
759,
},
["Feenfeuer"] = {
770,
778,
1070,
13424,
13752,
},
["Verwunden"] = {
17504,
21949,
1294426,
1300787,
1320808,
1320824,
},
["Verjüngung"] = {
774,
1058,
1430,
2090,
8070,
25299,
},
["Magie aufheben"] = {
776,
},
["Göttliche Flucht"] = {
789,
},
["Inbrunst"] = {
806,
},
["Einfaches Lagerfeuer"] = {
1307227,
},
["Meditation"] = {
1248756,
},
["Furchtlos"] = {
12733,
},
["Grüntee"] = {
833,
},
["Geringe Rüstung"] = {
834,
},
["Gezeiten-Glücksbringer"] = {
835,
},
["Astralgestalt"] = {
842,
3559,
469271,
},
["Verwandlung: Schaf"] = {
851,
},
["Siegel der Rechtschaffenheit"] = {
864,
3093,
3094,
},
["Exorzismus"] = {
879,
5614,
5615,
},
["Unsichtbarkeit"] = {
885,
11392,
440505,
},
["Inbrunst-Trank herstellen"] = {
898,
},
["Donnerknall"] = {
926,
6343,
13532,
},
["Heiliger Zauberschutz"] = {
936,
},
["Gedankenbombe"] = {
950,
},
["Astraler Gruppenrückruf"] = {
967,
},
["Heiligschutz"] = {
973,
17545,
},
["Schattenschutz"] = {
976,
7242,
17548,
},
["Omen der Pein"] = {
980,
1014,
6217,
},
["Schattenwort: Verwirrung"] = {
1003,
3086,
},
["Magie verstärken"] = {
1008,
},
["Segen des Schutzes"] = {
1022,
5599,
},
["Siegel des Furors"] = {
1037,
},
["Opferung"] = {
20381,
20382,
20383,
20384,
20385,
20386,
},
["Manatrichter"] = {
1101,
},
["Siegel der Weisheit"] = {
1105,
3713,
7327,
},
["Inferno"] = {
1122,
},
["Mal der Wildnis"] = {
1126,
5232,
5234,
6756,
},
["Kristallschutz"] = {
1138,
},
["Kaltauge"] = {
1139,
},
["Läutern"] = {
1152,
},
["Machtwort: Seelenstärke"] = {
1244,
1245,
2791,
},
["Frostwiderstand"] = {
4077,
},
["Aderlass"] = {
1454,
1455,
1456,
426754,
},
["Arkane Intelligenz"] = {
1459,
1460,
1461,
},
["Brennender Geist"] = {
3693,
},
["Wildtier zähmen"] = {
1277794,
1278028,
1278029,
},
["Laden"] = {
1538,
},
["Leuchtfeuer"] = {
10113,
},
["Benommen"] = {
13496,
},
["Wutanfall"] = {
12686,
446327,
},
["Levitieren"] = {
1706,
},
["Fluch der Sprachen"] = {
1714,
},
["Verstohlenheit"] = {
460228,
1300180,
},
["Raketenschlag"] = {
1940,
},
["Blinzeln"] = {
1953,
},
["Finte"] = {
25302,
},
["Schlangenbiss"] = {
25295,
},
["Auferstehung"] = {
2006,
2010,
},
["Geist der Ahnen"] = {
2008,
},
["Heilen"] = {
2054,
2055,
6063,
6064,
10577,
14053,
},
["Große Heilung"] = {
2060,
25314,
},
["Totem der Verbrennung"] = {
8200,
},
["Gedankensicht"] = {
2096,
},
["Ausweiden"] = {
31016,
},
["Flammenstoß"] = {
2120,
2121,
18816,
},
["Eiskälte"] = {
18799,
27867,
},
["Feuerschlag"] = {
2136,
2137,
2138,
29644,
461896,
1314069,
1316039,
},
["Gegenzauber"] = {
2139,
29443,
},
["Leichter Winterumhang"] = {
2156,
},
["Leichte Winterstiefel"] = {
2157,
},
["Feine Lederstiefel"] = {
2158,
},
["Weißes Lederwams"] = {
2163,
},
["Feine Lederhandschuhe"] = {
2164,
},
["Dunkle Ledertunika"] = {
2169,
},
["Elixier der geringen Beweglichkeit"] = {
2333,
},
["Elixier der schwachen Seelenstärke"] = {
2334,
},
["Hurtigkeitstrank"] = {
2335,
},
["Trunk der Sprachen"] = {
2336,
2365,
},
["Heiligtum"] = {
22850,
463105,
},
["Zauberstein herstellen"] = {
2362,
},
["Geringe Stärke"] = {
2367,
},
["Verjüngungstrank"] = {
2370,
22729,
},
["Geringe Beweglichkeit"] = {
2374,
},
["Geringe Intelligenz"] = {
3166,
},
["Gesundheit"] = {
2378,
},
["Widerstand"] = {
2380,
11364,
},
["Resistance (OLD)"] = {
2381,
},
["Rote Leinenrobe"] = {
2389,
},
["Graue Wollrobe"] = {
2403,
},
["Pastete aus Geiferzahnleber"] = {
2542,
},
["Westfall-Eintopf"] = {
2543,
},
["Gekochte Krebsschere"] = {
2545,
},
["Rotkammgulasch"] = {
2547,
},
["Saftige Schweinerippchen"] = {
2548,
},
["Gewürzter Wolfskebab"] = {
2549,
},
["Kochexperte"] = {
19886,
},
["Klinge schärfen"] = {
2828,
},
["Schock"] = {
2606,
2607,
2608,
2609,
2610,
26415,
1213355,
},
["Gewittersturm"] = {
3087,
3088,
3214,
},
["Runenverzierte Kupferbrustplatte"] = {
2667,
},
["Raue bronzene Armschienen"] = {
2671,
},
["Bronzene Brustplatte mit Versilberung"] = {
2673,
},
["Zerkracher"] = {
1218360,
},
["Fluch aufheben"] = {
2782,
3750,
},
["Eberrippchen in Biersauce"] = {
2795,
},
["Heiliger Zorn"] = {
2812,
},
["Tödliches Gift"] = {
2823,
},
["Tödliches Gift II"] = {
2824,
},
["DONOTREUSE"] = {
2826,
2827,
},
["Klinge schärfen II"] = {
2829,
},
["Klinge schärfen III"] = {
2830,
},
["Rüstung +8, Ausdauer +1"] = {
2831,
},
["Rüstung +16, Ausdauer +2"] = {
2832,
1254738,
},
["Schweres Rüstungsset"] = {
2833,
},
["Untote vertreiben"] = {
2878,
5627,
},
["Vergiftung aufheben"] = {
2893,
14253,
},
["Sternenfeuer"] = {
25298,
},
["Stalvans Fluch"] = {
13524,
},
["Stumpfe Waffe erweitern"] = {
3112,
},
["Stumpfe Waffe erweitern II"] = {
3113,
},
["Stumpfe Waffe erweitern III"] = {
3114,
},
["Beweglichkeit"] = {
3160,
8115,
8116,
8117,
11328,
12174,
},
["Stärke"] = {
3164,
8118,
8119,
8120,
12179,
},
["Intelligenz"] = {
8096,
8097,
8098,
12176,
},
["Unverwundbarkeit"] = {
3169,
},
["Schwaches Trollblutelixier"] = {
3219,
},
["Schwacher Magiewiderstandstrank"] = {
3172,
},
["Trank der Giftreinigung"] = {
3174,
},
["Begrenzter Unverwundbarkeitstrank"] = {
3175,
},
["Geringes Trollblutelixier"] = {
3222,
},
["Elixier der Ogerstärke"] = {
3188,
},
["Geist rufen"] = {
3218,
},
["Rüstung"] = {
3220,
8091,
8094,
8095,
11349,
12175,
},
["Trollblutelixier"] = {
3223,
3451,
},
["Elixier der schwachen Beweglichkeit"] = {
3230,
},
["QAEnchant Cloak +3 Agility"] = {
3231,
},
["Ghulgestalt"] = {
1220560,
},
["Tödlicher Bronzepoignard"] = {
3295,
},
["Mächtiger Eisenhammer"] = {
3297,
},
["Kupferne Kettenweste"] = {
3321,
},
["Edelsteinbesetzte Kupferstulpen"] = {
3325,
},
["Bronzene Schultern mit Versilberung"] = {
3330,
},
["Grüne Eisenstiefel"] = {
3334,
},
["Grüne Eisenstulpen"] = {
3336,
},
["Flammenpeitsche"] = {
27656,
462385,
},
["Reitgreif beschwören"] = {
3363,
},
["Öffnen"] = {
3366,
6249,
6658,
6802,
8917,
21248,
21288,
423632,
461679,
463320,
},
["Krokiliskensteak"] = {
3370,
},
["Blutwurst"] = {
3371,
},
["Murlocflossensuppe"] = {
3372,
},
["Krokiliskengumbo"] = {
3373,
},
["Seltsam schmeckendes Omelett"] = {
3376,
},
["Klebriger Spinnenkuchen"] = {
3377,
},
["Hauen"] = {
21919,
},
["Ätzgift"] = {
13526,
1292657,
},
["Großes Bärensteak"] = {
3397,
},
["Scharfe Löwenkoteletts"] = {
3398,
},
["Schmackhaftes Löwensteak"] = {
3399,
},
["Milde Schildkrötensuppe"] = {
3400,
},
["Rune des Öffnens"] = {
3407,
},
["Verkrüppelndes Gift"] = {
3408,
11202,
},
["Schattenöl"] = {
3449,
3594,
},
["Elixier der geringen Seelenstärke"] = {
3450,
},
["Trunk der Entdeckung geringer Unsichtbarkeit"] = {
3453,
},
["Frostöl"] = {
3454,
3595,
},
["Gehärtetes Eisenkurzschwert"] = {
3492,
},
["Jadeschlangenklinge"] = {
3493,
},
["Robuster Eisenschlägel"] = {
3494,
},
["Goldener Eisenzerstörer"] = {
3495,
},
["Mondstahlbreitschwert"] = {
3496,
439128,
},
["Frosttigerklinge"] = {
3497,
},
["Massive Eisenaxt"] = {
3498,
},
["Schattensichelaxt"] = {
3500,
},
["Goldene Schuppenhelmkappe"] = {
3503,
439126,
},
["Grüne Eisenschultern"] = {
3504,
},
["Goldene Schuppenschultern"] = {
3505,
439130,
},
["Goldene Schuppengamaschen"] = {
3507,
439132,
},
["Goldener Schuppenkürass"] = {
3511,
439124,
},
["Polierte Stahlstiefel"] = {
3513,
},
["Goldene Schuppenstiefel"] = {
3515,
439122,
},
["Segen des Heiligen Quells"] = {
3591,
},
["Leiden heilen"] = {
3592,
},
["Gesundheit II"] = {
3593,
},
["Yennikus Befreiung"] = {
3607,
},
["Maurys Fuß freigeben"] = {
3670,
},
["Fokussieren"] = {
3678,
},
["Siegel der Abrechnung"] = {
3694,
3695,
},
["Qual"] = {
20317,
20377,
20378,
20379,
20380,
446390,
450109,
},
["Fangzahn von Gahz'rilla"] = {
3742,
},
["Grüne Wolltasche"] = {
3758,
},
["Lederweste des Hügelwächters"] = {
3762,
},
["Dunkle Lederhandschuhe"] = {
3765,
},
["Gürtel des Hügelwächters"] = {
3767,
},
["Dunkle Lederschultern"] = {
3769,
},
["Barbarische Handschuhe"] = {
3771,
},
["Grüne Lederrüstung"] = {
3772,
},
["Wächterrüstung"] = {
3773,
},
["Wächtergürtel"] = {
3775,
439112,
},
["Wächterlederarmschienen"] = {
3777,
439110,
},
["Edelsteinbesetzter Ledergürtel"] = {
3778,
},
["Barbarischer Gürtel"] = {
3779,
},
["Giftwolke"] = {
11790,
435169,
},
["Schwerer Wollumhang"] = {
3844,
},
["Rote Wollstiefel"] = {
3847,
},
["Verstärkte Wollschultern"] = {
3849,
},
["Phönixhose"] = {
3851,
},
["Azurblaue Seidenhandschuhe"] = {
3854,
},
["Spinnenseidenslipper"] = {
3856,
},
["Verzaubererkutte"] = {
3857,
},
["Schattenkapuze"] = {
3858,
},
["Stiefel des Verzauberers"] = {
3860,
439097,
},
["Eisiger Umhang"] = {
3862,
},
["Spinnengürtel"] = {
3863,
},
["Sternengürtel"] = {
3864,
},
["Phönixhandschuhe"] = {
3868,
},
["Hellgelbes Hemd"] = {
3869,
},
["Dunkles Seidenhemd"] = {
3870,
},
["Dunkellilanes Seidenhemd"] = {
3872,
},
["Schwarzes Schwadroneurshemd"] = {
3873,
},
["Raues Dynamit"] = {
4054,
},
["Raue Kupferbombe"] = {
4064,
},
["Mechanisches Eichhörnchen"] = {
3928,
4055,
},
["Grobes Dynamit"] = {
4061,
},
["Zielattrappe"] = {
4071,
},
["Kleine Zephyriumladung"] = {
3933,
4056,
},
["Große Kupferbombe"] = {
4065,
},
["Liebevoll hergestelltes Schießeisen"] = {
3939,
},
["Schattenschutzbrille"] = {
3940,
},
["Kleine Bronzebombe"] = {
4066,
},
["Flammendeflektor"] = {
3944,
},
["Schweres Dynamit"] = {
4062,
},
["Große Bronzebombe"] = {
4067,
},
["Schwacher Rekombobulator"] = {
3952,
},
["Mondsichtgewehr"] = {
3954,
},
["Explodierendes Schaf"] = {
4074,
},
["Eisdeflektor"] = {
3957,
},
["Diskombobulatorstrahl"] = {
3959,
},
["Tragbarer bronzener Mörser"] = {
3960,
},
["Eisengranate"] = {
4068,
},
["Hochentwickelte Zielattrappe"] = {
4072,
},
["Handwerkermonokel"] = {
3966,
},
["Große Eisenbombe"] = {
4069,
},
["Goblin-Landmine"] = {
3968,
4100,
},
["Mechanischer Drachling"] = {
3969,
4073,
23076,
},
["Gnomisches Verbergungsgerät"] = {
3971,
},
["Große Zephyriumladung"] = {
3972,
4075,
},
["Kunstloses Zielfernrohr"] = {
3974,
},
["Standardzielfernrohr"] = {
3975,
},
["Genaues Zielfernrohr"] = {
3976,
3979,
},
["Diskombobulieren"] = {
4060,
},
["Kompakter Ernteschnitter"] = {
4078,
},
["Verbergen"] = {
4079,
},
["Gegrillter Bussardflügel"] = {
4094,
},
["Raptorbalgharnisch"] = {
4096,
},
["Raptorbalggürtel"] = {
4097,
},
["Brennenden Verbannten verbannen"] = {
4130,
},
["Schäumenden Verbannten verbannen"] = {
4131,
},
["Donnernden Verbannten verbannen"] = {
4132,
},
["Myzrael beschwören"] = {
4141,
},
["Elfen-Edelsteine entdecken"] = {
4152,
},
["Arglist des Raptors"] = {
4318,
},
["Verteidigung aktivieren"] = {
4239,
},
["CHUs QUESTZAUBER"] = {
4506,
},
["Schwacher verfärbter Heiltrank"] = {
4508,
1244863,
},
["Phasenverschiebung"] = {
20329,
},
["Feuerregen"] = {
5740,
6219,
},
["Steinschild"] = {
4941,
},
["Geringer Steinschildtrank"] = {
4942,
},
["Dagun beschwören"] = {
4945,
},
["Abbruchwerkzeug"] = {
4954,
},
["Steinfaust"] = {
21951,
1294794,
},
["Inbrunst-Trank erstellen (Neu)"] = {
4960,
},
["Winterhoof-Brunnen säubern"] = {
4975,
},
["Füllen"] = {
4976,
6609,
6610,
6611,
6803,
16073,
16077,
18397,
25855,
1278974,
},
["Thunderhorn-Brunnen säubern"] = {
4977,
},
["Wildmane-Brunnen säubern"] = {
4978,
},
["Vision hervorrufen"] = {
4981,
},
["Säulenerforschung"] = {
4982,
},
["Reinigung des Glaubens"] = {
4987,
},
["Schießen"] = {
1225481,
},
["Stormstout"] = {
5020,
},
["Trogggebräu"] = {
5021,
},
["Fliehen"] = {
5024,
},
["Störung"] = {
5099,
},
["Sporenexplosion"] = {
5100,
},
["Draufschlag absorbieren"] = {
5102,
},
["Beutetruhe öffnen"] = {
5107,
},
["Blitzstrahlbombe"] = {
5134,
8243,
},
["Mana entziehen"] = {
5138,
6226,
},
["Detonieren"] = {
5140,
},
["Arkane Geschosse"] = {
5143,
5144,
5145,
25345,
},
["Grubenratte wiederbeleben"] = {
5161,
},
["Silithidenei einsammeln"] = {
5166,
},
["Defiasverkleidung"] = {
5169,
},
["Zorn"] = {
5177,
5178,
5179,
5180,
6780,
18104,
},
["Heilende Berührung"] = {
5186,
5187,
5188,
5189,
6778,
25297,
28847,
},
["Samen pflanzen"] = {
5206,
1277808,
1282398,
1282736,
1282737,
1282738,
},
["Schleichen"] = {
473544,
},
["Unterwasseratmung"] = {
1316928,
},
["Schlachtruf"] = {
25289,
},
["Kodobalgtasche"] = {
5244,
},
["Donnerbräu"] = {
5257,
},
["Südmeerpiratenverkleidung"] = {
5264,
},
["Splittersteintroggverkleidung"] = {
5265,
},
["Syndikatsverkleidung"] = {
5266,
},
["Verkleidung als Hexer von Dalaran"] = {
5267,
},
["Dunkeleisenzwerg-Verkleidung"] = {
5268,
},
["Raptorfeder"] = {
5316,
},
["Totem des heilenden Flusses"] = {
8201,
},
["Mana auffüllen"] = {
5405,
10052,
10057,
10058,
18385,
},
["Mana auffüllen II"] = {
9253,
},
["Rüstung spalten"] = {
15280,
},
["Dämonen spüren"] = {
5500,
},
["Untote spüren"] = {
5502,
},
["Wasser herbeizaubern"] = {
5504,
5505,
5506,
6127,
468766,
},
["Phiole füllen"] = {
1310594,
},
["Immunität gegen Unbeweglichkeit/Verlangsamung/Betäuben"] = {
5579,
},
["Betäubender Schlag"] = {
15283,
},
["Furor des Boglings"] = {
5665,
},
["Bäumling beschwören"] = {
5666,
},
["Totem der Manaquelle"] = {
24854,
1300667,
},
["Unendlicher Atem"] = {
5697,
},
["Gesundheitsstein herstellen"] = {
5699,
6202,
},
["Gesundheitsstein"] = {
5720,
23472,
23473,
},
["Großer Gesundheitsstein"] = {
5723,
23474,
23475,
},
["Gedankenbenebelndes Gift"] = {
5761,
},
["Wahrsageschale herstellen"] = {
5809,
9489,
},
["Feuermacht"] = {
7844,
},
["Frostmacht"] = {
21920,
},
["Schattenmacht"] = {
11474,
},
["Verwässertes Bier"] = {
5909,
},
["Heilige Kraft"] = {
1310077,
},
["Geistersäbler beschwören"] = {
6084,
},
["Rüstung durchstechen"] = {
17315,
434837,
1293005,
},
["Raptorpunsch"] = {
6114,
},
["Kälte"] = {
16927,
},
["Frostzauberschutz"] = {
28609,
},
["Fernsicht"] = {
6196,
},
["Schattenzauberschutz"] = {
6229,
28610,
},
["Verbrennung"] = {
6234,
},
["Mondpirschergestalt"] = {
6298,
},
["Kanone abfeuern"] = {
6250,
17199,
},
["Scharlachrote Kanone beschwören"] = {
6251,
1300668,
},
["Fackelwurf"] = {
367062,
1293966,
},
["Schwacher Gesundheitsstein"] = {
6262,
23468,
23469,
},
["Geringer Gesundheitsstein"] = {
6263,
23470,
23471,
},
["Schleichender Schimmelpilz"] = {
18289,
},
["Verzaubern: Feuer"] = {
6296,
},
["Blutpakt"] = {
20318,
20319,
20320,
20321,
20397,
},
["Zauber 'Rolle der Bestimmung'"] = {
6310,
},
["Furchtzauberschutz"] = {
6346,
},
["Verführung"] = {
20407,
},
["Besänftigender Kuss"] = {
20403,
20404,
20405,
20406,
},
["Furbolggestalt"] = {
6405,
1214179,
},
["Kaldorei-Spinnenkebab"] = {
6412,
},
["Skorpid Surprise"] = {
6413,
},
["Geröstetes Kodofleisch"] = {
6414,
},
["Frenzyfilet"] = {
6415,
},
["Schreitereintopf"] = {
6416,
},
["Grubenratteneintopf"] = {
6417,
},
["Knuspriger Donnerechsenschwanz"] = {
6418,
},
["Mageres Wildbret"] = {
6419,
},
["QAEnchant Cloak +10 Shadow Resistance"] = {
6476,
},
["Muschelsuppe"] = {
6501,
},
["Geringe Unsichtbarkeit entdecken"] = {
6512,
},
["Schillernder Hammer"] = {
6518,
},
["Öffnung"] = {
6527,
10738,
},
["Benedicts Truhe öffnen"] = {
6529,
},
["Zuschlagen"] = {
13491,
},
["Rache"] = {
25288,
},
["Wut"] = {
6612,
9174,
},
["Starke Wut"] = {
6613,
},
["Freie Aktion"] = {
6615,
},
["Wuttrank"] = {
6617,
},
["Großer Wuttrank"] = {
6618,
},
["Toxinvernebler platzieren"] = {
6620,
},
["Trank der freien Aktion"] = {
6624,
},
["NG-5-Ladung einstellen (Blau)"] = {
6626,
},
["Fernzündung"] = {
6627,
6656,
},
["NG-5-Ladung einstellen (Rot)"] = {
6630,
},
["Kastanienbraune Stute"] = {
6648,
},
["Sofort wirkendes Toxin"] = {
6650,
6651,
},
["Terrorwolf"] = {
6653,
},
["Brauner Wolf"] = {
6654,
},
["Rotes Feuerwerk"] = {
6668,
23066,
},
["Rote Leinentasche"] = {
6686,
},
["Rote Wolltasche"] = {
6688,
},
["Roben von Arcana"] = {
6692,
},
["Grünes Seidenpack"] = {
6693,
},
["Schwarzes Seidenpack"] = {
6695,
},
["Murlocschuppengürtel"] = {
6702,
},
["Murlocschuppenbrustplatte"] = {
6703,
},
["Dicke Murlocrüstung"] = {
6704,
},
["Murlocschuppenarmschienen"] = {
6705,
},
["Löwengerippe platzieren"] = {
6717,
},
["Licht von Elune"] = {
6724,
},
["Stille"] = {
18278,
1293654,
},
["Giftpilz"] = {
6727,
},
["Partylaune"] = {
6758,
},
["Grauer Widder"] = {
6777,
},
["Übergießen"] = {
6805,
},
["Steinkraft"] = {
12731,
},
["Schwarzer Widder"] = {
6896,
17461,
},
["Blauer Widder"] = {
6897,
},
["Weißer Widder"] = {
6898,
},
["Brauner Widder"] = {
6899,
},
["Niesanfall"] = {
6902,
},
["Schnüffelnase beschwören"] = {
6918,
},
["Segen der Opferung"] = {
6940,
},
["Gnomen-Kameraverbindung"] = {
6974,
},
["Goblin-Kameraverbindung"] = {
7023,
},
["Feuchtes Handtuch"] = {
7108,
},
["Illusion - Passiv"] = {
469985,
},
["Feine Lederhose"] = {
7133,
},
["Barbarische Gamaschen"] = {
7149,
},
["Wächterumhang"] = {
7153,
},
["Großer Heiltrank"] = {
1244434,
},
["Teufelssaurierhaken"] = {
7211,
},
["Riesenmuschelrisotto"] = {
7213,
},
["Mithrilsporen"] = {
9783,
9964,
},
["Eisenschildstachel"] = {
7216,
7221,
},
["Waffengegengewicht"] = {
7218,
},
["Immun gegen Entwaffnen"] = {
7219,
469348,
},
["Waffenkette"] = {
7220,
},
["Eisengegengewicht"] = {
7222,
},
["Stahlwaffenkette"] = {
7224,
},
["Feuerschutz"] = {
7233,
12561,
17543,
29432,
1220538,
},
["Frostschutz"] = {
7239,
17544,
},
["Heiliger Schutz"] = {
7245,
},
["Naturschutz"] = {
7254,
17546,
},
["Heiligschutztrank"] = {
7255,
},
["Schattenschutztrank"] = {
7256,
},
["Feuerschutztrank"] = {
7257,
},
["Frostschutztrank"] = {
7258,
},
["Naturschutztrank"] = {
7259,
},
["Horn der Maraudine blasen"] = {
7285,
},
["Food (TEST)"] = {
7291,
},
["Aura der Vergeltung"] = {
420998,
},
["Rekombobulieren"] = {
18805,
23064,
},
["Wache rufen"] = {
1306608,
},
["Feuerleuchten"] = {
7363,
},
["Lichtfackel"] = {
7364,
369463,
1235777,
},
["Lebertran"] = {
7396,
},
["Test Klinge schärfen"] = {
7407,
},
["Armschiene - Minderwertige Ausdauer"] = {
7418,
},
["Brust - Minderwertige Ausdauer"] = {
7420,
},
["Brust - Schwache Absorption"] = {
7426,
},
["Armschiene - Schwache Abwehr"] = {
7428,
},
["Brust - Schwache Intelligenz"] = {
7443,
},
["Brust erfüllen - Schwache Willenskraft"] = {
7451,
},
["Umhang - Schwacher Widerstand"] = {
7454,
},
["Armschiene - Schwache Ausdauer"] = {
7457,
},
["Erhöhte Willenskraft 05"] = {
7499,
},
["Rote Leinenweste"] = {
7629,
},
["Blaue Leinenweste"] = {
7630,
},
["Blaue Leinenrobe"] = {
7633,
},
["Grüne Wollrobe"] = {
7636,
},
["Blauer Overall"] = {
7639,
},
["Große Adeptenrobe"] = {
7643,
},
["Bethors Trank"] = {
7669,
},
["Feuerschaden hinzufügen - Waffe 02"] = {
7711,
468168,
468170,
},
["Feuerschaden hinzufügen - Waffe 04"] = {
7721,
},
["Expertenangeln"] = {
19889,
},
["Zweihandwaffe - Schwacher Einschlag"] = {
7745,
},
["Brust - Geringe Ausdauer"] = {
7748,
},
["Glänzender Kleinfisch"] = {
7751,
},
["Glitschhautmakrele"] = {
7752,
},
["Langzahniger Matschschnapper"] = {
7753,
},
["Lochfrenzy Supreme"] = {
7754,
},
["Stoppelfühlerwels"] = {
7755,
},
["Armschiene - Schwache Willenskraft"] = {
7766,
},
["Umhang - Schwacher Schutz"] = {
7771,
},
["Brust - Geringe Intelligenz"] = {
7776,
},
["Armschiene - Schwache Beweglichkeit"] = {
7779,
},
["Armschiene - Schwache Stärke"] = {
7782,
},
["Waffe - Schwacher Wildtiertöter"] = {
7786,
},
["Waffe - Schwaches Schlagen"] = {
7788,
},
["Zweihandwaffe - Geringe Intelligenz"] = {
7793,
},
["Schmerzenspeitsche"] = {
20398,
20399,
20400,
20401,
20402,
},
["Regenbogenflossenthunfisch"] = {
7827,
},
["Steinschuppenkabeljau"] = {
7828,
},
["Schwimmtempo"] = {
7840,
},
["Ausdauer"] = {
8099,
8100,
8101,
12178,
},
["Brust - Ausdauer"] = {
7857,
},
["Armschiene - Geringe Willenskraft"] = {
7859,
},
["Umhang - Geringer Feuerwiderstand"] = {
7861,
},
["Stiefel - Schwache Ausdauer"] = {
7863,
},
["Stiefel - Schwache Beweglichkeit"] = {
7867,
},
["Modisches blaues Hemd"] = {
7892,
},
["Modisches grünes Hemd"] = {
7893,
},
["Geist einfangen"] = {
7914,
},
["Experte für Erste Hilfe"] = {
19903,
},
["Schwerer Seidenverband"] = {
7929,
},
["Gegengift"] = {
7932,
},
["Starkes Gegengift"] = {
7933,
7935,
},
["Deviatschuppenumhang"] = {
7953,
},
["Deviatschuppenhandschuhe"] = {
7954,
},
["Deviatschuppengürtel"] = {
7955,
},
["Anhänger platzieren"] = {
8001,
},
["Geringe Welle der Heilung"] = {
28849,
},
["Flammenschock"] = {
29228,
},
["Deviatfisch"] = {
8063,
},
["Totem der Steinhaut"] = {
8199,
},
["Totem der Erdstärke"] = {
25361,
},
["Glänzendes Schmuckstück"] = {
8087,
},
["Nachtkriecher"] = {
8088,
},
["Aquadynamischer Fischanlocker"] = {
8089,
},
["Helle Schmuckstücke"] = {
8090,
},
["Willenskraft"] = {
8112,
8113,
8114,
12177,
},
["Weg der Verteidigung"] = {
8121,
},
["Eifer"] = {
8191,
},
["Saptasicht"] = {
8202,
8898,
8899,
8900,
},
["Vergrößern"] = {
8212,
},
["Pikantes Deviat-Supreme"] = {
8213,
8238,
},
["Elixier des Riesenwuchses"] = {
8240,
},
["Voodooverhexung"] = {
8277,
},
["Verstohlenheitsentdeckung"] = {
12608,
},
["Schnüffelnase-Befehl"] = {
8283,
},
["Dauerhafte Brühschleimer-Illusion"] = {
8299,
},
["Falle"] = {
8312,
},
["Dauerhaft Sukkubus-Illusion"] = {
8315,
},
["Mondscheinweste"] = {
8322,
},
["Dauerhaft HE-Jäger-Illusion"] = {
8324,
},
["EZ-Thro-Dynamit"] = {
8331,
8339,
23000,
},
["Defibrillation"] = {
8342,
22999,
435532,
},
["Universalfernbedienung"] = {
8344,
},
["Julies Segen"] = {
8348,
},
["Schwäche ausnutzen"] = {
470497,
},
["Dauerhaft Schemen-Illusion"] = {
8357,
},
["Dauerhaft Illusion Träumender Welpe"] = {
8360,
},
["Ironforgekette"] = {
8366,
},
["Ironforgebrustplatte"] = {
8367,
},
["Ironforgestulpen"] = {
8368,
},
["QAEnchant Gloves +5 Mining"] = {
8375,
},
["Gestreifter Frostsäbler"] = {
8394,
},
["Smaragdfarbener Raptor"] = {
8395,
},
["Uthers Licht"] = {
8397,
},
["Geldkassette öffnen"] = {
8517,
},
["Aquadynamische Fischlinse"] = {
8532,
},
["Symbol des Lebens"] = {
8593,
},
["Kräutergebackenes Ei"] = {
8604,
},
["Geräuchertes Bärenfleisch"] = {
8607,
},
["Kürschnerei"] = {
1300763,
},
["Weg des Berserkers"] = {
8616,
},
["Beschwören"] = {
468830,
},
["Sofort wirkendes Gift"] = {
8679,
},
["Sofort wirkendes Gift II"] = {
8686,
},
["Sofort wirkendes Gift III"] = {
8688,
},
["Ruhestein"] = {
8690,
1315212,
},
["Gedankenbenebelndes Gift II"] = {
8693,
},
["Schwimmtempo 15"] = {
8747,
},
["Stiefel der Dunkelheit"] = {
8778,
},
["Hände der Dunkelheit"] = {
8780,
},
["Handschuhe des wahren Glaubens"] = {
8782,
},
["Grüne Seidenrüstung"] = {
8784,
},
["Azurblauer Seidenumhang"] = {
8786,
},
["Purpurroter Seidenumhang"] = {
8789,
},
["Purpurrote Seidenschultern"] = {
8793,
439093,
},
["Azurblaue Schultern"] = {
8795,
},
["Irdener Seidengürtel"] = {
8797,
439091,
},
["Purpurrote Seidenrobe"] = {
8802,
439085,
},
["Totem der luftgleichen Anmut"] = {
25359,
},
["Biegsamer Schienbeinknochen"] = {
8856,
},
["Goblin-Raketenstiefel"] = {
8892,
8895,
},
["Hochheilige Säuberung"] = {
8913,
},
["Jenneas Fläschchen füllen"] = {
8919,
},
["Mondfeuer"] = {
8921,
8924,
8925,
8926,
},
["Nachwachsen"] = {
8936,
},
["Skelettpferd"] = {
8980,
},
["Deinos Fläschchen füllen"] = {
9052,
},
["Totembündel der Witherbark herstellen"] = {
9055,
},
["Unverwüstliche Lederhose"] = {
9064,
},
["Schwarzwelpenumhang"] = {
9070,
},
["Rotwelpenhandschuhe"] = {
9072,
},
["Schattenblitzsalve"] = {
1314274,
},
["Verwahrungskasten herstellen"] = {
9082,
},
["Fleischfressender Wurm"] = {
9092,
},
["Inkantation der Manifestation"] = {
9095,
},
["Schlossknacken 5"] = {
9133,
},
["Kräuterkundigenhandschuhe"] = {
9146,
},
["Irdene Lederschultern"] = {
9147,
},
["Plündererhandschuhe"] = {
9148,
},
["Schwere irdene Handschuhe"] = {
9149,
},
["Selbstheilen"] = {
9163,
},
["Siegel aufheben"] = {
9172,
},
["Lauftempo"] = {
9175,
},
["Heiliges Zerreißen"] = {
9176,
},
["Schwärzliche Ledergamaschen"] = {
9195,
},
["Grünwelpenrüstung"] = {
9197,
},
["Grünwelpenarmschienen"] = {
9202,
},
["Schwärzliche Stiefel"] = {
9207,
},
["Hurtige Stiefel"] = {
9208,
},
["Mana auffüllen I"] = {
9252,
},
["Gnomen-Universalfernbedienung"] = {
9269,
},
["Goblin-Überbrückungskabel"] = {
9273,
},
["Bärenfalle platzieren"] = {
9437,
},
["Energie wiederherstellen"] = {
9512,
},
["Disteltee"] = {
9513,
},
["Fährtenleserhund beschwören"] = {
9515,
1293501,
},
["Sengende Flammen"] = {
1227369,
},
["Uldaman-Schlüsselstab"] = {
9577,
},
["Wasserprobe"] = {
9583,
9584,
9586,
1269692,
1276954,
1277050,
1277112,
},
["Medaillon am Schaft anbringen"] = {
9594,
},
["Schaft am Medaillon anbringen"] = {
9595,
},
["Klingensturm"] = {
9632,
1231547,
},
["Thaumaturgie - Kanal"] = {
9712,
},
["Immunität gegen Unbeweglichkeit"] = {
9774,
},
["Proc Selbstheilen 22"] = {
9778,
},
["Mithrilschildstachel"] = {
9781,
9939,
},
["Verseuchung"] = {
9796,
},
["Heiliger Schild"] = {
9800,
},
["Phantomstoß"] = {
9806,
},
["Barbarische Eisenschultern"] = {
9811,
},
["Barbarische Eisenbrustplatte"] = {
9813,
},
["Barbarischer Eisenhelm"] = {
9814,
},
["Barbarische Eisenstiefel"] = {
9818,
},
["Barbarische Eisenhandschuhe"] = {
9820,
},
["Klinge schärfen IV"] = {
9900,
},
["Stumpfe Waffe erweitern IV"] = {
9903,
},
["Schwere Mithrilhose"] = {
9933,
},
["Mithrilplattenarmschienen"] = {
9937,
},
["Mithrilplattenhandschuhe"] = {
9942,
},
["Verschnörkelte Mithrilhose"] = {
9945,
},
["Verschnörkelte Mithrilhandschuhe"] = {
9950,
},
["Verschnörkelte Mithrilschultern"] = {
9952,
},
["Orc-Kriegsgamaschen"] = {
9957,
},
["Mithrilplattenschultern"] = {
9966,
},
["Schwerer Mithrilhelm"] = {
9970,
},
["Verschnörkelte Mithrilbrustplatte"] = {
9972,
},
["Polly frisst die R.C.V.K."] = {
9976,
},
["Verschnörkelte Mithrilstiefel"] = {
9979,
},
["Verschnörkelter Mithrilhelm"] = {
9980,
},
["Blaue glitzernde Axt"] = {
9995,
},
["Tückische Mithrilklinge"] = {
9997,
},
["Berührung von Zanzil'-Heilmittel"] = {
10723,
},
["Funkelndes Mithrilrapier"] = {
10005,
},
["Runenverzierter Mithrilhammer"] = {
10009,
},
["Ebenholzmesser"] = {
10013,
},
["Portal: Stormwind"] = {
10059,
},
["Sandsturm"] = {
446389,
451415,
},
["Fizzules Torheit"] = {
10137,
},
["Dickes Rüstungsset"] = {
10344,
},
["Basiliskenhaut"] = {
10351,
},
["Scooby-Leckerei"] = {
10369,
},
["Aufreißungen"] = {
10370,
},
["Tödliche Wunde"] = {
10373,
16549,
18206,
21140,
467167,
1300185,
1305394,
},
["Spinndrüsen-Opferung"] = {
10459,
},
["Bequemer Lederhut"] = {
10490,
},
["Schildkrötenschuppenhandschuhe"] = {
10509,
439118,
},
["Schultern des Nachtschleichers"] = {
10516,
},
["Große Voodoorobe"] = {
10520,
439108,
},
["Feste Skorpidbrustplatte"] = {
10525,
},
["Wildlederschultern"] = {
10529,
},
["Große Voodoomaske"] = {
10531,
439105,
},
["Feste Skorpidarmschienen"] = {
10533,
},
["Feste Skorpidhandschuhe"] = {
10542,
},
["Wildlederweste"] = {
10544,
},
["Wildlederhelm"] = {
10546,
},
["Umhang des Nachtschleichers"] = {
10550,
},
["Feste Skorpidstiefel"] = {
10554,
},
["Große Voodoohose"] = {
10560,
},
["Großer Voodooumhang"] = {
10562,
},
["Feste Skorpidschulterstücke"] = {
10564,
},
["Wildlederstiefel"] = {
10566,
},
["Feste Skorpidgamaschen"] = {
10568,
},
["Fester Skorpidhelm"] = {
10570,
},
["Wildledergamaschen"] = {
10572,
},
["Wildlederumhang"] = {
10574,
},
["Zornklaue freigeben"] = {
10617,
},
["Elementarschutz"] = {
10618,
},
["Wolfskopfhelm"] = {
17768,
},
["Wut der Zeiten"] = {
10667,
},
["Geist des Ebers"] = {
10668,
},
["Stoß des Skorpoks"] = {
10669,
},
["Bombay beschwören"] = {
10673,
},
["Cornish Rex beschwören"] = {
10674,
},
["Maine Coon beschwören"] = {
10675,
},
["Orangene Tigerkatze beschwören"] = {
10676,
},
["Siamkatze beschwören"] = {
10677,
},
["Silberne Tigerkatze beschwören"] = {
10678,
},
["Weißes Kätzchen beschwören"] = {
10679,
},
["Nymphensittich beschwören"] = {
10680,
},
["Hyazinth-Ara beschwören"] = {
10682,
},
["Grünen Ara beschwören"] = {
10683,
},
["Senegal beschwören"] = {
10684,
},
["Ancona-Huhn beschwören"] = {
10685,
},
["Kakerlake beschwören"] = {
10688,
},
["Unfehlbare Gedanken"] = {
10692,
},
["Herrschaft des Willens"] = {
10693,
},
["Dunkelwelpling beschwören"] = {
10695,
},
["Azurblauen Welpling beschwören"] = {
10696,
},
["Purpurroten Welpling beschwören"] = {
10697,
},
["Smaragdgrünen Welpling beschwören"] = {
10698,
},
["Bronzewelpling beschwören"] = {
10699,
},
["Waldfrosch beschwören"] = {
10703,
},
["Baumfrosch beschwören"] = {
10704,
},
["Adlereule beschwören"] = {
10705,
},
["Falkeneule beschwören"] = {
10706,
},
["Große Ohreule beschwören"] = {
10707,
},
["Präriehund beschwören"] = {
10709,
},
["Schneehasen beschwören"] = {
10711,
},
["Arktishasen beschwören"] = {
10712,
},
["Schwarze Königsnatter beschwören"] = {
10714,
},
["Braune Natter beschwören"] = {
10716,
},
["Purpurrote Natter beschwören"] = {
10717,
},
["Weeglis Fass erstellen."] = {
10772,
},
["Panther"] = {
10787,
},
["Leopard"] = {
10788,
},
["Gefleckter Frostsäbler"] = {
10789,
},
["Tiger"] = {
10790,
},
["Gefleckter Panther"] = {
10792,
},
["Gestreifter Nachtsäbler"] = {
10793,
},
["Elfenbeinfarbener Raptor"] = {
10795,
17450,
436289,
},
["Türkisfarbener Raptor"] = {
10796,
},
["Obsidianschwarzer Raptor"] = {
10798,
},
["Violetter Raptor"] = {
10799,
},
["Arkanschlag"] = {
18091,
20883,
},
["Magiestoffverband"] = {
10840,
},
["Mächtiges Riechsalz"] = {
10844,
10850,
},
["Fachmann für Erste Hilfe"] = {
19902,
},
["Roter Roboschreiter"] = {
10873,
},
["Aufwärtshaken"] = {
466329,
},
["Blauer Roboschreiter"] = {
10969,
},
["Schwacher Alkohol"] = {
11007,
},
["Standard-Alkohol"] = {
11008,
},
["Starker Alkohol"] = {
11009,
},
["Zauberschutz von Zum'rah"] = {
1294255,
},
["Druckwelle"] = {
13018,
},
["Schmiedehammer beschwören"] = {
11209,
},
["Verbesserter Gegenzauber"] = {
24429,
},
["Große Stärke"] = {
11405,
},
["Große Beweglichkeit"] = {
11334,
},
["Sofort wirkendes Gift IV"] = {
11338,
},
["Sofort wirkendes Gift V"] = {
11339,
},
["Sofort wirkendes Gift VI"] = {
11340,
},
["Große Rüstung"] = {
11348,
},
["Tödliches Gift III"] = {
11355,
},
["Tödliches Gift IV"] = {
11356,
},
["Wiederherstellung"] = {
11359,
349863,
},
["Arthas' Gabe"] = {
11371,
11466,
},
["Wildrankentrank"] = {
11387,
11458,
},
["Untotenentdeckung"] = {
11389,
},
["Arkanes Elixier"] = {
11390,
},
["Große Intelligenz"] = {
11396,
},
["Gedankenbenebelndes Gift III"] = {
11399,
},
["Shays Glocke"] = {
11402,
},
["Traumvision"] = {
11403,
},
["Trank des Dämonentötens"] = {
11406,
11477,
},
["Dämonen entdecken"] = {
11407,
},
["Gong Zul'Farrak Gong"] = {
11434,
},
["Schlaghammer von Zul'Farrak herstellen"] = {
11435,
},
["Truhe öffnen"] = {
11437,
},
["Kartenfragmente zusammenfügen"] = {
11438,
},
["Knochenrüstung"] = {
19409,
},
["Trunk des Wasserwandelns"] = {
11447,
},
["Magiewiderstandtrank"] = {
11453,
},
["Veredelter Mithrilzylinder"] = {
11454,
},
["Goblin-Raketentreibstoff"] = {
11456,
},
["Stein der Weisen"] = {
11459,
},
["Unsichtbarkeitstrank"] = {
11464,
},
["Trunk der Traumvision"] = {
11468,
},
["Elixier der großen Stärke"] = {
11472,
},
["Geisterfarbstoff"] = {
11473,
},
["Elixier der Schattenmacht"] = {
11476,
},
["Transmutieren: Eisen in Gold"] = {
11479,
},
["Transmutieren: Mithril in Echtsilber"] = {
11480,
},
["Überragender Heiltrank"] = {
1244435,
},
["Leere Phiole"] = {
11513,
},
["Safe öffnen"] = {
11535,
},
["Stock von Equinex aufladen"] = {
11537,
},
["Blaues Feuerwerk"] = {
11540,
23067,
},
["Grünes Feuerwerk"] = {
11541,
23068,
},
["Feuerwerk mit roten Streifen"] = {
11542,
},
["Rotes, Weisses and Blaues Feuerwerk"] = {
11543,
},
["Feuerwerk mit gelben Rosen"] = {
11544,
},
["Nimboyas behängte Pike platzieren"] = {
11547,
},
["Spinnengott beschwören"] = {
11548,
},
["Gammerita-Schildkrötenkamera"] = {
11610,
},
["Potenter Alkohol"] = {
11629,
},
["Goldene Schuppenstulpen"] = {
11643,
439120,
},
["Sul'thrazes Ruf"] = {
11654,
},
["Jang'thraze"] = {
11657,
},
["Sul'thraze"] = {
11658,
},
["Erheblicher Gesundheitsstein"] = {
11732,
23476,
23477,
},
["Nach Kobalt graben"] = {
11757,
},
["Wünschelrutengehen"] = {
11758,
},
["Basiliskenprobe"] = {
11759,
},
["Hyänenprobe"] = {
11760,
},
["Skorpidprobe"] = {
11761,
},
["Käfig öffnen"] = {
11792,
},
["Elektromagnetischer Gigaflux-Reaktivator"] = {
11826,
},
["Edana Hasskralle beschwören"] = {
11840,
},
["Treant fangen"] = {
11885,
},
["Wildekin fangen"] = {
11886,
},
["Hippogryphen fangen"] = {
11887,
},
["Feendrachen fangen"] = {
11888,
},
["Bergriesen fangen"] = {
11889,
},
["Klinge der Helden reparieren"] = {
11923,
},
["Entkräften"] = {
462178,
},
["Gahz'ridian entdecken"] = {
11992,
},
["Admiralshut"] = {
12022,
12081,
},
["Arkane Macht"] = {
430952,
},
["Bunter Kilt"] = {
12047,
},
["Zerfleischen"] = {
13318,
14118,
16403,
16406,
17153,
18075,
18078,
18200,
18202,
},
["Rote Magiestoffweste"] = {
12056,
},
["Weiße Banditenmaske"] = {
12059,
},
["Rote Magiestoffhose"] = {
12060,
},
["Sturmstoffhose"] = {
12062,
},
["Sturmstoffhandschuhe"] = {
12063,
},
["Oranges Kampfhemd"] = {
12064,
},
["Rote Magiestoffhandschuhe"] = {
12066,
},
["Sturmstoffweste"] = {
12068,
},
["Lavendelfarbenes Magiestoffhemd"] = {
12075,
},
["Rote Magiestoffschultern"] = {
12078,
},
["Rosa Magiestoffhemd"] = {
12080,
},
["Sturmstoffstirnband"] = {
12083,
},
["Rotes Magiestoffstirnband"] = {
12084,
},
["Smokinghemd"] = {
12085,
},
["Schattenzwirnmaske"] = {
12086,
},
["Sturmstoffschultern"] = {
12087,
},
["Smokinghose"] = {
12089,
},
["Sturmstoffstiefel"] = {
12090,
},
["Weißes Hochzeitskleid"] = {
12091,
},
["Smokingjacke"] = {
12093,
},
["Schildstachel"] = {
1308777,
},
["Echeyakee beschwören"] = {
12189,
},
["Ishamuhale beschwören"] = {
12199,
},
["Mechanisches Huhn beschwören"] = {
12243,
},
["Ewige Flamme löschen"] = {
12253,
},
["Feuerodem"] = {
12257,
29388,
},
["Bronzene Gamaschen mit Versilberung"] = {
12259,
},
["Xiggs-Signal-Leuchtfeuer"] = {
12283,
},
["Verbesserte Kniesehne"] = {
24428,
},
["Zeichenset"] = {
12304,
},
["Den Seelenschinder wecken"] = {
12346,
},
["Schleiferangriff"] = {
12347,
},
["Verstohlenheitsentdeckung 15"] = {
12418,
},
["Robustes Dynamit"] = {
12419,
},
["Mithrilschrapnellbombe"] = {
12421,
},
["Tödliches Zielfernrohr"] = {
12459,
12597,
},
["Heckenschützen-Zielfernrohr"] = {
12460,
12620,
},
["Flammen der Vergeltung"] = {
12534,
},
["Hochexplosive Bombe"] = {
12543,
},
["Der Große"] = {
12562,
12754,
},
["Hellaugenschutzbrille"] = {
12587,
},
["Katzenaugen-Ultraschutzbrille"] = {
12607,
},
["Schwerkalibriges Mithrilgewehr"] = {
12614,
},
["Zaubermachtschutzbrille Xtrem"] = {
12615,
},
["Fallschirmumhang"] = {
12616,
},
["Tiefentaucherhelm"] = {
12617,
},
["Mechanischer Mithrildrachling"] = {
12624,
23075,
1317985,
},
["Kadraks Flagge"] = {
12684,
},
["Kreischergeist beschwören"] = {
12699,
},
["Ablagerungen sammeln"] = {
12709,
},
["Goblin-Mörser"] = {
13237,
},
["Goblin-Bergbauhelm"] = {
12717,
},
["Goblinscher Schutzhelm"] = {
12718,
},
["Füllt das Ei von Hakkar"] = {
12735,
},
["Goblin-Bombenspender"] = {
12755,
},
["Goblin-Raketenhelm"] = {
12758,
},
["Gnomentodesstrahl"] = {
12759,
13278,
},
["Goblinsche Pioniersprengladung"] = {
12760,
13241,
},
["Wolke der angeketteten Essenz"] = {
12766,
},
["Gezeitenteich-Probe Nr. 1 nehmen"] = {
12802,
},
["Gezeitenteich-Probe Nr. 2 nehmen"] = {
12805,
},
["Gezeitenteich-Probe Nr. 3 nehmen"] = {
12806,
},
["Gezeitenteich-Probe Nr. 4 nehmen"] = {
12808,
},
["Die Hunde loslassen"] = {
12851,
},
["Weitsicht"] = {
12883,
},
["Gnomen-Schutzbrille"] = {
12897,
},
["Gnomen-Schrumpfstrahl"] = {
12899,
},
["Gnomen-Net-o-Matik-Projektor"] = {
12902,
},
["Gnomen-Unglücksverhinderungsgürtel"] = {
12903,
},
["Gnomen-Raketenstiefel"] = {
12905,
13141,
},
["Gnomen-Kampfhuhn"] = {
12906,
},
["Gnomen-Gedankenkontrollkappe"] = {
12907,
13180,
},
["Goblinscher Drachenwerfer"] = {
12908,
13183,
},
["Teufelsfluch"] = {
12938,
},
["Schrumpfstrahl"] = {
13006,
},
["Großdrachenruf"] = {
13049,
1318108,
},
["Net-o-Matik"] = {
13120,
},
["Razelikh beschwören"] = {
13143,
},
["Aspekt des Falken"] = {
25296,
},
["Wundgift"] = {
13219,
13225,
13226,
13227,
},
["Unglücksverhinderungsgürtel"] = {
13234,
},
["Tollkühnes Stürmen"] = {
22641,
},
["Große Magieessenz"] = {
13361,
},
["Geringe Magieessenz"] = {
13362,
},
["Schild - Schwache Ausdauer"] = {
13378,
},
["Zweihandwaffe - Geringe Willenskraft"] = {
13380,
},
["Samenkörnerpaket kultivieren"] = {
13399,
},
["Umhang - Schwache Beweglichkeit"] = {
13419,
},
["Umhang - Geringer Schutz"] = {
13421,
},
["Schild - Geringer Schutz"] = {
13464,
},
["Reliktkasten öffnen"] = {
13478,
},
["Gor'tesh-Kopf einpflanzen"] = {
13484,
},
["Schild - Geringe Willenskraft"] = {
13485,
},
["Wunde"] = {
13486,
14126,
16405,
16433,
17407,
18090,
18107,
21961,
1291551,
1292573,
1294226,
1314011,
},
["Heulende Klinge"] = {
13490,
},
["Hast"] = {
13494,
13533,
14824,
14825,
14826,
14827,
14828,
14829,
21165,
29413,
29414,
29415,
29416,
29417,
29418,
},
["Große Astralessenz"] = {
13497,
},
["Geringe Astralessenz"] = {
13498,
},
["Armschiene - Geringe Ausdauer"] = {
13501,
},
["Waffe - Geringes Schlagen"] = {
13503,
},
["Umhang - Geringer Schattenwiderstand"] = {
13522,
},
["Verfallende Macht"] = {
13528,
},
["Zweihandwaffe - Geringer Einschlag"] = {
13529,
},
["Armschiene - Geringe Stärke"] = {
13536,
},
["Brust - Geringe Absorption"] = {
13538,
},
["Hofhuhn beschwören"] = {
13548,
},
["Dunklen Kasten öffnen"] = {
13564,
},
["Sicheren Safe öffnen"] = {
13565,
},
["Dummy - Auslöser"] = {
463529,
},
["Reittiertempo"] = {
13587,
1314065,
1315778,
},
["Brust - Intelligenz"] = {
13607,
},
["Handschuhe - Bergbau"] = {
13612,
},
["Handschuhe - Kräuterkunde"] = {
13617,
},
["Handschuhe - Angeln"] = {
13620,
},
["Armschiene - Geringe Intelligenz"] = {
13622,
},
["Brust - Schwache Werte"] = {
13626,
},
["Kratzen"] = {
13630,
},
["Schild - Geringe Ausdauer"] = {
13631,
},
["Große Mystikeressenz"] = {
13632,
},
["Geringe Mystikeressenz"] = {
13633,
},
["Umhang - Verteidigung"] = {
13635,
},
["Stiefel - Geringe Beweglichkeit"] = {
13637,
},
["Brust - Große Ausdauer"] = {
13640,
},
["Armschiene - Willenskraft"] = {
13642,
},
["Stiefel - Geringe Ausdauer"] = {
13644,
},
["Armschiene - Geringe Abwehr"] = {
13646,
},
["Armschiene - Ausdauer"] = {
13648,
},
["Waffe - Geringer Wildtiertöter"] = {
13653,
},
["Waffe - Geringer Elementartöter"] = {
13655,
},
["Umhang - Feuerwiderstand"] = {
13657,
},
["Schild - Willenskraft"] = {
13659,
},
["Armschiene - Stärke"] = {
13661,
},
["Brust - Große Intelligenz"] = {
13663,
},
["Erhöhtes Ausweichen 1"] = {
13669,
1217511,
},
["Stiefel - Geringe Willenskraft"] = {
13687,
},
["Schild - Geringes Blocken"] = {
13689,
},
["Waffe - Schlagen"] = {
13693,
},
["Zweihandwaffe - Einschlag"] = {
13695,
},
["Handschuhe - Kürschnerei"] = {
13698,
},
["Brust - Geringe Werte"] = {
13700,
},
["Samophlang-Handbuch herstellen"] = {
13714,
14199,
},
["Große Netheressenz"] = {
13739,
},
["Geringe Netheressenz"] = {
13740,
},
["Loderflammenemblem"] = {
13744,
},
["Umhang - Große Verteidigung"] = {
13746,
},
["Verbesserter Tritt"] = {
24434,
},
["Umhang - Widerstand"] = {
13794,
},
["M73 Schrapnellgranate"] = {
13808,
},
["Handschuhe - Beweglichkeit"] = {
13815,
},
["Schild - Ausdauer"] = {
13817,
},
["Armschiene - Intelligenz"] = {
13822,
},
["Stiefel - Ausdauer"] = {
13836,
},
["Handschuhe - Hochentwickelter Bergbau"] = {
13841,
},
["Armschiene - Große Willenskraft"] = {
13846,
},
["Brust - Überragende Ausdauer"] = {
13858,
},
["Handschuhe - Hochentwickelte Kräuterkunde"] = {
13868,
},
["Umhang - Geringe Beweglichkeit"] = {
13882,
},
["Handschuhe - Stärke"] = {
13887,
},
["Stiefel - Schwaches Tempo"] = {
13890,
},
["Waffe - Feurige Waffe"] = {
13898,
},
["Schild - Große Willenskraft"] = {
13905,
},
["Waffe - Dämonentöten"] = {
13915,
},
["Brust - Überragende Intelligenz"] = {
13917,
},
["Armschiene - Abwehr"] = {
13931,
},
["Schild - Frostwiderstand"] = {
13933,
},
["Stiefel - Beweglichkeit"] = {
13935,
},
["Zweihandwaffe - Großer Einschlag"] = {
13937,
},
["Armschiene - Große Stärke"] = {
13939,
},
["Brust - Werte"] = {
13941,
},
["Waffe - Großes Schlagen"] = {
13943,
},
["Armschiene - Große Ausdauer"] = {
13945,
},
["Handschuhe - Reitfertigkeit"] = {
13947,
},
["Handschuhe - Schwaches Tempo"] = {
13948,
},
["Elektrostatische Aufladung"] = {
13959,
1216968,
1292880,
},
["Aquementas beschwören"] = {
13978,
},
["Bael'Gars feurige Essenz"] = {
13982,
},
["Miblons Köder"] = {
14008,
},
["Stacheln"] = {
1292039,
},
["Frostschlag"] = {
16407,
18092,
18204,
18276,
18398,
19260,
20869,
1293653,
},
["Geheimen Safe öffnen"] = {
14125,
},
["Gegenstand - Läutern"] = {
14134,
},
["Unterschreiben"] = {
14209,
14210,
14227,
},
["Sturmflamme bannen"] = {
14247,
},
["Grark fangen"] = {
14250,
},
["Märtyrertum"] = {
1292749,
},
["Sechsdämonentasche"] = {
14537,
},
["Verbessertes Machtwort: Schild"] = {
24191,
468278,
},
["Blutblütenschrumpfer"] = {
14806,
},
["Dunkeleisenbier werfen"] = {
14814,
},
["Nagmaras Phiole füllen."] = {
14929,
},
["Lebenskraft"] = {
21975,
1300356,
},
["Urtumgeister beschwören"] = {
15033,
},
["Bombe beschwören"] = {
15048,
},
["Roboter beschwören"] = {
15049,
},
["Mechanikreparaturset"] = {
15057,
},
["PX83-Enigmatron herstellen"] = {
15066,
},
["Jungen Grimmlingflitzer beschwören"] = {
15067,
},
["Dreschadongerippe platzieren"] = {
15118,
},
["Verführungsdrüse anwenden"] = {
15119,
},
["Kristallflicker"] = {
15229,
},
["Kristallkraft"] = {
15231,
},
["Kristallbarriere"] = {
15233,
},
["Kristallschwächer"] = {
15235,
},
["Kristallsprengladung"] = {
15239,
},
["Bartür öffnen"] = {
15276,
},
["Kristallspitze"] = {
15279,
},
["Dunkeleisenpulverisierer"] = {
15292,
},
["Dunkeleisenpanzer"] = {
15293,
},
["Dunkeleisenzerreißer"] = {
15294,
},
["Dunkeleisenschultern"] = {
15295,
},
["Dunkeleisenplatte"] = {
15296,
},
["DEBUG Samophlang-Handbuch herstellen"] = {
15303,
},
["Geringes Arkangemisch"] = {
15340,
15389,
15391,
15394,
15397,
15400,
15402,
15404,
15406,
},
["Großes Arkangemisch"] = {
15427,
15429,
15439,
15441,
15444,
15446,
15449,
15458,
},
["Legendäres Arkangemisch"] = {
15463,
15490,
},
["Gesegnetes Wasser holen"] = {
15491,
},
["Furor von Forgewright"] = {
15494,
1301046,
},
["Ringo wiederbeleben"] = {
15591,
},
["Macht des Willens"] = {
15594,
},
["Rauchendes Herz des Berges"] = {
15596,
},
["Hand der Gerechtigkeit"] = {
15600,
},
["Schwert des Lordgenerals"] = {
15602,
},
["Zweiter Wind"] = {
15604,
},
["Den Köder anwenden"] = {
15627,
},
["Winzige wandelnde Bombe"] = {
15628,
},
["Lil' Smoky"] = {
15633,
},
["Explosion des Wissens"] = {
15646,
},
["Verbreitetes Kätzchen beschwören"] = {
15647,
},
["Verderbtes Kätzchen beschwören"] = {
15648,
},
["Verderbtes Wasser holen"] = {
15649,
},
["Leeren Krug füllen"] = {
15698,
15699,
15702,
},
["Peitscherwurzelknollen"] = {
15700,
},
["Nachtdrachenodem"] = {
15701,
},
["Linkens Bumerang"] = {
15712,
},
["Krähenhorstei einfrieren"] = {
15748,
},
["Weißer Roboschreiter"] = {
15779,
},
["Grüner Roboschreiter"] = {
17453,
},
["Traumloser Schlaf"] = {
15822,
},
["Drachenodemchili"] = {
15852,
15906,
},
["Mageres Wolfsteak"] = {
15853,
},
["Gerösteter Raptor"] = {
15855,
},
["Scharfe Wolfrippchen"] = {
15856,
},
["Dschungeleintopf"] = {
15861,
},
["Aas Surprise"] = {
15863,
},
["Eigenartiger Eintopf"] = {
15865,
},
["Schwerer Kodoeintopf"] = {
15910,
},
["Gewürzter Chilikrebs"] = {
15915,
},
["Monsteromelett"] = {
15933,
},
["Knuspriger Fledermausflügel"] = {
15935,
},
["Krähenhorstei holen"] = {
15958,
},
["Sengende Goldklinge"] = {
15973,
},
["Einstechen"] = {
1318250,
},
["Worgwelpen einfangen"] = {
15998,
},
["Worgwelpen beschwören"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Krähenhorstei einfrieren - Prototyp"] = {
16028,
},
["Verderbten Brühschlammer freigeben"] = {
16031,
},
["Herrschaft der Seele"] = {
16053,
},
["Nachtsäbler"] = {
16055,
},
["Frostsäbler"] = {
16056,
},
["Ungeschmiedetes Siegel platzieren"] = {
16057,
},
["Urleopard"] = {
16058,
},
["Gelbbraune Säblerkatze"] = {
16059,
},
["Goldfarbene Säblerkatze"] = {
16060,
436329,
463006,
},
["Essen läutern und platzieren"] = {
16072,
},
["Arktischer Wolf"] = {
16081,
},
["Rotgescheckter Raptor"] = {
16084,
},
["Klinge schärfen V"] = {
16138,
},
["Läuterung"] = {
17550,
450105,
},
["Knöchelknochenbeutel herstellen"] = {
16195,
},
["Leerer Glücksbringer-Beutel"] = {
16197,
},
["Flucht des Juju"] = {
16321,
},
["Hagel des Juju"] = {
16322,
},
["Kraft des Juju"] = {
16323,
},
["Kälte des Juju"] = {
16325,
},
["Glut des Juju"] = {
16326,
},
["Arglist des Juju"] = {
16327,
},
["Macht des Juju"] = {
16329,
},
["Ruf von Valeastrasz"] = {
16349,
},
["Chromatischer Schutz"] = {
16372,
},
["Temperaturanzeige"] = {
16378,
},
["Brut-Herausforderung an Urok"] = {
16447,
},
["Glimmernetz beschwören"] = {
16450,
},
["Sengschlag"] = {
16454,
},
["Gabe des Steins"] = {
16470,
},
["Benebelnder Schmerz"] = {
16528,
},
["Unreifer Giftbeutel"] = {
16537,
},
["Knochenstachel"] = {
16550,
},
["Teufelsstoß"] = {
16551,
},
["Flammenzorn"] = {
16559,
461151,
461154,
},
["Noggenfogger-Elixier"] = {
16589,
},
["Shahram"] = {
16602,
},
["Dämonengabel"] = {
16603,
},
["Dämonengeschmiedete Brustplatte"] = {
16611,
16667,
},
["Temporalriss versetzen"] = {
16613,
},
["Blitzschlagschaden hinzufügen - Waffe 03"] = {
16615,
},
["Löwenherz"] = {
409580,
},
["Proc Selbst-Unverwundbarkeit"] = {
16620,
},
["Stumpfe Waffe intensivieren V"] = {
16622,
},
["Thoriumschildstachel"] = {
16623,
16651,
},
["Teufelshundgeist einfangen"] = {
16627,
},
["Höllenbestiengeist einfangen"] = {
16628,
},
["Eingestellter Dämpfer"] = {
16629,
},
["Thoriumrüstung"] = {
16642,
},
["Thoriumgürtel"] = {
16643,
},
["Thoriumarmschienen"] = {
16644,
},
["Strahlender Gürtel"] = {
16645,
},
["Imperiale Plattenschultern"] = {
16646,
},
["Imperialer Plattengürtel"] = {
16647,
},
["Strahlende Brustplatte"] = {
16648,
},
["Imperiale Plattenarmschienen"] = {
16649,
},
["Wilddornpanzerung"] = {
16650,
},
["Thoriumstiefel"] = {
16652,
},
["Thoriumhelm"] = {
16653,
},
["Strahlende Handschuhe"] = {
16654,
1257478,
},
["Feurige Plattenstulpen"] = {
16655,
},
["Strahlende Stiefel"] = {
16656,
},
["Imperiale Plattenstiefel"] = {
16657,
},
["Imperialer Plattenhelm"] = {
16658,
},
["Strahlender Reif"] = {
16659,
},
["Schultern der Morgenröte"] = {
16660,
},
["Sturmstulpen"] = {
16661,
461737,
},
["Thoriumgamaschen"] = {
16662,
},
["Imperiale Plattenrüstung"] = {
16663,
},
["Runenverzierte Plattenschultern"] = {
16664,
},
["Runenverzierte Plattenstiefel"] = {
16665,
},
["Dämonische Rune"] = {
16666,
},
["Helm der weißen Seele"] = {
16724,
},
["Strahlende Gamaschen"] = {
16725,
},
["Runenverzierter Plattenhelm"] = {
16726,
},
["Helm des großen Häuptlings"] = {
16728,
},
["Löwenherzhelm"] = {
16729,
},
["Imperiale Plattengamaschen"] = {
16730,
},
["Runenverzierte Brustplatte"] = {
16731,
},
["Runenverzierte Plattengamaschen"] = {
16732,
},
["Täuschungskugel"] = {
16739,
},
["Festungsstulpen"] = {
16741,
},
["Verzauberter Thoriumhelm"] = {
16742,
},
["Verzauberte Thoriumgamaschen"] = {
16744,
},
["Verzauberte Thoriumbrustplatte"] = {
16745,
},
["Unverwundbarer Panzer"] = {
16746,
461735,
},
["Glücksbringer zusammenfügen"] = {
16781,
},
["Shy-Rotam beschwören"] = {
16796,
},
["Verbesserter Zorn"] = {
436287,
1248996,
},
["Verbessertes Mondfeuer"] = {
28854,
},
["Kahlholz-Fluch"] = {
16871,
},
["Schlachtzug-Stärkungszauber"] = {
16872,
},
["Großes Arkanelixier"] = {
17539,
17573,
},
["Feuermeer"] = {
16898,
},
["Hurrikan"] = {
1316319,
},
["Stärke des Champions"] = {
16916,
},
["Rüstungszertrümmerung"] = {
16928,
},
["Rache des Vorfahren"] = {
1314143,
},
["Thoriumgroßschwert"] = {
16960,
},
["Kahlholzhacke"] = {
16965,
},
["Veredelter Thoriumhammer"] = {
16967,
},
["Verschnörkelte Thoriumhandaxt"] = {
16969,
},
["Dämmerungsschneide"] = {
16970,
},
["Gewaltige Thoriumstreitaxt"] = {
16971,
},
["Verzauberter Kampfhammer"] = {
16973,
},
["Loderflammenrapier"] = {
16978,
},
["Runenschneide"] = {
16980,
},
["Feuerkugel"] = {
16982,
},
["Beschaulichkeit"] = {
16983,
1291103,
},
["Vulkanischer Hammer"] = {
16984,
},
["Blutkralle"] = {
16986,
},
["Dunkelspeer"] = {
16987,
},
["Hammer der Titanen"] = {
16988,
},
["Flagge aufstellen"] = {
16989,
},
["Arkanitchampion"] = {
16990,
},
["Vernichter"] = {
16991,
},
["Frostwache"] = {
16992,
},
["Meisterlicher Sturmhammer"] = {
16993,
},
["Arkanitschnitter"] = {
16994,
},
["Herzsucher"] = {
16995,
},
["Brandpulver"] = {
16996,
},
["Magie verschlingen"] = {
20426,
20427,
20428,
},
["Zelt zerstören"] = {
17015,
},
["Signalfackel platzieren"] = {
17016,
},
["Feuerwasser der Winterfelle"] = {
17038,
},
[" Dämmerungstrickfalle"] = {
17045,
},
["Ruf erhöhen"] = {
17047,
24226,
465675,
1284783,
},
["Seele holen"] = {
17048,
1234594,
},
["Verfall"] = {
446392,
450110,
},
["Pamelas Puppe herstellen"] = {
17133,
},
["Hirnhacker"] = {
17148,
},
["Schicksal"] = {
17152,
},
["Der grüne Turm"] = {
18097,
1325228,
},
["Geläutertes Wasser versprühen"] = {
17155,
},
["Mondbrunnenprobe nehmen"] = {
17161,
},
["Umis Yeti freigeben"] = {
17166,
},
["Schattenschuss"] = {
29641,
},
["Pantherkäfigschlüssel"] = {
17176,
},
["Wohltat des Lebens"] = {
17179,
},
["Transmutieren: Arkanit"] = {
17187,
},
["Sickernde Weide"] = {
17196,
462628,
},
["Winterspringfrostsäbler"] = {
17229,
},
["Wildes Wachstum"] = {
446395,
},
["Mal des Drachenlords"] = {
17252,
},
["Stinkenden Schädel testen"] = {
17271,
},
["Herz der Schuppe"] = {
17275,
},
["Kanonenfeuer"] = {
1233908,
},
["Smokeys Feuerzeug"] = {
17283,
},
["Stratholme, Heiliges Wasser"] = {
17291,
},
["Aura der Reue"] = {
17328,
},
["Hängender Faden"] = {
17330,
},
["Fangzahn der Kristallspinne"] = {
17331,
},
["Argentumdämmerung"] = {
17350,
},
["Argentumrächer"] = {
17352,
},
["Egans Blaster"] = {
17368,
},
["Briefkasten von Stratholme öffnen"] = {
17432,
},
["Reif der Flamme"] = {
17447,
462858,
},
["Testament der Hoffnung"] = {
17448,
},
["Unlackierter Roboschreiter"] = {
17454,
},
["Lila Roboschreiter"] = {
17455,
},
["Rotblauer Roboschreiter"] = {
17456,
},
["Leuchtend grüner Roboschreiter"] = {
17458,
463005,
},
["Eisblauer Roboschreiter"] = {
17459,
},
["Frostwidder"] = {
17460,
},
["Rotes Skelettpferd"] = {
17462,
},
["Blaues Skelettpferd"] = {
17463,
},
["Braunes Skelettpferd"] = {
17464,
},
["Grünes Skelettschlachtross"] = {
17465,
},
["Unheilige Aura"] = {
17625,
},
["Streichelfisch, Tier"] = {
17468,
},
["Streichelstein, Tier"] = {
17469,
},
["Totenerweckung"] = {
1259093,
},
["Reliktfragment suchen"] = {
17474,
},
["Rivendares Todesstreitross"] = {
17481,
},
["Brandzeichen der Schädelesse"] = {
17484,
},
["Wappen der Vergeltung"] = {
17495,
},
["Malowns Zerschmetterer"] = {
17500,
},
["Hand von Timmy"] = {
17505,
},
["Seelenbrecher"] = {
17506,
},
["Pikkolo des Flammenfeuers"] = {
18400,
},
["Mächtige Wut"] = {
17528,
},
["Elixier der Weisen"] = {
17535,
17555,
1250787,
1250941,
},
["Kerlonian wecken"] = {
17536,
},
["Elixier der rohen Gewalt"] = {
17537,
17557,
},
["Elixier des Mungos"] = {
17538,
17571,
},
["Großer Steinschild"] = {
17540,
},
["Arkanschutz"] = {
17549,
},
["Mächtiger Wuttrank"] = {
17552,
},
["Überragender Manatrank"] = {
17553,
},
["Elixier der großen Verteidigung"] = {
17554,
},
["Transmutieren: Luft zu Feuer"] = {
17559,
},
["Transmutieren: Feuer zu Erde"] = {
17560,
},
["Transmutieren: Erde zu Wasser"] = {
17561,
},
["Transmutieren: Wasser zu Luft"] = {
17562,
},
["Transmutieren: Untod zu Wasser"] = {
17563,
},
["Transmutieren: Wasser zu Untod"] = {
17564,
},
["Transmutieren: Leben zu Erde"] = {
17565,
},
["Transmutieren: Erde zu Leben"] = {
17566,
},
["Blutpapagei beschwören"] = {
17567,
},
["Großer Steinschildtrank"] = {
17570,
},
["Läuterungstrank"] = {
17572,
},
["Großer Feuerschutztrank"] = {
17574,
},
["Großer Frostschutztrank"] = {
17575,
},
["Großer Naturschutztrank"] = {
17576,
},
["Großer Arkanschutztrank"] = {
17577,
},
["Großer Schattenschutztrank"] = {
17578,
},
["Großer Heiligschutztrank"] = {
17579,
},
["Erheblicher Manatrank"] = {
17580,
},
["Alchimistenstein"] = {
17619,
17632,
},
["Visionen der Vergangenheit"] = {
17623,
},
["Versteinerung"] = {
17624,
},
["Fläschchen der Titanen"] = {
17626,
17635,
},
["Destillierte Weisheit"] = {
17627,
},
["Oberste Macht"] = {
17628,
},
["Chromatischer Widerstand"] = {
17629,
},
["Fläschchen der Versteinerung"] = {
17634,
},
["Fläschchen mit destillierter Weisheit"] = {
17636,
},
["Fläschchen mit oberster Macht"] = {
17637,
},
["Fläschchen mit chromatischem Widerstand"] = {
17638,
},
["Wehklage der Banshee"] = {
17639,
},
["Anstecknadel der Argentumdämmerung"] = {
17670,
},
["Panda beschwören"] = {
17707,
330659,
1310331,
},
["Diablo beschwören"] = {
17708,
1310329,
},
["Zergling beschwören"] = {
17709,
1310330,
},
["Lebensstein-Heilung"] = {
17712,
},
["Leiden"] = {
20393,
20394,
20395,
20396,
},
["Verstohlenheit 06"] = {
17746,
},
["Schatten verzehren"] = {
20387,
20388,
20389,
20390,
20391,
20392,
},
["Modegeck"] = {
17816,
},
["Scharlachrote Illusion"] = {
19690,
},
["Angereicherter Manakeks"] = {
18071,
1226814,
},
["Einbruch der Nacht"] = {
23653,
},
["Gesegnete Sonnenfrucht"] = {
18124,
},
["Gesegneter Sonnenfruchtsaft"] = {
18140,
},
["Kodokombobulator"] = {
18153,
},
["Willenskraft erhöht"] = {
1248751,
},
["Manaregeneration"] = {
24363,
},
["Tüpfelgelbschwanz"] = {
18238,
},
["Gekochter glänzender Machtfisch"] = {
18239,
},
["Gegrillter Kalmar"] = {
18240,
},
["Rotkiemenfilet"] = {
18241,
},
["Scharfer geräucherter Barsch"] = {
18242,
},
["Nachtflossensuppe"] = {
18243,
},
["Gedünsteter Sonnenschuppenlachs"] = {
18244,
},
["Hummereintopf"] = {
18245,
},
["Machtfischsteak"] = {
18246,
},
["Gebackener Lachs"] = {
18247,
},
["Fachmännisches Angeln"] = {
19890,
},
["Kochfachmann"] = {
19887,
},
["Attacke des Direktors"] = {
18264,
},
["Tod durch Arbeiter"] = {
18307,
18308,
},
["Reitkodo"] = {
18363,
},
["Umhang des Feuers"] = {
18364,
18422,
},
["Begleiter heilen"] = {
18386,
},
["Schnelles Verblassen"] = {
18388,
},
["Winterzwirntunika"] = {
18403,
},
["Winterzwirnrobe"] = {
18404,
},
["Runenstofftasche"] = {
18405,
},
["Runenstoffrobe"] = {
18406,
},
["Runenstofftunika"] = {
18407,
},
["Aschenstoffweste"] = {
18408,
},
["Runenstoffumhang"] = {
18409,
},
["Geisterzwirngürtel"] = {
18410,
},
["Winterzwirnhandschuhe"] = {
18411,
},
["Aschenstoffhandschuhe"] = {
18412,
},
["Geisterzwirnhandschuhe"] = {
18413,
},
["Hellstoffrobe"] = {
18414,
},
["Hellstoffhandschuhe"] = {
18415,
},
["Geisterzwirnweste"] = {
18416,
},
["Runenstoffhandschuhe"] = {
18417,
},
["Aschenstoffumhang"] = {
18418,
},
["Teufelsstoffhose"] = {
18419,
},
["Hellstoffumhang"] = {
18420,
},
["Hexerzwirngamaschen"] = {
18421,
},
["Runenstoffstiefel"] = {
18423,
},
["Winterzwirnhose"] = {
18424,
},
["Aschenstoffhose"] = {
18434,
},
["Robe der Winternacht"] = {
18436,
},
["Teufelsstoffstiefel"] = {
18437,
},
["Runenstoffhose"] = {
18438,
},
["Hellstoffhose"] = {
18439,
},
["Mondstoffgamaschen"] = {
18440,
},
["Geisterzwirnhose"] = {
18441,
},
["Teufelsstoffkapuze"] = {
18442,
},
["Runenstoffstirnband"] = {
18444,
},
["Mondstofftasche"] = {
18445,
},
["Hexerzwirnrobe"] = {
18446,
},
["Mondstoffweste"] = {
18447,
},
["Mondstoffschultern"] = {
18448,
},
["Runenstoffschultern"] = {
18449,
},
["Hexerzwirnturban"] = {
18450,
},
["Teufelsstoffrobe"] = {
18451,
},
["Mondstoffreif"] = {
18452,
},
["Teufelsstoffschultern"] = {
18453,
},
["Handschuhe der Zauberbeherrschung"] = {
18454,
},
["Bodenlose Tasche"] = {
18455,
463972,
},
["Trachten des wahren Glaubens"] = {
18456,
},
["Robe des Erzmagiers"] = {
18457,
},
["Robe der Leere"] = {
18458,
},
["Ritual der Verdammnis"] = {
18540,
},
["Dämonenhacke"] = {
18559,
},
["Mondstoff"] = {
18560,
},
["Rasche Heilung"] = {
24546,
468531,
},
["Schwächende Krankheit"] = {
18633,
},
["Gesundheit wegsaugen"] = {
18652,
},
["Schmieden"] = {
18711,
},
["Hand von Iruxos"] = {
18762,
},
["Unheilige Macht"] = {
1220668,
1287768,
},
["Himmelssegen"] = {
18787,
},
["Wirbelwindaxt"] = {
18797,
},
["Fokus"] = {
18803,
},
["Einsicht"] = {
18820,
},
["Opferung des Retters"] = {
18826,
},
["Lilienwurzel herbeizaubern"] = {
18831,
},
["Lilienwurzel"] = {
18832,
},
["Nimboyas behängte Pike herstellen"] = {
18887,
},
["Das Löwenhorn von Stormwind"] = {
20847,
},
["Termitenfass öffnen"] = {
18952,
},
["Leben wiederherstellen"] = {
18956,
18957,
},
["Mondklaue beschwören"] = {
18974,
19138,
},
["Reliktbündel herstellen"] = {
18987,
},
["Grauer Kodo"] = {
18989,
},
["Brauner Kodo"] = {
18990,
},
["Grüner Kodo"] = {
18991,
},
["Graublauer Kodo"] = {
18992,
},
["Geronnene Fäulnis herstellen"] = {
19029,
},
["Schwere Skorpidarmschienen"] = {
19048,
},
["Tückische Lederstulpen"] = {
19049,
},
["Grüne Drachenschuppenbrustplatte"] = {
19050,
},
["Schwere Skorpidweste"] = {
19051,
},
["Tückische Lederarmschienen"] = {
19052,
},
["Schimärenhandschuhe"] = {
19053,
},
["Rote Drachenschuppenbrustplatte"] = {
19054,
},
["Runenverzierte Lederstulpen"] = {
19055,
},
["Unverwüstliches Rüstungsset"] = {
19057,
},
["Vulkanische Gamaschen"] = {
19059,
},
["Grüne Drachenschuppengamaschen"] = {
19060,
},
["Lebendige Schultern"] = {
19061,
},
["Eisenfederschultern"] = {
19062,
},
["Schimärenstiefel"] = {
19063,
},
["Schwere Skorpidstulpen"] = {
19064,
},
["Runenverzierte Lederarmschienen"] = {
19065,
},
["Frostsäblerstiefel"] = {
19066,
},
["Sturmschleierhose"] = {
19067,
},
["Kriegsbärenharnisch"] = {
19068,
},
["Magische Bohnen pflanzen"] = {
19069,
},
["Schwerer Skorpidgürtel"] = {
19070,
},
["Tückisches Lederstirnband"] = {
19071,
},
["Runenverzierter Ledergürtel"] = {
19072,
},
["Schimärengamaschen"] = {
19073,
},
["Frostsäblergamaschen"] = {
19074,
},
["Schwere Skorpidgamaschen"] = {
19075,
},
["Vulkanische Brustplatte"] = {
19076,
},
["Blaue Drachenschuppenbrustplatte"] = {
19077,
},
["Lebendige Gamaschen"] = {
19078,
},
["Sturmschleierrüstung"] = {
19079,
},
["Kriegsbärenwollwäsche"] = {
19080,
},
["Schimärenweste"] = {
19081,
},
["Runenverziertes Lederstirnband"] = {
19082,
},
["Tückische Lederhose"] = {
19083,
},
["Teufelssaurierstulpen"] = {
19084,
},
["Schwarze Drachenschuppenbrustplatte"] = {
19085,
},
["Eisenfederbrustplatte"] = {
19086,
},
["Frostsäblerhandschuhe"] = {
19087,
},
["Schwerer Skorpidhelm"] = {
19088,
},
["Blaue Drachenschuppenschultern"] = {
19089,
},
["Sturmschleierschultern"] = {
19090,
},
["Runenverzierte Lederhose"] = {
19091,
},
["Tückischer Ledergürtel"] = {
19092,
},
["Onyxiaschuppenumhang"] = {
19093,
22683,
},
["Schwarze Drachenschuppenschultern"] = {
19094,
},
["Lebendige Brustplatte"] = {
19095,
},
["Teufelssauriergamaschen"] = {
19097,
},
["Tückische Lederrüstung"] = {
19098,
},
["Schwere Skorpidschultern"] = {
19100,
},
["Vulkanische Schultern"] = {
19101,
},
["Runenverzierte Lederrüstung"] = {
19102,
},
["Runenverzierte Lederschultern"] = {
19103,
},
["Frostsäblertunika"] = {
19104,
},
["Onyxiaschuppenbrustplatte"] = {
19106,
},
["Schwarze Drachenschuppengamaschen"] = {
19107,
},
["Tee mit Zucker"] = {
19199,
},
["Zaubersperre"] = {
20433,
20434,
},
["Smokeys Sprengstoff platzieren"] = {
19250,
},
["Verbessertes Totstellen"] = {
24432,
},
["Kristall von Zin-Malor"] = {
19307,
},
["Mechanischen Yeti beschwören"] = {
19363,
},
["Edelstein der Schlange"] = {
19470,
},
["Besudeltes Blut"] = {
20429,
20430,
20431,
20432,
},
["Paranoia"] = {
20435,
},
["Salbe auftragen"] = {
19512,
},
["Eisklauenbären zähmen"] = {
19548,
},
["Wasserprobe einholen"] = {
19564,
19565,
},
["Salzstreuer"] = {
19566,
},
["Verbessertes Tier heilen"] = {
23560,
},
["Geistermagneten platzieren"] = {
19588,
},
["Manaverjüngung"] = {
19634,
},
["Prismastein"] = {
19638,
},
["Silberdietrich"] = {
19646,
},
["Golddietrich"] = {
19649,
},
["Echtsilberdietrich"] = {
19651,
},
["Arkanitdietrich"] = {
20709,
},
["Großen Klippeneber zähmen"] = {
19674,
},
["Schneeleoparden zähmen"] = {
19687,
},
["Erwachsenen Ebenenschreiter zähmen"] = {
19688,
},
["Präriepirscher zähmen"] = {
19689,
},
["Sturzflieger zähmen"] = {
19692,
},
["Scheckigen Terroreber zähmen"] = {
19694,
},
["Brandungskriecher zähmen"] = {
19696,
},
["Gepanzerten Skorpid zähmen"] = {
19697,
},
["Waldweberlauerer zähmen"] = {
19693,
},
["Pirschenden Nachtsäbler zähmen"] = {
19699,
},
["Strigidkreischer zähmen"] = {
19700,
},
["Schmuckstück benutzen"] = {
19719,
},
["Anhänger kombinieren"] = {
19720,
},
["Segen der Macht"] = {
25291,
},
["Segen der Weisheit"] = {
25290,
},
["Schreckenskralle"] = {
19755,
},
["Thoriumgranate"] = {
19769,
19790,
},
["Lebensechte Kröte beschwören"] = {
19772,
},
["Dunkeleisenbombe"] = {
19784,
19799,
},
["Stille widerstehen 07"] = {
19786,
},
["Thoriumapparat"] = {
19791,
},
["Thoriumgewehr"] = {
19792,
},
["Lebensechte mechanische Kröte"] = {
19793,
},
["Zaubermachtschutzbrille Xtrem Plus"] = {
19794,
},
["Thoriumröhre"] = {
19795,
},
["Dunkeleisengewehr"] = {
19796,
},
["Thoriumpatronen"] = {
19800,
},
["Einlullender Schuss"] = {
19801,
},
["Arkanitdrachling"] = {
19804,
19830,
1318325,
},
["Meisterliche Zielattrappe"] = {
19805,
19814,
},
["Empfindlicher Arkanitwandler"] = {
19815,
},
["Modularer Stimmenverstärker"] = {
19819,
},
["Arkane Bombe"] = {
19821,
19831,
},
["Schutzbrille des Meisteringenieurs"] = {
19825,
},
["Fehlerloses Arkanitgewehr"] = {
19833,
},
["QAEnchant Cloak +7 Fire Resistance"] = {
19932,
},
["Illusion: Schwarzer Drachkin"] = {
19937,
},
["Peon wecken"] = {
19938,
},
["Armschiene - Große Intelligenz"] = {
20008,
},
["Armschiene - Überragende Willenskraft"] = {
20009,
},
["Armschiene - Überragende Stärke"] = {
20010,
},
["Armschiene - Überragende Ausdauer"] = {
20011,
},
["Handschuhe - Große Beweglichkeit"] = {
20012,
},
["Handschuhe - Große Stärke"] = {
20013,
},
["Umhang - Großer Widerstand"] = {
20014,
},
["Umhang - Überragende Verteidigung"] = {
20015,
},
["Schild - Erhebliche Willenskraft"] = {
20016,
},
["Schild - Große Ausdauer"] = {
20017,
},
["Stiefel - Große Ausdauer"] = {
20020,
},
["Stiefel - Große Beweglichkeit"] = {
20023,
},
["Stiefel - Willenskraft"] = {
20024,
},
["Brust - Große Werte"] = {
20025,
},
["Brust - Erhebliche Ausdauer"] = {
20026,
},
["Brust - Erhebliche Intelligenz"] = {
20028,
},
["Waffe - Eisiger Hauch"] = {
20029,
},
["Zweihandwaffe - Überragender Einschlag"] = {
20030,
},
["Waffe - Überragendes Schlagen"] = {
20031,
},
["Waffe - Lebensdiebstahl"] = {
20032,
},
["Waffe - Unheilige Waffe"] = {
20033,
},
["Waffe - Kreuzfahrer"] = {
20034,
},
["Zweihandwaffe - Erhebliche Willenskraft"] = {
20035,
},
["Zweihandwaffen - Erhebliche Intelligenz"] = {
20036,
},
["Große ewige Essenz"] = {
20039,
},
["Geringe ewige Essenz"] = {
20040,
},
["Runenverzierte Arkanitrute"] = {
20051,
},
["Segnung"] = {
23236,
},
["Verzaubertes Gaeasamenkorn"] = {
20269,
},
["Termiten fangen"] = {
20274,
},
["Verbessertes Siegel des Kreuzfahrers"] = {
28852,
},
["Samuels sterbliche Überreste begraben"] = {
20364,
},
["Verbesserter Hammer der Gerechtigkeit"] = {
24188,
},
["Verzauberter Resonitkristall"] = {
20513,
},
["Kapitel 1 binden"] = {
20529,
},
["Kapitel 2 binden"] = {
20530,
},
["Kapitel 3 binden"] = {
20531,
},
["Windschnitter"] = {
20586,
},
["Der immervolle Becher des struppigen John"] = {
20587,
},
["Undermine-Muschelsuppe"] = {
20626,
},
["Medizinbeutel der Furbolgs"] = {
20631,
},
["Sengpfeil"] = {
29638,
},
["Seelenstein-Auferstehung"] = {
20707,
20762,
20763,
20764,
20765,
},
["Karangs Banner beschwören"] = {
20737,
},
["Triage"] = {
20804,
},
["Düsterwasser holen"] = {
20814,
},
["Flimmerkernmantel"] = {
20848,
},
["Flimmerkernhandschuhe"] = {
20849,
},
["Kernhundstiefel"] = {
20853,
},
["Schmelzhelm"] = {
20854,
},
["Schwarze Drachenschuppenstiefel"] = {
20855,
},
["Feuriger Kettengurt"] = {
20872,
},
["Feurige Kettenschultern"] = {
20873,
},
["Dunkeleisenarmschienen"] = {
20874,
},
["Rumsey-Rum"] = {
20875,
},
["Dunkeleisengamaschen"] = {
20876,
},
["Vitalität"] = {
1220770,
},
["Dunkeleisenhäscher"] = {
20890,
},
["Dunkeleisenzerstörer"] = {
20897,
},
["Mithrilkopfforelle"] = {
20916,
},
["Melodische Ekstase"] = {
21050,
},
["Archimondes Echo"] = {
21079,
},
["Maraudon-Portal"] = {
21127,
},
["Lebkuchen"] = {
21143,
},
["Eierflip"] = {
21144,
21149,
},
["Räuderipper"] = {
21151,
461682,
},
["Erderschütterer"] = {
21152,
},
["Knochenhäschers Schneide"] = {
21153,
},
["Auge von Sulfuras"] = {
21160,
460462,
},
["Sulfuronhammer"] = {
21161,
460460,
},
["Schneeball"] = {
21343,
25677,
},
["Rysons Himmelsauge"] = {
21171,
21425,
},
["Donnerschlag beschwören"] = {
21180,
461689,
464945,
},
["Schattenschlag beschwören"] = {
21181,
461688,
464946,
},
["Rückgratschnitter"] = {
21185,
461700,
},
["Verderbte Furcht"] = {
27780,
462229,
},
["Aspekt von Neptulon"] = {
21332,
},
["Guses Signal platzieren"] = {
21355,
},
["Rune des geschmolzenen Kerns löschen"] = {
21358,
},
["Jeztors Signal platzieren"] = {
21370,
},
["Mulvericks Signal platzieren"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Heilgebräu"] = {
21393,
21394,
},
["Rysons Signal platzieren"] = {
21537,
21538,
},
["Schredder herstellen"] = {
21544,
21565,
},
["Gebet der Seelenstärke"] = {
21562,
21564,
},
["Ichmans Signal platzieren"] = {
21728,
},
["Slidores Signal platzieren"] = {
21729,
},
["Vipores Signal platzieren"] = {
21730,
},
["Dauerhafte Skelettillusion"] = {
21751,
},
["Frostwolf Muzzle DND"] = {
21794,
},
["Schneemann"] = {
21848,
},
["Gabe der Wildnis"] = {
21849,
21850,
},
["Alterac Ram Collar DND"] = {
21866,
},
["Flüssigkeit des orangefarbenen Kristalls sammeln"] = {
21884,
},
["Schlangenstrunkranke heilen"] = {
21885,
},
["Schneide des Winters"] = {
21913,
},
["Elixier der Frostmacht"] = {
21923,
},
["Waffe - Wintermacht"] = {
21931,
},
["Schneemeister 9000"] = {
21935,
21940,
},
["Handschuhe des Altvaters"] = {
21943,
},
["Grünes Festtagshemd"] = {
21945,
},
["Worte von Celebras rezitieren"] = {
21950,
},
["Gift bannen"] = {
21954,
},
["Schlingwurzel"] = {
21955,
},
["Körperlicher Schutz"] = {
21956,
23506,
},
["Amulett der Vereinigung herstellen"] = {
21957,
},
["Derbes Herz"] = {
21958,
},
["Geist manifestieren"] = {
21960,
},
["Mal der Auserwählten"] = {
21969,
},
["Einhüllende Schatten"] = {
21978,
},
["Talismans des Bindens"] = {
21991,
},
["Zorn der Winde"] = {
21992,
468156,
},
["QAEnchant Bracer +9 Strength"] = {
22051,
},
["QAEnchant Bracer +9 Stamina"] = {
22052,
},
["QAEnchant Bracer +9 Spirit"] = {
22053,
},
["QAEnchant Bracer +7 Intellect"] = {
22054,
},
["QAEnchant Chest +100 Health"] = {
22089,
},
["QAEnchant Chest +100 Mana"] = {
22090,
},
["QAEnchant Cloak +5 Resistances"] = {
22091,
},
["QAEnchant Cloak +70 Armor"] = {
22092,
},
["QAEnchant 2H Weapon +9 Damage"] = {
22094,
},
["QAEnchant Weapon +5 Damage"] = {
22095,
},
["QAEnchant Shield +7 Stamina"] = {
22098,
},
["QAEnchant Shield +8 Frost Resistance"] = {
22099,
},
["QAEnchant Shield +9 Spirit"] = {
22100,
},
["QAEnchant Boots +7 Agility"] = {
22101,
},
["QAEnchant Boots +5 Spirit"] = {
22102,
},
["QAEnchant Boots +7 Stamina"] = {
22103,
},
["QAEnchant Gloves +7 Strength"] = {
22104,
},
["QAEnchant Gloves +7 Agility"] = {
22105,
},
["QAEnchant Gloves +1% Haste"] = {
22106,
},
["Waffe - Zauberkraft"] = {
22749,
},
["Heilung"] = {
1317424,
},
["Befehlsruf"] = {
403215,
},
["Zartes Wolfsteak"] = {
22480,
},
["Amethystphiole füllen"] = {
22562,
},
["Rückruf"] = {
22563,
22564,
},
["Ar'lia beschwören"] = {
22567,
},
["Wilder Biss"] = {
31018,
},
["5% Geschwindigkeitsbonus"] = {
22586,
},
["8% Geschwindigkeitsbonus"] = {
22587,
},
["10% Geschwindigkeitsbonus"] = {
22588,
},
["13% Geschwindigkeitsbonus"] = {
22589,
},
["15% Geschwindigkeitsbonus"] = {
22590,
},
["Flammenmantel der Dämmerung"] = {
22593,
},
["Frostmantel der Dämmerung"] = {
22594,
},
["Schattenmantel der Dämmerung"] = {
22596,
},
["Naturmantel der Dämmerung"] = {
22597,
},
["Arkaner Mantel der Dämmerung"] = {
22598,
},
["Chromatischer Mantel der Dämmerung"] = {
22599,
},
["Machtreaktive Scheibe"] = {
22618,
22620,
22797,
},
["Eskhandars Krallenhieb"] = {
22639,
},
["Eskhandars Wut"] = {
22640,
1223975,
},
["Feldreparaturbot-74A"] = {
22700,
22704,
},
["Schattenhauthandschuhe"] = {
22711,
},
["Schwarzes Schlachtross"] = {
22717,
},
["Schwarzer Kriegskodo"] = {
22718,
},
["Schwarzer Schlachtenschreiter"] = {
22719,
},
["Schwarzer Kriegswidder"] = {
22720,
},
["Schwarzer Kriegsraptor"] = {
22721,
},
["Rotes Skelettschlachtross"] = {
22722,
},
["Schwarzer Kriegstiger"] = {
22723,
},
["Schwarzer Kriegswolf"] = {
22724,
},
["Kernrüstungsset"] = {
22725,
22727,
},
["Erheblicher Verjüngungstrank"] = {
22732,
},
["Ogeranzug der Gordok"] = {
22736,
},
["Waffe - Heilkraft"] = {
22750,
},
["Waffe schärfen - Kritisch"] = {
22756,
},
["Elementarwetzstein"] = {
22757,
},
["Flimmerkernwickeltücher"] = {
22759,
},
["Runn Tum Knolle Surprise"] = {
22761,
},
["Verringerte Wutkosten 'Kniesehne'"] = {
22778,
459608,
},
["Biznicks 247x128 treffsicheres Zielfernrohr"] = {
22779,
22793,
},
["Grüner Gordokgrog"] = {
22789,
},
["Kreegs Hauweg Starkbier"] = {
22790,
},
["Dornling pflanzen"] = {
22792,
},
["Kernscharfschützengewehr"] = {
22795,
},
["Geschwindigkeit des Geisterwolfs"] = {
22801,
459606,
},
["Verbesserte Wasseratmung"] = {
22807,
},
["Arkanum der Schnelligkeit"] = {
22840,
},
["Arcanum des Fokus"] = {
22844,
},
["Arkanum des Schutzes"] = {
22846,
},
["Schaden des Jägertiers erhöht"] = {
22854,
423484,
},
["Pimgibs Halsband"] = {
22855,
},
["Gürtel des Erzmagiers"] = {
22866,
},
["Teufelsstoffhandschuhe"] = {
22867,
},
["Infernohandschuhe"] = {
22868,
},
["Mondstoffhandschuhe"] = {
22869,
},
["Schutzumhang der Verteidigung"] = {
22870,
},
["Schurken-Gruppenkontrolle aufheben"] = {
22891,
},
["Mondstoffrobe"] = {
22902,
},
["Unbefeuerte Klinge platzieren"] = {
22905,
},
["Ramme Klinge in Onyxia"] = {
22906,
462675,
},
["Gurt der Einsicht"] = {
22921,
},
["Mungostiefel"] = {
22922,
},
["Armschienen der schnellen Flucht"] = {
22923,
},
["Chromatischer Umhang"] = {
22926,
},
["Balg der Wildnis"] = {
22927,
},
["Veränderlicher Umhang"] = {
22928,
},
["Teufelsrankensplitter versiegeln"] = {
22949,
},
["Die Spaltung"] = {
22989,
},
["Die Vereinigung"] = {
22990,
},
["Schlachtstandarte"] = {
23034,
23035,
23538,
23539,
},
["Alarm-o-bot beschwören"] = {
23004,
},
["Mächtige Zephyriumladung"] = {
23008,
23080,
},
["Waisenkind rufen"] = {
23012,
23013,
},
["Kristallgefängnis"] = {
23015,
},
["Arkane Brillanz"] = {
23028,
},
["Manaschild-Absorption erhöht"] = {
23037,
459599,
},
["Bannfluch rufen"] = {
23041,
461962,
},
["Segnung rufen"] = {
23042,
461961,
},
["Chance auf Zauberunterbrechung für 'Gedankenschlag' verringert"] = {
23043,
459604,
},
["Chance auf Zauberunterbrechung für 'Sengender Schmerz' verringert"] = {
23046,
459607,
},
["Sprintdauer erhöht"] = {
23049,
459605,
},
["Kroshius entzünden"] = {
23054,
},
["Fix Ritual Bell (DND)"] = {
23058,
},
["Schlachtkräher"] = {
1317480,
},
["Ritualknoten reaktivieren"] = {
23061,
},
["Fix Ritual Candle (DND)"] = {
23062,
},
["Dichtes Dynamit"] = {
23063,
},
["Stein werfen"] = {
23065,
},
["EZ-Thro-Dynamit II"] = {
23069,
},
["Echtsilberumwandler"] = {
23071,
},
["Gyrofrosteisreflektor"] = {
23077,
},
["Goblin-Überbrückungskabel XL"] = {
23078,
},
["Großer Rekombobulator"] = {
23079,
},
["Hyperstrahlender Flammenreflektor"] = {
23081,
},
["Ultrablendender Schattenreflektor"] = {
23082,
},
["Alarm-O-Bot"] = {
23096,
},
["Feuerreflektor"] = {
23097,
},
["Das Auge der Offenbarung"] = {
23101,
},
["Weltvergrößerer"] = {
23126,
23129,
},
["Frostreflektor"] = {
23131,
},
["Schattenreflektor"] = {
23132,
},
["Gnomenkampfhuhn"] = {
23133,
1317479,
},
["Mobile Bombe"] = {
23134,
},
["Schwerer Lederball"] = {
23135,
23190,
},
["J'eevee erlösen"] = {
23136,
},
["QAEnchant Weapon Crusader"] = {
23141,
},
["QAEnchant Weapon Icy Chill"] = {
23142,
},
["QAEnchant Weapon Spell Power"] = {
23143,
},
["QAEnchant Weapon Healing Power"] = {
23144,
},
["Balance von Licht und Schatten"] = {
23151,
463008,
},
["Xorothianisches Schreckensross herbeirufen"] = {
23152,
},
["Arkaner Schuss Manareduzierung"] = {
23157,
},
["Fleck des Schattens"] = {
23179,
},
["Wichtel freigeben"] = {
23180,
},
["Stellt Rhok'delar her"] = {
23192,
462623,
},
["Orakel platzieren"] = {
23204,
},
["Geister austreiben"] = {
23208,
},
["Verstohlenheitsentdeckung 10"] = {
23217,
},
["Schneller Schattensäbler"] = {
23219,
},
["Schneller Dämmersäbler"] = {
23220,
},
["Schneller Frostsäbler"] = {
23221,
},
["Schneller gelber Roboschreiter"] = {
23222,
},
["Schneller weißer Roboschreiter"] = {
23223,
},
["Schneller grüner Roboschreiter"] = {
23225,
},
["Schneller Palomino"] = {
23227,
},
["Schnelles weißes Ross"] = {
23228,
},
["Schnelles braunes Ross"] = {
23229,
},
["Band 1 binden"] = {
23231,
},
["Band 2 binden"] = {
23232,
},
["Band 3 binden"] = {
23233,
},
["Schneller brauner Widder"] = {
23238,
},
["Schneller grauer Widder"] = {
23239,
},
["Schneller weißer Widder"] = {
23240,
},
["Schneller blauer Raptor"] = {
23241,
},
["Schneller olivfarbener Raptor"] = {
23242,
},
["Schneller orangener Raptor"] = {
23243,
},
["Purpurnes Skelettschlachtross"] = {
23246,
},
["Großer weißer Kodo"] = {
23247,
},
["Großer grauer Kodo"] = {
23248,
},
["Großer brauner Kodo"] = {
23249,
},
["Schneller brauner Wolf"] = {
23250,
},
["Schneller Waldwolf"] = {
23251,
},
["Schneller grauer Wolf"] = {
23252,
},
["Seele erlösen"] = {
23254,
},
["Feurige Aura"] = {
23266,
461694,
},
["Ephemere Macht"] = {
23271,
461680,
},
["Immunität Bezauberung/Furcht/Verwandlung"] = {
23273,
},
["Immunität gegen Furcht/Verwandlung/Verlangsamung"] = {
23274,
},
["Immunität Furcht/Verwandlung/Betäuben"] = {
23276,
},
["Immunität Bezauberung/Furcht/Betäuben"] = {
23277,
},
["Richturteil des Kreuzfahrers erhöht"] = {
23300,
},
["Schneller Sturmsäbler"] = {
23338,
},
["Transformieren!"] = {
23359,
},
["Barbarische Armschienen"] = {
23399,
},
["Sanfte Landung"] = {
23409,
},
["Albinoschnappkiefer beschwören"] = {
23428,
},
["Flachkopfschnappkiefer beschwören"] = {
23429,
},
["Olivfarbenen Schnappkiefer beschwören"] = {
23430,
},
["Lederrückenschnappkiefer beschwören"] = {
23431,
},
["Falkenschnabelschnappkiefer beschwören"] = {
23432,
},
["Kritische Heiligzauber erhöht"] = {
23435,
},
["Everlook Transporter"] = {
23442,
},
["Geschwindigkeit"] = {
1213972,
},
["Gnomischer Transporter"] = {
23453,
},
["Schlangenexplosionsfeuerwerk"] = {
23507,
},
["Frostwolfheuler"] = {
23509,
},
["Streitwidder der Stormpike"] = {
23510,
},
["Botschaft für die Wildhammer plazieren"] = {
23514,
},
["Winzigen Roten Drachen beschwören"] = {
23530,
},
["Winzigen Grünen Drachen beschwören"] = {
23531,
},
["Angereicherte Ration der Warsongschlucht"] = {
23540,
},
["Eiserne Ration der Warsongschlucht"] = {
23541,
},
["Feldration der Warsongschlucht"] = {
23542,
},
["Luffaschwamm"] = {
23595,
},
["Verringerte Bedrohung"] = {
23604,
},
["Zauber-Verwundbarkeit"] = {
23605,
},
["Schwerer Gürtel der Holzschlundfeste"] = {
23628,
},
["Schwere Stiefel der Holzschlundfeste"] = {
23629,
},
["Gurt der Dämmerung"] = {
23632,
},
["Handschuhe der Dämmerung"] = {
23633,
},
["Dunkeleisenhelm"] = {
23636,
},
["Dunkeleisenstulpen"] = {
23637,
},
["Schwarze Amnestie"] = {
23638,
},
["Schattenzorn"] = {
23639,
},
["Stundenglassand"] = {
23645,
},
["Ebenholzhand"] = {
23650,
},
["Finsterer Streiter"] = {
23652,
},
["Weisheit der Holzschlundfeste"] = {
23662,
},
["Mantel der Holzschlundfeste"] = {
23663,
},
["Argentumstiefel"] = {
23664,
},
["Argentumschultern"] = {
23665,
},
["Flimmerkernrobe"] = {
23666,
},
["Flimmerkerngamaschen"] = {
23667,
},
["Bestienkartenset"] = {
23677,
},
["Kriegsfürstenkartenset"] = {
23678,
},
["Elementarkartenset"] = {
23679,
},
["Portalkartenset"] = {
23680,
},
["Heldentum"] = {
23689,
1213419,
},
["Wirbelnder Nether"] = {
23701,
1213411,
},
["Aura des blauen Drachen"] = {
23688,
1213421,
},
["Alterac Manakeks"] = {
23692,
},
["Alteracquellwasser"] = {
23698,
},
["Macht der Holzschlundfeste"] = {
23703,
},
["Kampfhandschuhe der Holzschlundfeste"] = {
23704,
},
["Stiefel der Dämmerung"] = {
23705,
},
["Goldener Mantel der Dämmerung"] = {
23706,
},
["Lavagürtel"] = {
23707,
},
["Chromatische Stulpen"] = {
23708,
},
["Kernhundgürtel"] = {
23709,
},
["Geschmolzener Gürtel"] = {
23710,
},
["Ungezähmter Furor"] = {
23719,
469828,
},
["Segen des schwarzen Buches"] = {
23720,
467459,
},
["Erfüllt mit arkaner Macht"] = {
23721,
467446,
},
["Gedankensprung"] = {
23723,
467141,
},
["Rune der Metamorphose"] = {
23724,
},
["Geschenk des Lebens"] = {
23725,
467499,
},
["Gifttotem"] = {
23726,
467511,
},
["Blendendes Licht"] = {
23733,
467522,
},
["Naturverbundenheit"] = {
23734,
467523,
},
["Aegis der Bewahrung"] = {
23780,
467525,
},
["Mächtiges Gegengift"] = {
23786,
23787,
},
["Waffe - Stärke"] = {
23799,
},
["Waffe - Beweglichkeit"] = {
23800,
},
["Armschiene - Manaregeneration"] = {
23801,
},
["Armschiene - Heilkraft"] = {
23802,
},
["Waffe - Mächtige Willenskraft"] = {
23803,
},
["Waffe - Mächtige Intelligenz"] = {
23804,
},
["Jubling beschwören"] = {
23811,
},
["Ei ausbrüten"] = {
23851,
},
["Abklingzeit für Jubling"] = {
23853,
},
["Siegel der Dämmerung"] = {
23930,
1219539,
1219548,
1220514,
1223348,
1223349,
1223350,
1223351,
1223352,
1223353,
1223354,
1223355,
1223357,
1223367,
1223368,
1223370,
1223371,
1223372,
1223373,
1223374,
1223375,
1223376,
1223379,
1223380,
1223381,
1223382,
1223383,
1223384,
1223385,
1223386,
1223387,
},
["Gegenstand - Schwaches Lauftempo"] = {
23990,
},
["Schaden absorbieren"] = {
23991,
25746,
25747,
25750,
},
["Erntegabe"] = {
24006,
},
["Leicht verbessertes Bewegungstempo"] = {
24090,
},
["Blutrebenweste"] = {
24091,
},
["Blutrebengamaschen"] = {
24092,
},
["Blutrebenstiefel"] = {
24093,
},
["Urzeitliches Fledermaushautwams"] = {
24121,
},
["Urzeitliche Fledermaushauthandschuhe"] = {
24122,
},
["Urzeitliche Fledermaushautarmschienen"] = {
24123,
},
["Bluttigerbrustplatte"] = {
24124,
},
["Bluttigerschultern"] = {
24125,
},
["Blutseelenbrustplatte"] = {
24136,
},
["Blutseelenschultern"] = {
24137,
},
["Blutseelenstulpen"] = {
24138,
},
["Dunkelseelenbrustplatte"] = {
24139,
},
["Dunkelseelengamaschen"] = {
24140,
},
["Dunkelseelenschultern"] = {
24141,
},
["Präsenz der Macht"] = {
24149,
468373,
},
["Siegelzeichen des Synkretisten"] = {
24160,
468330,
},
["Umarmung des Todes"] = {
24161,
468347,
},
["Ruf des Falken"] = {
24162,
468325,
},
["Vodouisants wachsame Umarmung"] = {
24163,
},
["Allgegenwärtige Sicht"] = {
24164,
468380,
},
["Verhexung des Hoodoo"] = {
24165,
468365,
},
["Prophetische Aura"] = {
24167,
468342,
},
["Liebkosung des Animisten"] = {
24168,
468314,
},
["Uthers Tribut"] = {
24194,
},
["Groms Tribut"] = {
24195,
},
["Rune der Dämmerung"] = {
24198,
},
["Köpfen"] = {
25669,
467819,
},
["Schneller Razzashiraptor"] = {
24242,
},
["Köpfe zusammenbinden"] = {
24245,
},
["Zulianischer Schnitzler"] = {
24251,
467738,
},
["Schneller zulianischer Tiger"] = {
24252,
},
["Ruf der Schlange"] = {
24254,
},
["Jekliks Schmetterschlag"] = {
24257,
467642,
},
["Löschen"] = {
24264,
},
["Mar'lis fokussierte Gedanken"] = {
24268,
},
["Punctured Voodoo Doll DRU DND"] = {
24279,
468559,
},
["Punctured Voodoo Doll HUN DND"] = {
24280,
468563,
},
["Punctured Voodoo Doll ROG DND"] = {
24281,
468560,
},
["Punctured Voodoo Doll MAG DND"] = {
24282,
468556,
},
["Punctured Voodoo Doll PRT DND"] = {
24284,
468558,
},
["Punctured Voodoo Doll PAL DND"] = {
24285,
468562,
},
["Punctured Voodoo Doll SHM DND"] = {
24288,
468555,
},
["Punctured Voodoo Doll WAR DND"] = {
24289,
468552,
},
["Punctured Voodoo Doll WLK DND"] = {
24290,
},
["Eterniumangelschnur"] = {
24302,
},
["Giftiges Blut"] = {
1251986,
},
["Bluttrinker"] = {
1299948,
},
["Pagles Spitzenzauber - Matschstinkerköder herstellen"] = {
24325,
},
["Wiederbelebung"] = {
437138,
},
["Angelhaken des Anglermeisters"] = {
24347,
},
["Furchtwiderstand 4"] = {
24351,
},
["Blick des Teufelssauriers"] = {
24352,
},
["Zahn eines Teufelssauriers"] = {
24353,
},
["Segen der Gebetsperlen"] = {
24354,
},
["Getränk"] = {
24355,
},
["Blutrebenschutzbrille"] = {
24356,
},
["Blutrebenlinse"] = {
24357,
},
["Großer traumloser Schlaf"] = {
24360,
},
["Erhebliches Trollblutelixier"] = {
24361,
24368,
},
["Erhöhtes 1H-Faustwaffen"] = {
24362,
},
["Lebhafte freie Aktion"] = {
24364,
},
["Magierblutelixier"] = {
24365,
},
["Großer Trank des traumlosen Schlafs"] = {
24366,
},
["Trank der lebhaften Aktion"] = {
24367,
},
["Schmuckstück zerstören"] = {
24377,
1213146,
},
["Zanzas Geist"] = {
24382,
},
["Zanzas Schnelligkeit"] = {
24383,
},
["Essenzmango"] = {
24384,
},
["Hirnschaden"] = {
1290950,
},
["Chaosfeuer"] = {
24389,
},
["Frostkälte"] = {
24392,
},
["Dunkeleisenstiefel"] = {
24399,
},
["Feldration des Arathibeckens"] = {
24409,
},
["Eiserne Ration des Arathibeckens"] = {
24410,
},
["Angereicherte Ration des Arathibeckens"] = {
24411,
},
["Zanzas Glanz"] = {
24417,
},
["Schwerer Krokiliskeneintopf"] = {
24418,
},
["Zandalarianisches Siegel der inneren Ruhe"] = {
24420,
},
["Zandalarianisches Siegel des Mojo"] = {
24421,
},
["Zandalarianisches Siegel der Macht"] = {
24422,
},
["Diamantenfläschchen"] = {
1318073,
},
["Verbesserter Feuerregen/Höllenfeuer"] = {
24430,
},
["Verbesserter Zorn/Sternenfeuer"] = {
24433,
468260,
},
["Kopie von Verbesserten Manaquellen/Heilender Fluss-Totems"] = {
24436,
},
["Verbesserte Segen"] = {
435984,
},
["Gleißendes Licht"] = {
24498,
468461,
},
["Energiegeladener Schild"] = {
24499,
468460,
},
["Refokussieren"] = {
24531,
},
["Energieexplosion"] = {
24532,
468458,
},
["Flinke Heilende Berührung"] = {
24542,
},
["Massive Zerstörung"] = {
24543,
468540,
},
["Arkane Kraft"] = {
24544,
},
["Blutfuror"] = {
24571,
},
["Spröde Rüstung"] = {
24574,
},
["Chromatisches Reittier"] = {
24576,
},
["Pagles kaputte Spule"] = {
24610,
468164,
},
["Instabile Macht"] = {
24658,
},
["Ruhelose Stärke"] = {
24661,
},
["Angriffskraft - Tiergestalt (+574)"] = {
24694,
},
["Murky beschwören"] = {
24696,
},
["Angriffskraft - Tiergestalt (+280)"] = {
24697,
},
["Traumschuppenbrustplatte"] = {
24703,
1213751,
},
["Stinkbombe werfen"] = {
24706,
},
["Piratenkostüm"] = {
24717,
},
["Ninjakostüm"] = {
24718,
466596,
},
["Lepragnomkostüm"] = {
24719,
},
["Zufälliges Kostüm"] = {
24720,
},
["Skelettkostüm"] = {
24724,
},
["Zu einem Agenten Nozdormus ernennen"] = {
24726,
},
["Fledermauskostüm"] = {
24733,
},
["Geistkostüm"] = {
24737,
},
["Irrwischkostüm"] = {
24741,
},
["Verkleidung eines Twilightkultisten"] = {
24748,
24782,
},
["Uralte Glyphen zeichnen"] = {
24815,
},
["Seelenedelstein zertrümmern"] = {
24828,
},
["Heiliger Stein der Macht"] = {
24833,
},
["Feuerspuckerarmschienen"] = {
24846,
1213726,
},
["Feuerspuckerstulpen"] = {
24847,
1213728,
},
["Feuerspuckerbrustplatte"] = {
24848,
1213731,
},
["Sandpirscherarmschienen"] = {
24849,
1213717,
},
["Sandpirscherstulpen"] = {
24850,
1213720,
},
["Sandpirscherbrustplatte"] = {
24851,
1213723,
},
["Geweihte Kugel"] = {
24865,
},
["Wappen der Anrufung: Feuer herstellen"] = {
24874,
},
["Irdenes Siegel"] = {
24884,
},
["Wappen der Anrufung: Luft herstellen"] = {
24885,
},
["Wappen der Anrufung: Erde herstellen"] = {
24887,
},
["Wappen der Anrufung: Wasser herstellen"] = {
24888,
},
["Siegel der Anrufung: Feuer herstellen"] = {
24889,
},
["Siegel der Anrufung: Luft herstellen"] = {
24890,
},
["Siegel der Anrufung: Erde herstellen"] = {
24891,
},
["Siegel der Anrufung: Wasser herstellen"] = {
24892,
},
["Szepter der Anrufung: Feuer herstellen"] = {
24895,
},
["Szepter der Anrufung: Luft herstellen"] = {
24896,
},
["Szepter der Anrufung: Erde herstellen"] = {
24897,
},
["Szepter der Anrufung: Wasser herstellen"] = {
24898,
},
["Runenverzierte stygische Gamaschen"] = {
24901,
},
["Runenverzierter stygischer Gürtel"] = {
24902,
},
["Runenverzierte stygische Stiefel"] = {
24903,
},
["Dunkelrunenstulpen"] = {
24912,
},
["Dunkelrunenhelm"] = {
24913,
},
["Dunkelrunenbrustplatte"] = {
24914,
},
["Schlotternachtsüßigkeit"] = {
24930,
},
["Schwarzwelpentunika"] = {
24940,
},
["Stinkbombe neutralisieren"] = {
24973,
},
["Säureschlag"] = {
24993,
1215377,
},
["Heilung der Urzeiten"] = {
24998,
1213147,
},
["Murki beschwören"] = {
25018,
},
["Klarer Rumsey-Rum"] = {
25037,
},
["Handschuhe - Bedrohung"] = {
25072,
},
["Handschuhe - Schattenmacht"] = {
25073,
},
["Handschuhe - Frostmacht"] = {
25074,
},
["Handschuhe - Feuermacht"] = {
25078,
},
["Handschuhe - Heilkraft"] = {
25079,
},
["Handschuhe - Überragende Beweglichkeit"] = {
25080,
},
["Umhang - Großer Feuerwiderstand"] = {
25081,
},
["Umhang - Großer Naturwiderstand"] = {
25082,
},
["Umhang - Verstohlenheit"] = {
25083,
},
["Umhang - Feingefühl"] = {
25084,
},
["Umhang - Ausweichen"] = {
25086,
},
["Schwaches Zauberöl"] = {
25117,
25124,
},
["Schwaches Manaöl"] = {
25118,
25125,
},
["Geringes Zauberöl"] = {
25119,
25126,
},
["Geringes Manaöl"] = {
25120,
25127,
},
["Zauberöl"] = {
25121,
25128,
},
["Hervorragendes Zauberöl"] = {
25122,
25129,
},
["Hervorragendes Manaöl"] = {
25123,
25130,
},
["Elementarfeuer transmutieren"] = {
25146,
},
["Ekelhaften Schlammling beschwören"] = {
25162,
},
["Langsicht"] = {
25247,
},
["Tödliches Gift V"] = {
25347,
25351,
},
["Feuerwerk"] = {
25465,
},
["Dirges abgefahrene Chimaerokkoteletts"] = {
25659,
},
["Narain!"] = {
25688,
},
["Gehirnnahrung"] = {
25692,
25693,
},
["Geräucherter Weisenfisch"] = {
25704,
},
["\"Drachisch für Dummies\" binden"] = {
25719,
},
["Beute platzieren"] = {
25720,
},
["Dunkler Rumsey-Rum"] = {
25722,
},
["Mystische Trennung"] = {
25767,
},
["Arkanitboje platzieren"] = {
25783,
},
["Fackel zur Dämonenbeschwörung"] = {
25793,
},
["Schwarzer Rumsey Rum"] = {
25804,
},
["Knallfrösche"] = {
25822,
},
["Markieren"] = {
25823,
},
["Babyhai beschwören"] = {
25849,
},
["Leicht angetrunken"] = {
25851,
1307411,
},
["Leerer Festtagskrug"] = {
25853,
},
["Rentiertransformation"] = {
25860,
434495,
},
["Schwarze Qirajipanzerdrohne beschwören"] = {
26656,
},
["Erdschlag"] = {
25891,
1214278,
},
["Erdanmut"] = {
25892,
},
["Zauberwucht"] = {
25906,
1214280,
},
["Blaue Qirajipanzerdrohne beschwören"] = {
25953,
},
["Weisenfisch Supreme"] = {
25954,
},
["Graccus hausgemachte Früchtepastete"] = {
25990,
},
["Mistelzweig"] = {
26004,
},
["Trinkspruch"] = {
26008,
},
["Ruhigen mechanischen Yeti beschwören"] = {
26010,
},
["QAEnchant Boots +8% Speed"] = {
26019,
},
["QAEnchant Gloves +5 Herbalism"] = {
26020,
},
["Windblütenbeeren"] = {
26030,
},
["Schneemann beschwören"] = {
26469,
},
["Rote Qirajipanzerdrohne beschwören"] = {
26054,
},
["Gelbe Qirajipanzerdrohne beschwören"] = {
26055,
},
["Grüne Qirajipanzerdrohne beschwören"] = {
26056,
},
["Verteidiger der Holzschlundfeste"] = {
26066,
1318470,
},
["Mechanischen Griesgram beschwören"] = {
26067,
},
["Festtagsfreude"] = {
26074,
},
["Seelenbeutel"] = {
26085,
},
["Teufelsstofftasche"] = {
26086,
},
["Kernteufelsstofftasche"] = {
26087,
},
["Donnerstampfer"] = {
1320498,
},
["Vorgeschmack des Wahnsinns"] = {
26108,
1214205,
},
["Angriffskraft - Tiergestalt (+140)"] = {
26153,
},
["Obsidianische Einsicht"] = {
26166,
1214233,
},
["Chitinstachel"] = {
26168,
1214263,
},
["Stille widerstehen 10"] = {
26208,
},
["Festtagsklöße"] = {
26263,
},
["Stein der Elune herstellen"] = {
26265,
},
["Elixier der heiligen Kraft"] = {
26277,
},
["Sturmschleierhandschuhe"] = {
26279,
},
["Kleine rote Rakete"] = {
26286,
26418,
},
["Kleine blaue Rakete"] = {
26291,
26416,
},
["Kleine grüne Rakete"] = {
26292,
26417,
},
["Kleine lila Rakete"] = {
26293,
1319154,
},
["Kleine weiße Rakete"] = {
26294,
1319155,
},
["Kleine gelbe Rakete"] = {
26295,
1319156,
},
["Zünder für Feuerwerksraketen herstellen"] = {
26298,
},
["Zünder für Raketenbündel herstellen"] = {
26299,
},
["Blaues Raketenbündel"] = {
26304,
26423,
},
["Grünes Raketenbündel"] = {
26325,
26424,
},
["Lila Raketenbündel"] = {
26326,
1319160,
},
["Rotes Raketenbündel"] = {
26327,
26425,
},
["Weißes Raketenbündel"] = {
26328,
1319161,
},
["Gelbes Raketenbündel"] = {
26329,
1319162,
},
["Große blaue Rakete"] = {
26333,
26420,
},
["Große grüne Rakete"] = {
26334,
26421,
},
["Große lila Rakete"] = {
26335,
1319157,
},
["Große rote Rakete"] = {
26336,
26422,
},
["Große weiße Rakete"] = {
26337,
1319158,
},
["Große gelbe Rakete"] = {
26338,
1319159,
},
["Mondfesteinladung"] = {
26373,
},
["Elunes Kerze"] = {
26374,
},
["Combo PROC Test"] = {
1235493,
},
["Mondscheinalkohol"] = {
26389,
},
["Tentakelruf"] = {
26391,
1214206,
},
["Arkaner Schleier"] = {
26400,
},
["Festtagskleid"] = {
26403,
},
["Festtagsanzug"] = {
26407,
},
["Großes blaues Raketenbündel"] = {
26426,
26488,
},
["Großes grünes Raketenbündel"] = {
26427,
26490,
},
["Großes rotes Raketenbündel"] = {
26428,
26517,
},
["Zünder für Feuerwerk"] = {
26442,
},
["Zünder für Raketenbündel"] = {
26443,
},
["Launischer Widerstandsschild"] = {
26463,
1213209,
},
["Standhafter Schild"] = {
26467,
},
["Abzeichen der Schwarmwache"] = {
26480,
1213297,
},
["Großes lila Raketenbündel"] = {
26516,
1319163,
},
["Großes weißes Raketenbündel"] = {
26518,
1319164,
},
["Großes gelbes Raketenbündel"] = {
26519,
1319165,
},
["Mondglücksraketen"] = {
26521,
},
["Rentier beschwören"] = {
26529,
},
["Helfer beschwören"] = {
26532,
26541,
},
["Neutralisieren"] = {
1225291,
},
["Skarabäuskasten öffnen"] = {
26587,
},
["Großen Skarabäuskasten öffnen"] = {
26588,
},
["Zuckerherz herstellen"] = {
26678,
},
["Duftwasser"] = {
26681,
},
["Parfüm"] = {
26682,
},
["QAEnchant Weapon +20 Spirit"] = {
26743,
},
["Splitter des gefallenen Sterns"] = {
26789,
1214214,
},
["QAEnchant Weapon +15 Agility"] = {
26792,
},
["QAEnchant Weapon +22 Intellect"] = {
26793,
},
["Picknickdecke"] = {
26846,
},
["Freundschaftsband vergeben"] = {
26899,
},
["Verstohlenheit 08"] = {
27037,
},
["Gesundheit des Begleiters +3% erhöht"] = {
27038,
},
["Kritische Trefferchance des Begleiters +2% erhöht"] = {
27043,
},
["QAEnchant Weapon +15 Strength"] = {
27093,
},
["QAEnchant Weapon Unholy"] = {
27102,
},
["QAEnchant Weapon Lifestealing"] = {
27104,
},
["QAEnchant Chest +4 Stats"] = {
27107,
},
["QAEnchant Gloves +20 Frost Damage"] = {
27108,
},
["QAEnchant Gloves +20 Fire Damage"] = {
27109,
},
["QAEnchant Gloves +20 Shadow Damage"] = {
27110,
},
["QAEnchant Gloves +30 Healing"] = {
27111,
},
["QAEnchant Gloves +15 Agility"] = {
27112,
},
["QAEnchant Gloves +2% Threat"] = {
27113,
},
["QAEnchant Gloves +5 Skinning"] = {
27114,
},
["QAEnchant Bracer +4 Mana\\5"] = {
27115,
},
["QAEnchant Bracer +24 Healing"] = {
27116,
},
["QAEnchant Shield +2% Block Chance"] = {
27117,
},
["QAEnchant Cloak +15 Fire Resistance"] = {
27118,
},
["QAEnchant Cloak +15 Nature Resistance"] = {
27119,
},
["QAEnchant Cloak +8 Stealth"] = {
27120,
},
["QAEnchant Cloak -2% Threat"] = {
27121,
},
["QAEnchant Cloak +1% Dodge"] = {
27122,
},
["Linkes Stück von Lord Valthalaks Amulett"] = {
27146,
},
["Summon Mor Grayhoof DND"] = {
27184,
},
["Summon Isalien DND"] = {
27190,
},
["Summon Jarien and Sothos DND"] = {
27191,
},
["Summon Kormok DND"] = {
27201,
},
["Summon Lord Valthalak DND"] = {
27202,
},
["Summon Various DND"] = {
27203,
},
["Schaden des Begleiters +3% erhöht"] = {
27206,
},
["Rüstung des Begleiters +10% erhöht"] = {
27225,
},
["Gurky beschwören"] = {
27241,
},
["Instill Lord Valthalak's Spirit DND"] = {
27360,
},
["Ektoplasmadestillierer"] = {
27433,
},
["Summon Thelrin DND"] = {
27517,
},
["Verringerter Zauberschaden"] = {
27518,
1214276,
},
["Auslöser für Manasauger"] = {
27522,
1214258,
},
["Obsidianrüstung"] = {
27539,
1215508,
},
["Auslöser für 'Stille'"] = {
27561,
1214272,
},
["Q. Pido beschwören"] = {
27570,
},
["Rosenblütenregen"] = {
27571,
},
["Schwerer Obsidiangürtel"] = {
27585,
1213746,
},
["Gezackter Obsidianschild"] = {
27586,
1214270,
},
["Dicke Obsidianbrustplatte"] = {
27587,
1215507,
},
["Leichter Obsidiangürtel"] = {
27588,
1213748,
},
["Dunkler Griff des Zerstörers"] = {
27589,
1214257,
},
["Obsidianpanzertunika"] = {
27590,
1214274,
},
["Extradimensionaler Geisterdetektor"] = {
27616,
},
["Elixier des Widerstands"] = {
27652,
},
["Elixier des Ausweichens"] = {
27653,
},
["Verzauberter Magiestoffbeutel"] = {
27658,
},
["Verzauberte Runenstofftasche"] = {
27659,
},
["Große Verzauberertasche"] = {
27660,
},
["Liebesschwindler"] = {
27661,
},
["Q. Pidos Pfeil werfen"] = {
27662,
},
["Geschenk der Freundschaft von Stormwind"] = {
27664,
},
["Geschenk der Freundschaft von Ironforge"] = {
27665,
},
["Geschenk der Freundschaft von Darnassus"] = {
27666,
},
["Geschenkesammlung der Allianz herstellen"] = {
27667,
},
["Geschenkesammlung der Horde herstellen"] = {
27668,
},
["Geschenk der Freundschaft von Orgrimmar"] = {
27669,
},
["Geschenk der Freundschaft von Thunder Bluff"] = {
27670,
},
["Geschenk der Freundschaft von Undercity"] = {
27671,
},
["Erfüllt mit chromatischer Macht"] = {
462636,
},
["Gebet des Schattenschutzes"] = {
27683,
},
["Brotsack mit hausgemachtem Brot aus Stormwind herstellen"] = {
27700,
},
["Kartenbündel von Stormwind herstellen"] = {
27701,
},
["Pfänder der Treue von Stormwind herstellen"] = {
27702,
},
["Kartenpaket von Ironforge herstellen"] = {
27703,
},
["Pfänder der Treue von Ironforge herstellen"] = {
27704,
},
["Kiste hausgemachtes Bier von Ironforge herstellen"] = {
27706,
},
["Schachtel voller Holzschnitzereien von Darnassus herstellen"] = {
27708,
},
["Kartenstapel von Darnassus herstellen"] = {
27709,
},
["Pfänder der Treue von Darnassus herstellen"] = {
27710,
},
["Kartenpack von Orgrimmar herstellen"] = {
27711,
},
["Schachtel voller frischer Kuchen von Orgrimmar herstellen"] = {
27712,
},
["Pfänder der Treue von Orgrimmar herstellen"] = {
27713,
},
["Blumenkorb von Thunder Bluff herstellen"] = {
27714,
},
["Kartensammlung von Thunder Bluff herstellen"] = {
27715,
},
["Pfänder der Treue von Thunder Bluff herstellen"] = {
27716,
},
["Romantische Gedichtesammlung von Undercity herstellen"] = {
27717,
},
["Kartenstoß von Undercity herstellen"] = {
27718,
},
["Pfänder der Treue von Undercity herstellen"] = {
27719,
},
["Buttermilchküsschen"] = {
27720,
},
["Beerens Echte"] = {
27721,
},
["Süße Träume"] = {
27722,
},
["Dunkle Versuchung"] = {
27723,
},
["Cenarische Kräutertasche"] = {
27724,
},
["Cenarischer Ranzen"] = {
27725,
},
["Rechtes Stück von Lord Valthalaks Amulett"] = {
27738,
},
["Obere Stück von Lord Valthalaks Amulett"] = {
27739,
},
["Verringerte Kosten für 'Springflut'"] = {
27797,
},
["Gamaschen der Titanen"] = {
27829,
},
["Willensbrecher"] = {
27830,
},
["Weisenklinge"] = {
27832,
},
["Zweihandwaffen - Beweglichkeit"] = {
27837,
},
["Schnelleres Wirken von 'Heilende Berührung'"] = {
27846,
},
["Verringerte Kosten für 'Reinigung des Glaubens'"] = {
27847,
},
["Erhöhte Dauer von Siegeln"] = {
27848,
},
["Verringerte Kosten für 'Läutern' und 'Reinigung des Glaubens'"] = {
27850,
},
["Verringerte Kosten für 'Klaue' und 'Krallenhieb'"] = {
27851,
},
["Heilungserhöhung für 'Nachwachsen'"] = {
27853,
},
["Erhöhte Heilung für 'Welle der Heilung'"] = {
27855,
},
["Erhöhter Schockschaden"] = {
27859,
},
["Dunkelrune"] = {
27869,
},
["[PH] Get Token"] = {
27922,
},
["[PH] Buttress Activator"] = {
28086,
},
["Macht des Wächters"] = {
28142,
28143,
28144,
28145,
1219552,
1219553,
1219557,
1219558,
},
["Portal: Karazhan"] = {
28148,
},
["Angriffskraft - Tiergestalt (+420)"] = {
28154,
},
["Greuelwächter"] = {
28161,
},
["Eiswächter"] = {
28163,
},
["Schattenwächter"] = {
28165,
},
["Überlegenheit"] = {
28200,
},
["Gletscherhandschuhe"] = {
28205,
},
["Gletscherweste"] = {
28207,
},
["Gletscherumhang"] = {
28208,
},
["Gletscherhandschutz"] = {
28209,
},
["Gaeas Umarmung"] = {
28210,
},
["Polartunika"] = {
28219,
},
["Polarhandschuhe"] = {
28220,
},
["Polararmschienen"] = {
28221,
},
["Eisschuppenbrustplatte"] = {
28222,
},
["Eisschuppenstulpen"] = {
28223,
},
["Eisschuppenarmschienen"] = {
28224,
},
["Eisfluchbrustplatte"] = {
28242,
},
["Eisfluchstulpen"] = {
28243,
},
["Eisflucharmschienen"] = {
28244,
},
["Verwandlung: Kuh"] = {
28270,
},
["Aschenbringer"] = {
28282,
1230595,
},
["Grundstab von Atiesh"] = {
28324,
},
["Dampfpanzersteuerung"] = {
28327,
45440,
},
["Dimensionssauger"] = {
28347,
},
["Läuterung von Atiesh"] = {
28354,
},
["Ruf des Aschenbringers"] = {
28414,
},
["Eisenrankenbrustplatte"] = {
28461,
1213715,
},
["Eisenrankenhandschuhe"] = {
28462,
1213711,
},
["Eisenrankengürtel"] = {
28463,
1213709,
},
["Dornenholzhelm"] = {
28472,
1213738,
},
["Dornenholzstiefel"] = {
28473,
1213736,
},
["Dornenholzgürtel"] = {
28474,
1213734,
},
["Sylvanweste"] = {
28480,
1213744,
},
["Sylvankrone"] = {
28481,
1213742,
},
["Sylvanschultern"] = {
28482,
1213740,
},
["Summon Terky"] = {
28487,
},
["Summon Poley"] = {
28505,
},
["Schadenserhöhung für Mehrfachschuss"] = {
28539,
459593,
},
["Angriffskraft - Tiergestalt (+305)"] = {
28717,
},
["Flinky beschwören"] = {
28738,
},
["Dr. Wackel beschwören"] = {
28739,
},
["Schnurri beschwören"] = {
28740,
},
["Felddienstpapiere vorbereiten"] = {
28745,
},
["Manazuwachs"] = {
28760,
1219506,
},
["Glyphe der Abwehr"] = {
28773,
1219520,
},
["Wappen des Schlächters"] = {
28777,
1219519,
},
["Loathebs Abglanz"] = {
28778,
1219501,
},
["Essenz Saphirons"] = {
28779,
1219515,
},
["Das Auge des Todes"] = {
28780,
1219513,
},
["Heilige Macht"] = {
1231548,
1231551,
},
["Wort des Tauens"] = {
28800,
},
["Brennstoff ins Freudenfeuer werfen"] = {
28806,
},
["Verbesserte 'Lichtblitz'-Heilung"] = {
28851,
},
["Buchband der Offenbarung"] = {
28853,
},
["Verringerte Kosten von 'Zermalmen' und 'Prankenhieb'"] = {
28855,
},
["Erhöhte Aufladungen für 'Wasserschild'"] = {
28856,
},
["Erhöhter Blitzschlagschaden"] = {
28857,
},
["Das Auge des Schwunds"] = {
28862,
1219503,
},
["Verzehrung"] = {
1231330,
},
["Kuss der Spinne"] = {
28866,
1219500,
},
["Geist des Sommers beschwören"] = {
28871,
},
["Geweihte Waffe"] = {
28891,
469647,
1224422,
},
["Gesegnetes Zauberöl"] = {
28898,
1224410,
},
["Transform to Dancer"] = {
29004,
},
["Bubbly Refreshment"] = {
29006,
},
["Fizzy Energy Drink"] = {
29029,
},
["Tasty Summer Treat"] = {
29041,
},
["Refreshing Red Apple"] = {
29055,
},
["Skelettross"] = {
29059,
},
["Smorc toasten"] = {
29116,
},
["Elektrische Entladung"] = {
29150,
1220536,
},
["Stygischer Griff"] = {
29162,
1220521,
},
["Schimmerstarkbier"] = {
29236,
},
["Aschenelementar beschwören"] = {
29305,
},
["Test Sapper Charge"] = {
29324,
},
["Feuergeröstetes Brötchen"] = {
29332,
},
["Sonnenwendwürstchen"] = {
29333,
},
["Getoastetes Smorc"] = {
29334,
},
["Holunderbeerenkuchen"] = {
29335,
},
["Stärke der Geißel"] = {
29467,
1219510,
},
["Unverwüstlichkeit der Geißel"] = {
29475,
1219507,
},
["Standhaftigkeit der Geißel"] = {
29480,
1219511,
},
["Macht der Geißel"] = {
29483,
1219512,
},
["Panzer des Wühlers"] = {
29506,
1213375,
},
["Jom Gabbar"] = {
29602,
1213366,
},
["Brennende Kanonenkugel"] = {
29639,
},
["Stachelschuss"] = {
29646,
},
["Flammende Patrone"] = {
29647,
},
["Giftschuss"] = {
29653,
},
["Stich des Bewahrers"] = {
29655,
},
["Kristalldrops"] = {
30018,
},
["Kristalldurchdrungener Verband"] = {
30021,
},
["Rezept: Kristalldrops"] = {
30048,
},
["Kleines Mal der Dämmerung"] = {
30088,
},
["Mal der Dämmerung"] = {
30089,
},
["Großes Mal der Dämmerung"] = {
30090,
},
["Weißes Tigerbaby beschwören"] = {
30152,
},
["Hippogryphenjunges"] = {
30156,
},
["Lila Feuerwerk"] = {
30161,
},
["Ewiger Lungensaftcocktail"] = {
30164,
},
["Lila Ogerkostüm"] = {
30167,
},
["Ewige gemahlene Skorpokprobe"] = {
30173,
},
["Reitschildkröte"] = {
30174,
},
["Ewiger Zerebralkortexverbund"] = {
30175,
},
["Ewiges Muskelmagenkaugummi"] = {
30177,
},
["Ewige R.O.I.D.S."] = {
30178,
},
["QAEnchant Weapon - Fiery Weapon"] = {
30183,
},
["QAEnchant Gloves +5 Fishing"] = {
30187,
},
["QAEnchant Gloves - Riding Skill"] = {
30190,
},
["QAEnchant 2H Weapom +25 Agility"] = {
30229,
},
["Geschärfte Sinne"] = {
30297,
},
["Zanzas ewiger Glanz"] = {
30331,
},
["Zanzas ewiger Geist"] = {
30336,
},
["Zanzas ewige Schnelligkeit"] = {
30338,
},
["Aspekt der Viper"] = {
415423,
},
["Schattengeist"] = {
401977,
},
["Gruselkürbis"] = {
42609,
},
["Fischsuche"] = {
43308,
},
["Grüne Winterkleidung"] = {
44950,
},
["Winterstiefel"] = {
44953,
},
["Rote Winterkleidung"] = {
44958,
},
["Erlernen"] = {
55884,
402265,
},
["Gifthautravasaurus"] = {
64659,
},
["Gifthautjunges beschwören"] = {
65183,
},
["Mondlaterne"] = {
104047,
},
["Festliche Lampe"] = {
104049,
},
["Kundendienstpaket"] = {
308395,
},
["Aufladung"] = {
349858,
},
["GLUCK, GLUCK, GLUCK!"] = {
363881,
},
["Statische Elektrizität"] = {
1294477,
},
["Großer Trank des Heilers"] = {
1251744,
1251946,
},
["Großer Todesstein"] = {
370289,
},
["Rune der Teleportation: Vorkammer"] = {
370301,
},
["Kugel der Verderbnis"] = {
370303,
},
["Rute der Totenbeschwörung"] = {
370308,
},
["Pilzsporenansammlung"] = {
370336,
},
["Rune der Teleportation: Hort des Frostwyrms"] = {
370343,
},
["Ritualdolch"] = {
370347,
},
["Vorsorgephylakterium"] = {
370391,
},
["Maske des Todes"] = {
370423,
},
["Skelettartefakt"] = {
370531,
},
["Rune des Glücks"] = {
370630,
},
["Skelettross beschwören"] = {
381599,
},
["Skelettanbindepfosten"] = {
370647,
},
["Thaddius' Blitzbolzen"] = {
370831,
},
["Gabe der Spinne"] = {
370832,
},
["Spinne beschwören"] = {
1314364,
},
["Leckerlibeutel"] = {
398117,
},
["Pistolenheld"] = {
398197,
},
["Runecarving Test - Crippling Poison"] = {
398608,
},
["Brustteil prägen - Tödliche Mischung"] = {
400080,
},
["Hosen prägen - Zwischen die Augen"] = {
400081,
},
["Brustteil prägen - Nur eine Fleischwunde"] = {
400082,
},
["Stiefel prägen - Schläge abschwächen"] = {
400093,
},
["Handschuhe prägen - Verstümmeln"] = {
400094,
},
["Brustteil prägen - Pistolenheld"] = {
400095,
},
["Gürtel prägen - Shurikenwurf"] = {
400096,
},
["Hosen prägen - Klingentanz"] = {
400099,
},
["Gürtel prägen - Schattenschritt"] = {
400101,
},
["Hosen prägen - Vergiften"] = {
400102,
},
["Handschuhe prägen - Schattenschlag"] = {
400105,
},
["Runenschnitzen: Schnittis Rune erlernen"] = {
401489,
},
["Schatz ausgraben"] = {
401617,
416304,
417433,
418599,
421424,
},
["Zaubernotizen übersetzen"] = {
401681,
402308,
402311,
402319,
418347,
420794,
421596,
424645,
426359,
},
["Umhang prägen - Arkanbeschuss"] = {
401722,
},
["Helm prägen - Kampfeshitze"] = {
401749,
},
["Stiefel prägen - Hirnfrost"] = {
401752,
},
["Helm prägen - Fortgeschrittener Schutzzauber"] = {
401754,
},
["Handschuhe prägen - Arkanschlag"] = {
401757,
},
["Brustteil prägen - Feuerfontäne"] = {
401759,
},
["Handschuhe prägen - Eislanze"] = {
401760,
},
["Armschienen prägen - Zeit zurückdrehen"] = {
401761,
},
["Gürtel prägen - Frostfeuerblitz"] = {
401762,
},
["Gürtel prägen - Geschosssalve"] = {
401763,
},
["Umhang prägen - Überhitzen"] = {
401764,
},
["Brustteil prägen - Eisige Finger"] = {
401765,
},
["Brustteil prägen - Regeneration"] = {
401767,
},
["Hosen prägen - Lebende Flamme"] = {
401768,
},
["Kartenstücke kombinieren"] = {
401847,
416288,
417434,
418600,
421425,
},
["Hosen prägen - Gebet der Besserung"] = {
402848,
},
["Handschuhe prägen - Schattenwort: Tod"] = {
402849,
},
["Umhang prägen - Seelenwehr"] = {
402850,
},
["Hosen prägen - Homunculi"] = {
402852,
},
["Umhang prägen - Verbindende Heilung"] = {
402853,
},
["Hosen prägen - Geteilter Schmerz"] = {
402854,
},
["Stiefel prägen - Schmerzunterdrückung"] = {
402855,
},
["Umhang prägen - Vampirberührung"] = {
402857,
},
["Handschuhe prägen - Kreis der Heilung"] = {
402859,
},
["Handschuhe prägen - Sühne"] = {
402862,
},
["Helm prägen - Auge der Leere"] = {
402864,
},
["Geißelung"] = {
1231694,
},
["Fleischhaken"] = {
403228,
},
["Stiefel prägen - Wütende Regeneration"] = {
403467,
},
["Handschuhe prägen - Siegesrausch"] = {
403470,
},
["Stiefel prägen - Einschreiten"] = {
403472,
},
["Brustteil prägen - Blutraserei"] = {
403474,
},
["Handschuhe prägen - Verwüsten"] = {
403475,
},
["Hosen prägen - Wütender Donner"] = {
403476,
},
["Brustteil prägen - Geißelung"] = {
403480,
},
["Helm prägen - Endlose Wut"] = {
403489,
},
["Teufelsrüstung"] = {
403619,
},
["Handschuhe prägen - Heimsuchung"] = {
403919,
},
["Umhang prägen - Seelenentzug"] = {
403920,
},
["Handschuhe prägen - Chaosblitz"] = {
403925,
},
["Kiste prägen - Meisterkanalisierer"] = {
403932,
},
["Handschuhe prägen - Schattenblitzsalve"] = {
403936,
},
["Brustteil prägen - See des Feuers"] = {
403937,
},
["Handschuhe prägen - Metamorphose"] = {
403938,
},
["Runenstücke kombinieren"] = {
406651,
},
["Tiefenschwall"] = {
406746,
},
["Soboz beschwören"] = {
407580,
417056,
417315,
418065,
},
["Zornige Vergeltung"] = {
407788,
},
["Siegel des Märtyrertums"] = {
407798,
},
["Blutopfer"] = {
408755,
1294644,
},
["Relikt erlernen"] = {
408824,
421508,
},
["Buchband der Entdeckung"] = {
408833,
},
["Gürtel prägen - Fokussierte Wut"] = {
409163,
},
["Relikt erlernen (Richturteil)"] = {
409920,
},
["Buchband des Richturteils"] = {
409930,
},
["Kobraschlächter"] = {
410115,
},
["Handschuhe prägen - Flamme des Glaubens"] = {
409999,
},
["Handschuhe prägen - Hand der Abrechnung"] = {
410001,
},
["Handschuhe prägen - Kreuzfahrerstoß"] = {
410002,
},
["Hosen prägen - Aurenmeisterschaft"] = {
416037,
},
["Hosen prägen - Schild des Rächers"] = {
410008,
},
["Hosen prägen - Hand der Aufopferung"] = {
410010,
},
["Hosen prägen - Inspirationsvorbild"] = {
410011,
},
["Armschienen prägen - Hammer der Rechtschaffenen"] = {
410013,
},
["Brustteil prägen - Göttlicher Sturm"] = {
410014,
},
["Umhang prägen - Göttliches Licht"] = {
410015,
},
["Brustteil prägen - Wilde Stöße"] = {
410021,
},
["Hosen prägen - Wildes Brüllen"] = {
410023,
},
["Handschuhe prägen - Zerfleischen"] = {
410025,
},
["Stiefel prägen - Überlebensinstinkte"] = {
410027,
},
["Handschuhe prägen - Wildwuchs"] = {
410028,
},
["Gürtel prägen - Finsternis"] = {
410029,
},
["Hosen prägen - Blühendes Leben"] = {
410033,
},
["Gürtel prägen - Pflege"] = {
410059,
},
["Stiefel prägen - Traumzustand"] = {
410060,
},
["Brustteil prägen - Furor von Sturmgrimm"] = {
410061,
},
["Gürtel prägen - Feuernova"] = {
410093,
},
["Brustteil prägen - Überladung"] = {
410094,
},
["Handschuhe prägen - Lavaeruption"] = {
410095,
},
["Brustteil prägen - Beidhändigkeitsspezialisierung"] = {
410096,
},
["Handschuhe prägen - Wasserschild"] = {
410097,
},
["Brustteil prägen - Schildmeisterschaft"] = {
410098,
},
["Hosen prägen - Führung der Ahnen"] = {
410099,
},
["Gürtel prägen - Waffe des Mahlstroms"] = {
410100,
},
["Hosen prägen - Erdschild"] = {
410101,
},
["Stiefel prägen - Geist des Alphas"] = {
410103,
},
["Armschienen prägen - Springflut"] = {
410105,
},
["Hosen prägen - Weg der Erde"] = {
410107,
},
["Gürtel prägen - Zuverlässiger Schuss"] = {
410109,
},
["Brustteil prägen - Tierherrschaft"] = {
410110,
},
["Hosen prägen - Tödlicher Schuss"] = {
410111,
},
["Brustteil prägen - Meister der Treffsicherheit"] = {
410113,
},
["Gürtel prägen - Schwäche aufdecken"] = {
410114,
},
["Stiefel prägen - Beidhändigkeitsspezialisierung"] = {
410116,
},
["Stiefel prägen - Fallenschleuder"] = {
410118,
},
["Handschuhe prägen - Schimärenschuss"] = {
410121,
},
["Brustteil prägen - Einsamer Wolf"] = {
410122,
},
["Handschuhe prägen - Explosivschuss"] = {
410123,
},
["Rune aus Erinnerung erlernen"] = {
410958,
},
["Rune aus Prophezeiung erlernen"] = {
410971,
},
["Köder platzieren"] = {
411186,
416772,
418489,
421295,
422488,
428604,
},
["Präriehundmoschus"] = {
411622,
},
["Clevere Verkleidung?"] = {
412179,
},
["Salbe herstellen"] = {
412428,
},
["Fischfilet"] = {
412718,
},
["Bollwerksymbol"] = {
413338,
},
["Dyadisches Symbol"] = {
413429,
},
["Lithisches Symbol"] = {
413432,
},
["Prärieblumen verflechten"] = {
413651,
},
["Kajarisches Symbol"] = {
413839,
},
["Präriekrone platzieren"] = {
414724,
},
["Götze erlernen (Bärenwut)"] = {
414825,
},
["Götze der Bärenwut"] = {
414826,
1216024,
},
["Zwiebel pflanzen"] = {
414953,
},
["Klastisches Symbol"] = {
415012,
},
["Galvanisches Symbol"] = {
415015,
},
["Exorzist"] = {
415076,
},
["Umhang prägen - Blutroter Sturm"] = {
415918,
},
["Umhang prägen - Donnerbüchse"] = {
415922,
},
["Stiefel prägen - Auflauern"] = {
415926,
},
["Stiefel prägen - Zaubermacht"] = {
415934,
},
["Handschuhe prägen - Lebende Bombe"] = {
415936,
},
["Hosen prägen - Rasende Regeneration"] = {
415939,
},
["Brustteil prägen - Erleuchtung"] = {
415942,
},
["Gürtel prägen - Zauberfrostblitz"] = {
415948,
},
["Helm prägen - Schmerz und Leid"] = {
415991,
},
["Brustteil prägen - Glücksfall"] = {
415995,
},
["Handschuhe prägen - Gedankenbrand"] = {
415996,
},
["Brustteil prägen - Kraftvolle Seele"] = {
415997,
},
["Gravierte Stiefel - Gladiatorhaltung"] = {
416002,
},
["Gürtel prägen - Zielstrebiger Furor"] = {
416003,
},
["Gürtel prägen - Blutwoge"] = {
416004,
},
["Gürtel prägen - Präzises Timing"] = {
416005,
},
["Hosen prägen - Immerwährende Gebrechen"] = {
416008,
},
["Brustteil prägen - Dämonische Taktiken"] = {
416009,
},
["Stiefel prägen - Dämonisches Wissen"] = {
416014,
},
["Armschienen prägen - Verbrennen"] = {
416015,
},
["Stiefel prägen - Tanz des Tückischen"] = {
416017,
},
["Stiefel prägen - Geheiligter Schild"] = {
416028,
},
["Stiefel prägen - Die Kunst des Krieges"] = {
416031,
},
["Stiefel prägen - Vom Licht behütet"] = {
416035,
},
["Brustteil prägen - Überleben des Stärkeren"] = {
416042,
},
["Handschuhe prägen - Sonnenfeuer"] = {
416044,
},
["Handschuhe prägen - Schädelstoß"] = {
416046,
},
["Hosen prägen - Aufschlitzen"] = {
416049,
},
["Brustteil prägen - Samenkorn des Lebens"] = {
416050,
},
["Armschienen prägen - Feuer Elunes"] = {
416051,
},
["Gürtel prägen - Kraftwoge"] = {
416054,
},
["Helm prägen - Geistige Gewandtheit"] = {
416055,
},
["Brustteil prägen - Heilender Regen"] = {
416057,
},
["Umhang prägen - Kohärenz"] = {
416062,
},
["Helm prägen - Brennen"] = {
416066,
},
["Helm prägen - Katzenhafte Reflexe"] = {
416083,
},
["Helm prägen - Sichern und Laden"] = {
416085,
},
["Gürtel prägen - Nahkampfspezialist"] = {
416086,
},
["Stiefel prägen - Flügeldrachenstoß"] = {
416089,
},
["Helm prägen - Schneller Tod"] = {
416090,
},
["Hosen prägen - Scharfschützentraining"] = {
416091,
},
["Armschienen prägen - Raptorenfuror"] = {
416093,
},
["Otterpheromone"] = {
416861,
},
["Verbesserte Wiederherstellung"] = {
417123,
},
["Nahtoderfahrung"] = {
424472,
},
["Videre-Elixier"] = {
417627,
},
["Dokumente fälschen"] = {
417743,
},
["Kaninchenmoschus"] = {
418236,
},
["Urzeitlicher Blutdurst"] = {
418509,
},
["Schwächungszauber Feuerwiderstand -15"] = {
418738,
},
["Mondgötze"] = {
419288,
},
["Ein Ort wie Zuhause"] = {
419417,
},
["Wilder Götze"] = {
420493,
},
["Ei platzieren"] = {
420664,
},
["Kriegsbanner platzieren"] = {
420666,
},
["Kriegsbanner der Horde"] = {
420667,
},
["Seele nähren"] = {
420709,
},
["Traumgestalt"] = {
1234770,
},
["Orkansymbol"] = {
420799,
},
["Trugbild"] = {
1231806,
},
["Helfende Hand"] = {
420877,
420878,
},
["Pulverfässchen entzünden"] = {
420899,
},
["Fischfangharpune"] = {
420964,
},
["Wunschbrunnen - Rune geben"] = {
421197,
},
["Höllische Verdauungsstörung"] = {
421262,
},
["Rehmoschus"] = {
421311,
},
["Kampftotem"] = {
421406,
},
["Lichtungsblumen verflechten"] = {
421436,
},
["Schädelförmige Geode"] = {
421479,
},
["Segensbuchband"] = {
421510,
},
["Gerechtigkeitsbuchband"] = {
421535,
},
["Köder füttern"] = {
421599,
},
["Leckerli füttern"] = {
422171,
},
["Kürbissamen pflanzen"] = {
422387,
},
["Knorrige Harpune"] = {
422397,
},
["Prototypenmotor bauen"] = {
422477,
},
["Motor einbauen"] = {
422478,
},
["Kiemenbann"] = {
422746,
},
["Uraltes Ätzgift"] = {
422996,
},
["Angriffskraft - Tiergestalt (+59)"] = {
423002,
},
["Grollender Donner"] = {
423003,
},
["Wütender Wind"] = {
423004,
},
["Unausgewuchteter Mondgötze"] = {
423186,
},
["Gleichgewicht"] = {
423187,
},
["Schwache Schwimmgeschwindigkeit"] = {
423298,
},
["Ausrüstungsbonus für Wildtiertöter"] = {
423299,
},
["M'grrgls Schutz"] = {
423300,
},
["Lebenssauger"] = {
423304,
},
["Fetisch des Schabernacks"] = {
423474,
},
["Zauberstab des Flügeldrachenzähmers"] = {
423478,
},
["Schwache Verstohlenheitsentdeckung"] = {
423481,
},
["Zauberstab erfüllen"] = {
423549,
1234598,
},
["Unausgewuchteter Wildnisgötze"] = {
424336,
},
["Unausgewuchteter Traumgötze"] = {
424339,
},
["Automatische Bergungseinheit Schredder"] = {
424641,
},
["Hosen prägen - Sternensog"] = {
424718,
},
["Gürtel prägen - Berserker"] = {
424760,
},
["Stiefel prägen - König des Dschungels"] = {
424765,
},
["Wiederverwertung"] = {
424788,
},
["Handschuhe prägen - Säbelschlitzer"] = {
424984,
},
["Handschuhe prägen - Halsabschneider"] = {
424988,
},
["Handschuhe prägen - Parierdolch"] = {
424990,
},
["Brustteil prägen - Hinterhältiger Mord"] = {
424992,
},
["Tor durchbrechen"] = {
425067,
},
["Halbschlüssel kombinieren"] = {
425094,
},
["Gürtel prägen - Vergiftetes Messer"] = {
425102,
},
["Stiefel prägen - Meister des hinterhältigen Angriffs"] = {
425103,
},
["Hosen prägen - Eisige Adern"] = {
425170,
},
["Hosen prägen - Arkane Woge"] = {
425171,
},
["Stiefel prägen - Chronostatische Bewahrung"] = {
425189,
},
["Armschienen prägen - Machtwort: Barriere"] = {
425213,
},
["Brustteil prägen - Okkultismus"] = {
425215,
},
["Stiefel prägen - Pest der Leere"] = {
425216,
},
["Verfallenen Elementar beschwören"] = {
425285,
},
["Gürtel prägen - Machterfüllte Erneuerung"] = {
425309,
},
["Gürtel prägen - Erneuerte Hoffnung"] = {
425310,
},
["Stiefel prägen - Geist des Erlösers"] = {
425312,
},
["Stiefel prägen - Dispersion"] = {
425314,
},
["Zorn des Scharfsehers"] = {
425336,
},
["Hosen prägen - Großer Geisterwolf"] = {
425343,
},
["Handschuhe prägen - Schmelzschlag"] = {
425344,
},
["Handschuhe prägen - Rasanter Schlag"] = {
425443,
},
["Brustteil prägen - Wütender Schlag"] = {
425444,
},
["Brustteil prägen - Kriegstreiber"] = {
425445,
},
["Hosen prägen - Von Wut zerfressen"] = {
425446,
},
["Hosen prägen - Rasender Angriff"] = {
425447,
},
["Traumfresser"] = {
451439,
},
["Hosen prägen - Dämonischer Pakt"] = {
425476,
},
["Hosen prägen - Dämonische Anmut"] = {
425477,
},
["Köder werfen"] = {
425497,
},
["Horn von Lordaeron"] = {
425600,
},
["Brustteil prägen - Geheiligter Boden"] = {
425618,
},
["Brustteil prägen - Aegis"] = {
425619,
},
["Hosen prägen - Zurechtweisung"] = {
425621,
},
["Handschuhe prägen - Zerlegen"] = {
425758,
},
["Brustteil prägen - Kobrastöße"] = {
425759,
},
["Hosen prägen - Schlangenspur"] = {
425760,
},
["Hosen prägen - Flankenangriff"] = {
425762,
},
["Arenaerschöpfung"] = {
425798,
},
["Stiefel prägen - Täuschtotem"] = {
425882,
},
["Stiefel prägen - Erwachen der Ahnen"] = {
425883,
},
["Moderbann"] = {
425887,
},
["Moorcheln"] = {
426019,
},
["Götze der Wildnis"] = {
426072,
},
["Gürtel prägen - Formbarer Schutz"] = {
426175,
},
["Gürtel prägen - Ummantelung des Lichts"] = {
426178,
},
["Gürtel prägen - Lichtinfusion"] = {
426180,
},
["Schwefliges Symbol"] = {
426257,
},
["Gürtel prägen - Anrufung"] = {
426443,
},
["Gürtel prägen - Grimoire der Synergie"] = {
426445,
},
["Gürtel prägen - Schatten und Flamme"] = {
426452,
},
["Stiefel prägen - Schattenflamme"] = {
426467,
},
["Helm prägen - Rache"] = {
426470,
},
["Stiefel prägen - Anspornender Schrei"] = {
426491,
},
["Sprecht mit den Toten?"] = {
426606,
},
["Elixier der verschmolzenen Reue"] = {
426607,
},
["Elixier der Einsicht"] = {
426612,
},
["Opfergabe des Blutes"] = {
426639,
},
["Vorräte ersetzen"] = {
427020,
428837,
428838,
428840,
428842,
428843,
428844,
428845,
428846,
428847,
428848,
428849,
428850,
428851,
428853,
428855,
428856,
428857,
428858,
430374,
430375,
430376,
430378,
430380,
430383,
430385,
430387,
430388,
430389,
430393,
430394,
430395,
430396,
430399,
430401,
430402,
430403,
430404,
430405,
430771,
430773,
430776,
435912,
435913,
435914,
435915,
435916,
435917,
435918,
435919,
435920,
435922,
435923,
435924,
435925,
435926,
435927,
435928,
435929,
435930,
435931,
435934,
435935,
435936,
435938,
435940,
435941,
435942,
435943,
435944,
435945,
435946,
435947,
435948,
446132,
446133,
446134,
446135,
446140,
446141,
446142,
446147,
446153,
446156,
446158,
446159,
446162,
446163,
446164,
446165,
446166,
446167,
446168,
446171,
446172,
446173,
446174,
446176,
446177,
},
["Mantel des Zweiten Krieges"] = {
427061,
},
["Helm prägen - Verlangen nach Blut"] = {
427076,
},
["Helm prägen - Wachsamkeit"] = {
427078,
},
["Helm prägen - Schildmeisterschaft"] = {
427080,
},
["Armschienen prägen - Toben"] = {
427081,
},
["Armschienen prägen - Schwert und Schild"] = {
427082,
},
["Armschienen prägen - Abrisskommando"] = {
427084,
},
["Gegenschlag der Leere"] = {
427144,
},
["Uniform eines scharlachroten Initianden"] = {
427592,
},
["Phönixbindungen"] = {
428424,
},
["Planarverschiebung"] = {
428489,
},
["Kleintier einfangen"] = {
428567,
},
["Armschienen prägen - Anmut des Lichts"] = {
429242,
},
["Helm prägen - Verbessertes Refugium"] = {
429247,
},
["Helm prägen - Zorn"] = {
429249,
},
["Helm prägen - Fanatismus"] = {
429251,
},
["Armschienen prägen - Reinigende Macht"] = {
429255,
},
["Armschienen prägen - Verbesserter Hammer des Zorns"] = {
429261,
},
["Helm prägen - Tieffrieren"] = {
429304,
},
["Helm prägen - Zeitanomalie"] = {
429306,
},
["Armschienen prägen - Glühende Rüstung"] = {
429308,
},
["Armschienen prägen - Verzerrung"] = {
429309,
},
["Armschienen prägen - Qualfeuerblitz"] = {
429311,
},
["Veränderlicher Schuppentalisman"] = {
429339,
},
["Die Kiste zerstören"] = {
429347,
},
["Zweig der Schatten"] = {
431268,
},
["Buchband der Verbannung"] = {
429578,
},
["Sprengladungen"] = {
429732,
},
["Nachtsäbler der Schildwache beschwören"] = {
429856,
},
["Vorhutwolf beschwören"] = {
429857,
},
["Leerenwahnsinn"] = {
429867,
429868,
},
["Sack ausrollen"] = {
429961,
},
["Dunkle Einsicht"] = {
429972,
},
["Ursprüngliche Eingebung"] = {
430021,
},
["Schriftrolle entziffern"] = {
437707,
467763,
467782,
468225,
},
["Reintegration"] = {
430318,
},
["Anspornender Schrei von Ashenvale"] = {
430352,
},
["Waffe schärfen - Trefferwert"] = {
430392,
},
["Blackfathom-Wetzstein"] = {
430397,
},
["Erhöhte Manaregeneration und Zaubertrefferwert"] = {
430585,
},
["Blackfathom-Manaöl"] = {
430409,
},
["Kampfgestählt"] = {
430432,
},
["Arkane Erholung"] = {
430948,
},
["Arkane Präzision"] = {
430949,
},
["Arkanschutz - Feuer"] = {
430950,
},
["Arkanschutz - Frost"] = {
430951,
},
["Seelengefäß"] = {
431362,
},
["Helm prägen - Aufspießen"] = {
431447,
},
["Helm prägen - Verbesserte Baumrinde"] = {
431449,
},
["Helm prägen - Orkanwinde"] = {
431451,
},
["Armschienen prägen - Verbesserte rasende Regeneration"] = {
431461,
},
["Armschienen prägen - Erblühen"] = {
431468,
},
["Armschienen prägen - Fokussiertes Feuer"] = {
431601,
},
["Armschienen prägen - T.N.T."] = {
431611,
},
["Helm prägen - Göttliche Aegis"] = {
431650,
},
["Gürtel prägen - Gedankenstachel"] = {
431663,
},
["Armschienen prägen - Woge des Lichts"] = {
431669,
},
["Armschienen prägen - Verzweiflung"] = {
431673,
},
["Armschienen prägen - Zone der Leere"] = {
431705,
},
["Helm prägen - Pandemie"] = {
431743,
},
["Helm prägen - Pyrolyse"] = {
431745,
},
["Armschienen prägen - Instabiles Gebrechen"] = {
431747,
},
["Armschienen prägen - Teufelswache beschwören"] = {
431756,
},
["Armschienen prägen - Feuerbrandaura"] = {
431758,
},
["Automatischer Meuteverprügler"] = {
432139,
},
["Überladen"] = {
454469,
},
["Wolfskopftrophäe"] = {
432190,
},
["Helm prägen - Flutwellen"] = {
432234,
},
["Armschienen prägen - Rollender Donner"] = {
432236,
},
["Armschienen prägen - Statischer Schock"] = {
432238,
},
["Armschienen prägen - Überladen"] = {
432241,
},
["Helm prägen - Fokussierte Angriffe"] = {
432291,
},
["Helm prägen - Kampfkraft"] = {
432293,
},
["Helm prägen - Ehre unter Dieben"] = {
432295,
},
["Armschienen prägen - In Stücke schneiden"] = {
432297,
},
["Armschienen prägen - Massaker"] = {
432299,
},
["Armschienen prägen - Unfairer Vorteil"] = {
432301,
},
["Kanalisierung"] = {
1287557,
},
["Böenbrechertrank"] = {
433427,
},
["Wasser geben"] = {
433551,
},
["Endloses Seelengefäß"] = {
433813,
},
["Blutalchemie"] = {
433883,
433884,
446672,
446674,
463556,
1216026,
1216027,
},
["Blitzschlagrute aufstellen"] = {
434350,
},
["Pikant!"] = {
434488,
},
["Gebetsperlenkranz erstellen"] = {
434503,
},
["Schwellenübergang"] = {
434752,
},
["Mixtur"] = {
434814,
},
["Verderbnis läutern"] = {
434827,
},
["Elektrokutorschock"] = {
434839,
},
["Mekkatorques Arkanoschredder"] = {
434841,
},
["Geringere Hervorrufung"] = {
434851,
},
["Versuchsobjekte einsammeln"] = {
434957,
},
["Seele der Leere"] = {
434994,
},
["[DNT] Desiccated Seed Pod"] = {
434996,
},
["Schwefelschnitzerei"] = {
435086,
},
["Götze der Zwischenrufe"] = {
435097,
},
["Rune erlernen"] = {
435120,
466668,
},
["Mini-Einäscherungskammer"] = {
435167,
},
["Wasser aus Elune'ara"] = {
435180,
},
["Unvollständige Zaubernotizen kombinieren"] = {
435185,
},
["Opfergabe für den Windgeist"] = {
435218,
},
["Schlüssel zum Pumakäfig"] = {
435317,
},
["Gehärtet bis in den Kern"] = {
435359,
},
["DNT SF Phase"] = {
435445,
},
["Waffe - Zerlegen"] = {
435481,
},
["Angriffskraft - Tiergestalt (+69)"] = {
435531,
},
["Verbesserte Faustwaffen"] = {
439651,
},
["Verständnis"] = {
435563,
},
["Gneuro-verkettetes Arkanfaden-Monokel"] = {
435610,
},
["[DNT] Tarnished Prayer Bead I"] = {
435818,
},
["Schwach leuchtendes Leder"] = {
435819,
},
["Hyperleitender Arkanfaden"] = {
435827,
},
["[DNT] Tarnished Prayer Bead II"] = {
435833,
},
["Kordel des Herbeirufers"] = {
435841,
},
["[DNT] Tarnished Prayer Bead III"] = {
435844,
},
["Mantel des Herbeirufers"] = {
435848,
},
["Janis Segen"] = {
435869,
},
["Gniodin-Entzauberer"] = {
435895,
},
["Gyromatisches Experiment 420b"] = {
435900,
},
["Brust - Vergelter"] = {
435903,
},
["Leuchtende Gneuro-verkettete Gugel"] = {
435904,
},
["Reflektierender Echtsilbergehirnkäfig"] = {
435906,
},
["Gehärteter Interferenzen-negierender Helm"] = {
435908,
},
["Echtsilberplatten mit geringer Grundstrahlung"] = {
435910,
},
["Leuchtende hyperleitende Schuppenkappe"] = {
435949,
},
["Gneuro-leitende Kapuze des Kanalisierers"] = {
435951,
},
["Strahlungsresistente Schuppenkapuze"] = {
435953,
},
["Polierte Echtsilberzahnräder"] = {
435956,
},
["Wirbelnder Echtsilberzahnradschild"] = {
435958,
},
["Hyperleitendes Goldnetz"] = {
435960,
439870,
},
["Buchband der Erlösung"] = {
435962,
},
["Hoch wirksame Strahlungsbombe"] = {
435963,
435964,
},
["EZ-Thro-Strahlungsbombe"] = {
435966,
435968,
},
["Isolierendes Gniodin"] = {
435969,
},
["Leicht bestrahlter Verjüngungstrank"] = {
435971,
},
["Leicht Bestrahlt"] = {
435973,
},
["Troggwandler 3000"] = {
435986,
},
["Inaktive Rune"] = {
435994,
},
["Weltschrumpfer"] = {
436041,
},
["Gezähmtes Angriffshuhn"] = {
436069,
439731,
},
["Winzige Schließkassette"] = {
436104,
},
["Gong schlagen"] = {
436278,
},
["Verbesserter Heiliger Schock"] = {
436284,
},
["Verringerte Kosten für 'Flammenschock'"] = {
436286,
},
["Scheckiger Blutraptor"] = {
436288,
463007,
},
["Rostiger Käfigschlüssel"] = {
436295,
},
["Aragriars wilder Ritt"] = {
436326,
},
["Bengaltiger"] = {
436327,
},
["Ausbluten"] = {
436332,
},
["Blutgebundener Haintalisman"] = {
436342,
},
["Blutnova"] = {
436347,
},
["Brustteil prägen - Zweihandmeisterschaft"] = {
436368,
},
["Blutrefugium"] = {
436373,
},
["Höllenpaktessenz"] = {
436375,
},
["Tigerbluttalisman"] = {
436379,
},
["Blutsturmjuwel"] = {
436381,
},
["Blutlichtopfergabe"] = {
436383,
},
["Segen des Blutloas"] = {
436387,
},
["Blutsturm"] = {
436414,
},
["Wegzehrung"] = {
436432,
},
["Blutstrang"] = {
436469,
},
["Blutbesudelter Sturm"] = {
436477,
},
["Höllenbestieneinschlag"] = {
436478,
},
["Angriffskraft - Tiergestalt (+80)"] = {
436480,
},
["Blutrindenspalten"] = {
436482,
},
["Verzauberergugel"] = {
439102,
},
["Leerenkern aufladen"] = {
436545,
},
["DNT Void Phase"] = {
436563,
},
["Umhang prägen - Dolchfächer"] = {
436609,
},
["Kritische Trefferchance des Begleiters um 1% erhöht."] = {
436690,
},
["Erweiterte Intelligenz"] = {
436949,
},
["Erhöhte Seelenstärke"] = {
436951,
},
["Echo nutzen"] = {
436952,
437053,
437054,
437055,
458454,
461764,
461765,
461767,
461769,
461770,
461771,
461772,
},
["Tiefe Wildnis"] = {
436956,
},
["Totemischer Ruf"] = {
437009,
},
["Seelenernte"] = {
437032,
},
["Verringerte Kosten für Siegel"] = {
437059,
1249005,
},
["Portal der Beschwörung"] = {
437169,
},
["Aufgeladene Inspiration"] = {
437327,
},
["Radikaler Strahlungswiderstand"] = {
437340,
},
["Gneurologischer Schock"] = {
437349,
},
["Gneuromantische Meditation"] = {
437357,
},
["Hyperleitender Schock"] = {
437362,
},
["Rasiermesserscharfe Zahnräder"] = {
437367,
},
["Münzwurf"] = {
437368,
},
["Höchste Konzentration"] = {
437377,
},
["Verstärkte Willenskraft"] = {
437382,
},
["Umleiten"] = {
438040,
},
["Blutige Belobigung"] = {
438105,
},
["PvP-Schmuckstück"] = {
438273,
474386,
},
["Aridens Siegel"] = {
438295,
},
["Dunklen Reiter offenbaren"] = {
438305,
},
["Brandbombe"] = {
1237147,
},
["Siegel der Innovation"] = {
439155,
439156,
},
["Zähes Gift"] = {
439462,
439500,
},
["Betäubendes Gift"] = {
439464,
439505,
},
["Atrophisches Gift"] = {
439465,
439503,
},
["Umhang prägen - Verbesserter Prankenhieb"] = {
439765,
},
["Umhang prägen - Baum des Lebens"] = {
439767,
},
["Umhang prägen - Sternenregen"] = {
439770,
},
["Geringes Arkanelixier"] = {
439959,
439960,
1250791,
1250971,
},
["Kryoschlag"] = {
440212,
},
["Klinge erfüllen"] = {
1302286,
1302293,
1302294,
},
["Umhang prägen - Frischfleisch"] = {
440492,
},
["Umhang prägen - Plötzlicher Tod"] = {
440494,
},
["Umhang prägen - Improvisation"] = {
440557,
},
["Umhang prägen - Verbesserte Salve"] = {
440560,
},
["Umhang prägen - Drauf und weg"] = {
440563,
},
["Umhang prägen - Wildgeist"] = {
440630,
},
["Angriffskraft - Tiergestalt (+36)"] = {
440632,
},
["Umhang prägen - Sturm, Erde und Feuer"] = {
440634,
},
["Umhang prägen - Schild der Rechtschaffenheit"] = {
440788,
},
["Umhang prägen - Schockierende Ehrfurcht"] = {
440790,
},
["Umhang prägen - Rechtschaffene Vergeltung"] = {
440792,
},
["Gebräu werfen"] = {
440827,
},
["Opfergaben kombinieren"] = {
440829,
},
["Emblem verzaubern"] = {
440830,
},
["Schutz der Toten"] = {
440841,
},
["Umhang prägen - Gefrorene Kugel"] = {
440858,
},
["Stiefel prägen - Dezimierung"] = {
440922,
},
["Umhang prägen - Mal des Chaos"] = {
440924,
},
["Umhang prägen - Höllische Rüstung"] = {
440926,
},
["DNT SF Proc"] = {
441540,
},
["Höllenlasso"] = {
443265,
447590,
},
["Saat der Erneuerung"] = {
443278,
},
["Zorn des Klingenmeisters"] = {
443358,
},
["Diebesgugel"] = {
443632,
},
["Schild der Elemente"] = {
444509,
},
["Ernennen: Dämmerwaldmission I"] = {
444519,
},
["Ernennen: Dämmerwaldmission II"] = {
444524,
},
["Ernennen: Dämmerwaldmission III"] = {
444527,
},
["Ernennen: Dämmerwaldmission IV"] = {
444528,
},
["Ernennen: Dämmerwaldmission V"] = {
444530,
},
["Ernennen: Dämmerwaldmission VI"] = {
444531,
},
["Ernennen: Dämmerwaldmission VII"] = {
444532,
},
["Ernennen: Dämmerwaldmission VIII"] = {
444533,
},
["Ernennen: Dämmerwaldmission IX"] = {
444534,
},
["Ernennen: Dämmerwaldmission X"] = {
444535,
},
["Ernennen: Dämmerwaldmission XI"] = {
444537,
},
["Ernennen: Dämmerwaldmission XII"] = {
444539,
},
["Ernennen: Dämmerwaldmission XIII"] = {
444540,
},
["Ernennen: Dämmerwaldmission XIV"] = {
444541,
},
["Ernennen: Dämmerwaldmission XV"] = {
444542,
},
["Ernennen: Dämmerwaldmission XVI"] = {
444543,
},
["Ernennen: Dämmerwaldmission XVII"] = {
444544,
},
["Ernennen: Dämmerwaldmission XVIII"] = {
444545,
},
["Ernennen: Ashenvale-Mission I"] = {
444550,
},
["Ernennen: Ashenvale-Mission II"] = {
444551,
},
["Ernennen: Ashenvale-Mission III"] = {
444552,
},
["Ernennen: Ashenvale-Mission IV"] = {
444553,
},
["Ernennen: Ashenvale-Mission V"] = {
444554,
},
["Ernennen: Ashenvale-Mission VI"] = {
444555,
},
["Ernennen: Ashenvale-Mission VII"] = {
444556,
},
["Ernennen: Ashenvale-Mission VIII"] = {
444557,
},
["Ernennen: Ashenvale-Mission IX"] = {
444558,
},
["Ernennen: Ashenvale-Mission X"] = {
444559,
},
["Ernennen: Ashenvale-Mission XI"] = {
444561,
},
["Ernennen: Ashenvale-Mission XII"] = {
444563,
},
["Ernennen: Ashenvale-Mission XIII"] = {
444565,
},
["Ernennen: Ashenvale-Mission XIV"] = {
444566,
},
["Ernennen: Ashenvale-Mission XV"] = {
444567,
},
["Ernennen: Ashenvale-Mission XVI"] = {
444568,
},
["Ernennen: Ashenvale-Mission XVII"] = {
444569,
},
["Ernennen: Ashenvale-Mission XVIII"] = {
444570,
},
["Ernennen: Hinterlandmission I"] = {
444571,
},
["Ernennen: Hinterlandmission II"] = {
444573,
},
["Ernennen: Hinterlandmission III"] = {
444574,
},
["Ernennen: Hinterlandmission IV"] = {
444575,
},
["Ernennen: Hinterlandmission V"] = {
444576,
},
["Ernennen: Hinterlandmission VI"] = {
444577,
},
["Ernennen: Hinterlandmission VII"] = {
444578,
},
["Ernennen: Hinterlandmission VIII"] = {
444579,
},
["Ernennen: Hinterlandmission IX"] = {
444580,
},
["Ernennen: Hinterlandmission X"] = {
444581,
},
["Ernennen: Hinterlandmission XI"] = {
444582,
},
["Ernennen: Hinterlandmission XII"] = {
444583,
},
["Ernennen: Hinterlandmission XIII"] = {
444584,
},
["Ernennen: Hinterlandmission XIV"] = {
444585,
},
["Ernennen: Hinterlandmission XV"] = {
444586,
},
["Ernennen: Hinterlandmission XVI"] = {
444587,
},
["Ernennen: Hinterlandmission XVII"] = {
444588,
},
["Ernennen: Hinterlandmission XVIII"] = {
444589,
},
["Ernennen: Feralasmission I"] = {
444590,
},
["Ernennen: Feralasmission II"] = {
444591,
},
["Ernennen: Feralasmission III"] = {
444592,
},
["Ernennen: Feralasmission IV"] = {
444593,
},
["Ernennen: Feralasmission V"] = {
444594,
},
["Ernennen: Feralasmission VI"] = {
444595,
},
["Ernennen: Feralasmission VII"] = {
444596,
},
["Ernennen: Feralasmission VIII"] = {
444597,
},
["Ernennen: Feralasmission IX"] = {
444598,
},
["Ernennen: Feralasmission X"] = {
444599,
},
["Ernennen: Feralasmission XI"] = {
444600,
},
["Ernennen: Feralasmission XII"] = {
444601,
},
["Ernennen: Feralasmission XIII"] = {
444602,
},
["Ernennen: Feralasmission XIV"] = {
444603,
},
["Ernennen: Feralasmission XV"] = {
444604,
},
["Ernennen: Feralasmission XVI"] = {
444605,
},
["Ernennen: Feralasmission XVII"] = {
444606,
},
["Ernennen: Feralasmission XVIII"] = {
444607,
},
["Parasomnie"] = {
446707,
},
["Düstere Saptasicht"] = {
445181,
446580,
446581,
446582,
},
["Wichtelforscher"] = {
445459,
},
["Fragment der Luft kombinieren"] = {
445748,
},
["Teufelsportal schließen"] = {
448381,
},
["Geodenhammer"] = {
446089,
},
["Gneurostatischer Schutz"] = {
446092,
},
["Götze des erzürnten Schlurfers"] = {
446095,
},
["Alptraumresonanzkristall"] = {
446097,
},
["Unorthodoxer Hexerstecken"] = {
446098,
},
["Leblos"] = {
446100,
},
["Blutzeremonie der Atal'ai"] = {
446101,
},
["Atal'alarions verzauberter Fels"] = {
446104,
},
["Skelettwindnatter beschwören"] = {
446105,
},
["Gewehraxtschuss"] = {
446106,
},
["Grüner Kuschelflossenmurloc-Anzug"] = {
446137,
},
["Verbessertes Zerfetzen"] = {
446212,
},
["Verbesserter heiliger Schild"] = {
446213,
},
["Totem der gequälten Ahnen"] = {
446220,
},
["Alptraumhafte Kraft"] = {
446228,
},
["Siegel der lebendigen Träume"] = {
446240,
},
["Atal'aimojo der verbotenen Magie"] = {
446256,
},
["Unerbittliche Stärke"] = {
446289,
},
["Uneingeschränkte Macht"] = {
446297,
},
["Zerbrechliche Rüstung"] = {
446310,
},
["Smaragdschleier"] = {
446322,
},
["Atal'aimojo des Krieges"] = {
446336,
},
["Iodac wiederaufbauen"] = {
446363,
},
["Auf die Leere abgestimmt"] = {
446382,
},
["Dünenkartenset"] = {
446384,
},
["Alptraumkartenset"] = {
446385,
},
["Seuchenkartenset"] = {
446386,
},
["Wildniskartenset"] = {
446387,
},
["Atal'aimojo des Lebens"] = {
446396,
},
["Regenbogengenerator"] = {
446397,
},
["Wahrnehmen"] = {
446398,
},
["Atal'aisiegel der Macht"] = {
446451,
},
["Leykristalle kanalisieren"] = {
446454,
},
["Atal'aisiegel des Mojo"] = {
446459,
},
["Atal'aisiegel der inneren Ruhe"] = {
446472,
},
["Leichtplodier-Sprengsatz"] = {
446504,
},
["Opfergabe machen"] = {
446509,
},
["Echos des Wahnsinns"] = {
446518,
},
["Echos des Irrsinns"] = {
446545,
},
["Echos des Verkommenen"] = {
446570,
},
["Echos des Schreckens"] = {
446579,
},
["Echos der Furcht"] = {
446592,
},
["Echos der Verdammten"] = {
446620,
},
["Waffenreinigungstuch"] = {
446637,
},
["Traum teilen"] = {
446665,
},
["Alptraumsog"] = {
446675,
},
["Qual des Traums"] = {
446689,
},
["Agamaggans Gebrüll"] = {
446704,
},
["Gebrüll des Traums"] = {
446705,
},
["Angriffskraft - Tiergestalt (+73)"] = {
446708,
},
["Gebrüll des Wächters"] = {
446709,
},
["Gebrüll des Hains"] = {
446710,
},
["Dschungeldurian"] = {
446715,
},
["Eierdieb"] = {
446716,
},
["Grubenkämpferbogen der Gurubashi"] = {
446723,
},
["Bloodthirst Bow Health Drain Trigger"] = {
446724,
},
["Trolltempo"] = {
446729,
},
["Totem der feurigen Präzision"] = {
446730,
},
["Stachelspeer des Kopfjägers"] = {
446731,
},
["Feuerfragment kombinieren"] = {
446802,
},
["Erdfragment kombinieren"] = {
446803,
},
["Wasserfragment kombinieren"] = {
446804,
},
["Versunkene Verhexung"] = {
446806,
},
["Agamaggan beschwören"] = {
446891,
},
["Wütenden Leerwandler beschwören"] = {
447054,
},
["Angriffskraft - Tiergestalt (+67)"] = {
447274,
},
["Götze des Schwarms"] = {
447296,
},
["Tinktur brauen"] = {
447472,
},
["Satyrkrauttinktur"] = {
447475,
1217130,
},
["Feuerbrandaura kombinieren"] = {
447537,
},
["Verseuchten Naturstab kombinieren"] = {
447556,
},
["Biss der Schlange"] = {
447894,
},
["Ruhelose Träume"] = {
448084,
},
["Weisheit des Hyjal"] = {
448149,
},
["Günstiges Gestrüpp"] = {
448614,
},
["Leere Vorratskiste"] = {
448618,
},
["Schriftrolle der räumlichen Heilung"] = {
448624,
},
["Leylinieneinstimmung"] = {
448627,
},
["Vorräte abfangen"] = {
448629,
},
["Zila Gular"] = {
448686,
},
["Angriffskraft - Tiergestalt (+114)"] = {
449668,
},
["Güte"] = {
1292142,
},
["Zusatzangriff"] = {
1214927,
1223010,
},
["Buchband des heiligen Eifers"] = {
449980,
1249152,
},
["Goblinmörser"] = {
451714,
},
["Gla'sir"] = {
452428,
453017,
},
["Rae'lar"] = {
452432,
},
["Gla'sir beschwören"] = {
452433,
},
["Rae'lar beschwören"] = {
452434,
},
["Terrestris"] = {
452466,
469183,
},
["Verteidigung der Drachenschwärme"] = {
452474,
},
["Angriffskraft - Tiergestalt (+260)"] = {
453053,
},
["Ring prägen: Schwert-Spezialisierung"] = {
453635,
},
["Ring prägen: Axt-Spezialisierung"] = {
453688,
},
["Ring prägen: Streitkolben-Spezialisierung"] = {
453689,
},
["Ring prägen: Dolch-Spezialisierung"] = {
453690,
},
["Ring prägen: Faustwaffen-Spezialisierung"] = {
453691,
},
["Ring prägen: Distanzwaffen-Spezialisierung"] = {
453692,
},
["Ring prägen: Stangenwaffen-Spezialisierung"] = {
453694,
},
["Ring prägen: Arkan-Spezialisierung"] = {
453695,
},
["Ring prägen: Feuer-Spezialisierung"] = {
453696,
},
["Ring prägen: Frost-Spezialisierung"] = {
453697,
},
["Ring prägen: Natur-Spezialisierung"] = {
453698,
},
["Ring prägen: Schatten-Spezialisierung"] = {
453700,
},
["Ring prägen - Heiligspezialisierung"] = {
453702,
},
["Ring prägen: Wildkampf-Spezialisierung"] = {
453703,
},
["Portal umleiten"] = {
454017,
454466,
},
["Geschmolzener Obsidiankern"] = {
455586,
},
["Polieren"] = {
455876,
},
["Voltaische Ikone"] = {
456223,
},
["Zerrissene Zaubernotizen kombinieren"] = {
456937,
},
["Sekretbeschichtung"] = {
457012,
},
["Ranziger Fleischbrocken"] = {
457021,
},
["Flag Tracking Quest"] = {
1293571,
1293576,
1293577,
1293578,
1293857,
1293858,
1293875,
1293876,
1293877,
1293878,
},
["Okkultes Gift I"] = {
458821,
458822,
},
["Knappen beschwören"] = {
459170,
459207,
459232,
473384,
},
["Wüstensonar"] = {
459217,
459221,
},
["Echo einfangen"] = {
459261,
},
["Ring prägen: Verteidigungs-Spezialisierung"] = {
459313,
},
["Kostenreduzierung für den Gestaltwandel"] = {
459594,
},
["Chance auf Zauberunterbrechung für 'Zorn' verringert"] = {
459595,
},
["Erhöhung der Dauer von Baumrinde"] = {
459596,
},
["Schadenserhöhung für Raptorstoß"] = {
459598,
},
["Chance auf Zauberunterbrechung für 'Arkanschlag' verringert"] = {
459600,
},
["Schadenserhöhung für Richturteil"] = {
459601,
},
["Erhöhung der kritischen Trefferchance von 'Heiliger Schock'"] = {
459602,
1306429,
},
["Verringerung der Dauer von 'Geschwächte Seele'"] = {
459603,
},
["Gelenkter Auftriebbeschleuniger"] = {
459613,
},
["Hingabe"] = {
1234903,
},
["Warmer Rumsey mit Sahne"] = {
460332,
},
["Feuergeläutert"] = {
460338,
460340,
},
["Angriffskraft - Tiergestalt (+358)"] = {
460339,
},
["Angriffskraft - Tiergestalt (+124)"] = {
460343,
},
["Zerstört Kel'Thuzads Schutz"] = {
460363,
},
["Zwergengeist beschwören"] = {
460375,
},
["Schwache heilende Berührung"] = {
460928,
},
["Gesegneter Flammenmantel der Dämmerung"] = {
460963,
},
["[DNT] Calyx - Complete Quest"] = {
462516,
},
["Reich des Fürsten"] = {
461084,
},
["Wasser treten"] = {
461120,
},
["Dem Ruf folgen"] = {
461124,
},
["Hydraxianische Krönung"] = {
461129,
},
["Schwur der See"] = {
461137,
},
["Hand der Ungerechtigkeit"] = {
461164,
},
["Dämonenbesudeltes Blut"] = {
461224,
},
["Herz des Treants"] = {
461226,
},
["Wächter der Natur"] = {
461227,
},
["Feuer löschen"] = {
461231,
},
["Mondpirscherfuror"] = {
461235,
},
["Schattenflammenschädel"] = {
461237,
},
["Altruistenschutz"] = {
461240,
461241,
},
["Schattenflammenfuror"] = {
461253,
},
["Diplomatenring"] = {
461269,
},
["Schattenzahnillusionsschutz"] = {
461289,
},
["Buchband der Geweihten"] = {
463146,
},
["Buchband der Ergebenen"] = {
461292,
},
["Totem des Donners"] = {
461295,
1249154,
},
["Totem des wütenden Feuers"] = {
461298,
},
["Totem der irdenen Vitalität"] = {
461299,
},
["Totem der Ebenen"] = {
461301,
},
["Götze der Schächtung"] = {
461304,
},
["Götze der Schächtung (Bär)"] = {
461306,
},
["Götze des Hains"] = {
461308,
},
["Schwur des Schutzes"] = {
461314,
},
["Prestors Haarnadel"] = {
461317,
},
["Goblingeschenk"] = {
461318,
},
["Ehre von Azeroth"] = {
461475,
},
["[DNT] Power Overwhelming"] = {
461520,
},
["Angriffskraft - Tiergestalt (+172)"] = {
461580,
},
["Göttliches Ross"] = {
461607,
},
["Angriffskraft - Tiergestalt (+109)"] = {
461629,
},
["Weihwasser von Stratholme"] = {
461632,
},
["[DNT] Idol of the Huntress"] = {
461640,
},
["[DNT] Idol of the Huntress Setup"] = {
461644,
},
["Geschliffene blaue Drachenschuppenschultern"] = {
461645,
},
["Meisterlicher Sturmhammer des Himmelsreiters"] = {
461647,
},
["Lebende grüne Drachenschuppengamaschen"] = {
461649,
},
["Feurige Plattenstulpen der verborgenen Technik"] = {
461651,
},
["Glänzender chromatischer Umhang"] = {
461653,
},
["Gehärtete schwarze Drachenschuppenbrustplatte"] = {
461655,
},
["Gehärtete schwarze Drachenschuppengamaschen"] = {
461657,
},
["Gehärtete schwarze Drachenschuppenschultern"] = {
461659,
},
["Meisterhafte vulkanische Brustplatte"] = {
461661,
},
["Meisterhafte vulkanische Schultern"] = {
461663,
},
["Meisterhafte vulkanische Gamaschen"] = {
461665,
},
["Getemperte Dunkeleisenplatte"] = {
461667,
},
["Veredelter Arkanitchampion"] = {
461669,
},
["Festerungsstulpen"] = {
461671,
},
["Geschliffene blaue Drachenschuppenbrustplatte"] = {
461673,
},
["Veredelter Arkanitschnitter"] = {
461675,
},
["Lebende grüne Drachenschuppenstulpen"] = {
461677,
},
["Verbesserter Wildkampf"] = {
461681,
},
["Angriffskraft - Tiergestalt (+189)"] = {
461685,
},
["Meisterlich gefertigter unbeständiger Umhang"] = {
461690,
},
["Synthetischer Ogeranzug der Gordok"] = {
461692,
},
["Geddons Gnade"] = {
461701,
},
["Unterarmschienen der schnellen Flucht"] = {
461706,
},
["Gleißende Mondstoffrobe"] = {
461708,
},
["Feuerkern-Scharfschützengewehr"] = {
461710,
},
["Veredelter Hammer der Titanen"] = {
461712,
},
["Entweihung"] = {
461714,
},
["Tödlicher Herzsucher"] = {
461716,
},
["Lebende grüne Drachenschuppenbrustplatte"] = {
461720,
},
["Teufelskernstulpen"] = {
461722,
},
["Teufelskerngamaschen"] = {
461724,
},
["Lederverstärkte Runenstofftasche"] = {
461727,
},
["Gehärtete Frostwache"] = {
461730,
},
["Sorgsam verzauberter Kampfhammer"] = {
461733,
},
["Kriegswappen des großen Häuptlings"] = {
461739,
},
["Weisenklinge des Erzmagiers"] = {
461743,
},
["Gleißende Mondstoffweste"] = {
461747,
},
["Gleißender Mondstoffreif"] = {
461750,
},
["Gleißende Mondstoffgamaschen"] = {
461752,
},
["Gurt der arkanen Einsicht"] = {
461754,
},
["Sendesiegel"] = {
461833,
},
["Taifun"] = {
461985,
},
["Geschwindigkeitsschub"] = {
462149,
},
["Urinstinkt"] = {
462214,
},
["Bestickter Gürtel des Erzmagiers"] = {
462282,
},
["Purpurrote Kanone beschwören"] = {
462358,
},
["Block der Brutmutter"] = {
463564,
},
["Siegel des fließenden Wassers"] = {
463864,
463866,
},
["Leitende Schildbeschichtung"] = {
463868,
463869,
},
["Schild - Naturgesetz"] = {
463871,
},
["Heiligschaden hinzufügen - Waffe 04"] = {
465412,
},
["Eifer des Kreuzfahrers"] = {
465414,
},
["Haltung ändern"] = {
465417,
465418,
},
["Lagerplatz erschaffen"] = {
465447,
},
["Clean Up Quel'Serrar SoD to Era [DNT]"] = {
465699,
},
["Clean Up Masterwork Volcanic Leggings in Era [DNT]"] = {
465719,
},
["Prophetische Einsicht"] = {
465787,
},
["Teleport: Anderswann"] = {
465789,
},
["Stab des Infernos abstimmen"] = {
466116,
},
["Stab des Raureifs abstimmen"] = {
466117,
},
["Stab der Ordnung abstimmen"] = {
466118,
},
["Ninjamaske"] = {
466513,
466565,
466653,
466745,
466747,
467348,
},
["Herzstoß"] = {
467145,
},
["Drachenodem"] = {
467271,
},
["Götze des Katzenfokus"] = {
470080,
},
["Klaue des Chromatischen"] = {
467407,
},
["The Black Book Dummy"] = {
467466,
},
["Siegel des Gestaltwandlers"] = {
467467,
},
["Lifegiving Gem Dummy"] = {
467508,
},
["Venomous Totem Dummy"] = {
467512,
},
["Aegis of Preservation Dummy"] = {
467528,
},
["Mar'lis Gehirnverseucher"] = {
467720,
},
["Mar'li's Eye Dummy"] = {
467751,
},
["Ancient Cornerstone Grimoire Dummy"] = {
467753,
},
["Schlangenbeschwörer"] = {
467754,
},
["Stab der Ordnung kombinieren"] = {
467790,
},
["Jekliks Zermalmer"] = {
467813,
},
["Kollateralstich"] = {
469672,
469673,
},
["Fischterminator"] = {
467836,
467837,
},
["Essenz des Feuers verzaubern"] = {
468125,
},
["Essenz des Feuers starten"] = {
468133,
},
["Wachsenden Teufelsriss schließen"] = {
468211,
},
["Rune säubern"] = {
468252,
},
["Erhöhter Begleiterschaden +3%"] = {
468268,
},
["Erhöhter Begleiterschaden +2%"] = {
468270,
},
["Erhöhter Begleiterschaden +1%"] = {
468272,
},
["Verringerte Abklingzeit von 'Gefrorene Kugel'"] = {
468273,
},
["S03 - Gegenstand - Halsabschneider, Bonuschance"] = {
468288,
},
["Verringertes Täuschtotem"] = {
468289,
},
["Verringerte Abklingzeit für 'Spalten'"] = {
468303,
},
["Verringerte Kosten für 'Schildschlag'"] = {
468309,
},
["Verbesserter Zorn des Wildtiers"] = {
468310,
},
["Gleichgewicht des Animisten"] = {
468318,
},
["Jähzorn des Animisten"] = {
468321,
},
["Brüllen des Animisten"] = {
468323,
},
["Siegel des Synkretisten"] = {
468328,
},
["Wappen des Synkretisten"] = {
468332,
},
["Emblem des Synkretisten"] = {
468339,
},
["Prophetischer Fluch"] = {
468344,
},
["Vorstoß des Todes"] = {
468349,
},
["Vodouisants Umarmung"] = {
468351,
},
["Vodouisants Schleier"] = {
468354,
},
["Vodouisants Amulett"] = {
468359,
},
["Vodouisants Wachsamkeit"] = {
468362,
},
["Fluch des Hoodoo"] = {
468368,
},
["Präsenz der Tapferkeit"] = {
468376,
},
["Furor des Falken"] = {
468383,
},
["Im Einklang mit der Natur"] = {
468387,
},
["Anvisiert"] = {
468388,
},
["Renataki's Charm of Trickery Dummy"] = {
468459,
},
["Gri'leks Schutz"] = {
468462,
},
["Frostpotenz"] = {
468512,
},
["[DNT] Priest Epic Book - Cosmetic"] = {
468528,
469823,
},
["Punctured Voodoo Doll WLK  DND"] = {
468557,
},
["Essenz des Frosts verzaubern"] = {
468638,
},
["Verdächtige Vorräte öffnen"] = {
468698,
},
["Angriffskraft - Tiergestalt (+338)"] = {
468700,
},
["Ring prägen - Heilungsspezialisierung"] = {
468761,
},
["Ring prägen - Meditationsspezialisierung"] = {
468763,
},
["Zorn des Wray"] = {
468768,
},
["Naturreflektor"] = {
468769,
},
["Blitzzelle"] = {
468780,
},
["Erschöpfte Sense des Chaos zusammensetzen"] = {
468836,
468837,
468838,
468839,
},
["Sense des Chaos zusammensetzen"] = {
468840,
},
["Buchband der Ehrfurcht"] = {
468913,
},
["Angriffskraft - Tiergestalt (+298)"] = {
468993,
},
["Neues Teufelsportal schließen"] = {
469020,
},
["Schattenschnitzerei"] = {
469085,
},
["Suzerain, Defender of the Dragonflights"] = {
469086,
},
["Siegelzeichenfragmente kombinieren"] = {
469128,
},
["Wanderfalke"] = {
469140,
},
["Aspekt des Gerfalken"] = {
469145,
},
["Bloody Test Visual [DNT]"] = {
469147,
},
["Turmfalke"] = {
469148,
},
["Cassandras Foliant"] = {
469191,
},
["Flammen abkühlen"] = {
469199,
},
["Flammen entfachen"] = {
469201,
},
["Sense des Chaos"] = {
469211,
},
["Dämonische Ernte"] = {
469221,
},
["Schriftrolle plündern: SENZES SED SEROFTS"] = {
469231,
},
["Stab der Ordnung"] = {
469236,
},
["Stab des Infernos"] = {
469237,
},
["Stab des Raureifs"] = {
469238,
},
["Gobmogrifiziert"] = {
469262,
},
["Dummy Test Visual Proc Driver [DNT]"] = {
469632,
471695,
1215456,
},
["Bloodied Zin'rokh Visual [DNT]"] = {
469674,
},
["Pepe"] = {
469699,
},
["Aeonas rufen"] = {
469891,
},
["QAEnchant Shield Law of Nature"] = {
469753,
},
["Blackwing Lair Ahoy!"] = {
469777,
},
["Feuerkatzengestalt"] = {
470037,
},
["Buchband der Fülle"] = {
470078,
},
["Götze des himmlischen Fokus"] = {
470079,
},
["Totem der wütenden Stürme"] = {
470081,
},
["Totem der Elemente"] = {
470105,
},
["Totem des Astralflusses"] = {
470235,
},
["Totem der leitenden Ströme"] = {
470240,
},
["Buchband des Zorns"] = {
470246,
},
["Buchband des Rächens"] = {
470263,
},
["Heilungserhöhung für 'Pflege'"] = {
470266,
},
["Götze der Grausamkeit"] = {
470269,
},
["Dichter Runenstoffverband"] = {
470349,
},
["Dunkelklauensuppe"] = {
470359,
},
["Geräucherte Rotkieme"] = {
470370,
},
["Prächtiger Trollschein"] = {
471400,
471401,
},
["Seele des Dämons"] = {
471698,
},
["Horn der Dämmerung"] = {
1218121,
},
["Liedblumenwiegenlied"] = {
1218071,
},
["Segen von Neptulon"] = {
1218072,
},
["Macht von Blackrock"] = {
1218074,
},
["Dunkles Schicksal des Schadens"] = {
1218073,
},
["Feuerwasserkessel"] = {
473466,
},
["Träume von Zandalar"] = {
1218075,
},
["Elementartrennung"] = {
473482,
},
["Explosive Sandfalle"] = {
473493,
},
["Frostomatikstrahl"] = {
473525,
},
["Lasso"] = {
473561,
},
["Urtum beschwören"] = {
473702,
},
["Hellgrüne Qirajipanzerdrohne beschwören"] = {
473847,
},
["Dunkelblaue Qirajipanzerdrohne beschwören"] = {
473856,
},
["Hellblaue Qirajipanzerdrohne beschwören"] = {
473862,
},
["Orangene Qirajipanzerdrohne beschwören"] = {
473872,
},
["Zwielichtqirajipanzerdrohne beschwören"] = {
473881,
},
["Gezähmte Silithidendrohne beschwören"] = {
473900,
},
["Amulett des Vogelschutzes"] = {
474116,
},
["Bodenlose Tiefe"] = {
474127,
},
["Wirre Gedanken"] = {
474142,
},
["Propheten der Qiraji"] = {
474196,
},
["Stab der Qirajipropheten ablegen"] = {
474232,
},
["Segen von Ji'zhi"] = {
474236,
},
["Unerschöpfliches Noggenfogger-Elixier"] = {
1213144,
},
["Weihrauchschwenker des falschen Propheten"] = {
1213145,
},
["Halskette der Reinheit"] = {
1213232,
},
["Zusammengesetzt"] = {
1213234,
},
["Entschlossenheit der Schlachtwache"] = {
1213238,
},
["Irdener Schleier"] = {
1213335,
},
["Verwitterter Hieb"] = {
1213390,
},
["Verwitterter Schuss"] = {
1213395,
},
["Verwitterter Zauber"] = {
1213398,
},
["Verwitterte Heilung"] = {
1213405,
},
["Verwitterte Expertise"] = {
1213407,
},
["Klingenstachelhirnkasten"] = {
1213481,
},
["Klingenstachelschulterplatten"] = {
1213484,
},
["Klingenstachelkampfplatte"] = {
1213490,
},
["Obsidianhäscher"] = {
1213492,
},
["Obsidianchampion"] = {
1213498,
},
["Obsidianzerstörer"] = {
1213500,
},
["Obsidiansturmhammer"] = {
1213502,
},
["Obsidianweisenklinge"] = {
1213504,
},
["Obsidianverteidiger"] = {
1213506,
},
["Leuchtendes Chitinrüstungsset"] = {
1213513,
},
["Geschliffenes Chitinrüstungsset"] = {
1213519,
},
["Messerdornengugel"] = {
1213521,
},
["Messerdornenschulterpolster"] = {
1213523,
},
["Messerdornenlederwams"] = {
1213525,
},
["Vampirgugel"] = {
1213527,
},
["Vampirschal"] = {
1213530,
},
["Vampirrobe"] = {
1213532,
},
["Qirajiseidenschal"] = {
1213534,
},
["Qirajiseidencape"] = {
1213536,
},
["Qirajiseidenumhang"] = {
1213538,
},
["Qirajiseidentuch"] = {
1213540,
},
["Fläschchen des unnachgiebigen Kummers"] = {
1213544,
1213886,
},
["Fläschchen des uralten Wissens"] = {
1213546,
1213892,
},
["Fläschchen der Alten Götter"] = {
1213548,
1213901,
},
["Fläschchen des Wahnsinns"] = {
1213552,
1213897,
},
["Elixier des Honigdachses"] = {
1213559,
1213904,
},
["Elixier des Magierlords"] = {
1213563,
1213914,
},
["Elixier der Eisenflanken"] = {
1213565,
1213917,
},
["Elixier des Eifers"] = {
1213571,
1213922,
},
["Arkane Megabombe"] = {
1213573,
1213924,
},
["Der Ausräucherer"] = {
1213576,
1213935,
},
["Obsidianbombe"] = {
1213578,
1213946,
},
["Generator für 6u73 5chw1n6un63n"] = {
1213586,
1213955,
},
["Gestimmte machtreaktive Scheibe"] = {
1213588,
1213963,
},
["Geschwindigkeitsstein"] = {
1213593,
},
["Träne des Träumers"] = {
1213595,
},
["Leitstein der Vergeltung"] = {
1213598,
},
["Verzauberte Stoppuhr"] = {
1213600,
},
["Rubinbesetzte Brosche"] = {
1213603,
},
["Schriftrolle: Zorn des Schwarms"] = {
1213607,
1214001,
},
["Verzaubertes Abwehrmittel"] = {
1213610,
1214004,
},
["Brust - Lebendige Werte"] = {
1213616,
},
["Handschuhe - Heilige Kraft"] = {
1213622,
},
["Handschuhe - Arkane Macht"] = {
1213626,
},
["Verzauberter Gebetsband"] = {
1213628,
1214058,
},
["Verzaubertes Totem"] = {
1213633,
1214059,
},
["Verzauberter Pilz"] = {
1213635,
1214063,
},
["Obsidianangereicherten Thoriumbarren verhütten"] = {
1213638,
},
["Obsidianschleifstein"] = {
1213643,
},
["Obsidiansprengpulver"] = {
1213646,
},
["Zauberschaden +10"] = {
1213829,
},
["Schadensschild +20"] = {
1213833,
},
["Obsidianspitze"] = {
1214125,
1214143,
},
["Entfesselte Innovation"] = {
1213967,
},
["Obsidianherzsucher"] = {
1214137,
},
["Obsidianschrotflinte"] = {
1214145,
},
["Verwitterter Verfall"] = {
1214155,
},
["Buchband der Läuterung"] = {
1214158,
},
["Okkultes Gift II"] = {
1214169,
1214171,
},
["Qirajiseidenballen"] = {
1214173,
},
["Nagagestalt"] = {
1214281,
},
["Schneller Spektraltiger"] = {
1214283,
},
["Drakonidengestalt"] = {
1214284,
},
["Verbessertes Schreddern/Verbesserter wilder Biss"] = {
1214285,
},
["Verbesserter Prankenhieb/Verbessertes Zerfleischen"] = {
1214286,
},
["Götze der Gesundheit"] = {
1214289,
},
["Totem des Lebens"] = {
1214292,
},
["Verbesserter Zorn/Verbessertes Mondfeuer"] = {
1214295,
},
["Verbesserter Exorzismus/Kreuzfahrerstoß"] = {
1214296,
},
["Verbesserter heiliger Schock"] = {
1214297,
},
["Buchband der Heiligkeit"] = {
1216010,
},
["Verbesserter Hammer der Rechtschaffenen/Schild der Rechtschaffenheit"] = {
1214299,
},
["Verbesserter Sturmschlag/Verbesserte Waffe des Windzorns"] = {
1214300,
},
["Verbesserter Flammenschock/Schmelzschlag"] = {
1214301,
},
["Verbesserter Blitzschlag/Verbesserte Lavaeruption"] = {
1214302,
},
["Traumschuppenkilt"] = {
1214303,
},
["Traumschuppenarmschienen"] = {
1214306,
},
["Traumschuppenfäustlinge"] = {
1214307,
},
["Traumschuppenvisier"] = {
1214309,
},
["Void-Touched Dummy [DNT]"] = {
1214883,
},
["Leerenberührt"] = {
1214884,
1216319,
1216327,
1216340,
1216349,
1216350,
1216354,
1216355,
1216356,
1216357,
1216360,
1216361,
1216362,
1216363,
1216364,
1216365,
1216366,
1216367,
1216368,
1216369,
1216370,
1216371,
1216372,
1216373,
1216374,
1216375,
1216376,
1216377,
1216378,
1216379,
1216380,
1216381,
1216382,
1216383,
1216384,
1216385,
1216386,
1216387,
1216388,
1216389,
1216390,
1216844,
},
["Blutverkrusteter Tiger"] = {
1215378,
},
["Blutverkrusteter Raptor"] = {
1215380,
},
["Verwitterte Pyromantie"] = {
1215404,
},
["Glibberüberzogene Stulpen kombinieren"] = {
1215615,
},
["Essenz einfangen"] = {
1215969,
},
["Buchband der Rechtschaffenheit"] = {
1216005,
},
["Buchband des Exorzisten"] = {
1216007,
},
["Totem des pyroklastischen Donners"] = {
1216014,
},
["Totem der donnernden Schläge"] = {
1216016,
},
["Totem des fließenden Magmas"] = {
1216018,
},
["Götze des siderischen Zorns"] = {
1216020,
},
["Götze der Katzenwildheit"] = {
1216022,
},
["[DNT] Dummy Equip Aura"] = {
1216494,
},
["Unbeugsame Moral"] = {
1216997,
},
["Trunk der Sande"] = {
1217084,
1218485,
},
["Makellose gelbe Qirajipanzerdrohne beschwören"] = {
1217141,
},
["Makellose grüne Qirajipanzerdrohne beschwören"] = {
1217145,
},
["Makellose blaue Qirajipanzerdrohne beschwören"] = {
1217149,
},
["Makellose rote Qirajipanzerdrohne beschwören"] = {
1217153,
},
["Fackel testen"] = {
1217157,
},
["Kriegsbanner der Holzschlundfeste"] = {
1217160,
},
["Armschiene - Zaubermacht"] = {
1217189,
},
["Armschiene - Beweglichkeit"] = {
1217203,
1248497,
},
["Obsidianzielfernrohr"] = {
1217206,
1217207,
},
["Trancestein"] = {
1217297,
},
["Schwenken"] = {
1218367,
},
["Schleichende Dunkelheit"] = {
1219019,
},
["Leiche pulverisieren"] = {
1219043,
},
["Zersplitterter Schild"] = {
1219083,
},
["Einäschern"] = {
1297921,
},
["Schildhand - Überragende Intelligenz"] = {
1219577,
},
["Schildhand - Ausgezeichnete Willenskraft"] = {
1219578,
},
["Schildhand - Weisheit"] = {
1219579,
},
["Zweihandwaffe - Zauberschlag"] = {
1219580,
},
["Schild - Ausgezeichnete Ausdauer"] = {
1219581,
},
["Umhang - Beweglichkeit"] = {
1219587,
},
["Seele des Taktikers"] = {
1219740,
},
["Seele des Kriegsveteranen"] = {
1219742,
},
["Seele des Kampfvoraussehers"] = {
1219743,
},
["Seele des Blutsuchers"] = {
1219745,
},
["Seele des Titanischen"] = {
1219747,
},
["Seele des Zerstörers"] = {
1219748,
},
["Seele des Todesgebundenen"] = {
1219749,
},
["Seele des Bluters"] = {
1219751,
},
["Seele des makellosen Blockers"] = {
1219752,
1219861,
},
["Seele des Wilden"] = {
1219753,
1219921,
},
["Seele der Feindseligkeit"] = {
1219754,
},
["Seele des Parierenden"] = {
1219755,
},
["Seele des Rächers"] = {
1219756,
},
["Seele des Unermüdlichen"] = {
1219757,
},
["Seele des Donnerbringers"] = {
1219758,
},
["Seele der Schildwache"] = {
1219760,
},
["Seele des Rechtsauslegers"] = {
1219762,
},
["Seele des Gladiators"] = {
1219763,
},
["Seele des Nachbebens"] = {
1219764,
},
["Seele des Vermeidenden"] = {
1219766,
},
["Seele des Toxikologen"] = {
1219767,
},
["Seele des Scharfrichters"] = {
1219768,
},
["Seele des Opportunisten"] = {
1219769,
},
["Seele des Schlächters"] = {
1219770,
},
["Seele des Phantoms"] = {
1219771,
},
["Seele des Halunken"] = {
1219772,
},
["Seele des Abenteuerlustigen"] = {
1219773,
},
["Seele des Messerkenners"] = {
1219774,
},
["Seele des Pirschers"] = {
1219775,
},
["Seele des Effizienten"] = {
1219776,
},
["Seele des Messerjongleurs"] = {
1219777,
},
["Seele des Schattenmeisters"] = {
1219778,
},
["Seele des Akrobaten"] = {
1219779,
},
["Seele des protzigen Prüglers"] = {
1219780,
},
["Seele des schwarzen Gurts"] = {
1219781,
},
["Seele des Fechters"] = {
1219782,
},
["Seele des Säbelrasslers"] = {
1219783,
},
["Seele des Blutrünstigen"] = {
1219784,
},
["Seele des Transfusionisten"] = {
1219785,
},
["Seele des Verfeinerten"] = {
1219786,
1219825,
1219870,
1219903,
},
["Seele des Dezimierers"] = {
1219787,
},
["Seele des Fäulnisbringers"] = {
1219788,
},
["Seele des Böswilligen"] = {
1219789,
},
["Seele des Schattenbeschwörers"] = {
1219790,
},
["Seele des Chaosherolds"] = {
1219791,
},
["Seele des Brandstifters"] = {
1219792,
},
["Seele des infernalen Schäfers"] = {
1219793,
},
["Seele des Dämonenfürsten"] = {
1219794,
},
["Seele des dämonischen Exorzisten"] = {
1219795,
},
["Seelen des Leidenden"] = {
1219796,
},
["Seele des Flammengespensts"] = {
1219797,
},
["Seele des Fleischverzehrers"] = {
1219798,
},
["Seele des Abyssals"] = {
1219799,
},
["Seele des Leerengeborenen"] = {
1219800,
},
["Seele der Umbralklinge"] = {
1219801,
},
["Seele des Ritualisten"] = {
1219802,
},
["Seele des Schmerzverbreiters"] = {
1219803,
},
["Seele des Irreführers"] = {
1219804,
},
["Seele des Beutesuchers"] = {
1219805,
},
["Seele des Scharfschützen"] = {
1219806,
},
["Seele des Gefahrenplünderers"] = {
1219807,
},
["Seele des Wechslers"] = {
1219808,
},
["Seele des Toxinologen"] = {
1219809,
},
["Seele des Kopfgeldjägers"] = {
1219810,
},
["Seele des Trickschützen"] = {
1219811,
},
["Seele des Tierpflegers"] = {
1219812,
},
["Seele des Hundemeisters"] = {
1219813,
},
["Seele des Alphazähmers"] = {
1219815,
},
["Seele des Waidmanns"] = {
1219816,
},
["Seele des Vergelters"] = {
1219818,
},
["Seele des Widerhalls"] = {
1219819,
},
["Seele des tödlichen Peitschers"] = {
1219820,
},
["Seele des Kinetikers"] = {
1219821,
},
["Seele des Strategen"] = {
1219822,
},
["Seele des Totschlägers"] = {
1219823,
},
["Seele des beschleunigten Heilers"] = {
1219824,
},
["Seele des Zelebranten"] = {
1219826,
},
["Seele des Treuen"] = {
1219827,
},
["Seele des Glücklichen"] = {
1219828,
},
["Seele des Resonanten"] = {
1219829,
},
["Seele des Verehrers"] = {
1219830,
},
["Seele des Erzbischofs"] = {
1219831,
},
["Seele des Bußfertigen"] = {
1219832,
},
["Seele des Seelenwächters"] = {
1219833,
},
["Seele des Zwielichtwandlers"] = {
1219834,
},
["Seele des Gedankenstörers"] = {
1219835,
},
["Seele des Todesboten"] = {
1219836,
},
["Seele des Willensquells"] = {
1219837,
},
["Seele des Zeloten"] = {
1219838,
},
["Seele des unnachgiebigen Schänders"] = {
1219839,
},
["Seele des Verächters"] = {
1219840,
},
["Seele des Seuchenbringers"] = {
1219841,
},
["Seele des Nachhallenden"] = {
1219842,
},
["Seele des Chronoheilers"] = {
1219843,
},
["Seele des Temporalverlangens"] = {
1219844,
},
["Seele des Präkognitiven"] = {
1219845,
},
["Seele des Arkanisten"] = {
1219846,
},
["Seele des ewigen Hüters"] = {
1219847,
},
["Seele des Zauberbinders"] = {
1219848,
},
["Seele des Schutzformers"] = {
1219849,
},
["Seele der Klauen des Winters"] = {
1219850,
},
["Seele des Kryomanten"] = {
1219851,
},
["Seele des Rufers"] = {
1219852,
},
["Seele des Elementaristen"] = {
1219853,
},
["Seele des magischen Rüstungsschmieds"] = {
1219854,
},
["Seele des Zündlers"] = {
1219855,
},
["Seele der feurigen Konvergenz"] = {
1219856,
},
["Seele der immerwährenden Flamme"] = {
1219857,
},
["Seele des Pyromanen"] = {
1219858,
},
["Seele des Entzünders"] = {
1219859,
},
["Seele des Facklers"] = {
1219860,
},
["Seele des Lichthüters"] = {
1219862,
},
["Seele des strahlenden Verteidigers"] = {
1219863,
},
["Seele des Schildträgers"] = {
1219864,
},
["Seele der Bastion"] = {
1219865,
},
["Seele des Abrechners"] = {
1219866,
},
["Seele des Gepanzerten"] = {
1219867,
},
["Seele des Behüters"] = {
1219868,
},
["Seele des Friedensbewahrers"] = {
1219869,
},
["Seele des Exemplars"] = {
1219871,
},
["Seele des Inquisitors"] = {
1219872,
},
["Seele des Überlegenen"] = {
1219873,
},
["Seele des Dominus"] = {
1219874,
},
["Seele des Verteidigers"] = {
1219875,
},
["Seele des Altruisten"] = {
1219876,
},
["Seele des Richters"] = {
1219877,
},
["Seele des Siegelträgers"] = {
1219878,
},
["Seele des Vollstreckers"] = {
1219879,
},
["Seele des Judikators"] = {
1219880,
},
["Seele des Aszendenten"] = {
1219881,
},
["Seele des Maßreglers"] = {
1219882,
},
["Seele des Exkommunikators"] = {
1219883,
},
["Seele des Lichtbringers"] = {
1219884,
},
["Seele des Verbannten"] = {
1219885,
},
["Seele des Templers"] = {
1219886,
},
["Seele des Windläufers"] = {
1219887,
},
["Seele des Schildmeisters"] = {
1219888,
},
["Seele des Totembeschützers"] = {
1219889,
},
["Seele des Schockabsorbers"] = {
1219890,
},
["Seele des spirituellen Bollwerks"] = {
1219891,
},
["Seele des Mahlstrombringers"] = {
1219892,
},
["Seele des Lavawandlers"] = {
1219893,
},
["Seele des wahren Alphas"] = {
1219894,
},
["Seele des Totemhüters"] = {
1219895,
},
["Seele der Ahnen"] = {
1219896,
},
["Seele des Geisterwebers"] = {
1219897,
},
["Seele des Wasserwandlers"] = {
1219898,
},
["Seele des Sturmpflegers"] = {
1219899,
},
["Seele des Elementarsehers"] = {
1219900,
},
["Seele des Vitalisten"] = {
1219901,
},
["Seele des Geisterheilers"] = {
1219902,
},
["Seele des Häuptlings"] = {
1219904,
},
["Seele des Zorngeladenen"] = {
1219905,
},
["Seele des Sturmbrechers"] = {
1219906,
},
["Seele des Orkans"] = {
1219907,
},
["Seele des seismischen Schmetterers"] = {
1219908,
},
["Seele des Flammenbringers"] = {
1219909,
},
["Seele des Vulkans"] = {
1219910,
},
["Seele der tobenden Flamme"] = {
1219911,
},
["Seele des Elementarmeisters"] = {
1219912,
},
["Seele des Stammesangehörigen"] = {
1219913,
},
["Seele des Geisterführers"] = {
1219914,
},
["Seele des Ältesten"] = {
1219915,
},
["Seele der Elemente"] = {
1219916,
},
["Seele des Lavaweisen"] = {
1219917,
},
["Seele des Ahnenwächters"] = {
1219918,
},
["Seele des Verderbten"] = {
1219919,
},
["Seele der sanften Pfote"] = {
1219920,
},
["Seele des Wandlers"] = {
1219922,
},
["Seele des Territorialen"] = {
1219923,
},
["Seele der Bestie"] = {
1219924,
},
["Seele des Aufschlitzers"] = {
1219925,
},
["Seele des Rasenden"] = {
1219926,
},
["Seele des Zerfleischers"] = {
1219927,
},
["Seele des Anregers"] = {
1219928,
},
["Seele des Nährers"] = {
1219929,
},
["Seele des Gelassenen"] = {
1219930,
},
["Seele des Traumwandlers"] = {
1219931,
},
["Seele des Hainhüters"] = {
1219932,
},
["Seele des gefiederten Weisen"] = {
1219933,
},
["Seele des gütigen Sehers"] = {
1219934,
},
["Seele des Lebenswebers"] = {
1219935,
},
["Seele des Erleuchters"] = {
1219936,
},
["Seele der räuberischen Instinkte"] = {
1219937,
},
["Seele des Zerfetzers"] = {
1219938,
},
["Seele der Klaue"] = {
1219939,
},
["Seele des Stolzes"] = {
1219940,
},
["Seele des Barbarischen"] = {
1219941,
},
["Seele des Fieberhaften"] = {
1219942,
},
["Seele des Ausbluters"] = {
1219943,
},
["Seele des Dornenhüters"] = {
1219944,
},
["Seele des Irren"] = {
1219945,
},
["Seele des Sternenrufers"] = {
1219946,
},
["Seele der Nacht"] = {
1219947,
},
["Seele der Bewahrer"] = {
1219948,
},
["Seele des Wutentbrannten"] = {
1219949,
},
["Seele des Anmutigen"] = {
1219950,
},
["Seele des astralen Aszendenten"] = {
1219951,
},
["Seele des Kometenrufers"] = {
1219952,
},
["Seele des Waldes"] = {
1219953,
},
["Seele der animalischen Expertise"] = {
1219954,
},
["Angriffskraft - Tiergestalt (+423)"] = {
1220418,
},
["Stygisches Greifen"] = {
1220533,
},
["Skelettgestalt"] = {
1220561,
},
["Menschengestalt"] = {
1220562,
},
["Trollgestalt"] = {
1220563,
},
["Knochengolemgestalt"] = {
1220564,
},
["Krieg"] = {
1220565,
},
["Eroberung"] = {
1220566,
},
["Tod"] = {
1220567,
},
["Hungersnot"] = {
1220568,
},
["Schild - Kritische Trefferchance"] = {
1220623,
},
["Armschiene - Große Zaubermacht"] = {
1220624,
},
["Verbesserung von Springflut/Kettenheilung/Erdschild"] = {
1220642,
},
["Verbesserung von Heiliges Licht/Heiliger Schock/Geheiligter Schild"] = {
1220645,
},
["Angriffskraft - Tiergestalt (+469)"] = {
1220650,
},
["Angriffskraft - Tiergestalt (+592)"] = {
1220651,
},
["Götze der Langlebigkeit"] = {
1220702,
},
["Verstohlenheit +8"] = {
1220707,
},
["Versetzt"] = {
1220708,
},
["Gruselige Zensorensensoren"] = {
1220980,
1221012,
},
["Soulfrost Seal [DNT]"] = {
1220987,
},
["Scharlachrotes Insigne"] = {
1221309,
},
["Aufstellbäumchen"] = {
1221337,
1228088,
},
["Zauberflamme"] = {
1221404,
},
["Verdächtige Vorratssammlung platzieren"] = {
1222018,
},
["Verdächtiges Neutralisierungspräparat platzieren"] = {
1222050,
},
["Erhöhung für regelmäßigen Schaden"] = {
1222974,
1222994,
1222997,
},
["Scharlachrote Inquisition"] = {
1223341,
},
["Lädt auf"] = {
1223679,
},
["Geweihte Zweihandwaffe"] = {
1223689,
},
["Kapuze des scharlachroten Auguren"] = {
1224607,
},
["Mantel des scharlachroten Auguren"] = {
1224608,
},
["Gewänder des scharlachroten Auguren"] = {
1224609,
},
["Manschetten des scharlachroten Auguren"] = {
1224610,
},
["Fäustlinge des scharlachroten Auguren"] = {
1224611,
},
["Riemen des scharlachroten Auguren"] = {
1224612,
},
["Gamaschen des scharlachroten Auguren"] = {
1224613,
},
["Sohlen des scharlachroten Auguren"] = {
1224614,
},
["Bandana des scharlachroten Spitzels"] = {
1224615,
},
["Schulterschützer des scharlachroten Spitzels"] = {
1224616,
},
["Weste des scharlachroten Spitzels"] = {
1224617,
},
["Armschienen des scharlachroten Spitzels"] = {
1224618,
},
["Handschuhe des scharlachroten Spitzels"] = {
1224619,
},
["Gürtel des scharlachroten Spitzels"] = {
1224620,
},
["Beinkleider des scharlachroten Spitzels"] = {
1224621,
},
["Schuhe des scharlachroten Spitzels"] = {
1224622,
},
["Kappe des scharlachroten Jägers"] = {
1224623,
},
["Schulterstücke des scharlachroten Jägers"] = {
1224624,
},
["Kette des scharlachroten Jägers"] = {
1224625,
},
["Handgelenksschützer des scharlachroten Jägers"] = {
1224626,
},
["Handschützer des scharlachroten Jägers"] = {
1224627,
},
["Schnalle des scharlachroten Jägers"] = {
1224628,
},
["Beinschützer des scharlachroten Jägers"] = {
1224629,
},
["Stiefel des scharlachroten Jägers"] = {
1224630,
},
["Helm des scharlachroten Soldaten"] = {
1224631,
},
["Schiftung des scharlachroten Soldaten"] = {
1224632,
},
["Brustplatte des scharlachroten Soldaten"] = {
1224633,
},
["Schützer des scharlachroten Soldaten"] = {
1224635,
},
["Handschutz des scharlachroten Soldaten"] = {
1224636,
},
["Taillenschutz des scharlachroten Soldaten"] = {
1224637,
},
["Beinplatten des scharlachroten Soldaten"] = {
1224638,
},
["Stampfer des scharlachroten Soldaten"] = {
1224639,
},
["Luftelementarkern"] = {
1225438,
},
["Leitfaden"] = {
1262985,
1307243,
},
["Pirschersteak"] = {
1225758,
},
["Filet aus der Flanke"] = {
1225759,
},
["Morgengrauenomelett"] = {
1225760,
},
["Fleckfinnenfestmahl"] = {
1225762,
1225906,
},
["Großes Hummerbankett"] = {
1225763,
1225907,
},
["Tüftelei: Teleportation"] = {
1225951,
1226210,
},
["[DNT] Heart of Doom Treasure Tracker"] = {
1225970,
},
["Tüftelei: Nitrobooster"] = {
1225982,
1226211,
},
["Tüftelei: Magnetversetzung"] = {
1226001,
1226212,
},
["Tüftelkiste"] = {
1226206,
},
["Tüftelkiste: Teleportation"] = {
1226207,
},
["Tüftelkiste: Nitrobooster"] = {
1226208,
},
["Tüftelkiste: Magnetversetzung"] = {
1226209,
},
["Halbwegs sicherer Transporter: Neu-Avalon"] = {
1226213,
1226215,
},
["Verätzung"] = {
1226310,
},
["Verderbte Ranke reizen"] = {
1226350,
},
["Apfelfernrohr"] = {
1226396,
},
["Apfel greifen"] = {
1226402,
},
["Arsenal: Geistberührte Sammlung"] = {
1228332,
},
["Scharlachroter Köcher"] = {
1226689,
},
["Scharlachroter Munitionsbeutel"] = {
1226690,
},
["Gegenstand in Kiste legen"] = {
1226800,
},
["Fels auf dem Pelz"] = {
1226810,
},
["Teufelsberührte Blumen kombinieren"] = {
1227019,
},
["Dämonische Schemensicht"] = {
1227022,
},
["Kochbuch lesen"] = {
1227080,
},
["Kreuzzüglerknappsack"] = {
1227723,
},
["Blutrote Morgengespinsttasche"] = {
1227724,
},
["Wille des Berges"] = {
1228025,
},
["Triangulation"] = {
1228294,
},
["Climgefahr"] = {
1229305,
},
["Scharlachrotes Ross"] = {
1229308,
},
["Der Wille des Aschenbringers"] = {
1229340,
},
["Tüftelhandbuch lesen"] = {
1229402,
},
["Lagerzelt"] = {
1307230,
},
["Fraktionsbanner"] = {
1307239,
1307240,
},
["Lagerstuhl"] = {
1307229,
},
["Räucherkerze"] = {
1307251,
},
["Fischglas"] = {
1307245,
},
["Verbandtasche"] = {
1307244,
},
["Leitstein"] = {
1307254,
},
["Schleifstein"] = {
1307392,
},
["Manabrunnen"] = {
1307259,
},
["Prototypmagnet"] = {
1230583,
},
["Verzauberte Laute"] = {
1307234,
},
["Materialbot"] = {
1307266,
},
["Klinge wieder zusammensetzen"] = {
1230671,
},
["Lichtherz"] = {
1230942,
},
["Verworfenes Experiment"] = {
1231874,
},
["Sir Dornels Didgeridoo"] = {
1230944,
},
["Infusion der Seelen"] = {
1232103,
},
["Stiltz' Standarte"] = {
1230980,
},
["Zufällige Teleportation"] = {
1231024,
},
["Nitroboosterprototypen"] = {
1231091,
},
["Vogelpfeife"] = {
1231123,
},
["Waffe - Oberster Kreuzzügler"] = {
1231128,
},
["Zweihandwaffe - Oberster Arkanist"] = {
1231139,
},
["Waffe - Oberster Zauberer"] = {
1231164,
},
["Scharlachrotes Bollwerk"] = {
1231254,
},
["Verrotten"] = {
1231258,
1295744,
},
["En garde!"] = {
1231267,
},
["Avatar des Berges"] = {
1231289,
},
["Entflammt"] = {
1320925,
},
["Wilde Hingabe"] = {
1231382,
1235681,
},
["Lichtfaustschlaghagel"] = {
1231402,
},
["Umsturz"] = {
1231417,
},
["Purpurroter Kreuzzug"] = {
1235320,
},
["Königinnensturz"] = {
1232181,
},
["Gnade durch Feuer"] = {
1235351,
},
["Macht von Vis'era"] = {
1231502,
},
["Durst von Vis'era"] = {
1231507,
},
["Heiligschaden hinzufügen - Waffe 2"] = {
1231550,
},
["Dämonisches Dreschen"] = {
1231553,
1231554,
},
["Erheblicher verfärbter Heiltrank"] = {
1231578,
1231583,
},
["Stangenaxt der Bestie"] = {
1231586,
},
["Klinge erhitzen"] = {
1231588,
},
["Klinge abschrecken"] = {
1231589,
},
["Schicksalsstrang"] = {
1231604,
1232946,
},
["EXPERIMENT-8UMM!!!"] = {
1231605,
},
["Aufschließen"] = {
1277271,
},
["Einschläfernder Stoß"] = {
1231612,
},
["Tyrs Fall"] = {
1231620,
},
["Überreste der Roten"] = {
1231624,
},
["Trugbild, Rute der Illusionen"] = {
1231628,
},
["Verwirrung"] = {
1231656,
},
["Spitze der Opferung"] = {
1231681,
},
["Treue"] = {
1231698,
},
["Amboss"] = {
1263041,
1307175,
},
["Scharlachrote Bastion"] = {
1231904,
},
["Hand der wiedergeborenen Gerechtigkeit"] = {
1232044,
1232047,
},
["Einsicht kanalisieren"] = {
1232054,
1232077,
1232079,
1232176,
},
["Glücksdublone"] = {
1232057,
},
["Bewegungsgeschwindigkeit +3%"] = {
1232066,
},
["Angriffskraft - Tiergestalt (+756)"] = {
1232150,
},
["Zweihandwaffe verzaubern - Großinquisitor"] = {
1232172,
},
["Schicksalsfäden"] = {
1232193,
},
["Caladbrocken"] = {
1232312,
},
["Auslöser"] = {
1232996,
},
["Caladschneide"] = {
1232322,
},
["Seite hinzufügen"] = {
1232349,
1232351,
1232352,
1232353,
1232355,
1232356,
},
["Kelch reparieren"] = {
1232438,
},
["Stab der Lichtung"] = {
1232896,
},
["Seuche testen"] = {
1232989,
1232990,
},
["Expertise erhöht 2/Zaubertrefferchance 2"] = {
1234040,
1234805,
},
["Leogan"] = {
1234299,
},
["Scharlachroter Schadensbringer"] = {
1234326,
},
["Geflügelgenauigkeitszielfernrohr"] = {
1235011,
1237064,
},
["Ruhestein der Argentumdämmerung"] = {
1235126,
},
["Experiment-800M"] = {
1236813,
},
["Erz einlagern"] = {
1241821,
},
["Graben"] = {
1243356,
1292560,
},
["Vek'zol beschwören"] = {
1243960,
},
["Destilliertes Feuerwasser"] = {
1244421,
},
["Erheblicher Heiltrank"] = {
1244436,
},
["Leylinie entziehen"] = {
1244625,
},
["Geringer verfärbter Heiltrank"] = {
1244864,
},
["Verfärbter Heiltrank"] = {
1244865,
},
["Großer verfärbter Heiltrank"] = {
1244866,
},
["Überragender verfärbter Heiltrank"] = {
1244867,
},
["Schwaches Arkanelixier"] = {
1245244,
},
["Elixier der schwachen Gewalt"] = {
1245249,
},
["Bergbaufertigkeit"] = {
1245608,
},
["Kräuterkundefertigkeit"] = {
1245609,
},
["Kürschnerfertigkeit"] = {
1245610,
},
["Kräuter-Erdpackung"] = {
1246026,
},
["Kobolde jagen"] = {
1246031,
},
["Etikett lesen"] = {
1247168,
},
["Kiste befüllen"] = {
1247426,
1247427,
1247428,
1247429,
1247430,
1247431,
1247432,
1247433,
1247434,
1247435,
1247436,
1247437,
1247438,
1247439,
1247440,
1247441,
1247442,
1247443,
1247446,
1247447,
1247448,
1247449,
1247450,
1247451,
1247452,
1247453,
1247454,
1247455,
1247456,
1247457,
},
["Brief öffnen"] = {
1247526,
1269670,
1269671,
1269673,
1269675,
},
["Nahrhaftes Mahl"] = {
1248377,
1248378,
1248379,
1248380,
1248381,
1248382,
1248383,
1248384,
1248386,
1248387,
1248388,
1248389,
1248390,
1248391,
1248392,
1248393,
1248394,
1248395,
1248396,
1248397,
1248398,
1248399,
1248400,
1248401,
1248687,
1249500,
1249501,
1249502,
1249503,
1249504,
1249505,
1249506,
1249507,
1249508,
1249509,
1249510,
1249511,
1249512,
1249513,
1249514,
1249515,
1249516,
1249522,
1255415,
1294006,
1302066,
1319311,
},
["Armschiene - Schwache Intelligenz"] = {
1248458,
},
["Armschiene - Schwache Heilkraft"] = {
1248459,
},
["Armschiene - Geringe Beweglichkeit"] = {
1248460,
},
["Verwirbelter Netherzauberstab"] = {
1248461,
},
["Armschiene - Geringere Heilkraft"] = {
1248498,
},
["Armschiene - Große Beweglichkeit"] = {
1248500,
},
["Kleiner ewiger Zauberstab"] = {
1248505,
},
["Traumzweigzauberstab"] = {
1248509,
},
["Enchant 2H Weapon - Lesser Agility"] = {
1248510,
},
["Enchant 2H Weapon - Lesser Strength"] = {
1248511,
},
["Großer ewiger Zauberstab"] = {
1248515,
},
["Handschuhe - Hochentwickelte Kürschnerei"] = {
1248528,
},
["Armschiene - Überragende Beweglichkeit"] = {
1248599,
},
["Enchant 2H Weapon - Mighty Spell Power"] = {
1248607,
},
["Enchant 2H Weapon - Mighty Healing Power"] = {
1248636,
},
["Handschuhe - Überragende Stärke"] = {
1248640,
},
["Handschuhe - Natürliche Macht"] = {
1248645,
},
["Hervorragender Zauberstab"] = {
1248650,
},
["Armschiene - Überragende Intelligenz"] = {
1248661,
},
["Armschiene - Überragende Abwehr"] = {
1248665,
},
["Enchant 2H Weapon - Strength"] = {
1248668,
},
["Siegel zerstören"] = {
1248682,
},
["Schimmernder Stab"] = {
1248703,
},
["Seelenstab"] = {
1248739,
},
["Kugel der mystischen Einsicht"] = {
1248745,
},
["Kugel der Seelen"] = {
1248748,
},
["Mystischer Pilz"] = {
1248752,
},
["Grundsätze der Silbernen Hand"] = {
1248754,
},
["Ikone aus poliertem Treibholz"] = {
1248755,
},
["Waffe - Einsicht"] = {
1248757,
},
["Waffe - Erholung"] = {
1248760,
},
["Waffe - Offenbarung"] = {
1248805,
},
["Klauen des Zorns"] = {
1248974,
},
["Buchband der Anrufung"] = {
1249006,
},
["Totem des Schutzes der Ahnen"] = {
1249011,
1249015,
},
["Halskette - Stärke"] = {
1249019,
},
["Halskette - Zaubermacht"] = {
1249057,
},
["Halskette - Heilkraft"] = {
1249058,
},
["Halskette - Beweglichkeit"] = {
1249059,
},
["Halskette - Abwehr"] = {
1249060,
},
["Strahlender Stab"] = {
1249061,
},
["Traumstab"] = {
1249064,
},
["Echtsilbermedium"] = {
1249069,
},
["Gefäß der gewundenen Essenz"] = {
1249070,
},
["Brust - Absorption"] = {
1249071,
},
["Gefrorenes Herz des Berges"] = {
1249107,
},
["Unterirdische Macht"] = {
1249110,
},
["Geschmolzenes Herz des Berges"] = {
1249112,
},
["Glühender Zorn"] = {
1249113,
},
["Schlafendes Herz des Berges"] = {
1249114,
},
["Äonenkraft"] = {
1249118,
},
["Götze des Traums"] = {
1249128,
},
["Nahrhaftes Getränk"] = {
1249906,
1249914,
1249915,
1249916,
1249917,
1249918,
1249919,
1249920,
1249921,
1249922,
1249923,
1249924,
1249925,
},
["Ruhetee"] = {
1249957,
},
["Königlicher Tee"] = {
1249958,
},
["Wurzeltee"] = {
1249959,
},
["Triagetee"] = {
1249960,
},
["Sonniger Tee"] = {
1249961,
},
["Tee des Weisen"] = {
1249962,
},
["Giftiger Smoothie"] = {
1249963,
},
["Schleimiger Smoothie"] = {
1249964,
},
["Mrrggl Smrrthle"] = {
1249965,
},
["Verkalkter Smoothie"] = {
1249966,
},
["Scharfer Smoothie"] = {
1249967,
},
["Heftiger Smoothie"] = {
1249968,
},
["Peitschling beschwören"] = {
1250013,
1250014,
1250015,
1250016,
},
["Pikante Hirschfrikadelle"] = {
1250142,
},
["Erhabener Rollbraten"] = {
1250143,
},
["Fledermausragout"] = {
1250144,
},
["Pikanter Schildkröteneintopf"] = {
1250145,
},
["Pfefferflanke"] = {
1250146,
},
["Bärengeschnetzeltes"] = {
1250147,
},
["Dampfendes Hirschsteak"] = {
1250148,
},
["Flinkschlagsteak"] = {
1250149,
},
["Rippchen vom tobenden Raptor"] = {
1250150,
},
["Bärenbraten"] = {
1250151,
},
["Langsam gegarter prähistorischer Raptor"] = {
1250152,
},
["Raptorrouladen"] = {
1250153,
},
["Zweifach gewürzte Raptorscheibe"] = {
1250154,
},
["Riesiges Rührei"] = {
1250155,
},
["Schmackhafte Raptorenhappen"] = {
1250156,
},
["Frühstücksomelett"] = {
1250157,
},
["Muschellinguine"] = {
1250158,
},
["Enthüllender Trunk"] = {
1250775,
1250887,
},
["Trank der Raubtierinstinkte"] = {
1250776,
1250889,
},
["Elixier der Gerissenheit"] = {
1250777,
1250918,
},
["Elixier der Phalanx"] = {
1250778,
1250920,
},
["Schwaches Klerikerelixier"] = {
1250779,
1250922,
},
["Geringes Klerikerelixier"] = {
1250780,
1250924,
},
["Klerikerelixier"] = {
1250781,
1250925,
},
["Großes Klerikerelixier"] = {
1250782,
1250926,
},
["Elixier der Seelenstärke"] = {
1250783,
1250928,
},
["Elixier der großen Seelenstärke"] = {
1250784,
1250931,
},
["Elixier der bösartigen Regeneration"] = {
1250785,
1250932,
},
["Elixier der Eule"] = {
1250786,
1250940,
},
["Schwaches Magierblutelixier"] = {
1250788,
1250942,
},
["Geringes Magierblutelixier"] = {
1250789,
1250944,
},
["Großes Magierblutelixier"] = {
1250790,
1250948,
},
["Elixier der Naturmacht"] = {
1250792,
1250972,
},
["Elixier der schwachen Willenskraft"] = {
1250793,
1250974,
},
["Elixier der geringen Willenskraft"] = {
1250794,
1250976,
},
["Elixier der Willenskraft"] = {
1250795,
1250978,
},
["Elixier der großen Willenskraft"] = {
1250796,
1250979,
},
["Elixier des Wals"] = {
1250797,
1250981,
},
["Elixier der Stärke"] = {
1250798,
1250984,
},
["Elixier der Wildheit"] = {
1250799,
1250985,
},
["Elixier des Grizzlybären"] = {
1250800,
1250986,
},
["Elixier der geringen Intelligenz"] = {
1250801,
1250988,
},
["Elixier der Intelligenz"] = {
1250802,
1250989,
},
["Instabiles Paket"] = {
1251286,
},
["Geerdet"] = {
1251692,
},
["Schwacher Trank des Zauberschlags"] = {
1251729,
1251919,
},
["Geringer Trank des Zauberschlags"] = {
1251730,
1251922,
},
["Trank des Zauberschlags"] = {
1251731,
1251923,
},
["Großer Trank des Zauberschlags"] = {
1251732,
1251924,
},
["Überragender Trank des Zauberschlags"] = {
1251733,
1251931,
},
["Erheblicher Trank des Zauberschlags"] = {
1251734,
1251932,
},
["Schwacher Trank der Raserei"] = {
1251735,
1251933,
},
["Geringer Trank der Raserei"] = {
1251736,
1251935,
},
["Trank der Raserei"] = {
1251737,
1251936,
},
["Großer Trank der Raserei"] = {
1251738,
1251937,
},
["Überragender Trank der Raserei"] = {
1251739,
1251938,
},
["Erheblicher Trank der Raserei"] = {
1251740,
1251940,
},
["Schwacher Trank des Heilers"] = {
1251741,
1251942,
},
["Geringer Trank des Heilers"] = {
1251742,
1251944,
},
["Trank des Heilers"] = {
1251743,
1251945,
},
["Überragender Trank des Heilers"] = {
1251745,
1251947,
},
["Erheblicher Trank des Heilers"] = {
1251747,
1251948,
},
["Trank des giftigen Blutes"] = {
1251748,
},
["Trank des ätzenden Dunstes"] = {
1251749,
1252525,
},
["Trank des desorientierenden Dunstes"] = {
1251750,
1252544,
},
["Drachenfeuertrank"] = {
1251751,
1252554,
},
["Trank der Elementarbannung"] = {
1251752,
1252558,
},
["Trank des Wildtiertötens"] = {
1251753,
1252559,
},
["Edelsteinbesetzte Kupferstiefel"] = {
1252229,
},
["Seltsame Bronzestiefel"] = {
1252230,
},
["Leuchtende Kupferstiefel"] = {
1252231,
},
["Sterlingsilberstiefel"] = {
1252232,
},
["Sterlingsilbergamaschen"] = {
1252233,
},
["Sterlingsilberstulpen"] = {
1252234,
},
["Sterlingsilberschulterstücke"] = {
1252235,
},
["Sterlingsilberbrustplatte"] = {
1252236,
},
["Kettenhemd des Veteranen"] = {
1252237,
},
["Kettenhemd des Gardisten"] = {
1252238,
},
["Kettenhemd des Beschützers"] = {
1252239,
},
["Kettenhemd des Akolythen"] = {
1252240,
},
["Kettenhemd des Kreuzfahrers"] = {
1252241,
},
["Kettengamaschen des Veteranen"] = {
1252242,
},
["Kettengamaschen des Gardisten"] = {
1252243,
},
["Kettengamaschen des Beschützers"] = {
1252244,
},
["Kettengamaschen des Akolythen"] = {
1252245,
},
["Kettengamaschen des Kreuzfahrers"] = {
1252246,
},
["Kettenhelm des Veteranen"] = {
1252247,
},
["Kettenhelm des Gardisten"] = {
1252248,
},
["Kettenhelm des Beschützers"] = {
1252249,
},
["Kettenhelm des Akolythen"] = {
1252250,
},
["Kettenhelm des Kreuzfahrers"] = {
1252251,
},
["Stiefel des Veteranen"] = {
1252252,
},
["Stiefel des Gardisten"] = {
1252253,
},
["Stiefel des Beschützers"] = {
1252254,
},
["Stiefel des Akolythen"] = {
1252255,
},
["Stiefel des Kreuzfahrers"] = {
1252256,
},
["Handschuhe des Veteranen"] = {
1252257,
},
["Handschuhe des Gardisten"] = {
1252258,
},
["Handschuhe des Beschützers"] = {
1252259,
},
["Handschuhe des Akolythen"] = {
1252260,
},
["Handschuhe des Kreuzfahrers"] = {
1252261,
},
["Kettengürtel des Veteranen"] = {
1252262,
},
["Kettengürtel des Gardisten"] = {
1252263,
},
["Kettengürtel des Beschützers"] = {
1252264,
},
["Kettengürtel des Akolythen"] = {
1252265,
},
["Kettengürtel des Kreuzfahrers"] = {
1252266,
},
["Versilbertes Kettenhemd des Veteranen"] = {
1252267,
},
["Versilbertes Kettenhemd des Gardisten"] = {
1252268,
},
["Versilbertes Kettenhemd des Beschützers"] = {
1252269,
},
["Versilbertes Kettenhemd des Akolythen"] = {
1252270,
},
["Versilbertes Kettenhemd des Kreuzfahrers"] = {
1252271,
},
["Versilberte Kettengamaschen des Veteranen"] = {
1252272,
},
["Versilberte Kettengamaschen des Gardisten"] = {
1252273,
},
["Versilberte Kettengamaschen des Beschützers"] = {
1252274,
},
["Versilberte Kettengamaschen des Akolythen"] = {
1252275,
},
["Versilberte Kettengamaschen des Kreuzfahrers"] = {
1252276,
},
["Versilberter Kettenhelm des Veteranen"] = {
1252277,
},
["Versilberter Kettenhelm des Gardisten"] = {
1252278,
},
["Versilberter Kettenhelm des Beschützers"] = {
1252279,
},
["Versilberter Kettenhelm des Akolythen"] = {
1252280,
},
["Versilberter Kettenhelm des Kreuzfahrers"] = {
1252281,
},
["Hartgoldkürass"] = {
1252282,
},
["Hartgoldstiefel"] = {
1252283,
},
["Hartgoldarmschienen"] = {
1252284,
},
["Hartgoldgamaschen"] = {
1252285,
},
["Hartgoldkappe"] = {
1252286,
},
["Hartgoldstulpen"] = {
1252287,
},
["Hartgoldschulterstücke"] = {
1252288,
},
["Glänzende Mithrilbrustplatte"] = {
1252289,
},
["Glänzende Mithrilschulterstücke"] = {
1252290,
},
["Glänzende Mithrilstiefel"] = {
1252291,
},
["Glänzender Mithrilhelm"] = {
1252292,
},
["Glänzende Mithrilhose"] = {
1252293,
},
["Glänzende Mithrilstulpen"] = {
1252294,
},
["Stiefel des Offiziers"] = {
1252295,
},
["Stiefel der Schildwache"] = {
1252296,
},
["Stiefel der Wacht"] = {
1252297,
},
["Stiefel des Präfekten"] = {
1252298,
},
["Stiefel des Rechtsprechers"] = {
1252299,
},
["Handschuhe des Offiziers"] = {
1252300,
},
["Handschuhe der Schildwache"] = {
1252301,
},
["Handschuhe der Wacht"] = {
1252302,
},
["Handschuhe des Präfekten"] = {
1252303,
},
["Handschuhe des Rechtsprechers"] = {
1252304,
},
["Gürtel des Offiziers"] = {
1252305,
},
["Gürtel der Schildwache"] = {
1252306,
},
["Gürtel der Wacht"] = {
1252307,
},
["Gürtel des Präfekten"] = {
1252308,
},
["Gürtel des Rechtsprechers"] = {
1252309,
},
["Sabatons des Offiziers"] = {
1252310,
},
["Sabatons der Schildwache"] = {
1252311,
},
["Sabatons der Wacht"] = {
1252312,
},
["Sabatons des Präfekten"] = {
1252313,
},
["Sabatons des Rechtsprechers"] = {
1252314,
},
["Stulpen des Offiziers"] = {
1252315,
},
["Stulpen der Schildwache"] = {
1252316,
},
["Stulpen der Wacht"] = {
1252317,
},
["Stulpen des Präfekten"] = {
1252318,
},
["Stulpen des Rechtsprechers"] = {
1252319,
},
["Taillenschutz des Offiziers"] = {
1252320,
},
["Taillenschutz der Schildwache"] = {
1252321,
},
["Taillenschutz der Wacht"] = {
1252322,
},
["Taillenschutz des Präfekten"] = {
1252323,
},
["Taillenschutz des Rechtsprechers"] = {
1252324,
},
["Schulterstücke des Offiziers"] = {
1252325,
},
["Schulterstücke der Schildwache"] = {
1252326,
},
["Schulterstücke der Wacht"] = {
1252327,
},
["Schulterstücke des Präfekten"] = {
1252328,
},
["Schulterstücke des Rechtsprechers"] = {
1252329,
},
["Handgelenksschützer des Offiziers"] = {
1252330,
},
["Handgelenksschützer der Schildwache"] = {
1252331,
},
["Handgelenksschützer der Wacht"] = {
1252332,
},
["Handgelenksschützer des Präfekten"] = {
1252333,
},
["Handgelenksschützer des Rechtsprechers"] = {
1252334,
},
["Gesegnete Plattenschulterstücke"] = {
1252335,
},
["Gesegnete Plattenstiefel"] = {
1252336,
},
["Gesegnete Plattenstulpen"] = {
1252337,
},
["Imperiale Plattenstulpen"] = {
1252338,
},
["Gesegnete Plattenarmschienen"] = {
1252339,
},
["Gesegnete Plattengamaschen"] = {
1252340,
},
["Gesegneter Plattengürtel"] = {
1252341,
},
["Gesegneter Plattenhelm"] = {
1252342,
},
["Gesegnete Plattenrüstung"] = {
1252343,
},
["Angereicherte Thoriumbrustplatte"] = {
1252344,
},
["Angereicherte Thoriumgamaschen"] = {
1252345,
},
["Angereicherter Thoriumhelm"] = {
1252346,
},
["Beinplatten des Feldherrn"] = {
1252347,
},
["Bruchfester Helm"] = {
1252348,
},
["Märtyrerbeinplatten"] = {
1252349,
},
["Erretterbrustplatte"] = {
1252350,
},
["Messingschlagring"] = {
1252351,
},
["Bronzenes Dory"] = {
1252352,
},
["Eisenfäuste"] = {
1252353,
},
["Stahlspeer"] = {
1252354,
},
["Eiserner Morgenstern"] = {
1252355,
},
["Mithrilkurzschwert"] = {
1252356,
},
["Mithrilkriegshammer"] = {
1252357,
},
["Mithrilklauen"] = {
1252358,
},
["Mithrilclaymore"] = {
1252359,
},
["Mithrilstilett"] = {
1252360,
},
["Geladene Mithrilstreitaxt"] = {
1252361,
},
["Thoriumgroßstreitkolben"] = {
1252362,
},
["Thoriumcestus"] = {
1252363,
},
["Thoriumstangenaxt"] = {
1252364,
},
["Grober Dolch"] = {
1252365,
},
["Sturmschnitzer"] = {
1252366,
},
["Baghnakh"] = {
1252367,
},
["Gleve des Legioniten"] = {
1252368,
},
["Pikantes Schalkflosse Supreme"] = {
1252566,
1252576,
},
["Kopfkratzerköder platzieren"] = {
1253108,
},
["Rüstung +16, Angriffskraft +4"] = {
1254740,
},
["Rüstung +16, Zaubermacht +2"] = {
1254742,
},
["Rüstung +24, Ausdauer +3"] = {
1254747,
},
["Kraftvolles schweres Rüstungsset"] = {
1254748,
1255095,
},
["Mystisches schweres Rüstungsset"] = {
1254750,
1255096,
},
["Rüstung +32, Ausdauer +4"] = {
1254766,
},
["Mystisches dickes Rüstungsset"] = {
1254767,
1255074,
},
["Kraftvolles dickes Rüstungsset"] = {
1254768,
1255073,
},
["Mystisches unverwüstliches Rüstungsset"] = {
1254770,
1254966,
},
["Rüstung +40, Ausdauer +5"] = {
1254771,
},
["Kraftvolles unverwüstliches Rüstungsset"] = {
1254772,
1254965,
},
["Makellose Skorpidgamaschen"] = {
1254967,
},
["Schwarzer Drachenschuppenhelm"] = {
1254968,
},
["Blauer Drachenschuppenhelm"] = {
1254969,
},
["Rote Drachenschuppengamaschen"] = {
1254970,
},
["Geladene Skorpidstiefel"] = {
1254971,
},
["Weiche Skorpidsabatons"] = {
1254972,
},
["Geladene Skorpidgamaschen"] = {
1254973,
},
["Weiche Skorpidweste"] = {
1254974,
},
["Geladene Skorpidweste"] = {
1254975,
},
["Weicher Skorpidhelm"] = {
1254976,
},
["Geladene Skorpidstulpen"] = {
1254977,
},
["Weicher Skorpidgürtel"] = {
1254978,
},
["Schwere Skorpidstiefel"] = {
1254979,
},
["Geladene Skorpidarmschienen"] = {
1254980,
},
["Geschmeidige Skorpidschultern"] = {
1254981,
},
["Panzergürtel des Heilers"] = {
1254982,
},
["Panzergürtel des Scharmützlers"] = {
1254983,
},
["Panzergürtel des Himmelsrufers"] = {
1254984,
},
["Panzergürtel des Pirschers"] = {
1254985,
},
["Panzerstulpen des Heilers"] = {
1254986,
},
["Panzerstulpen des Scharmützlers"] = {
1254987,
},
["Panzerstulpen des Himmelsrufers"] = {
1254988,
},
["Panzerstulpen des Pirschers"] = {
1254989,
},
["Geladene Skorpidschultern"] = {
1254990,
},
["Weiche Skorpidarmschienen"] = {
1254991,
},
["Geladener Skorpidhelm"] = {
1254992,
},
["Weiche Skorpidgamaschen"] = {
1254993,
},
["Panzersabatons des Heilers"] = {
1254994,
},
["Panzersabatons des Scharmützlers"] = {
1254995,
},
["Panzersabatons des Himmelsrufers"] = {
1254996,
},
["Panzersabatons des Pirschers"] = {
1254997,
},
["Geladener Skorpidgürtel"] = {
1254998,
},
["Weiche Skorpidstiefel"] = {
1254999,
},
["Panzerarmschienen des Heilers"] = {
1255000,
},
["Panzerarmschienen des Scharmützlers"] = {
1255001,
},
["Panzerarmschienen des Himmelsrufers"] = {
1255002,
},
["Panzerarmschienen des Pirschers"] = {
1255003,
},
["Panzerschultern des Heilers"] = {
1255004,
},
["Panzerschultern des Scharmützlers"] = {
1255005,
},
["Panzerschultern des Himmelsrufers"] = {
1255006,
},
["Panzerschultern des Pirschers"] = {
1255007,
},
["Panzerstiefel des Heilers"] = {
1255008,
},
["Panzerstiefel des Scharmützlers"] = {
1255009,
},
["Panzerstiefel des Himmelsrufers"] = {
1255010,
},
["Panzerstiefel des Pirschers"] = {
1255011,
},
["Eisenfedergamaschen"] = {
1255012,
},
["Kriegsbärenhelm"] = {
1255013,
},
["Tunika der Holzschlundfeste"] = {
1255014,
},
["Dämmerrüstung"] = {
1255015,
},
["Lebendige Krone"] = {
1255016,
},
["Blauer Wildlederhut"] = {
1255017,
},
["Kunstvoll gefertigte Lederhose"] = {
1255018,
},
["Blaue Wildlederarmschienen"] = {
1255019,
},
["Kunstvoll gefertigte Lederschulterklappen"] = {
1255020,
},
["Blauer Wildledergürtel"] = {
1255021,
},
["Kunstvoll gefertigte Lederarmschienen"] = {
1255022,
},
["Tückische Lederschulterstücke"] = {
1255023,
},
["Blaue Wildlederrüstung"] = {
1255024,
},
["Kunstvoll gefertigte Lederkrone"] = {
1255025,
},
["Blaue Wildlederschultern"] = {
1255026,
},
["Kunstvoll gefertigte Lederstulpen"] = {
1255027,
},
["Tückische Lederstiefel"] = {
1255028,
},
["Blaue Wildlederhose"] = {
1255029,
},
["Kunstvoll gefertigte Lederrüstung"] = {
1255030,
},
["Ledertaillenschutz des Heilers"] = {
1255031,
},
["Ledertaillenschutz des Himmelsrufers"] = {
1255032,
},
["Ledertaillenschutz des Aufsehers"] = {
1255033,
},
["Ledertaillenschutz des Schleichers"] = {
1255034,
},
["Ledertaillenschutz des Streuners"] = {
1255035,
},
["Lederstulpen des Heilers"] = {
1255036,
},
["Lederstulpen des Himmelsrufers"] = {
1255037,
},
["Lederstulpen des Aufsehers"] = {
1255038,
},
["Lederstulpen des Schleichers"] = {
1255039,
},
["Lederstulpen des Streuners"] = {
1255040,
},
["Blaue Wildlederhandschuhe"] = {
1255041,
},
["Kunstvoll gefertigte Lederstiefel"] = {
1255042,
},
["Lederstiefel des Heilers"] = {
1255043,
},
["Lederstiefel des Himmelsrufers"] = {
1255044,
},
["Lederstiefel des Aufsehers"] = {
1255045,
},
["Lederstiefel des Schleichers"] = {
1255046,
},
["Lederstiefel des Streuners"] = {
1255047,
},
["Blaue Wildlederschuhe"] = {
1255048,
},
["Kunstvoll gefertigter Ledergürtel"] = {
1255049,
},
["Lederarmschienen des Heilers"] = {
1255050,
},
["Lederarmschienen des Himmelsrufers"] = {
1255051,
},
["Lederarmschienen des Aufsehers"] = {
1255052,
},
["Lederarmschienen des Schleichers"] = {
1255053,
},
["Lederarmschienen des Streuners"] = {
1255054,
},
["Lederschultern des Heilers"] = {
1255055,
},
["Lederschultern des Himmelsrufers"] = {
1255056,
},
["Lederschultern des Wächters"] = {
1255057,
},
["Lederschultern des Lauerers"] = {
1255058,
},
["Lederschultern des Pirschers"] = {
1255059,
},
["Lederschuhe des Heilers"] = {
1255060,
},
["Lederschuhe des Himmelsrufers"] = {
1255061,
},
["Lederschuhe des Aufsehers"] = {
1255062,
},
["Lederschuhe des Schleichers"] = {
1255063,
},
["Lederschuhe des Streuners"] = {
1255064,
},
["Lederhandschuhe des Heilers"] = {
1255065,
},
["Lederhandschuhe des Himmelsrufers"] = {
1255066,
},
["Lederhandschuhe des Scharmützlers"] = {
1255067,
},
["Lederhandschuhe des Aufsehers"] = {
1255068,
},
["Lederhandschuhe des Pirschers"] = {
1255069,
},
["Lederhandschuhe des Schleichers"] = {
1255070,
},
["Lederhandschuhe des Streuners"] = {
1255071,
},
["Ledergürtel des Heilers"] = {
1255075,
},
["Ledergürtel des Himmelsrufers"] = {
1255076,
},
["Ledergürtel des Scharmützlers"] = {
1255077,
},
["Ledergürtel des Aufsehers"] = {
1255078,
},
["Ledergürtel des Pirschers"] = {
1255079,
},
["Ledergürtel des Schleichers"] = {
1255080,
},
["Ledergürtel des Streuners"] = {
1255081,
},
["Ledergamaschen der Weisheit"] = {
1255082,
},
["Lederkilt des Sturmreiters"] = {
1255083,
},
["Totemikerledergamaschen"] = {
1255084,
},
["Lederkilt des Verteidigers"] = {
1255085,
},
["Lederbeinschützer des Fallenstellers"] = {
1255086,
},
["Lederbeinschützer des Grubenkämpfers"] = {
1255087,
},
["Lederhelm der Weisheit"] = {
1255088,
},
["Lederhelm des Sturmreiters"] = {
1255089,
},
["Totemikerlederhelm"] = {
1255090,
},
["Lederhelm des Verteidigers"] = {
1255091,
},
["Lederhelm des Fallenstellers"] = {
1255092,
},
["Lederhelm des Grubenkämpfers"] = {
1255093,
},
["Ledertunika der Weisheit"] = {
1255097,
},
["Ledertunika des Sturmreiters"] = {
1255098,
},
["Totemikerledertunika"] = {
1255099,
},
["Ledertunika des Verteidigers"] = {
1255100,
},
["Ledertunika des Fallenstellers"] = {
1255101,
},
["Ledertunika des Grubenkämpfers"] = {
1255102,
},
["Lederstiefel des Hügelwächters"] = {
1255103,
},
["Lederkapuze der Weisheit"] = {
1255104,
},
["Lederkapuze des Sturmreiters"] = {
1255105,
},
["Totemikerlederkapuze"] = {
1255106,
},
["Lederkapuze des Verteidigers"] = {
1255107,
},
["Lederkapuze des Fallenstellers"] = {
1255108,
},
["Lederkapuze des Grubenkämpfers"] = {
1255109,
},
["Lederhose der Weisheit"] = {
1255110,
},
["Lederhose des Sturmreiters"] = {
1255111,
},
["Totemikerlederhose"] = {
1255112,
},
["Lederhose des Verteidigers"] = {
1255113,
},
["Lederhose des Fallenstellers"] = {
1255114,
},
["Lederhose des Grubenkämpfers"] = {
1255115,
},
["Lederstiefel der Weisheit"] = {
1255116,
},
["Lederstiefel des Sturmreiters"] = {
1255117,
},
["Totemikerlederstiefel"] = {
1255118,
},
["Lederstiefel des Verteidigers"] = {
1255119,
},
["Lederstiefel des Fallenstellers"] = {
1255120,
},
["Lederstiefel des Grubenkämpfers"] = {
1255121,
},
["Kraftvolles mittleres Rüstungsset"] = {
1255123,
},
["Mystisches mittleres Rüstungsset"] = {
1255124,
},
["Lederhandschuhe der Weisheit"] = {
1255125,
},
["Lederhandschuhe des Sturmreiters"] = {
1255126,
},
["Totemikerlederhandschuhe"] = {
1255127,
},
["Lederhandschuhe des Verteidigers"] = {
1255128,
},
["Lederhandschuhe des Fallenstellers"] = {
1255129,
},
["Lederhandschuhe des Grubenkämpfers"] = {
1255130,
},
["Lederrüstung der Weisheit"] = {
1255131,
},
["Lederrüstung des Sturmreiters"] = {
1255132,
},
["Totemikerlederrüstung"] = {
1255133,
},
["Lederrüstung des Verteidigers"] = {
1255134,
},
["Lederrüstung des Fallenstellers"] = {
1255135,
},
["Lederrüstung des Grubenkämpfers"] = {
1255136,
},
["Ledergürtel der Weisheit"] = {
1255137,
},
["Ledergürtel des Sturmreiters"] = {
1255138,
},
["Totemikerledergürtel"] = {
1255139,
},
["Ledergürtel des Verteidigers"] = {
1255140,
},
["Ledergürtel des Fallenstellers"] = {
1255141,
},
["Ledergürtel des Grubenkämpfers"] = {
1255142,
},
["Mondscheinstiefel"] = {
1255143,
},
["Murlocschuppenschuhe"] = {
1255144,
},
["Dunkle Lederstiefel"] = {
1255145,
},
["Schwarzwelpenpantoffeln"] = {
1255146,
},
["Reinigender Eintopf"] = {
1255241,
},
["Ohrenreizer"] = {
1255924,
},
["Kalte Hitze"] = {
1255935,
},
["Morphologische Miniaturmimikryenkabulierung"] = {
1255936,
},
["Wimdy rufen"] = {
1256151,
},
["Flatterfliege zerklatschen"] = {
1257010,
},
["Leinenreagenzientasche"] = {
1257013,
},
["Wollreagenzientasche"] = {
1257017,
},
["Schärpe des Novizenarkanisten"] = {
1257368,
},
["Schärpe des inbrünstigen Novizen"] = {
1257369,
},
["Makellose Stiefel"] = {
1257370,
},
["Seidenstiefel"] = {
1257371,
},
["Flammenstiefel"] = {
1257372,
},
["Schattenstiefel"] = {
1257373,
},
["Perlenstiefel"] = {
1257374,
},
["Glänzende Stiefel"] = {
1257375,
},
["Filigrane makellose Robe"] = {
1257376,
},
["Filigrane Seidenrobe"] = {
1257377,
},
["Filigrane Flammenrobe"] = {
1257378,
},
["Filigrane Schattenrobe"] = {
1257379,
},
["Filigrane Perlenrobe"] = {
1257380,
},
["Filigrane glänzende Robe"] = {
1257381,
},
["Makellose Handschuhe"] = {
1257382,
},
["Seidenhandschuhe"] = {
1257383,
},
["Flammenhandschuhe"] = {
1257384,
},
["Schattenhandschuhe"] = {
1257385,
},
["Perlenhandschuhe"] = {
1257386,
},
["Glänzende Handschuhe"] = {
1257387,
},
["Makellose Schärpe"] = {
1257388,
},
["Seidenschärpe"] = {
1257389,
},
["Flammenschärpe"] = {
1257390,
},
["Schattenschärpe"] = {
1257391,
},
["Perlenschärpe"] = {
1257392,
},
["Glänzende Schärpe"] = {
1257393,
},
["Filigrane makellose Gamaschen"] = {
1257394,
},
["Filigrane Seidengamaschen"] = {
1257395,
},
["Filigrane Flammengamaschen"] = {
1257396,
},
["Filigrane Schattengamaschen"] = {
1257397,
},
["Filigrane Perlengamaschen"] = {
1257398,
},
["Filigrane glänzende Gamaschen"] = {
1257399,
},
["Makelloser Reif"] = {
1257400,
},
["Seidenreif"] = {
1257401,
},
["Flammenreif"] = {
1257402,
},
["Schattenreif"] = {
1257403,
},
["Perlenreif"] = {
1257404,
},
["Glänzender Reif"] = {
1257405,
},
["Makellose Robe"] = {
1257406,
},
["Seidenrobe"] = {
1257407,
},
["Flammenrobe"] = {
1257408,
},
["Schattenrobe"] = {
1257409,
},
["Perlenrobe"] = {
1257410,
},
["Glänzende Robe"] = {
1257411,
},
["Seidenreagenzientasche"] = {
1257412,
},
["Filigraner makelloser Reif"] = {
1257413,
},
["Filigraner Seidenreif"] = {
1257414,
},
["Filigraner Flammenreif"] = {
1257415,
},
["Filigraner Schattenreif"] = {
1257416,
},
["Filigraner Perlenreif"] = {
1257417,
},
["Filigraner glänzender Reif"] = {
1257418,
},
["Makellose Gamaschen"] = {
1257419,
},
["Seidengamaschen"] = {
1257420,
},
["Flammengamaschen"] = {
1257421,
},
["Schattengamaschen"] = {
1257422,
},
["Perlengamaschen"] = {
1257423,
},
["Glänzende Gamaschen"] = {
1257424,
},
["Gamaschen der Irdenen"] = {
1257425,
},
["Vergoldete Pantoffeln"] = {
1257426,
},
["Schäumende Pantoffeln"] = {
1257427,
},
["Feurige Pantoffeln"] = {
1257428,
},
["Schwarze Pantoffeln"] = {
1257429,
},
["Goldene Pantoffeln"] = {
1257430,
},
["Strahlende Pantoffeln"] = {
1257431,
},
["Irdene Seidenpantoffeln"] = {
1257432,
},
["Irdene Seidenkapuze"] = {
1257433,
},
["Irdene Seidenhandschuhe"] = {
1257434,
},
["Irdene Seidenmanschetten"] = {
1257435,
},
["Vergoldete Handwickel"] = {
1257436,
},
["Schäumende Handwickel"] = {
1257437,
},
["Feurige Handwickel"] = {
1257438,
},
["Schwarze Handwickel"] = {
1257439,
},
["Goldene Handwickel"] = {
1257440,
},
["Strahlende Handwickel"] = {
1257441,
},
["Irdene Seidenschulterstücke"] = {
1257442,
},
["Magiestoffreagenzientasche"] = {
1257443,
},
["Vergoldete Kordel"] = {
1257444,
},
["Schäumende Kordel"] = {
1257445,
},
["Feurige Kordel"] = {
1257446,
},
["Schwarze Kordel"] = {
1257447,
},
["Goldene Kordel"] = {
1257448,
},
["Strahlende Kordel"] = {
1257449,
},
["Nethergeldschulterstücke"] = {
1257450,
},
["Netherschaumschulterstücke"] = {
1257451,
},
["Netherflammenschulterstücke"] = {
1257452,
},
["Netherperlenschulterstücke"] = {
1257453,
},
["Netherglanzschulterstücke"] = {
1257454,
},
["Netherlichtschulterstücke"] = {
1257455,
},
["Nethergeldmanschetten"] = {
1257456,
},
["Netherschaummanschetten"] = {
1257457,
},
["Netherflammenmanschetten"] = {
1257458,
},
["Netherperlenmanschetten"] = {
1257459,
},
["Netherglanzmanschetten"] = {
1257460,
},
["Netherlichtmanschetten"] = {
1257461,
},
["Geisterzwirnkordel"] = {
1257462,
},
["Irdene Stoffhandschuhe"] = {
1257463,
},
["Irdene Stoffkordel"] = {
1257464,
},
["Runenstoffreagenzientasche"] = {
1257465,
},
["Vergoldeter Hüftgürtel"] = {
1257466,
},
["Schäumender Hüftgürtel"] = {
1257467,
},
["Feuriger Hüftgürtel"] = {
1257468,
},
["Schwarzer Hüftgürtel"] = {
1257469,
},
["Goldener Hüftgürtel"] = {
1257470,
},
["Strahlender Hüftgürtel"] = {
1257471,
},
["Irdene Stoffstiefel"] = {
1257472,
},
["Vergoldete Handschuhe"] = {
1257473,
},
["Schäumende Handschuhe"] = {
1257474,
},
["Feurige Handschuhe"] = {
1257475,
},
["Schwarze Handschuhe"] = {
1257476,
},
["Goldene Handschuhe"] = {
1257477,
},
["Vergoldete Sandalen"] = {
1257479,
},
["Schäumende Sandalen"] = {
1257480,
},
["Feurige Sandalen"] = {
1257481,
},
["Schwarze Sandalen"] = {
1257482,
},
["Goldene Sandalen"] = {
1257483,
},
["Strahlende Sandalen"] = {
1257484,
},
["Irdener Stoffmantel"] = {
1257485,
},
["Irdene Stoffweste"] = {
1257486,
},
["Runenstoffmanschetten"] = {
1257487,
},
["Irdene Stoffgamaschen"] = {
1257488,
},
["Geisterzwirnmantel"] = {
1257489,
},
["Geisterzwirnstiefel"] = {
1257490,
},
["Irdene Stoffmanschetten"] = {
1257491,
},
["Mondstoffreagenzientasche"] = {
1257492,
},
["Geisterzwirnkapuze"] = {
1257493,
},
["Irdene Stoffkrone"] = {
1257494,
},
["Bodenlose Reagenzientasche"] = {
1257495,
},
["Wasserprobe nehmen"] = {
1258773,
},
["Totenbeschwörung"] = {
1258812,
1302108,
},
["Sprengstoff platzieren"] = {
1258822,
},
["Infusion des Windes"] = {
1259231,
},
["Wirksames Gegengift"] = {
1259326,
1259341,
},
["Einfache Schlammpackung"] = {
1259330,
},
["Schlaue Schlammpackung"] = {
1259332,
1259343,
},
["Überragende Schlammpackung"] = {
1259333,
1259344,
},
["Starke Schlammpackung"] = {
1259334,
1259345,
},
["Wollabschnürbinde"] = {
1259335,
},
["Lederabschnürbinde"] = {
1259336,
1259348,
},
["Chirurgische Abschnürbinde"] = {
1259337,
1259349,
},
["Draenethyststab erschaffen"] = {
1259904,
},
["Fluch bannen"] = {
1260031,
},
["Khan wiederbeleben"] = {
1261692,
},
["Felsgarten"] = {
1262975,
1307386,
},
["Krümels Festmahl"] = {
1262978,
1307257,
},
["Gewächshaus"] = {
1262980,
1307248,
},
["Werkbank des Fallenstellers"] = {
1262982,
1307397,
},
["Angelständer"] = {
1262990,
1307247,
},
["Studierzimmer für Gifte"] = {
1262996,
},
["Angelhütte"] = {
1262998,
1307246,
},
["Labor des Seuchenarztes"] = {
1263001,
1307265,
},
["Gärbehälter"] = {
1263005,
1307242,
},
["Gerbrahmen"] = {
1263031,
1307395,
},
["Spinnrad"] = {
1263032,
1307393,
},
["Reparaturbot"] = {
1263034,
1307385,
},
["Arkaner Wiederverwerter"] = {
1263056,
1307223,
},
["Eisenofen"] = {
1263067,
1307226,
},
["Saatenkreuzer"] = {
1263070,
1307387,
},
["Geschmolzene Gießerei"] = {
1263071,
1307264,
},
["Meisterschmiede"] = {
1263073,
1307261,
},
["Alchemielaboratorium"] = {
1263078,
},
["Nähmaschine"] = {
1263079,
1307391,
},
["Webstuhl"] = {
1263080,
1307255,
},
["Arkane Schmiede"] = {
1263082,
1307176,
},
["Werkbank des Anarchisten"] = {
1263083,
1307174,
},
["Fehlgeschlagenes Ritual bannen"] = {
1263770,
},
["Barriere bannen"] = {
1264887,
},
["Angelhutköder"] = {
1265220,
},
["Tiefseewatstiefel"] = {
1265304,
},
["Uralte Kraft"] = {
1318159,
},
["Waldemar löschen"] = {
1265776,
},
["Strauß erschaffen"] = {
1265886,
},
["Tagebuchseite wiederherstellen"] = {
1266339,
},
["SAF-T-Griffe"] = {
1266893,
},
["SAF-T-Dynamit"] = {
1266905,
1269155,
},
["SAF-T-Kupferbombe"] = {
1266906,
1269161,
},
["EZ-Thro-Wickel"] = {
1266907,
},
["EZ-Thro-Kupferbombe XL"] = {
1266908,
1269192,
},
["Rutschfeste SAF-T-Polsterung"] = {
1266909,
},
["SAF-T-Bronzebombe"] = {
1266910,
1269216,
},
["Riesiges SAF-T-Dynamit"] = {
1266911,
1269264,
},
["SAF-T-Glocke"] = {
1266912,
},
["Sicherheitsschafe"] = {
1266913,
1269265,
},
["Feuerfeste EZ-Thro-Lunte"] = {
1266914,
},
["EZ-Thro-Bronzemörser"] = {
1266915,
1269268,
},
["EZ-Thro-Granate"] = {
1266916,
1269270,
},
["SAF-T-Hülle"] = {
1266917,
},
["SAF-T-Bombe"] = {
1266918,
1269272,
},
["Notfallfeldumhang"] = {
1266919,
},
["Kompakter Kleintiertransportkorb"] = {
1266920,
1318024,
},
["EZ-Thro Tru-Trigger"] = {
1266921,
},
["Tru-Trigger Frag Bomb"] = {
1266922,
1269278,
},
["SAF-T-Einwegfallschirm"] = {
1266923,
},
["Gnomisches Armeemesser"] = {
1266924,
},
["Plünderang"] = {
1266925,
1271485,
},
["SAF-T-Röhre"] = {
1266926,
},
["Schlaues SAF-T-Dynamit"] = {
1266927,
1269282,
},
["EZ-Thro-Gehäuse"] = {
1266928,
},
["EZ-Thro-Thoriumgranate"] = {
1266929,
1269330,
},
["EZ-Thro-Dunkelbombe"] = {
1266930,
1269334,
},
["EZ-Thro-Manabombe"] = {
1266931,
1269337,
},
["EZ-Thro-Feldtransporter: Gadgetzan"] = {
1266932,
},
["SAF-T-Notzerfetzer: Everlook"] = {
1266933,
},
["EZ- und SAF-Feldtransporter: Hyjalgipfel"] = {
1266934,
},
["Ultrasichere wiederaufladbare Batterie"] = {
1266935,
1270940,
},
["Dimensionstransporter: Hyjalgipfel"] = {
1266936,
},
["Gnomischer Geflügelisierer"] = {
1266937,
},
["Ultraleichter Goblingleiter"] = {
1266938,
},
["Gnomische Wettermaschine"] = {
1266939,
},
["Tarner 52"] = {
1266940,
},
["SAF-T-Nitrobooster"] = {
1266941,
},
["Magnetischer EZ-Thro-Versetzer"] = {
1266942,
},
["SAF-T-Teleporter"] = {
1266943,
},
["Dimensionstransporter: Hyjal"] = {
1269339,
},
["Ketharas' Hyjaleintopf"] = {
1269354,
},
["Federkiel lagern"] = {
1269577,
1269580,
},
["Lieferbeleg fälschen"] = {
1269600,
},
["Gerissener Gestaltwandler"] = {
1270470,
},
["Flammengeladen"] = {
1270478,
},
["Dickeres Fell"] = {
1270490,
},
["Totemaffinität"] = {
1270492,
},
["Tierkekse"] = {
1270632,
},
["Himmelswallsoufflé"] = {
1270633,
},
["Zangenhappen"] = {
1270635,
},
["Geflügelisierer"] = {
1270941,
},
["(DNT) Linken' Boots of Iron"] = {
1289404,
},
["Luftgleiten"] = {
1271049,
},
["Vuldren zähmen"] = {
1271103,
},
["Tarnfeld"] = {
1271266,
},
["Handwerksverfügung fälschen"] = {
1271421,
},
["Verfügung des Gesellen fälschen"] = {
1271422,
},
["Verfügung des Experten fälschen"] = {
1271423,
},
["Herzhafter Eintopf"] = {
1273312,
},
["Grünes Skelettpferd"] = {
1277329,
},
["Dunkles Skelettpferd"] = {
1277330,
},
["Purpurnes Skelettpferd"] = {
1277336,
},
["Vergraben"] = {
1277874,
},
["Schutz entfernen"] = {
1279523,
},
["Kriecher zähmen"] = {
1280003,
},
["Windschreiter zähmen"] = {
1280046,
},
["Fuchsfangnetz"] = {
1280481,
},
["Musikalischen Böenspringer beschwören"] = {
1281641,
},
["Sengende Wunde"] = {
1282482,
},
["Lohenwindstoß"] = {
1282503,
},
["Ladung platzieren"] = {
1282576,
},
["Truhe aufschließen"] = {
1282662,
},
["Fleisch servieren"] = {
1282775,
},
["Reinigungsritual"] = {
1282953,
},
["Twilight-Knecht gefangen nehmen"] = {
1283133,
},
["Köder auslegen"] = {
1283137,
},
["Lagerfeuer des Gesellen"] = {
1283400,
1307252,
},
["Über-Diablo beschwören"] = {
1283932,
},
["Gebräu sprenkeln"] = {
1284035,
1284701,
},
["Mod Speed 05"] = {
1284734,
},
["Schneller Himmelswindschreiter"] = {
1286011,
},
["Schneller majestätischer Windschreiter"] = {
1286021,
},
["Schneller stürmischer Windschreiter"] = {
1286022,
},
["Himmelswindschreiter"] = {
1286024,
},
["Majestätischer Windschreiter"] = {
1286025,
},
["Stürmischer Windschreiter"] = {
1286026,
},
["Schneewolfwelpen beschwören"] = {
1286629,
},
["Aufstellvorrichtung für Zentaurenbanner"] = {
1286792,
},
["Hufförmiges Pedal"] = {
1286796,
1286814,
},
["Zentaurenbanner aufstellen"] = {
1286800,
},
["Wasser von den heißen Quellen sammeln"] = {
1286953,
},
["Verzauberte Samen verstreuen"] = {
1287099,
},
["Kerze platzieren"] = {
1287321,
},
["Heiliges Hirschpaket platzieren"] = {
1287327,
},
["Gestohlene Kraft"] = {
1287561,
1318002,
},
["Affentheater"] = {
1287571,
},
["Autorität"] = {
1287704,
1317999,
1318000,
1318001,
},
["Auge der Bestie"] = {
1287840,
},
["Bastion der Tyrannei"] = {
1287842,
},
["Leuchtfeuer des Mondlichts"] = {
1287963,
},
["Orcischer Handwerkswegweiser"] = {
1288237,
},
["Zwergischer Handwerkswegweiser"] = {
1288261,
},
["Schild hinzufügen"] = {
1288298,
},
["Formular unterzeichnen"] = {
1288322,
},
["Zertifizierung erhalten"] = {
1289195,
1289196,
1289197,
1289198,
1289199,
1289200,
},
["Holzbündel befiedern"] = {
1289210,
},
["Behelfsmäßiger Stechspeer"] = {
1289248,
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
["Abschriftenset der Forscherliga"] = {
1289422,
},
["Weitschreiterruf"] = {
1289490,
},
["Gabe des Galoppierens"] = {
1289654,
},
["Machtentzug"] = {
1289714,
},
["Bleichhauer klatschen"] = {
1289718,
},
["Pylon reparieren und aufladen"] = {
1289727,
},
["Geisterhafte Klinge"] = {
1289866,
},
["Abkömmling von By'zaali beschwören"] = {
1290131,
},
["Bandagen anlegen"] = {
1290242,
},
["Eiserne Ration der Darkspear-Inseln"] = {
1290859,
},
["Feldration der Darkspear-Inseln"] = {
1290860,
},
["Angereicherte Ration der Darkspear-Inseln"] = {
1290861,
},
["Verringerte Abklingzeit für 'Machtverschiebung'"] = {
1291059,
},
["Erhöhte Wut: 'Wutanfall'"] = {
1291060,
},
["Verlängerte Dauer: 'Insektenschwarm'"] = {
1291061,
},
["Verringerte Abklingzeit für 'Rasche Heilung'"] = {
1291075,
1306488,
},
["Verringerte Kosten für 'Welle der Heilung'"] = {
1291076,
},
["Verlängerte Dauer: 'Flammenschock'"] = {
1291077,
},
["'Blitzschlag' kann 'Waffe des Mahlstroms' aktivieren"] = {
1291078,
},
["Verringerte Abklingzeit für 'Schnelles Richturteil'"] = {
1291083,
},
["Erhöhter Schaden: 'Richturteil'"] = {
1291086,
},
["Manakostenreduzierung für 'Heiliges Licht'"] = {
1291089,
},
["Sigmoidschaden"] = {
1291097,
},
["Schwächen analysieren"] = {
1291101,
},
["Stabilisiert"] = {
1291105,
},
["Expertenlagerfeuer"] = {
1291341,
1307237,
},
["Gegenstand wiederverwerten"] = {
1293242,
},
["Toxin sammeln"] = {
1291549,
},
["Sengen"] = {
1291568,
},
["Feuerrülps"] = {
1291686,
},
["Toxisches Sporidium"] = {
1291698,
},
["-25% Bewegungsgeschwindigkeit"] = {
1291748,
},
["Schwimmgeschwindigkeit 33%"] = {
1291749,
},
["Befreien"] = {
1291758,
},
["Skums Eimer"] = {
1291782,
},
["Schneiden"] = {
1291896,
},
["Goldgepanzert"] = {
1291906,
},
["Improved Smelting 01"] = {
1291915,
},
["Verbesserter Taschendiebstahl und Ablenken 01"] = {
1291987,
},
["Weichgeklopft"] = {
1292008,
},
["Stab von Westfall"] = {
1292011,
},
["Beutel mit aschigen Hexenmeisterknochen"] = {
1292052,
},
["Lord von Burg Shadowfang"] = {
1292121,
},
["Schleimiger Kiefernzapfen"] = {
1292139,
},
["Stealth Detection 05"] = {
1292149,
},
["Safe Fall 05"] = {
1292150,
},
["Düsternishülle"] = {
1292160,
},
["Resist Silence 04"] = {
1292222,
},
["Worgenbann"] = {
1292252,
},
["Resist Disorient 07"] = {
1292268,
},
["Fisch zubereiten"] = {
1292332,
},
["Gipfelwächter"] = {
1292497,
},
["Ahnenschutz"] = {
1292532,
},
["Dauer der Mechanik verringern - Verlangsamung/Bewegungseinschränkung 10"] = {
1292546,
},
["Resist Fear 04"] = {
1292574,
},
["Nachtschleicher"] = {
1292575,
},
["Lockpicking 04"] = {
1292581,
},
["Schuldeneintreiben"] = {
1292594,
},
["Herz durchstechen"] = {
1292647,
},
["Resist Sleep 05"] = {
1292652,
},
["Stachelpanzerschale"] = {
1292670,
},
["Verfluchtes Murlocauge"] = {
1292674,
},
["Increase Threat All 01"] = {
1292683,
},
["Increase Threat All 02"] = {
1292684,
},
["Spell Damage Reduction 05"] = {
1292692,
},
["Erinnerung des Nebels"] = {
1292804,
},
["Beinkleider des Hainhüters"] = {
1292920,
},
["Handschutz des Hainhüters"] = {
1292921,
},
["Schulterpolster des Hainhüters"] = {
1292923,
},
["Stampfer des Hainhüters"] = {
1292924,
},
["Kilt des Hainhüters"] = {
1292925,
},
["Fäustlinge des Hainhüters"] = {
1292926,
},
["Mantelung des Hainhüters"] = {
1292927,
},
["Sandalen des Hainhüters"] = {
1292928,
},
["Beinschützer des Hainhüters"] = {
1292929,
},
["Handschützer des Hainhüters"] = {
1292930,
},
["Schulterstücke des Hainhüters"] = {
1292931,
},
["Stiefel des Hainhüters"] = {
1292932,
},
["Gamaschen des Hainhüters"] = {
1292933,
},
["Stulpen des Hainhüters"] = {
1292934,
},
["Schiftung des Hainhüters"] = {
1292935,
},
["Treter des Hainhüters"] = {
1292936,
},
["Beinschützer des Wildpirschers"] = {
1292937,
},
["Stulpen des Wildpirschers"] = {
1292938,
},
["Schiftung des Wildpirschers"] = {
1292939,
},
["Schienbeinschützer des Wildpirschers"] = {
1292940,
},
["Manaflammenhose"] = {
1292941,
},
["Manaflammenhandschuhe"] = {
1292942,
},
["Manaflammenmantelung"] = {
1292943,
},
["Manaflammenstiefel"] = {
1292944,
},
["Gamaschen der Gerechtigkeit"] = {
1292945,
},
["Stulpen der Gerechtigkeit"] = {
1292946,
},
["Schiftung der Gerechtigkeit"] = {
1292947,
},
["Schienbeinschützer der Gerechtigkeit"] = {
1292948,
},
["Beinplatten der Gerechtigkeit"] = {
1292949,
},
["Handschuhe der Gerechtigkeit"] = {
1292950,
},
["Schulterklappen der Gerechtigkeit"] = {
1292951,
},
["Treter der Gerechtigkeit"] = {
1292952,
},
["Beinschützer der Gerechtigkeit"] = {
1292953,
},
["Handschützer der Gerechtigkeit"] = {
1292954,
},
["Schulterstücke der Gerechtigkeit"] = {
1292955,
},
["Sabatons der Gerechtigkeit"] = {
1292956,
},
["Hose der Überzeugung"] = {
1292957,
},
["Handschuhe der Überzeugung"] = {
1292958,
},
["Mantelung der Überzeugung"] = {
1292959,
},
["Treter der Überzeugung"] = {
1292960,
},
["Gamaschen der Überzeugung"] = {
1292961,
},
["Handschützer der Überzeugung"] = {
1292962,
},
["Schulterstücke des Glaubens"] = {
1292963,
},
["Stiefel der Überzeugung"] = {
1292964,
},
["Grimmstichhose"] = {
1292965,
},
["Grimmstichhandschuhe"] = {
1292966,
},
["Grimmstichschiftung"] = {
1292967,
},
["Grimmstichstiefel"] = {
1292968,
},
["Geistrufergamaschen"] = {
1292969,
},
["Geistruferhandschutz"] = {
1292970,
},
["Geistruferschiftung"] = {
1292971,
},
["Geistrufertreter"] = {
1292972,
},
["Geistruferhose"] = {
1292973,
},
["Geistruferstulpen"] = {
1292974,
},
["Geistruferschulterklappen"] = {
1292975,
},
["Geistruferbeinschützer"] = {
1292976,
},
["Dämonenherzgamaschen"] = {
1292977,
},
["Dämonenherzhandschuhe"] = {
1292978,
},
["Dämonenherzschiftung"] = {
1292979,
},
["Dämonenherzstiefel"] = {
1292980,
},
["Beinplatten des Ruhms"] = {
1292981,
},
["Stulpen des Ruhms"] = {
1292982,
},
["Schultern des Ruhms"] = {
1292983,
},
["Schienbeinschützer des Ruhms"] = {
1292984,
},
["Beinschützer des Ruhms"] = {
1292985,
},
["Handschützer des Ruhms"] = {
1292986,
},
["Schulterstücke des Ruhms"] = {
1292987,
},
["Sabatons des Ruhms"] = {
1292988,
},
["Weisheit des Erzmagisters"] = {
1292997,
},
["Petroleumpfütze"] = {
1293003,
},
["Stealth 05"] = {
1293068,
},
["Verstohlenheit 10"] = {
1293069,
},
["9-60 Batteriepack"] = {
1293085,
1293088,
},
["Dornenstachel"] = {
1293183,
},
["Agamaggans Umklammerung"] = {
1293199,
},
["Grimmiger Fetisch"] = {
1293306,
},
["Köder für Ghansurok"] = {
1293329,
},
["Thorncurse - Add Nature Dam - Weap 02"] = {
1293331,
},
["Standhaftigkeit des Wächters"] = {
1293342,
},
["Herz läutern"] = {
1293359,
},
["Folter"] = {
1293433,
},
["Harte Hand"] = {
1293482,
},
["Grastöter"] = {
1293518,
1293568,
},
["Scharlachrote Vergeltung"] = {
1293539,
},
["Verbesserte Wiederbelebung"] = {
1293540,
},
["Chance auf Zauberunterbrechung für 'Blitzheilung' verringert"] = {
1293542,
},
["Erhöhte Krit-Chance für 'Lichtblitz'"] = {
1293544,
},
["Fläschchen der natürlichen Genauigkeit"] = {
1293559,
1293740,
1293743,
},
["Fläschchen der natürlichen Aggression"] = {
1293560,
1293741,
},
["Fläschchen der natürlichen Präzision"] = {
1293561,
1293742,
},
["Fläschchen der natürlichen Schnelligkeit"] = {
1293562,
},
["Rundschild des Schmerzschreiters"] = {
1293701,
},
["Zaubertrenner"] = {
1293714,
},
["Schweinefäuste"] = {
1293783,
},
["Heilige Spaltung"] = {
1293787,
},
["Baumrinden-Läuterungselixier"] = {
1293800,
},
["Erwachende Samenkapsel"] = {
1293805,
},
["Wächtersiegel der Wildheit"] = {
1293806,
},
["Wächtersiegel der Brillanz"] = {
1293807,
},
["Wächtersiegel der Vorsicht"] = {
1293808,
},
["Wächtersiegel der Genesung"] = {
1293809,
},
["Reduce Mechanic Duration - Snare/Root 07"] = {
1293819,
},
["Spielzeugsoldat"] = {
1293820,
},
["Flinkfederpfeil"] = {
1293849,
},
["Flinkschlagschuss"] = {
1293850,
},
["Pendel der Verdammnis"] = {
1293881,
},
["Teufelsenergien konsumieren"] = {
1293986,
},
["Süßtatzenmarmelade"] = {
1294014,
},
["Energetisieren"] = {
1294025,
},
["Handschuhe - Lotusklaue"] = {
1294054,
},
["Weißer Obsidian"] = {
1294055,
},
["Verteidiger der Baumrindenfurbolgs"] = {
1294063,
1318514,
},
["Felswächter"] = {
1294064,
},
["Aspekte des Verdammnis"] = {
1294234,
},
["Abwehren"] = {
1294243,
},
["Zentaurenhufwärmer"] = {
1294289,
},
["Farrakivollstreckung"] = {
1294339,
},
["Zorn von Sul'thraze"] = {
1294430,
},
["Verbrenner"] = {
1294530,
},
["Thekas letzter Atemzug"] = {
1294617,
},
["Die Wüstenrose"] = {
1294646,
},
["Proc Selbstenergetisieren 88"] = {
1294668,
},
["Increased Hit Chance - Ranged - 01"] = {
1294769,
},
["Reduce Dispel Type Duration - Poison 10"] = {
1294777,
},
["Resist Charm 05"] = {
1294786,
},
["Verstärkt"] = {
1294877,
1294909,
1294911,
1294913,
},
["Gestreifter Dämmersäbler"] = {
1294897,
},
["Schreckensfrostsäbel"] = {
1294939,
},
["Schlangenfluch"] = {
1295039,
},
["Schlund von Min'loth"] = {
1295064,
},
["Herz der Urzeit"] = {
1295233,
},
["Durchnässte Stiefel"] = {
1295267,
},
["Pfadbahnerprototyp"] = {
1295270,
},
["Lieferbot von Everlook"] = {
1295271,
},
["Piepser des Fallschirmpriesters"] = {
1295272,
1318317,
},
["Kampfgedächtnis"] = {
1295298,
},
["Ockerfarbenes Skelettschlachtross"] = {
1295387,
},
["Schutzkerze"] = {
1295608,
},
["Sumpfgas der Flusslande"] = {
1295639,
},
["Umbrabrauner Windschreiter"] = {
1295678,
},
["Schneller umbrabrauner Windschreiter"] = {
1295683,
},
["Tessas Tonikum"] = {
1295688,
},
["Geringe Flamme erfüllen"] = {
1295720,
},
["Felsbrocken von Bolder'ok"] = {
1295736,
},
["Wildes Huhn beschwören"] = {
1295738,
},
["Salziger Meeresfrüchteeintopf"] = {
1295805,
},
["Stinknormaler Bleichhauer"] = {
1295834,
},
["[DNT] Test Item Internal Only"] = {
1295904,
},
["Rattenfamiliar"] = {
1296202,
},
["Frostmesser erfüllen"] = {
1296225,
},
["Kühne Ausbildung"] = {
1296317,
1296347,
1296348,
1296349,
1296350,
1296351,
1296353,
1296354,
},
["Lichbann"] = {
1296564,
},
["Unwiderstehlicher Geruch"] = {
1296664,
},
["Fehlflamme"] = {
1296730,
},
["Auge des Einflusses"] = {
1297085,
},
["Fuchsschwanzschutz"] = {
1297109,
},
["Handschuhe des Giftspeiers"] = {
1297120,
},
["Kordel des Giftspeiers"] = {
1297121,
},
["Fußpolster des Giftspeiers"] = {
1297122,
},
["Handschuhe des Schwarmpflegers"] = {
1297123,
},
["Kordel des Schwarmpflegers"] = {
1297124,
},
["Fußpolster des Schwarmpflegers"] = {
1297125,
},
["Gallblasenklauen"] = {
1297126,
},
["Gallblasengurt"] = {
1297127,
},
["Gallblasenstiefel"] = {
1297128,
},
["Klauen des Schwarmschlägers"] = {
1297129,
},
["Gurt des Schwarmschlägers"] = {
1297130,
},
["Stiefel des Schwarmschlägers"] = {
1297131,
},
["Schuppendarmklammerer"] = {
1297132,
},
["Schuppendarmgürtel"] = {
1297133,
},
["Schuppendarmtreter"] = {
1297134,
},
["Klammerer des Brutwächters"] = {
1297135,
},
["Gürtel des Brutwächters"] = {
1297136,
},
["Treter des Brutwächters"] = {
1297137,
},
["Handschutz des Schreckensschlitzers"] = {
1297138,
},
["Unterstützung des Schreckensschlitzers"] = {
1297139,
},
["Stampfer des Schreckensschlitzers"] = {
1297140,
},
["Handschutz des Gelegefürsten"] = {
1297141,
},
["Unterstützung des Gelegefürsten"] = {
1297142,
},
["Stampfer des Gelegefürsten"] = {
1297143,
},
["Umgeschmiedeter Speer"] = {
1297357,
},
["Rituelle Reinigung"] = {
1297370,
},
["Dornenranken"] = {
1297378,
},
["Increased Fist Weapons 01"] = {
1297442,
},
["Getränk des Außenagenten"] = {
1297448,
},
["Resist Charm 06"] = {
1297455,
},
["Erregbaren Schleim beschwören"] = {
1297608,
},
["Wiederverwertete Energie"] = {
1297671,
},
["Uniform des Syndikats"] = {
1297705,
},
["Propellersturm"] = {
1297762,
},
["Magische Aufmerksamkeit"] = {
1297774,
},
["Borstenzapfen"] = {
1297910,
},
["Steingestaltschultern"] = {
1298230,
},
["Fuchsfellbüschel wedeln"] = {
1298392,
},
["Eisklingenaxt"] = {
1298413,
},
["Trinkflasche auffüllen"] = {
1298445,
},
["Weißer Kodo"] = {
1298450,
},
["Schwarzes Skelettpferd"] = {
1298496,
},
["Essenz wiederherstellen"] = {
1298497,
},
["Kriegsklinge von Darrowehr"] = {
1298500,
},
["Decrease Threat All 01"] = {
1298501,
},
["Sämtliche Bedrohung verringern 02"] = {
1298502,
},
["Sämtliche Bedrohung verringern 04"] = {
1298505,
},
["Bedienstetenglöckchen der Barovs"] = {
1298508,
},
["Buch der Toten"] = {
1298517,
},
["Verfeinertes Gebräu sprenkeln"] = {
1298546,
},
["Explosiver Runensplitter"] = {
1298707,
},
["Diabolos"] = {
1312745,
},
["Gut gespielt!"] = {
1299095,
},
["Bitteres Würmchen beschwören"] = {
1299341,
},
["Dämonenbann"] = {
1299440,
},
["Ramsteins Blitzbolzen"] = {
1299443,
},
["Leichenfresser"] = {
1299869,
},
["Geistruferkilt"] = {
1299914,
},
["Geistruferhandschuhe"] = {
1299915,
},
["Geistrufermantelung"] = {
1299916,
},
["Geistruferstiefel"] = {
1299917,
},
["Schlaf widerstehen 03"] = {
1300001,
},
["Gefrierbrand"] = {
1300128,
},
["Ende der Weisheit"] = {
1300141,
},
["Keulen"] = {
1300209,
},
["Bewacht"] = {
1300364,
},
["Mondschatten"] = {
1300435,
},
["Sicheres Fallen 08"] = {
1300663,
},
["Klingenstahl"] = {
1300680,
},
["Jürgens ein Zeichen senden"] = {
1300739,
1300740,
},
["Seele befreien"] = {
1300744,
},
["Herz des Berges"] = {
1300752,
},
["Umzauberte Sphäre"] = {
1300754,
},
["Blutung widerstehen 10"] = {
1300755,
},
["Entfachen"] = {
1300781,
},
["Gemetzel"] = {
1300783,
},
["Anmut der Sieben"] = {
1300890,
},
["Bezauberung widerstehen 10"] = {
1300925,
},
["Furcht widerstehen 08"] = {
1301126,
},
["Increased Hit Chance - Ranged - 03"] = {
1301127,
},
["Transformativer Kokon"] = {
1301167,
1316049,
},
["Ewigwährender Schimmerwein von Silbermond"] = {
1301195,
},
["Wolkenblaues himmelsgeschmiedetes Kettenhemd"] = {
1301421,
},
["Wolkenblauer himmelsgeschmiedeter Handgelenksschutz"] = {
1301422,
},
["Wolkenblaue himmelsgeschmiedete Stulpen"] = {
1301423,
},
["Wolkenblaue himmelsgeschmiedete Kette"] = {
1301424,
},
["Wolkenblaue himmelsgeschmiedete Beinschützer"] = {
1301425,
1301426,
},
["Wolkenblauer böengewobener Harnisch"] = {
1301427,
},
["Wolkenblaue böengewobene Armschienen"] = {
1301428,
},
["Wolkenblaue böengewobene Handschuhe"] = {
1301429,
},
["Wolkenblauer böengewobener Gürtel"] = {
1301430,
},
["Wolkenblaue böengewobene Beinkleider"] = {
1301431,
},
["Wolkenblaue böengewobene Stiefel"] = {
1301432,
},
["Wolkenblaues windgewickeltes Wams"] = {
1301433,
},
["Wolkenblaue windgewickelte Armschützer"] = {
1301434,
},
["Wolkenblaue windgewickelte Fäustlinge"] = {
1301435,
},
["Wolkenblaues windgewickeltes Band"] = {
1301436,
},
["Wolkenblaue windgewickelte Hosen"] = {
1301437,
},
["Wolkenblaue windgewickelte Fußlappen"] = {
1301438,
},
["Wolkenblaue sturmgenähte Weste"] = {
1301439,
},
["Wolkenblaue sturmgenähte Manschetten"] = {
1301440,
},
["Wolkenblaue sturmgenähte Handwickel"] = {
1301441,
},
["Wolkenblaue sturmgenähte Kordel"] = {
1301442,
},
["Wolkenblaue sturmgenähte Gamaschen"] = {
1301443,
},
["Wolkenblaue sturmgenähte Schuhe"] = {
1301444,
},
["Azurblaues himmelsgeschmiedetes Kettenhemd"] = {
1301445,
},
["Azurblauer himmelsgeschmiedeter Handgelenksschutz"] = {
1301446,
},
["Azurblaue himmelsgeschmiedete Stulpen"] = {
1301447,
},
["Azurblaue himmelsgeschmiedete Kette"] = {
1301448,
},
["Azurblaue himmelsgeschmiedete Beinschützer"] = {
1301449,
1301450,
},
["Azurblauer böengewobener Harnisch"] = {
1301451,
},
["Azurblaue böengewobene Armschienen"] = {
1301452,
},
["Azurblaue böengewobene Handschuhe"] = {
1301453,
},
["Azurblauer böengewobener Gürtel"] = {
1301454,
},
["Azurblaue böengewobene Beinkleider"] = {
1301455,
},
["Azurblaue böengewobene Stiefel"] = {
1301456,
},
["Azurblaues windgewickeltes Wams"] = {
1301457,
},
["Azurblaue windgewickelte Armschützer"] = {
1301458,
},
["Azurblaue windgewickelte Fäustlinge"] = {
1301459,
},
["Azurblaues windgewickeltes Band"] = {
1301460,
},
["Azurblaue windgewickelte Hosen"] = {
1301461,
},
["Azurblaue windgewickelte Fußlappen"] = {
1301462,
},
["Azurblaue sturmgenähte Weste"] = {
1301463,
},
["Azurblaue sturmgenähte Manschetten"] = {
1301464,
},
["Azurblaue sturmgenähte Handwickel"] = {
1301465,
},
["Azurblaue sturmgenähte Kordel"] = {
1301466,
},
["Azurblaue sturmgenähte Gamaschen"] = {
1301468,
},
["Azurblaue sturmgenähte Schuhe"] = {
1301469,
},
["Wolkenblauer himmelsgeschmiedeter Helm"] = {
1301526,
},
["Wolkenblaue himmelsgeschmiedete Schulterstücke"] = {
1301527,
},
["Wolkenblaue böengewobene Kapuze"] = {
1301528,
},
["Wolkenblaue böengewobene Schiftung"] = {
1301529,
},
["Wolkenblaue windgewickelte Bedeckung"] = {
1301530,
},
["Wolkenblaues windgewickeltes Tuch"] = {
1301531,
},
["Wolkenblaue sturmgenähte Gugel"] = {
1301532,
},
["Wolkenblaue sturmgenähte Schulterklappen"] = {
1301533,
},
["Azurblauer himmelsgeschmiedeter Helm"] = {
1301534,
},
["Azurblaue himmelsgeschmiedete Schulterstücke"] = {
1301535,
},
["Azurblaue böengewobene Kapuze"] = {
1301536,
},
["Azurblaue böengewobene Schiftung"] = {
1301537,
},
["Azurblaue windgewickelte Bedeckung"] = {
1301538,
},
["Azurblaues windgewickeltes Tuch"] = {
1301539,
},
["Azurblaue sturmgenähte Gugel"] = {
1301540,
},
["Azurblaue sturmgenähte Schulterklappen"] = {
1301541,
},
["Flammenwandler"] = {
1301625,
},
["Lastkodo"] = {
1301636,
},
["Überschreibender Signalwirker für Erntearbeiter"] = {
1301683,
},
["Briarwood-Rohr"] = {
1301707,
1318326,
1318327,
},
["Torhauslieferung platziert"] = {
1301784,
},
["Trägt glimmendes Räucherwerk"] = {
1301818,
},
["Die Flammen tragen"] = {
1302112,
},
["Überschreibender Singalwirker für Erntearbeiter"] = {
1302161,
},
["Wellenschnitzler"] = {
1302166,
},
["Dämonische Energie"] = {
1302190,
},
["Schneidenstulpen"] = {
1302193,
},
["Präriewolfwelpen beschwören"] = {
1302196,
},
["Gedankenzapfen"] = {
1302205,
},
["Schlagen erfüllen"] = {
1302217,
},
["Unheilsflamme erfüllen"] = {
1302219,
},
["Funken erfüllen"] = {
1302227,
},
["Add Arcane Dam - Weap 02"] = {
1302248,
},
["Wachsam"] = {
1302264,
},
["Steinzertrümmerer"] = {
1302279,
},
["Frost erfüllen"] = {
1302283,
},
["Eismesser erfüllen"] = {
1302284,
},
["Froschfamiliar"] = {
1302285,
},
["Elementar zurechtweisen"] = {
1302301,
},
["Katzenfamiliar"] = {
1302303,
},
["Flamme erfüllen"] = {
1302304,
},
["Unheilsfrost erfüllen"] = {
1302305,
},
["Präzision erfüllen"] = {
1302306,
1302310,
},
["Beschleunigung erfüllen"] = {
1302307,
},
["Manaklinge erfüllen"] = {
1302308,
},
["Großer Kryoschlag"] = {
1302309,
},
["Große Flamme erfüllen"] = {
1302311,
},
["Großen Frost erfüllen"] = {
1302312,
},
["Geist schneiden"] = {
1302341,
},
["Xorothianisches Feuer"] = {
1302343,
},
["Heckenschneider"] = {
1302344,
},
["Verbesserter Taschendiebstahl und Ablenken 02"] = {
1302345,
},
["Furcht widerstehen 10"] = {
1302346,
},
["Manakanalisierung"] = {
1302348,
},
["Treanttöter"] = {
1302354,
},
["Magnetisieren"] = {
1302356,
},
["Verbotene Magie"] = {
1302359,
},
["Eidolonschutz"] = {
1302362,
},
["Erhöhter Schaden gegen Untote 01"] = {
1302545,
},
["Raue kupferne Kettenstiefel"] = {
1302598,
},
["Leichte Lederreagenzientasche"] = {
1302604,
},
["Spektralbärenjunges beschwören"] = {
1302650,
},
["Spektralbär"] = {
1302661,
},
["Illusionsspiegel"] = {
1302833,
},
["Mystikblütensamen"] = {
1302874,
1317283,
},
["Wüstenläuferproviant"] = {
1302968,
},
["Fliederfarbener Kodo"] = {
1303075,
},
["Karawanenkodo"] = {
1303215,
},
["Ritualbrand"] = {
1303304,
},
["Banner von Ironforge platzieren"] = {
1303317,
},
["Erfahren"] = {
1303457,
},
["Weihrauch verteilen"] = {
1303509,
1310133,
},
["Räucherwerk herstellen"] = {
1303520,
1310132,
},
["Scharlachrotes Banner"] = {
1303543,
},
["Ruhestein werfen"] = {
1303869,
},
["Gnomischer Müll"] = {
1303853,
},
["Grabmalstaub verstreuen"] = {
1305116,
},
["Schlüssel zum Königreich"] = {
1305400,
},
["Zauberfoliant des uralten Grundsteins"] = {
1305405,
},
["Betrug"] = {
1305416,
},
["Splitter der Schuppe"] = {
1305424,
},
["Ruf der Matrone"] = {
1305732,
},
["Hainwandler"] = {
1306076,
},
["Ensemble: Freizeitkleidung des erfahrenen Abenteurers"] = {
1306128,
},
["Mondgewoben"] = {
1306158,
},
["Zeichen des Reisenden"] = {
1306267,
},
["Widerstand gegen Verlangsamung/Bewegungsunfähigkeit 15"] = {
1306362,
},
["Amulett von Mathystra wiederherstellen"] = {
1306410,
},
["Amulett von Mathystra"] = {
1306411,
},
["Erhöhter Heiliger Schildblockwert"] = {
1306433,
},
["Kritische Trefferchance: 'Geringe Welle der Heilung'"] = {
1306448,
},
["Abklingzeitabschluss von 'Zerfleischen' durch 'Aufschlitzen'"] = {
1306483,
},
["Fackel des Lichts"] = {
1306520,
},
["Standhafter Buchband"] = {
1306521,
},
["Buchband der Infusion"] = {
1306522,
},
["Totem der Dringlichkeit"] = {
1306523,
},
["Götze der Schnelligkeit"] = {
1306524,
},
["Götze der Bärenzwillinge"] = {
1306525,
},
["Holderwildkordel"] = {
1306526,
},
["Halsband des Gesetzlosen"] = {
1306527,
},
["Holderwildhosen"] = {
1306528,
},
["Ewigkeitsschulterstücke"] = {
1306529,
},
["Gelassene Handgelenksschützer"] = {
1306530,
},
["Trauernde Handschützer"] = {
1306531,
},
["Wildlederrüstungsset"] = {
1306532,
1306907,
},
["Eisenholzklinge"] = {
1306533,
},
["Axt des Waldverteidigers"] = {
1306534,
},
["Grünhammer"] = {
1306535,
},
["Immergrüner Schild"] = {
1306536,
},
["Ausgelaugte Thoriumsabatons"] = {
1306537,
},
["Schwere Thoriumstulpen"] = {
1306538,
},
["Azerothiumbeinplatten"] = {
1306539,
},
["Roben der schwelenden Verwüstung"] = {
1306540,
},
["Manaerfüllte Kordel"] = {
1306541,
},
["Reifverkrustete Stiefel"] = {
1306542,
},
["Teufelscape"] = {
1306543,
},
["Umhang von Erde und Himmel"] = {
1306544,
},
["Teufelsblutseelenbeutel"] = {
1306545,
},
["SAF-T-Ultrapräzisionsfernrohr"] = {
1306546,
1307050,
},
["Hyper-Scharfschützengewehr Mk XVII Deluxe"] = {
1306547,
},
["Dauer der Banneffektart verringern - Krankheit 15"] = {
1306607,
},
["Fäulnisspalter"] = {
1306622,
},
["Schnee aufsammeln"] = {
1306628,
},
["Gefallener Hainläufer"] = {
1306632,
},
["Effizienz - Mana 01"] = {
1306650,
},
["Sporenblüte"] = {
1306672,
},
["Bollwerk der verlorenen Jahreszeiten"] = {
1306676,
},
["Furcht widerstehen 05"] = {
1306680,
},
["Erhöhte Schildhandtrefferchance 2"] = {
1306681,
},
["Nachsinnen"] = {
1306682,
},
["Großhelm des Kolosses"] = {
1306686,
1306687,
},
["Anweisungen"] = {
1306693,
1306695,
},
["Lebendiges Granit"] = {
1306699,
},
["Phiole platzieren"] = {
1306700,
},
["Anhänger des Himmelswächters"] = {
1306759,
},
["Sturmschuss"] = {
1306765,
},
["Buchband der wilden Lüfte"] = {
1306786,
},
["Kritische Trefferchance modifizieren bei Zielgesundheit 06%"] = {
1306900,
},
["Fangzahn der Verlorenen"] = {
1306905,
},
["Frostschreiter"] = {
1306908,
},
["Yjn'raathma, Schwert der stillen Winde"] = {
1306933,
},
["Auge des alten Finsterlauerers"] = {
1307014,
},
["Alchimielaboratorium"] = {
1307172,
},
["Schleife der nachklingenden Echos"] = {
1307199,
1318328,
},
["Totem des Unterholzes"] = {
1307208,
},
["Seelenriss"] = {
1307315,
},
["Phantomsprechermaske"] = {
1307334,
},
["Toxinstudie"] = {
1307396,
},
["Götze des Wildnishofes"] = {
1307400,
},
["Goazstein"] = {
1307423,
1308528,
},
["Dornrankenwurzel"] = {
1307508,
},
["Lodernder Stern"] = {
1307509,
},
["Wille des Wurzelbinders"] = {
1307519,
},
["Himmelsdonner"] = {
1307696,
},
["Kriegsplatte der Bürde"] = {
1307760,
},
["Borke der Schuppe"] = {
1307792,
},
["Licht im Dunkeln"] = {
1307940,
},
["Verbesserter Taschendiebstahl und Ablenken 03"] = {
1307943,
},
["Nachtsäblergamaschen"] = {
1308020,
},
["Waldpirscher"] = {
1308022,
},
["Abendblüte"] = {
1308023,
},
["Saat der Ewigkeit"] = {
1308118,
},
["Prisma der Dualität"] = {
1308128,
},
["Launisches Hüfttuch"] = {
1308178,
},
["Gerätschaftengurt"] = {
1308179,
},
["Klapperkordel"] = {
1308180,
},
["Zackenriemen"] = {
1308182,
},
["Lockere Schutzbrille"] = {
1308183,
},
["Verbogene Schutzbrille"] = {
1308184,
},
["Klemmknopfschutzbrille"] = {
1308185,
},
["Verbeulte Schutzbrille"] = {
1308186,
},
["Fleisch einer heimtückischen Moderklaue"] = {
1308246,
},
["Geschenk des Cenarius"] = {
1308250,
},
["Schattenwindeichhörnchen beschwören"] = {
1308283,
},
["Schneeläufer"] = {
1308351,
1308352,
},
["Foliant von Dalaran herstellen"] = {
1308377,
},
["Teilung"] = {
1308463,
},
["Bittere Kälte"] = {
1308511,
1308516,
},
["Führung von Ursoc"] = {
1308520,
},
["Weisheit von Ursol"] = {
1308531,
},
["Schulterstücke der zertrümmerten Gipfel"] = {
1308764,
},
["Talusverteidigung"] = {
1308769,
1308770,
},
["Stillwasserschreiter"] = {
1308816,
},
["Hexcalibur"] = {
1308843,
},
["Rudi Rüssler beschwören"] = {
1308870,
},
["Giftgriffsäuberung"] = {
1308911,
},
["Mütterlicher Blick"] = {
1308917,
},
["Totem der Ältesten"] = {
1308939,
},
["Buriza-Do-Spieß"] = {
1309005,
},
["Götze der urtümlichen Anziehung"] = {
1309062,
},
["Rissbiss"] = {
1309191,
},
["Himmelblaue Rudelkralle"] = {
1309208,
},
["Widerstand gegen Verlangsamung/Bewegungsunfähigkeit 10"] = {
1309230,
},
["Beinwickel der sammelnden Flammen"] = {
1309241,
},
["Schwarzer Reitsäbler der Wache"] = {
1309268,
},
["Brauner Reitsäbler der Wache"] = {
1309270,
},
["Grauer Reitsäbler der Wache"] = {
1309271,
},
["Weißer Reitsäbler der Wache"] = {
1309272,
},
["!opmeT"] = {
1309283,
},
["Avatar der Rache"] = {
1309318,
},
["Linker Hauer von Umbrinoth"] = {
1309320,
},
["Rechter Hauer von Umbrinoth"] = {
1309322,
},
["Schwarzes Teufelssaurierreittier"] = {
1309346,
},
["Blaues Teufelssaurierreittier"] = {
1309347,
},
["Grünes Teufelssaurierreittier"] = {
1309348,
},
["Lila Teufelssaurierreittier"] = {
1309349,
},
["Weißes Teufelssaurierreittier"] = {
1309350,
},
["Waffen der Verlassenen"] = {
1309369,
},
["Schwarzer Druidenreitelch"] = {
1309377,
},
["Weißer Druidenreitelch"] = {
1309379,
},
["Grüner Druidenreitelch"] = {
1309380,
},
["Grauer Druidenreitelch"] = {
1309381,
},
["Treuer Gefährte des Abenteuerveteranen"] = {
1309405,
},
["Fackel des Nachtwächters"] = {
1309410,
},
["Pachimari beschwören"] = {
1309420,
},
["Zorn der Erde"] = {
1309422,
},
["Windschreiterküken"] = {
1309423,
},
["Schwarzen Furbolg beschwören"] = {
1309436,
},
["Braunen Furbolg beschwören"] = {
1309437,
},
["Grauen Furbolg beschwören"] = {
1309438,
},
["Hellbraunen Furbolg beschwören"] = {
1309439,
},
["Weißen Furbolg beschwören"] = {
1309440,
},
["Umklammerung des Sturms"] = {
1309442,
},
["Violetten Ent beschwören"] = {
1309501,
},
["Roten Ent beschwören"] = {
1309503,
},
["Blauen Ent beschwören"] = {
1309504,
},
["Grauen Ent beschwören"] = {
1309505,
},
["Orangefarbenen Ent beschwören"] = {
1309506,
},
["Gelben Ent beschwören"] = {
1309507,
},
["Klaue des Gezeitenbringers"] = {
1309539,
},
["Verseuchte Kakerlake beschwören"] = {
1309545,
},
["Kakerlake von Undercity beschwören"] = {
1309546,
},
["Dschungelboa beschwören"] = {
1309547,
},
["Claymore der Zwei Monde"] = {
1309550,
},
["Siedender Flammenhuf"] = {
1309551,
},
["Windbrunnen der Shen'dorei"] = {
1309618,
},
["Flammenbrechertalisman"] = {
1315878,
},
["Tränketasche"] = {
1309685,
},
["Braunes Erdhörnchen beschwören"] = {
1309730,
},
["Rotes Erdhörnchen beschwören"] = {
1309736,
},
["Braunen Hasen beschwören"] = {
1309752,
},
["Wildtier verwirren"] = {
1309788,
},
["Geschwindigkeit von Krol'dok"] = {
1310015,
1319423,
1319426,
1319427,
},
["Lose Mechanoroderklinge"] = {
1310168,
},
["Gewehr beschwören"] = {
1310181,
},
["Winterquellschleier"] = {
1310655,
},
["Zischendes Serum"] = {
1310681,
},
["Hyjalgeschwindigkeit"] = {
1311895,
},
["Schmiedeschlag"] = {
1312176,
},
["Bröckelnder Ruhestein"] = {
1312670,
},
["Wiederhergestellter Heiltrank"] = {
1312698,
},
["Wiederhergestellter Manatrank"] = {
1312702,
},
["Stärkendes Brot"] = {
1312719,
},
["Krokiliskenbaby beschwören"] = {
1312880,
},
["Schlüssel schmelzen"] = {
1313374,
},
["Brennende Patrone"] = {
1314040,
},
["Kondorjunges beschwören"] = {
1314120,
},
["Durchstechen"] = {
1314305,
},
["Erneuernde Flamme"] = {
1314412,
},
["Fingerbrecherhandstempel"] = {
1314784,
},
["Giftstich"] = {
1314888,
},
["Zarlas Knabberbeutel"] = {
1315190,
1318104,
},
["Scharlachroten Ruhestein erschaffen"] = {
1315213,
},
["Interaktionen aktualisieren"] = {
1315226,
},
["Weitschreiterjunges beschwören"] = {
1315267,
},
["Berührung des Mondes"] = {
1315339,
},
["Minfernal beschwören"] = {
1315451,
},
["Glücksbringer"] = {
1315557,
},
["Schrei des Heulers"] = {
1330916,
},
["Glückbringende Schaufelnasenschnauze"] = {
1315844,
},
["Ungetümknochen"] = {
1315849,
},
["Rune der Perfektion"] = {
1315969,
1315971,
1317443,
1317444,
},
["Zerschmettert"] = {
1315972,
},
["Rune der Pflicht"] = {
1315989,
1315990,
1317441,
1317442,
},
["Räubersiegel"] = {
1316051,
1316052,
},
["Angereichertes Siegel"] = {
1316053,
1316054,
1318131,
1318132,
},
["Voodoosiegel der Darkspear"] = {
1316055,
1316056,
1318124,
1318125,
},
["Glückssiegel des Freiwilligen"] = {
1316057,
1316058,
1318102,
1318103,
},
["Erhöhte Dauer von Buße"] = {
1316101,
},
["Aufgeschlitzter Knöchel"] = {
1316346,
},
["Minimuli beschwören"] = {
1316778,
},
["Wolf beschwören"] = {
1316847,
},
["Heilige Handgranate"] = {
1317268,
},
["Granate segnen"] = {
1317269,
},
["Ungeweihte Granate"] = {
1317270,
},
["Transmutieren: Legionit"] = {
1317279,
},
["Meister der Arena"] = {
1317285,
},
["Gnomenschrumpfstrahl"] = {
1317286,
},
["Schmiedender Schlag"] = {
1317432,
},
["Brühschlammbedeckter Bergarbeiter"] = {
1317446,
},
["Goblinbombenspender"] = {
1317483,
},
["Sumpfgeschwindigkeit"] = {
1317486,
},
["Lampe erleuchten"] = {
1317605,
},
["Smotts' Kompass"] = {
1317740,
},
["Säckchen mit Kupferbomben"] = {
1317958,
},
["Säckchen mit Bronzebomben"] = {
1317959,
},
["Säckchen mit Eisenbomben"] = {
1317960,
},
["Säckchen mit Dunkeleisenbomben"] = {
1317961,
},
["Rissiger Schmiedehammer"] = {
1317962,
},
["Mithrilschmiedehammer"] = {
1317963,
},
["Arkanitschmiedehammer"] = {
1317964,
},
["Gestohlene Macht"] = {
1318003,
1318004,
},
["Kleines Säckchen mit Bomben"] = {
1318034,
},
["Säckchen mit Bomben"] = {
1318062,
},
["Großes Säckchen mit Bomben"] = {
1318069,
},
["Riesige Bomben"] = {
1318123,
},
["Siegel des unerbittlichen Räubers"] = {
1318129,
1318130,
},
["Erschüttert"] = {
1318163,
},
["Gesprungener Schädel"] = {
1318178,
},
["Großmeister der Arena"] = {
1318318,
},
["Duftende Runenwaldbrosche"] = {
1318323,
},
["Königliches Siegel von Eldre'Thalas"] = {
1318476,
1318477,
1318478,
1318479,
1318480,
},
["Emblem der drachischen Macht"] = {
1318931,
},
["Gegenangriffsleitstein"] = {
1318938,
},
["Blackhands Breite"] = {
1318944,
1318945,
},
["Kritisch 1 erhöht - Nahkampf und Distanz"] = {
1318954,
},
["Kritisch 1 erhöht - Zauber"] = {
1318956,
},
["Schaufel des Grabräubers"] = {
1319047,
},
["Rabenlocke beschwören"] = {
1319256,
},
["Panzerfisch"] = {
1319313,
},
["Motiviert"] = {
1319421,
},
["Geheimnisvolles Festtagsgeschenk"] = {
1319453,
},
["Blühendes Herz"] = {
1320093,
},
["Zahnbrecher"] = {
1320269,
},
["Schwarze Hornhalskette"] = {
1320330,
1320332,
},
["Wüstenwinde"] = {
1320579,
},
["Schwarm entfesseln"] = {
1320658,
},
["Verbesserter 'Wilder Kampf'"] = {
1320726,
},
["Brut von Grubthor"] = {
1320758,
},
["Speer der Atal'ai reparieren"] = {
1320864,
},
["Kristallherz werfen"] = {
1320898,
},
["Glänzende Silbermünze"] = {
1321320,
},
["Heiliges Schmiedefeuer"] = {
1322218,
},
["Leichenhacker"] = {
1322303,
},
["Krümels Quirl"] = {
1322312,
},
["Juhu"] = {
1322587,
},
["Mahlzeit für Kyle"] = {
1323075,
},
["Kill Credit"] = {
1325859,
},
["Furcht widerstehen 02"] = {
1324578,
},
["Tragbarer Reparaturbot"] = {
1324661,
},
["Ausgegrabene Barriere"] = {
1324686,
},
["Entzauberer"] = {
1324981,
},
["Erde sieben"] = {
1325180,
},
["Handschuhe der Heiligen Macht"] = {
1330855,
},
["Verbesserte Form"] = {
1325535,
},
["Blitzstrahlbündel"] = {
1326475,
},
["Elixier der endlosen Intelligenz"] = {
1327736,
},
["Elixier der endlosen Macht"] = {
1327737,
},
["Elixier der endlosen Heilung"] = {
1327738,
},
["Elixier der endlosen Schnelligkeit"] = {
1327751,
},
["Elixier der endlosen Möglichkeit"] = {
1327753,
},
["Schriftrolle der endlosen Seelenstärke"] = {
1327754,
},
["Ruft Bannfluch"] = {
1327991,
},
["Ruft Segnung"] = {
1327993,
},
["Elixier des endlosen Mana"] = {
1328032,
},
["Elixier des endlosen Wachstums"] = {
1328118,
},
["Schriftrolle der endlosen Geschwindigkeit"] = {
1328119,
},
["Elixier der endlosen Erfahrung"] = {
1328127,
},
["Violetten Staub werfen"] = {
1328348,
},
["Stiefel - Geschwindigkeit"] = {
1328948,
},
["Camper's Lure"] = {
1331725,
},
["Irrwisch der Shen'dorei beschwören"] = {
1313392,
},
["Reinigung"] = {
1314297,
},
["Arkanum der Bindung"] = {
1314331,
},
["Uralten Griff platzieren"] = {
1314774,
},
["Geist der Shen'dorei"] = {
1321504,
},
["Spektralwolfrudel"] = {
1321233,
},
["Ensemble: Güldene Rüstung des Klingenmeisters"] = {
1323998,
},
["Pinky"] = {
1297823,
},
["Blühendes Urtum"] = {
142880,
},
["Ensemble: Gewand des Stillwasserfischers"] = {
1236676,
},
["Abenteurerzelt"] = {
1325145,
},
["Tiefgrüne Meeresschildkröte"] = {
1321200,
},
["Gill'el"] = {
464808,
},
["Verkleidung als Marinesoldat von Theramore"] = {
1284543,
},
["Insignen kombinieren"] = {
1306734,
},
["Agent von Alcaz"] = {
1306800,
},
["Größerer Stein ins Gesicht"] = {
1306816,
},
["Stein ins Gesicht"] = {
1309967,
},
["Geerdete Elektroschocks"] = {
1311505,
},
["Wurmloch"] = {
1324635,
},
["Azurky beschwören"] = {
1318286,
},
["Purpurroter Hahn"] = {
1321221,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
