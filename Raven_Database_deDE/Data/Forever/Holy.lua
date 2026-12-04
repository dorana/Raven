local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Machtwort: Schild"] = {
10898,
10899,
10900,
10901,
11647,
11835,
11974,
17139,
20697,
22187,
27607,
437930,
1226566,
1236154,
},
["Betäuben"] = {
20170,
429147,
},
["Rechtschaffene Schwächung"] = {
67,
440667,
440668,
},
["Feuerball"] = {
1232762,
},
["Erneuerung"] = {
8362,
10927,
10928,
10929,
11640,
22168,
23895,
25058,
27606,
425268,
425269,
425270,
425271,
425272,
425273,
425274,
425275,
425276,
425277,
438341,
450658,
1232734,
1236151,
1289450,
},
["New Magic Missile (Test)"] = {
142,
},
["Blitzschlagschild"] = {
28820,
},
["Rechtschaffene Flamme"] = {
461,
1229226,
},
["Aura der Hingabe"] = {
465,
643,
1032,
1876,
8258,
10290,
10291,
10292,
10293,
1233344,
},
["Göttlicher Schutz"] = {
13007,
27779,
458312,
458371,
1213300,
},
["Magiebannung"] = {
15090,
17201,
23859,
27609,
364812,
1236156,
},
["Krankheit heilen"] = {
28133,
1231335,
},
["Erlösung"] = {
10322,
10324,
20772,
20773,
1234542,
},
["Heilige Pein"] = {
585,
},
["Inneres Feuer"] = {
7128,
10951,
10952,
},
["Göttliche Pein"] = {
10933,
10934,
437805,
459619,
1236159,
},
["Gebet des Schutzes"] = {
595,
},
["Gebet der Heilung"] = {
10960,
10961,
13857,
15585,
},
["Heiliges Schmettern"] = {
9481,
9734,
15238,
15498,
20695,
20696,
20820,
25054,
444895,
445501,
469134,
1232741,
1312330,
},
["Geringes Heilen"] = {
2050,
},
["Handauflegung"] = {
633,
2800,
9257,
10310,
17233,
},
["Heiliges Licht"] = {
635,
10328,
10329,
13952,
15493,
19968,
19980,
19981,
19982,
25263,
469566,
1213298,
1232709,
1236181,
1313348,
1313349,
1313350,
1313351,
1313352,
1319258,
1319632,
},
["Gottesschild"] = {
13874,
},
["Heiliger Stoß"] = {
678,
679,
680,
1866,
2495,
5569,
10332,
10333,
13953,
17143,
17284,
437891,
457848,
1231549,
1234870,
1280354,
1319257,
},
["Brunnen des Lichts"] = {
724,
27870,
27871,
},
["Erste Hilfe"] = {
7162,
},
["Hammer der Gerechtigkeit"] = {
853,
5588,
5589,
10308,
13005,
1213301,
1324513,
1324515,
1324516,
1324517,
},
["Siegel der Rechtschaffenheit"] = {
20154,
20287,
20288,
20289,
20290,
20291,
20292,
20293,
21084,
25713,
25735,
25736,
25737,
25738,
25739,
25740,
25741,
25742,
},
["Exorzismus"] = {
10312,
10313,
10314,
17147,
17149,
415068,
415069,
415070,
415071,
415072,
415073,
},
["Gebet des Schutzes II"] = {
994,
},
["Segen des Schutzes"] = {
10278,
442948,
},
["Siegel des Schutzes"] = {
17177,
1232710,
},
["Siegel des Furors"] = {
20163,
20231,
20415,
20416,
20417,
20418,
20419,
20421,
20422,
20423,
1311647,
1311649,
1311654,
1311656,
},
["Segen der Freiheit"] = {
1044,
},
["Opferung"] = {
1050,
1231689,
},
["Siegel der Weisheit"] = {
20166,
20168,
20350,
20351,
20356,
20357,
},
["Zwillingsempathie"] = {
1177,
},
["Machtwort: Seelenstärke"] = {
1243,
10937,
10938,
13864,
23947,
23948,
},
["Damage Immunity Test"] = {
1302,
},
["Untote fesseln"] = {
9484,
9485,
10955,
11444,
1324415,
1324420,
1324422,
},
["Levitieren"] = {
27986,
461329,
1270422,
},
["Mächtige Heilung"] = {
1908,
},
["Auferstehung"] = {
10880,
10881,
20770,
24173,
1222743,
1228009,
},
["Heilen"] = {
8812,
11642,
12039,
15586,
22883,
1232740,
},
["Große Heilung"] = {
10963,
10964,
10965,
22009,
},
["Blitzheilung"] = {
2061,
9472,
9473,
9474,
10915,
10916,
10917,
17137,
17138,
17843,
27608,
1232758,
1236153,
},
["Heiligtum"] = {
2351,
},
["Heiligtum II"] = {
2353,
},
["Heiligtum III"] = {
2354,
},
["Göttlicher Stoß"] = {
1231493,
},
["Kreuzfahrerstoß"] = {
1319259,
},
["Elunes Anmut"] = {
2651,
},
["Heiliger Zorn"] = {
10318,
23979,
28883,
429145,
429146,
1238817,
1238818,
1238819,
1238821,
},
["Sol L"] = {
3120,
},
["Sol M"] = {
3205,
},
["Sol H"] = {
3206,
},
["Sol U"] = {
3207,
},
["Trank trinken"] = {
3359,
9956,
},
["Schwachen Trank trinken"] = {
3368,
},
["Siegel der Abrechnung"] = {
15277,
15278,
15346,
15347,
},
["Heilsprache"] = {
4209,
8595,
},
["Heilsprache II"] = {
4221,
},
["Jeff Dummy 1"] = {
4504,
},
["Jeff Dummy 2"] = {
4505,
},
["Neulieferung"] = {
4961,
},
["Reinigung des Glaubens"] = {
28788,
},
["Schießen"] = {
1230438,
},
["Cookies Kochkunst"] = {
5174,
},
["Zorn"] = {
429139,
},
["Hieb"] = {
25515,
},
["Untote spüren"] = {
1241115,
},
["Segen von Aman"] = {
5862,
},
["Heilige Kraft"] = {
1220542,
1220543,
1220545,
1220546,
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
["Geschwächte Seele"] = {
6788,
},
["Verderbte Stärke"] = {
1231339,
},
["Verderbte Beweglichkeit"] = {
1231406,
},
["Segen der Opferung"] = {
20729,
},
["Erneuerung des Lichtbrunnens"] = {
7001,
27873,
27874,
},
["Einsperren"] = {
7081,
},
["Proudmoores Verteidigung"] = {
7120,
},
["Heiliger Schutz"] = {
7246,
7247,
7248,
7249,
},
["Aura der Vergeltung"] = {
7294,
8990,
10298,
10299,
10300,
10301,
13008,
449669,
463620,
463621,
1232703,
},
["Healing Aura (TEST)"] = {
7331,
},
["Trankwurf"] = {
7638,
},
["Stärken"] = {
8065,
},
["Druidentrank"] = {
8141,
},
["Manastachel"] = {
8358,
},
["Reinheit"] = {
8361,
},
["Uthers Licht"] = {
10368,
},
["Heal Visual (DND)"] = {
8596,
},
["Arkane Blase"] = {
9438,
},
["Distelbärtodesberührung"] = {
9455,
},
["Selbstheilung"] = {
9777,
},
["Auge um Auge"] = {
25997,
},
["Heiliger Schild"] = {
20925,
20927,
20928,
456544,
1239570,
},
["Seele der Macht"] = {
10060,
},
["Richturteil"] = {
20271,
23590,
23591,
428490,
},
["TEST - DBUCKLER"] = {
10654,
},
["Tuch des Todes"] = {
10848,
27978,
364459,
},
["Geist von Kirith"] = {
10853,
},
["Kraft der Nordschwingen"] = {
11014,
},
["Thunds Ruf"] = {
11024,
},
["Wiederherstellung"] = {
23396,
},
["Antu'suls Schlag"] = {
11891,
},
["Welle der Heilung von Antu'sul"] = {
11895,
},
["Vorahnung"] = {
25771,
},
["Alle Effekte entfernen"] = {
12844,
},
["Fackel"] = {
1221073,
},
["Schlachtross beschwören"] = {
13819,
1279399,
},
["Nicht tötbar aus"] = {
13835,
},
["Siegel der Aufopferung"] = {
13903,
},
["Dämon zerschmettern"] = {
13907,
},
["Verzweifeltes Gebet"] = {
13908,
19236,
19238,
19240,
19241,
19242,
19243,
},
["Gegenstand - Läutern"] = {
14129,
},
["Märtyrertum"] = {
1292746,
},
["Göttlicher Willen"] = {
14752,
14818,
14819,
16875,
27841,
},
["Inspiration"] = {
14893,
},
["Heiliges Feuer"] = {
14914,
15261,
15262,
15263,
15264,
15265,
15266,
15267,
437809,
459622,
1236162,
1236287,
},
["TEST Heal Self"] = {
15068,
},
["Heilige Nova"] = {
15237,
15430,
15431,
20694,
23455,
23458,
23459,
23858,
27799,
27800,
27801,
27803,
27804,
27805,
437817,
437837,
},
["Heiltrank trinken"] = {
15503,
15504,
},
["Dunkle Besserung"] = {
16588,
17613,
},
["Selbst-Unverwundbarkeit"] = {
16621,
},
["Heiliges Wort: Seelenstärke"] = {
16873,
},
["Kanonenfeuer"] = {
17501,
},
["Kreuzfahrer-Hammer"] = {
17286,
},
["Verändertes Kesseltoxin"] = {
17650,
},
["Manakosten senken - Schatten"] = {
17916,
},
["Kritischer Zauber erhöht"] = {
21092,
},
["Charisma"] = {
18520,
},
["Heiliges Spalten"] = {
18819,
1234894,
1236183,
},
["Einsicht"] = {
1248758,
},
["Heilen nach Töten"] = {
18984,
},
["Züchtigung"] = {
1277331,
1277332,
1277333,
1277334,
1277335,
},
["Widerstand-Aura"] = {
19726,
},
["Segen der Macht"] = {
19740,
19834,
19835,
19836,
19837,
19838,
},
["Segen der Weisheit"] = {
19742,
19850,
19852,
19853,
19854,
},
["Aura der Konzentration"] = {
19746,
},
["Aura des Charismas"] = {
19748,
},
["Lichtblitz"] = {
19750,
19939,
19940,
19941,
19942,
19943,
19993,
25514,
412020,
1313342,
1313343,
1313344,
1313345,
1313346,
},
["Göttliches Eingreifen"] = {
19752,
19753,
},
["Aura des Schattenwiderstands"] = {
19876,
19895,
19896,
},
["Aura des Frostwiderstands"] = {
19888,
19897,
19898,
},
["Aura des Feuerwiderstands"] = {
19891,
19899,
19900,
},
["Heilige Stärke"] = {
20007,
},
["Buße"] = {
20066,
1324538,
},
["Weihe"] = {
20116,
20922,
20923,
20924,
26573,
368218,
368235,
437887,
458285,
458286,
1232755,
1280345,
1280346,
1280347,
1280348,
1280349,
1280353,
},
["Siegel des Kreuzfahrers"] = {
20162,
20305,
20306,
20307,
20308,
21082,
},
["Siegel der Gerechtigkeit"] = {
20164,
},
["Siegel des Lichts"] = {
20165,
20167,
20333,
20334,
20340,
20347,
20348,
20349,
},
["Abrechnung"] = {
1233507,
},
["Richturteil des Furors"] = {
20183,
20232,
20411,
20412,
20413,
20414,
1311650,
1311655,
},
["Richturteil der Gerechtigkeit"] = {
20184,
25944,
25945,
},
["Richturteil des Lichts"] = {
20185,
20267,
20341,
20342,
20343,
20344,
20345,
20346,
25751,
25752,
25753,
},
["Richturteil der Weisheit"] = {
20186,
20268,
20352,
20353,
20354,
20355,
25757,
25758,
},
["Richturteil der Rechtschaffenheit"] = {
20187,
20280,
20281,
20282,
20283,
20284,
20285,
20286,
},
["Richturteil des Kreuzfahrers"] = {
20188,
20300,
20301,
20302,
20303,
21183,
25942,
25943,
456496,
},
["Göttliche Gunst"] = {
20216,
},
["Segen der Könige"] = {
20217,
1213408,
},
["Aura der Heiligkeit"] = {
20218,
},
["Windsor's Inspriation DND"] = {
20273,
},
["Windsor's Inspiration Effect DND"] = {
20275,
},
["Windsor Reading Tablets DND"] = {
20358,
},
["Siegel des Befehls"] = {
20375,
20424,
20915,
20918,
20919,
20920,
},
["Richturteil des Befehls"] = {
20425,
20467,
20961,
20962,
20963,
20964,
20965,
20966,
20967,
20968,
},
["Heiliger Schock"] = {
20473,
20929,
20930,
25902,
25903,
25911,
25912,
25913,
25914,
444894,
1311604,
1311605,
1311606,
},
["Gerechtigkeit des Hochlords"] = {
20683,
},
["Machtwort: Schild 500"] = {
20706,
},
["Geist der Erlösung"] = {
27827,
},
["Geist der großen Heilung"] = {
20936,
},
["Hyper-Auferstehung 4 Sek."] = {
20937,
},
["Test NPC Resurrection"] = {
21074,
},
["Gebet der Seelenstärke"] = {
450086,
},
["Geist des Segens"] = {
21744,
},
["Richturteil Schmettern"] = {
21889,
},
["Kanalisierte Geistheilung"] = {
22011,
},
["Massen Geistheilung"] = {
22012,
},
["Heilung"] = {
22167,
24947,
450650,
1303227,
1316601,
},
["Divine Intervention (NEWTEST)"] = {
22270,
},
["Kreis der Heilung"] = {
22458,
401946,
},
["Hydroling beschwören"] = {
22714,
},
["Blutrausch der Frostwolf"] = {
22751,
},
["Fiebernde Erschöpfung"] = {
22752,
},
["Streitross beschwören"] = {
23214,
},
["Heiliger Schlag"] = {
23269,
},
["Verbesserter Segen des Schutzes"] = {
23415,
},
["Heldentum"] = {
23682,
1213420,
},
["Stormpikes Rettung"] = {
23693,
},
["Aegis-Heilung"] = {
23781,
},
["Großes Heilen"] = {
23954,
24208,
24209,
25807,
28305,
28306,
},
["Requiem des Blutrünstigen"] = {
23964,
},
["Sofortige Heilung"] = {
23965,
},
["Reinigende Nova"] = {
24022,
},
["Todesberührung Kopie"] = {
24080,
},
["Hammer des Zorns"] = {
24239,
24274,
24275,
429151,
},
["Wiederbelebung"] = {
24341,
439995,
439996,
439998,
440106,
1218624,
},
["Mächtige Magie bannen"] = {
24997,
},
["Quest - Selbstheilung von Auferstehung"] = {
25155,
},
["Shield von Rajaxx"] = {
25282,
},
["Aura des Befehls"] = {
25516,
},
["Zorn der Gerechtigkeit"] = {
25780,
407627,
407628,
},
["Großer Segen der Macht"] = {
25782,
25916,
},
["Bannen"] = {
25808,
},
["Elunes Gebet"] = {
25841,
},
["Großer Segen der Weisheit"] = {
25894,
25918,
},
["Großer Segen der Könige"] = {
25898,
},
["Schlachtrüstung der ewigen Gerechtigkeit"] = {
26975,
},
["Orakelheilung"] = {
26170,
},
["Gefolgsleute heilen"] = {
26565,
},
["Segen des Lichts"] = {
26650,
},
["Sam's Test Aura"] = {
26659,
},
["Revall"] = {
26687,
},
["Entschlossenheit des Kriegers"] = {
27418,
27419,
},
["Zorn des Kreuzfahrers"] = {
27499,
},
["Gebet der Willenskraft"] = {
27681,
},
["Der wilde Sturm"] = {
27775,
},
["Energiegeladene Rüstung des Jägers"] = {
27786,
},
["Energiegeladene Rüstung des Schurken"] = {
27788,
},
["Gesegnete Erholung"] = {
27813,
1240755,
},
["Fokussiertes Zauberwirken"] = {
27828,
},
["Aschenbringer"] = {
1230596,
1231409,
},
["Kriegsruf des Generals"] = {
28418,
28419,
28420,
},
["Heilige Macht"] = {
28790,
28791,
28793,
28795,
},
["Offenbarung"] = {
28804,
1248806,
},
["Rüstung des Glaubens"] = {
28810,
},
["Buchband der Offenbarung"] = {
1302540,
},
["Rechtschaffenes Feuer"] = {
1231138,
},
["Segen von Lordaeron"] = {
30238,
},
["Schwächungszauber Heilen nach Zeit"] = {
30839,
},
["Gebet der Besserung"] = {
401859,
401863,
401877,
401880,
401882,
1240826,
1240827,
1240848,
1240849,
1240918,
1240919,
1313379,
1313381,
},
["Ihr seid ein Zombie!"] = {
43869,
},
["Geheiligter Schild"] = {
53601,
58597,
412018,
412019,
440651,
},
["Lichtinfusion"] = {
53672,
},
["Zombie stirbt"] = {
61454,
},
["Heiliger Blitz"] = {
368624,
1225458,
},
["[DNT] Essence of C'Thun"] = {
1239031,
1239032,
},
["Verbindende Heilung"] = {
401937,
1240770,
1240771,
1240772,
1240773,
1240774,
},
["Schmerzunterdrückung"] = {
402004,
},
["Sühne"] = {
402174,
402261,
402277,
402284,
402289,
1240720,
1240721,
1240723,
1240724,
1240727,
1240730,
1240732,
1240733,
1240734,
1240736,
1316991,
1316992,
1316993,
1316994,
1316995,
},
["Weiß"] = {
402362,
},
["Geißelung"] = {
1225464,
1231696,
},
["Hammer der Rechtschaffenen"] = {
407632,
},
["Hand der Abrechnung"] = {
407774,
1219206,
},
["Göttlicher Sturm"] = {
407782,
407784,
437920,
},
["Zornige Vergeltung"] = {
407957,
},
["Siegel des Märtyrertums"] = {
407799,
407800,
407802,
},
["Richturteil des Märtyrertums"] = {
407803,
},
["Heilige Opferung"] = {
407804,
},
["Opferung eingelöst"] = {
407805,
},
["Blühendes Leben"] = {
408246,
},
["Geisterritual"] = {
409856,
},
["Göttliches Licht"] = {
458856,
458857,
},
["Aurenmeisterschaft"] = {
416863,
},
["Schild des Rächers"] = {
470264,
470265,
},
["Hand der Aufopferung"] = {
462853,
},
["Glücksfall"] = {
413247,
},
["Vom Licht behütet"] = {
415058,
},
["Machtwort: Barriere"] = {
425205,
425207,
},
["Geist des Erlösers"] = {
425284,
},
["Zurechtweisung"] = {
1302716,
},
["Zerlegen"] = {
435467,
442206,
},
["Fanatismus"] = {
426162,
429142,
},
["Zerstören"] = {
426597,
440820,
450066,
460933,
},
["Verbesserter Hammer des Zorns"] = {
429152,
},
["Gesalbt vom Licht"] = {
429836,
},
["Gesalbt von Elune"] = {
430420,
},
["Gesalbt von den Loa"] = {
430421,
},
["Gesalbt vom Untod"] = {
430422,
},
["[DNT] Kill Credit"] = {
1229444,
1230517,
1230673,
1231930,
1269574,
},
["Göttliche Aegis"] = {
431624,
},
["Aufgeladener Hyperleiter"] = {
435978,
},
["Aufladen"] = {
435981,
},
["Blutnova"] = {
436346,
},
["Gabe der Sonne"] = {
436429,
},
["Verteidigungsprotokoll: Auf Nimmerwiedersehen"] = {
436534,
},
["Hämmer der Gerechtigkeit"] = {
437915,
},
["Massensühne"] = {
437921,
437924,
},
["Schild der Rechtschaffenheit"] = {
440658,
},
["Gerechtes Richturteil"] = {
440675,
440677,
},
["Richturteil der Loa"] = {
446728,
},
["Von Schatten beschützt"] = {
449009,
},
["Außerhalb der Umgrenzung"] = {
1235571,
},
["Güte"] = {
449923,
},
["Dunkle Belohnung"] = {
450583,
},
["S03 - Warrior Armor Heal Trigger - Battlegear of Valor"] = {
450587,
},
["S03 - Druid Energize Trigger - Wildheart Raiment"] = {
450608,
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
["Bastion des Lichts"] = {
456540,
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
["Manipulationsresistente Hilfsgreifer aktivieren"] = {
459293,
},
["Hingabe"] = {
1226502,
1226504,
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
["Destroy"] = {
461339,
},
["Göttliches Ross"] = {
1237632,
},
["Rächender Stoß"] = {
465411,
},
["Genesung"] = {
1248761,
},
["Brutsegen: Bronze"] = {
467410,
},
["Brutsegen: Schwarz"] = {
467411,
},
["Brutsegen: Blau"] = {
467412,
},
["Brutsegen: Grün"] = {
467413,
},
["Brutsegen: Rot"] = {
467414,
},
["Schnelles Richturteil"] = {
1310994,
},
["Heilige Seelenstärke"] = {
467534,
},
["Heilende Echos"] = {
467588,
},
["Simulakrum zerstören"] = {
468464,
470613,
},
["Ritual"] = {
1228005,
},
["DNT"] = {
469160,
1285370,
469648,
1233297,
1239482,
1261251,
1267046,
1268651,
1268652,
1269471,
1280445,
1280455,
1282264,
1286177,
1297727,
1308019,
1309013,
1313503,
1314159,
1317579,
1319202,
1326044,
},
["Schutz der Rechtschaffenheit"] = {
1213415,
},
["Buchband der Läuterung"] = {
1214157,
},
["Totem des Lebens"] = {
1214293,
},
["Buchband der Heiligkeit"] = {
1214298,
},
["Ein Weilchen setzen"] = {
1218363,
1310166,
},
["Freiheit!"] = {
1218364,
1232884,
1232988,
},
["Finkelbats Tod"] = {
1221052,
},
["Gutes Gespräch"] = {
1222536,
},
["Letzte Riten"] = {
1223049,
},
["Scharlachrote Inquisition"] = {
1223342,
},
["Zweite Chance"] = {
1262777,
},
["Rechtschaffenes Blocken"] = {
1226480,
},
["Lichtschmiede"] = {
1227520,
},
["Strahlendes Licht"] = {
1227571,
1227572,
1227573,
1227574,
1227576,
},
["Geheiligter Sturzflug"] = {
1227736,
1227737,
1227738,
1227739,
1227807,
1237155,
},
["Pfeil abfeuern"] = {
1227889,
},
["Göttliches Bollwerk"] = {
1228002,
},
["Ritualexplosion"] = {
1228006,
},
["Göttliche Reichweite"] = {
1228008,
},
["Einäscherung"] = {
1228058,
1228061,
1228063,
},
["Hingebungsvolle Opfergabe"] = {
1229114,
},
["Rückgewinnung"] = {
1229236,
},
["Göttlicher Großbrand"] = {
1229372,
1229397,
1229704,
},
["Omarions Gabe"] = {
1229339,
},
["Überfließendes Licht"] = {
1229409,
1231609,
},
["Klinge der Bosheit"] = {
1229462,
},
["Todesurteil"] = {
1229508,
},
["Drohende Verhaftung"] = {
1230086,
},
["Waffe beschwören"] = {
1230090,
},
["Zorn des Kreuzzugs"] = {
1230125,
1230137,
1230145,
},
["Wahrheit entfachen"] = {
1230203,
},
["Purpurrote Pein"] = {
1230215,
},
["Mitleid"] = {
1230228,
},
["Verlöschendes Licht"] = {
1230268,
1230270,
1230271,
1231582,
},
["Geheiligte Fesseln"] = {
1230276,
},
["Bezeugen"] = {
1230664,
},
["Urteil: Unwürdig"] = {
1230908,
},
["Lagerbruch"] = {
1231087,
1232637,
},
["Göttliche Weihe"] = {
1231098,
1233069,
},
["Rechtschaffene Stärke"] = {
1231124,
},
["Oberster Arkanist"] = {
1231152,
},
["Rechtschaffene Zauberwucht"] = {
1231162,
},
["Oberster Zauberer"] = {
1231163,
},
["Zorn des Aschenbringers"] = {
1231377,
1239620,
},
["Göttliche Blitze"] = {
1231487,
},
["Göttliches Mal"] = {
1231500,
},
["Aschewelle"] = {
1231618,
},
["Tyrs Rückkehr"] = {
1231623,
},
["Gegeißelt"] = {
1231695,
},
["Treue"] = {
1231700,
1231708,
},
["Beichte"] = {
1231873,
1231911,
1231912,
1231913,
1231914,
},
["Befleckter Atem"] = {
1231993,
},
["Ketten des Eifers"] = {
1232013,
},
["Purpurfackel"] = {
1232097,
1237171,
},
["Ehrgeiz"] = {
1232043,
},
["Rechtschaffene Inquisition"] = {
1232169,
},
["Instabile Detonation"] = {
1232332,
},
["Göttliche Vergeltung"] = {
1232364,
},
["Aura der Vorherrschaft"] = {
1232553,
},
["Unnachgiebige Klinge"] = {
1232389,
},
["Heiliges Strahlen"] = {
1232745,
1232749,
1239045,
},
["Strahlende Salve"] = {
1232761,
},
["Hagelkorn"] = {
1232764,
},
["Gefangennahme"] = {
1233029,
},
["Strahlende Geschosse"] = {
1233078,
1233079,
},
["Entfesselte Strahlen"] = {
1233291,
},
["Rechtschaffene Abrechnung"] = {
1233442,
},
["[DNT] Hammer Time"] = {
1233444,
},
["Scharlachroter Griff"] = {
1233847,
},
["Sonnenlicht"] = {
1239548,
},
["Erhöhte Stärke 20 - Gesegnete Plattenrüstung"] = {
1252009,
},
["Belauscht"] = {
1254871,
},
["Ein Weilchen setzen..."] = {
1255950,
1255951,
1256875,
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
["Haltet stand"] = {
1257130,
},
["Daten gesammelt"] = {
1258478,
},
["Schwungvoller Hieb"] = {
1260650,
},
["Leylinie KC"] = {
1261770,
},
["Schattenheilung"] = {
1263350,
},
["DNT High Order"] = {
1263987,
},
["DNT Windshapers"] = {
1263988,
1266840,
},
["Zephras Finale Convo Trigger"] = {
1266349,
1266395,
1269436,
1269462,
},
["Zephras-Alvarion-Gespräch"] = {
1266644,
},
["Himmelssicht KC"] = {
1268659,
},
["Magie bannen"] = {
1270782,
1270784,
},
["Zephras-Windformer-Gespräch"] = {
1271573,
},
["Zephras-Hoher Orden-Gespräch"] = {
1271575,
},
["Göttliche Anmut"] = {
1277370,
1277371,
1277372,
1277374,
1277376,
1277377,
1277378,
},
["Verwirrender Lichtblitz"] = {
1277455,
},
["Notfallplan"] = {
1277456,
1277457,
1277458,
1277459,
1277460,
1277462,
1277463,
1277464,
1277465,
1277466,
1277467,
1277634,
1277638,
1277639,
1277640,
},
["Heiliger Zweck"] = {
1284536,
},
["(DNT) Blessing of Salvation - TEST RAID SPELL"] = {
1286251,
},
["(DNT) Blessing of Wisdom - TEST RAID SPELL"] = {
1286252,
},
["(DNT) Blessing of Might - TEST RAID SPELL"] = {
1286253,
},
["(DNT) Blessing of Kings - TEST RAID SPELL"] = {
1286254,
},
["(DNT) Prayer of Spirit - TEST RAID SPELL"] = {
1286257,
},
["Chakram"] = {
1288537,
},
["Erwischt!"] = {
1291920,
},
["Scharlachroter Wächter"] = {
1293670,
1293733,
},
["Erzürntes Licht"] = {
1293675,
},
["Rundschild des Schmerzschreiters"] = {
1293700,
},
["TEST Heal Self - Daves 1"] = {
1293973,
},
["Unermüdlichkeit"] = {
1294666,
},
["Refinanzierung"] = {
1295778,
},
["Blitzangebot"] = {
1295779,
},
["Machtwort: Angebot"] = {
1295780,
},
["Streitross der Verlassenen beschwören"] = {
1296534,
},
["Rituelle Reinigung"] = {
1297369,
},
["Zephras-Kultpläne-Gespräch"] = {
1297729,
},
["Essenz wiederherstellen"] = {
1298498,
},
["Heilungskoeffizient 1,0"] = {
1300664,
},
["Anmut der Sieben"] = {
1300891,
},
["Heilungskoeffizient über Zeit: 1,0"] = {
1300952,
},
["Gesegnet"] = {
1302375,
},
["Zurechtgewiesen"] = {
1302715,
},
["Giftgriffsäuberung"] = {
1308910,
},
["Heilige Präzision"] = {
1309957,
},
["Stimme der Wahrheit"] = {
1310897,
},
["Lichtwacht"] = {
1310909,
1310910,
1310911,
1310912,
1310914,
1311590,
1311591,
1311592,
1311593,
1311594,
1311595,
1311596,
1311597,
1311598,
1311599,
1311806,
},
["Wut des Lichts"] = {
1310927,
},
["Bollwerk des Templers"] = {
1311015,
},
["Gesegnetes Richturteil"] = {
1311077,
},
["Ungetümknochen"] = {
1315854,
},
["Passiver Schaden über Zeit"] = {
1315859,
},
["Rechtschaffene Empörung"] = {
1317271,
1317272,
},
["Anpassung der Kreatur-Zaubertrefferchance"] = {
1319206,
},
["Aura des Eifers"] = {
1319260,
},
["Anpassung des Kreatur-Tempos"] = {
1319446,
},
["Handschuhe der Heiligen Macht"] = {
1325229,
},
["Eid des Lichts"] = {
1328548,
},
["Heilige Bindung"] = {
1328570,
},
["Verkleidung entfernen"] = {
1285371,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
