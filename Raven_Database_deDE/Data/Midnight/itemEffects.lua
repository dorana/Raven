local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Todesberührung"] = {
5,
},
["Selbstmord"] = {
7,
},
["Manasauger"] = {
386886,
},
["Betäuben"] = {
56,
17308,
23454,
308811,
},
["Tempo"] = {
2379,
13533,
14530,
21165,
28507,
44484,
44598,
60609,
74193,
74198,
74199,
107983,
107984,
107987,
107989,
109710,
109712,
109743,
109745,
109775,
109777,
109788,
109790,
109803,
109805,
144238,
165531,
245705,
},
["Unsichtbarkeit"] = {
11392,
155167,
168223,
175833,
},
["Frontkämpfer"] = {
395117,
},
["Ausweichen"] = {
13931,
25086,
44489,
46594,
},
["Zerstückeln"] = {
70813,
310689,
},
["Sturmangriff"] = {
33996,
60606,
60616,
},
["Frostblitz"] = {
13439,
144251,
},
["Verwandlung"] = {
28271,
61025,
61305,
61721,
61780,
126819,
161353,
161354,
161355,
277787,
277792,
389324,
391622,
460392,
},
["Frostnova"] = {
363355,
397236,
397237,
397238,
},
["Auge von Kilrogg"] = {
145731,
},
["Langsamer Fall"] = {
12438,
220485,
},
["Feuerball"] = {
133,
10578,
13438,
16413,
16415,
18082,
18199,
21162,
49512,
},
["Feuerschild"] = {
11350,
},
["Verderbnis"] = {
13530,
16985,
17510,
18656,
},
["Verteidigung"] = {
3220,
13635,
},
["Skelett beschwören"] = {
17490,
69206,
},
["Gebietstod (TEST)"] = {
265,
},
["Feuerbrand"] = {
21142,
144317,
211918,
},
["Erdschild"] = {
377874,
},
["Trinken"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
27089,
29007,
34291,
43154,
43182,
43183,
43706,
52911,
74431,
80166,
80167,
94468,
105209,
105221,
105232,
113703,
118358,
148922,
160599,
192001,
192128,
201312,
206548,
206807,
215753,
225738,
227227,
236393,
236817,
236819,
236820,
236823,
236824,
236825,
236826,
236827,
236879,
262568,
274913,
274914,
303634,
303680,
314646,
348436,
394350,
396919,
396920,
452382,
452384,
1269919,
1290929,
1291791,
1291831,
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
5005,
5006,
5007,
6410,
7737,
10256,
10257,
18229,
18230,
18232,
18233,
18234,
22731,
24005,
24707,
24800,
24869,
25660,
27094,
29008,
29073,
32112,
33253,
33255,
33258,
33260,
33262,
33264,
33266,
33269,
33725,
35270,
35271,
40543,
40768,
41030,
43180,
43763,
43777,
45548,
46683,
46812,
46898,
53283,
58886,
61874,
64056,
65418,
65419,
65420,
65421,
65422,
71068,
71071,
71073,
71074,
80168,
80169,
87544,
87566,
87567,
87568,
87570,
87571,
87572,
87573,
87577,
87584,
87586,
87587,
87588,
87594,
87595,
87597,
87599,
87601,
87602,
87604,
87636,
87637,
104235,
105233,
108029,
108033,
108034,
114726,
160598,
182080,
185785,
191876,
192000,
192126,
213306,
213392,
215752,
217878,
225737,
226803,
226806,
227229,
254065,
262265,
262569,
274910,
274911,
276030,
281605,
281606,
314648,
348439,
359070,
369156,
369159,
396917,
410668,
427553,
452276,
452319,
455289,
1269922,
1286535,
1290925,
1290926,
1291822,
1291825,
1291827,
1291838,
1291839,
1291840,
1291841,
1291842,
1291843,
1291844,
1291845,
1291847,
1291848,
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
28499,
33511,
33522,
41617,
41618,
43186,
78990,
105709,
},
["Heiltrank"] = {
439,
440,
441,
2024,
4042,
17534,
28495,
41619,
41620,
43185,
53670,
78989,
105708,
139493,
388620,
1251230,
},
["Braunes Pferd"] = {
458,
},
["Grauer Wolf"] = {
459,
},
["Dornen"] = {
15438,
429001,
},
["Schimmel"] = {
16083,
},
["Rappe"] = {
470,
},
["Palomino"] = {
16082,
},
["Schecke"] = {
472,
},
["Fluch aufheben"] = {
192438,
},
["Erlernen"] = {
483,
55884,
152461,
155868,
155870,
155872,
156520,
156521,
156522,
156523,
156524,
156769,
161384,
161386,
161387,
161388,
161389,
161390,
161391,
161392,
161787,
161788,
161825,
161854,
161855,
161856,
161857,
161996,
161997,
162001,
162002,
162003,
162005,
162006,
162007,
162008,
162009,
162010,
162012,
162013,
162014,
162015,
162016,
162017,
162018,
162019,
162020,
162021,
162022,
162023,
162024,
162025,
162030,
162031,
162032,
162033,
162034,
162035,
162036,
162037,
162038,
162039,
162040,
162041,
162042,
162043,
162044,
162045,
162046,
162047,
162048,
162049,
162050,
165730,
171206,
171210,
171211,
171212,
171213,
171214,
171215,
171216,
171217,
171218,
171219,
171220,
171544,
171546,
171547,
185609,
186228,
186230,
186231,
186232,
186233,
213820,
341427,
354484,
397825,
397826,
409007,
412282,
425955,
469627,
},
["Läutern"] = {
190608,
},
["Magiebannung"] = {
16908,
},
["Wasserwandeln"] = {
11319,
391890,
},
["Schwarzer Wolf"] = {
64658,
},
["Roter Wolf"] = {
16080,
},
["Waldwolf"] = {
580,
},
["Winterwolf"] = {
581,
},
["Heilige Pein"] = {
13519,
},
["Verblassen"] = {
12685,
},
["Schwache Verteidigung"] = {
673,
},
["Schattenblitz"] = {
7617,
7619,
13480,
14106,
18138,
18205,
18214,
18217,
29626,
69211,
69212,
144246,
144250,
144258,
144268,
144271,
144272,
144320,
},
["Wichtel beschwören"] = {
188728,
},
["Teufelsjäger beschwören"] = {
691,
8176,
8712,
},
["Leerwandler beschwören"] = {
697,
7728,
9221,
9222,
25112,
30208,
317536,
},
["Schlaf"] = {
700,
1090,
9160,
},
["Fluch der Schwäche"] = {
8552,
},
["Sukkubus beschwören"] = {
712,
8674,
9223,
9224,
},
["Pulverisieren"] = {
379492,
},
["Gift"] = {
13518,
16400,
16401,
17330,
18077,
18197,
18208,
38615,
144248,
144265,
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
27030,
27031,
45543,
45544,
51809,
51827,
74553,
74554,
74555,
102694,
102695,
161255,
170401,
202850,
202852,
221409,
232495,
267198,
267199,
310944,
310945,
410220,
430836,
462162,
462167,
1229384,
1293411,
},
["Verwunden"] = {
13318,
17153,
17504,
18078,
18200,
144263,
144264,
472175,
},
["Verjüngung"] = {
8070,
93932,
},
["Rückzug"] = {
361151,
396706,
441303,
441304,
},
["Inbrunst"] = {
806,
},
["Naturwiderstand"] = {
243815,
},
["Grüntee"] = {
833,
},
["Gezeitenglücksbringer"] = {
835,
},
["Spalten"] = {
146136,
148233,
},
["Schildwall"] = {
372406,
},
["Taschendiebstahl"] = {
192986,
},
["Opferung"] = {
140271,
},
["Kettenheilung"] = {
1064,
},
["Höllenbestie beschwören"] = {
182831,
},
["Kritischer Treffer"] = {
165540,
},
["Kaltauge"] = {
1139,
},
["Joe's God Mode"] = {
1234,
},
["Zerschmettern"] = {
454609,
454683,
454684,
454685,
},
["Wildtiere aufspüren"] = {
210065,
},
["Laden"] = {
1538,
},
["Leuchtfeuer"] = {
10113,
183685,
},
["Benommen"] = {
13496,
},
["Verstohlenheit"] = {
25083,
70456,
1224598,
},
["Entschärfen"] = {
278927,
},
["Verschwinden"] = {
131364,
361061,
397209,
397301,
397302,
441490,
441491,
},
["Raketenschlag"] = {
1940,
},
["Höllenfeuer"] = {
376361,
397667,
397669,
397671,
},
["Blinzeln"] = {
361137,
427053,
436455,
439081,
},
["Kopfschuss"] = {
201360,
},
["Heilung"] = {
10577,
14053,
59195,
62352,
181867,
1223190,
},
["Flammenstoß"] = {
18816,
145727,
},
["Gegenzauber"] = {
29443,
},
["Besserung"] = {
74195,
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
["Hurtigkeitstrank"] = {
2335,
},
["Elixier der Sprachen"] = {
2336,
},
["Löwenstärke"] = {
2367,
278819,
},
["Verjüngungstrank"] = {
2370,
22729,
28517,
53761,
78992,
},
["Schwache Beweglichkeit"] = {
2374,
7779,
7867,
13419,
},
["Schwache Seelenstärke"] = {
2378,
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
["Westfalleintopf"] = {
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
["Schildblock"] = {
394809,
},
["Bergbau"] = {
13612,
},
["Mineraliensuche"] = {
2580,
},
["Schock"] = {
26415,
},
["Geisterwolf"] = {
361620,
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
["Werfen"] = {
44012,
291514,
291624,
291784,
291786,
295851,
298979,
303328,
320670,
324357,
353878,
359951,
361739,
364685,
399007,
448217,
},
["Eberrippchen in Biersauce"] = {
2795,
},
["Klinge schärfen"] = {
2828,
29452,
29453,
},
["Klinge schärfen II"] = {
2829,
},
["Klinge schärfen III"] = {
2830,
},
["Rüstungsset anbringen"] = {
2831,
2832,
2833,
10344,
19057,
32397,
44968,
50906,
50909,
78165,
324064,
324068,
},
["Leichtes Leder"] = {
163206,
},
["Besänftigen"] = {
32599,
32641,
35352,
},
["Sprinten"] = {
427030,
436458,
439083,
},
["Schießen"] = {
262125,
302571,
},
["Entdecken"] = {
205253,
216767,
},
["Stalvans Fluch"] = {
13524,
},
["Feuerblitz"] = {
9233,
13442,
18086,
18833,
23267,
},
["Stumpfe Waffe verstärken"] = {
3112,
3113,
3114,
9903,
16622,
34339,
},
["Parieren"] = {
27946,
},
["Frostatem"] = {
261558,
},
["Eisiger Griff"] = {
278542,
},
["Geringe Beweglichkeit"] = {
3160,
13637,
13882,
},
["Ogerstärke"] = {
3164,
},
["Weisheit"] = {
3166,
47899,
},
["Unverwundbarkeit"] = {
3169,
},
["Trank der Genesung"] = {
3174,
},
["Begrenzter Unverwundbarkeitstrank"] = {
3175,
},
["Starkes Trollblutelixier"] = {
3222,
},
["Elixier der Ogerstärke"] = {
3188,
},
["Schwaches Trollblut"] = {
3219,
},
["Erhebliches Trollblutelixier"] = {
3223,
3451,
},
["Elixier der schwachen Beweglichkeit"] = {
3230,
},
["Binden"] = {
281423,
},
["Tödlicher Bronzepoignard"] = {
3295,
},
["Mächtiger Eisenhammer"] = {
3297,
},
["Kupferkettenweste"] = {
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
},
["Trank trinken"] = {
220939,
},
["Netherdrache"] = {
3363,
},
["Öffnen"] = {
3366,
6478,
6658,
8917,
39220,
39264,
45137,
54530,
91261,
103864,
117500,
144528,
171051,
178134,
181952,
208057,
227022,
229273,
231932,
242113,
242317,
242318,
242319,
242320,
242321,
242322,
243126,
243127,
243128,
243131,
243132,
243133,
243134,
243135,
246755,
246756,
246757,
246758,
246759,
246760,
246761,
246762,
249084,
249085,
249086,
249087,
249088,
249090,
249091,
252080,
253747,
253748,
254385,
254386,
257232,
257630,
257631,
257632,
257633,
257634,
257635,
257636,
257637,
257638,
257639,
263148,
263149,
263150,
263151,
263152,
263153,
263154,
263155,
263156,
263157,
291198,
303579,
307596,
308036,
310142,
318045,
328630,
328634,
328635,
329997,
334725,
340291,
344498,
351857,
355192,
355776,
356030,
356539,
358761,
361695,
361696,
361697,
361698,
361699,
361700,
361702,
361703,
361704,
361705,
361707,
361839,
361864,
363989,
368069,
368089,
368090,
368092,
368093,
368094,
368095,
368096,
368098,
368099,
368100,
368867,
368920,
368921,
376196,
376635,
376808,
383606,
393518,
393536,
398409,
404574,
405669,
405674,
405680,
405682,
405683,
405684,
405687,
409451,
412574,
412740,
421833,
421860,
421862,
426196,
426293,
432479,
438787,
439051,
440078,
440081,
445454,
457036,
465320,
467241,
467260,
1237086,
1260504,
1265461,
1268983,
1289856,
1293532,
1307536,
1308284,
1313734,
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
},
["Wandernde Seuche"] = {
184983,
},
["Schattenöl"] = {
3449,
3594,
},
["Elixier der Seelenstärke"] = {
3450,
3593,
},
["Elixier der Entdeckung geringer Unsichtbarkeit"] = {
3453,
},
["Frostöl"] = {
3454,
3595,
55647,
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
},
["Grüne Eisenschultern"] = {
3504,
},
["Goldene Schuppenschultern"] = {
3505,
},
["Goldene Schuppengamaschen"] = {
3507,
},
["Goldener Schuppenkürass"] = {
3511,
},
["Polierte Stahlstiefel"] = {
3513,
},
["Goldene Schuppenstiefel"] = {
3515,
},
["Teleport: Sturmwind"] = {
89157,
197107,
1221359,
1221360,
},
["Teleport: Orgrimmar"] = {
89158,
197104,
1221356,
1221357,
},
["Teleport: Dalaran"] = {
54406,
220989,
223352,
239570,
240913,
},
["Fackelexplosion"] = {
354872,
354884,
},
["Segen des Heiligen Quells"] = {
3591,
},
["Leiden heilen"] = {
3592,
},
["Totem der Verbrennung"] = {
3599,
},
["Yennikus Befreiung"] = {
3607,
},
["Fokussieren"] = {
3678,
},
["Geringe Unsichtbarkeit"] = {
3680,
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
},
["Wächterlederarmschienen"] = {
3777,
},
["Edelsteinbesetzter Ledergürtel"] = {
3778,
},
["Barbarischer Gürtel"] = {
3779,
},
["Giftwolke"] = {
12766,
93740,
245749,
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
["Verzauberergugel"] = {
3857,
},
["Schattenkapuze"] = {
3858,
},
["Stiefel des Verzauberers"] = {
3860,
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
["Dunkellila Seidenhemd"] = {
3872,
},
["Schwarzes Schwadroneurshemd"] = {
3873,
},
["Raues Dynamit"] = {
4054,
},
["Das Amulett der Knochenhexe"] = {
3921,
},
["Raue Kupferbombe"] = {
4064,
},
["Kasten mit mechanischem Eichhörnchen"] = {
3928,
},
["Grobes Dynamit"] = {
4061,
},
["Zielattrappe"] = {
4071,
154490,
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
["Goblinlandmine"] = {
3968,
4100,
},
["Mechanischer Drachling"] = {
3969,
4073,
},
["Gnomische Tarnvorrichtung"] = {
3971,
253513,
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
["Mechanisches Eichhörnchen"] = {
4055,
},
["Feuerwiderstand"] = {
4057,
},
["Diskombobulieren"] = {
4060,
},
["Wächter"] = {
4070,
},
["Frostwiderstand"] = {
4077,
302357,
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
["Elfenedelsteine entdecken"] = {
4152,
},
["Arglist des Raptors"] = {
4318,
},
["Verteidigung aktivieren"] = {
4239,
},
["Sprungjets"] = {
4336,
},
["Verfärbter Heiltrank"] = {
4508,
},
["Teleportieren"] = {
63826,
216138,
231054,
361475,
361616,
361748,
418322,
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
["Werkzeug zerbrechen"] = {
4954,
},
["Steinfaust"] = {
258993,
},
["Inbrunsttrank herstellen (Neu)"] = {
4960,
},
["Brunnen der Winterhufe säubern"] = {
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
41920,
301275,
339799,
},
["Brunnen der Donnerhörner säubern"] = {
4977,
},
["Brunnen der Wildmähnen säubern"] = {
4978,
},
["Vision hervorrufen"] = {
4981,
},
["Säulenerforschung"] = {
4982,
},
["Läuterung"] = {
17550,
234003,
},
["Sturmbräu"] = {
5020,
},
["Troggbier"] = {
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
["Beutetruhe öffnen"] = {
5107,
},
["Blitzbombe"] = {
5134,
8243,
257531,
},
["Detonieren"] = {
5140,
163886,
189134,
},
["Rentiertransformation"] = {
25860,
},
["Grubenratte wiederbeleben"] = {
5161,
},
["Niederschlagen"] = {
1222739,
},
["Silithidenei einsammeln"] = {
5166,
},
["Zorn"] = {
18104,
454795,
},
["Samenkörner pflanzen"] = {
5206,
},
["Schleichen"] = {
28492,
},
["Kodobalgtasche"] = {
5244,
},
["Drohruf"] = {
372405,
397242,
397243,
397244,
},
["Donnerbräu Lagerbier"] = {
5257,
},
["Eiskälte"] = {
18799,
27867,
},
["Raptorfeder platzieren"] = {
5316,
},
["Totstellen"] = {
65535,
361063,
397279,
397280,
397281,
},
["Totem des heilenden Flusses"] = {
5394,
220170,
},
["Mana auffüllen"] = {
5405,
18385,
71565,
71574,
},
["Rüstung spalten"] = {
15280,
},
["Phiole füllen"] = {
89402,
385010,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Kugel der Illusion"] = {
5513,
},
["Unbändigkeit"] = {
27971,
},
["Betäubender Schlag"] = {
15283,
},
["Furor des Sumpflings"] = {
5665,
},
["Bäumling beschwören"] = {
5666,
},
["Lebenssteinregeneration"] = {
5707,
},
["Wahrsageschale herstellen"] = {
5809,
9489,
},
["Steinhaut"] = {
313060,
},
["Ungeschick"] = {
5917,
},
["Geistersäbler beschwören"] = {
6084,
},
["Rüstung durchstechen"] = {
11791,
17315,
144260,
},
["Raptorpunsch"] = {
6114,
},
["Kälte"] = {
16927,
},
["Fernsicht"] = {
6196,
},
["Seelenstein"] = {
20707,
},
["Einäscherung"] = {
6234,
},
["Mondpirschergestalt"] = {
6298,
},
["Kanone abfeuern"] = {
17199,
},
["Kettenblitzschlag"] = {
16921,
21179,
144230,
144240,
},
["Fackelwurf"] = {
45732,
},
["Gesundheitsstein"] = {
6262,
},
["Schleichender Schimmelpilz"] = {
18289,
},
["Verzaubern: Feuer"] = {
6296,
},
["Zauber 'Rolle der Bestimmung'"] = {
6310,
},
["Furbolggestalt"] = {
6405,
},
["Spinnenkebab der Kaldorei"] = {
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
["Muschelsuppe"] = {
6501,
},
["Blutblase"] = {
6509,
},
["Geringe Unsichtbarkeitsentdeckung"] = {
6512,
},
["Schillernder Hammer"] = {
6518,
},
["Öffnung"] = {
6527,
10738,
77533,
},
["Netz"] = {
342261,
},
["Heldenhafter Sprung"] = {
361141,
427033,
436456,
439054,
},
["Zuschlagen"] = {
13491,
},
["Rache"] = {
351195,
},
["Wut"] = {
6612,
67695,
194618,
236326,
},
["Starke Wut"] = {
6613,
},
["Freie Aktion"] = {
6615,
172160,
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
["Löwenkadaver platzieren"] = {
6717,
},
["Licht von Elune"] = {
6724,
},
["Stille"] = {
18278,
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
["Weltliche Ängste"] = {
361064,
},
["Installieren"] = {
6802,
299676,
472615,
472616,
472617,
472618,
472619,
472620,
1220584,
1220586,
1220588,
1220591,
},
["Übergießen"] = {
6805,
279531,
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
["Feenfeuer"] = {
13424,
13752,
},
["Verfallene Stärke"] = {
13528,
},
["Windstoß"] = {
214812,
},
["Feuchtes Handtuch"] = {
7108,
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
["Wasseratmung"] = {
7178,
11789,
44235,
48719,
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
28511,
29432,
53911,
},
["Frostschutz"] = {
7239,
17544,
28512,
53913,
},
["Schattenschutz"] = {
7242,
17548,
28537,
53915,
},
["Heiligschutz"] = {
7245,
17545,
28538,
},
["Naturschutz"] = {
7254,
17546,
28513,
53914,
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
["Kriechen"] = {
407366,
},
["Horn der Maraudine blasen"] = {
7285,
},
["Seelenentzug"] = {
334295,
},
["Seelensauger"] = {
266467,
},
["Rekombobulieren"] = {
18805,
23064,
},
["Gemütliches Feuer"] = {
171549,
},
["Feuerleuchten"] = {
7363,
},
["Lichtfackel"] = {
7364,
133564,
},
["Angreifen"] = {
176468,
},
["Lebertran"] = {
7396,
},
["Schwache Gesundheit"] = {
7418,
7420,
},
["Schwache Absorption"] = {
7426,
},
["Schwaches Ausweichen"] = {
7428,
},
["Bogenlichtschraubenschlüssel"] = {
401219,
},
["Schwacher Wildtiertöter"] = {
7786,
},
["Schicksalsrune der unübertroffenen Lebenskraft"] = {
7434,
},
["Schwaches Mana"] = {
7443,
},
["Geringe Absorption"] = {
13538,
},
["Schwache Ausdauer"] = {
7457,
7863,
13378,
},
["Angeln"] = {
13620,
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
["Gestank"] = {
331462,
},
["Bethors Trank"] = {
7669,
},
["Feuerschaden hinzufügen - Waffe 02"] = {
7711,
},
["Feuerschaden hinzufügen - Waffe 04"] = {
7721,
},
["Schwacher Einschlag"] = {
7745,
},
["Geringe Gesundheit"] = {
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
["Schwache Vielseitigkeit"] = {
7766,
},
["Schwacher Schutz"] = {
7771,
},
["Geringes Mana"] = {
7776,
},
["Schwache Stärke"] = {
7782,
},
["Schwaches Schlagen"] = {
7788,
},
["Geringe Intelligenz"] = {
7793,
13622,
},
["+5 Angelfertigkeit"] = {
7823,
8083,
174479,
},
["+7 Angelfertigkeit"] = {
7825,
},
["Regenbogenflossenthunfisch"] = {
7827,
},
["Steinschuppenkabeljau"] = {
7828,
},
["Schwimmgeschwindigkeit"] = {
7840,
8747,
},
["Feuermacht"] = {
7844,
25078,
},
["Gesundheit"] = {
7857,
},
["Geringe Vielseitigkeit"] = {
7859,
13380,
13485,
13687,
},
["Schicksalsrune der schieren Unverwundbarkeit"] = {
7865,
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
["Rauchbombe"] = {
49075,
361150,
397312,
397313,
397314,
437229,
},
["Dynamit werfen"] = {
267895,
273385,
429418,
443259,
},
["Anhänger platzieren"] = {
8001,
},
["Deviatfisch"] = {
8063,
},
["+3 Angelfertigkeit"] = {
15956,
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
["Rüstung"] = {
8091,
8094,
8095,
11349,
12175,
33079,
43196,
44383,
58452,
58453,
89344,
},
["Intelligenz"] = {
8096,
8097,
8098,
12176,
13822,
27945,
33078,
43195,
48099,
48100,
74202,
89347,
},
["Ausdauer"] = {
8099,
8100,
8101,
12178,
13648,
13817,
13836,
33081,
43198,
48101,
48102,
74200,
89345,
},
["Vielseitigkeit"] = {
8112,
8113,
8114,
12177,
13642,
13659,
20024,
33080,
43197,
48103,
48104,
89342,
165534,
165543,
},
["Beweglichkeit"] = {
8115,
8116,
8117,
11328,
12174,
13815,
13935,
23800,
27837,
33077,
43194,
58450,
58451,
89343,
96264,
},
["Stärke"] = {
8118,
8119,
8120,
12179,
13661,
13887,
23799,
33082,
43199,
58448,
58449,
89346,
},
["Greifende Ranken"] = {
327827,
},
["Totem der Erdung"] = {
372519,
397324,
397325,
397326,
},
["Eifer"] = {
8191,
429389,
436460,
},
["Saptasicht"] = {
8202,
8898,
8899,
8900,
33019,
},
["Riesenwuchs"] = {
8212,
},
["Gekochter Deviatfisch"] = {
8213,
},
["Pikantes Deviat Supreme"] = {
8238,
},
["Elixier des Riesenwuchses"] = {
8240,
},
["Blitzschlag"] = {
13527,
23592,
59199,
193883,
308688,
},
["Voodooverhexung"] = {
8277,
},
["Verstohlenheitsaufdeckung"] = {
12418,
23217,
28496,
38551,
},
["Schnüffelnase-Befehl"] = {
8283,
},
["Falle"] = {
8312,
},
["Mondscheinweste"] = {
8322,
},
["EZ-Thro-Dynamit"] = {
8331,
8339,
23000,
},
["Defibrillation"] = {
8342,
22999,
54732,
89022,
164729,
},
["Universalfernbedienung"] = {
8344,
},
["Julies Segen"] = {
8348,
},
["Eisenschmiedekette"] = {
8366,
},
["Eisenschmiedebrustplatte"] = {
8367,
},
["Eisenschmiedestulpen"] = {
8368,
},
["Gestreifter Frostsäbler"] = {
8394,
},
["Smaragdgrüner Raptor"] = {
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
["Wutanfall"] = {
12686,
},
["Kräutergebackenes Ei"] = {
8604,
},
["Geräuchertes Bärenfleisch"] = {
8607,
},
["Kürschnerei"] = {
13698,
253059,
262315,
},
["Beschwören"] = {
1315377,
168459,
1295724,
},
["Ruhestein"] = {
8690,
401802,
},
["Schaft am Medaillon anbringen"] = {
9595,
},
["Essen herbeizaubern"] = {
8736,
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
["Blitzschlagschild"] = {
82910,
},
["Purpurroter Seidenumhang"] = {
8789,
},
["Purpurrote Seidenschultern"] = {
8793,
},
["Azurblaue Schultern"] = {
8795,
},
["Irdener Seidengürtel"] = {
8797,
},
["Purpurrote Seidenrobe"] = {
8802,
},
["Biegsamer Schienbeinknochen"] = {
8856,
},
["Goblinraketenstiefel"] = {
8892,
},
["Heilige Läuterung"] = {
8913,
82130,
},
["Jenneas Fläschchen füllen"] = {
8919,
},
["Skelettpferd"] = {
8980,
},
["Aura der Vergeltung"] = {
39444,
},
["Deinos Fläschchen füllen"] = {
9052,
},
["Totembündel der Bleichborken herstellen"] = {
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
["Langfingerhandschuhe"] = {
9148,
},
["Schwere irdene Handschuhe"] = {
9149,
},
["Selbstheilung"] = {
9163,
},
["Siegel aufheben"] = {
9172,
},
["Energetisieren"] = {
9174,
59198,
70537,
},
["Bewegungsgeschwindigkeit"] = {
9175,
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
["Mana auffüllen II"] = {
9253,
},
["Gnomenuniversalfernbedienung"] = {
9269,
},
["Goblinüberbrückungskabel"] = {
9273,
},
["Bärenfalle platzieren"] = {
9437,
},
["Arkane Blase"] = {
397038,
},
["Schriftrolle lesen"] = {
334036,
430024,
},
["Energie wiederherstellen"] = {
9512,
},
["Disteltee"] = {
9513,
220668,
},
["Fährtenleserhund beschwören"] = {
9515,
},
["Sengende Flammen"] = {
318293,
},
["Uldamanschlüsselstab"] = {
9577,
},
["Wasserprobe"] = {
9583,
9584,
9586,
},
["Medaillon am Schaft anbringen"] = {
9594,
},
["Klingensturm"] = {
9632,
35131,
222634,
},
["Thaumaturgie - Kanal"] = {
9712,
},
["Freiheit"] = {
9774,
429026,
444082,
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
10011,
},
["Heiliger Schild"] = {
9800,
433380,
433472,
433473,
433474,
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
["Schwere Mithrilhose"] = {
9933,
},
["Mithrilschuppenarmschienen"] = {
9937,
},
["Mithrilschuppenhandschuhe"] = {
9942,
},
["Zauberreflexion"] = {
361062,
397294,
397295,
397296,
},
["Verschnörkelte Mithrilhose"] = {
9945,
},
["Verschnörkelte Mithrilhandschuhe"] = {
9950,
},
["Verschnörkelte Mithrilschulter"] = {
9952,
},
["Orcische Kriegsgamaschen"] = {
9957,
},
["Mithrilschuppenschultern"] = {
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
["Der Zertrümmerer"] = {
10003,
},
["Funkelndes Mithrilrapier"] = {
10005,
},
["Phantomklinge"] = {
10007,
},
["Runenverzierter Mithrilhammer"] = {
10009,
},
["Ebenholzmesser"] = {
10013,
},
["Echtsilberchampion"] = {
10015,
},
["Fitzels Torheit"] = {
10137,
},
["Glibber"] = {
315285,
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
16411,
21140,
454794,
},
["Spinndrüsen-Opferung"] = {
10459,
},
["Bequemer Lederhut"] = {
10490,
},
["Schildkrötenschuppenhandschuhe"] = {
10509,
},
["Schultern des Nachtschleichers"] = {
10516,
},
["Große Voodoorobe"] = {
10520,
},
["Feste Skorpidbrustplatte"] = {
10525,
},
["Wildlederschultern"] = {
10529,
},
["Große Voodoomaske"] = {
10531,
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
["Bombaykatze"] = {
10673,
},
["Cornish Rex"] = {
10674,
},
["Schwarze Tigerkatze"] = {
10675,
},
["Orangefarbene Tigerkatze"] = {
10676,
},
["Siamkatze"] = {
10677,
},
["Silberne Tigerkatze"] = {
10678,
},
["Weißes Kätzchen"] = {
10679,
},
["Nymphensittich"] = {
10680,
},
["Hyazinthara"] = {
10682,
},
["Grünflügelara"] = {
10683,
},
["Senegal"] = {
10684,
},
["Anconahuhn"] = {
10685,
},
["Kakerlake von Unterstadt"] = {
10688,
},
["Unfehlbare Gedanken"] = {
10692,
},
["Herrschaft des Willens"] = {
10693,
},
["Dunkelwelpling"] = {
10695,
},
["Azurblauer Welpling"] = {
10696,
},
["Purpurroter Welpling"] = {
10697,
},
["Smaragdgrüner Welpling"] = {
10698,
},
["Bronzewelpling beschwören"] = {
10699,
},
["Waldfrosch"] = {
10703,
},
["Baumfrosch"] = {
10704,
},
["Sperbereule"] = {
10706,
},
["Großer Uhu"] = {
10707,
},
["Brauner Präriehund"] = {
10709,
},
["Schneehase"] = {
10711,
},
["Albinonatter"] = {
10713,
},
["Schwarze Königsnatter"] = {
10714,
},
["Braune Natter"] = {
10716,
},
["Purpurrote Natter"] = {
10717,
},
["Hagelsturm"] = {
436565,
436571,
},
["Sprengstoff platzieren"] = {
10772,
115437,
},
["Schwarzer Nachtsäbler"] = {
16055,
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
17450,
},
["Türkisfarbener Raptor"] = {
10796,
},
["Violetter Raptor"] = {
10799,
},
["Arkanschlag"] = {
20883,
227171,
},
["Magiestoffverband"] = {
10840,
},
["Roter Roboschreiter"] = {
10873,
},
["Blauer Roboschreiter"] = {
10969,
},
["Schwacher Alkohol"] = {
11007,
42254,
42255,
42256,
42257,
42258,
42259,
42260,
42261,
42263,
42264,
43864,
43959,
43961,
305433,
},
["Standard-Alkohol"] = {
11008,
236818,
305436,
305438,
},
["Starker Alkohol"] = {
11009,
46927,
279600,
305431,
305432,
},
["Schmiedehammer beschwören"] = {
11209,
},
["Große Beweglichkeit"] = {
11334,
20012,
20023,
34004,
42620,
104391,
},
["Große Rüstung"] = {
11348,
},
["Wiederherstellung"] = {
11359,
168935,
},
["Arthas' Gabe"] = {
11371,
11466,
},
["Wildrankentrank"] = {
11387,
11458,
},
["Untote entdecken"] = {
11389,
},
["Arkanes Elixier"] = {
11390,
},
["Große Intelligenz"] = {
11396,
20008,
60653,
74240,
},
["Shays Glocke"] = {
11402,
},
["Traumvision"] = {
11403,
},
["Elixier der Riesen"] = {
11405,
11472,
},
["Elixier des Dämonentötens"] = {
11406,
11477,
},
["Dämonen entdecken"] = {
11407,
},
["Schlaghammer von Zul'Farrak herstellen"] = {
11435,
},
["Truhe öffnen"] = {
11437,
},
["Verkrüppeln"] = {
18381,
},
["Untote fesseln"] = {
58251,
},
["Knochenrüstung"] = {
19409,
},
["Veredelter Mithrilzylinder"] = {
11454,
},
["Goblinraketentreibstoff"] = {
11456,
},
["Stein der Weisen"] = {
11459,
},
["Unsichtbarkeitstrank"] = {
11464,
},
["Elixier der Traumvision"] = {
11468,
},
["Geisterfarbstoff"] = {
11473,
},
["Schattenmacht"] = {
11474,
25073,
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
["Leere Phiole"] = {
11513,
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
["Rotes, weißes und blaues Feuerwerk"] = {
11543,
},
["Gelbes Rosenfeuerwerk"] = {
11544,
},
["Nimboyas behängte Pike platzieren"] = {
11547,
},
["Spinnengott beschwören"] = {
11548,
},
["Schildkrötenkamera für Gammerita"] = {
11610,
},
["Potenter Alkohol"] = {
11629,
305434,
305435,
},
["Verhexung"] = {
1265382,
},
["Goldene Schuppenstulpen"] = {
11643,
},
["Sul'thrazes Ruf"] = {
11654,
},
["Jang'thraze"] = {
258907,
},
["Sul'thraze"] = {
11658,
258933,
472302,
},
["Nach Kobalt graben"] = {
11757,
},
["Wünschelrutengehen"] = {
11758,
},
["Käfig öffnen"] = {
11792,
30767,
},
["Elektromagnetischer Gigaflux-Reaktivator"] = {
245708,
},
["Edana Hasskralle beschwören"] = {
11840,
},
["Treant fangen"] = {
11885,
},
["Bestie fangen"] = {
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
["Gahz'ridian entdecken"] = {
11992,
},
["Admiralshut"] = {
12022,
12081,
},
["Arkane Macht"] = {
32980,
},
["Bunter Kilt"] = {
12047,
},
["Hervorrufung"] = {
45052,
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
["Orangefarbenes Kampfhemd"] = {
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
["Echeyakee beschwören"] = {
12189,
},
["Ishamuhale beschwören"] = {
12199,
},
["Mechanisches Huhn"] = {
12243,
},
["Ewige Flamme löschen"] = {
31497,
},
["Feuerodem"] = {
12257,
},
["Bronzene Gamaschen mit Versilberung"] = {
12259,
},
["Xiggs' Signalleuchtfeuer"] = {
12283,
},
["Abschriftenset"] = {
12304,
},
["Den Seelenschinder wecken"] = {
12346,
},
["Schleiferangriff"] = {
12347,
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
["Heckenschützenzielfernrohr"] = {
12460,
12620,
},
["Flammen der Vergeltung"] = {
12534,
},
["Hochexplosive Bombe"] = {
12543,
},
["Frostrüstung"] = {
433214,
436528,
},
["Die Große"] = {
12562,
},
["Hellaugenschutzbrille"] = {
12587,
},
["Ultraschutzbrille der Katzensicht"] = {
12607,
},
["Katzenaugenelixier"] = {
12608,
},
["Stampfen"] = {
39238,
39246,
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
["Tiefseetaucherhelm"] = {
12617,
},
["Mechanischer Mithrildrachling"] = {
12624,
12749,
},
["Erleuchtung"] = {
29601,
},
["Kadraks Flagge"] = {
12684,
},
["Blutsauger"] = {
16375,
18815,
21170,
24585,
26693,
29155,
34696,
64579,
71838,
71839,
144231,
144237,
144241,
358831,
},
["Kreischergeist beschwören"] = {
12699,
},
["Ablagerungen sammeln"] = {
12709,
},
["Goblinmörser"] = {
13237,
},
["Mithrilinsignien"] = {
12733,
},
["Füllt das Ei von Hakkar"] = {
12735,
},
["Gnomentodesstrahl"] = {
13278,
},
["Goblinpioniersprengladung"] = {
13241,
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
25247,
321547,
},
["Gnomenraketenstiefel"] = {
13141,
},
["Gnomenkampfhuhn"] = {
23133,
},
["Gnomische Gedankenkontrollkappe"] = {
13180,
},
["Goblindrachengewehr"] = {
13183,
},
["Teufelsfluch"] = {
12938,
},
["Schrumpfstrahl"] = {
13006,
},
["Golddorntee"] = {
13028,
},
["Großdrachenruf"] = {
250093,
},
["Net-o-Matik"] = {
13120,
},
["Gedankenverstärkungsschüssel"] = {
67799,
},
["Unglücksverhinderungsgürtel"] = {
13234,
},
["Entzaubern"] = {
101985,
424039,
},
["Tollkühner Ansturm"] = {
22641,
},
["Feuerschlag"] = {
29633,
60871,
},
["Große Magieessenz"] = {
13361,
},
["Geringe Magieessenz"] = {
13362,
},
["Geringe Ausdauer"] = {
13501,
13631,
13644,
},
["Geringe Stärke"] = {
13536,
},
["Fackel"] = {
43057,
1280636,
},
["Samenkörnerpaket kultivieren"] = {
13399,
},
["Geringer Schutz"] = {
13421,
13464,
},
["Reliktkasten öffnen"] = {
13478,
},
["Wunde"] = {
13486,
14126,
16405,
17407,
18107,
144244,
454667,
},
["Heulende Klinge"] = {
13490,
},
["Geringes Schlagen"] = {
13503,
},
["Geringer Einschlag"] = {
13529,
},
["Westfallhuhn"] = {
13548,
},
["Dunklen Kasten öffnen"] = {
13564,
},
["Wasserstrahl"] = {
213385,
},
["Reitgeschwindigkeit"] = {
48776,
48777,
377117,
},
["Mana"] = {
13607,
},
["Kräuterkunde"] = {
13617,
},
["Schwache Werte"] = {
13626,
},
["Geringe Werte"] = {
13700,
},
["Kratzen"] = {
13630,
},
["Große Gesundheit"] = {
13640,
},
["Geringes Ausweichen"] = {
13646,
27944,
},
["Geringer Wildtiertöter"] = {
13653,
},
["Geringer Elementartöter"] = {
13655,
},
["Großes Mana"] = {
13663,
},
["Geringes Parieren"] = {
13689,
},
["Schlagen"] = {
13693,
},
["Einschlag"] = {
13695,
},
["Samophlanghandbuch herstellen"] = {
13714,
14199,
},
["Loderflammenemblem"] = {
13744,
},
["Große Verteidigung"] = {
13746,
},
["M73 Schrapnellgranate"] = {
13808,
},
["Werte"] = {
13941,
27905,
},
["Große Ausdauer"] = {
13945,
20017,
20020,
74251,
},
["Große Stärke"] = {
13939,
20013,
},
["Hochentwickelter Bergbau"] = {
13841,
},
["Große Vielseitigkeit"] = {
13846,
13905,
28509,
44508,
44509,
},
["Überragende Gesundheit"] = {
13858,
},
["Hochentwickelte Kräuterkunde"] = {
13868,
},
["Schwaches Tempo"] = {
13948,
},
["Schwache Bewegungsgeschwindigkeit"] = {
13890,
},
["Feurige Waffe"] = {
13898,
},
["Feuersturm"] = {
333097,
},
["Dämonentöten"] = {
13915,
14097,
14098,
18079,
18087,
18212,
37651,
37652,
},
["Überragendes Mana"] = {
13917,
},
["Großer Einschlag"] = {
13937,
},
["Großes Schlagen"] = {
13943,
},
["Reitfertigkeit"] = {
13947,
},
["Elektrostatische Aufladung"] = {
13959,
245739,
},
["Aquementas beschwören"] = {
13978,
},
["Bael'Gars feurige Essenz"] = {
13982,
},
["Quest Selbstmord"] = {
14050,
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
["Vergiftung aufheben"] = {
14253,
},
["Sechsdämonentasche"] = {
14537,
},
["Blutblütenvernichter"] = {
14806,
},
["Dunkeleisenbier werfen"] = {
14814,
},
["Sengendes Licht"] = {
220164,
436586,
436589,
},
["Nagmaras Phiole füllen."] = {
14929,
},
["Urtumgeister beschwören"] = {
15033,
},
["Winzige wandelnde Bombe"] = {
15048,
15628,
},
["Lil' Smoky"] = {
15049,
15633,
},
["Mechanikreparaturset"] = {
15057,
},
["PX83-Enigmatron herstellen"] = {
15066,
},
["Junger Grimmlingflitzer"] = {
15067,
},
["Schlaghagel"] = {
454844,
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
["Geringes Arkangemisch"] = {
15340,
15389,
15391,
15397,
15400,
15402,
15404,
15406,
},
["Gesegnetes Wasser holen"] = {
15491,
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
469927,
},
["Schwert des Lordgenerals"] = {
248278,
470639,
},
["Alembik der höllischen Macht"] = {
15603,
},
["Langer Atem"] = {
15604,
},
["Den Köder anwenden"] = {
15627,
},
["Explosion des Wissens"] = {
15646,
469925,
},
["Verbreitetes Kätzchen beschwören"] = {
15647,
},
["Verderbtes Kätzchen"] = {
15648,
},
["Verderbtes Wasser holen"] = {
15649,
},
["Ausweiden"] = {
1251228,
},
["Leeres Glas füllen"] = {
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
["Schildansturm"] = {
177259,
},
["Weißer Roboschreiter Mod. B"] = {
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
["Durchbohren"] = {
34580,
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
["Brutstättenei holen"] = {
15958,
},
["Sengende Goldklinge"] = {
15973,
},
["Worgwelpen einfangen"] = {
15998,
},
["Worgwelpe"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Brutstättenei einfrieren - Prototyp"] = {
16028,
},
["Verderbten Schlamm freigeben"] = {
16031,
},
["Herrschaft der Seele"] = {
16053,
},
["Uralter Frostsäbler"] = {
16056,
},
["Ungeschmiedetes Siegel platzieren"] = {
16057,
},
["Urleopard"] = {
16058,
},
["Lohfarbene Säblerkatze"] = {
16059,
},
["Goldfarbene Säblerkatze"] = {
16060,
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
["Knöchelknochenbeutel herstellen"] = {
16195,
},
["Leerer Glücksbringerbeutel"] = {
16197,
},
["Jujuflucht"] = {
16321,
},
["Jujuhagel"] = {
16322,
},
["Jujukraft"] = {
16323,
},
["Jujukälte"] = {
16325,
},
["Jujuglut"] = {
16326,
},
["Jujuarglist"] = {
16327,
},
["Jujumacht"] = {
16329,
},
["Chromatischer Schutz"] = {
16372,
},
["Temperaturanzeige"] = {
16378,
},
["Große Unsichtbarkeit"] = {
203613,
},
["Frostschlag"] = {
16407,
18092,
18204,
18398,
19260,
20869,
144254,
304640,
308690,
},
["Brut-Herausforderung an Urok"] = {
16447,
},
["Glimmernetzjungtier"] = {
16450,
},
["Sengschlag"] = {
16454,
},
["Gabe des Steins"] = {
16470,
309411,
470645,
},
["Unreifer Giftbeutel"] = {
16537,
},
["Knochenstachel"] = {
16550,
},
["Teufelsstoß"] = {
265083,
},
["Flammenzorn"] = {
248175,
470641,
},
["Wehklagen der Banshee"] = {
353511,
},
["Noggenfoggers Elixier"] = {
16589,
},
["Shahram"] = {
345875,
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
["Blitzeinschlag"] = {
23686,
107995,
109722,
109725,
},
["Blitzschlagschaden hinzufügen - Waffe 03"] = {
16615,
},
["Löwenherz"] = {
34513,
144232,
},
["Proc Selbst-Unverwundbarkeit"] = {
16620,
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
["Starten"] = {
351306,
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
},
["Glücksbringer zusammenfügen"] = {
16781,
},
["Shy-Rotam beschwören"] = {
16796,
},
["Blitzeis"] = {
288164,
},
["Lohe"] = {
16898,
},
["Hurrikan"] = {
74223,
89086,
},
["Stärke des Champions"] = {
16916,
144239,
},
["Rüstungszertrümmerung"] = {
16928,
},
["Rache des Vorfahren"] = {
144243,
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
["Wilde Attacke"] = {
441560,
441561,
},
["Runenschneide"] = {
16980,
},
["Feuerkugel"] = {
16982,
},
["Beschaulichkeit"] = {
16983,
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
["Zelt zerstören"] = {
17015,
},
["Signalfackel platzieren"] = {
17016,
},
["Feuerwasser der Winterfelle"] = {
17038,
},
["Alexis Trick"] = {
17045,
},
["Ruf erhöhen"] = {
17047,
24226,
},
["Seele holen"] = {
17048,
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
29632,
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
265408,
},
["Schattenblitzsalve"] = {
108006,
109799,
109801,
},
["Winterquellfrostsäbler"] = {
17229,
449133,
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
["Smokeys Feuerzeug"] = {
17283,
},
["Weihwasser von Stratholme"] = {
17291,
},
["Untotentöter"] = {
17319,
},
["Fangzahn der Kristallspinne"] = {
17331,
},
["Argentumdämmerung"] = {
17350,
},
["Argentumrächer"] = {
265167,
},
["Egans Blaster"] = {
17368,
},
["Kreis der Flamme"] = {
17447,
470626,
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
},
["Eisblauer Roboschreiter Mod. A"] = {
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
372826,
},
["Reliktfragment suchen"] = {
17474,
},
["Totenschwurs Todesstreitross"] = {
17481,
},
["Vergeltung"] = {
17495,
},
["Malowns Zerschmetterer"] = {
364917,
472303,
},
["Brecher der Seelen"] = {
472174,
},
["Mächtiger Wuttrank"] = {
17552,
},
["Mächtige Wut"] = {
17528,
},
["Elixier der Weisen"] = {
17535,
17555,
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
["Großes Arkanelixier"] = {
17539,
17573,
},
["Großer Steinschild"] = {
17540,
},
["Arkanschutz"] = {
17549,
28536,
53910,
},
["Überragender Manatrank"] = {
17553,
},
["Elixier der überragenden Verteidigung"] = {
17554,
},
["Erheblicher Heiltrank"] = {
17556,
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
["Alchemistenstein"] = {
17619,
17632,
},
["Visionen der Vergangenheit"] = {
17623,
1257698,
},
["Versteinerung"] = {
17624,
240888,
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
["Trank der Versteinerung"] = {
17634,
},
["Fläschchen der destillierten Weisheit"] = {
17636,
},
["Fläschchen der obersten Macht"] = {
17637,
},
["Wehklage der Banshee"] = {
17639,
},
["Ramsteins Blitzbolzen"] = {
17668,
},
["Anstecknadel der Argentumdämmerung"] = {
17670,
},
["Auszeit"] = {
96104,
},
["Pandababy"] = {
17707,
},
["Mini-Diablo"] = {
17708,
},
["Zergling"] = {
17709,
},
["Lebenssteinheilung"] = {
17712,
},
["Verstohlenheit 5"] = {
17746,
},
["Modegeck"] = {
17816,
},
["Scharlachrote Illusion"] = {
19690,
},
["Angereicherter Mannakeks"] = {
18071,
},
["Untotentöter 30"] = {
18074,
},
["Untotentöter 45"] = {
18098,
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
["Untotentöter 66"] = {
18198,
},
["Wildtiertöten 60"] = {
18207,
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
["Kochfachmann"] = {
19887,
},
["Attacke des Direktors"] = {
18264,
},
["Knochengreif rufen"] = {
18277,
},
["Tod durch Arbeiter"] = {
18307,
18308,
93742,
},
["Heimgesucht"] = {
53768,
170950,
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
["Froststofftunika"] = {
18403,
},
["Froststoffrobe"] = {
18404,
},
["Runenstofftasche"] = {
18405,
},
["Runenstofftunika"] = {
18407,
},
["Aschenstoffweste"] = {
18408,
},
["Froststoffhandschuhe"] = {
18411,
},
["Aschenstoffhandschuhe"] = {
18412,
},
["Aschenstoffumhang"] = {
18418,
},
["Teufelsstoffhose"] = {
18419,
},
["Runenstoffstiefel"] = {
18423,
},
["Froststoffhose"] = {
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
["Hellstoffhose"] = {
18439,
},
["Mondstoffgamaschen"] = {
18440,
},
["Teufelsstoffkapuze"] = {
18442,
},
["Mondstofftasche"] = {
18445,
},
["Mondstoffweste"] = {
18447,
},
["Mondstoffschultern"] = {
18448,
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
["Dämonenhacke"] = {
18559,
},
["Mondstoff"] = {
18560,
},
["Rasche Heilung"] = {
24546,
},
["Schwächende Krankheit"] = {
18633,
},
["Gesundheitsentzug"] = {
18652,
},
["Schmieden"] = {
18711,
},
["Hand von Iruxos"] = {
18762,
},
["Himmelssegen"] = {
18787,
},
["Fokus"] = {
90900,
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
["Das Löwenhorn von Sturmwind"] = {
20847,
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
["Präzision"] = {
44488,
59619,
60340,
74232,
74236,
104398,
},
["Tee mit Zucker"] = {
19199,
},
["Smokeys Sprengstoff platzieren"] = {
19250,
},
["Sicherer Stand"] = {
27954,
},
["Mechanischen Yeti beschwören"] = {
19363,
},
["Erdstampfer"] = {
262420,
},
["Wildtiertöten 33"] = {
19380,
},
["Einfangen"] = {
332571,
1231088,
1280652,
},
["Edelstein der Schlange"] = {
19470,
},
["Salbe auftragen"] = {
19512,
62644,
220415,
246085,
376906,
1226636,
},
["Eisklauenbären zähmen"] = {
19548,
},
["Wasserprobe einholen"] = {
19564,
19565,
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
["Ausgewachsenen Ebenenschreiter zähmen"] = {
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
["Wildtiertöten 18"] = {
19691,
144340,
},
["Inferno"] = {
165988,
},
["Satt"] = {
134094,
165802,
168349,
174062,
174077,
174078,
174079,
174080,
267948,
267949,
267950,
267951,
308629,
327707,
327714,
327860,
327877,
340111,
},
["Schmuckstück benutzen"] = {
19719,
},
["Anhänger kombinieren"] = {
19720,
},
["Schreckenskralle"] = {
19755,
},
["Thoriumgranate"] = {
19769,
19790,
},
["Lebensechte Kröte"] = {
19772,
},
["Inspirieren"] = {
325942,
},
["Dunkeleisenbombe"] = {
19784,
19799,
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
["Zaubermachtschutzbrille Xtrem-Plus"] = {
19794,
},
["Thoriumröhre"] = {
19795,
},
["Dunkeleisengewehr"] = {
19796,
},
["Einlullender Schuss"] = {
19801,
},
["Arkanitdrachling"] = {
19804,
19830,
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
["Tot spielen"] = {
209997,
},
["Schutzbrille des Meisteringenieurs"] = {
19825,
},
["Fehlerloses Arkanitgewehr"] = {
19833,
},
["Kochexperte"] = {
19886,
},
["Illusion: Schwarzer Drachkin"] = {
19937,
},
["Peon wecken"] = {
19938,
268033,
},
["Überragende Stärke"] = {
20010,
},
["Überragende Ausdauer"] = {
20011,
104397,
},
["Überragende Intelligenz"] = {
74235,
104403,
},
["Große Werte"] = {
20025,
44616,
},
["Überragende Beweglichkeit"] = {
25080,
44500,
44589,
},
["Erhebliche Gesundheit"] = {
20026,
},
["Erhebliches Mana"] = {
20028,
},
["Lebensdiebstahl"] = {
20032,
},
["Überlegene Vielseitigkeit"] = {
20009,
},
["Überragende Verteidigung"] = {
20015,
},
["Vitalität"] = {
20016,
20885,
21593,
21595,
21596,
21599,
27948,
},
["Eisiger Hauch"] = {
20029,
},
["Überragender Einschlag"] = {
20030,
},
["Überragendes Schlagen"] = {
20031,
},
["Unheilige Waffe"] = {
20033,
},
["Kreuzfahrer"] = {
20034,
},
["Erhebliche Vielseitigkeit"] = {
20035,
33990,
44593,
},
["Erhebliche Intelligenz"] = {
20036,
27968,
34001,
104445,
},
["Große ewige Essenz"] = {
20039,
},
["Geringe ewige Essenz"] = {
20040,
},
["Auslöscher des Lordkommandanten"] = {
20211,
},
["Verzaubertes Gaeasamenkorn"] = {
20269,
},
["Termiten fangen"] = {
20274,
},
["Samuels sterbliche Überreste begraben"] = {
20364,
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
["Durchhaltevermögen"] = {
428914,
},
["Regeneration"] = {
38325,
},
["Kochendes Blut"] = {
24571,
},
["Zähigkeit"] = {
194286,
},
["Schattenwiderstand"] = {
302356,
},
["Schnelligkeit"] = {
67683,
91173,
166354,
191644,
340087,
},
["Windschnitter"] = {
265236,
},
["Der immervolle Becher des struppigen John"] = {
20587,
},
["Muschelsuppe à la Lorenhall"] = {
20626,
},
["Medizinbeutel der Furbolgs"] = {
20631,
},
["Sengpfeil"] = {
29624,
},
["Banner beschwören"] = {
20737,
},
["Triage"] = {
20804,
},
["Vampiraura"] = {
225130,
334547,
443855,
445046,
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
["Rumsey Rum"] = {
20875,
},
["Dunkeleisengamaschen"] = {
20876,
},
["Dornenschaden +1"] = {
20888,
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
["Anuniaqs Netz"] = {
21014,
},
["Melodische Ekstase"] = {
21050,
},
["Seele fangen"] = {
290219,
},
["Archimondes Echo"] = {
21079,
},
["Unterkühlen"] = {
428644,
},
["Lebkuchen"] = {
21143,
},
["Winterhaucheierflip"] = {
21144,
},
["Eierflip"] = {
21149,
},
["Räuderipper"] = {
21151,
69180,
69181,
},
["Erderschütterer"] = {
21152,
},
["Knochenhäschers Schneide"] = {
21153,
},
["Auge von Sulfuras"] = {
21160,
},
["Sulfuronhammer"] = {
21161,
265240,
},
["Schneeball"] = {
21343,
25677,
401751,
},
["Rysons Himmelsauge"] = {
21171,
21425,
},
["Donnerschlag beschwören"] = {
21180,
},
["Schattenschlag beschwören"] = {
21181,
},
["Rückgratschnitter"] = {
21185,
},
["Aspekt von Neptulon"] = {
21332,
},
["Berserker"] = {
59621,
},
["Guses Signal platzieren"] = {
21355,
},
["Rune des Geschmolzenen Kerns löschen"] = {
21358,
},
["Jeztors Signal platzieren"] = {
21370,
},
["Mulvericks Signal platzieren"] = {
21371,
},
["Fährtenleser des Syndikats (MURP) DND"] = {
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
["Sporenwolke"] = {
32642,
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
["Frostwolfmaulkorb"] = {
21794,
},
["Schneemann"] = {
21848,
},
["Herausforderungsflagge"] = {
21855,
},
["Alteracwidderhalsband"] = {
21866,
},
["Billigerer Druidengestaltwandel"] = {
38314,
},
["Flüssigkeit des orangefarbenen Kristalls sammeln"] = {
21884,
},
["Schlangenstrunkranke heilen"] = {
21885,
},
["Meditation"] = {
343141,
},
["Schneide des Winters"] = {
21913,
},
["Frostmacht"] = {
21920,
25074,
},
["Elixier der Frostmacht"] = {
21923,
},
["Wintermacht"] = {
21931,
},
["Schneemeister 9000"] = {
21935,
21940,
},
["Rentier"] = {
25675,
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
["Geist manifestieren"] = {
21960,
},
["Mal der Auserwählten"] = {
21969,
},
["Zorn der Winde"] = {
21992,
},
["Zartes Wolfsteak"] = {
22480,
},
["Amethystphiole füllen"] = {
22562,
},
["Rückruf"] = {
196079,
196080,
262100,
},
["Ar'lia beschwören"] = {
22567,
},
["Glitzern (Schwarz)"] = {
22578,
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
244041,
},
["Eskhandars Wut"] = {
22640,
},
["Feldreparaturbot 74A"] = {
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
["Verringerte Entwaffnungsdauer"] = {
43588,
},
["Zaubermacht"] = {
22749,
27917,
32956,
35337,
36432,
39201,
47816,
48875,
51984,
62959,
144130,
},
["Heilkraft"] = {
22750,
23802,
25079,
28491,
36347,
},
["Blutrausch der Frostwölfe"] = {
175618,
},
["Elementarwetzstein"] = {
22756,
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
},
["Biznicks 247x128 treffsicheres Zielfernrohr"] = {
22779,
22793,
},
["Grüner Gordoktrunk"] = {
22789,
},
["Kreegs Hauwegstarkbier"] = {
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
},
["Verbesserte Wasseratmung"] = {
22807,
175844,
},
["Sternensplitter"] = {
184876,
},
["Elementartöter"] = {
74211,
},
["Arkanum der Schnelligkeit"] = {
22840,
},
["Arkanum des Fokus"] = {
22844,
},
["Arkanum des Schutzes"] = {
22846,
},
["Zauberschaden gegen Untote erhöhen 35"] = {
22849,
},
["Schaden des Jägertiers erhöht"] = {
22854,
},
["Erhöhter Wichtel-Feuerblitzschaden"] = {
22855,
},
["Gegenschlag"] = {
52423,
},
["Geschwindigkeit"] = {
53908,
126599,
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
["Schurken-Kontrollverlust aufheben"] = {
22891,
},
["Mondstoffrobe"] = {
22902,
},
["Ramme Klinge in Onyxia"] = {
22906,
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
["Unbeständiger Umhang"] = {
22928,
},
["Teufelsrankensplitter versiegeln"] = {
22949,
},
["Verzaubertes Elementium verhütten"] = {
22967,
},
["Illidans Zorn"] = {
22988,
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
170479,
170482,
},
["Gnomischer Alarm-o-Bot"] = {
23096,
},
["Gnomischen Alarm-o-Bot beschwören"] = {
23004,
},
["Mächtige Zephyriumladung"] = {
23008,
23080,
},
["Waisenkind rufen"] = {
23012,
23013,
282839,
283612,
1228497,
1230155,
1230183,
1230185,
},
["Kristallgefängnis"] = {
23015,
},
["Manaschild-Absorption erhöht"] = {
23037,
144318,
144319,
},
["Bannfluch rufen"] = {
23041,
},
["Segnung rufen"] = {
23042,
},
["Verringerte Chance auf Zauberverzögerung bei 'Gedankenschlag'."] = {
23043,
},
["Dauer für 'Psychischer Schrei' erhöht"] = {
23044,
},
["Verringerte Chance auf Zauberverzögerung bei 'Sengender Schmerz'."] = {
23046,
},
["Sprintdauer erhöht"] = {
23049,
},
["Kroshius entzünden"] = {
23054,
},
["Ritualglocke reparieren (DND)"] = {
23058,
},
["Ritualknoten reaktivieren"] = {
23061,
},
["Ritualkerze reparieren (DND)"] = {
23062,
},
["Dichtes Dynamit"] = {
23063,
},
["Stein werfen"] = {
23065,
409277,
462168,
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
["Goblinüberbrückungskabel XL"] = {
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
["Schwelle des Todes"] = {
48810,
},
["Frostreflektor"] = {
23131,
},
["Schattenreflektor"] = {
23132,
172691,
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
["Balance von Licht und Schatten"] = {
23151,
},
["Xorothianisches Schreckensross herbeirufen"] = {
23152,
},
["Arcane Shot Focus Reduction"] = {
23157,
},
["Schattenverderbnis"] = {
23179,
},
["Wichtel freigeben"] = {
23180,
213451,
},
["Stellt Rhok'delar her"] = {
23192,
},
["Orakel platzieren"] = {
23204,
},
["Geister austreiben"] = {
23208,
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
["Segnung"] = {
23236,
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
["Schneller orangefarbener Raptor"] = {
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
},
["Ephemere Macht"] = {
23271,
},
["Richturteil des Kreuzfahrers erhöht"] = {
23300,
144306,
144307,
144308,
144309,
144310,
144311,
},
["Banner der Schwarzen Klinge"] = {
23301,
},
["Schneller Sturmsäbler"] = {
23338,
},
["Transmogrifizieren!"] = {
23359,
},
["Wegstoßen"] = {
435286,
435292,
435296,
435298,
},
["Barbarische Armschienen"] = {
23399,
},
["Wilde Magie"] = {
53909,
},
["Albinoschnappkiefer"] = {
23428,
},
["Flachkopfschnappkiefer"] = {
23429,
},
["Olivfarbener Schnappkiefer"] = {
23430,
},
["Lederrückenschnappkiefer"] = {
23431,
},
["Falkenschnabelschnappkiefer"] = {
23432,
},
["Ewige Warte-Transporter"] = {
23442,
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
["Streitwidder der Sturmlanzen"] = {
23510,
},
["Botschaft für die Wildhämmer platzieren"] = {
23514,
},
["Winziger roter Drache"] = {
23530,
},
["Winziger grüner Drache"] = {
23531,
},
["Angereicherte Ration der Kriegshymnenschlucht"] = {
23540,
},
["Eiserne Ration der Kriegshymnenschlucht"] = {
23541,
},
["Feldration der Kriegshymnenschlucht"] = {
23542,
},
["Luffaschwamm"] = {
23595,
},
["Streuschuss"] = {
191164,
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
265270,
},
["Finsterer Streiter"] = {
23652,
},
["Nachtlauer"] = {
23653,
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
32955,
39200,
},
["Wirbelnder Nether"] = {
23701,
},
["Aura des blauen Drachen"] = {
23688,
},
["Mannakeks von Alterac"] = {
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
},
["Segen des schwarzen Buches"] = {
23720,
},
["Erfüllt mit arkaner Macht"] = {
23721,
},
["Gedankensprung"] = {
23723,
},
["Rune der Metamorphose"] = {
23724,
},
["Geschenk des Lebens"] = {
23725,
339643,
378283,
},
["Gifttotem"] = {
23726,
},
["Blendendes Licht"] = {
23733,
},
["Naturverbundenheit"] = {
23734,
},
["Aegis der Bewahrung"] = {
23780,
},
["Mächtiges Gegengift"] = {
23786,
23787,
},
["Argentumvielseitigkeit"] = {
23801,
},
["Mächtige Vielseitigkeit"] = {
23803,
53764,
104393,
},
["Mächtige Intelligenz"] = {
23804,
60344,
96262,
},
["Jubling"] = {
23811,
},
["Ei ausbrüten"] = {
23851,
},
["Abklingzeit für Jubling"] = {
23853,
},
["Blutdurst"] = {
183846,
},
["Siegel der Dämmerung"] = {
23930,
},
["Flüssiges Feuer werfen"] = {
260728,
},
["Gegenstand - Schwache Bewegungsgeschwindigkeit"] = {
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
},
["Siegelzeichen des Synkretisten"] = {
24160,
},
["Umarmung des Todes"] = {
24161,
334728,
},
["Ruf des Falken"] = {
24162,
},
["Vodouisants wachsame Umarmung"] = {
24163,
},
["Allgegenwärtige Sicht"] = {
24164,
},
["Verhexung des Hoodoo"] = {
24165,
},
["Prophetische Aura"] = {
24167,
},
["Liebkosung des Animisten"] = {
24168,
},
["Verbesserter Hammer der Gerechtigkeit"] = {
24188,
},
["Verbessertes Machtwort: Schild"] = {
24191,
},
["Tribut an Uther"] = {
24194,
},
["Tribut an Grom"] = {
24195,
},
["Zauberschaden gegen Untote erhöhen 48"] = {
24197,
},
["Rune der Dämmerung"] = {
24198,
},
["Köpfen"] = {
25669,
},
["Schneller Razzashiraptor"] = {
24242,
},
["Köpfe zusammenbinden"] = {
24245,
},
["Zulianischer Schnitzler"] = {
24251,
},
["Schneller zulianischer Tiger"] = {
24252,
},
["Ruf der Schlange"] = {
24254,
},
["Jekliks Schmetterschlag"] = {
24257,
},
["Löschen"] = {
24264,
68283,
1247244,
},
["Mar'lis fokussierte Gedanken"] = {
24268,
},
["Durchstochene Voodoopuppe DRU DND"] = {
24279,
},
["Durchstochene Voodoopuppe HUN DND"] = {
24280,
},
["Durchstochene Voodoopuppe ROG DND"] = {
24281,
},
["Durchstochene Voodoopuppe MAG DND"] = {
24282,
},
["Durchstochene Voodoopuppe PRT DND"] = {
24284,
},
["Durchstochene Voodoopuppe PAL DND"] = {
24285,
},
["Durchstochene Voodoopuppe SHM DND"] = {
24288,
},
["Durchstochene Voodoopuppe WAR DND"] = {
24289,
},
["Durchstochene Voodoopuppe WLK DND"] = {
24290,
},
["Drachentöten 48"] = {
24291,
},
["Drachentöten 117"] = {
24292,
},
["+14 Angelfertigkeit"] = {
24301,
174481,
},
["Eterniumangelschnur"] = {
24302,
},
["Schatten"] = {
107905,
246105,
},
["Guillotine"] = {
1291728,
},
["Bluttrinker"] = {
273516,
},
["Pagles Spitzenzauber - Matschstinkerköder herstellen"] = {
24325,
},
["Verderbtes Blut"] = {
253927,
},
["Mojo"] = {
24346,
43918,
},
["Anglermeister"] = {
24347,
},
["Furchtwiderstand 4"] = {
24351,
},
["Zorn des Teufelssauriers"] = {
24352,
},
["Urinstinkt"] = {
50708,
273987,
},
["Segen der Gebetsperlen"] = {
24354,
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
["Mächtiges Trollblutelixier"] = {
24361,
24368,
},
["Magierblutelixier"] = {
24363,
24365,
},
["Lebhafte freie Aktion"] = {
24364,
},
["Großer Trank des traumlosen Schlafs"] = {
24366,
},
["Trank der lebhaften Aktion"] = {
24367,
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
24388,
35409,
308776,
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
["Zandalarisiegel der inneren Ruhe"] = {
24420,
},
["Zandalarisiegel des Mojo"] = {
24421,
},
["Zandalarisiegel der Macht"] = {
24422,
},
["Diamantenfläschchen"] = {
24427,
},
["Verbesserte Kniesehne"] = {
24428,
},
["Verbesserter Gegenzauber"] = {
24429,
},
["Verbesserter Feuerregen/Höllenfeuer"] = {
24430,
},
["Verbessertes Totstellen"] = {
24432,
},
["Verbesserter Tritt"] = {
24434,
},
["Gleißendes Licht"] = {
24498,
},
["Energiegeladener Schild"] = {
24499,
},
["Refokussieren"] = {
24531,
},
["Energieschub"] = {
24532,
},
["Flinke heilende Berührung"] = {
24542,
},
["Massive Zerstörung"] = {
24543,
},
["Arkane Kraft"] = {
24544,
},
["Spröde Rüstung"] = {
24574,
},
["Pagles kaputte Spule"] = {
24610,
},
["Instabile Macht"] = {
24658,
},
["Ruhelose Stärke"] = {
24661,
},
["Murky"] = {
24696,
},
["Traumschuppenbrustplatte"] = {
24703,
},
["Stinkbombe werfen"] = {
24706,
},
["Piratenkostüm"] = {
24717,
},
["Ninjakostüm"] = {
24718,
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
["Uralte Glyphen zeichnen"] = {
24815,
95168,
},
["Heiliger Stein der Macht"] = {
24833,
},
["Feuerspuckerarmschienen"] = {
24846,
},
["Feuerspuckerstulpen"] = {
24847,
},
["Feuerspuckerbrustplatte"] = {
24848,
},
["Sandpirscherarmschienen"] = {
24849,
},
["Sandpirscherstulpen"] = {
24850,
},
["Sandpirscherbrustplatte"] = {
24851,
},
["Totem der Manaquelle"] = {
24854,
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
["Schlotternachtssüßigkeit"] = {
24930,
},
["Schwarzwelpentunika"] = {
24940,
},
["Stinkbombe neutralisieren"] = {
24973,
96030,
97187,
100052,
},
["Lurky"] = {
24988,
},
["Säureschlag"] = {
24993,
},
["Heilung der Urzeiten"] = {
24998,
},
["Geistertotem"] = {
79614,
},
["Murki"] = {
25018,
},
["Flammenwerfer"] = {
65308,
76420,
78141,
273279,
417740,
472625,
},
["Rakete abfeuern"] = {
273417,
},
["Klarer Rumsey Rum"] = {
25037,
},
["Bedrohung"] = {
25072,
},
["Täuschung"] = {
25084,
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
["Transfer"] = {
324003,
},
["Elementarfeuer transmutieren"] = {
25146,
},
["Ekelhafter Schlammling"] = {
25162,
},
["Amulett des Mondes"] = {
25207,
25339,
},
["Schwere goldene Halskette des Kampfes"] = {
25211,
25320,
},
["Tückischer Mondsteinring"] = {
25323,
},
["Feuerwerk"] = {
25465,
127933,
},
["Hieb"] = {
454883,
470696,
},
["Anhänger des Achatschilds"] = {
25606,
25610,
},
["Jadeanhänger der Zauberwucht"] = {
25607,
25618,
},
["Citrinanhänger der goldenen Heilung"] = {
25608,
25622,
},
["Schwerer Eisenschlagring"] = {
25612,
},
["Silberner Rosenanhänger"] = {
25614,
},
["Citrinring der Loderflamme"] = {
25617,
},
["Das Jadeauge"] = {
25619,
},
["Dirges abgefahrene Chimaerokkoteletts"] = {
25659,
},
["Narain!"] = {
25688,
},
["Gehirnnahrung"] = {
25690,
25691,
25692,
25693,
42309,
},
["Geräucherter Weisenfisch"] = {
25704,
},
["Drachisch für Dummies binden"] = {
25719,
},
["Beute platzieren"] = {
25720,
},
["Füttern"] = {
255363,
280093,
359936,
367764,
377990,
},
["Dunkler Rumsey Rum"] = {
25722,
},
["Urtümliche Energie"] = {
1225835,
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
["Bannen"] = {
265007,
441153,
},
["Knallfrösche"] = {
25822,
},
["Markieren"] = {
25823,
192411,
},
["Babyhai"] = {
25849,
},
["Leicht angetrunken"] = {
25851,
},
["Leerer Festtagskrug"] = {
25853,
},
["Schwarze Qirajipanzerdrohne"] = {
26656,
},
["Erdschlag"] = {
25891,
},
["Erdanmut"] = {
25892,
},
["Waffenschaden"] = {
25901,
26596,
26598,
33488,
40723,
},
["Zauberwucht"] = {
25906,
33993,
},
["Blaue Qirajipanzerdrohne"] = {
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
["Ruhiger mechanischer Yeti"] = {
26010,
26011,
},
["Streben nach Gerechtigkeit"] = {
441564,
441565,
441566,
},
["Windblütenbeeren"] = {
26030,
},
["Winziger Schneemann"] = {
26045,
},
["Rote Qirajipanzerdrohne"] = {
26054,
},
["Gelbe Qirajipanzerdrohne"] = {
26055,
},
["Grüne Qirajipanzerdrohne"] = {
26056,
},
["Verteidiger der Holzschlundfeste"] = {
26066,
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
["Vorgeschmack des Wahnsinns"] = {
26108,
},
["Ruf bei Sturmwind"] = {
420226,
},
["Ruf bei Orgrimmar"] = {
420225,
},
["Obsidianische Einsicht"] = {
26166,
},
["Chitinstachel"] = {
26168,
},
["Festtagsklöße"] = {
26263,
},
["Stein der Elune herstellen"] = {
26265,
},
["Große Feuermacht"] = {
26276,
},
["Elixier der großen Feuermacht"] = {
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
},
["Kleine weiße Rakete"] = {
26294,
},
["Kleine gelbe Rakete"] = {
26295,
},
["Raketenzünder"] = {
26298,
129586,
},
["Zünder für Raketenbündel"] = {
26299,
26443,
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
},
["Rotes Raketenbündel"] = {
26327,
26425,
},
["Weißes Raketenbündel"] = {
26328,
},
["Gelbes Raketenbündel"] = {
26329,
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
},
["Große rote Rakete"] = {
26336,
26422,
},
["Große weiße Rakete"] = {
26337,
},
["Große gelbe Rakete"] = {
26338,
},
["Mondfesteinladung"] = {
26373,
},
["Elunes Kerze"] = {
26374,
},
["Mondscheinalkohol"] = {
26389,
},
["Tentakelruf"] = {
26391,
463301,
},
["Elunes Segen"] = {
247066,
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
["Launischer Widerstandsschild"] = {
26463,
},
["Standhafter Schild"] = {
26467,
},
["Abzeichen der Schwarmwache"] = {
26480,
},
["Großes lila Raketenbündel"] = {
26516,
},
["Großes weißes Raketenbündel"] = {
26518,
},
["Großes gelbes Raketenbündel"] = {
26519,
},
["Mondglücksraketen"] = {
26521,
},
["Winterrentier"] = {
26529,
},
["Vater Winters Helfer"] = {
26533,
},
["Winters kleiner Helfer"] = {
26541,
},
["Jadeeule"] = {
26551,
120501,
131897,
},
["Aretes Tor beschwören"] = {
26560,
},
["Aquamarinanhänger des Kriegers"] = {
26562,
},
["Goldener Hase"] = {
26571,
},
["Schwarzer Perlenpanther"] = {
26576,
},
["Verstohlenheit 3"] = {
26578,
},
["Echtsilberkrebs"] = {
26581,
},
["Skarabäuskasten öffnen"] = {
26587,
},
["Großen Skarabäuskasten öffnen"] = {
26588,
},
["Echtsilbereber"] = {
26593,
},
["Rubinschlange"] = {
26599,
},
["Smaragdeule"] = {
26600,
},
["Blutkrone"] = {
26605,
26920,
},
["Schwarzer Diamantkrebs"] = {
26609,
},
["Dunkeleisenskorpid"] = {
26614,
},
["Vergiftung heilen"] = {
26677,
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
["Magieerfüllter Netherstoffballen"] = {
26747,
},
["Magieerfüllte Netherstofftasche"] = {
26749,
},
["Seelenstoffballen"] = {
26750,
},
["Urmondstoff"] = {
26751,
},
["Zauberfeuergürtel"] = {
26752,
},
["Zauberfeuerhandschuhe"] = {
26753,
},
["Zauberfeuerrobe"] = {
26754,
},
["Zauberfeuertasche"] = {
26755,
},
["Eisschattenzwirnschultern"] = {
26756,
},
["Eisschattenzwirnstiefel"] = {
26757,
},
["Eisschattenzwirnrobe"] = {
26758,
},
["Schwarzschattentasche"] = {
26759,
},
["Urmondstoffgürtel"] = {
26760,
},
["Urmondstoffschultern"] = {
26761,
},
["Urmondstoffrobe"] = {
26762,
},
["Urmondstofftasche"] = {
26763,
},
["Netherstoffrobe"] = {
26773,
},
["Netherstofftunika"] = {
26774,
},
["Magieerfüllte Netherstoffhose"] = {
26775,
},
["Magieerfüllte Netherstoffstiefel"] = {
26776,
},
["Magieerfüllte Netherstoffrobe"] = {
26777,
},
["Magieerfüllte Netherstofftunika"] = {
26778,
},
["Seelenstoffhandschuhe"] = {
26779,
},
["Seelenstoffschultern"] = {
26780,
},
["Seelenstoffweste"] = {
26781,
},
["Arkanostoffarmschienen"] = {
26782,
},
["Arkanostoffstiefel"] = {
26783,
},
["Arkanostoffrobe"] = {
26784,
},
["Splitter des gefallenen Sterns"] = {
26789,
},
["Picknickdecke"] = {
26846,
},
["Figur - Goldener Hase"] = {
26873,
},
["Figur - Schwarzer Perlenpanther"] = {
26875,
},
["Rubinkrone der Wiederherstellung"] = {
26878,
},
["Figur - Echtsilberkrebs"] = {
26881,
},
["Figur - Echtsilbereber"] = {
26882,
},
["Der Aquamarinbeschützer"] = {
26887,
},
["Edelsteinbesetztes Band"] = {
26896,
},
["Opalhalskette des Einschlags"] = {
26897,
},
["Freundschaftsband vergeben"] = {
26899,
},
["Figur - Rubinschlange"] = {
26900,
},
["Smaragdkrone der Zerstörung"] = {
26906,
},
["Figur - Smaragdeule"] = {
26909,
},
["Ring der qualvollen Schatten"] = {
26910,
},
["Figur - Schwarzer Diamantkrebs"] = {
26912,
},
["Figur - Dunkeleisenskorpid"] = {
26914,
},
["Halskette des Diamantturms"] = {
26915,
},
["Arkanitschwertanhänger"] = {
26918,
},
["Netherstoffverband"] = {
27032,
},
["Schwerer Netherstoffverband"] = {
27033,
},
["Verstohlenheit +8"] = {
27037,
},
["Gesundheit des Begleiters +3% erhöht"] = {
27038,
},
["Kritische Trefferschance des Begleiters +2% erhöht"] = {
27043,
},
["Linkes Stück von Lord Valthalaks Amulett"] = {
27146,
},
["Mor Grauhuf beschwören"] = {
27184,
},
["Isalien beschwören"] = {
27190,
},
["Jarien und Sothos beschwören"] = {
27191,
},
["Kormok beschwören"] = {
27201,
},
["Lord Valthalak beschwören"] = {
27202,
},
["Verschiedene beschwören"] = {
27203,
},
["Schaden des Begleiters +3% erhöht"] = {
27206,
},
["Rüstung des Begleiters +10% erhöht"] = {
27225,
},
["Gurky"] = {
27241,
},
["Energieentzug"] = {
65008,
},
["Lord Valthalaks Geist freigeben DND"] = {
27360,
},
["Ektoplasmadestillierer"] = {
27433,
},
["Thelrin beschwören"] = {
27517,
},
["Verringerter Zauberschaden"] = {
27518,
},
["Mana Drain Trigger"] = {
27522,
},
["Obsidianrüstung"] = {
27539,
},
["Silence Trigger"] = {
27561,
},
["Q. Pido"] = {
27570,
},
["Rosenblütenregen"] = {
27571,
},
["Schwerer Obsidiangürtel"] = {
27585,
},
["Gezackter Obsidianschild"] = {
27586,
},
["Dicke Obsidianbrustplatte"] = {
27587,
},
["Leichter Obsidiangürtel"] = {
27588,
},
["Dunkler Griff des Zerstörers"] = {
27589,
},
["Obsidianpanzertunika"] = {
27590,
},
["Extradimensionaler Geisterdetektor"] = {
27616,
},
["Eisblock"] = {
361059,
397291,
397292,
397293,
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
["Geschenk der Freundschaft von Sturmwind"] = {
27664,
},
["Geschenk der Freundschaft von Eisenschmiede"] = {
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
["Geschenk der Freundschaft von Donnerfels"] = {
27670,
},
["Geschenk der Freundschaft von Unterstadt"] = {
27671,
},
["Erfüllt mit chromatischer Macht"] = {
27675,
},
["Brotsack mit hausgemachtem Brot aus Sturmwind herstellen"] = {
27700,
},
["Kartenbündel von Sturmwind herstellen"] = {
27701,
},
["Pfänder der Treue von Sturmwind herstellen"] = {
27702,
},
["Kartenpaket von Eisenschmiede herstellen"] = {
27703,
},
["Pfänder der Treue von Eisenschmiede herstellen"] = {
27704,
},
["Kiste hausgemachtes Bier von Eisenschmiede herstellen"] = {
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
["Blumenkorb von Donnerfels herstellen"] = {
27714,
},
["Kartensammlung von Donnerfels herstellen"] = {
27715,
},
["Pfänder der Treue von Donnerfels herstellen"] = {
27716,
},
["Romantische Gedichtesammlung von Unterstadt herstellen"] = {
27717,
},
["Kartenstoß von Unterstadt herstellen"] = {
27718,
},
["Pfänder der Treue von Unterstadt herstellen"] = {
27719,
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
["Detonierendes Mana"] = {
92601,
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
["Dunkelrune"] = {
27869,
},
["Muskelkraft"] = {
27899,
},
["Großes Ausweichen"] = {
27906,
47051,
47766,
},
["Disziplinarsstab"] = {
27907,
},
["Überragende Heilung"] = {
27911,
},
["Erstklassige Vielseitigkeit"] = {
27913,
33991,
},
["Seelenstärke"] = {
27914,
27950,
67699,
67753,
},
["[PH] Get Token"] = {
27922,
},
["Geschicklichkeit"] = {
27951,
},
["Außergewöhnliche Gesundheit"] = {
27957,
},
["Außergewöhnliches Mana"] = {
27958,
},
["Außergewöhnliche Werte"] = {
27960,
},
["Erhebliche Rüstung"] = {
27961,
28502,
33992,
},
["Erhebliches Schlagen"] = {
27967,
},
["Potenz"] = {
27972,
268523,
},
["Erhebliche Zaubermacht"] = {
27975,
33997,
},
["Erhebliche Beweglichkeit"] = {
27977,
44529,
54494,
60663,
74213,
},
["Sonnenfeuer"] = {
27981,
},
["Seelenfrost"] = {
27982,
},
["Mungo"] = {
27984,
},
["Zauberflut"] = {
28003,
},
["Meister des Kampfes"] = {
28004,
},
["Überragendes Manaöl"] = {
28013,
28016,
},
["Überragendes Zauberöl"] = {
28017,
28019,
},
["Arkaner Staub"] = {
28021,
},
["Großer Prismasplitter"] = {
28022,
},
["Blitzschnell"] = {
60346,
},
["Urluft herstellen"] = {
28100,
},
["Urerde herstellen"] = {
28101,
},
["Urfeuer herstellen"] = {
28102,
},
["Urwasser herstellen"] = {
28103,
},
["Urschatten herstellen"] = {
28104,
},
["Urmana herstellen"] = {
28105,
},
["Urleben herstellen"] = {
28106,
},
["Blitz"] = {
333976,
452222,
},
["Kraftwoge"] = {
29271,
29308,
},
["Macht des Wächters"] = {
28142,
28143,
28144,
28145,
},
["Portal: Karazhan"] = {
28148,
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
["Aquantion beschwören"] = {
28226,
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
["Energieerfüllten Kristall platzieren"] = {
28247,
},
["Knusperspinne Surprise"] = {
28267,
},
["Blutdistel"] = {
28273,
},
["Aschenbringer"] = {
28282,
265170,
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
["Mumifizierte Trollüberreste verbrennen"] = {
28451,
},
["Dunkler Schlag"] = {
215444,
},
["Eisenrankenbrustplatte"] = {
28461,
},
["Eisenrankenhandschuhe"] = {
28462,
},
["Eisenrankengürtel"] = {
28463,
},
["Dornenholzhelm"] = {
28472,
},
["Dornenholzstiefel"] = {
28473,
},
["Dornenholzgürtel"] = {
28474,
},
["Sylvanweste"] = {
28480,
},
["Sylvankrone"] = {
28481,
},
["Sylvanschultern"] = {
28482,
},
["Gebräu des Geißelbanns"] = {
28486,
},
["Terky"] = {
28487,
},
["Macht des Geißelbanns"] = {
28488,
},
["Camouflage"] = {
28489,
},
["Erhebliche Stärke"] = {
28490,
33995,
96261,
},
["Erhebliche Frostmacht"] = {
28493,
},
["Trank der Wahnsinnsstärke"] = {
28494,
28550,
},
["Mächtige Beweglichkeit"] = {
28497,
95471,
},
["Erhebliche Feuermacht"] = {
28501,
},
["Erhebliche Schattenmacht"] = {
28503,
},
["Erheblicher traumloser Schlaf"] = {
28504,
},
["Poley"] = {
28505,
},
["Heldentrank"] = {
28506,
28563,
},
["Zerstörung"] = {
28508,
},
["Schwächung"] = {
75192,
},
["Eisenschild"] = {
28515,
},
["Strom des Sonnenbrunnens"] = {
28516,
},
["Fläschchen der Stärkung"] = {
28518,
},
["Fläschchen der mächtigen Vielseitigkeit"] = {
28519,
},
["Fläschchen des unerbittlichen Angriffs"] = {
28520,
},
["Fläschchen des blendenden Lichts"] = {
28521,
},
["Teufelsblüte"] = {
28527,
187681,
},
["Schadenserhöhung für Mehrfachschuss"] = {
28539,
},
["Fläschchen des reinen Todes"] = {
28540,
},
["Elixier der Tarnung"] = {
28543,
},
["Schleichtrank"] = {
28546,
},
["Verschleierung"] = {
28548,
},
["Elixier der erheblichen Frostmacht"] = {
28549,
},
["Elixier des suchenden Auges"] = {
28552,
},
["Elixier der erheblichen Beweglichkeit"] = {
28553,
},
["Verschleierungstrank"] = {
28554,
},
["Erstklassiger Manatrank"] = {
28555,
},
["Elixier der erheblichen Feuermacht"] = {
28556,
},
["Elixier der erheblichen Verteidigung"] = {
28557,
},
["Elixier der erheblichen Schattenmacht"] = {
28558,
},
["Erheblicher Trank des traumlosen Schlafs"] = {
28562,
},
["Tempotrank"] = {
28564,
},
["Zerstörungstrank"] = {
28565,
},
["Transmutieren: Urluft zu Urfeuer"] = {
28566,
},
["Transmutieren: Urerde zu Urwasser"] = {
28567,
},
["Transmutieren: Urfeuer zu Urerde"] = {
28568,
},
["Transmutieren: Urwasser zu Urluft"] = {
28569,
},
["Elixier des erheblichen Magierbluts"] = {
28570,
},
["Erheblicher Feuerschutztrank"] = {
28571,
},
["Erheblicher Frostschutztrank"] = {
28572,
},
["Erheblicher Naturschutztrank"] = {
28573,
},
["Erheblicher Arkanschutztrank"] = {
28575,
},
["Erheblicher Schattenschutztrank"] = {
28576,
},
["Erheblicher Heiligschutztrank"] = {
28577,
},
["Elixier der Schwächung"] = {
28578,
},
["Eisenschildtrank"] = {
28579,
},
["Überlebenden Draenei heilen"] = {
28624,
},
["Neutralisierungswirkstoff verwenden"] = {
28700,
},
["Flammenkappe"] = {
28714,
},
["Alptraumsaat"] = {
28726,
},
["Flinky"] = {
28738,
},
["Dr. Wackel"] = {
28739,
},
["Schnurri die Ratte"] = {
28740,
},
["Quest - Prepare Field Duty Papers"] = {
28745,
},
["Manazuwachs"] = {
28760,
},
["Wappen des Schlächters"] = {
28777,
},
["Loathebs Abglanz"] = {
28778,
},
["Essenz Saphirons"] = {
28779,
},
["Das Auge des Todes"] = {
28780,
},
["Wort des Tauens"] = {
28800,
},
["Brennstoff ins Freudenfeuer werfen"] = {
28806,
},
["Erhöhte kritische Trefferchance"] = {
180962,
},
["Das Auge des Schwunds"] = {
28862,
},
["Kuss der Spinne"] = {
28866,
},
["Untotentöter 60"] = {
28870,
},
["Geist des Sommers"] = {
28871,
},
["Increase Spell Dam Undead 26"] = {
28876,
},
["Geweihte Waffe"] = {
28891,
37360,
},
["Gesegnetes Zauberöl"] = {
28898,
},
["Glänzender Blutgranat"] = {
28903,
},
["Klobiger Blutgranat"] = {
28905,
},
["Gravierter Flammenspessarit"] = {
28910,
},
["Tollkühner Flammenspessarit"] = {
28912,
},
["Glitzernder Schattendraenit"] = {
28914,
},
["Machtvoller Flammenspessarit"] = {
28915,
},
["Strahlender Tiefenperidot"] = {
28916,
},
["Gezackter Tiefenperidot"] = {
28917,
},
["Majestätischer Tiefenperidot"] = {
28918,
},
["Zeitloser Schattendraenit"] = {
28925,
},
["Geläuterter Schattendraenit"] = {
28927,
},
["Veränderlicher Schattendraenit"] = {
28933,
},
["Stattlicher Schattendraenit"] = {
28936,
},
["Glatter Golddraenit"] = {
28944,
},
["Fragiler Golddraenit"] = {
28947,
},
["Massiver Azurmondstein"] = {
28948,
},
["Gediegener Azurmondstein"] = {
28950,
},
["Funkelnder Azurmondstein"] = {
28953,
},
["Stürmischer Azurmondstein"] = {
28955,
},
["Verwandlung: Tänzer"] = {
29004,
},
["Blubbernde Erfrischung"] = {
29006,
},
["Prickelnder Energietrank"] = {
29029,
},
["Süße Sommerleckerei"] = {
29041,
},
["Nachtelfischen Mondkristall deaktivieren"] = {
29049,
},
["Frischer roter Apfel"] = {
29055,
},
["Todesstreitross von Naxxramas"] = {
29059,
},
["Herrschaftsstab"] = {
29070,
},
["Held der Dämmerung"] = {
29112,
29113,
},
["Smorcs toasten"] = {
29116,
},
["Augenschmerzblaster"] = {
30740,
},
["Elektrische Entladung"] = {
29150,
},
["Stygischer Griff"] = {
29162,
},
["Hölleneberfleisch läutern"] = {
29200,
},
["Feuriges Festgebräu"] = {
47175,
},
["Schimmerstarkbier"] = {
29236,
217498,
},
["Angereicherte Wildschlagwurzel"] = {
29251,
},
["Kristallisierte Manarückstände"] = {
29276,
},
["Signalstein platzieren"] = {
29279,
},
["Reinigungsphiole"] = {
29297,
},
["Aschenelementar beschwören"] = {
29305,
},
["Kondensiertes Manapulver"] = {
29312,
},
["Quest - Healing Salve"] = {
29314,
},
["Testpioniersprengladung"] = {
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
["Geweihten Kristall freigeben"] = {
29343,
},
["Spezialgebräu aus Goldnebel"] = {
29348,
},
["Leerwandler einschließen"] = {
29364,
},
["Leuchtsignal entzünden"] = {
29384,
},
["Junges Kaliriweibchen einfangen"] = {
29435,
},
["Einladung zu Saltherils Hafenfeier"] = {
29451,
},
["Teufelsstahlschildstachel"] = {
29454,
29657,
},
["Stärke der Geißel"] = {
29467,
},
["Unverwüstlichkeit der Geißel"] = {
29475,
},
["Standhaftigkeit der Geißel"] = {
29480,
},
["Macht der Geißel"] = {
29483,
},
["Frostpfeil"] = {
29501,
},
["Panzer des Wühlers"] = {
29506,
},
["Geringer Zauberschutz der Abschirmung"] = {
29507,
29728,
},
["Gift des Apothekers"] = {
29517,
},
["Nisteleulkin immunisieren"] = {
29528,
},
["Azurphiole füllen"] = {
29542,
},
["Adamantitschlägel"] = {
29566,
},
["Adamantitbeil"] = {
29568,
},
["Adamantitdolch"] = {
29569,
},
["Adamantitrapier"] = {
29571,
},
["Jom Gabbar"] = {
29602,
},
["Adamantitarmschienen"] = {
29603,
},
["Adamantithandschuhe"] = {
29605,
},
["Adamantitbrustplatte"] = {
29606,
},
["Verzauberter Adamantitgürtel"] = {
29608,
},
["Verzauberte Adamantitbrustplatte"] = {
29610,
},
["Verzauberte Adamantitstiefel"] = {
29611,
},
["Verzauberte Adamantitgamaschen"] = {
29613,
},
["Flammenbannarmschienen"] = {
29614,
},
["Flammenbannhelm"] = {
29615,
},
["Flammenbannhandschuhe"] = {
29616,
},
["Flammenbannbrustplatte"] = {
29617,
},
["Teufelsstahlhandschuhe"] = {
29619,
},
["Teufelsstahlgamaschen"] = {
29620,
},
["Teufelsstahlhelm"] = {
29621,
},
["Stulpen des eisernen Turms"] = {
29622,
},
["Brennende Kanonenkugel"] = {
29625,
},
["Khoriumgürtel"] = {
29628,
},
["Khoriumhose"] = {
29629,
},
["Khoriumstiefel"] = {
29630,
},
["Stachelschuss"] = {
29634,
},
["Flammende Patrone"] = {
29635,
},
["Stich des Bewahrers"] = {
29637,
},
["Zornstahlhandschuhe"] = {
29642,
},
["Zornstahlhelm"] = {
29643,
},
["Zornstahlbrustplatte"] = {
29645,
},
["Flinkstahlhandschuhe"] = {
29648,
},
["Brustplatte des Erdfriedens"] = {
29649,
},
["Teuflischer Wetzstein"] = {
194484,
},
["Adamantitwetzstein"] = {
29656,
},
["Teufelszornstulpen"] = {
29658,
},
["Stahlgriffstulpen"] = {
29662,
},
["Helm des Sturms"] = {
29663,
},
["Helm des tapferen Verteidigers"] = {
29664,
},
["Helm der Eidestreue"] = {
29668,
},
["Schwarze Teufelsstahlarmschienen"] = {
29669,
},
["Armschienen der grünen Festung"] = {
29671,
},
["Gesegnete Armschienen"] = {
29672,
},
["Transmutieren: Urmacht"] = {
29688,
},
["Teufelsstahllangschwert"] = {
29692,
},
["Khoriumchampion"] = {
29693,
},
["Teuflisch scharfe Kampfaxt"] = {
29694,
},
["Teufelsstahlschneide"] = {
29695,
},
["Runenverzierter Hammer"] = {
29696,
},
["Teufelsgehärteter Schlägel"] = {
29697,
},
["Runenverzierte Eterniumklinge"] = {
29698,
},
["Todeslied"] = {
29699,
},
["Hand der Ewigkeit"] = {
29700,
},
["Großer Zauberschutz der Abschirmung"] = {
29720,
29729,
},
["Ahnengeistwolf rufen"] = {
29731,
},
["Avruus Kugel"] = {
29764,
},
["Baumsetzling einpflanzen"] = {
29773,
},
["Mirrens alkoholischen Hut benutzen"] = {
29830,
},
["Körperlose Präsenz"] = {
230080,
},
["Kräfte sammeln"] = {
469930,
},
["Todesblüte"] = {
275974,
},
["Fischernetz auswerfen"] = {
29866,
},
["Ungebundenes Mana"] = {
230140,
},
["Instabile Magie"] = {
215857,
1234413,
1234414,
1234415,
1234416,
},
["Elfische Handschellen"] = {
29909,
},
["Gefangenes Tier füttern"] = {
29917,
},
["Klaffendes Maul"] = {
275968,
},
["Flammenkranz"] = {
230257,
},
["Massenverwandlung"] = {
361095,
},
["Drachenodem"] = {
371846,
397233,
397234,
397235,
},
["Einäschern"] = {
128275,
},
["Roboter beschwören"] = {
30009,
},
["Naias beschwören"] = {
30015,
},
["Carindas Vergeltung"] = {
30077,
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
["Uthers Grabmal entweihen"] = {
30098,
},
["Wahnsinnigen Drachenfalken zähmen"] = {
30099,
},
["Alte Bachtatze zähmen"] = {
30102,
},
["Nebelfledermaus zähmen"] = {
30105,
},
["Verfolgung"] = {
474095,
},
["Ash'ana"] = {
30152,
},
["Hippogryphenjunges"] = {
30156,
},
["Lila Feuerwerk"] = {
30161,
},
["Lila Ogerkostüm"] = {
30167,
},
["Reitschildkröte"] = {
30174,
},
["Weidenmann verbrennen"] = {
30212,
},
["Teufelseisenbombe"] = {
30216,
},
["Adamantitgranate"] = {
30217,
},
["Reine Wasserprobe"] = {
30226,
},
["Teufelsglut erhalten"] = {
30230,
},
["Extremsicht"] = {
30249,
},
["Adamantitzielfernrohr"] = {
30250,
30329,
},
["Khoriumzielfernrohr"] = {
30252,
30332,
},
["Geeichtes Eterniumzielfernrohr"] = {
30260,
30334,
},
["Kampfroboter beschwören"] = {
30261,
},
["Weißes Rauchsignal"] = {
30262,
30341,
},
["Rotes Rauchsignal"] = {
30263,
30342,
},
["Grünes Rauchsignal"] = {
30264,
30344,
},
["Blaues Rauchsignal"] = {
30265,
30343,
},
["Geschärfte Sinne"] = {
30297,
221748,
},
["Baumverkleidung"] = {
30298,
},
["Adamantitgewehr"] = {
30313,
},
["Teufelsstahlschießeisen"] = {
30314,
},
["Verschnörkeltes Khoriumgewehr"] = {
30315,
},
["Zahnradbrille"] = {
30316,
},
["Energieverstärkungsbrille"] = {
30317,
},
["Ultraspektropische Enthüllungsbrille"] = {
30318,
},
["Extremsichtbrille"] = {
30325,
},
["Krachbummroboter"] = {
30337,
},
["Werkzeugkasten aus Teufelseisen"] = {
30348,
},
["Werkzeugkasten aus Titan"] = {
30349,
},
["Arkane Infusion"] = {
51987,
},
["Käfig der Sichelklauen öffnen"] = {
30406,
},
["Reinstes Wasser einschenken"] = {
30408,
},
["Übersetzungsfibel der Furbolgs lesen"] = {
30419,
},
["Gas extrahieren"] = {
30427,
48929,
},
["Elementare Zephyriumladung"] = {
30434,
30547,
},
["Kleintier vergrößern"] = {
30435,
},
["Raketenstiefel gestartet"] = {
51582,
},
["Fast perfekte Unverwundbarkeit"] = {
30458,
},
["Die Größere"] = {
30461,
},
["Super Pioniersprengladung"] = {
30486,
},
["Sicht des Sehers"] = {
30489,
},
["Geflügelisierer"] = {
30507,
},
["Verstärkter Helm des Vorarbeiters"] = {
30519,
},
["Flammengeschütz"] = {
30526,
},
["Schockdrosselnder Partikelextraktor"] = {
30548,
},
["Erlösung des Gefallenen"] = {
30550,
228859,
},
["Heiltrankeinspritzung"] = {
30551,
67486,
},
["Manatrankeinspritzung"] = {
30552,
67487,
},
["Zorn der Titanen"] = {
30557,
228916,
},
["Raketenstiefel Xtrem"] = {
30556,
},
["Vermächtnis des Bergkönigs"] = {
30562,
228807,
},
["Qual des Worgen"] = {
30567,
228849,
},
["Abdruck des Monuments erschaffen"] = {
30602,
},
["Kristallprobe entnehmen"] = {
30611,
30612,
30617,
},
["Nahrung platzieren"] = {
30635,
312271,
312272,
312273,
312274,
312275,
312276,
312277,
312278,
312279,
312280,
312281,
312282,
312283,
312284,
312285,
312286,
312287,
312288,
312289,
},
["Gaswolken aufspüren"] = {
30645,
},
["Stachelkriecher zähmen"] = {
30646,
},
["Großen Grünschreiter zähmen"] = {
30653,
},
["Nachtpirscher zähmen"] = {
30654,
},
["Teufelsextrakt"] = {
40396,
},
["Summon Kessel's Elekk Trigger"] = {
30840,
},
["Vitalität des Fährtenlesers"] = {
30845,
},
["Einsicht des Fährtenlesers"] = {
30847,
},
["Wildheit des Fährtenlesers"] = {
30848,
},
["Murloc markieren"] = {
30877,
},
["Aspekt von Keanna"] = {
30978,
},
["Banner der Draenei platzieren"] = {
30988,
},
["Frostabsorption"] = {
30994,
232499,
},
["Feuerabsorption"] = {
30997,
},
["Naturabsorption"] = {
30999,
},
["Schattenabsorption"] = {
31000,
},
["Arkanabsorption"] = {
31002,
232500,
},
["Käfig der Prinzessin der Tannenruhfeste öffnen"] = {
31003,
},
["Dicke Teufelsstahlhalskette"] = {
31023,
31067,
},
["Lebendiger Rubinanhänger"] = {
31024,
31068,
},
["Geflochtene Eterniumkette"] = {
31025,
31070,
},
["Zärtliche Morgenröte"] = {
31026,
31072,
},
["Auge der Nacht"] = {
31033,
31071,
},
["Kette der Nebeleule"] = {
31035,
31076,
},
["Grüne Flamme"] = {
32981,
},
["Teufelsstahleber"] = {
31038,
},
["Dämmersteinkrebs"] = {
31039,
},
["Lebendige Rubinschlange"] = {
31040,
},
["Talasiteule"] = {
31045,
},
["Nachtaugenpanther"] = {
31047,
},
["Khoriumband der Schatten"] = {
31053,
},
["Khoriumband des Frosts"] = {
31054,
},
["Khoriuminfernoband"] = {
31055,
},
["Khoriumband des Laubs"] = {
31056,
},
["Arkanes Khoriumband"] = {
31057,
},
["Schwerer Teufelsstahlring"] = {
31058,
},
["Feiner Eterniumring"] = {
31060,
},
["Eterniumband der Loderflamme"] = {
31061,
},
["Anhänger der Eisflamme"] = {
31062,
},
["Anhänger des Tauens"] = {
31063,
},
["Anhänger des Erlöschens"] = {
31064,
},
["Anhänger der Schattenneige"] = {
31065,
},
["Anhänger der Nullrune"] = {
31066,
},
["Kronenreif der grünen Flamme"] = {
31077,
},
["Reif der arkanen Macht"] = {
31078,
},
["Figur - Teufelsstahleber"] = {
31079,
},
["Figur - Dämmersteinkrebs"] = {
31080,
},
["Figur - Lebendige Rubinschlange"] = {
31081,
},
["Figur - Talasiteule"] = {
31082,
},
["Figur - Nachtaugenpanther"] = {
31083,
},
["Klobiger lebendiger Rubin"] = {
31084,
},
["Feingeschliffener lebendiger Rubin"] = {
31085,
},
["Glänzender lebendiger Rubin"] = {
31088,
},
["Fragiler Dämmerstein"] = {
31090,
},
["Scheinender lebendiger Rubin"] = {
31091,
},
["Gediegener Stern der Elune"] = {
31092,
},
["Stürmischer Stern der Elune"] = {
31095,
},
["Glatter Dämmerstein"] = {
31097,
},
["Massiver Stern der Elune"] = {
31098,
},
["Mystischer Dämmerstein"] = {
31101,
},
["Stattliches Nachtauge"] = {
31102,
},
["Veränderliches Nachtauge"] = {
31103,
},
["Zeitloses Nachtauge"] = {
31104,
},
["Gravierter Edeltopas"] = {
31106,
},
["Machtvoller Edeltopas"] = {
31107,
},
["Tollkühner Edeltopas"] = {
31108,
},
["Glitzerndes Nachtauge"] = {
31109,
},
["Strahlender Talasit"] = {
31111,
},
["Geläutertes Nachtauge"] = {
31112,
},
["Gezackter Talasit"] = {
31113,
},
["Medivhs Tagebuch"] = {
31114,
},
["Ekliptik markieren"] = {
31118,
},
["Konstellationen eintragen"] = {
31120,
},
["Planetenbahnen einzeichnen"] = {
31121,
},
["Funkelnder Stern der Elune"] = {
31149,
},
["Lichtenergie sammeln"] = {
45351,
},
["Schimmerndes Gefäß"] = {
31225,
},
["Drachenknochen einäschern"] = {
31268,
},
["Aasschwarm"] = {
225131,
},
["Signalleuchtfeuer"] = {
31333,
77488,
163878,
195071,
},
["Netherstoffnetz"] = {
31367,
},
["Schweres Netherstoffnetz"] = {
31368,
31461,
},
["Silberner Zauberfaden"] = {
31369,
31431,
},
["Goldener Zauberfaden"] = {
31370,
31433,
},
["Mystischer Zauberfaden"] = {
31371,
31430,
},
["Runenverzierter Zauberfaden"] = {
31372,
31432,
},
["Zauberstoff"] = {
31373,
},
["Armschienen des Unerschütterlichen"] = {
31434,
},
["Armschienen der Verwüstung"] = {
31435,
},
["Schwarzgestreifte Armschienen"] = {
31437,
},
["Umhang der schwarzen Leere"] = {
31438,
},
["Umhang der Ewigkeit"] = {
31440,
},
["Weißer Arzneikittel"] = {
31441,
},
["Gurt des Unerschütterlichen"] = {
31442,
},
["Gurt der Zerstörung"] = {
31443,
},
["Schwarzer Gürtel des Wissens"] = {
31444,
},
["Cape der Entschlossenheit"] = {
31448,
},
["Wickeltuch der Vergeltung"] = {
31449,
},
["Managewirkter Umhang"] = {
31450,
},
["Hose des weißen Heilers"] = {
31451,
},
["Hose des Zauberschlags"] = {
31452,
},
["Hose des Schlachtenzaubers"] = {
31453,
},
["Kapuze des weißen Heilers"] = {
31454,
},
["Kapuze des Zauberschlags"] = {
31455,
},
["Kapuze des Schlachtenzaubers"] = {
31456,
},
["Juwelenbeutel"] = {
31459,
},
["Drachenhelfer im schwarzen Fenn beschwören"] = {
31479,
},
["Reparieren"] = {
239187,
239189,
250209,
316364,
333306,
333690,
404322,
},
["Wasserprobe der Blutmythosinsel"] = {
31549,
},
["Sturmkrähenamulett"] = {
31606,
},
["Rückkehr zu Temper"] = {
31613,
},
["Kraftquelle deaktivieren"] = {
31614,
},
["Stärke der Erde"] = {
273461,
},
["Antimagische Hülle"] = {
371909,
397272,
397273,
397274,
},
["Seltsames Gefühl"] = {
31694,
193841,
},
["Erlass des Schattengewölbes"] = {
31696,
},
["Statische Aufladung"] = {
136082,
443663,
443670,
},
["Eisenrankensamenkörner"] = {
31736,
},
["Speerwurf"] = {
137660,
156304,
231976,
},
["Heiliger Blitz"] = {
230015,
},
["Hülle der Abschreckung"] = {
31771,
},
["Fokussierte Gedanken"] = {
31794,
},
["Atiesh"] = {
31796,
},
["Nagrandkirsche"] = {
31920,
},
["Beseeltes Feuer"] = {
31927,
},
["Murlockäfig beschwören"] = {
31949,
},
["Fire Bomb Trigger"] = {
31958,
},
["Feuerbombe"] = {
314806,
},
["Gordawgs Fels werfen"] = {
32001,
},
["Expeditionsleuchtfeuer"] = {
32027,
},
["Elunes Umarmung"] = {
32028,
},
["Gurok beschwören"] = {
32036,
},
["Wildfenntotem"] = {
32037,
},
["Illusion eines Vogelgeists"] = {
32038,
},
["Violetter Aufzeichnungskristall"] = {
32042,
},
["Gunst der Ehrenfeste"] = {
32098,
},
["Gunst von Thrallmar"] = {
32096,
},
["Heilkräftiges Sumpfmoos"] = {
32125,
},
["Talisman der Horde"] = {
32140,
},
["Flüssiges Feuer"] = {
32146,
},
["Schlachtstandarte der Mag'har platzieren"] = {
32205,
},
["Vermeidung"] = {
32600,
146343,
},
["Goldener Greif"] = {
32235,
},
["Schwarzer Greif"] = {
32239,
},
["Weißer Greif"] = {
32240,
},
["Schneller blauer Greif"] = {
32242,
},
["Lohfarbener Windreiter"] = {
32243,
},
["Blauer Windreiter"] = {
32244,
},
["Grüner Windreiter"] = {
32245,
},
["Schneller roter Windreiter"] = {
32246,
},
["Corkis Gefängnis öffnen"] = {
32249,
32255,
32384,
},
["Raue Steinstatue"] = {
32254,
},
["Geringe Rune des Schutzes"] = {
32274,
},
["Großer Schutz"] = {
104401,
},
["Große Rune des Schutzes"] = {
32282,
32285,
},
["Konzentriertes Feuer"] = {
278531,
},
["Schneller roter Greif"] = {
32289,
},
["Schneller grüner Greif"] = {
32290,
},
["Schneller purpurfarbener Greif"] = {
32292,
},
["Schneller grüner Windreiter"] = {
32295,
},
["Schneller gelber Windreiter"] = {
32296,
},
["Schneller lila Windreiter"] = {
32297,
},
["Netherwelpe"] = {
32298,
},
["Langstielpilz"] = {
32304,
},
["Fliegenpilzgift"] = {
32305,
},
["Ogerbanner der Totschläger aufstellen"] = {
32307,
},
["Banner von Kil'sorge aufstellen"] = {
32314,
},
["Gefängnis der Totschläger öffnen"] = {
32347,
},
["Fokussierte Macht"] = {
32355,
},
["Brennender Hass"] = {
32362,
},
["Macht des Gebets"] = {
32367,
},
["Rüstungsset des Verteidigers"] = {
32398,
32457,
},
["Rüstungsset des Magisters"] = {
32399,
32458,
},
["Rauchsignale erzeugen"] = {
32408,
},
["Bequeme Einlegesohlen"] = {
32426,
32482,
},
["Verteidigung des Shalasverstecks neutralisieren"] = {
32446,
},
["Knotenhautleder"] = {
163205,
},
["Schweres Knotenhautleder"] = {
32455,
},
["Reitgerte"] = {
32461,
47103,
},
["Schicker lilafarbener Hut"] = {
32485,
},
["Schicker Abenteurerhut"] = {
32487,
},
["Schicker purpurfarbener Hut"] = {
32488,
},
["Schicker Dschungelhut"] = {
32489,
},
["Teufelslederhandschuhe"] = {
32490,
},
["Teufelslederstiefel"] = {
32493,
},
["Teufelsledergamaschen"] = {
32494,
},
["Schwere Grollhufweste"] = {
32495,
},
["Schwere Grollhufgamaschen"] = {
32496,
},
["Schwere Grollhufstiefel"] = {
32497,
},
["Gürtel des Teufelspirschers"] = {
32498,
},
["Armschienen des Teufelspirschers"] = {
32499,
},
["Brustplatte des Teufelspirschers"] = {
32500,
},
["Netherzorngürtel"] = {
32501,
},
["Netherzorngamaschen"] = {
32502,
},
["Netherzornstiefel"] = {
32503,
},
["Bauplan der Arkanen Bombe - Seite 1 (Allianz)"] = {
32574,
},
["Bauplan der Arkanen Bombe - Seite 2 (Allianz)"] = {
32575,
},
["Bauplan der Arkanen Bombe - Seite 3 (Allianz)"] = {
32576,
},
["Bauplan der Arkanen Bombe - Seite 4 (Allianz)"] = {
32577,
},
["Gor'dreks Salbe"] = {
32578,
},
["Heimtückischer mächtiger Fetisch"] = {
32580,
},
["Altar läutern"] = {
32633,
},
["Wahrsagezauber"] = {
34717,
},
["Extrakt des Jenseits"] = {
32646,
},
["Mit den Ahnen kommunizieren"] = {
32649,
},
["Brandbombe platzieren"] = {
32744,
},
["Transmutieren: Erdsturmdiamant"] = {
32765,
},
["Transmutieren: Himmelsfeuerdiamant"] = {
32766,
},
["Segen des Lichts"] = {
220058,
},
["Grobe Steinstatue"] = {
32802,
},
["Schwere Steinstatue"] = {
32803,
},
["Robuste Steinstatue"] = {
32804,
},
["Verdichtete Steinstatue"] = {
32805,
},
["Urzeitliche Steinstatue"] = {
32806,
32810,
},
["Violettes Rauchsignal"] = {
32812,
32814,
},
["Draeneiüberreste erlösen"] = {
32834,
},
["Seelendieb"] = {
166353,
},
["Mächtiger Erdsturmdiamant"] = {
32866,
},
["Stärkender Erdsturmdiamant"] = {
32867,
},
["Harter Erdsturmdiamant"] = {
32868,
},
["Grober Erdsturmdiamant"] = {
32869,
},
["Bemerkenswerter Erdsturmdiamant"] = {
32870,
},
["Zerstörerischer Himmelsfeuerdiamant"] = {
32871,
},
["Mystischer Himmelsfeuerdiamant"] = {
32872,
},
["Flüchtiger Himmelsfeuerdiamant"] = {
32873,
},
["Rätselhafter Himmelsfeuerdiamant"] = {
32874,
},
["Todesgriff"] = {
361126,
397224,
397225,
397226,
},
["Starren"] = {
195503,
},
["Stoizismus"] = {
32957,
},
["Schockweitenbonus"] = {
32973,
},
["Große Planaressenz"] = {
32977,
},
["Geringe Planaressenz"] = {
32978,
},
["Belagerungsmaschine der Horde in Brand setzen"] = {
32979,
},
["Essenz verzehren"] = {
33012,
},
["Leben verzehren"] = {
33014,
},
["Bonus für 'Blitzschlagschild'"] = {
33020,
},
["Magischer Flusskrebs"] = {
33050,
},
["Wünscht Euch was"] = {
33060,
},
["Abklingzeitverringerung von Dämonischer Zirkel"] = {
33063,
},
["Reichweitenbonus für Feuerschlag"] = {
33066,
},
["Belagerungsmaschine der Allianz in Brand setzen"] = {
33067,
},
["Wachsamkeit des Kolosses"] = {
33089,
},
["Entschlossenheit"] = {
411126,
},
["Luchssteak"] = {
33276,
},
["Geröstete Mondweidenlenden"] = {
33277,
},
["Fledermausbissen"] = {
33278,
},
["Bussardbissen"] = {
33279,
},
["Heißer Hetzer"] = {
33284,
},
["Schwarzgebratener Basilisk"] = {
33286,
},
["Gerösteter Grollhuf"] = {
33287,
},
["Doppelwarper"] = {
33288,
},
["Talbuksteak"] = {
33289,
},
["Schwarzgebratene Forelle"] = {
33290,
},
["Teufelsfinne Supreme"] = {
33291,
},
["Schwarzgebratener Sporenfisch"] = {
33292,
},
["Gegrillter Matschflosser"] = {
33293,
},
["Gedünstete Blauflosse"] = {
33294,
},
["Goldfischstäbchen"] = {
33295,
},
["Würziger Flusskrebs"] = {
33296,
},
["Pilzpsychose"] = {
33297,
},
["Erhebliche Heilung"] = {
33999,
34010,
},
["Meisterkoch"] = {
33361,
},
["Beschleunigte Besserung"] = {
33400,
},
["Adamantitpanzer"] = {
33479,
},
["Geheimnis des Herzens"] = {
33486,
},
["Rasend schnell"] = {
33489,
},
["Gesundheit wiederherstellen"] = {
33510,
},
["Teufelskanone: Hass"] = {
33531,
},
["Teufelskanone: Angst"] = {
33532,
},
["Quälende Erinnerungen"] = {
33648,
101288,
127926,
194607,
},
["Zorn des Entwirrers"] = {
60066,
},
["Nethermodulator abwerfen"] = {
33655,
},
["Schneller pinkfarbener Falkenschreiter"] = {
33660,
},
["Arkane Energie"] = {
33662,
144073,
144108,
},
["Wildheit"] = {
33667,
144074,
},
["Hartnäckigkeit"] = {
33668,
40538,
45049,
},
["Sprengkörper werfen"] = {
33670,
117631,
279100,
},
["Teleport: Shattrath"] = {
46149,
},
["Nekroggs Schlüssel"] = {
33715,
},
["Elixier des Ansturms"] = {
33720,
},
["Zaubermachtelixier"] = {
33721,
},
["Elixier des Meisters"] = {
33726,
},
["Elixier des Adepten"] = {
54452,
},
["Mit Macht erfüllter Pilz"] = {
33759,
},
["Fetter Gnom und kleine Elfe fallenlassen"] = {
33744,
},
["Mit Essenz erfüllter Pilz"] = {
33746,
},
["Unvergänglicher Tiefensporenfarn"] = {
33770,
},
["Tiefensporenkapsel"] = {
33772,
},
["Brand"] = {
206680,
302242,
428661,
},
["Abakus der Ungleichheit"] = {
33807,
},
["Häscherbrecher abwerfen"] = {
33824,
},
["Talisman der Allianz"] = {
33828,
},
["Reichweitenerhöhung für Wirbelsturm"] = {
33830,
},
["Schwere Bombe abwerfen"] = {
33836,
},
["Dampfpanzersteuerung verwenden"] = {
45257,
},
["Ansengen"] = {
345705,
},
["Schattenschlag"] = {
253323,
},
["Essenz des Lebens"] = {
33953,
101290,
127914,
195008,
},
["Anhänger vergraben"] = {
33980,
},
["Präzise Schläge"] = {
33994,
},
["Der Arkanistenstein"] = {
34000,
},
["Geringer Sturmangriff"] = {
34002,
},
["PvP-Macht"] = {
34003,
},
["Schnelligkeit der Katze"] = {
34007,
},
["Flinkheit des Ebers"] = {
34008,
},
["Erhebliche Ausdauer"] = {
34009,
62256,
},
["Seelenspiegel"] = {
34063,
95007,
},
["Lähmender Zweifel"] = {
273559,
},
["Unerschütterlicher Mut"] = {
34106,
},
["Glutexplosion"] = {
343538,
},
["Belmaras Folianten platzieren"] = {
34140,
},
["Dathrics Klinge platzieren"] = {
34141,
},
["Luminraths Mantel platzieren"] = {
34142,
},
["Cohliens Kappe platzieren"] = {
34144,
},
["Vereinigen"] = {
393995,
},
["Aussichtsloser Schutz"] = {
34199,
},
["Unendlicher Segen"] = {
34210,
},
["Batterie aufladen"] = {
34219,
},
["Kollaps"] = {
234142,
},
["Ruf des Nexus"] = {
34320,
},
["Waffe beschweren"] = {
34340,
322761,
322763,
},
["Blutjuwelen aufladen"] = {
34367,
},
["Mit Erzmagier Vargoth sprechen"] = {
34372,
},
["Schattenreflexion"] = {
222478,
},
["Runensteine sprengen"] = {
34387,
},
["Brauner Elekk"] = {
34406,
},
["Großer Eliteelekk"] = {
34407,
},
["Schattenrüstung"] = {
44631,
},
["Siegesrausch"] = {
378134,
},
["Verlagerung"] = {
38351,
},
["Meister der Taktik"] = {
92188,
},
["Ehre"] = {
34511,
40724,
125739,
144300,
},
["Furchtwiderstand 5"] = {
34514,
},
["Furchtwiderstand 8"] = {
34515,
},
["Netherschutz"] = {
34518,
},
["Gunst der Zeit"] = {
34519,
},
["Elementarenergieextraktor"] = {
34520,
},
["Blutelfenausrüstung verbrennen"] = {
34526,
},
["Drachenfaust"] = {
265274,
},
["Drachenmal"] = {
265276,
},
["Donner"] = {
445822,
},
["Donnergroll"] = {
265278,
},
["Liebe auf den ersten Blick"] = {
34584,
},
["Romulos Gift"] = {
34586,
},
["Feingeschliffener Blutgranat"] = {
34590,
},
["Casterrobe aus Karazhan"] = {
34598,
},
["Sonnenzornverkleidung"] = {
34603,
},
["Adamantitgewichtsstein"] = {
34608,
},
["Unerschütterlicher Hornbläser des Höllenfeuers"] = {
34622,
},
["Schrotthäscher X6000"] = {
34630,
},
["Rune von Kirin'Var aktivieren"] = {
34646,
},
["Gegengift verabreichen"] = {
34665,
154883,
265199,
265510,
269938,
},
["Schattensicht"] = {
170183,
283372,
},
["Wiederkehrende Macht"] = {
34749,
},
["Abzeichen des Beschützers"] = {
34750,
},
["Meleeschmuck von Magtheridon"] = {
34774,
},
["Dunkler Kriegstalbuk"] = {
34790,
},
["Roter Falkenschreiter"] = {
34795,
},
["Arkanhagel"] = {
273265,
},
["Triangulationspunkt Eins"] = {
34830,
},
["Triangulationspunkt Zwei"] = {
34857,
},
["Sphärenriss beschwören"] = {
34888,
},
["Sphärenrisse - Sphärennether sammeln"] = {
34893,
},
["Veraku herausfordern"] = {
34895,
},
["Kobaltblauer Kriegstalbuk"] = {
34896,
},
["Weißer Kriegstalbuk"] = {
34897,
},
["Silberner Kriegstalbuk"] = {
34898,
},
["Brauner Kriegstalbuk"] = {
34899,
},
["Inquisitorenwappen beschwören"] = {
34990,
},
["Ekkorash beschwören"] = {
34992,
},
["Lila Falkenschreiter"] = {
35018,
1250370,
},
["Blauer Falkenschreiter"] = {
35020,
},
["Schwarzer Falkenschreiter"] = {
35022,
},
["Schneller grüner Falkenschreiter"] = {
35025,
},
["Schneller lila Falkenschreiter"] = {
35027,
},
["Schneller Kriegsschreiter"] = {
35028,
},
["Sphärenriss am Leerengrat beschwören"] = {
35036,
},
["Band des ewigen Verteidigers"] = {
35077,
},
["Band des ewigen Champions"] = {
35080,
},
["Band des ewigen Weisen"] = {
35083,
},
["Band des ewigen Bewahrers"] = {
35086,
},
["Warpmessung"] = {
35113,
},
["Stillewiderstand 20%"] = {
35126,
},
["Blutschlägers Hauwegbier"] = {
35129,
},
["Bumm"] = {
400190,
},
["Bummbombe werfen"] = {
35139,
},
["Manawyrmling"] = {
35156,
},
["Segen des Silberwappens"] = {
35163,
194645,
},
["Essenz des Märtyrers"] = {
35165,
194637,
},
["Kampfeslust"] = {
35166,
194632,
194638,
1243871,
},
["Dämonentöter"] = {
35175,
},
["Verband"] = {
372009,
},
["Hitzewelle"] = {
1315083,
},
["Brauner Hase"] = {
35239,
},
["Vermessungsmarkierung platzieren"] = {
35246,
},
["Sonnenbrand"] = {
1249369,
},
["Teufelsschocker"] = {
35282,
},
["Klaffende Wunde"] = {
58279,
318272,
1227291,
},
["Gefängnis des Astraleums öffnen"] = {
35349,
},
["Temporalriss"] = {
35353,
},
["Inschrift des Schutzes"] = {
35355,
},
["Anzünder des Protektorats"] = {
35372,
},
["Große Inschrift des Schutzes"] = {
35402,
},
["Inschrift des Glaubens"] = {
35403,
},
["Große Inschrift des Glaubens"] = {
35404,
},
["Inschrift der Disziplin"] = {
35405,
},
["Große Inschrift der Disziplin"] = {
35406,
},
["Inschrift der Rache"] = {
35407,
},
["Samen der Wiederbelebung"] = {
35413,
},
["Große Inschrift der Rache"] = {
35417,
},
["Inschrift des Ritters"] = {
35432,
},
["Große Inschrift des Ritters"] = {
35433,
},
["Inschrift des Orakels"] = {
35434,
},
["Große Inschrift des Orakels"] = {
35435,
},
["Inschrift der Kugel"] = {
35436,
},
["Große Inschrift der Kugel"] = {
35437,
},
["Inschrift der Klinge"] = {
35438,
},
["Große Inschrift der Klinge"] = {
35439,
},
["Inschrift der Belastbarkeit"] = {
35441,
},
["Ältestenzorn des Lumpenpacks"] = {
35460,
},
["Trommeln der Panik"] = {
35474,
35538,
},
["Trommeln des Krieges"] = {
35475,
310463,
},
["Trommeln der Schlacht"] = {
35476,
35543,
},
["Trommeln des Tempos"] = {
35477,
35544,
},
["Trommeln der Wiederherstellung"] = {
35478,
35539,
},
["Kobrahautbeinrüstung"] = {
35488,
35549,
},
["Grollbalgbeinrüstung"] = {
35489,
35555,
},
["Netherkobrabeinrüstung"] = {
35490,
35554,
},
["Netherkluftbeinrüstung"] = {
35495,
35557,
},
["Zerstören"] = {
347129,
1270421,
1289909,
},
["Verzauberte Teufelsschuppengamaschen"] = {
35525,
},
["Verzauberte Teufelsschuppenhandschuhe"] = {
35526,
},
["Verzauberte Teufelsschuppenstiefel"] = {
35527,
},
["Flammenschuppenstiefel"] = {
35528,
},
["Flammenschuppengamaschen"] = {
35529,
},
["Verstärkte Bergbautasche"] = {
35530,
},
["Flammenschuppengürtel"] = {
35531,
},
["Verzauberte Grollhufgamaschen"] = {
35532,
},
["Verzauberte Grollhufhandschuhe"] = {
35533,
},
["Verzauberte Grollhufstiefel"] = {
35534,
},
["Lohenschildhose"] = {
35535,
},
["Lohenschildstiefel"] = {
35536,
},
["Lohenschildgürtel"] = {
35537,
},
["Kobraschuppenkapuze"] = {
35558,
},
["Kobraschuppenhandschuhe"] = {
35559,
},
["Windschuppenkapuze"] = {
35560,
},
["Kapuze des Urlebens"] = {
35561,
},
["Handschuhe der lebendigen Berührung"] = {
35562,
},
["Windtöterwickel"] = {
35563,
},
["Lebendiger Drachenschuppenhelm"] = {
35564,
},
["Irdene Netherschuppenstiefel"] = {
35567,
},
["Windstoßhandschuhe"] = {
35568,
},
["Netherdrachenhelm"] = {
35572,
},
["Netherdrachenhandschuhe"] = {
35573,
},
["Dicke Netherschuppenbrustplatte"] = {
35574,
},
["Terrorbestie peitschen"] = {
35673,
},
["Störer des Protektorats platzieren"] = {
35683,
},
["Elektroschocktherapie"] = {
35685,
},
["Gefängnis von Tyralius öffnen"] = {
35707,
},
["Grauer Elekk"] = {
35710,
},
["Lila Elekk"] = {
35711,
},
["Großer grüner Elekk"] = {
35712,
},
["Großer blauer Elekk"] = {
35713,
},
["Großer lila Elekk"] = {
35714,
},
["Fackel werfen"] = {
35724,
45819,
69228,
72940,
85600,
214114,
254058,
265957,
268665,
273646,
273860,
331621,
430764,
443565,
1227633,
},
["Stasiskammer des Astraleums öffnen"] = {
35725,
41267,
},
["Macht der Urahnen"] = {
35733,
},
["Phasenstörer abwerfen"] = {
35734,
},
["Teufelskanone sprengen"] = {
35738,
},
["Tor der Brennenden Legion schließen"] = {
35739,
},
["Socrethars Stein"] = {
35745,
},
["Diagnose des Kuppelgenerators starten"] = {
35755,
},
["Geschwächten Talbuk markieren"] = {
35771,
},
["Energiefeldmodulator"] = {
35772,
},
["Arkaner Sturm"] = {
304471,
387111,
397654,
397656,
397658,
},
["Blaue Motte"] = {
35907,
},
["Rote Motte"] = {
35909,
},
["Gelbe Motte"] = {
35910,
},
["Weiße Motte"] = {
35911,
},
["Finalen Code eingeben"] = {
35936,
},
["Goldenes Drachenfalkenjunges"] = {
36027,
},
["Rotes Drachenfalkenjunges"] = {
36028,
},
["Silbernes Drachenfalkenjunges"] = {
36029,
},
["Rinas Zweig"] = {
36030,
},
["Blaues Drachenfalkenjunges"] = {
36031,
},
["Glühwürmchen"] = {
36034,
64401,
},
["Herzmesser"] = {
36041,
},
["Macht des Sonnenkönigs"] = {
36070,
},
["Totem der Geister herbeirufen"] = {
36107,
},
["Weltenbrecher"] = {
36111,
},
["Leichte erdgeschmiedete Klinge"] = {
36125,
},
["Windgeschmiedetes Rapier"] = {
36131,
},
["Steingeschmiedetes Claymore"] = {
36133,
},
["Sturmgeschmiedete Axt"] = {
36134,
},
["Himmelsgeschmiedete Großaxt"] = {
36135,
},
["Lavageschmiedeter Kriegshammer"] = {
36136,
},
["Großer erdgeschmiedeter Hammer"] = {
36137,
},
["Seelenbindung"] = {
444666,
444667,
},
["Dummy"] = {
279418,
},
["Muschelriegel"] = {
36210,
},
["Zeitverschiebung"] = {
225138,
299894,
361147,
397315,
397316,
397317,
},
["Luftangriff"] = {
244161,
},
["Bote des Sturms"] = {
265282,
},
["Rinas Schwächungspulver"] = {
36310,
},
["Präsenz des Sehers"] = {
36314,
},
["Gürtel der Zauberwucht"] = {
36315,
},
["Gürtel des langen Weges"] = {
36316,
},
["Stiefel der Zauberwucht"] = {
36317,
},
["Stiefel des langen Weges"] = {
36318,
},
["Superrakete starten"] = {
36342,
},
["Gürtel der naturgleichen Kraft"] = {
36349,
},
["Gürtel der tiefen Schatten"] = {
36351,
},
["Gürtel des schwarzen Adlers"] = {
36352,
},
["Gürtel des Monsuns"] = {
36353,
},
["Stiefel der naturgleichen Anmut"] = {
36355,
},
["Stiefel der totalen Finsternis"] = {
36357,
},
["Stiefel des Purpurfalken"] = {
36358,
},
["Stiefel des Wirbelsturms"] = {
36359,
},
["Phalanx"] = {
36372,
},
["Rauchsignal beschwören"] = {
36374,
},
["Gürtel des Wächters"] = {
36389,
},
["Roter Gürtel der Schlacht"] = {
36390,
},
["Stiefel des Beschützers"] = {
36391,
},
["Rote Stiefel der Verwüstung"] = {
36392,
},
["Todbringende Schüsse"] = {
36413,
},
["Ultrastarker Dekonsolodierungsstrahler"] = {
36460,
},
["Kraft der Geschwindigkeit"] = {
36479,
},
["Mentales Schutzfeld"] = {
36480,
},
["Arkanbarriere"] = {
36481,
378019,
},
["Rüstungsauflösung"] = {
36482,
},
["Höllenschutz"] = {
36488,
},
["Banner der Speerspießer"] = {
36532,
},
["Blut des Blutenden Auges kochen"] = {
36546,
},
["Truhe der Echsennarbe öffnen"] = {
36548,
},
["Kristalle kombinieren"] = {
36565,
},
["Blindes Auge"] = {
254568,
},
["Knollenpfeife"] = {
36652,
},
["Netherflammenrobe"] = {
36665,
},
["Netherflammengürtel"] = {
36667,
},
["Netherflammenstiefel"] = {
36668,
},
["Lebensblutgamaschen"] = {
36669,
},
["Lebensblutgürtel"] = {
36670,
},
["Lebensblutarmschienen"] = {
36672,
},
["Schattenstoff"] = {
36686,
},
["Feuriges Schlachtross"] = {
36702,
},
["Schockbarriere"] = {
337825,
},
["Arkane Störung"] = {
49590,
},
["Bethods Schwertherausforderung"] = {
36851,
},
["Transporter von Area 52"] = {
36890,
},
["Kanalisierung der Lashh'an"] = {
36904,
},
["Haftungsausschluss unterschreiben"] = {
36923,
},
["Transporter von Toshleys Station"] = {
36941,
},
["Schneller Netherdrache"] = {
37015,
},
["Legionskodex aktivieren"] = {
37020,
},
["Höllenbestien der Feste der Legion zerstören"] = {
37055,
},
["Halaaniwhiskey"] = {
37058,
},
["Blutdistelbündel ablegen"] = {
37062,
},
["Trachelas Leichnam"] = {
37065,
},
["Blutelfenillusion"] = {
37096,
160331,
},
["Kistenverkleidung"] = {
37097,
},
["Überladen"] = {
84973,
},
["Aufladen"] = {
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Protovoltaischer Magnetsammler"] = {
37136,
},
["Kristall aufladen"] = {
37172,
202594,
},
["Rüstungsdurchschlag"] = {
37173,
80532,
},
["Zauberschaden"] = {
37197,
},
["Der Enthaupter"] = {
37208,
},
["Energiegeladen"] = {
38553,
},
["Kristallkontrolle"] = {
37221,
37320,
37322,
37323,
},
["Verbesserte heilende Woge"] = {
298690,
},
["Litanei der Verdammnis rezitieren"] = {
37236,
},
["Manarücklauf"] = {
37247,
},
["Beschwörungsritual unterbrechen"] = {
37285,
},
["Schmuckstück der Druidengestalten"] = {
37336,
},
["Stromwandler"] = {
37346,
},
["Oszillierender Schwingungsmesser"] = {
37390,
},
["Herold des Raben beschwören"] = {
37426,
},
["Verbesserte Manaedelsteine"] = {
37447,
},
["Geldkassette des Doktors öffnen"] = {
37452,
},
["Geisterbrille"] = {
37468,
37495,
39841,
},
["Seelenanziehung"] = {
37475,
},
["Sturmhammer"] = {
56448,
},
["Verbesserte Schüsse"] = {
37507,
},
["Verbesserter Schlachtruf"] = {
37536,
},
["Mal des Lichts"] = {
1250582,
},
["Temporaler Phasenstrahler"] = {
37573,
},
["Bann der Illidari"] = {
37649,
},
["Manaregenerationsbonus"] = {
37655,
49622,
},
["Blitzkondensator"] = {
37657,
},
["Elixier der Schatten"] = {
37678,
162358,
},
["Teuflischen Wachhund beschwören"] = {
1269298,
},
["Kostenreduzierung für Heilung"] = {
37705,
},
["Haufen durchsuchen"] = {
37822,
},
["Repolarisierte Magnetsphäre"] = {
37830,
},
["Azaloth entbannen"] = {
37834,
},
["Ring des Arkanschutzes"] = {
37855,
},
["Umhang der Arkanflucht"] = {
37873,
},
["Segen des Glaubens"] = {
37877,
},
["Flammenherzarmschienen"] = {
37882,
},
["Flammenherzhandschuhe"] = {
37883,
},
["Flammenherzweste"] = {
37884,
},
["Fallschirm"] = {
55001,
},
["Blut vergießen"] = {
37898,
},
["Multispektrale Lichtfalle"] = {
37899,
},
["Speer in den Boden rammen"] = {
37904,
},
["Buch der teuflischen Namen"] = {
37906,
},
["Klinge des Illidaribanns härten"] = {
37984,
},
["Feueratem"] = {
59197,
},
["Windreiter der Kor'kron rufen"] = {
38119,
},
["Schlüssel werfen"] = {
38134,
},
["Aufseherverkleidung herstellen"] = {
38156,
},
["Aufseherverkleidung"] = {
38157,
},
["Unerschütterliche Ritter"] = {
38164,
},
["Netherwetterfane rotieren"] = {
38170,
},
["Geisterschwinge beschwören"] = {
38173,
1292852,
},
["Schwarzwelpennetz"] = {
38177,
},
["Form erhitzen"] = {
38202,
},
["Schweres Eisenfallgatter öffnen"] = {
38214,
},
["Greifenreiter der Wildhämmer rufen"] = {
38249,
},
["Kiste der Mondfinsternis öffnen"] = {
38273,
},
["Das Lied der Klinge"] = {
38282,
},
["Schicksal erfüllt"] = {
38284,
},
["Santos' Segen"] = {
38290,
},
["HoTs für Heilung"] = {
38299,
},
["Die Dunkelheit der Nacht"] = {
38307,
},
["Vergessenes Wissen"] = {
38319,
},
["Verwandlung: Schwarzwelpe"] = {
38318,
},
["Verringerte Bedrohung für kritische Nahkampftreffer"] = {
38326,
},
["Verringerte Bedrohung für kritische Zaubertreffer"] = {
38327,
},
["Segen des Lebens"] = {
38332,
},
["Reif des unendlichen Segens"] = {
38334,
},
["Zeremoniellen Weihrauch platzieren"] = {
38336,
},
["Fackel des Blutenden Auges entzünden"] = {
38345,
},
["Zauberschaden bei kritischem Treffer"] = {
38347,
},
["Gezeitenwoge"] = {
280402,
},
["Grummels Pfeife"] = {
38362,
},
["Essenz entziehen"] = {
40291,
101140,
244330,
444401,
1224458,
},
["Kadaver eines Felsspitzenschinders platzieren"] = {
38439,
},
["Kopfstück mit Energie erfüllen"] = {
38444,
},
["Gasmaske der Teufelsbrut"] = {
38448,
},
["Innereien miteinander kombinieren"] = {
38453,
},
["Brustplatte der Wildwacht"] = {
38473,
},
["Gamaschen der Wildwacht"] = {
38475,
},
["Helm der Wildwacht"] = {
38476,
},
["Brustplatte der Eiswache"] = {
38477,
},
["Gamaschen der Eiswache"] = {
38478,
},
["Helm der Eiswache"] = {
38479,
},
["Ritual des Dunklen Rats unterbrechen"] = {
38482,
},
["Erhöhte Chance auf kritische Treffer mit 'Heilende Woge'"] = {
38501,
},
["Das gefrorene Auge"] = {
38503,
},
["Der Schutz der Natur"] = {
38504,
},
["Zobelmähnes Schlafpulver"] = {
38510,
},
["Erhöhte Krit-Chance für 'Lichtblitz'"] = {
38522,
},
["Drachenessenz"] = {
38543,
},
["Murmeltier beeinflussen"] = {
38544,
},
["Verbesserte Verstohlenheit"] = {
38552,
},
["Auge von Grillok absorbieren"] = {
38554,
},
["Exorzismusfeder"] = {
38606,
},
["Terrorfederkiel - Exorzismusfeder herstellen"] = {
38612,
},
["Kugel von Grishnath - Exorzismusfeder herstellen"] = {
38613,
},
["Urmondstoffprobe herstellen"] = {
38614,
},
["Einstimmung"] = {
38707,
254714,
373966,
},
["Rute der Läuterung"] = {
38736,
},
["Schlüssel zum Konstruktionslager: Groll"] = {
38746,
},
["Neltharakus Macht"] = {
38762,
},
["Käfig des Skithverstecks öffnen"] = {
38779,
},
["Totem der Geisteranrufung"] = {
38780,
},
["Druidensignal"] = {
38782,
},
["Zuluheds Fesseln öffnen"] = {
38790,
},
["Ferngesteuerter Spielzeugmörserpanzer"] = {
38842,
},
["Kugelfängertotem"] = {
38862,
},
["Rippchen der Mok'Nathal"] = {
38867,
},
["Knusperschlange"] = {
38868,
},
["Arkane Befreiung"] = {
136798,
},
["Teufelsregenerationstrank"] = {
38908,
38962,
},
["Geistige Beeinflussung"] = {
38915,
},
["Bandagieren"] = {
72925,
258650,
267467,
297415,
303713,
354656,
401534,
436889,
},
["Teufelsmana"] = {
38929,
},
["Elixier der Teufelsstärke"] = {
38954,
38960,
},
["Teufelsmanatrank"] = {
38961,
},
["Herausforderung der Horde"] = {
39010,
},
["Schattenwelle"] = {
215089,
},
["Schatztruhe öffnen"] = {
39040,
},
["Kristall der tiefen Schatten"] = {
39094,
},
["Nethergespenstsignal aktivieren"] = {
39105,
},
["Schuhmerang"] = {
40742,
},
["Totem platzieren"] = {
39161,
},
["[DND]Rescue Wyvern"] = {
39163,
},
["Minischwing"] = {
39181,
},
["Relikt des Anachoreten herstellen"] = {
39183,
},
["Fackel der Sha'tari"] = {
39189,
},
["Teufelskanone der Schwelle des Todes"] = {
39219,
},
["Rexxar rufen"] = {
39223,
},
["Zobelmähne rufen"] = {
39224,
},
["Zauberstab des Ewigen Hains"] = {
39226,
},
["Argusischer Kompass"] = {
39228,
},
["Untoten Drachen beschwören"] = {
39239,
},
["Zeppit beschwören"] = {
39242,
},
["Kobaltblauer Reittalbuk"] = {
39315,
},
["Dunkler Reittalbuk"] = {
39316,
},
["Silberner Reittalbuk"] = {
39317,
},
["Brauner Reittalbuk"] = {
39318,
},
["Weißer Reittalbuk"] = {
39319,
},
["Gebetsperlen"] = {
39371,
},
["Sieg"] = {
96908,
97121,
},
["Aura des Kreuzzugs"] = {
39438,
39440,
},
["Aura des Zorns"] = {
39442,
},
["Aura des Wahnsinns"] = {
39446,
},
["Verschleierter Schattendraenit"] = {
39466,
},
["Tödlicher Flammenspessarit"] = {
39467,
},
["Verschleiertes Nachtauge"] = {
39470,
},
["Tödlicher Edeltopas"] = {
39471,
},
["Salandria rufen"] = {
39478,
},
["Dornaa rufen"] = {
39479,
},
["Segenskartenset"] = {
39480,
},
["Sturmkartenset"] = {
39481,
},
["Furienkartenset"] = {
39483,
},
["Deliriumkartenset"] = {
39484,
},
["List der Aschenzungen"] = {
39527,
},
["Elixier der erheblichen Seelenstärke"] = {
39625,
},
["Erdelixier"] = {
39626,
39637,
},
["Elixier der draenischen Weisheit"] = {
39627,
},
["Elixier der Eisenhaut"] = {
39628,
39639,
},
["Stasiskammer Alpha des Astraleums öffnen"] = {
39629,
},
["Stasiskammer der Managruft öffnen"] = {
39640,
},
["Shaffars Stasiskammer öffnen"] = {
39677,
},
["Goblindampfpanzer beschwören"] = {
39681,
},
["Gnomendampfpanzer beschwören"] = {
39684,
},
["Klobiger Purpurspinell"] = {
39705,
},
["Feingeschliffener Purpurspinell"] = {
39706,
},
["Wolpertinger"] = {
39709,
},
["Glänzender Purpurspinell"] = {
39711,
},
["Fragiles Löwenauge"] = {
39713,
},
["Scheinender Purpurspinell"] = {
39714,
},
["Gediegener Engelssaphir"] = {
39715,
},
["Funkelnder Engelssaphir"] = {
39716,
},
["Stürmischer Engelssaphir"] = {
39718,
},
["Glattes Löwenauge"] = {
39720,
},
["Massiver Engelssaphir"] = {
39721,
},
["Mystisches Löwenauge"] = {
39724,
},
["Stattlicher Schattensangamethyst"] = {
39727,
},
["Veränderlicher Schattensangamethyst"] = {
39728,
},
["Zeitloser Schattensangamethyst"] = {
39731,
},
["Gravierter Pyrostein"] = {
39733,
},
["Machtvoller Pyrostein"] = {
39734,
},
["Glitzernder Schattensangamethyst"] = {
39736,
},
["Verschleierter Schattensangamethyst"] = {
39737,
},
["Tödlicher Pyrostein"] = {
39738,
},
["Majestätischer Gischtsmaragd"] = {
39739,
},
["Strahlender Gischtsmaragd"] = {
39740,
},
["Geläuterter Schattensangamethyst"] = {
39741,
},
["Gezackter Gischtsmaragd"] = {
39742,
},
["Sicht verbessern"] = {
39750,
},
["Cenarischen Sperber rufen"] = {
39793,
},
["Grüner Reitnetherrochen"] = {
39798,
},
["Roter Reitnetherrochen"] = {
39800,
},
["Lila Reitnetherrochen"] = {
39801,
},
["Silberner Reitnetherrochen"] = {
39802,
},
["Blauer Reitnetherrochen"] = {
39803,
},
["Sperbernetz"] = {
39810,
},
["Sprengladungen der Himmelswache"] = {
39844,
},
["Verschmorte Verkabelung"] = {
39895,
},
["Es ist doch nirgends so wie zu Hause"] = {
39937,
},
["Stachel schleudern"] = {
39948,
69466,
},
["Unerbittlicher Erdsturmdiamant"] = {
39961,
},
["Donnernder Himmelsfeuerdiamant"] = {
39963,
},
["Frostgranate"] = {
39965,
},
["Braufässchen der Schergratoger"] = {
39980,
},
["Stiefel der gefangenen Seelen"] = {
39997,
},
["Schienbeinschützer der gefangenen Seelen"] = {
40001,
},
["Taillenschutz der gefangenen Seelen"] = {
40002,
},
["Mokassins der erlösten Seele"] = {
40003,
},
["Handgelenksschützer der erlösten Seele"] = {
40004,
},
["Beinschützer der erlösten Seele"] = {
40005,
},
["Sattelgurt der erlösten Seele"] = {
40006,
},
["Schuhe der Seelenwache"] = {
40020,
},
["Armschienen der Seelenwache"] = {
40021,
},
["Gamaschen der Seelenwache"] = {
40023,
},
["Gurt der Seelenwache"] = {
40024,
},
["Dämmerstahlschuhe"] = {
40033,
},
["Dämmerstahlarmschienen"] = {
40034,
},
["Dämmerstahlbeinschützer"] = {
40035,
},
["Dämmerstahlgurt"] = {
40036,
},
["Besinnung"] = {
307531,
},
["Nachtend"] = {
40060,
},
["Rabengott beschwören"] = {
40098,
},
["Glühender Hieb"] = {
163762,
},
["Bombe werfen"] = {
40160,
71024,
89892,
},
["Fetisch beschwören"] = {
40164,
},
["Al'ars Asche"] = {
40192,
},
["Geist beschwören"] = {
272707,
},
["Dämon übernehmen"] = {
40309,
},
["Rudi"] = {
40319,
40405,
},
["Vim'gols Beschwörung"] = {
40328,
},
["Erhöhter Betäubungswiderstand +10%"] = {
40386,
},
["Krähenskonto"] = {
40389,
},
["Glut von Azzinoth"] = {
40393,
244193,
},
["Tiefe Meditation"] = {
40402,
},
["Illidans Panzerschild"] = {
40407,
},
["Priesterschmuckstück"] = {
40438,
},
["Druidenschmuckstück"] = {
40442,
},
["Segen des Cenarius"] = {
420830,
},
["Lebenskraft des Beschützers"] = {
40464,
244189,
},
["Kriegerschmuckstück"] = {
40458,
},
["Schurkenschmuckstück"] = {
40460,
},
["Schamanenschmuckstück"] = {
40463,
},
["Vergifteten Hammel servieren"] = {
40468,
},
["Paladinschmuckstück"] = {
40470,
},
["Nahkampfschmuckstück des Schwarzen Tempels"] = {
40475,
},
["Hexenmeisterschmuckstück"] = {
40478,
},
["Magierschmuckstück"] = {
40482,
},
["Jägerschmuckstück"] = {
40485,
},
["Wichtel in der Kugel (Objekt)"] = {
40527,
},
["Picknick"] = {
40530,
},
["Aufgeladenen Kristallfokus erschaffen"] = {
40548,
},
["Bananas"] = {
40549,
},
["Instabiles Fläschchen des Banditen"] = {
40567,
},
["Instabiles Fläschchen des Ältesten"] = {
40568,
},
["Instabiles Fläschchen der Bestie"] = {
40572,
},
["Instabiles Fläschchen des Heilers"] = {
40573,
},
["Instabiles Fläschchen des Soldaten"] = {
40575,
},
["Instabiles Fläschchen des Zauberers"] = {
40576,
},
["Willy"] = {
40613,
},
["Kolumbus"] = {
40614,
},
["Erdnuss"] = {
40634,
},
["Arkanstrahl"] = {
225826,
},
["Gesteigerte Reflexe"] = {
40729,
},
["Energie der Apexiskristalle"] = {
40744,
40747,
40748,
40749,
40752,
40753,
40754,
40755,
40756,
40757,
},
["Schuppen zusammennähen"] = {
40764,
40765,
40766,
40767,
},
["Ziel markieren"] = {
170526,
186052,
186851,
252103,
300618,
416112,
466882,
},
["Verbündeter der Netherschwingen"] = {
40811,
40815,
},
["Bannportal beschwören"] = {
40817,
},
["Bändigungsseil"] = {
40856,
},
["Arthorns Sperber rufen"] = {
40889,
},
["Malisters Frostzauberstab"] = {
40969,
},
["Heilbonus"] = {
40971,
},
["Feknuts Knallfrösche"] = {
40978,
},
["Stinker"] = {
40990,
},
["Angereicherter Terozapfensaft"] = {
41031,
},
["Flinkstahlarmschienen"] = {
41132,
},
["Flinkstahlschultern"] = {
41133,
},
["Morgenstahlarmschienen"] = {
41134,
},
["Morgenstahlschultern"] = {
41135,
},
["Dolch werfen"] = {
177273,
},
["Armschienen des erneuerten Lebens"] = {
41156,
},
["Schulterpolster des erneuerten Lebens"] = {
41157,
},
["Flinkschlagarmschienen"] = {
41158,
},
["Flinkschlagschultern"] = {
41160,
},
["Bindungen der blitzartigen Reflexe"] = {
41161,
},
["Schultern der blitzartigen Reflexe"] = {
41162,
},
["Lebendige Erdbindungen"] = {
41163,
},
["Lebendige Erdschultern"] = {
41164,
},
["Schäbige Arakkoaverkleidung"] = {
41181,
},
["Armschienen des flinken Gedankens"] = {
41205,
},
["Mantelung des flinken Gedankens"] = {
41206,
},
["Flinkheiltücher"] = {
41207,
},
["Flinkheilmantelung"] = {
41208,
},
["Eau de Schläger"] = {
41233,
},
["Teleport: Der Schwarze Tempel"] = {
41234,
1248491,
},
["Aufgeladener Kristallfokus"] = {
41237,
},
["Blutentzug"] = {
50251,
},
["Rabenfürst"] = {
41252,
},
["Avianas Bestimmung"] = {
41260,
},
["Avianas Wille"] = {
41262,
},
["Seelenkanone"] = {
41291,
},
["Zeitverlorene Statuette"] = {
41301,
},
["Blaues Gebräu"] = {
41304,
},
["Rotes Gebräu"] = {
41306,
},
["Lucille freilassen"] = {
41423,
},
["Kessel des erheblichen Arkanschutzes"] = {
41443,
},
["Kessel des erheblichen Feuerschutzes"] = {
41494,
},
["Kessel des erheblichen Frostschutzes"] = {
41495,
},
["Kessel des erheblichen Naturschutzes"] = {
41497,
},
["Kessel des erheblichen Schattenschutzes"] = {
41498,
},
["Onyxfarbener Drache der Netherschwingen"] = {
41513,
},
["Azurblauer Drache der Netherschwingen"] = {
41514,
},
["Kobaltblauer Drache der Netherschwingen"] = {
41515,
},
["Lila Drache der Netherschwingen"] = {
41516,
},
["Viridiangrüner Drache der Netherschwingen"] = {
41517,
},
["Violetter Drache der Netherschwingen"] = {
41518,
},
["Mal von Vashj"] = {
320291,
},
["Oberste Macht von Shattrath"] = {
41611,
},
["Mächtige Wiederherstellung von Shattrath"] = {
41610,
},
["Unerbittlicher Angriff von Shattrath"] = {
41608,
},
["Stärkung von Shattrath"] = {
41609,
},
["Wolpertingernetz"] = {
41621,
},
["Gefüllten Braufestkrug benutzen"] = {
41921,
41943,
41944,
41945,
41946,
},
["Elekkauflösungsstrahl"] = {
41985,
},
["Fäuste des Rächers"] = {
99439,
},
["Siedeblut"] = {
229102,
},
["Furor der brechenden Wellen"] = {
42083,
},
["Headless Horseman - Fire Extinguish (with missile)"] = {
42114,
},
["Headless Horseman - Create Fire Node"] = {
42118,
},
["Headless Horseman - Start Fire"] = {
42132,
},
["Rosarote Brille"] = {
42156,
43944,
},
["Reflektierender Staub"] = {
42169,
},
["Stillewiderstand 10%"] = {
42184,
},
["Schutz"] = {
53763,
74207,
74234,
385212,
},
["Mahlzeit für Kyle"] = {
42222,
},
["Reparierte Tauchausrüstung"] = {
42275,
},
["Wrackteile bergen"] = {
42287,
},
["PvP-Schmuckstück"] = {
42292,
},
["Notizen der Grimmtotems zusammenfügen"] = {
42301,
},
["Käfig der Schwarzhufe öffnen"] = {
42323,
},
["Raptor fangen"] = {
42325,
},
["Wassereimer"] = {
42336,
},
["Raptorköder"] = {
42338,
},
["Eimer werfen"] = {
42340,
257171,
},
["Schädel werfen"] = {
276057,
334786,
},
["Grollhornposten niederbrennen"] = {
42356,
},
["Murlockostüm"] = {
42365,
190824,
},
["Voodooschädel"] = {
42383,
},
["Kranz niederlegen"] = {
42390,
},
["Schnaps werfen"] = {
42391,
},
["Petrovs Splitterbomben"] = {
42406,
},
["Broggs Totem"] = {
42411,
},
["Überreste erlösen"] = {
42418,
},
["Banner der Steinbrecher aufstellen"] = {
42425,
},
["Trinken!"] = {
42436,
},
["Erbeutetes Totem aufstellen"] = {
42452,
},
["Schlamm auflösen"] = {
42489,
},
["Hexenfluchfackel entzünden"] = {
42521,
},
["Braufestkrug"] = {
42533,
},
["Umhang der Dunkelheit"] = {
42546,
},
["Don Julios Herz"] = {
42558,
},
["Immerbrandfackel"] = {
42564,
},
["Kailees Rose"] = {
42588,
},
["Blutrote Sonne"] = {
42589,
},
["Sternschnuppe"] = {
42590,
},
["Stein der Klingen"] = {
42591,
},
["Bernsteinblut"] = {
42592,
},
["Facette der Ewigkeit"] = {
42593,
},
["Gruselkürbis"] = {
42609,
},
["Nat Pagles Fischpaste"] = {
42644,
},
["Zornstahlschultern"] = {
42662,
},
["Adamantitwaffenkette"] = {
42687,
42688,
},
["Stahlrings idiotensicheres Dynamit"] = {
42703,
},
["Dunkles Zerkrachen"] = {
220115,
},
["Brustschutz des Schattenschleichers"] = {
42731,
},
["Kessel mit Goblingumbo"] = {
42753,
},
["Kürbisdrops herstellen"] = {
42775,
},
["Goblingumbo"] = {
42760,
},
["Angelstuhl"] = {
42766,
},
["Seuchenhund freilassen"] = {
42769,
},
["Spektraltiger"] = {
42776,
},
["Schneller Spektraltiger"] = {
42777,
},
["Ymirons Echo"] = {
42786,
43466,
},
["Seuchenhund füttern"] = {
42788,
},
["Leichname verbrennen"] = {
42793,
},
["Das Mal der Illidari"] = {
42801,
},
["Wyrmruferhorn"] = {
42817,
},
["Gjalerbronkäfig öffnen"] = {
42822,
},
["Großen Gjalerbronkäfig öffnen"] = {
42836,
},
["Süßes Saures"] = {
44436,
},
["Hü-hott!"] = {
42924,
},
["Scharfrichter"] = {
42974,
},
["Käfig der Drachenschinder öffnen"] = {
42981,
},
["Leichnam zerstückeln"] = {
43036,
},
["Befehlsinsigne der Westwacht"] = {
43042,
},
["Handfernrohr"] = {
43051,
},
["Leuchtsignal des Unteroffiziers"] = {
49634,
},
["Kanone markieren"] = {
43076,
},
["Vrykulrolle des Aufstiegs"] = {
43089,
},
["Emblem der Winterhufe"] = {
43102,
},
["Seuchenphiole"] = {
43115,
},
["Tillinghasts Seuchenkanister"] = {
43157,
},
["Seeleninfusion"] = {
345806,
345807,
},
["Tillinghasts verseuchtes Fleisch"] = {
43172,
},
["Banner der Verlassenen aufstellen"] = {
43178,
},
["Testhorn"] = {
43189,
},
["Strahlendes Licht"] = {
184909,
},
["Widderfleisch platzieren"] = {
43209,
},
["Luftgewehr"] = {
43210,
},
["Widderfleisch zusammenfügen"] = {
43214,
},
["Seuchenhundfährtenleser beschwören"] = {
43232,
},
["Bauwerk verbrennen"] = {
43233,
},
["Gricks Knochensäge benutzen"] = {
43286,
},
["Flasche werfen"] = {
51661,
382038,
},
["Fischsuche"] = {
43308,
},
["Vrykulbeleidigung"] = {
43315,
},
["Seuche schleudern"] = {
43333,
},
["Lurielles Anhänger"] = {
49624,
},
["Verzauberter Eiskern"] = {
43354,
},
["Worgverkleidung"] = {
43369,
},
["Fläschchen füllen"] = {
43373,
43973,
},
["Blut mischen"] = {
43972,
},
["Vrykulblut mischen"] = {
43375,
},
["Seuchenspray"] = {
43381,
},
["Peppis Spezialmix"] = {
43386,
},
["Monstrosität zusammenfügen"] = {
43392,
},
["Erzhammers Präzisionsbomben"] = {
43403,
},
["Buch der Runen herstellen"] = {
43490,
},
["Beständiger Talasit"] = {
43493,
},
["Rune der Dunkelheit herstellen"] = {
43521,
},
["Eis werfen"] = {
56099,
},
["Schweres Kupferlangschwert"] = {
43549,
},
["Rune des Befehls"] = {
49859,
},
["Seele schwächen"] = {
215936,
},
["Runen deaktivieren"] = {
43666,
},
["Kriegsbär der Amani"] = {
43688,
},
["Runen vergleichen"] = {
43692,
},
["Zähnchen"] = {
43697,
},
["Matschbrabbel"] = {
43698,
},
["Angelhutköder"] = {
43699,
128587,
},
["Schädelfischsuppe"] = {
43707,
},
["Diabolische Heilung"] = {
43710,
},
["Mojowahnsinn"] = {
43712,
},
["Gehärtete Haut"] = {
43713,
71586,
},
["Ruf des Berserkers"] = {
43716,
},
["Kalirieintopf"] = {
43718,
},
["Erleuchtet"] = {
1236652,
},
["Dämonenragout Surprise"] = {
43723,
},
["Spirituelle Suppe"] = {
43724,
},
["Elektrisiert"] = {
43730,
},
["Fluch der Amani entfernen"] = {
43732,
},
["Sturmkoteletts"] = {
43758,
},
["Gebratene Blutflosse"] = {
43761,
},
["Feuriger Würztalbuk"] = {
43765,
},
["Leckerli"] = {
43771,
46168,
142205,
354058,
},
["Kiblers Häppchen"] = {
43772,
},
["Köstlicher Schokoladenkuchen"] = {
43779,
},
["Braufestfässchen"] = {
43808,
},
["Amulett des Blutvergießers"] = {
43816,
},
["Amulett des mächtigen Mojo"] = {
43818,
},
["Amulett des Hexendoktors"] = {
43820,
},
["Amulett des tobenden Verteidigers"] = {
43822,
},
["Frostgram"] = {
43827,
},
["Gesundheit erhöhen"] = {
218194,
},
["Hammer der rechtschaffenen Macht"] = {
43846,
},
["Das Lachen des kopflosen Reiters"] = {
43873,
},
["Steuerung des geißelnden Kristalls"] = {
50133,
},
["Braufestwidder"] = {
43899,
},
["Schneller Braufestwidder"] = {
43900,
},
["Cenarischer Kriegshippogryph"] = {
43927,
},
["Vollgeschleimt!"] = {
433647,
},
["Frischer Barbenköder"] = {
43955,
},
["Gefiederter Glücksbringer"] = {
43969,
},
["Tod durch Voodoognome"] = {
43995,
98275,
},
["Harpunenkanone der Vrykul verwenden"] = {
44002,
},
["Sternschnuppenfänger"] = {
44010,
},
["Piratenverkleidung"] = {
44018,
},
["Ball besitzen"] = {
44021,
},
["Gewaltige Seelenstärke"] = {
44055,
55915,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["Braufestgetränk"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
},
["Allianzbanner platzieren"] = {
44117,
},
["Geringe kosmische Essenz"] = {
44122,
},
["Große kosmische Essenz"] = {
44123,
},
["Kraft entziehen"] = {
299104,
},
["Raketenstart"] = {
46567,
},
["Turbogetriebene Flugmaschine"] = {
44151,
},
["Flugmaschine"] = {
44153,
},
["Erfrischung"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57324,
57326,
57328,
57331,
57333,
57335,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
58067,
59227,
64354,
95197,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124239,
124240,
124241,
124242,
124243,
124245,
124246,
124247,
124248,
124249,
125073,
125074,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296453,
297042,
297043,
297044,
297045,
297050,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
398453,
403012,
428639,
428654,
428657,
454087,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
473166,
1219187,
1227060,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232925,
1232926,
1232927,
1232928,
1269305,
},
["Kürbiskopf!"] = {
44212,
},
["Hat große Kürbislaterne als Beute"] = {
44245,
},
["Boje"] = {
208890,
},
["Atmungsschlauch"] = {
50002,
},
["Verbesserter psychischer Schrei"] = {
44297,
},
["Verbesserter Kreuzfahrerstoß"] = {
44300,
},
["Reduced Blink GCD"] = {
44301,
},
["Netherdrache des Erbarmungslosen"] = {
44744,
},
["Falkenjagd"] = {
44323,
44407,
50019,
},
["Kleiner rosafarbener Dickhäuter"] = {
44369,
},
["Feldreparaturbot 110G"] = {
44389,
44391,
},
["Schaufelhauersuppe"] = {
44438,
},
["Schmackhafter Rifffisch"] = {
44454,
},
["Tauchererholungstrank"] = {
44467,
},
["Mächtige Gesundheit"] = {
44492,
},
["Sammler"] = {
44506,
},
["Außergewöhnliche Vielseitigkeit"] = {
44510,
74231,
74237,
},
["Großer Sturmangriff"] = {
44513,
44575,
60763,
},
["Eisbrecher"] = {
44524,
188258,
},
["Große Seelenstärke"] = {
44528,
92172,
},
["Alkohol der Dunkeleisenzwerge"] = {
44540,
},
["Adlersturzflug"] = {
390241,
},
["Außergewöhnliche Intelligenz"] = {
44555,
},
["Lebensschutz"] = {
44576,
},
["Schwache Macht"] = {
44582,
},
["Große Vitalität"] = {
44584,
},
["Außergewöhnliche Rüstung"] = {
44588,
},
["Überragendes Ausweichen"] = {
44591,
74229,
},
["Außergewöhnliche Zaubermacht"] = {
44592,
44629,
},
["Geißelbann"] = {
44595,
},
["Große Zauberwucht"] = {
44612,
},
["Eiswandler"] = {
60623,
},
["Riesentöter"] = {
44621,
},
["Erstklassige Werte"] = {
44623,
},
["Waffenmeister"] = {
44625,
148114,
},
["Große Unbändigkeit"] = {
44630,
},
["Außergewöhnliche Beweglichkeit"] = {
44633,
},
["Große Zaubermacht"] = {
44635,
62948,
},
["Fliegendes Rentier"] = {
44655,
},
["Kaels Standarte platzieren"] = {
44740,
},
["Schneeflocken"] = {
44755,
},
["Handschuhverstärkung"] = {
44769,
},
["Wechselhafter Himmelsfeuerdiamant"] = {
44794,
},
["Ball werfen"] = {
110557,
465265,
},
["Kugel werfen"] = {
246809,
},
["Phasenvorrichtung von Bash'ir"] = {
44856,
},
["Lebendiges Leuchtfeuer"] = {
44879,
},
["Felshetzer bezaubern"] = {
44881,
},
["Teufelstrinker"] = {
44937,
},
["Piratenflagge platzieren"] = {
44942,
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
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Wachposten konvertieren"] = {
44997,
},
["Festtagstrunk"] = {
45019,
45020,
},
["Heißer Apfelwein"] = {
45022,
},
["Abgesandten durchbohren"] = {
45030,
},
["Teleporter der Legion"] = {
45038,
},
["Kreis der Macht"] = {
45042,
},
["Trank des verrückten Alchemisten"] = {
45051,
45061,
},
["Verachtung"] = {
45354,
},
["Schmerz steigern"] = {
45054,
},
["Ausweichmanöver"] = {
45057,
},
["Gefäß der Naaru"] = {
45059,
45064,
},
["Arkane Aufladungen"] = {
45072,
},
["Winziger Sporensegler"] = {
45082,
},
["Picknick für Verliebte"] = {
45094,
},
["Kugel der Murlockontrolle"] = {
45109,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Tasche für alle Felle"] = {
45117,
},
["Raketenhühnchen"] = {
45125,
},
["Papierdrachen"] = {
45127,
},
["Papierzeppelin werfen"] = {
45129,
65357,
},
["Papierflieger herstellen, Zeppelin"] = {
45131,
},
["Papierflugmaschine werfen"] = {
45133,
},
["Papierflieger herstellen, Flugmaschine"] = {
45135,
},
["Papierflieger herstellen"] = {
45136,
},
["Waffe von Ata'mal reinigen"] = {
45149,
},
["Feuerwerk werfen"] = {
45153,
},
["Goldenes Schwein"] = {
45174,
},
["Silbernes Schwein"] = {
45175,
},
["Leylinienfeld untersuchen"] = {
45191,
},
["Schattenklingen"] = {
253263,
},
["Des Königs leere Muschel"] = {
45274,
},
["König Mrgl-Mrgls Reserveanzug"] = {
45278,
},
["Vrykulartefakt zurückbringen"] = {
45323,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Ermächtigen"] = {
190668,
},
["Blutbeere"] = {
45373,
},
["Feuerspucken des Festes"] = {
45385,
},
["Gesegnete Waffenbeschichtung"] = {
45395,
},
["Rechtschaffene Waffenbeschichtung"] = {
45397,
},
["Seismische Messwerte ermitteln"] = {
45414,
},
["Heiße Sohlen"] = {
45416,
},
["Sommerblütenregen"] = {
45417,
},
["Feuertanz"] = {
45418,
},
["Kohlenpfanne der tanzenden Flammen"] = {
45426,
},
["Arkanes Gefängnis öffnen"] = {
45441,
46760,
},
["Zornfausts Fackel"] = {
45474,
},
["Zorn des Lichts"] = {
208011,
214858,
},
["Sonnenbrunnen Zaubererhalsschmuck ehrfürchtig"] = {
45481,
},
["Sunwell Exalted Melee Neck"] = {
45482,
},
["Sunwell Exalted Tank Neck"] = {
45483,
},
["Sunwell Exalted Healer Neck"] = {
45484,
},
["Zephyriumtiefenladung platzieren"] = {
45503,
},
["Geist der Kaskala befreien"] = {
45504,
},
["Ahnenritual abschließen"] = {
45536,
},
["Schwerer Froststoffverband"] = {
45546,
},
["Deftiger Orcaeintopf"] = {
45547,
},
["Großes Festmahl"] = {
57301,
},
["Megamammutmahl"] = {
45555,
},
["Zartes Schaufelhauersteak"] = {
45556,
},
["Würziger Wurmburger"] = {
45557,
},
["Sehr verbrannter Worg"] = {
45558,
},
["Große Rhinowurst"] = {
45559,
},
["Pochierte nordische Groppe"] = {
45567,
},
["Feuerkracherlachs"] = {
45568,
},
["Steak vom imperialen Mantarochen"] = {
45570,
},
["Würziger blauer Nesselfisch"] = {
45571,
},
["Gnomische Granate werfen"] = {
45583,
},
["Impereans Urluft"] = {
45594,
},
["Kaganishus Fetisch"] = {
45606,
},
["Arkanketten"] = {
45611,
},
["Seuchenschleier"] = {
45614,
},
["Neuralnadel"] = {
45634,
},
["Totem der Weisen Aeire platzieren"] = {
45653,
},
["Pfiffis ultrafortschrittlicher prototypischer Verkürzungsblaster"] = {
51912,
},
["Tuskarrfackel benutzen"] = {
45692,
},
["Kapitän Rumseys Lagerbier"] = {
45694,
45695,
},
["Echtsilberangelschnur"] = {
45697,
},
["Ruf des alten Seemanns"] = {
45703,
},
["Bodenblüte werfen"] = {
45729,
},
["Geschärfter Angelhaken"] = {
45731,
},
["Kriegshymnenbanner aufstellen"] = {
45742,
},
["Kriegshymnenorcverkleidung"] = {
45759,
},
["Leerenzerschmettern"] = {
45765,
},
["Beryllschilddetonator werfen."] = {
45780,
},
["Geißelkäfig öffnen"] = {
45807,
},
["Hochmesas reinigende Samen"] = {
45834,
},
["Bixies Desinfektionspuder"] = {
45835,
},
["Schlundloch untersuchen"] = {
45853,
},
["Kodo reiten"] = {
45875,
},
["Sengender Flämmling"] = {
45890,
},
["Gurgelboggels Schmuckstück öffnen"] = {
45932,
},
["Burbelgobbels Schmuckstück öffnen"] = {
45933,
},
["Alluvius beschwören"] = {
45942,
},
["Der Allianz signalisieren"] = {
45958,
},
["Fluchrekursive Transmaterieinjektion"] = {
45980,
},
["Öl sammeln"] = {
45990,
},
["Blutsporenruin"] = {
45995,
46010,
},
["Dunkelheit"] = {
361628,
397309,
397310,
397311,
},
["Schüttlo-Rüttlo beschwören"] = {
46017,
},
["Der Ultraüberschallschrauber"] = {
46023,
},
["Rechtschaffene Vision"] = {
46078,
},
["Fellimitat platzieren"] = {
46085,
},
["Wunderheilbinokel XT68"] = {
46106,
},
["Gerechtomatbrille 3000"] = {
46107,
},
["Superheillinse 9000"] = {
46108,
},
["Mondmikroskopbrille"] = {
46109,
},
["Urgestimmte Brille"] = {
46110,
},
["Holobrille des Vernichters"] = {
46111,
},
["Blitzgeätzte Brille"] = {
46112,
},
["Volltrefferbrille v3.0"] = {
46113,
},
["Chaosprognosebrille"] = {
46114,
},
["Brille aus Hartkhorium"] = {
46115,
},
["Vieltotmacherbrille X44"] = {
46116,
},
["Ring der geschmiedeten Macht"] = {
46122,
},
["Ring des fließenden Lebens"] = {
46123,
},
["Band aus Hartkhorium"] = {
46124,
},
["Anhänger aus Sonnenfeuer"] = {
46125,
},
["Amulett des fließenden Lebens"] = {
46126,
},
["Halsreif aus Hartkhorium"] = {
46127,
},
["Sonnenfeuerhandlappen"] = {
46128,
},
["Hände des ewigen Lichts"] = {
46129,
},
["Sonnenfeuerrobe"] = {
46130,
},
["Robe des ewigen Lichts"] = {
46131,
},
["Lederhandschuhe der Sonne"] = {
46132,
},
["Pfeilmacherhandschuhe des Phönix"] = {
46133,
},
["Handschuhe der unsterblichen Dämmerung"] = {
46134,
},
["Sonnengetränkte Schuppenhandschuhe"] = {
46135,
},
["Lederbrustschutz der Sonne"] = {
46136,
},
["Umarmung des Phönix"] = {
46137,
},
["Knochenpanzer von Sonne und Schatten"] = {
46138,
},
["Sonnengetränkter Schuppenbrustschutz"] = {
46139,
},
["Sonnengesegnete Stulpen"] = {
46140,
},
["Kampffäuste aus Hartkhorium"] = {
46141,
},
["Sonnengesegnete Brustplatte"] = {
46142,
},
["Kampfplatte aus Hartkhorium"] = {
46144,
},
["Abgestürzte Flugmaschine versenken"] = {
46171,
},
["X-51 Netherrakete"] = {
46197,
},
["X-51 Netherrakete X-TREM"] = {
46199,
},
["Mammutfalle zerbrechen"] = {
46201,
},
["Goblinische Wettermaschine"] = {
46203,
},
["Spektrografische Multiphasenbrille"] = {
46273,
},
["Multiphasenmessung vornehmen"] = {
46281,
},
["Verhexen"] = {
210873,
211004,
211010,
211015,
269352,
277778,
277784,
309328,
},
["Krabbenverkleidung"] = {
46337,
},
["Jenny beschwören"] = {
46338,
},
["Gehärtetes Khorium verhütten"] = {
46353,
},
["Verstärktes Netz"] = {
46361,
},
["Cenariushorn blasen"] = {
46368,
},
["Totem der Windseele aufstellen"] = {
46379,
},
["Karibubalg gerben"] = {
46387,
},
["Spiegelnder Dämmerstein"] = {
46403,
},
["Kraftvoller Talasit"] = {
46405,
},
["Macht des Sturms"] = {
46432,
},
["Knurri"] = {
46425,
},
["Schnapp"] = {
46426,
},
["Großmutters Seelenfänger"] = {
46485,
},
["Interdimensionalen Refabrikator aktivieren"] = {
46547,
},
["Korn verbrennen"] = {
46574,
},
["Todeskälte"] = {
46578,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Ewiger Erdsturmdiamant"] = {
46597,
},
["Phönixküken"] = {
46599,
},
["Glimmender Himmelsfeuerdiamant"] = {
46601,
},
["Drachenharpune"] = {
46607,
},
["Schneller weißer Falkenschreiter"] = {
46628,
},
["Frostsichel"] = {
46643,
372331,
},
["Riesiger Schneeball"] = {
46661,
},
["Verkohlter Bärenkebab"] = {
46684,
},
["Saftiger Bärenburger"] = {
46688,
},
["Raketenstiefel Xtrem-Lite"] = {
46697,
},
["Benötigt keine Munition"] = {
46699,
},
["Zerbrechen"] = {
46700,
170648,
433080,
434651,
},
["Fackel schleudern"] = {
46747,
},
["Flüssiges Feuer der Elune"] = {
46770,
},
["Figur - Himmelsschildkröte"] = {
46775,
},
["Figur - Khoriumeber"] = {
46776,
},
["Figur - Purpurschlange"] = {
46777,
},
["Figur - Schattensangpanther"] = {
46778,
},
["Figur - Gischtalbatros"] = {
46779,
},
["Himmelsschildkröte"] = {
46780,
},
["Khoriumeber"] = {
46782,
},
["Purpurschlange"] = {
46783,
},
["Schattensangpanther"] = {
46784,
},
["Gischtalbatros"] = {
46785,
},
["Kraftfokus aktivieren"] = {
46793,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Majestätischer Talasit"] = {
46803,
},
["Brocken werfen"] = {
47005,
},
["Zorn der Elune"] = {
202911,
202916,
},
["Reiner Tod von Shattrath"] = {
46837,
},
["Blendendes Licht von Shattrath"] = {
46839,
},
["Raelorasz' Leuchtfeuer"] = {
46849,
},
["Scheinwerfer"] = {
467730,
},
["Rote Feuerwerksrakete"] = {
47004,
},
["Tagebuch rekonstruieren"] = {
47039,
},
["Käfig zusammenbauen"] = {
47042,
},
["Alchemistenstein des Wächters"] = {
47046,
},
["Alchemistenstein des Zauberers"] = {
47048,
},
["Alchemistenstein des Erlösers"] = {
47049,
},
["Alchemistenstein des Assassinen"] = {
47050,
},
["Kraftvoller Gischtsmaragd"] = {
47053,
},
["Beständiger Gischtsmaragd"] = {
47054,
},
["Tollkühner Pyrostein"] = {
47055,
},
["Spiegelndes Löwenauge"] = {
47056,
},
["Runenschlüsselstein"] = {
47058,
},
["Teleporter der Sognadel"] = {
47097,
},
["Drakurus Bild beschwören"] = {
47110,
},
["Totemisches Leuchtfeuer"] = {
47129,
},
["Seismograph anwenden"] = {
47130,
},
["Tu'u'gwars Köder"] = {
47159,
},
["Erntesammler konvertieren"] = {
47166,
},
["Leviroth aufspießen"] = {
47170,
},
["Ankokeln"] = {
47207,
},
["Runeninfusion"] = {
47215,
48846,
},
["Schäumende Wut"] = {
47217,
},
["Übungsfallschirm von Kurbelzisch"] = {
47228,
},
["Brennender Brief"] = {
47256,
},
["Lurid beschwören"] = {
47276,
},
["Qualmen"] = {
219594,
335099,
},
["Schwarzes Blut von Yogg-Saron sammeln"] = {
47291,
},
["Schlachtstandarte des Kriegshymnenklans"] = {
47304,
},
["Mächtige Sprengladung"] = {
47305,
},
["Hat Bier der dunklen Schankmaid"] = {
47331,
},
["Bier der dunklen Schankmaid"] = {
47371,
},
["Steuerungsring des Leylinienfokus"] = {
47374,
},
["Kuruns Segen"] = {
47394,
},
["Gefängnis der Anub'ar aufschließen"] = {
47412,
},
["Kriegsreiter der Kor'kron herbeirufen"] = {
47423,
},
["Unverdaulich"] = {
47430,
},
["Jormungarbrut einfangen"] = {
47431,
},
["Ätzenden Speichel abkratzen"] = {
47435,
},
["Stammesmitglied der Tuskarr beschwören"] = {
47455,
},
["Steuerungsamulett des Leylinienfokus"] = {
47469,
},
["Maulwurfmaschine beschwören"] = {
265404,
},
["Dämonen spüren"] = {
47524,
},
["Borke der Wanderer"] = {
47530,
},
["Macht ziehen"] = {
47542,
},
["Dispersion"] = {
373016,
397275,
397276,
397278,
},
["Gavrocks Runenbrecher"] = {
47604,
},
["Wildtierimpfung"] = {
47627,
},
["Steuerungstalisman des Leylinienfokus"] = {
47634,
},
["Mächtige Ausdauer"] = {
47672,
},
["Gong schlagen"] = {
47701,
},
["Unheilige Verbindung"] = {
47702,
},
["Frostziehen"] = {
47722,
},
["Gravitationsbrunnen"] = {
89496,
},
["Würfeln"] = {
47770,
95214,
},
["Knöchelwerfen"] = {
47776,
},
["Schnee streuen"] = {
47778,
},
["Kriegsgolem beschwören"] = {
47794,
},
["Überragende Wut"] = {
47806,
},
["Heilfokus"] = {
47807,
},
["Großes Tempo"] = {
47898,
74220,
74239,
74256,
104407,
104416,
},
["Erstklassige Gesundheit"] = {
47900,
},
["Vitalität der Tuskarr"] = {
47901,
},
["Außergewöhnliches Manaöl"] = {
47904,
},
["Aufgeladenen Kriegsgolem beschwören"] = {
47910,
},
["Xinks Schredder rufen"] = {
47919,
},
["Betäubt"] = {
1222735,
},
["Kraftkern zerstören"] = {
47935,
},
["Loguhns Blut"] = {
47970,
},
["Zauberbesen"] = {
47977,
},
["Käfig von Dun Argol öffnen"] = {
47978,
},
["Abstimmungskristall für Leylinien"] = {
48021,
},
["Ross des kopflosen Reiters"] = {
48025,
},
["Schwarzer Kriegselekk"] = {
48027,
},
["Schankmaid beschwören"] = {
48041,
68270,
101286,
178422,
286577,
},
["Schwarze Schankmaid beschwören"] = {
48042,
68271,
101285,
286542,
},
["Kamera benutzen"] = {
48046,
},
["Opfergabe beseelen"] = {
48052,
},
["Fesseln"] = {
88797,
255898,
},
["Opfergabe darbieten"] = {
50564,
62629,
121172,
},
["Summon Offering Bunny"] = {
48061,
},
["Verkleidung als Eisenrunenaufseher"] = {
48064,
},
["Rolle des Rückrufs"] = {
48129,
60320,
60321,
},
["Seuchenfläschchen"] = {
48188,
},
["Energieprobe nehmen"] = {
48218,
},
["Schurkenkartenset"] = {
48221,
48234,
48235,
},
["Schwertkartenset"] = {
48239,
48240,
48242,
48244,
},
["Prototypische Neuralnadel"] = {
48252,
},
["Unaufhaltsamer Tod"] = {
441751,
441752,
},
["Behältnis voller Ratten"] = {
48268,
},
["Reitgerte des Scharlachroten Ansturms"] = {
48290,
},
["Grom'thar den Donnerbringer beschwören"] = {
48328,
},
["Affenstark!"] = {
48332,
},
["Bomben des Belagerungsschmieds"] = {
48345,
},
["Tua'keas Atmungssack"] = {
48359,
},
["Greifen von Wintergarde rufen"] = {
48388,
},
["Karotte am Stiel"] = {
48401,
},
["Kampfgeist"] = {
48406,
},
["Kampfesprit"] = {
48408,
},
["Termiten der Levinefamilie"] = {
48427,
},
["Feuerwasser des Apothekers"] = {
48455,
},
["Grüne Fackel"] = {
48481,
},
["Asche von Vordrassil"] = {
48549,
},
["Brandeisen des Hochexekutors"] = {
48603,
},
["Seltsames Erz sammeln"] = {
48625,
},
["Magischer Spiegel der Banshee"] = {
48679,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Zerstörerische Barriere"] = {
48711,
},
["Stab des Zwangs"] = {
48712,
},
["Haustierleine"] = {
48722,
},
["Viertelblitz' Zielsuchroboter"] = {
48731,
},
["Ersthelfer der Winterflossen"] = {
48739,
},
["Minenbombe von Wintergarde absetzen"] = {
48741,
},
["Neltharions Flamme"] = {
48790,
},
["Netz werfen"] = {
48794,
66474,
298559,
343565,
385850,
},
["Runenverzierte Heiltrankeinspritzung"] = {
48807,
67489,
},
["Scharmützler erneuern"] = {
48812,
},
["Kill Credit"] = {
156630,
228175,
314808,
319926,
331854,
345728,
369381,
369383,
372732,
},
["Infanteristen heilen"] = {
48845,
},
["Präzise Stöße"] = {
48847,
},
["Wilder Furor"] = {
48848,
},
["Heilende Reinheit"] = {
48855,
},
["Aura der Vergessenen"] = {
48864,
},
["Parfümierte Eleganz"] = {
48865,
},
["Oriks Lied"] = {
48866,
},
["Wahnsinniges Dreschen"] = {
48867,
},
["Schnelligkeit des Himmelsrufers"] = {
48868,
48874,
},
["Pyrozimtbällchen"] = {
48889,
},
["G.N.E.R.D.S."] = {
48890,
},
["Leichte grüne Minze"] = {
48891,
},
["Weiches Teufelstoffee"] = {
48892,
},
["Schnelles Zhevra"] = {
48954,
49322,
},
["Ruf des Dämmerbringers"] = {
140453,
},
["Leiche verbrennen"] = {
48974,
58515,
136711,
},
["Blendendes Lächeln"] = {
49007,
},
["Außerkörperliche Erfahrung"] = {
49097,
},
["Ghul erwecken"] = {
217050,
},
["Betäubungspfeil"] = {
49134,
286378,
465183,
474272,
1217095,
},
["Beständige Instabilität"] = {
49163,
},
["Rachsüchtiger Netherdrache"] = {
49193,
},
["Äonenluft erschaffen"] = {
49234,
},
["Äonenfeuer erschaffen"] = {
49244,
},
["Äonenwasser erschaffen"] = {
49245,
},
["Äonenschatten erschaffen"] = {
49246,
},
["Äonenleben erschaffen"] = {
49247,
},
["Äonenerde erschaffen"] = {
49248,
},
["Wilde Karotte schwenken"] = {
49266,
},
["Hochlandmustang erschrecken"] = {
49319,
},
["Smaragddrachen rufen"] = {
49345,
},
["Pflanzt eine Rubineichel"] = {
49349,
},
["Steuerung für Krachbummflitzer"] = {
49352,
},
["Reitkodo des Braufests"] = {
49378,
},
["Großer Braufestkodo"] = {
49379,
},
["Bernsteindrachen herbeirufen"] = {
49461,
},
["Rubindrachen herbeirufen"] = {
49462,
},
["Ausnüchtern"] = {
177784,
},
["Adleraugen"] = {
49546,
},
["Himmelsklauenflaum"] = {
49566,
},
["Samen des Naturzorns"] = {
49587,
},
["Leuchtsignal des Helden"] = {
49625,
},
["Greifenzügel des Ansturms"] = {
49642,
},
["Ausgehschuhe"] = {
49677,
},
["Experimentelle Mixtur"] = {
49736,
},
["Raketenbetriebene Goblingranate"] = {
49761,
},
["Zeligs Vision"] = {
49817,
},
["Benutzt Düsterbräus Fernbedienung"] = {
49844,
},
["Stundenglas der Ewigkeit"] = {
49890,
60808,
},
["Astraler Seelenhändler"] = {
49964,
},
["Blutschwur"] = {
50141,
},
["Schicke Sonnenbrille"] = {
50009,
},
["Harpune"] = {
377081,
},
["Mumie ablegen"] = {
50032,
},
["Kürbissoldaten beschwören"] = {
50070,
177944,
},
["Rute der Erweckung"] = {
50165,
},
["Worgblut"] = {
50166,
},
["Mycahs Botanikerbeutel"] = {
50194,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Illidans Pfad"] = {
50247,
},
["Geschickte Finger"] = {
50261,
},
["Schnelligkeit des Seemanns"] = {
50263,
},
["Relikt werfen"] = {
50282,
},
["Diskokugel beschwören"] = {
50317,
},
["Harpunensteuerung der Vrykul"] = {
50331,
},
["Golemblaupausen zusammenfügen"] = {
50342,
},
["Astraler Likör"] = {
50369,
},
["Verdünnte astrale Essenz"] = {
50425,
},
["Bezwinger von Wyrmruh rufen"] = {
50426,
},
["Wasserelementarverbindung"] = {
50427,
},
["Antimagisches Feld"] = {
361629,
397306,
397307,
397308,
},
["Astrale Essenzsphäre"] = {
50477,
},
["Eisbrocken"] = {
166301,
},
["Verbindung zur Wasserebene"] = {
50632,
},
["Haliskanjackett"] = {
50644,
},
["Haliskanpantalons"] = {
50647,
},
["Wiederbeleben"] = {
50662,
426874,
},
["Blitzladung"] = {
256067,
},
["Verändertes Mojo"] = {
50706,
},
["Apfel zerquetschen"] = {
50749,
},
["Schicksalsrune der urtümlichen Energie"] = {
50781,
},
["Murleberöl"] = {
50809,
},
["Ratte von Zul'Drak"] = {
50894,
},
["Jormungarbeinrüstung"] = {
50901,
},
["Nerubische Beinrüstung"] = {
50902,
},
["Wyrmschuppenbeinrüstung"] = {
50913,
},
["Tierschutz"] = {
50929,
},
["Frostbalgbeinrüstung"] = {
60581,
},
["Eisschuppenbeinrüstung"] = {
60582,
},
["Reisetasche des Trappers"] = {
50970,
},
["Mammutbergbautasche"] = {
50971,
},
["Silberpelzhut"] = {
55248,
},
["Nordkappe"] = {
55247,
},
["Anschmiegsame Waschbärmütze"] = {
55246,
},
["Der wilde Schütze"] = {
55245,
},
["Verängstigtes Knöchelchen"] = {
50979,
},
["Sulfuronwasser"] = {
50986,
},
["Blutgeist beschwören"] = {
181626,
},
["Dunkle Materie"] = {
65025,
},
["Mahlen"] = {
210219,
295356,
},
["Düsterbräu"] = {
51010,
},
["Zutat werfen"] = {
1276072,
},
["Knotwurz geholt"] = {
51047,
},
["Adler-Solei geholt"] = {
51056,
},
["Getüpfeltes Guano geholt"] = {
51058,
},
["Getrockneten Fledermausflügel geholt"] = {
51060,
},
["Komisches Karussellstöffsche geholt"] = {
51063,
},
["Pulverisierte Gargoylezähne geholt"] = {
51065,
},
["Schlammige Moormaden geholt"] = {
51068,
},
["Stacheliges Spinnenei geholt"] = {
51070,
},
["Schattensperrfeuer"] = {
395758,
397673,
397675,
397677,
},
["Haariger Heringskopf geholt"] = {
51075,
},
["Stinkiger Piratenschweiß geholt"] = {
51078,
},
["Trinkwasser von der Eiskrone geholt"] = {
51080,
},
["Wespenflügel geholt"] = {
51082,
},
["Prismatisches Mojo geholt"] = {
51084,
},
["Raptorenklaue geholt"] = {
51086,
},
["Bernsteinsamen geholt"] = {
51088,
},
["Brennendes Eis geholt"] = {
51090,
},
["Geschrumpfte Drachenklaue geholt"] = {
51092,
},
["Gekühlter Schlangenschleim geholt"] = {
51094,
},
["Kristallisierte Wildschweinschnauze geholt"] = {
51096,
},
["Zerstoßene Basiliskenkristalle geholt"] = {
51098,
},
["Trollbann geholt"] = {
51101,
},
["Gefrorenes Spinnensekret geholt"] = {
51104,
},
["Kojotengeist beschwören"] = {
51149,
},
["Himmelszeltkristalle platzieren"] = {
51151,
},
["Wirrgespinstwerfer"] = {
51165,
},
["Goregek den Hartknöcheljäger beschwören"] = {
51186,
},
["Dajik den Wespenjäger beschwören"] = {
51188,
},
["Zepik den Gorlocjäger beschwören"] = {
51189,
},
["Lafoo beschwören"] = {
51190,
},
["Jaloot beschwören"] = {
51191,
},
["Moodle beschwören"] = {
51192,
},
["Soo-rahms Räucherwerk benutzen"] = {
51210,
},
["Banner platzieren"] = {
51247,
156222,
272019,
292178,
375846,
407453,
1218068,
},
["Leiche einäschern"] = {
51276,
},
["Sandfarnverkleidung"] = {
51319,
},
["RJR schießen"] = {
51330,
},
["Nach Schatz graben"] = {
51333,
},
["Rückschlag der Venture Co.!"] = {
51346,
51349,
51352,
51359,
},
["Harpunenabschuss"] = {
51355,
},
["Schlittenfahrt"] = {
51358,
},
["Granate werfen"] = {
51381,
181987,
255011,
255248,
},
["Ritualkristallschlüssel"] = {
51404,
},
["Großer Kampfbär"] = {
51412,
},
["Venomous Breath Aura"] = {
51414,
},
["Furor der Wildherzen"] = {
59755,
59818,
},
["Gewitter"] = {
372532,
397265,
397266,
397267,
},
["Party-G.R.A.N.A.T.E."] = {
51510,
},
["Dunkle arktische Gamaschen"] = {
51569,
},
["Dunkler arktischer Brustharnisch"] = {
51570,
},
["Taunt Flag Targeting"] = {
51640,
},
["Geschirr anlegen"] = {
51659,
},
["Netherrochenlarve"] = {
51716,
},
["Runenklinge prägen"] = {
51737,
51769,
},
["Schreie der Toten"] = {
214798,
214817,
},
["Statische Entladung"] = {
245745,
},
["Verlorene Seele"] = {
333801,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["Taifun"] = {
91341,
144205,
371793,
},
["Freyas Wall"] = {
51845,
},
["Vampirfledermäuschen"] = {
51851,
},
["Narsch treten"] = {
51866,
},
["Har'koas Schnurrhaar"] = {
51895,
},
["Dunkeleisenglück"] = {
51952,
},
["Pfeifentabak der Dunkeleisen"] = {
51953,
},
["Hopfen & Malz"] = {
51954,
},
["Düsterer Säufer"] = {
51955,
},
["Ruf der Lebenswächterin"] = {
51957,
},
["Teleport: Zul'Farrak"] = {
51958,
},
["Hühnernetz"] = {
51959,
},
["Dschungelpunsch anbieten"] = {
51962,
},
["Rauchwerk des Foltermeisters"] = {
51964,
},
["Geißelverkleidung"] = {
51966,
},
["Jormungarschleim"] = {
51978,
},
["Große Voraussicht"] = {
51985,
},
["Astrales Mutagen"] = {
52009,
},
["Schüssel beschwören"] = {
52023,
},
["Der Ruf des Etymidian"] = {
52066,
},
["Ahunaes Messer"] = {
52090,
},
["Aufladung"] = {
291068,
},
["Dunkelmond-Auge"] = {
132789,
},
["Fledermausnetz"] = {
52151,
},
["Don Carlos' berühmter Hut"] = {
52172,
},
["Dechiffrieren"] = {
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
429005,
429027,
430348,
430506,
431005,
434849,
437075,
451741,
},
["Seuchenkessel verdünnen"] = {
52227,
},
["Quetz'luns Verhexungsstecken"] = {
52251,
},
["Kontrollkanalisierung"] = {
52252,
52389,
52487,
53102,
},
["Kartak beschwören"] = {
52276,
},
["Sputumprobe nehmen"] = {
52308,
},
["Ladungen platzieren"] = {
52315,
},
["Soo-holu beschwören"] = {
52333,
},
["Brocken schleudern"] = {
55818,
},
["Quetz'luns Ritual"] = {
52366,
},
["Zephyriumladung platzieren"] = {
52410,
},
["Zephyrium tragen"] = {
52418,
66271,
},
["Abwehr"] = {
52420,
},
["Gabe des Ernters"] = {
52481,
},
["Medaillon von Mam'toth"] = {
52596,
},
["Frosti"] = {
52615,
},
["Leerenschild"] = {
177268,
},
["Tikizauberentferner"] = {
52655,
},
["Yaras Schwert"] = {
52668,
},
["Tikiderwischzeremonie"] = {
52669,
},
["Drek'Maz' Tiki"] = {
52673,
},
["Tiris magische Zauberformel"] = {
52674,
},
["Szepteraura des Teleporters"] = {
52678,
},
["Noths Spezialgebräu"] = {
52697,
},
["Blitzgeladen"] = {
202887,
},
["Armschienen der gefangenen Seelen"] = {
52733,
},
["Tinktur des Dunkelheilers"] = {
52741,
},
["Überredender Schlag"] = {
52781,
},
["Schlüssel des Kriegslords Zol'Maz"] = {
52815,
},
["Lied von Wind und Wasser"] = {
52892,
},
["Lied der Läuterung"] = {
52941,
},
["Beschwörungsjuwel des Propheten von Akali"] = {
52956,
},
["Sonnenstrahlwasser sammeln"] = {
52963,
},
["Sonnenstrahlherzblut erschaffen"] = {
52967,
},
["Rejeks Schwert mit Blut benetzen"] = {
52992,
},
["Duellflagge"] = {
1269623,
},
["Horn der Fruchtbarkeit"] = {
53020,
},
["Kreuzfahrerfallschirm"] = {
53031,
},
["Didgeridoo des Nachsinnens"] = {
53038,
},
["Kungaloosh"] = {
53056,
},
["Deckung"] = {
53061,
},
["Stachelbombe"] = {
53075,
258257,
},
["Entzündliche Falle"] = {
53079,
},
["Schlingenfalle"] = {
53078,
},
["Mini-Tyrael"] = {
53082,
},
["Sprengladung der Venture Co. werfen"] = {
53145,
},
["Ghulsabber geholt"] = {
53146,
},
["Monstrositäteninnereien geholt"] = {
53147,
},
["Seuchenkristall geholt"] = {
53149,
},
["Ruf der Frostbrut"] = {
53173,
},
["Apokalypse"] = {
202618,
214839,
},
["Saronitgranate"] = {
54466,
},
["Explosiver Lockvogel"] = {
54359,
},
["Kristall des eisigen Griffs"] = {
53279,
},
["Kristall des schrecklichen Sturms"] = {
53286,
},
["Kristall der instabilen Energie"] = {
53287,
},
["Geisterhafter Schädel"] = {
53316,
},
["Wolfsköder werfen"] = {
53326,
},
["Stärke der Wildherzen"] = {
53355,
},
["Macht der Großen"] = {
53371,
},
["Donnerbräus Starkbier"] = {
53373,
},
["Geheime Stärke der Wildherzen mixen"] = {
53392,
},
["Polierten Kristall energetisieren"] = {
53416,
},
["Arkanitreißer"] = {
53440,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["Lichtinfusion"] = {
251479,
},
["Zornelixier"] = {
53746,
},
["Elixier der Vielseitigkeit"] = {
53747,
},
["Mächtige Stärke"] = {
53748,
74254,
},
["Elixier des Gurus"] = {
53749,
},
["Trank des wahnsinnigen Alchemisten"] = {
53750,
},
["Elixier der mächtigen Seelenstärke"] = {
53751,
},
["Geringes Fläschchen der Zähigkeit"] = {
53752,
},
["Alptraumhafter Schlummer"] = {
53753,
},
["Fläschchen des Frostwyrms"] = {
53755,
},
["Fläschchen des Steinbluts"] = {
53758,
},
["Fläschchen der endlosen Wut"] = {
53760,
},
["Unzerstörbar"] = {
53762,
},
["Pygmäenöl"] = {
53808,
},
["Klobiger Scharlachrubin"] = {
53830,
},
["Mystischer Sonnenkristall"] = {
53857,
},
["Geheimnisvoller Schattenkristall"] = {
53865,
},
["Schattenkristall des Verteidigers"] = {
53869,
},
["Prunkvoller Riesencitrin"] = {
53875,
},
["Tödlicher Riesencitrin"] = {
53877,
},
["Transparenter Riesencitrin"] = {
53879,
},
["Eigenwilliger Riesencitrin"] = {
53884,
},
["Tollkühner Riesencitrin"] = {
53885,
},
["Geschickter Nephrit"] = {
53917,
},
["Beständiger Nephrit"] = {
53919,
},
["Geläuterter Schattenkristall"] = {
53921,
},
["Trüber Nephrit"] = {
53924,
},
["Strahlender Nephrit"] = {
53932,
},
["Zerschmetterter Nephrit"] = {
53933,
},
["Mächtiger Arkanschutztrank"] = {
53936,
},
["Mächtiger Frostschutztrank"] = {
53937,
},
["Mächtiger Schattenschutztrank"] = {
53938,
},
["Mächtiger Feuerschutztrank"] = {
53939,
},
["Mächtiger Naturschutztrank"] = {
53942,
},
["Stürmischer Chalzedon"] = {
53943,
},
["Feingeschliffener Scharlachrubin"] = {
53945,
},
["Glänzender Scharlachrubin"] = {
53946,
},
["Fragiler Herbstglimmer"] = {
53948,
},
["Scheinender Scharlachrubin"] = {
53949,
},
["Präziser Scharlachrubin"] = {
53951,
},
["Gediegener Himmelssaphir"] = {
53952,
},
["Funkelnder Himmelssaphir"] = {
53954,
},
["Stürmischer Himmelssaphir"] = {
53955,
},
["Glatter Herbstglimmer"] = {
53957,
},
["Massiver Himmelssaphir"] = {
53958,
},
["Mystischer Herbstglimmer"] = {
53960,
},
["Spiegelnder Herbstglimmer"] = {
53961,
},
["Stattlicher Zwielichtopal"] = {
53962,
},
["Veränderlicher Zwielichtopal"] = {
53963,
},
["Zeitloser Zwielichtopal"] = {
53965,
},
["Geläuterter Zwielichtopal"] = {
53966,
},
["Geheimnisvoller Zwielichtopal"] = {
53968,
},
["Zwielichtopal des Verteidigers"] = {
53972,
},
["Zwielichtopal des Wächters"] = {
53974,
},
["Gravierter Monarchentopas"] = {
53975,
},
["Geätzter Zwielichtopal"] = {
53976,
},
["Monarchentopas des Champions"] = {
53977,
},
["Prunkvoller Monarchentopas"] = {
53978,
},
["Tödlicher Monarchentopas"] = {
53988,
},
["Glitzernder Zwielichtopal"] = {
53980,
},
["Transparenter Monarchentopas"] = {
53981,
},
["Machtvoller Monarchentopas"] = {
53984,
},
["Verschleierter Zwielichtopal"] = {
53985,
},
["Eigenwilliger Monarchentopas"] = {
53986,
},
["Tollkühner Monarchentopas"] = {
53987,
},
["Gewandter Monarchentopas"] = {
53991,
},
["Bruchfester Monarchentopas"] = {
53993,
},
["Akkurater Zwielichtopal"] = {
53994,
},
["Gezackter Waldsmaragd"] = {
53996,
},
["Geschickter Waldsmaragd"] = {
53997,
},
["Majestätischer Waldsmaragd"] = {
53998,
},
["Beständiger Waldsmaragd"] = {
54000,
},
["Kraftvoller Waldsmaragd"] = {
54001,
},
["Nebliger Waldsmaragd"] = {
54003,
},
["Trüber Waldsmaragd"] = {
54005,
},
["Blitzender Waldsmaragd"] = {
54009,
},
["Geladener Waldsmaragd"] = {
54011,
},
["Strahlender Waldsmaragd"] = {
54012,
},
["Zerschmetterter Waldsmaragd"] = {
54014,
},
["Wilder Monarchentopas"] = {
54019,
},
["Resoluter Monarchentopas"] = {
54023,
},
["Lampe erleuchten"] = {
60535,
},
["Monsterjägerausrüstung"] = {
54092,
},
["Aufziehraketenbot"] = {
54187,
},
["Lebensblutentzug"] = {
54191,
},
["Kaltwetterflug"] = {
54197,
},
["Fläschchen des reinen Mojo"] = {
54212,
},
["Wasserschlag"] = {
77571,
450908,
},
["Wasserkugel"] = {
225183,
},
["Netz schleudern"] = {
77682,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Kriegsbärenmatriarchin beschwören"] = {
54301,
56345,
},
["Argentumritter beschwören"] = {
54308,
},
["Banner der Argentumdämmerung"] = {
54329,
},
["Geißelstein"] = {
54403,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Geringe Rüstung"] = {
54497,
},
["Umhüllung der Dunkelheit"] = {
220110,
},
["Verbesserte Landmine"] = {
54536,
},
["Truhe des Scharlachroten Ansturms öffnen"] = {
54544,
},
["I.D.S.V. werfen"] = {
54577,
},
["Instabiler Sprengstoff"] = {
54584,
},
["Dampfgetriebener Auktionator"] = {
54614,
},
["Seelengefängnis öffnen"] = {
54669,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Mechanische Einheiten aufspüren"] = {
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["MOLL-E"] = {
54710,
},
["Schrottboter"] = {
54711,
},
["Tödliche Stöße"] = {
60341,
},
["Geflügelter Greif der Schwarzen Klinge"] = {
54729,
},
["EMP-Generator"] = {
54736,
},
["Lichter Stern"] = {
54738,
},
["Weißer Eisbär"] = {
54753,
},
["Force Reaction Frost Vrykul"] = {
54784,
},
["Schallschild"] = {
54808,
},
["Geläuterter Geist"] = {
54838,
},
["Donnerkondensator"] = {
54841,
},
["Röntgenbrille"] = {
54844,
},
["Nitrobooster"] = {
55016,
},
["Mal des Orcas"] = {
54872,
},
["Mechanischer Anzug ZX-5103"] = {
54903,
},
["Hyldnirharpune"] = {
54933,
},
["Tickende Bombe"] = {
175631,
},
["Kraftzelle des Teleporters"] = {
54963,
},
["Frosthund beschwören und aufsitzen"] = {
54964,
},
["Heilige Flamme"] = {
278655,
},
["Verstärkte Kobaltschultern"] = {
54978,
},
["Verstärkter Kobalthelm"] = {
54979,
},
["Verstärkte Kobaltbeinplatten"] = {
54980,
},
["Verstärkter Kobaltbrustharnisch"] = {
54981,
},
["Dehnbares Innenfutter"] = {
55002,
},
["Feuerlöscher"] = {
55037,
},
["Brann kontaktieren"] = {
61122,
},
["Gnomischer Blitzgenerator"] = {
55039,
},
["Herr Fröstelich"] = {
55068,
},
["Sonnenzielfernrohr"] = {
55076,
},
["Fesseln lösen"] = {
55083,
291851,
},
["Beben"] = {
398873,
},
["Leuchtender Vorreiter"] = {
55115,
},
["Herzsucherzielfernrohr"] = {
55135,
},
["Daten gewinnen"] = {
55161,
},
["Scheibenfragmente kombinieren"] = {
55165,
},
["Geladene Scheibe"] = {
55197,
},
["Lawine"] = {
74197,
},
["Schubdüsen"] = {
316042,
},
["Wein trinken"] = {
55296,
},
["Nephritfokuslinse"] = {
55346,
},
["Stefan beschwören"] = {
55368,
},
["Ummantelter Polarlichtdiamant"] = {
55384,
},
["Nimmermüder Polarlichtdiamant"] = {
55386,
},
["Einsamer Polarlichtdiamant"] = {
55387,
},
["Apathischer Polarlichtdiamant"] = {
55388,
},
["Wechselhafter Polarlichtdiamant"] = {
55389,
},
["Zerstörerischer Polarlichtdiamant"] = {
55390,
},
["Glimmender Polarlichtdiamant"] = {
55392,
},
["Rätselhafter Polarlichtdiamant"] = {
55393,
},
["Flüchtiger Polarlichtdiamant"] = {
55394,
},
["Donnernder Polarlichtdiamant"] = {
55395,
},
["Bemerkenswerter Erdringdiamant"] = {
55396,
},
["Stärkender Erdringdiamant"] = {
55397,
},
["Ewiger Erdringdiamant"] = {
55398,
},
["Mächtiger Erdringdiamant"] = {
55399,
},
["Unerbittlicher Erdringdiamant"] = {
55400,
},
["Strenger Erdringdiamant"] = {
55401,
},
["Hartnäckiger Erdringdiamant"] = {
55402,
},
["Energischer Erdringdiamant"] = {
55403,
},
["Kräftigender Erdringdiamant"] = {
55404,
},
["Flirrender Erdringdiamant"] = {
55405,
},
["Belebender Polarlichtdiamant"] = {
55407,
},
["Feuerwerk von Dalaran"] = {
55420,
},
["Blume beschwören"] = {
61818,
},
["Ruf der Erde"] = {
299393,
},
["Sprengstoffbündel platzieren"] = {
55522,
},
["Gymers Schloss sprengen"] = {
55525,
},
["Feuerstuhl"] = {
55531,
60866,
433865,
},
["Froststoffnetz"] = {
55536,
},
["Putzen"] = {
55592,
},
["Leuchtender Zauberfaden"] = {
55630,
},
["Glänzender Zauberfaden"] = {
55631,
56009,
},
["Azurblauer Zauberfaden"] = {
55632,
},
["Saphirfarbener Zauberfaden"] = {
55634,
56011,
},
["Ewige Gürtelschnalle"] = {
55655,
},
["Verzauberte Erde durchgraben"] = {
55705,
},
["Unterkühlender Schuss"] = {
55735,
},
["Argentumfuror"] = {
55747,
},
["Unterkühlender Schlag"] = {
55755,
},
["Vulkanschlammpackung"] = {
55797,
},
["Titanwaffenkette"] = {
55836,
},
["Vortex"] = {
398870,
},
["Force Reaction Sons of Hodir"] = {
55953,
},
["Zur Ruhe betten"] = {
55983,
},
["Rotes Holzfällerhemd"] = {
55993,
},
["Blaues Holzfällerhemd"] = {
55994,
},
["Gelbes Holzfällerhemd"] = {
55995,
},
["Grünes Holzfällerhemd"] = {
55996,
},
["Rotes Arbeiterhemd"] = {
55997,
},
["Blaues Arbeiterhemd"] = {
55998,
},
["Rustikales Arbeiterhemd"] = {
55999,
},
["Grünes Arbeiterhemd"] = {
56000,
},
["Mondgespinst"] = {
56001,
},
["Schwarztuch"] = {
56002,
},
["Zaubertuch"] = {
56003,
},
["Abgründige Tasche"] = {
56004,
},
["Eisige Tasche"] = {
56005,
},
["Mysteriöse Tasche"] = {
56006,
},
["Froststofftasche"] = {
56007,
},
["Irrwischumhang"] = {
56016,
},
["Todesfrostumhang"] = {
56017,
},
["Hut der winterlichen Verdammnis"] = {
56018,
},
["Seidige Eissplitterstiefel"] = {
56019,
},
["Frostmondhosen"] = {
56021,
},
["Lichtgesegnete Fäustlinge"] = {
56022,
},
["Auroraschuhe"] = {
56023,
},
["Mondgespinstrobe"] = {
56024,
},
["Mondgespinsthandschuhe"] = {
56025,
},
["Schwarztuchrobe"] = {
56026,
},
["Schwarztuchhandschuhe"] = {
56027,
},
["Zaubertuchrobe"] = {
56028,
},
["Zaubertuchhandschuhe"] = {
56029,
},
["Disziplinarrute"] = {
56033,
},
["Kristallisiertes Wasser"] = {
56040,
},
["Kristallisierte Erde"] = {
56041,
},
["Kristallisiertes Feuer"] = {
56042,
},
["Kristallisiertes Leben"] = {
56043,
},
["Kristallisierter Schatten"] = {
56044,
},
["Kristallisierte Luft"] = {
56045,
},
["Klobiges Drachenauge"] = {
56049,
},
["Feingeschliffenes Drachenauge"] = {
56052,
},
["Glänzendes Drachenauge"] = {
56053,
},
["Fragiles Drachenauge"] = {
56055,
},
["Scheinendes Drachenauge"] = {
56056,
},
["Mystisches Drachenauge"] = {
56079,
},
["Präzises Drachenauge"] = {
56081,
},
["Spiegelndes Drachenauge"] = {
56083,
},
["Massives Drachenauge"] = {
56084,
},
["Glattes Drachenauge"] = {
56085,
},
["Gediegenes Drachenauge"] = {
56086,
},
["Funkelndes Drachenauge"] = {
56087,
},
["Stürmisches Drachenauge"] = {
56088,
},
["Rubinhase"] = {
56121,
},
["Ale - Drink Tracker"] = {
56128,
},
["Zwielichtschlange"] = {
56184,
},
["Saphireule"] = {
56186,
},
["Smaragdeber"] = {
56188,
},
["Kriegshorn erklingen lassen"] = {
56189,
},
["Gedunkelte Kristallfokuslinse"] = {
56190,
},
["Gedunkelte Nephritfokuslinse"] = {
56191,
},
["Käfig von Jotunheim öffnen"] = {
56192,
},
["Leichnam verwerten"] = {
56227,
},
["Festlicher Schokoladenkuchen"] = {
56245,
},
["Punschtorte"] = {
56255,
},
["Großer Beerenkuchen"] = {
56261,
},
["Bergfels' Bombe"] = {
56275,
},
["Proklamation lesen"] = {
56278,
},
["Teufelswache"] = {
56285,
},
["Astralen Worg beschwören"] = {
56313,
},
["Saronitbombe"] = {
56350,
},
["Titanschildstachel"] = {
56353,
},
["Sturmspitzenadler füttern"] = {
56393,
},
["Runenverzierte Manatrankeinspritzung"] = {
56403,
67490,
},
["Der Irdene Schwur"] = {
56409,
},
["Blinder Glaube"] = {
355893,
364828,
},
["Kobaltsplitterbombe"] = {
67769,
},
["Globalthermische Pioniersprengladung"] = {
56488,
},
["Titanband des Einschlags"] = {
56496,
},
["Titanring des Erdwächters"] = {
56497,
},
["Titanring des Zauberschocks"] = {
56498,
},
["Titanhalsreif des Einschlags"] = {
56499,
},
["Titankette des Erdwächters"] = {
56500,
},
["Titanhalskette des Zauberschocks"] = {
56501,
},
["Mobile Datenbank aktivieren"] = {
56510,
},
["Bärenflanke abschneiden"] = {
56562,
},
["Jorkuttar locken"] = {
56573,
},
["Eier einer wilden Glucke"] = {
56576,
},
["Kleintierverwandlung"] = {
56599,
},
["Speer von Hodir"] = {
56671,
},
["Argentumchampion"] = {
57819,
},
["Arngrims Zahn"] = {
56727,
},
["Alkohol trinken"] = {
91292,
},
["Totem des Häuptlings abstellen"] = {
56765,
},
["Gestohlene Eier platzieren"] = {
56788,
},
["Aufdeckung"] = {
210108,
},
["Sturmhuf werden"] = {
56863,
},
["Horn des Elementarfurors"] = {
56893,
},
["Wahrsagerin des Dunkelmond-Jahrmarkts beschwören"] = {
56894,
},
["Fürstenkartenset"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Horn des Winters"] = {
224678,
},
["Dunkelmond-Karte: Grandeur"] = {
57345,
},
["Trägt eine RG-GG"] = {
57348,
},
["Illusionäre Barriere"] = {
57350,
},
["Berserker!"] = {
57351,
},
["Dunkelmond-Karte: Tod"] = {
57352,
},
["Erbschafts-Erfahrungsbonus +10%"] = {
57353,
},
["Landminen"] = {
57375,
},
["Geißelung"] = {
440334,
},
["Trägt eine ALM"] = {
57378,
},
["Tierhappen"] = {
57388,
57435,
},
["Fischmahl"] = {
57423,
57426,
},
["Würziger Brathering"] = {
57433,
},
["Rhinoziöses Wurmsteak"] = {
57434,
},
["Herzhaftes Rhinozeros"] = {
57436,
},
["Bombenschnapper"] = {
57437,
},
["Schwarzgebratenes Worgsteak"] = {
57438,
},
["Sepiasteak"] = {
57439,
},
["Gewürzte Mammutleckereien"] = {
57440,
},
["Geschwärzte Drachenflosse"] = {
57441,
},
["Drachenflossenfilet"] = {
57442,
},
["Fährtenlesersnacks"] = {
57443,
},
["Die Nackte Bombe"] = {
57489,
},
["Voltarus entkommen"] = {
57553,
},
["Schüssel mit Äpfeln aus Dalaran"] = {
57653,
},
["Schicksalsrune der schändlichen Absichten"] = {
57672,
},
["Energieerfüllter Pilzhackbraten"] = {
57686,
},
["Sättigung"] = {
375330,
},
["Schicksalsrune der flinken Füße"] = {
57727,
},
["Wein- und Käseplatte"] = {
57729,
},
["Korb mit Senfwürstchen"] = {
57760,
},
["Gemüseeintopf"] = {
57768,
},
["Aktivierung des Kontrollkristalls"] = {
57804,
},
["Weihwasser versprenkeln"] = {
57806,
},
["Hat Wappenrock"] = {
57818,
},
["Champion der Schwarzen Klinge"] = {
57820,
},
["Champion der Kirin Tor"] = {
57821,
},
["Champion des Wyrmruhtempels"] = {
57822,
},
["Dunkelwassermuschel"] = {
57844,
},
["Stab des Meisterbeschwörers"] = {
57853,
},
["Kleinere Proportionen"] = {
58188,
},
["Kriegshorn von Acherus"] = {
57906,
},
["Stoff beflecken"] = {
57908,
},
["Lehrenhammer abstimmen"] = {
57939,
},
["Kugel des Todesblicks platzieren"] = {
57957,
},
["Gesegnetes Banner platzieren"] = {
58013,
},
["Blutrotes Nephritamulett"] = {
58069,
},
["Leuchtende Elfenbeinfigur"] = {
58073,
},
["Tückische Sonnenbrosche"] = {
58074,
},
["Aufwändige Knochenfigur"] = {
58075,
},
["Helles Rüstungsrelikt"] = {
58076,
},
["Veränderliche Sonnenkuriosität"] = {
58077,
},
["Gezackte Splitter einschmelzen"] = {
58085,
},
["Wunderschöne Chalzedonhalskette"] = {
58115,
},
["Inschrift der hohen Disziplin"] = {
58126,
},
["Inschrift der Frostklinge"] = {
58128,
},
["Inschrift der Könige"] = {
58129,
},
["Ring der irdenen Macht"] = {
58147,
},
["Ring der scharlachroten Schatten"] = {
58148,
},
["Windfeuerband"] = {
58149,
},
["Ring der nordischen Tränen"] = {
58150,
},
["Geschmeidigen Pirscher unterwerfen"] = {
58151,
},
["Ursolchamäleon"] = {
58158,
},
["Jaggalmuschel"] = {
58160,
},
["Großmaulmuschel"] = {
58165,
},
["Dickschalenmuschel"] = {
58168,
},
["Kleine rankenfüßige Muschel"] = {
58172,
},
["Schwingen der Vergeltung"] = {
58244,
},
["Himmelsfeuer"] = {
58247,
},
["Spektralwolf"] = {
58261,
92232,
},
["Seelenbrunnen"] = {
58275,
},
["Mächtiger Sieg"] = {
58281,
},
["Schneefall Lager"] = {
58441,
},
["Luftiges Silberbräu"] = {
58442,
},
["Worgzahn Hafermehlstarkbier"] = {
58444,
},
["Drachenfeuer Chilibier"] = {
58454,
},
["Gigantisches Festmahl"] = {
58465,
58527,
},
["Kleines Festmahl"] = {
58474,
58528,
},
["Wilder Titanring"] = {
58492,
},
["Irokesiert!"] = {
58493,
},
["Traurig"] = {
58496,
},
["Glücklich"] = {
58499,
},
["Verärgert"] = {
58500,
},
["Eiserner Flachmann"] = {
58501,
},
["Verängstigt"] = {
58502,
},
["Wildes Titanband"] = {
58507,
},
["Leckeres Törtchen"] = {
58512,
},
["Mammut von letzter Woche"] = {
58521,
},
["Schlechte Muscheln"] = {
58523,
},
["Geisterhering"] = {
58525,
},
["Leiche einer Wache"] = {
58539,
},
["Brutaler Netherdrache"] = {
58615,
},
["Olakins Fackel"] = {
58641,
},
["Spuk"] = {
58707,
},
["Widerwärtige Menagerie"] = {
58723,
},
["Einfach unglaublich"] = {
58783,
},
["Kreuzfahrer Olakin reanimieren"] = {
58856,
},
["Geisterpfoten"] = {
441577,
441578,
},
["Tränen der Qual"] = {
58901,
},
["Titanring der Frostwache"] = {
58954,
},
["Großer Blizzardbär"] = {
58983,
},
["Attrappe zusammensetzen"] = {
59036,
},
["Zerbrochene Phiole Zornelixier"] = {
59042,
},
["Die Dunkelste Nacht"] = {
59043,
},
["Zerbrochene Phiole Zaubermachtelixier"] = {
59066,
},
["Zerbrochene Phiole Noggenfoggers Elixier"] = {
59070,
},
["Leckerli für glückliche Haustiere"] = {
59090,
},
["Glückstag"] = {
59125,
389402,
1221429,
1243749,
},
["+1000 Angelfertigkeit"] = {
59188,
},
["Königlich"] = {
59191,
},
["Clever"] = {
59202,
},
["Riesige Kanalratte"] = {
59250,
},
["Teleportiert"] = {
59317,
},
["Unmut"] = {
59345,
},
["Besitzzertifikat"] = {
59387,
},
["Plündern von Stoffen"] = {
59390,
},
["Titandietrich"] = {
59403,
},
["Kobaltdietrich"] = {
59404,
},
["Wiedererweckte Monstrosität beschwören"] = {
59565,
},
["Azurblauer Drache"] = {
59567,
},
["Blaudrache"] = {
59568,
},
["Bronzedrache"] = {
59569,
246836,
},
["Rotdrache"] = {
59570,
},
["Zwielichtdrache"] = {
59571,
},
["Schwarzer Eisbär"] = {
59572,
},
["Brauner Eisbär"] = {
59573,
},
["Luftabwehrrakete"] = {
459838,
},
["Schwarze Magie"] = {
59625,
},
["Schattenseitenelixier"] = {
59640,
},
["Pustelige Rückenmarksflüssigkeit herstellen"] = {
59648,
},
["Schwarzdrache"] = {
59650,
},
["Seuche neutralisieren"] = {
59655,
},
["Argentumehre"] = {
59657,
},
["Argentumheldentum"] = {
59658,
},
["+13 Angelfertigkeit"] = {
59731,
},
["Figur - Monarchenkrabbe"] = {
59757,
},
["Inschrift des Triumphs"] = {
59771,
},
["Inschrift der Vorherrschaft"] = {
59773,
},
["Orakelspektakel"] = {
59776,
},
["Schwarzes Kriegsmammut"] = {
59785,
59788,
},
["Orakelwaschungen"] = {
59787,
},
["Wollmammut"] = {
59791,
59793,
},
["Eismammut"] = {
59797,
59799,
},
["Großes Eismammut"] = {
61469,
61470,
},
["Hauklinge"] = {
182395,
},
["Schnelle Hand der Gerechtigkeit"] = {
59906,
},
["Scharfes Auge der Bestie"] = {
59915,
},
["Barrikade konstruieren"] = {
59925,
},
["Boreanisches Leder"] = {
59926,
},
["Inschrift des Sturms"] = {
59927,
},
["Inschrift der Klippen"] = {
59928,
},
["Inschrift der Axt"] = {
59929,
},
["Inschrift des Turms"] = {
59932,
},
["Große Inschrift der Axt"] = {
59934,
},
["Große Inschrift der Klippen"] = {
59936,
},
["Große Inschrift des Sturms"] = {
59937,
},
["Große Inschrift des Turms"] = {
59941,
},
["Magierkartenset"] = {
59953,
59956,
59957,
59958,
59959,
},
["Roter Protodrache"] = {
59961,
},
["Dämonenkartenset"] = {
59962,
59964,
59966,
59967,
59968,
},
["Schwarzer Protodrache"] = {
59976,
},
["Blauer Protodrache"] = {
59996,
},
["Zeitverlorener Protodrache"] = {
60002,
},
["Verseuchter Protodrache"] = {
60021,
},
["Violetter Protodrache"] = {
60024,
},
["Albinodrache"] = {
60025,
},
["Rune der Verzerrung"] = {
60036,
},
["Ehrenmedaille des Ersten Krieges"] = {
60054,
194625,
},
["Kopf in den Wolken"] = {
60060,
},
["Zeitstrom"] = {
60061,
},
["Jetzt oder nie!"] = {
60063,
101292,
127924,
194626,
},
["BGR-3 abfeuern"] = {
60079,
},
["Pfeilpistole abfeuern"] = {
60100,
},
["Gewürzmischung 4711"] = {
60106,
},
["Geliehener Greif"] = {
64749,
},
["Gepanzerter Braunbär"] = {
60114,
60116,
},
["Schwarzer Kriegsbär"] = {
60118,
60119,
},
["Junges Gemüse"] = {
60122,
},
["Resolut"] = {
60180,
234793,
},
["Siegel des Pantheons"] = {
60214,
},
["Lavanthors Talisman"] = {
60215,
},
["Samtige Essenz"] = {
60221,
},
["Blood Parrot Despawn Aura"] = {
60244,
},
["Prismenkartenset"] = {
60245,
},
["Adligenkartenset"] = {
60255,
},
["Probe nehmen"] = {
60256,
89752,
},
["Rune des Rückstoßes"] = {
60258,
},
["Chaoskartenset"] = {
60265,
},
["Untodeskartenset"] = {
60276,
},
["Kodex des Verteidigers"] = {
60286,
},
["Schneidezahnfragment"] = {
60299,
},
["Meteoritenschleifstein"] = {
60301,
},
["Essenz kombinieren"] = {
60304,
},
["Drachenherz"] = {
60305,
},
["Überreste von Haldor"] = {
60306,
},
["Windende Masse werfen"] = {
60310,
},
["Dunkle Einsicht"] = {
60311,
},
["Furor der fünf Schwärme"] = {
60313,
},
["Siegel von Edward dem Seltsamen"] = {
60317,
},
["Mal des Norgannon"] = {
60319,
},
["Mächtige Verteidigung"] = {
60343,
},
["Mächtige Gedanken"] = {
60347,
},
["Chopper des Robogenieurs"] = {
60424,
60867,
},
["Flüchtige Säure"] = {
60428,
},
["Grimmiger Tribut"] = {
60436,
},
["Loathebs Schatten"] = {
60439,
},
["Banditeninsigne"] = {
60442,
},
["Auf einen Glückswurf!"] = {
60458,
},
["Aufstieg"] = {
455482,
},
["Foliant der arkanen Phänomene"] = {
60471,
},
["Schmiedeglut"] = {
60473,
},
["Mal des Kriegsgefangenen"] = {
60480,
},
["Pendel der Erdströme"] = {
60482,
},
["Illustration der Drachenseele"] = {
60485,
},
["Extrakt nekromantischer Macht"] = {
60487,
},
["Umarmung der Spinne"] = {
60490,
},
["Letzter Fluch"] = {
60493,
},
["Seelenhüter"] = {
60510,
},
["Talisman des Trollgottes"] = {
60517,
},
["Lebensfunke"] = {
60519,
},
["Geflügelter Talisman"] = {
60521,
},
["Majestätische Drachenstatuette"] = {
60524,
},
["Lebendige Eiskristalle"] = {
60526,
},
["Essenzfluss"] = {
60527,
},
["Rute des Entzugs"] = {
60528,
},
["Talisman der Vorsehung"] = {
60529,
},
["Seele der Toten"] = {
60537,
},
["Große Potenz"] = {
60621,
},
["Zermalmer"] = {
60668,
188235,
},
["These zusammenstellen"] = {
60679,
60680,
60681,
},
["Massaker"] = {
60691,
},
["Gewaltige Werte"] = {
60692,
},
["Gesichtsmaske des Ausweiders"] = {
60697,
},
["Schulterpolster des Ausweiders"] = {
60702,
},
["Brustschutz des Ausweiders"] = {
60703,
},
["Bindungen des Ausweiders"] = {
60704,
},
["Stulpen des Ausweiders"] = {
60705,
},
["Taillenschutz des Ausweiders"] = {
60706,
},
["Überragende Potenz"] = {
60707,
},
["Beinschützer des Ausweiders"] = {
60711,
},
["Treter des Ausweiders"] = {
60712,
},
["Mächtige Zaubermacht"] = {
60714,
},
["Unwetterkopfschutz"] = {
60715,
},
["Unwetterschiftung"] = {
60716,
},
["Unwetterbrustschutz"] = {
60718,
},
["Unwetterarmschienen"] = {
60720,
},
["Unwetterhandlappen"] = {
60721,
},
["Unwettergürtel"] = {
60723,
},
["Unwettergamaschen"] = {
60725,
},
["Unwetterstiefel"] = {
60727,
},
["Flinkpfeilhelm"] = {
60728,
},
["Flinkpfeilschulterschutz"] = {
60729,
},
["Flinkpfeilhalsberge"] = {
60730,
},
["Flinkpfeilarmschienen"] = {
60731,
},
["Flinkpfeilstulpen"] = {
60732,
},
["Flinkpfeilgürtel"] = {
60734,
},
["Flinkpfeilgamaschen"] = {
60735,
},
["Flinkpfeilstiefel"] = {
60737,
},
["Sturmbalgkrone"] = {
60743,
},
["Sturmbalgschultern"] = {
60746,
},
["Sturmbalghalsberge"] = {
60747,
},
["Sturmbalghandgelenksschützer"] = {
60748,
},
["Sturmbalghandschutz"] = {
60749,
},
["Sturmbalggürtel"] = {
60750,
},
["Sturmbalgbeinschützer"] = {
60751,
},
["Sturmbalgstampfer"] = {
60752,
},
["Riesenmalmerbeinschützer"] = {
60754,
},
["Riesenmalmerarmschienen"] = {
60755,
},
["Brustplatte des Klagegeists"] = {
60756,
},
["Stiefel des Klagegeists"] = {
60757,
},
["Trollweberschiftung"] = {
60758,
},
["Trollwebergurt"] = {
60759,
},
["Erdspendende Beinschützer"] = {
60760,
},
["Erdspendende Stiefel"] = {
60761,
},
["Überragende Zaubermacht"] = {
60767,
},
["Alumeths Überreste erschaffen"] = {
60820,
60822,
60823,
60824,
},
["Alumeths Überreste"] = {
60831,
},
["Schleifritzelspielzeuggorilla"] = {
60832,
},
["Zuverlässiger Kupferflitzer"] = {
60838,
},
["Fliegender Teppich"] = {
61451,
},
["Großartiger fliegender Teppich"] = {
61309,
},
["Helle Fackel"] = {
60983,
},
["Medaillon des Heldentums"] = {
60986,
},
["Polarweste"] = {
60996,
},
["Polarkordel"] = {
60997,
},
["Polarstiefel"] = {
60998,
},
["Eisiger Schuppenbrustschutz"] = {
60999,
},
["Eisiger Schuppengürtel"] = {
61000,
},
["Eisige Schuppenstiefel"] = {
61002,
},
["Flotter Kupferflitzer"] = {
61021,
},
["Schwerer Kupferflitzer"] = {
61022,
},
["Spielzeugzugset"] = {
61031,
},
["Gereifter pikanter Dalarankäselaib"] = {
61033,
},
["Käserad Dalaranschweizer"] = {
61035,
},
["Frisches Dalaranbrot"] = {
61038,
},
["Flasche Dalaranrotwein"] = {
61045,
},
["Flasche Dalaranweißwein"] = {
61047,
},
["Flasche gereifter Dalaranrotwein"] = {
61050,
},
["Fass Dalaranweißwein"] = {
61052,
},
["Fass Dalaranrotwein"] = {
61053,
},
["Fass gereifter Dalaranrotwein"] = {
61057,
},
["Flasche Dalaranqualitätsrotwein"] = {
61063,
},
["Fass Dalaranqualitätsrotwein"] = {
61067,
},
["Kultistenkutte"] = {
61131,
},
["Feuer löschen"] = {
78369,
87250,
119443,
161761,
},
["Gepanzerter weißer Greif"] = {
61229,
},
["Gepanzerter blauer Windreiter"] = {
61230,
},
["Intravenöser Heiltrank"] = {
61247,
},
["Schaden - Zerfleddern"] = {
61252,
},
["Trap Cooldown Reduction"] = {
61255,
},
["Mission abgeschlossen"] = {
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
198172,
200877,
201170,
202733,
203855,
204553,
},
["Geborgter Besen"] = {
61289,
},
["Grüner Protodrache"] = {
61294,
},
["Belobigungsabzeichen der Kirin Tor"] = {
61306,
},
["Belobigungsabzeichen des Wyrmruhpakts"] = {
61308,
},
["Belobigungsabzeichen des Argentumkreuzzugs"] = {
61311,
},
["Belobigungsabzeichen der Schwarzen Klinge"] = {
61312,
420223,
},
["Wildherzengebräu"] = {
61340,
},
["Madenhackerjunges"] = {
61348,
},
["Weißes Madenhackerjunges"] = {
61349,
},
["Protodrachenwelpe"] = {
61350,
},
["Kobrajunges"] = {
61351,
},
["Pengu"] = {
61357,
},
["Schwarze Blütenkaskade"] = {
61415,
},
["Verhüttung"] = {
312692,
332413,
},
["Tundramammut des Reisenden"] = {
61425,
61447,
},
["Unendlicher Wille"] = {
61426,
},
["Unendliche Geschwindigkeit"] = {
61427,
},
["Unendliche Macht"] = {
61428,
},
["Familiar der Kirin Tor"] = {
61472,
},
["Großes schwarzes Kriegsmammut"] = {
61465,
61467,
},
["Diamantgeschliffenes Linsenzielfernrohr"] = {
61468,
},
["Erhöhter Frostwiderstand 20"] = {
61477,
},
["Allianzbanner"] = {
133808,
134147,
},
["Hordenbanner"] = {
134141,
},
["Warmes Glühen"] = {
61617,
},
["Tentakel"] = {
61618,
},
["Blutendes Herz"] = {
61620,
},
["Aspekt des Chamäleons"] = {
61648,
},
["Blühender Zweig"] = {
61717,
},
["Frühlingshase"] = {
61725,
},
["Traumsplitter erschaffen"] = {
61755,
},
["Fetter Truthahn"] = {
61773,
},
["Sichelklauen"] = {
61778,
},
["Truthahnfedern"] = {
61781,
},
["Eieiei!"] = {
61810,
},
["Junger Hüpfer!"] = {
61815,
},
["Manaflausch!"] = {
61819,
},
["Bunt gefärbtes Ei"] = {
61820,
1216789,
},
["Blizzardbärenbaby"] = {
61855,
},
["Rote Haustierleine"] = {
61856,
},
["Luftgewehr schießen"] = {
67533,
},
["[PH] Squirt Gun"] = {
61868,
},
["Überwältigende Kraft"] = {
266180,
},
["Weichschalige Muschel"] = {
61898,
},
["Elegantes Kleid"] = {
61980,
},
["Kleines Rehkitz"] = {
61991,
},
["Blauer Drachenfalke"] = {
61996,
},
["Roter Drachenfalke"] = {
61997,
},
["Truthahnruf"] = {
62012,
},
["Beißende Kälte"] = {
334678,
},
["Winzige grüne Stoffpuppe"] = {
62040,
},
["Kürbiskuchen"] = {
62044,
66036,
},
["Langsam gerösteter Truthahn"] = {
62045,
66037,
},
["Ganzen Truthahn erschaffen"] = {
62047,
},
["Verdammnisfalke der Illidari"] = {
62048,
},
["Moosbeerenchutney"] = {
62049,
66035,
},
["Gewürzbrotfüllung"] = {
62050,
66038,
},
["Kandierte Süßkartoffel"] = {
62051,
66034,
},
["Festliches Festtagsreittier"] = {
62061,
},
["Festtagsreittier zum Braufest"] = {
62062,
},
["Treues Muli beschwören"] = {
62067,
},
["Packmuli"] = {
62076,
},
["Armschienen des rasenden Zyklons"] = {
62081,
},
["Des Spitzels List"] = {
62088,
},
["Gesegnetes Kräuterbündel erschaffen"] = {
62090,
},
["Gesegnetes Kräuterbündel"] = {
62092,
},
["To'kinis Blasrohr"] = {
62105,
},
["Fluss des Wissens"] = {
62114,
},
["Kraft der Titanen"] = {
62115,
},
["Sterne"] = {
62134,
},
["Tierkäfig öffnen"] = {
62143,
},
["Windreißerstiefel"] = {
62176,
},
["Windreißergamaschen"] = {
62177,
},
["Titanbeschlag"] = {
62201,
62202,
},
["Titanenwache"] = {
62257,
},
["Raelorasz' Funken"] = {
62272,
},
["Worgtatar"] = {
62350,
},
["Verfolgt"] = {
1305858,
1306258,
1306275,
},
["Große Inschrift des Gladiators"] = {
62384,
},
["Astrales Öl"] = {
62408,
},
["Feuer absorbieren"] = {
62430,
},
["Irdene Beinrüstung"] = {
62447,
},
["Runenmacht für 'Eisketten'"] = {
62459,
},
["Schneewehe"] = {
398721,
398735,
398737,
398739,
433364,
433373,
433374,
433375,
},
["Schössling von Teldrassil"] = {
62491,
},
["Wildfeuerflasche"] = {
62506,
},
["Welpe aus Dun Morogh"] = {
62508,
},
["Fledermäuschen aus Tirisfal"] = {
62510,
},
["Skorpion aus Durotar"] = {
62513,
},
["Alarmierender Aufziehroboter"] = {
62514,
},
["Lamm aus Elwynn"] = {
62516,
},
["Elunes Ausstrahlung"] = {
62517,
},
["Küken aus Mulgore"] = {
62542,
},
["Strandkriecher"] = {
62561,
},
["Peitschling aus dem Am'mental"] = {
62562,
},
["Verzauberter Besen"] = {
62564,
},
["Warz-Ex Lippenbalsam"] = {
62574,
},
["Furor der Natur"] = {
65455,
248083,
},
["Dryadenspeer"] = {
62599,
},
["Vorräte der Splitterspeere verbrennen"] = {
62624,
},
["Blitzpeitsche"] = {
78460,
},
["Robopieps"] = {
62674,
},
["Sturmwindbanner"] = {
62736,
},
["Eisenschmiedebanner"] = {
62737,
},
["Sen'jinbanner"] = {
62738,
},
["Darnassusbanner"] = {
62739,
},
["Exodarbanner"] = {
62740,
},
["Gnomereganbanner"] = {
62741,
},
["Orgrimmarbanner"] = {
62742,
},
["Unterstadtbanner"] = {
62743,
},
["Silbermondbanner"] = {
62744,
},
["Donnerfelsbanner"] = {
62745,
},
["Fluch des Eises brechen"] = {
62767,
},
["Gorats Geist beschwören"] = {
62772,
},
["Turnierstürmer beschwören"] = {
62774,
},
["Wurfspeer werfen"] = {
311792,
373924,
},
["Turnierwidder beschwören"] = {
62779,
},
["Turnierroboschreiter beschwören"] = {
62780,
},
["Turnierelekk beschwören"] = {
62781,
},
["Turniernachtsäbler beschwören"] = {
62782,
},
["Turnierwolf beschwören"] = {
62783,
},
["Turnierraptor beschwören"] = {
62784,
},
["Turnierkodo beschwören"] = {
62785,
},
["Turnierfalkenschreiter beschwören"] = {
62786,
},
["Turnierschlachtross beschwören"] = {
62787,
},
["Sternenlicht"] = {
1238333,
},
["Val'anyr formen, den Hammer der Uralten Könige"] = {
62812,
},
["Umhang des Cenarius"] = {
62817,
},
["Folterkäfig öffnen"] = {
62820,
},
["Lanze ausgerüstet"] = {
62853,
},
["Baum fällen"] = {
62990,
64605,
},
["Sandkastentiger"] = {
62857,
107926,
135007,
135008,
135009,
},
["Aufziehbarer Zugzerstörer"] = {
62949,
},
["Auf der Hut!"] = {
62972,
},
["Schaumstoffschwertangriff"] = {
62973,
},
["Uneingetauchtes Gebräu"] = {
62981,
},
["Schaumstoffschwertständer"] = {
62985,
},
["Erfüllen"] = {
417962,
},
["Grab untersuchen"] = {
63070,
},
["Maloric betäuben"] = {
63124,
},
["Verzaubertes Zaumzeug anlegen"] = {
63163,
},
["Meisterschaft der Schneiderei"] = {
63166,
},
["Gürtel der Titanen"] = {
63187,
},
["Plattenstiefel des Schlachtenlords"] = {
63188,
},
["Plattengurt der Rechtschaffenheit"] = {
63189,
},
["Treter des Schicksals"] = {
63190,
},
["Unzerstörbarer Plattengurt"] = {
63191,
},
["Stachelbewehrte Todesbringer"] = {
63192,
},
["Gürtel der Drachen"] = {
63194,
},
["Stiefel aus lebendigen Schuppen"] = {
63195,
},
["Blauer Gürtel des Chaos"] = {
63196,
},
["Geerdete Stiefel"] = {
63197,
},
["Todesgewärmter Gürtel"] = {
63198,
},
["Schleicher der Stille"] = {
63199,
},
["Gürtel des arktischen Lebens"] = {
63200,
},
["Stiefel der winterlichen Ausdauer"] = {
63201,
},
["Schärpe der uralten Kraft"] = {
63203,
},
["Schuhe des Zauberwerfers"] = {
63204,
},
["Kordel der weißen Dämmerung"] = {
63205,
},
["Schuhe des Retters"] = {
63206,
},
["Ross aus Sturmwind"] = {
63232,
},
["Zuverlässiges Streitross aus Sturmwind beschwören"] = {
63234,
},
["Ruhm des Tjosters"] = {
63251,
},
["Haken"] = {
212355,
},
["Murkimus der Gladiator"] = {
63318,
},
["Goblinmeißel"] = {
63381,
},
["Teufelsfeuer enziehen"] = {
63565,
},
["Knorres Zweig"] = {
63578,
},
["Starkes episches lila Hemd"] = {
63604,
},
["Raptor der Dunkelspeere"] = {
63635,
},
["Widder aus Eisenschmiede"] = {
63636,
},
["Darnassischer Nachtsäbler"] = {
63637,
},
["Roboschreiter aus Gnomeregan"] = {
63638,
},
["Elekk aus der Exodar"] = {
63639,
},
["Wolf aus Orgrimmar"] = {
63640,
},
["Kodo aus Donnerfels"] = {
63641,
},
["Falkenschreiter aus Silbermond"] = {
63642,
},
["Schlachtross der Verlassenen"] = {
63643,
},
["Summon Tournament Argent Charger"] = {
63663,
},
["Summon Tournament Deathcharger"] = {
63664,
},
["Reine Erdgeister vereinen"] = {
63682,
},
["Das Herz des Waldes sammeln"] = {
63697,
},
["Fetisch aus Sen'jin"] = {
63712,
},
["Schwache Präzision"] = {
63729,
},
["Geringe Präzision"] = {
63746,
},
["Hübsch"] = {
63751,
},
["Mimirons Kopf"] = {
63796,
},
["Blut werfen"] = {
63797,
},
["Sabberzahnfalle aufstellen"] = {
63828,
},
["Signalpulver werfen"] = {
63829,
},
["Belobigungsabzeichen von Darnassus"] = {
63832,
},
["Belobigungsabzeichen der Exodar"] = {
63833,
},
["Belobigungsabzeichen von Gnomeregan"] = {
63834,
},
["Belobigungsabzeichen von Eisenschmiede"] = {
63835,
},
["Belobigungsabzeichen von Sturmwind"] = {
63836,
},
["Belobigungsabzeichen von Orgrimmar"] = {
63837,
},
["Belobigungsabzeichen von Sen'jin"] = {
63838,
},
["Belobigungsabzeichen von Silbermond"] = {
63839,
},
["Belobigungsabzeichen von Donnerfels"] = {
63840,
},
["Belobigungsabzeichen von Unterstadt"] = {
63841,
},
["Argentumhippogryph"] = {
63844,
},
["Verkleiden"] = {
63899,
},
["Smaragdtasche"] = {
63924,
},
["Blutige Verbannung"] = {
63943,
},
["Eisenbeschlagener Protodrache"] = {
63956,
},
["Rostiger Protodrache"] = {
63963,
},
["Quest Phase 1"] = {
64000,
},
["Neumond"] = {
64046,
64047,
64048,
64049,
64052,
214842,
419393,
},
["Rituale des Neumonds"] = {
64051,
},
["Verfluchtes Erz werfen"] = {
64074,
},
["Zwischen den Fängen des Alten Gottes"] = {
64184,
},
["Riesige Dunkelwassermuschel"] = {
64202,
},
["Quest Phase 2"] = {
64504,
},
["Siechenden Ent rufen"] = {
64306,
},
["Buch der Glyphenbeherrschung"] = {
64323,
},
["Gemeinsame Bemühungen"] = {
64347,
},
["XS-001 Konstruktionsbot"] = {
64351,
},
["Phantomgeisterfisch"] = {
64366,
},
["Drehen"] = {
64385,
290247,
290267,
308596,
},
["Val'anyr Hammer of Ancient Kings - Equip Effect"] = {
64415,
},
["Magnetischer Kern"] = {
64444,
},
["Klingenbarrikade"] = {
64441,
},
["Platinscheiben des Kampfes"] = {
64524,
},
["Platinscheiben der Zauberei"] = {
64525,
},
["Platinscheiben der Schnelligkeit"] = {
64527,
},
["Wassereimer werfen"] = {
64558,
113949,
},
["Blaues Skelettschlachtross"] = {
64656,
},
["Weißer Kodo"] = {
64657,
},
["Gifthautravasaurus"] = {
64659,
},
["Geliehener Windreiter"] = {
64762,
},
["Waagschale der Schicksale"] = {
64707,
},
["Lebendige Flamme"] = {
64712,
},
["Flamme der Himmel"] = {
64714,
},
["Meeresschildkröte"] = {
64731,
},
["Demonstration des Glaubens"] = {
64738,
},
["Pandoras Bitte"] = {
64742,
},
["Eisernes Herz"] = {
64763,
},
["Das Herz des Generals"] = {
64764,
},
["Kometenschweif"] = {
64786,
},
["Blut des Alten Gottes"] = {
64792,
},
["Zornstein"] = {
64800,
},
["Frostwyrm des tödlichen Gladiators"] = {
64927,
},
["Schwarzes Skelettpferd"] = {
64977,
},
["Zufälliges bezwungenes Tentakel beschwören"] = {
64981,
282131,
},
["Meteorische Inspiration"] = {
64999,
},
["Zopf aus Orc-Haar"] = {
65001,
},
["Sifs Erinnerung"] = {
65002,
},
["Eifer der Elemente"] = {
65005,
},
["Auge der Brutmutter"] = {
65007,
},
["Spell Cost Reduction"] = {
65010,
91171,
},
["Stein des Eisenwerks"] = {
65011,
},
["König Llanes hoheitliches Siegel"] = {
65012,
},
["Pyritinfusion"] = {
65013,
},
["Runenstein von Mjolnir"] = {
65020,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Welkchen"] = {
65046,
},
["Geschenk der Erde"] = {
65115,
},
["Beschleunigung"] = {
214120,
},
["Gifthautjunges beschwören"] = {
65183,
},
["Schutz der Dunkelküste"] = {
65188,
},
["Öl einer Nebelpeitscherhydra erschaffen"] = {
65196,
},
["Gifthautjunges füttern"] = {
65200,
65258,
65265,
},
["Das Artefakt stören"] = {
65207,
},
["Flammen löschen"] = {
74359,
103160,
258814,
272332,
},
["Pappsatt"] = {
65247,
},
["Wurmloch"] = {
67833,
163830,
},
["Mixtur der endlosen Wut"] = {
65252,
},
["Mixtur des Frostwyrms"] = {
65253,
},
["Mixtur des reinen Mojo"] = {
65254,
},
["Mixtur des Steinbluts"] = {
65255,
},
["Erbauen"] = {
65273,
},
["Ping for Artifact"] = {
65300,
},
["Nach Orakelwaisenkind rufen"] = {
65352,
},
["Nach Wolvarwaisenkind rufen"] = {
65353,
},
["Dreifarbige Katze"] = {
65358,
},
["Summon Energized Soothing Totem"] = {
65361,
},
["Neugieriges Gorlocjunges"] = {
65381,
},
["Neugieriger Wolvarwelpe"] = {
65382,
},
["Totenblüten"] = {
65393,
},
["Auf der Pirsch"] = {
65426,
},
["Twidels Sprengstoff werfen"] = {
65433,
},
["Artefakt zusammensetzen"] = {
65435,
},
["Frostwyrm des wütenden Gladiators"] = {
65439,
},
["MiniZep-Steuerung benutzen"] = {
65451,
},
["Totenspeise"] = {
65454,
},
["Seelenkerze"] = {
65460,
},
["Elunes Träne läutern"] = {
65514,
},
["Summon Sentinel Huntress"] = {
65517,
},
["Grol'doms Netz"] = {
65580,
},
["Summon Hogtied Razormane"] = {
65595,
},
["Synthebräubrille"] = {
65607,
},
["Dartols Rute"] = {
65622,
65752,
},
["Großer roter Elekk"] = {
65637,
},
["Schneller Mondsäbler"] = {
65638,
},
["Schneller roter Falkenschreiter"] = {
65639,
},
["Schnelles graues Ross"] = {
65640,
},
["Großer goldener Kodo"] = {
65641,
},
["Turboschreiter"] = {
65642,
},
["Schneller violetter Widder"] = {
65643,
},
["Schneller purpurfarbener Raptor"] = {
65644,
},
["Weißes Skelettschlachtross"] = {
65645,
},
["Schneller burgundfarbener Wolf"] = {
65646,
},
["Blauer Kriegstreibstoff"] = {
65673,
},
["Kriegsbot"] = {
65682,
},
["Roter Kriegstreibstoff"] = {
65683,
},
["Essenz des Lichts"] = {
220356,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["Jinx' Elfendetektorstrahl"] = {
65739,
},
["Blutreißerbanner platzieren"] = {
65740,
},
["Pfad des Cenarius"] = {
65745,
},
["Tongas Führer beschwören"] = {
65751,
},
["Rosa Kaugummikugel"] = {
65780,
},
["Ogerpiñata"] = {
65783,
},
["Entfesseltes Licht"] = {
177264,
334447,
},
["Hordenbanner platzieren"] = {
248105,
},
["Pilzkultur platzieren"] = {
65849,
},
["Mondlicht"] = {
299283,
},
["Magischer Hahn"] = {
65917,
},
["Berührung des Lichts"] = {
125561,
},
["Summon Gilnean Bloodhound"] = {
65953,
},
["Erfahrung"] = {
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
},
["Gurgli"] = {
66030,
},
["Frischer Hopfen aus Zwergenanbau"] = {
66050,
},
["Frischer Hopfen aus Goblinanbau"] = {
66051,
},
["Frischer Braufesthopfen"] = {
66052,
},
["Hippogryph des Silberbunds"] = {
66087,
},
["Drachenfalke der Sonnenhäscher"] = {
66088,
},
["Streitross der Quel'dorei"] = {
66090,
},
["Falkenschreiter der Sonnenhäscher"] = {
66091,
},
["Schimmernder Wyrmling"] = {
66096,
},
["Haftmine platzieren"] = {
66165,
},
["Makabre Marionette"] = {
66175,
},
["Signalhorn der Piraten erklingen lassen"] = {
66204,
},
["Abzeichen der Frostwölfe"] = {
66214,
},
["Teleport: Argentumturnier"] = {
66238,
},
["Banner des Argentumkreuzfahrers"] = {
66241,
},
["Zephyriumbombe platzieren"] = {
66268,
},
["Waptorfalle platzieren"] = {
66280,
},
["Pilgerkostüm"] = {
66303,
},
["Pilgerhut"] = {
66304,
},
["Majestätisches Auge von Zul"] = {
66338,
},
["Die letzten Riten lesen"] = {
66390,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Beständiges Auge von Zul"] = {
66428,
},
["Geschicktes Auge von Zul"] = {
66429,
},
["Gezacktes Auge von Zul"] = {
66431,
},
["Zeitloser Schreckensstein"] = {
66432,
},
["Kraftvolles Auge von Zul"] = {
66434,
},
["Nebliges Auge von Zul"] = {
66435,
},
["Blitzendes Auge von Zul"] = {
66439,
},
["Strahlendes Auge von Zul"] = {
66441,
},
["Geladenes Auge von Zul"] = {
66442,
},
["Zerschmettertes Auge von Zul"] = {
66443,
},
["Trübes Auge von Zul"] = {
66445,
},
["Glänzender Kardinalsrubin"] = {
66446,
},
["Klobiger Kardinalsrubin"] = {
66447,
},
["Feingeschliffener Kardinalsrubin"] = {
66448,
},
["Präziser Kardinalsrubin"] = {
66450,
},
["Fragiler Königsbernstein"] = {
66452,
},
["Scheinender Kardinalsrubin"] = {
66453,
},
["Reichhaltiges Festmahl"] = {
66476,
66486,
},
["Festmahl"] = {
290464,
},
["Gediegener Fürstenzirkon"] = {
66497,
},
["Funkelnder Fürstenzirkon"] = {
66498,
},
["Stürmischer Fürstenzirkon"] = {
66499,
},
["Massiver Fürstenzirkon"] = {
66501,
},
["Glatter Königsbernstein"] = {
66502,
},
["Mystischer Königsbernstein"] = {
66505,
},
["Spiegelnder Königsbernstein"] = {
66506,
},
["Trommel schlagen"] = {
66512,
},
["Jadetiger"] = {
66520,
},
["Schwarzen Käfig öffnen"] = {
66531,
},
["Brandstoffrakete"] = {
246445,
273728,
},
["Stattlicher Schreckensstein"] = {
66554,
},
["Geläuterter Schreckensstein"] = {
66556,
},
["Veränderlicher Schreckensstein"] = {
66557,
},
["Schreckensstein des Verteidigers"] = {
66560,
},
["Schreckensstein des Wächters"] = {
66561,
},
["Geheimnisvoller Schreckensstein"] = {
66562,
},
["Gravierter Ametrin"] = {
66567,
},
["Tödlicher Ametrin"] = {
66568,
},
["Machtvoller Ametrin"] = {
66569,
},
["Verschleierter Schreckensstein"] = {
66570,
},
["Eigenwilliger Ametrin"] = {
66571,
},
["Geätzter Schreckensstein"] = {
66572,
},
["Glitzernder Schreckensstein"] = {
66573,
},
["Tollkühner Ametrin"] = {
66574,
},
["Akkurater Schreckensstein"] = {
66576,
},
["Ametrin des Champions"] = {
66579,
},
["Bruchfester Ametrin"] = {
66581,
},
["Prunkvoller Ametrin"] = {
66582,
},
["Wilder Ametrin"] = {
66583,
},
["Gewandter Ametrin"] = {
66584,
},
["Transparenter Ametrin"] = {
66585,
},
["Resoluter Ametrin"] = {
66586,
},
["Flammender Speer"] = {
66588,
},
["Den Nebelrufer beschwören"] = {
66621,
},
["Kriegshorn der Kvaldir"] = {
66642,
},
["Erbeutetes Banner anzeigen"] = {
66661,
},
["Riesige Zephyriumbombe platzieren"] = {
66674,
},
["Segen des Friedens"] = {
66719,
},
["Wasser beködern"] = {
66741,
},
["Ockerfarbenes Skelettschlachtross"] = {
66846,
},
["Gestreifter Dämmersäbler"] = {
66847,
},
["Strahlen"] = {
455393,
},
["Argentumstreitross"] = {
66906,
},
["Argentumschlachtross"] = {
67466,
},
["Argentumpony einsetzen"] = {
67056,
},
["Königliche Mondgespinstrobe"] = {
67064,
67144,
},
["Königliche Mondgespinstarmschienen"] = {
67065,
67147,
},
["Merlins Robe"] = {
67066,
67146,
},
["Juwelenbesetzte Armschienen des Zauberers"] = {
67079,
67145,
},
["Verwunschene nerubische Brustplatte"] = {
67080,
67136,
},
["Schwarze Chitinarmschienen"] = {
67081,
67137,
},
["Drachenschuppenbrustplatte des Kreuzfahrers"] = {
67082,
67138,
},
["Drachenschuppenarmschienen des Kreuzfahrers"] = {
67083,
67143,
},
["Roben der Mondfinsternis"] = {
67084,
67140,
},
["Armschützer des Mondschattens"] = {
67085,
67141,
},
["Knochener Rittersbannpanzer"] = {
67086,
67142,
},
["Armschienen des schnellen Todes"] = {
67087,
67139,
},
["Brustplatte des Weißen Ritters"] = {
67091,
67130,
},
["Saronitschwertbrecher"] = {
67092,
67131,
},
["Titanklingenplatte"] = {
67093,
67132,
},
["Titanstachelschützer"] = {
67094,
67133,
},
["Sonnengeschmiedete Brustplatte"] = {
67095,
67134,
},
["Sonnengeschmiedete Armschienen"] = {
67096,
67135,
},
["Goblinisches Lichtbogenschweißgerät"] = {
67324,
},
["Frostwyrm des unerbittlichen Gladiators"] = {
67336,
},
["Neuverfleischlichung"] = {
67362,
},
["Melonen ausquetschen"] = {
67402,
},
["Irrwischvortex beschwören"] = {
67410,
},
["Pfeilschnelles Jungtier"] = {
67413,
},
["Deviatjungtier"] = {
67414,
},
["Jungtier aus Gundrak"] = {
67415,
},
["Springendes Jungtier"] = {
67416,
},
["Obsidianjungtier"] = {
67417,
},
["Ravasaurusjungtier"] = {
67418,
},
["Scharfzähniges Jungtier"] = {
67419,
},
["Razzashijungtier"] = {
67420,
},
["Hobarts Geniale Kappe der Schergentäuschung"] = {
67435,
},
["Summon Raging Vortex"] = {
67501,
},
["Onyxpanther"] = {
67527,
},
["Munition auffüllen"] = {
67538,
77313,
},
["Kochmütze"] = {
67556,
},
["Summon Goblin Surveyor"] = {
67569,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Flüchtige Macht"] = {
67736,
67744,
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Kabummbomben"] = {
67682,
},
["Gastlichkeit"] = {
67684,
},
["Verteidigungstaktiken"] = {
67694,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Eskalierende Macht"] = {
67726,
67740,
},
["Verhärtende Rüstung"] = {
67728,
67742,
},
["Opfer darbieten"] = {
67733,
},
["Aufsteigender Zorn"] = {
67738,
67747,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Elunes Kriegsritual"] = {
67785,
},
["Summon Gilnean Mastiff"] = {
67807,
},
["Jeeves"] = {
67826,
68067,
},
["Beschwörungsritual"] = {
67829,
74793,
},
["Nitrokaliumbananen"] = {
67917,
},
["Arkane Aufladung beschwören"] = {
67922,
},
["Target Mortar Barrage"] = {
67923,
},
["Priester abwerfen"] = {
68007,
},
["Schneller Wolf der Horde"] = {
68056,
},
["Schnelles Ross der Allianz"] = {
68057,
},
["Nagaverkleidung"] = {
68167,
},
["Donnerschlag"] = {
68163,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Weißes Schlachtross des Kreuzfahrers"] = {
68187,
},
["Schwarzes Schlachtross des Kreuzfahrers"] = {
68188,
},
["Neptulons Tafel erschaffen"] = {
68201,
},
["Unkrautvernichter"] = {
68211,
},
["Alptraumträne"] = {
68253,
},
["HGK Schnappblitz"] = {
68280,
},
["Egelverseuchung"] = {
68290,
},
["Summon Kodo Concoction"] = {
68304,
},
["Samenkörner einpflanzen"] = {
68355,
336256,
},
["Infrarot-Hitzebrille"] = {
69303,
77396,
78049,
},
["Trägt riesige Zephyriumladungen"] = {
68377,
},
["Wie ein Schwamm!"] = {
68413,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Brühenden Wasserlord beschwören"] = {
68422,
},
["Trunkenes Ausweichen"] = {
68443,
101293,
127967,
},
["Entweihte Relikte zerstören"] = {
68490,
},
["Dämon Beherrschen"] = {
68524,
},
["Immun gegen Parfüm"] = {
68529,
},
["Immun gegen Duftwasser"] = {
68530,
},
["Schäbiger Zaubererhut"] = {
68531,
},
["Raketenpack"] = {
68645,
73077,
77814,
},
["Angriffsmastiffs rufen"] = {
68682,
},
["Tuskarrdrachen"] = {
68767,
},
["Kleiner Schimmel"] = {
68768,
},
["Kleiner elfenbeinfarbener Raptor"] = {
68769,
},
["Zurückeroberten Donnerschlag beschwören"] = {
68787,
},
["Spektraltigerjunges"] = {
68810,
},
["Klagende Seelen"] = {
242609,
},
["Nachtelfirokesen beschwören"] = {
68887,
},
["Welpling von Onyxia"] = {
69002,
},
["Explosives Sperrfeuer"] = {
432333,
433361,
},
["Verkleidung als Botschafter"] = {
69054,
},
["Knochenstachelfriedhof"] = {
273088,
},
["Fass werfen"] = {
69094,
434376,
},
["Kryomat 16 Frostlinse"] = {
69230,
},
["Zwielichtkäfig öffnen"] = {
69217,
},
["Leuchtpistole des Goblintrupps"] = {
69310,
},
["Summon Eagle Spirit"] = {
69340,
},
["Liebesboot"] = {
227150,
},
["Wolfsgeist beschwören"] = {
69390,
},
["Drache von Onyxia"] = {
69395,
},
["Verstärkten Donnerschlag beschwören"] = {
69419,
},
["Herz von Arkkoroc"] = {
69437,
},
["Parfüm verspritzen"] = {
69445,
},
["Kernhundwelpe"] = {
69452,
},
["Erdgeist beruhigen"] = {
69453,
},
["Schokoladenprobe"] = {
69489,
},
["Glücksbringersammler"] = {
69510,
},
["Hübschen Glücksbringerarmreif erschaffen"] = {
69531,
},
["Greifenküken"] = {
69535,
},
["Windreiterjunges"] = {
69536,
},
["Zipaotiger"] = {
69539,
},
["Pandarenmönch"] = {
69541,
},
["Duftwasser verspritzen"] = {
69563,
},
["Speer schleudern"] = {
71466,
},
["Wasser werfen"] = {
401112,
},
["Fliegenden Priester beschwören"] = {
69624,
},
["Strandgrundstück in Besitz nehmen"] = {
69648,
},
["Brennendes Pech"] = {
71030,
},
["K.T. der Kleine"] = {
69677,
},
["BGG"] = {
69743,
},
["Tarnfeldgenerator"] = {
69744,
},
["Belobigungsabzeichen der Söhne Hodirs"] = {
69757,
},
["Unerschöpfliches lila Feuerwerk erschaffen"] = {
69773,
},
["Geschnitzen Ogergötzen erschaffen"] = {
69777,
},
["Quel'Delar neu schmieden"] = {
69838,
},
["Verwundeten Gebirgsjäger heilen"] = {
69855,
},
["Koroth's Banner Swiped"] = {
69858,
},
["Unbezahlbares Artefakt werfen"] = {
434661,
},
["Quel'Delar aushärten"] = {
69922,
},
["Basaltsteinling beschwören"] = {
69947,
},
["Brillanz"] = {
429007,
444109,
},
["Quel'Delars Zwang"] = {
70013,
},
["Horn der Herausforderung blasen"] = {
70155,
},
["Analyse duftender Luft"] = {
70192,
},
["Parfüm \"TRIUMPH\""] = {
70233,
},
["Parfüm \"Magica\""] = {
70234,
},
["Parfüm \"Nirwana\""] = {
70235,
},
["Duftwasser \"Courage\""] = {
70242,
},
["Duftwasser \"MASKULIN\""] = {
70243,
},
["Duftwasser \"Djinn\""] = {
70244,
},
["Schnappbolzens Umhang"] = {
70287,
},
["Erwischt!"] = {
370823,
424061,
},
["Gehirnkäfig"] = {
70313,
},
["Schatz' Schleife"] = {
72968,
},
["Beruhigende Samenkörner"] = {
70458,
},
["Begräbnisriten"] = {
70476,
},
["Quel'Delar läutern"] = {
70477,
70548,
},
["Kaja'Cola"] = {
70478,
201134,
},
["Geist freilassen"] = {
245096,
},
["Hordebanner"] = {
133801,
},
["Gamaschen des gewobenen Todes"] = {
70550,
},
["Todesfroststiefel"] = {
70551,
},
["Lichtgewirkte Gamaschen"] = {
70552,
},
["Sandalen der Weihung"] = {
70553,
},
["Beinwickel der entfesselten Natur"] = {
70554,
},
["Gesegnete Cenariusstiefel"] = {
70555,
},
["Klingenstarrende Gamaschen"] = {
70556,
},
["Fußpolster des bevorstehenden Todes"] = {
70557,
},
["Blitzerfüllte Gamaschen"] = {
70558,
},
["Stiefel der Erdseele"] = {
70559,
},
["Drakonische Knochensplitterbeinschützer"] = {
70560,
},
["Felsenfeste Treter"] = {
70561,
},
["Reinstahlbeinplatten"] = {
70562,
},
["Beschützer des Lebens"] = {
70563,
},
["Beinplatten des schmerzhaften Todes"] = {
70565,
},
["Höllengefrostete Knochenmalmer"] = {
70566,
},
["Säulen der Macht"] = {
70567,
},
["Stiefel des königlichen Aufruhrs"] = {
70568,
},
["Zuckerherz"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Lichträcher"] = {
1253867,
1253868,
1253869,
1253870,
},
["Mopsiger Streuner"] = {
70613,
},
["Fackel schwingen"] = {
70631,
424546,
},
["Banner der Brennenden Klinge"] = {
295037,
},
["Errettung"] = {
441165,
441166,
},
["Schöne Grußkarte"] = {
70771,
70774,
70777,
70779,
},
["Belysras Talisman"] = {
70797,
},
["Blutkrallenpfeife"] = {
70874,
},
["Begleiterschule"] = {
70884,
},
["Hakenschuss"] = {
70885,
87937,
},
["Raptorenseil"] = {
70927,
},
["Horn von Tal'doren"] = {
71061,
},
["Wunderschöne Rose"] = {
71087,
},
["Unerfülltes Verlangen"] = {
71168,
},
["Ferngesteuertes Feuerwerk"] = {
71170,
},
["Gefrorene Kugel"] = {
361372,
397646,
397710,
397712,
},
["Herzbrecher X-45"] = {
71342,
},
["Blutblütensamen fangen"] = {
71349,
},
["Erbschafts-Erfahrungsbonus +5%"] = {
71354,
},
["Rapier der Gilnearischen Patrioten"] = {
71388,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Zornverstärker"] = {
71406,
71545,
348249,
},
["Kokosnuss zerbrechen"] = {
71421,
},
["+10 Angelfertigkeit"] = {
71435,
},
["Teleport: Beutebucht"] = {
71436,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Tödliche Präzision"] = {
71563,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Dringlichkeit"] = {
71568,
},
["Erhöhte Seelenstärke"] = {
71569,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Licht freisetzen"] = {
71607,
71646,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Aegis von Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Dampfbetriebener Mechahai-X"] = {
71648,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Fossilienfinder 3000"] = {
71684,
},
["Angler"] = {
71692,
},
["Enormen Dinosaurierknochen ausgraben"] = {
71697,
},
["Gerissene Bombe"] = {
71755,
},
["Lichtsegen"] = {
241712,
},
["Fleisch werfen"] = {
71775,
},
["Frostwyrm des zornerfüllten Gladiators"] = {
71810,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Giftmüllschleimling"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Banner des Bilgewasserkartells"] = {
1218159,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Bestattungsgabe"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Herzbrecher"] = {
71909,
},
["Unwiderstehliches Poolpony"] = {
71914,
},
["Gas Mask Visual (Purple)"] = {
71947,
},
["Klebrigen Teer abkratzen"] = {
71969,
71978,
},
["Ekelhafte Dämpfe"] = {
71988,
},
["Schneesturm"] = {
341821,
},
["Territorialfetisch platzieren"] = {
72070,
},
["Unbesiegbar"] = {
72286,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Leben einflößen"] = {
72424,
},
["Brennenden Rum werfen"] = {
72520,
},
["Megs rufen"] = {
72547,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Hyänenbrocken werfen"] = {
72659,
},
["Blutgeruch"] = {
213887,
277679,
},
["Abrakadaver!"] = {
72770,
},
["Transformieren"] = {
418584,
},
["Eisbeschlagener Frostbrutbezwinger"] = {
72807,
},
["Blutgebadeter Frostbrutbezwinger"] = {
72808,
},
["Gesegnete Opfergaben platzieren"] = {
72853,
},
["Superträgerraketenstiefel"] = {
72891,
},
["Abrockpulververstärkte Raketenstiefel"] = {
72971,
},
["Überarbeitetes Ogerkostüm"] = {
72984,
},
["Schuhzooka"] = {
73066,
},
["Häppchen werfen"] = {
73068,
},
["Radiageigatron abstellen"] = {
73082,
},
["Murlocleine"] = {
73108,
95847,
},
["Dornstab"] = {
73141,
},
["Wachsamkeit"] = {
454679,
},
["Scheinender Karneol"] = {
73224,
},
["Stürmischer Zephyrit"] = {
73229,
},
["Fragiler Alazit"] = {
73231,
},
["Nachtstein des Verteidigers"] = {
73242,
},
["Nachtstein des Wächters"] = {
73244,
},
["Geläuterter Nachtstein"] = {
73245,
},
["Fixierender Nachtstein"] = {
73248,
},
["Polierter Hessonit"] = {
73258,
},
["Gravierter Hessonit"] = {
73260,
},
["Tödlicher Hessonit"] = {
73262,
},
["Machtvoller Hessonit"] = {
73263,
},
["Wilder Hessonit"] = {
73264,
},
["Gewandter Hessonit"] = {
73265,
},
["Tollkühner Hessonit"] = {
73266,
},
["Ausgezeichneter Hessonit"] = {
73269,
},
["Schneidender Hessonit"] = {
73271,
},
["Majestätischer Jaspis"] = {
73272,
},
["Geschickter Jaspis"] = {
73273,
},
["Stechender Jaspis"] = {
73275,
},
["Beständiger Jaspis"] = {
73276,
},
["Kraftvoller Jaspis"] = {
73277,
},
["Blitzender Jaspis"] = {
73278,
},
["Meditativer Jaspis"] = {
73280,
},
["Kerze des Heranlockens platzieren"] = {
73287,
},
["Scharlachrotes Todesstreitross"] = {
73313,
},
["Illusion der Frosterben"] = {
73320,
},
["Portal: Dalaran"] = {
73324,
},
["Glaubenssprung"] = {
384975,
441471,
441472,
},
["Wappenrock des Lichtbringers"] = {
73326,
},
["Wehklagen der Hochgeborenen"] = {
73331,
},
["Klobiger Infernorubin"] = {
73335,
},
["Feingeschliffener Infernorubin"] = {
73336,
},
["Scheinender Infernorubin"] = {
73337,
},
["Glänzender Infernorubin"] = {
73338,
},
["Präziser Infernorubin"] = {
73339,
},
["Gediegener Ozeansaphir"] = {
73340,
},
["Funkelnder Ozeansaphir"] = {
73341,
},
["Stürmischer Ozeansaphir"] = {
73343,
},
["Massiver Ozeansaphir"] = {
73344,
},
["Fragiler Heliodor"] = {
73345,
},
["Glatter Heliodor"] = {
73346,
},
["Mystischer Heliodor"] = {
73347,
},
["Spiegelnder Heliodor"] = {
73348,
},
["Frakturierter Heliodor"] = {
73349,
},
["Stattliches Dämonenauge"] = {
73350,
},
["Veränderliches Dämonenauge"] = {
73351,
},
["Dämonenauge des Verteidigers"] = {
73352,
},
["Zeitloses Dämonenauge"] = {
73353,
},
["Dämonenauge des Wächters"] = {
73354,
},
["Geläutertes Dämonenauge"] = {
73355,
},
["Geätztes Dämonenauge"] = {
73356,
},
["Glitzerndes Dämonenauge"] = {
73357,
},
["Fixierendes Dämonenauge"] = {
73358,
},
["Verschleiertes Dämonenauge"] = {
73359,
},
["Akkurates Dämonenauge"] = {
73360,
},
["Polierter Gluttopas"] = {
73361,
},
["Resoluter Gluttopas"] = {
73362,
},
["Gravierter Gluttopas"] = {
73364,
},
["Tödlicher Gluttopas"] = {
73365,
},
["Machtvoller Gluttopas"] = {
73366,
},
["Wilder Gluttopas"] = {
73367,
},
["Gewandter Gluttopas"] = {
73368,
},
["Tollkühner Gluttopas"] = {
73369,
},
["Fachkundiger Gluttopas"] = {
73370,
},
["Versierter Gluttopas"] = {
73371,
},
["Ausgezeichneter Gluttopas"] = {
73372,
},
["Kunstvoller Gluttopas"] = {
73373,
},
["Schneidender Gluttopas"] = {
73374,
},
["Majestätischer Traumsmaragd"] = {
73375,
},
["Geschickter Traumsmaragd"] = {
73376,
},
["Gezackter Traumsmaragd"] = {
73377,
},
["Stechender Traumsmaragd"] = {
73378,
},
["Beständiger Traumsmaragd"] = {
73379,
},
["Kraftvoller Traumsmaragd"] = {
73380,
},
["Blitzender Traumsmaragd"] = {
73381,
},
["Imposanter Traumsmaragd"] = {
73382,
},
["Meditativer Traumsmaragd"] = {
73383,
},
["Traumsmaragd des Mentors"] = {
73384,
},
["Handschellen anlegen"] = {
73387,
},
["Klobiges Schimärenauge"] = {
73396,
},
["Feingeschliffenes Schimärenauge"] = {
73397,
},
["Scheinendes Schimärenauge"] = {
73398,
},
["Glänzendes Schimärenauge"] = {
73399,
},
["Präzises Schimärenauge"] = {
73400,
},
["Gediegenes Schimärenauge"] = {
73401,
},
["Funkelndes Schimärenauge"] = {
73402,
},
["Stürmisches Schimärenauge"] = {
73403,
},
["Massives Schimärenauge"] = {
73404,
},
["Fragiles Schimärenauge"] = {
73405,
},
["Glattes Schimärenauge"] = {
73406,
},
["Mystisches Schimärenauge"] = {
73407,
},
["Spiegelndes Schimärenauge"] = {
73408,
},
["Frakturiertes Schimärenauge"] = {
73409,
},
["Granatensäckchen"] = {
73417,
},
["Vampirnachtsauer zähmen"] = {
73461,
},
["Tame Plagued Bruin"] = {
73462,
},
["Heimtückischen Nachtweber zähmen"] = {
73463,
},
["Graziler Irrlichtdiamant"] = {
73464,
},
["Wechselhafter Irrlichtdiamant"] = {
73465,
},
["Stärkender Irrlichtdiamant"] = {
73466,
},
["Ewiger Irrlichtdiamant"] = {
73467,
},
["Strenger Irrlichtdiamant"] = {
73468,
},
["Glühender Irrlichtdiamant"] = {
73469,
},
["Glimmender Irrlichtdiamant"] = {
73470,
},
["Belebender Irrlichtdiamant"] = {
73471,
},
["Zerstörerischer Irrlichtdiamant"] = {
73472,
},
["Mächtiger Irrlichtdiamant"] = {
73473,
},
["Rätselhafter Irrlichtdiamant"] = {
73474,
},
["Apathischer Irrlichtdiamant"] = {
73475,
},
["Einsamer Irrlichtdiamant"] = {
73476,
},
["Band der Klingen"] = {
73498,
},
["Abyssmuschel"] = {
73500,
},
["Ring der streitenden Elemente"] = {
73502,
},
["Elementiummöbiusband"] = {
73503,
},
["Gewundener Elementiumhalsreif"] = {
73504,
},
["Auge der vielen Tode"] = {
73505,
},
["Elementiumwächter"] = {
73506,
},
["Nachtsteinstrahl"] = {
73507,
},
["Ring des Elementiumzerstörers"] = {
73520,
},
["Mutiges Elementiummedaillon"] = {
73521,
},
["König der Eber"] = {
73522,
},
["Dämonenpanther"] = {
73549,
},
["Irdener Wächter"] = {
73550,
},
["Juwelenbesetzte Schlange"] = {
73551,
},
["Traumeule"] = {
73552,
},
["Kaja'Cola minus eins"] = {
73583,
},
["Sternenstaub"] = {
73619,
229110,
},
["Strassbesetzte Sonnenbrille"] = {
73623,
},
["Saphirmonokel des Juweliers"] = {
73624,
73626,
},
["Rubinmonokel des Juweliers"] = {
73625,
},
["Bernsteinmonokel des Juweliers"] = {
73627,
},
["Sternenstaub No. 2"] = {
73667,
},
["Totem der Giftextraktion"] = {
73673,
},
["Leerenriss"] = {
472696,
472852,
472859,
472866,
},
["Knallschattens Seelenstein"] = {
73702,
},
["Thonks Handfernrohr"] = {
73817,
},
["Motivieren"] = {
74035,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Mentales Training"] = {
73984,
},
["Plakat platzieren"] = {
74033,
74098,
},
["Brennendes Rauchwerk"] = {
74075,
},
["Geist von Lo'Gosh beschwören"] = {
74475,
},
["Geist von Goldrinn beschwören"] = {
74474,
},
["Rekruten bewusstlos schlagen"] = {
74087,
},
["Meisterschaft"] = {
74132,
74226,
74238,
104338,
165485,
165535,
},
["Brut von Loderos beschwören"] = {
74138,
},
["Feed Spawn of Smolderos"] = {
74142,
},
["Ansprache halten"] = {
74148,
74222,
},
["Luftblase blasen"] = {
74151,
77825,
},
["Schlächterbot absetzen"] = {
74175,
},
["Twilight Firelance Equipped"] = {
74180,
},
["Flattern"] = {
164862,
},
["Große himmlische Essenz"] = {
74186,
},
["Geringe himmlische Essenz"] = {
74187,
},
["Himmlischen Splitter erschaffen"] = {
74188,
},
["Vitalität der Irdenen"] = {
74189,
},
["Mächtige Werte"] = {
74191,
},
["Geringe Macht"] = {
74192,
},
["Kritischer Trefferwert"] = {
74201,
74230,
165542,
},
["Außergewöhnliche Stärke"] = {
74212,
104390,
},
["Mächtige Rüstung"] = {
74214,
},
["Gesang des Herzens"] = {
74225,
},
["Machtstrom"] = {
74242,
},
["Windlauf"] = {
74244,
},
["Erdrutsch"] = {
74246,
214396,
},
["Großer kritischer Trefferwert"] = {
74247,
74248,
},
["Unvergleichliche Werte"] = {
74250,
},
["Schleichschritt des Meuchelmörders"] = {
74252,
},
["Lavawandler"] = {
74253,
},
["Große Meisterschaft"] = {
74255,
},
["Kultistenverkleidung"] = {
74267,
},
["Traumportal versiegeln"] = {
74409,
},
["Gordokseele fangen"] = {
74415,
},
["Weltuntergangsbote"] = {
74491,
},
["Primitives Leder"] = {
74493,
},
["Beeren füttern"] = {
74513,
},
["Identitätskrise"] = {
74589,
},
["Retten"] = {
254276,
},
["Wilden Hippogryphen einsammeln"] = {
74674,
},
["Wilde Irrwische zusammenrufen"] = {
74738,
},
["Wilden Treant einsammeln"] = {
74756,
},
["Grogflasche"] = {
75541,
75542,
},
["Unterwerfen"] = {
74763,
},
["Farbbombe"] = {
74797,
},
["Summon Verinias"] = {
74804,
},
["Übermantel von Gnomeregan"] = {
74842,
},
["Flammender Hippogryph"] = {
74856,
},
["Instantstatue"] = {
74890,
},
["Abstimmen"] = {
74903,
},
["Weißes Wollrhinozeros"] = {
74918,
},
["Eiskalter Frostling"] = {
74932,
},
["Inspiration"] = {
227098,
},
["Ping"] = {
294447,
},
["Frösche fort!"] = {
74977,
},
["Modifiziertes Totem der Erdbindung platzieren"] = {
74994,
},
["Naga bezwingen"] = {
75005,
},
["Vol'jins Kriegstrommeln"] = {
75102,
},
["Modifiziertes Totem der Steinklaue platzieren"] = {
75089,
},
["Modifiziertes Totem der Erdstärke platzieren"] = {
75090,
},
["Modifiziertes Totem der Steinhaut platzieren"] = {
75091,
},
["Steuerung für einen blauen Krachbummflitzer"] = {
75111,
},
["Blauer Aufziehraketenbot"] = {
75134,
},
["Winzige blaue Stoffpuppe"] = {
75135,
},
["Durchscheinendes Portal"] = {
75136,
},
["Glutseidennetz"] = {
75148,
},
["Geisterhafter Zauberfaden"] = {
75149,
},
["Mächtiger geisterhafter Zauberfaden"] = {
75150,
75310,
},
["Magischer Zauberfaden"] = {
75151,
},
["Mächtiger magischer Zauberfaden"] = {
75152,
75309,
},
["Wilde Meeresschildkröte einfangen"] = {
75189,
},
["Flammenbrecher"] = {
75206,
},
["Vashj'ir-Seepferdchen"] = {
75207,
},
["Schwarze Glutseidenrobe"] = {
75288,
},
["Eleganter Zylinderhut"] = {
75289,
},
["Gürtel der Tiefen"] = {
75298,
},
["Traumloser Gürtel"] = {
75299,
},
["Bundhose der besänftigten Alpträume"] = {
75300,
},
["Flammenentstiegene Pantalons"] = {
75301,
},
["Boshafte Feuerzwirnhose"] = {
75302,
},
["Boshafte Feuerzwirnrobe"] = {
75303,
},
["Boshafte Feuerzwirngugel"] = {
75304,
},
["Boshafte Glutseidenrobe"] = {
75305,
},
["Boshafte Glutseidengugel"] = {
75306,
},
["Boshafte Glutseidenhose"] = {
75307,
},
["Illusionäre Tasche"] = {
75308,
},
["Tsunami"] = {
89183,
},
["Toshes Jagdspeer"] = {
75342,
},
["Heißluftballon aufhitzen"] = {
75346,
},
["Faustschläge"] = {
394019,
},
["Köder aussetzen"] = {
76694,
},
["Haihappen"] = {
75400,
},
["Zusammenruf"] = {
433115,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Augen des Zwielichts"] = {
75490,
75495,
},
["Stolz von Gnomeregan"] = {
75531,
},
["Stolz der Dunkelspeere"] = {
75532,
},
["Köder abwerfen"] = {
75535,
},
["Flammenaufstieg"] = {
75554,
},
["Wässrige Kugel werfen"] = {
75564,
},
["Leitstein zerbrechen"] = {
75594,
},
["Fliegender Frostteppich"] = {
75596,
75597,
},
["Himmelsdrache"] = {
75613,
},
["Himmelsross"] = {
75614,
},
["Turbodampfer-Taucherhelm"] = {
75651,
},
["Ping Guard"] = {
75682,
},
["Piratenbrecheisen"] = {
75689,
},
["Bedeckung der Dunkelspeere"] = {
75693,
},
["Saat der Zwietracht"] = {
75724,
},
["Ungezügeltes Wachsen"] = {
278515,
},
["Flusskahn"] = {
76203,
},
["Extraktion von Anemonenchemikalien"] = {
75868,
},
["XT der Kleine"] = {
75906,
},
["X-53 Reiserakete"] = {
75973,
},
["Erblühen"] = {
176160,
220184,
},
["Anemonenchemikalien anwenden"] = {
76033,
},
["Brennende Wunde"] = {
346279,
},
["Trägt einen Bären"] = {
76119,
},
["Feuerkraft"] = {
76139,
},
["Erdkraft"] = {
76142,
},
["Windkraft"] = {
76145,
},
["Wasserkraft"] = {
76148,
},
["Gürtelschnalle aus Schwarzstahl"] = {
76168,
76439,
},
["Hordenkäfig öffnen"] = {
76734,
},
["Gehärtete Obsidiumstulpen"] = {
76180,
},
["Gehärteter Obsidiumgürtel"] = {
76181,
},
["Gehärtete Obsidiumstiefel"] = {
76182,
},
["Furor des Wolfs"] = {
76201,
97498,
97605,
},
["Summon Emerald Flameweaver"] = {
76212,
},
["Kern zerstören"] = {
76241,
},
["Gehärtete Obsidiumschultern"] = {
76258,
},
["Gehärtete Obsidiumbeinschützer"] = {
76259,
},
["Gehärteter Obsidiumhelm"] = {
76260,
},
["Gehärtete Obsidiumbrustplatte"] = {
76261,
},
["Rotstahlarmschienen"] = {
76262,
},
["Rotstahlstulpen"] = {
76263,
},
["Rotstahlgürtel"] = {
76264,
},
["Rotstahlstiefel"] = {
76265,
},
["Rotstahlschultern"] = {
76266,
},
["Rotstahlbeinschützer"] = {
76267,
},
["Rotstahlhelm"] = {
76269,
},
["Rotstahlbrustplatte"] = {
76270,
},
["Sturmgeschmiedete Armschienen"] = {
76280,
},
["Sturmgeschmiedete Stulpen"] = {
76281,
},
["Sturmgeschmiedeter Gürtel"] = {
76283,
},
["Sturmgeschmiedete Stiefel"] = {
76285,
},
["Sturmgeschmiedete Schultern"] = {
76286,
},
["Sturmgeschmiedete Beinschützer"] = {
76287,
},
["Sturmgeschmiedeter Helm"] = {
76288,
},
["Sturmgeschmiedete Brustplatte"] = {
76289,
},
["Gehärteter Obsidiumschild"] = {
76291,
},
["Sturmgeschmiedeter Schild"] = {
76293,
},
["Spiralung"] = {
76350,
},
["Orca ködern"] = {
76382,
},
["Horn des Cenarius"] = {
76421,
},
["Schneide des Enthaupters"] = {
76433,
},
["Kaltgeschmiedeter Dolch"] = {
76434,
},
["Feuergeätzter Dolch"] = {
76435,
},
["Lebenskrafthammer"] = {
76436,
},
["Obsidiumhenker"] = {
76437,
},
["Obsidiumdietrich"] = {
76438,
94574,
},
["Pyriumschildstachel"] = {
76440,
92437,
},
["Elementiumschildstachel"] = {
76441,
92433,
},
["Pyriumwaffenkette"] = {
76442,
93448,
},
["Gehärtete Elementiumhalsberge"] = {
76443,
},
["Gehärteter Elementiumgurt"] = {
76444,
},
["Elementiumtodesplatte"] = {
76445,
},
["Elementiumgurt des Schmerzes"] = {
76446,
},
["Leichter Elementiumbrustschutz"] = {
76447,
},
["Leichter Elementiumgürtel"] = {
76448,
},
["Elementiumzauberklinge"] = {
76449,
},
["Elementiumhammer"] = {
76450,
},
["Elementiumstangenaxt"] = {
76451,
},
["Elementiumknochenspalter"] = {
76452,
},
["Elementiumklinge"] = {
76453,
},
["Elementiumerdwächter"] = {
76454,
},
["Elementiumsturmschild"] = {
76455,
},
["Boshafte Pyriumarmschienen"] = {
76456,
},
["Boshafte Pyriumstulpen"] = {
76457,
},
["Boshafter Pyriumgürtel"] = {
76458,
},
["Boshafte Pyriumstiefel"] = {
76459,
},
["Boshafte Pyriumschultern"] = {
76461,
},
["Boshafte Pyriumbeinschützer"] = {
76462,
},
["Boshafter Pyriumhelm"] = {
76463,
},
["Boshafte Pyriumbrustplatte"] = {
76464,
},
["Boshafte Pyriumzierarmschienen"] = {
76465,
},
["Boshafte Pyriumzierstulpen"] = {
76466,
},
["Boshafter Pyriumziergürtel"] = {
76467,
},
["Boshafte Pyriumzierstiefel"] = {
76468,
},
["Boshafte Pyriumzierschultern"] = {
76469,
},
["Boshafte Pyriumzierbeinschützer"] = {
76470,
},
["Boshafter Pyriumzierhelm"] = {
76471,
},
["Boshafte Pyriumzierbrustplatte"] = {
76472,
},
["Obsidiumklingenspeer"] = {
76474,
},
["Unechter Schatz"] = {
76488,
},
["Verzauberten Meeresleckerbissen erschaffen"] = {
76536,
},
["Meeresleckerbissen werfen"] = {
76550,
},
["Drachenschädel platzieren"] = {
76559,
},
["Krebsinnereien"] = {
76581,
},
["Trommeln des Schildkrötengottes"] = {
76607,
},
["La-Las Medaillon erschaffen"] = {
76644,
},
["Opfergabe"] = {
76724,
},
["Blaithe rufen"] = {
76759,
},
["Käfig von Jägerin Illiona öffnen"] = {
76762,
},
["Kette befestigen"] = {
76795,
},
["Seelenstab"] = {
76873,
},
["Kolossales Schmettern"] = {
225132,
},
["Erz auflösen"] = {
76958,
},
["Pyrophorschaber"] = {
77020,
},
["Ritual unterbrechen"] = {
87026,
87142,
},
["Rüstung aufstemmen"] = {
77231,
},
["Zerbrochener Zinn"] = {
77275,
},
["Klinge der Kriegsmaid der Naz'jar"] = {
77292,
},
["Simples Abpausset"] = {
77295,
},
["Gefängnis der Hochgeborenen"] = {
77306,
},
["Totem der Konstriktion verbrennen"] = {
77314,
},
["Spalthufbrandeisen"] = {
77327,
},
["Signalrakete"] = {
77346,
},
["Untersuchen"] = {
214263,
1245439,
1246358,
},
["Wahrsagen"] = {
86382,
},
["Steinmesser"] = {
77380,
},
["Steinwurf"] = {
163085,
185980,
},
["Ölbohrturm aufstellen"] = {
77390,
},
["Ein Gebet für Aviana"] = {
77394,
},
["Dynamitbündel platzieren"] = {
77416,
},
["Verkohlten Granit sammeln"] = {
77420,
},
["Waffenkiste der Allianz werfen"] = {
77526,
},
["Blutritual"] = {
187395,
},
["Pumpe überlasten"] = {
77585,
},
["Thal'darahs Hippogryphenpfeife"] = {
77631,
},
["Ping Bunny"] = {
122816,
},
["Seil werfen"] = {
77664,
398591,
},
["Feuerwirbel"] = {
361451,
397207,
397715,
397717,
431777,
432746,
432748,
432750,
},
["Atemstein"] = {
77671,
},
["Rettungsleuchtfeuer"] = {
77741,
},
["Anstachelndes Gebrüll"] = {
441497,
441498,
},
["Tortollas Panzer"] = {
77770,
},
["Rune der Rückkehr geben"] = {
77819,
},
["Nach Artefakten graben"] = {
77821,
},
["Standarte der Allianz"] = {
77935,
},
["Standarte der Horde"] = {
77951,
},
["Landmine scharf machen"] = {
77976,
},
["Köder"] = {
78047,
81945,
377850,
},
["Schweres primitives Rüstungsset"] = {
78166,
78437,
},
["Versengte Beinrüstung"] = {
78169,
78419,
},
["Zwielichtbeinrüstung"] = {
78170,
78420,
},
["Drachenschuppenbeinrüstung"] = {
78171,
78477,
},
["Schmorschuppenbeinrüstung"] = {
78172,
78478,
},
["Absoluter Nullpunkt"] = {
334692,
},
["Aal-splosives Gerät beschwören"] = {
78277,
78514,
},
["Kreatur beherrschen"] = {
78287,
},
["Durchpeitschen"] = {
78315,
},
["Voodookraft"] = {
78336,
},
["Kriegshorn der Kobolde erklingen lassen"] = {
78341,
},
["Naturgasbombe"] = {
78348,
},
["Feuerbekämpfungsausrüstung"] = {
78363,
},
["Erunaks Totem der Einsperrung"] = {
78365,
},
["Primitiver Umhang"] = {
78380,
},
["Mini-Thor"] = {
78381,
},
["Tsunamiarmschienen"] = {
78388,
},
["Eisenschmiedebanner aufstellen"] = {
78395,
},
["Tsunamigürtel"] = {
78396,
},
["Düstermalarmschienen"] = {
78398,
},
["Düstermalhandschuhe"] = {
78399,
},
["Windgebundene Armschienen"] = {
78400,
},
["Windgebundene Handschuhe"] = {
78401,
},
["Rasiermessermuschelarmschienen"] = {
78402,
},
["Rasiermessermuschelschultern"] = {
78404,
},
["Umhang aus gehärteten Schuppen"] = {
78405,
},
["Tsunamihandschuhe"] = {
78406,
},
["Düstermalstiefel"] = {
78407,
},
["Windgebundene Stiefel"] = {
78408,
},
["Rasiermessermuschelstiefel"] = {
78409,
},
["Tsunamistiefel"] = {
78410,
},
["Düstermalschultern"] = {
78411,
},
["Windgebundener Gürtel"] = {
78413,
},
["Rasiermessermuschelhandschuhe"] = {
78414,
},
["Tsunamischultern"] = {
78415,
},
["Düstermalgürtel"] = {
78416,
},
["Windgebundene Schultern"] = {
78417,
},
["Rasiermessermuschelgürtel"] = {
78418,
},
["Tsunamibrustschutz"] = {
78423,
},
["Düstermalhelm"] = {
78424,
},
["Windgebundene Gamaschen"] = {
78425,
},
["Rasiermessermuschelhelm"] = {
78426,
},
["Tsunamigamaschen"] = {
78427,
},
["Düstermalbrustschutz"] = {
78428,
},
["Windgebundene Brustrüstung"] = {
78429,
},
["Rasiermessermuschelgamaschen"] = {
78430,
},
["Tsunamihelm"] = {
78432,
},
["Düstermalgamaschen"] = {
78433,
},
["Windgebundener Helm"] = {
78434,
},
["Rasiermessermuschelbrustrüstung"] = {
78435,
},
["Schweres primitives Leder"] = {
78436,
},
["Umhang der Bestien"] = {
78438,
},
["Umhang des Krieges"] = {
78439,
},
["Boshafte Wyrmbalgarmschienen"] = {
78444,
},
["Boshafter Wyrmbalggürtel"] = {
78445,
},
["Boshafte Lederarmschienen"] = {
78446,
},
["Boshafte Lederhandschuhe"] = {
78447,
},
["Boshafte Schmorschuppenarmschienen"] = {
78448,
},
["Boshafte Schmorschuppenhandschuhe"] = {
78449,
},
["Boshafte Drachenschuppenarmschienen"] = {
78450,
},
["Boshafte Drachenschuppenschultern"] = {
78451,
},
["Boshafte Wyrmbalghandschuhe"] = {
78452,
},
["Boshafte Wyrmbalgstiefel"] = {
78453,
},
["Boshafte Lederstiefel"] = {
78454,
},
["Boshafte Lederschultern"] = {
78455,
},
["Boshafte Schmorschuppenstiefel"] = {
78456,
},
["Boshafter Schmorschuppengürtel"] = {
78457,
},
["Boshafte Drachenschuppenstiefel"] = {
78458,
},
["Boshafte Drachenschuppenhandschuhe"] = {
78459,
},
["Gürtel des schändlichen Geflüsters"] = {
78461,
},
["Sturmlederschärpe"] = {
78462,
},
["Gerippter Viperngürtel"] = {
78463,
},
["Boshafte Wyrmbalgschultern"] = {
78464,
},
["Boshafte Wyrmbalgbrustplatte"] = {
78467,
},
["Boshafter Ledergürtel"] = {
78468,
},
["Boshafter Lederhelm"] = {
78469,
},
["Boshafte Schmorschuppenschultern"] = {
78470,
},
["Boshafte Schmorschuppenbeine"] = {
78471,
},
["Boshafter Drachenschuppengürtel"] = {
78473,
},
["Boshafter Drachenschuppenhelm"] = {
78474,
},
["Rasierklingenumhang"] = {
78475,
},
["Zwielichtdrachenschuppenumhang"] = {
78476,
},
["Boshafte Wyrmbalgbeine"] = {
78479,
},
["Boshafter Wyrmbalghelm"] = {
78480,
},
["Boshafte Lederbrustplatte"] = {
78481,
},
["Boshafte Lederbeine"] = {
78482,
},
["Boshafte Schmorschuppenbrustplatte"] = {
78483,
},
["Boshafter Schmorschuppenhelm"] = {
78484,
},
["Boshafte Drachenschuppenbeine"] = {
78485,
},
["Boshafte Drachenschuppenbrustplatte"] = {
78486,
},
["Brustschutz des Naturzorns"] = {
78487,
},
["Brustplatte des Assassinen"] = {
78488,
},
["Zwielichtschuppenbrustschutz"] = {
78489,
},
["Drachentötertunika"] = {
78490,
},
["Eisenhammerbombe"] = {
78499,
},
["Öl extrahieren"] = {
78547,
},
["Seepferdchenlasso"] = {
78612,
},
["Tiefsteinöl"] = {
78640,
},
["Verhaften"] = {
78628,
},
["Blauer Minitjostbussard"] = {
78683,
},
["Goldener Minitjostbussard"] = {
78685,
},
["Mysteriöser Trank"] = {
78778,
},
["Schwelen"] = {
234110,
},
["Butterblumes Handgranate"] = {
78811,
},
["Schwallerbrechen"] = {
78830,
},
["Enohars explosiver Pfeil"] = {
78838,
},
["Goblinsanitäter beschwören"] = {
78922,
},
["Besudelte Balgtasche"] = {
78978,
},
["Zerstoßenes Nachtpirscherbein"] = {
78979,
},
["Kreischerhirnpaste"] = {
78980,
},
["Dämonische Vermengung"] = {
78981,
78983,
},
["Dämonisches Gefäß"] = {
78982,
78984,
},
["Marls Trance unterbechen"] = {
78985,
},
["Konzentration"] = {
78993,
},
["Abgestimmter Runenstein der Bindung"] = {
79045,
},
["Valorens Totem des Schrumpfens"] = {
79127,
},
["Bummstiefel"] = {
79160,
},
["Gunst des Geistwandlers"] = {
441619,
441620,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Lous Haus beschwören"] = {
79262,
},
["Summon Shadowy Figure"] = {
167449,
},
["Herrschaft"] = {
359526,
359593,
},
["Bruchhauertrommeln"] = {
79402,
},
["Erntegolem wecken"] = {
79436,
},
["Westfalleintopf anbieten"] = {
79450,
},
["Gefüllter Bauch"] = {
377087,
},
["Geisterelixier"] = {
79468,
},
["Fläschchen der Stahlhaut"] = {
79469,
},
["Fläschchen der drakonischen Gedanken"] = {
79470,
},
["Fläschchen der Winde"] = {
79471,
},
["Fläschchen der Titanenstärke"] = {
79472,
},
["Elixier der Naga"] = {
79474,
},
["Irdene Rüstung"] = {
79475,
},
["Vulkanische Macht"] = {
79476,
},
["Elixier der Kobra"] = {
79477,
},
["Elixier der tiefen Erde"] = {
79480,
},
["Unmögliche Präzision"] = {
79481,
},
["Akil'darah kontrollieren"] = {
79500,
},
["Tikifackel"] = {
79513,
},
["Trank der Verschleierung"] = {
79528,
},
["Blutwahnsinn"] = {
273420,
},
["Speer"] = {
79572,
},
["Vision der Vergangenheit"] = {
79586,
},
["Todesblutgift"] = {
79625,
},
["Elixier der mächtigen Geschwindigkeit"] = {
79632,
},
["Beweglichkeit der Tol'vir"] = {
79633,
},
["Stärke des Golems"] = {
79634,
},
["Elixier der Meisterschaft"] = {
79635,
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Elementiumwurfleine"] = {
79688,
},
["Proklamation des Irdenen Rings"] = {
79715,
},
["Mechanopanzer zerstören"] = {
79751,
},
["Späher blenden"] = {
79781,
},
["Schuhpolitur"] = {
192930,
},
["Blitzableiter"] = {
443471,
443498,
},
["Ziel"] = {
80101,
},
["Brennender Zweig"] = {
80108,
},
["Gurubashischädel"] = {
80114,
},
["Wassersprenger"] = {
80199,
},
["Beutel mit Raptorfutter"] = {
80210,
},
["Horn der Urtume"] = {
80230,
},
["Teleport: Tiefenheim"] = {
80256,
},
["Trank des Schätzefindens"] = {
80263,
},
["Trank der Illusion"] = {
80265,
},
["Kette zerschlagen"] = {
80351,
},
["Illusion"] = {
131784,
},
["Explosive Verbundmasse"] = {
80413,
},
["Jadekristallverbindung"] = {
80462,
},
["Ritual von Shadra"] = {
80469,
},
["Prismatisches Elixier"] = {
134873,
},
["Mythischer Heiltrank"] = {
80498,
},
["Zerquetschen"] = {
313033,
},
["Summon Jade Crystal Composte"] = {
80524,
},
["Wurmköder"] = {
80534,
1250232,
},
["Summon Gurubashi Challenger"] = {
80598,
82594,
},
["Königlichen Seeteufel filetieren"] = {
80615,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Felssturzreagenz"] = {
80675,
},
["Ettin kontrollieren"] = {
80704,
},
["Westfallmatschkuchen"] = {
80760,
},
["Ausgebildeten Klingenschnabel füttern"] = {
80782,
},
["Hirschaugenköder"] = {
80868,
},
["Danforth befreien"] = {
80887,
},
["Razgars Filetiermesser"] = {
80948,
},
["Goldenen Steinfisch töten"] = {
80962,
},
["Chabals Fetisch"] = {
80985,
},
["Tiefvenes Verbandsset"] = {
80987,
},
["Wilden Feendrachen einsammeln"] = {
80989,
},
["Wilden Bergriesen einsammeln"] = {
80995,
},
["Eisenfell"] = {
426512,
},
["Verschwimmen"] = {
104409,
},
["Marschgepäck der Kompanie Bravo"] = {
82580,
82587,
},
["Kaltherzig"] = {
288424,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Sammelpferch des Schwarzfels öffnen"] = {
81515,
},
["Barriere von Ilgalar öffnen"] = {
81776,
},
["Update Interactions"] = {
81882,
107829,
161006,
},
["Nach Beutebucht zurückkehren"] = {
311705,
},
["Gnomisches Röntgenzielfernrohr"] = {
81932,
},
["R19-Bedrohungsfinder"] = {
81933,
},
["Sicherungshebelentfernungssatz"] = {
81934,
},
["Persönlicher Weltenzerstörer"] = {
81937,
},
["Stalvan rufen"] = {
82029,
},
["Goldmines Feuertotem"] = {
82044,
},
["Harris' Ampulle"] = {
82058,
},
["Entwaffneter mechanischer Begleiter"] = {
82173,
},
["Soothing Incense Cloud"] = {
82194,
},
["Junioringenieur"] = {
82204,
},
["Explosive Bolzen"] = {
82207,
},
["Update Phase Shift"] = {
82238,
},
["Resonanzkristall schlagen"] = {
82260,
},
["Emerine beschwören"] = {
82269,
},
["Maywikis Fetisch"] = {
82540,
},
["Fleisch schneiden"] = {
82563,
},
["Elementiumdrachling"] = {
82645,
},
["Defekten Teleporter nutzen"] = {
82674,
},
["Die Axt der irdischen Trennung"] = {
82747,
},
["Clevere Pflanzenverkleidung"] = {
82788,
},
["Potente Murlocpheromone"] = {
82799,
},
["Handgranate"] = {
83108,
},
["Zitters' Fass platzieren"] = {
83176,
},
["Freeing Slave"] = {
83522,
},
["Drakonische Hervorrufung"] = {
83660,
},
["Troggkiste"] = {
83699,
},
["Beutel mit Wunderwachstumsmittel von Verlok füllen"] = {
83792,
},
["Basiliskenfleisch platzieren"] = {
83851,
},
["Tor stören"] = {
83883,
},
["Release Diseased Mutant Bush Chicken"] = {
83902,
},
["Banner des Irdenen Rings platzieren"] = {
83934,
},
["Verstärken"] = {
336010,
},
["Tanzende Flammen"] = {
246654,
},
["Release Ebon Gargoyle"] = {
84009,
},
["Ruf zu den Waffen"] = {
356684,
364858,
},
["Erschöpftes Totem beschwören"] = {
84169,
},
["Glückskartenset"] = {
84193,
},
["Glyphe der Abwehr"] = {
84212,
},
["Gnomische Genialität"] = {
84213,
194543,
},
["Eiskaltes Händchen"] = {
84263,
},
["Instabiles Zephyriumsprengpaket"] = {
84340,
},
["Plünderang"] = {
84342,
225762,
},
["Beziehungsstrahl"] = {
84343,
},
["Heiliges Weihrauchfass"] = {
84375,
},
["Uthers Segen"] = {
85752,
},
["Pappkamerad"] = {
84425,
},
["Hitzebehandelter Spinnerbait"] = {
95244,
},
["Schaft der Sterne erschaffen"] = {
84446,
},
["Kieselchen"] = {
84492,
},
["Fass mit explosivem Bier"] = {
84514,
},
["Unermüdlichkeit"] = {
278615,
},
["Fossiler Raptor"] = {
84751,
},
["Fossiles Jungtier"] = {
84752,
},
["Zerlegen"] = {
239190,
239194,
272502,
303378,
304000,
},
["Shu'haloartefakte"] = {
84925,
},
["Raynes Saat"] = {
84964,
},
["Ruf des Sieges"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Ruf der Vorherrschaft"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Ruf der Eroberung"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Woge der Eroberung"] = {
85011,
92221,
99718,
99749,
102440,
105136,
126708,
182060,
190028,
},
["Woge der Vorherrschaft"] = {
85024,
92219,
99720,
99743,
102436,
105138,
126706,
182058,
190030,
},
["Woge des Sieges"] = {
85034,
92217,
99722,
99747,
102433,
105140,
126702,
182063,
190029,
},
["Verkleidung als Todeskultist"] = {
85141,
},
["Flüssigkeitsprobe aufnehmen"] = {
85144,
},
["Klinge vergraben"] = {
85252,
},
["Prüfung der Gruft"] = {
85308,
},
["Portal beschwören"] = {
389588,
},
["Überraschung aus Landros Geschenkkiste"] = {
85325,
},
["Destroy Thresh'jin's Body"] = {
85327,
},
["Kugelfischatmung"] = {
91722,
},
["Rubinsamen platzieren"] = {
85389,
},
["Dämmerschwingenflimmern"] = {
85431,
},
["Artillerieleuchtpistole"] = {
85478,
85481,
},
["Bedeckenden Überwuchs beschwören"] = {
85551,
},
["Leichnam verbrennen"] = {
85555,
194067,
},
["Argentumlichtbrunnen beschwören"] = {
85590,
},
["Gidwins Ruhestein"] = {
85609,
},
["Alchemietarot"] = {
85621,
85857,
85858,
85859,
85860,
},
["Yances Spezialburger"] = {
85624,
},
["Saphirsicht"] = {
85697,
},
["Angriffssignal"] = {
85720,
243345,
243350,
243351,
243352,
243353,
},
["Heth'Jatar rufen"] = {
85784,
},
["Vulkankartenset"] = {
86043,
},
["Beruhigende Brise"] = {
184907,
},
["Hurrikankartenset"] = {
86217,
},
["Erdbebenkartenset"] = {
86229,
},
["Tsunamikartenset"] = {
86241,
},
["Teleportersignal aktivieren"] = {
86264,
},
["Dekonstruieren"] = {
86416,
},
["Ziegenblasterschub"] = {
86425,
},
["Die Elementiumaxt"] = {
86466,
},
["Wasser des Lebens"] = {
86499,
},
["Origamischlamm"] = {
86644,
89211,
},
["Origamistein"] = {
86645,
89201,
},
["Origamikäfer"] = {
86646,
89188,
},
["Proklamation des Königs vorlesen"] = {
86767,
},
["Wilde Energie"] = {
1225834,
},
["Kultisten festnehmen"] = {
86839,
87355,
},
["Inschrift des unzerbrechlichen Quarzes"] = {
86847,
},
["Große Inschrift des unzerbrechlichen Quarzes"] = {
86854,
},
["Einsammeln"] = {
262151,
301161,
441033,
},
["Steuerung des Feuerportals"] = {
86873,
},
["Inschrift des geladenen Leitsteins"] = {
86898,
},
["Große Inschrift des geladenen Leitsteins"] = {
86899,
},
["Inschrift des gezackten Steins"] = {
86900,
},
["Große Inschrift des gezackten Steins"] = {
86901,
},
["Inschrift des zerborstenen Kristalls"] = {
86909,
},
["Große Inschrift des zerborstenen Kristalls"] = {
86907,
},
["Tagebuch lesen"] = {
86939,
},
["Ritual der Portale"] = {
86986,
87149,
},
["Summon Holographic Projector"] = {
87020,
},
["Goblinisches Trike"] = {
87090,
},
["Goblinisches Turbotrike"] = {
87091,
},
["Proklamation des Kriegshäuptlings vorlesen"] = {
87140,
},
["Has Water Bucket"] = {
87268,
},
["Für Bergung markiert"] = {
87293,
87296,
},
["Horn von Ramkahen"] = {
87298,
},
["Todesschwingchen"] = {
87344,
},
["Mechkontrollenscrambler"] = {
87368,
},
["Aktivierungsgerät der Titanen erschaffen"] = {
87585,
},
["Wächter aktivieren"] = {
87623,
},
["Glückskeks"] = {
88019,
},
["Gebratenes Drachenfestmahl"] = {
87643,
88011,
},
["Meeresfrüchtefestmahl Magnifique"] = {
87644,
88036,
},
["Köder mit Federn"] = {
87646,
88017,
},
["Sternenfeuerespresso"] = {
87648,
88045,
},
["Zufrieden"] = {
87649,
},
["Das Ei essen"] = {
87863,
},
["Goblinbarbecuefestmahl"] = {
87915,
},
["LPBK abfeuern"] = {
87996,
},
["Gebackener Barsch"] = {
88003,
},
["Basiliskenleberwurst"] = {
88004,
},
["Krokilisk in Biersauce"] = {
88005,
},
["Silberschnapps Schwimmtonikum"] = {
88026,
},
["Gebratene Bergforelle"] = {
88012,
},
["Schokoladenkeks"] = {
88013,
},
["Krokiliskengratin"] = {
88014,
},
["Köstlicher Weisenfischschwanz"] = {
88016,
},
["Backfisch"] = {
88018,
},
["Gegrillter Drache"] = {
88020,
},
["Herzhafte Meeresfrüchtesuppe"] = {
88021,
},
["Hochlandschnaps"] = {
88022,
},
["Lavaschuppenfilet"] = {
88024,
},
["Lavaschuppenminestrone"] = {
88025,
},
["Leicht angebratener Lauerer"] = {
88028,
},
["Lauererlunch"] = {
88030,
},
["Matschflosser in Pilzsauce"] = {
88031,
},
["Gebeizter Guppy"] = {
88033,
},
["Schwarzbauchsushi"] = {
88034,
},
["Gesalzenes Auge"] = {
88035,
},
["Gewürzte Krabbe"] = {
88037,
},
["Abgetrennter Weisenfischkopf"] = {
88039,
},
["Aal am Spieß"] = {
88042,
},
["Südinseleistee"] = {
88044,
},
["Zart gekochte Schildkröte"] = {
88046,
},
["Weißfinnengumbo"] = {
88047,
},
["Aufgemöbelte Elitesoldatenuniform"] = {
88236,
},
["Honig stehlen"] = {
88254,
},
["Zwielichttripetrizin erschaffen"] = {
88259,
},
["Verzauberter Wichtelsack"] = {
88354,
},
["Vulkansteindrache"] = {
88331,
},
["Drache des Ostwinds"] = {
88335,
},
["Teleport: Tol Barad"] = {
89597,
89598,
},
["Ofenflasche füllen"] = {
88418,
},
["Magnetisierter Schrottsammler"] = {
88434,
},
["Verschoben"] = {
88438,
},
["Ködern"] = {
88449,
123799,
},
["SchrEIS-Kryokanone"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Ernten"] = {
474631,
},
["Geweihter Tripetrizin"] = {
88547,
},
["Truhe der Zwielichtkarawane öffnen"] = {
88553,
},
["Heu verbrennen"] = {
88646,
},
["Schlitzer von Tichondrius"] = {
88697,
},
["Tarngrün"] = {
88728,
},
["Phosphorsteindrache"] = {
88718,
},
["Drache des Westwinds"] = {
88741,
},
["Drache des Nordwinds"] = {
88742,
},
["Drache des Südwinds"] = {
88744,
},
["Vitriolsteindrache"] = {
88746,
},
["Wildpilz"] = {
361724,
},
["Braunes Reitkamel"] = {
88748,
},
["Hellbraunes Reitkamel"] = {
88749,
},
["Graues Reitkamel"] = {
88750,
},
["Bollwerksverkleidung"] = {
88796,
},
["Gift entziehen"] = {
88882,
},
["Wyrmjägerhaken"] = {
88914,
},
["Elementarer Nullifizierer"] = {
88928,
},
["Geisterreich"] = {
188023,
},
["Läuterndes Licht"] = {
88983,
},
["Dunkler Phönix"] = {
88990,
},
["Flamme der Mutter"] = {
89008,
},
["Dunkles Phönixküken"] = {
89039,
},
["Alexstraszas Träne"] = {
89040,
},
["Suchscheinwerfer von Tol Barad"] = {
89054,
},
["Baradinheiltrank"] = {
89078,
},
["Baradinmanatrank"] = {
89083,
},
["Vulkan"] = {
89088,
},
["Schaufel"] = {
89089,
},
["7. Gildenbankplatz"] = {
89145,
},
["8. Gildenbankplatz"] = {
89146,
},
["Sündschwelgers Augenbinde"] = {
89151,
},
["Mächtiges Erdbeben"] = {
89181,
},
["Schwarzfelsverkleidung"] = {
89261,
},
["Gesättigt"] = {
1239149,
},
["Ohrmarke zeigen"] = {
89297,
},
["Kugel der Sterne"] = {
89314,
},
["Pergament wiederherstellen"] = {
89375,
},
["Mondbrunnenwasser ausgießen"] = {
89406,
},
["Hammer!"] = {
89431,
},
["Rasiermesserscharfer Skorpidstachel"] = {
89447,
},
["Rostbergmöwe"] = {
89472,
},
["Horn der Rufer"] = {
89477,
},
["Schlachtstandarte der Gilde"] = {
89479,
90626,
90628,
90631,
90632,
90633,
},
["Tragbare Drachenfaust"] = {
89557,
},
["Disziplinarknüppel des Schwarzfels"] = {
89562,
},
["Bandage von Tol Barad"] = {
89595,
},
["Regenbogen hervorrufen"] = {
89622,
132610,
},
["Ganz großer Knaller"] = {
89637,
},
["Gürteltierjunges"] = {
89670,
},
["Worgsäge"] = {
89776,
},
["Buch des Schattenhammers verbrennen"] = {
89777,
},
["Meteorsplitter"] = {
245729,
265353,
},
["Megaleuchtfeuer"] = {
89809,
},
["Helculars Rute"] = {
89821,
},
["Ölballon einsammeln"] = {
89822,
},
["Ölschredder"] = {
89828,
},
["Belobigungsabzeichen der Wächter von Baradin"] = {
89835,
},
["Belobigungsabzeichen von Höllschreis Hand"] = {
89836,
},
["Atem des Cenarius"] = {
89914,
},
["Unbezähmbar"] = {
108007,
109785,
109786,
},
["Ruf des roten Drachenschwarms"] = {
90079,
},
["Irrwisch fangen"] = {
90114,
90156,
},
["Tuch der Schöpfer"] = {
90139,
},
["Send Event 27246"] = {
90283,
},
["Brandwache befreien"] = {
90292,
},
["Geistwandeln"] = {
289849,
},
["Waffe zerstören"] = {
90332,
},
["Kornvorrat vergiften"] = {
90417,
},
["Steigende Flut"] = {
278713,
},
["Aufziehgnom"] = {
90523,
},
["Goldkönig"] = {
90621,
},
["Fuchswelpe"] = {
90637,
},
["Morgenabends Segen"] = {
90679,
},
["Schlachtstandarte der Wächter von Baradin"] = {
90687,
},
["Schlachtstandarte von Höllschreis Hand"] = {
90688,
},
["Verderbnis läutern"] = {
196669,
262558,
},
["Gedankenfiederer"] = {
90842,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Ruf der Banshee"] = {
90976,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
},
["Geisterstundenglas"] = {
90888,
},
["Furor der Irdenen"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Kuss des Todes"] = {
336133,
},
["Finsternisranken"] = {
90899,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Tote Winde"] = {
90986,
},
["Ankunft der Naaru"] = {
91752,
},
["Crescendo des Leidens"] = {
91003,
},
["Gesang der Trauer"] = {
90998,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Seelenkraft"] = {
91019,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Urteil des Herzens"] = {
91041,
92328,
},
["Mau'ari beschwören"] = {
91073,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Goblinische Hosentaschenbombe platzieren"] = {
91085,
},
["Leviathan"] = {
91135,
179830,
},
["Weisheit des Leviathans"] = {
91136,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Läuternde Tränen"] = {
91140,
},
["Regengesang"] = {
91144,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Wache Seele"] = {
91155,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["Die Tochter des Gastwirts"] = {
94719,
},
["Ehrenabzeichen von Ramkahen"] = {
91290,
},
["Eierschale"] = {
91296,
91308,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Blinder Fleck"] = {
91322,
92331,
},
["Schweres Haben"] = {
91336,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Segen des Gezeitenjägers"] = {
91340,
},
["Winzige Schieferspinne"] = {
91343,
},
["Kampf!"] = {
91344,
},
["Begünstigt"] = {
91345,
},
["Polarisierung"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Item - Proc Strength"] = {
91361,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Ermutigt"] = {
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Kampfstärke"] = {
91374,
91376,
},
["Wasser anbieten"] = {
91400,
},
["Totemüberladung"] = {
91647,
},
["Quell des Wissens"] = {
91743,
},
["Windspiel"] = {
91749,
},
["Den Segen des Alten Gottes empfangen"] = {
91754,
},
["Flüstern"] = {
91756,
},
["Transformation durchleben"] = {
91760,
},
["Irrwischgestalt"] = {
91771,
},
["Flintlockes Sprengstoff platzieren"] = {
91787,
},
["Freude des Sieges"] = {
91828,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Geschmiedeter Furor"] = {
91836,
},
["Ping Signal Flare"] = {
91957,
},
["Tickers Sprengstoff platzieren"] = {
91976,
},
["Cancel Trap Aura"] = {
92028,
},
["Macht des Fokus"] = {
92045,
},
["Letzter Schlüssel"] = {
92093,
},
["Item - Proc Agility"] = {
92070,
126552,
138700,
146309,
146311,
148895,
148904,
226990,
},
["Geschickt"] = {
92071,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Gunst des Herolds"] = {
92088,
},
["Gunst"] = {
92090,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Gedankengeschwindigkeit"] = {
92098,
92099,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Enigma"] = {
92123,
},
["Feuriges Schlitzen"] = {
1249338,
},
["Skarabäussturm"] = {
92146,
},
["Ultramarinblaue Qirajipanzerdrohne"] = {
92155,
},
["Mental vorbereitet"] = {
92162,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Gehärteter Panzer"] = {
129787,
},
["Carzinisierungsanpassung"] = {
92175,
},
["Bleiplatten"] = {
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Unglaubliche Seelenstärke"] = {
92186,
92187,
1256126,
},
["Klingenmeister"] = {
92199,
92200,
},
["Duellant"] = {
92207,
},
["Item - Proc Dodge"] = {
92209,
},
["Erinnerung an die Unverwundbarkeit"] = {
92213,
92357,
},
["Abbild der Unsterblichkeit"] = {
92222,
},
["Spektralross"] = {
92231,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Dichtungsband"] = {
92245,
},
["Item - Collecting Mana"] = {
92272,
},
["Notfallpoolpony"] = {
92317,
},
["Gefallenen Fußsoldaten beschwören"] = {
92336,
},
["Gefallenen Grunzer beschwören"] = {
92337,
},
["Gildenpage"] = {
92395,
92396,
},
["Gildenherold"] = {
92397,
92398,
},
["Schlachtzugskessel"] = {
92643,
92649,
},
["Großer Schlachtzugskessel"] = {
92688,
92712,
},
["Fläschchen des Schlachtzugs"] = {
92679,
},
["Rickets Ticker platzieren"] = {
92786,
},
["Bürgi Schwarzherzens Hübscher Hut"] = {
93095,
},
["Umarmung des Lichts"] = {
95216,
},
["Kampf gegen Windmühlen"] = {
93225,
},
["Letzter Atemzug"] = {
93229,
},
["Horn des Verräters"] = {
93248,
},
["Sandsteindrache"] = {
93326,
},
["Phiole der Sande"] = {
93328,
},
["Frostwirbel"] = {
159904,
},
["Champion von Ramkahen"] = {
93337,
},
["Champion des Irdenen Rings"] = {
93339,
},
["Champion der Wächter des Hyjal"] = {
93341,
},
["Champion von Therazane"] = {
93347,
},
["Champion des Wildhammerklans"] = {
93368,
},
["Tesserakt schließen"] = {
93392,
},
["Update Zone Auras"] = {
93425,
344479,
},
["Zurück zu Haleh"] = {
93445,
},
["Landros XT der Kleine"] = {
93624,
},
["Hinrichtungsaufschub"] = {
96988,
97145,
},
["Sande der Zeit"] = {
225124,
246822,
246874,
},
["Scheckiger Drache"] = {
93623,
},
["Finsteres Lagerfeuer"] = {
93636,
},
["Vernichter der Kor'kron"] = {
93644,
},
["Maderich"] = {
93739,
},
["Lunks Dank"] = {
93749,
},
["Sullahs Pygmäenpferch"] = {
93753,
},
["Hyänenköder"] = {
93770,
},
["Blickwinkel ausgleichen"] = {
93773,
},
["Landekissen"] = {
93791,
},
["Champion von Sturmwind"] = {
93795,
},
["Champion von Eisenschmiede"] = {
93805,
},
["Champion von Darnassus"] = {
93806,
},
["Regenbogengenerator"] = {
203534,
},
["Champion der Exodar"] = {
93811,
},
["Winzige Flammenfliege"] = {
93813,
},
["Blubb"] = {
93815,
412389,
},
["Champion von Gilneas"] = {
93816,
},
["Finchen die Schnecke"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Champion von Gnomeregan"] = {
93821,
},
["Singende Sonnenblume"] = {
93823,
},
["Champion von Orgrimmar"] = {
93825,
},
["Champion der Dunkelspeere"] = {
93827,
},
["Champion von Silbermond"] = {
93828,
},
["Champion des Bilgewasserkartells"] = {
93830,
},
["Verzauberte Laterne"] = {
93836,
93841,
},
["Wunderlampe"] = {
93837,
93843,
},
["Elementiumgeode"] = {
93838,
},
["Update Zone Auras and Phase Shift"] = {
105815,
},
["Dummy Self"] = {
294870,
},
["Todesflosse"] = {
94070,
},
["Champion des Drachenmalklans"] = {
94158,
},
["Fläschchen des fließenden Wassers"] = {
94160,
},
["Place Swoop Egg"] = {
94215,
},
["Kamel fesseln"] = {
94428,
},
["Champion von Unterstadt"] = {
94462,
},
["Champion von Donnerfels"] = {
94463,
},
["Elektrostatischer Kondensator"] = {
94559,
},
["Schwerttanz"] = {
94690,
},
["Elementiumbauchschlitzer"] = {
94718,
},
["Geschmiedeter Elementiumwillensbrecher"] = {
94732,
},
["Gebräu des Feuerfürsten"] = {
94826,
},
["Egg Disguise"] = {
95035,
},
["Blick hinter den Horizont"] = {
95061,
},
["Rheas Kind"] = {
95185,
},
["Knobelzangs Schrumpfer"] = {
95227,
},
["+3 Bergbau"] = {
95521,
},
["Säule des Lichts"] = {
147974,
},
["Increased Fear Break Threshold"] = {
95677,
},
["In dunkelster Nacht"] = {
95678,
127890,
},
["Eigenwilliger Gluttopas"] = {
95754,
},
["Transparenter Gluttopas"] = {
95755,
},
["Prunkvoller Gluttopas"] = {
95756,
},
["Mondkinküken"] = {
95786,
95909,
247429,
},
["Mini-Ragnaros"] = {
95787,
},
["Bonbonreiniger"] = {
95853,
},
["Versunkene Kiste der Horde öffnen"] = {
95864,
},
["Blitz in der Flasche"] = {
95870,
268544,
},
["Meteormagnet"] = {
95871,
},
["Unvergängliche Flammen"] = {
95872,
},
["Sengende Worte"] = {
95874,
235007,
},
["Herzfunken"] = {
95875,
},
["La-Las Lied"] = {
95877,
},
["Magen des Verschlingers"] = {
95879,
},
["Uhr des Abgesandten"] = {
95880,
},
["Omarions Gabe"] = {
95881,
},
["Unterfürstenmandibula"] = {
95882,
},
["Cancel See Invis"] = {
99648,
},
["Löschmittel"] = {
95964,
96022,
},
["Wintersäblerjunges füttern"] = {
95968,
95994,
},
["Wintersäblerjunges beschwören"] = {
95971,
},
["+12 Angelfertigkeit"] = {
96043,
},
["Wintersäblerspielzeug zusammensetzen"] = {
96048,
},
["Wintersäblerspielzeug werfen"] = {
96059,
},
["Gefüttert"] = {
96087,
123803,
},
["Öl absaugen"] = {
96107,
},
["Lebensrettende Vorrichtung aufstellen"] = {
96125,
},
["Schmurgelnde Murgelschnauze"] = {
96133,
},
["Reichweitenerhöhung von Wurzeln"] = {
96148,
},
["Verderbte Eierschale"] = {
96173,
},
["Lebhafter Traumsmaragd"] = {
96226,
},
["Große Inschrift der boshaften Intelligenz"] = {
96249,
},
["Große Inschrift der boshaften Stärke"] = {
96250,
},
["Große Inschrift der boshaften Beweglichkeit"] = {
96251,
},
["Lebhafter Alchemistenstein"] = {
370677,
375626,
},
["Agiler Irrlichtdiamant"] = {
96255,
},
["Widerscheinender Irrlichtdiamant"] = {
96256,
},
["Brennender Irrlichtdiamant"] = {
96257,
},
["+1 Angelfertigkeit"] = {
96285,
},
["Verstärkte Angelschnur"] = {
96286,
},
["Kalythas Spukmedaillon"] = {
96312,
},
["Ruhestein des Helden"] = {
96333,
},
["Ruhestein des Veteranen"] = {
96334,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Feuerfeste Zügel"] = {
96354,
},
["Quest starten"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279477,
279521,
286356,
286414,
286670,
286757,
287033,
287115,
},
["Gepanzerter Razzashiraptor"] = {
96491,
},
["Schneller zulianischer Panther"] = {
96499,
},
["Drachenfalke der Amani"] = {
96503,
},
["Schlangenaugen"] = {
275846,
},
["Pantherjunges"] = {
96571,
},
["Geisterwelt"] = {
155161,
},
["Gift werfen"] = {
196039,
},
["Landros Lichling"] = {
96817,
},
["Nachtsäblerjunges"] = {
96819,
},
["Doppelpack Papierdrachen benutzen"] = {
96864,
97584,
},
["Federgewicht"] = {
96879,
97117,
},
["Zünglein an der Waage"] = {
96880,
},
["Wechselimpulsblitzkondensator"] = {
96887,
97119,
},
["Hungerleider"] = {
96910,
97126,
},
["Toogas Panzer"] = {
96919,
},
["Apparat von Khaz'goroth"] = {
96924,
},
["Segen von Khaz'goroth"] = {
96934,
97127,
},
["Drohendes Schicksal"] = {
96947,
97130,
},
["Nekromantischer Fokus"] = {
96963,
97132,
},
["Auge der lodernden Kraft"] = {
96967,
97137,
},
["Matrixrestabilisator"] = {
96976,
97138,
},
["Gefäß der Beschleunigung"] = {
96981,
97143,
},
["Mal des Feuerfürsten"] = {
97007,
97146,
},
["Feurige Quintessenz"] = {
97008,
97176,
},
["Uraltes versteinertes Samenkorn"] = {
97009,
97177,
},
["Essenz der ewigen Flamme"] = {
97010,
97179,
},
["Stab des Wächters"] = {
97012,
},
["Kältekegel essen"] = {
97020,
97602,
},
["Weibliche Blutelfenmaske"] = {
97026,
},
["Männliche Blutelfenmaske"] = {
97030,
},
["Weibliche Draeneimaske"] = {
97033,
},
["Männliche Draeneimaske"] = {
97034,
},
["Weibliche Zwergenmaske"] = {
97035,
},
["Männliche Zwergenmaske"] = {
97054,
},
["Weibliche Gnomenmaske"] = {
97055,
},
["Männliche Gnomenmaske"] = {
97056,
},
["Weibliche Goblinmaske"] = {
97057,
},
["Männliche Goblinmaske"] = {
97058,
},
["Weibliche Menschenmaske"] = {
97059,
},
["Männliche Menschenmaske"] = {
97061,
},
["Weibliche Nachtelfenmaske"] = {
97062,
},
["Männliche Nachtelfenmaske"] = {
97063,
},
["Weibliche Orcmaske"] = {
97096,
},
["Männliche Orcmaske"] = {
97097,
},
["Weibliche Taurenmaske"] = {
97107,
},
["Männliche Taurenmaske"] = {
97108,
},
["Weibliche Trollmaske"] = {
97109,
},
["Männliche Trollmaske"] = {
97111,
},
["Weibliche Untotenmaske"] = {
97112,
},
["Männliche Untotenmaske"] = {
97113,
},
["Weibliche Worgenmaske"] = {
97115,
},
["Männliche Worgenmaske"] = {
97116,
},
["Weibliche Murlocmaske"] = {
97150,
},
["Männliche Murlocmaske"] = {
97159,
},
["Weibliche Nagamaske"] = {
97162,
},
["Männliche Nagamaske"] = {
97163,
},
["Weibliche Ogermaske"] = {
97165,
},
["Männliche Ogermaske"] = {
97166,
},
["Weibliche Vrykulmaske"] = {
97167,
},
["Männliche Vrykulmaske"] = {
97169,
},
["Federkiel der Vogelkönigin"] = {
97241,
97324,
},
["Gildenchampion"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Hippogryph des Flammenschutzes"] = {
97359,
},
["Anbindepfosten des Kampftrupps"] = {
97394,
},
["Reinblut-Feuerfalke"] = {
97493,
},
["Teufelsfeuerfalke"] = {
97501,
},
["Segen von Aessina"] = {
97517,
},
["Katzengold"] = {
97555,
},
["Verderbter Feuerfalke"] = {
97560,
},
["Wilder Raptor"] = {
97581,
},
["Winterquelljunges"] = {
97638,
},
["Verzauberte Salbe"] = {
97670,
},
["Zeitloses Auge"] = {
97708,
},
["Schmetterschwanzjunges"] = {
97779,
},
["Leuchtpistole"] = {
230007,
230342,
268951,
},
["Leerenberührt"] = {
1264426,
1284260,
},
["[DND] Ring Master"] = {
97866,
},
["Beinchen"] = {
98079,
},
["Ratte werfen"] = {
98181,
},
["Kampfbär der Amani"] = {
98204,
},
["Hat Ratte"] = {
98208,
},
["Rattenköder"] = {
157933,
},
["Die bittere Pille"] = {
98261,
},
["Brennender Hunger"] = {
364454,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Abgetrennter Azurflossenkopf"] = {
98414,
},
["Trinkhorn der Vrykul"] = {
98444,
},
["In Bernstein eingeschlossen"] = {
98445,
},
["Heimgesuchte Kriegstrommel"] = {
98447,
},
["Tholos Thermometer"] = {
98511,
},
["Pterrordaxjunges"] = {
98571,
},
["Voodoostatuette"] = {
98587,
},
["Netherschwingenessenz sammeln"] = {
98592,
},
["Teuflische Wut"] = {
225141,
},
["Vogelpikser"] = {
98628,
},
["Ei eines Feuerfalken"] = {
98638,
},
["Zwitschernde Kiste"] = {
98681,
},
["Beruhigtes Seepferdchen"] = {
98718,
},
["Geflügelter Wächter"] = {
98727,
},
["Wächterjunges"] = {
98736,
},
["Angelschwimmer aus Glas"] = {
98849,
},
["Band des Bestrafers"] = {
98921,
},
["Rauchgranate"] = {
162334,
},
["Flamme"] = {
266949,
},
["Knisternde Flamme"] = {
219832,
},
["Grünen Ballon beschwören"] = {
99104,
},
["Kauterisierende Flamme"] = {
405068,
405098,
},
["Gelben Ballon beschwören"] = {
99159,
},
["Klebriges Gespinst"] = {
341750,
},
["Druide der Flamme"] = {
99245,
99246,
},
["Geschmolzener Brocken"] = {
402380,
402436,
402442,
402449,
},
["Seidenraupe füttern"] = {
99294,
},
["Tür zerschmettern"] = {
313978,
},
["Rippchen darbieten"] = {
99307,
},
["Rippchen kochen"] = {
99309,
},
["Leichenwurmköder"] = {
99315,
},
["Riesigen Wels filetieren"] = {
99334,
},
["Zwielichtwiederherstellung"] = {
339547,
},
["Den jungen Eisenkiefer ausstellen"] = {
99429,
},
["Squirky füttern"] = {
99431,
},
["Grimnurs Köder"] = {
99435,
},
["Blinden Höhlenfisch filetieren"] = {
99438,
},
["Ewige Elementiumhandschützer"] = {
99440,
},
["Stulpen der heiligen Flamme"] = {
99441,
},
["Drachenfeuerhandschuhe"] = {
99443,
},
["Handschuhe der gnadenlosen Flammen"] = {
99445,
},
["Klauen des Bösen"] = {
99446,
},
["Himmlische Handschuhe des Mondes"] = {
99447,
},
["Griffe der veränderten Realität"] = {
99448,
},
["Don Tayos Infernofäustlinge"] = {
99449,
},
["Kriegsstiefel der mächtigen Fürsten"] = {
99452,
},
["Gespiegelte Stiefel"] = {
99453,
},
["Funkengeschmiedete Elementiumstiefel"] = {
99454,
},
["Irdene Schuppensabatons"] = {
99455,
},
["Fußwickel des unterdrückten Feuers"] = {
99456,
},
["Treter des Kunsthandwerks"] = {
99457,
},
["Ätherische Pfadgänger"] = {
99458,
},
["Endlose Traumwandler"] = {
99459,
},
["Stiefel der schwarzen Flamme"] = {
99460,
},
["Gnomischen Köder-o-Matik erschaffen"] = {
99474,
},
["Rationen anbieten"] = {
99479,
},
["Mulgore-Kienapfel öffnen"] = {
99500,
},
["Frosch werfen"] = {
99508,
},
["Anwesenheit der Allianz vortäuschen"] = {
99511,
},
["Gewürzbrot aus Mulgore backen"] = {
99512,
},
["Cenariusjungtier"] = {
99578,
},
["Flintlockes Holzhacker"] = {
99623,
100587,
},
["Gehirnsplitter"] = {
99652,
},
["Meisterhafte Elementiumzauberklinge"] = {
99653,
},
["Lichtgeschmiedeter Elementiumhammer"] = {
99654,
},
["Skalpschneide mit Elementiumklinge"] = {
99655,
},
["Pyriumzauberschutz"] = {
99656,
},
["Unzerstörbarer Wächter"] = {
99657,
},
["Meisterhafte Elementiumtodesklinge"] = {
99658,
},
["Pilzstuhl"] = {
99659,
},
["Ernter des Hexenjägers"] = {
99660,
},
["Hyjalbärenjunges"] = {
99663,
},
["Purpurpeitscher"] = {
99668,
},
["Essenszeit"] = {
335105,
},
["Mylunes Ruf"] = {
99732,
},
["Kleiner Weidenmann"] = {
99767,
},
["Baumstammwurf"] = {
99915,
193346,
203689,
400788,
},
["Schattentor"] = {
441570,
441571,
},
["Gruselkürbiskostüm"] = {
99976,
},
["Berstling"] = {
131650,
},
["Trampolin"] = {
99985,
},
["Pumped Up Aura"] = {
100309,
},
["Katzenfamiliar"] = {
100330,
},
["Boshaftes Schlachtross"] = {
100332,
},
["Boshafter Kriegswolf"] = {
100333,
},
["Frostliches Lied"] = {
100343,
},
["Reichhaltige Nahrung"] = {
100365,
100374,
100376,
100379,
},
["Mondbrunnen beschwören"] = {
100612,
},
["Glanzloser Pyropanzerfokus"] = {
100463,
},
["Glanzloser Rhyolithfokus"] = {
100464,
},
["Glanzloser Chitinfokus"] = {
100465,
},
["Glanzloser Glutsteinfokus"] = {
100466,
},
["Glanzlosen Rhyolithfokus aufstellen"] = {
100475,
},
["Glanzlosen Glutsteinfokus aufstellen"] = {
100488,
},
["Glanzlosen Chitinfokus aufstellen"] = {
100489,
},
["Glanzlosen Pyropanzerfokus aufstellen"] = {
100491,
},
["Feuerportal öffnen"] = {
100528,
101067,
101068,
101069,
},
["Klein Tarecgosa"] = {
100576,
},
["Ranzen des königlichen Skribenten"] = {
100583,
},
["Luxuriöse Edelsteintasche aus Seide"] = {
100585,
},
["Dreifach verstärkte Bergbautasche"] = {
100586,
},
["Unheimliche Kiste"] = {
100684,
},
["Atombetriebener Lochstanzer"] = {
100687,
},
["Weapon Pickup Credit"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Empfehlungsschreiben aus Gilneas"] = {
100764,
},
["Bilgewässer Empfehlungsschreiben"] = {
100765,
},
["Trophäensammler"] = {
100775,
},
["Master Whisper Aura"] = {
100785,
},
["Master Whisper Aura II"] = {
100873,
},
["Der 8. Geburtstag von WoW"] = {
100951,
},
["Fässchenpony"] = {
100959,
},
["Nüsschen"] = {
100970,
},
["Zorn von Tarecgosa"] = {
101056,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Leyaras Medaillon"] = {
101184,
},
["Zwielichtdrache des boshaften Gladiators"] = {
101282,
},
["Prächtiger Kaliri"] = {
101424,
},
["Spritzendes Wasser beschwören"] = {
101492,
},
["Purpurkugelfisch"] = {
101493,
},
["Seestern werfen"] = {
101498,
},
["Wurfseestern erschaffen"] = {
101500,
},
["Geladene Schläge"] = {
101515,
},
["Flammenkralle von Alysrazar"] = {
101542,
},
["Fliegender Schlangentritt"] = {
373231,
397680,
397683,
397686,
},
["Schneller Strandschreiter"] = {
101573,
},
["Enjoying A Cold One"] = {
101582,
},
["Trampolin MII"] = {
101586,
},
["Drachenbalgbeinrüstung"] = {
101598,
101599,
},
["Murkablo"] = {
101606,
},
["Hau-den-Gnoll!"] = {
101612,
},
["Tarecgosas Abbild"] = {
101641,
407555,
},
["Ringwurf"] = {
102058,
},
["Dunkelmond-Affe"] = {
101733,
},
["Massiver Tiefenheim-Iolith"] = {
101735,
},
["Stürmischer Tiefenheim-Iolith"] = {
101740,
},
["Funkelnder Tiefenheim-Iolith"] = {
101741,
},
["Gediegener Tiefenheim-Iolith"] = {
101742,
},
["Nebliger Elfenperidot"] = {
101743,
},
["Stechender Elfenperidot"] = {
101744,
},
["Blitzender Elfenperidot"] = {
101745,
},
["Elfenperidot des Mentors"] = {
101746,
},
["Energieerfüllter Elfenperidot"] = {
101747,
},
["Meditativer Elfenperidot"] = {
101748,
},
["Ausbalancierter Elfenperidot"] = {
101749,
},
["Lebhafter Elfenperidot"] = {
101750,
},
["Trüber Elfenperidot"] = {
101751,
},
["Strahlender Elfenperidot"] = {
101752,
},
["Zerschmetterter Elfenperidot"] = {
101753,
},
["Geladener Elfenperidot"] = {
101754,
},
["Gezackter Elfenperidot"] = {
101755,
},
["Majestätischer Elfenperidot"] = {
101756,
},
["Kraftvoller Elfenperidot"] = {
101757,
},
["Geschickter Elfenperidot"] = {
101758,
},
["Imposanter Elfenperidot"] = {
101759,
},
["Beständiger Elfenperidot"] = {
101760,
},
["Tödliche Lavakoralle"] = {
101761,
},
["Listige Lavakoralle"] = {
101762,
},
["Machtvolle Lavakoralle"] = {
101763,
},
["Gravierte Lavakoralle"] = {
101764,
},
["Polierte Lavakoralle"] = {
101765,
},
["Resolute Lavakoralle"] = {
101766,
},
["Bruchfeste Lavakoralle"] = {
101767,
},
["Lavakoralle des Champions"] = {
101768,
},
["Gewandte Lavakoralle"] = {
101769,
},
["Tückische Lavakoralle"] = {
101770,
},
["Tollkühne Lavakoralle"] = {
101771,
},
["Wilde Lavakoralle"] = {
101772,
},
["Versierte Lavakoralle"] = {
101773,
},
["Schneidende Lavakoralle"] = {
101774,
},
["Kunstvolle Lavakoralle"] = {
101775,
},
["Ausgezeichnete Lavakoralle"] = {
101776,
},
["Fachkundige Lavakoralle"] = {
101777,
},
["Transparente Lavakoralle"] = {
101778,
},
["Glasige Lavakoralle"] = {
101779,
},
["Eigenwillige Lavakoralle"] = {
101780,
},
["Herrliche Lavakoralle"] = {
101781,
},
["Prunkvolle Lavakoralle"] = {
101782,
},
["Glitzernder Schattenspinell"] = {
101783,
},
["Akkurater Schattenspinell"] = {
101784,
},
["Verschleierter Schattenspinell"] = {
101785,
},
["Fixierender Schattenspinell"] = {
101786,
},
["Geätzter Schattenspinell"] = {
101787,
},
["Geheimnisvoller Schattenspinell"] = {
101788,
},
["Geläuterter Schattenspinell"] = {
101789,
},
["Veränderlicher Schattenspinell"] = {
101790,
},
["Schattenspinell des Wächters"] = {
101791,
},
["Zeitloser Schattenspinell"] = {
101792,
},
["Schattenspinell des Verteidigers"] = {
101793,
},
["Stattlicher Schattenspinell"] = {
101794,
},
["Feingeschliffener Königinnengranat"] = {
101795,
},
["Präziser Königinnengranat"] = {
101796,
},
["Glänzender Königinnengranat"] = {
101797,
},
["Scheinender Königinnengranat"] = {
101798,
},
["Klobiger Königinnengranat"] = {
101799,
},
["Glatte Lichtgemme"] = {
101800,
},
["Fragile Lichtgemme"] = {
101801,
},
["Spiegelnde Lichtgemme"] = {
101802,
},
["Frakturierte Lichtgemme"] = {
101803,
},
["Mystische Lichtgemme"] = {
101804,
},
["Foliant der Entdeckung"] = {
101805,
},
["Zwielichtdrache des ruchlosen Gladiators"] = {
101821,
},
["Beschädigten Dampfpanzer reparieren"] = {
101838,
},
["Hufeisen erschaffen"] = {
101845,
},
["Baby beschlagen"] = {
101847,
},
["Exotische Kräuter mahlen"] = {
101863,
},
["Sayges Horoskop niederschreiben"] = {
101868,
},
["Preis des Dunkelmond-Jahrmarkts herstellen"] = {
101874,
},
["Verletzten Schausteller heilen"] = {
101883,
},
["Hosen des Weltenheilers"] = {
101920,
},
["Beinwickel des Lavabebens"] = {
101921,
},
["Traumwickel des Lichts"] = {
101922,
},
["Armschienen der uneroberten Macht"] = {
101923,
},
["Pyriumbeinplatten des geläuterten Bösen"] = {
101924,
},
["Beinplatten des unaufhaltsamen Zerstörers"] = {
101925,
},
["Grundstein des Mutes"] = {
101928,
},
["Armschienen des Seelenretters"] = {
101929,
},
["Armschienen der zerstörerischen Stärke"] = {
101931,
},
["Handgelenkplatten der Titanenwache"] = {
101932,
},
["Gamaschen des Champions der Natur"] = {
101933,
},
["Todesschuppengamaschen"] = {
101934,
},
["Klingenschattengamaschen"] = {
101935,
},
["Gamaschen der zerrissenen Erde"] = {
101936,
},
["Armschienen der fließenden Ruhe"] = {
101937,
},
["Donnernde Todesschuppenhandgelenksschützer"] = {
101939,
},
["Klingenschattenhandgelenksschützer"] = {
101940,
},
["Armschienen des Zielsuchers"] = {
101941,
},
["Allianzballon"] = {
101986,
},
["Mondbeerenfizz mixen"] = {
101988,
},
["Hordenballon"] = {
101989,
},
["Dunkelmond-Banner aufstellen"] = {
101992,
},
["Banner des Dunkelmond-Jahrmarkts herstellen"] = {
101993,
},
["Frösche panieren"] = {
102050,
},
["Knusperfrosch braten"] = {
102053,
},
["Lebendige Luft beschwören"] = {
106299,
},
["Glitzernden 'Edelstein' erschaffen"] = {
102221,
},
["Elektrischer Schock"] = {
450902,
},
["Grausiger Grell"] = {
102317,
},
["Markiert!"] = {
264919,
},
["Schneller Waldschreiter"] = {
102346,
},
["Schneller Frühlingsschreiter"] = {
102349,
},
["Schneller Blumenstrauß"] = {
102350,
},
["Sandskarabäus"] = {
102353,
},
["Rotes Ogermagierkostüm"] = {
102362,
},
["Sarkophagattrappe"] = {
102365,
},
["Nebelberührtes Leder"] = {
102366,
},
["Apfelmost speien"] = {
102375,
},
["Himmlische Führung"] = {
309627,
},
["Weißes Reitkamel"] = {
102488,
},
["Verderbter Hippogryph"] = {
102514,
},
["Die Flammen schüren"] = {
102522,
},
["Pfeil der Zeit"] = {
102658,
},
["Rosenkranz des Lichts"] = {
102661,
110008,
203691,
},
["Besudelte Gabe"] = {
102663,
109908,
},
["Varo'thens Brosche"] = {
102665,
},
["Schleier der Lügen"] = {
102666,
},
["Stärke des Mutes"] = {
102775,
},
["Wendigkeit der Schlange"] = {
102778,
},
["Meisterschaft der Gewandtheit"] = {
102776,
},
["Beweglichkeit des Tigers"] = {
102743,
},
["Tempo des Mungos"] = {
102745,
102777,
},
["Geist der Weisheit"] = {
102780,
},
["Intellekt des Weisen"] = {
102779,
},
["Todesschwinges Verderbnis"] = {
102797,
},
["In der Krawallgrube"] = {
102953,
},
["Dunkelmond-Schildkröte"] = {
103074,
},
["Dunkelmond-Ballon"] = {
103076,
140218,
},
["Absorbieren"] = {
181068,
280636,
290822,
291566,
},
["Dunkelmond-Tanzbär"] = {
103081,
},
["Den Wassergeist hervorlocken"] = {
103116,
},
["Klumpi"] = {
103125,
},
["Fass füllen"] = {
103126,
396616,
396698,
396699,
},
["Bergpferd"] = {
103195,
},
["Schnelles Bergpferd"] = {
103196,
},
["Improvisierte Sprengladung beschwören"] = {
103205,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
},
["Drohnenspender aktivieren"] = {
103366,
},
["Dunkelmond-Panzer"] = {
103544,
},
["Dunkelmond-Zeppelin"] = {
103549,
},
["Seepony"] = {
103588,
},
["Geläutert"] = {
310362,
},
["Magiestoß"] = {
109888,
},
["Dunkelmond-Feuerwerk"] = {
103740,
},
["Ätherischen Splitter erschaffen"] = {
103850,
},
["Fessel aufschließen"] = {
103878,
103879,
103880,
},
["Heilendes Wasser"] = {
405097,
},
["Schädelherdplatte"] = {
103977,
},
["Mondlaterne"] = {
104047,
},
["Festliche Lampe"] = {
104049,
},
["Kiryns Gift werfen"] = {
104238,
},
["Sobering Herb Effect"] = {
104244,
},
["Gegrilltes Tigersteak"] = {
104298,
},
["Blütenfischfilet"] = {
104299,
},
["Rippchen mit schwarzem Pfeffer und Garnelen"] = {
104300,
},
["Gebratene Karotten"] = {
104301,
},
["Pfannengericht nach Vier-Winde-Art"] = {
104302,
},
["Küstennebelreisnudeln"] = {
104303,
},
["Verwirbelte Nebelsuppe"] = {
104304,
},
["Geschmorte Schildkröte"] = {
104305,
},
["Fischeintopf nach Moguart"] = {
104306,
},
["Garnelenklößchen"] = {
104307,
},
["Feuergeisterlachs"] = {
104308,
},
["Gedämpfte Krabbe à la Surprise"] = {
104309,
},
["Wildgeflügelbraten"] = {
104310,
},
["Zwillingsfischplatte"] = {
104311,
},
["Chun-Tian-Frühlingsrollen"] = {
104312,
},
["Erhebliches Ausweichen"] = {
104385,
},
["Erstklassige Intelligenz"] = {
104389,
},
["Erstklassige Rüstung"] = {
104392,
},
["Glorreiche Werte"] = {
104395,
},
["Überragender kritischer Trefferwert"] = {
104404,
},
["Große Präzision"] = {
104408,
},
["Pandarenpfoten"] = {
104414,
},
["Überragendes Tempo"] = {
104417,
},
["Erstklassige Stärke"] = {
104419,
},
["Überragende Meisterschaft"] = {
104420,
},
["Windweise"] = {
104425,
},
["Jadegeist"] = {
104427,
},
["Elementarkraft"] = {
104430,
},
["Tanzender Stahl"] = {
104434,
},
["Koloss"] = {
104440,
},
["Flussgesang"] = {
104442,
},
["Entschlüsselung"] = {
104581,
},
["Ruf des Geistweisen"] = {
104596,
},
["Geisterflasche werfen"] = {
104737,
},
["Übles Gebräu"] = {
104895,
},
["Pandarenfestmahl"] = {
104958,
105190,
},
["Meditieren"] = {
104973,
},
["Rotes Pandalasso"] = {
104962,
},
["Elementar beschwören"] = {
267535,
},
["Wutentbrannter Hass"] = {
444410,
},
["Dunkelmond-Junges"] = {
105122,
},
["Spiegel der wahren Sicht"] = {
105147,
},
["Großes Pandarenfestmahl"] = {
105193,
105194,
},
["Hoch die Tassen"] = {
105222,
},
["Grüner Ballon"] = {
105228,
},
["Gelber Ballon"] = {
105229,
},
["Viehhüterlasso"] = {
105355,
},
["Schleife"] = {
452010,
},
["Orchideenläuterung"] = {
105383,
},
["Elektrifiziertes Öl"] = {
105406,
},
["Falle platzieren"] = {
105447,
189038,
},
["Kiste öffnen"] = {
105518,
332582,
},
["Lotussamen abgeben"] = {
105553,
},
["Meditativer Alchemistenstein"] = {
105574,
},
["Köstliches Gebräu"] = {
167982,
},
["Fläschchen des Alchemisten"] = {
105617,
},
["Fetischschamane"] = {
105633,
},
["Elixier der Mantis"] = {
105681,
},
["Elixier des verrückten Ho-zen"] = {
105682,
},
["Elixier der Waffentechnik"] = {
105683,
},
["Elixier der Stromschnellen"] = {
105684,
},
["Elixier des Friedens"] = {
105685,
},
["Elixier der Perfektion"] = {
105686,
},
["Elixier der Spiegel"] = {
105687,
},
["Elixier des Mönchs"] = {
105688,
},
["Fläschchen der Frühlingsblüten"] = {
105689,
},
["Fläschchen der Sommersonne"] = {
105691,
},
["Fläschchen der Herbstblätter"] = {
105693,
},
["Fläschchen der Erde"] = {
105694,
},
["Fläschchen der Winterkälte"] = {
105696,
},
["Biss des Shed-Ling"] = {
105697,
},
["Trank der Berge"] = {
105698,
},
["Trank des Fokus"] = {
105701,
},
["Trank der Jadeschlange"] = {
105702,
},
["Verjüngung des Alchemisten"] = {
105704,
},
["Trank der Mogukraft"] = {
105706,
},
["Dunkelwassertrank"] = {
105707,
},
["Flügel abtrennen"] = {
105759,
},
["Gestohlene Zeit"] = {
246834,
247006,
247007,
},
["Signal Flare Initialize"] = {
105960,
},
["Goblinangler werfen"] = {
105999,
},
["Nazgrims Grog"] = {
106243,
},
["Orange angemalte Rübe werfen"] = {
106263,
},
["Li Li's Day Off: Summon Li Li"] = {
106276,
},
["Sammelt schlammiges Wasser"] = {
106318,
},
["Dräuende Dunkelheit"] = {
1253327,
},
["Ergreifen"] = {
278104,
},
["Umarmung des Zerstörers"] = {
107082,
},
["Tyraels Streitross"] = {
107203,
},
["Energie entziehen"] = {
293024,
406981,
},
["Rollen"] = {
361138,
427026,
436457,
439082,
},
["Spektraler Greif"] = {
107516,
},
["Spektraler Windreiter"] = {
107517,
},
["Agiler Bergkristall"] = {
107753,
},
["Strenger Bergkristall"] = {
107754,
},
["Brennender Bergkristall"] = {
107756,
},
["Zerstörerischer Bergkristall"] = {
107757,
},
["Glühender Bergkristall"] = {
107758,
},
["Glimmender Bergkristall"] = {
107759,
},
["Rätselhafter Bergkristall"] = {
107760,
},
["Ewiger Bergkristall"] = {
107762,
},
["Graziler Bergkristall"] = {
107763,
},
["Einsamer Bergkristall"] = {
107764,
},
["Apathischer Bergkristall"] = {
107765,
},
["Mächtiger Bergkristall"] = {
107766,
},
["Widerscheinender Bergkristall"] = {
107767,
},
["Belebender Bergkristall"] = {
107768,
},
["Feuerwerk abfeuern"] = {
336211,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword"] = {
107810,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Item - Dragon Soul - Proc - Int Hit Dagger"] = {
107832,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H"] = {
107836,
},
["Lodernder Drache"] = {
107842,
},
["Zwielichtbote"] = {
107844,
},
["Erste Dame der Lebensbinderin"] = {
107845,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Agil"] = {
107947,
109714,
109715,
},
["Ultimative Kraft"] = {
107948,
109791,
109792,
},
["Titanische Stärke"] = {
107949,
109746,
109747,
},
["Flüchtig"] = {
107951,
109778,
109779,
},
["Item - Dragon Soul Stacking Agility Trinket"] = {
107961,
109718,
109720,
},
["Item - Dragon Soul Stacking Healer Trinket"] = {
107963,
109812,
109814,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["Wirbelnder Schlund"] = {
107998,
109753,
109755,
},
["In letzter Sekunde"] = {
108002,
109823,
109826,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Pflanzen gießen"] = {
108129,
},
["Blutschattens Griff"] = {
374050,
397268,
397269,
397270,
},
["Dunkler Pakt"] = {
441744,
441745,
},
["Verzweiflung"] = {
202863,
},
["Einbruch der Nacht"] = {
213782,
},
["Mottenkämpfer befreien"] = {
108811,
},
["Mantra werfen"] = {
108863,
},
["Pandarischer Drachling"] = {
109078,
},
["Fürst von Schmetternichs Todeszielfernrohr"] = {
109086,
},
["Verspiegeltes Zielfernrohr"] = {
109093,
},
["Pulverfass des Schlossermeisters"] = {
109094,
},
["G91-Landhai"] = {
124199,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Kochen"] = {
109659,
113957,
},
["Maske des Zweifels"] = {
109705,
148365,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword LFR"] = {
109839,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword Heroic"] = {
109841,
},
["Item - Dragon Soul - Proc - Int Versatile Staff LFR"] = {
109843,
},
["Item - Dragon Soul - Proc - Int Versatile Staff Heroic"] = {
109846,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H LFR"] = {
109848,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H Heroic"] = {
109850,
},
["Item - Dragon Soul - Proc - Int Hit Dagger LFR"] = {
109853,
},
["Item - Dragon Soul - Proc - Int Hit Dagger Heroic"] = {
109855,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun LFR"] = {
109857,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun Heroic"] = {
109859,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm LFR"] = {
109862,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm Heroic"] = {
109865,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe LFR"] = {
109866,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe Heroic"] = {
109873,
},
["Dunkelmond-Feuerwasser"] = {
109933,
185562,
},
["Kristalline Geode"] = {
109946,
},
["Elementiumüberzogene Geode"] = {
109947,
},
["Perfekte Geode"] = {
109948,
},
["Die Schatten erhellen"] = {
109954,
},
["Meisterhafter Grubenkämpfer"] = {
109996,
},
["Grubenkämpfer"] = {
109995,
},
["Flamme von Zhus Wacht"] = {
110027,
},
["Seele der Aspekte"] = {
110029,
},
["Experiment 12-B"] = {
110039,
},
["Herz der Aspekte"] = {
110051,
},
["Schatten des Zweifels"] = {
448934,
},
["Maske aufsetzen"] = {
110169,
110697,
115092,
},
["Seidenes Seil"] = {
110171,
},
["Schwere Klingen"] = {
110211,
},
["Mysterious Seed (DND)"] = {
110366,
},
["Fischadlerfederbürste erschaffen"] = {
110434,
},
["Barschwanstatmung"] = {
110450,
},
["Jungtier füttern"] = {
110455,
},
["Salzrückenfleisch erschaffen"] = {
110456,
},
["Schnappen"] = {
345669,
},
["Skurrile Totenkopfmaske"] = {
110648,
},
["Rückenwind"] = {
361149,
},
["Grünkohl pflanzen"] = {
111102,
},
["Rostige Gießkanne"] = {
111108,
251780,
},
["Eiswall"] = {
352278,
397239,
397240,
397241,
},
["Gesandten von Steinpflug wiederbeleben"] = {
111446,
},
["Schattenhaft"] = {
316646,
},
["Dämonisches Tor"] = {
113902,
},
["Geschenk geben"] = {
1249821,
},
["Erfrischendes Essen"] = {
111842,
},
["Tigerkartenset"] = {
111860,
},
["Ochsenkartenset"] = {
111868,
},
["Kranichkartenset"] = {
111876,
},
["Schlangenkartenset"] = {
111884,
},
["Pomerntefeuerwerk"] = {
111915,
},
["Jindujun"] = {
112660,
},
["Falkenschmaus"] = {
112792,
},
["Kochende Wut"] = {
112793,
278757,
},
["Auge der Legion"] = {
112994,
},
["Eimer mit fleischigem Hundefutter auskippen"] = {
113029,
},
["Geheime Inschrift der Schlangenperle"] = {
113044,
},
["Geheime Inschrift der Kranichschwinge"] = {
113045,
},
["Geheime Inschrift der Tigerklaue"] = {
113046,
},
["Geheime Inschrift des Tigerzahns"] = {
113047,
},
["Geheime Inschrift des Ochsenhorns"] = {
113048,
},
["Aspekt des Dämonenjägers"] = {
113095,
},
["Teufelsdrache"] = {
113120,
},
["Jadewolkenschlange"] = {
113199,
},
["Fetzen zusammenfügen"] = {
113282,
},
["Dit Da Jow"] = {
113285,
},
["Blendgranate"] = {
219679,
},
["Feuerwerk platzieren"] = {
113897,
},
["Qilenstatuette"] = {
130486,
},
["Anatomische Puppe"] = {
130505,
},
["Qu-Mo-Maske"] = {
114033,
},
["Aszendenz"] = {
455394,
458573,
463095,
},
["Gummitang"] = {
114060,
},
["Flag Tracking Quest"] = {
346867,
},
["Dunkelmond-Kaninchen"] = {
114090,
},
["Lernen"] = {
1295508,
},
["Erbstück platzieren"] = {
114245,
},
["Hund rufen"] = {
124927,
},
["Treantgestalt"] = {
114282,
},
["Pure Energie"] = {
114297,
},
["Leerententakel"] = {
189421,
250846,
},
["Sporen pflanzen"] = {
114430,
},
["Magenverstimmung kurieren"] = {
114450,
},
["Der Jutesegen"] = {
128081,
},
["Totem des Sturms"] = {
304673,
},
["Die Flamme des Meisters"] = {
114610,
},
["Jasminräucherwerk"] = {
114612,
},
["Silbersalbeiräucherwerk"] = {
114619,
127771,
},
["Waldheilmittel"] = {
114648,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Entweihtes Öl"] = {
127563,
},
["Zorn der Natur"] = {
354161,
364931,
423862,
},
["Makelloses Kranichei"] = {
115027,
},
["Öl anzapfen"] = {
115029,
},
["Reittiergestalt"] = {
210053,
},
["Ling-Tings Kräuterreise"] = {
115037,
},
["Kill Credit - Pristine Crane Egg"] = {
115044,
},
["Brennender Mut"] = {
115079,
},
["Ei legen"] = {
340188,
},
["Durchlöchern"] = {
277673,
},
["Simp-L-WAX-Grünkohl pflanzen"] = {
115347,
},
["Speerfischen"] = {
115369,
},
["Altmodisches Insektenvernichtungsmittel"] = {
115481,
},
["Explosives Fass"] = {
115550,
127858,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Zapfhahn freischalten"] = {
115732,
},
["Weisheit der Vier Winde"] = {
115913,
},
["Goblinangelbombe"] = {
116111,
},
["Grünkohlsamen auswerfen"] = {
116356,
},
["Meisterpflug"] = {
116357,
},
["Medaillon der zirpenden Grille"] = {
117652,
},
["Hainvipernmedaillon"] = {
117653,
},
["Korallnattermedaillon"] = {
117654,
},
["Flammenbräumedaillon"] = {
117655,
},
["Bernfliegengötze"] = {
117656,
},
["Seidenperlenemblem"] = {
117657,
},
["Spiegelschreiteremblem"] = {
117658,
},
["Sprossen des Lebens"] = {
117660,
},
["Nebeljadegötze"] = {
117661,
},
["Die Goldene Banane"] = {
116484,
},
["Flussklingenfalle anstoßen"] = {
116500,
},
["Push Daisy Aura"] = {
116684,
},
["Medaillon des Plünderers"] = {
116763,
},
["Emblem des Plünderers"] = {
116764,
},
["Medaille des Plünderers"] = {
116765,
},
["Insigne des Plünderers"] = {
116766,
},
["Abzeichen des Plünderers"] = {
116767,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["Kafa-Schub"] = {
117164,
},
["Fortschrittlicher Tieftauchhelm"] = {
117053,
},
["Dojani Eel Zap"] = {
117434,
},
["Pandarisches Heilgebräu"] = {
117472,
},
["Laubtatzengötze"] = {
117659,
},
["Azurblauer Wasserschreiter"] = {
118089,
},
["Feuer legen"] = {
118103,
},
["Schneelilienräucherwerk"] = {
127772,
},
["Perle werfen"] = {
118222,
},
["Grandy"] = {
118276,
},
["Totem der Harmonie platzieren"] = {
118330,
118527,
},
["Stachelschweinchen"] = {
118414,
},
["Eiskalte Winde"] = {
327364,
},
["Münze werfen"] = {
138170,
173930,
345053,
},
["Böser Blick"] = {
161940,
},
["Fleisch zu Stein"] = {
127249,
},
["Medaillon der Nebelinkarnation"] = {
118616,
},
["Blauspitzenmedaillon"] = {
118617,
},
["Honigdachsabzeichen"] = {
118618,
},
["Raufermedaillon"] = {
118619,
},
["Lichtungssängermedaillon"] = {
118620,
},
["Seidenbrutschnitzerei"] = {
118621,
},
["Emblem des Archivars"] = {
118622,
},
["Feder des Karpfenjägers"] = {
118623,
},
["Feder des Lichtungszwickers"] = {
118624,
},
["Idol der Dschungeljägerin"] = {
118625,
},
["Pandarendrachen"] = {
118737,
130985,
},
["Medaillon des bleichen Waldes"] = {
118762,
},
["Emblem des bleichen Waldes"] = {
118763,
},
["Medaille des bleichen Waldes"] = {
118764,
},
["Insigne des bleichen Waldes"] = {
118765,
},
["Abzeichen des bleichen Waldes"] = {
118766,
},
["Glückbringende Springschwanzpfote"] = {
118876,
},
["Blatt von einem Korndieb"] = {
118877,
},
["Schattenfuchsschwanz"] = {
118878,
},
["Mushanhorn"] = {
118879,
},
["Tiefbisszahn"] = {
118880,
},
["Seidenbrutflügel"] = {
118881,
},
["Feder eines Ebenenfalken"] = {
118882,
},
["Glückbringende \"Hasen\"-Pfote"] = {
118883,
},
["Zwingzangenpanzer"] = {
118884,
},
["Lohfellgeweihstange"] = {
118885,
},
["Totem der Energiespeicherung"] = {
362919,
397230,
397231,
397232,
},
["Geistergespräch"] = {
118927,
},
["Falle der blendenden Wut"] = {
118938,
},
["Schießpulverfass"] = {
119033,
},
["Teufelsmeteor"] = {
214054,
214057,
},
["Fackel des Herausforderers"] = {
119303,
},
["Leuchtfeuer der Shado-Pan"] = {
119431,
123193,
},
["Schatz finden"] = {
166352,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Feuerkrug"] = {
119743,
},
["Brüchig"] = {
436578,
436582,
},
["Yakmilch"] = {
119892,
},
["Teich des Lebens"] = {
119920,
119921,
},
["Ruthers beschwören"] = {
120108,
},
["Umwandlung"] = {
162313,
},
["Juwelenbesetzter Onyxpanther"] = {
120043,
120045,
},
["Yaklasso"] = {
120084,
},
["Alter Teleport: Dalaran"] = {
120145,
},
["Altes Portal: Dalaran"] = {
120146,
},
["Münze der Segnung"] = {
120181,
},
["Münze der glücklichen Fügung"] = {
120182,
},
["Münze des Glücksfalls"] = {
120183,
},
["Münze des Glücks"] = {
120184,
},
["Glückbringende Münze"] = {
120185,
},
["Mal des Lehrensuchers"] = {
120186,
},
["Emblem des Lehrensuchers"] = {
120187,
},
["Siegel des Lehrensuchers"] = {
120188,
},
["Medaillon des Lehrensuchers"] = {
120189,
},
["Insigne des Lehrensuchers"] = {
120190,
},
["Mal des Bergsteigers"] = {
120259,
},
["Medaille des Bergsteigers"] = {
120260,
},
["Emblem des Bergsteigers"] = {
120261,
},
["Insigne des Bergsteigers"] = {
120262,
},
["Abzeichen des Bergsteigers"] = {
120263,
},
["Grüne Drachenschildkröte"] = {
120395,
},
["Flüchtige Kugel werfen"] = {
128225,
},
["Saphirjunges"] = {
120507,
131898,
},
["Reinigung"] = {
300990,
},
["Zitronengetränkte Bandage"] = {
120573,
},
["Bronze"] = {
1254431,
},
["Drachengewehr der Shado-Pan"] = {
120754,
129115,
},
["Verstärkung"] = {
146051,
},
["Unerbittlich"] = {
336128,
},
["Große rote Drachenschildkröte"] = {
120822,
},
["Sha"] = {
148071,
},
["Nachsinnen"] = {
121183,
},
["Große Inschrift des Tigerzahns"] = {
121192,
},
["Große Inschrift der Tigerklaue"] = {
121193,
},
["Große Inschrift des Ochsenhorns"] = {
121194,
},
["Große Inschrift der Kranichschwinge"] = {
121195,
},
["Segen des Wassersprechers"] = {
216528,
},
["Stimmgabel der Klaxxi"] = {
121527,
122779,
126372,
},
["Söckchen"] = {
121717,
},
["Obsidiannachtschwinge"] = {
121820,
},
["Resonanzkristall der Klaxxi sockeln"] = {
121833,
},
["Saphirpanther"] = {
121836,
121842,
},
["Jadepanther"] = {
121837,
121844,
},
["Rubinpanther"] = {
121838,
121841,
},
["Sonnensteinpanther"] = {
121839,
121843,
},
["Berngefängnis"] = {
127266,
},
["Becher eingesammelt"] = {
121906,
},
["Strandbombe"] = {
122080,
},
["Bambusion"] = {
122099,
},
["Kanonenleuchtfeuer"] = {
122101,
},
["Unterstützung der Rikkitun"] = {
122153,
},
["Stahlklauen"] = {
122157,
},
["Pandarenbräurucksack"] = {
122159,
},
["Traditionsmedizin der Ho-zen"] = {
122190,
},
["Relikt der Einöde"] = {
122273,
},
["Siegel der Einöde"] = {
122274,
},
["Emblem der Einöde"] = {
122275,
},
["Insigne der Einöde"] = {
122276,
},
["Abzeichen der Einöde"] = {
122277,
},
["Mal der Katakomben"] = {
122319,
},
["Siegel der Katakomben"] = {
122320,
},
["Emblem der Katakomben"] = {
122321,
},
["Medaillon der Katakomben"] = {
122322,
},
["Symbol der Katakomben"] = {
122323,
},
["Siegel des Mitgefühls"] = {
122324,
},
["Siegel der Treue"] = {
122325,
},
["Siegel der Anmut"] = {
122326,
},
["Siegel der Geduld"] = {
122327,
},
["Siegel der Hingabe"] = {
122328,
},
["Eisenschuppenbeinrüstung"] = {
122386,
124128,
},
["Schattenlederbeinrüstung"] = {
122387,
124129,
},
["Zornbalgbeinrüstung"] = {
122388,
124127,
},
["Großer himmelblauer Zauberfaden"] = {
122392,
125555,
},
["Großer Perlmuttzauberfaden"] = {
122393,
125554,
},
["Mantis-Leichnam verbrennen"] = {
122523,
},
["Meisterhafter Geisterwachenhelm"] = {
122592,
},
["Meisterhafte Geisterwachenschultern"] = {
122593,
},
["Meisterhafte Geisterwachenbrustplatte"] = {
122594,
},
["Meisterhafte Geisterwachenstulpen"] = {
122595,
},
["Meisterhafte Geisterwachenbeinplatten"] = {
122596,
},
["Meisterhafte Geisterwachenarmschienen"] = {
122597,
},
["Meisterhafte Geisterwachenstiefel"] = {
122598,
},
["Meisterhafter Geisterwachengürtel"] = {
122599,
},
["Klagegeisthelm des Rivalen"] = {
122616,
},
["Klagegeistschultern des Rivalen"] = {
122617,
},
["Klagegeistbrustplatte des Rivalen"] = {
122618,
},
["Klagegeiststulpen des Rivalen"] = {
122619,
},
["Klagegeistbeinplatten des Rivalen"] = {
122620,
},
["Klagegeistarmschienen des Rivalen"] = {
122621,
},
["Klagegeiststiefel des Rivalen"] = {
122622,
},
["Klagegeistgürtel des Rivalen"] = {
122623,
},
["Geisterhelm des Rivalen"] = {
122624,
},
["Geisterschultern des Rivalen"] = {
122625,
},
["Geisterbrustplatte des Rivalen"] = {
122626,
},
["Geisterstulpen des Rivalen"] = {
122627,
},
["Geisterbeinplatten des Rivalen"] = {
122628,
},
["Geisterarmschienen des Rivalen"] = {
122629,
},
["Geisterstiefel des Rivalen"] = {
122630,
},
["Geistergürtel des Rivalen"] = {
122631,
},
["Gürtelschnalle aus lebendigem Stahl"] = {
122632,
131467,
},
["Geisterhafter Dietrich"] = {
130100,
},
["Meisterhafter Lichtstahlschild"] = {
122642,
},
["Meisterhafter Geisterwachenschild"] = {
122643,
},
["Meisterhafte Schmiededrahtaxt"] = {
122644,
},
["Meisterhafte geistergeschmiedete Klinge"] = {
122645,
},
["Meisterhafter geisterhafter Hammer"] = {
122646,
},
["Meisterhafter Geisterklingendezimator"] = {
122647,
},
["Meisterhafter Geistersplitter"] = {
122648,
},
["Brustplatte des Geisterhäschers"] = {
122649,
},
["Stulpen des Geisterhäschers"] = {
122650,
},
["Brustplatte aus lebendigem Stahl"] = {
122651,
},
["Stulpen aus lebendigem Stahl"] = {
122652,
},
["Brustplatte aus uraltem Stahl"] = {
122653,
},
["Stulpen aus uraltem Stahl"] = {
122654,
},
["Furchtwurmrelikt"] = {
122696,
},
["Glücksbringer von den Zehn Gesängen"] = {
122697,
},
["Flechtband von den Zehn Gesängen"] = {
122698,
},
["Knoten von den Zehn Gesängen"] = {
122699,
},
["Furchtwurmabzeichen"] = {
122700,
},
["Relikt von Kypari Zar"] = {
122701,
},
["Siegel von Kypari Zar"] = {
122702,
},
["Emblem von Kypari Zar"] = {
122703,
},
["Insigne von Kypari Zar"] = {
122704,
},
["Abzeichen von Kypari Zar"] = {
122705,
},
["Großes Expeditionsyak"] = {
122708,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Fischi"] = {
122748,
},
["Shado-Pan-Verband"] = {
122829,
},
["Sturmschlitzer"] = {
384113,
},
["Relikt des Huschers"] = {
122901,
},
["Siegel des Huschers"] = {
122902,
},
["Emblem des Huschers"] = {
122903,
},
["Insigne des Huschers"] = {
122904,
},
["Abzeichen des Huschers"] = {
122905,
},
["Relikt des goldenen Traums"] = {
122922,
},
["Siegel des goldenen Traums"] = {
122923,
},
["Emblem des goldenen Traums"] = {
122924,
},
["Insigne des goldenen Traums"] = {
122925,
},
["Abzeichen des goldenen Traums"] = {
122926,
},
["Arkaner Linguist"] = {
210086,
},
["Schreckensbräu"] = {
123145,
},
["Scharlachroter Reitkranich"] = {
123160,
},
["Kafayak"] = {
123182,
},
["Explosives Fass werfen"] = {
123199,
},
["Ruingabel"] = {
123226,
},
["Shao-Tien-Banner verbrennen"] = {
123301,
},
["Haustier aus dem Käfig lassen"] = {
123302,
},
["Cancel Aura"] = {
272922,
},
["Saftigleckere Karotte pflanzen"] = {
123361,
},
["Saftigleckere Karottensamen auswerfen"] = {
123362,
},
["Frühlingszwiebeln pflanzen"] = {
123388,
},
["Frühlingszwiebelsamen auswerfen"] = {
123389,
},
["Test"] = {
210215,
},
["Mogukürbis pflanzen"] = {
123485,
},
["Mogukürbissamen auswerfen"] = {
123486,
},
["Lebendiger Bern"] = {
123498,
291556,
},
["Rotblütenlauch pflanzen"] = {
123535,
},
["Rotblütenlauchsamen auswerfen"] = {
123537,
},
["Rosa Rübe pflanzen"] = {
123565,
},
["Rosa Rübensamen auswerfen"] = {
123566,
},
["Weiße Rübensamen auswerfen"] = {
123567,
},
["Weiße Rübe pflanzen"] = {
123568,
},
["Schlangenwurzsamen pflanzen"] = {
123773,
},
["Rätselhafte Samen pflanzen"] = {
123774,
},
["Magieknollensamen pflanzen"] = {
123775,
},
["Ominösen Samen pflanzen"] = {
123777,
},
["Übelrübe"] = {
123778,
},
["Feuerspur"] = {
123780,
},
["Herbstblütenbaum pflanzen"] = {
123782,
},
["Rote Grille"] = {
123784,
},
["Zermalmender Ansturm"] = {
278751,
},
["Glutnetz-Spinnennester verbrennen"] = {
123873,
},
["Bernskorpion"] = {
123886,
},
["Frühlingsblütenbaum pflanzen"] = {
123890,
},
["Winterblütenbaum pflanzen"] = {
123891,
},
["Herbstblütensetzling pflanzen"] = {
123892,
},
["Winterblütensetzling pflanzen"] = {
123894,
},
["Gesichtsfresserschlangenfalle"] = {
123913,
},
["Trägdampffalle"] = {
123917,
},
["Azurwolkenschlange"] = {
123992,
},
["Goldwolkenschlange"] = {
123993,
},
["Knisternder Tigerblitz"] = {
125932,
},
["Winziger Goldfisch"] = {
124000,
},
["Zwingzangensuppe"] = {
124029,
},
["Krasarangbeignets"] = {
124032,
},
["+8 Angelfertigkeit"] = {
124034,
},
["Anglerfloß"] = {
124036,
},
["Sha-Rüstungsset"] = {
124091,
},
["Gekräftigte Beinrüstung"] = {
124116,
},
["Sha-berührte Beinrüstung"] = {
124118,
},
["Brutale Beinrüstung"] = {
124119,
},
["Kleiner wilder Shed-Ling"] = {
124152,
},
["Shao-Tien-Zelt verbrennen"] = {
124174,
},
["Shao-Tien-Käfig öffnen"] = {
124178,
},
["+4 Kürschnerei"] = {
124181,
},
["Transformation aufheben"] = {
124281,
},
["Phiole trinken"] = {
124282,
124298,
124299,
},
["Gasbombe platzieren"] = {
124301,
},
["Auge einsammeln"] = {
124323,
},
["+4 Bergbau"] = {
124349,
},
["+4 Kräuterkunde"] = {
124353,
},
["Donnernde Jadewolkenschlange"] = {
124408,
},
["Kohlenbeckenfeuer löschen"] = {
124528,
},
["Zwielichtdrache des kataklysmischen Gladiators"] = {
124550,
},
["Wyrmbalghelm des Rivalen"] = {
124587,
},
["Wyrmbalgschultern des Rivalen"] = {
124588,
},
["Wyrmbalgbrustschutz des Rivalen"] = {
124589,
},
["Wyrmbalghandschuhe des Rivalen"] = {
124590,
},
["Wyrmbalggamaschen des Rivalen"] = {
124591,
},
["Wyrmbalgarmschienen des Rivalen"] = {
124592,
},
["Wyrmbalgstiefel des Rivalen"] = {
124593,
},
["Wyrmbalggürtel des Rivalen"] = {
124594,
},
["Schuppenhelm des Rivalen"] = {
124595,
},
["Schuppenschultern des Rivalen"] = {
124596,
},
["Schuppenbrustschutz des Rivalen"] = {
124597,
},
["Schuppenhandschuhe des Rivalen"] = {
124598,
},
["Schuppengamaschen des Rivalen"] = {
124599,
},
["Schuppenarmschienen des Rivalen"] = {
124600,
},
["Schuppenstiefel des Rivalen"] = {
124601,
},
["Schuppengürtel des Rivalen"] = {
124602,
},
["Lederhelm des Rivalen"] = {
124603,
},
["Lederschultern des Rivalen"] = {
124604,
},
["Lederbrustschutz des Rivalen"] = {
124605,
},
["Lederhandschuhe des Rivalen"] = {
124606,
},
["Ledergamaschen des Rivalen"] = {
124607,
},
["Lederarmschienen des Rivalen"] = {
124608,
},
["Lederstiefel des Rivalen"] = {
124609,
},
["Ledergürtel des Rivalen"] = {
124610,
},
["Drachenschuppenhelm des Rivalen"] = {
124611,
},
["Drachenschuppenschultern des Rivalen"] = {
124612,
},
["Drachenschuppenbrustschutz des Rivalen"] = {
124613,
},
["Drachenschuppenhandschuhe des Rivalen"] = {
124614,
},
["Drachenschuppengamaschen des Rivalen"] = {
124615,
},
["Drachenschuppenarmschienen des Rivalen"] = {
124616,
},
["Drachenschuppenstiefel des Rivalen"] = {
124617,
},
["Drachenschuppengürtel des Rivalen"] = {
124618,
},
["Grauschattenbrustschutz"] = {
124619,
},
["Grauschattenhandschuhe"] = {
124620,
},
["Wildblutweste"] = {
124621,
},
["Wildbluthandschuhe"] = {
124622,
},
["Robe des Lebensbewahrers"] = {
124623,
},
["Handschuhe des Lebensbewahrers"] = {
124624,
},
["Brustschutz der irdenen Harmonie"] = {
124625,
},
["Handschuhe der irdenen Harmonie"] = {
124626,
},
["Brustschutz der Nemesis"] = {
124638,
},
["Handschuhe des Mörders"] = {
124639,
},
["Nachtfeuerrobe"] = {
124640,
},
["Lederhandschuhe mit Lebensrunen"] = {
124641,
},
["Sturmbrecherbrustschutz"] = {
124642,
},
["Blitzfäuste"] = {
124643,
},
["Gewandung von Blut und Knochen"] = {
124644,
},
["Handschuhe des Rabenfürsten"] = {
124645,
},
["Trank aus Mazus Atem"] = {
124657,
},
["Kaiserqilen"] = {
124659,
},
["Glückbringendes Qilenchen"] = {
124660,
},
["Bernextrakt"] = {
124679,
},
["Schallemission"] = {
124729,
},
["Fass mit Feuerwerkskörpern"] = {
443465,
},
["Dachfeuer löschen"] = {
124907,
},
["Pandarenbräu"] = {
124950,
131798,
},
["Notfallboje der Nebelhüpfer"] = {
124960,
},
["Hol' die Beute!"] = {
125050,
},
["Drescherzähne ziehen"] = {
125055,
},
["Netzwerfer"] = {
172775,
},
["Scharfer Lachs"] = {
125120,
},
["Scharfe Gemüsechips"] = {
125123,
},
["Grillbankett"] = {
125141,
126492,
},
["Großes Grillbankett"] = {
125142,
126494,
},
["Springender Tigertritt"] = {
125152,
},
["Uralter pandarischer Angelglücksbringer"] = {
125167,
},
["Kafa-Verstärkung"] = {
125282,
450669,
},
["Haustiere beleben"] = {
133994,
},
["Seidene Gugel des Rivalen"] = {
125531,
},
["Seidene Amicia des Rivalen"] = {
125532,
},
["Seidenes Gewand des Rivalen"] = {
125533,
},
["Seidene Handwickel des Rivalen"] = {
125534,
},
["Seidene Hosen des Rivalen"] = {
125535,
},
["Seidene Manschetten des Rivalen"] = {
125536,
},
["Seidene Fußwickel des Rivalen"] = {
125537,
},
["Seidener Gürtel des Rivalen"] = {
125538,
},
["Satingugel des Rivalen"] = {
125539,
},
["Satinamicia des Rivalen"] = {
125540,
},
["Satingewand des Rivalen"] = {
125541,
},
["Satinhandwickel des Rivalen"] = {
125542,
},
["Satinhosen des Rivalen"] = {
125543,
},
["Satinmanschetten des Rivalen"] = {
125544,
},
["Satinfußwickel des Rivalen"] = {
125545,
},
["Satingürtel des Rivalen"] = {
125546,
},
["Große Robe des Zauberwinders"] = {
125547,
},
["Handschuhe des Zauberwinders"] = {
125548,
},
["Roben der Schöpfung"] = {
125549,
},
["Handschuhe der Schöpfung"] = {
125550,
},
["Perlmuttzauberfaden"] = {
131863,
},
["Himmelblauer Zauberfaden"] = {
131862,
},
["Königlicher Ranzen"] = {
125556,
},
["Robe der ewigen Herrschaft"] = {
125558,
},
["Kaiserliche Seidenhandschuhe"] = {
125559,
},
["Vermächtnis des Kaisers"] = {
125560,
},
["Wokbankett"] = {
125594,
126495,
},
["Großes Wokbankett"] = {
125595,
126496,
},
["Topfbankett"] = {
125596,
126497,
},
["Großes Topfbankett"] = {
125597,
126498,
},
["Dämpferbankett"] = {
125598,
126499,
},
["Großes Dämpferbankett"] = {
125599,
126500,
},
["Ofenbankett"] = {
125600,
126501,
},
["Großes Ofenbankett"] = {
125601,
126502,
},
["Braubankett"] = {
125602,
126503,
},
["Großes Braubankett"] = {
125603,
126504,
},
["Nach Nomi rufen"] = {
125634,
},
["Kovok beschwören"] = {
125989,
},
["Bananenrum"] = {
125686,
126655,
},
["Chos Feuerwerk"] = {
125700,
125923,
},
["Schafverkleidung"] = {
125748,
},
["test"] = {
127469,
},
["Kampfstellung"] = {
125874,
},
["Frisches Brot"] = {
125879,
},
["Zenflug"] = {
125883,
},
["Lehrlingskochbuch"] = {
125889,
},
["Zorn des Manipulators"] = {
128853,
},
["Köstliches Filet!"] = {
126058,
},
["Ablenkende Münze"] = {
126109,
},
["Faules Ei"] = {
456504,
},
["Pfeil der Lethargie"] = {
126118,
},
["Beichte"] = {
126123,
},
["Bräu der vier Sinne"] = {
126144,
126654,
},
["Himmelsplitter verschmelzen"] = {
126180,
},
["Schutz entfernen"] = {
126182,
},
["Hammer der zehn Donner"] = {
126207,
},
["Jadedurchdrungene Klinge"] = {
126208,
},
["Yaungolfeuer"] = {
126212,
},
["Hopfling"] = {
126247,
},
["Wasserschreiter"] = {
126249,
},
["Schleifer"] = {
126251,
},
["Flammendes Herz"] = {
126260,
},
["Phiole mit eitrigem Blut"] = {
126270,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Goblindrachengewehr - Nr. II"] = {
126294,
},
["Oberflächenspannung"] = {
1303626,
},
["Hornstoß"] = {
126318,
197828,
},
["Meistersammler"] = {
126342,
},
["Goblingleiter"] = {
126389,
},
["Tushui-Champion"] = {
126434,
},
["Huojin-Champion"] = {
126436,
},
["Atem des Schwarzen Prinzen"] = {
126448,
},
["Nebeldurchdringung"] = {
126457,
},
["Blingtron 4000"] = {
126459,
},
["Thermischer Amboss"] = {
126462,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Prädation"] = {
126473,
},
["Blitzfrost"] = {
126478,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Blitzender Stahl"] = {
126484,
245998,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Rakete mit abgereichertem Kyparium"] = {
126507,
},
["Geosynchroner Weltendreher"] = {
126508,
},
["Auf der Lauer"] = {
288079,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lektionen des Dunkelmeisters"] = {
126519,
250047,
},
["Unerschöpfliches Resteessen"] = {
126547,
},
["Yaungolwindspiel"] = {
126555,
},
["Arkanen Familiar beschwören"] = {
126589,
},
["Feurigen Familiar beschwören"] = {
126587,
},
["Eisigen Familiar beschwören"] = {
126586,
},
["Familiar beschwören"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Item - Heals Proc Int"] = {
126590,
146315,
148912,
},
["Jadefigur eines Kriegsfürsten"] = {
126597,
},
["Blüte"] = {
126605,
},
["Rolle der geachteten Vorfahren"] = {
126606,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Unberührbar"] = {
295277,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Val'kyr"] = {
126695,
},
["Giftschlag"] = {
259006,
},
["Wurmloch: Pandaria"] = {
126755,
},
["Klingen des Gesalbten"] = {
126787,
126843,
},
["Steinklaue"] = {
291513,
},
["Schattenhafte Freunde"] = {
126797,
},
["Singen"] = {
257795,
},
["Dämpfendes Feld"] = {
407428,
},
["Schallstörung"] = {
126825,
},
["Shek'zeersaftprobe"] = {
126845,
},
["Unerschütterliche Blutplatte"] = {
126850,
},
["Stulpen des Schlachtbefehls"] = {
126851,
},
["Verschnörkelte Kampfplatte des Meisters"] = {
126852,
},
["Blutgeschmiedete Kriegsfäuste"] = {
126853,
},
["Brustplatte des grenzenlosen Glaubens"] = {
126854,
},
["Stulpen der unbändigen Hingabe"] = {
126855,
},
["Mechanischer Pandarendrachling"] = {
126885,
},
["Uralte Lehren des Klosters"] = {
337172,
},
["Restauriertes Artefakt verpacken"] = {
126935,
196451,
196452,
},
["Leitstein des Lehrensuchers"] = {
126956,
},
["Karte des Lehrensuchers"] = {
126957,
},
["Zorn des Wächters"] = {
278511,
},
["Ellas Bräu"] = {
126987,
127141,
},
["Origamikranich"] = {
130918,
},
["Origamifrosch"] = {
130957,
},
["Yu'londrachen"] = {
127006,
},
["Chi-Ji-Drachen"] = {
127008,
},
["Inschrift des Ochsenhorns"] = {
127012,
},
["Inschrift der Kranichschwinge"] = {
127013,
},
["Inschrift der Tigerklaue"] = {
127014,
},
["Inschrift des Tigerzahns"] = {
127015,
},
["Lebensmittel zusammenpacken"] = {
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127042,
127043,
127044,
127045,
127046,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127062,
},
["Fass des Ehrenbraumeisters"] = {
127145,
},
["Onyxwolkenschlange"] = {
127154,
},
["Purpurwolkenschlange"] = {
127156,
},
["Himmlische Onyxwolkenschlange"] = {
127158,
},
["Himmlische Purpurwolkenschlange"] = {
127161,
},
["Himmlische Goldwolkenschlange"] = {
127164,
},
["Yu'lei, Tochter der Jade"] = {
127165,
},
["Himmlische Azurwolkenschlange"] = {
127169,
},
["Astrale Wolkenschlange"] = {
127170,
},
["Uralte Guo-Lai-Truhe öffnen"] = {
127173,
},
["Azurblauer Reitkranich"] = {
127174,
},
["Goldener Reitkranich"] = {
127176,
435123,
},
["Königlicher Reitkranich"] = {
127177,
},
["Dschungelreitkranich"] = {
127178,
},
["Albinoreitkranich"] = {
127180,
},
["Erinnerung an Handlanger Pein"] = {
127207,
},
["Schwarzes Reityak"] = {
127209,
},
["Bescheidenes Expeditionsyak"] = {
127213,
},
["Graues Reityak"] = {
127216,
},
["Falbes Reityak"] = {
127220,
},
["Visionen des Wahnsinns"] = {
127230,
},
["Befreite Welpen"] = {
127233,
},
["Terrakottakrieger beschwören"] = {
127247,
},
["Steinbindung"] = {
127261,
},
["Uraltes Ritual"] = {
129861,
},
["Klingenwind beschwören"] = {
127265,
},
["Ewige Raserei"] = {
127269,
},
["Purpurroter Wasserschreiter"] = {
127271,
},
["Orangefarbener Wasserschreiter"] = {
127272,
},
["Jadewasserschreiter"] = {
127274,
},
["Goldener Wasserschreiter"] = {
127278,
},
["Entfesselter Tornado"] = {
127282,
},
["Glitzerndes Wasser"] = {
127285,
},
["Schwarze Drachenschildkröte"] = {
127286,
},
["Blaue Drachenschildkröte"] = {
127287,
},
["Braune Drachenschildkröte"] = {
127288,
},
["Purpurne Drachenschildkröte"] = {
127289,
},
["Rote Drachenschildkröte"] = {
127290,
},
["Wassersicht"] = {
127292,
},
["Große grüne Drachenschildkröte"] = {
127293,
},
["Große schwarze Drachenschildkröte"] = {
127295,
},
["Große blaue Drachenschildkröte"] = {
127302,
},
["Große braune Drachenschildkröte"] = {
127308,
},
["Große purpurne Drachenschildkröte"] = {
127310,
},
["Himmelsspiegelbild"] = {
129803,
},
["Leichte Brise"] = {
127318,
},
["Magische Banane"] = {
127320,
},
["Friedensgabe"] = {
127322,
},
["Strandgammler"] = {
127323,
},
["Hilfreiches Nupsi beschwören"] = {
127325,
},
["Fieberbissjunges beschwören"] = {
127326,
},
["Leichendetonation"] = {
127344,
},
["Stein des Wasserschreiters"] = {
127354,
},
["Instabiles Serum"] = {
170336,
},
["Improvisierte Sprengladungen"] = {
264955,
},
["Martar beschwören"] = {
127464,
},
["Fleischfarbene Tinte"] = {
127475,
},
["Korvens experimentale Granate"] = {
127506,
},
["Großzügigkeit"] = {
127549,
},
["Schimmern"] = {
127569,
},
["Flüstern der Geister"] = {
127570,
177592,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfektion"] = {
127575,
},
["Das letzte Wort"] = {
127577,
},
["Wassermelonenbombe"] = {
127721,
128520,
},
["Freund des Waldes"] = {
127757,
},
["Eingewebt"] = {
127763,
},
["Kühnbohns Kafaschuss"] = {
127770,
},
["Grummelkuchen"] = {
127843,
},
["Fass mit Flammenbräus Sommerbier"] = {
127789,
},
["Bierwuts Reservefass"] = {
127793,
},
["Rübensandsack"] = {
127800,
},
["Rübensprühpistole"] = {
127803,
},
["Donnerndes Schlangenjunges"] = {
127813,
},
["Zirpende Grille"] = {
127815,
},
["Jadekranichküken"] = {
127816,
},
["Angemalte Rübe"] = {
127819,
128522,
},
["Plumpes Murmeltier"] = {
127829,
},
["Thaumaturgistenaura"] = {
127850,
},
["Tretbares Fass"] = {
127864,
},
["Shushens Spucknapf"] = {
127874,
},
["Ekliger Gaumenschmaus"] = {
127882,
},
["Sengender Knatzblick"] = {
128018,
},
["Haut abziehen"] = {
171204,
},
["Bodenbrecher"] = {
389113,
},
["Chirurgische Veränderungen"] = {
129023,
},
["Gokk'loks Muschel"] = {
128150,
},
["Totem der Harmonie"] = {
128180,
},
["Nurongs Waffenschuss"] = {
128191,
},
["Schlangenherzfeuerwerk"] = {
128227,
128262,
},
["Großfeierfeuerwerk"] = {
128228,
128261,
},
["Himmlisches Feuerwerk"] = {
128229,
128260,
1246888,
},
["Schrecken"] = {
341492,
},
["Explosives Fässchen"] = {
128274,
},
["Waffenkette aus lebendigem Stahl"] = {
128286,
131929,
},
["Pandarenpicknick"] = {
128321,
},
["Krasser Nappel"] = {
128290,
},
["Dreifach destilliertes Gebräu"] = {
128295,
},
["Jin Warmfass' Gebräu"] = {
128320,
},
["Sprudelndes Getränk"] = {
128307,
},
["Sprudelwasser"] = {
128308,
},
["Eisenbauchs Spirituosen werfen"] = {
128327,
},
["Ken-Kens Maske"] = {
128328,
},
["Summon Tuskarr Fishing Spear"] = {
128329,
},
["Tasse Kafa"] = {
128337,
},
["Leerenenergie"] = {
1225836,
},
["Ausgestopfter Wolf"] = {
128363,
},
["Ausgestopfter Fuchs"] = {
128364,
},
["Bans Bombe"] = {
128365,
},
["Nats Anglertagebuch"] = {
128366,
},
["Xaos Kekse"] = {
128367,
},
["Mantisgift"] = {
128387,
},
["Gemüsomat 4000"] = {
128507,
},
["Sonniger Tag"] = {
128396,
},
["Feuerspeier"] = {
373272,
397625,
397626,
397627,
},
["Reliquie von Xuen"] = {
128445,
128989,
},
["Mottallus' Spinndrüsen"] = {
128525,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Achievement Credit"] = {
171631,
},
["Tisch umstoßen"] = {
129339,
},
["Fuchsikopter beschwören"] = {
128797,
},
["Schnelle des Schwarmwächters"] = {
128887,
},
["Wut des Blutsuchers"] = {
128896,
},
["Uraltes Verlies öffnen"] = {
128908,
},
["Tigerbluttinktur"] = {
128940,
},
["Flammenträger"] = {
419127,
},
["Schutz der Erhabenen"] = {
128988,
},
["Reliquie von Yu'lon"] = {
128990,
},
["Reliquie von Chi-Ji"] = {
128991,
},
["Sha-Niveau messen"] = {
129089,
},
["Durch den Reifen springen"] = {
129312,
},
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
},
["Honig platzieren"] = {
129350,
},
["Geist der Harmonie herstellen"] = {
129352,
},
["Wukaosprengstoff platzieren"] = {
129362,
},
["Haustierkette"] = {
129417,
},
["Erneuernder Bern"] = {
129498,
},
["Purpurroter Pandarenphönix"] = {
129552,
},
["Mogurune der Paralyse"] = {
129554,
},
["Scherwindkaktussamen pflanzen"] = {
129623,
},
["Banner von Theramore"] = {
129624,
},
["Raptorblatt pflanzen"] = {
129628,
},
["Minimanabombe"] = {
129635,
},
["Zünder für Feuerwerk beschwören"] = {
129694,
},
["Golden Fleece Main"] = {
129737,
},
["Hunger"] = {
129812,
},
["Panflötenmelodie"] = {
129836,
},
["Klangglöckchen pflanzen"] = {
129863,
},
["Ablenkung von Salyis"] = {
129864,
},
["Zerstörbare Holzbretter"] = {
129892,
},
["Zerstörbare Bambusbretter"] = {
129893,
},
["Stapel zerstörbarer Blöcke"] = {
129894,
},
["Donnernde erhabene Wolkenschlange"] = {
129918,
},
["Grüner Shado-Pan-Reittiger"] = {
129932,
},
["Blauer Shado-Pan-Reittiger"] = {
129934,
},
["Roter Shado-Pan-Reittiger"] = {
129935,
},
["Hexenbeeren pflanzen"] = {
129974,
},
["Jadekürbis pflanzen"] = {
129976,
},
["Streifenmelone pflanzen"] = {
129978,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Braune Reitziege"] = {
130086,
},
["Rote Flugwolke"] = {
130092,
},
["Martar Despawn Aura"] = {
130108,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Scottys Glücksmünze"] = {
130121,
},
["Weiße Reitziege"] = {
130137,
},
["Schwarze Reitziege"] = {
130138,
},
["+10 Kochkunst von Pandaria"] = {
130145,
130147,
},
["Ruhigen Sprössling beschwören"] = {
130146,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Frühlingsblütensetzling pflanzen"] = {
130170,
},
["Luftschlag anfordern"] = {
130373,
},
["Nazgrims Leuchtpistole"] = {
130415,
130871,
},
["Sullys Leuchtpistole"] = {
130469,
130546,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Lebensgeist"] = {
130649,
},
["Wassergeist"] = {
130650,
},
["Widerspenstiges Ungetüm"] = {
130678,
},
["Jadetentakel"] = {
130726,
},
["Kafa-berauschte Ziege"] = {
130730,
},
["Versucht Tasche auszurüsten"] = {
130747,
},
["Außergewöhnliche Stärke (skaliert)"] = {
130749,
},
["Großes Parieren"] = {
130758,
},
["Venus"] = {
130759,
},
["Wildgewordenes Yak"] = {
130895,
},
["Sohn von Galleon"] = {
130965,
},
["Altmodisches Insektenvernichtungsmittel halten"] = {
131063,
},
["Gießkanne halten"] = {
131064,
},
["Pflug halten"] = {
131065,
},
["Hexenbeerensamen auswerfen"] = {
131093,
},
["Jadekürbissamen auswerfen"] = {
131094,
},
["Streifenmelonensamen auswerfen"] = {
131095,
},
["Blutwahnsinnig"] = {
268605,
},
["Mal des Geparden"] = {
131151,
},
["Pandarenvogelscheuche"] = {
131171,
},
["Pflanzen entfernen"] = {
131187,
},
["Schaufel halten"] = {
131188,
},
["Jadeblütenfeuerwerk"] = {
131200,
131258,
},
["Herbstblumenfeuerwerk"] = {
131210,
131256,
},
["Tausend Jahre altes Wasser einsammeln"] = {
131230,
},
["In die Schatten"] = {
183666,
},
["Magisches Leckerli"] = {
131307,
},
["Allianzfeuerwerk"] = {
131317,
171072,
},
["Hordenfeuerwerk"] = {
131318,
171073,
},
["Geistereisenschildstachel"] = {
131464,
131928,
},
["Allerbeste Freunde"] = {
131493,
},
["Unkontrolliertes Verbannen"] = {
131510,
},
["Klopfen und Hächseln"] = {
131585,
},
["Muschelschalenband"] = {
131582,
},
["Den Scherenfürsten beschwören"] = {
131583,
},
["Pandarischer Wassergeist"] = {
131590,
},
["Serpentin"] = {
131776,
},
["Brauhelm"] = {
131785,
},
["Windgepeitscht"] = {
235019,
288391,
},
["Donnernde Rubinwolkenschlange"] = {
132036,
},
["Aschegrauer Pandarenphönix"] = {
132117,
},
["Smaragdgrüner Pandarenphönix"] = {
132118,
},
["Violetter Pandarenphönix"] = {
132119,
},
["Relikt von Guo-Lai"] = {
132278,
},
["Relikt des Donnerkönigs"] = {
132279,
},
["Lied der Sonnenlaute"] = {
132452,
},
["Football werfen"] = {
132480,
},
["Fußball schießen"] = {
132563,
1221338,
},
["Dunkelmond-Pfeife blasen"] = {
132568,
},
["Kaisermotte"] = {
132574,
},
["Kaiserliche Seidenraupe"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Sha-ttengeist"] = {
132602,
},
["Faules Obst"] = {
132690,
},
["Der 9. Geburtstag von WoW"] = {
132700,
},
["Spektraljunges"] = {
132759,
},
["Dunkelmond-Jungtier"] = {
132762,
},
["Geschärfte Klingen"] = {
272911,
},
["Dunkelmond-Glühwürmchen"] = {
132785,
},
["Ogudei beschwören"] = {
132826,
},
["Jadegrüner Pandarendrachen"] = {
133023,
},
["Schnappwurzknolle"] = {
133024,
},
["Instabilen Portalsplitter einpflanzen"] = {
133036,
},
["Eingefangen"] = {
406069,
},
["Portalsplitter: Orgrimmar"] = {
136259,
},
["Portalsplitter: Sturmwind"] = {
136258,
},
["Portalsplitter: Donnerfels"] = {
136257,
},
["Portalsplitter: Unterstadt"] = {
136256,
},
["Portalsplitter: Silbermond"] = {
136253,
},
["Portalsplitter: Eisenschmiede"] = {
136255,
},
["Portalsplitter: Darnassus"] = {
136254,
},
["Portalsplitter: Exodar"] = {
136252,
},
["Stapelbaren Hirsch beschwören"] = {
133371,
},
["Gut versorgt"] = {
134104,
},
["Vorräte verbrennen"] = {
133406,
},
["Überlegenheit der Horde"] = {
134956,
},
["Überlegenheit der Allianz"] = {
134946,
},
["Umprogrammierter Ausgrabungsbot"] = {
133476,
},
["Der Bilgewässer Molotow"] = {
133505,
},
["Teufelsinfusion"] = {
244176,
},
["Zauberschutz platzieren"] = {
229170,
464277,
},
["Magier anheuern"] = {
133574,
133781,
},
["Paladin anheuern"] = {
133575,
133782,
},
["Priester anheuern"] = {
133577,
133783,
},
["Druiden anheuern"] = {
133579,
133784,
},
["Krieger anheuern"] = {
133580,
133785,
},
["Schurken anheuern"] = {
133581,
133786,
},
["Schamanen anheuern"] = {
133582,
133787,
},
["Portal betreiben: Außenposten Zündmine"] = {
133584,
},
["Portal betreiben: Orgrimmar"] = {
133585,
},
["Portal betreiben: Schrein der Zwei Monde"] = {
133586,
},
["Bankett der Herrschaftsfeste"] = {
133590,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Körperliche Arbeit"] = {
133632,
},
["Wachen anheuern"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Bankett der Löwenlandung"] = {
133791,
},
["Portal beschwören: Himmelsfeuer"] = {
133788,
},
["Portal beschwören: Schrein der Sieben Sterne"] = {
133789,
},
["Portal beschwören: Sturmwind"] = {
133790,
},
["Folianten binden"] = {
133806,
},
["\"Neue\" und \"verbesserte\" Infrarot-Hitzebrille"] = {
133937,
},
["Universalfernbedienungsexplosion"] = {
133955,
},
["Erinnerung an das Schattenmondtal"] = {
134013,
140217,
},
["Erinnerung an den Schergrat"] = {
134023,
140216,
},
["Vol'jins Ruhestein"] = {
134026,
},
["Erinnerung an den Nethersturm"] = {
134039,
140215,
},
["Nagerkiste"] = {
134142,
134148,
},
["Obelisk der Täuschung"] = {
134143,
134149,
},
["Gedankensichtaltar"] = {
134144,
134150,
},
["Umprogrammierte Ausgrabungsbots"] = {
134146,
134151,
},
["Durchgeladen und entsichert"] = {
134155,
},
["Manainfusion"] = {
227414,
},
["Himmelsgolem"] = {
134359,
139192,
},
["Abwind"] = {
214340,
},
["Makelloser Elementarkampfstein"] = {
134448,
212857,
},
["Makelloser Wildtierkampfstein"] = {
134482,
212862,
},
["Makelloser Kleintierkampfstein"] = {
134484,
212856,
},
["Makelloser Flugkampfstein"] = {
134486,
212860,
},
["Makelloser Magiekampfstein"] = {
134487,
212858,
},
["Makelloser Aquatikkampfstein"] = {
134488,
212863,
},
["Makelloser Mechanikkampfstein"] = {
134489,
212861,
},
["Makelloser Untodkampfstein"] = {
134490,
212864,
},
["Makelloser Humanoidenkampfstein"] = {
134491,
212866,
},
["Makelloser Drachkinkampfstein"] = {
134492,
212859,
},
["Polierter Elementarkampfstein"] = {
134494,
},
["Polierter Wildtierkampfstein"] = {
134495,
},
["Polierter Kampfstein"] = {
134496,
},
["Polierter Flugkampfstein"] = {
134497,
},
["Polierter Magiekampfstein"] = {
134498,
},
["Polierter Aquatikkampfstein"] = {
134499,
},
["Polierter Mechanikkampfstein"] = {
134501,
},
["Polierter Untodkampfstein"] = {
134502,
},
["Polierter Humanoidenkampfstein"] = {
134503,
},
["Polierter Drachkinkampfstein"] = {
134504,
},
["Rohe Emotion"] = {
333802,
},
["Glutkätzchen"] = {
134538,
},
["Schnelles Windross"] = {
134573,
},
["Fass befüllen"] = {
134641,
},
["Makelloser Kampfstein"] = {
134644,
213521,
},
["Versorgungskessel"] = {
134673,
134684,
134923,
},
["Melken"] = {
268830,
},
["Kor'kron-Verkleidung herstellen"] = {
134731,
},
["Kor'kron-Verkleidung"] = {
134734,
141886,
},
["Polierter Kleintierkampfstein"] = {
134761,
},
["Entziehen"] = {
352909,
365614,
1244510,
1245248,
},
["Eisenfäuste"] = {
134832,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Ermächtigung"] = {
134870,
},
["Grummelverkleidung"] = {
134886,
},
["Pandarischer Feuergeist"] = {
134892,
},
["Pandarischer Luftgeist"] = {
134894,
},
["Pandarischer Erdgeist"] = {
134895,
},
["Entschlossenheit des Fußsoldaten"] = {
134944,
},
["SI:7-Ausbildung"] = {
134945,
},
["Zähigkeit des Grunzers"] = {
134953,
},
["Elitesoldat der Kor'kron"] = {
134954,
},
["Schlau getarnte Wanze"] = {
134970,
},
["Trank des Schwergewichts"] = {
134986,
},
["Trank des Taktikers"] = {
134987,
},
["Trank des Aggressors"] = {
134989,
},
["Dekodieren"] = {
134993,
167981,
303556,
},
["Heiltrank des Grubenkämpfers"] = {
134998,
},
["Unvollständiger Unantastbarkeitsundulator"] = {
135002,
},
["Helix' chemische Kafalösung der Beschleunigung"] = {
135011,
},
["Faules Obst werfen"] = {
135014,
},
["Karusselldrache"] = {
135022,
},
["Karussellgreif"] = {
135023,
},
["Karussellmurloc"] = {
135025,
},
["Karussellrakete"] = {
135026,
},
["Karussellwyvern"] = {
135027,
},
["Mega-mächtiger Heiltrank des Grubenkämpfers"] = {
135081,
},
["Freundschaftsdienst"] = {
135082,
},
["Angriffvorhersehungsalgorithmusgenerator"] = {
135088,
},
["Externer Verbrennungsmotor"] = {
135149,
},
["Kampfmaschine"] = {
135156,
},
["Tarnfeld"] = {
156136,
},
["Praktisches \"Kratz-Ab\"-Spray"] = {
135224,
},
["Riesige Knochenspinne"] = {
135254,
},
["Fungusmonstrosität"] = {
135255,
},
["Mr. Bigglesworth"] = {
135256,
},
["Flickenwelpe"] = {
135257,
},
["Herold der Flamme"] = {
135258,
},
["Kernfeuerwichtel"] = {
135259,
},
["Aschesteinkern"] = {
135261,
},
["Ungezähmtes Jungtier"] = {
135263,
},
["Chrominius"] = {
135264,
},
["Welpenwache der Todeskrallen"] = {
135265,
},
["Visciduströpfchen"] = {
135266,
},
["Götze des Anubisath"] = {
135267,
},
["Miniwillensbrecher"] = {
135268,
},
["Eimer füllen"] = {
421030,
},
["Träne der Sin'dorei"] = {
135330,
},
["Was für eine Flasche!"] = {
135376,
},
["Verzauberter Schlafsand"] = {
135388,
},
["Großer gepanzerter Greif"] = {
135416,
},
["Großer gepanzerter Wyvern"] = {
135418,
},
["Schock mit der umfunktionierten Fernbedienung"] = {
135422,
},
["Faulen Apfel werfen"] = {
135445,
},
["Faule Wassermelone werfen"] = {
135446,
},
["Faule Banane werfen"] = {
135447,
},
["Instabilen Sprengstoff werfen"] = {
135458,
},
["Pierre"] = {
138824,
139196,
},
["Großes Belobigungsabzeichen der Angler"] = {
135704,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Großes Belobigungsabzeichen der Operation Schildwall"] = {
135710,
},
["Großes Belobigungsabzeichen der Herrschaftsoffensive"] = {
135711,
},
["Großes Belobigungsabzeichen der Lehrensucher"] = {
135712,
},
["Großes Belobigungsabzeichen des Ordens der Wolkenschlange"] = {
135713,
},
["Großes Belobigungsabzeichen der Ackerbauern"] = {
135714,
},
["Großes Belobigungsabzeichen der Shado-Pan"] = {
135715,
},
["Großes Belobigungsabzeichen der Himmlischen Erhabenen"] = {
135716,
},
["Großes Belobigungsabzeichen des Goldenen Lotus"] = {
135717,
},
["Großes Belobigungsabzeichen der Klaxxi"] = {
135719,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Unausweichlichkeit"] = {
278683,
},
["Fennie beschwören"] = {
135912,
},
["Ellas Kleintierleckerlis"] = {
135935,
},
["Nadel und Faden"] = {
136083,
},
["Schwäche wittern"] = {
136084,
},
["Dampfbläschen"] = {
136085,
},
["Anmut des Schützen"] = {
136086,
},
["Herzwärmer"] = {
136087,
},
["Zielwasser"] = {
136088,
175633,
},
["Arkane Sicht"] = {
136089,
},
["Glücksbringer des Heilers"] = {
136090,
},
["Ritterliche Tapferkeit"] = {
136091,
},
["Überragende Widerstandsfähigkeit"] = {
136092,
},
["Blutverschmierte Einladung"] = {
136149,
},
["Großer Greif"] = {
136163,
},
["Großer Wyvern"] = {
136164,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Gepanzerter Himmelskreischer"] = {
136400,
},
["Willensstärke"] = {
469932,
},
["Verwandlung: Ziege"] = {
136426,
},
["Ausgeburt von Horridon"] = {
136471,
},
["Die Bestie rufen"] = {
136483,
},
["Windstoßgrimoire"] = {
136484,
},
["Geisterhaftes Streitross"] = {
136505,
},
["Dunkles Portal"] = {
136508,
},
["Dunkelmond-Zylinder"] = {
136583,
},
["Dunkelmond-Anglermütze"] = {
136600,
},
["Zauberformel von Gura"] = {
136909,
},
["Giftkriecher werfen"] = {
136950,
},
["Resonanzsiphon"] = {
136970,
},
["Gebündelter Blitz"] = {
215630,
},
["Aufgeladenes Moganit"] = {
137257,
},
["Roter Panda"] = {
137568,
},
["Lebendiger Sandling"] = {
137977,
},
["Sternenkarte"] = {
177938,
},
["Ritual ausführen"] = {
423935,
423936,
423937,
},
["Kristallsiphon"] = {
138072,
},
["Mikrowache der Sonnenhäscher"] = {
138082,
},
["Wadenbeißer der Zandalari"] = {
138087,
},
["Zauberformel von Haqin"] = {
138110,
},
["Sohn des Animus"] = {
138161,
},
["Beutel eines Überlebenden"] = {
138215,
},
["Geisterhaftes Stachelschweinchen"] = {
138285,
},
["Verkümmertes Terrorhorn"] = {
138287,
},
["Alter Item Test"] = {
138369,
},
["Sonnenpelzpanda"] = {
138380,
},
["Schneepanda"] = {
138381,
},
["Bergpanda"] = {
138382,
},
["Gestohlenes Insigne der Shado-Pan"] = {
138417,
},
["Gestohlenes Insigne der Klaxxi"] = {
138418,
},
["Gestohlenes Insigne der Erhabenen"] = {
138419,
},
["Gestohlenes Insigne des Goldenen Lotus"] = {
138420,
},
["Kobaltblaues Urterrorhorn"] = {
138423,
},
["Goldgelbes Urterrorhorn"] = {
138424,
},
["Schiefergraues Urterrorhorn"] = {
138425,
},
["Jadegrünes Urterrorhorn"] = {
138426,
},
["Berserkerraserei"] = {
274472,
},
["Uraltes Wissen der Zandalari"] = {
138430,
},
["Wippe"] = {
144399,
},
["Zauberformel von Deng"] = {
138487,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Fangen"] = {
317224,
},
["Knochenweißer Urraptor"] = {
138640,
},
["Roter Urraptor"] = {
138641,
},
["Schwarzer Urraptor"] = {
138642,
},
["Grüner Urraptor"] = {
138643,
},
["Anima entziehen"] = {
310984,
315393,
},
["Donnerstahlbarren"] = {
138646,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Terrorhornverkleidung"] = {
138686,
},
["Lebensblut"] = {
138724,
295078,
295165,
},
["Überraschungstaktik"] = {
138728,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Winziges Terrorhorn"] = {
138825,
279214,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Die wiedergeborene Planaraxt"] = {
138876,
},
["Wiedergeborene Mondsichel"] = {
138877,
},
["Wiedergeborene Drachenfaust"] = {
138882,
},
["Wiedergeborener Donner"] = {
138883,
},
["Wiedergeborene Brandwache"] = {
138888,
},
["Wiedergeborene Löwenherzklinge"] = {
138889,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Ausgeburt von G'nathus"] = {
138913,
},
["Item - Proc Absorb"] = {
138924,
},
["Zandalarischutz"] = {
138925,
},
["Brennende Essenz"] = {
138927,
389175,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Seelenbarriere"] = {
138979,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Küken von Ji-Kun"] = {
139148,
},
["Terrorhörnchen"] = {
139153,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Froststachel"] = {
265174,
},
["Jards merkwürdige Energiequelle"] = {
139176,
143743,
},
["Ewige Verbannung"] = {
228196,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Fortschrittliche Kühleinheit"] = {
139197,
},
["Torwächterkugel"] = {
139274,
},
["Außer Kontrolle"] = {
335282,
},
["Winziger roter Karpfen"] = {
139361,
},
["Winziger blauer Karpfen"] = {
139362,
},
["Winziger grüner Karpfen"] = {
139363,
},
["Winziger weißer Karpfen"] = {
139365,
},
["Überwältigende Macht"] = {
329831,
},
["Wolkenschlange des bösartigen Gladiators"] = {
139407,
},
["Teleport: Shlae'gararena"] = {
139432,
},
["Teleport: Bizmos Boxbar"] = {
139437,
},
["Donnernde Kobaltwolkenschlange"] = {
139442,
},
["Meteoritensturm"] = {
432402,
433358,
},
["Kralle von Ji-Kun"] = {
139448,
},
["Arkaner Treibstoff"] = {
139459,
},
["Schlafsand"] = {
139488,
},
["Uraltes Tor öffnen"] = {
139489,
},
["Frostrunenfalle"] = {
139490,
},
["Trank des leichten Fußes"] = {
139492,
},
["Ein gewöhnlicher Stein"] = {
139495,
},
["Speerfischen der Skumklingen"] = {
139505,
},
["Gepanzerte Blutschwinge"] = {
139595,
},
["Manasammler der Sonnenhäscher zerstören"] = {
139603,
},
["Waffe - Glorreiche Tyrannei"] = {
139631,
},
["Zauberformel von Vu"] = {
139657,
},
["Manafokus der Kirin Tor zerstören"] = {
139736,
},
["Sturmtruhe öffnen"] = {
139770,
},
["Knöchelreißer der Zandalari"] = {
139932,
},
["Fußschlitzer der Zandalari"] = {
139933,
},
["Zehenknabberer der Zandalari"] = {
139934,
},
["Klangglöckchensamen auswerfen"] = {
139975,
},
["Schlangenwurzsamen auswerfen"] = {
139977,
},
["Rätselhafte Samen auswerfen"] = {
139978,
},
["Magieknollensamen auswerfen"] = {
139981,
},
["Scherwindkaktussamen auswerfen"] = {
139983,
},
["Raptorblattsamen auswerfen"] = {
139986,
},
["Pracht des Leders"] = {
140040,
},
["Pracht der Schuppen"] = {
140041,
},
["Schlangenherz"] = {
140050,
},
["Bergkristall"] = {
140060,
},
["Insigne des Sonnenhäscheransturms"] = {
140143,
},
["Großes Insigne des Sonnenhäscheransturms"] = {
140144,
},
["Insigne der Offensive der Kirin Tor"] = {
140145,
},
["Großes Insigne der Offensive der Kirin Tor"] = {
140147,
},
["Insigne des Shado-Pan-Vorstoßes"] = {
140152,
},
["Lei Shens Grabbeigaben aufschließen"] = {
140156,
},
["Summon Image of Wrathion"] = {
140195,
},
["Großes Belobigungsabzeichen der Offensive der Kirin Tor"] = {
140226,
},
["Großes Belobigungsabzeichen des Sonnenhäscheransturms"] = {
140228,
},
["Großes Belobigungsabzeichen des Shado-Pan-Vorstoßes"] = {
140235,
},
["Goldenes Urterrorhorn"] = {
140249,
},
["Purpurrotes Urterrorhorn"] = {
140250,
},
["Signalgeber der Kirin Tor"] = {
140295,
},
["Signalgeber der Sonnenhäscher"] = {
140300,
},
["Gebräufass"] = {
422465,
},
["Banner der Offensive der Kirin Tor"] = {
140365,
},
["Banner des Sonnenhäscheransturms"] = {
140370,
},
["Geistereisenerz herstellen"] = {
141363,
},
["Kyparit herstellen"] = {
141406,
},
["Kleiner böser Wolf"] = {
141433,
},
["Menageriewächter"] = {
141434,
},
["Netherraumabyssal"] = {
141435,
},
["Wellenspringer"] = {
141436,
},
["Besudelter Wogling"] = {
141437,
},
["Echsenkesselschreiter"] = {
141446,
},
["Westentaschenhäscher"] = {
141447,
},
["Niederer Leerrufer"] = {
141448,
},
["Phönixfalkenjunges"] = {
141449,
},
["Tito"] = {
141450,
},
["Dämonischer Wichtel"] = {
141451,
},
["Verdampfen"] = {
147971,
},
["Waffe"] = {
423956,
423957,
423958,
423959,
423960,
},
["Teepflanze herstellen"] = {
141656,
},
["Regenmohn herstellen"] = {
141657,
},
["Seidenkraut herstellen"] = {
141658,
},
["Schneelilie herstellen"] = {
141659,
},
["Narrenkappe herstellen"] = {
141660,
},
["Entweihtes Kraut herstellen"] = {
141661,
},
["Gahz'rooki"] = {
141789,
},
["Rüstung verzaubern - Gürtel"] = {
141843,
},
["Verrückter Wissenschaftler"] = {
433079,
},
["Rüstung verzaubern - Brustplatte"] = {
141861,
},
["Rüstung verzaubern - Stiefel"] = {
141863,
},
["Rüstung verzaubern - Handschuhe"] = {
141864,
},
["Rüstung verzaubern - Helm"] = {
141865,
},
["Rüstung verzaubern - Hose"] = {
141866,
},
["Rüstung verzaubern - Schultern"] = {
141867,
},
["Ganzkörperschrumpfa"] = {
141917,
},
["Farben sehen"] = {
141930,
},
["Geistertrommeln von Sen'jin"] = {
141970,
},
["Lebendige Flüssigkeit"] = {
142028,
},
["Zähflüssiger Horror"] = {
142029,
},
["Schmutzling"] = {
142030,
},
["Pegasus"] = {
142073,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Kleines Leckerli"] = {
142204,
},
["Berufsschläger"] = {
143625,
},
["Ungeborene Val'kyr"] = {
1294046,
},
["Gepanzerter roter Drachenfalke"] = {
142266,
},
["Geldbräubauch"] = {
142278,
},
["Geysirgewehr der Shado-Pan"] = {
142325,
},
["Jerry steuern"] = {
142372,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Schutzschild"] = {
304119,
},
["Formel: Waffe - Blutiger tanzender Stahl"] = {
142468,
},
["Formel: Waffe - Geist der Eroberung"] = {
142469,
},
["Gepanzerter blauer Drachenfalke"] = {
142478,
},
["Herumstreifende Karawane des Herdhüters"] = {
142515,
},
["Kräftiges Mushan des Grubenkämpfers"] = {
142641,
},
["Impuls"] = {
215264,
},
["Nova"] = {
1272755,
},
["Verzauberter Feendrache"] = {
142878,
},
["Blühendes Urtum"] = {
142880,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Eiserner Anbindepfosten"] = {
142905,
},
["Eisenbeschlagener Geisterstürmer"] = {
142910,
},
["Schlachtstandarte der Dunkelspeere"] = {
142915,
},
["Xan'tishs Flöte"] = {
142917,
},
["Regenstab"] = {
142920,
},
["Versorgungskiste aufstellen"] = {
142933,
},
["Sammeln"] = {
1315312,
1315317,
1315318,
1315319,
},
["Frostwolfbanner aufstellen"] = {
143414,
151088,
},
["Himmlischer Stoff und seine Verwendung"] = {
143626,
},
["Zeradar beschwören"] = {
143637,
},
["Gehärtete prächtige Bälge und ihre Verwendung"] = {
143644,
},
["Ausgeglichener Trilliumbarren und seine Verwendung"] = {
143646,
},
["Wildfeuerfackel werfen"] = {
143654,
},
["Bengel-Bot"] = {
143703,
143714,
},
["Pfiffikus"] = {
143732,
},
["Scheiterhaufen"] = {
447565,
447567,
},
["Aufschließen"] = {
143917,
145690,
155038,
168128,
170675,
176342,
178964,
188889,
210002,
227316,
231495,
245414,
246394,
247060,
252694,
263315,
265685,
268310,
274612,
288658,
292445,
300415,
300464,
302865,
311333,
311806,
316387,
316390,
316391,
316392,
316393,
320139,
329044,
331656,
331657,
332171,
337509,
346000,
353227,
354767,
354851,
359911,
362293,
366949,
367879,
387538,
401840,
404320,
405269,
407192,
411436,
436324,
461223,
1294017,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Stolz"] = {
166361,
},
["Mal der Arroganz"] = {
429241,
436461,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
},
["Waghalsige Verteidigung"] = {
335582,
},
["Mondflausch"] = {
144761,
},
["Mondfangpelz"] = {
144787,
},
["Qilenwächter"] = {
435115,
},
["Nudelsuppe"] = {
149026,
},
["Nudelsuppe Deluxe"] = {
144959,
},
["Nudelsuppe \"Pandarenschatz\""] = {
144960,
},
["Greifhaken"] = {
268431,
291506,
458201,
},
["Nudelwagenbausatz"] = {
145038,
},
["Nudelwagenbausatz Deluxe"] = {
145061,
},
["Nudelwagenbausatz \"Pandarenschatz\""] = {
145062,
},
["Nudelwagen"] = {
145166,
},
["Nudelwagen Deluxe"] = {
145169,
},
["Nudelwagen \"Pandarenschatz\""] = {
145196,
},
["Mondfang"] = {
145133,
},
["Großer Nudelwagenbausatz"] = {
145167,
},
["Großer Nudelwagenbausatz Deluxe"] = {
145170,
},
["Großer Nudelwagenbausatz \"Pandarenschatz\""] = {
145197,
},
["Aspekt von Mondfang"] = {
145255,
},
["Windhose"] = {
433256,
433263,
433264,
433265,
},
["Gewürzte Pomfruchtscheiben"] = {
145305,
},
["Gewürzte Blütensuppe"] = {
145307,
},
["Mangoeis"] = {
145308,
},
["Bauernschmaus"] = {
145309,
},
["Gefüllte Mjampignons"] = {
145310,
},
["Flauschiges Seidenfederomlett"] = {
145311,
},
["Bräu sammeln"] = {
145333,
},
["Ruf der Nebel"] = {
145430,
},
["Lavaspritzer"] = {
353713,
},
["Xu-Fu, Nachwuchs von Xuen"] = {
145696,
},
["Chi-Chi, Küken von Chi-Ji"] = {
145697,
},
["Yu'la, Junges von Yu'lon"] = {
145698,
},
["Zao, Kalb von Niuzao"] = {
145699,
},
["Glyphe 'Engel'"] = {
148275,
},
["Rolle der Auferstehung"] = {
442201,
},
["Arroganz"] = {
234113,
},
["Bereitschaft"] = {
145955,
146019,
146025,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Ausdauer Niuzaos"] = {
146193,
},
["Rausch von Xuen"] = {
146195,
},
["Essenz von Yu'lon"] = {
146197,
440836,
},
["Geist von Chi-Ji"] = {
146199,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Gürtel erschaffen"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
},
["Stiefel erschaffen"] = {
146237,
146260,
146269,
146277,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
},
["Brustrüstung erschaffen"] = {
146238,
146261,
146270,
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
400668,
421761,
},
["Handschuhe erschaffen"] = {
146239,
146263,
146271,
146279,
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
294406,
400682,
421758,
},
["Helm erschaffen"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
400665,
421763,
},
["Gamaschen erschaffen"] = {
146241,
146265,
146273,
146281,
400671,
421764,
},
["Schultern erschaffen"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
},
["Armschienen erschaffen"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
},
["Ring erschaffen"] = {
146244,
168103,
168681,
168704,
168717,
168730,
168743,
168756,
181730,
185217,
187907,
240418,
242862,
252883,
254781,
400686,
421773,
},
["Umhang erschaffen"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
},
["Roben erschaffen"] = {
146278,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Innere Einkehr"] = {
146323,
},
["Verteidigungsmanöver"] = {
146344,
},
["Getreide fangen"] = {
146349,
},
["Taktiker"] = {
146395,
},
["Furorions Essenz"] = {
146428,
},
["Trommeln des Zorns"] = {
146555,
146613,
},
["Dietrich"] = {
146589,
},
["Bogenstoß"] = {
389082,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Boshafter Kriegssäbler der Kaldorei"] = {
146615,
},
["Boshaftes Skelettschlachtross"] = {
146622,
},
["Hergestelltes Hartnäckigkeitsmedaillon des bösartigen Gladiators"] = {
146638,
},
["Glyphe 'Skelett'"] = {
148266,
},
["Glyphe 'Verdampfen'"] = {
148271,
},
["Leerentotem"] = {
176274,
},
["Gul'dans Seelenfalle"] = {
146915,
},
["Elixier der ausdauernden Weisheit"] = {
146939,
},
["Glyphe 'Säule des Lichts'"] = {
148274,
},
["Glyphe 'Waffenmeister'"] = {
148292,
},
["Glyphe 'Unbändiger Elementar'"] = {
148270,
},
["Gul'dans Seelenfalle herstellen"] = {
147002,
},
["Singender Kristall"] = {
147055,
},
["Glyphe 'Inspirierte Hymnen'"] = {
148278,
},
["Klein Bling"] = {
147124,
},
["Buch der Zeitalter"] = {
147226,
},
["Weisheit der Zeitalter"] = {
243877,
},
["Niuzaos Ausdauer"] = {
440838,
},
["Herausforderung"] = {
147286,
},
["Windfeder"] = {
148521,
},
["Last der Ewigkeit"] = {
147343,
},
["Elixier der wandernden Geister"] = {
147412,
},
["Eins mit der Natur"] = {
147420,
},
["Create Class Helm"] = {
147433,
147434,
147435,
},
["Tau des ewigen Morgens"] = {
147476,
},
["Sturmkrähe"] = {
147595,
},
["Rüstungsbehälter öffnen"] = {
147597,
148099,
148103,
148104,
},
["Beutel voll zeitloser Münzen"] = {
147598,
},
["Versunkenen Schatz aufschließen"] = {
147604,
},
["Verfluchter Matrosenhelm"] = {
147643,
},
["Froschregen"] = {
147709,
},
["Abgetrennter Purpurschuppenkopf"] = {
147728,
},
["Glyphe 'Sha'"] = {
148276,
},
["Glyphe 'Geisterraptoren'"] = {
148281,
},
["Glyphe 'Beistand der Ahnen'"] = {
148282,
},
["Skelett"] = {
147963,
},
["Unbändiger Elementar"] = {
147970,
},
["Merkwürdige bronzene Taschenuhr"] = {
147985,
147988,
},
["Blitzkette"] = {
452883,
},
["Schreckensschiff Vazuvius beschwören"] = {
148026,
},
["Eschenblattgeistling"] = {
148046,
},
["Azurblaues Kranichküken"] = {
148047,
},
["Rußschmieds Bömbchen"] = {
148049,
},
["Rubinrotes Tröpfchen"] = {
148050,
},
["Löwenzahnwitzbold"] = {
148051,
},
["Todesnatterjungtier"] = {
148052,
},
["Tröpfchen von Y'Shaarj"] = {
148058,
},
["Glibbriges kleines Sha"] = {
148059,
},
["Jadenebeltänzer"] = {
148060,
},
["Kovok"] = {
148061,
},
["Ominöse Flamme"] = {
148062,
},
["Ranziger Bierlementar"] = {
148063,
},
["Dornzangenkrabbe"] = {
148066,
},
["Schluckfroschling"] = {
148067,
},
["Inspirierte Hymnen"] = {
148074,
},
["Geisterraptoren"] = {
148079,
},
["Beistand der Ahnen"] = {
148080,
},
["Elementarfamiliar beschwören"] = {
148118,
},
["\"Feiner Herr\""] = {
148206,
},
["Ogerspeise verzehren"] = {
148238,
},
["\"Kleine Prinzessin\""] = {
148244,
},
["\"Schrecklicher Pirat\""] = {
148245,
},
["Große rosa Schleife"] = {
148246,
},
["Maske des Zorns"] = {
148361,
},
["Maske der Angst"] = {
148366,
},
["Maske des Hasses"] = {
148367,
},
["Maske der Gewalt"] = {
148368,
},
["Himmlischer Verteidiger"] = {
149228,
},
["Flipps"] = {
148373,
},
["Rauchbrenner der ewigen Pein"] = {
148385,
},
["Schwarze Asche"] = {
148386,
},
["Weiße Asche"] = {
148388,
},
["Brut von Galakras"] = {
148392,
},
["Kriegswolf der Kor'kron"] = {
148396,
},
["Koloss der Kor'kron"] = {
148417,
},
["Rachsüchtiges Stachelschweinchen"] = {
148427,
},
["Aschefellmushan"] = {
148428,
},
["Eid des Feuerwächters"] = {
148429,
},
["Wind der Zeit"] = {
148446,
},
["Donnernde Onyxwolkenschlange"] = {
148476,
},
["Jadenebel"] = {
148523,
},
["Schwach leuchtendes Kraut"] = {
148525,
},
["Klebrige Seide"] = {
148526,
},
["Schwarmling von Gu'chi"] = {
148527,
},
["Krabblerpanzer"] = {
148528,
},
["Reif des zeitverlorenen Seefahrers"] = {
148529,
},
["Harmonisches Stachelschweinchen"] = {
148530,
},
["Geschmolzenes Wort von Ordos"] = {
148533,
},
["Totenglocke von Ordos"] = {
148534,
},
["Flammenschnuppe"] = {
148537,
},
["Schwarzflammendolche"] = {
148538,
},
["Regenstein"] = {
148547,
},
["Blizzardstein"] = {
148548,
},
["Aschestein"] = {
148549,
},
["Sonnenuntergangsstein"] = {
148550,
},
["Jadefeuergeist"] = {
148552,
},
["Ewiger Flammenkessel"] = {
148553,
},
["Seltsame Sporen"] = {
148554,
},
["Goldenes Moos"] = {
148558,
},
["Spektraler Grog"] = {
148565,
},
["Mieser kleiner Helfer"] = {
148567,
},
["Benutzt die Fliegersteuerung"] = {
148577,
},
["Going Undercover: Force Reaction"] = {
148593,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Besatzung der Seepocke beschwören"] = {
148597,
},
["Wolkenschlange des tyrannischen Gladiators"] = {
148618,
},
["Wolkenschlange des erbitterten Gladiators"] = {
148619,
},
["Wolkenschlange des stolzen Gladiators"] = {
148620,
},
["Kauterisierender Kern"] = {
148623,
},
["Wütendes Aschefellmushan"] = {
148626,
},
["Warnschild"] = {
148627,
},
["Himmelslaterne"] = {
148684,
},
["Geisterhaften Braumeister beschwören"] = {
148732,
},
["Spektralen Windläufer beschwören"] = {
148733,
},
["Geisterhaften Nebelwirker beschwören"] = {
148734,
},
["Anhänger herstellen"] = {
148740,
},
["Übermacht"] = {
271546,
},
["Kuriosität erschaffen"] = {
148746,
},
["Goldener Gleiter"] = {
148773,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Glitzer"] = {
219574,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Mut"] = {
345743,
},
["Affenbandengebräu trinken"] = {
305441,
},
["Danger Detector Jump"] = {
149013,
},
["Gefahrensprint"] = {
149018,
},
["Drachenbrühe"] = {
149023,
},
["Das Herz von Fernus beschwören"] = {
149073,
},
["Sha-Kristall herstellen"] = {
149087,
},
["Beutel der ausdauernden Weisheit"] = {
149222,
},
["Übergroßer Beutel der ausdauernden Weisheit"] = {
149223,
},
["Vision of Time Scene 1"] = {
149370,
},
["Vision of Time Scene 2"] = {
149371,
},
["Vision of Time Scene 3"] = {
149372,
},
["Vision of Time Scene 4"] = {
149373,
},
["Vision of Time Scene 5"] = {
149374,
},
["Vision of Time Scene 6"] = {
149375,
},
["Schwarzfelssprengpulver"] = {
149511,
},
["Kanone sabotieren"] = {
149517,
},
["Eine helfende Hand"] = {
340714,
},
["Alteracbräuhund"] = {
149787,
},
["D'kaans Leuchtsignal"] = {
149791,
},
["Murkalot"] = {
149792,
},
["Garlocs Axt"] = {
149797,
},
["Smaragdgrüner Hippogryph"] = {
149801,
},
["Schatzgoblin"] = {
149810,
},
["Außer Gefecht setzen"] = {
149813,
},
["Jog"] = {
149821,
},
["Wasserflügel"] = {
149855,
},
["Krogas Klinge"] = {
149882,
},
["Rakishs Hammer"] = {
149926,
},
["Aufsammeln"] = {
218934,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Splitter"] = {
386985,
},
["Donnerfürstenhaken"] = {
150258,
},
["Siegel von Karabor"] = {
150317,
},
["OnDamage Proc Detector"] = {
150355,
},
["Feuerzorngeist"] = {
150806,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Leerengefängnis"] = {
181098,
},
["Graben"] = {
259523,
370349,
},
["Eberwutspray"] = {
150916,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Mellositkristallstrahl"] = {
151050,
151536,
151724,
},
["Der 10. Geburtstag von WoW"] = {
150986,
},
["Bindende Talismane"] = {
151085,
},
["Leeres Ei"] = {
456505,
},
["Schallmauer"] = {
268531,
},
["Elementarbindung"] = {
399242,
400128,
},
["Flammensturm"] = {
231952,
},
["Teleport: Blutschlägermine"] = {
151895,
},
["Anpassung"] = {
336135,
},
["Kriegsmaschine sabotieren"] = {
152324,
},
["Bipsis schlingernde Scholle"] = {
152421,
},
["Waffen der Eisernen Horde"] = {
152666,
152675,
},
["Todeswindungen"] = {
278659,
},
["Fütterungszeit"] = {
243833,
},
["Send Event"] = {
228544,
234832,
},
["Eisengronn stehlen"] = {
152823,
},
["Lasso"] = {
173686,
174070,
1218551,
},
["Lassobooster"] = {
316043,
},
["Gazlowes Lösung"] = {
152958,
},
["Letzte Riten"] = {
304129,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Todesstachel"] = {
354731,
364926,
},
["Dampfschlot"] = {
452882,
},
["Aura"] = {
425472,
},
["Eiserner Himmelsjäger"] = {
153489,
},
["Gehärtete Rüstung"] = {
153674,
},
["Draenisches Eisenerz erschaffen"] = {
153702,
},
["Silbererz erschaffen"] = {
153811,
},
["Zinnerz erschaffen"] = {
153812,
},
["Golderz erschaffen"] = {
153813,
},
["Eisenerz erschaffen"] = {
153814,
},
["Thoriumerz erschaffen"] = {
153815,
},
["Echtsilbererz erschaffen"] = {
153816,
},
["Mithrilerz erschaffen"] = {
153817,
},
["Teufelseisenerz erschaffen"] = {
153818,
},
["Adamantiterz erschaffen"] = {
153819,
},
["Eterniumerz erschaffen"] = {
153820,
},
["Khoriumerz erschaffen"] = {
153821,
},
["Kobalterz erschaffen"] = {
153822,
},
["Saroniterz erschaffen"] = {
153823,
},
["Obsidiumerz erschaffen"] = {
153824,
},
["Elementiumerz erschaffen"] = {
153825,
},
["Pyriterz erschaffen"] = {
153826,
},
["Klebegranate"] = {
168655,
},
["Schlangenzunge erschaffen"] = {
153838,
},
["Urflechte erschaffen"] = {
153839,
},
["Azsharas Schleier erschaffen"] = {
153841,
},
["Blindkraut erschaffen"] = {
153842,
},
["Wilddornrose erschaffen"] = {
153843,
},
["Beulengras erschaffen"] = {
153844,
},
["Aschenblüte erschaffen"] = {
153845,
},
["Brennnessel erschaffen"] = {
153846,
},
["Drachenzahn erschaffen"] = {
153847,
},
["Traumblatt erschaffen"] = {
153848,
},
["Traumwinde erschaffen"] = {
153849,
},
["Erdwurzel erschaffen"] = {
153850,
},
["Blassblatt erschaffen"] = {
153851,
},
["Teufelsgras erschaffen"] = {
153852,
},
["Feuerblatt erschaffen"] = {
153853,
},
["Feuerblüte erschaffen"] = {
153854,
},
["Geisterpilz erschaffen"] = {
153855,
},
["Goldklee erschaffen"] = {
153856,
},
["Goldenen Sansam erschaffen"] = {
153857,
},
["Golddorn erschaffen"] = {
153858,
},
["Grabmoos erschaffen"] = {
153859,
},
["Gromsblut erschaffen"] = {
153860,
},
["Herzblüte erschaffen"] = {
153861,
},
["Eiskappe erschaffen"] = {
153862,
},
["Eisdorn erschaffen"] = {
153863,
},
["Khadgars Schnurrbart erschaffen"] = {
153864,
},
["Königsblut erschaffen"] = {
153865,
},
["Lichblüte erschaffen"] = {
153866,
},
["Lebenswurz erschaffen"] = {
153867,
},
["Maguskönigskraut erschaffen"] = {
153868,
},
["Manadistel erschaffen"] = {
153869,
},
["Bergsilbersalbei erschaffen"] = {
153870,
},
["Netherblüte erschaffen"] = {
153871,
},
["Alptraumranke erschaffen"] = {
153872,
},
["Lila Lotus erschaffen"] = {
153873,
},
["Zottelkappe erschaffen"] = {
153874,
},
["Trauermoos erschaffen"] = {
153875,
},
["Sturmwinde erschaffen"] = {
153876,
},
["Würgetang erschaffen"] = {
153877,
},
["Sonnengras erschaffen"] = {
153878,
},
["Flitzdistel erschaffen"] = {
153879,
},
["Talandras Rose erschaffen"] = {
153880,
},
["Terozapfen erschaffen"] = {
153881,
},
["Tigerlilie erschaffen"] = {
153882,
},
["Schattenjasmin erschaffen"] = {
153883,
},
["Gertenrohr erschaffen"] = {
153884,
},
["Wildstahlblume erschaffen"] = {
153885,
},
["Titanerz erschaffen"] = {
153890,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Waffe geben"] = {
267594,
326069,
},
["Brandmunition"] = {
264762,
265099,
},
["Mechanischer Weitschreiter"] = {
153982,
},
["Thaelin Schwarzamboss rufen"] = {
154042,
},
["Draenischen Stahlbarren herstellen"] = {
154161,
},
["Trank verabreichen"] = {
453985,
},
["Geist"] = {
419273,
468317,
},
["Garnisonsspezialisierung: Rückrufportal erlernen"] = {
154471,
},
["Wärme"] = {
441110,
441115,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Anhängerin: Waffenschmiedin Na'Shra"] = {
154672,
},
["Krachbummwalze"] = {
154694,
},
["Krachbummtodesraupe"] = {
154696,
},
["Krachbummkanone"] = {
154697,
},
["Krachbummmörser"] = {
154698,
},
["Krachbummflambierer"] = {
154699,
},
["Infernopanzer erschaffen"] = {
154701,
},
["Tiefsteinsalz"] = {
154807,
},
["Miniatur des dunklen Portals beschwören"] = {
154919,
},
["Kriegshorn des Arenameisters"] = {
155042,
},
["Befreien"] = {
340096,
},
["Persönliches Hologramm"] = {
155111,
162214,
},
["Draenisches Fläschchen der Beweglichkeit"] = {
156073,
156561,
},
["Fernrohr"] = {
401432,
},
["Meteorit verarbeiten"] = {
155445,
},
["Gepanzerter Elekkstoßzahn"] = {
155447,
},
["Pilz der Verheißung"] = {
155449,
},
["Vakuumbehandeltes Eichhörnchen"] = {
155485,
},
["Verjüngungsserum"] = {
326376,
},
["enchant gloves - test"] = {
155692,
},
["Schreckensrabe"] = {
155741,
},
["Küken des Schreckens"] = {
155748,
},
["Eisernes Sternchen"] = {
155838,
},
["Taucherkappe aus Froschhaut"] = {
155853,
},
["Tretmine der Eisernen Horde"] = {
155918,
},
["In Brand setzen"] = {
432442,
433362,
},
["Ruf der Schatten"] = {
331993,
},
["Glotz' Raketenspalter"] = {
156050,
162202,
},
["Megawattglühfaden"] = {
156061,
162203,
},
["Großes draenisches Fläschchen der Beweglichkeit"] = {
156064,
156569,
},
["Draenisches Fläschchen der Vielseitigkeit"] = {
156067,
156072,
},
["Draenisches Fläschchen des Tempos"] = {
156069,
},
["Draenisches Fläschchen der Intelligenz"] = {
156070,
156563,
},
["Draenisches Fläschchen der Stärke"] = {
156071,
156564,
},
["Draenisches Fläschchen der Rüstung"] = {
156074,
156567,
},
["Thaelins Notlösung"] = {
156075,
},
["Draenisches Fläschchen der Ausdauer"] = {
156077,
156568,
},
["Großes draenisches Fläschchen des Tempos"] = {
156078,
},
["Großes draenisches Fläschchen der Intelligenz"] = {
156079,
156571,
},
["Großes draenisches Fläschchen der Stärke"] = {
156080,
156572,
},
["Großes draenisches Fläschchen der Vielseitigkeit"] = {
156081,
},
["Großes draenisches Fläschchen der Willenskraft"] = {
156082,
},
["UNBENUTZT"] = {
156083,
},
["Großes draenisches Fläschchen der Ausdauer"] = {
156084,
156576,
},
["Teerbombenexplosion"] = {
156101,
},
["Schattenkrämpfe"] = {
176874,
},
["Weltschrumpfer"] = {
156132,
162206,
},
["Lavaschock"] = {
273448,
},
["Draenischer Trank der Beweglichkeit"] = {
156423,
156577,
},
["Draenischer Trank der Intelligenz"] = {
156426,
156578,
},
["Draenischer Trank der Stärke"] = {
156428,
156579,
},
["Draenischer Trank der Vielseitigkeit"] = {
156430,
156580,
},
["Draenischer Trank der Manakanalisierung"] = {
156432,
156581,
},
["Draenischer Manatrank"] = {
156436,
156582,
},
["Heiltonikum"] = {
156438,
172540,
},
["Draenischer Trank der Verjüngung"] = {
156445,
156584,
},
["UNUSED"] = {
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
},
["Dunkler Stern"] = {
369774,
397632,
397634,
397636,
},
["Draenischer Stein der Weisen"] = {
156560,
157136,
},
["Sichelöl"] = {
156585,
},
["Alchemistenkessel"] = {
160434,
},
["Alchemischer Katalysator"] = {
156587,
},
["Alchemischer Katalysator - Feuerwurz"] = {
156588,
},
["Alchemischer Katalysator - Fliegenfalle"] = {
156589,
},
["Alchemischer Katalysator - Sternenblume"] = {
156590,
},
["Uralchemie"] = {
156591,
},
["Alchemischer Katalysator - Orchidee"] = {
156592,
},
["Alchemischer Katalysator - Lotus"] = {
156593,
},
["Eine Abhandlung über die Alchemie Draenors"] = {
156614,
},
["Mutationsserum"] = {
156624,
},
["Andenken eines Frostwolfveteranen"] = {
156654,
},
["GUMM-E"] = {
156756,
},
["Neuraler Stummschalter"] = {
156779,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Siegel brechen"] = {
356221,
},
["template"] = {
157016,
},
["Geknickter Frostwurzstängel"] = {
157022,
},
["Geknickter Feuerwurzstängel"] = {
157023,
},
["Sekret einer Gorgrondfliegenfalle"] = {
157024,
},
["Sternenblüte"] = {
157025,
},
["Nagrandpfeilkelchblüte"] = {
157027,
},
["Taladororchideenblüte"] = {
157028,
},
["Letztes Urteil"] = {
337247,
},
["Walter"] = {
157066,
},
["Schwarzfelszephyrium"] = {
157067,
},
["Wurmlochteleport"] = {
250796,
299083,
299084,
324031,
},
["Sturmzorn"] = {
301039,
},
["Schwarzfelsfragment"] = {
157516,
},
["Echteisennugget"] = {
157517,
},
["Faszinierender Fruchthut"] = {
157737,
},
["Seelenschänder"] = {
176602,
},
["Köder für kieferlose Schleicher"] = {
158031,
},
["Temperatur messen"] = {
158033,
},
["Köder für dicke Schläfer"] = {
158034,
},
["Köder für blinde Seestöre"] = {
158035,
},
["Köder für Feuerammoniten"] = {
158036,
},
["Köder für Seeskorpione"] = {
158037,
},
["Köder für Tiefenschluckaale"] = {
158038,
},
["Köder für Schwarzwasserpeitschflossen"] = {
158039,
},
["Monstrositätchen"] = {
158261,
},
["Seele läutern"] = {
158278,
323436,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Wilder Safarihelm"] = {
158474,
},
["Pflichtfeiern"] = {
158483,
},
["Goblinische Backkartoffel"] = {
158484,
},
["Safarihelm"] = {
158486,
},
["Goblinischer Bodybuilding Wettbewerb"] = {
158490,
},
["Lederwasserball"] = {
158515,
},
["Eisbärenüberraschung"] = {
158526,
},
["Libelle überfallen"] = {
158533,
},
["Gedankenkontrollgerät"] = {
158581,
},
["Arkane Zerstreuung"] = {
158647,
},
["Flammen entfesseln"] = {
158653,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Fischpheromone"] = {
158693,
},
["Hauch des kritischen Trefferwerts"] = {
158877,
158880,
158892,
158907,
},
["Hauch des Tempos"] = {
158878,
158893,
158895,
158908,
},
["Hauch der Meisterschaft"] = {
158879,
158894,
158909,
158910,
},
["Hauch der Vielseitigkeit"] = {
158881,
158896,
158911,
},
["Gabe des kritischen Trefferwerts"] = {
158884,
158887,
158899,
158914,
},
["Gabe des Tempos"] = {
158885,
158900,
158902,
158915,
},
["Gabe der Meisterschaft"] = {
158886,
158901,
158916,
158917,
},
["Gabe der Vielseitigkeit"] = {
158889,
158903,
158918,
},
["Rohe Tierlederfetzen"] = {
159069,
},
["Jagd"] = {
1245050,
1245054,
1253219,
},
["Mal des Donnerfürsten"] = {
159235,
},
["Mal der Zerschmetterten Hand"] = {
159236,
},
["Kleiner Essensrest"] = {
159296,
},
["Reitet den Wind"] = {
390783,
},
["Monstermöhre"] = {
159581,
},
["Unstillbarer Hunger"] = {
353699,
364752,
},
["Mal des Kriegshymnenklans"] = {
159671,
},
["Mal des Frostwolfs"] = {
159672,
},
["Mal des Schattenmonds"] = {
159673,
},
["Mal des Schwarzfels"] = {
159674,
},
["Herz des Löwen"] = {
364416,
},
["Schatzkarte: Frostfeuergrat"] = {
159960,
},
["Mysteriöse Blumen"] = {
160093,
},
["Anhängerin: Lokra"] = {
160096,
},
["Schredder beschwören"] = {
265293,
},
["Zwergischen Mörsertrupp beschwören"] = {
160178,
},
["Eine Abhandlung über den Bergbau auf Draenor"] = {
160315,
},
["Ein Kompendium der Kräuter Draenors"] = {
160319,
},
["Ratgeber zur Kürschnerei auf Draenor"] = {
160321,
},
["Anglerhandbuch für Draenor"] = {
160326,
},
["Grundlagen des Kochens auf Draenor"] = {
160360,
},
["Unerträgliches Flüstern"] = {
222046,
},
["Mechanischer Axtschnabel"] = {
160403,
162209,
},
["Gepeinigte Seele"] = {
1306916,
},
["Instabile Flammen"] = {
279899,
},
["Schwelende Stiefel"] = {
160688,
},
["Peitsche der Leere"] = {
317290,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Festmahl des Blutes"] = {
160740,
173978,
},
["Außergewöhnlicher Alkohol"] = {
160748,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165835,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison - Attack - Attack Cleanup"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Festmahl der Gewässer"] = {
160914,
173979,
},
["Herzhaftes Elekksteak"] = {
160958,
},
["Schwarzfelsschinken"] = {
160962,
},
["Sautierter Talbuk"] = {
160966,
},
["Geschmorte Flussbestie"] = {
160968,
},
["Rylakcrepes"] = {
160969,
},
["Grollhufwürstchen"] = {
160971,
},
["Gedünstete Skorpione"] = {
160973,
},
["Gegrillter Schlucker"] = {
160978,
},
["Störeintopf"] = {
160979,
},
["Schläferstäbchen"] = {
160981,
},
["Feurige Calamares"] = {
160982,
},
["Sämige Schleichersuppe"] = {
160983,
},
["Meeresschnitzel Talador"] = {
160984,
},
["Schwarzfelsbarbecue"] = {
160986,
},
["Frostiger Eintopf"] = {
160987,
},
["Schläfer Surprise"] = {
160989,
},
["Calamarescrepes"] = {
160999,
},
["Gorgronder Fischsuppe"] = {
161000,
},
["Kleine Sichelfische"] = {
161131,
},
["Elixier der Klarheit"] = {
161135,
},
["Sichelfische"] = {
161225,
},
["Riesige Sichelfische"] = {
161226,
},
["Kleine kieferlose Schleicher"] = {
161230,
},
["Kleine blinde Seestöre"] = {
161231,
},
["Kleine dicke Schläfer"] = {
161232,
},
["Kleine Feuerammoniten"] = {
161234,
},
["Kleine Seeskorpione"] = {
161237,
},
["Kleine Tiefenschluckaale"] = {
161241,
},
["Kleine Schwarzwasserpeitschflossen"] = {
161261,
},
["Schwarzwasserpeitschflossen"] = {
161266,
},
["Tiefenschluckaale"] = {
161267,
},
["Seeskorpione"] = {
161269,
},
["Feuerammoniten"] = {
161270,
},
["Blinde Seestöre"] = {
161272,
},
["Dicke Schläfer"] = {
161273,
},
["Kieferlose Schleicher"] = {
161274,
},
["Riesige Schwarzwasserpeitschflossen"] = {
161275,
},
["Riesige Tiefenschluckaale"] = {
161276,
},
["Riesige Seeskorpione"] = {
161277,
},
["Riesige Feuerammoniten"] = {
161279,
},
["Riesige blinde Seestöre"] = {
161281,
},
["Riesige dicke Schläfer"] = {
161283,
},
["Riesige kieferlose Schleicher"] = {
161284,
},
["S.N.U.R.F.-Kanone"] = {
161398,
},
["Wechseln"] = {
161399,
},
["Blingtron 5000"] = {
161414,
162218,
},
["Sternwurzelknolle"] = {
161495,
},
["Faulatem"] = {
229103,
},
["Königspfauenjunges"] = {
161643,
},
["Gorengasextraktor"] = {
161775,
},
["Eine Abhandlung über die Inschriftenkunde Draenors."] = {
161789,
},
["Ingenieursbedarf"] = {
161836,
},
["Weapon Visual"] = {
377318,
},
["Lehrbuch: Rückzug"] = {
162116,
},
["Lebensechter mechanischer Frosteber"] = {
162135,
162210,
},
["Cybergenetische Mechbrille"] = {
162195,
},
["Nachtsichtmechbrille"] = {
162196,
},
["Plasmamechbrille"] = {
162197,
},
["Klingenschutzmechbrille"] = {
162198,
},
["Eisenschredders Schredder"] = {
162199,
},
["Goblingleiterbausatz"] = {
162204,
},
["Findels Plünderang"] = {
162205,
},
["Tarner 54"] = {
162207,
},
["Ultimatives gnomisches Armeemesser"] = {
162208,
},
["Wurmlochzentrifuge"] = {
162216,
},
["Wechselblaster"] = {
162217,
},
["Sengende Rüstung"] = {
334456,
},
["Erdbrecher"] = {
375685,
397639,
397641,
397643,
435018,
435021,
435023,
435025,
},
["In Garnisonsressourcen umwandeln"] = {
162367,
170888,
175836,
176549,
189386,
},
["Glänzende Perle"] = {
162402,
},
["Transmorphische Tinktur"] = {
162403,
},
["Fressrausch"] = {
278529,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Samedis Fetisch"] = {
162495,
},
["Garnisonsspezialisierung: Fischlieferung erlernen"] = {
162527,
},
["Erhebliches Elixier der Schatten"] = {
162565,
},
["Schriftrolle der Massenteleportation"] = {
162568,
164202,
164203,
},
["Stichflamme"] = {
279909,
},
["Amputieren"] = {
162618,
},
["Ausbildungskampfstein der Prüfung"] = {
162784,
},
["Eisenkartenset"] = {
162887,
},
["Mondkartenset"] = {
162889,
},
["Kriegskartenset"] = {
162890,
},
["Visionendeck"] = {
162891,
},
["Notfallraketenrucksack"] = {
162896,
},
["Verzauberter Staub"] = {
162906,
},
["Geflügeltes Stundenglas"] = {
162914,
},
["Schädel des Krieges"] = {
162916,
},
["Ritterabzeichen"] = {
162918,
},
["Sandmannsbeutel"] = {
162920,
},
["Alptraumhafter Anbindepfosten"] = {
162979,
},
["Kampfübungsstein Bestie"] = {
162984,
},
["Kriegsgeschmiedeter Nachtmahr"] = {
163024,
},
["Grinsender Häscher"] = {
163025,
},
["Geschwärzte Drachenschuppe"] = {
163164,
},
["Tiefseeschuppe"] = {
163168,
},
["Prismatische Schuppe"] = {
163171,
},
["Eisige Drachenschuppe"] = {
163179,
},
["Nerubisches Chitin"] = {
163186,
214492,
},
["Jormungarschuppe"] = {
163188,
},
["Dickes Grollhufleder"] = {
163190,
},
["Kristalldurchströmtes Leder"] = {
163191,
},
["Teufelsschuppen"] = {
163193,
},
["Dämonenhautleder"] = {
163195,
},
["Netherdrachenschuppen"] = {
163202,
},
["Kobraschuppen"] = {
163203,
},
["Windschuppen"] = {
163204,
},
["Reflektierendes Prisma"] = {
163219,
170731,
},
["Dunkelmond-Karte von Draenor"] = {
163294,
},
["Scheiterhaufen anzünden"] = {
163349,
},
["Tor öffnen"] = {
163381,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Prismatische Fokuslinse"] = {
163441,
170732,
},
["Stinkschummerbombe"] = {
163522,
},
["Schimmerstaub"] = {
278917,
},
["Harfe spielen"] = {
346012,
},
["Item - 2H Weapon Proc Instant Damage"] = {
163721,
},
["Item - 2H Weapon Proc Instant AoE Damage"] = {
163722,
},
["Item - Trinket Proc Summon Guardian"] = {
163727,
},
["Garnisonsspezialisierung lernen: Köderfischen"] = {
163738,
},
["Garnisonsspezialisierung lernen: Höhlenbewohner"] = {
163739,
},
["Kalter Biss"] = {
163759,
},
["Reiffrostelementar"] = {
163764,
},
["Fisch werfen"] = {
163769,
},
["Totem zerstören"] = {
211828,
},
["C5"] = {
163879,
},
["Glimmerstrahl"] = {
163909,
},
["Flammenwerfer QR58"] = {
163949,
},
["Knackerrakete G-14"] = {
164197,
},
["Terokrallenjungtier"] = {
164212,
},
["Ka'la von den Frostwölfen anheuern"] = {
164268,
},
["Daleera Mondfang anheuern"] = {
164316,
},
["Sargereiverkleidung herstellen"] = {
164321,
},
["Beratung mit Drek'Thar"] = {
164326,
},
["Gorenverkleidung"] = {
172033,
175832,
},
["Sargereiverkleidung"] = {
164352,
176567,
},
["Vexin beschwören"] = {
164433,
},
["Geschärfte Klauen"] = {
268517,
},
["Dämon beschwören"] = {
180284,
463942,
},
["Geraubter Atem"] = {
169291,
},
["Ring der Dornen"] = {
164987,
},
["Illusionsbildnisse platzieren"] = {
165110,
},
["Gorenanzug"] = {
165120,
},
["Glücksbringer der Blutklauen"] = {
165185,
},
["Steinbrecher"] = {
405075,
},
["Mit Nobundo Zwiesprache halten"] = {
165306,
},
["Rexxar beschwören"] = {
460306,
},
["Arkane Aegis"] = {
1234424,
1234425,
1234426,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Garnisonsspezialisierung erlernen: Minenwache"] = {
165728,
},
["Schmiedesturm"] = {
381698,
},
["Rune des ewigen Verschlingens"] = {
165787,
},
["Feuerstab des Kriegsmeisters"] = {
165804,
},
["Rüstung aufwerten"] = {
225158,
225160,
225161,
239242,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Garnisonsspezialisierung erlernen: Minenloren"] = {
165930,
},
["Gegenstand reparieren"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Schatzkarte: Schattenmondtal"] = {
170681,
},
["Schatzkarte: Gorgrond"] = {
170682,
},
["Schatzkarte: Talador"] = {
170683,
},
["Schatzkarte: Spitzen von Arak"] = {
170684,
},
["Plüschelekk"] = {
166071,
168849,
},
["Signal platzieren"] = {
166074,
},
["Tollwütiger Biss"] = {
328273,
},
["Leerenlauerer"] = {
408063,
},
["Garnisonsspezialisierung erlernen: Felszertrümmerer"] = {
166323,
},
["Machtquelle"] = {
166355,
},
["Stab des Kristallfeuers"] = {
166356,
},
["Ogerblut"] = {
166357,
},
["Kriegsstab der gravierten Klinge"] = {
166359,
},
["Schattenfoliant"] = {
166363,
},
["Waffenkristall"] = {
166366,
},
["Gravierter Kristall"] = {
166430,
},
["Unbeständiger Kristall"] = {
166432,
},
["Karte umdrehen"] = {
166550,
},
["Rüstungspflegeset des Verteidigers"] = {
166592,
},
["Bauchunke beschwören"] = {
166717,
},
["Geistifizierer 12000"] = {
166806,
},
["Zornige Winde"] = {
184920,
},
["Fesselschlüssel"] = {
167020,
},
["A'kumbos Asche"] = {
167253,
},
["Obsidianpetroglyphe der Frostwölfe"] = {
167262,
},
["Ba'ruuns buntes Buffet"] = {
167268,
},
["Flüstern von Rai'Vosh"] = {
167273,
},
["Geist von Shinri"] = {
174004,
},
["Hummerstrokmantie"] = {
167326,
},
["Windzahnbiss"] = {
167329,
},
["Zomstrok"] = {
167336,
},
["Kleiner eiserner Stern"] = {
167362,
},
["Herbstlicher Sprössling"] = {
167389,
},
["Waldsprössling"] = {
167390,
},
["Algensprössling"] = {
167392,
},
["Nachtschattensprössling"] = {
167394,
},
["Frecher Sprössling"] = {
167395,
},
["Sonnensprössling"] = {
167397,
},
["Baumverwandlung"] = {
167399,
},
["Foltergift"] = {
167569,
},
["Klarer Kopf"] = {
288979,
},
["Eisenfalle"] = {
180609,
},
["Geisterhaftes Zicklein"] = {
167731,
},
["Scharf gemachte Falle"] = {
1259472,
1259706,
},
["Kleintier hypnotisieren"] = {
167839,
},
["Murmurs Klagen"] = {
167865,
},
["Forschung: Tinte des Kriegsbinders"] = {
167948,
},
["Ausgrabung"] = {
455799,
},
["Didis kunstvolle Konstruktion"] = {
168121,
169078,
},
["Stufe einstellen"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168389,
},
["Stufe erhöhen"] = {
168154,
168155,
168157,
168235,
168236,
168238,
189387,
},
["Wiederverwertung"] = {
168178,
168179,
168180,
174798,
220971,
220972,
220973,
},
["Lenkrakete XD-57 \"Volltreffer\""] = {
168207,
378089,
},
["Gespeicherter Diskombobulatorstrahl"] = {
168224,
},
["Einwegtaschenflugmaschine beschwören"] = {
168232,
170407,
},
["Ziehen"] = {
170978,
},
["Schmuckstück herstellen"] = {
168339,
168678,
168701,
168714,
168727,
168740,
168753,
},
["Personentransportsystem \"Himmelsschreck\""] = {
168343,
},
["Mikrojetpack GG-117"] = {
168362,
378090,
},
["Gefangener Fisch"] = {
1239108,
},
["Robogockel"] = {
168407,
},
["Köder mit Eisstachelstecher"] = {
168448,
},
["Wachgeschütze"] = {
168551,
},
["Pneumatischer Energiehandschuh"] = {
168555,
168653,
},
["Ulna Drescher anheuern"] = {
168643,
},
["Bruma Sturmstein anheuern"] = {
168645,
},
["Blubberblasenzauberstab"] = {
168657,
},
["Kleines Wiesentramplerkalb"] = {
168668,
},
["Waffe erschaffen"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
},
["Halskette erschaffen"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
400690,
421772,
},
["Hosen herstellen"] = {
168684,
168707,
168720,
168733,
168746,
168759,
},
["Stiefel herstellen"] = {
168687,
168710,
168723,
168736,
168749,
168762,
469460,
},
["Scubisnack"] = {
168697,
},
["Siegel des Todesgriffs"] = {
168793,
},
["Foliant des Blinzelns"] = {
168795,
},
["Buch der Fluggestalt"] = {
168796,
},
["Schriftrolle der Berührung des Verhängnisses"] = {
168797,
},
["Handbuch des Taschendiebes"] = {
168798,
},
["Schrifttafel des Geisterwolfs"] = {
168799,
},
["Zauberfoliant der dämonischen Wandlung"] = {
168800,
},
["Handbuch des heldenhaften Sprungs"] = {
168801,
},
["Buchband des Gefängniswärters"] = {
168802,
},
["Kodex des Aufstiegs"] = {
168803,
},
["Sprudel"] = {
301975,
},
["Hexenzwirnstoff"] = {
168835,
},
["Hexenzwirngarn"] = {
168836,
168864,
},
["Hexenzwirnmantel"] = {
168837,
},
["Hexenzwirngugel"] = {
168838,
},
["Hexenzwirngamaschen"] = {
168839,
},
["Hexenzwirnhandschuhe"] = {
168840,
},
["Hexenzwirnrobe"] = {
168841,
},
["Hexenzwirnarmschienen"] = {
168842,
},
["Hexenzwirnschuhe"] = {
168843,
},
["Hexenzwirngurt"] = {
168844,
},
["Mächtiger Hexenzwirnumhang"] = {
168845,
},
["Wendiger Hexenzwirnumhang"] = {
168846,
},
["Brillanter Hexenzwirnumhang"] = {
168847,
},
["Hexenzwirntasche"] = {
168848,
},
["Kriechender Teppich"] = {
168850,
169952,
},
["Fliegender Miniaturteppich"] = {
168851,
},
["Prächtige Gugel"] = {
168852,
},
["Prächtige Roben"] = {
168853,
},
["Prächtige Gamaschen"] = {
168854,
},
["Hexenzwirnessenz"] = {
168855,
},
["Ass im Ärmel"] = {
278676,
},
["Köder aus Mondpanzerscheren"] = {
168868,
},
["Seekalb"] = {
168977,
},
["Chopperprototyp des Robogenieurs"] = {
169029,
},
["Feuerstuhlprototyp"] = {
169037,
},
["Kuppelschmiers Sperrzahnrad"] = {
169076,
},
["Getriebefederteile"] = {
169080,
},
["Glitzernder Splitter"] = {
169091,
},
["Temporaler Kristall"] = {
169092,
},
["Brunnen des Lebens"] = {
279875,
},
["Urahnenleiche verbrennen"] = {
169216,
},
["Junger Todeswachtverheerer"] = {
169220,
},
["Flag Tanaan Boots"] = {
169254,
},
["Flag Tanaan Ring"] = {
169255,
},
["Flag Tanaan Hands"] = {
169256,
},
["Flag Tanaan Wrist"] = {
169257,
},
["Rüstung bergen"] = {
169335,
},
["Reine Liedblumenserenade"] = {
169356,
},
["Blutstein"] = {
207757,
209984,
1218128,
},
["REUSE"] = {
256010,
},
["Verbesserte Eisenfalle"] = {
180610,
},
["Tödliche Eisenfalle"] = {
180606,
},
["Schreiben der Brennenden Legion"] = {
169464,
},
["Goblinraketenrucksack"] = {
169489,
},
["Stoff durchwirken"] = {
169508,
170566,
},
["Frostverzauberung unterbrechen"] = {
169515,
},
["Giftfass"] = {
173793,
},
["Mikroverteidiger der Draenei"] = {
169666,
},
["Schildmeisterschaft"] = {
184927,
},
["Elekkschmorbraten"] = {
169692,
},
["Geschmolzenes Kernhündchen"] = {
169695,
},
["Mariniertes Elekksteak"] = {
169697,
},
["Gewürztes Elekkrippensteak"] = {
169701,
},
["Vorratstruhe der Allianz öffnen"] = {
169760,
},
["Vorratstruhe der Horde öffnen"] = {
169761,
},
["Schmiedekunst von Draenor"] = {
169923,
},
["Schneiderei von Draenor"] = {
169924,
},
["Lederverarbeitung von Draenor"] = {
169925,
},
["Juwelierskunst von Draenor"] = {
169926,
},
["Anvisieren mit Zeitzaubern unterbinden"] = {
169973,
},
["Elementarfragment"] = {
170221,
},
["Frostig"] = {
170225,
170293,
},
["Hogs"] = {
170267,
},
["Hassfunken junior"] = {
170268,
},
["Netherbrut, Brut der Netherbrut"] = {
170269,
},
["Ikky"] = {
170270,
},
["Firmamentfeuer"] = {
170271,
},
["Panikpusteblume"] = {
170272,
},
["Hydraling"] = {
170273,
},
["Frostwolfgeisterwelpe"] = {
170274,
},
["Auge des Beobachters"] = {
170275,
},
["Seele der Schmiede"] = {
170276,
177169,
},
["Sohn von Sethe"] = {
170277,
},
["Demidosdiener"] = {
170278,
},
["Pfützenschreck"] = {
170279,
},
["Erzfresser"] = {
170280,
},
["Frostwolfwelpe"] = {
170281,
},
["Steinzermalmer"] = {
170282,
},
["Versteckhüterküken"] = {
170283,
},
["Obstjäger"] = {
170285,
},
["Knochenwespe"] = {
170286,
},
["Albinoflusskalb"] = {
170287,
},
["Mechanischer Skorpid"] = {
170288,
176732,
},
["Sturmschwinge"] = {
170289,
},
["Feuerflügel"] = {
170291,
},
["Himmel-Bo"] = {
170292,
},
["Versetzt"] = {
170295,
170298,
},
["Donnerkiste erstellen"] = {
170296,
},
["Kernhund"] = {
170347,
},
["Schnelle Anpassung"] = {
170397,
182073,
},
["Kowalskis Spieluhr"] = {
170398,
},
["Ashranheiltrank"] = {
170403,
},
["Persönlicher Raketenkurier"] = {
170406,
},
["Verkleidung eines Astsassinen"] = {
170425,
},
["Glitzernder Splitter herstellen"] = {
170440,
},
["Temporalen Kristall herstellen"] = {
170443,
},
["LeBlancs Aufzeichnungsgerät"] = {
170453,
178408,
},
["Elementarrunen kombinieren"] = {
170470,
},
["Ehrensache"] = {
170493,
},
["Flinke Reitgerte"] = {
170495,
},
["Klapprige Röntgenbrille"] = {
170522,
},
["Wirbelnder Ashranheiltrank"] = {
170530,
},
["Krixels Wunderserum"] = {
170554,
},
["Pennys Leuchtpistole"] = {
170555,
},
["S.O.S.-Leuchtfeuer"] = {
226748,
285052,
},
["Meister der Peons/Holzfäller beschwören"] = {
170612,
},
["Ruhm der Donnerfürsten"] = {
170627,
},
["Ruhm des Schattenmondklans"] = {
170628,
},
["Ruhm des Schwarzfelsklans"] = {
170629,
},
["Ruhm des Kriegshymnenklans"] = {
170630,
},
["Ruhm des Frostwolfklans"] = {
170631,
},
["Taladitrekristallisierer"] = {
170701,
173016,
},
["Taladitverstärker"] = {
170702,
},
["Leuchtendes Eisenband"] = {
170704,
},
["Bewegliches Eisenband"] = {
170705,
},
["Flüsterndes Eisenband"] = {
170706,
},
["Leuchtender Eisenhalsreif"] = {
170707,
},
["Beweglicher Eisenhalsreif"] = {
170708,
},
["Flüsternder Eisenhalsreif"] = {
170709,
},
["Leuchtendes Schwarzfelsband"] = {
170710,
},
["Bewegliches Schwarzfelsband"] = {
170711,
},
["Flüsterndes Schwarzfelsband"] = {
170712,
},
["Leuchtender Taladitring"] = {
170713,
},
["Beweglicher Taladitring"] = {
170714,
},
["Flüsternder Taladitring"] = {
170715,
},
["Leuchtender Taladitanhänger"] = {
170716,
},
["Beweglicher Taladitanhänger"] = {
170717,
},
["Flüsternder Taladitanhänger"] = {
170718,
},
["Kritischer Taladit"] = {
170719,
},
["Tempotaladit"] = {
170720,
},
["Meisterschaftstaladit"] = {
170721,
},
["Vielseitigkeitstaladit"] = {
170723,
},
["Ausdauertaladit"] = {
170724,
},
["Großer kritischer Taladit"] = {
170725,
},
["Großer Tempotaladit"] = {
170726,
},
["Großer Meisterschaftstaladit"] = {
170727,
},
["Großer Vielseitigkeitstaladit"] = {
170729,
},
["Großer Ausdauertaladit"] = {
170730,
},
["Magmakrabblertarnung"] = {
170755,
},
["Gespräch beginnen"] = {
262222,
262258,
323934,
},
["Kalle die Qualle"] = {
170774,
},
["Ring der gebrochenen Versprechen"] = {
170788,
},
["Zorkras Paranoia"] = {
170830,
},
["Atem von Talador"] = {
170833,
},
["Magmakrabblerillusion"] = {
170839,
},
["Lodernde Schwingen"] = {
170869,
},
["Flammenwalze"] = {
170876,
},
["Rooks Glücksangelschnur"] = {
170886,
},
["Zaubererstein der Ango'rosh"] = {
170895,
},
["Speis & Trank"] = {
192002,
195472,
257427,
257428,
279739,
308429,
308433,
360640,
369166,
396921,
452389,
460938,
462179,
1290927,
1290928,
1291851,
1291855,
1291857,
1291859,
},
["Leckere Taladormahlzeit"] = {
170908,
},
["Eingewickelt."] = {
170932,
},
["Taladorgift"] = {
170935,
},
["Saberonkatzenschlecker"] = {
170937,
},
["Lauffeuer"] = {
288755,
398872,
432445,
433356,
},
["Schlangenfeuerwerk"] = {
171074,
171083,
},
["Liebesvogelküken"] = {
171118,
},
["Roter Holzschlitten"] = {
171164,
192060,
},
["Mopsige Feuerfreuden"] = {
171182,
},
["Mystisches Frühlingsbouquet"] = {
171222,
},
["Schriftrolle des Geschichtenerzählens"] = {
171234,
},
["Schriftrolle der Unsichtbarkeit"] = {
171245,
},
["Schriftrolle des Stadtportals"] = {
171247,
259731,
278212,
1263901,
},
["Rolle des Schutzes"] = {
171249,
},
["Schriftrolle der Geschwindigkeit"] = {
171250,
},
["Garnisonsruhestein"] = {
171253,
},
["Fahrtenhelm"] = {
171260,
},
["Fahrtenrobe"] = {
171261,
},
["Fahrtenhosen"] = {
171262,
},
["Reisehelm"] = {
171263,
},
["Reisetunika"] = {
171264,
},
["Reisegamaschen"] = {
171265,
},
["Aufarbeitungsset für Lederwaren"] = {
171266,
173362,
},
["Mächtiger polierter Umhang"] = {
171267,
},
["Wendiger polierter Umhang"] = {
171268,
},
["Brillanter polierter Umhang"] = {
171269,
},
["Schmiegsamer Schulterschutz"] = {
171270,
},
["Schmiegsamer Helm"] = {
171271,
},
["Schmiegsame Gamaschen"] = {
171272,
},
["Schmiegsame Handschuhe"] = {
171273,
},
["Schmiegsame Weste"] = {
171274,
},
["Schmiegsame Armschienen"] = {
171275,
},
["Schmiegsame Stiefel"] = {
171276,
},
["Schmiegsamer Taillenschutz"] = {
171277,
},
["Wandererschulterschutz"] = {
171278,
},
["Wandererhelm"] = {
171279,
},
["Wanderergamaschen"] = {
171280,
},
["Wandererhandschuhe"] = {
171281,
},
["Wanderertunika"] = {
171282,
},
["Wandererarmschienen"] = {
171283,
},
["Wandererstiefel"] = {
171284,
},
["Wanderergürtel"] = {
171285,
},
["Lederpolitur"] = {
171286,
},
["Polierte Ledertasche"] = {
171288,
},
["Polierte Bergbautasche"] = {
171289,
},
["Polierte Schreibertasche"] = {
171290,
},
["Reitzaumzeug"] = {
171291,
},
["Geschmolzener Pfad"] = {
171352,
},
["Bemaltes Ei"] = {
171361,
171363,
171376,
},
["Arkanes Gefängnis"] = {
171366,
},
["Beutebombe"] = {
171439,
},
["Blutschreitergronnling"] = {
171436,
},
["Kostüm \"Verrückter Alchemist\""] = {
171470,
},
["Kostüm \"Sternchen\""] = {
171479,
},
["Buschhuhn"] = {
171500,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Kampfübungsstein Wasserwesen"] = {
171515,
},
["Kampfübungsstein Drachkin"] = {
171516,
},
["Kampfübungsstein Humanoiden"] = {
171517,
},
["Kampfübungsstein Flugwesen"] = {
171518,
},
["Kampfübungsstein Untote"] = {
171519,
},
["Kampfübungsstein Kleintiere"] = {
171520,
},
["Kampfübungsstein Magiewesen"] = {
171521,
},
["Kampfübungsstein Elementare"] = {
171522,
},
["Kampfübungsstein Mechanoiden"] = {
171523,
},
["Makelloser Kampfübungsstein"] = {
171525,
},
["Lodernder Flammenkrabbler"] = {
171552,
},
["Feuriger Verteidiger"] = {
171554,
},
["Rachegeist"] = {
171567,
},
["Federgetriebene Stachelfalle"] = {
171571,
},
["Geist der Sorgen"] = {
171573,
},
["Geist des Friedens"] = {
171574,
},
["Geist der Ängstlichkeit"] = {
171575,
},
["Schnelle Demontage"] = {
171604,
},
["Liebesstrahl"] = {
171607,
},
["Herrliches Feuerwerk"] = {
171615,
},
["Dorrhautklippentrampler"] = {
171616,
},
["Zugerittener Eishuf"] = {
171617,
},
["Alte Lederhaut"] = {
171618,
},
["Tundraeishuf"] = {
171619,
},
["Bluthufbulle"] = {
171620,
},
["Eisenhufzerstörer"] = {
171621,
},
["Scheckiger Wiesentrampler"] = {
171622,
},
["Zugerittener Wiesentrampler"] = {
171623,
},
["Schattenfellperlzahn"] = {
171624,
},
["Staubige Steinhaut"] = {
171625,
},
["Gepanzerter Eisenzahn"] = {
171626,
},
["Schwarzstahlkampfeber"] = {
171627,
},
["Felshauerkampfeber"] = {
171628,
},
["Gepanzerter Frosteber"] = {
171629,
},
["Gepanzerter Klingenrücken"] = {
171630,
},
["Frostebenenkampfeber"] = {
171632,
},
["Wilder Geiferzahn"] = {
171633,
},
["Domestizierter Klingenrücken"] = {
171634,
},
["Riesige Kaltschnauze"] = {
171635,
},
["Mächtiger Grauhauer"] = {
171636,
},
["Zugerittener Felshauer"] = {
171637,
},
["Zugerittener Flussfläzer"] = {
171638,
},
["Qualmender Helm"] = {
171691,
},
["Qualmende Brustplatte"] = {
171692,
},
["Qualmende Schienbeinschützer"] = {
171693,
},
["Stahlgeschmiedete Großaxt"] = {
171694,
},
["Stahlgeschmiedeter Säbel"] = {
171695,
},
["Stahlgeschmiedeter Dolch"] = {
171696,
},
["Stahlgeschmiedeter Hammer"] = {
171697,
},
["Stahlgeschmiedeter Schild"] = {
171698,
},
["Echtstahlschleifer"] = {
171699,
173347,
},
["Echtstahlschulterstücke"] = {
171700,
},
["Echtstahlhelm"] = {
171701,
},
["Echtstahlschienbeinschützer"] = {
171702,
},
["Echtstahlstulpen"] = {
171703,
},
["Echtstahlbrustplatte"] = {
171704,
},
["Echtstahlarmschützer"] = {
171705,
},
["Echtstahlstiefel"] = {
171706,
},
["Echtstahltaillenschutz"] = {
171707,
},
["Echtstahlessenz"] = {
171708,
},
["Stahlgeschmiedete Essenz"] = {
171710,
},
["Zauberstab der Neutralisierung"] = {
171722,
},
["Zauberstab des Manadiebstahls"] = {
171723,
},
["Zauberstab des Blitzschlagschildes"] = {
171725,
},
["Nats Hakenwurfköder"] = {
171740,
},
["Leerenritual"] = {
318286,
318479,
318480,
1227314,
},
["Starkbierlementar"] = {
171758,
},
["Dampfbetriebener Würstchengrill"] = {
171760,
},
["Flagge des Braufests"] = {
171761,
},
["Lesen"] = {
278436,
303993,
343890,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
359657,
359658,
359706,
366983,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
},
["Blixtraz' Kanone"] = {
171772,
},
["Ananassitzpolster"] = {
171775,
},
["Knallgrünes Sitzpolster"] = {
171776,
},
["Zhevrasitzpolster"] = {
171779,
},
["Safarisitzpolster"] = {
171780,
},
["Steuerung für Krachbummschredder"] = {
171782,
},
["Positiv"] = {
171804,
},
["Saphirblaue Flussbestie"] = {
171824,
},
["Mooshautflussfläzer"] = {
171825,
},
["Schlammrückenflussbestie"] = {
171826,
},
["Höllenfeuerbestie"] = {
171827,
},
["Sonnenfalke der Spitzen"] = {
171828,
},
["Schattenmähnenstürmer"] = {
171829,
},
["Flinker Brisenschreiter"] = {
171830,
},
["Zugerittenes Silberfell"] = {
171831,
},
["Brisenschreiterhengst"] = {
171832,
},
["Heller Dornzehrer"] = {
171833,
},
["Boshafter Kriegswidder"] = {
171834,
},
["Boshafter Kriegsraptor"] = {
171835,
},
["Stahlzahngarn"] = {
171836,
},
["Terrorzahn des Kriegshymnenklans"] = {
171837,
},
["Gepanzerter Frostwolf"] = {
171838,
},
["Eisenflankenkriegswolf"] = {
171839,
},
["Kaltflammenhöllenbestie"] = {
171840,
},
["Zugerittener Knurrer"] = {
171841,
},
["Schneller Frostwolf"] = {
171842,
},
["Rauchgrauer Terrorwolf"] = {
171843,
},
["Staubmähnenterrorwolf"] = {
171844,
},
["Todesrad des Kriegsherrn"] = {
171845,
},
["Kettenrad des Champions"] = {
171846,
},
["Glutmähnenschlachtross"] = {
171847,
},
["Kriegsyeti des Herausforderers"] = {
171848,
},
["Sonnenhautgronnling"] = {
171849,
},
["Llothienstreuner"] = {
171850,
},
["Nachtheuler der Garn"] = {
171851,
},
["Die Sonne"] = {
171891,
},
["Verfluchte Birmakatze"] = {
171912,
},
["Schrödinger"] = {
171915,
},
["\"Yipp-Saron\"-Kostüm"] = {
171930,
},
["Baupläne lernen"] = {
171936,
},
["Finalize Buildings"] = {
171942,
},
["Edelkostüm: Lichkönig"] = {
171958,
},
["Schleimkostüm"] = {
172004,
},
["Ghulkostüm"] = {
172006,
},
["Monstrositätenkostüm"] = {
172009,
},
["Spukkostüm"] = {
172017,
},
["Stachelschwanzgift"] = {
172023,
},
["Spinnenkostüm"] = {
172022,
},
["Blühende Rose"] = {
172027,
},
["Lila Phantom"] = {
172047,
},
["Santos Sonne"] = {
172049,
},
["Nachtdämon"] = {
172052,
},
["Schneeeule"] = {
172053,
},
["Donnerstockdonner"] = {
172074,
},
["Spitzhacke eines Peons"] = {
172100,
},
["Ziri'ak aktivieren"] = {
172102,
},
["Der sanfte Griff der Metzelblüte"] = {
172107,
},
["Leerensplitter"] = {
174014,
176875,
1248973,
},
["Auge von Anzu"] = {
172318,
172665,
},
["Schwarzwassergegengift"] = {
172368,
172541,
},
["Feuerammonitenöl"] = {
172376,
172542,
},
["Handbuch: Verschwinden"] = {
172399,
},
["Leerenerfüllt"] = {
220335,
},
["Zelt aufstellen"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Frostwyrmei"] = {
172445,
},
["Uralter Nestwächter"] = {
172632,
},
["Lese"] = {
172694,
},
["Schriftrolle der Erfrischung"] = {
172548,
},
["Zersetzende Verseuchung"] = {
172609,
},
["Zauberstab des Todes"] = {
172641,
},
["Leitstein des Draenorarchäologen"] = {
172644,
},
["Karte des Draenorarchäologen"] = {
172645,
},
["Frostfeuerreflektor"] = {
172693,
},
["Landhai"] = {
172695,
},
["Pepe"] = {
181943,
242014,
},
["Cocktail"] = {
172786,
},
["Feuer entzünden"] = {
172809,
},
["Relikt von Rukhmar"] = {
172929,
},
["Lantikorschlüpfling"] = {
172998,
},
["Bienen! BIENEN! BIIIIEEENEN!"] = {
173102,
},
["Froststurm"] = {
173120,
363535,
364544,
},
["AAAH!"] = {
173125,
},
["Bedrohliche Beben"] = {
278709,
},
["Kill Credit to Player Only"] = {
345526,
},
["Schildtronischer Schild"] = {
173260,
173309,
},
["Bzzzt!"] = {
456414,
},
["Mechaknallrakete"] = {
173266,
173308,
},
["Hemets Herzsucher"] = {
173287,
173289,
},
["Mal des Blutenden Auges"] = {
173323,
},
["Echtstahlverformer"] = {
173353,
173355,
},
["Eisbombe"] = {
173357,
214584,
},
["Gruseloger"] = {
173359,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Kleiner Fußball"] = {
173416,
},
["Aufwerten!"] = {
173490,
},
["Wachkommandant Bransons Aufschlag"] = {
173520,
},
["Zangarspore"] = {
173532,
},
["Blutrote Spore"] = {
173542,
},
["Umbrafennspore"] = {
173543,
},
["Meeresspore"] = {
173544,
},
["Brillante Spore"] = {
173547,
},
["Furchterregende Schlachtstandarte"] = {
173703,
175087,
},
["Illusion: Beweglichkeit"] = {
173716,
},
["Illusion: Meister des Kampfes"] = {
173717,
},
["Illusion: Berserker"] = {
173718,
},
["Illusion: Große Zaubermacht"] = {
173719,
},
["Illusion: Kreuzfahrer"] = {
173720,
},
["Illusion: Elementarkraft"] = {
173721,
},
["Illusion: Scharfrichter"] = {
173722,
217253,
},
["Illusion: Feurige Waffe"] = {
173723,
},
["Illusion: Versteckt"] = {
173724,
},
["Illusion: Erdrutsch"] = {
173725,
},
["Illusion: Lebensdiebstahl"] = {
173726,
},
["Illusion: Mungo"] = {
173727,
217255,
},
["Illusion: Vergiftet"] = {
173728,
217768,
},
["Illusion: Machtstrom"] = {
173729,
217263,
},
["Illusion: Zauberflut"] = {
173730,
},
["Illusion: Schlagen"] = {
173731,
},
["Illusion: Unheilige Waffe"] = {
173732,
},
["Aktivieren"] = {
302513,
302624,
309460,
312743,
335664,
351760,
352830,
386198,
390961,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["ROLKOR SCHMETTERN"] = {
173835,
},
["Buch der Garnisonsbaupläne"] = {
173838,
},
["Brennende Klinge"] = {
189363,
},
["Kleintier versteinern"] = {
173893,
},
["Geist von Bashiok"] = {
173895,
},
["Ogerbrauausrüstung"] = {
173910,
},
["Schmettalupagus"] = {
173914,
},
["Kostüm: Pirat der Eisernen Horde"] = {
173956,
},
["Ruf der Wolfsmutter"] = {
173982,
},
["Trank der fahlen Sicht"] = {
174018,
},
["Hallender Verrat"] = {
174021,
},
["Opfergabe für die Rabenmutter"] = {
174031,
},
["Ausbildungsknurrer herbeirufen"] = {
174216,
},
["Ausbildungseishuf herbeirufen"] = {
174218,
},
["Ausbildungswiesentrampler herbeirufen"] = {
174219,
},
["Ausbildungsflussfläzer herbeirufen"] = {
174220,
},
["Ausbildungsfelshauer herbeirufen"] = {
174221,
},
["Ausbildungssilberfell herbeirufen"] = {
174222,
},
["Anhänger umschulen"] = {
174254,
},
["Volltreffer"] = {
177269,
272935,
},
["Arkankristallmodul herstellen"] = {
174418,
},
["Extraordinärer Wurm"] = {
174471,
},
["Auktionskontrollmodul herstellen"] = {
174513,
},
["Zu universellem Sprachmodul kombinieren"] = {
174515,
},
["Zu Superkühlmodul kombinieren"] = {
174521,
},
["Zu zyklischem Spannungsmodul kombinieren"] = {
174522,
},
["Super!"] = {
174524,
},
["Fiese Type"] = {
174528,
},
["Fischrogen"] = {
174551,
},
["Händler wecken"] = {
174569,
},
["Nesingwarys verlorenes Horn"] = {
174650,
},
["Beschwörungsschriftrolle: Yu'lon, die Jadeschlange"] = {
174662,
},
["Chili der Legion"] = {
174707,
},
["Signalhorn"] = {
174760,
},
["Tanzen lernen"] = {
174828,
},
["Hearthstone-Profi"] = {
174829,
},
["Habt Dank!"] = {
174841,
},
["Roher mordlustiger Piranha"] = {
174862,
},
["Energieschub!"] = {
174914,
},
["Illusion: Blutsauger"] = {
174979,
217262,
},
["Test Flask"] = {
175021,
},
["Illusion: Jadegeist"] = {
175070,
217266,
},
["Illusion: Frostbrand"] = {
175071,
217448,
},
["Illusion: Flammenzunge"] = {
175072,
217447,
},
["Illusion: Windzorn"] = {
175074,
217450,
},
["Illusion: Lebensgeister"] = {
175076,
217446,
},
["Illusion: Felsbeißer"] = {
175078,
217449,
},
["Illusion: Besserung"] = {
175085,
217264,
},
["Illusion: Flussgesang"] = {
175086,
},
["Illusion: Flammen von Ragnaros"] = {
217451,
},
["Wildes Festmahl"] = {
175215,
},
["Nats Köder"] = {
175369,
},
["Kraftverstärkung"] = {
175439,
},
["Hyperverstärkung"] = {
175456,
},
["Fokusverstärkung"] = {
175457,
},
["Signierte Hearthstone-Karte"] = {
175513,
},
["Auf in die Speerspießerfestung"] = {
175604,
},
["Auf nach Karabor"] = {
175608,
},
["Tapferkeit des Rates"] = {
175623,
},
["Klaue der Ausgestoßenen"] = {
175630,
},
["Spottender Schädel"] = {
175632,
},
["Inspirierende Schlachtstandarte"] = {
175637,
176300,
},
["Smaragddrache"] = {
175700,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Dr. Zwickys wilder Ritt"] = {
175754,
},
["Tickendes Geräusch"] = {
175759,
},
["Arakkoagötze"] = {
175761,
},
["Notizen eines Kartografen von Draenor"] = {
175764,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Flügel der Ausgestoßenen"] = {
175771,
},
["Draenischer Hurtigkeitstrank"] = {
175790,
},
["Draenischer Trank der lebhaften Aktion"] = {
175817,
},
["Reine Wut"] = {
175821,
},
["Draenisches Elixier des Wasserwandelns"] = {
175841,
},
["Blutdieb"] = {
175877,
},
["Alchemiegeheimnisse von Draenor"] = {
175880,
},
["Schatzkarte erwerben: Frostfeuer"] = {
175887,
},
["Schatzkarte erwerben: Schattenmondtal"] = {
175894,
},
["Schatzkarte erwerben: Gorgrond"] = {
175895,
},
["Schatzkarte erwerben: Talador"] = {
175896,
},
["Schatzkarte erwerben: Spitzen von Arak"] = {
175897,
},
["Schatzkarte erwerben: Nagrand"] = {
175898,
},
["Hauptmannspfeife"] = {
175914,
},
["Giftzähne"] = {
274590,
},
["Buch der Wiedergeburt"] = {
176021,
},
["Unsichtbar"] = {
250873,
307195,
},
["Minenarbeiterkaffee"] = {
176049,
},
["Grobs schickes Bräu"] = {
176057,
},
["Schneidergeheimnisse von Draenor"] = {
176058,
},
["Entfesselter Wahnsinn"] = {
176059,
},
["Gut erhaltene Spitzhacke"] = {
176061,
},
["Finstere Sporen"] = {
176064,
},
["Juwelenschliffgeheimnisse von Draenor"] = {
176087,
},
["Lederverarbeitungsgeheimnisse von Draenor"] = {
176089,
},
["Schmiedegeheimnisse von Draenor"] = {
176090,
},
["Draenischer Beweglichkeitstrank des Raufbolds"] = {
176107,
},
["Draenischer Intelligenztrank des Raufbolds"] = {
176108,
},
["Draenischer Stärketrank des Raufbolds"] = {
176109,
},
["Heiltonikum der Kampfgilde"] = {
176114,
230038,
},
["Immergrünpfauenküken"] = {
176137,
},
["Schildwachengefährte"] = {
176140,
},
["Geflüster des Wahnsinns"] = {
176151,
},
["Leerrufer beschwören"] = {
176166,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Gamons heldenhafter Geist"] = {
176179,
},
["Millhaus verdoppeln"] = {
176180,
},
["Geheimnisvolles Fass"] = {
176212,
},
["Avianas Feder"] = {
176282,
},
["Lilians Warnschild"] = {
176310,
},
["Hat Château Migraine"] = {
176372,
},
["Château Migraine trinken"] = {
176378,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Moroes' berühmte Politur"] = {
176438,
},
["Apfel werfen"] = {
176457,
},
["Kybs törichte Beharrlichkeit"] = {
176460,
},
["Kombinieren"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176934,
319109,
420286,
463482,
1254539,
1255825,
1255826,
1255827,
1255828,
1276358,
},
["Aus den Schatten"] = {
184918,
},
["Berührung der Naaru"] = {
176594,
},
["Feuerzorntotem"] = {
176595,
},
["Li-La-Launeschädel"] = {
176665,
},
["Kitzeltotem"] = {
176669,
},
["Seeleninhalation"] = {
176681,
},
["Verteidigungskristall von Shattrath beschwören"] = {
176706,
},
["Schwarzer Wirbelwind"] = {
176750,
},
["Goren-\"Stamm\"-Walze"] = {
176759,
},
["Eisensternkugel"] = {
176762,
},
["Riskanter Rückruf"] = {
176766,
},
["Seelenretter"] = {
176785,
},
["Spannschraubenschrecken"] = {
176873,
},
["Sicht des Zyklopen"] = {
176876,
},
["Lub-Dub"] = {
176878,
},
["Ätzende Heilung"] = {
176879,
},
["Turbulentes Emblem"] = {
176881,
},
["Turbulenter Fokussierkristall"] = {
176882,
},
["Turbulente Phiole des Toxins"] = {
176883,
},
["Turbulentes Relikt der Verlogenheit"] = {
176884,
},
["Turbulentes Siegel des Trotzes"] = {
176885,
},
["Verärgerter Braufestbrief"] = {
176887,
},
["Hearthstone-Spielbrett"] = {
176888,
},
["Goldene Hearthstone-Karte: Lord Jaraxxus"] = {
176889,
},
["Siegerhand"] = {
176890,
},
["Stachel beschwören"] = {
176893,
},
["Farondis' Aufzeichnungen"] = {
176894,
},
["Siegesflagge des Kriegsherrn"] = {
176897,
},
["Gnombobulator"] = {
176898,
},
["Banner des Gladiators"] = {
176899,
176900,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Superklebrige Glitzerbombe"] = {
176905,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Eisenfaust"] = {
176948,
},
["Rangari Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Meisterkonstrukteur Romuul"] = {
176952,
},
["Verteidigerin Onaala"] = {
176953,
},
["Konstrukteur Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Mondschatten"] = {
176956,
},
["Daleera Mondfang"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Admiral Taylor"] = {
176960,
},
["Beschützerin Illona"] = {
176961,
},
["Fleischklops"] = {
176962,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Erzmagier Vargoth"] = {
176965,
},
["Phylarch der Immergrüne"] = {
176966,
},
["Aknor Stahlbringer"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Millhaus Manasturm"] = {
176971,
},
["Lantresor von der Klinge"] = {
176972,
},
["Goldmähne"] = {
176973,
260175,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Kimzee Quetschpfeife"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Krallenpriester Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Genussbot 8000"] = {
176992,
},
["Seelenbinderin Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Krähe"] = {
176998,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Kloppertopp"] = {
177002,
},
["Glirin"] = {
177003,
},
["Bruto"] = {
177004,
},
["Grubenkämpfer Vaandaam"] = {
177005,
},
["Geist des knochigen Xais"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Kleriker Maluuf"] = {
177008,
},
["Karg Blutfuror"] = {
177009,
},
["Professorin Teufelsflamme"] = {
177010,
},
["Morgensucher Rukaryx"] = {
177011,
},
["Kicherknochen"] = {
177012,
},
["Verteidigerin Heluun"] = {
177013,
},
["Dunkle Waldläuferin Velonara"] = {
177014,
},
["Hulda Schattenklinge"] = {
177015,
},
["Magister Krelas"] = {
177017,
},
["Magistra Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Klingenmeisterin Na'Shra"] = {
177021,
},
["Gronnjäger Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Umberfell"] = {
177027,
},
["Schattenjäger Rala"] = {
177028,
},
["Kaz die Kreischende"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Morgenglanz"] = {
177031,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Verzaubergeheimnisse von Draenor"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Inschriftengeheimnisse von Draenor"] = {
177045,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Ingenieursgeheimnisse von Draenor"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Barbarisches Heilmittel"] = {
177154,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Schwerttechnik"] = {
177189,
},
["Morketh Klingenschrei"] = {
177190,
},
["Miall"] = {
177191,
},
["Beschützermedaillon der Sha'tar"] = {
177192,
},
["Weg der Leere"] = {
177206,
},
["Botanitarnung"] = {
177207,
},
["Albinoschimärling"] = {
177212,
},
["Weg der Flamme"] = {
177214,
},
["Kaliriküken"] = {
177215,
},
["Zwergkuh"] = {
177216,
},
["Schnapper"] = {
177217,
},
["Junger Talbuk"] = {
177218,
},
["Hüfchen"] = {
177219,
},
["Schelmischer Zephir"] = {
177221,
},
["Verspielter Frostkin"] = {
177222,
},
["Glitschschockaal"] = {
177223,
},
["Lachender Steinkin"] = {
177224,
},
["Kichernde Flamme"] = {
177225,
},
["Distelstrauchknospe"] = {
177226,
},
["Sonnenfeuerkaliri"] = {
177227,
},
["Todesstachelskorpid"] = {
177228,
},
["Sandpanzerrassler"] = {
177229,
},
["Zunderwelpe"] = {
177230,
},
["Falscher Knöchelhauer"] = {
177231,
},
["Argi"] = {
177232,
},
["Slurf"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Klippenhufkitz"] = {
177235,
},
["Zunderweberspinnling"] = {
177236,
},
["Spiegelpanzersandkrabbler"] = {
177237,
},
["Knochenschlange"] = {
177238,
},
["Tinti"] = {
177239,
},
["Junger Oktopus"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Käpt'n Fips"] = {
177243,
},
["Käpt'n Klack"] = {
177244,
},
["Überladene Belagerungsmaschine"] = {
177246,
},
["Überladener Verwüster"] = {
177247,
},
["Schlag in die Magengrube"] = {
177248,
},
["Trainingsschuhe"] = {
177250,
},
["Stützräder"] = {
177257,
},
["Riesiger Ogerkopf"] = {
177258,
},
["Entsetzliche Säure"] = {
177260,
},
["Magische Irreführung"] = {
177261,
},
["Seelenschnitter"] = {
177262,
},
["Seelenweben"] = {
177263,
},
["Beweglichkeit der Arakkoa"] = {
177265,
},
["Verbessertes Meucheln"] = {
177266,
},
["Heroische Proklamation"] = {
177267,
},
["Immergrüner Flor"] = {
177270,
},
["Gliedmaßenspalter"] = {
177271,
},
["Titanische Verteidigung"] = {
177272,
},
["Bildnis benutzen"] = {
177301,
},
["Bildnis herstellen"] = {
177302,
},
["Schattenbeerensaft"] = {
177304,
},
["Leerenlaterne"] = {
177305,
},
["Kleintierabwehrkanone"] = {
177309,
},
["Echteisenabzug"] = {
177363,
},
["Plötzliche Klarheit"] = {
177594,
},
["Kopf oder Zahl"] = {
177597,
367464,
},
["Verjüngen"] = {
330615,
},
["Verkleidung: Krieger der Kor'kron"] = {
177655,
},
["Siegesflagge"] = {
177739,
177759,
},
["Insigne von Vol'jins Speer"] = {
177780,
},
["Insigne von Wrynns Vorhut"] = {
177781,
},
["Rostige Gewölbetür öffnen"] = {
177956,
},
["Angesammelte Macht"] = {
178122,
},
["Erfahrungsschub"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1303631,
},
["Trommeln der Wut"] = {
178207,
178208,
},
["Eiserne Brustrüstung"] = {
178209,
178217,
178225,
178227,
},
["Eiserne Beinrüstung"] = {
178210,
178218,
178221,
178228,
},
["Eiserne Handschuhe"] = {
178211,
178219,
178222,
178229,
},
["Eiserner Helm"] = {
178212,
178216,
178224,
178226,
},
["Eiserne Schultern"] = {
178213,
178220,
178223,
178230,
},
["Stahlgeschmiedete Axt"] = {
178243,
},
["Stahlgeschmiedete Aegis"] = {
178245,
},
["Verzaubertes Tarot"] = {
178248,
},
["Geistermischen"] = {
178251,
178252,
178253,
178254,
},
["Kostüm: Kriegshymnenorc"] = {
178305,
},
["Illusion: Glorreiche Tyrannei"] = {
217454,
},
["Illusion: Sieg der Ursprünglichen"] = {
217455,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Lauwarme Yakbrühe"] = {
178398,
},
["Rüstungsverbesserung erschaffen"] = {
178444,
212000,
240860,
},
["Waffenverbesserung erschaffen"] = {
178445,
},
["Netherenergie"] = {
224153,
},
["Anhänger aufwerten"] = {
178473,
},
["Soldatenfutter"] = {
193399,
201514,
201541,
201561,
},
["Handbuch: Scharfschießen"] = {
178545,
},
["Verzauberter Kristall des Einfrierens"] = {
178651,
},
["Verzauberter Kristall der Auffrischung"] = {
178653,
},
["Beständige Phiole der Schnelligkeit"] = {
178660,
},
["Seelenedelstein"] = {
178787,
},
["Tonnenweise Tücher beschwören"] = {
179001,
},
["Waffenstapel"] = {
179071,
281937,
},
["Akademieroben von Nar'thalas"] = {
179186,
},
["Akademiehut von Nar'thalas"] = {
179187,
},
["Akademiezauberstab von Nar'thalas"] = {
179188,
},
["Buch der Akademie von Nar'thalas"] = {
179189,
},
["Quetschpfeifs \"Nitrosprit\""] = {
179198,
},
["Chauffeur beschwören"] = {
179244,
179245,
},
["Credit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
},
["Leerenkralle des dunklen Sterns"] = {
179478,
},
["Riss versiegeln"] = {
179501,
},
["Asche zu Asche"] = {
179546,
363677,
364370,
},
["Ersatz für unbewaffneten Angriff"] = {
189023,
},
["Groteske"] = {
179811,
},
["Abyssius"] = {
179831,
},
["Fragment des Zorns"] = {
179832,
},
["Fragment des Leidens"] = {
179833,
},
["Fragment der Begierde"] = {
179834,
},
["Schwester der Versuchung"] = {
179835,
},
["Faulstink"] = {
179836,
},
["Irrwisch des Hyjal"] = {
179837,
},
["Mikroverteidiger der Sonnenklingen"] = {
179838,
},
["Chaoswelpe"] = {
179839,
},
["Getriebener Diener"] = {
179840,
},
["K'ute"] = {
179841,
},
["Cancel Backup Aura"] = {
179856,
},
["Blick des Dunkelmonds"] = {
179869,
},
["Doppelt verfluchte Arakkoafeder"] = {
179872,
},
["Dunkelmond-Starrer"] = {
179873,
},
["Ringe werfen"] = {
179880,
},
["Krachbummpanzersteuerung"] = {
179892,
},
["Großmutter Geyah"] = {
179922,
},
["Kal'gor der Ehrenhafte"] = {
179923,
},
["Bruma Sturmstein"] = {
179925,
},
["Hinweisschild"] = {
179942,
},
["Phiole des Feuerschluckers"] = {
179950,
},
["Renn-MiniZep"] = {
179954,
},
["Karierte Flagge"] = {
179969,
},
["Dunkelmond-Kanone"] = {
179971,
},
["Schreckliches Antlitz"] = {
462158,
},
["Sonnenberührte Feder von Rukhmar"] = {
180420,
},
["Rukhmars heiliges Angedenken"] = {
180441,
},
["Mystischer Runensäbler"] = {
180545,
},
["Kampfstimulanzien"] = {
180550,
},
["Aggramars Segen"] = {
197102,
},
["Leibwächterschrumpfer"] = {
181642,
},
["\"Legenden von Azeroth\" freischalten"] = {
180698,
},
["Anhängerfähigkeit umlernen"] = {
180702,
},
["Anhängereigenschaft umlernen"] = {
180703,
},
["\"Die Brennende Legion\" freischalten"] = {
180706,
},
["Rutschiges Eis"] = {
327508,
},
["Aufwertung"] = {
180733,
180734,
180735,
180736,
246711,
247249,
247251,
293779,
293780,
361234,
361235,
404501,
404504,
},
["Verlorene Missionsbefehle"] = {
180744,
},
["Salziges Kalmarröllchen"] = {
180757,
},
["Eingelegter Aal"] = {
180758,
},
["Extragroßes Fischbrötchen"] = {
180759,
},
["Peitschflossenfilet"] = {
180760,
},
["Butterstör"] = {
180761,
},
["Schläfersushi"] = {
180762,
},
["Garnisonsspäherbericht"] = {
180833,
},
["Aschenbringer aufnehmen"] = {
180850,
225110,
},
["Eilauftrag: Scheune"] = {
180905,
},
["Eilauftrag: Sägewerk"] = {
180906,
},
["Malinoths Blut"] = {
180953,
},
["Erhöhte erhaltene Heilung"] = {
180959,
},
["Erhöhte Gesundheit"] = {
180960,
},
["Erhöhte Heilungsregeneration"] = {
180961,
},
["Erhöhtes Tempo"] = {
180963,
},
["Erhöhter kritischer Schaden"] = {
180964,
},
["Erhöhte Laufgeschwindigkeit"] = {
180965,
},
["Verringerter erlittener körperlicher Schaden"] = {
180966,
},
["Verringerter Kontrollverlust"] = {
180967,
},
["Erhöhter regelmäßiger Schaden"] = {
180968,
},
["Erhöhter Begleiterschaden"] = {
180969,
},
["Erhöhte Kraft"] = {
180970,
},
["Ultimatives Kampftraining"] = {
181062,
},
["Reshads flüchtige Mixtur"] = {
181071,
},
["Eichenherz"] = {
181072,
},
["Runenverzierter Urstein"] = {
181083,
},
["Blutbeschmiertes Banner der Eisernen Horde"] = {
181084,
},
["Grago"] = {
181086,
},
["Fanal der Legion"] = {
181088,
},
["Arkanes Hochfelsrelikt"] = {
181095,
},
["Eilauftrag: Zwergenbunker"] = {
181215,
},
["Eilauftrag: Kriegswerkstatt"] = {
181217,
},
["Eilauftrag: Kräutergarten"] = {
181219,
181220,
},
["Eilauftrag: Mondsturzausgrabung"] = {
181221,
},
["Eilauftrag: Frostwallmine"] = {
181222,
},
["Eilauftrag: Alchemielabor"] = {
181228,
181229,
181507,
},
["Eilauftrag: Schmiede"] = {
181230,
181231,
181520,
},
["Eilauftrag: Verzauberungsatelier"] = {
181232,
181233,
181524,
},
["Eilauftrag: Ingenieurlabor"] = {
181234,
181235,
181525,
},
["Eilauftrag: Schreibstube"] = {
181236,
181237,
181519,
},
["Eilauftrag: Juwelenschleiferei"] = {
181238,
181239,
181522,
},
["Eilauftrag: Gerberei"] = {
181240,
181241,
181518,
},
["Eilauftrag: Maßschneiderei"] = {
181242,
181243,
181521,
},
["Eilauftrag: Heiligtum des Gladiators"] = {
181244,
},
["Eilauftrag: Handelsposten"] = {
181245,
181246,
},
["Eilauftrag: Gnomische Werkstatt"] = {
181249,
},
["Eilauftrag: Goblinwerkstatt"] = {
181250,
},
["Missionsabschlussbericht"] = {
181253,
},
["\"Zorn des Lichkönigs\" freischalten"] = {
181277,
},
["\"Das Weltenbeben\" freischalten"] = {
181280,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Ogerkumpel erlernen"] = {
181523,
},
["Ornithologe erlernen"] = {
181529,
},
["Wildling erlernen"] = {
181530,
},
["Mechaniker erlernen"] = {
181531,
},
["Freilassen"] = {
254830,
},
["\"Das Herz Pandarias\" freischalten"] = {
181570,
},
["\"Welten unter Belagerung\" freischalten"] = {
181575,
},
["\"Sturmwind\" freischalten"] = {
181576,
},
["\"Auf hoher See\" freischalten"] = {
181577,
},
["\"Eisenschmiede\" freischalten"] = {
181578,
},
["\"Kaltes Gebirge\" freischalten"] = {
181579,
},
["\"Nachtweise\" freischalten"] = {
181580,
},
["\"Gnomeregan\" freischalten"] = {
181581,
},
["\"Tüftlerstadt\" freischalten"] = {
181583,
},
["\"Exodar\" freischalten"] = {
181584,
},
["\"Der Fluch der Worgen\" freischalten"] = {
181585,
},
["\"Orgrimmar\" freischalten"] = {
181586,
},
["\"Kriegsmarsch\" freischalten"] = {
181587,
},
["\"Unterstadt\" freischalten"] = {
181588,
},
["\"Donnerfels\" freischalten"] = {
181589,
},
["\"Mulgoreebene\" freischalten"] = {
181590,
},
["\"Zul'Gurub-Voodoo\" freischalten"] = {
181591,
},
["\"Die Zandalari\" freischalten"] = {
181592,
},
["\"Silbermond\" freischalten"] = {
181596,
},
["\"Rettet den Kriegshäuptling\" freischalten"] = {
181598,
},
["\"Der Weg des Mönchs\" freischalten"] = {
181599,
},
["\"Lied von Liu Lang\" freischalten"] = {
181600,
},
["\"Engel\" freischalten"] = {
181601,
},
["\"Geist\" freischalten"] = {
181602,
},
["\"Gebirge\" freischalten"] = {
181603,
},
["\"Magie\" freischalten"] = {
181604,
},
["\"Der Schwarze Tempel\" freischalten"] = {
181605,
},
["\"Unbesiegbar\" freischalten"] = {
181607,
},
["\"Oper von Karazhan\" freischalten"] = {
181609,
},
["\"Das Argentumturnier\" freischalten"] = {
181611,
},
["Foliant der magischen Elemente"] = {
181638,
},
["Transmutation: Wildblut"] = {
181643,
},
["Foliant der Elementarsteine"] = {
181651,
},
["Erkundungsmission"] = {
181652,
},
["\"Klagelied der Hochgeborenen\" freischalten"] = {
181654,
},
["\"Feendrachen\" freischalten"] = {
181655,
},
["\"Totems des Grauschlunds\" freischalten"] = {
181656,
},
["\"Berge des Donners\" freischalten"] = {
181657,
},
["\"Dunkelmond-Karussell\" freischalten"] = {
181658,
},
["\"Die Insel Shalandis\" freischalten"] = {
181659,
},
["Kvaldirverkleidung"] = {
193226,
},
["Wilde Ausdauer"] = {
181706,
},
["Hosen erschaffen"] = {
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
},
["Schmuckstück erschaffen"] = {
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
},
["S.E.L.F.I.E.-Kamera"] = {
181765,
},
["Helyas Laterne"] = {
181790,
},
["Profi-Objektiv für die S.E.L.F.I.E.-Kamera"] = {
181883,
},
["S.E.L.F.I.E.-Kamera 2.0"] = {
181884,
},
["Tragbares Audiofon aufstellen"] = {
182015,
},
["Elothirs Segen"] = {
182111,
},
["Rätsel des Echtstahls"] = {
182116,
},
["Urkonstruktion"] = {
182120,
},
["Lederhandwerk der Ahnen"] = {
182121,
},
["Urweberei"] = {
182123,
},
["Der Geist des Krieges"] = {
182125,
},
["Urjuwelierskunst"] = {
182127,
},
["Temporale Bindung"] = {
182129,
},
["Teufelswelpe"] = {
184480,
},
["Klingenknochenhaken"] = {
182226,
},
["Unbeugsamer Wille"] = {
335629,
},
["Tiefenmurloc"] = {
182284,
},
["Pikkolo des Flammenfeuers"] = {
182346,
},
["Foto-B.O.M.B.E"] = {
182512,
},
["Rabenbärverkleidung"] = {
192999,
},
["Mondbrunnenwasser"] = {
182536,
},
["Odyns Ruf"] = {
182568,
},
["Vertrag unterzeichnen"] = {
192924,
},
["Aspekt von Ursol"] = {
182665,
},
["Aspekt von Shakama"] = {
182723,
},
["Aspekt von Elune"] = {
182724,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Teufelsstahlvernichter"] = {
182912,
},
["Leysteinarmschützer"] = {
182928,
182962,
182970,
},
["Leysteintaillenschutz"] = {
182929,
182963,
182971,
},
["Leysteinschulterstücke"] = {
182930,
182964,
182972,
},
["Leysteinbeinschützer"] = {
182931,
182965,
191931,
},
["Leysteinhelm"] = {
182932,
182966,
191929,
},
["Leysteinstulpen"] = {
182933,
182967,
191930,
},
["Leysteinstiefel"] = {
182934,
182968,
191928,
},
["Leysteinbrustplatte"] = {
182935,
182969,
182973,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Dämonenstahlarmschützer"] = {
182944,
182974,
182982,
},
["Dämonenstahltaillenschutz"] = {
182945,
182975,
182983,
},
["Dämonenstahlschulterstücke"] = {
182946,
182976,
182984,
},
["Dämonenstahlbeinschützer"] = {
182947,
182977,
182985,
},
["Dämonenstahlhelm"] = {
182948,
182978,
182986,
},
["Dämonenstahlstulpen"] = {
182949,
182979,
182987,
},
["Dämonenstahlstiefel"] = {
182950,
182980,
182988,
},
["Dämonenstahlbrustplatte"] = {
182951,
182981,
182989,
},
["Schätze von Sturmheim"] = {
182957,
},
["Schätze von Azsuna"] = {
182958,
},
["Leysteinhufplatten"] = {
182993,
182999,
},
["Verderbte Unheilschwinge"] = {
183117,
},
["Schmiede benutzen"] = {
183149,
},
["Leysteinrüstungsset"] = {
183359,
},
["Sphäre der Zerstörung"] = {
225133,
},
["Elementarinfusion"] = {
218295,
},
["Teufelsschild"] = {
253277,
256055,
},
["Düsterschwingenalpha anlocken"] = {
183546,
},
["Runenverzierte Schriftrolle"] = {
183614,
},
["Zorn der Eredar"] = {
183617,
},
["Zauberschutz von Sargeras"] = {
183650,
},
["Mit Teufelseffekten erfüllen"] = {
183659,
},
["Entweihtes Schattenmondinsigne"] = {
183775,
},
["Durchstöbern"] = {
304621,
},
["Bissiger Kriegsroboschreiter"] = {
183889,
},
["Herausforderung an die Schwarzfänge!"] = {
183918,
183973,
183975,
},
["Verpestender Rauchschwenker"] = {
183927,
},
["Plötzliche Eingebung"] = {
183929,
},
["Anzus verfluchte Feder"] = {
183932,
},
["Nie endender Hunger"] = {
183942,
},
["Sethes Starren"] = {
183951,
},
["Mondwasserphiole"] = {
183959,
},
["Prophezeiung der Furcht"] = {
184066,
},
["Geistfragment"] = {
221873,
},
["Heulender Wahnsinn"] = {
184249,
},
["Blutnebel des Grubenlords"] = {
184257,
},
["Brennender Spiegel"] = {
184270,
},
["Seelenkondensator"] = {
184291,
},
["Dämonenstahlbarren"] = {
184442,
},
["Leysteinvorkommen"] = {
184454,
184456,
184457,
},
["Verirrter Netherwelpe"] = {
184481,
},
["Glutwelpe"] = {
184482,
},
["Leysteinflöz"] = {
184484,
184485,
184486,
},
["Lebender Leystein"] = {
184488,
184489,
184490,
},
["Teufelsschiefervorkommen"] = {
184492,
184493,
184494,
},
["Teufelsschieferflöz"] = {
184496,
184497,
184498,
},
["Lebender Teufelsschiefer"] = {
184500,
184501,
184502,
},
["Infernoschwefel"] = {
184504,
184505,
},
["Geister verschmelzen"] = {
184618,
},
["Teufelsschattenemission"] = {
184670,
},
["Phiole der Dämonenläuterung"] = {
184727,
},
["Kilroggs totes Auge"] = {
184762,
},
["Tyrannisches Dekret"] = {
184767,
},
["Geschmeidigkeit der Wildkatze"] = {
184877,
},
["Tapferer Wächter"] = {
184878,
},
["Gedeihen"] = {
184879,
},
["Unheilige Windung"] = {
184897,
},
["Eisige Auslöschung"] = {
184898,
},
["Herr der Wildnis"] = {
184900,
},
["Weitblick"] = {
184901,
},
["Schwärze"] = {
184902,
},
["Wilder Arkanist"] = {
184903,
},
["Pyrosog"] = {
184904,
},
["Splitterlanze"] = {
184905,
},
["Flüssige Bewegung"] = {
184906,
},
["Sengende Strahlen"] = {
184908,
},
["Gunst des Retters"] = {
184910,
},
["Gebündelte Rache"] = {
184911,
},
["Disziplin der Naaru"] = {
184912,
},
["Unversehrtheit"] = {
184914,
},
["Geistige Ermüdung"] = {
184915,
},
["Giftmörder"] = {
184916,
},
["Ausweidende Klinge"] = {
184917,
},
["Elementardonner"] = {
184919,
},
["Ebbe und Flut"] = {
184921,
273597,
},
["Epidemie"] = {
184922,
},
["Gul'dans Meute"] = {
184923,
},
["Brandstifter"] = {
184924,
},
["Taktischer Vormarsch"] = {
184925,
},
["Zorn des Berserkers"] = {
184926,
},
["Bissiger Kriegskodo"] = {
185052,
},
["Alptraumglocke"] = {
185055,
},
["Brennende Fackel"] = {
185109,
268808,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Blutrote Phiole"] = {
212198,
224557,
},
["Dunkelmond-Abenteurer"] = {
185381,
},
["Pechschwärze"] = {
185394,
},
["Nitroelektrischer Schock"] = {
185443,
},
["Gebräu der Überlegenheit"] = {
185464,
},
["Tinktur der Überlegenheit"] = {
185470,
},
["Gebräu der Flexibilität"] = {
185471,
},
["Tinktur der Flexibilität"] = {
185472,
},
["Gebräu der Abwehr"] = {
185474,
},
["Tinktur der Abwehr"] = {
185475,
},
["Tinktur der Geschmeidigkeit"] = {
185476,
},
["Gebräu der Geschmeidigkeit"] = {
185477,
},
["Gebräu der Verteidigung"] = {
185478,
},
["Tinktur der Verteidigung"] = {
185479,
},
["Gebräu der Replikation"] = {
185480,
},
["Tinktur der Replikation"] = {
185481,
},
["Gebräu der Eile"] = {
185482,
},
["Tinktur der Eile"] = {
185483,
},
["Gebräu der Präzision"] = {
185484,
},
["Tinktur der Präzision"] = {
185485,
},
["Dunkelmond-Heiltonikum"] = {
185490,
},
["Gladiatorenheiltrank"] = {
185491,
},
["Dunkelmond-Doughnut von gestern"] = {
185587,
},
["Geisterschalenkrabbe"] = {
185591,
},
["Blorp"] = {
185601,
},
["Zerstörer bauen"] = {
185603,
189658,
},
["Bilgenpumpe"] = {
185606,
},
["Dicke rote Rakete"] = {
185696,
},
["Zitronenkrautfilet"] = {
185703,
185704,
},
["Opulentes Dunkelmond-Festmahl"] = {
185705,
185706,
},
["Zuckerglasiertes Fischfestmahl"] = {
185708,
185709,
},
["Seemannskolbenflöte"] = {
185712,
},
["Schätze von Val'sharah"] = {
185719,
},
["U-Boot bauen"] = {
185842,
189660,
},
["Seidengewebte Armschienen"] = {
185934,
185942,
},
["Seidengewebter Hüftgurt"] = {
185935,
185943,
},
["Seidengewebte Schulterklappen"] = {
185936,
185944,
},
["Seidengewebte Pantalons"] = {
185937,
208353,
},
["Seidengewebte Kapuze"] = {
185938,
208351,
},
["Seidengewebte Handschuhe"] = {
185939,
208350,
},
["Seidengewebte Pantoffeln"] = {
185940,
208352,
},
["Seidengewebte Robe"] = {
185941,
185945,
},
["Machtgetränkte seidengewebte Armschienen"] = {
185946,
185954,
},
["Machtgetränkter seidengewebter Hüftgurt"] = {
185927,
185947,
185955,
},
["Machtgetränkte seidengewebte Schulterklappen"] = {
185928,
185948,
185956,
},
["Machtgetränkte seidengewebte Pantalons"] = {
185929,
185949,
185957,
},
["Machtgetränkte seidengewebte Kapuze"] = {
185930,
185950,
185958,
},
["Machtgetränkte seidengewebte Handschuhe"] = {
185931,
185951,
185959,
},
["Machtgetränkte seidengewebte Pantoffeln"] = {
185932,
185952,
185960,
},
["Machtgetränkte seidengewebte Robe"] = {
185933,
185953,
185961,
},
["Seidengewebtes Schirmtuch"] = {
186091,
},
["Seidengewebtes Triumphtuch"] = {
186094,
},
["Seidengewebter Überwurf"] = {
186097,
},
["Seidengewebtes Tuch"] = {
186100,
},
["Machtgetränktes seidengewebtes Schirmtuch"] = {
186106,
186107,
186108,
},
["Machtgetränktes seidengewebtes Triumphtuch"] = {
186109,
186110,
186111,
},
["Machtgetränkter seidengewebter Überwurf"] = {
186112,
186113,
186114,
},
["Machtgetränktes seidengewebtes Tuch"] = {
186115,
186116,
186117,
},
["Die Klingen des gefallenen Prinzen"] = {
190435,
},
["Schlachtschiff bauen"] = {
186222,
189659,
},
["Transportschiff bauen"] = {
186223,
},
["Trägerschiff bauen"] = {
186225,
},
["Brummer"] = {
186299,
},
["Lodernder Terrorwolf"] = {
186305,
},
["Großmeister der Arena"] = {
186318,
},
["Ausdauer des Champions"] = {
186323,
},
["Umsicht des Champions"] = {
186325,
},
["Seidengewebter Ranzen"] = {
186388,
},
["Seidengewebeset"] = {
186514,
},
["Klappriger Gleiter"] = {
186530,
},
["Brennendes Seuchenbehältnis"] = {
186745,
},
["Doppelschlag"] = {
384157,
},
["Gespräch"] = {
363492,
},
["Teufelsblutgronnling des wilden Gladiators"] = {
186828,
},
["Loslösen"] = {
186839,
339586,
},
["Kristall veredeln"] = {
186840,
},
["Schotlingtarnung"] = {
186842,
},
["Heilige Macht"] = {
186987,
},
["Hochleistungsnebelleuchten"] = {
187001,
},
["Abgerichtete Haie"] = {
187002,
},
["Foliant der Geheimnisse"] = {
187146,
},
["Höllenfeuerjuwel"] = {
187150,
},
["Geisterschleier"] = {
187349,
},
["Kanonen signalisieren"] = {
187352,
},
["Mystisches Abbild"] = {
187356,
},
["Leuchtender Sporensegler"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["Staubige Sporenschwinge"] = {
187383,
},
["Blutdornjungtier"] = {
187384,
},
["Unzerstörbarer Knochen"] = {
187399,
},
["Schädel des irren Häuptlings"] = {
187451,
},
["Kraftvolle Lederpolitur"] = {
187489,
},
["Kraftvolle stahlgeschmiedete Essenz"] = {
187490,
},
["Kraftvolle Echtstahlessenz"] = {
187491,
},
["Kraftvolle Hexenzwirnessenz"] = {
187492,
},
["Kraftvoller Taladitverstärker"] = {
187493,
},
["Kraftvoller Waffenkristall"] = {
187494,
},
["Kraftvolles verzaubertes Tarot"] = {
187495,
},
["Verbesserte Mündungsvertrichterung"] = {
187496,
},
["Bidirektionalverpuffungsreduktionator"] = {
187497,
},
["Wilde Lederpolitur"] = {
187513,
},
["Wilde stahlgeschmiedete Essenz"] = {
187514,
},
["Wilde Echtstahlessenz"] = {
187515,
},
["Wilde Hexenzwirnessenz"] = {
187516,
},
["Wilder Taladitverstärker"] = {
187517,
},
["Wilder Waffenkristall"] = {
187518,
},
["Wildes verzaubertes Tarot"] = {
187519,
},
["Taladitschlagbolzen"] = {
187520,
},
["Infrablaublockerlinsen"] = {
187521,
},
["Entdeckung"] = {
319244,
319246,
319247,
},
["Verderbter Nestwächter"] = {
187532,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Sprengladungen platzieren"] = {
187547,
},
["Lilablassblaues Kalb"] = {
187555,
},
["Stabilisieren"] = {
247414,
435393,
},
["Teufelsberührter Kampfübungsstein"] = {
187567,
},
["Maalus"] = {
187605,
187615,
},
["Nithramus"] = {
187607,
187611,
},
["Thorasus"] = {
187608,
187614,
},
["Sanctus"] = {
187609,
187613,
},
["Etheralus"] = {
187610,
187612,
},
["Makelloser kritischer Taladit"] = {
187750,
},
["Makelloser Tempotaladit"] = {
187754,
},
["Makelloser Meisterschaftstaladit"] = {
187755,
},
["Makelloser Ausdauertaladit"] = {
187757,
},
["Bomb Collected Credit"] = {
187657,
},
["Die perfekte Blüte"] = {
187676,
},
["Kohlenbecken des Erwachens"] = {
187748,
},
["Schillernder Blitz"] = {
187892,
},
["Schillernde Rute"] = {
187935,
},
["Machtinfusion"] = {
187958,
},
["Uralter Heiltrank"] = {
188016,
188297,
188299,
188300,
},
["Uralter Manatrank"] = {
188017,
188301,
188302,
188303,
},
["Uralter Verjüngungstrank"] = {
188018,
188304,
188305,
188306,
},
["Destillat aus roher Magie"] = {
188019,
188307,
188308,
188309,
},
["Sylvanelixier"] = {
188020,
188310,
188311,
188312,
},
["Lawinenelixier"] = {
188021,
188313,
188314,
188315,
},
["Himmelslauftrank"] = {
188024,
188319,
188320,
188321,
},
["Infernaler Alchemistenstein"] = {
188026,
188322,
188323,
188324,
},
["Trank der tödlichen Anmut"] = {
188027,
188325,
188326,
188327,
},
["Trank des Alten Krieges"] = {
188028,
188328,
188329,
188330,
},
["Unbeugsamer Trank"] = {
188029,
188331,
188332,
188333,
},
["Leywirbeltrank"] = {
188030,
188334,
188335,
188336,
},
["Fläschchen des geflüsterten Pakts"] = {
188031,
188337,
188338,
188339,
},
["Fläschchen des Siebten Dämons"] = {
188033,
188340,
188341,
188342,
},
["Fläschchen der zahllosen Armeen"] = {
188034,
188343,
188344,
188345,
},
["Fläschchen der zehntausend Narben"] = {
188035,
188346,
188347,
188348,
},
["Geisterkessel"] = {
188036,
188349,
188350,
188351,
},
["Zurückgelassener Hai"] = {
188084,
},
["Geisterfläschchen"] = {
188116,
},
["Bauen"] = {
190713,
191189,
191190,
191191,
},
["Persönliches Rampenlicht"] = {
188172,
},
["Hinweis 3"] = {
188193,
},
["Höhlenpilzstuhl"] = {
188194,
},
["Ein klitzekleiner Wikingerhelm"] = {
188226,
},
["Eisenbarts Hut"] = {
188228,
},
["Ein klitzekleiner Ninjamantel"] = {
188230,
},
["Schwert der Wahrheit"] = {
188232,
},
["Ein klitzekleiner Plattenhelm"] = {
188239,
},
["Ein klitzekleiner Piratenhut"] = {
188241,
},
["Munitionsreserven"] = {
188250,
},
["Automatischer Himmelsscanner"] = {
188251,
},
["Heizkessel"] = {
188252,
},
["Zusätzliche Kojen"] = {
188253,
},
["Teufelsrauchwerfer"] = {
188254,
},
["Nahrungsvorrat"] = {
188255,
},
["Geisterhaftes Fernglas"] = {
188256,
},
["Interner Gyrostabilisator"] = {
188257,
},
["Nitrotanks"] = {
188259,
},
["Q43-Radaumacherminen"] = {
188260,
},
["Raubeinige Besatzung"] = {
188261,
},
["Schallverstärkerfeld"] = {
188262,
},
["Echteisenruder"] = {
188263,
},
["Tuskarrfischernetz"] = {
188264,
},
["Unsinkbar"] = {
188265,
},
["Wrackbergungsmodul"] = {
188266,
},
["Skaggldrynk"] = {
188316,
188317,
188318,
},
["Teufelsflammenlagerfeuer"] = {
188401,
},
["Brustschutz des Höllenfeuers"] = {
188421,
},
["Handschuhe des Höllenfeuers"] = {
188422,
},
["Helm des Höllenfeuers"] = {
188423,
},
["Beinkleider des Höllenfeuers"] = {
188425,
},
["Schultern des Höllenfeuers"] = {
188426,
},
["Insigne des Höllenfeuers"] = {
188427,
},
["Der 11. Geburtstag von WoW"] = {
188454,
},
["Käferspray"] = {
188466,
},
["Stinkendes Maul"] = {
215404,
},
["Ewiger Hunger"] = {
208985,
},
["Fledermausmoschus"] = {
188696,
},
["Tödliche Schatten"] = {
340092,
},
["Schätze des Hochbergs"] = {
188741,
},
["Destillierte Essenz von Zanzil"] = {
188756,
},
["Kerzennehmer"] = {
188769,
},
["Wilde Transmutation"] = {
188800,
188801,
188802,
},
["Schatzsuche"] = {
188843,
370090,
370304,
},
["Gegenstand aufwerten"] = {
188845,
},
["Köder für Dämonenschlundfrenzys"] = {
188904,
},
["Geheimnis des Schleims"] = {
189016,
},
["Teufelsblutgronnling des unbändigen Gladiators"] = {
189043,
},
["Teufelsblutgronnling des kriegstreibenden Gladiators"] = {
189044,
},
["Kristallene Schwerter"] = {
214838,
},
["Handelsvertrag: Ausgestoßene Arakkoa"] = {
189205,
},
["Havis Horn"] = {
189244,
},
["Verderbter urzeitlicher Obelisk"] = {
189269,
},
["Splitter von Cyrukh"] = {
189357,
},
["Kohlefaustgronnling"] = {
189364,
},
["Medaillon der Legion"] = {
189389,
},
["In Öl umwandeln"] = {
189419,
},
["Boot des Kapitäns beschwören"] = {
189439,
},
["Die Zwillingsklingen des Betrügers"] = {
189916,
},
["Skollers Beutel voll Eichhörnchenleckerlis"] = {
189561,
},
["Macht verleihen"] = {
278427,
},
["Leyflammenbrenner"] = {
189624,
},
["Magische Eichel"] = {
189664,
},
["Du nahmen Kerze"] = {
189807,
},
["Zur Werft teleportieren"] = {
189838,
},
["Erinnerung an den Mutterbaum"] = {
339064,
},
["Bienen!"] = {
441135,
},
["Eilauftrag: Werft"] = {
189962,
},
["Teufelspirscher der Illidari"] = {
189998,
},
["Wächter des Hains"] = {
189999,
},
["Knurps"] = {
190020,
},
["Leuchtpfötchen beschwören"] = {
190035,
},
["Murkidan beschwören"] = {
190036,
},
["Giftpfeil"] = {
264402,
},
["Schatzkarte erwerben: Tanaandschungel"] = {
190180,
},
["Gerettetes Jungtier beschwören"] = {
190288,
},
["Helbrims Spezial"] = {
190337,
},
["Massenmahlung - Frostwurz"] = {
190381,
},
["Massenmahlung - Feuerwurz"] = {
190382,
},
["Massenmahlung - Gorgrondfliegenfalle"] = {
190383,
},
["Massenmahlung - Sternenblume"] = {
190384,
},
["Massenmahlung - Nagrandpfeilkelch"] = {
190385,
},
["Massenmahlung - Taladororchidee"] = {
190386,
},
["Blubbernder Pusteltrank"] = {
190532,
},
["Pallas"] = {
190583,
},
["Rutengängerin Schönbrunn"] = {
190584,
},
["Sonnenpriester Vayx"] = {
190585,
},
["Ölbohrplattform bauen"] = {
190606,
},
["Bündel binden"] = {
190626,
},
["Rutengängerin Großfunk"] = {
190631,
},
["Bahnbrecher"] = {
441348,
441355,
441357,
},
["Saberonlehren: Bahnbrecher"] = {
190633,
},
["Standarte von Vol'jins Kopfjägern"] = {
190634,
},
["Standarte der Hand des Propheten"] = {
190639,
},
["Standarte der Säbelzahnpirscher"] = {
190640,
},
["Standarte des Ordens der Erwachten"] = {
190641,
},
["Zeremonielle Roben von Karabor"] = {
190653,
},
["Schlachtrüstung des Frostwolfkämpfers"] = {
190655,
},
["Flammender Feuerfalke"] = {
190681,
},
["Wildes Tigerjunges"] = {
190682,
},
["Stachelhölleneber"] = {
190690,
},
["Ashbringer Credit"] = {
190777,
},
["Teufelsei mit Speck"] = {
190788,
190829,
},
["Beute suchen"] = {
190809,
190810,
299843,
},
["Gnollkostüm"] = {
190826,
},
["Aufblasbarer Donnerzorn"] = {
190831,
},
["Edelkostüm: van Cleef"] = {
190837,
},
["Wort des kritischen Treffers"] = {
190866,
190992,
191009,
},
["Wort des Tempos"] = {
190867,
190993,
191010,
},
["Wort der Meisterschaft"] = {
190868,
190994,
191011,
},
["Wort der Vielseitigkeit"] = {
190869,
190995,
191012,
211546,
},
["Bindung des kritischen Treffers"] = {
190870,
190996,
191013,
},
["Bindung des Tempos"] = {
190871,
190997,
191014,
},
["Bindung der Meisterschaft"] = {
190872,
190998,
191015,
},
["Bindung der Vielseitigkeit"] = {
190873,
190999,
191016,
},
["Wort der Stärke"] = {
190874,
191000,
191017,
},
["Wort der Beweglichkeit"] = {
190875,
191001,
191018,
},
["Wort der Intelligenz"] = {
190876,
191002,
191019,
},
["Bindung der Stärke"] = {
190877,
191003,
191020,
},
["Bindung der Beweglichkeit"] = {
190878,
191004,
191021,
},
["Bindung der Intelligenz"] = {
190879,
191005,
191022,
},
["Mal der Klaue"] = {
190892,
191006,
191023,
},
["Mal der fernen Armee"] = {
190893,
191007,
191024,
},
["Mal des verborgenen Satyrs"] = {
190894,
191008,
191025,
},
["Segen des Plünderers"] = {
190954,
},
["Segen des Edelsteinsuchers"] = {
190955,
},
["Segen des Ernters"] = {
190956,
},
["Segen des Schlächters"] = {
190957,
},
["Mysteriöses Gebräu"] = {
190968,
},
["Todeshauerteufelseber"] = {
190977,
},
["Kräuterkunde der Verheerten Inseln"] = {
190988,
},
["Bergbau der Verheerten Inseln"] = {
190989,
},
["Kürschnerei der Verheerten Inseln"] = {
190990,
},
["Vermessung der Verheerten Inseln"] = {
190991,
},
["Ruf des Jägers"] = {
210642,
},
["Verzauberter Kessel"] = {
191071,
191074,
},
["Verzauberte Fackel"] = {
191072,
191075,
},
["Verzauberter Stift"] = {
191073,
191076,
},
["Leylichtkohlenpfanne"] = {
191078,
223297,
},
["Wilder Schneeball"] = {
191135,
},
["Endothermischer Strahler"] = {
191176,
},
["Edelkostüm: Todesschwinge"] = {
191194,
},
["Gargoylekostüm"] = {
191204,
},
["Neruberkostüm"] = {
191205,
},
["Kostüm: Modriges Geschöpf"] = {
191206,
},
["Sprudelnder Apfelmost"] = {
191212,
},
["Gelber Schneeball"] = {
191214,
},
["Illusion: Klauen des Winters"] = {
217452,
},
["\"Wonniges Wichtelchen\""] = {
191219,
},
["Haftbombe"] = {
220931,
},
["Kostümierte Kämpfer aktivieren"] = {
191300,
},
["Schlotterglimmen aktivieren"] = {
191301,
},
["Schaurige Gäste aktivieren"] = {
191302,
},
["Hexenbräu aktivieren"] = {
191303,
},
["Gruselige Kriecher aktivieren"] = {
191304,
},
["Festtagspaket: Lichterloh"] = {
191305,
},
["Bäume und Geschenke"] = {
191306,
},
["Schlitten und Schneekämpfer"] = {
191307,
},
["Wachen und Criswold"] = {
191308,
},
["Mistelzweig und Strümpfe"] = {
191309,
},
["Diener von Grumpus"] = {
191314,
},
["Stimmungsbombe"] = {
191332,
},
["Königliche Vorladung"] = {
191405,
191467,
},
["Mantel des sicheren Todes"] = {
334949,
},
["Aschenmauljunges"] = {
191425,
},
["Vantusrune: Ursoc"] = {
191464,
192808,
192860,
192891,
},
["Herrschaftskartenset"] = {
191563,
191654,
},
["Höllenfeuerkartenset"] = {
191611,
191655,
},
["Verheißungskartenset"] = {
191623,
191656,
},
["Unsterblichkeitskartenset"] = {
191632,
191657,
},
["Erhabener Himmelsschrecken"] = {
191633,
},
["Sturmhüter"] = {
214864,
},
["Pfadfinder von Draenor"] = {
191645,
},
["Dunkelmond-Karte der Legion"] = {
192859,
192890,
},
["Mischaura"] = {
191661,
},
["Blume zum Gedenken"] = {
191846,
},
["Ronos' Spitzhacke"] = {
191910,
},
["Zuckerstange"] = {
191920,
},
["Dunkelstöße"] = {
215658,
},
["Grumpling"] = {
191967,
},
["Zurückkehrender Geist"] = {
191993,
},
["Lichtspeer"] = {
214203,
},
["Licht ausstoßen"] = {
214198,
},
["Rationen essen"] = {
192119,
},
["Sack mit Spinnen"] = {
192165,
},
["Sack mit spektralen Spinnen"] = {
192166,
},
["Boshafter Sturm"] = {
377466,
},
["Münze der vielen Gesichter"] = {
192225,
},
["Teufelsschutztrank"] = {
192233,
},
["Mal des Pirschers"] = {
195696,
},
["Ein winziges Vogelscheuchenkostüm"] = {
192472,
},
["Faules Rippchen"] = {
192475,
},
["Reparatur"] = {
316372,
316373,
316374,
316375,
333725,
},
["Blutiges Festmahl"] = {
286050,
287110,
287112,
},
["Wirbelnde Wasser"] = {
289885,
},
["Elunes Licht"] = {
215648,
},
["Schriftrolle des vergessenen Wissens"] = {
192729,
192802,
},
["Überzeugende Kleintierverkleidung"] = {
195427,
},
["Königsmord"] = {
214320,
},
["Vantusrune: Nythendra"] = {
192761,
192809,
192861,
192892,
},
["Vantusrune: Il'gynoth, das Herz der Verderbnis"] = {
192762,
192810,
192862,
192893,
},
["Vantusrune: Drachen des Alptraums"] = {
192763,
192811,
192863,
192894,
},
["Vantusrune: Xavius"] = {
192764,
192812,
192864,
192895,
},
["Vantusrune: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
},
["Vantusrune: Cenarius"] = {
192766,
192814,
192866,
192897,
},
["Vantusrune: Skorpyron"] = {
192767,
192815,
192867,
192898,
},
["Vantusrune: Chronomatische Anomalie"] = {
192768,
192816,
192868,
192899,
},
["Vantusrune: Trilliax"] = {
192769,
192817,
192869,
192900,
},
["Vantusrune: Aluriel die Zauberklinge"] = {
192770,
192818,
192870,
192901,
},
["Vantusrune: Tichondrius"] = {
192771,
192819,
192871,
192902,
},
["Vantusrune: Hochbotaniker Tel'arn"] = {
192772,
192820,
192872,
192903,
},
["Vantusrune: Krosus"] = {
192773,
192821,
192873,
192904,
},
["Vantusrune: Sterndeuter Etraeus"] = {
192774,
192822,
192874,
192905,
},
["Vantusrune: Großmagistrix Elisande"] = {
192775,
192823,
192875,
192906,
},
["Vantusrune: Gul'dan"] = {
192776,
192824,
192876,
192907,
},
["Schlüpfriges Romantikschmökerset"] = {
211981,
},
["Glyphe 'Geisterhaftes Verblassen'"] = {
192838,
},
["Grimoire des Teufelswichtels"] = {
192839,
219425,
},
["Glyphe 'Glitzer'"] = {
192840,
},
["Glyphe 'Schwarz vor Augen'"] = {
192841,
},
["Glyphe 'Wächtereule'"] = {
192842,
},
["Glyphe 'Knisternder Kranichblitz'"] = {
192843,
},
["Glyphe 'Spektralraptor'"] = {
192844,
},
["Glyphe 'Sterneneruption'"] = {
192845,
},
["Glyphe 'Königin'"] = {
192846,
},
["Glyphe 'Teufelsberührte Seelen'"] = {
192849,
},
["Glyphe 'Knisternde Flamme'"] = {
192850,
},
["Glyphe 'Fahle Flügel'"] = {
192851,
},
["Glyphe 'Zerfledderte Flügel'"] = {
192852,
},
["Tarot der Prophezeiung"] = {
192855,
192856,
},
["10 uraltes Mana"] = {
192922,
},
["Wurfscheibe werfen"] = {
192968,
},
["Entweiher des Hains"] = {
193007,
},
["Wunden verbinden"] = {
193077,
},
["30 uraltes Mana"] = {
193080,
},
["70 uraltes Mana"] = {
193081,
},
["TBC Timewalking Marker"] = {
196969,
},
["WLK Timewalking Marker"] = {
196970,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["Credit - Shard Collected"] = {
193253,
},
["Blutgeweihs Sohn"] = {
193279,
},
["Antlitz der Vrykul"] = {
193287,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Spielzeugboot der Vrykul werfen"] = {
193310,
},
["Vethir rufen"] = {
193327,
},
["Erinnerung des Geistes aus Helheim"] = {
193333,
},
["Fenris Biss"] = {
193339,
},
["Seepockenverkrusteter Edelstein"] = {
193345,
},
["Knusper"] = {
193368,
},
["Emmigosa"] = {
193388,
},
["Spielerverbindung"] = {
193407,
},
["Ödwasserqualle"] = {
193434,
},
["Blick der Legion"] = {
193456,
230150,
},
["Ewige Anrufung der Leere"] = {
336214,
},
["Teufelsbombardement"] = {
337775,
},
["Sturmgeborener Welpling"] = {
193514,
},
["Teufelskristallinfusion"] = {
193547,
},
["Aufgeladener Manafresser"] = {
193572,
},
["Angereicherter Manafresser"] = {
193588,
},
["Saphirblauer Manafresser"] = {
193589,
},
["Einfache Dimensionsreisen"] = {
193669,
},
["Weißwassertsunami"] = {
193679,
},
["Nestling der Himmelshörner"] = {
193680,
},
["Sandpfeifer beschwören"] = {
193687,
},
["Prestigeträchtiges Schlachtross"] = {
193695,
},
["Schicksalshammer aufnehmen"] = {
193749,
},
["Teleport: Halle des Wächters"] = {
193759,
},
["Proben extrahieren"] = {
201044,
},
["Aethril pflanzen"] = {
193795,
},
["Traumlaub pflanzen"] = {
193797,
},
["Fuchsblume pflanzen"] = {
193798,
},
["Fjarnskaggl pflanzen"] = {
193799,
},
["Sternlichtrose pflanzen"] = {
193800,
},
["Teufelswurz pflanzen"] = {
193801,
},
["Stacheliger Schuhmerang"] = {
193832,
},
["Gruht"] = {
193943,
},
["Statische Feldfalle erzeugen"] = {
193945,
},
["Bärenfalle der Kvaldir"] = {
193958,
},
["Trank der feigen Flucht"] = {
194076,
},
["Intakter Zahn"] = {
194170,
},
["Intakte Kralle"] = {
194171,
},
["Schlachten der Verheerten Inseln"] = {
194173,
},
["Ausweidung der Verheerten Inseln"] = {
194203,
},
["Zeitverlorener Spiegel"] = {
194812,
},
["Teufelsferkel"] = {
194294,
},
["Pummeliger Glibber"] = {
194330,
},
["Nistspinne"] = {
194357,
},
["Durchfluten"] = {
329328,
329337,
},
["Nachtwächtersturzflieger"] = {
194393,
},
["Saylannas Infusion"] = {
194418,
},
["Drachenfalke der Mondfinsternis"] = {
194464,
},
["Mal der Aschenzungen"] = {
194481,
},
["Der Wille Nordends"] = {
194544,
},
["Belobigung der Kirin Tor"] = {
194553,
},
["Belobigung der Schwarzen Klinge"] = {
194558,
},
["Belobigung des Argentumkreuzzugs"] = {
194559,
},
["Belobigung der Söhne Hodirs"] = {
194561,
},
["Belobigung des Wyrmruhpakts"] = {
194562,
},
["Kuschelsofa"] = {
194623,
},
["Belobigung des Konsortiums"] = {
194568,
},
["Belobigung der Sha'tar"] = {
194569,
},
["Belobigung von Thrallmar"] = {
194570,
},
["Belobigung der Ehrenfeste"] = {
194574,
},
["Belobigung der Expedition des Cenarius"] = {
194575,
},
["Belobigung der Hüter der Zeit"] = {
194576,
},
["Belobigung des Unteren Viertels"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Verseuchung des Meeres"] = {
215670,
},
["Speer der Pein"] = {
242605,
},
["Belobigung der Expedition der Horde"] = {
194609,
},
["Belobigung der Vorhut der Allianz"] = {
194613,
},
["Geistreise"] = {
256697,
},
["Kriegsbalgbindungen"] = {
194703,
194711,
},
["Kriegsbalggürtel"] = {
194704,
194716,
},
["Kriegsbalgschulterschutz"] = {
194705,
194717,
},
["Kriegsbalghose"] = {
194706,
194712,
},
["Kriegsbalgmaske"] = {
194707,
194713,
},
["Kriegsbalghandschuhe"] = {
194708,
194714,
},
["Kriegsbalgfußpolster"] = {
194709,
194715,
},
["Kriegsbalgwams"] = {
194710,
194718,
},
["Schreckenslederbindungen"] = {
194719,
194727,
194787,
},
["Schreckensledergürtel"] = {
194720,
194728,
194788,
},
["Schreckenslederschulterschutz"] = {
194721,
194729,
194789,
},
["Schreckenslederhose"] = {
194722,
194730,
194786,
},
["Schreckensledermaske"] = {
194723,
194731,
194784,
},
["Schreckenslederhandschuhe"] = {
194724,
194732,
194790,
},
["Schreckenslederfußpolster"] = {
194725,
194733,
194785,
},
["Schreckenslederwams"] = {
194726,
194734,
194791,
},
["Kampfschwurarmbinden"] = {
194743,
194751,
},
["Kampfschwurgurt"] = {
194744,
194756,
},
["Kampfschwurschiftung"] = {
194745,
194757,
},
["Kampfschwurgamaschen"] = {
194746,
194752,
},
["Kampfschwurkriegshelm"] = {
194739,
194747,
194753,
},
["Kampfschwurhandschutz"] = {
194748,
194754,
},
["Kampfschwurtreter"] = {
194741,
194749,
194755,
},
["Kampfschwurhalsberge"] = {
194750,
194758,
},
["Gravurschuppenarmbinden"] = {
194759,
194767,
194796,
},
["Gravurschuppengurt"] = {
194760,
194768,
194797,
},
["Gravurschuppenschiftung"] = {
194761,
194769,
194798,
},
["Gravurschuppengamaschen"] = {
194762,
194770,
194792,
},
["Gravurschuppenkriegshelm"] = {
194763,
194771,
194794,
},
["Gravurschuppenhandschutz"] = {
194764,
194772,
194799,
},
["Gravurschuppentreter"] = {
194765,
194773,
194793,
},
["Gravurschuppenhalsberge"] = {
194766,
194774,
194795,
},
["Brennender Reifen"] = {
194775,
213325,
},
["Ledernes Haustierbett"] = {
194776,
},
["Lederne Haustierleine"] = {
194778,
213314,
},
["Ledernes Kuschelsofa"] = {
194779,
},
["Urhornzaumzeug"] = {
194780,
},
["Gräuelschnauzes Reißzahn"] = {
194807,
},
["Aufziehender Sturm"] = {
273409,
276674,
1258768,
1258769,
1258770,
1258771,
},
["Lederverarbeitungsrezept erschaffen"] = {
195093,
},
["Kern reparieren"] = {
195130,
},
["Gegenstand anstoßen - Eisheulers Balg"] = {
195157,
},
["Gegenstand anstoßen - Occu'thars Balg"] = {
195158,
},
["Gegenstand anstoßen - Horridons Balg"] = {
195159,
},
["Gegenstand anstoßen - Fenryrs Balg"] = {
195160,
},
["Gegenstand anstoßen - Schuppe von Drakol'nir"] = {
195161,
},
["Gegenstand anstoßen - Schuppe von Nethergroll"] = {
195162,
},
["Gegenstand anstoßen - Schuppe von Sartharion"] = {
195163,
},
["Gegenstand anstoßen - Schuppe von Garalon"] = {
195164,
},
["Gegenstand anstoßen - Schuppe von Serpentrix"] = {
195165,
},
["Gegenstand anstoßen - Gewaltige Hippogryphenschuppe"] = {
195166,
},
["Mit dem schiffbrüchigen Gefangenen sprechen"] = {
195183,
},
["Mutters gutes Kürschnermesser"] = {
195258,
},
["Erzmagierin Moderas Vorladung"] = {
195264,
},
["Verstärkte Rüstung"] = {
253084,
},
["Eiszeit"] = {
235227,
},
["Klarheit der Gedanken"] = {
336067,
},
["Nachtbrunnenenergie"] = {
214571,
214577,
},
["Wütender Zorn"] = {
222266,
},
["Fauliger Wogling"] = {
195368,
},
["Distelblattabenteurer"] = {
195369,
},
["Auferstandenes Säblerkätzchen"] = {
195370,
},
["Leylichtbinder"] = {
195379,
},
["Turniersouvenir"] = {
195386,
},
["PvP-Schmuckstück des Söldners"] = {
195405,
},
["Effekte der Syxsehnzrute"] = {
195461,
},
["Fallenkiste platzieren"] = {
195470,
},
["Gilnearische Silberbrosche"] = {
195498,
},
["Distelblattverkleidung"] = {
195509,
},
["Winziges Alptraumtotem"] = {
195545,
},
["Legionsportal öffnen"] = {
195604,
},
["Endlosen Schatz platzieren"] = {
195692,
},
["Vision des grünen Aspekts"] = {
195708,
},
["Verschlissene Puppe beschwören"] = {
195753,
},
["Mondfederstatue beschwören"] = {
195782,
},
["Segen des Wegbehüters"] = {
195806,
},
["Juwelenbesetzter Dietrich"] = {
195809,
},
["Tödlicher Tiefenbernstein"] = {
195848,
},
["Spiegelnder Azsunit"] = {
195849,
},
["Meisterlicher Königinnenopal"] = {
195851,
},
["Tödliches Auge der Prophezeiung"] = {
195852,
},
["Spiegelndes Morgenlicht"] = {
195853,
},
["Meisterlicher Schattenrubin"] = {
195855,
},
["Tiefenbernsteinring"] = {
195856,
195902,
195923,
},
["Himmelssteinring"] = {
195857,
195903,
195924,
},
["Azsunitring"] = {
195858,
195904,
195925,
},
["Tiefenbernsteinanhänger"] = {
195859,
195905,
195926,
},
["Himmelssteinanhänger"] = {
195860,
195906,
195927,
},
["Azsunitanhänger"] = {
195861,
195907,
195928,
},
["Prophetisches Band"] = {
195862,
195908,
195929,
},
["Mahlstromband"] = {
195863,
195909,
195930,
},
["Morgenlichtband"] = {
195864,
195910,
195931,
},
["Magischer Schattenrubinanhänger"] = {
195865,
195911,
195932,
},
["Gesegnetes Morgenlichtmedaillon"] = {
195866,
195912,
195933,
},
["Verschlungener Pandemonithalsreif"] = {
195867,
195913,
195934,
},
["Verstohlener Schattenrubinanhänger"] = {
195868,
195914,
195935,
},
["Stille Prophezeiungshalskette"] = {
195869,
195915,
195936,
},
["Rachsüchtiger Pandemonithalsreif"] = {
195870,
195916,
195937,
},
["Laubgrünes Mahlstromamulett"] = {
195871,
195917,
195938,
},
["Kühne Prophezeiungshalskette"] = {
195872,
195918,
195939,
},
["Uraltes Mahlstromamulett"] = {
195873,
195919,
195940,
},
["Rechtschaffenes Morgenlichtmedaillon"] = {
195874,
195920,
195941,
},
["Tobendes Wutsteinkehlstück"] = {
195875,
195921,
195942,
},
["Finsteres Wutsteinkehlstück"] = {
195876,
195922,
195943,
},
["Säblerauge"] = {
195877,
},
["Säblerauge der Stärke"] = {
195878,
},
["Säblerauge der Beweglichkeit"] = {
195879,
},
["Säblerauge der Intelligenz"] = {
195880,
},
["JewelCraft"] = {
196067,
},
["Pfad Elothirs"] = {
195949,
},
["Taschenfreund"] = {
195991,
195994,
},
["Wahrer Schurke"] = {
196000,
},
["Felo'melorn"] = {
196023,
},
["Kontrolle übernehmen"] = {
196184,
},
["Grollender Sturm"] = {
278719,
},
["Zanzils Umarmung"] = {
196342,
},
["Steinbalglederharnisch"] = {
196648,
208705,
},
["Göttliches Wunder"] = {
226277,
},
["Licht im Dunkeln"] = {
196415,
},
["Aufspüren entfernen"] = {
196417,
},
["Sonnenwanderung"] = {
196420,
},
["Ewige Aufopferung"] = {
196423,
},
["Folianten entfernen"] = {
196431,
196433,
196435,
196436,
},
["Die Messerfaust"] = {
196446,
},
["Silbernes Knappenhorn"] = {
196454,
},
["Blase der Sashj'tar durchstechen"] = {
196494,
},
["Sternenleuchtfeuer"] = {
196535,
},
["Kristallines Auge von Undravius"] = {
196583,
},
["Dimensionsriss"] = {
214869,
},
["Geist von Eche'ro"] = {
196681,
},
["Göttliches Abbild"] = {
336400,
},
["Himmelshorndrachen bauen"] = {
196757,
},
["Flugunfähiger Himmelshorndrachen"] = {
196759,
},
["Himmelshorndrachen aus Rocfedern"] = {
196768,
},
["Kristallwuchs"] = {
196783,
},
["Wichtelgenerator"] = {
196777,
},
["Karpfen platzieren"] = {
196792,
},
["Zerschmetterte Seele"] = {
218886,
},
["Majestät der Urhörner"] = {
196847,
},
["Dämonensteinaura"] = {
196904,
},
["Kleintierschuss"] = {
196974,
},
["Mardumszenario starten"] = {
197118,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Magenfetzer"] = {
266937,
},
["Brecheisen"] = {
197257,
},
["Hatis Bande"] = {
197344,
},
["Donner Spezial"] = {
197373,
},
["Geschärfte Bewaffnung"] = {
197382,
},
["Endgültigkeit"] = {
340089,
},
["Kraftvolle Seele"] = {
309525,
},
["Verdammnisklinge"] = {
340082,
},
["Weltuntergangsverkünder"] = {
205755,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Brutaler Schwinger"] = {
214168,
},
["Nekrotischer Blitz"] = {
329041,
},
["Haltung des Berges"] = {
214423,
},
["Großes Festmahl von Valhallas"] = {
198643,
},
["Quest beenden"] = {
295644,
},
["Giftspeer"] = {
205736,
},
["Blinzelabzugkopfkanone"] = {
198991,
199005,
},
["Taktische Kopfkanone"] = {
198992,
199006,
},
["Kammerverschlusskopfkanone"] = {
198993,
199007,
},
["Verstärkte Kopfkanone"] = {
198994,
199008,
},
["Halbautomagische Kranialkanone"] = {
198968,
198995,
199009,
},
["Abgesägte Kranialkanone"] = {
198969,
198996,
199010,
},
["Doppelläufige Kranialkanone"] = {
198970,
198997,
199011,
},
["Fadenkreuzkranialkanone"] = {
198971,
198998,
199012,
},
["Stationärer Kugelspender"] = {
198999,
199013,
200271,
},
["Schwarzpulverladung"] = {
199000,
199014,
200285,
202039,
},
["Repetierbandagenflinte"] = {
199001,
199015,
200287,
},
["Waffenpaket"] = {
199002,
199016,
199059,
},
["Automatikhammer"] = {
199003,
199017,
199109,
},
["Fehlschlagdetektorpylon"] = {
199004,
199018,
199115,
},
["Schießschuhe"] = {
202844,
},
["Intradalaranischer Wurmlochgenerator"] = {
198979,
},
["Blingtron-Schaltplandesignanleitung"] = {
198980,
200015,
},
["Auslöser"] = {
210696,
},
["Reaves-Modul: Wurmlochgeneratormodus"] = {
198983,
200149,
},
["Reaves-Modul: Reparaturmodus"] = {
198984,
200087,
},
["Reaves-Modul: Fehlschlagdetektormodus"] = {
198985,
200106,
},
["Reaves-Modul: Feuerwerkmodus"] = {
200144,
},
["Reaves-Modul: Snackautomatmodus"] = {
200145,
},
["Reaves-Modul: Blingmodus"] = {
198989,
200146,
},
["Reaves-Modul: Gesteuerter Kampfmodus"] = {
200148,
},
["Vom Donner gerührt"] = {
376238,
},
["Tödlicher Schwung"] = {
318268,
318493,
318497,
},
["Toryls Szepter"] = {
199200,
},
["Großer Mondstein"] = {
199296,
},
["Großen Legionsportalstein herstellen"] = {
199300,
},
["Großes Portal aktivieren"] = {
222032,
},
["Wirbelwind beschwören"] = {
199307,
},
["Angriffsabsorption"] = {
199404,
},
["Schätze von Suramar"] = {
199416,
},
["Zorn der Aufzehrung"] = {
337128,
},
["Al'burq"] = {
199502,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Waffen des Sturms aufnehmen"] = {
199859,
},
["Ursocs Klauen zurückholen"] = {
199963,
},
["Intradalaranisches Wurmloch"] = {
199978,
},
["Auge von Azzorok"] = {
200060,
},
["Reaves beschwören"] = {
200061,
},
["Blut"] = {
1245001,
1245053,
1253221,
},
["Schlund der Verdammten"] = {
200152,
},
["Abzeichen der Ersten Arkanistin"] = {
200170,
},
["Die Schwachen aussaugen"] = {
214224,
},
["Thas'dorah"] = {
200279,
},
["Gesundheitsstein der Legion"] = {
200452,
},
["Hasen ausnehmen"] = {
200454,
},
["Akustischer Stimmungsverbesserer"] = {
200466,
210563,
},
["Rekalibrieren"] = {
303521,
363152,
},
["Metzger"] = {
200554,
},
["Tyrs Errettung"] = {
200652,
214855,
},
["Belobigung der Rächer des Hyjal"] = {
200706,
},
["Belobigung des Drachenmalklans"] = {
200708,
},
["Belobigung der Wächter des Hyjal"] = {
200709,
},
["Belobigung der Ramkahen"] = {
200711,
},
["Belobigung des Irdenen Rings"] = {
200712,
},
["Belobigung von Therazane"] = {
200713,
},
["Belobigung des Wildhammerklans"] = {
200714,
},
["Cata Timewalking Marker"] = {
200812,
},
["Zwillingsmondfeuer"] = {
200818,
},
["Wut der Valarjar"] = {
200845,
},
["Zorn des Schläfers"] = {
214844,
},
["Schild überladen"] = {
200858,
},
["Totenstein"] = {
324346,
324365,
},
["Gurboggels funkelnde Kugel"] = {
201072,
},
["Ewiger Zeithäscher"] = {
201098,
},
["Anhänger: Ritssyn Flammengroll"] = {
201163,
},
["Anhängerin: Lulubell Zischknall"] = {
201166,
},
["Todesschwingesimulator"] = {
201179,
},
["Versiegelter Brief"] = {
201253,
},
["Kultiviert"] = {
201314,
},
["Brutargs Schwertspitze"] = {
201348,
},
["Herzhaftes Festmahl"] = {
201351,
201515,
201542,
201562,
},
["Üppiges Festmahl von Suramar"] = {
201352,
201516,
201543,
201563,
},
["Samen einpflanzen"] = {
201353,
},
["Göttliches Urteil"] = {
201371,
},
["Dämonenschrecken"] = {
201404,
201407,
},
["Leerensicht"] = {
201409,
},
["Gesalzene Pfefferhaxe"] = {
201413,
201524,
201544,
},
["Bollwerk der Reinheit"] = {
201414,
},
["Innere Dämonen"] = {
337548,
},
["Frittierte Mooskieme"] = {
201496,
201525,
201545,
},
["Eingelegter Sturmrochen"] = {
201497,
201526,
201546,
},
["Faronaarsprudel"] = {
201498,
201527,
201547,
},
["Würziger Rippchenbraten"] = {
201499,
201528,
201548,
},
["Grillrippchen à la Ley"] = {
201500,
201529,
201549,
},
["Meeresschnitzel Suramar"] = {
201501,
201530,
201550,
},
["Barrakuda à la Mrglgagh"] = {
201502,
201531,
201551,
},
["Sturmrochen mit Koiaroma"] = {
201503,
201532,
201552,
},
["Lachs Drogbar"] = {
201504,
201533,
201553,
},
["Der hungrige Magister"] = {
201505,
201534,
201554,
},
["Salat Azshari"] = {
201506,
201535,
201555,
},
["Delikatessenplatte der Nachtgeborenen"] = {
201507,
201536,
201556,
},
["Fischauswahl mit Körnerkruste"] = {
201508,
201537,
201557,
},
["Fischbrul Spezial"] = {
201511,
201538,
201558,
},
["Gedörrte Makrelenstreifen"] = {
201512,
201539,
201559,
},
["Bärentatar"] = {
201513,
201540,
201560,
},
["Laubwinds Salbe auftragen"] = {
201583,
},
["Speck"] = {
201676,
},
["Knuspriger Speck"] = {
201683,
201684,
201685,
},
["Bergbauquests neu erlernen"] = {
201696,
280519,
},
["Archäologie der Verheerten Inseln"] = {
201709,
},
["Schlüssel zur Akademie"] = {
201712,
},
["Ausrüstung für Unterwasserforscher"] = {
201721,
},
["Schleppschiffschwimmer"] = {
201741,
231338,
},
["Klinge des Schwarzen Imperiums"] = {
201780,
},
["Kurzstängelpilz"] = {
201798,
},
["Riesenhutpilz"] = {
201799,
},
["Gesteinpilz"] = {
201800,
},
["Wurmstängelpilz"] = {
201801,
},
["Schwebfungus"] = {
201803,
},
["Skrogzehennagel"] = {
201804,
},
["Aromatischer Murlocschleim"] = {
201805,
},
["Perlmuttmuschel"] = {
201806,
},
["Rostige Königinnenfischbrosche"] = {
201807,
},
["Verweste Fischgräte"] = {
201808,
},
["Miauen der Katze"] = {
201809,
},
["Alptraumnachtkriecher"] = {
201810,
},
["Ertrunkener Distelblattwaldgeist"] = {
201811,
},
["Abgefahrene Seeschnecke"] = {
201812,
},
["Lachsköder"] = {
201813,
},
["Geschwollenes Murlocei"] = {
201814,
},
["Frostwurm"] = {
201815,
},
["Elchhornhaken"] = {
201816,
},
["Silberschuppenelritze"] = {
201817,
},
["Uralter Vrykulring"] = {
201818,
},
["Glitschige Drachenschuppe"] = {
201819,
},
["Verzauberter Köder"] = {
201820,
},
["Schlummernden Murloc ohrfeigen"] = {
201821,
},
["Dämonenunrat"] = {
201822,
},
["Axtfischköder"] = {
201823,
},
["Betäubter wütender Hai"] = {
201824,
},
["Verwester Walspeck"] = {
201825,
},
["Zurückwerfen"] = {
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Käfersprühen"] = {
201854,
},
["Ruf der Tiefe"] = {
290183,
},
["Frischer Fleischhaufen"] = {
201958,
},
["Flintlockes Kopfkanonenprototyp"] = {
201963,
},
["Reaktivierung"] = {
201976,
},
["Angelfertigkeit"] = {
456078,
1258847,
1258989,
1269417,
1290196,
},
["Die Schreckensklingen"] = {
232684,
},
["Dämonisches Zerfetzen"] = {
202610,
},
["Unersättliches Fliegenfischen"] = {
202131,
},
["Erschreckende Metamorphose"] = {
202135,
},
["Unerschrocken"] = {
222040,
},
["Sterneneruption"] = {
212463,
},
["Tritt des mächtigen Ochsen"] = {
361618,
397248,
397249,
397250,
},
["Popcorn essen"] = {
202432,
},
["Sheilun, Stab der Nebel aufnehmen"] = {
202435,
},
["Maskerade"] = {
202477,
1298957,
},
["Telemantischer Signalgeber"] = {
202489,
230914,
298713,
},
["Nomi beschwören"] = {
202510,
},
["Schatzkarte"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Kuss des Vampyrs"] = {
215206,
},
["Entzug"] = {
255110,
255112,
322065,
},
["Fluch der Schreckensklingen"] = {
214862,
},
["Prototyp einer Repetierbandagenflinte - Deckung"] = {
202686,
},
["Verfluchte Seelenstärke"] = {
202745,
},
["Pesthauch der Banshee"] = {
202762,
357595,
359180,
},
["Der Knatzelfiddler"] = {
202811,
},
["Gier"] = {
345595,
},
["Samtiger Kadavernet"] = {
202838,
},
["Stellagosas Atem"] = {
202840,
},
["Impuls des Netherdrachen"] = {
202847,
},
["Schießschuhprototypen"] = {
202851,
},
["Zornsplitter beschwören"] = {
202868,
},
["Leysog"] = {
202874,
},
["Bollwerk des Sturmbrechers"] = {
202889,
},
["Uriahs Segen"] = {
202898,
},
["Navarroggs Führung"] = {
202904,
},
["Läuterung der Flussmähnen"] = {
202909,
},
["Hippogryphen beschwören"] = {
311750,
},
["Befallener Boden"] = {
221803,
},
["Fragmente zerstören"] = {
203051,
},
["Wyrmzungensammler herbeirufen"] = {
203101,
},
["Phiole werfen"] = {
203104,
},
["Brandbeschleuniger"] = {
272955,
},
["Zorn des Adlers"] = {
214848,
},
["Hochprozentiger Drog"] = {
203441,
},
["Mammutmilch"] = {
203443,
},
["Verkleidung herstellen"] = {
203449,
},
["Blauer Drog"] = {
203451,
},
["Trinkgefährten beschwören"] = {
203472,
},
["Schlüssel eingesammelt"] = {
203475,
},
["DrogLeicht"] = {
203491,
},
["Krug Drog"] = {
203501,
},
["Neltharions Zorn"] = {
214872,
},
["Zierde des schwarzen Eises"] = {
203533,
},
["Das Herz des Schwarms"] = {
364152,
},
["Schuppe des Erdwächters"] = {
208571,
},
["Chaotische Energie"] = {
214829,
},
["Elitärer Elementiumsiegelring"] = {
203657,
},
["Raketenraser"] = {
203711,
},
["Illusionen bannen"] = {
230392,
},
["Ehrenbanner"] = {
203808,
},
["Kaninchen aus dem Hut"] = {
239560,
},
["Ewiger schwarzer Diamantring"] = {
203820,
},
["Prestigebanner"] = {
203843,
},
["Elitebanner"] = {
203844,
},
["Würdebanner"] = {
203845,
},
["Prototyp V"] = {
383668,
},
["Talonclaw Debuff Driver"] = {
203919,
},
["Gesegneter Hammer"] = {
362914,
397661,
397663,
397665,
},
["Baby Winston"] = {
204148,
},
["Prestigeträchtiger Kriegswolf"] = {
204166,
},
["Fallenrune beschwören"] = {
204192,
},
["Dschungelwut"] = {
289520,
},
["Anhänger: Mog'dorg der Weise"] = {
204547,
},
["Anhänger: Der Große Akazamzarak"] = {
204570,
},
["Knisternde Splitter"] = {
217611,
},
["Ulthalesh"] = {
204819,
},
["Seiten zusammenfügen"] = {
204888,
},
["Kapitel zusammenfügen"] = {
204890,
},
["Schicksalswinde"] = {
214284,
335902,
},
["Truhe der Sashj'tar aufschließen"] = {
204992,
},
["Leerenstrom"] = {
214860,
},
["Kontrolle entfernen"] = {
205072,
},
["DW Weapon Equipped Passive"] = {
205075,
},
["2H Weapon Equipped Passive"] = {
205076,
},
["1H Weapon Equipped Passive"] = {
205077,
},
["Archavons schwere Hand"] = {
205144,
},
["Mechanische Prägungsmatrix"] = {
205154,
209646,
},
["Schwindsucht"] = {
214837,
},
["Aschewelle"] = {
209122,
214083,
},
["Schlag des Windlords"] = {
214854,
},
["Summon Guardian - Luron"] = {
205381,
},
["Sichel von Elune"] = {
205387,
},
["Sheiluns Gabe"] = {
214483,
},
["Kriegsschwerter der Tapferkeit"] = {
205443,
},
["Kürschnereiquests neu erlernen"] = {
205500,
280520,
},
["Kräuterkundequests neu erlernen"] = {
205501,
280517,
},
["Alchemiequests neu erlernen"] = {
205502,
},
["Schmiedekunstquests neu erlernen"] = {
205503,
},
["Verzauberkunstquests neu erlernen"] = {
205504,
},
["Ingenieurskunstquests neu erlernen"] = {
205505,
},
["Inschriftenkundequests neu erlernen"] = {
205507,
},
["Juwelierskunstquests neu erlernen"] = {
205508,
},
["Lederverarbeitungsquests neu erlernen"] = {
205509,
},
["Schneidereiquests neu erlernen"] = {
205510,
},
["Feldbandage"] = {
205522,
},
["Odyns Zorn"] = {
214871,
},
["Fangklaue"] = {
208602,
},
["Toravons Schneesturmbindungen"] = {
205658,
},
["Alythess' Pyrogenik"] = {
205678,
},
["Bahre der Seelen"] = {
205702,
},
["Feurige Seele"] = {
337547,
},
["Regelmäßiges Ritual"] = {
205721,
},
["\"Herr Mopsig von und zu Streuner\""] = {
205751,
},
["Lethtendris' Machtkordel"] = {
205753,
},
["Kapuze der ewigen Verachtung"] = {
205797,
},
["Ultradichter Energieriegel"] = {
205798,
},
["Blutrippenknochenbeinplatten"] = {
205816,
},
["Gut gestärkt"] = {
205929,
},
["Ruf der Wildnis"] = {
206332,
336742,
},
["Thrayns Kette"] = {
206338,
},
["Tyrs Hand des Glaubens"] = {
206380,
},
["Reise der Zann'esu"] = {
206397,
},
["Der Kriegsbrecher"] = {
206429,
},
["Phiole voll Betäubungsgas"] = {
206494,
},
["Verdunkelnde Seele"] = {
222207,
},
["Essenz abtrennen"] = {
278501,
},
["Verderbten G'Hanir aufnehmen"] = {
206859,
},
["Ullrs federleichte Schneeschuhe"] = {
206889,
},
["Petrichorgeschenk"] = {
206902,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Leereneruption"] = {
1310208,
},
["Der Rat des Dunklen Titanen"] = {
207271,
},
["Belo'virs letztes Gefecht"] = {
207277,
},
["Brüllen der sieben Löwen"] = {
207280,
},
["Zauberstein von Kel'danath"] = {
207862,
},
["Seelenschnitzer"] = {
214740,
},
["Xavarics Magnum Opus"] = {
207428,
},
["Aggramars Schritte"] = {
207438,
1221407,
},
["Schillerndes Signet"] = {
207523,
},
["Darcklis Drachenfeuerdiadem"] = {
207547,
},
["An'junas Trance"] = {
207555,
},
["Uthers Schutz"] = {
207558,
},
["G'Hanir, der Mutterbaum"] = {
207560,
},
["Artefaktwissen erhöhen"] = {
207586,
236302,
},
["Ilterendi, Kronjuwel von Silbermond"] = {
207587,
},
["Heathcliffs Unsterblichkeit"] = {
207599,
},
["Ferren Marcus' Stärke"] = {
207614,
},
["Gabe der goldenen Val'kyr"] = {
207628,
},
["Flüstern der Nathrezim"] = {
207633,
},
["Cinidaria der Symbiont"] = {
207692,
},
["Wurmdosenschwimmer"] = {
207695,
231291,
},
["Spielzeugkatzenkopfschwimmer"] = {
207696,
231319,
},
["Entenschwimmer"] = {
207698,
231341,
},
["Murlocschwimmer"] = {
207699,
231349,
},
["Übergroßer Schwimmer"] = {
207700,
},
["Mangazas Wahnsinn"] = {
207701,
},
["Gegenstandsstufe erhöhen"] = {
208142,
211996,
211997,
240855,
240857,
240858,
},
["Die schmerzhafte Berührung der Zwillinge"] = {
207721,
},
["Schlüssel von Kalyndras"] = {
207745,
},
["Ayalas steinernes Herz"] = {
207767,
},
["Fujiedas Zorn"] = {
207775,
},
["Ceann-Ars Wut"] = {
207779,
},
["Ritual der Winde"] = {
207781,
},
["Fläschchen der ehrwürdigen Nacht"] = {
215224,
},
["Kakushans Sturmschuppenstulpen"] = {
207841,
},
["Brennende Intensität"] = {
215813,
},
["Tränenstein der Elune"] = {
207932,
},
["Edraith, Bindungen von Aglaya"] = {
207943,
},
["Kontrollieren"] = {
251385,
263791,
272689,
},
["Sacrolashs Dunkelstoß"] = {
207952,
337111,
},
["Splitter der Exodar"] = {
207970,
},
["Auge des Wirbelnden Nethers"] = {
207994,
},
["Katsuos Finsternis"] = {
208045,
},
["Sephuz' Geheimnis"] = {
208051,
234867,
},
["Rhonins Angriffsarmwickel"] = {
208080,
},
["Zeitloses Manöver"] = {
208091,
},
["Abbild von Kalec"] = {
208097,
},
["Koralons brennende Berührung"] = {
208099,
},
["Lady Vashjs Griff"] = {
208146,
},
["Draugr, Gurt des ewigen Königs"] = {
208161,
},
["Gewicht der Erde"] = {
208177,
},
["Der Smaragdgrüne Traumfänger"] = {
208190,
},
["Essenz der Infusion"] = {
208191,
},
["Manipulierte Teufelsenergie"] = {
208199,
},
["Intakte Nazjatarhaut"] = {
208207,
},
["Feline Schleicher"] = {
208209,
},
["Norgannons Weitsicht"] = {
236373,
1221409,
},
["Skysecs Trutz"] = {
208219,
},
["Aman'thuls Weisheit"] = {
208220,
},
["Doppelte Entschlossenheit"] = {
208228,
},
["Essenz von G'Hanir"] = {
214845,
},
["Versprechen Elunes, der Mondgöttin"] = {
208283,
},
["Kriegsklingen der Aldrachi"] = {
225107,
},
["Die Umklammerung des Wildformers"] = {
208319,
},
["Elizes ewigwährende Einhüllung"] = {
208342,
},
["Valeeras Wille"] = {
208402,
},
["Liadrins entfesselter Zorn"] = {
208408,
},
["Gang der Schattensatyrn"] = {
208436,
},
["Essen..."] = {
398851,
},
["Boot beschwören"] = {
258829,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Luffawickel"] = {
208681,
},
["Medaillon des Gladiators"] = {
277179,
336126,
},
["Die List des Schreckenslords"] = {
208692,
},
["Al'Akirs Verbitterung"] = {
208699,
},
["Dienst von Blutschatten"] = {
208706,
},
["Razuvius' Lektion"] = {
208713,
},
["Echos der Großen Zerschlagung"] = {
208722,
336215,
},
["Emalons geladener Kern"] = {
208741,
},
["Nobundos Erlösung"] = {
208763,
},
["Elementare Ausgleicher"] = {
208776,
},
["Koltiras neugefundener Wille"] = {
208782,
},
["Uvanimor, die Unschönheit"] = {
208786,
},
["Verzauberte Festmaske"] = {
208824,
},
["Stretens Wahnsinn"] = {
208821,
},
["Bionische Stabilisatoren der Mo'arg"] = {
208826,
},
["Zorn der Halbriesen"] = {
208827,
},
["Gai Plins kaiserliches Gebräu"] = {
208837,
},
["Cenedril, Spiegel des Hasses"] = {
208842,
},
["Tücke der Sin'dorei"] = {
208868,
},
["Der Blick für das Wesentliche"] = {
208878,
},
["Veri'thas Geschenk"] = {
208881,
},
["Versteinerung läutern"] = {
208883,
},
["Voodoomaske des Schattenjägers"] = {
208884,
},
["Staub des Verrats erschaffen"] = {
208889,
},
["Leugnung der Halbriesen"] = {
208892,
},
["Fußpolster des Dämmergängers"] = {
208895,
},
["Mannoroths Aderlassfesseln"] = {
208908,
},
["Visier der Wache"] = {
208912,
},
["Wurzeln von Shaladrassil"] = {
233665,
},
["Das Opfer von Loramus Thalipedes"] = {
209002,
},
["Insigne von Rabenholdt"] = {
209041,
},
["Thal'kiels Verzehr"] = {
209046,
},
["Schnelle Zeit"] = {
361428,
},
["Auge von Tyr"] = {
209202,
214856,
},
["Schatten vertreiben"] = {
468827,
},
["Bryndaors Fesseln"] = {
209228,
},
["Trinkhorndeckel"] = {
209256,
},
["Mystischer Kilt des Runenmeisters"] = {
209280,
},
["Kordel der Unendlichkeit"] = {
209311,
281263,
},
["Purchase the Book Credit"] = {
209321,
},
["Größenwahn"] = {
209354,
},
["Oneths Intuition"] = {
209405,
},
["Flussmähnenarznei"] = {
209418,
},
["Grünhauts durchnässte Handfesseln"] = {
209420,
},
["Unvergleichliche Bindungen des Sonnenkönigs"] = {
209450,
},
["Schreckensdorn"] = {
209496,
},
["Schimmernder Eisendorn"] = {
209497,
},
["Geweihter Dorn"] = {
209498,
},
["Flammendorn"] = {
209499,
},
["\"Das Höllikt\""] = {
209501,
},
["Schockinator"] = {
209502,
},
["Seelenfaser"] = {
209507,
},
["Makellose Faser"] = {
209509,
},
["Wasserzeichen"] = {
209510,
},
["Straszanzeichen"] = {
209511,
},
["Dämonenstahlsteigbügel"] = {
209563,
209564,
},
["Kriegsbrecher"] = {
214870,
},
["Königinnenopalschleife"] = {
209603,
209606,
209609,
},
["Königinnenopalanhänger"] = {
209604,
209607,
209610,
},
["Schattenrubinband"] = {
209605,
209608,
209611,
},
["Leysteinboje"] = {
209645,
},
["Schneidender Mahlstrom"] = {
214980,
},
["Sharas'dal, Szepter der Gezeiten"] = {
209684,
},
["Reißzähne des Verschlingers"] = {
209816,
},
["Zellentürschlüssel"] = {
210097,
},
["Der Wahrheitshüter"] = {
210132,
},
["Glyphe löschen"] = {
210212,
},
["Pigment mischen"] = {
210267,
},
["Paralysepulver"] = {
210276,
},
["Glyphe 'Wildes Chamäleon'"] = {
225532,
},
["Wildes Chamäleon"] = {
210334,
},
["Herbstliches Wachstum"] = {
210343,
},
["Dunkelste Stunde"] = {
337539,
},
["Folge mir, süße kleine Kreatur"] = {
210390,
},
["Yseras Traumtrank"] = {
210427,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Wächter aufladen"] = {
210523,
},
["Fleischreißen"] = {
221767,
},
["Gezeitenrufer des Prätorianers"] = {
210604,
},
["Fokussierer von Jonat dem Ältesten"] = {
210606,
},
["Schlachtlieder"] = {
210608,
210653,
},
["Friedenshymnen"] = {
210626,
210654,
},
["Lieder der Legion"] = {
210628,
210656,
},
["Muzes standhafter Wille"] = {
210632,
},
["Nordfalkeneule"] = {
210665,
},
["Ekogespenst, Erschaffer von Welten"] = {
210667,
},
["Wächtereulenküken"] = {
210669,
},
["Erloschenes Auge"] = {
210671,
},
["Hasserfülltes Auge"] = {
210672,
},
["Untersuchendes Auge"] = {
210673,
},
["Traumwelpling"] = {
210674,
},
["Alptraumwelpling"] = {
210675,
},
["Kanalrohrglibber"] = {
210677,
},
["Bergrückenferkel"] = {
210678,
},
["Braunes Ferkel"] = {
210679,
},
["Schwarzes Ferkel"] = {
210680,
},
["Thaumaturgisches Ferkel"] = {
210681,
},
["Alarm-o-Bot"] = {
210682,
},
["Billiges Blingtron-Imitat"] = {
210683,
},
["Roter Brutling"] = {
210690,
},
["Leylinienbrutling"] = {
210691,
},
["Urhornkalb"] = {
210694,
},
["Sonnengeborene Val'kyr"] = {
210695,
},
["Wyrmi Schleck"] = {
210697,
},
["Himmelskalb"] = {
210698,
},
["Teufelsfledermausjunges"] = {
210699,
},
["Corgiwelpe"] = {
210701,
},
["Ashamanes Raserei"] = {
214843,
},
["Mal von Aluneth"] = {
214849,
},
["T'uure"] = {
210733,
},
["Alptraumsamenkapsel"] = {
210766,
},
["Razelikhs Entweihung"] = {
210840,
337544,
},
["Tuch von Acherus"] = {
210852,
},
["Vol'jins Schlangenzauberschutz"] = {
210858,
},
["Schulterstücke des Runenmeisters"] = {
210867,
},
["Kirel narak"] = {
210970,
},
["Obsidiansteinschiftung"] = {
210992,
},
["Maske des Spiegelbilds"] = {
211006,
},
["Feenstaub"] = {
323695,
},
["50 uraltes Mana"] = {
211161,
222929,
},
["Glas Arkwein"] = {
211171,
},
["Erzbischof Benedictus' Entschädigung"] = {
211317,
},
["Al'maiesh, der Faden der Hoffnung"] = {
211435,
},
["Blick der Gerechtigkeit"] = {
211557,
},
["Verzauberte Knallfrösche"] = {
211613,
},
["Leere"] = {
1244254,
1245052,
1253220,
},
["Schädel der Man'ari aufnehmen"] = {
211766,
},
["Chaosklingen"] = {
214796,
},
["Tinte mischen"] = {
211808,
},
["Glyphe 'Feuriger Retter'"] = {
225560,
},
["Feuriger Retter"] = {
211830,
},
["Silberne Hand"] = {
211838,
},
["Glyphe 'Auge des Inquisitors'"] = {
225554,
},
["Auge des Inquisitors"] = {
211900,
},
["Dämonenauge"] = {
211911,
},
["Aluneth"] = {
211954,
},
["Braumeisterausrüstung"] = {
211972,
},
["Kuchen werfen"] = {
370616,
370937,
},
["Titanenblitz"] = {
212009,
378733,
},
["Einklang"] = {
212123,
},
["Marsch der Legion"] = {
212132,
},
["Odr, Schal der Ymirjar"] = {
212172,
337163,
},
["Siegel der Nekrofantasie"] = {
212216,
},
["Qa'pla, Kriegsbefehl der Eredar"] = {
212278,
336830,
},
["Die Klaue des Eliteraubtiers"] = {
212329,
},
["Glyphe 'Dreizack'"] = {
225543,
},
["Dreizack"] = {
212343,
},
["Glyphe 'Haken'"] = {
225541,
},
["Hirogebräu"] = {
212400,
},
["Glyphe 'Arachnophobie'"] = {
225535,
},
["Arachnophobie"] = {
212408,
},
["Glyphe 'Nesingwarys Nemesis'"] = {
225536,
},
["Nesingwarys Nemesis"] = {
212411,
},
["Glyphe 'Goblinisches Antigravitationsleuchtfeuer'"] = {
225539,
},
["Goblinisches Antigravitationsleuchtfeuer"] = {
212452,
},
["Teufelsrune der Empyreumgesellschaft erschaffen"] = {
212510,
},
["Glyphe 'Gesprungenes Eis'"] = {
225522,
},
["Gesprungenes Eis"] = {
212525,
},
["Trockeneis"] = {
212527,
},
["Thraxis trickreiche Treter"] = {
212539,
},
["Nesingwarys Fallentreter"] = {
212574,
},
["Spektralraptor"] = {
212633,
},
["Kiesel"] = {
212634,
},
["Glyphe 'Kiesel'"] = {
225552,
},
["Glyphe 'Flackern'"] = {
225551,
},
["Flackern"] = {
212637,
},
["Königin"] = {
212643,
},
["Dalaranbrillanz"] = {
212660,
292849,
},
["Zoom"] = {
212749,
},
["Kurier töten"] = {
212750,
},
["Wein anbieten"] = {
212781,
},
["Seelen verschlingen"] = {
284447,
},
["Klongranate"] = {
212849,
},
["Feuerrote Zerfledderer"] = {
212875,
},
["Schimmerfeld"] = {
212908,
},
["Sal'salabims Stärke"] = {
212935,
},
["Zur Ermordung markiert"] = {
212952,
},
["Lana'thels Wehklagen"] = {
212974,
},
["Fänge von Ashamane aufnehmen"] = {
212994,
},
["Varo'thens Zwang"] = {
213014,
},
["Kleidertruhe: Einwohner von Dalaran"] = {
213031,
213035,
},
["Kleidertruhe: Geschmolzener Kern"] = {
213032,
213037,
},
["Kleidertruhe: Oper von Karazhan"] = {
213033,
213036,
},
["Verbotene Berührung des verborgenen Meisters"] = {
213112,
},
["Blutfangwitwe"] = {
213115,
},
["Teufelsfeuerhöllenbestie"] = {
213134,
},
["Helgischt, Strick des Nebelmarodeurs"] = {
213154,
},
["Räuberischer Blutstarrer"] = {
213158,
},
["Schneefederreißer"] = {
213163,
},
["Prächtiger Düsterschnabel"] = {
213164,
},
["Viridianscharfkralle"] = {
213165,
},
["Stahlgebundener Verschlinger"] = {
213209,
},
["Rekrut der Empyreumgesellschaft"] = {
213226,
},
["Instabiler Rissstein"] = {
213258,
},
["Fällen"] = {
258657,
289597,
},
["Haustierbett"] = {
213337,
},
["Großes Nordurhorn"] = {
213339,
},
["Feuerkernhöllenbestie"] = {
213349,
},
["Frostsplitterhöllenbestie"] = {
213350,
},
["Akainus absolute Gerechtigkeit"] = {
213359,
},
["Lebensmittelvergiftung"] = {
213416,
217846,
},
["Dämon beherrschen"] = {
213463,
},
["Netzdrüse werfen"] = {
213481,
},
["Dietriche erschaffen"] = {
213485,
},
["Schlüpfriges Gebräu"] = {
213664,
224551,
},
["Vorsichtiger Schwung"] = {
213712,
},
["Blauen Koloss erschaffen"] = {
213792,
},
["Türkisfarbenen Koloss erschaffen"] = {
213799,
},
["Grünen Koloss erschaffen"] = {
213800,
},
["Grauen Koloss erschaffen"] = {
213802,
},
["Blauen Koloss beschwören"] = {
213810,
},
["Grünen Koloss beschwören"] = {
213812,
},
["Türkisfarbenen Koloss beschwören"] = {
213813,
},
["Grauen Koloss beschwören"] = {
213814,
},
["Teufelskernhundharnisch"] = {
213916,
},
["Blutopfer"] = {
213918,
},
["Portal freischalten"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Dämonischer Befehl"] = {
214038,
},
["\"Ab die Pest\"-Bombe"] = {
214066,
},
["Verschlüsselte Nachricht"] = {
214079,
218892,
},
["Der Blutpakt des Betrügers"] = {
214131,
},
["Nethergegengift"] = {
214140,
},
["Vortexbombe"] = {
224158,
},
["Spirituelle Reise"] = {
214147,
},
["Kazzaks letzter Fluch"] = {
214225,
},
["Sturmböen"] = {
214260,
},
["Wilfreds Siegel der überlegenen Beschwörung"] = {
214345,
337020,
},
["Alptraumessenz"] = {
214349,
},
["Bola abschießen"] = {
251902,
},
["Kristalliner Körper"] = {
214366,
},
["Magtheridons Macht"] = {
214403,
},
["Erstickende Flammen"] = {
214449,
},
["Strahlender Leykristall"] = {
214482,
},
["Kordel von Maiev der Mondpriesterin"] = {
214484,
},
["Trainingsfesseln der Familie Zodyck"] = {
214569,
},
["Skjoldr, Ivagonts Refugium"] = {
214576,
},
["Griff von Xalan dem Gefürchteten"] = {
214620,
},
["Seelenstärke des Kriegsherren"] = {
214622,
},
["Dejahnas Inspiration"] = {
214633,
281456,
},
["Schwarzblitz"] = {
214851,
},
["Gesegneter Verband"] = {
214689,
259483,
},
["Phyrix' Umarmung"] = {
234689,
},
["Ereignis senden"] = {
222304,
222429,
222435,
225475,
225483,
225490,
},
["Schwarzfrost"] = {
214775,
},
["Gründling der salzigen Tiefen"] = {
214791,
},
["Glitzerpony XL"] = {
214814,
},
["Flammendes Fass"] = {
214852,
},
["Attrappentooltip und allgemeiner Passiveffekt"] = {
214859,
214863,
214866,
214867,
},
["Ritus der Pflichtentbindung"] = {
214953,
},
["In Frost gehüllt"] = {
214962,
},
["Gasige Blase"] = {
214971,
},
["Tranchieren"] = {
296625,
},
["Magische Überreste"] = {
215043,
},
["Die Mauern fielen"] = {
215057,
},
["Tak'theritrix' Befehl"] = {
215068,
},
["Schicksalgeber"] = {
215090,
},
["Naj'entus' Rückgrat"] = {
215096,
},
["Die Königsmörder"] = {
215112,
},
["Gerinnender Glibber"] = {
215120,
},
["Fauliger Auswurf"] = {
215127,
},
["Raddons Kaskadenblick"] = {
215149,
},
["Lang vergessener Hippogryph"] = {
215159,
},
["Wucht des Donnergotts"] = {
215176,
},
["Seltsamer Edelstein"] = {
215193,
},
["Phasenverschobenes Gewebe"] = {
215196,
},
["Arkanes Wasser sammeln"] = {
215207,
},
["Anunds letzter Atem"] = {
215209,
},
["Schleier der Naglfar"] = {
215247,
},
["Mutter Shahraz' Verführung"] = {
236523,
},
["Fragile Echos"] = {
215266,
},
["Tobender Sturm"] = {
215293,
215296,
},
["Unscheinbare Kiste"] = {
215329,
},
["Verzaubern"] = {
279270,
},
["Kollabierender Schatten"] = {
215467,
},
["Ensemble: Plattenrüstung des brutalen Gladiators"] = {
215490,
238953,
},
["Bewaffnung des Draenorherausforderers"] = {
215536,
},
["Meisterhafte Grabschwinge"] = {
215545,
},
["Rattenhengst"] = {
215558,
},
["Zwergeule"] = {
215560,
},
["Arkanverstärker herstellen"] = {
215740,
},
["Brut von Serpentrix"] = {
215745,
},
["Partikelarrangeur"] = {
215751,
},
["Petey"] = {
215757,
},
["Flammenschuppe"] = {
215767,
},
["Brausende Fluten"] = {
242458,
},
["Matrone der Wichtel - Zufälligen Wichtel aufbauen"] = {
215892,
},
["Unstete Energie"] = {
230236,
},
["Zornseeles Gesundheitsstein"] = {
215909,
},
["Khadgars Zauberstab v2"] = {
215910,
},
["Stiefel der Effizienz"] = {
215915,
},
["Notfallpiratenkostüm"] = {
215916,
},
["Etwas angekautes Buch der Beleidigungen"] = {
215935,
},
["Pfad der Valarjar"] = {
215956,
},
["Xaviers Neugier"] = {
215957,
},
["Gegenstandsaura"] = {
216042,
},
["Ensemble: Kettenrüstung des Scharlachroten Kreuzzugs"] = {
216045,
},
["Ensemble: Schuppenpanzer des Scharlachroten Kreuzzugs"] = {
216046,
},
["Beharrlichkeit des Schwarzen Märtyrers"] = {
216059,
},
["Mechanisches Bombeneichhörnchen"] = {
216085,
},
["Ritualfokus"] = {
346447,
},
["Seelenstein der Nachtgeborenen"] = {
233621,
},
["Die Silberne Hand"] = {
216318,
},
["Kartoffeleintopf"] = {
216333,
},
["Rippchen"] = {
216347,
},
["Arkanes Bombardement"] = {
332892,
},
["Dreiwindheiltrank"] = {
216431,
},
["Salzwassertrank"] = {
216468,
},
["Spiel mit der Schwarzen Flamme"] = {
216506,
},
["Synthebräubrille XL"] = {
216526,
},
["Ensemble: Plattenset des kriegstreibenden Gladiators"] = {
216541,
216542,
},
["Ensemble: Schreckensplattenset des kriegstreibenden Gladiators"] = {
216543,
216544,
},
["Ensemble: Schuppenpanzerset des kriegstreibenden Gladiators"] = {
216545,
216546,
},
["Ensemble: Ringpanzerrüstung des kriegstreibenden Gladiators"] = {
216547,
216548,
},
["Ensemble: Kettenrüstung des kriegstreibenden Gladiators"] = {
216549,
216550,
},
["Ensemble: Drachenlederrüstung des kriegstreibenden Gladiators"] = {
216551,
216552,
},
["Ensemble: Eisenhautrüstung des kriegstreibenden Gladiators"] = {
216553,
216554,
},
["Ensemble: Lederrüstung des kriegstreibenden Gladiators"] = {
216555,
216556,
},
["Ensemble: Seidenrüstung des kriegstreibenden Gladiators"] = {
216557,
216558,
},
["Ensemble: Satinrüstung des kriegstreibenden Gladiators"] = {
216559,
216560,
},
["Ensemble: Teufelsgewebte Rüstung des kriegstreibenden Gladiators"] = {
216561,
216562,
},
["Ensemble: Kettenrüstung des wilden Kämpfers"] = {
216565,
216566,
},
["Ensemble: Drachenlederrüstung des wilden Kämpfers"] = {
216567,
216568,
},
["Ensemble: Schreckensplattenset des wilden Kämpfers"] = {
216569,
216570,
},
["Ensemble: Teufelsgewebte Rüstung des wilden Kämpfers"] = {
216571,
216572,
},
["Ensemble: Eisenhautrüstung des wilden Kämpfers"] = {
216573,
216574,
},
["Ensemble: Lederrüstung des wilden Kämpfers"] = {
216575,
216576,
},
["Ensemble: Plattenset des wilden Kämpfers"] = {
216577,
216578,
},
["Ensemble: Ringpanzerrüstung des wilden Kämpfers"] = {
216579,
216580,
},
["Ensemble: Satinrüstung des wilden Kämpfers"] = {
216581,
216582,
},
["Ensemble: Schuppenpanzerset des wilden Kämpfers"] = {
216583,
216584,
},
["Ensemble: Seidenrüstung des wilden Kämpfers"] = {
216585,
216586,
},
["Ensemble: Kettenrüstung des wilden Gladiators"] = {
216587,
216588,
},
["Ensemble: Drachenlederrüstung des wilden Gladiators"] = {
216589,
216590,
},
["Ensemble: Schreckensplattenset des wilden Gladiators"] = {
216591,
216592,
},
["Ensemble: Teufelsgewebte Rüstung des wilden Gladiators"] = {
216593,
216594,
},
["Ensemble: Eisenhautrüstung des wilden Gladiators"] = {
216595,
216596,
},
["Ensemble: Lederrüstung des wilden Gladiators"] = {
216597,
216598,
},
["Ensemble: Plattenset des wilden Gladiators"] = {
216599,
216600,
},
["Ensemble: Ringpanzerrüstung des wilden Gladiators"] = {
216601,
216602,
},
["Ensemble: Satinrüstung des wilden Gladiators"] = {
216603,
216604,
},
["Ensemble: Schuppenpanzerset des wilden Gladiators"] = {
216605,
216606,
},
["Ensemble: Seidenrüstung des wilden Gladiators"] = {
216607,
216608,
},
["Ensemble: Kettenrüstung des kriegstreibenden Kämpfers"] = {
216610,
216611,
},
["Ensemble: Drachenlederrüstung des kriegstreibenden Kämpfers"] = {
216612,
216613,
},
["Ensemble: Schreckensplattenset des kriegstreibenden Kämpfers"] = {
216614,
216615,
},
["Ensemble: Teufelsgewebte Rüstung des kriegstreibenden Kämpfers"] = {
216616,
216617,
},
["Ensemble: Eisenhautrüstung des kriegstreibenden Kämpfers"] = {
216618,
216619,
},
["Ensemble: Lederrüstung des kriegstreibenden Kämpfers"] = {
216620,
216621,
},
["Ensemble: Plattenset des kriegstreibenden Kämpfers"] = {
216622,
216623,
},
["Ensemble: Ringpanzerrüstung des kriegstreibenden Kämpfers"] = {
216624,
216625,
},
["Ensemble: Satinrüstung des kriegstreibenden Kämpfers"] = {
216626,
216627,
},
["Ensemble: Schuppenpanzerset des kriegstreibenden Kämpfers"] = {
216628,
216629,
},
["Ensemble: Seidenrüstung des kriegstreibenden Kämpfers"] = {
216630,
216631,
},
["Ensemble: Kettenrüstung des unbändigen Kämpfers"] = {
216632,
216633,
},
["Ensemble: Drachenlederrüstung des unbändigen Kämpfers"] = {
216634,
216635,
},
["Ensemble: Schreckensplattenset des unbändigen Kämpfers"] = {
216636,
216637,
},
["Ensemble: Teufelsgewebte Rüstung des unbändigen Kämpfers"] = {
216638,
216639,
},
["Ensemble: Eisenhautrüstung des unbändigen Kämpfers"] = {
216640,
216641,
},
["Ensemble: Lederrüstung des unbändigen Kämpfers"] = {
216642,
216643,
},
["Ensemble: Plattenset des unbändigen Kämpfers"] = {
216644,
216645,
},
["Ensemble: Ringpanzerrüstung des unbändigen Kämpfers"] = {
216646,
216647,
},
["Ensemble: Satinrüstung des unbändigen Kämpfers"] = {
216648,
216649,
},
["Ensemble: Schuppenpanzerset des unbändigen Kämpfers"] = {
216650,
216651,
},
["Ensemble: Seidenrüstung des unbändigen Kämpfers"] = {
216652,
216653,
},
["Ensemble: Kettenrüstung des unbändigen Gladiators"] = {
216654,
216655,
},
["Ensemble: Drachenlederrüstung des unbändigen Gladiators"] = {
216656,
216657,
},
["Ensemble: Schreckensplattenset des unbändigen Gladiators"] = {
216658,
216659,
},
["Ensemble: Teufelsgewebte Rüstung des unbändigen Gladiators"] = {
216660,
216661,
},
["Ensemble: Eisenhautrüstung des unbändigen Gladiators"] = {
216662,
216663,
},
["Ensemble: Lederrüstung des unbändigen Gladiators"] = {
216664,
216665,
},
["Ensemble: Plattenset des unbändigen Gladiators"] = {
216666,
216667,
},
["Ensemble: Ringpanzerrüstung des unbändigen Gladiators"] = {
216668,
216669,
},
["Ensemble: Satinrüstung des unbändigen Gladiators"] = {
216670,
216671,
},
["Ensemble: Schuppenpanzerset des unbändigen Gladiators"] = {
216672,
216673,
},
["Ensemble: Seidenrüstung des unbändigen Gladiators"] = {
216674,
216675,
},
["Arsenal: Waffen des wilden Kämpfers"] = {
216729,
216730,
},
["Arsenal: Waffen des kriegstreibenden Kämpfers"] = {
216731,
216732,
},
["Arsenal: Waffen des unbändigen Kämpfers"] = {
216733,
216734,
},
["Arsenal: Waffen des wilden Gladiators"] = {
216735,
216736,
},
["Arsenal: Waffen des unbändigen Gladiators"] = {
216738,
216739,
},
["Arsenal: Waffen des kriegstreibenden Gladiators"] = {
216740,
216741,
},
["Trank des Trotzes"] = {
216802,
},
["Trank der trivialen Unsichtbarkeit"] = {
216805,
},
["Trank der geschärften Sinne"] = {
216810,
},
["Ein Scheffel Äpfel"] = {
216827,
},
["Temporale Betäubung"] = {
216867,
},
["Kel'danaths Manafläschchen"] = {
216918,
},
["Nur intern - Hexenmeistertrupps erschaffen"] = {
216989,
},
["Foliant der Illusionen: Azeroth"] = {
217151,
},
["Mondgleiten"] = {
217153,
281521,
},
["Entwirren"] = {
217165,
303515,
428913,
428974,
428977,
428979,
},
["Foliant der Illusionen: Scherbenwelt"] = {
217171,
},
["Foliant der Illusionen: Nordend"] = {
217172,
},
["Foliant der Illusionen: Kataklysmus"] = {
217173,
},
["Foliant der Illusionen: Elementarlords"] = {
217174,
},
["Foliant der Illusionen: Pandaria"] = {
217175,
},
["Foliant der Illusionen: Geheimnisse der Shado-Pan"] = {
217177,
217651,
},
["Foliant der Illusionen: Draenor"] = {
217180,
217655,
},
["Stachelrochenjunges"] = {
217218,
},
["Illusion: Sonnenfeuer"] = {
217257,
},
["Illusion: Seelenfrost"] = {
217258,
},
["Illusion: Klingenbarrikade"] = {
217261,
},
["Illusion: Koloss"] = {
217265,
},
["Illusion: Mal des Schattenmonds"] = {
217267,
},
["Illusion: Mal der Zerschmetterten Hand"] = {
217269,
},
["Illusion: Mal des Blutenden Auges"] = {
217270,
},
["Illusion: Mal des Schwarzfels"] = {
217271,
},
["Illusion: Alptraum"] = {
217435,
},
["Illusion: Chronos"] = {
217440,
},
["Illusion: Todeskälte"] = {
217453,
},
["Hochgeistige Weingeister"] = {
217461,
},
["Blick des Sphärenwächters Collidus"] = {
217473,
},
["Stürmische Jahreszeit"] = {
217481,
},
["Gordokbock"] = {
217489,
},
["Fragment des Kerkers des Verräters"] = {
217496,
},
["Mannoroths blutrotes Bier"] = {
217504,
},
["Säulen des Dunklen Portals"] = {
217519,
337065,
},
["Mystischer Erstsemesterhut"] = {
217597,
},
["Kristallschleifen"] = {
217613,
},
["Ovyds Winterhülle"] = {
217634,
},
["Den Meister bitten, sich auf Euch zu verlassen"] = {
217668,
},
["Wurst werfen"] = {
217685,
},
["Meryls herbeigezauberte Erfrischung"] = {
217687,
},
["Gravil Goldzopfs berühmte Wurstzipfelmütze"] = {
217708,
},
["Umhang der Teufelsflammen"] = {
217735,
},
["Illusion: Rune des schneidenden Eises"] = {
217776,
},
["Fu Zan aufnehmen"] = {
217814,
},
["Hypermagnetischer Köder"] = {
217835,
},
["Auriphage Sardine"] = {
217836,
},
["Klecks echt klebrigen Leims"] = {
217837,
},
["Mikrovortexgenerator"] = {
217838,
},
["Wunschkristall"] = {
217839,
},
["Alchemistisches Haftmittel"] = {
217840,
},
["Zauberstab des Entzugs"] = {
217841,
},
["Seestern mit Faden"] = {
217842,
},
["Winzig kleines Greifgerät"] = {
217844,
},
["Edelkostüm: Grommash"] = {
217917,
},
["Taschenportal für Haustiere"] = {
218078,
},
["Bansheekostüm"] = {
218131,
},
["Solarkollaps"] = {
225134,
},
["Verdorrten Berserker freischalten"] = {
218195,
},
["Sturmschnabel beschwören"] = {
274145,
},
["Besänftigender Leysteinsplitter"] = {
218252,
},
["Band des beruhigenden Geflüsters"] = {
218254,
},
["Manawüter freischalten"] = {
218259,
},
["Zauberseher freischalten"] = {
218270,
},
["Sternenrufer freischalten"] = {
218271,
},
["Ominöses Leckerli"] = {
218279,
},
["Boje anbringen"] = {
218377,
},
["Ruf des Lichts"] = {
1227749,
},
["Rekursive Schläge"] = {
225135,
},
["Geist des Adlers"] = {
218513,
},
["Ambossschlag"] = {
401306,
},
["Ich habe eine Klaue!"] = {
218538,
},
["Ich habe einen Panzer!"] = {
218540,
},
["Ich habe Öl!"] = {
218541,
},
["Ich habe Sand!"] = {
218542,
},
["Ensemble: Teufelsgeschmiedete Plattenrüstung"] = {
218766,
},
["Ensemble: Teufelskettenrüstung"] = {
218767,
},
["Ensemble: Teufelsschleierlederrüstung"] = {
218768,
},
["Ensemble: Teufelserfüllte Stoffrüstung"] = {
218769,
},
["Teufelsschmieden"] = {
218772,
},
["Sternenlanzenwacht"] = {
218844,
},
["Arkaner Köder"] = {
218861,
},
["Rollfass"] = {
431883,
},
["Glyphe 'Blutrote Hülle'"] = {
225525,
},
["Blutrote Hülle"] = {
218983,
},
["Glyphe 'Eiskalte Hülle'"] = {
225524,
},
["Eiskalte Hülle"] = {
218991,
},
["Mal der Wächtereule"] = {
219064,
},
["Glyphe 'Waldpfad'"] = {
225533,
},
["Der Waldpfad"] = {
219094,
},
["Der 12. Geburtstag von WoW"] = {
219159,
},
["Glyphe 'Alpharudel'"] = {
225538,
},
["Alpharudel"] = {
219184,
},
["Glyphe 'Kleintierverhexung'"] = {
225550,
},
["Kleintierverhexung"] = {
219214,
},
["Grimoire der Shivarra"] = {
219437,
225556,
},
["Grimoire des Leerenfürsten"] = {
219446,
225558,
},
["Pflanzen"] = {
430927,
},
["Grimoire des Abyssals"] = {
219460,
225553,
},
["Grimoire des Zornwächters"] = {
219468,
225559,
},
["Knisternder Ochsenblitz"] = {
219511,
},
["Glyphe 'Knisternder Ochsenblitz'"] = {
232274,
},
["Knisternder Kranichblitz"] = {
219514,
},
["Insigne der Valarjar"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insigne der Traumweber"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insigne von Farondis' Hofstaat"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insigne des Hochbergstamms"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insigne der Wächterinnen"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insigne der Nachtsüchtigen"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Glyphe 'Yu'lons Anmut'"] = {
225547,
},
["Yu'lons Anmut"] = {
219558,
},
["Glyphe 'Qualmen'"] = {
225546,
},
["Glyphe 'Verwandlungsform'"] = {
225545,
},
["Verwandlungsform"] = {
219632,
},
["Geisterhaftes Verblassen"] = {
219670,
},
["Glyphe 'Blendgranate'"] = {
225549,
},
["Schwarz vor Augen"] = {
219694,
},
["Schädel des Dämons"] = {
219708,
},
["Teufelsberührte Seelen"] = {
219714,
},
["Glyphe 'Manaberührte Seelen'"] = {
225529,
},
["Manaberührte Seelen"] = {
219746,
},
["Kristallisierter Zweig Deckungszauber"] = {
219773,
},
["Szepter des Sargeras"] = {
219839,
},
["A'dals Licht"] = {
219840,
},
["Teufelsfokussierkristall"] = {
219871,
},
["Traumsamen pflanzen"] = {
224471,
},
["Bankett der Schattenseite"] = {
220021,
},
["Rattenhengstharnisch"] = {
220123,
},
["Fahle Flügel"] = {
220158,
},
["Goldene Bananen"] = {
220181,
},
["Lichtbrut beschwören"] = {
220193,
},
["Meisterhafter Plan"] = {
220195,
},
["Rattenhengstharnische"] = {
220229,
},
["Glyphe 'Teufelsschwingen'"] = {
225527,
},
["Teufelsschwingen"] = {
220230,
},
["Zerfledderte Flügel"] = {
220231,
},
["Junge mutierte Kriegsschildkröten"] = {
220236,
},
["Dämonischer Köder"] = {
220237,
},
["Glyphe 'Teufelsfeinde'"] = {
225528,
},
["Teufelsfeinde"] = {
220241,
},
["Glyphe 'Schattenfeinde'"] = {
225530,
},
["Schattenfeinde"] = {
220245,
},
["Krokospülung"] = {
220253,
},
["Kreischerpfeife"] = {
220260,
},
["Wichtelbindender Vertrag"] = {
220265,
},
["Vertrag der Witwenschwester"] = {
220266,
},
["Zauberstab des wilden Manas"] = {
220273,
},
["Glyphe 'Brandeilig'"] = {
225548,
},
["Brandeilig"] = {
220280,
},
["Gesichtslosen beschwören"] = {
220287,
},
["Anpassen"] = {
274072,
},
["Jorhuttam anlocken"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Bluttotemsatteldecke"] = {
220510,
220511,
},
["Emanation der Winde"] = {
220584,
},
["Verzerrendes Anima der Seelen"] = {
220645,
},
["Runen der Verdunkelung"] = {
220651,
},
["Der Haken des Knochenernters"] = {
220655,
},
["Tarnung des Todeswandlers"] = {
220658,
},
["Bollwerk des Eisernen Wächters"] = {
220662,
},
["Die Sonnenblüte"] = {
220663,
},
["Schnelle Schuhe"] = {
220664,
},
["Rauchpulver"] = {
220665,
},
["Feder des Mondgeistes"] = {
220670,
},
["Mal des Lichtungswächters"] = {
220676,
},
["Eichel des Unendlichen"] = {
220679,
},
["Entwürfe des großen Architekten"] = {
220681,
},
["Entkräftende Messer"] = {
220682,
},
["Syriel Sichelsturz' Notizen: Rabenwächter"] = {
220683,
},
["Letzter Atem des Waldes"] = {
220684,
},
["Die Bürde des Wollomanten"] = {
220688,
},
["Entwurf der Sterne"] = {
220690,
},
["Immerflammenkristall"] = {
220691,
},
["Legende des Affenkönigs"] = {
220692,
},
["Atem der unsterblichen Schlange"] = {
220693,
},
["Die Fäuste des Sturms"] = {
220694,
},
["Verlorene Geheimnisse des Wächters"] = {
220696,
},
["Funken des gefallenen Exarchen"] = {
220699,
},
["Herz der Verderbnis"] = {
220701,
},
["Schriftstücke des Endes"] = {
220703,
},
["Stab der Lichtgeborenen"] = {
220705,
224310,
},
["Klaue von N'Zoth"] = {
220706,
},
["Die Chiffre des gebrochenen Knochens"] = {
220708,
},
["Foliant der außerweltlichen Gifte"] = {
220709,
},
["Verlorener Kodex der Amani"] = {
220710,
},
["Der Kriegskolben von Shirvallah"] = {
220712,
},
["Spule der ertränkten Königin"] = {
220715,
},
["Ritus des Scharfrichters"] = {
220718,
},
["Gesicht des ersten Erweckers"] = {
220724,
},
["Seite aus Aponis Tagebuch"] = {
220726,
},
["Das brennende Juwel des Sargeras"] = {
220729,
},
["Strom'kar der Klingenbrecher"] = {
220731,
},
["Die Drachenschlächter"] = {
220732,
228132,
},
["Brennendes Blut des Weltenbrechers"] = {
220734,
},
["Schriftrolle der Teleportation: Rabenholdt"] = {
220746,
},
["Teleport: Niskara"] = {
220767,
},
["Verdächtige Kiste"] = {
220856,
},
["Markieren: Schurkengewölbe geplündert Quest"] = {
220965,
221763,
221765,
},
["Wiederherstellen"] = {
353590,
353650,
357775,
375361,
399324,
},
["Timolain beschwören"] = {
221259,
},
["Eine winzige Schutzbrille"] = {
221346,
},
["Tiefenlicht"] = {
221477,
},
["Schrei der Toten - Zufällige Truppe aufstellen"] = {
221518,
},
["Gebräu der schnellen Pfoten"] = {
221526,
},
["Gebräu des Himmelsversengers"] = {
221543,
},
["Gebräu des wagemutigen Herzens"] = {
221544,
},
["Blubberbauchgebräu"] = {
221545,
},
["Lungenfüllendes Gebräu"] = {
221547,
},
["Gebräu des Seewandlers"] = {
221548,
},
["Gebräu des federleichten Schritts"] = {
221549,
},
["Gebräu des akrobatischen Laufs"] = {
221550,
},
["Dachsködergebräu"] = {
221558,
},
["Smaragdwinde"] = {
221585,
},
["Inkantation"] = {
221628,
},
["Beruhigende Wasser"] = {
272989,
},
["Fanatiker der Horde"] = {
221683,
},
["Enthusiast der Allianz"] = {
221684,
},
["Silbrige Salbe"] = {
221690,
},
["Furor des wilden Gottes"] = {
221695,
},
["Eine Legende niederschreiben"] = {
221777,
},
["Blutrünstiger Instinkt"] = {
221786,
},
["Seuchenschwarm"] = {
221811,
},
["Zustellung"] = {
311517,
},
["Einsamkeit"] = {
221837,
},
["Quälender Zyklon"] = {
221845,
},
["Läuternder Irrwisch"] = {
221992,
},
["Transmutant"] = {
221906,
},
["Entfesselter Wyrmling"] = {
221907,
},
["Lauerndes Eulenkätzchen"] = {
221908,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["Rechtschaffenes Morgenlicht"] = {
222268,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
},
["Alptraumhaftes Sekret"] = {
222015,
},
["Schreckliche Tentakel"] = {
222167,
},
["Flüchtiges Sekret"] = {
222187,
},
["Prestigeträchtiger Bronzerenner"] = {
222202,
},
["Spiel mit Streichhölzern"] = {
222206,
},
["Prestigeträchtiger Königsrenner"] = {
222236,
},
["Prestigeträchtiger Waldrenner"] = {
222237,
},
["Prestigeträchtiger Elfenbeinrenner"] = {
222238,
},
["Prestigeträchtiger Azurrenner"] = {
222240,
},
["Prestigeträchtiger Mitternachtsrenner"] = {
222241,
},
["Grimmige Entschlossenheit"] = {
222267,
},
["Führung des Mahlstroms"] = {
222269,
},
["Sylvanwandler"] = {
222270,
},
["Rachsüchtigkeit"] = {
222271,
},
["Stille Präsenz"] = {
222272,
},
["Subtiler Vorteil"] = {
222273,
},
["Gänzlich verschlungen"] = {
222274,
},
["Segen"] = {
222275,
},
["Rücksichtslose Zauberei"] = {
222276,
},
["Uralter Manakristall"] = {
222333,
233126,
},
["Uralte Manafragmente"] = {
222334,
},
["Uraltes Manajuwel"] = {
222335,
222336,
},
["Kleidertruhe: Festliche Wegwerfkleidung"] = {
222367,
},
["Ungeschriebene Legende"] = {
222408,
},
["Verbündete der Natur"] = {
222512,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["Segen des Ordens"] = {
222578,
},
["Sturmgeschmiedetes Vrykulhorn"] = {
222630,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Explodierendes Fass"] = {
222667,
},
["Dalaranruhestein"] = {
222695,
450410,
1245828,
},
["Vergiftete Träume"] = {
222705,
},
["Komm und schneck sie dir"] = {
222898,
},
["Segen des Wiederverwerters"] = {
222851,
},
["Segen des Manasuchers"] = {
222852,
},
["Segen des Blutjägers"] = {
222853,
},
["Narzissas Spiegel"] = {
222907,
},
["100 uraltes Mana"] = {
222942,
},
["300 uraltes Mana"] = {
222945,
},
["150 uraltes Mana"] = {
222947,
},
["200 uraltes Mana"] = {
222950,
},
["Verbesserter telemantischer Signalgeber"] = {
222978,
},
["Tiefenbewohner"] = {
223018,
},
["Hungernde Klaue"] = {
223027,
},
["Arkanes Überbleibsel von Falanaar"] = {
223041,
241232,
},
["Flussbestienkalb"] = {
223110,
},
["Prismatisches Schmuckstück"] = {
223143,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Krabbenmesser"] = {
223303,
},
["Feuerfledermausjunges"] = {
223339,
},
["Boshaftes gilnearisches Kriegsross"] = {
223341,
},
["Boshaftes Kriegstrike"] = {
223354,
},
["Corgnelius"] = {
223359,
},
["Boshafter Kriegsschreiter"] = {
223363,
},
["Lagan"] = {
223409,
},
["Mobilen telemantischen Signalgeber zurückgeben"] = {
223444,
},
["Selbstgebastelte Festmaske"] = {
223446,
},
["Totem des tragenden Windes"] = {
223493,
},
["Kriegsharnisch der Himmelshörner"] = {
223497,
},
["Kriegsharnisch der Flussmähnen"] = {
223498,
},
["Kriegsharnisch der Bluttotems"] = {
223499,
},
["Kriegsharnisch des Hochbergstamms"] = {
223500,
},
["Brulfaustgötze"] = {
223594,
},
["Arkflamme werfen"] = {
223549,
},
["Kreischer"] = {
302003,
},
["Geisterbeeren"] = {
223573,
},
["Boshafter Kriegselekk"] = {
223578,
},
["Sonnenfrucht"] = {
223595,
},
["Traumbeeren"] = {
223602,
},
["Taschenteufelskondensator"] = {
223639,
},
["Elegante Ermittlerbrille"] = {
223665,
},
["Dornenstiel"] = {
223667,
},
["Blüte von G'Hanir"] = {
223670,
},
["Perfekte Traumhainblüte"] = {
223676,
},
["75 uraltes Mana"] = {
223677,
},
["Sonnenblütenpollen"] = {
223722,
},
["Ast eines Urtums"] = {
223733,
},
["Schaden erhöhen"] = {
223740,
},
["Wappen des Heldentums"] = {
223753,
223756,
},
["Wappen des Blutbads"] = {
223754,
223757,
},
["Wappen der Verwüstung"] = {
223755,
223758,
},
["Dimensionsreisen für Fortgeschrittene"] = {
223805,
},
["Mechanischer Holzextraktor"] = {
223814,
},
["Tierfelsen"] = {
223839,
},
["Assassinen rufen"] = {
223874,
},
["Lieder der Horde"] = {
223937,
223940,
},
["Lieder der Allianz"] = {
223938,
223941,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
},
["Besudelte Verstärkung"] = {
224001,
284307,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Teufelssaurierstampede"] = {
224059,
},
["Kerzenlicht"] = {
441994,
},
["Teufelssaurierbiss"] = {
224073,
},
["Schockhalsband für Teufelssaurier"] = {
224076,
},
["Mal der Hirschkuh"] = {
224123,
},
["Muskelkraft des Ettin"] = {
224164,
},
["Infusion des Meisterjägers"] = {
224169,
},
["Leyzerschmettern"] = {
224199,
},
["Owens Test"] = {
224300,
},
["Sonnenblüte"] = {
224301,
},
["Push Item - Pestilential Hide of Nythendra"] = {
224308,
},
["Unvollendetes Totem"] = {
224309,
},
["Verzauberte Begräbnisurne"] = {
224379,
},
["Kyrtos' Forschungsnotizen"] = {
224380,
},
["Unbeständiger Leylinienkristall"] = {
224381,
},
["Endlosstein"] = {
224382,
},
["Plüschelekksouvenir"] = {
224397,
},
["Plüschraptorsouvenir"] = {
224401,
},
["Hofschreiber"] = {
224403,
},
["Teufelssaurierimbiss"] = {
224412,
},
["Traditionsgebräu der Feuersteinläufer"] = {
224489,
},
["1 uraltes Mana"] = {
224531,
224533,
},
["3 uraltes Mana"] = {
224534,
},
["5 uraltes Mana"] = {
224535,
},
["Alptraumpeitscher"] = {
224536,
},
["Waffen erschaffen"] = {
224540,
},
["Zevrims Hunger"] = {
224550,
},
["Lavabrunnen"] = {
224702,
},
["Analysieren"] = {
370874,
1288474,
},
["Das Meer!"] = {
224753,
},
["+15 Angelfertigkeit"] = {
224781,
},
["Alptraumtreant"] = {
224786,
},
["Buchband der Wahrheit"] = {
224791,
},
["Haufen von Knochen und anderen Resten - Monstrosität bauen"] = {
224813,
},
["Makelloser Protoschuppengurt"] = {
224837,
},
["Credit - Essenz des Scharfrichters"] = {
224875,
},
["Echo von Falanaar"] = {
224989,
},
["Projektion eines zukünftigen Fal'dorei"] = {
224992,
},
["Iridis Verstärkung"] = {
224999,
},
["Spinnenwurf"] = {
225000,
},
["Seht, was Ihr wollt"] = {
225021,
},
["Insekten schocken"] = {
225022,
},
["Lebender Panzer"] = {
225033,
},
["Aegisjalmur, die Armschützer der Anbetung"] = {
225036,
},
["Kristalline Schockwelle"] = {
225123,
},
["Accelerando"] = {
225125,
},
["Köstlicher Kuchen!"] = {
225126,
},
["Arkaner Hieb"] = {
225127,
},
["Gelassenheit des Nachtbrunnens"] = {
225128,
229670,
},
["Triumvirat"] = {
225129,
},
["Konstellationen"] = {
225136,
},
["Sternentor"] = {
225137,
},
["Voraussicht"] = {
225139,
377360,
},
["Höllischer Vertrag"] = {
225140,
},
["Perfider Pakt"] = {
225142,
},
["Seht, was Ihr nicht wollt"] = {
225151,
},
["Frizzos Fingerfalle"] = {
225155,
281262,
},
["Wichtelpakt"] = {
225167,
},
["Ghulgrabstein"] = {
225173,
},
["Signalgeber der Aschenzungen"] = {
225179,
},
["Verzauberte Rinde"] = {
225181,
},
["Befehle der Jagdschützen"] = {
225182,
},
["Schwur des Ochseninitianden"] = {
225185,
},
["Schwur des Knappen"] = {
225186,
},
["Schwur des Akolythen"] = {
225187,
},
["Banditensteckbrief"] = {
225188,
},
["Irdenes Mal"] = {
225189,
},
["Runenverziertes Band des Aspiranten"] = {
225190,
},
["Benax"] = {
225200,
},
["Nahrungsfusion"] = {
225405,
225406,
},
["Stadtportal: Shala'nir"] = {
225428,
},
["Stadtportal: Sashj'tar"] = {
225434,
},
["Stadtportal: Kal'delar"] = {
225435,
},
["Stadtportal: Faronaar"] = {
225436,
},
["Stadtportal: Lian'tril"] = {
225440,
},
["Blut von Sargeras entziehen"] = {
225443,
},
["Zauberbombe aufladen"] = {
225513,
},
["Glyphe 'Hirschkuh'"] = {
225531,
},
["Glyphe 'Herbstliches Wachstum'"] = {
225534,
},
["Ehrenmedaille"] = {
225567,
},
["Thal'kiel's Chatter - Skull Summon"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Squirky"] = {
225663,
1294165,
},
["Verbesserte Qualität"] = {
225669,
},
["N'eros Versprechen"] = {
225683,
},
["Plüschmurlocsouvenir"] = {
225688,
},
["Böse Miez"] = {
225761,
},
["Leyfederhippogryph"] = {
225765,
},
["Außerordentlich dickes Mojo"] = {
225798,
},
["Manabecken erschaffen"] = {
225819,
},
["Arkandusche erschaffen"] = {
225821,
},
["Entrückung"] = {
225823,
},
["Lichtkugel aufstellen"] = {
225824,
},
["Puderdose öffnen"] = {
225828,
},
["Nachtschimmerirrwisch"] = {
225832,
},
["Wachtraum"] = {
278513,
},
["Massensondierung von Leystein"] = {
225902,
},
["Massensondierung von Teufelsschiefer"] = {
225904,
},
["Pfosten des Zorns"] = {
226040,
},
["Symmetrie der Shivarra"] = {
226045,
},
["Pfosten des Glücks"] = {
226047,
},
["Pfosten des Nachsinnens"] = {
226048,
},
["Phiole mit grünem Schleim"] = {
226175,
},
["Kodex des ruhigen Gemüts"] = {
226241,
226248,
227239,
227240,
},
["Mächtiger Sauereientferner"] = {
226267,
},
["Verlorene Forschungsnotizen"] = {
226297,
},
["Aufgeladenes Modul"] = {
226310,
},
["Seelenflamme der Stärkung"] = {
226322,
},
["Seelenflamme des Eifers"] = {
226325,
},
["Seelenflamme der Einsicht"] = {
226326,
},
["Seelenflamme der Verjüngung"] = {
226327,
},
["Seelenflamme der Geißelung"] = {
226329,
},
["Wundersamer Weisheitsball"] = {
226682,
},
["Niedergang"] = {
226812,
},
["Gerettetes Rehkitz"] = {
226813,
},
["Schleuder für Magnetsprengkapseln"] = {
226841,
},
["Leyfunke"] = {
231941,
},
["Anomale Energien neutralisieren"] = {
227039,
},
["Foliant des ruhigen Gemüts"] = {
227043,
},
["Zornbringer Murky"] = {
227051,
},
["Kürassier Murky"] = {
227052,
},
["Aufgeladene Zauberbombe"] = {
227092,
},
["Schneebiss"] = {
227093,
},
["Nobelgartenhase"] = {
227113,
},
["Pfeife des Flugmeisters"] = {
248906,
253937,
},
["Starthand"] = {
227388,
233428,
},
["Neues Wachstum"] = {
227409,
},
["Liebestrank Nr. 13"] = {
227412,
},
["Foliant des klaren Geistes"] = {
227561,
},
["Kodex des klaren Geistes"] = {
227562,
227564,
},
["Manawahrsagestein"] = {
227723,
},
["Schimmernde uralte Manazusammenballung"] = {
227729,
},
["Donnerritual"] = {
230222,
},
["Sechsfedriger Fächer"] = {
227868,
},
["Gjallars Horn"] = {
227953,
},
["Arkadische Kriegsschildkröte"] = {
227956,
},
["Feuriger Flammling"] = {
227964,
},
["Sturmdrache des rachgierigen Gladiators"] = {
227986,
},
["Sturmdrache des furchtlosen Gladiators"] = {
227988,
},
["Sturmdrache des unbarmherzigen Gladiators"] = {
227989,
},
["Sturmdrache des grimmigen Gladiators"] = {
227991,
},
["Sturmdrache des stürmischen Gladiators"] = {
227994,
},
["Sturmdrache des dominanten Gladiators"] = {
227995,
},
["Gunst des Nethers"] = {
228139,
},
["Den Kosmos beobachten"] = {
228140,
},
["Marfisis riesiges Räuchergefäß"] = {
228141,
},
["Arkane Tafel von Falanaar"] = {
228211,
241228,
},
["Puzzle lösen"] = {
228214,
},
["Probe sammeln"] = {
228271,
},
["Persönliches Ei"] = {
228290,
},
["Krotas Schild"] = {
228323,
},
["Glyphe 'Krachender Donner'"] = {
228381,
},
["Krachender Donner"] = {
228379,
},
["Mal des schweren Balgs"] = {
228402,
228403,
228404,
},
["Mal der uralten Priesterin"] = {
228408,
228409,
228410,
},
["Mal des erfahrenen Soldaten"] = {
228405,
228406,
228407,
},
["Zugang zu den Ruinen von Falanaar"] = {
228411,
},
["Stabilisierte Energie"] = {
228450,
},
["Manakostprobe"] = {
228461,
},
["Melandrus' Signet"] = {
228462,
},
["Brysngamen, Halsring von Helheim"] = {
228463,
},
["Splitter der Macht"] = {
228467,
228468,
},
["Flammendes Dämonenherz"] = {
228483,
},
["Schattenhaftes Dämonenherz"] = {
228484,
},
["Manipulierendes Dämonenherz"] = {
228485,
},
["Flüsterndes Dämonenherz"] = {
228486,
},
["Gewaltiges Dämonenherz"] = {
228487,
},
["Zeichen zeigen"] = {
228886,
},
["Dunkelwasserrochen"] = {
228919,
},
["Sprechender Kopf von Aargoss"] = {
229016,
},
["Machtgetränkte seidengewebte Tasche"] = {
229041,
229043,
229045,
},
["Ätzmaul"] = {
229090,
},
["Schneeboldwicht"] = {
229091,
},
["Nerubischer Schwärmer"] = {
229092,
},
["Magmawüterchen"] = {
229093,
},
["Eisenbeschlagener Protowelpe"] = {
229094,
},
["Runengeschmiedetes Dienerlein"] = {
229095,
},
["Späherjunges des Sanktums"] = {
229096,
},
["Winterwüterchen"] = {
229097,
},
["Knallpeitscher"] = {
229098,
},
["Ultrapanzer G0-R41-0N"] = {
229099,
},
["Schleichendes Tentakel"] = {
229100,
},
["Knochi"] = {
229101,
},
["Seelengebrochener Welpling"] = {
229104,
},
["Ghulsklave"] = {
229105,
},
["Niederträchtige Seele"] = {
229106,
},
["Flutschi"] = {
280619,
},
["Schlag zwölf"] = {
278505,
},
["Vantusrune: Odyn"] = {
229174,
229177,
229180,
229183,
},
["Vantusrune: Guarm"] = {
229175,
229178,
229181,
229184,
},
["Vantusrune: Helya"] = {
229176,
229179,
229182,
229185,
},
["Trank der verlängerten Macht"] = {
229206,
229217,
229218,
229220,
},
["Telemantische Kugel werfen"] = {
229213,
230839,
231094,
},
["Ordensressourcen gewähren (200)"] = {
229238,
},
["Wyrmzungenverkleidung"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Ban-Lu, Begleiter des Großmeisters"] = {
229385,
},
["Treuer Wolfsfalke des Meisterjägers"] = {
229386,
},
["Giftbrutbezwinger des Todesgebieters"] = {
229387,
},
["Blutrünstiger Kriegswyrm des Schlachtenfürsten"] = {
229388,
},
["Rebellischen Bürger bewaffnen"] = {
233234,
},
["Wilder Wolfsfalke des Meisterjägers"] = {
229438,
},
["Schrecklicher Wolfsfalke des Meisterjägers"] = {
229439,
},
["Boshafter Kriegsbär"] = {
229486,
229487,
},
["Adel"] = {
303348,
},
["Mittnacht"] = {
229499,
},
["Boshafter Kriegslöwe"] = {
229512,
},
["Giftzahn"] = {
402124,
1291718,
},
["Extend Hatchling Duration"] = {
229709,
},
["Arkane Nullifikation"] = {
229751,
},
["Arachnodrohne aktivieren"] = {
229833,
},
["Ölverschmiert"] = {
229868,
},
["Schmierflüssigkeit"] = {
229836,
},
["Große rote Strahlen"] = {
229837,
},
["Ensemble: Geschwärzte Rüstung der Defias"] = {
229863,
},
["Prügeleikarte: Trauerwächter"] = {
229936,
},
["Prügeleikarte: Das große Flutschen"] = {
229955,
},
["Prügeleikarte: Braubalgerei"] = {
229956,
},
["Prügeleikarte: Senya"] = {
229957,
},
["Prügeleikarte: Prügelei 05"] = {
229959,
},
["Prügeleikarte: Prügelei 06"] = {
229960,
},
["Prügeleikarte: Prügelei 07"] = {
229962,
},
["Prügeleikarte: Prügelei 08"] = {
229963,
},
["Helyas Horn"] = {
229991,
},
["Grausames Erdrosseln"] = {
230011,
},
["Kampfgildentrank der verlängerten Macht"] = {
230039,
},
["Würziges Falkosaurieromelett"] = {
230046,
},
["Luffaschwamm mit Federn"] = {
230047,
},
["Luffaschrubben"] = {
230048,
},
["Falkosaurierraserei"] = {
230400,
},
["Essensglocke"] = {
230101,
239990,
},
["Wächterfamiliar"] = {
230121,
},
["Prüfung einleiten"] = {
230193,
230492,
},
["Schwarzfelsrubin herstellen"] = {
230264,
},
["Lavahaut"] = {
230286,
},
["Zierde der brennenden Glut"] = {
230295,
},
["Elfenbeinfarbene Klaue"] = {
230357,
},
["Mal der Beute"] = {
230381,
},
["Gejagt"] = {
1235030,
},
["Nest bauen"] = {
230387,
},
["Wiedergekäutes Blatt"] = {
230396,
},
["Elfenbeinfarbene Feder"] = {
230398,
},
["Elfenbeinfarbener Falkenschreiter"] = {
230401,
},
["Pflichtbewusster Knappe"] = {
230443,
},
["Pflichtbewusster Grunzling"] = {
230444,
},
["Dunkelspeer zerlegen"] = {
230467,
},
["Bulliger Basilisk des Grubenkämpfers"] = {
230844,
},
["Trommeln des Berges"] = {
230935,
230936,
230954,
230955,
},
["Manasäbler des Arkanisten"] = {
230987,
},
["Boshafter Kriegsskorpion"] = {
230988,
},
["Leysichtbrille"] = {
230998,
},
["Kaputter Beutel mit Haustierbedarf"] = {
231015,
},
["Albinobussard"] = {
231017,
},
["Purpurfarbene Blüte"] = {
231129,
},
["Kleine Satteltasche"] = {
231142,
},
["Dreckiger Löffel"] = {
231143,
},
["Falsche Zähne"] = {
231144,
},
["Verdorrte befehligen"] = {
231207,
},
["Junger Sonnenflitzer"] = {
231215,
},
["Würfel der Erinnerung beschwören"] = {
231375,
},
["Kleiner Zauber des Lebens"] = {
231415,
1239923,
},
["Kleiner Zauber der Trägheit"] = {
231422,
1239918,
},
["Zauber der Stärke"] = {
231423,
1239916,
},
["Zauber der Geschicklichkeit"] = {
231424,
1239914,
},
["Glimmender Glutwyrm"] = {
231428,
},
["Mörderisches Omen der Schattenklinge"] = {
231434,
},
["Goldenes Streitross des Hochlords"] = {
231435,
},
["Mondschwingengestalt des Erzdruiden"] = {
231437,
},
["Wütender Sturm des Scharfsehers"] = {
231442,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
},
["Riesenzauber der Schlange"] = {
231502,
1239911,
},
["Riesenzauber des Unerschütterlichen"] = {
231503,
1239905,
},
["Stadtportal"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Zauber des Gifts"] = {
231510,
},
["Tödliches Omen der Schattenklinge"] = {
231523,
},
["Unheilvolles Omen der Schattenklinge"] = {
231524,
},
["Blutrotes Omen der Schattenklinge"] = {
231525,
},
["Rachsüchtiges Streitross des Hochlords"] = {
231587,
},
["Wachsames Streitross des Hochlords"] = {
231588,
},
["Tapferes Streitross des Hochlords"] = {
231589,
},
["Brustrüstungsbonus"] = {
231626,
},
["Horn des Frostwyrms"] = {
363344,
},
["Ensemble: Gewänder der auserwählten Toten"] = {
231638,
231671,
231672,
231673,
},
["Leben simulieren"] = {
231649,
},
["Ensemble: Gewand der auserwählten Toten"] = {
231674,
231675,
231676,
231677,
1218722,
1218723,
1218724,
1218725,
},
["Ensemble: Ketten der auserwählten Toten"] = {
231678,
231679,
231680,
231681,
1218726,
1218727,
1218728,
1218729,
},
["Ensemble: Requiemplatte der auserwählten Toten"] = {
231683,
231684,
231685,
231686,
1218730,
1218731,
1218732,
1218733,
},
["Allheilmittelchen der Firma Krone"] = {
231784,
},
["Manafunke"] = {
231939,
},
["Fluktuierender Bogenkondensator"] = {
231943,
},
["Truhe des Prophezeiten"] = {
231953,
},
["Handschuhe des Prophezeiten"] = {
231954,
},
["Helm des Prophezeiten"] = {
231955,
},
["Gamaschen des Prophezeiten"] = {
231956,
},
["Schulterstücke des Prophezeiten"] = {
231957,
},
["Umhang des Prophezeiten"] = {
231958,
},
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
},
["Glyphe 'Getreues Ross'"] = {
232275,
},
["Getreues Ross"] = {
231997,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
},
["Heroische Entschlossenheit"] = {
232043,
},
["Obst geben"] = {
232112,
},
["Merkwürdige Energiekugel"] = {
232195,
},
["Vergraben"] = {
463196,
},
["Zwölfsaitige Gitarre"] = {
232592,
},
["Diabolischen Folianten binden"] = {
232323,
},
["Urzeitlicher Flammensäbler"] = {
232405,
},
["Blast das Mrgrglhjorn"] = {
232454,
},
["Zeitwelle"] = {
232491,
},
["Flammenabsorption"] = {
232498,
},
["Kluftwurm"] = {
232519,
},
["Boshafte Kriegsschildkröte"] = {
232523,
232525,
},
["Seelenprisma der Illidari"] = {
232607,
},
["Hölzerner-Pepe-Schwimmer"] = {
232613,
},
["Nagetier von gewöhnlicher Größe"] = {
232648,
},
["Knacker"] = {
232867,
},
["Finger abgespreizt"] = {
233027,
},
["Leichenverwahrung"] = {
233029,
},
["Salut eines Champions"] = {
233069,
},
["Unstete Mahnung"] = {
234814,
},
["Leyschuppenkoi"] = {
233232,
},
["Bändigen"] = {
365846,
},
["Glyphe 'Zwielichtwachstum'"] = {
233278,
},
["Zwielichtwachstum"] = {
233277,
},
["Durchnässter Haustierbedarf"] = {
233325,
},
["Ewiglebende Spore"] = {
233331,
},
["Höhlenmokassinschlange"] = {
233333,
},
["Junger Giftzahn"] = {
233335,
},
["Leygewobener fliegender Teppich"] = {
233364,
},
["Gebräuexplosion"] = {
239177,
},
["Antiserum verabreichen"] = {
233438,
},
["Mists Timewalking Marker"] = {
233495,
},
["Ensemble: Kettenrüstung des schrecklichen Gladiators"] = {
233578,
},
["Ensemble: Drachenlederrüstung des schrecklichen Gladiators"] = {
233580,
},
["Ensemble: Schreckensplattenrüstung des schrecklichen Gladiators"] = {
233588,
},
["Rotes Drachenkopfkostüm"] = {
233594,
},
["Rotes Drachenkörperkostüm"] = {
233598,
},
["Rotes Drachenschwanzkostüm"] = {
233599,
},
["Ensemble: Teufelsgewebte Rüstung des schrecklichen Gladiators"] = {
233602,
},
["Ensemble: Eisenhautrüstung des schrecklichen Gladiators"] = {
233603,
},
["Ensemble: Lederrüstung des schrecklichen Gladiators"] = {
233604,
},
["Ensemble: Plattenrüstung des schrecklichen Gladiators"] = {
233605,
},
["Ensemble: Ringpanzerrüstung des schrecklichen Gladiators"] = {
233606,
},
["Ensemble: Satinrüstung des schrecklichen Gladiators"] = {
233607,
},
["Ensemble: Schuppenpanzerrüstung des schrecklichen Gladiators"] = {
233608,
},
["Ensemble: Seidenrüstung des schrecklichen Gladiators"] = {
233609,
},
["Ensemble: Kettenrüstung des erbitterten Gladiators"] = {
233610,
233611,
},
["Ensemble: Drachenlederrüstung des erbitterten Gladiators"] = {
233612,
233651,
},
["Ensemble: Schreckensplattenrüstung des erbitterten Gladiators"] = {
233613,
233653,
},
["Ensemble: Teufelsgewebte Rüstung des erbitterten Gladiators"] = {
233615,
233654,
},
["Ensemble: Eisenhautrüstung des erbitterten Gladiators"] = {
233617,
233655,
},
["Ensemble: Lederrüstung des erbitterten Gladiators"] = {
233618,
233656,
},
["Ensemble: Plattenrüstung des erbitterten Gladiators"] = {
233624,
233657,
},
["Ensemble: Ringpanzerrüstung des erbitterten Gladiators"] = {
233625,
233658,
},
["Ensemble: Satinrüstung des erbitterten Gladiators"] = {
233628,
233659,
},
["Ensemble: Schuppenpanzerrüstung des erbitterten Gladiators"] = {
233630,
233660,
},
["Ensemble: Seidenrüstung des erbitterten Gladiators"] = {
233632,
233662,
},
["Buddler"] = {
233647,
},
["Naxxy"] = {
233649,
},
["Hearthy"] = {
233650,
},
["Naschbär"] = {
233805,
},
["Horde War Effort Credit"] = {
233814,
},
["Coilskar Brute - Build Troop"] = {
233865,
},
["Grimtotem Warrior - Build Troop"] = {
233875,
},
["Glücksbringende Hasenpfote"] = {
233893,
},
["Kam Xi'raff"] = {
233978,
281457,
},
["Abyssisches Wappen werfen"] = {
234024,
},
["Entfesseltes Chaos"] = {
275144,
},
["Gestachelte Zurechtweisung"] = {
234106,
},
["Schande"] = {
234109,
},
["Robe eines Schattenhammerkultisten"] = {
234182,
},
["Gugel eines Schattenhammerkultisten"] = {
234184,
},
["Mantel eines Schattenhammerkultisten"] = {
234185,
},
["Zuckerrausch"] = {
306453,
},
["Käfig der Legion öffnen"] = {
234410,
},
["Bootfahren"] = {
234449,
},
["Belobigung der Klaxxi"] = {
234502,
},
["Belobigung der Shado-Pan"] = {
234503,
},
["Belobigung des Goldenen Lotus"] = {
234504,
},
["Belobigung der Himmlischen Erhabenen"] = {
234505,
},
["Belobigung des Sonnenhäscheransturms"] = {
234506,
},
["Belobigung der Offensive der Kirin Tor"] = {
234507,
},
["Belobigung der Ackerbauern"] = {
234509,
},
["Belobigung des Ordens der Wolkenschlange"] = {
234510,
},
["Belobigung der Herrschaftsoffensive"] = {
234511,
},
["Belobigung der Operation Schildwall"] = {
234512,
},
["Belobigung des Shado-Pan-Vorstoßes"] = {
234513,
},
["Belobigung der Angler"] = {
234514,
},
["Belobigung von Kaiser Shaohao"] = {
234515,
},
["Ewiger Welpling"] = {
234555,
},
["Paradoxer Geist"] = {
234556,
},
["Welpen freilassen"] = {
234639,
},
["Schiff bauen"] = {
234647,
},
["Saruans Entschlossenheit"] = {
234653,
},
["Rammals Hintergedanke"] = {
234710,
},
["Ensemble: Kettenrüstung des stolzen Gladiators"] = {
234729,
234753,
},
["Ensemble: Drachenlederrüstung des stolzen Gladiators"] = {
234732,
234754,
},
["Ensemble: Schreckensplattenrüstung des stolzen Gladiators"] = {
234733,
234757,
},
["Ensemble: Teufelsgewebte Rüstung des stolzen Gladiators"] = {
234735,
234759,
},
["Ensemble: Eisenhautrüstung des stolzen Gladiators"] = {
234738,
234760,
},
["Ensemble: Lederrüstung des stolzen Gladiators"] = {
234739,
234766,
},
["Ensemble: Plattenrüstung des stolzen Gladiators"] = {
234748,
234767,
},
["Ensemble: Ringpanzerrüstung des stolzen Gladiators"] = {
234749,
234768,
},
["Ensemble: Satinrüstung des stolzen Gladiators"] = {
234750,
234769,
},
["Ensemble: Schuppenpanzerrüstung des stolzen Gladiators"] = {
234751,
234770,
},
["Ensemble: Seidenrüstung des stolzen Gladiators"] = {
234752,
234771,
},
["Dinomojo"] = {
234781,
},
["Feger beschwören"] = {
263033,
},
["Maraads letzter Atemzug"] = {
234848,
340458,
},
["Ensemble: Kettenrüstung des tyrannischen Gladiators"] = {
234883,
234924,
},
["Ensemble: Drachenlederrüstung des tyrannischen Gladiators"] = {
234887,
234925,
},
["Ensemble: Schreckensplattenrüstung des tyrannischen Gladiators"] = {
234907,
234926,
},
["Ensemble: Teufelsgewebte Rüstung des tyrannischen Gladiators"] = {
234909,
234927,
},
["Ensemble: Satinrüstung des tyrannischen Gladiators"] = {
234910,
234934,
},
["Ensemble: Eisenhautrüstung des tyrannischen Gladiators"] = {
234911,
234928,
},
["Ensemble: Lederrüstung des tyrannischen Gladiators"] = {
234912,
234930,
},
["Ensemble: Plattenrüstung des tyrannischen Gladiators"] = {
234918,
234932,
},
["Ensemble: Ringpanzerrüstung des tyrannischen Gladiators"] = {
234919,
234933,
},
["Ensemble: Schuppenpanzerrüstung des tyrannischen Gladiators"] = {
234921,
234935,
},
["Ensemble: Seidenrüstung des tyrannischen Gladiators"] = {
234923,
234936,
},
["Ensemble: Seidenrüstung des bösartigen Gladiators"] = {
234940,
},
["Ensemble: Schuppenpanzerrüstung des bösartigen Gladiators"] = {
234942,
},
["Ensemble: Plattenrüstung des bösartigen Gladiators"] = {
234943,
},
["Ensemble: Eisenhautrüstung des bösartigen Gladiators"] = {
234945,
},
["Ensemble: Lederrüstung des bösartigen Gladiators"] = {
234948,
},
["Ensemble: Drachenlederrüstung des bösartigen Gladiators"] = {
234949,
},
["Ensemble: Satinrüstung des bösartigen Gladiators"] = {
234950,
},
["Ensemble: Teufelsgewebte Rüstung des bösartigen Gladiators"] = {
234951,
},
["Ensemble: Ringpanzerrüstung des bösartigen Gladiators"] = {
234952,
},
["Ensemble: Schreckensplattenrüstung des bösartigen Gladiators"] = {
234953,
},
["Ensemble: Kettenrüstung des bösartigen Gladiators"] = {
234954,
},
["Zauberstab der Bannung"] = {
234966,
},
["Eiserner Schutz"] = {
235003,
},
["Preis des Fortschritts"] = {
235011,
},
["Birne benutzen"] = {
235015,
},
["Schwärender Karbunkel"] = {
235017,
},
["Initiative des Meisterassassinen"] = {
235022,
},
["X'onis Umarmung"] = {
235039,
},
["Der kaiserliche Kondensator"] = {
235053,
},
["Arsenal: Waffen des bösartigen Gladiators"] = {
235129,
},
["Arsenal: Waffen des tyrannischen Gladiators"] = {
235134,
235135,
},
["Arsenal: Waffen des stolzen Gladiators"] = {
235137,
235141,
},
["Arsenal: Waffen des erbitterten Gladiators"] = {
235142,
235144,
},
["Archimondes wiedergeborener Hass"] = {
235169,
},
["Blutsog"] = {
264108,
},
["Sporeggium"] = {
235258,
},
["Streng riechender Trüffel"] = {
235260,
1232260,
},
["Pilzlebenshalm"] = {
235265,
},
["Raufrostkappe"] = {
235269,
},
["Gravitationsspirale"] = {
235273,
},
["Sack mit Heilsporen"] = {
235292,
},
["Amboss & Daube"] = {
235300,
},
["Geist der Finsterflamme"] = {
235524,
337541,
},
["Todesmarsch"] = {
235556,
},
["Schädelblumes Hämostase"] = {
235558,
},
["Schläger reiten"] = {
235570,
},
["Eisiges Herz"] = {
235592,
},
["Eisiger Kern der Gemahlin"] = {
235605,
},
["Schlüssel"] = {
235627,
},
["Gyrostabilisator MK II"] = {
235691,
},
["Mal des Meisters"] = {
235695,
235699,
235703,
},
["Mal der Vielseitigen"] = {
235696,
235700,
235704,
},
["Mal der Schnellen"] = {
235697,
235701,
235705,
},
["Mal der Tödlichen"] = {
235698,
235702,
235706,
},
["Rins Obdach"] = {
235719,
281301,
},
["Der Mantel des Alphas"] = {
235721,
},
["Segen des Konstrukteurs"] = {
235731,
},
["Schneidiger Schädelstrahler"] = {
235753,
},
["Derber Schädelstrahler"] = {
235754,
},
["Kettenschädelstrahler"] = {
235755,
},
["Schwerer Schädelstrahler"] = {
235756,
},
["Robuster Liebesschwindler"] = {
235759,
},
["Dunkelsporenmanarochen"] = {
235764,
},
["Reaves' aufladbare Batterie"] = {
235775,
},
["Gabe des Tierpflegers"] = {
235794,
},
["Pyrotexzündgewebe"] = {
235940,
},
["Velens Blick in die Zukunft"] = {
235966,
},
["Kil'jaedens brennender Wunsch"] = {
235991,
236062,
},
["Asche zu Staub"] = {
236106,
},
["Ernten und Säen"] = {
236114,
281494,
},
["Lehren der Raumzeit"] = {
236174,
281496,
},
["Ergebenheit des Erweckers"] = {
236199,
281495,
},
["Seelenfäule"] = {
440348,
},
["Mobile Yaksalberei"] = {
236284,
},
["Tylarr Gronnden"] = {
236285,
},
["Knochenschürze des Schlächters"] = {
236447,
},
["Eichenherz' Holzkopf"] = {
236478,
},
["Eine Erzählung von Odyn entdecken"] = {
236495,
},
["Eine Erzählung der Valarjar entdecken"] = {
236508,
},
["Zeks Exterminatus"] = {
236545,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
},
["Zurückschicken"] = {
292764,
},
["Welpling der Blutbrut"] = {
237250,
},
["Welpling der Frostbrut"] = {
237251,
},
["Welpling der Fäulnisbrut"] = {
237252,
},
["Dünenaasfresser"] = {
237286,
},
["Alabasterhyäne"] = {
237287,
},
["Zügel der Onyxkriegshyäne"] = {
237288,
},
["Ensemble: Seidenrüstung des rachgierigen Kämpfers"] = {
237402,
237404,
},
["Ensemble: Schuppenpanzerrüstung des rachgierigen Kämpfers"] = {
237405,
237406,
},
["Ensemble: Satinrüstung des rachgierigen Kämpfers"] = {
237407,
237408,
},
["Ensemble: Ringpanzerrüstung des rachgierigen Kämpfers"] = {
237409,
237410,
},
["Ensemble: Plattenrüstung des rachgierigen Kämpfers"] = {
237411,
237412,
},
["Ensemble: Lederrüstung des rachgierigen Kämpfers"] = {
237413,
237414,
},
["Ensemble: Eisenhautrüstung des rachgierigen Kämpfers"] = {
237415,
237416,
},
["Ensemble: Teufelsgewebte Rüstung des rachgierigen Kämpfers"] = {
237417,
237418,
},
["Ensemble: Schreckensplattenrüstung des rachgierigen Kämpfers"] = {
237419,
237420,
},
["Ensemble: Drachenlederrüstung des rachgierigen Kämpfers"] = {
237421,
237422,
},
["Ensemble: Kettenrüstung des rachgierigen Kämpfers"] = {
237423,
237424,
},
["Ensemble: Teufelsgewebte Rüstung des rachgierigen Gladiators"] = {
237425,
237426,
},
["Ensemble: Satinrüstung des rachgierigen Gladiators"] = {
237427,
237428,
},
["Ensemble: Seidenrüstung des rachgierigen Gladiators"] = {
237429,
237430,
},
["Ensemble: Lederrüstung des rachgierigen Gladiators"] = {
237431,
237432,
},
["Ensemble: Eisenhautrüstung des rachgierigen Gladiators"] = {
237433,
237434,
},
["Ensemble: Drachenlederrüstung des rachgierigen Gladiators"] = {
237435,
237436,
},
["Ensemble: Kettenrüstung des rachgierigen Gladiators"] = {
237437,
237438,
},
["Ensemble: Ringpanzerrüstung des rachgierigen Gladiators"] = {
237439,
237440,
},
["Ensemble: Schuppenpanzerrüstung des rachgierigen Gladiators"] = {
237441,
237442,
},
["Ensemble: Schreckensplattenrüstung des rachgierigen Gladiators"] = {
237443,
237444,
},
["Ensemble: Plattenrüstung des rachgierigen Gladiators"] = {
237445,
237446,
},
["Ensemble: Stoffrüstung des furchtlosen Kämpfers"] = {
237451,
237452,
},
["Ensemble: Plattenrüstung des furchtlosen Kämpfers"] = {
237455,
237456,
},
["Ensemble: Lederrüstung des furchtlosen Kämpfers"] = {
237457,
237458,
},
["Ensemble: Kettenrüstung des furchtlosen Kämpfers"] = {
237467,
237468,
},
["Ensemble: Teufelsgewebte Rüstung des furchtlosen Gladiators"] = {
237469,
237470,
},
["Ensemble: Satinrüstung des furchtlosen Gladiators"] = {
237471,
237472,
},
["Ensemble: Seidenrüstung des furchtlosen Gladiators"] = {
237473,
237474,
},
["Ensemble: Lederrüstung des furchtlosen Gladiators"] = {
237475,
237476,
},
["Ensemble: Eisenhautrüstung des furchtlosen Gladiators"] = {
237477,
237478,
},
["Ensemble: Drachenlederrüstung des furchtlosen Gladiators"] = {
237479,
237480,
},
["Ensemble: Kettenrüstung des furchtlosen Gladiators"] = {
237481,
237482,
},
["Ensemble: Ringpanzerrüstung des furchtlosen Gladiators"] = {
237483,
237484,
},
["Ensemble: Schuppenpanzerrüstung des furchtlosen Gladiators"] = {
237485,
237486,
},
["Ensemble: Schreckensplattenrüstung des furchtlosen Gladiators"] = {
237487,
237488,
},
["Ensemble: Plattenrüstung des furchtlosen Gladiators"] = {
237489,
237490,
},
["Ensemble: Teufelsgewebte Eliterüstung des furchtlosen Gladiators"] = {
237491,
237492,
},
["Ensemble: Elitesatinrüstung des furchtlosen Gladiators"] = {
237493,
237494,
},
["Ensemble: Eliteseidenrüstung des furchtlosen Gladiators"] = {
237495,
237496,
},
["Ensemble: Elitelederrüstung des furchtlosen Gladiators"] = {
237497,
237498,
},
["Ensemble: Eliteeisenhautrüstung des furchtlosen Gladiators"] = {
237499,
237500,
},
["Ensemble: Elitedrachenlederrüstung des furchtlosen Gladiators"] = {
237501,
237502,
},
["Ensemble: Elitekettenrüstung des furchtlosen Gladiators"] = {
237503,
237504,
},
["Ensemble: Eliteringpanzerrüstung des furchtlosen Gladiators"] = {
237505,
237506,
},
["Ensemble: Eliteschuppenpanzerrüstung des furchtlosen Gladiators"] = {
237507,
237508,
},
["Ensemble: Eliteschreckensplattenrüstung des furchtlosen Gladiators"] = {
237509,
237510,
},
["Ensemble: Eliteplattenrüstung des furchtlosen Gladiators"] = {
237511,
237512,
},
["Ensemble: Eliteteufelshautrüstung des furchtlosen Gladiators"] = {
237513,
237514,
},
["Ensemble: Teufelsgewebte Eliterüstung des rachgierigen Gladiators"] = {
237515,
237516,
},
["Ensemble: Elitesatinrüstung des rachgierigen Gladiators"] = {
237517,
237518,
},
["Ensemble: Eliteseidenrüstung des rachgierigen Gladiators"] = {
237519,
237520,
},
["Ensemble: Elitelederrüstung des rachgierigen Gladiators"] = {
237521,
237522,
},
["Ensemble: Eliteeisenhautrüstung des rachgierigen Gladiators"] = {
237523,
237524,
},
["Ensemble: Elitedrachenlederrüstung des rachgierigen Gladiators"] = {
237525,
237526,
},
["Ensemble: Elitekettenrüstung des rachgierigen Gladiators"] = {
237527,
237528,
},
["Ensemble: Eliteringpanzerrüstung des rachgierigen Gladiators"] = {
237529,
237530,
},
["Ensemble: Eliteschuppenpanzerrüstung des rachgierigen Gladiators"] = {
237531,
237532,
},
["Ensemble: Eliteschreckensplattenrüstung des rachgierigen Gladiators"] = {
237533,
237534,
},
["Ensemble: Eliteplattenrüstung des rachgierigen Gladiators"] = {
237535,
237536,
},
["Ensemble: Eliteteufelshautrüstung des rachgierigen Gladiators"] = {
237537,
237538,
},
["Ensemble: Teufelshautrüstung des rachgierigen Kämpfers"] = {
237539,
237540,
},
["Ensemble: Teufelshautrüstung des rachgierigen Gladiators"] = {
237541,
237542,
},
["Ensemble: Teufelshautrüstung des furchtlosen Gladiators"] = {
237545,
237546,
},
["Vantusrune: Der gefallene Avatar"] = {
237820,
},
["Vantusrune: Goroth"] = {
237821,
},
["Vantusrune: Die Schwestern des Mondes"] = {
237822,
},
["Vantusrune: Wachsame Maid"] = {
237823,
},
["Vantusrune: Harjatan"] = {
237824,
},
["Vantusrune: Kil'jaeden"] = {
237825,
},
["Vantusrune: Herrin Sassz'ine"] = {
237826,
},
["Vantusrune: Die trostlose Heerschar"] = {
237827,
},
["Vantusrune: Die dämonische Inquisition"] = {
237828,
},
["Tapferer Heiltrank"] = {
237875,
},
["Tapferer Rüstungstrank"] = {
237876,
},
["Herold des Todes"] = {
413750,
},
["Präzision des Scharfrichters"] = {
272866,
},
["Gegenstand erstellen"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238219,
238220,
238221,
238222,
238227,
238228,
238229,
238230,
238231,
238232,
238236,
238237,
238238,
238239,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238279,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238292,
238296,
238297,
238298,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
449788,
},
["Test Insignia"] = {
238308,
},
["Zänkisches Zornross des Netherfürsten"] = {
238452,
},
["Verfluchtes Zornross des Netherfürsten"] = {
238454,
},
["Schreckensstein"] = {
238498,
},
["Teufelsdornen"] = {
238524,
},
["Getriebe schmieren"] = {
238534,
},
["Vantusrune: Das Grabmal des Sargeras"] = {
238555,
238577,
238578,
238579,
},
["IAQ-Plündern"] = {
238640,
},
["Ensemble: Teufelsgewebte Rüstung des kataklysmischen Gladiators"] = {
238704,
},
["Ensemble: Satinrüstung des kataklysmischen Gladiators"] = {
238706,
},
["Ensemble: Seidenrüstung des kataklysmischen Gladiators"] = {
238708,
},
["Ensemble: Lederrüstung des kataklysmischen Gladiators"] = {
238710,
},
["Ensemble: Drachenlederrüstung des kataklysmischen Gladiators"] = {
238712,
},
["Ensemble: Kettenrüstung des kataklysmischen Gladiators"] = {
238714,
},
["Ensemble: Ringpanzerrüstung des kataklysmischen Gladiators"] = {
238716,
},
["Ensemble: Schuppenpanzerrüstung des kataklysmischen Gladiators"] = {
238718,
},
["Ensemble: Schreckensplattenrüstung des kataklysmischen Gladiators"] = {
238720,
},
["Ensemble: Plattenrüstung des kataklysmischen Gladiators"] = {
238722,
},
["Ensemble: Teufelsgewebte Eliterüstung des kataklysmischen Gladiators"] = {
238724,
},
["Ensemble: Elitesatinrüstung des kataklysmischen Gladiators"] = {
238726,
},
["Ensemble: Eliteseidenrüstung des kataklysmischen Gladiators"] = {
238728,
},
["Ensemble: Elitelederrüstung des kataklysmischen Gladiators"] = {
238730,
},
["Ensemble: Elitedrachenlederrüstung des kataklysmischen Gladiators"] = {
238732,
},
["Ensemble: Elitekettenrüstung des kataklysmischen Gladiators"] = {
238734,
},
["Ensemble: Eliteringpanzerrüstung des kataklysmischen Gladiators"] = {
238736,
},
["Ensemble: Eliteschuppenpanzerrüstung des kataklysmischen Gladiators"] = {
238738,
},
["Ensemble: Eliteschreckensplattenrüstung des kataklysmischen Gladiators"] = {
238740,
},
["Ensemble: Eliteplattenrüstung des kataklysmischen Gladiators"] = {
238742,
},
["Ensemble: Teufelsgewebte Rüstung des ruchlosen Gladiators"] = {
238744,
},
["Ensemble: Satinrüstung des ruchlosen Gladiators"] = {
238746,
},
["Ensemble: Seidenrüstung des ruchlosen Gladiators"] = {
238748,
},
["Ensemble: Lederrüstung des ruchlosen Gladiators"] = {
238750,
},
["Ensemble: Drachenlederrüstung des ruchlosen Gladiators"] = {
238752,
},
["Ensemble: Kettenrüstung des ruchlosen Gladiators"] = {
238754,
},
["Ensemble: Ringpanzerrüstung des ruchlosen Gladiators"] = {
238756,
},
["Ensemble: Schuppenpanzerrüstung des ruchlosen Gladiators"] = {
238758,
},
["Ensemble: Schreckensplattenrüstung des ruchlosen Gladiators"] = {
238760,
},
["Ensemble: Eliteplattenrüstung des ruchlosen Gladiators"] = {
238762,
},
["Ensemble: Teufelsgewebte Eliterüstung des ruchlosen Gladiators"] = {
238764,
},
["Ensemble: Elitesatinrüstung des ruchlosen Gladiators"] = {
238766,
},
["Ensemble: Eliteseidenrüstung des ruchlosen Gladiators"] = {
238768,
},
["Ensemble: Elitelederrüstung des ruchlosen Gladiators"] = {
238770,
},
["Ensemble: Elitedrachenlederrüstung des ruchlosen Gladiators"] = {
238772,
},
["Ensemble: Elitekettenrüstung des ruchlosen Gladiators"] = {
238774,
},
["Ensemble: Eliteringpanzerrüstung des ruchlosen Gladiators"] = {
238776,
},
["Ensemble: Eliteschuppenpanzerrüstung des ruchlosen Gladiators"] = {
238778,
},
["Ensemble: Eliteschreckensplattenrüstung des ruchlosen Gladiators"] = {
238780,
},
["Ensemble: Plattenrüstung des ruchlosen Gladiators"] = {
238782,
},
["Ensemble: Teufelsgewebte Rüstung des boshaften Gladiators"] = {
238784,
},
["Ensemble: Satinrüstung des boshaften Gladiators"] = {
238786,
},
["Ensemble: Seidenrüstung des boshaften Gladiators"] = {
238788,
},
["Ensemble: Lederrüstung des boshaften Gladiators"] = {
238790,
},
["Ensemble: Drachenlederrüstung des boshaften Gladiators"] = {
238792,
},
["Ensemble: Kettenrüstung des boshaften Gladiators"] = {
238794,
},
["Ensemble: Ringpanzerrüstung des boshaften Gladiators"] = {
238796,
},
["Ensemble: Schuppenpanzerrüstung des boshaften Gladiators"] = {
238798,
},
["Ensemble: Schreckensplattenrüstung des boshaften Gladiators"] = {
238800,
},
["Ensemble: Plattenrüstung des boshaften Gladiators"] = {
238802,
},
["Ensemble: Teufelsgewebte Rüstung des blutrünstigen Gladiators"] = {
238804,
},
["Ensemble: Satinrüstung des blutrünstigen Gladiators"] = {
238806,
},
["Ensemble: Seidenrüstung des blutrünstigen Gladiators"] = {
238808,
},
["Ensemble: Lederrüstung des blutrünstigen Gladiators"] = {
238810,
},
["Ensemble: Drachenlederrüstung des blutrünstigen Gladiators"] = {
238812,
},
["Ensemble: Kettenrüstung des blutrünstigen Gladiators"] = {
238814,
},
["Ensemble: Ringpanzerrüstung des blutrünstigen Gladiators"] = {
238816,
},
["Ensemble: Schuppenpanzerrüstung des blutrünstigen Gladiators"] = {
238818,
},
["Ensemble: Schreckensplattenrüstung des blutrünstigen Gladiators"] = {
238820,
},
["Ensemble: Plattenrüstung des blutrünstigen Gladiators"] = {
238822,
},
["Ensemble: Teufelsgewebte Rüstung des zornerfüllten Gladiators"] = {
238824,
},
["Ensemble: Satinrüstung des zornerfüllten Gladiators"] = {
238826,
},
["Ensemble: Seidenrüstung des zornerfüllten Gladiators"] = {
238828,
},
["Ensemble: Lederrüstung des zornerfüllten Gladiators"] = {
238830,
},
["Ensemble: Drachenlederrüstung des zornerfüllten Gladiators"] = {
238832,
},
["Ensemble: Kettenrüstung des zornerfüllten Gladiators"] = {
238834,
},
["Ensemble: Ringpanzerrüstung des zornerfüllten Gladiators"] = {
238836,
},
["Ensemble: Schuppenpanzerrüstung des zornerfüllten Gladiators"] = {
238838,
},
["Ensemble: Schreckensplattenrüstung des zornerfüllten Gladiators"] = {
238840,
},
["Ensemble: Plattenrüstung des zornerfüllten Gladiators"] = {
238842,
},
["Ensemble: Teufelsgewebte Rüstung des unerbittlichen Gladiators"] = {
238844,
},
["Ensemble: Satinrüstung des unerbittlichen Gladiators"] = {
238846,
},
["Ensemble: Seidenrüstung des unerbittlichen Gladiators"] = {
238848,
},
["Ensemble: Lederrüstung des unerbittlichen Gladiators"] = {
238850,
},
["Ensemble: Drachenlederrüstung des unerbittlichen Gladiators"] = {
238852,
},
["Ensemble: Kettenrüstung des unerbittlichen Gladiators"] = {
238854,
},
["Ensemble: Ringpanzerrüstung des unerbittlichen Gladiators"] = {
238856,
},
["Ensemble: Schuppenpanzerrüstung des unerbittlichen Gladiators"] = {
238858,
},
["Ensemble: Schreckensplattenrüstung des unerbittlichen Gladiators"] = {
238860,
},
["Ensemble: Plattenrüstung des unerbittlichen Gladiators"] = {
238862,
},
["Ensemble: Teufelsgewebte Rüstung des wütenden Gladiators"] = {
238864,
},
["Ensemble: Satinrüstung des wütenden Gladiators"] = {
238866,
},
["Ensemble: Seidenrüstung des wütenden Gladiators"] = {
238868,
},
["Ensemble: Lederrüstung des wütenden Gladiators"] = {
238870,
},
["Ensemble: Drachenlederrüstung des wütenden Gladiators"] = {
238872,
},
["Ensemble: Kettenrüstung des wütenden Gladiators"] = {
238874,
},
["Ensemble: Ringpanzerrüstung des wütenden Gladiators"] = {
238876,
},
["Ensemble: Schuppenpanzerrüstung des wütenden Gladiators"] = {
238878,
},
["Ensemble: Schreckensplattenrüstung des wütenden Gladiators"] = {
238880,
},
["Ensemble: Plattenrüstung des wütenden Gladiators"] = {
238882,
},
["Ensemble: Teufelsgewebte Rüstung des tödlichen Gladiators"] = {
238884,
},
["Ensemble: Satinrüstung des tödlichen Gladiators"] = {
238886,
},
["Ensemble: Seidenrüstung des tödlichen Gladiators"] = {
238888,
},
["Ensemble: Lederrüstung des tödlichen Gladiators"] = {
238890,
},
["Ensemble: Drachenlederrüstung des tödlichen Gladiators"] = {
238892,
},
["Ensemble: Kettenrüstung des tödlichen Gladiators"] = {
238894,
},
["Ensemble: Ringpanzerrüstung des tödlichen Gladiators"] = {
238896,
},
["Ensemble: Schuppenpanzerrüstung des tödlichen Gladiators"] = {
238898,
},
["Ensemble: Schreckensplattenrüstung des tödlichen Gladiators"] = {
238900,
},
["Ensemble: Plattenrüstung des tödlichen Gladiators"] = {
238902,
},
["Ensemble: Teufelsgewebte Rüstung des hasserfüllten Gladiators"] = {
238904,
},
["Ensemble: Satinrüstung des hasserfüllten Gladiators"] = {
238906,
},
["Ensemble: Seidenrüstung des hasserfüllten Gladiators"] = {
238908,
},
["Ensemble: Lederrüstung des hasserfüllten Gladiators"] = {
238910,
},
["Ensemble: Drachenlederrüstung des hasserfüllten Gladiators"] = {
238912,
},
["Ensemble: Kettenrüstung des hasserfüllten Gladiators"] = {
238914,
},
["Ensemble: Ringpanzerrüstung des hasserfüllten Gladiators"] = {
238916,
},
["Ensemble: Schuppenpanzerrüstung des hasserfüllten Gladiators"] = {
238918,
},
["Ensemble: Schreckensplattenrüstung des hasserfüllten Gladiators"] = {
238920,
},
["Ensemble: Plattenrüstung des hasserfüllten Gladiators"] = {
238922,
},
["Ensemble: Teufelsgewebte Rüstung des grausamen Gladiators"] = {
238924,
},
["Ensemble: Satinrüstung des grausamen Gladiators"] = {
238926,
},
["Ensemble: Seidenrüstung des grausamen Gladiators"] = {
238928,
},
["Ensemble: Lederrüstung des grausamen Gladiators"] = {
238930,
},
["Ensemble: Drachenlederrüstung des grausamen Gladiators"] = {
238932,
},
["Ensemble: Kettenrüstung des grausamen Gladiators"] = {
238934,
},
["Ensemble: Ringpanzerrüstung des grausamen Gladiators"] = {
238936,
},
["Ensemble: Schuppenpanzerrüstung des grausamen Gladiators"] = {
238938,
},
["Ensemble: Schreckensplattenrüstung des grausamen Gladiators"] = {
238940,
},
["Ensemble: Plattenrüstung des grausamen Gladiators"] = {
238942,
},
["Ensemble: Teufelsgewebte Rüstung des brutalen Gladiators"] = {
238944,
},
["Ensemble: Satinrüstung des brutalen Gladiators"] = {
238945,
},
["Ensemble: Seidenrüstung des brutalen Gladiators"] = {
238946,
},
["Ensemble: Lederrüstung des brutalen Gladiators"] = {
238947,
},
["Ensemble: Drachenlederrüstung des brutalen Gladiators"] = {
238948,
},
["Ensemble: Kettenrüstung des brutalen Gladiators"] = {
238949,
},
["Ensemble: Ringpanzerrüstung des brutalen Gladiators"] = {
238950,
},
["Ensemble: Schuppenpanzerrüstung des brutalen Gladiators"] = {
238951,
},
["Ensemble: Schreckensplattenrüstung des brutalen Gladiators"] = {
238952,
},
["Ensemble: Teufelsgewebte Rüstung des rachsüchtigen Gladiators"] = {
238954,
},
["Ensemble: Satinrüstung des rachsüchtigen Gladiators"] = {
238955,
},
["Ensemble: Seidenrüstung des rachsüchtigen Gladiators"] = {
238956,
},
["Ensemble: Lederrüstung des rachsüchtigen Gladiators"] = {
238957,
},
["Ensemble: Drachenlederrüstung des rachsüchtigen Gladiators"] = {
238958,
},
["Ensemble: Kettenrüstung des rachsüchtigen Gladiators"] = {
238959,
},
["Ensemble: Ringpanzerrüstung des rachsüchtigen Gladiators"] = {
238960,
},
["Ensemble: Schuppenpanzerrüstung des rachsüchtigen Gladiators"] = {
238961,
},
["Ensemble: Schreckensplattenrüstung des rachsüchtigen Gladiators"] = {
238962,
},
["Ensemble: Plattenrüstung des rachsüchtigen Gladiators"] = {
238963,
},
["Ensemble: Teufelsgewebte Rüstung des erbarmungslosen Gladiators"] = {
238964,
},
["Ensemble: Satinrüstung des erbarmungslosen Gladiators"] = {
238965,
},
["Ensemble: Seidenrüstung des erbarmungslosen Gladiators"] = {
238966,
},
["Ensemble: Lederrüstung des erbarmungslosen Gladiators"] = {
238967,
},
["Ensemble: Drachenlederrüstung des erbarmungslosen Gladiators"] = {
238968,
},
["Ensemble: Kettenrüstung des erbarmungslosen Gladiators"] = {
238969,
},
["Ensemble: Ringpanzerrüstung des erbarmungslosen Gladiators"] = {
238970,
},
["Ensemble: Schuppenpanzerrüstung des erbarmungslosen Gladiators"] = {
238971,
},
["Ensemble: Schreckensplattenrüstung des erbarmungslosen Gladiators"] = {
238972,
},
["Ensemble: Plattenrüstung des erbarmungslosen Gladiators"] = {
238973,
},
["Ensemble: Teufelsgewebte Rüstung des Gladiators"] = {
238974,
},
["Ensemble: Satinrüstung des Gladiators"] = {
238975,
},
["Ensemble: Seidenrüstung des Gladiators"] = {
238976,
},
["Ensemble: Lederrüstung des Gladiators"] = {
238977,
},
["Ensemble: Drachenlederrüstung des Gladiators"] = {
238978,
},
["Ensemble: Kettenrüstung des Gladiators"] = {
238979,
},
["Ensemble: Ringpanzerrüstung des Gladiators"] = {
238980,
},
["Ensemble: Schuppenpanzerrüstung des Gladiators"] = {
238981,
},
["Ensemble: Schreckensplattenrüstung des Gladiators"] = {
238982,
},
["Ensemble: Plattenrüstung des Gladiators"] = {
238983,
},
["Lichtgeschmiedete Kriegspanzerung"] = {
239013,
},
["Arsenal: Waffen des Gladiators"] = {
239038,
},
["Arsenal: Waffen des erbarmungslosen Gladiators"] = {
239039,
},
["Arsenal: Waffen des rachsüchtigen Gladiators"] = {
239040,
},
["Arsenal: Waffen des brutalen Gladiators"] = {
239041,
},
["Arsenal: Waffen des grausamen Gladiators"] = {
239043,
},
["Obsidiankrolusk"] = {
239049,
},
["Extrahieren"] = {
239181,
239183,
239195,
407051,
407054,
},
["Nähte auftrennen"] = {
239184,
239186,
},
["Färben"] = {
239185,
},
["Polieren"] = {
239188,
258630,
},
["Hammerschmiedekunst"] = {
239191,
239192,
239193,
},
["Fetten"] = {
239196,
},
["Neu vernähen"] = {
239197,
},
["Ewiges Refugium der Schildwache"] = {
241331,
},
["Träger der Weisheit"] = {
241332,
},
["Rethus unerschöpflicher Mut"] = {
241330,
},
["Visionswegweiser beschwören"] = {
239466,
},
["Euren Geist freilassen"] = {
239475,
},
["Vorbereitete Zutaten"] = {
239550,
},
["Im Trüben fischen"] = {
433650,
},
["Blaue Qirajikriegsdrohne"] = {
239766,
},
["Rote Qirajikriegsdrohne"] = {
239767,
},
["Zerfetzte Teufelsfledermausflügel"] = {
239826,
},
["Sprungstab der Ho-zen"] = {
239905,
},
["Insigne der Legionsrichter"] = {
240039,
1249740,
},
["Fetzie"] = {
240064,
},
["Sternengewebe und Schattenstoff herstellen"] = {
240094,
},
["Vorherrschaftsportal"] = {
240123,
},
["Wunden heilen"] = {
240165,
342600,
},
["Irrwischberührten Urbalg erschaffen"] = {
240220,
},
["Eule fangen"] = {
240257,
},
["Kugel der teuflischen Verführerin"] = {
240268,
},
["Grimoire des Schattensukkubus"] = {
240271,
240272,
},
["Gefangener Geist des Eulenvaters"] = {
240284,
},
["Großes Vorherrschaftsportal"] = {
240297,
},
["Than'otalion beschwören"] = {
240298,
},
["Feuersturmportal"] = {
240299,
},
["Großes Feuersturmportal"] = {
240300,
},
["Skulguloth beschwören"] = {
240301,
},
["Massakerportal"] = {
240302,
},
["Großes Massakerportal"] = {
240303,
},
["Truppenkommandant Xillious beschwören"] = {
240304,
},
["Kriegsbestienportal"] = {
240305,
},
["Großes Kriegsbestienportal"] = {
240306,
},
["An'thyna beschwören"] = {
240307,
},
["Ingenieursportal"] = {
240308,
},
["Großes Ingenieursportal"] = {
240309,
},
["Teufelsvernichter beschwören"] = {
240310,
},
["Qualportal"] = {
240311,
},
["Großes Qualportal"] = {
240312,
},
["Illisthyndria beschwören"] = {
240313,
},
["Hammer der vergessenen Helden erschaffen"] = {
240353,
},
["Erstklassige Wächterschuppen erschaffen"] = {
240386,
},
["Funkelnd"] = {
245987,
},
["Legendären Gegenstand identifizieren"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
},
["Stinkis Glücksbringer"] = {
240713,
},
["Brustschutz des Vorherbestimmten"] = {
240716,
},
["Handschuhe des Vorherbestimmten"] = {
240717,
},
["Helm des Vorherbestimmten"] = {
240718,
},
["Gamaschen des Vorherbestimmten"] = {
240719,
},
["Schulterstücke des Vorherbestimmten"] = {
240720,
},
["Umhang des Vorherbestimmten"] = {
240721,
},
["Ban-Fu, Welpe von Ban-Lu"] = {
240794,
},
["Verzauberter Schwimmer"] = {
240800,
},
["Dämonenbirne"] = {
240801,
},
["Schwimmendes Totem"] = {
240802,
},
["Aus Holz geschnitzter Helm"] = {
240803,
},
["Miniaturgondel"] = {
240804,
},
["Antlitz des Waldes"] = {
240806,
},
["~Flail Applicator~"] = {
240856,
240863,
},
["Dämonischer Wuchs"] = {
240924,
},
["Blutschlag"] = {
240936,
},
["Dichotomie der Nacht"] = {
241334,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["Auf nach Argus!"] = {
241454,
},
["Arsenal: Waffen des kataklysmischen Gladiators"] = {
241527,
},
["Arsenal: Waffen des tödlichen Gladiators"] = {
241528,
},
["Arsenal: Waffen des wütenden Gladiators"] = {
241529,
},
["Arsenal: Waffen des hasserfüllten Gladiators"] = {
241530,
},
["Arsenal: Waffen des unerbittlichen Gladiators"] = {
241531,
},
["Arsenal: Waffen des ruchlosen Gladiators"] = {
241532,
},
["Arsenal: Waffen des boshaften Gladiators"] = {
241533,
},
["Arsenal: Waffen des zornerfüllten Gladiators"] = {
241534,
},
["Uraltes Wissen aufnehmen"] = {
241567,
},
["Wasserstein"] = {
241710,
},
["Legionsinvasionssimulator benutzen"] = {
241968,
},
["Einäscherungsfackel"] = {
241992,
250353,
},
["Sohn des Skum"] = {
242047,
},
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
},
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Hybridenbande"] = {
242155,
},
["Höllenhaut"] = {
242207,
},
["Höllenasche"] = {
242215,
},
["Siegel der Vielseitigkeit"] = {
255074,
255097,
},
["Zobelschwarzer Ruinprescher"] = {
242305,
},
["Gewissenslast"] = {
242325,
},
["Ensemble: Eliteschreckensplattenrüstung des unbarmherzigen Gladiators"] = {
242408,
242409,
},
["Ensemble: Schreckensplattenrüstung des unbarmherzigen Gladiators"] = {
242410,
242411,
},
["Ensemble: Eliteteufelshautrüstung des unbarmherzigen Gladiators"] = {
242412,
242413,
},
["Ensemble: Teufelshautrüstung des unbarmherzigen Gladiators"] = {
242414,
242415,
},
["Ensemble: Elitedrachenlederrüstung des unbarmherzigen Gladiators"] = {
242416,
242417,
},
["Ensemble: Drachenlederrüstung des unbarmherzigen Gladiators"] = {
242418,
242419,
},
["Ensemble: Elitekettenrüstung des unbarmherzigen Gladiators"] = {
242420,
242421,
},
["Ensemble: Kettenrüstung des unbarmherzigen Gladiators"] = {
242422,
242423,
},
["Ensemble: Eliteseidenrüstung des unbarmherzigen Gladiators"] = {
242424,
242425,
},
["Ensemble: Seidenrüstung des unbarmherzigen Gladiators"] = {
242426,
242427,
},
["Ensemble: Eliteeisenhautrüstung des unbarmherzigen Gladiators"] = {
242428,
242429,
},
["Ensemble: Eisenhautrüstung des unbarmherzigen Gladiators"] = {
242430,
242431,
},
["Ensemble: Eliteschuppenpanzerrüstung des unbarmherzigen Gladiators"] = {
242432,
242433,
},
["Ensemble: Schuppenpanzerrüstung des unbarmherzigen Gladiators"] = {
242434,
242435,
},
["Ensemble: Elitesatinrüstung des unbarmherzigen Gladiators"] = {
242436,
242437,
},
["Ensemble: Satinrüstung des unbarmherzigen Gladiators"] = {
242438,
242439,
},
["Ensemble: Elitelederrüstung des unbarmherzigen Gladiators"] = {
242440,
242441,
},
["Ensemble: Lederrüstung des unbarmherzigen Gladiators"] = {
242442,
242443,
},
["Ensemble: Eliteringpanzerrüstung des unbarmherzigen Gladiators"] = {
242444,
242445,
},
["Ensemble: Ringpanzerrüstung des unbarmherzigen Gladiators"] = {
242446,
242447,
},
["Ensemble: Teufelsgewebte Eliterüstung des unbarmherzigen Gladiators"] = {
242448,
242449,
},
["Ensemble: Teufelsgewebte Rüstung des unbarmherzigen Gladiators"] = {
242450,
242451,
},
["Ensemble: Eliteplattenrüstung des unbarmherzigen Gladiators"] = {
242452,
242453,
},
["Ensemble: Plattenrüstung des unbarmherzigen Gladiators"] = {
242454,
242455,
},
["Umarmung des Ozeans"] = {
242459,
282788,
},
["Tierplätzchen"] = {
242473,
},
["Unablässiges Toxin"] = {
242497,
},
["Ensemble: Schreckensplattenrüstung des unbarmherzigen Kämpfers"] = {
242498,
242499,
},
["Ensemble: Teufelshautrüstung des unbarmherzigen Kämpfers"] = {
242500,
242501,
},
["Ensemble: Drachenlederrüstung des unbarmherzigen Kämpfers"] = {
242502,
242503,
},
["Ensemble: Kettenrüstung des unbarmherzigen Kämpfers"] = {
242504,
242505,
},
["Ensemble: Seidenrüstung des unbarmherzigen Kämpfers"] = {
242506,
242507,
},
["Ensemble: Eisenhautrüstung des unbarmherzigen Kämpfers"] = {
242508,
242509,
},
["Ensemble: Schuppenpanzerrüstung des unbarmherzigen Kämpfers"] = {
242510,
242511,
},
["Ensemble: Satinrüstung des unbarmherzigen Kämpfers"] = {
242512,
242513,
},
["Ensemble: Lederrüstung des unbarmherzigen Kämpfers"] = {
242514,
242515,
},
["Ensemble: Ringpanzerrüstung des unbarmherzigen Kämpfers"] = {
242516,
242517,
},
["Ensemble: Teufelsgewebte Rüstung des unbarmherzigen Kämpfers"] = {
242518,
242519,
},
["Ensemble: Plattenrüstung des unbarmherzigen Kämpfers"] = {
242520,
242521,
},
["Schrecken aus der Tiefe"] = {
242524,
1234398,
1234399,
1234400,
1234401,
},
["Welpen retten"] = {
242727,
},
["Endloser Hunger"] = {
242536,
287662,
},
["Leerenschmelzen"] = {
242538,
},
["Kelch des Mondlichts"] = {
242541,
},
["Teufelsfokus"] = {
242551,
},
["Umbralglevensturm"] = {
242553,
242561,
364271,
},
["Teilweiser Weltenwechsel"] = {
242569,
},
["Spektraleule"] = {
242570,
},
["Netherformation"] = {
242598,
242627,
},
["Großes Insigne der Legionsrichter"] = {
242603,
},
["Dämonische Kraft"] = {
242611,
},
["Anmut der Schöpfer"] = {
242616,
},
["Läuternde Matrix"] = {
242619,
},
["Leitende Hand"] = {
242622,
248747,
},
["Verschlagenheit des Betrügers"] = {
242628,
242629,
},
["Stärke des Willens"] = {
242640,
},
["Manifestation bannen"] = {
242689,
},
["Illusion: Dämonische Tyrannei"] = {
242806,
},
["Hochbergurhorn"] = {
242874,
},
["Wilder Traumläufer"] = {
242875,
},
["Wolkenschwingenhippogryph"] = {
242881,
},
["Sturmschwinge der Valarjar"] = {
242882,
},
["Boshafter Kriegsfuchs"] = {
242896,
242897,
},
["Deviatsporen"] = {
242916,
},
["Verkleidet"] = {
294043,
306920,
397488,
},
["Magische Untertasse"] = {
242975,
},
["Gedankenwurm des Rätselmeisters"] = {
243025,
},
["Salzgehärteter Panzer"] = {
243055,
},
["Relikt herstellen"] = {
243074,
},
["Verwaiste Teufelsfledermaus"] = {
243136,
},
["Wächterinnenverkleidung"] = {
243139,
},
["Sturmdrache des dämonischen Gladiators"] = {
243201,
},
["Halbmondstein"] = {
243208,
},
["Gestohlener Feger"] = {
243209,
},
["Elixier des unerreichten Dämonentötens"] = {
243227,
},
["Teufelsmeteorit"] = {
243232,
},
["Banner der Legionsrichter"] = {
243240,
},
["Merkwürdiger Dimensionssplitter"] = {
243246,
},
["Fass mit Augenklappen beschwören"] = {
243248,
},
["Verdammnisstein"] = {
243265,
},
["Der 13. Geburtstag von WoW"] = {
243305,
},
["Kostüm: Trogg"] = {
243317,
},
["Kostüm: Stacheleber"] = {
243319,
},
["Kostüm: Ruhiger mechanischer Yeti"] = {
243321,
},
["Waffe schärfen"] = {
322749,
322762,
},
["Marke werfen"] = {
243325,
},
["Kriegsansporn"] = {
243327,
},
["Portal: Gefechtsstand"] = {
243338,
},
["Arsenal: Ausrüstung der Schwarzen Klinge"] = {
243366,
},
["Arsenal: Ausrüstung der Silbernen Hand"] = {
243367,
},
["Test Spell 1"] = {
243394,
},
["Terrorhornjungtier beschwören"] = {
274348,
},
["Zwielix"] = {
243499,
},
["Leuchtender Sternensucher"] = {
243512,
},
["Steinchen"] = {
243631,
},
["Gefesselter Ur'zul"] = {
243651,
},
["Übles Scheusal"] = {
243652,
},
["Engel"] = {
243677,
},
["Mondkin verstehen"] = {
243697,
},
["Arsenal: Kriegsgleven von Azzinoth"] = {
243721,
},
["Springender Venensucher"] = {
243795,
},
["Schreckenszeckenlarve"] = {
243902,
},
["REUSE ME"] = {
307198,
},
["Niederträchtige Verderbnis"] = {
243941,
},
["Foliant des zerrinnenden Verstands"] = {
243952,
250998,
},
["Ein mächtiger Pirat"] = {
243955,
},
["Medaillon des lodernden Zorns"] = {
243988,
},
["Verwüster des Lichthimmels"] = {
243994,
},
["Calming Wave Override"] = {
243997,
},
["Grüne Tanzstäbe"] = {
244014,
246229,
},
["Violette Tanzstäbe"] = {
244015,
246228,
},
["Leitender Stein des Propheten"] = {
244018,
},
["Smaragdgrüner Schattenfang"] = {
244034,
},
["Ausrüstung erschaffen"] = {
244052,
285433,
},
["Wahnsinn des Verräters"] = {
244066,
},
["Tyrandes Andenken"] = {
244134,
},
["Fallschirmjäger"] = {
244174,
},
["Mondkinküken füttern"] = {
244188,
},
["Ensemble: Eliteschreckensplattenrüstung des stürmischen Gladiators"] = {
244210,
244211,
},
["Ensemble: Schreckensplattenrüstung des stürmischen Kämpfers"] = {
244212,
244213,
},
["Ensemble: Schreckensplattenrüstung des stürmischen Gladiators"] = {
244214,
244215,
},
["Ensemble: Eliteteufelshautrüstung des stürmischen Gladiators"] = {
244216,
244217,
},
["Ensemble: Teufelshautrüstung des stürmischen Kämpfers"] = {
244218,
244219,
},
["Ensemble: Teufelshautrüstung des stürmischen Gladiators"] = {
244220,
244221,
},
["Ensemble: Elitedrachenlederrüstung des stürmischen Gladiators"] = {
244222,
244223,
},
["Ensemble: Drachenlederrüstung des stürmischen Kämpfers"] = {
244224,
244225,
},
["Ensemble: Drachenlederrüstung des stürmischen Gladiators"] = {
244226,
244227,
},
["Ensemble: Elitekettenrüstung des stürmischen Gladiators"] = {
244228,
244229,
},
["Ensemble: Kettenrüstung des stürmischen Kämpfers"] = {
244230,
244231,
},
["Ensemble: Kettenrüstung des stürmischen Gladiators"] = {
244232,
244233,
},
["Ensemble: Eliteseidenrüstung des stürmischen Gladiators"] = {
244234,
244235,
},
["Ensemble: Seidenrüstung des stürmischen Kämpfers"] = {
244236,
244237,
},
["Ensemble: Seidenrüstung des stürmischen Gladiators"] = {
244238,
244239,
},
["Ensemble: Eliteeisenhautrüstung des stürmischen Gladiators"] = {
244240,
244241,
},
["Ensemble: Eisenhautrüstung des stürmischen Kämpfers"] = {
244242,
244243,
},
["Ensemble: Eisenhautrüstung des stürmischen Gladiators"] = {
244244,
244245,
},
["Ensemble: Eliteschuppenpanzerrüstung des stürmischen Gladiators"] = {
244246,
244247,
},
["Ensemble: Schuppenpanzerrüstung des stürmischen Kämpfers"] = {
244248,
244249,
},
["Ensemble: Schuppenpanzerrüstung des stürmischen Gladiators"] = {
244250,
244251,
},
["Ensemble: Elitesatinrüstung des stürmischen Gladiators"] = {
244252,
244253,
},
["Ensemble: Satinrüstung des stürmischen Kämpfers"] = {
244254,
244255,
},
["Ensemble: Satinrüstung des stürmischen Gladiators"] = {
244256,
244257,
},
["Ensemble: Lederrüstung des stürmischen Kämpfers"] = {
244258,
244259,
},
["Ensemble: Elitelederrüstung des stürmischen Gladiators"] = {
244260,
244261,
},
["Ensemble: Lederrüstung des stürmischen Gladiators"] = {
244262,
244263,
},
["Ensemble: Eliteringpanzerrüstung des stürmischen Gladiators"] = {
244264,
244265,
},
["Ensemble: Ringpanzerrüstung des stürmischen Kämpfers"] = {
244266,
244267,
},
["Ensemble: Ringpanzerrüstung des stürmischen Gladiators"] = {
244268,
244269,
},
["Ensemble: Teufelsgewebte Eliterüstung des stürmischen Gladiators"] = {
244270,
244271,
},
["Ensemble: Teufelsgewebte Rüstung des stürmischen Kämpfers"] = {
244272,
244273,
},
["Ensemble: Teufelsgewebte Rüstung des stürmischen Gladiators"] = {
244274,
244275,
},
["Ensemble: Plattenrüstung des stürmischen Kämpfers"] = {
244276,
244279,
},
["Ensemble: Eliteplattenrüstung des stürmischen Gladiators"] = {
244277,
244278,
},
["Ensemble: Plattenrüstung des stürmischen Gladiators"] = {
244280,
244281,
},
["Unverwüstlich"] = {
244292,
},
["Ordensressourcen gewähren (4000)"] = {
244301,
},
["Spielzeug werfen"] = {
296983,
356487,
},
["Taschenkanone"] = {
244345,
},
["Segen von Karabor"] = {
244381,
},
["Umbralverschiebung"] = {
1290152,
},
["Dreispitz"] = {
244440,
},
["Feindschnitter 50"] = {
244466,
},
["Mondgeküsstes Gegengift"] = {
244493,
244495,
244496,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Balsam auftragen"] = {
244636,
},
["Spektrale Pterrorschwinge"] = {
244712,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Lodernde Fackel"] = {
244846,
},
["Glitschige Schale"] = {
245012,
},
["Seele der Schattenklinge"] = {
245011,
247509,
},
["Vernichtendes Feuer"] = {
353513,
},
["Portal: Der Schwarze Tempel"] = {
245173,
},
["Q: 47248 Battered"] = {
245214,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Seelengebunden - Gee'dae"] = {
245233,
},
["Teekränzchen"] = {
268504,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Wachsende Verzweiflung"] = {
336182,
},
["Glühwürmchen sammeln"] = {
246096,
},
["Angriff!"] = {
1259633,
},
["Schiffssignal"] = {
245437,
},
["Geistermaske"] = {
245469,
},
["Seelenkristall schmieden"] = {
245537,
},
["Münzen der Luft"] = {
245616,
},
["Ensemble: Managetränktes Ornat"] = {
245680,
},
["Ensemble: Gewand des Obsidianpirschers"] = {
245683,
},
["Ensemble: Der'izurüstung"] = {
245684,
},
["Ensemble: Rechtschaffene Kampfplatte"] = {
245685,
},
["Modisch!"] = {
245686,
},
["Himmelsjäger von Sturmwind"] = {
245723,
},
["Abfangjäger von Orgrimmar"] = {
245725,
},
["Modenotfall"] = {
245730,
},
["Nomis Snacks"] = {
245760,
},
["Schriftrolle des Leerrufers"] = {
245805,
},
["Alptraumfänger"] = {
245863,
245865,
},
["Illusion bannen"] = {
351205,
},
["Gründlich polieren"] = {
245988,
},
["Teufelsschieferanker"] = {
246098,
247700,
},
["Goldhauervisionen"] = {
263442,
},
["Resonierende Todestöne"] = {
246193,
},
["Echo des Auftritts"] = {
246216,
},
["Edelkostüm: Xavius"] = {
246237,
},
["Pferderumpfkostüm"] = {
246241,
},
["Pferdekopfkostüm"] = {
246242,
},
["Grog schwenken"] = {
246282,
},
["Hearthbox"] = {
246289,
246351,
},
["Immerwährende Tanzstäbe"] = {
246327,
},
["Seite aus Rakeras Notizbuch"] = {
246378,
},
["Spielzeugwaffenset"] = {
246407,
246413,
},
["Teufelsherzband"] = {
248011,
},
["Das perfekte Geschenk"] = {
246422,
},
["Drumstick werfen"] = {
246438,
},
["Schreckensreflexion beschwören"] = {
246461,
},
["Schreckensreflexionen"] = {
246466,
},
["Musik"] = {
246479,
246750,
246767,
},
["Experimentelles Alchemiereagenz"] = {
246551,
},
["Blitzabsorptionskapsel"] = {
246554,
},
["Militärsprengstoff"] = {
246556,
},
["Urteil des Lichts"] = {
247427,
},
["Etwas Starkes"] = {
246710,
},
["Coras Raketenrucksack"] = {
246716,
},
["Ruf bei Chromie"] = {
246819,
246827,
246828,
},
["Reißzähne der Bronzenen"] = {
246830,
},
["Schuppenhaut der Bronzenen"] = {
246831,
},
["Schwingen der Bronzenen"] = {
246832,
},
["Gunst der Bronzenen"] = {
246835,
},
["Verflucht"] = {
341767,
},
["Glyphe 'Schwebende Splitter'"] = {
246984,
},
["Glyphe 'Funkensplitter'"] = {
246982,
},
["Funkensplitter"] = {
246981,
},
["Schwebende Splitter"] = {
246983,
},
["Glyphe 'Teufelsberührte Splitter'"] = {
246999,
},
["Teufelsberührte Splitter"] = {
246998,
},
["Schwefelleitfeuer"] = {
247063,
},
["Listiges Murmeltier"] = {
247123,
},
["Schlüssel erhalten"] = {
247151,
},
["Leitfeuer erhalten"] = {
247152,
},
["Mondstein erhalten"] = {
247153,
},
["Dokumente erhalten"] = {
247154,
},
["Maske: Kieferloser Seuchenrocker"] = {
247219,
},
["Maske: Seuchenrockerirokese"] = {
247220,
},
["Maske: Seuchenrockerromero"] = {
247221,
},
["Maske: Elektrobienenstock des Seuchenrockers"] = {
247222,
},
["Maske: Düsteres Grinsen des Seuchenrockers"] = {
247223,
},
["Maske: Bittere Wunden des Seuchenrockers"] = {
247224,
},
["Maske: Devlynn Styx"] = {
247225,
},
["Druckpunkt"] = {
278577,
},
["Wird geöffnet..."] = {
382212,
},
["Luzider Alptraum"] = {
247402,
},
["Dunkelmond-Minizeppelin"] = {
247448,
},
["Bergbauaffe"] = {
247452,
},
["Grubenratte"] = {
247474,
},
["Seele des Erzdruiden"] = {
247503,
247505,
247506,
247507,
247508,
},
["Seele des Todesgebieters"] = {
247518,
247523,
247524,
247525,
},
["Seele des Rächers"] = {
247520,
247521,
247786,
},
["Seele des Meisterjägers"] = {
247529,
247530,
247531,
247533,
},
["Seele des Erzmagiers"] = {
247553,
247554,
247555,
247556,
},
["Seele des Großmeisters"] = {
247558,
247559,
247560,
247561,
},
["Seele des Hochlords"] = {
247566,
247578,
247579,
247580,
},
["Seele des Hohepriesters"] = {
247591,
247593,
247594,
247595,
},
["Seele des Scharfsehers"] = {
247598,
247600,
247601,
247602,
},
["Seele des Netherfürsten"] = {
247603,
247605,
247607,
247608,
},
["Seele des Schlachtenfürsten"] = {
247610,
247611,
247612,
247618,
},
["Vantusrune: Antorus, der Brennende Thron"] = {
247614,
247615,
247616,
247617,
},
["Lichtblutelixier"] = {
247619,
247620,
247622,
247625,
},
["Ensemble: Edelgarderobe des Chronosehers"] = {
247627,
},
["Ensemble: Rissvernarbte Gewänder"] = {
247628,
},
["Ensemble: Kettenrüstung des Epochenwächters"] = {
247629,
},
["Ensemble: Plattenrüstung des Zeitwächters"] = {
247630,
},
["Aschenwindverkleidung"] = {
247642,
247648,
},
["Tränen der Naaru"] = {
247686,
247688,
247690,
247691,
},
["Astraler Alchemistenstein"] = {
247694,
247695,
247696,
},
["Transmutieren: Ursargerit"] = {
247701,
},
["Empyriumbrustplatte"] = {
247710,
247713,
247714,
},
["Gravitationsverringerungspantoffeln"] = {
247717,
247732,
},
["Wurmlochgenerator: Argus"] = {
247744,
},
["Empyriumkrone des Kosmos"] = {
247751,
247754,
247755,
},
["Empyriumkrone der Tiefen"] = {
247756,
247757,
247758,
},
["Massensondierung von Empyrium"] = {
247761,
},
["Empyriumkrone der Elemente"] = {
247762,
247763,
247764,
},
["Empyriumkrone der Titanen"] = {
247765,
247766,
247767,
},
["Tödlicher Tiefenchemirin"] = {
247771,
},
["Spiegelnder Luxosphän"] = {
247772,
},
["Meisterlicher Argulit"] = {
247773,
},
["Vielseitiger Labradorit"] = {
247774,
},
["Infernalische Schulterschützer"] = {
247800,
247801,
247802,
},
["Infernalische Schiftung"] = {
247803,
247804,
247805,
},
["Lichtgewirkte Bundhosen"] = {
247807,
247808,
247809,
},
["Massenmahlung - Astralwinden"] = {
247861,
},
["Kochrezept zusammensetzen"] = {
247875,
},
["Krabbenfalle"] = {
247876,
},
["Managetarnter Halsreif"] = {
248012,
},
["Protzige Manakette"] = {
248013,
},
["Manageschmiedete Sorgenkette"] = {
248014,
},
["Eleganter Manazopf"] = {
248015,
},
["Medaillon der magischen Erinnerungen"] = {
248016,
},
["Filigranes Chronometer"] = {
248017,
},
["Managrafische Karte"] = {
248018,
},
["Bronzenen Protowelpen beschwören"] = {
248025,
},
["Schwelendes Herz"] = {
248029,
},
["Karma des Chamäleons"] = {
248034,
},
["Pforte ins Nirgendwo"] = {
248035,
},
["Flammen der Tiefe"] = {
248036,
},
["Innerer Lichtschein"] = {
248037,
},
["Sturmbräus letzter Atemzug"] = {
248044,
},
["Verderbnis des Seelenschinders"] = {
248066,
},
["Chaostheorie"] = {
248072,
337551,
},
["Umarmung des Vergessens"] = {
248074,
},
["Kopfputz des Ungetüms"] = {
248081,
},
["Die Parselzunge"] = {
248084,
},
["Schnelligkeit der Windläufer"] = {
248087,
281297,
},
["Umhang des unsichtbaren Raubtiers"] = {
248089,
},
["'Arkanbeschuss' löst 'Arkane Kugel' aus"] = {
248098,
},
["Gebändigter Höllenbestienkern"] = {
248099,
},
["Zerschmetterte Fragmente von Sindragosa"] = {
248100,
},
["Der Wind weht"] = {
248101,
281452,
},
["Säulen des innersten Lichts"] = {
248102,
281291,
},
["Bann des scharlachroten Inquisitors"] = {
248103,
},
["Die leere Krone"] = {
248106,
281492,
},
["Der Fluch der Ruhelosigkeit"] = {
248107,
281493,
},
["Der erste Tote"] = {
248110,
},
["Der Meister der Ernte"] = {
248113,
},
["Ararats Blutspiegel"] = {
248117,
},
["Das Auge des großen Sturms"] = {
248118,
},
["Berserker der Valarjar"] = {
248120,
},
["Gratpirscher beschwören"] = {
248136,
},
["Strahlendes Mondlicht"] = {
248163,
},
["Magmagewalt"] = {
248168,
470647,
},
["Schwelende Klaue"] = {
248171,
},
["Drachenfangschlächter"] = {
248173,
},
["Schriftrolle des Infernos"] = {
248193,
},
["Steintöter"] = {
248198,
},
["Dämonenschneide"] = {
248199,
},
["Nagelring"] = {
248200,
470627,
},
["Waffen des Hundemeisters"] = {
248218,
470629,
},
["Herz der Leere"] = {
248296,
},
["Sprungplattform"] = {
361937,
},
["Nie alternden Bronzedrachen beschwören"] = {
248240,
},
["Feuerspucker"] = {
248256,
},
["Blutfaust"] = {
248257,
470637,
},
["Barkeepers Pulle"] = {
248260,
470631,
},
["Häscher der Schädelesse"] = {
248262,
},
["Keris von Zul'Serak"] = {
248264,
},
["Die grausame Hand von Timmy"] = {
248265,
},
["Fäuste der Verdammten"] = {
248266,
},
["Gespenstersense"] = {
248267,
},
["Klinge des Elenden"] = {
248269,
},
["Lichtgeschmiedete Kriegspanzerung beschwören"] = {
250436,
},
["Galganns Feuerhammer"] = {
248274,
},
["Giftspucker"] = {
248276,
},
["Hakenklaue"] = {
248277,
},
["Die Alabasterlady"] = {
248295,
},
["Talisman des Propheten"] = {
248345,
252295,
},
["Gegenstandsstufe festlegen"] = {
248384,
248385,
248386,
248387,
254483,
},
["Festtagsfeuerwerk"] = {
308211,
},
["Schriftrolle der Illusion"] = {
248495,
},
["Gestalt des Gral"] = {
248527,
},
["Zur Vindikaar teleportieren"] = {
418549,
},
["Lied des Meeres"] = {
289971,
1249457,
},
["Schleier der arkanen Echos"] = {
248779,
},
["Ruf zum Licht"] = {
248851,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Ermächtigungstrank"] = {
248921,
},
["Enstraas Gerböl"] = {
248914,
},
["Argustrupp - Teufelszerschlagene rekrutieren"] = {
248970,
},
["Argustrupp - Leerenzerschlagenen rekrutieren"] = {
248972,
},
["Argustrupp - Armee des Lichts rekrutieren"] = {
248974,
},
["Schwaches Bannen"] = {
249115,
},
["Die Mikronax"] = {
249870,
},
["Gegenzaubertalisman"] = {
250023,
},
["Arsenal: Lichtgeschmiedete Waffen"] = {
250032,
},
["Kanonenkugelläufer"] = {
250091,
},
["Buch der Toten"] = {
250092,
},
["Krag'was Berührung"] = {
250127,
},
["Azeritgranate"] = {
282553,
282894,
383675,
},
["Machtverschiebung"] = {
440344,
},
["Schriftrolle der Illusion: Strolch"] = {
250337,
},
["7.3 Follower Equipment - Argus - Felbroken - More Than 16"] = {
250401,
},
["7.3 Follower Equipment - Argus - Felbroken - All Missions"] = {
250402,
},
["7.3 Follower Equipment - Argus - Felbroken - Hazards"] = {
250403,
},
["7.3 Follower Equipment - Argus - Voidscarred - Less Than 16"] = {
250405,
},
["7.3 Follower Equipment - Argus - Voidscarred - Mission Duration"] = {
250406,
},
["7.3 Follower Equipment - Argus - Voidscarred - Spells"] = {
250407,
},
["7.3 Follower Equipment - Argus - Lightforged - Less Than 16"] = {
250408,
},
["7.3 Follower Equipment - Argus - Lightforged - More Than 16"] = {
250409,
},
["7.3 Follower Equipment - Argus - Lightforged - All Missions"] = {
250410,
},
["7.3 Follower Equipment - Argus - Lightforged - Mission Duration"] = {
250413,
},
["7.3 Follower Equipment - Argus - Lightforged - Minions"] = {
250414,
},
["7.3 Follower Equipment - Argus - Legendary - Success/Duration"] = {
250415,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Minion"] = {
250416,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Spell"] = {
250417,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Minion"] = {
250418,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Hazard"] = {
250419,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Spell"] = {
250420,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Hazard"] = {
250421,
},
["Lichtgeschmiedeten beschwören"] = {
250531,
},
["Salbe des Häuptlings"] = {
250647,
},
["Belebte Sphäre"] = {
255732,
},
["Geographie aufnehmen"] = {
250734,
},
["Blutgesättigter Krogg"] = {
250735,
},
["Grabblütensalbe auftragen"] = {
250736,
},
["Schröpfende Leere"] = {
250765,
250896,
},
["L'uras Flüstern"] = {
250768,
},
["Matrixsignalverbindung benutzen"] = {
250779,
},
["Heiltrank der Küste"] = {
250870,
252384,
},
["Manatrank der Küste"] = {
250871,
252387,
},
["Verjüngungstrank der Küste"] = {
250872,
252390,
},
["Trank der Leichtfüßigkeit"] = {
250878,
252396,
},
["Ruf des Leerenpirschers"] = {
250908,
250966,
},
["Trank der Verhüllung"] = {
250956,
252402,
},
["Antorischer Umhang"] = {
251104,
},
["Antorische Brustplatte"] = {
251105,
},
["Antorische Schultern"] = {
251107,
},
["Antorischer Helm"] = {
251108,
},
["Antorische Gamaschen"] = {
251109,
},
["Antorische Stulpen"] = {
251110,
},
["Meeresnebeltrank"] = {
251143,
252399,
},
["Geisterhai"] = {
251191,
},
["Fischerboottotem"] = {
251211,
},
["Stahlhauttrank"] = {
251231,
252336,
},
["Festmahl der Fische"] = {
251254,
251258,
},
["Alpakafütterungspfeife"] = {
251267,
},
["Sezahjins zuverlässiger Geierbogen"] = {
251288,
},
["Corbyn beschwören"] = {
251291,
},
["Tiefenlichtsmaragd"] = {
251315,
},
["Trank der Bluteruption"] = {
251316,
252343,
},
["Stab des frostigen Höhlenbewohners"] = {
253085,
},
["Ensemble: Polierte Rüstung des Triumvirats"] = {
251449,
},
["Ensemble: Lichtgewebtes Ornat des Triumvirats"] = {
251451,
},
["Ensemble: Sterlingkettenpanzer des Triumvirats"] = {
251453,
},
["Ensemble: Ehrwürdige Kampfplatte des Triumvirats"] = {
251454,
},
["Üble Galle"] = {
281720,
},
["Lebenskraft absorbieren"] = {
268180,
},
["Sur'jans Greifhaken"] = {
251559,
},
["Rechtschaffene Stärkung"] = {
441092,
441093,
},
["Totem verbrennen"] = {
251584,
},
["Schatteninfusion"] = {
251587,
},
["Astralheiltrank"] = {
251645,
251646,
251651,
251658,
},
["Lotis Totem"] = {
251685,
},
["Insigne der Großen Armee"] = {
251977,
},
["Bluttrolltarnung"] = {
251811,
},
["Fläschchen der Ströme"] = {
251836,
252350,
},
["Fläschchen der unendlichen Tiefe"] = {
251837,
252353,
},
["Fläschchen des weiten Horizonts"] = {
251838,
252356,
},
["Fläschchen des Tiefensogs"] = {
251839,
252359,
},
["Instabile Portale"] = {
251925,
},
["Nova der Eiseskälte"] = {
251940,
},
["Bollwerk der Flamme"] = {
251946,
255587,
},
["Hammergeschmiedet"] = {
251949,
251952,
},
["Auge der Hunde"] = {
251963,
255768,
255769,
},
["Azeritkanonenkugel tragen"] = {
251982,
},
["Hunde wechseln"] = {
252075,
255770,
255771,
},
["Läuterndes Feuer"] = {
252066,
},
["Quintett herstellen"] = {
252089,
},
["Chaoszerschmettern"] = {
252106,
},
["Bluttrolltarnung erschaffen"] = {
252296,
},
["Trank der Erfrischung"] = {
252340,
252753,
},
["Trank des drohenden Todes"] = {
252346,
269853,
},
["Endlose Tinktur des erneuerten Kampfgeists"] = {
252363,
265477,
},
["Alchemistenstein der Sirene"] = {
252370,
},
["Endlose Tinktur der bruchstückhaften Macht"] = {
252378,
},
["Wallender Alchemistenstein"] = {
252381,
},
["Demitris Destillat der Täuschung"] = {
252393,
},
["Feldflasche füllen"] = {
252541,
276940,
},
["Skeletthaufen verbrennen"] = {
252718,
},
["Sumbers Totem"] = {
252754,
},
["Voodoo schwächen"] = {
252804,
},
["Strahlender Fokus"] = {
454558,
463108,
},
["Amethystfarbener Ruinprescher"] = {
253004,
},
["Beryllfarbener Ruinprescher"] = {
253005,
},
["Rotgelber Ruinprescher"] = {
253006,
},
["Himmelblauer Ruinprescher"] = {
253007,
},
["Umbrabrauner Ruinprescher"] = {
253008,
},
["Schrein entweihen"] = {
253029,
},
["Relikt erschaffen"] = {
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Wahnsinniger Chaosläufer"] = {
253058,
},
["Antorischer Schattenhund"] = {
253087,
},
["Antorischer Aschenhund"] = {
253088,
},
["Farbenprächtiger Manarochen"] = {
253106,
},
["Glimmernder Manarochen"] = {
253107,
},
["Teufelsschimmermanarochen"] = {
253108,
},
["Schillernder Manarochen"] = {
253109,
},
["Monelitgehärtete Hufplatten"] = {
267558,
286016,
},
["Monelitgehärtete Steigbügel"] = {
267560,
},
["Sturmstahlschild"] = {
253118,
},
["Verstärkte Gürtung"] = {
253119,
332618,
},
["Zauberklinge des ehrenhaften Kämpfers"] = {
253144,
253149,
},
["Khaz'gorischer Schmiedehammer"] = {
253145,
},
["Präzisionsgesinnungswandler"] = {
253152,
},
["Sturmstahldolch"] = {
253158,
},
["Sturmstahlspeer"] = {
253161,
},
["Machtgetränkte Sturmstahlbeinschützer"] = {
253187,
},
["Verzierte Sturmstahlbeinschützer"] = {
253188,
},
["Machtgetränkte Sturmstahlgürtung"] = {
253191,
},
["Verzierte Sturmstahlgürtung"] = {
253192,
},
["Gnomische Telebombe"] = {
253200,
},
["~Khaz'gorischer Hammer - Reparieren"] = {
253201,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
},
["Prototyp eines Personaldezimierers"] = {
253242,
},
["Legionsbombardierung"] = {
255724,
256325,
},
["Zurückstrahlende Vitalität"] = {
253258,
},
["Reif der Legion"] = {
253259,
},
["Energieschleife"] = {
253268,
},
["Schlüsselstein von Tarratus"] = {
255924,
},
["Erfrischende Agonie"] = {
253284,
255980,
},
["Zeitverständnis des Hochvaters"] = {
253285,
255932,
},
["Verderbnis von Shatug"] = {
253304,
},
["Flammen von F'harg"] = {
253305,
},
["Feuerminen"] = {
253310,
253322,
},
["Echo von Gorshalach"] = {
253326,
},
["Rotfelsdamm bauen"] = {
253373,
},
["Draufhauen"] = {
446024,
},
["Violette Zauberschwinge"] = {
253639,
},
["Gallzahnknirscher"] = {
253660,
},
["Purpurroter Geiferschlund"] = {
253661,
},
["Säurespucker"] = {
253662,
},
["Schlüpfrig"] = {
315607,
315608,
315609,
},
["Teichnesselqualle"] = {
253711,
},
["Wyrmzungensammlerverkleidung"] = {
253784,
},
["Klitzetron"] = {
253788,
},
["Verworfenes Experiment"] = {
253790,
},
["Leerenklaue"] = {
253793,
},
["Klapperrachen"] = {
253799,
},
["Leerenjäger"] = {
253802,
},
["Zwielichtgelegeschwester"] = {
253805,
},
["Umarmung der Leere"] = {
253807,
},
["Gebundener Strom"] = {
253809,
},
["Gesichtsloser Diener"] = {
253813,
},
["Zephyrprinz"] = {
253816,
},
["Lüftchen"] = {
253818,
},
["Sengender Schock"] = {
269891,
},
["7.3 Follower Equipment - Argus - Felbroken - Less Than 16"] = {
253837,
},
["7.3 Follower Equipment - Argus - Felbroken - Minions"] = {
253838,
},
["7.3 Follower Equipment - Argus - Felbroken - Mission Duration"] = {
253839,
},
["7.3 Follower Equipment - Argus - Felbroken - Spell"] = {
253840,
},
["7.3 Follower Equipment - Argus - Lightforged - Hazards"] = {
253841,
},
["7.3 Follower Equipment - Argus - Lightforged - Spells"] = {
253842,
},
["7.3 Follower Equipment - Argus - Voidscarred - All Missions"] = {
253843,
},
["7.3 Follower Equipment - Argus - Voidscarred - Hazards"] = {
253844,
},
["7.3 Follower Equipment - Argus - Voidscarred - Minions"] = {
253845,
},
["7.3 Follower Equipment - Argus - Voidscarred - More Than 16"] = {
253846,
},
["Schlachthorn des Berges"] = {
253855,
},
["Portalgenerator reparieren"] = {
253871,
},
["Insigne des Argusvorstoßes"] = {
253894,
253895,
1249746,
},
["Insigne der Armee des Lichts"] = {
253896,
253897,
1249734,
},
["Loderhund"] = {
253916,
},
["Aschenwebereremit"] = {
253918,
},
["Woger"] = {
253924,
},
["Infernalische Pyroklaue"] = {
253925,
},
["Gesichtsloser Gedankenpeitscher"] = {
253926,
},
["Instabiles Tentakel"] = {
253928,
},
["Amalgam der Zerstörung"] = {
253929,
},
["Signal der Arguskrokul"] = {
253938,
},
["Instabiler Portalemitter"] = {
253977,
},
["König Mampf-Mampf füttern"] = {
253998,
},
["Vergifteter Stich"] = {
254011,
},
["Spielzeugboot der Vrykul schnitzen"] = {
254050,
},
["Glorreicher Teufelszermalmer"] = {
254069,
},
["Fläschchen mit vergiftetem Mojo"] = {
254104,
},
["Widerliches Festmahl erschaffen"] = {
254105,
},
["Schachtel voller leerenverseuchter Wesen"] = {
254107,
},
["Widerliches Festmahl platzieren"] = {
254108,
},
["Agent des Allsehenden"] = {
254174,
},
["Schriftrolle der Verbrennung"] = {
254180,
},
["Schriftrolle der Reinigung"] = {
254185,
},
["Schielauge"] = {
254196,
},
["Verwaistes Marsuul"] = {
254197,
},
["Lichtbrut"] = {
254226,
},
["Glyphe 'Lichtbrut'"] = {
254227,
},
["Leerenekel"] = {
254230,
254234,
},
["Glyphe 'Leerenekel'"] = {
254231,
},
["Glyphe 'Dunkle Absolution'"] = {
254238,
},
["Dunkle Absolution"] = {
254237,
},
["Kristalllagerfeuer"] = {
254240,
},
["Entschlossen"] = {
315544,
315545,
315546,
},
["Teufelsklauenmarsuul"] = {
254255,
},
["Gesegneter Teufelszermalmer"] = {
254258,
},
["Rachsüchtiger Teufelszermalmer"] = {
254259,
},
["Karghufruinprescher"] = {
254260,
},
["Teufelspeitscher"] = {
254271,
},
["Zahme Himmelsflosse"] = {
254295,
},
["Teufelsverdorbene Himmelsflosse"] = {
254296,
},
["Klammernde Manifestation"] = {
254297,
},
["Grabende Eiterlarve"] = {
254298,
},
["Seelenstein eines Dämons"] = {
254344,
},
["Nathrezimfoliant der Manipulation"] = {
254346,
},
["Gesprungener Kontrolledelstein für den Radinax"] = {
254365,
},
["Pfieser Pfeiler"] = {
254376,
},
["Schriftrolle der ewigen Rückkehr"] = {
254396,
},
["Teufelsknallmikroartillerie"] = {
254397,
},
["Würfel der Entdeckung"] = {
254405,
},
["Ausbildungsamulett der Man'ari"] = {
254409,
},
["Zaumzeug des tapferen Streitrosses"] = {
254466,
},
["Zaumzeug des rachsüchtigen Streitrosses"] = {
254468,
},
["Zaumzeug des wachsamen Streitrosses"] = {
254470,
},
["Zaumzeug des goldenen Streitrosses"] = {
254476,
},
["Rote Rune der Kraft"] = {
254481,
},
["Blaue Rune der Kraft"] = {
254485,
},
["Gelbe Rune der Kraft"] = {
254486,
},
["Lichtsphäre werfen"] = {
254503,
},
["Barrierengenerator"] = {
254513,
},
["Sicht des Allsehenden"] = {
254533,
},
["Großer gesegneter Verband"] = {
254535,
},
["Zerschmettertes Lichtschwert"] = {
254537,
},
["Sonnenglut"] = {
254544,
},
["Turbotalbuk"] = {
254545,
},
["Segen des Standhaften"] = {
254584,
},
["Uralte Angelschnur"] = {
254607,
},
["Portal zur Beobachterwarte"] = {
254667,
},
["Zerquetschtes Dämonenauge"] = {
254670,
},
["Segen des Lichtjüngers"] = {
254706,
},
["Frisches Talbukfleisch"] = {
254742,
},
["Rebellischer Wichtel"] = {
254749,
},
["T.E.E.-Abfangjäger"] = {
254752,
},
["Kommunikationskugel der Legion"] = {
254756,
},
["Uuna"] = {
254763,
},
["Krokulspitzhacke"] = {
254767,
},
["Krächz"] = {
254811,
},
["Königliche Meerfeder"] = {
254812,
},
["Haihappen beschwören"] = {
254813,
},
["Rekrut der Eisenfluträuber"] = {
254873,
},
["Bildnis verbrennen"] = {
255030,
},
["Kräuterkunde von Kul Tiras"] = {
255035,
},
["Bergbau von Kul Tiras"] = {
255040,
},
["Kürschnerei von Kul Tiras"] = {
255065,
},
["Vermessung von Kul Tiras"] = {
255066,
},
["Ruhebeschleunigung"] = {
255068,
267495,
},
["Handwerkskunst von Kul Tiras"] = {
255070,
},
["Siegel des kritischen Trefferwerts"] = {
255071,
255094,
},
["Siegel des Tempos"] = {
255072,
255095,
},
["Siegel der Meisterschaft"] = {
255073,
255096,
},
["Pakt des kritischen Trefferwerts"] = {
255075,
255098,
},
["Pakt des Tempos"] = {
255076,
255099,
},
["Pakt der Meisterschaft"] = {
255077,
255100,
},
["Pakt der Vielseitigkeit"] = {
255078,
255101,
},
["Küstenwoge"] = {
255103,
255105,
},
["Strom der Elemente"] = {
255129,
255131,
},
["Sturmkraftschlag"] = {
255141,
255143,
},
["B.R.U.T.Z.L."] = {
255252,
255394,
},
["Beschleunigter Seuchenverbreiter"] = {
255319,
},
["Ferrinys Raketenrucksack"] = {
255388,
},
["Thermobeschleunigter Seuchenverbreiter"] = {
255397,
},
["Organische Diskombobulierungsgranate"] = {
255409,
},
["Präzise abgestimmter Sturmstahlvernichter"] = {
255459,
},
["Interdimensionales Begleiterrepositorium"] = {
255473,
256084,
},
["XA-1000 Wellengleiter"] = {
255491,
256075,
},
["Tonikum verabreichen"] = {
255525,
},
["Schädelpfeife der Rastari"] = {
255588,
},
["Verdichteter Donner"] = {
255631,
},
["Seefester Hengst"] = {
255695,
},
["Goldbesetzter Ravasaurus"] = {
255696,
},
["Törtel"] = {
255702,
},
["Elementarvision"] = {
255825,
},
["Nullifikationstotem"] = {
255876,
},
["Leere verbannen"] = {
255879,
},
["Gegengift benutzen"] = {
255911,
},
["Gürtelverzauberung: Schreckenshologrammprojektor"] = {
255936,
},
["Gürtelverzauberung: Ellbogenfreiheit"] = {
255940,
},
["Blutjägergift"] = {
256003,
},
["Elektroschocker zur Reittiermotivierung"] = {
256008,
256072,
},
["Xiwyllag-Flugfahrboot"] = {
256123,
},
["Motor mit Turbolader"] = {
256132,
},
["Trank der Gespensterschnelligkeit"] = {
307501,
},
["Trank der Seelenreinheit"] = {
307199,
},
["Stationärer Umkleider"] = {
256153,
256156,
},
["Des Toten letzter Krug"] = {
256190,
},
["Ziegenmilch"] = {
256192,
},
["Ziegenmilch im Schädelbecher"] = {
256195,
},
["Kodex des stillen Gemüts"] = {
256230,
256234,
},
["Foliant des stillen Gemüts"] = {
256237,
},
["Dunkelmond-Karte des Krieges"] = {
256246,
},
["Graviertes Gefäß des Mystizismus"] = {
256249,
},
["Laribolstab des Eifers"] = {
256257,
},
["Scharlachdiamantstab der Intuition"] = {
256260,
},
["Vertrag: Prachtmeeradmiralität"] = {
256276,
256277,
256434,
},
["Vertrag: Der Glutorden"] = {
256279,
256280,
256451,
},
["Vertrag: Die Sturmwacht"] = {
256282,
256283,
256452,
},
["Vertrag: Zandalariimperium"] = {
256285,
256286,
256453,
},
["Vertrag: Talanjis Expedition"] = {
256288,
256289,
256455,
},
["Vertrag: Voldunai"] = {
256291,
256293,
256456,
},
["Vertrag: Tortollanische Sucher"] = {
256295,
256296,
256459,
},
["Vertrag: Champions von Azeroth"] = {
256298,
256299,
256460,
},
["Vantusrune: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Schriftrolle des Kenterns"] = {
256310,
},
["Rasieren"] = {
256323,
},
["Blutprobe"] = {
256411,
},
["Fesselschuss"] = {
256465,
262101,
},
["Bernsteinflammenring"] = {
256515,
},
["Eulenaugenring"] = {
256517,
},
["Gezeitenamethystring"] = {
256519,
},
["Königsquarzring"] = {
256521,
},
["Seelenfängertotem"] = {
256659,
},
["Fokus des Juwelenhammers"] = {
256703,
},
["Piken"] = {
256738,
279508,
},
["Rauer Lederharnisch"] = {
256739,
286019,
286021,
},
["Trommeln des Mahlstroms"] = {
256740,
},
["Schimmerschuppentauchanzug"] = {
256742,
},
["Schimmerschuppentauchhelm"] = {
256745,
},
["Machtgetränkte Sturmstiefel"] = {
256766,
},
["Verzierte Sturmstiefel"] = {
256767,
},
["Machtgetränkte Sturmgamaschen"] = {
256769,
},
["Verzierte Sturmgamaschen"] = {
256770,
},
["Machtgetränkte Nebelschuppenstiefel"] = {
256772,
},
["Verzierte Nebelschuppenstiefel"] = {
256773,
},
["Machtgetränkte Nebelschuppengamaschen"] = {
256775,
},
["Verzierte Nebelschuppengamaschen"] = {
256776,
},
["Nebelschuppenschlagring"] = {
256781,
},
["Gehärteter Sturmschlagring"] = {
256784,
},
["Doppelbogen der Küste"] = {
256789,
},
["Mal des Pantheons"] = {
256814,
},
["Mal von Aggramar"] = {
256815,
},
["Mal von Aman'thul"] = {
256817,
},
["Mal von Golganneth"] = {
256819,
},
["Mal von Eonar"] = {
256822,
},
["Mal von Khaz'goroth"] = {
256825,
},
["Mal von Norgannon"] = {
256827,
},
["Zermürbender Blitz"] = {
273150,
},
["Schriftrolle der Verschollenen"] = {
256886,
},
["Notizen machen"] = {
314224,
},
["Krolusk füttern"] = {
256943,
},
["Magen herausschneiden"] = {
257035,
},
["Bestickter Tiefseeumhang"] = {
257116,
},
["Machtgetränkte Tiefseehandschuhe"] = {
257120,
},
["Verzierte Tiefseehandschuhe"] = {
257121,
},
["Machtgetränkte Tiefseebundhosen"] = {
257123,
},
["Verzierte Tiefseebundhosen"] = {
257124,
},
["Tiefseebeutel"] = {
257127,
},
["Bestickter Tiefseebeutel"] = {
257128,
257129,
257130,
},
["Schlachtflagge: Geist der Freiheit"] = {
257133,
274827,
},
["Schlachtflagge: Phalanxverteidigung"] = {
257136,
274836,
},
["Schlachtflagge: Ansporn"] = {
257139,
},
["Ara füttern"] = {
257294,
},
["Erweckte Essenz"] = {
257327,
},
["Seelenwache"] = {
274458,
},
["Geladener Speerwurf"] = {
257490,
},
["Perculias seltsamer Papagei"] = {
257603,
},
["Geliehene S.E.L.F.I.E.-Kamera"] = {
257750,
262333,
},
["Hydrieren"] = {
1280336,
},
["Lichtgeschmiedeter Teufelszermalmer"] = {
258022,
},
["Hübschifiziert"] = {
258053,
},
["Donnerhuf des Hochbergs"] = {
258060,
},
["Betäubungsstachelpfeil"] = {
258235,
},
["Hierher, Junge!"] = {
258242,
},
["Zähflüssige Stachelabwehr"] = {
258278,
},
["Klein Tika beschwören"] = {
274202,
},
["Kill Credit (DNT)"] = {
1227765,
1238464,
1243907,
1243954,
},
["Eisiger Schneeball"] = {
258342,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["Primordiumschlüssel"] = {
258417,
},
["Verzaubertes Gezeitenwasser"] = {
258638,
},
["Militärpfeife"] = {
258737,
},
["Manasäbler der Nachtgeborenen"] = {
258845,
},
["Trauern"] = {
352426,
},
["Fangzahn von Gahz'rilla"] = {
258885,
},
["Biss von Serra'kis"] = {
258896,
},
["Eirich"] = {
258904,
},
["Die Hand von Antu'sul"] = {
258942,
},
["Fetzsäge"] = {
258946,
},
["Dunkelwassertalwar"] = {
258954,
},
["Nimmersatts Spaltbeil"] = {
258969,
},
["Stechviper"] = {
258972,
},
["Diabolisches Schlitzmesser"] = {
258976,
},
["Teufelsklinge des Blutfluchs"] = {
258981,
},
["Spezialauftrag"] = {
258982,
259025,
259077,
259079,
},
["Schneidenstulpen"] = {
258984,
},
["Gatorbissaxt"] = {
258989,
},
["Klaue von Celebras"] = {
259003,
},
["Prinzessin Theradras' Szepter"] = {
259004,
},
["Klinge der ewigen Dunkelheit"] = {
259005,
},
["Kaltwutdolch"] = {
259007,
},
["Peitsche des Satyrs"] = {
259008,
},
["Schlag der Hydra"] = {
259009,
},
["Jangalars Voodoototem platzieren"] = {
259041,
},
["Trostloser Glockenschlag"] = {
259044,
259575,
270149,
279223,
},
["Entzünden..."] = {
275677,
},
["Schrumpfen..."] = {
259144,
},
["Feuermojo absorbieren"] = {
259194,
},
["Sternenverfluchter Leerenschreiter"] = {
259202,
},
["Hengst der Admiralität"] = {
259213,
},
["Zonenauras aktualisieren"] = {
305124,
},
["Tarnung"] = {
259332,
},
["Schlachtstandarte der Prachtmeers"] = {
259357,
},
["~Lana'thels blutiger Federkiel - Inventarbuff"] = {
259358,
},
["Bezwungene Klauen von Yogg-Saron"] = {
259384,
282121,
},
["Shu-Zen, der göttliche Wächter"] = {
259395,
},
["Kombüsenbankett"] = {
259409,
259420,
},
["Üppiger Kapitänsschmaus"] = {
259410,
259422,
259423,
},
["Kul Tiramisu"] = {
259413,
},
["Honigglasierte Keulen"] = {
259416,
},
["Rabenbeerkuchen"] = {
259426,
},
["Sumpffisch mit Fritten"] = {
259429,
},
["Gegrillter Wels"] = {
259432,
},
["Gewürzte Lende"] = {
259435,
},
["Loakuchen"] = {
259438,
},
["Matrosenpastete"] = {
259441,
},
["Mon'Dazi"] = {
259444,
},
["Würziger Schnapper"] = {
259447,
},
["Gezeitenkris"] = {
265333,
},
["Abgründiges Leuchtfeuer"] = {
264859,
},
["Ornat präsentieren"] = {
259502,
278549,
},
["Versiegeln"] = {
259527,
},
["Opfern..."] = {
259546,
},
["Urkunde der Opferung"] = {
259612,
},
["Avatar der Opferung"] = {
259664,
},
["Grüner Sumpfhüpfer"] = {
259740,
},
["Honigrückenernterin"] = {
259741,
},
["Dart"] = {
259758,
},
["Feuerflasche der Vulpera"] = {
259806,
},
["Zusammenmischen"] = {
259929,
},
["Wilhelm kontrollieren"] = {
259937,
},
["Spionagebericht des SI:7"] = {
260012,
},
["Schreckenszeckeninsektizid"] = {
260060,
},
["Apfelschimmel"] = {
260172,
},
["Nebelgraues Streitross"] = {
260173,
},
["Verängstigtes Packmuli"] = {
260174,
},
["M.O.J.O.-Wahnsinn"] = {
260277,
},
["Speerspitze"] = {
381653,
},
["Durchbruchschuss"] = {
289391,
},
["Umformen"] = {
260384,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Silas' Sphäre der Transmutation"] = {
260403,
},
["Urinstinkte"] = {
279806,
},
["Unverwundbarkeitstotem beschwören"] = {
260482,
},
["Sauridenzauberschutz beschwören"] = {
260485,
},
["Ewige Flamme beschwören"] = {
260486,
},
["Flüsternde Irrwische beschwören"] = {
260487,
},
["Das ist kein Azerit!"] = {
260490,
},
["Zandalarisches Abbildamulett"] = {
260593,
},
["~Globus verschwinden lassen"] = {
260774,
},
["~Busch verstecken"] = {
260776,
},
["Bienenschwarm"] = {
260787,
},
["~Begießen - Deckungszauber"] = {
260851,
},
["Eilementar"] = {
260887,
},
["Credit - Chest Looted"] = {
267259,
},
["Das Schwarmbewusstsein"] = {
261395,
},
["Transmutationssteine"] = {
261416,
261594,
},
["Spiritueller Verjüngungstrank"] = {
307194,
354568,
},
["Boshafter Kriegsbasilisk"] = {
261433,
261434,
},
["Mecha-Mogul Mk2"] = {
261437,
274621,
},
["Hexenschuss"] = {
261479,
},
["Schleim sammeln"] = {
335123,
},
["~Schleim sammeln, Aktivierung"] = {
261546,
},
["Kondensierte Essenz"] = {
278224,
},
["Stanzpfeife"] = {
261602,
},
["Honigkick"] = {
261620,
},
["Rauchgranate werfen"] = {
261695,
},
["Fleischwagen"] = {
281554,
},
["Silithidenminidrohne"] = {
261755,
},
["Falle werfen"] = {
377852,
},
["Durch Voodoo in Wut versetzt..."] = {
261926,
},
["Tanzfläche des großen Stylechecks"] = {
261935,
},
["Scheinwerfer des großen Stylechecks"] = {
261938,
},
["Flammen des großen Stylechecks"] = {
261939,
},
["Krogggift"] = {
261951,
},
["Schnuckie"] = {
261981,
},
["Protodrache des gefürchteten Gladiators"] = {
262022,
},
["Protodrache des düsteren Gladiators"] = {
262023,
},
["Protodrache des berüchtigten Gladiators"] = {
262024,
},
["Bleicher Protodrache des Gladiators"] = {
262025,
},
["Grüner Protodrache des Gladiators"] = {
262026,
},
["Protodrache des verderbten Gladiators"] = {
262027,
},
["Goldener Protodrache des Gladiators"] = {
262028,
},
["Credit - Gun Looted"] = {
262037,
},
["Schwerer Illusionsstaub"] = {
262119,
},
["Leichter Illusionsstaub"] = {
262120,
},
["Schriftrolle der Heilung"] = {
262194,
},
["Stiefel der Geschwindigkeit"] = {
262195,
},
["Zum Sucheraußenposten teleportieren"] = {
262312,
},
["Teilzeitsturmrufer"] = {
262324,
},
["Ensemble: Geistesqualgewandung"] = {
262431,
},
["Ensemble: Tundratrotzrüstung"] = {
262432,
},
["Ensemble: Gewand der Purpurschildwache"] = {
262433,
},
["Ensemble: Goldrückenplatte"] = {
262434,
},
["Geziefervernichter"] = {
269305,
},
["Legendären Gegenstand synthetisieren"] = {
262946,
},
["Kuss der Eiterschwinge"] = {
262960,
},
["Blutbarriere"] = {
329840,
329852,
},
["Azeritdurchströmtes Dynamit"] = {
262990,
},
["Titanenmanipulator"] = {
263088,
},
["Falknerei"] = {
263343,
},
["Feuerstock"] = {
263401,
},
["Tinte sammeln"] = {
263538,
},
["Himmelsruferedelstein zusammenfügen"] = {
263619,
},
["Terrorhorn der Zandalari"] = {
263707,
},
["Immunisierungspfeil"] = {
263762,
},
["Einschüchternde Präsenz"] = {
288641,
},
["Obsidianhaut"] = {
316651,
},
["Azeritbestäubte Klinge"] = {
263909,
},
["Elementarwirbel"] = {
263984,
},
["Hört meinen Ruf"] = {
263987,
},
["François"] = {
264001,
},
["Stabilisator für Magmaelementare"] = {
264046,
},
["Mächtiger Karawanenbrutosaurus"] = {
264058,
},
["Mysteriöse Schriftrolle"] = {
265708,
},
["Überjustierte Corgibrille"] = {
264091,
},
["Bezaubern"] = {
279366,
},
["Schriftrolle der Aufzeichnung"] = {
264149,
},
["Im Rhythmus"] = {
264198,
},
["Schwächungstrank"] = {
264217,
},
["Trank des Kampfgeschicks"] = {
264276,
},
["Arkane Balance"] = {
286027,
},
["Junges füttern"] = {
264559,
},
["Kriegsrolle der Intelligenz"] = {
264760,
},
["Kriegsrolle des Schlachtrufs"] = {
264761,
},
["Kriegsrolle der Seelenstärke"] = {
264764,
},
["Im Ganzen verschlingen"] = {
274106,
},
["Ensemble: Beschützerplattenrüstung der Sha'tar"] = {
264826,
},
["Ensemble: Schlachtrüstung der Frostwölfe"] = {
264835,
},
["Ensemble: Zeremonielle Gewandung von Karabor"] = {
264837,
},
["Zielfernrohr des Ausgucks"] = {
264877,
264962,
},
["Magnetischer Münzsammler"] = {
264894,
},
["Trigger Raimond Conversation"] = {
264914,
},
["Talanjis Visionsmojo"] = {
264922,
},
["Monelitzielfernrohr des Eifers"] = {
264959,
264967,
},
["Feurige Kriegsaxt"] = {
265000,
},
["Dämmerwaldstab"] = {
265003,
},
["Archeus"] = {
265025,
},
["Phytoklinge"] = {
265027,
},
["Runenverzierte Dunkelklinge"] = {
265034,
},
["Klaue des Schattenbeschwörers"] = {
265036,
},
["Blutende Mondsichel"] = {
265057,
},
["Grimmklaue"] = {
265066,
},
["Schwarze Bedrohung"] = {
265071,
},
["Der Ziggler"] = {
265072,
},
["Silithidenzerfetzer"] = {
265073,
},
["Shonis Entwaffnungswerkzeug"] = {
265078,
},
["Greifenreitersturmhammer"] = {
265079,
},
["Linkens Meisterschwert"] = {
265082,
},
["Frostversetzte Munition"] = {
265095,
265102,
},
["Zauberszepter des Verzauberers"] = {
265112,
},
["Instabiler temporaler Zeitverschieber"] = {
265116,
283915,
283916,
},
["Wach-Es Untersuchungsmodus"] = {
265141,
},
["Verhängnisbringer"] = {
265162,
},
["Knochenfrosthammer"] = {
265176,
},
["Schimmernder Platinkriegshammer"] = {
265230,
},
["Bauchbrecher"] = {
265233,
},
["Hameyas Töter"] = {
265234,
},
["Giftspeier"] = {
265238,
},
["Quel'Serrar"] = {
265255,
},
["Sprinterschwert"] = {
265266,
},
["Klinge der Unendlichkeit"] = {
265285,
},
["Angesengter Vis'kag der Blutvergießer"] = {
265310,
},
["Schimmerndes Quel'Serrar"] = {
265317,
},
["Brüniertes Quel'Serrar"] = {
265327,
},
["Getemperter Vis'kag der Blutvergießer"] = {
265331,
},
["Rituelles Opfer"] = {
279966,
},
["Versteinerte Weidenrute"] = {
292824,
},
["Schwarzfausts Verdammnisklinge"] = {
292975,
},
["Schwarzfausts Verdammnissäge"] = {
265416,
},
["Trübklinge von Shahram"] = {
292991,
},
["Tropfende Weide"] = {
265421,
},
["Tinktur der bruchstückhaften Macht"] = {
265440,
},
["Schlangenbeschwörung"] = {
265447,
},
["Credit - Ring Looted"] = {
265457,
},
["Ätzende Zorndämpfe"] = {
265508,
},
["Zielmarkierer"] = {
265593,
},
["Behelfsmäßigen Käfig öffnen"] = {
265784,
},
["Kräuterkunde von Zandalar"] = {
267458,
},
["Bergbau von Zandalar"] = {
267482,
},
["Kürschnerei von Zandalar"] = {
267486,
},
["Xiwyllag-Flugfahrboot erstellen"] = {
265935,
},
["Monelitverstärktes Chassis"] = {
265937,
},
["Rituelle Bandagen"] = {
265946,
},
["Goldenes Händchen"] = {
265954,
},
["Berührung des Voodoo"] = {
266018,
},
["Motivierendes Heulen"] = {
266047,
},
["Grabschleicher"] = {
266058,
},
["Durchgedrehter Zombieraptor"] = {
266229,
},
["Patentierter Bilgewasserflammenwerfer"] = {
266310,
},
["Schlickflügelalbatros"] = {
266925,
},
["Azeritkugeln"] = {
266936,
},
["Geruchsphiole"] = {
266966,
},
["Gezeitenkartenset"] = {
267081,
276135,
},
["Sturmböenkartenset"] = {
267083,
276123,
},
["Tiefenkartenset"] = {
267085,
276176,
},
["Blockadenkartenset"] = {
267087,
276202,
},
["Winziger Elementar im Glas"] = {
267177,
},
["Explodierendes rotes Fass"] = {
267193,
},
["Beruhigende Bezauberung"] = {
267224,
},
["Kua'fon"] = {
267270,
},
["Janis Flüstern"] = {
267272,
},
["Terrorwolf der Mag'har"] = {
267274,
},
["Harlans schmierige Würfel"] = {
274835,
},
["Ruhestein von Zuldazar"] = {
267381,
},
["Bösartige Giftdrüse"] = {
267402,
},
["Vermessung von Zandalar"] = {
267490,
},
["Handwerkskunst von Zandalar"] = {
267498,
},
["Teleport: Silithus"] = {
267619,
},
["Lebensgeschwindigkeit"] = {
267665,
},
["Winde des Krieges"] = {
267671,
},
["Azeritadern"] = {
267683,
},
["Schlüsselsteinkarte festlegen: Finsterherzdickicht"] = {
267835,
},
["Schlüsselsteinkarte festlegen: Rabenwehr"] = {
267846,
},
["Schlüsselsteinkarte festlegen: Kathedrale der Ewigen Nacht"] = {
267847,
},
["Schlüsselsteinkarte festlegen: Hof der Sterne"] = {
267848,
},
["Schlüsselsteinkarte festlegen: Auge Azsharas"] = {
267849,
},
["Schlüsselsteinkarte festlegen: Hallen der Tapferkeit"] = {
267850,
},
["Schlüsselsteinkarte festlegen: Seelenschlund"] = {
267851,
},
["Schlüsselsteinkarte festlegen: Unteres Karazhan"] = {
267852,
},
["Schlüsselsteinkarte festlegen: Oberes Karazhan"] = {
267853,
},
["Schlüsselsteinkarte festlegen: Sitz des Triumvirats"] = {
267854,
},
["Schlüsselsteinkarte festlegen: Arkus"] = {
267855,
},
["Schlüsselsteinkarte festlegen: Verlies der Wächterinnen"] = {
267856,
},
["Schlüsselsteinstufe festlegen: 15"] = {
267857,
},
["Schlüsselsteinstufe festlegen: 16"] = {
267858,
},
["Schlüsselsteinstufe festlegen: 17"] = {
267860,
},
["Schlüsselsteinstufe festlegen: 18"] = {
267861,
},
["Schlüsselsteinstufe festlegen: 19"] = {
267862,
},
["Schlüsselsteinstufe festlegen: 20"] = {
267863,
},
["Schlüsselsteinstufe festlegen: 21"] = {
267864,
},
["Schlüsselsteinstufe festlegen: 22"] = {
267865,
},
["Schlüsselsteinstufe festlegen: 23"] = {
267866,
},
["Schlüsselsteinstufe festlegen: 24"] = {
267867,
},
["Schlüsselsteinstufe festlegen: 25"] = {
267868,
},
["Schlüsselsteinstufe festlegen: 26"] = {
267869,
},
["Schlüsselsteinstufe festlegen: 27"] = {
267870,
},
["Schlüsselsteinstufe festlegen: 28"] = {
267871,
},
["Schlüsselsteinstufe festlegen: 29"] = {
267872,
},
["Schlüsselsteinstufe festlegen: 30"] = {
267873,
},
["Unterwegs"] = {
267879,
},
["Wundenbinder"] = {
267880,
},
["Konzentrierte Heilung"] = {
267882,
},
["Retter"] = {
267883,
441150,
441151,
},
["Kräftigende Kühle"] = {
267884,
},
["Flüchtige Erholung"] = {
267886,
},
["Gesegnete Omen"] = {
267889,
},
["Synergetisches Wachstum"] = {
267892,
},
["Herz von Azeroth"] = {
267913,
268338,
277253,
301991,
302908,
},
["Nachhaltige Sporenkapseln"] = {
268035,
},
["Schlüsselsteinaffix hinzufügen: Tyrannisch"] = {
268036,
},
["Schlüsselsteinaffix hinzufügen: Verstärkt"] = {
268037,
},
["Schlüsselsteinaffix hinzufügen: Wimmelnd"] = {
268038,
},
["Schlüsselsteinaffix hinzufügen: Vulkanisch"] = {
268039,
},
["Schlüsselsteinaffix hinzufügen: Launisch"] = {
268040,
},
["Schlüsselsteinaffix hinzufügen: Wütend"] = {
268041,
},
["Schlüsselsteinaffix hinzufügen: Nekrotisch"] = {
268042,
},
["Schlüsselsteinaffix hinzufügen: Anstachelnd"] = {
268049,
},
["Schlüsselsteinaffix hinzufügen: Schrecklich"] = {
268051,
},
["Schlüsselsteinaffix hinzufügen: Blutig"] = {
268052,
},
["Schlüsselsteinaffix hinzufügen: Bebend"] = {
268053,
},
["Schlüsselsteinaffix hinzufügen: Explosiv"] = {
268055,
},
["Schlüsselsteinaffix hinzufügen: Platzend"] = {
268056,
},
["X-P100D"] = {
268128,
},
["Salzige Seepocke"] = {
268191,
},
["Vision der Vergangenheit bezeugen"] = {
268209,
268370,
},
["Quest markieren"] = {
431124,
431126,
431127,
},
["Segen der Sturmbeschwörerin"] = {
268314,
281651,
},
["Sandfischen"] = {
268395,
},
["Resonierendes Elementarherz"] = {
268441,
},
["Instabiler Trank"] = {
284059,
},
["Sturmsaat des Ältesten"] = {
268503,
},
["Böenwindspiel"] = {
268506,
},
["Machthandel"] = {
268507,
},
["Relikt der Schöpfer"] = {
268508,
},
["Schlammplatscher"] = {
268526,
},
["Sirenenmelodie"] = {
268512,
},
["Beamter"] = {
268514,
},
["Schreckensspore"] = {
268516,
},
["Tangling des Primalisten"] = {
325687,
},
["An nichts fehlen"] = {
268533,
},
["Prämiert"] = {
268535,
},
["Belichtung"] = {
268546,
},
["Stolz des Greifen"] = {
268550,
},
["Lebender Ölkanister"] = {
268553,
},
["Leuchtender Honigtopf"] = {
268557,
},
["Rikals Ritualperlen"] = {
268566,
},
["Bollwerk der Massen"] = {
268595,
},
["Sicht des Meisters"] = {
268603,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Potenzmanipulator"] = {
268610,
},
["Voodooschwall"] = {
268617,
},
["Diemetradonraserei"] = {
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
},
["Haifischbiss"] = {
268624,
},
["Leckerli anbieten"] = {
417648,
},
["Tote voraus"] = {
268758,
},
["Fernrohr des Schreckenskapitäns"] = {
268771,
},
["Blut meiner Feinde"] = {
268828,
},
["Vielseitige Navigation"] = {
268852,
268879,
},
["Schnelle Navigation"] = {
268894,
268897,
},
["Meisterliche Navigation"] = {
268901,
268903,
},
["Tödliche Navigation"] = {
268907,
268909,
},
["Unbeirrbare Navigation"] = {
268913,
268915,
},
["Bebensprung"] = {
435454,
435510,
435729,
435757,
},
["Gischtvernebeltes Leinennetz"] = {
268965,
},
["Tiefseenetz mit Haken"] = {
268966,
},
["Fleischtrank"] = {
268985,
},
["Unheilfeuerzweig"] = {
268999,
},
["Monelitdietrich"] = {
269062,
},
["Schriftrolle des Entriegelns"] = {
280493,
},
["Bomb-samdis Mojobombe"] = {
269068,
},
["Gürtelverzauberung: Miniaturisierter Plasmaschild"] = {
269123,
},
["Glimmendes Sternmoos"] = {
269229,
271196,
},
["Plattenstulpen des ehrenhaften Kämpfers"] = {
269422,
269423,
},
["Plattenstiefel des ehrenhaften Kämpfers"] = {
269425,
269426,
},
["Plattenbeinschützer des ehrenhaften Kämpfers"] = {
269446,
269447,
},
["Plattentaillenschutz des ehrenhaften Kämpfers"] = {
269449,
269450,
},
["Plattenarmschützer des ehrenhaften Kämpfers"] = {
269452,
269453,
},
["Schild des ehrenhaften Kämpfers"] = {
269459,
269460,
},
["Entersäbel des ehrenhaften Kämpfers"] = {
269465,
269466,
},
["Deckstampfer des ehrenhaften Kämpfers"] = {
269471,
269472,
},
["Zorn des ehrenhaften Kämpfers"] = {
269477,
269478,
},
["Stangenwaffe des ehrenhaften Kämpfers"] = {
269480,
269481,
},
["Flatterlingkescher"] = {
277396,
},
["Verwandlung: Pflanze"] = {
269485,
271013,
},
["Ledertreter des ehrenhaften Kämpfers"] = {
269517,
269518,
},
["Lederstulpen des ehrenhaften Kämpfers"] = {
269520,
269521,
},
["Ledergamaschen des ehrenhaften Kämpfers"] = {
269523,
269524,
},
["Ledertaillenschutz des ehrenhaften Kämpfers"] = {
269526,
269527,
},
["Lederarmschützer des ehrenhaften Kämpfers"] = {
269529,
269530,
},
["Kettentreter des ehrenhaften Kämpfers"] = {
269532,
269533,
},
["Kettenstulpen des ehrenhaften Kämpfers"] = {
269535,
269536,
},
["Kettengamaschen des ehrenhaften Kämpfers"] = {
269538,
269539,
},
["Kettentaillenschutz des ehrenhaften Kämpfers"] = {
269541,
269542,
},
["Kettenarmschützer des ehrenhaften Kämpfers"] = {
269544,
269545,
},
["Bogen des ehrenhaften Kämpfers"] = {
269553,
269554,
},
["Federleichter Zauberfaden"] = {
269558,
},
["Satinumhang des ehrenhaften Kämpfers"] = {
269597,
269598,
},
["Satinstiefel des ehrenhaften Kämpfers"] = {
269600,
269601,
},
["Satinfäustlinge des ehrenhaften Kämpfers"] = {
269603,
269604,
},
["Satinhose des ehrenhaften Kämpfers"] = {
269606,
269607,
},
["Satingürtel des ehrenhaften Kämpfers"] = {
269609,
269610,
},
["Satinarmschienen des ehrenhaften Kämpfers"] = {
269612,
269613,
},
["Kräftigendes Gebräu"] = {
269621,
},
["Ping Golems"] = {
269705,
},
["Zauberszepter des ehrenhaften Kämpfers"] = {
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269718,
},
["Diskombobulator des ehrenhaften Kämpfers"] = {
269725,
269726,
},
["Sturmstahlvernichter des ehrenhaften Kämpfers"] = {
269728,
269729,
},
["Intuitionsstab des ehrenhaften Kämpfers"] = {
269735,
269736,
},
["Geätztes Gefäß des ehrenhaften Kämpfers"] = {
269741,
269742,
},
["Säubern"] = {
303509,
355046,
},
["Kaja'mitschub"] = {
285475,
},
["Modify Keystone: Time Trial 3"] = {
269873,
},
["Modify Keystone: Time Trial 2"] = {
269874,
},
["Modify Keystone: Time Trial 1"] = {
269875,
},
["Schlüsselsteinkarte festlegen: Neltharions Hort"] = {
269876,
},
["Ungezügelte Macht von Zem'lan"] = {
269884,
},
["Rückstände der Boshaftigkeit"] = {
269886,
},
["Kochzeit"] = {
269888,
},
["Heftiger Wind"] = {
452221,
},
["Hut C Credit"] = {
269962,
},
["Teleskop zusammenbauen"] = {
269971,
},
["Mehlbombe"] = {
270020,
},
["Kampfgezeichnete Verstärkung"] = {
270058,
317065,
},
["Ratten auspacken"] = {
270163,
},
["Blasentotem"] = {
273256,
},
["Miniaturisierer"] = {
428792,
},
["Ananaspizza"] = {
270372,
},
["Dornbeere"] = {
270395,
},
["Dunkler Spiegel"] = {
270413,
},
["Arkanspiegel"] = {
270417,
},
["Knacken"] = {
370545,
},
["Boshafter Kriegsgrollhuf"] = {
270560,
},
["Champion von Azeroth"] = {
280710,
},
["Setzling von Akundas Biss einpflanzen"] = {
270585,
},
["Arkandresche"] = {
270669,
},
["Nach Xibala teleportieren"] = {
270721,
},
["Seelenedelstein des Netzwebers"] = {
270809,
},
["Hadals Nautilus"] = {
270921,
},
["R.A.D.A.R."] = {
270949,
},
["Botsplitterbombe"] = {
271011,
},
["Pestrufers Sterbefix"] = {
271012,
279403,
},
["Muschel des dunklen Flüsterns"] = {
271072,
},
["Das Auge des Schlächters"] = {
271104,
},
["Goldglanz"] = {
271107,
},
["Zünder der Brandmagierin"] = {
271117,
},
["Kanonenkugelwerfer von Kul Tiras"] = {
271190,
},
["Meisterverhexung"] = {
271249,
},
["Ruheschutz"] = {
271366,
},
["Ratztunks großer roter Knopf"] = {
271374,
286603,
358833,
},
["Ruhezeit"] = {
271433,
},
["Vermoderte Voodoopuppe"] = {
271462,
},
["Handkanone abfeuern"] = {
271480,
},
["Kristalliner Panzer"] = {
271536,
},
["Ablative Abschirmung"] = {
271540,
},
["Schimmernde Zuflucht"] = {
271557,
},
["Lady Kronsteigs Spieluhr"] = {
271631,
271683,
},
["Dunkeleisenkernhund"] = {
271646,
},
["Vol'jins Gleve"] = {
271795,
275713,
},
["Sturmsilber verhütten"] = {
271802,
},
["Synthetische AZ3-R1-T-Augengläser"] = {
272057,
272058,
},
["Zahnradgetriebene AZ3-R1-T-Schutzbrille"] = {
272060,
272061,
},
["Bionische AZ3-R1-T-Zweistärkenbrille"] = {
272063,
272064,
},
["Orthogonale AZ3-R1-T-Optik"] = {
272066,
272067,
},
["Rezans Gebrüll"] = {
272071,
},
["Dämpfer magischer Störungen"] = {
272126,
},
["Vergessenssphäre"] = {
435313,
435854,
436724,
},
["Aufsperren"] = {
363810,
},
["Tongos Kopf"] = {
272310,
},
["Siegel des unerbittlichen Schicksals"] = {
363804,
},
["Zuls Zorn"] = {
363806,
},
["Zwiebel werfen"] = {
272442,
},
["Seuchenfledermaus von Unterstadt"] = {
272472,
},
["Schriftrolle der Läuterung"] = {
272476,
},
["Boshafte Kriegsflussbestie"] = {
272481,
},
["Klingenblüte"] = {
278880,
},
["Tiefe Schnitte"] = {
272684,
},
["Gezackte Kiefer"] = {
272717,
},
["Eisige Zitadelle"] = {
272718,
},
["Schwärende Verdammnis"] = {
272738,
},
["Lauffeuerstreubombe"] = {
272742,
336895,
},
["Die Schreckensflut"] = {
272770,
},
["Whomper beschwören"] = {
272771,
},
["Käpt'n Kräcker beschwören"] = {
272772,
},
["Moment der Rast"] = {
272775,
},
["Durchdringendes Leuchten"] = {
272780,
},
["Sengender Dialog"] = {
272788,
},
["Kochendes Bräu"] = {
272792,
},
["Fungusessenz"] = {
272802,
},
["Eiserne Fäuste"] = {
272804,
},
["Ohrenbetäubender Aufprall"] = {
272824,
},
["Die Schwachen niedertrampeln"] = {
272836,
},
["Streifende Sterne"] = {
272871,
},
["Zermürbende Brillanz"] = {
272891,
},
["Macht des Rächers"] = {
272898,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Ping Slain Hunter"] = {
272926,
},
["Flammen des Eifers"] = {
272932,
},
["Biss des Schattens"] = {
272944,
},
["Gebündeltes Eis"] = {
272968,
},
["Bollwerk des Lichts"] = {
272976,
},
["Eruptionsgewitter"] = {
272978,
},
["Schmerz genießen"] = {
272983,
},
["Zündende Zunge"] = {
272992,
},
["Doppelte Dosis"] = {
273007,
},
["Atem des Märtyrers"] = {
273027,
},
["Latente Kühle"] = {
273093,
},
["Entsetzliches Experiment"] = {
273095,
},
["Rezans Furor"] = {
273790,
429228,
},
["Merekthas Brut beschwören"] = {
273159,
},
["Dreckigen Schleim beschwören"] = {
273184,
},
["Poda beschwören"] = {
273195,
},
["Schmuserchen beschwören"] = {
273215,
},
["Wildes Starren"] = {
273231,
},
["Höllische Rüstung"] = {
273236,
},
["Val'kyrhorn"] = {
273258,
},
["Dunst der Wut"] = {
273262,
},
["Latentes Gift"] = {
273283,
},
["Technik des Sonnenaufgangs"] = {
273291,
},
["Aromatisches Fischöl"] = {
273293,
},
["Wohl und Wehe"] = {
273307,
},
["Gesegnetes Refugium"] = {
273313,
},
["Gedankenernter"] = {
273319,
288340,
},
["Hirnsturm"] = {
273326,
},
["Überquellende Nebel"] = {
273328,
},
["Vorheizen"] = {
273331,
},
["Ungezähmte Wildheit"] = {
273338,
},
["Meisterhafte Instinkte"] = {
273344,
},
["Griff des Winters"] = {
273346,
},
["Macht des Mondes"] = {
273367,
},
["Rache der Nacht"] = {
273418,
},
["Stählerner Sturm"] = {
273452,
},
["Erschütternde Hiebe"] = {
273464,
},
["Ausmerzung"] = {
273473,
},
["Frösche beschwören"] = {
273478,
},
["Das Messer drehen"] = {
273488,
},
["Tanzende Hexe beschwören"] = {
273491,
},
["Moment des Mitgefühls"] = {
273513,
},
["Unausweichliches Ableben"] = {
273521,
},
["Umbralohe"] = {
273523,
},
["Tiefenpfuhlkrogg"] = {
273541,
},
["Unerschrockene Göttlichkeit"] = {
273553,
},
["Töten"] = {
429378,
436464,
},
["Wächterkobrajunges beschwören"] = {
273839,
},
["Leiche"] = {
388370,
},
["Krogg beschwören"] = {
274790,
},
["Durchtriebene Intrigen"] = {
273682,
},
["Teleport: Boralus"] = {
289284,
},
["Maokkas Schnitzarbeit"] = {
273799,
},
["Seuchenerbeninfusion"] = {
273823,
},
["Geheimnisse der Tiefe"] = {
273829,
},
["Schmutzige Transfusion"] = {
273834,
},
["Rachsüchtiges Huhn beschwören"] = {
273869,
},
["Eingenordet"] = {
273935,
},
["Gestärkte Lebensgeister"] = {
273942,
},
["Fernrohrsicht"] = {
273955,
},
["Wille des Loas"] = {
273975,
},
["Geschwindigkeit der Geister"] = {
273991,
},
["Markblut"] = {
274057,
},
["Eisige Ansteckung"] = {
274070,
},
["Eitermacht"] = {
274081,
},
["Glompschlunds Ring"] = {
274086,
},
["Beschlagener Gürtel des Terrorhorns"] = {
274155,
},
["Eikceps beschwören"] = {
274353,
},
["Maries frischgebackene Kekse"] = {
276214,
},
["Zusammengeflickten Wiedergänger beschwören"] = {
274380,
},
["Sonnenflamme"] = {
274397,
},
["Dschungelfuror"] = {
274424,
},
["Unaufhörlich tickende Uhr"] = {
274429,
},
["Herbstblätter"] = {
274432,
},
["Totentanz"] = {
274441,
},
["Unfehlbare Sicht"] = {
274444,
},
["Skelettraptor beschwören"] = {
274477,
},
["Kajafizierte Banane"] = {
274484,
},
["Arkaner Druck"] = {
274594,
},
["Meisterlicher Feuerschlag"] = {
274596,
},
["Hippogryph von Teldrassil"] = {
274610,
},
["Ingenieurspiration"] = {
274644,
},
["Fassbrecherbombe"] = {
274754,
},
["Verzauberte Tikimaske beschwören"] = {
274760,
},
["Mumie beschwören"] = {
274776,
},
["Ansporn"] = {
274847,
},
["Eisiger Sturm"] = {
278487,
},
["Fester Zauberfaden"] = {
274973,
},
["Gezeitenspeer der Zeth'jir"] = {
275042,
},
["Ultrasicheres elektrisches Alpakalasso"] = {
275066,
},
["Juwel der Fügung"] = {
275089,
},
["Abyssische Fragmente kombinieren"] = {
275121,
},
["Fläschchen der Unsichtbarkeit"] = {
275122,
},
["In die Leere schleudern"] = {
275265,
},
["Auflösung"] = {
335910,
},
["Sammeln..."] = {
291485,
},
["Starre Panzerung"] = {
275350,
},
["Eine klitzekleine Voodoomaske"] = {
275369,
},
["Kaskadierende Katastrophe"] = {
275372,
},
["Echo der Elementare"] = {
275381,
},
["Blitzleiter"] = {
275388,
},
["Explosives Potenzial"] = {
275395,
},
["Brennpunkt"] = {
275425,
},
["Ein klitzekleiner Taucherhelm"] = {
275446,
},
["Göttliche Offenbarungen"] = {
275463,
},
["Inneres Licht"] = {
275477,
},
["Anschwellender Fluss"] = {
275488,
},
["Unbezähmbare Gerechtigkeit"] = {
275496,
},
["Machtprobe"] = {
275529,
},
["Tiefe der Schatten"] = {
275541,
},
["Gebetslitanei"] = {
275602,
},
["Blutschlange von Nazjatar"] = {
275623,
},
["Pulverisierende Schläge"] = {
275632,
},
["Flüstern der Verdammten"] = {
275722,
},
["Tragbares Enthüllungsokular"] = {
275755,
},
["Kobaltpterrordax"] = {
275837,
},
["Gefangener Morastpirscher"] = {
275838,
},
["Dünenreißer der Voldunai"] = {
275840,
},
["Blutschwärmer der Expedition"] = {
275841,
},
["Düsterer Kronsteiggreif"] = {
275859,
},
["Verstärkte Panzerung"] = {
275860,
},
["Küstenwächter von Sturmsang"] = {
275866,
},
["Prachtmeerseespäher"] = {
275868,
},
["Randvoll"] = {
275892,
},
["Verdeckte Klinge"] = {
275896,
},
["Schweineschnauze"] = {
275903,
},
["Gekrümmte Klauen"] = {
275906,
},
["Hallendes Geheule"] = {
275917,
},
["Umarmung der Sinistren"] = {
275924,
},
["Entsetzlicher Verfall"] = {
275929,
},
["Brodelnde Macht"] = {
275934,
},
["Nebelspitzen"] = {
275975,
},
["Eisenbeißer"] = {
276021,
},
["Violetter Trüffel"] = {
276024,
},
["Köstlicher Trüffel"] = {
276041,
},
["Mal des Delfins"] = {
276058,
},
["Glyphe 'Delfin'"] = {
276059,
},
["Vergifteter Draht"] = {
276072,
},
["Mal des Wellenspringers"] = {
276087,
},
["Glyphe 'Wellenspringer'"] = {
276088,
},
["Mal der einfachen Fluggestalt"] = {
276120,
},
["Glyphe 'Einfache Fluggestalt'"] = {
276121,
},
["Aufgehende Sonne"] = {
276152,
},
["Zerklüftete Borke"] = {
276155,
},
["Ausrüstung anlegen"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["Wassersegen"] = {
276226,
},
["Trank der Wiederherstellung"] = {
276263,
},
["Kelseys Sprungstiefel"] = {
276421,
},
["Kelseys Wasserläufer"] = {
276442,
},
["Abyssische Rückstände entfernen"] = {
276654,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Leerenriss erschaffen"] = {
276689,
},
["Barriere einreißen"] = {
276769,
},
["Mystisches Fläschchen"] = {
276970,
},
["Mystischer Kessel"] = {
276972,
276976,
276977,
},
["Abscheuliche Essenz anbieten"] = {
277122,
},
["Späherbericht"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Insigne des Gladiators"] = {
277182,
345229,
},
["Abzeichen des Gladiators"] = {
277185,
345228,
},
["Emblem des Gladiators"] = {
277187,
345231,
357596,
},
["Behelfsmäßiger Sprengstoff"] = {
468988,
},
["Persönlicher Anker"] = {
277425,
},
["Baa'l"] = {
277461,
},
["Gegenmittel verabreichen"] = {
277546,
},
["Ensemble: Gewänder der Gezeitenweisen"] = {
277554,
311272,
},
["Haw'lis Chili"] = {
277572,
},
["Gefasst machen"] = {
277636,
},
["Unendlicher Zorn"] = {
277638,
},
["Seismische Welle"] = {
277639,
},
["Hereinbrechendes Chaos"] = {
277644,
},
["Ruhige Hand"] = {
277651,
},
["Blitzschnelle Krallen"] = {
277653,
},
["Glühende Schneise"] = {
277656,
},
["Überlaufende Küsten"] = {
277658,
},
["Eistunnel"] = {
277663,
},
["Niuzaos Segen"] = {
277665,
},
["Resonanz der Ahnen"] = {
277666,
},
["Schwall des Lebens"] = {
277667,
},
["Schneller Rundumtritt"] = {
277669,
},
["Synapsenschock"] = {
277671,
},
["Strahlende Inkandeszenz"] = {
277674,
},
["Gerechtfertigte Verteidigung"] = {
277675,
},
["Brigantenblitz"] = {
277676,
},
["Göttliches Recht"] = {
277678,
},
["Geschenk der Vergebung"] = {
277680,
},
["Ewiges Licht"] = {
277681,
},
["Boshafte Erscheinungen"] = {
277682,
},
["Wasserschlauch"] = {
430811,
},
["14. Geburtstag von WoW"] = {
277952,
},
["Spielzeugrüstungsset"] = {
277955,
277956,
},
["Hält eine Harpune"] = {
277962,
},
["Blutformer"] = {
278053,
},
["Raketenstiefel"] = {
456028,
},
["Titanische Agilität"] = {
278067,
},
["Titanische Überladung"] = {
382822,
},
["Mutierende Antikörperimpfung"] = {
278081,
},
["Entscheidende Expertise"] = {
278109,
},
["Spritze der blutübertragenen Schwäche"] = {
278112,
},
["Sturmstahlsäbel"] = {
278133,
},
["Frenetisches Korpuskel"] = {
278140,
},
["Systematische Regression"] = {
278152,
},
["Verbleibende Macht"] = {
278154,
},
["Xalzaix' Starren"] = {
278158,
},
["G'huuns bezwungenes Tentakel"] = {
278161,
},
["Borkenstacheln"] = {
278227,
},
["Wut des Waldlords"] = {
278231,
},
["Der angebissene Apfel"] = {
278234,
},
["Altvater Winters Ruhestein"] = {
278244,
},
["Klingenblattsturm"] = {
278248,
},
["Vogelsturm"] = {
278251,
},
["Vibroverstärkt"] = {
278260,
},
["Weisheit des Waldlords"] = {
278267,
},
["Krauloks Stärke"] = {
278287,
},
["Verfaulter Apfel"] = {
317252,
},
["Sog der Verdammnis"] = {
278317,
},
["Bluthass"] = {
278356,
},
["Überschäumende Wut"] = {
278364,
},
["Pechgetränkte Fackel"] = {
278367,
},
["Nachgeschärft"] = {
278376,
},
["Erhöhte Skrupellosigkeit"] = {
278831,
},
["Dunkle Intensität"] = {
278378,
},
["Seegewitter"] = {
278382,
},
["Peitschendes Gewitter"] = {
278383,
},
["Sturmbeschwörung"] = {
278385,
},
["Kaltherzige Instinkte"] = {
278389,
},
["Improvisierter Azeritdetektor"] = {
278411,
},
["Ewige Runenwaffe"] = {
278479,
},
["Killerfrost"] = {
278480,
},
["Entzündete Wunden"] = {
278482,
},
["Knochen der Verdammten"] = {
278484,
},
["Letzte Überraschung"] = {
278489,
},
["Durstige Klingen"] = {
278493,
},
["Sturmgleiter"] = {
278499,
},
["Augen voll Wut"] = {
278500,
},
["Kreis der Bindung"] = {
278502,
},
["Mondschrapnell"] = {
278507,
},
["Spritzende Schnitte"] = {
278509,
},
["Blutige Regeneration"] = {
278510,
},
["Mitternachtslachs"] = {
278512,
},
["Rudelalpha"] = {
278528,
},
["Schnellnachladen"] = {
278530,
},
["Überleben der Wildnis"] = {
278532,
},
["Aufdringlich nah"] = {
278533,
},
["Elektrisierender Funke"] = {
278536,
},
["Explosionsecho"] = {
278537,
},
["Doppeleinäscherung"] = {
278538,
},
["Flammende Gedanken"] = {
278539,
},
["Weißer Tod"] = {
278541,
},
["Ruhestein des kopflosen Reiters"] = {
278559,
},
["Niuzaos Training"] = {
278569,
},
["Schlüpfrige Fußarbeit"] = {
278571,
},
["Erhobene Geister"] = {
278576,
},
["Meridianschläge"] = {
278580,
},
["Gnade des Justiziars"] = {
278593,
},
["Anbrechender Morgen"] = {
278594,
},
["Segelnder Schild"] = {
278605,
},
["Inspirierender Tatendrang"] = {
278609,
},
["Unnachgiebiger Inquisitor"] = {
278617,
337297,
},
["Verächtliche Predigt"] = {
278629,
},
["Ausdauerndes Leuchten"] = {
278643,
},
["Wort der Besserung"] = {
278645,
},
["Spektralphönix"] = {
278656,
},
["Refrain des Wahnsinns"] = {
278661,
},
["Verborgenes Ersticken"] = {
278666,
},
["Verlorenes Paradies"] = {
278675,
},
["Der erste Tanz"] = {
278681,
},
["Naturgegebene Harmonie"] = {
278697,
},
["Ruf von Wa'mundi"] = {
278712,
},
["Sprudelnde Geister"] = {
278715,
},
["Plötzlicher Ausbruch"] = {
278721,
},
["Schreckliche Berufung"] = {
278727,
},
["Dämonischer Meteor"] = {
278737,
},
["Verbotenes Wissen"] = {
278738,
},
["Tobende Verwüstung"] = {
278747,
},
["Chaotisches Inferno"] = {
278748,
},
["Herr des Krieges"] = {
278752,
},
["Tollkühner Wirbel"] = {
278758,
},
["Herzlose Repressalien"] = {
278760,
},
["Eiserne Festung"] = {
278765,
},
["Großmeerrochen"] = {
278803,
},
["List des Löwen"] = {
278806,
},
["Anmut des Löwen"] = {
278815,
},
["Kälte der Runen"] = {
278859,
},
["Turbogetrieben"] = {
278864,
},
["Hilfspylon zum Aufziehen"] = {
278869,
},
["Zandalarita werfen"] = {
278872,
278879,
},
["Spektraler Schleier"] = {
278873,
},
["Leitfähige Antennen"] = {
278874,
},
["Giftiges Tentakel"] = {
278876,
},
["Summender Tau"] = {
278878,
},
["Sturm in der Flasche"] = {
278897,
},
["Glühwürmchenhinterleib"] = {
278903,
},
["Steinbrecherschuppe"] = {
278907,
},
["Pfeilmacherfedern"] = {
278908,
},
["Fein gezackter Zahn"] = {
278911,
},
["Leuchtenden Kugelfisch werfen"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Feuriger Pegasus"] = {
278966,
},
["Gischtqualle"] = {
278979,
},
["Verfluchte Vision"] = {
279058,
},
["Gnollzielfass"] = {
279063,
},
["Geisterhaftes Leckerli"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["Partytotem beschwören"] = {
279072,
},
["Diskoqualle"] = {
279073,
},
["Feuergrube von Akunda"] = {
279076,
},
["Läuternder Schwung"] = {
279078,
},
["Schädel des Reisenden"] = {
279083,
},
["Kleintierverbrennung"] = {
279092,
},
["Wühler"] = {
279129,
},
["Kampftrank der Intelligenz"] = {
279151,
279164,
},
["Kampftrank der Beweglichkeit"] = {
279152,
279161,
},
["Kampftrank der Stärke"] = {
279153,
279170,
},
["Kampftrank der Ausdauer"] = {
279154,
279167,
},
["Brutus"] = {
279171,
},
["Blutsport"] = {
279172,
},
["Abgrundaal"] = {
279205,
},
["Seebrisenhummel"] = {
279206,
},
["Falke von Korlach"] = {
279207,
},
["Drustvarferkel"] = {
279208,
},
["Rasendes Baumwollschwänzchen"] = {
279209,
},
["Gallenzahnhuscher"] = {
279210,
},
["Großschwingenara"] = {
279211,
},
["Mechanischer Präriehund"] = {
279212,
},
["Weidenwelpe"] = {
279213,
},
["Knöchelschnapper der Zandalari"] = {
279215,
},
["Blutschmauserlarve"] = {
279216,
},
["Der neugierige Tragg"] = {
279217,
},
["Klein Ben'fon"] = {
279218,
},
["Ranishuwinzling"] = {
279219,
},
["Spross von Jani"] = {
279220,
},
["Sumpfkröte"] = {
279221,
},
["Verfluchter Verhexer"] = {
279224,
},
["Sauroliskenjungtier"] = {
279225,
},
["Blaufalter"] = {
279226,
},
["Süßwasserzwicker"] = {
279227,
},
["Blutroter Frosch"] = {
279228,
},
["Muschelverkrusteter Einsiedlerkrebs"] = {
279230,
},
["Sandstachelwespe"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Fleischfressender Peitscher"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Silberseiten"] = {
279266,
},
["Bissig"] = {
279268,
},
["[DNT] Kill Credit"] = {
315139,
320384,
321418,
321730,
321733,
385080,
432324,
432325,
433943,
446511,
459811,
460383,
460413,
463245,
463261,
464466,
464625,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
468705,
474280,
1246148,
1273041,
1311702,
},
["[DNT] Cancel Aura"] = {
1235598,
},
["Brutosaurier mit Früchtebrot füttern"] = {
279312,
},
["+20 Ingenieurskunst von Kul Tiras"] = {
279347,
},
["Digitaler Assistent"] = {
279359,
},
["Störrischer Handschuh"] = {
279361,
},
["Sporonitbombe"] = {
279367,
},
["Azerittropfen"] = {
279365,
},
["Mechanischer Hüpfer"] = {
279368,
},
["Gigantarantula"] = {
279371,
},
["Königinnenkobra"] = {
279372,
},
["Rüstung der Vulperaraufboldin"] = {
279407,
},
["Schlachtbanner der Voldunai"] = {
279408,
},
["Schlachtmesser"] = {
279426,
},
["Verschollener Schnabelsaurus"] = {
279433,
},
["Kroggbaby"] = {
279435,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
},
["Durchstoß"] = {
315277,
315281,
315282,
},
["Sensenschlund des Eroberers"] = {
279454,
},
["Hochlandmustang"] = {
279456,
},
["Gezähmter Hochlandmustang"] = {
279457,
},
["Zwielichträcher"] = {
279466,
},
["Klippenhornspringer"] = {
279467,
},
["Qinshos ewiger Hund"] = {
279469,
},
["Fahles Terrorhorn"] = {
279474,
},
["Rückblende"] = {
279486,
},
["Netz-o-Matik 5000"] = {
279490,
},
["Blutnebel"] = {
279524,
},
["Wildes Fleischreißen"] = {
279527,
},
["Verflochtene Mähne"] = {
279552,
},
["Schneller Albinoraptor"] = {
279569,
},
["Schreckenszeckensauger"] = {
279576,
},
["Drehende Klingen"] = {
279581,
},
["Eselchen"] = {
279608,
},
["Schädelreißer"] = {
279611,
},
["Flauschiger Kriechling"] = {
279631,
},
["Schössling von Aldrus"] = {
279638,
},
["Lebhafter Geist"] = {
279642,
},
["Leerenzappler"] = {
279643,
},
["Titanenkügelchen"] = {
279657,
},
["Gnatz"] = {
279686,
},
["Laserpointer"] = {
279704,
},
["Cholerian"] = {
279723,
},
["Faulfeder"] = {
279724,
},
["Essenz der Beschwörung"] = {
279740,
279758,
279764,
279792,
},
["Schriftrolle des genüsslichen Rückrufs"] = {
279741,
},
["Innere Wahrheit"] = {
279742,
},
["Robomaus"] = {
279765,
},
["Hainpflege"] = {
279778,
},
["Knochenschleudern"] = {
279786,
},
["Eruptives Potenzial"] = {
279829,
},
["Tot stellen"] = {
279843,
1222737,
},
["Gletschereinschlag"] = {
279854,
},
["Anomaler Einschlag"] = {
279867,
},
["Düsterschwinge der Bleichborken"] = {
279868,
},
["Oberkommandant"] = {
279878,
},
["Schnelligkeit von Torga"] = {
279882,
},
["Handflächenschläge"] = {
279918,
},
["Erdenband"] = {
279926,
},
["Fozrukling"] = {
279929,
},
["Kreischling"] = {
279930,
},
["Kohlenpfannenkappe"] = {
279934,
},
["Faulbauch"] = {
279963,
},
["Geisterhafte Erscheinung"] = {
279977,
},
["Maske des Syndikats"] = {
279983,
},
["Magischen Spaßstein werfen"] = {
279989,
},
["Herz von Azeroth verstärken"] = {
300948,
},
["Herzbannfluch"] = {
279997,
},
["Ritual durchführen"] = {
413113,
417799,
},
["Drustseelenfänger"] = {
280007,
},
["Brutosaurier mit urzeitlicher Wassermelone füttern"] = {
280050,
},
["Brutosaurier mit Schlange am Spieß füttern"] = {
280051,
},
["Frostzorns Kühlbox"] = {
280053,
},
["Tiefgeschmiedeter Beschlag"] = {
280058,
},
["Schwarzfelsbeschlag"] = {
280059,
},
["Glückbringendes Rattenschnurrhaar"] = {
280064,
},
["Hasenpfote"] = {
280065,
},
["Flitzblitzcola"] = {
280070,
},
["Abwehrkräfte stärkender Müsliriegel"] = {
280071,
},
["Minzkaugummi"] = {
280073,
},
["\"Gesunde\" Chips"] = {
280074,
},
["Ungeschmiedete Rüstung"] = {
280080,
},
["Gong der Bleichborken"] = {
280084,
},
["Selbstgebautes Fernrohr"] = {
280091,
},
["Verfolgungsmarkierung"] = {
280114,
},
["Kovorkkostüm"] = {
280121,
},
["Molokmaskerade"] = {
280133,
},
["Feuerblitzgebräu"] = {
280134,
},
["Hummelbummel"] = {
280157,
},
["Minibelagerungsturm"] = {
280185,
},
["Minikriegsmaschine"] = {
280188,
},
["Spielzeugbelagerungsturm"] = {
280190,
},
["Spielzeugkriegsmaschine"] = {
280196,
},
["Hexenwurst"] = {
280276,
},
["Herzbannhexenwurst"] = {
280282,
},
["Dolch im Rücken"] = {
280284,
},
["Ritualtrommel von Oomgut"] = {
280308,
},
["Weidenwelpe herstellen"] = {
280310,
},
["Sonnenschuppenjungtier"] = {
280331,
},
["Blutsteintunnelgräber"] = {
280332,
},
["Schnaub"] = {
280333,
},
["Moschusflankenkälbchen"] = {
280334,
},
["Salzpanzerjungtier"] = {
280335,
},
["Kunchongjungtier"] = {
280336,
},
["Tiefenlichtgischtrenner"] = {
280337,
},
["Blutsauger der Voru'kar"] = {
280338,
},
["Donnernder Einschlag"] = {
280380,
},
["Blutritus"] = {
280407,
},
["Rudelansporn"] = {
280410,
},
["Wirbelnde Sande"] = {
280429,
},
["Archiv der Titanen"] = {
280555,
},
["Lasermatrix"] = {
280559,
},
["Ruhm im Kampf"] = {
280577,
},
["Vergeltungsfuror"] = {
280579,
},
["Geballte Macht"] = {
280580,
},
["Vereinter Wille"] = {
280581,
},
["Schlachtfeldfokus"] = {
280582,
},
["Sylvanas' Entschlossenheit"] = {
280598,
},
["Einzigartigkeit prüfen"] = {
280608,
352230,
},
["Federsprunghüpfer"] = {
280617,
},
["Aufgeblähter Blutschmauser"] = {
280618,
},
["Macht des Befreiers"] = {
280623,
},
["Letzte Gabe"] = {
280624,
},
["Gemeinsam stärker"] = {
280625,
},
["Vereint stehen"] = {
280626,
},
["Schlachtfeldpräzision"] = {
280627,
},
["Anduins Hingabe"] = {
280628,
},
["Kerze aus Schnurrbartwachs"] = {
280632,
},
["Kübelpanzer"] = {
280727,
},
["Lord Knips"] = {
280728,
},
["Rasende Teufelskralle"] = {
280729,
},
["Reinherzrenner"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Kriegsbanner des Helden von Orgrimmar"] = {
280827,
},
["Kriegsbanner des Champions von Sturmwind"] = {
280828,
},
["Prestigeträchtiger blutgeschmiedeter Renner"] = {
281044,
},
["Glorreiche Standarte"] = {
281194,
},
["Ogerbotschafter"] = {
281266,
},
["Troggverkleidung"] = {
281298,
},
["Den Ho-zen anhaben"] = {
281302,
},
["Toter Ho-zen"] = {
281303,
},
["Fan"] = {
281372,
},
["Teleport: Dazar'alor"] = {
289283,
},
["Prozessverbesserung"] = {
281543,
281797,
},
["Landois Prüfung"] = {
281544,
},
["Leyschocks großes Repositorium"] = {
281547,
},
["Hinzufügen"] = {
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Der Turm ohne Spitze"] = {
281613,
},
["Schnitt des Todes"] = {
281712,
},
["Meeresbrise"] = {
281723,
},
["Staubfinder des Käpt'ns"] = {
281725,
},
["Ankerkettengürtung"] = {
281726,
},
["Rastlosigkeit"] = {
281735,
},
["Handelswinde"] = {
281841,
},
["Test Pet"] = {
281878,
},
["Boshafter schwarzer Kriegssäbler"] = {
281887,
},
["Boshafter weißer Kriegssäbler"] = {
281888,
},
["Boshaftes weißes Knochenross"] = {
281889,
},
["Boshaftes schwarzes Knochenross"] = {
281890,
},
["Geheimer Fisch"] = {
281910,
},
["BUMM-O-MAT 9000"] = {
377680,
},
["Geschenk des Windes"] = {
288304,
},
["Infiltrieren"] = {
282119,
},
["Satinarmschienen des düsteren Kämpfers"] = {
282165,
282166,
},
["Satingürtel des düsteren Kämpfers"] = {
282169,
282170,
},
["Satinhose des düsteren Kämpfers"] = {
282176,
282177,
},
["Satinfäustlinge des düsteren Kämpfers"] = {
282192,
282193,
},
["Satinstiefel des düsteren Kämpfers"] = {
282195,
282196,
},
["Satinumhang des düsteren Kämpfers"] = {
282275,
282276,
},
["Bogen des düsteren Kämpfers"] = {
282278,
282281,
},
["Kettenarmschützer des düsteren Kämpfers"] = {
282288,
282289,
},
["Kettentaillenschutz des düsteren Kämpfers"] = {
282291,
282292,
},
["Kettengamaschen des düsteren Kämpfers"] = {
282303,
282305,
},
["Kettenstulpen des düsteren Kämpfers"] = {
282307,
282308,
},
["Kettentreter des düsteren Kämpfers"] = {
282310,
282311,
},
["Lederarmschützer des düsteren Kämpfers"] = {
282313,
282314,
},
["Ledertaillenschutz des düsteren Kämpfers"] = {
282319,
282320,
},
["Ledergamaschen des düsteren Kämpfers"] = {
282322,
282323,
},
["Lederstulpen des düsteren Kämpfers"] = {
282325,
282326,
},
["Ledertreter des düsteren Kämpfers"] = {
282328,
282329,
},
["Intuitionsstab des düsteren Kämpfers"] = {
282344,
282345,
},
["Bombenbot mit kurzer Lunte beschwören"] = {
282460,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Zeitheilung"] = {
282473,
},
["Üb3r-aufgemotzte Zielattrappe beschwören"] = {
282485,
},
["Üb3rwächt3r Mk. X8.0 beschwören"] = {
282519,
},
["Erfindet!"] = {
298196,
298221,
},
["Streitross von Kul Tiras"] = {
282682,
},
["Umbralhülle"] = {
295271,
},
["Iwens Verzauberungsrute"] = {
282748,
287494,
},
["Obhut der Tiefe"] = {
292650,
},
["Nagahaut"] = {
298441,
298442,
300789,
},
["Platinpanzerung"] = {
299869,
},
["Geätztes Gefäß des düsteren Kämpfers"] = {
282804,
282805,
},
["Diskombobulator des düsteren Kämpfers"] = {
282807,
282808,
},
["Sturmstahlvernichter des düsteren Kämpfers"] = {
282810,
282811,
},
["Zauberszepter des düsteren Kämpfers"] = {
282855,
282857,
},
["Stangenwaffe des düsteren Kämpfers"] = {
282860,
282861,
},
["Zorn des düsteren Kämpfers"] = {
282863,
282864,
},
["Zauberklinge des düsteren Kämpfers"] = {
282866,
282867,
},
["Deckstampfer des düsteren Kämpfers"] = {
282869,
282870,
},
["Entersäbel des düsteren Kämpfers"] = {
282872,
282873,
},
["Schild des düsteren Kämpfers"] = {
282878,
282879,
},
["Plattenarmschützer des düsteren Kämpfers"] = {
283237,
283238,
},
["Beispiel"] = {
282930,
},
["Üb3r-Modul: Zielattrappe"] = {
283094,
},
["Üb3r-Modul: Bombenbots mit kurzer Lunte"] = {
283098,
},
["Üb3r-Modul: Wächt3r Mk. X8.0"] = {
283100,
},
["Dreizackkopfstück"] = {
283101,
},
["Dreizackschaft"] = {
283102,
},
["Plattentaillenschutz des düsteren Kämpfers"] = {
283240,
283241,
},
["Plattenbeinschützer des düsteren Kämpfers"] = {
283243,
283244,
},
["Plattenstulpen des düsteren Kämpfers"] = {
283247,
283248,
},
["Plattenstiefel des düsteren Kämpfers"] = {
283250,
283251,
},
["Schild aufstellen"] = {
283455,
291486,
},
["Bernsteinsamenbrötchen werfen"] = {
283511,
},
["Ballonpferd"] = {
283740,
},
["Ballonmurloc"] = {
283741,
},
["Ballonwolf"] = {
283744,
},
["Rhan'kas Fluchtplan"] = {
283910,
},
["Weinglas"] = {
1264653,
},
["Bwonsamdis Handel"] = {
288186,
},
["Vertrag: 7. Legion"] = {
284275,
284293,
284294,
},
["Vertrag: Die Eidgebundenen"] = {
284277,
284296,
284297,
},
["Akundas Worte"] = {
284357,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Außenposten zurückerobern"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["N'Zoths Geschenk"] = {
295689,
},
["Verstärkte Tiefseebundhosen"] = {
285085,
},
["Verstärkte Tiefseehandschuhe"] = {
285086,
},
["Verstärkte Nebelschuppenstiefel"] = {
285087,
},
["Verstärkte Nebelschuppenbeinschützer"] = {
285088,
},
["Verstärkte Sturmstahlgürtung"] = {
285089,
},
["Verstärkte Sturmstahlbeinschützer"] = {
285090,
},
["Verstärkte Sturmstiefel"] = {
285091,
},
["Verstärkte Sturmgamaschen"] = {
285092,
},
["Getemperte Tiefseebundhosen"] = {
285093,
},
["Getemperte Tiefseehandschuhe"] = {
285094,
},
["Getemperte Nebelschuppenstiefel"] = {
285095,
},
["Getemperte Nebelschuppenbeinschützer"] = {
285096,
},
["Getemperte Sturmstahlgürtung"] = {
285097,
},
["Getemperte Sturmstahlbeinschützer"] = {
285098,
},
["Getemperte Sturmstiefel"] = {
285099,
},
["Getemperte Sturmgamaschen"] = {
285100,
},
["Trank der Vermenschlichung"] = {
285343,
},
["T-Shirt-Enthusiast"] = {
285357,
},
["Ruhestein des Mondältesten"] = {
285362,
},
["Q. Pidos herziger Ruhestein"] = {
285424,
},
["Donnerstoß"] = {
285469,
},
["Gefrorener Schwall"] = {
285471,
},
["Wildheit der Skrog"] = {
285482,
},
["Macht des Schwarzschlunds"] = {
285489,
},
["Mondgestreift"] = {
285495,
},
["Gurubashistolz"] = {
285499,
},
["Blaues Drachenkopfkostüm"] = {
285519,
},
["Grünes Drachenkopfkostüm"] = {
285520,
},
["Blaues Drachenkörperkostüm"] = {
285521,
},
["Grünes Drachenkörperkostüm"] = {
285522,
},
["Blaues Drachenschwanzkostüm"] = {
285523,
},
["Grünes Drachenschwanzkostüm"] = {
285524,
},
["Ätzende Galle"] = {
1292185,
},
["Vantusrune: Schlacht von Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Verzauberte Tikimaske"] = {
285644,
},
["Scharlachheringsköder"] = {
285706,
},
["Splitter von Vesara"] = {
285730,
},
["Hervorlocken"] = {
331998,
},
["Apply Equipment"] = {
285842,
},
["Rotkammtarantel"] = {
285843,
},
["Außenpostenausbau"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Vantusrune: Tiegel der Stürme"] = {
285902,
285925,
285926,
285927,
},
["Magenbitter"] = {
285958,
},
["Ruhestein des Nobelgärtners"] = {
286031,
},
["Replizierende Schatten"] = {
286121,
},
["Kalibrieren"] = {
286178,
},
["Großmachen"] = {
286559,
},
["Erlass des Lichts"] = {
286229,
},
["Abgenutzter Umhang"] = {
286277,
},
["Ruhestein des Feuerschluckers"] = {
286331,
},
["Schutzwall des Gladiators"] = {
286341,
},
["Verhängnis des Gladiators"] = {
286349,
305251,
305252,
},
["Ruhestein des Braufestfeiernden"] = {
286353,
},
["Himmlische Macht"] = {
286390,
},
["Interdimensionales Haustierportal"] = {
286438,
},
["Mechantel"] = {
286472,
286478,
286514,
},
["Feders"] = {
286474,
},
["Kleinwüchsige Donnerechse"] = {
286482,
},
["Spross von Pa'ku"] = {
286483,
},
["Spross von Krag'wa"] = {
286484,
},
["Nichts Persönliches"] = {
286573,
},
["Mechanische Kakerlake"] = {
286574,
},
["Lepraratte"] = {
286576,
},
["Alarm-o-Köter"] = {
286582,
},
["Chi-Jis Tanz"] = {
286585,
},
["Minispinnenpanzer"] = {
286790,
},
["Höllische Ketten"] = {
286832,
},
["Weidengespenst"] = {
286837,
},
["Resonanzfokus"] = {
374543,
},
["L3B-3ND-1G3 bionische Zweistärkenbrille"] = {
286865,
},
["Aufgeladene L3B-3ND-1G3 bionische Zweistärkenbrille"] = {
286866,
},
["L3B-3ND-1G3 zahnradgetriebene Schutzbrille"] = {
286868,
},
["Aufgeladene L3B-3ND-1G3 zahnradgetriebene Schutzbrille"] = {
286869,
},
["L3B-3ND-1G3 orthogonale Optik"] = {
286871,
},
["Aufgeladene L3B-3ND-1G3 orthogonale Optik"] = {
286872,
},
["L3B-3ND-1G3 synthetische Augengläser"] = {
286874,
},
["Aufgeladene L3B-3ND-1G3 synthetische Augengläser"] = {
286875,
},
["Lebendiger Alchemistenstein"] = {
286922,
},
["Ewiger Alchemistenstein"] = {
286923,
},
["Tektonischer Donner"] = {
286949,
},
["Schmuggler"] = {
287028,
287113,
},
["Rediskombobulator"] = {
287052,
},
["Xuens Zorn"] = {
287055,
440837,
},
["Unheilvolle Anrufung"] = {
287059,
},
["Pfeife der Bürgerwehr"] = {
287080,
},
["Fatale Folgen"] = {
287093,
},
["Notreparatur"] = {
291077,
},
["Rechtschaffene Überzeugung"] = {
287126,
},
["Frühe Ernte"] = {
287251,
},
["Lichtschimmer"] = {
287268,
},
["Entrüstung des Frostwelpen"] = {
287283,
},
["Manakristall gesammelt"] = {
287287,
},
["Macht der Fluten"] = {
287300,
},
["Versprechen der Rettung"] = {
287336,
},
["Plötzliche Offenbarung"] = {
287355,
},
["Bastion der Macht"] = {
287377,
},
["Trank des offenbarenden Auges"] = {
287443,
287448,
287449,
},
["Elunes Schatten"] = {
287467,
},
["Sprengstoffbündel"] = {
290190,
},
["Umhüllender Schutz"] = {
287568,
287603,
},
["Bollwerk der Urtume"] = {
287604,
},
["Azeritvakuumierer"] = {
287634,
},
["Apothekermixtur"] = {
287631,
},
["Chaossplitter"] = {
287637,
},
["Echoklingen"] = {
287649,
},
["Für den Blutgott!"] = {
287688,
},
["Souveräne Strategie"] = {
287699,
},
["Schnellende Schüsse"] = {
287707,
336867,
},
["Todeswehr"] = {
287717,
},
["Himmlischer Schutz"] = {
287729,
},
["Donneraans Zorn"] = {
287768,
},
["Arkanpulsar"] = {
287773,
},
["Antiker Ankhtalisman"] = {
287774,
},
["Alleskönner"] = {
287803,
},
["Behelfsmäßige Handkanone benutzen"] = {
287816,
},
["Kampf oder Flucht"] = {
287818,
304116,
},
["Gedankenschrecken"] = {
287822,
},
["Geheimer Aufguss"] = {
287829,
},
["Bwonsamdis Pakt"] = {
364915,
},
["P.O.W.E.R. aktiviert"] = {
287915,
},
["Oszillierende Überladung"] = {
287917,
},
["Salbe der Natur"] = {
287938,
},
["Flitzi"] = {
287997,
},
["Spiegel des geteilten Schicksals"] = {
287999,
},
["Trecker"] = {
288006,
},
["Tanzil"] = {
288009,
},
["Diamantbarriere"] = {
288034,
},
["Wildbeerenbrot"] = {
288029,
},
["Würziges Steak mit Kartoffeln"] = {
288033,
},
["Wogender Elementar"] = {
288046,
},
["Stattlicher Papagei"] = {
288054,
},
["Ungezügelte Wildheit"] = {
288056,
},
["Kalter Stahl, heißes Blut"] = {
288080,
},
["Schnelle Auffassungsgabe"] = {
288121,
},
["R.A.G.E."] = {
288173,
},
["Schlüsselsteinstufe festlegen: 14"] = {
288227,
},
["Schlüsselsteinstufe festlegen: 13"] = {
288228,
},
["Schlüsselsteinstufe festlegen: 12"] = {
288229,
},
["Schlüsselsteinstufe festlegen: 11"] = {
288230,
},
["Schlüsselsteinstufe festlegen: 10"] = {
288231,
},
["Schlüsselsteinkarte festlegen: Atal'Dazar"] = {
288235,
},
["Schlüsselsteinkarte festlegen: Freihafen"] = {
288237,
},
["Schlüsselsteinkarte festlegen: Königsruh"] = {
288239,
},
["Schlüsselsteinkarte festlegen: Schrein des Sturms"] = {
288241,
},
["Schlüsselsteinkarte festlegen: Belagerung von Boralus"] = {
288242,
},
["Schlüsselsteinkarte festlegen: Tempel von Sethraliss"] = {
288243,
},
["Schlüsselsteinkarte festlegen: Das RIESENFLÖZ!!"] = {
288244,
},
["Schlüsselsteinkarte festlegen: Der Tiefenpfuhl"] = {
288246,
},
["Schlüsselsteinkarte festlegen: Tol Dagor"] = {
288247,
},
["Schlüsselsteinkarte festlegen: Kronsteiganwesen"] = {
288248,
},
["Schlüsselsteinaffix hinzufügen: Befallen"] = {
288250,
411014,
},
["Anrufung von Yu'lon"] = {
289521,
},
["Kimbuls messerscharfe Kralle"] = {
288328,
},
["Magus der Toten"] = {
288417,
},
["Schwarzpranke"] = {
288438,
},
["Gunst der Stunde"] = {
288452,
},
["Wächtereule der Dunkelküste"] = {
288486,
},
["Schimäre des Eschentals"] = {
288495,
},
["Verängstigter Kodo"] = {
288499,
},
["Umbrabrauner Nachtsäbler"] = {
288503,
},
["Nachtsäbler der Kaldorei"] = {
288505,
},
["Goldbrauner Nachtsäbler"] = {
288506,
},
["Ravasaurierfressen"] = {
288515,
},
["Magisches Leben"] = {
288555,
},
["Primitive Intuition"] = {
288570,
},
["Cyclarus' Böe"] = {
288582,
},
["Blauer Sumpfhüpfer"] = {
288587,
},
["Gelber Sumpfhüpfer"] = {
288589,
},
["Detektiv Ray"] = {
288592,
},
["Wassertröpfchen von Hydrath"] = {
288595,
},
["Ewig brennender Treant"] = {
288597,
},
["Leerenqualle"] = {
288598,
},
["Zur'aj der Erschöpfte"] = {
288600,
},
["Späherkarte der 7. Legion"] = {
288601,
},
["Späherkarte der Eidgebundenen"] = {
288602,
},
["Glanz der Morgendämmerung"] = {
288634,
},
["Salzwasserseepferdchen"] = {
288711,
},
["Steinhauturhorn"] = {
288712,
},
["Blutrünstige Unheilschwinge"] = {
288714,
},
["Blutgesättigter Jäger"] = {
288720,
},
["Inseldonnerschuppe"] = {
288721,
},
["Auferstandene Stute"] = {
288722,
},
["Rubinpanzerkrolusk"] = {
288735,
},
["Azurpanzerkrolusk"] = {
288736,
},
["Mondpriesterinnensäbler"] = {
288740,
},
["Verlockende Macht"] = {
288749,
},
["Chaotische Verwandlung"] = {
288754,
},
["Wellenbrett aus Knorrholz"] = {
288758,
},
["Verbundene Seelen"] = {
288802,
},
["Blutige Runenklinge"] = {
289339,
},
["Meerahs Jukebox"] = {
288851,
},
["Steinhautbaby"] = {
288867,
},
["Lederschwingenkreischer"] = {
288868,
},
["Faulender Ghul"] = {
288870,
},
["Nadelpfeiljunges"] = {
288875,
},
["Stunde der Ernte"] = {
288878,
},
["Schattenfederküken"] = {
288889,
},
["Albinodämmerungswächter"] = {
288890,
},
["Feuerstachelbrummer"] = {
288895,
},
["Baron von Wuffhausen"] = {
288901,
},
["Zungenwatscher"] = {
288910,
},
["Krätzel"] = {
288914,
},
["Donnerschuppenwelpling"] = {
288916,
},
["Blutroter Oktopus"] = {
288919,
},
["Tückischer Pakt"] = {
288953,
},
["Blutgetränkter Foliant des dunklen Flüsterns"] = {
288956,
},
["Perfektes Chaos"] = {
288973,
},
["G.M.O.D."] = {
289083,
},
["Windschnitter von Dazar'alor"] = {
289101,
},
["Machtgetränkter Krakenaugenring"] = {
289174,
},
["Verzierter Krakenaugenring"] = {
289175,
},
["Lebendiger Krakenaugenring"] = {
289180,
},
["Ewiger Krakenaugenring"] = {
289181,
},
["Ersatzgugel der Dunklen Waldläufer"] = {
291148,
},
["Tang'thargas"] = {
289209,
},
["Geistheiler: Brynja"] = {
289277,
},
["RPPM Debug 1"] = {
289281,
},
["RPPM Debug 2"] = {
289285,
},
["RPPM Debug 3"] = {
289287,
},
["RPPM Debug 4"] = {
289289,
},
["Glyphe 'Gezeiten'"] = {
289312,
289313,
},
["Wildheitsanfall"] = {
289314,
},
["Fluchtstrategie"] = {
289322,
},
["Knatschige Krabbe"] = {
289330,
},
["Handanker"] = {
289337,
},
["Glyphe 'Sturmwacht'"] = {
289356,
},
["Sturmwacht"] = {
289354,
},
["Nachtgehüllter Beobachter"] = {
289359,
},
["Pandemische Beschwörung"] = {
289364,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Echo von Elune"] = {
289474,
},
["Strahlender Glanz"] = {
289522,
},
["Ewige Kälte"] = {
289525,
},
["Spieluhr der Prachtmeers"] = {
289531,
},
["Frühstücksbuffet des Goldhauers"] = {
289533,
},
["Schüssel mit leuchtenden Kugelfischen"] = {
289536,
},
["Eisiger Gezeitensturm"] = {
289555,
},
["Neu zusammengebauter Gorillabot"] = {
289604,
},
["Neu zusammengebaute Mechanospinne"] = {
289605,
},
["Albatrosküken"] = {
289606,
},
["Blutrotes Fledermausjunges"] = {
289622,
},
["Kobaltblauer Rabe"] = {
289629,
},
["Violetter Abgrundaal"] = {
289633,
},
["Bruce"] = {
289639,
},
["Mechanospinne zusammenbauen"] = {
289815,
},
["Gorillabot zusammenbauen"] = {
289816,
},
["Seuchenbomber"] = {
289887,
},
["Glevenwerfer"] = {
289888,
},
["Destillat der zehn Länder"] = {
289982,
},
["Ursprüngliche Verzauberung"] = {
290028,
},
["Dämmerpulver"] = {
290031,
},
["Hymne des Eifers"] = {
290032,
},
["Anstachelnder Klang"] = {
290033,
},
["Tintensog"] = {
290118,
},
["Juwel entfernen"] = {
290119,
},
["Licht bündeln"] = {
290120,
},
["Üb3r-Konstruktion"] = {
290121,
},
["Sylverischer Träumer"] = {
290132,
},
["Fuchsfamiliar"] = {
290133,
},
["Hogrus, das Schwein des Glücks"] = {
290134,
},
["Feuerwerk \"Macht der Horde\""] = {
290151,
},
["Feuerwerk \"Löwenstolz\""] = {
290152,
},
["Astraler Transmorpher"] = {
290154,
},
["Entgiftete Seuchengranate"] = {
290225,
},
["Münzprägung"] = {
290234,
},
["Expertise des Hochtüftlers"] = {
290240,
},
["Goldpfad"] = {
290243,
},
["Licht des Meeres"] = {
290249,
},
["Mechpilot"] = {
290255,
},
["Hochgeborenenandenken"] = {
290280,
},
["Wunderschwinge 2.0"] = {
290328,
},
["Edelstein herausbrechen"] = {
290333,
},
["Vorgeschmack des Sieges"] = {
292137,
},
["Dämmerlichtbernstein"] = {
290364,
},
["Saphir der Brillanz"] = {
290365,
},
["Smaragd der Erquickung"] = {
290367,
},
["Diamant der Stärkung"] = {
290370,
},
["Sterntopas"] = {
290371,
},
["Blitzfunkelnder Turmalin"] = {
290372,
},
["Blutwurst aus Boralus"] = {
290472,
290473,
},
["Verzauberndes Teeservice"] = {
290483,
},
["Panzerspiel der Meister"] = {
290618,
},
["Azeritraketenzünder"] = {
290627,
},
["Schwert erhalten"] = {
292237,
},
["Unterstützendes Kriegsbanner"] = {
290636,
},
["Goldenes Leuchten"] = {
455486,
},
["Lufteinheit R-21/X"] = {
290718,
},
["Machtgetränkter Alchemistenstein"] = {
291085,
},
["Verzierter Alchemistenstein"] = {
291086,
},
["Verzierte synthetische Augengläser"] = {
291090,
},
["Verzierte zahnradgetriebene Schutzbrille"] = {
291092,
},
["Verzierte bionische Zweistärkenbrille"] = {
291094,
},
["Verzierte orthogonale Optik"] = {
291096,
},
["Herr Krabbs"] = {
291203,
},
["Schnabelbert"] = {
291214,
},
["Fröschli"] = {
291215,
},
["Sauri"] = {
291223,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Feuerroter Salzstein"] = {
291301,
},
["Goldgelber Salzstein"] = {
291304,
},
["Jadegrüner Salzstein"] = {
291305,
},
["Azurblauer Salzstein"] = {
291309,
},
["Violetter Salzstein"] = {
291310,
},
["Geweihtes Gefäß des Geistwandlers"] = {
291371,
},
["Erhellen"] = {
291372,
303992,
},
["Warlords Timewalking Marker"] = {
295950,
},
["Rostiger Mechanokrabbler"] = {
291492,
},
["Verlorener Geist"] = {
291515,
},
["Komet"] = {
291517,
},
["Schrottfalle"] = {
291552,
378041,
},
["Baoh-Xi"] = {
291533,
},
["Azurwindsucher"] = {
291537,
},
["Entfesselter Wellenrochen"] = {
291538,
},
["Geist des Quells"] = {
291547,
},
["Schwarmling der Kor'thik"] = {
291548,
},
["Bernscheinstecher"] = {
291549,
},
["Brut von Garalon"] = {
291553,
},
["Gefräßiger Stolzling"] = {
291560,
},
["Freude"] = {
291561,
},
["Neu verzaubern"] = {
291620,
},
["Mechanoleckerli werfen"] = {
291863,
},
["EMP-Ladung"] = {
291961,
},
["Extrem sicherer Transporter: Mechagon"] = {
291981,
},
["Schmierfettfalle"] = {
292061,
},
["Klarsicht"] = {
420845,
},
["Tigertang"] = {
292187,
},
["Ankoanischer Wellenrochen"] = {
292407,
},
["Felsblüte"] = {
292408,
},
["Schlangenkuss"] = {
292409,
},
["Königsrose"] = {
292410,
},
["Azsharirochen"] = {
292419,
},
["Schlammwurz"] = {
292423,
},
["Seeblatt"] = {
292424,
},
["Gezeitenblume"] = {
292425,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Sturmnimbus"] = {
295812,
},
["Formen"] = {
444278,
},
["Schlägel der donnernden Häute"] = {
292677,
292686,
293076,
},
["Ein Stich zur rechten Zeit - Delormis Synchronfaden"] = {
292767,
},
["Synchronfaden"] = {
292946,
},
["Azeroths unsterbliches Geschenk"] = {
294951,
298278,
298279,
298280,
},
["Obleronausdauer"] = {
293025,
298370,
298383,
},
["Obleronausdauer x2"] = {
293026,
},
["Unnachgiebiger Schutz"] = {
299538,
299539,
299540,
299541,
},
["Invokation der Lebensbinderin"] = {
299510,
299511,
299512,
299513,
},
["Urteil von Mechagon"] = {
301013,
},
["Prismatische Hypnose"] = {
293404,
},
["Fischgestank"] = {
293511,
},
["Silas' Transportstein"] = {
293642,
},
["Fischfinderbrille"] = {
293671,
},
["Silas' Phiole der steten Genesung"] = {
293795,
},
["Glyphe der Dalaranbrillanz"] = {
293801,
},
["Übertakten"] = {
446764,
},
["Silas' Trank des Wohlstands"] = {
293945,
293946,
},
["Spieluhr des Suchers"] = {
294001,
},
["Wütend!"] = {
351211,
},
["Königlicher Schnappdrache"] = {
294038,
},
["Schnapprückenkrabbler"] = {
294039,
},
["Stein der Elemente"] = {
294117,
},
["Mechanokatze X-995"] = {
294143,
},
["Obsidianweltenbrecher"] = {
294197,
},
["Entgiftende Phiole"] = {
294202,
},
["Klein Nefarian"] = {
294206,
},
["Klingeling"] = {
294211,
},
["Dottie"] = {
294231,
},
["Schockfleisch"] = {
294253,
},
["Aufgeladener Funkenstein"] = {
294254,
},
["Eisenrückenprotokoll"] = {
294255,
},
["Gummiball"] = {
294256,
},
["Voltstofffez"] = {
294257,
},
["Schleimiger Seeschnegel"] = {
294274,
},
["Schleimiger Otter"] = {
294275,
},
["Schleimiger Oktopus"] = {
294276,
},
["Schleimiger Fangzahn"] = {
294277,
},
["Schleimiger Aal"] = {
294278,
},
["Schleimiger Dunkeljäger"] = {
294279,
},
["Schleimiger Einsiedlerkrebs"] = {
294280,
},
["Geheime Gewürze"] = {
295694,
298397,
},
["Splitter eintauchen"] = {
294350,
},
["Uralter Taurentalisman"] = {
294378,
},
["Gleiter der Allianz"] = {
294383,
},
["Gleiter der Horde"] = {
294384,
},
["G99.99-Landhai"] = {
302861,
},
["Aufblähendes Futter"] = {
294422,
298372,
},
["Sinkende Qualität"] = {
294462,
},
["Sägeblatt ausgerüstet"] = {
294703,
},
["Ensemble: Kluft der Kampfgilde"] = {
294522,
294523,
},
["Eisenhauer des Abrichters"] = {
294568,
},
["Kriegswolf des Abrichters"] = {
294569,
},
["Obleronstacheln"] = {
294578,
298363,
298379,
},
["Obleronstacheln x2"] = {
294587,
},
["Obleronstacheln x3"] = {
294588,
},
["Obleronwinde"] = {
294592,
298368,
298381,
},
["Obleronwinde x2"] = {
294593,
},
["Obleronwinde x3"] = {
294594,
},
["Oblerontalisman"] = {
294597,
298369,
298382,
},
["Oblerontalisman x2"] = {
294600,
},
["Oblerontalisman x3"] = {
294601,
},
["Obleronephemera"] = {
294602,
298371,
298384,
},
["Obleronephemera x2"] = {
294603,
},
["Oblerontoxin"] = {
294609,
298365,
298380,
},
["Oblerontoxin x2"] = {
294610,
},
["Kampfgildenheiltrank der Küste"] = {
294622,
},
["Kampfgildentrank der Beweglichkeit"] = {
294625,
},
["Kampfgildentrank der Stärke"] = {
294626,
},
["Kampfgildentrank der Intelligenz"] = {
294627,
},
["Avatar des Blutvergießens"] = {
294632,
},
["Avatar der Vergessenheit"] = {
294633,
},
["Avatar der Blutwache"] = {
294634,
},
["Belobigung der ausgestoßenen Arakkoa"] = {
294666,
},
["Belobigung des Ordens der Erwachten"] = {
294671,
},
["Belobigung der Werterhaltungsgesellschaft des Dampfdruckkartells"] = {
294675,
},
["Belobigung der Säbelzahnpirscher"] = {
294678,
},
["Belobigung der Frostwolforcs"] = {
294680,
},
["Murlocsocke sauber machen"] = {
294692,
},
["Belobigung des Exarchenrats"] = {
294702,
},
["Belobigung der Orcs des Lachenden Schädels"] = {
294704,
},
["Belobigung der Sha'tarverteidigung"] = {
294705,
},
["Furz"] = {
294717,
},
["Plattenstiefel des berüchtigten Kämpfers"] = {
294749,
294750,
},
["Plattenstulpen des berüchtigten Kämpfers"] = {
294752,
294753,
},
["Plattenschienbeinschützer des berüchtigten Kämpfers"] = {
294755,
294756,
},
["Schild des berüchtigten Kämpfers"] = {
294758,
294759,
},
["Plattentaillenschutz des berüchtigten Kämpfers"] = {
294761,
294762,
},
["Plattenarmschützer des berüchtigten Kämpfers"] = {
294764,
294765,
},
["Entersäbel des berüchtigten Kämpfers"] = {
294767,
294768,
},
["Deckstampfer des berüchtigten Kämpfers"] = {
294770,
294771,
},
["Zauberklinge des berüchtigten Kämpfers"] = {
294773,
294774,
},
["Zorn des berüchtigten Kämpfers"] = {
294776,
294777,
},
["Stangenwaffe des berüchtigten Kämpfers"] = {
294779,
294780,
},
["Zauberszepter des berüchtigten Kämpfers"] = {
294782,
294783,
},
["Diskombobulator des berüchtigten Kämpfers"] = {
294785,
294786,
},
["Sturmstahlvernichter des berüchtigten Kämpfers"] = {
294788,
294789,
},
["Geätztes Gefäß des berüchtigten Kämpfers"] = {
294791,
294792,
},
["Intuitionsstab des berüchtigten Kämpfers"] = {
294794,
294795,
},
["Ledertreter des berüchtigten Kämpfers"] = {
294797,
294798,
},
["Lederstulpen des berüchtigten Kämpfers"] = {
294800,
294801,
},
["Ledergamaschen des berüchtigten Kämpfers"] = {
294803,
294804,
},
["Ledertaillenschutz des berüchtigten Kämpfers"] = {
294806,
294807,
},
["Lederarmschützer des berüchtigten Kämpfers"] = {
294809,
294810,
},
["Kettentreter des berüchtigten Kämpfers"] = {
294812,
294813,
},
["Kettenstulpen des berüchtigten Kämpfers"] = {
294815,
294816,
},
["Kettengamaschen des berüchtigten Kämpfers"] = {
294818,
294819,
},
["Kettentaillenschutz des berüchtigten Kämpfers"] = {
294821,
294822,
},
["Kettenarmschützer des berüchtigten Kämpfers"] = {
294824,
294825,
},
["Bogen des berüchtigten Kämpfers"] = {
294827,
294828,
},
["Satinumhang des berüchtigten Kämpfers"] = {
294830,
294831,
},
["Satinstiefel des berüchtigten Kämpfers"] = {
294833,
294834,
},
["Satinfäustlinge des berüchtigten Kämpfers"] = {
294836,
294837,
},
["Satinhose des berüchtigten Kämpfers"] = {
294839,
294840,
},
["Satingürtel des berüchtigten Kämpfers"] = {
294842,
294843,
},
["Satinarmschienen des berüchtigten Kämpfers"] = {
294845,
294846,
},
["Gespräch auslösen"] = {
294854,
},
["Sphäre der Unterdrückung"] = {
298292,
298418,
298419,
298420,
},
["Instabile Manaperle"] = {
294930,
},
["Unterseeantriebsmotor"] = {
294985,
},
["Quallengelee"] = {
294994,
},
["Apexisfokuskristall"] = {
295017,
},
["Teufelsverderbtes Gefäß"] = {
295042,
},
["Hyperkomprimierten Ozean beschwören"] = {
295044,
},
["Berührung des Ewigwährenden"] = {
298412,
298414,
298415,
298416,
},
["Erhöhtes Phantasma"] = {
295070,
},
["Erhebliches Phantasma"] = {
295071,
},
["Trank der Schattensicht"] = {
307196,
},
["Belobigung von Vol'jins Kopfjägern"] = {
295101,
},
["Belobigung der Hand des Propheten"] = {
295102,
},
["Klaftervitalität"] = {
295131,
},
["Säubernder Schwall"] = {
295133,
},
["Tiefschreiter"] = {
295154,
},
["Resonanz der Weltader"] = {
295160,
295186,
295208,
295209,
298606,
298607,
298609,
298611,
},
["Leerenumarmung"] = {
295174,
},
["Boshaftes Band"] = {
295175,
},
["Schlundrattengeschirr"] = {
342780,
},
["Unsterblicher Pakt"] = {
295193,
295198,
},
["Essenz der Fokussierungsiris"] = {
298618,
298620,
298621,
298623,
},
["Ertränkende Flut"] = {
295254,
},
["Schrottgranate"] = {
295294,
},
["Reinigungsprotokoll"] = {
299316,
299317,
299318,
299320,
},
["Kollabierte Psyche"] = {
344662,
},
["Eisenbewehrte Frostklaue"] = {
295386,
},
["Blutflankenstürmer"] = {
295387,
},
["Speer des Vergessens"] = {
295391,
},
["Unagispieß"] = {
295402,
303788,
},
["Tückische Gabe"] = {
295501,
295508,
295513,
},
["Schutz des Seefahrers"] = {
295411,
296456,
},
["Ungezügelte Qualen"] = {
295427,
},
["Vergängliche Lebenskraft"] = {
295430,
},
["Willkürliches Verschlingen"] = {
295440,
295962,
},
["Phantomschmerz"] = {
295446,
},
["Ensemble: Rüstung des unvergänglichen Pfades"] = {
295447,
},
["Ensemble: Kettenpanzer der zeitlosen Jagd"] = {
295464,
},
["Ensemble: Ruhelose traumgebundene Schlachtrüstung"] = {
295471,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Hatis Reinigungstuch"] = {
295523,
},
["Ensemble: Besinnliches Geistbinderornat"] = {
295589,
},
["Tiefenkorallensamen"] = {
295610,
},
["Schild anlegen"] = {
295646,
},
["Handschuhe anlegen"] = {
295662,
},
["Goldenes Idol"] = {
295732,
},
["Kondensierte Lebenskraft"] = {
299312,
299313,
299314,
299315,
},
["Abgeworfener Panzer"] = {
295858,
},
["Lektion des Scharfsehers"] = {
295948,
},
["Zerfallende Aegis"] = {
295963,
298391,
},
["Seltsames Miasma"] = {
295965,
298393,
},
["Echo von Azeroth"] = {
295978,
},
["Kill Credit: Chum collected"] = {
295996,
},
["Die unerschöpfliche Flut"] = {
299514,
299515,
299516,
299517,
},
["Kunstwerk der Zeit"] = {
299506,
299507,
299508,
299509,
},
["Smaragdermächtigung"] = {
296126,
},
["Der Quell des Seins"] = {
299524,
299526,
299527,
299528,
},
["Metallsammler für seltenes Metall"] = {
296137,
},
["Osmenitflöz"] = {
296144,
},
["Osmenitvorkommen"] = {
296148,
},
["Beere werfen"] = {
1249627,
},
["Engelsschuppenschimmer"] = {
296206,
},
["Vitalitätsverbindung"] = {
299550,
299551,
299552,
299554,
},
["Prismatischer Splitter"] = {
296307,
},
["Prismatische Seele"] = {
296309,
},
["Geplünderte Animazelle"] = {
296316,
},
["Vision der Perfektion"] = {
298084,
299296,
299297,
299298,
299299,
},
["Sturmgeist"] = {
363668,
364473,
},
["Vermächtnis des Hohepriesters"] = {
296485,
},
["Vermächtnis der Schattenklinge"] = {
296499,
},
["Vermächtnis des Hochlords"] = {
296502,
},
["Vermächtnis des Schlachtenfürsten"] = {
296503,
},
["Vermächtnis des Rächers"] = {
296504,
},
["Vermächtnis des Todesgebieters"] = {
296507,
},
["BAWSG-371"] = {
296597,
},
["Generalschlüssel"] = {
1237238,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
297205,
},
["Tiefenhaken"] = {
296623,
},
["Zusammenbau"] = {
296635,
298060,
299619,
307281,
359607,
359716,
370298,
},
["Fisch zerlegen"] = {
296750,
},
["Sonnenberührter Falke"] = {
296759,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mechamotorrad Modell W"] = {
296788,
},
["Aufblasbare Reittierschuhe"] = {
299971,
},
["Schlachtstandarte von Ramkahen"] = {
296806,
},
["Bequemes Reitgeschirr"] = {
300027,
},
["Latente Arkana"] = {
296971,
305190,
},
["Leitfähige Tinte"] = {
296963,
},
["Teleport nach Silithus"] = {
460271,
},
["Kette des Leidens"] = {
297104,
305188,
},
["FastenEvaluationsSystem mit TischMahlzeiten und Appetitlichen Heißen Leckereien"] = {
297048,
297106,
297107,
},
["Uralter Schutz"] = {
429271,
},
["Theras' Auge"] = {
297061,
},
["Duftende Kakavia"] = {
297074,
},
["Mech-Dowels \"Big Mech\""] = {
297080,
},
["Backportoffel"] = {
297083,
},
["Frikadelle à la Abgrund"] = {
297086,
},
["Bil'Tong"] = {
297089,
},
["Sattelfallschirm"] = {
300031,
},
["Blut des Feindes"] = {
297969,
297970,
297971,
299039,
},
["Schrotthaufendrifter"] = {
297157,
},
["Anima von Leben und Tod"] = {
297365,
298286,
298287,
298288,
},
["Geist der Bewahrung"] = {
297961,
297964,
297965,
299149,
},
["Nullifikationsdynamo"] = {
297384,
298281,
298282,
298284,
},
["Spross von Torcali"] = {
297560,
},
["Aufgeschobenes Urteil"] = {
302645,
},
["Leichtlaufhufplatten"] = {
299712,
},
["Raketenrucksack des Rostbolzens"] = {
1299345,
},
["Wasserschreiter des Anglers"] = {
299583,
},
["Kristallumorbis"] = {
297849,
},
["Kloppertopps Wumme"] = {
297860,
},
["Adrenalinschub"] = {
443762,
},
["Schwimmstrahl"] = {
297891,
},
["Schwammwurf"] = {
297894,
},
["Zauberstab der Überflutung"] = {
297977,
},
["Bündnis des Tempos"] = {
297989,
298016,
},
["Bündnis der Vielseitigkeit"] = {
297993,
297999,
},
["Bündnis der Meisterschaft"] = {
297995,
298002,
},
["Bündnis des kritischen Trefferwerts"] = {
298009,
298011,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Holografischer Digitalisierungsruhestein"] = {
298068,
},
["Benthischer Versiegler"] = {
298109,
},
["Notfallraketenhühnchen"] = {
299099,
},
["Rostbolzenwiderstandsinsigne"] = {
298151,
420222,
},
["Zin'anthide"] = {
298143,
},
["Überlegener Kampftrank der Beweglichkeit"] = {
298146,
298731,
},
["Überlegener Kampftrank der Intelligenz"] = {
298152,
298743,
},
["Überlegener Kampftrank der Ausdauer"] = {
298153,
298749,
},
["Überlegener Kampftrank der Stärke"] = {
298154,
298752,
},
["Überlegener Stahlhauttrank"] = {
298155,
298736,
},
["Trank der Rekonstitution"] = {
298157,
298740,
},
["Aegis der Tiefe"] = {
299237,
299238,
299239,
299240,
},
["Üb3r-Modul: P.O.G.O."] = {
298188,
298255,
},
["Üb3r-Modul: Üb3r-Spule"] = {
298189,
298257,
},
["Üb3r-Modul: Schrottkanone"] = {
298191,
298256,
},
["Übertragungsprotokoll"] = {
298208,
},
["Toxin werfen"] = {
298209,
},
["Gift komprimieren"] = {
298210,
},
["Trank der umzingelten Stärke"] = {
298225,
298728,
},
["Trank der festen Entschlossenheit"] = {
298317,
298746,
},
["Erinnerung an den Klartraum"] = {
299300,
299302,
299304,
299305,
},
["Biolumineszentes Licht"] = {
298358,
},
["Mollie"] = {
298367,
},
["Schlüsselsteinaffix hinzufügen: Schröpfend"] = {
298378,
},
["Lebender Saft"] = {
298429,
},
["Brillanz des Maschinisten"] = {
298431,
298433,
300770,
},
["Ozeanische Wiederherstellung"] = {
298438,
298515,
},
["Kraftmultiplikator"] = {
298439,
298440,
300788,
},
["Die Ungezügelte Kraft"] = {
299321,
299322,
299323,
299324,
},
["Anhaltender Nachhall"] = {
298561,
},
["Aufspringender Riss"] = {
298562,
},
["Heftige Beben"] = {
298563,
},
["Macht des Weltenspalters"] = {
298564,
},
["Schmelztiegel der Flammen"] = {
298601,
298603,
298604,
298605,
},
["Vantusrune: Ewiger Palast"] = {
298625,
298639,
298647,
298648,
},
["Behandeln"] = {
298668,
},
["Hymne des Kampfes"] = {
298717,
},
["Kräftigendes Gebrüll"] = {
298719,
},
["Zwielichtpulver"] = {
298721,
},
["Gezeitenverzauberung"] = {
298722,
},
["Großes Fläschchen der Ströme"] = {
298836,
298845,
},
["Großes Fläschchen der unendlichen Tiefe"] = {
298837,
298848,
},
["Großes Fläschchen des weiten Horizonts"] = {
298839,
298852,
},
["Großes Fläschchen des Tiefensogs"] = {
298841,
298855,
},
["Großes mystisches Fläschchen"] = {
298859,
},
["Großer mystischer Kessel"] = {
298861,
298864,
},
["Meeressimulator"] = {
298869,
},
["Geschenk des Scharfsehers"] = {
298884,
},
["Alles verschlingender Feuersturm"] = {
298891,
},
["Nekrotische Tarnung"] = {
306095,
},
["Blingtron 7000"] = {
298926,
298930,
},
["Einfache K'thirverkleidung"] = {
298948,
},
["Ignanische Oblation"] = {
298952,
},
["Tiefentaucher"] = {
298955,
},
["Zermalmender Alchemistenstein"] = {
298996,
},
["Erwachter Alchemistenstein"] = {
298997,
},
["Verstärkte Osmenitbeinschützer"] = {
298999,
},
["Bebänderte Osmenitbeinschützer"] = {
299000,
},
["Verstärkte Osmenitgürtung"] = {
299002,
},
["Bebänderte Osmenitgürtung"] = {
299003,
},
["3R-WAC-HT3 synthetische Augengläser"] = {
299005,
},
["Aufgeladene 3R-WAC-HT3 synthetische Augengläser"] = {
299006,
},
["3R-WAC-HT3 zahnradgetriebene Schutzbrille"] = {
299008,
},
["Aufgeladene 3R-WAC-HT3 zahnradgetriebene Schutzbrille"] = {
299009,
},
["3R-WAC-HT3 bionische Zweistärkenbrille"] = {
299011,
},
["Aufgeladene 3R-WAC-HT3 bionische Zweistärkenbrille"] = {
299012,
},
["3R-WAC-HT3 orthogonale Optik"] = {
299014,
},
["Aufgeladene 3R-WAC-HT3 orthogonale Optik"] = {
299015,
},
["Zermalmender Leviathanaugenring"] = {
299017,
},
["Erwachter Leviathanaugenring"] = {
299018,
},
["Verstärkte Sedimentstiefel"] = {
299020,
},
["Bebänderte Sedimentstiefel"] = {
299021,
},
["Verstärkte Sedimentgamaschen"] = {
299023,
},
["Bebänderte Sedimentgamaschen"] = {
299024,
},
["Verstärkte Klippenschuppenstiefel"] = {
299026,
},
["Bebänderte Klippenschuppenstiefel"] = {
299027,
},
["Verstärkte Klippenschuppenbeinschützer"] = {
299029,
},
["Bebänderte Klippenschuppenbeinschützer"] = {
299030,
},
["Verstärkte Seetuchhandschuhe"] = {
299032,
},
["Bebänderte Seetuchhandschuhe"] = {
299033,
},
["Verstärkte Seetuchbundhosen"] = {
299035,
},
["Bebänderte Seetuchbundhosen"] = {
299036,
},
["Schockierend effektiv"] = {
299087,
},
["Zauberstab der Absorption"] = {
299101,
},
["Verschlüsseltes Schwarzmarktfunkgerät"] = {
299127,
},
["Datenbanken scannen"] = {
299140,
},
["Friedensbewahrer von Mechagon"] = {
299158,
},
["Schrottgeschmiedete Mechaspinne"] = {
299159,
},
["Rostbolzenresistor"] = {
299170,
},
["Raumwelle"] = {
299306,
299307,
299309,
299310,
},
["Galvanisierender Nimbus"] = {
299388,
},
["Ruf des Feuers"] = {
299391,
},
["Ruf des Blitzes"] = {
299392,
},
["Bienenaugenbrille"] = {
299445,
},
["Schriftrolle überbordender Macht"] = {
300366,
300384,
},
["Vertrag: Ankoaner"] = {
299661,
299665,
},
["Vertrag: Die Entfesselten"] = {
299662,
299668,
},
["Vertrag: Der Rostbolzenwiderstand"] = {
299664,
299671,
},
["Vertrag: Rajani"] = {
299672,
308188,
},
["Vertrag: Abkommen von Uldum"] = {
299673,
308189,
},
["Rostbolzenbanner"] = {
299846,
},
["Geléemagnet"] = {
299858,
},
["Fusionsverbrennung"] = {
299906,
},
["Logikleitring der Wartung"] = {
299909,
},
["Neustartendes Bitband"] = {
299910,
},
["Schalter"] = {
299945,
},
["Luftgefüllte Blase"] = {
303326,
},
["Säurewiderstand"] = {
300025,
},
["Bunter Umhang des Scharlatans"] = {
300047,
},
["Kriegsbanner der Allianz"] = {
300104,
},
["Kriegsstandarte der Allianz"] = {
300108,
},
["Logikleitring der Synergie"] = {
300123,
},
["Logikleitring der Teilung"] = {
300124,
},
["Logikleitring der Rekursion"] = {
300125,
},
["Übertaktendes Bitband"] = {
300126,
},
["Kurzschließendes Bitband"] = {
300127,
},
["Schützendes Bitband"] = {
300128,
},
["Schrottmeister"] = {
300134,
},
["Seherstein"] = {
300539,
},
["Anodisierte Deflektoren"] = {
300140,
},
["Kriegsstandarte der Horde"] = {
300141,
},
["Hyperfadengelenkbänder"] = {
300142,
301564,
},
["Vergoldete Supraleiter"] = {
300143,
},
["Kriegsbanner der Horde"] = {
300144,
},
["Elektrostatische Induktion"] = {
300145,
},
["Schnappdrachentangpirscher"] = {
300146,
},
["Tiefenkorallenschnappdrache"] = {
300147,
},
["Leisegleiter"] = {
300149,
},
["Fabius"] = {
300150,
},
["Tintengeschuppter Tiefensucher"] = {
300151,
},
["Blutroter Gezeitenhengst"] = {
300153,
},
["Silberner Gezeitenhengst"] = {
300154,
},
["Mechanomehrzweckklaue"] = {
301054,
},
["Mikrobot XD"] = {
301055,
},
["Antigravitationsrucksack"] = {
302677,
},
["Taschengeschütz des Rostbolzens"] = {
302841,
},
["Nerv-o-Tron-Bande"] = {
302882,
378032,
},
["Geisterhafter Welpling"] = {
300367,
},
["Reist nach Tiragarde"] = {
300372,
},
["Minimant"] = {
300387,
},
["Tuch der Entschlossenheit"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
},
["Synapsen verstärken"] = {
300612,
},
["Ruhmesstieg erschaffen"] = {
300692,
},
["Widerstandsfähige Seele"] = {
300695,
},
["Trank der ungezügelten Wut"] = {
300714,
300751,
},
["Trank der wilden Heilung"] = {
300741,
300754,
},
["Markwurzel erschaffen"] = {
300798,
},
["Wirbelnde Fluten"] = {
300805,
},
["Mystisches Bollwerk"] = {
300813,
},
["Hochgeborenenkompendium der Zerschlagung"] = {
300830,
},
["Vor Kraft strotzen"] = {
300835,
},
["Hochgeborenenkompendium der Stürme"] = {
300913,
},
["Abenteuerlustiger Hopfling"] = {
300934,
},
["Entzückt"] = {
374906,
},
["Abzweigung"] = {
300968,
},
["Geniale Manabatterie"] = {
300969,
},
["Pikser der Zanj'ir"] = {
301015,
},
["Tangflosse"] = {
301020,
},
["Schimmernde Diamantschale"] = {
301021,
},
["Sandscherennestsucher"] = {
301022,
},
["Perlmuttschimmerschale"] = {
301023,
},
["Leuchtende Schimmerschale"] = {
301024,
},
["Glänzende Schimmerschale"] = {
301025,
},
["Zitterstachelnadler"] = {
301026,
},
["Höhlendunkelalptraum"] = {
301027,
},
["Zitterstachelverschlinger"] = {
301028,
},
["Lichtloser Wegelagerer"] = {
301029,
},
["Brut von Nalaada"] = {
301030,
},
["Geistloser Blutfrenzy"] = {
301031,
},
["Dolchzahnfrenzy"] = {
301032,
},
["Namenloser Achtfüßer"] = {
301033,
},
["Amethystweichschale"] = {
301034,
},
["Prismatische Weichschale"] = {
301035,
},
["Dunstlichtschnegel"] = {
301036,
},
["Ringler"] = {
301037,
},
["Meereszorn"] = {
301038,
},
["Sandbürgchen"] = {
301040,
},
["Schuppenbruthydra"] = {
301041,
},
["Murgle"] = {
301042,
},
["Kaulquappe der Nekroflossen"] = {
301043,
},
["Salzsteinalgan"] = {
301044,
},
["Aufkeimendes Algan"] = {
301045,
},
["Korallenpeitschling"] = {
301046,
},
["Huschender Zitteraal"] = {
301047,
},
["Ertrunkenes Junges"] = {
301048,
},
["Goldenes Schnorf"] = {
301049,
},
["Weichschneeknabberer"] = {
301050,
},
["Moderfellschnuter"] = {
301051,
},
["OOX-35/MG"] = {
301052,
},
["Verschollene Robogriffel"] = {
301053,
},
["Mikrobot 8D"] = {
301056,
},
["Knochenbeißer"] = {
301136,
},
["Arachnoider Krabbelbot"] = {
301137,
},
["Gipfelzephyr"] = {
301157,
},
["Echoschlammling"] = {
301162,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["Abyssischer Heiltrank"] = {
301308,
301312,
},
["Rostige Zahnscheibe"] = {
301358,
},
["Meeresbrisensatteldecke"] = {
301367,
},
["Mechabytes"] = {
301392,
},
["Durchbohrender Dorn"] = {
379983,
},
["Aufgeladene Schuppe beanspruchen"] = {
301522,
},
["Zittergift"] = {
301576,
},
["Spiritueller Heiltrank"] = {
307192,
},
["Relikt des Schwarzen Imperiums"] = {
301628,
},
["Gladiatorenechos"] = {
301641,
},
["Spiritueller Manatrank"] = {
307193,
},
["Tessellierter Blitz"] = {
301753,
},
["Giftiges Frösteln"] = {
301834,
},
["Farbbot: Orange"] = {
301892,
},
["Farbbot: Blau"] = {
301893,
},
["Farbbot: Grün"] = {
301894,
},
["Trank der geistigen Klarheit"] = {
301981,
307161,
},
["Wassergefüllte Blase"] = {
301984,
},
["Grausiger Spucker"] = {
301985,
},
["Ziggy"] = {
301992,
},
["Gruftbestie"] = {
301996,
},
["Sedimentleder"] = {
302010,
},
["Klippenschuppe"] = {
302015,
},
["BUMMZOOKA 3000"] = {
302021,
},
["Unverderbte Leerenschwinge"] = {
302143,
},
["Karte zu Zem'lans verlorenem Schatz"] = {
302150,
302933,
},
["Hochgeborenenkompendium der wirbelnden Fluten"] = {
302187,
},
["Geborgener Mechamotorradschild"] = {
302258,
},
["Geschenk der Königin"] = {
374546,
},
["Herz eines Champions"] = {
302273,
},
["Fernleitgerät"] = {
302307,
302308,
},
["Leistungsperfektionsgetriebe"] = {
302348,
},
["Fischige Feinde"] = {
302358,
},
["Meeresbodenakrobatik"] = {
302359,
},
["Interozeanische Navigation"] = {
302360,
},
["Alabastersturmkralle"] = {
302361,
},
["Alabasterdonnerschwinge"] = {
302362,
},
["Händlerinventar"] = {
302380,
},
["Elementarinstinkte"] = {
302381,
},
["Schaden gegen Entartungen"] = {
302382,
},
["Meeresbodenläufer"] = {
302383,
},
["Gesundheit nach Wiederbelebung"] = {
302385,
},
["Azerothmini: Izira Getriebeschwur"] = {
303052,
},
["Azerothmini: Bondo Brummblock"] = {
303058,
},
["Azerothmini: Schraubbot"] = {
303144,
},
["Augenlose Sicht"] = {
328141,
},
["Azerothmini: Rohtrogg"] = {
303035,
},
["Präsentationssockel für Azerothmini: Mechagon"] = {
302445,
},
["Azerothmini: Oberfunks"] = {
303054,
},
["Azerothmini: Gazlowe"] = {
303053,
},
["Azerothmini: JK-8"] = {
303057,
},
["Azerothmini: König Mechagon"] = {
303055,
},
["Azerothmini: Erazmin"] = {
303056,
},
["Azerothmini: Cork Schutzgart"] = {
303060,
},
["Azerothmini: Radstern"] = {
303062,
},
["Schwimmerbeine"] = {
302459,
},
["Intraozeanische Navigation"] = {
302467,
},
["Quasifacettierter Scanner"] = {
302476,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Aquäusreliquiar"] = {
304545,
},
["Verschmelzendes Blut der Bezwungenen"] = {
302498,
},
["Benthischer Umweltschützer"] = {
302502,
},
["Azerothmini: Naeno Megarumms"] = {
303059,
},
["Ansteigende Flut"] = {
302579,
306146,
},
["Azerothmini: Rumsatron"] = {
303061,
},
["Leerenverhandlung"] = {
302696,
},
["Mampfkampftrophäe des Braufests"] = {
362988,
},
["Biss des Leviathans"] = {
302773,
},
["Leuchtende Algen"] = {
302776,
},
["Azerothmini: Sapphronetta"] = {
303063,
},
["Verlockende Blüte"] = {
302906,
},
["Zoatroiden beschwören"] = {
302918,
},
["Potenz des Genies"] = {
302986,
302988,
},
["Instabile Regeneration"] = {
302987,
},
["Verstrahlte Grundierung"] = {
303003,
},
["Arkanes Herz"] = {
303006,
},
["Loyal bis zum Ende"] = {
303007,
},
["Wogende Fluten"] = {
303008,
},
["Heranzoomen"] = {
303011,
},
["Knospende Tiefenkoralle"] = {
303020,
},
["Sprühbot 0D"] = {
303023,
},
["Edikt verkünden"] = {
303028,
},
["Erlasse der Ungläubigen"] = {
303036,
},
["Ersatzteile entpacken"] = {
303112,
},
["Explodierender Kugelfisch"] = {
303133,
},
["Alptraumjäger"] = {
303134,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Azerothmini: Pascal-K1N6"] = {
303169,
},
["Azerothmini: Gorillabot"] = {
303172,
},
["Vision des Untergangs"] = {
303277,
303455,
},
["Zeremonielle Degenscheide der Ankoaner"] = {
303325,
},
["Farbenprächtige Meeresblüte"] = {
303334,
},
["Piekfein"] = {
303346,
},
["Lähmende Stacheln"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Bioelektrische Ladung"] = {
303353,
},
["Deliriumraserei"] = {
303356,
},
["Giftbolzen"] = {
303358,
},
["Zitterlanze"] = {
303361,
},
["Erfahrung für entfesselte Leibwachen"] = {
303362,
},
["Erfahrung für Ankoanerleibwachen"] = {
303426,
},
["Gesichtslosenmaske des Waghalsigen"] = {
303459,
},
["Blutrünstige Koralle"] = {
303499,
444435,
444455,
},
["Anerkennung"] = {
303522,
},
["Ungewöhnlich weiser Einsiedlerkrebs"] = {
303541,
},
["Klingenkoralle"] = {
303564,
303573,
304877,
},
["Zurückerlangen"] = {
303591,
},
["Gesichtslosenmaske des Leidenden"] = {
303600,
},
["Verstrahlter Elementling"] = {
303608,
},
["Auffüllen..."] = {
303688,
},
["Leuchtendes Quallenkraut"] = {
303696,
},
["Sturm der Ewigen"] = {
303718,
303732,
303733,
303734,
303735,
},
["Honigrückendrohne"] = {
303766,
},
["Honigrückenschwarmmutter"] = {
303767,
},
["Panzertresorbot"] = {
303784,
},
["Konflikt und Zwietracht"] = {
303834,
303835,
303836,
303837,
},
["Ring der verfluchten Liebenden"] = {
303854,
304922,
},
["Abgrundmuschel"] = {
303856,
303857,
},
["Hass ihres Hofes"] = {
303872,
},
["Seltene Belohnung gekauft"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
455457,
455458,
455459,
455460,
455462,
455463,
1255976,
1305952,
},
["Fleischfresser der Tiefe"] = {
303893,
},
["Kokel"] = {
303899,
},
["Aal-ektrifizierte Verteidigung"] = {
303919,
},
["Betörender Einfluss"] = {
303937,
},
["Schockgebissen"] = {
303953,
},
["Karte zur letzten Weltader"] = {
303988,
303989,
},
["Ein winziger Aufziehschlüssel"] = {
303990,
},
["Buch der Entfesselten"] = {
303994,
},
["Geschnitzter Talisman der Ankoaner"] = {
303995,
},
["Aussieben"] = {
303998,
},
["Glyphe 'Finstere Tiefe'"] = {
304029,
304030,
},
["Glyphe 'Dampfende Wut'"] = {
304032,
304033,
},
["Glyphe 'Kältewellen'"] = {
304035,
304036,
},
["Fermentierter Deviatfisch"] = {
304037,
},
["Glyphe 'Killerbienen'"] = {
304042,
},
["Killerbienen"] = {
304041,
},
["Farbgefüllte Blase"] = {
304102,
},
["Meeresfluch"] = {
304108,
},
["Kampfgeborene Lebenskraft"] = {
304109,
},
["Rostige Schrottteile"] = {
304110,
},
["Funken der Elemente"] = {
304112,
},
["Wundbrandsporen"] = {
304114,
},
["Dampf für die Muskeln"] = {
304115,
},
["Vergifteter Schleifstein"] = {
304117,
},
["Verbesserter Bergbaubohrer"] = {
304118,
},
["Flüssige Geschwindigkeit"] = {
304120,
},
["Natürliche Auslese"] = {
304122,
},
["Natürlicher Ausgleich"] = {
304124,
},
["Kräutermedizin"] = {
304126,
},
["Verteidiger von Pandaria"] = {
304134,
},
["Letzte Ruhe der Natur"] = {
304139,
},
["Abzeichen des Magierjägers"] = {
304146,
},
["Zauberumkehr"] = {
304151,
},
["Andenken der Tiefen"] = {
304550,
},
["Plattenstiefel des unheimlichen Kämpfers"] = {
306086,
306087,
},
["Plattenstulpen des unheimlichen Kämpfers"] = {
306084,
306085,
},
["Plattenschienbeinschützer des unheimlichen Kämpfers"] = {
306082,
306083,
},
["Schild des unheimlichen Kämpfers"] = {
306310,
306312,
},
["Plattentaillenschutz des unheimlichen Kämpfers"] = {
306080,
306081,
},
["Plattenarmschützer des unheimlichen Kämpfers"] = {
306078,
306079,
},
["Entersäbel des unheimlichen Kämpfers"] = {
305852,
305853,
},
["Deckstampfer des unheimlichen Kämpfers"] = {
305850,
305851,
},
["Zauberklinge des unheimlichen Kämpfers"] = {
305848,
305849,
},
["Zorn des unheimlichen Kämpfers"] = {
305846,
305847,
},
["Stangenwaffe des unheimlichen Kämpfers"] = {
305844,
305845,
},
["Sonnenerwärmter Sand"] = {
304369,
},
["Schattenschuppe"] = {
304370,
},
["Symbol des Gral"] = {
304372,
},
["Essgeschirr des Ewigen Palasts"] = {
304373,
},
["Ledertreter des unheimlichen Kämpfers"] = {
304413,
304414,
},
["Lederstulpen des unheimlichen Kämpfers"] = {
304416,
304417,
},
["Ledergamaschen des unheimlichen Kämpfers"] = {
304419,
304420,
},
["Ledertaillenschutz des unheimlichen Kämpfers"] = {
304422,
304423,
},
["Lederarmschützer des unheimlichen Kämpfers"] = {
304425,
304426,
},
["Kettentreter des unheimlichen Kämpfers"] = {
304428,
304429,
},
["Kettenstulpen des unheimlichen Kämpfers"] = {
304431,
304432,
},
["Kettengamaschen des unheimlichen Kämpfers"] = {
304434,
304435,
},
["Kettentaillenschutz des unheimlichen Kämpfers"] = {
304437,
304438,
},
["Kettenarmschützer des unheimlichen Kämpfers"] = {
304440,
304441,
},
["Bogen des unheimlichen Kämpfers"] = {
304443,
304444,
},
["Zappelnder Fisch"] = {
304502,
},
["Waffenständer der Zanj'ir"] = {
304504,
},
["Warnschild der Shirakess"] = {
304505,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Verstörende Seetuchhandschuhe"] = {
304559,
},
["Wahnsinnserweckende Seetuchhandschuhe"] = {
304560,
},
["Unsägliche Seetuchhandschuhe"] = {
304561,
},
["Verstörende Seetuchbundhosen"] = {
304562,
},
["Wahnsinnserweckende Seetuchbundhosen"] = {
304563,
},
["Unsägliche Seetuchbundhosen"] = {
304564,
},
["Satinumhang des unheimlichen Kämpfers"] = {
304566,
304567,
},
["Satinstiefel des unheimlichen Kämpfers"] = {
304569,
304570,
},
["Satinfäustlinge des unheimlichen Kämpfers"] = {
304572,
304573,
},
["Satinhose des unheimlichen Kämpfers"] = {
304575,
304576,
},
["Satingürtel des unheimlichen Kämpfers"] = {
304578,
304579,
},
["Satinarmschienen des unheimlichen Kämpfers"] = {
304581,
304582,
},
["Tiefenlichtseelampe"] = {
304620,
},
["Disziplin der Meeresklinge"] = {
304628,
},
["Tiefenjäger"] = {
304637,
},
["Aufzug benutzen: Ebene 5"] = {
304641,
},
["Aufzugschlüssel: Ebene 10"] = {
304642,
},
["Aufzugschlüssel: Ebene 15"] = {
304643,
},
["Aufzugschlüssel: Ebene 20"] = {
304644,
},
["Glanzstachelmuschel"] = {
304660,
},
["Schlammwickel"] = {
304662,
},
["Schlammschleim"] = {
304663,
},
["Voltschuppenschild"] = {
304665,
},
["Gezeitenschutz"] = {
304668,
},
["Meerestotem"] = {
304672,
},
["Seesturmtotem"] = {
304675,
},
["Schnappdrachenduftdrüse"] = {
304692,
},
["Alphafinne"] = {
304696,
},
["Muschelstoß"] = {
304697,
},
["Abgrundperle"] = {
304699,
},
["Klingenpanzer"] = {
304701,
},
["Scharfe Flossen"] = {
304711,
},
["Gezeitentröpfchen"] = {
304715,
305271,
},
["Unersättliche Animazelle"] = {
304898,
},
["Totenseelenhundegeschirr"] = {
343635,
},
["Schlundsuchergeschirr"] = {
343632,
},
["Göttlicher Glockenschlag"] = {
440337,
},
["Trans-mogu-fizierer"] = {
305123,
},
["Verstandswiederherstellungskugel"] = {
307870,
},
["Intuitionsstab des unheimlichen Kämpfers"] = {
305170,
305171,
},
["N'Zoths schwarze Schlange"] = {
305182,
},
["Seele verfolgen"] = {
305453,
},
["Witwenblüte erschaffen"] = {
305580,
},
["Roboschreiter von Mechagon"] = {
305592,
},
["Größe ändern"] = {
305716,
325346,
},
["Wachtfackel erschaffen"] = {
305761,
},
["Todesblüte erschaffen"] = {
305764,
},
["Wahnsinnserweckende Sedimentlederstiefel"] = {
305795,
},
["Verstörende Sedimentlederstiefel"] = {
305796,
},
["Wahnsinnserweckende Sedimentledergamaschen"] = {
305798,
},
["Unsägliche Sedimentledergamaschen"] = {
305799,
},
["Verstörende Klippenschuppenbeinschützer"] = {
305800,
},
["Unsägliche Klippenschuppenstiefel"] = {
305801,
},
["Wahnsinnserweckende Klippenschuppenstiefel"] = {
305802,
},
["Verstörende Klippenschuppenstiefel"] = {
305803,
},
["Verstörende Sedimentledergamaschen"] = {
305804,
},
["Unsägliche Sedimentlederstiefel"] = {
305805,
},
["Wahnsinnserweckende Klippenschuppenbeinschützer"] = {
305806,
},
["Unsägliche Klippenschuppenbeinschützer"] = {
305807,
},
["Nekrotischer Todeszauberschutz"] = {
305824,
306200,
},
["Unsägliche Osmenitgürtung"] = {
305838,
},
["Wahnsinnserweckende Osmenitgürtung"] = {
305839,
},
["Verstörende Osmenitgürtung"] = {
305840,
},
["Unsägliche Osmenitbeinschützer"] = {
305841,
},
["Wahnsinnserweckende Osmenitbeinschützer"] = {
305842,
},
["Verstörende Osmenitbeinschützer"] = {
305843,
},
["Sturmstahlvernichter des unheimlichen Kämpfers"] = {
305858,
305859,
},
["Diskombobulator des unheimlichen Kämpfers"] = {
305861,
305862,
},
["Zauberszepter des unheimlichen Kämpfers"] = {
305937,
305938,
},
["Hervorragende zahnradgetriebene Schutzbrille"] = {
305940,
},
["Überragende zahnradgetriebene Schutzbrille"] = {
305941,
},
["A-N0M-AL-3 zahnradgetriebene Schutzbrille"] = {
305942,
},
["Hervorragende synthetische Augengläser"] = {
305943,
},
["Überragende synthetische Augengläser"] = {
305944,
},
["Synthetische A-N0M-AL-3 Augengläser"] = {
305945,
},
["Hervorragende orthogonale Optik"] = {
305946,
},
["Überragende orthogonale Optik"] = {
305947,
},
["A-N0M-AL-3 orthogonale Optik"] = {
305948,
},
["Hervorragende bionische Zweistärkenbrille"] = {
305949,
},
["Überragende bionische Zweistärkenbrille"] = {
305950,
},
["Bionische A-N0M-AL-3 Zweistärkenbrille"] = {
305951,
},
["Geätztes Gefäß des unheimlichen Kämpfers"] = {
305953,
305954,
},
["Unvergleichlicher Leviathanaugenring"] = {
305980,
},
["Erweckter Leviathanaugenring"] = {
305981,
},
["Entfesselter Leviathanaugenring"] = {
305982,
},
["Obst werfen"] = {
356403,
},
["Unvergleichlicher Alchemistenstein"] = {
305992,
},
["Erweckter Alchemistenstein"] = {
305993,
},
["Entfesselter Alchemistenstein"] = {
305994,
},
["Sündenstein vorlesen"] = {
306069,
},
["Panzeranzug X-52"] = {
306131,
313633,
},
["Animateriekugel"] = {
306318,
},
["Frostwolfknurrer"] = {
306421,
},
["Karawanenhyäne"] = {
306423,
},
["[DNT] Start Conversation"] = {
331128,
331135,
331137,
331139,
},
["Astrale Süßigkeit"] = {
306426,
},
["Verfiddelndes Elixier"] = {
306464,
},
["Vantusrune: Ny'alotha, die Erwachte Stadt"] = {
306481,
306482,
306483,
306506,
},
["Schäumende Raserei"] = {
306548,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["Elysischer Erlass"] = {
440341,
},
["Ashjra'kamas verstärken"] = {
307026,
},
["Ewiger Kessel"] = {
307087,
307151,
307153,
307154,
307157,
},
["Trank der Spektralbeweglichkeit"] = {
307159,
},
["Trank der verhärteten Schatten"] = {
307160,
},
["Trank der Spektralintelligenz"] = {
307162,
},
["Trank der Spektralausdauer"] = {
307163,
},
["Trank der Spektralstärke"] = {
307164,
},
["Spirituelles Gegengift"] = {
307165,
},
["Spektralfläschchen der Macht"] = {
307185,
},
["Spektralfläschchen der Ausdauer"] = {
307187,
},
["Schattenkernöl"] = {
320798,
},
["Einbalsamieröl"] = {
321389,
},
["N'Zoths Geheimnisse lernen"] = {
315104,
},
["Schattenstein"] = {
307143,
},
["Stein zu Erz"] = {
307144,
},
["Ewiges Fläschchen"] = {
307166,
},
["Widerhallende Leere"] = {
318280,
318485,
318486,
1225880,
},
["Dschungelhopser des Forschers"] = {
307256,
},
["Dünenstreifer des Forschers"] = {
307263,
},
["Rikki"] = {
307264,
},
["Vergrößerungstotem"] = {
307378,
},
["Trank des ermächtigten Exorzismus"] = {
307494,
},
["Trank des Phantomfeuers"] = {
307495,
},
["Trank des göttlichen Erwachens"] = {
307496,
},
["Trank der tödlichen Fixierung"] = {
307497,
},
["Tonhammer zusammensetzen"] = {
307426,
},
["Strahlender Funke"] = {
440336,
},
["Klare Glocke"] = {
307486,
},
["Krillvanas"] = {
307654,
},
["Stranduin"] = {
307655,
},
["Laestritdietrich"] = {
346245,
},
["Diener von N'Zoth"] = {
313172,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Speer der Bastion"] = {
440331,
},
["Verzauberter Ewigwyrm"] = {
307932,
},
["Ensemble: Schlachtrüstung der Ehre"] = {
308006,
},
["Ensemble: Nebel der Furcht"] = {
308007,
},
["Ensemble: Die Elemente"] = {
308008,
},
["Ensemble: Rüstung der Schattenkunst"] = {
308009,
},
["Ensemble: Gewänder des Gläubigen"] = {
308010,
},
["Ensemble: Esse der Lichtschmiede"] = {
308011,
},
["Ensemble: Ornat des Magisters"] = {
308012,
},
["Ensemble: Rüstung des Bestienjägers"] = {
308013,
},
["Ensemble: Herz der Wildnis"] = {
308014,
},
["Erbeutete Dokumente"] = {
308022,
},
["Resonanzdetektor"] = {
308023,
},
["Animawyrmling"] = {
308067,
},
["Sporen verstreuen"] = {
308071,
},
["Quieks der Schelm"] = {
308078,
},
["Glücksyak Yun"] = {
308087,
},
["15. Geburtstag von WoW"] = {
308212,
},
["Rote Jubiläumsballons"] = {
308217,
},
["Blaue Jubiläumsballons"] = {
308218,
},
["Gespitzte Nadel"] = {
308219,
},
["Kampfwidder der Sturmlanzen"] = {
308250,
},
["Daisy"] = {
308369,
},
["Überraschend genießbares Festmahl"] = {
308458,
},
["Festmahl des unersättlichen Hedonismus"] = {
308403,
308462,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Illusion: Stechende Sande"] = {
308594,
},
["Illusion: Geisterfrost"] = {
308706,
},
["Ruhestein des Ewigen Reisenden"] = {
308742,
},
["Allseher von Ny'alotha"] = {
308814,
},
["Biene in der Buddel"] = {
308817,
},
["Teleport nach Tristessa"] = {
308841,
},
["Schlüsselsteinaffix hinzufügen: Betörend"] = {
308844,
},
["Konstrukt formen"] = {
308879,
},
["Schwerer Hornbalg"] = {
308897,
},
["[DNT]"] = {
1271534,
1271535,
},
["Therazanes Berührung"] = {
308911,
},
["Berührung des Eislords"] = {
308912,
},
["Feurige Arkane"] = {
308913,
},
["Schattengewalt"] = {
308914,
},
["Berührung des Arkanen"] = {
308915,
},
["Kranz des Lebensspenders"] = {
308917,
},
["Krachbummkampfpott"] = {
308921,
},
["Krachbummschlachtschiff"] = {
308922,
},
["Wilder Tannenzweig"] = {
308923,
},
["Animabombe"] = {
329037,
},
["Trommeln der tödlichen Wildheit"] = {
309658,
},
["Gelockerter Gürtel"] = {
309222,
},
["Ton auftragen"] = {
309343,
},
["Klebrige Finger"] = {
309429,
},
["Glyphe 'Üppige Bewirtung'"] = {
309443,
},
["Üppige Bewirtung"] = {
309441,
},
["Flappi"] = {
309516,
},
["Sonnenbeschienener Falter"] = {
309519,
},
["Scharlachroter Spanner"] = {
309522,
},
["Sammeln der Schattenlande"] = {
309524,
},
["Ewige Stärke"] = {
309526,
},
["Verstärkte Geschwindigkeit"] = {
309528,
},
["Verstärkte Vermeidung"] = {
309530,
},
["Verstärkter Lebensraub"] = {
309531,
},
["Agiler Seelenwandler"] = {
309532,
},
["Ewige Beweglichkeit"] = {
309534,
},
["Ewiges Bollwerk"] = {
309535,
},
["Schwarze Prellung"] = {
309563,
},
["Erleuchtete Seele"] = {
309608,
},
["Ewige Intelligenz"] = {
309609,
},
["Ruheraffung"] = {
309610,
},
["Handel des kritischen Treffers"] = {
309612,
},
["Handel des Tempos"] = {
309613,
},
["Handel der Meisterschaft"] = {
309614,
},
["Handel der Vielseitigkeit"] = {
309615,
},
["Lehre des kritischen Treffers"] = {
309616,
},
["Lehre des Tempos"] = {
309617,
},
["Lehre der Meisterschaft"] = {
309618,
},
["Lehre der Vielseitigkeit"] = {
309619,
},
["Lichtlose Kraft"] = {
309620,
},
["Ewige Anmut"] = {
309621,
},
["Aufgestiegene Lebenskraft"] = {
309622,
},
["Sündhafte Offenbarung"] = {
309623,
},
["Verzauberter Elethiumbarren"] = {
309636,
},
["Heiliger Splitter"] = {
309644,
},
["Zusätzliche Wahl aktivieren"] = {
309670,
},
["Flöte spielen"] = {
309678,
338397,
339737,
346059,
},
["Gesichtslosenmaske der Verbrannten Brücke"] = {
310007,
},
["Gesichtslosenmaske der Langen Nacht"] = {
310008,
},
["Gesichtslosenmaske der Finsteren Vorstellungen"] = {
310010,
},
["Stachelausbruch"] = {
313113,
},
["Gewinn machen: Plus 200"] = {
310089,
},
["Gormhirtenstock"] = {
310105,
311721,
},
["Psychischer Panzer"] = {
314585,
314621,
},
["Seelengestalt"] = {
441764,
441765,
},
["Dunkelsicht"] = {
310195,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Gewinn machen: Plus 100"] = {
310242,
},
["Gewinn machen: Plus 50"] = {
310243,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Conversation - Get Notcied"] = {
310318,
},
["D'yetverkleidung"] = {
310339,
},
["Waffen der Ordnung"] = {
440345,
},
["Nussknackergranate"] = {
321271,
},
["Schattenlandmine"] = {
321283,
},
["Schwungumverteilungsstiefel"] = {
330914,
},
["533L3N-F4LL3"] = {
330338,
},
["Nekrostatischer Mikrokondensator"] = {
332979,
332992,
},
["Optischer Zielvergrößerer"] = {
321536,
},
["Infragrünes Reflexzielfernrohr"] = {
321535,
},
["Wurmlochgenerator: Schattenlande"] = {
310535,
},
["Köder für verlorene Seelzungen"] = {
331688,
},
["Köder für schillernde Stachelmakrelen"] = {
331692,
},
["Köder für Silberkiemenhechte"] = {
331690,
},
["Köder für Pockengrätenfische"] = {
331695,
},
["Köder für Stachelflossenpiranhas"] = {
331699,
},
["Köder für elysische Thaden"] = {
331698,
},
["Die Mittlerangel - Köderaura"] = {
310674,
},
["Feenstaub verstreuen"] = {
310677,
},
["Anima entreißen"] = {
310724,
},
["Phiole voll ätzendem Glibber"] = {
310763,
},
["Ritualgewänder der Kyrianer"] = {
310863,
314669,
},
["Schattengarnumhang"] = {
310898,
},
["Beutel des Handwerkers"] = {
332684,
},
["Twigins Flügel"] = {
341685,
},
["Atem der Sterbenden"] = {
311185,
311186,
311187,
311188,
},
["Elysische Macht"] = {
357996,
364930,
},
["Inspirierender Funke"] = {
311214,
311215,
311216,
311217,
},
["Phiole der Selbstbewahrung"] = {
311248,
},
["Zertifikat des Forschers"] = {
311270,
},
["Stärke des Wächters"] = {
311308,
311309,
311310,
311311,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Quastenblütenpulver werfen"] = {
311385,
},
["Vertrag: Die Aufgestiegenen"] = {
311409,
311458,
},
["Vertrag: Die Wilde Jagd"] = {
311410,
311459,
},
["Vertrag: Die Unvergängliche Armee"] = {
311411,
311460,
},
["Vertrag: Hof der Ernter"] = {
311412,
311457,
},
["Schriftstück der Grabräuberei"] = {
311649,
},
["Kodex des ausgeglichenen Gemüts"] = {
311424,
324029,
},
["Unbeugsamkeitskartenset"] = {
311444,
},
["Vantusrune: Schloss Nathria"] = {
311453,
311685,
},
["Schriftstück fremdartiger Seelenstärke"] = {
311461,
},
["Schriftstück fremdartiger Schlachtrufe"] = {
311462,
},
["Manifestierte Visionen"] = {
311600,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Rastkartenset"] = {
311625,
},
["Unbeugsamkeitskartenset herstellen"] = {
311626,
},
["Gierkartenset herstellen"] = {
311628,
},
["Fäulniskartenset"] = {
311629,
},
["Zu Faols Ruheplatz zurückkehren"] = {
311643,
},
["Insigne der Rajani"] = {
311646,
},
["Insigne des Abkommens von Uldum"] = {
311647,
},
["Läuterungsstein"] = {
311651,
},
["Seuchengeborener Schleim"] = {
312833,
},
["Teleportschriftrolle zum Nexus"] = {
311678,
},
["Schriftrolle des Tirisfallagers"] = {
311681,
},
["Schriftrolle von Darrowehr"] = {
311703,
},
["Schriftrolle des Dämmerwalds"] = {
311704,
311709,
},
["Schriftrolle der Verwüsteten Lande"] = {
311711,
311800,
},
["Schriftrolle des Waldes von Elwynn"] = {
311712,
},
["Schlachtfeldbelobigung"] = {
311724,
},
["Zu Uthers Grabmal zurückkehren"] = {
311749,
},
["Maden auskippen"] = {
311786,
},
["Schriftrolle von Karazhan"] = {
311798,
},
["Reinheitskrug"] = {
311850,
},
["Kornkammerkrug"] = {
311857,
},
["Jadekrug"] = {
311861,
},
["Belebende Juwelendublette"] = {
311870,
},
["Zur Mondlichtung zurückkehren"] = {
311897,
},
["Leerenvernarbte Kröte"] = {
312029,
},
["Leerenvernarbtes Jungtier"] = {
312030,
},
["Nomis Jahrgang"] = {
312049,
},
["Cancel Aura [DNT]"] = {
454716,
},
["Kern der automatisierten Wertschätzung"] = {
312169,
},
["Lager aufschlagen"] = {
1216648,
1217505,
1278769,
},
["Arglistige Transformation"] = {
312455,
},
["Gewalt genießen"] = {
312643,
},
["Gefräßiger Schwarm"] = {
444301,
},
["Die Formlose Leere"] = {
312793,
312794,
312795,
312796,
},
["Kralle von Ha-Li"] = {
312751,
},
["Hoffnungsvernichtergargon"] = {
312753,
},
["Kampfgargon Vrednic"] = {
312754,
},
["Traumlichtrunenhirsch"] = {
312759,
},
["Verzauberter Traumlichtrunenhirsch"] = {
312761,
},
["Schlundgebundener Seelenjäger"] = {
312762,
},
["Finsterbauhartpanzer"] = {
312763,
},
["Sonnentänzer"] = {
312765,
},
["Schneller Düsterhuf"] = {
312767,
},
["Vergoldeter Streuner"] = {
342334,
},
["Zirpende Animilbe"] = {
312776,
},
["Silberspitzenfledderschwinge"] = {
312777,
},
["Selbstlose Opferung"] = {
312813,
},
["Widerhallender Tadel"] = {
440333,
},
["Feenflügel"] = {
331311,
},
["Animaköder"] = {
313058,
},
["Qual im Glas"] = {
313087,
},
["Obsidianklaue"] = {
313148,
313194,
},
["Glitzernde Abgrundmuschel"] = {
313157,
313158,
},
["Spontaner Zorn"] = {
313168,
},
["Masochistisch"] = {
313211,
},
["Übermütig"] = {
313216,
},
["Letzter Griff"] = {
313246,
},
["Ding aus dem Jenseits"] = {
313301,
},
["Der Wahrheit ins Auge sehen"] = {
313377,
},
["Läuternder Trunk"] = {
313397,
},
["Raureifimmunität"] = {
317426,
},
["Glockenklingeln"] = {
313480,
},
["Glimmerstaub"] = {
313483,
},
["Glocke der Schnelligkeit"] = {
313506,
},
["Ketten der Reue"] = {
313512,
},
["Hypnotisierend"] = {
313532,
},
["Drachenflug - Deckung"] = {
313568,
},
["Psychenreißer"] = {
313640,
},
["Alinthpulver verteilen"] = {
313712,
},
["[DNT] Dummy"] = {
1256799,
},
["Manifest des Wahnsinns: Kapitel eins"] = {
313948,
},
["Manifest des Wahnsinns"] = {
314042,
},
["Send Event [DNT]"] = {
403036,
},
["Schleimiges Koagulum"] = {
314070,
},
["Phylakterium zerschmettern"] = {
314080,
},
["Zerlegungsmarkierung"] = {
314081,
},
["Glocke der Erinnerung"] = {
315988,
},
["Todeslotuspulver"] = {
314360,
315150,
},
["Pakt der Seelenpirscher"] = {
356262,
364739,
},
["Darbender Seelendetritus"] = {
356254,
364937,
},
["Schutz der Habsucht"] = {
314359,
},
["Szenenauren abbrechen"] = {
314407,
},
["Leckerer Knochen"] = {
314497,
},
["Bresche des Gladiators"] = {
314572,
314576,
},
["Glimmerfliege verärgern"] = {
314605,
},
["Ny'alothisches Leerenritual"] = {
314631,
},
["Funke der Unerschütterlichen Kraft"] = {
314671,
},
["Hauch des ewigwährenden Geistes"] = {
314689,
},
["Harmonisches Windspiel"] = {
314737,
},
["Animakern leeren"] = {
314924,
},
["Herz einstimmen"] = {
314940,
},
["Echo der Äonen"] = {
314988,
},
["Elfenbeinwolkenschlange"] = {
315014,
},
["Gigantischer Grrloc"] = {
315132,
419567,
},
["Die Ewige Flamme erfüllen"] = {
315152,
},
["Auge der Verderbnis"] = {
315270,
},
["Mu'ar"] = {
315221,
},
["Leerenvernarbter Anubisath"] = {
315225,
},
["Schwarmbrut der Aqir"] = {
315229,
},
["Ra'kim"] = {
315231,
},
["Pellen"] = {
315240,
},
["Schlüsselsteinaffix hinzufügen: Erweckt"] = {
315287,
},
["C'Thummel"] = {
315290,
},
["Leerenvernarbter Hase"] = {
315297,
},
["Leerenvernarbte Katze"] = {
315298,
},
["Leerenvernarbte Ratte"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Leerenvernarbter Käfer"] = {
315303,
},
["Miefer"] = {
315304,
},
["Spektralzaumzeug"] = {
315315,
},
["K'nuffig"] = {
315339,
},
["Verderbtes Tentakel"] = {
315353,
},
["Moderhauch"] = {
315355,
},
["Tunnelgräber der Aqir"] = {
315360,
},
["Groll des Gladiators"] = {
315362,
316008,
},
["Zwergkamel"] = {
315363,
},
["Verfluchter Dünenwächter"] = {
315367,
},
["Bösartiger Lauerer"] = {
315370,
},
["Jadeverteidiger"] = {
315371,
},
["Windfederküken"] = {
315372,
},
["Kriegsschlange der Rajani"] = {
315427,
},
["Foliant der unaussprechlichen Köstlichkeiten"] = {
316389,
},
["Monströse Gliedmaße"] = {
440346,
},
["Meisterhaft"] = {
315529,
315530,
315531,
},
["Vielseitig"] = {
315549,
315552,
315553,
},
["Schwerwiegend"] = {
315554,
315557,
315558,
},
["Augenblick der Klarheit"] = {
315574,
318239,
},
["Vitageladen"] = {
315586,
},
["Schröpfer"] = {
315590,
315591,
315592,
},
["Azeroths Träne"] = {
315613,
315629,
},
["Kunstvoller Voldunaischmuck"] = {
315616,
},
["Exotisch gewürzte Karotte"] = {
315623,
},
["Kriegskupfer der Prachtmeers"] = {
315627,
},
["Foliant des Gezeitensprechers"] = {
315628,
},
["Insigne des gefallenen Soldaten"] = {
315638,
315649,
},
["Figur von Jani"] = {
315663,
},
["Die grasigen Hügel des Drosselrankentals"] = {
315682,
},
["Leerengeladen"] = {
315736,
},
["Kristall transmutieren"] = {
315756,
},
["Drache der Vier Winde"] = {
315847,
},
["Postmampfer"] = {
315987,
},
["Schlüsselsteinkarte festlegen: Operation: Mechagon - Schrottplatz"] = {
316052,
},
["Schlüsselsteinkarte festlegen: Operation: Mechagon - Werkstatt"] = {
316053,
},
["Wüstenmarodeur"] = {
316275,
},
["Himmelsschrecken der Wüstenwanderer"] = {
316276,
},
["Saftigen Knabberer baumeln lassen"] = {
316317,
},
["Bösartige Drohne"] = {
316337,
},
["Schattendorndrohne"] = {
316339,
},
["Bösartiger Schwärmer"] = {
316340,
},
["Zuckender Parasit"] = {
316343,
},
["Schlüpfriger Flinkhuf"] = {
316493,
},
["Vitalität verschlingen"] = {
318294,
},
["Klagender Peitscher"] = {
316627,
},
["Winzklaue"] = {
316628,
},
["Experiment 13"] = {
316629,
},
["Erweckter Gedankenbohrer"] = {
316637,
},
["Kollabierter Fusionskern"] = {
316706,
},
["Moment der Eingebung"] = {
318299,
},
["Rens tapferer Jagdhund"] = {
316722,
},
["Xinlao"] = {
316723,
},
["R'frschng"] = {
316736,
316738,
316739,
316740,
316741,
},
["Geflüsterte Wahrheiten"] = {
316780,
},
["Unbeschreibliche Wahrheit"] = {
318303,
318484,
},
["Frühlingsfellalpaka"] = {
316802,
},
["Entstellte Gliedmaße"] = {
318481,
318482,
318483,
1227297,
},
["Lasst den Ruf ertönen"] = {
316914,
},
["Verwirrender Verstandverschmelzer"] = {
316937,
},
["Ein winziger Winterhut"] = {
316934,
},
["Drachenabstieg"] = {
316944,
},
["Ausgestochenes Auge von N'Zoth"] = {
316985,
},
["Obelisk der Sonne"] = {
316991,
},
["Rasanter Schlag"] = {
429373,
436463,
},
["Veteranen rekrutieren: Lanzenkämpfer von Ramkahen"] = {
317057,
},
["Veteranen rekrutieren: Funkenrufer der Rajani"] = {
317059,
},
["Missionen, 8.3 - Das Abkommen von Uldum - Truppen freigeschaltet"] = {
317063,
},
["Missionen, 8.3 - Rajani - Truppen freigeschaltet"] = {
317064,
},
["Zwielichtverwüstung"] = {
318276,
318477,
318478,
1225045,
},
["Sonnenerwärmtes Fellknäuel"] = {
317177,
},
["Haubenlockes Glattrasurset"] = {
317204,
},
["Leerenberührter Schädel"] = {
317210,
318407,
},
["Dämmermoorelixier"] = {
317216,
},
["Leerenberührtes Souvenirtotem"] = {
317938,
},
["Leerententakelhaustierleine"] = {
317219,
},
["Überempfindliche Leerenbrille"] = {
317222,
},
["Unendliche Sterne"] = {
318274,
318487,
318488,
1227211,
},
["Illusion: Leerenschneide"] = {
317273,
},
["Heimtückisches Gift"] = {
1302568,
},
["Linderungsblüte"] = {
317741,
},
["Reife saftigleckere Karotte"] = {
317742,
},
["Drakonische Ermächtigung"] = {
317860,
},
["Chiffre der Befreiung"] = {
317978,
},
["Seidige Schimmermotte"] = {
318051,
},
["Fledderflügel des Todesbringers"] = {
318052,
},
["Vesperglocke des Schleierflugs"] = {
318107,
},
["Ungezieferzersetzer"] = {
318164,
331009,
331015,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Strömende Lebenskraft"] = {
318270,
318495,
318499,
},
["Geschärfter Verstand"] = {
318269,
318494,
318498,
},
["Rasender Puls"] = {
318266,
318492,
318496,
},
["Schattendornjungtier"] = {
318300,
318321,
318333,
},
["Standhafte Entschlossenheit"] = {
318378,
},
["Veteranen rekrutieren: Nahkampftrupp"] = {
318427,
},
["Veteranen rekrutieren: Fernkampftrupp"] = {
318428,
},
["Veteranen rekrutieren: Berittener Trupp"] = {
318429,
},
["Veteranen rekrutieren: Schwimmfähiger Trupp"] = {
318430,
},
["Aqirgelege"] = {
318453,
},
["Ausbrüten"] = {
318542,
},
["Privatvorführung"] = {
318593,
},
["Allsehende Augen"] = {
318571,
},
["Renny"] = {
318876,
},
["Versiegelte Schriftrolle der Seelenfäule erschaffen"] = {
319035,
},
["Blütenfeld"] = {
319191,
},
["Zerbrochener Animakristall"] = {
319892,
},
["Schicklichkeit im Ödland"] = {
319983,
},
["Mit Schleim bedeckt"] = {
378423,
379011,
},
["Schleimschröpfer"] = {
320616,
},
["Niyas Werkzeuge: Kletten"] = {
320659,
},
["Niyas Werkzeuge: Gift"] = {
320660,
},
["Kräftig schütteln"] = {
320669,
},
["Schmerzbrechender Psalm"] = {
336165,
},
["Grausiger Eiszapfen"] = {
333393,
},
["Dreieiniger Schutz"] = {
333373,
},
["Klaue von Endereth"] = {
337038,
},
["Bombenbola"] = {
321295,
},
["Rückmeldung: Baronin Vashj"] = {
321317,
321546,
},
["Erntehaken"] = {
330485,
},
["Temels Festplanungsbuch"] = {
321443,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
},
["Rückmeldung: Lady Mondbeere"] = {
321484,
321551,
},
["Rückmeldung: Die Gräfin"] = {
321485,
321584,
},
["Rückmeldung: Mikanikos"] = {
321486,
321555,
},
["Rückmeldung: Ehrengast 5"] = {
321487,
},
["Rückmeldung: Ehrengast 6"] = {
321488,
},
["Tricksersicht"] = {
321578,
},
["Rückmeldung: Alexandros Mograine"] = {
321586,
},
["Rückmeldung: Jagdhauptmann Korayn"] = {
321589,
},
["Rückmeldung: Polemarch Adrestes"] = {
321591,
},
["Rückmeldung: Rendel und Knüppelfratze"] = {
321593,
},
["Rückmeldung: Choofa"] = {
321597,
},
["Rückmeldung: Grufthüter Kassir"] = {
321599,
},
["Rückmeldung: Dromanin Aliothe"] = {
321601,
},
["Rückmeldung: Großmeister Vole"] = {
321603,
},
["Rückmeldung: Kleia und Pelagos"] = {
321605,
},
["Rückmeldung: Seuchenerfinder Marileth"] = {
321607,
},
["Rückmeldung: Sika"] = {
321609,
},
["Vertrag: Traditionelle Dekorationen"] = {
321611,
},
["Vertrag: Mysteriöse Spiegel"] = {
321613,
},
["Vertrag: Erinnerungen an die Sterblichkeit"] = {
321615,
},
["Vertrag: Dekoration 4"] = {
321617,
},
["Vertrag: Rituale der Buße"] = {
321619,
},
["Vertrag: Blick in die Wildnis"] = {
321621,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Vertrag: Der Verschüttete Kelch"] = {
321637,
},
["Vertrag: Unterhaltung 4"] = {
321639,
},
["Vertrag: Tubbins' Teekränzchen"] = {
321641,
},
["Vertrag: Deliziöse Desserts"] = {
321643,
},
["Vertrag: Pilz Surprise"] = {
321645,
},
["Vertrag: Erfrischung 4"] = {
321647,
},
["Vertrag: Freiwillige Venthyr"] = {
321649,
},
["Vertrag: Steingeborene Reservisten"] = {
321651,
},
["Vertrag: Maldraxxische Armee"] = {
321656,
},
["Vertrag: Sicherheit 4"] = {
321658,
},
["Animapflock"] = {
326980,
},
["Trank der verhüllenden Essenz"] = {
321899,
},
["Himmlische Munition"] = {
345539,
345542,
345543,
},
["Blendrauch"] = {
321985,
},
["Verkleidung: Schlundratte"] = {
322006,
},
["Flüchtige Raserei"] = {
322013,
},
["Trank des Animaopfers"] = {
322302,
},
["Animablüte platzieren"] = {
322325,
},
["Schattenstahlhelm"] = {
322590,
},
["Schattenstahlschulterstücke"] = {
322593,
},
["Hainkräftigung"] = {
322721,
},
["Feiges Strategem"] = {
336747,
},
["Katalysatorinfusion"] = {
323169,
},
["Bonus: Animaversetztes Wasser"] = {
323208,
},
["Bonus: Ehrenkrone"] = {
323289,
},
["Bonus: Verzauberte Kommode"] = {
323290,
},
["Bonus: Sprungpilze"] = {
323291,
},
["Bonus: Sammelglocke"] = {
323293,
},
["Bonus: Tubbins' Glücksteekanne"] = {
323294,
},
["Bonus: Knochenknackers Knochen"] = {
323295,
},
["Bonus: Fest am Gräberbecken"] = {
323296,
},
["Bonus: Bonus 9"] = {
323297,
},
["Bonus: Renngenehmigung"] = {
323298,
},
["Bonus: Bonus 11"] = {
323299,
},
["Bonus: Bonus 14"] = {
323300,
},
["Bonus: Bonus 13"] = {
323301,
},
["Bonus: Bonus 12"] = {
323302,
},
["Bonus: Bonus 15"] = {
323303,
},
["Schlüssel zu Stock 6"] = {
323596,
},
["Schlüssel zu Stock 11"] = {
323598,
},
["Schlüssel zu Stock 16"] = {
323600,
},
["Schlüssel zu Stock 21"] = {
323601,
},
["Hände reinigen"] = {
323602,
},
["Seelentreter"] = {
323609,
},
["Geistinfusion"] = {
323617,
},
["Die Jagd"] = {
440340,
},
["Gedankenspiele"] = {
440339,
},
["Seelenvitalität"] = {
323755,
},
["Ewiges Geplänkel"] = {
323760,
},
["Ewige Grenzen"] = {
323761,
},
["Heilige Werte"] = {
323762,
},
["Konvokation der Geister"] = {
440335,
},
["Gefräßiger Schleim"] = {
323826,
},
["Pulver verteilen"] = {
323836,
},
["Flügelstichwurfspeer"] = {
323925,
},
["Kopf entfernen"] = {
323959,
},
["Fläschchen des Teamgeists"] = {
324038,
},
["Schweres Gramlederrüstungsset"] = {
324088,
},
["Schlüssel zu Stock 26"] = {
324179,
},
["Schlüssel zu Stock 31"] = {
324180,
},
["Schlüssel zu Stock 36"] = {
324181,
},
["Schlüssel zu Stock 41"] = {
324182,
},
["Ewige Flamme einsammeln"] = {
324280,
},
["Kill Credit [DNT]"] = {
345283,
345284,
371173,
379042,
382910,
383711,
383720,
383721,
398425,
401143,
404863,
404886,
453108,
463341,
1237190,
1270789,
1286182,
},
["Alchemistische Langlebigkeit"] = {
324375,
},
["Kulinarische Langlebigkeit"] = {
324376,
},
["Gramledergeschirr"] = {
324454,
},
["Angeleinte Glimmerfliegen"] = {
343958,
},
["Verderbnis - Tödlicher Schwung 1"] = {
324680,
},
["Ewige Werte"] = {
324773,
},
["Dismiss [DNT]"] = {
358933,
},
["Entstauben"] = {
384855,
},
["Todeschakram"] = {
440343,
},
["Taktiken der Wilden Jagd"] = {
325066,
},
["Weihglocke"] = {
325142,
},
["Eisenstacheln"] = {
351867,
},
["250 Stygia"] = {
325275,
},
["3 befreite Seelen"] = {
325318,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Erinnerung extrahieren"] = {
336571,
336679,
337132,
337365,
337487,
339388,
339569,
339821,
340373,
340386,
},
["Chiffre des Rückzugs"] = {
325624,
},
["Archonischer Resonator"] = {
325651,
},
["Seidenschreiter beruhigen"] = {
325722,
326008,
},
["Adaptiver Schwarm"] = {
440342,
},
["Insigne der Armee der Dunkelheit"] = {
325776,
},
["Opfergabe hinterlassen"] = {
325786,
},
["Ruhm"] = {
353577,
364934,
},
["Urzeitliche Welle"] = {
440347,
},
["Ardenwaldruhestein"] = {
326064,
},
["Beherrschen"] = {
326260,
345180,
},
["Kriegshorn des Barons"] = {
326315,
},
["Dampfschuppeneinäscherer"] = {
326390,
},
["Der 16. Geburtstag von WoW"] = {
326396,
},
["Zusammengenähter Überraschungskuchen"] = {
326411,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Kranz werfen"] = {
326457,
},
["Chordy rufen"] = {
326525,
},
["Heirmirs Arsenal: Markgefüllter Edelstein"] = {
326572,
},
["Kheins Runenklinge"] = {
326741,
},
["Beutel voller gruseliger Krabbler"] = {
326750,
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
["Dorniger Ring"] = {
338388,
},
["Fliegenfalle rufen"] = {
327002,
},
["Konstrukt wiederherstellen"] = {
329065,
},
["Monströse Unterstützung"] = {
331389,
},
["Faelinienstampfen"] = {
440196,
},
["Träume fangen"] = {
327166,
},
["Atticus rufen"] = {
327203,
},
["Gormling werfen"] = {
327259,
339634,
346010,
},
["Animafalle"] = {
327271,
},
["Elementarumleitung"] = {
327273,
},
["Kaltfront"] = {
327284,
436573,
436577,
},
["Rückmeldung: Steinkopf"] = {
327299,
},
["Rückmeldung: VIP 17"] = {
327303,
},
["Rückmeldung: VIP 18"] = {
327308,
},
["Rückmeldung: VIP 19"] = {
327313,
},
["Rückmeldung: VIP 20"] = {
327318,
},
["Entspannt"] = {
415842,
},
["Temporale Krümmung"] = {
327351,
},
["Leichenhund beschwören"] = {
327360,
},
["Beherrschung der Disziplinen"] = {
327365,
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
["Riesige Massakerklaue"] = {
327405,
},
["Boshafte Kriegsspinne"] = {
327407,
327408,
},
["Erweitertes Potenzial"] = {
327489,
},
["Gletscherfragmente"] = {
327492,
},
["Marz rufen"] = {
327556,
},
["Rosenpustel rufen"] = {
327580,
},
["Blutwalzer"] = {
345431,
345432,
},
["Pfeifen"] = {
327618,
},
["Erlass: Baronin Vashjs Gunst"] = {
327766,
},
["Erlass: Baronin Vashjs Hochachtung"] = {
327767,
},
["Erlass: Baronin Vashjs Gabe"] = {
327769,
},
["Unerschütterliche Entschlossenheit"] = {
327782,
327783,
327785,
},
["Treantenspross"] = {
327824,
},
["Todespfefferfäulnis"] = {
327829,
},
["Verjüngender Zweig"] = {
343656,
},
["Mephiles umschlingen"] = {
327923,
},
["Ausgehöhltes Fleddermaushorn"] = {
328192,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Die Vergangenheit loslassen"] = {
328257,
},
["Kampfmeditation"] = {
328266,
},
["Heilige Wiederherstellung"] = {
328301,
},
["Sepsis"] = {
440332,
},
["Sündenstein anbieten"] = {
328524,
},
["Schneidende Winde"] = {
433082,
433184,
433185,
433186,
},
["Endmorastentzug"] = {
328603,
},
["Tödlicher Tanz"] = {
363736,
364438,
},
["Dunkelmond-Kartenset: Unbeugsamkeit"] = {
328741,
},
["Eine goldene Perspektive"] = {
328891,
},
["Aufkeimende Ambition"] = {
328902,
},
["Neidischer Schimmer"] = {
328906,
},
["Sprigganblume 02 beschwören"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["Stolze Sünden"] = {
329012,
},
["Besonders klebrige Spinnweben"] = {
329023,
},
["Begrenzter Heiligwiderstand"] = {
329028,
},
["Luxuriöse Feder"] = {
329049,
},
["Schattenhafte Hasenpfote"] = {
329058,
},
["Hydra ausnehmen"] = {
329074,
},
["Hydrodynamischer Beschleuniger"] = {
329169,
},
["Spinnchen!"] = {
329177,
},
["Verformter Spiegel"] = {
335253,
},
["Musik der Bastion"] = {
329289,
344873,
344912,
},
["Signet der Gequälten Könige"] = {
335266,
},
["Dunkelmond-Kartenset: Gier"] = {
329446,
},
["Schlummerholzband"] = {
329490,
},
["Fauldornspross"] = {
329536,
},
["Fragment werfen"] = {
329582,
},
["Braufestbrezelschüssel"] = {
329585,
},
["Braufestbierbrezel"] = {
329593,
},
["Partikel zusammenfügen"] = {
329634,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Drakas Schlachthorn"] = {
329690,
350532,
},
["Gravimetrischer Störer"] = {
330744,
},
["Blutroter Chor"] = {
344806,
},
["Ätzende Flüssigkeit"] = {
329756,
},
["Ketten der Verheerung"] = {
336735,
},
["Zugespitzter Mut"] = {
329778,
},
["Tiefenbebenstein"] = {
336739,
},
["Schattengrifftotem"] = {
329878,
331523,
},
["Glimmr"] = {
329900,
},
["+20 Ingenieurskunst der Schattenlande"] = {
329998,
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
["Unbändiger Wechselbalg"] = {
330080,
330733,
330734,
330747,
330765,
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
["Unergründliches Quantengerät"] = {
330323,
348098,
},
["Animaregulator platzieren"] = {
330548,
},
["Todesgottmaske"] = {
330596,
},
["Orischwimmer"] = {
330634,
},
["Ensemble: Stoffrüstung des gefürchteten Aspiranten"] = {
330794,
330798,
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
["Sprungpilz"] = {
1268773,
},
["PHA7-YNX"] = {
330997,
331007,
},
["Pockensturm"] = {
331011,
},
["Wurzelbombe"] = {
331150,
},
["Seelenschmiedeglut"] = {
336745,
},
["Steinscheusalsucher"] = {
331263,
},
["Botschafterreserve"] = {
331354,
},
["Klein Eddie"] = {
331427,
},
["Konstruktverkleidung"] = {
331630,
},
["Akribische Vorbereitung"] = {
331580,
},
["Unerschrockener Duellant"] = {
331584,
},
["Abenteuerlustig"] = {
331586,
},
["Gieriger Hunger"] = {
331624,
363737,
},
["Seelengeschmiedeten Kern zerstören"] = {
331674,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["Insigne der Nachtfae"] = {
331869,
},
["Supervirus"] = {
334974,
},
["Sündenamalgam"] = {
331938,
331940,
331941,
331943,
331944,
331945,
331948,
331949,
331950,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332122,
},
["Seelenvoller Heiltrank"] = {
331974,
},
["Seelenvoller Manatrank"] = {
331978,
},
["Heiliges Blocken"] = {
332121,
},
["Bröselnder Sündenstein"] = {
332134,
},
["Ausrüstung der Insel des Verbannten"] = {
332194,
},
["Phobische Pheromone"] = {
335177,
},
["Rostige Gargonkette"] = {
332211,
},
["Glitzernde Gesichtscreme"] = {
332214,
},
["Quietsch!"] = {
332235,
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
["Himmelsschreitergleiter"] = {
332308,
},
["Seelenfresser des sündigen Gladiators"] = {
332400,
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
["Pustelrückenbluthauer"] = {
332478,
},
["Blutstachel"] = {
332480,
},
["Schädeleber des Knochenspalters"] = {
332482,
},
["Blutrünstiger Bluthauer"] = {
332484,
},
["Brons Aufruf zum Handeln"] = {
333950,
},
["Sündensteine"] = {
332563,
},
["Manipulierte Truhe"] = {
437334,
},
["Traumstaub"] = {
418336,
},
["Arkane Harmonie"] = {
332769,
},
["Großreinemachen"] = {
332770,
},
["Resonieren"] = {
351340,
},
["Schreckliche Fledderschwinge"] = {
332882,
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
["Gargon der Inquisition"] = {
332923,
},
["Sündensturzgargon"] = {
332927,
},
["Sturmladung"] = {
332928,
},
["Gruftgargon"] = {
332932,
},
["Kampfgargon der Begierde"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Grabsteinkampfgargon"] = {
333021,
},
["Kampfgargon Silessa"] = {
333023,
},
["Treuer Fresser"] = {
333027,
},
["Fiebernde Zauberformel"] = {
333030,
},
["Eingedämmte endlose Explosion"] = {
356259,
364938,
},
["Abendrot und Morgenrot"] = {
337746,
},
["Geschmolzener Himmelssturz"] = {
333167,
},
["Trank schleudern"] = {
333213,
},
["Amulett der Seelenstärke"] = {
337260,
},
["Unvergängliche Wut"] = {
355297,
},
["Bauplan lernen"] = {
335623,
},
["Segen des Sonnenkönigs"] = {
333313,
},
["Samen des ungezügelten Wachsens"] = {
356218,
364735,
},
["Elementarverbunden"] = {
356250,
364734,
},
["Verkleidung des Hauses Zornmeer"] = {
333367,
},
["Belebender Schattenstaub"] = {
340080,
},
["Sonni"] = {
333570,
},
["Besessenenverkleidung"] = {
333625,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333658,
333659,
333660,
},
["Dunkelmond-Kartenset: Rast"] = {
333721,
},
["Gespinst der Rast"] = {
333734,
},
["Errötender Spinnling"] = {
333794,
},
["Zornling"] = {
333795,
},
["Gebundene Lichtbrut"] = {
333796,
},
["Belebter Foliant"] = {
333797,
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
["Dal"] = {
333819,
},
["Blutrotes Fledderschwingenjunges"] = {
333865,
},
["Violettes Fledderschwingenjunges"] = {
333868,
},
["Dunkelmond-Kartenset: Fäulnis"] = {
333885,
},
["Eitriger Ausbruch"] = {
347047,
},
["Ein dunkler Gesang"] = {
334080,
},
["9.0 PvP-Macht"] = {
334108,
},
["Ruhiger Water"] = {
334138,
},
["Perlschwingenreiher"] = {
334139,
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
["Faetraumfänger herstellen"] = {
334176,
},
["Kristallisiertes Sekret"] = {
334271,
},
["Schwindlicht"] = {
334292,
},
["Unvollkommene Verwandlung"] = {
334307,
},
["Widerwärtiges Gebrechen"] = {
334311,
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
["Umfassende Kampfkünste"] = {
334345,
},
["Rieseneichel"] = {
334348,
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
["Stachelschlundhainmalmer"] = {
334364,
},
["Blasser Säureschlund"] = {
334365,
},
["Wilder Glimmerpelzstreuner"] = {
334366,
},
["Phalynx der Loyalität"] = {
334382,
},
["Phalynx der Demut"] = {
334386,
},
["Phalynx des Mutes"] = {
334391,
},
["Werkzeuge kombinieren"] = {
334397,
},
["Phalynx der Reinheit"] = {
334398,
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
["Rote Kopfkerze"] = {
334413,
},
["Barriere des Wächters"] = {
334428,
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
["Trank der ungewöhnlichen Stärke"] = {
334436,
},
["\"Geborgter\" Seelenstein"] = {
334438,
},
["Animarückstände"] = {
334443,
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
["Taschenglut"] = {
334458,
},
["Todeswandler der Wiederherstellung"] = {
334482,
},
["Festlicher rosa Hut"] = {
334499,
},
["Bryndaors Macht"] = {
334501,
},
["Band des Jägersmanns"] = {
344384,
344400,
},
["Schleimiges zehrendes Organ"] = {
334512,
},
["Blutrote Runenwaffe"] = {
334525,
},
["Faefestmaske"] = {
334537,
},
["Krone des Rechtschaffenen"] = {
334548,
},
["Blutschattens Herrschaft"] = {
334580,
},
["Koltiras Gunst"] = {
334583,
},
["Aschewolke"] = {
334647,
},
["Undurchsichtige Asche"] = {
334667,
},
["Seelenpirscherfalle werfen"] = {
334670,
},
["Zyklonische Chroniken"] = {
334680,
},
["Griff des Ewigwährenden"] = {
334724,
},
["Foliant der Macht"] = {
334768,
386859,
},
["Geschwaderzusammenhalt"] = {
334776,
},
["Goldene Wolkenfeder"] = {
334789,
},
["Silberne Terokralle beschwören"] = {
334793,
},
["Finstra"] = {
334796,
},
["Hellschuppenjunges"] = {
334798,
},
["Beflügelnde Präsenz"] = {
334802,
},
["Angereicherte Faser"] = {
334833,
},
["Reanimierter Schlurfer"] = {
334836,
},
["Gargonabrichtung"] = {
334850,
},
["Ätzender Dreck"] = {
334863,
},
["Klebriger Dreck"] = {
347411,
},
["Ruf des Krieges"] = {
334885,
},
["Verzweifelnde Reflexion"] = {
334886,
},
["Rasendes Monstrum"] = {
334888,
},
["Gewissheit des Todes"] = {
334898,
},
["Vor Zorn berstend"] = {
334935,
},
["Flammen des Mutes"] = {
334962,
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
["Rosa Glimmerfliege beschwören"] = {
334989,
},
["Olivgrüne Drachenschildkröte beschwören"] = {
334991,
},
["Silberpanzerschnapper beschwören"] = {
335050,
},
["Goldtatzenwelpe"] = {
335053,
},
["Schneeweißchen"] = {
335056,
},
["Orangefarbenen Vulpin beschwören"] = {
335060,
},
["Roten Vulpin beschwören"] = {
335062,
},
["Vergoldeter Water"] = {
335076,
},
["Silbernen Kranich beschwören"] = {
335080,
},
["Verschlungener Water"] = {
335083,
},
["Indigo"] = {
335085,
},
["Kühnes Himmelsfohlen"] = {
335087,
},
["Beeinflussbarer Fresser"] = {
335102,
},
["Springer"] = {
335214,
1305392,
},
["Reiterhaken"] = {
335216,
},
["Donnerfürst"] = {
335229,
},
["Der Wall"] = {
335239,
},
["Schlachtenfürst"] = {
335274,
},
["Zehnteintreiber"] = {
335276,
},
["Äonische Lyra"] = {
335437,
},
["Ausbeuter"] = {
335451,
},
["Ausdauernder Schlag"] = {
335458,
},
["Fledermausfratze"] = {
335484,
},
["Kadenz von Fujieda"] = {
335555,
},
["Tasche mit Munition"] = {
356264,
364741,
},
["Todesmacher"] = {
335567,
},
["Vesperglocke der Klarheit"] = {
356503,
},
["Amulett des Eifers"] = {
338127,
},
["Wille des Berserkers"] = {
335594,
},
["Amulett der Hartnäckigkeit"] = {
338075,
},
["Amulett der Zwietracht"] = {
338130,
},
["Amulett der Stärkung 5"] = {
335624,
},
["Amulett des Fokus"] = {
335845,
},
["Schriftrolle der Teleportation: Theater der Schmerzen"] = {
335671,
},
["Oonars Arm"] = {
335698,
},
["Siegel der schmerzhaften Erinnerungen"] = {
335700,
},
["Harmonische Konvergenz"] = {
335714,
},
["Revanche"] = {
335718,
},
["Korpulenter Knochenhauer"] = {
335753,
},
["Schädlicher Knochenhauer"] = {
335755,
},
["Seismischer Nachhall"] = {
335758,
},
["Leuchtender Netzweber"] = {
335762,
},
["Knochenweberjungtier"] = {
335764,
},
["Huschender Giftspucker"] = {
335765,
},
["Suche nach Darion"] = {
335785,
},
["Kummerfluch"] = {
335840,
},
["Amulett der Stärkung 7"] = {
335852,
},
["Öl der ätherischen Kraft"] = {
335861,
},
["Sündenstein zerstören"] = {
335862,
},
["Irdene Harmonie"] = {
335886,
},
["Urzeitlicher Flutenkern"] = {
335889,
},
["Gezeitentotem des Geistwandlers"] = {
335891,
},
["Jonats Naturfokus"] = {
335893,
},
["Urzeitliche Lavaauslöser"] = {
335895,
},
["Wolfsknochen des Hexendoktors"] = {
335897,
},
["Vermächtnis der Frosthexe"] = {
335899,
},
["Klammer"] = {
335962,
},
["Blubbernde Pustel"] = {
335966,
},
["Melvin der Schüchterne"] = {
335969,
},
["Seuchenlauslarve"] = {
335972,
},
["Leichenlauslarve"] = {
335974,
},
["Schlemmende Larve"] = {
335977,
},
["Zuckendes Rückgrat"] = {
335979,
},
["Rückgrat"] = {
335980,
},
["Der Bußfertige"] = {
336011,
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
["Zehennagel"] = {
336024,
},
["Mu'dud"] = {
336030,
},
["Fäulnisflüglerbrummer"] = {
336031,
},
["Markzahn"] = {
336036,
},
["Kahler Fledderflügel"] = {
336038,
},
["Grauenhafter Fledderflügel"] = {
336039,
},
["Knochenvernähter Fleischroc"] = {
336041,
},
["Bulliger Todesroc"] = {
336042,
},
["Räuberischer Seuchenroc"] = {
336045,
},
["Überlebensfertigkeiten"] = {
336055,
},
["Lavarückstrom des Windsprechers"] = {
336063,
},
["Unbeirrbarer Abendläufer"] = {
336064,
},
["Reflektierende Wolke"] = {
336069,
},
["Schattenflammenprisma"] = {
336143,
},
["Schneller Träger"] = {
336159,
},
["Roben des Kollaborateurs"] = {
336178,
},
["Duellform"] = {
336219,
},
["Klatsch verbreiten"] = {
336238,
},
["Wohltuender Schatten"] = {
336239,
},
["Kultivierter Gaumen"] = {
336243,
},
["Schleimwurf"] = {
336253,
},
["Blitzkonzentration"] = {
336266,
},
["Blutschmauserspinnling"] = {
336311,
},
["Harmonischer Apparat"] = {
336314,
},
["Anima einlagern"] = {
336327,
336456,
345706,
347555,
},
["Kauterisierende Schatten"] = {
336370,
},
["Kritischer Widerstand"] = {
336371,
},
["Pulsierender Lichtschild"] = {
336465,
},
["Sprung der Himmel"] = {
336470,
},
["Auffüllen"] = {
336506,
},
["Kristalline Reflexion"] = {
336507,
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
["Dörrhainsteinling"] = {
336586,
},
["Wedel des Erweckers"] = {
336588,
},
["Wacht der Königinnenwache"] = {
336592,
},
["Seelensieberwurzeln"] = {
336606,
},
["Elementares Gleichgewicht"] = {
336730,
},
["Flammender Untergang des Himmelsbrechers"] = {
336734,
},
["Tief verwurzelte Elemente"] = {
336738,
},
["Erinnerung der Ahnen"] = {
336741,
},
["Nesingwarys Fallenapparat"] = {
336743,
},
["Schlüssel des Todessprechers"] = {
336784,
},
["Alphabefehl"] = {
336819,
},
["Kobrastich des Flammenschürers"] = {
336822,
},
["Flamme der Schlacht"] = {
336841,
346746,
},
["Durchbohrende Fänge des Rylakjägers"] = {
336844,
},
["Zielsicherheit der Adlerkralle"] = {
336849,
},
["Schlagendes Herz einer Monstrosität"] = {
336865,
},
["Glutfokus"] = {
336866,
},
["Täuschung des Schlangenpirschers"] = {
336870,
},
["Geheimnisse der unablässigen Wacht"] = {
336878,
},
["Zwillinge der Sonnenpriesterin"] = {
336897,
},
["Verwirrende Stöße des Rylakjägers"] = {
336901,
},
["Injektoren für latentes Gift"] = {
336902,
},
["Knochenfragmente des Schlächters"] = {
336907,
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
["Aufwertung: Gästeliste"] = {
336986,
336987,
336988,
},
["Sündenherz"] = {
337031,
},
["Wissensgewinn"] = {
337039,
},
["Relikt der dämonischen Synergie"] = {
337057,
},
["Erlass: Mikanikos' Gabe"] = {
337086,
},
["Erlass: Mikanikos' Hochachtung"] = {
337088,
},
["Erlass: Mikanikos' Gunst"] = {
337089,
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
["Bösartiger Zorn"] = {
337122,
},
["Implosives Potenzial"] = {
337135,
},
["Schreckensruf des grimmigen Inquisitors"] = {
337141,
},
["Mächte des gehörnten Alptraums"] = {
337146,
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
["Brennender Kern der Spinnenbedrohung"] = {
337159,
},
["Glut der Azj'Aqir"] = {
337166,
},
["Wahnsinn der Azj'Aqir"] = {
337169,
},
["Yu'lons Flüstern"] = {
337225,
},
["Sturm des Lichtbringers"] = {
337257,
},
["Glut der diabolischen Gewandung"] = {
337272,
},
["Sturmbräus letztes Fass"] = {
337288,
},
["Mächtiger Ausschank"] = {
337290,
},
["Kondensator des letzten Kaisers"] = {
337292,
},
["Tolle Rolle"] = {
337294,
},
["Tödliche Berührung"] = {
337296,
},
["Freude des Beschwörers"] = {
337298,
},
["Gormproteinschub"] = {
337317,
},
["Gormquicheplatte"] = {
337319,
},
["Meisterhafte Taktiken"] = {
337322,
337323,
337324,
},
["Fluoreszenz"] = {
337327,
},
["Bestrahlter Schleim"] = {
337328,
},
["Hyperreaktiver Schleim"] = {
337329,
},
["Kiefers Himmelsgriff"] = {
337334,
},
["Umwölkter Fokus"] = {
337343,
},
["Träne des Morgens"] = {
337473,
},
["X'anshi, Rückkehr von Erzbischof Benedictus"] = {
337477,
},
["Xuens Schlachtrüstung"] = {
337481,
},
["Jadezündung"] = {
337483,
},
["Klagelied von Orophea"] = {
337486,
},
["Kollektive Qual"] = {
337504,
},
["Halbriesenermächtigung"] = {
337532,
},
["Dunkelblicksegen"] = {
337534,
},
["Teufelsflammenverstärkung"] = {
337545,
},
["Shaohaos Macht"] = {
337570,
},
["Das Wahnsinnige Paragon"] = {
337594,
},
["Uthers Hingabe"] = {
337600,
},
["Schwung des Frontkämpfers"] = {
337638,
},
["Das Richturteil des Magistrats"] = {
337681,
},
["Unbeständiger Teufelskern"] = {
337685,
},
["Butlervertrag"] = {
337694,
},
["Feuriger Schwefel"] = {
345154,
},
["Amulett der Schnelligkeit"] = {
337766,
},
["Infloreszenz des Sonnenbrunnens"] = {
337777,
},
["Schattenbrecher, der Sonnenaufgang"] = {
337812,
},
["Graviertes Siegel des heiligen Rächers"] = {
337831,
},
["Schlüsselsteinkarte festlegen: Die Nekrotische Schneise"] = {
337836,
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
},
["Herrschaft der Endlosen Könige"] = {
337850,
},
["Mordsurlaub"] = {
337921,
},
["Versengte Leidenschaften"] = {
338138,
},
["Stärke des Blutes"] = {
338385,
},
["Provostendienst: Materiallagerung"] = {
338386,
},
["Frisierspiegel"] = {
338414,
338585,
},
["Seelenerfrischung"] = {
338447,
358523,
},
["Echo von Eonar"] = {
338477,
},
["Hellfunks Flaschenflamme"] = {
338502,
},
["Symbiotische Beziehung"] = {
338506,
338507,
},
["Illusion: Sündenzorn"] = {
338542,
},
["Illusion: Sündenschneide"] = {
338554,
},
["Eid des Druidenältesten"] = {
338608,
},
["Kreislauf aus Leben und Tod"] = {
338657,
},
["Trunk der tiefen Konzentration"] = {
338658,
},
["Oneths klare Vision"] = {
338661,
},
["Urzeitlicher Arkanpulsar"] = {
338668,
},
["Empfehlungsschreiben für Premiumfestplaner"] = {
338674,
},
["Kaja'Grips!"] = {
338715,
},
["Ein wenig sprudelnde Würze"] = {
338736,
},
["Die örtliche Band bewerben"] = {
338740,
},
["Vitalitätsopfer"] = {
338743,
},
["Seelenumhang des Assassinen"] = {
338784,
},
["Üppige Infusion"] = {
338829,
},
["Die Lektion des Dunklen Titanen"] = {
338831,
},
["Vision des unendlichen Wachstums"] = {
338832,
},
["Ruf der Herrschaft erschaffen"] = {
339047,
},
["Andenken an Ursocs Wut"] = {
339056,
},
["Drittes Auge des Kerkermeisters"] = {
339058,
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
["Gelüst des Eliteraubtiers"] = {
339139,
},
["Auge der furchteinflößenden Symmetrie"] = {
339141,
},
["Katzenaugenkuriosität"] = {
339144,
},
["Fläschchen des abscheulichen Widerstands"] = {
339227,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["Dornenranken der ewigen Kälte"] = {
339303,
},
["Norgannons Klugheit"] = {
339340,
},
["Gemurmel im Dunkel"] = {
339343,
},
["Urteilsspruch der Richterin"] = {
339344,
},
["Sephuz' Proklamation"] = {
339348,
},
["Stabiler Phantasmaköder"] = {
339351,
},
["Sabrina rufen"] = {
339451,
},
["Glimmernder Staub"] = {
339517,
346438,
},
["Ruf der Herrschaft"] = {
339536,
},
["Sündenmähre Graumähne"] = {
339588,
},
["Steinhautfledderschwingenjunges"] = {
339590,
},
["Verlorener Federkiel"] = {
339593,
},
["Waldschlucker"] = {
339632,
},
["Der Zinnengraf"] = {
339668,
},
["Sündensturzkreischer"] = {
339670,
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
["Glimmerlicht"] = {
339700,
},
["Sternenlaterne"] = {
339723,
},
["Besserung der Träumerin"] = {
339735,
},
["Gleichgewicht aller Dinge"] = {
339942,
},
["Verwitterter Traumbinder"] = {
339949,
},
["Larionleckerli"] = {
339950,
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
["Pilz-Li"] = {
339976,
},
["Belesen"] = {
339979,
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
["Runenlichtspringer"] = {
339997,
},
["Nebelspringer"] = {
339998,
},
["Schimmergeästhorter"] = {
339999,
},
["Sir Reginald"] = {
340002,
},
["Chiffre der Vertuschung"] = {
340046,
},
["Band der Raserei"] = {
340053,
},
["Lycaras flüchtiger Blick"] = {
340059,
},
["Fiep!"] = {
340067,
},
["Sündenbehafteter Todeswandler"] = {
340068,
},
["Mal des Meisterassassinen"] = {
340076,
},
["Lebhafte Drachenfeder"] = {
340077,
},
["Winzige vergiftete Klinge"] = {
340078,
},
["Essenz des Blutzahns"] = {
340079,
},
["Bestechender Halunke"] = {
340081,
},
["Insigne von Zoldyck"] = {
340083,
},
["Notlösung des Dämmergängers"] = {
340084,
},
["Grünhauts Ruten"] = {
340085,
},
["Argliststalisman"] = {
340086,
},
["Verborgene Donnerbüchse"] = {
340088,
},
["Akaaris Seelenfragment"] = {
340090,
},
["Die Verdorbenen"] = {
340091,
},
["Das Necro-mjam-nicon"] = {
340110,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Gürtelreparaturset"] = {
340145,
344041,
},
["Hochgewürgte Kyrianerflügel"] = {
340153,
},
["Exanimationswunde"] = {
340190,
},
["Schlundröcheln"] = {
340197,
},
["Nekrolordruhestein"] = {
340200,
},
["Schlammbeckenkochtopf"] = {
340241,
},
["Schnellrezitation"] = {
340276,
},
["Chiffre der Dämpfung"] = {
340284,
},
["Eisenphillip rufen"] = {
340340,
},
["Zahnstocher rufen"] = {
340465,
},
["Lindern"] = {
340484,
},
["Umbralsichelhorn"] = {
340503,
},
["Rute des Peinigers"] = {
340554,
},
["Seng"] = {
340710,
},
["Karpal"] = {
340717,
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
["Umhang des Todes"] = {
340766,
},
["Chromies Teleportationsschriftrolle"] = {
341154,
341259,
},
["Einfacher Foliant der Knochenbindung"] = {
340825,
},
["Schlangendressur leicht gemacht"] = {
340826,
},
["Guillotine rufen"] = {
340839,
},
["Naxx rufen"] = {
340841,
},
["Stygische Greifkette"] = {
340845,
},
["Illusion: Gunst der Jagd"] = {
340881,
},
["Gasbeutel rufen"] = {
340882,
},
["Die Gefallenen rufen"] = {
340883,
},
["Entflammende Schlundratte"] = {
341081,
},
["Animastromstabilisator"] = {
341097,
},
["Stygisches Magma"] = {
341155,
},
["Weggeworfener Zauberfoliant"] = {
341169,
},
["Akolythenverkleidung"] = {
341175,
},
["Den Professor rufen"] = {
341181,
},
["Armbrust der Schlundgebundenen"] = {
341220,
},
["Nidor Ocularis"] = {
341228,
},
["Schattenweberbeschwörungsformel"] = {
341267,
},
["Illusion: Unvergänglicher Geist"] = {
341276,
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
["Torghastlauerer"] = {
341298,
},
["Lavendelknabberer"] = {
341301,
},
["Remornias Wille"] = {
341302,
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
["Amethystinfärbemittel"] = {
341428,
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
["Ensemble: Vernähte Inbrunst von Maldraxxus"] = {
341499,
},
["Ensemble: Vernähte List von Maldraxxus"] = {
341501,
},
["Ensemble: Vernähter Leitsatz von Maldraxxus"] = {
341503,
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
["Illusion: Unumstößliche Entschlossenheit"] = {
341598,
},
["Sonnenschirm der Gräfin"] = {
341624,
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
["Katalysatorsameninfusion"] = {
341670,
},
["Miniaturisiertes Phylakterium"] = {
341674,
},
["Schicker schwarzer Sonnenschirm"] = {
341678,
},
["Verwitterter violetter Sonnenschirm"] = {
341682,
},
["Wurfkopf"] = {
341698,
},
["Wut des eisigen Champions"] = {
341724,
},
["Kriegsflickdüsterhund"] = {
341766,
},
["Uralte Nachricht"] = {
341773,
},
["Starkwinddunkelmähne"] = {
341776,
},
["Bedächtiges Nachsinnen"] = {
341804,
},
["Eitriger Spuk"] = {
341825,
},
["Illusion: Transzendente Seele"] = {
341842,
},
["Illusion: Wilde Seele"] = {
341849,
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
["Glubscherfernglas"] = {
342032,
},
["Erinnerung wiederherstellen"] = {
342040,
367716,
},
["Venthyrsündenstein"] = {
342122,
},
["Mit gutem Beispiel vorangehen"] = {
342156,
},
["Extraglibberiger Gormschleim"] = {
342216,
},
["Nektar werfen"] = {
342279,
},
["Stygia extrahieren"] = {
342285,
347666,
347667,
347669,
},
["Ewige Einsicht"] = {
342316,
},
["Aufgestiegene Himmelsmähne"] = {
342335,
},
["Pilzsuche"] = {
342337,
},
["Talbadars Strategie"] = {
342415,
},
["Spritzer animageladenen Winds"] = {
342427,
},
["Verbleibendes Sonnenpartikel"] = {
342432,
342433,
},
["Stygischer Dämpfer"] = {
342478,
},
["Tellermeister Stue"] = {
342487,
},
["Himmlische Erfrischung"] = {
342520,
},
["Veränderlicher Katalysator"] = {
342634,
},
["Bernsteinardenmotte"] = {
342666,
},
["Schillernder Schwirrling"] = {
342667,
},
["Wüstenschwingenjäger"] = {
342668,
},
["Blasser majestätischer Cervid"] = {
342671,
},
["Vespidenflatterer"] = {
342678,
},
["Tiefensternaurelid"] = {
342680,
},
["Schlüsselsteinaffix hinzufügen: Stolz"] = {
342699,
},
["Stygischer Zwang"] = {
342725,
},
["Markgraf Krexus' Tribut"] = {
342785,
},
["Schattenlandemini: Großmeister Vole"] = {
342791,
},
["Bester Freund des Konstrukts"] = {
342811,
},
["Möglichkeitsmatrix"] = {
342815,
},
["Ungehinderter Übertritt"] = {
342890,
},
["Notleuchtfeuer"] = {
342909,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["Mal des Handwerkers III"] = {
343102,
343186,
343192,
343201,
343677,
},
["Stärke des Feuers"] = {
343191,
},
["Flucht aus der Realität"] = {
343250,
},
["Brief diktieren"] = {
343305,
},
["Überfließender Animakäfig"] = {
343385,
343387,
},
["Anima reißen"] = {
343393,
343397,
},
["Gargoyleherz"] = {
343399,
343401,
},
["Sinvyrteeservice"] = {
343403,
},
["Den Knochensturm entfesseln"] = {
343411,
},
["Schwach leuchtender Samen"] = {
343441,
},
["Kampferprobter Aquilon"] = {
343550,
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
["Schlüsselsteinaffix hinzufügen: Stürmisch"] = {
343700,
},
["Schlüsselsteinaffix hinzufügen: Boshaft"] = {
343701,
},
["Schlüsselsteinaffix hinzufügen: Inspirierend"] = {
343702,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Steinkopfs bester Kumpel"] = {
343719,
},
["Einladung: Choofa"] = {
343780,
},
["Einladung: Großmeister Vole"] = {
343781,
},
["Fokussierte Lebensanima"] = {
343816,
},
["Amulett des ewigen Winters"] = {
343817,
},
["Stinkender Glibber"] = {
343827,
},
["Sündensteinverbindung"] = {
343960,
},
["Val'kyrverbindung"] = {
343963,
},
["Gefräßiger Stachel"] = {
344063,
},
["Synaptische Rückkopplung"] = {
344117,
},
["Gefälschter Glücksbringer"] = {
344177,
},
["Zehrende Infusion"] = {
344221,
},
["Schlachtgebundener Kriegshund"] = {
344228,
},
["Blutiger Jahrgang"] = {
344231,
},
["Managebundener Spiegel"] = {
344243,
344245,
},
["Wache platzieren"] = {
344266,
},
["Gezackte Schneide"] = {
344311,
},
["Geschwindigkeitstrank des Psychopompos"] = {
344314,
},
["[DNT] Animacones Collected"] = {
344326,
},
["Glyphe 'Das Schnelle Chamäleon'"] = {
344335,
},
["Das Schnelle Chamäleon"] = {
344337,
},
["Glyphe 'Das Aquatische Chamäleon'"] = {
344340,
},
["Das Aquatische Chamäleon"] = {
344339,
},
["Glyphe 'Das Luftchamäleon'"] = {
344341,
},
["Das Luftchamäleon"] = {
344343,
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
["Wandelbarer Vielflächner"] = {
344531,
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
["Rennschubkarre"] = {
344646,
},
["Gieriger Fresser"] = {
344659,
},
["Steinlegionär"] = {
344686,
},
["Schreckensfeuergefäß"] = {
349857,
},
["Mondberührter Netherwelpe"] = {
344755,
},
["Obszönitätsrichter"] = {
344785,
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
["Engelsgleiche List"] = {
344802,
},
["Zersplittertes Herz von Al'ar"] = {
344900,
},
["Büschel schwelendes Gefieder"] = {
344915,
344916,
},
["Lauerndes Raubtier"] = {
345019,
345113,
},
["Arsenal: Waffen des Flickmeisters"] = {
345098,
},
["Spektrophasischer Einwegreanimator"] = {
345130,
},
["Seelenzündung"] = {
345214,
345251,
423611,
},
["Tribut an Krexus"] = {
345256,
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
["Glyphe der Assimilierung"] = {
345319,
345500,
},
["Hasserfüllte Kette"] = {
345357,
},
["Illusion: Hingebungsvoller Geist"] = {
345392,
},
["Kyrianischer Ruhestein"] = {
345393,
},
["Phiole der Fäulnis"] = {
345465,
},
["Gunst der Archon"] = {
345474,
345502,
},
["Ungebundene Realität"] = {
345482,
},
["Apparat für räumliche Neuausrichtung"] = {
345487,
},
["Endlos teilbarer Schleim"] = {
345490,
},
["Überladene Animabatterie"] = {
345530,
},
["Animafeldemitter"] = {
345533,
},
["Fledderflügeltoxin"] = {
345545,
345547,
},
["Ersatzfleischerhaken"] = {
345548,
},
["Geladenes Phylakterium"] = {
345549,
},
["Brodelndes Phylakterium"] = {
345551,
},
["Stygischer Schild"] = {
413760,
},
["Säckchen der scheußlichen Diener"] = {
345567,
},
["Phiole der spektralen Essenz"] = {
345695,
},
["Eingeweide des verdichteten Hasses"] = {
345697,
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
["Bahre einsetzen"] = {
345753,
},
["Blicken"] = {
345780,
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
["Finsterer Kodex"] = {
345877,
},
["Ensemble: Plattenrüstung des gefürchteten Gladiators"] = {
345833,
345835,
},
["Ensemble: Plattenrüstung des düsteren Gladiators"] = {
345836,
345838,
},
["Provosten rufen"] = {
345837,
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
["Mal der Reinheit"] = {
345863,
},
["Jiggles Lieblingsspielzeug"] = {
345897,
},
["Kevins Partyvorräte"] = {
345899,
},
["Vesperglocke der Anrufung"] = {
345912,
},
["Regenerierende Schleimphiole"] = {
345939,
},
["Arsenal: Waffentruhe des Zweifels"] = {
345956,
},
["Arsenal: Waffentruhe der Weisheit"] = {
345958,
},
["Essenzextraktor"] = {
345981,
},
["Schlundgeschmiedete Waffen"] = {
354538,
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
["\"Bezaubernder Aufgestiegener\""] = {
346181,
},
["\"Fliegende Fee\""] = {
346182,
},
["Lucy"] = {
346192,
},
["Haustierleine der Schlundgebundenen"] = {
346226,
},
["Spriggantrickser"] = {
346236,
},
["Winterlaubspriggan"] = {
346260,
},
["Dunklere Natur"] = {
346264,
},
["Dummy (DNT)"] = {
347299,
},
["Eindämmungskugel"] = {
346276,
},
["Gleitscheibe von Tazavesh"] = {
346554,
},
["Magischer Schabernack"] = {
452533,
1236603,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenade"] = {
346719,
},
["Himmelsketten platzieren"] = {
346772,
},
["Seelenstabilisierender Talisman"] = {
346917,
},
["Zeichen des Ungesehenen"] = {
347020,
},
["Enger vernähen"] = {
347050,
},
["Eingeschlossene Risswandereressenz"] = {
347080,
},
["Wort des Rückrufs"] = {
355318,
357919,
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
["Ritualprisma des Glücks"] = {
347113,
},
["Extrazuckriges Fischfestmahl"] = {
347175,
347176,
},
["Festtagssingen"] = {
347182,
},
["Opfer des Ältesten"] = {
347193,
},
["Ungewöhnlich schnelle Schlundratte"] = {
347231,
},
["Schlundberührtes Miasma"] = {
347232,
},
["Phantasmatischer Infusor"] = {
347233,
},
["Belebte Levitationskette"] = {
347241,
},
["Herr der Leichenfliegen"] = {
347250,
},
["Segelnde Klingenschwinge"] = {
347251,
},
["Boshafter Kriegsquaker"] = {
347255,
347256,
},
["Langfingrige Skeletthand"] = {
347378,
},
["Nach verlorenen Erinnerungen suchen"] = {
347413,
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
["Besonders zitroniges Zitronenkrautfilet"] = {
347455,
347457,
},
["Besonders opulentes Dunkelmond-Festmahl"] = {
347509,
347510,
},
["Gezähmter Zerfleischer"] = {
347536,
},
["Wachenneutralisierer"] = {
347596,
},
["Gespür für durchflutete Rubine"] = {
347600,
347601,
},
["Denathrius' Privileg"] = {
347649,
},
["Relikt der Ersten"] = {
347760,
},
["Beryllsplitterfell"] = {
347810,
},
["Saphirwolkenfackel"] = {
347812,
},
["Verschleierte Verstärkung"] = {
347901,
},
["Beschleunigte Zeit"] = {
415089,
},
["Gesangbuch des Pfades"] = {
348135,
},
["Lyra der Heiligen Aufgaben"] = {
348136,
348137,
},
["Heilige Glocke des Ausbilders"] = {
367896,
},
["Wanderndes Urtum"] = {
348162,
},
["Grummelbeutel"] = {
348560,
},
["Plappergei"] = {
348561,
},
["Stygia aufspüren"] = {
348628,
},
["Stygia entziehen"] = {
348633,
},
["Soul Ignition (Test)"] = {
348718,
},
["Boshafter Kriegsgorm"] = {
348769,
348770,
},
["Nekrotische Kohäsion"] = {
348867,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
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
},
["Mittlerdurchquerungsverstärker"] = {
349397,
},
["Boshafter Kriegspirscher"] = {
349823,
349824,
},
["Edler Brüffelch"] = {
349935,
},
["Bernsteingelbe Flatterlibelle"] = {
349943,
},
["Seite einfügen"] = {
349982,
349983,
349984,
},
["Phantasma zurückholen"] = {
350266,
},
["Magmahäuschen"] = {
350219,
},
["Nacktschnecke des heißen flüssigen Magmas"] = {
350220,
},
["Zersetzungstrank"] = {
350233,
},
["Wilden Schemenhund beschwören"] = {
350274,
},
["Täuschung aufdecken"] = {
350591,
},
["Ermächtigte Ketten"] = {
350702,
},
["Kodex des erneuerten Elans"] = {
351138,
},
["Speer des wahrhaftigen Herzens"] = {
351170,
356552,
},
["Erste Technik"] = {
351308,
},
["Überlassenes Leittier der Donnerrückgrate"] = {
351408,
},
["Der 17. Geburtstag von WoW"] = {
351490,
},
["Übernatürliche Ladung"] = {
351527,
},
["Mondbeeres Trick"] = {
352729,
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
["Makelloser Amethystklunkerwurm"] = {
351636,
},
["Flüchtiges Säckchen"] = {
351679,
367901,
},
["Partyaufmerksamkeiten"] = {
359040,
},
["Matrix Beacon (DNT)"] = {
387759,
},
["Langschwanzdynaratten"] = {
351847,
},
["Schröpfende Stöße"] = {
351871,
},
["Korayns Speer"] = {
351878,
},
["Temporalrausch"] = {
351896,
},
["Stachelhaut"] = {
351897,
},
["So'leahs Geheimtechnik"] = {
351926,
351927,
368509,
368513,
},
["Betrügerische Legitimation"] = {
351986,
},
["Push Cash"] = {
352058,
},
["Brauchbare Legitimation"] = {
352081,
},
["Fadenscheinige Verkleidung"] = {
352115,
},
["Altbackenes Brot"] = {
1280854,
},
["Flug in den Schattenlanden"] = {
352177,
},
["Expressheilung"] = {
352270,
},
["Choofas Ruf"] = {
352289,
},
["Hand von Bahmethra"] = {
352309,
},
["Kettenglieder von Bahmeht"] = {
352310,
},
["Winziger Eilementar in einem Umschlag"] = {
352429,
},
["Beinspalter der Wilden Jagd"] = {
352441,
},
["Niyas Stab"] = {
352583,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Runenklinge laden"] = {
352696,
},
["Unvergänglicher Schattenhund"] = {
352742,
},
["Rächer"] = {
362629,
},
["Wachträume"] = {
378935,
},
["Unausgewogener Rissstein"] = {
352795,
352915,
},
["Himmelshauthornschreiter"] = {
352926,
},
["Summon Hostile"] = {
353031,
},
["Seelenfresser des entfesselten Gladiators"] = {
353036,
},
["Arkanosphäre"] = {
361382,
397622,
397623,
397624,
},
["Ladendieb"] = {
353208,
},
["Minimon"] = {
353204,
353206,
},
["Energieerfüllter Ätherwyrm"] = {
353230,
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
["Mondbeeres Trick: Schnecke"] = {
353333,
},
["Schlitzohr"] = {
353450,
},
["Zeitloser mechanischer Drachling"] = {
353442,
},
["Raserei der Monstrosität"] = {
353447,
364754,
},
["Kupferrückenätherwyrm"] = {
353451,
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
["Gurgl"] = {
353460,
},
["Sadistisches Ergötzen"] = {
359168,
},
["Verbotener nekromantischer Foliant"] = {
353492,
356351,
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
["Invasiver Brummer"] = {
353569,
},
["Unvergänglichkeitsstachel"] = {
353570,
},
["Packender Panzerhandschuh"] = {
353638,
},
["Eisengriff"] = {
353639,
},
["Goldauge"] = {
353644,
},
["Mampfi"] = {
353645,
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
392923,
393123,
393125,
393129,
393133,
393135,
393141,
393144,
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
454023,
454355,
454358,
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
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294818,
1294819,
1309200,
1309202,
},
["Animaschatz aufspüren"] = {
353737,
},
["Endgültiges Urteil"] = {
353822,
364748,
},
["Irrwische der Erinnerung"] = {
353852,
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
["Obsidiangrabschwinge"] = {
353866,
},
["Grabschwinge von Sündensturz"] = {
353872,
},
["Bleiche Grabschwinge"] = {
353873,
},
["Elysischer Aquilon"] = {
353875,
},
["Aquilon der Verschmähten"] = {
353877,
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
["Ensemble: Gewänder von Marileths Helfer"] = {
353907,
},
["Ensemble: Gewänder des Totenbeschwörerinitianden"] = {
353909,
},
["Ensemble: Gewänder des Fronttotenbeschwörers"] = {
353910,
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
["Wichtige Sachen erschaffen"] = {
353944,
442459,
},
["Ruhm gewähren"] = {
353960,
},
["Medien gewähren"] = {
353962,
},
["Vertrag: Vorstoß des Todes"] = {
353999,
354000,
},
["Eine winzige Phiole mit Schleim"] = {
354019,
},
["Sündhaftes Schwelgen"] = {
364816,
},
["Seelenaffinität"] = {
364815,
},
["Himmlische Geister"] = {
364819,
},
["Ungezügelter Schwarm"] = {
364818,
},
["Sündhafte Woge"] = {
354131,
364933,
},
["Aufgewühltes Nadlernest"] = {
354171,
},
["Harmonisches Echo"] = {
354186,
364853,
},
["Ein winziger Sündenstein"] = {
354188,
},
["Ein winziges Paar Schwingen"] = {
354214,
},
["Neu schmieden"] = {
354232,
},
["Phantom befreien"] = {
354282,
},
["Tiefen des Todes"] = {
354294,
364855,
},
["Zwilling herbeizaubern"] = {
354305,
},
["Sündhafte Freuden"] = {
354333,
364854,
},
["Schlundrattenbrut"] = {
354336,
},
["Sanktumdämmerstreitross"] = {
354351,
},
["Seelengebundenes Dämmerstreitross"] = {
354352,
},
["Gefallenes Streitross"] = {
354353,
},
["Hand von Nilganihmaht"] = {
354354,
},
["Hand von Salaranga"] = {
354355,
},
["Bernsteinsplitterfell"] = {
354356,
},
["Blutrotes Splitterfell"] = {
354357,
},
["Finsterpranke"] = {
354358,
},
["Grimmige Klingenschwinge"] = {
354359,
},
["Granatklingenschwinge"] = {
354360,
},
["Dämmerlichtklingenschwinge"] = {
354361,
},
["Wandernde Ardenhirschkuh"] = {
354362,
},
["Vantusrune: Sanktum der Herrschaft"] = {
354383,
354394,
},
["Vergängliche Schwingen"] = {
354411,
},
["Toxische Offensive"] = {
354473,
364928,
},
["Rune der Herrschaft"] = {
354544,
},
["Animaschatz"] = {
354965,
},
["Erinnerungen an sonnigere Zeiten"] = {
354583,
},
["Knochen befragen"] = {
354603,
},
["Zersplitterte Elemente"] = {
354647,
364736,
},
["Blütenexplosion"] = {
354681,
354885,
},
["Bleiche Knochenflöte"] = {
354692,
354800,
},
["Gehorsam"] = {
354703,
364927,
},
["Zwinki"] = {
354743,
},
["Poröser Zuckerkiesel"] = {
354759,
354768,
},
["Zwielichttee"] = {
354764,
},
["Knochenmehlbrot"] = {
354766,
},
["Reliktjäger der Schattenlande"] = {
354790,
},
["Ein Auge für Anima"] = {
354792,
},
["Reparierter Rissstein"] = {
354795,
},
["Bleiche Orakelknochen"] = {
354797,
},
["Schallende Klarheit"] = {
354837,
364925,
},
["Witwenexplosion"] = {
354873,
354882,
},
["Ruhmexplosion"] = {
354875,
354881,
},
["Markexplosion"] = {
354877,
354880,
},
["Anima-lische Leine"] = {
354888,
355184,
},
["Funke der Einsicht"] = {
355023,
},
["Akustische Unterdrückung"] = {
355065,
},
["Feiner Klingenschwingenstachel"] = {
355085,
},
["Göttliche Resonanz"] = {
364724,
},
["Pflichtgebundener Hammer"] = {
364719,
},
["Jahreszeiten der Fülle"] = {
364715,
},
["Poröse Steinstatue"] = {
355159,
355187,
},
["Verdunkelte Steinstatue"] = {
355175,
355189,
},
["Schleierstoffhandtuch"] = {
355183,
},
["Wieselndes Leckerli"] = {
355215,
355354,
},
["Endlose Pflicht"] = {
355298,
},
["Relikt der Eisigen Weiten"] = {
355301,
},
["Ruf des Frostfürsten"] = {
355303,
},
["Spektrale Katze"] = {
355304,
},
["Zudringliche Voraussicht"] = {
355305,
},
["Schicksal zurückspulen"] = {
368205,
},
["Verbotene Nekromantie"] = {
356212,
},
["Titanische Okulardrüse"] = {
355313,
},
["Annhyldes Aegis"] = {
358712,
359152,
},
["Eine Stimme im Dunklen"] = {
355319,
},
["Gequälte Einsicht"] = {
355321,
356334,
},
["Karaffe des endlosen Heulens"] = {
355323,
},
["Streckbankfragment des Peinigers"] = {
355324,
},
["Schwarzseelenzwinge"] = {
355327,
357558,
},
["Reaktive Verteidigungsmatrix"] = {
355329,
},
["Geborgener Fusionsverstärker"] = {
355333,
},
["Schlundgebundene Schäkel"] = {
355441,
},
["Strahlende Glut"] = {
364722,
},
["Vergessene Feder"] = {
355582,
},
["Kiste mit rasselnden Ketten"] = {
355760,
},
["Blick der Agonie"] = {
355886,
364827,
},
["Loderndes Gemetzel"] = {
355890,
364825,
},
["Persönliche Kugelfessel"] = {
355953,
},
["Dämonischer Schwur"] = {
355996,
364826,
},
["Spiondetektor"] = {
356054,
},
["Rissportal"] = {
356497,
},
["Ring der Duplizität"] = {
356199,
},
["Stygiaplünderer"] = {
356226,
},
["Uralte korthianische Runen"] = {
356229,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Bindung aus dem Jenseits"] = {
356248,
},
["Tarnung des Wechselbalgs"] = {
356284,
},
["Leckeren Schlundpilz anbieten"] = {
356287,
},
["Splitter der Vernichtung"] = {
356344,
364936,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Synchronisierte Sinne"] = {
356354,
},
["Schwert der Abtrennung"] = {
356360,
},
["Verrottendes Seelensäckchen"] = {
356362,
364935,
},
["Fragmente des Ältestengeweihs"] = {
356375,
364742,
},
["Bleicher Befehl"] = {
364916,
},
["Schattenwort: Manipulation"] = {
364914,
},
["Harmonie der Sphären"] = {
364913,
},
["Seele richten"] = {
356419,
},
["Tentakel werfen"] = {
356439,
},
["Vesperglocke der Harmonie"] = {
356451,
},
["Sarges Geschichte"] = {
356488,
},
["Leuchtstab werfen"] = {
356496,
},
["Tobender Zerfleischer"] = {
356501,
},
["Vesperglocke des Glaubens"] = {
356505,
},
["Verräter"] = {
356516,
},
["Verwünschungsschäkel"] = {
356565,
356566,
},
["Großzügiges Gebräu"] = {
356592,
364860,
},
["Zerfallende Energie"] = {
356593,
},
["Legierungskrümmender Facettierer"] = {
356613,
},
["Beutel mit Klingenbruchstücken"] = {
356618,
364740,
},
["Bonus gewähren: Berechnender Angriff"] = {
356628,
},
["Bonus gewähren: Refraktiver Schild"] = {
356672,
},
["Zovaals dunkle Karaffe"] = {
356688,
},
["Faelinienharmonie"] = {
356705,
364861,
},
["Fragwürdige Schlundpilze"] = {
356708,
},
["Waffe anpassen"] = {
356750,
},
["Tobender Vortex der Vesperglocke"] = {
356789,
364733,
},
["Finstere Lehren"] = {
356818,
364859,
},
["Herz der Fae"] = {
356877,
364856,
},
["Relikt abgeben"] = {
356933,
356934,
356936,
356938,
356939,
356940,
},
["Schrille Pfeife"] = {
357012,
},
["Opfergabenset vorbereiten"] = {
357020,
},
["Erwärmtes Herz"] = {
357044,
},
["Aus dem Tee kommen"] = {
357079,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Foliant der monströsen Konstruktionen"] = {
357169,
},
["Tasche der Sicherheit"] = {
357287,
},
["Geist von Ka-Sha"] = {
357293,
},
["Käfig des Kerkermeisters"] = {
357363,
},
["Luxuszelle des Kerkermeisters"] = {
357381,
},
["Evolvierte Schlundpilze"] = {
357433,
},
["Erste Feder des Provosten"] = {
357437,
},
["Schlundokularsicht"] = {
357459,
},
["Aschensalbe"] = {
357489,
},
["Rennraseranpasser 19.9.3"] = {
357546,
},
["Tribut zollen"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Bürde der Göttlichkeit"] = {
357773,
359003,
},
["Schlummernde Waffen"] = {
357590,
},
["Quälende Macht"] = {
357672,
},
["Schatzschnüfflergromit"] = {
357998,
},
["Bezähmter Blizzard"] = {
358072,
},
["Foliant der winzigen Sünden"] = {
358092,
},
["Theotars Lieblingstee"] = {
358111,
},
["Anzapfen"] = {
358165,
},
["Zusammensetzen"] = {
363809,
366956,
401085,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
},
["Schlüsselsteinaffix hinzufügen: Gequält"] = {
358284,
},
["Seelenverzerrter Todeswandler"] = {
358319,
},
["Splitter extrahieren"] = {
358498,
},
["Harsche Unterweisung"] = {
358562,
358565,
358567,
358569,
358571,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["Jaithys die Gefängnisklinge"] = {
358682,
},
["Selbstreplikation"] = {
358714,
},
["Wachsamkeit der Nachtgeborenenwache"] = {
358927,
},
["Irrwischgespenstersehne"] = {
358958,
},
["Ätherische Befiederung"] = {
358959,
},
["Hippogryph von Val'sharah"] = {
359013,
},
["Firims Motivator"] = {
359037,
359089,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Herzlichtvombata"] = {
359229,
},
["Neugieriger Kristallschnüffler"] = {
359230,
},
["Dunkler Vombata"] = {
359231,
},
["Geschmückter Vombata"] = {
359232,
},
["Geweihter Protohirsch"] = {
359276,
},
["Gemarterter Zerethhirsch"] = {
359277,
},
["Todesläufer"] = {
359278,
},
["Navarros Rucksack"] = {
359307,
},
["Wen Lo, die Seele des Flusses"] = {
359317,
},
["Segelnder Zauberfoliant"] = {
359318,
},
["Leerer Steinsuppenkessel"] = {
359333,
},
["Steinsuppenkessel vorbereiten"] = {
359336,
},
["Bronzeflügelvespid"] = {
359364,
},
["Summ"] = {
359366,
},
["Geschmiedeter Tückenflügler"] = {
359367,
},
["Schlundadaptierter Raptora"] = {
359372,
},
["Raptorasturzflieger"] = {
359373,
},
["Bronzener Helicid"] = {
359376,
},
["Gescheiterter Flitzopodenprototyp"] = {
359377,
},
["Scharlachroter Helicid"] = {
359378,
},
["Schimmernder Aurelid"] = {
359379,
},
["Tiefenpirscher"] = {
359380,
},
["Kryptischer Aurelid"] = {
359381,
},
["Genesiskrabbler"] = {
359401,
},
["Tarachnidenkriecher"] = {
359402,
},
["Unergründlicher Krabbler"] = {
359403,
},
["Verlustverzerrter Todeswandler"] = {
359407,
},
["Göttlicher Kuss von Ohn'ahra"] = {
359408,
},
["Ottuk des Iskaarahändlers"] = {
359409,
},
["Goldplattenbufonid"] = {
359413,
},
["Eindämmungsfalle"] = {
359426,
359717,
1218997,
},
["Tanzmaschine"] = {
359464,
},
["Stygische Bindungen"] = {
359493,
},
["Enthüller"] = {
359507,
},
["Der 18. Geburtstag von WoW"] = {
359530,
},
["Carzinisierter Zerethhirsch"] = {
359545,
},
["Urplacodermköder"] = {
359558,
},
["Archetyp des Fokus beschwören"] = {
359559,
},
["Resonantes Echo beschwören"] = {
359604,
},
["Omnipotenzialkern beschwören"] = {
359605,
},
["Geordy beschwören"] = {
359606,
},
["Befreiter Slyvern"] = {
359622,
},
["Vertrag: Die Erleuchteten"] = {
359731,
},
["[DNT] Kill Credit to Player"] = {
466468,
},
["Archetyp der Entdeckung beschwören"] = {
359760,
},
["Vertrag: Erleuchtete Mittler"] = {
359786,
},
["Murkastrasza"] = {
359805,
},
["Wühlenden Vombata beschwören"] = {
359813,
},
["Umschlungener Traumweber"] = {
359843,
},
["Drakks"] = {
359855,
},
["Archetyp der Bewegung beschwören"] = {
359863,
},
["Kosmischer Heiltrank"] = {
359867,
},
["Vantusrune: Mausoleum der Ersten"] = {
359889,
359890,
},
["Archetyp der Animation beschwören"] = {
359898,
},
["Wahrheit offenbaren"] = {
359944,
},
["Zusammendrücken"] = {
359977,
},
["Magisch regulierter Automakern"] = {
360007,
360072,
},
["Kosmisches Protogewebe"] = {
360013,
361020,
},
["Infusion: Leichenläuterung"] = {
360014,
360046,
},
["Akkolarischer Harmonisierungsstein"] = {
360016,
},
["Reinluftsegelerweiterung"] = {
360088,
360367,
360975,
},
["Gequältes Banner des Opportunen"] = {
360123,
},
["Unberechenbare Genesismatrix"] = {
360126,
360370,
361287,
},
["Glitzerflügel"] = {
360184,
},
["Verschlingeressenzstein"] = {
360317,
360980,
368212,
},
["Pflegende Rüstungspolitur"] = {
360318,
361118,
},
["Archetyp des Gleichmuts beschwören"] = {
360389,
},
["Mortismurmel"] = {
360463,
},
["Magische Samen"] = {
360464,
},
["Stachelige Protomaschen"] = {
360508,
},
["Beschleunigende Sehnen"] = {
360511,
},
["Evolvierter Exoschleim"] = {
360514,
},
["Späherkarte der Schattenlande"] = {
360518,
},
["Späherkarte der Verheerten Inseln"] = {
360532,
},
["Mal des Zwielichtrunenhirschs"] = {
360539,
360541,
},
["Mal der Dunkelpirscherfleddermaus"] = {
360542,
360543,
},
["Mal der schimmernden Ardenmotte"] = {
360547,
},
["Späherkarte von Draenor"] = {
360578,
},
["Späherkarte von Pandaria"] = {
360579,
},
["Späherkarte des Kataklysmus"] = {
360581,
},
["Späherkarte von Nordend"] = {
360582,
},
["Späherkarte der Scherbenwelt"] = {
360583,
},
["Späherkarte von Kul Tiras und Zandalar"] = {
360593,
},
["Späherkarte von Kalimdor"] = {
360598,
},
["Späherkarte der Östlichen Königreiche"] = {
360599,
},
["Stiefel des Schleimomantenlehrlings"] = {
360686,
},
["Archetyp der Multiplizität beschwören"] = {
360691,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Archetyp der Metamorphose beschwören"] = {
360800,
},
["Mal der majestätischen Fleddermaus"] = {
360880,
360881,
},
["Mal des Dämmerschwingenraben"] = {
360882,
360883,
},
["Mal des Mitternachtsrunenhirschs"] = {
360885,
360895,
},
["Mal der zobelschwarzen Ardenmotte"] = {
360899,
360900,
},
["Faenetz benutzen"] = {
360936,
},
["Hochlanddrache"] = {
360954,
},
["Archetyp des Räubertums beschwören"] = {
360986,
},
["Verschlüsseltes Banner des Opportunen"] = {
361085,
},
["Verhülltes Banner des Opportunen"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Archetyp des Überlebens beschwören"] = {
361157,
},
["Hopsenden Bufoniden rufen"] = {
361171,
},
["Bestrafermine"] = {
367999,
},
["Angelportal"] = {
361264,
},
["Perzeptialisch"] = {
361356,
},
["Rigidialisch"] = {
361357,
},
["Ambitionalisch"] = {
361358,
},
["Archetyp der Gerissenheit beschwören"] = {
361400,
},
["Archetyp der Arglist beschwören"] = {
361572,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Fäuste des Erdzorns"] = {
361622,
398378,
398383,
398389,
},
["Kill Credit: E'rnee"] = {
361725,
},
["Ruhminfusion"] = {
361734,
370359,
},
["Desintegrationskranz"] = {
367236,
368794,
368943,
369322,
},
["Portalinitiator"] = {
361754,
},
["10 dankbare Gaben"] = {
361886,
},
["1.000 Anima"] = {
361952,
},
["Ensemble: Rabenkrones Kampfplatte"] = {
362169,
},
["Schildtrank"] = {
372010,
},
["pscar test trinket"] = {
362332,
},
["Großschwert der aussichtslosen Visionen"] = {
362616,
},
["Weltboss"] = {
1298539,
1298541,
},
["Archetyp der Befriedigung beschwören"] = {
362640,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Mystischer Glanz"] = {
362867,
},
["Lichtloser Peiniger"] = {
363086,
},
["Akribische Entschlossenheit des Gladiators"] = {
363117,
},
["Hallende Entschlossenheit des Gladiators"] = {
363121,
},
["Kolossale Schwarzklauenschlundratte"] = {
363136,
},
["Kolossale Umbralederschlundratte"] = {
363178,
},
["Kolossale Seelenfetzerschlundratte"] = {
363297,
},
["Dimensionstranslator"] = {
363327,
363328,
},
["Pure Geschwindigkeit"] = {
363329,
},
["Automatische Wiederherstellung"] = {
363330,
},
["Piekfeiner Pocopoc"] = {
366698,
},
["Sauger"] = {
363374,
},
["Sphäre werfen"] = {
363403,
},
["Arktischer Angriff"] = {
363411,
364383,
},
["Brennende Kerze"] = {
1280853,
1281709,
},
["Lebendiger Schatten"] = {
363469,
},
["Resonator des Gladiators"] = {
363481,
},
["Bis zum Morgengrauen"] = {
363494,
},
["Ephemere Inkarnation"] = {
363495,
},
["Winkel des Architekten"] = {
363496,
},
["Umbralinfusion"] = {
363497,
},
["Sichel des Löwen"] = {
363498,
},
["Feuriger Rausch"] = {
363500,
364476,
},
["Ewige Aegis des Gladiators"] = {
363522,
},
["Verschlingende Verwünschung des Gladiators"] = {
363532,
},
["Der Brüllende Löwe"] = {
363557,
363572,
},
["Erntezeit"] = {
363560,
364392,
},
["Endloser Runenwalzer"] = {
363590,
364399,
},
["Erbitterter Zweikampf"] = {
363591,
364667,
},
["Tornadoauslöser"] = {
363592,
364555,
},
["Chiffrenabstimmung"] = {
363655,
},
["Mordrausch"] = {
363665,
364492,
},
["Fokussierte Täuschung"] = {
363666,
364491,
},
["Wahnsinniger Bombardier"] = {
363667,
364490,
},
["Feuerherz"] = {
363671,
364472,
},
["Die Seele heilen"] = {
363672,
364470,
},
["Die Dämmerung wird kommen"] = {
363674,
364468,
},
["Glorreiche Vorsehung"] = {
363675,
364304,
},
["Arkane Klarheit"] = {
363682,
364539,
},
["Geduldiger Bufonid"] = {
363701,
},
["Hüpferprototyp"] = {
363703,
},
["Rostroter Bufonid"] = {
363706,
},
["Tee des großen Auftriebs"] = {
363733,
},
["Urzeitliches Potenzial"] = {
363734,
},
["Rasende Zerstörung"] = {
363738,
364554,
},
["Beherrschter Ruhestein"] = {
363799,
},
["Druckaufbau"] = {
363913,
364553,
},
["Unsterbliche Technik"] = {
363949,
364557,
},
["Avatar der Zerstörung"] = {
363950,
},
["Boshafte Wichtelwirkung"] = {
363951,
},
["Verhängnisvolles Crescendo"] = {
363953,
},
["Wutausbruch"] = {
364002,
364639,
},
["Vorteil entziehen"] = {
364086,
},
["Kosmischer Knall"] = {
364087,
},
["Ambystidenflitzer beschwören"] = {
364174,
},
["Wilden Skarabiden beschwören"] = {
364176,
},
["Aggressiven Puttriden beschwören"] = {
364178,
},
["Multihuhn beschwören"] = {
364181,
},
["Stabilisierten Geomentar beschwören"] = {
364182,
},
["Schreckensmeduse beschwören"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Protoprickler beschwören"] = {
364193,
},
["Hoppelnden Leporiden beschwören"] = {
364251,
},
["Mikroliciden beschwören"] = {
364252,
},
["Archetyp der Wachsamkeit beschwören"] = {
364254,
},
["Schnecki beschwören"] = {
364255,
},
["Plageviperiden beschwören"] = {
364256,
},
["Archetyp der Erneuerung beschwören"] = {
364259,
},
["Ritual des Ruins"] = {
364433,
},
["Entwurf des Architekten"] = {
364362,
},
["Erneuernde Blüte"] = {
364365,
},
["Odem des Kosmos"] = {
364415,
},
["Grandioser Born"] = {
364417,
},
["Primordiumfäuste"] = {
364418,
},
["Himmlische Säule"] = {
364423,
},
["Verfinsterter Geist"] = {
364424,
},
["Wissen"] = {
364427,
},
["Von der Dämmerung"] = {
364428,
},
["Aus dem Portal gerissen"] = {
364436,
},
["Absichtliche Bösartigkeit"] = {
364437,
},
["Gnomelia Gierhart"] = {
364451,
},
["Pocopocresonanz"] = {
364477,
},
["Schatzfinder"] = {
364478,
},
["Zerethblick"] = {
364480,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Einigkeit"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Anomalie aufdecken"] = {
364871,
},
["Kristallisiert"] = {
364999,
},
["Chefkoch Pocopoc"] = {
366694,
},
["Admiral Pocopoc"] = {
366699,
},
["E'rnee beschwören"] = {
366069,
},
["Harmonisierungsstein für Ephemera"] = {
365457,
},
["Osmosiatisch"] = {
365522,
},
["Flexialisch"] = {
365524,
},
["Fokialisch"] = {
365527,
},
["Velozialisch"] = {
365528,
},
["Obskurialisch"] = {
365539,
},
["Potenzialisch"] = {
365540,
},
["Konstialisch"] = {
365541,
},
["Heiliatisch"] = {
365542,
},
["Toxialisch"] = {
365543,
},
["Deflektialisch"] = {
365544,
},
["Absorbialisch"] = {
365545,
},
["Reflektialisch"] = {
365546,
},
["Extraktialisch"] = {
365547,
},
["Fortialisch"] = {
365548,
},
["Robustialisch"] = {
365549,
},
["Relialisch"] = {
365550,
},
["Effektialisch"] = {
365551,
},
["Seelenfresser des kosmischen Gladiators"] = {
365559,
},
["Schlüsselsteinstufe festlegen: 31"] = {
365654,
},
["Schlüsselsteinstufe festlegen: 32"] = {
365656,
},
["Schlüsselsteinstufe festlegen: 33"] = {
365658,
},
["Schlüsselsteinstufe festlegen: 34"] = {
365659,
},
["Schlüsselsteinstufe festlegen: 35"] = {
365660,
},
["Schlüsselsteinaffix hinzufügen: Höllisch"] = {
365664,
},
["Urzeitliche geschmolzene Kriegsgleve"] = {
365729,
},
["Urzeitliche geschmolzene Kurzklinge"] = {
365730,
},
["Urzeitliche geschmolzene Zauberklinge"] = {
365731,
},
["Urzeitliche geschmolzene Großaxt"] = {
365734,
},
["Pirat Pocopoc"] = {
366696,
},
["Abenteuerlustiger Pocopoc"] = {
366697,
},
["Zähmen der Ersten: Orixal"] = {
365881,
},
["Zähmen der Ersten: Hadeon der Steinbrecher"] = {
365941,
},
["Zähmen der Ersten: Garudeon"] = {
365956,
},
["Retter des Mausoleums"] = {
366057,
366061,
},
["Böser Pocopoc"] = {
366700,
},
["Friedlicher Pocopoc"] = {
366695,
},
["Purify (Cast)"] = {
366386,
},
["Pocopocs Körper: Bronze und Gold"] = {
366270,
},
["Pocopocs Körper: Beryllium und Silber"] = {
366280,
},
["Pocopocs Körper: Kobalt und Kupfer"] = {
366281,
},
["Pocopocs Körper: Rubin und Platin"] = {
366282,
},
["Pocopocs Komponenten: Gold und Rubin"] = {
366283,
},
["Kamera des Katalogisierers"] = {
372822,
406237,
1221728,
},
["Pocopocs Komponenten: Silber und Beryllium"] = {
366291,
},
["Pocopocs Komponenten: Kupfer und Kobalt"] = {
366292,
},
["Pocopocs Diamantunterarmschienen"] = {
366293,
},
["Pocopocs Gesichtsdekoration"] = {
366298,
},
["Pocopocs geschützter Kern"] = {
366299,
},
["Pocopocs aufgewerteter Kern"] = {
366300,
},
["Pocopocs Komponenten: Platin und Smaragd"] = {
366301,
},
["Zufälliger Sayaad"] = {
366330,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Genesisspindel"] = {
366436,
},
["Schlüsselsteinaffix hinzufügen: Verhüllt"] = {
366563,
},
["Ensemble: Exoplatten des Teufelsmechanoiden"] = {
366626,
},
["Magentawolkenschlange"] = {
366647,
},
["Vorgefertigter Assistent"] = {
366656,
},
["Pocobold"] = {
366718,
},
["Ensemble: Gewänder der geehrten Valarjar"] = {
366715,
},
["Pepepec"] = {
366735,
},
["Arsenal: Dunkeleisenwaffen"] = {
366756,
},
["Arsenal: Klingen der Elune"] = {
366786,
},
["Ensemble: Ornat des verrufenen Arkanums"] = {
366787,
},
["Ensemble: Mitternachtskluft des Vagabunden"] = {
366788,
},
["Krustiger Kriecher"] = {
366789,
},
["Krah"] = {
366790,
},
["Jigglesworth sen."] = {
366791,
},
["Fass der Himmel"] = {
366792,
},
["Klein Maka'jin"] = {
366833,
},
["Pippin"] = {
366841,
},
["Drazka'zet der Zornerfüllte"] = {
366842,
},
["Sphäre der erleuchteten Grübelei"] = {
366861,
},
["Hübscher majestätischer Pocopoc"] = {
366883,
},
["Räucherwerk der Unendlichkeit"] = {
366882,
},
["Erleuchteter Ruhestein"] = {
366945,
},
["Ash'adar, Herold der Morgendämmerung"] = {
366962,
},
["Translokationsmatrix der Mittler"] = {
367013,
},
["Xy'raths präparierte Truhe"] = {
367021,
},
["Xy'raths Ersatzkostüm"] = {
367036,
},
["Rote Delikatesse"] = {
367052,
},
["Erweckte Erde erschaffen"] = {
367152,
},
["Wahrnehmung!"] = {
367155,
},
["Einfallsreich!"] = {
367158,
},
["Erwecktes Feuer erschaffen"] = {
367161,
},
["Gerät verwenden"] = {
367162,
},
["Erweckte Ordnung erschaffen"] = {
367163,
},
["Erweckte Luft erschaffen"] = {
367165,
},
["Erweckten Frost erschaffen"] = {
367166,
},
["Erweckten Verfall erschaffen"] = {
367167,
},
["Hilfreicher Werkstattbot"] = {
367189,
},
["Xy'raths persönlicher Säbel"] = {
367191,
},
["Musikkreis der Jiro"] = {
367202,
},
["Das erste Siegel"] = {
367241,
},
["Elegie der Ewigen"] = {
367246,
},
["Opfergabe an die Ersten"] = {
367293,
},
["Einfallsreichtum des Architekten"] = {
367307,
368203,
},
["Prismatische Brillanz"] = {
367325,
},
["Taschenprotoschmiede"] = {
367333,
},
["Brut des endlosen Festmahls"] = {
367336,
},
["Ensemble: Mitternachtszierrat des Wanderers"] = {
367350,
},
["Pocopoc"] = {
367376,
},
["Glyphe 'Spektrallupin'"] = {
367389,
},
["Spektrallupin"] = {
367388,
},
["Glyphe 'Spektralvulpin'"] = {
367393,
},
["Spektralvulpin"] = {
367392,
},
["Ewige Verstärkung"] = {
367405,
},
["Kostenlose Medien"] = {
367421,
},
["Diffusionsutensil des Beschützers"] = {
367470,
},
["Erweckte Zorneskraft erschaffen"] = {
367567,
},
["Prototypologische Transformation"] = {
367568,
},
["Ensemble: Glocken des Dunkelmondharlekins"] = {
367579,
},
["Ensemble: Violette Kluft des Vagabunden"] = {
367582,
},
["Ensemble: Violetter Zierrat des Wanderers"] = {
367583,
},
["Urzeitliches geschmolzenes Langschwert"] = {
367585,
},
["Urzeitlicher geschmolzener Streitkolben"] = {
367586,
},
["Obsidianversengtes Hexerschwert"] = {
367587,
},
["Obsidianversengte Hellebarde"] = {
367588,
},
["Obsidianversengter Gesichtszermalmer"] = {
367589,
},
["Obsidianversengtes Claymore"] = {
367590,
},
["Obsidianversengter Zermalmer"] = {
367591,
},
["Obsidianversengter Herbeirufer"] = {
367592,
},
["Obsidianversengter Schnitzler"] = {
367593,
},
["Obsidianversengte Runenaxt"] = {
367594,
},
["Urzeitliche geschmolzene Unterarmschienen"] = {
367601,
},
["Urzeitlicher geschmolzener Großgürtel"] = {
367602,
},
["Urzeitliche geschmolzene Schulterstücke"] = {
367603,
},
["Urzeitliche geschmolzene Beinplatten"] = {
367604,
},
["Urzeitlicher geschmolzener Helm"] = {
367605,
},
["Urzeitliche geschmolzene Stulpen"] = {
367606,
},
["Urzeitliche geschmolzene Sabatons"] = {
367607,
},
["Urzeitliche geschmolzene Brustplatte"] = {
367608,
},
["Verbündetenhandgelenksschützer der Kameradschaft"] = {
367614,
395959,
},
["Verbündetenbrustplatte des Großmuts"] = {
367615,
},
["Wutentbrannte Kriegsstiefel der Ungesühntheit"] = {
367616,
},
["Wutentbrannter Helm der Rache"] = {
367617,
},
["Instabiler Frostfeuergürtel"] = {
367618,
},
["Frostfeuerbeinschützer der Vorbereitung"] = {
367619,
},
["Korallenpirscherwellenrochen"] = {
367620,
},
["Urzeitlicher geschmolzener Verteidiger"] = {
367622,
},
["Schild des Herdfeuers"] = {
367623,
372031,
},
["Ensemble: Munition des Fallenstellers"] = {
367627,
},
["Ensemble: Ketten der geehrten Valarjar"] = {
367633,
},
["Ensemble: Azurblauer Zierrat des Wanderers"] = {
367637,
},
["Ensemble: Azurblaue Kluft des Vagabunden"] = {
367638,
},
["Herzgebundener Lupin"] = {
367673,
},
["Nethergesättigter Großwyrm"] = {
367676,
},
["Kopfstoß des Vombatas"] = {
367682,
},
["Ichabod"] = {
367696,
},
["Schlüsselsteinkarte festlegen: Tazavesh: So'leahs Schachzug"] = {
367697,
},
["Schlüsselsteinkarte festlegen: Tazavesh: Wundersame Straßen"] = {
367698,
},
["Klein Ursoc"] = {
367702,
},
["Obsidianversengte Legierung"] = {
367713,
},
["Wutentbrannte Legierung"] = {
367714,
},
["Schlitzer des Lupins"] = {
367722,
},
["Egbob"] = {
367732,
},
["Weisheit des Raptoras"] = {
367733,
},
["Summius"] = {
367748,
},
["Garrlok"] = {
367768,
},
["Schmetterhuf"] = {
367778,
},
["Wächterin der Jägerin"] = {
367800,
},
["Pulsierender Kluftsplitter"] = {
367802,
368775,
},
["Truhe mit erhaltenen Schätzen"] = {
367804,
367805,
},
["Einschlag des Erdbrechers"] = {
367808,
},
["Wilde grüne Kampfschildkröte"] = {
367826,
},
["Intensitätskern des Rückgewinners"] = {
367835,
368894,
},
["Gepanzerter Belagerungskodo"] = {
367875,
},
["Zudringlicher Gedankenkäfig"] = {
367885,
},
["Verlagerte E'Xystenz"] = {
367891,
},
["Quell der ephemeren Macht"] = {
367894,
},
["Gefäß der umfangreichen Möglichkeiten"] = {
367898,
},
["Resonante Wut"] = {
367937,
},
["Resonantes Gespinst"] = {
367938,
},
["Resonanter Panzer"] = {
367939,
},
["Resonanter Schleim"] = {
367940,
},
["Resonantes Nachwachsen"] = {
367941,
},
["Grimmige Finsternis"] = {
367924,
},
["Narben der brüderlichen Zwietracht"] = {
367929,
367930,
},
["Ketten der Herrschaft"] = {
367931,
},
["Hoffnung des Löwen"] = {
367950,
},
["Verzweiflung des Überrests"] = {
367951,
},
["Höchste Singularität"] = {
367952,
},
["Verdrehtes Richturteil"] = {
367953,
369238,
},
["Ensemble: Kampfwickel der geehrten Valarjar"] = {
367967,
},
["Wundersamer Sand"] = {
367973,
},
["Sicherheitsmaßnahmen überbrücken"] = {
367983,
},
["Hüpfender Bufonid"] = {
368029,
},
["Proviswachs"] = {
368038,
},
["Automaintegration"] = {
368050,
},
["Firim Versuchsobjektbehälter"] = {
368121,
},
["Riesige Seuchenschlundratte"] = {
368105,
},
["Gepanzerter goldener Pterrordax"] = {
368126,
},
["Kolossale gespenstergebundene Schlundratte"] = {
368128,
},
["Zerethaufseher"] = {
368158,
},
["Ensemble: Birkenwickel aus dem Alptraum des Erzdruiden"] = {
368236,
},
["Ensemble: Ornat der schlummernden Caldera"] = {
368248,
},
["Ensemble: Knochen des Blutjägers"] = {
368249,
},
["Ensemble: Kleidung des säbelrasselnden Bukaniers"] = {
368250,
},
["Ensemble: Blutroter Zierrat des Wanderers"] = {
368270,
},
["Ensemble: Blutrote Kluft des Vagabunden"] = {
368272,
},
["Handvoll mysteriöser Früchte"] = {
368278,
},
["Ensemble: Kampfplatte der geehrten Valarjar"] = {
368301,
},
["Ensemble: Schneeweißer Zierrat des Wanderers"] = {
368305,
},
["Ensemble: Schneeweiße Kluft des Vagabunden"] = {
368306,
},
["Ensemble: Kleidung des verwegenen Bukaniers"] = {
368307,
439634,
},
["Arsenal: Rubinrote Teufelsfeuerwaffen"] = {
368312,
},
["Butterblume"] = {
368314,
},
["Verseuchter Automakern"] = {
368316,
},
["Schlüsselsteinaffix hinzufügen: Verschlüsselt"] = {
368328,
},
["Lehren der Ältesten"] = {
368389,
},
["Karaffe des unangezapften Potentials"] = {
368491,
},
["Mausoleumschultermodul"] = {
368663,
},
["Mausoleumbrustmodul"] = {
368664,
},
["Mausoleumhelmmodul"] = {
368665,
},
["Mausoleumbeinmodul"] = {
368666,
},
["Mausoleumhandmodul"] = {
368667,
},
["Federführende Kreischerschwarmverkleidung"] = {
368743,
},
["Nach Brill zurückkehren"] = {
368788,
},
["Schlängelnder Kriecherdrache"] = {
368893,
},
["Erneuerter Protodrache"] = {
368896,
},
["Windgeborener Velocidrache"] = {
368899,
},
["Klippenwilddrache"] = {
368901,
},
["Infusionsdiffusion"] = {
369106,
},
["Getränk"] = {
369161,
369162,
428659,
1291949,
1291950,
},
["Schatzkarte erschaffen"] = {
369177,
375917,
375923,
375927,
},
["Essenz des Erwachens"] = {
369277,
},
["Obsidianschemenschwinge rufen"] = {
369293,
},
["Winde von Ohn'ahra"] = {
381996,
},
["Irdener Schutz"] = {
375270,
},
["Schatzkarte: Ebenen von Ohn'ahra"] = {
369403,
378946,
},
["Jade, der strahlende Hellseher"] = {
369451,
},
["Amalgam des Zorns"] = {
369476,
},
["Himmelblauer Sumpfhüpfer"] = {
369480,
},
["Grimmheul"] = {
369666,
},
["Erfahrungstrank"] = {
369707,
},
["Juwelenbesetzter Onyxwelpling"] = {
369723,
374514,
},
["Vielseitiges Langnetz"] = {
369814,
},
["Ornithologische Medizin"] = {
369991,
},
["Rennen zurücksetzen"] = {
370007,
},
["Teile kombinieren"] = {
370098,
},
["Federn ausrupfen"] = {
370150,
},
["[Daon Test]Ultimatives Kampftraining"] = {
370183,
},
["Fallschirm werfen"] = {
374817,
},
["[Daon Test]Kampfübungsstein Bestie"] = {
370240,
},
["[Daon Test]Makelloser Elementarkampfstein"] = {
370241,
},
["Feuerschwenken"] = {
370274,
},
["Seelenfresser des ewigen Gladiators"] = {
370346,
},
["Tribut den Erleuchteten"] = {
370356,
},
["Werkzeuge"] = {
370384,
},
["Kameradschaft"] = {
370433,
},
["Phiole des Auges im Sturm"] = {
370438,
371354,
},
["Phiole der stillen Luft"] = {
370453,
371204,
},
["Phiole der eisigen Konservierung"] = {
370456,
370653,
370661,
370662,
},
["Eisige Phiole der verderbenden Wut"] = {
370457,
374000,
},
["Phiole der aufgeladenen Isolation"] = {
370460,
371386,
},
["Phiole des eisigen Zorns"] = {
370462,
373257,
},
["Phiole der statischen Ermächtigung"] = {
370463,
370652,
},
["Phiole der mäßigen Vielseitigkeit"] = {
370465,
371172,
},
["Luftgetränkte Phiole der Gewandtheit"] = {
370472,
371458,
393712,
393713,
},
["Dampfende Phiole der Finesse"] = {
370473,
371457,
393719,
393721,
},
["Aufgeladene Phiole der Inbrunst"] = {
370476,
371186,
},
["Trank des gefrorenen Verhängnisses"] = {
370478,
371646,
371651,
371653,
},
["Kristalline Phiole der Wahrnehmung"] = {
370483,
371454,
393715,
393716,
},
["Phiole des elementaren Chaos"] = {
370504,
371339,
},
["Erfrischender Heiltrank"] = {
370511,
370539,
},
["Fäulnis in der Flasche"] = {
370521,
372046,
},
["Trank des gefrorenen Fokus"] = {
370524,
371033,
},
["Trank der kühlen Klarheit"] = {
370525,
371149,
371151,
371152,
},
["Trank der welkenden Vitalität"] = {
370528,
371039,
},
["Residualer Wirkstoff der Neuralkanalisierung"] = {
370533,
371622,
},
["Empfindliche Sporensuspension"] = {
370536,
371055,
},
["Elementartrank der ultimativen Macht"] = {
370543,
371028,
},
["Lufterfüllter Manatrank"] = {
370547,
370607,
},
["Elementartrank der Macht"] = {
370551,
371024,
},
["Trank des verstummten Zephyrs"] = {
370556,
371125,
371133,
371134,
},
["Trank der Böen"] = {
370558,
371164,
371166,
371167,
},
["Trank der schockierenden Offenbarung"] = {
370561,
},
["Ohrstöpsel der ruhigen Konzentration"] = {
370568,
},
["Flüchtiger Smaragdfalkenschreiter"] = {
370620,
},
["Tränkekessel der Macht"] = {
370668,
371515,
371519,
371521,
},
["Tränkekessel der ultimativen Macht"] = {
370672,
},
["Kessel der Pooka"] = {
370673,
},
["Nährender Alchemistenstein"] = {
370676,
375844,
},
["Ensemble: Hingabe des Blutritters"] = {
370686,
},
["Metalldetektor der Expedition"] = {
370687,
},
["Transmutieren: Erwecktes Feuer"] = {
370707,
},
["Transmutieren: Erweckter Frost"] = {
370708,
},
["Transmutieren: Erweckte Erde"] = {
370710,
},
["Transmutieren: Erweckte Luft"] = {
370711,
},
["Transmutieren: Verfall zu Element"] = {
370714,
},
["Transmutieren: Ordnung zu Element"] = {
370715,
},
["Urzeitliche Konvergenz"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Weises Räucherwerk"] = {
370723,
371233,
371282,
371283,
},
["Einschläferndes Räucherwerk"] = {
370724,
371239,
371299,
371301,
},
["Herrliches Räucherwerk"] = {
370725,
371467,
371493,
371494,
371497,
371500,
},
["Feuriges Räucherwerk"] = {
370728,
},
["Stabiles fluidisches Drakonium"] = {
370729,
},
["Brutsalz"] = {
370730,
},
["Schauderfeueröl"] = {
370731,
},
["Aufwiegelnde Trankerweiterung"] = {
370732,
},
["Reaktive Phiolenverzierung"] = {
370733,
},
["Glorreiche Einsicht"] = {
370735,
},
["Trankabsorptionshemmer"] = {
370738,
371700,
},
["Einfache Trankexperimente"] = {
370743,
},
["Fortgeschrittene Trankexperimente"] = {
370745,
},
["Einfache Phiolenexperimente"] = {
370746,
},
["Fortgeschrittene Phiolenexperimente"] = {
370747,
},
["Küstengleiter der Tuskarr"] = {
370770,
},
["Instabiles Frostfeuer"] = {
370788,
},
["Schockierende Offenbarung"] = {
370816,
},
["Ensemble: Kleidung der Dunklen Waldläufer"] = {
370822,
},
["Toxingegenmittel"] = {
371045,
407187,
},
["Magisches Elixier des schwindelgeplagten Peons"] = {
371050,
},
["Federführende Kreischerschwarmverkleidung v2"] = {
371103,
},
["Unterirdisches Magmammut"] = {
371176,
},
["Drakonium schmelzen"] = {
371224,
},
["Serevit schmelzen"] = {
371225,
},
["Flasche brackiges Meerwasser"] = {
371279,
371323,
},
["Hohnzirpers Autoexkrementsammeltank"] = {
371300,
},
["Schnur anbringen"] = {
371303,
},
["Rüstungsstacheln"] = {
371349,
372528,
396581,
},
["Khaz'goritsichel"] = {
371365,
},
["Khaz'goritspitzhacke"] = {
371366,
},
["Khaz'goritkürschnermesser"] = {
371367,
},
["Khaz'goritnadelsatz"] = {
371368,
},
["Khaz'goritledermesser"] = {
371369,
},
["Khaz'goritlederwerkzeuge"] = {
371371,
},
["Schwarzdrachenberührter Hammer"] = {
371372,
},
["Khaz'goritschmiedewerkzeugkasten"] = {
371374,
},
["Serevitdietrich"] = {
371394,
371811,
},
["Serevitreparaturhammer"] = {
371768,
},
["Smobas der Amboss"] = {
371403,
378738,
},
["Khaz'goritschmiedehammer"] = {
371412,
},
["Professorin Hohnzirpers federführende Harpyienverkleidung"] = {
371470,
},
["Uralte Chiffren entschlüsseln"] = {
371525,
371574,
},
["Zotti"] = {
371534,
},
["Tränkekessel der ultimativen Macht herstellen"] = {
406963,
406964,
406965,
},
["Verdächtig flaumiges Getränk"] = {
371541,
371546,
371547,
},
["[DNT] Summon Brena's Totem"] = {
371593,
},
["Wakyn"] = {
371594,
},
["Hammer und Nagel"] = {
371603,
},
["Violette Vehemenz beschwören"] = {
371621,
},
["Geheimnistuerische Froschente beschwören"] = {
371636,
},
["I.R.R.E."] = {
371637,
},
["Urzeitlich verstärktes Werkzeug"] = {
371641,
371680,
371681,
},
["Urzeitlicher Schleifstein"] = {
371650,
},
["Kristallines Minimonster beschwören"] = {
371655,
},
["Urzeitlicher Gewichtsstein"] = {
371674,
},
["Herrn Muskoxeles beschwören"] = {
371675,
},
["Urbeschwerte Waffe"] = {
371676,
371677,
371678,
},
["Urzeitlicher Klingenstein"] = {
371682,
},
["Leyszepter"] = {
371689,
},
["Tasche durchsuchen"] = {
371831,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Kessel der Pooka herstellen"] = {
371723,
371724,
371725,
},
["Wutentbrannte Rache"] = {
371886,
},
["Jauler beschwören"] = {
371925,
},
["Zeitverlorener Slyvern"] = {
371930,
},
["I.R.R.E.R."] = {
372084,
},
["Erneuerter Protodrache: Rote Schuppen"] = {
372091,
},
["Sternschnuppenschleuderer"] = {
372092,
},
["Alchemistische Aromatasche"] = {
372120,
},
["Fischernetz werfen"] = {
393734,
},
["Sternenschlag 2"] = {
372282,
},
["Turnierbanner"] = {
372403,
},
["Schneller Rückzug"] = {
372409,
},
["Temporaler Destabilisierungsstrahl"] = {
372959,
373029,
},
["Rubinspeer"] = {
372533,
},
["Elementerfüllter Raketenhelm"] = {
372573,
382371,
},
["Azurblauer Feschfisch"] = {
372585,
},
["Ladungsköder"] = {
372666,
390568,
},
["Urzeitliche Infusion"] = {
405452,
},
["Jeans Glücksfisch beschwören"] = {
372750,
},
["Ausgelaugten Azurkristall benutzen"] = {
372762,
},
["Ausgerüsteter Gegenstand Totemverfolger"] = {
372848,
},
["Azurblauen Verteidiger ermächtigen"] = {
373031,
},
["I.R.R.E.S.T."] = {
373061,
},
["Seilpeitscher"] = {
373112,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Elemente absorbieren"] = {
373160,
},
["Weisheitsspeichergerät"] = {
373230,
},
["Heiliger Drachenschlag"] = {
373235,
397648,
397650,
397652,
},
["Eisbindung"] = {
373239,
397258,
397261,
397262,
},
["Schicksalhaftes Potenzial"] = {
373264,
},
["Schicksalhafte Bestimmung"] = {
373266,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Defekter Tarner 54"] = {
373351,
},
["Konzentrierte Essenz des Wassers"] = {
373463,
},
["Flammenfragmente verschmelzen"] = {
373564,
},
["Temporalpartikel auslaugen"] = {
373569,
},
["Geborgter Atem"] = {
373629,
},
["Loyales Magmammut"] = {
373859,
},
["Tyrs Segen"] = {
394716,
},
["Gezähmte Flatterlibelle"] = {
374032,
},
["Azurflatterlibelle"] = {
374034,
},
["Tiefgrüne Flatterlibelle"] = {
374048,
},
["Überlassener Sandhuscher"] = {
374071,
},
["Uralter Salamanther"] = {
374090,
},
["Korallenschuppensalamanther"] = {
374097,
},
["Sturmbalgsalamanther"] = {
374098,
},
["Brodelnde Schnecke"] = {
374138,
},
["Panzerklatscher"] = {
374155,
},
["Schleimiger Schneckelementar"] = {
374157,
},
["Aggressive Weltenschnecke"] = {
374162,
},
["Überlassenes Fischermammut"] = {
374172,
},
["Moosmammut"] = {
374194,
},
["Ebenenschreiterträger"] = {
374196,
},
["Trunk der Verjüngung"] = {
374203,
375881,
},
["Steinbalgpacktier des Forschers"] = {
374204,
},
["Kälte der Tiefen"] = {
374233,
},
["Tyrs Läuterung"] = {
374243,
},
["Lizi, Donnerrückgrattrampler"] = {
374247,
},
["Ruheloser Hornschreiter"] = {
374263,
},
["Wütendes Magmammut"] = {
374275,
},
["Erneuertes Magmammut"] = {
374278,
},
["Listiger Rubin der Königin"] = {
374437,
},
["Meditativer mystischer Saphir"] = {
374438,
},
["Geladener schillernder Smaragd"] = {
374439,
},
["Gesplitterter Onyx des Mentors"] = {
374440,
},
["Gediegener Ewigkeitsbernstein"] = {
374441,
},
["Listiger Alexstraszit"] = {
374442,
},
["Alexstraszit des Mentors"] = {
374443,
},
["Strahlender Alexstraszit"] = {
374444,
},
["Tödlicher Alexstraszit"] = {
374445,
},
["Strahlender Malygit"] = {
374446,
},
["Geladener Malygit"] = {
374447,
},
["Meditativer Malygit"] = {
374448,
},
["Stürmischer Malygit"] = {
374449,
},
["Listiger Ysmaragd"] = {
374450,
},
["Schneidender Ysmaragd"] = {
374453,
},
["Geladener Ysmaragd"] = {
374454,
},
["Spiegelnder Ysmaragd"] = {
374455,
},
["Neltharit des Mentors"] = {
374456,
},
["Schneidender Neltharit"] = {
374457,
},
["Meditativer Neltharit"] = {
374458,
},
["Rissiger Neltharit"] = {
374459,
},
["Gezackter Nozdorit"] = {
374460,
},
["Kraftvoller Nozdorit"] = {
374461,
},
["Imposanter Nozdorit"] = {
374462,
},
["Beständiger Nozdorit"] = {
374463,
},
["Gravierter Endlosdiamant"] = {
374465,
},
["Wilder Endlosdiamant"] = {
374467,
},
["Fachkundiger Endlosdiamant"] = {
374468,
},
["Kugel des Ursteins prüfen"] = {
374469,
},
["Prunkvoller Endlosdiamant"] = {
374470,
},
["Gestufte Medaillonfassung"] = {
374472,
},
["Schimmernder Schnallengürtel"] = {
374475,
},
["Drakonische Phiole"] = {
374477,
},
["Rahmenlose Linse"] = {
374478,
},
["Glänzender Stein"] = {
374480,
},
["Löschsand"] = {
374483,
},
["Schreibsand"] = {
374484,
},
["Götze der Lebensbinderin"] = {
374486,
376642,
},
["Götze des Spruchwirkers"] = {
374488,
376640,
},
["Götze der Träumerin"] = {
374490,
376638,
},
["Götze des Erdwächters"] = {
374493,
376636,
},
["Anhänger der bevorstehenden Gefahren"] = {
374494,
},
["Juwelenbesetztes Amulett des blutroten Kämpfers"] = {
374495,
},
["Juwelensignet des blutroten Kämpfers"] = {
374496,
},
["Signet der titanischen Einsicht"] = {
374497,
},
["Ringgebundenes Stundenglas"] = {
374498,
376300,
},
["Elementarschleife"] = {
374499,
375323,
},
["Halsreif der Abschirmung"] = {
374501,
375218,
},
["Narzisstenstatue"] = {
374502,
376585,
},
["Revitalisierende rote Schnitzerei"] = {
374506,
376020,
},
["Statue von Tyrs Herold"] = {
374508,
376955,
},
["\"Piñata\" der Djaradin"] = {
374509,
376953,
377084,
377085,
},
["Juwelenbesetzter Rubinwelpling"] = {
374510,
375711,
},
["Juwelenbesetzter Smaragdwelpling"] = {
374511,
375712,
},
["Juwelenbesetzter Saphirwelpling"] = {
374512,
375709,
},
["Juwelenbesetzter Bernsteinwelpling"] = {
374516,
375710,
},
["Projektionsprisma"] = {
374518,
374957,
},
["Juwelenbesetzte Opfergabe"] = {
374522,
},
["Konvergentes Prisma"] = {
374525,
376088,
},
["Zweistärkenbrille fürs Grobe"] = {
374530,
},
["Linkshänderlupe"] = {
374531,
},
["Kopflupe aus gesplittertem Onyx"] = {
374532,
},
["Chromatischer Fokus"] = {
374537,
},
["Dreistärkenbrille fürs Feine"] = {
374538,
},
["Luxuriöse Leselupe"] = {
374540,
},
["Kopflupe aus Alexstraszit"] = {
374542,
},
["Vision der Träumerin"] = {
374547,
},
["Ruhm des Hüters"] = {
374548,
},
["Preis des Erdwächters"] = {
374549,
},
["Geduld des Zeitwächters"] = {
374550,
},
["Juwelenbesetztes Drachenherz"] = {
374551,
},
["Elementarharmonie"] = {
374553,
},
["Kastanie"] = {
374600,
},
["Rauchdiffusor"] = {
374604,
},
["Abpausbild der Tafel erschaffen"] = {
374629,
},
["Spürnase"] = {
374678,
},
["Zeitverlorener Baumflatter"] = {
374710,
},
["Segen der Sturmfresserin"] = {
377453,
382092,
},
["Pistazie"] = {
374734,
},
["Gezeitengeist"] = {
374751,
},
["Staubgeist"] = {
374755,
},
["Brandgeist"] = {
374840,
},
["Windstoßgeist"] = {
374883,
},
["Bärli"] = {
374887,
},
["Whiskuk"] = {
374889,
},
["Wertvollster Besitz"] = {
374893,
},
["Schnuckel"] = {
374895,
},
["Schlüsselsteinkarte festlegen: Die Eisendocks"] = {
374925,
},
["Schlüsselsteinkarte festlegen: Grimmgleisdepot"] = {
374926,
},
["Herr Hupe"] = {
374998,
},
["Geistflamme"] = {
375035,
},
["Verstörter Foliant"] = {
375036,
},
["Pinkie"] = {
375043,
1297823,
},
["Bunbo"] = {
375045,
},
["Kuschel"] = {
375047,
},
["\"Strassbesetzte\" Sonnenbrille"] = {
375063,
},
["Phönixwunschküken"] = {
375084,
},
["Aschenflügel"] = {
375085,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
},
["Widerstandsfähige Maske des blutroten Kämpfers"] = {
375126,
},
["Widerstandsfähiger Brustharnisch des blutroten Kämpfers"] = {
375127,
},
["Widerstandsfähige Beinkleider des blutroten Kämpfers"] = {
375128,
},
["Widerstandsfähige Schulterpolster des blutroten Kämpfers"] = {
375129,
},
["Widerstandsfähige Handschuhe des blutroten Kämpfers"] = {
375130,
},
["Widerstandsfähige Stiefel des blutroten Kämpfers"] = {
375131,
},
["Widerstandsfähige Gelenkbänder des blutroten Kämpfers"] = {
375132,
},
["Widerstandsfähiger Gürtel des blutroten Kämpfers"] = {
375133,
},
["Adamantgugel des blutroten Kämpfers"] = {
375134,
},
["Adamantkettenpanzer des blutroten Kämpfers"] = {
375135,
},
["Adamantgamaschen des blutroten Kämpfers"] = {
375136,
},
["Adamantschulterklappen des blutroten Kämpfers"] = {
375137,
},
["Adamantstulpen des blutroten Kämpfers"] = {
375138,
},
["Adamanttreter des blutroten Kämpfers"] = {
375139,
},
["Adamantmanschetten des blutroten Kämpfers"] = {
375140,
},
["Adamantgürtung des blutroten Kämpfers"] = {
375141,
},
["Schleimige Auswurfstiefel"] = {
375142,
},
["Giftdornenfußlappen"] = {
375143,
},
["Herzerwärmende Verbündetenfelljacke"] = {
375144,
},
["Gelenkbänder des alten Geistes"] = {
375145,
},
["Schneeballformer"] = {
375146,
},
["Schnur mit spirituellem Schnickschnack"] = {
375147,
},
["Wutentbrannte Geisterkapuze"] = {
375148,
},
["Wutentbrannte Fußlappen der Wiedergutmachung"] = {
375149,
},
["Gifttriefende Stampfer"] = {
375150,
},
["Treter des sauren Hagels"] = {
375151,
},
["Lasso des Windgeistes"] = {
375152,
},
["Abtropfer des Ahnen"] = {
375153,
},
["Handschutz der Schuppenzügel"] = {
375154,
},
["Wutentbrannte Stiefel der Verschonung"] = {
375155,
},
["Wutentbrannter Kettenhelmschutz"] = {
375156,
},
["Verbündetenbeinschützer von Sansok Khan"] = {
375157,
},
["Fangzahnverzierungen"] = {
377708,
},
["Frostiges Aufwertungsset"] = {
375161,
},
["Wildes Aufwertungsset"] = {
375162,
},
["Gnollzelt"] = {
375171,
},
["Sitzsack der Tuskarr"] = {
375172,
376751,
},
["Wutentbrannter Balg"] = {
375176,
},
["Wutentbrannte Schuppen"] = {
375180,
},
["Großzügige Blumentasche"] = {
375189,
},
["Verstärkter Rucksack"] = {
375190,
},
["Kappe des Kürschnereiexperten"] = {
375191,
},
["Prächtige Deckung"] = {
375192,
},
["Stoßfeste Handschuhe"] = {
375193,
},
["Meisterkittel"] = {
375194,
},
["Feuerfeste Schürze"] = {
375195,
},
["Hut des Alchemieexperten"] = {
375196,
},
["Lodergugel"] = {
381424,
},
["Blümchen"] = {
375223,
},
["Zeitverlorener Salamanther"] = {
375235,
},
["Rosa Salamanther"] = {
375242,
},
["Pilot"] = {
375266,
},
["Gravierte Schneide"] = {
375293,
},
["Wasserflasche"] = {
375295,
},
["Schwarzkrallenflügelrucksack"] = {
375298,
},
["Stockentchen"] = {
375312,
},
["Quak-E"] = {
375321,
382332,
},
["Grünliche Ente"] = {
375344,
},
["Zeitverlorene Ente"] = {
375355,
},
["Ruhestein des Zeitwanderers"] = {
375357,
},
["Bodenrüttler"] = {
375366,
},
["Fabelhafter Stimmungsring"] = {
375369,
},
["Hufhelfer"] = {
375378,
},
["Verbandskasten"] = {
375381,
},
["Schwarzfedernbrüter"] = {
375413,
},
["Leuchtfeder"] = {
375448,
},
["Rückenschwimmerbaumzahn"] = {
375473,
},
["Somnius"] = {
414994,
},
["Verzauberte Winde"] = {
375497,
},
["Nagi"] = {
375499,
},
["Emmah"] = {
375511,
},
["Patos"] = {
375536,
},
["Berylpelz"] = {
375553,
},
["Zeitverlorenes Vorquinfohlen"] = {
375567,
},
["Harke werfen"] = {
375570,
},
["Pallibrius"] = {
414979,
},
["Siedende blaue Magie"] = {
375607,
},
["Kobaldt"] = {
375642,
},
["Spyragos"] = {
375707,
},
["Ursturmling"] = {
375713,
},
["Köder für Schuppenbauchmakrelen"] = {
375779,
},
["Köder für Tausendbisspiranhas"] = {
375781,
},
["Köder für temporale Drachenköpfe"] = {
375784,
},
["Köder für himmelblaue Stachelfische"] = {
375785,
},
["Kristalliner Lapis"] = {
375845,
},
["Keshkis Käfergefäß"] = {
375855,
},
["Schatzkarte: Die Küste des Erwachens"] = {
375918,
},
["Schatzkarte: Thaldraszus"] = {
375920,
},
["Schatzkarte: Das Azurblaue Gebirge"] = {
375926,
},
["Abgefüllte Pheromone"] = {
375935,
},
["Band der Neuanfänge"] = {
376233,
},
["Fürst Blattington beschwören"] = {
376302,
},
["Horn des mächtigen Jägers"] = {
376438,
},
["Open Garrision Tree [DNT]"] = {
376443,
378853,
},
["Kapuze der dringlichen Zeit"] = {
376492,
},
["Amicia des Blauen"] = {
376493,
387144,
},
["Wutentbrannte Bindung der Gestik"] = {
376494,
},
["Wutentbrannte Beinwickel der Wahrscheinlichkeit"] = {
376495,
387307,
},
["Blaue Drachensohlen"] = {
376496,
383200,
},
["Verbündetenhandgelenksschützer der Zeitverschiebung"] = {
376497,
},
["Azurgewobene Pantoffeln"] = {
376501,
},
["Chronostoffschärpe"] = {
376505,
},
["Wildstoffumhang des blutroten Kämpfers"] = {
376519,
},
["Wildstofftunika des blutroten Kämpfers"] = {
376520,
},
["Wildstofftreter des blutroten Kämpfers"] = {
376521,
},
["Wildstoffhandschuhe des blutroten Kämpfers"] = {
376522,
},
["Wildstoffkapuze des blutroten Kämpfers"] = {
376523,
},
["Wildstoffgamaschen des blutroten Kämpfers"] = {
376524,
},
["Wildstoffschulterpolster des blutroten Kämpfers"] = {
376525,
},
["Wildstoffschärpe des blutroten Kämpfers"] = {
376526,
},
["Wildstoffbänder des blutroten Kämpfers"] = {
376527,
},
["Azurgewobener Expeditionsrucksack"] = {
376529,
},
["Forscherbanner der Kräuterkunde"] = {
376531,
387218,
387255,
387257,
},
["Forscherbanner der Geologie"] = {
376532,
387911,
387935,
387937,
},
["Schillerndes Poliertuch"] = {
376534,
},
["Chromatischer Stickereifaden"] = {
376536,
},
["Schimmernder Stickereifaden"] = {
376537,
},
["Schillernder Zauberfaden"] = {
387284,
387285,
387286,
},
["Gefrorener Zauberfaden"] = {
376539,
387291,
387293,
387294,
},
["Temporaler Zauberfaden"] = {
376540,
387295,
387296,
387298,
},
["Blaues Seidenfutter"] = {
376541,
387335,
},
["Bronzierte Griffwickel"] = {
376542,
396442,
},
["Wildstoffalchemistenrobe des Meisters"] = {
376544,
},
["Wildstoffkochmütze des Meisters"] = {
376548,
},
["Wildstoffverzaubererhut des Meisters"] = {
376550,
},
["Wildstoffanglermütze des Meisters"] = {
376552,
},
["Wildstoffgärtnerhut des Meisters"] = {
376554,
},
["Wutentbrannter Wildstoffballen"] = {
376559,
},
["Chronostoffreagenzientasche"] = {
376561,
},
["Mit Drakoniumstoffschere spielen"] = {
376563,
},
["Mit Khaz'goritstoffschere spielen"] = {
376564,
},
["Lieblingsplüschente"] = {
376565,
},
["Tristes Sargtuch"] = {
376566,
383503,
},
["Zeitreisekissen"] = {
376567,
387288,
},
["Kaltes Kissen"] = {
376568,
387381,
},
["Expeditionszelt der Drachenschuppenexpedition"] = {
376570,
},
["Kantiger Endlosdiamant"] = {
376582,
},
["Arkanobombe"] = {
376600,
},
["Drakoniumarmschützer des blutroten Kämpfers"] = {
376617,
},
["Drakoniumbrustplatte des blutroten Kämpfers"] = {
376618,
},
["Drakoniumstulpen des blutroten Kämpfers"] = {
376619,
},
["Drakoniumbeinschützer des blutroten Kämpfers"] = {
376620,
},
["Drakoniumhelm des blutroten Kämpfers"] = {
376621,
},
["Drakoniumschulterstücke des blutroten Kämpfers"] = {
376622,
},
["Drakoniumsabatons des blutroten Kämpfers"] = {
376623,
},
["Drakoniumtaillenschutz des blutroten Kämpfers"] = {
376624,
},
["Saurer Apfel"] = {
376662,
},
["Ohunastange"] = {
376664,
},
["Magmaschild"] = {
379420,
},
["Ekrazathals bunter Reißzahn"] = {
376801,
},
["Flüssiger Mut"] = {
376814,
},
["Frostiges Aufwertungsset anwenden"] = {
376819,
376845,
376847,
},
["Wildes Aufwertungsset anwenden"] = {
376822,
376844,
376848,
},
["Verstärktes Aufwertungsset anwenden"] = {
376839,
376843,
376849,
},
["Erde verteilen"] = {
376868,
},
["Otto"] = {
376873,
},
["Brauner Späherottuk"] = {
376875,
},
["Elementarseelenkäfig"] = {
376878,
},
["Ottuk des Elfenbeinhändlers"] = {
376879,
},
["Gelber Späherottuk"] = {
376880,
},
["Überlassene Ottukvorhut"] = {
376898,
},
["Brauner Kriegsottuk"] = {
376910,
},
["Otterweltlicher Trägerottuk"] = {
376912,
},
["Gelber Kriegsottuk"] = {
376913,
},
["Magischer Schneeball"] = {
393620,
},
["Wasserelementarflasche werfen"] = {
376948,
},
["Karte aktivieren: Hohes Blätterdach"] = {
376949,
},
["Drache des blutroten Gladiators"] = {
377071,
},
["Schnelligkeit des Horizontschreiters"] = {
393762,
},
["Drachenritt"] = {
377178,
421948,
},
["Wiederhergestellte Ruhe"] = {
377229,
},
["Prototyprahmen für ein majestätisches Geschirr"] = {
377280,
},
["Prototyprahmen für ein Geschirr des Forschers"] = {
377281,
},
["Notizen des Rüstungsschmieds der Nokhud"] = {
377327,
},
["Schneeklauenjunges"] = {
377361,
},
["Käferbeißerschildkröte"] = {
377392,
},
["Saphirkrabbe"] = {
377407,
},
["Gestreifter Schlangenbeisser"] = {
377417,
},
["Rosenrothüpfer"] = {
377423,
},
["Flammendekoration"] = {
377449,
394393,
},
["Herbeigezauberte Frostkugel"] = {
377450,
396391,
},
["Flüsterndes Symbol der Inkarnation"] = {
377452,
},
["Rasselnder Rubin"] = {
377454,
},
["Eisbluttodesfessel"] = {
377455,
},
["Weg der kontrollierten Strömungen"] = {
377456,
},
["Alltotem des Meisters"] = {
377457,
},
["Versprechen der Bruthüterin"] = {
377462,
382280,
},
["Manische Trauerfackel"] = {
377463,
394954,
},
["Verzweifelte Herbeirufung"] = {
377464,
377465,
},
["Lächerlich luxuriöser Glücksring"] = {
377638,
},
["Entenfalle platzieren"] = {
377679,
},
["Wiederverwertete Kriechermine"] = {
377690,
},
["Falle herstellen"] = {
377752,
},
["Zeitkompression"] = {
377781,
},
["Wilde Strauchfrucht verfüttern"] = {
377869,
},
["Kürzlich gefüttert"] = {
1282987,
},
["Kalu'ak-Figur"] = {
377804,
377823,
378091,
378092,
},
["Lava einfrieren"] = {
377892,
},
["Gulchaks Zeiger"] = {
377953,
},
["Halbglasbrille"] = {
377960,
},
["Verfolgungsquest"] = {
1221476,
},
["Arkaner Haken"] = {
378061,
},
["Taschenschokolade"] = {
378093,
},
["Gestohlener Raketensprung"] = {
378171,
},
["Toxifiziert"] = {
378758,
},
["Hilfe des Ältestengeistes"] = {
378225,
},
["Basrans Hartnäckigkeit"] = {
378233,
398064,
},
["Erneut versuchen"] = {
378452,
},
["Weichgeschmolzene Schokolade"] = {
378302,
},
["Wilde Inspiration"] = {
378315,
},
["Foliantengebundene Fäulnis"] = {
378391,
},
["Gabe des Weltenbrechers"] = {
378461,
},
["Protodrachen bändigen"] = {
378778,
},
["Gereiftes drakonisches Gebräu"] = {
379076,
},
["Gedeihende Dornen"] = {
379396,
379422,
},
["Starkes Gift"] = {
379985,
380148,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Schulterschmiedestein des Gewölbes"] = {
380183,
},
["Brustschmiedestein des Gewölbes"] = {
380184,
},
["Handschmiedestein des Gewölbes"] = {
380185,
},
["Beinschmiedestein des Gewölbes"] = {
380186,
},
["Helmschmiedestein des Gewölbes"] = {
380187,
},
["Packende Kälte"] = {
380717,
381064,
},
["Schriftrolle des Verkaufs"] = {
381258,
384486,
384487,
385197,
},
["Schild des Handwerkers"] = {
381262,
381547,
},
["Luftgetränkte Phiole der schnellen Hände"] = {
381264,
381270,
393689,
393692,
},
["Geschwungene Klaue von Todesriss"] = {
381274,
},
["Wildbalgtrommeln"] = {
381301,
},
["Wasser der Fälle"] = {
381304,
},
["Gnollzelt aufbauen"] = {
398159,
},
["Energie nutzen"] = {
381319,
},
["Grobes Steinsalz"] = {
381363,
},
["Diverse exotische Gewürze"] = {
381364,
},
["Zweimal gebackene Kartoffel"] = {
381365,
},
["Käse und Quaker"] = {
381367,
},
["Makrelenimbiss"] = {
381368,
},
["Potenziell Protein"] = {
381369,
},
["Süßsaure Muschelsuppe"] = {
381370,
},
["Frühstück für drakonische Champions"] = {
381371,
},
["Beilagensalat"] = {
381373,
},
["Unfassbar scharfes Kochmesser"] = {
381375,
},
["Schnee im Hörnchen"] = {
381376,
382729,
},
["Walrossmuffin"] = {
381377,
382761,
},
["Festtagskuchen"] = {
381378,
382880,
},
["Schmackhafter Schlüpflingschmaus"] = {
381380,
382909,
},
["Pikantes Wasser"] = {
381381,
},
["Köstlicher Drachenspeichel"] = {
381382,
},
["Magentee"] = {
381383,
},
["Verkohlte Flunkersteaks"] = {
381385,
},
["Basiliskenrührei"] = {
381386,
},
["Dreifachgewürzter Mammutkebap"] = {
381388,
},
["Gerne gesund"] = {
381389,
},
["Rechtzeitiges Ableben"] = {
381391,
},
["Fangfilet"] = {
381392,
},
["Flügelrossfischteller"] = {
381393,
},
["Salzgebackenes Fischküchlein"] = {
381395,
},
["Freche Fischstäbchen"] = {
381396,
},
["Aromatische Meeresfrüchteplatte"] = {
381397,
},
["Brutzelndes Meeresfrüchteensemble"] = {
381398,
},
["Rache, kalt serviert"] = {
381399,
},
["Tausendgrät-Zungenschlitzer"] = {
381400,
},
["Großes himmelblaues Meer"] = {
381402,
},
["Brüffelchschmorbraten"] = {
381403,
},
["Flussuferpicknick"] = {
381404,
},
["Bratentenschmaus"] = {
381407,
},
["Scannen"] = {
381410,
},
["Gesalzenes Hackfleisch"] = {
381411,
},
["Schicksalhafter Glückskeks"] = {
381412,
},
["Yusas herzhafter Eintopf"] = {
381413,
382423,
},
["Grals Andacht"] = {
381415,
},
["Grals Verehrung"] = {
381417,
},
["Grals Hingabe"] = {
381418,
},
["Vorrat an drakonischen Delikatessen"] = {
381420,
},
["Explodierendes Speerfragment"] = {
381471,
381484,
},
["Telix das Sturmhorn"] = {
381529,
},
["Taschenuhrbeschleunigung"] = {
381609,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Mutierte Magmammutschuppe"] = {
381705,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Toller Hut"] = {
381716,
},
["Schutzstein der Ahnen"] = {
381734,
},
["Welpen an der Leine"] = {
381736,
},
["Schätze von Neltharus"] = {
381766,
381768,
},
["Fertiger Prototyp eines majestätischen Geschirrs"] = {
381848,
},
["Fertiger Prototyp eines Geschirrs des Forschers"] = {
381849,
},
["Murbrille"] = {
381856,
},
["Verlust der Hemmung"] = {
381879,
},
["Keksspender"] = {
381902,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Schockdrosselnder Seeleninhalierer"] = {
381924,
387246,
},
["Ungeziefervernebler"] = {
392625,
},
["Prall gefüllte Lebensschote"] = {
382108,
},
["Götze des reinen Verfalls"] = {
388603,
},
["Aufwiegelndes Signollfeuer"] = {
382119,
},
["Diamanttodesfessel"] = {
382132,
},
["Köder für scheue Kreaturen"] = {
382134,
442680,
},
["Schlachthorn des Heimatlandes"] = {
382139,
387777,
},
["Infernokartenset"] = {
382147,
},
["Dankbares Kleintier herbeirufen"] = {
382159,
},
["Obhut des Pflegers"] = {
382161,
},
["Arkanokristallisiert"] = {
382307,
},
["Überentwickelte Ärmelverlängerer"] = {
382317,
},
["Unnötig komplexe Handgelenksschützer"] = {
382318,
},
["Komplizierte Manschetten"] = {
382319,
},
["Komplexe Handgelenksschützer"] = {
382320,
},
["Alter Qualmer"] = {
382321,
},
["Urzeitliche Dekonstruktionsladung"] = {
382322,
384382,
},
["Schmiergranate"] = {
382323,
384141,
392612,
392613,
},
["Tüftelei: Neltharions Odem"] = {
382324,
},
["Geschossschleudertrieb"] = {
382325,
385775,
},
["Hochleistungsthermoscanner"] = {
382326,
386152,
386153,
386154,
},
["Feuerwerksbündel"] = {
382327,
},
["R.E.T.T.E.R."] = {
382328,
},
["Khaz'goritanglerfreund"] = {
382329,
},
["Kreatureinäscherungskanister"] = {
382330,
386690,
386835,
386837,
},
["L.O.C.K.V.O.G.E.L."] = {
382331,
386279,
},
["Raumkrümmende Haftgranate"] = {
382333,
384534,
384607,
384608,
},
["Tüftelei: Alarmgeschütz 2000"] = {
382334,
},
["Grüner Feuerflieger"] = {
382335,
383731,
},
["H.I.L.F.E."] = {
382336,
},
["Tragbare Werkbank des Tüftlers"] = {
382337,
384908,
},
["Tragbarer Labortisch des Alchemisten"] = {
382338,
384907,
},
["Endloses Morastschlickerzsäckchen"] = {
382339,
},
["Federgetriebene Khaz'goritstoffschere"] = {
382340,
},
["Helm des Khaz'goritgräbers"] = {
382341,
},
["Khaz'goritklemme des Edelsteinschleifers"] = {
382342,
},
["Gravitationsverschieber"] = {
382343,
384495,
384515,
384518,
},
["Tüftelei: Geerdete Schaltkreise"] = {
382344,
},
["Wirr verbundene Drähte"] = {
382346,
},
["Überladener Übertakter"] = {
382348,
},
["Präventionseinheit gegen kritisches Versagen"] = {
382349,
384341,
},
["Kalibrierter Sicherheitsschalter"] = {
382350,
},
["Magazin mit heilenden Pfeilgeschossen"] = {
382351,
415446,
},
["S.I.E.G.-Knopf Mk. 10"] = {
382353,
384068,
},
["Verdächtig tickende Kiste"] = {
382354,
},
["Kreatureinäscherungskanister mit Zielhilfe"] = {
382355,
386839,
386841,
386843,
},
["Gravitationsverschieber mit Zielhilfe"] = {
382356,
386582,
386585,
386588,
},
["Urzeitliche Dekonstruktionsladung mit Zielhilfe"] = {
382357,
386521,
},
["Viel zu stille Kiste"] = {
382358,
},
["Tüftelei: Teilchenbeschleuniger 2000"] = {
382359,
},
["Rasiermesserscharfes Zahnrad"] = {
382361,
},
["Schnell tickendes Zahnrad"] = {
382362,
},
["Sorgfältig kalibriertes Zahnrad"] = {
382363,
},
["Zahnrad in Einheitsgröße"] = {
382364,
},
["Vollkommen sichere Raketen"] = {
382365,
386243,
386245,
386246,
},
["Endloser Nadelhaufen"] = {
382366,
386252,
386254,
386255,
},
["Wyrmlochgenerator: Dracheninseln"] = {
382367,
},
["Zentraler Niederschlagsauslöser"] = {
382368,
},
["Umweltemulator"] = {
382369,
},
["Kicherbrille"] = {
382370,
384585,
},
["Qualitätsgesichertes Optikmodul"] = {
382383,
},
["Vielmeilenvergrößerungsglas"] = {
382384,
},
["Zerstörerisches Zielfernrohr"] = {
382385,
},
["Stabilisierte Sehhilfe des sensiblen Wächters"] = {
382386,
},
["P.E.N.G. x2"] = {
382387,
},
["Leichte Okularlinsen"] = {
382388,
},
["Augenwinkelprojektoren"] = {
382389,
},
["Oszillierendes Wildnisoptikmodul"] = {
382390,
},
["Kampffertiges Fernglas"] = {
382391,
},
["Helm des Drakoniumgräbers"] = {
382392,
},
["Endloses Steinkrustenerzsäckchen"] = {
382393,
},
["Drakoniumanglerfreund"] = {
382394,
},
["Drakoniumklemme des Edelsteinschleifers"] = {
382395,
},
["Federgetriebene Drakoniumstoffschere"] = {
382396,
},
["Drakoniumummanteltes Samophlang"] = {
382397,
},
["Drakoniumgehirnwellenverstärker"] = {
382398,
},
["Khaz'goritummanteltes Samophlang"] = {
382399,
},
["Khaz'goritgehirnwellenverstärker"] = {
382400,
},
["Tüftelei: Ebenenvertauscher"] = {
382401,
},
["Gyroskopisches Kaleidoskop"] = {
382402,
},
["Blauer Feuerflieger"] = {
382403,
383728,
},
["Roter Feuerflieger"] = {
382404,
383730,
},
["Drakonische Schießschuhe"] = {
382405,
},
["Neuraler Stummschalter Mk. 3"] = {
382407,
384129,
},
["Atomarer Rekalibrierer"] = {
382408,
384911,
},
["Aufkommendes Frösteln"] = {
382414,
},
["Erfrischender Tanz"] = {
382415,
384615,
},
["Behüter"] = {
382416,
},
["Großbankett der Kalu'ak"] = {
382427,
},
["Krug mit überschüssigem Schleim"] = {
382452,
},
["Schwelendes Inferno"] = {
382455,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Drachenfruchtenergie"] = {
392721,
},
["Schaudernetzbrutling"] = {
382811,
},
["Bronzeschuppenkartenschachtel"] = {
382913,
},
["Dunkelmondkartenset: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Glanzlose Stachelmuschel"] = {
383026,
},
["Dunkelmond-Booster-Pack"] = {
383058,
},
["Wachsenden Vorrat an drakonischen Delikatessen herrichten"] = {
383063,
},
["Schläfchen mit Quaki"] = {
383065,
},
["Fähigkeiten der Zeile gewähren"] = {
383077,
},
["Kochtopf der Maruuk"] = {
383081,
},
["Köder für Querflossen-Flügelrossfische"] = {
383093,
},
["Köder für Inselfinnenschwertfische"] = {
383095,
},
["Azurarkanverstärker"] = {
383166,
},
["Glückshufeisen"] = {
383169,
},
["Persönlicher Panzer"] = {
383188,
},
["\"Erfrischung\""] = {
383213,
},
["Tuskarrdingi"] = {
383268,
},
["Dunkelmondkartensetschachtel: Inferno"] = {
383325,
},
["Glutschuppenkartenschachtel"] = {
383333,
},
["Azurschuppenkartenschachtel"] = {
383336,
},
["Kohleschuppenkartenschachtel"] = {
383337,
},
["Grünschuppenkartenschachtel"] = {
383339,
},
["Sumpfdrossels Schrumpffusel"] = {
383416,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Wildtrüffel"] = {
392749,
},
["Kartenbündel: Dracheninseln"] = {
383512,
},
["Drakonische Kräuterkundeabhandlung"] = {
383515,
},
["Drakonische Bergbauabhandlung"] = {
383516,
},
["Drakonische Schmiedekunstabhandlung"] = {
383517,
},
["Drakonische Lederverarbeitungsabhandlung"] = {
383519,
},
["Drakonische Schneidereiabhandlung"] = {
383520,
},
["Drakonische Alchemieabhandlung"] = {
383522,
},
["Drakonische Verzauberkunstabhandlung"] = {
383523,
},
["Drakonische Juwelierskunstabhandlung"] = {
383524,
},
["Zwitscherrune"] = {
383525,
385330,
396147,
396148,
},
["Summrune"] = {
383527,
385325,
385326,
385327,
},
["Heulrune"] = {
383529,
385575,
385576,
385577,
},
["Runenverzierte Krümmrinde"] = {
383530,
},
["Frostige Rune"] = {
383531,
},
["Azurschuppensiegel"] = {
383533,
},
["Grünschuppensiegel"] = {
383534,
},
["Glutschuppensiegel"] = {
383535,
},
["Bronzeschuppensiegel"] = {
383536,
},
["Kohleschuppensiegel"] = {
383538,
},
["Kompendium des Kernforschers"] = {
383539,
},
["Knisternder Kodex der Inseln"] = {
383540,
},
["Erhellende Säule der Inseln"] = {
383541,
},
["Kinetische Säule der Inseln"] = {
383542,
},
["Krümmrindenstab des Aufsehers"] = {
383543,
},
["Krümmrindenstab des Pioniers"] = {
383544,
},
["Stab des verwitterten Forschers"] = {
383545,
},
["Vantusrune: Das Gewölbe der Inkarnationen"] = {
383546,
384154,
384248,
384306,
},
["Befestigter Federkiel des Schreibers"] = {
383547,
},
["Prächtiger Federkiel des Schreibers"] = {
383548,
},
["Robuste Mischrute des Alchemisten"] = {
383549,
},
["Brillante Mischrute des Alchemisten"] = {
383550,
},
["Glattes Nudelholz des Kochs"] = {
383551,
},
["Hervorragendes Nudelholz des Kochs"] = {
383552,
},
["Drakonisches Schreiben der Aurora"] = {
383554,
},
["Drakonisches Schreiben des Hitzeschocks"] = {
383555,
},
["Drakonisches Schreiben der Feuerpeitsche"] = {
383556,
},
["Drakonisches Schreiben der Harmonischen"] = {
383560,
},
["Drakonisches Schreiben der Unvergleichlichkeit"] = {
383561,
},
["Drakonisches Schreiben der Schnellklinge"] = {
383562,
},
["Lodernde Wahrsagung"] = {
383563,
},
["Illusionspergament: Magmageschoss"] = {
383565,
},
["Illusionspergament: Wasserstrom"] = {
383567,
},
["Illusionspergament: Wirbelnde Brise"] = {
383569,
},
["Illusionspergament: Arkaner Impuls"] = {
383570,
},
["Illusionspergament: Frostiger Wind"] = {
383571,
},
["Illusionspergament: Zauberschild"] = {
383572,
},
["Illusionspergament: Schattenkugel"] = {
383573,
},
["Klippenwilddrache: Kegelförmiger Kopf"] = {
383574,
},
["Klippenwilddrache: Rotes Haar"] = {
383575,
},
["Klippenwilddrache: Dreifache Kopfhörner"] = {
383576,
},
["Hochlanddrache: Schwarzes Haar"] = {
383577,
},
["Hochlanddrache: Dornenkopf"] = {
383578,
},
["Hochlanddrache: Dornennacken"] = {
383579,
},
["Erneuerter Protodrache: Raubtiermuster"] = {
383580,
},
["Erneuerter Protodrache: Rinderhörner"] = {
383581,
},
["Erneuerter Protodrache: Dornenkamm"] = {
383582,
},
["Windgeborener Velocidrache: Schwarzer Pelz"] = {
383583,
},
["Windgeborener Velocidrache: Dornenkopf"] = {
383584,
},
["Windgeborener Velocidrache: Windgepeitschtes Muster"] = {
383585,
},
["Erneuerter Protodrache: Silberne und blaue Rüstung"] = {
383586,
},
["Erneuerter Protodrache: Stählerne und gelbe Rüstung"] = {
383587,
},
["Vertrag: Tuskarr von Iskaara"] = {
383588,
},
["Vertrag: Valdrakkenabkommen"] = {
383590,
384462,
384463,
384464,
},
["Vertrag: Zentauren der Maruuk"] = {
383591,
},
["Vertrag: Handwerkerkonsortium"] = {
383592,
384317,
384320,
384321,
},
["Vertrag: Drachenschuppenexpedition"] = {
383593,
384468,
384469,
384470,
},
["WIRBEL REISSEN"] = {
383611,
},
["Staffelei des Künstlers"] = {
384131,
},
["Flasche der Wirbelwinde"] = {
383751,
},
["Drakonische Inschriftenkundeabhandlung"] = {
383759,
},
["Entfesselte Lebensflamme"] = {
383761,
},
["Dunkelmondkartensetschachtel: Raureif"] = {
383767,
},
["Dunkelmondkartensetschachtel: Tanz"] = {
383770,
},
["Dunkelmondkartensetschachtel: Behüter"] = {
383772,
},
["Rätsel von Algeth'ar"] = {
383781,
},
["Lodernde Tinte"] = {
383786,
},
["Blühende Tinte"] = {
383787,
},
["Ruhige Tinte"] = {
383788,
},
["Windschuppengleiter"] = {
383789,
},
["Kosmische Tinte"] = {
383790,
},
["Brünierte Tinte"] = {
383791,
},
["Pfeife des Smaragdtrainers"] = {
383798,
398396,
},
["Rubinwelpenpanzer"] = {
383812,
389843,
},
["Traumlandschaftprisma"] = {
383815,
},
["Kompass des Buschräubers"] = {
383817,
},
["Drakonische Ingenieurskunstabhandlung"] = {
383844,
},
["Wilde Rachfeder"] = {
383920,
},
["An Feuer und Flamme gebunden"] = {
383926,
},
["Eiserne Fackel des Wanderers"] = {
383929,
},
["Kugel aus gezacktem Eis"] = {
383931,
388931,
433824,
},
["Schlagendes Herz des Wassers"] = {
383934,
432692,
},
["Bröckelnde Macht"] = {
383941,
},
["Ausrüstung der Drachenspiele"] = {
383950,
386692,
},
["Rohe Zandalichilis"] = {
384009,
},
["Teilchenbeschleuniger 2000"] = {
384044,
454749,
},
["Ebenenvertauscher"] = {
384081,
454748,
},
["Alarmgeschütz 2000"] = {
384098,
454747,
},
["Die Messschieber des Kartografen"] = {
384112,
},
["Atem der Ebenen"] = {
384163,
},
["Pfeilspitze der Shikaarjägerin"] = {
384191,
},
["Smaragdgrüner Gram"] = {
384270,
},
["Schwarzer Feuerflieger"] = {
384310,
384313,
},
["Bronzener Feuerflieger"] = {
384311,
384314,
},
["Tüfteleischmelzsicherungen"] = {
384338,
},
["Vertrag: Tuskarr"] = {
384459,
384460,
384461,
},
["Vertrag: Zentauren"] = {
384465,
384466,
384467,
},
["Federgelagertes Kondensatorgehäuse"] = {
384489,
384491,
},
["Segen des Behüters"] = {
384532,
},
["Taivans Trompete"] = {
384539,
},
["Tödliche Windstöße"] = {
384580,
},
["Blut der Khanswache"] = {
384594,
},
["Verzierte Drachenstatue"] = {
384614,
},
["Schoten verbrauchen"] = {
384636,
},
["Kyrakkas sengende Glut"] = {
384649,
},
["Granyths robuste Schuppe"] = {
384661,
433000,
434064,
},
["Illusorischer Zauberschild"] = {
384710,
},
["Illusionäre Zauberschriftrolle: Magmageschoss"] = {
384711,
},
["Katzenminze werfen"] = {
384825,
},
["Endloses Säckchen der Archäologischen Akademie"] = {
384849,
},
["Illusionspergament: Liebeszauber"] = {
384869,
},
["Weiches violettes Kissen"] = {
384870,
},
["Dünnes Kissen der Archäologischen Akademie"] = {
384871,
},
["Kleines dreieckiges Kissen"] = {
384872,
},
["Graues Marmoni"] = {
384874,
},
["Banner der Forscherliga"] = {
384875,
},
["Banner der Archäologischen Akademie"] = {
384876,
},
["Ensemble: Stoffrüstung des renommierten Forschers"] = {
384877,
},
["Ensemble: Lederrüstung des renommierten Forschers"] = {
384878,
},
["Ensemble: Kettenrüstung des renommierten Forschers"] = {
384879,
},
["Ensemble: Plattenrüstung des renommierten Forschers"] = {
384880,
},
["Schuldschein"] = {
384890,
},
["Täuschend echte Überbrückungskabel"] = {
384895,
384902,
384903,
},
["Erblühende Wahrsagung"] = {
384948,
},
["Ruhige Wahrsagung"] = {
384949,
},
["Wächtervorquin"] = {
384963,
},
["Im Lager geschult"] = {
385071,
},
["Umweltemulator beschwören"] = {
385085,
},
["Majestätischer gepanzerter Vorquin"] = {
385115,
},
["Gepanzerter Vorquinleyschreiter"] = {
385131,
},
["Schneller gepanzerter Vorquin"] = {
385134,
},
["Geflüster der Tiefe"] = {
458863,
},
["Überlassener Ohunaaufklärer"] = {
385260,
},
["Dämmerschwingenohuna"] = {
385262,
},
["Zenetküken"] = {
385266,
},
["Magischer Schneeschlitten"] = {
385297,
},
["Platz für Nachtisch"] = {
385336,
},
["Bogenlichtvitalkorrektoren"] = {
385404,
},
["Raserei des Brechers"] = {
385420,
},
["Karte erstellen: Ebenen von Ohn'ahra"] = {
385500,
},
["Atem von Neltharion"] = {
385520,
},
["Illusionäre Zauberschriftrolle: Frostiger Wind"] = {
385584,
},
["Illusionäre Zauberschriftrolle: Arkaner Impuls"] = {
385585,
},
["Signalleuchtfeuer verschießen"] = {
385602,
},
["Illusionäre Zauberschriftrolle: Wirbelnde Brise"] = {
385615,
},
["Karte erstellen: Thaldraszus"] = {
385708,
386308,
386311,
},
["Temperamentvolle Himmelskralle"] = {
385738,
},
["Karte erstellen: Küste des Erwachens"] = {
385763,
386262,
386268,
391957,
},
["Gyroskopisches Kaleidoskop anwenden"] = {
385766,
385768,
385770,
},
["Geschossschleudertrieb anwenden"] = {
385772,
385773,
},
["Zentralen Niederschlagsauslöser beschwören"] = {
385792,
},
["Jagdbogen"] = {
385804,
},
["R.E.T.T.E.R. beschwören"] = {
385809,
385968,
385969,
},
["Illusionäre Zauberschriftrolle: Liebeszauber"] = {
385822,
},
["Illusionäre Zauberschriftrolle: Schattenkugel"] = {
385823,
},
["Zeitdurchdringende Kralle"] = {
385884,
},
["Umbrelskuls gebrochenes Herz"] = {
385902,
432699,
},
["Duselente eskortieren"] = {
385941,
},
["Offenbarendes Drachenauge"] = {
385996,
},
["Unerbittliche Resonanz"] = {
386000,
},
["Unerbittlicher Schwinger"] = {
432995,
},
["Götze der trampelnden Hufe"] = {
386175,
},
["Zu Räucherwerk vermahlen"] = {
386212,
},
["Gesalzene Fischreste"] = {
386267,
},
["Karte erstellen: Azurblaues Gebirge"] = {
386300,
386303,
386307,
},
["Wyrmloch erzeugen"] = {
386379,
},
["Scharfer Fisch"] = {
386413,
},
["Ausgesuchter Tang"] = {
386414,
},
["Fettklumpen"] = {
386415,
},
["Nappas berühmter Tee"] = {
386416,
},
["Kochend heiße Orcamilch"] = {
386417,
},
["Ancheevies"] = {
386418,
},
["Winziger Leviathanknochen"] = {
386419,
},
["Frostbrutprotowyrm"] = {
386452,
},
["Schicksalskartenset"] = {
386497,
},
["Mechanische Maestroente"] = {
386508,
},
["Orchestrion der Maestroente"] = {
386522,
},
["Schicksalhafter Materiespalter"] = {
386528,
},
["Stab des verwitterten Forschers - Zufallseffekt"] = {
386572,
},
["Lubbins"] = {
386575,
},
["Aschefederamulett"] = {
386599,
},
["Erwachender Raureif"] = {
386624,
},
["Illusionäre Zauberschriftrolle: Wasserstrom"] = {
386638,
},
["Tüftelei: Polaritätsverstärker"] = {
386667,
},
["Schmiergranate mit Zielhilfe"] = {
386670,
387903,
392614,
392615,
},
["Spitzen des Büßerstahls"] = {
388400,
},
["Fragmentierter Seelenblick"] = {
388403,
},
["Griff der verdammten Königin"] = {
388408,
},
["Weltenbrechermitgliedschaft"] = {
386848,
},
["Eisrückengroppe"] = {
386888,
},
["Grungel"] = {
386889,
},
["Keulenfisch"] = {
386890,
},
["Lakkamukkrötenfisch"] = {
386891,
},
["Kiste leeren"] = {
386906,
},
["Beutel voller zorniger Winde"] = {
387068,
},
["Verdorbener Raureifflossenthunfisch"] = {
387136,
},
["Gewebter Chronostoff"] = {
393818,
},
["Hagelsturmpanzerdon"] = {
387231,
},
["Plünderer drakonischer Stoffe der Dracheninseln"] = {
387313,
},
["Marktzelt aufbauen"] = {
398329,
},
["S.I.T.Z."] = {
387447,
},
["Vielseitiger Sturmköder"] = {
387459,
},
["Umhang der vielen Gesichter"] = {
387661,
},
["Insigne des Sturmjägers"] = {
387671,
},
["Bronzener Rennenthusiast"] = {
387685,
},
["Sterias Obskuritätszauber"] = {
387686,
},
["Instabiler Elementarzusammenfluss"] = {
387690,
388242,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Azurgewobene Gewänder"] = {
393768,
},
["Ensemble: Blutrote Valdrakkenkleidung"] = {
388075,
},
["Ensemble: Azurblaue Valdrakkenkleidung"] = {
388076,
},
["Ensemble: Schwarze Valdrakkenkleidung"] = {
388077,
},
["Ensemble: Grüne Valdrakkenkleidung"] = {
388079,
},
["Ensemble: Bronzene Valdrakkenkleidung"] = {
388080,
},
["Magieknabberer"] = {
388085,
},
["Blutroter Protowelpe"] = {
388086,
},
["Banner der roten Drachen"] = {
388088,
},
["Banner der schwarzen Drachen"] = {
388089,
},
["Banner der blauen Drachen"] = {
388090,
},
["Banner der bronzenen Drachen"] = {
388091,
},
["Banner der grünen Drachen"] = {
388092,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["Gebüsch der Verborgenheit"] = {
388214,
},
["Trainingsattrappe der Tuskarr"] = {
388229,
},
["Ensemble: Lederrüstung des Tuskarrhändlers"] = {
388257,
},
["Reisesuppentopf der Tuskarr"] = {
388258,
},
["Torheit des Fischers"] = {
388259,
},
["Gummiartiger Fischkopf"] = {
388261,
},
["Sitzsack mit blauem Bezug"] = {
388262,
},
["Gebrauchte Vermessungsgeräte"] = {
388267,
},
["Schwarzer Flatterkäfer"] = {
388268,
},
["Kompass des Wegfinders"] = {
388275,
},
["Robuste Expeditionsschaufel"] = {
388279,
},
["Zunderkasten"] = {
388319,
},
["Flammenwerferfackel"] = {
388465,
},
["Baummauls eitriger Splitter"] = {
395175,
},
["Foliant der instabilen Macht"] = {
388559,
391290,
432777,
},
["Wurfrätsel: Leckerli"] = {
388590,
},
["Mischrätsel: Leckerli"] = {
388591,
},
["Gefrorener Raureifflossenthunfisch"] = {
388640,
},
["Großes Mrgrglhjorn"] = {
396963,
},
["Singender Stein als Miniatur"] = {
388881,
396588,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Sturmie"] = {
388913,
},
["Schriftstück des kritischen Treffers"] = {
388930,
},
["Ewigwährendes Horn des Lavaschwimmens"] = {
388966,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Anfängerglück"] = {
389051,
},
["Eine Sammlung meiner Selbst"] = {
389072,
},
["Großzügige Goblingranate"] = {
389074,
},
["Zombifiziert"] = {
389075,
},
["Unerträglicher Geruch"] = {
389090,
},
["Klingenschluchttalisman"] = {
389116,
},
["Scheren"] = {
389123,
},
["Schriftstück des Tempos"] = {
389135,
},
["Schriftstück der Meisterschaft"] = {
389136,
},
["Primalistengefängnis"] = {
389140,
},
["Echo der Höhle"] = {
389143,
},
["Lodernde Qual"] = {
389144,
},
["Schriftstück der Vielseitigkeit"] = {
389151,
},
["Schlachtrüstung der Nokhud erschaffen"] = {
389162,
397802,
397803,
},
["Kämpfer der Nokhud"] = {
389168,
},
["Gugel des Feuerspuckers"] = {
389171,
},
["Gorlockristalle"] = {
389199,
},
["Weißglockenpigment"] = {
389200,
},
["Feuerstuhlschlüssel"] = {
389290,
},
["Hingabe des kritischen Treffers"] = {
389292,
},
["Hingabe des Tempos"] = {
389293,
},
["Hingabe der Meisterschaft"] = {
389294,
},
["Hingabe der Vielseitigkeit"] = {
389295,
},
["Schriftstück der Vermeidung"] = {
389297,
389397,
},
["Schriftstück des Lebensraubs"] = {
389298,
389398,
},
["Schriftstück der Geschwindigkeit"] = {
389300,
389400,
},
["Hingabe der Vermeidung"] = {
389301,
},
["Erinnerung an Nulltheria"] = {
389302,
},
["Hingabe des Lebensraubs"] = {
389303,
},
["Hingabe der Geschwindigkeit"] = {
389304,
},
["Echo des Infernos"] = {
389363,
},
["Echo der Tiefen"] = {
389378,
},
["Echo der Höhen"] = {
389384,
},
["Anmutiges Ausweichen"] = {
389403,
},
["Regenerativer Lebensraub"] = {
389404,
},
["Schnelle Heimkehr"] = {
389405,
},
["Erweckte Werte"] = {
389410,
},
["Bewegungsbeschleunigung"] = {
389416,
},
["Reserve der Intelligenz"] = {
389417,
},
["Anhaltende Stärke"] = {
389419,
},
["Ohunabegleiter"] = {
389429,
},
["Funken der Genialität erzeugen"] = {
391331,
},
["Energiekern abstimmen"] = {
389437,
},
["Brise des Ebenenläufers"] = {
389479,
},
["Sicherheit des Reiters"] = {
389480,
},
["Lehm des Hüters"] = {
389484,
},
["Funke der Ursprünglichen"] = {
389498,
},
["Insigne der Drachenschuppenexpedition"] = {
389500,
389664,
395658,
396830,
},
["Insigne der Tuskarr von Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Bakarbegleiter"] = {
389503,
},
["Insigne der Zentauren der Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Insigne des Valdrakkenabkommens"] = {
389506,
389669,
395661,
396834,
},
["Drakonische Gewandtheit"] = {
389508,
},
["Drakonische Finesse"] = {
389513,
},
["Drakonische Genialität"] = {
389519,
},
["Drakonische Wahrnehmung"] = {
389525,
},
["Drakonischer Einfallsreichtum"] = {
389530,
},
["Brennende Schrift"] = {
389537,
},
["Irdene Schrift"] = {
389540,
},
["Weise Verfügung"] = {
389542,
},
["Gefrorene Schrift"] = {
389543,
},
["Wehende Schrift"] = {
389546,
},
["Brennende Hingabe"] = {
389547,
},
["Irdene Hingabe"] = {
389549,
},
["Weise Hingabe"] = {
389550,
},
["Gefrorene Hingabe"] = {
389551,
},
["Wehende Hingabe"] = {
389558,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
},
["Illusion: Urtümliche Meisterschaft"] = {
389768,
390839,
},
["Spielercharakter entzaubern"] = {
389769,
},
["Illusorische Verzierung: Feuer"] = {
390951,
},
["Privatveranstaltung"] = {
389793,
},
["Weises Amalgam"] = {
389801,
},
["Urgewalt"] = {
389987,
},
["+4 Schmiedekunst"] = {
390067,
},
["Szepter des Spektakels: Feuer"] = {
390124,
},
["Szepter des Spektakels: Frost"] = {
390235,
},
["Adlertraining"] = {
390240,
},
["Rastet mit Eurem Adler"] = {
390282,
},
["Windiger Begleiter"] = {
390363,
},
["Restauriertes Titanenartefakt"] = {
390420,
},
["Sehr bequemer Pelz"] = {
390444,
},
["Bequemer Pelzstapel"] = {
390453,
},
["Stromschwinger"] = {
390458,
},
["Panthisnektar"] = {
390466,
},
["Öliger Tropfkappenhut"] = {
390467,
},
["Infernosamen"] = {
390468,
},
["Goblintretmine"] = {
390580,
},
["Ritualstein des Monarchen"] = {
390643,
390764,
},
["Fleischiger Stängel"] = {
390703,
},
["Hydrolebenssamen"] = {
390704,
},
["Drakonisches Schreiben der Genialität"] = {
390847,
},
["Drakonisches Schreiben des Einfallsreichtums"] = {
390848,
},
["Drakonisches Schreiben der Mehrfachherstellung"] = {
390849,
},
["Drakonisches Schreiben der Herstellungsgeschwindigkeit"] = {
390850,
},
["Drakonisches Schreiben der Finesse"] = {
390851,
},
["Drakonisches Schreiben der Wahrnehmung"] = {
390852,
},
["Drakonisches Schreiben der Gewandtheit"] = {
390853,
},
["Beutel öffnen"] = {
390875,
},
["Blumenstrauß werfen"] = {
390907,
427700,
},
["Urzeitliche Beschwörung"] = {
390975,
391075,
391076,
391122,
},
["Einigermaßen stabilisiertes Arkana"] = {
391023,
},
["Ruhestein des Windweisen der Ohn'ir"] = {
391042,
},
["Fetzige Tuskarrparty"] = {
391048,
},
["Obsidianeigelege"] = {
391148,
},
["Zeitenbrechende Klaue"] = {
391293,
},
["Schlüsselsteinstufe festlegen: 36"] = {
391388,
},
["Schlüsselsteinstufe festlegen: 37"] = {
391390,
},
["Schlüsselsteinstufe festlegen: 38"] = {
391391,
},
["Schlüsselsteinstufe festlegen: 39"] = {
391392,
},
["Schlüsselsteinstufe festlegen: 40"] = {
391393,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Algetis klaffendes Maul"] = {
391525,
},
["Kohlebefeuerte Rippchen"] = {
391589,
},
["Rauchiger Portwein"] = {
391590,
},
["Zitroniger Silberblatttee"] = {
391594,
},
["Zimtiger Aschenblütentee"] = {
391596,
},
["Aruunembeerentörtchen"] = {
391603,
},
["Konzentrierte urzeitliche Infusion erschaffen"] = {
391609,
},
["Statische Ansammlung"] = {
391612,
},
["Steinkrallenblütenspieß"] = {
391615,
},
["Druidischer Traumsalat"] = {
391618,
},
["Drachenfruchtpunsch"] = {
391619,
},
["Poschierter azsunianscher Hummer"] = {
391620,
},
["Uralte Giftwolke"] = {
391621,
},
["Seltener Jahrgangsarkwein"] = {
391624,
},
["Karamellisierter Wels des Kapitäns"] = {
391626,
},
["Mantisgarnelencocktail"] = {
391628,
},
["Venriks Ziegenmilch"] = {
391635,
},
["Essenz des Schattens von Solethus"] = {
391637,
},
["Gebratene Meeresnebelnudeln"] = {
391641,
},
["Frittierte Kaisertaschen"] = {
391643,
},
["Mit Roquefortkäse gefüllte Paprika"] = {
391645,
},
["Pikanter Pomfruchtkuchen"] = {
391653,
},
["Rabenbeerenpanacotta"] = {
391657,
},
["Moiras Lieblingsespresso"] = {
391664,
},
["Verzauberter Kompass"] = {
391679,
},
["Urzeitliche Infusion erschaffen"] = {
391682,
},
["Feine Taladorkäseplatte"] = {
391693,
},
["Ritheremblütenblätter"] = {
391747,
},
["Klauendisteldornen"] = {
391748,
},
["Geschenk des Hains"] = {
391749,
},
["Teratablätter"] = {
391750,
},
["Flussglöckchenknollen"] = {
391751,
},
["Fangzähnchenblütenblätter"] = {
391752,
},
["Winterbeeren"] = {
391753,
},
["Pestling"] = {
391754,
},
["Leykugel"] = {
391756,
},
["Seidenpflanzenfasern"] = {
391758,
},
["Zypressenbeeren"] = {
391759,
},
["Tizianextrakt"] = {
391763,
},
["Purpurtizianextrakt"] = {
391764,
},
["Rankenblumenfasern"] = {
391766,
},
["Gratonasamen"] = {
391767,
},
["Thaldraszuswurzel"] = {
391768,
},
["Schrank der endlosen Umhänge"] = {
391776,
},
["Szepter des Spektakels: Luft"] = {
393356,
},
["Szepter des Spektakels: Erde"] = {
393370,
},
["Szepter des Spektakels: Ordnung"] = {
393375,
},
["Illusorische Verzierung: Frost"] = {
391809,
},
["Illusorische Verzierung: Luft"] = {
391810,
},
["Illusorische Verzierung: Erde"] = {
391811,
},
["Illusorische Verzierung: Ordnung"] = {
391812,
},
["Illusion: Urluft"] = {
391813,
392448,
},
["Illusion: Urerde"] = {
391814,
392469,
},
["Illusion: Urfeuer"] = {
391815,
392473,
},
["Illusion: Urfrost"] = {
391816,
392475,
},
["Windgeborener Velocidrache: Silberne und blaue Rüstung"] = {
391832,
},
["Hochlanddrache: Silberne und blaue Rüstung"] = {
391834,
},
["Klippenwilddrache: Silberne und blaue Rüstung"] = {
391836,
},
["Hochlanddrache: Stählerne und gelbe Rüstung"] = {
391845,
},
["Klippenwilddrache: Stählerne und gelbe Rüstung"] = {
391846,
},
["Windgeborener Velocidrache: Stählerne und orange Rüstung"] = {
391848,
},
["Auf magische Weise magische Feenblume"] = {
391949,
},
["Wasserfalle werfen"] = {
392244,
},
["Pipfunkes pfiffiges Pendant der Protektion"] = {
391968,
},
["Schroffis verbeultes Horn"] = {
392008,
},
["Instabile arkane Zelle"] = {
392090,
},
["Stark gewürzte Keule"] = {
392123,
},
["Sarghas Talisman"] = {
392210,
},
["Feder der Vergessenen"] = {
392208,
},
["[DNT] Duckling"] = {
392219,
},
["Trophäe des erfahrenen Jägers"] = {
392237,
},
["Oschisuche"] = {
392270,
},
["Schlitten ziehen"] = {
392311,
},
["Kataklysmischer Schlag"] = {
392359,
},
["Ohn Lite trinken"] = {
392343,
},
["Lebende Schlammmaske"] = {
392351,
},
["Lady Federschein"] = {
392380,
},
["Windversiegelte Manakapsel"] = {
392409,
},
["Steuerung für bereiftes Schwebeschiffchen"] = {
392427,
},
["Ensemble: Kettenrüstung des glorreichen Drachenreiters"] = {
392450,
},
["Ensemble: Ornat des verderbten Runenlords"] = {
392499,
},
["Ensemble: Plattenpanzer des Beschützers von Val'sharah"] = {
392500,
},
["Ensemble: Lederrüstung des Sylvanpirschers"] = {
392502,
},
["Ensemble: Kettenrüstung des Gezeitenrufers"] = {
392522,
},
["Ensemble: Gewänder der Leere"] = {
392526,
},
["Ensemble: Schlachtrüstung der Leere"] = {
392551,
},
["Ensemble: Tracht der feierlichen Wache"] = {
392601,
},
["Kompendium der Liebe"] = {
392603,
},
["Immerscheinnektar"] = {
392647,
},
["Trophäenmaske der Djaradin"] = {
392690,
},
["Saat der erneuerten Seelen"] = {
392700,
},
["Ensemble: Obsidiandracthyrkettenrüstung"] = {
392707,
},
["Ensemble: Sabellians Stoffrüstungsgewänder"] = {
392747,
},
["Elementarschmettern: Luft"] = {
392761,
},
["Elementarschmettern: Erde"] = {
392812,
},
["Elementarschmettern: Feuer"] = {
392819,
},
["Elementarschmettern: Frost"] = {
392820,
},
["Elementarschmettern: Ordnung"] = {
392821,
},
["Super-Panzerkhanbande"] = {
392825,
},
["Ensemble: Kettenrüstung der Leere"] = {
392850,
},
["Ensemble: Kriegsplatte der Leere"] = {
392868,
},
["Drakonische Kürschnereiabhandlung"] = {
392944,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["Würziger Köder"] = {
392978,
},
["Arkanstabilisierte Vorräte"] = {
392998,
},
["Ensemble: Lederrüstung des Kvaldirspähers"] = {
393028,
},
["Ensemble: Kriegsplatte des Helarjarberserkers"] = {
393032,
},
["PvP-Ausrüstung aufwerten"] = {
393073,
},
["Obsidianprotowelpe"] = {
393330,
},
["Drakonische Verstärkung"] = {
393438,
},
["Smaragdgrüne Traumzeit"] = {
393455,
},
["Schlüsselsteinkarte festlegen: Obere Schwarzfelsspitze"] = {
393481,
},
["Schlüsselsteinkarte festlegen: Immergrüner Flor"] = {
393482,
411613,
},
["Schlüsselsteinkarte festlegen: Schattenmondgrabstätte"] = {
393483,
},
["Schlüsselsteinkarte festlegen: Auchindoun"] = {
393484,
},
["Schlüsselsteinkarte festlegen: Blutschlägermine"] = {
393485,
},
["Schlüsselsteinkarte festlegen: Himmelsnadel"] = {
393486,
},
["Schlüsselsteinkarte festlegen: Tempel der Jadeschlange"] = {
393487,
},
["Schlüsselsteinkarte festlegen: Brauerei Sturmbräu"] = {
393488,
},
["Schlüsselsteinkarte festlegen: Tor der Untergehenden Sonne"] = {
393489,
},
["Schlüsselsteinkarte festlegen: Shado-Pan-Kloster"] = {
393490,
},
["Schlüsselsteinkarte festlegen: Belagerung des Niuzaotempels"] = {
393491,
},
["Schlüsselsteinkarte festlegen: Mogu'shanpalast"] = {
393492,
},
["Schlüsselsteinkarte festlegen: Scholomance"] = {
393493,
},
["Schlüsselsteinkarte festlegen: Scharlachrote Hallen"] = {
393494,
},
["Schlüsselsteinkarte festlegen: Scharlachrotes Kloster"] = {
393495,
},
["Schlüsselsteinkarte festlegen: Akademie von Algeth'ar"] = {
393496,
},
["Schlüsselsteinkarte festlegen: Hallen der Infusion"] = {
393497,
},
["Schlüsselsteinkarte festlegen: Brackenfellhöhle"] = {
393498,
},
["Schlüsselsteinkarte festlegen: Das Azurblaue Gewölbe"] = {
393499,
},
["Schlüsselsteinkarte festlegen: Angriff der Nokhud"] = {
393500,
},
["Schlüsselsteinkarte festlegen: Neltharus"] = {
393501,
},
["Schlüsselsteinkarte festlegen: Rubinlebensbecken"] = {
393502,
},
["Schlüsselsteinkarte festlegen: Uldaman: Vermächtnis von Tyr"] = {
393503,
},
["Geschmolzener Guss"] = {
409091,
},
["Urzeitliche Inspiration"] = {
393549,
},
["Meisterhammer"] = {
393583,
455533,
1224093,
},
["Todesritterklassenset, Blut, 2 Teile"] = {
393621,
},
["Todesritterklassenset, Blut, 4 Teile"] = {
393622,
},
["Todesritterklassenset, Frost, 2 Teile"] = {
393623,
},
["Todesritterklassenset, Frost, 4 Teile"] = {
393624,
},
["Todesritterklassenset, Unheilig, 2 Teile"] = {
393626,
},
["Todesritterklassenset, Unheilig, 4 Teile"] = {
393627,
},
["Dämonenjägerklassenset, Verwüstung, 2 Teile"] = {
393628,
},
["Dämonenjägerklassenset, Verwüstung, 4 Teile"] = {
393629,
},
["Dämonenjägerklassenset, Rachsucht, 2 Teile"] = {
393630,
},
["Dämonenjägerklassenset, Rachsucht, 4 Teile"] = {
393631,
},
["Druidenklassenset, Gleichgewicht, 2 Teile"] = {
393632,
},
["Druidenklassenset, Gleichgewicht, 4 Teile"] = {
393633,
},
["Druidenklassenset, Wildheit, 2 Teile"] = {
393635,
},
["Druidenklassenset, Wildheit, 4 Teile"] = {
393636,
},
["Druidenklassenset, Wächter, 2 Teile"] = {
393637,
},
["Druidenklassenset, Wächter, 4 Teile"] = {
393638,
},
["Druidenklassenset, Wiederherstellung, 2 Teile"] = {
393639,
},
["Druidenklassenset, Wiederherstellung, 4 Teile"] = {
393641,
},
["Ruferklassenset, Verheerung, 2 Teile"] = {
393642,
},
["Ruferklassenset, Verheerung, 4 Teile"] = {
393643,
},
["Ruferklassenset, Bewahrung, 2 Teile"] = {
393644,
},
["Ruferklassenset, Bewahrung, 4 Teile"] = {
393645,
},
["Jägerklassenset, Tierherrschaft, 2 Teile"] = {
393646,
},
["Jägerklassenset, Tierherrschaft, 4 Teile"] = {
393647,
},
["Jägerklassenset, Treffsicherheit, 2 Teile"] = {
393648,
},
["Jägerklassenset, Treffsicherheit, 4 Teile"] = {
393649,
},
["Jägerklassenset, Überleben, 2 Teile"] = {
393650,
},
["Jägerklassenset, Überleben, 4 Teile"] = {
393652,
},
["Magierklassenset, Arkan, 2 Teile"] = {
393653,
},
["Magierklassenset, Arkan, 4 Teile"] = {
393654,
},
["Magierklassenset, Feuer, 2 Teile"] = {
393655,
},
["Magierklassenset, Feuer, 4 Teile"] = {
393656,
},
["Magierklassenset, Frost, 2 Teile"] = {
393657,
},
["Magierklassenset, Frost, 4 Teile"] = {
393658,
},
["Mönchsklassenset, Braumeister, 2 Teile"] = {
393659,
},
["Mönchsklassenset, Braumeister, 4 Teile"] = {
393660,
},
["Mönchsklassenset, Nebelwirker, 2 Teile"] = {
393661,
},
["Mönchsklassenset, Nebelwirker, 4 Teile"] = {
393663,
},
["Mönchsklassenset, Windläufer, 2 Teile"] = {
393666,
},
["Mönchsklassenset, Windläufer, 4 Teile"] = {
393668,
},
["Paladinklassenset, Heilig, 2 Teile"] = {
393670,
},
["Paladinklassenset, Heilig, 4 Teile"] = {
393672,
},
["Paladinklassenset, Schutz, 2 Teile"] = {
393673,
},
["Paladinklassenset, Schutz, 4 Teile"] = {
393674,
},
["Paladinklassenset, Vergeltung, 2 Teile"] = {
393675,
},
["Paladinklassenset, Vergeltung, 4 Teile"] = {
393677,
},
["Priesterklassenset, Disziplin, 2 Teile"] = {
393679,
},
["Priesterklassenset, Disziplin, 4 Teile"] = {
393681,
},
["Priesterklassenset, Heilig, 2 Teile"] = {
393682,
},
["Priesterklassenset, Heilig, 4 Teile"] = {
393683,
},
["Priesterklassenset, Schatten, 2 Teile"] = {
393684,
},
["Priesterklassenset, Schatten, 4 Teile"] = {
393685,
},
["Schamanenklassenset, Elementar, 2 Teile"] = {
393688,
},
["Schamanenklassenset, Elementar, 4 Teile"] = {
393690,
},
["Schamanenklassenset, Verstärkung, 2 Teile"] = {
393691,
},
["Schamanenklassenset, Verstärkung, 4 Teile"] = {
393693,
},
["Schamanenklassenset, Wiederherstellung, 2 Teile"] = {
393695,
},
["Schamanenklassenset, Wiederherstellung, 4 Teile"] = {
393697,
},
["Hexenmeisterklassenset, Gebrechen, 2 Teile"] = {
393698,
},
["Hexenmeisterklassenset, Gebrechen, 4 Teile"] = {
393699,
},
["Hexenmeisterklassenset, Dämonologie, 2 Teile"] = {
393701,
},
["Hexenmeisterklassenset, Dämonologie, 4 Teile"] = {
393702,
},
["Hexenmeisterklassenset, Zerstörung, 2 Teile"] = {
393703,
},
["Hexenmeisterklassenset, Zerstörung, 4 Teile"] = {
393704,
},
["Kriegerklassenset, Waffen, 2 Teile"] = {
393705,
},
["Kriegerklassenset, Furor, 2 Teile"] = {
393708,
},
["Kriegerklassenset, Furor, 4 Teile"] = {
393709,
},
["Kriegerklassenset, Schutz, 2 Teile"] = {
393710,
},
["Kriegerklassenset, Schutz, 4 Teile"] = {
393711,
},
["Schurkenklassenset, Meucheln, 2 Teile"] = {
393724,
},
["Schurkenklassenset, Meucheln, 4 Teile"] = {
393725,
},
["Schurkenklassenset, Gesetzlos, 2 Teile"] = {
393727,
},
["Schurkenklassenset, Gesetzlos, 4 Teile"] = {
393728,
},
["Schurkenklassenset, Täuschung, 2 Teile"] = {
393729,
},
["Schurkenklassenset, Täuschung, 4 Teile"] = {
393730,
},
["Schwingenreißer der Qalashi"] = {
393839,
},
["Kugel der Obsidianschuppe"] = {
393866,
},
["Gruselhelm"] = {
393900,
},
["Flüchtige Sande"] = {
393977,
},
["Quecksilbersande"] = {
393979,
},
["Schwingende Sande"] = {
393985,
},
["Zeitgefangene Sande"] = {
393989,
},
["Müde Sande"] = {
393994,
},
["Fleischfallschirm"] = {
394041,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Dracheninselsamen pflanzen"] = {
394170,
},
["Bivigosas Blutwurst"] = {
394174,
},
["Heimathort Hell"] = {
394197,
},
["Verrottete Dracheninselsamen pflanzen"] = {
394188,
},
["Selbstverbreitende Dracheninselsamen pflanzen"] = {
394208,
},
["Purpurvorquin"] = {
394216,
},
["Saphirvorquin"] = {
394218,
},
["Bronzevorquin"] = {
394219,
},
["Obsidianvorquin"] = {
394220,
},
["Aufgebrachte Dracheninselsamen pflanzen"] = {
394273,
},
["Tobende Erde herstellen"] = {
394276,
},
["Tobendes Feuer herstellen"] = {
394277,
},
["Tobende Luft herstellen"] = {
394278,
},
["Tobende Ordnung herstellen"] = {
394280,
},
["Tobenden Frost herstellen"] = {
394284,
},
["Tobenden Verfall herstellen"] = {
394285,
},
["Tobende Zorneskraft herstellen"] = {
394286,
},
["Teeservice aus Walknochen"] = {
394317,
},
["Drachenteeservice"] = {
394318,
},
["Expeditionssprengladungen"] = {
394322,
},
["Brand der Bruthüterin"] = {
394452,
},
["Barriere der Bruthüterin"] = {
394455,
},
["Elementarkodex der ultimativen Macht"] = {
394505,
},
["Merithras Segen"] = {
394704,
},
["Erinnerung an Tyr"] = {
394713,
},
["Tutaqans Belobigung"] = {
394718,
},
["Boshafter Säbelzahn"] = {
394737,
394738,
},
["Drachkinzähmen leicht gemacht"] = {
394788,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Licht der Schöpfung"] = {
394927,
},
["Nemesis des Himmels"] = {
394928,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["Schwert des Vorpostens"] = {
395014,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Alle Handwerksfertigkeiten auf 100 setzen"] = {
395235,
450951,
1260024,
},
["Donnernde Kugel"] = {
436789,
436794,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Schlüsselsteinaffix hinzufügen: Donnernd"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["Schwerer Mammutdiebstahl"] = {
395425,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Ensemble: Plattenrüstung des kosmischen Aspiranten"] = {
395515,
},
["Ensemble: Kettenrüstung des kosmischen Aspiranten"] = {
395520,
},
["Ensemble: Lederrüstung des kosmischen Aspiranten"] = {
395522,
},
["Ensemble: Stoffrüstung des kosmischen Aspiranten"] = {
395523,
},
["Ensemble: Kriegerrüstung des kosmischen Gladiators"] = {
395524,
},
["Ensemble: Hexenmeisterrüstung des kosmischen Gladiators"] = {
395525,
},
["Ensemble: Schamanenrüstung des kosmischen Gladiators"] = {
395526,
},
["Ensemble: Schurkenrüstung des kosmischen Gladiators"] = {
395527,
},
["Ensemble: Priesterrüstung des kosmischen Gladiators"] = {
395528,
},
["Ensemble: Paladinrüstung des kosmischen Gladiators"] = {
395529,
},
["Ensemble: Mönchsrüstung des kosmischen Gladiators"] = {
395530,
},
["Ensemble: Magierrüstung des kosmischen Gladiators"] = {
395533,
},
["Ensemble: Jägerrüstung des kosmischen Gladiators"] = {
395534,
},
["Ensemble: Druidenrüstung des kosmischen Gladiators"] = {
395536,
},
["Ensemble: Dämonenjägerrüstung des kosmischen Gladiators"] = {
395537,
},
["Ensemble: Todesritterrüstung des kosmischen Gladiators"] = {
395538,
},
["Ensemble: Plattenrüstung des entfesselten Aspiranten"] = {
395539,
},
["Ensemble: Kettenrüstung des entfesselten Aspiranten"] = {
395575,
},
["Ensemble: Lederrüstung des entfesselten Aspiranten"] = {
395576,
},
["Ensemble: Stoffrüstung des entfesselten Aspiranten"] = {
395577,
},
["Ensemble: Plattenrüstung des entfesselten Gladiators"] = {
395579,
},
["Ensemble: Kettenrüstung des entfesselten Gladiators"] = {
395580,
},
["Ensemble: Lederrüstung des entfesselten Gladiators"] = {
395581,
},
["Ensemble: Stoffrüstung des entfesselten Gladiators"] = {
395583,
},
["Ensemble: Plattenrüstung des sündigen Aspiranten"] = {
395585,
},
["Ensemble: Kettenrüstung des sündigen Aspiranten"] = {
395587,
},
["Ensemble: Lederrüstung des sündigen Aspiranten"] = {
395588,
},
["Ensemble: Stoffrüstung des sündigen Aspiranten"] = {
395589,
},
["Ensemble: Plattenrüstung des sündigen Gladiators"] = {
395590,
},
["Ensemble: Kettenrüstung des sündigen Gladiators"] = {
395591,
},
["Ensemble: Lederrüstung des sündigen Gladiators"] = {
395592,
},
["Ensemble: Stoffrüstung des sündigen Gladiators"] = {
395593,
},
["Arsenal: Waffen des kosmischen Gladiators"] = {
395595,
},
["Vorbereitete Zeit"] = {
395601,
},
["Arsenal: Waffen des kosmischen Aspiranten"] = {
395614,
},
["Arsenal: Waffen des entfesselten Gladiators"] = {
395615,
},
["Arsenal: Waffen des entfesselten Aspiranten"] = {
395616,
},
["Arsenal: Waffen des sündigen Aspiranten"] = {
395617,
},
["Arsenal: Revendrethwaffen des sündigen Gladiators"] = {
395618,
},
["Arsenal: Maldraxxuswaffen des sündigen Gladiators"] = {
395619,
},
["Arsenal: Bastionswaffen des sündigen Gladiators"] = {
395620,
},
["Arsenal: Ardenwaldwaffen des sündigen Gladiators"] = {
395621,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["Verschiedene Arkanokristalle"] = {
395705,
},
["Bogenlichtkanone"] = {
395724,
},
["Anim Replacement Set"] = {
395731,
395733,
395748,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Bogenlichtausrüstung"] = {
395770,
},
["Runenkern sondieren"] = {
395772,
},
["Thralls Ruhestein"] = {
395792,
},
["Verzerrtes Herz"] = {
396046,
},
["Siegesflagge des Verwüsters"] = {
396058,
},
["Selbstwärmende Rationen"] = {
396133,
},
["Urgeschärfte Waffe"] = {
396155,
396156,
396157,
},
["Gut gefälscht ist halb gewonnen"] = {
396172,
},
["Sande der temporalen Perfektion"] = {
396176,
},
["Jagdsturm"] = {
396219,
},
["Yennus Drachen"] = {
396236,
},
["Taschenfabrik"] = {
1216352,
},
["Lässiger als Ihr"] = {
396358,
},
["Schlüpfriger Lachs"] = {
396381,
},
["Lächerlicher Geschwindigkeitstrank"] = {
396457,
},
["Urzeitlicher Verbandsfetzen"] = {
396481,
},
["Sauerstoffarme Erfahrung"] = {
396509,
},
["Verlorener Münzbeutel"] = {
396543,
},
["Kriegsbanner des Zorns"] = {
396555,
},
["Teleport: Juwelenscheinküste"] = {
396591,
},
["Echos des Sturms"] = {
396597,
},
["Zappelnder Buntbarsch"] = {
396621,
},
["Tasche nützlicher Waren durchsuchen"] = {
396627,
},
["Offensive Eiferkapsel"] = {
396700,
},
["Fass anbieten"] = {
396703,
},
["Tüftelei entfernen"] = {
396767,
},
["Machtvolles Fläschchen der Erneuerung"] = {
396776,
},
["Plenartranspositionsantrieb"] = {
396781,
},
["Gefrorene Quelle"] = {
432775,
},
["Zerschmetternde Waffen der Schuppe"] = {
396896,
},
["Lebhafter Barsch"] = {
397012,
},
["Ausrichtende Materie"] = {
397035,
},
["Körperlicher Riss"] = {
397040,
},
["Ensemble: Rosenroter Zierrat des Wanderers"] = {
397368,
},
["Ensemble: Rosenrote Kluft des Vagabunden"] = {
397371,
},
["Schattenedelstein des Leerenheilers"] = {
397399,
},
["Knochenschlunds großer Zeh"] = {
397400,
},
["Wunderbarer Wellenschnauzer"] = {
397406,
},
["Ensemble: Orangener Zierrat des Wanderers"] = {
397413,
},
["Ensemble: Orangene Kluft des Vagabunden"] = {
397414,
},
["Säure sprühen"] = {
397455,
},
["Himmlisches Transokular"] = {
397719,
},
["Sturmgeladener Manipulator"] = {
397767,
},
["Übergroße Schwimmer"] = {
397827,
},
["Beeindruckende stahlgeschmiedete Essenz"] = {
397853,
},
["Außergewöhnliche stahlgeschmiedete Essenz"] = {
397855,
},
["Beeindruckende Echtstahlessenz"] = {
397856,
},
["Außergewöhnliche Echtstahlessenz"] = {
397857,
},
["Kuppelschmiers beeindruckendes Sperrzahnrad"] = {
397858,
},
["Kuppelschmiers außergewöhnliches Sperrzahnrad"] = {
397859,
},
["Beeindruckender Echteisenabzug"] = {
397860,
},
["Außergewöhnlicher Echteisenabzug"] = {
397861,
},
["Beeindruckende Lederpolitur"] = {
397862,
},
["Außergewöhnliche Lederpolitur"] = {
397863,
},
["Beeindruckende Hexenzwirnessenz"] = {
397864,
},
["Außergewöhnliche Hexenzwirnessenz"] = {
397865,
},
["Beeindruckender Waffenkristall"] = {
397866,
},
["Außergewöhnlicher Waffenkristall"] = {
397867,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Technoseher"] = {
398013,
417726,
},
["Winterpelzfurbolggestalt"] = {
398168,
},
["Driftling"] = {
398170,
},
["Summon Convo NPC [DNT]"] = {
398405,
},
["Verteidiger der Winterpelze"] = {
398250,
},
["Winterpelztotem"] = {
398292,
398322,
},
["Expeditionszelt der Drachenschuppenexpedition aufbauen"] = {
398334,
},
["Goldmünzen werfen"] = {
398341,
},
["Heilender Totemschlag"] = {
398393,
},
["Überkorrigiert"] = {
398404,
},
["+10 klassische Kürschnerei"] = {
398413,
},
["+10 Kürschnerei des Kataklysmus"] = {
398414,
},
["+10 Kürschnerei von Draenor"] = {
398416,
},
["+5 klassischer Bergbau"] = {
398424,
},
["+4 Bergbau von Pandaria"] = {
398426,
},
["+10 Sammeln von Nordend"] = {
398432,
},
["+10 Sammeln von Draenor"] = {
398434,
},
["+5 klassische Kräuterkunde"] = {
398436,
},
["Feuerwassersorbet"] = {
398438,
},
["Spielzeug werfen 01 T1"] = {
398485,
},
["Spielzeug werfen 01 T2"] = {
398489,
},
["Spielzeug werfen 01 T3"] = {
398490,
},
["Spielzeug werfen 02 T1"] = {
398491,
},
["Spielzeug werfen 02 T2"] = {
398492,
},
["Spielzeug werfen 02 T3"] = {
398493,
},
["Rusziona ist in der Nähe"] = {
398502,
},
["Defekte Weltuntergangsmaschine"] = {
398572,
},
["Weltuntergangsmaschine werfen"] = {
398573,
},
["Weltuntergangsmaschine tragen"] = {
398576,
},
["Echoortungsgerät"] = {
398593,
},
["Neues Spielzeug holen"] = {
398642,
},
["\"Angeln\""] = {
398703,
},
["Bogengerät"] = {
398714,
},
["+15 Angeln auf den Dracheninseln"] = {
398763,
},
["Zalethgos ist in der Nähe"] = {
398866,
},
["Fluss"] = {
398871,
},
["Dunkelmond-Würfel"] = {
398932,
},
["Anomale verderbende Flüssigkeit"] = {
398948,
},
["Anomale kühlende Flüssigkeit"] = {
398949,
},
["Anomale schmelzende Flüssigkeit"] = {
398950,
},
["Anomale mischende Flüssigkeit"] = {
398951,
},
["Anomale belüftende Flüssigkeit"] = {
398952,
},
["Zhusadormu ist in der Nähe"] = {
398967,
},
["Posidriss ist in der Nähe"] = {
398993,
},
["Belastrasza ist in der Nähe"] = {
398995,
},
["Verlorener Kompass"] = {
399041,
},
["Begleiterspielzeug - Gummifisch - Ball werfen"] = {
399046,
},
["Entgiftende Aufladung"] = {
399084,
},
["Throw Toy 03 T1"] = {
399232,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["Throw Toy 04 T1"] = {
399247,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["Heilersignal"] = {
399300,
},
["Schnecke einfangen"] = {
399344,
},
["Intensives Schnüffeln"] = {
399500,
},
["Fischfutter werfen"] = {
399695,
},
["Sturmverschmolzener Salamanther"] = {
399708,
},
["Tradition des Löwen"] = {
399729,
399730,
399731,
},
["Tradition Draenors"] = {
399732,
399734,
399735,
},
["Medaillon des blutroten Kämpfers"] = {
400026,
},
["Inbrunstinsigne des blutroten Kämpfers"] = {
400027,
},
["Emblem des blutroten Kämpfers"] = {
400028,
},
["Diplomatische Diskussion"] = {
400115,
},
["Drakonisches Unterdrückungspulver"] = {
400270,
},
["Kristallstimmgabel"] = {
400812,
},
["Beutel funkelnder Gewürze"] = {
400807,
},
["Leuchtendes Kristalllesezeichen"] = {
400809,
},
["Verstärktes makelloses Leder"] = {
400814,
},
["Arkane Bannrune"] = {
400811,
},
["Uralter zeremonieller Dreizack"] = {
400808,
},
["Gnomischer Sprachkasten"] = {
400810,
},
["Chronologisch neu verteilte Verpflegung"] = {
400379,
},
["Traditioneller Morqutdrachen"] = {
400815,
},
["Schriftrollensiegel brechen"] = {
400399,
400401,
400402,
400403,
},
["Geschmolzener Ofen"] = {
469813,
},
["Reinigender Trank"] = {
400537,
},
["Wärmequelle"] = {
400568,
},
["Schiftung erschaffen"] = {
400673,
421765,
},
["Gaunahs Allzweck-Verzierungspulver"] = {
400698,
463429,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["Waffen der Schuppe"] = {
400722,
},
["Raketenschredder 9001"] = {
400733,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Zeitreibung"] = {
400813,
},
["Silberne Taschenuhr"] = {
400913,
},
["Geliehener Trank der Unsichtbarkeit"] = {
400915,
},
["Chaosgreifkette der Zaqali"] = {
400955,
},
["Aufspießende Greifkette"] = {
400956,
},
["Robuste Schreckensplatte"] = {
400962,
},
["Schimmernde Mondbestie"] = {
400976,
},
["Höllenstahlpanzerung"] = {
400986,
},
["Ensemble: Staubteufelrüstung"] = {
401039,
},
["Ensemble: Zyklonschlachtrüstung"] = {
401041,
},
["Ensemble: Wolkenbruchornat"] = {
401042,
},
["Ensemble: Feuersturmrüstung"] = {
401044,
},
["Steinzersetzer"] = {
401093,
},
["Sturmüberladung"] = {
401100,
443772,
443834,
},
["Schleimer beschwören"] = {
401118,
},
["Rashoks geschmolzenes Herz"] = {
401183,
},
["Drachenfeuerbombenspender"] = {
408667,
408671,
},
["Windender Schutz"] = {
401238,
},
["Schutz des gesichtslosen Zornes"] = {
401239,
},
["Triefendes Gold"] = {
401246,
},
["Donnerndes Banner der Aspekte"] = {
401253,
},
["Elementiumtaschenamboss"] = {
401303,
},
["Blitzfeuerrevolver"] = {
401321,
},
["Experimentelles Drachenpack"] = {
401375,
},
["Gefäß des sengenden Schattens"] = {
401395,
},
["Kreischender Flug"] = {
401468,
},
["Phiole der Flammen"] = {
401470,
},
["Schneckenfängernetz"] = {
401485,
},
["Glitzernde chromatische Kugel"] = {
401513,
},
["Chromatische Resonanz"] = {
401515,
},
["Vollkommen sichere Rakete"] = {
401538,
},
["Schmuckstück der Hakkari wiederherstellen"] = {
401544,
},
["Schlüssel für den Gyroschrauber"] = {
401654,
},
["Kohlenpfanne des Wahnsinns"] = {
401672,
},
["Windgeformter Stein"] = {
401678,
},
["Glyphe 'Ausgewählte Gleve'"] = {
408277,
},
["Auserwählte Gleve"] = {
401758,
},
["Gewuchtete Waffe"] = {
401772,
},
["Glyphe 'Gewuchtete Waffe'"] = {
408273,
},
["Kopfplatte der Gurubashi"] = {
402118,
},
["Schnitzer der Gurubashi"] = {
402123,
},
["Piekser der Gurubashi"] = {
402125,
},
["Schleifer der Gurubashi"] = {
402126,
},
["Verhexer der Gurubashi"] = {
402128,
},
["Szepter der Verhexung"] = {
402129,
},
["Zermalmer der Gurubashi"] = {
402130,
},
["Heugabel des Mojowahnsinns"] = {
402131,
},
["Giftschnitter"] = {
402133,
},
["Blutbote"] = {
402134,
},
["Häscher des Blutfürsten"] = {
402135,
},
["Feurige Rache"] = {
402136,
},
["Kriegsklingen der Hakkari, wiedergeboren"] = {
402137,
},
["Schlitzer der Gurubashi"] = {
402138,
},
["Einfluss des Gedankensklaven"] = {
402139,
},
["Hoodoostab der Gurubashi"] = {
402140,
},
["Urteil der Gurubashi"] = {
402141,
},
["Zeremonienstab der Gurubashi"] = {
402142,
},
["Animistenfußlappen"] = {
402143,
},
["Animistenbeinschützer"] = {
402144,
},
["Handschuhe des Peinigers"] = {
402146,
},
["Dschungelfurorstulpen"] = {
402147,
},
["Dschungelfurorgamaschen"] = {
402148,
},
["Griff der Gurubashi"] = {
402150,
},
["Umarmung des Blutfürsten"] = {
402151,
},
["Tigerfellumhang der Gurubashi"] = {
402152,
},
["Kopfschmuck der Gurubashi"] = {
402155,
},
["Rituelle Beinwärmer"] = {
402156,
},
["Golderznugget"] = {
402218,
},
["Urne des Wissens"] = {
402238,
},
["An'shuul, der kosmische Wanderer"] = {
402574,
402583,
},
["Kordel mit Schrumpelköpfen"] = {
402615,
},
["Ensemble: Haruspex der Zandalari"] = {
402640,
},
["Sporengebundene Essenz"] = {
402642,
},
["Ensemble: Zandalariraubtier"] = {
402650,
},
["Ensemble: Zandalari-Illusionist"] = {
402651,
},
["Ensemble: Zandalarifreidenker"] = {
402652,
},
["Ensemble: Zandalariglaubenshüter"] = {
402653,
},
["Ensemble: Zandalariwildfang"] = {
402654,
},
["Ensemble: Zandalariweissager"] = {
402655,
},
["Ensemble: Zandalaribesessener"] = {
402656,
},
["Ensemble: Zandalarivollstrecker"] = {
402657,
},
["Ensemble: Blutverschmierte Stoffrüstung"] = {
402658,
},
["Ensemble: Blutdurchnässte Lederrüstung"] = {
402659,
},
["Ensemble: Blutbefleckte Kettenrüstung"] = {
402660,
},
["Ensemble: Blutgetränkte Plattenrüstung"] = {
402661,
},
["Schwelender Lavaschnaufer"] = {
402666,
},
["Vulkanisches Sodbrennen"] = {
402685,
},
["Feuriger Gezeitenstein"] = {
402813,
},
["Kristallfokus"] = {
403011,
},
["Teuflisch gefüllte Eier"] = {
403018,
},
["Vergoldeter Mechafrosch"] = {
403072,
},
["Klanbanner"] = {
403127,
},
["Juwelenbesetztes Amulett des Obsidiankämpfers"] = {
403131,
},
["Juwelenbesetztes Signet des Obsidiankämpfers"] = {
403132,
},
["Widerstandsfähige Maske des Obsidiankämpfers"] = {
403133,
},
["Widerstandsfähiger Brustharnisch des Obsidiankämpfers"] = {
403134,
},
["Widerstandsfähige Beinkleider des Obsidiankämpfers"] = {
403135,
},
["Widerstandsfähige Schulterpolster des Obsidiankämpfers"] = {
403136,
},
["Widerstandsfähige Handschuhe des Obsidiankämpfers"] = {
403137,
},
["Widerstandsfähige Stiefel des Obsidiankämpfers"] = {
403138,
},
["Widerstandsfähige Gelenkbänder des Obsidiankämpfers"] = {
403139,
},
["Widerstandsfähiger Gürtel des Obsidiankämpfers"] = {
403140,
},
["Adamantgugel des Obsidiankämpfers"] = {
403141,
},
["Adamantkettenpanzer des Obsidiankämpfers"] = {
403142,
},
["Adamantgamaschen des Obsidiankämpfers"] = {
403143,
},
["Adamantschulterklappen des Obsidiankämpfers"] = {
403144,
},
["Adamantstulpen des Obsidiankämpfers"] = {
403145,
},
["Adamanttreter des Obsidiankämpfers"] = {
403146,
},
["Adamantmanschetten des Obsidiankämpfers"] = {
403147,
},
["Adamantgürtung des Obsidiankämpfers"] = {
403148,
},
["Wildstoffumhang des Obsidiankämpfers"] = {
403149,
},
["Wildstofftunika des Obsidiankämpfers"] = {
403150,
},
["Wildstofftreter des Obsidiankämpfers"] = {
403151,
},
["Wildstoffhandschuhe des Obsidiankämpfers"] = {
403152,
},
["Wildstoffkapuze des Obsidiankämpfers"] = {
403153,
},
["Wildstoffgamaschen des Obsidiankämpfers"] = {
403154,
},
["Wildstoffschulterpolster des Obsidiankämpfers"] = {
403155,
},
["Wildstoffschärpe des Obsidiankämpfers"] = {
403156,
},
["Wildstoffbänder des Obsidiankämpfers"] = {
403157,
},
["Drakoniumarmschützer des Obsidiankämpfers"] = {
403158,
},
["Drakoniumbrustplatte des Obsidiankämpfers"] = {
403159,
},
["Drakoniumstulpen des Obsidiankämpfers"] = {
403160,
},
["Drakoniumbeinschützer des Obsidiankämpfers"] = {
403161,
},
["Drakoniumhelm des Obsidiankämpfers"] = {
403162,
},
["Drakoniumschulterstücke des Obsidiankämpfers"] = {
403163,
},
["Drakoniumsabatons des Obsidiankämpfers"] = {
403164,
},
["Drakoniumtaillenschutz des Obsidiankämpfers"] = {
403165,
},
["Medaillon des Obsidiankämpfers"] = {
403166,
},
["Inbrunstinsigne des Obsidiankämpfers"] = {
403167,
},
["Emblem des Obsidiankämpfers"] = {
403168,
},
["Unberechenbarer selbstfahrender Werkzeugkasten"] = {
403243,
},
["Summon Monster [DNT]"] = {
403294,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Neltharions Chaosruf"] = {
403366,
},
["Neltharions Vorherrschaftsruf"] = {
403368,
},
["Neltharions Leidensruf"] = {
403385,
},
["Schriftrollensammlung"] = {
403400,
},
["Urzeitliche Pulverisierung"] = {
403464,
},
["Erkenntnis von Nasz'uro"] = {
405061,
},
["Instabiles Elementium"] = {
403483,
},
["Hraxians unbeugsamer Wille"] = {
403491,
},
["Prismalochkarte"] = {
403541,
},
["Flamme der Ältesten"] = {
403545,
408821,
},
["Glyphen nehmen"] = {
403610,
},
["Drakonischen Phiolenkessel bereitstellen"] = {
403613,
406000,
406001,
},
["Aufziehazshara beschwören"] = {
403635,
},
["Schattenmagie des Seelenschluckers"] = {
403620,
},
["Geistermagie des Seelenschluckers"] = {
403637,
},
["Wildheitsmagie des Seelenschluckers"] = {
403638,
},
["Die Scharlachrote Königin"] = {
403711,
},
["Die Herrin der Träume"] = {
403733,
},
["Der Zeitlose"] = {
403770,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Schwarzkrallennapalm"] = {
403906,
},
["Rubinwelpenleckerli"] = {
404012,
},
["Schwarzfelliger Bakar"] = {
404018,
},
["Tausendbisspiranhakragen"] = {
404089,
},
["Oschihäppchen"] = {
404090,
},
["Skroglebertran"] = {
404091,
},
["Norukks \"Allzweck\"-Fischpulver"] = {
404092,
},
["Fermentierte Makrelenpaste"] = {
404093,
},
["Tiefenkalmarentinte"] = {
404094,
},
["Inselkrabbendörrfleisch"] = {
404095,
},
["Barschauge"] = {
404096,
},
["7-Gewürze-Brüffelch"] = {
404097,
},
["Drachenflammenriesenwildschaf"] = {
404098,
},
["Dreifach gegrillte Mammutrippchen"] = {
404099,
},
["\"Vulkan\"-Ente"] = {
404100,
},
["Grünbeere"] = {
404101,
},
["Frische Drachenfrucht"] = {
404102,
},
["Saftige Strauchfrucht"] = {
404103,
},
["Getrocknetes Kaltbisspfeilblatt"] = {
404104,
},
["Exquisite Ohn'ahra-Kartoffel"] = {
404105,
},
["Blätterteig"] = {
404106,
},
["Dunkles Thaldraszuskakaopulver"] = {
404107,
},
["Vierkäsemischung"] = {
404108,
},
["Verpflegung: Skorpid Surprise"] = {
404109,
},
["Verpflegung: Muschelsuppe à la Lorenhall"] = {
404110,
},
["Verpflegung: Westfalleintopf"] = {
404111,
},
["Verpflegung: Drachenodemchili"] = {
404112,
},
["Basiswaffe"] = {
404459,
},
["Urzeitliche Steine"] = {
404518,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Schneeball rollen"] = {
1239176,
},
["Fragwürdiges Dörrfleisch"] = {
404578,
},
["Verhandeln"] = {
404583,
},
["Rezeptfetzen kombinieren"] = {
404592,
407373,
},
["Folie erbeuten, draußen"] = {
404641,
},
["Elementarenergie entziehen"] = {
404696,
},
["Silberfolie entrollen"] = {
404670,
},
["Schleim kombinieren"] = {
404680,
},
["Destroy [DNT]"] = {
1213650,
1235837,
1235838,
1235839,
},
["Stinkender heller Trank"] = {
404840,
405832,
},
["Speer hineinrammen"] = {
404841,
},
["Sporenhirte"] = {
404859,
},
["Verdunkelter Elementarkern"] = {
405064,
},
["Summender Kugelkern"] = {
405066,
},
["Umhüllung der Schattenflamme"] = {
405076,
},
["Taschenelementarkern"] = {
405165,
},
["Plüschbär"] = {
405203,
},
["Quadrathalter"] = {
405205,
},
["Sporadische Anpassungsfähigkeit"] = {
405226,
},
["Urzeitlichen Stein verstärken"] = {
405335,
},
["Azuregos' Stab"] = {
405346,
},
["Smaragdgrüne Infusion"] = {
405351,
},
["Gewänder des schwarzen Drachenschwarms"] = {
405356,
},
["Blutrote Infusion"] = {
405420,
},
["Elemente entziehen"] = {
405424,
},
["Temporalinfusion"] = {
405444,
},
["Prismatische Infusion"] = {
405449,
},
["Steininfusion"] = {
405454,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Herdtotem von Morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Paladinklassenset 10.1, Vergeltung, 2 Teile"] = {
405549,
},
["Paladinklassenset 10.1, Vergeltung, 4 Teile"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Kriegerklassenset 10.1, Waffen, 2 Teile"] = {
405577,
},
["Kriegerklassenset 10.1, Waffen, 4 Teile"] = {
405578,
},
["Kriegerklassenset 10.1, Furor, 2 Teile"] = {
405579,
},
["Kriegerklassenset 10.1, Furor, 4 Teile"] = {
405580,
},
["Kriegerklassenset 10.1, Schutz, 2 Teile"] = {
405581,
},
["Kriegerklassenset 10.1, Schutz, 4 Teile"] = {
405582,
},
["Ei-nmaliges Drachenreiten"] = {
405634,
},
["Reliquiar-Schriftrolle der Wahrnehmung"] = {
405637,
},
["Essenz der Wahrsagung"] = {
405638,
},
["Azur-Aufzeichnungskristall"] = {
405639,
},
["Illusorische Verzierung: Sporen"] = {
405650,
},
["Create Test Ring Test"] = {
405667,
},
["Versteinerungsumkehrung"] = {
405737,
},
["Zauberhaftes Ei"] = {
405747,
},
["Schlüpfendes Ei"] = {
405750,
},
["Altert schnell"] = {
405783,
},
["Erwachendes Mammut"] = {
405795,
},
["Baton des Sporenhüters"] = {
405803,
},
["Transmutieren: Dracothyst"] = {
405847,
},
["Erste Folie erhalten"] = {
405852,
},
["Kessel der entzogenen Fäulnis"] = {
405879,
405892,
},
["Trainingsmatrix der Titanen V"] = {
405937,
},
["Brodelnder Sturzflug"] = {
405940,
},
["Pfotengemachte Winterpelzreagenzientasche"] = {
405974,
},
["Obsidiankampfhorn"] = {
406077,
},
["[DNT] Consume Buff"] = {
406099,
},
["Drakonischer Phiolenkessel"] = {
406106,
},
["Schattenflammenwappen des verzauberten Welpen"] = {
406108,
},
["Flackerndes Aufwertungsset"] = {
406214,
},
["Adaptive Steinschuppen"] = {
406219,
406928,
},
["Arfus"] = {
406225,
},
["Ewig verfallende Sporen"] = {
406244,
},
["Aufgewühlte Schattenflamme"] = {
406254,
},
["Schulterschützer der Sporenkolonie"] = {
406266,
},
["Adaptive Dracothystarmschützer"] = {
406267,
},
["Schattenflammengehärteter Rüstungsflicken"] = {
406275,
},
["Flackerndes Aufwertungsset anwenden"] = {
406295,
406298,
406299,
},
["Funken der Schattenflamme herstellen"] = {
406381,
},
["Öffentlicher Belohnungszähler"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Schattenflammenwappen des verzauberten Wyrms"] = {
406413,
},
["Schattenflammenwappen des verzauberten Aspekts"] = {
406418,
},
["Säckchen mit Heilsporen"] = {
406448,
406823,
},
["Freundschaftsbeweihräucherung"] = {
406459,
},
["Räuchergefäß der Freundschaft"] = {
406477,
},
["Prahltafeln der Djaradin"] = {
406610,
},
["Infernopanzerdon"] = {
406637,
},
["Schriftrolle der Teleportation: Gewölbe von Zskera"] = {
406714,
},
["Schwebender Schwefeltropfen"] = {
406743,
},
["Stockentenmörser"] = {
406870,
408230,
},
["Polaritätsbombe"] = {
406905,
407005,
},
["Polaritätsbombe mit Zielhilfe"] = {
407019,
},
["Stein im Stein"] = {
407063,
407066,
},
["Karitativer Cheddar"] = {
407089,
407100,
},
["Ensemble: Ornat des wellengeborenen Diplomaten"] = {
407401,
},
["Bergbauwerkzeug der Titanen"] = {
407410,
},
["Titanenkontrollkarte"] = {
407418,
},
["Felsbruch"] = {
407422,
},
["Instabiler Glutsplitter"] = {
407431,
},
["Feuerdämpfung"] = {
407434,
},
["Bindende Ringe"] = {
407440,
},
["Gehärteter Glutsplitter"] = {
407446,
},
["Roland"] = {
407492,
},
["Hitzegebundene Entfesselung"] = {
407512,
},
["Fokus des Feuerrufers"] = {
407523,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["Erics Kamera"] = {
407886,
},
["Drogbarfelsen"] = {
407895,
},
["Drogbarsteine"] = {
407903,
},
["Macht der Drogbar"] = {
407939,
},
["Blaise"] = {
407918,
},
["Ambre"] = {
407921,
},
["Azurflunkerchen"] = {
407926,
},
["Smaragdflunkerchen"] = {
407930,
},
["Annuna"] = {
407932,
},
["Purpurflunkerchen"] = {
407933,
},
["Bronzeflunkerchen"] = {
407935,
},
["Salat"] = {
407946,
},
["Schattenflammenraketen"] = {
407949,
454750,
},
["Byrn"] = {
407955,
},
["Jadeflatterkäfer"] = {
408023,
},
["Lord Stantley"] = {
408027,
},
["Wilder Hummerstrok"] = {
408032,
},
["Cheddar"] = {
408036,
},
["Verschlingerhummerstrok"] = {
408039,
},
["Abyssischer Lauerer"] = {
408048,
},
["Tüftelei: Schattenflammenraketen"] = {
408052,
},
["[DNT] Update Interactions"] = {
408061,
429044,
},
["Schnappkieferlauerer"] = {
408062,
},
["Bester-Brul-Faust"] = {
408067,
408231,
},
["Paulie"] = {
408081,
},
["Rango"] = {
408088,
},
["Miloh"] = {
408100,
},
["Rusty"] = {
408106,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Jerrie"] = {
408130,
},
["Diamantpanzer"] = {
408150,
},
["Schüchti"] = {
408153,
},
["Hütchenspiel"] = {
408158,
},
["Tricksi"] = {
408161,
},
["Rosenpanzer"] = {
408163,
},
["Brulee"] = {
408165,
},
["Schlängelnder Kriecherdrache: Blaue und silberne Rüstung"] = {
408218,
},
["Schlängelnder Kriecherdrache: Gelbe und silberne Rüstung"] = {
408220,
},
["Schlängelnder Kriecherdrache: Weißes Haar"] = {
408221,
},
["Schlängelnder Kriecherdrache: Gekrümmtes Kinnhorn"] = {
408222,
},
["Schlängelnder Kriecherdrache: Kleiner gerippter Hals"] = {
408223,
},
["Weyrnstein verschenken"] = {
410504,
},
["Weyrnstein aktivieren"] = {
408234,
},
["Rillenschieferschwinge"] = {
408251,
},
["Rußgeschwärzte Schieferschwinge"] = {
408252,
},
["Gefräßige Schieferschwinge"] = {
408253,
},
["Schieferschwingenverschlinger"] = {
408254,
},
["Salverun"] = {
408257,
},
["Skaarn"] = {
408264,
},
["Jadefelsviper"] = {
408265,
},
["Zischende Rune"] = {
408271,
409654,
409659,
409660,
},
["Vantusrune: Aberrus, Schmelztiegel der Schatten"] = {
408272,
409611,
410290,
410291,
},
["Vertrag: Niffen von Loamm"] = {
408278,
409664,
409665,
409666,
},
["Überschattete Legierung"] = {
408282,
},
["Überschatteter flammender Vernichter"] = {
408283,
408711,
},
["Überschattete Gürtelschnalle"] = {
408288,
},
["Hitzebeständiger Rettungsring"] = {
408299,
},
["Reservefallschirm"] = {
408304,
409838,
},
["Aquapo"] = {
408308,
},
["Herzsuchermotte"] = {
408311,
},
["Größter Schleimer der Stadt"] = {
408313,
},
["Tiefenmotte"] = {
408314,
},
["Tränenmotte"] = {
408317,
},
["Wallender Sporenmantel"] = {
408318,
410230,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Überschatteter Einschlagsrundschild"] = {
408326,
408392,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Kromos"] = {
408332,
},
["Statuette der Vorhergesehenen Kraft"] = {
408397,
},
["Figur der aufziehenden Stürme"] = {
408398,
},
["Niffengreifer"] = {
408467,
},
["Rettungsring"] = {
409286,
},
["Dracothystsplitter kombinieren"] = {
408595,
},
["Tiefenlichtglobus"] = {
408607,
},
["Unbeständiger Kristallsplitter"] = {
408609,
},
["Robuste Tiefenschinderhornschuppe"] = {
408612,
},
["Frakturierter Kristallrückenfederkiel"] = {
408625,
},
["Feurige Schieferschwinge"] = {
408627,
},
["Drachengeschmiedeter Magmaglücksbringer"] = {
408631,
},
["Keimende Zwielichtglut"] = {
408641,
408644,
},
["Kobaltschieferschwinge"] = {
408647,
},
["Erwärmende Schieferschwinge"] = {
408648,
},
["Schattenflammenschieferschwinge"] = {
408649,
},
["Katalogisierte Schieferschwinge"] = {
408651,
},
["Schwelendes Heulen"] = {
408652,
},
["Felsbrockenschlepper"] = {
408653,
},
["Sandige Schieferschwinge"] = {
408654,
},
["Happenschnüffler"] = {
408655,
},
["Ashkandur, Untergang der Bruderschaft"] = {
408790,
},
["Alter Magmaköder"] = {
408913,
},
["Magmaköder"] = {
408915,
},
["Roggy"] = {
408949,
},
["Kriecherdrache des Obsidiangladiators"] = {
408977,
},
["Boshafte Kriegsschnecke"] = {
409032,
409034,
},
["Kostbarkeit der Niffen von Loamm"] = {
409074,
},
["Andenken an neugeknüpfte Bande"] = {
409092,
},
["Kompass des Forschers ehrenhalber"] = {
409125,
},
["Niffenbuddelfäustlinge"] = {
409147,
},
["Uralte Erinnerungen gewähren"] = {
409218,
},
["Magmaklauenköder"] = {
409265,
409269,
},
["Ausrottungsschlag"] = {
419278,
419282,
},
["Tiefenschinderköder"] = {
409308,
409309,
},
["Stoffbrille des Obsidiankämpfers"] = {
409351,
},
["Lederbrille des Obsidiankämpfers"] = {
409353,
},
["Kettenbrille des Obsidiankämpfers"] = {
409355,
},
["Plattenbrille des Obsidiankämpfers"] = {
409356,
},
["Der stille Stern"] = {
409434,
},
["Befallene Seele"] = {
1306913,
},
["Convo [DNT]"] = {
409484,
409485,
},
["Insigne der Niffen von Loamm"] = {
409490,
409643,
411580,
425591,
},
["Ensemble: Verzierte Laborkleidung der Schwarzdrachen"] = {
409603,
},
["Medizinisches Verbandsset"] = {
409839,
409923,
},
["Lodernde Schattenflammenglut"] = {
409891,
},
["Dinns Trommel"] = {
410127,
},
["Forscherschubkarre"] = {
410132,
},
["Verlorene Drachenschuppe"] = {
410137,
410148,
},
["Geschmolzenes Ritual"] = {
410172,
},
["Qualvolle Erfrischung"] = {
410267,
},
["Klickende Schere"] = {
410288,
},
["Klebriger Glitzerschuppenklumpen"] = {
410322,
},
["Mumm"] = {
410530,
},
["Geschmolzenes Lavabündel"] = {
410610,
},
["Beben der Erde"] = {
410792,
},
["Leuchtende klickende Schere"] = {
410931,
},
["Madame Schattens Seelenstein"] = {
412234,
},
["Weisheit von Senegos anrufen"] = {
410944,
},
["Schlüsselsteinaffix hinzufügen: Umschlingend"] = {
411013,
},
["Schlüsselsteinaffix hinzufügen: Unkörperlich"] = {
411015,
},
["Neues Tonikum Niffen-Schnüffel-Ex"] = {
411060,
},
["Posti"] = {
411110,
},
["Gerät untersuchen"] = {
411137,
},
["Ensemble: Azurblauer Erneuerungsaufputz"] = {
411139,
},
["Privates Gespräch [DNT]"] = {
411154,
},
["Schnüffelsalze"] = {
411211,
},
["Mönchsklassenset 10.1, Windläufer, 4 Teile"] = {
411375,
},
["Ysergel"] = {
411448,
},
["Elemente entschärfen"] = {
411472,
},
["Kiesel wegwerfen"] = {
411474,
},
["Myrrit die Karte geben"] = {
411553,
414403,
},
["Teufelskristallskorpion"] = {
411565,
},
["Symbol der Freundschaft"] = {
411602,
},
["Vulkanischer Bildhauer"] = {
411634,
},
["Alptraumbanner"] = {
411653,
},
["Entwürfe bergen"] = {
411656,
411662,
411663,
411665,
},
["Baa'lial"] = {
411791,
},
["Salverun formen"] = {
411706,
},
["Ensemble: Kapuze und Umhang der Feindschaft"] = {
411727,
},
["Fragmente kombinieren"] = {
411729,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Flammender Ring der Protzigkeit"] = {
411794,
},
["Partikel von Nasz'uro"] = {
411800,
},
["Fyrakks Raserei"] = {
411812,
},
["Überschattete Gürtelschnalle anbringen"] = {
411897,
411898,
411899,
},
["Obsidianstandarte"] = {
412015,
},
["Grottendrache der Netherschwingen"] = {
412088,
},
["Schlüsselsteinaffix hinzufügen: Abschirmend"] = {
412150,
},
["Ermächtigtes Temporalgespinst"] = {
412350,
},
["Standarte der Obsidianlegende"] = {
412530,
},
["Pfad der Naaru"] = {
412555,
},
["Astraler Transmogrifizierer"] = {
412643,
},
["Fünf Schattenflammenwappen des Welpen"] = {
412767,
},
["Zehn Schattenflammenwappen des Welpen"] = {
412773,
},
["Fünfzehn Schattenflammenwappen des Welpen"] = {
412776,
},
["Zehn Schattenflammenwappen des Drachen"] = {
412779,
},
["Fünf Schattenflammenwappen des Drachen"] = {
412780,
},
["Fünfzehn Schattenflammenwappen des Drachen"] = {
412786,
},
["Zauber der Intelligenz"] = {
412909,
1239890,
},
["Standarte der blutroten Legende"] = {
412912,
},
["Ensemble: Sonnige Kluft des Vagabunden"] = {
412949,
},
["Ensemble: Aquatische Kluft des Vagabunden"] = {
412950,
},
["Ensemble: Pflaumenfarbene Kluft des Vagabunden"] = {
412951,
},
["Ensemble: Verblasste Kluft des Vagabunden"] = {
412952,
},
["Ensemble: Ziegelfarbene Kluft des Vagabunden"] = {
412953,
},
["Ensemble: Tarnkluft des Vagabunden"] = {
412954,
},
["Ensemble: Tiefe Kluft des Vagabunden"] = {
412955,
},
["Ensemble: Wolkenkluft des Vagabunden"] = {
412956,
},
["Ensemble: Grasgrüne Kluft des Vagabunden"] = {
412957,
},
["Ensemble: Lebhafte Kluft des Vagabunden"] = {
412958,
},
["Ensemble: Sepiakluft des Vagabunden"] = {
412960,
},
["Ensemble: Sonniger Zierrat des Wanderers"] = {
412966,
},
["Ensemble: Aquatischer Zierrat des Wanderers"] = {
412967,
},
["Ensemble: Pflaumenfarbener Zierrat des Wanderers"] = {
412968,
},
["Ensemble: Verblasster Zierrat des Wanderers"] = {
412969,
},
["Ensemble: Ziegelfarbener Zierrat des Wanderers"] = {
412970,
},
["Ensemble: Tarnzierrat des Wanderers"] = {
412971,
},
["Ensemble: Tiefer Zierrat des Wanderers"] = {
412973,
},
["Ensemble: Wolkenzierrat des Wanderers"] = {
412974,
},
["Ensemble: Grasgrüner Zierrat des Wanderers"] = {
412975,
},
["Ensemble: Lebhafter Zierrat des Wanderers"] = {
412976,
},
["Ensemble: Sepiazierrat des Wanderers"] = {
412977,
},
["Kleiderpuppenzauber"] = {
413025,
},
["Flamme vereinen"] = {
413033,
},
["Pfeife der Schildwache"] = {
413061,
},
["Spektrale Essenz ermächtigen"] = {
413086,
},
["Zeitfalle!"] = {
413111,
},
["Anstecknadel der Argentumdämmerung reparieren"] = {
413253,
},
["Schutz von Naxxramas zerstören"] = {
413328,
},
["[DNT] Say to Player"] = {
413359,
},
["Glyphe 'Shath'Yar'"] = {
416125,
416137,
},
["Herz des Sturms"] = {
413419,
},
["Gletscherhut"] = {
413490,
},
["Gletscherschulterklappen"] = {
413491,
},
["Gletscherleine"] = {
413492,
},
["Gletschergamaschen"] = {
413494,
},
["Gletscherschuhwerk"] = {
413495,
},
["Polarhelm"] = {
413496,
},
["Polarschiftung"] = {
413497,
},
["Polargürtel"] = {
413498,
},
["Polargamaschen"] = {
413499,
},
["Polarfußwärmer"] = {
413500,
},
["Eisschuppenkrone"] = {
413501,
},
["Eisschuppenschulterpolster"] = {
413502,
},
["Eisschuppenhüfttuch"] = {
413503,
},
["Eisschuppengamaschen"] = {
413504,
},
["Eisschuppenstampfer"] = {
413505,
},
["Eisfluchkappe"] = {
413506,
},
["Eisfluchmantel"] = {
413507,
},
["Eisfluchtaillenschutz"] = {
413508,
},
["Eisfluchgamaschen"] = {
413509,
},
["Eisfluchstampfer"] = {
413510,
},
["Kriegsschwert von Darrowehr"] = {
413511,
},
["Darrolangdolch"] = {
413512,
},
["Schutz von Darroheim"] = {
413513,
},
["Mirahs Schlaflied"] = {
413514,
},
["Veränderlicher Splitter"] = {
413515,
},
["Helm der verbleibenden Macht"] = {
413516,
},
["Kopfschmuck des Himmelszorns"] = {
413517,
},
["Kraft von Menethil"] = {
413518,
},
["Seelenseher"] = {
413519,
},
["Mitternachtsritzer"] = {
413520,
},
["Weberzahn"] = {
413521,
},
["Witwenweh"] = {
413522,
},
["Klinge des Schemens"] = {
413523,
},
["Edikt des erlösten Kreuzzüglers"] = {
413524,
},
["Greifhaken herstellen"] = {
413666,
},
["Greifhaken aufbewahren"] = {
413668,
},
["Parakausales Fragment des Seschenal"] = {
413711,
418896,
},
["Ausrüstung verteilen"] = {
413724,
},
["Nerubischer Willensbrecher"] = {
413738,
},
["Klinge der unheiligen Kraft"] = {
413739,
},
["Knochenspalteraxt"] = {
413740,
},
["Der Seuchenspucker"] = {
413741,
},
["Armschienen der Rache"] = {
413742,
},
["Edelstein der Neruber"] = {
413743,
},
["Der letzte Traum"] = {
413744,
},
["Gepanzerter Konstruktbrustkorb"] = {
413745,
},
["Klinge des gefallenen Engels"] = {
413746,
},
["Bindungen der gejagten Seele"] = {
413747,
},
["Ummanteltes kaltes Herz"] = {
413748,
},
["Das Gesicht der Verdammnis"] = {
413749,
},
["Eisiger Blick des Frostwyrms"] = {
413751,
},
["Kaltes Starren des Frostwyrms"] = {
413752,
},
["Vorbote des Niedergangs"] = {
413753,
},
["Nekrotische Robe"] = {
413754,
},
["Stulpen des Unerbittlichen"] = {
413755,
},
["Verrückungsstiefel"] = {
413756,
},
["Todesspiel"] = {
413757,
},
["Gürtel des Mentors"] = {
413758,
},
["Servoersatzarm"] = {
413759,
},
["Luciens verlorene Sohlen"] = {
413761,
},
["Tuch der verbotenen Magie"] = {
413788,
},
["Verseuchtes Korn"] = {
413824,
},
["Scharlachroter Pterrordax"] = {
413825,
},
["Hafengreif"] = {
413827,
},
["Uralte Schriftrolle enthüllen"] = {
413869,
413906,
},
["Helm identifizieren"] = {
413876,
},
["Schulterstücke identifizieren"] = {
413877,
},
["Brustrüstung identifizieren"] = {
413878,
},
["Armschienen identifizieren"] = {
413879,
},
["Stulpen identifizieren"] = {
413880,
},
["Gürtel identifizieren"] = {
413881,
},
["Gamaschen identifizieren"] = {
413882,
},
["Stiefel identifizieren"] = {
413883,
},
["Eigenartiger Gletschermantel"] = {
413903,
},
["Zeitverlorene Essenz extrahieren"] = {
413920,
},
["Tapferkeit"] = {
413922,
},
["Mit verfluchtem Stoff entweihen"] = {
414097,
},
["Mit ermattetem Leder entweihen"] = {
414098,
},
["Mit verseuchten Schuppen entweihen"] = {
414099,
},
["Mit Untodesmetall entweihen"] = {
414100,
},
["Aufgerüstete Denkkappe"] = {
414103,
},
["Helm läutern"] = {
414105,
},
["Schulterstücke läutern"] = {
414106,
},
["Brustharnisch läutern"] = {
414107,
},
["Armschienen läutern"] = {
414108,
},
["Stulpen läutern"] = {
414109,
},
["Gürtel läutern"] = {
414110,
},
["Gamaschen läutern"] = {
414111,
},
["Stiefel läutern"] = {
414112,
},
["Finsterwurzelgreifer"] = {
414250,
},
["Weißer Kriegswolf"] = {
414316,
},
["Hungriger schwarzer Greif"] = {
414323,
},
["Goldzehenalbatros"] = {
414324,
418938,
},
["Teufelssturmdrache"] = {
414326,
418941,
},
["Schwefelhund"] = {
414327,
},
["Perfektionierter Koloss"] = {
414328,
418890,
},
["Geißelgebundener Bezwinger"] = {
414334,
},
["Götze von Ohn'ahra"] = {
414338,
},
["Rusziona"] = {
414377,
},
["Nachhallender Sturm-Flugstein"] = {
414380,
},
["Belastrasza"] = {
414428,
},
["Knallblau"] = {
414533,
},
["Mellys Metronograf"] = {
414551,
},
["Verfluchter Stoff"] = {
414564,
},
["Ermattetes Leder"] = {
414565,
},
["Verseuchte Schuppen"] = {
414566,
},
["Untodesmetall"] = {
414567,
},
["Todestreter"] = {
414590,
},
["Parakausales Fragment von Sulfuras"] = {
414856,
418894,
},
["Parakausales Fragment von Val'anyr"] = {
414872,
418892,
},
["Parakausales Fragment des Schicksalshammers"] = {
414928,
418898,
},
["Prinzessin Vorquistrasza"] = {
414934,
},
["Kriegsschläge"] = {
414936,
},
["Illusorische Verzierung: Träume"] = {
414946,
},
["Zhusadormu"] = {
414962,
},
["Parakausales Fragment von Azzinoth"] = {
414968,
418899,
},
["Zalethgos"] = {
414973,
},
["Traumwappen des verzauberten Welpen"] = {
414985,
},
["Königlicher Schwärmer"] = {
414986,
},
["Traumwappen des verzauberten Wyrms"] = {
414988,
},
["Traumwappen des verzauberten Aspekts"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Parakausales Fragment von Frostgram"] = {
415006,
418897,
},
["Inkarnation des Todes"] = {
415130,
},
["Gilded Sunglasses Periodic"] = {
415163,
},
["Mellys Metronograf ++"] = {
415175,
},
["Ritual des Beschwörens"] = {
415213,
},
["Parakausales Fragment von Donnerflosse, Feuchtklinge des Gezeitensuchers"] = {
415284,
418893,
},
["Gewänder des Rissheilers"] = {
415497,
},
["Heiltrank des Traumwandlers"] = {
415569,
415628,
},
["Eingeschlossenes Schicksal"] = {
421662,
},
["Großes eingeschlossenes Schicksal"] = {
415613,
},
["Wie es vorhergesehen war"] = {
415646,
},
["Trank der schwindenden Träume"] = {
423414,
},
["Prunkrüstung von Valhalas"] = {
415811,
},
["Halsberge der Disziplin"] = {
415814,
},
["Kleidung des Lebensspenders"] = {
415823,
},
["Schicke Gewänder"] = {
415824,
},
["Geschenk des weißen Kriegswolfs"] = {
415887,
},
["Schlummernder Friedensblumentee"] = {
416001,
},
["Träumende Hingabe"] = {
416047,
},
["Geschenk des hungrigen schwarzen Greifen"] = {
416104,
},
["Portable Partyplatte"] = {
416145,
416149,
},
["Lord Schattenfluchs Seelenstein"] = {
416229,
},
["Grimoire des Höllenfeuerteufelswichtels"] = {
416330,
},
["Grimoire des leerenberührten Teufelswichtels"] = {
416336,
},
["Grimoire des Trickserteufelswichtels"] = {
416339,
},
["Grimoire des dämonischen Wichtels"] = {
416344,
},
["Grimoire des Dunkelfeuerwichtels"] = {
416352,
},
["Grimoire des Teufelsfrostwichtels"] = {
416360,
},
["Grimoire des Schreckensfeuerwichtels"] = {
416364,
},
["Grimoire des nethergebundenen Wichtels"] = {
416366,
},
["Grimoire des Teufelslohenwichtels"] = {
416368,
},
["Qualmendes Traumherz"] = {
416560,
},
["Äschernes Traumherz"] = {
416561,
},
["Loderndes Traumherz"] = {
416562,
},
["Gequältes Traumherz"] = {
416563,
},
["Tiefgrünes Traumherz"] = {
416565,
},
["Beherzte Kurzklinge"] = {
416682,
},
["Tapfere Kurzklinge"] = {
416683,
},
["Magierbann-Nexus"] = {
416684,
},
["Smokeys Feuerschleuder"] = {
416685,
},
["Sturmbetrachter"] = {
416686,
},
["Hochheiliger Wächter"] = {
416687,
},
["Giftschlitzer"] = {
416688,
},
["Schädelsteinknüttel"] = {
416689,
},
["Wandererwegweiser"] = {
416690,
},
["Runderneuerter Läuterer"] = {
416691,
},
["Geweihter Lederhut"] = {
416692,
},
["Erntefackel aufstellen"] = {
416791,
},
["Traumeinstimmung"] = {
416877,
426871,
426931,
426932,
426933,
},
["Fyr'alath, der Traumreißer"] = {
417000,
420248,
},
["Prophetische Steinschuppe"] = {
417050,
417356,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
