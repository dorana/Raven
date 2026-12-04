local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Ventisca"] = {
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
["Cadenas de hielo"] = {
22744,
22745,
},
["Descarga de Escarcha"] = {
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
350025,
406680,
420526,
1213276,
1220854,
},
["Cono de frío"] = {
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
["Nova de Escarcha"] = {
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
},
["Armadura de Escarcha"] = {
168,
12544,
12556,
15784,
18100,
},
["Invocar esqueleto"] = {
261,
},
["Armadura de hielo"] = {
10219,
10220,
},
["Resistencia al Fuego"] = {
10534,
10535,
},
["Invocar al programador furioso"] = {
897,
},
["Trampa congelante"] = {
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
["Congelar"] = {
5276,
16350,
18763,
18798,
27868,
},
["PROC de Congelar III"] = {
2647,
},
["Aliento de Escarcha"] = {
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
},
["Garra de hielo"] = {
3130,
},
["Aliento escalofriante"] = {
3132,
1314794,
},
["Rugido glacial"] = {
3143,
},
["Trabazón helado"] = {
3145,
},
["Resistencia a la Escarcha"] = {
4080,
27534,
28766,
1215510,
},
["Toque gélido de Trelane"] = {
4320,
},
["Trigger Test (PT)"] = {
5103,
},
["Retén de hielo"] = {
5249,
22856,
},
["ImmuneSleep (JEFFTEST)"] = {
5306,
},
["Tótem Corriente de sanación"] = {
5394,
6375,
6377,
10462,
10463,
},
["Colisión de olas"] = {
5403,
},
["Tótem Fuente de maná"] = {
5675,
10495,
10496,
10497,
},
["Enfriado"] = {
6136,
7321,
15850,
18101,
20005,
1323731,
},
["Resguardo contra la Escarcha"] = {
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
["Golpe decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Silencio"] = {
1224125,
},
["Escalofrío hediondo"] = {
6873,
},
["Descarga débil de hielo"] = {
6949,
},
["Disparo de Escarcha"] = {
6984,
6985,
12551,
18802,
},
["Protección contra la Escarcha"] = {
7236,
7237,
7238,
7240,
},
["Burbuja de agua"] = {
7383,
465196,
},
["GGOODMANTEST"] = {
7585,
},
["Arma Estigma de Escarcha"] = {
8033,
8038,
10456,
16355,
16356,
461633,
},
["Ataque Estigma de Escarcha"] = {
8034,
8037,
10458,
16352,
16353,
},
["Choque de Escarcha"] = {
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
},
["Tótem de resistencia al fuego"] = {
8184,
},
["Resistencia al fuego"] = {
8185,
},
["Agua pura"] = {
8384,
},
["Salva de descarga de Escarcha"] = {
8398,
22643,
1220853,
},
["Bendición de Brazanegra"] = {
8733,
},
["Congelación cerebral"] = {
9178,
400731,
},
["Aumentar daño por Escarcha 16"] = {
9304,
},
["Aumentar daño por Escarcha 17"] = {
9305,
},
["Aumentar daño por Escarcha 19"] = {
9306,
},
["Aumentar daño por Escarcha 20"] = {
9307,
},
["Aumentar daño por Escarcha 21"] = {
9308,
},
["Retención de Escarcha"] = {
10017,
},
["Nova de rata"] = {
10018,
},
["Corteza química"] = {
10253,
},
["Tótem de resistencia al Fuego"] = {
10537,
10538,
},
["Granizo"] = {
10734,
10737,
1232770,
},
["Reversión a caminaescarcha mecanizado Pasivo"] = {
10830,
},
["Vulnerable a la Escarcha"] = {
10868,
},
["Géiser"] = {
10987,
},
["Congelamiento"] = {
11071,
12494,
439939,
},
["Candelizo"] = {
11131,
},
["Hielo penetrante"] = {
11151,
},
["Canalización de Escarcha"] = {
11160,
},
["Escalofrío invernal"] = {
12579,
},
["Fragmentos de hielo"] = {
11207,
},
["Explosión de hielo"] = {
11264,
15876,
15878,
467369,
467370,
467832,
},
["Barrera de hielo"] = {
11426,
13031,
13032,
13033,
1213278,
},
["Solidificación gélida"] = {
11836,
},
["Bloque de hielo"] = {
11958,
27619,
},
["Helado"] = {
12484,
1296223,
1307019,
},
["Toque escalofriante"] = {
12529,
12531,
18146,
},
["Salva de descarga de escarcha"] = {
12737,
1266642,
1289448,
},
["Aspersión"] = {
13586,
21790,
},
["Trampa de escarcha"] = {
13809,
},
["Trampa de Escarcha"] = {
13810,
},
["Aumentar daño por Escarcha 29"] = {
13831,
},
["Explosión de Escarcha"] = {
14105,
18085,
29879,
},
["OLDFrost Trap Effect"] = {
14207,
},
["Viento de escalofríos"] = {
15849,
},
["Cristalizar"] = {
1286050,
1290043,
1290044,
1293889,
1315286,
},
["Tótem Marea de maná"] = {
16190,
17354,
17359,
1325256,
},
["Congelación apresurada"] = {
16803,
},
["Tumba de hielo"] = {
16869,
},
["Garra congelante"] = {
17010,
17011,
},
["Aumentar daño por Escarcha 23"] = {
17889,
},
["Aumentar daño por Escarcha 24"] = {
17890,
},
["Aumentar daño por Escarcha 26"] = {
17891,
},
["Aumentar daño por Escarcha 27"] = {
17892,
},
["Aumentar daño por Escarcha 30"] = {
17893,
},
["Aumentar daño por Escarcha 31"] = {
17894,
},
["Aumentar daño por Escarcha 33"] = {
17895,
},
["Aumentar daño por Escarcha 34"] = {
17896,
},
["Aumentar daño por Escarcha 36"] = {
17897,
},
["Aumentar daño por Escarcha 37"] = {
17898,
},
["Aumentar daño por Escarcha 39"] = {
17899,
},
["Aumentar daño por Escarcha 40"] = {
17900,
},
["Aumentar daño por Escarcha 41"] = {
17901,
},
["Aumentar daño por Escarcha 43"] = {
17902,
},
["Aumentar daño por Escarcha 44"] = {
17903,
},
["Aumentar daño por Escarcha 46"] = {
17905,
},
["Aumentar daño por Escarcha 47"] = {
17906,
},
["Aumentar daño por Escarcha 49"] = {
17907,
},
["Aumentar daño por Escarcha 50"] = {
17908,
},
["Aumentar daño por Escarcha 51"] = {
17909,
},
["Aumentar daño por Escarcha 53"] = {
17910,
},
["Aumentar daño por Escarcha 54"] = {
17911,
},
["Disminuir costo de maná: Escarcha"] = {
17914,
},
["Nova de escalofrío"] = {
18099,
},
["Invocar tótem de hielo"] = {
18975,
},
["Escarcha"] = {
18977,
1252110,
1315396,
},
["Tótem de hielo"] = {
18978,
},
["Reducción de costo por Escarcha"] = {
20376,
},
["Tormenta de maná"] = {
21097,
464629,
464630,
1327984,
1327987,
},
["Escalofrío"] = {
21098,
28534,
28547,
1219357,
1308651,
1327989,
},
["Poderío invernal"] = {
21930,
},
["Poder del linaje: azul"] = {
22290,
22559,
},
["Descarga de hielo"] = {
22357,
28522,
28526,
31800,
},
["Mareas Vivas"] = {
22419,
},
["Inmersión"] = {
22420,
},
["Agua"] = {
22422,
},
["Nova de hielo"] = {
22519,
},
["Hidropropulsión"] = {
22715,
22716,
},
["Aflicción del linaje: azul"] = {
23153,
23393,
},
["Marca de Escarcha"] = {
23182,
23183,
23184,
},
["Aura de Escarcha"] = {
23185,
23186,
28531,
348191,
},
["Quemadura de Escarcha"] = {
23187,
23189,
},
["Tótem Corriente de sanación corrupto"] = {
23422,
},
["Energía helada"] = {
24405,
},
["Aumentar daño por Escarcha 132"] = {
24666,
},
["Aumentar daño por Escarcha 72"] = {
24667,
26727,
},
["Miedo de Halloween"] = {
25022,
25023,
},
["Aura de la Naturaleza"] = {
25043,
},
["Tumba de Escarcha"] = {
367672,
467367,
467368,
},
["Congelación víscida"] = {
25937,
},
["Pisotón de trueno"] = {
455991,
457614,
459290,
},
["Soledad del enigma"] = {
26132,
},
["Aumentar daño por Escarcha 56"] = {
26716,
},
["Aumentar daño por Escarcha 57"] = {
26717,
},
["Aumentar daño por Escarcha 59"] = {
26718,
},
["Aumentar daño por Escarcha 60"] = {
26719,
},
["Aumentar daño por Escarcha 61"] = {
26720,
},
["Aumentar daño por Escarcha 63"] = {
26721,
},
["Aumentar daño por Escarcha 64"] = {
26722,
},
["Aumentar daño por Escarcha 66"] = {
26723,
},
["Aumentar daño por Escarcha 67"] = {
26724,
},
["Aumentar daño por Escarcha 69"] = {
26725,
},
["Aumentar daño por Escarcha 70"] = {
26726,
},
["Desaparición de bloque de hielo"] = {
28523,
30132,
},
["Invocar bloque de hielo"] = {
28535,
},
["Invocar a Ventisca"] = {
28560,
28561,
1219351,
1219352,
1235263,
},
["Copy of Frostbolt"] = {
29163,
},
["Flecha de Escarcha"] = {
29502,
407819,
},
["Debug Hechizo de Escarcha"] = {
29607,
},
["¡Eres un zombi!"] = {
43869,
},
["Muerte de zombi"] = {
61454,
},
["Llamada de los elementos"] = {
66842,
},
["Llamada de los ancestros"] = {
66843,
},
["Llamada de los espíritus"] = {
66844,
},
["Aliento azur"] = {
366996,
366999,
367002,
367006,
},
["Descarga azur"] = {
367729,
367735,
367739,
},
["Escalofrío espeluznante"] = {
367740,
},
["Congelado"] = {
367741,
438721,
457534,
464650,
464658,
1306620,
},
["Frost Tomb"] = {
369534,
},
["Lanza de hielo"] = {
400640,
1240044,
1240045,
1240046,
1240047,
1312002,
},
["Dedos de Escarcha"] = {
400647,
400669,
400670,
},
["¡Bola de Fuego!"] = {
400730,
},
["Descarga de Pirofrío"] = {
401502,
},
["Traspié criomántico"] = {
401956,
},
["Descarga de caos"] = {
403629,
},
["Carga de profundidad"] = {
403680,
403683,
404805,
404806,
},
["Golpe acuático"] = {
403993,
404275,
},
["Descarga de Escarcha mayor"] = {
404316,
413698,
},
["Haz de burbujas"] = {
404373,
405998,
405999,
413664,
413671,
1234675,
},
["Diluvio torrencial"] = {
405953,
},
["Marea de burbujas"] = {
405688,
},
["Protección acuática"] = {
407014,
},
["Burbuja inestable"] = {
406985,
407010,
},
["Flecha congelante"] = {
407546,
407548,
407551,
407553,
407568,
1288845,
1288847,
1288850,
},
["Inmunidad a Flecha congelante"] = {
407812,
},
["Traspié criomántico (Absorción de Fuego)"] = {
408916,
},
["Ráfaga de marea"] = {
411253,
411280,
},
["Descarga acuática"] = {
412437,
1290978,
469371,
},
["Descarga de fríoarcano"] = {
412532,
},
["Venas heladas"] = {
425121,
429125,
},
["Preservación cronoestática"] = {
436516,
436517,
443369,
},
["Bloque de hielo pulido"] = {
425235,
},
["Gusto por la sangre"] = {
426969,
},
["Charco purificador"] = {
427750,
},
["Congelación profunda"] = {
428739,
428917,
428920,
},
["Descarga de fuego fardo"] = {
428878,
},
["Púa mental"] = {
431655,
},
["Ráfaga torrencial"] = {
433254,
},
["Llegada de la tormenta"] = {
433354,
433559,
},
["Enfriándose"] = {
435204,
469869,
},
["Desguarnecer"] = {
435467,
442206,
},
["Protocolo de defensa: Adiós"] = {
436534,
},
["Machaque superenfriado"] = {
438719,
439158,
439159,
},
["Congelándose"] = {
438720,
},
["Descarga de refrigerante"] = {
438723,
},
["Metralla congelada"] = {
438724,
439336,
},
["Orbe congelado"] = {
440802,
440804,
440809,
440813,
460651,
},
["Triple descarga"] = {
448573,
},
["Machaque creciente"] = {
455994,
457613,
461352,
},
["Insensato"] = {
456401,
},
["Devastación del destructor"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nova abisal"] = {
460401,
},
["Dominio del duque"] = {
461113,
},
["Sentencia veloz"] = {
467530,
},
["Salva de escarcha"] = {
469056,
},
["Congelación de Viscidus"] = {
1215737,
},
["Helar"] = {
1218345,
},
["Estrellamiento glacial"] = {
1219733,
},
["Explosión aullante"] = {
1310514,
},
["Campo de congelamiento"] = {
1220882,
1220885,
},
["Ráfaga helada"] = {
1220886,
},
["Descarga de pirofrío"] = {
1237312,
1237313,
},
["Descarga de escarcha"] = {
1244970,
1283410,
1248148,
1303226,
1283420,
1300715,
1310353,
},
["Rugido del trueno"] = {
1245154,
},
["Choque de escarcha"] = {
1248001,
},
["Barridazo"] = {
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
["Aliento de escarcha"] = {
1266641,
1327657,
},
["Aura de escarcha"] = {
1284376,
1284377,
},
["Cristal de canalización"] = {
1285982,
},
["Escalofrío cortante"] = {
1289375,
1294488,
1294498,
},
["Nova de escarcha"] = {
1289447,
1300716,
1301016,
1310354,
},
["Crystallize Trigger"] = {
1290045,
},
["Revitalization Trigger"] = {
1290046,
},
["Ataque de hidra"] = {
1292739,
},
["Explosión de escarcha"] = {
1326053,
1326054,
1326055,
},
["Hoja escalofriante"] = {
1294273,
},
["Armamentos escarchados"] = {
1294274,
},
["Sable congelespanto"] = {
1294940,
},
["Rebanadora de hoja de hielo"] = {
1298414,
},
["Hoja de guerra de Castel Darrow"] = {
1298499,
},
["Agarre asfixiante"] = {
1306224,
1306225,
},
["Daño con el tiempo pasivo"] = {
1315859,
},
["Mod de probabilidad de golpe con hechizos de criatura"] = {
1319206,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Poder gélido"] = {
1326891,
},
["Invocar compañero acuático"] = {
1267192,
},
["Salva de descarga acuática"] = {
1282860,
},
["Inundación"] = {
1283239,
},
["Empapar"] = {
1283250,
},
["Armadura de escarcha"] = {
1283419,
},
["Congelar agua"] = {
1290980,
1290983,
},
["Idiotez arcana"] = {
1301017,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
