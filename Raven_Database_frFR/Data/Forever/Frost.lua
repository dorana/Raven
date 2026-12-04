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
["Chaînes de glace"] = {
22744,
22745,
},
["Eclair de givre"] = {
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
406680,
},
["Cône de froid"] = {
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
["Nova de givre"] = {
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
["Armure de givre"] = {
168,
1283419,
12544,
12556,
15784,
18100,
},
["Invocation d'un squelette"] = {
261,
},
["Armure de glace"] = {
10219,
10220,
},
["Résistance au Feu"] = {
8185,
10534,
10535,
},
["Invocation d'un programmeur furieux"] = {
897,
},
["Résistance au Givre"] = {
4080,
27534,
28766,
},
["Piège givrant"] = {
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
["Gel"] = {
5276,
16350,
18763,
18798,
27868,
438720,
439939,
1306620,
},
["Gel III (proc)"] = {
2647,
},
["Souffle de givre"] = {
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
["Griffeglace"] = {
3130,
},
["Souffle glacial"] = {
3132,
1314794,
},
["Rugissement glacial"] = {
3143,
},
["Etreinte de glace"] = {
3145,
},
["Toucher glacial de Trelane"] = {
4320,
},
["Trigger Test (PT)"] = {
5103,
},
["Serrure de glace"] = {
5249,
22856,
},
["ImmuneSleep (JEFFTEST)"] = {
5306,
},
["Totem guérisseur"] = {
5394,
6375,
6377,
10462,
10463,
},
["Fracas de vagues"] = {
5403,
},
["Totem Fontaine de mana"] = {
5675,
10495,
10496,
10497,
},
["Transi"] = {
6136,
7321,
12484,
15850,
18101,
20005,
1323731,
},
["Gardien de givre"] = {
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
["Coup décisif"] = {
457191,
457612,
},
["Silence"] = {
1224125,
},
["Froid épouvantable"] = {
6873,
},
["Faible Eclair de givre"] = {
6949,
},
["Flèche de givre"] = {
6984,
6985,
12551,
18802,
29502,
407819,
},
["Protection contre le Givre"] = {
7236,
7237,
7238,
7240,
},
["Bulle d’eau"] = {
7383,
465196,
},
["GGOODMANTEST"] = {
7585,
},
["Arme de givre"] = {
8033,
8038,
10456,
16355,
16356,
461633,
},
["Attaque de givre"] = {
8034,
8037,
10458,
},
["Horion de givre"] = {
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
["Totem de résistance au Feu"] = {
8184,
10537,
10538,
},
["Eau pure"] = {
8384,
},
["Salve d'éclairs de givre"] = {
8398,
22643,
},
["Bénédiction de Brassenoire"] = {
8733,
},
["Gel mental"] = {
9178,
400731,
},
["Augmente les dégâts de givre de 16"] = {
9304,
},
["Augmente les dégâts de givre de 17"] = {
9305,
},
["Augmente les dégâts de givre de 19"] = {
9306,
},
["Augmente les dégâts de givre de 20"] = {
9307,
},
["Augmente les dégâts de givre de 21"] = {
9308,
},
["Maintien de givre"] = {
10017,
},
["Nova du Rat"] = {
10018,
},
["Zeste chimique"] = {
10253,
},
["Tempête de grêle"] = {
10734,
10737,
},
["Mécano-Glaceur inversé (passif)"] = {
10830,
},
["Vulnérable au givre"] = {
10868,
},
["Geyser"] = {
10987,
},
["Morsure de givre"] = {
11071,
},
["Glacial"] = {
11131,
},
["Glace perçante"] = {
11151,
},
["Canalisation du givre"] = {
11160,
},
["Froid hivernal"] = {
12579,
},
["Eclats de glace"] = {
11207,
},
["Trait de glace"] = {
11264,
15876,
15878,
467369,
467370,
467832,
},
["Barrière de glace"] = {
11426,
13031,
13032,
13033,
1213278,
},
["Geler sur place"] = {
11836,
},
["Bloc de glace"] = {
11958,
27619,
},
["Morsure du givre"] = {
12494,
},
["Toucher glacial"] = {
12529,
12531,
18146,
},
["Salve d’éclairs de givre"] = {
12737,
1220853,
1266642,
1289448,
},
["Projection aquatique"] = {
13586,
21790,
},
["Piège de givre"] = {
13809,
13810,
},
["Augmente les dégâts de givre de 29"] = {
13831,
},
["Trait de givre"] = {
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
["Vent glacial"] = {
15849,
},
["Cristalliser"] = {
1286050,
1290043,
1290044,
1293889,
},
["Totem de Vague de mana"] = {
16190,
17354,
17359,
},
["Attaque Arme de givre"] = {
16352,
16353,
},
["Gel instantané"] = {
16803,
},
["Tombeau de glace"] = {
16869,
},
["Griffe glaciale"] = {
17010,
17011,
},
["Augmente les dégâts de givre de 23"] = {
17889,
},
["Augmente les dégâts de givre de 24"] = {
17890,
},
["Augmente les dégâts de givre de 26"] = {
17891,
},
["Augmente les dégâts de givre de 27"] = {
17892,
},
["Augmente les dégâts de givre de 30"] = {
17893,
},
["Augmente les dégâts de givre de 31"] = {
17894,
},
["Augmente les dégâts de givre de 33"] = {
17895,
},
["Augmente les dégâts de givre de 34"] = {
17896,
},
["Augmente les dégâts de givre de 36"] = {
17897,
},
["Augmente les dégâts de givre de 37"] = {
17898,
},
["Augmente les dégâts de givre de 39"] = {
17899,
},
["Augmente les dégâts de givre de 40"] = {
17900,
},
["Augmente les dégâts de givre de 41"] = {
17901,
},
["Augmente les dégâts de givre de 43"] = {
17902,
},
["Augmente les dégâts de givre de 44"] = {
17903,
},
["Augmente les dégâts de givre de 46"] = {
17905,
},
["Augmente les dégâts de givre de 47"] = {
17906,
},
["Augmente les dégâts de givre de 49"] = {
17907,
},
["Augmente les dégâts de givre de 50"] = {
17908,
},
["Augmente les dégâts de givre de 51"] = {
17909,
},
["Augmente les dégâts de givre de 53"] = {
17910,
},
["Augmente les dégâts de givre de 54"] = {
17911,
},
["Coût en mana réduit - Givre"] = {
17914,
},
["Nova de gel"] = {
18099,
},
["Invocation d'un totem de glace"] = {
18975,
},
["Givre"] = {
18977,
1315396,
},
["Totem de glace"] = {
18978,
},
["Coût en mana des sorts de Givre réduit"] = {
20376,
},
["Tempête de mana"] = {
21097,
464629,
464630,
1327984,
1327987,
},
["Transir"] = {
21098,
28534,
28547,
1219357,
1308651,
1327989,
},
["Puissance de l'hiver"] = {
21930,
},
["Pouvoir d'espèce : Bleu"] = {
22290,
22559,
},
["Eclair de glace"] = {
22357,
28522,
28526,
31800,
},
["Remous"] = {
22419,
},
["Submersion"] = {
22420,
},
["Eau"] = {
22422,
},
["Nova de glace"] = {
22519,
},
["Hydrojet"] = {
22715,
22716,
},
["Affliction de l'espèce : bleu"] = {
23153,
23393,
},
["Marque de givre"] = {
23182,
23183,
23184,
},
["Aura de givre"] = {
23185,
23186,
28531,
348191,
1284376,
1284377,
},
["Brûlure de givre"] = {
23187,
23189,
},
["Totem guérisseur corrompu"] = {
23422,
},
["Energie glaciale"] = {
24405,
},
["Augmente les dégâts de Givre de 132"] = {
24666,
},
["Augmente les dégâts de Givre de 72"] = {
24667,
},
["Effroi de la Sanssaint"] = {
25022,
25023,
},
["Aura de la nature"] = {
25043,
},
["Tombeau de givre"] = {
367672,
467367,
467368,
},
["Gel Viscidus"] = {
25937,
},
["Solitude de l'Enigme"] = {
26132,
},
["Augmente les dégâts de givre de 56"] = {
26716,
},
["Augmente les dégâts de givre de 57"] = {
26717,
},
["Augmente les dégâts de givre de 59"] = {
26718,
},
["Augmente les dégâts de givre de 60"] = {
26719,
},
["Augmente les dégâts de givre de 61"] = {
26720,
},
["Augmente les dégâts de givre de 63"] = {
26721,
},
["Augmente les dégâts de givre de 64"] = {
26722,
},
["Augmente les dégâts de givre de 66"] = {
26723,
},
["Augmente les dégâts de givre de 67"] = {
26724,
},
["Augmente les dégâts de givre de 69"] = {
26725,
},
["Augmente les dégâts de givre de 70"] = {
26726,
},
["Augmente les dégâts du givre de 72"] = {
26727,
},
["Disparition du bloc de glace"] = {
28523,
30132,
},
["Invocation d'un bloc de glace"] = {
28535,
},
["Invocation d'un blizzard"] = {
28560,
28561,
},
["Copie d'Eclair de givre"] = {
29163,
},
["Debogage Sort de Givre"] = {
29607,
},
["Vous êtes un zombie !"] = {
43869,
},
["Mort de zombie"] = {
61454,
},
["Appel des éléments"] = {
66842,
},
["Appel des ancêtres"] = {
66843,
},
["Appel des esprits"] = {
66844,
},
["Éclair de givre"] = {
350025,
1283410,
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
["Souffle d’azur"] = {
366996,
366999,
367002,
367006,
},
["Trait d’azur"] = {
367729,
367735,
367739,
},
["Froid rampant"] = {
367740,
},
["Congelé"] = {
367741,
438721,
464650,
464658,
},
["Frost Tomb"] = {
369534,
},
["Javelot de glace"] = {
400640,
1240044,
1240045,
1240046,
1240047,
1312002,
},
["Doigts de givre"] = {
400647,
400669,
400670,
},
["Boule de feu !"] = {
400730,
},
["Éclair de givrefeu"] = {
401502,
1237312,
1237313,
},
["Mésaventure cryomantique"] = {
401956,
},
["Trait du chaos"] = {
403629,
},
["Tonneau chargé"] = {
403680,
403683,
404805,
404806,
},
["Frappe aquatique"] = {
403993,
404275,
},
["Éclair de givre supérieur"] = {
404316,
413698,
},
["Faisceau de bulles"] = {
404373,
405998,
405999,
413664,
413671,
1234675,
},
["Précipitations torrentielles"] = {
405953,
},
["Bulles de la marée"] = {
405688,
},
["Carapace aquatique"] = {
407014,
},
["Bulle instable"] = {
406985,
407010,
},
["Flèche givrante"] = {
407546,
407548,
407551,
407553,
407568,
1288845,
1288847,
1288850,
},
["Immunité à Flèche givrante"] = {
407812,
},
["Mésaventure cryomantique (Absorption de feu)"] = {
408916,
},
["Jaillissement de flots"] = {
411253,
411280,
},
["Éclair d’eau"] = {
412437,
1290978,
469371,
},
["Trait givre-sort"] = {
412532,
},
["Veines glaciales"] = {
425121,
429125,
},
["Préservation chronostatique"] = {
436516,
436517,
443369,
},
["Bloc de glace poli"] = {
425235,
},
["Goût du sang"] = {
426969,
},
["Bassin de purification"] = {
427750,
},
["Congélation"] = {
428739,
428917,
428920,
},
["Trait de bûcher"] = {
428878,
},
["Pointe mentale"] = {
431655,
},
["Jaillissement torrentiel"] = {
433254,
},
["L’arrivée de la tempête"] = {
433354,
433559,
},
["Refroidissement"] = {
435204,
469869,
},
["Démantèlement"] = {
435467,
442206,
},
["Protocole de défense : bye-bye"] = {
436534,
},
["Choc super-refroidi"] = {
438719,
439158,
439159,
},
["Décharge de liquide de refroidissement"] = {
438723,
},
["Mitraille gelée"] = {
438724,
439336,
},
["Orbe gelé"] = {
440802,
440804,
440809,
440813,
460651,
},
["Triple éclair"] = {
448573,
},
["Frappe décisive"] = {
455987,
455989,
461330,
},
["Piétinement de tonnerre"] = {
455991,
457614,
459290,
},
["Choc de croissant"] = {
455994,
457613,
461352,
},
["Sot"] = {
456401,
},
["Froid mordant"] = {
457534,
},
["Nova du Néant"] = {
460401,
},
["Domaine du duc"] = {
461113,
},
["Dévastation du Destructeur"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Jugement rapide"] = {
467530,
},
["Salve de givre"] = {
469056,
},
["Résistance au givre"] = {
1215510,
},
["Gel de Viscidus"] = {
1215737,
},
["Glaciation"] = {
1218345,
},
["Invocation d’un blizzard"] = {
1219351,
1219352,
1235263,
},
["Écrasement glacial"] = {
1219733,
},
["Rafale hurlante"] = {
1310514,
},
["Champ givrant"] = {
1220882,
1220885,
},
["Explosion givrante"] = {
1220886,
},
["Grêlon"] = {
1232770,
},
["Rugissement du tonnerre"] = {
1245154,
},
["Frigy"] = {
1252110,
},
["Frappe-tout"] = {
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
["Cristal de canalisation"] = {
1285982,
},
["Frisson mordant"] = {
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
["Frappe d’hydre"] = {
1292739,
},
["Lame glaciale"] = {
1294273,
},
["Armes givrées"] = {
1294274,
},
["Sabre givreffroi"] = {
1294940,
},
["Transissement"] = {
1296223,
1307019,
},
["Trancheuse glacelame"] = {
1298414,
},
["Lame de guerre de Caer Darrow"] = {
1298499,
},
["Emprise de noyade"] = {
1306224,
1306225,
},
["Cristallisation"] = {
1315286,
},
["Dégâts sur la durée passifs"] = {
1315859,
},
["Chances de toucher avec les sorts de la créature"] = {
1319206,
},
["Hâte de la créature"] = {
1319446,
},
["Totem de vague de mana"] = {
1325256,
},
["Puissance givrée"] = {
1326891,
},
["Invocation de compagnon aqueux"] = {
1267192,
},
["Salve d’éclairs d’eau"] = {
1282860,
},
["Déluge"] = {
1283239,
},
["Torrent"] = {
1283250,
},
["Gel d’eau"] = {
1290980,
1290983,
},
["Idiotie des arcanes"] = {
1301017,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
