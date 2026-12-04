local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Abandonar"] = {
118266,
119069,
121971,
217388,
218024,
229898,
229921,
237082,
244753,
247473,
256159,
261941,
263068,
270440,
301903,
305283,
320849,
344491,
363512,
363513,
363862,
363863,
365525,
365526,
366630,
366637,
367566,
387078,
407845,
440945,
447223,
460640,
470340,
470341,
471000,
472431,
1217012,
1221147,
1221205,
1221206,
1241919,
1260278,
1271306,
1271990,
1281871,
1293954,
1295829,
},
["Pérdida de capacidad de atención"] = {
118269,
},
["Polvo de bebedizo"] = {
118270,
},
["El aroma del bebedizo"] = {
118272,
118278,
},
["Capacidad de atención perdida"] = {
118274,
},
["Grandy"] = {
118276,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["Pelea de agua"] = {
118279,
},
["Elemental de fuego primigenio"] = {
118291,
383421,
},
["Invocar mascota de duelo"] = {
118301,
},
["Energía radiante"] = {
118310,
118313,
118992,
122741,
352386,
352394,
},
["Escudo mogu"] = {
118314,
121242,
},
["Quest - North Fissure Kill Credit"] = {
118315,
},
["Quest - East Fissure Kill Credit"] = {
118317,
},
["Quest - South Fissure Kill Credit"] = {
118318,
},
["Inactive Visual Freeze"] = {
118319,
},
["Elemental de tierra primigenio"] = {
118323,
},
["Armonía"] = {
118329,
118332,
128182,
},
["Colocar tótem de armonía"] = {
118330,
118527,
},
["Vientos favorables"] = {
118331,
198369,
198370,
396927,
},
["Dancing Steel (DND)"] = {
118333,
},
["Susurro al viento"] = {
118336,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker"] = {
118341,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Despawn Summons"] = {
118344,
},
["Senda del viento"] = {
118346,
},
["Barril trasero de maestro cervecero"] = {
118348,
},
["Ráfaga de odio"] = {
118349,
124257,
},
["Infusión armónica"] = {
118351,
},
["Snow Boulder to Bounce"] = {
118352,
},
["Emboscada presta"] = {
118353,
118355,
},
["Whisperwind Periodic"] = {
118354,
},
["Snow Boulder Generator Visual"] = {
118356,
},
["Quest - Unsettled Spirit - Kill Credit"] = {
118362,
},
["Snow Boulder to End"] = {
118363,
},
["Quest - Father and Son Reunion - Summon Wu-Peng"] = {
118364,
},
["Energizar 1/s"] = {
118365,
},
["Quest - Fall of Shai Hu - Unit Frame"] = {
118366,
},
["Golpe de cien zarpas"] = {
118367,
118368,
},
["Degollar"] = {
118370,
345321,
},
["Marca de aroma"] = {
118383,
},
["Golpe ágil"] = {
118385,
128238,
141190,
141199,
246121,
246180,
},
["Inversión: Escudo succionador"] = {
118386,
118389,
118464,
118465,
118471,
},
["Tripa de hierro"] = {
118387,
},
["Bloqueo de barriga"] = {
118388,
},
["Summon Sha Precast"] = {
118392,
118508,
118971,
119005,
},
["Invocar sha"] = {
118393,
118422,
118970,
134439,
398296,
398298,
},
["Invocar cordero díscolo"] = {
118394,
},
["Out of Bounds -> Jade Forest (Alliance)"] = {
118396,
},
["Out of Bounds -> Jade Forest (Horde)"] = {
118398,
},
["Escapar de garras"] = {
118400,
},
["Boogaloo Boom"] = {
118401,
140890,
},
["Lanzar bum bum"] = {
118402,
140891,
},
["¡Bombas, bombas!"] = {
118403,
140894,
},
["Consumido por el odio"] = {
118406,
127470,
128813,
},
["Cría de castor"] = {
118413,
},
["Espinete"] = {
118414,
},
["Cachorro de mapache"] = {
118417,
},
["Zancudo acuático diminuto"] = {
118418,
},
["Cachorro de nutria"] = {
118419,
},
["Buscar tanques"] = {
118423,
},
["Core Beam"] = {
118430,
},
["Potenciamiento enfurecido"] = {
118431,
},
["Mochila hozen Bocarda"] = {
118432,
140895,
},
["Primer golpe"] = {
118434,
325069,
325381,
330681,
330783,
},
["Caja bum"] = {
118436,
140930,
},
["Cosmetic - Shadow Nova"] = {
118437,
159167,
},
["Vientos congelantes"] = {
118438,
118441,
136260,
192033,
192037,
192038,
192052,
327364,
327478,
375654,
382103,
382106,
1216953,
1247554,
},
["Seething Hatred Guardian Aura"] = {
118439,
},
["Bum bum en caja"] = {
118440,
},
["Urn Breaking Dust Cloud"] = {
118445,
},
["Invocar a Lho-Pa"] = {
118447,
},
["Quest - Kun-Lai Summit - Shai Hu Kill Credit"] = {
118453,
},
["Bendición de la Gran Madre"] = {
118454,
},
["Destino final"] = {
118469,
},
["Reiniciar motor"] = {
118476,
},
["Energizar vara"] = {
118484,
118487,
118492,
118684,
118761,
118904,
},
["Phase Transition (Spear)"] = {
118485,
},
["Phase Transition (Staff)"] = {
118486,
},
["Vara de activación"] = {
118488,
},
["Deseo pedido"] = {
118496,
},
["Destello de moneda"] = {
118498,
},
["Giro de Vara Enzarzada"] = {
118502,
},
["Descenso de la muerte"] = {
118505,
126743,
126744,
142232,
142263,
142264,
142265,
144126,
144208,
144210,
147010,
152150,
156327,
156527,
160156,
160157,
163786,
164061,
173021,
173022,
175245,
175246,
175247,
178070,
178153,
178236,
215212,
269512,
269513,
283019,
311767,
311774,
1216709,
1216734,
1216735,
1216743,
1216747,
1244098,
},
["Inspiración de sha"] = {
118507,
},
["Ojo malvado"] = {
118509,
118510,
161940,
1264005,
1276730,
},
["Cannoneer Spawn"] = {
118511,
},
["Embate de bastón"] = {
118512,
},
["Golpe petrificador"] = {
118514,
},
["Mogu Ghost Cosmetic"] = {
118516,
134090,
},
["Escupir seda"] = {
118518,
129916,
},
["Trampa de seda"] = {
118519,
439208,
448111,
448116,
448250,
1226721,
},
["Kill Credit - Kang Bramblestaff"] = {
118520,
},
["Poseído por la ira"] = {
118521,
118775,
118987,
121154,
131901,
},
["Explosión elemental: Golpe crítico"] = {
118522,
},
["Colisión de ira"] = {
118525,
},
["Bloque de piedra"] = {
118529,
177626,
196161,
204899,
204905,
313762,
313763,
313765,
},
["Descarga de espíritu"] = {
118530,
121224,
136509,
151253,
154450,
294453,
322767,
323057,
326319,
341084,
348020,
417310,
1216135,
1270408,
1299464,
1299465,
},
["Tajo infectado"] = {
118532,
},
["Celestial Boss Status Checker"] = {
118534,
118536,
},
["Erupción de sha"] = {
118535,
118537,
118626,
118629,
130061,
130062,
130063,
130065,
130066,
130069,
133558,
133559,
133566,
133567,
133570,
135300,
395869,
397503,
},
["Choque y terror"] = {
118538,
118539,
129434,
},
["Invocar al Sha del odio"] = {
118543,
},
["Golpe de pánico"] = {
118544,
},
["Blessing of the Inkgill Cosmetic"] = {
118545,
},
["Serpent Wave Summon (N)"] = {
118549,
},
["Battle Keg"] = {
118550,
131732,
},
["Serpent Wave Summon"] = {
118551,
},
["Carne en piedra"] = {
118552,
127249,
129782,
203685,
250499,
300722,
309055,
314587,
314589,
314591,
319602,
319603,
327411,
328206,
},
["Cola azotadora"] = {
118555,
130781,
196287,
232297,
275341,
383722,
1299461,
},
["Paz"] = {
118559,
},
["El doble disparo"] = {
118561,
},
["Corriente de vida"] = {
118564,
118566,
},
["General Trigger to Shen-zin Su + Talk Anim 1"] = {
118571,
},
["General Trigger to Shen-zin Su + Turn Head"] = {
118572,
},
["Salto con resorte"] = {
118578,
118579,
},
["Portal de espíritu"] = {
118581,
118661,
},
["Mirada fija"] = {
118582,
118583,
352535,
},
["Kill Credit - Brewmaster Chani"] = {
118588,
},
["Quest - The Fall of Shai Xu - Summon Shai Hu"] = {
118589,
},
["Water Cosmetic"] = {
118595,
},
["Protección de Zian"] = {
118596,
},
["¡Uh!"] = {
118597,
},
["Lanzar cultivos"] = {
118602,
},
["Kill Credit - The Streetfighter"] = {
118603,
},
["Medallón de encarnación de niebla"] = {
118606,
118616,
},
["Medallón de Puntazul"] = {
118607,
118617,
},
["Medallón de nutria"] = {
118608,
118618,
},
["Medallón de aplastador"] = {
118609,
118619,
},
["Medallón de cantante del claro"] = {
118610,
118620,
},
["Talla de engendro de seda"] = {
118611,
118621,
},
["Emblema de archivista"] = {
118612,
118622,
},
["Pluma de pescador de carpas"] = {
118613,
118623,
},
["Pluma de punzador del claro"] = {
118614,
118624,
},
["Ídolo de cazadora de la jungla"] = {
118615,
118625,
},
["Reanimar guardia imperial"] = {
118628,
},
["Aceite de Curaliss"] = {
118630,
118631,
},
["Bañado en ira"] = {
118633,
},
["Pócima de la selva"] = {
118634,
},
["Escudo de cólera"] = {
118638,
},
["Esfera de sanación de Ashyo el Astuto"] = {
118639,
118640,
},
["Kill Credit - Ken-Ken"] = {
118641,
},
["Ruthers Aura"] = {
118642,
},
["Desenfreno de Ken-Ken"] = {
118644,
118645,
},
["Agarrar oponente"] = {
118647,
},
["¡A la esquina!"] = {
118648,
},
["¡Agarrado!"] = {
118649,
},
["Crecimiento gigante: 500%"] = {
118652,
141920,
},
["Forcecast Body Slam"] = {
118653,
},
["¡Al suelo!"] = {
118654,
},
["Lanzar explosión de perla"] = {
118659,
},
["Revirarse"] = {
118663,
},
["Lanzamiento de naba"] = {
118667,
},
["Reiniciar varas"] = {
118668,
},
["Lanzar las provisiones"] = {
118671,
118673,
},
["Fase 1"] = {
118677,
1227401,
},
["Dañar discípulo de Tian"] = {
118678,
},
["Honrar santuario"] = {
118680,
},
["¡Objeto desconocido!"] = {
118681,
},
["¡Con un par de pies!"] = {
118682,
},
["Cola con resorte"] = {
118686,
},
["El cubo refrescante"] = {
118687,
},
["¡Arañazo!"] = {
118693,
},
["Agua purificada"] = {
118714,
},
["Tromba rabiosa"] = {
118715,
118736,
212166,
212179,
394604,
394606,
395612,
},
["Fase 3"] = {
118716,
1225222,
},
["Cometa pandaren"] = {
118737,
130985,
247124,
283673,
},
["Saltos frenéticos"] = {
118748,
118749,
},
["Medallón del bosque desvaído"] = {
118750,
118762,
},
["Emblema del bosque desvaído"] = {
118751,
118763,
},
["Medalla del bosque desvaído"] = {
118752,
118764,
},
["Insignia del bosque desvaído"] = {
118753,
118765,
},
["Distintivo del bosque desvaído"] = {
118754,
118766,
},
["Montar en caravana"] = {
118767,
},
["Sartenazo"] = {
118781,
},
["Troll Scene - Resurrecting Thunder God"] = {
118786,
},
["Ráfaga de resina"] = {
118787,
},
["Eyectar pasajeros 1-4"] = {
118792,
},
["Vara de activación retrasada"] = {
118794,
119497,
},
["Residuo de resina"] = {
118795,
},
["Achievement Complete"] = {
118797,
},
["Objetos creados"] = {
118812,
},
["Soplo de polen"] = {
118819,
},
["Centrifugadora"] = {
118823,
118851,
},
["Activate Focus Cosmetic"] = {
118853,
118896,
118898,
},
["Pata de Cola Saltarina de la suerte"] = {
118866,
118876,
},
["Hoja de maicillo"] = {
118867,
118877,
},
["Cola de zorro sombrío"] = {
118868,
118878,
},
["Cuerno de mushan"] = {
118869,
118879,
},
["Diente de Colmilargo"] = {
118870,
118880,
},
["Ala de engendro de seda"] = {
118871,
118881,
},
["Pluma de halcón de la llanura"] = {
118872,
118882,
},
["Pata de \"conejo\" de la suerte"] = {
118873,
118883,
},
["Caparazón de pinzatuerca"] = {
118874,
118884,
},
["Cornamenta leonada"] = {
118875,
118885,
},
["Caravan Visual"] = {
118891,
},
["Robar esencia"] = {
118894,
137799,
167844,
167845,
347045,
355646,
},
["Caravan Guardian Aura"] = {
118900,
},
["Invocar mushan"] = {
118901,
118910,
},
["Cuerda izquierda"] = {
118902,
},
["Maleficio de letargo"] = {
118903,
284470,
},
["Tótem capacitador"] = {
118905,
125720,
135622,
192058,
292164,
362919,
397230,
397231,
397232,
},
["Reclamar fuerza"] = {
118906,
118907,
129046,
},
["Summon Caravan 2"] = {
118908,
},
["Delay Timer"] = {
118909,
},
["Kill Credit - Clever Ashyo"] = {
118911,
},
["Kill Credit - Master Boom Boom"] = {
118913,
},
["Lanzar shuriken"] = {
118914,
121300,
},
["Immolate (Blue) (Only visible to Caster)"] = {
118915,
},
["Sombrero hozen"] = {
118916,
},
["Descarga oscura"] = {
118917,
125238,
317956,
324141,
326712,
328411,
337616,
339904,
341131,
342159,
343287,
345552,
346843,
473715,
},
["Respeto"] = {
118918,
279852,
279853,
279858,
279859,
279860,
279861,
279862,
279863,
279864,
279865,
279866,
},
["Smoke From Fire Slow, Small"] = {
118923,
},
["Hablar con los espíritus"] = {
118927,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Cegado por la ira"] = {
118937,
},
["Trampa de ira cegadora"] = {
118938,
},
["Passive Scaling"] = {
118939,
},
["Loremaster Happy Cloud"] = {
118943,
},
["Tablet Kill Credit"] = {
118949,
},
["Murió asustado"] = {
118950,
},
["Murió asustada"] = {
118951,
},
["Dar paz"] = {
118952,
121297,
},
["The Tongue of Ba-Shon: Summon Lorewalker Cho"] = {
118953,
},
["The Tongue of Ba-Shon: Objective Complete"] = {
118957,
},
["Protector de hierro"] = {
118958,
},
["Defensa de hierro"] = {
118960,
},
["Glintrok Anim Replacement Set"] = {
118967,
},
["Arrancar cabellera"] = {
118972,
},
["Kill Credit - Master Windfur"] = {
118978,
},
["Poder del comandante"] = {
118982,
},
["Robar máscara"] = {
118984,
},
["Añadir hechizo de robar máscara"] = {
118985,
},
["Querer es poder"] = {
118986,
},
["Inspiración temeraria"] = {
118988,
129262,
},
["Quest - Kun-Lai Summit - Malevolent Fury Killed"] = {
118991,
},
["Quest - Kun-Lai Summit - Malevolent Fury Leash"] = {
118993,
},
["Saurok Achievement Aura"] = {
118994,
},
["ClearAllStringIDs"] = {
118995,
},
["The Tongue of Ba-Shon: Begin"] = {
118996,
},
["Efecto de portal: Esperanza de Grito Infernal"] = {
118998,
},
["The Tongue of Ba-Shon: Cho's Meditation"] = {
118999,
},
["Portal Effect: Wayward Landing"] = {
119000,
},
["Activar hechicero"] = {
119003,
},
["Puñetazo feroz"] = {
119004,
},
["Patada feroz"] = {
119006,
},
["ALCHEMY TEMPLATE"] = {
119009,
},
["Patada sañosa"] = {
119010,
},
["Lei Shen's Tomb - Remains Intact"] = {
119011,
},
["Poción genial"] = {
119013,
},
["Seeker's Point: See Quest Invis 5"] = {
119016,
},
["The Tongue of Ba-Shon: Cancel See Cho Aura"] = {
119017,
},
["Trigger Phase B1"] = {
119020,
},
["Cosmetic - Gunpowder Cask Smoke"] = {
119035,
},
["Explotar armas"] = {
119037,
},
["Flying Mantid Weapon"] = {
119038,
119039,
},
["Explotar huevos"] = {
119043,
},
["Copy Threat List To Target"] = {
119044,
},
["Flag on Corpse"] = {
119045,
},
["Flying Mantid Eggs"] = {
119046,
},
["Fake Stealth Despawn"] = {
119047,
},
["Transcendence Clone Target"] = {
119051,
},
["Transcendence Clone Target Trigger"] = {
119052,
},
["Transcendence Clone Visual"] = {
119053,
},
["Recibir lengua de Ba-Shon"] = {
119056,
},
["Gran Long el Bum"] = {
119057,
},
["Gauntlet Setup"] = {
119058,
},
["Taxi Spline - Valley -> Whispercloud Rise"] = {
119059,
},
["Invocar a Tai Ho"] = {
119061,
122092,
},
["Taxi Spline - Whispercloud Rise to Zouchin Village"] = {
119066,
},
["Provocar sha"] = {
119067,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
119073,
133407,
154633,
},
["Bofetada de cien manos"] = {
119074,
119075,
},
["Glintrok Scout Warning Visual"] = {
119076,
},
["Fluye como el agua"] = {
119077,
},
["Las aguas tranquilas son profundas"] = {
119078,
132225,
},
["Baluarte oscuro"] = {
119083,
149601,
248804,
},
["Descarga penetrante"] = {
119086,
129075,
129077,
},
["Brebaje de Verdemar volátil"] = {
119090,
119091,
},
["Crear engendros de terror"] = {
119108,
119312,
119317,
119370,
119371,
119372,
},
["Standard Protocol Explosion Aura"] = {
119295,
},
["Pandaren Mug"] = {
119296,
},
["Carga infernal"] = {
119299,
119405,
},
["Elementos turbulentos"] = {
119300,
142296,
},
["Patada circular temeraria"] = {
119301,
},
["Meteorito vil"] = {
119302,
169008,
169276,
169277,
169300,
178624,
178669,
182577,
186471,
186472,
187121,
187129,
199031,
199036,
199044,
199049,
212379,
214048,
214052,
214054,
214057,
214060,
218962,
218966,
218969,
222325,
243232,
1322286,
1322288,
1322290,
},
["Antorcha de contendiente"] = {
119303,
},
["Cancelar antorcha de contendiente"] = {
119304,
},
["Corriente de filos"] = {
119311,
119314,
119315,
119337,
119338,
123126,
123127,
123128,
124320,
124321,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Glintrok Treasure - Goblet"] = {
119341,
},
["Bombas"] = {
119342,
167180,
274805,
274816,
},
["Glintrok Treasure - Chest"] = {
119343,
},
["Shado-Pan Spike Trap Open"] = {
119344,
},
["Asedio"] = {
119345,
119346,
119347,
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
302450,
307904,
307907,
333172,
333174,
333176,
1227330,
1227331,
1227384,
1227470,
1227472,
1237120,
1247194,
},
["Shado-Pan Spike Trap Armed"] = {
119348,
},
["Armar trampa de púas del Shadopan"] = {
119349,
},
["Glintrok Treasure - Sack"] = {
119350,
},
["Golpe Sik'thik"] = {
119354,
},
["Estatua de jade"] = {
119364,
},
["Activar señor de la guerra"] = {
119375,
},
["Explosivo de asedio"] = {
119376,
119377,
119380,
119386,
119388,
119393,
},
["Activate Bandit"] = {
119378,
},
["Activar locura"] = {
119379,
},
["Barrido de pierna"] = {
119381,
128787,
164392,
174417,
285270,
292306,
397899,
458605,
},
["Abalanzamiento de jade"] = {
119382,
131209,
},
["Bofetada de esclavista"] = {
119389,
},
["Trampa de púas del Shadopan"] = {
119391,
},
["Ola de la carga del buey"] = {
119392,
121948,
123687,
125084,
},
["Fragmentos de terror"] = {
119394,
119401,
119402,
},
["Aliento de miedo"] = {
119414,
125786,
129098,
},
["Cero energía + regeneración personalizada"] = {
119417,
120284,
133958,
},
["Shado-Pan Spike Trap Explosion Forcecast"] = {
119421,
},
["Shado-Pan Spike Trap Object Summon"] = {
119422,
},
["Stealth Mantid Transform"] = {
119423,
},
["Shado-Pan Spike Trap Summon Forcecast"] = {
119429,
},
["Bengala del Shadopan"] = {
119431,
119432,
123193,
},
["Cadena de esclavo mogu"] = {
119435,
},
["Raise Lava (Splash)"] = {
119436,
},
["Venda de Zin'Jun"] = {
119437,
119441,
119617,
},
["Kill Credit - Hackiss"] = {
119439,
},
["Kill Credit - Tankiss"] = {
119440,
},
["Kill Credit - Healiss"] = {
119442,
},
["Ira infinita"] = {
119446,
119586,
119587,
119592,
202296,
280283,
456105,
456106,
456107,
456108,
},
["Talón"] = {
119452,
119453,
},
["Actualizar fase"] = {
119461,
260807,
},
["Entrenamiento de mascotas de duelo"] = {
119467,
125610,
},
["Activate a Clan Leader"] = {
119475,
},
["Invocar a Grayson"] = {
119484,
},
["Cólera desatada"] = {
119488,
119489,
334938,
354049,
354223,
356004,
390781,
390782,
456281,
456283,
},
["Energizar -1/s"] = {
119490,
},
["Calavera siniestra"] = {
119495,
119519,
119534,
},
["Zarpazo"] = {
119496,
131130,
300645,
308900,
315410,
316509,
316942,
319369,
319371,
321264,
332469,
400050,
429949,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Patear"] = {
119506,
244845,
261866,
277296,
277901,
370559,
},
["Ataque aplastante"] = {
119513,
},
["Ataques aplastantes"] = {
119514,
},
["Rueda de carretilla"] = {
119517,
119520,
119540,
},
["Puñetazo rotatorio"] = {
119526,
},
["RCP: Respirar"] = {
119527,
},
["Atacar a clan rival"] = {
119533,
},
["Patada de erupción solar"] = {
119535,
119536,
},
["Crear caos"] = {
119537,
119679,
},
["Quest - Kun-Lai Summit - Sha Pool Effect"] = {
119542,
},
["Energizar 2/s"] = {
119545,
},
["Energizar -4/s"] = {
119546,
},
["Wounded Crewman Healing Tracker Proc"] = {
119550,
},
["Wounded Crewman Heal Tracker Dummy"] = {
119551,
},
["Tristeza sobrecogedora"] = {
119556,
},
["Sangrado"] = {
119561,
203204,
243791,
243792,
267064,
320147,
361410,
371794,
374862,
375416,
464181,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Súper venda"] = {
119564,
},
["Golpes salvajes"] = {
119569,
180163,
180170,
190683,
190684,
},
["Despawn Persistent/Area Triggers"] = {
119581,
},
["Brebaje purificador"] = {
119582,
},
["Quest - Kun-Lai Summit - Summon Staff Pers. Invis"] = {
119585,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Staff"] = {
119588,
},
["Quest - Kun-Lai Summit - Jinyu Mere Staff Event Dummy"] = {
119591,
},
["Carcajada ominosa"] = {
119593,
119692,
119693,
129147,
129234,
129235,
129236,
},
["Pensamientos amargos"] = {
119601,
119610,
456639,
},
["Shadow on Ground Visual"] = {
119606,
122106,
},
["Extracción de sha"] = {
119613,
120030,
},
["Quest - Kun-Lai Summit - Gorai Event Summon Sha"] = {
119614,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Sha"] = {
119615,
},
["Invocar al explorador Wei-chin"] = {
119616,
},
["Quest - Kun-Lai Summit - Start Gorai Event"] = {
119621,
},
["Cólera creciente"] = {
119622,
119637,
456112,
456113,
456700,
},
["Invocar al explorador Jai-gan"] = {
119623,
},
["Invocar a la exploradora Ying"] = {
119624,
},
["Invocar a la exploradora Long"] = {
119625,
},
["Comportamiento agresivo"] = {
119626,
456291,
},
["Runas terrestres"] = {
119627,
},
["Escudos reflectantes"] = {
119630,
119632,
},
["Quest - Kun-Lai Summit - Cancel Mei Stun"] = {
119631,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Helping Shu Quest Credit"] = {
119644,
},
["Helping Doshu Quest Credit"] = {
119646,
},
["Invocar a Shomi"] = {
119648,
129570,
},
["Uso de energía"] = {
119650,
},
["Uso de maná"] = {
119651,
},
["Escudo de protección"] = {
119661,
142427,
422943,
},
["Activar bum"] = {
119663,
},
["¡Coge el tesoro!"] = {
119664,
},
["Cosmetic - Rope (Base -> Base)"] = {
119666,
},
["Trampa de fuego"] = {
119667,
120309,
155623,
},
["Lanzar tesoro"] = {
119668,
},
["Desactivar bum"] = {
119672,
},
["Área de desactivación de bum"] = {
119680,
},
["¡Kraku en el kaka!"] = {
119681,
},
["¡Haced kraku la aldea!"] = {
119683,
},
["Forcecast Boom Defuse"] = {
119687,
},
["Púa sónica"] = {
119688,
119694,
},
["Flecha de poder"] = {
119695,
},
["Portando explosivos"] = {
119698,
121986,
346686,
},
["Flechas de poder"] = {
119699,
},
["Bendición de Branquia de Tinta"] = {
119701,
},
["Bomba preparada"] = {
119702,
},
["Invocar soldado mántide"] = {
119706,
119781,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Trigger Waterspeaker"] = {
119718,
},
["Niuzao's Knockback Aura"] = {
119726,
},
["Niuzao's Knockback"] = {
119727,
},
["Lanzar jade al suelo"] = {
119728,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Dummy"] = {
119729,
},
["Abandon \"Make A Fighter Out of Me\" Clean Up"] = {
119730,
},
["Cancel Make Vehicle"] = {
119735,
},
["Cancel Fight For Your Life"] = {
119736,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Summon Sha"] = {
119737,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Force Player Summon Sha"] = {
119738,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Kill Pool"] = {
119739,
},
["Olla de fuego"] = {
119743,
},
["Taoshi Guardian Aura"] = {
119744,
129110,
},
["Levantar ladrillo suelto"] = {
119746,
},
["Trampa de relámpagos"] = {
119747,
119748,
120354,
266483,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Ataque amplio"] = {
119775,
144774,
290437,
},
["Quest - Kun-Lai Summit - Rescue Dissenter"] = {
119777,
},
["AICast Summon Taoshi"] = {
119779,
},
["Invocar esfera de sanación"] = {
119796,
},
["Wounded NPC Healing Tracker Proc"] = {
119800,
},
["Wounded NPC Heal Tracker Dummy Aura"] = {
119802,
},
["Hoja dentada"] = {
119840,
120166,
256913,
256914,
},
["CSA Area Trigger Dummy Timer Aura D"] = {
119844,
127976,
138066,
},
["CSA Area Trigger Dummy Timer Aura E"] = {
119846,
127977,
},
["Soltar arma"] = {
119847,
119848,
},
["Anim Replacement - Walk to Sprint"] = {
119851,
},
["Interacción con torre"] = {
119854,
},
["Slow Bomb Visual"] = {
119863,
},
["Rolling"] = {
119865,
136823,
},
["Trigger Taoshi Final Exit"] = {
119868,
},
["Sha of Anger Clear-Out Spell Effect"] = {
119870,
},
["Sha of Anger Clear-Out Spell Main"] = {
119871,
},
["Tempestad"] = {
119875,
179417,
179514,
188369,
192234,
199920,
199948,
200198,
210770,
210774,
210822,
210838,
272331,
274435,
274437,
274438,
374145,
374146,
374147,
386024,
386025,
409386,
418784,
429196,
452201,
454009,
454015,
466921,
466931,
466940,
466947,
466950,
1223147,
1241106,
1287059,
1287072,
1287073,
1287078,
1287083,
1307324,
},
["Trapped: Dusty SleepUp"] = {
119876,
},
["Quest - Kun-Lai Summit - Finish Gorai Event"] = {
119877,
},
["Quest - Kun-Lai Summit - Summon Mei for Event"] = {
119878,
},
["Baliza de sha"] = {
119879,
},
["Llave de hierro fantasma"] = {
119880,
},
["Quest - Kun-Lai Summit - Clean Up Ritual Event"] = {
119882,
},
["Trigger Mantid Bombs"] = {
119883,
},
["Summon Final Xuen"] = {
119889,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker (Area Version)"] = {
119891,
},
["Leche de yak"] = {
119892,
},
["Raise Lava (No Splash)"] = {
119896,
},
["Trogg ardiendo"] = {
119897,
},
["Orden demoníaca"] = {
119898,
},
["Cauterizar al amo"] = {
119899,
137179,
159017,
},
["Invocar pez mascota"] = {
119900,
119926,
},
["Ráfaga de lava corrupta"] = {
119903,
},
["Ignorar Orden demoníaca"] = {
119904,
},
["Baluarte de las sombras"] = {
119907,
359934,
359937,
},
["Taoshi Force Stealth"] = {
119908,
},
["Acariciar con suavidad"] = {
119912,
151106,
},
["Ofrecer comida"] = {
119916,
256177,
354098,
417648,
},
["Empujoncito"] = {
119917,
},
["Acercarse cuidadosamente"] = {
119918,
},
["Interact With Ruthers"] = {
119919,
},
["Poza de vida"] = {
119920,
119921,
127957,
128011,
128016,
},
["Mann's Man: Summon Hao Rubble"] = {
119923,
},
["Bubble"] = {
119924,
172702,
},
["Debilidad"] = {
119925,
},
["Eliminar duda"] = {
119934,
},
["Quest - Kun-Lai Summit - Shai-Hu Death Ping"] = {
119935,
},
["Pesca jinyu"] = {
119936,
},
["Charco de savia"] = {
119939,
120591,
120593,
123112,
},
["Residuo de savia"] = {
119941,
120070,
},
["Momo Appears Cloud"] = {
119947,
},
["Ruthers' Knockback"] = {
119950,
},
["Mordisco de Riendas"] = {
119951,
},
["Arco de luz"] = {
119952,
158409,
158410,
},
["Invocar a Riendas"] = {
119953,
120108,
},
["Summon Bluesaddle"] = {
119954,
},
["Summon Bag-of-Rocks"] = {
119955,
},
["Pulverizador de terror"] = {
119956,
119958,
119983,
119985,
120047,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Bendición de los Aleta de Nácar"] = {
119966,
},
["Jade Mines Cave-In"] = {
119967,
},
["Summon Experienced Guide (Gossip)"] = {
119968,
},
["Quest - Father and Son Reunion - Wu-Peng Rescued"] = {
119969,
},
["Quilen Pounce Recovery"] = {
119970,
},
["Jade Mines Cave-In Dustfall"] = {
119972,
},
["Quest - Father and Son Reunion - Award Kill Credit"] = {
119977,
},
["Fire Lotus Incense (Visual)"] = {
119978,
},
["Derviche giratorio"] = {
119981,
119982,
120063,
121251,
121252,
135696,
261506,
261508,
261510,
261511,
},
["Balsa jinyu"] = {
119987,
},
["Caña de pescar"] = {
119989,
150189,
225317,
253105,
253128,
377829,
454446,
454447,
457186,
457311,
457312,
457313,
457314,
457315,
457316,
1214875,
1237759,
},
["Invocar pimpollo"] = {
119990,
119991,
120071,
165219,
},
["Derviche arremolinado"] = {
119994,
},
["Trascendencia: Transferencia"] = {
119996,
434766,
},
["Summon Mogu Fleshrender Event"] = {
120012,
},
["Calma antes de la tormenta"] = {
120014,
},
["Suicidio sangriento"] = {
120022,
},
["Embate sísmico"] = {
120024,
142849,
142851,
143586,
162228,
175289,
393406,
393419,
393420,
393436,
393437,
393472,
437700,
438512,
438515,
447271,
447273,
447275,
456942,
},
["Huida de prisión"] = {
120025,
},
["Quest - Father and Son Reunion - Summon Completion Wu-Peng"] = {
120028,
},
["Espíritu de jade (pasivo)"] = {
120033,
},
["Quest - Kun-Lai Summit - Gorai to Staff Beam Dummy"] = {
120039,
},
["Pantera de ónice con joyas"] = {
120043,
120045,
},
["Fresco Scene"] = {
120049,
120134,
132208,
},
["Carga torpe"] = {
120051,
120052,
134526,
134527,
136335,
142587,
142588,
145077,
145079,
145081,
183801,
183802,
183805,
274951,
274952,
274954,
274955,
1232597,
1232600,
1232601,
1232603,
},
["Quest - Kun-Lai Summit - The Ritual - Cleansing Corpse Kill Credit + Phase"] = {
120058,
},
["Comer trogg"] = {
120064,
},
["Nube de almizcle"] = {
120066,
120067,
120068,
},
["Atando un gatito celestial"] = {
120072,
},
["Quest - Kun-Lai Summit - Corpse Cleansing Dummy"] = {
120073,
},
["Rasgadura sañosa"] = {
120076,
},
["Azote de yak"] = {
120077,
},
["Boss Emote - Emperor 5"] = {
120078,
},
["Lazo de yak"] = {
120084,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Despawn Summons"] = {
120085,
},
["Incitar frenesí"] = {
120093,
206725,
},
["Invocar filos"] = {
120094,
},
["Golpe corrupto"] = {
120096,
206727,
},
["Ejecución de mántide"] = {
120104,
},
["Quest - Kun-Lai Summit - Player Summon Quest Staff"] = {
120105,
},
["Adjules Chow Time"] = {
120113,
},
["Horde Intro Scene"] = {
120114,
},
["Quest - Kun-Lai Summit - Force Player Cleanup Sha"] = {
120116,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pools"] = {
120121,
},
["Expositor de armas"] = {
120122,
201315,
},
["Poción de fuerza bruta"] = {
120125,
},
["Poción de sanación inestable"] = {
120126,
},
["Poción de fuerza sobrecogedora"] = {
120127,
},
["What's Mined Is Yours: Completion"] = {
120128,
},
["Mantid Marker Blue"] = {
120130,
},
["Mantid Marker Red"] = {
120133,
},
["Mantid Marker Green"] = {
120135,
},
["Ballesta"] = {
120137,
191757,
334920,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pool Visual"] = {
120138,
},
["Invocar ballestas"] = {
120139,
},
["Antiguo efecto de portal: Dalaran"] = {
120144,
228507,
},
["Antiguo teletransporte a: Dalaran"] = {
120145,
},
["Antiguo portal: Dalaran"] = {
120146,
121848,
221237,
228508,
},
["Wounded Defender Despawn Aura"] = {
120150,
},
["What's Mined Is Yours: Ping Foreman"] = {
120153,
},
["Invocar a Ku-Mo"] = {
120154,
122096,
127968,
},
["Wounded Defender Heal Tracker Dummy Aura"] = {
120156,
},
["What's Mined Is Yours: Mann Love"] = {
120158,
},
["Duende expulsado"] = {
120164,
},
["Moneda de bendiciones"] = {
120171,
120181,
},
["Moneda de serendipia"] = {
120172,
120182,
},
["Moneda de suerte"] = {
120173,
120183,
},
["Moneda de buena fortuna"] = {
120174,
120184,
},
["Moneda grisgrís"] = {
120175,
120185,
},
["Marca del eremita"] = {
120176,
120186,
},
["Emblema del eremita"] = {
120177,
120187,
},
["Sigilo del eremita"] = {
120178,
120188,
},
["Medallón del eremita"] = {
120179,
120189,
},
["Insignia del eremita"] = {
120180,
120190,
},
["Meteorito"] = {
120194,
120195,
120196,
138167,
138168,
140660,
153561,
153564,
174556,
175547,
175806,
177345,
196249,
199205,
199870,
200813,
449559,
449560,
449562,
449569,
456137,
456139,
},
["Cañón de dragón"] = {
120205,
120232,
120706,
120707,
125644,
125646,
},
["Fuerza mortal"] = {
120215,
120783,
},
["Pure Light Visual"] = {
120216,
},
["Aliento de odio"] = {
120222,
120223,
120929,
127706,
},
["Track Switch Visual (Opened)"] = {
120228,
},
["Track Switch Visual (Closed)"] = {
120229,
},
["Spawn Fodder 01"] = {
120230,
120231,
},
["Spawn Fodder 02"] = {
120233,
120234,
},
["Spawn Fodder 03"] = {
120239,
120240,
},
["Spawn Fodder 04"] = {
120241,
120242,
},
["General Trigger - 30 - Self"] = {
120253,
},
["Marca de escalamontañas"] = {
120254,
120259,
},
["Medalla de escalamontañas"] = {
120255,
120260,
},
["Emblema de escalamontañas"] = {
120256,
120261,
},
["Insignia de escalamontañas"] = {
120257,
120262,
},
["Distintivo de escalamontañas"] = {
120258,
120263,
},
["Llamas del conquistador"] = {
120266,
},
["Alquitrán cáustico"] = {
120269,
120778,
128359,
},
["Ralentización"] = {
120270,
128358,
212600,
1243009,
1282591,
},
["Dragon Cannon AICast"] = {
120276,
},
["Jeweled Macaw Aura"] = {
120279,
},
["Jeweled Macaw Aggro"] = {
120280,
},
["Ping Jeweled Macaw"] = {
120281,
},
["Invocar extremidad Sik'thik"] = {
120282,
},
["Infestado"] = {
120283,
170423,
174761,
204504,
204506,
260477,
269781,
310620,
328418,
434500,
452250,
1245672,
1245742,
1271961,
1292236,
1296338,
1296341,
1296345,
1296346,
},
["Transferir luz"] = {
120285,
},
["Cosmetic Fighting"] = {
120286,
120287,
},
["Expansión aterradora"] = {
120289,
},
["Pearlfin Completion"] = {
120290,
},
["Flag Fireworks"] = {
120291,
120294,
120295,
},
["Enviar ola"] = {
120293,
},
["Spawn Fodder Master"] = {
120297,
120307,
},
["Engendro del odio"] = {
120298,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Vincular espíritu"] = {
120300,
122024,
122025,
124822,
211967,
228394,
228395,
228470,
255589,
375751,
1263634,
},
["Grito horrendo"] = {
120304,
120310,
},
["Quest - Kun-Lai Summit - Defense of Shado-Pan Completion Ping (NLC)"] = {
120311,
},
["Test Amber State"] = {
120313,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Marca del emperador"] = {
120325,
120329,
120330,
120331,
},
["Quest - Arrow Visual"] = {
120326,
},
["Save Cliffhanger 1"] = {
120327,
},
["Save Cliffhanger 2"] = {
120328,
},
["Stormwind Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120346,
},
["Trigger Fire Trap"] = {
120349,
},
["Invocar a Varian"] = {
120352,
135297,
},
["Alliance Ship Periodic"] = {
120356,
},
["Voodoo Doll Manager"] = {
120357,
},
["Tromba"] = {
120360,
120361,
150881,
150884,
173273,
173300,
185281,
185282,
185284,
186274,
188822,
216149,
216150,
216151,
218947,
218959,
264953,
264984,
285053,
285054,
312467,
312468,
312473,
350108,
358306,
358308,
358312,
358317,
358318,
363350,
363351,
364374,
364375,
459796,
1258489,
1258495,
1258499,
1260642,
1260643,
1260648,
1260701,
1290573,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["Luz pura"] = {
120363,
120366,
442960,
442961,
454653,
},
["Trampa de derribo"] = {
120365,
137744,
149489,
},
["¡Me lo quedo!"] = {
120368,
},
["Trigger Zuni Whisper"] = {
120370,
},
["Barrido de pilar"] = {
120372,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Trigger Guards to Jump"] = {
120376,
},
["Asalto espiritual"] = {
120377,
129095,
246884,
246889,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Golpe de pilar"] = {
120383,
},
["Magnaw Submerge"] = {
120384,
},
["Set Spawn Location"] = {
120385,
},
["Reverse General Trigger 1"] = {
120386,
253614,
258014,
},
["Trigger Guards to Jump 1"] = {
120387,
},
["Ve hacia la luz"] = {
120388,
120392,
120441,
129122,
},
["Trigger Guard 3"] = {
120393,
},
["Oscuridad eterna"] = {
120394,
120406,
201153,
201172,
227179,
307048,
307533,
307540,
307547,
307808,
307809,
428266,
428267,
428276,
428283,
},
["Tortuga dragón verde"] = {
120395,
},
["Trigger Guard 4"] = {
120396,
},
["Dread Spawn Visual"] = {
120397,
},
["Poseído por sha"] = {
120398,
},
["Portador de barril"] = {
120399,
},
["Sprite Holding Volatile Orb, Both Hands Holding"] = {
120401,
},
["Portando alquitrán cáustico"] = {
120402,
123032,
},
["Barrel Ride Vehicle, Ready"] = {
120403,
},
["Recoger barril"] = {
120405,
121863,
},
["Energía total"] = {
120409,
},
["Sprite Holding Volatile Orb"] = {
120412,
},
["Barril listo"] = {
120413,
},
["Lanzar orbe volátil"] = {
120416,
120429,
120430,
120495,
128184,
128219,
128225,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["Interact Transition"] = {
120419,
},
["Lanzar espada del Shadopan"] = {
120431,
120432,
},
["Tortura sombría"] = {
120435,
},
["Espina sha"] = {
120438,
},
["Clear Ravage"] = {
120439,
},
["Salto mogu"] = {
120443,
120444,
},
["Drenar barril"] = {
120447,
120448,
120462,
120474,
},
["Ran Dry"] = {
120450,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Crear engendro aterrador"] = {
120453,
132018,
},
["Challenge Mode Start - Channel"] = {
120454,
},
["Cero energía"] = {
120470,
},
["Drain Barrel (Base)"] = {
120473,
},
["Shado-Pan Sword Flavor Aura"] = {
120486,
},
["Remolino de espadas"] = {
120487,
120489,
},
["Patada de rabieta"] = {
120488,
},
["Sword Whirl Allowed Aura"] = {
120490,
},
["Taxi: Serpent's Spine to East Temple"] = {
120491,
},
["Realizando últimos ritos"] = {
120492,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals"] = {
120493,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals pt. 2"] = {
120494,
},
["Quest - Kun-Lai Summit - Liu of the Thousand Blows Kill Credit"] = {
120496,
},
["Quest - Kun-Lai Summit - Summon Liu Spirit"] = {
120497,
},
["Quest - Kun-Lai Summit - Force Player to Summon Liu Spirit"] = {
120498,
},
["Pick Shockwave Target"] = {
120499,
},
["Invocar mushan asaltante"] = {
120500,
},
["Soltar espada del Shadopan"] = {
120503,
120504,
},
["Patada al barril"] = {
120505,
},
["Quest - Kun-Lai Summit - To The Wall! Flight Path"] = {
120506,
},
["Cachorro de zafiro"] = {
120507,
131898,
},
["Forcecast Drain Barrel"] = {
120511,
120513,
},
["Large Blue Aura"] = {
120518,
},
["Quest - Kun-Lai Summit - Shado-Master Zhiyao Kill Credit"] = {
120535,
},
["Quest - Kun-Lai Summit - Summon Zhiyao Spirit"] = {
120536,
},
["Quest - Kun-Lai Summit - Force Player to Summon Zhiyao Spirit"] = {
120537,
},
["Botón de bomba"] = {
120538,
},
["¡Échenlos por la muralla!"] = {
120546,
},
["Defensor del paso"] = {
120547,
},
["Valley of Power Scenario: Skybox Effect"] = {
120549,
},
["Rising Serpent Fist Effect"] = {
120550,
},
["El grúmel humilde"] = {
120557,
},
["Protección de bombardeo"] = {
120561,
},
["Transform to Grummle Effect"] = {
120565,
},
["Transformar en grúmel"] = {
120566,
},
["Varian Gets Punched Scene"] = {
120568,
},
["Venda cítrica"] = {
120573,
},
["Lorewalker Story Actor"] = {
120576,
},
["La hora del cuento: El grúmel humilde"] = {
120580,
},
["Glifo de los cielos"] = {
120581,
124433,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["Rocío de savia"] = {
120586,
},
["Sobrecarga de Explosión elemental"] = {
120588,
429697,
},
["La hora del cuento"] = {
120589,
1298009,
1301003,
},
["Resin Weave Cosmetic"] = {
120596,
},
["Pose"] = {
120613,
120650,
120651,
},
["Quest - Kun-Lai Summit - Shiya Boldblade Kill Credit"] = {
120622,
},
["Quest - Kun-Lai Summit - Summon Shiya Spirit"] = {
120623,
},
["Quest - Kun-Lai Summit - Force Player to Summon Shiya Spirit"] = {
120625,
},
["Invocar reptamurallas hiladora de pavor"] = {
120627,
},
["Encogeros de terror"] = {
120629,
132608,
},
["Waterspout and Huddle Timing"] = {
120638,
},
["Bronce"] = {
120661,
415564,
443452,
443453,
443520,
1229352,
1229353,
1229354,
1254431,
},
["Piedra"] = {
120663,
138155,
141067,
141070,
168975,
173540,
173584,
190832,
267336,
267377,
279973,
279976,
},
["Desnudo y asustado"] = {
120669,
131852,
131853,
},
["Golpe implacable"] = {
120672,
170607,
357096,
},
["Horde Intro Cannonfire"] = {
120673,
},
["Invocar orbe de segador de almas"] = {
120674,
},
["Soul Severer Cosmetic Spell"] = {
120677,
131692,
},
["Bestia temible"] = {
120679,
120694,
121118,
122802,
122804,
122806,
122807,
122809,
122811,
126213,
126214,
126215,
126216,
132764,
138574,
138580,
139226,
139227,
149365,
170357,
170358,
170359,
170360,
170361,
170362,
170363,
170364,
191184,
204397,
204409,
204410,
204411,
204412,
204413,
204415,
204416,
204417,
204418,
204419,
204420,
204422,
204423,
204424,
204425,
204426,
204427,
204428,
204429,
204430,
204431,
204432,
204433,
204434,
204480,
204494,
204507,
204512,
204514,
204516,
204518,
204520,
204521,
204522,
204523,
204524,
204525,
204526,
204527,
204528,
204530,
204532,
204533,
204534,
204546,
204548,
204550,
204552,
204554,
204555,
204556,
204557,
204558,
204560,
204561,
204565,
204568,
204569,
204571,
204572,
204583,
204584,
204585,
204614,
204619,
204621,
204622,
204623,
204627,
204629,
204630,
204632,
204633,
204636,
212381,
212382,
212386,
212388,
212389,
212396,
212397,
215778,
219199,
224573,
224574,
224575,
224576,
224577,
224578,
255283,
281036,
290138,
290139,
290140,
290141,
290142,
290143,
290144,
290145,
290146,
290148,
304051,
306229,
306230,
347914,
347915,
347916,
347917,
347918,
347919,
347920,
347921,
459556,
459562,
459566,
459569,
459884,
1283814,
1283816,
1283817,
1283818,
1306960,
1308188,
},
["Esencia de fantasma"] = {
120681,
120764,
120805,
120808,
120943,
121109,
121131,
121132,
},
["Horde Intro Cannonfire HITS"] = {
120682,
},
["Crocolisk Sleep"] = {
120683,
},
["Aura de Dispárame"] = {
120685,
},
["Shadow Explosion, Cosmetic"] = {
120686,
},
["Lanzar mezcla explosiva"] = {
120688,
},
["Shadow Explosion, Cosmetic (CREATURE)"] = {
120689,
},
["Zouchin Village - Zandalari Attack"] = {
120690,
},
["Fires of Anger"] = {
120698,
},
["Knockback, Area 150"] = {
120702,
},
["Transformation Smoke Visual"] = {
120704,
},
["Horde Intro Alliance Cannonfire"] = {
120705,
},
["Devolver alma"] = {
120715,
364263,
},
["Espíritu revitalizado"] = {
120717,
},
["Reverse Cast Ride (Allow Aura While Dead)"] = {
120718,
},
["Cosmetic - Eat Raw Meat"] = {
120719,
129363,
},
["Lorewalker Stage Effect - Light Beam: Feralas Blue"] = {
120720,
},
["Dreadspinner Ping"] = {
120737,
},
["Summon Yak - Neverrest Cart - 1"] = {
120739,
},
["Summon Yak - Neverrest Cart - 2"] = {
120740,
},
["Summon Ji-Lu's Cart -> Vehicle"] = {
120741,
},
["Nube de ira"] = {
120743,
120824,
142432,
},
["Hate Periodic (DNT)"] = {
120744,
},
["Ejército mántide"] = {
120745,
123463,
},
["Orgrimmar Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120750,
},
["Pistola de dragón del Shadopan"] = {
120751,
120754,
120876,
120964,
129115,
129116,
},
["Luchador desesperado"] = {
120757,
},
["Velocidad creciente"] = {
120758,
},
["Quest - Kun-Lai Summit - Taxi Path Off Wall"] = {
120762,
},
["Quest - Kun-Lai Summit - Summon Lao-Chen for Transition off Wall"] = {
120763,
},
["Amplificación"] = {
120765,
120803,
120804,
120806,
146051,
179934,
236628,
469272,
469274,
},
["Ensalmo de ámbar"] = {
120766,
120814,
},
["Shadowy"] = {
120767,
},
["Launch Quest - The Lorewalkers"] = {
120771,
},
["Caustic Tar Clear Boss Buff"] = {
120772,
},
["Estocada con lanza"] = {
120775,
269096,
},
["Pícaro"] = {
120776,
120777,
137034,
226989,
462103,
472910,
},
["Canalizar llama"] = {
120784,
},
["Cascada"] = {
120786,
120840,
121135,
121146,
121148,
127628,
127630,
127631,
127632,
264014,
375250,
375274,
375275,
403529,
456274,
456277,
456280,
458452,
},
["Nope: Dragon Gun Area Flames"] = {
120796,
},
["Infligir tormento"] = {
120810,
},
["Quest - Kun-Lai Summit - Keg Bomb Movement Tracker"] = {
120812,
},
["Incansable"] = {
120817,
196029,
240956,
316877,
326597,
336128,
391755,
393895,
1316494,
},
["Gran tortuga dragón roja"] = {
120822,
},
["Fijar inmunidad"] = {
120832,
},
["Invocar a Fausto Cordón Azulino"] = {
120833,
},
["Bombardeo total"] = {
120841,
},
["Ignición de barril"] = {
120842,
},
["Detonación de barril"] = {
120843,
},
["Ensalmo de absenta"] = {
120848,
120849,
},
["Ensalmo de sonido"] = {
120850,
120851,
120883,
120884,
},
["Ensalmo de viento"] = {
120852,
120853,
},
["Pandaren Arrows 01 Stack"] = {
120856,
},
["Quest - Kun-Lai - Move Player Back to Start Point"] = {
120857,
},
["Frozengore's Knockback"] = {
120859,
},
["Frozengore's Knockback Aura"] = {
120860,
},
["Replace Stand with Dance"] = {
120861,
},
["Replace Stand with Cheer"] = {
120862,
},
["Replace Stand with Rude"] = {
120863,
},
["Replace Stand with Shout"] = {
120864,
},
["Replace Stand with Laugh"] = {
120866,
},
["Replace Stand with Applaud"] = {
120867,
},
["Nope: Pop Sound"] = {
120874,
},
["Nope: Dragon Gun Area Flames Hatchling"] = {
120889,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Spawn Invisibility, 5 sec"] = {
120918,
},
["Spawn Invisibility, 8 sec"] = {
120919,
},
["Spawn Invisibility, 10 sec"] = {
120920,
},
["Spawn Invisibility, 2 sec"] = {
120921,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lao-Chen (Start)"] = {
120922,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Ban"] = {
120923,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Suna"] = {
120924,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lin"] = {
120925,
},
["Saurok MountSelf Anim"] = {
120927,
},
["¡Te rajo!"] = {
120928,
},
["Quest - Generic Quest Ping"] = {
120931,
},
["Odio explosivo"] = {
120932,
},
["Quest - Kun-Lai Summit - Summon Barrel Bunny"] = {
120933,
},
["Quest - Kun-Lai Summit - Force Creator to Summon Barrel Bunny"] = {
120934,
},
["Rabia en aumento"] = {
120935,
421994,
},
["¡Apagón!"] = {
120936,
},
["Quest - Kun-Lai Summit - Launch Yaungol Oil Barrel"] = {
120937,
},
["Aura de residuo"] = {
120940,
},
["Floor Tile"] = {
120941,
},
["Sha"] = {
120944,
148071,
},
["Zumo de mú"] = {
120945,
},
["Caparazón de resina"] = {
120946,
120955,
121095,
},
["¡Adelante, Ba Bu!"] = {
120947,
},
["Trampa resbaladiza"] = {
120950,
},
["Trampa de detención"] = {
120951,
},
["Quest - Generic Quest Ping 2"] = {
120952,
},
["Falling Down: Lann's Web"] = {
120953,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup"] = {
120956,
},
["Quest - Kun-Lai Summit - Force Demon Creator Cleanup"] = {
120957,
},
["Granada pandaren improvisada"] = {
120963,
},
["East Temple Smoke Bomb"] = {
120967,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup 2"] = {
120973,
},
["Detect Player"] = {
120979,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Camera"] = {
120988,
},
["Quest - Kun-Lai Summit - Board Camera"] = {
120991,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Camera Vehicle"] = {
120992,
},
["Quest - Kun-Lai Summit - Camera Channel Beam"] = {
120999,
},
["Remove 85% Flag on Mantid"] = {
121001,
},
["Periodic Aura, Remove 85% Flag on Mantid"] = {
121002,
},
["Invocar yeti arrasador"] = {
121003,
},
["Trigger Rampaging Yeti"] = {
121005,
},
["Dar patada a barril bomba"] = {
121009,
},
["Conducto de ventilación"] = {
121029,
},
["Armonización de maná"] = {
121039,
},
["Furia sobrecogedora"] = {
121073,
},
["Despejar esencia de fantasma"] = {
121088,
},
["Quest - Generic Quest Ping 3"] = {
121096,
},
["Flagelo decapitador"] = {
121100,
},
["Quest - Kun-Lai Summit - Launch Finish This!"] = {
121108,
},
["Challenge Mode - 3 Second Warning"] = {
121110,
},
["Tejer resina"] = {
121114,
},
["Revestimiento de resina"] = {
121116,
121448,
425420,
},
["Hellscream's Gift: Teleport Out Blackout"] = {
121123,
},
["Notificación de Toque de la muerte"] = {
121125,
1221044,
},
["Activador de notificación de Toque de la muerte"] = {
121128,
},
["Fijar enfoque"] = {
121136,
},
["Disparar enfoque"] = {
121137,
},
["Force Summon Garrosh"] = {
121139,
},
["Quest - Kun-Lai Summit - Summon Suna for Transition"] = {
121140,
},
["Quest - Kun-Lai Summit - Summon Ban for Ride"] = {
121142,
},
["Quest - Kun-Lai Summit - Board Balloon"] = {
121143,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon"] = {
121144,
},
["Quest - Kun-Lai Summit - Summon Baloon for Ride"] = {
121145,
},
["Quest - Kun-Lai Summit - Board Balloon Seat 3"] = {
121149,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon Seat 3"] = {
121150,
},
["Quest - Kun-Lai Summit - End Baloon Ride"] = {
121151,
},
["Challenge Mode - 2 Second Warning"] = {
121155,
},
["Challenge Mode - 1 Second Warning"] = {
121156,
},
["Challenge Mode - 0 Second GO"] = {
121157,
},
["Challenge Mode - Completed Emote"] = {
121158,
},
["Challenge Mode - Difficulty Aura"] = {
121159,
},
["Desaparición"] = {
121169,
193254,
208488,
249944,
262165,
263169,
264891,
287368,
296884,
297519,
298350,
298835,
299845,
299911,
299949,
300132,
307842,
309004,
309672,
310146,
311279,
314840,
314844,
317940,
319645,
322901,
332081,
336091,
337909,
346295,
352403,
354451,
418988,
},
["Invocar a Gu'jaw"] = {
121178,
},
["Invocar a Gor'jaw"] = {
121179,
},
["Contemplación"] = {
121183,
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Invocar engendro de Gu'jaw"] = {
121191,
},
["Inscripción de colmillo de tigre superior"] = {
121192,
126997,
},
["Inscripción de garra de tigre superior"] = {
121193,
126996,
},
["Inscripción de cuerno de buey superior"] = {
121194,
126994,
},
["Inscripción de ala de grulla superior"] = {
121195,
126995,
},
["Dechado 5"] = {
121198,
},
["Quest - Kun-Lai Summit - Ban Summons Cleanup"] = {
121199,
},
["Llevando bala de paja"] = {
121202,
121204,
121206,
121207,
121208,
121209,
},
["Llegada de Gor'jaw"] = {
121203,
},
["Quest - Kun-Lai Summit - Summon Ban for Monastery"] = {
121205,
},
["Llevando cesta de merienda"] = {
121210,
121211,
121212,
121213,
121214,
121215,
},
["Llevando cesta de grano"] = {
121216,
121218,
121222,
121225,
121226,
121227,
},
["Yellow Ball Aura"] = {
121217,
},
["Purple Ball Aura"] = {
121219,
},
["Green Ball Aura"] = {
121220,
},
["Orange Ball Aura"] = {
121221,
},
["Descarga de espíritu inferior"] = {
121229,
},
["Hawkmaster with Hawk Aura"] = {
121240,
},
["Into the Mists Scene"] = {
121243,
},
["Espíritu de furia"] = {
121244,
},
["Ira creciente"] = {
121246,
333069,
342728,
},
["Into the Mists MASTER"] = {
121248,
},
["¡Picado!"] = {
121249,
},
["Embate con barril"] = {
121253,
121255,
123063,
128847,
165148,
172780,
202482,
202484,
209152,
242686,
317495,
330911,
432228,
432229,
},
["Quest - Kun-Lai Summit - Yaungol Oil Effect"] = {
121258,
},
["Lanzar bala de paja"] = {
121264,
},
["Lanzar cesta de merienda"] = {
121266,
},
["Lanzar cesta de grano"] = {
121269,
},
["Invocar forzudo de Niuzao"] = {
121270,
},
["Spawn Mantid Fliers Aura"] = {
121276,
},
["Quest - Kun-Lai Summit - Ban Quest Ping"] = {
121277,
},
["Golpes poderosos"] = {
121283,
420792,
420793,
},
["Grummle Floot"] = {
121294,
140960,
},
["Disparo de cañón de Nurong"] = {
121298,
121299,
},
["Mogu Spectre Visual"] = {
121303,
},
["Summon Personal Nurong's Gun Vehicle"] = {
121307,
},
["Nurong's Gun Vehicle Visual Aura"] = {
121321,
},
["Zouchin Village (Cloudy/Light Rain)"] = {
121323,
},
["Resina maleable"] = {
121421,
121422,
},
["Brea cáustica"] = {
121440,
121441,
121442,
121443,
126336,
},
["Arremetida furiosa"] = {
121445,
},
["Resina de secado rápido"] = {
121447,
122063,
},
["Hoja de las Sombras"] = {
121473,
274061,
},
["Hoja de las Sombras de mano izquierda"] = {
121474,
},
["Bendición del orador del agua"] = {
121483,
216528,
},
["¡Hacedles kraku!"] = {
121484,
},
["Diapasón Klaxxi"] = {
121490,
121527,
122779,
122796,
126372,
126377,
},
["Pulso resonador"] = {
121491,
121492,
121503,
121515,
121516,
121530,
121531,
121539,
121540,
128460,
128461,
},
["Resonating Pulse Despawn"] = {
121493,
},
["ScaryCam"] = {
121529,
},
["Miedo a la oscuridad"] = {
121532,
296800,
1226941,
1315479,
1315587,
},
["Vómito de ámbar"] = {
121533,
123472,
125069,
125072,
},
["Ping Random Unburrow Bunny"] = {
121534,
},
["Rifle de francotirador Hierro Negro"] = {
121535,
},
["Pluma angélica"] = {
121536,
121557,
158624,
},
["See Quest Invis 05 (Paragon 1)"] = {
121537,
},
["Self Submerge Trigger"] = {
121538,
},
["Invocar a Fei Li"] = {
121542,
},
["Into the Mists TELEPORT TIMER"] = {
121543,
},
["Into the Mists MASTER 02"] = {
121544,
},
["Into the Mists Scene - JF"] = {
121545,
},
["Jade Forest - Unlearned Flight to Cliffside 01"] = {
121553,
},
["Jade Forest - Unlearned Flight to Cliffside 02"] = {
121554,
},
["Jade Forest - Unlearned Flight to Cliffside 03"] = {
121555,
},
["Jade Forest - Unlearned Flight to Cliffside 04"] = {
121556,
},
["Replace Stand with No"] = {
121568,
},
["Replace Stand with Cry"] = {
121569,
},
["Replace Stand with Ready 1H"] = {
121571,
},
["Portal Effect: Wreck of the Sky Shark"] = {
121574,
121606,
},
["Tromba de cañón"] = {
121577,
121600,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
127531,
142058,
256369,
256371,
256372,
257304,
257305,
257309,
257310,
257453,
257540,
257583,
257585,
257753,
257962,
257963,
257964,
257965,
258850,
259301,
260283,
260341,
260343,
260956,
274421,
274488,
274490,
275883,
280673,
280674,
280676,
280677,
280678,
280679,
281591,
281926,
282363,
282377,
282378,
284820,
286290,
347370,
433047,
1312590,
1312593,
1312594,
},
["Malevolencia"] = {
121580,
154439,
154440,
154442,
154922,
226447,
342377,
350427,
350469,
355151,
355166,
356521,
356523,
430014,
442708,
442726,
443371,
446285,
474724,
},
["Descarga de ira"] = {
121596,
357135,
},
["Picadura de mosca de savia"] = {
121602,
},
["Create Archery Target"] = {
121618,
},
["Galleon Anim Replacement Set"] = {
121619,
},
["Entre el saurok y la pared"] = {
121626,
},
["Forcecast Between a Saurok and a Hard Place"] = {
121627,
},
["The Klaxxi Council: Begin Taxi"] = {
121637,
},
["La hora del cuento: Entre el saurok y la pared"] = {
121643,
124938,
},
["Forcecast Riot Shield Throw Away"] = {
121649,
},
["Drop All Remaining Archery Targets"] = {
121654,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
121724,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Invocar a Taran Zhu"] = {
121676,
122468,
125252,
129611,
130890,
130891,
130963,
131735,
131758,
141571,
208411,
},
["Cosmetic - Small Dust (Thunder King Tablet)"] = {
121684,
},
["Calcetines"] = {
121717,
},
["Mount/Morph World Impact Only"] = {
121720,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["Tirar ladrillo"] = {
121762,
},
["To Bridge Earth and Sky: Cancel Aura"] = {
121766,
},
["Destino de los Kor'thik"] = {
121774,
121782,
121784,
},
["Ring Worm Intro Teleport"] = {
121776,
},
["Start Ring Worm Intro Camera"] = {
121780,
},
["Ring Worm Intro Camrea Teleport Timer"] = {
121781,
},
["Ring Worm Intro Guardian Ping and Phase Update"] = {
121785,
},
["Ring Worm Quest Start Guardian Ping"] = {
121786,
},
["Cuerda del Shadopan"] = {
121798,
130559,
},
["Destino de los Sra'thik"] = {
121802,
121803,
121804,
},
["Montura de Recluta a un amigo III"] = {
121805,
},
["Destino de los Zar'thik"] = {
121807,
121809,
121812,
},
["Sabiduría de combate"] = {
121817,
129914,
453327,
453328,
453334,
},
["Alanoche obsidiana"] = {
121820,
},
["Aura de cuerda del Shadopan"] = {
121831,
},
["Colocar cristal resonador Klaxxi"] = {
121833,
},
["Pantera de zafiro"] = {
121836,
121842,
},
["Pantera de jade"] = {
121837,
121844,
},
["Pantera de rubí"] = {
121838,
121841,
},
["Pantera de piedrasol"] = {
121839,
121843,
},
["Recoger jarra"] = {
121864,
},
["¡Te voy a hacer kraku!"] = {
121865,
127657,
127659,
},
["Invocar tonel de pólvora"] = {
121868,
},
["Spawn Unga Totem Corpse"] = {
121869,
},
["Lanzar tonel de pólvora"] = {
121870,
206200,
},
["Lanzamiento de cuchilla"] = {
121871,
121872,
121888,
},
["Powder Keg Target State"] = {
121873,
},
["Prisión de ámbar"] = {
121874,
121876,
121881,
121885,
127266,
129078,
417736,
417759,
417778,
417786,
},
["¡Ven a Ook!"] = {
121875,
},
["Hook Landing Effect"] = {
121877,
},
["Brebaje de jungla de Unga recogido"] = {
121878,
130268,
},
["¡BA-BAM!"] = {
121879,
121918,
},
["Aplastando"] = {
121883,
292897,
296458,
297272,
317175,
1231671,
},
["Corazón del caos"] = {
121884,
},
["Lanzar brebaje de jungla de Unga en la caldera"] = {
121886,
},
["Eye Trigger Ping"] = {
121887,
},
["Powder Keg Targeting"] = {
121889,
},
["Ojos que te miran"] = {
121890,
},
["Lanzar botella rota"] = {
121891,
},
["¡Enfermando de escorbuto!"] = {
121893,
},
["Invocar naranja para escorbuto"] = {
121895,
},
["Invocar pájaros"] = {
121899,
},
["Summon Scurvy Orange (Player)"] = {
121901,
},
["Cancelar Lanzamiento de cuchilla"] = {
121904,
},
["Jarra recogida"] = {
121906,
},
["Barril recogido"] = {
121907,
131760,
},
["Comiendo la naranja"] = {
121909,
},
["Escorbuto"] = {
121910,
121914,
141962,
},
["Llamando a los pájaros"] = {
121911,
},
["Vitamina C"] = {
121913,
141517,
142132,
},
["Patada en el cráneo"] = {
121915,
137707,
},
["Transformación de geist"] = {
121916,
127534,
},
["Unga Jungle Brew Keg Scaling Aura"] = {
121917,
},
["Summon Zipline"] = {
121919,
121944,
121952,
121956,
},
["Glifo de Cuerno de invierno"] = {
121920,
},
["Comer plátano"] = {
121921,
121925,
1216998,
1217000,
},
["Romper ámbar: iniciado"] = {
121922,
132572,
},
["Respond to Orange Throw"] = {
121923,
},
["Respond to Orange Pickup"] = {
121924,
},
["Unga Brew Keg Scaling Aura Cover"] = {
121926,
},
["Force Player to Ping Throw"] = {
121927,
},
["Force Player to Ping Pickup"] = {
121928,
},
["Aturdir al capitán Ook"] = {
121929,
},
["Fixate on Orange Carrier"] = {
121930,
},
["Cannon State"] = {
121932,
},
["Babam Keg Aura"] = {
121933,
},
["Brebaje de jungla de Unga"] = {
121934,
},
["Tótem de la Isla de los Monos"] = {
121936,
},
["Mirada del mono loco"] = {
121937,
},
["Soltar cerveza"] = {
121938,
122131,
123538,
130262,
217067,
1236302,
},
["Invocar cerveza"] = {
121939,
130263,
},
["Robar naranja"] = {
121940,
},
["Refresco de Bo"] = {
121941,
},
["Boss Keg Collected"] = {
121942,
},
["Unga Brew Progress Bar"] = {
121943,
},
["Send Event Cauldron Event Completion"] = {
121945,
},
["Babam Powder Kegs Aura"] = {
121946,
},
["Una manzana al día"] = {
121947,
},
["Crecimiento parasitario"] = {
121949,
122359,
123227,
123265,
123278,
123279,
123280,
123409,
123410,
123411,
123412,
123413,
123414,
123415,
124366,
124367,
124374,
124376,
168885,
276281,
},
["Frustración"] = {
121950,
257988,
1280821,
},
["Sanación del maestro cervecero Bo"] = {
121953,
},
["Cohete de Ba-Bam"] = {
121954,
121958,
},
["Aura de Sanación del maestro cervecero Bo"] = {
121955,
},
["Chihozen Binono - Costume"] = {
121959,
},
["Tajo de puño"] = {
121960,
},
["Remolino de tromba de cohetes"] = {
121962,
},
["Throw Spilled Unga Brew in Cauldron"] = {
121963,
},
["Spawn Pool of Bad Brew"] = {
121964,
},
["Bombardero de la selva"] = {
121965,
},
["Invocar cerveza derramada"] = {
121969,
123204,
},
["Deflagración de Lanzar barril"] = {
121972,
},
["Curar escorbuto"] = {
121973,
},
["Salpicar cerveza"] = {
121974,
},
["Rotura de barril"] = {
121975,
},
["Chihozen Binono Keg Aura"] = {
121976,
},
["Despawn Orange"] = {
121977,
},
["¡Escorbuto grave!"] = {
121978,
},
["Torbellino tropical"] = {
121979,
121983,
121985,
},
["Remove Grab Aura"] = {
121980,
},
["Explosión inestable"] = {
121981,
121982,
121984,
128303,
128322,
128324,
128325,
128326,
329521,
329836,
329858,
376982,
385290,
385291,
385294,
424077,
424195,
444023,
444024,
444263,
446197,
456799,
458040,
},
["Encantar arma: arma mágica"] = {
121988,
},
["Arma mágica"] = {
121992,
},
["Escalpelo de ámbar"] = {
121994,
121995,
},
["Ámbar fundido"] = {
122004,
122005,
},
["Enchantment Passive Test"] = {
122008,
},
["Lanzar jarra llameante"] = {
122010,
122022,
},
["Controlador de ola mántide"] = {
122019,
},
["The Klaxxi Council: Taxi Broadcasts"] = {
122020,
},
["Rastrear mascotas"] = {
122026,
1244920,
1244922,
},
["Poner corriente alternativa a 0"] = {
122040,
},
["Vela de barco pirata hozen"] = {
122060,
},
["Resina corrosiva"] = {
122064,
122123,
128425,
128427,
128428,
129005,
},
["Bro Grab"] = {
122068,
},
["Preparando"] = {
122069,
126681,
154331,
169400,
178402,
208439,
230153,
276438,
277807,
295289,
359626,
361332,
361416,
361468,
361647,
384419,
384438,
384457,
397573,
398435,
398655,
398656,
398657,
398658,
399325,
400500,
400502,
403918,
405326,
406583,
406586,
410546,
411849,
422072,
423519,
439170,
1246767,
1249576,
1287236,
},
["The Klaxxi Council: Kill Credit"] = {
122070,
},
["Copiar salud"] = {
122074,
},
["Proc en cualquier golpe dañino"] = {
122077,
},
["Miedo a la muerte"] = {
122078,
296810,
},
["Bomb Runner"] = {
122079,
},
["Bomba de playa"] = {
122080,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Bumbaaa de Bomba de playa"] = {
122087,
},
["Escort In Progress"] = {
122088,
122089,
},
["Fiery Aura LARGE"] = {
122091,
},
["Bamburizado"] = {
122099,
},
["Bengala de cañón"] = {
122101,
},
["Impacto de cañón"] = {
122103,
125456,
270013,
436216,
},
["Invocar a Batu"] = {
122104,
},
["Elegido de Elune"] = {
122114,
},
["Miedo al abandono"] = {
122119,
},
["Miedo a las alturas"] = {
122120,
1301304,
1301323,
1301325,
1301327,
1301329,
1302835,
1313538,
1321888,
1329772,
},
["Yak muy malo"] = {
122124,
},
["Charco de resina corrosiva"] = {
122125,
},
["Throw Keg Visual"] = {
122129,
},
["Cortezanillo"] = {
122134,
},
["Summon Ghosts from Urns - Summons"] = {
122137,
},
["Invocar emboscador de Unga"] = {
122148,
},
["Aceleración"] = {
122149,
138703,
143411,
198923,
198924,
214120,
214128,
216715,
216831,
216908,
231421,
278253,
296086,
385368,
471755,
1215073,
1215074,
1215078,
1246836,
},
["Apoyo de Rikkitun"] = {
122153,
},
["Redirección de Kil'ruk"] = {
122156,
},
["Garras de acero"] = {
122157,
},
["Ángel de la muerte"] = {
122158,
123075,
131767,
141859,
148652,
},
["Morral de cerveza pandaren"] = {
122159,
},
["Atracar"] = {
122161,
142228,
142269,
142270,
142272,
148676,
148677,
148681,
157742,
157744,
157756,
449248,
449276,
449277,
449279,
1222466,
1222468,
},
["Motherseed Visual Aura"] = {
122162,
},
["Montar barril"] = {
122163,
122169,
},
["Levitar semilla madre"] = {
122165,
},
["Reverse Cast Reave"] = {
122166,
},
["Cosmetic - Loot Sparkles - GREEN"] = {
122170,
},
["Canto Rikkitun"] = {
122171,
122957,
128415,
},
["Invocar aparición ancestral"] = {
122172,
},
["Forcecast Summon Ancient Haunt"] = {
122173,
},
["Recuperar restos"] = {
122177,
122187,
122188,
},
["Invocar gran pájaro"] = {
122178,
},
["Orbe de las Sombras"] = {
122183,
},
["Invocar acechador de barril"] = {
122184,
125918,
},
["Health Stalker"] = {
122185,
},
["Portal Effect: Unga Ingoo"] = {
122186,
},
["Remedio hozen antiguo"] = {
122190,
},
["Brebaje rejuvenecedor de Bo"] = {
122192,
122194,
123898,
123908,
126667,
},
["Kill Credit WEST"] = {
122195,
},
["Kill Credit SOUTHEAST"] = {
122196,
},
["Kill Credit NORTHEAST"] = {
122197,
},
["Objetivo sónico"] = {
122201,
},
["Quest - Townlong Steppes - Destroy Yak"] = {
122202,
},
["Barrel Targeting"] = {
122205,
122537,
},
["Licor Panza Férrea"] = {
122206,
},
["Llamarada de jade"] = {
122208,
122210,
},
["Invocar al Atracavientos"] = {
122209,
},
["Quemadura de jade"] = {
122211,
},
["Jade Blaze Periodic (DNT)"] = {
122212,
},
["Hui gigante"] = {
122213,
},
["Set Anchor Point"] = {
122219,
},
["Reverse Cast Ride S3 (Seat 1 target)"] = {
122227,
},
["Reverse Cast Ride S4 (Seat 2 Target)"] = {
122228,
},
["Brea cristalizada"] = {
122246,
},
["Scan for Cannonneers"] = {
122247,
},
["Light's Hammer Cosmetic"] = {
122257,
122258,
158407,
158408,
338929,
},
["Cerveza maldita"] = {
122260,
},
["PRK Test II"] = {
122261,
},
["Horde Intro Alliance Cannonfire Trails"] = {
122262,
},
["Complete \"Make A Fighter Out of Me\" Clean Up"] = {
122264,
},
["Cancel Aura: Angel of Death Preview"] = {
122265,
},
["Reliquia del páramo"] = {
122266,
122273,
},
["Sigilo del páramo"] = {
122267,
122274,
},
["Emblema del páramo"] = {
122268,
122275,
},
["Insignia del páramo"] = {
122269,
122276,
},
["Distintivo del páramo"] = {
122270,
122277,
},
["Shomi Kill Credit"] = {
122271,
124304,
124306,
},
["Shomi Quest Giver Record On"] = {
122272,
},
["Mitigar daño"] = {
122278,
123715,
175395,
},
["Elixir de sanación"] = {
122280,
122281,
427296,
428439,
467281,
},
["Netherstorm - BG - Counter"] = {
122297,
155438,
},
["Fei Li Guardian Aura"] = {
122298,
},
["Cancel Impaling Spear"] = {
122299,
},
["Maligno psíquico visual"] = {
122300,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["Marca de las catacumbas"] = {
122309,
122319,
},
["Sigilo de las catacumbas"] = {
122310,
122320,
},
["Emblema de las catacumbas"] = {
122311,
122321,
},
["Medallón de las catacumbas"] = {
122312,
122322,
},
["Símbolo de las catacumbas"] = {
122313,
122323,
},
["Sigilo de compasión"] = {
122314,
122324,
},
["Sigilo de fidelidad"] = {
122315,
122325,
},
["Sigilo de gracia"] = {
122316,
122326,
},
["Sigilo de paciencia"] = {
122317,
122327,
},
["Sigilo de devoción"] = {
122318,
122328,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 4"] = {
122330,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 3"] = {
122331,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 2"] = {
122332,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Cosmetic - Soul Trap"] = {
122335,
},
["Anillo sónico"] = {
122336,
},
["Mil puños"] = {
122337,
},
["Elegir a Fei Li"] = {
122338,
},
["Elegir a Flor Nevada"] = {
122339,
},
["Elegir a Yalia Murmullo Sensato"] = {
122340,
},
["Scene Timer 01"] = {
122341,
},
["Locate Paragon 4 Quest Credit"] = {
122342,
},
["Cut to Black"] = {
122343,
},
["Has Barrel"] = {
122345,
},
["Asignación de barril"] = {
122346,
122347,
130294,
},
["Aura corrosiva"] = {
122348,
122349,
},
["Barrels"] = {
122353,
},
["Invocar a Flor Nevada"] = {
122356,
},
["Invocar a Yalia Murmullo Sensato"] = {
122357,
},
["Hozen Pirate Ship Sail Back"] = {
122361,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Clear Barrel Delivery"] = {
122363,
},
["Plano de la muerte"] = {
122364,
140833,
140834,
140835,
140836,
140837,
140838,
157359,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Moldear vida"] = {
122370,
122784,
124136,
},
["Terror de los hozen"] = {
122373,
},
["Forcecast Hozenbane"] = {
122374,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Soltar barril"] = {
122376,
212582,
289034,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Zhu's Despair: Quintessence Repo Yi-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
},
["Armadura para piernas de escamas de hierro"] = {
122386,
124128,
},
["Armadura para piernas Cuerosombrío"] = {
122387,
124129,
},
["Armadura para piernas Odiocrín"] = {
122388,
124127,
},
["Golpe de ámbar"] = {
122389,
},
["Shoot Crossbow"] = {
122391,
165426,
182106,
},
["Hilo de hechizo cerúleo superior"] = {
122392,
125555,
},
["Hilo de hechizo perlescente superior"] = {
122393,
125554,
},
["Luchar por el control"] = {
122395,
},
["Disparar el defensor"] = {
122397,
},
["Deflagración de ámbar"] = {
122398,
122402,
133603,
143967,
312246,
312261,
},
["¡Cobardes!"] = {
122399,
},
["Frenesí de pescado"] = {
122404,
},
["Lluvia de espadas"] = {
122406,
122407,
239081,
239082,
239083,
393270,
393278,
393282,
393289,
},
["Golpe Kor'thik"] = {
122409,
123962,
123963,
},
["Lanzar mano principal"] = {
122410,
},
["Rik Rik enfadado"] = {
122411,
},
["Arrojar"] = {
122413,
122418,
122420,
185902,
185903,
185966,
185979,
291784,
291786,
295851,
323483,
353867,
353878,
353881,
355653,
359951,
361739,
369316,
369323,
369325,
369326,
369961,
370495,
370705,
371996,
372364,
374584,
374639,
385265,
385320,
385321,
385324,
391864,
393249,
398891,
398892,
398897,
398991,
399004,
399007,
399013,
399014,
399028,
399029,
413144,
421762,
421767,
448216,
448217,
448297,
450185,
465406,
1213351,
1213702,
1214702,
1216973,
1219208,
1219404,
1282221,
1282223,
},
["Escupiendo cerveza"] = {
122414,
},
["Spewing Brew (Catch)"] = {
122417,
},
["Patada a la barrica"] = {
122419,
},
["Flecha con punta empapada en brea"] = {
122423,
126328,
129119,
},
["Fuego de brebaje encendido"] = {
122424,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Corcho destapado"] = {
122436,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Sha activo"] = {
122438,
},
["Quest - Townlong Steppes - Summon Protector Yi"] = {
122441,
},
["Invocar a Lao-Chen"] = {
122442,
122459,
122463,
125250,
},
["Drenaje de energía & 50% salud"] = {
122452,
},
["Oro activo"] = {
122453,
124176,
},
["Pisotón de tortuga"] = {
122462,
122466,
122469,
},
["Desmaterializarse"] = {
122464,
122465,
353361,
353362,
357819,
},
["Toque de karma"] = {
122470,
124280,
125174,
},
["Ping - Player is <= 50% Health"] = {
122471,
},
["Ping - Player is <= 25% Health"] = {
122472,
},
["Generic - Register with Demon Creator as Health Listener"] = {
122476,
},
["Ookie's Keg Aura"] = {
122478,
},
["Snatch Master's Flame Backup Aura Timer"] = {
122483,
},
["Forced Open Edict of Temperance"] = {
122484,
},
["Comer pescado"] = {
122485,
122493,
164468,
168473,
182518,
182520,
210187,
214223,
1307051,
},
["Forced Open Edict of Temperance Aura"] = {
122486,
},
["Aspecto del halcón"] = {
122487,
204593,
204597,
},
["Aspecto del guepardo"] = {
122489,
186257,
186258,
186283,
203233,
263829,
343241,
356781,
391082,
391337,
},
["Aspecto de la manada"] = {
122490,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Cosmetic Shadow Channel"] = {
122499,
177757,
184330,
184801,
},
["Agigantar"] = {
122500,
},
["Poder de zanahoria"] = {
122501,
},
["Arroz cohete"] = {
122502,
},
["Ámbar ardiente"] = {
122503,
122504,
123020,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Consumir ámbar"] = {
122516,
123156,
},
["Clear Has Barrel"] = {
122518,
},
["Trigger Lao-Chin Holdout Turn-in Despawn"] = {
122521,
},
["Drain Barrel (Top)"] = {
122522,
},
["Quemar cadáver de mántide"] = {
122523,
},
["Summon Mantid Shooting Gallery Boss Aura"] = {
122525,
},
["Summon Mantid Shooting Gallery Boss"] = {
122526,
},
["Espíritu de ondina"] = {
122529,
122564,
122567,
123309,
123311,
},
["Rude Wakening: Boss Whisper 1"] = {
122530,
},
["Flying Boss Kill Credit"] = {
122533,
},
["Rude Wakening: Sonic Pulse"] = {
122536,
},
["Caparazón de ámbar"] = {
122540,
},
["Rude Wakening: Malik Rises"] = {
122544,
},
["See Quest Invis 06 (Paragon 2)"] = {
122545,
},
["Quest - Brew Explosion Visual"] = {
122546,
},
["Boss Proximity Aura"] = {
122548,
},
["Teletransporte al Festival de la Cerveza Lunar"] = {
122549,
},
["Rude Wakening: Trigger Malik 01"] = {
122550,
},
["Limpiando estantería"] = {
122553,
},
["The Challenger's Ring: Summon Snow Blossom Actor"] = {
122554,
},
["Mutación concentrada"] = {
122556,
},
["The Challenger's Ring: Summon Snow Blossom Fighter"] = {
122557,
},
["Generic - Timer Aura"] = {
122558,
},
["See Corpse Aura"] = {
122559,
},
["Invisible Corpse Aura"] = {
122560,
},
["Force Nearby Players to Phase Update"] = {
122561,
},
["Invocar a Nurong"] = {
122563,
124159,
125249,
129162,
},
["Entrenando a Shomi"] = {
122565,
},
["Start Spyglass Camera"] = {
122566,
},
["Yelmo de guardaespíritus"] = {
122568,
},
["Sobrehombros de guardaespíritus"] = {
122569,
},
["Coraza de guardaespíritus"] = {
122570,
},
["Guanteletes de guardaespíritus"] = {
122571,
},
["Quijotes de guardaespíritus"] = {
122572,
},
["Brazales de guardaespíritus"] = {
122573,
},
["Botas de guardaespíritus"] = {
122574,
},
["Cinturón de guardaespíritus"] = {
122575,
},
["Yelmo de forja fantasma"] = {
122576,
},
["Sobrehombros de forja fantasma"] = {
122577,
},
["Coraza de forja fantasma"] = {
122578,
},
["Guanteletes de forja fantasma"] = {
122579,
},
["Quijotes de forja fantasma"] = {
122580,
},
["Brazales de forja fantasma"] = {
122581,
},
["Botas de forja fantasma"] = {
122582,
},
["Cinturón de forja fantasma"] = {
122583,
},
["Yelmo de acero ligero"] = {
122584,
},
["Sobrehombros de acero ligero"] = {
122585,
},
["Coraza de acero ligero"] = {
122586,
},
["Guanteletes de acero ligero"] = {
122587,
},
["Quijotes de acero ligero"] = {
122588,
},
["Brazales de acero ligero"] = {
122589,
},
["Botas de acero ligero"] = {
122590,
},
["Cinturón de acero ligero"] = {
122591,
},
["Yelmo de guardaespíritus magistral"] = {
122592,
},
["Sobrehombros de guardaespíritus magistrales"] = {
122593,
},
["Coraza de guardaespíritus magistral"] = {
122594,
},
["Guanteletes de guardaespíritus magistrales"] = {
122595,
},
["Quijotes de guardaespíritus magistrales"] = {
122596,
},
["Brazales de guardaespíritus magistrales"] = {
122597,
},
["Botas de guardaespíritus magistrales"] = {
122598,
},
["Cinturón de guardaespíritus magistral"] = {
122599,
},
["Yelmo de acero ligero magistral"] = {
122608,
},
["Sobrehombros de acero ligero magistrales"] = {
122609,
},
["Coraza de acero ligero magistral"] = {
122610,
},
["Guanteletes de acero ligero magistrales"] = {
122611,
},
["Quijotes de acero ligero magistrales"] = {
122612,
},
["Brazales de acero ligero magistrales"] = {
122613,
},
["Botas de acero ligero magistrales"] = {
122614,
},
["Cinturón de acero ligero magistral"] = {
122615,
},
["Yelmo de regreso de contendiente"] = {
122616,
},
["Sobrehombros de regreso de contendiente"] = {
122617,
},
["Coraza de regreso de contendiente"] = {
122618,
},
["Guanteletes de regreso de contendiente"] = {
122619,
},
["Quijotes de regreso de contendiente"] = {
122620,
},
["Brazales de regreso de contendiente"] = {
122621,
},
["Botas de regreso de contendiente"] = {
122622,
},
["Cinturón de regreso de contendiente"] = {
122623,
},
["Yelmo de espíritu de contendiente"] = {
122624,
},
["Sobrehombros de espíritu de contendiente"] = {
122625,
},
["Coraza de espíritu de contendiente"] = {
122626,
},
["Guanteletes de espíritu de contendiente"] = {
122627,
},
["Quijotes de espíritu de contendiente"] = {
122628,
},
["Brazales de espíritu de contendiente"] = {
122629,
},
["Botas de espíritu de contendiente"] = {
122630,
},
["Cinturón de espíritu de contendiente"] = {
122631,
},
["Hebilla de acero vivo"] = {
122632,
131467,
},
["Llave esqueleto fantasmal"] = {
122633,
130100,
},
["Escudo de acero ligero"] = {
122635,
},
["Escudo de guardaespíritus"] = {
122636,
},
["Hacha Forjalambre"] = {
122637,
},
["Hoja de forja fantasma"] = {
122638,
},
["Martillo fantasmal"] = {
122639,
},
["Exterminador hojaespíritu"] = {
122640,
},
["Fragmento de fantasma"] = {
122641,
},
["Escudo de acero ligero magistral"] = {
122642,
},
["Escudo de guardaespíritus magistral"] = {
122643,
},
["Hacha Forjalambre magistral"] = {
122644,
},
["Hoja de forja fantasma magistral"] = {
122645,
},
["Martillo fantasmal magistral"] = {
122646,
},
["Exterminador hojaespíritu magistral"] = {
122647,
},
["Fragmento de fantasma magistral"] = {
122648,
},
["Coraza del atracador fantasma"] = {
122649,
},
["Guanteletes del atracador fantasma"] = {
122650,
},
["Coraza de acero vivo"] = {
122651,
},
["Guanteletes de acero vivo"] = {
122652,
},
["Coraza de acero antiguo"] = {
122653,
},
["Guanteletes de acero antiguo"] = {
122654,
},
["Villagers Greet You"] = {
122657,
122658,
},
["Cosmetic - Drink In Chair"] = {
122659,
},
["JEWELCRAFTING TEMPLATE"] = {
122660,
},
["Sortija ornamentada"] = {
122661,
},
["Collar de fuego de sombras"] = {
122662,
},
["Pistacita de visión"] = {
122663,
},
["Corazón de la tierra"] = {
122664,
},
["Sortija oscura de pistacita"] = {
122665,
},
["Sello de Lord"] = {
122666,
},
["Anillo de caída del león"] = {
122667,
},
["Sortija de sangre"] = {
122668,
},
["Reflejo del mar"] = {
122669,
},
["Amuleto arrasagólem"] = {
122670,
},
["Cadena de viuda"] = {
122671,
},
["Aro de mago celestial"] = {
122672,
},
["Colgante de ópalo tigre"] = {
122673,
},
["Ojo de sierpe delicado"] = {
122674,
},
["Ojo de sierpe llamativo"] = {
122675,
},
["Ojo de sierpe luminoso"] = {
122676,
},
["Ojo de sierpe chispeante"] = {
122677,
},
["Ojo de sierpe sólido"] = {
122678,
},
["Ojo de sierpe sutil"] = {
122679,
},
["Ojo de sierpe liso"] = {
122680,
},
["Ojo de sierpe rígido"] = {
122681,
},
["Ojo de sierpe rápido"] = {
122682,
},
["Ojo de sierpe preciso"] = {
122683,
},
["Ojo de sierpe fracturado"] = {
122684,
},
["Ojo de sierpe ostentoso"] = {
122685,
},
["Reliquia de aterrasierpe"] = {
122686,
122696,
},
["Talismán de diez canciones"] = {
122687,
122697,
},
["Trenza de diez canciones"] = {
122688,
122698,
},
["Nudo de diez canciones"] = {
122689,
122699,
},
["Distintivo de aterrasierpe"] = {
122690,
122700,
},
["Reliquia de Kypari Zar"] = {
122691,
122701,
},
["Sigilo de Kypari Zar"] = {
122692,
122702,
},
["Emblema de Kypari Zar"] = {
122693,
122703,
},
["Insignia de Kypari Zar"] = {
122694,
122704,
},
["Distintivo de Kypari Zar"] = {
122695,
122705,
},
["Cancelación de ruido"] = {
122706,
122707,
},
["Yak de gran expedición"] = {
122708,
122729,
},
["Fuerza y reverberación"] = {
122713,
122718,
314333,
314385,
314431,
314432,
},
["Prontitud de los eremitas"] = {
122714,
},
["Portal Effect: Shado-Pan Garrison"] = {
122716,
138816,
138819,
},
["Portal: Cuartel del Shadopan"] = {
122717,
138818,
},
["Reuniendo sombra"] = {
122720,
},
["Recoger sombra"] = {
122721,
122722,
122723,
122724,
},
["Emitir sombra"] = {
122725,
},
["Portal: Shan'ze Dao"] = {
122726,
},
["Portal Effect: Shan'ze Dao"] = {
122727,
},
["A Cry in the Dark: Trigger Set 01"] = {
122728,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Jade Raccoon Despawn"] = {
122733,
},
["Conos rotos"] = {
122737,
},
["Convertir"] = {
122740,
123119,
308380,
},
["The Challenger's Ring: Despawn Summons"] = {
122742,
},
["The Challenger's Ring: Summon Yalia Sagewhisper Fighter"] = {
122746,
},
["Llamada de los espíritus lastimeros"] = {
122747,
},
["Pececillo"] = {
122748,
},
["Pedir al místico Gorro de Ave que se vaya"] = {
122750,
},
["Pedir al primo Manos Torpes que se vaya"] = {
122751,
},
["Puntos débiles"] = {
122757,
123235,
123423,
123424,
123425,
123426,
123427,
123428,
},
["Exhalar"] = {
122760,
122761,
418269,
418308,
},
["Abandonar Círculo del Contendiente"] = {
122762,
},
["Snow Blossom Guardian Aura"] = {
122765,
},
["Yalia Guardian Aura"] = {
122766,
},
["Sombras aterradoras"] = {
122767,
122768,
125843,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["Difuminar magia"] = {
122783,
},
["Haz de ámbar"] = {
122785,
128110,
},
["Pata rota"] = {
122786,
123500,
163685,
},
["The Challenger's Ring: Summon Yalia Actor"] = {
122787,
},
["Update Phases and Summon Rocks"] = {
122788,
},
["Bubbling Amber"] = {
122790,
122977,
125719,
128912,
},
["Yi Guardian Aura"] = {
122793,
},
["Derribo de ámbar"] = {
122798,
},
["Bound With Wood: Create Wood"] = {
122817,
},
["Polvo de dragonilla"] = {
122823,
122825,
122826,
122833,
},
["Test Vehicle"] = {
122824,
147984,
},
["Venda del Shadopan"] = {
122829,
},
["Chao Guardian Aura"] = {
122830,
},
["Aplastar dragonilla"] = {
122834,
},
["Blasterboot Jump 02"] = {
122836,
},
["Summon Kaz'tik Visual"] = {
122837,
},
["Tajo de tempestad"] = {
122838,
122839,
122842,
122850,
122853,
122854,
125689,
125690,
125692,
472662,
},
["Cielo de sha activo"] = {
122841,
},
["Blasterboot Jump 01"] = {
122846,
},
["Blasterboot Visual"] = {
122848,
},
["Bramido de perro"] = {
122849,
},
["Alerta de banda: me encuentro en aguas purificadoras"] = {
122851,
},
["Aliento de sol"] = {
122855,
123105,
},
["Los perros me odian"] = {
122856,
},
["Cancel Fixate Aura on Players"] = {
122859,
},
["Estandarte del loto dorado"] = {
122863,
},
["QA Test Stun"] = {
122865,
},
["QA Test Root"] = {
122866,
},
["QA Test Proc Root"] = {
122867,
},
["QA Test Proc Stun"] = {
122868,
},
["QA Test Fear"] = {
122869,
},
["QA Test Horror"] = {
122870,
},
["Provocación de perro"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Cyclone"] = {
122878,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["Descarga inestable"] = {
122881,
122907,
122938,
1285388,
1285446,
},
["QA Test Silence"] = {
122882,
},
["QA Test Charm"] = {
122883,
},
["QA Test 50% snare"] = {
122885,
},
["QA Test 70% Snare"] = {
122886,
},
["QA Test Interrupt"] = {
122887,
},
["QA Test 25% Heal Reduction"] = {
122889,
},
["QA Test Sprint"] = {
122891,
},
["QA Test Damage Absorb"] = {
122892,
},
["QA Test Heal Absorb"] = {
122893,
},
["Reliquia arácnida"] = {
122896,
122901,
},
["Sigilo arácnido"] = {
122897,
122902,
},
["Emblema arácnido"] = {
122898,
122903,
},
["Insignia arácnida"] = {
122899,
122904,
},
["Distintivo arácnido"] = {
122900,
122905,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["QA Test Cast 50% Speed Reduction"] = {
122909,
},
["QA Test Cast 100% Speed Reduction"] = {
122910,
},
["Houndmaster Dog Chow"] = {
122911,
},
["Shinyseed Visual Aura"] = {
122915,
},
["Houndmaster Braun Eaten"] = {
122916,
},
["Reliquia del sueño dorado"] = {
122917,
122922,
},
["Sigilo del sueño dorado"] = {
122918,
122923,
},
["Emblema del sueño dorado"] = {
122919,
122924,
},
["Insignia del sueño dorado"] = {
122920,
122925,
},
["Distintivo del sueño dorado"] = {
122921,
122926,
},
["Dog Leap Boss"] = {
122927,
122929,
122932,
},
["Carraspear"] = {
122933,
},
["Recoger flor"] = {
122934,
},
["Keg Delivery Credit"] = {
122935,
},
["Rescue Captive Spirit Ping"] = {
122937,
},
["Levitar rocas"] = {
122940,
},
["Summon Kaz'tik Precast"] = {
122943,
},
["Iyyokuk's Amber State"] = {
122945,
},
["Invocar sha inestable"] = {
122946,
122952,
122953,
122954,
},
["Statue Freeze Standing Anim Kit"] = {
122947,
},
["Golpe invisible"] = {
122949,
122982,
122994,
123017,
125242,
},
["Mama Stormstout's Amber State"] = {
122951,
},
["Rugido incitante"] = {
122959,
309675,
},
["Elder Shu Bandage Visual"] = {
122961,
},
["Quest - Townlong Steppes - Summon Chao the Voice"] = {
122971,
},
["Salvaguarda"] = {
122972,
122973,
223657,
223658,
259121,
335196,
335198,
401467,
424654,
424655,
1251390,
1251392,
1251393,
1285978,
},
["Tormenta celestial"] = {
122976,
123013,
138634,
138637,
198053,
1234752,
},
["Invocar terror encarnado"] = {
122995,
122996,
},
["Corrupción celestial"] = {
122997,
},
["Lingüista Arcano"] = {
122998,
122999,
210086,
},
["Atemorizar"] = {
123011,
123012,
123018,
434779,
434808,
},
["Ámbar volátil"] = {
123014,
123198,
},
["Han's Amber State"] = {
123015,
},
["Enfoque celestial"] = {
123016,
},
["Caída en picado sónica"] = {
123021,
123029,
123057,
123065,
128112,
},
["Invocar terror diminuto"] = {
123026,
123027,
123038,
123508,
},
["Ira de los Shan'ze"] = {
123031,
},
["Esfera oscura"] = {
123034,
123364,
123366,
},
["Mantid Barrel Interact"] = {
123035,
},
["Terror"] = {
123036,
128268,
242391,
},
["Player Throw Barrel"] = {
123039,
},
["Dominamentes"] = {
123040,
132604,
200174,
284485,
292573,
382109,
1230339,
1280137,
},
["Create Stunned White Petal Carp Item"] = {
123041,
},
["Comprobar combate"] = {
123042,
123650,
},
["Quest - Townlong Steppes - Summon Lao-Chin"] = {
123046,
},
["Lao-Chin Guardian Aura"] = {
123047,
},
["Invocar a Han Cerveza de Trueno"] = {
123048,
},
["Robo de poder"] = {
123050,
200010,
262484,
262485,
284621,
284622,
343727,
382126,
1237293,
1237294,
1237298,
1237299,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["Invocar carpa Pétalo Níveo aturdida"] = {
123056,
},
["Desestabilizar"] = {
123059,
157657,
163466,
263902,
334688,
334695,
351091,
351092,
352886,
359688,
372632,
408805,
413070,
},
["Liberarse"] = {
123060,
146708,
154147,
154152,
160823,
160827,
160833,
168509,
203219,
257325,
286778,
303675,
1223090,
1224419,
},
["Pesca de Ren"] = {
123061,
},
["Espabilar Verdemar"] = {
123064,
},
["Lluvia celestial"] = {
123067,
125075,
},
["Comer gacela: carne"] = {
123068,
},
["Comer gacela: hueso"] = {
123069,
},
["Comer gacela"] = {
123070,
},
["Item - Death Knight T14 DPS 2P Bonus"] = {
123077,
},
["Item - Death Knight T14 DPS 4P Bonus"] = {
123078,
},
["Item - Death Knight T14 Blood 2P Bonus"] = {
123079,
},
["Item - Death Knight T14 Blood 4P Bonus"] = {
123080,
},
["Mordacidad"] = {
123081,
},
["Item - Druid T14 Balance 2P Bonus"] = {
123082,
},
["Item - Druid T14 Balance 4P Bonus"] = {
123083,
},
["Item - Druid T14 Feral 2P Bonus"] = {
123084,
},
["Item - Druid T14 Feral 4P Bonus"] = {
123085,
},
["Item - Druid T14 Guardian 2P Bonus"] = {
123086,
},
["Item - Druid T14 Guardian 4P Bonus"] = {
123087,
},
["Item - Druid T14 Restoration 2P Bonus"] = {
123088,
},
["Item - Druid T14 Restoration 4P Bonus"] = {
123089,
},
["Item - Hunter T14 2P Bonus"] = {
123090,
},
["Item - Hunter T14 4P Bonus"] = {
123091,
},
["Sonic Divebomb Visual"] = {
123094,
},
["Taran Zhu Kill - Achievement"] = {
123095,
},
["Master Snowdrift Kill - Achievement"] = {
123096,
},
["Item - Mage T14 2P Bonus"] = {
123097,
},
["Item - Mage T14 4P Bonus"] = {
123101,
},
["Item - Paladin T14 Holy 2P Bonus"] = {
123102,
},
["Item - Paladin T14 Holy 4P Bonus"] = {
123103,
},
["Item - Paladin T14 Protection 2P Bonus"] = {
123104,
},
["Item - Paladin T14 Protection 4P Bonus"] = {
123107,
},
["Item - Paladin T14 Retribution 2P Bonus"] = {
123108,
},
["Item - Paladin T14 Retribution 4P Bonus"] = {
123110,
},
["Item - Priest T14 Healer 2P Bonus"] = {
123111,
},
["Item - Priest T14 Healer 4P Bonus"] = {
123113,
},
["Item - Priest T14 Shadow 2P Bonus"] = {
123114,
},
["Item - Priest T14 Shadow 4P Bonus"] = {
123115,
},
["Item - Rogue T14 2P Bonus"] = {
123116,
},
["Sha Corruption Cosmetic"] = {
123117,
},
["Pulverizador"] = {
123121,
123249,
141355,
141415,
141426,
141492,
141493,
141494,
160932,
231856,
},
["Item - Rogue T14 4P Bonus"] = {
123122,
},
["Item - Shaman T14 Elemental 2P Bonus"] = {
123123,
},
["Item - Shaman T14 Elemental 4P Bonus"] = {
123124,
},
["Cosmetic Sha Corruption"] = {
123125,
},
["CK TEST STATE FX"] = {
123131,
},
["Item - Shaman T14 Enhancement 2P Bonus"] = {
123132,
},
["Item - Shaman T14 Enhancement 4P Bonus"] = {
123133,
},
["Item - Shaman T14 Restoration 2P Bonus"] = {
123134,
},
["Item - Shaman T14 Restoration 4P Bonus"] = {
123135,
},
["Item - Warlock T14 2P Bonus"] = {
123136,
},
["Robando brebaje"] = {
123137,
},
["Item - Warlock T14 4P Bonus"] = {
123141,
},
["Item - Warrior T14 DPS 2P Bonus"] = {
123142,
},
["Invocar barril robado"] = {
123143,
},
["Item - Warrior T14 DPS 4P Bonus"] = {
123144,
},
["Cerveza del pavor"] = {
123145,
},
["Item - Warrior T14 Protection 2P Bonus"] = {
123146,
},
["Item - Warrior T14 Protection 4P Bonus"] = {
123147,
},
["Crear cerveza del pavor"] = {
123148,
},
["Item - Monk T14 Windwalker 2P Bonus"] = {
123149,
},
["Item - Monk T14 Windwalker 4P Bonus"] = {
123150,
},
["Verter cerveza del pavor"] = {
123151,
},
["Item - Monk T14 Mistweaver 2P Bonus"] = {
123152,
},
["Item - Monk T14 Mistweaver 4P Bonus"] = {
123153,
},
["Fists of Fury Visual Target"] = {
123154,
},
["Analgésico"] = {
123155,
123211,
123688,
127703,
127704,
128202,
},
["Item - Monk T14 Brewmaster 2P Bonus"] = {
123157,
},
["Item - Monk T14 Brewmaster 4P Bonus"] = {
123159,
},
["Grulla de montar carmesí"] = {
123160,
},
["Cosmetic - Sit Chair Med (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
123161,
},
["Kill Credit - Widow Greenpaw"] = {
123163,
},
["Espolvorear polvo de espíritu"] = {
123164,
},
["Invocar a Lya"] = {
123172,
123186,
},
["Paso de viento"] = {
123173,
123175,
123180,
123459,
123460,
123462,
},
["Kill Credit - Pandriarch Windfur"] = {
123174,
},
["Kill Credit - Pandriarch Bramblestaff"] = {
123176,
},
["Kill Credit - Pandriarch Goldendraft"] = {
123178,
},
["Asustada"] = {
123181,
123263,
},
["Yak de kafa"] = {
123182,
},
["Protección de Golpe arrasador"] = {
123183,
},
["Campo de disonancia"] = {
123184,
123255,
123596,
123627,
124856,
124945,
128353,
},
["Sun Breath Trigger"] = {
123185,
},
["Invocar a Olon"] = {
123187,
},
["Invocar a Vu"] = {
123188,
},
["Kill Credit 01"] = {
123190,
},
["Kill Credit 02"] = {
123191,
},
["Brewmaster 03 Stage 1 Complete"] = {
123195,
},
["Brewmaster Bo Escorted"] = {
123196,
123201,
},
["Lanzar barril explosivo"] = {
123199,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["Transform: Kil'ruk the Wind-Reaver"] = {
123202,
},
["Invocar saurok dominado"] = {
123203,
},
["Dominación de Shao-Tien"] = {
123205,
125156,
},
["Mogu'shan Palace - Loot Jade Quilin"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilin Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilin Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Worldstate Update"] = {
123210,
},
["Reptador de costas"] = {
123212,
},
["Cuervo gilneano"] = {
123214,
},
["Mantid Barrel Active"] = {
123215,
},
["Himno de batalla"] = {
123216,
123219,
123223,
298717,
},
["Mantid Barrel Inactive"] = {
123218,
},
["Haz de control mental de Iyyokuk"] = {
123220,
},
["Summon Jade Quilen for Looting"] = {
123224,
},
["Horquilla de perdición"] = {
123226,
},
["Haz de estasis mántide"] = {
123228,
},
["Sha Can Awe: Anduin Guardian Controller"] = {
123230,
},
["Grummle Booth A"] = {
123236,
},
["Grummle Booth B"] = {
123240,
},
["Cho's Teapot MASTER"] = {
123246,
},
["Invocar jefe saurok dominado"] = {
123247,
},
["Proteger"] = {
123250,
123493,
123494,
123505,
130589,
130590,
130592,
221521,
221524,
221528,
},
["Riña"] = {
123251,
123253,
150525,
150530,
193667,
202034,
217888,
},
["Dread Shadows Cancel"] = {
123252,
},
["Invocar a Papá Rikkitun"] = {
123256,
},
["Forked Blade Visual"] = {
123261,
},
["Invocar hoja ahorquillada"] = {
123264,
},
["Snow Mound State Visual"] = {
123269,
},
["Cántico de los Rikkitun"] = {
123270,
},
["Mogu Ritual Beam"] = {
123271,
},
["Golden Mogu Statue Opened Aura"] = {
123276,
},
["Machacar estatua dorada"] = {
123277,
123283,
123284,
123285,
},
["Golden Mogu Statue Closed Aura"] = {
123281,
},
["Summon Chao for Ring Transition"] = {
123282,
},
["Summon Chao for Fight"] = {
123286,
},
["Golden Mogu Statue Destroyed Aura"] = {
123291,
},
["Cancel Chao Fight Aura"] = {
123294,
},
["Invocar atacante saurok"] = {
123295,
},
["Summon Mogu Caster Attacker"] = {
123296,
},
["Summon Mogu Melee Attacker"] = {
123297,
},
["Forcecast Summon Saurok Attacker"] = {
123298,
},
["Forcecast Summon Mogu Melee Attacker"] = {
123299,
},
["Forcecast Summon Mogu Caster Attacker"] = {
123300,
},
["Quemar estandarte Shao-Tien"] = {
123301,
},
["Desenjaular mascota"] = {
123302,
},
["Podando"] = {
123303,
123304,
160328,
374519,
},
["Árbol recortado"] = {
123305,
},
["Summmon Vehicle"] = {
123306,
},
["Árbol completado"] = {
123307,
},
["Ver árbol sin forma"] = {
123308,
},
["Ver árbol con forma"] = {
123310,
},
["Stay A While Scene"] = {
123312,
},
["Player Farm - Criteria Debug - All Parched Green Cabbage"] = {
123313,
},
["Force Player to Summon Scene"] = {
123314,
},
["Invocar cazadora"] = {
123315,
},
["Player Farm Quest Invisibility 27"] = {
123316,
},
["Cielo nocturno"] = {
123318,
},
["Ping Cho: Start"] = {
123319,
},
["Ping Cho: Tree Start"] = {
123320,
},
["Ping Cho: Tree Finish"] = {
123321,
},
["Ping Cho: Paint Start"] = {
123322,
},
["Ping Cho: Paint Finish Anduin"] = {
123323,
},
["Ping Cho: Paint Finish Sexy"] = {
123324,
},
["Ping Cho: Paint Finish Abstract"] = {
123325,
},
["Ping Cho: Paint Finish Heroic"] = {
123326,
},
["Ping Cho: Bird Start"] = {
123327,
},
["Ping Cho: Bird Finish"] = {
123328,
},
["Ping Cho: UNUSED"] = {
123329,
},
["Summon Personal Cho"] = {
123331,
132354,
},
["Player Farm - Summon Parched Juicycrunch Carrot"] = {
123335,
},
["Player Farm - Summon Infested Juicycrunch Carrot"] = {
123336,
},
["Ambush Quest Credit"] = {
123337,
},
["Player Farm - Summon Wiggling Juicycrunch Carrot"] = {
123338,
},
["Player Farm - Summon Alluring Juicycrunch Carrot"] = {
123339,
},
["Player Farm - Summon Smothered Juicycrunch Carrot"] = {
123340,
},
["Player Farm - Summon Wild Juicycrunch Carrot"] = {
123341,
},
["Summon Lao-Chin for Ring Transition"] = {
123342,
},
["Pintando"] = {
123343,
123346,
123925,
123926,
123927,
431586,
431616,
444022,
445631,
445779,
1231753,
1272819,
},
["Runty Visual: Carrot"] = {
123345,
},
["Player Farm - Summon Runty Juicycrunch Carrot"] = {
123347,
},
["Picture Being Painted 01"] = {
123348,
},
["Player Farm - Summon Tangled Juicycrunch Carrot"] = {
123349,
},
["Player Farm - Summon Growing Juicycrunch Carrot"] = {
123350,
},
["Summon Lao-Chin for Fight"] = {
123351,
},
["Picture Being Painted 02"] = {
123352,
},
["Cosechar zanahoria Jugoasaz"] = {
123353,
},
["Player Farm - Summon Ripe Juicycrunch Carrot"] = {
123354,
},
["Cosechar repollo verde rollizo"] = {
123355,
},
["Cosechar zanahoria Jugoasaz rolliza"] = {
123356,
},
["Player Farm - Summon Plump Juicycrunch Carrot"] = {
123357,
},
["Player Farm - Summon Bursting Green Cabbage"] = {
123358,
},
["Cancelar aura"] = {
123359,
156696,
161264,
161286,
161717,
161747,
161757,
166004,
166252,
166390,
180742,
181034,
181108,
184081,
188015,
198610,
200453,
200785,
201235,
201987,
202002,
203992,
205705,
208208,
210806,
213384,
215022,
215839,
217871,
218616,
219421,
220010,
221727,
221861,
226784,
228755,
228757,
229006,
229444,
229730,
230956,
231639,
232206,
232814,
233108,
233345,
233852,
233964,
235057,
237629,
243156,
244118,
247286,
247404,
248215,
250971,
253858,
254217,
254518,
254740,
254957,
255959,
256023,
256169,
259345,
260484,
260558,
265627,
275035,
277759,
280397,
280399,
305013,
307942,
309487,
309489,
311923,
314097,
316589,
317287,
320043,
322361,
322524,
325150,
325659,
350727,
360348,
367900,
382213,
391253,
396438,
1231769,
1259611,
},
["Player Farm - Summon Bursting Juicycrunch Carrot"] = {
123360,
},
["Plantar zanahoria Jugoasaz"] = {
123361,
},
["Lanzar semillas de zanahoria Jugoasaz"] = {
123362,
},
["Activar aura del general Lien"] = {
123363,
},
["Remove General's Aura"] = {
123365,
},
["Runty Visual: Scallions"] = {
123370,
},
["Cuadro terminado"] = {
123371,
123922,
123923,
123924,
},
["Player Farm - Summon Alluring Scallions"] = {
123372,
},
["Ver cuadro: Anduin"] = {
123373,
},
["Ver arte de Cho"] = {
123374,
},
["Cosechar cebolletas"] = {
123375,
},
["Player Farm - Summon Bursting Scallions"] = {
123376,
},
["Player Farm - Summon Growing Scallions"] = {
123377,
},
["Player Farm - Summon Infested Scallions"] = {
123378,
},
["Player Farm - Summon Parched Scallions"] = {
123379,
},
["Cosechar cebolletas rollizas"] = {
123380,
},
["Player Farm - Summon Plump Scallions"] = {
123381,
},
["Player Farm - Summon Ripe Scallions"] = {
123382,
},
["Player Farm - Summon Runty Scallions"] = {
123383,
},
["Player Farm - Summon Smothered Scallions"] = {
123384,
},
["Player Farm - Summon Tangled Scallions"] = {
123385,
},
["Player Farm - Summon Wiggling Scallions"] = {
123386,
},
["Player Farm - Summon Wild Scallions"] = {
123387,
},
["Plantar cebolletas"] = {
123388,
},
["Lanzar semillas de cebolleta"] = {
123389,
},
["Quest - Townlong Steppes - Bravo Summon Lao-Chin"] = {
123396,
},
["Quest - Townlong Steppes - Bravo Summon Chao the Voice"] = {
123397,
},
["Quest - Townlong Steppes - Bravo Summon Protector Yi"] = {
123398,
},
["Flor de fuego giratoria"] = {
123407,
202077,
},
["Armadura desguarnecida"] = {
123417,
123419,
},
["Launch Capper Quest"] = {
123418,
128958,
},
["Golpes vitales"] = {
123421,
},
["Arteria sangrante"] = {
123422,
},
["Ride Vehicle (Front Right Leg)"] = {
123430,
},
["Ride Vehicle (Front Left Leg)"] = {
123431,
},
["Ride Vehicle (Back Left Leg)"] = {
123432,
},
["Ride Vehicle (Back Right Leg)"] = {
123433,
},
["Gubia de garganta"] = {
123434,
},
["Tajo borroso"] = {
123437,
},
["Runty Visual: Mogu Pumpkin"] = {
123442,
},
["Re-Animate Visual"] = {
123443,
},
["Player Farm - Summon Alluring Mogu Pumpkin"] = {
123444,
},
["Cosechar calabaza mogu"] = {
123445,
},
["Player Farm - Summon Bursting Mogu Pumpkin"] = {
123446,
},
["Re-Animate Channel Visual 1"] = {
123447,
},
["Player Farm - Summon Growing Mogu Pumpkin"] = {
123448,
},
["Player Farm - Summon Infested Mogu Pumpkin"] = {
123449,
},
["Player Farm - Summon Parched Mogu Pumpkin"] = {
123450,
},
["Cosechar calabaza mogu rolliza"] = {
123451,
},
["Player Farm - Summon Plump Mogu Pumpkin"] = {
123452,
},
["Player Farm - Summon Ripe Mogu Pumpkin"] = {
123453,
},
["Player Farm - Summon Runty Mogu Pumpkin"] = {
123454,
},
["Player Farm - Summon Smothered Mogu Pumpkin"] = {
123455,
},
["Test"] = {
123456,
134816,
142210,
149025,
155568,
163570,
182000,
185404,
186282,
186284,
187976,
194066,
199479,
199480,
199482,
222594,
235830,
241920,
243439,
249913,
250927,
255919,
258652,
264927,
269299,
275510,
276648,
288816,
293513,
295015,
295219,
297248,
297250,
297251,
300587,
307209,
307415,
309861,
311287,
321184,
324310,
361906,
361907,
361908,
425698,
427825,
430146,
434267,
436653,
436685,
469729,
1213284,
1225971,
1226643,
1232551,
1233431,
1241798,
1256372,
1260213,
1290539,
1305954,
},
["Player Farm - Summon Wiggling Mogu Pumpkin"] = {
123457,
},
["Player Farm - Summon Wild Mogu Pumpkin"] = {
123458,
},
["Invocar a Cho"] = {
123464,
123630,
123932,
460936,
465799,
466137,
469064,
473781,
474134,
1215620,
},
["Romper ámbar"] = {
123469,
123786,
124106,
127900,
},
["Intensificar"] = {
123470,
123471,
132254,
},
["Asalto sobrecogedor"] = {
123474,
},
["Player Farm - Summon Tangled Mogu Pumpkin"] = {
123478,
},
["Invocar a Korven el Perfecto"] = {
123479,
123677,
},
["Cosecha de espíritus"] = {
123480,
123559,
},
["Invocar hojas mántides"] = {
123482,
},
["Mantid Blades Visual"] = {
123484,
},
["Plantar calabaza mogu"] = {
123485,
},
["Lanzar semillas de calabaza mogu"] = {
123486,
},
["Embate de mandíbula"] = {
123490,
315947,
},
["Armadura de ciclón"] = {
123491,
},
["Curar pierna"] = {
123495,
123796,
},
["Vientos de fuerza de vendaval"] = {
123497,
368463,
389600,
389617,
389633,
389962,
389967,
390176,
390182,
390187,
390202,
394066,
395187,
1306116,
},
["Ámbar viviente"] = {
123498,
123501,
291556,
},
["Devoción inmortal"] = {
123502,
1291727,
},
["Residuos de ámbar"] = {
123503,
123674,
},
["Descarga sónica"] = {
123504,
123506,
123591,
123592,
123593,
123594,
},
["Gu Cloudstrike Teleport Cosmetic"] = {
123507,
},
["Invocar pandaren dominado"] = {
123511,
125149,
},
["Runty Visual: Red Blossom Leek"] = {
123512,
},
["Player Farm - Summon Alluring Red Blossom Leek"] = {
123513,
},
["Trigger Controlled Pandaren Freedom"] = {
123515,
},
["Cosechar árbol de flor invernal"] = {
123516,
},
["Player Farm - Summon Bursting Red Blossom Leek"] = {
123517,
},
["Player Farm - Summon Growing Red Blossom Leek"] = {
123518,
},
["Controlled Pandaren Freedom Credit"] = {
123519,
},
["Player Farm - Summon Infested Red Blossom Leek"] = {
123520,
},
["Player Farm - Summon Parched Red Blossom Leek"] = {
123521,
},
["Cosechar puerro Rojaflor rollizo"] = {
123522,
},
["Player Farm - Summon Plump Red Blossom Leek"] = {
123523,
},
["Cosechar puerro Rojaflor"] = {
123524,
},
["Player Farm - Summon Ripe Red Blossom Leek"] = {
123525,
},
["Player Farm - Summon Runty Red Blossom Leek"] = {
123526,
},
["Player Farm - Summon Smothered Red Blossom Leek"] = {
123527,
},
["Player Farm - Summon Tangled Red Blossom Leek"] = {
123528,
},
["Player Farm - Summon Wiggling Red Blossom Leek"] = {
123529,
},
["Armonizar con Kypari Vos"] = {
123531,
},
["Player Farm - Summon Wild Red Blossom Leek"] = {
123532,
},
["Plantar puerro Rojaflor"] = {
123535,
},
["Lanzar semillas de puerro Rojaflor"] = {
123537,
},
["Alimentando a la bestia"] = {
123539,
128185,
},
["Runty Visual: Pink Turnip"] = {
123541,
},
["QA Test -100% Focus Regen"] = {
123543,
},
["Monolith 02 Master"] = {
123544,
},
["Monolith 02 Kill Credit"] = {
123546,
},
["Spirit Spiral Visual"] = {
123547,
},
["Cosechar naba rosa"] = {
123548,
},
["Cosechar naba rosa rolliza"] = {
123549,
},
["Player Farm - Summon Alluring Pink Turnip"] = {
123550,
},
["Player Farm - Summon Bursting Pink Turnip"] = {
123551,
},
["Player Farm - Summon Growing Pink Turnip"] = {
123552,
},
["Player Farm - Summon Infested Pink Turnip"] = {
123553,
},
["Player Farm - Summon Parched Pink Turnip"] = {
123554,
},
["Player Farm - Summon Plump Pink Turnip"] = {
123555,
},
["Player Farm - Summon Ripe Pink Turnip"] = {
123556,
},
["Player Farm - Summon Runty Pink Turnip"] = {
123557,
},
["Player Farm - Summon Smothered Pink Turnip"] = {
123558,
},
["Player Farm - Summon Tangled Pink Turnip"] = {
123560,
},
["Player Farm - Summon Wiggling Pink Turnip"] = {
123561,
},
["Player Farm - Summon Wild Pink Turnip"] = {
123562,
},
["Floating Vortex Effect"] = {
123563,
},
["Mutación de ámbar"] = {
123564,
128035,
128043,
},
["Plantar naba rosa"] = {
123565,
},
["Lanzar semillas de naba rosa"] = {
123566,
},
["Lanzar semillas de naba blanca"] = {
123567,
},
["Plantar naba blanca"] = {
123568,
},
["Runty Visual: White Turnip"] = {
123569,
},
["Cosechar naba blanca"] = {
123570,
},
["Cosechar naba blanca rolliza"] = {
123571,
},
["Player Farm - Summon Alluring White Turnip"] = {
123572,
},
["Player Farm - Summon Bursting White Turnip"] = {
123573,
},
["Player Farm - Summon Growing White Turnip"] = {
123574,
},
["Player Farm - Summon Infested White Turnip"] = {
123575,
},
["Player Farm - Summon Parched White Turnip"] = {
123576,
},
["Player Farm - Summon Plump White Turnip"] = {
123577,
},
["Player Farm - Summon Ripe White Turnip"] = {
123578,
},
["Player Farm - Summon Runty White Turnip"] = {
123579,
},
["Player Farm - Summon Smothered White Turnip"] = {
123580,
},
["Player Farm - Summon Tangled White Turnip"] = {
123581,
},
["Player Farm - Summon Wiggling White Turnip"] = {
123582,
},
["Player Farm - Summon Wild White Turnip"] = {
123583,
},
["Summon Blue Puzzle Rune"] = {
123587,
},
["Monolith 01 Master"] = {
123589,
},
["Monolith 03 Master"] = {
123590,
},
["Summon Red Puzzle Rune"] = {
123595,
},
["Tormenta desatada"] = {
123597,
123598,
123599,
123600,
123616,
123639,
123640,
123643,
123644,
123645,
123805,
123814,
123815,
123820,
124023,
124024,
124025,
124033,
124305,
124324,
124783,
124785,
130908,
190782,
190783,
471382,
471394,
1252373,
1252413,
1262713,
1262761,
1262830,
},
["Invocar cometa de Fung (roja)"] = {
123601,
},
["Salto de saurok"] = {
123603,
136448,
136453,
136454,
136455,
136456,
136457,
136458,
136459,
136460,
},
["Monolith 02 Stun"] = {
123606,
},
["Volver a El Alcor"] = {
123608,
147511,
},
["Reformar"] = {
123609,
143469,
221230,
260384,
361282,
361442,
448718,
},
["Invocar cometa de Fung (azul)"] = {
123611,
},
["Cancel Blue Rune Stack"] = {
123612,
},
["Bloqueo de runas"] = {
123613,
349813,
435211,
435255,
},
["Invocar cometa de Fung (amarilla)"] = {
123614,
},
["Cosmetic - Earth Channel Unburrying (Omni w/World effects)"] = {
123615,
287100,
},
["Invocar cometa de Fung (verde)"] = {
123617,
},
["Momentos finales"] = {
123619,
},
["Reflejo nublado"] = {
123620,
},
["Carga fanática"] = {
123622,
123626,
123638,
},
["Ping Cho - Monolith 02"] = {
123623,
},
["Impacto nublado"] = {
123625,
},
["Purifying Brew Cosmetic"] = {
123631,
},
["Super Purifying Brew Cosmetic"] = {
123634,
},
["Súper patada oscura"] = {
123635,
},
["Shuffle Cosmetic"] = {
123636,
},
["Super Guard Cosmetic"] = {
123637,
},
["Despawn Korven"] = {
123641,
},
["Elusive Brew Cosmetic"] = {
123642,
},
["Descarga"] = {
123648,
136428,
136606,
283005,
1277548,
},
["Dampen Harm Cosmetic"] = {
123653,
},
["Golpe traumático"] = {
123655,
150807,
151092,
},
["Dizzying Haze Cosmetic"] = {
123656,
},
["Breath of Fire Cosmetic"] = {
123657,
},
["Ox Statue Shield Cosmetic"] = {
123658,
},
["Keg Smash Cosmetic"] = {
123662,
},
["Summon Thunder Cleft Conversation Bunny 1"] = {
123666,
},
["Summon Thunder Cleft Conversation Bunny 2"] = {
123672,
},
["Invisibility Detection 11"] = {
123675,
},
["Invisibility Detection 29"] = {
123678,
},
["Create Ancient Mogu Artifact Item"] = {
123681,
},
["Open Anim, Freeze on Final Frame"] = {
123683,
},
["Demon Creator Update Auras and Phases"] = {
123684,
},
["El bastón familiar"] = {
123691,
},
["Absorber plaga"] = {
123693,
123694,
},
["Vagón de guerra de fuego"] = {
123700,
},
["Cleanup Caustic Tar"] = {
123701,
},
["Impulso sónico"] = {
123703,
123704,
124673,
143226,
143227,
143228,
143229,
143230,
143231,
143232,
143233,
143234,
143236,
143237,
143238,
143240,
220150,
220152,
220154,
220155,
220157,
293986,
300628,
407831,
407837,
407840,
},
["Niebla aterradora"] = {
123705,
123712,
123797,
272539,
277105,
1318872,
1318873,
1318874,
1318876,
},
["Ojos de la Emperatriz"] = {
123707,
},
["Desaturar"] = {
123708,
124663,
125650,
129290,
129291,
129292,
164429,
326120,
},
["Aliento de Mazu"] = {
123709,
123710,
},
["Siervo de la Emperatriz"] = {
123713,
123723,
},
["La luz del día"] = {
123716,
123717,
123816,
131988,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Invocar a Pista Fijabombas"] = {
123724,
},
["Script Cast Family Tree Spell"] = {
123732,
},
["Summon Whispercloud's Balloon -> Vehicle"] = {
123734,
},
["Chirrido aterrador"] = {
123735,
248831,
466063,
},
["Ondas de chirrido aterrador"] = {
123743,
},
["Ring Tiger Temple Gong"] = {
123744,
},
["Ver orcos"] = {
123749,
},
["Ver no-muerto"] = {
123751,
},
["Ver tauren"] = {
123752,
},
["Ver trol"] = {
123753,
},
["Ver elfo de sangre"] = {
123754,
},
["Ver goblin"] = {
123755,
},
["Ver pandaren"] = {
123756,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Down)"] = {
123758,
},
["Script See Invis - Race Specific"] = {
123759,
},
["+1 Té de maná"] = {
123760,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Up)"] = {
123769,
},
["Plantar semilla dorada"] = {
123771,
},
["Plantar semilla de armonía"] = {
123772,
},
["Plantar semilla de culebraíz"] = {
123773,
},
["Plantar semilla enigma"] = {
123774,
},
["Plantar semilla de bulbomago"] = {
123775,
},
["Plantar semilla de soja"] = {
123776,
},
["Plantar semilla agorera"] = {
123777,
},
["Naba terrible"] = {
123778,
},
["Glifo de la Estela llameante"] = {
123779,
123781,
},
["Estela llameante"] = {
123780,
197521,
231911,
231912,
376754,
376756,
388728,
388759,
},
["Plantar árbol de flor otoñal"] = {
123782,
},
["Barriles en un barco"] = {
123783,
},
["Grillo rojo"] = {
123784,
},
["Romper ámbar: invocar ámbar"] = {
123785,
124105,
},
["Grito de terror"] = {
123788,
123792,
282690,
},
["Entrar en arena"] = {
123789,
165271,
326132,
},
["Canción de la Emperatriz"] = {
123790,
123791,
123793,
127551,
130133,
132236,
218263,
314304,
314305,
314306,
},
["Trigger Lightning Trap"] = {
123800,
},
["El Morador de la Primavera"] = {
123806,
125019,
},
["Feromonas de celo"] = {
123811,
123812,
123833,
124018,
},
["Energía sha"] = {
123819,
125296,
125464,
145809,
145810,
437544,
},
["Statue Frozen Kneel"] = {
123821,
},
["Statue Frozen Ready2H"] = {
123822,
},
["Statue Frozen Ready2HL"] = {
123823,
},
["Statue Frozen ReadyBow"] = {
123824,
},
["Statue Frozen Sheath"] = {
123825,
},
["Statue Frozen Special 2H, Ver 1"] = {
123826,
},
["Statue Frozen Special 2H, Ver 2"] = {
123827,
},
["FX Test - Missile - Target"] = {
123828,
},
["Bloquear"] = {
123829,
123830,
123831,
},
["Damaged Threat Copy"] = {
123834,
123835,
},
["Vizier Death Line State"] = {
123837,
},
["Infusor de prole"] = {
123838,
},
["Corazón del miedo"] = {
123840,
123845,
123846,
125638,
125639,
130680,
},
["Vizier Death Line 1"] = {
123841,
},
["Prole de distorsión"] = {
123842,
},
["Vizier Death Line 2"] = {
123843,
},
["Vizier Death Line 3"] = {
123844,
},
["Carga con cuernos"] = {
123849,
123985,
123988,
344922,
344950,
344951,
446533,
446535,
446537,
1302645,
1302649,
1302658,
},
["Invocar comecarnes Escama de Sal"] = {
123850,
},
["Carga aplastante"] = {
123851,
159015,
159025,
159027,
160244,
160245,
160246,
163236,
175920,
175924,
210131,
262493,
262500,
262506,
272272,
277530,
288518,
299212,
302221,
302223,
302232,
302236,
436271,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
1255712,
1256086,
1257330,
1299674,
1299675,
1299676,
1299677,
1299679,
},
["Immolate Visual Silent"] = {
123853,
},
["Cosmetic - On Fire - Silent"] = {
123855,
},
["Cosmetic - Flame Patch - Small"] = {
123859,
},
["Smoke From Fire Fast - Small"] = {
123860,
},
["Escarbar en busca de almejas"] = {
123864,
},
["Salto de prole"] = {
123872,
},
["Quemar huevos de araña Telaceniza"] = {
123873,
123878,
123879,
123881,
},
["Farm Magic Dust Poof"] = {
123880,
},
["Escorpión de ámbar"] = {
123886,
},
["Goat Twitch Trigger"] = {
123887,
},
["Bo's Rejuvenating Mist Check Aura"] = {
123888,
},
["Bo's Rejuvenating Mist Check Aura Ping"] = {
123889,
},
["Plantar árbol de flor de primavera"] = {
123890,
},
["Plantar árbol de flor invernal"] = {
123891,
},
["Plantar árbol joven de flor otoñal"] = {
123892,
},
["Plantar semilla de flor de primavera"] = {
123893,
},
["Plantar árbol joven de flor invernal"] = {
123894,
},
["Plantar semilla de kyparita"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Invocar a Xuen, el Tigre Blanco"] = {
123904,
331643,
358518,
},
["Duende sentado"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["Serpiente en la cara"] = {
123909,
},
["Achievement Updater"] = {
123910,
123912,
},
["Trampa de culebra comecaras"] = {
123913,
},
["Ira del antárbol"] = {
123914,
},
["Te sientes relajado"] = {
123915,
},
["Semilla de la duda"] = {
123916,
123944,
126149,
322892,
324001,
335907,
},
["Trampa de humos vagos"] = {
123917,
},
["Ver cuadro: sexy"] = {
123919,
},
["Ver cuadro: abstracto"] = {
123920,
},
["Ver cuadro: héroe"] = {
123921,
},
["Giro de piedra"] = {
123928,
123929,
},
["Mal genio"] = {
123933,
229621,
},
["Barrel Explosion Periodic Trigger"] = {
123935,
},
["Devolver plátano"] = {
123942,
},
["Blasting Barrel (Kick Me Visual)"] = {
123943,
},
["Alimentando"] = {
123945,
204449,
255363,
279777,
280093,
298707,
302648,
316844,
322350,
398499,
398842,
398862,
398965,
398989,
398990,
443823,
456429,
456430,
468237,
1251083,
1266501,
1271289,
1276291,
},
["Birds Finished"] = {
123946,
},
["Desaturate 100%"] = {
123948,
},
["Lanzar alpiste"] = {
123949,
},
["Encoger globo de agua"] = {
123950,
},
["Spawn Water Globe"] = {
123953,
},
["Automiedo eterno"] = {
123954,
},
["Columna de fuego"] = {
123959,
123960,
151601,
151602,
},
["Cosmetic - Kneel and Use"] = {
123964,
281448,
},
["Rastro llameante"] = {
123968,
123969,
123970,
123971,
123972,
123973,
123975,
123976,
123977,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
},
["Viaje en el tiempo"] = {
123979,
176111,
254169,
255152,
262016,
264606,
276824,
276827,
276950,
276954,
277427,
277430,
290245,
290246,
316193,
317785,
317928,
317931,
372329,
387377,
415082,
1213445,
1279798,
1279800,
},
["Perdición"] = {
123981,
199158,
1248726,
1328164,
1328184,
1328197,
1328199,
1328202,
1328204,
1328250,
},
["Hozen Faction Set"] = {
123984,
124141,
},
["Ráfaga de chi"] = {
123986,
125817,
130654,
148135,
148729,
207533,
260535,
261682,
353938,
460485,
460490,
461404,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["Dragón nimbo azur"] = {
123992,
},
["Dragón nimbo dorado"] = {
123993,
},
["Relámpago crepitante del tigre"] = {
123996,
125930,
125932,
},
["Mella salvaje"] = {
123997,
123998,
},
["Crackling Tiger Lightning Driver"] = {
123999,
360832,
},
["Pez de colores diminuto"] = {
124000,
},
["Matahozen"] = {
124001,
124013,
},
["Frenético"] = {
124004,
251392,
461978,
1243765,
1243948,
1287366,
},
["Equilibrio sólido"] = {
124005,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["Salto del tigre"] = {
124007,
163162,
},
["Ping Mogu Statue Mount Bunny"] = {
124008,
},
["Mogu Statue Falling Dust Explosion"] = {
124016,
136700,
},
["Ira sangrienta"] = {
124019,
134959,
134963,
134974,
135548,
142879,
142890,
151548,
172623,
175743,
253254,
257797,
259275,
259284,
329038,
371727,
465211,
},
["Mogu Statue Falling Start"] = {
124020,
136699,
},
["Mogu Statue Dummy Ping"] = {
124021,
},
["Storm Unleashed Ride Me"] = {
124026,
124027,
124258,
},
["Descarga llameante"] = {
124028,
124030,
124139,
124140,
124793,
150997,
150999,
151000,
},
["Sopa de pinzatuerca"] = {
124029,
},
["Buñuelos de Krasarang"] = {
124032,
},
["+8 de pesca"] = {
124034,
},
["Rafting Visual, Fishing Barrel"] = {
124035,
},
["Balsa de pesca de pescador"] = {
124036,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Agitar charca"] = {
124039,
},
["Create Fire Trap Area Trigger"] = {
124042,
},
["Create Lightning Trap Area Trigger"] = {
124043,
},
["Create Cloud Trap Area Trigger"] = {
124045,
},
["Create Arrow Trap Area Trigger"] = {
124046,
},
["Té de ginseng"] = {
124052,
},
["Cerveza de la Bruja de Jade"] = {
124053,
},
["Desayuno del cervecero loco"] = {
124054,
},
["Pheromone Cant Be Hit Aura"] = {
124056,
},
["Quest - Start Post-Barrel Yaungol Boss Scene"] = {
124057,
},
["Quest - Start Scene Event on Objective Completion"] = {
124059,
},
["Quest - End Post-Barrel Boss Cutscene"] = {
124063,
},
["Cosmetic - Reading Pandaren Book"] = {
124064,
},
["Catapult Channel"] = {
124067,
},
["Adepto defensor"] = {
124071,
},
["Soplo"] = {
124072,
171180,
171183,
},
["Update Zone Auras and Phase Shift on Tap List"] = {
124074,
},
["DEBUG - Evaluate Condition"] = {
124076,
125338,
},
["Cosmetic - Camera State Visual"] = {
124078,
},
["Dawn's Blossom Conversation Starter 1"] = {
124079,
},
["Pulso zen"] = {
124081,
198487,
388609,
388668,
405426,
405430,
405441,
446326,
446334,
},
["Dawn's Blossom Conversation Starter 2"] = {
124082,
},
["Catapult Precast"] = {
124083,
},
["Invocar céfiro"] = {
124085,
189018,
189476,
190248,
},
["Summon Curious Cub 1"] = {
124088,
},
["Refuerzo para armadura de sha"] = {
124091,
124628,
},
["Resina pegajosa"] = {
124092,
124095,
124097,
124310,
124695,
124706,
124748,
127875,
129150,
130136,
},
["Cosmetic - Pandaren Drink PA Gourd"] = {
124093,
},
["Cachorros interesados"] = {
124094,
},
["Quest - Summon Ban's Balloon"] = {
124096,
},
["Test Project"] = {
124102,
},
["Zandalari Behemoth Kill Credit"] = {
124103,
},
["Ping Nazgrim"] = {
124109,
131591,
132358,
132405,
132619,
},
["Ping Nazgrim 02"] = {
124110,
},
["Quest - Kun-Lai Summit - Cancel Baloon Ride"] = {
124111,
},
["See Quest Invisibility 16"] = {
124113,
},
["Lorewalker Cho Tracking Quest Flagged"] = {
124114,
},
["Armadura para piernas fortalecida"] = {
124116,
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["Armadura para piernas influenciada por el sha"] = {
124118,
124124,
},
["Armadura para piernas brutal"] = {
124119,
124126,
},
["Enseñar arma al herrero"] = {
124120,
},
["Orbe agotado"] = {
124121,
},
["Quest - Kun-Lai Summit - Despawn Balloon"] = {
124122,
},
["Quest - Teleport Player to Vehicle Dest"] = {
124123,
},
["Summon Curious Cub 2"] = {
124130,
},
["Summon Curious Cub 3"] = {
124131,
},
["Summon Curious Cub 4"] = {
124132,
},
["Summon Curious Cub 5"] = {
124133,
},
["Backpack State"] = {
124143,
},
["Test Summon Current Area"] = {
124144,
},
["Emote Shout (No Sheathe)"] = {
124145,
},
["Cosmetic - Snowshoe on Foot"] = {
124148,
},
["Receta de cocina"] = {
124149,
},
["Cría de mur feral"] = {
124152,
130800,
},
["Azote en la cara"] = {
124156,
},
["Invocar a Tenwu"] = {
124157,
},
["Embozo de pícaro"] = {
124165,
},
["Embozo de asesino"] = {
124166,
},
["Camuflaje Wu Kao"] = {
124167,
},
["Exhausted Villagers Action Trigger"] = {
124168,
},
["Elegir a Tenwu"] = {
124169,
},
["Elegir a Taoshi"] = {
124170,
},
["Elegir a Nurong"] = {
124171,
},
["Voluntad de la Emperatriz"] = {
124172,
124173,
},
["Quemar tienda Shao-Tien"] = {
124174,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Abrir jaula de Shao-Tien"] = {
124178,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["+4 en desuello"] = {
124181,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["Invocar provisiones"] = {
124191,
},
["Leotardos de pellejo de niebla"] = {
124575,
},
["Summon Golden Lotus Captive, Sword/Shield"] = {
124193,
},
["Summon Golden Lotus Captive, Healer"] = {
124194,
},
["Summon Golden Lotus Captive, Archer"] = {
124195,
},
["Bomba de tósigo"] = {
124201,
124205,
},
["Despawn Spawned Captive"] = {
124203,
},
["Sombrero de monje mono"] = {
124204,
},
["Volver a Klaxxi'vess"] = {
124206,
128697,
128698,
},
["Cosmetic - Rope (Base -> LeftHand, Demon Creator)"] = {
124209,
},
["Pastel de arroz aplastado"] = {
124223,
},
["Cuajada de leche de yak"] = {
124224,
},
["Cecina de pescado tostada"] = {
124225,
},
["Melocotones secos"] = {
124226,
},
["Senderuelas secas"] = {
124227,
},
["Crisálida de gusano de seda hervida"] = {
124228,
},
["Bollo de frijoles rojos"] = {
124229,
},
["Yogur ácido"] = {
124230,
},
["Pescado al curry verde"] = {
124231,
},
["Pastel de melocotón"] = {
124232,
},
["Senderuelas escaldadas"] = {
124233,
},
["Pincho de gallina al cacahuete"] = {
124234,
},
["Resaca"] = {
124236,
140432,
179381,
179476,
179480,
179481,
182667,
195284,
195288,
195396,
220404,
264144,
264166,
265366,
268689,
289487,
289490,
299777,
299805,
299900,
355451,
388529,
389872,
389875,
389876,
396869,
427727,
427728,
1298212,
},
["Salvador de Kun-Lai"] = {
124251,
},
["Invocar a Xaril, la Mente Envenenada"] = {
124256,
124435,
},
["Humo de Sra'vess"] = {
124272,
},
["Aplazamiento severo"] = {
124273,
},
["Aplazamiento moderado"] = {
124274,
},
["Aplazamiento leve"] = {
124275,
},
["Invocar a Toya"] = {
124276,
},
["Sra'vess Smoke, Small"] = {
124279,
},
["Reservar transformación"] = {
124281,
},
["Beber vial"] = {
124282,
124298,
124299,
315780,
315782,
315783,
315784,
315785,
},
["Avance de la muerte"] = {
124285,
245256,
311984,
343257,
441749,
441751,
441752,
},
["Golpes sañosos"] = {
124292,
124296,
},
["Ira bramante"] = {
124297,
128106,
},
["Colocar bomba de gas"] = {
124301,
},
["Nudillos Hui"] = {
124303,
},
["Trampa de veneno de Zheng"] = {
124308,
},
["Aullido rabioso"] = {
124309,
},
["Kargesh Clan Leader"] = {
124311,
},
["Referee Spawn Spell"] = {
124313,
},
["He's Poison Trap Credit"] = {
124314,
},
["Humo de bomba de gas"] = {
124316,
},
["Gusto por la sangre"] = {
124318,
124326,
159714,
206333,
340682,
384665,
1285598,
},
["Salto elástico"] = {
124319,
124322,
124666,
384529,
384531,
384558,
454527,
},
["Recoger ojo"] = {
124323,
},
["Teletransporte al Palacio Mogu'shan"] = {
124325,
124328,
},
["Crear ojo de rondador de pantano"] = {
124329,
},
["Trampa para peces pandaren"] = {
124332,
},
["Colocar explosivos del Shadopan"] = {
124340,
124369,
124370,
124371,
124391,
124392,
124393,
124394,
},
["Explode Statue A"] = {
124343,
},
["Invocar olla de ámbar"] = {
124344,
124364,
},
["Trozo de roca volador"] = {
124345,
124346,
124358,
124361,
},
["Llamas de pistola de dragón"] = {
124347,
},
["Corriente de ámbar"] = {
124348,
},
["+4 p. de habilidad en minería"] = {
124349,
},
["+3 en minería, desuello y herboristería"] = {
124351,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["+4 en herboristería"] = {
124353,
},
["Extractor de savia"] = {
124354,
},
["Minería fantasma"] = {
124357,
124360,
},
["Trozo de ámbar volador"] = {
124362,
},
["Sucio"] = {
124368,
386116,
464536,
},
["Explode Statue B"] = {
124372,
},
["Explode Statue C"] = {
124373,
},
["Explode Statue D"] = {
124375,
},
["Invocar al ancestro Hou"] = {
124383,
},
["Invocar al ancestro Chi"] = {
124384,
},
["Anglers Wharf - Saurok Camp - Panda Help AOE"] = {
124385,
},
["Invocación de tigre hozen"] = {
124386,
},
["Machacador"] = {
124387,
},
["Explode Tank A"] = {
124395,
},
["Explode Tank B"] = {
124396,
},
["Explode Tank C"] = {
124397,
},
["Explode Tank D"] = {
124398,
},
["Flying Tank Front"] = {
124399,
124404,
},
["Flying Tank Middle"] = {
124400,
124405,
},
["Flying Tank Rear"] = {
124401,
124406,
},
["Flying Tank Wheel"] = {
124402,
124407,
},
["Dragón nimbo de jade tronador"] = {
124408,
},
["Enemies At Our Door - Abandon Clean Up"] = {
124410,
},
["Bengala de señalización azul"] = {
124411,
},
["Enemies At Our Door - Abandon Clean Up (Summon)"] = {
124413,
},
["Ignore Combat Until Hit by Player or Pet"] = {
124418,
},
["Trigger Shom Whisper"] = {
124419,
},
["Combat Attack Unarmed"] = {
124421,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 1"] = {
124422,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 2"] = {
124423,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 3"] = {
124424,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 4"] = {
124426,
},
["Polvo de champipleno"] = {
124427,
},
["Periodic Grookin Ping"] = {
124437,
},
["Ping Grookin"] = {
124438,
},
["Incinerar vil"] = {
124472,
128658,
179096,
},
["Enfoque zen"] = {
124487,
124488,
209583,
},
["Persecución impaciente"] = {
124489,
125127,
},
["Pisotear ojo de la Emperatriz"] = {
124493,
},
["Sigilo del Ojo de la Emperatriz"] = {
124496,
},
["Ping Target"] = {
124498,
241831,
327211,
330955,
344492,
},
["Rastro de feromonas del Ojo de la Emperatriz"] = {
124499,
},
["Ping Paratrooper"] = {
124500,
},
["Ofrenda del buey"] = {
124502,
124503,
124506,
124507,
178173,
213458,
213460,
213464,
213816,
214416,
214417,
214418,
214420,
219556,
},
["Hawk SitGround"] = {
124504,
},
["Apply Periodic"] = {
124509,
},
["Fuego de blandón"] = {
124510,
124512,
124513,
},
["Sofocar fuego de blandón"] = {
124511,
},
["¡Antorcha!"] = {
124514,
},
["Tromba con pico"] = {
124515,
},
["Arremetida con pico"] = {
124516,
},
["Torpedo de espinas"] = {
124517,
124522,
},
["Invocar fuego de blandón"] = {
124518,
},
["Rastreo de feromonas"] = {
124519,
124688,
},
["Pheromone Tracking Proc Aura"] = {
124520,
},
["¡Barril!"] = {
124523,
},
["Gema resplandeciente"] = {
124524,
},
["Invocar barril Bruma Otoñal robado"] = {
124525,
},
["Mecanismo de defensa secreto"] = {
124527,
},
["Apagar fuegos de blandón"] = {
124528,
},
["Mántide de hierro"] = {
124529,
},
["Captain Jack Summon Hozen"] = {
124530,
},
["Apagar hojas"] = {
124531,
124534,
124540,
},
["Destruir hozen"] = {
124533,
},
["Red Bang: Captain Jack"] = {
124535,
},
["Generic Mod Aura Vision Detection - Quest Zone-Specific 01"] = {
124536,
},
["Activar mecanismo"] = {
124537,
},
["Trigger Shield Throw Away"] = {
124545,
},
["Draco Crepuscular de Gladiador cataclísmico"] = {
124550,
},
["Marca de Skeer"] = {
124555,
},
["Sueño ebrio"] = {
124557,
},
["Refuerzos para pierna primigenios"] = {
124559,
124564,
124567,
},
["Refuerzos para pierna dracónicos"] = {
124561,
124566,
124569,
},
["Refuerzos para pierna pesados"] = {
124563,
124565,
124568,
},
["Establecimiento de defensas"] = {
124570,
},
["Yelmo de pellejo de niebla"] = {
124571,
},
["Sobrehombros de pellejo de niebla"] = {
124572,
},
["Coselete de pellejo de niebla"] = {
124573,
},
["Guantes de pellejo de niebla"] = {
124574,
},
["Brazales de pellejo de niebla"] = {
124576,
},
["Botas de pellejo de niebla"] = {
124577,
},
["Cinturón de pellejo de niebla"] = {
124578,
},
["Yelmo Escama Tormentosa"] = {
124579,
},
["Sobrehombros Escama Tormentosa"] = {
124580,
},
["Coselete Escama Tormentosa"] = {
124581,
},
["Guantes Escama Tormentosa"] = {
124582,
},
["Leotardos Escama Tormentosa"] = {
124583,
},
["Brazales Escama Tormentosa"] = {
124584,
},
["Botas Escama Tormentosa"] = {
124585,
},
["Cinturón Escama Tormentosa"] = {
124586,
},
["Yelmo de pellejo de vermis de contendiente"] = {
124587,
},
["Sobrehombros de pellejo de vermis de contendiente"] = {
124588,
},
["Coselete de pellejo de vermis de contendiente"] = {
124589,
},
["Guantes de pellejo de vermis de contendiente"] = {
124590,
},
["Leotardos de pellejo de vermis de contendiente"] = {
124591,
},
["Brazales de pellejo de vermis de contendiente"] = {
124592,
},
["Botas de pellejo de vermis de contendiente"] = {
124593,
},
["Cinturón de pellejo de vermis de contendiente"] = {
124594,
},
["Yelmo de escamas de contendiente"] = {
124595,
},
["Sobrehombros de escamas de contendiente"] = {
124596,
},
["Coselete de escamas de contendiente"] = {
124597,
},
["Guantes de escamas de contendiente"] = {
124598,
},
["Leotardos de escamas de contendiente"] = {
124599,
},
["Brazales de escamas de contendiente"] = {
124600,
},
["Botas de escamas de contendiente"] = {
124601,
},
["Cinturón de escamas de contendiente"] = {
124602,
},
["Yelmo de cuero de contendiente"] = {
124603,
},
["Sobrehombros de cuero de contendiente"] = {
124604,
},
["Coselete de cuero de contendiente"] = {
124605,
},
["Guantes de cuero de contendiente"] = {
124606,
},
["Leotardos de cuero de contendiente"] = {
124607,
},
["Brazales de cuero de contendiente"] = {
124608,
},
["Botas de cuero de contendiente"] = {
124609,
},
["Cinturón de cuero de contendiente"] = {
124610,
},
["Yelmo de dragontina de contendiente"] = {
124611,
},
["Sobrehombros de dragontina de contendiente"] = {
124612,
},
["Coselete de dragontina de contendiente"] = {
124613,
},
["Guantes de dragontina de contendiente"] = {
124614,
},
["Leotardos de dragontina de contendiente"] = {
124615,
},
["Brazales de dragontina de contendiente"] = {
124616,
},
["Botas de dragontina de contendiente"] = {
124617,
},
["Cinturón de dragontina de contendiente"] = {
124618,
},
["Coselete de sombragrís"] = {
124619,
},
["Guantes de sombragrís"] = {
124620,
},
["Jubón de sangre brava"] = {
124621,
},
["Guantes de sangre brava"] = {
124622,
},
["Toga del conservador de vida"] = {
124623,
},
["Guantes del conservador de vida"] = {
124624,
},
["Coselete de armonía terránea"] = {
124625,
},
["Guantes de armonía terránea"] = {
124626,
},
["Mantón de pellejo de niebla"] = {
124635,
},
["Mantón Escama Tormentosa"] = {
124636,
},
["Capa de golpe rápido"] = {
124637,
},
["Coselete de némesis"] = {
124638,
},
["Guantes de asesino"] = {
124639,
},
["Toga de fuego nocturno"] = {
124640,
},
["Guantes de cuero runavital"] = {
124641,
},
["Coselete de rompetormentas"] = {
124642,
},
["Vestiduras de sangre y hueso"] = {
124644,
},
["Guantes de Lord Cuervo"] = {
124645,
},
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["Great Wall Corner B Destroyed"] = {
124656,
},
["Poción de aliento de Mazu"] = {
124657,
},
["Quilen imperial"] = {
124659,
},
["Cachorro Quilen de la Suerte"] = {
124660,
},
["Runa de prisión mogu"] = {
124665,
129579,
},
["Sonic Pulse Visual"] = {
124668,
},
["Invocar Impulso sónico"] = {
124669,
},
["Final rencoroso"] = {
124674,
131409,
},
["Rope Beam State"] = {
124676,
},
["Great Wall Bonfire Dummy Flame"] = {
124677,
},
["Tajo seco"] = {
124678,
},
["Extracto de ámbar"] = {
124679,
},
["Odio acuciante"] = {
124683,
124685,
},
["Infectado"] = {
124689,
124696,
166628,
182098,
202167,
266008,
388461,
},
["Puro odio"] = {
124690,
},
["Arte de la parrilla"] = {
124693,
124694,
145279,
},
["Instalar barril de cerveza salvaje de Krasarang"] = {
124697,
124703,
},
["Invocar gusano de ámbar"] = {
124699,
},
["Salto de la larva de ámbar"] = {
124705,
},
["Arco iris de Nyan-Ti"] = {
124709,
124719,
},
["Hojas incapacitantes"] = {
124710,
},
["Cancel Pheromone Tracking"] = {
124712,
},
["Veneno incapacitante"] = {
124715,
},
["Activar la baliza"] = {
124718,
},
["Quest - Krasarang Wilds - Anglers Fishing - Summon Shark"] = {
124720,
},
["Emisión sónica"] = {
124729,
},
["¡Robando miel!"] = {
124735,
},
["Quest - Kun-Lai Summit - Round 'em Up Dummy Aura"] = {
124740,
},
["Burrow Cosmetic"] = {
124752,
},
["Mina mántide"] = {
124774,
124776,
124780,
124781,
124788,
126739,
},
["Cerveza salvaje de Krasarang"] = {
124782,
124791,
124792,
124853,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["Detonación de las Sombras"] = {
124797,
124956,
124975,
232512,
232513,
232514,
},
["Pinzar extremidad"] = {
124800,
},
["Uñas y dientes"] = {
124809,
150479,
},
["Reflejo de hechizos en masa"] = {
124817,
172497,
},
["Resina regenerativa"] = {
124820,
},
["Armadura calada de veneno"] = {
124821,
},
["Destruir voluntad"] = {
124824,
},
["Golpe de brebaje"] = {
124825,
124828,
124830,
124831,
124834,
124848,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["Vapores venenosos"] = {
124827,
},
["Golpe pasmante"] = {
124829,
},
["Morder tobillo"] = {
124832,
130306,
1235245,
},
["Veneno imbuido"] = {
124833,
},
["Ataque con garras"] = {
124839,
},
["Enfurecer prole"] = {
124840,
},
["Amasando oscuridad"] = {
124842,
124843,
124844,
},
["Invocar prole Muerdefrío"] = {
124846,
124920,
124921,
124922,
124923,
124924,
},
["Terror acuciante"] = {
124847,
124849,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["Barril de fuegos artificiales"] = {
124858,
124901,
125035,
180802,
443461,
443465,
443475,
443478,
447369,
},
["Picadura corrosiva"] = {
124859,
384474,
},
["Danza de la lluvia"] = {
124860,
124864,
124866,
124867,
290250,
1264306,
1264316,
1264317,
1264318,
},
["Visiones del final"] = {
124862,
124863,
124868,
140115,
140385,
154635,
154636,
},
["Colocar barril de fuegos artificiales"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["Explosión de fuegos artificiales"] = {
124904,
},
["Sha del miedo"] = {
124905,
},
["Antorcha Shao-Tien"] = {
124906,
},
["Apagar fuego de tejado"] = {
124907,
309357,
},
["Fuego de techo"] = {
124908,
126857,
},
["Chispas verdes"] = {
124909,
125143,
148188,
},
["Súper explosión de chi"] = {
124910,
124911,
124914,
124970,
125267,
125337,
},
["Cosmetic - Drink On Ground"] = {
124918,
},
["Lorewalker Stage Effect - Gold Light"] = {
124919,
},
["Mortar Team Active Visual"] = {
124925,
},
["Sword Mount Special"] = {
124928,
},
["Grain Added Visual"] = {
124936,
},
["Water Added Visual"] = {
124937,
},
["Snot Added Visual"] = {
124941,
},
["Mortar Team Asleep Visual"] = {
124942,
},
["Equipo de mortero"] = {
124943,
125280,
},
["Cerveza pandaren"] = {
124950,
131798,
149021,
},
["Babas viles"] = {
124951,
},
["Charco de babas"] = {
124952,
124953,
},
["Fire Mortar Periodic Trigger"] = {
124957,
},
["Disparar mortero"] = {
124958,
124961,
},
["Crab Trap Visual"] = {
124959,
},
["Boya de emergencia de El Saltanieblas"] = {
124960,
},
["Invocar charco de escupitajos"] = {
124962,
},
["Explosión de mortero"] = {
124963,
144315,
144316,
144556,
145407,
146027,
148869,
148870,
148871,
148872,
156531,
159112,
159307,
160191,
},
["Dar caña de pescar pandaren antigua"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["Vigilia de la Naturaleza"] = {
124974,
124988,
124991,
199297,
},
["Steam Visual"] = {
124978,
145209,
},
["Invocar quilen."] = {
124980,
},
["Jade Forest Skybox"] = {
124985,
},
["Colocar emisor de ondas de pulso"] = {
124992,
125025,
125026,
},
["Great Wall Corner A Destroyed"] = {
124995,
},
["Rescue Cornerered Villager Ping"] = {
124996,
},
["Great Wall Corner C Destroyed"] = {
124999,
},
["Invocar cosechadores esclavizados"] = {
125002,
},
["Invocar cosechador esclavizado"] = {
125003,
125006,
125007,
125008,
125009,
},
["Descarga de fuerza"] = {
125011,
211012,
233696,
},
["Aperitivo de Chascapinzas"] = {
125016,
},
["Ofrenda de ámbar"] = {
125021,
},
["Dog Food: Kill Credit"] = {
125022,
},
["Fatiga"] = {
125024,
224033,
240102,
1312505,
},
["Emisor de ondas de pulsos"] = {
125027,
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["Onda de pulso"] = {
125032,
125034,
},
["Portador de escudos"] = {
125037,
125285,
157945,
},
["Deep Breath Effect"] = {
125040,
},
["Ubicación de defensa"] = {
125041,
},
["Extraer dientes de trillador"] = {
125055,
},
["Test - Exorcism Cosmetic"] = {
125057,
},
["Into the Mists CANCEL"] = {
125060,
},
["Barrido de dragón"] = {
125063,
125990,
},
["Invocar a Kaz'tik el Manipulador"] = {
125064,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Despertar a Kovok"] = {
125066,
125636,
},
["Tallarines instantáneos perfectamente cocinados"] = {
125067,
},
["Té de cebada tostada"] = {
125078,
},
["Té con perlas de tapioca"] = {
125080,
},
["Lanzarredes"] = {
125082,
125086,
172775,
},
["Net Launcher Periodic"] = {
125083,
},
["Invadiendo tu mente"] = {
125088,
},
["Pulverizador de ámbar"] = {
125093,
131655,
},
["Retirada"] = {
125098,
125100,
125119,
191441,
226361,
268752,
413366,
1241601,
},
["Cancelar Lluvia celestial"] = {
125101,
},
["Taxi: East Temple to Grookin' Hill"] = {
125111,
},
["Mistweaver Event"] = {
125112,
},
["Melocotones en rodajas"] = {
125117,
},
["Tejer niebla"] = {
125118,
125125,
125128,
125272,
167732,
214921,
},
["Salmón picante"] = {
125120,
},
["Sopa de ave silvestre con ginseng"] = {
125121,
},
["Budín de arroz"] = {
125122,
},
["Verduras crujientes picantes"] = {
125123,
},
["Aluvión de quilen"] = {
125124,
},
["Quest - Shado-Pan Finale - Award Join Battle Credit"] = {
125131,
132765,
},
["Taxi: East Temple to Glassfin Village"] = {
125132,
},
["Cortaleña pandaren antiguo"] = {
125134,
125135,
},
["Invocar cazador Mugrescama"] = {
125136,
},
["Fijar corriente a 100%"] = {
125137,
},
["Invocar chamán Mugrescama"] = {
125138,
},
["Invocar desgarrador Mugrescama"] = {
125139,
},
["Invocar destripador Mugrescama"] = {
125140,
},
["Festín a la parrilla"] = {
125141,
126492,
126532,
},
["Gran festín a la parrilla"] = {
125142,
126494,
},
["Stone Guard Bonus"] = {
125144,
},
["Stone Guard Loot"] = {
125145,
},
["Resolución de Tenwu"] = {
125146,
125295,
},
["Tigre del sol naciente"] = {
125152,
},
["Minería de gemas pandaren"] = {
125153,
},
["Llevando mero"] = {
125157,
},
["Quest - Shado-Pan Finale - Update Zone Auras and Phase Shift to Tap List"] = {
125158,
},
["Dominated Pandaren Freedom Credit"] = {
125159,
},
["Quest - Shado-Pan Finale - Summon Induction Scene Bunny"] = {
125162,
},
["Cebo pandaren antiguo"] = {
125164,
},
["Carcaj de arquero de Zouchin"] = {
125165,
},
["Talismán de pesca pandaren antiguo"] = {
125167,
},
["Paragon Amber State"] = {
125175,
},
["Bendición del dragón"] = {
125178,
125261,
137290,
},
["Fuerza vital"] = {
125179,
125180,
250030,
250043,
250048,
250467,
254269,
274149,
278891,
},
["Summon Villager 1"] = {
125181,
},
["Tajo poderoso"] = {
125182,
146605,
},
["Invocar planta rondadora"] = {
125183,
},
["Summon Villager 2"] = {
125184,
},
["Libranza de veneno"] = {
125185,
},
["Bonus Roll Test"] = {
125186,
},
["Invocar a megabruto Incubasombras"] = {
125187,
},
["Forcecast Summon Megabrute"] = {
125190,
},
["Play Jade Forest Battle Movie"] = {
125191,
},
["Súper brebaje"] = {
125194,
125287,
},
["Brewmaster Bo Escort Started"] = {
125205,
},
["Zouchin Village Intro Tracking Quest Flagged"] = {
125208,
},
["Shomi Ruins Tracking"] = {
125210,
},
["Soy un punto débil"] = {
125211,
},
["Trigger Shomi Beach Response 01"] = {
125213,
},
["Shomi Beach Tracking"] = {
125214,
},
["Trigger Shomi Strand Response 01"] = {
125216,
},
["Shomi Strand Tracking"] = {
125217,
},
["En cueva"] = {
125235,
},
["Picadura de espíritu"] = {
125236,
},
["Grúmel aterrorizado"] = {
125239,
},
["Atraviesa la realidad"] = {
125240,
},
["Nube de vacío"] = {
125241,
},
["Cañón de arpones"] = {
125243,
474540,
474544,
474548,
474550,
474634,
1213161,
1213286,
1213287,
1213311,
1213348,
},
["Leviathan Weak Point Hit Confirm Face"] = {
125246,
},
["Pergamino del portador de pergaminos"] = {
125247,
},
["Invocar a Ban Corazón Fiero"] = {
125251,
},
["Rons's Test Misc"] = {
125255,
},
["Dar infusión de kafa"] = {
125264,
125266,
},
["¡Toma el botín y corre!"] = {
125265,
125772,
139812,
},
["Libranza de dispersión"] = {
125274,
},
["Censura de agonía"] = {
125278,
},
["Lanzar redes"] = {
125281,
},
["Empujón de kafa"] = {
125282,
450669,
1289374,
},
["Embestida de doble hoja"] = {
125286,
125288,
},
["Dedos parasitantes"] = {
125290,
},
["Caparazón de llamas"] = {
125292,
},
["Sha Bombing Run Initialize"] = {
125294,
},
["Apresurar"] = {
125297,
125298,
377500,
},
["Avance"] = {
125304,
125306,
125307,
237849,
238432,
382295,
382296,
426302,
},
["Leviathan Weak Point Hit Confirm Left"] = {
125308,
},
["Leviathan Weak Point Hit Confirm Right"] = {
125309,
},
["Mogu'shan Palace - Spotlight"] = {
125313,
},
["The Mariner's Revenge: Summon Mist-Hopper Jr."] = {
125319,
},
["Instakill Defense"] = {
125320,
},
["Emboscada Alaveloz"] = {
125323,
125326,
},
["Leviathan Weak Point Hit Confirm Rear"] = {
125328,
},
["Machaque de yeti"] = {
125330,
125331,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["Mantid Stealth Stance"] = {
125336,
},
["Test - Crusader Strike Cosmetic"] = {
125339,
},
["Barril explosivo de emergencia"] = {
125341,
125342,
},
["Poder de tortuga"] = {
125343,
125349,
},
["¡Al agua, polizón!"] = {
125348,
},
["Mordisco rancio"] = {
125353,
},
["Estudiante de cocina pandaren"] = {
125354,
},
["Estudiante de cocina pandaren 2"] = {
125356,
},
["Saliva pegajosa"] = {
125357,
125375,
},
["Escupitajo"] = {
125358,
242324,
252702,
264153,
270381,
271406,
303332,
314730,
319391,
382542,
392671,
401385,
441252,
},
["Debilitamiento mental"] = {
125360,
},
["Senda de los yaungol"] = {
125364,
125366,
},
["Lanzar basura"] = {
125365,
295359,
298485,
298491,
354572,
},
["Recuperación"] = {
125367,
125368,
163947,
189687,
194465,
194507,
248636,
250958,
255082,
259224,
259368,
260491,
265502,
271237,
278105,
278106,
298674,
314597,
338026,
360204,
360205,
360208,
412642,
422993,
462126,
468749,
1231411,
1231418,
1248165,
1282865,
1302710,
1303355,
},
["La pateadora de Kun-Lai"] = {
125369,
},
["Punto Kun-Lai"] = {
125371,
},
["Invocar a Mishi"] = {
125374,
125747,
125796,
125812,
125821,
125944,
125952,
125966,
129254,
129260,
130259,
130549,
},
["Mishi Voluntary Exit - Blackout"] = {
125378,
},
["Fly and Invis"] = {
125380,
},
["Mishi Voluntary Exit - Master"] = {
125381,
},
["Raggis Ride Vehicle"] = {
125386,
},
["Hacha de Qobi"] = {
125395,
125401,
125412,
125414,
125416,
},
["QUAD Wield Fishing"] = {
125396,
},
["Efectos de sha"] = {
125397,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["Líneas de fuego"] = {
125404,
125405,
133610,
133611,
133614,
},
["Efectos de portal de sha"] = {
125406,
},
["Carga enterrada"] = {
125408,
433677,
433683,
433688,
433689,
433731,
434284,
435095,
439506,
448537,
},
["Summon Personal Crane 1"] = {
125411,
},
["Sortija de valor"] = {
125417,
125419,
125422,
125892,
128973,
},
["Mancha de petróleo"] = {
125418,
125421,
196749,
196750,
196751,
266975,
266976,
266979,
266985,
278087,
278089,
278100,
293723,
},
["Summon Personal Crane 2"] = {
125420,
},
["Can Trim Tree"] = {
125423,
},
["Dar hoja imbuida de jade"] = {
125424,
125425,
},
["Emanación de ámbar"] = {
125426,
125429,
},
["Rebanar hueso"] = {
125431,
125436,
},
["Infusión de ámbar"] = {
125432,
},
["Can Paint Picture"] = {
125434,
},
["Can Feed Birds"] = {
125435,
},
["Cañón de mano de Cho"] = {
125437,
},
["Revivir mascotas"] = {
125439,
133994,
},
["Trigger Elder Chi"] = {
125442,
},
["Trigger Elder Hou"] = {
125443,
},
["Trigger Prisoner"] = {
125445,
},
["Interrogation Tracking"] = {
125447,
},
["Lanzar explosivo mántide"] = {
125448,
},
["División de espíritu"] = {
125450,
125615,
125616,
125617,
125618,
},
["Corrupción definitiva"] = {
125451,
},
["Catapultar explosivo"] = {
125453,
},
["Fragmento de espíritu"] = {
125454,
184222,
221873,
221878,
},
["Reeltime Strategy: Summon Jiao Spawn"] = {
125455,
},
["Reverse Cast Copy Damage with Summons"] = {
125457,
},
["Tirón de sedal"] = {
125460,
131712,
131715,
131718,
},
["Reeltime Strategy: AICast Tug Line 1"] = {
125461,
},
["Portal explotado"] = {
125463,
},
["Reeltime Strategy: General Trigger to Ju Lien"] = {
125465,
},
["Estrategia en tiempo real"] = {
125466,
},
["Root Self (Permanent)"] = {
125467,
},
["Reeltime Strategy: Objective Complete"] = {
125468,
},
["Lorewalker Cho Aura"] = {
125469,
},
["Criteria Complete"] = {
125470,
243037,
},
["Eject Teleport  Boss Emote"] = {
125472,
},
["Delay Aura"] = {
125473,
},
["Cubo de aceite inflamable"] = {
125475,
},
["Antorcha del Shadopan"] = {
125476,
128944,
128996,
},
["Aceite inflamable"] = {
125477,
126369,
},
["Recoger lirio de marisma"] = {
125479,
},
["Tajo abrasador"] = {
125480,
188059,
188060,
188076,
188100,
189981,
190006,
190007,
190013,
190301,
237596,
240293,
240294,
240295,
245857,
245858,
245859,
245861,
1253950,
1253953,
1255208,
1255335,
1255348,
1257701,
1257721,
1257722,
1257736,
1257745,
1278803,
1278866,
1278878,
},
["Tejido de luz"] = {
125487,
390992,
390993,
},
["Resplandor oscuro"] = {
125488,
},
["Picadura ardiente"] = {
125490,
},
["Rompescudos"] = {
125492,
125493,
125506,
125507,
372375,
372377,
},
["Golpe de sartén"] = {
125494,
},
["Glóbulo de ámbar"] = {
125498,
125501,
142189,
142190,
},
["Señal de ámbar"] = {
125502,
},
["Giro de las estrellas"] = {
125504,
},
["Ambargedón"] = {
125508,
},
["Velocidad jinja"] = {
125509,
125510,
},
["Clear Riot Shield"] = {
125514,
},
["Invocar gong personal"] = {
125515,
},
["Force Player to Summon Gong"] = {
125516,
},
["TAILORING TEMPLATE"] = {
125519,
},
["Caperuza de lanaviento"] = {
125523,
},
["Sobrehombros de lanaviento"] = {
125524,
},
["Guerrera de lanaviento"] = {
125525,
},
["Guantes de lanaviento"] = {
125526,
},
["Pantalones de lanaviento"] = {
125527,
},
["Brazales de lanaviento"] = {
125528,
},
["Botas de lanaviento"] = {
125529,
},
["Cinturón de lanaviento"] = {
125530,
},
["Capucha de seda de contendiente"] = {
125531,
},
["Amito de seda de contendiente"] = {
125532,
},
["Vestimenta de seda de contendiente"] = {
125533,
},
["Manijas de seda de contendiente"] = {
125534,
},
["Pantalones de seda de contendiente"] = {
125535,
},
["Puños de seda de contendiente"] = {
125536,
},
["Borceguíes de seda de contendiente"] = {
125537,
},
["Cinturón de seda de contendiente"] = {
125538,
},
["Capucha de satén de contendiente"] = {
125539,
},
["Amito de satén de contendiente"] = {
125540,
},
["Vestimenta de satén de contendiente"] = {
125541,
},
["Manijas de satén de contendiente"] = {
125542,
},
["Pantalones de satén de contendiente"] = {
125543,
},
["Puños de satén de contendiente"] = {
125544,
},
["Borceguíes de satén de contendiente"] = {
125545,
},
["Cinturón de satén de contendiente"] = {
125546,
},
["Gran toga de tuercehechizos"] = {
125547,
},
["Guantes de tuercehechizos"] = {
125548,
},
["Togas de creación"] = {
125549,
},
["Guantes de creación"] = {
125550,
},
["Madeja de paño de lanaviento"] = {
125551,
},
["Hilo de hechizo perlescente"] = {
125552,
131863,
},
["Hilo de hechizo cerúleo"] = {
125553,
131862,
},
["Cartera real"] = {
125556,
},
["Seda imperial"] = {
125557,
},
["Toga de reinado eterno"] = {
125558,
},
["Guantes de seda imperial"] = {
125559,
},
["Legado del Emperador"] = {
125560,
},
["Cascada saurok"] = {
125563,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
},
["Tajo aplastante"] = {
125568,
},
["Recolectando ámbar"] = {
125569,
125573,
},
["Fijación salvaje"] = {
125570,
},
["Despegue"] = {
125572,
231930,
282205,
287441,
1232705,
1243349,
},
["Clear Riot Shield Anims"] = {
125577,
},
["Patada de ciclón"] = {
125579,
125580,
},
["Nimbo"] = {
125581,
131685,
},
["Invocar Relámpago de jade"] = {
125582,
},
["Círculo"] = {
125583,
1286217,
1287263,
1288208,
},
["Arte del wok"] = {
125584,
125585,
145283,
},
["Arte del guiso"] = {
125586,
125590,
145281,
},
["Arte de la vaporera"] = {
125587,
125591,
145282,
},
["Arte del horno"] = {
125588,
125592,
145280,
},
["Arte de la cerveza"] = {
125589,
125593,
145278,
},
["Festín de wok"] = {
125594,
126495,
126541,
},
["Gran festín de wok"] = {
125595,
126496,
},
["Festín de guisos"] = {
125596,
126497,
126542,
},
["Gran festín de guisos"] = {
125597,
126498,
},
["Festín al vapor"] = {
125598,
126499,
126543,
},
["Gran festín al vapor"] = {
125599,
126500,
},
["Festín de asados"] = {
125600,
126501,
126544,
},
["Gran festín de asados"] = {
125601,
126502,
},
["Festín de brebajes"] = {
125602,
126503,
126545,
},
["Gran festín de brebajes"] = {
125603,
126504,
},
["Lluvia intensa"] = {
125605,
246795,
287702,
338343,
338344,
},
["¡Apunten!"] = {
125609,
},
["Cohete de Ruk-Ruk"] = {
125612,
125613,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
430211,
},
["Cosmetic Jade Lightning"] = {
125628,
},
["Fuente de corrupción de sha"] = {
125630,
125631,
125651,
125666,
},
["Hoja ahumada"] = {
125633,
125657,
},
["Llamar a Nomi"] = {
125634,
},
["Barrica de pescado a la espalda"] = {
125635,
},
["Waking Kovok Trigger"] = {
125637,
},
["Invocar a Kovok"] = {
125641,
125922,
125989,
},
["Kovok Force Cast Summon"] = {
125642,
},
["Asolamiento Arcano"] = {
125645,
},
["Agarre parasitario"] = {
125652,
},
["The Mariner's Revenge: Phase Aura"] = {
125653,
},
["Emissive Bug Test"] = {
125682,
},
["Saltanieblas Jr."] = {
125685,
},
["Ron con plátano"] = {
125686,
},
["Cart Control Capture Point Unit North"] = {
125695,
},
["Cart Control Capture Point Unit South"] = {
125696,
},
["Player Vehicle Aura"] = {
125697,
},
["Ooksplosión"] = {
125699,
125885,
125887,
},
["Fuegos artificiales de Cho"] = {
125700,
125923,
},
["Combinar resina pequeña"] = {
125701,
125703,
},
["Combinar resina grande"] = {
125704,
125705,
},
["Canalizar corrupción"] = {
125706,
125713,
130022,
130023,
},
["The Mariner's Revenge: Summon Soggy"] = {
125709,
},
["Activador de trampa de resina"] = {
125711,
},
["Invocar resina grande"] = {
125712,
},
["Tajo de viento"] = {
125714,
125716,
126419,
126421,
126426,
131594,
131595,
131596,
},
["Ping Victim"] = {
125715,
125925,
},
["Fuerza de corrupción"] = {
125718,
},
["Hot Oil Cauldron Torch (and Stun)"] = {
125721,
},
["Picaveneno"] = {
125722,
},
["Nube de picaveneno"] = {
125723,
},
["Asalto desganado"] = {
125728,
},
["Delay Update"] = {
125729,
},
["Cancelar ámbar"] = {
125730,
},
["Haciéndose el muerto"] = {
125733,
},
["Paso presto"] = {
125734,
125741,
125742,
163683,
419959,
420084,
420086,
420100,
420113,
},
["Reverencia honorable"] = {
125735,
},
["Terrores nocturnos"] = {
125736,
125745,
277953,
1301313,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["Sorpresa de roedor de pantano"] = {
125738,
125749,
},
["Honor"] = {
125739,
},
["Kovok Tracking"] = {
125743,
},
["The Mariner's Revenge: Boat Exit Spell"] = {
125744,
},
["Force Cast Summon (Vehicle Seat)"] = {
125746,
},
["Disfraz de oveja"] = {
125748,
},
["The Mariner's Revenge"] = {
125750,
},
["The Mariner's Revenge: Reverse Cast Ride and Controller Aura"] = {
125751,
},
["Invocar a Krungko"] = {
125752,
},
["Player Summon Nazgrim and Mishi"] = {
125757,
},
["Miedo sobrecogedor"] = {
125758,
1304046,
1304047,
1308669,
},
["test"] = {
125761,
127469,
162941,
163001,
244059,
},
["The Mariner's Revenge: Bow Destroyed"] = {
125776,
},
["The Mariner's Revenge: Port Side Destroyed"] = {
125777,
},
["The Mariner's Revenge: Starboard Side Destroyed"] = {
125778,
},
["The Mariner's Revenge: Stern Destroyed"] = {
125779,
},
["The Mariner's Revenge: Objectives Complete"] = {
125780,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parásito fanático"] = {
125785,
},
["Test - Highlighting Test - Highlighting On"] = {
125788,
},
["Test - Highlighting Test - Highlighting Off"] = {
125789,
},
["Player Summon Kiryn and Mishi"] = {
125793,
125948,
},
["Test World FX Aura"] = {
125795,
},
["Sanar mascotas de duelo"] = {
125801,
},
["Nieblas de sanación"] = {
125802,
130770,
148728,
239765,
263496,
},
["Trampa de ámbar"] = {
125803,
125826,
127880,
129161,
129191,
278818,
279558,
},
["Kyrin Kill Credit Strip See Invis"] = {
125804,
},
["Sonido pasmante"] = {
125805,
},
["Player Summon Shokia and Mishi"] = {
125807,
},
["Golpe casi invisible"] = {
125809,
125810,
125811,
},
["Shokia Kill Credit Strip See Invis"] = {
125814,
},
["Player Summon Rivett and Mishi"] = {
125815,
},
["Rivett Kill Credit Strip See Invis"] = {
125818,
},
["Experienced Guide Despawn Aura"] = {
125819,
},
["Invocar trampa de ámbar"] = {
125823,
},
["Rocío cáustico"] = {
125825,
125845,
276890,
276898,
},
["Busto de Mazu"] = {
125828,
},
["Residuo cáustico"] = {
125830,
1296602,
1296667,
1306721,
},
["A Toast To You"] = {
125836,
},
["Hombre ardiente"] = {
125844,
125852,
125861,
},
["Buen trabajo"] = {
125864,
},
["Bomba de colmena tóxica"] = {
125865,
125866,
125875,
125876,
125908,
},
["Castañazo"] = {
125868,
},
["Vómito tóxico"] = {
125870,
125871,
137735,
137736,
210150,
210159,
210164,
210166,
217828,
217851,
224719,
},
["Pose de lucha"] = {
125874,
},
["Pan fresco"] = {
125879,
},
["Cálido y acogedor"] = {
125880,
},
["Vuelo zen"] = {
125883,
195197,
223445,
},
["Summon Nurong for Ring Transition"] = {
125884,
},
["Hoja sónica"] = {
125886,
125888,
},
["Libro de cocina de aprendiz"] = {
125889,
125890,
},
["Liberar al Sha del odio"] = {
125891,
},
["Invocar a Nurong para la lucha"] = {
125897,
},
["Libro de cocina de oficial"] = {
125898,
},
["Sha Cosmetic Smoke"] = {
125904,
},
["Berrido de caos"] = {
125907,
238110,
243011,
387522,
387547,
},
["Invocar barril de brebaje amargo"] = {
125911,
125912,
125913,
},
["Disparo demoledor"] = {
125914,
125915,
133432,
165980,
},
["Explosión de brebaje amargo"] = {
125916,
},
["Gong de Zen Pao"] = {
125917,
},
["Bitter Brew Barrel Targeting"] = {
125919,
},
["¡Mono a la cara!"] = {
125921,
125926,
125929,
},
["Invocar a Kaz'tik"] = {
125924,
},
["Player Summon Taylor and Mishi"] = {
125928,
},
["Ojo atento"] = {
125933,
125935,
125936,
225346,
225347,
225348,
225349,
308658,
308660,
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Summon Transition Cho"] = {
125934,
},
["Summon Tenwu for Ring Transition"] = {
125938,
},
["Invocar a Tenwu para la lucha"] = {
125939,
},
["Abandon \"Kovok Training\" Clean Up"] = {
125940,
},
["Lanzar sudor"] = {
125943,
},
["Invocar charco de sudor"] = {
125945,
},
["Pies pegajosos"] = {
125946,
306539,
},
["Taylor Kill Credit Strip See Invis"] = {
125947,
},
["Golpe karateka"] = {
125951,
125954,
},
["Mishka Kill Credit Strip See Invis"] = {
125956,
},
["Vigilancia de Tanquiss"] = {
125957,
},
["Puño de chi"] = {
125959,
},
["Overpacked Firework Launcher Ping"] = {
125961,
},
["Player Summon Sully and Mishi"] = {
125963,
},
["Firework Launcher Inactive"] = {
125964,
},
["Sully Kill Credit Strip See Invis"] = {
125968,
},
["Cerveza vudú"] = {
126331,
127638,
127639,
},
["Overpacked Firework Launcher Successful Ping"] = {
125969,
},
["AICast Overpacked Firework"] = {
125970,
},
["Batir suelo"] = {
125971,
},
["Floot Toot"] = {
125975,
125976,
125977,
141559,
141563,
141564,
141565,
},
["Kovok's Heartbroken"] = {
125979,
},
["Flor de agua"] = {
125980,
125981,
125982,
125984,
147439,
147440,
147441,
147442,
},
["Llama arremolinada"] = {
125985,
125999,
126004,
1279180,
1279181,
},
["Hoja de ceniza"] = {
125987,
},
["Aturdido por fuegos artificiales"] = {
125992,
},
["Somewhere Inside: Interaction Spell"] = {
125993,
},
["Feeding Kovok Credit"] = {
125994,
},
["Aguado"] = {
126002,
},
["Charco de relámpagos"] = {
126006,
128141,
128142,
129655,
129657,
129695,
132020,
309667,
309668,
309669,
348606,
348608,
},
["Explotar barril"] = {
126010,
126521,
130834,
},
["Asalto aéreo"] = {
126011,
126013,
126017,
},
["Activar artefacto"] = {
126022,
},
["Apagado"] = {
126025,
271965,
272438,
273247,
298139,
313594,
341601,
346619,
349274,
349912,
363447,
363448,
363449,
365591,
1217629,
},
["Baba pegajosa"] = {
126026,
265569,
265574,
},
["Gorejowl Sword Cosmetic"] = {
126028,
},
["Achievement Verification Aura"] = {
126029,
},
["Caparazón protector"] = {
126030,
130728,
133615,
219060,
},
["Llamas inmoladoras"] = {
126031,
},
["Camorra"] = {
126037,
},
["Mogu Runes (Horizontal)"] = {
126038,
},
["Punzada oxidada"] = {
126042,
127513,
147645,
147694,
},
["Invocar a Dafeng"] = {
126043,
},
["Efecto de sonido: Forma de viaje"] = {
126044,
},
["Salto de Nucasangre"] = {
126047,
},
["Cólera del manipulador"] = {
126049,
128853,
128854,
},
["Sound Effect: Stag Form"] = {
126056,
},
["¡Filete delicioso!"] = {
126058,
},
["Bramido brumoso"] = {
126061,
},
["Sol agostador"] = {
126064,
},
["Runa acuciante"] = {
126065,
},
["Presteza del deslizador"] = {
126066,
},
["Test - Scale Stack Removal"] = {
126067,
},
["Resguardo de runa mogu"] = {
126068,
},
["Dispel Magic Test"] = {
126070,
},
["AICast: Socket Klaxxi Resonating Crystal"] = {
126071,
},
["Magulladura sañosa"] = {
126072,
260067,
260266,
267108,
267637,
272237,
458096,
1281543,
},
["Enable Stalker Search"] = {
126073,
},
["Neblina de hierro"] = {
126076,
126078,
},
["Testarudo"] = {
126077,
},
["Summon Chat Bunny"] = {
126081,
146345,
146719,
147627,
197566,
},
["Runa de poder mogu"] = {
126082,
145458,
145460,
145461,
255475,
255476,
},
["Runa azul mogu"] = {
126092,
},
["Runa roja mogu"] = {
126093,
},
["Glifo de la Val'kyr"] = {
126094,
126696,
},
["Chomp Checker"] = {
126100,
126101,
},
["Animar quilen"] = {
126102,
},
["Garra salvaje"] = {
126105,
126106,
259825,
},
["Abalanzamiento aplastante"] = {
126107,
126108,
450196,
450200,
450205,
},
["Moneda de distracción"] = {
126109,
},
["Flag Wodin's Mantid Shanker"] = {
126110,
},
["Efecto de ámbar resplandeciente"] = {
126116,
},
["Huevo podrido"] = {
126117,
286675,
},
["Dardo de letargo"] = {
126118,
},
["Campo de disonancia corrupto"] = {
126121,
126122,
126125,
130715,
},
["Confesión"] = {
126123,
197708,
},
["Aliméntame"] = {
126124,
312325,
},
["Llamas de duda"] = {
126128,
126130,
398300,
398301,
},
["Ave en percha"] = {
126129,
},
["Pozo de Luz"] = {
126135,
126141,
372835,
372838,
439820,
440616,
},
["Ligar luz"] = {
126136,
},
["Lightspring Trigger"] = {
126137,
},
["Lightspring Driver"] = {
126138,
},
["Descarga de sha"] = {
126139,
128872,
131376,
134826,
143290,
143293,
143295,
},
["Duda creciente"] = {
126143,
126147,
325790,
},
["Brebaje de los Cuatro Sentidos"] = {
126144,
126654,
},
["Ave comiendo"] = {
126146,
},
["Golosina de cocodrilo"] = {
126148,
126157,
126158,
126178,
},
["Duda abrumadora"] = {
126151,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Filos infalibles"] = {
126156,
},
["Summon Faction Choice Lead-in Controller"] = {
126162,
},
["Firework Cosmetic 1"] = {
126169,
267315,
},
["Keg Aura"] = {
126176,
},
["Golpe dominante"] = {
126177,
126189,
126194,
169117,
169119,
},
["Fusionar fragmentos de cielo"] = {
126180,
},
["Fuerza abrumadora"] = {
126181,
},
["Eliminar protecciones"] = {
126182,
},
["Mogu Runes (Vertical)"] = {
126183,
},
["Cuchillada"] = {
126184,
126815,
187708,
197924,
205435,
},
["Llamar a alma esclavizada"] = {
126185,
},
["Ave rascándose"] = {
126186,
},
["Mandíbulas de saña"] = {
126187,
127620,
},
["Embozo de nimbo"] = {
126188,
},
["Llamar a almas esclavizadas"] = {
126190,
126192,
},
["Fuerza oculta"] = {
126196,
},
["Skill Step Minimum"] = {
126197,
},
["Skill Step"] = {
126198,
},
["Alma separada"] = {
126200,
126228,
206506,
229524,
229534,
230951,
230981,
262966,
267196,
267622,
278275,
337687,
367769,
},
["Desgarrar alma"] = {
126202,
126203,
126206,
126390,
155008,
183132,
216387,
216391,
224541,
224542,
330880,
},
["Choque de los Diez Truenos"] = {
126205,
},
["Martillo de los Diez Truenos"] = {
126207,
},
["Hoja imbuida de jade"] = {
126208,
},
["Fuego yaungol"] = {
126211,
126212,
},
["Sujetando a Ratita"] = {
126217,
},
["Invocar ratita"] = {
126219,
},
["Lanzar ratita"] = {
126221,
},
["Alarido histérico"] = {
126223,
287174,
},
["Truco de cocina"] = {
126225,
},
["Peso de piedra"] = {
126226,
},
["Emote - Attack Unarmed State"] = {
126234,
},
["Celestial Experience MASTER"] = {
126238,
},
["Dominación de Shao-Tien superior"] = {
126245,
},
["Brinquitos"] = {
126247,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["Zancudo acuático"] = {
126249,
},
["Colorín, colorado"] = {
126250,
},
["Molinillo"] = {
126251,
},
["Combat Sound Loop"] = {
126252,
},
["Rasgar carne"] = {
126253,
131108,
223967,
299923,
314531,
386640,
},
["Instintos ferales"] = {
126254,
},
["Quest - Townlong Steppes - Give Stealth Daily Items"] = {
126258,
},
["Desatar almas"] = {
126263,
126264,
126265,
126299,
},
["Empalar carne"] = {
126269,
},
["Vial de sangre icorosa"] = {
126270,
},
["Summon Event Bunny 00"] = {
126273,
},
["Sombras chisporroteantes"] = {
126274,
},
["Aguijón del Atracador de Cadáveres"] = {
126275,
126563,
},
["Patada contundente"] = {
126277,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["Destrucción elemental"] = {
126281,
126282,
126284,
168038,
},
["Agua helada"] = {
126285,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Ruinas humeantes"] = {
126287,
126289,
126296,
},
["Pistola de dragón goblin, versión 2"] = {
126293,
126294,
127128,
},
["Test - Townlong Steppes - Give Stealth Daily Items"] = {
126302,
},
["Alas de mántide"] = {
126303,
126315,
126320,
127498,
129605,
132272,
132273,
132274,
132441,
142480,
279559,
279630,
279633,
279967,
281330,
},
["Flagquest Xuen Chat"] = {
126306,
},
["El puño de hierro"] = {
126307,
},
["Suero paralizante"] = {
126308,
126310,
},
["Trote sobre la superficie"] = {
126311,
},
["Inyección corrosiva"] = {
126312,
},
["Nube corrosiva"] = {
126313,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["Alas de mántide verdes"] = {
126316,
},
["Soplar cuerno"] = {
126318,
},
["Flechas congeladas"] = {
126321,
},
["Lanzamiento apabullante"] = {
126322,
126876,
},
["Brinco aplastante"] = {
126323,
126329,
126334,
},
["Brebaje sorprendentemente sabroso"] = {
126324,
},
["Sha Fight 01 MASTER"] = {
126327,
},
["Teleport to Combat Spot"] = {
126333,
},
["Sha Birth 01"] = {
126335,
},
["Golpe del loto"] = {
126338,
},
["Exponer vulnerabilidad"] = {
126340,
},
["Maestro batidor"] = {
126342,
},
["Talking Skull: Gandling Dead"] = {
126343,
},
["El toque del aojador"] = {
126344,
},
["Invocar espíritu de violencia"] = {
126349,
},
["Sujetando espada"] = {
126351,
164911,
164912,
},
["Lanzar espada"] = {
126352,
199574,
199577,
199578,
},
["Grito de guerra de imperión"] = {
126353,
},
["Golpe aplastante"] = {
126356,
127189,
127492,
158301,
158664,
176727,
176728,
186974,
199237,
217238,
232209,
232210,
251096,
277273,
306377,
317985,
319380,
335097,
335098,
335100,
335308,
335531,
336447,
342395,
347221,
355063,
396752,
423431,
423432,
430113,
1215563,
1270646,
1299117,
1299144,
},
["Pasta de cresas"] = {
126357,
126361,
126363,
},
["Esposas"] = {
126359,
},
["Mil golpes"] = {
126366,
126367,
},
["Flagquest Violence Kill"] = {
126368,
},
["Golpe oculto"] = {
126374,
126376,
},
["Tormenta de cuervos"] = {
126379,
126394,
126399,
126424,
1276366,
1276367,
1276370,
1276371,
1276374,
1276375,
1276376,
1276915,
},
["Cristalización fraccionaria"] = {
126380,
},
["Bendición de Shek'zeer"] = {
126381,
},
["Hozen en la niebla"] = {
126382,
},
["Cuentos de peces"] = {
126383,
},
["Granito rojo"] = {
126384,
},
["Corazón oscuro de los mogu"] = {
126385,
},
["Por qué merece la pena luchar"] = {
126386,
},
["Canción de los yaungol"] = {
126387,
},
["Corazón del enjambre mántide"] = {
126388,
},
["Parapente goblin"] = {
126389,
126392,
147150,
160277,
292427,
391616,
1217107,
1217113,
1217114,
1218606,
},
["TAR Pedestal - Trainer, Monk"] = {
126391,
},
["Las siete cargas de Shaohao"] = {
126395,
},
["Balada de Liu Lang"] = {
126396,
},
["Ataque arremetido"] = {
126397,
},
["Granito verde"] = {
126401,
},
["Granito azul"] = {
126405,
},
["Hesik Emerges Ground Effect"] = {
126407,
},
["Propulsión delantera"] = {
126408,
144391,
168361,
185732,
222859,
226873,
256529,
274115,
334751,
336241,
351134,
352154,
352165,
352170,
352176,
352356,
352477,
352478,
352697,
354235,
354321,
384745,
393801,
456844,
469825,
1264272,
},
["Sha Fight 02 MASTER"] = {
126409,
},
["Celo temerario"] = {
126410,
},
["Sha Birth 02"] = {
126411,
},
["Don't Fall"] = {
126412,
},
["Invocar espíritu de ira"] = {
126413,
},
["Zarpas llameantes"] = {
126414,
},
["Zarpa llameante"] = {
126416,
},
["Fragmento"] = {
126417,
126418,
126422,
194327,
194344,
194345,
194375,
194381,
194847,
198551,
225482,
250193,
260258,
302447,
302448,
302449,
302451,
302461,
302463,
303176,
303177,
448610,
},
["Flagquest Anger Kill"] = {
126425,
},
["Theramore Fire Bunny Visual A"] = {
126427,
},
["Flag Tracking for Hisek"] = {
126428,
},
["Theramore Fire Bunny Visual B"] = {
126431,
},
["Theramore Fire Bunny Visual C"] = {
126432,
},
["Campeón Tushui"] = {
126434,
},
["Campeón Huojin"] = {
126436,
},
["Gas corrosivo"] = {
126437,
126441,
126442,
},
["Flag Tracking for Zarik"] = {
126438,
},
["Invocar a Kor'ik"] = {
126439,
},
["Dread Wastes - Despawn All Summons & Update Auras"] = {
126446,
},
["Hesik Tracking Cleared"] = {
126447,
},
["Aliento del Príncipe Negro"] = {
126448,
126716,
131808,
131809,
136204,
136205,
136206,
},
["Aplastar revuelta"] = {
126455,
},
["Perforaniebla"] = {
126457,
},
["Joyatrón 4000"] = {
126459,
127129,
},
["Revuelta pandaren"] = {
126460,
},
["Yunque térmico"] = {
126462,
127131,
},
["Summon Hisek (Version 2)"] = {
126464,
},
["Jaula de espíritu"] = {
126466,
126485,
126486,
126510,
},
["Energizar maná"] = {
126467,
},
["Item - Proc Mana Energize"] = {
126468,
},
["Oprimir a los débiles"] = {
126471,
126479,
},
["Depredación"] = {
126473,
126476,
447061,
447066,
447068,
447076,
447085,
447091,
447111,
447140,
447207,
447208,
447231,
455191,
459932,
459936,
465050,
},
["Congelación instantánea"] = {
126478,
245518,
},
["Ver la verdad"] = {
126481,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Páginas arrastradas por el viento"] = {
126483,
},
["Brillos de acero"] = {
126484,
245998,
1276630,
},
["Theramore Embers Bunny Visual"] = {
126488,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Rope Visual"] = {
126493,
169304,
191279,
191283,
},
["Curruption of War Clean-up"] = {
126505,
},
["Corruption Within Clean Up (Despawn Zarik)"] = {
126506,
},
["Cohete de kiparium agotado"] = {
126507,
127138,
},
["Recorremundos geosincrónico"] = {
126508,
127139,
},
["Carga de kunchong"] = {
126512,
126515,
126517,
126518,
126560,
},
["Listo para atacar"] = {
126513,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lecciones del maestro oscuro"] = {
126519,
250047,
},
["Goteo de veneno"] = {
126523,
126527,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["Sobras perpetuas"] = {
126546,
126547,
},
["Sha Birth 03"] = {
126548,
},
["Invocar espíritu de odio"] = {
126549,
126550,
},
["Ride Rope"] = {
126553,
},
["Campanilla de viento yaungol"] = {
126555,
},
["Disparo doble"] = {
126556,
126568,
126572,
325232,
336963,
},
["Carga yaungol"] = {
126558,
},
["Garras descuartizadoras"] = {
126561,
127601,
},
["Garrosh Transform"] = {
126562,
},
["Varian Transform"] = {
126564,
},
["Yaungol Wind Chime Cancel"] = {
126565,
},
["Invocar a familiar arcano"] = {
126566,
126589,
161986,
},
["Invocar a familiar ígneo"] = {
126569,
126587,
},
["Invocar a familiar helado"] = {
126570,
126586,
},
["¡En llamas!"] = {
126573,
405720,
439616,
439698,
1295869,
1323054,
},
["Invocar charco de llamas"] = {
126575,
},
["Recipiente de llamas"] = {
126576,
},
["Luminosidad interna"] = {
126577,
},
["Crear familiar"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Golpe entorpecedor"] = {
126580,
166766,
338637,
338973,
395449,
395458,
395460,
},
["Poderío inquebrantable"] = {
126582,
},
["Redes pegajosas"] = {
126584,
434096,
436072,
436073,
436075,
439780,
},
["Secretos Arcanos"] = {
126588,
},
["Item - Heals Proc Int"] = {
126590,
146315,
146321,
148912,
},
["Flagquest Hatred Kill"] = {
126592,
},
["Cuchilla de precisión"] = {
126596,
},
["Figurilla de señor de la guerra de jade"] = {
126597,
},
["Marca de traidor"] = {
126598,
},
["Carga con espada"] = {
126601,
149561,
},
["Pergamino de ancestros reverenciados"] = {
126606,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Pielortiga"] = {
126615,
},
["Giro Garratormenta"] = {
126619,
126620,
},
["Destreza de combate"] = {
126623,
},
["Quest - Townlong Steppes - Summon S Shado-Pan Trainee"] = {
126624,
},
["Explosión odiada"] = {
126628,
},
["Torbellino de ira"] = {
126632,
126633,
},
["Summon Event Bunny 01"] = {
126635,
},
["Summon Event Bunny 02"] = {
126637,
},
["Summon Event Bunny 03"] = {
126638,
},
["Objeto - Sana Proc Versatilidad"] = {
126641,
},
["Cosmetic Flame"] = {
126642,
126645,
},
["Ráfaga de vagón de guerra"] = {
126643,
},
["Intocable"] = {
126646,
295277,
295278,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Ataques implacables"] = {
126649,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Trigger Hisek Farewell"] = {
126651,
},
["Cosmetic Visual"] = {
126653,
138274,
138275,
154273,
266070,
311345,
435564,
435572,
435583,
},
["Ron con banana"] = {
126655,
},
["La antorcha de la fuerza"] = {
126656,
},
["Prontitud"] = {
126657,
193538,
193539,
318892,
339992,
374267,
1231608,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Lengua acelerada"] = {
126659,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["Crear cristal resonador"] = {
126662,
},
["Flema venenosa"] = {
126669,
1256518,
},
["Summon Wrathion - A"] = {
126670,
135794,
135805,
},
["Summon Wrathion - H"] = {
126671,
135795,
135806,
},
["Summon Correct Scene"] = {
126672,
173154,
},
["Invocar a Tong"] = {
126673,
135793,
135803,
147322,
},
["Summon Main FX Bunny"] = {
126674,
126715,
},
["Piel de espinas"] = {
126675,
},
["Summon Rock FX Bunny"] = {
126676,
},
["Summon Flag - A"] = {
126677,
},
["Summon Flag - H"] = {
126678,
},
["Tong Holding a Tray"] = {
126680,
},
["Tong Holding Wrathion's Cup"] = {
126682,
},
["Wrathion Holds His Drink"] = {
126685,
},
["Globe FX Pre-Explosion"] = {
126686,
},
["Globe FX Spell 02"] = {
126688,
},
["Globe FX Spell Explosion"] = {
126689,
},
["Globe FX Rock Spell 01"] = {
126691,
},
["Globe FX Rock Spell 02"] = {
126692,
},
["Misc Event Spell 01"] = {
126693,
126711,
},
["Teeny Tiny Fel Meteors Visual"] = {
126694,
},
["La Val'kyr"] = {
126695,
},
["Kill Credit and Cleanup"] = {
126698,
135792,
135802,
167842,
169319,
169472,
169746,
170199,
170590,
170610,
180336,
186593,
186787,
},
["Encantar dragón"] = {
126709,
},
["Kill Chat Bunny"] = {
126710,
},
["Quest Complete Trigger"] = {
126712,
135808,
},
["Finale Spell Effects Scene"] = {
126713,
},
["Wrathion's Beam"] = {
126717,
},
["Power Spell FX"] = {
126718,
186630,
},
["Wisdom Spell FX"] = {
126719,
},
["Descarga de miedo"] = {
126720,
},
["Spell FX State 01"] = {
126721,
},
["Spell FX State 02"] = {
126722,
},
["Wrathion's Spellcast"] = {
126723,
},
["Hablando con Wrathion"] = {
126724,
},
["Wrathion's Fire Breath"] = {
126725,
},
["Cleanup and Kill Credit"] = {
126726,
},
["Wrathion Transform"] = {
126729,
},
["Presteza del claro"] = {
126730,
},
["Estandarte saurok"] = {
126732,
},
["Forma del vacío"] = {
126733,
126738,
156955,
163715,
185916,
194249,
218413,
227386,
228264,
250844,
266301,
268305,
275135,
284508,
1223398,
},
["Muelles de sinapsis"] = {
126734,
},
["Presencia reforzadora"] = {
126735,
},
["Detonar todas las bombas"] = {
126737,
},
["Presencia de guardián"] = {
126740,
},
["Explosión de veneno"] = {
126742,
131979,
146606,
216510,
224459,
396475,
},
["Glifo de Amigos sombríos"] = {
126745,
126800,
},
["Marca de los Klaxxi"] = {
126749,
},
["Enjambre feérico"] = {
126753,
209749,
},
["Charco de llamas"] = {
126754,
},
["Agujero de gusano: Pandaria"] = {
126755,
},
["Teleport (DNT)"] = {
126756,
126757,
126758,
126759,
126760,
126761,
126762,
126763,
126764,
126765,
126766,
126767,
126768,
126769,
126770,
126771,
126772,
126773,
126774,
126775,
126776,
126777,
126778,
126779,
126780,
126781,
126782,
126783,
126784,
126785,
169523,
169524,
169525,
169526,
169527,
169528,
169529,
169530,
169531,
169532,
169533,
169534,
169535,
169536,
169537,
169538,
169539,
169540,
169541,
169542,
169543,
169544,
169545,
169546,
169547,
169548,
169549,
169550,
169551,
169552,
169553,
169554,
169555,
169556,
169557,
169558,
169559,
169560,
169561,
169562,
284418,
288148,
288167,
289663,
289673,
289675,
301138,
305891,
312548,
319030,
322082,
342656,
346954,
346956,
351058,
351409,
352737,
354526,
357227,
359330,
359956,
363274,
371236,
371237,
372178,
373674,
404214,
404265,
405938,
411438,
418635,
438699,
467714,
467715,
467721,
467723,
467725,
467731,
468499,
468862,
468928,
472421,
474359,
474484,
474524,
474525,
474633,
474729,
1213243,
1213244,
1213340,
1213341,
1213653,
1213655,
1213789,
1213945,
1213948,
1213987,
1215651,
1215652,
1215654,
1215655,
1215657,
1215658,
1215661,
1215663,
1215664,
1215666,
1215667,
1215669,
1215670,
1215671,
1219303,
1240328,
1240583,
1240899,
1247771,
1255969,
1259832,
1259834,
1260875,
1261031,
1261651,
1261809,
1261810,
1285465,
1285984,
1286164,
1286189,
1286192,
1288209,
},
["Cuchilla de loto"] = {
126786,
},
["Hojas del Ungido"] = {
126787,
126843,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Corpse Spell Focus"] = {
126789,
},
["Flema de sha"] = {
126790,
126792,
130914,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Soul Target"] = {
126791,
},
["Garra de piedra"] = {
126793,
},
["Desvío Sra'thik"] = {
126794,
},
["Unto Dust Thou Shalt Return: Soul Missile"] = {
126795,
},
["El brillo"] = {
126796,
},
["Amigos sombríos"] = {
126797,
},
["Golpe rebanante"] = {
126799,
},
["Unto Dust Thou Shalt Return: Summon Unquenchable"] = {
126802,
},
["Abrir jaula de kunchong"] = {
126803,
},
["Cantando"] = {
126804,
282952,
332343,
1246327,
},
["Cosmetic - Arcane Blast (No Log - Impact Only)"] = {
126807,
},
["Romper voluntad"] = {
126808,
181697,
224507,
337107,
351907,
352492,
352891,
357157,
},
["Voluntad desvaída"] = {
126809,
},
["Escena de portal"] = {
126811,
},
["Límite de velocidad mínima 75%"] = {
126812,
},
["Voluntad rota"] = {
126813,
181702,
211020,
},
["Campo de atenuación"] = {
126816,
407428,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["Aullido ensordecedor"] = {
126818,
214431,
296523,
318995,
},
["Machaque de jade"] = {
126822,
},
["Solicitando apoyo aéreo"] = {
126823,
},
["Perturbación sónica"] = {
126825,
},
["Unto Dust Thou Shalt Return: Summon Hand of Providence"] = {
126832,
},
["Create Statue Smash Area Trigger"] = {
126836,
140171,
},
["¡Enviadlo todo!"] = {
126838,
},
["Resonancia Klaxxi"] = {
126841,
},
["Ambargésico"] = {
126842,
276888,
},
["Danza del loto"] = {
126844,
126847,
},
["Muestra de savia Shek'zeer"] = {
126845,
},
["Placa sangrienta implacable"] = {
126850,
},
["Guanteletes de orden de combate"] = {
126851,
},
["Placa de batalla del maestro ornamentada"] = {
126852,
},
["Puños de guerra forjados con sangre"] = {
126853,
},
["Peto de fe ilimitada"] = {
126854,
},
["Guanteletes de devoción desatada"] = {
126855,
},
["Antorcha Bataari"] = {
126860,
126897,
126898,
126899,
},
["Invocar a Ren Lengua Ígnea"] = {
126861,
},
["Obtención de naranja"] = {
126863,
},
["Detener Tierra agostada"] = {
126868,
},
["Hierro fantasma doblado"] = {
126869,
},
["¡Acelerón de velocidad!"] = {
126870,
},
["Create Speed Boost Area Trigger"] = {
126871,
},
["Mina de feromonas"] = {
126873,
126875,
},
["Desactivación atrevida"] = {
126874,
126878,
},
["Chispas, etc."] = {
126879,
130213,
},
["Fuerza de granito"] = {
126880,
},
["El poderío del Rey del Trueno"] = {
126881,
126883,
},
["Drone Taunt"] = {
126882,
},
["Drone Cleanup"] = {
126884,
},
["Dragonizo pandaren mecánico"] = {
126885,
127135,
},
["Tajo lateral"] = {
126887,
},
["Rompealas"] = {
126889,
},
["Enseñanzas ancestrales del monasterio"] = {
126890,
337172,
347553,
347572,
},
["Peregrinaje zen"] = {
126892,
194004,
194011,
200617,
239211,
293866,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["Peregrinaje zen: Retorno"] = {
126895,
126896,
},
["I Can Have An Icon"] = {
126900,
},
["Desgarre mortal"] = {
126901,
},
["Carga destructiva"] = {
126905,
126906,
},
["Llamada del trueno"] = {
126913,
126915,
126917,
224523,
224524,
},
["Púa mental"] = {
126919,
145550,
154415,
157043,
171852,
175812,
194519,
194527,
201038,
201039,
204028,
235825,
},
["Escudo de almas"] = {
126920,
},
["Égida de guardaenjambre"] = {
126926,
},
["Gracia del ruiseñor"] = {
126927,
},
["Caparazón"] = {
126928,
141303,
271173,
271338,
271340,
271341,
271342,
271343,
271344,
271345,
271346,
271347,
271348,
271349,
271350,
271351,
271352,
271353,
271354,
271355,
271356,
271357,
271358,
271359,
271360,
271361,
271362,
271363,
271939,
},
["Canto de la grulla"] = {
126929,
126931,
},
["Embalar artefacto restaurado"] = {
126935,
196451,
196452,
},
["Magia reclamada"] = {
126936,
126940,
},
["Salva de ámbar"] = {
126937,
126938,
126939,
126941,
},
["Taran Zhu Challenge Mode Credit"] = {
126942,
},
["Golpes mortíferos"] = {
126946,
126947,
310712,
311166,
311167,
311177,
311192,
311197,
311198,
311201,
},
["Strife+Peril Challenge Mode Credit"] = {
126948,
},
["Trial of the King Challenge Mode Credit"] = {
126952,
},
["Impulso vigoroso"] = {
126955,
},
["Magnetita del eremita"] = {
126956,
126993,
},
["Mapa del eremita"] = {
126957,
126992,
},
["Toque de Nalak'sha"] = {
126958,
126966,
},
["Cuerdas de red"] = {
126964,
},
["Bendiciones de vida"] = {
126965,
126969,
126971,
},
["Ofrenda de poder"] = {
126967,
126972,
126974,
212718,
1290972,
1290973,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["Furia de celador"] = {
126970,
},
["Energía cruda"] = {
126973,
},
["Jade líquido"] = {
126975,
126976,
},
["Reconstrucción mejorada"] = {
126978,
126980,
},
["Reconstrucción incompleta"] = {
126979,
},
["Reconstruyendo"] = {
126985,
},
["Cerveza de Ella"] = {
126987,
127141,
},
["Grulla de origami"] = {
126988,
126990,
130918,
},
["Rana de origami"] = {
126989,
126991,
130957,
},
["Sujetando un farol del festival"] = {
126998,
126999,
131104,
},
["Lanzar un farol del festival"] = {
127000,
},
["Visibilidad de vórtice"] = {
127005,
},
["Cometa de Yu'lon"] = {
127006,
127007,
},
["Cometa de Chi-Ji"] = {
127008,
127009,
},
["Inscripción de cuerno de buey"] = {
127012,
127019,
},
["Inscripción de ala de grulla"] = {
127013,
127018,
},
["Inscripción de garra de tigre"] = {
127014,
127017,
},
["Inscripción de colmillo de tigre"] = {
127015,
127016,
},
["Fardo de provisiones"] = {
127025,
127026,
127027,
127028,
127029,
127030,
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
127041,
127042,
127043,
127044,
127045,
127046,
127047,
127049,
127050,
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
127061,
127062,
127063,
127064,
127065,
127066,
127067,
140087,
},
["Bolsa de ingredientes"] = {
127068,
},
["Abrir bolsa de melocotón pandaren"] = {
127070,
},
["Abrir paquete de pimienta negra"] = {
127071,
},
["Abrir bolsa de harina de arroz"] = {
127072,
},
["Abrir bolsa de picadillo"] = {
127073,
},
["Abrir bolsa de carne de tigre cruda"] = {
127074,
},
["Abrir bolsa de filete de mushan"] = {
127075,
},
["Abrir bolsa de carne de tortuga cruda"] = {
127076,
},
["Abrir bolsa de carne de cangrejo"] = {
127077,
},
["Abrir bolsa de pechugas de ave silvestre"] = {
127078,
},
["Abrir bolsa de repollos verdes"] = {
127079,
},
["Abrir bolsa de zanahorias Jugosagaz"] = {
127080,
},
["Abrir bolsa de calabazas mogu"] = {
127081,
},
["Abrir bolsa de cebolletas"] = {
127082,
},
["Abrir bolsa de puerros Rojaflor"] = {
127083,
},
["Abrir bolsa de ginseng"] = {
127084,
},
["Abrir bolsa de morujas"] = {
127085,
},
["Abrir bolsa de calabacines de jade"] = {
127086,
},
["Abrir bolsa de melón a rayas"] = {
127087,
},
["Abrir bolsa de nabas rosas"] = {
127088,
},
["Abrir bolsa de nabas blancas"] = {
127089,
},
["Abrir bolsa de arroz"] = {
127090,
},
["Abrir bolsa de leche de yak"] = {
127091,
},
["Abrir bolsa de salsa de soja centenaria"] = {
127092,
},
["Abrir bolsa de tallarines instantáneos"] = {
127093,
},
["Abrir bolsa de peces alveolares de jade"] = {
127094,
},
["Abrir bolsa de gambas mantis gigantes"] = {
127095,
},
["Abrir bolsa de salmones emperador"] = {
127096,
},
["Abrir bolsa de mandarines panzarroja"] = {
127097,
},
["Abrir bolsa de guramis tigre"] = {
127098,
},
["Abrir bolsa de danios enjoyados"] = {
127099,
},
["Abrir bolsa de pulpos de arrecife"] = {
127100,
},
["Abrir bolsa de poliodóntidos de Krasarang"] = {
127101,
},
["Abrir bolsa de carpas doradas"] = {
127102,
},
["Abrir bolsa de morcillo tierno"] = {
127103,
},
["Abrir bolsa de solomillo"] = {
127104,
},
["Abrir bolsa de pez espinoso"] = {
127105,
},
["Abrir bolsa de carne de pinzatuerca"] = {
127106,
},
["Abrir bolsa de senderuelas"] = {
127107,
},
["Abrir bolsa de crisálida de gusano de seda"] = {
127108,
},
["Abrir bolsa de frijoles rojos"] = {
127109,
},
["Abrir bolsa de huevo de granja"] = {
127110,
},
["Tornillos de hierro fantasma"] = {
127113,
},
["Pólvora muy explosiva"] = {
127114,
},
["Armadura de retina ligera"] = {
127117,
},
["Armadura de retina ágil"] = {
127118,
},
["Armadura de retina de camuflaje"] = {
127119,
},
["Armadura de retina mortal"] = {
127120,
},
["Armadura de retina energizada"] = {
127121,
},
["Armadura de retina especializada"] = {
127122,
},
["Armadura de retina reforzada"] = {
127123,
},
["Gafas perforaniebla"] = {
127130,
},
["Generador de agujeros de gusano: Pandaria"] = {
127132,
},
["Dragonizo de hierro fantasma"] = {
127134,
},
["Caza mayor"] = {
127136,
204308,
},
["Rifle de francotirador de trillium"] = {
127137,
},
["Barril de maestro cervecero honorario"] = {
127145,
136280,
136281,
136285,
136288,
136290,
136291,
},
["¡Cógelo! Práctica"] = {
127152,
},
["Dragón nimbo ónice"] = {
127154,
},
["Dragón nimbo carmesí"] = {
127156,
},
["Dragón nimbo ónice célico"] = {
127158,
},
["Desorientar"] = {
127159,
156266,
1293307,
1314082,
},
["Teleport Out Of Pool"] = {
127160,
402895,
},
["Dragón nimbo carmesí célico"] = {
127161,
},
["Dragón nimbo dorado célico"] = {
127164,
},
["Yu'lei, hija de Jade"] = {
127165,
},
["Dragón nimbo azur célico"] = {
127169,
},
["Dragón nimbo astral"] = {
127170,
},
["Ancient Guo-Lai Cache Reputation"] = {
127172,
},
["Abrir alijo Guo-Lai antiguo"] = {
127173,
},
["Grulla de montar azur"] = {
127174,
},
["¡Tengo una bomba!"] = {
127175,
127226,
127231,
127232,
127235,
127242,
},
["Grulla de montar dorada"] = {
127176,
435123,
},
["Grulla de montar regia"] = {
127177,
},
["Grulla de montar de la selva"] = {
127178,
},
["Grulla de montar albina"] = {
127180,
},
["Memoria de Don Mamporro"] = {
127196,
127205,
127206,
127207,
129571,
},
["Yak de montar negro"] = {
127209,
},
["Yak de expedición modesta"] = {
127213,
},
["Yak de montar gris"] = {
127216,
},
["Yak de montar rubio"] = {
127220,
},
["Visiones de locura"] = {
127230,
273949,
273950,
273951,
274004,
274016,
274052,
1282609,
},
["Liberar cachorros"] = {
127233,
234639,
},
["Fatal Blow Trigger"] = {
127234,
},
["[PH] Mogu Pain Barrier"] = {
127237,
},
["Kidnapped Puppy Cosmetic"] = {
127238,
127239,
127240,
127241,
},
["Arremetida fatal"] = {
127243,
127245,
127246,
},
["Invocar guerrero de terracota"] = {
127247,
},
["Conocimiento antiguo"] = {
127250,
221646,
221648,
},
["Vórtice de relámpagos"] = {
127251,
189063,
},
["Barrido de relámpagos"] = {
127253,
},
["Fragor de jade"] = {
127258,
},
["Pisotón de jade"] = {
127259,
},
["Vínculo de piedra"] = {
127261,
},
["Palos de Dolor"] = {
127262,
},
["Ritual antiguo"] = {
127263,
129861,
334280,
341387,
},
["Dolor"] = {
127264,
185244,
187724,
249194,
350766,
},
["Invocar Torbellino de espadas"] = {
127265,
},
["Frenesí eterno"] = {
127269,
},
["Terapia de choque"] = {
127270,
},
["Zancudo acuático carmesí"] = {
127271,
},
["Zancudo acuático naranja"] = {
127272,
},
["Zancudo acuático de jade"] = {
127274,
},
["Marcado para la ejecución"] = {
127275,
},
["[PH] Mogu Pain Barrier Periodic"] = {
127277,
},
["Zancudo acuático dorado"] = {
127278,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Picadura Lenguavil"] = {
127280,
},
["Magia birlada"] = {
127281,
},
["Desatar tornado"] = {
127282,
},
["Frenesí de tormenta"] = {
127283,
399052,
399053,
462695,
},
["Crecimiento simbiótico"] = {
127284,
129712,
129713,
129714,
129715,
129716,
129717,
129718,
129719,
129720,
129721,
},
["Agua refulgente"] = {
127285,
},
["Tortuga dragón negra"] = {
127286,
},
["Tortuga dragón azul"] = {
127287,
},
["Tortuga dragón marrón"] = {
127288,
},
["Tortuga dragón morada"] = {
127289,
},
["Tortuga dragón roja"] = {
127290,
},
["Gota"] = {
127291,
},
["Visión acuática"] = {
127292,
196963,
},
["Gran tortuga dragón verde"] = {
127293,
},
["Golpe de eremita"] = {
127294,
},
["Gran tortuga dragón negra"] = {
127295,
},
["Spawn Flash 1"] = {
127296,
},
["Spawn Flash 2"] = {
127297,
},
["Spawn Flash 3"] = {
127298,
},
["Poderío imparable"] = {
127299,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Gran tortuga dragón azul"] = {
127302,
},
["Focus State Cosmetic - Initial Inactive State"] = {
127303,
},
["Focus State Cosmetic - Damaged State"] = {
127304,
},
["Focus State Cosmetic - Activate State"] = {
127305,
},
["Focus State Cosmetic"] = {
127306,
127307,
},
["Gran tortuga dragón marrón"] = {
127308,
},
["Abalorio birlado"] = {
127309,
127312,
127317,
},
["Gran tortuga dragón morada"] = {
127310,
},
["Invocar explorador de guerra Salyin"] = {
127311,
},
["Grito de guerra de Salyin"] = {
127313,
129867,
129868,
},
["Imagen de reflejo celeste"] = {
127315,
129803,
},
["Presteza de la Naturaleza"] = {
127316,
132158,
},
["Brisa suave"] = {
127318,
129659,
185224,
185227,
},
["Espíritu del valle."] = {
127319,
},
["Plátano mágico"] = {
127320,
129618,
129620,
},
["Ofrenda de paz"] = {
127322,
},
["Holgazán de playa"] = {
127323,
130157,
130158,
},
["Invocar a Útil Wikky"] = {
127325,
130195,
},
["Invocar proles de Quelícera"] = {
127326,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["Embozo Wu Kao"] = {
127330,
},
["Ola de dolor"] = {
127332,
363539,
1248191,
},
["Sacudida dolorosa"] = {
127333,
},
["Invocar ola de dolor"] = {
127334,
},
["Ráfaga de sha"] = {
127335,
127707,
128017,
128200,
131532,
131580,
131584,
},
["Vórtice de sha"] = {
127336,
146024,
146029,
146034,
146037,
149142,
149220,
149221,
},
["Impacto de sha"] = {
127337,
134829,
134831,
},
["Despertar vestigios de odio"] = {
127338,
},
["Sha de lanza"] = {
127339,
},
["Fijación enfurecida"] = {
127340,
},
["Anomalía catastrófica"] = {
127341,
132256,
},
["Charco de bilis"] = {
127343,
156351,
156352,
156355,
156356,
157537,
},
["Deflagrador de cadáveres"] = {
127344,
},
["Red de seguridad"] = {
127345,
127346,
127347,
127348,
174945,
203801,
203805,
203806,
246002,
246003,
246004,
246321,
255772,
256532,
320568,
321206,
329584,
334613,
343472,
},
["Nieblas venenosas"] = {
127349,
127350,
146996,
},
["Titiritero"] = {
127351,
127355,
127811,
127822,
142701,
},
["Defensa de falange"] = {
127352,
274834,
},
["Pergamino explosivo"] = {
127353,
127371,
127381,
},
["Piedra del zancudo acuático"] = {
127354,
},
["Buscar y destruir"] = {
127356,
127357,
127358,
127359,
127859,
127860,
127861,
},
["Poderío del desierto"] = {
127360,
},
["Zarcillos de energía enredadores"] = {
127362,
127364,
127366,
127367,
127369,
129724,
},
["Chaparrón de sanación"] = {
127363,
},
["Sabiduría del desierto"] = {
127365,
},
["Presteza del desierto"] = {
127368,
},
["Lluvia de sangre"] = {
127370,
174124,
294576,
294577,
294579,
294584,
294590,
311544,
311545,
311546,
311547,
454024,
454030,
454032,
},
["Suero inestable"] = {
127372,
127373,
127767,
170308,
170320,
170336,
},
["Salto de rampa"] = {
127374,
},
["Rey de la velocidad"] = {
127375,
127376,
},
["Cuadro por encargo"] = {
127378,
128924,
},
["Hijos de la tumba"] = {
127379,
127794,
127795,
131324,
},
["Lucidez silenciosa"] = {
127382,
},
["Pick Someone to Heal"] = {
127383,
},
["Pergamino potenciador"] = {
127384,
127392,
},
["Survival Ring Blades Area"] = {
127385,
},
["Survival Ring Blades Power Bar"] = {
127386,
},
["Survival Ring Blades Success Credit"] = {
127387,
},
["Survival Ring Thunder Area"] = {
127388,
},
["Survival Ring Thunder Power Bar"] = {
127389,
},
["Survival Ring Thunder Success Credit"] = {
127390,
},
["Disco de jade grabado"] = {
127391,
128925,
},
["Bouncer Ball"] = {
127394,
127696,
},
["Explosivo del Shadopan"] = {
127396,
},
["Bomba de racimo retrasada"] = {
127397,
127851,
},
["Romper jaula mántide"] = {
127400,
},
["Jaula mántide rota"] = {
127402,
},
["Lanza dorada"] = {
127404,
},
["Keg Runner Achievement"] = {
127406,
},
["Spill No Evil Achievement"] = {
127407,
},
["Don't Shake the Keg Achievement"] = {
127410,
},
["Logro de grupo de seis"] = {
127411,
},
["Llamada primigenia"] = {
127414,
},
["Atravesar puerta"] = {
127417,
127418,
127419,
127420,
127421,
},
["Aura de asalto frenético"] = {
127423,
},
["Arremetida vigorosa"] = {
127425,
},
["Trampa de flechas"] = {
127426,
127473,
127478,
},
["Patada en la espinilla"] = {
127434,
332394,
1217311,
},
["Sigiloso"] = {
127438,
128434,
288022,
371492,
405756,
1238098,
},
["Huellas de basilisco"] = {
127439,
127440,
},
["Huellas de zancudo acuático"] = {
127441,
127442,
},
["Huellas de zancudo pantanoso"] = {
127443,
127444,
},
["Huellas de grulla"] = {
127445,
127446,
},
["Huellas de puercoespín"] = {
127448,
127449,
},
["Huellas de quilen"] = {
127451,
127452,
},
["Huellas de cabra"] = {
127454,
127455,
},
["Huellas de tortuga dragón"] = {
127458,
127459,
},
["Huellas de tigre siberiano"] = {
127460,
127461,
},
["Fuerza de jade"] = {
127462,
},
["Destrucción helada"] = {
127463,
1263580,
1263585,
1263588,
1263590,
},
["Invocar a Martar"] = {
127464,
},
["Congelación total"] = {
127465,
378886,
391446,
397912,
458741,
1235682,
1255497,
1303635,
},
["Magia antigua"] = {
127466,
},
["Desatar odio"] = {
127474,
},
["Tinta encarnada"] = {
127475,
128926,
},
["Hojas giratorias del jefe"] = {
127476,
127477,
},
["Frente acorazado"] = {
127479,
131421,
},
["Monumento con inscripciones"] = {
127481,
128928,
},
["Torturar mente"] = {
127483,
},
["Sucumbir a las sombras"] = {
127484,
},
["Potenciación de las Sombras"] = {
127485,
127486,
170579,
},
["Lluvia de las Sombras"] = {
127487,
127488,
},
["Presencia de mando"] = {
127489,
127490,
127491,
},
["Eco de Zor'lok"] = {
127496,
127541,
127542,
127543,
127544,
130297,
130298,
136208,
},
["Placas de kyparita"] = {
127500,
},
["Quest - Kun-Lai Summit - Despawn Farmhands"] = {
127501,
132964,
},
["Transformación de hombre invisible"] = {
127503,
187027,
195056,
207185,
225199,
290274,
291066,
445839,
},
["Granada experimental de Korven"] = {
127506,
},
["Pelea de navajas hozen"] = {
127509,
127510,
},
["Transformación de ejército"] = {
127517,
},
["Barco plátano"] = {
127520,
127523,
},
["Spiked Ghoul Transform"] = {
127525,
},
["Super Zombie Transform"] = {
127526,
},
["Transformación de esqueleto"] = {
127527,
147157,
},
["Northrend Skeleton Transform"] = {
127528,
},
["Yak Passenger Seat B"] = {
127532,
},
["Transformación de bestia de carne"] = {
127533,
},
["Lightning Trap Barker (TEST)"] = {
127537,
},
["Yak Passenger Seat A"] = {
127539,
},
["Eco"] = {
127545,
208639,
211022,
213445,
219173,
219175,
219177,
219179,
235694,
364343,
364446,
384092,
},
["Munificencia"] = {
127549,
},
["Destino compartido"] = {
127557,
179907,
179908,
179909,
179910,
179914,
179924,
181085,
185053,
187859,
387467,
387471,
387477,
449704,
450591,
450593,
450630,
1226830,
1226842,
},
["¡Resbalado!"] = {
127558,
},
["Abstiplatanencia"] = {
127559,
},
["Golpes frenéticos"] = {
127560,
127561,
140148,
150380,
150382,
173897,
258398,
402775,
402776,
1222827,
1222828,
1311850,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["Resplandeciente"] = {
127569,
227422,
},
["Susurro de espíritus"] = {
127570,
177592,
},
["Karma"] = {
127572,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfección"] = {
127575,
},
["Brecha de humo"] = {
127576,
},
["Última palabra"] = {
127577,
144370,
199683,
199816,
215776,
263716,
319286,
},
["Grulla mascota"] = {
127579,
},
["Puercoespín mascota"] = {
127580,
},
["Zancudo acuático mascota"] = {
127581,
},
["Quilen mascota"] = {
127582,
},
["Cabra mascota"] = {
127583,
},
["Basilisco mascota"] = {
127584,
},
["Suicidio de sha"] = {
127585,
},
["Defender el frente"] = {
127586,
127587,
},
["Disturb Dreadspore Bulb"] = {
127588,
},
["Sha of Anger Skybox"] = {
127589,
127592,
},
["Dreadspore Bulb Open"] = {
127593,
},
["Cuerda derecha"] = {
127594,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Freeze Battle Helm"] = {
127602,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Crear bulbo Temespora"] = {
127606,
},
["Resguardo de Shao-Tien"] = {
127607,
},
["Icono de engranaje"] = {
127610,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["Alive Aura - Refresh (DNT)"] = {
127615,
},
["Dead Aura - Refresh (DNT)"] = {
127616,
},
["Dreadspore Bulb: Summon Sha"] = {
127617,
},
["Red Mogu Rune Statue Activation Marker"] = {
127624,
},
["Forcecast See Totems"] = {
127633,
},
["Esclavista de almas"] = {
127640,
},
["Base de ámbar destrozada"] = {
127641,
128831,
},
["Misil de fusión de alma"] = {
127642,
},
["Reversecast Soul Fuse Missile"] = {
127644,
},
["Dolencia de ámbar"] = {
127646,
},
["Timer Delay"] = {
127651,
127656,
},
["Aparición de sha"] = {
127653,
},
["Retraso de odio"] = {
127660,
127661,
},
["Mirada de asesino"] = {
127662,
},
["Humo rojo Wu Kao"] = {
127664,
},
["Humo evasivo Wu Kao"] = {
127669,
},
["Forcecast Timer Delay"] = {
127670,
127671,
},
["Cage Capture Blackout Aura"] = {
127675,
128310,
},
["Forcecast Blackout"] = {
127677,
},
["Create Statue Aggro Area Trigger"] = {
127686,
},
["Summon Sha Precast Camera Shake"] = {
127689,
},
["Create Twirling Blade Area Trigger"] = {
127695,
},
["Tanking Proc Trinket"] = {
127697,
},
["Odio retrasado"] = {
127698,
},
["Frost Visual"] = {
127700,
215533,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["Salpicadura de veneno"] = {
127714,
178123,
178125,
1225921,
1225955,
1226031,
1226120,
1226139,
1247395,
1247396,
1271339,
1288115,
1300351,
},
["Sandía bomba"] = {
127721,
128519,
128520,
},
["Cubierto de sandía"] = {
127723,
},
["Cosmetic Lightning Spell"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["Esfera maldita"] = {
127737,
127741,
},
["Inoculación de la matriarca"] = {
127742,
},
["Cosmetic Breakdown Spell"] = {
127743,
},
["Invocar escórpido"] = {
127745,
127747,
127748,
127749,
127750,
127751,
127752,
127753,
},
["Invocar escórpidos de matriarca"] = {
127746,
},
["Embelesar criatura de los bosques"] = {
127757,
},
["Consola rota"] = {
127760,
},
["Sentencia (sword glyph version)"] = {
127761,
},
["Achievement Spell"] = {
127762,
},
["Atrapado por la red"] = {
127763,
139496,
191989,
200738,
262122,
297857,
303603,
319262,
328314,
433809,
434003,
435420,
438349,
445742,
445744,
445765,
445766,
1252477,
},
["Infinite Energy Spawn"] = {
127764,
},
["Infinite Energy Summon"] = {
127765,
},
["Subidón de Kafa Grano Sabio"] = {
127770,
},
["Aclimatación"] = {
127773,
373926,
},
["Mist Visual"] = {
127774,
},
["Character Procedural Effect Bug"] = {
127775,
},
["Force Cast Target to General Trigger on Summoned Wu-Peng"] = {
127779,
},
["Spawn Flash 3 Periodic"] = {
127781,
},
["Sanación del Festival de la Cerveza Lunar"] = {
127782,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Tarta grúmel"] = {
127784,
127843,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["Brebaje de verano de Aguardiente"] = {
127787,
127788,
127791,
127844,
128444,
},
["Barril de verano de Aguardiente"] = {
127789,
},
["Infinite Energy Transform"] = {
127790,
},
["Naba pintada de naranja"] = {
127792,
127821,
},
["Barril de reserva de Cerveza Colérica"] = {
127793,
},
["Salto de hierro"] = {
127798,
180885,
180888,
180889,
},
["Jeremy's Animkit Bug"] = {
127799,
},
["Naba de boxeo"] = {
127800,
},
["Compost"] = {
127801,
},
["Pistola pintanabas"] = {
127803,
},
["Forma de jade"] = {
127804,
},
["Elegon Spawn Cosmetic"] = {
127808,
},
["Prole de dragón tronador"] = {
127813,
},
["Grillo cantarín"] = {
127815,
},
["Cría de grulla de jade"] = {
127816,
},
["Summon Roll Club Vehicle, Great Wall"] = {
127817,
},
["Naba pintada"] = {
127819,
127820,
128521,
128522,
},
["Resolución de mochilero"] = {
127825,
},
["Equipar marmota repudiable"] = {
127826,
},
["Marmota repudiable"] = {
127829,
},
["Puntapié a marmota"] = {
127831,
127832,
127849,
131259,
133300,
},
["Taxidermia"] = {
127833,
},
["Gancho sónico"] = {
127840,
127867,
127869,
},
["Revive Pets - Pet Heal Visual"] = {
127841,
},
["Psicomántide: Invocar a Lann"] = {
127845,
},
["Beneficio del desierto"] = {
127846,
},
["Ligereza de Aguardiente"] = {
127848,
},
["Aura del taumaturgo"] = {
127850,
},
["Sombrero de fiesta hozen 2"] = {
127852,
},
["Sombrero de fiesta hozen 3"] = {
127853,
},
["Sombrero de fiesta hozen 4"] = {
127854,
},
["Barril explosivo"] = {
127858,
128274,
142262,
146981,
149330,
149338,
156283,
246893,
1232846,
},
["Barril pateable"] = {
127863,
127864,
},
["Flying Kick Dummy"] = {
127866,
},
["Barril volátil"] = {
127868,
187308,
187309,
288240,
463218,
463220,
463223,
1232751,
},
["Escupidera de Shushen"] = {
127871,
127874,
},
["Tiempo prestado (DND)"] = {
127873,
},
["Sensación revuelta"] = {
127881,
},
["Delicia retorcida"] = {
127882,
},
["Marmota con clase"] = {
127888,
},
["1001 Agujas"] = {
127889,
},
["Preserved in Amber: Tik Dies"] = {
127892,
},
["Preserved in Amber: Phase Transition"] = {
127893,
},
["Aura sónica"] = {
127898,
},
["Preserved in Amber: Kil'ruk Waken 01"] = {
127899,
},
["Mirada abrasadora del miko"] = {
127902,
127978,
127979,
127980,
127981,
127982,
127983,
127984,
127985,
127986,
127988,
127989,
127990,
127991,
127993,
128018,
128024,
128054,
},
["Mirada enfocada"] = {
127903,
127912,
127916,
127921,
127994,
127995,
127996,
127997,
127998,
127999,
128000,
128001,
128002,
128004,
128005,
128007,
128008,
128009,
139340,
139344,
139345,
139347,
139532,
198006,
204996,
321384,
336068,
},
["Estado de ámbar destrozado"] = {
127904,
},
["Mordisco monstruoso"] = {
127905,
},
["Preserved in Amber: Objective Effect"] = {
127906,
},
["Fosforescencia"] = {
127907,
127913,
},
["Voz de la Emperatriz"] = {
127908,
},
["Hoja aplastante"] = {
127909,
},
["Kil'ruk Visual State"] = {
127911,
},
["Explosión de alimaña: hueso"] = {
127917,
},
["Buscando a padre: Invocar a Ku-Yao"] = {
127918,
},
["Explosión de alimaña: carne"] = {
127919,
},
["Explosión de alimaña: carne sangrienta"] = {
127920,
},
["Onda de conmoción"] = {
127922,
},
["Arrancar la piel"] = {
127934,
},
["Golpe de cola"] = {
127935,
405971,
},
["Hunter Fireworks Red Streak (DND)"] = {
127936,
},
["Hunter Fireworks Roman Candle (DND)"] = {
127937,
},
["Torrente huracanado"] = {
127948,
127950,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["Polvo cegador"] = {
127952,
256165,
291490,
353202,
1253884,
1253888,
},
["Corrupción de Jiao"] = {
127954,
},
["Gekkan Challenge Mode Credit"] = {
127958,
},
["Volver al Baluarte del Sol Poniente"] = {
127960,
},
["Hunter Fireworks Blue Dots (DND)"] = {
127961,
},
["Summon Guide Cast"] = {
127964,
},
["Summon Guide Force Cast"] = {
127965,
},
["Aprendizaje inicial"] = {
127966,
},
["Invocar a Ku-Yao"] = {
127969,
},
["Estado de criocámara mántide"] = {
127970,
},
["Roll Course Start Blackout Aura"] = {
127971,
},
["Mordedura sangrante"] = {
127987,
128013,
},
["Frenesí de sangre"] = {
127992,
128006,
167057,
167058,
},
["Teletransporte a personaje de misión"] = {
128003,
},
["¡Tengo uno!"] = {
128010,
},
["Salto con gas"] = {
128019,
},
["Roll Course End Blackout Aura"] = {
128020,
},
["Tajo aterrador"] = {
128022,
},
["Subsistencia simbiótica"] = {
128023,
},
["Zarpa aterradora"] = {
128026,
},
["Aguas contaminadas"] = {
128027,
128028,
455219,
455220,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["Golpe imperial"] = {
128031,
},
["Flema de resina"] = {
128032,
},
["Renombrar diablillo vil"] = {
128036,
},
["Alliance Hub Swap Cancel"] = {
128037,
},
["Renombrar señor del vacío"] = {
128038,
},
["Renombrar shivarra"] = {
128039,
},
["Alliance Hub Swap Complete"] = {
128040,
},
["Renombrar observador"] = {
128041,
},
["Renombrar guardia de cólera"] = {
128042,
},
["Ataques rápidos"] = {
128046,
128047,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["Niebla negra"] = {
128049,
},
["Púa dolorosa"] = {
128052,
},
["Mirada perforadora"] = {
128056,
183135,
297003,
297053,
297057,
300768,
300784,
300785,
336497,
},
["Apedreado"] = {
128057,
193385,
},
["Forcecast Mouthwatering Brew"] = {
128060,
},
["Barro y lodo"] = {
128061,
128063,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["Tósigo punzante"] = {
128064,
257892,
257893,
275836,
},
["¡Charco de alquitrán!"] = {
128065,
},
["Rompesuelos"] = {
128067,
172774,
389113,
389117,
389133,
},
["Preserved in Amber: Kil'ruk Waken 02"] = {
128068,
},
["The Klaxxi Council: Kil'ruk Taxi Ride Aura"] = {
128069,
},
["Bilis aterradora"] = {
128075,
128076,
},
["Telas aterradoras"] = {
128079,
},
["Bomba de proximidad de alquimia"] = {
128086,
},
["Mordisqueo perforador"] = {
128087,
},
["Inmune a área de efecto"] = {
128095,
},
["Gas residual"] = {
128101,
128102,
154612,
154613,
154615,
297244,
297252,
},
["Toxina venenosa"] = {
128103,
},
["Enterrarse"] = {
128104,
1227759,
1229316,
1229318,
1229319,
1229320,
1229321,
1251138,
1251795,
1298777,
},
["Berrido del cielo"] = {
128105,
},
["Levantar tierra"] = {
128107,
128116,
128117,
128121,
128125,
},
["Látigo residual"] = {
128108,
},
["Flagelo craneal"] = {
128114,
},
["Carga mushan"] = {
128118,
128119,
},
["Sintonización sónica"] = {
128120,
},
["Alteraciones quirúrgicas"] = {
128122,
129023,
129027,
},
["Objetivo de levantar tierra"] = {
128126,
128127,
},
["Ciénaga"] = {
128128,
128129,
},
["Susurros sónicos"] = {
128133,
},
["Kaz'tik Exit Trigger"] = {
128138,
},
["Kaz'tik Exit Force Cast"] = {
128139,
},
["Clear Gate Tracking Quest"] = {
128140,
},
["Lightning Pool Primer Aura"] = {
128147,
},
["Campo de Sombras"] = {
128148,
128149,
128154,
},
["Caparazón de Gokk'lok"] = {
128150,
128151,
128152,
},
["Estado de concejal Klaxxi"] = {
128155,
},
["Visión mental Klaxxi"] = {
128160,
},
["Trigger Shou Gossip"] = {
128161,
},
["Activar cristal resonador Zan'thik"] = {
128162,
},
["Llevar cubo"] = {
128164,
},
["Árbol honorífico"] = {
128165,
},
["Semilla de desesperación"] = {
128166,
},
["Trampa de kunchong"] = {
128167,
128172,
},
["Vacío de desesperación"] = {
128170,
},
["Aura de Sha de odio"] = {
128175,
},
["Cubo de comida para perros carnosa"] = {
128176,
128179,
},
["Gema espiritual de Shan'ze"] = {
128178,
},
["Tótem de armonía"] = {
128180,
},
["Quest - Knockdown"] = {
128183,
},
["Promesas de oro: Iniciar"] = {
128186,
},
["Objetivo de círculo"] = {
128187,
},
["Nibbler Cosmetic"] = {
128188,
},
["Invocar dardo"] = {
128189,
},
["Nurong's Gun Player Visual Aura"] = {
128190,
},
["Explosión de pistola de Nurong"] = {
128191,
},
["¿Cómo he llegado aquí?"] = {
128197,
},
["Brewery Re-Entry Jumpcharge"] = {
128198,
},
["Invocar Sha pequeño"] = {
128204,
134679,
},
["Nephew Bentnail Dialog 1"] = {
128208,
},
["Force Cast 1"] = {
128209,
},
["Carga triunfante"] = {
128211,
139803,
},
["Sha'queado"] = {
128212,
},
["Trigger Instruction"] = {
128214,
},
["Dodge Test"] = {
128215,
},
["See Invis: Sha of Hatred Completion"] = {
128221,
},
["Sha of Hatred Invis/Phase"] = {
128223,
},
["Staying Connected Clean-Up"] = {
128226,
},
["Fuegos artificiales de Corazón del Dragón"] = {
128227,
128262,
146641,
},
["Fuegos artificiales de gran celebración"] = {
128228,
128261,
146642,
},
["Fuegos artificiales celestiales"] = {
128229,
128260,
146640,
1246888,
},
["Quest - Dread Wastes - Dreadspore Bulb Script Effect"] = {
128230,
},
["Unstable Energy Idle Cosmetic"] = {
128234,
128235,
},
["[DNT] Periodically Drop Bombs"] = {
128241,
},
["Cosmetic Wheat Brew Spawn"] = {
128242,
},
["Cosmetic Medium Brew Spawn"] = {
128243,
},
["Cosmetic Dark Brew Spawn"] = {
128244,
},
["Brew Finale Wheat Main"] = {
128253,
},
["Brew Finale Wheat Effect"] = {
128254,
},
["Brew Finale Medium Main"] = {
128255,
},
["Brew Finale Medium Effect"] = {
128256,
},
["Brew Finale Dark Main"] = {
128257,
},
["Brew Finale Dark Effect"] = {
128258,
},
["Cosmetic - Channel Omni, Orange"] = {
128263,
},
["Cosmetic - Channel Omni, Blue"] = {
128264,
},
["Cosmetic - Channel Omni, Red"] = {
128265,
},
["Sik'vess Door Opening Aura"] = {
128266,
},
["Dance Party Animkit"] = {
128271,
},
["Ataque del tigre"] = {
128272,
128273,
},
["Cremar"] = {
128275,
201079,
257200,
268811,
351649,
470203,
470356,
},
["Mutar"] = {
128276,
128284,
134322,
143336,
143337,
173339,
174008,
174009,
187153,
290742,
310092,
310118,
310119,
310120,
},
["Golpe de cachorro"] = {
128277,
},
["[DNT] Explosion"] = {
128280,
411297,
413199,
413439,
414291,
428774,
439521,
},
["Estímulo aterrador"] = {
128282,
128803,
},
["Consumir duende"] = {
128283,
},
["Efecto de patinaje sobre hielo"] = {
128285,
128976,
},
["Cadena de acero vivo"] = {
128286,
131929,
},
["Pavor en el desierto"] = {
128287,
204729,
204731,
},
["Achievement Stone Guard Kill"] = {
128288,
},
["Picnic pandaren"] = {
128289,
128321,
},
["Hozenita"] = {
128290,
},
["Carga ansiosa"] = {
128291,
},
["Aguas de vida"] = {
128292,
},
["Mántide potenciado por el sha"] = {
128293,
},
["Cerveza fermentada tres veces"] = {
128295,
},
["Nidada"] = {
128296,
},
["Terror paralizador"] = {
128297,
},
["Cerveza de Jin Barril Caliente"] = {
128298,
128301,
128320,
},
["Poder del terror"] = {
128299,
},
["Golpes espantosos"] = {
128300,
},
["Ansiedad por el tamaño"] = {
128302,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["Bebedizo burbujeante"] = {
128307,
},
["Agua con gas"] = {
128308,
128312,
},
["Firework Cosmetic 2"] = {
128313,
267318,
},
["Firework Cosmetic 3"] = {
128314,
267322,
},
["Firework Cosmetic 4"] = {
128315,
},
["Firework Cosmetic 5"] = {
128316,
},
["Firework Cosmetic 6"] = {
128317,
},
["Firework Cosmetic 7"] = {
128318,
},
["Firework Cosmetic 8"] = {
128319,
},
["Feeder 0 Gathered Aura"] = {
128323,
},
["Lanzar licor Panza Férrea"] = {
128327,
},
["Máscara de Ken-Ken"] = {
128328,
},
["Invocar lanza de pescar colmillarr"] = {
128329,
},
["R. P. Walker Interact Credit"] = {
128330,
},
["Feeder 1 Gathered Aura"] = {
128331,
},
["Feeder 2 Gathered Aura"] = {
128332,
},
["Feeder 3 Gathered Aura"] = {
128333,
},
["Feeder 4 Gathered Aura"] = {
128334,
},
["Feeder 5 Gathered Aura"] = {
128335,
},
["Taza de kafa"] = {
128337,
},
["Alcanzar el vacío"] = {
128339,
128340,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Energía del vacío"] = {
128343,
186072,
},
["Yuan Alchemy Explosion"] = {
128345,
},
["Lanza colmillarr afilada"] = {
128357,
},
["Grito de guerra"] = {
128360,
201597,
257383,
265081,
276699,
276873,
277203,
314217,
410496,
412479,
1299744,
},
["[DNT] Summon Mini Storm"] = {
128362,
},
["Lobo disecado"] = {
128363,
},
["Zorro disecado"] = {
128364,
},
["Bomba de Ban"] = {
128365,
},
["Diario de pesca de Nat"] = {
128366,
},
["Galletas de Chao"] = {
128367,
},
["Kor'thik Havoc Anims"] = {
128369,
},
["In Her Clutch: Trigger Vor 01"] = {
128370,
},
["In Her Clutch: Trigger Vor 02"] = {
128372,
},
["In Her Clutch: Trigger Vor 03"] = {
128373,
},
["Pagoda Blackout Aura"] = {
128374,
},
["In Her Clutch: Completion Event"] = {
128375,
},
["Campo sónico"] = {
128381,
128384,
128385,
129097,
151431,
151432,
151465,
152748,
},
["Cosmetic - Shadow Summon"] = {
128382,
},
["Veneno mántide"] = {
128386,
128387,
},
["Vegetrón 4000"] = {
128389,
128390,
128507,
},
["Día al sol"] = {
128393,
128394,
128396,
},
["Cólera de la Emperatriz"] = {
128395,
},
["Theramore Scene Complete"] = {
128397,
},
["Resguardo de ámbar"] = {
128398,
},
["Púa envenenada"] = {
128407,
277248,
},
["Defensa del contendiente"] = {
128410,
128411,
},
["Avance de auxiliar"] = {
128412,
},
["Descarga hozen"] = {
128413,
},
["Despliegue de furia"] = {
128414,
128416,
},
["Géiser de Sombras"] = {
128417,
128421,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Reveses"] = {
128424,
},
["Cuerno"] = {
128429,
326236,
326237,
350658,
},
["In Tents Channeling: Jilvici Fire Channel"] = {
128430,
},
["Sequedad"] = {
128437,
},
["Quest - Hammer in Hand - Cosmetic"] = {
128439,
},
["Golpes perforadores"] = {
128440,
},
["Monzón en miniatura"] = {
128441,
},
["Reliquia de Xuen"] = {
128445,
128989,
},
["Theramore Explosion Scene"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["Flogisto"] = {
128448,
},
["Perro guardián de Gurthan"] = {
128449,
},
["Gurthan's Watch Ping"] = {
128452,
},
["Bofetada de castor"] = {
128459,
},
["Subidón de azúcar"] = {
128465,
234243,
306449,
306453,
306795,
306797,
},
["Escupir pepitas"] = {
128466,
128484,
},
["Escupir pepita"] = {
128467,
},
["Estocada doble"] = {
128510,
},
["Hueso espinoso"] = {
128511,
329365,
},
["Muro de fuego"] = {
128517,
128518,
128540,
128541,
128542,
128543,
132661,
132662,
132663,
132664,
132665,
132666,
463487,
463488,
463489,
463490,
463492,
},
["Hilera de Alevón"] = {
128524,
128525,
},
["Vientos del norte"] = {
128527,
128528,
128532,
131742,
222931,
222935,
222936,
1230284,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Flamelager Keg Despawn"] = {
128530,
},
["Calcetines absorbentes"] = {
128534,
},
["Carga de salto con calcetines"] = {
128535,
128536,
},
["Cosmetic - Drink Undead Plague Brew"] = {
128537,
},
["Jade Raccoon Despawn Self"] = {
128539,
},
["Achievement Credit"] = {
128545,
171631,
176251,
176331,
186386,
208120,
219241,
220169,
220171,
296413,
298285,
328803,
392319,
392729,
1313428,
1313432,
},
["Invocar a Kor'ik y a jugadores"] = {
128546,
},
["Garalon Cosmetic Intro Done"] = {
128547,
},
["Instakill Panda Defender 1"] = {
128548,
},
["Garalon Cosmetic Intro Done 2"] = {
128549,
},
["Tiro contundente"] = {
128550,
},
["Invocar adjunto"] = {
128552,
},
["Ambush Event Trigger"] = {
128553,
},
["Manipulación mántide"] = {
128554,
},
["Machaque masivo"] = {
128555,
183001,
346813,
472896,
},
["Extending Our Coverage - Abandon"] = {
128556,
},
["Summon Wingblade 1"] = {
128557,
},
["Summon Wingblade 2"] = {
128558,
},
["Activar hojas aladas de Shek'zeer"] = {
128559,
},
["Ambush Clean-Up Despawn"] = {
128561,
},
["Cosmetic - Loot Sparkles (5.00)"] = {
128571,
},
["Gurthan's Watch Aggro"] = {
128572,
},
["Poste de tres metros"] = {
128575,
},
["Fight Aura"] = {
128577,
},
["Remove Fight Aura Stack"] = {
128578,
},
["Semilla del miedo"] = {
128579,
},
["¡Zarpazo del tigre!"] = {
128580,
},
["Trigger Kor'ik Despawn"] = {
128581,
},
["Invocar monje del Templo del Tigre"] = {
128585,
},
["Aysa Congrats Trigger Aura"] = {
128588,
},
["Aysa Congrats Timer"] = {
128589,
},
["Equipar el poste de tres metros"] = {
128590,
},
["Llamar a contendiente"] = {
128592,
},
["Gurthan's Watch Emote"] = {
128593,
},
["Acondicionamiento de combate"] = {
128595,
},
["Weak Points Cosmetic"] = {
128596,
128599,
128600,
128601,
},
["Aysa Cave of Scrolls Comp Timer Aura"] = {
128598,
},
["Salto de mur"] = {
128602,
128604,
128605,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Cancel Unit Frame"] = {
128618,
},
["The Savior of Stoneplow: Head Break"] = {
128619,
},
["Reacción violenta"] = {
128620,
246724,
260231,
403694,
403845,
450664,
},
["Rugido de mur"] = {
128621,
},
["Cosecha de ámbar"] = {
128623,
},
["Runa del sol"] = {
128624,
},
["Runa de la Tierra"] = {
128625,
},
["The Savior of Stoneplow: Eat Player"] = {
128626,
},
["The Savior of Stoneplow: Eye Injury State"] = {
128627,
},
["The Savior of Stoneplow: Head Break State"] = {
128628,
},
["Fuga bajo tierra"] = {
128629,
128633,
},
["Invocar cría de plaga"] = {
128636,
128637,
},
["Sealed Plate Transform"] = {
128638,
},
["Tiene la naba"] = {
128639,
},
["Tributo del sol"] = {
128642,
},
["Tributo de la tierra"] = {
128645,
},
["Defending Cart Aura"] = {
128646,
},
["Cría corrupta"] = {
128647,
},
["Summon Mantid Swarm: Linear"] = {
128649,
},
["Tres en uno completado"] = {
128650,
},
["Taxi a La Mugre Salobre"] = {
128655,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["Taxi a Lago de los Astros"] = {
128671,
},
["Haz de sha"] = {
128676,
},
["[DNT] Mantid Spear"] = {
128677,
},
["Weapon Equip Timed Instruction Aura"] = {
128680,
},
["Suministros despojados"] = {
128699,
438517,
},
["Invocar enjambre mántide: pequeño"] = {
128707,
},
["Abandonar La mente envenenada"] = {
128710,
},
["Abandonar Cielos oscuros"] = {
128711,
},
["Desaparición de ámbar"] = {
128713,
},
["Vórtice ráfaga"] = {
128716,
128717,
393809,
393812,
393819,
393823,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Captor Nuke"] = {
128724,
},
["Marmota solitaria"] = {
128725,
128727,
},
["Lanzar panda desde torre"] = {
128726,
128728,
},
["Quest - Kun-Lai Summit - Summon Doshu"] = {
128729,
},
["Quest - Kun-Lai Summit - Summon Li Hai"] = {
128730,
},
["Quest - Kun-Lai Summit - Summon Elder Chi"] = {
128731,
},
["Quest - Kun-Lai Summit - Summon Shu"] = {
128732,
},
["Quest - Kun-Lai Summit - Summon Elder Hou"] = {
128733,
},
["Quest - Kun-Lai Summit - Summon Koa"] = {
128734,
},
["Quest - Kun-Lai Summit - Summon Liu Ze"] = {
128735,
},
["Quest - Kun-Lai Summit - Summon Lorewalker Cho"] = {
128736,
},
["Hisek Quest Giver Record - ON"] = {
128737,
},
["Balance Pole Landing Impact"] = {
128738,
},
["Stand Ready"] = {
128741,
},
["Reemplazar el incienso de loto de fuego"] = {
128743,
},
["Commander Stand Ready"] = {
128744,
},
["Impacto periódico de Cólera de la Emperatriz"] = {
128745,
},
["Sha of Doubt Scene"] = {
128746,
},
["¡Píntalo de rojo!"] = {
128751,
128753,
},
["The Klaxxi Council: Completion Event"] = {
128752,
},
["The Klaxxi Council: Trigger Set 02"] = {
128754,
},
["The Klaxxi Council: Trigger Set 03"] = {
128755,
},
["The Klaxxi Council: Trigger Kil'ruk 02"] = {
128756,
},
["The Klaxxi Council: Trigger Kil'ruk 03"] = {
128757,
},
["The Klaxxi Council: Trigger Vor 01"] = {
128758,
},
["The Klaxxi Council: Trigger Vor 02"] = {
128759,
},
["The Klaxxi Council: Trigger Vor 03"] = {
128760,
},
["Generic Ping"] = {
128761,
209849,
},
["Stoneplow Finale Scene"] = {
128763,
},
["Stoneplow Finale Scene: Leave Cinematic"] = {
128764,
},
["In Her Clutch: Malik Visual State"] = {
128765,
},
["In Her Clutch: Summon Malik"] = {
128767,
},
["Dar dije de manipulador"] = {
128769,
128770,
},
["In Her Clutch: Despawn Malik"] = {
128771,
},
["In Her Clutch: Abandon Cleanup"] = {
128772,
},
["Gente del Templo del Tigre"] = {
128773,
},
["Status Checker"] = {
128775,
128776,
},
["Spawn Generator A (1)"] = {
128777,
},
["Engendro de ira"] = {
128778,
},
["Canal de sha"] = {
128779,
},
["Teletransporte a fogata"] = {
128780,
},
["Spawn Generator A (0)"] = {
128781,
},
["Sha Imapct  State"] = {
128782,
},
["Vuélcala"] = {
128783,
128855,
128857,
128876,
128877,
128878,
128879,
129338,
129339,
},
["In Her Clutch: AICast Waken Malik"] = {
128786,
},
["Intro Visual"] = {
128788,
},
["Mogu Caster Thrown Anim Replacement Set"] = {
128789,
},
["Invocar a Zeppy"] = {
128791,
},
["Out of Bounds -> Valley of the Four Winds (Horde)"] = {
128792,
},
["Zorrocóptero"] = {
128793,
},
["Out of Bounds -> Valley of the Four Winds (Alliance)"] = {
128794,
},
["Invocar zorrocóptero"] = {
128797,
},
["Trigger Aysa Wind Chamber Rear, Summon"] = {
128801,
},
["Sube hasta el nivel 86"] = {
128802,
},
["In Her Clutch: Dread Quickening Visual"] = {
128804,
},
["Rat Selection Aura"] = {
128805,
},
["Mogu Patrol Cosmetic"] = {
128807,
},
["Forcecast Summon Master Shang Xi, Dragon Fight Completion"] = {
128808,
},
["Orgullo herido"] = {
128809,
144358,
},
["The Most Interesting Questgiver In The World"] = {
128811,
},
["Sha Rift Beam"] = {
128812,
},
["AICast Summon Hot Air Balloon"] = {
128815,
},
["Portando ámbar aterrador"] = {
128817,
},
["Esferas de sanación"] = {
128822,
128825,
128826,
128828,
1243418,
},
["Teletransporte al Templo del Dragón de Jade"] = {
128832,
128833,
},
["Strafing Run Visual 2"] = {
128840,
},
["Strafing Run Visual Periodic 1"] = {
128841,
},
["Colisión"] = {
128843,
128844,
128845,
128846,
133254,
133255,
143027,
143028,
143030,
226689,
226695,
234501,
247996,
247997,
257279,
261527,
272028,
293544,
293545,
293720,
298587,
298588,
324312,
324382,
324383,
324384,
324385,
328975,
330909,
355919,
361143,
463316,
472834,
1228292,
1247198,
1291226,
1293117,
},
["Guardia"] = {
128849,
171452,
173343,
263060,
263063,
272880,
385212,
1249564,
1298064,
1304368,
1313549,
1319915,
1319916,
1328705,
},
["Forcecast Summon Walking Stick, Blossoming"] = {
128850,
},
["Transformación de espíritu del maestro Shang"] = {
128851,
},
["Invocar adorno de mesa"] = {
128856,
},
["Babosa enfermiza de Qi'tar"] = {
128858,
},
["Pool of Life Progress Bar"] = {
128864,
},
["Llamada de la muerte"] = {
128865,
128869,
188375,
188398,
},
["Corrupción de sha de Qi'tar"] = {
128866,
},
["Prender el bidón"] = {
128873,
},
["A Cry From Darkness: Trigger Qi'tar"] = {
128875,
},
["Velocidad del Guardaenjambres"] = {
128882,
128887,
},
["Despertar ancestral"] = {
128884,
128891,
128900,
128901,
211943,
315195,
315202,
382309,
382311,
},
["Quilen Freeze Sit Anim Kit"] = {
128886,
136704,
},
["Trigger Kovok Summon Visual"] = {
128892,
},
["Confundiendo"] = {
128893,
},
["Sha derrotado"] = {
128894,
},
["Kovok Summon Visual - Force Cast"] = {
128895,
},
["Furia del Cruento"] = {
128896,
128897,
},
["Aura Multi-Canceller"] = {
128898,
},
["Asar cordero"] = {
128899,
},
["Contador de cordero"] = {
128902,
},
["Corrupto por el sha"] = {
128906,
144941,
144942,
},
["Apertura de cámara antigua"] = {
128908,
},
["Sha Hands Cosmetic"] = {
128909,
},
["Mántide enjambrenato potenciado por el sha"] = {
128915,
},
["Invocar a Leng el Inquieto"] = {
128920,
},
["Pool of Life Credit"] = {
128921,
},
["Retrato de la señora Goya"] = {
128922,
128927,
},
["Activar guardias de urna quilen"] = {
128923,
},
["Lightning Trap (Create Area Trigger)"] = {
128929,
},
["Carga de brebaje piel de hierro"] = {
128939,
},
["Tintura de sangre de tigre"] = {
128940,
},
["Maestro Cervecero Bo confundido"] = {
128941,
},
["Inspiración ciclónica"] = {
128943,
131526,
},
["Test Area Fill Spell (For Terrie)"] = {
128945,
},
["Invocar a Egbert"] = {
128946,
},
["Luces celestiales"] = {
128948,
165320,
},
["Portallama"] = {
128949,
419127,
},
["East Temple Arrival Scene"] = {
128950,
},
["Tajo de torturador"] = {
128954,
},
["Bloody Explosion Base"] = {
128956,
},
["En un rastro de humo"] = {
128959,
},
["Runa de sufrimiento"] = {
128962,
128964,
},
["Pisotón de sacudida"] = {
128963,
128965,
128966,
136901,
},
["Blandón iluminado"] = {
128968,
},
["Tigre del Shadopan"] = {
128971,
},
["[DNT] Green Mist"] = {
128974,
},
["Boss Whisper to Tap List"] = {
128975,
},
["East Temple Arrival: Teleport Delay"] = {
128977,
},
["Espíritu de sha"] = {
128980,
},
["[DNT] Fireflies"] = {
128981,
},
["Enjambre de Klaxxi'vess"] = {
128983,
},
["Bendición de los Celestiales"] = {
128984,
128985,
128986,
128987,
},
["Protección de los Celestiales"] = {
128988,
},
["Reliquia de Yu'lon"] = {
128990,
},
["Reliquia de Chi-Ji"] = {
128991,
},
["Mantid Explosion: Head"] = {
128992,
},
["Mantid Explosion: Leg"] = {
128993,
},
["Mantid Explosion: Pincer"] = {
128994,
},
["Explosión mántide"] = {
128995,
},
["Reave: Cosmetic Attacks"] = {
129004,
},
["Ángel de la muerte: marca de latido"] = {
129006,
},
["Aguijón Zijin"] = {
129007,
},
["Fuego de torre sónica"] = {
129008,
},
["Fantasma saltarín"] = {
129010,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Sombrero de mur"] = {
129015,
},
["Salto de victoria"] = {
129017,
},
["Jade Serpent Scene"] = {
129021,
},
["Repeler"] = {
129022,
133751,
137748,
149203,
149204,
149213,
226141,
239315,
260681,
260686,
260687,
261481,
278969,
279651,
286366,
298584,
298585,
306356,
314804,
319031,
334022,
348335,
351193,
360157,
361479,
371298,
371347,
376615,
382813,
384828,
384904,
386547,
387579,
387580,
387648,
393341,
396876,
397245,
397246,
397247,
398110,
412066,
421815,
427093,
429797,
433510,
435265,
435286,
435291,
435292,
435294,
435296,
435297,
435298,
439920,
463778,
1213773,
1213818,
1216092,
1217627,
1226804,
1252434,
1255377,
1256558,
1257615,
1260080,
1264165,
1266558,
1277453,
1287667,
1293601,
1319824,
},
["Runa de golpe ancestral"] = {
129024,
129031,
129942,
},
["Ira incontrolada"] = {
129025,
},
["Tiene la sandía"] = {
129026,
},
["Torbellino de tensión"] = {
129030,
167062,
},
["Torbellino de arañazos"] = {
129034,
129036,
},
["Mogu Rune Prison"] = {
129039,
},
["Invocar barril sabroso"] = {
129047,
},
["Brebaje sabroso"] = {
129048,
},
["Rescatar a dragón"] = {
129049,
},
["Free Webbed Creature ON QUEST"] = {
129063,
},
["Free Webbed Creature NOT ON QUEST"] = {
129065,
},
["Cosmetic Sha Bolt"] = {
129067,
},
["Sha Cosmetic Casting"] = {
129072,
},
["Muerte por shuriken"] = {
129074,
},
["Taladro Arcano"] = {
129079,
},
["Picotazo"] = {
129081,
129083,
},
["El Escudo del Emperador"] = {
129085,
},
["Canal de ámbar"] = {
129086,
},
["Elige a un compañero del Shadopan"] = {
129087,
},
["Medir nivel de sha"] = {
129089,
},
["Taoshi Boss Summon Backup"] = {
129093,
},
["Patas de langosta"] = {
129099,
},
["Misil de cristal sha"] = {
129102,
},
["Salto de langosta"] = {
129107,
129108,
},
["Machacar cráneo"] = {
129111,
},
["[DNT] Blackout Kick Selector"] = {
129114,
},
["Comer oveja"] = {
129117,
},
["Oveja en caída libre"] = {
129118,
129123,
},
["Vertex Color Dark Red"] = {
129128,
},
["Sheep Splat"] = {
129129,
},
["Trigger Lao-Chin Holdout Starting Line"] = {
129133,
},
["Abanico de plumas"] = {
129135,
129137,
},
["Trigger Lao-Chin Holdout Finished Line Timer"] = {
129136,
},
["Sha Visual"] = {
129142,
},
["¡Graznido!"] = {
129145,
129146,
},
["Aura de daño colateral"] = {
129151,
},
["Collateral Damage Credit"] = {
129152,
},
["Flying Boss Health Check"] = {
129158,
},
["Protección Guardia Negra"] = {
129159,
},
["Bendición de Plumablanca"] = {
129163,
},
["Laguna oscura"] = {
129165,
129167,
},
["Globo de sha"] = {
129178,
129183,
129187,
129189,
129190,
132214,
132220,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["Fusión mental Klaxxi"] = {
129204,
129226,
129231,
130281,
},
["Arcángel oscuro"] = {
129208,
197871,
197874,
1218211,
},
["Klaxxi Mind Meld Sonic Missile"] = {
129217,
},
["Klaxxi Mind Meld Sonic Missile 02"] = {
129228,
},
["Klaxxi Mind Meld Sonic Missile 03"] = {
129230,
},
["Klaxxi Mind Meld Periodic 03"] = {
129233,
},
["Sweet as Honey: Force Reaction"] = {
129237,
},
["Klaxxi Mind Meld Periodic"] = {
129238,
},
["Klaxxi Mind Meld Preiodic"] = {
129239,
},
["Scorched Earth Random Forcecast"] = {
129245,
},
["Scorched Earth Periodic Aura"] = {
129246,
129248,
},
["Scorched Earth Exclusion Aura"] = {
129247,
},
["Barril de cerveza volátil"] = {
129255,
129256,
},
["Hojas empapadas de veneno"] = {
129258,
},
["Cosmetic - Amber Bug Zap"] = {
129263,
130192,
},
["State Visual: Mogu Statue 01 Broken Base"] = {
129271,
},
["Jojo Headbash, Reeds Cast"] = {
129272,
},
["Mogu Statue Break: Head Missile"] = {
129273,
},
["Dest Dust Explosion"] = {
129274,
},
["Mogu Statue Break: Shoulder Missile"] = {
129275,
},
["Mogu Statue Break: Arm Missile"] = {
129276,
},
["AICast: Kick Vacant Destroyer"] = {
129278,
},
["Carga de salto de mascota"] = {
129279,
},
["Pasar por el aro"] = {
129280,
129312,
129313,
},
["Carga de mascota"] = {
129281,
},
["Haciendo migas con el Shadopan"] = {
129288,
},
["Reúnete con Wrathion en la taberna"] = {
129289,
},
["Jojo Headbash, Planks Cast"] = {
129293,
},
["Jojo Headbash, Blocks Cast"] = {
129294,
},
["Mogu Statue Break: Weapon Missile"] = {
129295,
},
["Jojo Headbash, Pillar Cast"] = {
129297,
},
["Kill Credit: Blackguard Stalwart"] = {
129299,
},
["Kill Credit: Omnia Mage"] = {
129300,
},
["Kill Credit: Omnia Mage (frost)"] = {
129301,
},
["Kill Credit: Wu Kao Hawkmaster"] = {
129302,
},
["Kill Credit: Blackguard Battlemaster"] = {
129303,
},
["Jojo Knocked Out State"] = {
129304,
},
["Kill Credit: Omnia Priest"] = {
129305,
},
["Kill Credit: Wu Kao Rogue"] = {
129306,
},
["Mil mordisquitos"] = {
129307,
},
["Kill Credit: Blackguard Brewmaster"] = {
129308,
},
["Kill Credit: Wu Kao Assassin"] = {
129309,
},
["Invocar anillo de nubes"] = {
129314,
},
["Orco que lleva bambú"] = {
129315,
},
["Corazón de oro"] = {
129324,
},
["Lightning Storm Visual 1"] = {
129326,
},
["Conjurar tarro de alma"] = {
129327,
},
["Misil ligado a espíritu"] = {
129328,
},
["Lightning Visual"] = {
129329,
152476,
},
["Resonancia kypari"] = {
129331,
},
["Delora Yell Exclusion 1"] = {
129332,
},
["Delora Yell Exclusion 2"] = {
129333,
},
["Delora Yell Exclusion 3"] = {
129334,
},
["Delora Yell Exclusion 4"] = {
129335,
},
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
},
["AICast Rescue Injured Sailor Based on Gender"] = {
129341,
},
["En una nube"] = {
129342,
129600,
},
["Yak Attack Credit"] = {
129344,
},
["Miel"] = {
129349,
},
["Colocar miel"] = {
129350,
},
["Crear espíritu de armonía"] = {
129352,
},
["[DNT] Kick Players into Play"] = {
129353,
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["Invadido por la ira"] = {
129356,
},
["Fire in the Yaung-Hole!"] = {
129358,
},
["Fire in the Yaung-Hole! Aura"] = {
129360,
},
["Yaungol Boss Scene"] = {
129361,
},
["Colocar explosivo Wu Kao"] = {
129362,
},
["Invocar sha hirviente"] = {
129364,
129365,
129366,
},
["Explosión de bomba Wu Kao"] = {
129367,
},
["Esperanza de Lei"] = {
129368,
},
["Bendición del Buey Negro"] = {
129369,
},
["Fusionar sonido"] = {
129370,
},
["Bendición del Dragón de Jade"] = {
129371,
},
["Bendición del Tigre Blanco"] = {
129372,
},
["Bendición de la Grulla Roja"] = {
129374,
},
["Cañón en llamas"] = {
129380,
},
["Kite Creature"] = {
129387,
},
["Klaxxi Head Explode Event"] = {
129388,
},
["Lanzar saurok"] = {
129389,
},
["An Urgent Plea: Pick Up Staff"] = {
129390,
},
["Vortex Cleanup"] = {
129391,
},
["Surging Light Visual"] = {
129392,
},
["Stormcaller Channel"] = {
129393,
},
["Kai Conversation"] = {
129395,
},
["Caja celeste de clamatormentas"] = {
129397,
},
["Klaxxi Head Explode Event Setup"] = {
129398,
},
["Forcecast Klaxxi'va Ik Head Explode"] = {
129400,
},
["Stormcaller Small Lightning Effect"] = {
129401,
},
["Stormcaller Destroyed Aura"] = {
129402,
},
["Stormcaller 1 Credit"] = {
129403,
},
["Stormcaller 2 Credit"] = {
129404,
},
["Stormcaller 3 Credit"] = {
129405,
},
["Stormcaller 4 Credit"] = {
129406,
},
["Stormcaller Destroyed Burst Visual"] = {
129407,
},
["Garfaceleste"] = {
129408,
148625,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["To Bridge Earth and Sky: Abandon Cleanup"] = {
129416,
},
["Correa de cadenas para mascota"] = {
129417,
},
["Resonancia aterradora"] = {
129419,
},
["Haz mental aterrador"] = {
129420,
},
["Comunicación aterradora"] = {
129421,
},
["Misil sónico de fusión mental aterradora"] = {
129422,
},
["Mina de cobalto"] = {
129424,
129425,
129426,
129428,
129455,
129460,
},
["Ira de los ancianos"] = {
129427,
},
["Sisea y escupe"] = {
129437,
},
["Seeker's Body Shrine Trigger"] = {
129446,
},
["Pei-Back: Trigger PZ Warn"] = {
129447,
},
["Seeker's Breath Shrine Trigger"] = {
129448,
},
["Lightning Torture"] = {
129450,
129451,
},
["Seeker's Heart Shrine Trigger"] = {
129452,
},
["Reset Faction Change"] = {
129454,
130099,
},
["Embate masivo"] = {
129457,
},
["Nube de Salto mogu"] = {
129458,
},
["Red de saurok"] = {
129459,
},
["Atrapar cangrejo"] = {
129461,
},
["Patada de la grulla"] = {
129463,
},
["Canción del bosque"] = {
129464,
},
["Celestial Gate Scene"] = {
129465,
},
["Descenso"] = {
129466,
342919,
342921,
342923,
},
["Machaque kunchong"] = {
129477,
129478,
},
["Rafting Wake (Small)"] = {
129479,
},
["Reúnete con Tong en la taberna"] = {
129483,
},
["Trigger Cho Instructions"] = {
129484,
},
["Aroma cáustico"] = {
129488,
},
["Trigger Cho Instructions/Phase Update"] = {
129489,
},
["Tomb of Conquerors - Discovery Credit"] = {
129490,
},
["Cosmetic - Drink Pandaren Mug"] = {
129491,
},
["Abalanzarse sobre presa"] = {
129496,
},
["Ámbar restaurador"] = {
129498,
},
["Miedo de largo alcance"] = {
129499,
},
["Aullido temible"] = {
129502,
176603,
183303,
184076,
217462,
297018,
298844,
320600,
330438,
355212,
455013,
1258624,
},
["Lo que acecha por dentro"] = {
129504,
129510,
},
["Zouchin Invasion"] = {
129506,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Trigger Cho Despawn"] = {
129511,
},
["Player Farm - Plot 8 Guardian Aura"] = {
129514,
},
["Player Farm - Plot 9 Guardian Aura"] = {
129516,
},
["Player Farm - Plot 10 Guardian Aura"] = {
129517,
},
["Player Farm - Plot 11 Guardian Aura"] = {
129518,
},
["Player Farm - Plot 12 Guardian Aura"] = {
129519,
},
["Player Farm - Plot 13 Guardian Aura"] = {
129520,
},
["Player Farm - Plot 14 Guardian Aura"] = {
129521,
},
["Player Farm - Plot 15 Guardian Aura"] = {
129522,
},
["Player Farm - Plot 16 Guardian Aura"] = {
129523,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["¡Te hiere!"] = {
129531,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["VO Idle"] = {
129535,
},
["¡Golpe!"] = {
129537,
236945,
419840,
419841,
1258149,
},
["Gyrocopter Landing FX"] = {
129538,
},
["VO Idle ALLIANCE"] = {
129540,
},
["Player Farm - Summon Plot 8"] = {
129543,
},
["Player Farm - Summon Plot 9"] = {
129544,
},
["Player Farm - Summon Plot 10"] = {
129545,
},
["Player Farm - Summon Plot 11"] = {
129546,
},
["Player Farm - Summon Plot 12"] = {
129547,
},
["Player Farm - Summon Plot 13"] = {
129548,
},
["Player Farm - Summon Plot 14"] = {
129549,
},
["Player Farm - Summon Plot 15"] = {
129550,
},
["Player Farm - Summon Plot 16"] = {
129551,
},
["Fénix pandaren carmesí"] = {
129552,
},
["Runa de parálisis mogu"] = {
129554,
},
["¡Queman los pies!"] = {
129555,
129556,
},
["Portal a Kun-Lai"] = {
129557,
},
["Manos de sha"] = {
129558,
},
["Player Farm - Plots 13-16"] = {
129559,
},
["Taxi Spline - Zouchin -> Isle of Reckoning"] = {
129561,
},
["Cosmetic - Earth Channel (World Effect Only)"] = {
129563,
},
["Golpe ígneo"] = {
129564,
244899,
326455,
},
["Taxi Spline - Isle of Reckoning -> Zouchin"] = {
129565,
},
["Has Head"] = {
129573,
},
["Summon Golden Lotus Defender"] = {
129574,
139730,
},
["Cadenas de tortura"] = {
129575,
129577,
},
["Invocar a Lao Paso Cauto"] = {
129576,
},
["Canalización de sha"] = {
129580,
129581,
134841,
},
["Ox Cart Cargo 1"] = {
129582,
},
["Ox Cart Lotuses 2"] = {
129583,
},
["¡Sube de nivel!"] = {
129584,
173490,
},
["Cart Cargo Vehicle Record"] = {
129585,
},
["[DNT] Jump to Center"] = {
129588,
},
["Force Target to Summon Taran Zhu"] = {
129599,
},
["Bound with Wood: Withered Husk Interaction Spell"] = {
129604,
},
["Golpe terrorífico"] = {
129606,
},
["Dreadspore Bulb Trigger Effect"] = {
129607,
},
["Zasha's Stew - Calm"] = {
129610,
},
["Shao-Tien Bombardment"] = {
129613,
},
["Aperitivo para peces"] = {
129617,
},
["Plantar semilla de cactus Cortaviento"] = {
129623,
},
["Estandarte de Theramore"] = {
129624,
},
["Zasha's Stew - Splash"] = {
129625,
},
["Bandera de carreras 1"] = {
129627,
},
["Plantar semilla de hojarraptor"] = {
129628,
},
["Tiene cubos de agua"] = {
129629,
130837,
136008,
},
["Minibomba de maná"] = {
129635,
129739,
},
["Mano de cuchillo"] = {
129636,
129859,
},
["Golpe de los cielos"] = {
129638,
129639,
129869,
},
["Bandera de carreras 2"] = {
129640,
},
["Bandera de carreras 3"] = {
129641,
},
["Bandera de carreras 4"] = {
129642,
},
["Bandera de carreras 5"] = {
129644,
},
["Bandera de carreras 6"] = {
129645,
},
["Bandera de carreras 7"] = {
129646,
},
["Bandera de carreras 8"] = {
129647,
},
["Bandera de carreras 9"] = {
129648,
},
["Bandera de carreras 10"] = {
129649,
},
["Llevando leña"] = {
129651,
130846,
131791,
160888,
167958,
172044,
1232536,
},
["Serenata del cantor"] = {
129656,
133073,
},
["Player Farm - Summon Alluring Enigma Seed"] = {
129660,
},
["Llevar pescado"] = {
129661,
204006,
274513,
385849,
438942,
},
["Player Farm - Summon Growing Enigma Seed"] = {
129662,
},
["Player Farm - Summon Infested Enigma Seed"] = {
129663,
},
["Player Farm - Summon Parched Enigma Seed"] = {
129664,
},
["Player Farm - Summon Runty Enigma Seed"] = {
129665,
},
["Player Farm - Summon Smothered Enigma Seed"] = {
129666,
},
["Player Farm - Summon Tangled Enigma Seed"] = {
129667,
},
["Player Farm - Summon Wiggling Enigma Seed"] = {
129668,
},
["Arrojar pluma"] = {
129669,
},
["Player Farm - Summon Wild Enigma Seed"] = {
129670,
},
["Lorewalker Achievement Reward"] = {
129671,
},
["Cosechar loto dorado"] = {
129673,
},
["Cosechar seta del inocente"] = {
129674,
},
["Cosechar lirio de las nieves"] = {
129675,
},
["Cosechar hierbaseda"] = {
129676,
},
["Pandaren Firework Cosmetic 1 Main"] = {
129677,
},
["Esencia encantada"] = {
129678,
129688,
},
["Pandaren Firework Cosmetic 1"] = {
129679,
},
["Pandaren Firework Cosmetic 2"] = {
129680,
},
["Pandaren Firework Cosmetic 3"] = {
129681,
},
["Pandaren Firework Cosmetic 4"] = {
129682,
},
["Pandaren Firework Cosmetic 5"] = {
129683,
},
["Pandaren Firework Cosmetic 6"] = {
129684,
},
["Pandaren Firework Cosmetic 7"] = {
129685,
},
["Pandaren Firework Cosmetic 8"] = {
129686,
},
["Cosechar hoja de té verde"] = {
129687,
},
["Player Farm - Summon Golden Lotus"] = {
129689,
},
["Player Farm - Summon Fool's Cap"] = {
129690,
},
["Player Farm - Summon Green Tea Leaf"] = {
129691,
},
["Player Farm - Summon Silkweed"] = {
129692,
},
["Player Farm - Summon Snow Lily"] = {
129693,
},
["Invocar lanzador de fuegos artificiales"] = {
129694,
131984,
},
["Sanación zen"] = {
129700,
},
["Niebla reptadora"] = {
129701,
129729,
217119,
217121,
217122,
217125,
217126,
217130,
},
["Pandaren Firework Cosmetic 2 Main"] = {
129702,
},
["Pandaren Firework Cosmetic 3 Main"] = {
129703,
},
["Pandaren Firework Cosmetic Main"] = {
129704,
131982,
},
["Cosechar amapola de lluvia"] = {
129705,
},
["Player Farm - Summon Rain Poppy"] = {
129706,
},
["Pandaren Firework Cosmetic 4 Main"] = {
129707,
},
["Pandaren Firework Cosmetic 5 Main"] = {
129708,
},
["Pandaren Firework Cosmetic 6 Main"] = {
129709,
},
["Pandaren Firework Cosmetic 7 Main"] = {
129710,
},
["Haz de cometa"] = {
129725,
194685,
194803,
},
["Llamas persistentes"] = {
129727,
129730,
244476,
244477,
244497,
244504,
244505,
244517,
244518,
245184,
356472,
356845,
356846,
359514,
409320,
422604,
},
["Corrupted Tower Visual"] = {
129728,
},
["Vellocino de oro principal"] = {
129737,
},
["Golden Fleece Effect"] = {
129743,
},
["Golden Fleece Effect 2"] = {
129750,
},
["Golden Fleece Effect 3"] = {
129751,
},
["Golden Fleece Effect 4"] = {
129752,
},
["Transform: Male Strongarm Private"] = {
129753,
},
["Guardia de filos"] = {
129754,
},
["Vinculado a la piedra"] = {
129755,
},
["Ryan's Test Spell"] = {
129756,
217827,
},
["Cosechar culebraíz"] = {
129757,
},
["Ryan's Test Spell 2"] = {
129759,
232394,
},
["Player Farm - Summon Alluring Snakeroot"] = {
129760,
},
["Player Farm - Summon Growing Snakeroot"] = {
129761,
},
["Player Farm - Summon Infested Snakeroot"] = {
129762,
},
["Player Farm - Summon Parched Snakeroot"] = {
129763,
},
["Player Farm - Summon Snakeroot"] = {
129764,
},
["Player Farm - Summon Runty Snakeroot"] = {
129765,
},
["Player Farm - Summon Smothered Snakeroot"] = {
129766,
},
["Player Farm - Summon Tangled Snakeroot"] = {
129767,
},
["Player Farm - Summon Wiggling Snakeroot"] = {
129768,
},
["Player Farm - Summon Wild Snakeroot"] = {
129769,
},
["Pandaren Kid Carrying Sack"] = {
129770,
},
["Carrera a contrarreloj"] = {
129772,
},
["Troll Scene - Resurrecting Thunder God - Clean-up"] = {
129774,
},
["Charco de miel"] = {
129775,
129776,
130134,
130135,
453098,
453101,
},
["Yaungol Boss Scene Cleanup"] = {
129778,
},
["Yaungol Boss Scene Fade Back"] = {
129779,
},
["Inspirar a defensor del Templo de la Grulla Roja"] = {
129783,
129786,
129791,
},
["Statue Ritual Channel, Front Right"] = {
129784,
},
["Statue Ritual Channel, Back Right"] = {
129788,
},
["Statue Ritual Channel, Back Left"] = {
129789,
},
["Statue Ritual Channel, Front Left"] = {
129790,
},
["Statue Ritual Charging Aura"] = {
129792,
},
["Languidez"] = {
129793,
},
["Vigor esperanzador"] = {
129794,
},
["Cosechar bulbomago"] = {
129796,
},
["Player Farm - Summon Alluring Magebulb"] = {
129797,
},
["Player Farm - Summon Growing Magebulb"] = {
129798,
},
["Player Farm - Summon Infested Magebulb"] = {
129799,
},
["Player Farm - Summon Parched Magebulb"] = {
129800,
},
["Player Farm - Summon Runty Magebulb"] = {
129801,
},
["Player Farm - Summon Smothered Magebulb"] = {
129802,
},
["Player Farm - Summon Magebulb"] = {
129804,
},
["Player Farm - Summon Tangled Magebulb"] = {
129805,
},
["Player Farm - Summon Wiggling Magebulb"] = {
129806,
},
["Player Farm - Summon Wild Magebulb"] = {
129807,
},
["Suicidio de estatua gigante"] = {
129808,
},
["Alpha Visual for Players in Spirit Realm"] = {
129810,
},
["Vacío Espiritual"] = {
129811,
},
["Hambre"] = {
129812,
143358,
213320,
302302,
438490,
439069,
439070,
439333,
},
["Captive Pandaren Spirit Visual State"] = {
129813,
},
["Cosechar cactus Cortaviento"] = {
129814,
},
["Player Farm - Summon Alluring Windshear Cactus"] = {
129818,
},
["Player Farm - Summon Growing Windshear Cactus"] = {
129819,
},
["Player Farm - Summon Infested Windshear Cactus"] = {
129820,
},
["Player Farm - Summon Parched Windshear Cactus"] = {
129821,
},
["Player Farm - Summon Runty Windshear Cactus"] = {
129822,
},
["Player Farm - Summon Smothered Windshear Cactus"] = {
129823,
},
["Player Farm - Summon Windshear Cactus"] = {
129824,
},
["Player Farm - Summon Tangled Windshear Cactus"] = {
129825,
},
["Player Farm - Summon Wiggling Windshear Cactus"] = {
129826,
},
["Player Farm - Summon Wild Windshear Cactus"] = {
129827,
},
["Stun and Invis Player"] = {
129829,
},
["Melodía de zampoña"] = {
129836,
},
["Scene Complete"] = {
129838,
154695,
},
["Abocar"] = {
129839,
129840,
129841,
},
["Cosechar hojarraptor"] = {
129843,
},
["Player Farm - Summon Alluring Raptorleaf"] = {
129845,
},
["Player Farm - Summon Growing Raptorleaf"] = {
129846,
},
["Player Farm - Summon Infested Raptorleaf"] = {
129848,
},
["Player Farm - Summon Parched Raptorleaf"] = {
129849,
},
["Player Farm - Summon Runty Raptorleaf"] = {
129850,
},
["Player Farm - Summon Smothered Raptorleaf"] = {
129852,
},
["Player Farm - Summon Raptorleaf"] = {
129853,
},
["Player Farm - Summon Tangled Raptorleaf"] = {
129854,
},
["Player Farm - Summon Wiggling Raptorleaf"] = {
129855,
},
["Player Farm - Summon Wild Raptorleaf"] = {
129856,
},
["Ráfaga de fuerza"] = {
129858,
},
["Plantar semilla de cantaflor"] = {
129863,
},
["Distracción de Salyin"] = {
129864,
},
["Romper tabla"] = {
129865,
129871,
},
["Roto"] = {
129866,
129913,
278478,
338452,
357990,
},
["Test Beam"] = {
129870,
134893,
},
["Romper tabla: madera"] = {
129872,
},
["Tragarrífico"] = {
129874,
},
["Invocar a Gran Bao"] = {
129875,
},
["Invocar a Ningna"] = {
129876,
},
["Invocar a Qua-Ro"] = {
129878,
},
["Invocar a Suchi"] = {
129879,
},
["Invocar a As"] = {
129880,
},
["Summon Kovok -> Vehicle"] = {
129882,
},
["Oona Boona"] = {
129884,
},
["Cosechar cantaflor"] = {
129887,
},
["Captive Spirit Rescued Light Beam (CSA)"] = {
129890,
},
["Tablas de bambú rompibles"] = {
129892,
129893,
},
["Montón de bloques rompibles"] = {
129894,
},
["Poder JcJ 300"] = {
129895,
},
["Temple 600"] = {
129896,
},
["Poder JcJ 400"] = {
129897,
},
["Poder JcJ 1000"] = {
129898,
},
["Player Farm - Summon Alluring Songbell"] = {
129900,
},
["Player Farm - Summon Growing Songbell"] = {
129902,
},
["Player Farm - Summon Infested Songbell"] = {
129903,
},
["Player Farm - Summon Songbell"] = {
129904,
},
["Player Farm - Summon Parched Songbell"] = {
129905,
},
["Player Farm - Summon Runty Songbell"] = {
129906,
},
["Player Farm - Summon Smothered Songbell"] = {
129907,
},
["Player Farm - Summon Tangled Songbell"] = {
129908,
},
["Player Farm - Summon Wiggling Songbell"] = {
129910,
},
["Player Farm - Summon Wild Songbell"] = {
129911,
},
["Romper tabla: piedra"] = {
129912,
},
["Cólera de Chi-Ji"] = {
129917,
},
["Dragón nimbo augusto tronador"] = {
129918,
},
["Bendición de Chi-Ji"] = {
129919,
},
["Create Mogu Rune Red Area Trigger"] = {
129920,
},
["Torrente de desesperación"] = {
129921,
129930,
},
["Aguijonero venenoso"] = {
129922,
},
["Sha Transform FX Base"] = {
129925,
130458,
133945,
135634,
},
["Obsequio de Chi-Ji"] = {
129926,
129929,
159931,
},
["Starting Camera"] = {
129931,
},
["Tigre de montar del Shadopan verde"] = {
129932,
},
["Sha Transform FX Right Arm"] = {
129933,
130459,
135490,
},
["Tigre de montar del Shadopan azul"] = {
129934,
},
["Tigre de montar del Shadopan rojo"] = {
129935,
},
["Sha Transform FX Left Arm"] = {
129941,
130460,
},
["Sha Transform"] = {
129943,
130461,
135633,
135635,
135636,
135637,
135639,
},
["Trampa de runas"] = {
129945,
139798,
287412,
},
["Quid Kill Credit"] = {
129949,
},
["Aetha Kill Credit"] = {
129950,
},
["Seguimiento"] = {
129953,
141156,
},
["Explosión de negación"] = {
129957,
129965,
},
["Flujo"] = {
129960,
398871,
},
["Invocar rata"] = {
129961,
270146,
412374,
412375,
412376,
},
["Sha Transform FX Bubbles"] = {
129967,
130462,
133977,
},
["Emote - '3'"] = {
129968,
},
["Emote - '2'"] = {
129969,
},
["Emote - '1'"] = {
129970,
},
["Thunder King Resurrection 2"] = {
129971,
},
["Ocean Teleport"] = {
129972,
130005,
130006,
130007,
130009,
},
["Plantar morujas"] = {
129974,
},
["Último aliento"] = {
129975,
154522,
154523,
154533,
270723,
277944,
322967,
322968,
356241,
},
["Plantar calabacín de jade"] = {
129976,
},
["Plantar melón a rayas"] = {
129978,
},
["Dinastía de acero"] = {
129980,
},
["Cosechar morujas"] = {
129983,
},
["Cosechar morujas rollizas"] = {
129984,
},
["Ocean Blackout Aura"] = {
129986,
},
["Corriente de hojas"] = {
129987,
139125,
139136,
},
["Tiempo de reutilización de Amenaza de Thassarian"] = {
129989,
132709,
},
["Tiempo de reutilización de Poder de los Baldíos Helados"] = {
129990,
},
["Player Farm - Summon Wild Witchberries"] = {
129991,
},
["Player Farm - Summon Wiggling Witchberries"] = {
129992,
},
["Player Farm - Summon Alluring Witchberries"] = {
129993,
},
["Player Farm - Summon Bursting Witchberries"] = {
129994,
},
["Player Farm - Summon Growing Witchberries"] = {
129995,
},
["Player Farm - Summon Infested Witchberries"] = {
129996,
},
["Player Farm - Summon Parched Witchberries"] = {
129997,
},
["Ocean Teleport NPC Phase"] = {
129998,
},
["Player Farm - Summon Plump Witchberries"] = {
129999,
},
["Player Farm - Summon Ripe Witchberries"] = {
130000,
},
["Player Farm - Summon Runty Witchberries"] = {
130001,
},
["Ocean Teleport NPC Ping"] = {
130002,
},
["Player Farm - Summon Smothered Witchberries"] = {
130003,
},
["Player Farm - Summon Tangled Witchberries"] = {
130004,
},
["Deflagración de sha desatada"] = {
130008,
},
["Every Day I'm Pand-A-Ren Tracking Aura"] = {
130010,
},
["Esferas de daño"] = {
130014,
130015,
130016,
130017,
130018,
130019,
130020,
},
["Esfera de daño"] = {
130021,
},
["Proyectar fuerza"] = {
130024,
},
["Cosechar calabacín de jade"] = {
130025,
},
["Cosechar calabacín de jade rollizo"] = {
130026,
},
["Puñetazo combo"] = {
130027,
},
["Player Farm - Summon Alluring Jade Squash"] = {
130028,
},
["Player Farm - Summon Bursting Jade Squash"] = {
130029,
},
["Player Farm - Summon Growing Jade Squash"] = {
130030,
},
["Player Farm - Summon Infested Jade Squash"] = {
130031,
},
["Player Farm - Summon Parched Jade Squash"] = {
130032,
},
["Player Farm - Summon Plump Jade Squash"] = {
130033,
},
["Player Farm - Summon Ripe Jade Squash"] = {
130034,
},
["Player Farm - Summon Runty Jade Squash"] = {
130035,
},
["Player Farm - Summon Smothered Jade Squash"] = {
130036,
},
["Player Farm - Summon Tangled Jade Squash"] = {
130037,
},
["Player Farm - Summon Wiggling Jade Squash"] = {
130038,
},
["Player Farm - Summon Wild Jade Squash"] = {
130039,
},
["Patada combo"] = {
130040,
},
["El lavadero de yaks"] = {
130041,
},
["Cosechar melón a rayas"] = {
130042,
},
["Cosechar melón a rayas rollizo"] = {
130043,
},
["Player Farm - Summon Alluring Striped Melon"] = {
130045,
},
["Player Farm - Summon Bursting Striped Melon"] = {
130046,
},
["Player Farm - Summon Growing Striped Melon"] = {
130047,
},
["Player Farm - Summon Infested Striped Melon"] = {
130048,
},
["Player Farm - Summon Parched Striped Melon"] = {
130049,
},
["Player Farm - Summon Plump Striped Melon"] = {
130050,
},
["Player Farm - Summon Ripe Striped Melon"] = {
130051,
},
["Player Farm - Summon Runty Striped Melon"] = {
130052,
},
["Player Farm - Summon Smothered Striped Melon"] = {
130053,
},
["Player Farm - Summon Tangled Striped Melon"] = {
130054,
},
["Player Farm - Summon Wiggling Striped Melon"] = {
130055,
},
["Player Farm - Summon Wild Striped Melon"] = {
130056,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Terracotta Warrior Despawn"] = {
130068,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Whirlwind of Blades Despawn"] = {
130071,
},
["Romper barril ígneo"] = {
130073,
131120,
131453,
131664,
131831,
131832,
131833,
},
["Mantenerse en poste de equilibrio"] = {
130074,
130076,
131163,
},
["Thunder King Resurrection 1"] = {
130075,
},
["Carbonizar"] = {
130080,
415900,
},
["Escafandra de emergencia robada"] = {
130082,
},
["Destrucción ígnea"] = {
130083,
418217,
},
["Meditando"] = {
130084,
131604,
131769,
204637,
206184,
326044,
342964,
342966,
347912,
},
["Conjurar imagen"] = {
130085,
},
["Cabra de montar marrón"] = {
130086,
},
["Add Counter"] = {
130090,
},
["Nube voladora roja"] = {
130092,
},
["Estado de esqueje agorero"] = {
130093,
},
["Remove Add Counter"] = {
130094,
},
["Player Farm - Summon Ominous Seedling"] = {
130095,
},
["Monk Jab Override Glyph Clearing"] = {
130097,
},
["Image of Visual State"] = {
130101,
},
["Invocar a Anji Fulgor Otoñal"] = {
130102,
131176,
},
["Flag Quest to See Doors"] = {
130103,
},
["Invocar a Kun Fulgor Otoñal"] = {
130104,
131175,
},
["Invocar a Sun Corazón Afable"] = {
130105,
},
["Tracking Quest Timer Aura"] = {
130106,
},
["Martar Despawn"] = {
130107,
},
["Martar Despawn Aura"] = {
130108,
},
["Cosechar naba terrible"] = {
130109,
},
["Player Farm - Summon Terrible Turnip"] = {
130110,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Feverbite Despawn"] = {
130113,
},
["Agarre de miedo"] = {
130115,
},
["Embate con pala"] = {
130116,
},
["Kidnapped Puppies Despawn"] = {
130118,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Terror desatado"] = {
130120,
},
["Moneda de la suerte de Meigo"] = {
130121,
},
["Cabra de montar blanca"] = {
130137,
},
["Cabra de montar negra"] = {
130138,
},
["Lanzar avispas"] = {
130139,
130161,
},
["Cosechar árbol de flor otoñal"] = {
130140,
},
["Aliento de sha"] = {
130142,
131027,
131627,
131631,
},
["Player Farm - Summon Autumn Blossom Tree"] = {
130143,
},
["Infestar arañas"] = {
130144,
},
["+10 en Cocina de Pandaria"] = {
130145,
130147,
130704,
},
["Invocar brote tranquilo"] = {
130146,
},
["Player Farm - Summon Autumn Blossom Sapling"] = {
130148,
},
["Invocar al maestro Desarme"] = {
130152,
},
["Ola de desesperación"] = {
130153,
},
["Tranquil Sprout Despawn"] = {
130155,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Toque feérico"] = {
130159,
},
["Grisgrís"] = {
130160,
130165,
130166,
130169,
130180,
130182,
140971,
},
["Fuego automático completo"] = {
130163,
130630,
133705,
},
["Autumn Blossom Sapling Visual"] = {
130164,
},
["Spring Blossom Sapling Visual"] = {
130167,
},
["Cosechar árbol de flor primaveral"] = {
130168,
},
["Plantar árbol joven de flor primaveral"] = {
130170,
},
["Player Farm - Summon Spring Blossom Sapling"] = {
130171,
},
["Player Farm - Summon Spring Blossom Tree"] = {
130172,
},
["Muñeca grisgrís"] = {
130173,
},
["Winter Blossom Sapling Visual"] = {
130174,
},
["Player Farm - Summon Winter Blossom Sapling"] = {
130175,
},
["Player Farm - Summon Winter Blossom Tree"] = {
130176,
},
["Cirugía de cohetes"] = {
130177,
},
["Locura de tarambanas"] = {
130178,
},
["Lanzar mártires avispa"] = {
130179,
},
["Duendismo"] = {
130181,
130184,
},
["Ruptura de azúcar"] = {
130183,
},
["Escalpelo de cirujano"] = {
130185,
},
["Útil Wikky"] = {
130186,
130194,
},
["Tajo de sierra"] = {
130187,
},
["The Final Power: Area Trigger Jaluu Warning Controller Aura"] = {
130190,
},
["The Final Power: Area Trigger Jaluu Has Wings Talk Controller Aura"] = {
130193,
},
["Helpful Wikky Kill Counter"] = {
130200,
},
["Player Farm - Tool - Cast Sprinkler 1"] = {
130204,
},
["Player Farm - Tool - Cast Sprinkler 2"] = {
130206,
},
["Lanzar grano"] = {
130207,
130208,
130209,
130212,
},
["Grito de muerte"] = {
130214,
362727,
},
["Quest Invis Detection"] = {
130215,
},
["Player Farm - Summon Tools"] = {
130217,
},
["Parloteo ininteligible"] = {
130218,
},
["Guantazo en la rodilla"] = {
130219,
130220,
},
["Aspecto de la bestia"] = {
130221,
191384,
},
["Player Farm - Tool - Summon Sprinkler 1"] = {
130222,
},
["Player Farm - Tool - Despawn Sprinkler 1"] = {
130223,
},
["Force Summon Master Disarm"] = {
130224,
},
["Player Farm - Tool - Summon Sprinkler 2"] = {
130225,
},
["Player Farm - Tool - Despawn Sprinkler 2"] = {
130226,
},
["Invocar a Teng Malta Tronadora"] = {
130229,
},
["Teng Thundermalt Guardian Aura"] = {
130230,
},
["Test - Summon Goober Personal Vis"] = {
130232,
},
["Cannon Explosion Reversecast"] = {
130233,
},
["Cannon Explosion Trigger"] = {
130234,
},
["Emisor de ondas de pulsos 1"] = {
130235,
},
["Snow Pile Aggro Trigger"] = {
130236,
},
["Deflagración de cañón"] = {
130237,
132807,
},
["Emisor de ondas de pulsos 2"] = {
130240,
},
["Destroy + Destroyed Loop"] = {
130242,
},
["Desfile Rikkitun"] = {
130243,
},
["Player Farm - Criteria Debug - 02 All Infested"] = {
130244,
},
["Player Farm - Criteria Debug - 01 All Parched"] = {
130245,
},
["Barrel Explosion Reversecast"] = {
130246,
},
["Barrel Explosion Trigger"] = {
130247,
},
["Traslación sombría"] = {
130249,
130260,
449021,
472071,
},
["Fuga de cerveza"] = {
130251,
130255,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 1"] = {
130252,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 1"] = {
130253,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 2"] = {
130254,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 2"] = {
130256,
},
["Reverse Cast Ride Vehicle (Seat 2 Alliance, Seat 3 Horde)"] = {
130258,
},
["Duda"] = {
130267,
313189,
329438,
401492,
443438,
448562,
1278214,
},
["Invocar al maestro Huida"] = {
130270,
},
["Monk Quest Invis"] = {
130271,
},
["Invocar al maestro Solitario"] = {
130272,
},
["Invocar al maestro Interruptor"] = {
130273,
},
["Invocar al maestro Aturdimiento"] = {
130274,
},
["Invocar al maestro Arrastre"] = {
130275,
},
["Invocar al maestro Ruedo"] = {
130276,
},
["Summon Balance Pole"] = {
130278,
},
["Summon Balance Pole Add"] = {
130279,
131471,
},
["Elegon Achievement Pulse"] = {
130284,
},
["Purge All Debuffs"] = {
130286,
},
["Giro tenebroso"] = {
130288,
130289,
},
["Oleada de desesperación"] = {
130292,
130293,
},
["[DNT] Create Noise Cancelling Zone on Zor'lok"] = {
130296,
},
["Golpe loco"] = {
130299,
},
["Golpe seco"] = {
130302,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Despawn All Summons (anglers shark quest)"] = {
130304,
},
["MoP: Horde Intro Movie Start Aura"] = {
130305,
},
["Despawn Taylor & Lusshan"] = {
130307,
},
["Zarpas sucias"] = {
130308,
130313,
},
["Bola sucia"] = {
130310,
},
["Llamas potenciadoras"] = {
130317,
130388,
},
["The Mission: Teleport Player"] = {
130321,
},
["Crane Keg"] = {
130322,
},
["Summon Skyfire Gyrocopter"] = {
130323,
},
["Canto de armonía"] = {
130325,
},
["Enigma del acero"] = {
130326,
},
["Llamando ataque aéreo"] = {
130373,
},
["Pintar objetivo"] = {
130374,
130375,
130376,
130377,
170526,
466882,
},
["Escupir fuego ardiente"] = {
130389,
},
["Cadenas de jaspe"] = {
130395,
130403,
130404,
},
["Cohete torpedo"] = {
130396,
130721,
131284,
131458,
133728,
133730,
133941,
157601,
157603,
},
["Aura del vacío"] = {
130397,
},
["Pico"] = {
130406,
},
["Misterio de la niebla"] = {
130407,
},
["MoP: Horde Intro Movie PLAY"] = {
130409,
},
["Invocar a Xhu'daggab"] = {
130410,
131868,
},
["Art of War Movie Aura"] = {
130412,
},
["Pistola de bengalas de Nazgrim"] = {
130415,
130871,
},
["Cosmetic - HoldRifle and Kneel"] = {
130416,
},
["Corte y estocada"] = {
130417,
},
["Estocada heroica"] = {
130418,
135818,
273767,
},
["Escudazo"] = {
130419,
},
["Pandaren Balloon Exit Movie"] = {
130420,
132212,
},
["Pandaren Balloon Exit Movie Timer Aura"] = {
130422,
132211,
},
["Push Peak of Serenity Quest"] = {
130425,
130426,
130427,
130428,
130429,
130430,
130431,
131473,
},
["Pociones de cerveza"] = {
130435,
},
["Reflexión en calma"] = {
130436,
},
["Autoinmolación"] = {
130443,
},
["Efecto de pistola de bengalas de Sully"] = {
130444,
130545,
},
["Explosión de vagón de guerra"] = {
130445,
},
["Summon Gyrocopter Turret"] = {
130446,
},
["Gyrocopter Anti-Bob Aura"] = {
130455,
},
["Runas de Xhu'daggab"] = {
130456,
},
["Runas de diablillo salvaje"] = {
130457,
},
["Explosión de ira"] = {
130464,
130465,
},
["Ivory Starling Cosmetic"] = {
130467,
},
["Pistola de bengalas de Sully"] = {
130469,
130546,
},
["Mordisco rebelde"] = {
130478,
},
["Embate dirigido"] = {
130479,
},
["Trigger Explosions Dummy"] = {
130482,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Quilen Statuette Despawn"] = {
130485,
},
["Golpe con escudo"] = {
130488,
},
["Mirada de Ga'trul"] = {
130489,
},
["Cosmetic - Combat Attack Unarmed Variant"] = {
130490,
},
["Cosmetic - Kneel (Force Tier)"] = {
130491,
},
["Fuego de artillería"] = {
130495,
130496,
130497,
285669,
285670,
442710,
},
["Invocar girocóptero de Rogers"] = {
130499,
},
["Achievement Passive [DNT]"] = {
130501,
},
["Ship Explosion 1"] = {
130502,
},
["Cargamento de vagón de guerra"] = {
130504,
},
["Enraizar con Congelar tintado"] = {
130508,
},
["Don't Cast On Me"] = {
130509,
},
["Misil de barril de vagón de guerra"] = {
130511,
},
["Cohetes ebrios de vagón de guerra"] = {
130512,
},
["Explosión de nave"] = {
130513,
139560,
205995,
},
["Fuegos artificiales explosivos 3"] = {
130520,
},
["Supplies Explode Effect"] = {
130523,
},
["Jugador objetivo aleatorio"] = {
130526,
},
["Salto a la lucha"] = {
130528,
130530,
},
["Prender fuego a cosas"] = {
130529,
135453,
},
["Canal de pilar de sha"] = {
130531,
},
["Ship Explosion 2"] = {
130532,
},
["Ship Explosion 3"] = {
130533,
},
["Ligereza de espíritu"] = {
130534,
139794,
276266,
},
["Create Mogu Rune Green Area Trigger"] = {
130535,
},
["Ship Explosion - Ship 10"] = {
130536,
},
["Ship Explosion - Final"] = {
130537,
},
["Facing Channel Beam"] = {
130538,
},
["Ship Explosion - Ship 11"] = {
130540,
},
["Ship Explosion - Ship 8"] = {
130541,
},
["Ship Explosion - Ship 9"] = {
130542,
},
["Reventar barricada"] = {
130547,
130867,
},
["Explosión de madera"] = {
130548,
130556,
137662,
144381,
144382,
238464,
284489,
},
["Summon Barricade Missile Bunny 1"] = {
130553,
130862,
141299,
},
["Summon Barricade Missile Bunny 2"] = {
130554,
130876,
141300,
},
["Tiendas ardiendo"] = {
130555,
},
["Canal de pilares kypari"] = {
130557,
},
["Summon Barricade Explode Bunny 1"] = {
130558,
130864,
141302,
},
["Explosión de barricada"] = {
130561,
},
["Explosiones de barricada rápidas"] = {
130562,
},
["Llevar munición"] = {
130563,
},
["Vómito de estafador"] = {
130564,
},
["Summoner Distance Despawn"] = {
130569,
},
["Invocar cogepeces baboso"] = {
130571,
},
["General Trigger 10 to Spies Leave Actors"] = {
130573,
},
["Force General Trigger 10 to Spies Leave Actors"] = {
130574,
},
["Mantid Summon Visual"] = {
130575,
},
["Mantid Scent Visual"] = {
130576,
},
["Hedor insoportable"] = {
130577,
261082,
261083,
407189,
407351,
407426,
407437,
411940,
411947,
411950,
411964,
411965,
411966,
412049,
},
["Summon Barricade Missile Bunny 3"] = {
130579,
130879,
141304,
},
["Summon Barricade Missile Bunny 4"] = {
130580,
130880,
141305,
},
["Summon Barricade Explode Bunny 2"] = {
130581,
130882,
141307,
},
["Immolate - Self"] = {
130585,
},
["Invocar ladrón de cerveza baboso"] = {
130591,
},
["Trigger Barricade Missile Bunnies 1-2"] = {
130605,
130863,
141301,
},
["Trigger Barricade Missile Bunnies 3-4"] = {
130606,
130881,
141306,
},
["[DNT] Injured"] = {
130607,
},
["Valor de los ancestros"] = {
130609,
},
["Monje"] = {
130610,
137022,
462088,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Brewmaster Vendor Visual Aura"] = {
130619,
},
["Ga'trul confrontado"] = {
130623,
},
["Círculo demoníaco superior: Teletransporte"] = {
130624,
},
["Teletransporte de Ga'trul"] = {
130625,
},
["The Right Tool For The Job: Summon Ga'trul"] = {
130626,
},
["The Right Tool For The Job: Summon Rell"] = {
130627,
},
["Asalto al Puesto Garrosh'ar"] = {
130628,
130729,
130797,
},
["Navaja"] = {
130632,
},
["Zipline Leaves"] = {
130633,
},
["Threaten Brewmaster Bo"] = {
130635,
},
["Encumbered Warning"] = {
130638,
},
["Got A Big'un"] = {
130639,
130640,
},
["Horde Intro Alliance Cannonfire HITS"] = {
130641,
},
["Horde Intro Alliance Cannonfire HITS (VISUAL)"] = {
130642,
},
["The Ook Hook"] = {
130643,
131083,
},
["Dread Spray Marker (Cheng Kang)"] = {
130644,
},
["Dread Spray Marker (Yang Guoshi)"] = {
130645,
},
["Dread Spray Marker (Jinlun Kun)"] = {
130646,
},
["Espíritu de vida"] = {
130649,
},
["Espíritu de agua"] = {
130650,
224204,
},
["Suerte del loto"] = {
130653,
},
["Pistacita tensa"] = {
130655,
},
["Pistacita de asesino"] = {
130656,
},
["Amatista imperial de asesino"] = {
130657,
},
["Amatista imperial tensa"] = {
130658,
},
["Jinyu: Holding 3 Barrels"] = {
130659,
},
["Jinyu: Holding 2 Barrels"] = {
130660,
},
["Jinyu: Holding 1 Barrel"] = {
130661,
},
["Shredder Anti-Air Fire"] = {
130663,
},
["Hilo de seda"] = {
130665,
439201,
443159,
},
["Behemoth alterado"] = {
130678,
},
["Cleaning House: Jooga Barrel Aura Anim Kit"] = {
130681,
},
["Girocóptero destrozado"] = {
130682,
130894,
},
["Wrecked Gyrocopter 2"] = {
130683,
},
["General Trigger 7 to Hisek"] = {
130684,
},
["General Trigger 29 to Hisek"] = {
130685,
},
["Force General Trigger 7 to Kor'ik"] = {
130689,
},
["Force General Trigger 29 to Kor'ik"] = {
130694,
},
["Portal: Poblado Almíbar"] = {
130696,
},
["General Trigger 11 to Hisek"] = {
130697,
},
["Efecto de portal: Poblado Almíbar"] = {
130698,
},
["Force General Trigger 11 to Hisek"] = {
130699,
},
["Aura de violencia"] = {
130700,
355841,
355849,
355855,
},
["Influencia destructiva"] = {
130701,
145075,
},
["Portal: Aldea Zarpa'don"] = {
130702,
},
["Efecto de portal: Aldea Zarpa'don"] = {
130703,
},
["Velado"] = {
130706,
305628,
309353,
312017,
356352,
},
["[DND] Tentacle Pet Movement"] = {
130707,
130708,
130709,
},
["Asando"] = {
130713,
375932,
375933,
},
["Horde Intro Alliance Cannonfire Trails SPECIAL"] = {
130717,
},
["Summon Skyfire Gyrocopter Master, Town South"] = {
130720,
},
["Cadáver mushan ensangrentado"] = {
130722,
},
["Into the Mists Scene End"] = {
130723,
},
["Saurok Poacher Chop"] = {
130724,
},
["Summon Skyfire Gyrocopter Master, Shredder 1"] = {
130725,
},
["Tentáculo de jade"] = {
130726,
},
["Cabra enloquecida por el kafa"] = {
130730,
},
["Spyro-Rockets"] = {
130731,
},
["Corromper enjambrenato"] = {
130744,
},
["Intentar equipar bolsa"] = {
130747,
},
["Fuerza excepcional (escalar)"] = {
130749,
},
["Pedestal of Hope: Chi-Ji's Teleport for Ghosts"] = {
130751,
},
["Dome Balrissa: Chi-Ji's Teleport for Ghosts"] = {
130752,
},
["Angkhal Pavilion: Chi-Ji's Teleport for Ghosts"] = {
130753,
},
["Cosmetic Gunship Fires"] = {
130755,
},
["Parada superior"] = {
130758,
},
["Venus"] = {
130759,
},
["Kunzen Ritual Cosmetic"] = {
130765,
},
["Embestida de oveja"] = {
130769,
371244,
},
["The Mariner's Revenge: Jiao Wounded All"] = {
130771,
},
["Mother Moth Visual"] = {
130776,
},
["¡Mi ojo!"] = {
130785,
},
["¡Dame los pantalones!"] = {
130788,
},
["Ping Sully"] = {
130789,
},
["HMC Dummy Effect Periodic Aura A"] = {
130792,
199826,
},
["Summon Skyfire Gyrocopter Master, Town Global"] = {
130794,
},
["Apagar llamas"] = {
130795,
130796,
131202,
135567,
258814,
278366,
417330,
},
["Invocar trampa de plátano"] = {
130802,
},
["The King's Command Movie Aura"] = {
130804,
},
["MoP: Alliance Intro Movie PLAY"] = {
130805,
},
["Summon Ghosts from Urns - Master"] = {
130806,
},
["Cosmetic - HoldRifle and Kneel and Shoot"] = {
130808,
130809,
168048,
},
["Prep teletransporte"] = {
130810,
130832,
},
["Cancel Blackout"] = {
130812,
190790,
},
["Exploding Barrels - Flying"] = {
130813,
},
["Enviado de la Alianza: Invocar a Mishka"] = {
130814,
},
["The Cost of War: Summon Rell"] = {
130815,
},
["Exploding Boxes - Flying"] = {
130816,
},
["Exploding Bags - Flying"] = {
130817,
},
["¡Tú no tocar!"] = {
130818,
},
["Sombrero estiloso"] = {
130819,
130820,
130822,
},
["Podredumbre"] = {
130825,
1244332,
1244334,
1245051,
1245055,
1253222,
},
["Efecto de pistola de bengalas"] = {
130826,
130873,
},
["Summon Skyfire Gyrocopter Master, Ship 1"] = {
130829,
},
["¡Qué asco!"] = {
130830,
},
["Explosión de naba podrida"] = {
130831,
},
["Teletransporte demoníaco"] = {
130833,
130842,
211705,
211706,
221758,
},
["Throw Bucket of Water - Peons"] = {
130835,
},
["Descuidado"] = {
130836,
},
["Melopea"] = {
130838,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 25% Health"] = {
130839,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 50% Health"] = {
130841,
},
["Tentáculo mascota"] = {
130843,
},
["Summon Skyfire Gyrocopter Master, Ship 2"] = {
130847,
},
["Malherido"] = {
130852,
268618,
},
["Cosmetic - Warm Hands"] = {
130853,
369922,
},
["Marcador de explosivos"] = {
130856,
},
["Envoy of the Alliance: Ping Teng 01"] = {
130858,
},
["Envoy of the Alliance: Ping Sunke Khang"] = {
130859,
},
["Skyfire Defense Patrols"] = {
130860,
},
["Permanent Feign Death (Stun, Anim Only)"] = {
130865,
},
["Envoy of the Alliance: Completion Event"] = {
130866,
},
["Envoy of the Alliance: Summon Daniel"] = {
130868,
},
["Envoy of the Alliance: Summon Stanton"] = {
130869,
},
["Envoy of the Alliance: Carrying Marine 01"] = {
130870,
},
["Envoy of the Alliance: Carrying Marine 02"] = {
130872,
},
["Envoy of the Alliance: Carrying Marine 03"] = {
130874,
},
["Set Rogue Rep"] = {
130877,
},
["Turnip Splat"] = {
130878,
},
["Invocar paracaídas de El Abrasacielos"] = {
130883,
},
["Summon Barricade Missile Bunny 5"] = {
130884,
},
["Summon Barricade Missile Bunny 6"] = {
130885,
},
["Trigger Barricade Missile Bunnies 5-6"] = {
130886,
},
["Summon Barricade Explode Bunny 3"] = {
130887,
},
["Yak furioso"] = {
130895,
},
["Deflagración vil"] = {
130900,
174422,
174729,
181131,
181132,
181134,
181871,
183868,
186820,
193545,
195884,
200582,
215848,
215849,
217522,
217523,
217524,
217525,
217802,
229056,
230484,
230487,
236566,
238489,
238490,
240381,
241688,
241689,
241690,
241691,
248624,
248626,
249887,
254147,
386609,
389277,
1216572,
},
["Envoy of the Alliance: Ping Stanton"] = {
130901,
},
["Hielo curativo"] = {
130902,
130968,
},
["Envoy of the Alliance: Ping Daniel"] = {
130903,
},
["Envoy of the Alliance: Ping Mishka 01"] = {
130904,
},
["Envoy of the Alliance: Ping Mishka 02"] = {
130905,
},
["Duda persistente"] = {
130906,
130910,
130911,
130912,
259868,
},
["Envoy of the Alliance: Ping Teng 02"] = {
130907,
},
["Envoy of the Alliance: Ping Sunke Khang 02"] = {
130909,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Rechazo"] = {
130925,
149482,
149483,
162318,
1270528,
1270529,
},
["Envoy of the Alliance: Clean Up"] = {
130927,
},
["Revoloteo"] = {
130928,
130930,
130931,
130934,
},
["Sumersión de calabaza"] = {
130929,
130932,
},
["Demoler demoledores"] = {
130933,
133089,
},
["Teletransporte de portal demoníaco"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["Gunship Crash Movie"] = {
130937,
},
["Zarzas"] = {
130939,
203953,
203958,
213709,
1258177,
1258178,
1258179,
1258180,
1285733,
1322044,
1322045,
1322046,
1322047,
1330193,
},
["vuelo"] = {
130941,
},
["Wrathion's Spellcast 02"] = {
130942,
},
["Deselección propia"] = {
130949,
},
["Wrathion's Spellcast 03"] = {
130950,
},
["Invocar nave de guerra de la Alianza"] = {
130951,
},
["Paracaídas de El Abrasacielos"] = {
130952,
185004,
186356,
},
["Cambio de fase de Ga'trul"] = {
130954,
},
["General Nazgrim Trigger 1"] = {
130959,
},
["Rappelling Rope"] = {
130960,
},
["Summon Alliance Gunship - Exit"] = {
130961,
},
["Hijo de Galeón"] = {
130965,
},
["Dispel 2"] = {
130967,
},
["Rappelling Rope Aura"] = {
130970,
131992,
},
["Proyectil de pólvora"] = {
130973,
130994,
},
["Sha Ground Effect 1"] = {
130974,
},
["Mures durmientes"] = {
130979,
130983,
},
["Cochino feliz"] = {
130984,
},
["Piggy Eat"] = {
130986,
},
["Cochino durmiente"] = {
130990,
},
["Doren Kill Credit"] = {
130992,
},
["Ping Doren"] = {
130993,
},
["Summon Gunship Turret, Left"] = {
130996,
},
["Summon Gunship Turret, Middle"] = {
130997,
},
["Summon Gunship Turret, Right"] = {
130998,
},
["Summon Nazgrim (MASTER)"] = {
131001,
},
["Invocar a Zin"] = {
131006,
},
["Cambio de fase de Konk"] = {
131008,
},
["Spider Egg Cosmetic"] = {
131009,
},
["Zarcillos de sha"] = {
131011,
131012,
},
["Egg Sac Splat"] = {
131013,
},
["Cut Scene - Naval Finale"] = {
131014,
},
["Gyrocopter Anim Set, MountFlightRun"] = {
131017,
},
["Gyrocopter Anim Set, MountFlightBackwards"] = {
131018,
},
["Gyrocopter Anim Set, CustomSpell01"] = {
131019,
},
["Gyrocopter Anim Set, Takeoff + MountFlightRun"] = {
131020,
},
["Prematuro"] = {
131021,
},
["Invocar prole Vibratela"] = {
131023,
},
["Gyrocopter Anim Set, Ground"] = {
131025,
},
["Espinas del sha"] = {
131031,
131032,
},
["Toxina Vibratela"] = {
131033,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Colmillos de ceniza"] = {
131036,
},
["Tentáculos del vacío"] = {
131037,
131038,
131039,
189421,
},
["Permanent Feign Death (Blood Pool and Flies)"] = {
131041,
407677,
},
["Gong de desafío"] = {
131042,
},
["Embate atronador"] = {
131043,
139379,
289937,
369703,
},
["Carga del sha"] = {
131044,
},
["Player Farm - Harvest Rep"] = {
131047,
},
["Monk Ring"] = {
131048,
},
["Activador de gong"] = {
131049,
131050,
},
["Encender el blandón firme"] = {
131051,
},
["Marca de Korven"] = {
131052,
},
["The Mission Scene - JF"] = {
131057,
},
["The Mission Scene End"] = {
131059,
},
["Crear arado maestro"] = {
131060,
},
["Carry Pandaren Cannon State"] = {
131062,
},
["Sujetando pulverizador de insectos añoso"] = {
131063,
},
["Sujetando regadera"] = {
131064,
163424,
},
["Sujetando arado"] = {
131065,
},
["Puñetazo de forzudo"] = {
131066,
313795,
339926,
352322,
},
["Inyectar toxina"] = {
131067,
131068,
},
["Invocar ataque aéreo"] = {
131071,
131072,
448017,
},
["Feral Spirit Mastery Effect"] = {
131073,
},
["Ataque de girocóptero"] = {
131074,
131075,
},
["Sujetando sombrilla"] = {
131076,
},
["Detección de espíritu"] = {
131082,
},
["Corrosión de ámbar"] = {
131085,
},
["Lanzar semillas de moruja"] = {
131093,
},
["Lanzar semillas de calabacín de jade"] = {
131094,
},
["Lanzar semillas de melón a rayas"] = {
131095,
},
["Duda aplastante"] = {
131097,
131098,
282432,
282437,
287762,
322262,
327474,
336581,
1271463,
},
["Invocar al maestro buey"] = {
131102,
},
["Duda reptadora"] = {
131105,
131106,
131107,
},
["Mordedura de tiburón"] = {
131109,
142293,
223968,
268623,
268624,
},
["[DNT] Shark Attack"] = {
131111,
},
["Golpe con barril"] = {
131124,
},
["Burbuja de cerveza"] = {
131127,
131143,
131157,
},
["Cosmetic - Parachute Back-Pack"] = {
131129,
},
["Recuperación de mascota"] = {
131132,
},
["Chen lleva un barril"] = {
131144,
},
["Presa sangrienta"] = {
131145,
},
["Sanguinario"] = {
131147,
135544,
141851,
148655,
173414,
256313,
256315,
311343,
445406,
445407,
445419,
445452,
445909,
445916,
471186,
1285600,
1320602,
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["Enloquecido por la sangre"] = {
131150,
},
["Marca del guepardo"] = {
131151,
},
["Glifo de El guepardo"] = {
131152,
},
["Palo para pinchar"] = {
131154,
},
["Mount Pole Dummy"] = {
131158,
},
["Muerte instantánea de Burbuja de cerveza"] = {
131161,
},
["Llamada aterradora"] = {
131164,
131167,
387391,
387392,
387393,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["Espantapájaros pandaren"] = {
131171,
},
["Veneno de Aterraescamas"] = {
131173,
},
["Fuerza aterradora"] = {
131174,
},
["Pandaren Scarecrow - Crow"] = {
131178,
},
["Announce Akkokoz Spawn"] = {
131179,
},
["Announce Shoxtik Spawn"] = {
131180,
},
["Announce Terror Spawn"] = {
131181,
},
["Fragmentos de ámbar"] = {
131182,
131183,
131184,
131185,
131186,
},
["Eliminar cultivo"] = {
131187,
},
["Sujetando pala"] = {
131188,
},
["Ship Explosion 4"] = {
131189,
},
["Airship Crash 1"] = {
131192,
},
["Summon Doren's Gyrocopter"] = {
131194,
},
["Crear pala abollada"] = {
131195,
},
["Invocar a Malik"] = {
131196,
131427,
},
["Invocar a Zor'lok"] = {
131197,
},
["Aullido de la madre del cubil"] = {
131199,
},
["Fuegos artificiales de flores de jade"] = {
131200,
131258,
146649,
},
["Grito de Zor'lok"] = {
131201,
},
["Senda del Dragón de Jade"] = {
131204,
},
["Senda de la Cerveza Negra"] = {
131205,
},
["Senda del Shadopan"] = {
131206,
},
["Fuego cosmético"] = {
131207,
},
["Afligido"] = {
131208,
321859,
},
["Fuegos artificiales de flores de otoño"] = {
131210,
131256,
146651,
},
["Engranaje de manitas ostentoso"] = {
131211,
},
["Engranaje de manitas fracturado"] = {
131212,
},
["Engranaje de manitas preciso"] = {
131213,
},
["Engranaje de manitas rápido"] = {
131214,
},
["Engranaje de manitas rígido"] = {
131215,
},
["Engranaje de manitas liso"] = {
131216,
},
["Engranaje de manitas chispeante"] = {
131217,
},
["Engranaje de manitas sutil"] = {
131218,
},
["Teletransporte zen"] = {
131220,
},
["Zen"] = {
131221,
},
["Senda del Rey Mogu"] = {
131222,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Senda del Sol Poniente"] = {
131225,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["Senda del Buey Negro"] = {
131228,
},
["Senda de la Mitra Escarlata"] = {
131229,
},
["Recoger agua milenaria"] = {
131230,
},
["Senda del Filo Escarlata"] = {
131231,
},
["Senda del Nigromante"] = {
131232,
},
["Ensombrecido"] = {
131233,
449682,
461890,
469970,
1257880,
},
["Hacia las sombras"] = {
131235,
176519,
176521,
176522,
183666,
183789,
197414,
245856,
245864,
245871,
422965,
},
["Invocar a Kil'ruk"] = {
131236,
},
["Runty Visual: Jade Squash"] = {
131237,
},
["Runty Visual: Enigma Seed"] = {
131238,
},
["Runty Visual: Magebulb"] = {
131239,
},
["Runty Visual: Raptorleaf"] = {
131240,
},
["Runty Visual: Snakeroot"] = {
131242,
},
["Runty Visual: Songbell"] = {
131243,
},
["Runty Visual: Windshear Cactus"] = {
131244,
},
["Senda del contendiente"] = {
131245,
131246,
131247,
131248,
131249,
131250,
131251,
131252,
131253,
},
["Canal de flor de jade"] = {
131254,
},
["Llamar a obreros"] = {
131257,
},
["Salto desde las Sombras"] = {
131266,
131271,
131276,
},
["Enjambre de bichos"] = {
131272,
131273,
131274,
131275,
},
["Summon Gina Mudclaw"] = {
131280,
},
["Vote 1 Complete"] = {
131281,
},
["Maestro acechador"] = {
131283,
},
["Erupción sónica"] = {
131287,
131290,
131292,
},
["Protección contra la muerte"] = {
131288,
},
["Gyrocopter Bombing Run Doppleganger"] = {
131291,
},
["Player Farm - Criteria Debug - 03 All Wiggling"] = {
131293,
},
["Player Farm - Criteria Debug - 04 All Alluring"] = {
131294,
},
["Player Farm - Criteria Debug - 05 All Smothered"] = {
131295,
},
["Player Farm - Criteria Debug - 06 All Wild"] = {
131296,
},
["Player Farm - Criteria Debug - 07 All Runty"] = {
131297,
},
["Player Farm - Criteria Debug - 08 All Tangled"] = {
131298,
},
["Player Farm - Criteria Debug - 09 All Bursting"] = {
131299,
},
["Player Farm - Criteria Debug - 10 All Growing"] = {
131300,
},
["Player Farm - Criteria Debug - 11 All Ripe"] = {
131301,
},
["Player Farm - Criteria Debug - 12 All Plump"] = {
131302,
},
["Monk Quest Invis (TEST)"] = {
131304,
},
["Player Farm - Criteria Debug - 00 All Tilled Soil"] = {
131305,
},
["Summon Debug Mob"] = {
131306,
},
["Minichuche mágica"] = {
131307,
},
["Lleno de duda"] = {
131308,
131812,
},
["Salpicadura de cerveza"] = {
131309,
},
["Escupir agua"] = {
131315,
},
["Cerveza derramada"] = {
131316,
},
["Fuegos artificiales de la Alianza"] = {
131317,
171072,
},
["Fuegos artificiales de la Horda"] = {
131318,
171073,
},
["Potenciar filos"] = {
131320,
},
["Vote 3 Complete"] = {
131323,
},
["Desenterrar cadáver"] = {
131325,
},
["Mur cazado"] = {
131327,
},
["Halcón de la llanura cazado"] = {
131328,
},
["Picocuerno cazado"] = {
131330,
},
["Summon Nana Mudclaw"] = {
131332,
},
["Vote 4 Complete"] = {
131334,
},
["Poción de fuego de Xaril"] = {
131337,
131340,
},
["Brawl Sound - Alliance, Fight (DNT)"] = {
131338,
},
["Jirones de tela"] = {
131339,
},
["Priorities - Update Phases/Flag Tracking"] = {
131341,
},
["Priorities - Update Phases/Un-Flag Tracking"] = {
131342,
},
["Poción de sanación de Xaril"] = {
131343,
131344,
},
["Meet the Mayor Credit"] = {
131345,
},
["Mano del Manipulador"] = {
131346,
},
["Deslizamiento"] = {
131347,
196353,
197130,
197154,
220444,
230255,
257023,
},
["Congealed Terror Visual"] = {
131348,
},
["Vote 5 Complete"] = {
131349,
},
["Vote 6 Complete"] = {
131351,
},
["Fuegos artificiales de Pandaria"] = {
131353,
},
["Airship Crash 2"] = {
131354,
},
["Tanglevine Dust"] = {
131355,
},
["Terror coagulado"] = {
131356,
},
["Invocar a Kai-Lin"] = {
131357,
},
["Airship Crash 3"] = {
131358,
},
["General Trigger 7 to Gi-Oh"] = {
131362,
},
["Force General Trigger 7 to Gi-Oh"] = {
131363,
},
["Invocar a guía"] = {
131365,
},
["Iniciar viaje"] = {
131367,
},
["Invocar a Gina"] = {
131373,
},
["Invocar a Nana"] = {
131374,
},
["Arremetida por miedo"] = {
131375,
},
["Hora del cuento"] = {
131378,
433172,
441492,
441793,
451240,
},
["Maldición de Ga'trul"] = {
131379,
131380,
},
["Nazgrim Sha Effects"] = {
131382,
},
["Charco de feromonas"] = {
131383,
131384,
},
["Lluvia de feromonas"] = {
131386,
},
["Réplica"] = {
131388,
131389,
131393,
143712,
157853,
164933,
193167,
193171,
210712,
262691,
262772,
262968,
273221,
279475,
329008,
355836,
362025,
369650,
369651,
373500,
386398,
386400,
395667,
395668,
395669,
451759,
1246348,
1260188,
1260190,
1260432,
1273067,
1273077,
1273107,
1273108,
1273110,
1275549,
1275550,
1275551,
1276581,
1276583,
1276584,
1276588,
1276811,
1276812,
1276813,
1276817,
1276824,
1276828,
1276829,
1276830,
1276832,
1276833,
1276834,
1276835,
1283255,
1283920,
1299210,
1310500,
1310501,
1313690,
},
["Condena de Ga'trul"] = {
131391,
131392,
},
["Invocar a Gi-Oh"] = {
131396,
131426,
},
["Invocar a Gi-Oh cerca de Ellie"] = {
131397,
},
["Postura defensiva"] = {
131399,
328970,
},
["World Generic Dismount/Cancel Shapeshift (Self)"] = {
131403,
},
["Polvo de hierbajo obcecado"] = {
131405,
},
["Púa de ámbar"] = {
131407,
131408,
},
["Force Cast - Toss Barrel"] = {
131413,
},
["Encroaching Weed Buddy Aura"] = {
131416,
},
["Priorities - Gi-Oh Holding 1 Keg"] = {
131417,
},
["Priorities - Gi-Oh Holding 3 Kegs"] = {
131418,
},
["Priorities - Gi-Oh Holding 5 Kegs"] = {
131419,
},
["Rappelling Rope Credit"] = {
131423,
},
["Corte hacia abajo"] = {
131424,
},
["CKS Area Trigger Dummy Timer Aura, Self"] = {
131425,
131778,
},
["Odio de Voress'thalik"] = {
131428,
},
["Tormenta de filos"] = {
131429,
131444,
},
["Priorities - Gi-Oh Holding 2 Kegs"] = {
131433,
},
["Priorities - Gi-Oh Holding 4 Kegs"] = {
131434,
},
["Priorities - Gi-Oh Holding 6 Kegs"] = {
131435,
},
["Ship 1 Explosive Check Stacker"] = {
131439,
},
["Ship 2 Explosive Check Stacker"] = {
131443,
},
["Energías viles"] = {
131446,
},
["Tormenta vil"] = {
131447,
181862,
181863,
187086,
206363,
206558,
206564,
216038,
216039,
216720,
217810,
221078,
221079,
221080,
221081,
231915,
231917,
242985,
442949,
1262250,
1262252,
1264106,
1264110,
},
["Abandon \"Priorities\" Clean Up"] = {
131449,
},
["Recoger muestras de néctar"] = {
131450,
},
["The Final Blow: General Trigger to Actors"] = {
131454,
},
["The Final Blow: General Trigger Convo Bunny"] = {
131456,
},
["Priorities - Gi-Oh - Idle Chatter"] = {
131457,
},
["Invocar lirio de marisma"] = {
131461,
},
["Sujetando diana de arquería"] = {
131462,
},
["Priorities - Completion Trigger"] = {
131463,
},
["Punta de escudo de hierro fantasma"] = {
131464,
131465,
131928,
},
["Ping Honeydew Village Actors"] = {
131466,
},
["Ping Taran Zhu Completion Event"] = {
131470,
},
["Capper Boss Jump"] = {
131472,
},
["Restalla el látigo"] = {
131485,
183751,
},
["Tentando"] = {
131486,
187725,
},
["M.A.P.S."] = {
131493,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Pink Bow Cosmetic"] = {
131495,
},
["Saltar al muro"] = {
131496,
131497,
},
["Delora Lionheart Healing Phase Ping Area Trigger"] = {
131501,
},
["Korga Strongmane Healing Phase Ping Area Trigger"] = {
131502,
},
["Oración del agua"] = {
131503,
143860,
},
["Fearless Enabler"] = {
131504,
},
["Turtle Rumble"] = {
131505,
},
["Shavaexplosión"] = {
131506,
},
["Intentar montar sobre vehículo"] = {
131507,
},
["Destierro sin control"] = {
131510,
},
["Pica como abeja"] = {
131511,
},
["Debug Mine Cart Speed"] = {
131518,
},
["Estado del sueño dorado"] = {
131519,
},
["Poción de velocidad loca"] = {
131520,
},
["Ashyo's Vision: Summon Golden Dream Visual Bunny"] = {
131525,
},
["Alliance Insignia Visual"] = {
131527,
},
["Horde Insignia Visual"] = {
131528,
},
["Sha Shooter Spawn [DNT]"] = {
131531,
},
["Ráfaga de ventanas"] = {
131533,
},
["Airship Crash 1b"] = {
131535,
},
["Item - Druid PvP Set Balance 4P Bonus"] = {
131536,
},
["Item - Druid PvP Set Feral 4P Bonus"] = {
131537,
},
["The Golden Dream: Ping Yan 01"] = {
131539,
},
["The Golden Dream: Ping Yan 02"] = {
131540,
},
["The Golden Dream: Ping Yan 03"] = {
131541,
},
["Atracción incesante"] = {
131542,
131547,
136410,
},
["Orbe helado"] = {
131543,
},
["Fragmentos helados"] = {
131545,
131546,
375876,
375877,
375878,
380179,
},
["Tormenta de truenos mejorada"] = {
131549,
},
["Invocar orbes helados"] = {
131550,
},
["Invocar orbe helado"] = {
131551,
131552,
},
["Rayo"] = {
131553,
387125,
397740,
399507,
399605,
401173,
406466,
411550,
430013,
430038,
437717,
437719,
437730,
437743,
455094,
462399,
462763,
472742,
1252127,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["Arma de llamas de Escarcha"] = {
131554,
},
["Égida del caminaespíritus"] = {
131557,
131558,
378077,
378078,
},
["Columna de hielo"] = {
131559,
},
["Picadora"] = {
131560,
131568,
131569,
131571,
131585,
395499,
},
["Disipación de té de maná"] = {
131561,
},
["Bonus de alcance de Puños de furia"] = {
131562,
},
["Kit de manitas"] = {
131563,
},
["Intensidad Arcana"] = {
131564,
142978,
},
["Lanzar cuchillo envenenado"] = {
131565,
},
["Item - Priest PvP Set Discipline/Holy 4P Bonus"] = {
131566,
},
["Invocar a asaltante de granjas Kunzen"] = {
131573,
},
["Hacha de Nazgrim"] = {
131579,
},
["Collar de valvas"] = {
131582,
},
["Invocar al Señor de la tenaza"] = {
131583,
},
["Become Tapped by Target (1 dmg) - Current Target"] = {
131586,
},
["Don de las profundidades"] = {
131587,
},
["Sha Twist[DNT]"] = {
131588,
},
["Picadura"] = {
131589,
143376,
143377,
144276,
144277,
167119,
259408,
260635,
261886,
267545,
270828,
275080,
275171,
316360,
},
["Espíritu de agua pandaren"] = {
131590,
},
["Corazón de río"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["Frenesí inducido por el sha"] = {
131601,
131602,
},
["Erupción de ámbar"] = {
131614,
131620,
131622,
276871,
276930,
276931,
},
["Item - Mage PvP Set 2P Bonus"] = {
131618,
},
["Item - Mage PvP Set 4P Bonus"] = {
131619,
},
["Generic Dummy Aura 2"] = {
131621,
134577,
143823,
},
["Invocar a Doren"] = {
131625,
},
["Escudo cosmético"] = {
131628,
131629,
},
["Tormenta sónica"] = {
131630,
},
["Item - Warlock PvP Set 2P Bonus"] = {
131632,
},
["Item - Paladin PvP Set Retribution 2P Bonus"] = {
131633,
},
["Cruzada"] = {
131634,
384392,
1253598,
},
["Theramore Scene Prevention Aura"] = {
131636,
},
["Lluvia de sha"] = {
131640,
131641,
},
["Force General Trigger to Paratroopers"] = {
131645,
},
["Summon Rogers for Rally Speech"] = {
131647,
},
["Doren Phase Shift"] = {
131648,
},
["Uetzi"] = {
131650,
},
["Nazgrim's Axe - Sheathed"] = {
131651,
},
["Embate con puño"] = {
131652,
136146,
136147,
},
["Corrupción enfocada"] = {
131653,
},
["Juguetón"] = {
131658,
},
["Apuñalamiento brutal"] = {
131661,
131662,
},
["Cambiar banderas"] = {
131663,
},
["Item - Paladin PvP Set Holy 4P Bonus"] = {
131665,
},
["Item - Warrior PvP Set 4P Bonus"] = {
131668,
133277,
},
["Soltar a los perros"] = {
131681,
},
["Rubí primordial"] = {
131686,
},
["Rojo"] = {
131687,
243755,
261129,
309971,
466243,
},
["Jade salvaje"] = {
131688,
},
["Garra espectral"] = {
131689,
},
["Ónice bermellón"] = {
131690,
},
["Amatista imperial"] = {
131691,
},
["Runa de las Sombras"] = {
131696,
163143,
},
["Reeltime Strategy: AICast Tug Line 2"] = {
131713,
},
["Reeltime Strategy: AICast Tug Line 3"] = {
131716,
},
["Reeltime Strategy: AICast Tug Line 4"] = {
131719,
},
["Nova de polvo"] = {
131721,
},
["Reeltime Strategy: Summon Jiao Tentacle"] = {
131722,
},
["Reeltime Strategy: Summon Master Angler Ju Lien"] = {
131723,
},
["Justicia anfibia"] = {
131725,
},
["Tajo corrupto"] = {
131726,
135728,
135807,
181962,
431491,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Odio visceral"] = {
131729,
135776,
},
["Reeltime Strategy: Serpent Rod Missile"] = {
131730,
},
["Golpes a ciegas"] = {
131733,
131734,
},
["Tiempo de reutilización de Corteza de hierro reducido"] = {
131739,
},
["Reeltime Strategy: Ride Jiao Tentacle"] = {
131741,
},
["Golpe venenoso"] = {
131743,
169170,
169171,
169172,
176271,
215319,
259006,
278090,
317443,
443397,
443401,
1287102,
1287116,
1287118,
1287121,
1287122,
1302841,
1302843,
1307185,
},
["Reeltime Strategy: Summon Jiao Spawn 02"] = {
131746,
},
["Reeltime Strategy: Summon Jiao Spawn 03"] = {
131747,
},
["Reeltime Strategy: Summon Jiao Spawn 04"] = {
131748,
},
["Ten Foot Pole Vehicle Visual"] = {
131750,
},
["Psycho Mantid: Summon Tik vs Kree'zot Bunny"] = {
131751,
},
["Psycho Mantid: Ping Kree'zot 01"] = {
131752,
},
["Psycho Mantid: Ping Kree'zot 02"] = {
131753,
},
["Psycho Mantid: Ping Tik 01"] = {
131754,
},
["The Right Tool for the Right Job: General Trigger to Actors"] = {
131756,
},
["Secretos de la piedra"] = {
131759,
},
["Golpe con dos manos"] = {
131762,
},
["Golpe con una mano"] = {
131763,
},
["Presteza felina"] = {
131768,
},
["Bloody Water Cosmetic"] = {
131770,
},
["Solo un platanero"] = {
131775,
},
["Ojo de sierpe"] = {
131776,
},
["Saurok descomunal"] = {
131777,
},
["Teletransportar al jugador a Klaxxi'vess"] = {
131779,
},
["Invocar a Kovok el Destructor"] = {
131780,
},
["Abandon Test Drive"] = {
131782,
},
["Yelmo cervecero"] = {
131785,
},
["The Mariner's Revenge: Ping Soggy 01"] = {
131789,
},
["The Mariner's Revenge: Ping Soggy 02"] = {
131793,
},
["The Mariner's Revenge: Ping Soggy 03"] = {
131794,
},
["The Mariner's Revenge: Ping Soggy 04"] = {
131795,
},
["The Mariner's Revenge: Ping Soggy 05"] = {
131796,
},
["Water Spout Targeting"] = {
131799,
131802,
},
["The Mariner's Revenge: Summon Jiao Actor"] = {
131805,
},
["Lanzar cerveza pandaren"] = {
131806,
},
["Despawn Kovok"] = {
131807,
},
["Fiebre arponera"] = {
131810,
},
["The Mariner's Revenge: Ping Soggy 06 (Completion)"] = {
131811,
},
["Bomba de viento"] = {
131813,
131814,
131830,
131835,
131836,
131842,
},
["The Mariner's Revenge: Jiao Lightning"] = {
131815,
},
["The Mariner's Revenge: Summon Lightning Bunny"] = {
131816,
},
["The Mariner's Revenge: Summon Lightning Bunny 2"] = {
131817,
},
["The Mariner's Revenge: Abandon Boat"] = {
131818,
},
["El brebaje del mono marchoso"] = {
131819,
},
["Barril de cerveza del mono marchoso"] = {
131821,
},
["Mazu's Bounty: Summon Ju Lien"] = {
131822,
},
["Mazu's Bounty: Summon Ka'roz"] = {
131823,
},
["Mazu's Bounty: Completion"] = {
131824,
},
["Mazu's Bounty: Summon Ka'roz Amber"] = {
131825,
},
["Ka'roz Visual State"] = {
131826,
},
["Mazu's Bounty: Get off me, insolent crabs!"] = {
131827,
},
["Explosión de dinamita"] = {
131838,
133215,
279186,
311818,
},
["Paragon Chat Reverse Cast"] = {
131839,
},
["Paragon Chat Ping - Kil'ruk and Ka'roz"] = {
131840,
},
["Paragon Chat - Kil'ruk and Ka'roz"] = {
131841,
},
["Empalado por lanza"] = {
131843,
},
["Empalado por espada"] = {
131846,
},
["Máquina de guerra"] = {
131847,
262231,
262232,
},
["Rowboat Wake"] = {
131850,
},
["Teng Holding 1 Keg"] = {
131855,
},
["Teng Holding 2 Keg"] = {
131856,
},
["Teng Holding 3 Keg"] = {
131857,
},
["Teng Holding 4 Keg"] = {
131858,
},
["Teng Holding 5 Keg"] = {
131859,
},
["Teng Holding 6 Keg"] = {
131860,
},
["Nuke defensivo"] = {
131864,
},
["Pellejo magnífico"] = {
131865,
},
["Invocar girocóptero de Rell"] = {
131866,
},
["Orco que lleva una bala de cañón"] = {
131870,
},
["Paragon Chat: Kil'ruk 01"] = {
131872,
},
["Paragon Chat: Kil'ruk 02"] = {
131873,
},
["Paragon Chat: Ka'roz 01"] = {
131874,
},
["Paragon Chat: GT to Kaz'tik"] = {
131875,
},
["Paragon Chat: GT to Rik'kal"] = {
131876,
},
["Paragon Chat: GT to Skeer"] = {
131877,
},
["Paragon Chat: GT to Xaril"] = {
131878,
},
["Paragon Chat: GT to Hisek"] = {
131879,
},
["Paragon Chat: GT to Korven"] = {
131880,
},
["Paragon Chat: GT to Iyyokuk"] = {
131881,
},
["Fuga detectada"] = {
131882,
},
["Paragon Chat Ping - Rik'kal and Skeer"] = {
131884,
},
["Paragon Chat - Rik'kal and Skeer"] = {
131885,
},
["Paragon Chat Ping - Xaril and Hisek"] = {
131886,
},
["Paragon Chat Ping - Kaz'tik and Korven"] = {
131887,
},
["Paragon Chat Ping - Rik'kal and Kaz'tik"] = {
131888,
},
["Paragon Chat Ping - Skeer and Iyyokuk"] = {
131889,
},
["Ping Saurok"] = {
131892,
},
["Paragon Chat - Xaril and Hisek"] = {
131893,
},
["Golpes sangrientos"] = {
131896,
160222,
},
["Malo"] = {
131899,
},
["Paragon Chat - Kaz'tik and Korven"] = {
131902,
},
["Kearnen's Sniper Rifle"] = {
131904,
},
["Paragon Chat - Rik'kal and Kaz'tik"] = {
131906,
},
["Maloliente"] = {
131909,
328053,
331462,
470373,
470376,
1218064,
},
["Bravo"] = {
131911,
},
["Malo y furioso"] = {
131913,
},
["Bravo y maloliente"] = {
131914,
},
["Furioso y bravo"] = {
131917,
},
["Malo y maloliente"] = {
131918,
},
["Malo, maloliente, furioso y bravo"] = {
131920,
},
["Paragon Chat - Skeer and Iyyokuk"] = {
131921,
},
["Castigado"] = {
131924,
331515,
},
["[DNT] Shado-pan Jump"] = {
131927,
131937,
131938,
131939,
},
["Puntos de valor +20"] = {
131933,
},
["Puntos de valor +10"] = {
131935,
},
["Puntos de valor +5"] = {
131936,
},
["Pegote de baba pegajosa"] = {
131940,
131941,
},
["Waterspeaker Staff Visual"] = {
131943,
},
["Alliance Intro Cannonfire"] = {
131945,
},
["Force Cast - Dummy to Rocks"] = {
131953,
},
["The Dissector Wakens: Summon Rik'kal"] = {
131958,
},
["The Dissector Wakens: Boss Whisper 1"] = {
131959,
},
["Trigger Force Cast - Summon Kaz'tik"] = {
131964,
},
["Force Cast - Summon Kaz'tik"] = {
131965,
},
["Kaz'tik Summon Kovok Trigger"] = {
131967,
},
["Force Cast - Summon Kovok - Feed or Be Eaten"] = {
131969,
},
["Gracia del viento"] = {
131970,
131971,
131972,
382516,
382821,
414607,
414609,
414610,
414614,
414615,
414619,
414627,
},
["Teleport Player to Ji"] = {
131974,
},
["Activador de teletransporte"] = {
131975,
},
["Ally/Horde Argument Trigger Aura"] = {
131983,
},
["Escupir telaraña"] = {
131986,
},
["Summon Feast Visual"] = {
131989,
},
["Canto sanador del cantor"] = {
131990,
},
["Eliminar beneficios"] = {
131997,
338327,
},
["Paliza terrible"] = {
132000,
132007,
},
["Generic Area Trigger Aura"] = {
132001,
},
["Fiery Explosion w/ Projectile"] = {
132002,
133844,
},
["Autoenraizarse"] = {
132014,
},
["Impulso del viento"] = {
132019,
235019,
235021,
288329,
288391,
390421,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["Dragón nimbo rubí tronador"] = {
132036,
},
["General Trigger 3 to Raccoon"] = {
132038,
},
["Force General Trigger 3 to Raccoon"] = {
132039,
},
["Cancel Lordaeron Cutscene"] = {
132043,
},
["Growing Kovok - 5%"] = {
132049,
},
["Growing Kovok - 10%"] = {
132050,
},
["Growing Kovok - 15%"] = {
132051,
},
["Growing Kovok - 20%"] = {
132052,
},
["Growing Kovok - 25%"] = {
132053,
},
["Growing Kovok - 30%"] = {
132054,
},
["Jump to Combat Spot 02"] = {
132055,
},
["Player Farm - Horde Phase Cast"] = {
132056,
},
["Qobi's Axe Aura DNT"] = {
132057,
},
["Player Farm - Horde Phase 0"] = {
132058,
},
["Player Farm - Horde Phase 1"] = {
132059,
},
["Player Farm - Horde Phase 2"] = {
132060,
},
["Kovok Jump Charge"] = {
132062,
},
["Player Farm - Horde Phase 3"] = {
132063,
},
["Player Farm - Horde Phase 4"] = {
132064,
},
["Player Farm - Horde Phase 5"] = {
132065,
},
["Player Farm - Horde Phase 6"] = {
132066,
},
["Player Farm - Horde Phase 7"] = {
132067,
},
["Player Farm - Horde Phase 8"] = {
132068,
},
["Player Farm - Horde Phase 9"] = {
132069,
},
["Player Farm - Horde Phase 10"] = {
132070,
},
["Player Farm - Horde Phase 11"] = {
132071,
},
["Player Farm - Horde Phase 12"] = {
132072,
},
["Player Farm - Horde Phase 13"] = {
132073,
},
["Player Farm - Horde Phase 14"] = {
132074,
},
["Player Farm - Horde Phase 15"] = {
132075,
},
["Player Farm - Alliance Phase 0"] = {
132076,
},
["Player Farm - Alliance Phase 1"] = {
132077,
},
["Player Farm - Alliance Phase 2"] = {
132078,
},
["Player Farm - Alliance Phase 3"] = {
132079,
},
["Player Farm - Alliance Phase 4"] = {
132080,
},
["Player Farm - Alliance Phase 5"] = {
132081,
},
["Player Farm - Alliance Phase 6"] = {
132082,
},
["Player Farm - Alliance Phase 7"] = {
132083,
},
["Player Farm - Alliance Phase 8"] = {
132084,
},
["Player Farm - Alliance Phase 9"] = {
132085,
},
["Player Farm - Alliance Phase 10"] = {
132086,
},
["Player Farm - Alliance Phase 11"] = {
132087,
},
["Player Farm - Alliance Phase 12"] = {
132088,
},
["Player Farm - Alliance Phase 13"] = {
132089,
},
["Player Farm - Alliance Phase 14"] = {
132090,
},
["Player Farm - Alliance Phase 15"] = {
132091,
},
["Player Farm - Alliance Phase Cast"] = {
132092,
},
["Desesperación coagulada"] = {
132093,
},
["Congealed Despair Visual"] = {
132094,
},
["Llorando desesperadamente"] = {
132095,
},
["Silent Assassin - Tracking Aura"] = {
132097,
},
["Salida del cobarde"] = {
132098,
},
["Silent Assassin - Forcecast Tracking Aura"] = {
132100,
},
["Silent Assassin Credit"] = {
132101,
},
["Escudado"] = {
132103,
133249,
298013,
368860,
406304,
412754,
433412,
434396,
435443,
435584,
1250061,
1312578,
},
["Zone Restriction - Redridge"] = {
132108,
},
["Silent Assassin - Tracking Aura - Credit Ready"] = {
132110,
},
["Recuperar libro"] = {
132111,
},
["[DNT] Clear .EchoLocation on my creator"] = {
132112,
},
["Adjunct Sha Spawn Visual"] = {
132114,
},
["Silent Assassin"] = {
132115,
},
["Fénix pandaren cinéreo"] = {
132117,
},
["Fénix pandaren esmeralda"] = {
132118,
},
["Fénix pandaren violeta"] = {
132119,
},
["Jump to Combat Spot 01"] = {
132121,
},
["Jump to Combat Spot 03"] = {
132122,
},
["The Rumpus: Count Combatants"] = {
132126,
},
["The Debriefing 01: Credit"] = {
132159,
},
["Generic - Despawn Guardian when Aura Removed from Demon Creator"] = {
132160,
},
["Summon Zin'Jun - Area Aura"] = {
132161,
},
["Abandon - Clean Up All Spawns"] = {
132166,
},
["Airship Crash 1c"] = {
132170,
},
["Feng the Accursed Loot"] = {
132171,
},
["Gara'jal the Spiritbinder Loot"] = {
132172,
},
["Spirit Kings Loot"] = {
132173,
},
["Elegon Loot"] = {
132174,
},
["Will of the Emperor Loot"] = {
132175,
},
["Imperial Vizier Zor'lok Loot"] = {
132176,
},
["Blade Lord Tayak Loot"] = {
132177,
},
["Garalon Loot"] = {
132178,
},
["Wind Lord Mel'jarak Loot"] = {
132179,
},
["Amber-Shaper Un'sok Loot"] = {
132180,
},
["Grand Empress Shek'zeer Loot"] = {
132181,
},
["Protectors of the Endless Loot"] = {
132182,
},
["Tsulong Loot"] = {
132183,
},
["Lei Shi Loot"] = {
132184,
},
["Sha of Fear Loot"] = {
132185,
},
["Protectors of the Endless (Elite) Loot"] = {
132186,
},
["Sha of Anger Loot"] = {
132187,
132336,
},
["Galleon Loot"] = {
132188,
132335,
},
["Feng the Accursed Bonus"] = {
132189,
},
["Gara'jal the Spiritbinder Bonus"] = {
132190,
},
["Spirit Kings Bonus"] = {
132191,
},
["Elegon Bonus"] = {
132192,
},
["Will of the Emperor Bonus"] = {
132193,
},
["Imperial Vizier Zor'lok Bonus"] = {
132194,
},
["Blade Lord Tay'ak Bonus"] = {
132195,
},
["Garalon Bonus"] = {
132196,
},
["Wind Lord Mel'jarak Bonus"] = {
132197,
},
["Amber-Shaper Un'sok Bonus"] = {
132198,
},
["Grand Empress Shek'zeer Bonus"] = {
132199,
},
["Protectors of the Endless Bonus"] = {
132200,
},
["Tsulong Bonus"] = {
132201,
},
["Lei Shi Bonus"] = {
132202,
},
["Sha of Fear Bonus"] = {
132203,
},
["Protectors of the Endless (Elite) Bonus"] = {
132204,
},
["Sha of Anger Bonus"] = {
132205,
},
["Galleon Bonus"] = {
132206,
},
["Airship Crash 1e (aura)"] = {
132207,
},
["Visual Effect: Tree of Life"] = {
132213,
},
["Lorewalker Cho riding Cloud Despawn Ping"] = {
132216,
},
["Ping Zouchin Village Actors"] = {
132217,
},
["A Hit!"] = {
132219,
},
["FX_Uni_Zeppelin_Propeller_Blades_Loop"] = {
132221,
},
["Energías desestabilizadoras"] = {
132222,
},
["FX_AllianceGunship_Idle_Main_Loop"] = {
132223,
},
["FX_Hordegunship_Idle_Loop"] = {
132224,
},
["Desestabilizado"] = {
132226,
369631,
369632,
1219731,
1245292,
1264427,
1264431,
1265412,
},
["Ahogado"] = {
132230,
154010,
204773,
204774,
262262,
264427,
303200,
428171,
1292151,
},
["Kypari Zar Sonar Tower"] = {
132231,
},
["Haz de foco empíreo"] = {
132234,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["Crear clorofila viscosa"] = {
132251,
},
["Foco vinculado"] = {
132257,
132258,
},
["Cancel Scene"] = {
132261,
191991,
},
["Paragon 09-  Force Cast Summon"] = {
132262,
},
["Desintegración"] = {
132275,
146406,
166002,
187893,
207256,
212497,
231255,
231257,
250443,
254353,
281238,
281327,
285060,
352833,
376852,
1248123,
1251649,
},
["Reliquia de Guo-Lai"] = {
132278,
},
["Reliquia del Rey del Trueno"] = {
132279,
},
["Teletransporte Alianza"] = {
132290,
},
["Inversión: Quemadura de las Sombras"] = {
132292,
132296,
},
["Inversión: Latigazo de relámpagos"] = {
132293,
132297,
},
["Inversión: Choque Arcano"] = {
132294,
132298,
},
["Dummy Nothing"] = {
132304,
132394,
132395,
132396,
132397,
132398,
},
["Old Age and Treachery: Ping Soggy 01"] = {
132309,
},
["Old Age and Treachery: Ping Soggy 02"] = {
132310,
},
["Old Age and Treachery: Ping Soggy 03"] = {
132311,
},
["Old Age and Treachery: Ping Soggy 04"] = {
132312,
},
["Old Age and Treachery: Ping Soggy 05"] = {
132313,
},
["Old Age and Treachery: Ping Soggy 06"] = {
132314,
},
["Old Age and Treachery: Ping Soggy 07"] = {
132315,
},
["Old Age and Treachery: Ping Soggy 08"] = {
132316,
},
["Old Age And Treachery: Completion Event"] = {
132317,
},
["Old Age and Treachery: Ping Soggy 09"] = {
132318,
},
["Old Age and Treachery: Ping Soggy 10"] = {
132320,
},
["Old Age and Treachery: Soggy Reading"] = {
132325,
},
["Cheer Up Yi-Mo Abandon"] = {
132326,
},
["Cancel Ashyo Invis Aura + Trigger Summon"] = {
132330,
},
["Bota, bota"] = {
132332,
},
["Cancel Ashyo Invis Aura + Trigger Summon (Vision)"] = {
132333,
},
["Sha Can Awe - Abandon Clean Up"] = {
132337,
},
["Player Farm - Alluring Crop Reset"] = {
132340,
},
["Player Farm - Alluring Crop Reset Script Cast"] = {
132341,
},
["Player Farm - Wiggling Crop Reset"] = {
132343,
},
["Player Farm - Wiggling Crop Reset Script Cast"] = {
132344,
},
["Intelecto aumentado 500"] = {
132346,
},
["Fuerza aumentada 500"] = {
132348,
},
["Agilidad aumentada 500"] = {
132349,
},
["FX_JF_SquadronBunny_Flavor"] = {
132350,
},
["Create Scrutiny Replacement"] = {
132351,
},
["Player Farm - Occupied Soil Reset"] = {
132352,
},
["Player Farm - Occupied Soil Reset Script Cast"] = {
132353,
},
["GO_TU_River_Blood_Loop"] = {
132373,
},
["GO_PA_TurtleShrine_01_Spell2_FireLoop"] = {
132376,
},
["GO_PA_TurtleShrine_01_Spell6_EarthLoop"] = {
132377,
},
["GO_PA_TurtleShrine_01_Spell8_AirLoop"] = {
132378,
},
["Cosmetic - Emote Death (Only Seen By Target)"] = {
132381,
},
["Gates of Grim Batol Quest Flagging, Alliance"] = {
132385,
},
["Clear Visit with Lorewalker Cho Quest [INTERNAL ONLY]"] = {
132386,
},
["Cleansing Breath [Do Not Translate]"] = {
132387,
},
["Dream Brew Scene"] = {
132401,
},
["Force Player to Enter Dream Cutscene [INTERNAL ONLY]"] = {
132426,
},
["What's Mined Is Yours: Summon Foreman Mann Actor"] = {
132427,
},
["Kill Credit to Demon Creator"] = {
132447,
132448,
132449,
132450,
155480,
},
["Canto del laúd solar"] = {
132452,
},
["Reverse Cast Ride Seat 3 (DEMON CREATOR)[INTERNAL ONLY]"] = {
132470,
},
["Lanzar balón de rugby"] = {
132480,
},
["Devolver balón de rugby"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["Dar patada al balón de fútbol"] = {
132563,
1221338,
},
["Devolver balón de fútbol"] = {
132564,
},
["Tocar silbato de la Luna Negra"] = {
132568,
},
["Polilla imperial"] = {
132574,
},
["Invocar a Niuzao, el Buey Negro"] = {
132578,
196729,
331642,
358520,
395267,
},
["Capullo de gusano de seda"] = {
132579,
},
["Gusano de seda imperial"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Maligno de las Sha-mbras"] = {
132602,
},
["The Dissector Wakens: Rik'kal Guardian Aura"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["Portal: Valle de la Flor Eterna"] = {
132620,
132622,
132624,
132626,
},
["Teletransporte a: Valle de la Flor Eterna"] = {
132621,
132627,
},
["Efecto de portal: Valle de la Flor Eterna"] = {
132623,
132625,
},
["Teletransportado adentro"] = {
132629,
193869,
},
["Swarmling Anim Override"] = {
132631,
},
["Teletransportarse fuera"] = {
132632,
142193,
198022,
245039,
248640,
},
["En la arena (pelea)"] = {
132633,
},
["En cola para una pelea"] = {
132639,
},
["Announcer Control Aura"] = {
132640,
134727,
},
["Reset Forest Hozen to Hated"] = {
132645,
},
["Player Farm - 3am Update"] = {
132654,
},
["Aluvión de relámpagos"] = {
132673,
},
["Escudo de isla"] = {
132675,
},
["Girocóptero estrellado"] = {
132678,
},
["Haz de escudo"] = {
132685,
132692,
151699,
241023,
265153,
},
["Fracasar logro"] = {
132688,
139052,
},
["Fruta podrida"] = {
132689,
132690,
},
["Llevar cajón"] = {
132693,
145619,
163078,
163941,
163958,
169187,
178039,
178182,
184665,
185340,
193394,
229996,
237691,
244105,
249661,
261745,
262247,
262249,
263903,
263908,
264938,
268463,
268843,
268850,
268945,
284050,
287319,
299076,
306707,
308208,
312431,
317395,
319519,
319990,
333495,
453999,
460124,
472744,
1227920,
1237805,
1247899,
1257167,
1303820,
},
["9º aniversario de WoW"] = {
132700,
},
["Charco de petróleo"] = {
132701,
295177,
},
["Resbalar en aceite"] = {
132702,
},
["Invocar niebla condensada"] = {
132703,
},
["Horror espeluznante"] = {
132704,
},
["Cólera de Ogudei"] = {
132710,
},
["HaT Bot Combo Point Generator"] = {
132713,
},
["HaT Bot Trigger Buff Spell"] = {
132716,
},
["Reverse Cast Growing Aura"] = {
132727,
},
["Invocar petróleo"] = {
132733,
},
["Orbe de sanación"] = {
132742,
132744,
139249,
141688,
274151,
354341,
354343,
354344,
354347,
354348,
1241959,
1241961,
1241964,
1241969,
},
["Rito antiguo"] = {
132753,
},
["Cachorro espectral"] = {
132759,
},
["Prole de la Luna Negra"] = {
132762,
132783,
132784,
},
["Yunque de herrero"] = {
132772,
132774,
},
["Hojas afiladas"] = {
132775,
272911,
272913,
272916,
383341,
},
["Summon Rope Swing"] = {
132776,
132822,
132823,
132949,
132968,
132969,
141133,
142852,
142853,
142854,
142886,
142887,
142888,
},
["Alebrilla de la Luna Negra"] = {
132785,
},
["Abordar"] = {
132786,
234955,
260046,
269221,
273850,
277194,
283196,
286328,
289785,
},
["Summon Net Climber"] = {
132787,
},
["Mezcla especial"] = {
132790,
},
["Cazatesoros"] = {
132791,
},
["¡Cañón!"] = {
132808,
},
["Lanzamiento de cañón"] = {
132811,
132814,
141812,
142450,
142451,
142452,
142464,
256446,
256447,
},
["Invocar lobo presto"] = {
132813,
},
["Llevar suministros."] = {
132816,
},
["Interrupt Passenger 1"] = {
132819,
},
["Golpe de Balancear cuerda"] = {
132824,
},
["Salto de Balancear cuerda"] = {
132825,
},
["Invocar a Ogudei"] = {
132826,
},
["Invocar bote de remos"] = {
132828,
217902,
284776,
},
["Antorcha de cañonero"] = {
132830,
132831,
},
["Goblin Drop Pod"] = {
132933,
},
["Goblin Drop Pod Landed"] = {
132934,
},
["Three Quarter Circle Area Trigger"] = {
132937,
},
["Capa y espada"] = {
132941,
132942,
141438,
},
["Invocar loro"] = {
132944,
},
["Goblin Drill Boss Aura"] = {
132945,
},
["Sword in Mouth"] = {
132948,
},
["Reinicio de tiempos de reutilización"] = {
132953,
134001,
138997,
138998,
417703,
},
["Carcaj de picos de minero"] = {
132954,
},
["Pozo de antigravedad"] = {
132970,
},
["Sail Fire"] = {
132973,
},
["Vaciar"] = {
132976,
},
["Cebando"] = {
132977,
},
["Accuracy Falloff"] = {
132978,
132979,
},
["¡Bomba!"] = {
132991,
132993,
133923,
133925,
208004,
208006,
412273,
412274,
},
["Invocar bomba de gas"] = {
132992,
},
["Cañones de Punto de Dominio"] = {
132994,
},
["Desplegar tropas"] = {
132997,
},
["Bomba pegajosa"] = {
132998,
132999,
141674,
191241,
191244,
220931,
220932,
275704,
275705,
275707,
275727,
391671,
391673,
1214715,
1214716,
1214718,
1214724,
1262390,
1262391,
},
["Invocar goblin"] = {
133000,
269584,
},
["Invocar guarda de sanación"] = {
133006,
133007,
134595,
134662,
},
["Mochila bomba"] = {
133013,
283884,
},
["Crear minas inestables"] = {
133015,
},
["Mina inestable"] = {
133016,
133019,
},
["Protegido por minas inestables"] = {
133018,
},
["Low Hurdle"] = {
133020,
},
["Cometa pandaren de jade"] = {
133023,
},
["Tubérculo de brío"] = {
133024,
},
["Launch Quest: Ancient's Fall (H)"] = {
133025,
},
["Launch Quest: End of an Elder (H)"] = {
133026,
},
["Launch Quest: Colossal Victory (H)"] = {
133027,
},
["Launch Quest: Ancient's Fall (A)"] = {
133028,
},
["Launch Quest: End of an Elder (A)"] = {
133029,
},
["Launch Quest: Colossal Victory (A)"] = {
133030,
},
["Plantar fragmento de portal inestable"] = {
133036,
},
["¡Zot!"] = {
133038,
160184,
},
["Player Farm - Summon Unstable Portal Shard"] = {
133039,
},
["Portal Shard Visual"] = {
133041,
},
["Estabilizar fragmento de portal"] = {
133043,
},
["Player Farm - Unstable Portal Shard Reset"] = {
133044,
},
["Enjambre saurok"] = {
133046,
133394,
},
["Invocar trampa de estasis"] = {
133047,
},
["Trampa de estasis"] = {
133049,
133051,
133054,
133055,
247637,
247641,
248224,
326271,
326272,
326274,
326275,
326302,
326303,
342920,
362857,
362882,
362883,
362884,
362885,
362892,
362894,
362895,
363687,
364993,
365006,
365014,
403570,
1294835,
1294839,
},
["Caparazón colosal"] = {
133058,
133060,
},
["Ráfaga de disparos"] = {
133059,
246140,
246148,
246151,
246158,
248730,
268081,
268082,
1268661,
},
["Salvar suministros de la Horda"] = {
133061,
},
["Destrozar caparazón"] = {
133064,
1318607,
1318613,
1318618,
},
["Campo de choque"] = {
133065,
133150,
133156,
133159,
160197,
},
["Equipo de ingeniero/zapador"] = {
133067,
},
["Canto ensordecedor del cantor"] = {
133068,
},
["Triple disparo"] = {
133083,
},
["Two-Shot"] = {
133084,
},
["Pintar demoledores"] = {
133086,
},
["Beachhead Demolishers \"Tested\""] = {
133090,
},
["Summon Adds Dummy"] = {
133091,
},
["Send Trigger to Vol'jin"] = {
133092,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["Cinco disparos"] = {
133095,
},
["Force Vol'jin Reactions"] = {
133102,
},
["Cosechar fragmento de portal"] = {
133106,
},
["Rock Projectile to Explosion"] = {
133108,
},
["Cañón automático"] = {
133111,
133113,
133114,
133116,
133117,
133148,
133149,
133153,
},
["Chorros de agua"] = {
133121,
221706,
},
["Vínculo de salud descuidado"] = {
133124,
133125,
133304,
},
["Special Ability Dummy"] = {
133126,
},
["Send Explosion Trigger to Nearby Rocks"] = {
133127,
133894,
},
["Distract-o-matic 9000 - Bone Visual"] = {
133128,
},
["Ilusionista"] = {
133129,
},
["Atrapado"] = {
133130,
133142,
133151,
136878,
181701,
204195,
225373,
251722,
253564,
271918,
272894,
285602,
287203,
287216,
287518,
289182,
305926,
307822,
329173,
330635,
332278,
334589,
346027,
360444,
364683,
365193,
366082,
370902,
372781,
372782,
383780,
383837,
383839,
383841,
383842,
383868,
384057,
429498,
444432,
444436,
453319,
453320,
453321,
453355,
1216466,
1251414,
},
["Invocar ancestro Krasari"] = {
133132,
},
["Player Farm - Summon Stable Portal Shard"] = {
133134,
},
["Lluvia de bombas"] = {
133135,
435465,
435468,
435469,
435557,
},
["Standby Mode"] = {
133136,
},
["Activo"] = {
133137,
334099,
},
["Player Farm - Reverse Cast Summon Rift Stalker"] = {
133138,
},
["Player Farm - Summon Rift Stalker"] = {
133140,
},
["Healing Device Self Destruct"] = {
133141,
},
["Invocar grulla Tiarasangre anciana"] = {
133143,
},
["Distractomática 9000"] = {
133144,
},
["Distract-O-Matic 9000 Clean Up"] = {
133145,
},
["Maná completo"] = {
133146,
},
["Campo de regeneración"] = {
133147,
},
["Invocar pinzatuerca colosal"] = {
133152,
},
["Gnomo asesinado"] = {
133155,
},
["Vómito leproso"] = {
133157,
},
["Teletransporte de emergencia"] = {
133161,
133162,
133264,
304941,
},
["Infiltrarse en el Punto de Dominio"] = {
133163,
},
["Burrow in to Domination Point"] = {
133164,
},
["Activar dispositivo"] = {
133166,
391240,
},
["Enterrando"] = {
133168,
133356,
},
["Ultra tuneladora Mk V"] = {
133170,
},
["Deslizamiento decidido"] = {
133171,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Trap Crab Event (H)"] = {
133177,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Trap Crab Event (A)"] = {
133180,
},
["Invocar Asediomática 4000"] = {
133185,
},
["Asediomática 4000"] = {
133186,
},
["Embozo de ojos"] = {
133192,
},
["Transformación de ojo de amparo"] = {
133193,
},
["Summon Epicus Maximus"] = {
133200,
},
["Cancel Shroud of Eyes Visual"] = {
133201,
},
["Pura marcha"] = {
133202,
133203,
133204,
133205,
},
["Mirada malvada"] = {
133206,
133207,
133208,
133210,
133211,
},
["Tromba de cohetes goblin"] = {
133212,
133223,
133225,
133226,
133228,
133229,
133234,
},
["Haz de energía"] = {
133214,
1216342,
1300375,
},
["Spawn Boss Emote"] = {
133217,
},
["Shroud Down Boss Emote"] = {
133218,
},
["Minas terrestres goblin"] = {
133219,
133220,
133221,
133235,
},
["Destructoláser"] = {
133222,
133232,
133233,
133250,
234780,
1259725,
1259736,
1259780,
},
["Dispositivo goblin"] = {
133227,
},
["Azote de suelo"] = {
133238,
},
["Player Farm - Unstable Portal Shard Complete"] = {
133239,
},
["Player Farm - Unstable Portal Shard Complete Script Cast"] = {
133241,
},
["Player Farm - Unstable Portal Shard Reset Script Cast"] = {
133242,
},
["Player Farm - Unstable Demon Ping"] = {
133243,
},
["Transfiriendo datos de asedio"] = {
133244,
},
["Configurar asedio"] = {
133245,
133257,
133301,
133337,
},
["Fragmento de portal de Orgrimmar"] = {
133247,
136259,
},
["Stand Variation 1 Loop"] = {
133252,
},
["Machaque azul"] = {
133262,
133263,
1279412,
},
["Fragmento de portal de Ventormenta"] = {
133266,
136258,
},
["Fuego de equipo de mortero"] = {
133267,
133358,
133857,
},
["Summon Epicus Hologram"] = {
133269,
},
["Summon Charge Target"] = {
133270,
},
["Fragmento de portal de Cima del Trueno"] = {
133271,
136257,
},
["Fragmento de portal de Entrañas"] = {
133272,
136256,
},
["Fragmento de portal de Lunargenta"] = {
133273,
136253,
},
["Fragmento de portal de Forjaz"] = {
133274,
136255,
},
["Fragmento de portal de Darnassus"] = {
133275,
136254,
},
["Fragmento de portal de El Exodar"] = {
133276,
136252,
},
["Configure Siege - Clean Up"] = {
133280,
},
["Burrow Prep"] = {
133281,
},
["Transmisión de Mekkatorque"] = {
133283,
},
["Burrow Complete"] = {
133284,
},
["Ping Jinyu"] = {
133285,
},
["Atizadores calientes"] = {
133286,
133287,
},
["Sucios secretos"] = {
133288,
},
["Llamas de gloria caída"] = {
133289,
133292,
},
["Aliento de gloria caída"] = {
133290,
133310,
133334,
},
["Llamas volátiles"] = {
133294,
133299,
133303,
133430,
133531,
134740,
134744,
1309931,
1309932,
},
["Clear Smoke From Queue"] = {
133295,
},
["Riddoh demenciado"] = {
133296,
},
["Chat Bubble"] = {
133297,
140584,
140722,
140812,
156354,
206770,
211565,
382694,
382695,
383101,
384528,
394090,
394125,
394142,
},
["División"] = {
133302,
141034,
143020,
143022,
143024,
143453,
143454,
300824,
300827,
302252,
302253,
302254,
},
["Secuelas de rayo reductor"] = {
133306,
},
["Arnés de soldado"] = {
133307,
},
["Progreso de construcción jinyu"] = {
133311,
},
["Periodic Construction Check"] = {
133317,
133850,
134087,
134568,
135262,
},
["Construction Bar Movement"] = {
133318,
133852,
134088,
134569,
135270,
},
["Efecto de repeler"] = {
133331,
},
["Explosión sombría"] = {
133332,
443584,
},
["Summon Ba-bomb"] = {
133340,
133367,
},
["Fatalidad sombría"] = {
133341,
},
["Kerplosión inminente"] = {
133342,
},
["Choque inmundo"] = {
133345,
},
["Zona oscura"] = {
133346,
133349,
},
["Muerte de celador de terracota"] = {
133353,
},
["Rayo destrozador fotoplásmico"] = {
133357,
133361,
},
["Llamas enfurecedoras"] = {
133359,
134543,
134545,
134717,
134718,
},
["Descombobumorfador megafantástico"] = {
133362,
},
["Dinamita eléctrica"] = {
133363,
133576,
1264968,
},
["Venado apilable"] = {
133370,
136136,
},
["Invocar venado apilable"] = {
133371,
},
["Cancel Tenwu Fight Aura"] = {
133374,
},
["Cancel Nurong Fight Aura"] = {
133375,
},
["Cancel Lao-Chin Fight Aura"] = {
133376,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["Bien suministrado"] = {
133383,
134104,
134474,
134802,
134888,
},
["Infundir poder"] = {
133384,
},
["Peasant w/ Wood Flee"] = {
133389,
},
["Fleeing Peasant Wood Summon"] = {
133390,
},
["Woodpile Transform"] = {
133391,
},
["Well Supplied Bunny Report"] = {
133392,
134108,
134625,
},
["Toneles de pólvora"] = {
133393,
},
["Invocar cristales de poder"] = {
133398,
133399,
133639,
133648,
},
["Explosión de poder"] = {
133400,
},
["Clear Player Auras"] = {
133401,
},
["Destruir suministros de la Horda"] = {
133402,
},
["Suministros ardientes"] = {
133403,
171861,
},
["Suministros de la Horda"] = {
133404,
},
["Mechanics Spark"] = {
133405,
},
["Quemar suministros"] = {
133406,
254450,
263846,
},
["Invocar presencia de la grulla"] = {
133409,
},
["Presencia de la grulla"] = {
133410,
},
["Invocar presencia del cangrejo"] = {
133411,
},
["Presencia del cangrejo"] = {
133412,
},
["Invocar presencia del tigre"] = {
133413,
},
["Presencia del tigre"] = {
133414,
},
["Portal inestable"] = {
133415,
133417,
133514,
133515,
133516,
133517,
207139,
226797,
255802,
255804,
255805,
464998,
464999,
1272599,
1272601,
1272602,
1272611,
},
["Refresh Purchasable Bonus"] = {
133416,
},
["Escape of Grunt Korkog"] = {
133419,
},
["Teletransporte al Desembarco del León"] = {
133420,
},
["Teletransporte al campamento goblin."] = {
133421,
},
["Teletransporte al Abrasacielos"] = {
133422,
},
["Teletransporte al Punto de Dominio"] = {
133423,
},
["Pulverizador de brea"] = {
133424,
},
["Luz del guardián"] = {
133426,
},
["Enchant Test Finding Instant Procs"] = {
133429,
},
["Well Fed Bunny Report - JINYU"] = {
133431,
},
["Backpack Visual"] = {
133445,
141258,
344606,
},
["Cave Discovery Trigger"] = {
133453,
},
["Water Walking Area Trigger"] = {
133454,
},
["Supremacía de la Horda"] = {
133455,
134956,
},
["Supremacía de la Alianza"] = {
133456,
134946,
},
["Sobrecarga de deflagraciones"] = {
133458,
133459,
},
["Héroe de Azeroth"] = {
133460,
},
["Machacar caja"] = {
133462,
170058,
},
["Cohete detonante"] = {
133463,
},
["Invocar fantasma"] = {
133465,
177813,
229050,
},
["Aura Prevention"] = {
133466,
},
["Venganza de los difuntos"] = {
133467,
},
["Poder mogu"] = {
133468,
133475,
133869,
138013,
138017,
},
["Holoproyector del príncipe mercante"] = {
133469,
},
["Mogu Rune Powerup"] = {
133471,
},
["Poder mogu corrupto"] = {
133472,
133477,
134037,
134038,
136265,
},
["Pistola de lanzas flamígeras"] = {
133473,
},
["Impacto de lanza flamígera"] = {
133474,
},
["Excavabot anulado"] = {
133476,
134130,
},
["Engendrar crías de plaga corruptas"] = {
133478,
133490,
},
["El apestador de espías"] = {
133479,
},
["Transform Paratrooper Boss"] = {
133487,
},
["Jinyu Trap Attack - Boss Emote"] = {
133497,
},
["Protección oscura"] = {
133499,
133500,
263654,
270421,
},
["Dracoleón detonable"] = {
133502,
},
["Transformar paracaidista"] = {
133503,
},
["Dracoleón de peluche detonable"] = {
133504,
},
["El molotov Pantoque"] = {
133505,
},
["¡Molotov!"] = {
133507,
},
["Rellenar barra vil"] = {
133509,
},
["Cancelar barra vil"] = {
133510,
},
["Infusión vil: Kill Credit"] = {
133511,
},
["Docks Sentry Point Tracker Aura"] = {
133512,
},
["Test Area Trigger"] = {
133518,
},
["Mercenario contratado"] = {
133519,
133520,
133521,
133522,
133523,
133524,
133525,
133718,
133719,
133720,
133721,
133722,
133723,
133724,
},
["Inspired Bunny Report"] = {
133526,
133930,
134117,
135420,
},
["Armadura volátil"] = {
133527,
133532,
},
["Barracks Floor 2 Sentry Point Tracker Aura"] = {
133528,
},
["Precious Resource: Oil Leak"] = {
133529,
},
["Precious Resource Trigger"] = {
133534,
},
["Colocar centinela"] = {
133536,
133543,
133544,
344266,
464277,
},
["Force Cast Attacker Summon"] = {
133537,
},
["Grito de batalla resonante"] = {
133540,
},
["Gesto de hoja presta"] = {
133541,
},
["Juramento elemental vinculante"] = {
133545,
},
["Valor's Edge - Burning"] = {
133546,
},
["The Defiant - Burning"] = {
133547,
},
["Remove Mod Aura Vision"] = {
133549,
135487,
136974,
},
["Radius Marker"] = {
133550,
},
["Sabotear cargador de pólvora"] = {
133552,
},
["Boat Targeting Dummy"] = {
133553,
},
["Periodic Boat Targetting Dummy Trigger"] = {
133554,
},
["Detonar barco"] = {
133555,
},
["Teletransporte al Santuario de las Dos Lunas"] = {
133560,
},
["Sha Eruption Targeting"] = {
133561,
133562,
},
["Teletransporte al Santuario de las Siete Estrellas"] = {
133563,
},
["Torch Visual"] = {
133569,
},
["Beach Explosion"] = {
133571,
},
["Contratar mago"] = {
133574,
133781,
},
["Contratar paladín"] = {
133575,
133782,
},
["Contratar sacerdote"] = {
133577,
133783,
},
["Relleno vil: Forcecast"] = {
133578,
},
["Contratar druida"] = {
133579,
133784,
},
["Contratar guerrero"] = {
133580,
133785,
},
["Contratar pícaro"] = {
133581,
133786,
},
["Contratar chamán"] = {
133582,
133787,
},
["Warboat Wake"] = {
133583,
},
["Combustible para portal: Avanzada de Chispamisil"] = {
133584,
},
["Combustible para portal: Orgrimmar"] = {
133585,
},
["Combustible para portal: Santuario de las Dos Lunas"] = {
133586,
},
["Cast Water Walking on Self"] = {
133589,
},
["Festín del Punto de Dominio"] = {
133590,
133591,
},
["Parásito oscuro"] = {
133597,
},
["Punzado"] = {
133600,
},
["Durumu Debuff 2A"] = {
133601,
},
["Durumu Debuff 2B"] = {
133602,
},
["Disparo de seis cañones"] = {
133604,
},
["Gathering Iron - Force Cast"] = {
133605,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Egg Hatch Trigger"] = {
133620,
},
["Aparición de cría de plaga corrupta"] = {
133621,
},
["Trigger Nearby Eggs"] = {
133622,
},
["Fuego de francotirador antiaéreo"] = {
133623,
},
["Francotirador alertado"] = {
133624,
},
["If Flying, Alert Snipers"] = {
133625,
},
["Runnin' On Empty Trigger Gossip"] = {
133626,
},
["Aura de dominación"] = {
133629,
},
["Competencia exquisita"] = {
133630,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Trabajo manual"] = {
133632,
},
["Trigger JINYU Trap: Master"] = {
133637,
},
["Trampa jinyu"] = {
133640,
133641,
133642,
133643,
133644,
133645,
},
["Missile Tracker"] = {
133646,
},
["Reduce Vol'jin Threat"] = {
133647,
},
["¡Fatalidad!"] = {
133649,
133650,
133651,
219642,
226243,
},
["Crate Visual"] = {
133652,
},
["Trigger Driver to Throw Bomb"] = {
133657,
},
["Summon Bubble-Trap Vehicle"] = {
133659,
},
["Transformación de charco de sangre"] = {
133660,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Rayos azules"] = {
133672,
133675,
133677,
133678,
134122,
136119,
139126,
},
["Huellas de gusano de seda"] = {
133673,
133674,
},
["¡Autodestruir!"] = {
133679,
},
["Trap Prevention Aura"] = {
133680,
},
["Guardia contratado"] = {
133690,
133691,
133692,
133693,
133745,
133746,
133747,
133748,
134400,
134401,
134402,
134403,
203894,
},
["Contratar guardias"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Summon Ambusher - Precious Resource"] = {
133699,
},
["Eclosionar"] = {
133700,
133702,
133752,
134336,
134812,
137534,
138905,
1250203,
1250813,
1293059,
1293077,
1293079,
1299245,
1300624,
1300696,
1304026,
},
["Summon Ambusher - Runnin' On Empty"] = {
133701,
},
["Invocar runa mogu"] = {
133706,
},
["Vol'jin Boat Trigger"] = {
133709,
133761,
},
["Impacto de Fuego antiaéreo"] = {
133710,
},
["Fuego antiaéreo"] = {
133711,
252107,
},
["Encender señal de fuego"] = {
133712,
},
["Matar emboscador"] = {
133715,
},
["Festín del Desembarco del León"] = {
133727,
133791,
},
["Luz infrarroja"] = {
133731,
133732,
133733,
133734,
134123,
136120,
139128,
},
["Investigación"] = {
133749,
133750,
243657,
258665,
272251,
272253,
272254,
404647,
404658,
},
["Mirada torva"] = {
133765,
},
["Corte arterial"] = {
133768,
},
["Marker Dummy Aura"] = {
133773,
},
["Haz de desintegración"] = {
133775,
133776,
133778,
134169,
136316,
136317,
136318,
175275,
183653,
183656,
207980,
207981,
310341,
310347,
1215481,
1215488,
1215517,
1236979,
},
["Crear portal: Abrasacielos"] = {
133788,
},
["Crear portal: Santuario de las Siete Estrellas."] = {
133789,
},
["Crear portal: Ventormenta"] = {
133790,
},
["Mirada persistente"] = {
133792,
133793,
134040,
134626,
138467,
140495,
194942,
194945,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
1215490,
1215494,
1215585,
1296964,
1296965,
},
["Invocar rostros"] = {
133797,
},
["Ping Gnomes"] = {
133799,
},
["Metal pesado"] = {
133800,
134955,
135078,
152517,
152519,
152770,
152772,
189266,
189267,
448416,
},
["Nova de muerte"] = {
133804,
318900,
344875,
456346,
1215096,
},
["Quemar estandarte"] = {
133805,
255736,
},
["Abrir escrito"] = {
133806,
},
["Salpicadura de mercurio"] = {
133809,
133810,
},
["Ráfaga de proximidad"] = {
133811,
},
["Invocar paracaidista"] = {
133812,
136188,
},
["Invocar trampa con serpientes"] = {
133814,
},
["Summon Goob Assistant"] = {
133815,
133862,
},
["Mercurio"] = {
133816,
197479,
197481,
},
["Machaque apabullante"] = {
133817,
133820,
},
["Lanzar madera"] = {
133818,
258362,
443803,
443804,
},
["Machaque devastador"] = {
133819,
356306,
},
["Stack 'Em High! - Quest Credit"] = {
133821,
},
["Stack 'Em High - Goob Carrying Lumber - 1"] = {
133824,
},
["Cono"] = {
133827,
133828,
133829,
1213927,
},
["Visage Tracker"] = {
133835,
},
["[DND] Wolf Elite Visual"] = {
133836,
},
["Desdén de Hekima"] = {
133837,
142623,
434884,
},
["Stack 'Em High - Goob Carrying Lumber - 2"] = {
133842,
},
["Stack 'Em High - Goob Carrying Lumber - 3"] = {
133846,
},
["Stack 'Em High - Goob Carrying Lumber - 4"] = {
133848,
},
["Progreso de construcción gnoma"] = {
133849,
},
["Stack 'Em High - Goob Carrying Lumber - 5"] = {
133851,
},
["Stack 'Em High - Goob Carrying Lumber - 6"] = {
133853,
},
["Stack 'Em High - Goob Carrying Lumber - 7"] = {
133854,
},
["Stack 'Em High - Goob Carrying Lumber - 8"] = {
133855,
},
["Stack 'Em High - Goob Carrying Lumber - 9"] = {
133856,
},
["Comprobar endurecer piel"] = {
133861,
},
["Abandon \"Stack 'Em High\" Clean Up"] = {
133863,
},
["\"Stack 'Em High\" - Completion Trigger"] = {
133864,
},
["Cancelar endurecer piel"] = {
133865,
},
["Well Fed Bunny Report - GNOME"] = {
133866,
},
["Stack 'Em High - Completion Trigger"] = {
133867,
},
["Force Cast - Stack 'Em High - Completion Trigger"] = {
133868,
},
["Stack 'Em High - Completion Trigger to Trixel"] = {
133871,
},
["Force Cast - Stack 'Em High - Completion Trigger to Quickchop"] = {
133872,
},
["Lumber Collection Tracking Complete"] = {
133873,
},
["Bien lubricado"] = {
133876,
135075,
},
["Well Lubricated Bunny Report"] = {
133877,
},
["Recoger aceite de culebra"] = {
133878,
},
["Vestir rata vil"] = {
133881,
},
["Mecanodisparo gnómico"] = {
133882,
133885,
133886,
133934,
133935,
},
["Barco ardiente"] = {
133884,
222247,
},
["Haz médico"] = {
133889,
},
["Campo de protección"] = {
133890,
285339,
303048,
331315,
331322,
331344,
},
["Fuegos de furia"] = {
133893,
},
["Polvo de trabajo"] = {
133906,
},
["Gadget Transform"] = {
133907,
},
["Gas Bomb Enabler"] = {
133914,
},
["Summon Alliance Supply Drop"] = {
133921,
},
["¡Bombas!"] = {
133922,
277459,
277462,
},
["Gnome Trap Attack - Boss Emote"] = {
133924,
},
["Goblin Carrying Lumber"] = {
133927,
},
["Desplegar bomba-bot"] = {
133932,
},
["Qué sigiloso"] = {
133936,
},
["Lentes focales infrarrojas \"nuevas\" y \"mejoradas\""] = {
133937,
133938,
},
["Aliento de piedra furioso"] = {
133939,
133946,
},
["Remove Goggles Aura"] = {
133940,
},
["Trigger GNOME Trap: Master"] = {
133947,
},
["Trampa gnómica"] = {
133948,
133949,
133950,
133951,
133952,
133953,
},
["Mando universal explosivo"] = {
133955,
},
["Bayarrisa"] = {
133956,
},
["Explosión orca"] = {
133959,
},
["¡Cortocircuito!"] = {
133961,
},
["Force Cast - Explode the Machine"] = {
133962,
},
["Cambiar arma"] = {
133966,
},
["Inherit Vehicle's Threat List"] = {
133967,
},
["Bombardero"] = {
133968,
277255,
389880,
459859,
1311963,
},
["Bloqueo de caparazón"] = {
133971,
140054,
},
["Goremaw Spawned - Boss Emote"] = {
133972,
},
["Morian Spawned - Boss Emote"] = {
133973,
},
["Caparazón giratorio"] = {
133974,
134011,
140443,
},
["Mella de jade"] = {
133976,
},
["Soldier Area Trigger"] = {
133978,
},
["Seta explosiva"] = {
133979,
},
["Deflagración de seta explosiva"] = {
133980,
},
["Toque purificador"] = {
133985,
},
["Deflagración de dinamita"] = {
133986,
257863,
},
["Undo Sha Transform FX Right Arm"] = {
133987,
},
["Threat to All Players"] = {
133988,
},
["Undo Sha Transform FX Left Arm"] = {
133995,
},
["You Don't Look So Good..."] = {
133996,
},
["Prendiendo fuego al carro"] = {
133999,
},
["Varian Interact Spell"] = {
134009,
},
["Recuerdo de Sombraluna"] = {
134013,
140217,
},
["Invocar engendro oscuro"] = {
134014,
},
["Jinyu Trap COMPLETION SPELL"] = {
134015,
},
["Gnome Trap COMPLETION SPELL"] = {
134016,
},
["Pandaren Trap COMPLETION SPELL"] = {
134017,
},
["Night Elf Trap COMPLETION SPELL"] = {
134018,
},
["Dwarf Trap COMPLETION SPELL"] = {
134019,
},
["Human Trap COMPLETION SPELL"] = {
134020,
},
["Bombardeo aéreo"] = {
134021,
338695,
338696,
338697,
440263,
440283,
},
["Mortar Controller Aura"] = {
134022,
},
["Recuerdo de Filospada"] = {
134023,
140216,
},
["Piedra de hogar de Vol'jin"] = {
134026,
},
["Invocar murciélago"] = {
134027,
252163,
},
["Patear caparazón"] = {
134030,
134031,
134073,
},
["Entereza de brebaje"] = {
134033,
},
["Recuerdo de Tormenta Abisal"] = {
134039,
140215,
},
["The Might of the Warchief: Gro'tash Kill Credit"] = {
134041,
},
["The Might of the Warchief: Trigger Garrosh - Gro'tash Found"] = {
134042,
},
["The Might of the Warchief: Trigger Garrosh - Grizzle Found"] = {
134043,
},
["Ira de brebaje"] = {
134045,
},
["Summon Aid of the Tempest"] = {
134047,
},
["Cabalgar sobre la tormenta"] = {
134048,
},
["The Might of the Warchief: Grizzle Kill Credit"] = {
134049,
},
["Velocidad de brebaje"] = {
134050,
},
["Forcecast Ride the Tempest"] = {
134051,
},
["Defensa de brebaje"] = {
134052,
},
["Invasor de Darnassus"] = {
134053,
},
["The Horde is Family - Abandon"] = {
134054,
134669,
},
["Talismán de portal Atracasol"] = {
134055,
},
["Llamada de la tempestad"] = {
134060,
},
["Ping Dwarves"] = {
134063,
},
["The Might of the Warchief: Summon Garrosh Guardian"] = {
134064,
},
["Hydra Boss Status Checker"] = {
134065,
},
["The Might of the Warchief: Trigger Gro'tash Salute"] = {
134067,
},
["The Might of the Warchief: Trigger Grizzle 01"] = {
134068,
},
["The Might of the Warchief: Trigger Grizzle 02"] = {
134069,
},
["Cabeza muerta"] = {
134072,
134095,
},
["Stealing the Bells Phase"] = {
134074,
},
["Teletransporte rápido"] = {
134075,
},
["Darnassus Invasion: Credit"] = {
134076,
},
["Acupuntura"] = {
134077,
},
["The Might of the Warchief: Summon Garrosh Guardian Nearby"] = {
134078,
},
["Horde Safety Bubble Phase"] = {
134079,
},
["Ver acupuntura"] = {
134081,
},
["Domination Point: Horde Landing Cinematic [UNUSED]"] = {
134082,
},
["Domination Point: Teleport and Phase Update"] = {
134083,
},
["Vinculación de espíritu"] = {
134084,
263141,
},
["Cosmetic - Crystalsong Sparkles (1.25)"] = {
134085,
},
["Progreso de construcción enana"] = {
134086,
},
["Meet the Scout: Garrosh Lands"] = {
134089,
136170,
},
["Conmoción de caparazón"] = {
134091,
134092,
136431,
},
["Aportar comida"] = {
134093,
},
["Solving the Problem"] = {
134096,
},
["Well Fed Bunny Report - DWARF"] = {
134097,
},
["Destruir anca carnosa"] = {
134098,
},
["Destruir raciones de batalla"] = {
134100,
},
["Aportar madera"] = {
134103,
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Destruir raíz frágil"] = {
134105,
},
["Pulso detectado"] = {
134109,
},
["Buscando intrusos"] = {
134110,
},
["Bubble Trap Death Aura"] = {
134114,
},
["Dwarf Trap Attack - Boss Emote"] = {
134115,
},
["Shield Channel Point State"] = {
134121,
},
["Comisión del Desembarco del León"] = {
134125,
},
["Comisión del Punto de Dominio"] = {
134126,
},
["Combatiente de la Horda"] = {
134127,
},
["Combatiente de la Alianza"] = {
134128,
},
["Estandartes de la Horda"] = {
134131,
134141,
},
["Cajón de roedores"] = {
134132,
134137,
134142,
134148,
},
["Obelisco de engaño"] = {
134133,
134138,
134143,
134149,
},
["Altar de visión mental"] = {
134134,
134139,
134144,
134150,
},
["Excavabots anulados"] = {
134135,
134140,
134146,
134151,
},
["Estandartes de la Alianza"] = {
134136,
134147,
},
["Teletransporte de nave"] = {
134152,
},
["Aportar munición"] = {
134153,
},
["Cargado y listo"] = {
134155,
134160,
134479,
},
["Destruir bola de cañón sin explotar"] = {
134161,
},
["Loaded for Bear Bunny Report"] = {
134162,
},
["Teletransporte de barco"] = {
134163,
361030,
387780,
},
["Traca de disparos"] = {
134164,
},
["Salvaje"] = {
134165,
134166,
134167,
134168,
134184,
134185,
134213,
134215,
137750,
137751,
137752,
137753,
166917,
166918,
207872,
},
["Efecto de salva"] = {
134170,
},
["Summon Main Fire Head"] = {
134176,
},
["Summon Main Frost Head"] = {
134177,
},
["Summon Main Poison Head"] = {
134178,
},
["Summon Main Arcane Head"] = {
134179,
},
["¡El brebaje del metal!"] = {
134180,
},
["Mina de maná Atracasol"] = {
134181,
},
["Create Sunreaver Mana Mine Area Trigger"] = {
134182,
},
["Sunreaver Mana Mine Poke Trigger"] = {
134183,
},
["Patada del mono volador"] = {
134187,
},
["Ubicación de cabeza reservada"] = {
134189,
},
["Trigger DWARF Trap: Master"] = {
134190,
},
["Trampa enana"] = {
134191,
134192,
134193,
134194,
134195,
134196,
},
["Movimiento de cabeza"] = {
134197,
},
["Ping Cannon 01"] = {
134198,
},
["Ping Cannon 02"] = {
134199,
},
["Ping Cannon 03"] = {
134200,
},
["Ping Cannon 00"] = {
134201,
},
["Confianza de los Lengua de ceniza"] = {
134206,
},
["Invocar trozo de alma hambrienta"] = {
134207,
},
["Falla de alma"] = {
134208,
},
["Recuerdo del Relicario"] = {
134210,
},
["Spawn the Reliquary"] = {
134211,
},
["Flujo de maná"] = {
134212,
},
["Deaggro > 60yds"] = {
134218,
153565,
326652,
326653,
},
["Cabeza frontal"] = {
134221,
},
["Summon Anduin 1"] = {
134222,
},
["Hopping Gost Summon Visuals"] = {
134226,
},
["Invocar fantasma saltarín"] = {
134227,
},
["Kill Credit: Anduin Escort"] = {
134228,
},
["Despawn Spirit Summon Bunnies"] = {
134231,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Furia de Meng-do"] = {
134240,
},
["Perspicacia de Gen-li"] = {
134241,
},
["Envidia del campeón"] = {
134242,
},
["Teletransporte salvaje"] = {
134243,
},
["Set Health Relative to Master"] = {
134246,
},
["Barrido atronador"] = {
134249,
},
["Colisión demente"] = {
134250,
134478,
},
["Salto a objetivo"] = {
134253,
140361,
140575,
},
["Invocar al maestro cervecero del metal"] = {
134254,
},
["Baboso"] = {
134255,
134256,
138309,
142465,
153413,
154241,
228650,
},
["Invocar Charco de comida"] = {
134259,
139020,
139285,
139286,
140578,
},
["Siente el sabor"] = {
134261,
134262,
},
["Barril de avenencia"] = {
134263,
},
["Test Current Location"] = {
134264,
},
["Hozen Ride Swing"] = {
134275,
},
["Kill Credit: The Monkey King"] = {
134276,
},
["Destruir todo el botín"] = {
134278,
},
["Tasación"] = {
134280,
},
["Perfume fragante"] = {
134281,
},
["Colonia barata"] = {
134282,
},
["Rubí caro"] = {
134283,
},
["Zafiro chispeante"] = {
134284,
},
["Gatito de jade"] = {
134285,
},
["Collar de rubí"] = {
134286,
},
["Collar de piedra de hechizo"] = {
134287,
},
["Anillo de diamantes"] = {
134288,
137372,
},
["Anillo de rubí"] = {
134289,
},
["Anillo de oro"] = {
134290,
},
["Montón de oro pequeño"] = {
134291,
},
["Gran montón de oro"] = {
134292,
},
["Cáliz dorado"] = {
134293,
},
["Estatua de elfo noble"] = {
134294,
},
["Poción dorada"] = {
134295,
},
["Fuente dorada"] = {
134296,
1264097,
1264100,
1264133,
1264141,
1264143,
1265025,
1265026,
1265027,
1265028,
},
["Ovillo"] = {
134297,
},
["Joyas de familia"] = {
134298,
},
["Retrato ornamentado"] = {
134300,
},
["Ataduras de cuerda"] = {
134301,
172125,
},
["Escudo orco antiguo"] = {
134302,
},
["Hojarruna"] = {
134303,
337680,
338469,
},
["Rayo de Escarcha"] = {
134313,
134315,
134316,
134318,
134319,
134984,
205021,
208141,
},
["Ping My Summoner"] = {
134317,
},
["¡A desvalijar!"] = {
134323,
},
["Incubado"] = {
134335,
134347,
},
["Abrir cofre"] = {
134337,
280046,
320060,
332582,
332694,
333078,
333287,
333288,
333289,
333290,
336647,
337030,
337310,
340703,
342081,
376661,
376925,
1237592,
1263978,
1283823,
1331623,
},
["Soltar plumas"] = {
134338,
140016,
},
["Alas de Dédalo"] = {
134339,
140014,
},
["Interrumpido"] = {
134340,
236707,
},
["Suelo de hielo"] = {
134341,
134694,
139875,
139877,
139909,
139922,
216310,
336973,
372053,
372055,
372545,
374466,
385169,
388175,
394783,
395317,
},
["La Confianza de Akama"] = {
134342,
},
["Pegote de ácido"] = {
134343,
134344,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["Gólem aéreo"] = {
134359,
139192,
},
["Caída de rocas"] = {
134364,
134365,
134475,
134476,
134539,
134849,
134915,
140431,
},
["Arañazo de garras"] = {
134366,
163716,
203800,
251176,
259374,
264681,
270331,
271145,
311109,
317077,
330815,
331045,
331072,
340016,
384366,
1232354,
1264398,
},
["Corriente inferior"] = {
134370,
199345,
199348,
199351,
214340,
214342,
215024,
220855,
},
["Dwarf Trap Complete - Boss Emote"] = {
134371,
},
["Plenitud"] = {
134374,
},
["Graznido"] = {
134375,
138923,
138926,
152360,
230379,
251719,
256526,
270722,
311130,
311131,
311132,
},
["Plumas"] = {
134380,
134381,
138052,
138620,
138638,
138639,
138650,
140801,
140934,
153896,
158540,
158542,
158564,
158567,
166772,
166773,
176662,
176730,
286474,
302954,
330699,
330702,
341515,
},
["Barón del petróleo"] = {
134382,
},
["Orden de mogu"] = {
134383,
134934,
},
["Tronabomba"] = {
134384,
134387,
},
["Snickleblaster - Summon"] = {
134386,
},
["Horde Exit Plane Teleport"] = {
134388,
},
["Ceniza"] = {
134389,
134390,
134391,
},
["Estela de babas"] = {
134397,
134398,
142466,
196237,
196238,
320305,
344001,
},
["Cinder Trigger"] = {
134406,
134629,
},
["Ray of Frost Trigger"] = {
134407,
134630,
},
["Acid Rain Trigger"] = {
134408,
134631,
},
["Nether Bomb Trigger"] = {
134409,
134632,
},
["Permanent Feign Death (Death Var 1 Anim Kit + Stun)"] = {
134413,
},
["Rádula abrasiva"] = {
134414,
},
["Devorado"] = {
134415,
150983,
180018,
236014,
236066,
352628,
406991,
412422,
1232272,
1234344,
1247180,
1252049,
1276292,
},
["Quebrar jade"] = {
134416,
},
["Liberar al Rey Mono"] = {
134417,
134418,
},
["Hunter's Mark Green"] = {
134419,
},
["Fight the Jade Warlord"] = {
134420,
},
["Invocar a Genn Cringris"] = {
134435,
197648,
},
["Invocar al clarividente Nobundo"] = {
134436,
217895,
},
["Invocar a Tyrande Susurravientos"] = {
134437,
},
["Invocar a Jaina Valiente"] = {
134438,
},
["Force Cast Summon Farseer Nobundo"] = {
134441,
},
["Force Cast Summon Genn Greymane"] = {
134442,
},
["Force Cast Summon Jaina Proudmoore"] = {
134443,
},
["Force Cast Summon Tyrande Whisperwind"] = {
134444,
},
["Force Cast Summon Sha"] = {
134445,
},
["Engendrar larva"] = {
134446,
},
["Piedra de duelo impecable de Elemental"] = {
134448,
},
["Fatalidad cambiante"] = {
134452,
},
["Force Cast Summon King Varian"] = {
134469,
},
["Luciferasa"] = {
134470,
134472,
139536,
},
["Ping Pandaren"] = {
134471,
},
["Abandon Heart Of The Alliance"] = {
134480,
},
["Corpse Spider Spawn"] = {
134481,
},
["Piedra de duelo impecable de Bestia"] = {
134482,
},
["Corpse Spider Web Spawn"] = {
134483,
},
["Piedra de duelo impecable de Alimaña"] = {
134484,
},
["Piedra de duelo impecable de Volador"] = {
134486,
},
["Piedra de duelo impecable de Magia"] = {
134487,
},
["Piedra de duelo impecable de Agua"] = {
134488,
},
["Piedra de duelo impecable de Máquina"] = {
134489,
},
["Piedra de duelo impecable de No-muerto"] = {
134490,
},
["Piedra de duelo impecable de Humanoide"] = {
134491,
},
["Piedra de duelo impecable de Dragonante"] = {
134492,
},
["Complete Heart Of The Alliance"] = {
134493,
},
["Piedra de duelo pulida de Elemental"] = {
134494,
},
["Piedra de duelo pulida de Bestia"] = {
134495,
},
["Piedra de duelo pulida"] = {
134496,
},
["Piedra de duelo pulida de Volador"] = {
134497,
},
["Piedra de duelo pulida de Magia"] = {
134498,
},
["Piedra de duelo pulida de Agua"] = {
134499,
},
["Cabeza recién lanzada"] = {
134500,
},
["Piedra de duelo pulida de Máquina"] = {
134501,
},
["Piedra de duelo pulida de No-muerto"] = {
134502,
},
["Piedra de duelo pulida de Humanoide"] = {
134503,
},
["Piedra de duelo pulida de Dragonante"] = {
134504,
},
["Head Trigger Cast"] = {
134507,
},
["Piedra de duelo perfecta de Agua"] = {
134508,
},
["Estasis de sha"] = {
134511,
},
["Piedra de duelo perfecta de Bestia"] = {
134512,
},
["Sha Spawner"] = {
134513,
},
["Piedra de duelo perfecta de alimaña"] = {
134514,
},
["Piedra de duelo perfecta de dragonante"] = {
134515,
},
["Piedra de duelo perfecta de elemental"] = {
134516,
},
["Piedra de duelo perfecta de volador"] = {
134517,
},
["Piedra de duelo perfecta de humanoide"] = {
134518,
},
["Piedra de duelo perfecta de magia"] = {
134519,
},
["Piedra de duelo perfecta de máquina"] = {
134520,
},
["Piedra de duelo perfecta de no-muerto"] = {
134521,
},
["Vestido para matar"] = {
134522,
222256,
394011,
},
["Ambient Corpse Spider Spawn"] = {
134523,
},
["Ambient Corpse Anchor Spawn"] = {
134529,
218079,
},
["Hilo de telaraña"] = {
134531,
150070,
150072,
150074,
192703,
214451,
218072,
218203,
1225339,
},
["Emoción pura"] = {
134533,
333802,
},
["Espíritu colérico"] = {
134534,
},
["Gatito de ceniza"] = {
134538,
},
["Mucosidad ácida"] = {
134540,
},
["Bomb Marker"] = {
134541,
},
["Alarido de guerra de Grito infernal"] = {
134542,
},
["Ruins Portal Click"] = {
134550,
},
["Spawn Conversation Stalker"] = {
134553,
134575,
135777,
},
["Party Trigger"] = {
134557,
},
["Música de Joyatrón"] = {
134558,
134559,
},
["Summon Lor'themar Speech"] = {
134560,
},
["Cancel Lor'themar Speech"] = {
134561,
},
["Sparkrocket Portal Click"] = {
134562,
},
["Bolso de luchador"] = {
134565,
},
["Bolso de luchador abultado"] = {
134566,
},
["Progreso de construcción pandaren"] = {
134567,
},
["Corcel del viento presto"] = {
134573,
},
["Recuerdo de la cima"] = {
134574,
},
["Icewall Spawn Spell"] = {
134576,
137361,
},
["Lion's Landing Defense Skybox"] = {
134578,
},
["Distance Tracker"] = {
134579,
},
["5.1 Intro Quest - Horde"] = {
134582,
},
["5.1 Intro Quest - Alliance"] = {
134583,
},
["Barrera emocional"] = {
134584,
},
["Guantes de Bipsi"] = {
134585,
},
["End Ice Wall"] = {
134586,
},
["Equipo de T.I.B.U.R.Ó.N."] = {
134590,
},
["Summon Conversation Stalker"] = {
134606,
135907,
146318,
147225,
148024,
149898,
151368,
151960,
151961,
154880,
155765,
163818,
165054,
165063,
169046,
},
["Abandon \"The Path Less Traveled\" Clean Up"] = {
134607,
},
["Entrar en el Templo Oscuro"] = {
134608,
},
["Fran/Riddoh Slain"] = {
134612,
},
["Frío"] = {
134614,
},
["Templado"] = {
134615,
149880,
155240,
},
["Caliente"] = {
134616,
400746,
},
["The Fate of Dalaran"] = {
134617,
},
["The Fate of Dalaran - Credit"] = {
134618,
},
["Vehicle Setup"] = {
134620,
},
["Well Fed Bunny Report - PANDAREN"] = {
134622,
},
["Portal Effect: Lion's Landing"] = {
134627,
},
["+10% de EXP de mascotas de duelo"] = {
134635,
},
["Invocar anomalía Arcana"] = {
134638,
},
["Llenar barril"] = {
134641,
184755,
396616,
396698,
396699,
},
["Pelo del perro"] = {
134642,
134701,
},
["Destruir barril extraviado"] = {
134643,
},
["Piedra de duelo impecable"] = {
134644,
},
["Piedra de duelo perfecta"] = {
134645,
},
["Cenizas ardientes"] = {
134648,
134756,
134758,
135052,
136330,
137668,
162476,
162477,
162478,
162498,
162558,
426991,
},
["Anomaly Visual"] = {
134649,
},
["Lion's Landing: Teleport and Phase Update"] = {
134652,
},
["Lion's Landing: Cinematic Aura"] = {
134653,
},
["Detected (Sound)"] = {
134654,
},
["Destruir hierro Krasari"] = {
134655,
},
["Escaneando"] = {
134656,
210986,
292458,
292472,
304887,
319053,
319090,
381410,
411566,
438513,
},
["Hair of the Dog Bunny Report"] = {
134657,
},
["Enemigo encontrado"] = {
134659,
},
["Depositando fuego líquido"] = {
134661,
},
["Recoger fuego líquido"] = {
134663,
},
["Roído"] = {
134668,
},
["Cauldron Deposit Check"] = {
134670,
134922,
},
["Crear avizor"] = {
134671,
},
["Summon Sha - Random - Master"] = {
134672,
},
["Abastecer caldera"] = {
134673,
134684,
134923,
},
["Invocar sha grande"] = {
134675,
},
["Destruir fuego líquido"] = {
134676,
},
["Invocar avizor"] = {
134677,
213210,
},
["Aportar metal"] = {
134680,
},
["Depositando lúpulos de la selva"] = {
134681,
},
["Destruir lúpulos de la selva"] = {
134682,
},
["Invocar rompealmas"] = {
134683,
},
["Forcecast Summon Soulbreaker"] = {
134685,
},
["Depositando agua besada por los espíritus"] = {
134686,
},
["Destruir agua besada por los espíritus"] = {
134687,
},
["Golpe devastador"] = {
134688,
185509,
204235,
230438,
296976,
421865,
421867,
},
["Lúcido"] = {
134689,
134700,
134746,
},
["Un sueñecito"] = {
134690,
134702,
134747,
},
["Ray of Frost Area Trigger"] = {
134692,
},
["Despertar a pandaren"] = {
134695,
},
["Wake Pandaren Effect"] = {
134696,
134855,
},
["Ordeñar"] = {
134697,
},
["Crear leche de yak fresca"] = {
134698,
},
["Brewing Visual"] = {
134703,
},
["Pandaren Trap ASLEEP - Boss Emote"] = {
134704,
},
["Update Phase Shift"] = {
134715,
384178,
1216840,
},
["Apoyo financiero: héroe"] = {
134719,
},
["Apoyo financiero: monstruo"] = {
134720,
},
["Parte interesada"] = {
134723,
},
["Recompensa del financiero"] = {
134724,
134725,
},
["Crear disfraz Kor'kron"] = {
134731,
},
["Fatiga de batalla"] = {
134732,
206868,
207650,
},
["Disfraz Kor'kron"] = {
134733,
134734,
134736,
141886,
141892,
141893,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Pick Charge Target Summon Dest"] = {
134737,
},
["Semilla de Vida terrestre"] = {
134743,
134745,
},
["Florecimiento de Vida terrestre"] = {
134748,
},
["Zandalari Spell Focus Cosmetic"] = {
134749,
},
["Near Cone Slice"] = {
134751,
196308,
},
["Near Mid Cone Slice"] = {
134752,
196309,
},
["Mid Cone Slice"] = {
134753,
196310,
},
["Far Mid Cone Slice"] = {
134754,
196311,
},
["Dolor de ojo"] = {
134755,
140502,
196306,
203064,
203065,
203066,
203067,
203068,
203069,
203070,
203071,
203072,
203073,
203074,
203075,
203076,
203077,
203079,
229954,
229967,
229968,
247330,
247332,
247358,
247360,
253703,
1249587,
},
["Eye Sentry Pattern"] = {
134757,
196303,
},
["Proc Test"] = {
134760,
381462,
},
["Piedra de duelo pulida de Alimaña"] = {
134761,
},
["Begin Day E Questing"] = {
134764,
},
["Soulbreaker Clean-Up"] = {
134765,
},
["Armas disponibles"] = {
134766,
},
["Cadenas de fe"] = {
134767,
},
["Cólera de la Luz"] = {
134768,
373178,
},
["Begin Day E Questing pt. 2"] = {
134773,
135215,
},
["Drenar"] = {
134776,
180424,
180425,
180445,
180446,
187340,
202658,
202706,
202707,
202716,
202717,
212568,
214427,
215482,
216433,
216435,
222487,
222488,
247739,
247742,
266173,
267237,
308055,
318242,
322065,
326077,
326079,
329085,
330746,
334732,
339460,
339472,
399312,
469376,
},
["Empujón devastador"] = {
134777,
},
["Begin Day E Questing pt. 3"] = {
134783,
},
["Cuervos de Izu"] = {
134784,
134785,
},
["Arremetida de rotura"] = {
134788,
147674,
},
["Familia caída"] = {
134789,
},
["Furia con plumas"] = {
134790,
},
["Orestes Guardian Aura"] = {
134792,
},
["Aenea Guardian Aura"] = {
134793,
},
["Chillido desorientador"] = {
134795,
},
["Berrido de convocación del rey Varian Wrynn"] = {
134796,
},
["Estandarte del rey Varian Wrynn"] = {
134797,
},
["A King Among Men: Summon Varian Guardian"] = {
134798,
},
["A King Among Men: Summon Varian Guardian Nearby"] = {
134799,
},
["Conducto eléctrico"] = {
134800,
134803,
134808,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["Mentalidad del enjambre"] = {
134805,
},
["Clear Death Beam Visual"] = {
134806,
},
["Tower Test"] = {
134807,
},
["Radius Marker (and Bomb)"] = {
134809,
},
["Far Cone Slice"] = {
134814,
196312,
},
["A King Among Men: Trigger Varian - Troteman Found"] = {
134817,
136025,
},
["A King Among Men: Trigger Varian - Hilda Found"] = {
134818,
},
["Energía descargada"] = {
134820,
134821,
137446,
},
["Patada de derribo"] = {
134823,
189467,
197251,
214989,
},
["Discharge Visual"] = {
134824,
134825,
134827,
},
["AK Test"] = {
134830,
},
["Iron Fisted Bunny Report"] = {
134834,
},
["Swarm Mentality Hidden Periodic Trigger Buff"] = {
134835,
},
["Swarm Mentality Creature Counter Hidden Spell"] = {
134836,
},
["A King Among Men: Troteman Kill Credit"] = {
134837,
},
["A King Among Men: Trigger Troteman 01"] = {
134838,
},
["A King Among Men: Trigger Troteman 02"] = {
134839,
},
["A King Among Men: Hilda Kill Credit"] = {
134840,
},
["A King Among Men: Trigger Hilda 01"] = {
134842,
},
["Energy Drain + Meter Visual"] = {
134843,
},
["A King Among Men: Trigger Hilda 02"] = {
134844,
},
["A King Among Men: Trigger Hilda 03"] = {
134845,
},
["A King Among Men: Trigger Hilda 04"] = {
134846,
},
["Mecanimal de fiesta"] = {
134847,
},
["Energía extraña"] = {
134850,
146427,
165313,
226944,
},
["Montura nimbo"] = {
134854,
},
["Grito de guerra Zandalari"] = {
134856,
},
["Campo temporal: Ralentizar"] = {
134858,
},
["Kill Credit: Rommath"] = {
134861,
},
["Kill Credit: Aethas"] = {
134862,
},
["Explosión de barriga"] = {
134864,
134872,
},
["Memory Wine Scene"] = {
134866,
},
["Sucumbir a las emociones"] = {
134867,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Memory Wine Scene: Dummy Aura"] = {
134869,
},
["Pasividad"] = {
134875,
},
["Iniciar vigilancia"] = {
134877,
},
["Descargas de sha"] = {
134878,
},
["Reverse Sha Channeling"] = {
134880,
135844,
},
["Boss Emote - Use Disguise"] = {
134881,
},
["Bombabirra"] = {
134884,
},
["Disfraz de grúmel"] = {
134886,
},
["Fuego de cañón de dragón"] = {
134890,
},
["Espíritu de fuego pandaren"] = {
134892,
},
["Espíritu de aire pandaren"] = {
134894,
},
["Espíritu de tierra pandaren"] = {
134895,
},
["Trigger PANDAREN Trap: Master"] = {
134899,
},
["Trampa pandaren"] = {
134901,
134902,
134903,
134904,
134905,
134906,
},
["¡Abandonar la feria!"] = {
134908,
},
["Guard Area Trigger"] = {
134909,
},
["¡ALBÓNDIGA ENFADADO!"] = {
134911,
},
["Summon Belly Mage"] = {
134914,
},
["Teletransporte a: casa de Bort"] = {
134917,
},
["Charco de brebaje"] = {
134918,
},
["Pisotón sísmico"] = {
134920,
208730,
1257514,
1257517,
1257518,
1257563,
1260174,
1260175,
},
["Destruir aceite de culebra"] = {
134924,
},
["Lanza de Qon el Tenaz"] = {
134927,
},
["Zancudo de la Luna Negra"] = {
134931,
},
["Don't Trigger Again"] = {
134939,
},
["Mr. Bigglesworth Frost Aura"] = {
134940,
},
["Ping Garrosh"] = {
134942,
168783,
},
["Determinación de lacayo"] = {
134944,
},
["Entrenamiento de la IV:7"] = {
134945,
},
["Vientos aulladores"] = {
134947,
136569,
143929,
143937,
288099,
288169,
288199,
289861,
289866,
290053,
290284,
290535,
341355,
341459,
341509,
341510,
},
["Trabazón de sha"] = {
134948,
},
["Shan Kien vs. Player Reverse Sha Channeling"] = {
134949,
},
["Invocar a Garrosh Grito Infernal"] = {
134951,
},
["Aportar metal pesado"] = {
134952,
},
["Tenacidad de bruto"] = {
134953,
},
["Élite Kor'kron"] = {
134954,
},
["Heavy Metal Bunny Report"] = {
134957,
},
["Ping Garrosh - Reaction"] = {
134960,
},
["Garrosh Smells You Area Trigger"] = {
134961,
},
["Salto de Garrosh"] = {
134968,
},
["Apoyo Arcano"] = {
134969,
},
["Micrófono camuflado con ingenio"] = {
134970,
},
["Cosmetic - Heroic Leap Effect"] = {
134971,
},
["Certeza absoluta"] = {
134976,
135080,
},
["Voice of the Gods Scene: Init"] = {
134978,
},
["Voice of the Gods Scene: Dummy Aura"] = {
134979,
},
["Voice of the Gods Scene"] = {
134980,
},
["Meet the Scout: Varian Lands"] = {
134985,
},
["Poción de poder de luchador"] = {
134986,
},
["Poción de astucia de luchador"] = {
134987,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Poción de ardid de luchador"] = {
134989,
},
["Descifrando"] = {
134993,
167981,
303556,
364892,
366214,
366215,
430506,
431005,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["Buen olfato"] = {
134997,
},
["Poción de sanación de luchador"] = {
134998,
},
["Tres cuartos de tarta"] = {
134999,
196307,
},
["Iniciador de incorporealidad incompleto"] = {
135002,
},
["Ray of Frost Cleanup"] = {
135010,
},
["Solución de kafa química de aceleración de Helix"] = {
135011,
},
["Ping Nero"] = {
135012,
},
["Jade Warlord Defeated"] = {
135013,
},
["Lanzar fruta podrida"] = {
135014,
},
["Patada de Garrosh"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Dragón de carrusel"] = {
135022,
},
["Grifo de carrusel"] = {
135023,
},
["Invocar a Lor'themar"] = {
135024,
135204,
138088,
138097,
139721,
282535,
282536,
298486,
301779,
301780,
},
["Múrloc de carrusel"] = {
135025,
},
["Cohete de carrusel"] = {
135026,
},
["Dracoleón de carrusel"] = {
135027,
},
["Clear Shan Kien Aura"] = {
135028,
},
["Arcane Cast Visual - Instant"] = {
135030,
},
["Invocar perro"] = {
135037,
314487,
314496,
},
["Llevando una rosa"] = {
135038,
},
["Flor hermosa"] = {
135040,
307181,
},
["Llevando gafas"] = {
135041,
},
["Llevando un sombrero gracioso"] = {
135042,
},
["Summon Party Machine"] = {
135043,
},
["Ping \"To Catch A Spy\" Actors - 1"] = {
135044,
},
["Ping \"To Catch A Spy\" Actors - 2"] = {
135045,
},
["Ping \"To Catch A Spy\" Actors - 3"] = {
135046,
},
["Ping \"To Catch A Spy\" Actors - 4"] = {
135047,
},
["Ping \"To Catch A Spy\" Actors - 5"] = {
135048,
},
["Ping \"To Catch A Spy\" Actors - 6"] = {
135049,
},
["See the Monkey King"] = {
135050,
},
["Cadenas de prisionero"] = {
135051,
},
["El trono real"] = {
135054,
},
["El mango"] = {
135055,
},
["Salto interdimensional"] = {
135056,
},
["Montar la marra"] = {
135057,
},
["¡Patada!"] = {
135062,
},
["Take Drink - Mogu Melon twist"] = {
135063,
},
["Take Drink - Rusty Dagger"] = {
135064,
},
["Take Drink - Pink Marmot"] = {
135065,
},
["Create Drink - Pink Marmot"] = {
135066,
},
["Create Drink - Rusty Dagger"] = {
135067,
},
["Create Drink - Mogu Melon Twist"] = {
135068,
},
["Find Connelly - Kill Credit"] = {
135069,
},
["Invocar a Connelly"] = {
135070,
},
["Alliance Exit Plane Teleport"] = {
135071,
},
["Invitación a la sala VIP"] = {
135072,
},
["Poción de sanación de luchador megapotente"] = {
135081,
},
["Favor amistoso"] = {
135082,
},
["La marra armónica"] = {
135087,
},
["Generador de algoritmos de predicción de ataques"] = {
135088,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["Atronado"] = {
135091,
135095,
135096,
135098,
},
["Bendición pandaren antigua"] = {
135094,
},
["Darnassus Dome Edge FX"] = {
135099,
},
["Drenar al débil"] = {
135101,
135102,
135103,
},
["Desarmarse"] = {
135104,
140569,
189017,
197795,
334662,
},
["Bomba de llamas"] = {
135110,
217111,
217112,
217113,
217136,
},
["Sacar lanza"] = {
135111,
},
["Extensión de llamas"] = {
135112,
136309,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Invocar a Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Summon Ore from Energized Iron pt. 3"] = {
135122,
},
["Summon Ore from Energized Iron pt. 2"] = {
135123,
},
["Ruby Shards Visual"] = {
135125,
},
["Invocar a Rommath"] = {
135127,
135128,
135130,
135131,
135192,
135195,
135202,
},
["Mano de mago"] = {
135129,
135173,
135174,
135177,
},
["Invocar a Avartu"] = {
135135,
},
["Ego reforzado"] = {
135137,
},
["Instance Portal Dummy"] = {
135139,
135209,
},
["Temple congelado"] = {
135142,
135144,
},
["Trueno aplastante"] = {
135143,
135150,
135151,
135153,
396423,
397110,
436707,
1214324,
1214325,
1214326,
},
["Zona muerta"] = {
135147,
137226,
137227,
137228,
137229,
137230,
137231,
137232,
159952,
},
["Motor de combustión externo"] = {
135148,
135149,
},
["Jugar sucio"] = {
135152,
},
["Giro de bola de cañón"] = {
135154,
135160,
},
["Ride Segacedi"] = {
135155,
},
["Aparejo"] = {
135156,
},
["Campo de sigilo"] = {
135157,
156136,
},
["Anim Replacement - Swim to Fall"] = {
135159,
},
["Divine Bell Completion Phase"] = {
135165,
135167,
135231,
135232,
},
["Dar la alarma"] = {
135166,
179822,
195349,
},
["Invocar a mago darnassiano"] = {
135168,
},
["The Divine Bell - Alliance Scene"] = {
135169,
},
["Jaina's Teleport"] = {
135170,
},
["Lanzar libros"] = {
135171,
},
["Jaina's Teleport Aura"] = {
135172,
},
["Lanzar pociones"] = {
135175,
},
["Lanzar espadas"] = {
135178,
},
["Invocar imagen"] = {
135179,
135180,
135181,
135182,
135183,
135184,
135185,
135186,
135187,
135188,
135189,
135190,
},
["Relámpago de plata"] = {
135193,
},
["Teletransporte a las Cloacas"] = {
135194,
},
["Invocar a Aethas"] = {
135196,
135203,
135278,
138102,
139723,
195454,
},
["Dracohalcón"] = {
135197,
1266372,
},
["Zona muerta: izquierda"] = {
135199,
},
["Invocar a Halduron"] = {
135205,
136045,
},
["Ping Night Elves"] = {
135210,
},
["Teletransporte de Aryna"] = {
135211,
135221,
},
["Invocar a Ishi"] = {
135212,
135214,
},
["Summon Aenea Area Aura"] = {
135216,
},
["Atracabombas"] = {
135219,
135222,
},
["Disparo encantado"] = {
135220,
138781,
},
["Zona muerta: derecha"] = {
135223,
},
["Pulverizador de insectos infalible"] = {
135224,
},
["Zona muerta: atrás"] = {
135225,
159723,
},
["Fragmentos de esquisto"] = {
135226,
140616,
},
["Reacción adversa"] = {
135227,
1286134,
},
["Summon Controller Delay"] = {
135247,
},
["Jefe Ingoo Ingoo"] = {
135248,
},
["Energías aglomeradas"] = {
135250,
},
["Mordisco férreo"] = {
135251,
147568,
147569,
147589,
202293,
250208,
389562,
392733,
},
["Araña osaria gigante"] = {
135254,
},
["Abominación fúngica"] = {
135255,
},
["Baldomero"] = {
135256,
},
["Cachorro cosido"] = {
135257,
},
["Presagista de la Llama"] = {
135258,
},
["Diablillo de fuego de núcleo"] = {
135259,
},
["Progreso de construcción de los elfos de la noche"] = {
135260,
},
["Núcleo de piedraceniza"] = {
135261,
},
["Prole indomada"] = {
135263,
},
["Crominius"] = {
135264,
},
["Guardia de crías Garramortal"] = {
135265,
},
["Glóbulo de Viscidus"] = {
135266,
},
["Ídolo Anubisath"] = {
135267,
},
["Mini destripamentes"] = {
135268,
},
["Disparar una salva"] = {
135269,
161447,
},
["Embestida con vara"] = {
135271,
},
["Invocar a Jaina"] = {
135277,
135295,
135893,
139026,
139027,
139720,
298088,
302560,
302561,
302909,
302911,
356714,
},
["Summon Sunreaver A"] = {
135280,
},
["Summon Sunreaver B"] = {
135281,
},
["Summon Sunreaver C"] = {
135282,
},
["Summon Sunreaver D"] = {
135283,
},
["Summon Sunreaver E"] = {
135284,
},
["Garras y dientes"] = {
135286,
135288,
135601,
162245,
162246,
391602,
},
["Prisión de Escarcha"] = {
135289,
178077,
179056,
197644,
},
["Dynamite Visual"] = {
135290,
},
["Well Fed Bunny Report - NIGHT ELF"] = {
135291,
},
["Émbolo explosivo"] = {
135292,
},
["Trampa de alquitrán"] = {
135299,
187698,
187699,
187700,
256678,
256679,
256682,
256688,
454591,
454592,
454593,
},
["Ciudadano Atracasol evacuado"] = {
135301,
},
["Intimidar a ciudadano Atracasol"] = {
135303,
},
["Acosar a ciudadano Atracasol"] = {
135304,
},
["Registrar soldado caído"] = {
135305,
},
["Insertando esqueje"] = {
135306,
},
["Esqueje insertado"] = {
135307,
135441,
},
["Grafted In Bunny Report"] = {
135308,
},
["Burning Stalker"] = {
135311,
},
["Fuego de pólvora"] = {
135314,
},
["Dracoleón de montar"] = {
135316,
274103,
306164,
},
["Llenar cubo"] = {
135317,
},
["Quemadura de pólvora"] = {
135318,
},
["Fill Bucket Effect"] = {
135319,
},
["Hidratados"] = {
135320,
135437,
},
["Water Bucket Bunny Report"] = {
135321,
},
["Dirt Mound Deposit Check"] = {
135322,
},
["Fertilizar tierra"] = {
135323,
},
["Abofetear a ciudadano Atracasol."] = {
135324,
},
["Suelo fértil"] = {
135325,
135439,
},
["Fertile Ground Bunny Report - NIGHT ELF"] = {
135326,
},
["Lágrima de los sin'dorei"] = {
135330,
},
["HMC Dummy Effect Current Target 5"] = {
135332,
},
["HMC Dummy Effect Current Target 6"] = {
135333,
},
["HMC Dummy Effect Current Target 7"] = {
135334,
},
["HMC Dummy Effect Current Target 8"] = {
135335,
},
["Summon Tak-Tak's Kite B"] = {
135336,
},
["Ñam ñam ñam"] = {
135342,
204726,
},
["Cuchillos sangrientos"] = {
135343,
},
["¡Arráncalo!"] = {
135344,
},
["Hemorragia interna"] = {
135345,
270343,
381627,
381628,
459444,
},
["Ayuda aliada"] = {
135351,
},
["Formación de falange"] = {
135356,
},
["Defensa impenetrable"] = {
135360,
},
["Zona muerta: delante"] = {
135361,
},
["Phalanx Formation - Phalanx Wall Area Trigger"] = {
135363,
},
["Summon Tak-Tak's Kite C"] = {
135364,
},
["Summon Tak-Tak's Kite D"] = {
135365,
},
["Summon Tak-Tak's Kite E"] = {
135366,
},
["Summon Tak-Tak's Kite F"] = {
135367,
},
["Summon Tak-Tak's Kite H"] = {
135368,
},
["Summon Tak-Tak's Kite I"] = {
135369,
},
["Summon Tak-Tak's Kite L"] = {
135370,
},
["Mutilación"] = {
135371,
},
["Mal perdedor"] = {
135372,
135379,
},
["Piqueta giratoria"] = {
135374,
135375,
135402,
},
["Embotellado"] = {
135376,
},
["Summon Fennie's Kite C"] = {
135380,
},
["Incitar a la muchedumbre"] = {
135387,
294312,
},
["Polvo somnoliento encantado"] = {
135388,
},
["Summon Fennie's Kite E"] = {
135390,
},
["Summon Fennie's Kite F"] = {
135391,
},
["Summon Fennie's Kite G"] = {
135392,
},
["Summon Fennie's Kite H"] = {
135393,
},
["Summon Fennie's Kite J"] = {
135394,
},
["Summon Fennie's Kite L"] = {
135395,
},
["Golpe sanguinario"] = {
135396,
},
["Hozen Brawler Ping"] = {
135398,
},
["Hozen Braler - Engaged"] = {
135399,
},
["Impacto de bala de cañón"] = {
135400,
},
["Supermarmota"] = {
135401,
},
["Incitando a la muchedumbre"] = {
135408,
},
["Ping Loose Soil"] = {
135409,
},
["Invocar parra salvaje"] = {
135410,
},
["Night Elf Trap Attack - Boss Emote"] = {
135411,
},
["Arcane Submission Bunny State"] = {
135412,
},
["Arcane Submission"] = {
135413,
135482,
135485,
},
["Gran grifo acorazado"] = {
135416,
},
["Gran dracoleón acorazado"] = {
135418,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["Carga brutal"] = {
135421,
135427,
135429,
198493,
198497,
198803,
221140,
221141,
221143,
247183,
247186,
273429,
273431,
453950,
453951,
453954,
453955,
453958,
1214751,
1214752,
},
["Choque remoto reconfigurado"] = {
135422,
},
["Ping the Jade Warlord"] = {
135423,
},
["Rescatar dracohalcón"] = {
135424,
},
["Apuntar a herir"] = {
135426,
},
["Efecto de hozen-fu"] = {
135430,
},
["Hozen-fu"] = {
135432,
},
["Guardia de honor"] = {
135433,
},
["Bota en la cabeza"] = {
135434,
135865,
},
["Asfíxialos"] = {
135443,
135444,
},
["Lanzar sandía podrida"] = {
135446,
},
["¡Eres escoria!"] = {
135451,
},
["Abandon The Monkey King"] = {
135452,
},
["Charge Main Tank"] = {
135454,
},
["Tañendo"] = {
135456,
135822,
},
["Lanzar explosivo inestable"] = {
135458,
},
["Update Phases"] = {
135460,
143944,
155164,
190978,
284644,
294488,
295441,
295442,
296611,
368681,
370256,
},
["Radius Marker (with arrow)"] = {
135464,
135913,
},
["Trigger NIGHT ELF Trap: Master"] = {
135471,
},
["Trampa de los elfos de la noche"] = {
135474,
135475,
135476,
135477,
135478,
135479,
},
["Necessary Breaks Trigger"] = {
135480,
},
["Summon Anduin 2"] = {
135481,
},
["Necessary Breaks: Oil Leak"] = {
135483,
},
["Enraizado"] = {
135484,
203239,
213150,
325933,
430160,
431769,
1213157,
1250253,
},
["Kill Me Awesome"] = {
135488,
},
["Entangliing Root Visual"] = {
135489,
},
["Impacto de guja"] = {
135492,
},
["Twinbraid Kill Credit"] = {
135493,
},
["Mal aliento"] = {
135499,
135500,
142994,
184464,
188476,
200781,
200786,
200789,
208504,
208505,
219583,
219598,
221303,
221304,
253679,
},
["Periodic Abort Trigger"] = {
135501,
136793,
180212,
},
["Trigger Connelly Farewell"] = {
135505,
},
["Trigger Connelly Greeting"] = {
135506,
},
["Juegos mentales"] = {
135507,
323673,
323701,
323705,
323706,
323707,
337051,
375901,
375902,
375903,
375904,
375905,
440339,
},
["Raíces antiguas"] = {
135508,
},
["Pensamientos atormentados"] = {
135510,
},
["Exploding Crates - Flying"] = {
135512,
},
["Géiser de petróleo"] = {
135514,
271735,
},
["¡Reforzad el ataque!"] = {
135522,
},
["Ímpetu de combate"] = {
135524,
},
["Cuerpo reforjado"] = {
135529,
},
["Quarrypounder Ejector Seat Landing"] = {
135530,
},
["Alma reforjada"] = {
135531,
},
["Mente reforjada"] = {
135532,
},
["Hot Oil Cauldron Ride Vehicle Aura"] = {
135539,
},
["Transformación de Ishi"] = {
135541,
135543,
},
["Escudo roto"] = {
135542,
1294563,
},
["Barrera de fuerza"] = {
135545,
210716,
227173,
1213815,
},
["Misil guiado"] = {
135546,
135547,
},
["Embate con guja"] = {
135552,
135554,
135555,
135577,
135578,
135579,
},
["Fire Hose"] = {
135553,
},
["Reforged Marker"] = {
135556,
},
["Gujaceleste"] = {
135563,
135564,
135580,
135581,
},
["Cazador grácil"] = {
135568,
},
["Manos livianas"] = {
135569,
},
["Vientos impetuosos"] = {
135570,
135583,
136161,
136574,
136590,
136591,
136592,
136596,
137654,
137656,
137710,
137711,
376346,
382118,
383871,
384910,
384935,
384940,
384946,
385154,
467341,
1254670,
},
["Invocar antárboles salvajes"] = {
135571,
},
["Agujero de gusano portátil"] = {
135572,
},
["Atraer objetivo a agujero de gusano"] = {
135573,
136095,
136096,
136097,
136308,
},
["Cohete de racimo"] = {
135574,
136109,
136110,
136284,
136297,
},
["Cosmética del navío de guerra"] = {
135575,
},
["Extra Action Button Cover Spell"] = {
135576,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["Granada"] = {
135592,
273918,
273919,
},
["Bomba de relámpagos"] = {
135594,
136023,
136307,
257531,
257663,
257664,
257665,
257666,
257667,
265488,
265489,
265490,
272301,
273978,
},
["Río de dolor"] = {
135595,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["Mina terrestre portátil"] = {
135599,
136106,
136107,
},
["Desplegar oveja detonante"] = {
135604,
},
["Detonar oveja"] = {
135605,
},
["Secretos imperecederos"] = {
135607,
},
["Avivar llama"] = {
135614,
},
["Pierre"] = {
135615,
138824,
139196,
},
["Disparo de artillería"] = {
135616,
285928,
},
["Ímpetu de carga"] = {
135617,
},
["Golpe ganador"] = {
135619,
},
["Gran maleficio"] = {
135625,
135626,
},
["Periodic Garrosh Yell"] = {
135627,
},
["Onda de sha"] = {
135628,
135629,
135630,
},
["Escoba de fuego de palanca"] = {
135631,
135632,
},
["Ishi se transforma"] = {
135638,
},
["Embelesar a Amber"] = {
135641,
},
["Embelesar a Mishka"] = {
135642,
},
["Venganza imperecedera"] = {
135643,
},
["5.1 Finale Scene - Horde"] = {
135648,
},
["Bala de francotirador"] = {
135651,
},
["Punto de mira de francotirador"] = {
135652,
},
["Embelesar a Sully"] = {
135653,
},
["Colocar cohetes"] = {
135654,
},
["Colocar bombas"] = {
135655,
},
["Colocar escobas de fuego"] = {
135656,
},
["Invocar atracabombas"] = {
135657,
},
["Invocar escobas de fuego"] = {
135658,
},
["Invocar cohetes"] = {
135659,
},
["Time Expired Keep Working - Boss Emote"] = {
135660,
},
["Manual Labor Boss Emote"] = {
135661,
},
["Progress Rate Boss Emote"] = {
135662,
},
["A King Among Men: Varian Guardian Controller"] = {
135668,
},
["Thrall Guardian Aura"] = {
135669,
},
["Bofetada de yak"] = {
135675,
},
["Quest - Generic Quest Ping Self"] = {
135677,
},
["Machaque de yak"] = {
135679,
135686,
},
["Cadena de difusión"] = {
135681,
135990,
135991,
135992,
135993,
135994,
},
["Descarga frenética"] = {
135683,
136361,
136366,
136372,
136391,
136395,
138706,
389675,
389678,
},
["Invocar a Solete"] = {
135687,
},
["Palo volador del teniente Jacobson"] = {
135688,
},
["Palo volador"] = {
135690,
},
["Plus Five Boss Emote"] = {
135697,
},
["Portal Effect: Domination Point"] = {
135702,
},
["Gran mención de Los Pescadores"] = {
135704,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Summon Fetching Stick"] = {
135709,
},
["Gran mención de la Operación: Muro de escudos"] = {
135710,
},
["Gran mención de la Ofensiva de Dominancia"] = {
135711,
},
["Gran mención de Los Eremitas"] = {
135712,
},
["Gran mención de la Orden del Dragón Nimbo"] = {
135713,
},
["Gran mención de Los Labradores"] = {
135714,
},
["Gran mención del Shadopan"] = {
135715,
},
["Gran mención de Los Augustos Celestiales"] = {
135716,
},
["Gran mención del Loto Dorado"] = {
135717,
},
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Gran mención de Los Klaxxi"] = {
135719,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["Llamarada de sha"] = {
135738,
135750,
135753,
135766,
135767,
},
["Carga del maestro del acero"] = {
135739,
135749,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["Giro triturador"] = {
135742,
135743,
158128,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Prevention Aura - Snake Oil"] = {
135752,
},
["Sha Blaze Effect Radius"] = {
135754,
},
["Salvación del protector"] = {
135755,
135759,
135760,
135763,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Devastación Sha"] = {
135769,
},
["Aura Tall - Yellow [BASE]"] = {
135770,
},
["Zona de sha"] = {
135771,
},
["See Thrall"] = {
135772,
},
["Duda acuciante"] = {
135773,
},
["Marca de Orestes"] = {
135774,
},
["Desesperación acuciante"] = {
135775,
},
["Miedo acuciante"] = {
135778,
},
["Tristeza infinita"] = {
135779,
135784,
135811,
},
["Pesadillas infinitas"] = {
135780,
135809,
},
["Bloodhilt Kill Credit"] = {
135785,
},
["Defeat the Metal Brewer"] = {
135786,
},
["Battleground Kill Credit - Mine"] = {
135787,
},
["Battleground Kill Credit - Kotmogu"] = {
135788,
},
["Anduin - Guardian Aura"] = {
135789,
},
["Generic Effects Spell 01"] = {
135790,
135800,
},
["Generic Effects Spell 02"] = {
135791,
135801,
},
["See Tong's Food in Tavern"] = {
135796,
},
["Tong Holding Food"] = {
135797,
},
["Monkey King Statue Spell"] = {
135798,
},
["Alliance Epilogue Scene"] = {
135799,
},
["See Jewel Chest in Tavern"] = {
135804,
136145,
},
["Quest Completion Check"] = {
135812,
136398,
142214,
},
["Lion's Landing: Varian Scene - Summon Varian"] = {
135814,
},
["Launch Quest: The Sacred Mallet (tracking)"] = {
135819,
},
["Kill Credit: The Harmonic Ointment"] = {
135823,
},
["Defensa construida"] = {
135824,
},
["Kill Credit: The Head"] = {
135825,
},
["Kill Credit: The Handle"] = {
135826,
},
["Rebuilding the Mallet - Clean-up"] = {
135827,
},
["Reconstruir la marra"] = {
135828,
},
["Lion's Landing: Varian Scene - Summon Anduin"] = {
135829,
},
["Lion's Landing: Varian Scene - Summon Hilda"] = {
135830,
},
["Lanzar llave inglesa"] = {
135831,
149413,
150705,
194498,
258674,
313230,
313245,
313248,
313249,
458855,
469792,
},
["Tromba de mortero de Bertha"] = {
135832,
135833,
135834,
135835,
135836,
135837,
135838,
},
["Desesperación absoluta"] = {
135839,
135841,
135842,
136067,
335713,
},
["Quest - VoEB 5.1 - Sha Pool Effect"] = {
135840,
},
["Inevitabilidad"] = {
135843,
253021,
278683,
279720,
305128,
321432,
407295,
407341,
407343,
407346,
407347,
407348,
411784,
},
["Encender B.E.R.T.H.A."] = {
135845,
},
["Advice Prevention Aura"] = {
135846,
},
["Olas interminables"] = {
135847,
135848,
},
["Día"] = {
135850,
},
["Aprensión"] = {
135852,
135853,
},
["Pub Discovery Credit"] = {
135854,
},
["5.1 Finale Scene - Alliance"] = {
135858,
},
["Efecto de Frenesí de acero"] = {
135863,
},
["Frenesí de acero"] = {
135864,
},
["Barrido de hoja"] = {
135867,
},
["Aroma de vientos reconfortantes"] = {
135874,
},
["Incienso de vientos reconfortantes"] = {
135877,
},
["Aroma de tormenta aulladora"] = {
135879,
},
["Incienso de tormenta aulladora"] = {
135880,
},
["Incienso de vientos reconfortantes encendido"] = {
135881,
},
["Incienso de tormenta aulladora encendido"] = {
135882,
},
["Comentario condescendiente"] = {
135883,
},
["Bizmo's Boom Room Teleport Trap Call"] = {
135884,
},
["Invocar portal a Darnassus"] = {
135888,
},
["¡Sin invitación!"] = {
135891,
},
["What Had To Be Done"] = {
135894,
},
["What Had To Be Done - Scene, Clean-up"] = {
135895,
},
["Abandon The Divine Bell"] = {
135896,
},
["Bizmo's Boom Room Teleport Trap"] = {
135898,
},
["Sha Explosion"] = {
135902,
},
["Sparkly"] = {
135903,
},
["Invocar a Fennie"] = {
135912,
},
["Domination Point: Garrosh Scene - Summon Garrosh"] = {
135915,
},
["Domination Point: Garrosh Scene - Summon Rak'gor"] = {
135916,
},
["Domination Point: Garrosh Scene - Summon Vol'jin"] = {
135917,
},
["Domination Point: Garrosh Scene - Summon Kor'kron Bodyguard"] = {
135919,
},
["One Last Grasp - Scene"] = {
135923,
},
["One Last Grasp - Scene Clean Up"] = {
135924,
},
["Palabra Sagrada: Castigo"] = {
135925,
},
["Scenario Breadcrumb - Horde"] = {
135926,
},
["Scenario Breadcrumb - Alliance"] = {
135927,
},
["Pesar"] = {
135928,
135929,
},
["Poder desatado"] = {
135931,
136038,
190922,
190923,
206477,
229511,
232697,
277340,
1226834,
1259196,
},
["Arrebato emocional"] = {
135932,
311537,
},
["A King Among Men: Summon Alliance Flag"] = {
135933,
},
["The Might of the Warchief: Summon Horde Flag"] = {
135934,
},
["Aperitivo para alimañas de Ella"] = {
135935,
},
["Alliance Fire Warning Area Trigger"] = {
135942,
},
["Horde Fire Warning Area Trigger"] = {
135943,
},
["Haters Gonna Hate Trigger"] = {
135947,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["Lion's Landing: Cinematic"] = {
135953,
},
["Domination Point: Horde Landing Cinematic"] = {
135954,
135955,
},
["JLR Hotfix 000"] = {
135956,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["Ping Bouncers Reject"] = {
135963,
},
["Ping Bouncers Admission"] = {
135964,
},
["[DND] A.C.E. Kit"] = {
135965,
},
["[DND] A.C.E. Jets"] = {
135966,
},
["Rifle de haz"] = {
135967,
},
["Embelesar a Kromthar"] = {
135968,
},
["Embelesar a Nazgrim"] = {
135969,
},
["General Trigger 11 to Valve Bunny"] = {
135988,
},
["General Trigger 12 to Valve Bunny"] = {
135989,
},
["Intelecto aumentado 550"] = {
136002,
},
["Agilidad aumentada 550"] = {
136003,
},
["Fuerza aumentada 550"] = {
136004,
},
["Trap Randomizer"] = {
136005,
},
["Cosmetic - Putting Out Fires"] = {
136006,
},
["Cosmetic - Putting Out Fires Backpack"] = {
136007,
},
["Furia creciente"] = {
136010,
137502,
1271687,
1271783,
1271788,
1271796,
},
["Intro Scene"] = {
136027,
137570,
236522,
},
["Meter Visual Level 2"] = {
136034,
},
["Meter Visual Level 3"] = {
136035,
},
["Golpe primordial"] = {
136037,
},
["Cancel Intro Scene"] = {
136039,
},
["Crear jugo de sapo"] = {
136040,
},
["Disfraz Sargerei: cancelar"] = {
136041,
},
["Play Scene: Arcane Trail Path"] = {
136043,
},
["Charco mutagénico"] = {
136049,
},
["Sangre deforme"] = {
136050,
},
["Cuajar sangre"] = {
136051,
},
["The Might of the Warchief: Garrosh Guardian Controller"] = {
136065,
},
["The Might of the Warchief: Complete"] = {
136066,
},
["Hit By Missile"] = {
136076,
},
["Tag Bell Credit"] = {
136077,
},
["Embelesar a Perno"] = {
136078,
},
["Embelesar a Kiryn"] = {
136079,
},
["Embelesar a Shokia"] = {
136080,
},
["Destripaheridas"] = {
136081,
},
["Aguja e hilo"] = {
136083,
},
["Sentir debilidad"] = {
136084,
},
["Carga de vapor"] = {
136085,
},
["Gracia del arquero"] = {
136086,
},
["Reconstituyente"] = {
136087,
},
["Mortojo"] = {
136088,
174410,
175633,
256037,
256038,
256039,
256044,
321460,
},
["Vista Arcana"] = {
136089,
180443,
227080,
},
["Talismán del ensalmador"] = {
136090,
},
["Valor caballeresco"] = {
136091,
},
["Durabilidad superior"] = {
136092,
},
["Escrutinio"] = {
136102,
136105,
350238,
350271,
350523,
},
["Sha Ripple"] = {
136112,
136114,
136115,
},
["Red Fog Beast Invisibility"] = {
136116,
},
["Yellow Fog Beast Invisibility"] = {
136117,
},
["Blue Fog Beast Invisibility"] = {
136118,
},
["Flor carmesí"] = {
136122,
},
["Ráfaga de ámbar"] = {
136123,
313751,
},
["Alliance Banner Visual"] = {
136126,
},
["Horde Banner Visual"] = {
136127,
},
["Summon Fog Beast - Red"] = {
136128,
},
["Summon Fog Beast - Yellow"] = {
136129,
},
["Summon Fog Beast - Blue"] = {
136130,
},
["Parachute Backpack"] = {
136133,
},
["Auto Fire"] = {
136139,
136140,
},
["Meet the Scout: Varian Exit Spell"] = {
136142,
},
["Invitación a la Arena Liza'gar"] = {
136143,
},
["Invitación al Club de Lucha de Bizmo"] = {
136144,
},
["Invitación empapada de sangre"] = {
136149,
},
["Freeze Cyclone"] = {
136153,
},
["Púa cáustica"] = {
136154,
},
["Encender ciclón"] = {
136159,
},
["Gran grifo"] = {
136163,
},
["Gran dracoleón"] = {
136164,
},
["Happiness Cosmetic"] = {
136169,
},
["Armadura de ámbar"] = {
136174,
},
["Represalia de ámbar"] = {
136175,
},
["Mutación"] = {
136178,
184894,
},
["Vista aguda"] = {
136180,
378004,
},
["Vista dañada"] = {
136181,
},
["Sinapsis mejorada"] = {
136182,
},
["Sinapsis atenuada"] = {
136183,
},
["Huesos robustos"] = {
136184,
},
["Huesos frágiles"] = {
136185,
},
["Mente clara"] = {
136186,
307873,
319507,
337707,
373445,
},
["Mente confusa"] = {
136187,
297387,
307784,
},
["Descarga de arena"] = {
136189,
136190,
138739,
138740,
141264,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["Cancel Aura - Memory of Shadowmoon"] = {
136200,
},
["Cancel Aura - Memory of Blade's Edge"] = {
136201,
},
["Cancel Aura - Memory of Netherstorm"] = {
136202,
},
["Mutar a Primordius"] = {
136203,
137060,
},
["Glándulas ventrales"] = {
136210,
136211,
},
["Wrathion - OCL - Add Prismatic Socket Dummy"] = {
136212,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Landing"] = {
136214,
},
["Vejiga de gas"] = {
136215,
},
["Gas cáustico"] = {
136216,
},
["Espinas ácidas"] = {
136218,
},
["Deflagración ácida"] = {
136219,
136220,
136856,
},
["Jade Guardian Reset Check"] = {
136223,
},
["Glándulas patógenas"] = {
136225,
},
["Patógeno volátil"] = {
136228,
136231,
},
["Whole Room Slice 1"] = {
136232,
},
["Whole Room Slice 2"] = {
136233,
},
["Whole Room Slice 3"] = {
136234,
},
["Whole Room Slice 4"] = {
136235,
},
["Whole Room Slice 5"] = {
136236,
},
["Whole Room Slice 6"] = {
136237,
},
["Whole Room Slice 7"] = {
136238,
},
["Whole Room Slice 8"] = {
136239,
},
["Whole Room Slice 9"] = {
136240,
},
["Whole Room Slice 10"] = {
136241,
},
["Whole Room Slice 11"] = {
136242,
138534,
},
["Whole Room Slice 12"] = {
136243,
138535,
},
["Whole Room Slice 13"] = {
136244,
138536,
},
["Acelerón metabólico"] = {
136245,
458915,
},
["Pústulas en erupción"] = {
136246,
},
["Erupción de pústula"] = {
136247,
136248,
136249,
140499,
351094,
352095,
},
["Laberinto de plataformas de Durumu"] = {
136251,
136315,
},
["Legendary Events Cleanup Spell [INTERNAL ONLY]"] = {
136262,
},
["Puntos de honor +250"] = {
136267,
},
["Ojo de sierpe rutilante"] = {
136269,
},
["Ojo de sierpe luciente"] = {
136270,
},
["Ojo de sierpe empecinado"] = {
136272,
},
["Ojo de sierpe tenso"] = {
136273,
},
["Ojo de sierpe de asesino"] = {
136274,
},
["Ojo de sierpe misterioso"] = {
136275,
},
["Llamada de Tortos"] = {
136294,
},
["Jaina Guardian Aura"] = {
136299,
},
["Jinyu Trap Kill Credit for Achievement"] = {
136300,
},
["Dwarf Trap Kill Credit for Achievement"] = {
136301,
},
["Pandaren Trap Kill Credit for Achievement"] = {
136302,
},
["Gnome Trap Kill Credit for Achievement"] = {
136303,
},
["Night Elf Trap Kill Credit for Achievement"] = {
136304,
},
["Antorcha de la fuerza apagada"] = {
136312,
},
["Volver a encender antorcha de la fuerza"] = {
136313,
},
["Brawl Sound - Alliance, Pre-Fight (DNT)"] = {
136328,
},
["Brawl Sound - Horde, Fight (DNT)"] = {
136329,
},
["Arco de nova"] = {
136338,
149180,
},
["Nube de tormenta"] = {
136340,
136345,
139900,
139901,
},
["Escudo estático"] = {
136341,
136342,
136343,
},
["Desbloquear puerta"] = {
136344,
331794,
331798,
440990,
440994,
},
["Guided Missile"] = {
136348,
136352,
},
["Flaming Head Visuals"] = {
136354,
},
["Explosión de cabeza llameante"] = {
136356,
136365,
},
["Flaming Head Periodic"] = {
136369,
},
["Scared Pterodactyl Aura"] = {
136371,
},
["Bouncing Bolt Bounced"] = {
136373,
},
["Forest Hozen Reputation"] = {
136375,
},
["Toque de la hoja ritual"] = {
136377,
},
["Bonus de Nalak"] = {
136381,
},
["Botín de Nalak"] = {
136382,
139693,
},
["Invocar cabezas flameantes"] = {
136387,
},
["Bouncing Bolt Trigger"] = {
136397,
},
["Segunda oportunidad de Taradormi"] = {
136399,
},
["Vociferador de cielos acorazado"] = {
136400,
},
["Manipulación mogu"] = {
136401,
},
["Summon Flaming Heads SetFacing"] = {
136402,
},
["Taradormi - Go Back in Time Flag"] = {
136404,
},
["Taradormi - Back to the Future Flag"] = {
136406,
},
["Taradormi - Go Back in Time Teleport"] = {
136407,
},
["Taradormi - Back to the Future Teleport"] = {
136408,
},
["Reverse Cast Attack Me"] = {
136412,
},
["Alma de Gara'jal"] = {
136423,
},
["Polimorfia: cabra"] = {
136426,
136794,
},
["Kirin Tor Perimeter Ward Area Trigger Aura"] = {
136427,
},
["Kirin Tor Perimeter Ward Player Ping"] = {
136430,
},
["Ojos del Kirin Tor"] = {
136432,
},
["Cargar resguardo de perímetro del Kirin Tor"] = {
136436,
},
["Choque potenciado"] = {
136438,
136607,
},
["Kirin Tor Perimeter Ward Despawn Ping"] = {
136440,
},
["Invocar cuernoatroz"] = {
136443,
296977,
300562,
},
["Carga de cuernoatroz"] = {
136444,
136649,
295093,
295094,
},
["Sangre congelada"] = {
136449,
136450,
136451,
136452,
136520,
137664,
295795,
},
["Piel del saurok"] = {
136461,
138496,
},
["Engendro de Horridonte"] = {
136471,
},
["Contradisparo"] = {
136473,
142699,
147362,
173892,
426240,
},
["Mella ígnea"] = {
136475,
447395,
},
["Tajo de fusión"] = {
136478,
},
["Invocar espíritu torturado"] = {
136481,
296099,
},
["Llamando a la bestia"] = {
136483,
136776,
137428,
},
["Grimorio de Ráfaga"] = {
136484,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["Detonar espíritu"] = {
136486,
},
["Tótem de Nova de relámpagos"] = {
136487,
160854,
160864,
},
["Reverse Cast Twisted Spirit Summon"] = {
136488,
},
["Demosaurio de tiro"] = {
136496,
136497,
136499,
136529,
260709,
290895,
},
["Arnés de demosaurio"] = {
136503,
},
["Destrero espantoso"] = {
136505,
},
["Torturar espíritu"] = {
136506,
140433,
},
["Portal Oscuro"] = {
136508,
},
["¡Libertad!"] = {
136510,
170624,
264137,
},
["Maleficio de confusión"] = {
136512,
136513,
},
["Jump to Nest Edge"] = {
136518,
},
["Force Demon Creator to Ride Me"] = {
136522,
149079,
152139,
154279,
155737,
164022,
164023,
167605,
167606,
248281,
265716,
287276,
},
["Safety Net Trigger"] = {
136524,
},
["Invocar a esclavo saurok"] = {
136527,
},
["Arma conflagrada"] = {
136528,
136538,
},
["Poción"] = {
136533,
396981,
},
["Pisotear cucaracha Ihgaluk"] = {
136535,
},
["Ihgaluk Roach Aura"] = {
136536,
},
["Attack Dummy!"] = {
136537,
},
["Llevando un huevo"] = {
136540,
158066,
298895,
},
["Inspiración del Teniente"] = {
136542,
},
["Invocar bola de relámpagos"] = {
136543,
},
["Altar Destroyed Burst Visual"] = {
136545,
},
["Fetid Meat Pile Visual"] = {
136547,
},
["Vinculación de fetiche"] = {
136549,
},
["Zandalari Altar Destruction Effect"] = {
136550,
},
["Vincular a fetiche"] = {
136551,
},
["Invocar gusano de sangre"] = {
136552,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 1x"] = {
136553,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 2x"] = {
136554,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 3x"] = {
136555,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 4x"] = {
136556,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 5x"] = {
136557,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 6x"] = {
136558,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 7x"] = {
136559,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 8x"] = {
136560,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 9x"] = {
136561,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 10x"] = {
136562,
},
["Inmundicia"] = {
136563,
136565,
136571,
142661,
144064,
144066,
},
["Zandalari Altar 3 Credit"] = {
136567,
},
["Emitir inmundicia"] = {
136568,
136595,
},
["Descarga congelada"] = {
136572,
136573,
},
["Aguja de espíritus"] = {
136578,
},
["Triturar alma"] = {
136579,
152979,
},
["Haz de alma"] = {
136580,
136924,
192474,
231203,
232216,
232239,
232645,
245286,
250751,
259786,
},
["Choque de alma"] = {
136581,
},
["Chistera de la Luna Negra"] = {
136583,
},
["Kill Credit: Direhorn vs Devilsaur"] = {
136588,
},
["Llamar a Ripi"] = {
136597,
},
["Inmundicia temblorosa élite"] = {
136598,
},
["Gorro de pesca de la Luna Negra"] = {
136600,
},
["Soltar bandera"] = {
136601,
},
["Alzaos"] = {
136602,
},
["Mirada severa"] = {
136603,
136616,
136618,
136619,
},
["Subyugar pterodáctilo"] = {
136605,
136631,
},
["Resguardo de Atracasol"] = {
136608,
},
["Sunreaver Perimeter Ward Player Ping"] = {
136609,
},
["Sunreaver Perimeter Ward Despawn Ping"] = {
136610,
},
["Cargar resguardo de perímetro Atracasol"] = {
136611,
},
["Sunreaver Perimeter Ward Area Trigger Aura"] = {
136612,
},
["Domar dinosaurio"] = {
136613,
},
["Despawn Corpses"] = {
136624,
},
["Ira atormentada"] = {
136625,
183418,
1300590,
},
["Capa de los Atracasol"] = {
136626,
136627,
136628,
136629,
136635,
137123,
},
["Oscurecer"] = {
136630,
},
["Give Pterodactyl Participant Quest Credit"] = {
136633,
},
["Loa de ferocidad"] = {
136638,
},
["Loa de complexión"] = {
136642,
},
["Ihgaluk Alfa"] = {
136643,
},
["Veneno viviente"] = {
136645,
136646,
1284207,
1284209,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
1292441,
},
["Venomous Effusion Cosmetic Aura"] = {
136647,
},
["Liberar loa"] = {
136648,
},
["Canalizar hacia el prisionero"] = {
136650,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Cargando capacitador"] = {
136652,
},
["Carga desgarradora"] = {
136653,
136654,
164641,
164643,
168186,
168187,
406315,
406317,
406318,
406358,
406362,
406365,
406370,
406372,
406373,
406999,
413076,
},
["Aprehensión de ojo avizor"] = {
136655,
},
["Aprehendido"] = {
136657,
},
["Soul Rides Vehicle"] = {
136660,
},
["Choque de alma: revertir"] = {
136661,
},
["Capacitador sobrecargado"] = {
136667,
},
["Líder espiritual"] = {
136671,
},
["Spirit Claws Area Aura"] = {
136672,
},
["Capacitador drenado"] = {
136674,
},
["Garras espirituales"] = {
136676,
},
["Dejar inconsciente"] = {
136679,
},
["Tajo fulminante"] = {
136680,
},
["Cling to Wall"] = {
136684,
},
["Invocar murciélagos"] = {
136685,
136686,
},
["Loto de luna"] = {
136690,
136714,
136721,
137191,
137192,
452921,
},
["Cadenas electrificadas"] = {
136695,
},
["Cancel Mogu Manipulation on Death"] = {
136703,
},
["Invocar escombros de tumba"] = {
136705,
},
["Abominación descontrolada"] = {
136709,
},
["Peste mortal"] = {
136710,
},
["Invocar ancestros resucitados"] = {
136715,
},
["Luz solar llameante"] = {
136719,
},
["Esporas de somnolencia"] = {
136722,
1292223,
},
["Asustar a vociferador de cielos"] = {
136726,
},
["Estampida fantasma"] = {
136727,
136736,
},
["Lightning Elemental Cosmetic"] = {
136731,
140753,
},
["Cosmetic - Freeze Legs (no anim)"] = {
136732,
140658,
},
["Estampida de dinosaurio fantasma"] = {
136733,
136734,
136745,
},
["Machacar ofrenda Zandalari"] = {
136735,
},
["Runa de la tormenta"] = {
136737,
},
["Doble barrido"] = {
136739,
136740,
136741,
136770,
138772,
138773,
138774,
143940,
162138,
162139,
162140,
251022,
251023,
260604,
260605,
260606,
307289,
307291,
307292,
},
["Lightning Shackles - Left Arm"] = {
136746,
},
["Costillas de saurok"] = {
136747,
138398,
},
["Loa poderoso"] = {
136749,
136931,
},
["Grilletes: brazo derecho"] = {
136750,
},
["Tromba cósmica"] = {
136752,
136768,
137164,
137749,
1260286,
1260290,
1260301,
1260306,
1260741,
1263393,
1263614,
1263632,
},
["Garras fulminantes"] = {
136753,
},
["Robar alma"] = {
136754,
136756,
136757,
136758,
160590,
257226,
1242825,
1242826,
1242827,
1242828,
1242829,
1242830,
1242962,
1249995,
1297627,
1297628,
1297629,
},
["Muerte del dios mole"] = {
136755,
},
["Impacto de carga de cuernoatroz"] = {
136759,
},
["Ciudadano guerrero"] = {
136760,
},
["Cuernoatroz imparable"] = {
136762,
},
["Ídolo de enlace de espíritu"] = {
136764,
},
["Cornada triple"] = {
136767,
138768,
260610,
},
["Poción Zandalari"] = {
136772,
},
["Ferocidad de jaguar"] = {
136775,
},
["Velocidad de jaguar"] = {
136777,
},
["Acechador jaguar"] = {
136778,
},
["Punto débil"] = {
136780,
136781,
238068,
},
["Star"] = {
136783,
},
["JZ TEST - Path Area Trigger"] = {
136785,
},
["Clamor del trueno"] = {
136789,
334564,
334566,
334568,
378241,
421740,
},
["Emancipación Arcana"] = {
136792,
136798,
136804,
},
["Sanación jurásica"] = {
136797,
138770,
259417,
},
["Sewer Shark Spawn Spell"] = {
136802,
},
["Alertar bestia de batalla"] = {
136803,
136805,
},
["Carga de bestia de batalla"] = {
136809,
},
["Embelesar vociferador de cielos"] = {
136810,
},
["Invocar basilisco"] = {
136811,
217612,
361074,
},
["Olor a carne"] = {
136816,
136818,
384425,
},
["Grito bestial"] = {
136817,
},
["¡Enjambre de sáuridos!"] = {
136820,
},
["Lanza del relámpago"] = {
136828,
},
["¡PLOF!"] = {
136831,
},
["Veneno de sáurido"] = {
136832,
271876,
},
["Empuje"] = {
136833,
},
["Spear Mouth Visual"] = {
136834,
},
["Saltar al punto de salto de Gronn"] = {
136835,
},
["Malignidad"] = {
136840,
1304459,
1311537,
1311539,
1311540,
1312662,
},
["Deflagración de moco"] = {
136841,
193938,
},
["Colisión poderosa"] = {
136844,
},
["Látigo de relámpagos"] = {
136845,
136846,
136850,
137499,
201097,
201099,
201100,
201101,
201308,
212014,
212015,
},
["Quicksilver Area Trigger"] = {
136849,
},
["Mirada de muerte"] = {
136854,
},
["Retenido"] = {
136857,
293892,
},
["Summon Saurok Add"] = {
136858,
},
["Coraza de armadura reflectante"] = {
136865,
},
["Vapuleo de doble filo"] = {
136866,
137328,
137330,
139973,
139976,
},
["Vendavales violentos"] = {
136867,
136869,
136876,
136877,
136879,
136889,
},
["Escudo poderoso"] = {
136868,
},
["Embate de cola"] = {
136870,
1283467,
},
["Lightning Rod Summon Cosmetic"] = {
136873,
},
["Lightning Rod Transform"] = {
136874,
},
["Invocar vara de relámpagos"] = {
136875,
},
["Botín de Pandaria"] = {
136882,
142482,
142560,
142941,
142943,
144838,
145121,
145125,
145997,
146584,
148761,
149038,
149039,
149040,
149041,
149044,
149045,
149050,
149051,
},
["Damage Self 50%"] = {
136890,
},
["Call Lightning (Cosmetic, 4.0 scale)"] = {
136891,
},
["Invocar tumba de hielo"] = {
136893,
136929,
},
["Hojas cubiertas de mercurio"] = {
136897,
},
["Create Shockwave - Center"] = {
136900,
},
["Asalto glacial"] = {
136903,
136904,
136910,
136911,
279854,
279855,
279856,
378947,
379024,
379029,
},
["Ataque de torbellino"] = {
136905,
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["Conjuro de Gura"] = {
136909,
},
["Aparición de mercurio"] = {
136912,
},
["Recogiendo un trepador venenoso"] = {
136915,
},
["Elegir objetivo para Pisotón de sacudida"] = {
136916,
},
["Create Shockwave - Leftmost"] = {
136920,
},
["Create Shockwave - Rightmost"] = {
136921,
},
["Efecto de pantalla de Congelamiento"] = {
136926,
},
["Despejar tumbas"] = {
136927,
},
["Cambio de alma"] = {
136930,
136947,
357516,
357521,
},
["Jugadores cercanos"] = {
136936,
},
["Captura de alma"] = {
136945,
},
["Siendo devorado"] = {
136946,
},
["Desplazar"] = {
136948,
139110,
139214,
140583,
1266107,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["Tirar al trepador"] = {
136950,
},
["Anillo de ánima"] = {
136954,
136955,
136956,
136957,
136958,
136959,
136960,
136962,
138671,
138672,
138673,
138674,
138675,
138676,
138978,
},
["Lanzamiento de clamabestias"] = {
136963,
},
["Explosión de caldera a rebosar"] = {
136965,
},
["Exploding Cauldron Bowl"] = {
136966,
},
["Loot Pterodactyl Hatchling Ping"] = {
136968,
},
["Succión de resonancia"] = {
136970,
},
["Espíritu interior"] = {
136972,
},
["See Spirits Within (Mod Aura Vision 1)"] = {
136973,
},
["Puesta de sol"] = {
136975,
148541,
148546,
232549,
},
["Rugido de libertad"] = {
136976,
},
["Desangramiento"] = {
136978,
136979,
136981,
137689,
137690,
137691,
137692,
137696,
},
["Infusión de sangre"] = {
136980,
143294,
151116,
151118,
164669,
164670,
164671,
164672,
164673,
164674,
169500,
202017,
202018,
202020,
252215,
1293969,
1298484,
},
["Luna"] = {
136982,
},
["Imbuyendo de loa"] = {
136988,
},
["Sanación de las Sombras"] = {
136993,
},
["Invocar ensamblaje desactivado"] = {
136994,
137688,
},
["Mutágeno mortal"] = {
136995,
},
["Invocar ensamblaje enterrado"] = {
136996,
137672,
},
["Invocar ensamblaje estropeado"] = {
136997,
137701,
},
["Invocar ensamblaje pesaroso"] = {
136998,
137695,
},
["Ojo ardiente encontrado"] = {
137002,
},
["Moon Fade Out"] = {
137003,
},
["Caballero de la Muerte"] = {
137005,
205352,
},
["Caballero de la Muerte de Escarcha"] = {
137006,
},
["Caballero de la Muerte profano"] = {
137007,
},
["Caballero de la Muerte de Sangre"] = {
137008,
},
["Druida"] = {
137009,
226997,
302329,
462069,
},
["Druida guardián"] = {
137010,
462071,
1256993,
},
["Druida feral"] = {
137011,
462070,
1256992,
},
["Druida de restauración"] = {
137012,
462073,
1256995,
},
["Druida de equilibrio"] = {
137013,
462068,
1256996,
},
["Cazador"] = {
137014,
226996,
295682,
462080,
},
["Cazador con Maestría de bestias"] = {
137015,
},
["Cazador de puntería"] = {
137016,
462081,
1256940,
},
["Cazador de supervivencia"] = {
137017,
462082,
1256941,
},
["Mago"] = {
137018,
226995,
462084,
},
["Mago de Fuego"] = {
137019,
169830,
},
["Mago de Escarcha"] = {
137020,
169831,
},
["Mago arcano"] = {
137021,
169832,
462083,
1256909,
},
["Monje maestro cervecero"] = {
137023,
462087,
1256978,
1258153,
},
["Monje tejedor de niebla"] = {
137024,
428200,
462090,
1258138,
},
["Monje viajero del viento"] = {
137025,
462091,
1222923,
1258122,
},
["Paladín"] = {
137026,
205358,
226994,
462092,
},
["Paladín de reprensión"] = {
137027,
412314,
462096,
1258011,
},
["Paladín de protección"] = {
137028,
462095,
1256936,
1305063,
},
["Paladín sagrado"] = {
137029,
428076,
462093,
1258016,
},
["Sacerdote"] = {
137030,
226993,
462097,
},
["Sacerdote sagrado"] = {
137031,
462099,
1238052,
},
["Sacerdote de disciplina"] = {
137032,
462098,
1256903,
},
["Sacerdote de las Sombras"] = {
137033,
},
["Pícaro de sutileza"] = {
137035,
316590,
462105,
1256946,
},
["Pícaro forajido"] = {
137036,
462104,
1256947,
},
["Pícaro de asesinato"] = {
137037,
462102,
1256950,
},
["Chamán"] = {
137038,
226987,
462106,
},
["Chamán de restauración"] = {
137039,
462110,
1256945,
},
["Chamán elemental"] = {
137040,
462107,
1231772,
},
["Chamán de mejora"] = {
137041,
462108,
1214207,
},
["Brujo"] = {
137042,
157902,
157903,
226977,
462112,
462481,
},
["Brujo de aflicción"] = {
137043,
462111,
1256906,
},
["Brujo de demonología"] = {
137044,
462113,
1256907,
},
["Sobrecargar conductos"] = {
137045,
137073,
137146,
137150,
138032,
139872,
},
["Brujo de destrucción"] = {
137046,
462114,
1256908,
},
["Guerrero"] = {
137047,
205410,
226978,
299981,
452193,
458015,
458018,
462116,
},
["Guerrero de protección"] = {
137048,
462119,
1256935,
1258163,
},
["Guerrero de armas"] = {
137049,
299985,
462115,
1256919,
},
["Guerrero de furia"] = {
137050,
462117,
1257520,
},
["Primordius Proximity Check"] = {
137051,
137052,
},
["Ojo ciego encontrado"] = {
137053,
},
["Ojogélido encontrado"] = {
137054,
},
["Destruir cántaro de almas"] = {
137063,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["Cántaro de almas"] = {
137065,
},
["Lanza arrojada"] = {
137066,
164100,
173418,
173419,
261710,
},
["Imbuir de vida"] = {
137068,
},
["Recuperar lanza"] = {
137070,
137072,
},
["Lanza giratoria"] = {
137077,
137079,
162055,
162057,
162058,
},
["Arcane Orb - Visual"] = {
137078,
},
["Test Spell 2"] = {
137080,
193646,
},
["Calor corporal"] = {
137084,
},
["Bruma"] = {
137086,
},
["Ojo pálido encontrado"] = {
137089,
},
["Summon Fog Beast - White [DNT]"] = {
137090,
},
["White Fog Beast Invisibility"] = {
137092,
},
["Espíritu inquieto"] = {
137093,
137094,
146317,
467006,
467224,
468414,
1215055,
},
["Atravesar el velo"] = {
137095,
341274,
341275,
1245483,
},
["Revelado"] = {
137097,
192752,
216744,
332361,
359243,
386150,
413175,
},
["Mod Scale 10%"] = {
137098,
},
["Vincular agua"] = {
137099,
137100,
},
["Shipyard Progression Scenario - Night Skybox"] = {
137101,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Agarre de ultratumba"] = {
137110,
137111,
137112,
},
["Lightning Surge Periodic"] = {
137113,
},
["Pararrayos"] = {
137114,
260073,
260074,
260075,
278205,
278206,
278207,
301502,
301503,
311249,
311250,
356703,
359032,
372142,
372839,
374873,
374875,
385313,
385314,
385316,
386178,
386179,
386180,
396282,
396284,
396289,
396290,
443471,
443472,
443473,
443498,
443503,
1249381,
1316412,
1316413,
1316415,
},
["Invocar espíritu inquieto"] = {
137116,
},
["Florecer loto de luna"] = {
137118,
},
["Entrar en sarcófago cercano"] = {
137119,
},
["Drenar espíritu"] = {
137125,
137128,
138872,
310163,
319310,
},
["Nube negra de adorno"] = {
137126,
},
["Invocar espíritu drenador"] = {
137127,
},
["Estrella aplastante"] = {
137129,
137130,
139561,
139565,
408310,
468978,
468981,
},
["Columna de trueno"] = {
137132,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Invocar a Alatrueno"] = {
137136,
140559,
},
["Estado de estrella"] = {
137138,
138039,
138140,
},
["Tajo de espíritu"] = {
137140,
137560,
},
["Cielo estrellado"] = {
137141,
137193,
},
["Anillo de trueno"] = {
137142,
224862,
},
["Agua conductiva"] = {
137145,
137168,
137276,
137277,
137340,
137676,
137694,
137978,
138470,
138568,
138647,
},
["Circuitos sobrecargados"] = {
137153,
137169,
137170,
137171,
137176,
140210,
},
["Phase 1 - Rendezvous"] = {
137156,
},
["Phase 2 Credit"] = {
137157,
},
["Phase 3 Credit"] = {
137158,
},
["Scenario Completion Credit"] = {
137159,
139547,
140173,
},
["Lanzamiento atronador"] = {
137161,
137167,
137173,
137175,
137180,
137370,
137371,
140567,
140580,
140594,
140595,
140597,
140605,
140606,
140612,
},
["Ráfaga de luz"] = {
137165,
194445,
197716,
251580,
427601,
427603,
452204,
452206,
1227876,
},
["Transformación bendita"] = {
137181,
137198,
137199,
},
["Generic - Despawn Persistent Area Auras (100 yards)"] = {
137182,
},
["Cielo soleado"] = {
137183,
},
["Invocar Mirada severa"] = {
137185,
},
["Relámpago enfocado"] = {
137194,
137389,
137399,
137422,
137423,
137425,
137429,
137437,
139203,
139206,
139209,
139210,
139233,
193611,
193617,
201297,
201301,
215630,
215631,
215632,
338322,
},
["Ocultar loto de luna"] = {
137195,
},
["Reaparecer loto de luna"] = {
137196,
},
["Invocar Halcón de Sangre Atracasol"] = {
137197,
},
["Espíritu loa bendito"] = {
137200,
137201,
137202,
137203,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["Fuego y azufre"] = {
137209,
196408,
348519,
348528,
348532,
348539,
351808,
351810,
351811,
351824,
351833,
},
["Montar la estatua"] = {
137217,
},
["Montar en pterodáctilo volador"] = {
137218,
},
["Sobrecarga de arrabio"] = {
137221,
},
["Floor Teleport Dummy"] = {
137222,
137234,
},
["Summon Paired Teleport Orb"] = {
137223,
},
["Lightning Ball Transform"] = {
137224,
},
["Llevando la cabeza"] = {
137225,
},
["Summon Downward Transport Stalker"] = {
137235,
},
["Forma jurásica"] = {
137237,
138771,
},
["Dardo somnífero"] = {
137238,
},
["Summon Upward Transport Stalker"] = {
137239,
},
["Caparazón rajado"] = {
137240,
},
["Cargar contra pared"] = {
137241,
137242,
137243,
137244,
},
["Create Zandalari Pursuer"] = {
137245,
},
["Clearcasting Trigger"] = {
137248,
},
["Máscara espíritu"] = {
137251,
138860,
},
["Centinela"] = {
137254,
139808,
157609,
199130,
206817,
232176,
232185,
232398,
236348,
271783,
284720,
284721,
284727,
284728,
285846,
298200,
301410,
385438,
389539,
393504,
393505,
393506,
450369,
450387,
1253599,
1277684,
},
["Moganita cargada"] = {
137257,
},
["Force Passengers Back to Thunderwing"] = {
137258,
},
["Soltar moganita cargada"] = {
137259,
},
["Esencia de moganita"] = {
137262,
},
["Give Player Jump on Me Button"] = {
137264,
},
["Periodic Button Tech Applicator"] = {
137265,
},
["Jump to Ship"] = {
137266,
},
["Voz del Rey del Trueno"] = {
137270,
},
["Transformación ensombrecida"] = {
137271,
137284,
},
["Create Zandalari Pursuers Wave 2"] = {
137272,
},
["Create Zandalari Pursuers Wave 3"] = {
137273,
},
["Los Tesoros del Rey del Trueno"] = {
137275,
},
["Sarcophagus Effect Dummy"] = {
137278,
},
["General Trigger 5 to Current Target"] = {
137279,
},
["¡Enterrado vivo!"] = {
137280,
},
["Selector de hechizo"] = {
137281,
},
["Marca de Taoshi"] = {
137282,
},
["Bendición del cuernoatroz"] = {
137291,
},
["Bendición de la hidra"] = {
137292,
},
["Bendición del halcón"] = {
137293,
},
["Cefalea"] = {
137294,
1251620,
1251622,
1251623,
},
["Trigger Guardian Tak'u Event"] = {
137295,
},
["Master Buff"] = {
137296,
},
["Desplegar bomba de maná táctica"] = {
137297,
137487,
137489,
},
["See Tactical Mana Bomb Placement - Boat Locations"] = {
137298,
137515,
},
["Sacrificio final"] = {
137299,
137345,
299890,
304729,
306800,
318234,
322352,
},
["Ofrenda bendita"] = {
137303,
},
["Golem Event - Fire Beam"] = {
137304,
},
["Golem Event - Earth Beam"] = {
137305,
},
["Golem Event - Water Beam"] = {
137306,
},
["Golem Event - Wind Beam"] = {
137307,
},
["Cancelar día"] = {
137308,
},
["Infiltrarse en el Muelle Aguaturbia"] = {
137309,
140639,
140683,
},
["Create Zandalari Pursuer Boss"] = {
137310,
},
["Ambush Override Aura"] = {
137312,
},
["Ping Boss For Dismount"] = {
137316,
},
["Escudo de fuerza Arcana amarillo"] = {
137317,
},
["Tejedor de niebla"] = {
137319,
198920,
223241,
226727,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Barrera de espíritus"] = {
137329,
273040,
},
["Bestia de pesadillas"] = {
137332,
137341,
137375,
},
["Invocar espíritu de guerrero mogu"] = {
137333,
},
["Ira de Kros"] = {
137334,
},
["Saurok Death Trigger"] = {
137335,
},
["Explosión de bomba de maná táctica"] = {
137337,
137486,
137488,
},
["Thunderstorm - Test"] = {
137343,
},
["Ira de los loa"] = {
137344,
137347,
},
["Quemando barcos de la Alianza"] = {
137346,
},
["Remove Tak'u's Aura"] = {
137348,
},
["Remove Tak'u's Wind Buff"] = {
137349,
},
["Espíritu loa ensombrecido"] = {
137350,
137351,
137352,
137353,
137395,
137520,
},
["Remove Tak'u's Fire Buff"] = {
137355,
},
["Remove Tak'u's Earth Buff"] = {
137356,
},
["Remove Tak'u's Water Buff"] = {
137357,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Alma marcada"] = {
137359,
352316,
450629,
},
["Recoger objetos"] = {
137373,
},
["Detonación de Relámpago enfocado"] = {
137374,
139211,
},
["Lightning Field Trigger"] = {
137377,
},
["Face Breath Point"] = {
137379,
},
["Lurker State"] = {
137380,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Rompecombos"] = {
137384,
262107,
},
["Summon Mogu Warrior Spirit (Beam)"] = {
137386,
},
["Engendrar rondador"] = {
137387,
},
["Ofrenda ensombrecida"] = {
137390,
137407,
},
["Despertar a los rondadores"] = {
137394,
},
["Oscurecer rondadores"] = {
137396,
},
["Ira de los espíritus"] = {
137397,
137400,
137402,
1308093,
1308125,
1308437,
1308479,
1308639,
},
["Shadowed Time Out Visual"] = {
137398,
},
["Luz del día"] = {
137401,
137403,
137432,
137493,
137494,
138801,
138803,
138804,
138822,
138823,
},
["Lágrimas del sol"] = {
137404,
137405,
138744,
138745,
138746,
},
["Exponer a los rondadores"] = {
137406,
140128,
},
["Abanico de llamas"] = {
137408,
137409,
},
["Radiancia llameante"] = {
137410,
137411,
137474,
137475,
139412,
155277,
155382,
155484,
},
["Llamas de pasión"] = {
137412,
137414,
137415,
137416,
137417,
},
["Cometa de hielo"] = {
137418,
137419,
137420,
137495,
137722,
137723,
137739,
138795,
138797,
138798,
138799,
140855,
170032,
217919,
217920,
217921,
217922,
217925,
217928,
217929,
218390,
231413,
231414,
231419,
},
["Hielo derretido"] = {
137421,
},
["Granizo de flechas"] = {
137424,
137509,
},
["Shadowy Suicide - Visual Only"] = {
137426,
},
["Guardian Tak'u 0% Energy"] = {
137430,
},
["Guardian Tak'u - Regen Energy"] = {
137431,
},
["Controlar a Horridonte"] = {
137433,
137442,
137443,
137444,
},
["Face Suen"] = {
137436,
137724,
},
["Sombras heladas"] = {
137439,
137440,
137725,
},
["Explosivos entregados"] = {
137441,
},
["Invocar orbe de control"] = {
137445,
137447,
137448,
137449,
},
["Follow Slowing Aura"] = {
137450,
},
["Reverse Cast Follow Slowing Aura"] = {
137451,
},
["Golem Re-Animate Dust Explosion"] = {
137453,
},
["Advance to Step 3"] = {
137454,
},
["Rugido penetrante"] = {
137457,
138766,
260344,
393832,
458092,
1281531,
},
["Rugido temible"] = {
137458,
},
["Fuego del dragón"] = {
137463,
137578,
},
["Cólera de cuernoatroz"] = {
137464,
137518,
},
["Olas de la hidra"] = {
137465,
},
["Ráfagas de halcón"] = {
137466,
137537,
137539,
},
["See Tactical Mana Bomb Placement - Crate Locations"] = {
137467,
137513,
},
["See Tactical Mana Bomb Placement - Construct Locations"] = {
137468,
137514,
},
["Wall Explosion Scene Phase"] = {
137469,
},
["Event Dummy Controller"] = {
137470,
},
["Carousel Ride Cheer"] = {
137471,
},
["Fusible de luz"] = {
137472,
},
["Detonar bomba"] = {
137473,
},
["Enervación atronadora"] = {
137476,
137477,
},
["Stand Variation 0 Loop"] = {
137478,
},
["Fisura de relámpagos"] = {
137479,
137480,
137484,
137485,
139464,
139467,
139468,
140031,
},
["Escena de explosión de muro"] = {
137490,
},
["Infierno nuclear"] = {
137491,
137492,
137524,
},
["Hail of Arrows Targetting"] = {
137496,
},
["Pedir comida"] = {
137500,
},
["Construyendo un ensamblaje"] = {
137503,
},
["Explosión de gola"] = {
137505,
254970,
},
["Haz de espíritu de fuego"] = {
137508,
137511,
139895,
254971,
254979,
255007,
255008,
265455,
265456,
267305,
},
["Cadena rota"] = {
137522,
},
["Quemando barcos de la Horda"] = {
137523,
},
["Explosión de muro"] = {
137525,
},
["Alimentar a la prole"] = {
137528,
},
["Conducción de Relámpago enfocado"] = {
137530,
},
["Fuerza de la marea"] = {
137531,
137715,
137716,
137717,
137718,
138688,
138689,
140863,
220628,
220636,
220638,
246729,
277044,
277045,
},
["Invocar a chispa de poder"] = {
137538,
},
["Tornado Start-Up"] = {
137540,
},
["Charged Bolt Periodic"] = {
137543,
},
["Invocar metal energizado"] = {
137544,
},
["Lanzar metal energizado"] = {
137545,
},
["Fijando objetivo de Lanzar metal energizado"] = {
137547,
},
["Wall Exploded: Scenario Credit"] = {
137548,
},
["Ganas de vivir"] = {
137551,
},
["Caparazón de cristal"] = {
137552,
137633,
137648,
398391,
},
["Oondasta Bonus"] = {
137554,
},
["Overwhelming Power Visual Effect"] = {
137557,
},
["Cargando los cristales de visión"] = {
137564,
231646,
},
["Panda rojo"] = {
137568,
},
["Intro Scene Completion"] = {
137571,
},
["Interrumpir"] = {
137574,
183752,
183781,
195439,
218903,
287410,
324694,
},
["Nivel de conducto"] = {
137581,
137606,
137607,
137611,
139271,
139272,
139273,
},
["DEBUG - Evaluate Modifier Tree"] = {
137583,
},
["Transportista de cargamento"] = {
137589,
},
["Tempus Repit"] = {
137590,
},
["Haste Trigger"] = {
137592,
},
["Fortitude Trigger"] = {
137594,
},
["Activador de carga de Golpe de relámpagos"] = {
137595,
},
["Protección del Rey del Trueno"] = {
137598,
},
["Thunder Forge Channel"] = {
137599,
},
["Combat Dummy Count Down"] = {
137600,
},
["Controller Aura"] = {
137601,
},
["Electrocución"] = {
137604,
155201,
161769,
259218,
267955,
267956,
268020,
275489,
275490,
288312,
288313,
297543,
297551,
299131,
300211,
300242,
300642,
301726,
303951,
304064,
385258,
395488,
464506,
470700,
1218322,
1220419,
},
["Agua electrificada"] = {
137605,
137608,
137609,
137610,
141086,
141087,
141088,
141089,
141090,
141091,
141092,
141093,
292964,
303471,
362970,
398760,
1215071,
1215089,
1215124,
1215137,
},
["Suelo traicionero"] = {
137614,
137629,
},
["Invasión de la Legión POI 1"] = {
137615,
208133,
},
["Transformación de ritualista"] = {
137618,
137898,
137899,
137900,
137902,
137903,
137904,
137906,
137944,
137945,
137946,
137947,
137948,
137949,
137951,
137952,
137953,
137954,
137955,
137956,
137957,
137958,
137959,
137960,
},
["Desactivando"] = {
137622,
163144,
163163,
163346,
243086,
285353,
298538,
298555,
298557,
314180,
322744,
332183,
362310,
374872,
407415,
439889,
440034,
1247229,
1249674,
},
["Trigger Guardian Tak'u Event - Instruction"] = {
137624,
},
["Lanzamiento de Potenciación de relámpagos"] = {
137625,
},
["Trigger Guardian Tak'u Event - Instruction - Stop"] = {
137628,
},
["Trigger Guardian Tak'u Event - Reset Scout"] = {
137630,
},
["Impacto de Potenciación de relámpagos"] = {
137631,
},
["¡Sobrecarga!"] = {
137632,
140973,
140974,
201434,
201436,
210538,
213896,
215428,
277473,
277474,
387977,
460582,
474419,
474430,
474432,
1300222,
},
["Sewer Entrance/Exit Visual"] = {
137634,
},
["Travel to TK Citadel"] = {
137635,
},
["Travel to Sewer Entrance"] = {
137636,
},
["Tormenta, Tierra y Fuego"] = {
137639,
138080,
138081,
138083,
138104,
138121,
138123,
138130,
178452,
178453,
196860,
229852,
229860,
229861,
229862,
231627,
411102,
},
["Alma ensombrecida"] = {
137650,
},
["Devolver lanza"] = {
137651,
137712,
137713,
137714,
},
["Ira de batalla"] = {
137653,
186480,
251350,
261175,
277038,
357870,
455869,
456513,
1234585,
},
["Lanza incrustada"] = {
137658,
},
["Astillas"] = {
137665,
137667,
150184,
150185,
155148,
1254194,
1308853,
1312363,
1312853,
1312868,
1313394,
},
["Aparición de ojo de Durumu"] = {
137674,
139077,
},
["[TEST] Burst of Speed"] = {
137681,
137682,
},
["Defensa debilitada"] = {
137683,
},
["Launch Spear Targeting"] = {
137684,
},
["Ability Controller"] = {
137719,
},
["Trigger Lu'lin"] = {
137720,
},
["Trigger Suen"] = {
137721,
},
["Cancel Submerge"] = {
137726,
},
["Kill Credit: Scout Captain Elsia"] = {
137728,
},
["Arremetida con hacha"] = {
137732,
},
["Vómito de Escarcha."] = {
137733,
137734,
},
["Light of Day Controller"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["Vómito Arcano"] = {
137742,
137743,
},
["Magia acuciante"] = {
137746,
},
["Elixir de la luna de jade"] = {
137755,
},
["Grebas de acero embrujadas"] = {
137766,
},
["Cimera de acero embrujada"] = {
137767,
},
["Botines de acero embrujados"] = {
137768,
},
["Gran yelmo de acero embrujado"] = {
137769,
},
["Botas de guerra de acero embrujadas"] = {
137770,
},
["Protegecabezas de acero embrujado"] = {
137771,
},
["Guanteletes escamados artesanales de Gladiador infame"] = {
137772,
},
["Yelmo escamado artesanal de Gladiador infame"] = {
137773,
},
["Musleras escamadas artesanales de Gladiador infame"] = {
137774,
},
["Sobrehombros escamados artesanales de Gladiador infame"] = {
137775,
},
["Cinto de crueldad artesanal de Gladiador infame"] = {
137776,
},
["Cinto de meditación artesanal de Gladiador infame"] = {
137777,
},
["Grebas de prontitud artesanales de Gladiador infame"] = {
137778,
},
["Grebas de meditación artesanales de Gladiador infame"] = {
137779,
},
["Brazales de destreza artesanales de Gladiador infame"] = {
137780,
},
["Brazales de meditación artesanales de Gladiador infame"] = {
137781,
},
["Coselete ornamentado artesanal de Gladiador infame"] = {
137782,
},
["Guantes ornamentados artesanales de Gladiador infame"] = {
137783,
},
["Cimera ornamentada artesanal de Gladiador infame"] = {
137784,
},
["Quijotes ornamentados artesanales de Gladiador infame"] = {
137785,
},
["Bufas ornamentadas artesanales de Gladiador infame"] = {
137786,
},
["Faja de precisión artesanal de Gladiador infame"] = {
137787,
},
["Faja de destreza artesanal de Gladiador infame"] = {
137788,
},
["Botas de guerra de crueldad artesanales de Gladiador infame"] = {
137789,
},
["Botas de guerra de prontitud artesanales de Gladiador infame"] = {
137790,
},
["Avambrazos de competencia artesanales de Gladiador infame"] = {
137791,
},
["Avambrazos de prontitud artesanales de Gladiador infame"] = {
137792,
},
["Pechera de placas artesanal de Gladiador infame"] = {
137793,
},
["Guanteletes de placas artesanales de Gladiador infame"] = {
137794,
},
["Yelmo de placas artesanal de Gladiador infame"] = {
137795,
},
["Musleras de placas artesanales de Gladiador infame"] = {
137796,
},
["Sobrehombros de placas artesanales de Gladiador infame"] = {
137797,
},
["Guantes de pellejo de dragón artesanales de Gladiador infame"] = {
137809,
},
["Yelmo de pellejo de dragón artesanal de Gladiador infame"] = {
137810,
},
["Musleras de pellejo de dragón artesanales de Gladiador infame"] = {
137811,
},
["Togas de pellejo de dragón artesanales de Gladiador infame"] = {
137812,
},
["Bufas de pellejo de dragón artesanales de Gladiador infame"] = {
137813,
},
["Cinturón de meditación artesanal de Gladiador infame"] = {
137814,
},
["Guardapiés de cuero artesanales de meditación del Gladiador infame"] = {
137815,
},
["Ataduras de meditación artesanales de Gladiador infame"] = {
137816,
},
["Guantes de pellejo de kodo artesanales de Gladiador infame"] = {
137817,
},
["Yelmo de pellejo de kodo artesanal de Gladiador infame"] = {
137818,
},
["Musleras de pellejo de kodo artesanales de Gladiador infame"] = {
137819,
},
["Togas de pellejo de kodo artesanales de Gladiador infame"] = {
137820,
},
["Bufas de pellejo de kodo artesanales de Gladiador infame"] = {
137821,
},
["Cinturón de crueldad artesanal de Gladiador infame"] = {
137822,
},
["Guardapiés de cuero artesanales de prontitud del Gladiador infame"] = {
137823,
},
["Ataduras de destreza artesanales de Gladiador infame"] = {
137824,
},
["Guantes de pellejo de vermis artesanales de Gladiador infame"] = {
137825,
},
["Yelmo de pellejo de vermis artesanal de Gladiador infame"] = {
137826,
},
["Musleras de pellejo de vermis artesanales de Gladiador infame"] = {
137827,
},
["Togas de pellejo de vermis artesanales de Gladiador infame"] = {
137828,
},
["Bufas de pellejo de vermis artesanales de Gladiador infame"] = {
137829,
},
["Pretina de crueldad artesanal de Gladiador infame"] = {
137830,
},
["Botas de prontitud artesanales de Gladiador infame"] = {
137831,
},
["Brazaletes de precisión artesanales de Gladiador infame"] = {
137832,
},
["Guantes de piel de hierro artesanales de Gladiador infame"] = {
137833,
},
["Yelmo de piel de hierro artesanal de Gladiador infame"] = {
137834,
},
["Musleras de piel de hierro artesanales de Gladiador infame"] = {
137835,
},
["Bufas de piel de hierro artesanales de Gladiador infame"] = {
137836,
},
["Guerrera de piel de hierro artesanal de Gladiador infame"] = {
137837,
},
["Guantes de piel de cobre artesanales de Gladiador infame"] = {
137838,
},
["Yelmo de piel de cobre artesanal de Gladiador infame"] = {
137839,
},
["Musleras de piel de cobre artesanales de Gladiador infame"] = {
137840,
},
["Bufas de piel de cobre artesanales de Gladiador infame"] = {
137841,
},
["Guerrera de piel de cobre artesanal de Gladiador infame"] = {
137842,
},
["Pretina de precisión artesanal de Gladiador infame"] = {
137843,
},
["Botas de crueldad artesanales de Gladiador infame"] = {
137844,
},
["Brazaletes de prontitud artesanales de Gladiador infame"] = {
137845,
},
["Guerrera de cuero artesanal de Gladiador infame"] = {
137846,
},
["Guantes de cuero artesanales de Gladiador infame"] = {
137847,
},
["Yelmo de cuero artesanal de Gladiador infame"] = {
137848,
},
["Musleras de cuero artesanales de Gladiador infame"] = {
137849,
},
["Bufas de cuero artesanales de Gladiador infame"] = {
137850,
},
["Ligas de crueldad artesanales de Gladiador infame"] = {
137851,
},
["Ligas de precisión artesanales de Gladiador infame"] = {
137852,
},
["Escarpes de crueldad artesanales de Gladiador infame"] = {
137853,
},
["Escarpes de prontitud artesanales de Gladiador infame"] = {
137854,
},
["Guardamuñecas de prontitud artesanales de Gladiador infame"] = {
137855,
},
["Guardamuñecas de precisión artesanales de Gladiador infame"] = {
137856,
},
["Armadura de anillas artesanal de Gladiador infame"] = {
137857,
},
["Guanteletes de anillas artesanales de Gladiador infame"] = {
137858,
},
["Yelmo de anillas artesanal de Gladiador infame"] = {
137859,
},
["Leotardos de anillas artesanales de Gladiador infame"] = {
137860,
},
["Bufas de anillas artesanales de Gladiador infame"] = {
137861,
},
["Guardarrenes de meditación artesanales de Gladiador infame"] = {
137862,
},
["Guardapiés de malla artesanales de prontitud del Gladiador infame"] = {
137863,
},
["Guardapiés de malla artesanales de meditación del Gladiador infame"] = {
137864,
},
["Bandas de destreza artesanales de Gladiador infame"] = {
137865,
},
["Bandas de meditación artesanales de Gladiador infame"] = {
137866,
},
["Armadura de cota guarnecida artesanal de Gladiador infame"] = {
137867,
},
["Guanteletes de cota guarnecida artesanales de Gladiador infame"] = {
137868,
},
["Yelmo de cota guarnecida artesanal de Gladiador infame"] = {
137869,
},
["Leotardos de cota guarnecida artesanales de Gladiador infame"] = {
137870,
},
["Bufas de cota guarnecida artesanales de Gladiador infame"] = {
137871,
},
["Armadura eslabonada artesanal de Gladiador infame"] = {
137872,
},
["Guanteletes eslabonados artesanales de Gladiador infame"] = {
137873,
},
["Yelmo eslabonado artesanal de Gladiador infame"] = {
137874,
},
["Leotardos eslabonados artesanales de Gladiador infame"] = {
137875,
},
["Bufas eslabonadas artesanales de Gladiador infame"] = {
137876,
},
["Guardarrenes de crueldad artesanales de Gladiador infame"] = {
137877,
},
["Armadura de malla artesanal de Gladiador infame"] = {
137878,
},
["Guanteletes de malla artesanales de Gladiador infame"] = {
137879,
},
["Yelmo de malla artesanal de Gladiador infame"] = {
137880,
},
["Leotardos de malla artesanales de Gladiador infame"] = {
137881,
},
["Bufas de malla artesanales de Gladiador infame"] = {
137882,
},
["Invocar Esencia de tormenta"] = {
137883,
},
["Invocar elemental de relámpagos"] = {
137885,
145000,
191716,
391410,
},
["Blood Beam Cosmetic"] = {
137886,
},
["Completar misión"] = {
137887,
161822,
161870,
162463,
165885,
165887,
165888,
167134,
175965,
175966,
175967,
175968,
175970,
175971,
175972,
198751,
213132,
225108,
225113,
233096,
274764,
274765,
274766,
274767,
274768,
290060,
290061,
290062,
290063,
295644,
302885,
323455,
323456,
323457,
378000,
409235,
453167,
1234949,
1248080,
1301639,
1301640,
},
["Jeremy's Test Missile"] = {
137888,
},
["Force Cast Threat"] = {
137890,
},
["Destino retorcido"] = {
137891,
137893,
137943,
137950,
137962,
137963,
137964,
137965,
137967,
137972,
137975,
137986,
},
["Difusión de relámpagos"] = {
137905,
},
["Manteo de crueldad artesanal de Gladiador infame"] = {
137907,
},
["Manteo de destreza artesanal de Gladiador infame"] = {
137908,
},
["Cordón de crueldad artesanal de Gladiador infame"] = {
137909,
},
["Cordón de precisión artesanal de Gladiador infame"] = {
137910,
},
["Cordón de meditación artesanal de Gladiador infame"] = {
137911,
},
["Botines de crueldad artesanales de Gladiador infame"] = {
137912,
},
["Botines de prontitud artesanales de Gladiador infame"] = {
137913,
},
["Botines de meditación artesanales de Gladiador infame"] = {
137914,
},
["Esposas de precisión artesanales de Gladiador infame"] = {
137915,
},
["Esposas de destreza artesanales de Gladiador infame"] = {
137916,
},
["Esposas de meditación artesanales de Gladiador infame"] = {
137917,
},
["Mantón de crueldad artesanal de Gladiador infame"] = {
137918,
},
["Mantón de destreza artesanal de Gladiador infame"] = {
137919,
},
["Mantón de meditación artesanal de Gladiador infame"] = {
137920,
},
["Manoplas de seda artesanales de Gladiador infame"] = {
137921,
},
["Capucha de seda artesanal de Gladiador infame"] = {
137922,
},
["Calzas de seda artesanales de Gladiador infame"] = {
137923,
},
["Toga de seda artesanal de Gladiador infame"] = {
137924,
},
["Amito de seda artesanal de Gladiador infame"] = {
137925,
},
["Guantes de tela lunar artesanales de Gladiador infame"] = {
137926,
},
["Yelmo de tela lunar artesanal de Gladiador infame"] = {
137927,
},
["Leotardos de tela lunar artesanales de Gladiador infame"] = {
137928,
},
["Toga de tela lunar artesanal de Gladiador infame"] = {
137929,
},
["Manto de tela lunar artesanal de Gladiador infame"] = {
137930,
},
["Guantes de satén artesanales de Gladiador infame"] = {
137931,
},
["Caperuza de satén artesanal de Gladiador infame"] = {
137932,
},
["Leotardos de satén artesanales de Gladiador infame"] = {
137933,
},
["Toga de satén artesanal de Gladiador infame"] = {
137934,
},
["Manto de satén artesanal de Gladiador infame"] = {
137935,
},
["Capa de prontitud artesanal de Gladiador infame"] = {
137936,
},
["Capa de destreza artesanal de Gladiador infame"] = {
137937,
},
["Manoplas de tejido vil artesanales de Gladiador infame"] = {
137938,
},
["Capucha de tejido vil artesanal de Gladiador infame"] = {
137939,
},
["Calzas de tejido vil artesanales de Gladiador infame"] = {
137940,
},
["Vestiduras de tejido vil artesanales de Gladiador infame"] = {
137941,
},
["Amito de tejido vil artesanal de Gladiador infame"] = {
137942,
},
["Bloody Explosion (REALLY HUGE)"] = {
137968,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Niebla encubridora"] = {
137973,
288812,
336556,
},
["Arenizo viviente"] = {
137977,
},
["Sangre tóxica"] = {
137980,
169218,
169267,
170759,
210504,
210505,
395997,
},
["Sangre abisal"] = {
137981,
},
["Electrically Charged Creature Counter Hidden Spell"] = {
137982,
},
["Electrically Charged Hidden Periodic Trigger Buff"] = {
137983,
},
["Llamar al trueno"] = {
137984,
137997,
},
["Electricidad estática"] = {
137985,
212190,
258886,
258888,
381965,
},
["Trigger Ritual Lightning"] = {
137992,
137993,
},
["Relámpagos de ritual de larga distancia"] = {
137994,
},
["Relámpagos de ritual de corta distancia"] = {
137995,
},
["Explosión enfocada"] = {
137996,
138000,
181912,
181913,
181927,
188043,
204468,
204471,
204483,
209932,
},
["Trampa de Bola de Fuego"] = {
138001,
},
["Fluidez"] = {
138002,
},
["Anular magia"] = {
138004,
176476,
1256009,
1256026,
1269637,
1277795,
1277796,
1294516,
1294519,
1294630,
1294631,
},
["Disipar trampa"] = {
138005,
},
["Aguas electrificadas"] = {
138006,
},
["Potenciación de relámpagos"] = {
138016,
222041,
},
["Reiniciar gólem"] = {
138020,
},
["Teletransporte a: Isla del Trueno"] = {
138021,
138023,
},
["Efecto de portal: Isla del Trueno"] = {
138022,
138024,
},
["Start Boss Fight"] = {
138031,
},
["Red de defensa contra cristales"] = {
138034,
},
["Enjambre de escarabajos"] = {
138036,
138061,
313746,
366302,
366303,
454818,
},
["Rostro horripilante"] = {
138040,
140480,
216881,
216882,
216884,
228555,
264407,
408817,
410294,
},
["Espíritu vengativo"] = {
138043,
139003,
245383,
250501,
255482,
},
["Aplastamiento atronador"] = {
138044,
},
["Broche escarabajo"] = {
138046,
},
["Máscara tribal"] = {
138047,
},
["Mapa estelar"] = {
138048,
220936,
},
["Talismán espiritual"] = {
138049,
},
["Sigilo del trueno"] = {
138050,
},
["Zandalari Rare Aura Multicaster"] = {
138051,
},
["Realizar ritual"] = {
138054,
423935,
423936,
423937,
1289911,
1289912,
},
["Investigar"] = {
138055,
138074,
242005,
242370,
242852,
261856,
440479,
464597,
473269,
1268821,
1269199,
1297364,
1298252,
},
["Blue Shadowy"] = {
138059,
},
["Red Shadowy"] = {
138065,
},
["Misión de gesta: Asalto a Zeb'tula"] = {
138068,
},
["Yellow Shadowy"] = {
138069,
},
["Amplificador"] = {
138070,
},
["Green Shadowy"] = {
138071,
},
["Succión de cristal"] = {
138072,
},
["Manto del Rey del Trueno"] = {
138073,
138079,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["Baldosa activa"] = {
138076,
},
["Microavizor Atracasol"] = {
138082,
},
["Gurrumino Zandalari"] = {
138087,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Mostrador de runas"] = {
138093,
},
["Rune Counter Decrementer"] = {
138094,
},
["Tromba de lanzas"] = {
138095,
138096,
138098,
154567,
154584,
154648,
},
["Balista de asedio"] = {
138100,
321564,
321565,
325477,
325529,
325558,
325574,
326190,
326224,
326230,
327790,
345237,
345238,
345239,
345242,
345243,
345244,
369257,
369261,
369265,
369267,
369269,
407585,
412340,
412341,
412342,
412343,
},
["Invocar saurok"] = {
138101,
138115,
},
["Invocar gólem"] = {
138103,
288175,
},
["Ballista Fire - Scene"] = {
138105,
139305,
139393,
139394,
},
["Lanzasmil"] = {
138108,
},
["Conjuro de Haqin"] = {
138110,
},
["Invocar estatua"] = {
138112,
139039,
},
["Moonbeam State World"] = {
138114,
},
["Blood Orb Visual"] = {
138116,
},
["Barrera de asedio"] = {
138117,
},
["Transfusión"] = {
138118,
138378,
138399,
138908,
138909,
255575,
255577,
255835,
255836,
256958,
260665,
260666,
260667,
260668,
274795,
274797,
274806,
288977,
1265574,
1265577,
1280386,
},
["Cosmetic - Blood Beam"] = {
138119,
},
["General Trigger 7 to Aethas"] = {
138124,
},
["Force General Trigger 7 to Aethas"] = {
138125,
},
["Item - Warrior T15 DPS 4P Bonus"] = {
138126,
},
["Abandon \"Life Blood\" Clean-Up"] = {
138128,
},
["Item - Warlock T15 DPS 2P Bonus"] = {
138129,
},
["Conducción de Fisura de relámpagos"] = {
138133,
},
["Item - Warlock T15 DPS 4P Bonus"] = {
138134,
},
["Item - Shaman T15 Enhancement 2P Bonus"] = {
138136,
},
["Cielo oscuro"] = {
138137,
},
["Machaque brutal"] = {
138138,
176947,
176968,
176989,
176995,
177033,
258135,
258172,
275358,
309882,
315932,
424621,
},
["Item - Shaman T15 Enhancement 4P Bonus"] = {
138141,
},
["Bendición del Animus"] = {
138143,
138147,
},
["Item - Shaman T15 Elemental 4P Bonus"] = {
138144,
},
["Item - Shaman T15 Elemental 2P Bonus"] = {
138145,
},
["Item - Rogue T15 2P Bonus"] = {
138148,
},
["Invocar fantasma mogu"] = {
138149,
},
["Item - Rogue T15 4P Bonus"] = {
138150,
},
["Frenesí eléctrico"] = {
138154,
},
["Item - Priest T15 Shadow 2P Bonus"] = {
138156,
},
["Item - Priest T15 Shadow 4P Bonus"] = {
138158,
},
["Item - Paladin T15 Retribution 2P Bonus"] = {
138159,
},
["Zandalari Boat Decorations"] = {
138160,
},
["Hijo de Animus"] = {
138161,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["Trampa de truenos"] = {
138172,
138178,
138179,
},
["Item - Monk T15 Windwalker 2P Bonus"] = {
138177,
},
["Constelación de la grulla"] = {
138180,
},
["Pick Animal God"] = {
138182,
},
["Spirit Channeling Cosmetic"] = {
138183,
},
["Uninteractible"] = {
138185,
138942,
140561,
181033,
},
["Invocar espíritu de la grulla"] = {
138186,
138189,
138207,
},
["Jump Up To Jump To Nest"] = {
138188,
},
["Torbellino de relámpagos"] = {
138190,
138191,
138198,
},
["Lightning Storm Visual"] = {
138192,
138193,
138194,
},
["Item - Death Knight T15 Blood 2P Bonus"] = {
138195,
},
["Item - Death Knight T15 Blood 4P Bonus"] = {
138197,
},
["Star 1"] = {
138199,
138200,
},
["Don de Lei Shen"] = {
138201,
},
["Star 2"] = {
138202,
138203,
},
["Star 7"] = {
138204,
138205,
},
["Haz de Polvo estelar"] = {
138206,
},
["Bolsa de superviviente"] = {
138208,
138213,
138215,
138243,
},
["Soltar Charco de comida"] = {
138209,
},
["Item - Druid T15 Guardian 2P Bonus"] = {
138216,
},
["Regeneración mejorada"] = {
138217,
},
["Star 3"] = {
138218,
138219,
},
["Star 4"] = {
138220,
138221,
},
["Item - Druid T15 Guardian 4P Bonus"] = {
138222,
},
["Star 5"] = {
138223,
138224,
},
["Ira visceral"] = {
138225,
},
["Star 6"] = {
138226,
138227,
},
["Tajo cósmico"] = {
138229,
138232,
},
["Cancel Phase"] = {
138230,
},
["Item - Monk T15 Brewmaster 2P Bonus"] = {
138231,
},
["Aplazamiento"] = {
138233,
},
["Pulso eléctrico"] = {
138235,
138239,
146759,
154335,
154345,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["Purificador"] = {
138237,
246745,
300963,
300990,
},
["Item - Paladin T15 Protection 2P Bonus"] = {
138238,
},
["Escudo de gloria"] = {
138242,
},
["Item - Paladin T15 Protection 4P Bonus"] = {
138244,
},
["Despawn Chi-Ji"] = {
138245,
},
["Lightning Charge - Award Item"] = {
138247,
},
["Despawn Niuzao"] = {
138251,
},
["Despawn Xuen"] = {
138252,
138253,
},
["Invocar espíritu del buey"] = {
138254,
138256,
138259,
},
["Dummy Aura - Restrict Event"] = {
138255,
},
["Trigger Thunder King Dias"] = {
138258,
},
["Constelación del buey"] = {
138260,
},
["Constelación del tigre"] = {
138261,
},
["Constelación del dragón"] = {
138262,
},
["Invocar espíritu del tigre"] = {
138263,
138264,
138265,
138656,
138657,
},
["Invocar espíritu del dragón"] = {
138266,
138267,
},
["Invocar dragón"] = {
138268,
190708,
369717,
395564,
395572,
396409,
396479,
398102,
398103,
398104,
398105,
398109,
400540,
},
["Onda eléctrica"] = {
138270,
269011,
},
["Cajón de ensamblajes Atracasol"] = {
138278,
},
["Item - Warrior T15 Protection 2P Bonus"] = {
138280,
},
["Item - Warrior T15 Protection 4P Bonus"] = {
138281,
},
["Cancel Beams"] = {
138283,
},
["Item - Druid T15 Restoration 2P Bonus"] = {
138284,
},
["Espinete espectral"] = {
138285,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["Cuernoatroz enano"] = {
138287,
},
["Ánima inestable"] = {
138288,
138294,
138295,
338730,
338739,
338783,
1236512,
1236513,
1236514,
1236515,
},
["Item - Monk T15 Mistweaver 4P Bonus"] = {
138289,
},
["Item - Monk T15 Mistweaver 2P Bonus"] = {
138290,
},
["Item - Paladin T15 Holy 2P Bonus"] = {
138291,
},
["Item - Paladin T15 Holy 4P Bonus"] = {
138292,
},
["Item - Priest T15 Healer 2P Bonus"] = {
138293,
},
["Deflagración de ánima"] = {
138296,
140998,
},
["Vita inestable"] = {
138297,
138308,
138370,
138371,
306202,
306211,
306257,
306273,
306798,
316003,
316005,
},
["Entereza del buey"] = {
138298,
138300,
144606,
144607,
1242197,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Aparición dorada"] = {
138302,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["Vitalidad del dragón"] = {
138306,
},
["Esfera de energía"] = {
138310,
138311,
140674,
327565,
},
["Carga de la grulla"] = {
138314,
138318,
144470,
144495,
436852,
436855,
436865,
},
["Item - Monk T15 Windwalker 4P Bonus"] = {
138315,
},
["Item - Mage T15 2P Bonus"] = {
138316,
},
["Charco de comida"] = {
138319,
},
["Materiales de la creación"] = {
138321,
},
["Anima Visual"] = {
138322,
},
["Invocar esencia de ánima"] = {
138323,
},
["Invocar esencia de vita"] = {
138324,
},
["Absorber ánima"] = {
138325,
341147,
},
["Absorber vita"] = {
138326,
},
["Extraer ánima"] = {
138327,
306378,
308627,
316843,
323973,
323978,
323980,
328806,
328813,
328825,
328979,
337221,
337383,
337387,
337395,
345782,
345783,
345787,
345788,
345790,
345791,
345793,
345795,
},
["Extraer vita"] = {
138328,
306090,
},
["Ánima desatada"] = {
138329,
323011,
323060,
327274,
327275,
},
["Vita desatada"] = {
138330,
306115,
},
["Imbuido de ánima"] = {
138331,
},
["Imbuido de vita"] = {
138332,
},
["Golpe asesino"] = {
138333,
178610,
178611,
},
["Ánima burbujeante"] = {
138335,
138336,
},
["Bengala cauterizante"] = {
138337,
306877,
},
["Invocar horror sanguino"] = {
138338,
},
["Invocar acechador chisporroteante"] = {
138339,
},
["Chisporroteo"] = {
138340,
192637,
199805,
199807,
199808,
199818,
212637,
228355,
237183,
355577,
355579,
355581,
428609,
428610,
428611,
428612,
1235052,
1235058,
},
["Salva sanguina"] = {
138341,
},
["Levantar a Zandalari"] = {
138342,
},
["Item - Death Knight T15 DPS 2P Bonus"] = {
138343,
},
["La profecía Zandalari"] = {
138344,
},
["Rumores de tormenta"] = {
138345,
},
["Dioses y monstruos"] = {
138346,
},
["Item - Death Knight T15 DPS 4P Bonus"] = {
138347,
},
["Item - Druid T15 Balance 2P Bonus"] = {
138348,
},
["Herida estática"] = {
138349,
138389,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["Gracia de la Naturaleza"] = {
138351,
218927,
219009,
219023,
344352,
393958,
393959,
450347,
},
["Item - Druid T15 Feral 2P Bonus"] = {
138352,
},
["Saurok Dead Aura"] = {
138353,
},
["No Skipping"] = {
138356,
},
["Item - Druid T15 Feral 4P Bonus"] = {
138357,
},
["Jump to Boss Platform"] = {
138359,
},
["Jump to Boss Platform Area Trigger"] = {
138360,
},
["Invocar Halcón Trueno"] = {
138363,
},
["Saurok Dead Aura Effect (2)"] = {
138364,
},
["Item - Hunter T15 2P Bonus"] = {
138365,
},
["Flecha de relámpagos"] = {
138366,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["Clavar arma mogu"] = {
138368,
},
["Alter Item Test"] = {
138369,
},
["Sensibilidad a la vita"] = {
138372,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Ataque desarmado"] = {
138377,
1219715,
1248474,
},
["Panda azafrán"] = {
138380,
},
["Panda de las nieves"] = {
138381,
},
["Panda de montaña"] = {
138382,
},
["Saurok Dead Aura Mark"] = {
138383,
},
["Capacidad de ánima: 4"] = {
138384,
},
["Capacidad de ánima: 8"] = {
138385,
},
["Capacidad de ánima: 36"] = {
138386,
},
["Capacidad de ánima: 100"] = {
138387,
},
["Cristal de defensa"] = {
138388,
170920,
170922,
170923,
170924,
181073,
245842,
245844,
},
["Multiplicador de amenaza de tanque"] = {
138390,
},
["Macho alfa"] = {
138391,
},
["Alas de mántide rojas"] = {
138392,
},
["Alas de mántide azules"] = {
138393,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Figura ancestral"] = {
138395,
},
["Daño crítico"] = {
138400,
138409,
},
["Durumu Platform Maze -aktest"] = {
138402,
},
["Whole Room Slice Whole Slice -aktest"] = {
138403,
},
["Force Player to Jump to Boss Platform"] = {
138406,
},
["Summon Taoshi Aura"] = {
138407,
},
["Stealth Spawn Spell"] = {
138416,
},
["Insignia del Shadopan robada"] = {
138417,
},
["Insignia de los Klaxxi robada"] = {
138418,
},
["Insignia celestial robada"] = {
138419,
},
["Insignia del Loto Dorado robada"] = {
138420,
},
["Seguridad de Kros"] = {
138422,
},
["Cuernoatroz primario de cobalto"] = {
138423,
},
["Cuernoatroz primario de ámbar"] = {
138424,
},
["Cuernoatroz primario de pizarra"] = {
138425,
},
["Cuernoatroz primario de jade"] = {
138426,
},
["Furia rabiosa"] = {
138427,
138540,
195363,
197156,
222266,
391078,
451327,
463457,
},
["Whole Room Slice Whole Slice -aktest B"] = {
138428,
},
["Whole Room Slice Whole Slice -aktest C"] = {
138429,
},
["Conocimiento Zandalari antiguo"] = {
138430,
},
["Alliance Exalted Event - Lightning Beam"] = {
138431,
},
["Canalización de llamas"] = {
138432,
},
["Embate brutal"] = {
138433,
158193,
174478,
200424,
200425,
369811,
},
["Llevando un carcaj"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["Aliento floreciente"] = {
138443,
146446,
},
["Tromba de coscorrones"] = {
138444,
138445,
},
["Vainita que lleva carne"] = {
138446,
},
["Energías persistentes"] = {
138450,
309755,
},
["Vínculo de aceleración"] = {
138451,
138452,
138453,
},
["Repugnante"] = {
138454,
138471,
},
["Balancín"] = {
138455,
139997,
142096,
144323,
144390,
144399,
},
["Forge Fire Summon Controller"] = {
138456,
},
["Forge Fire Wave Summon"] = {
138457,
},
["Forge Fire Wave Summon (N)"] = {
138458,
},
["Forge Fire Wave Summon (E)"] = {
138459,
},
["Forge Fire Wave Summon (S)"] = {
138460,
},
["Forge Fire Wave Summon (W)"] = {
138461,
},
["Forge Fire Wave Visual"] = {
138462,
},
["Forge Fire Wave Periodic"] = {
138463,
},
["Ola de Forjar fuego"] = {
138465,
},
["Forge Fire Wave Stalker Periodic"] = {
138466,
},
["Forjar fuego"] = {
138468,
138469,
},
["Voluntad fuerte"] = {
138472,
},
["Periodic Stealth Trigger"] = {
138474,
},
["Aguja dentada"] = {
138478,
},
["Aluvión de dientes"] = {
138479,
138481,
},
["Estela carmesí"] = {
138480,
138485,
138541,
},
["Crimson Wake (Slow)"] = {
138482,
},
["Alma oscura"] = {
138483,
206227,
},
["Crimson Wake (Medium)"] = {
138484,
},
["Conjuro de Deng"] = {
138487,
},
["Sand Channeling"] = {
138488,
},
["Peste devoradora"] = {
138490,
369128,
},
["Explosión sauria"] = {
138492,
},
["Palabra de poder: dinosaurio"] = {
138493,
165169,
},
["Suelo de arena"] = {
138495,
},
["Fisura voltaica"] = {
138507,
138508,
138512,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["Aliento de tormenta"] = {
138539,
138573,
138583,
139605,
139613,
188404,
192959,
192961,
192984,
192992,
192993,
212513,
212852,
213058,
231009,
237913,
311163,
311168,
311173,
371951,
376134,
391726,
391727,
392701,
394988,
394993,
},
["Rare Chest Tracking Quest"] = {
138542,
},
["Rare Boss Tracking Quest"] = {
138543,
},
["Crimson Wake (Fast)"] = {
138544,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Detección de salto"] = {
138546,
138552,
138567,
},
["Start P3"] = {
138547,
177489,
},
["Ball and Chain Visual"] = {
138551,
},
["Fragmentos de alma"] = {
138556,
245402,
246985,
295443,
310681,
1245577,
1245584,
},
["Ascuas ardientes"] = {
138557,
142298,
142692,
250128,
250691,
},
["Maldición de fatalidad definitiva"] = {
138558,
},
["Agonía horrorosa"] = {
138560,
340588,
340589,
},
["Aura de omnipotencia"] = {
138563,
},
["Embate explosivo"] = {
138569,
},
["Invocar Bola y cadena"] = {
138570,
},
["Splash Aura High"] = {
138581,
},
["Splash Aura Low"] = {
138582,
},
["Semilla de destrucción aterradora"] = {
138587,
138588,
},
["Botas de pellejo de quilen"] = {
138589,
},
["Yelmo de pellejo de quilen"] = {
138590,
},
["Escarpes de corremiedos"] = {
138591,
},
["Yelmo de corremiedos"] = {
138592,
},
["Guardapiés de vigilante espiritual"] = {
138593,
},
["Yelmo de vigilante espiritual"] = {
138594,
},
["Escarpes de dragón nimbo"] = {
138595,
},
["Yelmo de dragón nimbo"] = {
138596,
},
["Botines de flores caídas"] = {
138597,
},
["Capucha de flores caídas"] = {
138598,
},
["Sandalias de flores caídas"] = {
138599,
},
["Caperuza de flores caídas"] = {
138600,
},
["Sabiduría de los Atracasol"] = {
138606,
},
["Intercambio de materia"] = {
138609,
138613,
138615,
138618,
145288,
},
["Núcleo ígneo"] = {
138610,
},
["Diablillo molesto"] = {
138621,
},
["Teletransporte a La Badea de los Cielos"] = {
138623,
},
["Rugido celestial"] = {
138624,
},
["Teletransporte a Arena Liza'gar"] = {
138625,
},
["Rare Boss War Effort Progress"] = {
138626,
138635,
},
["Capturar"] = {
138627,
298558,
312508,
317224,
334675,
343564,
451516,
451517,
451519,
},
["Incordio"] = {
138629,
},
["Defensa astral"] = {
138630,
},
["Campeón Atracasol"] = {
138631,
},
["Patada mortal"] = {
138632,
},
["Rare Boss War Effort Forcecast"] = {
138633,
},
["Raptor primigenio albino"] = {
138640,
},
["Raptor primigenio rojo"] = {
138641,
},
["Raptor primigenio negro"] = {
138642,
},
["Raptor primigenio verde"] = {
138643,
},
["Succionar ánima"] = {
138644,
315393,
315394,
317926,
317944,
319620,
319625,
320419,
321114,
321116,
327617,
328195,
328684,
329391,
334256,
350074,
351938,
352908,
355554,
},
["Prontitud bendita de Xuen"] = {
138645,
138855,
},
["Lingote de acero del relámpago"] = {
138646,
},
["Resucitar a Nalak"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Toque del Animus"] = {
138659,
},
["Impacto de Cargar"] = {
138661,
138847,
},
["Taoshi salta a barco"] = {
138663,
},
["Rare Boss Kill Tracker Aura"] = {
138665,
},
["Rare Chest Opened Tracker Aura"] = {
138666,
},
["Círculo de renovación divino"] = {
138667,
},
["Baluarte de Escarcha"] = {
138668,
},
["Renovación divina"] = {
138669,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Hendidura oscura"] = {
138677,
},
["Congelación glacial"] = {
138678,
138687,
142321,
142322,
},
["Despawn Ice Comet"] = {
138679,
},
["Colocar núcleo de alma potenciado"] = {
138680,
},
["Invocar diablillos salvajes"] = {
138685,
138748,
399319,
},
["Disfraz de cuernoatroz"] = {
138686,
},
["Tótem de Congelación glacial"] = {
138690,
142320,
},
["Fuente de ánima"] = {
138691,
138694,
138697,
138707,
324475,
327465,
327472,
327473,
327475,
327482,
327485,
327493,
328467,
328470,
328471,
328472,
329340,
338007,
338009,
338012,
338013,
339331,
339332,
339333,
339334,
343394,
343395,
343396,
344414,
346585,
},
["Fijación de pequeño sha"] = {
138692,
},
["Explosión de tierra"] = {
138696,
148105,
177158,
197688,
270459,
383754,
406871,
},
["Superlumínico"] = {
138699,
},
["Gara'jal Spawn"] = {
138705,
},
["Channelcast"] = {
138709,
},
["Puñetazo giratorio"] = {
138717,
},
["Persecución de relámpagos"] = {
138721,
},
["Summon Sentry Laser Bunny"] = {
138722,
139807,
157611,
298202,
},
["Invocar constelación"] = {
138723,
},
["Sangre de vida"] = {
138724,
274418,
274419,
274420,
295078,
295117,
295132,
295137,
295165,
295166,
298627,
299333,
305694,
386646,
386647,
1264296,
1264304,
},
["Point of Light Visual"] = {
138725,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["Cambio de táctica"] = {
138728,
},
["PODER ABSOLUTO"] = {
138729,
138734,
138738,
138749,
},
["Invocar esbirros sombríos"] = {
138730,
},
["Ionización"] = {
138732,
138733,
1219039,
},
["Espadas"] = {
138737,
},
["Conducción de Ionización"] = {
138743,
},
["Invocar manáfagos"] = {
138751,
138752,
237855,
},
["Invocar a un señor de fatalidad"] = {
138754,
138755,
181281,
},
["Hojas de Renataki"] = {
138756,
},
["Plumas de furia"] = {
138759,
},
["Poderoso"] = {
138760,
1249169,
},
["Sacudida interruptora"] = {
138763,
139867,
139869,
339311,
},
["Custom - Permanent Feign Death"] = {
138767,
192921,
},
["Carga de tres cuernos"] = {
138769,
138777,
},
["Potenciar gólem"] = {
138780,
286256,
},
["Relámpago de Wushoolay"] = {
138786,
},
["Invocar a señor del foso"] = {
138787,
138789,
434400,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Hacha del maestro de forja"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["Punto de luz"] = {
138802,
},
["Anvil Click Dummy"] = {
138805,
},
["Brilliant Light Visual"] = {
138807,
},
["Invocar ángel vengador"] = {
138808,
138810,
},
["Despawn Sentry Laser Bunny"] = {
138809,
139811,
157612,
298244,
},
["Haz centinela"] = {
138812,
139810,
157549,
157618,
232160,
232180,
232415,
232421,
286703,
298245,
298247,
310986,
401089,
1277013,
},
["Aliento de llama vil"] = {
138813,
138814,
186884,
211713,
1216512,
1216514,
},
["Teletransporte a: Cuartel del Shadopan"] = {
138815,
},
["Clamar al cielo"] = {
138817,
},
["Cuernoatroz pigmeo"] = {
138825,
},
["Explosión del cielo"] = {
138828,
},
["Succión demoníaca"] = {
138829,
},
["Resguardo del cielo del Kirin Tor"] = {
138830,
},
["Machaque de relámpagos"] = {
138831,
138832,
204991,
},
["Niebla espesa"] = {
138833,
336177,
},
["Oleada de trueno"] = {
138834,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["Matar a Dohaman"] = {
138859,
},
["Sangre de poder"] = {
138864,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Elixir de sangre del demonio"] = {
138866,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["El filo bidimensional perfeccionado"] = {
138876,
},
["Hacha curva lunar perfeccionada"] = {
138877,
},
["Filo bidimensional negro perfeccionado"] = {
138878,
},
["Cortaluna perfeccionada"] = {
138879,
},
["Filo despiadado de los planos perfeccionado"] = {
138880,
},
["Luna de sangre perfeccionada"] = {
138881,
},
["Martillo de puñodraco perfeccionado"] = {
138882,
},
["Trueno perfeccionado"] = {
138883,
},
["Trueno profundo perfeccionado"] = {
138884,
},
["Faucedraco perfeccionado"] = {
138885,
},
["Golpe del dragón perfeccionado"] = {
138886,
},
["Heraldo de la tormenta perfeccionado"] = {
138887,
},
["Guardia de fuego perfeccionada"] = {
138888,
},
["Hoja de corazón de león perfeccionada"] = {
138889,
},
["Guardia abrasadora perfeccionada"] = {
138890,
},
["Campeón corazón de león perfeccionado"] = {
138891,
},
["Furia abrasadora perfeccionada"] = {
138892,
},
["Verdugo corazón de león perfeccionado"] = {
138893,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Aliento de muchas mentes"] = {
138898,
},
["Sabiduría de El Pacto de Plata"] = {
138899,
},
["Baluarte divino"] = {
138901,
138902,
160638,
160644,
394101,
},
["Feed Jumps Down to Hatchling"] = {
138904,
},
["Jump to Target Above Hatchling, Drop"] = {
138907,
},
["Engendro de G'nathus"] = {
138913,
},
["Beam to Jump Target (Non-Hatchling)"] = {
138914,
},
["Beam to Jump Target (Hatchling)"] = {
138915,
},
["Paso encubierto"] = {
138916,
},
["Estado de truenodáctilo"] = {
138917,
},
["Feed Appearance Spell (Alternate Color)"] = {
138918,
},
["Item - Proc Absorb"] = {
138924,
},
["Amparo Zandalari"] = {
138925,
},
["Esencia ardiente"] = {
138927,
160211,
},
["Spec Test"] = {
138928,
},
["Success!"] = {
138930,
},
["Fail!"] = {
138933,
},
["Embate estelar"] = {
138935,
372283,
},
["Invocar a bastón de Antonidas"] = {
138936,
},
["Locura juju"] = {
138938,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Invocar constelaciones"] = {
138940,
},
["Alliance Exalted Event - Lightning Beam - 02"] = {
138943,
},
["Summon Taoshi Maintain Aura"] = {
138945,
},
["Summon Taoshi Area Trigger Aura"] = {
138946,
},
["Absorber mal"] = {
138950,
},
["Jugador atacado"] = {
138952,
},
["Objetivo de Provocar"] = {
138953,
},
["AI Reaction Aura"] = {
138955,
},
["Mordisco oscuro"] = {
138956,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Chispa de Zandalar"] = {
138958,
},
["Guerrero Zandalari"] = {
138960,
},
["Crear prole de pterrorala del trueno salvaje"] = {
138961,
},
["Puntería perfecta"] = {
138963,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Bendición de Zuldazar"] = {
138967,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["El viento naciente"] = {
138973,
},
["Meter Visual Level 2 (45s)"] = {
138974,
},
["Meter Visual Level 3 (45s)"] = {
138975,
},
["Racha de viento inminente"] = {
138976,
},
["Barrera de alma"] = {
138979,
187603,
263648,
319884,
333856,
333857,
333878,
333879,
336350,
1265924,
},
["Misión de gesta: La caída de Shan Bu"] = {
138980,
139371,
},
["Estado de Relámpago cargado"] = {
138981,
},
["Martillo del maestro de forja"] = {
138982,
},
["Bastón del maestro de forja"] = {
138983,
},
["Securing A Future - Abandon - Clean-Up"] = {
138984,
},
["Ciclón giratorio"] = {
138985,
138986,
198371,
198409,
},
["Crane Rush Temp"] = {
138987,
},
["Estado de Relámpago"] = {
138988,
},
["Detonación violenta de Relámpago enfocado"] = {
138990,
},
["Forjado con el trueno"] = {
138991,
138992,
},
["Copy Beam"] = {
139001,
},
["In North Quadrant"] = {
139006,
},
["In East Quadrant"] = {
139007,
},
["In South Quadrant"] = {
139008,
},
["In West Quadrant"] = {
139009,
},
["Negra oscuridad"] = {
139010,
},
["Agacharse"] = {
139014,
},
["Bendición del trueno"] = {
139015,
},
["Bastón de las Tormentas de Antonidas"] = {
139030,
},
["Violetas y arándanos"] = {
139031,
139033,
},
["Llamar esencia"] = {
139040,
},
["Plano astral"] = {
139041,
139050,
},
["Invocar plano astral"] = {
139043,
},
["Facing"] = {
139044,
},
["PvE Choice Tracking Quest"] = {
139045,
139047,
},
["PvP Choice Tracking Quest"] = {
139046,
139048,
},
["Activar elección JcE/JcJ"] = {
139049,
139861,
140461,
140462,
140463,
140464,
140465,
140466,
},
["De cara al jugador"] = {
139053,
139359,
140749,
},
["Failed: Burning Cinders"] = {
139054,
},
["Failed: Frozen Blood"] = {
139055,
},
["Failed: Storm Cloud"] = {
139056,
},
["Failed: Frozen Solid!"] = {
139057,
},
["Failed: Rushing Winds"] = {
139058,
},
["Devorar esclavización"] = {
139060,
},
["Check: Storm Cloud"] = {
139061,
},
["Check: Frozen Solid!"] = {
139062,
},
["Check: Rushing Winds"] = {
139063,
},
["Check: Frozen Blood"] = {
139064,
},
["Check: Burning Cinders"] = {
139065,
},
["Clear Failures"] = {
139066,
},
["Ánima corrupta"] = {
139071,
},
["Vita corrupta"] = {
139072,
},
["Ruina"] = {
139073,
139074,
142401,
142403,
142447,
142448,
211383,
249425,
249429,
249430,
249453,
249455,
279947,
279948,
309852,
309854,
350447,
351228,
355540,
355545,
355546,
355587,
355588,
387103,
428522,
433885,
434635,
434636,
},
["Ánima retorcida"] = {
139075,
},
["Vita retorcida"] = {
139078,
},
["Durumu Has Eye Passenger 1"] = {
139079,
},
["Durumu Has Eye Passenger 2"] = {
139080,
},
["Durumu Has Eye Passenger 3"] = {
139081,
},
["Durumu Has Eye Passenger 4"] = {
139082,
},
["Durumu Has Eye Passenger 5"] = {
139083,
},
["Durumu Has Eye Passenger 6"] = {
139084,
},
["Durumu Has Eye Passenger 7"] = {
139085,
},
["Durumu Has Eye Passenger 8"] = {
139086,
},
["Descarga de ruina"] = {
139087,
179101,
336630,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Durumu Spawn Spell"] = {
139089,
},
["Invocar guardián del nido"] = {
139090,
},
["Save IDs"] = {
139101,
},
["Cosmetic Teleport (E)"] = {
139102,
},
["Cosmetic Teleport (N)"] = {
139103,
},
["Cosmetic Teleport (W)"] = {
139104,
},
["Cosmetic Teleport (S)"] = {
139105,
},
["Dagas mentales"] = {
139107,
139108,
},
["Dentellada sangrienta"] = {
139113,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Reoriginación"] = {
139117,
139120,
139121,
369060,
369178,
369180,
},
["Favor del trueno"] = {
139118,
139119,
},
["Salto desgarrador"] = {
139122,
139135,
303761,
303762,
303794,
312407,
312410,
1252564,
1252567,
1258460,
1258461,
1258462,
1258463,
1258464,
1275900,
1275901,
1275902,
},
["Invocar pterrorala"] = {
139123,
},
["Robustez astral"] = {
139127,
},
["Loot Room Key Tracking Quest"] = {
139131,
},
["Finalización de escena de muro"] = {
139132,
},
["Genialidad"] = {
139133,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Electrical Storm Pre-Target"] = {
139137,
},
["Aniquilar demonios"] = {
139141,
},
["Yugo demoníaco"] = {
139142,
183872,
},
["Orange Fog Beast Invisibility"] = {
139143,
},
["Thunderwing Captured Tracking Quest"] = {
139145,
},
["Desatar sangre"] = {
139146,
},
["Ráfaga mutagénica"] = {
139147,
139169,
},
["Prole de Ji Kun"] = {
139148,
},
["Purple Fog Beast Invisibility"] = {
139150,
},
["Green Fog Beast Invisibility"] = {
139151,
},
["Found"] = {
139152,
},
["Cachorro de cuernoatroz"] = {
139153,
},
["Invocar bestia de niebla naranja"] = {
139154,
},
["Invocar bestia de niebla morada"] = {
139155,
},
["Invocar bestia de niebla verde"] = {
139156,
},
["Firmes"] = {
139164,
},
["Suave pero firme"] = {
139168,
},
["Ojo de brutalidad"] = {
139170,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Púa de Escarcha"] = {
139174,
139177,
139180,
139181,
},
["Pierna rota de Anduin"] = {
139175,
},
["Fuente de energía peculiar de Jard"] = {
139176,
143743,
},
["Bell Shake"] = {
139179,
},
["Pasar"] = {
139183,
},
["Escudo cristalino"] = {
139184,
300620,
},
["Poste de relámpagos"] = {
139185,
139187,
},
["Destierro eterno"] = {
139186,
139388,
215976,
215977,
215987,
216007,
228196,
},
["El poder de la tormenta"] = {
139188,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Recepción"] = {
139193,
289549,
},
["Restauración del infinito"] = {
139195,
},
["Unidad de refrigeración avanzada"] = {
139197,
},
["5.2 Treasure Room Access"] = {
139199,
},
["Drenar energía vil"] = {
139200,
234437,
},
["Rastreo de rayos azules"] = {
139202,
},
["Rastreo de infrarrojos"] = {
139204,
},
["Visiones de grandeza"] = {
139205,
},
["Sello de los loa"] = {
139212,
295973,
},
["Marca de los loa"] = {
139213,
},
["Arma de tormenta"] = {
139218,
139220,
139319,
139320,
},
["Charco de sangre"] = {
139219,
146012,
151080,
153018,
291535,
398919,
},
["Goteo de sangre"] = {
139221,
139222,
146011,
151039,
151040,
},
["Juicio de los loa"] = {
139223,
271689,
287882,
},
["Dropped"] = {
139224,
149860,
205515,
208774,
},
["Clear Quest (Dominance Offensive I)"] = {
139225,
},
["Luz de los loa"] = {
139228,
271668,
271670,
286235,
},
["Ilusión trol"] = {
139229,
},
["Escudo impenetrable"] = {
139230,
},
["Zandalari Eyeball Cosmetic"] = {
139232,
},
["See Wrathion Upstairs"] = {
139244,
},
["Fijando objetivo de Provocación periódica"] = {
139245,
},
["Ver guardias de arriba"] = {
139246,
},
["Catch Me"] = {
139247,
},
["Augurio"] = {
139250,
},
["Clear Quest (Operation Shieldwall I)"] = {
139253,
},
["Egg Jump"] = {
139254,
},
["Egg Jump B"] = {
139255,
},
["Clear Quest (Golden Lotus I)"] = {
139256,
},
["Clear Quest (Shado-Pan I)"] = {
139257,
},
["Clear Quest (August Celestials I)"] = {
139258,
},
["Clear Quest (The Klaxxi I)"] = {
139259,
},
["Romper espinazo"] = {
139260,
},
["Ritualist Death VO"] = {
139263,
},
["Prevent Fall Damage"] = {
139265,
},
["Forjar"] = {
139266,
},
["Recolección de reliquias"] = {
139267,
},
["Prevent Fall Damage Area Trigger"] = {
139268,
},
["Martillos cieloforjados"] = {
139269,
139270,
},
["Orbe del Guardián de la Puerta"] = {
139274,
140690,
},
["Kneeling Cosmetic"] = {
139276,
},
["Campo de fuerza"] = {
139277,
360403,
360404,
367354,
367356,
},
["Unirse a grupo de jugador"] = {
139282,
144416,
413568,
430678,
},
["Trigger Sunreaver Captive"] = {
139287,
},
["Aprisionamiento del Kirin Tor"] = {
139288,
},
["Aprisionamiento Atracasol"] = {
139289,
},
["Trigger Kirin Tor Captive"] = {
139290,
},
["Summon Fishing Target Bunny"] = {
139291,
},
["Polvo de luna"] = {
139292,
},
["Summon Ice Wall Collision"] = {
139293,
},
["Smash & Grab Energize"] = {
139294,
},
["Pío"] = {
139296,
139298,
140129,
140227,
140570,
},
["Comiendo basura"] = {
139297,
},
["Fijar bandera de la Horda/Alianza"] = {
139299,
},
["Invocar a cría de Wrathion"] = {
139300,
},
["Fijando objetivo de meteorito"] = {
139301,
},
["Fijando objetivo de Golpe de relámpagos"] = {
139302,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["Invocar hipogrifo de El Pacto de Plata"] = {
139308,
},
["Flema de lodo"] = {
139309,
},
["Veneno hediondo"] = {
139310,
1262707,
},
["Consumo frenético"] = {
139311,
139313,
},
["Sensibilidad de ánima"] = {
139318,
},
["Energía de tormenta"] = {
139321,
139322,
139559,
395549,
395550,
},
["Jarrón Zandalari impagable"] = {
139329,
},
["Marcador de Taoshi"] = {
139338,
},
["Training Dummy Cosmetic Mask"] = {
139339,
},
["Explosión de jarrón que cae"] = {
139346,
},
["Haz de exterminación"] = {
139355,
139356,
},
["Thunder Smash Dummy"] = {
139357,
},
["Objetivo de Fragor de sombra"] = {
139360,
199919,
288899,
288911,
312685,
},
["Carpa roja diminuta"] = {
139361,
},
["Carpa azul diminuta"] = {
139362,
},
["Carpa verde diminuta"] = {
139363,
},
["Farol de espíritu"] = {
139364,
},
["Carpa blanca diminuta"] = {
139365,
},
["Purgar a Xerrath"] = {
139366,
},
["Esencia succionada de Yu'lon"] = {
139369,
},
["Esencia succionada de Xuen"] = {
139372,
},
["Esencia succionada de Niuzao"] = {
139373,
},
["Esencia succionada de Chi-Ji"] = {
139374,
},
["Summon Wrathion Intro"] = {
139384,
},
["Rugido bestial"] = {
139385,
225393,
225395,
396991,
},
["Event Cleanup"] = {
139386,
140001,
140098,
140132,
140266,
142542,
146711,
},
["Aparición de pez alveolar de jade resplandeciente"] = {
139387,
},
["Player Kill Handler"] = {
139389,
},
["Player Kill Credit"] = {
139390,
283324,
283326,
316669,
},
["Balsa de pescar"] = {
139391,
},
["Dinamita de pescado"] = {
139392,
},
["Beneficio de la Forja del Trueno"] = {
139401,
139431,
},
["Ondas de furia"] = {
139402,
139404,
139424,
139425,
139427,
139456,
},
["Dragón nimbo de Gladiador malévolo"] = {
139407,
},
["Beneficio periódico de la Forja del Trueno"] = {
139422,
},
["Wild Fire Omni Channel"] = {
139426,
},
["Efecto de portal: El Alto Violeta"] = {
139428,
},
["Portal: El Alto Violeta"] = {
139429,
},
["Teletransporte a: Arena Liza'gar"] = {
139432,
},
["Wild Fire Balls"] = {
139433,
},
["Portal: Promontorio Buscalba"] = {
139434,
},
["Wild Fire Balls Impact"] = {
139435,
},
["Efecto de portal: Promontorio Buscalba"] = {
139436,
},
["Teletransporte a: Club de Lucha de Bizmo"] = {
139437,
},
["Represalia oscura"] = {
139438,
},
["Wild Frost Omni Channel"] = {
139439,
},
["Wild Frost Balls"] = {
139440,
},
["Wild Frost Balls Impact"] = {
139441,
},
["Dragón nimbo de cobalto tronador"] = {
139442,
},
["Tormenta de meteoritos"] = {
139443,
139445,
139447,
139602,
139658,
179215,
179217,
215534,
215555,
238537,
238538,
248333,
248334,
248335,
248336,
255965,
255969,
255973,
284912,
432402,
432424,
432425,
432426,
433358,
447491,
1240262,
},
["Sha Boss Cosmetic Spawn"] = {
139444,
},
["Invocar emboscador Wu Kao"] = {
139446,
},
["Cría de Ji Kun"] = {
139448,
},
["GT to Taran Zhu"] = {
139449,
},
["GT to Taoshi"] = {
139450,
},
["GT to Lor'themar"] = {
139451,
},
["Wild Poison Omni Channel"] = {
139452,
},
["Wild Arcane Omni Channel"] = {
139453,
},
["Wild Fire Directed Channel"] = {
139454,
},
["Wild Fire Ready Directed Channel"] = {
139455,
},
["Horde Shipyard Scenario Breadcrumb"] = {
139457,
},
["Motriz Arcana"] = {
139459,
},
["Montar dinosaurio"] = {
139460,
},
["Luz de espíritu"] = {
139461,
140444,
},
["Chispa de alma"] = {
139462,
},
["Launch Alliance Panda Riding Quest"] = {
139471,
},
["Launch Blood Elf Riding Quest"] = {
139472,
},
["Launch Draenei Riding Quest"] = {
139473,
139486,
},
["Launch Dwarf Riding Quest"] = {
139474,
},
["Launch Gnome Riding Quest"] = {
139475,
},
["Launch Goblin Riding Quest"] = {
139476,
},
["Launch Horde Pandaren Riding Quest"] = {
139478,
},
["Launch Human Riding Quest"] = {
139479,
},
["Launch Night Elf Riding Quest"] = {
139480,
},
["Launch Orc Riding Quest"] = {
139481,
},
["Launch Tauren Riding Quest"] = {
139482,
},
["Launch Troll Riding Quest"] = {
139483,
},
["Launch Undead Riding Quest"] = {
139484,
},
["Vientos oscuros"] = {
139485,
139499,
139535,
140781,
167884,
167885,
176238,
176250,
177131,
177494,
254249,
254251,
254252,
254253,
},
["Arma bendecida por el trueno"] = {
139487,
},
["Polvo de sueño"] = {
139488,
173590,
173591,
312637,
},
["Desbloqueando portón antiguo"] = {
139489,
},
["Trampa de runa de Escarcha"] = {
139490,
},
["Poción de pasos ligeros"] = {
139492,
},
["Una roca común"] = {
139495,
},
["Wild Frost Directed Channel"] = {
139500,
},
["Wild Frost Ready Directed Channel"] = {
139501,
},
["Escudo de interrupción"] = {
139503,
140021,
},
["Wild Poison Balls"] = {
139504,
},
["Pescar con lanza Hojaescoria"] = {
139505,
},
["Enrollado"] = {
139506,
},
["Wild Poison Balls Impact"] = {
139507,
},
["Wild Poison Directed Channel"] = {
139509,
},
["Wild Poison Ready Directed Channel"] = {
139510,
},
["Tormenta de sangre"] = {
139512,
139514,
270288,
270290,
1330867,
1331075,
},
["Wild Arcane Balls"] = {
139513,
},
["Wild Arcane Balls Impact"] = {
139515,
},
["Wild Arcane Directed Channel"] = {
139517,
},
["Wild Arcane Ready Directed Channel"] = {
139518,
},
["Lanzar dado"] = {
139519,
237270,
237273,
237274,
237275,
251841,
263629,
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
1259750,
1304225,
},
["Balsa robada"] = {
139520,
},
["Flavor Event Tracking Aura"] = {
139521,
},
["Play Event if Eligible"] = {
139523,
},
["Play Event after turning in Reputation Quest"] = {
139524,
},
["Gorggggotear"] = {
139525,
139526,
},
["Silbido"] = {
139527,
139528,
327618,
1257858,
},
["Shpshhh"] = {
139529,
},
["Marca del Wu Kao"] = {
139533,
},
["Spellblade Area Trigger"] = {
139534,
},
["Secuencia de activación"] = {
139537,
},
["Hu'seng el Guardián de la Puerta dormido"] = {
139538,
},
["Launch Horde Flying Quest"] = {
139539,
},
["Launch Alliance Flying Quest"] = {
139540,
},
["Launch Flying Quest"] = {
139541,
},
["Ninja Rope Channel"] = {
139542,
},
["Descenso Wu Kao"] = {
139543,
},
["Teletransporte a Za'Tual"] = {
139553,
139984,
},
["Teletransporte al Rayo de los Mares"] = {
139554,
},
["Enseña de Hekima"] = {
139555,
},
["Teletransporte a El Patio de los Huesos"] = {
139556,
139987,
},
["Teletransporte al Viajero Carmesí"] = {
139557,
},
["Bola de relámpagos de Al'Chukla"] = {
139562,
},
["Face Vehicle"] = {
139563,
},
["Fail Trigger Aura"] = {
139564,
},
["Alliance Shipyard Scenario Breadcrumb"] = {
139566,
},
["GT to Jaina"] = {
139567,
},
["Punto de combo retrasado"] = {
139569,
},
["Shipyard Scenario Credit"] = {
139572,
},
["To the Skies Credit"] = {
139573,
},
["Warlord Teng Credit"] = {
139575,
},
["Electromancer Ju'le Credit"] = {
139576,
},
["Incomplete Drakkari Colossus Credit"] = {
139577,
},
["Misión de gesta: Asalto a Shaol'mara"] = {
139581,
},
["Sangre elemental de Megaera"] = {
139586,
139587,
139588,
139589,
},
["Ping Al'Chukla"] = {
139591,
},
["Furia del Embate de los Atracasol"] = {
139592,
},
["Cólera de la Ofensiva del Kirin Tor"] = {
139593,
},
["Alasangre acorazado"] = {
139595,
},
["Destruir colector de maná Atracasol"] = {
139603,
},
["Meteor Storm Player Targeting"] = {
139606,
},
["Set Health to Demon Creator Health"] = {
139615,
},
["Flagelo de cadena"] = {
139629,
139630,
139632,
139634,
},
["Encantar arma: tiranía gloriosa"] = {
139631,
},
["Tiro de cadena"] = {
139635,
139636,
139637,
154186,
158414,
163007,
167241,
167283,
174034,
175022,
177379,
178081,
182119,
182122,
190344,
252070,
},
["5.2 Intro Quest - Horde"] = {
139638,
},
["5.2 Intro Quest - Alliance"] = {
139640,
},
["Constricción"] = {
139642,
139643,
139886,
1292452,
},
["Mano de relámpagos de Al'Chukla"] = {
139644,
},
["Colapso térmico"] = {
139645,
139911,
139970,
},
["Conjuro de Vu"] = {
139657,
},
["Horridon Loot"] = {
139659,
},
["Zandalari Troll Council Loot"] = {
139661,
},
["Tortos Loot"] = {
139662,
},
["Magaera Loot"] = {
139663,
},
["Ji'kun, the Ancient Mother Loot"] = {
139664,
},
["Durumu the Forgotten Loot"] = {
139665,
},
["Primordious Loot"] = {
139666,
},
["Dark Animus Loot"] = {
139667,
},
["Ra-den Loot"] = {
139668,
},
["Iron Qon Loot"] = {
139669,
},
["The Empyreal Queens Loot"] = {
139670,
},
["Lei Shen, The Thunder King Loot"] = {
139671,
},
["Jin'rokh the Breaker Loot"] = {
139673,
},
["Jin'rokh the Breaker Bonus"] = {
139674,
},
["Horridon Bonus"] = {
139677,
},
["Zandalari Troll Council Bonus"] = {
139679,
},
["Tortos Bonus"] = {
139680,
},
["Magaera Bonus"] = {
139682,
},
["Atracción de tormenta"] = {
139683,
139923,
139925,
},
["Ji'kun, the Ancient Mother  Bonus"] = {
139684,
},
["Llegada ancestral"] = {
139685,
},
["Durumu the Forgotten Bonus"] = {
139686,
},
["Primordious Bonus"] = {
139687,
},
["Dark Animus Bonus"] = {
139688,
},
["Iron Qon Bonus"] = {
139689,
},
["The Empyreal Queens Bonus"] = {
139690,
},
["Lei Shen, The Thunder King Bonus"] = {
139691,
},
["Ra-den Bonus"] = {
139692,
},
["Oondasta Loot"] = {
139694,
140807,
},
["Cebo de misiles Arcanos"] = {
139695,
},
["Jin'rokh the Breaker - LFR Rep Gain"] = {
139699,
},
["Horridon - LFR Rep Gain"] = {
139700,
},
["Zandalari Troll Council - LFR Rep Gain"] = {
139701,
},
["Tortos - LFR Rep Gain"] = {
139702,
},
["Magaera - LFR Rep Gain"] = {
139703,
},
["Ji'kun, the Ancient Mother - LFR Rep Gain"] = {
139704,
},
["Durumu the Forgotten - LFR Rep Gain"] = {
139705,
},
["Primordious - LFR Rep Gain"] = {
139706,
},
["Dark Animus - LFR Rep Gain"] = {
139708,
},
["Iron Qon - LFR Rep Gain"] = {
139709,
},
["The Empyreal Queens - LFR Rep Gain"] = {
139710,
},
["Lei Shen, The Thunder King - LFR Rep Gain"] = {
139711,
},
["Stand Variant"] = {
139716,
139717,
139719,
},
["Escudo de misiles"] = {
139718,
},
["Invocar a Vereesa"] = {
139722,
139725,
},
["Embate Arcano"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
},
["Invocar a Elsia"] = {
139726,
139727,
},
["Invocar a bruto orco"] = {
139728,
},
["Invocar a campesino humano"] = {
139729,
},
["Invocar a estudiante de Chi-Ji"] = {
139731,
},
["Liberarse de la pelea"] = {
139732,
},
["Invocar a Shadopan"] = {
139733,
},
["Invocar a Klaxxi"] = {
139734,
},
["Invocar cajón lleno"] = {
139735,
},
["Destruir foco de maná del Kirin Tor"] = {
139736,
},
["Llevando una caja"] = {
139737,
139738,
139739,
139740,
139741,
144392,
144394,
153899,
168204,
227358,
290580,
427283,
},
["Misión de gesta: ¡Hacia los cielos!"] = {
139742,
139743,
},
["Proyecto de instrucción: alfileres de hierro fantasma"] = {
139745,
},
["Proyecto de instrucción: utensilios de comida sencillos"] = {
139746,
},
["Proyecto de instrucción: wok de hierro fantasma"] = {
139747,
},
["Proyecto de instrucción: cazo de hierro fantasma"] = {
139748,
},
["Proyecto de instrucción: atizador de hierro fantasma"] = {
139749,
},
["Proyecto de instrucción: gancho de hierro fantasma"] = {
139750,
},
["Proyecto de instrucción: espátulas de hierro fantasma"] = {
139751,
},
["Proyecto de instrucción: cucharas decorativas"] = {
139753,
},
["Proyecto de instrucción: pala de hierro fantasma"] = {
139754,
},
["Proyecto de instrucción: agujas de hierro fantasma"] = {
139755,
},
["Corona de creación celestial"] = {
140073,
},
["Proyecto de instrucción: barrica de hierro fantasma"] = {
139756,
},
["Proyecto de instrucción: sierra de hierro fantasma"] = {
139757,
},
["Ira de Megaera"] = {
139758,
139765,
139816,
139817,
139818,
139819,
139820,
139821,
},
["Proyecto de instrucción: hilo de hierro fantasma"] = {
139759,
},
["Proyecto de instrucción: olla de hierro fantasma"] = {
139760,
},
["Proyecto de instrucción: tazas de hierro fantasma"] = {
139761,
},
["Proyecto de instrucción: cuencos de hierro fantasma"] = {
139762,
},
["Proyecto de instrucción: campanas de hierro fantasma"] = {
139763,
},
["Proyecto de instrucción: cajón de hierro fantasma"] = {
139764,
},
["Energía latente"] = {
139766,
182008,
188908,
1239675,
},
["Lanzar poción sospechosa"] = {
139768,
},
["Apertura de cofre tormentoso"] = {
139770,
},
["Golpe cósmico"] = {
139772,
139774,
139788,
139789,
139790,
139791,
364902,
1271769,
},
["Estandarte del imperio mántide"] = {
139773,
139775,
139776,
},
["Machaque de piedra"] = {
139777,
213577,
213578,
216124,
216189,
289004,
},
["Alimentador de savia antiguo"] = {
139779,
},
["Mántide religiosa"] = {
139780,
},
["Baliza de sonido inerte"] = {
139781,
},
["Restos de un dechado"] = {
139782,
},
["Lámpara mántide"] = {
139783,
},
["Recolector de polen"] = {
139784,
},
["Contenedor de savia kypari"] = {
139785,
},
["Atracacielos mántide"] = {
139786,
},
["Generador de pulso sónico"] = {
139787,
},
["¡Botín!"] = {
139792,
303778,
},
["Statue Chest Summon"] = {
139793,
},
["Machaque salvaje"] = {
139795,
139796,
139797,
1298922,
1298924,
1298933,
},
["Baldosa de llamas"] = {
139799,
},
["Baldosa de nubes"] = {
139800,
},
["Baldosa de relámpagos"] = {
139801,
298303,
},
["Baldosa de flechas"] = {
139802,
298296,
},
["Saurok Treasure Summon"] = {
139813,
},
["Rugido triunfante"] = {
139815,
140920,
140921,
203712,
354405,
},
["Cenizas"] = {
139822,
139834,
139835,
139836,
163324,
169012,
186985,
187113,
187115,
222572,
405654,
405655,
},
["Something Foul is Afoot"] = {
139825,
},
["Agonía y ánima"] = {
139826,
},
["Zao'cho el Malvado"] = {
139827,
},
["Rocks Fall, People Die"] = {
139828,
},
["Ojos del Rey del Trueno"] = {
139829,
},
["Domar tormenta"] = {
139830,
},
["Réquiem por una reina"] = {
139831,
},
["Pringue"] = {
139833,
141036,
298124,
298125,
298259,
},
["Puño helado"] = {
139837,
},
["Frío ártico"] = {
139841,
139842,
139843,
139844,
},
["Lanzar dinero"] = {
139849,
},
["Teletransportar a todos a Profundidades"] = {
139852,
},
["Torrente de hielo"] = {
139857,
139866,
139870,
139889,
139890,
140213,
},
["Creatormentas"] = {
139871,
139874,
},
["Player Farm - Summon Squatting Virmen (Stunned)"] = {
139879,
},
["Mod Scale -10% [DNT]"] = {
139880,
},
["¡Auch!"] = {
139882,
423654,
1215576,
},
["Reducir daño de golpe crítico"] = {
139883,
},
["Tósigo antiguo"] = {
139888,
140441,
},
["Increased PVP Power (2H PVP Weapon Budget) Tyrannical Elite"] = {
139891,
},
["Master Plow Effect - Occupied Soil"] = {
139892,
},
["Player Farm - Criteria Debug - 00 All Occupied Soil"] = {
139893,
},
["Golpe termal"] = {
139894,
},
["Player Farm - Reverse Cast Summon Squatting Virmen (Stunned)"] = {
139896,
},
["Virmen Dust Puff"] = {
139897,
},
["Player Farm - Summoned Demon Aura Removed"] = {
139905,
},
["Player Farm - Occupied Soil Ping (Stunned)"] = {
139906,
},
["Sha Boss Cosmetic Missile"] = {
139907,
},
["Sha Boss Stalker Cosmetic"] = {
139908,
},
["Weekly 5-Man Boss Tracking Quest"] = {
139912,
},
["Termodinámica"] = {
139913,
},
["[DND] Pierre"] = {
139915,
},
["Invocar a granjero Yoon"] = {
139916,
},
["Expansión térmica"] = {
139917,
139921,
139971,
},
["[DND] Pierre 1"] = {
139918,
},
["Seleccionado: Intercambio de materia"] = {
139919,
},
["[DND] Pierre 2"] = {
139920,
},
["[DND] Summon Basic Campfire - Pierre"] = {
139929,
},
["[DND] Despawn Basic Campfire - Pierre"] = {
139930,
},
["Alfeñique Zandalari"] = {
139932,
},
["Monicaco Zandalari"] = {
139933,
},
["Gorgojo Zandalari"] = {
139934,
},
["Intro Scene Prevention Aura"] = {
139935,
},
["Frenesí de hidra"] = {
139942,
},
["Summon Stern Eye Wrapper [DNT]"] = {
139946,
},
["Anim Replacement: Swim/Fly -> Walk"] = {
139950,
},
["Derribo izquierdo"] = {
139953,
},
["Derribo derecho"] = {
139954,
},
["Timed Run Started Spell"] = {
139955,
},
["Thunder Forged Spear Cosmetic Sparkles"] = {
139956,
},
["Potenciar lanza del relámpago"] = {
139959,
},
["Hozen Faction Set, Hated"] = {
139962,
},
["Oscuridad sobrecogedora"] = {
139964,
181614,
181615,
181616,
},
["Lanzar semillas de cantaflor"] = {
139975,
},
["Lanzar semillas de culebraíz"] = {
139977,
},
["Lanzar semillas enigma"] = {
139978,
},
["Lanzar semillas de bulbomago"] = {
139981,
},
["Lanzar semillas de cactus Cortaviento"] = {
139983,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["Lanzar semillas de hojarraptor"] = {
139986,
},
["See Anduin's Cane in Mason's Folly"] = {
139988,
},
["See Anduin at Mason's Folly"] = {
139989,
},
["Invocar sha parasitante"] = {
139990,
},
["Difusión"] = {
139991,
139992,
139993,
139994,
209725,
209831,
209832,
209838,
209841,
},
["Mason's Folly Finale Event"] = {
139999,
},
["Tiempo limitado"] = {
140000,
},
["Sujetando Lanza del relámpago"] = {
140004,
},
["Scenario Completion Blackout Aura"] = {
140005,
},
["Summon Treasure Saurok"] = {
140008,
},
["¡De repente un tesoro saurok!"] = {
140009,
},
["Sueño eterno"] = {
140011,
339372,
},
["Golpe de Lanza del relámpago"] = {
140012,
},
["Al'chukla Credit"] = {
140015,
},
["Lanza del relámpago envainada"] = {
140017,
},
["Haz cargado"] = {
140018,
},
["Charged Beam (Right Hand)"] = {
140020,
},
["Activar todos los yunques"] = {
140027,
},
["Visual de Amplificador Arcano"] = {
140028,
},
["Escala de hidra"] = {
140029,
},
["Cadenas pesadas"] = {
140030,
140032,
299059,
340100,
},
["Pet Saver Aura"] = {
140033,
145318,
},
["Ji-Kun Pet Saver Area Triggers [DNT]"] = {
140035,
140037,
},
["Eliminar fase"] = {
140038,
141869,
142020,
},
["Malfunctioning Arcane Amplifier Visual"] = {
140039,
},
["Magnificencia de cuero"] = {
140040,
},
["Magnificencia de escamas"] = {
140041,
},
["Amplificador Arcano estropeado"] = {
140042,
140045,
},
["Golpe de árbol de relámpagos"] = {
140043,
},
["Corazón del Dragón"] = {
140050,
},
["Cinders Backup"] = {
140053,
},
["Invocar montura de jugador"] = {
140056,
140093,
140119,
140126,
},
["Teletransporte a la Isla del Trueno"] = {
140059,
140125,
},
["Diamante primigenio"] = {
140060,
},
["Visual de Descarga eléctrica"] = {
140061,
},
["Restauración celestial"] = {
140065,
},
["Mano ígnea"] = {
140066,
},
["Líder de manada"] = {
140070,
197080,
452155,
452195,
},
["Teletransporte al cementerio"] = {
140072,
},
["Abandonando límites de misión"] = {
140078,
},
["Acelerón rabioso"] = {
140079,
158986,
159001,
159002,
159004,
159028,
159029,
159055,
160460,
163180,
163823,
170208,
170211,
},
["Misiles ígneos"] = {
140083,
},
["Far Left Knockback"] = {
140085,
},
["Far Right Knockback"] = {
140086,
},
["Protección de límites de misión"] = {
140089,
140792,
},
["Summon Boardgame Event Bunny"] = {
140091,
},
["Garfas infectadas"] = {
140092,
140094,
158498,
167571,
},
["Stairway Action Trigger Delay"] = {
140096,
},
["Summon Intro Scene"] = {
140097,
140130,
142541,
146710,
},
["Teletransporte a Malandanza"] = {
140099,
140756,
},
["Thunder Forged Spear Cosmetic (Lightning Strikes)"] = {
140100,
},
["Lightning Strike (Cosmetic)"] = {
140101,
140507,
140527,
140540,
140678,
140681,
140857,
},
["See Anduin Upstairs"] = {
140104,
},
["Ira de los Zandalari"] = {
140108,
},
["Activar yunque aleatorio"] = {
140111,
},
["Golpe de dos manos"] = {
140112,
},
["Energía vil"] = {
140116,
140135,
140136,
140137,
140141,
140159,
140160,
140161,
140163,
140164,
215378,
224219,
233111,
239496,
240121,
},
["Actitud de barrera"] = {
140117,
},
["Defender Self Stun DND"] = {
140120,
},
["Exponerse"] = {
140131,
140133,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Chispa de vida de Zanza"] = {
140142,
},
["Insignia del Embate de los Atracasol"] = {
140143,
},
["Insignia superior del Embate de los Atracasol"] = {
140144,
},
["Insignia de la Ofensiva del Kirin Tor"] = {
140145,
},
["Insignia superior de la Ofensiva del Kirin Tor"] = {
140147,
},
["Nether Wyrm Spawn"] = {
140151,
},
["Insignia del Asalto del Shadopan"] = {
140152,
},
["Summon Zandalari Rider"] = {
140153,
},
["Veneno Petaloscuro"] = {
140154,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["Desbloqueando tesoro funerario de Lei Shen"] = {
140156,
},
["Shoot - Zandalari Mount"] = {
140157,
},
["Shoot - Zandalari Troll"] = {
140158,
},
["Proyecto de instrucción: picos de hierro fantasma"] = {
140165,
},
["Proyecto de instrucción: marcos de hierro fantasma"] = {
140166,
},
["Proyecto de instrucción: sartenes de hierro fantasma"] = {
140167,
},
["Proyecto de instrucción: estatua de hierro fantasma"] = {
140168,
},
["Create Tile Trap Area Trigger"] = {
140170,
140786,
298298,
},
["Loot Room Completion Area"] = {
140172,
},
["Bonus Burial Trove Key"] = {
140174,
},
["Crear piedras rituales Shan'ze"] = {
140175,
},
["Temporizador de crear piedras rituales Shan'ze"] = {
140176,
},
["Púa abisal"] = {
140178,
211476,
211478,
246090,
246091,
246092,
},
["Tormenta adherente"] = {
140180,
},
["Talega de pellejo magnífico"] = {
140185,
},
["Bridge Event"] = {
140186,
},
["Summon Image of Wrathion"] = {
140195,
},
["Alas de Wrathion"] = {
140197,
140520,
},
["Maldición de piedra"] = {
140207,
182131,
224563,
259817,
369365,
},
["Quemadura de viento"] = {
140208,
1246227,
},
["Wrathion Comment"] = {
140214,
},
["Machaque resonante"] = {
140220,
140221,
140224,
140225,
325605,
325632,
},
["Gran mención de la Ofensiva del Kirin Tor"] = {
140226,
},
["Gran mención del Embate de los Atracasol"] = {
140228,
},
["Gran mención del Asalto del Shadopan"] = {
140235,
},
["Restallido de relámpagos"] = {
140236,
140239,
140240,
140241,
140244,
140261,
},
["Zul'chaka Cosmetic"] = {
140237,
},
["Ra-den - LFR Rep Gain"] = {
140242,
},
["Espíritu eterno"] = {
140247,
},
["Cuernoatroz primigenio dorado"] = {
140249,
},
["Cuernoatroz primigenio carmesí"] = {
140250,
},
["Onda de poderío"] = {
140254,
140256,
140257,
140259,
},
["Purple Fire Cosmetic"] = {
140255,
},
["Robando pedidos de taller"] = {
140260,
},
["Robando pedidos de taller AICast"] = {
140262,
},
["Force Cast - Summon Elemental"] = {
140264,
},
["Summon Thunder King Finale"] = {
140265,
},
["Disparo recto"] = {
140267,
140273,
},
["Extraer sangre"] = {
140278,
184371,
},
["Difusión de sangre"] = {
140279,
},
["Bolas de Fuego con objetivo jugador"] = {
140280,
},
["Fuente de calaveras"] = {
140281,
140282,
140283,
140284,
},
["Bolas de Escarcha con objetivo jugador"] = {
140285,
},
["Bolas de veneno con objetivo jugador"] = {
140286,
},
["Bolas Arcanas con objetivo jugador"] = {
140287,
},
["Aliviar huesos"] = {
140290,
},
["Reforzar huesos"] = {
140291,
},
["Baliza del Kirin Tor"] = {
140292,
140294,
140295,
},
["Lanzar huesos"] = {
140293,
193316,
208244,
285171,
315508,
473248,
1214909,
},
["Escudo conductor"] = {
140296,
},
["Baliza Atracasol"] = {
140297,
140298,
140300,
},
["Añadir a porcentaje participador"] = {
140302,
140303,
},
["Quest Turn-In Check"] = {
140304,
140305,
},
["Tajo solar"] = {
140311,
},
["Retirada táctica"] = {
140312,
156220,
156883,
339651,
339654,
366866,
366869,
389688,
389890,
},
["Remolino poderoso"] = {
140313,
140314,
},
["Himno de silencio"] = {
140315,
},
["Machaque eléctrico"] = {
140316,
},
["Mirada espiritual"] = {
140322,
140669,
140675,
},
["Chispa de arcanita"] = {
140324,
},
["Erupción gaseosa"] = {
140325,
140326,
140336,
},
["Ondas de Luz"] = {
140327,
140330,
},
["Alas de venganza"] = {
140331,
},
["Water Splash (Self) - Aura"] = {
140332,
},
["Carga de forja del Trueno"] = {
140334,
140382,
140487,
140489,
},
["Barril de cerveza"] = {
140335,
422465,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Sujetando el corazón"] = {
140338,
},
["Atracción temible"] = {
140340,
140341,
140342,
140344,
},
["Activar yunque más cercano"] = {
140343,
},
["Invocar bomba de Taoshi"] = {
140345,
},
["Tajo lunar"] = {
140346,
},
["Proyección de fuerza"] = {
140347,
},
["Giro valeroso"] = {
140349,
},
["Desactivar todos los yunques"] = {
140350,
140545,
},
["Desenrabietar"] = {
140352,
},
["Chorros de fuego"] = {
140354,
140357,
140358,
140373,
308939,
},
["Ventocoraza"] = {
140356,
140372,
},
["Leviatán muerto (cosmético)"] = {
140359,
},
["Estandarte de la Ofensiva del Kirin Tor"] = {
140365,
},
["Estandarte del Embate de los Atracasol"] = {
140370,
},
["Pica glacial"] = {
140377,
199509,
199786,
214325,
284840,
284844,
338488,
338493,
338560,
338561,
338622,
346529,
346531,
346534,
346544,
346578,
388033,
1236209,
1236211,
1262860,
1262862,
1292270,
1294151,
1294152,
1294155,
1294156,
},
["Estocada llameante"] = {
140378,
},
["Quest Bang for PvE vs. PvP Choice"] = {
140379,
},
["Escudo de esputo de hidra"] = {
140380,
},
["Destruir bastón de Antonidas"] = {
140386,
},
["Trigger Iris Cinematic"] = {
140388,
},
["Llama a pterrorala"] = {
140389,
},
["Barrido poderoso"] = {
140390,
},
["Teletransporte al Foso de Producción de Saurok"] = {
140395,
},
["Temblor fétido"] = {
140397,
140405,
140406,
140407,
},
["Paliza"] = {
140398,
149834,
149835,
161397,
162306,
174087,
174464,
252635,
257817,
257818,
260214,
363388,
432068,
456246,
458228,
458685,
459799,
469692,
1216186,
1252738,
1252741,
},
["Misil de Disparo recto"] = {
140399,
},
["Marca del profeta"] = {
140400,
},
["Pisotón de demosaurio"] = {
140409,
},
["Bramido de demosaurio"] = {
140411,
},
["Aplastamiento de gravedad"] = {
140412,
140413,
140420,
},
["Fuerza de los loa"] = {
140415,
140422,
},
["Loa del ravasaurio"] = {
140417,
},
["Regurgitación acídula"] = {
140424,
140427,
},
["Despertar a borrachuzo"] = {
140426,
},
["Desmayado"] = {
140430,
174794,
332501,
},
["Dolor de cabeza insufrible"] = {
140434,
},
["Resarcimiento"] = {
140435,
},
["Golpe desde las Sombras"] = {
140437,
140438,
196958,
222775,
},
["Amenaza de muerte a los no tanques"] = {
140440,
},
["Víctima de una emboscada"] = {
140447,
},
["Agitación"] = {
140448,
219109,
219111,
390938,
},
["Flema vil"] = {
140454,
140456,
140460,
140476,
178495,
178496,
201269,
201299,
211310,
211311,
213594,
213595,
213596,
213597,
213598,
213599,
220979,
220983,
220984,
221122,
230063,
230065,
250776,
250777,
253387,
1214545,
},
["Bombas de humo"] = {
140467,
140625,
},
["Invocar objetivo de canal"] = {
140473,
},
["Seleccionar objetivo de canal"] = {
140477,
},
["Atraer a objetivos cercanos"] = {
140479,
},
["Cosmetic - Submerge Emerge"] = {
140483,
179813,
281455,
390806,
},
["Create Frozen Rune Trap Area Trigger"] = {
140484,
},
["Trampa de runa congelada"] = {
140485,
},
["Veneno de la piedra"] = {
140486,
},
["Invocar portal a la Isla del Trueno"] = {
140491,
140492,
},
["Maldición de lenguas balbuceantes"] = {
140496,
},
["Legado de sangre"] = {
140497,
140498,
},
["Desactivar campo de fuerza"] = {
140500,
},
["Malestar"] = {
140501,
140503,
},
["Charco volátil"] = {
140506,
},
["Mutación volátil"] = {
140508,
141094,
374365,
374372,
376199,
376212,
376278,
},
["Mutar a Primordius volátil"] = {
140509,
},
["Cese"] = {
140511,
140513,
140514,
140515,
140517,
140519,
},
["Cease Teleport"] = {
140512,
},
["Spirit Mask Death"] = {
140518,
},
["Ríos de sangre"] = {
140526,
140550,
140556,
},
["Desistir"] = {
140531,
},
["Veneno encantado"] = {
140541,
223101,
1316541,
},
["Potenciar hacha"] = {
140543,
},
["Abominación mutada"] = {
140544,
},
["Totalmente mutado"] = {
140546,
140706,
},
["Guardar/Retirar mascota"] = {
140557,
290841,
},
["Restore Pet"] = {
140558,
161132,
},
["Break Player Targetting"] = {
140562,
},
["Toque de Ksu'la"] = {
140568,
},
["Lección de Ícaro"] = {
140571,
},
["Eternal Guardian Spawn"] = {
140577,
},
["Bell Channel"] = {
140579,
},
["Sound Effect Aura 1"] = {
140585,
},
["Sound Effect Aura 2"] = {
140587,
},
["Sound Effect Aura 3"] = {
140588,
},
["Sound Effect Aura 4"] = {
140589,
},
["Sound Effect Aura 5"] = {
140590,
},
["Sound Effect Aura 6"] = {
140591,
},
["Dropped [DNT]"] = {
140593,
},
["Deflagración fúngica"] = {
140596,
140598,
415345,
415356,
},
["Llamada sónica"] = {
140600,
},
["Majestad de Moira"] = {
140602,
435177,
},
["Internal Maze Test CCW [DNT]"] = {
140603,
},
["Internal Maze Test CW [DNT]"] = {
140604,
},
["Reliquary Pick (Creature Visual)"] = {
140607,
},
["Generic Area Trigger (On Interact)"] = {
140610,
},
["Reliquary Pick (Create Area Trigger)"] = {
140611,
},
["Alivio de Moira"] = {
140614,
448092,
448093,
448531,
},
["Desaparecer"] = {
140617,
141024,
149501,
149502,
209026,
},
["Activate Bell"] = {
140627,
},
["Prisión eterna"] = {
140629,
},
["Alas de mántide marrones"] = {
140633,
},
["Crear elementales"] = {
140634,
140635,
140636,
},
["Barrera de arcanita"] = {
140661,
140662,
},
["Cero probabilidades de golpe crítico"] = {
140664,
},
["Cancel Scene Aura"] = {
140670,
},
["Rugido horripilante"] = {
140673,
232331,
425035,
},
["Pisotón de tremor"] = {
140676,
},
["Lanzar estalactita"] = {
140677,
},
["Nieblas asfixiantes"] = {
140682,
186338,
186339,
186347,
241182,
241183,
241184,
},
["Aliento corrosivo"] = {
140684,
140685,
140686,
162236,
162238,
174453,
283578,
283621,
283623,
385172,
413483,
1296957,
1301491,
1301493,
1303103,
},
["Flagquest The Mission"] = {
140698,
},
["Caparazón de cristal: ¡plena potencia!"] = {
140701,
},
["Defending the Rift Kill Credit - backup"] = {
140705,
},
["Canalizando tormentas"] = {
140708,
},
["Recluta del Escuadrón Gob"] = {
140713,
140714,
142021,
142022,
142783,
142784,
},
["See Chat Bubble on Toya"] = {
140723,
},
["[DNT] Tell Feather to Loop Hold"] = {
140732,
},
["Bebida correcta"] = {
140738,
},
["Bebida incorrecta"] = {
140739,
},
["Actor asesinado de Mingus"] = {
140745,
},
["Fuego de titán"] = {
140746,
140747,
},
["Ojo de titán"] = {
140748,
140750,
},
["Cólera de titán"] = {
140751,
140752,
223132,
223911,
390524,
},
["Mirada de titán"] = {
140754,
140755,
},
["Objetivo de la bala"] = {
140770,
140771,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["Protección de Yelmo de mando"] = {
140782,
},
["Destruir cetro"] = {
140783,
},
["Cancel Taoshi Aura on Demon Creator"] = {
140785,
},
["Feed Appearance Spell (Alternate Color) [DNT]"] = {
140788,
},
["Cancel Thunderous Innervation on Players"] = {
140791,
},
["Start Seek the Singal"] = {
140793,
},
["Actor asesinado de Chapuzón y Bobalicón"] = {
140796,
},
["Blessed Transformation Light"] = {
140799,
},
["Start Infiltrate the Temple"] = {
140802,
},
["Lightning Storm"] = {
140819,
},
["Área hexagonal 01"] = {
140822,
},
["Área hexagonal 02"] = {
140823,
},
["Área hexagonal 03"] = {
140824,
},
["Área hexagonal 04"] = {
140825,
},
["Área hexagonal 05"] = {
140826,
},
["Área hexagonal 06"] = {
140827,
},
["Maestro hexagonal"] = {
140828,
},
["Veneno automático"] = {
140829,
},
["Invocar veneno"] = {
140830,
},
["Veneno repugnante"] = {
140831,
140999,
141000,
141001,
141002,
141007,
141012,
},
["Explosión de veneno repugnante"] = {
140832,
},
["Internal Brawl Test"] = {
140840,
},
["Pechera escamada artesanal de Gladiador infame"] = {
140841,
},
["Sobrehombros de placas de tinieblas artesanales de Gladiador infame"] = {
140842,
},
["Musleras de placas de tinieblas artesanales de Gladiador infame"] = {
140843,
},
["Yelmo de placas de tinieblas artesanal de Gladiador infame"] = {
140844,
},
["Guanteletes de placas de tinieblas artesanales de Gladiador infame"] = {
140845,
},
["Pechera de placas de tinieblas artesanal de Gladiador infame"] = {
140846,
},
["Estasis ocular"] = {
140849,
143006,
},
["Montar en Hexos"] = {
140850,
},
["[DNT] Durumu Entrance Stalker"] = {
140853,
},
["Teleport to Durumu [DNT]"] = {
140854,
},
["Pelea a puñetazos"] = {
140858,
},
["Esquivar hacia la izquierda"] = {
140859,
},
["Esquivar hacia la derecha"] = {
140860,
},
["Esquivar hacia atrás"] = {
140861,
},
["Gancho derecho"] = {
140862,
141100,
330264,
},
["Yo soy Níbilis"] = {
140864,
},
["Nibilibufo"] = {
140865,
},
["Life Drain Warning[DNT]"] = {
140866,
},
["Efecto de hozen-fu extremo"] = {
140872,
},
["Esquivar de nuevo"] = {
140873,
},
["Invocar vehículo de Ty'thar"] = {
140875,
},
["Vagoneta de la Alianza"] = {
140876,
},
["Admiral Rogers Script Effect"] = {
140885,
},
["Ty'thar Death Prevention Aura"] = {
140887,
},
["¡Kapum!"] = {
140889,
},
["MAZE STARTS HERE  - 1 [DNT]"] = {
140898,
},
["MAZE STARTS HERE  - 2 [DNT]"] = {
140899,
},
["MAZE STARTS HERE  - 3 [DNT]"] = {
140900,
},
["MAZE STARTS HERE  - 4 [DNT]"] = {
140901,
},
["MAZE STARTS HERE  - 5 [DNT]"] = {
140902,
},
["MAZE STARTS HERE  - 6 [DNT]"] = {
140903,
},
["MAZE STARTS HERE  - 7 [DNT]"] = {
140904,
},
["MAZE STARTS HERE  - 8 [DNT]"] = {
140905,
},
["MAZE STARTS HERE  - 9 [DNT]"] = {
140906,
},
["MAZE STARTS HERE  - 10 [DNT]"] = {
140907,
},
["MAZE STARTS HERE  - 11 [DNT]"] = {
140908,
},
["MAZE STARTS HERE  - 12 [DNT]"] = {
140909,
},
["MAZE STARTS HERE  - 13 [DNT]"] = {
140910,
},
["MAZE STARTS HERE  - Collected [DNT]"] = {
140911,
},
["Desplegar caja bum"] = {
140912,
},
["¡Derribo!"] = {
140913,
405784,
},
["Volver a levantarse"] = {
140915,
},
["Encender mechas"] = {
140918,
},
["Puerta sellada"] = {
140923,
},
["Bum bum en caja mejorado"] = {
140924,
},
["Relog Catcher"] = {
140925,
},
["Test Cone Spell"] = {
140927,
},
["Sellar canal de la puerta"] = {
140929,
},
["Invocar espíritu de cuernoatroz"] = {
140945,
140947,
},
["Fijación temible"] = {
140946,
},
["Vínculo débil"] = {
140948,
140949,
},
["Explosión de paquete grúmel"] = {
140950,
298063,
},
["Grisbum"] = {
140954,
},
["Grisgrís bueno"] = {
140955,
},
["Gloves Up"] = {
140957,
},
["Lanzar grisgrís"] = {
140962,
},
["Invocar grisgrís"] = {
140964,
},
["Lanzar grismal"] = {
140967,
},
["Invocar grismal"] = {
140968,
},
["Lanzar gris(mal)grís"] = {
140969,
},
["Grismal"] = {
140975,
},
["Goblin corrupto"] = {
140980,
143386,
},
["Canción de Chiriflauta"] = {
140982,
},
["Cantata de chirifláutico"] = {
140983,
},
["Aria de grisgrís malo"] = {
140986,
},
["Lanzar chiriflauta de la suerte"] = {
140988,
},
["Npc Join Player Party Test Spell (Internal Only)"] = {
140989,
},
["Bomba más pequeña asesinada"] = {
140992,
},
["Durumu Eye Trail - Orange [DNT]"] = {
141006,
},
["Durumu Eye Trail - Red [DNT]"] = {
141008,
},
["Durumu Eye Trail - Blue [DNT]"] = {
141009,
},
["Durumu Eye Trail - Yellow [DNT]"] = {
141010,
},
["Charca de flemas"] = {
141013,
},
["Exit Chamber [DNT]"] = {
141014,
},
["Cosmetic - Parachute (Chest)"] = {
141016,
},
["Sing"] = {
141017,
141018,
},
["Invocar grisgrís malo"] = {
141019,
},
["Llamar a grisgrís malo"] = {
141020,
},
["Grisgrís malo"] = {
141027,
},
["Tengo mi paquete grúmel"] = {
141029,
},
["Detonación de plumas"] = {
141038,
141039,
},
["Jump Nearby on Spawn"] = {
141040,
},
["Aluvión de puños"] = {
141046,
},
["Gnomish Tesla Coil Visual"] = {
141047,
},
["Stealth and Invisibility Detection [DNT]"] = {
141048,
141753,
141956,
413451,
},
["Effects Test"] = {
141049,
},
["Effects Test - Clean-Up"] = {
141050,
},
["Salto espeluznante"] = {
141053,
},
["Dejar grupo de jugador"] = {
141057,
144417,
221181,
},
["¡Sobrecargado!"] = {
141059,
293935,
},
["¡Piedra, papel, tijera!"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
289554,
},
["Sombrero de señora"] = {
141063,
},
["Sobrecargando espiral Tesla"] = {
141065,
},
["Revolotear"] = {
141066,
423064,
1259692,
},
["Fuse Visual"] = {
141068,
141075,
},
["Papel"] = {
141071,
141072,
},
["Tijera"] = {
141073,
141074,
},
["Aliento frío"] = {
141076,
141078,
348271,
},
["Activate After Fight Feathers[DNT]"] = {
141079,
},
["Experimental: Ojos de lobo brillantes"] = {
141080,
},
["Acorazado"] = {
141084,
262150,
315961,
315962,
},
["Activar barril aleatorio"] = {
141099,
141847,
},
["Invocar mecha"] = {
141101,
},
["Arremetida corporal"] = {
141102,
},
["Jeremy's Time Spell"] = {
141118,
},
["P.I.C.O.T.A.Z.O. eléctrico"] = {
141129,
},
["Tótem de visión lejana"] = {
141130,
155101,
},
["¡Rebote crítico!"] = {
141142,
},
["Parada de estoque"] = {
141152,
},
["Experimento fallido"] = {
141155,
},
["Vase Artifact (Creature Visual)"] = {
141160,
},
["Vase Artifact (Create Area Trigger)"] = {
141161,
},
["Artefacto de jarrón"] = {
141163,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
},
["Libro artefacto"] = {
141166,
},
["Pergamino artefacto"] = {
141169,
},
["Scroll Artifact (Create Area Trigger)"] = {
141171,
},
["Scroll Artifact (Creature Visual)"] = {
141172,
},
["Canal de experimentos"] = {
141185,
},
["Núcleo de Sima Ígnea"] = {
141186,
},
["Tajo vertical"] = {
141187,
142894,
},
["Golpe ciego"] = {
141189,
141290,
246120,
246377,
442913,
},
["Tantear"] = {
141191,
141292,
246122,
412464,
433030,
442915,
},
["Cuchilla ciega"] = {
141192,
442919,
},
["Cajón de artefactos"] = {
141194,
},
["Crate of Artifacts (Create Area Trigger)"] = {
141195,
},
["Crate of Artifacts (Creature Visual)"] = {
141196,
},
["Activador de cuchillas"] = {
141197,
},
["Escudo de Urtharges"] = {
141203,
141387,
},
["Horde Flag Carrier Faction Reaction"] = {
141204,
},
["Alliance Flag Carrier Faction Reaction"] = {
141205,
},
["Invertir disparo"] = {
141207,
},
["RPS Winner Check"] = {
141209,
},
["Vagoneta de la Horda"] = {
141210,
},
["Ordenar disparo"] = {
141222,
141223,
},
["Elegir piedra"] = {
141224,
141226,
1266205,
},
["General Purpose Bunny ZTO"] = {
141225,
144597,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Invocar al pequeño Bling"] = {
141228,
},
["Desarreglo"] = {
141229,
},
["Preparándose para descargar..."] = {
141230,
},
["Estocada ascendente"] = {
141235,
},
["Invocar vientos altos"] = {
141236,
},
["Sacar papel"] = {
141237,
},
["Bofetada de calentamiento"] = {
141238,
},
["Invocar rocas débiles"] = {
141239,
141240,
},
["Colección de artefactos"] = {
141241,
},
["Rocas débiles"] = {
141242,
141247,
},
["Spellcast Omni Freeze"] = {
141245,
},
["Invocar rocas"] = {
141246,
141248,
},
["Cubierto con papel"] = {
141249,
},
["Empate (piedra)"] = {
141250,
},
["Entrenamiento de robustez"] = {
141252,
264662,
382940,
},
["Base de Venus Atrapamoscas"] = {
141253,
},
["Goren Visual"] = {
141254,
154451,
},
["Invocar esbirro de arena"] = {
141257,
},
["Teletransporte del jugador"] = {
141259,
},
["Teletransporte de Thatt"] = {
141260,
},
["Invocar a Venus Atrapamoscas"] = {
141261,
},
["Objetivo de Bombas fuera"] = {
141263,
141443,
142859,
},
["Venus Atrapamoscas"] = {
141265,
},
["Elegir papel"] = {
141267,
141338,
},
["Sacar tijeras"] = {
141268,
},
["Invocar tijeras rotas"] = {
141269,
141270,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Sombrero de princesa"] = {
141273,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Invocar a Ga'nar"] = {
141279,
143664,
143891,
149075,
149567,
149760,
149774,
150151,
151700,
},
["Explosives Stash Cosmetic"] = {
141280,
143418,
},
["Run To Cache Dummy"] = {
141281,
},
["Dropping Gunpowder Cosmetic"] = {
141282,
},
["Cara de espada"] = {
141283,
},
["Gunpowder Drop Channel Cosmetic"] = {
141284,
},
["Gunpowder Trail Channel Cosmetic"] = {
141285,
},
["Invocar vehículo para llegar hasta los Exiliados"] = {
141287,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["Apaleo salvaje"] = {
141293,
155290,
238246,
238250,
240547,
240635,
256882,
256884,
259165,
357508,
357509,
409128,
1264355,
1264359,
},
["KneelLoop Anim Kit Flavor"] = {
141296,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Give Wolf Credit 3 + Apply Aura"] = {
141298,
},
["Kill Credit: Frostwolf Exile"] = {
141312,
},
["Reproducir escena"] = {
141313,
1308558,
151119,
156867,
157598,
157747,
158597,
158614,
159081,
159323,
159341,
159342,
159343,
159352,
159376,
161174,
161175,
161758,
161759,
161760,
161762,
162060,
163413,
165258,
166523,
166524,
167257,
169788,
170312,
172784,
176779,
178459,
187864,
207842,
213175,
216309,
218317,
219979,
226372,
229649,
229969,
239255,
239285,
241681,
279645,
291067,
291237,
308543,
311007,
316684,
318810,
325363,
328645,
330502,
333035,
333196,
333309,
334087,
334571,
343493,
347672,
353709,
358532,
362977,
366397,
366414,
421099,
421138,
422707,
422708,
422709,
422710,
422711,
422715,
422718,
422719,
428527,
428528,
441666,
447386,
450046,
454467,
455916,
455918,
455920,
455921,
455922,
464916,
467652,
467654,
467659,
467661,
467702,
467703,
467706,
467711,
467712,
467713,
469988,
473018,
1242762,
1250547,
1282849,
1282851,
1287311,
1287338,
},
["Cañón láser"] = {
141314,
},
["Ira Zandalari"] = {
141315,
},
["Liberar al explorador Barbapétrea"] = {
141316,
},
["Siguiendo un rastro de sangre"] = {
141320,
141322,
143307,
},
["Tracking a Blood Trail - Clean Up"] = {
141321,
},
["Vampírico"] = {
141324,
142151,
},
["Explosión volátil"] = {
141326,
195712,
234707,
300095,
333225,
333253,
333255,
424913,
1290650,
},
["Brebaje volátil"] = {
141327,
183005,
184836,
184837,
208007,
350901,
441362,
441368,
441375,
441379,
443003,
},
["Elemental Death (General Trigger 1 on Boss)"] = {
141328,
},
["Estandarte de ira Zandalari"] = {
141329,
},
["Chain Lightning Visual"] = {
141335,
415274,
},
["Hose Cosmetic Spell"] = {
141336,
},
["El Rey y el Consejo"] = {
141337,
},
["El Jefe de Guerra y la Oscuridad"] = {
141339,
},
["Invocar libros rasgados"] = {
141343,
141344,
},
["El Jefe de Guerra y la Oscuridad - Completado"] = {
141347,
},
["Elegir tijeras"] = {
141348,
141349,
},
["Empate (papel)"] = {
141350,
},
["Empate (tijeras)"] = {
141351,
},
["Invocar tijeras"] = {
141352,
141353,
},
["Scissors Visual"] = {
141358,
},
["Cohete bastante preciso"] = {
141359,
141361,
},
["Crear mena de hierro fantasma"] = {
141363,
},
["Gesta: Daga en la Oscuridad"] = {
141364,
},
["Gesta: Templanza"] = {
141366,
},
["Gesta: Batalla en Alta Mar"] = {
141367,
},
["Gesta: Sangre en la Nieve"] = {
141368,
},
["Gesta: Los Secretos de Sima Ígnea"] = {
141372,
},
["Gesta: Corazón Oscuro de Pandaria"] = {
141375,
},
["Entregar suministros"] = {
141378,
217330,
218166,
384297,
384328,
384402,
387875,
},
["Escopeta"] = {
141381,
149308,
149309,
149317,
370291,
370292,
},
["Path of the Last Emperor: Summon Seer Hao Pham Roo"] = {
141384,
},
["Tótem de Escarcha"] = {
141386,
},
["Munición de escopeta"] = {
141389,
149310,
},
["Sin munición"] = {
141390,
149311,
158340,
},
["Disparar a leal"] = {
141392,
},
["Modo de asalto"] = {
141395,
},
["Intensificando asalto"] = {
141396,
},
["Viento congelante"] = {
141397,
},
["Modo de artillería"] = {
141400,
246301,
},
["Artillería de precisión"] = {
141401,
},
["Invocar H2-0"] = {
141402,
},
["Crear kyparita"] = {
141406,
},
["Invocar zona de fuego"] = {
141408,
},
["Congelar invocación sólida"] = {
141409,
},
["Golpe de artillería"] = {
141411,
141417,
141422,
141472,
141473,
141474,
141475,
141476,
141477,
141478,
141479,
160298,
160299,
162075,
162077,
164399,
188736,
217107,
217145,
246305,
246310,
252511,
252512,
252513,
252524,
252536,
253531,
253534,
253536,
254456,
262888,
278038,
278039,
278040,
},
["Libros rasgados"] = {
141412,
},
["Llamada de refuerzo"] = {
141414,
},
["Destrozar hechizo"] = {
141421,
},
["Sabiduría de Hekima"] = {
141423,
},
["Chorro venenoso"] = {
141427,
},
["Ventisca estremecedora"] = {
141428,
},
["Cortes de papel diminutos"] = {
141429,
},
["Bola de papel"] = {
141431,
},
["Fin de escena"] = {
141432,
},
["Pequeño lobo feroz"] = {
141433,
},
["Custodio de bestias"] = {
141434,
},
["Abisal del Espacio Abisal"] = {
141435,
},
["Saltamareas"] = {
141436,
},
["Cabrilla corrupta"] = {
141437,
},
["Maleficio absoluto"] = {
141444,
},
["Acechador Colmillo Torcido"] = {
141446,
},
["Atracador de bolsillo"] = {
141447,
},
["Clamavacío inferior"] = {
141448,
},
["Prole de halcón fénix"] = {
141449,
},
["Tito"] = {
141450,
},
["Diablillo maligno"] = {
141451,
},
["50% de reducción de amenaza"] = {
141453,
},
["Path of the Last Emperor: Summon Climbing Rope Bunny"] = {
141460,
},
["Rocas en caída"] = {
141461,
141463,
163897,
163900,
199458,
199460,
295465,
295469,
295534,
302971,
},
["Sabiduría del Emperador"] = {
141464,
},
["Sangre de los nacidos de la muerte"] = {
141466,
141469,
141500,
},
["Corte con papel"] = {
141467,
262875,
312816,
},
["Explosión saboteadora"] = {
141468,
},
["Tijeras cortantes"] = {
141470,
141471,
},
["Lágrimas de Neltharion"] = {
141483,
141505,
143303,
143304,
143305,
143306,
},
["Cohete de mortero"] = {
141486,
141487,
},
["Invocar ira ígnea"] = {
141488,
},
["Polvo cegador de asesino"] = {
141495,
141498,
141515,
},
["Agua en la cisterna"] = {
141496,
},
["Test Event Trigger"] = {
141497,
},
["Tirar agua"] = {
141499,
},
["Desafío de Yu'lon"] = {
141501,
141518,
141519,
141520,
141521,
141522,
141523,
141524,
141525,
141526,
141527,
},
["Llevando oro"] = {
141503,
167588,
},
["Phase Placement Script YU'LON"] = {
141506,
},
["Evaporar"] = {
141507,
171078,
437450,
450853,
461542,
464311,
464315,
464320,
1266473,
},
["Pólvora cegadora de asesino"] = {
141508,
141509,
141516,
},
["Reino del Fuego"] = {
141510,
141511,
141512,
141513,
142017,
142348,
143603,
143604,
},
["Barril de naranjas"] = {
141514,
},
["Phase Prevention Aura - Jade Temple"] = {
141529,
},
["Path of the Last Emperor: Rope Anchor Visual"] = {
141530,
},
["Detector de la fase 01"] = {
141535,
141676,
141761,
141822,
},
["Senda del último emperador"] = {
141543,
},
["Detector de la fase 02"] = {
141549,
141678,
141765,
141824,
},
["Alliance Visual"] = {
141551,
162651,
178737,
178738,
},
["Horde Visual"] = {
141555,
162660,
178736,
178739,
},
["Mecarmadura Alfa"] = {
141558,
},
["Razorbite Facing"] = {
141560,
},
["Force Player to Summon H2-0"] = {
141568,
},
["Detector de la fase 03"] = {
141569,
141684,
141768,
141826,
},
["Invocar Caminasol Dezco"] = {
141570,
},
["Detector de la fase 04"] = {
141572,
141687,
141773,
141828,
},
["Detector de la fase 05"] = {
141573,
141692,
141779,
141830,
},
["Detector de la fase 06"] = {
141574,
141697,
141781,
141833,
},
["Detector de la fase 07"] = {
141575,
141699,
141783,
141835,
},
["Detector de la fase 08"] = {
141576,
141701,
141786,
141837,
},
["Invocar imagen de Wrathion"] = {
141591,
141593,
141595,
141596,
141603,
141605,
141670,
},
["Detector de la fase 09"] = {
141592,
141704,
141788,
141839,
},
["Detector de la fase 10"] = {
141594,
141707,
141792,
141841,
},
["Victoria de Lei Shi"] = {
141597,
},
["Invisible"] = {
141606,
141610,
176026,
228525,
246274,
250873,
283126,
302332,
307195,
310407,
336317,
345820,
356741,
358960,
360824,
363704,
371124,
392191,
395375,
420556,
428208,
441757,
1214685,
},
["Alpha Fade Out"] = {
141608,
168015,
},
["Odio de arrabio"] = {
141612,
141614,
143400,
},
["Agua ionizada"] = {
141613,
},
["Arma"] = {
141617,
141638,
419889,
419890,
419891,
419892,
420072,
420073,
420074,
420075,
423956,
423957,
423958,
423959,
423960,
},
["Explosión de descarga de Escarcha"] = {
141621,
},
["Réplica ígnea"] = {
141624,
},
["Agostar con antorcha"] = {
141627,
},
["Enfriamiento"] = {
141639,
141649,
374398,
394588,
394590,
394596,
420170,
},
["Recoger explosivos"] = {
141640,
179701,
},
["Bloqueo de la escolta de Dranosh'ar"] = {
141642,
},
["Invocar barril explosivo"] = {
141644,
159741,
159742,
159743,
159744,
159746,
},
["¡Estuvo cerca!"] = {
141647,
},
["Rastreando"] = {
141648,
251599,
324610,
},
["\"A Little Field Work\" - Completion Credit"] = {
141652,
},
["Arco desmoronado"] = {
141653,
},
["Remove Scouting Dranosh'ar and Clean-Up"] = {
141654,
},
["Salto de Wrathion"] = {
141655,
},
["Crear hoja de té verde"] = {
141656,
},
["Crear amapola de lluvia"] = {
141657,
},
["Crear hierbaseda"] = {
141658,
},
["Crear lirio de las nieves"] = {
141659,
},
["Crear seta del inocente"] = {
141660,
},
["Crear hierba profanada"] = {
141661,
},
["Ira primigenia"] = {
141663,
204276,
243818,
244812,
264667,
272678,
275200,
288267,
288269,
289520,
357650,
1242159,
},
["Sangre oscura"] = {
141665,
142150,
},
["Desafío de Xuen"] = {
141666,
141671,
141677,
141680,
141685,
141690,
141695,
141698,
141700,
141703,
141706,
},
["Cosmetic - Kneel+Work Breakable"] = {
141667,
},
["Cosmetic - Kneel + Skinning Breakable"] = {
141668,
},
["Phase Placement Script XUEN"] = {
141669,
},
["Imagen"] = {
141672,
231619,
},
["Imagen de venda"] = {
141673,
},
["Phase Prevention Aura - Tiger Temple"] = {
141675,
},
["Orb of Power (Create Area Trigger)"] = {
141682,
},
["Orb of Power (Creature Visual)"] = {
141683,
},
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["Presencia del Hijo de los Dragones"] = {
141696,
141705,
142487,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["Superadhesivo"] = {
141708,
},
["Azufre fundido"] = {
141709,
141710,
141716,
141717,
184404,
},
["Invocar a asaltante de caravanas"] = {
141714,
},
["Summon Healing Orb B (DNT)"] = {
141718,
},
["Summon Healing Orb C (DNT)"] = {
141719,
},
["Summon Healing Orb D (DNT)"] = {
141720,
},
["Summon Destruction Orb A (DNT)"] = {
141721,
},
["Summon Destruction Orb B (DNT)"] = {
141723,
},
["Summon Destruction Orb C (DNT)"] = {
141724,
},
["Summon Destruction Orb D (DNT)"] = {
141725,
},
["Roca de Zulu"] = {
141728,
141734,
},
["Launch Task: Scorpar Husks"] = {
141729,
},
["Launch Task: Wooly Clefthoof Pelts"] = {
141730,
},
["Launch Task: Thunderlord Insignias"] = {
141731,
},
["Launch Task: Warm Frostpear Bulbs"] = {
141732,
},
["Launch Task: Kill Gron"] = {
141733,
},
["Add Summon Visual"] = {
141735,
},
["Invocaciones del eremita Cho"] = {
141738,
},
["Desafío aceptado"] = {
141743,
},
["Bálsamo Lenguavil"] = {
141746,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["Nube de tósigo"] = {
141750,
142561,
156491,
156508,
156510,
},
["Zulu"] = {
141752,
},
["Invocar a Vol'jin"] = {
141755,
284180,
284480,
285299,
},
["Desafío de Niuzao"] = {
141756,
141758,
141764,
141766,
141772,
141777,
141780,
141782,
141784,
141787,
141791,
},
["Phase Placement Script NIUZAO"] = {
141757,
},
["Phase Prevention Aura - Ox Temple"] = {
141759,
},
["Atar cuerda de escalar"] = {
141760,
141790,
141814,
141907,
141908,
},
["Path of the Last Emperor: Cancel Lead Climber"] = {
141762,
},
["Mochila"] = {
141763,
472705,
},
["Antorcha Lenguavil"] = {
141767,
141769,
},
["Scene: Battle of Razor Hill Prelude"] = {
141774,
},
["Scene: Battle of Razor Hill Prelude - Clean Up"] = {
141776,
},
["Flecha ígnea"] = {
141785,
},
["Gahz'rooki"] = {
141789,
},
["Golpe Lenguavil"] = {
141794,
},
["Invocar dechado: Skeer"] = {
141795,
},
["Invocar dechado: Hisek"] = {
141796,
},
["Invocar dechado: Ka'roz"] = {
141797,
},
["Invocar dechado: Korven"] = {
141798,
},
["Invocar dechado: Kaz'tik"] = {
141799,
},
["Invocar dechado: Xaril"] = {
141800,
},
["Invocar dechado: Rik'kal"] = {
141801,
},
["Invocar dechado: Iyyokuk"] = {
141802,
},
["Invocar dechado: Kil'ruk"] = {
141803,
},
["Invocar dechados"] = {
141804,
},
["Llevar venda"] = {
141805,
},
["Sujetando bomba"] = {
141806,
},
["Phase Prevention Aura - Crane Temple"] = {
141808,
},
["Desafío de Chi-Ji"] = {
141813,
141821,
141823,
141825,
141827,
141829,
141831,
141834,
141836,
141838,
141840,
},
["Phase Placement Script CHI-JI"] = {
141815,
},
["Caravan Credit Cover"] = {
141816,
},
["Hacha arrojadiza"] = {
141818,
},
["Lanzamiento de Lanza Negra"] = {
141819,
},
["Llevando algo"] = {
141842,
},
["Infundir armadura - Cinturón"] = {
141843,
},
["¡Quieta ahí, caravana!"] = {
141848,
},
["Invocar estoque"] = {
141849,
},
["Ojo compuesto"] = {
141852,
148651,
},
["Piernas fuertes"] = {
141853,
143963,
143964,
148608,
148650,
},
["Maestro del ámbar"] = {
141854,
142616,
148649,
},
["Mente dominante"] = {
141855,
148648,
205367,
},
["Amplio saber de boticario"] = {
141856,
148656,
},
["Científico loco"] = {
141857,
143277,
144829,
148654,
433079,
},
["Ingenioso"] = {
141858,
148653,
},
["Infundir armadura - Coraza"] = {
141861,
},
["Infundir armadura - Botas"] = {
141863,
},
["Infundir armadura - Guantes"] = {
141864,
},
["Infundir armadura - Yelmo"] = {
141865,
},
["Infundir armadura - Leotardos"] = {
141866,
},
["Infundir armadura - Sobrehombros"] = {
141867,
},
["Test OG Visual Effect"] = {
141871,
},
["Llamar a elemental"] = {
141872,
},
["Target in Combat (DNT)"] = {
141875,
},
["Acoplar bala de cañón 1"] = {
141879,
},
["Acoplar bala de cañón 2"] = {
141880,
},
["Acoplar bala de cañón 3"] = {
141881,
},
["Ataque Lenguavil"] = {
141882,
141883,
141884,
},
["Acoplar batería 1"] = {
141887,
},
["Acoplar batería 2"] = {
141888,
},
["Acoplar poni flotador"] = {
141889,
},
["Echar al maestro"] = {
141890,
},
["Acoplar yema de huevo"] = {
141891,
},
["Poni flotador"] = {
141898,
271676,
},
["Batería"] = {
141904,
153016,
153026,
208248,
1217260,
1234440,
},
["Escupiendo yema"] = {
141912,
},
["Destrozar tierra"] = {
141913,
141916,
149945,
149956,
149963,
150292,
150294,
150295,
150296,
150322,
150323,
150324,
150325,
150344,
},
["Yema de huevo"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
},
["Reductor de cuerpo entero"] = {
141917,
},
["Cosmetic - Beam (Purple)"] = {
141922,
},
["Trigger to Nazgrim"] = {
141924,
},
["Trigger to Riko"] = {
141925,
},
["Activar a chamán oscuro"] = {
141926,
},
["Basic Damage: Bronze"] = {
141927,
},
["Dolores crecientes"] = {
141928,
},
["Palabra de poder: arrrr"] = {
141929,
141959,
},
["Irisado"] = {
141930,
142458,
142459,
142460,
142461,
142462,
142463,
},
["Make Real Wrathion"] = {
141935,
},
["Invocar taladro de transición"] = {
141936,
},
["Lanzar bala de cañón"] = {
141937,
261821,
},
["Adds: Skeer"] = {
141938,
},
["Adds: Hisek"] = {
141939,
},
["Adds: Ka'roz"] = {
141940,
},
["Adds: Korven"] = {
141941,
},
["Adds: Kaz'tik"] = {
141942,
},
["Adds: Xaril"] = {
141943,
},
["Adds: Rik'kal"] = {
141944,
},
["Adds: Iyyokuk"] = {
141945,
},
["Adds: Kil'ruk"] = {
141946,
},
["Equipo espía: Paso de las Sombras"] = {
141948,
141953,
},
["Lanzar batería"] = {
141949,
},
["Lanzar poni flotador"] = {
141951,
},
["PEDAZO DE EXPLOSIÓN"] = {
141954,
},
["Save/Dismiss Target Pet"] = {
141955,
},
["Path of the Last Emperor: Cancel Helping Seer Hao"] = {
141957,
},
["Trigger Player Defeat"] = {
141958,
143035,
},
["Dados piratas malditos"] = {
141961,
142060,
},
["Eliminar enemigos"] = {
141963,
},
["Prenderse fuego"] = {
141964,
},
["Favor de pirata"] = {
141968,
},
["Tambores de espíritu de Sen'jin"] = {
141970,
},
["Caravan Credit 01"] = {
142001,
},
["Escolta de caravana"] = {
142003,
},
["Caravan Credit 02"] = {
142006,
},
["Caravan Credit 03"] = {
142007,
},
["Caravan Credit 04"] = {
142008,
},
["Caravan Credit 05"] = {
142009,
},
["Caravan Credit 06"] = {
142010,
},
["Caravan Credit 07"] = {
142011,
},
["Caravan Credit 08"] = {
142012,
},
["Caravan Credit 09"] = {
142013,
},
["Caravan Credit 10"] = {
142014,
},
["Trigger Player Victory"] = {
142019,
},
["Apagar fuego"] = {
142023,
},
["Fluido viviente"] = {
142028,
},
["Horror viscoso"] = {
142029,
},
["Pequeña inmundicia"] = {
142030,
},
["Marca negra"] = {
142037,
257004,
257005,
},
["Tromba molotov"] = {
142041,
142042,
142044,
},
["Ardiendo"] = {
142043,
213334,
215663,
215706,
215707,
223134,
230966,
231910,
232399,
232573,
232637,
282051,
283960,
284062,
308614,
309356,
309359,
309363,
314798,
315818,
319403,
326783,
331295,
331303,
331310,
352885,
353452,
359643,
386216,
386437,
417857,
421580,
425458,
427637,
427639,
427648,
466676,
1262897,
1295740,
1295742,
1305306,
},
["Invocar a Vol'jin y Baine"] = {
142045,
142051,
},
["Llamando a escuadrón de zapadores"] = {
142056,
142076,
},
["Maldición de Alta Mar"] = {
142059,
},
["Tirar dados malditos"] = {
142061,
},
["Mod Scale -10%"] = {
142062,
},
["Basic Damage: Silver"] = {
142063,
},
["Basic Damage: Gold"] = {
142064,
},
["Basic Damage: Endless"] = {
142065,
},
["Trigger Advice 01"] = {
142066,
},
["Trigger Advice 02"] = {
142067,
},
["Trigger Advice 03"] = {
142068,
},
["Trigger Advice 04"] = {
142069,
},
["Trigger Advice 05"] = {
142070,
},
["Trigger Advice 06"] = {
142071,
},
["Prender mecha"] = {
142072,
},
["Pegaso"] = {
142073,
},
["Trigger Start VO"] = {
142075,
},
["Trigger Wrathion Speech"] = {
142079,
142080,
142082,
142334,
143496,
143520,
143521,
143522,
},
["Ascuas aplastantes"] = {
142091,
142092,
142093,
142094,
},
["Old God/Sha Empowered"] = {
142098,
},
["Llamar a Mugg"] = {
142099,
},
["Razorgrin Hop"] = {
142100,
},
["Dream Brew Highlight"] = {
142101,
},
["Atronar titánico"] = {
142108,
},
["Guardián maldito"] = {
142109,
},
["Bramido perturbador"] = {
142111,
},
["Prueba fallada"] = {
142112,
147497,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Autobeneficio"] = {
142115,
142408,
142409,
143679,
143680,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Hacha giratoria"] = {
142123,
142125,
142127,
162155,
162156,
162157,
180882,
180883,
219166,
219193,
266191,
266192,
1251801,
1251805,
},
["Award - Kor'kron Command Posts"] = {
142126,
},
["Path of the Last Emperor: Create Seer Hao Checkpoint"] = {
142128,
},
["Award - Operation: Darkspear Destruction"] = {
142131,
},
["Award - Kor'kron Supply Lines"] = {
142133,
},
["Embajador de la Alianza"] = {
142134,
},
["Lluvia de hojas"] = {
142135,
142136,
142137,
},
["Lluvia de piedras"] = {
142139,
167295,
167300,
313768,
},
["Vida de pirata"] = {
142140,
142143,
},
["Llegada de Elaglo"] = {
142141,
},
["Enjambre de cohetes"] = {
142142,
142144,
142146,
142147,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["Alarido de horror"] = {
142152,
},
["Corazón de Y'Shaarj"] = {
142154,
},
["Heart Corruption Visual"] = {
142155,
},
["Teleporter Spawn"] = {
142156,
},
["Egreso"] = {
142162,
142164,
},
["Kill Credit - Anchor A"] = {
142165,
},
["Kill Credit - Anchor B"] = {
142166,
},
["Kill Credit - Anchor C"] = {
142167,
},
["Kill Credit - Anchor D"] = {
142168,
},
["Kill Credit - Anchor E"] = {
142169,
},
["Paso de las Sombras hemorrágico"] = {
142171,
},
["Objetivo de escopeta"] = {
142176,
},
["Haz de cuerda de mototortuga acuática"] = {
142179,
142183,
},
["Battle of Sen'jin - Prep"] = {
142182,
},
["Spawn Orbs (Force Cast)"] = {
142184,
},
["Turtle Jetski Water Jet Visual"] = {
142185,
},
["Maintain Wrathion"] = {
142186,
142188,
142277,
142289,
},
["Montar en tortugas marinas"] = {
142187,
},
["Detonación de Glóbulo de ámbar"] = {
142191,
},
["Cadena del guardián"] = {
142192,
142883,
349910,
349920,
},
["Path of the Last Emperor: Phase Aura"] = {
142197,
},
["Guiar a escalador"] = {
142198,
},
["Bombas de tósigo"] = {
142199,
142200,
142209,
},
["Fuerza malévola"] = {
142202,
142203,
142840,
},
["Chuchería inferior para mascotas"] = {
142204,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Despawn Wrathion"] = {
142207,
},
["Toxina del aire"] = {
142208,
},
["Challenge Kill Credit"] = {
142213,
},
["Wrathion Become Questgiver"] = {
142215,
},
["Disparo triple"] = {
142222,
336727,
1296220,
1297854,
1297869,
1297876,
1298632,
1298633,
1307573,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["Tiburón a la caza"] = {
142225,
},
["\"Gathering Intelligence\" - Nazgrim Tracking Flagged"] = {
142226,
},
["Path of the Last Emperor: Maintain Summon and Vehicle Aura"] = {
142231,
},
["Pollo de invisibilidad"] = {
142233,
},
["Campeón luchador"] = {
142234,
142239,
142240,
142241,
142242,
142243,
142244,
142245,
142246,
142247,
142248,
142249,
143625,
},
["Deshabilitar cambio de especialización"] = {
142236,
},
["Invocar tiburón ballena"] = {
142237,
},
["Sanar Ilusión"] = {
142238,
142336,
},
["Test Reputation Set"] = {
142250,
},
["Resurrección nonata"] = {
142255,
},
["Val'kyr nonata"] = {
142256,
1294046,
},
["Enfoque de Val'kyr nonata"] = {
142258,
},
["Invocar maestro Gadrin"] = {
142259,
},
["Dracohalcón rojo acorazado"] = {
142266,
},
["Consistencia de Los Baldíos"] = {
142271,
},
["Eructo de birraguita"] = {
142274,
142275,
},
["Empacho de Birraguita"] = {
142278,
},
["Birraguita"] = {
142279,
},
["Presteza de Los Baldíos"] = {
142280,
},
["Letalidad de escorpión"] = {
142286,
},
["Autoperjuicio"] = {
142291,
},
["Derrotado"] = {
142292,
179844,
217410,
397752,
397754,
1268879,
1268880,
1289817,
},
["Shuriken envenenado"] = {
142295,
},
["Mugguear"] = {
142297,
},
["Cerrar puertas"] = {
142300,
},
["Sangre febril"] = {
142302,
},
["Tajo enfermizo"] = {
142303,
},
["Cancelar sangre febril"] = {
142304,
},
["Player Summon Wrathion (Xuen Completion)"] = {
142305,
},
["Tierra en ruinas"] = {
142306,
142307,
142308,
142309,
142310,
142311,
142316,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["Capa de pollo de invisibilidad"] = {
142313,
},
["Sangre cáustica"] = {
142315,
235679,
235681,
374327,
1283687,
1283690,
},
["Demonios del pasado"] = {
142319,
142390,
},
["Hacha de rebote"] = {
142324,
},
["Pistola géiser del Shadopan"] = {
142325,
},
["Calar"] = {
142326,
},
["Furia crepitante"] = {
142327,
1269215,
},
["Suelo electrificado"] = {
142329,
145547,
303324,
1297034,
},
["Invocar imagen de Alamuerte"] = {
142330,
142332,
142441,
142443,
},
["Maintain Deathwing Image"] = {
142331,
142442,
},
["Trigger Deathwing Speech"] = {
142333,
},
["Ping Wrathion"] = {
142335,
376354,
},
["Abrir puertas"] = {
142337,
300793,
},
["Tótem de descarga de veneno"] = {
142339,
142341,
145549,
},
["Tótem de magma inestable"] = {
142340,
142342,
142344,
142346,
},
["Barrera caótica"] = {
142343,
},
["Montar en balancín"] = {
142347,
},
["Ojos del Destructor"] = {
142349,
},
["Tortos Geyser Win Spell"] = {
142350,
},
["Invocar elemental de magma"] = {
142352,
142353,
142354,
142355,
142495,
142496,
142497,
142498,
},
["Ilusión goblin"] = {
142364,
},
["Teletransporte a Trinquete"] = {
142365,
},
["Miembro del grupo de Wrathion"] = {
142369,
},
["Controlar a Jerry"] = {
142372,
},
["Uno"] = {
142373,
},
["Dos"] = {
142374,
},
["Tres"] = {
142375,
},
["Cuatro"] = {
142376,
},
["Cinco"] = {
142377,
},
["Seis"] = {
142378,
},
["Siete"] = {
142379,
},
["Ocho"] = {
142380,
},
["Rayo agorero"] = {
142382,
},
["Torbellino oscuro"] = {
142383,
142384,
142385,
220246,
220247,
220256,
220259,
220263,
220268,
},
["Cálculo"] = {
142386,
142517,
},
["Arco de arrabio"] = {
142387,
},
["Rango diminuto de ataque"] = {
142394,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Calor humeante"] = {
142400,
375317,
},
["Player Summon Wrathion (Yu'lon Completion)"] = {
142402,
},
["Summon Wrathion (Yu'lon Completion)"] = {
142404,
},
["Golpes de ascuas"] = {
142406,
142407,
},
["Red de los Lanza Negra"] = {
142410,
},
["Kor'kron Thrall Fodder"] = {
142411,
},
["Charco de ascuas"] = {
142413,
},
["Cálculo demente: filo ígneo"] = {
142416,
},
["Cálculo demente"] = {
142417,
},
["Custom - Cosmetic Net Self"] = {
142418,
},
["Defensa de Zen'tabra"] = {
142419,
},
["Comentario de Zen'tabra"] = {
142420,
},
["Patada ascendente"] = {
142422,
},
["Trigger Wrathion's Attack"] = {
142425,
},
["Zen'tabra Intro Aura"] = {
142428,
},
["New Test Spell"] = {
142454,
},
["Canalización de Fuego con portal"] = {
142455,
},
["Transform - Druid Cat Form - Troll"] = {
142456,
},
["Remove Scouting Dranosh'ar - Final"] = {
142457,
},
["Eliminar perjuicio de dados"] = {
142467,
},
["Encantar arma: Acero danzante sangriento"] = {
142468,
},
["Encantar arma: Espíritu de conquista"] = {
142469,
},
["Tótem de resaca"] = {
142472,
142473,
},
["Door Explosion (Sound Only)"] = {
142474,
},
["Fixate Beam Cosmetic"] = {
142477,
180876,
180877,
180878,
},
["Dracohalcón azul acorazado"] = {
142478,
},
["Carga sangrienta"] = {
142484,
162594,
193016,
193091,
194564,
452828,
452830,
454726,
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["¡Expuesto!"] = {
142489,
},
["Feromonas confinadas"] = {
142492,
142524,
142559,
145285,
145747,
145748,
},
["Cadena destripadora"] = {
142499,
142505,
142506,
164579,
},
["Teletransporte cuerpo a cuerpo"] = {
142502,
142503,
},
["Cálculo demente: calamidad cacofónica"] = {
142504,
},
["Ritualista de las sombras mogu"] = {
142508,
142510,
144893,
145245,
149285,
149290,
149303,
},
["Calculadora"] = {
142513,
},
["Calcular"] = {
142514,
},
["Caravana errante de cuidahogar"] = {
142515,
},
["Cuadrar"] = {
142518,
148807,
},
["Carta de desafío del abuelo Chiriflauta"] = {
142519,
142520,
234134,
},
["Mejora prima"] = {
142523,
},
["Estatua de piedra"] = {
142526,
250488,
250489,
250494,
},
["Inyección tóxica"] = {
142528,
},
["Secuencia de diagnóstico"] = {
142529,
},
["Acero danzante sangriento"] = {
142530,
},
["Bloody Dancing Steel (DND)"] = {
142531,
},
["Toxina: azul"] = {
142532,
},
["Toxina: roja"] = {
142533,
},
["Toxina: amarilla"] = {
142534,
},
["Espíritu de conquista"] = {
142535,
},
["Spirit of Conquest (Passive)"] = {
142536,
},
["Humo de avistador"] = {
142537,
},
["Generar cría"] = {
142538,
},
["Enjambre mántide"] = {
142539,
145806,
},
["Force Cast - Scouting Dranosh'ar"] = {
142543,
},
["Tornado de Thrall"] = {
142545,
},
["Boticario: Conocimiento"] = {
142546,
},
["Toxina: naranja"] = {
142547,
},
["Toxina: morada"] = {
142548,
},
["Toxina: verde"] = {
142549,
},
["Purificación de boticario: azul"] = {
142553,
},
["Purificación de boticario: roja"] = {
142554,
},
["Purificación de boticario: amarilla"] = {
142555,
},
["Veneno: Azul"] = {
142556,
},
["Veneno: Rojo"] = {
142557,
},
["Veneno: Amarillo"] = {
142558,
},
["Cubrir de ámbar"] = {
142564,
142566,
142618,
142619,
},
["Patada de repulsión"] = {
142567,
142631,
162668,
162673,
164315,
164396,
164449,
},
["Regeneración de ámbar"] = {
142576,
144119,
297558,
297569,
307338,
307339,
},
["Círculo divino"] = {
142581,
142583,
142585,
142586,
142593,
142602,
142603,
142605,
142606,
142607,
142609,
142610,
142611,
142612,
142614,
},
["Forgemaster Spawn Cosmetic"] = {
142594,
},
["Boticario: Cataplasma volátil"] = {
142598,
},
["Despawn Clone"] = {
142601,
245827,
},
["Spider Spawn"] = {
142604,
},
["Player Summon Wrathion (Chi-ji Completion)"] = {
142615,
},
["Summon Wrathion (Chi-ji Completion)"] = {
142620,
},
["Machaque de cruzado"] = {
142624,
},
["Cerveza de burbujas maldita"] = {
142626,
},
["Tormenta de plátanos"] = {
142627,
142628,
142629,
142639,
},
["Cuchilla de carnicero"] = {
142634,
},
["Potenciado por Y'Shaarj"] = {
142635,
},
["Bestia mushan fornida de luchador"] = {
142641,
},
["Phoenix Hawk Hatchling Passive"] = {
142642,
},
["Aliento de halcón fénix"] = {
142643,
},
["Encender sangre"] = {
142646,
},
["Tierra giratoria"] = {
142647,
142648,
},
["Mudar"] = {
142651,
146889,
},
["Teletransportar objetivo a uno mismo"] = {
142653,
},
["Tainted Waveling Passive"] = {
142656,
},
["Netherspace Abyssal Passive"] = {
142658,
},
["Filthling Passive"] = {
142660,
},
["Estandarte de Zandalar"] = {
142669,
},
["Invocar flores beligerantes"] = {
142670,
},
["Invocar a espíritu díscolo"] = {
142674,
},
["Lesser Voidcaller Passive"] = {
142675,
},
["Gear Icon (Player Name)"] = {
142677,
},
["Coilfang Stalker Passive"] = {
142680,
},
["Invocación del jugador del Tigre"] = {
142682,
},
["Invocar al Tigre"] = {
142683,
},
["Invocación del jugador del Dragón de Jade"] = {
142684,
},
["Launch Quest: War is Coming"] = {
142688,
},
["Espitar barril"] = {
142690,
},
["Transformación en Kil'rek"] = {
142697,
},
["Revolverse"] = {
142700,
197111,
},
["Controlar kunchong"] = {
142702,
144305,
},
["Menagerie Custodian Passive"] = {
142703,
142704,
},
["Camuflaje verde"] = {
142709,
},
["Tito Cosmetic Aura"] = {
142710,
},
["Invocación del jugador del Buey Negro"] = {
142711,
},
["Invocación del jugador de la Grulla Roja"] = {
142713,
},
["Cardaluz"] = {
142714,
},
["Shimmerweed (Create Area Trigger)"] = {
142715,
},
["Invocar tornado"] = {
142717,
364497,
},
["Shimmerweed (Creature Visual)"] = {
142718,
},
["Gancho elevador"] = {
142721,
146489,
146491,
146500,
},
["Sistemas de defensa inestables"] = {
142722,
144256,
144273,
144281,
144921,
145685,
145687,
145688,
145838,
146529,
147672,
147673,
148505,
149117,
},
["Camuflaje azul"] = {
142724,
},
["Catalizador: Azul"] = {
142725,
},
["Catalizador: Rojo"] = {
142726,
},
["Catalizador: Amarillo"] = {
142727,
},
["Catalizador: Naranja"] = {
142728,
},
["Catalizador: Morado"] = {
142729,
},
["Catalizador: Verde"] = {
142730,
},
["Catalizador: Blanco"] = {
142731,
},
["Camuflaje amarillo"] = {
142732,
},
["Camuflaje rojo"] = {
142733,
},
["Reacción: Azul"] = {
142735,
},
["Reacción: Rojo"] = {
142736,
},
["Reacción: Amarillo"] = {
142737,
},
["Reacción: Naranja"] = {
142738,
},
["Reacción: Morado"] = {
142739,
},
["Reacción: Verde"] = {
142740,
},
["Reacción: Blanco"] = {
142741,
},
["Tornado Visual"] = {
142742,
},
["Estado de creación de capa de Wrathion"] = {
142743,
},
["Lanzar a Tito"] = {
142744,
},
["Ping Xuen"] = {
142746,
},
["Ping Yu'lon"] = {
142747,
},
["Ping Niuzao"] = {
142748,
},
["Martillo de yunque pandaren"] = {
142749,
},
["Ping Chi-ji"] = {
142750,
},
["Test Spell - For Russell"] = {
142751,
},
["Impacto celestial"] = {
142755,
},
["Mecarmadura Beta"] = {
142756,
},
["Encogimiento periódico"] = {
142758,
},
["Pulso"] = {
142759,
142765,
182920,
194849,
194853,
194880,
196462,
202202,
213286,
214893,
215263,
215264,
268024,
357243,
357253,
357254,
1325811,
},
["Ira temible"] = {
142760,
},
["Tito Annoying Yipping Passive"] = {
142762,
},
["Esferas celestiales de Wrathion"] = {
142763,
},
["Demoler armadura"] = {
142764,
},
["Tierra destrozada"] = {
142766,
142768,
161893,
164934,
164936,
164937,
164938,
188912,
204666,
218407,
218409,
218410,
218412,
},
["Capa completa"] = {
142767,
},
["Haz de estasis"] = {
142769,
142776,
356031,
},
["Carga devastadora"] = {
142773,
142774,
159518,
159519,
159520,
159551,
285277,
285301,
},
["Nova"] = {
142775,
149277,
206794,
242396,
1232136,
1232145,
1272755,
},
["Mecarmadura Gamma"] = {
142777,
},
["Mecarmadura Delta"] = {
142778,
},
["Mecarmadura Epsilon"] = {
142779,
},
["Mecarmadura Omega"] = {
142780,
},
["Ñam ñam ñam ñam ñam ñam ñam"] = {
142788,
},
["Mecamejora"] = {
142795,
},
["Path of the Last Emperor: Ask Seer Hao for Rope"] = {
142796,
},
["Vapores ponzoñosos"] = {
142797,
},
["Anillo explosivo"] = {
142798,
142799,
142800,
142801,
142802,
142803,
144191,
144192,
144193,
144194,
144195,
},
["Gran picoteo"] = {
142804,
},
["Path of the Last Emperor: Rope Anchor Boss Emote"] = {
142805,
},
["Aura de caravana"] = {
142806,
},
["Protección de titán"] = {
142807,
},
["Filo ígneo"] = {
142808,
142809,
142811,
},
["Niebla siniestra"] = {
142812,
142813,
142945,
148095,
148110,
},
["Aliento de Y'Shaarj"] = {
142816,
142842,
},
["kramer state kit beam test"] = {
142817,
},
["Soplo gélido"] = {
142819,
},
["Fragmentos de Escarcha"] = {
142825,
159032,
178520,
},
["Ghost Cow State"] = {
142827,
},
["Destripador ilusorio"] = {
142828,
},
["Místico ilusorio"] = {
142833,
},
["Mur ilusorio"] = {
142834,
},
["Tejeámbar ilusorio"] = {
142835,
},
["Guardián ilusorio"] = {
142836,
},
["Sha ilusorio"] = {
142837,
},
["Alma en pena ilusoria"] = {
142838,
},
["Lanzaplátanos ilusorio"] = {
142839,
},
["Objective Fail Dummy"] = {
142841,
},
["Gesta: Corazón Oscuro de Pandaria (heroico)"] = {
142843,
},
["Corrupción de Y'Shaarj"] = {
142848,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["Miasma ancestral"] = {
142861,
142906,
143018,
143042,
143047,
143983,
149440,
149443,
},
["Barrera ancestral"] = {
142862,
142864,
455293,
},
["Barrera ancestral débil"] = {
142863,
},
["Barrera ancestral fuerte"] = {
142865,
},
["Cosmetic - EmoteWork"] = {
142868,
},
["Territorio en combate"] = {
142869,
},
["Give Malkorok Energy"] = {
142871,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Marco de unidad del Gremio de luchadores"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["Cataplasma volátil"] = {
142877,
142897,
},
["Dragón hada encantado"] = {
142878,
},
["Anciano floreciente"] = {
142880,
},
["Fire Trap (Create Area Trigger)"] = {
142881,
},
["Destruir armadura"] = {
142882,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Amarradero de hierro"] = {
142905,
},
["Usar amarradero de hierro"] = {
142908,
},
["Invocar caballo de guerra de hierro"] = {
142909,
},
["Caballo de guerra fantasmal vinculahierro"] = {
142910,
},
["Throw Gold (Visual)"] = {
142911,
},
["Energía desplazada"] = {
142913,
142928,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["Confalón de batalla Lanza Negra"] = {
142915,
142916,
},
["Flauta de Xan'tish"] = {
142917,
},
["Hojas afiladas como cuchillas"] = {
142918,
142922,
142930,
},
["Palo de lluvia"] = {
142920,
},
["Fijación de Ty'thar"] = {
142921,
},
["Kil'ruk el Atracavientos"] = {
142926,
},
["Golpes reblandecedores"] = {
142927,
142929,
},
["Venas expuestas"] = {
142931,
},
["Xaril, la Mente Envenenada"] = {
142932,
},
["Dejar cajón de suministros"] = {
142933,
},
["Catalizador retrasado: Azul"] = {
142935,
},
["Catalizador retrasado: Rojo"] = {
142936,
},
["Catalizador retrasado: Amarillo"] = {
142937,
},
["Catalizador retrasado: Naranja"] = {
142938,
},
["Catalizador retrasado: Morado"] = {
142939,
},
["Catalizador retrasado: Verde"] = {
142940,
},
["Volver a la piedra"] = {
142944,
144872,
144873,
145483,
145489,
145499,
145514,
145537,
148508,
148509,
148511,
333145,
},
["Reconstitución carmesí"] = {
142947,
145270,
145271,
},
["Apuntar"] = {
142948,
144759,
464460,
464469,
1250044,
1273128,
1273129,
1273132,
},
["Leotardos de nube blanca"] = {
142951,
},
["Leotardos de poleo"] = {
142952,
},
["Calzones de merodeador Krasari"] = {
142953,
},
["Grebas de trillium benditas"] = {
142954,
},
["Leotardos del cielo nocturno"] = {
142955,
},
["Calzones de lirio de las nieves"] = {
142956,
},
["Quijotes de acechador del cañón"] = {
142957,
},
["Musleras de trillium de protector"] = {
142958,
},
["Quijotes de trillium del Vengador"] = {
142959,
},
["Cinturón de nube blanca"] = {
142960,
},
["Cinturón de poleo"] = {
142961,
},
["Cinturón de merodeador Krasari"] = {
142962,
},
["Cinturón de trillium bendito"] = {
142963,
},
["Cinturón del cielo nocturno"] = {
142964,
},
["Cinturón de lirio de las nieves"] = {
142965,
},
["Cinturón de acechador del cañón"] = {
142966,
},
["Guardarrenes de trillium de protector"] = {
142967,
},
["Pechero de trillium del Vengador"] = {
142968,
},
["Pellejo magnífico endurecido"] = {
142976,
},
["Energía implosiva"] = {
142980,
142986,
142987,
142988,
144069,
},
["Error de personalización"] = {
142981,
},
["Wolf Pack Guardian Clean-Up"] = {
142982,
},
["Listo para explotar"] = {
142997,
145987,
145993,
145996,
146365,
147404,
148054,
148055,
148056,
275892,
275893,
275894,
},
["Salto de mina reptadora sobrecargada"] = {
143001,
},
["¡Detonar!"] = {
143002,
144026,
149146,
},
["Challenge Accepted Skip"] = {
143003,
},
["Patada de corrupción"] = {
143007,
143009,
143010,
},
["Trigger Wrathion Speech Skip"] = {
143008,
143012,
},
["Paño celestial"] = {
143011,
},
["Brebaje corrupto"] = {
143019,
143021,
143023,
145605,
145608,
145609,
145610,
145611,
145612,
145615,
145617,
},
["Volver a ser un niño"] = {
143034,
144355,
},
["Challenge in Progress (Xuen)"] = {
143036,
},
["Challenge in Progress (Yu'lon)"] = {
143037,
},
["Challenge in Progress (Chi-Ji)"] = {
143038,
},
["Challenge in Progress (Niuzao)"] = {
143039,
},
["Can Skip (Xuen)"] = {
143043,
},
["Can Skip (Yu'lon)"] = {
143044,
},
["Can Skip (Chi-Ji)"] = {
143045,
},
["Can Skip (Niuzao)"] = {
143046,
},
["Jeremy's Test Visual"] = {
143052,
},
["Manteo de crueldad artesanal de Gladiador malévolo"] = {
143053,
},
["Manteo de destreza artesanal de Gladiador malévolo"] = {
143054,
},
["Cordón de crueldad artesanal de Gladiador malévolo"] = {
143055,
},
["Cordón de precisión artesanal de Gladiador malévolo"] = {
143056,
},
["Cordón de meditación artesanal de Gladiador malévolo"] = {
143057,
},
["Botines de crueldad artesanales de Gladiador malévolo"] = {
143058,
},
["Botines de prontitud artesanales de Gladiador malévolo"] = {
143059,
},
["Botines de meditación artesanales de Gladiador malévolo"] = {
143060,
},
["Esposas de precisión artesanales de Gladiador malévolo"] = {
143061,
},
["Esposas de destreza artesanales de Gladiador malévolo"] = {
143062,
},
["Esposas de meditación artesanales de Gladiador malévolo"] = {
143063,
},
["Mantón de crueldad artesanal de Gladiador malévolo"] = {
143064,
},
["Mantón de destreza artesanal de Gladiador malévolo"] = {
143065,
},
["Mantón de meditación artesanal de Gladiador malévolo"] = {
143066,
},
["Manoplas de seda artesanales de Gladiador malévolo"] = {
143067,
},
["Capucha de seda artesanal de Gladiador malévolo"] = {
143068,
},
["Calzas de seda artesanales de Gladiador malévolo"] = {
143069,
},
["Toga de seda artesanal de Gladiador malévolo"] = {
143070,
},
["Amito de seda artesanal de Gladiador malévolo"] = {
143071,
},
["Guantes de tela lunar artesanales de Gladiador malévolo"] = {
143072,
},
["Yelmo de tela lunar artesanal de Gladiador malévolo"] = {
143073,
},
["Leotardos de tela lunar artesanales de Gladiador malévolo"] = {
143074,
},
["Toga de tela lunar artesanal de Gladiador malévolo"] = {
143075,
},
["Manto de tela lunar artesanal de Gladiador malévolo"] = {
143076,
},
["Guantes de satén artesanales de Gladiador malévolo"] = {
143077,
},
["Caperuza de satén artesanal de Gladiador malévolo"] = {
143078,
},
["Leotardos de satén artesanales de Gladiador malévolo"] = {
143079,
},
["Toga de satén artesanal de Gladiador malévolo"] = {
143080,
},
["Manto de satén artesanal de Gladiador malévolo"] = {
143081,
},
["Capa de prontitud artesanal de Gladiador malévolo"] = {
143082,
},
["Capa de destreza artesanal de Gladiador malévolo"] = {
143083,
},
["Manoplas de tejido vil artesanales de Gladiador malévolo"] = {
143084,
},
["Capucha de tejido vil artesanal de Gladiador malévolo"] = {
143085,
},
["Calzas de tejido vil artesanales de Gladiador malévolo"] = {
143086,
},
["Vestiduras de tejido vil artesanales de Gladiador malévolo"] = {
143087,
},
["Amito de tejido vil artesanal de Gladiador malévolo"] = {
143088,
},
["Guantes de pellejo de dragón artesanales de Gladiador malévolo"] = {
143089,
},
["Yelmo de pellejo de dragón artesanal de Gladiador malévolo"] = {
143090,
},
["Musleras de pellejo de dragón artesanales de Gladiador malévolo"] = {
143091,
},
["Togas de pellejo de dragón artesanales de Gladiador malévolo"] = {
143092,
},
["Bufas de pellejo de dragón artesanales de Gladiador malévolo"] = {
143093,
},
["Cinturón de meditación artesanal de Gladiador malévolo"] = {
143094,
},
["Guardapiés de meditación artesanales de Gladiador malévolo"] = {
143095,
143144,
},
["Ataduras de meditación artesanales de Gladiador malévolo"] = {
143096,
},
["Guantes de pellejo de kodo artesanales de Gladiador malévolo"] = {
143097,
},
["Yelmo de pellejo de kodo artesanal de Gladiador malévolo"] = {
143098,
},
["Musleras de pellejo de kodo artesanales de Gladiador malévolo"] = {
143099,
},
["Togas de pellejo de kodo artesanales de Gladiador malévolo"] = {
143100,
},
["Bufas de pellejo de kodo artesanales de Gladiador malévolo"] = {
143101,
},
["Cinturón de crueldad artesanal de Gladiador malévolo"] = {
143102,
},
["Guardapiés de prontitud artesanales de Gladiador malévolo"] = {
143103,
143143,
},
["Ataduras de destreza artesanales de Gladiador malévolo"] = {
143104,
},
["Guantes de pellejo de vermis artesanales de Gladiador malévolo"] = {
143105,
},
["Yelmo de pellejo de vermis artesanal de Gladiador malévolo"] = {
143106,
},
["Musleras de pellejo de vermis artesanales de Gladiador malévolo"] = {
143107,
},
["Togas de pellejo de vermis artesanales de Gladiador malévolo"] = {
143108,
},
["Bufas de pellejo de vermis artesanales de Gladiador malévolo"] = {
143109,
},
["Pretina de crueldad artesanal de Gladiador malévolo"] = {
143110,
},
["Botas de prontitud artesanales de Gladiador malévolo"] = {
143111,
},
["Brazaletes de precisión artesanales de Gladiador malévolo"] = {
143112,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
