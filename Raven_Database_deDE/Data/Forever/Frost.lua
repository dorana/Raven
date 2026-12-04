local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Blizzard"] = {
1271375,
8364,
8427,
10185,
10186,
10187,
15783,
19099,
20680,
21096,
21367,
25019,
26607,
27618,
30093,
1213279,
1220862,
1279949,
1279976,
1279977,
1279978,
1279979,
1279980,
1271394,
1291167,
1291168,
},
["Healing Touch (TEST)"] = {
49,
},
["Eisketten"] = {
22744,
22745,
},
["Frostblitz"] = {
1283410,
8406,
8407,
8408,
9672,
10179,
10180,
10181,
11538,
12675,
13322,
15043,
15497,
15530,
16249,
16799,
17503,
20297,
20792,
20806,
20819,
20822,
21369,
23102,
23412,
24942,
28478,
28479,
29163,
350025,
406680,
420526,
1213276,
1220854,
1244970,
1248148,
1303226,
1283420,
1300715,
1310353,
},
["Kältekegel"] = {
120,
8492,
10159,
10160,
10161,
12557,
12611,
15244,
20828,
22746,
30095,
},
["Frostnova"] = {
1300716,
9915,
10230,
11831,
12674,
12748,
14907,
15063,
15531,
15532,
22645,
29849,
30094,
1220855,
1289447,
1301016,
1310354,
},
["Frostrüstung"] = {
168,
1283419,
12544,
12556,
15784,
18100,
},
["Skelett beschwören"] = {
261,
},
["Eisrüstung"] = {
10219,
10220,
},
["Feuerwiderstand"] = {
8185,
10534,
10535,
},
["Wütenden Programmierer beschwören"] = {
897,
},
["Frostwiderstand"] = {
4080,
27534,
28766,
1215510,
},
["Eiskältefalle"] = {
1499,
3355,
14308,
14309,
14310,
14311,
27753,
1288849,
1288852,
1294351,
1294353,
1294444,
1324500,
1324501,
1324502,
},
["Eiskälte"] = {
5276,
16350,
18763,
18798,
27868,
},
["Eiskälte III PROC"] = {
2647,
},
["Frostatem"] = {
3129,
3131,
16094,
16099,
16340,
21099,
22479,
28524,
29318,
31688,
425895,
1266641,
1327657,
},
["Eisklaue"] = {
3130,
},
["Eiskalter Atem"] = {
3132,
1314794,
},
["Gletschergebrüll"] = {
3143,
},
["Eisiger Griff"] = {
3145,
},
["Trelanes Eiskälteberührung"] = {
4320,
},
["Trigger Test (PT)"] = {
5103,
},
["Eischloss"] = {
5249,
22856,
},
["ImmuneSleep (JEFFTEST)"] = {
5306,
},
["Totem des heilenden Flusses"] = {
5394,
6375,
6377,
10462,
10463,
},
["Wellenbrecher"] = {
5403,
},
["Totem der Manaquelle"] = {
5675,
10495,
10496,
10497,
},
["Kälte"] = {
6136,
7321,
12484,
15850,
18101,
20005,
1296223,
1307019,
1323731,
},
["Frostzauberschutz"] = {
6143,
8461,
8462,
10177,
15044,
412202,
412205,
412207,
412209,
412210,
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
["Elende Kälte"] = {
6873,
},
["Schwacher Frostblitz"] = {
6949,
},
["Frostschuss"] = {
6984,
6985,
12551,
18802,
},
["Frostschutz"] = {
7236,
7237,
7238,
7240,
},
["Wasserblase"] = {
7383,
465196,
},
["GGOODMANTEST"] = {
7585,
},
["Waffe des Frostbrands"] = {
8033,
8038,
10456,
16355,
16356,
461633,
},
["Angriff des Frostbrands"] = {
8034,
8037,
10458,
16352,
16353,
},
["Frostschock"] = {
8056,
8058,
10472,
10473,
12548,
15089,
15499,
19133,
21030,
21401,
22582,
23115,
1248001,
},
["Totem des Feuerwiderstands"] = {
8184,
10537,
10538,
},
["Reines Wasser"] = {
8384,
},
["Frostblitzsalve"] = {
8398,
12737,
22643,
1220853,
1266642,
1289448,
},
["Segen von Blackfathom"] = {
8733,
},
["Hirnfrost"] = {
9178,
400731,
},
["Frostschaden erhöhen 16"] = {
9304,
},
["Frostschaden erhöhen 17"] = {
9305,
},
["Frostschaden erhöhen 19"] = {
9306,
},
["Frostschaden erhöhen 20"] = {
9307,
},
["Frostschaden erhöhen 21"] = {
9308,
},
["Festfrieren"] = {
10017,
},
["Rattennova"] = {
10018,
},
["Chemie-Schälung"] = {
10253,
},
["Hagelsturm"] = {
10734,
10737,
},
["Mechanofrostwandler zurückverwandeln - Passiv"] = {
10830,
},
["Frostverwundbar"] = {
10868,
},
["Geysir"] = {
10987,
},
["Erfrierung"] = {
11071,
12494,
},
["Eiszapfen"] = {
11131,
},
["Stechendes Eis"] = {
11151,
},
["Frost-Kanalisierung"] = {
11160,
},
["Winterkälte"] = {
12579,
},
["Eissplitter"] = {
11207,
},
["Eisschlag"] = {
11264,
15876,
15878,
467369,
467370,
467832,
},
["Eisbarriere"] = {
11426,
13031,
13032,
13033,
1213278,
},
["Steif frieren"] = {
11836,
},
["Eisblock"] = {
11958,
27619,
},
["Eiskalte Berührung"] = {
12529,
12531,
18146,
},
["Wasserstrahl"] = {
13586,
21790,
},
["Frostfalle"] = {
13809,
13810,
},
["Frostschaden erhöhen 29"] = {
13831,
},
["Frostschlag"] = {
14105,
18085,
29879,
1326053,
1326054,
1326055,
},
["OLDFrost Trap Effect"] = {
14207,
},
["Kühler Wind"] = {
15849,
},
["Kristallisieren"] = {
1286050,
1290043,
1290044,
1293889,
1315286,
},
["Totem der Manaflut"] = {
16190,
17354,
17359,
1325256,
},
["Blitzeis"] = {
16803,
},
["Eisgrabmal"] = {
16869,
},
["Eiskälteklaue"] = {
17010,
17011,
},
["Frostschaden erhöhen 23"] = {
17889,
},
["Frostschaden erhöhen 24"] = {
17890,
},
["Frostschaden erhöhen 26"] = {
17891,
},
["Frostschaden erhöhen 27"] = {
17892,
},
["Frostschaden erhöhen 30"] = {
17893,
},
["Frostschaden erhöhen 31"] = {
17894,
},
["Frostschaden erhöhen 33"] = {
17895,
},
["Frostschaden erhöhen 34"] = {
17896,
},
["Frostschaden erhöhen 36"] = {
17897,
},
["Frostschaden erhöhen 37"] = {
17898,
},
["Frostschaden erhöhen 39"] = {
17899,
},
["Frostschaden erhöhen 40"] = {
17900,
},
["Frostschaden erhöhen 41"] = {
17901,
},
["Frostschaden erhöhen 43"] = {
17902,
},
["Frostschaden erhöhen 44"] = {
17903,
},
["Frostschaden erhöhen 46"] = {
17905,
},
["Frostschaden erhöhen 47"] = {
17906,
},
["Frostschaden erhöhen 49"] = {
17907,
},
["Frostschaden erhöhen 50"] = {
17908,
},
["Frostschaden erhöhen 51"] = {
17909,
},
["Frostschaden erhöhen 53"] = {
17910,
},
["Frostschaden erhöhen 54"] = {
17911,
},
["Manakosten senken - Frost"] = {
17914,
},
["Eiskühlenova"] = {
18099,
},
["Eistotem beschwören"] = {
18975,
},
["Frost"] = {
18977,
1315396,
},
["Eistotem"] = {
18978,
},
["Verringerte Kosten für Frost"] = {
20376,
},
["Manasturm"] = {
21097,
464629,
464630,
1327984,
1327987,
},
["Unterkühlen"] = {
21098,
1308651,
1327989,
},
["Wintermacht"] = {
21930,
},
["Brutkraft: Blau"] = {
22290,
22559,
},
["Eisblitz"] = {
22357,
28522,
28526,
31800,
},
["Springflut"] = {
22419,
},
["Untertauchen"] = {
22420,
},
["Wasser"] = {
22422,
},
["Eisnova"] = {
22519,
},
["Hydrostrahl"] = {
22715,
22716,
},
["Brutgebrechen: Blau"] = {
23153,
23393,
},
["Mal des Frosts"] = {
23182,
23183,
23184,
},
["Aura des Frosts"] = {
23185,
23186,
},
["Frostbeulen"] = {
23187,
23189,
},
["Verdorbenes Totem des heiligen Flusses"] = {
23422,
},
["Eisige Energie"] = {
24405,
},
["Frostschaden erhöhen 132"] = {
24666,
},
["Frostschaden erhöhen 72"] = {
24667,
26727,
},
["Schlotternachtsschreck"] = {
25022,
25023,
},
["Aura der Natur"] = {
25043,
},
["Frostgrab"] = {
367672,
467367,
467368,
},
["Viscidus eingefroren"] = {
25937,
1215737,
},
["Einsamkeit des Mysteriums"] = {
26132,
},
["Frostschaden erhöhen 56"] = {
26716,
},
["Frostschaden erhöhen 57"] = {
26717,
},
["Frostschaden erhöhen 59"] = {
26718,
},
["Frostschaden erhöhen 60"] = {
26719,
},
["Frostschaden erhöhen 61"] = {
26720,
},
["Frostschaden erhöhen 63"] = {
26721,
},
["Frostschaden erhöhen 64"] = {
26722,
},
["Frostschaden erhöhen 66"] = {
26723,
},
["Frostschaden erhöhen 67"] = {
26724,
},
["Frostschaden erhöhen 69"] = {
26725,
},
["Frostschaden erhöhen 70"] = {
26726,
},
["Eisblock entfernen"] = {
28523,
30132,
},
["Frostaura"] = {
28531,
348191,
1284376,
1284377,
},
["Kühlung"] = {
28534,
28547,
1219357,
},
["Eisblock beschwören"] = {
28535,
},
["Blizzard beschwören"] = {
28560,
28561,
1219351,
1219352,
1235263,
},
["Frostpfeil"] = {
29502,
407819,
},
["Frostzauber"] = {
29607,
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
["Azuratem"] = {
366996,
366999,
367002,
367006,
},
["Azurblitz"] = {
367729,
367735,
367739,
},
["Kriechende Kälte"] = {
367740,
},
["Zu Eis erstarrt"] = {
367741,
438721,
464650,
464658,
},
["Frost Tomb"] = {
369534,
},
["Eislanze"] = {
400640,
1240044,
1240045,
1240046,
1240047,
1312002,
},
["Eisige Finger"] = {
400647,
400669,
400670,
},
["Feuerball!"] = {
400730,
},
["Frostfeuerblitz"] = {
401502,
1237312,
1237313,
},
["Frostiges Malheur"] = {
401956,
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
["Wasserbombardement"] = {
403993,
404275,
},
["Großer Frostblitz"] = {
404316,
413698,
},
["Blasenstrahl"] = {
404373,
405998,
405999,
413664,
413671,
1234675,
},
["Sintflutartiger Regen"] = {
405953,
},
["Springflutblasen"] = {
405688,
},
["Wasserpanzer"] = {
407014,
},
["Instabile Blase"] = {
406985,
407010,
},
["Eiskältepfeil"] = {
407546,
407548,
407551,
407553,
407568,
1288845,
1288847,
1288850,
},
["Immunität gegen 'Eiskältepfeil'"] = {
407812,
},
["Frostiges Malheur (Feuerabsorption)"] = {
408916,
},
["Gezeitenexplosion"] = {
411253,
411280,
},
["Wasserblitz"] = {
412437,
1290978,
469371,
},
["Zauberfrostblitz"] = {
412532,
},
["Eisige Adern"] = {
425121,
429125,
},
["Chronostatische Bewahrung"] = {
436516,
436517,
443369,
},
["Polierter Eisblock"] = {
425235,
},
["Zerlegen"] = {
435467,
442206,
},
["Verlangen nach Blut"] = {
426969,
},
["Läuterungspfütze"] = {
427750,
},
["Tieffrieren"] = {
428739,
428917,
428920,
},
["Qualfeuerblitz"] = {
428878,
},
["Gedankenstachel"] = {
431655,
},
["Stromeruption"] = {
433254,
},
["Nahen des Sturms"] = {
433354,
433559,
},
["Abkühlen"] = {
435204,
469869,
},
["Verteidigungsprotokoll: Auf Nimmerwiedersehen"] = {
436534,
},
["Unterkühltes Schmettern"] = {
438719,
439158,
439159,
},
["Einfrieren"] = {
438720,
439939,
},
["Kühlmittelentladung"] = {
438723,
},
["Frostschrapnell"] = {
438724,
439336,
},
["Gefrorene Kugel"] = {
440802,
440804,
440809,
440813,
460651,
},
["Dreifachblitz"] = {
448573,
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
["Dummkopf"] = {
456401,
},
["Frostgeschädigt"] = {
457534,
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
["Reich des Fürsten"] = {
461113,
},
["Schnelles Richturteil"] = {
467530,
},
["Frostsalve"] = {
469056,
},
["Vergletscherung"] = {
1218345,
},
["Eiszeitliches Schmettern"] = {
1219733,
},
["Heulende Böe"] = {
1310514,
},
["Frostgebiet"] = {
1220882,
1220885,
},
["Eisige Explosion"] = {
1220886,
},
["Hagelkorn"] = {
1232770,
},
["Donnergebrüll"] = {
1245154,
},
["Frostig"] = {
1252110,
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
["Kanalisierungskristall"] = {
1285982,
},
["Beißende Kälte"] = {
1289375,
1294488,
1294498,
},
["Crystallize Trigger"] = {
1290045,
},
["Revitalization Trigger"] = {
1290046,
},
["Hydrastoß"] = {
1292739,
},
["Unterkühlende Klinge"] = {
1294273,
},
["Frostige Waffen"] = {
1294274,
},
["Schreckensfrostsäbel"] = {
1294940,
},
["Eisklingenaxt"] = {
1298414,
},
["Kriegsklinge von Darrowehr"] = {
1298499,
},
["Ertränkender Griff"] = {
1306224,
1306225,
},
["Eingefroren"] = {
1306620,
},
["Passiver Schaden über Zeit"] = {
1315859,
},
["Anpassung der Kreatur-Zaubertrefferchance"] = {
1319206,
},
["Anpassung des Kreatur-Tempos"] = {
1319446,
},
["Frostige Macht"] = {
1326891,
},
["Wassergefährten beschwören"] = {
1267192,
},
["Wasserblitzsalve"] = {
1282860,
},
["Flut"] = {
1283239,
},
["Durchnässen"] = {
1283250,
},
["Wasser einfrieren"] = {
1290980,
1290983,
},
["Arkane Idiotie"] = {
1301017,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
