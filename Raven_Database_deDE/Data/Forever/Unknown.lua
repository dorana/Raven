local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Wasserwandeln"] = {
1221095,
},
["Beschwören"] = {
1278940,
},
["Entkräften"] = {
1286040,
},
["Kanonenfeuer"] = {
1233831,
},
["Zerreißendes Spalten"] = {
446666,
},
["Absitzschlag"] = {
1225051,
1225096,
1225098,
},
[""] = {
27997,
32837,
32980,
32981,
34320,
34584,
37214,
37655,
38334,
39440,
243798,
243809,
245186,
},
["Ihr seid ein...! (Haupt)"] = {
47912,
},
["Ihr seid ein...! (Effekte3)"] = {
48050,
},
["Aura des Heilers"] = {
48200,
},
["Infektion heilen"] = {
48309,
},
["Schlachtzugsmarkierung 1"] = {
84996,
},
["Schlachtzugsmarkierung 2"] = {
84997,
},
["Schlachtzugsmarkierung 3"] = {
84998,
},
["Schlachtzugsmarkierung 4"] = {
84999,
},
["Schlachtzugsmarkierung 5"] = {
85000,
},
["Schlachtzugsmarkierung 6"] = {
171555,
},
["Schlachtzugsmarkierung 7"] = {
171556,
},
["Schlachtzugsmarkierung 8"] = {
171557,
},
["Statische Aufladung"] = {
366719,
},
["Feuer"] = {
1309784,
},
["Echter Klon"] = {
370142,
},
["Auslöser für Bonusschwierigkeit in AQ40 verschwinden lassen"] = {
370205,
},
["Immunisierungsgürtel"] = {
398115,
},
["Wounded Adventurer Periodic Dummy"] = {
410169,
},
["Kriegsmaschine - Wuteffekt"] = {
413302,
},
["Loaaltar"] = {
417192,
},
["Altar des Lichts"] = {
417856,
},
["Helfende Hand geöffnet"] = {
420879,
},
["Ketzerischer Götze"] = {
421239,
},
["Schädelgeode öffnen"] = {
421478,
},
["Gleichgewicht"] = {
423212,
},
["Kugel zerschmettern"] = {
423558,
},
["Alonsos Bedrohungsverringerung"] = {
424019,
},
["Trefft Eure Wahl"] = {
424553,
},
["Geheimnisvoller Reisender"] = {
428658,
},
["[DNT] S03 - Rogue 35 Quest - Remove Quest Items"] = {
427931,
},
["[DNT] Summon Gharrik"] = {
428606,
},
["[DNT] S03 - 40 - Hunter 40 Quest - Remove Quest Items"] = {
428687,
},
["Tims Testzauber, visuell"] = {
429953,
},
["Flugversicherung"] = {
431060,
},
["Panzerdurchschlag"] = {
431266,
},
["[DNT] Summer Sapling"] = {
433094,
},
["[DNT] Spring Sapling"] = {
433095,
},
["[DNT] Fall Sapling"] = {
433096,
},
["[DNT] Winter Sapling"] = {
433097,
},
["Schritt abgeschlossen"] = {
434833,
434834,
434835,
},
["Schattenritual der Opferung"] = {
434943,
},
["Complete Harold Riggs Tracking Quest (DNT)"] = {
436419,
},
["Complete Nat Pagle Tracking Quest (DNT)"] = {
436425,
},
["Beute"] = {
436431,
},
["Strahlungsleck"] = {
438728,
},
["[DNT] - Radiation Cloud Visual"] = {
439581,
},
["Blutritual"] = {
446660,
446662,
},
["Test - Talent 'Duell' - Gruppe 1 aktivieren"] = {
445462,
},
["Test - Talent 'Duell' - Gruppe 2 aktivieren"] = {
445463,
},
["Feuerfeld"] = {
445578,
469623,
},
["Teures Erwecken"] = {
445868,
},
["Anmut des Träumers"] = {
445871,
},
["[DNT] Vine Open"] = {
445985,
},
["[DNT] Animated Flame Spawn"] = {
446420,
},
["Blutmacht"] = {
446667,
},
["Aderschlitzer"] = {
446668,
},
["Klaffende Wunden"] = {
446670,
},
["Blutgehorsam"] = {
446671,
},
["Blutwahnsinniges Sprinten"] = {
446673,
},
["[DNT] Morphaz Death Phase"] = {
446898,
},
["[DNT] Nightmare Vines - Spawn Visual Dummy Spell"] = {
447106,
},
["Schrein des Beobachters"] = {
449005,
},
["Traumumwandler"] = {
449200,
},
["Feurige Stärke"] = {
449932,
},
["[DNT] Beatdown"] = {
453343,
453344,
},
["Zotl beschwören"] = {
458987,
},
["Geistersturm"] = {
460249,
},
["Flamme herbeizaubern"] = {
462619,
},
["Asche und Glut"] = {
460894,
},
["Glimmende Fesseln"] = {
461020,
},
["Versengende Fesseln"] = {
461057,
461058,
},
["Magmalache"] = {
461138,
},
["Götze der Schächtung (Bär)"] = {
461305,
},
["Götze des Hains"] = {
461307,
},
["Siopi beschwören"] = {
463365,
},
["[DNT] Complete Syndicate Gossip"] = {
464645,
},
["Bis zum Kern geschmolzen"] = {
465404,
},
["Estelenn beschwören"] = {
466072,
},
["Estelenn verschwinden lassen"] = {
467030,
},
["Rolle!"] = {
468598,
},
["Dämonische Zerstörung"] = {
1219267,
1219269,
},
["Silithidflitzer"] = {
468751,
},
["Silithidflitzer verschwinden lassen"] = {
469023,
},
["DNT"] = {
470124,
470856,
},
["Säureausdünstungen"] = {
1215498,
},
["Brennende Leitung"] = {
1218499,
},
["Steuerung"] = {
1219670,
},
["Illusion der Folter"] = {
1221135,
},
["Portal"] = {
1232227,
1232232,
1242069,
1303218,
},
["[DNT] Spider Webs"] = {
1221137,
},
["[DNT] Aprentice Death"] = {
1221331,
},
["Unterworfen"] = {
1221379,
1223716,
},
["Militärviertel ermächtigen"] = {
1221448,
1221451,
},
["Konstruktviertel ermächtigen"] = {
1221455,
1221456,
},
["Arachnidenviertel ermächtigen"] = {
1221465,
},
["Seuchenviertel ermächtigen"] = {
1221469,
1221470,
},
["Informiert"] = {
1223974,
},
["Befreit!"] = {
1223982,
},
["Begebt Euch in den Smaragdgrünen Traum"] = {
1224067,
},
["Ruinen nahe Xavian"] = {
1224102,
},
["Einäscherung"] = {
1228083,
},
["Geschmolzener Überrest"] = {
1231001,
},
["En garde!"] = {
1231266,
},
["Verwirrung"] = {
1231657,
1231662,
1231663,
},
["[DNT] Portal"] = {
1235104,
},
["Vom Licht verschmäht"] = {
1240329,
},
["Kiste befüllen"] = {
1308117,
},
["DNT Kill Credit"] = {
1248187,
1282185,
1288184,
},
["Finsternislandung"] = {
1250535,
},
["Elementares Lagerfeuergebiet"] = {
1251381,
},
["Kopfkratzergebiet"] = {
1253106,
},
["(DNT) Coin Area Trigger"] = {
1254358,
1254360,
1254362,
1254364,
1254365,
1254368,
1254369,
1254372,
1254375,
},
["Verstreutes Mana"] = {
1259125,
},
["Aggrozone"] = {
1260041,
},
["Eyes Test [DNT]"] = {
1264419,
},
["Mod Scale 90-110%"] = {
1264628,
},
["Assimilierung"] = {
1269526,
},
["[DNT] Dummy Gossip Spell"] = {
1286504,
},
["Felswurf"] = {
1289277,
},
["Break All Equipment"] = {
1290202,
},
["Vermächtnisrufbelohnung"] = {
1293107,
1324722,
},
["Schwarzes Loch"] = {
1293990,
},
["Test Spell"] = {
1295286,
},
["Tooltip-Hinweis für Streiftreffer"] = {
1302929,
},
["[DNT] Tarantula Egg Quest Credit"] = {
1309544,
},
["Flammenbrechertalisman"] = {
1309678,
},
["Legacy Reputation Reward (Hardcore placeholder)"] = {
1316990,
},
["[DNT] Disarm"] = {
1323995,
},
["Umbralsog"] = {
1331006,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
