local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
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
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["Enloquecido por la sangre"] = {
131150,
268604,
268605,
378063,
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
210924,
},
["Fuego cosmético"] = {
131207,
},
["Afligido"] = {
131208,
352426,
393984,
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
368528,
368763,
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
["Planear"] = {
131347,
196353,
197130,
197154,
220444,
230255,
257023,
320521,
358731,
358733,
358734,
358735,
358736,
369733,
423066,
465733,
471217,
1258009,
1266494,
1267209,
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
273221,
362025,
369650,
369651,
373500,
386398,
386400,
395667,
395668,
395669,
1260188,
1260190,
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
183701,
183703,
183704,
183879,
184006,
184279,
184280,
187086,
200949,
206363,
206558,
206564,
211917,
211919,
211921,
211933,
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
385111,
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
["Tentador"] = {
131486,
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
["Pica como una abeja"] = {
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
},
["Disipación de Té de maná"] = {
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
375618,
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
["Pesteling"] = {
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
223115,
223116,
223118,
},
["Rubí primordial"] = {
131686,
},
["Rojo"] = {
131687,
243755,
261129,
291520,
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
152688,
152690,
152696,
163143,
164698,
164699,
164700,
170039,
170041,
170042,
227438,
453744,
},
["Invocar"] = {
131709,
1315377,
133246,
133258,
238012,
238422,
238526,
240389,
241767,
246888,
246896,
247214,
248891,
421428,
424209,
428373,
431022,
432449,
443577,
448647,
448648,
448649,
449820,
461207,
461208,
461209,
464847,
465736,
465737,
465738,
465739,
470871,
470872,
1215390,
1223515,
1223516,
1223518,
1238235,
1240259,
1246491,
1247560,
1247562,
1247563,
1251555,
1280447,
1289625,
1289627,
1289628,
1289953,
1289983,
1289984,
1290263,
1290264,
1290265,
1290329,
1290331,
1295724,
1299673,
1299722,
1319473,
1319497,
1319498,
1319499,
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
["Golpe de veneno"] = {
131743,
176271,
443397,
443401,
1287102,
1287116,
1287118,
1287121,
1287122,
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
278290,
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
301093,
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
168689,
168690,
434578,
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
},
["Generic Guardian Aura"] = {
132021,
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
395751,
1219731,
1245292,
1264427,
1264431,
1265412,
},
["Ahogado"] = {
132230,
154010,
262262,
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
200644,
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
254353,
281238,
281327,
285060,
352833,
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
["Teletransporte para entrar"] = {
132629,
300738,
346256,
1230316,
1278086,
},
["Swarmling Anim Override"] = {
132631,
},
["Teletransporte para salir"] = {
132632,
},
["In the Arena (Fight)"] = {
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
275211,
284050,
284903,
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
["9.º aniversario de WoW"] = {
132700,
},
["Charco de petróleo"] = {
132701,
269401,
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
270404,
272911,
272913,
272916,
383341,
1304556,
1304557,
1323027,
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
},
["Summon Net Climber"] = {
132787,
},
["Mezcla especial"] = {
132790,
},
["Cazatesoros"] = {
132791,
188830,
188843,
188844,
364478,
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
387871,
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
294152,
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
190747,
190748,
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
},
["Invocar goblin"] = {
133000,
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
1268661,
},
["Salvar suministros de la Horda"] = {
133061,
},
["Trizar caparazón"] = {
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
252012,
253564,
271918,
272894,
278820,
285602,
287203,
287216,
287518,
289182,
294329,
296135,
305926,
307822,
316323,
329173,
330635,
332278,
334589,
343641,
346027,
346191,
360444,
364683,
365193,
370902,
372781,
372782,
377613,
383780,
383837,
383839,
383841,
383842,
383868,
384057,
397022,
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
261065,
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
232238,
275166,
463196,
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
382694,
382695,
},
["División"] = {
133302,
141034,
143020,
143022,
143024,
143453,
143454,
277476,
300824,
300827,
302252,
302253,
302254,
381430,
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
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
314823,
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
189107,
219748,
243686,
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
["El molotov de Pantoque"] = {
133505,
},
["¡Molotov!"] = {
133507,
},
["Llenar barra de energía vil"] = {
133509,
},
["Cancelar barra de energía vil"] = {
133510,
},
["Bottled Anger: Kill Credit"] = {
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
["Llenar energía vil: forzar lanzamiento"] = {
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
198242,
219535,
255506,
255513,
258735,
260901,
264233,
264239,
264240,
266178,
267244,
271815,
273713,
295575,
298112,
298117,
299400,
311252,
318351,
328067,
368035,
368037,
368039,
432656,
436408,
446769,
458898,
459554,
1215406,
1250203,
1250813,
1289205,
1293059,
1293077,
1293079,
1296738,
1299245,
1300624,
1300696,
1303022,
1303024,
1303029,
1303030,
1303033,
1303034,
1304026,
1308863,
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
250234,
250235,
250236,
250237,
250239,
250242,
250248,
250249,
252459,
272109,
272110,
272115,
274113,
279887,
279896,
280935,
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
133819,
133820,
356306,
},
["Lanzar madera"] = {
133818,
258362,
443803,
443804,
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
469449,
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
279186,
311818,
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
183065,
191761,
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
267561,
},
["Cargado y listo"] = {
134155,
134160,
134479,
289859,
461805,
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
["Confianza de los Lengua de Ceniza"] = {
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
154241,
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
269748,
377112,
377114,
377115,
377116,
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
155038,
168128,
170675,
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
356265,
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
},
["Suelo de hielo"] = {
134341,
134694,
139875,
139877,
139909,
139922,
216310,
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
208294,
208295,
442092,
442102,
442103,
442116,
442166,
462947,
462948,
462949,
463890,
463892,
463893,
463896,
1219236,
},
["Arañazo de garras"] = {
134366,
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
279930,
311130,
311131,
311132,
370225,
397216,
397726,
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
158540,
158542,
158564,
158567,
286474,
302954,
311110,
311112,
311117,
330699,
330702,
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
405654,
405655,
},
["Estela de babas"] = {
134397,
134398,
142466,
196237,
196238,
320305,
344001,
363080,
363084,
363194,
364004,
399692,
412424,
412425,
441855,
441856,
446252,
446253,
474153,
474154,
474155,
1217746,
1246981,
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
["Invocar a Genn Cringrís"] = {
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
},
["Hilo de telaraña"] = {
134531,
192703,
218072,
218203,
},
["Emoción pura"] = {
134533,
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
["Bolso de camorrista"] = {
134565,
},
["Bolso de camorrista abultado"] = {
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
["+10% de PE de mascotas de duelo"] = {
134635,
},
["Invocar anomalía Arcana"] = {
134638,
1230132,
},
["Llenar barril"] = {
134641,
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
304887,
319053,
319090,
381410,
411566,
1243306,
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
292402,
339631,
339641,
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
172982,
172983,
174930,
176296,
177182,
185509,
204235,
248375,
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
["Reglas JcJ activadas"] = {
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
},
["Far Mid Cone Slice"] = {
134754,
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
["Furia de la Luz"] = {
134768,
250281,
250282,
250283,
286447,
286740,
415731,
415732,
415735,
415736,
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
332253,
334732,
336180,
336181,
336192,
336193,
337276,
337371,
339460,
339472,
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
244882,
254317,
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
["Campo de tiempo: Lento"] = {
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
175956,
197816,
208730,
211186,
211190,
211193,
217733,
254168,
278595,
333827,
403788,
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
["Entrenamiento del IV:7"] = {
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
["Poción de poder de camorrista"] = {
134986,
},
["Poción de astucia de camorrista"] = {
134987,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Poción de ardid de camorrista"] = {
134989,
},
["Descifrando"] = {
134993,
167981,
303556,
364892,
366214,
366215,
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
385631,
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
417461,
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
424532,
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
439420,
451741,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["Buen olfato"] = {
134997,
},
["Poción de sanación de camorrista"] = {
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
["Poción de sanación de camorrista megapotente"] = {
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
199042,
199045,
213913,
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
210261,
262483,
441287,
441288,
444298,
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
["Trampa de brea"] = {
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
},
["Llenar cubo"] = {
135317,
420052,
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
209615,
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
235832,
241070,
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
["Evocation"] = {
135449,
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
260289,
268833,
279725,
307434,
308244,
308582,
308760,
309575,
316947,
317238,
327357,
327358,
327361,
345528,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
353440,
1266314,
},
["Lanzar explosivo inestable"] = {
135458,
},
["Update Phases"] = {
135460,
143944,
155164,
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
1214337,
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
["Devastación sha"] = {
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
189554,
189555,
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
197220,
258674,
313230,
313245,
313248,
313249,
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
248606,
287926,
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
["Palabra sagrada: castigo"] = {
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
151589,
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
150512,
150535,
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
},
["Intro Scene"] = {
136027,
137570,
199357,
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
["Crear zumo de sapo"] = {
136040,
},
["Disfraz Sargerei: Cancelar"] = {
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
273451,
278548,
278550,
278553,
278557,
452237,
452239,
452245,
452299,
452313,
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
},
["Vista Arcana"] = {
136089,
180443,
227080,
305022,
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
307784,
},
["Descarga de arena"] = {
136189,
136190,
138739,
138740,
141264,
258139,
261920,
418605,
418607,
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
240569,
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
1266028,
},
["¡Libertad!"] = {
136510,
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
265716,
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
324190,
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
235628,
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
},
["Garras fulminantes"] = {
136753,
259597,
265529,
278397,
465829,
},
["Robar alma"] = {
136754,
136756,
136757,
136758,
160590,
257226,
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
["¡Manada de sáuridos!"] = {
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
302668,
302676,
},
["Spear Mouth Visual"] = {
136834,
},
["Saltar al punto de salto de Gronn"] = {
136835,
},
["Malignidad"] = {
136840,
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
1216400,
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
["Invocar pararrayos"] = {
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
310842,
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
462062,
},
["Caballero de la Muerte Escarcha"] = {
137006,
462063,
1256915,
},
["Caballero de la Muerte Profano"] = {
137007,
462064,
1256918,
},
["Caballero de la Muerte Sangre"] = {
137008,
462061,
1256916,
},
["Druida"] = {
137009,
226997,
302329,
462069,
},
["Druida Guardián"] = {
137010,
462071,
1256993,
},
["Druida Feral"] = {
137011,
462070,
1256992,
},
["Druida Restauración"] = {
137012,
462073,
1256995,
},
["Druida Equilibrio"] = {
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
["Cazador Bestias"] = {
137015,
462079,
1256939,
},
["Cazador Puntería"] = {
137016,
462081,
1256940,
},
["Cazador Supervivencia"] = {
137017,
462082,
1256941,
},
["Mago"] = {
137018,
226995,
462084,
},
["Mago Fuego"] = {
137019,
169830,
462085,
1256911,
},
["Mago Escarcha"] = {
137020,
169831,
462086,
1256913,
1285457,
},
["Mago Arcano"] = {
137021,
169832,
462083,
1256909,
},
["Monje Maestro cervecero"] = {
137023,
462087,
1256978,
1258153,
},
["Monje Tejedor de niebla"] = {
137024,
428200,
462090,
1258138,
},
["Monje Viajero del viento"] = {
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
["Paladín Reprensión"] = {
137027,
412314,
462096,
1258011,
},
["Paladín Protección"] = {
137028,
462095,
1256936,
1305063,
},
["Paladín Sagrado"] = {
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
["Sacerdote Sagrado"] = {
137031,
462099,
1238052,
},
["Sacerdote Disciplina"] = {
137032,
462098,
1256903,
},
["Sacerdote Sombra"] = {
137033,
462101,
1256905,
},
["Pícaro Sutileza"] = {
137035,
316590,
462105,
1256946,
},
["Pícaro Forajido"] = {
137036,
462104,
1256947,
},
["Pícaro Asesinato"] = {
137037,
462102,
1256950,
},
["Chamán"] = {
137038,
226987,
462106,
},
["Chamán Restauración"] = {
137039,
462110,
1256945,
},
["Chamán Elemental"] = {
137040,
462107,
1231772,
},
["Chamán Mejora"] = {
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
["Brujo Aflicción"] = {
137043,
462111,
1256906,
},
["Brujo Demonología"] = {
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
["Brujo Destrucción"] = {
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
["Guerrero Protección"] = {
137048,
462119,
1256935,
1258163,
},
["Guerrero Armas"] = {
137049,
299985,
462115,
1256919,
},
["Guerrero Furia"] = {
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
245409,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["Cántaro de almas"] = {
137065,
},
["Lanza arrojada"] = {
137066,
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
166436,
166440,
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
295563,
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
152491,
152503,
152505,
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
452204,
452206,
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
274318,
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
365445,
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
469072,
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
433133,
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
268020,
268021,
396553,
396556,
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
["Punto de interés 1 de la invasión de la Legión"] = {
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
206190,
243086,
253607,
285763,
374590,
374872,
407415,
1230535,
1248851,
1249674,
1255147,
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
277473,
277474,
460582,
471693,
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
145031,
178452,
178453,
196860,
229852,
229853,
229855,
229856,
229860,
229861,
229862,
231627,
236177,
236178,
236179,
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
1264036,
},
["Lanza incrustada"] = {
137658,
},
["Astillas"] = {
137665,
137667,
150184,
150185,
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
["Green Shadowy"] = {
138071,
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
165885,
165887,
165888,
167134,
198751,
213132,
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
453167,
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
260068,
263540,
263544,
263563,
263600,
263603,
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
237353,
330755,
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
454842,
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
},
["Rostro horripilante"] = {
138040,
140480,
216881,
216882,
216884,
228555,
264407,
264896,
408817,
410294,
1255584,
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
321072,
321087,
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
258665,
342106,
342107,
342113,
342116,
350689,
352672,
356277,
357689,
440479,
1268821,
1269199,
1286973,
1291907,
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
},
["Invocar saurok"] = {
138101,
138115,
},
["Invocar gólem"] = {
138103,
288175,
439584,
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
434697,
434702,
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
303838,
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
306207,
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
["Invocar esencia de Vita"] = {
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
323973,
323978,
323980,
328806,
328813,
328825,
328979,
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
311179,
358188,
},
["Imbuido de vita"] = {
138332,
},
["Golpe asesino"] = {
138333,
178610,
178611,
},
["Uno"] = {
142373,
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
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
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
["Con carcaj"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["Aliento floreciente"] = {
138443,
146446,
},
["Lluvia de mamporros"] = {
138444,
138445,
},
["Vainete carnicero"] = {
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
210347,
325694,
325702,
325719,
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
},
["Ascuas ardientes"] = {
138557,
142298,
142692,
250128,
250691,
387028,
387036,
397376,
1243630,
1243631,
1243632,
1243633,
1243634,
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
237605,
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
254316,
298558,
312508,
334675,
343564,
345178,
},
["Incordio"] = {
138629,
240584,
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
176259,
177158,
178679,
178682,
270459,
414933,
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
},
["Invocar constelación"] = {
138723,
},
["Sangre de vida"] = {
138724,
274418,
274419,
274420,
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
339315,
339317,
339318,
339319,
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
["Invocar a un señor de la fatalidad"] = {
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
255002,
255005,
260611,
260612,
},
["Potenciar gólem"] = {
138780,
286256,
},
["Relámpago de Wushoolay"] = {
138786,
},
["Invocar a Señor del Foso"] = {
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
237352,
},
["Succión demoníaca"] = {
138829,
},
["Resguardo del cielo del Kirin Tor"] = {
138830,
237350,
},
["Machaque de relámpagos"] = {
138831,
138832,
204991,
},
["Niebla espesa"] = {
138833,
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
331412,
357124,
388743,
394463,
440266,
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
333856,
333857,
333878,
333879,
336350,
1265924,
},
["Misión de gesta: La Caída de Shan Bu"] = {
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
245386,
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
279804,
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
360525,
360589,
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
391151,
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
241457,
474053,
},
["Suave pero firme"] = {
139168,
289547,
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
283889,
283891,
283892,
372314,
372315,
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
289552,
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
195601,
274396,
},
["Juicio de los loa"] = {
139223,
271689,
287882,
},
["Dropped"] = {
139224,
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
429538,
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
["Objetivo de Fragor de las Sombras"] = {
139360,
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
260791,
287444,
287446,
287455,
287457,
452075,
453474,
453475,
455508,
455509,
455518,
455519,
1304384,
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
274802,
274804,
304584,
1299025,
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
["Tirón de cadena"] = {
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
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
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
["Misión de gesta: ¡Hacia los Cielos!"] = {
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
1271769,
},
["Estandarte del Imperio mántide"] = {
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
250450,
250452,
298301,
},
["Baldosa de nubes"] = {
139800,
250459,
250460,
330751,
464063,
},
["Baldosa de relámpagos"] = {
139801,
250456,
250457,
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
252909,
353040,
353491,
359932,
1286258,
1286263,
1286264,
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
["Corona de creación celestial"] = {
140073,
},
["Abandonando límites de misión"] = {
140078,
},
["Acelerón rabioso"] = {
140079,
},
["Proyectiles ígneos"] = {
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
203593,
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
218519,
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
183960,
325605,
325632,
1242860,
1242868,
1242869,
1242887,
1242976,
1256331,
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
228600,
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
248139,
},
["Amenaza de muerte a los no tanques"] = {
140440,
},
["Víctima de una emboscada"] = {
140447,
},
["Agitación"] = {
140448,
218943,
219109,
219111,
240854,
240862,
257608,
257612,
257615,
257617,
258203,
259717,
259718,
259720,
268070,
270438,
272511,
272756,
273615,
274213,
275168,
280568,
281735,
281736,
281738,
281739,
281744,
289539,
297284,
317511,
319273,
375943,
376343,
376484,
376487,
390938,
396286,
396288,
408092,
410295,
410296,
410297,
410298,
431620,
1219253,
1219254,
1219255,
1219257,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["Flema vil"] = {
140454,
140456,
140460,
140476,
178495,
178496,
220979,
220983,
220984,
221122,
242669,
242674,
250947,
260143,
319898,
328534,
328537,
423471,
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
287027,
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
223133,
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
["Dos"] = {
142374,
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
},
["¡Sobrecargado!"] = {
141059,
201434,
201436,
210538,
213896,
215428,
293935,
387977,
},
["¡Piedra, papel, tijera!"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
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
["Experimental: Ojos de lobo resplandecientes"] = {
141080,
},
["Acorazado"] = {
141084,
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
246122,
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
["Vientos fuertes"] = {
141225,
166603,
200931,
200947,
262647,
262652,
327384,
455631,
471545,
473837,
473922,
473934,
473935,
1217180,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Invocar al pequeño Bling"] = {
141228,
},
["Desarreglo"] = {
141229,
268734,
268735,
268736,
273078,
277206,
277215,
},
["Preparándose para descargar..."] = {
141230,
},
["Empellón ascendente"] = {
141235,
315597,
},
["Invocar vientos fuertes"] = {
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
["Invocar vehículo para llegar a exiliados"] = {
141287,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["Vagar"] = {
141292,
412464,
433030,
1315471,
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
165258,
176779,
178459,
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
283670,
289340,
289341,
289342,
289343,
289345,
289346,
291067,
291237,
308543,
311007,
316684,
318810,
325363,
326252,
328645,
330502,
333035,
333196,
333309,
334087,
334571,
343493,
347672,
350410,
352824,
353709,
353843,
358532,
359651,
359732,
361291,
361718,
362530,
362977,
363699,
364774,
364959,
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
["Rastrear un reguero de sangre"] = {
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
1240199,
1263816,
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
},
["Libros rasgados"] = {
141412,
},
["Llamada de refuerzo"] = {
141414,
},
["Trizar hechizo"] = {
141421,
},
["Sabiduría de Hekima"] = {
141423,
},
["Chorro de Veneno"] = {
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
["Ondín corrupto"] = {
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
246735,
298624,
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
291859,
291929,
291971,
291978,
292080,
292081,
305476,
453592,
474095,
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
272748,
272749,
272753,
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
["Tarea de lanzamiento: Carcasas de escórpido"] = {
141729,
},
["Tarea de lanzamiento: Pelambre de uñagrieta lanudo"] = {
141730,
},
["Tarea de lanzamiento: Insignias de Señor del Trueno"] = {
141731,
},
["Tarea de lanzamiento: Bulbos de pera gélida calientes"] = {
141732,
},
["Tarea de lanzamiento: Matar a Gron"] = {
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
466496,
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
246585,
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
385282,
465173,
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
150642,
151794,
152603,
155408,
155441,
155442,
155444,
156604,
162977,
164331,
164380,
166668,
166670,
170511,
171406,
175594,
188045,
192433,
196223,
215663,
215706,
215707,
223134,
230966,
231910,
232399,
232573,
232637,
240191,
240262,
241094,
246460,
246462,
253012,
254388,
255790,
260032,
260048,
263439,
273297,
274265,
282051,
283960,
284062,
288951,
303867,
305528,
306785,
308614,
309356,
309359,
309363,
314798,
315818,
319047,
319403,
324972,
324973,
324974,
324975,
324976,
324977,
324978,
326783,
331295,
331303,
331310,
334383,
345459,
352590,
352885,
353452,
359643,
372459,
372713,
374971,
377805,
386216,
386437,
389896,
400441,
400829,
417857,
421580,
425458,
427637,
427639,
427648,
430019,
435609,
435620,
443528,
453487,
463914,
466676,
472326,
473532,
474115,
1226048,
1233307,
1233354,
1233382,
1262897,
1295740,
1295742,
1301417,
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
233515,
233516,
233519,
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
149660,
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
},
["Teletransportarse fuera"] = {
142193,
245039,
247349,
248640,
257338,
300621,
389272,
1232027,
1248115,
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
["Campeón camorrista"] = {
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
["Ilusión de sanación"] = {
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
403669,
407893,
414651,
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
155705,
155711,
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
1213153,
1213154,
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
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["¡Expuesto!"] = {
142489,
271250,
271316,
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
["Caravana ambulante del guardián del hogar"] = {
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
255624,
279915,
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
["Bestia mushan fornida de camorrista"] = {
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
268301,
1307117,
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
251240,
251242,
251243,
251244,
444477,
444478,
444484,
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
["Superpicotazo"] = {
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
272539,
277105,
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
["Gesta: Corazón Oscuro de Pandaria (heroica)"] = {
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
["Marco de unidad de la Hermandad de camorristas"] = {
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
169581,
},
["Selector visual de anciano floreciente"] = {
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
["Destrero de ira vinculahierro"] = {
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
274165,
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
["Pretina de trillium del Vengador"] = {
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
468549,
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
["Guantes de piel de hierro artesanales de Gladiador malévolo"] = {
143113,
},
["Yelmo de piel de hierro artesanal de Gladiador malévolo"] = {
143114,
},
["Musleras de piel de hierro artesanales de Gladiador malévolo"] = {
143115,
},
["Bufas de piel de hierro artesanales de Gladiador malévolo"] = {
143116,
},
["Guerrera de piel de hierro artesanal de Gladiador malévolo"] = {
143117,
},
["Guantes de piel de cobre artesanales de Gladiador malévolo"] = {
143118,
},
["Yelmo de piel de cobre artesanal de Gladiador malévolo"] = {
143119,
},
["Musleras de piel de cobre artesanales de Gladiador malévolo"] = {
143120,
},
["Bufas de piel de cobre artesanales de Gladiador malévolo"] = {
143121,
},
["Guerrera de piel de cobre artesanal de Gladiador malévolo"] = {
143122,
},
["Pretina de precisión artesanal de Gladiador malévolo"] = {
143123,
},
["Botas de crueldad artesanales de Gladiador malévolo"] = {
143124,
},
["Brazaletes de prontitud artesanales de Gladiador malévolo"] = {
143125,
},
["Guerrera de cuero artesanal de Gladiador malévolo"] = {
143126,
},
["Guantes de cuero artesanales de Gladiador malévolo"] = {
143127,
},
["Yelmo de cuero artesanal de Gladiador malévolo"] = {
143128,
},
["Musleras de cuero artesanales de Gladiador malévolo"] = {
143129,
},
["Bufas de cuero artesanales de Gladiador malévolo"] = {
143130,
},
["Ligas de crueldad artesanales de Gladiador malévolo"] = {
143131,
},
["Ligas de precisión artesanales de Gladiador malévolo"] = {
143132,
},
["Escarpes de crueldad artesanales de Gladiador malévolo"] = {
143133,
},
["Escarpes de prontitud artesanales de Gladiador malévolo"] = {
143134,
},
["Guardamuñecas de prontitud artesanales de Gladiador malévolo"] = {
143135,
},
["Guardamuñecas de precisión artesanales de Gladiador malévolo"] = {
143136,
},
["Armadura de anillas artesanal de Gladiador malévolo"] = {
143137,
},
["Guanteletes de anillas artesanales de Gladiador malévolo"] = {
143138,
},
["Yelmo de anillas artesanal de Gladiador malévolo"] = {
143139,
},
["Leotardos de anillas artesanales de Gladiador malévolo"] = {
143140,
},
["Bufas de anillas artesanales de Gladiador malévolo"] = {
143141,
},
["Guardarrenes de meditación artesanales de Gladiador malévolo"] = {
143142,
},
["Bandas de destreza artesanales de Gladiador malévolo"] = {
143145,
},
["Bandas de meditación artesanales de Gladiador malévolo"] = {
143146,
},
["Armadura de cota guarnecida artesanal de Gladiador malévolo"] = {
143147,
},
["Guanteletes de cota guarnecida artesanales de Gladiador malévolo"] = {
143148,
},
["Yelmo de cota guarnecida artesanal de Gladiador malévolo"] = {
143149,
},
["Leotardos de cota guarnecida artesanales de Gladiador malévolo"] = {
143150,
},
["Bufas de cota guarnecida artesanales de Gladiador malévolo"] = {
143151,
},
["Armadura eslabonada artesanal de Gladiador malévolo"] = {
143152,
},
["Guanteletes eslabonados artesanales de Gladiador malévolo"] = {
143153,
},
["Yelmo eslabonado artesanal de Gladiador malévolo"] = {
143154,
},
["Leotardos eslabonados artesanales de Gladiador malévolo"] = {
143155,
},
["Bufas eslabonadas artesanales de Gladiador malévolo"] = {
143156,
},
["Guardarrenes de crueldad artesanales de Gladiador malévolo"] = {
143157,
},
["Armadura de malla artesanal de Gladiador malévolo"] = {
143158,
},
["Guanteletes de malla artesanales de Gladiador malévolo"] = {
143159,
},
["Yelmo de malla artesanal de Gladiador malévolo"] = {
143160,
},
["Leotardos de malla artesanales de Gladiador malévolo"] = {
143161,
},
["Bufas de malla artesanales de Gladiador malévolo"] = {
143162,
},
["Pechera de placas de tinieblas artesanal de Gladiador malévolo"] = {
143163,
},
["Guanteletes de placas de tinieblas artesanales de Gladiador malévolo"] = {
143164,
},
["Yelmo de placas de tinieblas artesanal de Gladiador malévolo"] = {
143165,
},
["Musleras de placas de tinieblas artesanales de Gladiador malévolo"] = {
143166,
},
["Sobrehombros de placas de tinieblas artesanales de Gladiador malévolo"] = {
143167,
},
["Pechera escamada artesanal de Gladiador malévolo"] = {
143168,
},
["Guanteletes escamados artesanales de Gladiador malévolo"] = {
143169,
},
["Yelmo escamado artesanal de Gladiador malévolo"] = {
143170,
},
["Musleras escamadas artesanales de Gladiador malévolo"] = {
143171,
},
["Sobrehombros escamados artesanales de Gladiador malévolo"] = {
143172,
},
["Cinto de crueldad artesanal de Gladiador malévolo"] = {
143173,
},
["Cinto de meditación artesanal de Gladiador malévolo"] = {
143174,
},
["Grebas de prontitud artesanales de Gladiador malévolo"] = {
143175,
},
["Grebas de meditación artesanales de Gladiador malévolo"] = {
143176,
},
["Brazales de destreza artesanales de Gladiador malévolo"] = {
143177,
},
["Brazales de meditación artesanales de Gladiador malévolo"] = {
143178,
},
["Coselete ornamentado artesanal de Gladiador malévolo"] = {
143179,
},
["Guantes ornamentados artesanales de Gladiador malévolo"] = {
143180,
},
["Cimera ornamentada artesanal de Gladiador malévolo"] = {
143181,
},
["Quijotes ornamentados artesanales de Gladiador malévolo"] = {
143182,
},
["Bufas ornamentadas artesanales de Gladiador malévolo"] = {
143183,
},
["Faja de precisión artesanal de Gladiador malévolo"] = {
143184,
},
["Faja de destreza artesanal de Gladiador malévolo"] = {
143185,
},
["Botas de guerra de crueldad artesanales de Gladiador malévolo"] = {
143186,
},
["Botas de guerra de prontitud artesanales de Gladiador malévolo"] = {
143187,
},
["Avambrazos de competencia artesanales de Gladiador malévolo"] = {
143188,
},
["Avambrazos de prontitud artesanales de Gladiador malévolo"] = {
143189,
},
["Pechera de placas artesanal de Gladiador malévolo"] = {
143190,
},
["Guanteletes de placas artesanales de Gladiador malévolo"] = {
143191,
},
["Yelmo de placas artesanal de Gladiador malévolo"] = {
143192,
},
["Musleras de placas artesanales de Gladiador malévolo"] = {
143193,
},
["Sobrehombros de placas artesanales de Gladiador malévolo"] = {
143194,
},
["Barrera artesanal de Gladiador malévolo"] = {
143195,
},
["Reducto artesanal de Gladiador malévolo"] = {
143196,
},
["Escudo muro artesanal de Gladiador malévolo"] = {
143197,
},
["Expulsar miasma"] = {
143199,
},
["Invocar Resurrección"] = {
143211,
143212,
},
["Disparo preciso"] = {
143216,
143217,
166420,
257440,
257450,
464655,
1217719,
},
["Espíritu elevado"] = {
143221,
},
["Invocar a Gorjeo"] = {
143223,
},
["Terrie's Awesome 8 Yard Debug Spell"] = {
143244,
},
["Alas de mántide moradas"] = {
143246,
},
["Alas de mántide amarillas"] = {
143247,
},
["Invocar guardián lobo alfa"] = {
143248,
143249,
143250,
},
["Lingote de trillium equilibrado"] = {
143255,
},
["Riendas de hierro"] = {
143256,
},
["Transformación de montura del caballo de guerra de hierro"] = {
143257,
},
["Battle Ring Trainee Defeated Credit"] = {
143259,
},
["Mina de la Gran Flor"] = {
143260,
},
["Asalto incansable"] = {
143261,
195336,
195338,
},
["Invocar torreta láser desactivada"] = {
143263,
},
["Cargar sierra"] = {
143264,
171968,
},
["Lanzar sierra"] = {
143265,
143266,
143291,
143329,
144028,
164071,
164583,
171970,
},
["Cracked Earth Visual"] = {
143271,
},
["Boss Visual - Size"] = {
143272,
},
["Cortador de enemigos"] = {
143273,
},
["Cortado"] = {
143275,
},
["Alteración genética"] = {
143278,
143279,
320248,
},
["Sha acuoso"] = {
143281,
143286,
},
["Salpicadura de sha"] = {
143297,
143298,
},
["Ping Wrathion CLOAK ACCEPT"] = {
143299,
},
["Ping Wrathions SCRIPT EFFECT"] = {
143302,
},
["Invisible Stalker Transform"] = {
143315,
},
["Achievement - Fight Anger with Anger"] = {
143316,
},
["Comunión con los espíritus"] = {
143324,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Water Strider Water Walking"] = {
143333,
},
["Direhorn Passive"] = {
143334,
},
["Direhorn Passive Effect"] = {
143335,
},
["Inyección"] = {
143339,
143340,
143383,
},
["Power Regen"] = {
143345,
143409,
},
["Modificaciones genéticas"] = {
143355,
},
["Pulso magnético"] = {
143357,
143359,
143360,
143945,
143947,
147379,
147380,
147458,
147459,
285871,
285873,
285882,
},
["Ping Kadrak"] = {
143361,
},
["Player Summon Manticore"] = {
143363,
},
["Invocar mantícora"] = {
143364,
},
["Loto Dorado"] = {
143366,
143705,
},
["Muerte fingida"] = {
143370,
},
["Acoplamiento de genes"] = {
143372,
143373,
},
["Agarre prieto"] = {
143375,
206970,
374776,
},
["Destello agorero"] = {
143382,
},
["Armadura reactiva"] = {
143387,
},
["Y'Shaarj Heart Damage Area Trigger"] = {
143388,
},
["Defensive Matrix (Cosmetic Visual)"] = {
143389,
},
["Event Cleanup on Quest Abandon"] = {
143393,
},
["Item - Warlock PvP Set 4P Bonus"] = {
143395,
},
["Wrathion Ping for Ra-Den"] = {
143397,
},
["Abandon Plunder Quest"] = {
143398,
},
["Plunder Quest Tracker"] = {
143399,
},
["Choque mortal"] = {
143401,
},
["Accelerated Archaeology Credit"] = {
143408,
},
["Clavar estandarte Lobo Gélido"] = {
143414,
151088,
152318,
},
["Dummy Spacer Aura - 0.5 Second, Always Allow"] = {
143416,
},
["Estandarte Lobo Gélido fantasmal"] = {
143419,
},
["Tormenta de hierro"] = {
143420,
143421,
145565,
145566,
182712,
182722,
},
["Abrasamiento de sha"] = {
143423,
143424,
},
["Asador"] = {
143429,
},
["Traslación inestable"] = {
143433,
143471,
243245,
385081,
385082,
395730,
},
["Palabra de las Sombras: terror"] = {
143434,
143438,
143443,
143446,
143879,
},
["Explosión corrosiva"] = {
143436,
143437,
143447,
},
["Laser"] = {
143444,
},
["Prepararse para montar"] = {
143449,
},
["Heridas ensangrentadas"] = {
143451,
},
["Ensangrentado"] = {
143452,
148354,
150103,
167741,
167746,
320167,
335740,
},
["Blind Strike Precast"] = {
143455,
},
["Energizar (-1)"] = {
143457,
},
["Baba de sha"] = {
143458,
},
["Charca de sha"] = {
143460,
143461,
143462,
},
["Sanación en cadena potenciada"] = {
143473,
145555,
},
["Propósito del dechado"] = {
143482,
143483,
},
["Abrir palanca de tubería"] = {
143485,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Aplastamiento magnético"] = {
143487,
144466,
147369,
147370,
},
["Activated Spawn Handler"] = {
143488,
},
["Activated Fire Handler"] = {
143489,
},
["Activated Leave Handler"] = {
143490,
},
["Arremetida hendiente"] = {
143494,
259406,
261646,
274633,
390256,
},
["Espíritu pandaren"] = {
143495,
145574,
146041,
146045,
146052,
146056,
146076,
146077,
146089,
146094,
146095,
146096,
146097,
146100,
146101,
146102,
146103,
146105,
146138,
146139,
146140,
146143,
146144,
146145,
146146,
146147,
146148,
},
["Vínculo del Loto Dorado"] = {
143497,
},
["Sha en erupción"] = {
143498,
},
["Ola de choque heroica"] = {
143500,
143713,
143715,
143716,
},
["Estandarte Kor'kron"] = {
143501,
143535,
143536,
143591,
},
["Canto de guerra"] = {
143503,
369776,
369780,
},
["Disparo a bocajarro"] = {
143505,
},
["Ga'nar Intro"] = {
143518,
},
["Ga'nar Intro - Teleport"] = {
143519,
},
["Residuo purificado"] = {
143524,
},
["Invocar torreta de cohete desactivada"] = {
143526,
},
["Invocar vehículo de torreta desactivada"] = {
143528,
},
["Set Health (10%)"] = {
143530,
},
["Siege Engineer Controller Periodic"] = {
143531,
},
["Martillo de cólera ígnea"] = {
143534,
},
["Coagulando"] = {
143538,
143540,
1304656,
},
["Huesos de uñagrieta antiguos - Inspeccionar"] = {
143541,
},
["Listo para luchar"] = {
143542,
287000,
},
["Saltar al centro"] = {
143545,
143969,
203437,
252559,
264710,
},
["Meditación oscura"] = {
143546,
143559,
143649,
143728,
143730,
143745,
143843,
174951,
},
["Cosmetic for Fight Starter"] = {
143548,
},
["Cyclone Stalker Area Trigger"] = {
143549,
151166,
},
["Invocar iniciador de pelea"] = {
143552,
},
["Deactivated Turret Death Report"] = {
143558,
},
["Summon Activated Turret Vehicle"] = {
143560,
},
["Summon Activated Rocket Turret"] = {
143561,
146380,
},
["Arenas deshidratantes"] = {
143562,
143567,
143736,
},
["Campo meditativo"] = {
143564,
},
["Summon Activated Turret Placeholder"] = {
143565,
},
["Deshidratación"] = {
143566,
211156,
267626,
},
["Haz de arena"] = {
143569,
},
["Corrupción henchida"] = {
143574,
143578,
143581,
},
["Launch Vignette: Scorpar Ritual"] = {
143577,
},
["Coger estandarte Lobo Gélido"] = {
143584,
},
["Test Banner"] = {
143585,
205651,
},
["Reverse Death"] = {
143588,
157099,
236532,
},
["Energizar a Nazgrim"] = {
143590,
143876,
143877,
},
["Generar ira"] = {
143597,
144278,
},
["Cuchilla venenosa"] = {
143598,
},
["Púa de meditación"] = {
143599,
143600,
143602,
},
["Espada roja"] = {
143605,
},
["Espada morada"] = {
143606,
},
["Espada azul"] = {
143607,
},
["Espada verde"] = {
143608,
},
["Espada amarilla"] = {
143609,
},
["Tambor rojo"] = {
143610,
},
["Tambor morado"] = {
143611,
},
["Tambor azul"] = {
143612,
},
["Tambor verde"] = {
143613,
},
["Tambor amarillo"] = {
143614,
},
["Bomba roja"] = {
143615,
},
["Bomba morada"] = {
143616,
},
["Bomba azul"] = {
143617,
},
["Bomba verde"] = {
143618,
},
["Bomba amarilla"] = {
143619,
},
["Mántide rojo"] = {
143620,
},
["Mántide morado"] = {
143621,
},
["Mántide azul"] = {
143622,
},
["Mántide verde"] = {
143623,
},
["Mántide amarilla"] = {
143624,
},
["Paño celestial y sus usos"] = {
143626,
},
["Bastón rojo"] = {
143627,
},
["Bastón morado"] = {
143628,
},
["Bastón azul"] = {
143629,
},
["Bastón verde"] = {
143630,
},
["Bastón amarillo"] = {
143631,
},
["Invocar a Zeradar"] = {
143637,
},
["Partehuesos"] = {
143638,
145568,
},
["Misil de ondas de choque"] = {
143639,
143640,
143641,
143642,
144658,
144660,
144661,
144662,
144663,
144664,
146149,
146152,
146153,
146154,
},
["Feed Frostwolf Mount Visual"] = {
143643,
},
["Pellejo magnífico endurecido y sus usos"] = {
143644,
},
["Lingote de trillium equilibrado y sus usos"] = {
143646,
},
["Kill Credit: Vragor"] = {
143648,
},
["¡En aprietos!"] = {
143650,
},
["Activated Turret Vehicle Fire Notification"] = {
143651,
},
["Lanzar antorcha de llama salvaje"] = {
143654,
},
["Deathtoll Quest Credit"] = {
143656,
},
["Invocar a Durotan"] = {
143663,
149297,
149298,
149320,
149764,
149773,
150150,
151687,
154239,
154240,
154346,
154347,
154500,
154502,
154518,
172923,
},
["Summon Event Bunny"] = {
143665,
155957,
},
["Disminuir"] = {
143666,
215891,
233830,
233831,
233832,
239928,
264899,
402972,
1270852,
},
["Exposición de Vragor"] = {
143669,
},
["Skel'tik the Baleful Quest Credit"] = {
143670,
},
["Kul Bloodseeker Quest Credit"] = {
143676,
},
["Coger la lanza de Ga'nar"] = {
143677,
},
["Sangre del gusano"] = {
143678,
},
["Boticario: Limpiar"] = {
143686,
},
["Terrie's Awesome 5 Yard Debug Spell"] = {
143690,
},
["Terrie's Awesome 40 Yard/60 Degree Cone Debug Spell"] = {
143692,
},
["Crear bomba de ámbar"] = {
143696,
144245,
},
["Summon Dash Target"] = {
143697,
},
["Robopillo"] = {
143703,
143714,
},
["Almacenar energía cinética"] = {
143709,
154546,
154550,
},
["Pick Charge Target"] = {
143710,
},
["Summon Activated Laser Turret"] = {
143711,
},
["Builder Confirmation"] = {
143718,
},
["Summon Rifleman"] = {
143721,
},
["Sagacillo"] = {
143732,
},
["Lanzar ámbar"] = {
143733,
143759,
143761,
143966,
},
["Ámbar cáustico"] = {
143735,
143740,
312211,
312213,
312222,
},
["Transferencia por tubería"] = {
143738,
143758,
143797,
143798,
143799,
144476,
145223,
145224,
145237,
145238,
148926,
},
["Desesperación manifiesta"] = {
143746,
144504,
},
["Malkorok Deal 1 Damage"] = {
143747,
},
["Invocar a Kor'scrage"] = {
143748,
},
["Agresividad"] = {
143754,
143771,
197954,
361017,
},
["Summon Kor'scrage Stalker"] = {
143756,
},
["Ataques agresivos"] = {
143762,
},
["Proyección sónica"] = {
143765,
143768,
143778,
},
["Ritual de ciclón"] = {
143769,
},
["Summon Boulders"] = {
143772,
},
["Ajuste de agresividad"] = {
143774,
},
["Clear Frozen Solid"] = {
143779,
},
["Examinar amigos"] = {
143787,
},
["Cañón arrastrado"] = {
143790,
},
["Sangre corrosiva"] = {
143791,
143795,
144072,
145855,
454813,
454816,
464446,
},
["Sangre helada"] = {
143800,
143801,
},
["Marca de angustia"] = {
143808,
143812,
143822,
143840,
143842,
144365,
},
["Fortification Achievement"] = {
143809,
},
["Cho'gall Spawn Visual"] = {
143810,
},
["reuse"] = {
143811,
451225,
},
["Pira funeraria"] = {
143818,
447565,
447566,
447567,
447571,
},
["Corrupción retorcida"] = {
143826,
},
["Objetivo fijado"] = {
143828,
303152,
303780,
308493,
},
["Efecto de láser en el suelo periódico"] = {
143829,
145734,
145741,
},
["Efecto de láser en el suelo"] = {
143830,
145736,
145742,
},
["Invocar explorador Lobo Gélido"] = {
143832,
},
["Torreta láser fijando objetivo"] = {
143833,
143838,
145639,
145906,
},
["Rifleman Gossip"] = {
143839,
},
["Laser Turret Bunny Scriptcast Fixate"] = {
143844,
},
["Cosecha de almas"] = {
143845,
153977,
180353,
181880,
184088,
196098,
213724,
217167,
217227,
217230,
217237,
217240,
217254,
217283,
223079,
227169,
229905,
229906,
234225,
243883,
260512,
261580,
327056,
344870,
344876,
344878,
1307189,
1307190,
1307193,
1307195,
},
["Esencia de Y'Shaarj"] = {
143846,
143848,
143850,
143857,
143902,
143908,
143913,
},
["Tamaño de la torre"] = {
143849,
},
["Invocar a Vragor"] = {
143859,
143890,
},
["Launch Task: Kill Thunderlords"] = {
143861,
},
["Launch Task: Stomp Scorpions"] = {
143862,
},
["Launch Task: Warm Frostpear Bulbs (Delay Cover)"] = {
143863,
},
["Laser Visual Forcecast"] = {
143866,
},
["Láser de desintegración"] = {
143867,
146680,
},
["Wave Buff"] = {
143868,
},
["Devastador"] = {
143872,
143873,
143874,
153709,
156287,
177466,
227876,
228920,
334769,
334934,
},
["Confirmation Prompt Trigger"] = {
143878,
},
["Invocar a Vistafilada"] = {
143883,
},
["Summon Unit Trigger"] = {
143885,
},
["Launch Task: Two Task Test"] = {
143886,
},
["Savia de pera escarchada"] = {
143889,
},
["Magic Gossip"] = {
143894,
},
["Splash Gossip"] = {
143895,
},
["Snare Gossip"] = {
143896,
},
["Summon Catapult"] = {
143897,
},
["Summon Magic"] = {
143898,
},
["Summon Snare"] = {
143899,
},
["Brecha"] = {
143901,
203952,
203954,
274570,
274571,
390362,
},
["Drop Bundle"] = {
143903,
},
["Bilis de gusano"] = {
143905,
143907,
143918,
143920,
143921,
197168,
216082,
221368,
221372,
221376,
221378,
449765,
449767,
449769,
449770,
},
["Golpe oportuno"] = {
143912,
},
["Scorpar Young Aura"] = {
143915,
},
["Erradicar"] = {
143916,
184590,
184592,
246593,
356302,
411755,
1225826,
1225827,
1226033,
1239524,
1245707,
1245711,
1245722,
1245723,
1245724,
1245726,
1245743,
1279200,
},
["Parasitar"] = {
143924,
194887,
194888,
198207,
202230,
202231,
215638,
215639,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Dureza"] = {
143928,
188632,
194286,
201259,
},
["Llamar ciclón"] = {
143930,
},
["Tracking a Blood Trail - Error Test"] = {
143932,
},
["Across the Dunes: Intro - Summon Vragor"] = {
143933,
},
["Across the Dunes: Intro - Summon Ga'nar"] = {
143934,
},
["General Trigger 1 (Target Self and Summons)"] = {
143935,
177405,
},
["Invocar torreta magnética desactivada"] = {
143936,
},
["Summon Activated Magnet Turret"] = {
143938,
},
["Rastreo de emboscada"] = {
143943,
},
["Desgracia, pena y tristeza"] = {
143946,
143948,
143949,
143955,
},
["Prueba de ala delta"] = {
143951,
160277,
},
["Descarga de corrupción"] = {
143958,
144018,
144020,
184065,
184072,
189598,
189599,
219807,
},
["Pústulas de Escarcha"] = {
143968,
},
["Pústulas de fuego"] = {
143970,
},
["Pústulas ácidas"] = {
143971,
},
["Caída de ceniza"] = {
143973,
143987,
163292,
163293,
163295,
385928,
},
["Kill Credit: Funeral Pyre"] = {
143976,
},
["Asalto sañoso"] = {
143977,
143979,
143980,
143981,
143982,
143984,
143985,
200348,
},
["Saurok salvaje"] = {
143978,
},
["Falling Ash Cosmetic"] = {
143986,
},
["Perder objeto"] = {
143988,
143989,
},
["Géiser hediondo"] = {
143990,
143992,
143993,
},
["Flamethrower TEST"] = {
143994,
144021,
144023,
144025,
},
["Crawler Mine Controller Periodic"] = {
143995,
},
["Suicide Self"] = {
143996,
143997,
143998,
},
["Reto de duelo de mascotas"] = {
143999,
},
["Across the Dunes: Summon Exile Outrider A"] = {
144000,
},
["Across the Dunes: Summon Exile Outrider B"] = {
144001,
},
["Across the Dunes: Summon Exile Outrider C"] = {
144002,
},
["Across the Dunes: Summon Exile Outrider D"] = {
144003,
},
["Across the Dunes: Summon Exile Outrider E"] = {
144004,
},
["Tormenta tóxica"] = {
144005,
144006,
144017,
144019,
},
["Quemadura residual"] = {
144007,
},
["Crawler Mine Jump"] = {
144008,
149161,
149837,
},
["Crawler Mine Fixate Targetting"] = {
144009,
149148,
},
["Crawler Mine Fixate"] = {
144010,
149147,
},
["Summon Activated Crawler Mine Controller"] = {
144011,
},
["Invocar vehículo de mina reptadora desmontado"] = {
144012,
},
["Agua de pureza"] = {
144013,
},
["Fuego de los espíritus"] = {
144014,
},
["Scenario: _Crafty"] = {
144015,
},
["Conjuro de Akolik"] = {
144016,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Tornado tóxico"] = {
144029,
144030,
},
["Perforación"] = {
144031,
144033,
166131,
166132,
},
["Across the Dunes: Taxi - Summon Ga'nar"] = {
144034,
},
["Across the Dunes: Taxi - Summon Vragor"] = {
144035,
},
["Ping Boss"] = {
144037,
149874,
156500,
168873,
214352,
},
["Rompecristales"] = {
144052,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Asfixia espiritual"] = {
144057,
144059,
},
["Muro cinéreo"] = {
144070,
144071,
},
["Tormenta de relámpagos crepitante de jade"] = {
144076,
144077,
},
["Lines in the Sand: Ga'nar's Wolf Anim Kit"] = {
144083,
},
["Desgarrador ilusorio"] = {
144084,
145408,
},
["Batidor ilusorio"] = {
144085,
},
["Emboscador ilusorio"] = {
144086,
},
["Guardia del viento ilusorio"] = {
144087,
},
["Conquistador ilusorio"] = {
144088,
145409,
},
["Corriente hedionda"] = {
144090,
},
["Clamallamas ilusorio"] = {
144091,
145401,
},
["Estandarte Señor del Trueno"] = {
144092,
},
["Resonancia sónica"] = {
144094,
159114,
},
["Calculado"] = {
144095,
},
["Embate de carne de gronn"] = {
144099,
},
["Caldera de fuego"] = {
144100,
},
["Usar caldera"] = {
144101,
},
["¡Un salto!"] = {
144102,
153920,
},
["Ráfaga de chi enfocado"] = {
144103,
199284,
},
["Caldera de hielo"] = {
144104,
},
["Caldera de veneno"] = {
144105,
},
["Explosión de alas"] = {
144106,
275987,
335853,
396350,
399047,
},
["Toxicidad"] = {
144107,
169219,
},
["Salto de Señor del Trueno"] = {
144109,
153921,
},
["Sanación calculada"] = {
144111,
149553,
},
["Dispersar el rebaño"] = {
144114,
},
["Capa de llamas"] = {
144115,
144116,
337859,
338600,
343026,
},
["Agua restauradora"] = {
144117,
144118,
150020,
150022,
405097,
},
["Barrera de ámbar"] = {
144120,
},
["Clear Tenderizing Strikes"] = {
144122,
},
["Clear Genetic Alteration"] = {
144123,
},
["Clear Hewn"] = {
144124,
},
["Cauldron Ice Check"] = {
144125,
},
["Invocar jefe de hielo"] = {
144128,
},
["Cauldron Fire Check"] = {
144135,
},
["Invocar jefe de fuego"] = {
144136,
237277,
},
["Invocar jefe de veneno"] = {
144137,
},
["Cauldron Poison Check"] = {
144139,
},
["Vertex Color Lime Green"] = {
144140,
},
["Erupción de esquisto"] = {
144146,
144147,
144148,
395188,
395195,
395202,
},
["Cañón demoledor"] = {
144153,
144198,
144199,
146843,
146854,
146857,
271244,
271245,
271246,
277632,
286364,
},
["Cañones demoledores"] = {
144154,
148839,
148840,
148841,
148858,
148860,
148861,
},
["Pose de aterrizaje"] = {
144157,
},
["Feed Wolves Aura"] = {
144169,
},
["Feed Wolves - Clean Up"] = {
144170,
},
["Espíritu potenciado"] = {
144172,
144175,
288117,
},
["Muerte fingida de Grotan"] = {
144173,
},
["Angustia enfocada"] = {
144174,
1293233,
1293235,
1293236,
},
["Dust Puff When Moving"] = {
144177,
},
["Dust Puff While Moving Effect"] = {
144179,
},
["Cola ígnea"] = {
144181,
144182,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
144184,
374552,
},
["Leche de madrehielo"] = {
144185,
},
["Oasis Waterking Quest Credit"] = {
144186,
},
["Kurak'akan está muerto"] = {
144189,
},
["Summon Vragor (Companion Aura)"] = {
144196,
},
["Taladro cavapozos"] = {
144209,
144218,
144220,
144221,
144296,
148823,
151352,
},
["Bichos de Gorgrond"] = {
144211,
},
["Haz de reparación automática"] = {
144212,
144213,
145701,
},
["Descarga de tormenta de Escarcha"] = {
144214,
},
["Golpe de tormenta de Escarcha"] = {
144215,
},
["Stalker Clean-up Aura"] = {
144217,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Generación de elemental de ceniza"] = {
144222,
},
["Bubble Down"] = {
144223,
},
["Láser sobrecargado"] = {
144228,
},
["Invocar elemental de cerveza"] = {
144235,
},
["Reconocimiento de patrón"] = {
144236,
},
["Close Pipe Handler"] = {
144242,
},
["Scenario Progression"] = {
144253,
},
["Conveyor Death Beam"] = {
144282,
144284,
149016,
},
["En transportador"] = {
144287,
},
["Tótem Neblina de veneno"] = {
144288,
},
["Tótem Corriente hedionda"] = {
144289,
},
["Tótem Llama de ceniza"] = {
144290,
},
["Tótem Hierro oxidado"] = {
144291,
},
["Turret Death Ping"] = {
144292,
},
["Firefly Light Test"] = {
144295,
},
["Invocar a Urtok"] = {
144298,
},
["Escafandra dañada"] = {
144299,
144301,
216417,
245498,
293934,
293936,
293937,
},
["Generic Dummy Aura 3"] = {
144313,
},
["Moscas de Señor del Agua"] = {
144314,
},
["Largo alcance"] = {
144325,
144326,
144332,
},
["Tumba de hierro"] = {
144328,
144329,
144334,
},
["Prisión de hierro"] = {
144330,
144331,
},
["Haz de purificación de materia"] = {
144335,
},
["Orgullo"] = {
144343,
166361,
173488,
305539,
},
["Summon Sunreaver Onslaught Rep"] = {
144345,
},
["Clear Quest (Sunreaver Onslaught I)"] = {
144346,
},
["Summon Kirin Tor Rep"] = {
144347,
},
["Clear Quest (Kirin tor Offensive I)"] = {
144348,
},
["Invocar escafandra"] = {
144349,
147196,
},
["Across the Dunes: Summon Intro"] = {
144350,
},
["Marca de arrogancia"] = {
144351,
429241,
429252,
436461,
1234382,
1234383,
1234384,
1234385,
1234386,
},
["Ofrenda de los titanes"] = {
144359,
144363,
146594,
146595,
307528,
313698,
472270,
},
["Alemental Death Beer"] = {
144361,
144368,
147371,
},
["Poder de los titanes"] = {
144364,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
404406,
},
["Invocar lava"] = {
144374,
144376,
144377,
145402,
145404,
145405,
},
["Explosión de mofa"] = {
144379,
},
["Subidón de ego"] = {
144380,
},
["Quemaduras de lava"] = {
144383,
145403,
},
["Alas de grulla"] = {
144385,
},
["Crane Wings Starting Knockback"] = {
144387,
},
["Romper rocas"] = {
144388,
},
["¡¡¡El pueblo te ha elegido!!!"] = {
144389,
},
["Martillo romperrocas"] = {
144393,
177407,
304934,
},
["Create Crane Feather Area Trigger"] = {
144395,
},
["Golpes vengativos"] = {
144396,
144397,
144437,
145584,
},
["Abanico de plátanos"] = {
144398,
},
["Orgullo henchido"] = {
144400,
},
["Embate poderoso"] = {
144401,
195172,
257336,
277648,
296748,
360244,
},
["Test Damage"] = {
144402,
},
["Basic Tank: Silver"] = {
144412,
},
["Basic Tank: Gold"] = {
144413,
},
["Basic Tank: Endless"] = {
144414,
},
["Basic Tank: Bronze"] = {
144415,
},
["Savia pegajosa"] = {
144424,
211496,
},
["El legado de Terokk"] = {
144425,
},
["Gesta: Torneo Celestial"] = {
144432,
},
["Falla de dislocación"] = {
144434,
144469,
144589,
144594,
144666,
144667,
},
["Item - Warrior T16 DPS 2P Bonus"] = {
144436,
},
["Ira colosal"] = {
144438,
},
["Item - Warrior T16 DPS 4P Bonus"] = {
144441,
},
["Sentencia de muerte"] = {
144442,
198500,
360150,
360151,
360174,
360175,
360380,
361019,
363746,
363748,
363772,
363774,
368439,
368591,
368592,
368593,
368612,
368707,
},
["Estallido de burbuja"] = {
144443,
147444,
147445,
273309,
273335,
411163,
},
["Talon Sweep"] = {
144445,
},
["Combo Strike Override 1"] = {
144446,
},
["Combo Strike Override 2"] = {
144447,
},
["Talon Storm"] = {
144453,
144454,
},
["Vientos espirituales"] = {
144455,
190842,
190843,
190845,
190850,
191822,
191844,
210880,
251070,
251071,
251113,
251114,
255533,
279705,
279706,
},
["Flight of Arak"] = {
144457,
},
["Láser de dispersión"] = {
144458,
144460,
},
["Quemadura de láser"] = {
144459,
291365,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
150445,
152388,
180343,
203036,
},
["Ignición de armadura"] = {
144467,
},
["Canción inspiradora"] = {
144468,
426651,
},
["Canción llameante"] = {
144471,
144472,
426653,
},
["Señal de esperanza"] = {
144473,
144474,
144475,
362702,
365823,
365872,
1271402,
},
["Spawn Victory Orb"] = {
144478,
144490,
144491,
145241,
145242,
145243,
146716,
},
["Escape"] = {
144481,
144509,
174631,
234559,
244444,
246787,
300102,
300177,
},
["Rasgar realidad"] = {
144482,
207042,
207114,
207116,
207129,
207133,
207134,
207135,
},
["Actividad sísmica"] = {
144483,
144484,
144557,
},
["Pulso de choque"] = {
144485,
149296,
292270,
292279,
453848,
453852,
},
["Descubrir familia"] = {
144486,
},
["Brea explosiva"] = {
144492,
144496,
144497,
144498,
144525,
146191,
},
["Nova llameante"] = {
144493,
144494,
192003,
436897,
436899,
436964,
},
["Defensa imprudente"] = {
144499,
144500,
335582,
},
["[DND] Wolf Boss Visual"] = {
144501,
},
["Item - Warrior T16 Protection 4P Bonus"] = {
144502,
},
["Item - Warrior T16 Protection 2P Bonus"] = {
144503,
},
["Aullido horrendo"] = {
144506,
},
["Ráfaga de corrupción"] = {
144507,
144654,
203646,
394803,
1302826,
1314158,
},
["Instakill Vehicle"] = {
144508,
},
["Explosión de torreta"] = {
144510,
161198,
161500,
277621,
1223179,
},
["Monkey Guru - Costume"] = {
144511,
},
["Golpe por detrás"] = {
144512,
},
["Corrupción persistente"] = {
144514,
311261,
},
["Teletransporte a la puerta este"] = {
144518,
},
["Mordedura entorpecedora"] = {
144519,
257478,
259880,
384575,
384577,
384579,
},
["DPS"] = {
144521,
},
["Aliento de fuego de jade"] = {
144530,
218035,
296782,
396907,
},
["Saltar a matar"] = {
144531,
144535,
144546,
150612,
150613,
150614,
},
["Descarga de fuego de jade"] = {
144532,
144541,
144545,
147454,
},
["Muro de fuego de jade"] = {
144533,
144539,
},
["Llamarada de fuego de jade"] = {
144537,
144538,
},
["Cueva sombría"] = {
144549,
},
["Prisión corrupta"] = {
144550,
144552,
144559,
144574,
144615,
144636,
144683,
144684,
},
["Guardia de escudo"] = {
144551,
},
["Tromba de mortero"] = {
144553,
144554,
144555,
},
["Appearance - Horde Tank"] = {
144560,
},
["Appearance - Horde Melee"] = {
144561,
},
["Appearance - Horde Caster"] = {
144562,
},
["Encarcelar"] = {
144563,
202614,
202619,
217832,
221527,
255945,
255949,
255951,
255955,
255957,
255958,
332544,
361879,
386745,
386754,
386761,
386787,
405218,
408944,
1217930,
1233620,
1233622,
1233633,
1234091,
1234119,
1234319,
1234547,
},
["Aullido espantoso"] = {
144564,
},
["Mago Fuego salvaje"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Racha de llamas"] = {
144571,
144572,
},
["Teletransporte a la puerta norte"] = {
144577,
},
["Teletransporte a la puerta oeste"] = {
144578,
},
["Lágrimas de Dienteluna"] = {
144579,
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["Bendición de los guardianes"] = {
144581,
},
["Sanación en cadena ancestral"] = {
144583,
},
["Furia ancestral"] = {
144585,
269976,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["Guerrero de la Luz"] = {
144587,
210341,
1273089,
},
["Maldición de Dienteluna"] = {
144590,
},
["Cabalgando al viento"] = {
144591,
},
["Superman Wisp State"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
},
["Pie de gigante"] = {
144597,
},
["Jaula de obsidiana"] = {
144598,
144603,
144620,
144621,
},
["Carrera a la deriva"] = {
144599,
},
["test spell"] = {
144600,
},
["test spell 2"] = {
144601,
},
["Llamar a la manada"] = {
144602,
144604,
154975,
155668,
162942,
198615,
256488,
272189,
356386,
356387,
356388,
395265,
395288,
},
["Drift Aura"] = {
144605,
},
["Terremoto masivo"] = {
144611,
144612,
168940,
195801,
195827,
195828,
195832,
279736,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["Potenciar estrella de hierro"] = {
144616,
},
["HMC Dummy Effect Periodic Aura B"] = {
144617,
},
["HMC Dummy Effect Periodic Aura C"] = {
144618,
},
["Favor de los reyes"] = {
144622,
},
["Tesoro hozen hundido"] = {
144623,
},
["Fe implacable"] = {
144624,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["Machaque titánico"] = {
144628,
223130,
394876,
400461,
},
["Sacudida de llama de jade"] = {
144630,
},
["Relámpago crepitante"] = {
144633,
144634,
144635,
191213,
284106,
284112,
284117,
288205,
},
["Item - Hunter T16 2P Bonus"] = {
144637,
},
["Flagelo espectral"] = {
144638,
144652,
189150,
444333,
},
["Item - Hunter T16 4P Bonus"] = {
144641,
},
["Tromba de chi"] = {
144642,
144643,
144644,
},
["Impacto de estrella de hierro"] = {
144645,
144650,
144653,
148299,
149468,
},
["Visual de misil de ondas de choque"] = {
144647,
146155,
},
["Experto en explosivos"] = {
144648,
378937,
},
["Lanzar corrupción"] = {
144649,
},
["Oleada infinita"] = {
144651,
144763,
145086,
},
["Empalamiento de estrella de hierro"] = {
144655,
},
["Corrupción perforadora"] = {
144657,
},
["Battle Pet - Chaos"] = {
144665,
144902,
},
["Parentesco brutal"] = {
144670,
145737,
},
["Item - Hunter T16 BM 4P Player Driver"] = {
144671,
},
["Mina reptadora"] = {
144673,
144705,
470542,
470543,
},
["Muro obsidiana"] = {
144675,
},
["Fuego rodante"] = {
144677,
144678,
144679,
144680,
144681,
},
["Ordos Cosmetic State"] = {
144682,
},
["Machaque de magma"] = {
144688,
374735,
374741,
374753,
},
["Llama ancestral"] = {
144691,
144695,
144699,
295365,
295367,
295369,
295372,
295381,
299348,
299350,
303380,
369990,
375583,
},
["Agonía eterna"] = {
144696,
144697,
208598,
390268,
},
["Colmillos de la luna"] = {
144700,
},
["Mirar en el interior"] = {
144717,
144724,
144725,
144726,
144727,
146826,
146827,
146828,
146829,
146830,
146831,
146832,
146833,
146834,
146835,
146836,
146837,
},
["Secuencia de detonación"] = {
144718,
144732,
144753,
144754,
144755,
157867,
157884,
},
["Esencia de corrupción"] = {
144733,
148452,
205294,
205297,
205298,
},
["Cronochispa"] = {
144734,
144779,
144840,
},
["Puntuación infinita"] = {
144735,
},
["Manifestación de la corrupción"] = {
144739,
},
["Falla corrupta"] = {
144741,
144742,
144982,
144984,
287417,
},
["Profanar potenciado"] = {
144749,
144816,
145829,
},
["Item - Druid T16 Balance 4P Bonus"] = {
144756,
},
["Todas las resistencias aumentadas 05"] = {
144757,
},
["Arma profanada"] = {
144760,
145880,
},
["Pequeño Dienteluna"] = {
144761,
},
["Profanado"] = {
144762,
144817,
157448,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Deflagración de mina reptadora"] = {
144766,
},
["Item - Druid T16 Balance 2P Bonus"] = {
144767,
},
["[DND] Moon Moon Jump"] = {
144769,
144830,
},
["Dummy to Fin Longpaw"] = {
144775,
},
["Aparición de manifestación"] = {
144778,
},
["Displasia temporal"] = {
144780,
},
["Runa fantasmal"] = {
144783,
144806,
},
["Reflejo propio"] = {
144784,
144788,
144800,
243159,
},
["Embozo de Dienteluna"] = {
144787,
},
["Explosión contenida"] = {
144791,
426344,
},
["Estrella de hierro explosiva"] = {
144798,
176717,
176746,
177438,
177472,
280095,
},
["Lanza del trueno"] = {
144805,
144807,
144811,
144812,
144987,
144988,
169232,
},
["Invocar Pétalo Vil"] = {
144810,
},
["Arma profanada potenciada"] = {
144818,
},
["Poder del dios antiguo"] = {
144819,
144820,
},
["Liberado"] = {
144832,
144836,
146173,
146174,
265373,
272117,
289188,
302489,
},
["Been Clicked"] = {
144834,
},
["Item - Druid T16 Feral 4P Bonus"] = {
144841,
},
["Phase Two Transform"] = {
144842,
},
["Sobrecoger"] = {
144843,
144863,
},
["Corrupción titánica"] = {
144848,
},
["Prueba de serenidad"] = {
144849,
},
["Prueba de apoyo"] = {
144850,
146712,
},
["Prueba de confianza"] = {
144851,
},
["Transition Visual"] = {
144852,
145222,
146756,
146845,
},
["Don final"] = {
144854,
},
["Item - Druid T16 Feral 2P Bonus"] = {
144864,
},
["Entrar en el reino de Y'Shaarj"] = {
144866,
144867,
144868,
144870,
144878,
147266,
},
["Item - Druid T16 Restoration 2P Bonus"] = {
144869,
},
["Ensalmador sabio"] = {
144871,
},
["Item - Druid T16 Restoration 4P Bonus"] = {
144875,
},
["Item - Druid T16 Guardian 2P Bonus"] = {
144879,
},
["Colisión de elemental de cerveza apestosa"] = {
144882,
146590,
},
["Item - Druid T16 Guardian 4P Bonus"] = {
144887,
},
["Vigor de Ursoc"] = {
144888,
},
["Quilen guardián"] = {
144889,
435115,
},
["Bug 365757 Fired!"] = {
144890,
},
["Bug 365757 Jump"] = {
144891,
},
["Teletransporte a la puerta sur"] = {
144895,
},
["Item - Death Knight T16 DPS 2P Bonus"] = {
144899,
},
["Prisión de furia"] = {
144900,
145376,
161613,
161624,
161627,
161647,
},
["Velo de muerte"] = {
144901,
323146,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["Explosión de orgullo"] = {
144910,
144911,
329652,
329655,
329662,
},
["Explosión de brea"] = {
144919,
158505,
158585,
158588,
158593,
271624,
},
["Protección de Y'Shaarj"] = {
144920,
144945,
},
["Endurecer carne"] = {
144922,
145218,
},
["Fragmento terráneo"] = {
144923,
},
["Boleadora"] = {
144932,
144935,
158722,
167097,
167098,
215286,
215287,
253494,
},
["Item - Death Knight T16 Blood 2P Bonus"] = {
144934,
},
["Absorber energía"] = {
144946,
182835,
},
["Poder creciente"] = {
144947,
146999,
},
["Muro de huesos"] = {
144948,
145719,
},
["Item - Death Knight T16 Blood 4P Bonus"] = {
144950,
},
["Libramorte"] = {
144953,
},
["Reino de Y'Shaarj"] = {
144954,
144958,
145647,
},
["Ambient FX"] = {
144955,
},
["Sopa de fideos"] = {
144957,
146440,
149020,
149026,
},
["Sopa de fideos Deluxe"] = {
144959,
},
["Sopa de fideos Tesoro Pandaren"] = {
144960,
146442,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["Flujo de los elementos"] = {
144964,
},
["Item - Shaman T16 Enhancement 4P Bonus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["Efecto de Aliento de escarcha cortante"] = {
144968,
},
["Invocar a guardián"] = {
144973,
301974,
301976,
307988,
307989,
307990,
307992,
307994,
307996,
307998,
317522,
318879,
},
["Combatiente cuerpo a cuerpo"] = {
144975,
},
["Taumaturgo"] = {
144977,
225958,
},
["Corrupción sublime"] = {
144979,
},
["Corrupción superior"] = {
144980,
},
["Torbellino de corrupción"] = {
144985,
144989,
145036,
},
["Glyph Boss Credit"] = {
144990,
144991,
144992,
},
["Misil extra de Torbellino de corrupción"] = {
144994,
},
["Aliento de escarcha cortante"] = {
144995,
},
["Item - Shaman T16 Elemental 2P Bonus"] = {
144998,
},
["Descarga elemental"] = {
144999,
},
["Item - Shaman T16 Elemental 4P Bonus"] = {
145003,
},
["Item - Monk T16 Windwalker 2P Bonus"] = {
145004,
},
["Liberar corrupción"] = {
145005,
145006,
145007,
145768,
145769,
306656,
306661,
306678,
306679,
429487,
429521,
},
["Rompecombos energizado"] = {
145008,
},
["Rebobinar destino"] = {
145009,
145010,
145014,
145015,
},
["Trofeo ogro"] = {
145011,
145013,
},
["Inspiración de ogro"] = {
145012,
145018,
145021,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["Torbellino de corrupción potenciado"] = {
145023,
145033,
145037,
145833,
},
["Enfoque de Xuen"] = {
145024,
252768,
},
["Francotirador de rodillas"] = {
145028,
},
["Feign Death, Sha Victim, Untrackable"] = {
145034,
146331,
146348,
},
["Kit de carrito de fideos"] = {
145038,
149108,
},
["Subir con cadena"] = {
145040,
151038,
},
["Montar en quimera"] = {
145041,
145042,
283150,
},
["Corrupción potenciadora"] = {
145043,
147564,
149536,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["Protección de Niuzao"] = {
145051,
442747,
442749,
},
["Orgullo acuciante"] = {
145053,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["Sanación purificada"] = {
145056,
},
["Kit de carrito de fideos Deluxe"] = {
145061,
149110,
},
["Kit de carrito de fideos Tesoro Pandaren"] = {
145062,
149113,
},
["Carrito de fideos"] = {
145063,
145166,
146931,
146933,
146936,
},
["Toque de Y'Shaarj"] = {
145065,
145071,
145096,
145163,
145599,
149524,
},
["Guardiana de los portales Hasabel"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["Corrupción residual"] = {
145073,
145074,
},
["Yugo potenciado"] = {
145082,
},
["Carrito de fideos Deluxe"] = {
145083,
145169,
146934,
146937,
},
["Carrito de fideos Tesoro Pandaren"] = {
145084,
145196,
146935,
146938,
},
["Cólera ígnea"] = {
145085,
146043,
183854,
},
["Basic Healer: Silver"] = {
145087,
},
["Basic Healer: Gold"] = {
145088,
},
["Basic Healer: Endless"] = {
145089,
},
["Basic Healer: Bronze"] = {
145090,
},
["Item - Warlock T16 4P Bonus"] = {
145091,
},
["Veneno reactivo"] = {
145092,
145093,
145094,
145095,
},
["Baile de relámpagos"] = {
145101,
145102,
145104,
145105,
},
["Don de Ysera"] = {
145108,
145109,
145110,
452978,
},
["Amalgama"] = {
145118,
184987,
292351,
305291,
308407,
331767,
331863,
},
["¡Pedir refuerzos!"] = {
145119,
},
["Corrupción descontrolada"] = {
145126,
145128,
145194,
145679,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["Cronometeoro"] = {
145131,
},
["Dienteluna"] = {
145133,
213630,
213645,
},
["Extraer corrupción"] = {
145139,
145140,
145143,
145144,
145145,
145149,
155226,
},
["Explorar"] = {
145148,
},
["Draka Exposition 1"] = {
145150,
},
["Garras sangrientas"] = {
145152,
319439,
},
["Sueño de Cenarius"] = {
145153,
145162,
158497,
158501,
158504,
372119,
372152,
372523,
},
["Barrera electromagnética"] = {
145154,
146663,
},
["Reembolso oscuro"] = {
145159,
},
["Hunter's Mark Chest Test"] = {
145160,
},
["Maestro de ascuas"] = {
145164,
},
["Ember Master Hidden Cooldown"] = {
145165,
},
["Kit de carrito de fideos Maxi"] = {
145167,
},
["Estado lavalisco"] = {
145168,
},
["Kit de carrito de fideos Maxi Deluxe"] = {
145170,
},
["Toque de Y'Shaarj potenciado"] = {
145171,
145175,
145710,
145832,
},
["Golpe ogro"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Priest T16 Shadow 4P Bonus"] = {
145179,
},
["Lanza derribagigantes"] = {
145182,
145184,
145186,
145187,
145189,
},
["Desesperación atenazante"] = {
145183,
145207,
},
["Item - Rogue T16 2P Bonus"] = {
145185,
},
["Hojas silenciosas"] = {
145193,
},
["Desesperación atenazante potenciada"] = {
145195,
145831,
149252,
},
["Kit de carrito de fideos Maxi Tesoro Pandaren"] = {
145197,
},
["Cantante de la colmena ilusorio"] = {
145198,
},
["Desesperación explosiva"] = {
145199,
145213,
},
["Acuálito ilusorio"] = {
145204,
},
["Item - Rogue T16 4P Bonus"] = {
145210,
},
["Forger Aura"] = {
145220,
},
["Magia prohibida"] = {
145230,
145240,
},
["Portador de bandera Faucedraco"] = {
145232,
},
["Lanzar hacha al corazón"] = {
145235,
},
["Portador de bandera Kor'kron"] = {
145239,
},
["Phase Three Transform"] = {
145246,
145598,
},
["Toxicólogo"] = {
145249,
},
["Item - Mage T16 2P Bonus"] = {
145251,
},
["Magia profunda"] = {
145252,
},
["Llamas potentes"] = {
145254,
},
["Aspecto de Dienteluna"] = {
145255,
},
["Item - Mage T16 4P Bonus"] = {
145257,
},
["Tunelador ilusorio"] = {
145258,
},
["Adepto ígneo"] = {
145261,
},
["Explosión gélida"] = {
145264,
297208,
329158,
1271074,
1287324,
1287815,
},
["Scene - Giantland Corpses"] = {
145268,
},
["Período de adaptación"] = {
145269,
},
["Create Conveyor Trigger"] = {
145272,
},
["Duda encarnada"] = {
145275,
149347,
},
["Desesperación encarnada"] = {
145276,
},
["Martillo de arrabio"] = {
145277,
145287,
},
["Campo de tiempo: Celeridad"] = {
145293,
},
["Orbe de luz"] = {
145299,
145345,
145705,
149008,
},
["Cortes de poma sazonada"] = {
145305,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
},
["Sopa de flores especiada"] = {
145307,
},
["Helado de mango"] = {
145308,
},
["Delicia de granjero"] = {
145309,
},
["Champiplenos rellenos"] = {
145310,
},
["Tortilla de huevos de Plumaseda esponjosa"] = {
145311,
},
["Destrozar Prisión Fuego Glacial"] = {
145313,
},
["Wall of Ice"] = {
145314,
},
["Invocar a Chronalis"] = {
145316,
},
["Cría de bronce"] = {
145319,
},
["Razor Hill - 5.4 - Shaman Heal Trigger"] = {
145321,
145326,
},
["Tótem de Draka"] = {
145322,
},
["Fe devota"] = {
145327,
},
["Sanador piadoso"] = {
145330,
},
["Mente débil"] = {
145331,
148440,
},
["Reunir brebaje"] = {
145333,
},
["Item - Priest T16 Healer 4P Bonus"] = {
145334,
},
["Absolución"] = {
145336,
170866,
210569,
212056,
235437,
235440,
235443,
235449,
345103,
345202,
},
["Shoot Magic Ritual Stuff"] = {
145338,
145339,
},
["Bendición de Exurotus"] = {
145342,
146091,
},
["Hablar con Rota Granpellejo"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["Lazo magnético"] = {
145351,
145358,
},
["Llevar bola de nieve"] = {
145359,
},
["Permanent Feign Death (Stun, Untrackable, Uninteractible, Immune)"] = {
145362,
},
["Permanent Feign Death (Stun, Untrackable, Immune)"] = {
145363,
165097,
169093,
},
["Razor Hill - 5.4 - Attack Training Dummy"] = {
145364,
},
["Draka Exposition 2"] = {
145368,
},
["Codificador de materia"] = {
145369,
145393,
403676,
403691,
404076,
},
["Razor Hill - 5.4 - Attack Archery Dummy"] = {
145372,
},
["Espíritu resuelto"] = {
145374,
},
["Agua en erupción"] = {
145377,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Barrera de la Naturaleza"] = {
145379,
},
["Item - Shaman T16 Restoration 4P Bonus"] = {
145380,
},
["Item - Shaman T16 Restoration 4P Cosmetic"] = {
145384,
},
["Campeón caminaespíritus"] = {
145385,
},
["Pale Capture Quest Credit"] = {
145387,
},
["Anomalía temporal"] = {
145389,
150690,
150691,
161039,
161044,
161053,
161056,
198156,
210805,
373861,
373862,
377826,
383243,
395552,
395555,
407552,
407569,
407570,
407572,
407602,
407617,
410608,
},
["Item - Shaman T16 Restoration 4P Summon Dummy Cast"] = {
145390,
},
["Item - Shaman T16 Restoration 4P Heal Trigger"] = {
145394,
},
["Iron March Light Visual"] = {
145395,
},
["Item - Shaman T16 Restoration 4P Heal Target Dummy"] = {
145399,
},
["Llamar a Rapidín"] = {
145412,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Barrera de Yu'lon"] = {
145441,
},
["Armadura de mago"] = {
145442,
164309,
183079,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["Ola de niebla"] = {
145450,
149112,
},
["Automated Shredder Death Notify"] = {
145453,
},
["Invocar a Ahura"] = {
145454,
145463,
145473,
},
["Invocar a Maluuf"] = {
145455,
145464,
},
["Invocar a Hogo"] = {
145456,
145465,
145474,
145476,
145478,
},
["Invocar a Akama"] = {
145466,
145475,
145477,
148873,
164798,
165089,
222822,
},
["On Platform"] = {
145480,
},
["Prisión elemental"] = {
145482,
},
["Draka y Drek'Thar están cerca"] = {
145491,
},
["The Ascent - Clean up"] = {
145492,
},
["Kill Credit: Draka"] = {
145498,
},
["Into the Boneslag: Summon Lokra"] = {
145501,
},
["Kill Credit: Exurotus"] = {
145502,
},
["Into the Boneslag: Summon Asha"] = {
145503,
},
["Ritual de Drek'Thar"] = {
145504,
},
["Fury of Frostfire - Clean up"] = {
145505,
172696,
},
["Portar el tótem de Drek'Thar"] = {
145506,
},
["Fury of Frostfire - Anvillix Clean-Up"] = {
145507,
},
["Asfixia Kor'kron"] = {
145509,
145510,
145511,
},
["Corrupción mortecina"] = {
145516,
145517,
},
["Pedrusco antiguo"] = {
145521,
},
["Golpe animado"] = {
145523,
250490,
1238293,
},
["Portal menor"] = {
145524,
145531,
149564,
},
["Sobornar"] = {
145553,
294389,
294393,
458422,
},
["Cosmetic - Burning Hanging Warlock"] = {
145567,
},
["Cindermaw Quest Credit"] = {
145577,
},
["¡Lista para partir!"] = {
145580,
},
["Mota de infusión de fuego"] = {
145582,
},
["Nudillos ardientes"] = {
145583,
},
["Muerte de goren flameante"] = {
145586,
145587,
},
["Nube de sha"] = {
145590,
145591,
227623,
},
["Flaming Goren Death - Kill Credit"] = {
145596,
},
["Goblin Cosmetic"] = {
145597,
},
["Goblin Cosmetic (Dead)"] = {
145600,
},
["5.4 - Cosmetic - Healing Tide Totem Aura"] = {
145601,
},
["Profecía de Terrallende"] = {
145607,
},
["Liberar a goblin"] = {
145623,
},
["Cadena de corrupción"] = {
145631,
145653,
},
["Entrar en cuarentena"] = {
145633,
},
["Lava ardiente"] = {
145636,
145673,
353247,
384449,
},
["Barrido de magma"] = {
145642,
155961,
464379,
470165,
},
["Controlar demonio poderoso"] = {
145646,
},
["Disparo de cobra"] = {
145654,
193455,
213829,
240950,
262838,
284223,
291363,
300646,
300647,
425649,
427406,
},
["Tormento compartido"] = {
145655,
},
["Gamon Cosmetic State"] = {
145662,
},
["Cadena de Gamon 1"] = {
145669,
},
["Cadena de Gamon 2"] = {
145670,
},
["Abrir cadenas"] = {
145671,
},
["Tótem Elemental de Tierra de Draka"] = {
145678,
},
["10% salud"] = {
145683,
285069,
},
["Eructo de magma"] = {
145693,
145695,
393454,
398461,
398462,
398463,
},
["Xu Fu, cachorro de Xuen"] = {
145696,
},
["Chi-Zi, cría de Chi-Ji"] = {
145697,
},
["Yu'la, estirpe de Yu'lon"] = {
145698,
},
["Zao, cría de Niuzao"] = {
145699,
},
["Draka Exposition 3"] = {
145703,
},
["Bomba de ráfaga"] = {
145712,
145714,
145715,
145716,
145717,
145718,
},
["Disparar láser sobrecargado"] = {
145721,
},
["Glifo de Ángeles"] = {
145722,
145724,
148275,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["Pergamino de resurrección"] = {
145728,
442201,
},
["Tótem de resistencia"] = {
145729,
145730,
145732,
},
["Miedo helado"] = {
145733,
145735,
},
["Item - Hunter T16 BM 4P Pet Driver"] = {
145738,
},
["Mina de pinchos"] = {
145740,
146682,
154267,
},
["Cadenas de esclavo"] = {
145744,
148616,
},
["Launch Task: Thunderlord Armbands"] = {
145745,
},
["Into the Boneslag: Summon Gana"] = {
145749,
},
["Into the Boneslag: Summon Makar"] = {
145750,
},
["Permanent Feign Death (No Anim)"] = {
145751,
},
["Detonación de mina de pinchos"] = {
145752,
145770,
145772,
148506,
148664,
154269,
},
["Invocar limpiahuesos adiestrado"] = {
145753,
},
["Carroñeros de llamas"] = {
145755,
},
["Land of Giants - Clean up"] = {
145756,
},
["Cadena de vanguardia"] = {
145761,
146306,
},
["Ataque de vanguardia"] = {
145764,
},
["Tormenta de vanguardia"] = {
145767,
145771,
},
["Medidas de seguridad de cuarentena"] = {
145773,
145776,
145779,
},
["Barrera terránea"] = {
145778,
158708,
171647,
365214,
},
["Viaje en cadena"] = {
145788,
145837,
},
["Draka está cerca"] = {
145792,
325522,
326106,
},
["Soul Shards of Summoning: Event to Cordana Aura Spacer"] = {
145795,
},
["Companion Clean Up"] = {
145797,
},
["Invocar a Orgrock"] = {
145798,
},
["Energía de Garrosh"] = {
145801,
},
["Iron March Client Scene"] = {
145811,
},
["Ira de la Emperatriz"] = {
145812,
145813,
},
["Orgullo creciente"] = {
145818,
323548,
323549,
324659,
333423,
},
["Cancel Client Scene"] = {
145819,
},
["Coraza de ámbar"] = {
145828,
},
["Derribo de forjador"] = {
145854,
149873,
},
["Estado de falla de Vacío"] = {
145856,
245439,
},
["Cordana Cantovil"] = {
145859,
},
["Ensimismado"] = {
145861,
},
["Sistema defensivo de clase \"Armagedón\" GB-11010"] = {
145864,
},
["Stake Visual"] = {
145878,
},
["Brebaje reunido"] = {
145881,
},
["Enrollado en fideos"] = {
145883,
},
["Fideos"] = {
145884,
147143,
147144,
},
["Boles"] = {
145885,
145886,
},
["Caldo hirviente"] = {
145887,
145888,
},
["Exceso de confianza"] = {
145891,
145893,
145894,
145895,
145897,
313216,
313217,
361992,
},
["Invocar a criatura del Vacío"] = {
145901,
},
["Asalto dentado"] = {
145907,
145908,
},
["Immerseus Bonus"] = {
145909,
},
["Fallen Protectors Bonus"] = {
145910,
},
["Norushen Bonus"] = {
145911,
},
["Sha of Pride Bonus"] = {
145912,
},
["Galakras Bonus"] = {
145913,
},
["Iron Juggernaut Bonus"] = {
145914,
},
["Dark Shaman Bonus"] = {
145915,
},
["General Nazgrim Bonus"] = {
145916,
},
["Malkorok Bonus"] = {
145917,
},
["Siegecrafter Blackfuse Bonus"] = {
145918,
},
["Spoils of Pandaria Bonus"] = {
145919,
},
["Thok the Bloodthirsty Bonus"] = {
145920,
},
["Klaxxi Paragons Bonus"] = {
145921,
},
["Garrosh Hellscream Bonus"] = {
145922,
},
["Immerseus Bonus Loot"] = {
145923,
163435,
},
["Fallen Protectors Bonus Loot"] = {
145924,
163533,
},
["Norushen Bonus Loot"] = {
145925,
165021,
},
["Sha of Pride Bonus Loot"] = {
145926,
165037,
},
["Galakras Bonus Loot"] = {
145927,
165038,
},
["Iron Juggernaut Bonus Loot"] = {
145928,
165041,
},
["Dark Shaman Bonus Loot"] = {
145929,
165043,
},
["General Nazgrim Bonus Loot"] = {
145930,
165044,
},
["Malkorok Bonus Loot"] = {
145931,
165045,
},
["Siegecrafter Blackfuse Bonus Loot"] = {
145932,
165048,
},
["Spoils of Pandaria Bonus Loot"] = {
145933,
165046,
},
["Thok the Bloodthirsty Bonus Loot"] = {
145934,
165047,
},
["Klaxxi Paragons Bonus Loot"] = {
145935,
165049,
},
["Garrosh Hellscream Bonus Loot"] = {
145936,
165050,
},
["Ira de Machacacráneos"] = {
145937,
},
["Golpe de hacha primitiva"] = {
145938,
},
["Exceso de confianza creciente"] = {
145940,
},
["Arrogancia"] = {
145941,
234113,
234115,
234317,
},
["Vanidad"] = {
145942,
},
["Ligado a la batalla"] = {
145943,
},
["Machaque de sha"] = {
145944,
},
["Shadowy Ghost Cosmetic Spawn Spell"] = {
145945,
176005,
176006,
},
["Giantstalker - Clean up"] = {
145947,
},
["Quemar cadáveres Lobo Gélido"] = {
145949,
146516,
},
["Garrosh Hellscream Push Loot 2"] = {
145952,
},
["Garrosh Hellscream Push Loot 2.1"] = {
145954,
},
["Disposición"] = {
145955,
146019,
146025,
154172,
157953,
389865,
},
["Garrosh Hellscream Push Loot 2.2"] = {
145956,
},
["Jump Charge 5 Yards in Front of Target"] = {
145970,
},
["Jump Charge 5 Yards in Front of/Away from Target"] = {
145972,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 1 - 10p Spawn"] = {
145973,
},
["Door Channel"] = {
145979,
},
["Jump Charge 5 Yards Away from Target"] = {
145980,
},
["Fuerza de la piedra"] = {
145998,
},
["Deteriorar"] = {
145999,
241549,
243387,
1226272,
},
["Aullido aterrador"] = {
146002,
449693,
},
["QUEMAR"] = {
146006,
},
["Spawn Dead"] = {
146007,
152186,
},
["Exceso de confianza inminente"] = {
146009,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
["Cosmetic - Chains (Above Base -> Right Hand, Thinner, Straight)"] = {
146014,
},
["Bola de fuego de fatalidad"] = {
146018,
},
["Romper cadenas"] = {
146026,
149340,
183352,
192495,
201375,
222017,
360047,
363186,
},
["Proyectil de arrabio"] = {
146028,
147073,
147160,
257641,
284184,
463811,
},
["Oficio de forjador"] = {
146030,
},
["La bomba"] = {
146033,
147966,
},
["Mente expandida"] = {
146046,
1243557,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Catching His Eye: Summon Cordana Felsong at Starfall Outpost"] = {
146048,
},
["Aullavísceras"] = {
146058,
},
["Multigolpe"] = {
146059,
146176,
146177,
146178,
},
["Summon Amalgamated Hubris"] = {
146062,
146084,
146086,
146087,
146088,
},
["Hoja de los cien pasos"] = {
146068,
146081,
},
["¡Ven aquí!"] = {
146078,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 2 - 10p Spawn"] = {
146079,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
146080,
},
["Campos de Buena Caza de Hemet: silla de Hemet y conjunto de animación base"] = {
146082,
},
["Kill Credit - Shadowmoon Valley - Kill Wolfkill - JP3"] = {
146085,
},
["Launch Quest Prune the Podlings"] = {
146090,
},
["Overcharged Visual"] = {
146092,
},
["Fragment - Cosmetic Toss Spell"] = {
146093,
},
["Bastón de agua resonadora"] = {
146098,
146099,
146582,
146679,
},
["Pisotón magnético"] = {
146107,
},
["La primera hacha"] = {
146108,
},
["Catching His Eye: Cordana Felsong at Crossroads Area Trigger Client-Side Scene"] = {
146109,
},
["Invocar esencia de Exurotus"] = {
146112,
},
["After Them!: Summon Lokra"] = {
146114,
},
["Summon Essence of Exurotus - Missile"] = {
146115,
},
["Golpe de misil"] = {
146119,
},
["Magnetic Crush Visual"] = {
146123,
},
["Inseguridad"] = {
146124,
},
["Catching His Eye: Cordana Felsong at Cave Entrance Area Trigger Client-Side Scene"] = {
146129,
},
["Cosmetic - Fel Fire Channeling Omni"] = {
146130,
},
["Garra de ira ardiente"] = {
146141,
146142,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Grenade Launcher"] = {
146151,
},
["Germinado de cristal"] = {
146156,
146212,
},
["Tempestad umbría"] = {
146163,
146167,
146170,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["Liberar la Furia"] = {
146168,
},
["Desgarrado"] = {
146179,
165180,
411116,
413064,
413065,
413066,
},
["Patada turbulenta de la grulla"] = {
146180,
146182,
146185,
},
["Launch Task: Lighting the Way"] = {
146181,
},
["Cólera de los Lanza Negra"] = {
146184,
},
["Orgullo bestial"] = {
146187,
},
["Eminencia"] = {
146189,
146190,
216255,
228729,
353584,
},
["Ominous Portents: Vial of Moonwater Blocking Aura"] = {
146192,
},
["Robustez de Niuzao"] = {
146193,
148010,
148958,
},
["Aluvión de Xuen"] = {
146194,
146195,
147891,
148957,
149276,
452117,
452130,
452137,
},
["Shrouding Stones: Shrouding Stone Knockback on Open"] = {
146196,
},
["Esencia de Yu'lon"] = {
146197,
146198,
148008,
148954,
440835,
440836,
},
["Espíritu de Chi-Ji"] = {
146199,
146200,
148009,
148956,
},
["Poisonous Bunny"] = {
146201,
},
["War Beast Killed"] = {
146203,
},
["Mordisco de Yu'lon"] = {
146218,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Launch Quest Collect Karabor Axes"] = {
146224,
},
["Launch Quest Collect Karabor Weapons - JP3"] = {
146229,
},
["Launch Quest Deadly Bunnies"] = {
146231,
},
["Catching His Eye: Captured All-Seeing Eye's Chains"] = {
146234,
},
["Crear cinturón"] = {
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
1270702,
},
["Crear botas"] = {
146237,
146260,
146269,
146277,
168687,
168710,
168723,
168736,
168749,
168762,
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
454310,
469460,
1270713,
},
["Crear pechera"] = {
146238,
146261,
146270,
289093,
289094,
289095,
289145,
289146,
289147,
400668,
421761,
424326,
1270715,
},
["Crear guantes"] = {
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
1270712,
},
["Crear yelmo"] = {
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
289097,
289098,
289099,
289148,
289150,
289151,
400665,
421763,
1270711,
},
["Crear leotardos"] = {
146241,
146265,
146273,
146281,
400671,
421764,
1270708,
},
["Crear sobrehombros"] = {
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
},
["Crear brazal"] = {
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
240433,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
},
["Crear anillo"] = {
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
243301,
252883,
254781,
400686,
421773,
1270706,
},
["Ultraje"] = {
146245,
253385,
261777,
261778,
},
["Crear capa"] = {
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
1270714,
},
["Muerte de misil sobrecargado"] = {
146248,
},
["Senda de flores"] = {
146253,
146255,
146256,
146257,
},
["Golpes fatales"] = {
146254,
},
["Moving Target: Summon Lokra"] = {
146258,
},
["Crear togas"] = {
146278,
230490,
},
["Veneno de polen"] = {
146284,
170901,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Moving Target: Summon Makar"] = {
146287,
},
["Moving Target: Summon Asha"] = {
146288,
},
["Parálisis en masa"] = {
146289,
},
["Polen cáustico"] = {
146290,
146291,
},
["Cruel"] = {
146293,
},
["Celeridad celestial"] = {
146296,
},
["Shrouding Stones: Shrouding Stone Destroyed - Northern"] = {
146297,
},
["Shrouding Stones: Shrouding Stone Destroyed - Central"] = {
146301,
},
["Cosmetic - Moonbeam Blue State"] = {
146302,
},
["Fel Captive: Cancel Evl'ii Maintain Summon Aura"] = {
146303,
},
["Ominous Portents: Summon Vehicle"] = {
146304,
},
["Cosmetic - Moonbeam Blue State (scale x0.5)"] = {
146305,
},
["Diestro"] = {
146308,
},
["Agilidad inquieta"] = {
146310,
},
["Maestro celestial"] = {
146312,
},
["Restauración titánica"] = {
146314,
},
["Guerra justa"] = {
146319,
},
["Contemplación interior"] = {
146323,
},
["Objetivo de Láser cortante"] = {
146325,
},
["Polen soporífero"] = {
146328,
},
["Void Creature Summon Periodic Visual Effect"] = {
146334,
146336,
146337,
},
["Polen paralizador"] = {
146335,
},
["Polen cautivador"] = {
146340,
},
["Mina reptadora sobrecalentada"] = {
146342,
},
["Maniobras defensivas"] = {
146344,
},
["Coger grano"] = {
146349,
},
["Polen alucinógeno"] = {
146350,
146353,
},
["Arma del Vacío"] = {
146351,
},
["Llevando grano"] = {
146357,
147336,
147337,
147338,
147339,
},
["Shadowmoon Valley - Karabor Temple - Orc Looter - JP3"] = {
146363,
},
["Deathdealer Turret Visual"] = {
146371,
},
["Láser fijando objetivo"] = {
146372,
},
["Mortífero"] = {
146373,
146374,
146375,
146376,
146377,
200846,
},
["Deathdealer Turret Control Periodic"] = {
146378,
},
["Invocar torreta mortífera desactivada"] = {
146381,
},
["Interrogatorio de demonios"] = {
146382,
188048,
189730,
},
["5.4 - Cooking - Noodle Cart - Lin Chao-Wei - Spawn Spell"] = {
146383,
},
["Nutrición intemporal"] = {
146385,
146426,
146492,
146493,
},
["Emote State - Bow"] = {
146388,
},
["Táctico"] = {
146395,
184783,
199854,
},
["Atender cliente"] = {
146396,
147457,
},
["Final legendario"] = {
146397,
146816,
},
["Elegir asiento"] = {
146398,
},
["Asiento disponible"] = {
146399,
},
["Configurar juego"] = {
146403,
},
["Crear asiento"] = {
146405,
},
["Invocar dentosangre"] = {
146407,
},
["Aplastamiento de elekk"] = {
146410,
151110,
},
["Thunderfall: Summon Lokra Guardian"] = {
146412,
},
["Thunderfall: Lokra Guardian"] = {
146413,
},
["Golpe de kata"] = {
146415,
146416,
},
["Invocar torreta mortífera activada"] = {
146418,
},
["Vial de agualuna"] = {
146419,
183959,
},
["Escritura de Elune"] = {
146420,
},
["Hacer sopa de fideos"] = {
146421,
442972,
442973,
},
["Hacer sopa de fideos Nido del Dragón"] = {
146422,
442974,
442975,
},
["Hacer sopa de fideos Tesoro Pandaren"] = {
146423,
442976,
442977,
},
["Puesto de fideos"] = {
146424,
},
["Empezar a trabajar"] = {
146425,
147574,
},
["Esencia de Wrathion"] = {
146428,
},
["Battle Pet - Spectral"] = {
146429,
},
["Ponte a la cola"] = {
146434,
},
["Ominous Portents: Moon Water Stacks"] = {
146435,
},
["Ominous Portents: Scripture Activator"] = {
146439,
},
["Sopa de fideos Nido del Dragón"] = {
146441,
},
["Drill-hand Visual"] = {
146447,
173111,
},
["Esperando la comida"] = {
146448,
147408,
},
["Entregar sopa"] = {
146449,
},
["Ámbar resonador"] = {
146452,
146454,
146455,
146499,
146502,
},
["Carga de taladro"] = {
146456,
146459,
146460,
146461,
},
["Eliminar cola"] = {
146467,
},
["Ominous Portents: Master Aura"] = {
146468,
},
["Tormenta de taladro"] = {
146469,
146470,
146476,
146479,
},
["Tomando sopa de fideos"] = {
146472,
},
["Comiendo sopa de fideos Nido del Dragón"] = {
146473,
},
["Comiendo sopa de fideos Tesoro Pandaren"] = {
146474,
},
["Ascendencia oscura"] = {
146480,
},
["Choque de fisura"] = {
146481,
},
["Ominous Portents: Scripture 1"] = {
146482,
},
["Ominous Portents: Scripture 2"] = {
146483,
},
["Ominous Portents: Scripture 3-4"] = {
146484,
},
["Ominous Portents: Summon the All-Seeing Eye"] = {
146485,
},
["Launch Quest Kill the Icewind Ogres (JP3)"] = {
146486,
},
["Puerta de asedio"] = {
146487,
},
["Cañón antiaéreo"] = {
146488,
147514,
148524,
276150,
276151,
276248,
451006,
451781,
},
["Esporas humeantes"] = {
146494,
},
["Resguardo de duende"] = {
146495,
146496,
},
["Impaciente"] = {
146497,
422415,
422417,
422430,
422432,
},
["Crecimiento de ámbar"] = {
146501,
},
["Aniquilación"] = {
146503,
146504,
189426,
189427,
201427,
201428,
207620,
207625,
207630,
207631,
209140,
214672,
227518,
235597,
241763,
243035,
244294,
244758,
244761,
244762,
244790,
244795,
244799,
245807,
245808,
245809,
245810,
245811,
245812,
245813,
246657,
246659,
246661,
246664,
246667,
246670,
246968,
246969,
246971,
247413,
247572,
247599,
248925,
248926,
248930,
248931,
250394,
252740,
252741,
252742,
252743,
252744,
252745,
252746,
254012,
272146,
272324,
272325,
272326,
272336,
272338,
272368,
272491,
278150,
278151,
304348,
306982,
307403,
307421,
309774,
310224,
365743,
432807,
432812,
432814,
432818,
432828,
1232651,
},
["En la cola"] = {
146506,
147401,
},
["El regreso de la oscuridad"] = {
146510,
244676,
},
["Explosión de ámbar"] = {
146511,
312095,
312257,
},
["Puntúame"] = {
146514,
},
["Recuento de puntuación"] = {
146515,
},
["Deseleccionar clientes"] = {
146519,
},
["Despejar comida"] = {
146521,
},
["Karabor Preparation Client Scene"] = {
146524,
},
["Ominous Portents: Scripture 5"] = {
146525,
},
["Indigestión"] = {
146526,
200913,
200914,
200958,
260793,
315215,
},
["La hora de los fideos"] = {
146528,
},
["Vivisección"] = {
146534,
},
["Golpe desintegrador"] = {
146537,
},
["Attack Me"] = {
146539,
150425,
},
["Ascensión oscura"] = {
146543,
147108,
280800,
313264,
314312,
391109,
},
["Cadena de Thrall 01"] = {
146544,
},
["Cadena de Thrall 02"] = {
146545,
},
["Fase lunar: Oscuridad"] = {
146546,
},
["Fase lunar: Luz"] = {
146547,
},
["Fase lunar"] = {
146548,
146549,
},
["Cadena de Thrall 03"] = {
146551,
},
["Cadena de Thrall 04"] = {
146552,
},
["Cadena de Thrall 05"] = {
146553,
},
["Cadena de Thrall 06"] = {
146554,
},
["Tambores de ira"] = {
146555,
146613,
},
["Pensamientos helados"] = {
146557,
},
["Cloak Transformation Spell 01"] = {
146560,
},
["Visual de paquete de cohetes"] = {
146561,
},
["Cloak Transformation Spell 02"] = {
146562,
},
["Cloak Transformation Spell 03"] = {
146563,
},
["Cloak Transformation Spell 04"] = {
146564,
},
["Cloak Transformation Spell 05"] = {
146565,
},
["Cloak Transformation Spell 06"] = {
146566,
},
["Germinado de espada"] = {
146567,
},
["Reverse Cast 1 Damage"] = {
146568,
146569,
158906,
},
["Saludar"] = {
146570,
146575,
146664,
148944,
213333,
241841,
454364,
454368,
454369,
},
["Cocinar"] = {
146571,
146576,
1231673,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Kor'kron Cosmetic (Dead)"] = {
146587,
},
["Llave esqueleto"] = {
146589,
148153,
},
["Esfera del Vacío"] = {
146591,
152852,
152853,
152854,
152855,
154081,
},
["Guja del Vacío"] = {
146593,
},
["Sombras de barrido"] = {
146598,
403528,
403781,
403833,
403846,
407699,
},
["Hoja del Vacío"] = {
146601,
455195,
1241285,
1245412,
1245414,
},
["Corte de Vacío"] = {
146602,
146603,
165674,
165677,
},
["Cerveza de trigo que gotea"] = {
146604,
},
["Arco de explosión"] = {
146607,
146609,
146612,
146637,
389082,
389097,
390597,
},
["Catching His Eye: Quest Abandon"] = {
146608,
},
["Dagas del Vacío"] = {
146610,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Sable de guerra kaldorei sañoso"] = {
146615,
},
["Caballo de guerra esquelético sañoso"] = {
146622,
},
["Esencia de Wrathion (Aura)"] = {
146624,
},
["Púa del Vacío"] = {
146626,
146627,
147113,
373279,
383896,
396895,
420495,
1246215,
},
["Invocar ánima del Vacío"] = {
146630,
212870,
309544,
},
["Potenciar ánima del Vacío"] = {
146632,
},
["Danza de las Sombras"] = {
146636,
169629,
169630,
185313,
185422,
394029,
394929,
},
["Medallón de tenacidad artesanal de Gladiador malévolo"] = {
146638,
},
["Shadowmoonwell: Moonwell State Visual"] = {
146647,
},
["Glifo de Esqueleto"] = {
146652,
148266,
},
["Cosmetic - Chains to Draenor Wolf (Above Base -> Below Chest Blood Front)"] = {
146658,
},
["Glifo de Evaporación"] = {
146662,
148271,
},
["Tótem del Vacío"] = {
146667,
146668,
146669,
146670,
147000,
170651,
170653,
170654,
170655,
170656,
170659,
176274,
},
["Void Totem Passive"] = {
146671,
},
["Latigazo del Vacío"] = {
146676,
147110,
160698,
201680,
265231,
265264,
265268,
267963,
309698,
309702,
309713,
312690,
317290,
317291,
319241,
1252436,
1252437,
1252438,
1282665,
1287943,
1287944,
1287945,
1287946,
},
["Kron'mar: Karg Torturer Dies"] = {
146678,
},
["Lanzar mina de pinchos"] = {
146681,
},
["Pistola láser fijando objetivo"] = {
146683,
146684,
},
["Restart Scenario"] = {
146685,
},
["Vuelo rasante"] = {
146687,
146693,
146694,
146698,
146699,
146700,
146702,
},
["Ataque de vuelo rasante"] = {
146689,
},
["Chispa inestable"] = {
146696,
146803,
146820,
146824,
},
["Pozo sin fondo"] = {
146701,
146703,
146705,
146793,
},
["Risa descorazonadora"] = {
146707,
},
["Golpe del Vacío"] = {
146713,
146714,
153296,
153297,
236992,
282395,
282398,
282403,
282405,
282407,
282409,
282413,
282416,
282417,
282418,
282419,
285408,
285409,
285410,
285411,
285412,
285413,
285414,
285415,
285416,
285417,
285418,
292962,
292965,
293967,
293968,
293969,
418318,
418350,
1251754,
1258838,
1260207,
},
["Lanzamiento de hacha de Lokra"] = {
146723,
154411,
},
["Cosmetic - Arcane Force Shield (Yellow 5x)"] = {
146724,
},
["Kron'mar: Force-Cast Karg Torturer Dies"] = {
146730,
},
["Monument Visual"] = {
146731,
},
["Estandarte de guerra"] = {
146735,
146736,
147176,
147328,
159964,
236320,
236321,
236435,
236437,
236438,
236439,
270477,
},
["Aura de lobo del Vacío"] = {
146737,
},
["¡Asesinado por francotirador!"] = {
146743,
},
["¡Dispárame!"] = {
146745,
376167,
},
["Limpiar monumento"] = {
146746,
},
["Thunderfall: Summon Karg Rescued Actor"] = {
146749,
},
["Thunderfall: Summon Karg Guardian"] = {
146766,
},
["Llamada del triturador"] = {
146769,
146775,
146778,
146780,
},
["Thunderfall: Karg Guardian"] = {
146777,
},
["Escudo del Vacío"] = {
146789,
146790,
157425,
177268,
202455,
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
1293007,
},
["Invocar terror de las Sombras"] = {
146796,
155850,
},
["Machacador de cráneos"] = {
146797,
146848,
398749,
462686,
},
["Thunderfall: Torash Objective Complete"] = {
146800,
},
["A Curse Upon the Woods: Cosmetic Tentacles for Cursed Wolf"] = {
146813,
},
["Aura de orgullo"] = {
146817,
146818,
},
["Chispa de relámpagos"] = {
146821,
470092,
},
["Lobo maldito: Al morir o al volver al combate"] = {
146838,
},
["Ogre holding Wolf ( JP3)"] = {
146841,
},
["Cuchilla devastadora"] = {
146849,
},
["Kron'mar: Dead w/ Throwing Axe"] = {
146851,
},
["Kron'mar: See Karg Torturer Dead"] = {
146858,
},
["Tajo sangriento"] = {
146863,
147262,
147263,
147264,
147265,
184382,
465213,
1249223,
},
["Acecho de las Sombras"] = {
146864,
150470,
171126,
232060,
259632,
},
["Asalto de las Sombras"] = {
146868,
146872,
},
["Thunderfall: Summon Nerok Guardian"] = {
146871,
},
["Thunderfall: Nerok Guardian"] = {
146873,
},
["Rabia feral"] = {
146874,
273623,
286357,
286358,
1249661,
},
["Patear harina"] = {
146886,
},
["Inmaduro"] = {
146887,
},
["Invocar kunchong inmaduro"] = {
146890,
},
["Invocar kunchong hambriento"] = {
146891,
},
["Soul Shards of Summoning: Light Beam"] = {
146894,
},
["Flour Explosion"] = {
146895,
},
["Adam's Ribbon Bug"] = {
146900,
},
["Hojas con la punta envenenada"] = {
146902,
},
["Telescopio"] = {
146903,
146909,
146910,
146911,
146912,
146913,
147230,
147381,
262636,
},
["Void Wolf Death Aura"] = {
146907,
},
["Lento y constante"] = {
146908,
},
["Cosmetic - Chains v2 (Base --> Special 1)"] = {
146914,
},
["Trampa para el alma de Gul'dan"] = {
146915,
},
["See Celestials at Tree"] = {
146917,
},
["Pizca de especias"] = {
146918,
146919,
147146,
147152,
},
["Engendro"] = {
146920,
157767,
158131,
158342,
167191,
167195,
182569,
},
["Lingote de trillium equilibrado acelerado"] = {
146921,
},
["Pellejo magnífico endurecido acelerado"] = {
146923,
},
["Paño celestial acelerado"] = {
146925,
},
["Echo of Y'shaarj"] = {
146926,
},
["Montón de libros"] = {
146928,
},
["Elixir de sabiduría duradero"] = {
146929,
146939,
},
["Espuma apestosa"] = {
146940,
},
["Frostfire Ridge - Grimfrost Garrison - Wounded Ogre - JP3"] = {
146942,
},
["Ooze Spawn"] = {
146944,
146949,
147141,
147166,
},
["Revocación de la Luz"] = {
146956,
},
["Glifo de Pilar de luz"] = {
146959,
148064,
148274,
},
["Phase Three De-Transform"] = {
146966,
146967,
147608,
147893,
148806,
},
["Phase 3 De-Transform Missile"] = {
146972,
},
["Glifo del Maestro de armas"] = {
146974,
148292,
},
["Glifo de Elemental desatado"] = {
146976,
148270,
},
["Eco de Y'Shaarj: limpieza"] = {
146980,
},
["Dechados de los Klaxxi"] = {
146983,
},
["Entrar en el reino de Garrosh"] = {
146984,
146985,
},
["Phase Four Transform"] = {
146987,
},
["Instakill Ooze"] = {
146990,
},
["Llamas de Galakrond"] = {
146991,
146992,
147029,
147068,
148778,
},
["Cuchilla dentada"] = {
146995,
236975,
445492,
},
["Frostfire Ridge - Grimfrost Garrison- JP3 Summon Dead Orc - JP3"] = {
146997,
},
["Cosmetic - Chains v2 (Base --> Breath)"] = {
146998,
},
["Gul'var Chain Victim: Fel Chain to Right Foot"] = {
147001,
},
["Forjar trampa para el alma de Gul'dan"] = {
147002,
},
["Cave-in: Summon Treasure"] = {
147005,
},
["Forging the Soul Trap: Forging Gul'dan's Soul Trap 02"] = {
147006,
},
["Cave-in: Summon Spelurk"] = {
147008,
},
["Ira manifiesta"] = {
147011,
},
["Manifestación de la ira"] = {
147013,
147035,
},
["Cave-in: Summon Canh Silentsky"] = {
147016,
},
["Tesoro de Canh"] = {
147020,
},
["Corrientes de agua"] = {
147023,
147185,
147213,
149164,
197228,
219914,
219915,
415158,
431623,
},
["Desenfreno de cohete"] = {
147026,
147027,
147030,
147031,
},
["Explosión de hojas"] = {
147037,
174931,
176291,
},
["Fulgor de rabia"] = {
147038,
147588,
},
["Llamas pulsantes"] = {
147042,
147043,
370410,
437965,
},
["Invocar tumba"] = {
147044,
},
["Comunión oscura"] = {
147045,
153153,
153164,
200805,
200809,
211722,
211723,
213971,
326794,
326802,
326806,
326822,
326832,
356021,
1263416,
},
["Disparar estrella de hierro inestable"] = {
147047,
},
["Cráter de estrella de hierro"] = {
147048,
},
["Disparar estrella de hierro"] = {
147053,
},
["Cristal canto"] = {
147055,
},
["Glifo de Himnos inspirados"] = {
147065,
147072,
148278,
},
["Corrientes impetuosas"] = {
147074,
},
["Ooze Killing Trigger"] = {
147077,
},
["General Trigger 2"] = {
147081,
},
["Ráfaga de ira"] = {
147082,
},
["Residuo de sha inferior"] = {
147083,
},
["Arma enorme"] = {
147085,
147086,
},
["Choque del Vacío"] = {
147089,
165702,
1246862,
},
["Magma Totem Passive"] = {
147091,
},
["Descarga de arcilla viviente"] = {
147092,
149170,
},
["Start Siege Engineer Wing Intro"] = {
147094,
148571,
},
["Colisión de magma"] = {
147097,
147101,
151386,
151387,
200723,
200732,
217353,
217357,
241900,
241903,
241904,
247673,
247674,
337552,
},
["Centrifuge NYI"] = {
147098,
147099,
},
["Descarga de piedra"] = {
147104,
149368,
149369,
151018,
151019,
164592,
166585,
169730,
186269,
209910,
213516,
219091,
300439,
308875,
316836,
360569,
369399,
411958,
412285,
416254,
416256,
416257,
416258,
429422,
},
["Orden imperial"] = {
147106,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["Romper botella"] = {
147111,
147114,
},
["Destrucción de escudo de piedra"] = {
147112,
},
["Pilar de lava"] = {
147115,
147116,
},
["Ansia de sangre primigenia"] = {
147118,
173526,
174561,
},
["Orientar"] = {
147119,
},
["Solicitar bombardeo"] = {
147120,
},
["Ping Bottle"] = {
147121,
},
["Mini Joyatrón"] = {
147124,
},
["Invocar a Sylene"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Iniciar misión Liberar a los Lobo Gélido (JP3)"] = {
147142,
},
["Rompiendo cadena"] = {
147145,
},
["Estrella de hierro inestable"] = {
147148,
147173,
147177,
147179,
},
["Grito de Wrathion"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["Residuo purificado inferior"] = {
147155,
},
["Hambriento como un lobo"] = {
147159,
},
["Vigía de salud"] = {
147163,
},
["Why Do We Fight?"] = {
147165,
},
["See Wrathion Tantrum"] = {
147168,
},
["Olas aplastantes"] = {
147169,
186540,
186543,
228853,
228869,
302622,
302623,
417365,
1253090,
},
["Canción penetrante"] = {
147170,
},
["Playful Water Toss"] = {
147171,
},
["The Tree of New Seasons"] = {
147172,
},
["Tainted Wolf in Gul'var: Chains"] = {
147174,
},
["Teleport Player to Tree"] = {
147175,
},
["Zona de remolinos N"] = {
147178,
},
["5.4 Cooking - Noodle Cart - Noodle Time - Stand Spawn"] = {
147180,
},
["Zona de remolinos NE"] = {
147181,
},
["Zona de remolinos NO"] = {
147182,
},
["Zona de remolinos"] = {
147184,
},
["Falla de corrupción"] = {
147186,
147199,
147205,
147210,
147211,
},
["Solicitar nave de guerra"] = {
147187,
},
["Zona de remolinos SE"] = {
147189,
},
["Zona de remolinos SO"] = {
147191,
},
["Noodle Time Intro"] = {
147197,
},
["Cosmetic - Shadow Fissure (3x)"] = {
147212,
},
["Safe Passage: Summon Archmage Khadgar Outside Throm'var"] = {
147219,
},
["What Must Be Done: Play Burial Scene"] = {
147222,
},
["Libro de las Eras"] = {
147226,
},
["Sabiduría de las Eras"] = {
147227,
147228,
243877,
},
["Habilitar marco de unidad"] = {
147233,
177629,
177630,
177631,
178310,
178311,
220669,
},
["Explosión maliciosa"] = {
147235,
},
["Energía maliciosa"] = {
147236,
},
["Golpe Celeste"] = {
147277,
},
["Yelmo de la familia Golpe Celeste"] = {
147278,
},
["Resguardo espiritual"] = {
147279,
1294330,
1306737,
},
["Sabiduría perdida en el tiempo"] = {
147280,
},
["Entereza de Niuzao"] = {
147281,
264022,
264023,
440832,
440838,
},
["Sabiduría de Yu'lon"] = {
147282,
},
["Esperanza de Chi-Ji"] = {
147283,
},
["Fuerza de Xuen"] = {
147284,
195267,
},
["Sacrificio ardiente de Ordos"] = {
147285,
},
["Lanzar desafío"] = {
147286,
},
["Glóbulo de ámbar volátil"] = {
147287,
147292,
},
["Colmillos enormes"] = {
147288,
147291,
},
["Colmillo enorme"] = {
147289,
147290,
167429,
},
["Summon Fading Breath"] = {
147295,
147296,
},
["Wastes Rockworm: Submerge Aura"] = {
147298,
},
["Comsetic - Attack Unarmed w/Breath Blood Impact"] = {
147299,
},
["Sangre en frenesí"] = {
147300,
149336,
},
["Garrosh Finale - Horde"] = {
147301,
147314,
147329,
149978,
},
["Garrosh Finale - Alliance"] = {
147302,
147331,
147332,
149979,
},
["test - hw"] = {
147303,
},
["Pluma de Viento"] = {
147306,
148521,
},
["Canto sanador"] = {
147309,
},
["Disparo de lava"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["Explosión de Fulgor de gloria"] = {
147316,
149332,
},
["En una torre"] = {
147317,
},
["Ping Tong"] = {
147318,
},
["Miedo aplastante"] = {
147319,
147320,
147324,
147325,
147326,
147327,
257930,
},
["Cuadro de selección"] = {
147330,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["Salpicadura furiosa"] = {
147335,
},
["Desesperación suprema"] = {
147341,
147342,
},
["Carga de eternidad"] = {
147343,
},
["Lluvia de cerveza apestosa"] = {
147346,
147347,
147348,
},
["Agua corrupta"] = {
147351,
},
["Agilidad intemporal"] = {
147355,
},
["Ping Tong 02"] = {
147356,
},
["Intelecto intemporal"] = {
147357,
},
["Transformación de glifo de elemental de agua"] = {
147358,
},
["Fuerza intemporal"] = {
147359,
},
["Volcar bandeja"] = {
147360,
},
["Aguante intemporal"] = {
147361,
},
["Reverse Mirror Image Aura"] = {
147366,
},
["Maestro de armas"] = {
147367,
148114,
193536,
193537,
},
["Pelaje de hierro"] = {
147368,
},
["Cosmetic - Tiger Cloak"] = {
147375,
},
["Cosmetic - Crane Cloak"] = {
147376,
},
["Cosmetic - Dragon Cloak"] = {
147377,
},
["Cosmetic - Ox Cloak"] = {
147378,
},
["Debilitación"] = {
147383,
172140,
},
["Falla en derrumbe"] = {
147388,
210688,
210750,
306987,
},
["[UNUSED]Dummy to Threat List (Only on Player) - ELM"] = {
147397,
},
["[UNUSED]Cursed Stones: Summon Tainted Worgs"] = {
147399,
},
["Bocado"] = {
147400,
346861,
},
["Elixir de espíritus deambulantes"] = {
147402,
147403,
147405,
147406,
147407,
147409,
147410,
147411,
147412,
},
["Gloria de los naaru"] = {
147414,
147428,
147432,
147443,
147491,
147504,
149805,
},
["Uno con la Naturaleza"] = {
147420,
},
["Crear yelmo de clase"] = {
147433,
147434,
147435,
},
["[UNUSED]Cursed Stones: Western Fel Stone Destroyed"] = {
147436,
},
["Sangre de Y'Shaarj"] = {
147437,
147554,
},
["Descarga de fuego espiritual"] = {
147446,
},
["Golpe de bala"] = {
147447,
261823,
},
["Golpe de llamas espirituales"] = {
147448,
},
["The Crumble Bundle"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["Golpe de llama de jade"] = {
147456,
},
["[UNUSED]Cursed Stones: Central Fel Stone Dummy to Rory"] = {
147460,
},
["[UNUSED]Cursed Stones: Eastern Fel Stone Dummy to Rory"] = {
147461,
},
["[UNUSED]Cursed Stones: Summon Eye of Stormhaven"] = {
147462,
},
["Aggro Radius Marker"] = {
147466,
},
["Shrouding Stones: Shrouding Stone Destroyed - Southern"] = {
147474,
},
["Rocío de mañana eterna"] = {
147476,
147482,
},
["Cuchilla derribagigantes"] = {
147477,
},
["Gul'var Chain Victim: Fel Chain to Left Hand"] = {
147480,
},
["Healing Rain Visual"] = {
147490,
383343,
383345,
},
["Vacío fantasmal"] = {
147495,
},
["Prueba superada"] = {
147499,
207918,
},
["[UNUSED]Cursed Stones: Rory Stun Self while Working - Central"] = {
147505,
},
["Confalón de batalla Lobo Gélido"] = {
147507,
148884,
},
["[UNUSED]Cursed Stones: Rory Stun Self while Working - Eastern"] = {
147508,
},
["Voltereta"] = {
147518,
363966,
364069,
},
["Torrente de magma"] = {
147524,
147755,
147774,
154932,
154938,
155402,
155847,
155849,
155852,
155890,
},
["Carga de profundidad"] = {
147529,
147594,
147599,
182706,
182707,
182708,
182709,
207002,
207003,
207040,
289036,
309021,
},
["Colmillo de goren"] = {
147530,
},
["Teletransportar cadáver"] = {
147534,
147536,
340847,
345378,
},
["Invocar a vindicador Erryl"] = {
147548,
},
["Ataduras de la Tierra"] = {
147549,
},
["Probar cañón antiaéreo"] = {
147550,
},
["Vomitar"] = {
147551,
148252,
156411,
260200,
287030,
},
["Tocado por Y'Shaarj"] = {
147553,
},
["Gran cólera"] = {
147562,
},
["Adoración del sol"] = {
147565,
},
["Invocar sangre de Y'Shaarj"] = {
147566,
147567,
},
["Golpe derribador"] = {
147580,
},
["Ping Self 02"] = {
147593,
},
["Cuervo tormentoso"] = {
147595,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
},
["Abrir alijo de armaduras"] = {
147597,
148099,
148103,
148104,
},
["Faltriquera de monedas intemporales"] = {
147598,
},
["Gorila"] = {
147602,
243596,
244202,
446434,
1218468,
1219499,
1254486,
},
["Abriendo tesoro hundido"] = {
147604,
},
["Bola de demolición"] = {
147606,
147607,
147609,
147662,
147906,
147952,
148143,
148144,
148145,
180867,
215569,
215570,
432457,
1213845,
1213848,
},
["Deflagración de Fulgor de rabia"] = {
147611,
},
["Cañón de arpón improvisado"] = {
147612,
},
["Correr apestar"] = {
147614,
147615,
},
["Mod Damage Done -90%"] = {
147617,
},
["Poder congelado"] = {
147620,
192055,
287459,
321992,
},
["Timer Visual - 30"] = {
147621,
},
["Timer Visual - 25"] = {
147622,
},
["Timer Visual - 20"] = {
147623,
},
["Timer Visual - 16"] = {
147624,
},
["Placa de presión"] = {
147626,
147639,
193274,
197157,
},
["¡Groaaaarrr!"] = {
147628,
},
["Trofeo de matagigantes"] = {
147630,
147750,
147751,
147753,
},
["Escafandra maldita"] = {
147636,
},
["Cebaíra de ogro"] = {
147637,
147663,
},
["Torbellino segador"] = {
147642,
},
["Yelmo de bisoño maldito"] = {
147643,
},
["Flagelo desgarrador"] = {
147646,
158453,
244835,
251794,
340619,
373947,
},
["Trabazón de Y'Shaarj"] = {
147647,
147648,
},
["Salto defensivo"] = {
147650,
218953,
},
["Flagelo superior"] = {
147652,
147653,
174776,
},
["Piel tóxica"] = {
147654,
},
["Toxina de rana tragona"] = {
147655,
147656,
},
["Cristal de arkonita activado"] = {
147660,
},
["Gul'var Chain Victim: Fel Chain to Left Foot"] = {
147664,
},
["Cosmetic - Chains (Base to Right Foot)"] = {
147667,
},
["Vignette - Ancient Ancestor Master"] = {
147668,
},
["Vignette - Ancient Ancestor - Send Event"] = {
147670,
},
["Cosmetic - Chains (Base to Wrist)"] = {
147671,
},
["Gul'var Chain Victim: Fel Chain to Right Hand"] = {
147675,
},
["Abrazo de la eternidad"] = {
147676,
147677,
147678,
147686,
147687,
},
["[UNUSED]Cursed Stones: Quest Complete"] = {
147679,
},
["Palanca de emergencia bloqueada"] = {
147680,
},
["Juramento de curatela"] = {
147682,
},
["Escudo defensivo"] = {
147689,
201319,
},
["Palanca de emergencia desbloqueada"] = {
147692,
150866,
},
["[UNUSED]Gul'dan's Lieutenants: Quest Accept Master"] = {
147693,
},
["[UNUSED]Gul'dan's Lieutenants: Cancel Cordana Felsong Maintain Summon Aura"] = {
147695,
},
["Teletransporte de activador de área"] = {
147700,
248409,
248410,
},
["Cuchilla llameante"] = {
147702,
},
["Carga ígnea"] = {
147704,
157347,
157402,
175377,
},
["Lluvia de ranas"] = {
147709,
147745,
269688,
269689,
1257155,
1257156,
1257158,
1257160,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["Maldición de veneno"] = {
147711,
},
["Ira de llama negra"] = {
147717,
},
["Legendary Music 1"] = {
147718,
},
["Legendary Music 2"] = {
147719,
},
["Legendary Music 3"] = {
147721,
},
["Llamas en caída"] = {
147723,
147724,
147725,
147726,
},
["Abdominales"] = {
147727,
},
["Cabeza de escamagrana cortada"] = {
147728,
},
["Test Beam 2"] = {
147729,
},
["Jeremy's Test Spell Five"] = {
147730,
},
["Estigma de Escarcha"] = {
147732,
295576,
295577,
},
["Explosión de Energía maliciosa"] = {
147733,
},
["[UNUSED]Stopping Kil'jaeden: Skull of Mannoroth Visual"] = {
147734,
},
["Piedra de recuerdos"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
435389,
435792,
},
["Poder de Y'Shaarj ligado"] = {
147754,
},
["Cosmetic - Legendary Cloak Effect"] = {
147761,
},
["Cloak Reveal - Nuizhao"] = {
147764,
},
["Cloak Reveal - Chiji"] = {
147766,
},
["Cloak Reveal - Yulon"] = {
147768,
},
["Cloak Reveal"] = {
147771,
},
["Break the Circle: Task Launcher"] = {
147773,
},
["Glifo del Sha"] = {
147776,
148276,
},
["Rápidos intemporales"] = {
147782,
147802,
147806,
147809,
147920,
147936,
147937,
147938,
147939,
147940,
147941,
147942,
147944,
147945,
},
["Glifo de Raptores espirituales"] = {
147783,
148281,
},
["Glifo de Ancestros persistentes"] = {
147784,
148282,
},
["See Wrathion's Flunkies in Tavern"] = {
147793,
},
["See Wrathion's Looted Hoard in Tavern"] = {
147795,
},
["Dummy Trap Spell"] = {
147796,
},
["Estado helado"] = {
147801,
},
["Nube turbia"] = {
147805,
147807,
},
["Bloqueo temporal"] = {
147813,
147841,
203957,
232636,
375500,
375604,
375616,
417866,
419163,
424609,
},
["Activando"] = {
147814,
158367,
163966,
170517,
170734,
179491,
179537,
192644,
203356,
207281,
207791,
207792,
220037,
229027,
229032,
229813,
234165,
234869,
235221,
236325,
240423,
243531,
243533,
243534,
245358,
245757,
246792,
246843,
250718,
251359,
253052,
256667,
260036,
263971,
266245,
266252,
266253,
266256,
266257,
271301,
276857,
277995,
291222,
291368,
292385,
292581,
292633,
292636,
292958,
296627,
296687,
301073,
302513,
302624,
306020,
308315,
308707,
308964,
309460,
312743,
313352,
313387,
313389,
315131,
315622,
315633,
324649,
325341,
327895,
327912,
334267,
341317,
341330,
341392,
343768,
344627,
344632,
346385,
346386,
346395,
349332,
351059,
351313,
351760,
355419,
355676,
359228,
359244,
359930,
360910,
361753,
362219,
362525,
368633,
368777,
369524,
370576,
374417,
374591,
374913,
376735,
383510,
383526,
383893,
383894,
384448,
386198,
389353,
390961,
392577,
398709,
400982,
401363,
401475,
411397,
429955,
432034,
432094,
434044,
441376,
443459,
446145,
461425,
464046,
470918,
1219620,
1223730,
1224803,
1224806,
1224807,
1227524,
1230146,
1230147,
1230150,
1230154,
1239563,
1239586,
1239588,
1239591,
1239592,
1239625,
1239626,
1239627,
1239628,
1239633,
1240767,
1240768,
1247655,
1249106,
1250409,
1250416,
1253199,
1276940,
1281880,
1281881,
1281882,
1286596,
1288951,
1289427,
1297586,
1310572,
},
["Pulverizador de avancarga"] = {
147823,
147824,
147825,
147830,
},
["Flor de tormenta"] = {
147827,
147828,
147829,
},
["Atacar a Thrall"] = {
147831,
},
["Asfixia acuática"] = {
147834,
},
["Burn Frostwolf Bodies (Self)"] = {
147835,
},
["Fauce Efusiva"] = {
147843,
147844,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["Bomba de adrenalina"] = {
147868,
147871,
147876,
147877,
},
["The Master of Disguise: Hat 2"] = {
147869,
},
["The Master of Disguise: Hat 3"] = {
147870,
149364,
},
["The Master of Disguise: Hat 4"] = {
147872,
},
["The Master of Disguise: Hat 5"] = {
147873,
},
["Al rojo blanco"] = {
147885,
},
["End Area Aura"] = {
147890,
},
["Atacar a Garrosh"] = {
147892,
},
["Descarga de rubí"] = {
147896,
},
["La bomba más compleja del mundo"] = {
147897,
147916,
},
["Glifo de Relevo de apariencias"] = {
147898,
},
["Defender de Thrall"] = {
147899,
},
["Transformación de raptor"] = {
147908,
224845,
},
["Visual de ancestro"] = {
147943,
},
["Wrecking Ball Visual"] = {
147946,
},
["Esqueleto"] = {
147963,
306811,
306813,
},
["Elemental desatado"] = {
147970,
},
["Evaporación"] = {
147971,
},
["Pilar de luz"] = {
147974,
},
["Frenesí vampírico"] = {
147977,
147978,
147980,
147981,
},
["Desaparición de espíritu felino"] = {
147982,
},
["Runa de ascendencia"] = {
147983,
},
["Reloj de bronce curioso"] = {
147985,
147988,
},
["Tirar de palanca"] = {
147986,
195273,
353090,
},
["Disturbios"] = {
147989,
},
["Disparo de rifle"] = {
147990,
148309,
153974,
159085,
170121,
174412,
},
["Disparo múltiple"] = {
147991,
},
["La sala está descontenta"] = {
147992,
},
["La sala está menos descontenta"] = {
147993,
},
["Matar carceleros"] = {
147994,
},
["Interrumpir canalización"] = {
147995,
},
["Conjurar gólem de bengala del Núcleo"] = {
148001,
},
["Piroexplosión superior"] = {
148002,
203286,
255998,
295231,
450421,
},
["Golpe llameante"] = {
148003,
166902,
166926,
166927,
403443,
403450,
435148,
435165,
456275,
},
["Conjurar fogón eterno"] = {
148004,
},
["Fuego del fogón"] = {
148005,
},
["Garra de dragón"] = {
148025,
},
["Invocar barco aterrador Vazuvius"] = {
148026,
},
["Carga de albatros"] = {
148027,
},
["Albatross Ride Trigger"] = {
148028,
},
["Graznido perforador"] = {
148029,
236594,
260409,
265534,
},
["Barrera de fe"] = {
148039,
388536,
395180,
},
["Sacred Shield Overridde (Holy)"] = {
148040,
},
["Broma"] = {
148041,
148042,
188368,
},
["Duendecillo Hojaniza"] = {
148046,
},
["Cría de grulla azur"] = {
148047,
},
["Bombita Mechanegra"] = {
148049,
},
["Chiribita rubí"] = {
148050,
},
["Parrandero de achicoria"] = {
148051,
},
["Prole de víboris mortal"] = {
148052,
},
["Sujetando una rata"] = {
148057,
},
["Brote de Y'Shaarj"] = {
148058,
},
["Brote de sha pegajoso"] = {
148059,
},
["Bailarín de niebla jade"] = {
148060,
},
["Kovok"] = {
148061,
},
["Llama agorera"] = {
148062,
148551,
},
["Elemental de cerveza apestosa"] = {
148063,
},
["Polillita avispera"] = {
148065,
},
["Cangrejo pinzaespina"] = {
148066,
},
["Ranita tragona"] = {
148067,
},
["Polillita Alaniza"] = {
148068,
},
["Polillita flamígera"] = {
148069,
},
["Malnutrido"] = {
148072,
},
["Himnos inspirados"] = {
148074,
},
["Tumba maldita"] = {
148078,
},
["Raptores espirituales"] = {
148079,
},
["Ancestros persistentes"] = {
148080,
},
["Rocío sanador"] = {
148085,
},
["Pirata fantasma esquelético"] = {
148086,
},
["Cadena de lobato"] = {
148089,
},
["Summon Genest Visual"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["Familiar elemental"] = {
148098,
148101,
},
["Ogro que lleva unos troncos"] = {
148102,
},
["Invocar familiar elemental"] = {
148118,
},
["Fuerza de la torre"] = {
148119,
148120,
148207,
},
["Cosmetic - Chains (Base to Right Hand)"] = {
148123,
},
["Cosmetic - Chains (Base to Left Hand)"] = {
148124,
},
["Finding Your Center: Quest Abandon"] = {
148125,
},
["The Golden Dream: Summon Outro Bunny"] = {
148126,
},
["Con hacha"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["Flagelo aplastante"] = {
148133,
},
["Skybox"] = {
148137,
310302,
337389,
},
["Paso de las Sombras envenenado"] = {
148141,
},
["Ashwing Moth Visual (DNT)"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["Salva de cañón"] = {
148159,
},
["Extrusión de lava"] = {
148160,
148161,
207296,
207298,
},
["Esencia de la grulla persistente"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["Ojos de calavera"] = {
148167,
},
["Descarga de escoria"] = {
148169,
207315,
},
["Pirata fantasma"] = {
148170,
},
["Cosmetic - HoldRifle and Shoot"] = {
148179,
},
["Trial End Kill Credit"] = {
148180,
},
["Phase Three De-Transform 4"] = {
148185,
},
["Stormsea Landing - Pet Caller"] = {
148189,
},
["Cancelar taxi"] = {
148194,
},
["Karabor Scene - Elekk Stampede 01"] = {
148195,
},
["\"Caballero gentil\""] = {
148206,
},
["Ordon Cosmetic Aura"] = {
148209,
},
["Orco que lleva un cajón"] = {
148210,
},
["Karabor Scene - Draenei Attack Tank 02"] = {
148216,
},
["Karabor Scene - Draenei Attack Tank 03"] = {
148217,
},
["Karabor Scene - Elekk Stampede 02"] = {
148218,
},
["Karabor Scene - Elekk Stampede 03"] = {
148219,
},
["Karabor Scene - Simple Plume Explosion 01"] = {
148220,
},
["Karabor Scene - Simple Plume Explosion 02"] = {
148221,
},
["Karabor Scene - Simple Plume Explosion 03"] = {
148222,
},
["Karabor Scene - Simple Plume Explosion 04"] = {
148223,
},
["Karabor Scene - Simple Plume Explosion 05"] = {
148224,
},
["Karabor Scene - Simple Plume Explosion 06"] = {
148226,
},
["Karabor Scene - Simple Plume Explosion 07"] = {
148227,
},
["Karabor Scene - Simple Plume Explosion 08"] = {
148228,
},
["Karabor Scene - Simple Plume Explosion 09"] = {
148229,
},
["Karabor Scene - Simple Plume Explosion 10"] = {
148230,
},
["Flechas profanadas"] = {
148231,
148239,
},
["Lanzar cajón"] = {
148236,
148237,
148358,
152169,
163691,
163697,
171193,
171569,
171570,
175435,
183459,
183460,
183464,
211959,
221293,
240088,
286786,
1259129,
},
["Consumir queasina de ogro"] = {
148238,
},
["\"Princesita\""] = {
148244,
},
["\"Pirata aterrador\""] = {
148245,
},
["Gran lazo rosa"] = {
148246,
},
["Equipo eficaz"] = {
148248,
148249,
},
["¡Llora que te llora!"] = {
148251,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["Event - AO - Big Jump Aura"] = {
148306,
},
["Tunda"] = {
148313,
148315,
151788,
151789,
151791,
253712,
},
["Ordos Bonus Loot"] = {
148314,
151559,
},
["Ordos Bonus"] = {
148316,
},
["Celestials Bonus"] = {
148317,
},
["Celestials Push Loot"] = {
148318,
},
["Base de cadenas de Lokra"] = {
148319,
},
["Celestials Bonus Loot"] = {
148320,
},
["Big Jump UNUSED"] = {
148335,
},
["Megacaracol contra Gigantosaurio"] = {
148348,
148353,
148355,
},
["Castigar al esclavo"] = {
148349,
},
["Fuego de draco"] = {
148351,
148352,
148560,
},
["Orco que lleva una roca"] = {
148357,
},
["Cosmetic - Druid Morph w/ Cast"] = {
148360,
},
["Máscara de la ira"] = {
148361,
},
["Cosmetic Missile"] = {
148364,
160886,
},
["Máscara de la duda"] = {
148365,
},
["Máscara del miedo"] = {
148366,
270455,
270456,
},
["Máscara del odio"] = {
148367,
},
["Máscara de la violencia"] = {
148368,
},
["Defensor celestial"] = {
148369,
149228,
149229,
},
["Técnica Atracavientos"] = {
148370,
148371,
},
["Majara"] = {
148373,
},
["Battle Pet - Bonkers"] = {
148374,
},
["Hemorragia brutal"] = {
148375,
},
["Incensario de agonía eterna"] = {
148385,
},
["Ceniza negra"] = {
148386,
},
["Juramento de celador de llamas"] = {
148387,
},
["Ceniza blanca"] = {
148388,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["Matanza premeditada"] = {
148391,
148397,
148423,
148426,
},
["Engendro de Galakras"] = {
148392,
},
["Lobo de guerra Kor'kron"] = {
148396,
},
["Censura de agonía eterna"] = {
148398,
},
["The Master of Disguise: Chest 1"] = {
148401,
},
["The Master of Disguise: Chest 2"] = {
148402,
},
["The Master of Disguise: Chest 3"] = {
148403,
},
["Camp Pack"] = {
148404,
},
["The Master of Disguise: Chest 4"] = {
148405,
},
["The Master of Disguise: Chest 5"] = {
148406,
},
["The Master of Disguise: Legs 1"] = {
148407,
},
["The Master of Disguise: Legs 2"] = {
148408,
},
["The Master of Disguise: Legs 3"] = {
148409,
},
["The Master of Disguise: Legs 4"] = {
148410,
},
["The Master of Disguise: Legs 5"] = {
148411,
},
["Summon Master of Disguise Vehicle: Head"] = {
148412,
},
["Frostfire Ridge - Grimfrost - Summon wolf"] = {
148413,
},
["Ayudar"] = {
148414,
260693,
322064,
342888,
343954,
350208,
351499,
352978,
361223,
377375,
410174,
410175,
430254,
430626,
449764,
1224314,
},
["Abandonar grupo"] = {
148416,
},
["Gigante Kor'kron"] = {
148417,
},
["Siguiente sombrero"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["Siguiente pechera"] = {
148421,
},
["Siguientes pantalones"] = {
148422,
},
["Iniciar la defensa de Karabor"] = {
148425,
160532,
},
["Espinete vengativo"] = {
148427,
},
["Bestia mushan de pellejo de ceniza"] = {
148428,
},
["Juramento de vigía del fuego"] = {
148429,
},
["Portal Effect: Garrosh Raid Exit"] = {
148431,
},
["Start Siege Engineer Wing Intro Teleport"] = {
148432,
},
["Cosmetic - Seamus Goldenkicks Portal Cast"] = {
148433,
},
["The Master of Disguise: Exit Vehicle"] = {
148434,
},
["Fin de juego"] = {
148441,
177634,
},
["Invocar aulladores del Vacío"] = {
148442,
154001,
},
["Arma de arcilla viviente"] = {
148443,
148444,
},
["Llevar roca"] = {
148445,
149867,
344657,
},
["Vientos del tiempo"] = {
148446,
148447,
},
["Maestría alquímica"] = {
148448,
148451,
148456,
},
["The Master of Disguise: Credit"] = {
148454,
},
["Iron Juggernaut Death"] = {
148459,
},
["Abrazo obsidiano"] = {
148461,
},
["Alma enfurecida"] = {
148463,
},
["Invocar a elemental de escoria"] = {
148464,
},
["Slag Elemental Spawn"] = {
148465,
},
["Dragón nimbo de ónice tronador"] = {
148476,
},
["Generic - Scale NPC by 133%"] = {
148486,
},
["Saurfang RP Event"] = {
148492,
},
["Saurfang RP Axe"] = {
148498,
},
["Armadura devastada"] = {
148510,
},
["Puño de arrabio"] = {
148517,
148518,
},
["Niebla de jade"] = {
148523,
240761,
},
["Hierba con resplandor tenue"] = {
148525,
},
["Seda pegajosa"] = {
148526,
1226913,
1226915,
1227035,
1227036,
1231692,
},
["Cría de plaga de Gu'chi"] = {
148527,
},
["Caparazón del hundidor"] = {
148528,
},
["Rima del marinero perdido en el tiempo"] = {
148529,
},
["Espinete armonioso"] = {
148530,
},
["Activador de tierra"] = {
148531,
148532,
},
["Palabra de arrabio de Ordos"] = {
148533,
},
["Campanilla de muerte Ordon"] = {
148534,
148535,
148536,
},
["Llama caída"] = {
148537,
},
["Dagas de llama negra"] = {
148538,
},
["Tormenta de cenizas"] = {
148542,
148545,
422142,
},
["Piedra de lluvia"] = {
148547,
},
["Piedra de ventisca"] = {
148548,
},
["Piedra cinérea"] = {
148549,
},
["Piedra de ocaso"] = {
148550,
},
["Espíritu Fuego de Jade"] = {
148552,
},
["Fogón eterno"] = {
148553,
},
["Esporas extrañas"] = {
148554,
},
["Golden Moss Effect 3"] = {
148555,
},
["Golden Moss Effect 2"] = {
148556,
},
["Golden Moss Effect"] = {
148557,
},
["Musgo de oro"] = {
148558,
},
["Golden Moss Effect 4"] = {
148559,
},
["Grog espectral"] = {
148563,
148564,
148565,
},
["Remove Saurfang RP Axe"] = {
148566,
},
["Pequeño ayudante podrido"] = {
148567,
},
["Explosión trituradora"] = {
148572,
148575,
148576,
},
["Sonido de pulso"] = {
148574,
148591,
},
["Utilizando controlador de volador"] = {
148577,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["Ataque con cohete"] = {
148581,
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Tempestad de jade"] = {
148582,
148583,
},
["Espumas apestosas"] = {
148584,
148585,
148586,
},
["Mutación defectuosa"] = {
148587,
148589,
},
["Retirar pequeño ayudante podrido"] = {
148588,
},
["Kovok Swarm [REPLACE]"] = {
148592,
},
["Going Undercover: Force Reaction"] = {
148593,
150454,
},
["Abriendo cajón triturador"] = {
148595,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Invocar tripulación del Percebe"] = {
148597,
},
["Enjambre kovok"] = {
148598,
},
["Barnacle Crew Despawn"] = {
148599,
},
["Disfraz de orco Sombraluna"] = {
148600,
148601,
150455,
150456,
},
["Invocar lobo del Vacío"] = {
148602,
159125,
159138,
178707,
},
["Aura de martillo"] = {
148603,
},
["Cabalgamos por venganza"] = {
148604,
},
["Este martillo"] = {
148606,
148802,
},
["Montar sobre trilladora"] = {
148607,
149284,
},
["Ese martillo"] = {
148609,
148800,
},
["El quinto martillo"] = {
148613,
148757,
148758,
148759,
290485,
290486,
290488,
290489,
},
["Entregar el informe de Thurg"] = {
148614,
},
["Start Corrupted Vale Intro"] = {
148615,
},
["Melee Controller"] = {
148617,
},
["Dragón nimbo de Gladiador tiránico"] = {
148618,
},
["Dragón nimbo de Gladiador severo"] = {
148619,
},
["Dragón nimbo de Gladiador orgulloso"] = {
148620,
},
["Corrupted Vale Cutscene Phase"] = {
148621,
},
["Corrupted Vale Return to Normal Phase"] = {
148622,
},
["Núcleo cauterizador"] = {
148623,
},
["Usar núcleo"] = {
148624,
},
["Mushan de pellejo de ceniza furioso"] = {
148626,
},
["Señal de advertencia"] = {
148627,
148628,
148629,
148630,
148631,
148632,
148633,
148634,
148635,
148636,
148637,
148638,
148639,
148640,
148641,
148642,
148643,
148644,
148645,
148646,
148647,
176430,
176431,
176432,
176433,
176434,
176435,
176436,
176437,
},
["Karabor Scene - Karabor Prep"] = {
148657,
},
["\"Que comience la cacería\" - Pre-quest Flavor Spawns"] = {
148658,
},
["Mensajero de Sombraluna"] = {
148659,
},
["Agarrar martillos"] = {
148661,
},
["Hammer Hold Aura"] = {
148662,
148666,
148667,
148668,
148669,
148670,
148671,
148672,
148673,
},
["Summon Leifling Guardian (Jp3)"] = {
148665,
},
["Hammer Hold Right"] = {
148674,
148675,
},
["Lanzar lejos los martillos"] = {
148679,
148680,
148682,
148689,
148690,
148691,
148711,
148712,
148713,
},
["Farolillo volador"] = {
148684,
},
["We Ride For Vengeance: Begin Intro - Timer"] = {
148686,
},
["We Ride For Vengeance: Begin Intro - Event"] = {
148687,
},
["Invocar a Kuruna"] = {
148692,
148716,
},
["Flamering Moth Visual (DNT)"] = {
148693,
},
["Skywisp Moth Visual (DNT)"] = {
148694,
},
["Iron Horde Event: Summon Vorka"] = {
148695,
},
["Iron Horde Event: Summon Iron Horde 1"] = {
148696,
},
["Iron Horde Event: Summon Iron Horde 2"] = {
148697,
},
["Iron Horde Event: Summon Iron Horde 3"] = {
148698,
},
["Iron Horde Event: Summon Iron Horde 4"] = {
148699,
},
["Iron Horde Event: Forcecast Summon Vorka"] = {
148706,
},
["Kill Blackrock Iron Horde Forces: Task Launcher"] = {
148709,
},
["Destroy Iron Horde Banners: Task Launcher"] = {
148710,
},
["Lanzar pedrusco"] = {
148717,
148751,
148752,
148753,
148767,
149042,
149043,
149451,
149831,
167719,
167723,
168270,
168279,
218588,
220160,
220524,
226228,
232232,
232233,
240018,
244890,
244893,
244988,
244989,
269793,
269794,
279436,
279437,
282679,
282680,
282815,
282816,
287705,
288095,
288278,
310768,
323336,
383232,
383233,
403283,
406669,
407131,
409706,
409846,
412416,
412418,
412475,
412477,
412589,
422796,
},
["Foso de fuego"] = {
148718,
},
["Llamar la atención: Cadena de celador de Cordana Cantovil"] = {
148719,
},
["Invocar maestro cervecero espectral"] = {
148732,
},
["Invocar viajero del viento espectral"] = {
148733,
},
["Invocar tejedor de niebla espectral"] = {
148734,
},
["[UNUSED]Cursed Stones: Summon Ragelord"] = {
148735,
},
["[UNUSED]Cursed Stones: Summon Sister of Misery"] = {
148737,
},
["[UNUSED]Cursed Stones: Summon Sisters of Misery"] = {
148738,
},
["Crear collarín"] = {
148740,
},
["Ventaja numérica"] = {
148741,
148750,
148795,
271546,
271547,
271548,
271550,
324872,
369606,
369608,
369609,
424626,
424627,
424628,
},
["Crear bibelot"] = {
148746,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["Nube de feromonas"] = {
148760,
148762,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["Ayudar a Kuruna"] = {
148771,
},
["Parapente dorado"] = {
148773,
},
["Relay Close Pipe Handler"] = {
148779,
},
["Ping Kuruna - Journal 1"] = {
148782,
},
["Ping Kuruna - Journal 2"] = {
148783,
},
["Ping Kuruna - Journal 3"] = {
148784,
},
["Base de torreta trilladora"] = {
148788,
},
["Area RAF"] = {
148790,
},
["Cadena de cocina"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["Cadena de asientos"] = {
148793,
},
["Cadena de entrega"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["Cuerno de guerra"] = {
148797,
157965,
170909,
178385,
},
["Lava explosiva"] = {
148798,
151579,
305143,
},
["Grilletes profanos"] = {
148799,
326618,
},
["Orc Aggro Trigger"] = {
148801,
},
["33% salud"] = {
148808,
},
["Cuadrar (bonus de cadena)"] = {
148809,
},
["Ola de choque enorme"] = {
148810,
148815,
314191,
314193,
340134,
},
["Timer Visual - 40"] = {
148811,
},
["Timer Visual - 12"] = {
148812,
},
["Timer Visual - 37.5"] = {
148813,
},
["Timer Visual - 50"] = {
148814,
},
["Vínculo de las Sombras"] = {
148816,
172181,
197396,
197400,
423972,
424931,
424946,
424947,
429906,
},
["Cadenas de las Sombras"] = {
148820,
148821,
158714,
158721,
175292,
},
["Error de visualización del objeto"] = {
148822,
},
["Penalización (comida pasada)"] = {
148830,
},
["Big Leap (Front)"] = {
148832,
},
["Shadowmoon Valley - Foreling Forest - Evil Phlox Switch dummy - Jp3"] = {
148833,
},
["Summon Evil  Leifling Guardian (Jp3)"] = {
148834,
},
["Penalización"] = {
148835,
},
["Lanzas nuevas"] = {
148836,
},
["Piedra lunar"] = {
148843,
},
["Brebaje festivo de Chen"] = {
148846,
},
["Shadowmoon - Foreling Forest - Summon Captured Critter (Jp3)"] = {
148850,
},
["[UNUSED]Stopping Kil'jaeden: Kil'jaeden's Portal"] = {
148851,
},
["Ner'zhul Event 1"] = {
148853,
},
["Skull Banner TEST"] = {
148854,
},
["Stormlash Totem TEST"] = {
148856,
},
["Aparición sombría"] = {
148859,
341263,
405746,
413231,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Cosmetic - Chains (Base to Spell Right Hand)"] = {
148865,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Cosmetic - Chains (Base to Spell Left Hand)"] = {
148867,
},
["Torreta trilladora destruida"] = {
148881,
},
["Cubo de manzanas"] = {
148885,
148886,
302192,
},
["Tormenta punzante"] = {
148888,
148889,
148890,
148891,
},
["Utilizar"] = {
148892,
457472,
},
["Chispas"] = {
148893,
219574,
284432,
322812,
1237894,
1265002,
1265659,
1265660,
1265661,
1265662,
1265663,
1265664,
1265665,
1265666,
},
["Telescope Scene"] = {
148894,
},
["Visiones extravagantes"] = {
148897,
},
["Tenaz"] = {
148899,
},
["Descargarrocas"] = {
148900,
148902,
148929,
149061,
},
["Paseo en descargarrocas"] = {
148905,
},
["Poder tóxico"] = {
148906,
1292200,
1298955,
},
["Marca de salvación"] = {
148908,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Poder reconfortante"] = {
148911,
},
["[UNUSED]Stopping Kil'jaeden: Fel Flame Area Trigger"] = {
148913,
},
["Delayed Pipe Rejection Jump"] = {
148920,
},
["Control de trilladora"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["[UNUSED]Get Over Here!"] = {
148925,
},
["3 cargas"] = {
148927,
},
["Boulderbolt Visual"] = {
148928,
},
["Shanna Death Visual"] = {
148930,
},
["Flag Finale Tracking Quest"] = {
148931,
},
["Sangre potenciadora"] = {
148938,
148940,
},
["Metralla de trilladora"] = {
148941,
},
["Rayo congelador"] = {
148942,
},
["Shadowmoon Valley - Foreling Forest - Use Standing JP3"] = {
148946,
},
["5.4 Tradeskills - Cooking - Noodle Cart - Vendor Chef Apparel"] = {
148947,
},
["Clone Me! - No Weapons"] = {
148948,
149716,
},
["Protección vil"] = {
148951,
183514,
208775,
210762,
229336,
250555,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["Beber brebaje pandaren"] = {
148961,
305428,
},
["Explosión de puerta"] = {
148964,
},
["Tractor to Dest"] = {
148973,
},
["Vínculo impío"] = {
148974,
149189,
},
["Inmunidad ante el peligro"] = {
148975,
},
["Coraje"] = {
148980,
148982,
148983,
345743,
},
["Matriz defensiva potenciada"] = {
148990,
},
["Fe"] = {
148991,
148992,
148994,
},
["Summon Distraction Dummy NE"] = {
148993,
},
["Beber brebaje amargo"] = {
148995,
},
["Beber brebaje de Cerveza de Trueno"] = {
148996,
},
["Beber brebaje de Unga"] = {
148997,
},
["Brebaje del mono marchoso"] = {
148999,
},
["Beber brebaje del mono marchoso"] = {
149000,
305441,
},
["Trampa de raíces enredadoras"] = {
149001,
},
["Esperanza"] = {
149002,
149003,
149004,
183604,
183608,
1259994,
},
["Safe Passage: Summon Cordana Felsong in the Northern Wastes"] = {
149005,
},
["Beber brebaje relámpago"] = {
149006,
},
["Liberar alimaña"] = {
149007,
},
["Beber brebaje de Verdemar"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["Coraje consumido"] = {
149011,
},
["Beber brebaje de ámbar"] = {
149012,
},
["Danger Detector Jump"] = {
149013,
},
["Medium Leap (Front)"] = {
149015,
},
["Carrerilla del peligro"] = {
149018,
149496,
},
["Invocar alimaña compañera"] = {
149019,
},
["P.E.D.O. de dragón"] = {
149023,
},
["Beber brebaje llameante"] = {
149024,
},
["Corrupción etérea"] = {
149027,
149031,
1289867,
},
["[UNUSED]Stopping Kil'jaeden: AoD (1) Cover"] = {
149029,
},
["Danger Detector Jump (in water)"] = {
149030,
},
["Esperanza consumida"] = {
149032,
},
["Fe consumida"] = {
149033,
},
["Invocar corazón de Fernus"] = {
149036,
149073,
},
["Té con tapioca"] = {
149037,
},
["[UNUSED]Stopping Kil'jaeden: Throw Moonwater Barrel"] = {
149046,
},
["Launch Quest Collect Moonstones (JP3)"] = {
149048,
},
["[UNUSED]Stopping Kil'jaeden: Barrel Visual Aura"] = {
149052,
},
["Marker 1"] = {
149057,
},
["Fallo de descargarrocas"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["Carrera cancelada"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["Ataque Shadopan"] = {
149070,
},
["Marker 2"] = {
149072,
},
["Decoración festiva del asediador Mechanegra"] = {
149077,
},
["Launch Quest: To The Last"] = {
149078,
},
["To Catch a Shadow: Gul'dan's Repulsor Field"] = {
149085,
},
["Sawblade Holiday Visual"] = {
149086,
},
["Crear cristal de sha"] = {
149087,
},
["Pisotón de ogro"] = {
149090,
149095,
},
["Crawler Mine Holiday Visual"] = {
149091,
},
["Investigando"] = {
149096,
164132,
167424,
167430,
167446,
167455,
167456,
167457,
181532,
183626,
243657,
244078,
253366,
256564,
283285,
286512,
293042,
293057,
314470,
314471,
314472,
315056,
315062,
315063,
326915,
326923,
330099,
330472,
370560,
372291,
372319,
374011,
374894,
382035,
383989,
384743,
384798,
403462,
403469,
406433,
410344,
411050,
412937,
432246,
433617,
435847,
451809,
456209,
459727,
469021,
473022,
473269,
1224502,
1226973,
1231283,
1231285,
1231286,
1241194,
1241196,
1241199,
1241200,
1241813,
1244868,
1245467,
1271450,
1271526,
1271808,
1286593,
1286594,
1286595,
1286597,
1286598,
1286600,
1288807,
1294529,
1303236,
},
["Hablar con Ligra"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Invocar dragón de catapulta"] = {
149115,
149129,
149247,
149248,
149259,
149260,
149263,
149264,
149269,
149270,
},
["Visión profética"] = {
149119,
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["To Catch a Shadow: Quest Complete - Play Scene"] = {
149124,
},
["To Catch a Shadow: Summoner Skartax Growth Effect"] = {
149126,
},
["Stopping Kil'jaeden: Bone Missile"] = {
149128,
},
["Cosmetic - Demonic Circle"] = {
149133,
},
["Guardiana Yrel"] = {
149134,
163757,
177725,
},
["To Catch a Shadow: Summoner Skartax Growth Controller"] = {
149135,
},
["Shadow Rise Chain Victim: Fel Chain to Neck"] = {
149136,
},
["Remove Kuruna Area Aura"] = {
149137,
},
["Force Cast - Remove Kuruna Area Aura"] = {
149138,
},
["Hit Marker ( In Multiplayer, Charge it)"] = {
149139,
},
["End Trial"] = {
149141,
},
["Cosmetic - Demonic Circle (scale x2)"] = {
149145,
},
["Haz celestial"] = {
149149,
},
["Powerup Bunny onSpawn - Dash"] = {
149151,
},
["¡Que no quede nada!"] = {
149152,
},
["Remove Powerup Bunny"] = {
149153,
},
["Engendrar mina reptadora"] = {
149154,
},
["Shadowmoon Join the Iron Horde: Play Scene"] = {
149155,
},
["Marker 3"] = {
149158,
},
["Marker 4"] = {
149159,
},
["En arena celestial"] = {
149162,
},
["Evil  Leifling Guardian Adds (Jp3)"] = {
149165,
},
["Auto Launch - \"A Little Action On the Side\""] = {
149166,
},
["Ping Kuruna - \"A Little Action On the Side\" - Quest Accept"] = {
149167,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 1"] = {
149168,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 2"] = {
149169,
},
["Explosions and Burning"] = {
149171,
},
["Recoger calavera"] = {
149173,
},
["Azote entorpecedor"] = {
149174,
},
["Invocar hechizo"] = {
149177,
},
["Conmocionar"] = {
149179,
},
["Gran bota de metal"] = {
149181,
},
["Ignorado por sanaciones inteligentes"] = {
149182,
},
["Partecabezas"] = {
149183,
},
["Sonajero calavera"] = {
149184,
},
["Contusión"] = {
149185,
},
["Arremetida machacahuesos"] = {
149186,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["Extraer"] = {
149194,
186693,
186694,
},
["Escudo de adepto"] = {
149197,
149198,
149201,
149225,
},
["Catapulta fingir muerte"] = {
149200,
},
["Trigger to Explosion Bunnies"] = {
149205,
},
["Start Multiplayer Quest"] = {
149208,
},
["[UNUSED]Hablar con Cordana"] = {
149211,
},
["Azote de escudo doloroso"] = {
149212,
171539,
},
["Kill Credit - Destroy Cannon"] = {
149214,
},
["Garrosh Raid - Paragons - Amber Bomb - Spawn"] = {
149215,
},
["Force Cast - Trigger to Explosion Bunnies"] = {
149216,
},
["Explosión - Cañón"] = {
149217,
},
["Pide ayuda"] = {
149218,
},
["Faltriquera de sabiduría duradera"] = {
149222,
},
["Faltriquera descomunal de sabiduría duradera"] = {
149223,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["No está en fila"] = {
149234,
},
["Ímpetu oscuro"] = {
149236,
149237,
149238,
149239,
149240,
160476,
160481,
160498,
},
["Invocar al compañero de Ga'nar"] = {
149244,
},
["Polimorfia: ardilla"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Vainetes enredadera"] = {
149253,
},
["Cazabúnkeres"] = {
149268,
},
["Sacrificado a Ordos"] = {
149274,
149275,
149624,
},
["Ácido carmesí"] = {
149280,
},
["Rugido de mascota (Zao)"] = {
149281,
149282,
},
["Invocar a Korga"] = {
149286,
150153,
151716,
155269,
},
["Operativo en llamas"] = {
149287,
},
["Coger hacha"] = {
149288,
},
["Invocar a teniente Lobo Gélido"] = {
149289,
150587,
},
["Explosión rápida"] = {
149292,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["Choque de tanque"] = {
149295,
},
["Montar sobre trituradora robada"] = {
149299,
},
["Destruir montura araña"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["Aparición celestial"] = {
149307,
},
["Patada congeladora"] = {
149318,
},
["Vientos celestiales"] = {
149322,
},
["Kairoz Quest Complete Spell"] = {
149323,
},
["Dummy Aggro"] = {
149329,
161026,
},
["Trigger Nearby Barrels"] = {
149331,
},
["Chal de corazón de llamas"] = {
149333,
},
["Corazón de llamas"] = {
149335,
149339,
},
["Somanta"] = {
149341,
},
["Launch Task: Test Blackrock Creatures"] = {
149342,
},
["Kill Credit: Ogre King"] = {
149343,
},
["Launch Task: Under the Shadowmoon"] = {
149344,
},
["Tridente del orador del río"] = {
149345,
},
["Llamada del río"] = {
149346,
},
["Garra de nieve"] = {
149349,
},
["Garras de tigre de ventisca"] = {
149350,
},
["Cuerpo a cuerpo"] = {
149356,
154121,
171438,
185657,
189012,
248229,
248230,
260421,
262046,
281388,
281389,
296348,
296477,
301622,
312600,
313008,
313009,
313011,
319903,
320580,
320591,
350163,
356309,
358214,
361294,
363720,
364678,
369543,
418991,
418992,
418993,
427989,
471485,
1226507,
1226508,
1226509,
1253873,
1253875,
1253877,
1258511,
1258512,
1259109,
1260755,
1261315,
1265509,
1278944,
1278950,
1282477,
1282478,
1282663,
1282664,
1311556,
1311572,
1317558,
},
["Invocar a Ginni"] = {
149357,
},
["Camuflaje de Señor del Trueno"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["Grito de venganza"] = {
149360,
149362,
},
["Visión de los naaru"] = {
149361,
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
["Shadowmoon Valley - Foreling Forest - Chief Attack (Jp3)"] = {
149376,
},
["Kron'mar: Despawn Karg Rescued Actor"] = {
149377,
},
["¡¡Arde!!"] = {
149378,
},
["Siege Engineer Cosmetic Death Explosion [DO NOT TRANSLATE]"] = {
149388,
},
["Trial Step Visual (Blue)"] = {
149390,
},
["Siege Engineer On Fire [DO NOT TRANSLATE]"] = {
149391,
},
["Siege Engineer Burnt [DO NOT TRANSLATE]"] = {
149393,
},
["Flor de vainete"] = {
149399,
149400,
149405,
151035,
},
["Polen de vainete"] = {
149404,
},
["Maldición del mar"] = {
149406,
149408,
149409,
},
["Teletransporte a la Cámara de Y'Shaarj"] = {
149407,
},
["Powerup Visual - Dash"] = {
149414,
},
["Powerup Visual - Jump"] = {
149415,
},
["Trial Step Visual (Red)"] = {
149423,
},
["Gronn atado"] = {
149424,
149497,
},
["Trial Step Visual (Green)"] = {
149429,
},
["Trial Step Visual (Purple)"] = {
149430,
},
["Trial Step Visual (Blue) - Summon Bunny"] = {
149433,
},
["Trial Step Visual (Green) - Summon Bunny"] = {
149437,
},
["Quemar propaganda"] = {
149439,
},
["Liberar gronn"] = {
149446,
},
["Trial Step Visual (Red) - Summon Bunny"] = {
149447,
},
["Trial Step Visual (Purple) - Summon Bunny"] = {
149448,
},
["Trial Step Visual (Camp)"] = {
149450,
},
["Trial Step Visual (Camp) - Summon Bunny"] = {
149452,
},
["Nube de Escarcha"] = {
149453,
149454,
},
["Cielos negros"] = {
149455,
149456,
150274,
150280,
151691,
153578,
160741,
160742,
160781,
160782,
160783,
160786,
160790,
160927,
160928,
161165,
},
["Invocar a Insolente"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["Devorar criatura"] = {
149471,
},
["Arquero"] = {
149474,
149572,
218643,
218644,
218645,
272677,
},
["Purge of Grommar Scene - Orc Cluster Explosions"] = {
149478,
},
["Hacha espirálica"] = {
149479,
},
["Summon Distraction Dummy NW"] = {
149480,
},
["Launch Speak to Thrall"] = {
149484,
},
["Kill Credit: Speak to Thrall"] = {
149486,
},
["Jump Forward (Flying)"] = {
149487,
},
["Apply Chat Bubble"] = {
149488,
},
["Taunt Nearby"] = {
149493,
},
["Mamporrazo"] = {
149499,
149500,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Send Event: Thrall Speak"] = {
149510,
},
["Pólvora Roca Negra"] = {
149511,
},
["Marcado"] = {
149512,
156225,
189502,
197996,
227490,
227491,
227498,
227499,
227500,
229579,
229580,
229581,
229582,
229583,
245410,
251136,
252602,
276244,
299813,
400275,
1252138,
1252793,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancel Telescope"] = {
149515,
},
["Sabotear cañón"] = {
149517,
263783,
},
["Summon Distraction Dummy N"] = {
149522,
},
["AE - General Trigger 101"] = {
149527,
},
["Launch Purge of Grommar (3 Player)"] = {
149529,
},
["Kill Credit:Thunderlord Supplies"] = {
149530,
},
["Faction Override -> Foreling"] = {
149534,
},
["Gruta de Gronns"] = {
149540,
},
["Launch General Problems Quests"] = {
149542,
},
["Powerup Visual - Heal"] = {
149549,
},
["Launch Task: Kill Ogres"] = {
149550,
},
["Powerup Visual - Bubble"] = {
149551,
},
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
},
["Carga de hoja"] = {
149561,
},
["Start Trial"] = {
149562,
},
["Teletransporte a los Muelles"] = {
149563,
},
["Cancel Powerup Visual"] = {
149566,
},
["Hall of the Hunter - Initialize Aura"] = {
149568,
},
["Rumbo a la ciudadela"] = {
149573,
150624,
},
["Dummy - Ping Ga'nar"] = {
149574,
},
["Temporizador azul"] = {
149576,
},
["Start Trial, Marker 1 (blue)"] = {
149578,
},
["Temporizador rojo"] = {
149579,
},
["Temporizador verde"] = {
149580,
},
["Temporizador morado"] = {
149581,
},
["Temporizador final"] = {
149585,
},
["Total Time"] = {
149587,
},
["Find Total Ticks"] = {
149588,
},
["Start Trial, Marker 3 (red)"] = {
149589,
},
["Kill Credit: Enter Foreling Cave Kill Credit"] = {
149598,
},
["Machaque aplastante"] = {
149599,
169736,
169737,
186777,
186779,
186780,
372730,
382592,
382593,
382723,
384400,
1305213,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["Coger Lobo Gélido"] = {
149609,
149613,
},
["Lanzar Lobo Gélido"] = {
149610,
},
["Force Cast Jump Charge"] = {
149611,
149612,
},
["Shadowmoon Stalker - Defensive Leap"] = {
149614,
},
["Event - ao - Nagle area draw test - cube"] = {
149619,
},
["Event - ao - Nagle area draw test - sphere - CRASH"] = {
149622,
},
["Invocar a Ligra"] = {
149623,
150152,
},
["Iron March Bombing Run Scene"] = {
149625,
},
["Mod Threat 40"] = {
149626,
150237,
},
["Mod Threat 60"] = {
149627,
},
["La furia de la manada"] = {
149628,
222495,
260069,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["Gruñido terrorífico"] = {
149631,
},
["Kill Credit: Korga"] = {
149632,
},
["Trial Check Pass or Fail"] = {
149635,
},
["Time Limit: 15"] = {
149637,
},
["Trial Passed"] = {
149638,
},
["Fail All Trials"] = {
149639,
},
["Time Limit: 12"] = {
149641,
},
["Forzudo"] = {
149643,
149651,
},
["Liberar a Aklana"] = {
149644,
},
["Choque de roca rodante"] = {
149645,
149649,
150876,
},
["Dodg'em Area Trigger"] = {
149646,
},
["Invocar forzudo"] = {
149647,
149652,
},
["Sound Bell"] = {
149648,
},
["Time Limit: 9"] = {
149650,
},
["Jump Forward - Land"] = {
149653,
},
["Carga de elekk"] = {
149656,
149657,
151108,
151109,
152365,
152366,
1249130,
},
["Trial Check Fail"] = {
149658,
},
["Cadáveres de goren"] = {
149659,
},
["Zurra"] = {
149663,
149673,
213846,
455301,
},
["Powerup - Area Trigger - Start Arch"] = {
149665,
},
["Marker - Start Race"] = {
149666,
},
["2 cargas"] = {
149667,
},
["1 carga"] = {
149675,
},
["Urgencia de los naaru"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["Poderío de los naaru"] = {
149680,
149681,
149683,
149686,
149687,
149688,
149689,
149691,
149692,
149693,
149694,
},
["See Start Arch Arrow"] = {
149685,
},
["Carrerilla de elekk"] = {
149690,
},
["Liberar orco cautivo"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["Benevolencia de K'ara"] = {
149699,
},
["Benevolencia de los naaru"] = {
149703,
149705,
149707,
149736,
},
["Jump Forward - Pre-Land"] = {
149704,
},
["Big Leap (Front, Large) test"] = {
149710,
},
["Big Leap (Front) test"] = {
149711,
},
["Marcar movimiento Lobo Gélido"] = {
149712,
149715,
},
["Kill Credit: Goren Wave 2"] = {
149718,
},
["Machaque Roca Negra"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["Ola de choque Roca Negra"] = {
149726,
149728,
149730,
149731,
},
["Communing with the Spirits - Complete"] = {
149733,
},
["Sentar y comer"] = {
149734,
},
["Kill Credit: Meet at Stairs"] = {
149735,
},
["Summon Phlox 001"] = {
149737,
},
["Charges Remaining: Abandon Quest"] = {
149739,
},
["Invocar a Pelaje Fantasmal"] = {
149740,
150162,
151535,
},
["Montar en Pelaje Fantasmal"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["Colocar carga explosiva"] = {
149743,
151591,
155308,
},
["Azote Roca Negra"] = {
149744,
149745,
149749,
149752,
},
["Powerup - Area Trigger - Camp"] = {
149746,
},
["Summon Phlox 002"] = {
149747,
},
["Charges Remaining: Summon Scene - Train A Fires"] = {
149748,
},
["Summon Phlox 003"] = {
149751,
},
["Aura Very Tall - Yellow - State"] = {
149754,
151532,
},
["Summon Shelly Hamby 001"] = {
149756,
},
["Brillo escarchado"] = {
149757,
463418,
463419,
463420,
},
["Charges Remaining: Summon Satchel Charge B"] = {
149758,
},
["Charges Remaining: Client Scene Train B"] = {
149759,
},
["Charges Remaining: Summon Scene - Train B Fires"] = {
149761,
},
["Force Cast General Trigger 1"] = {
149765,
},
["General Trigger 2 (Target Self and Summons)"] = {
149771,
172701,
177406,
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Barra del Vacío"] = {
149780,
},
["Llenar Vacío"] = {
149782,
149808,
},
["Time Limit: 8"] = {
149783,
},
["Time Limit: 7"] = {
149784,
},
["Filling the Void: Kill Credit"] = {
149785,
},
["Avatar de fuego"] = {
149786,
},
["Can de trasiego de Alterac"] = {
149787,
},
["Charges Remaining: Client-Side Fire Controller at Train B"] = {
149788,
},
["Charges Remaining: Summon Scene - Train C Fires"] = {
149789,
},
["Charges Remaining: Client Scene Train C"] = {
149790,
},
["Bengala de D'kaan"] = {
149791,
},
["Murkalot"] = {
149792,
},
["Champiñón extraño"] = {
149793,
150094,
150119,
150654,
150656,
150657,
233565,
459684,
},
["Our Gun's Bigger: North Tower Flared"] = {
149794,
},
["Our Gun's Bigger: South Tower Flared"] = {
149795,
},
["Metalworker's Strike: Quest Accept Spacer to Maraad 01"] = {
149796,
},
["Hacha de Garloc"] = {
149797,
},
["Invocar a Kara"] = {
149798,
},
["Teletransporte a Karabor"] = {
149800,
165484,
},
["Hipogrifo esmeralda"] = {
149801,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["Estruendo Roca Negra"] = {
149803,
150075,
150079,
150080,
},
["Invocar a Draka"] = {
149804,
149822,
154657,
154658,
172925,
325519,
326105,
350608,
357248,
},
["Gianstalker - Done"] = {
149806,
},
["Cancelar barra del Vacío"] = {
149807,
},
["Goblin del tesoro"] = {
149810,
},
["Atraer sombras"] = {
149811,
},
["Muerte de lavalisco"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Canalización de tierra"] = {
149820,
},
["Jog"] = {
149821,
},
["Invocar a Drek'Thar"] = {
149823,
154322,
154323,
154562,
154563,
154651,
154652,
165179,
172904,
},
["Send General Trigger 10"] = {
149824,
152878,
},
["Trilo-Glider"] = {
149825,
},
["Far From Invulnerable: Garloc's Axe 02"] = {
149826,
},
["Time Limit: 10"] = {
149829,
},
["Sanación de Makar"] = {
149833,
},
["Inmunidad de mina reptadora"] = {
149836,
},
["Ocultación"] = {
149838,
},
["Peste pútrida"] = {
149839,
152136,
},
["Ambush Trigger"] = {
149840,
},
["Dolor de tripita"] = {
149851,
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Winded"] = {
149854,
},
["Alas de agua"] = {
149855,
},
["Mordisco voraz"] = {
149856,
199185,
211877,
271782,
368514,
},
["Water Wings (Under Water)"] = {
149857,
},
["Explosivos Roca Negra"] = {
149858,
},
["Caído"] = {
149860,
205515,
208774,
210728,
210729,
289548,
326217,
383718,
},
["Traumatizador"] = {
149861,
149865,
149866,
149868,
149869,
149875,
151718,
},
["Big Leap (Front, Large) Water Wings"] = {
149863,
},
["Draka and Drek'Thar are near - Clean Up"] = {
149872,
},
["Water Wings Jump Buildup UNUSED"] = {
149876,
},
["Hoja de Kroga"] = {
149882,
},
["Tempestad abyecta"] = {
149886,
149887,
149888,
152799,
231749,
231750,
231752,
231753,
},
["Event - AO - Elwynn Official"] = {
149889,
},
["Vínculo de magma"] = {
149891,
151566,
},
["Fauces de muerte"] = {
149893,
149894,
152456,
},
["Barrera protectora"] = {
149895,
152973,
152975,
309054,
309300,
},
["Bloodsplat no bones"] = {
149899,
},
["Invocar a Tick"] = {
149900,
},
["Portal temporal atravesado"] = {
149901,
},
["Jump Forward - Land - Stun"] = {
149902,
},
["Launch Quest Clip King Pinguicula"] = {
149904,
},
["Start Trial, Marker 1 (red), Long"] = {
149905,
},
["Charges Remaining: PC Satchel Charge Controller"] = {
149906,
},
["Far From Invulnerable: Kroga's Blade 02"] = {
149907,
},
["La pesca del día"] = {
149908,
149909,
149910,
149911,
232227,
302951,
302955,
302956,
},
["Filete de carne"] = {
149913,
},
["Canción devastadora"] = {
149916,
194534,
263785,
},
["Time Limit: 20"] = {
149917,
},
["Time Limit: 25"] = {
149918,
},
["Time Limit: 30"] = {
149919,
},
["Martillo de Rakish"] = {
149926,
},
["Yrel Has A Plan: Quest Accept Spacer to Maraad 01"] = {
149928,
},
["Invocar ogros"] = {
149929,
149931,
149932,
149953,
149954,
149958,
149986,
149987,
150009,
150462,
},
["Goc's Revenge: See Goc's Gifts Aura"] = {
149930,
},
["Peste enturbiada"] = {
149933,
149934,
151923,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Daño absorbido - Aumento de velocidad"] = {
149940,
},
["Machaque duro"] = {
149941,
},
["Corazón de piedra"] = {
149942,
199227,
199230,
199233,
225947,
},
["Golpe del verdugo"] = {
149943,
152550,
152592,
},
["Aliento de locura"] = {
149944,
},
["Ritual Summoning"] = {
149946,
},
["Envenenar arma"] = {
149947,
},
["Veneno de cueva"] = {
149949,
},
["Negrura devoradora"] = {
149955,
},
["Destrozar tierra noreste"] = {
149959,
},
["Martillo de mediador"] = {
149962,
154218,
157796,
157797,
},
["Invocar superviviente draenei"] = {
149966,
},
["Destrozar tierra noroeste"] = {
149968,
},
["Destrozar tierra sureste"] = {
149969,
},
["Destrozar tierra suroeste"] = {
149970,
},
["Dummy 5.0 Talent B"] = {
149971,
},
["Dummy 5.0 Talent C"] = {
149972,
},
["Powerup - Area Trigger - Start Arch - DMF Multiplayer"] = {
149973,
},
["Marker - Start Race - DMF Multiplayer"] = {
149974,
},
["Esqueletos de provocación"] = {
149981,
},
["Far From Invulnerable: Rakish's Hammer 02"] = {
149985,
},
["Vida renovadora"] = {
149988,
},
["Contador de esclavos"] = {
149991,
},
["Start Trial, Marker 1 (blue), Multiplayer"] = {
149993,
},
["Kill Credit: Speak to Durotan"] = {
149995,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Left Head"] = {
149999,
},
["Goc's Revenge: Goc's Agreement"] = {
150000,
},
["Tromba de magma"] = {
150004,
150006,
150007,
150011,
150306,
167465,
},
["Cancel Timer Ticks"] = {
150008,
},
["Visión de Thrall"] = {
150012,
150109,
},
["Muerte de goblin del tesoro"] = {
150013,
},
["Invocar servidor llameante"] = {
150015,
150016,
150067,
},
["Pet Drain Targeting Dummy"] = {
150018,
},
["Powerup Visual - Super Jump"] = {
150021,
},
["Machaque de escoria"] = {
150023,
},
["Invocar agua restauradora"] = {
150024,
},
["Ráfaga acuosa"] = {
150025,
150027,
164538,
164990,
177713,
181357,
231729,
231754,
240725,
},
["Toga ágil"] = {
150026,
},
["Distorsionado por el tiempo"] = {
150028,
},
["Liberar lobo cautivo"] = {
150029,
},
["Hurgar en bolsillos"] = {
150031,
150731,
},
["Llamas fulminantes"] = {
150032,
150524,
160374,
358243,
471927,
471930,
472006,
472009,
472197,
473278,
1233381,
},
["Sacudir taparrabos"] = {
150033,
},
["Cenizas asfixiantes"] = {
150034,
},
["Absorción sanadora"] = {
150035,
},
["Impacto fundido"] = {
150038,
150045,
152170,
},
["Ataque cuerpo a cuerpo"] = {
150039,
150042,
},
["Caster Attack"] = {
150040,
150041,
},
["Free Our Brothers and Sisters: Cosmetic Chain to Wolf"] = {
150043,
},
["Invocar ilusión"] = {
150046,
150057,
150058,
411499,
},
["Remolino volcánico"] = {
150048,
150049,
150055,
},
["Remolino volcánico noreste"] = {
150050,
},
["Remolino volcánico noroeste"] = {
150051,
},
["Remolino volcánico sureste"] = {
150052,
},
["Remolino volcánico suroeste"] = {
150053,
},
["Invocar guardián terráneo"] = {
150061,
},
["Invocar guardián de las llamas"] = {
150062,
},
["Bolas State"] = {
150064,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Caught Cheating"] = {
150068,
},
["Got Away with it"] = {
150069,
},
["Hebra de telaraña"] = {
150070,
150072,
150074,
214451,
1225339,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["Arrojar tierra"] = {
150076,
},
["Arrojar llama"] = {
150078,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Picadura apestada"] = {
150082,
},
["Favor de veterano"] = {
150083,
},
["Dominar a la furia"] = {
150086,
},
["Beam Bunny, Mineral Node"] = {
150087,
},
["Make Powerup Near Mineral Nodes, High Jump"] = {
150088,
},
["Permanent Feign Death (Drowned Anim Kit + Stun) (No Movement)"] = {
150090,
},
["Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
150092,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Cosmetic - Stun (Permanent)  No swirl above head"] = {
150099,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Launch Task: Kill Goren"] = {
150107,
},
["Goc's Revenge: Quest Abandon"] = {
150112,
},
["Goc's Revenge: Maintain Summon Yrel at Quest Accept"] = {
150113,
},
["Cosmetic Pustule Scale"] = {
150115,
},
["Cosmetic Pustule"] = {
150116,
},
["Pústula rebosante"] = {
150118,
152229,
},
["Jabalí de batalla"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Emoción de hacha de trabajo"] = {
150135,
},
["Red de corretela"] = {
150138,
150139,
},
["Invocación de Arkeddon"] = {
150149,
150190,
},
["Cosmetic Web Creator"] = {
150154,
},
["Goc's Revenge: Goc Mounted"] = {
150155,
},
["Generic - Dummy to Self and Summons"] = {
150156,
},
["Vínculo de forja"] = {
150157,
},
["Invocar a Gorr'thogg"] = {
150158,
},
["Azote de escudo cuerpo a cuerpo"] = {
150159,
},
["Invocar jinete Lobo Gélido"] = {
150163,
150164,
150165,
},
["Aparición de goren"] = {
150166,
175911,
175912,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["Invocar a Furianieve"] = {
150170,
153577,
},
["Montar en Furianieve"] = {
150173,
},
["Montar en lobos"] = {
150175,
},
["Montar en Colmillo de Hielo"] = {
150177,
},
["Drek'Thar, ¡sáname!"] = {
150179,
},
["Furia de Draka"] = {
150182,
339014,
339017,
339022,
},
["Beam to Target, green lightning"] = {
150186,
},
["Perturbado"] = {
150187,
160522,
375467,
375474,
387248,
1287574,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["Cancel Aura"] = {
150192,
150205,
155019,
155020,
155945,
156696,
157407,
157434,
157531,
161264,
161286,
161717,
161747,
161757,
373841,
373844,
382213,
382300,
},
["Tótem de fuego de cristal"] = {
150194,
150214,
150221,
153525,
153526,
},
["Golpe en erupción"] = {
150200,
275174,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["Limpiar maldición"] = {
150203,
},
["Reset Storming the Citadel"] = {
150206,
},
["Aullido alfa"] = {
150207,
},
["Martillo"] = {
150208,
175798,
259728,
281796,
363352,
375560,
375562,
},
["Infinito poder"] = {
150210,
151255,
},
["Amenaza aleatoria"] = {
150211,
150212,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["Fragmentos de calor"] = {
150215,
150217,
},
["Muerte explosiva"] = {
150218,
470330,
},
["Fuerza antinatural"] = {
150220,
},
["Summon Borisari 001"] = {
150224,
},
["Esconder arma"] = {
150225,
},
["Vástago de la furia"] = {
150226,
150305,
},
["Peste bubónica"] = {
150229,
150230,
},
["Descarga de fuego de cristal"] = {
150231,
150235,
150246,
150263,
153553,
153554,
153555,
153556,
},
["Smoking"] = {
150232,
181734,
},
["Cosmetic Shadowform"] = {
150248,
},
["Desaparición de vómito"] = {
150249,
},
["Launch Quest Gloomshade Game Hunter"] = {
150251,
},
["Shadowcaster Cosmetics"] = {
150252,
},
["Visión de catapulta"] = {
150253,
150254,
150255,
},
["Air Defense Crystal Scene"] = {
150257,
},
["Gancho de Señor del Trueno"] = {
150258,
},
["Save Wolf Home: Thunderlord Banner - Male Orc"] = {
150260,
},
["Smokebelcher Depot: Area Trigger Flavor - Maraad to Hansel Spacer"] = {
150266,
},
["Sumergido en hielo"] = {
150268,
},
["Colocando cristal resonador"] = {
150269,
},
["Air Defense Crystal Scene (Broken)"] = {
150270,
},
["Kill Credit: Speak to Ga'nar"] = {
150271,
},
["Ping Morkra 02"] = {
150272,
},
["Apoyo de fuego: Cielos negros"] = {
150273,
160743,
160929,
},
["Molino eólico"] = {
150275,
},
["Disparo llameante"] = {
150278,
150279,
151630,
472750,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Tractor Beam Pull"] = {
150285,
},
["Tromba de naturaleza"] = {
150286,
},
["Tractor Beam Root"] = {
150287,
},
["Línea de parras"] = {
150301,
150304,
150510,
150646,
150650,
150651,
167234,
},
["Tractor Beam Pull Delay"] = {
150303,
},
["Gronn Theft Autocannon: Summon Draka on Goc"] = {
150308,
},
["Goc's Revenge: Summon Yrel on Goc"] = {
150310,
},
["Goc's Revenge: Maintain Yrel Summons on Goc"] = {
150311,
},
["Goc's Revenge: Player Seat Spell"] = {
150312,
},
["Sigilo de Karabor"] = {
150317,
},
["Crear sigilo de Karabor"] = {
150318,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["Tótem de fragmento solar"] = {
150326,
150329,
153528,
153530,
},
["Embate perturbador"] = {
150330,
150331,
150332,
},
["Find Total Speed"] = {
150336,
},
["Total Speed, Land Internal"] = {
150337,
},
["Back To Bladespire Fortress: Unlearned Taxi from Wor'gol"] = {
150340,
},
["Follow The Tracks: Ogre Corpses Investigated"] = {
150342,
},
["Invocar a Ardoris"] = {
150346,
},
["Velocidad terrestre total"] = {
150347,
153705,
},
["Aparición de señor de la guerra"] = {
150348,
},
["Erryl Run Back A"] = {
150349,
},
["Erryl Run Back B"] = {
150350,
},
["Haz de fragmento solar"] = {
150351,
150352,
150353,
150354,
150356,
150357,
153547,
153548,
153549,
153550,
153551,
},
["OnDamage Proc Detector"] = {
150355,
},
["Yoraal Run Back A"] = {
150358,
},
["Yoraal Run Back B"] = {
150360,
},
["Taalo Run Back"] = {
150363,
},
["Giral Run Back"] = {
150364,
},
["¡A toda mecha!"] = {
150369,
},
["Garras infectadas"] = {
150372,
150373,
207272,
247361,
247362,
432550,
432551,
1241786,
1241792,
},
["Disparo potente"] = {
150378,
150379,
150381,
150384,
229120,
229123,
229124,
229125,
229127,
264574,
270535,
273907,
},
["Sombra de fusión"] = {
150383,
150385,
150386,
150388,
},
["Corrupción hedionda"] = {
150387,
},
["Impacto de piedra"] = {
150389,
150390,
},
["Golpe de bilis"] = {
150394,
215810,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["Infecto"] = {
150397,
179711,
189030,
189031,
189032,
},
["Cosmetic Summon Splinterbone Skeleton"] = {
150398,
150412,
150413,
150802,
150803,
150804,
150805,
},
["Poza de arrabio"] = {
150399,
150400,
150401,
306824,
403383,
403384,
427898,
427900,
449536,
1214039,
1214075,
},
["Razorgrin Periodic"] = {
150402,
},
["Enfrentamiento con el lanzallamas"] = {
150403,
},
["Determinación enloquecedora"] = {
150404,
},
["Ofensiva libertaria"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Choque Fuego Glacial"] = {
150410,
},
["Cosmetic - Combat Attack Unarmed (ignore target requirements, impact)"] = {
150411,
},
["Save Wolf Home: Throw Torch"] = {
150416,
},
["Blackrock Flamethrower Visual"] = {
150417,
},
["Time Limit: 11"] = {
150420,
},
["Descarga ilusoria"] = {
150421,
160375,
309652,
373932,
433029,
},
["Spineling Knockback 15 (Self)"] = {
150422,
},
["Límite de tiempo: 99"] = {
150423,
},
["Suministros en llamas"] = {
150426,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["Powerup Visual - Blink"] = {
150430,
},
["Booster"] = {
150432,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, blood spurt impact)"] = {
150434,
},
["Cosmetic - Large Fire"] = {
150437,
},
["Giro afilado"] = {
150438,
150442,
},
["Salva del caos"] = {
150439,
150440,
150441,
150443,
170636,
170637,
170639,
183596,
183597,
183599,
183602,
183609,
185808,
185809,
185810,
},
["Fijación del lanzallamas"] = {
150444,
},
["Daño autoinfligido 100%"] = {
150446,
},
["Carga ilusoria"] = {
150448,
150457,
150458,
},
["Invocar a Lokra"] = {
150449,
150450,
},
["Vómito de cadáver"] = {
150451,
150453,
},
["Colocar explosivo"] = {
150459,
305538,
305558,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["Liberar cóptero"] = {
150467,
},
["Powerup Hover"] = {
150468,
},
["Riada de lava"] = {
150476,
150478,
395200,
395214,
395216,
395274,
},
["Scouting Clues: Area Trigger Dummy to D'kaan"] = {
150477,
},
["Salto reptador"] = {
150480,
150482,
150484,
},
["Marker Charge Up"] = {
150481,
},
["Marker Charge Up, Dash Internal"] = {
150491,
},
["Marker Charge Up, Dash"] = {
150492,
},
["Fade To Black (2 sec, Client Side)"] = {
150497,
153398,
154130,
},
["On a Trial, Multiplayer"] = {
150501,
},
["Summon Thaelin's Bomb 001"] = {
150503,
},
["Transición"] = {
150505,
153399,
252569,
1312091,
},
["Marea viva"] = {
150507,
150509,
152500,
302157,
},
["Nova venenosa"] = {
150513,
224460,
338937,
437417,
438676,
438784,
438789,
438804,
438947,
440699,
440701,
440703,
447278,
450950,
452291,
452392,
453587,
454019,
1309061,
1309067,
},
["Lanzamiento de cohete vil"] = {
150515,
150523,
},
["Fel Rocket Takeoff"] = {
150516,
},
["Invocar cóptero explosivo"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["Summon Thaelin's Bomb 002"] = {
150526,
},
["Summon Exploding Copter 002"] = {
150527,
},
["Potenciar arácnido"] = {
150528,
},
["Tailthrasher Basin: Maintain Summon Rangari D'kaan"] = {
150532,
},
["Tailthrasher Basin: Summoned Rangari D'kaan's Guardian Aura"] = {
150538,
},
["Investigando cadáveres de ogros"] = {
150539,
},
["Recomponer"] = {
150540,
428269,
},
["Invocar montura favorita al azar"] = {
150544,
},
["Random Powerup"] = {
150545,
},
["Piedra controlada"] = {
150546,
},
["Powerup Visual - Random"] = {
150547,
},
["Singularidad aplastante"] = {
150548,
150549,
},
["Summon Powerup -  Dash"] = {
150552,
},
["Pulso restaurador"] = {
150554,
152745,
},
["Power Lobber Missile - Dash"] = {
150555,
},
["Taylor Text Trigger"] = {
150557,
},
["Explosión de Maxima"] = {
150558,
},
["Cuerda Lobo Gélido"] = {
150560,
},
["Frostwolf Rope Aura"] = {
150561,
},
["Trap - Jump Back"] = {
150563,
},
["Powerup - Area Trigger - Generic TRAP"] = {
150564,
},
["Trap - Wander Cloud"] = {
150566,
},
["Charge Straight Forward"] = {
150567,
},
["Powerup Visual - Wander Cloud"] = {
150571,
},
["Carga de salto"] = {
150574,
153625,
154188,
190741,
190743,
202928,
213059,
227617,
230245,
271309,
308667,
308668,
317386,
323139,
323140,
323141,
331506,
346786,
1213925,
1213926,
1254111,
},
["Summon Powerup -  Wander Cloud - West"] = {
150576,
},
["Create Power Lobber: Wander Cloud"] = {
150577,
},
["Powerup Visual - Loot"] = {
150578,
},
["Random Loot"] = {
150579,
},
["Create Power Lobber: Jump Back"] = {
150580,
},
["Pool of Visions: Play Scene"] = {
150581,
},
["Root Powerup"] = {
150583,
},
["Akama Run To Staging Area"] = {
150586,
},
["Guerrero jabaespín"] = {
150591,
150592,
150593,
},
["Tromba de flechas"] = {
150598,
150599,
150604,
150606,
150610,
166039,
167249,
167250,
167251,
167266,
167290,
167293,
167294,
167354,
167368,
167369,
200343,
200344,
200345,
200643,
204492,
204500,
204501,
208068,
208069,
208071,
235838,
235839,
235840,
284052,
284053,
1308113,
1308116,
},
["Crushing Singularity Cosmetic Beam"] = {
150602,
},
["Tren"] = {
150605,
155926,
156632,
156635,
156650,
156651,
162455,
163868,
163870,
164263,
164265,
164266,
164319,
164320,
164342,
164343,
164550,
164551,
164553,
164620,
164689,
164690,
165231,
165232,
165233,
165234,
167632,
167633,
167634,
174643,
174806,
174807,
174809,
174810,
174812,
176080,
176081,
176082,
176083,
176865,
177416,
177417,
177420,
177421,
177424,
178189,
178215,
178231,
178232,
178255,
178260,
178261,
178264,
178265,
},
["Disparo de tiro con arco"] = {
150607,
150609,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["Atisbo del Vacío"] = {
150619,
},
["Forma de dragón"] = {
150621,
150622,
152718,
177428,
294505,
294875,
306556,
419117,
1240864,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Bendición de reyes poderosos"] = {
150629,
},
["Summon Burning Bunny Cannon"] = {
150632,
},
["Invocar jinete"] = {
150633,
},
["Agarre de leviatán"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["Invocar a Amnennar"] = {
150637,
150882,
},
["Flora ligada"] = {
150640,
},
["Tela de parra"] = {
150641,
150711,
150712,
},
["Reputación de Teron'gor Alianza"] = {
150647,
},
["Desgarro femoral"] = {
150648,
},
["Reputación de Teron'gor Horda"] = {
150649,
},
["Crear cámara SELFI Mk I"] = {
150653,
},
["Ráfaga de parra"] = {
150655,
150658,
151849,
},
["Invocando al dios oscuro"] = {
150662,
},
["Terreno redimido"] = {
150663,
150664,
150665,
150666,
150853,
150865,
},
["Gargantuan Flora Test"] = {
150667,
},
["Elegir el asiento gigantesco"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["Hurgando entre los dedos de los pies"] = {
150675,
},
["Núcleo de magma"] = {
150678,
159609,
205007,
378281,
378282,
378301,
378311,
},
["Paseo temporal"] = {
150683,
1244087,
},
["Invocar diablillos viles"] = {
150684,
150686,
150687,
230888,
230889,
230890,
232260,
},
["Suerte"] = {
150689,
1233389,
1233573,
1296680,
},
["Invocar alucinación"] = {
150692,
},
["Lava distorsionada por el tiempo"] = {
150698,
150699,
},
["Rodar pedrusco"] = {
150701,
150758,
150760,
},
["Cometa de Escarcha"] = {
150703,
150704,
},
["Arco de las Sombras"] = {
150706,
},
["Abrumado"] = {
150707,
152791,
314630,
429099,
445836,
451896,
1227181,
1240101,
1266468,
},
["Suministros"] = {
150708,
287421,
},
["Force Conclusion Scene"] = {
150713,
},
["Summon Gnome on Claw Copter"] = {
150718,
},
["Alas del tiempo"] = {
150720,
},
["Velen Text Trigger"] = {
150721,
},
["Summon Draenei on Copter"] = {
150723,
},
["Summon Gnome Bomb Copter"] = {
150724,
},
["Summon Gnome Iron Horde Cannon"] = {
150726,
},
["Summon Thaelin's Bomb 003"] = {
150727,
},
["Summon Gnome Bomb Copter 001"] = {
150728,
},
["Summon Thaelin's Copter 001"] = {
150729,
},
["Summon Gnome Bomb Copter 003"] = {
150730,
},
["Llamas de succión"] = {
150732,
},
["Llamas desatadas"] = {
150734,
151575,
},
["Cristal de Descarga venenosa"] = {
150735,
},
["Cristal de Tempestad marina"] = {
150744,
},
["REUSEME_138442"] = {
150747,
},
["Parras del Horado"] = {
150748,
151510,
151783,
154047,
},
["Fragmento del Vacío"] = {
150749,
150750,
151059,
151075,
151077,
151136,
151140,
151141,
151142,
151143,
174014,
174015,
250187,
250188,
250639,
250641,
251117,
251118,
254748,
254750,
299327,
299394,
299395,
299401,
467575,
},
["Embate salvaje"] = {
150753,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["Invocar escoria inestable"] = {
150755,
},
["Esclavizar escoria"] = {
150756,
},
["Grito feroz"] = {
150759,
204990,
223503,
},
["Magma desatado"] = {
150761,
150766,
150767,
150824,
150825,
150827,
150828,
151194,
151195,
},
["Drenaje ritual"] = {
150765,
154183,
},
["Bofetada contra el suelo"] = {
150770,
150790,
150793,
150794,
361211,
},
["Flung Powerup Periodic"] = {
150772,
},
["Flung Powerup, Ping"] = {
150773,
},
["Elementos entretejidos"] = {
150774,
},
["Rebelión de los mineros"] = {
150775,
150779,
150780,
150801,
},
["Portal del Vacío"] = {
150781,
151842,
159571,
159781,
170485,
171920,
249973,
250012,
261614,
261615,
275025,
275246,
275284,
288635,
304301,
306074,
307510,
315269,
319029,
453701,
453755,
463496,
1231750,
1231751,
1233501,
1233509,
1234436,
1245062,
1245386,
1245845,
1245855,
1245873,
1245877,
1245882,
1245913,
1247533,
1254430,
1256846,
1265605,
1265609,
1265626,
1265628,
1267212,
1267229,
1267230,
1267274,
1269238,
1277953,
1281409,
1283270,
1283275,
1283328,
1283329,
1293389,
1293390,
},
["Adam's - Test Channel"] = {
150788,
},
["Espíritu de furia ígnea"] = {
150789,
150806,
},
["Trampa de cuerda"] = {
150792,
150809,
151818,
254942,
254949,
254950,
254951,
254954,
254955,
},
["Fuego abisal"] = {
150798,
},
["Maestro del acero Roca Negra"] = {
150800,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Shrink Effect"] = {
150810,
},
["Voluntad debilitada"] = {
150811,
},
["Shrink - Counter"] = {
150812,
},
["Voluntad despedazada"] = {
150813,
},
["Shrink Cast"] = {
150814,
},
["Powerup Visual - Shrink"] = {
150815,
},
["La revuelta de los mineros"] = {
150816,
},
["Invocar can de guerra"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["Prisión de Vacío"] = {
150820,
150829,
150888,
161835,
162093,
181098,
312110,
417212,
1247564,
},
["Summon Draenei on Copter 02"] = {
150831,
},
["Summon Thaelin on Claw Copter 02"] = {
150832,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Dodg'em Boulder 01"] = {
150836,
},
["Summon Powerup -  Wander Cloud - East"] = {
150837,
},
["Summon Powerup -  Wander Cloud"] = {
150838,
},
["Dodg'em Boulder 02"] = {
150840,
},
["Dodg'em Boulder 03"] = {
150841,
},
["Dodg'em Boulder 04"] = {
150842,
},
["Summon Zipfizzle Taxi Home (Jp3)"] = {
150844,
},
["Half Power Regen"] = {
150845,
},
["Fijar arma de runas"] = {
150846,
},
["Ataque funesto"] = {
150848,
},
["Salva de flechas envenenadas"] = {
150849,
},
["Ascensión por escala de cuerda"] = {
150851,
},
["Summon Powerup - Jump Back"] = {
150856,
},
["Summon Powerup - Jump Back - East"] = {
150857,
},
["Summon Powerup - Jump Back - West"] = {
150858,
},
["Remove Powerup Visual"] = {
150860,
},
["Cavar"] = {
150861,
215331,
274327,
274523,
370349,
370383,
370385,
370386,
370387,
400143,
415469,
441635,
465469,
471001,
},
["Dodg'em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Comer champiñón"] = {
150867,
},
["Summon Scene"] = {
150870,
160226,
187468,
},
["Espacio aéreo"] = {
150871,
150872,
},
["Mantener posición"] = {
150877,
304945,
304947,
330845,
406081,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Lanzar rocas"] = {
150885,
336945,
336946,
336947,
456778,
},
["Trigger Devour Ogre"] = {
150890,
},
["Devorar ogro"] = {
150891,
},
["Efecto de devorado"] = {
150892,
151330,
},
["Recoger bracero Siniescarcha"] = {
150895,
},
["Mesa del mapa de la Alianza"] = {
150900,
},
["Hacer cola para islas (dificultad normal)"] = {
150901,
268366,
},
["Matar cultores"] = {
150902,
231822,
},
["Garrosh"] = {
150903,
},
["Haz de Vacío"] = {
150905,
153259,
156920,
169905,
245175,
250591,
287229,
302633,
304214,
304215,
304216,
311338,
311363,
311366,
312597,
413431,
431633,
443925,
1220961,
1220970,
1220984,
1237252,
1242831,
1242832,
},
["Marker Passed Counter"] = {
150906,
},
["Hacer pedazos"] = {
150911,
150920,
150923,
185450,
185451,
1239414,
},
["Sacrificio oscuro"] = {
150913,
195069,
},
["Pulverizador de ira de jabalí"] = {
150916,
150953,
},
["Dark Sacrifice Hover"] = {
150919,
150922,
},
["Hecho pedazos"] = {
150924,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["Espinas de cristal"] = {
150927,
150963,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Haz de cristal de melosita"] = {
150960,
150976,
150977,
150978,
150979,
151050,
151053,
151054,
151536,
151537,
151724,
151725,
},
["Cornada de jabalí"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["Devorar jugador"] = {
150984,
},
["10.º aniversario de WoW"] = {
150986,
},
["Random Loot - Wheel of Fortune USE WHEN THERE'S MORE LOOT"] = {
150987,
},
["Random Powerup - Picked up Visual - Dash"] = {
150988,
},
["Digerir"] = {
150989,
312814,
},
["Grito de guerra de jabaespín"] = {
150990,
},
["Random Powerup - Picked up Visual - Blink"] = {
150991,
},
["Random Powerup - Picked up Visual - Jump"] = {
150992,
},
["Random Powerup - Picked up Visual - Heal"] = {
150993,
},
["Random Powerup - Picked up Visual - Shield"] = {
150994,
},
["Random Powerup - Picked up Visual - Shrink"] = {
150995,
},
["Salto poderoso"] = {
150996,
151002,
151067,
167069,
167070,
367346,
418315,
},
["Área de alimentación"] = {
151007,
151190,
},
["Remolino cortante"] = {
151008,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["Powerup Rotating Effect - DashJumpShield"] = {
151017,
},
["Slain Hero Cosmetic (Dead)"] = {
151020,
},
["Powerup - Area Trigger - Generic - Load Data"] = {
151025,
},
["Powerup Rotating Effect - BlinkRocketJump"] = {
151031,
},
["Gronn de la Horda de Hierro"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Bolsa de botín"] = {
151037,
272789,
307073,
},
["Summon Powerup - Tripwire Stake - E"] = {
151042,
},
["Summon Powerup - Tripwire Stake - W"] = {
151043,
},
["Adam's - Test Chain Cast - Dummy Spell"] = {
151046,
},
["Random Loot - Base Visual"] = {
151055,
},
["Fuerza del ritual"] = {
151056,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Lava Burst (Left Hand)"] = {
151060,
},
["Cadáver reciente"] = {
151064,
151121,
},
["Salpicadura de fuego"] = {
151066,
},
["Llegada de Rakosh"] = {
151069,
},
["Huesos de trofeo"] = {
151073,
151078,
},
["Save Auchenai: Interaction Spell"] = {
151074,
},
["Invert Gravity"] = {
151076,
},
["Fusión del Vacío"] = {
151081,
242538,
},
["Collar de amor prohibido"] = {
151084,
},
["Talismanes vinculadores"] = {
151085,
},
["Pulso del Vacío"] = {
151086,
151254,
152964,
242980,
450960,
1238879,
1238881,
1281373,
1281374,
},
["Invocar charco vil"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["Invocar aberración cristalina"] = {
151090,
},
["Invocar fragmento cristalino"] = {
151091,
},
["Fragmento cristalino"] = {
151093,
},
["Agarre constrictor"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
389679,
389681,
},
["Aura de guarda del miedo"] = {
151099,
},
["Trepar por la cadena"] = {
151102,
},
["Aberración cristalina"] = {
151105,
},
["Caricia tranquilizadora"] = {
151106,
},
["Montar en elekk"] = {
151111,
},
["Haz vil"] = {
151113,
157019,
180122,
182375,
182413,
182415,
182679,
187554,
189952,
194781,
194783,
194810,
194811,
197848,
198303,
198305,
198306,
198307,
198806,
205368,
205370,
205383,
205391,
213901,
219084,
221090,
221105,
221106,
229243,
229244,
229248,
244472,
249995,
418476,
418477,
418480,
1215871,
1215872,
1215961,
1215985,
1218187,
1218195,
1218996,
},
["Invocar elekk"] = {
151115,
},
["Crear"] = {
151120,
273381,
273382,
445276,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["Fragmentos terrosos"] = {
151124,
},
["Fragmento terroso"] = {
151125,
151135,
151139,
},
["Romper la barricada"] = {
151126,
151147,
151148,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["Aplastamiento por elevador"] = {
151130,
},
["Canalización de las llamas"] = {
151131,
1293448,
1296446,
},
["Preparado para el combate"] = {
151132,
345984,
393463,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["Cancelar llamas"] = {
151145,
},
["Drive Powerup"] = {
151150,
},
["Disparo rompemuros"] = {
151155,
151244,
151256,
152014,
164206,
},
["Sobrecrecimiento"] = {
151156,
167237,
172881,
172882,
172883,
173006,
173008,
173011,
203651,
203652,
219270,
227370,
322486,
322487,
328704,
328708,
337563,
337564,
337565,
338474,
338578,
344885,
344886,
344892,
359747,
359748,
359945,
419975,
422416,
441412,
441414,
441417,
441418,
441419,
441420,
441469,
1301989,
},
["Llamada de la oscuridad"] = {
151157,
151159,
151161,
151172,
253917,
253921,
1282005,
1282009,
1282010,
},
["Drive Powerup - Dismount"] = {
151158,
},
["Carne de ciclón"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["Invocar imagen del maestro mayor Vorpil"] = {
151168,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["Despojar"] = {
151171,
151222,
171161,
173847,
175673,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
271755,
316606,
316611,
344794,
362269,
362657,
363759,
366755,
366775,
390903,
390905,
390906,
390991,
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
425085,
443866,
459628,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
1261772,
},
["Llamas terroríficas"] = {
151173,
151578,
},
["Arrojar piedra devastadora"] = {
151180,
},
["Fauces de la muerte"] = {
151182,
},
["Invocar sangrevil inestable"] = {
151183,
151184,
151185,
},
["Hechizo artesano"] = {
151186,
},
["Resina demoníaca"] = {
151188,
},
["Muro de luces"] = {
151189,
},
["Colocar tótem ciclónico"] = {
151192,
},
["Estampida de ogro"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["Reflujo de magma"] = {
151207,
151208,
151209,
},
["Enterrar"] = {
151210,
311069,
},
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["Jugos gástricos"] = {
151215,
321208,
322156,
1302319,
},
["Vínculo roto"] = {
151218,
211117,
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["Perforar alma"] = {
151220,
184021,
338609,
348024,
350475,
},
["Espíritu de jabaespín"] = {
151223,
151225,
151233,
},
["Camera Shake"] = {
151230,
151232,
151239,
151240,
},
["Crystal Assignments Scene"] = {
151234,
},
["Summon Exploding Copter 003"] = {
151235,
},
["Roltal Summon Visual"] = {
151236,
164535,
},
["Invocar a Rommul"] = {
151237,
},
["Invocar a Chispaflís"] = {
151238,
},
["Muerte de Gorr'thog"] = {
151243,
},
["Gotas del Vacío"] = {
151248,
151249,
151250,
151251,
151252,
151280,
151281,
151282,
179194,
},
["Llevar bracero Siniescarcha"] = {
151262,
},
["Bilis tóxica"] = {
151267,
151268,
151269,
272167,
466808,
},
["Recoger la máscara"] = {
151271,
152249,
},
["Wheel of Pain Knockback"] = {
151272,
},
["See Dead Laughing Skull Sparkles"] = {
151276,
},
["Satchel Charges: Summon Thaelin Darkanvil"] = {
151277,
},
["Trigger Spells"] = {
151279,
},
["Volar suministros"] = {
151287,
},
["Amputación"] = {
151290,
153386,
},
["Summon Lorgosh (Now Durotan)"] = {
151291,
151292,
},
["Conseguir carga explosiva"] = {
151295,
},
["Summon Image of Grandmaster Vorpil"] = {
151296,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Retirar gancho"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["Babas de arrabio"] = {
151300,
151301,
402989,
402992,
402994,
404721,
407023,
411119,
411417,
411692,
411693,
411695,
411697,
},
["Satchel Charges: Thaelin Satchel Controller"] = {
151302,
},
["Mensaje truculento"] = {
151308,
},
["Valor Lobo Gélido"] = {
151310,
},
["Hacha espiritual"] = {
151312,
151323,
},
["Agarre de oscuridad"] = {
151313,
},
["Fauces del terror"] = {
151314,
151315,
},
["Satchel Charges: 1 Satchel"] = {
151316,
},
["Satchel Charges: 2 Satchels"] = {
151317,
},
["Satchel Charges: 3 Satchels"] = {
151318,
},
["Satchel Charges: 4 Satchels"] = {
151319,
},
["Satchel Charges: 5 Satchels"] = {
151320,
},
["Satchel Charges: 6 Satchels"] = {
151321,
},
["Limbflayer Credit"] = {
151324,
151909,
},
["Mente oscura"] = {
151326,
},
["Cancelar Mente oscura"] = {
151328,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["Desollabrazos se ha vuelto loco... más aún"] = {
151333,
},
["Nuke Laughing Skull Scene"] = {
151338,
},
["Smoke Bomb test area trigger"] = {
151339,
},
["Smoke Bomb Test"] = {
151340,
},
["Explosión de forja"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
},
["Tomar el pulso"] = {
151343,
},
["Kill Credit: Laughing Skull Survivors"] = {
151345,
},
["Powerup Visual - Fork"] = {
151348,
},
["Powerup Visual - Fork - Beams"] = {
151351,
},
["Invocar a Lorgosh"] = {
151354,
151714,
},
["Invocar a Gol'kosh"] = {
151355,
151356,
151374,
151556,
151557,
151715,
},
["Vortex: Lord Magmathar On Death"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["Camuflaje de tótem"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["Jump to Powerup (Get Target) - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["Salto a la cara"] = {
151417,
151418,
151458,
151474,
151476,
},
["Invocar humo primigenio"] = {
151420,
},
["Invocar oleomental primigenio"] = {
151422,
},
["Invocar Roca Negra primigenio"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["Thaelin Yunquenegro"] = {
151430,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 001 (JP3)"] = {
151433,
},
["Avivar llamas"] = {
151451,
151452,
151455,
151457,
424212,
424223,
426446,
426448,
426451,
426456,
426482,
1228004,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["Red abrasadora"] = {
151461,
},
["Red reptadora"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Murciélago inactivo"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["Invocar saltadora Telamuerte corrupta"] = {
151488,
},
["Reacción de Velen"] = {
151494,
151496,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["Invocar discípulo Cazatormentas"] = {
151515,
},
["Huevo vacío"] = {
151516,
456505,
},
["Invocar saltadora Telamuerte"] = {
151518,
},
["Área de fuego salvaje"] = {
151523,
152185,
152187,
152349,
},
["Muro sónico"] = {
151525,
},
["Controlled Burn"] = {
151530,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["Orden cristalina"] = {
151534,
152035,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["Cristal de Infierno de arrabio"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["Salto torpe"] = {
151541,
151542,
},
["Rugido atemorizador"] = {
151545,
152235,
171155,
276691,
},
["Rechazo de barrera"] = {
151546,
},
["Tótem cristalino"] = {
151549,
151554,
151555,
},
["Invocar a Rokk"] = {
151550,
},
["Dominar esclavo"] = {
151553,
},
["Tempestad marina"] = {
151560,
151562,
151564,
278381,
278382,
},
["Descarga venenosa"] = {
151565,
151569,
151570,
151571,
151573,
151574,
151576,
314329,
340279,
340280,
340281,
340283,
340285,
340286,
1241301,
1241302,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["Destruir barrera"] = {
151572,
},
["Vínculo elemental"] = {
151580,
151583,
151604,
151605,
151606,
286963,
374379,
374380,
399242,
400128,
406159,
},
["Campo de anulación"] = {
151581,
151582,
151638,
161306,
161328,
161330,
161331,
161345,
161358,
162588,
162595,
246677,
246685,
246688,
248529,
249081,
347359,
353448,
363740,
1232539,
1257747,
1269283,
1269286,
1282950,
1298991,
},
["Invocar refugiada de Telmor"] = {
151585,
},
["Conversation Trigger to Maladaar"] = {
151586,
151587,
},
["Turn Creature into Monster/Hostile"] = {
151590,
},
["Before We Can Leave: Explosive Timer"] = {
151592,
},
["Débil"] = {
151593,
160149,
},
["Conversation Trigger to Stormreaver Captive"] = {
151594,
151631,
151633,
151662,
},
["Conversation Trigger to Player"] = {
151595,
151596,
151632,
151634,
151635,
151663,
151664,
},
["No NPC Damage Below 45-90%"] = {
151597,
},
["Before We Can Leave: Satchel Charge Explosion"] = {
151599,
},
["Before We Can Leave: Iron War Machine Explosion"] = {
151600,
},
["Ping Creator"] = {
151603,
},
["Cosmetic Death"] = {
151607,
355194,
356795,
},
["Wants to Drive"] = {
151612,
},
["Explosión de hierro"] = {
151621,
151628,
151692,
},
["Menudillos carnosos"] = {
151629,
151636,
151689,
151690,
},
["Remove Quest Invis 11"] = {
151642,
},
["Frostfire Ridge Intro Graveyard Aura"] = {
151645,
},
["Invocar despojador Cazatormentas"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["Apoyo de fuego: Cielos funestos"] = {
151659,
},
["Cielos funestos"] = {
151661,
151694,
},
["Extremidades arqueadas"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["3 explosivos"] = {
151674,
},
["2 explosivos"] = {
151677,
},
["1 explosivo"] = {
151678,
},
["Abolladura de armadura"] = {
151685,
},
["Invocar a los Lobo Gélido"] = {
151688,
},
["Scouting Clues: Quest Accept"] = {
151695,
},
["Follow The Tracks: Quest Accept"] = {
151696,
},
["Invocar a Igrimar"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["Arco de lava"] = {
151720,
},
["Disparo de máquina de guerra"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
174817,
},
["Invocar a tenientes Lobo Gélido"] = {
151728,
},
["Fuego de espetadora"] = {
151730,
},
["¡Uñalido!"] = {
151733,
},
["Explosión de gas"] = {
151735,
},
["Jagahari se une al grupo"] = {
151736,
},
["Acumular gas"] = {
151738,
},
["Invocar foco de hechizo"] = {
151739,
},
["Alcance de cadena"] = {
151740,
},
["Invocar montura lobo gélido"] = {
151741,
151743,
154276,
154277,
162072,
},
["Cadenas atenazantes"] = {
151749,
},
["Engranajes"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["Roca Negra incandescente"] = {
151760,
151762,
151773,
},
["Lanzamiento de piedra de ogro"] = {
151768,
151770,
},
["Roca negra cargada"] = {
151769,
},
["Invocar Roca Negra cargado"] = {
151771,
},
["Mortar Rocket TEST"] = {
151772,
},
["Send General Trigger 30"] = {
151776,
},
["Force Cast Threat List"] = {
151777,
151779,
151781,
},
["Send General Trigger 31"] = {
151778,
151780,
},
["Resguardo purificador"] = {
151782,
151784,
151785,
},
["Tormenta de cadenas"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["Favor de Aku'mai"] = {
151792,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Monstruosidad"] = {
151801,
152273,
},
["Telmor: Summon Blood Golem Guardian"] = {
151802,
},
["Telmor: Maintain Summon - Blood Golem Guardian"] = {
151803,
},
["Launch Task: Kill Stormreavers"] = {
151805,
},
["Cadena tractora"] = {
151806,
316057,
316059,
325882,
},
["Machaque con salto"] = {
151809,
151811,
154889,
154891,
175450,
175451,
183700,
203945,
203946,
203947,
470727,
470756,
1245157,
},
["Bomba congelada"] = {
151810,
152190,
152267,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["Lluvia perforadora"] = {
151813,
151814,
151815,
152884,
424969,
424972,
425001,
},
["Atracción con salto"] = {
151817,
},
["Caída lenta posterior al salto"] = {
151819,
},
["Sometido"] = {
151820,
162671,
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
285689,
288790,
312113,
414396,
469263,
},
["Remove Aura"] = {
151821,
154357,
},
["Invocar espíritus draenei"] = {
151823,
151825,
},
["Martillo de llamas"] = {
151827,
151830,
151832,
151833,
151834,
151846,
151850,
151873,
151882,
},
["Almas esclavas"] = {
151831,
270785,
284291,
},
["Explosión de Horado"] = {
151838,
},
["Boss Emote: Total Time"] = {
151841,
},
["Adam's Hunter's Mark Aura"] = {
151845,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Danger Detector Claxon"] = {
151855,
},
["Golpe tractor"] = {
151856,
},
["Catapultas y uñagrieta"] = {
151857,
},
["Vínculo ígneo"] = {
151859,
151867,
154961,
162308,
},
["Sedal"] = {
151865,
166855,
175303,
247830,
437883,
},
["Fire Line - I'm New"] = {
151866,
},
["Geomancer Visual"] = {
151868,
},
["Acechador"] = {
151869,
200258,
},
["Go go go"] = {
151874,
},
["Extend Trigger"] = {
151876,
},
["Big Plant Death Response"] = {
151877,
},
["Nuke Laughing Skull Credit"] = {
151883,
},
["Morph Powerup: Generic"] = {
151885,
},
["Teletransporte a: Minas Machacasangre"] = {
151895,
169762,
},
["Demostración de dominancia"] = {
151896,
},
["Hacer desaparecer a esbirros"] = {
151901,
},
["See Outcast Chat Bubbles"] = {
151902,
},
["Foso de ascuas llameantes"] = {
151907,
},
["Tirabuzón flamígero"] = {
151911,
151922,
151981,
151982,
151983,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Detonate Visual"] = {
151919,
},
["Montar en lobo gélido"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["Escoria ardiente"] = {
151927,
151946,
151956,
152913,
152918,
152938,
152939,
153227,
163726,
163744,
},
["Baba asquerosa"] = {
151928,
151929,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["Comida preparada"] = {
151931,
},
["Centrarte en el jugador"] = {
151932,
151938,
191157,
191158,
274228,
274229,
},
["Limbflayer Escort Control"] = {
151933,
151939,
},
["Llevar carne"] = {
151936,
408563,
},
["Go go go Charged Visual 2"] = {
151940,
},
["Go go go Charged Visual"] = {
151941,
},
["Shadowmoon Gronn Warning Sound"] = {
151948,
},
["Shadowmoon Gronn Warning Aura"] = {
151950,
},
["Shadowmoon Gronn Threat"] = {
151951,
},
["Shadowmoon Gronn Threat Aura"] = {
151952,
},
["Cristalmancia"] = {
151955,
151958,
},
["Arrastrar ogro"] = {
151959,
},
["Ira del esclavista"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Arrive at Outcast Camp"] = {
151969,
},
["Ojo de Mordresh"] = {
151970,
},
["Shadowmoon Scene - Looming Army"] = {
151972,
},
["Going to Eleven"] = {
151973,
151974,
151975,
151976,
},
["Sujeción con cadenas"] = {
151990,
151991,
152000,
152024,
156173,
156174,
156175,
},
["Espinas de escoria"] = {
151992,
},
["Veneno purulento"] = {
151998,
151999,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["Espinas de obsidiana"] = {
152015,
152037,
152065,
152066,
},
["Mud Effect"] = {
152017,
},
["Suministros Machacasangre"] = {
152022,
152034,
152036,
},
["Brandy caliente de Alterac"] = {
152028,
},
["Forbidden Knowledge: Complete"] = {
152053,
},
["Kura's Vengeance: Complete"] = {
152054,
},
["The Purge of Veil Shadar: Complete"] = {
152055,
},
["Llevar orcos"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["Shadow Orbs (Spawn Spell)"] = {
152064,
170643,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["Boleadora eléctrica"] = {
152073,
152089,
},
["Ping Iskar 0"] = {
152074,
},
["Powerup Visual - Loot - Jump Back"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["Llamas potenciadas"] = {
152091,
152092,
},
["Flung Trap Root"] = {
152093,
},
["Mirada gélida"] = {
152094,
152095,
152096,
},
["Invocar cría de raza gélida"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
},
["Babas acídulas"] = {
152101,
152133,
347273,
},
["Invocar veneno de Aku'mai"] = {
152103,
152104,
152105,
152106,
},
["Grimorio de supremacía"] = {
152107,
},
["Bombardeo con fuego"] = {
152113,
},
["Claridad de voluntad"] = {
152118,
},
["Marcador de destellos"] = {
152125,
},
["Chillido"] = {
152132,
185702,
},
["Throne Room Secondary Condition Aura"] = {
152134,
},
["Throne Room Backup Ogre Aura"] = {
152135,
},
["Optional Boss Killed Cosmetic"] = {
152137,
},
["Reproducir escena de ciclón"] = {
152138,
},
["Fire of Aku'mai Visual"] = {
152140,
},
["Fire of Aku'mai Smoke Visual"] = {
152141,
},
["Vision of Aku'mai Cosmetic"] = {
152142,
},
["Lava Caster Visual"] = {
152148,
},
["What the Draenei Found: Summon Darktalon A"] = {
152149,
},
["Daga flotante"] = {
152153,
},
["Powerup Visual - Drive"] = {
152155,
},
["Summon and Drive Powerup -  Jump Back"] = {
152156,
},
["Wants to Drive - Auto Overharge"] = {
152157,
},
["Ritual de las Sombras"] = {
152158,
160603,
425172,
435471,
1238244,
},
["What the Draenei Found: Summon Darktalon B"] = {
152159,
},
["Nube de bilis"] = {
152160,
152161,
152163,
},
["Drive Powerup, me, auto-charge"] = {
152162,
},
["Cosmetic - Orc Male Carrying Iron Horde Crate 01"] = {
152167,
180808,
180809,
},
["Muerto flotante"] = {
152171,
160467,
178094,
},
["Dominar cristales"] = {
152172,
153162,
},
["Puñetazo giratorio del dragón"] = {
152175,
158221,
196742,
451767,
},
["Patada de fogón"] = {
152177,
},
["Fuego de fogón"] = {
152178,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Wrought Iron Havoc: Black Powder Keg - Explosion"] = {
152197,
},
["Gazebosplosion Aura"] = {
152199,
160468,
},
["Karabor Aftermath Aura"] = {
152205,
},
["Raíces se une al grupo"] = {
152206,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["Parra constrictora"] = {
152210,
152218,
152224,
152231,
152232,
152233,
152287,
},
["Guardaespaldas"] = {
152212,
152213,
188738,
211945,
212145,
213871,
216090,
217849,
218154,
218603,
219995,
220125,
220212,
220814,
221496,
221625,
221713,
222070,
222080,
222365,
222820,
222827,
222842,
222964,
229258,
231701,
},
["Bazofia de múrloc"] = {
152214,
152215,
152303,
},
["Floritura ígnea"] = {
152216,
417772,
426524,
427506,
427507,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["Poder de Equilibrio"] = {
152220,
},
["Euforia"] = {
152222,
331937,
338838,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["Recolección de cristales"] = {
152230,
152345,
152346,
},
["Hidratación curativa"] = {
152241,
152242,
},
["Adaptación"] = {
152244,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
264702,
273890,
273933,
274072,
274073,
274075,
274076,
274079,
336135,
336136,
336145,
336146,
},
["Explosión de metralla"] = {
152247,
152248,
156303,
158695,
158696,
160943,
166675,
166676,
167516,
168910,
170750,
176283,
177001,
221357,
221358,
221432,
221433,
221438,
247923,
247927,
247929,
247932,
247939,
247944,
247949,
251223,
251224,
255641,
268222,
268223,
268224,
273778,
283868,
283869,
465089,
},
["Disparo de pinchos"] = {
152251,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["Sellos potenciados"] = {
152263,
172319,
},
["Climb the Chain Cancel"] = {
152264,
},
["Puñetazo de aguja"] = {
152265,
},
["Paliza perforadora"] = {
152266,
},
["Trial Step Road Sign (Green)"] = {
152272,
},
["Trial Step Road Sign State"] = {
152274,
},
["Cancel Secondary Phase Aura"] = {
152275,
},
["Control de inquina"] = {
152278,
},
["Aliento de Sindragosa"] = {
152279,
155166,
155168,
174552,
175546,
175796,
303753,
1226969,
1231316,
1234304,
1249658,
},
["Ataque de parra"] = {
152282,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["Desmenuzar"] = {
152289,
152322,
152323,
171028,
171032,
374013,
1293909,
},
["So Fast!"] = {
152297,
},
["Salpicadura de cenizas"] = {
152298,
152299,
},
["Múrloc aplastado"] = {
152300,
},
["Ritual de sacrificio"] = {
152308,
156708,
162584,
1306962,
1306965,
},
["Cadenas de espíritu"] = {
152309,
152336,
236361,
239923,
294363,
301674,
329467,
},
["Púrpura sombrío"] = {
152311,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["Sabotear máquina de guerra"] = {
152324,
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["Carga desmoronada"] = {
152329,
152334,
},
["Get the Ogre: Chain to Demon Master"] = {
152330,
},
["Get the Ogre: Captured"] = {
152332,
},
["Get the Ogre: Vehicle Chain Bunny Force Cast"] = {
152337,
},
["Gorgrond - Giant Cauldron - Pick Up Centipede (JP3)"] = {
152340,
},
["Get the Ogre: Wrist Manacles"] = {
152342,
},
["Fuera de control (correa de la Horda de la BlizzCon 6.0)"] = {
152344,
},
["Vuelo del fénix"] = {
152348,
},
["Fuego mediano"] = {
152352,
159946,
},
["Golpe de sierra"] = {
152354,
},
["Granada de fragmentación"] = {
152358,
152359,
},
["Aluvión de lanzas"] = {
152362,
152363,
331718,
331721,
393432,
463193,
},
["Summon Y'kish (Jp3)"] = {
152367,
},
["Tromba de obliterador"] = {
152368,
152371,
152372,
152409,
},
["Carga de obliterador"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["Fuera de control (correa de la Alianza de la BlizzCon 6.0)"] = {
152381,
},
["Armadura de obliterador"] = {
152387,
},
["Ira incontenible"] = {
152393,
152400,
152413,
152415,
152416,
},
["Sharptusk Lake: Maintain Summon - Illona Guardian"] = {
152399,
},
["Talador Farm: Summon Illona Guardian"] = {
152401,
},
["Summon Swiftshadow Attack (Jp3)"] = {
152403,
},
["Send General Trigger 40"] = {
152408,
},
["Aura, Large Blue"] = {
152410,
},
["Aura, Large Green"] = {
152411,
},
["Aura, Large Red"] = {
152412,
},
["Behemoth"] = {
152419,
152420,
},
["Témpano gélido de Bipsi"] = {
152421,
},
["Rafting Visual (Ice)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Llenar barra de progreso"] = {
152435,
152465,
181310,
},
["Invocar Horda de Hierro"] = {
152436,
152450,
152454,
152459,
154642,
156695,
164467,
164472,
},
["Forcecast Summon Iron Horde Wave 1"] = {
152437,
},
["Cancelar barra de progreso"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["Cráter del martillo"] = {
152446,
152449,
152458,
152472,
},
["Visión confusa"] = {
152447,
152448,
152452,
173640,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["Luz sanadora"] = {
152453,
196809,
196817,
198930,
198931,
276724,
430981,
1224761,
},
["Forcecast Summon Iron Horde Wave 3"] = {
152455,
},
["Forcecast Summon Iron Horde Boss Wave"] = {
152460,
},
["Crushto Dies Last"] = {
152463,
},
["Send General Trigger 42"] = {
152464,
},
["Tuning Machine"] = {
152466,
},
["Bastion Rise: Fires Scene"] = {
152467,
},
["Summon Visual Bunny"] = {
152473,
},
["Forcecast Summon Visual Bunny"] = {
152474,
},
["Condenador de furia ígnea"] = {
152475,
152604,
152664,
178626,
178627,
},
["Visual Bunny"] = {
152477,
152482,
},
["Despejar bloques cercanos"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["Final de relámpago"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["Derramar aceite"] = {
152490,
},
["Cartera de bombas"] = {
152496,
152497,
152507,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Powerup - Area Trigger - Checkpoint - OnSpawn"] = {
152504,
},
["Powerup Visual - Checkpoint"] = {
152506,
},
["Powerup - Generic Effect - no zap"] = {
152509,
},
["Trofeo de acechagronns"] = {
152510,
152512,
152513,
152514,
},
["Retirar"] = {
152511,
188362,
207723,
223766,
223815,
223868,
235317,
344016,
},
["Pólvora negra"] = {
152520,
216230,
319175,
319178,
319190,
1269565,
1269634,
},
["Cosmetic - Autoattack Override - 1H Melee Attack"] = {
152522,
},
["Cosmetic - 1H Melee Attack Mainhand"] = {
152523,
},
["Cosmetic - 1H Melee Attack Offhand"] = {
152524,
},
["Suministros quemados"] = {
152525,
},
["Campamento quemado"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["Cabezada"] = {
152530,
},
["Lanzar una cerilla"] = {
152536,
152537,
152596,
},
["Olla de aceite"] = {
152541,
152546,
},
["Check Point Invis, Blue"] = {
152543,
},
["Check Point Invis, Green"] = {
152544,
},
["Check Point Invis, Red"] = {
152545,
},
["Check Point Invis, Purple"] = {
152547,
},
["Check Point Invis, End"] = {
152549,
},
["Pies cubiertos de aceite"] = {
152553,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Shadow Ritual 2"] = {
152557,
},
["Agujero de energía negra"] = {
152558,
152588,
},
["Fuego de barricada"] = {
152559,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Inquietud de refugiado"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["Buscar a defensor de Karabor"] = {
152572,
},
["Matar: Cornada"] = {
152575,
},
["Actualización de movimiento"] = {
152576,
},
["Magmolatus Dies Last"] = {
152582,
},
["Resbalar y caer"] = {
152583,
},
["Estrujamiento"] = {
152584,
153269,
208116,
208118,
208119,
208123,
292897,
},
["Tiempo restante"] = {
152585,
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["Estrujamiento de arañita carboncillo"] = {
152586,
},
["A todo gas"] = {
152597,
152720,
296817,
298626,
298651,
299057,
299060,
299164,
299261,
377696,
},
["Matar: Atropello"] = {
152602,
},
["Aliento de arrabio"] = {
152613,
152614,
152615,
},
["Show Race History"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Matar: Descenso en picado"] = {
152640,
},
["Aviso de mozo de labranza"] = {
152641,
},
["Plantas atacantes"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["Alimaña enjaulada"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["Escudo de arma"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["Escudo explosivo"] = {
152660,
152716,
312872,
},
["Armas de la Horda de Hierro"] = {
152666,
152675,
},
["Invocar uñagrieta"] = {
152667,
},
["Barrido de colmillo"] = {
152668,
152669,
152670,
},
["Cancel Dorogg Encounter Secondary Condition Aura"] = {
152671,
},
["Self Destruction: Client-Side Fire Scene Controller"] = {
152673,
},
["Start Lap"] = {
152676,
},
["Patada con escudo explosivo"] = {
152677,
},
["Aplastar poste de cerca"] = {
152678,
},
["Machaque inverso"] = {
152679,
},
["Encadenar al gronn"] = {
152680,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Shadow Rune 1"] = {
152684,
},
["Shadow Rune 2"] = {
152691,
},
["Ponerse a salvo"] = {
152692,
},
["Shadow Rune 3"] = {
152695,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Purple Dark Banish State"] = {
152704,
},
["Wooden Explosion (Smaller)"] = {
152705,
161458,
},
["Liberar al gronn"] = {
152706,
},
["Bajo ataque"] = {
152714,
262230,
268428,
274901,
282669,
288752,
},
["Sabotear el equipo gronn"] = {
152715,
},
["Summon Red Saberon Servent Snip Scene (Jp3)"] = {
152719,
},
["Summon Saberon Holding Red 000 (Jp3)"] = {
152721,
},
["Summon Saberon Holding Red 001 (Jp3)"] = {
152722,
},
["Summon Saberon Holding Red 002 (Jp3)"] = {
152723,
},
["Golpe lacerante"] = {
152724,
1288485,
1288486,
},
["Saltar a potenciador"] = {
152725,
},
["Invocar cañón de aceite de la Horda de Hierro"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["Magnevacío"] = {
152732,
152736,
152737,
152743,
152752,
},
["Kill Cultists Transform"] = {
152733,
152738,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Sacrifice: Completion Spell"] = {
152739,
},
["Free Yrel: Unarmored 01"] = {
152740,
},
["Pulso congelado"] = {
152746,
153173,
194909,
195750,
},
["Carga férrea"] = {
152747,
152754,
152766,
152798,
152912,
153011,
254162,
254163,
254164,
},
["Montura vinculada"] = {
152751,
152936,
152957,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["Peón armado"] = {
152758,
},
["Últimos estertores"] = {
152759,
180224,
180225,
180820,
182381,
182382,
207655,
207656,
229026,
229028,
229029,
229030,
229031,
249148,
249149,
272796,
278659,
278941,
1232221,
},
["Powerup - Area Trigger - Pitstop - OnSpawn"] = {
152760,
},
["[UNUSED]Niebla de máquinas de guerra: Completar/Abandonar misión"] = {
152761,
},
["DESACTIVADO"] = {
152762,
177394,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["Mod Scale 135-150%"] = {
152765,
},
["Forma de fantasma de Sah'rhee"] = {
152767,
},
["Hora de comer"] = {
152774,
179382,
181936,
181938,
181939,
181940,
181941,
181942,
185199,
185200,
212364,
212373,
212375,
213143,
214275,
214305,
214311,
327027,
327039,
327085,
327086,
327089,
360903,
360904,
360905,
360908,
372803,
1228451,
1228468,
1228470,
1228471,
},
["Ogre Ogre Burning Bright"] = {
152775,
},
["Gronnada"] = {
152777,
152778,
},
["Saludo"] = {
152779,
152780,
152892,
175455,
191515,
191516,
206029,
220291,
220293,
220525,
220526,
307890,
377006,
454618,
454620,
454649,
466501,
},
["Aspecto del guardián"] = {
152782,
},
["Invocar talbuk"] = {
152783,
},
["Scale Gronn"] = {
152784,
},
["Invocar jinete gronn"] = {
152788,
},
["Mod Scale 65-80%"] = {
152790,
},
["Raptar gronn"] = {
152793,
},
["Sobrecogedor"] = {
152794,
358347,
},
["Send Event"] = {
152795,
152802,
152810,
152924,
152926,
152928,
153619,
153633,
153682,
153729,
154141,
154156,
154364,
154366,
154388,
154404,
154704,
154707,
154710,
154770,
155537,
155541,
155547,
155804,
155887,
156024,
156616,
156794,
156808,
156809,
156812,
156813,
156873,
156929,
157046,
157499,
157500,
157565,
158129,
158551,
158552,
158561,
158572,
158582,
158583,
158650,
158651,
158793,
158865,
158868,
159476,
159498,
159764,
159767,
159976,
160023,
160831,
161046,
161047,
161051,
161054,
161055,
161058,
161463,
161490,
161491,
161492,
161743,
161754,
162556,
162564,
162635,
162790,
163380,
163548,
163549,
164382,
164386,
164475,
164633,
164658,
164661,
164679,
164680,
164970,
164992,
165157,
165172,
165270,
165852,
165856,
165992,
166410,
166411,
166412,
166776,
166777,
167658,
167662,
167743,
168053,
168055,
168152,
168220,
168221,
168268,
168497,
168818,
168917,
169296,
169314,
169323,
169347,
169618,
169619,
169915,
169947,
170948,
173198,
173970,
174012,
175081,
179305,
181030,
181109,
181110,
181111,
181898,
182386,
182394,
182396,
182397,
182402,
182403,
182553,
182555,
183177,
183178,
183184,
183186,
183380,
183382,
183387,
183388,
183714,
183716,
184208,
186395,
186664,
186707,
187046,
188834,
189678,
191345,
191356,
196066,
196399,
196825,
196826,
196886,
196887,
197120,
197337,
197338,
197339,
197340,
197519,
199316,
199326,
199605,
199632,
199757,
200096,
201320,
381345,
398596,
},
["Trigger"] = {
152796,
152803,
152811,
152925,
152927,
152929,
154138,
154602,
154603,
154604,
187509,
},
["Forcecast"] = {
152797,
152804,
152826,
153406,
154338,
154342,
154387,
154408,
},
["Vórtice del Vacío"] = {
152800,
152801,
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["Magma inestable"] = {
152806,
},
["Maestro de esclavos Ok'mok"] = {
152807,
153168,
155875,
},
["Huesos traicioneros"] = {
152816,
192557,
274036,
},
["Palabra de las Sombras: flaqueza"] = {
152819,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Invisible Man Transform"] = {
152821,
187027,
195056,
},
["Raptar gronn de la Horda de Hierro"] = {
152823,
},
["Pastoreo"] = {
152825,
207413,
210112,
245298,
245305,
247989,
},
["Mod Scale 20-30%"] = {
152827,
},
["Olvidadizo"] = {
152828,
},
["Invocar tótem de sanación corrupto"] = {
152830,
},
["Corrupted Healing Totem Aura"] = {
152833,
},
["Sanación de tótem de sanación corrupto"] = {
152834,
},
["CC Check"] = {
152844,
},
["Free Yrel: Setting It Up - Summon Cosmetic Slavemaster Ok'mok"] = {
152846,
},
["Break CC"] = {
152851,
},
["Spineling Crevice: Chain to Rangari D'kaan"] = {
152857,
},
["Talador Scene - Beach Explosions"] = {
152861,
},
["Sombra del cuervo"] = {
152862,
},
["Explosión de magma suprema"] = {
152864,
178676,
},
["Danger Detector"] = {
152874,
},
["Zona de peligro"] = {
152875,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["Recogida de talbuks"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["Parapente autoplegable"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["Sigilo sablerón"] = {
152891,
},
["Sanación solar"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["Disfraz de esclavo"] = {
152899,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Self-wrapping Glider Initial"] = {
152901,
},
["Invocar trituradora de la Horda de Hierro descatalogada"] = {
152903,
152904,
161488,
161489,
},
["Crear abalorio de aire"] = {
152906,
},
["Post Turn Update"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["Disipación en masa total"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["Invocar a Beldos"] = {
152920,
153403,
153404,
153446,
},
["Free Yrel: Unarmored 02"] = {
152922,
},
["Free Yrel: Unarmored 03"] = {
152923,
},
["Summon Greatscar Opening Snip Scene"] = {
152931,
},
["Alcance de magma"] = {
152941,
},
["Reinvoke Powerup"] = {
152942,
},
["Atrapar potenciador"] = {
152943,
315643,
316043,
},
["Golpe santificado"] = {
152954,
163559,
163570,
163583,
165064,
165065,
169705,
416075,
416106,
},
["Ataque de cuervo Gran Scar"] = {
152956,
},
["Solución de Gazlowe"] = {
152958,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
177843,
},
["Distorsión de alma"] = {
152960,
},
["Desprendimiento de escombros"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
193267,
193270,
193271,
193273,
198717,
198719,
202059,
202063,
202066,
202092,
202093,
202094,
251059,
259763,
259765,
259766,
304203,
306526,
306529,
349997,
350008,
365802,
365810,
369212,
415506,
415537,
436848,
436849,
452018,
452019,
1286885,
1297940,
1297942,
1297943,
},
["Nova gaseosa explosiva"] = {
152968,
},
["Impacto de viento explosivo"] = {
152969,
},
["Freno"] = {
152970,
},
["Aluvión de mordiscos"] = {
152971,
152972,
},
["Existencia poco ortodoxa"] = {
152976,
},
["Misión de carcelero: aceptar"] = {
152977,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["Saboteador"] = {
152983,
},
["Cañón automático listo"] = {
152984,
},
["Sobrescribir"] = {
152985,
},
["Impacto de viento explosivo + Péndola vertical"] = {
152986,
154943,
},
["Tormenta del Destructor"] = {
152987,
161121,
167819,
167935,
177380,
},
["Últimos ritos"] = {
152992,
174559,
175550,
210226,
210321,
210322,
218425,
218604,
245610,
245622,
304129,
1259482,
1259483,
1264234,
},
["Holy Fill Precast"] = {
152993,
},
["Invocar defensor"] = {
152994,
152996,
318031,
},
["Invocar defensora"] = {
152995,
152997,
},
["Lanzar cayada"] = {
153003,
},
["Spellbar Cast Visual"] = {
153004,
},
["Luz consagrada"] = {
153006,
153024,
156746,
},
["Recuperar tu alma"] = {
153007,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["Desprendimiento de polvo"] = {
153019,
288603,
456177,
},
["Espíritu draenei"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["Potenciador almacenado"] = {
153025,
},
["Ensamblaje de defensa de Auchindoun"] = {
153030,
156885,
156887,
156890,
156893,
},
["Estado de turíbulo"] = {
153031,
},
["Alma restituida"] = {
153033,
},
["Desprendimiento de polvo y rocas"] = {
153036,
},
["Objetivo: Poder de Fuego máximo"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["Fuego y saqueo"] = {
153055,
},
["Romper muro"] = {
153059,
},
["No eres digno"] = {
153060,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Romper roca"] = {
153062,
192148,
286008,
286009,
},
["Eres digno"] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["Energía de vapor"] = {
153066,
},
["Devastación del Vacío"] = {
153067,
153068,
153070,
153072,
313787,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["Invocar trituradora de la Horda de Hierro funcional"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Entrar en turíbulo"] = {
153076,
},
["Arbustos crujientes"] = {
153077,
153102,
153103,
},
["Pincho mortal"] = {
153079,
153089,
162696,
354731,
364926,
},
["Powerup Visual - Fork, Grabbed"] = {
153080,
},
["Powerup Visual - Super Jump, Grabbed"] = {
153082,
},
["Powerup Visual - Rocket, Grabbed"] = {
153085,
},
["Powerup Visual - Blink, Grabbed"] = {
153086,
},
["Powerup Visual - Random, Grabbed"] = {
153087,
},
["A través del espejo"] = {
153088,
327712,
338738,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["Susurros de la Estrella Oscura"] = {
153093,
153094,
},
["Fog of War Machines: Summon Smoke"] = {
153095,
},
["Powerup Visual - Back Jump, Grabbed"] = {
153096,
},
["Powerup Visual - Shrink, Grabbed"] = {
153097,
},
["Powerup Visual - Wander Cloud, Grabbed"] = {
153098,
},
["Powerup Visual - Loot, Grabbed"] = {
153099,
},
["Powerup Visual - Loot - Wander Cloud, Grabbed"] = {
153100,
},
["Powerup Visual - Loot - Jump Back, Grabbed"] = {
153101,
},
["Apariencia de chakram"] = {
153105,
},
["Cuchilla giratoria"] = {
153114,
153123,
153125,
153130,
153131,
153132,
153535,
153536,
153537,
153538,
153544,
153582,
153583,
153584,
153585,
153586,
153587,
153588,
153589,
158190,
175627,
175629,
175638,
175643,
175644,
319689,
324041,
324049,
},
["Morph Last"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Ahogo púrpura sombrío"] = {
153136,
},
["Cuatro vientos"] = {
153139,
156634,
156636,
166623,
166664,
},
["Barum and Melani Escape: Begin"] = {
153140,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Cosmetic - Orc Male Carrying Frostwind Rock A01"] = {
153144,
},
["Barum and Melani Escape: Summon Melani"] = {
153145,
},
["Aceitoso"] = {
153146,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Summon Clickable Quest Box"] = {
153149,
153150,
153151,
},
["Train Depot/Pipeworks Choice"] = {
153152,
153156,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["¡Retirada!"] = {
153157,
191436,
191437,
191439,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["El hallazgo de los draenei: Aceptar"] = {
153159,
},
["Garras destripadoras"] = {
153161,
153163,
},
["Cosmetic - Chains (Base -> Left Hand) - Breaks On Combat"] = {
153166,
},
["Cosmetic - Chains (Base -> Right Hand) - Breaks On Combat"] = {
153167,
},
["Free Yrel: Tracking Her Down - Summon Cosmetic Slavemaster Ok'mok"] = {
153169,
},
["Y'kish se une al grupo"] = {
153171,
},
["Kill Credit - Gorgrond - Giant Cauldron - Y'kish the Wingless Quest - Kill Credit (JP3)"] = {
153172,
},
["Summon Swiftshadow Taxi (Jp3)"] = {
153174,
},
["Metralla ardiente"] = {
153175,
153176,
153180,
153181,
153208,
153211,
153249,
170804,
188893,
460391,
460407,
460415,
460416,
460624,
460625,
},
["Plumas desgarradas"] = {
153177,
153178,
171432,
},
["Launch Wander Cloud Variable Dest"] = {
153179,
},
["Cosmetic - Dwarf Male Carrying Frostwind Rock A01"] = {
153182,
},
["Invocar ancestros"] = {
153183,
153184,
1264356,
},
["Cosmetic - Dwarf Female Carrying Frostwind Rock A01"] = {
153185,
},
["Cosmetic - Worgen Male Carrying Frostwind Rock A01"] = {
153186,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["Cosmetic - Worgen Female Carrying Frostwind Rock A01"] = {
153187,
},
["Cosmetic - Orc Female Carrying Frostwind Rock A01"] = {
153188,
},
["Invocar arakkoa de baja alcurnia"] = {
153190,
170798,
},
["Aura"] = {
153192,
158030,
164341,
164488,
172749,
425472,
1231439,
},
["Unshackled: Slave Carrying Rock Master"] = {
153193,
},
["Unshackled: Cancel Slave Carrying Rock"] = {
153194,
},
["Sobrestante"] = {
153195,
154368,
},
["Nodo de mina"] = {
153196,
153198,
155079,
},
["Supervisar"] = {
153197,
171420,
},
["Zona Arcana"] = {
153199,
157852,
},
["Hoja de la aflicción"] = {
153200,
153216,
153225,
153232,
153236,
153240,
153335,
153369,
153370,
153373,
},
["Línea vertical"] = {
153205,
},
["Línea horizontal"] = {
153206,
},
["Line Triggered"] = {
153207,
},
["Misil demoledor"] = {
153215,
153229,
153230,
153242,
153246,
153767,
153768,
},
["Abandona el vehículo"] = {
153217,
},
["Invocar polvo de sigilo"] = {
153218,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Invocar orco"] = {
153220,
153221,
153222,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Mordisco profundo"] = {
153226,
},
["Látigo vil"] = {
153234,
174872,
177120,
177121,
188011,
188125,
188505,
188512,
213447,
230403,
240914,
247604,
},
["Enterramiento profanado"] = {
153238,
},
["Free Yrel: Tracking Her Down - PC Area Trigger"] = {
153241,
},
["Centipede Invisible Transfrom (JP3)"] = {
153250,
},
["Search and Rescue: Interaction Spell"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["Valor de Beldos"] = {
153258,
},
["Cristal perfeccionado"] = {
153260,
},
["Bendición de Muura"] = {
153261,
},
["Cristal pulido"] = {
153262,
},
["Send General Trigger"] = {
153263,
153264,
153287,
153288,
154983,
157295,
175016,
175073,
175079,
175080,
175211,
175213,
175214,
175249,
},
["Cristal armónico"] = {
153265,
},
["Zona cero"] = {
153267,
153273,
},
["Exhumar las criptas"] = {
153268,
153275,
153276,
},
["Blandito"] = {
153270,
1251020,
},
["Destruir objetos"] = {
153274,
175001,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Camino de la Luz"] = {
153278,
},
["Extrayendo roca Hierro Negro"] = {
153279,
},
["Force Cast"] = {
153281,
153289,
153685,
153765,
154069,
154684,
154984,
155011,
155013,
155391,
155543,
155549,
155563,
155619,
157918,
161705,
161742,
161750,
161779,
164972,
164994,
165175,
169325,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["Astucia de Illona"] = {
153284,
},
["Otorgar energía de vapor"] = {
153290,
},
["Invocar imagen de aprensión"] = {
153291,
153321,
},
["Reabastecimiento Vacío"] = {
153295,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 01"] = {
153298,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 02"] = {
153299,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 02"] = {
153300,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 01"] = {
153301,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 02"] = {
153302,
},
["Chain From Post"] = {
153303,
},
["Summon My Chain"] = {
153304,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 01"] = {
153305,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 02"] = {
153306,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 01"] = {
153307,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 02"] = {
153308,
},
["Disparo aturdidor"] = {
153310,
},
["Muro de viento"] = {
153311,
153314,
153315,
153593,
153594,
153759,
191032,
261468,
261470,
261471,
261472,
261473,
261474,
261934,
261936,
288700,
288701,
288702,
288703,
288704,
288705,
385911,
},
["Chain Post"] = {
153313,
},
["Fosa de los Sacrificios"] = {
153316,
153318,
153333,
153334,
153353,
153382,
153384,
},
["Muerte del goblin del tesoro"] = {
153317,
},
["Soltar moneda"] = {
153319,
178986,
231012,
274572,
},
["Monedas sueltas"] = {
153322,
},
["Aggro Trigger"] = {
153325,
},
["Barrera de cristal"] = {
153326,
},
["Lanzar antorcha altamente explosiva"] = {
153327,
},
["Golpe de cayada"] = {
153331,
},
["Protegido por el Vacío"] = {
153332,
},
["Motorbola"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["Martillo de hierro"] = {
153341,
},
["Mosquete de hierro"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["Cancelar paracaídas"] = {
153347,
339157,
},
["Energía armónica"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["Invocar escoba"] = {
153355,
233158,
236458,
342988,
1261661,
},
["Marcar escoba"] = {
153359,
},
["Free Yrel: Tracking Her Down - Mining Blackiron Rock - Cover"] = {
153361,
},
["Launch Wander Cloud - Find Target"] = {
153367,
},
["Launch Wander Cloud Fixed Dest"] = {
153374,
},
["Tailthrasher Basin: Summon Cosmetic Rangari D'kaan"] = {
153375,
},
["Golpear gong"] = {
153376,
},
["Yrel"] = {
153377,
154197,
},
["Invocar ciempiés de ataque"] = {
153378,
},
["Invocar a Yrel"] = {
153381,
154196,
155895,
155956,
158594,
158617,
158761,
160216,
161108,
162562,
168823,
169241,
169477,
172897,
},
["Energía carmesí misteriosa"] = {
153383,
153388,
},
["Componentes de carrera"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["Cortina de llamas"] = {
153392,
153396,
153400,
213448,
213449,
213450,
},
["Salto al peligro"] = {
153397,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Timer"] = {
153405,
468673,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["Temporizador de bomba"] = {
153409,
1299973,
},
["Test Shadow Bolt Volley"] = {
153410,
},
["Pegajoso"] = {
153413,
448457,
448459,
468955,
},
["Resguardo contra las Sombras"] = {
153415,
177763,
301676,
},
["Despejar energía de vapor"] = {
153417,
},
["Free Yrel: Escape! - Summon Cosmetic Yrel"] = {
153424,
},
["Live Centipede Item Push"] = {
153427,
},
["Can See Sparkles"] = {
153428,
},
["Destellos de huevos de guardián"] = {
153429,
},
["Suelo santificado"] = {
153430,
161457,
289655,
289657,
357481,
387479,
387480,
387486,
387795,
425556,
},
["Free Yrel: Escape! - Quest Accept 01"] = {
153435,
},
["Free Yrel: Escape! - Quest Accept 02"] = {
153436,
},
["Free Yrel: Escape! - Yrel's Armor"] = {
153438,
},
["Greatscar Sleep Visual"] = {
153447,
},
["Cosmetic Channel 01"] = {
153448,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 01"] = {
153449,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 02"] = {
153450,
},
["Cosmetic Channel 02"] = {
153451,
},
["Summon Swiftshadow Attack Bird(Jp3)"] = {
153455,
},
["Free Yrel: Escape! - Quest Abandon"] = {
153462,
},
["Launch Gorgrond Finale Scenario (H)"] = {
153468,
},
["Debug - Garrison - Remove Townie"] = {
153469,
},
["Revientacalaveras"] = {
153470,
160690,
211810,
300296,
369790,
369791,
369792,
1280158,
},
["Debug - Garrison - Remove Townie, 5"] = {
153471,
},
["Debug - Garrison - Spellbar - NPCs"] = {
153472,
},
["Debug - Garrison - Create Townie, Spread, Female"] = {
153473,
},
["Debug - Garrison - Create Townie, Multi"] = {
153474,
},
["Cosmetic Shadow Channel (Left Hand)"] = {
153476,
},
["Receptor de almas"] = {
153477,
153888,
154187,
155327,
177549,
177550,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Mazmorra completada"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["Flema fétida"] = {
153485,
153496,
153680,
153681,
1306381,
1308862,
},
["Reclamar alma"] = {
153486,
153487,
154921,
154925,
272365,
362091,
},
["Atracacielos férreo"] = {
153489,
},
["Mochila lanzalava"] = {
153490,
},
["Llave calavera de esclavista"] = {
153491,
},
["La venganza es mía"] = {
153492,
},
["Colisión malévola"] = {
153499,
},
["Poza vil"] = {
153500,
153616,
183141,
183142,
184235,
184242,
184246,
184626,
186290,
230348,
233294,
233596,
233597,
234330,
236969,
236971,
252170,
},
["Remove Reagents"] = {
153502,
},
["Invocar aggrobots"] = {
153503,
153801,
},
["Summon Distraction Dummy, powermonger,  N"] = {
153504,
},
["Summon Distraction Dummy, powermonger, NE"] = {
153505,
},
["Summon Distraction Dummy, powermonger, NW"] = {
153506,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Powerup Visual - Blank"] = {
153520,
},
["Crear abalorio de sol"] = {
153521,
},
["Crear abalorio de ciclón"] = {
153522,
},
["Flema de peste"] = {
153524,
197785,
201835,
270549,
1259145,
},
["Free Yrel: Escape! - Maraad's Ready State - QZ-S 1 Aura Vision Rq'd"] = {
153532,
},
["Free Yrel: Escape! - Cancel See Maraad's Ready State"] = {
153533,
},
["Free Yrel - Slaves in Line Chains"] = {
153534,
},
["Piedra tribal"] = {
153539,
153540,
153541,
153542,
153543,
},
["Powerup Visual - Pitstop - Tallstrider Basic"] = {
153552,
},
["Tallstrider, Basic Aura"] = {
153566,
},
["Free Yrel: Escape! - D'kaan Summon Controller"] = {
153567,
},
["Free Yrel: Escape! - Summon Cosmetic D'kaan"] = {
153569,
},
["Spellbar - Wanderluster, Tallstrider"] = {
153570,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 01"] = {
153571,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 02"] = {
153572,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Basic"] = {
153573,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Basic"] = {
153575,
},
["Powerup Visual - Pitstop - Powermonger, Tallstrider Basic"] = {
153576,
},
["Flechas"] = {
153579,
153580,
286081,
286082,
286089,
},
["Naaru's Might"] = {
153591,
},
["Paso refulgente"] = {
153592,
},
["Lluvia de cometas"] = {
153595,
153596,
167352,
167361,
216316,
216330,
216332,
216337,
223330,
223331,
228601,
242208,
242210,
242216,
285120,
285126,
285127,
287309,
287313,
287325,
287330,
287405,
320772,
320774,
320775,
320784,
321949,
321951,
321953,
321956,
322478,
326670,
326674,
326675,
329877,
329879,
438609,
1247777,
},
["Machaque atronador"] = {
153599,
269816,
},
["Objetivo de D'kaan"] = {
153601,
},
["Invocar jinete de la Horda de Hierro"] = {
153603,
},
["Purge of Grommar: Black Powder Keg - Explosion - Scalable 6.0"] = {
153615,
},
["Wind Ramp A"] = {
153622,
},
["Cadenas del Vacío"] = {
153624,
153980,
},
["Descarga de acero"] = {
153642,
166996,
169414,
},
["Curar veneno de friavispa"] = {
153669,
154882,
154884,
154887,
},
["Tormenta de piedra"] = {
153670,
153671,
153672,
153708,
153720,
1261266,
1261267,
1261268,
1261303,
},
["Agitar la tierra"] = {
153673,
265709,
},
["Pollo artificiero"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["Suicidio silencioso (Arcano)"] = {
153678,
},
["Aplastamiento terráqueo"] = {
153679,
153732,
153735,
167246,
167514,
},
["Send Trigger"] = {
153683,
},
["Soul Missile Visual"] = {
153684,
},
["Brea necrótica"] = {
153689,
153690,
153691,
153692,
},
["Cadenas de gronn Truenotoño (mano izquierda)"] = {
153695,
},
["Cadenas de gronn Truenotoño (mano derecha)"] = {
153696,
},
["Carga de agua"] = {
153699,
},
["Lucha de gronn Truenotoño"] = {
153700,
},
["Crear mena de hierro draénico"] = {
153702,
},
["Invocar a lobo gélido"] = {
153703,
153830,
},
["Boulder Cosmetic"] = {
153704,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["Liberación de gronn Truenotoño"] = {
153712,
},
["Volátil"] = {
153714,
180456,
180603,
181362,
203027,
217705,
220156,
229971,
237720,
246892,
378125,
388631,
1273104,
1273124,
1273302,
1273303,
1296702,
1303019,
1303027,
1303031,
},
["La luz de su amor"] = {
153715,
},
["Serenar"] = {
153716,
},
["Zancudo de carreras"] = {
153722,
179283,
179750,
},
["Chispa vil"] = {
153725,
153726,
195745,
},
["Fel Spark Periodic Creation"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["Llave de dolor"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["Golpe de lanza"] = {
153737,
},
["El sollozo del mozo"] = {
153738,
154520,
},
["Refugiado a la fuga"] = {
153740,
153744,
154525,
},
["Batería pulsante"] = {
153741,
153751,
},
["Create Area Trigger"] = {
153745,
180949,
180951,
446897,
},
["Latigazo espantoso"] = {
153748,
153750,
},
["Racer, Basic"] = {
153756,
},
["Advertencia de ataque"] = {
153758,
},
["Astillero"] = {
153760,
},
["Garras de Argus"] = {
153762,
153764,
153772,
},
["Invocar a Karmaan"] = {
153763,
},
["Mordisco fuerte"] = {
153769,
153770,
167945,
},
["Crisol Roca Negra"] = {
153771,
154111,
},
["Carga con sacudida"] = {
153774,
},
["Intrusión demoníaca"] = {
153775,
153777,
164127,
164128,
},
["Bombas de Mokrik"] = {
153776,
},
["Estandarte de llamamiento"] = {
153792,
153799,
153803,
174419,
174420,
174421,
303502,
303503,
303506,
},
["Armadura perforada"] = {
153795,
167615,
},
["Event Controller Stack Wave 0"] = {
153796,
165332,
},
["Invocar erupción solar"] = {
153810,
153827,
160964,
},
["Crear mena de plata"] = {
153811,
},
["Crear mena de estaño"] = {
153812,
},
["Crear mena de oro"] = {
153813,
},
["Crear mena de hierro"] = {
153814,
},
["Crear mena de torio"] = {
153815,
},
["Crear mena de veraplata"] = {
153816,
},
["Crear mena de mitril"] = {
153817,
},
["Crear mena de hierro vil"] = {
153818,
},
["Crear mena de adamantita"] = {
153819,
},
["Crear mena de eternio"] = {
153820,
},
["Crear mena de korio"] = {
153821,
},
["Crear mena de cobalto"] = {
153822,
},
["Crear mena de saronita"] = {
153823,
},
["Crear mena de obsidium"] = {
153824,
},
["Crear mena de elementium"] = {
153825,
},
["Crear mena de pirita"] = {
153826,
},
["Granada pegajosa"] = {
153833,
153886,
153889,
153891,
168655,
168659,
168804,
},
["Event Controller Spawn Wave 1"] = {
153835,
},
["Event Controller Stack Wave 1"] = {
153836,
165343,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Crear lengua de víboris"] = {
153838,
},
["Crear liquen antiguo"] = {
153839,
},
["Crear lágrimas de Arthas"] = {
153840,
},
["Crear velo de Azshara"] = {
153841,
},
["Crear carolina"] = {
153842,
},
["Crear brezospina"] = {
153843,
},
["Crear hierba cardenal"] = {
153844,
},
["Crear flor de ceniza"] = {
153845,
},
["Crear ortiga mortal"] = {
153846,
},
["Crear dientes de dragón"] = {
153847,
},
["Crear hojasueño"] = {
153848,
},
["Crear gloria de ensueño"] = {
153849,
},
["Crear raíz de tierra"] = {
153850,
},
["Crear pálida"] = {
153851,
},
["Crear hierba vil"] = {
153852,
},
["Crear hoja de fuego"] = {
153853,
},
["Crear flor de fuego"] = {
153854,
},
["Crear champiñón fantasma"] = {
153855,
},
["Crear trébol de oro"] = {
153856,
},
["Crear sansam dorado"] = {
153857,
},
["Crear espina de oro"] = {
153858,
},
["Crear musgo de tumba"] = {
153859,
},
["Crear gromsanguina"] = {
153860,
},
["Crear flor de corazón"] = {
153861,
},
["Crear setelo"] = {
153862,
},
["Crear espina de hielo"] = {
153863,
},
["Crear mostacho de Khadgar"] = {
153864,
},
["Crear sangrerregia"] = {
153865,
},
["Crear flor exánime"] = {
153866,
},
["Crear vidarraíz"] = {
153867,
},
["Crear marregal"] = {
153868,
},
["Crear cardo de maná"] = {
153869,
},
["Crear salviargenta de montaña"] = {
153870,
},
["Crear flor abisal"] = {
153871,
},
["Crear vid pesadilla"] = {
153872,
},
["Crear loto cárdeno"] = {
153873,
},
["Crear velada"] = {
153874,
},
["Crear musgopena"] = {
153875,
},
["Crear viñaviento"] = {
153876,
},
["Crear alga estranguladora"] = {
153877,
},
["Crear solea"] = {
153878,
},
["Crear cardopresto"] = {
153879,
},
["Crear rosa de Talandra"] = {
153880,
},
["Crear teropiña"] = {
153881,
},
["Crear lirio atigrado"] = {
153882,
},
["Crear jazmín crepuscular"] = {
153883,
},
["Crear colátigo"] = {
153884,
},
["Crear acérita salvaje"] = {
153885,
},
["Crear mena de titanio"] = {
153890,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["Invocar a Susanna"] = {
153900,
153951,
},
["Moler orquídeas de Flor de vida"] = {
153901,
},
["Orquídea de Flor de vida"] = {
153902,
},
["Derviche"] = {
153905,
153907,
364661,
364662,
},
["Debug - Garrison - Spellbar - Objects - Loiter"] = {
153910,
},
["Ping Frostwolves"] = {
153911,
153912,
153919,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Debug - Garrison - Create Object, Seat"] = {
153916,
},
["Debug - Garrison - Create Object, Campfire"] = {
153917,
},
["Teletransportar a 7"] = {
153922,
},
["Explosión blasonada"] = {
153924,
},
["Dar arma draenei"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["Añadir corazón de bestia fluvial"] = {
153928,
},
["Corazón añadido"] = {
153930,
},
["Disparo esparcido"] = {
153931,
},
["Añadir veneno de esporiélago"] = {
153932,
},
["Veneno añadido"] = {
153933,
},
["Añadir fronda venenórea"] = {
153934,
},
["Fronda añadida"] = {
153935,
},
["Tormenta de metralla"] = {
153936,
153941,
153942,
166999,
167000,
167001,
169415,
169416,
169417,
},
["Adam's Hunter's Mark Invisible"] = {
153938,
},
["Aura creciente"] = {
153939,
153940,
},
["Cosmetic - Blue Fog"] = {
153943,
},
["Alma encadenada"] = {
153945,
153993,
154002,
154025,
191896,
191998,
194119,
194497,
194531,
305316,
305320,
307266,
307305,
308216,
312394,
314681,
322675,
327080,
327499,
341361,
341453,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
182400,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Free Our Brothers and Sisters: Cosmetic Slap"] = {
153952,
},
["Invocar vainete"] = {
153953,
153975,
},
["Dar objeto de arma"] = {
153956,
},
["Fronda elegida"] = {
153957,
},
["Polinización"] = {
153958,
153965,
153968,
327334,
367181,
},
["Veneno elegido"] = {
153959,
},
["Hierba elegida"] = {
153960,
},
["Mokrik explota"] = {
153963,
154091,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["Corazón elegido"] = {
153969,
},
["Añadir hierba luniscente"] = {
153970,
},
["Teletransportar a 5"] = {
153972,
},
["Hierba añadida"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["Bastón de almas"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["Obús incendiario"] = {
153981,
},
["Zancaalta mecánico"] = {
153982,
},
["Espíritus rotos"] = {
153991,
153992,
153994,
154000,
174328,
},
["Debug - Garrison - Create Object, Outhouse"] = {
153995,
},
["General Trigger"] = {
153997,
154004,
154005,
154006,
154360,
154601,
154618,
161701,
161708,
161745,
161812,
161853,
161858,
161913,
161949,
162063,
162107,
162464,
162468,
162469,
162492,
162511,
162655,
162721,
162722,
162723,
162724,
162773,
163013,
163014,
163015,
163459,
163461,
164272,
164701,
165252,
175044,
175045,
175046,
175048,
175049,
175050,
175083,
175084,
175201,
175203,
175204,
175205,
175206,
175239,
175242,
175243,
175244,
175251,
175252,
175253,
175254,
175255,
175257,
180738,
180948,
190891,
195316,
197904,
415411,
},
["Aplastahuesos"] = {
153998,
155513,
167107,
259532,
394869,
394886,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Give Item - Iron Horde Weapons"] = {
154007,
},
["Rabia Roca Negra"] = {
154017,
},
["Sin escapatoria"] = {
154021,
154022,
154024,
167492,
167497,
167498,
167499,
311326,
311327,
315930,
315931,
316437,
318458,
435215,
451204,
451210,
470337,
1244037,
1293941,
1330559,
},
["Corte sangriento"] = {
154023,
},
["Estrangulación"] = {
154026,
},
["Defensor"] = {
154027,
154051,
402500,
402678,
},
["Mediador"] = {
154028,
154050,
},
["Destello luminoso"] = {
154029,
154031,
154032,
154034,
154044,
156091,
156097,
156099,
165782,
1253531,
1253840,
},
["Kill Credit - Shadowmoon Valley 6.0 - Iron Horde -  Quest: Enslaved Draenei - Kill Credit (JP3)"] = {
154030,
},
["Espíritu rebelde"] = {
154033,
},
["Explosión de soltar bomba"] = {
154035,
},
["Smart Heal Change"] = {
154036,
},
["Teletransportar a 12"] = {
154037,
},
["Vapuleo frenético"] = {
154039,
154041,
},
["Invocar a Thaelin Yunquenegro"] = {
154040,
154042,
},
["Suelo llameante"] = {
154043,
236842,
},
["Teletransportar a 3"] = {
154046,
},
["Teletransportar a 9"] = {
154048,
},
["Llamar monstruos agregados"] = {
154049,
156791,
},
["Magi"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["Lógica de teletransporte"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["Anacoreta"] = {
154065,
154082,
},
["Montar en base de cañón Hierro Umbrío"] = {
154071,
},
["Haz"] = {
154072,
154074,
173303,
173304,
182908,
183062,
193372,
193373,
194180,
194261,
194262,
194272,
194463,
194468,
194523,
194953,
196366,
200077,
200081,
201042,
201043,
202046,
213218,
218431,
218433,
221153,
266972,
266973,
266992,
266993,
266994,
267807,
286503,
286504,
306314,
306904,
306905,
306907,
306908,
306909,
306912,
306913,
306914,
308089,
328370,
328412,
328720,
331216,
331503,
336218,
336482,
336547,
336554,
376763,
401173,
406466,
462399,
1252127,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Hologramizar"] = {
154084,
154806,
155059,
179375,
201239,
207408,
449225,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 1)"] = {
154085,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 2)"] = {
154086,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Right Head"] = {
154087,
},
["Vorkatex"] = {
154088,
},
["El primogénito - Restablecer"] = {
154089,
},
["Disparo de escopeta"] = {
154090,
},
["Save Wolf Home: Go To Wor'gol Step Complete 01"] = {
154092,
},
["Save Wolf Home: Go To Wor'gol Step Complete 02"] = {
154093,
},
["Trampa de pálido"] = {
154094,
},
["Save Wolf Home: Zhakta Slain Step Complete 01"] = {
154095,
},
["Save Wolf Home: Zhakta Slain Step Complete 02"] = {
154096,
},
["Invocar trampa"] = {
154097,
},
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["Crisoles Roca Negra y sus usos"] = {
154100,
},
["Save Wolf Home: Korhol Slain Step Complete 01"] = {
154101,
},
["Save Wolf Home: Korhol Slain Step Complete 02"] = {
154102,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 01"] = {
154103,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 02"] = {
154104,
},
["Forcecast Summon Blackrock Elemental"] = {
154105,
},
["Invocar elemental Roca Negra"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["Machaque ígneo"] = {
154110,
154113,
154115,
154132,
},
["Invocar pálido"] = {
154112,
154116,
154117,
154146,
},
["Purge of Grommar Scene - Garrosh and Ner'zhul"] = {
154122,
},
["Debug - Garrison - Create Townie, Infirmary"] = {
154123,
},
["Test - Safe Fall"] = {
154124,
},
["Debug - Garrison - Create Object, Infirmary, Cot"] = {
154126,
},
["Debug - Garrison - Spellbar - Objects - Blacksmith"] = {
154127,
},
["Debug - Garrison - Spellbar - Objects - Infirmary"] = {
154128,
},
["Debug - Garrison - Create Object, Infirmary, Operating Table"] = {
154133,
},
["Corpses - Daggermaw Ravine"] = {
154143,
},
["Corpses - Gronn Grotto"] = {
154144,
},
["Tromba de hierro"] = {
154145,
154153,
154154,
154155,
167856,
167857,
169311,
169312,
},
["Botón de escape"] = {
154148,
},
["Haz de luz"] = {
154150,
1224345,
1233876,
1287905,
},
["Invocar a Rok'nar"] = {
154151,
155104,
},
["Periodic Trigger"] = {
154157,
154365,
154367,
154405,
154600,
154625,
154682,
154703,
154705,
154706,
154708,
154709,
154711,
154712,
154771,
155538,
155542,
155548,
155888,
158447,
161464,
161702,
161709,
161744,
161746,
161755,
161756,
164387,
164388,
164487,
164659,
164662,
164681,
164971,
164993,
165173,
166804,
169324,
182736,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["Acero fundido"] = {
154160,
385273,
385281,
385292,
398086,
398096,
},
["Crear lingote de acero draénico"] = {
154161,
},
["Play Karabor Shield Event"] = {
154166,
},
["Summon Crucible Spell Focus"] = {
154167,
},
["Blacksmithing Daily Cooldown Targetting"] = {
154168,
},
["6.0 Archaeology - Dig site discovery"] = {
154169,
},
["Kaliri maduro"] = {
154180,
},
["Potenciar pájaro de guerra"] = {
154181,
154182,
156042,
156043,
156045,
167849,
167850,
167851,
167852,
167853,
},
["TEST"] = {
154184,
165726,
1271428,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["Centinela de alerta de llamamiento a las armas"] = {
154190,
},
["Colisión de la oscuridad"] = {
154191,
154192,
},
["Spotlight Visual"] = {
154198,
},
["Eliminar invocaciones de estandarte"] = {
154199,
},
["Colisión de marea"] = {
154202,
154206,
154207,
154208,
154210,
154212,
259370,
259373,
259376,
427694,
},
["Invocar a Pezuña Trueno"] = {
154204,
},
["Invocar a Roka"] = {
154205,
},
["Muerte de centinela"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["Centinela inactivo"] = {
154213,
},
["Alerta de llamamiento a las armas"] = {
154215,
},
["Nova de sanación solar"] = {
154216,
},
["Devolver a Roka"] = {
154220,
},
["Explosión vil"] = {
154221,
167092,
178837,
209017,
222156,
239635,
239636,
},
["Salpicadura de látigo"] = {
154224,
167439,
188281,
},
["Fin de la supervisión"] = {
154225,
},
["Brillo de runa"] = {
154226,
},
["Debug - Garrison - Create Townie, Infirm Follower"] = {
154229,
},
["Debug - Garrison - Hover"] = {
154230,
},
["Esporas pegajosas"] = {
154231,
154233,
154234,
154249,
154250,
154251,
154252,
154254,
},
["Debug - Garrison - Create Object, Blacksmith, Worktable"] = {
154236,
},
["Cosmetic - Drink On Ground State"] = {
154242,
},
["Durotan Area Trigger"] = {
154245,
},
["Debug - Garrison - Create Object, Blacksmith, Ingot"] = {
154246,
},
["Piedra de chamán: Bendición del lobo"] = {
154253,
154274,
},
["Bendición del lobo"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["Piedra de chamán: Espíritu del lobo"] = {
154259,
154275,
155347,
},
["Furia radiante"] = {
154261,
154262,
154264,
154301,
155525,
157786,
157787,
157788,
157789,
299093,
},
["Cadena del celador"] = {
154263,
154639,
154683,
154831,
},
["Poder descontrolado"] = {
154265,
317727,
},
["Montar en raíces"] = {
154278,
},
["Ritual de Ner'zhul"] = {
154281,
154966,
155023,
163882,
},
["Debug - Garrison - Create Townie, Infirm Follower, Operation table"] = {
154282,
},
["Cosmetic - Chains (Hand Right to Breath)"] = {
154283,
},
["Cosmetic - Chains (Hand Left to Breath)"] = {
154284,
},
["Force Demon Creator to Generate Orc Circle Cheer Event"] = {
154285,
154286,
},
["Mordresh Leash Aura"] = {
154287,
},
["Debug - Garrison - Create Object, Infirmary, Crate"] = {
154289,
},
["Conducto de poder"] = {
154294,
154315,
166168,
177587,
},
["Sobradamente alimentado"] = {
154295,
},
["Interrumpir conducto"] = {
154296,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["Cadenas totalmente genéricas"] = {
154298,
},
["Suicide, Always"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["Sellar conducto"] = {
154302,
154900,
154901,
},
["Aparecido vinculado"] = {
154303,
154310,
154355,
154369,
},
["Play 'The Beginning of the End' Event"] = {
154304,
154308,
},
["Debug - Garrison - Create Townie, Spread, Infirmary"] = {
154305,
},
["Debug - Garrison - Create Townie, Spread, Blacksmith"] = {
154306,
},
["Debug - Garrison - Create Object, Infirmary, Books"] = {
154307,
},
["Debug - Garrison - Infirmary - IV Visual"] = {
154309,
},
["Resuello estancado"] = {
154311,
154377,
154379,
},
["Quijade"] = {
154312,
},
["Calavera azotadora"] = {
154313,
},
["Caraganta"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Regenerando"] = {
154317,
154398,
291944,
1255966,
},
["Kill Credit: 'The Beginning of the End'"] = {
154318,
},
["Chest Bump NPC"] = {
154319,
},
["Debug - Garrison - Infirmary - IV tube"] = {
154320,
},
["Play Ner'zhul Ritual On State"] = {
154321,
},
["Alma desatada"] = {
154329,
1305631,
},
["Invocar a Tess Cringrís"] = {
154330,
154344,
},
["Pegote putrefacto"] = {
154333,
154334,
154336,
154383,
154384,
154431,
},
["Invocar a Kadus"] = {
154337,
154406,
},
["Last Steps: Cancel Scene"] = {
154339,
},
["Debug - Garrison - Create Object, Infirmary, IV with Docking Station"] = {
154340,
},
["General Trigger 20 (Target Self and Summons)"] = {
154341,
},
["Debug - Garrison - Push Advert - Dehydrate (NOT WORKING. NEEDS UNIQUE SCRIPT)"] = {
154348,
},
["Venomshade Copy Damage Aura"] = {
154349,
},
["Augurio de muerte"] = {
154350,
154351,
154352,
154353,
175988,
177691,
},
["Terrores psíquicos"] = {
154354,
154356,
154359,
154362,
154382,
},
["Sanar a los pasajeros al 100%"] = {
154358,
},
["Administrar poción"] = {
154361,
272656,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["Invocar a Hemma"] = {
154380,
},
["Montar en Rocapezuña"] = {
154385,
154389,
},
["Inspeccionando"] = {
154390,
220521,
243391,
254961,
254964,
254965,
254969,
261760,
272150,
305145,
324762,
330057,
330059,
360275,
364503,
364546,
367384,
372637,
373505,
373506,
373507,
373508,
389418,
407514,
410145,
414269,
414276,
425209,
434291,
443244,
465561,
471327,
472790,
1213851,
1226498,
1226691,
1229291,
1229748,
1235090,
1235093,
1235095,
1240410,
1245378,
1245439,
1246358,
1264570,
1264617,
1280536,
1286960,
1293906,
},
["Explosión solar"] = {
154396,
165473,
275344,
312987,
312988,
312990,
},
["Invocar a Hemma y Kadus"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["Calor húmedo"] = {
154409,
},
["Lanzamiento de lanza de Lobo de Hierro"] = {
154412,
},
["Atravesado por una lanza"] = {
154413,
353868,
404847,
},
["Hojas de acero"] = {
154417,
327378,
},
["Haces de luz"] = {
154420,
158556,
158557,
198737,
233143,
241623,
241627,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["Poder de los ancestros"] = {
154423,
154424,
154425,
154426,
155055,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["Púa de magnetita"] = {
154428,
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["Reprensión naaru"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Invocar a Alatrix"] = {
154437,
},
["Shadowy Ghost Cosmetic Spawn Spell Purple"] = {
154441,
},
["Thunderfall: Torash and Karg 01"] = {
154443,
},
["Reproducir escena de Ga'nar"] = {
154446,
},
["Nova de metralla"] = {
154448,
},
["Vinculador de almas"] = {
154452,
},
["Child of Fury - Credit"] = {
154456,
},
["Sobrecarga de glándula"] = {
154460,
154473,
},
["Ola de sanación ancestral"] = {
154461,
},
["Ritual de huesos"] = {
154462,
154468,
154469,
154559,
154671,
156312,
160445,
160537,
168639,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["Montar en madre jabalí"] = {
154465,
},
["Desmontar de madre jabalí"] = {
154466,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
365932,
},
["Aprender especialización de ciudadela: Portal de regreso"] = {
154471,
},
["Luz del cristal"] = {
154472,
154492,
},
["Dar arma"] = {
154475,
154485,
267503,
267577,
267594,
326069,
329920,
},
["Invocar a Zanky Puñoinfecto"] = {
154476,
},
["Aparición de cría"] = {
154479,
},
["Summon Cocoon Spiderling Attack"] = {
154484,
},
["Summon Cocoon Dead Skeleton"] = {
154486,
},
["Launch Frostfire Finale Scenario"] = {
154487,
},
["Cuernos perforadores"] = {
154489,
199151,
},
["Valentía"] = {
154493,
434037,
},
["Spawn Ghosts Visual"] = {
154494,
},
["Pozo de almas"] = {
154507,
154509,
154510,
167291,
167296,
167305,
308427,
335542,
},
["Bazofia tóxica"] = {
154508,
},
["Calidez"] = {
154511,
154513,
288394,
372801,
390160,
398118,
398849,
423811,
441110,
441112,
441115,
441118,
1295528,
},
["Invocación de pozo de almas"] = {
154512,
},
["Champiñón"] = {
154515,
154517,
154595,
179123,
179125,
1327493,
1327496,
1327497,
},
["Champiñones parasitantes"] = {
154519,
},
["Suspiro mortal"] = {
154522,
154523,
154533,
},
["Someter voluntad"] = {
154527,
},
["Esporas parasitantes"] = {
154536,
154541,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["Trabajo, trabajo"] = {
154542,
},
["Terror chirriante"] = {
154543,
},
["Debug - Garrison - Create Object, Guardpost - Brazier"] = {
154544,
},
["Debug - Garrison - Spellbar - Objects - Guards"] = {
154545,
},
["Debug - Garrison - Face Your Direction, unit Target"] = {
154551,
},
["Debug - Garrison - Face Your Direction, object Target"] = {
154553,
},
["Disparo de matapulta"] = {
154556,
154557,
155263,
155264,
162710,
162711,
},
["Summon Client-Side Scene: Orc Boat to Wor'gol"] = {
154558,
},
["Crecimiento de champiñón"] = {
154560,
154561,
174532,
174533,
174534,
178951,
},
["Weezer Ability Timer"] = {
154564,
},
["Rompeguardia"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["Champiñón detonante"] = {
154571,
163777,
163796,
163813,
163815,
},
["Soul Reaper Visual"] = {
154572,
},
["Invocar a Thrall, Drek'Thar y Oreja Sabia"] = {
154573,
},
["Debug - Garrison - Create Townie, Vendor"] = {
154574,
},
["Debug - Garrison - Create Bunny, Vendor"] = {
154578,
},
["Debug - Garrison - Remove Bunny"] = {
154579,
},
["Debug - Garrison - Remove Bunny, 5"] = {
154580,
},
["Launch Quest The Spider's Venom"] = {
154581,
},
["Debug - Garrison - Create Bunny, Gather Cats"] = {
154582,
},
["Debug - Garrison - Spellbar - Bunnies"] = {
154583,
},
["Debug - Garrison - Push Advert - Catnip"] = {
154586,
},
["Cancelar invocación de Thrall, Drek'Thar y Oreja Sabia"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["Portal de Kilrogg"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["Perderlo todo"] = {
154599,
},
["Energize Periodic"] = {
154607,
},
["Summon Vehicle"] = {
154609,
},
["Summon Illona Vehicle"] = {
154610,
},
["Bioesporas"] = {
154611,
},
["Secretos del champiñón"] = {
154614,
},
["Aura de detención de invocación de Drek'Thar"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["Lleno de esporas"] = {
154621,
1231626,
},
["Ping Leafreader"] = {
154622,
},
["Alivio de Vacío"] = {
154623,
165031,
},
["Lanzar piezas de máquina"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["Comer espora"] = {
154629,
},
["Esporado"] = {
154630,
},
["Meneo descomunal"] = {
154632,
},
["Reproducir escena: Ga'nar llega a la playa"] = {
154634,
},
["Visiones de perdición"] = {
154635,
154636,
},
["Invocar a Oreja Sabia"] = {
154637,
154638,
156207,
},
["Escena de fundición"] = {
154640,
},
["Invocar refuerzos de la Horda de Hierro"] = {
154643,
154644,
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Invocar a Drek'Thar, Thrall"] = {
154650,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["Fundición - Marcar"] = {
154654,
},
["Activar torreta"] = {
154659,
165401,
},
["Profecía oscura"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
347106,
461126,
461128,
},
["Fresquito"] = {
154662,
},
["Colocar mina terrestre"] = {
154664,
160068,
},
["Seguidor: Forjadora de armas Na'Shra"] = {
154672,
},
["Invocar a Durotan y Thrall"] = {
154673,
},
["Invocar depósito de hierro fantasma"] = {
154675,
},
["Invocar depósito de trillium"] = {
154676,
},
["Invocar depósito de acero vivo"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["Cansadito"] = {
154685,
},
["Gesta de la Cumbre de Roca Negra"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Apisonadora trituradora"] = {
154694,
},
["Asesinadora trituradora"] = {
154696,
},
["Cañón triturador"] = {
154697,
},
["Mortero triturador"] = {
154698,
},
["Flameadora trituradora"] = {
154699,
},
["Crear tonque inferno"] = {
154701,
},
["Debug - Garrison - Create Bunny, Noodle Cart Vendor Station"] = {
154714,
},
["Debug - Garrison - Noodle Cart, Loiter Bunny"] = {
154717,
},
["Arm Tuurem Refugees: Interaction Spell"] = {
154721,
},
["Armado"] = {
154722,
165949,
179670,
192444,
196769,
265491,
267489,
278786,
291154,
291557,
350079,
396653,
441767,
453441,
472815,
},
["Géiser de almas"] = {
154724,
154727,
154737,
154739,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["Martillo de celador"] = {
154729,
154730,
154738,
154740,
154741,
154773,
154775,
154852,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["Ritual de destrucción"] = {
154733,
154734,
154735,
154805,
154822,
154823,
154974,
171717,
},
["Agudeza arcana"] = {
154742,
},
["Machacatierra"] = {
154749,
154757,
154764,
},
["Debug - Garrison - Visual - Eating Noodles"] = {
154750,
},
["Soul Geyser Visual"] = {
154751,
154752,
154753,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Helga - Kill Credit (JP3)"] = {
154754,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["Espíritu de los Lobo Gélido"] = {
154760,
},
["Sistema inmunológico débil"] = {
154761,
},
["Invocar alma ancestral"] = {
154763,
},
["Invocar esporas"] = {
154765,
},
["Derribar el cañón"] = {
154776,
154777,
154778,
154783,
},
["Salvar a un volen"] = {
155122,
},
["Debug - Garrison - Suppress Advert - Converse"] = {
154779,
},
["Debug - Garrison - Suppress Advert on Self - Converse"] = {
154780,
},
["Sufrimiento antiguo"] = {
154781,
},
["Escudo de Jagahari"] = {
154782,
},
["Invocar vinculador de espíritus"] = {
154784,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["Dar el paso"] = {
154787,
},
["Inmunidad infalible"] = {
154788,
},
["Vinculador de espíritus"] = {
154789,
},
["Ola de almas"] = {
154790,
154794,
326970,
326972,
326979,
327008,
327009,
434711,
435802,
439851,
442664,
443404,
455804,
455857,
},
["Talismán de Jagahari"] = {
154791,
154792,
},
["Animación sigilosa"] = {
154795,
},
["Toque de Elune: día"] = {
154796,
},
["Toque de Elune: noche"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["Sal de roca"] = {
154807,
},
["Montar en parra"] = {
154812,
},
["Invocar loto de escarcha"] = {
154816,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Bomba de esporas"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
231468,
},
["Parra sanadora"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["Lanzar talismán"] = {
154833,
},
["Dividir alma"] = {
154834,
224364,
224373,
},
["División de alma"] = {
154835,
322557,
340707,
1306147,
},
["Ola de espíritus"] = {
154836,
1305638,
},
["Desencadenar almas"] = {
154837,
154839,
},
["Pandilla de ratas"] = {
154838,
230240,
270208,
},
["Estasis de Vacío"] = {
154840,
160633,
174223,
251353,
251354,
1288128,
1291511,
},
["Capture Point - Defending"] = {
154847,
},
["Debug - Garrison - Visual - Fishing"] = {
154848,
},
["Debug - Garrison - Create Object, Fishing Bucket"] = {
154861,
},
["Invocar cadáveres"] = {
154862,
155461,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["Premio: volen asustado"] = {
154871,
},
["Send Durotan Cheer Event"] = {
154872,
},
["Comprobar cámara"] = {
154874,
154877,
154878,
154879,
},
["Play 'Crystal Assignments' Event"] = {
154875,
},
["Play Client-Side Scene: Orcs Wor'gol to Bladespire"] = {
154881,
},
["Recalibrar mecanismo de encañonado"] = {
154886,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["Protocolos de seguridad"] = {
154894,
},
["Invocar a Velen"] = {
154895,
155892,
155906,
155915,
155955,
158760,
241568,
244641,
245499,
},
["Madre jabalí Kuu'rat"] = {
154897,
},
["Cacofonía de truenos"] = {
154899,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["Holograma de Argus"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["Invocar experto en Kil'jaeden"] = {
154908,
},
["Invocar experto de Velen"] = {
154909,
},
["Invocar experto naaru"] = {
154910,
},
["Invocar experto de accidente"] = {
154911,
},
["Invocar a experto Argus"] = {
154912,
},
["Furia de Ga'nar"] = {
154913,
},
["Tajo de lava"] = {
154914,
154915,
155297,
155314,
155318,
155357,
247084,
},
["Fabricar prisma de defensa"] = {
154917,
154918,
},
["Invocar Mini Portal Oscuro"] = {
154919,
},
["Aura de alma"] = {
154920,
351471,
},
["Pacto vital"] = {
154923,
154924,
159308,
159309,
159317,
159320,
159353,
},
["Invocar familiar de pacto vital"] = {
154926,
},
["Sacrificio de pacto vital"] = {
154927,
159310,
},
["Tempestad oscura"] = {
154928,
154929,
154930,
154931,
1272583,
},
["Play Scene"] = {
154933,
155901,
158199,
158286,
158380,
161174,
161175,
161758,
161759,
161760,
161762,
162060,
163413,
166523,
166524,
167257,
169788,
170312,
172784,
187864,
357162,
357292,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Populate, Plateau - Infirmary"] = {
154939,
},
["Debug - Garrison - Populate, Plateau - Blacksmith"] = {
154940,
},
["Play 'Moonbeam' Event"] = {
154941,
},
["Run In"] = {
154944,
},
["Apply Area Trigger"] = {
154945,
},
["Desalmado"] = {
154947,
319539,
},
["Inmovilizar"] = {
154951,
154956,
155365,
155376,
210394,
210395,
210396,
210400,
210416,
210426,
210444,
210700,
210704,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["Invocar cristal de alma"] = {
154958,
},
["Inmovilizado"] = {
154960,
210399,
394498,
},
["Almanado"] = {
154967,
154971,
154973,
154976,
},
["Recuperación de alma"] = {
154972,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Ner'zhul's Ritual"] = {
154979,
154985,
154995,
},
["Aliento infernal"] = {
154988,
154989,
154991,
154997,
154998,
155026,
392284,
},
["Segar"] = {
154992,
155734,
184476,
184478,
184479,
184558,
184632,
184635,
184652,
247492,
259848,
337392,
337576,
342559,
345447,
345448,
403730,
434412,
1220859,
1223815,
1223830,
1223832,
1223838,
1223839,
1223840,
1223870,
1225823,
1226019,
1226731,
1228053,
1228055,
1228056,
1261679,
1295749,
1301136,
1301137,
1301138,
1301139,
1301140,
1311839,
1311840,
1311841,
},
["Fuego envolvente"] = {
154996,
155025,
155029,
155031,
155056,
},
["Invocar a Ormus"] = {
155001,
},
["Invocar redención"] = {
155002,
250859,
},
["Torrente de las Sombras"] = {
155014,
155015,
155016,
155018,
},
["Skull Eater Cosmetic"] = {
155021,
},
["Cadenas de esclavización"] = {
155024,
},
["Colmillos abrasadores"] = {
155028,
411730,
},
["Carne chamuscada"] = {
155030,
318565,
},
["Garras monstruosas"] = {
155032,
},
["Flagelo monstruoso"] = {
155033,
283091,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["Invocar a Orac"] = {
155035,
},
["Bomba de alma"] = {
155036,
346592,
346593,
346594,
346596,
346597,
346598,
346622,
346623,
},
["Poder de fortificación"] = {
155040,
158012,
},
["Cuerno de guerra de maestro de arena"] = {
155042,
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Invocar cachorro de lobo gélido"] = {
155045,
},
["Hechizo de interacción"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["Chamusquina"] = {
155049,
345705,
},
["Carga de gladiador"] = {
155054,
417940,
417941,
},
["Charco de magma"] = {
155057,
164173,
164177,
164189,
215679,
283957,
374545,
374554,
391476,
},
["Desgarrar y rasgar"] = {
155060,
155061,
155066,
155385,
155515,
155567,
162279,
162283,
162284,
162285,
190177,
204053,
265151,
270979,
1290981,
1290982,
},
["Bloody Explosion Front"] = {
155063,
},
["Reavivar"] = {
155064,
185828,
225814,
253193,
374573,
},
["Garra destripadora"] = {
155065,
},
["Derribado"] = {
155068,
172631,
187762,
227567,
282514,
296829,
297911,
378118,
430865,
451306,
471265,
471269,
1293353,
},
["Aliento calcinador"] = {
155074,
155745,
},
["Dueño de la ciudadela"] = {
155075,
},
["Grieta de suelo vil"] = {
155076,
228656,
228657,
},
["Golpes sobrecogedores"] = {
155077,
155078,
},
["Tajo infernal"] = {
155080,
158953,
1245388,
1245389,
},
["Invocar araña de hielo"] = {
155082,
},
["Quitar collar de esclavo"] = {
155083,
},
["Cosmetic - Sit (Anim Kit)"] = {
155085,
},
["Draenei Camp Explosion (Flag Quest)"] = {
155086,
},
["Play Client-Side Scene: Draenei Camp Explosion (Beach)"] = {
155087,
},
["Almeja de Draenor gigante"] = {
155089,
},
["Invocar a la madre de Tiritola"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["Hoja de iniciado"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Gathering"] = {
155095,
},
["Exclamación amarilla"] = {
155096,
155098,
196230,
196231,
},
["Ira del gronn"] = {
155097,
155099,
},
["Liberando"] = {
155103,
159378,
178389,
188455,
188462,
189457,
192217,
192387,
192493,
194321,
195039,
207930,
212117,
222387,
222693,
230905,
231196,
233758,
233792,
245621,
247890,
251546,
251744,
252674,
252830,
253096,
254830,
254869,
254972,
254991,
255889,
256330,
257256,
257991,
258632,
258654,
260624,
261753,
264831,
276750,
276760,
285718,
289185,
291308,
294518,
296317,
297416,
300656,
302472,
312914,
317764,
319761,
327913,
327914,
338710,
348919,
354178,
360445,
369194,
369389,
369390,
369440,
369914,
370089,
370488,
371064,
372301,
374541,
374888,
374951,
375292,
376242,
385177,
386807,
386936,
400409,
430809,
433001,
433596,
440460,
445796,
449497,
457538,
461070,
468614,
470913,
473832,
474643,
474646,
1222952,
1223691,
1223692,
1234215,
1235167,
1254397,
1257538,
1259357,
1265303,
1272843,
1280243,
1287193,
1288072,
1313207,
},
["Escudo abisal"] = {
155110,
155113,
156729,
},
["Holograma personal"] = {
155111,
162214,
},
["Flagelo de guadaña"] = {
155112,
155115,
},
["Debug - Garrison - Fullfill  Need Value: Converse"] = {
155116,
},
["Debug - Garrison - Face Me if Not Sitting"] = {
155120,
},
["Debug - Garrison - Get Sit State"] = {
155121,
},
["Volen asustado rescatado o muerto"] = {
155124,
},
["Climbing Rope Aura"] = {
155125,
},
["Cuerda de escalar"] = {
155126,
},
["Cadenas de cautividad"] = {
155136,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["Arañas"] = {
155139,
},
["<Pool Pony>"] = {
155142,
},
["Debug - Garrison - Target Stays in Place, 5 seconds"] = {
155143,
},
["Rafting Visual (Pool Pony)"] = {
155144,
},
["Aumento de poder"] = {
155147,
428064,
},
["Avivar"] = {
155148,
309019,
1254194,
},
["Vacío térmico"] = {
155149,
1247729,
1247730,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["Flowerpicker's Mark"] = {
155154,
},
["Abrir jaula de cría"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["Escudo de tierra reactivo"] = {
155171,
155173,
156966,
},
["Cosmetic (Dead)"] = {
155184,
},
["Contención"] = {
155185,
155265,
155266,
155267,
224182,
266319,
304179,
334533,
1231675,
},
["Cauterizar heridas"] = {
155186,
392638,
},
["Aparato de supresión"] = {
155203,
},
["Desencadenar protodragón"] = {
155205,
},
["Machaque intimidatorio"] = {
155206,
},
["Reventar"] = {
155209,
155239,
158259,
173764,
221864,
269416,
269420,
278029,
283543,
291907,
},
["Remove Invisibility"] = {
155210,
},
["Invocar amalgama oscura"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["Destruir suministros de minería"] = {
155218,
},
["Semillas de disonancia"] = {
155219,
155220,
},
["Lobo solitario"] = {
155228,
164273,
295390,
},
["Palma de avalancha"] = {
155230,
},
["Corrupción eliminada"] = {
155231,
155232,
},
["Durmiente"] = {
155233,
160641,
180159,
255700,
305362,
319129,
327456,
335864,
336357,
373634,
384085,
426987,
426988,
428042,
442224,
446123,
468790,
1235986,
1246822,
},
["Tempestad de alma"] = {
155234,
155258,
155261,
155293,
155303,
155350,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["Pistón izquierdo"] = {
155243,
},
["Flowerpicker Homage - Talador"] = {
155244,
},
["Flowerpicker Homage - Frostfire Ridge"] = {
155249,
},
["Flowerpicker Homage - Gorgrond"] = {
155250,
},
["Flowerpicker Homage - Nagrand"] = {
155251,
},
["Flowerpicker Homage - Shadowmoon Valley"] = {
155252,
},
["Flowerpicker Homage - Spires of Arak"] = {
155253,
},
["Flowerpicker Homage - Tanaan Jungle"] = {
155254,
},
["Pistón derecho"] = {
155255,
},
["Invocar a Rakla"] = {
155257,
},
["Attacking While Invisible"] = {
155262,
},
["Espíritus auspiciosos"] = {
155271,
},
["Hacha vengativa"] = {
155279,
155292,
},
["Tromba de bolas de cañón"] = {
155280,
155281,
155282,
155283,
155284,
155295,
155296,
},
["Corazón del horno"] = {
155288,
},
["Puñetazo al suelo"] = {
155294,
},
["Quemando cuerpo"] = {
155298,
166401,
194065,
194067,
194068,
194069,
},
["Kaz Visuals"] = {
155302,
},
["Cuerpo quemado"] = {
155304,
},
["Award Loot - PvP - Deepwind Gorge - Winner"] = {
155306,
},
["Award Loot - PvP - Deepwind Gorge - Loser"] = {
155307,
},
["Invocar a Kaz"] = {
155309,
},
["Piedra de chamán: Tocado por el fuego"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["Tocado por el fuego"] = {
155317,
},
["Eructo de fuego"] = {
155319,
155322,
155328,
395115,
},
["Imparable"] = {
155320,
155321,
155823,
173538,
200853,
335522,
352471,
371791,
371890,
},
["Embate petrificador"] = {
155323,
155326,
155798,
},
["Rubble Open Visual"] = {
155324,
},
["Piedra de chamán: Tocado por el hielo"] = {
155333,
155334,
},
["Tocado por el hielo"] = {
155335,
397441,
},
["Entereza de ogro"] = {
155337,
},
["Explosión de carga explosiva"] = {
155338,
},
["Vendaval furioso"] = {
155339,
166976,
1299561,
1299626,
1299628,
1299646,
1303627,
},
["Piedra de chamán: Vendaval furioso"] = {
155343,
155344,
},
["Piedra de chamán: Entereza de ogro"] = {
155345,
155346,
},
["Bendición del lobo descubierta"] = {
155348,
},
["Antorchas"] = {
155349,
},
["Espíritu del lobo descubierto"] = {
155351,
},
["Vendaval furioso descubierto"] = {
155352,
},
["Entereza de ogro descubierta"] = {
155353,
},
["Tocado por el fuego descubierto"] = {
155354,
},
["Tocado por el hielo descubierto"] = {
155355,
},
["Cadena flamígera"] = {
155356,
},
["Draenei Mine Cave-In Dustfall"] = {
155359,
},
["Lanzar fertilizante"] = {
155372,
},
["Fuelles"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["Marca del cazador de D'kaan"] = {
155386,
},
["Frasco de agilidad de Draenor"] = {
155396,
},
["Embate de barril"] = {
155397,
155398,
155417,
155418,
},
["Cauterization"] = {
155419,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["Enfrentarse a un objetivo aleatorio que no sea un tanque"] = {
155423,
155603,
},
["General Trigger 77"] = {
155425,
155431,
155434,
},
["Survey The Battlefield: Play Scene"] = {
155428,
},
["Incineration Chains"] = {
155429,
},
["Incineration Chains - Pull"] = {
155430,
},
["Barco de la Horda de Hierro"] = {
155439,
},
["Cápsula acercándose"] = {
155440,
160773,
165666,
179581,
},
["Refinar meteorito"] = {
155445,
},
["Sombra de Hoja"] = {
155446,
164676,
},
["Colmillo de elekk acorazado"] = {
155447,
},
["Champiñón del destino"] = {
155449,
},
["Invocar fuegos"] = {
155453,
},
["Furia de la montaña"] = {
155454,
155456,
155457,
155656,
},
["Incineration Chains - Explosion"] = {
155455,
},
["Astucia de lobo"] = {
155458,
155565,
},
["Espíritu de rylak"] = {
155459,
},
["Furia de elekk"] = {
155460,
163247,
},
["Corazón de uñagrieta"] = {
155462,
},
["Profanador"] = {
155463,
},
["Into the Boneslag: Abandon"] = {
155464,
},
["After Them!: Abandon"] = {
155465,
},
["Soul Ignition"] = {
155469,
155470,
155472,
},
["Generic - Summons Transfer Threat to Demon Creator"] = {
155473,
},
["Sawpeggio OLD"] = {
155478,
155479,
155483,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["Montarse en la Motorbola"] = {
155482,
},
["Ardilla hervida por el Vacío"] = {
155485,
},
["Hoja de sierra hacia el cielo"] = {
155490,
155491,
},
["Exposición de Orgrim"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["Metralla sobrecalentada"] = {
155497,
155499,
155500,
155501,
155502,
155503,
},
["Suero rejuvenecedor"] = {
155498,
161203,
188938,
326376,
326377,
},
["Rayo debilitante"] = {
155504,
155505,
364030,
369983,
},
["Rompecostillas"] = {
155510,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["Rompeespinazos"] = {
155518,
155519,
156113,
156130,
156144,
156163,
},
["Lucha con Orgrim"] = {
155533,
},
["Regeneración de ira"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["Desenfreno destructivo"] = {
155539,
240928,
240948,
240951,
},
["Sacudida planetaria"] = {
155540,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Emanaciones oscuras"] = {
155545,
1214209,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["Armadura mejorada de Ketya"] = {
155551,
},
["Anti-spam"] = {
155552,
},
["Desactivar trituradora de la Horda de Hierro"] = {
155553,
},
["Clickable Box"] = {
155554,
},
["Orgrim Fight Phase"] = {
155559,
},
["Cadenas de Orgrim"] = {
155560,
},
["Failure Aura"] = {
155562,
167451,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Bug 385550"] = {
155568,
},
["Invocar lobo de ceniza"] = {
155570,
},
["Salir de la lava"] = {
155571,
},
["Ataque de Yrel"] = {
155573,
},
["Yrel Aura"] = {
155574,
},
["Guardián de Elune"] = {
155578,
213680,
},
["Inspiración lunar"] = {
155580,
155627,
},
["Esclavo del Vacío"] = {
155591,
},
["Flame Vault"] = {
155596,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Infusión de llamas"] = {
155604,
155650,
155653,
155657,
341399,
341401,
391018,
391247,
1293971,
1298489,
},
["Flame Vault - Effects"] = {
155608,
},
["Cosmetic Lava"] = {
155609,
},
["Ascuas buscadoras"] = {
155610,
155611,
},
["Fire Trap - Effect"] = {
155626,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Flame On"] = {
155634,
155635,
},
["Espíritu de la ira"] = {
155636,
},
["Aplastar barrera"] = {
155637,
},
["Cosmetic Explosion"] = {
155638,
},
["Abandon Quest"] = {
155639,
155642,
155660,
156518,
159117,
159154,
159370,
161170,
162396,
178400,
358285,
},
["Durotan Enters Stonemaul"] = {
155640,
},
["Moscas de elekk"] = {
155645,
},
["Celador de Auchindoun"] = {
155647,
},
["Pechazo"] = {
155649,
155695,
155842,
155844,
155845,
},
["Armando"] = {
155652,
269295,
291162,
291555,
441766,
1294841,
},
["Constructor de ira"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["Ponerse la máscara"] = {
155658,
155678,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["Punición destructiva"] = {
155673,
169158,
280155,
},
["Germinación"] = {
155675,
},
["Generic Mount-Pet Love Trigger"] = {
155676,
190368,
},
["Replace Death with Drown"] = {
155677,
},
["Rugido desmenuzador"] = {
155681,
155691,
155703,
155727,
155730,
155735,
155742,
157960,
157967,
157968,
157969,
157970,
158855,
158856,
158857,
158860,
158862,
158864,
158923,
158924,
170170,
170173,
},
["enchant gloves - test"] = {
155692,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
