local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Word of Recall (OLD)"] = {
1,
},
["Word of Mass Recall (OLD)"] = {
3,
},
["Hurtigkeit"] = {
11,
},
["Kriegsdonner"] = {
1327245,
},
["Zone Recall (OLD)"] = {
50,
},
["Geringe Unsichtbarkeit"] = {
12845,
},
["Verwandlung"] = {
28533,
},
["Wasseratmung"] = {
16881,
51244,
},
["Tier heilen"] = {
136,
3111,
3661,
3662,
13542,
13543,
13544,
},
["Verwandlung: Huhn"] = {
228,
},
["Blitzschlagschild"] = {
8134,
8788,
10431,
10432,
12550,
13585,
15507,
19514,
20545,
23551,
23552,
25020,
26363,
26364,
26365,
26366,
26367,
26369,
26370,
26545,
27635,
432143,
432144,
432145,
432146,
432147,
432148,
432149,
466739,
470743,
470744,
470745,
470746,
470748,
470749,
470753,
1213479,
1270462,
},
["Welle der Heilung"] = {
331,
1282611,
8005,
10395,
10396,
11986,
12491,
12492,
15982,
26097,
28304,
411210,
411220,
411239,
438019,
438338,
438339,
450603,
1289998,
1283422,
1283680,
},
["Wucherwurzeln"] = {
11922,
12747,
19970,
19971,
19972,
19973,
19974,
19975,
20654,
20699,
21331,
22127,
22415,
22800,
24648,
26071,
28858,
435991,
460690,
1213253,
1263640,
1294112,
1303308,
1316480,
1320095,
},
["Spott"] = {
28140,
},
["Reinigen"] = {
8012,
25756,
27626,
462667,
},
["Erdschild"] = {
379,
974,
408514,
408519,
},
["Blitzschlag"] = {
1283421,
6041,
8246,
8598,
9532,
10391,
10392,
12167,
14109,
15207,
15208,
15234,
15801,
16614,
16782,
18979,
18980,
20295,
20802,
20805,
20824,
22414,
23687,
26098,
370156,
408439,
408440,
408441,
408442,
408443,
408472,
408473,
408474,
408475,
408477,
411282,
411284,
434838,
450602,
466740,
467366,
467827,
467829,
467831,
469372,
1213418,
1244981,
1247998,
1248152,
1271521,
1292879,
1310385,
},
["Kettenblitzschlag"] = {
1283681,
930,
2860,
6254,
8292,
10605,
11085,
12058,
14200,
15117,
15305,
15549,
15659,
16006,
16033,
20831,
22355,
23106,
23206,
24680,
25021,
27567,
28167,
28293,
408479,
408481,
408482,
408484,
429825,
446338,
450601,
465700,
468670,
1213477,
1244396,
1245324,
1257106,
1269904,
1270201,
1303551,
1321196,
1328034,
1291380,
1310513,
},
["Erdbeben"] = {
424,
26093,
},
["Geist auffüllen"] = {
455,
},
["Schwachsinn"] = {
457,
},
["Dornen"] = {
8914,
9756,
9910,
16877,
21335,
21337,
22128,
22351,
22696,
25640,
25777,
438294,
438326,
1213834,
1236308,
1291338,
},
["Ungeschick"] = {
474,
},
["Katzengestalt"] = {
27545,
},
["Ungeschick II"] = {
507,
},
["Schwachsinn II"] = {
509,
},
["Erdelementar"] = {
513,
},
["Geisterwolf"] = {
415233,
1238640,
},
["Vergiftung heilen"] = {
8946,
},
["Krankheit aufheben"] = {
10872,
},
["Kampfrausch II"] = {
553,
},
["Wildgeist"] = {
555,
},
["Dämonenhaut"] = {
460673,
},
["Schlaf"] = {
24004,
24778,
468591,
469146,
},
["Umschlingen"] = {
22994,
1240688,
1259338,
},
["Gelassenheit"] = {
8918,
9862,
9863,
21791,
25817,
367070,
1253568,
1280634,
1324542,
},
["Gift"] = {
744,
1291301,
11918,
13298,
17183,
17292,
19448,
24097,
25605,
25645,
28158,
28241,
348005,
468475,
},
["Gespinst"] = {
28991,
1265843,
1265878,
1265880,
1265881,
1265883,
},
["Feenfeuer"] = {
6950,
9749,
9907,
16498,
20656,
21670,
1288561,
1289452,
},
["Verjüngung"] = {
2091,
3627,
8910,
9839,
9840,
9841,
12160,
15981,
20664,
20701,
27532,
417057,
417058,
417059,
417060,
417061,
417062,
417063,
417064,
417065,
417066,
417068,
1236307,
1280564,
1308568,
1310499,
1310502,
1317516,
},
["Baumgestalt"] = {
775,
},
["Wahre Erfüllung"] = {
785,
2313,
26525,
},
["Käfer mutieren"] = {
802,
},
["Käfer explodieren lassen"] = {
804,
},
["Naturwiderstand"] = {
10596,
10598,
10599,
27538,
28768,
1215511,
},
["Hast II"] = {
839,
},
["Elementarrüstung"] = {
849,
},
["Schwachsinn III"] = {
855,
},
["Trüben III"] = {
863,
},
["Ungeschick III"] = {
867,
},
["Elementarfuror"] = {
877,
},
["Donnerknall"] = {
8078,
8147,
8732,
15548,
15588,
23931,
26554,
1213464,
},
["Geist auffüllen II"] = {
932,
},
["Wildgeist II"] = {
968,
},
["Tier wiederbeleben"] = {
982,
23499,
439956,
},
["Augen des Wildtiers"] = {
1002,
},
["Schleichendes Gift II"] = {
1056,
},
["Kettenheilung"] = {
1064,
10622,
10623,
14900,
15799,
16367,
},
["Mal der Wildnis"] = {
8907,
9884,
9885,
16878,
24752,
364163,
1291335,
1310503,
},
["Bärengestalt (passiv)"] = {
1178,
},
["Wildtierklauen"] = {
1179,
},
["Frostwiderstand"] = {
8182,
10476,
10477,
},
["Schleichendes Gift"] = {
3332,
1294208,
},
["Arkane Intelligenz"] = {
13326,
},
["Wildtierkunde"] = {
1462,
},
["Wildtier ängstigen"] = {
1513,
14326,
14327,
1324506,
1324507,
1324510,
},
["Wildtier zähmen"] = {
1515,
13481,
13535,
411624,
411631,
469277,
469301,
469306,
},
["Wirbelwind"] = {
466799,
},
["Schockwelle"] = {
25425,
},
["Ducken"] = {
456333,
},
["Wildtierklauen II"] = {
1849,
},
["Blinzeln"] = {
14514,
21655,
28391,
28401,
29207,
29208,
29209,
29210,
29211,
368188,
1236175,
1324299,
1324301,
1326189,
},
["Schlangenbiss"] = {
1978,
13549,
13550,
13551,
13552,
13553,
13554,
13555,
425728,
425729,
425730,
425732,
425733,
425734,
425735,
425736,
425737,
1232979,
1232980,
1232981,
1232982,
1264747,
1287976,
},
["Geist der Ahnen"] = {
20609,
20610,
20776,
20777,
1326619,
},
["Heilen"] = {
2147,
},
["Totem der Erdbindung"] = {
2484,
15786,
1213480,
},
["Blenden"] = {
2094,
21060,
447563,
1324477,
},
["Stasis"] = {
2140,
},
["Tracking (TEST)"] = {
2361,
},
["Schock"] = {
11084,
11824,
12553,
15236,
15306,
15500,
15605,
16034,
23104,
28099,
429827,
1259652,
1320930,
},
["Blitzschlag Proc V"] = {
2626,
},
["Winterschlaf"] = {
2637,
18657,
18658,
},
["Mehrfachschuss"] = {
1293958,
},
["Tödliches Gift"] = {
2818,
3583,
10022,
13582,
21787,
21788,
26053,
434312,
1215752,
1233901,
},
["Tödliches Gift II"] = {
2819,
434313,
},
["Untote vertreiben"] = {
10326,
19725,
1324543,
1324545,
1324546,
},
["Bear Form (PT) (NYI)"] = {
2882,
},
["Vergiftung aufheben"] = {
3137,
},
["Tier besänftigen"] = {
2908,
8955,
9901,
},
["Katzengestalt (passiv)"] = {
3025,
},
["Spähergestalt"] = {
3033,
},
["Vipernbiss"] = {
3034,
14279,
14280,
},
["Skorpidstich"] = {
3043,
18545,
},
["Fäulnisaura"] = {
3106,
25818,
25819,
1319792,
},
["Wildtierklauen III"] = {
3133,
},
["Rasender Befehl"] = {
3136,
},
["Tollwut"] = {
3150,
},
["Schneller Kampfrausch"] = {
3229,
},
["Ranziges Blut"] = {
3235,
},
["Seuchenwolke"] = {
12002,
29350,
30122,
},
["Moosfell"] = {
3288,
8852,
},
["Dunkler Schlamm"] = {
3335,
},
["Ranziger Brühschlammer"] = {
3338,
3339,
},
["Egelgift"] = {
3358,
8382,
1312869,
},
["Ätzgift"] = {
3396,
24111,
},
["Verkrüppelndes Gift"] = {
3409,
11201,
25809,
},
["Infizierte Wunde"] = {
3427,
17230,
29306,
29307,
},
["Verzauberte Schnelligkeit"] = {
3443,
},
["Naraxis-Gespinst"] = {
3542,
},
["Flüchtige Infektion"] = {
3584,
3585,
3586,
3587,
12094,
18149,
18150,
24928,
24929,
450642,
450643,
450644,
1213155,
1213175,
},
["Erdbindung"] = {
3600,
},
["Kampf-Furor"] = {
3631,
},
["Phase verschieben"] = {
3648,
},
["Giftwolke"] = {
3815,
23861,
24840,
25198,
},
["Spinnengift"] = {
4940,
410140,
},
["Giftspucke"] = {
4286,
6917,
15664,
16552,
16866,
17158,
23862,
24011,
25053,
25497,
27806,
},
["Kinelorys Bärengestalt"] = {
4948,
},
["Sporenexplosion"] = {
1315458,
},
["Schwacher Skorpiongifteffekt"] = {
5105,
},
["Kampfbefehl"] = {
5115,
},
["Aspekt des Geparden"] = {
5118,
},
["Detonieren"] = {
1269508,
},
["Zorn"] = {
5176,
8905,
9739,
9912,
17144,
20698,
21667,
21807,
460671,
462580,
469143,
1213248,
1289451,
1289530,
1316677,
1331071,
},
["Heilende Berührung"] = {
5185,
8903,
9758,
9888,
9889,
11431,
20790,
23381,
27527,
426821,
462585,
},
["Wirbelsturm"] = {
1289916,
},
["Vergiftete Harpune"] = {
5208,
},
["Polymorph (TEST)"] = {
5254,
},
["Grimmhauer"] = {
5280,
},
["Echeyakees Anmut"] = {
5320,
},
["Ishamuhales Wut"] = {
5321,
},
["Lakota'manis Donner"] = {
5322,
},
["Tempo von Owatanka"] = {
5323,
},
["Washte Pawnes Entschlossenheit"] = {
5324,
},
["Kraft von Isha Awak"] = {
5325,
},
["Welkstoß"] = {
5337,
},
["Echsenschlag"] = {
5401,
},
["Sergra Darkthorn"] = {
5407,
},
["Naturgleichgewicht-Fehlschlag"] = {
5412,
},
["Giftiger Katalysator"] = {
5413,
18151,
},
["Naturgleichgewicht"] = {
5414,
},
["Giftstachel"] = {
5416,
8257,
25748,
},
["Reisegestalt (Passiv)"] = {
5419,
},
["Wassergestalt (Passiv)"] = {
5421,
},
["Bärengestalt"] = {
7090,
18309,
19030,
27543,
426694,
},
["Insektenschwarm"] = {
5570,
24974,
24975,
24976,
24977,
},
["Rache der Knarzklauen"] = {
5628,
},
["Heilstrom"] = {
5672,
6371,
6372,
10460,
10461,
},
["Manaquell"] = {
5677,
10491,
10493,
10494,
},
["Totem der Steinklaue - Passiv"] = {
5728,
6397,
6398,
6399,
10425,
10426,
},
["Totem der Steinklaue"] = {
5729,
5730,
6390,
6391,
6392,
6393,
6394,
6395,
10423,
10424,
10427,
10428,
},
["Gedankenbenebelndes Gift"] = {
5760,
25810,
},
["Steinhaut"] = {
8072,
8156,
8157,
10403,
10404,
10405,
},
["Dryaden-Tarnung"] = {
5858,
},
["Irrwisch-Explosion"] = {
6237,
447582,
447584,
},
["Blutreißer bannen"] = {
6240,
},
["Echsenblitz"] = {
6255,
15611,
15612,
},
["Schleichender Schimmelpilz"] = {
6278,
},
["Säurespritzer"] = {
6306,
26419,
},
["Skorpidgift"] = {
6411,
24583,
24586,
24587,
24640,
},
["Totem der Erdbindung - Passiv"] = {
6474,
},
["Totem des Wachens"] = {
6495,
},
["Verschimmern - Passiv"] = {
6523,
},
["Vorarbeitergift"] = {
6531,
},
["Blitzschlagwolke"] = {
6535,
8293,
19513,
22946,
23105,
24683,
25033,
26550,
434223,
466738,
467280,
470836,
470866,
1269323,
1301404,
},
["Schwächungszauber"] = {
6558,
},
["Entscheidungsschlag"] = {
455987,
455989,
457191,
457612,
461330,
},
["Rache"] = {
8602,
25164,
25790,
26331,
27650,
},
["Jin'Zils Fluch"] = {
6584,
},
["Schnell wirkendes Gift"] = {
6647,
},
["Stille"] = {
6726,
8988,
12528,
18327,
22666,
23207,
26069,
27559,
29943,
30225,
1214273,
1224125,
1304401,
},
["Einhüllende Winde"] = {
6728,
15535,
23103,
25189,
},
["Kampfrausch"] = {
6742,
16170,
21049,
23951,
24185,
27689,
468408,
1222564,
},
["Schwaches Gift"] = {
6751,
},
["Schlammtoxin"] = {
6814,
1233884,
},
["Moosbedeckte Hände"] = {
6866,
},
["Moosbedeckte Hände Proc"] = {
6867,
},
["Glitschiger Schritt"] = {
6869,
},
["Moosbedeckte Füße"] = {
6870,
},
["Moosbedeckte Füße Proc"] = {
6871,
},
["Kranker Brühschleimer"] = {
6907,
},
["Dornenfluch"] = {
1293333,
},
["Naturgewalt"] = {
6913,
21962,
21963,
21964,
447587,
467079,
469142,
1281778,
},
["Unglaublicher Gestank"] = {
6942,
},
["Verfallene Stärke"] = {
6951,
},
["Stärke der Frostmane"] = {
6957,
},
["Blitzschlagbarriere"] = {
6960,
},
["Windstoß"] = {
6982,
},
["Einschüchterung"] = {
19577,
},
["Toxinspeichel"] = {
7125,
},
["Naturschutz"] = {
7250,
7251,
7252,
7253,
},
["Staubwolke"] = {
7272,
26072,
},
["Blitzschlagbalg"] = {
7273,
},
["Schwarzer Schlamm"] = {
7279,
},
["Giftiger Stich"] = {
7357,
1283416,
15656,
},
["Flasche Gift"] = {
7365,
22335,
},
["Infizierter Biss"] = {
7367,
16128,
24339,
1290060,
},
["Bruder heilen"] = {
7393,
},
["Gestank"] = {
7667,
7668,
},
["Explodieren"] = {
20789,
28433,
},
["Weisheit von Agammagan"] = {
7764,
},
["Donnerschock"] = {
7803,
},
["Verfallene Beweglichkeit"] = {
7901,
},
["Lähmendes Toxin"] = {
7947,
},
["Wilde Regeneration"] = {
7948,
9616,
},
["Viper beschwören"] = {
7949,
},
["Toxinspucke"] = {
7951,
19452,
},
["Azrethoc-Wahrsagung"] = {
7960,
},
["Dornen-Aura"] = {
7966,
8148,
1288548,
1330887,
},
["Verlangsamendes Gift"] = {
7992,
14897,
},
["Stärke entziehen"] = {
7997,
},
["Rußschicht"] = {
7998,
7999,
},
["Geringe Welle der Heilung"] = {
8004,
8008,
8010,
10466,
10467,
10468,
27624,
},
["Tetanus"] = {
8014,
},
["Willensverfall"] = {
8016,
},
["Waffe des Felsbeißers"] = {
8017,
8018,
8019,
10399,
16314,
16315,
16316,
461635,
},
["Schlangengestalt"] = {
8041,
},
["Erdschock"] = {
8042,
8044,
8045,
8046,
10412,
10413,
10414,
13281,
13728,
15501,
22885,
23114,
24685,
25025,
26194,
408681,
408683,
408685,
408687,
408688,
408689,
408690,
1220744,
1220746,
1220747,
1220748,
1220749,
1220750,
1220751,
},
["Gesunder Willen"] = {
8068,
},
["Totem der Steinhaut"] = {
8071,
8154,
8155,
10406,
10407,
10408,
},
["Totem der Erdstärke"] = {
8075,
8160,
8161,
10442,
},
["Stärke der Erde"] = {
8076,
8162,
8163,
10441,
},
["Silithidenpocken"] = {
8137,
},
["Mirkfallonfungus"] = {
8138,
},
["Fieberhafte Erschöpfung"] = {
8139,
11964,
18847,
},
["Totem des Erdstoßes"] = {
8143,
8145,
8146,
},
["Donnerkracher"] = {
8150,
1271522,
},
["Totem der Giftreinigung"] = {
8166,
8168,
},
["Totem der Giftreinigung - Passiv"] = {
8167,
},
["Totem der Krankheitsreinigung"] = {
8170,
8171,
},
["Totem der Krankheitsreinigung - Passiv"] = {
8172,
},
["Totem der Erdung"] = {
8177,
8178,
},
["Totem der Erdung - Passiv"] = {
8179,
},
["Waffe des Windzorns"] = {
8232,
8233,
8235,
8236,
10484,
10486,
16361,
16362,
439431,
461636,
},
["Ätzende Säure"] = {
8245,
23313,
23314,
},
["Tödliches Toxin+"] = {
8256,
},
["Vergifteter Schuss"] = {
8275,
8806,
1323656,
},
["Defibrilliert!"] = {
8338,
23055,
},
["Parasit"] = {
8363,
},
["Erdengriff"] = {
440574,
},
["Hurtiger Wind"] = {
8385,
},
["Widerhaken"] = {
8393,
9464,
},
["Gabelblitzschlag"] = {
8435,
12549,
20299,
22945,
24682,
25034,
407653,
407667,
407720,
407736,
407745,
},
["Totem des Windzorns"] = {
8512,
8515,
10609,
10612,
10613,
10614,
27621,
},
["Fieberseuche"] = {
8600,
16186,
},
["Sofort wirkendes Gift"] = {
8680,
28428,
},
["Sofort wirkendes Gift II"] = {
8685,
},
["Sofort wirkendes Gift III"] = {
8689,
},
["Gedankenbenebelndes Gift II"] = {
8692,
},
["Unheilige Raserei"] = {
8699,
24672,
27995,
462872,
1303264,
},
["Überwältigender Moschus"] = {
8713,
8714,
},
["Totem der luftgleichen Anmut"] = {
8835,
10627,
},
["Luftgleiche Anmut"] = {
8836,
25360,
},
["Nachwachsen"] = {
8938,
8939,
8940,
8941,
9750,
9856,
9857,
9858,
16561,
20665,
22373,
22695,
27637,
436937,
436938,
436939,
436940,
436942,
436943,
436944,
436945,
436946,
},
["Rissbrut-Unsichtbarkeit"] = {
9093,
},
["Eisenherz nimmt wieder Menschengestalt an"] = {
9192,
},
["Angriffskraft %"] = {
9199,
},
["Sapta herstellen"] = {
9200,
},
["Eisenherz nimmt wieder Huhngestalt an"] = {
9220,
},
["Armor Debuff (TEST)"] = {
9234,
},
["Schattenschaden erhöhen 20"] = {
25064,
},
["Zauberschaden erhöhen 13"] = {
9342,
},
["Zauberschaden erhöhen 14"] = {
9343,
},
["Zauberschaden erhöhen 15"] = {
9344,
},
["Zauberschaden erhöhen 16"] = {
9345,
25110,
},
["Zauberschaden erhöhen 18"] = {
9346,
},
["Zauberschaden erhöhen 8"] = {
25109,
},
["Tharnariun-Heilmittel 1"] = {
9456,
},
["Ätzender Brühschlammer"] = {
9459,
9460,
},
["Onins Tarnung"] = {
9572,
},
["Magietrank"] = {
9587,
},
["Säurespucke"] = {
9591,
15653,
20657,
20821,
21059,
24334,
25052,
26050,
28969,
450663,
1215757,
},
["Terrorbärengestalt (passiv)"] = {
9635,
},
["Springblitzschlag"] = {
9654,
},
["Strahlung"] = {
9769,
9770,
9798,
21862,
},
["Strahlungsblitz"] = {
9771,
},
["Bestrahlt"] = {
9775,
9776,
},
["Berührung von Zanzil"] = {
9991,
},
["Empathie des Steins"] = {
9930,
},
["Berührung von Zanzil'-Heilmittel"] = {
9999,
},
["Sandsturm"] = {
446388,
449288,
},
["Magenta-Kappen-Erkrankung"] = {
10136,
},
["Gallkröten-Infektion"] = {
10251,
},
["Dezimieren"] = {
28374,
},
["Strahlungswolke"] = {
10341,
},
["Waffe des Felsbeißers (Passiv)"] = {
10400,
15567,
15568,
15569,
16311,
16312,
16313,
},
["Totem des Naturwiderstands"] = {
10595,
10600,
10601,
},
["Anmut der Luft"] = {
10626,
},
["Verzögerung"] = {
10855,
},
["Totenverbindung"] = {
10856,
},
["Flügelschlag"] = {
11019,
12882,
442620,
},
["Megavolt"] = {
11082,
},
["Druckwelle"] = {
26458,
},
["Sofort wirkendes Gift IV"] = {
11335,
},
["Sofort wirkendes Gift V"] = {
11336,
},
["Sofort wirkendes Gift VI"] = {
11337,
},
["Tödliches Gift III"] = {
11353,
434314,
},
["Tödliches Gift IV"] = {
11354,
25348,
434315,
},
["Arthas' Gabe"] = {
11374,
},
["Krankheitsschuss"] = {
11397,
},
["Gedankenbenebelndes Gift III"] = {
11398,
},
["Tödliches Toxin IV"] = {
11469,
},
["Tödliches Toxin III"] = {
11470,
},
["Tödliches Toxin II"] = {
11471,
},
["Turm von Lordaeron"] = {
11515,
},
["Tödliches Toxin"] = {
11539,
},
["Strahlenvergiftung"] = {
11638,
},
["Verhexung"] = {
11641,
16097,
16707,
16708,
16709,
17172,
18503,
22566,
24053,
450600,
},
["Elektrifiziertes Netz"] = {
11825,
},
["Gabelblitz"] = {
11828,
},
["Statische Barriere"] = {
11841,
},
["Entkräften"] = {
24725,
1230200,
1288447,
1293874,
1307882,
},
["Dampfstrahl"] = {
11983,
},
["Dunkle Seuche"] = {
12038,
18270,
1302767,
},
["Arkane Macht"] = {
17150,
},
["Krankheitswolke"] = {
12187,
12188,
12625,
12626,
12627,
16345,
16346,
16577,
17742,
24063,
27793,
28153,
28156,
28356,
28357,
28358,
28361,
28362,
1325571,
1325573,
},
["Infiziertes Rückgrat"] = {
12245,
12246,
},
["Virulentes Gift"] = {
12251,
16427,
22412,
},
["Gespinstschauer"] = {
29484,
},
["Säure von Hakkar"] = {
12280,
},
["Säureatem"] = {
12533,
12884,
12891,
24839,
442622,
},
["Freizaubern"] = {
16870,
457342,
467735,
},
["Splitter von Afrasa"] = {
12732,
},
["Wolke der angeketteten Essenz"] = {
1300240,
1318807,
},
["Tiefer Schlummer"] = {
437301,
437324,
437410,
437424,
450091,
450092,
1230545,
},
["Wachsen"] = {
1277018,
1300087,
},
["Aspekt des Rudels"] = {
13159,
},
["Aspekt des Wildtiers"] = {
13161,
1299445,
1299446,
1299447,
},
["Aspekt des Affen"] = {
13163,
},
["Aspekt des Falken"] = {
13165,
14318,
14319,
14320,
14321,
14322,
},
["Wundgift"] = {
13218,
13222,
13223,
13224,
},
["Natur-Kanalisierung"] = {
13236,
},
["Arkanschaden erhöhen 20"] = {
1213625,
},
["Zauberschaden erhöhen 29"] = {
13881,
461697,
},
["Welkendes Gift"] = {
13884,
},
["Zauberschaden erhöhen 23"] = {
14047,
30776,
},
["Zauberschaden erhöhen 27"] = {
14054,
},
["Zauberschaden erhöhen 35"] = {
14055,
},
["Gifthautsekret"] = {
14108,
14792,
14795,
},
["Blutblütengift"] = {
14110,
},
["Zauberschaden erhöhen 28"] = {
14127,
},
["Säureschleim"] = {
14147,
},
["Gezahnte Klingen"] = {
1233853,
1233854,
},
["Klebriger Teer"] = {
14178,
14180,
},
["Zauberschaden erhöhen 21"] = {
14248,
},
["Zauberschaden erhöhen 19"] = {
14254,
},
["Krabblergift"] = {
14532,
},
["Abtrennung"] = {
14533,
},
["Stachelstich"] = {
14534,
},
["Baggererkrankung"] = {
14535,
},
["Eitriges Enzym"] = {
14539,
},
["Zauberschaden erhöhen 30"] = {
14798,
22747,
},
["Zauberschaden erhöhen 20"] = {
14799,
},
["Totem der Windmauer"] = {
15107,
15111,
15112,
},
["Windmauer"] = {
15108,
15109,
15110,
},
["Windsors Raserei"] = {
15167,
},
["Furor des Ragnaros"] = {
15288,
},
["Liedblumenserenade"] = {
15366,
473477,
1304690,
},
["Erbarmungsloses Gift"] = {
15475,
},
["Zauberschaden erhöhen 22"] = {
15714,
},
["Zauberschaden erhöhen 25"] = {
15715,
},
["Blitzschlagatem"] = {
15797,
17157,
20535,
20536,
20543,
20627,
20630,
24844,
25008,
25009,
25010,
25011,
25012,
1270197,
},
["Schwärender Ausschlag"] = {
15848,
},
["Verlangsamender Brühschlammer"] = {
16050,
},
["Blitzbeherrschung"] = {
16166,
},
["Seelenstärke der Ahnen"] = {
16177,
},
["Manaflut"] = {
16191,
17355,
17360,
1325257,
},
["Ätzender Säureatem"] = {
16359,
20667,
449869,
},
["Seuchennebel"] = {
16432,
},
["Tückisches Melken"] = {
16472,
},
["Toxischer Blitz"] = {
16554,
},
["Gargoylestoß"] = {
16564,
16997,
},
["Eitrige Galle"] = {
16573,
},
["Löwenherz"] = {
409583,
},
["Griff der Natur"] = {
16689,
16810,
16811,
16812,
16813,
17329,
460684,
1294111,
},
["Omen der Klarsicht"] = {
16864,
},
["Anmut der Natur"] = {
16886,
},
["Hurrikan"] = {
16914,
17401,
17402,
27530,
1278759,
1278965,
1278968,
1289129,
1289130,
1328040,
1328041,
},
["Der grüne Turm"] = {
17154,
},
["Tödlicher Stich"] = {
17170,
},
["Madenglibber"] = {
17197,
},
["Zauberschaden erhöhen 43"] = {
17280,
},
["Spinnenkuss"] = {
17332,
17333,
},
["Zauberschaden erhöhen 32"] = {
17367,
},
["Zauberschaden erhöhen 44"] = {
17493,
},
["Leichenexplosion"] = {
1302497,
},
["Versteinerung"] = {
435195,
470108,
},
["Ramsteins Blitzschläge"] = {
17668,
17669,
},
["Tödliche Säure"] = {
17686,
17688,
},
["Krankheitsexplosion"] = {
17689,
17690,
},
["Ausbruch"] = {
29371,
30244,
458399,
},
["Fluch des Narren"] = {
17734,
},
["Krankheit"] = {
17739,
},
["Erkrankte Spucke"] = {
17745,
},
["Manakosten senken - Natur"] = {
17913,
},
["Zauberschaden erhöhen 26"] = {
18049,
},
["Zauberschaden erhöhen 33"] = {
18050,
},
["Zauberschaden erhöhen 34"] = {
18052,
},
["Zauberschaden erhöhen 36"] = {
18053,
},
["Zauberschaden erhöhen 37"] = {
18054,
},
["Zauberschaden erhöhen 39"] = {
18055,
},
["Zauberschaden erhöhen 40"] = {
18056,
},
["Zauberschaden erhöhen 41"] = {
18057,
},
["Zauberschaden erhöhen 42"] = {
18058,
},
["Tempo 10"] = {
18065,
},
["Statisches Feld"] = {
18147,
18148,
28135,
},
["Flügelstoß"] = {
442623,
443766,
443793,
},
["Rasche Heilung"] = {
18562,
},
["Fungus-Nachwachsen"] = {
18764,
},
["Gift der Atal'ai"] = {
18949,
},
["Heilen nach Töten"] = {
18983,
},
["Sturmblitz"] = {
19136,
},
["Ätzende Säurespucke"] = {
19463,
21047,
},
["Gedanken vergiften"] = {
19469,
},
["Eisklauenbären zähmen"] = {
19597,
},
["Verbessertes Tier heilen"] = {
24406,
},
["Geistbande"] = {
19578,
24529,
1310725,
},
["Seucheneffekt"] = {
19594,
26557,
},
["Großen Klippeneber zähmen"] = {
19677,
},
["Schneeleoparden zähmen"] = {
19676,
},
["Erwachsenen Ebenenschreiter zähmen"] = {
19678,
},
["Präriepirscher zähmen"] = {
19679,
},
["Sturzflieger zähmen"] = {
19680,
},
["Scheckigen Terroreber zähmen"] = {
19681,
},
["Brandungskriecher zähmen"] = {
19682,
},
["Gepanzerten Skorpid zähmen"] = {
19683,
},
["Waldweberlauerer zähmen"] = {
19684,
},
["Pirschenden Nachtsäbler zähmen"] = {
19685,
},
["Strigidkreischer zähmen"] = {
19686,
},
["Erdelementar beschwören"] = {
19704,
},
["Wassergestank"] = {
19727,
},
["Flammenspeer"] = {
461047,
},
["Einlullender Schuss"] = {
1218134,
},
["Drachkin beruhigen"] = {
19872,
},
["Aspekt der Wildnis"] = {
20043,
20190,
},
["Wiedergeburt"] = {
20484,
20739,
20742,
20747,
20748,
},
["Schleichende Pest"] = {
20512,
},
["Fass!"] = {
468027,
},
["Statische Leitung"] = {
20542,
},
["Reinkarnation"] = {
20608,
21169,
27740,
},
["Ätzende Giftspucke"] = {
20629,
},
["Baumrinde"] = {
20655,
22812,
428713,
1289128,
},
["Schlafwandeln"] = {
20668,
446733,
},
["Sternenregen"] = {
457844,
457847,
458684,
},
["Vitalität"] = {
20885,
20969,
21109,
21168,
21345,
21346,
21347,
21348,
21349,
21350,
21587,
21588,
21589,
21590,
21592,
21593,
21594,
21595,
21596,
21597,
21598,
21599,
21600,
21601,
21602,
21603,
21604,
21605,
21606,
21607,
21608,
21609,
21610,
21611,
21612,
21613,
21614,
21615,
21616,
21617,
23210,
461696,
469499,
},
["Untotenzauberschaden erhöhen 20"] = {
21010,
},
["Dämonenzauberschaden erhöhen 14"] = {
21011,
},
["Funke"] = {
21027,
},
["Eitriger Atem"] = {
21062,
},
["Giftblitz"] = {
21067,
21971,
22937,
25424,
25811,
26052,
26601,
469433,
1215888,
1237938,
},
["Larvenglibber"] = {
21069,
},
["Giftige Wolke"] = {
21070,
},
["Bärengestalt (Passiv 2)"] = {
21178,
},
["Greifenflügelschlag"] = {
21189,
},
["Heiligschaden erhöhen 20"] = {
1213619,
},
["Sporenwolke"] = {
21547,
22948,
24871,
1213169,
1290054,
},
["Toxische Salve"] = {
21687,
25812,
},
["Dornensalve"] = {
21748,
21749,
},
["Verdrehte Gelassenheit"] = {
21793,
447548,
},
["Staubfeld"] = {
21868,
21909,
},
["Krit. Natur erhöht"] = {
21870,
},
["Verderbte Naturgewalten"] = {
21968,
},
["Tornado"] = {
21990,
},
["Zorn der Winde"] = {
27648,
468157,
},
["Brutkraft: Grün"] = {
22289,
22561,
},
["Springflut"] = {
408521,
1239242,
1239243,
},
["Giftschock"] = {
22595,
22638,
24112,
25993,
28741,
1312870,
},
["Machtreaktive Scheibe"] = {
22600,
22619,
},
["Welken"] = {
22662,
1288560,
},
["Haut festigen"] = {
22693,
},
["Erstickende Sporen"] = {
22802,
},
["Fengus' Wildheit"] = {
22817,
1304759,
},
["Mol'dars Mut"] = {
22818,
1304753,
},
["Slip'kiks Grips"] = {
22820,
1304751,
},
["Wucherborkensporen"] = {
22821,
},
["Arkanum des Fokus"] = {
22843,
},
["Untotenzauberschaden erhöhen 35"] = {
22849,
},
["Seuche"] = {
22997,
26556,
1231261,
},
["Luftschlinge"] = {
466211,
},
["Tränen des Windsuchers"] = {
23011,
},
["Wütende Seuche"] = {
23072,
},
["Schwelle des Todes"] = {
23127,
},
["Brutgebrechen: Grün"] = {
23169,
},
["Kuss der Verführerin"] = {
23205,
},
["Zauberschaden erhöhen 57"] = {
23213,
},
["Bisstrauma"] = {
23299,
},
["Kopie einer Elektrostatischen Aufladung"] = {
23306,
},
["Zähmen- Unterrichtsstunde"] = {
23356,
},
["Verdorbenes Totem der Steinhaut"] = {
23420,
},
["Verdorbenes Totem des Windzorns"] = {
23423,
},
["Transporterfehlfunktion"] = {
23444,
23456,
23457,
},
["Böser Zwilling"] = {
23445,
},
["Wirbelnder Nether"] = {
23683,
},
["Zauberschaden erhöhen 84"] = {
23728,
},
["Zauberschaden erhöhen 64"] = {
23730,
},
["Zauberschaden erhöhen 56"] = {
23732,
},
["Vergehen"] = {
23772,
},
["Leiden des Verstands"] = {
23773,
},
["Systemschock"] = {
23774,
},
["Stoneclaw Totem TEST"] = {
23789,
},
["Stoneclaw Totem Effect TEST"] = {
23790,
},
["Stoneclaw Totem Passive TEST"] = {
23792,
},
["Venoxis' Verwandlung"] = {
23849,
},
["Revitalisieren"] = {
23863,
23864,
1232117,
1232119,
},
["Schmarotzerschlange"] = {
23865,
23867,
468473,
468474,
},
["Schmarotzerschlange beschwören"] = {
23866,
468472,
},
["Zauberschaden erhöhen 71"] = {
23929,
},
["Jeklik transformieren"] = {
23966,
},
["Einlullendes Gift"] = {
24002,
24003,
},
["Instabile Substanz"] = {
1233849,
1233852,
},
["Mar'li transformieren"] = {
24084,
},
["Giftblitzsalve"] = {
24099,
1283313,
25991,
28796,
29169,
467561,
467562,
467563,
467566,
1310365,
},
["Peitschenkrautwurzeln"] = {
24152,
},
["Thekal transformieren"] = {
24169,
},
["Peitschenkrautumschlingung"] = {
24170,
},
["Arlokk transformieren"] = {
24190,
},
["Zauberschaden erhöhen 47"] = {
24196,
},
["Increase Spell Dam 840"] = {
24243,
},
["Killerbienen!"] = {
24265,
},
["Giftwolke beschwören"] = {
24319,
26590,
1215091,
1287496,
},
["Giftiges Blut"] = {
24320,
24321,
26744,
1251995,
},
["Bluttrinker"] = {
24323,
},
["Stich des Flügeldrachen"] = {
24335,
24336,
26180,
26233,
1215753,
},
["Diamantenfläschchen"] = {
24427,
363880,
},
["Zauberschaden erhöhen 24"] = {
24595,
25111,
},
["Berauschendes Gift"] = {
24596,
1233883,
},
["Aspekt von Mar'li"] = {
24686,
},
["Aspekt von Venoxis"] = {
24688,
},
["Traumnebel"] = {
24779,
24781,
367720,
367721,
367724,
367728,
446274,
446275,
449879,
},
["Verrückten Druidengeist beschwören"] = {
24795,
24796,
1214082,
1214086,
},
["Sickernder Nebel"] = {
24813,
24814,
},
["Giftiger Atem"] = {
24818,
1213170,
1216479,
1216480,
1216481,
1216482,
1216483,
1216484,
1216485,
1216486,
1216487,
},
["Blitzschlagwelle"] = {
24819,
},
["Manaquelle"] = {
24853,
},
["Mondkingestalt (Passiv)"] = {
24905,
443359,
},
["Aura des Moonkin"] = {
24907,
},
["Stinkfalle"] = {
24918,
},
["Widerlicher Gestank"] = {
24919,
},
["Geistertotem"] = {
25000,
25001,
},
["Mal der Natur"] = {
25040,
25041,
25042,
},
["Aura der Natur"] = {
25044,
},
["Aufwind"] = {
25060,
},
["Erhöhter Feuerschaden 20"] = {
25065,
},
["Erhöhter Eisschaden 20"] = {
25066,
},
["Kobrareflexe"] = {
25076,
},
["Wasserbeherrschung"] = {
25102,
},
["Zauberschaden erhöhen 36 und erhöhte kritische Trefferchance 1 %"] = {
25113,
471402,
},
["Widerliche Aura des ekelhaften Schlammlings"] = {
25163,
},
["Naturschwäche"] = {
25180,
},
["Arkanschwäche"] = {
25181,
},
["Juckreiz"] = {
25185,
26077,
},
["Katalysator des Zaraschwarms"] = {
25187,
},
["Stachelansturm"] = {
25190,
25191,
26081,
26082,
},
["Frog Self (TEST)"] = {
25199,
},
["Monstrositätenspucke"] = {
25262,
},
["Tödliches Gift V"] = {
25349,
434316,
},
["Erdstärke"] = {
25362,
},
["Verzehren"] = {
25371,
25373,
25374,
25410,
26196,
437764,
442299,
},
["Ausspucken"] = {
25383,
},
["Donnergrollen"] = {
25599,
},
["Sandfalle"] = {
25656,
},
["Stachelsalve"] = {
25749,
},
["Toxische Dämpfe"] = {
25786,
},
["Erstickender Sand"] = {
25838,
},
["Wieder mit Viscidus vereinen"] = {
25896,
},
["Beruhigenden Winde"] = {
25909,
},
["Toxin"] = {
25989,
26575,
},
["Veknisskatalysator"] = {
26078,
},
["Donnerstampfer"] = {
26090,
26187,
26188,
1264455,
},
["Erdriss"] = {
26478,
371049,
},
["Sandstoß"] = {
26102,
},
["Zorn des Sturmrufers"] = {
26121,
},
["Antwort des Mysteriums"] = {
26129,
},
["Richturteil des Rächers"] = {
26130,
},
["Manaschild des Zierats der behüteten Geheimnisse"] = {
26131,
},
["Augenstrahl"] = {
26134,
341722,
370179,
},
["Schlachtrüstung der ewigen Gerechtigkeit"] = {
26135,
},
["Zauberschaden erhöhen 53"] = {
26142,
},
["Zauberschaden erhöhen 59"] = {
26155,
},
["Zauberschaden erhöhen 60"] = {
26158,
},
["Eingraben"] = {
26382,
},
["Magensäure"] = {
26220,
26476,
26479,
},
["Witwenbiss"] = {
26226,
},
["Zauberschaden erhöhen 68"] = {
26227,
},
["Zauberschaden erhöhen 72"] = {
26395,
1232477,
},
["Zauberschaden erhöhen 80"] = {
26459,
},
["Zauberschaden erhöhen 76"] = {
26460,
},
["Standhafter Schild"] = {
26470,
},
["Neutralisieren"] = {
26552,
468078,
},
["Toxischen Brühschleimer beschwören"] = {
26577,
26584,
},
["Symbole des endlosen Lebens"] = {
26976,
},
["Gallenlache"] = {
27807,
469537,
},
["Detonierendes Mana"] = {
27819,
},
["Manadetonation"] = {
27820,
},
["Krankheitsstoß"] = {
27891,
},
["Spucke"] = {
27919,
},
["Positive Aufladung"] = {
28059,
28062,
29659,
370835,
370852,
},
["Negative Aufladung"] = {
28084,
28085,
29660,
370836,
370854,
},
["Polaritätsveränderung"] = {
28089,
},
["Stalaggkette"] = {
28096,
},
["Teslakette"] = {
28108,
},
["Feugenkette"] = {
28111,
},
["Blitz"] = {
28127,
},
["Schleimstrahl"] = {
28137,
},
["Zauberschaden erhöhen 150"] = {
28141,
},
["Schleimnebel"] = {
28157,
},
["Greuelwächter"] = {
28162,
},
["Eiswächter"] = {
28164,
},
["Schattenwächter"] = {
28166,
},
["Zauberschaden erhöhen 46"] = {
28264,
},
["Blitzschlagtotem"] = {
28294,
28297,
},
["Kugelblitzschlag"] = {
28299,
},
["Schleimblitz"] = {
28311,
32309,
},
["Schleimschuss"] = {
28318,
},
["Einhüllende Wolke"] = {
28322,
},
["Zauberschaden erhöhen 49"] = {
28360,
1214378,
},
["Gas"] = {
28369,
30075,
},
["Toxisches Gas"] = {
28370,
30074,
418442,
},
["Giftiger Sturmangriff"] = {
28431,
},
["Zauberschaden erhöhen 132"] = {
28530,
},
["Fangnetz"] = {
28622,
},
["Zauberschaden erhöhen 85"] = {
28687,
},
["Zauberschaden erhöhen 95"] = {
28693,
},
["Umarmung der Witwe"] = {
28797,
},
["Traumwandler"] = {
437416,
437418,
},
["Gunst der Klaue"] = {
28750,
},
["Zauberschaden erhöhen 51"] = {
28767,
},
["Nekrotisches Gift"] = {
28776,
1291932,
},
["Heuschreckenschwarm"] = {
28786,
},
["Zauberschaden erhöhen 126"] = {
28792,
},
["Schleim"] = {
28801,
438142,
},
["Macht der Totems"] = {
28824,
28825,
28826,
28827,
1220683,
1220684,
1220685,
1220686,
},
["Zauberschaden erhöhen 113"] = {
28841,
},
["Untotenzauberschaden erhöhen 26"] = {
28876,
},
["Untotenzauberschaden erhöhen 58"] = {
28890,
},
["Elektrische Entladung"] = {
29151,
1220535,
},
["Anregen"] = {
29166,
456195,
},
["Geschick der Heilung"] = {
467204,
},
["Pilzwucher"] = {
370337,
},
["Säuresalve"] = {
29325,
},
["Frostpfeil"] = {
29501,
},
["Jeden Zombiefraß rufen"] = {
29681,
29682,
},
["Giftaura"] = {
29865,
},
["Schwächefieber"] = {
29998,
1235327,
},
["Giftschauer"] = {
30043,
},
["Schleimexplosion"] = {
30109,
},
["Mutierte Sporen"] = {
30110,
30111,
},
["Biss der Fäulnis"] = {
30113,
},
["Zauberschaden erhöhen 23 - Magister"] = {
30777,
},
["Zauberschaden erhöhen 23 - Furcht"] = {
30778,
},
["Zauberschaden erhöhen 23 - Gläubig"] = {
30779,
},
["Zauberschaden erhöhen 23 - Elemente"] = {
30780,
},
["Segen der Natur"] = {
1315427,
},
["QATest +1000 Spell Dmg"] = {
31750,
},
["Aspekt der Viper"] = {
34074,
415424,
},
["Totemischer Rückruf"] = {
36936,
39104,
1323420,
},
["Ihr seid ein Zombie!"] = {
43869,
},
["Zombie stirbt"] = {
61454,
},
["Ruf der Elemente"] = {
66842,
},
["Ruf der Urahnen"] = {
66843,
},
["Ruf der Geister"] = {
66844,
},
["Statische Elektrizität"] = {
366305,
366541,
369292,
},
["Elektrostatische Entladung"] = {
366315,
366645,
},
["[DNT] Static Pulse"] = {
366720,
},
["Smaragdatem"] = {
366966,
366967,
366969,
366970,
},
["Defekte Verkabelung"] = {
367476,
367507,
368000,
368003,
368130,
368136,
},
["Traumatem"] = {
367884,
367886,
367887,
367888,
367897,
},
["Sprungblitz"] = {
368238,
368261,
},
["Alptraumgestrüpp"] = {
368324,
368329,
},
["Impulsblitzschlag"] = {
368615,
368616,
},
["[DNT] Firemaw Cosmetic Electricity"] = {
368720,
},
["[DNT] Faulty Wiring"] = {
368716,
},
["Statische Überladung"] = {
368724,
},
["Illusionäre Fäulnis"] = {
370100,
},
["Maske des Todes"] = {
370436,
},
["Chaosblitz"] = {
403629,
},
["Sintflutartiger Regen"] = {
404433,
405953,
429984,
},
["Wilder Stoß"] = {
407973,
},
["Wildwuchs"] = {
408120,
1238214,
1238215,
},
["Blühendes Leben"] = {
408124,
408245,
},
["Pflege"] = {
408247,
},
["Finsternis"] = {
408255,
441260,
},
["Zorn der Natur"] = {
466436,
},
["Blitzschlag-Überladung"] = {
408438,
},
["Waffe des Mahlstroms"] = {
408498,
},
["Wasserschild"] = {
408510,
408511,
},
["Weg der Erde"] = {
408531,
408680,
},
["Geist des Alphas"] = {
408696,
},
["Führung der Ahnen"] = {
409324,
409333,
409337,
},
["Schimärenschuss"] = {
409433,
},
["Schimärenschuss - Schlange"] = {
409493,
436393,
436394,
436395,
},
["Schimärenschuss - Viper"] = {
409494,
},
["Schimärenschuss - Skorpid"] = {
409495,
},
["Furor von Sturmgrimm"] = {
414800,
},
["Wilde Verteidigung"] = {
410144,
},
["Nekrotische Infektion"] = {
410163,
},
["Samenkorn des Lebens"] = {
414680,
414683,
},
["Sonnenfeuer"] = {
414684,
414687,
414689,
},
["Verderbtes Totem des Windzorns"] = {
414691,
414730,
414739,
},
["Schlummernder Geist"] = {
414722,
},
["Verderbtes Blitzschlagschildtotem"] = {
414760,
414763,
414783,
},
["Aufgeladen"] = {
1270893,
},
["Summon Lightning VFX"] = {
415093,
},
["Kohärenz"] = {
415096,
},
["Geistige Gewandtheit"] = {
415144,
},
["Heilender Regen"] = {
415236,
415240,
415242,
},
["Lebensgeister"] = {
415292,
},
["Erblühen"] = {
417146,
417147,
417148,
},
["Fortschreitende Lepra"] = {
418441,
},
["Taschendieb"] = {
420535,
},
["In Bewegung"] = {
420543,
},
["Blitzschlagspeer"] = {
420684,
},
["Parierdolch"] = {
462752,
},
["Zerlegen"] = {
435467,
439164,
442206,
},
["Erwachen der Ahnen"] = {
425858,
425861,
425864,
},
["Täuschtotem"] = {
425874,
425876,
436390,
436391,
},
["Schlachtfeldinspiration"] = {
426811,
434446,
},
["Schlachtfeldgenie"] = {
427086,
427087,
427088,
427116,
427117,
427118,
427119,
427120,
427121,
},
["Oberster Kampfmeister"] = {
427089,
427090,
427091,
},
["S03 - Ashenvale PvP Event - Leader Area Buff - Alliance Power Level Controller"] = {
427123,
},
["Korrosion"] = {
427625,
},
["Ätzende Tropfen beschwören"] = {
428700,
},
["Elementare Instabilität"] = {
428710,
428761,
429543,
},
["Ätzbecken"] = {
428732,
},
["S03 - Ashenvale PvP Event - Alliance Leader Death"] = {
429432,
434436,
434698,
},
["S03 - Ashenvale PvP Event - Horde Leader Death"] = {
429436,
434435,
},
["Flutwellen"] = {
432041,
},
["Rollender Donner"] = {
432129,
452154,
},
["Ehre unter Dieben"] = {
432266,
},
["Statischer Bogen"] = {
433251,
442222,
442223,
442225,
442241,
},
["Stromeruption"] = {
433254,
},
["Nahen des Sturms"] = {
433354,
433559,
},
["Magnetischer Impuls"] = {
433355,
433359,
433363,
433368,
460773,
461156,
461188,
1253371,
},
["Diskombobulierungsprotokoll"] = {
433398,
},
["Strahlungsverbrennung"] = {
433546,
},
["Bestrahlte Wolke"] = {
434165,
434167,
434168,
434948,
},
["Geladen"] = {
441448,
},
["Bestrahlten Glibber beschwören"] = {
434358,
434370,
434371,
434372,
434762,
},
["Toxischer Ausstoß"] = {
434398,
434399,
},
["Schlick"] = {
434433,
434434,
440664,
},
["Strahlenkrankheit"] = {
434724,
438727,
},
["Umgebungsstrahlung"] = {
434725,
434927,
},
["Toxinkraft"] = {
434941,
},
["Hoch wirksame Strahlungsbombe"] = {
443813,
},
["Strahlung?"] = {
436059,
},
["Blutsturm"] = {
436413,
},
["Seele von Stromgarde"] = {
436443,
},
["Blutrindenspalten"] = {
436481,
},
["Verteidigungsprotokoll: Auf Nimmerwiedersehen"] = {
436534,
},
["Zerfetzte Verkabelung"] = {
436825,
436827,
},
["Binärblöker"] = {
436828,
},
["Statisches Vlies"] = {
436829,
436830,
436831,
},
["Ätzender Atem"] = {
437353,
1294601,
},
["Lethargisches Gift"] = {
437390,
437425,
},
["Aasschwarm"] = {
460758,
460761,
460762,
460763,
},
["Kräftigung"] = {
437999,
},
["Stromnetz"] = {
438032,
438078,
438079,
439822,
439823,
439824,
439826,
440636,
440637,
440638,
440639,
440640,
440641,
440642,
440643,
},
["Giftpfeil"] = {
438089,
1263989,
},
["Verschlingen"] = {
438101,
447037,
448824,
},
["Übles Gas"] = {
438130,
438136,
446925,
},
["Gefährlicher Hammer"] = {
438726,
439342,
439343,
},
["Strahlungsbombe"] = {
438730,
439672,
441282,
},
["Toxische Entlüftung"] = {
438732,
440471,
441455,
},
["Hochspannung!"] = {
438735,
440486,
440656,
},
["Zähes Gift"] = {
439471,
},
["Betäubendes Gift"] = {
439472,
},
["Atrophisches Gift"] = {
439473,
},
["Baum des Lebens (Passiv)"] = {
439734,
},
["Einfallsreichtum"] = {
1242688,
},
["Geisterjagd"] = {
440609,
},
["Verzögerter Flügelstoß"] = {
442625,
443827,
443830,
},
["Saat der Erneuerung"] = {
443678,
},
["Smaragdschutz"] = {
443302,
},
["Heilblume"] = {
443464,
},
["Statuenstrahl"] = {
443540,
},
["Effekt von Saat der Erneuerung"] = {
443631,
},
["Ätzender Ausfluss"] = {
443856,
},
["[DNT] Safe zone"] = {
443910,
},
["Luzides Träumen"] = {
445158,
445235,
449422,
},
["Säureschuss"] = {
445517,
},
["In Flammen!!"] = {
445555,
},
["Säureregen"] = {
445571,
445575,
448223,
448246,
},
["Instabiles Fass"] = {
445940,
},
["Schreie der verderbten Ahnen"] = {
446219,
},
["Herabstürzende Felsen"] = {
446265,
446270,
461463,
461466,
},
["Virulenter Atem"] = {
446294,
},
["Rissaufreißendes Gebrüll"] = {
446298,
447280,
447282,
447283,
},
["Dreifachblitz"] = {
446319,
},
["Widerwärtiges Würgen"] = {
446348,
449203,
},
["Belebte Flamme"] = {
446410,
446444,
},
["Zauberschaden erhöhen +9"] = {
446458,
},
["Wehklagen des Träumers"] = {
446468,
},
["Verderbter Atem"] = {
446487,
},
["Verderbnis verbreiten"] = {
446506,
},
["Verseuchter Schuss"] = {
446573,
},
["Ausgedörrte Träume"] = {
446639,
},
["Scharfe Augen"] = {
446703,
},
["Gebrüll des Hains"] = {
446711,
446712,
},
["[DNT] Spawn Nightmare Vines"] = {
447032,
447033,
},
["Statische Ansammlung"] = {
447267,
},
["Gla'sir"] = {
452424,
453009,
453021,
453028,
},
["Rae'lar"] = {
452430,
},
["Aufgedeckte Schwäche"] = {
455868,
},
["Donnerstampfen"] = {
455991,
457614,
459290,
469878,
470103,
},
["Mondsichelkracher"] = {
455994,
457613,
461352,
},
["S03 - Gegenstand - T1 - Schamane - Elementar, Bonus für 4 Teile"] = {
457520,
},
["S03 - Gegenstand - T1 - Schamane - Elementar, Bonus für 6 Teile"] = {
457524,
},
["Kreuzfahrer"] = {
458112,
},
["Erdhügel-Effekt"] = {
458389,
},
["Okkultes Gift I"] = {
458820,
462286,
},
["Sandbombe"] = {
458979,
458996,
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
["Verderbte Tränen"] = {
460509,
460510,
460512,
460514,
460515,
},
["Pilzexplosion"] = {
460560,
},
["Dornenpeitsche"] = {
460658,
},
["Schwache heilende Berührung"] = {
1286951,
},
["Magmalache"] = {
461140,
},
["Totem der irdenen Vitalität"] = {
461300,
},
["Naturgesetz"] = {
463873,
},
["Toxische Lache"] = {
466448,
1215421,
1233911,
1234708,
},
["Wirbelsturmwinde"] = {
466774,
1289941,
},
["Zephyr"] = {
466870,
},
["Segen des Hethiss"] = {
466903,
466909,
},
["Zauberschaden erhöhen 77"] = {
466938,
},
["Sturmböe"] = {
466987,
472870,
},
["Segen von Hir'eek"] = {
467103,
},
["Segen von Shirvallah"] = {
467127,
},
["Sturmgewitter"] = {
467275,
467468,
},
["Götze des Katzenfokus"] = {
470270,
},
["Zauberschaden erhöhen 86"] = {
467432,
},
["Entladung"] = {
467611,
468503,
},
["Geerdeter Blitzschlag"] = {
467810,
},
["Kollateralstich"] = {
467826,
},
["Rolle!"] = {
468195,
468199,
},
["(DNT) Stop Cast"] = {
468509,
},
["(DNT) Go Cast"] = {
468513,
},
["[DNT] Demitrian Summon"] = {
468710,
},
["Entfesselter Sturm"] = {
468782,
},
["Ätzender Schleim"] = {
468925,
},
["Erdsalve"] = {
469057,
},
["Brutlingsgift"] = {
469132,
},
["Krankheitspuffer"] = {
469548,
},
["Liedblumenwiegenlied"] = {
473399,
},
["Segen von Neptulon"] = {
473403,
},
["Bodenlos tief"] = {
474126,
},
["Wirre Gedanken"] = {
474148,
},
["Visionen des Propheten"] = {
474198,
474214,
},
["Genesis"] = {
1213163,
},
["Entschlossenheit der Schlachtwache"] = {
1213241,
},
["Fluch des Verfalls"] = {
1213258,
1213259,
},
["Irdener Schleier"] = {
1220675,
1220678,
},
["Begleiter der Flamme"] = {
1213377,
},
["Gestimmte machtreaktive Scheibe"] = {
1213964,
},
["Entfesselte Innovation"] = {
1213970,
},
["Zauberschaden erhöhen 45 und erhöhte kritische Trefferchance 1%"] = {
1214006,
},
["Divergierende Blitze"] = {
1214440,
},
["Okkultes Gift II"] = {
1214170,
},
["Götze der Gesundheit"] = {
1214290,
},
["Zauberschaden erhöhen 81"] = {
1214376,
},
["Zauberschaden erhöhen 50"] = {
1214377,
},
["Zauberschaden erhöhen 54"] = {
1214379,
},
["Zauberschaden erhöhen 55"] = {
1214380,
1248606,
},
["Zauberschaden erhöhen 61"] = {
1214381,
},
["Zauberschaden erhöhen 62"] = {
1214382,
},
["Zauberschaden erhöhen 63"] = {
1214383,
},
["Zauberschaden erhöhen 65"] = {
1214384,
},
["Zauberschaden erhöhen 67"] = {
1214385,
},
["Zauberschaden erhöhen 69"] = {
1214386,
},
["Zauberschaden erhöhen 70"] = {
1214387,
},
["Zauberschaden erhöhen 82"] = {
1214388,
},
["Giftiger Ausbruch"] = {
1215202,
1220637,
},
["[DNT] Frenzy Ramp"] = {
1215756,
},
["Hunter Pet Healup [DNT]"] = {
1217353,
},
["Eiersackeruption"] = {
1218212,
},
["Tollwütige Raserei"] = {
1218358,
},
["Funguseruption"] = {
1219166,
},
["(DNT) Proximity Check"] = {
1219289,
1219290,
},
["Zauberschaden erhöhen 96"] = {
1219415,
1220666,
},
["Zauberschaden erhöhen 106"] = {
1220635,
},
["Zauberschaden erhöhen 127"] = {
1220738,
},
["Licht"] = {
1254290,
},
["Erdgebunden"] = {
1238289,
},
["Verbesserter Sturmschlag"] = {
1238931,
},
["Untotenzauberschaden erhöhen 61"] = {
1223795,
},
["Erwachen"] = {
1312364,
},
["Blitzschnelle Blüte"] = {
1226035,
},
["Verjüngen"] = {
1226038,
},
["Wilde Verjüngung"] = {
1226046,
},
["Sonnenwoge"] = {
1226105,
},
["Mondwoge"] = {
1226106,
},
["Absolution"] = {
1226500,
},
["Schnellerde"] = {
1227088,
},
["Wellen der Heilung"] = {
1227108,
},
["Lebensfunke"] = {
1227160,
},
["Wilder Riss"] = {
1230123,
},
["Verstrickender Schuss"] = {
1230279,
},
["Oberster Kreuzzügler"] = {
1231126,
},
["Apfel essen"] = {
1231444,
},
["Schnelles Gift"] = {
1231579,
},
["Gezeitenkraft"] = {
1231585,
},
["Zauberschaden erhöhen 169"] = {
1232153,
},
["Zauberschaden erhöhen 157"] = {
1232155,
},
["Zauberschaden erhöhen 144"] = {
1232157,
},
["Großinquisitor"] = {
1232170,
},
["Zauberschaden erhöhen 133"] = {
1232188,
},
["Zauberschaden erhöhen 74"] = {
1232478,
},
["Zauberschaden erhöhen 75"] = {
1232479,
},
["Zauberschaden erhöhen 78"] = {
1232480,
},
["[DNT] Retribution Aura"] = {
1232706,
},
["Donner und Lava"] = {
1233835,
},
["Toxisches Bindemittel"] = {
1233880,
},
["Teufelsholz"] = {
1240694,
1240706,
1240707,
1263985,
},
["Erntefluch"] = {
1242913,
},
["Gelindert"] = {
1252716,
},
["Bergbaufertigkeit"] = {
1265945,
1265947,
},
["Kräuterkundefertigkeit"] = {
1265953,
1265956,
},
["Kürschnerfertigkeit"] = {
1265955,
1265957,
},
["Alptraumhafte Detonation"] = {
1246364,
1246365,
},
["Windstachel"] = {
1248802,
1301968,
},
["Teufelsbesudelte Spucke"] = {
1248947,
},
["Zorn der Vorfahren"] = {
1249012,
},
["Verweilende Teufelskrankheit"] = {
1249033,
},
["Trank des ätzenden Dunstes"] = {
1252543,
},
["Trank des desorientierenden Dunstes"] = {
1252546,
},
["Zauberschaden erhöhen 94"] = {
1251890,
},
["Erhöhte Stärke 20 - Imperiales Set"] = {
1251984,
},
["Erhöhte Beweglichkeit 18 - Imperiales Set"] = {
1251987,
},
["Üble Salve"] = {
1253552,
},
["Fauler Atem"] = {
1253722,
1297653,
},
["Trommel schlagen"] = {
1253916,
1253958,
},
["Aufzug"] = {
1254021,
},
["Stinktierspritzer"] = {
1255938,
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
["(DNT) Mushrooms Visual Aura"] = {
1258381,
},
["Luftwandeln"] = {
1259416,
1308663,
},
["Himmelssicht"] = {
1259686,
},
["Elementarer Segen"] = {
1259688,
},
["Heureka!"] = {
1259812,
1259813,
1259817,
1259821,
1259823,
},
["Windschwall"] = {
1260576,
},
["Faulende Spucke"] = {
1263733,
},
["Windspalter"] = {
1263979,
},
["Überschall"] = {
1264478,
1264479,
1264480,
1264481,
1264482,
},
["Blitzeinschlag"] = {
1268650,
},
["Traumfall"] = {
1269185,
1327341,
},
["Assimilierung"] = {
1269532,
},
["Heimtücke"] = {
1269624,
},
["Seidengrab"] = {
1269632,
1269767,
1269770,
},
["Staubsturm"] = {
1316382,
},
["Kosmischer Zorn"] = {
1270178,
},
["Wurzelgebundene Pein"] = {
1270260,
},
["Smaragdblitzschlag"] = {
1270262,
1296416,
},
["Windschlag"] = {
1270400,
},
["Erdrückende Dornenranken"] = {
1270998,
1271000,
1271001,
},
["Gepeinigter Ausbruch"] = {
1271091,
},
["Vuldren zähmen"] = {
1271102,
},
["Toxin spucken"] = {
1271513,
1303309,
},
["Grausiges Heulen"] = {
1271848,
},
["Quälende Pein"] = {
1271867,
},
["Halaans Geschenk"] = {
1272014,
},
["Sturmsprung"] = {
1272962,
},
["Verband anlegen"] = {
1276047,
1311523,
},
["Eber zähmen"] = {
1277851,
},
["Wolf zähmen"] = {
1278060,
},
["Bär zähmen"] = {
1278061,
},
["Kriecher zähmen"] = {
1280004,
},
["Windschreiter zähmen"] = {
1280044,
},
["Kanalisierungskristall"] = {
1285983,
},
["Heulender Wind"] = {
1286358,
},
["Prismatisches Gebrechen"] = {
1286043,
1288607,
},
["Kraft des Mondes"] = {
1307848,
},
["Blüte"] = {
1288559,
1290041,
1328622,
},
["Smaragdschwäche"] = {
1289126,
},
["Smaragdeinfluss"] = {
1289127,
},
["Astrale Schwäche"] = {
1289131,
},
["Astraler Einfluss"] = {
1289132,
},
["Massiver Insektenschwarm"] = {
1289133,
},
["Himmlische Führung"] = {
1289134,
1289135,
},
["Wilde Führung"] = {
1289138,
1289139,
},
["Bewegungsunfähig"] = {
1312340,
},
["Sigmoidrache"] = {
1291099,
},
["Traumgift"] = {
1291806,
},
["Seuchennova"] = {
1293327,
},
["Farsens Fernsicht"] = {
1293681,
},
["Schweinefäuste"] = {
1293782,
},
["Giftspeer"] = {
1294189,
},
["Giftfalle"] = {
1295579,
},
["Wiederverwertete Energie"] = {
1297672,
},
["Zauberschaden gegen Untote erhöhen 32"] = {
1298518,
},
["Stinkendes Miasma"] = {
1298627,
1298630,
},
["Geschockt"] = {
1299444,
},
["Dämonische Energie"] = {
1302191,
},
["Magnetisieren"] = {
1302357,
},
["Stromschlag"] = {
1302717,
1302718,
},
["Photosynthese"] = {
1302875,
},
["Manaleck"] = {
1303505,
},
["Bollwerk der verlorenen Jahreszeiten"] = {
1306677,
},
["Blitzaura"] = {
1307008,
1307018,
},
["Mal von Ala'ro"] = {
1307370,
},
["Wille des Wurzelbinders"] = {
1307520,
},
["Prisma der Dualität"] = {
1308131,
},
["Vergiftete Klingen"] = {
1308474,
},
["Atem des Verfalls"] = {
1315237,
},
["Fäulnis"] = {
1315449,
},
["Passiver Schaden über Zeit"] = {
1315859,
},
["Geerdeter Elektroschock"] = {
1315996,
},
["Energischer Zorn"] = {
1316680,
},
["Gezeitenglücksbringer"] = {
1317288,
},
["Duftende Runenwaldbrosche"] = {
1318324,
},
["Anpassung der Kreatur-Zaubertrefferchance"] = {
1319206,
},
["Anpassung des Kreatur-Tempos"] = {
1319446,
},
["Wüstenwinde"] = {
1320580,
},
["Windstein reparieren"] = {
1320965,
},
["Daten sammeln"] = {
1320972,
},
["Ausgegrabene Barriere"] = {
1324685,
},
["L70 ETC Earthquake"] = {
1325800,
},
["Blackthornes Schutz"] = {
1326056,
},
["Böses vertreiben"] = {
1328372,
1328373,
1328374,
},
["Arkanum der Bindung"] = {
1314330,
},
["Einsalzen"] = {
1282842,
1282843,
1282844,
},
["Verhexen"] = {
1283409,
},
["Keimen"] = {
1291515,
1291548,
},
["Sporen"] = {
1291516,
},
["Geblendet"] = {
1291554,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
