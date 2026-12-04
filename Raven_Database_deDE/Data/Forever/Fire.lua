local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Feuerball"] = {
1283086,
8400,
8401,
8402,
9053,
9487,
9488,
10148,
10149,
10150,
10151,
11839,
11921,
11985,
12466,
13140,
13375,
14034,
15228,
15242,
15536,
15665,
16101,
16412,
16788,
17290,
18105,
18108,
18392,
19391,
19816,
20420,
20678,
20692,
20714,
20793,
20797,
20808,
20811,
20815,
20823,
21072,
21402,
21549,
22088,
23024,
23411,
24374,
24611,
447546,
1220408,
1231200,
1232762,
1236172,
1244960,
1248131,
1260424,
1261320,
1263473,
1305748,
},
["Feuerschild"] = {
134,
2947,
3052,
3053,
3054,
3055,
8316,
8317,
11351,
11770,
11771,
11966,
11968,
13376,
13377,
18268,
18968,
19626,
19627,
},
["Feuerschild II"] = {
184,
},
["Feuerlauf-Auslöser (DNC)"] = {
269,
},
["Feuerbrand"] = {
348,
4436,
9034,
9275,
11665,
11667,
11668,
11962,
11984,
12742,
12743,
12744,
15505,
15506,
15570,
15661,
15732,
15733,
17883,
18542,
19483,
20153,
20294,
20787,
20800,
20826,
460341,
1219389,
1219425,
1222930,
1222931,
1222933,
1235317,
1282590,
},
["Rechtschaffene Flamme"] = {
1229226,
},
["Schmelzschlag"] = {
15040,
15095,
425339,
},
["Feuerwiderstand"] = {
27533,
28765,
1215509,
},
["Feuerzauberschutz"] = {
8457,
8458,
10223,
10225,
15041,
412214,
412218,
412230,
412231,
412232,
},
["Blutsauger"] = {
462221,
},
["Feuerblitz II"] = {
690,
},
["Leerwandler beschwören"] = {
1322007,
},
["Feuerblitz"] = {
701,
3110,
7799,
7800,
7801,
7802,
9057,
11762,
11763,
14103,
15592,
15598,
18083,
18186,
18187,
20801,
469370,
},
["Höllenfeuer"] = {
711,
1949,
5857,
11681,
11682,
11683,
11684,
},
["Feuerstab"] = {
749,
},
["Feuerstab II"] = {
753,
},
["Feuerelementar"] = {
895,
},
["Geringer Feuersteineffekt"] = {
1054,
},
["Feuerblitz III"] = {
1084,
},
["Feuerblitz IV"] = {
1096,
},
["Inferno"] = {
19698,
22699,
364838,
461088,
461111,
1220927,
},
["Höllenfeuer II"] = {
1124,
},
["Feuer widerstehen"] = {
15123,
},
["Arkaner Geist II"] = {
1450,
},
["Arkaner Geist III"] = {
1451,
},
["Arkaner Geist IV"] = {
1452,
},
["Arkaner Geist V"] = {
1453,
},
["Leuchtfeuer"] = {
462482,
462542,
462545,
462547,
},
["Feuerstab III"] = {
1920,
},
["Feuerstab IV"] = {
1921,
},
["Feuerstab V"] = {
1922,
},
["Totem der Verbrennung"] = {
3599,
6363,
6364,
6365,
10437,
10438,
},
["FIRESTAFF (DND)"] = {
2110,
},
["Flammenstoß"] = {
7101,
8422,
8423,
10215,
10216,
11829,
12468,
16102,
16419,
18399,
18818,
20296,
20794,
20813,
20827,
22275,
24612,
30091,
447547,
1279983,
1279985,
1279987,
1279988,
1279989,
1279990,
1314281,
},
["Feuerschlag"] = {
8412,
8413,
10197,
10199,
13339,
13340,
13341,
13342,
13374,
14145,
15573,
15574,
16144,
20623,
20679,
20795,
20832,
25028,
400616,
400618,
400619,
400620,
400621,
400622,
400623,
1213317,
},
["Göttlicher Stoß"] = {
1231493,
},
["Feuerschild III"] = {
2601,
},
["Feuerschild IV"] = {
2602,
},
["Damage 100 (TEST)"] = {
2653,
},
["Versengen"] = {
2948,
8444,
8445,
8446,
10205,
10206,
10207,
13878,
15241,
17195,
},
["Höllenfeuer III"] = {
2951,
},
["Feuerschuss"] = {
3011,
6979,
6980,
},
["Kev"] = {
3121,
},
["Pionierexplosion"] = {
3204,
},
["Entzünden"] = {
3261,
412538,
412545,
1234540,
},
["Flammenpeitsche"] = {
3356,
18543,
18958,
27655,
462386,
},
["Fackelexplosion"] = {
3602,
},
["Angreifen"] = {
3606,
6350,
6351,
6352,
10435,
10436,
22048,
446358,
},
["Syndikatsbombe"] = {
3718,
},
["Näherungsbombenexplosion"] = {
3822,
},
["Grobes Dynamit"] = {
8333,
9002,
9003,
9004,
9009,
},
["Explodierendes Schaf"] = {
4050,
},
["Detonation"] = {
4043,
9435,
11815,
25099,
436694,
1231313,
},
["Kanonenkugel"] = {
4170,
},
["Feuerregen"] = {
4629,
11677,
11678,
11990,
16005,
19474,
19717,
20754,
24669,
28794,
365188,
365196,
369330,
460692,
460698,
460699,
460700,
469990,
1213451,
1282380,
1282381,
1282383,
1282384,
1282385,
},
["Versengatem"] = {
5010,
},
["Lebendige Flammen"] = {
5113,
},
["Erz schmelzen"] = {
5159,
},
["Flüssiges Metall"] = {
5213,
},
["Explosion"] = {
20038,
20476,
27745,
461099,
462401,
465155,
465727,
1220830,
1231607,
},
["Fanatische Klinge"] = {
5263,
},
["Sengender Schmerz"] = {
5676,
17919,
17920,
17921,
17922,
17923,
},
["Fackelbrand"] = {
5679,
},
["Feuermacht"] = {
11124,
},
["Verbrennung"] = {
11129,
28682,
},
["Südmeerkanonenfeuer"] = {
6252,
},
["Fackelwurf"] = {
6257,
},
["Feurige Verzauberung"] = {
6295,
},
["Feurige Lohe"] = {
6297,
},
["Flammenexplosion"] = {
6305,
464558,
},
["Verwandlungsexplosion"] = {
6345,
},
["Seelenfeuer"] = {
6353,
17924,
},
["Feuerstein herstellen"] = {
6366,
17951,
17952,
17953,
},
["Ashcrombes Teleporter"] = {
6422,
15742,
},
["Skelettminenarbeiterexplosion"] = {
6469,
},
["LeCraft Test Spell"] = {
6560,
},
["Entscheidungsschlag"] = {
455987,
455989,
457191,
457612,
461330,
},
["Wagenexplosion"] = {
6636,
},
["Stichschuss"] = {
6685,
},
["Flammenstachel"] = {
6725,
8814,
},
["Stille"] = {
1224125,
},
["Explosivschuss"] = {
15495,
1213269,
},
["Fassexplosion"] = {
7082,
},
["Feuerschutz"] = {
7230,
7231,
7232,
7234,
},
["Immolate Cumulative (TEST)"] = {
7288,
},
["Feuerleuchten"] = {
1233832,
1233842,
1234862,
1234864,
1236879,
},
["Todesminen-Dynamit"] = {
7395,
},
["Explodieren"] = {
25698,
25699,
26059,
},
["Feuersstoß"] = {
7712,
7714,
7715,
7716,
7717,
7718,
7719,
436445,
468167,
468169,
},
["Inferno-Muschelschale"] = {
7739,
},
["Teleporter"] = {
20534,
20618,
},
["Flammenklinge"] = {
7806,
7807,
7808,
},
["Ragnaros-Gabe"] = {
7891,
},
["Explosivgeschoss"] = {
7896,
},
["Flammen"] = {
7897,
12796,
15643,
19628,
29115,
1252794,
},
["Hitze"] = {
7902,
},
["Dynamit werfen"] = {
7978,
1291692,
1236269,
1294260,
},
["Flächenbrand"] = {
8000,
},
["Waffe der Flammenzunge"] = {
8024,
8027,
8030,
16339,
16341,
16342,
461634,
},
["Waffe der Flammenzunge Proc"] = {
8026,
8028,
8029,
10445,
16343,
16344,
},
["Flammenschock"] = {
8050,
8052,
8053,
10447,
10448,
13729,
15039,
15096,
15616,
16804,
22423,
23038,
1213482,
1222942,
1226963,
1226972,
1245956,
1248000,
},
["Totem des Frostwiderstands"] = {
8181,
10478,
10479,
},
["Totem der glühenden Magma"] = {
8187,
8190,
10579,
10580,
10581,
10585,
10586,
10587,
},
["Totem der glühenden Magma - Passiv"] = {
8188,
10582,
10583,
10584,
},
["Totem der Flammenzunge"] = {
8227,
8230,
8249,
8250,
10521,
10526,
15036,
16387,
},
["Totem der Flammenzunge Proc"] = {
8248,
8253,
10523,
16389,
},
["Lavaschwall-Totem"] = {
8264,
8265,
},
["Lavaschwall-Totem - Passiv"] = {
8266,
},
["Fehlzündung von EZ-Thro-Dynamit"] = {
8332,
23001,
},
["Feuernova"] = {
8349,
8350,
8351,
8443,
8502,
8503,
8504,
8505,
8506,
8507,
8508,
8509,
11306,
11307,
11308,
11309,
11310,
11311,
11312,
11313,
11969,
11970,
12470,
16079,
16635,
17366,
18432,
20203,
20602,
23462,
26073,
408341,
408342,
408343,
408344,
408345,
408423,
408424,
408426,
408427,
408428,
461702,
1248008,
},
["Brennende Hartnäckigkeit"] = {
8383,
},
["Große Zephyriumfehlzündung"] = {
8510,
},
["Kleine Zephyriumfehlzündung"] = {
8511,
},
["Dynamit"] = {
8800,
},
["Bombe"] = {
8858,
9143,
22334,
1318061,
},
["Flammenatem"] = {
8873,
9573,
16390,
16396,
17294,
18435,
20712,
23461,
},
["Fehlfunktion der Raketenstiefel"] = {
8893,
},
["Flammen verstärken"] = {
9482,
},
["Sengende Flammen"] = {
9552,
},
["Flammenpuffer"] = {
9574,
9658,
10452,
16168,
16536,
22433,
22713,
23341,
25651,
25668,
},
["Selbstdetonation"] = {
9575,
},
["Turm der Defias II"] = {
9773,
},
["Turm der Defias III"] = {
9779,
},
["Selbstzerstörung"] = {
9874,
9879,
},
["Angriff der Flammenzunge"] = {
10444,
16368,
29469,
29470,
},
["Implosion"] = {
10451,
},
["Flammensprühen"] = {
10733,
441449,
},
["Seelenzertrümmerung"] = {
10771,
},
["Flammen des Chaos"] = {
10854,
},
["Glut beschwören"] = {
10869,
},
["Brennenden Diener beschwören"] = {
10870,
},
["Flammenspeien"] = {
11021,
},
["Beschleuniger"] = {
11069,
},
["Brennende Seele"] = {
11083,
},
["Flammenwerfen"] = {
11100,
},
["Einschlag"] = {
11103,
12355,
1239832,
},
["Druckwelle"] = {
11113,
1291176,
13019,
13020,
13021,
15091,
15744,
16046,
17145,
17277,
20229,
22424,
23039,
23113,
23331,
25049,
30092,
469161,
1231538,
1235318,
},
["Kritische Masse"] = {
11115,
},
["Pyroschlag"] = {
11366,
12505,
12522,
12523,
12524,
12525,
12526,
17273,
17274,
18809,
20228,
24995,
434443,
460858,
460860,
1236173,
1236291,
},
["Schabenverschiebung"] = {
11391,
},
["TWEEP"] = {
11481,
},
["Feuerballsalve"] = {
11988,
11989,
15243,
15285,
16250,
17203,
22425,
23512,
364895,
462398,
464592,
1222546,
1269457,
},
["Feuerodem"] = {
29387,
29403,
29421,
},
["Feuer-Odem"] = {
12278,
},
["Flamme von Hakkar"] = {
12354,
},
["Goblin-Mörser"] = {
13238,
},
["Goblin-Raketenhelm"] = {
13821,
},
["Hölleneber"] = {
12896,
},
["Rauch-Aura - Bild"] = {
12898,
},
["Goblinscher Drachenwerfer"] = {
13184,
13466,
13479,
21833,
21910,
22739,
22741,
27603,
27604,
1236270,
1236271,
},
["Explosion wieder aufladen"] = {
13239,
},
["Fehlfunktionsexplosion"] = {
13261,
},
["Fehlfunktion"] = {
13319,
},
["Fackel"] = {
13381,
13382,
23202,
},
["Jadefeuer"] = {
13578,
},
["Widerstand - Feuer"] = {
13652,
1248239,
},
["Feuerbrandfalle"] = {
13795,
13797,
14298,
14299,
14300,
14301,
14302,
14303,
14304,
14305,
22910,
1213271,
1230613,
1230633,
1230639,
1230807,
},
["Sprengfalle"] = {
13812,
13813,
14314,
14315,
14316,
14317,
},
["Magmaspritzer"] = {
13879,
13880,
23378,
23379,
},
["Brut von Bael'Gar beschwören"] = {
13895,
},
["Feurige Waffe"] = {
13897,
},
["Feuersturm"] = {
13899,
},
["Feuerexplosion"] = {
13900,
15668,
1294482,
},
["Brennender Teer"] = {
14796,
14797,
},
["Heiliges Feuer"] = {
17140,
17141,
17142,
18165,
18167,
23860,
},
["Angriff"] = {
15037,
},
["Versengen-Totem"] = {
15038,
},
["Mal der Flammen"] = {
15128,
25050,
1331324,
},
["Flammentropfen"] = {
15529,
15538,
},
["Flammenkanone"] = {
15575,
},
["Avatar der Flamme"] = {
15636,
},
["Flammenangriff - Bild"] = {
15650,
},
["Flammenangriff - Bildeffekt"] = {
15651,
},
["Flammenknall"] = {
15743,
},
["Mondleuchtfeuer-Totem"] = {
15787,
},
["Mondleuchtfeuer"] = {
15789,
},
["Drachenodemchili"] = {
15851,
},
["Flammenpuffer-Totem"] = {
15867,
},
["Feuerbrand - Bild - Passiv"] = {
16003,
},
["Fluch der Feuerbrand"] = {
16071,
},
["Brennender verheerter Kadaver"] = {
16146,
},
["Brennendes Fleisch"] = {
16147,
},
["Lava"] = {
16455,
1313252,
},
["Brühschleimer"] = {
16456,
},
["Betäubungsbombe"] = {
16497,
},
["Flammenzorn"] = {
16560,
461152,
461153,
},
["Flammen von Shahram"] = {
16596,
},
["Flammenbruch"] = {
16785,
},
["Großbrand"] = {
16805,
1310512,
16806,
19428,
23023,
461048,
461214,
461215,
461216,
461217,
463537,
},
["Purpurroter Furor"] = {
16843,
16844,
},
["Feuermeer"] = {
23972,
},
["Atem"] = {
17086,
17087,
17088,
17089,
17090,
17091,
17092,
17093,
17094,
17095,
17097,
18351,
18352,
18353,
18354,
18355,
18356,
18357,
18358,
18359,
18360,
18361,
18564,
18565,
18566,
18567,
18568,
18569,
18570,
18571,
18572,
18573,
18574,
18575,
18576,
18578,
18579,
18580,
18581,
18582,
18583,
18584,
18585,
18586,
18587,
18588,
18589,
18590,
18591,
18592,
18593,
18594,
18595,
18596,
18597,
18598,
18599,
18600,
18601,
18602,
18603,
18604,
18605,
18606,
18607,
18609,
18611,
18612,
18613,
18614,
18615,
18616,
18617,
18618,
18619,
18620,
18621,
18622,
18623,
18624,
18625,
18626,
18627,
18628,
21131,
21132,
21133,
21135,
21136,
21137,
21138,
21139,
22267,
1297588,
},
["Verbrühen"] = {
17276,
},
["Kanonenfeuer"] = {
17278,
462361,
1228376,
1228460,
1228463,
1232829,
1233815,
1233834,
1239456,
},
["Brennende Winde"] = {
17293,
},
["Knochenverhüttung"] = {
17445,
},
["Hand von Thaurissan"] = {
17492,
},
["Brennendes Licht"] = {
17667,
},
["Ausbruch"] = {
17731,
18804,
19497,
20527,
461342,
462388,
467194,
467195,
467199,
},
["Katastrophe"] = {
1225972,
},
["Geringer Feuerstein-Angriff"] = {
17809,
},
["Manakosten senken - Feuer"] = {
17904,
},
["Feuerstein-Angriff"] = {
17933,
},
["Großer Feuerstein-Angriff"] = {
17934,
},
["Erheblicher Feuerstein-Angriff"] = {
17935,
},
["Feuersteineffekt"] = {
17936,
},
["Großer Feuersteineffekt"] = {
17940,
},
["Erheblicher Feuersteineffekt"] = {
17942,
},
["Feuersbrunst"] = {
17962,
18930,
18931,
18932,
1293817,
1293818,
},
["Feuerschwall"] = {
18073,
18093,
1293803,
},
["Apokalypse"] = {
18096,
},
["Nachwirkung"] = {
18118,
},
["Brennendes Adrenalin"] = {
18173,
23478,
23619,
23620,
23644,
24701,
367985,
367986,
367987,
368925,
467449,
469261,
},
["Umhang des Feuers"] = {
18374,
},
["Turbogang"] = {
1308733,
},
["Brennender Schatten"] = {
18789,
},
["DIABLO"] = {
18874,
},
["Inferno-Attrappe"] = {
18947,
},
["Panda"] = {
19231,
},
["Smokeys Explosion"] = {
19237,
},
["Lavaatem"] = {
19272,
21333,
444678,
444681,
},
["Ausbrennende Flammen"] = {
19366,
},
["Welkende Hitze"] = {
19367,
},
["Seelenbrand"] = {
19393,
},
["Verbrennen"] = {
23308,
23309,
412758,
429838,
462400,
1293228,
1293812,
1293813,
},
["Magmaspucke"] = {
19449,
19450,
460848,
461144,
461146,
},
["Magmafesseln"] = {
19496,
},
["Feuerkegel"] = {
19630,
},
["Rüstungsschmelze"] = {
19631,
460890,
},
["Feuerblüte"] = {
19637,
},
["Pyroklasmus-Sperrfeuer"] = {
19641,
462395,
},
["Mana entzünden"] = {
19659,
19665,
},
["Elementarfeuer"] = {
20564,
},
["Ragnaros beschwören"] = {
19774,
},
["Inspirieren"] = {
19779,
},
["Hand von Ragnaros"] = {
19780,
},
["Flammenspeer"] = {
19781,
461139,
461142,
461143,
461189,
1236884,
},
["Vernichten"] = {
19811,
},
["Feuernova - Bild"] = {
19823,
},
["Ragnaros heilen"] = {
19952,
},
["Einhüllende Flammen"] = {
20019,
20021,
},
["Kugelexplosionseffekt"] = {
20037,
},
["Lebende Bombe"] = {
20475,
400613,
400614,
461090,
461105,
462402,
465725,
},
["Armageddon"] = {
20479,
461123,
461863,
},
["Massiver Ausbruch"] = {
20483,
},
["Intensive Hitze"] = {
20532,
20533,
20676,
21155,
1309071,
1309072,
},
["Spaßbombe"] = {
20547,
},
["Magmaschlag"] = {
20565,
},
["Zorn des Ragnaros"] = {
20566,
},
["Ragnaros Auftauchen"] = {
20568,
},
["Superheiße Flammen"] = {
20570,
},
["Sengpfeil"] = {
20688,
429821,
},
["Trennungsangst"] = {
21095,
23492,
},
["Lavaeruption"] = {
21158,
408490,
408491,
434523,
469320,
1238299,
1238300,
1238373,
1238376,
1297431,
1326047,
},
["Betäubungsbombenangriff"] = {
21188,
},
["Waffenschmelze"] = {
21387,
21388,
},
["Schredderrüstungsschmelze"] = {
21559,
},
["Hausbrand"] = {
21650,
},
["Lavaschild"] = {
21857,
21858,
},
["Testing Totem"] = {
22047,
},
["Testing Totem Passive"] = {
22049,
},
["Erhitztes Erdreich"] = {
22191,
22192,
22193,
22194,
22195,
22196,
22197,
22198,
22199,
22200,
22201,
22202,
},
["Aura der Unterdrückung"] = {
22247,
367427,
},
["Odem"] = {
22268,
},
["Brutkraft: Rot"] = {
22284,
22558,
},
["Brutkraft: Schwarz"] = {
22312,
22560,
},
["Aura der Flammen"] = {
22436,
},
["Mal der Detonation"] = {
22438,
22439,
},
["Wachsende Flammen"] = {
22442,
1275553,
},
["Landminen Explosion"] = {
22498,
},
["Schattenflamme"] = {
22972,
22975,
22976,
22977,
22978,
22979,
22980,
22981,
22982,
22983,
22984,
22985,
22986,
426320,
426325,
1219429,
1228049,
},
["Apo Mekhanes Theos"] = {
22694,
},
["Inferno Effekt"] = {
22703,
},
["Feuerverwundbarkeit"] = {
22959,
},
["Wärmende Flammen"] = {
23040,
},
["Brutgebrechen: Rot"] = {
23155,
23168,
},
["Ritualkerzenaura"] = {
23226,
},
["Fleisch entzünden"] = {
23315,
23316,
1234347,
},
["Verdorbenes Totem der Feuernova"] = {
23419,
},
["Transporterfehlfunktion"] = {
23449,
},
["Großer Freudenfeuerschaden"] = {
23485,
},
["scaler test"] = {
23618,
},
["Flüssiges Feuer werfen"] = {
23970,
},
["Flüssiges Feuer beschwören"] = {
23971,
},
["Instabile Substanz"] = {
24024,
},
["Verdorbenes Blut"] = {
460770,
460771,
},
["Meteor"] = {
24340,
26558,
28884,
364844,
460883,
462582,
462778,
462779,
462780,
463661,
1231946,
1231947,
1231948,
1231950,
1231951,
1231952,
1231953,
1231969,
1238787,
},
["Teufelsfeuer"] = {
24530,
},
["Traumnebel"] = {
367723,
},
["Bestrafung des Abyss"] = {
24803,
},
["Höllenbestienfeuer"] = {
24826,
},
["Murlocbaby"] = {
24984,
},
["Geisterriss"] = {
25002,
},
["Mörser"] = {
25003,
},
["Alptraumgegenstand werfen"] = {
25004,
},
["MG-Turm aktivieren"] = {
25026,
},
["Flammenwerfer"] = {
25027,
25029,
1223461,
1223462,
},
["Widerstand - Großer Feuerwiderstand"] = {
25068,
},
["Widerstand - Großer Naturwiderstand"] = {
25069,
},
["Murlocbabytanz"] = {
25165,
},
["Frostgrab"] = {
367718,
},
["Fiery Death DND"] = {
25170,
},
["Feuerschwäche"] = {
25177,
},
["Frostschwäche"] = {
25178,
},
["Große Feuermacht"] = {
26276,
},
["Splitter des gefallenen Sterns"] = {
1214223,
},
["Fluch des Elementarlords"] = {
26977,
},
["Totem der Feuernova"] = {
27623,
},
["Landmine regelmäßig"] = {
27999,
},
["Landminenauslöser"] = {
28000,
},
["Kraftwoge"] = {
415100,
},
["Blitzschlag von Thadius"] = {
28136,
},
["Berührung des Flammenschockers"] = {
28329,
},
["Rache des Flammenschockers"] = {
28323,
},
["Feuerbrand des Flammenschockers - sichtbar"] = {
28330,
},
["Reinigende Flammen"] = {
28859,
29137,
},
["Rechtschaffenes Feuer"] = {
28882,
1228267,
},
["Meister der Elemente"] = {
29074,
},
["Feuriges Festgebräu"] = {
29221,
},
["TEST Scorch"] = {
29515,
},
["Damage Bonfire (DND)"] = {
29831,
},
["Kristallstaubmörser"] = {
31364,
},
["Haustiertauchen"] = {
42598,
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
["Vulkanische Unruhe"] = {
1236152,
1236157,
},
["Kernhund beschwören"] = {
461266,
},
["Lebende Ablagerung"] = {
364820,
364842,
461098,
461103,
},
["Meteor rufen"] = {
364847,
},
["Rain of Fire"] = {
365100,
365128,
},
["Rubinblitz"] = {
366831,
},
["Rubinatem"] = {
366907,
366908,
366910,
367840,
},
["Rubinflammen"] = {
366909,
},
["Feuer"] = {
1290047,
},
["Flammenfleck"] = {
367686,
367688,
367692,
367717,
},
["Schattenflammenblitz"] = {
367708,
367710,
},
["Verderbter Schuss"] = {
367890,
},
["Unterdrückungsmaschine zerstören"] = {
368156,
},
["Brandmal der Flamme"] = {
368520,
},
["Überhitzen"] = {
436743,
},
["Aufwärmen"] = {
400624,
400625,
},
["Frostfeuerblitz"] = {
401502,
1237312,
1237313,
},
["Lebende Flamme"] = {
401556,
401558,
},
["Fortgeschrittener Schutzzauber"] = {
412115,
428738,
},
["Erhitzen"] = {
401981,
469865,
},
["Chaosblitz"] = {
403629,
},
["See des Feuers"] = {
403650,
},
["Sintflutartiger Regen"] = {
405360,
},
["Lavapeitsche"] = {
408507,
},
["Feuerfontäne"] = {
412286,
},
["Zaubermacht"] = {
412322,
},
["Sonnenfeuer"] = {
1280669,
},
["Verderbtes Schmelzfurortotem"] = {
414791,
414900,
414901,
419636,
},
["Verderbter Schmelzfuror"] = {
414907,
414908,
},
["Geistige Gewandtheit"] = {
415140,
},
["Brennen"] = {
425226,
454042,
1213915,
1213916,
1221325,
1227180,
1298896,
},
["Schleichender Nachtmahr"] = {
420850,
420861,
},
["Böswilliger Kuchen"] = {
421268,
421276,
},
["Willkürlicher Ausbruch"] = {
423253,
},
["Chronostatische Bewahrung"] = {
436516,
436517,
443369,
},
["Feuerschadensprüfung"] = {
425225,
},
["Zerlegen"] = {
435467,
442206,
},
["Fettpelz"] = {
425893,
},
["Anrufung"] = {
426245,
426331,
},
["Flamme"] = {
426311,
},
["Feuerbrandaura"] = {
427725,
427726,
461053,
461054,
469357,
1219390,
1234545,
},
["Glühende Rüstung"] = {
428741,
428743,
},
["Qualfeuerblitz"] = {
428878,
},
["Ritualopfer"] = {
432106,
},
["Feuriges Malheur"] = {
435205,
},
["Feuriges Malheur (Frostabsorption)"] = {
435206,
},
["Höllenbestieneinschlag"] = {
436479,
},
["Verteidigungsprotokoll: Auf Nimmerwiedersehen"] = {
436534,
},
["Ritzelfeueratem"] = {
436817,
},
["Schlackenglut"] = {
436822,
436823,
},
["Aasschwarm"] = {
460759,
460760,
462999,
},
["Höllenbestie beschwören"] = {
437933,
1231906,
1328069,
},
["Höllische Präsenz"] = {
437840,
1231897,
},
["Ritzelfeuerschlag"] = {
438683,
438704,
439154,
},
["Ritzelfeuer"] = {
438710,
440014,
441281,
},
["Brandbombe"] = {
438717,
438718,
438859,
1233955,
1233964,
1233987,
1234039,
1234046,
1234048,
1234055,
1234056,
1234213,
1234214,
1234306,
1234307,
1234354,
1234355,
1234852,
1234856,
1234863,
1234866,
1235703,
},
["Dezimierung"] = {
440870,
440873,
},
["Mal des Chaos"] = {
440895,
},
["Höllenlasso"] = {
1312052,
},
["Feuerfeld"] = {
445552,
469622,
},
["In Flammen!!"] = {
445555,
469624,
},
["Ausgedörrte Träume"] = {
446639,
},
["Sengender Blick"] = {
446702,
},
["Segen des Feuers"] = {
453085,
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
["Nobel"] = {
456400,
},
["Feuertrance"] = {
457558,
},
["Seelenfeuer!"] = {
457643,
},
["Tim's Test Fireball"] = {
458819,
},
["Glühende Hitze"] = {
461346,
},
["Rückholerfehlfunktion"] = {
459164,
},
["Zerstörung des Vernichters"] = {
460399,
461761,
461773,
462160,
462161,
462222,
462223,
462224,
462225,
462226,
},
["Nethernova"] = {
460401,
},
["Kerosinkick"] = {
462258,
462260,
},
["Chaosbeil"] = {
460408,
},
["Herz der Glut"] = {
462687,
},
["Flammenwall"] = {
461022,
},
["Tobende Eruption"] = {
461056,
},
["Versengende Fesseln"] = {
461874,
461875,
461888,
},
["Feuerlache"] = {
461062,
461798,
461812,
462272,
462273,
462274,
1310497,
},
["Widerstand - Hydraxianische Krönung"] = {
461127,
},
["Magmalache"] = {
461133,
461140,
},
["Ausbruch!"] = {
461203,
461205,
462569,
},
["Der Geschmolzene Kern"] = {
461228,
461230,
},
["Schattenflammenfuror"] = {
461252,
},
["S03 - Geschmolzener Kern - Alternative Feuerwiderstandsaura"] = {
461283,
},
["Totem des wütenden Feuers"] = {
461297,
},
["Diener der Flamme und Schuppe"] = {
464591,
},
["Sengende Wunden"] = {
466195,
},
["Rauch"] = {
466647,
},
["Kris's Test Spell"] = {
467055,
},
["Drachenodem"] = {
1220410,
1220411,
},
["Leere"] = {
467345,
},
["Zwielicht"] = {
467361,
},
["Lauffeuer"] = {
467489,
},
["Heimtückischer Stoß"] = {
468076,
},
["Feuersalve"] = {
469055,
},
["Blitzsalve"] = {
469058,
},
["Prismatischer Blitz"] = {
469059,
},
["Wichtelvergnügen"] = {
469222,
},
["Loderatem"] = {
469259,
470016,
470017,
470018,
470026,
},
["[DNT] Magma Charge"] = {
469486,
},
["[DNT] Magma Missile"] = {
469487,
},
["[DNT] Magma Shock"] = {
469489,
},
["Explosive Sandfalle"] = {
473496,
},
["Obsidianspitze"] = {
1213941,
1214069,
1214115,
},
["Fackel testen"] = {
1217158,
},
["Unerträgliche Hitze"] = {
1217775,
1217868,
},
["Flammenwirbel"] = {
1219387,
1219388,
},
["Reißen der Verdammten"] = {
1219420,
},
["Flammenkranz"] = {
1220431,
1220441,
1220829,
},
["Brennende Netze"] = {
1222097,
},
["Brandkugel"] = {
1222702,
1222709,
1222771,
},
["Infernaler Einschlag"] = {
1222774,
},
["Brandeinschlag"] = {
1222775,
1222776,
1222777,
},
["Licht"] = {
1222932,
1222950,
},
["Feurige Überreste"] = {
1222938,
1222939,
1222941,
},
["Brandbrocken"] = {
1222943,
},
["Geschmolzener Brocken"] = {
1222944,
},
["Geschmolzene Überreste"] = {
1222945,
},
["Explosive Schale"] = {
1228165,
1228170,
1228339,
1228444,
1228457,
1228467,
1228493,
},
["Brennendes Pech"] = {
1228495,
},
["Brandöl"] = {
1228503,
1228509,
},
["Göttlicher Großbrand"] = {
1229372,
1229397,
},
["Todesurteil"] = {
1229508,
},
["Zorn des Kreuzzugs"] = {
1230145,
},
["In Brand setzen"] = {
1230242,
},
["Verlöschendes Licht"] = {
1230270,
},
["Einstürzende Kathedrale"] = {
1230509,
1230510,
1230511,
1230512,
1236655,
1236656,
1236675,
},
["Feurige Eruption"] = {
1230637,
},
["Blutflamme"] = {
1230716,
1230809,
},
["Geschmolzene Ausrüstung"] = {
1230990,
1235322,
},
["Verzauberter Angriff"] = {
1230996,
1235321,
},
["Geschmolzener Verfall"] = {
1230997,
},
["Geschmolzener Überrest"] = {
1230998,
1231000,
},
["Geschmolzenes Becken"] = {
1231133,
1231282,
1231376,
},
["Flügeldrachenatem"] = {
1231248,
1231249,
},
["Fackel schwingen"] = {
1231293,
},
["Fackel werfen"] = {
1231297,
},
["Entflammt"] = {
1231301,
},
["Göttliche Blitze"] = {
1231487,
},
["Göttliches Mal"] = {
1231500,
},
["Schmelzpunkt"] = {
1231561,
},
["Aschewelle"] = {
1231618,
1231654,
},
["Flammen der Roten"] = {
1231625,
},
["Scharlachrote Pfeile"] = {
1231669,
},
["Mörserkampf"] = {
1231703,
1231704,
1231707,
1233016,
},
["Befleckter Atem"] = {
1231993,
},
["Glühender Ausstoß"] = {
1232018,
},
["Purpurfackel"] = {
1232097,
1237171,
},
["Ehrgeiz"] = {
1232043,
},
["Caladschneide"] = {
1232323,
1232326,
1232718,
},
["Strahlende Salve"] = {
1232761,
},
["Hagelkorn"] = {
1232764,
},
["Scharlachroter Pfeil"] = {
1232840,
},
["Strahlende Geschosse"] = {
1233078,
1233079,
},
["Feuerstrom"] = {
1233570,
1233571,
1233625,
},
["Scharlachroter Griff"] = {
1233847,
},
["In Flammen!"] = {
1234825,
},
["Explosives Schaf"] = {
1236268,
},
["Explosives Geschoss"] = {
1237323,
1237324,
},
["Teufelsholz"] = {
1240694,
1240707,
},
["Sonneneruption"] = {
1242871,
},
["Schwelender Schlag"] = {
1243974,
},
["Flammenblitze"] = {
1244896,
},
["Flammengebrüll"] = {
1245130,
},
["Instabile Energiezelle"] = {
1251362,
},
["Fehlzündung"] = {
1251364,
},
["Trocknen"] = {
1251791,
},
["Fauler Atem"] = {
1297653,
},
["Wilde Detonation"] = {
1254518,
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
["Stock verbrennen"] = {
1260464,
},
["Zeug verbrennen"] = {
1260618,
},
["MRN Test Spell"] = {
1265376,
},
["Flammenschlag"] = {
1269434,
},
["Verzaubert"] = {
1270781,
},
["Kanalisierungskristall"] = {
1285835,
},
["Wärme"] = {
1289378,
},
["Feurigen Assistenten beschwören"] = {
1291218,
},
["Zephyriumsprengpulver"] = {
1291346,
},
["Sengen"] = {
1291570,
},
["Feuerrülps"] = {
1291662,
},
["Hydrastoß"] = {
1292738,
},
["Folter"] = {
1293429,
},
["Gefoltert"] = {
1293451,
},
["Dämonisches Brandmal"] = {
1293696,
1293698,
},
["Brennende Klinge"] = {
1294269,
},
["Feurige Waffen"] = {
1294270,
},
["Verbrenner"] = {
1294537,
},
["Lieferbot von Everlook"] = {
1295633,
},
["Drucknova"] = {
1298428,
},
["Waffe entzünden"] = {
1298437,
1298438,
},
["Explosiver Runensplitter"] = {
1298856,
1299013,
1299048,
},
["Gefrierbrand"] = {
1300130,
},
["Entfachen"] = {
1300782,
},
["Entzündlich"] = {
1301928,
},
["Die Flammen kanalisieren"] = {
1302347,
},
["Totem des Lavaschwalls"] = {
1302351,
1302352,
},
["Bollwerk der verlorenen Jahreszeiten"] = {
1306675,
},
["Yjn'raathma, Schwert der stillen Winde"] = {
1306934,
},
["Linker Hauer von Umbrinoth"] = {
1309321,
},
["Rechter Hauer von Umbrinoth"] = {
1309323,
},
["Erneuernde Flammen"] = {
1314415,
},
["Passiver Schaden über Zeit"] = {
1315859,
},
["Kleine Bombe"] = {
1318031,
},
["Große Bombe"] = {
1318068,
},
["Riesige Bombe"] = {
1318121,
},
["Anpassung der Kreatur-Zaubertrefferchance"] = {
1319206,
},
["Anpassung des Kreatur-Tempos"] = {
1319446,
},
["Feuerteich"] = {
1326144,
1326146,
},
["Feuergefährten beschwören"] = {
1267194,
},
["Sengende Schuppen"] = {
1271604,
},
["Feurige Krallen"] = {
1287756,
},
["Energetisiert"] = {
1290510,
1290511,
1290512,
1290513,
},
["Hitzestrahlung"] = {
1310266,
1310267,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
