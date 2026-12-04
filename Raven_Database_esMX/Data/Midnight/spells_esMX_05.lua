local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Hojas giratorias"] = {
88133,
88136,
90396,
90397,
90960,
90962,
127393,
127693,
127694,
209378,
273910,
273911,
273916,
273922,
313160,
313631,
327270,
327296,
327336,
343692,
343698,
417430,
417511,
417512,
417513,
417514,
417516,
417517,
417540,
},
["Teleport to Cutscene"] = {
88139,
91616,
},
["Blossom Targetting"] = {
88140,
},
["Limpieza"] = {
88143,
156286,
168871,
172096,
172136,
179540,
179544,
179702,
179788,
179973,
180099,
188754,
238407,
269743,
291565,
298819,
299311,
299462,
303509,
333830,
343513,
345354,
347752,
355046,
363177,
372531,
406949,
406951,
420363,
430976,
445071,
446761,
467219,
1271602,
},
["Esencia Crepuscular"] = {
88146,
89284,
89288,
},
["Forgotten Hills Summons"] = {
88149,
},
["Mordedura de araña"] = {
88151,
97370,
154447,
},
["Invocar a Ñoño"] = {
88152,
88166,
88212,
88291,
88292,
88450,
96601,
},
["Veneno de barriga"] = {
88154,
},
["Firebeard's Attack Objective Check"] = {
88156,
},
["Firebeard's Attack Boss Elibility Ping"] = {
88158,
},
["Fire Blossom Visual"] = {
88164,
},
["Frost Blossom Visual"] = {
88165,
},
["Searing Gorge Guardian Aura"] = {
88167,
},
["Flor de Escarcha"] = {
88169,
88177,
},
["Faction Override -> Horde"] = {
88172,
},
["Faction Override -> Alliance"] = {
88174,
},
["Asfixiar"] = {
88175,
93422,
93423,
93424,
108194,
126872,
147853,
221562,
222183,
285266,
452733,
457934,
457937,
457959,
457975,
1250129,
1250130,
1250131,
1250132,
1250133,
},
["Golpe de estasis"] = {
88178,
},
["Teleport from Cutscene"] = {
88179,
89484,
93065,
},
["Grifo de piedra"] = {
88180,
},
["Torques de plata"] = {
88181,
},
["Veneno aletargante"] = {
88182,
88184,
273124,
440162,
},
["Forma vaporosa"] = {
88186,
},
["Flujo estático"] = {
88189,
88207,
88211,
},
["Detonación de flujo estático"] = {
88190,
88208,
},
["Golpes brutales"] = {
88192,
276710,
302209,
302211,
453788,
453790,
453792,
},
["Sacudida de hielo"] = {
88194,
},
["Capturado"] = {
88200,
239823,
269824,
273341,
283602,
299731,
300960,
316734,
340104,
356130,
387561,
398902,
405602,
445773,
473831,
1236668,
1239676,
1260230,
1260243,
},
["Pozo de sanación"] = {
88201,
411910,
411911,
},
["Puños imbuidos Arcanos"] = {
88204,
},
["Cubierta de plantas"] = {
88205,
},
["Plant Cover Periodic"] = {
88206,
},
["Uniforme"] = {
88210,
},
["Static Flux Reversecast"] = {
88216,
},
["Crepúsculo ardiente"] = {
88218,
88219,
},
["Invocar imagen del archiduque Rescoldo"] = {
88220,
},
["Calcinder Fire Visual"] = {
88221,
},
["Static Flux Boss Emote"] = {
88222,
},
["Wild Mine Cart Ride: Mine Cart Visual"] = {
88223,
},
["Make Yourself Useful - Uniform 01"] = {
88225,
},
["Llamas Carmesí"] = {
88226,
88231,
88232,
88233,
},
["Uniforme de soldado reformado"] = {
88236,
},
["Llevando del Ojo del Crepúsculo"] = {
88237,
},
["Ping Slacker"] = {
88240,
},
["Llamar al viento"] = {
88244,
88276,
88772,
},
["Boss Landing Ping"] = {
88245,
},
["Boss Landing Rider Ping"] = {
88246,
},
["Venida de Vienterror"] = {
88247,
},
["Ventoterror"] = {
88248,
},
["Force Cast Ping Slacker"] = {
88249,
},
["Bomba de pecho"] = {
88250,
88352,
},
["Miradas de Cho'Gall"] = {
88252,
},
["Lanzar miel"] = {
88254,
},
["Ardid de dragón nocturno"] = {
88257,
},
["Summon Possessed Firebeard Gryphon"] = {
88258,
},
["Crear tripetricina Crepuscular"] = {
88259,
},
["Muñeca vudú Zandalar"] = {
88262,
},
["Invocar bomba"] = {
88265,
302488,
},
["Objetivo de Lanzar bomba"] = {
88268,
},
["Water Bucket Quest Aura"] = {
88269,
},
["Montar sobre patán"] = {
88277,
},
["Force Player to Ride Oaf"] = {
88278,
},
["Viento a favor de Altairus"] = {
88282,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["A contraviento de Altairus"] = {
88286,
413319,
},
["Objetivo de patán"] = {
88289,
},
["Lluvia ácida"] = {
88290,
88301,
91216,
134378,
139845,
139847,
139848,
139850,
378443,
378463,
378597,
448723,
448728,
474168,
474175,
474180,
474184,
474187,
474188,
},
["Cancel Water Bucket Quest Aura"] = {
88293,
},
["Gauntlent Started Event 01"] = {
88294,
},
["Destruir rosas de Meara"] = {
88297,
},
["Destruir muñeca de Aprika"] = {
88298,
},
["Destruir martillo de Parlan"] = {
88299,
},
["Embate de patán"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Summon Warlock Guide"] = {
88303,
},
["Cofre de hermandad"] = {
88304,
88306,
},
["Cranky Little Dwarfs: Suffocating"] = {
88305,
},
["Aura de torbellino"] = {
88313,
128463,
132669,
},
["Vientos giratorios"] = {
88314,
128462,
132668,
414574,
},
["Arming Visual Yellow"] = {
88315,
},
["Arming Visual Orange"] = {
88316,
},
["Arming Visual Red"] = {
88317,
},
["Nivel de objeto de reflejo"] = {
88318,
},
["Sticky Bomb Armed State"] = {
88319,
},
["Sujetando botín"] = {
88320,
117990,
},
["De nuevo en acción"] = {
88323,
},
["Summon Warrior Guide"] = {
88326,
},
["Invocar guía de pícaros"] = {
88328,
},
["Sticky Bomb Periodic Trigger"] = {
88329,
},
["Saco de diablillo encantado"] = {
88330,
88354,
},
["Draco de piedra volcánico"] = {
88331,
},
["Hacer ogros Gar'gol amistosos"] = {
88334,
},
["Draco del viento del Este"] = {
88335,
},
["Portal Effect: Tol Barad - Fail - Too Low Level"] = {
88336,
},
["Montar hélice"] = {
88337,
},
["Portal Effect: Tol Barad"] = {
88339,
88341,
},
["Invocar a guía de magos"] = {
88340,
},
["Teletransporte a: Tol Barad"] = {
88342,
88344,
89597,
89598,
218595,
},
["Botín"] = {
88343,
151222,
159165,
159166,
173847,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
331994,
344794,
361520,
361527,
363134,
363158,
366755,
366775,
391985,
393390,
},
["Portal: Tol Barad"] = {
88345,
88346,
121860,
121861,
333312,
},
["Invocar guía de sacerdotes"] = {
88347,
},
["Ride Face Targetting"] = {
88349,
},
["Helix Ride Face Timer Aura"] = {
88351,
},
["Force Cast Eject Passenger 1"] = {
88353,
},
["Master Ping Ve'vah 01"] = {
88355,
},
["Invocar guardaespaldas"] = {
88356,
},
["Ping Ve'vah"] = {
88358,
},
["Llevando madera"] = {
88361,
167542,
186005,
349048,
},
["Master Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["Barrera vil"] = {
88366,
157297,
181966,
184053,
185249,
202955,
202971,
234222,
235424,
235639,
416251,
1250238,
1250240,
},
["Repulsión demoníaca"] = {
88367,
},
["Duel Aura Check"] = {
88368,
192124,
},
["Hold Thrown"] = {
88373,
},
["Ataque lanzado"] = {
88374,
448514,
},
["Analizador de letalidad"] = {
88375,
},
["Gob Squad Master Summon"] = {
88409,
},
["See Garona in Bloodgulch"] = {
88413,
},
["See Eye in Bloodgulch"] = {
88414,
},
["See Eye in Black Sunder"] = {
88415,
},
["Crear tónico de nado de Brochargento"] = {
88417,
},
["Llenar petaca de horno"] = {
88418,
},
["Aplastar con tronco"] = {
88421,
220955,
},
["Cura de la Naturaleza"] = {
88423,
173406,
311698,
426186,
},
["¡Abejas! ¡ABEJAS!"] = {
88425,
},
["Aplastar abejas"] = {
88426,
},
["Invocar fluido de Nespirah"] = {
88429,
},
["Respuesta inmune"] = {
88431,
},
["Recolector de chatarra magnetizado"] = {
88434,
},
["Desplazado"] = {
88438,
170295,
170298,
},
["Invocar terremoto esclavo"] = {
88439,
},
["Desechos"] = {
88440,
88441,
88442,
220295,
220354,
},
["Scrap Master Summon"] = {
88443,
},
["Renacimiento demoníaco"] = {
88448,
88461,
},
["Baile infeccioso de ñoño"] = {
88451,
88586,
},
["Criocañón E-lado"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Location Marker (Green)"] = {
88455,
95474,
},
["Invocar caldera de hermandad: Horda"] = {
88456,
},
["Summon Dancer 1"] = {
88457,
},
["Location Marker (Yellow)"] = {
88458,
},
["Summon Dancer 2"] = {
88459,
},
["Summon Dancer 3"] = {
88460,
},
["Invocar draco negro cebado"] = {
88463,
},
["Correa de fase"] = {
88465,
},
["Explosión de diablillo"] = {
88468,
},
["Invocar diablillo liberado de fase"] = {
88471,
},
["Quest Giver"] = {
88476,
},
["Cancel Questgiver"] = {
88477,
88574,
},
["We All Scream for Ice Cream... and then Die!: Hook Dead Employee"] = {
88478,
},
["We All Scream for Ice Cream... and then Die!: Tow Hook"] = {
88479,
},
["Down in the Deeps: Speedbarge Diving Helm - Underwater Secondary"] = {
88480,
},
["Twilight's Hammer Wagon, 4 Wheel Covered"] = {
88483,
},
["Twilight's Hammer Wagon, 4 Wheel"] = {
88485,
},
["Twilight's Hammer Wagon, 2 Wheel"] = {
88486,
},
["Summon Ramkahen Traitor 01"] = {
88487,
},
["Summon Ramkahen Traitor 02"] = {
88488,
},
["Invocar a sumo profeta"] = {
88489,
},
["Golpe de segador"] = {
88490,
91723,
},
["Dragonmaw Straggler Attack Ping"] = {
88494,
},
["Cosechar"] = {
88495,
88497,
88501,
155734,
184476,
184652,
247492,
259848,
275196,
275197,
278063,
328994,
332866,
337392,
337576,
342559,
345447,
345448,
364319,
403730,
426537,
434412,
474631,
},
["Invocar máquina voladora de hermandad"] = {
88498,
},
["Dragonmaw Straggler Mercy Ping"] = {
88499,
},
["Holding Lance Test Aura"] = {
88500,
},
["Invocar defensor de La Caldera"] = {
88502,
},
["Knockback (hw)"] = {
88504,
},
["Lost City Intro"] = {
88505,
},
["Invocar arma Faucedraco"] = {
88506,
},
["Listo para la cosecha"] = {
88508,
},
["Arco iris aterrador"] = {
88509,
89620,
},
["Summon Lost City Intro Betrayal Camera"] = {
88510,
},
["Forcecast Uldum Intro Betrayal Master"] = {
88513,
},
["Hittin' Ya Proc Effect"] = {
88519,
},
["Hittin' Ya Proc Trigger"] = {
88520,
},
["Barrido de cosecha"] = {
88521,
},
["Restricciones de seguridad desconectadas"] = {
88522,
},
["Summon Ramkahen Traitor 03"] = {
88523,
},
["Llama líquida"] = {
88524,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["Liberar a los lechigados"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["Salto de Yetimus"] = {
88533,
},
["Machaque de Yetimus"] = {
88535,
},
["Manos pesadas"] = {
88537,
352766,
},
["Invocar corcel esquelético"] = {
88542,
},
["Montar sobre corcel esquelético"] = {
88543,
},
["From Whence He Came: Banish Effect"] = {
88545,
},
["Tripeticina consagrada"] = {
88547,
},
["Cuerda subyugada"] = {
88548,
},
["From Whence He Came: Summon Banish Visual"] = {
88549,
},
["Red Dragon Strafe Cosmetic Aura"] = {
88550,
},
["Generic Camera Channel - LAB"] = {
88552,
107340,
107341,
},
["Abrir cofre de caravana Crepuscular"] = {
88553,
},
["Free the Pridelings: Loot FX"] = {
88554,
},
["We All Scream for Ice Cream... and then Die!: Loot FX"] = {
88556,
},
["Invocar a Dumass"] = {
88559,
88564,
},
["Invocar a Orkus"] = {
88560,
88575,
89983,
90000,
90132,
90205,
358793,
358795,
},
["Lost City - Transform Channel"] = {
88561,
},
["Invocar a Johnny Fenómeno"] = {
88562,
96611,
},
["Invocar a suma ejecutora Darthalia"] = {
88563,
},
["Betrayal Dummy"] = {
88565,
},
["Free the Pridelings: Prideling Diving Helm Visual"] = {
88567,
},
["Activar a Dumass"] = {
88571,
},
["Invocar a Johnny"] = {
88576,
89296,
},
["Activar a Orkus"] = {
88577,
},
["Activar a Johnny"] = {
88581,
},
["The Twilight Skymaster: Summon Heartrazor 1b"] = {
88591,
},
["The Twilight Skymaster: Summon Heartrazor 2b"] = {
88592,
},
["The Twilight Skymaster: Cower Anim Kit"] = {
88598,
},
["The Twilight Skymaster: Summon Richtofen's Wind Rider"] = {
88601,
},
["The Twilight Skymaster: Richtofen's Hover"] = {
88602,
},
["I am a Firelands Egg"] = {
88604,
},
["Patada repulsiva"] = {
88605,
},
["Montando un guardián"] = {
88606,
},
["Eructar"] = {
88607,
88609,
95001,
95002,
272239,
306803,
306805,
336230,
336240,
336244,
459015,
459016,
},
["Muerte flotante"] = {
88613,
},
["Explosión de Peste"] = {
88614,
},
["Vehicle Camera Channel - Camera 3"] = {
88621,
},
["Vehicle Camera Channel - Camera 4"] = {
88623,
},
["The Twilight Skymaster: Summon Aerie Gunner Wind Rider"] = {
88624,
},
["Palabra Sagrada: Condena"] = {
88625,
200196,
200200,
},
["El cohete del barón: caída segura"] = {
88632,
},
["Summon Baron's Cannon Bunny (Ship to Shore)"] = {
88633,
},
["Estatua"] = {
88636,
88637,
88638,
88639,
88640,
88641,
88642,
88643,
88644,
200924,
210319,
211130,
309993,
310594,
},
["Operation: Stir the Cauldron: Plane Boss Whisper"] = {
88645,
},
["Quemar heno"] = {
88646,
},
["Remember the Light - Drop Player from Invis"] = {
88647,
},
["Sentarse en el trono"] = {
88648,
},
["Explosión de puerta grande"] = {
88649,
},
["Cohete explosivo antiaéreo"] = {
88650,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Summon Turret SCRIPT"] = {
88659,
88892,
},
["Rezo de Zamael"] = {
88663,
},
["Baile tonto de Ruumbo"] = {
88665,
},
["Haz de dragón de Narkrall"] = {
88681,
},
["Phase Feedback"] = {
88692,
},
["Glorious Harvest Dummy"] = {
88694,
},
["Crear huevo de trepador"] = {
88695,
},
["Tajo de Tichondrius"] = {
88697,
},
["Impacto de ametralladora"] = {
88698,
93479,
},
["Beber botella roja"] = {
88699,
},
["Beber botella azul"] = {
88700,
},
["See Narkrall in Bloodgulch"] = {
88701,
},
["See Zaela in Bloodgulch"] = {
88702,
},
["Master Summon Fighter Planes 00"] = {
88705,
},
["Summon Schnottz Fighter Plane 00"] = {
88706,
},
["Invocar a francotirador de Bancalto"] = {
88707,
},
["Invocar a demoledor de Bancalto"] = {
88708,
},
["Invocar a teniente de Bancalto"] = {
88709,
},
["Invocar a médico de Bancalto"] = {
88710,
},
["Invocar a soldado de Bancalto"] = {
88711,
},
["Alliance Squad Master Summon"] = {
88712,
},
["Armonización de violeta sollozante"] = {
88713,
},
["Herbuflaje"] = {
88715,
88728,
},
["Herbalism Transform Extra Effect"] = {
88717,
},
["Draco de piedra fosforescente"] = {
88718,
},
["Estado de babosa"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["Break Them Out: Summon Twilight Jailer"] = {
88738,
},
["Draco del viento del Oeste"] = {
88741,
},
["Draco del viento del Norte"] = {
88742,
},
["Draco del viento del Sur"] = {
88744,
},
["Draco de piedra vítreo"] = {
88746,
},
["Champiñón salvaje"] = {
88747,
88751,
143923,
324846,
361724,
392996,
},
["Camello marrón de montar"] = {
88748,
},
["Camello de montar canela"] = {
88749,
},
["Camello de montar gris"] = {
88750,
},
["Niebla"] = {
88755,
88768,
88783,
106100,
126429,
126430,
126435,
165644,
179354,
180699,
261776,
284088,
316246,
336237,
1230358,
},
["Cosmetic - Twilight Fire Channel"] = {
88757,
},
["See Torth Attack Bloodgulch"] = {
88758,
},
["Cancel Creeper Ride Aura"] = {
88759,
},
["Disparo red"] = {
88760,
},
["Aliento de llamas de Torth"] = {
88761,
},
["Trepador de mina hambriento"] = {
88762,
},
["Espécimen recogido"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Inmolación Crepuscular"] = {
88771,
95390,
},
["Gota de baba de Winna"] = {
88774,
},
["Teletransporte a La Cumbre del Vórtice"] = {
88775,
88776,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["Cadena del Demonio"] = {
88780,
},
["Tratamiento presto"] = {
88788,
88789,
},
["Encadenado"] = {
88791,
88795,
94956,
111641,
134728,
138549,
145572,
149249,
149250,
151543,
166822,
191057,
192195,
192196,
192198,
192200,
192214,
192485,
192486,
201792,
201793,
207879,
207892,
226146,
226172,
226182,
226197,
226199,
229157,
229367,
230347,
235205,
235207,
235208,
235210,
247913,
253251,
264049,
265458,
267943,
270388,
271027,
285764,
291602,
291855,
296631,
296633,
296947,
299155,
299328,
300162,
300163,
300165,
301788,
319753,
321309,
324708,
324709,
327674,
329895,
333788,
333904,
335360,
335612,
335633,
336590,
340337,
343528,
343546,
343654,
344216,
344945,
346165,
349956,
350701,
351319,
351954,
352180,
354005,
354008,
354009,
354010,
354012,
357940,
359100,
359894,
430643,
432223,
432231,
432232,
470152,
470153,
1224585,
},
["Humano de Trabalomas capturado"] = {
88793,
88799,
88800,
88801,
88803,
88804,
88807,
},
["Disfraz del Baluarte"] = {
88796,
},
["See Zaela in Gullet"] = {
88798,
},
["Humana de Trabalomas capturada"] = {
88802,
88805,
},
["Behind You!: Bulwark Disguise 02"] = {
88806,
},
["Grim Batol Completion Credit"] = {
88808,
},
["CSA Area Trigger Dummy Timer Aura"] = {
88811,
92571,
100340,
151266,
},
["Suelo santo"] = {
88814,
152951,
154171,
154526,
155646,
171496,
174184,
174212,
178266,
196429,
216861,
216868,
236198,
},
["Activar acción"] = {
88815,
88816,
},
["Barra de sonido"] = {
88824,
89683,
},
["Barra de sonido: aumentar"] = {
88827,
},
["Summon Vermillion Skyscreamer Vehicle"] = {
88829,
},
["Vermillion Skyscreamer Flight Aura"] = {
88830,
},
["Invocar vapor"] = {
88831,
},
["Cancel Vermillion Skyscreamer Flight Aura"] = {
88832,
},
["Invocar objetivo de vapor"] = {
88833,
},
["Barra de sonido: reducir"] = {
88834,
},
["Wind Bosses All Dead"] = {
88835,
},
["A la yugular"] = {
88836,
104750,
199179,
199182,
212670,
459550,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Go For the Throat Targeting"] = {
88838,
104751,
},
["Golpe cauterizante"] = {
88844,
},
["Carga de tormenta"] = {
88845,
439476,
},
["See Quest Invis 23"] = {
88847,
89952,
92835,
95525,
107033,
129242,
},
["Blitzkrieg Initialize"] = {
88851,
},
["Sorber relámpagos"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["Tenazario perforador"] = {
88859,
336315,
},
["Reconducir energía"] = {
88861,
},
["Llamada de la víbora"] = {
88862,
88864,
},
["Tormenta despiadada"] = {
88866,
89104,
},
["Anestesias"] = {
88867,
},
["Ilustre gran maestro pescador"] = {
88869,
},
["Invocar tanque de asedio"] = {
88870,
},
["Invocar torreta de tanque de asedio"] = {
88871,
},
["Enemistad"] = {
88872,
},
["Gorro de Cocinitas"] = {
88873,
},
["Invocar conductor de tanque de asedio"] = {
88874,
},
["Canal de Tormenta despiadada"] = {
88875,
},
["To the Withering: Invisibility, See Invisibility & Storm Cloud"] = {
88877,
},
["Llamar escorpión"] = {
88879,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
},
["Drenar veneno"] = {
88882,
},
["Pacto de oscuridad"] = {
88883,
88884,
89560,
89561,
91804,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR)"] = {
88885,
256487,
335879,
396761,
416113,
},
["Send General Trigger to Tapper"] = {
88889,
},
["Venda de seda de ascuas densa"] = {
88893,
},
["Coastal Delicacies Credit"] = {
88894,
},
["Unbound: Bound Fury Fire Beam"] = {
88895,
},
["Devorar múrloc"] = {
88898,
},
["Comprobar distancia de tormenta"] = {
88899,
88903,
},
["Reverse Cast Ride Seat 1 (MASTER)"] = {
88905,
},
["Cosmetic - Stand Variation 0"] = {
88906,
},
["Fetiche de Hir'eek"] = {
88907,
},
["Talismán de pie de lagarto"] = {
88908,
},
["Silbato de madera"] = {
88909,
},
["Hebilla con el blasón de Yunquemar"] = {
88910,
},
["Disfraz Crepuscular rudimentario"] = {
88911,
},
["Portal al Alto de Corazón Salvaje"] = {
88912,
},
["Invocar portal al Alto de Corazón Salvaje"] = {
88913,
},
["Anzuelos de cazavermis"] = {
88914,
},
["Passthrough for Kill Credit"] = {
88918,
},
["Cosmetic - Frosty Circle"] = {
88919,
},
["Cosmetic - Frosty Circle Fire"] = {
88920,
},
["Cosmetic - Frosty Circle Nature"] = {
88921,
},
["Cosmetic - Frosty Circle Sand"] = {
88922,
},
["Cosmetic - Twilight's Hammer Portal (Vertical)"] = {
88923,
},
["Cosmetic - Twilight's Hammer Portal (Horizontal)"] = {
88924,
},
["Unbound: Bound Vortex Air Beam"] = {
88925,
},
["Nulificador elemental"] = {
88928,
},
["Trilobites negro"] = {
88929,
},
["Helecho conservado hermoso"] = {
88930,
},
["Disfraz Crepuscular rudimentario 2"] = {
88931,
},
["Montar sobre cadena"] = {
88947,
},
["Meteor Slash Visual"] = {
88949,
},
["Meteor Slash Visual Effect"] = {
88950,
},
["The Doomstone: Animus Enlarge"] = {
88953,
},
["Oscuridad acuciante"] = {
88954,
109196,
109198,
308061,
364448,
364449,
1280076,
},
["See Quest Invis 10 (Gnomer)"] = {
88957,
},
["See Quest Invis 11 (Gnomer)"] = {
88958,
},
["Obelisco de Neferset"] = {
88960,
88966,
},
["Illidan - Transform"] = {
88967,
},
["Tormenta de Fuego vil"] = {
88972,
88973,
88977,
88987,
88996,
103888,
103889,
103894,
103895,
103896,
150643,
150644,
150645,
176573,
176574,
186752,
186754,
186755,
186757,
188210,
188211,
197817,
197818,
208731,
208732,
208998,
208999,
209008,
209179,
224548,
224726,
224821,
414628,
414629,
},
["The Doomstone: Doomstone Visual"] = {
88978,
},
["Carrying Light of Souls Aura"] = {
88980,
},
["Reino espiritual"] = {
88981,
188023,
235621,
239003,
1266238,
},
["Light of Souls Target Spell"] = {
88982,
},
["Luz purificadora"] = {
88983,
103565,
103578,
183962,
236186,
269310,
274737,
304553,
305490,
318960,
},
["Invocar a Buunu"] = {
88984,
},
["Summon Loading Room Guide"] = {
88988,
},
["Set Quest Invis 11"] = {
88989,
},
["Fénix oscuro"] = {
88990,
},
["Cosmetic - Blacksmith Smoke (World - scale x0.10)"] = {
88997,
},
["Item Level: 359"] = {
88998,
},
["Marca de faraón"] = {
89005,
},
["Invocar cría obsidiana"] = {
89006,
},
["Llama materna"] = {
89008,
},
["Píxide de Altonato"] = {
89009,
},
["Peine de marfil taraceado"] = {
89012,
},
["Vestido de noche de seda escandaloso"] = {
89014,
},
["Invocar soldado Ramkahen"] = {
89016,
89017,
},
["Invocar a rey Phaoris"] = {
89018,
},
["AI Clear Target"] = {
89020,
161356,
202588,
202599,
208743,
208744,
},
["Mod velocidad 5%"] = {
89025,
},
["Mod velocidad 8%"] = {
89026,
},
["Mod velocidad 10%"] = {
89027,
},
["Mod velocidad 13%"] = {
89028,
},
["Mod velocidad 15%"] = {
89029,
},
["Mod velocidad 18%"] = {
89030,
},
["Mod velocidad 20%"] = {
89031,
327998,
},
["Crear cría obsidiana"] = {
89033,
},
["AE Mirror Item Level"] = {
89034,
},
["Tol Barad - The Hole Teleport"] = {
89035,
},
["Forcecast Despawn Same Creator"] = {
89036,
},
["Tol Barad - D-Block Teleport"] = {
89037,
},
["Tol Barad - Cursed Depths Teleport"] = {
89038,
},
["Prole de fénix oscuro"] = {
89039,
},
["Lágrima de Alexstrasza"] = {
89040,
},
["Growing Flower, Redish 1"] = {
89041,
},
["Growing Flower, Redish 2"] = {
89042,
},
["Growing Flower, Green 1"] = {
89043,
},
["Growing Flower, Green 2"] = {
89044,
},
["Growing Flower, Blurple 1"] = {
89045,
},
["Growing Flower, Blurple 2"] = {
89046,
},
["Escala de flores"] = {
89047,
},
["Bendición del ardor de lo Salvaje"] = {
89049,
89050,
},
["Invocar caldera de hermandad: Alianza"] = {
89051,
},
["Reflector de Tol Barad"] = {
89054,
},
["Summon Lost City Intro MANTAUR Camera"] = {
89074,
},
["Summon Mantaur 01"] = {
89075,
},
["Summon Mantaur 02"] = {
89076,
},
["Poción de sanación de Baradin"] = {
89078,
},
["Forcecast Uldum Intro MANTAUR Master"] = {
89080,
},
["Lost City Intro MANTAUR Master"] = {
89081,
},
["MANTAUR Custom Ride"] = {
89082,
},
["Poción de maná de Baradin"] = {
89083,
},
["Volcán"] = {
89088,
99207,
99571,
176144,
192520,
192622,
248598,
248601,
251935,
252140,
265580,
277003,
277004,
},
["Pala"] = {
89089,
244389,
266066,
277868,
316688,
316712,
},
["Destrucción volcánica"] = {
89091,
},
["Fade to Black - LAB"] = {
89092,
89120,
89404,
91966,
228590,
},
["Despawn Same Creator with Fade to Black"] = {
89093,
89414,
},
["Summon Mantaur Camera Target 01"] = {
89094,
},
["Haz lo correcto"] = {
89095,
89197,
},
["Seedling Anim Replacement"] = {
89098,
},
["Vehicle Exit Safe Fall"] = {
89099,
122154,
132011,
},
["Assassination Event Initialize"] = {
89100,
},
["Summon Adarrah - Mantaur Event"] = {
89101,
},
["Invocar humo de fortachón"] = {
89106,
},
["Summon Explosion Bunny 01"] = {
89108,
94156,
},
["Summon Explosion Bunny 02"] = {
89109,
94172,
},
["Summon Explosion Bunny 03"] = {
89110,
94173,
},
["Summon Explosion Bunny 04"] = {
89111,
94175,
},
["Guarda de Tormenta despiadada"] = {
89112,
},
["Summon Explosion Bunny 05"] = {
89113,
94176,
},
["Summon Explosion Bunny 06"] = {
89114,
94177,
},
["Explosión asesina"] = {
89115,
1233014,
},
["Teletransporte a Ramkahen"] = {
89116,
},
["Forcecast Fade to Black Passenger 1"] = {
89117,
89405,
},
["Item Level Cheat"] = {
89118,
},
["Assassination Kill Credit and Knockback"] = {
89119,
},
["En línea"] = {
89121,
89198,
},
["Micro Mechachicken: Grow"] = {
89125,
},
["Vuelta a la base"] = {
89128,
288238,
},
["Oficial arqueólogo"] = {
89129,
},
["Fuego del Sol"] = {
89131,
89133,
90919,
},
["Volver a la base"] = {
89134,
},
["Lightning Beam Bunny: Lightning Beam"] = {
89138,
},
["Lightning Impact Bunny: Lightning Impact"] = {
89139,
},
["Renacimiento demoníaco: Tiempo de reutilización"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["Explosión de cabeza"] = {
89142,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["7ª ranura del banco de hermandad"] = {
89145,
},
["8ª ranura del banco de hermandad"] = {
89146,
},
["Teletransporte al laboratorio de Los Campos de Lodo"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Venda de Morapecado"] = {
89151,
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["Égida de energía"] = {
89159,
},
["Nomarch Conversation Credit"] = {
89162,
},
["Sun Priest Conversation Credit"] = {
89163,
},
["The Slave Pits: Summon Footbomb Uniform"] = {
89164,
},
["Asaq Conversation Credit"] = {
89165,
},
["Summon Vermillion Skyscreamer 1"] = {
89166,
},
["Summon Vermillion Skyscreamer 2"] = {
89167,
},
["Summon Vermillion Skyscreamer 3"] = {
89168,
},
["Summon Vermillion Skyscreamer 4"] = {
89169,
},
["Summon Vermillion Skyscreamer 5"] = {
89170,
},
["Summon Vermillion Skyscreamer 6"] = {
89171,
},
["Summon Vermillion Skyscreamer 7"] = {
89172,
},
["Summon Vermillion Skyscreamer 8"] = {
89173,
},
["Uniforme de bombalón"] = {
89174,
},
["Red Flight Master Summon"] = {
89175,
},
["Cosmetic - Channel Cast Omni (Anim Kit)"] = {
89176,
122011,
},
["Missed Me Initialize"] = {
89177,
},
["Invocar al comandante Schnottz"] = {
89178,
},
["Update Zone Auras DEMON CREATOR"] = {
89180,
},
["Terremoto poderoso"] = {
89181,
},
["Ola gigante"] = {
89182,
},
["Robando"] = {
89185,
262501,
262504,
347785,
347787,
422546,
},
["Schnottz humeante"] = {
89186,
},
["Comer cara"] = {
89189,
89190,
89271,
89272,
},
["En llamas"] = {
89191,
111995,
128667,
141369,
141388,
162973,
177625,
186326,
192355,
192357,
223692,
242745,
250227,
261604,
263439,
273686,
279506,
283112,
283862,
288801,
290125,
293784,
319047,
324285,
324972,
324973,
324974,
324975,
324976,
324977,
324978,
371875,
372450,
378062,
393398,
411754,
417807,
1257343,
1257348,
1257349,
1257350,
1271320,
1301418,
},
["Invocar caballito de mar de Nespirah"] = {
89192,
},
["Voice of Nespirah State"] = {
89194,
},
["Invocar caballito de mar domesticado"] = {
89195,
91114,
91172,
91200,
},
["Anim Kit Dead"] = {
89196,
},
["Explosión sucia"] = {
89199,
276683,
436179,
},
["Isorath Blackout"] = {
89203,
},
["Cayendo a Iso'rath"] = {
89204,
},
["Isorath Nightmare Phase"] = {
89206,
},
["Isorath Nightmare Phase Timer"] = {
89207,
},
["Moqueado"] = {
89209,
},
["Vientos de convocación"] = {
89210,
},
["Isorath Awakened Phase"] = {
89213,
},
["Runestones of Binding: Compelled Elemental Transform 2"] = {
89214,
},
["Invocar escritor"] = {
89218,
},
["Invocar artista"] = {
89219,
},
["Invocar famosillo"] = {
89220,
},
["Invocar hombre de negocios"] = {
89221,
},
["Invocar caballero"] = {
89222,
274320,
},
["Invocar joven estrella"] = {
89223,
},
["Puf de polimorfia"] = {
89224,
},
["The Great Escape Initialize"] = {
89225,
},
["Purga corporal"] = {
89226,
},
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["Sangre de Iso'rath"] = {
89228,
},
["Destructor Cuna de Fuego"] = {
89242,
89245,
},
["Aura de niebla de Rasgagruñido"] = {
89247,
},
["Ácido de Iso'rath"] = {
89248,
},
["Caldera de Cocinitas"] = {
89250,
},
["Cookie's Cauldron Spawn Visual"] = {
89251,
},
["Fuego de caldera"] = {
89252,
89262,
96824,
97375,
100613,
100614,
283529,
},
["Disfraz de orco Roca Negra"] = {
89253,
89254,
},
["Disfraz de ogro Pirontraña"] = {
89255,
89256,
},
["Disfraz de mercenario goblin"] = {
89257,
89258,
},
["Disfraz de trol Espina Ahumada"] = {
89259,
89260,
},
["Disfraz de Roca Negra"] = {
89261,
},
["Lanzar comida"] = {
89263,
89264,
89266,
89269,
89736,
89737,
89738,
89739,
90555,
90556,
90557,
90559,
90560,
90566,
90567,
90568,
90569,
90570,
90571,
90572,
90573,
90574,
90575,
90576,
90577,
90578,
90579,
90580,
90587,
90588,
90589,
90590,
90591,
90592,
90593,
90594,
90595,
90596,
90597,
90598,
90599,
90600,
90601,
90602,
90603,
90604,
90605,
90606,
90680,
90682,
90683,
90684,
121725,
121726,
121727,
121728,
121729,
},
["Throw Food Targeting - Corn"] = {
89268,
},
["Mod Aura Vision - Quest Zone-Specific 01"] = {
89270,
91982,
91983,
94011,
157882,
163468,
172457,
245482,
290971,
},
["Estado de baba de Winna"] = {
89273,
},
["Reclutar obrero"] = {
89278,
},
["Acechar presa"] = {
89281,
},
["Babosa de vómito"] = {
89282,
},
["Invocar babosa purgada"] = {
89287,
},
["Sludge Field Summon Controller"] = {
89292,
},
["Lydon/Johnny Broadcast"] = {
89293,
},
["Invocar a Lydon"] = {
89295,
},
["Mostrar etiqueta de oreja"] = {
89297,
},
["Salhet"] = {
89298,
},
["Saliva Crepuscular"] = {
89299,
},
["Hyena Ping Salhet"] = {
89300,
},
["Hyena Kill Credit"] = {
89301,
},
["Generic Quest Invisibility 27"] = {
89302,
},
["Generic Quest Invisibility 28"] = {
89303,
},
["Generic Quest Invisibility 29"] = {
89304,
},
["Quest Invisibility Detection 27"] = {
89305,
100616,
},
["Quest Invisibility Detection 28"] = {
89306,
100615,
},
["Quest Invisibility Detection 29"] = {
89307,
89981,
},
["See Invis Auras"] = {
89308,
},
["Cancel See Invis 27"] = {
89309,
},
["Cancel See Invis 28"] = {
89310,
},
["Cancel See Invis 29"] = {
89311,
},
["Salhet Periodic Aura"] = {
89312,
},
["Strip See Invis Auras"] = {
89313,
},
["Orbe de las estrellas"] = {
89314,
},
["Camera to Beam Beam"] = {
89316,
},
["Uldum - Siphon Stars"] = {
89317,
},
["¡Encarcelado!"] = {
89318,
404192,
},
["Quest Invisibility 22"] = {
89319,
},
["Invisibility Detection Quest 22 TEMP"] = {
89320,
},
["Invocar carcelero de Neferset"] = {
89325,
},
["Huida de Adarrah"] = {
89326,
},
["Summon Adarrah - Breakout"] = {
89327,
},
["Adarrah's Breakout Cage Master"] = {
89328,
},
["Uldum Activate Adarrah Cage"] = {
89329,
},
["Uldum - Forcecast - Activate Adarrah Cage"] = {
89330,
},
["Vid atrayente"] = {
89332,
89333,
89334,
1221105,
1221154,
1221156,
1287797,
1287798,
1300328,
1306206,
1306214,
1311007,
1311017,
1311031,
1311035,
1311075,
1311080,
},
["Felwood 4.x - RVM Test Camera"] = {
89336,
},
["Tyrande Event Camera"] = {
89337,
},
["Invocar protector de esqueje"] = {
89338,
},
["¿Quién es ese?"] = {
89339,
},
["Rayo repelente de demonios"] = {
89348,
},
["Bien armado"] = {
89352,
383257,
},
["Listo para la batalla"] = {
89353,
198621,
210418,
253900,
372612,
395793,
397476,
403063,
405552,
405707,
406511,
406720,
407700,
409251,
409984,
410006,
410677,
414169,
420989,
423326,
423328,
423386,
427238,
427241,
427242,
429853,
429854,
430872,
431589,
437151,
464099,
464110,
1216470,
1216472,
1216873,
1217335,
1217792,
1224727,
1234834,
1241649,
1241654,
1241655,
},
["Amplificador Arcano"] = {
89354,
140024,
140034,
140036,
140055,
140057,
140058,
},
["Bien afinado"] = {
89355,
},
["Invocar árbol joven protector"] = {
89356,
89558,
},
["Invocar protector floreciente"] = {
89357,
89780,
},
["Strip See Harrison"] = {
89359,
},
["Entrenamiento"] = {
89361,
136941,
140667,
140700,
140702,
195425,
232045,
232245,
258859,
389581,
411113,
1214210,
1224699,
1224707,
},
["Irontree Woods Guardian Aura"] = {
89362,
},
["Only Swimming/Surface Swimming/Ground Mounts"] = {
89363,
},
["Johnny y Centella"] = {
89364,
89365,
},
["Pergamino de intelecto IX"] = {
89368,
},
["Pergamino de fuerza IX"] = {
89369,
},
["Pergamino de agilidad IX"] = {
89370,
},
["Pergamino de versatilidad IX"] = {
89371,
},
["Pergamino de aguante IX"] = {
89372,
},
["Pergamino de protección IX"] = {
89373,
},
["Restaurar vitela"] = {
89375,
},
["Summon Adarrah CAGE - Breakout"] = {
89382,
},
["Activar gólem cincelado"] = {
89383,
},
["Summon Wasp Glob Bunny"] = {
89387,
},
["Liberar fuego fatuo"] = {
89399,
280297,
},
["Lost City Intro Betrayal"] = {
89400,
},
["Llenar vial"] = {
89402,
385010,
401102,
401110,
401242,
401243,
401313,
401314,
401440,
401441,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Agua de la Poza de la Luna"] = {
89406,
},
["Teletransporte a las Tierras Altas Crepusculares"] = {
89412,
},
["Create War Reaver Parts AB"] = {
89413,
},
["Create War Reaver Parts AC"] = {
89416,
},
["Create War Reaver Parts AD"] = {
89417,
},
["Create War Reaver Parts BC"] = {
89418,
},
["Salir de armacola"] = {
89419,
},
["Arruinar"] = {
89421,
89435,
249126,
249128,
292880,
},
["Send General Trigger 5 => Lydon"] = {
89422,
89423,
},
["Desenmascarado"] = {
89425,
},
["Send General Trigger 1 => Lydon/Johnny"] = {
89426,
89427,
},
["Relentless Storm Initial Vehicle Visual"] = {
89428,
},
["¡Marra!"] = {
89431,
89442,
89445,
},
["Derribo de pigmeo"] = {
89432,
89433,
89434,
},
["SI:7 Drop: Target Visual"] = {
89436,
},
["Kor'kron Drop: Target Visual"] = {
89437,
},
["Iso'rath Death Prevention Aura"] = {
89444,
},
["Púa de escórpido afilada"] = {
89447,
},
["¡MACHAQUE!"] = {
89450,
175011,
},
["Iso'rath Fake Death Aura"] = {
89458,
},
["Summon Boot Spiders - 50% Hit"] = {
89465,
},
["Invocar arañas de bota"] = {
89466,
},
["Iso'rath Fake Death Aura 2"] = {
89470,
},
["Maelstrom Nightmare Teleport"] = {
89471,
},
["Gaviota de Monrojo"] = {
89472,
90268,
90270,
},
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["Cuerno de los clamadores"] = {
89477,
},
["Confalón de batalla de hermandad"] = {
89479,
89481,
90216,
90626,
90628,
90631,
90632,
90633,
90708,
},
["Invocar confalón de batalla de hermandad"] = {
89482,
},
["See Eye in Thundermar"] = {
89486,
},
["Iso'rath Fake Death Aura 3"] = {
89487,
},
["Golpe terrestre apabullante"] = {
89497,
},
["Sobrecalentado"] = {
89502,
100445,
100566,
100593,
100594,
101304,
101377,
143856,
144040,
145347,
154950,
156103,
156106,
156859,
156888,
163776,
357222,
357223,
410683,
421455,
421515,
425372,
425382,
429280,
430677,
1219411,
1219412,
},
["Golpe de relámpagos apabullante"] = {
89507,
},
["Transformación de Xaravan"] = {
89515,
},
["Carga de Salhet"] = {
89516,
},
["Devorado por la llama"] = {
89519,
},
["Mini bólido goblin"] = {
89520,
},
["Relentless Storm Initial Vehicle Ride"] = {
89527,
89661,
90654,
90655,
90656,
90657,
},
["Relentless Storm Initial Vehicle Ride Trigger"] = {
89528,
},
["Ciclón de mar"] = {
89529,
89530,
},
["Invocar leones de Salhet"] = {
89532,
},
["Summon Salhet Lion Camera"] = {
89533,
},
["Dominar león de Salhet"] = {
89534,
},
["Forcecast Salhet Lion Master"] = {
89535,
},
["Summon Bahrum Flavor"] = {
89537,
},
["Ella Ping 000, Master"] = {
89540,
},
["Ella Ping 000"] = {
89541,
},
["Barrera de arrabio"] = {
89542,
372074,
382791,
382795,
383660,
397383,
409242,
409243,
},
["Suelo rico"] = {
89545,
},
["Bebida de vid"] = {
89546,
},
["Maldición del invocarrunas"] = {
89551,
},
["Seedling Grows to Sapling"] = {
89552,
},
["Rajadura rúnica"] = {
89554,
},
["Derribadracos cargado a hombros"] = {
89557,
},
["Cayada de disciplina Roca Negra"] = {
89562,
},
["Nubes de relámpagos"] = {
89564,
89565,
89567,
89569,
89575,
89577,
89583,
89584,
89587,
89588,
89592,
89628,
89639,
95783,
},
["Cortar cara saltando"] = {
89566,
},
["Disciplinado"] = {
89568,
},
["Disparo cargado"] = {
89571,
89574,
262522,
262593,
269099,
269100,
269429,
289820,
289843,
289844,
302040,
},
["Battle Camera Custom Ride"] = {
89573,
},
["Summon Hyenas Left"] = {
89578,
},
["Forcecast Summon Hyenas Left"] = {
89579,
},
["Ráfaga de Fuego"] = {
89580,
137703,
164783,
164785,
164786,
164787,
176760,
},
["Summon Salhet's Lion Controller"] = {
89585,
},
["Bañado en Luz"] = {
89590,
122858,
1256384,
},
["Efecto de Desenmascarar"] = {
89594,
},
["Venda de Tol Barad"] = {
89595,
},
["Desenmascarar"] = {
89596,
},
["Rugido fiero"] = {
89599,
89600,
},
["Crear tiendas"] = {
89602,
},
["Maelstrom Nightmare Credit"] = {
89606,
},
["Invocar a Thrall"] = {
89607,
99891,
134061,
149464,
154565,
154566,
154646,
154647,
154655,
154656,
154667,
154668,
154674,
161664,
168774,
338587,
338588,
350610,
356862,
},
["Bloodsnarl Scavenger Credit"] = {
89608,
},
["Forcecast Bloodsnarl Scavenger Credit"] = {
89609,
},
["Invocar a Aggra"] = {
89610,
99887,
},
["Invocar a Muln"] = {
89611,
},
["Invocar a Nobundo"] = {
89612,
172647,
},
["Invocar a Alamuerte"] = {
89613,
97724,
},
["Maelstrom Nightmare Master Summon"] = {
89614,
},
["Maelstrom Nightmare Despawn"] = {
89615,
},
["Summon Hyenas Right"] = {
89616,
},
["The Rattle of Bones: Rattle of Bones Visual Aura"] = {
89617,
},
["Forcecast Summon Hyenas Right"] = {
89618,
},
["Invocar arco iris"] = {
89622,
132601,
132610,
132615,
},
["Summon Hyenas Left - SINGLE"] = {
89623,
},
["Forcecast Summon Hyenas Left - SINGLE"] = {
89624,
},
["Summon Hyenas Right - SINGLE"] = {
89625,
},
["Forcecast Summon Hyenas Right - SINGLE"] = {
89626,
},
["Llamada del agua"] = {
89629,
},
["Gran Papá"] = {
89637,
95707,
},
["Periodic Flame Aura"] = {
89643,
},
["Ametrallamiento de llamas"] = {
89645,
},
["Teletransporte de Muln"] = {
89647,
},
["Teletransporte de Aggra"] = {
89649,
},
["Teletransporte de Nobundo"] = {
89650,
},
["Teletransporte de Alamuerte"] = {
89651,
},
["Motivación de ogro"] = {
89652,
92747,
},
["Maelstrom Death Prevention Aura"] = {
89655,
},
["Maelstrom Fake Death Aura"] = {
89656,
},
["Maelstrom Fake Death Aura 2"] = {
89657,
},
["Maelstrom Fake Death Aura 3"] = {
89658,
},
["Iso'rath Awakening Teleport"] = {
89659,
},
["Yevaa Post Death Ping"] = {
89660,
},
["Explosión de vela"] = {
89663,
},
["Portal vil"] = {
89664,
200599,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["Cachorro de armadillo"] = {
89670,
96452,
96453,
},
["Burning Steppes Guardian Aura (A)"] = {
89672,
},
["Generic Quest Invisibility Detection 1 to Demon Creator"] = {
89673,
},
["Summon Personal Guardian (Keeshan 01)"] = {
89674,
},
["Invocar sangre de Iso'rath"] = {
89675,
89676,
89677,
89678,
},
["Summon Blood of Iso'rath Aura 1"] = {
89679,
},
["Summon Blood of Iso'rath Aura 2"] = {
89680,
},
["Summon Blood of Iso'rath Aura 3"] = {
89681,
},
["Summon Blood of Iso'rath Aura 4"] = {
89682,
},
["Summon Blood of Iso'rath Timer Aura 2"] = {
89686,
},
["Summon Blood of Iso'rath Timer Aura 3"] = {
89687,
},
["Summon Blood of Iso'rath Timer Aura 4"] = {
89688,
},
["Equipo de mercenario de élite de Uldum"] = {
89695,
},
["Broche para capa con cornamenta"] = {
89696,
},
["Túnel de viento"] = {
89698,
173915,
267878,
267885,
267945,
275919,
281715,
286394,
373023,
373074,
373124,
373173,
},
["Áspid de jade con ojos rubíes"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["Vela encendida"] = {
89706,
363426,
409119,
1280853,
1281709,
},
["Emboscada huargen"] = {
89707,
89708,
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["Salhet's Miss Aura"] = {
89709,
},
["Pendiente de oro con plumas"] = {
89711,
},
["Arañazo saltando"] = {
89712,
},
["ES LA ÚNICA FORMA"] = {
89713,
},
["Pulso de manguera"] = {
89715,
},
["Manguera de incendios"] = {
89716,
},
["Cáliz con joyas de Puñofundido"] = {
89717,
},
["Experto arqueólogo"] = {
89723,
},
["Artesano arqueólogo"] = {
89724,
},
["Maestro arqueólogo"] = {
89725,
},
["Gran maestro arqueólogo"] = {
89726,
},
["Ilustre gran maestro arqueólogo"] = {
89727,
},
["Aura deliciosa"] = {
89730,
},
["Asqueado"] = {
89732,
},
["Aura podrida"] = {
89734,
89735,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["Hechicería"] = {
89744,
},
["Misticismo"] = {
89745,
},
["Tormenta Vil"] = {
89751,
89753,
183701,
183703,
183704,
183879,
184006,
184279,
184280,
200949,
211917,
211919,
211921,
211933,
385111,
},
["Recoger espécimen"] = {
89752,
314302,
},
["Iso'roth Maw Credit"] = {
89754,
},
["Teletransporte a las Ruinas de Constellas"] = {
89755,
},
["Agotada"] = {
89756,
361986,
414353,
422388,
423695,
424981,
},
["Forcecast Iso'rath Fall Aura"] = {
89761,
},
["Summon Battle Camera Melee Move Bunny"] = {
89763,
},
["Vehículo de jugador"] = {
89770,
},
["Serrahuargos"] = {
89776,
},
["Quemar libro Crepuscular"] = {
89777,
},
["Invocar fuego pequeño"] = {
89779,
},
["Liberar fuegos fatuos"] = {
89782,
},
["Cólera de babosa"] = {
89783,
89784,
89785,
},
["Victoria en Tol Barad"] = {
89789,
89791,
94665,
94763,
99337,
99338,
},
["I'm an Oil Balloon"] = {
89790,
},
["Derrota en Tol Barad"] = {
89793,
},
["Torre de Tol Barad defendida"] = {
89794,
},
["Torre de Tol Barad dañada"] = {
89795,
},
["Torre de Tol Barad destruida"] = {
89796,
},
["Premio de maestro aventurero"] = {
89798,
},
["Summon Battle Camera Ranged Move Bunny"] = {
89799,
},
["Thrall Quest Ready Ping"] = {
89800,
},
["Thrall Quest Ready Aura"] = {
89801,
},
["Summon Battle Camera Ranged Target Bunny"] = {
89802,
},
["Flechas de llamas"] = {
89803,
92715,
92721,
146763,
146764,
146765,
147438,
147552,
},
["Fragmento de meteorito"] = {
89804,
245729,
265353,
},
["Flechas explosivas"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["I'm an Oil Gusher!"] = {
89807,
},
["Carbonizar magia"] = {
89808,
119905,
132411,
137178,
212620,
212623,
1276623,
},
["Megabengala"] = {
89809,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["Merodear al límite"] = {
89812,
},
["Romo's Death Grip Effect"] = {
89819,
},
["Romo's Death Grip Jump Charge"] = {
89820,
},
["Vara de Helcular"] = {
89821,
},
["Agarrar globo de aceite"] = {
89822,
},
["Summon Earthen Ring Gryphon Exit"] = {
89823,
},
["Ira de Helcular"] = {
89824,
},
["Crear lata de aceite de Troncoferro"] = {
89825,
},
["Romo's Vaporizing Explosion"] = {
89826,
},
["Forcecast Iso'rath Exit"] = {
89827,
},
["Engrasar trituradora"] = {
89828,
},
["Engrasada"] = {
89829,
},
["Abofetear a trabajador aterrado"] = {
89830,
},
["Géiser de llamas"] = {
89833,
177320,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["Mención de honor de los celadores de Baradin"] = {
89835,
},
["Mención de honor del Mando de Grito Infernal"] = {
89836,
},
["Drenado de poder"] = {
89840,
241009,
309607,
317740,
362205,
1214022,
1215376,
1215382,
1215541,
},
["Ganancia de poder"] = {
89841,
89898,
297121,
298031,
305475,
309606,
310179,
319016,
319311,
353701,
386219,
},
["Bandeja de bebidas"] = {
89842,
90909,
278657,
279180,
},
["Teleport To Center (North)"] = {
89843,
},
["Teleport To Center (West)"] = {
89844,
},
["Summon Personal Guardian (Keeshan 02)"] = {
89868,
},
["Summon Personal Guardian (Keeshan 03)"] = {
89869,
},
["Summon Personal Guardian (Troteman)"] = {
89871,
},
["Ídolo Espina Ahumada siniestro"] = {
89890,
},
["Presea de cinabrio"] = {
89891,
},
["Moneda de Eldre'Thalas"] = {
89893,
},
["Guja destrozada"] = {
89894,
},
["Concha de amonites retorcida"] = {
89895,
},
["Anillo de dragón Verde"] = {
89896,
},
["Ganancia de poder periódica"] = {
89897,
},
["Sentencias del justo"] = {
89899,
},
["Pellejos de Grolvitar"] = {
89903,
},
["Golpe de víbora"] = {
89904,
},
["Sentencias del audaz"] = {
89906,
198798,
},
["Estado de puerta elemental"] = {
89907,
},
["Cóctel goblin"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
},
["Flujo de chakra"] = {
89912,
},
["Indulgencia del penitente"] = {
89913,
},
["Aliento de Cenarius"] = {
89914,
},
["Item - Priest T11 Shadow 2P Bonus"] = {
89915,
},
["AODR: Summon Xi'lun"] = {
89916,
},
["Estado de zona de Naturaleza"] = {
89917,
98676,
},
["Aplastón"] = {
89918,
},
["AODR: Summon Neeralak"] = {
89919,
},
["AODR: Summon Thorg'izog"] = {
89921,
},
["Item - Priest T11 Shadow 4P Bonus"] = {
89922,
},
["Item - Hunter T11 2P Bonus"] = {
89923,
},
["Mascar"] = {
89924,
142445,
142446,
372502,
392007,
1270771,
},
["Item - Hunter T11 4P Bonus"] = {
89925,
96411,
},
["Guijarro resonador"] = {
89929,
},
["Tormentilla espiral"] = {
89930,
},
["Cabrilla giratoria"] = {
89931,
},
["Línea de falla"] = {
89932,
89933,
89936,
90078,
96619,
96620,
96621,
141418,
141419,
141420,
},
["Item - Warlock T11 2P Bonus"] = {
89934,
},
["Item - Warlock T11 4P Bonus"] = {
89935,
},
["Guarda del Rompemundos"] = {
89942,
90055,
101309,
},
["Summon Colin to Summit"] = {
89943,
},
["AODR: Summon Camera/Phase"] = {
89947,
},
["Generic Quest Invisibility 23"] = {
89954,
},
["Whisperwind Lasher Trigger Spell"] = {
89960,
},
["Force Update Auras"] = {
89963,
},
["Despejar glifo"] = {
89964,
90647,
111621,
},
["Two Tents Completion"] = {
89965,
},
["Neeralak humeante"] = {
89966,
},
["Brazos detrás de la espalda"] = {
89967,
},
["Invisibility Detection Quest 6"] = {
89969,
},
["Cámara de Orkus"] = {
89970,
},
["Summon Orkus Camera"] = {
89971,
},
["Invocar a Sullah"] = {
89973,
},
["Invocar a Fardollama"] = {
89975,
},
["Forcecast Summon Baleflame"] = {
89976,
},
["AODR: Summon Hellmondath"] = {
89977,
},
["GRANT TRACKING QUEST CREDIT"] = {
89979,
},
["See Two Tents"] = {
89980,
},
["Invocar a Vanndar"] = {
89984,
90001,
90210,
},
["Invocar a Kasha"] = {
89985,
90002,
90123,
90278,
},
["Invocar a Balinda"] = {
89986,
90003,
90211,
},
["Cancel Cinematic"] = {
89987,
90061,
90128,
90711,
91358,
91383,
91607,
91657,
94625,
94681,
},
["Desatar esencia"] = {
90028,
},
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["Indomable"] = {
90044,
90045,
108007,
108008,
109785,
109786,
126533,
202095,
238989,
316643,
431863,
},
["Vórtice de tormenta"] = {
90046,
371423,
371459,
},
["Fuerza renegada"] = {
90047,
91009,
},
["Tromba de torpedos"] = {
90048,
90084,
},
["Caída de dragón"] = {
90049,
},
["Fire Torpedo Trigger"] = {
90050,
},
["¡Esto es Costasur!"] = {
90057,
},
["La nada"] = {
90065,
},
["Quest Invisibility 29"] = {
90066,
},
["AODR: Summon Obsidian-Cloaked Dragon"] = {
90069,
},
["Move Alliance Occupants Blackout"] = {
90070,
},
["Vuelo en dragón cubierto de obsidiana"] = {
90071,
},
["Ataque de caverna de Ozumat"] = {
90072,
},
["Llama de el Vuelo Rojo"] = {
90079,
},
["Exclamación roja"] = {
90080,
},
["AoDR: Player Teleport"] = {
90081,
},
["Invocar a Harrison Jones"] = {
90082,
94201,
},
["Mochila Tol'vir"] = {
90085,
},
["invocar máquina de almas"] = {
90086,
},
["Máquina de almas"] = {
90087,
90168,
},
["Move Horde Occupants Blackout"] = {
90088,
},
["Reduced Productivity Completion Check"] = {
90089,
},
["Missing Pieces Completion Check"] = {
90090,
},
["Chapter 1 Completion Event"] = {
90091,
},
["Locura simiesca"] = {
90094,
},
["Axe to the Head Targeting"] = {
90097,
},
["Hacha a la cabeza"] = {
90098,
},
["Observar"] = {
90099,
322716,
362709,
},
["Objetivo de Observar"] = {
90100,
},
["Kit de animación de marca de Agostar"] = {
90101,
},
["Squirrel Scrubber Vehicle Aura"] = {
90102,
},
["Ardilla aplastada"] = {
90103,
},
["Squirrel Scrubber Forcecast to Squirrel"] = {
90104,
},
["Squirrel Scrubber Vehicle Aura (No Summon)"] = {
90105,
},
["Absorber esencia"] = {
90107,
302326,
1240637,
1241238,
1262529,
1262530,
},
["Explosion (Fire) (3.00)"] = {
90109,
},
["Summon Battle Camera Light Bunny"] = {
90110,
},
["Warning Timer"] = {
90111,
},
["Capturar fuego fatuo"] = {
90112,
90114,
90156,
240125,
},
["Efecto de Radiancia del sol"] = {
90118,
},
["Viaje al Purgatorio"] = {
90122,
},
["Taxi: Whisperwind Grove to Irontree Clearing"] = {
90126,
},
["Orkus Broadcast"] = {
90129,
},
["Drizle escapa"] = {
90133,
},
["Detección de sigilo de Myzerian"] = {
90136,
},
["Embozo de los creadores"] = {
90139,
},
["Threat Periodic"] = {
90141,
},
["Chapter 2 Completion Event"] = {
90142,
},
["Summon Nahom Battle Controller"] = {
90143,
},
["Forcecast Summon Neferset Infantry 1"] = {
90144,
},
["Invocación de Morapecado"] = {
90147,
},
["Forcecast Summon Neferset Infantry 2"] = {
90149,
},
["Forcecast Summon Neferset Infantry 3"] = {
90150,
},
["Deputy Clunky Force Cast"] = {
90152,
},
["Forcecast Summon Colossus 1"] = {
90153,
},
["Forcecast Summon Colossus 2"] = {
90154,
},
["Taxi: Whisperwind Grove to Talonbranch Glade"] = {
90155,
},
["Item - Druid T11 Restoration 2P Bonus"] = {
90157,
},
["Item - Druid T11 Restoration 4P Bonus"] = {
90158,
},
["Item - Druid T11 Balance 2P Bonus"] = {
90160,
},
["Generic Quest Invisibility Detection 4"] = {
90161,
},
["Item - Druid T11 Feral 2P Bonus"] = {
90162,
},
["Item - Druid T11 Balance 4P Bonus"] = {
90163,
},
["Item - Druid T11 Feral 4P Bonus"] = {
90165,
},
["Fuerza de la pantera"] = {
90166,
},
["Azote de aplastador"] = {
90207,
90208,
},
["Summon Purgation Actors"] = {
90213,
},
["<INTERNAL>Old Friends: On Exit Back Seat"] = {
90246,
},
["Generic - Stop Playing Current Music"] = {
90247,
},
["Hotfix Prep"] = {
90248,
},
["Send General Trigger 1"] = {
90252,
90253,
146292,
149695,
149922,
150120,
150169,
150172,
150178,
150180,
150374,
151722,
155697,
157593,
159041,
},
["Send General Trigger 2"] = {
90254,
149714,
149961,
150171,
150183,
155561,
},
["Invocar montaraz"] = {
90258,
},
["Detect Invisibility 20"] = {
90260,
},
["Fase de rescate tripal"] = {
90261,
},
["Fire State - Chest"] = {
90263,
},
["No Gloves/Bracers/Tabard/Shirt"] = {
90264,
},
["Maestro jinete"] = {
90265,
90266,
},
["Licencia de maestro de vuelo"] = {
90267,
90269,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Bendición de Fuego"] = {
90279,
90280,
},
["Flight, Quest Invis"] = {
90281,
},
["Send Event 27246"] = {
90283,
},
["Cancel Quest Invisibility 9"] = {
90284,
},
["Force Cast Blessing of Fire"] = {
90285,
},
["Summon Elder Twilight Pyremaw"] = {
90288,
},
["Item - Mage T11 2P Bonus"] = {
90290,
},
["Item - Mage T11 4P Bonus"] = {
90291,
},
["Liberar guardia de fuego"] = {
90292,
},
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Item - Warrior T11 DPS 4P Bonus"] = {
90295,
},
["Item - Warrior T11 Protection 2P Bonus"] = {
90296,
},
["Item - Warrior T11 Protection 4P Bonus"] = {
90297,
},
["Item - Paladin T11 Retribution 2P Bonus"] = {
90298,
},
["Item - Paladin T11 Retribution 4P Bonus"] = {
90299,
},
["Item - Paladin T11 Protection 2P Bonus"] = {
90301,
},
["Item - Paladin T11 Protection 4P Bonus"] = {
90306,
},
["Item - Paladin T11 Holy 2P Bonus"] = {
90310,
},
["Radiante"] = {
90311,
414307,
414308,
414309,
1226805,
1226806,
},
["Item - Paladin T11 Holy 4P Bonus"] = {
90313,
},
["Do it Yourself: Cat's Mark - Jack"] = {
90316,
},
["Do it Yourself: Cat's Mark - Bruno"] = {
90317,
},
["Do it Yourself: Cat's Mark - Frankie"] = {
90318,
},
["Summon Elder Twilight Pyremaw, Master"] = {
90324,
},
["Phase Push Aura"] = {
90330,
},
["Phase Qualifying Aura"] = {
90331,
},
["Destruir arma"] = {
90332,
},
["Falla magmática"] = {
90333,
90334,
90335,
},
["Arruinar trineo"] = {
90336,
},
["Endurecer caparazón"] = {
90339,
438706,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["Eliminar planos"] = {
90343,
},
["Cristal lunar"] = {
90344,
},
["Compartir salud"] = {
90345,
90346,
94676,
101502,
101503,
103057,
103058,
104821,
109547,
109548,
193241,
193242,
216895,
216896,
216897,
216898,
244098,
244103,
244711,
257743,
},
["Completar criterios"] = {
90349,
},
["Summon - Farson Prisoner"] = {
90350,
92141,
},
["Laúd a la espalda"] = {
90353,
90699,
90716,
131771,
275785,
},
["Summon - Farson Horse"] = {
90354,
92206,
},
["Force Cast - Farson Horse"] = {
90356,
92227,
},
["Guardian Phase Aura"] = {
90357,
},
["Ping - Farson Prisoner"] = {
90358,
},
["Permanent Feign Death (Orkus Special)"] = {
90359,
},
["Estado de nado"] = {
90360,
},
["Apply Quest Invis Zone 20"] = {
90362,
},
["Eliminar disfraz de Roca Negra"] = {
90365,
},
["Necessary Roughness: Spawned Bilgewater Buccaneer Invisibility"] = {
90366,
},
["Invocar vástago rojo liberado"] = {
90368,
},
["Invocar a vástago verde liberado"] = {
90369,
},
["Invocar vástago azul liberado"] = {
90370,
},
["Invocar vástago bronce liberado"] = {
90371,
},
["Río de lava"] = {
90373,
},
["Summon Slider Cider-Marinated Meat"] = {
90374,
},
["Invocar orbe de cristal transparente"] = {
90375,
},
["Invocar saco de flamante durmiente"] = {
90376,
},
["Falling Dust A"] = {
90377,
},
["Roca en caída"] = {
90378,
415963,
416023,
416060,
416174,
},
["Quest Complete 28400"] = {
90379,
},
["Falling Dust B"] = {
90380,
},
["Explosión asoladora"] = {
90381,
},
["Bad Datas Initialize"] = {
90383,
},
["Zona de ira"] = {
90385,
90932,
},
["Ping Harrison"] = {
90386,
},
["Bad Datas Abandon"] = {
90388,
},
["Canalización de sangre"] = {
90389,
180561,
243129,
255549,
256524,
259353,
430554,
},
["Corazón lunar"] = {
90393,
},
["Oleaje"] = {
90398,
101687,
},
["Master Summon Tho'kesh"] = {
90400,
},
["Invocar a Tho'kesh"] = {
90402,
},
["Apagar"] = {
90405,
116529,
127260,
127321,
155211,
183878,
209080,
224730,
263780,
264334,
291076,
311403,
330428,
330429,
330433,
1221430,
1221432,
1288117,
},
["Activar charcos"] = {
90409,
},
["Espada dentada de Tunadil el Redentor"] = {
90410,
},
["Aldaba soberbia"] = {
90411,
},
["Talón de bota con ornamentos"] = {
90412,
},
["Orinal dorado"] = {
90413,
},
["Yelmo alado de Coramartillo"] = {
90415,
},
["Eject Passenger All"] = {
90416,
},
["Envenenar suministros de grano"] = {
90417,
},
["Tribuna volcánica"] = {
90418,
},
["Escudo petrificado Ferroestrella"] = {
90419,
},
["Maceta con forma de calavera"] = {
90420,
},
["Pulsera de jade y monedas"] = {
90421,
},
["Rajadura colosal"] = {
90422,
},
["Figurilla de Gahz'rilla"] = {
90423,
},
["Glubtok Transition Invisibility"] = {
90424,
},
["Llevado por Cromush"] = {
90427,
},
["Cetro de Atal'ai"] = {
90429,
},
["Insecto en ámbar"] = {
90433,
},
["Golpe lunar"] = {
90434,
90435,
90437,
90439,
237632,
241097,
241104,
241105,
241155,
282486,
282487,
282488,
282489,
282491,
292673,
292700,
},
["Master See Harrison"] = {
90438,
},
["Generic Quest Invisibility 17"] = {
90442,
},
["Quest Accept"] = {
90450,
195353,
356686,
},
["Ánfora kaldorei"] = {
90451,
},
["Mandíbulas de tiburón antiguo"] = {
90452,
},
["Horquilla de plata y malaquita"] = {
90453,
},
["Item - Death Knight T11 Blood 2P Bonus"] = {
90454,
},
["Item - Death Knight T11 Blood 4P Bonus"] = {
90456,
},
["Item - Death Knight T11 DPS 2P Bonus"] = {
90457,
},
["Caja de música delicada"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["Espejo de almas de Altonato"] = {
90464,
},
["Plan mortal"] = {
90472,
},
["Item - Rogue T11 4P Bonus"] = {
90473,
},
["Summon Personal Guardian (Ariok 01)"] = {
90481,
},
["Summon Personal Guardian (Ariok 02)"] = {
90482,
},
["Summon Personal Guardian (Ariok 03)"] = {
90483,
},
["Summon Personal Guardian (Eitrigg)"] = {
90485,
},
["The Makers' Engine - Completion Event"] = {
90492,
},
["Conjunto de estatuas de druida y de sacerdote"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["Olas impetuosas"] = {
90498,
278713,
279181,
279187,
},
["Item - Shaman T11 Restoration 4P Bonus"] = {
90499,
},
["Item - Shaman T11 Enhancement 2P Bonus"] = {
90501,
},
["Item - Shaman T11 Enhancment 4P Bonus"] = {
90502,
},
["Item - Shaman T11 Elemental 2P Bonus"] = {
90503,
},
["Escudo abollado de Horuz Matacuervos"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["Bastón agostado del sacerdote de las Sombras Anund"] = {
90506,
},
["Comemuerte"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["Cetro de Charlga Filonavaja"] = {
90509,
},
["Cadena de mitril de Forjainquina"] = {
90518,
},
["Bastón de calaveras de Forjatiniebla"] = {
90519,
},
["Gnomo de relojería"] = {
90521,
90523,
},
["Caparazón acuático"] = {
90522,
103686,
103688,
103744,
124428,
124653,
},
["Guarda patán"] = {
90546,
},
["Cáliz de los reyes de la montaña"] = {
90553,
},
["Diente con empaste de oro"] = {
90558,
},
["Throw Food Targeting - Melon"] = {
90561,
},
["Throw Food Targeting - Steak"] = {
90562,
},
["Throw Food Targeting - Mystery Meat"] = {
90563,
},
["Throw Food Targeting - Loaf"] = {
90564,
},
["Throw Food Targeting - Bun"] = {
90565,
},
["Cuchillo de sacrificio Drakkari"] = {
90581,
},
["Throw Food Targeting - Rotten Melon"] = {
90582,
},
["Throw Food Targeting - Rotten Steak"] = {
90583,
},
["Throw Food Targeting - Rotten MM"] = {
90584,
},
["Throw Food Targeting - Rotten Loaf"] = {
90585,
},
["Throw Food Targeting - Rotten Bun"] = {
90586,
},
["Zin'rokh, Destructora de Mundos"] = {
90608,
},
["Cuerda con perlas rosas pequeñas"] = {
90609,
},
["Cofre de animales de cristal pequeños"] = {
90610,
},
["Vial de cristal rajado"] = {
90611,
},
["Cetro de Xavius"] = {
90612,
},
["Campanillas de viento kaldorei"] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["Vestido de la reina Azshara"] = {
90616,
},
["Brazo de raptor con plumas"] = {
90617,
},
["Pez antiguo sañoso"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["Rey dorado"] = {
90621,
},
["Escorpión de bronce diminuto"] = {
90622,
},
["Falling Rock, Anim 0"] = {
90624,
},
["Enormous Gyreworm Spawn/Death"] = {
90627,
},
["Transformación de gusaespiral enorme"] = {
90629,
},
["Fourth and Goal: Panicked Citizen Invis"] = {
90636,
},
["Vulpix"] = {
90637,
93698,
93699,
},
["Ruby Crystal Cluster Interaction"] = {
90644,
},
["Invocar a flamante caído"] = {
90645,
},
["AOE Kill Credit"] = {
90646,
1215758,
},
["Summon Whirlpool Camera Bunny"] = {
90648,
},
["Whirlpool Camera Timer"] = {
90649,
},
["Generic Loot FX - Quest Zone-Specific 1 Vision Required"] = {
90650,
},
["Derribo demasiado cerca"] = {
90658,
},
["Golpe duro"] = {
90662,
285255,
328003,
},
["Too Close Knockback Effect"] = {
90663,
},
["Salpicadura de agua de vórtice"] = {
90670,
},
["Crear moscallama"] = {
90672,
},
["Escudo acuático"] = {
90677,
110189,
110190,
110198,
},
["Bendición de Nochealba"] = {
90679,
90685,
},
["Throw Food Targeting - Murloc"] = {
90681,
},
["Ciervoexplosión"] = {
90686,
},
["Confalón de batalla de los celadores de Baradin"] = {
90687,
90718,
},
["Confalón de batalla del Mando de Grito Infernal"] = {
90688,
90725,
},
["Sanar de Janet"] = {
90694,
},
["Renovar de Janet"] = {
90696,
},
["Lanzar Esfera Arcana"] = {
90701,
},
["Punición de Janet"] = {
90702,
},
["Repulsión Arcana"] = {
90709,
392075,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Cámara del Molino Tarren"] = {
90714,
},
["Gran maza del guardia de piedra Mur'og"] = {
90720,
},
["Remanente de vela gris"] = {
90728,
},
["Cuchillo de carne oxidado"] = {
90730,
},
["Cetro de Nekros Aplastacráneos"] = {
90732,
},
["Vortex Blackout"] = {
90733,
},
["Figurilla de lobo fiero"] = {
90734,
},
["Campo de restauración"] = {
90736,
},
["Teletransporte de vórtice"] = {
90740,
},
["Zona de fuego"] = {
90743,
90751,
90752,
100702,
100703,
100704,
101225,
141373,
141393,
301911,
396870,
396911,
415134,
422266,
422305,
422310,
1297649,
},
["Cancel Vortex Water Splash"] = {
90748,
},
["Zona de lava"] = {
90754,
447917,
},
["Limpiar corrupción"] = {
90757,
267768,
1295157,
},
["Filos ardientes"] = {
90759,
185839,
185840,
185841,
201077,
224603,
240280,
241970,
241972,
406163,
452408,
453177,
1245654,
},
["Montar sobre artillería confiscada"] = {
90763,
},
["Jugo gástrico"] = {
90765,
},
["Hovering Anim State"] = {
90766,
},
["Corrosión digestiva"] = {
90782,
},
["Salida de vórtice"] = {
90784,
},
["Vuelo de mascota"] = {
90786,
},
["Transformar: fuego fatuo"] = {
90793,
},
["Seat 04"] = {
90796,
90797,
91662,
91663,
},
["Altonato liberado"] = {
90798,
},
["Reverse Cast Ride ARTILLERY SPECIAL"] = {
90799,
},
["Invocar vehículo de artillería"] = {
90800,
},
["Digestive Screen Effect 1"] = {
90803,
},
["Digestive Screen Effect 2"] = {
90804,
},
["Digestive Screen Effect 3"] = {
90805,
},
["Summon Personal Guardian (Hargoth)"] = {
90813,
},
["The New You: Cat's Mark - Gappy Silvertooth"] = {
90814,
},
["Isorath Squad Team Aura"] = {
90815,
},
["The New You: Cat's Mark - Szabo"] = {
90816,
},
["Earth Ring Team Broadcast"] = {
90817,
},
["The New You: Cat's Mark - Missa Spekkies"] = {
90818,
},
["Escudo flameante"] = {
90819,
90830,
},
["Summon Personal Guardian (Jalara)"] = {
90820,
},
["Summon Personal Guardian (Duarn)"] = {
90822,
},
["Summon Personal Guardian (Mylra)"] = {
90823,
},
["Látigo maligno"] = {
90831,
},
["Baldosa de arcilla con vidrio"] = {
90832,
},
["Copa de beber de calavera"] = {
90833,
},
["Flecha mental"] = {
90842,
},
["Ornato del primer chamán"] = {
90843,
172459,
},
["Prismático"] = {
90847,
163686,
243775,
252905,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Argolla con campanas doradas"] = {
90853,
},
["Visionario"] = {
90854,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Arpa tallada en madera exótica"] = {
90860,
},
["Pisapapeles plateado extraño"] = {
90861,
},
["Cetro de Nathrezim"] = {
90864,
},
["Llamada de alma en pena"] = {
90871,
90976,
},
["Llevado por alma en pena"] = {
90873,
90874,
},
["Hooked Net Summon Effect"] = {
90882,
},
["Hooked Net Summon Trigger"] = {
90883,
},
["Hora de la brujería"] = {
90885,
90887,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
95763,
},
["Reloj de arena de brujería"] = {
90888,
},
["Furia de los terráneos"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Beso de la muerte"] = {
90895,
105582,
151384,
241798,
336133,
345267,
1303585,
},
["Zarcillos de oscuridad"] = {
90896,
90898,
90899,
},
["Mirada del alma en pena"] = {
90903,
},
["Vaporoso"] = {
90911,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["Sofocador de mundos"] = {
90927,
},
["Quest Credit: Duarn"] = {
90934,
},
["Quest Invisibility 17"] = {
90940,
},
["Quest Credit: Mylra"] = {
90942,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Escafandra de ogro mago"] = {
90948,
},
["Vientos de los muertos"] = {
90953,
90985,
90986,
},
["Vaina de espada barroca"] = {
90968,
},
["Cancelar detección de invisibilidad"] = {
90969,
},
["Absorber espíritu"] = {
90971,
},
["Candelabro de cristal refinado"] = {
90974,
},
["Retrato dignificado"] = {
90975,
},
["Invocar Hablaalmas"] = {
90977,
},
["Llegada de los Naaru"] = {
90983,
91752,
},
["La última reliquia de Argus"] = {
90984,
},
["Fusta de elekk chapada"] = {
90987,
},
["Llave de la arqueta intrincada"] = {
90988,
},
["Himno de poder"] = {
90989,
90992,
},
["Crescendo de sufrimiento"] = {
90996,
91002,
91003,
},
["Hacha barbada Nafsavar"] = {
90997,
},
["Canto de aflicción"] = {
90998,
},
["Magia temible"] = {
91007,
92318,
},
["Chaira"] = {
91008,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Asediador de sílex"] = {
91012,
},
["Temporraíz"] = {
91013,
},
["Fíbula de capa dentuda"] = {
91014,
},
["Poder de almas"] = {
91019,
195147,
1315556,
},
["Descubrir debilidad"] = {
91021,
91023,
107988,
109742,
109744,
165515,
316219,
316220,
1264521,
},
["Combat Check Aura"] = {
91022,
},
["Revelación"] = {
91024,
92320,
},
["Item - Proc Mastery"] = {
91025,
92322,
},
["Revelación del corazón"] = {
91027,
92325,
},
["Juicio del corazón"] = {
91041,
92328,
},
["Magia de batalla"] = {
91047,
},
["Designar objetivo"] = {
91055,
166573,
166947,
},
["Invocar prole Crepuscular"] = {
91058,
},
["Bloody Explosion - Hands"] = {
91061,
},
["Garras tajantes"] = {
91064,
454922,
},
["Invocar a Mau'ari"] = {
91073,
},
["Fuego fatuo vengativo"] = {
91075,
91076,
},
["Salto azogado"] = {
91077,
200618,
263142,
263143,
357828,
},
["Ácido estomacal"] = {
91078,
213242,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Frenesí juju"] = {
91082,
},
["Collar espinado"] = {
91084,
},
["Colocar arma nuclear de bolsillo goblin"] = {
91085,
},
["Esqueleto de protodraco"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["Ácido de estómago revuelto"] = {
91100,
},
["Chorro de lanzallamas"] = {
91101,
},
["Explosión digestiva"] = {
91105,
91109,
},
["Impacto de artillería"] = {
91108,
},
["Cosmetic - Xplosion"] = {
91117,
148006,
},
["Cosmetic - Immolation (Whole Body) 20 Sec"] = {
91119,
},
["Bomba tectónica"] = {
91121,
212989,
},
["Disable Flying Mounts"] = {
91124,
},
["Infantryman KC Dummy"] = {
91126,
},
["Invocar cerebro de dios antiguo"] = {
91131,
},
["Huella de tentáculo de kraken"] = {
91132,
},
["Reloj de sol arácnido"] = {
91133,
},
["Leviatán"] = {
91135,
179830,
},
["Sabiduría del leviatán"] = {
91136,
429221,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Lágrimas purificadoras"] = {
91138,
91139,
91140,
},
["Himno"] = {
91141,
},
["Himno fluido"] = {
91143,
},
["Cantolluvia"] = {
91144,
},
["Suicidio de soldado de infantería"] = {
91146,
},
["Bendición de Isiset"] = {
91147,
91149,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Restricted Enable Flying Mounts"] = {
91151,
},
["Alma expansiva"] = {
91155,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["Cetro de Nezar'Azret"] = {
91170,
},
["Teletransporte a la cueva de los yeti"] = {
91178,
},
["Llamarada de los cielos"] = {
91179,
91180,
91181,
91185,
91189,
91195,
91196,
95248,
95249,
},
["Emboscada de yeti"] = {
91183,
},
["Alma domeñada"] = {
91184,
92332,
},
["Anillo de rubíes infectado"] = {
91188,
},
["Derribo de yeti"] = {
91190,
},
["Caja de corazones truculenta"] = {
91191,
},
["Patrón de Luz"] = {
91192,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["Cosmetic - Stealth Anims"] = {
91194,
},
["Cornisa de seis garras"] = {
91197,
},
["Sabiduría del veterano"] = {
91198,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["Búcaro de sangre de jormungar"] = {
91209,
},
["Banderín garabateado de visir"] = {
91211,
},
["Bendición del dios antiguo"] = {
91214,
},
["Caja de acertijo de Yogg-Saron"] = {
91215,
},
["Kris de plata de Korl"] = {
91219,
},
["Mazo de guerra de Ojoardiente"] = {
91221,
},
["Sacudido"] = {
91222,
128055,
140301,
372980,
442324,
444247,
},
["Guanteletes con pinchos de Yunque Colérico"] = {
91223,
},
["Palabra de la emperatriz Zoe"] = {
91224,
},
["Cetro de Barbabronce"] = {
91225,
},
["La hija del tabernero"] = {
91226,
94719,
94727,
255210,
},
["Bastón de señor feudal hechicero Thaurissan"] = {
91227,
},
["Distensión sucia"] = {
91233,
},
["Waltz Right In: Beam to Left Hand"] = {
91234,
},
["Waltz Right In: Beam to Breath"] = {
91235,
},
["Waltz Right In: Beam to Chest"] = {
91236,
},
["Waltz Right In: Beam to Base"] = {
91237,
},
["Wintergrasp - Inactive Enable Flying Mounts"] = {
91262,
},
["Detonar trampas"] = {
91263,
},
["Summon Earthen Ring Gryphon"] = {
91271,
},
["Transition Restricted Enable Flying Mounts"] = {
91276,
},
["Alma ardiente"] = {
91277,
144689,
144690,
204754,
205704,
216040,
216041,
274289,
280012,
337547,
352325,
352572,
391144,
},
["Chili Ardentrañas"] = {
91278,
91279,
},
["Escoltando a un mensajero Martillo Salvaje"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Distintivo de valor Ramkahen"] = {
91290,
},
["Cáscara de huevo"] = {
91296,
91308,
},
["Invocar crías"] = {
91297,
93679,
222445,
222449,
224445,
296120,
455158,
455164,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["Invocar fuego creciente"] = {
91301,
},
["Invocar flor de escarcha"] = {
91302,
},
["Conversión"] = {
91303,
119975,
119980,
294956,
295029,
},
["Huevo místico"] = {
91305,
91306,
91310,
91311,
},
["Sombras burlescas"] = {
91307,
},
["Sentimiento de inquietud"] = {
91315,
},
["Adoración"] = {
91317,
251603,
307003,
337359,
},
["Entrando a campo de batalla"] = {
91318,
309649,
},
["Ojo interno"] = {
91320,
92329,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Punto ciego"] = {
91322,
92331,
111240,
121153,
141556,
141623,
328085,
},
["Toque sombrío"] = {
91324,
},
["Vórtice de sombras"] = {
91325,
119927,
119928,
150146,
218419,
218426,
},
["Devoción retorcida"] = {
91331,
},
["Summon Drek'thar/Crew"] = {
91332,
},
["Levantamiento de pesos"] = {
91336,
409389,
410257,
431718,
},
["Mejora dietética"] = {
91338,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Bendición del cazamareas"] = {
91340,
},
["Araña de esquisto diminuta"] = {
91343,
},
["¡Batalla!"] = {
91344,
151733,
},
["Favorecido"] = {
91345,
},
["Polarización"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Aid of the Frostwolf Camera"] = {
91354,
},
["Summon Aid of the Frostwolf Camera"] = {
91356,
},
["See Decorations in Kirthaven"] = {
91359,
},
["Summon Drek'Thar/Crew"] = {
91360,
},
["Item - Proc Strength"] = {
91361,
91814,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Alentado"] = {
91363,
91364,
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Invocar a Phaoris"] = {
91367,
91630,
},
["Ojo de fatalidad"] = {
91368,
91370,
},
["Invocar a Nadun"] = {
91372,
},
["Volante"] = {
91373,
474289,
474291,
474301,
474302,
},
["Destreza de batalla"] = {
91374,
91376,
},
["Summon Post-Orsis Event Camera"] = {
91377,
},
["Cosmetic - Shaman Unleash Frost State"] = {
91378,
},
["Maestro post-Orsis"] = {
91379,
},
["Forcecast Post-Orsis Master"] = {
91380,
},
["General Trigger Self"] = {
91382,
},
["Ring 1"] = {
91384,
},
["Ring 2"] = {
91385,
},
["Ring 3"] = {
91386,
},
["Reset Ring List"] = {
91389,
},
["Cosmetic - Custom 01 State (Self)"] = {
91390,
},
["Controlador de invocación de Lilith"] = {
91391,
},
["Invocar a Lilith"] = {
91393,
},
["Transformación en Operativo de la IV:7"] = {
91395,
91396,
},
["¡Agua!"] = {
91399,
442366,
},
["Ofrecer agua"] = {
91400,
256172,
},
["Ocultarse"] = {
91410,
165848,
165849,
471882,
},
["Decapitación"] = {
91414,
},
["Ping Vehicle"] = {
91417,
104508,
105131,
115050,
183118,
267295,
339176,
},
["Finalización"] = {
91422,
197406,
340089,
382525,
},
["Teleport Timer Aura"] = {
91424,
},
["Smoke From Fire Fast"] = {
91462,
110942,
},
["Cosmetic - Immolation (Whole Body) Until Canceled"] = {
91512,
},
["Toque oscuro"] = {
91522,
},
["Teletransporte de Harrison"] = {
91534,
91570,
},
["Fire From the Sky Initialize"] = {
91549,
},
["Llaves del bólido"] = {
91551,
},
["Ping Camera"] = {
91552,
93998,
94058,
94140,
97267,
97654,
97730,
102858,
},
["Nube fétida"] = {
91554,
},
["Invocar objetivo de haz"] = {
91558,
97416,
97780,
98568,
105995,
202003,
},
["Player Summon Beam Target"] = {
91560,
},
["Disparo triturador"] = {
91571,
130162,
130629,
133704,
282537,
282538,
1253131,
1253132,
},
["Helix Chest Bomb Emote"] = {
91572,
},
["Ronda de destructor"] = {
91574,
},
["Invocar a Darnell"] = {
91576,
91938,
92229,
},
["Loot Cannon Powder Ping"] = {
91586,
},
["Force Cannon Powder"] = {
91587,
},
["Summon The Bloody Wave (NPC)"] = {
91588,
},
["General Trigger (Override Points) (AE)"] = {
91589,
195331,
295385,
413171,
},
["General Trigger (Override Points)"] = {
91590,
132677,
},
["Invocar carraca"] = {
91591,
},
["Force Cast Summon the Bloody Wave"] = {
91592,
},
["Wedding Phase Aura"] = {
91594,
},
["Repostar"] = {
91595,
},
["Switch Passenger 1 to Seat (Override Points)"] = {
91596,
},
["Enrollar"] = {
91597,
112844,
},
["Teleport Player - Final"] = {
91598,
},
["Fallo de misión"] = {
91599,
},
["Rapiñador Neferset"] = {
91600,
},
["Instant Boulder Poof Spawn"] = {
91601,
},
["Kill Credit - Race 1"] = {
91602,
},
["Subject Nine: Gizmo Helmet"] = {
91603,
},
["Mapa de circuito"] = {
91605,
},
["Invocar apocalipsis Pico Tormenta"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["Serpientes de Zakahn"] = {
91614,
},
["Bestia alterada"] = {
91615,
},
["Guerra termonuclear global"] = {
91617,
},
["Arcane Barrage (Impact)"] = {
91618,
1265053,
},
["Los Rayos y los Truenos"] = {
91619,
},
["Force Cast Fail Quest"] = {
91621,
},
["Mejorar magia"] = {
91624,
},
["Fade to Black - DGK"] = {
91627,
101901,
},
["Summon High Council Event Camera"] = {
91628,
},
["Apocalipsis de Pico Tormenta"] = {
91632,
91648,
},
["Oleada de tierra"] = {
91633,
189797,
217027,
217029,
217031,
320746,
320747,
320756,
344478,
355508,
390511,
390512,
390513,
390514,
390541,
390542,
390543,
409456,
409584,
410712,
410715,
410719,
414452,
455590,
457566,
},
["Invocar sumo sacerdote"] = {
91634,
},
["Invocar a alto comandante"] = {
91635,
},
["Invocar a Magruder"] = {
91636,
},
["Invocar a Pixin"] = {
91637,
},
["Invocar arma nuclear goblin de bolsillo"] = {
91638,
91640,
91641,
91642,
},
["Quest Invisibility Detection 10"] = {
91639,
102595,
},
["Invocar visir"] = {
91643,
},
["Maestro del Alto Consejo"] = {
91645,
},
["Plantar girasol"] = {
91646,
},
["Sobrecarga de tótem"] = {
91647,
},
["Plantar escupidora"] = {
91649,
257184,
},
["Soldado provincial aterrorizado"] = {
91650,
92999,
},
["Barra de progreso"] = {
91651,
92259,
92321,
92597,
92598,
152433,
180725,
185663,
188629,
},
["Forcecast High Council Master"] = {
91653,
},
["Summon Skyshredder Landing Bunny"] = {
91654,
},
["Forcecast Fade to Black Current Target"] = {
91656,
},
["Ride Skyshredder Landing Bunny"] = {
91666,
},
["Demostración de Lilith"] = {
91667,
},
["Fuerza inestable"] = {
91668,
},
["Skyshredder Landing Eject, Passenger 1"] = {
91669,
},
["Skyshredder Eject Aura, Passenger 1"] = {
91670,
},
["Lilith's Demonstration (Final Blow)"] = {
91671,
},
["Landing Impact Visual"] = {
91672,
},
["Flema pustulosa"] = {
91677,
},
["Flintlocke Cannon Prep Teleport"] = {
91679,
},
["Crear cortacésped"] = {
91680,
},
["Flintlocke Cannon Prep Stun"] = {
91681,
},
["Flintlocke Cannon Trigger"] = {
91682,
},
["Crear vehículo de Botánico"] = {
91683,
},
["Atrapado cabeza abajo"] = {
91684,
},
["Flintlocke Cannon Flying Effect"] = {
91685,
},
["Obtener poder del sol"] = {
91687,
94068,
},
["Crear poder del sol"] = {
91688,
},
["Personal Invisibility - Yeti Cave"] = {
91691,
},
["Coffer Shield Camo"] = {
91694,
},
["Presentar huevo"] = {
91696,
},
["Guiar a goblin congelado"] = {
91698,
},
["Plantar rocanuez"] = {
91704,
},
["Esfera solar"] = {
91707,
310849,
},
["Invocar a enviado"] = {
91708,
},
["Forcecast Summon Envoy"] = {
91709,
},
["Plantar parra asfixiadora"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["Carga de segador"] = {
91726,
},
["Golpe presurizado"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["Aleación de obsidiana"] = {
91731,
},
["¡Ardiendo!"] = {
91737,
124521,
171065,
405677,
},
["Suicidio explosivo"] = {
91738,
234741,
243257,
258148,
1217195,
},
["Crear zombi"] = {
91739,
},
["Create Goal Stalker"] = {
91740,
},
["Fuente de conocimiento"] = {
91743,
},
["Sombra de alma"] = {
91744,
},
["Coffer of Promise Completion Event"] = {
91746,
91882,
},
["Elevar campanilla"] = {
91749,
},
["Truco de zumo solar"] = {
91750,
},
["Vista del primer chamán"] = {
91751,
},
["Última reliquia"] = {
91753,
},
["Recibir la Bendición del dios antiguo"] = {
91754,
},
["Susurro"] = {
91756,
170992,
170993,
180980,
180981,
252092,
},
["Muñeca favorita de Tyrande"] = {
91757,
},
["Camuflaje de bengala de señalización"] = {
91758,
105945,
},
["Explosión de trituradora"] = {
91759,
},
["Aguantar la transformación"] = {
91760,
},
["Huesos de transformación"] = {
91761,
},
["Bejuquillo de los cien magos"] = {
91762,
},
["Aceptar hechizos"] = {
91763,
313494,
},
["See Invis 11"] = {
91764,
},
["See Invis 12"] = {
91765,
},
["Tubo de pergamino de plata"] = {
91766,
},
["See Invis 13"] = {
91767,
},
["Media luna umbría"] = {
91769,
},
["Signal Flare 01"] = {
91770,
},
["Forma de fuego fatuo"] = {
91771,
144297,
241849,
241980,
242111,
242112,
267275,
267448,
},
["Amuleto de fuego fatuo"] = {
91773,
},
["Signal Flare 01 Kill Credit"] = {
91774,
},
["Castillo de arena"] = {
91775,
},
["Tirisfal Guardian Aura"] = {
91777,
},
["Garras de barrido"] = {
91778,
116974,
309760,
1278150,
},
["Estatua de gato con ojos de esmeralda"] = {
91779,
},
["Collar de escarabajo de esteatita"] = {
91780,
},
["Signal Flare 02"] = {
91781,
},
["Mosaico de oasis diminuto"] = {
91782,
},
["Signal Flare 03"] = {
91783,
},
["Signal Flare 02 Kill Credit"] = {
91784,
},
["Empuñadura de cimitarra grabada"] = {
91785,
},
["Asfixiar objetivo"] = {
91786,
},
["Colocar explosivos de Cierrasílex"] = {
91787,
},
["Vaso canope"] = {
91790,
},
["Boceto de un palacio del desierto"] = {
91792,
},
["Pipa de Franclorn Forjador"] = {
91793,
},
["Signal Flare 03 Kill Credit"] = {
91794,
},
["Skyshredder Cosmetic Explosion"] = {
91795,
},
["Golpe monstruoso"] = {
91797,
},
["Ataque desgarbado"] = {
91802,
91807,
264951,
264952,
264956,
319266,
},
["Abandonar hechizo"] = {
91808,
279105,
},
["Destripador"] = {
91810,
},
["Impetuoso"] = {
91813,
100803,
},
["Escudo de arrabio"] = {
91815,
91819,
1217811,
1217813,
},
["Corazón colérico"] = {
91816,
92345,
},
["Three if by Air Completion Event"] = {
91818,
},
["Carrera contra la muerte"] = {
91821,
92342,
},
["Teletransporte de sombra"] = {
91823,
91854,
},
["Defense of Nahom Credit"] = {
91824,
},
["Forcecast Defense of Nahom Credit"] = {
91825,
},
["Completion Check"] = {
91826,
104507,
},
["Corte de Kilram"] = {
91827,
},
["Emoción de la victoria"] = {
91828,
296757,
1240173,
},
["Fixate Targeting"] = {
91831,
97487,
165008,
},
["Furia salvaje"] = {
91832,
449645,
449646,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Crear necrófago"] = {
91834,
},
["Furia forjada"] = {
91836,
384662,
384663,
},
["Baluarte pútrido"] = {
91837,
},
["Invocar escoria fundida"] = {
91839,
91841,
91842,
91843,
1217804,
1217805,
1217806,
},
["Grundy se vuelve loco"] = {
91844,
},
["Life Savings: Quest Complete"] = {
91847,
},
["Transformación de ignoto"] = {
91848,
},
["Atracción mortal"] = {
91849,
155100,
158732,
270829,
},
["Crear hielo de glaciar"] = {
91850,
},
["Sujetando un ramo"] = {
91852,
},
["Llevando una corona"] = {
91855,
},
["Guadaña de perturbación"] = {
91856,
},
["Generador de poder sobrecargado"] = {
91857,
91858,
},
["Invocar al alguacil Rutagrana"] = {
91873,
},
["Wedding Fight Phase Aura"] = {
91875,
},
["Invocar a Valdred Moray"] = {
91876,
},
["Invocar capitán de forestales"] = {
91877,
},
["Invocar forestales"] = {
91878,
},
["Retorno Arcano"] = {
91879,
},
["Rompiendo la pana con un laúd"] = {
91920,
},
["Amenaza de emboscada Neferset"] = {
91934,
},
["Apoyado"] = {
91935,
},
["Lanzallamas de Frak"] = {
91940,
91943,
},
["Chorro de lanzallamas 2.0"] = {
91941,
},
["Seleccionar cadáver escarlata"] = {
91942,
},
["Smoke From Fire Slow, Large"] = {
91946,
},
["Wedding Celebration Phase Aura"] = {
91949,
},
["Kill Credit and Phase Update"] = {
91955,
},
["Summon Fall of Neferset Camera"] = {
91956,
},
["Colocar bengala de señalización"] = {
91957,
},
["Signal Flare 01 - Current Target"] = {
91958,
},
["Krazzworks Zeppelin Blackout"] = {
91959,
},
["Signal Flare 02 - Current Target"] = {
91960,
},
["Invocar a inmortal en caída"] = {
91961,
},
["Teletransporte al Zepelín de Ataque de La Krazzería"] = {
91962,
},
["Signal Flare 03 - Current Target"] = {
91963,
},
["Forcecast Summon Falling Immortal"] = {
91964,
},
["Ping Fall of Neferset City Camera"] = {
91967,
},
["Forcecast Ping Fall of Neferset City Camera"] = {
91968,
},
["Que la muerte nos separe"] = {
91969,
},
["Invocar legionarios Ramkahen"] = {
91972,
},
["Forcecast Summon Ramkahen Legionnaires"] = {
91973,
},
["Invocar a alto comandante Kamses"] = {
91974,
},
["Forcecast Summon Kamses"] = {
91975,
},
["Colocar explosivos de Tictac"] = {
91976,
},
["Golpe de boda"] = {
91977,
},
["Alterio de boda"] = {
91979,
},
["Explosión con tic tac"] = {
91980,
},
["Ticker Bomb Invis Removal"] = {
91981,
},
["Teletransporte a Bancalto"] = {
91984,
},
["Create Spitter Target"] = {
91988,
},
["Instinto juju"] = {
91991,
},
["Alivio juju"] = {
91992,
},
["Escudo del Convocador"] = {
92001,
},
["Excéntrico"] = {
92002,
},
["Vapor espiral"] = {
92007,
},
["Vapor condensador"] = {
92008,
},
["Vapor congelante"] = {
92011,
},
["Condensación"] = {
92013,
92017,
92021,
137596,
171060,
1300642,
},
["Condensar"] = {
92014,
92016,
92018,
92020,
92029,
92031,
},
["Eliminar aura de condensación"] = {
92015,
92019,
92030,
},
["Sombras atrapantes"] = {
92023,
},
["Polvo desvanecedor"] = {
92026,
},
["Cancelar aura de trampa"] = {
92028,
},
["Muerte instantánea de otro"] = {
92032,
126810,
147153,
223636,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["Animus de vapor"] = {
92038,
},
["Fixate OnHit Passive"] = {
92039,
92040,
92041,
},
["Poder de enfoque"] = {
92045,
},
["Quest Invisibility Detection 11"] = {
92046,
102613,
105098,
105674,
},
["Conductor de las Sombras"] = {
92051,
92053,
},
["Heraldo de fatalidad"] = {
92052,
92087,
144201,
},
["¡Engranaje detectado!"] = {
92055,
},
["Summon Cenarius Event Camera"] = {
92064,
},
["Última llave"] = {
92069,
92091,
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
150233,
},
["Liviano"] = {
92071,
116710,
},
["Núcleo de gravedad"] = {
92075,
92076,
},
["Firing Squad Completion Event"] = {
92082,
},
["Gas de Peste"] = {
92084,
},
["Gracia"] = {
92085,
92089,
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Gracia del Heraldo"] = {
92088,
},
["Lifebinder Foci - Off"] = {
92092,
},
["Ojo de venganza"] = {
92094,
92096,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Pensamiento veloz"] = {
92098,
92099,
},
["Brebaje nocivo"] = {
92100,
},
["Río de muerte"] = {
92104,
},
["Matanza descuidada"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["Conductor de Nefarious ligado"] = {
92110,
},
["Elixir de pesadilla"] = {
92113,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["Vanessa's Blackout Aura"] = {
92120,
},
["Enigma"] = {
92123,
219247,
219335,
1224854,
},
["Plan nefario"] = {
92124,
92349,
},
["Retorcido"] = {
92126,
92351,
300310,
},
["Invocar a Ysera"] = {
92130,
99881,
189243,
189792,
189795,
189994,
},
["Preparación de El Círculo de la Vida"] = {
92132,
},
["Invocar a Jarod"] = {
92133,
184520,
187210,
},
["Invocar Presencia de Cenarius"] = {
92136,
},
["Invocar a Goldrinn"] = {
92138,
},
["Bastón de Ammunae"] = {
92139,
},
["Invocar a Aviana"] = {
92140,
},
["Invocar dragones Crepusculares"] = {
92142,
},
["Quality Construction: Oil Leak"] = {
92143,
},
["Tajo ígneo"] = {
92144,
183268,
1249338,
},
["Colgante de la tormenta del escarabajo"] = {
92145,
},
["Tormenta de escarabajos"] = {
92146,
94037,
94038,
},
["Alexstrasza Humanoid Transform"] = {
92147,
},
["Cetro de Azj'Aqir"] = {
92148,
},
["Mole Machine Anim"] = {
92149,
},
["Cenarius Event Master"] = {
92151,
},
["Forcecast Cenarius Event Master"] = {
92152,
},
["Tanque de batalla qiraji ultramarino"] = {
92155,
},
["Cancel Phase - Zone-Specific 02"] = {
92156,
},
["Plantar calabaza bomba"] = {
92157,
},
["Restaurar todo el maná"] = {
92158,
},
["Viaje en máquina topo de Pip"] = {
92160,
92161,
92247,
},
["Mentalmente preparado"] = {
92162,
},
["Cimitarra del siroco"] = {
92163,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Caparazón endurecido"] = {
92166,
128406,
129787,
144203,
210282,
240315,
256069,
265169,
275082,
275186,
296650,
296861,
297240,
297299,
300672,
330500,
366202,
389258,
389271,
423323,
445528,
448050,
450447,
1214238,
1232738,
1279185,
1279224,
1280163,
},
["Guardar PS actuales"] = {
92167,
},
["Anillo del emperador niño"] = {
92168,
},
["Llamas de pesadilla"] = {
92169,
92171,
},
["Establecer PS guardados"] = {
92170,
},
["Gran fortaleza"] = {
92172,
},
["Adaptación carcinizada"] = {
92174,
92175,
},
["Calen Humanoid Transform"] = {
92178,
},
["Blindaje de plomo"] = {
92179,
92184,
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Apply Quest Invis Zone 25"] = {
92181,
},
["Detect: Quest Invis Zone 25"] = {
92183,
},
["Entereza increíble"] = {
92186,
92187,
1256126,
},
["Maestro del acero"] = {
92199,
92200,
133969,
202628,
202631,
202633,
},
["Force Ride to Blackrock"] = {
92204,
},
["Duelista"] = {
92205,
92207,
92208,
141153,
141751,
},
["Item - Proc Dodge"] = {
92209,
},
["Objetivo de candelizo"] = {
92210,
},
["Memoria de invencibilidad"] = {
92213,
92357,
},
["Imagen de inmortalidad"] = {
92222,
},
["Crear aberración"] = {
92228,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["Corcel espectral"] = {
92231,
},
["Falla tectónica"] = {
92233,
1228314,
1228316,
1228318,
1228319,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Giro del gusano"] = {
92235,
92355,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Summon Tarindrella Aura"] = {
92237,
},
["Invocar a Tarindrella"] = {
92238,
99021,
},
["Tarindrella Guardian Aura"] = {
92239,
},
["Cinta explosiva"] = {
92245,
},
["Llamada de la vida"] = {
92249,
},
["Tormenta de cristales"] = {
92251,
92265,
92300,
92301,
92305,
92306,
197798,
},
["Fuerza 90"] = {
92252,
},
["Fuerza 70"] = {
92253,
},
["Temple aumentado 400"] = {
92254,
},
["Intelecto 90"] = {
92255,
92260,
},
["Intelecto 70"] = {
92256,
92261,
},
["Agilidad 90"] = {
92257,
},
["Agilidad 70"] = {
92258,
},
["Escafandra multiusos de Pip"] = {
92263,
},
["Item - Collecting Mana"] = {
92272,
},
["Aviso de escupidora"] = {
92276,
},
["Golpes de Seril"] = {
92280,
},
["Invocar acechaestatuas"] = {
92281,
},
["Quest Bang"] = {
92282,
96766,
134265,
},
["Flag Night Elf Class Skill Tracker Quest"] = {
92298,
},
["Muro de Fuego de Alamuerte"] = {
92304,
},
["Provocar a grupo"] = {
92308,
356469,
},
["Aparece Alamuerte"] = {
92313,
},
["Adoración ligada"] = {
92314,
},
["Poni flotador de emergencia"] = {
92317,
92335,
465122,
465123,
},
["Player Summon Camel Aura"] = {
92323,
},
["Invocar camello"] = {
92324,
},
["Invocar lacayo caído"] = {
92336,
},
["Invocar bruto caído"] = {
92337,
},
["Invocar al capitán"] = {
92338,
},
["Obtener semillas de asfixiadora"] = {
92339,
},
["Crear parras asfixiadoras aleatorias"] = {
92340,
},
["Invocar a Cenarius"] = {
92347,
},
["Forcecast Summon Cenarius"] = {
92352,
},
["Forcecast Summon Cyclone"] = {
92354,
},
["Transformar carne"] = {
92365,
},
["Protegiendo a Alexstrasza"] = {
92367,
},
["Invocar a Brann"] = {
92368,
268376,
268377,
285073,
432245,
433122,
440350,
440351,
},
["The Heart of the Matter Accept"] = {
92369,
},
["Orco que lleva cajón de la Horda"] = {
92372,
},
["Haz de vida"] = {
92374,
},
["Efecto de ciclón"] = {
92377,
},
["Montar sobre vehículo de magma"] = {
92378,
92379,
},
["+5k con los Celadores de Baradin"] = {
92385,
},
["-5k con los Celadores de Baradin"] = {
92386,
},
["Curando a Ivveron"] = {
92388,
},
["Paje de hermandad"] = {
92395,
92396,
},
["Heraldo de hermandad"] = {
92397,
92398,
},
["Explosión de vida"] = {
92402,
277667,
278564,
286276,
394139,
394144,
},
["Cosmetic - Loot Sparkles (3.00)"] = {
92406,
},
["Tarindrella's Nature Teleport"] = {
92420,
},
["Magma líquido"] = {
92424,
92425,
192231,
},
["Obtener semillas de frisia"] = {
92434,
},
["Crear saco de frisia aleatorio"] = {
92435,
},
["Magma Trap Throw To Location"] = {
92438,
},
["Plantar frisia"] = {
92440,
},
["Explosión de frisia"] = {
92441,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["Forcecast Magma Trap Throw"] = {
92489,
},
["Haz de muerte"] = {
92515,
134223,
134233,
136172,
136173,
282702,
},
["Sonar Pulse Trigger"] = {
92519,
},
["Transformación de Ysera"] = {
92540,
374106,
374110,
374113,
374114,
},
["Bomba de sónar"] = {
92553,
92557,
},
["Ralentizar pesadilla"] = {
92559,
},
["Aura de pesadilla"] = {
92563,
92565,
92566,
92567,
92568,
208474,
212515,
212521,
},
["Envenenado"] = {
92564,
157564,
167407,
195479,
200752,
215302,
244526,
246086,
252936,
254137,
255317,
264783,
336564,
403252,
408072,
410714,
429926,
433700,
439903,
440299,
440327,
440330,
446849,
446852,
455209,
465605,
1218002,
1243452,
1266711,
1310360,
},
["Cancel Iverron Mod Aura Vision"] = {
92570,
},
["Invocar mordisco de la Naturaleza"] = {
92573,
},
["Cannon Dead Fire State"] = {
92574,
},
["Quest - Break Icicle"] = {
92577,
},
["Portal a Andorhal"] = {
92580,
92581,
},
["Invocar a Tortolla"] = {
92582,
},
["Cancel Nightmare Aura"] = {
92583,
},
["Cancel Nightmare Aura (Glubtok)"] = {
92584,
},
["Cancel Nightmare Aura (Helix)"] = {
92585,
},
["Cancel Nightmare Aura (Mechanical)"] = {
92586,
},
["Cancel Nightmare Aura (Ripsnarl)"] = {
92587,
},
["invocar portal a Andorhal"] = {
92590,
92591,
},
["Forcecast Summon Tortolla"] = {
92592,
},
["Salpicadura gigantesca"] = {
92593,
},
["Volver a empezar"] = {
92595,
243865,
},
["Maná recuperado"] = {
92596,
},
["Agro de sónar"] = {
92599,
},
["Fin de la pesadilla"] = {
92603,
},
["Adrenalina"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["Crear abominación"] = {
92606,
},
["Destruir escudo"] = {
92607,
138903,
},
["Asfixiándose"] = {
92608,
135442,
},
["Cancel Elixir de pesadilla"] = {
92609,
},
["Caldera de batalla"] = {
92612,
92635,
92643,
92645,
92649,
},
["Invocar a agente"] = {
92616,
},
["Invocar zahorí de sangre"] = {
92617,
},
["invocar guardia de las Sombras"] = {
92618,
},
["Puñalada trapera"] = {
92619,
159796,
206867,
},
["Objetivo de Puñalada trapera"] = {
92620,
},
["Descarga de Fuego Crepuscular"] = {
92621,
},
["Hojas mortales"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["Last Chance Yacht Boarding Mortar"] = {
92633,
},
["Caldera de batalla grande"] = {
92652,
92654,
92688,
92712,
},
["Player Summon Gyrocopter Aura"] = {
92675,
93052,
},
["Execrable"] = {
92677,
},
["Frasco de batalla"] = {
92679,
},
["Expedicionario"] = {
92682,
},
["¡Apestado!"] = {
92685,
},
["Full Ride Credit"] = {
92686,
},
["Arrebato furioso"] = {
92700,
425025,
},
["Everything But the Kitchen Sink: Storm Hammer Toss"] = {
92705,
},
["Invocar portal de diablillo"] = {
92707,
},
["Invocar misil de diablillo"] = {
92708,
92709,
},
["Sky Mine Visual"] = {
92710,
},
["Sprint de Dispersión"] = {
92711,
},
["Imbuido de Sombras"] = {
92716,
92749,
},
["Tentáculo uno"] = {
92718,
},
["Tentáculo dos"] = {
92719,
},
["Bazofia vil"] = {
92720,
92724,
92732,
92737,
92741,
},
["Disparar cosas"] = {
92733,
92742,
92743,
92744,
92745,
},
["Cosas explosivas"] = {
92734,
},
["Oscuridad engullidora"] = {
92754,
92787,
},
["Crear Celador Aguaserena"] = {
92767,
},
["Colocar tictac de Ricket"] = {
92786,
},
["Explosión de formación de cristales"] = {
92789,
},
["Invocar cristal de alabastro"] = {
92791,
},
["Niebla de las Sombras"] = {
92792,
102054,
126433,
126443,
},
["Cañón de Krazz"] = {
92793,
},
["Trueque de alma"] = {
92795,
312084,
312087,
312088,
347655,
386951,
399680,
},
["Maestría de estudio"] = {
92806,
92807,
92808,
92809,
92810,
92811,
92812,
},
["Aura de sacudida"] = {
92813,
},
["Descarga de sacudida"] = {
92814,
},
["Crear batería"] = {
92816,
},
["Invocar cristal de celestina"] = {
92817,
},
["Invocar cristal de amatista"] = {
92818,
},
["Invocar cristal de granate"] = {
92819,
},
["Sonido de tic de bomba"] = {
92825,
},
["Beber botella negra"] = {
92828,
},
["Lanzar botella negra"] = {
92831,
92837,
},
["Quest Invis 23"] = {
92836,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Food Container"] = {
92845,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Fuelcell"] = {
92846,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Kaja'Cola Can"] = {
92847,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Pool Pony"] = {
92848,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Tire"] = {
92849,
},
["Cercenadora Crepuscular"] = {
92851,
92852,
},
["Espiando"] = {
92857,
306000,
442490,
1262722,
},
["Colocar obelisco"] = {
92862,
93023,
93024,
93030,
},
["Obelisco"] = {
92871,
1252098,
1252633,
},
["Romance salobre"] = {
92895,
},
["Crazy Goggles"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["Favor de la Protectora"] = {
92916,
},
["Babosa imbuida"] = {
92917,
},
["Golpe final"] = {
92918,
172046,
328927,
409931,
1259096,
},
["Invocar vanguardia Bermellón"] = {
92932,
},
["Corte sañoso"] = {
92933,
152043,
169783,
306694,
306695,
306697,
1232216,
},
["Puño fiero"] = {
92935,
},
["Pebble Escort Credit"] = {
92936,
},
["Insensibilidad"] = {
92937,
},
["Perforación de estoque"] = {
92945,
},
["Mutagén"] = {
92964,
93049,
176469,
176504,
178095,
178109,
},
["Ping Brann 02"] = {
92992,
},
["Activar salud"] = {
93006,
},
["Falla Crepuscular"] = {
93010,
93017,
},
["Estado de impacto de relámpago"] = {
93021,
},
["Colocar obeliscos"] = {
93025,
},
["Halls of Origination Completion Event"] = {
93026,
},
["Teletransportar jugadores"] = {
93027,
187031,
239316,
239317,
248859,
248860,
306216,
306219,
320320,
320321,
},
["Invocar avizor Crepuscular"] = {
93029,
93034,
93035,
},
["Descarga de hendidura Crepuscular"] = {
93044,
},
["Miasma de desesperación"] = {
93045,
},
["Aliento de Peste"] = {
93050,
},
["Realidad cambiante"] = {
93055,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["Aguas de Elune"] = {
93073,
},
["Poder de lo terráneo"] = {
93074,
},
["Susurro de los djinn"] = {
93075,
},
["Secretos Tol'vir"] = {
93076,
},
["Mapa de los arquitectos"] = {
93077,
},
["Venganza de los Martillo Salvaje"] = {
93078,
},
["Plan de contingencia Hierro Negro"] = {
93080,
},
["Launch Quest Aura"] = {
93081,
93216,
97328,
111623,
281530,
281531,
349791,
},
["Supernerf"] = {
93082,
},
["Sombrero de pirata de Burgy Corazón Negro"] = {
93083,
},
["Túnel a Ciudad Forjatiniebla"] = {
93084,
93087,
},
["Túnel al Domicilio"] = {
93085,
93088,
},
["Túnel a la entrada"] = {
93086,
93089,
},
["Atado a una silla"] = {
93090,
},
["Sombrero elegante de Burgy Corazón Negro"] = {
93095,
},
["Vida renovada"] = {
93097,
345497,
},
["Obtener fertilizante"] = {
93100,
},
["Fertilizer"] = {
93101,
},
["Crear fertilizante"] = {
93102,
},
["Mole juju"] = {
93150,
},
["Furia juju"] = {
93157,
},
["Congelación juju"] = {
93164,
},
["Documentos Crepusculares"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["Abrazo de la Luz"] = {
93215,
95216,
239646,
247237,
253111,
253216,
412791,
452693,
1304508,
1304524,
1304525,
1304526,
1304529,
},
["Fuerza del molino de viento"] = {
93224,
93225,
},
["Aliento moribundo"] = {
93229,
},
["Cabeza de cubo"] = {
93230,
},
["Impacto de patada"] = {
93235,
},
["Dormus Hold Camels Anim"] = {
93237,
},
["Fuga de tripas"] = {
93244,
},
["Cuerno del traidor"] = {
93248,
},
["Aplastar con camello"] = {
93249,
93252,
},
["Crear obelisco"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
},
["Cólera de Dormus"] = {
93269,
},
["Hunter Pet Exotic Marker (DND)"] = {
93273,
},
["Invocar a Taylor"] = {
93274,
125942,
130522,
150556,
},
["Ping Gilnean Crow"] = {
93275,
},
["Caparazón de Fuego"] = {
93276,
},
["Vendaval desgarrador"] = {
93277,
},
["Invocar a Nazgrim"] = {
93300,
102498,
102948,
102954,
105974,
106181,
106192,
106409,
119719,
125717,
130962,
131468,
131592,
221766,
444252,
454392,
},
["Completion Event - Horde"] = {
93302,
},
["Vaporizar"] = {
93306,
},
["Fargo Flintlocke Quest Invis A"] = {
93307,
},
["Fargo Flintlocke Quest Invis B"] = {
93308,
},
["Flintlocke in Harbor A (Prelude)"] = {
93309,
},
["Flintlocke in Harbor B (Seaplane)"] = {
93310,
},
["Anim Kit - Injured Orc"] = {
93314,
},
["Summon Spiked Tentacle Trigger"] = {
93315,
},
["Invocar tentáculo de púas"] = {
93316,
93317,
},
["Invocar hidroavión de Cierrasílex"] = {
93320,
},
["Summon Gyrocopter Exit Taxi"] = {
93323,
},
["Cosmetic - Stand Variation 1"] = {
93324,
},
["Draco de arenisca"] = {
93326,
},
["Sepultar"] = {
93327,
218142,
267702,
267707,
271555,
271556,
271569,
463196,
},
["Vial de las arenas"] = {
93328,
},
["Rugido de oso"] = {
93330,
},
["Remolino de Escarcha"] = {
93331,
93340,
},
["Eclipse"] = {
93333,
289862,
289865,
289868,
289871,
434645,
442395,
442495,
463606,
463607,
464258,
1237690,
1237691,
1239669,
1244606,
1244607,
1244861,
1245079,
1251008,
1251013,
1251015,
},
["Embozo helado"] = {
93335,
388716,
388717,
388858,
},
["Resguardo de combustión"] = {
93336,
},
["Campeón de Ramkahen"] = {
93337,
},
["Andar arrogante"] = {
93338,
},
["Campeón de El Anillo de la Tierra"] = {
93339,
},
["Campeón de los Guardianes de Hyjal"] = {
93341,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["Repuestos de reactores"] = {
93346,
},
["Campeón de Therazane"] = {
93347,
},
["Represalia ardiente"] = {
93352,
},
["Abrir efecto de teseracto"] = {
93361,
},
["Campeón del Clan Martillo Salvaje"] = {
93368,
},
["Arco de teseracto"] = {
93369,
},
["Blackout Timing Aura"] = {
93374,
},
["Controlar demonio"] = {
93375,
93376,
},
["Ruptura Crepuscular"] = {
93377,
93378,
93379,
},
["Tacto frío"] = {
93381,
},
["Teletransporte al nuevo inicio de las Tierras Altas Crepusculares"] = {
93390,
},
["Cerrar teseracto"] = {
93392,
},
["Crashed Seaplane FX"] = {
93393,
},
["Efecto de teseracto cerrado"] = {
93394,
},
["[DND] Love Heart - Generic"] = {
93397,
389296,
},
["Teleport Away"] = {
93416,
},
["Dechado de virtudes"] = {
93417,
93418,
},
["Update Zone Auras"] = {
93425,
118854,
245418,
269632,
344479,
},
["Umbranse Arc"] = {
93427,
},
["Umbranse State"] = {
93429,
},
["Visual de Eclipse (Solar)"] = {
93430,
},
["Visual de Eclipse (Lunar)"] = {
93431,
},
["Ataque de enterramiento"] = {
93433,
95711,
95714,
},
["Calcetines de bebé enano"] = {
93440,
},
["Collar con colgante de Elune"] = {
93441,
},
["Fragmento de madera petrificada"] = {
93442,
},
["Onicóforo extraño"] = {
93443,
},
["Cubertería Sangrapellejo refinada"] = {
93444,
},
["Volver a Haleh"] = {
93445,
},
["Levantar a no-muerto"] = {
93446,
1311857,
1311860,
1314348,
1314357,
},
["Invocar muerto resucitado"] = {
93447,
},
["Orden de clic derecho dada"] = {
93450,
},
["Offhand Book Visual"] = {
93451,
},
["Carcass Collection: Create Carcass"] = {
93455,
},
["Transformación de muerto levantado"] = {
93460,
},
["Mini XT de Landro"] = {
93461,
93624,
},
["Cosmetic - Shoot Bow"] = {
93465,
166682,
205562,
433191,
433542,
1241421,
1241423,
1241935,
1250395,
1254963,
1277984,
1303838,
},
["Ejecución pospuesta"] = {
93468,
93706,
96988,
97145,
254222,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["Cañón antipersona"] = {
93478,
},
["Tragar"] = {
93489,
175112,
385525,
385551,
385555,
388245,
388248,
454622,
},
["Algas"] = {
93490,
93491,
192483,
217128,
},
["Espabilar"] = {
93494,
93495,
301152,
339465,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["Carga de burbujas"] = {
93497,
93498,
},
["Llamas esclavas"] = {
93499,
93539,
},
["Escape marino"] = {
93502,
93504,
},
["Barril de Eoin"] = {
93503,
},
["Crear mezcla de Escarcha"] = {
93505,
},
["Tromba de pistola"] = {
93520,
93557,
93558,
93564,
93566,
96343,
96344,
96345,
219848,
219849,
219990,
},
["Cámara de cañón"] = {
93522,
},
["Invocar grifo de Moore poseído"] = {
93523,
},
["Triturador carmesí"] = {
93524,
},
["Lanzar cristal"] = {
93525,
93526,
179913,
193128,
203041,
219162,
335398,
408541,
408542,
408550,
},
["Terremoto carmesí"] = {
93528,
93529,
},
["Carga rubí"] = {
93531,
},
["Corte de esquisto"] = {
93540,
},
["Escudo de esquisto"] = {
93541,
},
["Ruptura de hielo"] = {
93548,
93549,
93552,
},
["Sacudida crepuscular"] = {
93551,
95362,
456751,
},
["Furia del Vuelo Crepuscular"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["Manto de piedra"] = {
93561,
94965,
},
["Crear toxina misteriosa"] = {
93562,
93563,
93695,
},
["Explosión de mecanismo"] = {
93569,
},
["Coagulante tóxico"] = {
93572,
93599,
93617,
},
["Catalizador tóxico"] = {
93573,
93594,
93607,
93689,
},
["Furia de las arenas"] = {
93574,
93575,
93576,
94941,
94946,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Arenas del tiempo"] = {
93578,
93579,
105215,
177570,
225124,
225720,
229333,
229457,
246822,
246874,
373770,
373771,
373921,
374224,
374228,
374334,
374844,
374845,
374847,
395153,
413525,
413566,
414914,
414915,
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Punting Season: Turtled Anim Kit"] = {
93588,
},
["Punting Season: Summon Punted Turtle"] = {
93591,
},
["Dillogedón"] = {
93592,
93595,
93596,
},
["Soltar tortuga"] = {
93593,
},
["Pistols Visual Passive"] = {
93597,
},
["Carga con púas"] = {
93598,
},
["Encogerse"] = {
93600,
},
["Summon Fire Instruction Bunny"] = {
93601,
},
["Summon Shadow Instruction Bunny"] = {
93602,
},
["Summon Arcane Instruction Bunny"] = {
93603,
},
["Puntapié a tortuga"] = {
93604,
},
["Ola de choque masiva"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Aliento negro"] = {
93611,
93612,
94633,
94635,
},
["Mirada hipnotizadora"] = {
93620,
94662,
94663,
94664,
94682,
96137,
},
["Draco jaspeado"] = {
93623,
},
["Balas malditas"] = {
93629,
},
["Hoguera macabra"] = {
93636,
},
["Aniquilador Kor'kron"] = {
93644,
},
["Montar sobre caravana de Sullah"] = {
93649,
},
["Himno nupcial"] = {
93653,
93715,
},
["Curar carne podrida"] = {
93654,
},
["¡Totalmente coagulado!"] = {
93660,
},
["Two Tents Completion Event"] = {
93684,
},
["Golpe maléfico"] = {
93685,
},
["Escudo del pérfido"] = {
93693,
93722,
196186,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["Crear mezcla venenosa"] = {
93697,
},
["Invocar necrófagos sanguinarios"] = {
93707,
93709,
93714,
93727,
},
["Dolor atroz"] = {
93720,
100865,
101221,
101257,
101258,
250096,
265148,
273045,
329181,
329183,
335372,
345010,
361689,
365126,
367670,
410276,
468483,
},
["Shredder Round, NPC"] = {
93724,
},
["Destroyer Round, NPC"] = {
93725,
},
["Teletransporte a Las Tierras Devastadas"] = {
93726,
93733,
},
["Pisotón tumultuoso"] = {
93738,
},
["Sr. Oruga"] = {
93739,
93748,
},
["Cecina de venado"] = {
93741,
},
["Pergamino de runas de poderío"] = {
93743,
},
["Salto del Sr. Oruga"] = {
93746,
},
["Felicitación de ñoño"] = {
93749,
},
["Estado de oveja explosiva"] = {
93751,
},
["Aplastar con roca"] = {
93752,
93754,
96834,
107596,
107597,
107629,
148780,
149411,
149420,
176228,
},
["Cercado de pigmeos de Sullah"] = {
93753,
},
["Garracielo"] = {
93756,
},
["Forma de Arcángel oscuro"] = {
93757,
93766,
},
["Colocar arnés a camello"] = {
93759,
},
["Puño de Cho'Gall"] = {
93764,
},
["Cebo de hiena"] = {
93770,
},
["Ajustar punto de vista"] = {
93773,
},
["Invocación de Escarcha"] = {
93780,
93781,
93782,
},
["Conjurar jarra imbuida"] = {
93785,
},
["Invocación de aire"] = {
93786,
93787,
93788,
},
["Invocación de la tierra"] = {
93789,
93790,
93792,
},
["Pilar"] = {
93791,
370470,
371053,
371154,
},
["Jarra imbuida"] = {
93793,
},
["Hidromiel bendito"] = {
93794,
},
["Campeón de Ventormenta"] = {
93795,
},
["Invocación de las Sombras"] = {
93796,
93797,
93798,
},
["Tocar tambores Faucedraco"] = {
93800,
},
["Sonar cuerno Martillo Salvaje"] = {
93801,
},
["Descenso desmontador"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["Campeón de Forjaz"] = {
93805,
},
["Campeón de Darnassus"] = {
93806,
},
["Generador de arco iris"] = {
93809,
95224,
203534,
219585,
},
["Calamidad"] = {
93810,
93812,
124845,
143491,
143493,
143544,
241611,
356624,
356649,
361682,
361683,
361684,
361688,
361693,
361852,
361854,
365070,
365071,
372290,
372299,
412822,
412823,
412824,
412825,
412826,
412827,
},
["Campeón de El Exodar"] = {
93811,
},
["Moscallama diminuta"] = {
93813,
},
["Burbuja"] = {
93815,
144197,
168922,
228168,
255565,
255566,
258478,
260660,
260662,
262642,
267642,
273275,
273290,
276122,
281962,
299628,
397391,
397392,
427096,
427772,
429435,
429437,
430246,
452748,
469817,
469819,
469821,
1217453,
1217493,
1225808,
1244250,
},
["Campeón de Gilneas"] = {
93816,
},
["Scooter el caracolillo"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Campeón de Gnomeregan"] = {
93821,
},
["Girasol cantarín"] = {
93823,
},
["Campeón de Orgrimmar"] = {
93825,
},
["Campeón Lanza Negra"] = {
93827,
},
["Campeón de Lunargenta"] = {
93828,
},
["Campeón Pantoque"] = {
93830,
},
["Bendición de Cho'gall"] = {
93835,
},
["Linterna encantada"] = {
93836,
93841,
},
["Lámpara mágica"] = {
93837,
93843,
},
["Geoda de elementium"] = {
93838,
},
["Aplastar champiñones"] = {
93839,
93851,
},
["Pisotear champiñones"] = {
93840,
},
["Reírse de los champiñones"] = {
93842,
},
["Potenciación profana"] = {
93844,
},
["Burlarse de los champiñones"] = {
93845,
},
["Llorar a los champiñones"] = {
93846,
},
["Huir de champiñones"] = {
93847,
},
["Atacar champiñones"] = {
93848,
},
["Saltar a los champiñones"] = {
93849,
},
["Explotar champiñones"] = {
93850,
},
["Palabra de vergüenza"] = {
93852,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Invocar espíritu de huargen"] = {
93857,
1217421,
},
["Invocar espíritu de Odo el Vigía Ciego"] = {
93858,
93859,
93860,
93864,
1217423,
1217426,
1217442,
1217444,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
105815,
108387,
120004,
129394,
},
["DGK String Placeholder"] = {
93865,
93866,
93867,
93868,
93869,
93870,
93871,
93872,
93873,
93874,
93875,
93876,
93877,
93878,
93879,
93880,
93881,
93882,
93883,
93884,
93885,
93886,
93887,
93888,
93889,
93890,
93891,
93892,
93893,
93894,
},
["Invocar espíritu del maestro de lobos Nandos"] = {
93895,
93896,
93897,
93899,
},
["AODR: Teleport to Morgan's Vigil"] = {
93898,
},
["AODR: Teleport to Flame Crest"] = {
93900,
},
["AODR: Teleport Back Master"] = {
93901,
},
["AODR: Force Teleport Back"] = {
93902,
},
["Dummy Self"] = {
93903,
93904,
93905,
93906,
93907,
93908,
93909,
93910,
93911,
93912,
93913,
93915,
93916,
93917,
93918,
93919,
163887,
182735,
187439,
187686,
294870,
},
["Ataque espectral"] = {
93914,
},
["Invocar espíritu de Zarpador el Carnicero"] = {
93921,
93922,
93923,
93924,
},
["Invocar espíritu de Rethilgore"] = {
93925,
93926,
93927,
93929,
1217422,
1217425,
1217440,
1217443,
},
["Devastación espectral"] = {
93928,
93930,
},
["Jarabe de guerra"] = {
93935,
},
["Ignition Completion Aura"] = {
93939,
},
["Teletransportar jugador a Harrison"] = {
93943,
},
["Reverse Cast Ride S2 (DEMON CREATOR)"] = {
93945,
101335,
},
["Estado de púas"] = {
93946,
},
["Sombras cegadoras"] = {
93952,
},
["Velo maldito"] = {
93956,
},
["Enraizarse"] = {
93960,
106649,
106741,
106822,
110521,
112080,
149633,
194215,
265650,
281509,
314828,
337501,
342974,
355868,
364535,
383027,
414666,
433955,
447431,
468674,
1222990,
1291369,
},
["Bramido de zombi"] = {
93961,
},
["Bramido de necrófago"] = {
93962,
},
["Bramido de abominación"] = {
93963,
},
["Bramido de jefe"] = {
93965,
},
["Superbramido de zombi"] = {
93966,
},
["Luz solar"] = {
93968,
},
["Lawnmower Startup Sound (DND)"] = {
93969,
},
["Sunflower (DND)"] = {
93971,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Invocar a Schnottz"] = {
93979,
94395,
},
["Summon Menacing Emissary 00"] = {
93980,
},
["Summon Menacing Emissary 01"] = {
93981,
94333,
},
["Firing Squad Initialize"] = {
93984,
},
["Testarazo"] = {
93985,
106839,
142657,
221514,
259478,
292596,
292598,
292599,
314330,
},
["Update Phase DEMON CREATOR"] = {
93997,
},
["Ping All Actors"] = {
93999,
97412,
97666,
97931,
98155,
102785,
},
["Humo de dragón"] = {
94004,
},
["Transformar dragón"] = {
94005,
307024,
405237,
},
["Dragon Transform Aura"] = {
94008,
94094,
},
["Descanso"] = {
94019,
103959,
126364,
129985,
260861,
421448,
},
["Summon Harrison Swing Vehicle"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
},
["Highlight (DND)"] = {
94025,
},
["Estado de colmena"] = {
94029,
},
["Rocknut Highlight (DND)"] = {
94030,
},
["Summon Schnottz Knockback Vehicle"] = {
94031,
},
["Sunflower Highlight (DND)"] = {
94032,
},
["Quest Kill Credit (DND)"] = {
94033,
94035,
94036,
94040,
125192,
125253,
127427,
127428,
127429,
127430,
127431,
127432,
127453,
127472,
140169,
176806,
176814,
176815,
176816,
176817,
176818,
176819,
176820,
},
["Lanzar pistola de Schnottz"] = {
94039,
},
["Lady Lala's Vestaments"] = {
94048,
},
["Iniciar alerta de seguridad"] = {
94054,
},
["Player Summon Scene"] = {
94057,
94135,
94196,
94240,
94280,
94543,
94595,
98097,
102838,
},
["Summon Camera Target Bunny"] = {
94059,
94143,
94192,
},
["Invocar a sobrestante"] = {
94060,
},
["Mod Aura Vision, Quest Zone-Specific 02"] = {
94062,
},
["Security Alert Phase Aura"] = {
94063,
},
["¡Abejas!"] = {
94064,
189909,
426710,
428753,
441135,
441137,
441185,
442054,
1255243,
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
},
["Alamurky"] = {
94070,
},
["Summon Elite 01"] = {
94071,
},
["Player Summon Scene 02"] = {
94072,
102849,
},
["Ping Myzerian"] = {
94076,
},
["Invocar a Myzerian"] = {
94080,
94153,
},
["Stay Chill Achievement Credit"] = {
94119,
},
["Sharpbeak Taxi - Jintha'Alor to Camp"] = {
94120,
},
["Golpeándote (15 segundos)"] = {
94131,
94132,
243593,
},
["Iniciar explosión de obelisco"] = {
94133,
},
["Shoot [TXT - Do not localize]"] = {
94142,
},
["Error de logro"] = {
94148,
},
["Summon Twilight Fiend Summon"] = {
94149,
},
["Summon Twilight Fiend Periodic Trigger"] = {
94150,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Campeón del Clan Faucedraco"] = {
94158,
},
["Frasco de agua corriente"] = {
94160,
94162,
},
["Cancel Doomsday Messenger"] = {
94161,
},
["Create Elemental Fire for the Soul"] = {
94163,
},
["Create What Does the End..."] = {
94164,
},
["Create Finding Security and Comfort..."] = {
94166,
},
["Force Cast Create Elemental Fire for the Soul"] = {
94167,
},
["Force Cast Create What Does the End..."] = {
94168,
},
["Force Cast Create Finding Security and Comfort..."] = {
94169,
},
["Agarrar a Neptulon"] = {
94170,
94171,
},
["Explosion (Fire) (Enormous)"] = {
94174,
},
["Summon Explosion Bunny 07"] = {
94178,
},
["Summon Explosion Bunny 08"] = {
94179,
},
["Summon Explosion Bunny 09"] = {
94180,
},
["Summon Explosion Bunny 10"] = {
94181,
},
["Summon Explosion Bunny 11"] = {
94182,
},
["Quest Invisibility Detection 23 SPECIAL"] = {
94184,
},
["Cancel See Invis 23"] = {
94185,
},
["Teletransporte a Arthas"] = {
94187,
},
["Schnottz So Fast Initialize"] = {
94188,
},
["Krazzworks Ground Blackout"] = {
94191,
},
["Summon Zeppelin Camera Bunny"] = {
94193,
},
["Invocar zeppelín de represalia"] = {
94194,
},
["Reprisal Zeppelin Aura Timer"] = {
94195,
},
["Zeppelin Visual Aura"] = {
94197,
},
["Invocar espíritu lupino"] = {
94199,
},
["Player Summon Scene 01"] = {
94202,
},
["Determinación de Aerie"] = {
94203,
},
["Lunge Animation [INTERNAL ONLY]"] = {
94204,
},
["Attack Animation [INTERNAL ONLY][Loud]"] = {
94205,
},
["Twilight Skies: Engine Startup Sound"] = {
94206,
},
["Emote State: Fall"] = {
94208,
},
["Twilight Skies: Engine Loop Sound"] = {
94209,
},
["Twilight Skies: Engine Loop Sound - Zep 2"] = {
94212,
},
["Twilight Skies: Engine Loop Sound - Zep 3"] = {
94213,
},
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Mochila de lanzallamas de Agallas"] = {
94218,
},
["Twilight Skies: Main Squadron Veer Away Sound"] = {
94219,
},
["Twilight Skies: Left Squadron Loop Sound"] = {
94220,
},
["Twilight Skies: Right Squadron Loop Sound"] = {
94221,
},
["Generic Quest Invisibility 26"] = {
94222,
},
["Generic Quest Invisibility 25"] = {
94223,
},
["Generic Quest Invisibility 24"] = {
94224,
},
["Twilight Skies: Zep Ambient Loop Sound"] = {
94225,
},
["See Quest Invis 26"] = {
94226,
115449,
},
["See Quest Invis 27"] = {
94227,
115448,
123317,
},
["See Quest Invis 28"] = {
94228,
115447,
},
["See Calen at Circle of Life [INTERNAL ONLY]"] = {
94231,
},
["Summon Calen [INTERNAL ONLY]"] = {
94232,
94327,
95196,
},
["Summon Possessed Firebeard Gryphon, Boss Exit"] = {
94234,
},
["Forcecast Servias Windterror Exit"] = {
94235,
},
["Sentinel's Game: Bunny Beam"] = {
94236,
},
["Do It By Hand Initialize"] = {
94237,
},
["Charged Stormhammer Boss Emote"] = {
94241,
},
["Summon Camera Target"] = {
94242,
101900,
108992,
109917,
110989,
111188,
111257,
},
["Summon Funeral Event Camera [INTERNAL]"] = {
94244,
},
["Gilneas Funeral Custom Ride [INTERNAL]"] = {
94245,
},
["Summon Genn [INTERNAL]"] = {
94246,
},
["Forcecast Summon Genn [INTERNAL]"] = {
94247,
},
["See Invis 25"] = {
94248,
97039,
97041,
109242,
109249,
},
["Gilneas Funeral Camera Channel - LAB [INTERNAL]"] = {
94251,
},
["Summon Crowley [INTERNAL]"] = {
94252,
},
["Forcecast Summon Crowley [INTERNAL]"] = {
94253,
},
["Summon Lorna [INTERNAL]"] = {
94254,
},
["Forcecast Summon Lorna [INTERNAL]"] = {
94255,
},
["Summon Clone [INTERNAL]"] = {
94256,
},
["Forcecast Summon Clone [INTERNAL]"] = {
94257,
},
["Pequeña amenaza contra los emboscadores"] = {
94258,
},
["Funeral Exit Spell [INTERNAL]"] = {
94260,
},
["Summon Sun's Radiance [INTERNAL]"] = {
94261,
},
["Summon Cinematic Fight [INTERNAL ONLY]"] = {
94263,
},
["Altar of Shadow State"] = {
94265,
},
["Vile Fin Guardian Aura"] = {
94266,
},
["Temple of Uldum Initialize"] = {
94267,
},
["Twilight Skies: Engine Out-of-Control Start Sound"] = {
94268,
},
["Altar of Air State"] = {
94269,
},
["Altar of Flame State"] = {
94271,
},
["Altar of Frost State"] = {
94272,
},
["Twilight Skies: Explosion Sound"] = {
94274,
},
["Altar of Earth State"] = {
94275,
},
["Twilight Skies: Engine Out-of-Control Loop Sound"] = {
94277,
},
["Twilight Skies: Klaxon Loop Sound"] = {
94278,
},
["Teleport Camera 02"] = {
94287,
},
["Protector del inocente"] = {
94289,
},
["Twilight Skies: Dragon Attack Sound"] = {
94290,
},
["Teleport Actor"] = {
94291,
},
["Twilight Skies: Deathwing Aggro Sound"] = {
94292,
},
["Forma alterada"] = {
94293,
97709,
},
["Summon Camera Target Bunny [INTERNAL ONLY]"] = {
94295,
},
["Frost Port"] = {
94296,
},
["Air Port"] = {
94298,
},
["Fire Port"] = {
94299,
},
["Earth Port"] = {
94300,
},
["Teleport to Cutscene [INTERNAL ONLY]"] = {
94301,
},
["See Coffer and Schnottz"] = {
94304,
},
["Absorb Essence <DND>"] = {
94306,
95792,
},
["Twilight Skies: Dragon Attacks Zeppelin Sound"] = {
94308,
},
["Twilight Skies: Dragon Attacks Zeppelin Breath Sound"] = {
94309,
},
["Golden Orb Visual"] = {
94316,
},
["Crear talismán de Filozante"] = {
94325,
},
["Create tridente de Filozante"] = {
94326,
},
["Coffer Sparkle, Large"] = {
94329,
},
["Destello del arca"] = {
94330,
},
["Invocar globo de Schnottz"] = {
94332,
},
["Summon Menacing Emissary 02"] = {
94334,
},
["Deathwing Aflame [INTERNAL ONLY]"] = {
94341,
},
["Summon Alexstrasza [INTERNAL ONLY]"] = {
94344,
95195,
},
["Forcecast Phase Shift 2: Intro Cave, Self"] = {
94346,
},
["Cancel Spirit Vision, Self"] = {
94347,
},
["Mirror Image Aura [INTERNAL ONLY]"] = {
94348,
},
["Summon Drake Double [INTERNAL ONLY]"] = {
94350,
},
["Summon Player Stunt Double [INTERNAL ONLY]"] = {
94351,
95198,
},
["Summon Brann Bunny"] = {
94352,
},
["Ride Vehicle - Wellson Boat Quest"] = {
94354,
},
["Creature Sparkles (Bigger)"] = {
94357,
},
["Trogg Kill Credit"] = {
94359,
},
["Twilight Minion Kill Credit"] = {
94360,
},
["Forcecast Trogg Kill Credit"] = {
94361,
},
["Summon Alexstrasza Voice Bubble [INTERNAL ONLY]"] = {
94362,
},
["Summon Cofffer Bunny"] = {
94363,
},
["Forcecast Twilight Minion Kill Credit"] = {
94364,
},
["<INTERNAL>Unlimited Potential: Cage"] = {
94365,
},
["<INTERNAL>Unlimited Potential: Boss Whisper to Tap List"] = {
94367,
},
["Banish State Large Yellow"] = {
94368,
},
["Coffer of Promise Beam"] = {
94392,
},
["Fade to Black - DGK [INTERNAL ONLY]"] = {
94394,
},
["<INTERNAL>Put it On: Reverse Cast Ride"] = {
94397,
},
["Creator Summon Schnottz"] = {
94398,
},
["Invocar draenei"] = {
94400,
},
["<INTERNAL>Skullcrusher the Mountain: Reverse Cast Ride"] = {
94422,
},
["Banish State Small Yellow"] = {
94424,
94602,
},
["<INTERNAL>Skullcrusher the Mountain: Fade to Black"] = {
94425,
},
["Coffer Beam Death"] = {
94426,
},
["Encadenar camello"] = {
94428,
},
["Wild Camel Master Script"] = {
94429,
},
["Camello salvaje capturado"] = {
94431,
94432,
94435,
94436,
94437,
94438,
},
["Schnottz to Skeleton Transform"] = {
94433,
},
["Transformación de Brann"] = {
94434,
},
["Update Phase Shift (Current Target) and Zone Aura (Demon Creator)"] = {
94440,
},
["Twilight Speech Linked Aura [INTERNAL]"] = {
94441,
},
["Portal de nave de guerra"] = {
94442,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Invocar a Señor de la guerra Krogg"] = {
94446,
},
["Deathwing Massive Crash [INTERNAL ONLY]"] = {
94448,
},
["Crear tablillas de la tierra"] = {
94449,
},
["Force Cast Create Tablets of Earth"] = {
94450,
},
["Crear tablillas de fuego"] = {
94451,
},
["Force Cast Create Tablets of Fire"] = {
94452,
},
["Invocar a Mathias Shaw"] = {
94461,
},
["Campeón de Entrañas"] = {
94462,
},
["Campeón de Cima del Trueno"] = {
94463,
},
["Force Cast Inspect Waiting Citizen"] = {
94464,
},
["Brew Barrel Aura Canceller"] = {
94465,
},
["Stun-Kneel (Skullcrusher)"] = {
94469,
},
["Reemplazar toga de recluta"] = {
94470,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Tentáculo muerto"] = {
94479,
},
["See Alexstrasza at Grim Batol [INTERNAL ONLY]"] = {
94480,
},
["Ulthok VO"] = {
94481,
94483,
94484,
},
["I am a Worgen Minecart [INTERNAL ONLY]"] = {
94489,
},
["Bendición de Cho\"Gall"] = {
94491,
},
["Ride Vehicle: Tentacle of Iso'rath"] = {
94496,
},
["Destruir toga de recluta"] = {
94497,
},
["Forcecast Iso'rath Tentacle Grab"] = {
94498,
},
["Camino de salida del tentáculo de Iso'rath"] = {
94499,
},
["Forcecast Iso'rath Tentacle Exit"] = {
94500,
},
["Invocar cuerno Martillo Salvaje"] = {
94502,
},
["Coffer Activation Visual"] = {
94503,
},
["Play Gilneas Finale C [INTERNAL]"] = {
94504,
},
["Play Gilneas Finale D [INTERNAL]"] = {
94505,
},
["Play Gilneas Finale E [INTERNAL]"] = {
94506,
},
["Play Hyjal Intro Flight A [INTERNAL]"] = {
94508,
},
["Play Hyjal Intro Flight B [INTERNAL]"] = {
94509,
},
["Play Hyjal Intro Flight C [INTERNAL]"] = {
94510,
},
["Play Hyjal Intro Flight D [INTERNAL]"] = {
94511,
},
["Green Fuelbot Transform"] = {
94513,
},
["Forcecast Iso'rath Fall Aura, Master"] = {
94515,
},
["Limpiar poza tóxica (2)"] = {
94516,
},
["Smoke - Dragon Corpse"] = {
94523,
},
["Tentacle Stomach Ground Effects"] = {
94524,
},
["Desaparición de perito goblin"] = {
94526,
},
["Beber poción de maná"] = {
94527,
},
["Cancel Detect: Quest Invis Zone 1"] = {
94529,
},
["Cancel Detect: Quest Invis Zone 2"] = {
94530,
},
["Cancel Detect: Quest Invis Zone 3"] = {
94531,
},
["Cancel Detect: Quest Invis Zone 4"] = {
94532,
},
["Salida voluntaria"] = {
94533,
94545,
94668,
97405,
97661,
97928,
98154,
102783,
},
["Update Phase Shift (Self) and Zone Aura (Demon Creator)"] = {
94535,
},
["Invocar chopper de Jock"] = {
94538,
},
["Summon Flare Bunny 01"] = {
94539,
},
["Summon Flare Bunny 02"] = {
94540,
},
["Summon Flare Bunny 03"] = {
94541,
},
["Three if by Air Initialize"] = {
94542,
},
["Bengala de señalización de Jock"] = {
94544,
},
["Quest Abandon Aura"] = {
94547,
},
["¡Fuego fallido de plasma!"] = {
94549,
},
["Objetivo de Luz Sagrada"] = {
94556,
},
["CLICK ME"] = {
94557,
94558,
95514,
95527,
98702,
110468,
110469,
127931,
144833,
147479,
147481,
147483,
},
["Condensador electrostático"] = {
94559,
95703,
},
["Invocar tambor Faucedraco"] = {
94560,
},
["Objetivo de sanación"] = {
94561,
},
["Aura de prueba"] = {
94562,
165023,
165024,
165029,
165030,
181028,
181041,
206717,
229674,
231051,
1294691,
},
["Teleport to Uldum [INTERNAl]"] = {
94564,
},
["Teleport to Hyjal [INTERNAl]"] = {
94565,
},
["Generic Quest Invisibility Detection 5"] = {
94566,
},
["Generic Quest Invisibility Detection 6"] = {
94567,
},
["Generic Quest Invisibility Detection 7"] = {
94568,
},
["Generic Quest Invisibility Detection 8"] = {
94569,
},
["Generic Quest Invisibility Detection 9"] = {
94570,
},
["Coffer of Promise Initialize"] = {
94571,
},
["Summon Laser Emitter LEFT"] = {
94578,
},
["Summon Laser Emitter RIGHT"] = {
94579,
},
["Summon Laser Target"] = {
94581,
},
["[DND] Rock"] = {
94590,
},
["[DND] Scissors"] = {
94591,
},
["[DND] Paper"] = {
94592,
},
["[DND] Win"] = {
94593,
},
["[DND] Evaluate"] = {
94594,
94615,
},
["[DND] Search"] = {
94596,
94597,
},
["[DND] Busy"] = {
94598,
},
["Set Tracking Quest"] = {
94599,
},
["Titan to Coffer Beam"] = {
94600,
},
["Estado de Impacto Sagrado"] = {
94603,
},
["Quest Abandon Aura - Coffer of Promise"] = {
94605,
},
["Death? 2"] = {
94606,
},
["[DND] Paired Up"] = {
94608,
},
["ReadyUnarmed"] = {
94610,
331507,
331508,
1224866,
1231907,
},
["Invocar draco de piedra joven"] = {
94614,
},
["Become Tapped by Target (1 dmg effect)"] = {
94619,
},
["Aeonaxx - Push Loot To Passenger"] = {
94621,
},
["Cancel Bat Mod Aura Vision"] = {
94624,
},
["Derribo de tumbapilares"] = {
94627,
},
["Brushfire Pre-Start Periodic"] = {
94630,
},
["Quest Aggro Check - Forcecast [Internal]"] = {
94646,
},
["Quest Aggro Check [Internal]"] = {
94649,
},
["Invocar cría de Aeonaxx"] = {
94652,
},
["Animación de caída de Aeonaxx"] = {
94653,
},
["Invocar Fuego"] = {
94655,
154731,
},
["Deathwing Attack Looming"] = {
94656,
},
["Brillo rojo silencioso"] = {
94657,
},
["Aeonaxx Whelp Damage Reduction Aura"] = {
94658,
},
["Timer Aura"] = {
94669,
94688,
97406,
97662,
98158,
98285,
114187,
170322,
},
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Camel Tow Completion"] = {
94685,
},
["Aguas de Clarividencia"] = {
94687,
},
["Danza de espadas"] = {
94690,
},
["Summon Sword Dancers"] = {
94691,
},
["ATÁCAME"] = {
94712,
94725,
},
["Maelstrom Movie"] = {
94713,
},
["Activate Movie Object"] = {
94714,
},
["Through the Dream Abandoned (INTERNAL)"] = {
94715,
},
["Rebanatripas de elementium"] = {
94718,
},
["Cinematic Timer"] = {
94720,
},
["Maelstrom Fade to Black"] = {
94721,
},
["Return Teleport Aura"] = {
94722,
},
["Teletransporte a Ventormenta"] = {
94723,
96006,
100028,
133568,
135384,
192757,
208514,
298252,
299565,
},
["Teletransporte a Orgrimmar"] = {
94724,
133565,
135383,
148032,
148034,
192758,
208517,
326311,
473998,
},
["Aplastamentes de elementium forjado"] = {
94732,
},
["Especial de Ozumat"] = {
94733,
},
["Abandon Script"] = {
94734,
95706,
},
["Despawn Companions"] = {
94735,
95704,
},
["Player Summon Sub - ALLIANCE"] = {
94736,
},
["Player Summon Sub - HORDE"] = {
94737,
},
["Fire Xplosion (DND)"] = {
94738,
},
["Frost Xplosion (DND)"] = {
94739,
},
["Hydro Lance Cosmetic (DND)"] = {
94740,
},
["Summon Bloodfang Stalker [INTERNAL]"] = {
94741,
},
["Forcecast Summon Bloodfang Stalker [INTERNAL]"] = {
94742,
},
["Sueño de destrucción"] = {
94743,
},
["Remiendo espiritual"] = {
94744,
317796,
327571,
346172,
},
["Sedamuerte"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["Éter electrificado"] = {
94748,
},
["Out of Bounds"] = {
94754,
118397,
118399,
128795,
128796,
152374,
152375,
156738,
156739,
166613,
166614,
225470,
228160,
232719,
274142,
274144,
281599,
281610,
327419,
327420,
335858,
372535,
},
["Sonido de sónar de submarino"] = {
94758,
95526,
},
["See Fanny in Thundermar [INTERNAL ONLY]"] = {
94765,
},
["See Fanny in Kirthaven"] = {
94767,
},
["Camel Figurine Spell Effect"] = {
94793,
},
["Fuga de combustible de cohete"] = {
94794,
},
["Transform: Camel Dust Pile"] = {
94799,
},
["Suicidio polvoriento"] = {
94824,
114827,
},
["Jarabe del Señor del Fuego"] = {
94825,
94826,
},
["Forcecast Update Zone Auras (Passenger 1) [INTERNAL]"] = {
94828,
},
["Impacto de misil"] = {
94829,
95658,
},
["Missile Impact 01"] = {
94830,
94887,
},
["Soldado perrito de la pradera"] = {
94831,
},
["Soldado conejo"] = {
94833,
},
["Escape from the Lost City Exit Spell [INTERNAL]"] = {
94834,
},
["Soldado ratón"] = {
94839,
},
["Wild Missile 01"] = {
94873,
},
["Speak to Fallen Spirit [INTERNAL]"] = {
94878,
94879,
},
["Missile Impact 02"] = {
94888,
},
["Wild Missile 02"] = {
94889,
},
["Missile Impact 03"] = {
94894,
},
["Wild Missile 03"] = {
94895,
},
["Missile Impact 04"] = {
94912,
},
["Wild Missile 04"] = {
94913,
},
["Missile Impact 05"] = {
94914,
},
["Wild Missile 05"] = {
94915,
},
["Missile Impact 06"] = {
94926,
},
["Wild Missile 06"] = {
94927,
},
["Exit Cutscene Early [Ally][Internal Only]"] = {
94940,
},
["Exit Cutscene Early [Horde][Internal Only]"] = {
94942,
},
["Despawn Spawn of Smolderos [INTERNAL]"] = {
94947,
},
["Escape from Cutscene [INTERNAL ONLY]"] = {
94952,
95484,
},
["[DND] Cosmetic Heroic Leap (Dest)"] = {
94954,
},
["Teletransporte al Bastión de Baradin"] = {
94963,
},
["Baradin Hold Closure Warning"] = {
94964,
},
["Forcecast See Dormus Aura"] = {
94966,
},
["Engineering Discovery (DND)"] = {
94979,
},
["Dwarf Carrying Sack of Herbs [INTERNAL ONLY]"] = {
94980,
},
["Azshara Event Credit [INTERNAL]"] = {
94981,
},
["Lightning Channeling with Impact"] = {
94982,
},
["[DND] Vashj'ir Ghost"] = {
94993,
},
["See Tortolla's Camp [INTERNAL ONLY]"] = {
94997,
},
["Agarrar objetivo"] = {
94999,
},
["AI Clear Targets"] = {
95000,
100246,
136517,
211625,
},
["Herbouflage (DND)"] = {
95003,
95004,
},
["Morbidus Kill Credit [DND]"] = {
95006,
},
["Cosmetic - Alpha State 50% (DND)"] = {
95008,
},
["Soul Mirror (DND)"] = {
95010,
95011,
},
["Smoke From Fire Slow, HUGE"] = {
95034,
},
["Disfraz de huevo"] = {
95035,
},
["Summon Hive'Ashi Tender"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["Vista más allá de la vista"] = {
95061,
110896,
110897,
201626,
238468,
311928,
319629,
},
["[DND] Dismounting Shot"] = {
95163,
},
["Dragon to Humanoid Transform [INTERNAL ONLY]"] = {
95164,
},
["Dismount Target Aura"] = {
95167,
},
["Cancel Grinding Consumption"] = {
95170,
},
["Alexstreasza to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95171,
},
["Alexstreasza to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95174,
},
["Nahom Battle Camera Death Tracker [INTERNAL]"] = {
95182,
},
["Cría de Rhea"] = {
95185,
},
["Disabled Throne of the Four Winds Teleport"] = {
95200,
},
["Disabled Bastion of Twilight Teleport"] = {
95201,
},
["Disabled Blackwing Descent Teleport"] = {
95202,
},
["Irradiated (NPC)"] = {
95205,
},
["Reductor de Borlallave"] = {
95227,
},
["Rotura de huevo"] = {
95228,
},
["Nahom Battlecamera Quest Failed [INTERNAL]"] = {
95231,
},
["Teletranporte de Ozumat"] = {
95234,
},
["Cancel Nahom Death Tracker [INTERNAL]"] = {
95236,
95749,
},
["[DND] Instance Check"] = {
95237,
},
["Reverse Cast Ride S5 (DEMON CREATOR)"] = {
95238,
},
["Reverse Cast Ride S6 (DEMON CREATOR)"] = {
95239,
},
["Ride Vehicle - Seat 6"] = {
95240,
},
["Calen to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95241,
},
["Calen to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95242,
},
["Neptulon Submerge Visual"] = {
95250,
},
["Hive'Ashi Clue Credit Spell"] = {
95266,
},
["Salto de arrecife de Guijarro"] = {
95267,
},
["Force Pebble Ledge Jump"] = {
95268,
},
["Force Force Pebble Ledge Jump"] = {
95269,
},
["[DND] Instance Check M"] = {
95270,
},
["Summon Deathwing [INTERNAL ONLY]"] = {
95273,
},
["Pet Hack 1"] = {
95278,
},
["Deathwing Explosion Effects [INTERNAL ONLY]"] = {
95279,
},
["Deathwing Explosion Aura [INTERNAL ONLY]"] = {
95281,
},
["Deathwing Transform to Dragon [INTERNAL ONLY]"] = {
95282,
},
["Deathwing Fire Effects [INTERNAL ONLY]"] = {
95292,
},
["Teleporter Base Visual"] = {
95293,
95299,
},
["Cenarion Hold Skybox <PH>"] = {
95294,
},
["Teleporter Active Visual"] = {
95296,
95298,
},
["See Deathwing's Fires [INTERNAL ONLY]"] = {
95297,
},
["Teletransporte a la Gran Sala"] = {
95300,
},
["Teletransporte a la Capilla"] = {
95303,
},
["Teletransporte a la muralla"] = {
95304,
},
["Teletransporte a laboratorio"] = {
95305,
},
["Ping Self [INTERNAL ONLY]"] = {
95306,
},
["Renombrar abisario"] = {
95307,
},
["Renombrar diablillo"] = {
95308,
},
["Renombrar súcubo"] = {
95309,
},
["Renombrar manáfago"] = {
95310,
},
["Renombrar guardia vil"] = {
95312,
},
["Tiempo de reutilización: criatura especial 1 (5 s)"] = {
95323,
143813,
},
["Cabeza explota"] = {
95328,
},
["Capa gruesa de óxido"] = {
95330,
},
["Twilight Buffet Forcecast"] = {
95357,
},
["Base de Therazane"] = {
95366,
},
["Cenarion Hold - Blackout"] = {
95378,
},
["Twilight Buffet Targeting"] = {
95385,
},
["Invocar cofre"] = {
95386,
101095,
106999,
178237,
178238,
178239,
},
["Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95391,
},
["Neptulon Emerge Visual"] = {
95392,
},
["Purga Arcana"] = {
95393,
},
["Purga Arcana: pulso de amenaza"] = {
95394,
105169,
},
["Reverse Cast Ride S7 (DEMON CREATOR)"] = {
95395,
},
["Ride Vehicle - Seat 7"] = {
95396,
},
["Summon Millhouse [INTERNAL]"] = {
95397,
},
["Forcecast Summon Millhouse [INTERNAL]"] = {
95398,
},
["Summon Azil [INTERNAL]"] = {
95403,
},
["Forcecast Summon Azil [INTERNAL]"] = {
95404,
},
["Forcecast Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95405,
},
["Ripsnarl Cannon Kill"] = {
95408,
},
["Deathwing Fireburst Effects [INTERNAL ONLY]"] = {
95470,
},
["Avalanche (DND)"] = {
95472,
},
["See Deathwing's Fires 2 [INTERNAL ONLY]"] = {
95473,
},
["Tailgunner Music 01"] = {
95475,
},
["Tailgunner Music 02"] = {
95476,
},
["Quest Invis 5"] = {
95478,
332513,
},
["[DND] Hold Guild Pennant, Alliance"] = {
95479,
295077,
},
["[DND] Hold Guild Pennant, Horde"] = {
95480,
},
["Humanoid to Dragon Transform [INTERNAL ONLY]"] = {
95481,
},
["Teleport from Cutscene [INTERNAL ONLY]"] = {
95482,
},
["See Lirastrasza at Circle of Life [INTERNAL ONLY]"] = {
95483,
},
["Ping Periscope"] = {
95485,
},
["Periscopio"] = {
95486,
},
["Summon Periscope Bunny"] = {
95487,
},
["Iniciar Periscopio"] = {
95488,
},
["Teleport (Horde Sub) - Demon Creator"] = {
95490,
},
["Activador de descarga eléctrica"] = {
95499,
},
["Aura de vapor"] = {
95503,
},
["+3 en minería"] = {
95521,
},
["Disparo"] = {
95522,
132982,
132983,
138440,
162665,
162777,
163921,
164095,
167120,
167363,
170557,
172193,
172718,
172719,
172736,
175221,
176790,
178317,
183397,
185419,
185857,
186517,
187710,
188164,
188881,
188883,
189114,
189661,
191754,
192568,
193633,
193694,
194284,
197033,
197191,
197864,
200772,
203487,
204226,
205567,
205689,
205760,
206097,
210661,
220017,
224681,
224953,
225313,
225635,
231562,
232219,
233835,
235841,
241006,
243386,
243402,
245328,
246497,
248609,
248794,
250390,
250901,
251238,
251943,
253332,
254337,
254348,
255701,
256087,
256088,
256464,
257857,
259261,
259339,
260129,
260447,
260692,
260857,
261865,
262125,
262208,
262499,
263281,
264510,
264573,
264985,
265009,
266159,
266273,
267348,
268440,
268924,
269994,
270213,
270363,
270505,
270536,
271769,
272246,
272415,
272528,
272621,
272670,
272928,
274179,
274180,
275072,
275310,
275318,
275984,
276313,
276441,
276721,
277123,
277297,
277772,
279262,
279264,
279460,
279614,
279701,
279719,
279857,
280389,
280691,
282110,
282674,
283260,
283509,
287129,
287609,
287611,
288285,
288403,
288822,
289725,
289727,
289728,
289978,
290003,
290011,
290037,
290161,
290875,
299460,
300638,
302037,
302571,
302848,
304537,
304539,
307744,
308190,
312360,
313621,
314858,
315415,
315840,
316960,
317768,
317769,
319997,
321964,
321965,
325205,
325535,
325644,
325802,
328365,
328542,
328559,
328687,
328723,
328724,
328980,
329061,
329706,
329838,
331256,
331504,
331697,
333629,
334899,
334996,
335016,
335017,
339154,
340057,
341199,
342349,
343508,
346375,
357084,
357112,
360080,
360082,
360083,
360643,
366406,
371885,
372369,
372800,
373392,
375619,
382620,
383679,
384493,
394625,
398631,
404695,
412087,
415215,
415829,
416144,
420077,
426655,
426884,
427629,
428762,
443232,
443234,
443640,
444449,
445949,
448520,
455413,
456891,
458415,
459960,
460393,
461851,
461914,
462049,
465801,
466103,
468808,
468810,
471661,
472648,
473579,
473595,
1213207,
1213396,
1214090,
1214746,
1215023,
1215482,
1215647,
1216419,
1228132,
1228180,
1232657,
1239351,
1246847,
1248260,
1248261,
1249775,
1258522,
1258523,
1258530,
1262795,
1264357,
1264740,
1266101,
1266102,
1266103,
1266677,
1267107,
1269064,
1270466,
1270473,
1271667,
1291266,
1291268,
1294881,
1294883,
},
["As: reproducir escena goblin"] = {
95523,
},
["Bounce Achievement Aura"] = {
95529,
},
["Bounce Achievement Apply Aura"] = {
95531,
},
["Transformación: marca de Agostar"] = {
95533,
},
["Achievement Check - Fungalophobia"] = {
95540,
},
["Achievement Check Clear - Fungalophobia"] = {
95541,
},
["Venganza de VanCleef"] = {
95542,
},
["Ripsnarl Achievement Aura"] = {
95647,
},
["Remove Ripsnarl Achievement Aura"] = {
95648,
},
["Cookie Achievement Aura"] = {
95650,
},
["Remove Cookie Achievement Aura"] = {
95651,
},
["Heartsong (DND)"] = {
95653,
},
["Hechizo de logro de Vanessa"] = {
95654,
},
["Columna de luz"] = {
95660,
},
["Beber todas las botellas"] = {
95662,
},
["Mezcla inestable"] = {
95663,
130154,
294847,
294856,
461756,
461760,
1246605,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Clear Invis Detection"] = {
95670,
},
["La marca oscura"] = {
95671,
},
["La gran ola"] = {
95672,
},
["Favor Aguasnegras"] = {
95675,
},
["See Invis"] = {
95676,
},
["Increased Fear Break Threshold"] = {
95677,
},
["La noche más profunda"] = {
95678,
127890,
},
["Bind to Stagecoach Crash Site [INTERNAL]"] = {
95679,
},
["Flame Breath [INTERNAL ONLY]"] = {
95681,
},
["Attack Animation DW [INTERNAL ONLY][Loud]"] = {
95691,
},
["Flame Breath DW [INTERNAL ONLY]"] = {
95692,
},
["Lunge Animation DW [INTERNAL ONLY]"] = {
95693,
},
["Wound Animation DW [INTERNAL ONLY][Loud]"] = {
95694,
},
["Wound Animation [INTERNAL ONLY][Loud]"] = {
95695,
},
["Play Movie [INTERNAL]"] = {
95696,
},
["Contenedor de gravedad gnómico"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["Objetivo de rayos X"] = {
95712,
},
["Gnomish X-Ray (DND)"] = {
95713,
},
["Twilight Portal Visual"] = {
95716,
},
["Summon Baited Black Drake Vehicle [INTERNAL ONLY]"] = {
95722,
},
["Emergency Fire Ward [INTERNAL ONLY]"] = {
95730,
},
["Reatracción"] = {
95732,
},
["Filotormenta de mano izquierda"] = {
95738,
225307,
},
["Instakill Valiona"] = {
95741,
},
["Instakill Theralion"] = {
95742,
},
["Clear Achievement Credit"] = {
95745,
98840,
},
["Energía de Eclipse"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Resurrección con piedra de alma"] = {
95750,
152364,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
105886,
120115,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
},
["Topacio de ascuas empecinado"] = {
95754,
},
["Topacio de ascuas luciente"] = {
95755,
},
["Topacio de ascuas rutilante"] = {
95756,
},
["Learn Enable Worgen Altered Form [INTERNAl]"] = {
95758,
},
["Learn Darkflight [INTERNAL]"] = {
95759,
},
["Podium Invisibility [INTERNAL]"] = {
95761,
},
["Agonía y tormento"] = {
95762,
},
["Teletransporte a la Sala del Mástil"] = {
95770,
},
["Teletransporte a La Fundición"] = {
95771,
},
["Teletransporte al barco"] = {
95772,
},
["Artillery Setup Aura"] = {
95785,
},
["Prole de lechúcico lunar"] = {
95786,
95909,
243333,
243348,
244869,
247428,
247429,
},
["Mini Ragnaros"] = {
95787,
},
["Twilight Xplosion (DND)"] = {
95789,
},
["Twilight Xplosion Birth (DND)"] = {
95790,
},
["Learning (DND)"] = {
95794,
},
["Blitzkrieg Initialize PREVENT SPELL 01"] = {
95795,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["[DND] LR"] = {
95802,
},
["[DND] LR 1"] = {
95803,
},
["[DND] LR 2"] = {
95804,
},
["[DND] Summon Basic Campfire"] = {
95811,
},
["Moonkin Hatchling Passive [DND]"] = {
95812,
},
["[DND] Despawn Basic Campfire"] = {
95813,
},
["Moonkin Hatchling Flower [DND]"] = {
95815,
},
["Winds Distance Checker, Reset Check"] = {
95816,
},
["Nazgrim's Re-Breather"] = {
95819,
},
["Ride Vehicle vashj'ir HORDE"] = {
95820,
},
["Cho'gall corrupto"] = {
95821,
},
["Flames (DND)"] = {
95823,
},
["Lava Visual (DND)"] = {
95824,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - WITH WATER BREATHING"] = {
95829,
},
["Ride Vehicle WITH WATER BREATHING"] = {
95830,
},
["Cancel Water Breathing"] = {
95831,
95835,
},
["Vashj'ir Vehicle Water Breathing Aura"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
},
["Summon Stunt Double [INTERNAL ONLY]"] = {
95837,
},
["Force Player to Cast Double [INTERNAL ONLY]"] = {
95838,
},
["Gilneas Quest Invisibility Detection - 10 min - 10 [INTERNAL]"] = {
95840,
},
["Smoke From Fire Slow (.3) [INTERNAL ONLY]"] = {
95843,
},
["Water Splash Timer Aura"] = {
95844,
},
["Dark Scout Tracker [INTERNAL]"] = {
95845,
},
["Enter Fight Phase Script"] = {
95848,
},
["Phase Aura - Briny Cutter and Honor's Tomb"] = {
95849,
},
["Phase Aura - Immortal Coil"] = {
95850,
},
["Killing Spree (DND)"] = {
95851,
96430,
101879,
101880,
101881,
101882,
109833,
110661,
110662,
140188,
140190,
140191,
140192,
143342,
148590,
},
["Limpiador de caramelo"] = {
95853,
},
["Conjurar llamas"] = {
95855,
129566,
},
["Teleport Player HORDE"] = {
95857,
},
["Actualizar auras"] = {
95863,
140428,
},
["Abrir cofre de la Horda sumergido"] = {
95864,
},
["Cadaver Collage Hover"] = {
95868,
},
["Relámpagos embotellados"] = {
95870,
261636,
261642,
261644,
272696,
272697,
272698,
277659,
277660,
277661,
},
["Imán de meteorito"] = {
95871,
},
["Llamas inmortales"] = {
95872,
},
["Item - Proc Crit Rating - hw"] = {
95873,
},
["Palabras abrasadoras"] = {
95874,
223956,
235007,
235008,
},
["Corazón encendido"] = {
95875,
},
["Canción de La-La"] = {
95877,
},
["Estómago de devorador"] = {
95879,
},
["Reloj de emisario"] = {
95880,
},
["Regalo de Omarion"] = {
95881,
},
["Mandíbula de infraseñor"] = {
95882,
},
["Fall of Neferset City Check"] = {
95908,
},
["Cosmetic - Ring of Frost Sound"] = {
95910,
},
["The Biggest Egg Ever: Mechachicken's Idle Sound"] = {
95913,
},
["The Biggest Egg Ever: Egg's Idle Sound"] = {
95914,
},
["Ping Brann 03"] = {
95915,
},
["AI Cast Summon Lunk"] = {
95916,
},
["HMC Test Spell - Powerful Mage Channel"] = {
95918,
},
["Cancel See Invis"] = {
95919,
99648,
103052,
},
["Crear sigilo de escama azul"] = {
95921,
},
["Summon Test Pet"] = {
95925,
},
["Bullet Time Credit (Achievement)"] = {
95929,
},
["Bullet Time Reset (Achievement)"] = {
95930,
},
["Blackout Instant"] = {
95941,
},
["Golpe con garra"] = {
95948,
},
["Wintersaber Cub 1.25"] = {
95951,
},
["Wintersaber Cub 1.50"] = {
95952,
},
["Wintersaber Cub 1.75"] = {
95953,
},
["Recoger cachorro de sableinvernal"] = {
95954,
97178,
},
["Recoger cachorro de Cuna del Invierno"] = {
95955,
},
["Remove Negotiator Aura (Self)"] = {
95956,
},
["Hold Torch Visual"] = {
95957,
},
["Force Cast Throw Torch Visual"] = {
95960,
},
["Agente sofocador"] = {
95964,
96022,
},
["Cancelar aura de vuelo con paracaídas"] = {
95965,
},
["Recién enfurecido"] = {
95966,
},
["Alimentar cachorro de sableinvernal"] = {
95968,
95994,
},
["Invocar cachorro de Cuna del Invierno"] = {
95971,
},
["Desahogado"] = {
95987,
},
["Reverencia a la llama"] = {
95988,
},
["[DND] Force Cast - Reverence for the Flame"] = {
95989,
},
["Stormwind Wickerman Worgen Transform Spell"] = {
95999,
},
["Gilnean Worgen Transform - Male"] = {
96001,
},
["Gilnean Worgen Transform - Female"] = {
96002,
},
["Prepararse para el lanzamiento"] = {
96003,
},
["Transformación en huargen de Genn Cringris"] = {
96008,
},
["Wintersaber Cub Aura Periodic"] = {
96009,
},
["[DND] Hallow's End Event"] = {
96010,
100043,
},
["Wintersaber Cub Aura"] = {
96011,
},
["Burrow Credit to Master"] = {
96012,
},
["Limpiar enterrar"] = {
96013,
},
["Despawn Burrow"] = {
96015,
},
["Volver a casa"] = {
96017,
100030,
255384,
256632,
256656,
258357,
1225211,
1227883,
1227964,
},
["Apply Burrow Aura to Cub"] = {
96018,
},
["Cancel Burrow Aura on Cub"] = {
96019,
},
["Invocación de Halloween"] = {
96020,
100042,
},
["Snowball Impact Visual (Large)"] = {
96023,
},
["Force Cast Horde Embers Buff"] = {
96025,
},
["Rabbit Quest Query"] = {
96031,
},
["Lavando"] = {
96040,
1247051,
1284084,
},
["Fétido"] = {
96041,
340640,
340645,
340654,
},
["+12 de pesca"] = {
96043,
},
["Renacimiento ígneo"] = {
96047,
101363,
101378,
},
["Montar juguete de sableinvernal"] = {
96048,
},
["Lanzar juguete de sableinvernal"] = {
96059,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Dismount Taxi Poof (Cosmetic)"] = {
96086,
},
["Alimentado"] = {
96087,
123803,
382496,
},
["Piroexplosión de mago del Terror"] = {
96088,
},
["Incinerar Hombre de Mimbre"] = {
96090,
},
["Decreto de la Dama Oscura"] = {
96092,
96165,
},
["Wintersaber Toy State"] = {
96093,
},
["Look for Children - Make them Run"] = {
96094,
},
["Buscar niños"] = {
96095,
},
["Llevando juguete de sableinvernal"] = {
96096,
},
["Succionar petróleo"] = {
96106,
96107,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Wintersaber Cub Daily Counter"] = {
96110,
},
["Force Cast Clear Aura and Growth Credit"] = {
96111,
},
["Launch [INTERNAL]"] = {
96114,
96185,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["Reunir cocos"] = {
96120,
},
["Teletransporte a fungimántico"] = {
96121,
},
["Aggra Ping [INTERNAL]"] = {
96122,
},
["Forcecast Aggra Ping [INTERNAL]"] = {
96123,
},
["Desplegar aparato salvavidas"] = {
96125,
96132,
},
["Samuelson asesinado"] = {
96126,
},
["Morronroneo hirviente"] = {
96133,
},
["Wrynn-tonic"] = {
96145,
},
["Garrosh con hielo"] = {
96146,
},
["Camarero clandestino"] = {
96147,
},
["Aumento de alcance de raíces"] = {
96148,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Información de espía Crepuscular"] = {
96151,
},
["Acusar invitado"] = {
96153,
},
["Aturdimiento enfadado"] = {
96154,
},
["Salvamascotas"] = {
96159,
},
["Resolución de Cringris"] = {
96161,
96168,
},
["Force Cast Decree of the Dark Lady 80-85"] = {
96164,
},
["Force Cast Decree of the Dark Lady 1-79"] = {
96166,
},
["Aeosera Kill Credit"] = {
96167,
},
["Force Cast Greymane's Resolve 1-79"] = {
96169,
},
["Force Cast Greymane's Resolve 80-85"] = {
96170,
},
["Cáscara de huevo corrupto"] = {
96173,
},
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Base de círculo feérico"] = {
96181,
},
["Ofrenda del corazón"] = {
96184,
},
["Campanillas de viento de círculo feérico"] = {
96186,
},
["Canto de dragón feérico"] = {
96187,
101485,
},
["Fungalmancer Kill Credit"] = {
96188,
},
["Pulverizador de trineo"] = {
96194,
},
["Impacto de trineo"] = {
96195,
},
["Telaraña Vientomuerto"] = {
96198,
96199,
},
["Susurrar a mi controlador"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["Autógrafo de Garrosh"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Alma de diamante"] = {
96219,
},
["Invocar a ignitor flamante"] = {
96221,
},
["Rastro de acelerador de ignición"] = {
96222,
},
["Marcador de velocidad de carrera"] = {
96223,
},
["Efecto de rastro de acelerador de ignición"] = {
96224,
},
["Forzar reacción de Gelkis (AUTO)"] = {
96225,
},
["Esmeralda onírica intensa"] = {
96226,
},
["Start Quest: Good News... Bad News"] = {
96232,
},
["Alfazaque mascota"] = {
96233,
},
["Perro mascota"] = {
96234,
},
["Zorro mascota"] = {
96235,
},
["Mono mascota"] = {
96236,
},
["Araña de esquisto mascota"] = {
96237,
},
["Limpieza de lanza de justa"] = {
96238,
},
["Sub Cavern Kill Credit 2"] = {
96240,
},
["Forcecast Move Horde Occupants to Land 2"] = {
96241,
},
["Arcanum de intelecto salvaje"] = {
96245,
},
["Arcanum de agilidad salvaje"] = {
96246,
},
["Arcanum de fuerza salvaje"] = {
96247,
},
["Desaparición de tótem Crepuscular"] = {
96248,
},
["Inscripción de intelecto salvaje superior"] = {
96249,
},
["Inscripción de fuerza salvaje superior"] = {
96250,
},
["Inscripción de agilidad salvaje superior"] = {
96251,
},
["Piedra de alquimista volátil"] = {
96252,
},
["Piedra de alquimista de mercurio"] = {
96253,
},
["Piedra de alquimista vibrante"] = {
96254,
},
["Diamante de espíritu de las Sombras ágil"] = {
96255,
},
["Diamante de espíritu de las Sombras resonante"] = {
96256,
},
["Diamante de espíritu de las Sombras ardiente"] = {
96257,
},
["Invocar nova de hundecielos"] = {
96260,
},
["Carga enraizante"] = {
96273,
},
["Earthquake Camera Shake - Only Seen By Caster"] = {
96274,
96275,
},
["Time Out - Rope Effect"] = {
96276,
},
["Time Out - Run Away"] = {
96277,
},
["Vaina de esqueje"] = {
96278,
},
["Vanessa Cosmetic Bomb State"] = {
96280,
},
["Explosión de pólvora"] = {
96283,
133395,
},
["+1 en pesca"] = {
96285,
},
["Sedal reforzado"] = {
96286,
},
["Regeneración de maná cero"] = {
96301,
},
["Ver chispas de timbre"] = {
96302,
},
["Hijo de Tortolla"] = {
96303,
97984,
},
["Guardapelo embrujado de Kalytha"] = {
96312,
},
["Summon Lucky Bucket Boat"] = {
96315,
},
["Elixir de resurrección de Zanzil"] = {
96316,
96317,
96319,
96470,
},
["Lucky Bucket Quest Credit"] = {
96318,
},
["Tol Barad - Farson Hold Escort - Grant Credit Horde2"] = {
96322,
},
["Tol Barad - Farson Hold Escort - Grant Credit Alliance2"] = {
96323,
},
["Fórmula de Abrasión de Escarcha"] = {
96325,
96331,
96449,
96844,
},
["Lucky Bucket Trigger 01"] = {
96327,
},
["Tormento tóxico"] = {
96328,
},
["Piedra de hogar de héroe"] = {
96333,
},
["Piedra de hogar de veterano"] = {
96334,
},
["Gas de cementerio de Zanzil"] = {
96335,
96338,
96339,
},
["Descarga vudú"] = {
96346,
},
["Tónico terrible"] = {
96348,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Aura de portal a Hyjal"] = {
96353,
},
["Riendas a prueba de fuego"] = {
96354,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["Juegos de guerra"] = {
96357,
},
["Crear huevo de Hakkar"] = {
96358,
},
["Crear pergamino de Hakkar"] = {
96359,
},
["Summon Firebeak Vehicle"] = {
96360,
},
["Cajón de arqueología"] = {
96362,
},
["Empañado"] = {
96372,
},
["Llama creciente"] = {
96375,
96376,
114410,
114435,
167351,
167353,
},
["Efecto de portal: Gnomeregan"] = {
96380,
},
["Lágrimas de sangre"] = {
96422,
96435,
96438,
96439,
96440,
},
["Latigazo de angustia"] = {
96423,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["Fiery Barrier (DND)"] = {
96431,
},
["Diente partido"] = {
96432,
434174,
},
["Salto térmico"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Somnolencia oscura"] = {
96446,
},
["Tónico tóxico"] = {
96454,
},
["Caldera tóxica"] = {
96456,
},
["Ola de agonía"] = {
96457,
96459,
96460,
96461,
96465,
96532,
96542,
98269,
98270,
346829,
346831,
},
["Bolsa térmica"] = {
96463,
},
["Susurros de Hethiss"] = {
96466,
96469,
},
["Invocar bestia de lodo"] = {
96474,
},
["Vínculo tóxico"] = {
96475,
96476,
96477,
96478,
1279357,
1279991,
1286190,
1309344,
},
["Muddy Tracks Identified"] = {
96479,
},
["Aura del señor sangriento"] = {
96480,
},
["Drenar caldera roja"] = {
96486,
},
["Drenar caldera verde"] = {
96487,
},
["Drenar caldera azul"] = {
96488,
},
["Deflagración tóxica"] = {
96489,
126330,
},
["Raptor Razzashi acorazado"] = {
96491,
},
["Venganza de espíritu"] = {
96493,
96494,
115549,
},
["Fire Portal Visual"] = {
96495,
},
["Presencia de Malorne"] = {
96498,
101376,
},
["Pantera zulian presta"] = {
96499,
},
["Dracohalcón Amani"] = {
96503,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["Montar sobre chopper de alquiler"] = {
96505,
},
["Winds Pre-effect Warning"] = {
96508,
},
["Aliento de Hethiss"] = {
96509,
96744,
96752,
96753,
},
["Bolsa de suministros"] = {
96510,
447392,
},
["Bendición del dios serpiente"] = {
96512,
97019,
},
["Bellota pequeña enfadada"] = {
96514,
},
["Charco de lágrimas acres"] = {
96515,
96520,
96521,
96754,
96755,
96756,
},
["Teletransporte de Ollaboquilla"] = {
96522,
},
["Hyjal Blossom Forcecast"] = {
96523,
},
["Hyjal Blossom Visual"] = {
96524,
},
["Hyjal Blossom Effect"] = {
96525,
},
["Invocar bala de plata X-831"] = {
96526,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["Santuario de Bethekk"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["Despertar primigenio"] = {
96530,
96892,
1250701,
},
["Ira de los ancestros"] = {
96531,
96896,
},
["Ojos de serpiente"] = {
96533,
141967,
275846,
275858,
275863,
},
["Tótem de tósigo"] = {
96534,
1287207,
1287362,
},
["4.1 - ZG Event Phase"] = {
96535,
98688,
},
["Venom Totem Beam Left"] = {
96536,
96936,
},
["Venom Totem Beam Right"] = {
96537,
96937,
},
["Pipe Flush Knockback Search Effect"] = {
96538,
},
["Pipe Flush Knockback Search Trigger"] = {
96539,
},
["Mount Caravan Kodo (Part 03)"] = {
96541,
},
["Sethria's Roost Squad Aura"] = {
96543,
},
["Summon Hyjal Protector (Tank)"] = {
96544,
},
["Summon Hyjal Protector (Melee)"] = {
96545,
},
["Summon Hyjal Protector (Ranged)"] = {
96546,
},
["Summon Hyjal Protector (Healer)"] = {
96547,
},
["Llamar a un kodo de carga 3"] = {
96548,
},
["Palabra de Hethiss"] = {
96560,
},
["Invocar kodo parte 3"] = {
96566,
},
["Herida enorme"] = {
96569,
96570,
97355,
97357,
},
["Cachorro de pantera"] = {
96571,
},
["Veneno de serpiente"] = {
96572,
},
["Sentar o dormir mascota"] = {
96573,
},
["Mascota adormilada (sin Zs)"] = {
96577,
429519,
},
["Invocar a maestro de flota Cuernomarino"] = {
96584,
},
["Invocar a Maximillian de Villanorte"] = {
96585,
},
["Invocar a Linken"] = {
96586,
},
["Invocar a Tony Dos Colmillos"] = {
96587,
},
["Invocar a gran señor de la guerra Cromush"] = {
96588,
},
["Invocar a Guardia de la Muerte Darnell"] = {
96589,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Machaque vengativo"] = {
96593,
},
["Invocar a Zen'Kiki"] = {
96595,
},
["Invocar a Cabelloclaro"] = {
96596,
},
["Invocar a Norsala"] = {
96597,
},
["Invocar a Mrgl-Mrgl"] = {
96598,
},
["Invocar a Mog'dorg"] = {
96599,
},
["Invocar a Nat Pagle"] = {
96600,
202775,
},
["Eliminar Esquivar/Parar"] = {
96602,
},
["Invocar a Vanira"] = {
96603,
},
["Invocar a Tarenar"] = {
96604,
},
["Invocar a El Saltador"] = {
96606,
},
["Invocar a Theldurin"] = {
96607,
},
["Invocar a Minaoro"] = {
96608,
},
["Invocar a Gurgthock"] = {
96610,
},
["Invocar a Finta"] = {
96612,
},
["Ayuda de Bwemba"] = {
96613,
},
["Westfall Tour Credit"] = {
96615,
},
["[ph] Bwemba Cleanse Serpent Poison"] = {
96616,
99138,
},
["Transform Removal Primer"] = {
96617,
},
["Invocar a Choluna"] = {
96622,
157942,
170413,
},
["Invocar a Hemet"] = {
96623,
},
["Invocar a Xylem"] = {
96624,
},
["Invocar a Vargoth"] = {
96625,
},
["Invocar a Lan'dalock"] = {
96626,
},
["Invocar a Cromi"] = {
96627,
},
["Invocar a Calder"] = {
96628,
202264,
202548,
},
["Invocar a Hobart"] = {
96629,
},
["[ph] Bwemba Cleanse Serpent Poison 2"] = {
96630,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["Ponzoña sanguinaria"] = {
96637,
96638,
96842,
97099,
97110,
},
["Buscar"] = {
96643,
125048,
125050,
125056,
159192,
159193,
159194,
166330,
331218,
331220,
340626,
359845,
359881,
359882,
359883,
370300,
472833,
},
["Extracción venenosa"] = {
96653,
},
["Emboscada del Filo Ardiente"] = {
96655,
96656,
96692,
},
["Despertar pesadillas"] = {
96658,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["Red del Filo Ardiente"] = {
96661,
},
["Summon and Mount Whirlwind"] = {
96663,
},
["Robar carro de caravana Mor'shan"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["Secuestrar a Balgor Azotaespinillas"] = {
96677,
96701,
},
["Derrame venenoso"] = {
96678,
96680,
96681,
96685,
136644,
},
["Mundo de los espíritus"] = {
96689,
98861,
144145,
155161,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["Carga de relámpagos"] = {
96697,
418592,
447982,
},
["Summoned Entrance Effect"] = {
96705,
},
["¡Ataque de babosa!"] = {
96706,
},
["Visual de rayo aire a tierra"] = {
96708,
96709,
},
["Escudo reflectante 2"] = {
96715,
245170,
},
["Invocar a Ohgan"] = {
96717,
},
["Eliminar red del Filo Ardiente"] = {
96719,
},
["Estado de ataque de babosa"] = {
96720,
},
["Órdenes de Ohgan"] = {
96721,
96722,
},
["Reanimar a Ohgan"] = {
96724,
},
["Finalizar ataque de babosa"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["Fuego salvaje"] = {
96728,
96731,
116793,
151506,
171026,
171027,
171031,
240431,
253562,
260564,
260566,
260569,
260570,
270835,
271227,
273294,
288755,
288795,
288800,
288803,
375871,
375872,
375873,
375874,
375875,
377896,
380182,
381352,
383489,
383490,
383492,
383493,
389605,
389692,
398872,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
420422,
421883,
422376,
426836,
429940,
430958,
432443,
432444,
432445,
432495,
433356,
1254828,
},
["Permanent Feign Death (Stun)"] = {
96733,
108806,
135781,
},
["Evitar que los guardianes ataquen"] = {
96734,
},
["Generic Quest Invisibility Detection 11"] = {
96737,
105362,
},
["Embate apabullante"] = {
96739,
96740,
96742,
96743,
96760,
96761,
97385,
156018,
156046,
156088,
156089,
224664,
279848,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle"] = {
96747,
},
["Mount Caravan Kodo (Part 04)"] = {
96748,
},
["Invocar kodo parte 4"] = {
96749,
},
["Llamar a un kodo de carga 4"] = {
96750,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["Disfraz de la sacerdotisa venenosa"] = {
96759,
},
["Señal a guardia de honor"] = {
96763,
},
["Colocar flores"] = {
96765,
},
["Disparo ensombrecido"] = {
96767,
},
["Furnace Fire Visual"] = {
96769,
97407,
97408,
99667,
99669,
},
["Señal para el consejero Belgrum"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Flebotomía"] = {
96776,
96777,
96778,
124341,
138693,
143280,
143282,
143283,
143284,
143287,
143288,
143289,
143318,
143319,
143320,
143321,
163586,
165699,
206473,
207690,
255299,
274977,
292348,
323020,
323043,
341440,
344941,
344944,
372474,
383154,
1301217,
1301224,
1301230,
1301231,
1301232,
1301662,
1301663,
1307526,
1307529,
1307530,
1307531,
1307532,
},
["Señal a Malfurion Tempestira"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["Solicitar bendición"] = {
96790,
97559,
126297,
},
["Lanzar veneno"] = {
96797,
107113,
196039,
423819,
423826,
},
["Tiki Lord Visual"] = {
96798,
96851,
96853,
97147,
97148,
97236,
97237,
},
["Runa de Fuego de Xylem"] = {
96801,
96808,
},
["Bendición de Bethekk"] = {
96802,
},
["Mezcla burbujeante"] = {
96804,
},
["Señal a Malfurion Tempestira 2"] = {
96805,
},
["¡Malfurion te da alas!"] = {
96807,
},
["Tiki Torch Visual"] = {
96811,
96994,
97377,
},
["Runa de Escarcha de Xylem"] = {
96813,
96814,
},
["Runa de las Sombras de Xylem"] = {
96815,
96816,
},
["Exanimato de Landro"] = {
96817,
},
["Cachorro sable de la noche"] = {
96819,
},
["Cancelar Venganza de espíritu"] = {
96821,
},
["Generic Quest Invisibility Detection 12"] = {
96823,
},
["Crecimiento misterioso"] = {
96825,
1296484,
},
["Rocas rodantes"] = {
96826,
96833,
},
["Rolling Boulders Summon Left"] = {
96827,
},
["Rolling Boulders Summon Center"] = {
96828,
},
["Rolling Boulders Summon Right"] = {
96829,
},
["Rolling Boulders Visual"] = {
96831,
},
["Generic Quest Invisibility Detection 13"] = {
96832,
},
["Roca detonante"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["Rastro de cohete"] = {
96840,
255019,
},
["Vehicle Passenger 1 Dummy"] = {
96841,
},
["[DND] Interaction Spell"] = {
96843,
96921,
},
["Generic Quest Invisibility Detection 15"] = {
96845,
98392,
},
["Estado de muñeca azul"] = {
96847,
},
["Contenidos de carro de juguetes"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["Combustión Tiki"] = {
96859,
96861,
},
["[DND] Launch Quest"] = {
96862,
},
["Invocar cometa de dragón"] = {
96863,
96866,
},
["Usar paquete de dos cometas de dragón"] = {
96864,
97584,
},
["Haz de cielo de caldera azul"] = {
96867,
},
["Haz de luz de caldera verde"] = {
96868,
},
["Haz de luz de caldera roja"] = {
96869,
},
["Kite String (ACW)"] = {
96870,
},
["Fuego enfocado"] = {
96872,
96873,
96882,
96883,
96884,
96886,
97212,
97213,
156323,
160140,
160177,
187110,
187112,
195638,
277469,
277470,
278531,
279636,
279637,
},
["Escudo reflectante 3"] = {
96877,
},
["Remove See Quest Invis 10"] = {
96878,
149131,
},
["Peso de pluma"] = {
96879,
96881,
97117,
},
["Inclinar la balanza"] = {
96880,
370553,
408783,
408784,
408787,
408795,
},
["Ojos de Tiki"] = {
96885,
},
["Condensador de relámpagos de pulso variable"] = {
96887,
97119,
},
["Sanar escuadrón"] = {
96888,
96893,
96898,
96899,
96900,
96901,
96902,
96903,
96904,
96905,
},
["Pescado delicioso"] = {
96894,
96895,
},
["Carne deliciosa"] = {
96897,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["Lamento de pena"] = {
96909,
},
["Hambriento"] = {
96910,
97126,
134667,
142630,
144747,
146498,
152647,
181878,
204029,
252322,
280037,
280754,
280824,
310204,
312327,
312328,
313662,
332787,
333726,
359958,
360408,
427602,
439599,
1287956,
1301385,
1301386,
1301387,
1301388,
1307054,
1330111,
},
["Venopunta"] = {
96912,
},
["Sombras abrasadoras"] = {
96913,
150615,
150616,
},
["Fuego de Zanzili"] = {
96914,
96916,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["Caparazón de Tooga"] = {
96919,
},
["Ojos de Occu'thar"] = {
96920,
96931,
96932,
97004,
97005,
},
["Cólera de Némesis"] = {
96922,
},
["Poder titánico"] = {
96923,
202612,
211740,
214938,
},
["Artefacto de Khaz'goroth"] = {
96924,
},
["Invocar a volador Filo Ardiente"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["Bendición del Creador"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["Bendición de Khaz'goroth"] = {
96934,
97127,
},
["Mirada de Occu'thar"] = {
96942,
96946,
97028,
97029,
},
["Sino protector"] = {
96945,
96947,
97129,
97130,
},
["Hender falla"] = {
96959,
96964,
96970,
96971,
97320,
},
["Cornamenta de Malorne"] = {
96960,
},
["Tromba en espiral"] = {
96961,
},
["Foco nigromántico"] = {
96963,
97132,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["Fulgor de vida"] = {
96966,
97136,
},
["Ojo de Poder llameante"] = {
96967,
97137,
},
["Destrucción de Occu'thar"] = {
96968,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Broken Ground Animkit"] = {
96974,
},
["Estabilizador de matriz"] = {
96976,
97138,
},
["Matriz estabilizada"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Vasija de aceleración"] = {
96981,
97143,
},
["Muddy Tracks Sparkle"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Cautivado"] = {
96985,
},
["Estado de Cortina de Escarcha"] = {
96986,
},
["Explosión de bestia de lodo"] = {
96989,
},
["The Power of Malorne: Guardian's Staff Lightning"] = {
96990,
},
["The Power of Malorne: Guardian's Staff Launch"] = {
96991,
},
["Reincidencia"] = {
96993,
},
["Eye of Occu'thar Visual"] = {
96995,
},
["Defensor del campamento rebelde"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Llama de yoga"] = {
97000,
97001,
},
["Atracción de Anachronos"] = {
97006,
},
["Marca del Señor del Fuego"] = {
97007,
97146,
450325,
},
["Quintaesencia ígnea"] = {
97008,
97176,
},
["Semilla petrificada antigua"] = {
97009,
97177,
},
["Esencia de la llama eterna"] = {
97010,
97179,
},
["Bastón de guardián"] = {
97012,
},
["Suicidio sombrío"] = {
97013,
243260,
346847,
},
["Pesca de Gub"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["Gran vudú malvado"] = {
97016,
133892,
133896,
133898,
255775,
258233,
},
["Comer cono de frío"] = {
97020,
97602,
},
["Anfitrión válido"] = {
97021,
101039,
101040,
101041,
101042,
101043,
101044,
101045,
101046,
101047,
101513,
},
["Cadenas de Hakkar"] = {
97022,
97091,
},
["Máscara de elfa de sangre"] = {
97026,
},
["Máscara de elfo de sangre"] = {
97030,
},
["Sunder Rift Visual"] = {
97031,
},
["Máscara de draenei hembra"] = {
97033,
},
["Máscara de draenei macho"] = {
97034,
},
["Máscara de enana"] = {
97035,
},
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["Artefacto maldito"] = {
97040,
97060,
},
["Máscara de enano"] = {
97054,
},
["Máscara de gnoma"] = {
97055,
},
["Máscara de gnomo"] = {
97056,
},
["Máscara de goblin hembra"] = {
97057,
},
["Máscara de goblin macho"] = {
97058,
},
["Máscara de humana"] = {
97059,
},
["Máscara de humano"] = {
97061,
},
["Máscara de elfa de la noche"] = {
97062,
},
["Máscara de elfo de la noche"] = {
97063,
},
["Temperamento"] = {
97064,
98958,
},
["Destrozar artefacto"] = {
97065,
},
["Tósigo acuoso"] = {
97079,
99130,
},
["Portal maldito"] = {
97081,
},
["Anachronos Vision Initialize"] = {
97090,
},
["Máscara Tiki aterradora"] = {
97095,
100315,
},
["Máscara de orco hembra"] = {
97096,
},
["Máscara de orco macho"] = {
97097,
228687,
},
["Venom Totem Beam Center"] = {
97098,
},
["Ruby Rides Vehicle"] = {
97101,
},
["Chuchería de Rubí"] = {
97102,
},
["Máscara de tauren hembra"] = {
97107,
},
["Máscara de tauren macho"] = {
97108,
},
["Máscara de trol hembra"] = {
97109,
},
["Máscara de trol macho"] = {
97111,
},
["Máscara de no-muerta"] = {
97112,
},
["Máscara de no-muerto"] = {
97113,
},
["Máscara de huargen hembra"] = {
97115,
470377,
},
["Máscara de huargen macho"] = {
97116,
},
["Bolsa de huevos"] = {
97118,
98924,
98955,
99264,
},
["Escudo de tósigo"] = {
97122,
},
["Portal de atacante de fuego"] = {
97124,
},
["Pluma de arrabio"] = {
97128,
98734,
98761,
},
["Gran máscara de calabaza aterradora"] = {
97133,
},
["Sombrero de bruja aterrador"] = {
97134,
},
["Aura de traje de niño"] = {
97135,
},
["Máscara de calabaza aterradora"] = {
97144,
},
["Máscara de múrloc hembra"] = {
97150,
},
["Llamar espíritu"] = {
97152,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
},
["Máscara de múrloc macho"] = {
97159,
},
["Máscara de naga hembra"] = {
97162,
},
["Máscara de naga macho"] = {
97163,
},
["Máscara de ogra"] = {
97165,
},
["Máscara de ogro"] = {
97166,
},
["Máscara de mujer vrykul"] = {
97167,
},
["Aparición de aparecido de fuego"] = {
97168,
},
["Máscara de hombre vrykul"] = {
97169,
},
["Punto muerto"] = {
97170,
97171,
97600,
101360,
285758,
296094,
299882,
299883,
},
["Sombras de Hakkar"] = {
97172,
97173,
},
["Powder Keg TEST"] = {
97175,
},
["Gas verde"] = {
97180,
},
["Filamento de tela de araña"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["Cub's Cravings Completion"] = {
97188,
},
["hotfixmejjs5"] = {
97200,
},
["Remolino de telaraña ígneo"] = {
97202,
99615,
99616,
99617,
99822,
208498,
212057,
},
["Silver Bullet X-831 Rocket Loop Sound"] = {
97203,
},
["Explosión de impacto"] = {
97206,
},
["Animación flotante"] = {
97207,
},
["Liberación de Hakkar"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["Flujo de lava"] = {
97225,
97230,
97234,
370648,
370649,
416232,
426992,
426993,
426997,
426998,
},
["Montar en la Cohetepista"] = {
97227,
},
["Reunir la bandada"] = {
97240,
100841,
100846,
100847,
100848,
135585,
135587,
135588,
135589,
135590,
135591,
},
["Pluma de la Reina pájaro"] = {
97241,
97324,
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Pisotón de arrabio"] = {
97243,
337556,
338367,
},
["Call the Flock: Fly"] = {
97249,
},
["Escudo de alma"] = {
97250,
157017,
231388,
232761,
352994,
},
["Invocar a Anachronos"] = {
97251,
},
["Invocar a vigía del Tiempo"] = {
97257,
},
["New Class Passive Resource Transform"] = {
97263,
},
["Centrado"] = {
97265,
},
["[DND] Voodoo Zombie - 00"] = {
97266,
98042,
},
["[DND] Voodoo Zombie - 01"] = {
97268,
},
["Call the Flock: Summon Alpine Songbird"] = {
97269,
},
["Call the Flock: Summon Forest Owl"] = {
97270,
},
["[DND] Voodoo Zombie Survivor - 01"] = {
97273,
98044,
},
["[DND] Voodoo Zombie Survivor - 02"] = {
97274,
},
["Call the Flock: Spin"] = {
97280,
},
["Pisotón de conmoción"] = {
97282,
102306,
223206,
},
["Sombra visual"] = {
97285,
},
["Presencia de otro mundo"] = {
97291,
},
["Initialization Timer Aura"] = {
97292,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["[DND] Voodoo Zombie - XX"] = {
97296,
},
["Invocar espíritu alterado"] = {
97297,
97302,
},
["Flema de lava"] = {
97306,
100516,
119433,
119434,
142650,
152183,
152184,
229398,
280439,
392471,
},
["Boss Emote Anachronos 01"] = {
97310,
},
["Boss Emote Anachronos 02"] = {
97311,
},
["Boss Emote Anachronos 03"] = {
97312,
},
["Transformación de tronamagma"] = {
97313,
97562,
},
["Boss Emote Anachronos 04"] = {
97314,
},
["Invocar a secuestrador Amani"] = {
97316,
},
["Desplumado"] = {
97318,
177132,
383598,
},
["Drenar esencia de espíritu"] = {
97321,
},
["[DND] Ring"] = {
97322,
98383,
98600,
98602,
98609,
98611,
98617,
98621,
98622,
98625,
98627,
98998,
99072,
99111,
99113,
99394,
99406,
99585,
99630,
99636,
99637,
99651,
99797,
230296,
230299,
230300,
230301,
230302,
230303,
230304,
230305,
230306,
230307,
230308,
230309,
230310,
230311,
230312,
230313,
230314,
230315,
230316,
230317,
230318,
230319,
230320,
281099,
290802,
290809,
296124,
296125,
296130,
296131,
319477,
319478,
319479,
319480,
319482,
319483,
319484,
319485,
},
["Efecto del Ojo de las llamas"] = {
97325,
},
["Escudo de llamas inestable"] = {
97329,
97333,
},
["Unstable Flame Shield Visual"] = {
97331,
},
["Máscara de sacerdote inferior"] = {
97332,
},
["Launch Quest"] = {
97334,
97335,
97336,
101618,
180189,
180190,
180191,
279850,
279851,
285147,
285251,
285782,
},
["Neutralizador de caldero"] = {
97337,
},
["Campeón de hermandad"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Vientos intensos"] = {
97344,
},
["Antárboles ardiendo"] = {
97345,
},
["Vientos acuciantes"] = {
97346,
},
["Huérfano orco controlador"] = {
97353,
},
["Hipogrifo guardallamas"] = {
97359,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["Invocar vientos acuciantes"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["Asalto de araña"] = {
97369,
},
["Rocketway Quest Credit"] = {
97376,
},
["Señal a Lady Sylvanas"] = {
97381,
},
["Señal a Lady Sylvanas 2"] = {
97382,
},
["Señal al embajador Penasol"] = {
97384,
},
["Machacar hierbas"] = {
97386,
97603,
},
["Caballo de tiro"] = {
97390,
},
["Amarradero de destacamento de guerra"] = {
97394,
},
["Usar amarradero"] = {
97401,
},
["Caballo de amarradero"] = {
97402,
},
["Señal a Lady Sylvanas 3"] = {
97413,
},
["Ping All Actors II"] = {
97414,
},
["Player Summon Time Watcher"] = {
97415,
},
["Barrera quebradiza"] = {
97417,
},
["Montar sobre kóbold avaricioso"] = {
97418,
},
["Boss Emote Anachronos 05"] = {
97419,
},
["Boss Emote Anachronos 06"] = {
97420,
},
["Remove Climbing Tree Aura (Tree)"] = {
97422,
},
["Invocar kóbold avaricioso"] = {
97423,
},
["Ronda de Kilnara"] = {
97428,
97459,
},
["Player Summon Azeroth"] = {
97458,
},
["Remove See Quest Invis 11"] = {
97467,
},
["Has Quest Invis 11"] = {
97468,
},
["Accept Kill Cat? Quest"] = {
97473,
},
["[DND] Complete Quest"] = {
97478,
97856,
},
["Halcón de fuego purasangre"] = {
97493,
},
["Halcón fuego vil"] = {
97501,
},
["Corriente refrescante"] = {
97502,
97505,
},
["Capullo de Telaceniza"] = {
97503,
97535,
97539,
},
["Super Short Ejection Delay"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
},
["Descarga de veneno hirviente"] = {
97515,
},
["Bendición de Aessina"] = {
97517,
210633,
},
["Invocar a druida de Hyjal capturado"] = {
97518,
97986,
},
["Hechizo de logro de Halazzi"] = {
97519,
},
["Has Quest Invis 12"] = {
97522,
},
["Remove See Quest Invis 12"] = {
97525,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura"] = {
97528,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Pulse"] = {
97529,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Result"] = {
97530,
},
["Facultades de Nalorakk"] = {
97531,
},
["Daño de capullo de Telaceniza"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["Lluvia de lava"] = {
97536,
97544,
97545,
97549,
97551,
97552,
280441,
280443,
280444,
393332,
393333,
395408,
},
["Summon Lava Parasite Timer, NW"] = {
97540,
},
["Summon Lava Parasite Timer, N"] = {
97541,
},
["Invocar conejito de Azeroth"] = {
97542,
},
["Summon Lava Parasite Timer, NE"] = {
97543,
},
["Azeroth en llamas"] = {
97546,
},
["Invocar Azeroth en llamas"] = {
97548,
},
["Hablar/decir"] = {
97553,
},
["Usar oro de tontos"] = {
97554,
},
["Oro de tontos"] = {
97555,
473841,
473857,
473883,
473885,
},
["Halcón de fuego corrupto"] = {
97560,
},
["Invocar a celador de las Sombras"] = {
97561,
100541,
100542,
100543,
100544,
},
["Boss Emote Anachronos 08"] = {
97563,
},
["Trampa de cadenas de celador"] = {
97564,
},
["Trampa de cadenas"] = {
97565,
},
["Boss Emote Anachronos 09"] = {
97566,
},
["Boss Emote Anachronos 10"] = {
97567,
},
["Boss Emote Anachronos 11"] = {
97568,
},
["Boss Emote Anachronos 12"] = {
97569,
},
["Boss Emote Anachronos 13"] = {
97570,
},
["Llama de vela de kóbold"] = {
97571,
276422,
},
["Base de tronamagma"] = {
97572,
},
["Class Specific Boss Emote"] = {
97573,
},
["360 facultades defensivas"] = {
97574,
},
["Player Summon Big Clone"] = {
97575,
},
["Invocar gran clon"] = {
97576,
},
["Handle State"] = {
97577,
},
["Reverse Cast Mirror Image II"] = {
97578,
},
["Ping Camera Target"] = {
97580,
},
["Raptor salvaje"] = {
97581,
},
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["Mensaje de Bwemba"] = {
97585,
},
["Cadenas de celador"] = {
97586,
97607,
97991,
97994,
97996,
},
["Sujetando bastón de Nozdormu"] = {
97589,
},
["Boss Emote Anachronos 14"] = {
97594,
},
["Boss Emote Anachronos 15"] = {
97595,
},
["Ping Camera II"] = {
97596,
},
["Mirada del espíritu guerrero"] = {
97597,
},
["Halo"] = {
97598,
120517,
120644,
120692,
120696,
157762,
157795,
161172,
390964,
390971,
449840,
453094,
},
["Autoalfa"] = {
97606,
},
["[DND] 4.1 - ZG Event - FL/Bam - Sick Dwarf"] = {
97608,
},
["Señal para la desaparición de huérfano"] = {
97611,
98288,
98291,
},
["Kite Credit"] = {
97612,
97613,
},
["Ice Cream Credit"] = {
97614,
97615,
},
["Invocar a Piroaraña"] = {
97617,
},
["Pyrachnis: Remove Poison"] = {
97623,
},
["Tarecgosa Scene Initialize"] = {
97624,
},
["[DND] 4.1 - ZG Event - Bwemba Ghost Aura"] = {
97625,
},
["[DND] 4.1 - ZG Event - Big Cat Glowing Eyes Aura"] = {
97626,
},
["Gusanos sangrientos"] = {
97627,
97628,
97630,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["Invocar a Tarecgosa"] = {
97633,
98201,
99808,
99871,
100013,
},
["Cachorro de Cuna del Invierno"] = {
97638,
},
["Ride Vehicle - Seat 2"] = {
97641,
},
["Vientos de barrido"] = {
97647,
97648,
97824,
97826,
172343,
309418,
},
["Boss Emote Tarecgosa 00"] = {
97655,
},
["Ride Vehicle - Seat 3"] = {
97656,
133312,
},
["Boss Emote Tarecgosa 01"] = {
97657,
},
["Boss Emote Tarecgosa 02"] = {
97658,
},
["Boss Emote Tarecgosa 03"] = {
97659,
},
["Signal to Despawn Orphan (H)"] = {
97660,
},
["Quemado"] = {
97664,
156404,
250201,
303899,
321832,
321833,
321834,
321836,
336752,
336755,
336759,
336762,
336813,
386662,
441558,
1253913,
1264205,
},
["Completion Aura"] = {
97669,
},
["Bálsamo encantado"] = {
97670,
},
["Conclusion Timer Aura"] = {
97677,
},
["Forma de felino de llamas"] = {
97678,
},
["Forma de escorpión de llamas"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["Fuerza de la llama"] = {
97684,
315480,
315481,
315537,
},
["Invocar lince Amani"] = {
97686,
},
["Objetivo de Congelación apresurada"] = {
97693,
},
["Periodic Ping Aura"] = {
97695,
},
["Ring Out Achievement"] = {
97696,
97697,
},
["Humo volcánico"] = {
97699,
},
["Ira de Ragnaros"] = {
97701,
97903,
101107,
101108,
101109,
101110,
},
["4.1 - ZG Event - Bwemba Says [DND]"] = {
97705,
},
["Cosmetic - Swing (High/High Mount/Sit Chair Low)"] = {
97706,
},
["EoE Cutscene Initialize"] = {
97707,
},
["Ojo intemporal"] = {
97708,
},
["Scene Summon Script AURA"] = {
97711,
},
["Summon Wyrmkin Bunny (MAIN)"] = {
98121,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil"] = {
97712,
},
["Temporizador de teletransporte"] = {
97713,
132032,
132034,
190186,
},
["Flashback Screen Effect"] = {
97715,
},
["Invocar a Arygos"] = {
97722,
98636,
},
["Teletransportar a Alamuerte"] = {
97726,
},
["Teletransportar a Arygos"] = {
97727,
},
["[DND] Voodoo Zombie - 01a"] = {
97728,
98050,
},
["[DND] Voodoo Zombie - 02a"] = {
97731,
},
["Runa de protección contra las llamas"] = {
97732,
97750,
97751,
97761,
97762,
97763,
97764,
97765,
97766,
97767,
97768,
97769,
97770,
97771,
97772,
100336,
100337,
},
["Invocar a furibundo de llamas libre"] = {
97733,
},
["Summon Unbound Flamerager Aura"] = {
97734,
},
["Núcleo inestable"] = {
97735,
360334,
360452,
360453,
360458,
362214,
362216,
369404,
1230601,
1231244,
1231250,
1231251,
1231252,
},
["Ohgan'aka Rope (LH)"] = {
97736,
},
["Ohgan'aka Rope (RH)"] = {
97737,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil - Force Cast"] = {
97739,
},
["Guía espiritual"] = {
97749,
1250818,
1289508,
1293772,
1293784,
},
["Potenciación solar"] = {
97752,
211089,
292663,
},
["Interact With Rune 1"] = {
97753,
},
["Interact With Rune 2"] = {
97754,
},
["Interact With Rune 3"] = {
97755,
},
["Interact With Rune 4"] = {
97756,
},
["Interact With Rune 5"] = {
97757,
},
["Interact With Rune 6"] = {
97758,
},
["Flame Protection Runes Extinguished Credit"] = {
97773,
},
["Salpicadura de arrabio"] = {
97774,
97775,
},
["Prole de colazote"] = {
97779,
},
["Pistola de bengalas"] = {
97795,
97796,
98311,
230007,
230270,
230342,
230344,
268951,
268959,
269514,
427994,
428000,
},
["Lashtail Hatchling: Bone in Mouth Visual"] = {
97801,
},
["Lashtail Hatchling: Throw Bone"] = {
97803,
},
["Ping Actors"] = {
97804,
285774,
292202,
},
["Pasivo de prole de colazote"] = {
97809,
},
["Deflagración de núcleo solar"] = {
97820,
},
["Tocado por el vacío"] = {
97821,
177303,
186135,
200921,
203500,
294623,
},
["Wave 1 Aggro Proc"] = {
97848,
},
["Wave 2 Aggro Proc"] = {
97849,
},
["Wave 3 Aggro Proc"] = {
97850,
},
["Wave 4 Aggro Proc"] = {
97851,
},
["4.1 - ZG Event - Booty Bay - Warning Booty Bay Quest Complete [DND]"] = {
97859,
},
["4.1 - ZG Event - Cancel Bwemba Aura [DND]"] = {
97864,
},
["Supplicant Channeling (Channel Anim)"] = {
97865,
},
["[DND] Ring Master"] = {
97866,
},
["Wounded Defender Healed Credit"] = {
97867,
},
["Wounded Defender Healing Tracker Proc"] = {
97868,
113376,
120152,
},
["Wounded Defender Heal Tracker Dummy"] = {
97869,
113377,
},
["Boss Emote Arygos 01"] = {
97878,
98657,
},
["Ping Deathwing 01"] = {
97879,
},
["Boss Emote Deathwing 01"] = {
97880,
},
["Boss Emote Deathwing 02"] = {
97881,
},
["Boss Emote Arygos 02"] = {
97883,
98660,
},
["Garras ígneas"] = {
97884,
99002,
},
["Escudo de protección de llamas central"] = {
97885,
},
["Protegiendo a Tallosaúco"] = {
97890,
},
["Melissa (Adarrah) Achievement Aura"] = {
97905,
},
["Mawago (Mannuth) Achievement Aura"] = {
97906,
},
["Tyllan (Brennan) Achievement Aura"] = {
97907,
},
["Micah (Christian) Achievement Aura"] = {
97908,
},
["Arinoth (Darwen) Achievement Aura"] = {
97909,
},
["Kaldrick (Deez) Achievement Aura"] = {
97910,
},
["Lenzo (Fudgerick) Achievement Aura"] = {
97911,
},
["Melasong (Galathryn) Achievement Aura"] = {
97912,
},
["Harald (Gunter) Achievement Aura"] = {
97913,
},
["Relissa (Hollee) Achievement Aura"] = {
97914,
},
["Eulinda (Kyren) Achievement Aura"] = {
97915,
},
["Rosa (Mitzi) Achievement Aura"] = {
97916,
},
["4.1 - ZG Event Phase - Remove"] = {
97918,
},
["Furnace Fire A"] = {
97921,
},
["Ping Deathwing 02"] = {
97923,
},
["Boss Emote Deathwing 03"] = {
97924,
},
["Boss Emote Deathwing 04"] = {
97925,
},
["Boss Emote Deathwing 05"] = {
97926,
},
["Invocar destrucción de Cuna de Fuego"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["Transformación de Alamuerte"] = {
97939,
401539,
},
["Transformación de Arygos"] = {
97940,
},
["Fuego de torre"] = {
97943,
97944,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["Devolver bandera"] = {
97952,
},
["Telaraña enredadora"] = {
97955,
97959,
97961,
431612,
},
["A Ritual of Flame: Power Bar (Player)"] = {
97956,
},
["Cosmetic Magic Aura"] = {
97960,
},
["Pulso de Corriente térmica"] = {
97963,
97966,
97968,
98579,
98586,
98835,
101851,
},
["Corriente térmica"] = {
97964,
97965,
97967,
98501,
98502,
98575,
98578,
98585,
98833,
98834,
101849,
101850,
462679,
},
["Gloria de los Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Santificar"] = {
97973,
97974,
192158,
192163,
192206,
192307,
215457,
382536,
382538,
},
["The Sanctuary Must Not Fall: Summon Malorne"] = {
97976,
},
["Bendición de Zandalar"] = {
97977,
},
["Habilitar marco de unidad de asalto a torre"] = {
97982,
105745,
},
["Blindaje tectónico"] = {
97987,
},
["Terremoto menor"] = {
97988,
},
["Suicide (No Log, Very Bloody, No Red State)"] = {
97997,
},
["Periodic Bloody Explosion Self Fear Suicide"] = {
97998,
},
["Brillo de telaraña malvada"] = {
97999,
},
["Llamada ancestral"] = {
98000,
274738,
302904,
303075,
},
["Defensor Grom'gol"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Sigilo de la llama"] = {
98006,
204513,
204598,
208710,
320794,
389787,
389810,
425672,
430644,
430645,
430646,
430647,
430648,
},
["Tótem Enlace de espíritu"] = {
98007,
98008,
151175,
151203,
151211,
304273,
304278,
304281,
325174,
},
["Nacimiento volcánico"] = {
98010,
99570,
},
["Sigilo de Escarcha"] = {
98015,
},
["Enlace de espíritu"] = {
98017,
98020,
98021,
110548,
136763,
136765,
144226,
144227,
150771,
151191,
151231,
151293,
151294,
204314,
242479,
398337,
},
["Sigilo de la muerte"] = {
98018,
},
["Destrozar sigilo"] = {
98024,
98028,
98037,
98039,
},
["Ver a Kalecgos"] = {
98029,
},
["Beber magma"] = {
98034,
},
["Chaparrón de llamas"] = {
98036,
248358,
},
["Forlorn Spire Assault Credit"] = {
98041,
},
["Llama de la vida"] = {
98045,
},
["Fire Druid: Summon Hamuul"] = {
98046,
},
["Fire Druid: Summon Leyara"] = {
98047,
},
["Summon Forlorn Spire Assault Camera"] = {
98048,
},
["Fire Druid: Burn"] = {
98049,
},
["Weather - Blizzard"] = {
98051,
98062,
},
["Forlorn Spire Assault Phase Timer"] = {
98052,
},
["Teleport: Forlorn Spire, Post Assault"] = {
98053,
},
["Inyección de llamas"] = {
98054,
98059,
},
["Emergency Extraction Initialize"] = {
98061,
},
["Raíces humeantes"] = {
98064,
98078,
100643,
100658,
},
["Ping 01"] = {
98074,
},
["Patitas"] = {
98079,
446048,
},
["Fire Druid: Summon Hyjal Protector"] = {
98082,
},
["Flame Protection Rune Burst"] = {
98085,
},
["Boss Emote Kalecgos 01"] = {
98086,
98689,
},
["Portal temporal a Hyjal"] = {
98092,
},
["Destrucción vegetal"] = {
98103,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Aliento de Lylagar"] = {
98106,
98107,
98110,
98111,
},
["Summon Portal 01"] = {
98113,
},
["Invocar bellota"] = {
98114,
},
["Summon Portal 02"] = {
98116,
},
["Summon Portal 03"] = {
98117,
},
["Summon Portal 04"] = {
98118,
},
["Summon Portal 05"] = {
98119,
},
["Transformación de verminte crepuscular"] = {
98120,
},
["Arcane Explosion Visual (Large)"] = {
98122,
},
["Summon Wyrmkin Bunny 01"] = {
98127,
},
["Summon Wyrmkin Bunny 02"] = {
98128,
},
["Summon Wyrmkin Bunny 03"] = {
98129,
},
["Summon Wyrmkin Bunny 04"] = {
98130,
},
["Summon Wyrmkin Bunny 05"] = {
98131,
},
["Transformación de tejehechizos Crepuscular"] = {
98134,
},
["Invocar fragmento de Piroclasto"] = {
98135,
98136,
},
["Brecha de jabalina"] = {
98137,
98139,
99077,
99078,
99101,
99198,
},
["Haz crepuscular"] = {
98138,
105249,
105263,
107965,
110286,
434145,
},
["Boss Emote Kalecgos 02"] = {
98140,
98690,
},
["Canal suplicante"] = {
98141,
},
["Invocar a azotador de fuego"] = {
98144,
98212,
98220,
98298,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["Invocar elementales de roca"] = {
98146,
},
["Emergency Extraction Triggered Script"] = {
98152,
},
["Trampa de magma"] = {
98159,
98164,
98170,
98171,
98172,
98179,
282038,
284373,
284374,
},
["Wisp to Portal Pulse Aura"] = {
98161,
},
["Portal to Wisp Response"] = {
98162,
},
["Wyrmkin Pre-Beam Effect"] = {
98163,
},
["Twilight Beam - Left Front"] = {
98165,
},
["Twilight Beam - Right Front"] = {
98166,
},
["Twilight Beam - Rear"] = {
98167,
},
["Kalecgos Beam Impact"] = {
98173,
},
["Arcane Barrage Visual"] = {
98174,
},
["Erupción de trampa de magma"] = {
98175,
},
["Crear cubierta de ratas"] = {
98177,
},
["Crear rata"] = {
98178,
},
["Lanzar rata"] = {
98181,
128806,
148092,
411630,
411814,
},
["Invocar tronamagma"] = {
98182,
},
["Invocar deudo del fuego"] = {
98183,
},
["Invocar aura de deudo del fuego"] = {
98184,
},
["Olallama"] = {
98185,
98205,
98206,
98210,
100992,
},
["Portal Closed Credit"] = {
98186,
160712,
},
["Pequeña amenaza contra los fuegos fatuos de Hyjal"] = {
98187,
},
["Flor de tronamagma"] = {
98189,
},
["Dead Anim"] = {
98190,
},
["Polen de magmolia"] = {
98191,
},
["Portal Wisp Guardian Aura"] = {
98193,
},
["Twilight Bomb Cast Aura"] = {
98194,
},
["Boss Emote Twilight 01"] = {
98195,
},
["Orbe explotador Arcano"] = {
98196,
98199,
},
["Boss Emote Twilight 02"] = {
98197,
},
["Boss Emote Twilight 03"] = {
98198,
},
["Teletransportar a Tarecgosa"] = {
98200,
},
["Reverse Cast Invis Beam"] = {
98202,
98828,
102532,
102816,
102841,
104558,
105273,
105286,
108021,
108073,
110342,
110991,
111037,
},
["Transformación de Tarecgosa"] = {
98203,
98610,
},
["Oso de batalla Amani"] = {
98204,
},
["Tiene rata"] = {
98208,
},
["Summon Bomb Bunny"] = {
98209,
},
["Succión púrpura"] = {
98213,
},
["Purple Lightning Periodic"] = {
98215,
},
["Rata aterriza"] = {
98216,
},
["Invocar enredadera asfixiante"] = {
98217,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Barra de equilibrio"] = {
98226,
},
["Apartar arma de mano izquierda"] = {
98227,
},
["Bomb Pulse Visual"] = {
98230,
},
["Pulso de bomba"] = {
98231,
},
["Deflagración de cabeza"] = {
98233,
98235,
},
["Provocar al atacante más cercano"] = {
98234,
},
["Cebo de rata"] = {
98238,
},
["Frenesí sangriento"] = {
98239,
143440,
143442,
144067,
156093,
156094,
156100,
160227,
198388,
203961,
203962,
209037,
214789,
216282,
221796,
250556,
250557,
250558,
250559,
253194,
254901,
265069,
269093,
277592,
278901,
317672,
377965,
378739,
407412,
444055,
453919,
467769,
1248073,
1248074,
1255765,
1256272,
1260192,
1260193,
1264342,
1264343,
1265063,
1270875,
1295071,
1331311,
1331312,
},
["Deflagración de las Sombras"] = {
98240,
118756,
156280,
184234,
204961,
208257,
273086,
},
["Abalanzarse sobre rata"] = {
98241,
},
["Masticar rata"] = {
98242,
},
["Smothering Grasp: Ride Vehicle"] = {
98243,
},
["Agarre de extinción"] = {
98244,
98246,
},
["Concentración legendaria"] = {
98245,
},
["Sumersión de extinción"] = {
98248,
},
["Base de volcán"] = {
98250,
},
["Ride Vehicle (Bypass Immunities)"] = {
98251,
},
["Concentración épica"] = {
98252,
},
["Concentración extraordinaria"] = {
98253,
},
["Concentración insólita"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["El mal trago"] = {
98261,
},
["Tubo de lava"] = {
98265,
},
["Invocar lecho de muerte de Tarecgosa"] = {
98267,
},
["Hambre ardiente"] = {
98268,
98283,
98284,
99200,
196432,
364454,
},
["Inmolación de Tarecgosa"] = {
98271,
98425,
},
["Ataque de Tarecgosa"] = {
98273,
},
["Forzar forma alterada de huargen"] = {
98274,
},
["Pulso de Deflagración de bomba"] = {
98278,
},
["Poder Amani"] = {
98279,
98308,
},
["Llamada del raptor"] = {
98280,
98281,
},
["Desgarro pequeño"] = {
98282,
},
["Carrerilla corta"] = {
98292,
},
["Invocar gusano de magma subterráneo"] = {
98294,
},
["Burbujeo"] = {
98296,
298932,
298949,
298953,
420507,
},
["Invocar a Avrilla"] = {
98299,
},
["Voluntary Exit Aura"] = {
98301,
100227,
102495,
102817,
104547,
108017,
108072,
110359,
110997,
111052,
113739,
},
["Impacto de Camuflaje"] = {
98306,
98312,
},
["Línea de fuego"] = {
98315,
98316,
125391,
125392,
125399,
133606,
133607,
133609,
185886,
185897,
},
["Deflagración de cabeza: carne sangrienta"] = {
98328,
},
["Semilla de magma"] = {
98333,
98495,
98497,
98498,
98520,
100141,
},
["Has Quest Invis 13"] = {
98345,
},
["Pulse Quest Invis 13"] = {
98347,
},
["Remove See Quest Invis 13"] = {
98349,
},
["See Cub Sparkles"] = {
98350,
},
["Summon Attachment Point 1"] = {
98351,
},
["Remove See Quest Invis 14"] = {
98353,
},
["Pulse Quest Invis 14"] = {
98354,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Pulse Quest Invis 15"] = {
98362,
},
["Has Quest Invis 15"] = {
98363,
},
["Remove See Quest Invis 15"] = {
98364,
},
["Summon Attachment Point 2"] = {
98368,
},
["Tromba salvaje"] = {
98369,
98370,
98371,
100995,
100996,
},
["Invocar árbol revivido"] = {
98372,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Forma de escorpión"] = {
98379,
},
["Helado de huérfano"] = {
98381,
},
["¡Envuelto!"] = {
98384,
248883,
},
["Controlador de forma"] = {
98386,
},
["At One Phase Aura"] = {
98389,
},
["Clump Check"] = {
98399,
143430,
147126,
147130,
},
["Erupción de volcán"] = {
98400,
98402,
},
["Invocar sabueso calcinado"] = {
98401,
455476,
},
["Crecimiento de bellotas"] = {
98403,
},
["Elemental Ice Cream 1"] = {
98404,
},
["Cabeza aletazur cortada"] = {
98414,
},
["The Furnace: Summon Rappelling Bunny"] = {
98428,
},
["The Furnace: Rope Visual"] = {
98429,
},
["The Furnace: Force Rope Visual"] = {
98430,
},
["The Furnace: Cancel Rope Visual"] = {
98431,
},
["At One Initialize"] = {
98432,
},
["Generic Quest Invisibility Detection 16"] = {
98433,
},
["Esencia de dragón"] = {
98437,
},
["Esencia de Tarecgosa"] = {
98439,
100169,
},
["[DND] Generate Threat"] = {
98442,
},
["Ciclón ígneo"] = {
98443,
},
["Cuerno de beber vrykul"] = {
98444,
98569,
},
["Atrapado en ámbar"] = {
98445,
},
["Tambor de guerra embrujado"] = {
98447,
98556,
},
["Semillas abrasadoras"] = {
98450,
},
["Orbes ardientes"] = {
98451,
98565,
},
["Fuego volcánico"] = {
98462,
98463,
},
["Ácido ardiente"] = {
98471,
99647,
99934,
99974,
165669,
260021,
},
["Velocidad ardiente"] = {
98473,
99414,
},
["Guadaña de llamas"] = {
98474,
},
["Salto de llamas"] = {
98476,
98535,
101165,
101222,
},
["Sujeto con correa"] = {
98479,
103169,
111353,
111354,
261806,
},
["Summon Effect Vehicle"] = {
98480,
},
["Escudo: azul Arcano"] = {
98481,
},
["Destierro inicial"] = {
98482,
},
["Qualifying Aura"] = {
98486,
},
["Tarecgosa intro Triggered Script"] = {
98487,
},
["Volcán caliente"] = {
98493,
},
["Explosión meteórica"] = {
98508,
98529,
98817,
},
["Termómetro de Tholo"] = {
98511,
},
["How Hot: Northwestern Credit"] = {
98514,
},
["How Hot: Northeastern Credit"] = {
98515,
},
["How Hot: Central Credit"] = {
98516,
},
["Infierno de arrabio"] = {
98518,
134664,
147878,
147879,
147880,
147881,
151675,
151680,
151701,
151742,
151744,
151774,
263440,
270021,
346506,
},
["Capture Point Flag Visual - Alliance Controlled"] = {
98519,
},
["How Hot: Northwestern Pool Trigger Aura"] = {
98521,
},
["How Hot: Northeastern Pool Trigger Aura"] = {
98522,
},
["How Hot: Central Pool Trigger Aura"] = {
98523,
},
["Roca en derrumbe"] = {
98524,
127256,
},
["Alerta de meteorito"] = {
98525,
},
["Capture Point Flag Visual - Horde Controlled"] = {
98527,
},
["Caparazón de tortuga extinta"] = {
98533,
},
["Quemadura de meteorito"] = {
98534,
99071,
99073,
99076,
99083,
99133,
99146,
99566,
155158,
175396,
175811,
175814,
420219,
420220,
},
["Capture Point Flag Visual - Alliance Contested"] = {
98543,
},
["Invis Detection Swap"] = {
98544,
},
["Capture Point Flag Visual - Horde Contested"] = {
98545,
},
["Generic Quest Invisibility Detection 17"] = {
98546,
},
["Usar tambor de guerra embrujado"] = {
98547,
},
["Invocar chispa de Piroclasto"] = {
98552,
98553,
},
["Capture Point Flag Visual - Neutral"] = {
98554,
},
["Capture Point Flag - Neutral State"] = {
98555,
},
["Invocar fragmento de armadura"] = {
98557,
98558,
},
["Ámbar antiguo"] = {
98560,
},
["Alignment Initialize"] = {
98563,
},
["Generic Quest Invisibility Detection 18"] = {
98564,
},
["Cría de pterrordáctilo"] = {
98571,
98576,
98577,
98582,
262800,
262819,
265945,
},
["Orbe ardiente"] = {
98583,
98584,
},
["Figurilla vudú"] = {
98587,
98588,
},
["Invocar a Anren"] = {
98590,
},
["Muerte hacia atrás de elemental"] = {
98591,
},
["Recoger esencia de Ala Abisal"] = {
98592,
},
["Rabia infernal"] = {
98596,
1231256,
},
["Alignment Skybox Effect"] = {
98599,
},
["Lanzamiento de Kalecgos"] = {
98603,
},
["Clone Transform Prep"] = {
98604,
},
["Protegiendo a Thisalee"] = {
98613,
},
["Protegiendo a Tholo y a Anren"] = {
98614,
},
["Marcar ubicación"] = {
98616,
},
["Arrojar telaraña"] = {
98618,
},
["Alas de llamas"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Semilla abrasadora"] = {
98620,
},
["Aguijón de indeseadas"] = {
98628,
},
["Deflagración de plumas"] = {
98629,
},
["Impacto del aguijón de indeseadas"] = {
98633,
},
["Invocar disco de Tarecgosa"] = {
98634,
},
["Carry Fire Hawk Egg Cancel"] = {
98637,
},
["Huevo de halcón de fuego"] = {
98638,
},
["Charca de brasas"] = {
98639,
98658,
98659,
98714,
},
["Crecimiento periódico"] = {
98640,
},
["The Sanctuary Must Not Fall: Summon Controller"] = {
98644,
},
["The Sanctuary Must Not Fall: Summon Rhyolith"] = {
98645,
},
["Ping Demon Creator"] = {
98647,
},
["Periodic Ping"] = {
98648,
},
["Helen's Test Spell 2"] = {
98656,
},
["Boss Emote Arygos 03"] = {
98661,
},
["Enmendar druida"] = {
98662,
},
["Boss Emote Arygos 04"] = {
98663,
},
["Boss Emote Arygos 05"] = {
98664,
},
["Boss Emote Arygos 06"] = {
98665,
},
["Injured Druid of the Talon Credit"] = {
98666,
},
["Boss Emote Arygos 07"] = {
98667,
},
["Boss Emote Arygos 08"] = {
98668,
},
["Boss Emote Arygos 09"] = {
98669,
},
["Boss Emote Arygos 10"] = {
98670,
},
["Boss Emote Arygos 11"] = {
98671,
},
["Boss Emote Arygos 12"] = {
98672,
},
["Pezuñas de Malorne"] = {
98673,
98674,
},
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Huevo de halcón de fuego recuperado"] = {
98680,
},
["Caja gorjeante"] = {
98681,
},
["Summon Storm Crow Rescue Vehicle"] = {
98693,
},
["Boss Emote Kalecgos 04"] = {
98694,
},
["Boss Emote Kalecgos 05"] = {
98695,
},
["Boss Emote Kalecgos 06"] = {
98696,
},
["Boss Emote Kalecgos 07"] = {
98697,
},
["Boss Emote Kalecgos 08"] = {
98698,
},
["Forcecast Summon Storm Crow Rescue"] = {
98699,
},
["Reverse Cast Generic Invisible Beam (DEMON CREATOR)"] = {
98700,
},
["Machaque de Sulfuras"] = {
98703,
98706,
98708,
98710,
98713,
414864,
452156,
458248,
458249,
458743,
},
["Camera Beam Target"] = {
98704,
},
["Interrupt (PBTable)"] = {
98715,
},
["Caballito de mar subyugado"] = {
98718,
},
["Player Summon Moonbeams"] = {
98720,
},
["Summon Small Moonbeam 01"] = {
98721,
},
["Moonbeam Visual (small)"] = {
98722,
},
["FlySwimRun Anim"] = {
98723,
},
["Summon Small Moonbeam 02"] = {
98724,
},
["Forzar prole de halcón de fuego"] = {
98725,
},
["Loot Fire Hawk Hatchling Ping"] = {
98726,
},
["Guardián alado"] = {
98727,
},
["Summon Small Moonbeam 03"] = {
98729,
},
["Summon Small Moonbeam 04"] = {
98730,
},
["Summon Small Moonbeam 05"] = {
98731,
},
["Summon Small Moonbeam 06"] = {
98732,
},
["Summon Small Moonbeam 07"] = {
98735,
},
["Cachorro guardián"] = {
98736,
},
["Summon Rise Locale"] = {
98738,
},
["Summon Small Moonbeam 08"] = {
98739,
},
["Locket A: Summon Valstann"] = {
98741,
},
["Locket A: Summon Rajaxx"] = {
98742,
},
["See Quest Invis 29"] = {
98743,
100554,
115446,
128574,
},
["Locket B: Summon Leyara"] = {
98744,
},
["Locket B: Summon Fandral"] = {
98745,
},
["Locket B: Summon Istaria"] = {
98746,
},
["Locket C: Summon Leyara"] = {
98747,
},
["Locket C: Summon Fandral"] = {
98748,
},
["Reverse Cast Ride (First Available)"] = {
98749,
},
["Summon Large Moonbeam 02"] = {
98751,
},
["Locket A: Summon Controller"] = {
98752,
},
["Summon Large Moonbeam 03"] = {
98755,
},
["Trained Fire Hawk Flight Aura"] = {
98756,
101889,
},
["Invocar halcón de fuego adiestrado"] = {
98757,
},
["Summon Large Moonbeam 04"] = {
98758,
},
["Locket B: Summon Controller"] = {
98759,
},
["Locket C: Summon Controller"] = {
98760,
},
["Moonbeam Visual (Large)"] = {
98763,
},
["Summon Large Moonbeam 05"] = {
98772,
},
["Summon Large Moonbeam 06"] = {
98773,
},
["Summon Large Moonbeam 07"] = {
98774,
},
["Magullado hasta la muerte"] = {
98775,
},
["Summon Large Moonbeam 08"] = {
98776,
},
["Summon Large Moonbeam 09"] = {
98777,
},
["Summon Large Moonbeam 10"] = {
98778,
},
["Summon Large Moonbeam 11"] = {
98779,
},
["Summon Large Moonbeam 12"] = {
98780,
},
["Summon Large Moonbeam 13"] = {
98781,
},
["Cancelar huevo de halcón de fuego recuperado"] = {
98782,
},
["Summon Large Moonbeam 14"] = {
98783,
},
["Summon Large Moonbeam 15"] = {
98784,
},
["Summon Large Moonbeam 16"] = {
98785,
},
["Summon Large Moonbeam 17"] = {
98786,
},
["Summon Large Moonbeam 18"] = {
98787,
},
["Summon Large Moonbeam 19"] = {
98788,
},
["Summon Large Moonbeam 20"] = {
98789,
},
["Summon Large Moonbeam 21"] = {
98790,
},
["Summon Large Moonbeam 22"] = {
98791,
},
["Summon Large Moonbeam 23"] = {
98792,
},
["Pequeña amenaza contra los clamavientos"] = {
98793,
},
["Invocar asesino despiertallamas"] = {
98794,
},
["Summon Flamewaker Assassin AICast"] = {
98795,
},
["Summon Flamewaker Assassin AICast Periodic"] = {
98796,
},
["Summon Large Moonbeam 24"] = {
98797,
},
["Summon Small Moonbeam 09"] = {
98798,
},
["Summon Small Moonbeam 10"] = {
98799,
},
["Summon Small Moonbeam 11"] = {
98800,
},
["Summon Small Moonbeam 12"] = {
98801,
},
["Summon Small Moonbeam 13"] = {
98802,
},
["Summon Small Moonbeam 14"] = {
98803,
},
["Summon Small Moonbeam 15"] = {
98804,
},
["Summon Small Moonbeam 16"] = {
98805,
},
["Summon Small Moonbeam 17"] = {
98806,
},
["Summon Small Moonbeam 18"] = {
98807,
},
["Summon Small Moonbeam 19"] = {
98808,
},
["Summon Small Moonbeam 20"] = {
98809,
},
["Summon Small Moonbeam 21"] = {
98810,
},
["Summon Small Moonbeam 22"] = {
98811,
},
["Summon Small Moonbeam 23"] = {
98812,
},
["Summon Small Moonbeam 24"] = {
98813,
},
["Aspecto Kalecgos"] = {
98814,
},
["Boss Emote Arygos 13"] = {
98815,
},
["Puntería de tirador"] = {
98818,
},
["Alignment Completion"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Arco mortal"] = {
98822,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["Forma de cuervo de fuego"] = {
98827,
},
["Forma de druida de la Llama"] = {
98829,
},
["Cancelar tribuna"] = {
98830,
},
["Post-Alignment Phase Aura"] = {
98831,
},
["Disciplines Excluded Aura"] = {
98836,
},
["Pisadas ardientes"] = {
98837,
},
["Vincular elemental de fuego"] = {
98838,
98999,
99044,
269918,
},
["[DND] Scared"] = {
98841,
},
["Immune CC+Stun+Move"] = {
98844,
},
["Ronda de zángano"] = {
98845,
},
["Lanzador de telaraña"] = {
98847,
},
["Corcho de pesca de cristal"] = {
98849,
},
["Invocar escena de descenso"] = {
98850,
99095,
99437,
},
["Doble"] = {
98852,
98854,
98865,
98866,
168866,
195250,
219051,
},
["Lista negra del maestro del odio"] = {
98855,
},
["Trepador"] = {
98858,
},
["Visual de base"] = {
98860,
},
["Defensor del campamento rebelde - fallido"] = {
98862,
},
["Colardiente"] = {
98868,
98879,
98884,
98885,
428746,
},
["Invocar hilador"] = {
98872,
},
["Ola de lava"] = {
98873,
98928,
229313,
229327,
229328,
229396,
375492,
375501,
375535,
402822,
403543,
403556,
407961,
410821,
},
["Lava Wave (N)"] = {
98874,
},
["Lava Wave (E)"] = {
98875,
},
["Lava Wave (W)"] = {
98876,
},
["Invocar teniente"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["Vara magnética"] = {
98891,
},
["Marcador de muñeco de entrenamiento"] = {
98892,
},
["Lluvia de meteoritos"] = {
98897,
130848,
130849,
130850,
138042,
138045,
138107,
139248,
165864,
214553,
214560,
214561,
214564,
214565,
284408,
357271,
357274,
1264126,
1264128,
1264129,
1264130,
1288400,
1291767,
1291769,
1291770,
1291771,
},
["HMC Dummy Effect Self 2"] = {
98901,
},
["HMC Dummy Effect Self 3"] = {
98902,
},
["HMC Dummy Effect Self 4"] = {
98904,
},
["HMC Dummy Effect Self 5"] = {
98905,
},
["Humo de Fah Jarakk"] = {
98910,
},
["Hija de la llama"] = {
98912,
},
["HMC Dummy Effect Current Target 2"] = {
98915,
},
["HMC Dummy Effect Current Target 3"] = {
98916,
},
["HMC Dummy Effect Periodic Aura"] = {
98917,
133347,
133365,
133366,
},
["Carga magnética"] = {
98919,
399709,
399710,
399711,
399712,
399713,
},
["Generic Quest Invisibility Detection 19"] = {
98920,
},
["Anillo de castigador"] = {
98921,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Recoger a Valstann"] = {
98923,
},
["Cambiar manos"] = {
98925,
},
["Matar a Valstann"] = {
98926,
},
["Invis"] = {
98929,
137106,
137189,
152540,
186932,
248603,
328120,
1236599,
},
["Bengala de brasas"] = {
98934,
99859,
},
["Invocar a Malfurion Tempestira"] = {
98935,
},
["HMC Dummy Effect Passenger 1"] = {
98936,
},
["HMC Dummy Effect Passenger 2"] = {
98937,
},
["HMC Dummy Effect Vehicle Hierarchy 1"] = {
98938,
},
["Hallegosa Summon Disc"] = {
98939,
99094,
},
["Invocar a general Taldris Puestaluna"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Invocar disco de dragón"] = {
98943,
99098,
},
["Player Cast Disc Summon"] = {
98944,
99096,
},
["HMC Dummy Effect Vehicle Hierarchy 2"] = {
98945,
},
["Disc Summon Aura"] = {
98946,
},
["Erupción de púas de obsidiana"] = {
98947,
98974,
98984,
98986,
},
["Transformación de Halegosa"] = {
98948,
},
["Arremetida atizadora"] = {
98951,
98952,
98953,
99012,
},
["Succión azul"] = {
98954,
},
["Item - Death Knight T12 Blood 2P Bonus"] = {
98956,
},
["Item - Death Knight T12 Blood 4P Bonus"] = {
98966,
},
["Item - Death Knight T12 DPS 2P Bonus"] = {
98970,
},
["Runa humeante"] = {
98971,
99055,
},
["Devastación obsidiana"] = {
98973,
98979,
},
["Plataforma"] = {
98975,
230376,
232537,
},
["Tribuna del lamento de Leyara"] = {
98978,
},
["Invis Pre Visual"] = {
98983,
100153,
},
["Staff Empowerment Beam"] = {
98985,
},
["Invocar monstruosidad obsidiana"] = {
98987,
},
["Forcecast Summon Obsidian Monstrosity"] = {
98988,
},
["Phase Shift: Foothold Completion"] = {
98990,
},
["Foothold Completion Phase Timer"] = {
98991,
},
["Phase Shift: Foothold Completion + Extra"] = {
98992,
},
["Item - Death Knight T12 DPS 4P Bonus"] = {
98996,
},
["Despejar filamento de Telaceniza"] = {
98997,
},
["Tormento flamígero"] = {
99000,
},
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["Tarecgosa Embodiment Beam 00"] = {
99003,
},
["Alas"] = {
99004,
99005,
292875,
315502,
320816,
320818,
362973,
},
["Tarecgosa Embodiment Beam 01"] = {
99006,
},
["Corazón de fuego"] = {
99007,
126260,
408399,
408400,
408461,
460942,
},
["Tarecgosa Embodiment Beam 02"] = {
99008,
},
["Item - Druid T12 Feral 4P Bonus"] = {
99009,
},
["Tarecgosa Embodiment Beam 03"] = {
99010,
},
["Pantalla de humo"] = {
99011,
311743,
312715,
411614,
411623,
430709,
441640,
445872,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["Invocar a hijos"] = {
99014,
99050,
99051,
99054,
99056,
},
["Item - Druid T12 Restoration 4P Bonus"] = {
99015,
},
["Remove Foot Hold Completion Phase on Demon Creator"] = {
99016,
},
["Bind Fire Elemental Stalker Spell 1"] = {
99018,
},
["Item - Druid T12 Balance 2P Bonus"] = {
99019,
},
["Invocar a Gwen"] = {
99022,
},
["Invocar a Broll"] = {
99023,
},
["Invocar a Thassarian"] = {
99024,
192281,
192282,
192283,
222219,
},
["Pulso de Tarecgosa"] = {
99025,
},
["Igneosemilla"] = {
99026,
},
["Invocar a Keeshan"] = {
99027,
274917,
},
["Invocar a Rotadiente"] = {
99028,
},
["Invocar a Fargo"] = {
99030,
},
["Start Foothold Completion Event"] = {
99031,
},
["Invocar a Brower"] = {
99032,
},
["Tarecgosa's Pulse Aura 00"] = {
99033,
},
["Tarecgosa's Pulse Aura 01"] = {
99034,
},
["Antárbol ardiente"] = {
99035,
},
["Tarecgosa's Pulse 01"] = {
99036,
},
["Brillo de vara magnética"] = {
99037,
},
["Llama"] = {
99039,
99042,
99043,
281978,
430939,
431041,
431089,
431091,
431093,
431100,
431101,
431102,
431109,
431220,
431222,
431224,
431226,
431228,
431230,
431232,
431320,
431340,
431341,
431441,
431477,
432779,
472824,
},
["Animar magma"] = {
99045,
100406,
100407,
100588,
269917,
},
["Bind Fire Elemental Stalker Spell 2"] = {
99046,
},
["Bind Fire Elemental Stalker Spell 3"] = {
99047,
},
["Devastación humeante"] = {
99048,
99052,
},
["Item - Druid T12 Balance 4P Bonus"] = {
99049,
},
["Item - Hunter T12 2P Bonus"] = {
99057,
},
["Item - Hunter T12 4P Bonus"] = {
99059,
},
["Item - Mage T12 2P Bonus"] = {
99061,
},
["Item - Mage T12 4P Bonus"] = {
99064,
},
["Aura de guardián de Malfurion"] = {
99066,
},
["Item - Paladin T12 Holy 2P Bonus"] = {
99067,
},
["Aura de runa"] = {
99068,
},
["Fuegos del cielo"] = {
99069,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["Llamas de rectitud"] = {
99075,
258917,
273140,
},
["Llama chisporroteante"] = {
99088,
99089,
114474,
203949,
393308,
},
["Égida llameante"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Llamas del fiel"] = {
99092,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Desactivar Arremetida atizadora"] = {
99102,
},
["Invocar globo verde"] = {
99104,
},
["Cosmetic Javelin"] = {
99106,
},
["Canción oscura"] = {
99107,
},
["Canción escalofriante"] = {
99108,
},
["Canción tranquila"] = {
99109,
},
["Globo verde de huérfano"] = {
99110,
},
["Item - Paladin T12 Retribution 4P Bonus"] = {
99116,
},
["Señal de globo verde a huérfano"] = {
99120,
},
["[DND] 4.1 - ZG Evet - Cat Hunter - Abandon Quest"] = {
99121,
},
["Ametrallamiento humeante"] = {
99122,
99124,
99141,
},
["Emboscada calcinante"] = {
99127,
},
["Fuego divino"] = {
99131,
99132,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Llama cauterizante"] = {
99136,
99152,
99153,
102129,
166727,
374251,
405068,
405098,
414575,
414576,
414577,
},
["Ametrallar conejito"] = {
99140,
},
["Crepúsculo retorcido"] = {
99142,
99483,
99502,
},
["Cuerda de globo"] = {
99143,
},
["Item - Priest T12 Shadow 2P Bonus"] = {
99154,
},
["Item - Priest T12 Shadow 4P Bonus"] = {
99157,
},
["Llamas oscuras"] = {
99158,
},
["Invocar globo amarillo"] = {
99159,
},
["Globo amarillo de huérfano"] = {
99160,
},
["Señal de globo amarillo a huérfano"] = {
99161,
},
["Invocar globo de la Horda"] = {
99162,
},
["Globo de la Horda de huérfano"] = {
99163,
},
["Señal de globo de la Horda a huérfano"] = {
99164,
},
["Invocar globo de la Alianza"] = {
99165,
},
["Globo de la Alianza de huérfano"] = {
99166,
},
["Señal de globo de la Alianza a huérfano"] = {
99167,
},
["Heridas ardientes"] = {
99173,
182115,
182180,
184013,
184014,
184015,
184016,
314802,
423376,
},
["Item - Rogue T12 2P Bonus"] = {
99174,
},
["Item - Rogue T12 4P Bonus"] = {
99175,
},
["Convalecencia de los vientos"] = {
99176,
99177,
99178,
99179,
101854,
},
["Invocar convalecencia de los vientos"] = {
99183,
99184,
},
["Visual de árbol quemado"] = {
99185,
},
["Futuro que arde"] = {
99186,
},
["Devastación ígnea"] = {
99187,
},
["Maestro de llamas"] = {
99188,
},
["Marea de llamas"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["Presencia de Tarecgosa"] = {
99197,
},
["Ritual de la llama"] = {
99199,
99208,
},
["Summon Enabler"] = {
99201,
},
["Domesticar las llamas"] = {
99202,
},
["100% de reducción de amenaza"] = {
99203,
282723,
},
["Item - Shaman T12 Elemental 2P Bonus"] = {
99204,
},
["Item - Shaman T12 Elemental 4P Bonus"] = {
99206,
},
["Item - Shaman T12 Enhancement 2P Bonus"] = {
99209,
},
["Fuego tormentoso"] = {
99212,
},
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["Meteorito fundido"] = {
99215,
99274,
99553,
99554,
100055,
100059,
102109,
102110,
105020,
105021,
105022,
105338,
108832,
110278,
261587,
},
["Engulfing Flames Near Visual"] = {
99216,
422191,
},
["Engulfing Flames Middle Visual"] = {
99217,
},
["Engulfing Flames Far Visual"] = {
99218,
},
["Item - Warlock T12 2P Bonus"] = {
99220,
},
["Diablillo ígneo"] = {
99221,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Item - Warlock T12 4P Bonus"] = {
99229,
},
["Item - Warrior T12 DPS 2P Bonus"] = {
99234,
},
["Ataque ígneo"] = {
99237,
},
["Item - Warrior T12 DPS 4P Bonus"] = {
99238,
},
["Item - Warrior T12 Protection 2P Bonus"] = {
99239,
},
["Entrar en combustión"] = {
99240,
},
["Item - Warrior T12 Protection 4P Bonus"] = {
99242,
},
["Druida de las llamas"] = {
99244,
99245,
99246,
},
["Stealing Credit"] = {
99249,
},
["Fulgor de gloria"] = {
99252,
146038,
146039,
153926,
167629,
167630,
177354,
373972,
373973,
373974,
373975,
373976,
373977,
385528,
459453,
459469,
459472,
459475,
459586,
460633,
466040,
466042,
467230,
472030,
474193,
1219245,
1248723,
1253416,
1269224,
1269225,
1271943,
1283787,
1316486,
1316487,
1327684,
1327689,
1327693,
1327702,
1327742,
1327748,
1327749,
},
["Atormentado"] = {
99257,
99489,
130131,
212178,
246115,
291576,
312502,
339901,
350123,
350649,
353429,
356598,
473598,
473752,
473758,
473763,
473764,
473946,
473947,
474466,
1217784,
},
["Fragmentos de tormento"] = {
99259,
99260,
},
["Ola de tormento"] = {
99261,
1271743,
},
["Chispa vital"] = {
99262,
394552,
443176,
443177,
},
["Llama vital"] = {
99263,
1262659,
1263408,
},
["Roca fundida"] = {
99265,
99275,
99602,
99603,
175566,
175567,
252731,
252733,
252734,
315978,
315983,
315984,
315985,
332879,
372107,
372108,
372110,
372810,
372811,
372819,
372832,
384472,
384829,
401748,
401753,
401766,
402380,
402429,
402432,
402433,
402434,
402435,
402436,
402438,
402439,
402440,
402441,
402442,
402445,
402446,
402447,
402448,
402449,
1306272,
},
["Rotura meteórica"] = {
99266,
},
["Meteorito candente"] = {
99267,
99268,
99269,
99279,
99317,
100277,
100278,
100911,
},
["Veneno volátil"] = {
99276,
99278,
99280,
412333,
1282288,
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["Desaparición de tiburón"] = {
99285,
},
["Ofrecer pasteles de arroz bendito"] = {
99290,
},
["Fueguira"] = {
99292,
388107,
390192,
390197,
428361,
428362,
428363,
428364,
},
["Misil extra de Impacto de meteorito"] = {
99293,
},
["Alimentar gusano de seda"] = {
99294,
},
["Vinculación Arcana"] = {
99295,
},
["Alliance Sub Door Teleport"] = {
99299,
},
["Horde Sub Door Teleport"] = {
99300,
},
["Transformación de meteorito candente"] = {
99301,
},
["Destrozar puerta"] = {
99302,
313978,
314003,
326288,
326292,
},
["Ofrecer costillas"] = {
99307,
},
["Cocinar costillas"] = {
99309,
},
["Machacar arroz"] = {
99314,
},
["Cebo de gusano de cadáver"] = {
99315,
},
["AOE Ping"] = {
99320,
99344,
},
["Aura de aire de Thrall"] = {
99324,
101161,
},
["Time for Slime: Create Slime Mold Cover"] = {
99325,
},
["Cargas de Llama cauterizante"] = {
99326,
},
["Fire Worm Cosmetic"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["Lluvia de tósigo"] = {
99333,
},
["Filetear siluro gigante"] = {
99334,
},
["Recoger bebé pulpo"] = {
99339,
99340,
},
["Cancelar elekk de Kessel"] = {
99341,
},
["Hojas de Baloroc"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["Hoja de inferno"] = {
99350,
},
["Golpe de inferno"] = {
99351,
143962,
162322,
174509,
174510,
174511,
269072,
},
["Hoja exterminadora"] = {
99352,
},
["Golpe exterminador"] = {
99353,
309858,
360561,
360562,
360565,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["Escargot A Go-Go: Create Snail Cover"] = {
99356,
},
["Escargot A Go-Go: Create Snail"] = {
99357,
},
["Elemental Bonds (Uldum): Power Bar"] = {
99358,
},
["Saciada"] = {
99359,
176850,
390872,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["Hambrienta"] = {
99361,
338351,
},
["Rabieta"] = {
99362,
103953,
103955,
155221,
155222,
155520,
162275,
185733,
185734,
195388,
195392,
195394,
241590,
241591,
241592,
248330,
260333,
260334,
281936,
281940,
328910,
328929,
355432,
1214254,
1225227,
1259020,
1276165,
},
["Summon Rise Locale 2"] = {
99366,
},
["Lava Worm Trigger Spell"] = {
99367,
},
["Alma incendiaria"] = {
99369,
},
["Elemental Bonds (Uldum): Summon Whirling Vortex"] = {
99377,
},
["Giro lento"] = {
99380,
},
["General Trigger 1 on Platform"] = {
99382,
},
["Visual de ciclón doble"] = {
99385,
},
["Eliminar cebo de gusano de cadáver"] = {
99387,
},
["Objetivo de Impronta"] = {
99388,
100358,
},
["Impronta"] = {
99389,
99390,
100359,
100360,
},
["Esencia del Vuelo Azul"] = {
99391,
214653,
},
["Restauración crepuscular"] = {
99392,
329414,
339545,
339546,
339547,
1266580,
},
["Explosión ardiente"] = {
99400,
136925,
204757,
221308,
229083,
247901,
247908,
258714,
288221,
288393,
289469,
465028,
467571,
467572,
472178,
1309651,
},
["Erupción de hielo"] = {
99407,
99408,
},
["Tósigo parasitario"] = {
99411,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Pesca de cangrejo de río"] = {
99424,
},
["Crayfish Ride Aura"] = {
99425,
},
["Nube incendiaria"] = {
99426,
99427,
},
["Exponer quijahierro joven"] = {
99429,
},
["Alimentar a Quejidos"] = {
99431,
},
["Consunción"] = {
99432,
100399,
100412,
},
["Esencia del Vuelo Verde"] = {
99433,
},
["Fisherman's Hat State"] = {
99434,
},
["Cebo de Grimnur"] = {
99435,
},
["Cancelar Cebo de Grimnur"] = {
99436,
},
["Filetear cavernoso ciego"] = {
99438,
},
["Manoplas de elementium eternas"] = {
99440,
},
["Guanteletes de llamas sagrados"] = {
99441,
},
["Guantes de fuego de dragón"] = {
99443,
},
["Guantes de llamas despiadadas"] = {
99445,
},
["Garras del mal"] = {
99446,
},
["Guantes de la luna celestiales"] = {
99447,
},
["Mandiletes de realidad alterada"] = {
99448,
},
["Mitones infernales de Don Tayo"] = {
99449,
},
["Cancelar Pesca de cangrejo de río"] = {
99451,
99466,
},
["Botas de guerra de señores poderosos"] = {
99452,
},
["Botas reflejadas"] = {
99453,
},
["Botas de elementium forjadas con ascuas"] = {
99454,
},
["Escarpes de escamas terráneos"] = {
99455,
},
["Borceguíes de fuego sofocado"] = {
99456,
},
["Botines del oficio"] = {
99457,
},
["Pisadas etéreas"] = {
99458,
},
["Botos del sueño sin fin"] = {
99459,
},
["Botas de la llama negra"] = {
99460,
},
["Poder llameante"] = {
99461,
99462,
100532,
100636,
},
["Salpicadura hirviente"] = {
99463,
},
["Muda"] = {
99464,
99465,
99504,
100836,
100839,
},
["[DND] Poisoned Adventurer Sparkles"] = {
99467,
},
["Mod Aura Vision - Quest Zone Specific 1"] = {
99468,
},
["Remove Mod Aura Vision - Quest Zone Specific 1"] = {
99470,
},
["Craving Crayfish: Create Stonebull Crayfish Cover"] = {
99471,
},
["Craving Crayfish: Create Stonebull Crayfish"] = {
99473,
},
["Crear cebomática gnómica"] = {
99474,
},
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["El beso de la viuda"] = {
99476,
99506,
},
["Ofrecer raciones"] = {
99479,
},
["Dormir (prioridad superior)"] = {
99480,
},
["Portal de regreso"] = {
99481,
99482,
},
["Looping Stand Anim Kit, Variant 3"] = {
99484,
102428,
},
["Looping Stand Anim Kit, Variant 4"] = {
99485,
102427,
},
["Recoger pollo"] = {
99486,
99487,
},
["Nexus Phase Shift"] = {
99488,
},
["Haz de Escarcha"] = {
99490,
170520,
191555,
},
["Entrega de cerveza"] = {
99491,
},
["Cancelar Entrega de cerveza"] = {
99492,
},
["Cancel Beer Delivery (targeted)"] = {
99493,
},
["Haz de las Sombras"] = {
99494,
173202,
173203,
173205,
173314,
186781,
},
["Brillo"] = {
99495,
},
["Invocar acechador de haz"] = {
99499,
99501,
220654,
},
["Abrir piña de Mulgore"] = {
99500,
},
["Levantar lava"] = {
99503,
},
["Molten Feather Cosmetic"] = {
99507,
},
["Lanzar rana"] = {
99508,
332533,
332537,
346389,
},
["Simular presencia de la Alianza"] = {
99511,
},
["Hornear pan de especias de Mulgore"] = {
99512,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["Moler maíz"] = {
99514,
},
["Cuenta atrás"] = {
99515,
99516,
99517,
99518,
99519,
133933,
},
["Recoger patatas perfectas"] = {
99520,
},
["Seleccionar especias sabrosas"] = {
99521,
},
["Buscar pescado fresco"] = {
99522,
},
["Buscar ave fresca"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["Invocación de Poder llameante"] = {
99528,
},
["Invocar nube incendiaria"] = {
99529,
},
["Capa de pellejo sañoso"] = {
99535,
},
["Capa de pelaje sañoso"] = {
99536,
},
["Manteo de seda de ascuas sañosa"] = {
99537,
},
["Invocar chorro de lava"] = {
99538,
},
["Anillo de zafiros sañosos"] = {
99539,
},
["Sortija de ambarinas sañosas"] = {
99540,
},
["Sello de rubíes sañosos"] = {
99541,
},
["Collar de zafiros sañosos"] = {
99542,
},
["Colgante de ambarinas sañosas"] = {
99543,
},
["Gargantilla de rubíes sañosos"] = {
99544,
},
["Transformación de iniciado de garfas llameantes"] = {
99550,
100350,
},
["Invocar chorros de lava"] = {
99555,
},
["Portal de druidas"] = {
99556,
99664,
},
["Teletransporte a las Tierras de Fuego"] = {
99557,
100056,
100508,
},
["Impacto meteórico"] = {
99558,
},
["Prisión crepuscular"] = {
99561,
},
["Cosmetic Fire Portal"] = {
99564,
},
["Aura de prevención de Poder llameante"] = {
99565,
},
["Efecto de creación de orbe intemporal"] = {
99577,
},
["Prole Cenarion"] = {
99578,
},
["Descarga de arrabio"] = {
99579,
},
["Magma vomitado"] = {
99583,
99584,
},
["Semilla de llamas"] = {
99587,
99588,
99589,
222101,
222102,
422333,
422426,
423261,
423302,
424504,
424505,
424507,
424665,
424978,
425403,
430582,
430584,
},
["Permiso"] = {
99594,
306614,
306671,
306674,
},
["Alysrazor Anim Replacement Set"] = {
99595,
},
["Atracción ígnea"] = {
99598,
99599,
99614,
},
["Invocar elementales de fuego"] = {
99600,
99601,
225168,
225170,
225176,
225177,
},
["Alysrazor Anim Test Spell"] = {
99604,
},
["Salva de arrabio"] = {
99611,
},
["Reflejo de la Luna"] = {
99619,
},
["Abatir fénix"] = {
99620,
99738,
},
["Lanzalimañas de Cierrasílex"] = {
99621,
99623,
100587,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Vistas de ardilla"] = {
99624,
},
["Haz de orbe intemporal"] = {
99627,
101026,
},
["Aura de agua de Thrall"] = {
99628,
},
["Salto temerario"] = {
99629,
99633,
99646,
107526,
130188,
130189,
469646,
469773,
472052,
472053,
472054,
472081,
1253270,
1283244,
1283247,
1296448,
},
["Efecto de impacto de orbe intemporal"] = {
99632,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Elemental Bonds (Vashj'ir): Summon Controller"] = {
99635,
},
["Elemental Bonds (Vashj'ir): Power Bar"] = {
99642,
105113,
105274,
},
["Timeless Eye Invisibility Detection 15"] = {
99645,
},
["Llamas reactivas"] = {
99649,
99650,
},
["Tajasesos"] = {
99652,
},
["Hoja de hechizo de elementium magistral"] = {
99653,
},
["Martillo de elementium forjado con luz"] = {
99654,
},
["Trasquiladora con filo de elementium"] = {
99655,
},
["Resguardo contra hechizos de pirium"] = {
99656,
},
["Guardiana irrompible"] = {
99657,
},
["Hojamuerte de elementium magistral"] = {
99658,
},
["Silla de champiñón"] = {
99659,
},
["Cosechador del cazador de brujas"] = {
99660,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["Teletransporte al Brote de las Tierras de Fuego"] = {
99662,
},
["Osito de Hyjal"] = {
99663,
101673,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["Azotador carmesí"] = {
99668,
},
["Teletransporte de Tarecgosa"] = {
99670,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Teletransportarse de vuelta al Horno"] = {
99673,
},
["Volver al Horno"] = {
99674,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event B)"] = {
99675,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event B)"] = {
99676,
},
["Elemental Bonds (Vashj'ir): Summon Male Orc Kid (Event C)"] = {
99677,
},
["Elemental Bonds (Vashj'ir): Summon Female Orc Kid (Event C)"] = {
99678,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event C)"] = {
99679,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event C)"] = {
99680,
},
["Martillo maldito"] = {
99681,
},
["Elemental Bonds (Vashj'ir): Summon Doomhammer (Event A)"] = {
99682,
},
["Elemental Bonds (Vashj'ir): Camera Channel"] = {
99683,
},
["Mareas turbias"] = {
99688,
286680,
},
["Rescatar a Aggra"] = {
99689,
},
["Hora de la cena"] = {
99693,
99694,
335105,
347399,
},
["See Kurdran in Kirthaven [Internal Only]"] = {
99696,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event D)"] = {
99697,
},
["Elemental Bonds (Vashj'ir) - Dream State"] = {
99698,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event D)"] = {
99701,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Event D)"] = {
99703,
},
["¡Póstrate ante la llama!"] = {
99705,
},
["Magia suelta"] = {
99709,
99941,
},
["Portal a Gelidar"] = {
99710,
},
["Sésil"] = {
99716,
237939,
},
["Invocar prole voraz"] = {
99723,
100363,
},
["Brincar"] = {
99724,
99726,
275564,
287804,
355450,
415845,
415846,
437116,
438678,
438680,
},
["Semillas de llamas"] = {
99727,
99728,
99729,
},
["Llamada de Mylune"] = {
99732,
100155,
},
["Blazing Broodmother Cosmetic"] = {
99734,
},
["Canalizar objeto de las Tierras de Fuego"] = {
99750,
},
["Ritual de llamas"] = {
99751,
99759,
208873,
316087,
316090,
316092,
427974,
427984,
443727,
443734,
443775,
443824,
443825,
443901,
},
["Llamas del Halcón de Fuego"] = {
99752,
99762,
99802,
99804,
},
["Sacudida llameante"] = {
99756,
99757,
},
["Hombre de mimbre pequeño"] = {
99767,
},
["Boss Emote Tarecgosa 04"] = {
99774,
},
["Vórtice ígneo"] = {
99793,
99794,
},
["Llama de Fandral"] = {
99795,
99796,
},
["Camera Switch"] = {
99799,
},
["Player Trophy Initialize"] = {
99805,
99869,
},
["Marcar a Tarecgosa"] = {
99806,
99874,
},
["Llama de hechizo"] = {
99807,
99809,
134234,
134235,
},
["Tenazas de llamas"] = {
99811,
99812,
100768,
100769,
},
["Destruir clones"] = {
99815,
99873,
},
["Tornado ígneo"] = {
99816,
99817,
},
["Lluvia de llamas"] = {
99818,
100154,
149386,
149387,
149389,
149396,
153617,
393569,
393588,
393593,
399690,
},
["Reflujo mágico"] = {
99819,
},
["Llamada de Mylune: invocar criatura"] = {
99820,
},
["Demasiado caliente para mi gusto"] = {
99821,
409873,
},
["Desgarrar extremidad"] = {
99832,
},
["Lanzar trampa de prisión de cristal"] = {
99836,
},
["Efecto de trampa de prisión de cristal"] = {
99837,
},
["Lanzar trampa de inmolación"] = {
99839,
},
["Ruptura de magma"] = {
99840,
99841,
99842,
100003,
373328,
373329,
373330,
373331,
373415,
373416,
374156,
376326,
376327,
},
["Garra llameante"] = {
99843,
99844,
398397,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["Desde las turbias profundidades"] = {
99866,
},
["Anillo de fuego de lava"] = {
99870,
},
["Mecha"] = {
99875,
140896,
228795,
228820,
228821,
1264332,
1264335,
},
["Filamento de Telaceniza"] = {
99879,
},
["Invocar a Alexstrasza"] = {
99880,
399759,
},
["Invocar a Nozdormu"] = {
99883,
},
["Llama distante"] = {
99899,
},
["Summon Whole Cast And Phase Shift"] = {
99900,
108994,
109918,
},
["Zero Power + Zero Regen"] = {
99905,
118357,
},
["¡Quítamela!"] = {
99906,
99909,
},
["Beso carmesí"] = {
99910,
99911,
},
["Caparazón irrompible"] = {
99913,
},
["Lanzamiento de tronco"] = {
99915,
193346,
203689,
400788,
400796,
},
["Prender elemental"] = {
99916,
},
["Llama abrasadora"] = {
99917,
99918,
169741,
169742,
442186,
},
["Alysrazor lleno de energía"] = {
99920,
},
["Prendido"] = {
99922,
},
["Transformación de tallagarras de garfas llameantes"] = {
99923,
},
["Eliminar transformación de garfas llameantes"] = {
99924,
},
["Máximo poder"] = {
99925,
207972,
207973,
207974,
207975,
207976,
207977,
},
["Morder la manzana"] = {
99926,
},
["[DND] Dousing Agent - Quest Credit"] = {
99930,
},
["Cancelar aura de Alas de llamas"] = {
99932,
},
["Molten Feather Aura Multi-Cancel"] = {
99933,
},
["Hendedura dentada"] = {
99936,
99937,
280569,
},
["Impacto de tronco"] = {
99938,
193347,
203688,
},
["Requemar"] = {
99939,
99940,
99942,
},
["Ruptura de suelo"] = {
99944,
},
["Ensañamiento facial"] = {
99945,
99947,
99948,
100129,
},
["Puerta de las Sombras"] = {
99946,
99953,
},
["Invocar puerta de las Sombras"] = {
99949,
99950,
},
["Cancel Shadow Gate Debuffs"] = {
99954,
},
["Elemental Bonds (Deepholm): Summon Controller"] = {
99955,
},
["Elemental Bonds (Deepholm): Power Bar"] = {
99961,
},
["Eclosión de huevo Telaceniza"] = {
99967,
},
["Traje de calabacino"] = {
99976,
},
["Arruinador"] = {
99982,
246793,
246798,
246833,
246840,
255617,
},
["Aura de control de llama aterradora"] = {
100695,
100696,
100823,
100905,
100906,
100965,
100966,
},
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Tenazas algo calientes"] = {
99984,
99987,
},
["Trampolín"] = {
99985,
},
["Objetivo de lanza"] = {
99988,
},
["Ráfaga volátil"] = {
99990,
287564,
290043,
334161,
341198,
345680,
377759,
1215156,
1215193,
},
["Inyección aviesa"] = {
99991,
},
["Telaraña de ceniza"] = {
99992,
99994,
100017,
},
["Sangre ígnea"] = {
99993,
137976,
},
["Prevención de Telaraña de ceniza"] = {
99995,
},
["Aura humeante"] = {
99997,
},
["Fuego terrenal"] = {
99998,
100040,
},
["Elemental Bonds (Deepholm): Thrall Explosion"] = {
100004,
},
["Visual de lanza"] = {
100005,
},
["Elemental Bonds (Deepholm): Thrall Explosion 2"] = {
100006,
},
["Invocar arañitas Telaceniza"] = {
100009,
},
["Adoptar a un cachorro"] = {
100018,
},
["Adoptar a 10 cachorros"] = {
100019,
},
["Mordisquito"] = {
100020,
},
["Alysrazor Berzerk Aura"] = {
100021,
},
["Alysrazor Berzerk Aura 2"] = {
100022,
},
["Cancelar Impronta"] = {
100023,
100362,
},
["Vete a buscar la lanza"] = {
100026,
},
["Cuchilla de Alysra"] = {
100029,
100038,
},
["Test Spell"] = {
100037,
162734,
164003,
182100,
198406,
291861,
292994,
317743,
342465,
1219080,
},
["Generic Quest Invisibility Detection 22"] = {
100044,
},
["Boss Emote Tarecgosa Death"] = {
100045,
},
["Seda de telaraña ígnea"] = {
100048,
},
["Invocar arruinador"] = {
100053,
100054,
},
["Puerta de telarañas"] = {
100062,
},
["Devoción demente"] = {
100064,
},
["Hyjal Bear Cub Bounce Effect"] = {
100067,
},
["Tromba de arrabio"] = {
100069,
100070,
100071,
100072,
100073,
100074,
100075,
121181,
121182,
138651,
150474,
150475,
150682,
166817,
166818,
166820,
166821,
167053,
457503,
457525,
457526,
457562,
},
["Guantazo a la izquierda"] = {
100076,
100090,
},
["Guantazo a la derecha"] = {
100078,
100091,
},
["Capón en la cabeza"] = {
100080,
100089,
},
["Hacer cosquillas"] = {
100082,
100092,
},
["Rechazo a la derecha"] = {
100084,
},
["Rechazo a la izquierda"] = {
100085,
},
["Rechazo adelante"] = {
100086,
},
["Rechazo atrás"] = {
100087,
462804,
},
["Generic Dummy Cast"] = {
100088,
},
["¡Enciéndelo!"] = {
100093,
},
["Ignexplosión"] = {
100094,
101223,
},
["Tromba ignoclasta"] = {
100095,
},
["Invocar prole incandescente"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["Bola de Fuego magnética de Ricket"] = {
100100,
},
["Atormentado por la llama"] = {
100102,
100247,
},
["Tajo furioso"] = {
100130,
187342,
202539,
221170,
231824,
},
["Tormento ígneo"] = {
100136,
100797,
100799,
100802,
},
["Aggro a creador demoníaco"] = {
100142,
135995,
},
["Llama intensa"] = {
100144,
100150,
},
["Raíces incandescentes"] = {
100146,
100555,
100556,
100559,
},
["Llamada de Mylune: invocar mariposas"] = {
100148,
},
["Llamada de Mylune: invocar conejitos"] = {
100149,
},
["Llamada de Mylune: invocar ciervo"] = {
100151,
},
["Bendición de la Madre Pétrea"] = {
100152,
},
["Pisotón abrasador"] = {
100156,
205828,
205829,
},
["Poder de arrabio"] = {
100157,
100158,
},
["Tarecgosa Whisper 00"] = {
100159,
},
["Tormento ardiente"] = {
100165,
100166,
136071,
136072,
136073,
136074,
326792,
326796,
},
["Cautela"] = {
100167,
172662,
172705,
193448,
354061,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["Mundo en llamas"] = {
100171,
203280,
422061,
422172,
422185,
422187,
422188,
422189,
422190,
422192,
422193,
422232,
422234,
422242,
422243,
422495,
457441,
457586,
464411,
464412,
464413,
464414,
467394,
},
["Despertar de llamas"] = {
100191,
},
["Forma de tauren"] = {
100200,
},
["Invocar inferno espeluznante"] = {
100220,
},
["Infierno espeluznante"] = {
100221,
100222,
100223,
100237,
},
["Creeping Inferno Master Aura"] = {
100224,
},
["Senda de la tierra"] = {
100225,
},
["Elemental Bonds (Deepholm): Summon Path of Earth Vehicle"] = {
100226,
},
["Salto de druida de la Llama"] = {
100228,
},
["Legendary Portal Cosmetic"] = {
100233,
},
["Flame Druid Jump Cat Transform"] = {
100234,
},
["Flame Druid Jump Cat Transform Cancel"] = {
100235,
},
["Cancelar forma"] = {
100236,
},
["Vulnerabilidad de Trampa de magma"] = {
100238,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Cambio de forma"] = {
100242,
100937,
182519,
228545,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Branch of Nordrassil Boss Cosmetic"] = {
100255,
},
["Torrente de fuego"] = {
100262,
100264,
100267,
1265992,
},
["Remolino de caparazón"] = {
100263,
100273,
126820,
126821,
139178,
139182,
147427,
147429,
147570,
147571,
147590,
147591,
202291,
202292,
250212,
250213,
394701,
394707,
424744,
424746,
427189,
427190,
454375,
454377,
1291759,
1291777,
1291916,
1291917,
1291918,
1291919,
1296061,
1296062,
1296070,
},
["Fundir"] = {
100265,
155223,
155224,
155225,
372538,
393995,
1221530,
1231857,
1232472,
1232750,
},
["Legendary Dummy Cast"] = {
100266,
},
["Teletransportar a la Brecha Abisal"] = {
100268,
},
["Defensor bendito de Nordrassil"] = {
100274,
100275,
100276,
100298,
100325,
},
["Aura de Animado"] = {
100309,
},
["Transformar (Malfurion)"] = {
100310,
},
["Transformar (Hamuul)"] = {
100311,
},
["Sumersión de piernas"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["Sombrero de mago mágico"] = {
100320,
},
["Chistera elegante"] = {
100321,
337535,
},
["Animado"] = {
100322,
155665,
176234,
333723,
},
["Fijación de arrabio"] = {
100324,
},
["Branch of Nordrassil Win Cosmetic"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Familiar felino"] = {
100330,
},
["Manos de brillo"] = {
100331,
145496,
},
["Corcel de guerra sañoso"] = {
100332,
},
["Lobo de guerra sañoso"] = {
100333,
},
["Igneous Depths Area Credit"] = {
100334,
},
["Interact With Rune 7"] = {
100338,
},
["Interact With Rune 8"] = {
100339,
},
["Activate Spawner"] = {
100341,
},
["Sacar al Señor del Fuego"] = {
100342,
100344,
100345,
},
["Canción festiva"] = {
100343,
100348,
},
["Sanación de piernas"] = {
100346,
},
["Cancelar defensor bendito de Nordrassil"] = {
100347,
},
["Suprimir regeneración instantánea"] = {
100364,
},
["Comida generosa"] = {
100365,
100374,
100376,
100379,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["Bebida generosa"] = {
100367,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion B"] = {
100369,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion C"] = {
100370,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion D"] = {
100371,
},
["Vincular remolino elemental de fuego"] = {
100380,
},
["Invocar Poza de la Luna"] = {
100393,
100612,
100622,
100623,
100638,
},
["[DND] Summon Gift"] = {
100396,
},
["[DND] Burning"] = {
100397,
100398,
432508,
434060,
},
["Añadir jugadores a lista negra"] = {
100400,
100401,
140744,
},
["Bendición de la Poza de la Luna"] = {
100403,
},
["[DND] Fireball"] = {
100404,
100405,
},
["Estabilizado"] = {
100410,
},
["Elemental Bonds (Firelands): Air Beam"] = {
100417,
},
["Elemental Bonds (Firelands): Water Beam"] = {
100419,
},
["Elemental Bonds (Firelands): Earth Beam"] = {
100421,
},
["Elemental Bonds (Firelands): Fire Beam 4"] = {
100422,
},
["Motivación ardiente"] = {
100423,
1277776,
1277797,
1279157,
},
["Elemental Bonds (Firelands): Fire Beam 3"] = {
100428,
},
["Elemental Bonds (Firelands): Fire Beam 2"] = {
100429,
},
["Elemental Bonds (Firelands): Fire Beam 1"] = {
100430,
},
["Surco flamígero"] = {
100431,
},
["Elemental Bonds (Firelands): Summon Controller"] = {
100432,
},
["Elemental Bonds (Firelands): Power Bar"] = {
100439,
},
["Wounded Defender Healed Aura"] = {
100444,
},
["Elemental Bonds (Firelands): Air Totem Arrow"] = {
100448,
},
["Sulfuras"] = {
100455,
100456,
},
["Acción disciplinaria"] = {
100457,
1256562,
1256631,
},
["Agro al más cercano"] = {
100462,
},
["Enfoque de piroconcha mate"] = {
100463,
},
["Enfoque de riolita mate"] = {
100464,
},
["Enfoque de quitina mate"] = {
100465,
},
["Enfoque de piedra ígnea mate"] = {
100466,
},
["Elemental Bonds (Firelands): Water Totem Arrow"] = {
100469,
},
["Elemental Bonds (Firelands): Earth Totem Arrow"] = {
100470,
},
["Elemental Bonds (Firelands): Fire Totem Arrow"] = {
100471,
},
["Activar Extensión de Escarcha"] = {
100472,
},
["Colocar enfoque de riolita mate"] = {
100475,
},
["Invocar Extensión de Escarcha"] = {
100476,
},
["Transformación: enfoque de riolita cargada"] = {
100477,
},
["Extensión de Escarcha"] = {
100478,
100479,
100503,
100567,
},
["Aura de fuego de Thrall"] = {
100480,
},
["Enfoque de riolita cargada"] = {
100481,
},
["Elemental Bonds (Firelands): Summon Thrall (Air)"] = {
100482,
},
["Elemental Bonds (Firelands): Summon Thrall (Water)"] = {
100485,
},
["Elemental Bonds (Firelands): Summon Thrall (Earth)"] = {
100486,
},
["Elemental Bonds (Firelands): Summon Thrall (Fire)"] = {
100487,
},
["Colocar enfoque de piedra ígnea mate"] = {
100488,
},
["Colocar enfoque de quitina mate"] = {
100489,
},
["Semilla de Malfurion"] = {
100490,
},
["Colocar enfoque de piroconcha mate"] = {
100491,
},
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["Esplendor de la Naturaleza"] = {
100494,
320668,
},
["Bengala de magma"] = {
100495,
},
["Transformación: enfoque de piedra ígnea cargada"] = {
100496,
},
["Transformación: enfoque de piroconcha cargada"] = {
100497,
},
["Transformación: enfoque de quitina cargada"] = {
100498,
},
["Enfoque de piedra ígnea cargada"] = {
100499,
},
["Enfoque de piroconcha cargada"] = {
100500,
},
["Enfoque de quitina cargada"] = {
100501,
},
["Invocar araña siniestra"] = {
100504,
100624,
100760,
100788,
},
["Ofrenda de Malfurion"] = {
100507,
},
["Teletransporte a Uldum"] = {
100509,
},
["Invocar semilla del Árbol Centinela"] = {
100510,
},
["Invisibilidad de araña 1"] = {
100512,
},
["Piroestallido"] = {
100515,
156937,
},
["Crear fragmento de piedra ígnea"] = {
100518,
},
["Crear fragmento de piroconcha"] = {
100519,
},
["Crear fragmento de quitina"] = {
100520,
},
["Teletransporte a Hyjal"] = {
100523,
243908,
},
["Golpes abrasadores"] = {
100525,
232114,
335487,
},
["Herida virulenta"] = {
100526,
},
["Furioso"] = {
100527,
103846,
131910,
288015,
358265,
1266326,
},
["Abrir portal de fuego"] = {
100528,
101067,
101068,
101069,
},
["Fencing the Goods Credit"] = {
100529,
},
["Invocar a druida de la Garfa"] = {
100530,
},
["Invocar a Señor del Cielo Omnuron"] = {
100533,
},
["Invocar a Thisalee Cuervo"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["Invocar a Saynna Corretormenta"] = {
100540,
},
["Invocar a celadores"] = {
100545,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Sacrificio a la llama"] = {
100557,
100558,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["Eliminar Raíces incandescentes"] = {
100561,
},
["Cosmetic NPC Death Effect"] = {
100564,
},
["Transformación de Fandral"] = {
100565,
},
["Escoba de familiar felino"] = {
100568,
368797,
},
["Aliento de brebaje bilioso"] = {
100569,
193581,
},
["Alysrazor Start Spell"] = {
100570,
},
["Invocar a Tallosaúco"] = {
100571,
},
["Invocar a anciano protector de Hyjal"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Mini Tarecgosa"] = {
100576,
},
["Crédito de compra"] = {
100578,
},
["Cosmetic Earthquake"] = {
100582,
},
["Cartera de escriba real"] = {
100583,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
},
["Bolsa de gemas de seda lujosa"] = {
100585,
},
["Bolsa de minero con triple refuerzo"] = {
100586,
},
["Elemental Bonds (Firelands): Thrall Fire Wisp Aura"] = {
100589,
},
["Elemental Bonds (Firelands): Thrall Air Wisp Aura"] = {
100590,
},
["Elemental Bonds (Firelands): Thrall Water Wisp Aura"] = {
100591,
},
["Elemental Bonds (Firelands): Thrall Earth Wisp Aura"] = {
100592,
},
["Beber poción de protección"] = {
100597,
},
["Estado de Entorpecer"] = {
100600,
},
["Invocar a Ricket"] = {
100601,
297553,
},
["Invocar cohete de Ricket"] = {
100602,
},
["Colocación de la semilla centinela"] = {
100603,
},
["Potenciar a Sulfuras"] = {
100604,
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
},
["Cohete de Ricket"] = {
100607,
},
["Furnace Fire B"] = {
100608,
},
["Furnace Fire C"] = {
100610,
},
["Invisibilidad de araña 2"] = {
100617,
},
["Ver invisibilidad de araña 1"] = {
100618,
},
["Ver invisibilidad de araña 2"] = {
100619,
},
["Invocar globo de niño"] = {
100625,
100670,
},
["Sulfuras potenciado"] = {
100628,
},
["Invocar a Tenaron Tormentagarre"] = {
100629,
},
["Llamas de Sulfuras"] = {
100630,
},
["Spider Trail State"] = {
100632,
},
["Invocar Pozas de la Luna"] = {
100637,
100639,
},
["Llama aplastante"] = {
100641,
100659,
},
["Invocar Raíces atrapadoras"] = {
100644,
},
["Raíces atrapadoras"] = {
100645,
100646,
100647,
100653,
},
["Línea de lava"] = {
100650,
},
["Frenesí hambriento"] = {
100655,
100656,
117891,
117892,
140608,
151934,
151935,
162418,
162424,
166627,
196501,
196524,
220733,
220735,
},
["Explosión de semilla"] = {
100660,
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Llamar lanza"] = {
100663,
},
["Call the Flock: Call Visual"] = {
100665,
},
["Invocar vacío desatado"] = {
100668,
100789,
101379,
},
["Deflagración del Vacío"] = {
100669,
100790,
101380,
253930,
1306968,
},
["Ritual de Anson"] = {
100671,
},
["Llama aterradora"] = {
100673,
100675,
100679,
100691,
100692,
100876,
100941,
1254643,
},
["Entrega de caja embrujada"] = {
100674,
},
["See QZS 8"] = {
100676,
},
["Forma de gárgola"] = {
100677,
},
["Cajón espeluznante"] = {
100684,
},
["La llamada de los Altonato"] = {
100686,
100862,
100867,
102581,
},
["Perforadora de impacto extremo"] = {
100687,
},
["Forma de vástago"] = {
100694,
244979,
},
["Inyección parasitaria"] = {
100700,
166891,
},
["Invocar estirpes Telaceniza"] = {
100701,
},
["Elemental Bonds (Uldum): Thrall Lightning Explosion"] = {
100705,
},
["Weapon Pickup Credit"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Fire Hawk Smoke Cosmetic"] = {
100712,
},
["Inundación"] = {
100713,
100757,
107791,
107792,
107796,
107797,
126371,
136881,
137087,
137088,
200075,
200076,
378411,
378413,
393115,
407925,
456262,
1293792,
1294778,
1294880,
1294921,
},
["Conducto de magma"] = {
100728,
100732,
},
["Lanzamiento defensivo"] = {
100742,
},
["Aura de indomabilidad"] = {
100743,
100779,
},
["[DND] Summon Target"] = {
100747,
},
["Launch Starting Quest"] = {
100750,
},
["[DND] Despawn Target"] = {
100762,
},
["Flechas contagiadas"] = {
100763,
101401,
101547,
101549,
101552,
101567,
101581,
103171,
},
["Libranza de honor de Gilneas"] = {
100764,
},
["Libranza de honor Pantoque"] = {
100765,
},
["Cancelar aura de Inundación"] = {
100771,
},
["Coleccionista de trofeos"] = {
100775,
},
["Trofeo de oso pardo"] = {
100776,
},
["Géiser de magma"] = {
100777,
100820,
100858,
100861,
},
["¡Libera a los canes!"] = {
100778,
},
["Palma del tigre"] = {
100780,
110650,
120911,
130782,
165132,
203859,
209178,
212151,
242685,
282249,
283768,
331433,
346602,
458588,
1251114,
},
["Elemental Bonds (Firelands): Strip Aggra Vision"] = {
100783,
},
["Patada oscura"] = {
100784,
109080,
110651,
118166,
119071,
127733,
128631,
129112,
129113,
130783,
164394,
165146,
178338,
205523,
212143,
228649,
242688,
261916,
282263,
283770,
317496,
322517,
326474,
458589,
},
["Aura de susurro maestro"] = {
100785,
},
["Whisper Timer Aura"] = {
100786,
},
["Ritual de Edgar"] = {
100792,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["Viento purificador"] = {
100816,
100818,
100819,
},
["Golpe impetuoso"] = {
100821,
},
["El Juramento"] = {
100825,
},
["Aguantar"] = {
100843,
},
["Estoico"] = {
100844,
},
["Golpe preciso"] = {
100849,
164323,
},
["Invocar doble especialista"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Rugido de Kalecgos"] = {
100863,
},
["Golpe vinculante"] = {
100864,
},
["Golpe cosmético"] = {
100870,
100871,
},
["Aura de susurro maestro II"] = {
100873,
},
["Whisper Timer Aura II"] = {
100874,
},
["Alignment Completion Aura"] = {
100886,
},
["Invocar necrófago N"] = {
100894,
},
["Reducción de daño de meteorito candente"] = {
100904,
},
["Meteorito candente activado"] = {
100910,
},
["Invocar necrófago NE"] = {
100917,
},
["Invocar necrófago NW"] = {
100918,
},
["Invocar necrófago E"] = {
100919,
},
["Invocar necrófago W"] = {
100920,
},
["Invocar necrófago S"] = {
100921,
},
["Relámpago de Sanath"] = {
100922,
},
["Invocar necrófago SE"] = {
100923,
},
["Invocar necrófago SW"] = {
100924,
},
["Furia desatada"] = {
100931,
190642,
1240025,
1240027,
1286905,
1295004,
},
["Zul'Aman 4.x Bear Mount Achievement"] = {
100938,
},
["Invocar a Malfurion (forma de cuervo)"] = {
100939,
},
["Ataque de cajón espeluznante"] = {
100945,
},
["Creepy Crate Find Target"] = {
100946,
},
["Pasivo de cajón espeluznante"] = {
100947,
},
["Agarrón de cajón espeluznante"] = {
100948,
},
["Agarre de cajón"] = {
100949,
100950,
},
["8º aniversario de WoW"] = {
100951,
},
["Malfurion Transform Aura"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["Escudo de relámpagos mejorado"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["Poni cervecero"] = {
100959,
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["Bellota"] = {
100964,
388485,
},
["Piñones"] = {
100970,
},
["Cascanueces"] = {
100972,
223564,
},
["Nut-Crack Aura"] = {
100973,
},
["Llama desatada"] = {
100974,
101312,
101313,
101314,
101324,
134611,
134621,
134628,
137991,
139111,
139112,
139138,
139140,
190785,
190786,
254329,
1292321,
1292322,
1292323,
1292325,
},
["Olas de añoranza"] = {
100980,
},
["Invocar fuente"] = {
100988,
},
["Dolor de corazón"] = {
100993,
},
["Despejar Tromba salvaje"] = {
101003,
},
["[DND] Target Indicator - Quick Shot"] = {
101010,
},
["Meteor Cosmetic"] = {
101011,
},
["¡Bonus de Disparo presuroso!"] = {
101012,
},
["Humo curvado"] = {
101013,
116362,
},
["Transformación ígnea"] = {
101014,
101064,
101065,
},
["Invocar vórtice"] = {
101020,
208554,
},
["Meteor Smash Birth"] = {
101028,
},
["Apertura de portal legendario"] = {
101029,
},
["Molten Visual"] = {
101032,
},
["Trigger Bridge Cinematic"] = {
101034,
},
["Trigger Bridge Visual 1"] = {
101035,
},
["Trigger Bridge Visual 2"] = {
101036,
},
["Impacto de haz boreal"] = {
101037,
},
["Fusión de bastón de orbe"] = {
101053,
},
["Interactuando"] = {
101054,
180999,
189245,
293048,
403481,
1286677,
},
["Ver bastón"] = {
101055,
},
["Cólera de Tarecgosa"] = {
101056,
101085,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["Leer sentado"] = {
101059,
},
["Lanzar bastón"] = {
101060,
101061,
},
["Furiallama"] = {
101070,
163273,
},
["Llamas meteóricas"] = {
101071,
101072,
},
["Invocar a extraño misterioso"] = {
101074,
},
["Invocar a lacayo 1"] = {
101075,
},
["Invocar a lacayo 2"] = {
101076,
},
["Invocar a lacayo 3"] = {
101077,
},
["Llamas de aviso"] = {
101078,
},
["Invocar a todos los malos"] = {
101079,
},
["Meteor Smash Birth - Lackey"] = {
101080,
},
["Invocar a Leyara"] = {
101081,
},
["Meteor Smash Birth - Leyara"] = {
101084,
101481,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["Sombras inmovilizadoras"] = {
101087,
101116,
},
["Capa de lava"] = {
101088,
},
["Emote State - Dance"] = {
101090,
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
1233951,
},
["Teletransporte a las Tierras de Fuego deshabilitado"] = {
101094,
},
["Tarecgosa Legendary Aura"] = {
101105,
},
["Determinación tenaz"] = {
101111,
},
["Aura de Erraceniza"] = {
101112,
},
["Emocionado"] = {
101114,
},
["Eructo Lengua de ceniza"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Destello de duda"] = {
101119,
},
["Eructo de Rociamagma"] = {
101121,
},
["Fire Druid: Abandon"] = {
101122,
},
["Corazón de Ragnaros"] = {
101125,
101126,
101127,
101252,
101253,
101254,
},
["[PH]"] = {
101131,
1252873,
1252878,
1252881,
1253094,
1257684,
1257943,
1282629,
},
["Desarmar a jugador"] = {
101132,
},
["Elemental Bonds (Intro): Summon Thrall (Air)"] = {
101141,
},
["Elemental Bonds (Intro): Summon Thrall (Water)"] = {
101145,
},
["Elemental Bonds (Intro): Summon Thrall (Earth)"] = {
101147,
},
["Elemental Bonds (Intro): Summon Thrall (Fire)"] = {
101148,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Semillas de duda"] = {
101152,
},
["Flame Druid Teleport Away"] = {
101153,
},
["Whisper Timer Aura FINAL"] = {
101154,
},
["Velo de agua salpicada"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["Arma de Runa flamante"] = {
101162,
},
["General Trigger 221 to Self"] = {
101163,
},
["Canalización de Aggra"] = {
101180,
101652,
101654,
101656,
},
["Escudo ígneo"] = {
101183,
},
["Guardapelo de Leyara"] = {
101184,
101185,
101186,
},
["Aura de Istaria"] = {
101187,
},
["Force Player to Cue Aggra's Line"] = {
101190,
},
["Invocar bullidor"] = {
101194,
},
["See Thrall - Elemental Bonds Kickoff"] = {
101196,
},
["See Aggra - Elemental Bonds Kickoff"] = {
101197,
},
["Fijar creador demoníaco"] = {
101199,
130357,
444706,
},
["Reiniciar portal"] = {
101211,
},
["Aturdir + celeridad"] = {
101224,
},
["Golpe de Deth"] = {
101226,
},
["Deth metal"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["Voluntad de arrabio"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["Menguar"] = {
101259,
},
["¡A la zona de escala!"] = {
101260,
103582,
},
["¡Bienvenido a la Feria!"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
},
["Draco Crepuscular de Gladiador sañoso"] = {
101282,
},
["The Sanctuary Must Not Fall: Malorne Beam"] = {
101284,
},
["[DND] Root for Toy"] = {
101297,
},
["[DND] Darkmoon Dismount Check Aura"] = {
101300,
},
["[DND] Darkmoon Dismount"] = {
101301,
101308,
102169,
102170,
},
["Magmatoxina"] = {
101302,
},
["See Alysra - Before She's Killed"] = {
101311,
},
["Doble empuñadura (Activo)"] = {
101315,
},
["Salto de carga"] = {
101319,
},
["Descarga de Fuego candente"] = {
101325,
},
["Crecimiento caótico"] = {
101328,
101329,
170871,
170998,
170999,
171000,
171002,
171005,
171006,
296914,
304280,
},
["Nube sulfúrica"] = {
101331,
101575,
},
["Hojas de Escarcha"] = {
101337,
101338,
101339,
},
["Presa asfixiante"] = {
101340,
},
["Salvador de mascota de Venganza de espíritu"] = {
101349,
},
["Tranquilizándose"] = {
101357,
101512,
143484,
219090,
},
["Flag Quest"] = {
101358,
175287,
175293,
175296,
175299,
175306,
175313,
175344,
175346,
175350,
184971,
187081,
189764,
266317,
267099,
268254,
273167,
275710,
305258,
},
["Battle Pet Control Frames"] = {
101373,
},
["Estrangulado"] = {
101385,
265277,
408556,
408777,
412051,
463278,
},
["Carga piroclástica"] = {
101395,
},
["Humo reponedor"] = {
101399,
},
["Señal para eliminar globo"] = {
101402,
},
["Frenesí ardiente"] = {
101405,
422779,
},
["Venganza de Colmillosauro"] = {
101406,
101407,
},
["Barra de pluma de arrabio"] = {
101410,
},
["Disparo profano"] = {
101411,
},
["Redes abrasadoras"] = {
101413,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Detect Quest Invis 4"] = {
101419,
},
["Tahet encarcelado"] = {
101422,
},
["Kaliri brillante"] = {
101424,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Soltar objetivo"] = {
101438,
427732,
},
["Meteor Smash Birth - Druid of the Flame"] = {
101480,
},
["Llamas de ascendencia"] = {
101482,
},
["Estado ígneo"] = {
101486,
},
["Maestro de la tela"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["Presencia tóxica"] = {
101491,
},
["Invocar agua salpicada"] = {
101492,
},
["Pez globo morado"] = {
101493,
},
["Invocar a Alysrazor"] = {
101494,
},
["Summon Splashing Waters Visual"] = {
101495,
},
["Aura de Deth'sesperación"] = {
101497,
},
["Estrella marina arrojadiza"] = {
101498,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["Crear estrella marina arrojadiza"] = {
101500,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["El códice de Xerrath"] = {
101508,
},
["Golpes cargados"] = {
101515,
387861,
},
["Bola de Fuego magnética"] = {
101518,
},
["Cerrando el portal"] = {
101526,
374408,
419128,
},
["Escudo de fuego fatuo"] = {
101529,
},
["Disable Stalker Search"] = {
101540,
},
["Garfa de fuego de Alysrazor"] = {
101542,
},
["Patada del dragón volador"] = {
101545,
115057,
118590,
119500,
120816,
123586,
127806,
127807,
131980,
131985,
206799,
229522,
344487,
373231,
397156,
397163,
397678,
397679,
397680,
397681,
397682,
397683,
397684,
397685,
397686,
},
["Patada giratoria de la grulla"] = {
101546,
107270,
114687,
116433,
117401,
117402,
118592,
118593,
119018,
119019,
125799,
125800,
127729,
127730,
128632,
129002,
129003,
129697,
130150,
130151,
130767,
130768,
131122,
131168,
131616,
131617,
138710,
138711,
148730,
148731,
162758,
162759,
178342,
207552,
207554,
211382,
212141,
212142,
241546,
282316,
282331,
283772,
283777,
291249,
291532,
322700,
322729,
330901,
330903,
343730,
458578,
458579,
1250997,
1250999,
},
["Socorro oscuro"] = {
101568,
178819,
222863,
},
["Repeler y derribar"] = {
101569,
106061,
},
["Meteor Smash Birth - Prophet of the Flame"] = {
101570,
},
["Pirueta"] = {
101571,
},
["Zancaorillas presto"] = {
101573,
},
["Disfrutando de una fresquita"] = {
101582,
392894,
},
["Prophet of the Flame Transform 01"] = {
101583,
},
["Transformación de Baleroc"] = {
101584,
},
["Trampolín MII"] = {
101586,
},
["Bengala del Núcleo"] = {
101588,
101616,
101628,
101927,
101944,
},
["Bengalas arriba"] = {
101589,
203282,
},
["Retroceder en el tiempo"] = {
101590,
101591,
213220,
},
["Instantánea temporal"] = {
101592,
101593,
},
["Tótem de Baine"] = {
101594,
},
["Armadura para piernas de pellejo de draco"] = {
101598,
101599,
},
["Lanzar tótem"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
},
["¡Porrazo!"] = {
101604,
102022,
},
["Prophet of the Flame Transform 02"] = {
101605,
105417,
},
["Diablurky"] = {
101606,
},
["Magmaw Invis"] = {
101608,
},
["¡Golpea al gnoll!"] = {
101612,
110230,
},
["Aura de misión legendaria"] = {
101617,
},
["Baine Visuals"] = {
101624,
},
["Rajametales"] = {
101630,
},
["Garra espiritual"] = {
101631,
136675,
},
["Luz de luna violenta"] = {
101632,
},
["Explode Small"] = {
101640,
},
["Efigie de Tarecgosa"] = {
101641,
407555,
},
["Trascendencia"] = {
101643,
108868,
282016,
282017,
282018,
282023,
282042,
282044,
287563,
292475,
434767,
434782,
},
["Update Bind Post-Sacrifices"] = {
101644,
},
["Explode Big"] = {
101655,
},
["Esfera de la cámara Arcana"] = {
101667,
},
["Llamando a la caravana"] = {
101668,
132286,
},
["Preocupación"] = {
101678,
},
["Porrazo erróneo"] = {
101679,
},
["Golpe incierto"] = {
101680,
122009,
},
["Invocar torbellino"] = {
101681,
128464,
132670,
},
["Lanzando duda"] = {
101682,
},
["Producto de la añoranza"] = {
101686,
},
["Lanzar roca grande"] = {
101688,
},
["Lanzar roca enorme"] = {
101689,
},
["Perdiendo la paciencia"] = {
101691,
},
["Niebla del tiempo"] = {
101694,
},
["Lanzamiento de anillo"] = {
101695,
101696,
101697,
101698,
101699,
101700,
101734,
101736,
101737,
101738,
101807,
102058,
102431,
109765,
181457,
181458,
181467,
200866,
200889,
200892,
226340,
},
["Mono de la Luna Negra"] = {
101733,
},
["Iolita de Infralar rígida"] = {
101735,
},
["Iolita de Infralar tormentosa"] = {
101740,
},
["Iolita de Infralar chispeante"] = {
101741,
},
["Iolita de Infralar sólida"] = {
101742,
},
["Peridoto élfico brumoso"] = {
101743,
},
["Peridoto élfico penetrante"] = {
101744,
},
["Peridoto élfico de relámpagos"] = {
101745,
},
["Peridoto élfico de sensei"] = {
101746,
},
["Peridoto élfico imbuido"] = {
101747,
},
["Peridoto élfico zen"] = {
101748,
},
["Peridoto élfico equilibrado"] = {
101749,
},
["Peridoto élfico intenso"] = {
101750,
},
["Peridoto élfico turbio"] = {
101751,
},
["Peridoto élfico radiante"] = {
101752,
},
["Peridoto élfico destrozado"] = {
101753,
},
["Peridoto élfico energizado"] = {
101754,
},
["Peridoto élfico dentado"] = {
101755,
},
["Peridoto élfico regio"] = {
101756,
},
["Peridoto élfico fuerte"] = {
101757,
},
["Peridoto élfico liviano"] = {
101758,
},
["Peridoto élfico enjundioso"] = {
101759,
},
["Peridoto élfico resistente"] = {
101760,
},
["Coral de lava mortal"] = {
101761,
},
["Coral de lava artesano"] = {
101762,
},
["Coral de lava pujante"] = {
101763,
},
["Coral de lava con inscripciones"] = {
101764,
},
["Coral de lava pulido"] = {
101765,
},
["Coral de lava resuelto"] = {
101766,
},
["Coral de lava incondicional"] = {
101767,
},
["Coral de lava de Campeón"] = {
101768,
},
["Coral de lava diestro"] = {
101769,
},
["Coral de lava maligno"] = {
101770,
},
["Coral de lava temerario"] = {
101771,
},
["Coral de lava fiero"] = {
101772,
},
["Coral de lava adepto"] = {
101773,
},
["Coral de lava cortante"] = {
101774,
},
["Coral de lava sagaz"] = {
101775,
},
["Coral de lava refinado"] = {
101776,
},
["Coral de lava habilidoso"] = {
101777,
},
["Coral de lava luciente"] = {
101778,
},
["Coral de lava tenue"] = {
101779,
},
["Coral de lava empecinado"] = {
101780,
},
["Coral de lava espléndido"] = {
101781,
},
["Coral de lava rutilante"] = {
101782,
},
["Espinela de sombras destellante"] = {
101783,
},
["Espinela de sombras de precisión"] = {
101784,
},
["Espinela de sombras velada"] = {
101785,
},
["Espinela de sombras reprensiva"] = {
101786,
},
["Espinela de sombras con grabados"] = {
101787,
},
["Espinela de sombras misteriosa"] = {
101788,
},
["Espinela de sombras purificada"] = {
101789,
},
["Espinela de sombras cambiante"] = {
101790,
},
["Espinela de sombras de guardián"] = {
101791,
},
["Espinela de sombras intemporal"] = {
101792,
},
["Espinela de sombras del defensor"] = {
101793,
},
["Espinela de sombras soberana"] = {
101794,
},
["Granate de la reina delicado"] = {
101795,
},
["Granate de la reina preciso"] = {
101796,
},
["Granate de la reina luminoso"] = {
101797,
},
["Granate de la reina ostentoso"] = {
101798,
},
["Granate de la reina llamativo"] = {
101799,
},
["Piedraluz lisa"] = {
101800,
},
["Piedraluz sutil"] = {
101801,
},
["Piedraluz rápida"] = {
101802,
},
["Piedraluz fracturada"] = {
101803,
},
["Piedraluz mística"] = {
101804,
},
["Tomo de descubrimiento"] = {
101805,
},
["Ground Slam Cosmetic"] = {
101806,
},
["Ring Toss Gossip"] = {
101808,
},
["Gastar marca"] = {
101814,
},
["¡LAVA!"] = {
101818,
},
["Draco Crepuscular de Gladiador implacable"] = {
101821,
},
["Perjudicar todas las resistencias"] = {
101822,
},
["¡Porrazo! Enraizar"] = {
101829,
},
["Aspect Phase Spell"] = {
101830,
},
["Recoger rana rolliza"] = {
101832,
101833,
},
["Hacha de arrabio"] = {
101834,
101836,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Reparar tonque dañado"] = {
101838,
},
["En sombras"] = {
101841,
},
["Luz lunar"] = {
101842,
101946,
343028,
},
["Crear herradura"] = {
101845,
},
["Herrar a Peque"] = {
101847,
},
["Portal Kill"] = {
101856,
},
["Portal Kill Effect"] = {
101857,
},
["Quitar viejas herraduras de Peque"] = {
101858,
},
["Encoger corazón"] = {
101860,
101873,
426643,
},
["Moler hierbas exóticas"] = {
101863,
},
["Inscribir fortuna de Sayge"] = {
101868,
},
["¡Tirador de primera!"] = {
101871,
267022,
},
["Crear premio de la Luna Negra"] = {
101874,
},
["Canción final de Leyara"] = {
101875,
101876,
},
["Fallar disparo"] = {
101877,
},
["Sanar a feriante herido"] = {
101883,
},
["Música de visión de Anachronos"] = {
101884,
},
["Machaque abominable"] = {
101885,
101886,
},
["Música de introducción de Tarecgosa"] = {
101887,
},
["Patada en la cara"] = {
101888,
158563,
158665,
199645,
306399,
433539,
1270770,
},
["Fire Hawk Bombing Run Song"] = {
101890,
},
["Lamento de los muertos"] = {
101891,
192651,
200663,
201686,
224171,
},
["EoE Scene Music"] = {
101892,
},
["Despejar aura espantosa"] = {
101895,
},
["Foothold Assault Song"] = {
101896,
101897,
},
["Colisión de nieve"] = {
101907,
219493,
219497,
219520,
387683,
},
["Explosión de geist"] = {
101908,
},
["Invocar muñeco de nieve extraño"] = {
101909,
},
["Lanzar muñeco de nieve extraño"] = {
101910,
},
["Invocar árbol del Festival de Invierno"] = {
101911,
},
["Throw Winter Veil Tree Targeting"] = {
101912,
},
["Glowing Eyes Stalker Visual"] = {
101913,
},
["Música de salida de emergencia"] = {
101914,
},
["Throw Strange Snowman Targeting"] = {
101915,
},
["Alignment Music 01"] = {
101917,
},
["Lanzamiento de geist"] = {
101919,
},
["Pantalones del ensalmador del mundo"] = {
101920,
},
["Ataduras de temblor de lava"] = {
101921,
},
["Envoltura onírica de la Luz"] = {
101922,
},
["Brazales de poder invicto"] = {
101923,
},
["Ataduras de pirium de maldad purificada"] = {
101924,
},
["Ataduras de destructor imparable"] = {
101925,
},
["Fundamentos de coraje"] = {
101928,
},
["Brazales de redentor de almas"] = {
101929,
},
["Music 02 Aura"] = {
101930,
},
["Brazales de fuerza destructiva"] = {
101931,
},
["Muñequeras con protección de titanes"] = {
101932,
},
["Leotardos de campeón de la naturaleza"] = {
101933,
},
["Leotardos Muertescama"] = {
101934,
},
["Leotardos Filosombra"] = {
101935,
},
["Leotardos terrestres jironados"] = {
101936,
},
["Brazales de serenidad fluida"] = {
101937,
},
["Lanzar árbol del Festival de Invierno"] = {
101938,
},
["Guardamuñecas Muertescama del trueno"] = {
101939,
},
["Guardamuñecas Filosombra"] = {
101940,
},
["Brazales del cazador-asesino"] = {
101941,
},
["Throw Strange Snowman Trigger"] = {
101942,
},
["Throw Winter Veil Tree Trigger"] = {
101945,
},
["Alignment Music 03"] = {
101947,
},
["Legend Music 01"] = {
101949,
},
["Generic Camera Channeling Beam - Same Summoner"] = {
101975,
},
["Bengala inestable"] = {
101980,
},
["Bomba de distorsión"] = {
101983,
101984,
102516,
102652,
},
["Globo de la Alianza"] = {
101986,
},
["Mezclar cava de baya lunar"] = {
101988,
},
["Globo de la Horda"] = {
101989,
260462,
},
["Gossip Create Rifle"] = {
101990,
101991,
},
["Levantar estandarte de la Luna Negra"] = {
101992,
},
["Crear estandarte de la Luna Negra"] = {
101993,
},
["¡Porrazo! Invocar aura"] = {
101994,
},
["¡Porrazo! Invocar portador de gnoll"] = {
101995,
},
["Gnoll Aura - Okay to Hit"] = {
101996,
},
["Invocar estandarte de la Luna Negra"] = {
102006,
},
["Molten Barrage Targeting 1"] = {
102023,
},
["Molten Barrage Targeting 2"] = {
102024,
},
["¡Porrazo! Invocar"] = {
102036,
102043,
102044,
},
["Agostado"] = {
102045,
102056,
102057,
134647,
269943,
},
["Ranas empanadas"] = {
102050,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Cocinar rana crujiente"] = {
102053,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["Flema pútrida"] = {
102063,
},
["Cebo de embate en el suelo"] = {
102117,
},
["Cancelar Alas mágicas"] = {
102120,
},
["Tumba helada"] = {
102122,
103248,
103251,
103252,
},
["Fracturar suelo"] = {
102124,
102127,
},
["Teletransporte al Santuario de Dragones Azul"] = {
102126,
},
["Suelo quebrado"] = {
102128,
102130,
1270862,
1306124,
1306125,
},
["Lava en erupción"] = {
102131,
394607,
394614,
394616,
394623,
468574,
468615,
},
["Romper armadura"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Picaluna"] = {
102149,
102150,
102151,
102152,
},
["Abrasar carne"] = {
102158,
126298,
126301,
},
["Fundir hierro fantasma"] = {
102165,
},
["Fundir trillium"] = {
102167,
},
["Maestro zen minero"] = {
102168,
},
["¡Tonque!"] = {
102178,
},
["Lluvia de corazones"] = {
102179,
},
["Ojos de la diosa"] = {
102181,
102248,
102605,
102606,
102608,
},
["Mirada penetrante de Elune"] = {
102182,
102183,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["Invocar servidor congelado"] = {
102187,
},
["Mallet Gossip"] = {
102188,
102189,
},
["Invocar tonque de la Luna Negra"] = {
102190,
},
["Gossip for Tonk Controller"] = {
102191,
102192,
},
["Descarga lunar"] = {
102193,
171336,
1261700,
1263137,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Roca helada"] = {
102198,
102199,
102480,
105432,
105433,
107848,
391203,
},
["Círculo Arcano"] = {
102206,
},
["Invocar aire viviente"] = {
102207,
106299,
},
["Perfume asfixiante"] = {
102208,
102233,
},
["Invocar sangre"] = {
102213,
102214,
102215,
102217,
},
["Maestro zen desollador"] = {
102220,
},
["Crea una \"gema\" chispeante"] = {
102221,
},
["Buscando"] = {
102222,
102223,
102225,
179341,
179343,
179787,
208755,
208765,
215011,
259487,
263249,
265602,
265608,
265609,
265611,
265612,
285910,
289700,
301946,
309513,
324243,
326881,
327700,
343348,
349924,
383419,
398208,
398884,
398914,
398922,
399036,
399037,
399039,
400111,
400112,
400113,
400200,
400201,
400203,
400207,
400208,
400209,
442126,
1213822,
1225738,
1226635,
1242632,
1250844,
},
["Aturdimiento mortífero"] = {
102229,
},
["Agro"] = {
102230,
141183,
240786,
310471,
333432,
},
["Agro periódico"] = {
102231,
},
["Agro a Thrall"] = {
102232,
102235,
},
["Al'akir Knockback Fix"] = {
102234,
},
["Provócame"] = {
102236,
114915,
},
["Espinas perforadoras"] = {
102238,
102239,
415063,
},
["Canción de cuna dulce"] = {
102240,
102245,
102247,
},
["Lágrimas de Elune"] = {
102241,
102242,
102243,
102244,
102249,
},
["Grow Visual"] = {
102253,
102255,
},
["Golpe fulgurante"] = {
102257,
248494,
},
["Brillo de Elune"] = {
102258,
102259,
},
["Hoja de la reina"] = {
102260,
248496,
},
["CPR: Power Bar"] = {
102261,
},
["Compresión"] = {
102268,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Tentacle Visual"] = {
102279,
},
["Bestia trémula"] = {
102280,
137452,
},
["Reflejo encantado"] = {
102284,
102288,
102291,
102293,
102294,
},
["Neblina oscura"] = {
102286,
102287,
362399,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Danza"] = {
102295,
147696,
357452,
454570,
},
["Spawn Throwing Tentacle"] = {
102296,
},
["Dummy Facing Spell"] = {
102298,
},
["Creciendo"] = {
102299,
128174,
132726,
153937,
295437,
295645,
307265,
341755,
352546,
},
["Frozen Servitor Spawn Disable Aura"] = {
102300,
},
["Tentacle Script"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["Cruz de marioneta"] = {
102310,
},
["Hilo de marioneta"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["Aire"] = {
102313,
102314,
},
["Grell gregario"] = {
102317,
},
["Vehículo de montar del Anillo de la Tierra"] = {
102322,
},
["Vehículo de montar de Thrall"] = {
102323,
},
["Compress: Player Cast"] = {
102324,
},
["Air: Player Cast"] = {
102331,
},
["Sirviente de la Reina"] = {
102334,
207357,
207654,
223039,
},
["Salida del Anillo de la Tierra"] = {
102336,
},
["¡Marcado!"] = {
102341,
264919,
267359,
275295,
303404,
360365,
385190,
1263120,
1287727,
},
["Corteza de hierro"] = {
102342,
},
["Zancudo del bosque presto"] = {
102346,
},
["Zancudo primaveral presto"] = {
102349,
},
["Periquito presto"] = {
102350,
},
["Resguardo de Cenarius"] = {
102351,
102352,
},
["Escarabajo de arena"] = {
102353,
},
["Enredo masivo"] = {
102359,
424495,
424496,
424497,
424498,
427566,
428695,
429683,
429685,
429686,
},
["Spawn Tentacle Trigger"] = {
102360,
},
["Traje de ogro mago rojo"] = {
102362,
},
["Crear rana crujiente"] = {
102363,
},
["Bendición del Vuelo Bronce"] = {
102364,
247100,
412830,
},
["Sarcófago espurio"] = {
102365,
},
["Cuero de neblina"] = {
102366,
124627,
},
["Detect Quest Invis 9"] = {
102367,
},
["Detect Quest Invis 10"] = {
102368,
},
["Detect Quest Invis 11"] = {
102369,
},
["Quest Invis 9"] = {
102370,
},
["Quest Invis 10"] = {
102371,
102389,
},
["Fuego de huerto"] = {
102372,
},
["Escupir sidra"] = {
102375,
},
["Explosión temporal"] = {
102381,
177092,
257645,
393031,
395023,
418202,
436345,
436696,
},
["Cuenco de fruta"] = {
102386,
102426,
134299,
},
["Darkmoon Quest Abandon"] = {
102391,
},
["Abandonar misión de Mulgore"] = {
102392,
},
["Carry Keg (TEMP)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["Colocar barril"] = {
102404,
},
["Botella de perfume"] = {
102408,
},
["Luz de luna oscura"] = {
102414,
474658,
},
["Cuenco dorado"] = {
102415,
},
["Leer pergamino de la llama estival"] = {
102419,
},
["Leer pergamino de la brisa otoñal"] = {
102423,
},
["Leer pergamino de la lluvia primaveral"] = {
102424,
},
["Leer pergamino de la niebla plateada"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Frozen Servitor Spawn Disable Effect"] = {
102443,
},
["Invocar al maestro Li Fei"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Cave of Scrolls Credit"] = {
102447,
},
["Salvar granjero de Brisa Dulce"] = {
102451,
},
["Martillo del juicio"] = {
102453,
102454,
204939,
204940,
},
["Portal Status: Active"] = {
102456,
},
["Portal Status: Shutting Down"] = {
102457,
},
["Invocar cabecilla hozen"] = {
102459,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["Hojas de hielo"] = {
102467,
102468,
102476,
178420,
178421,
178423,
178424,
},
["Fire Cave Fire Visual"] = {
102471,
},
["Guía de la Luna"] = {
102472,
},
["Inicializar el arte de la guerra"] = {
102477,
},
["Arrojar hielo"] = {
102478,
},
["Orchard Survivor Guardian"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["Camello de montar blanco"] = {
102488,
},
["Tyrande Achievement Tracker"] = {
102491,
},
["Orchard Survivor Turn-in"] = {
102492,
},
["Invocar a Spenny"] = {
102496,
},
["Invocar a Garrosh"] = {
102497,
120753,
135783,
135857,
173940,
306773,
},
["Fire Crash"] = {
102499,
},
["Boss Emote - Spenny 01"] = {
102500,
},
["Boss Emote - Spenny 02"] = {
102501,
},
["Boss Emote - Spenny 03"] = {
102503,
},
["Boss Emote - Garrosh 01"] = {
102504,
},
["Boss Emote - Garrosh 02"] = {
102506,
},
["Bendición de la llama roja"] = {
102508,
},
["Bendición de la llama azul"] = {
102509,
},
["Bendición de la llama violeta"] = {
102510,
},
["Crear tabardo de Conquista"] = {
102512,
102513,
},
["Hipogrifo corrupto"] = {
102514,
},
["Fire Crash Phase Shift"] = {
102515,
},
["Invocar a Mishka"] = {
102523,
107575,
113091,
119566,
119568,
125949,
},
["Boss Emote - Garrosh 03"] = {
102528,
},
["Boss Emote - Nazgrim 01"] = {
102529,
102903,
},
["Supresión del reloj de arena"] = {
102534,
},
["HMC Dummy Effect Vehicle 2"] = {
102536,
},
["CPR: Kill Credit"] = {
102537,
},
["Tyrande Achievement Fail"] = {
102539,
},
["Demon: Enemy Spotted"] = {
102540,
},
["Track Master Helpful Auras"] = {
102541,
},
["Tyrande Achievement Spell"] = {
102542,
},
["Encarnación: Avatar de Ashamane"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Enraizar a Thrall"] = {
102550,
},
["Recoger naranja"] = {
102553,
121905,
},
["Sujetando naranja"] = {
102554,
102555,
},
["Boss Emote - Nazgrim 02"] = {
102556,
102904,
},
["Summon Ban Attacker"] = {
102557,
},
["Encarnación: guardián de Ursoc"] = {
102558,
394786,
},
["Encarnación: Elegido de Elune"] = {
102560,
184747,
390414,
394013,
},
["Agarre demoníaco"] = {
102561,
105720,
},
["Teletransporte a la entrada"] = {
102564,
213344,
225796,
232294,
232295,
246190,
412024,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["Puñetazo de dos centímetros"] = {
102568,
113833,
},
["Aliento infinito"] = {
102569,
216134,
216137,
347149,
350134,
351081,
354548,
412835,
414280,
},
["Boss Emote - Nazgrim 03"] = {
102570,
102907,
},
["Clone Master Health"] = {
102571,
},
["Nazgrim Shake Camera"] = {
102575,
},
["Nazgrim Remove See Invis 10"] = {
102577,
},
["Teletransporte al Santuario de Dragones Rubí"] = {
102579,
},
["Cadenas de Escarcha"] = {
102582,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban Taunts A Mogu"] = {
102587,
},
["Mano de Escarcha"] = {
102593,
},
["Quest Invisibility Detection 5"] = {
102594,
},
["Quest Invisibility Detection 15 - CUSTOM"] = {
102596,
},
["Boss Emote - Nazgrim 04"] = {
102597,
},
["Nazgrim Grant Vision 02"] = {
102611,
},
["Quest Invisibility Detection 12"] = {
102614,
},
["Quest Invisibility Detection 13"] = {
102615,
},
["Quest Invisibility Detection 16"] = {
102616,
},
["Scroll of the Summer Flame Text"] = {
102617,
},
["Scroll of the Autumn Breeze Text"] = {
102618,
},
["Scroll of the Spring Shower Text"] = {
102619,
},
["Scroll of the Silver Mist Text"] = {
102620,
},
["Timer Aura - LOSE See 11"] = {
102621,
},
["Quest Invisibility Detection 17"] = {
102622,
},
["Timer Aura - LOSE See 12"] = {
102623,
},
["Timer Aura - LOSE See 13"] = {
102624,
},
["Quest Invisibility Detection 18"] = {
102625,
},
["Nazgrim Shake Camera SELF"] = {
102628,
},
["Muro Sagrado"] = {
102629,
},
["Bendición de Huo"] = {
102630,
},
["Summon Undead Ship 01"] = {
102631,
},
["Invocar espíritu del fuego"] = {
102632,
108984,
128700,
},
["Summon Undead Ship 02"] = {
102633,
},
["Boss Emote - Garrosh 04"] = {
102635,
},
["Boss Emote - Garrosh 05"] = {
102638,
},
["Mod Aura Vision, Holiday 1"] = {
102645,
},
["Perfection: Spell Bar"] = {
102646,
},
["Perfection: Kill Credit"] = {
102650,
},
["Remove Quest Invisibility Detection"] = {
102651,
},
["Boss Emote - Nazgrim 05"] = {
102654,
},
["Boss Emote - Nazgrim 06"] = {
102655,
},
["Invocar a Trampillo"] = {
102656,
},
["Flecha de tiempo"] = {
102658,
102659,
},
["Rosario de la Luz"] = {
102660,
102661,
110008,
203691,
},
["Obsequio hediondo"] = {
102662,
102663,
109908,
},
["Broche de Varo'then"] = {
102664,
102665,
},
["Velo de mentiras"] = {
102666,
102667,
},
["Arenas del reloj"] = {
102668,
386475,
},
["Parar entrenamiento"] = {
102669,
106795,
},
["Boss Emote - Fizztrap 01"] = {
102679,
},
["Boss Emote - Fizztrap 02"] = {
102680,
},
["RP 1"] = {
102681,
191255,
},
["Boss Emote - Fizztrap 03"] = {
102682,
},
["Boss Emote - Fizztrap 04"] = {
102683,
},
["RP 2"] = {
102684,
},
["RP 3"] = {
102685,
},
["Player Summon Zeppelin Scene"] = {
102686,
},
["Guardianes de la arboleda"] = {
102693,
1226140,
},
["Venda de lanaviento"] = {
102697,
},
["Venda de lanaviento pesada"] = {
102698,
102699,
},
["Fiery Explosion Periodic Aura 02"] = {
102700,
},
["Boss Emote - Fizztrap 05"] = {
102704,
},
["Boss Emote - Fizztrap 06"] = {
102705,
},
["Boss Emote - Fizztrap 07"] = {
102707,
},
["Nazgrim Grant Vision 03"] = {
102709,
},
["Icy Tomb Removed"] = {
102722,
},
["¡Atado!"] = {
102723,
1288065,
},
["Desatar"] = {
102724,
182313,
257837,
334079,
339346,
342826,
343415,
344391,
413109,
},
["Marca de silencio"] = {
102726,
},
["Summon Ship Vehicle"] = {
102727,
},
["Balance Pole Visual"] = {
102728,
},
["Player Summon Attack Planes"] = {
102729,
},
["Invocar planes de ataque"] = {
102730,
},
["Remove Quest Invisibility Detection 20"] = {
102731,
},
["Summon Attack Planes 02"] = {
102733,
},
["Player Summon Attack Planes 02"] = {
102734,
},
["Ship Ping Zeppelins"] = {
102735,
},
["Fiery Explosion Periodic Aura 03"] = {
102736,
},
["Maldición de la carpa"] = {
102737,
},
["Despawn Zeppelins"] = {
102739,
},
["Fuerza del coraje"] = {
102740,
102775,
},
["Elusión de la serpiente"] = {
102741,
102778,
},
["Maestría de vivacidad"] = {
102742,
102776,
},
["Agilidad del tigre"] = {
102743,
102747,
},
["Celeridad de la mangosta"] = {
102744,
102745,
102777,
},
["Espíritu de la sabiduría"] = {
102746,
102780,
},
["Intelecto del sabio"] = {
102748,
102779,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Rescue Metzen Credit"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["Provocado"] = {
102768,
282477,
},
["Boss Emote - Nazgrim 07"] = {
102769,
},
["Boss Emote - Garrosh 08"] = {
102770,
},
["Boss Emote - Garrosh 09"] = {
102771,
},
["Crack Shot! - Vehicle Test"] = {
102774,
},
["Recuperar dulces robados"] = {
102781,
},
["Crack Shot! - State Visual"] = {
102789,
},
["Vórtice de Ursol"] = {
102793,
102794,
118283,
127797,
},
["Corrupción de Alamuerte"] = {
102797,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Invocar zepelín"] = {
102811,
271907,
271916,
271917,
},
["The Great Banquet: Kill Credit"] = {
102819,
},
["The Great Banquet: Summon High Elder Cloudfall"] = {
102828,
},
["High Elder Guardian Aura"] = {
102834,
},
["Fade to Black INSTANT"] = {
102839,
112885,
129809,
281479,
},
["Invocar zepelín del Bosque de Jade"] = {
102840,
},
["Summon Camera 02"] = {
102842,
},
["Balance Pole Bell Credit"] = {
102843,
},
["The Great Banquet: Quest Complete"] = {
102844,
},
["Dragon Soul Cosmetic"] = {
102845,
108544,
109731,
},
["The Great Banquet: Knockdown Stone Fist"] = {
102847,
},
["Machaque de tentáculos"] = {
102848,
},
["Invocar barco de la Alianza"] = {
102850,
},
["Intro Verification Aura"] = {
102851,
},
["Balance Pole Exit Jump"] = {
102854,
},
["Forcecast Balance Pole Exit Jump"] = {
102856,
},
["Exprimir vida"] = {
102860,
102861,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["¡A la Feria!"] = {
102864,
},
["Xiao: Faction Change Players"] = {
102876,
},
["Xiao: Faction Reset Players"] = {
102877,
},
["Boiling Cauldron Aura"] = {
102878,
},
["Invocar caldera en ebullición"] = {
102879,
},
["Boiling Cauldron Threat"] = {
102880,
},
["Cauldron Rope"] = {
102881,
},
["Recolección cuidadosa"] = {
102883,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Recolectar extracto de ruboroja"] = {
102885,
102887,
},
["Boss Emote - Officer 02"] = {
102900,
},
["NPC Juggle Torch Aura"] = {
102905,
},
["Boss Emote - Goblin 01"] = {
102906,
},
["Cauldron Guardian Aura"] = {
102908,
},
["Respirar fuego"] = {
102910,
102911,
135612,
135613,
},
["Embozo de luminosidad"] = {
102915,
},
["Teleport Player to Jade Forest"] = {
102917,
},
["Demon Portal Cosmetic"] = {
102918,
},
["Dragon Soul Cosmetic Beam"] = {
102919,
},
["Portal a El Vacío Abisal"] = {
102920,
225335,
228648,
},
["Velocidad vil"] = {
102922,
},
["Caja de trastos pesada"] = {
102923,
},
["High Elder Aura"] = {
102928,
},
["Player to Crash [TEMP]"] = {
102929,
},
["Teleport Player to Crash Site"] = {
102930,
},
["Enraizar Agarre demoníaco"] = {
102937,
},
["Maldición de la rana"] = {
102938,
109314,
},
["Maldición de la mofeta"] = {
102939,
},
["Maldición de la tortuga"] = {
102940,
},
["Maldición de la grulla"] = {
102941,
},
["Maldición del cocodrilo"] = {
102942,
},
["Elder Interaction"] = {
102944,
},
["Shadowcloak Stalker Cosmetic"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["En el embrollo"] = {
102953,
},
["Forcecast Transform Crane"] = {
102955,
},
["Forcecast Transform Crocodile"] = {
102956,
},
["Forcecast Transform Fish"] = {
102957,
},
["Forcecast Transform Frog"] = {
102958,
},
["Forcecast Transform Skunk"] = {
102959,
},
["Forcecast Transform Turtle"] = {
102960,
},
["HMC Dummy Effect Demon Creator 1"] = {
102961,
},
["Cancelar transformaciones"] = {
102962,
},
["The Rumpus: Aura Complete"] = {
102963,
},
["CPR: General Trigger to Mishka"] = {
102964,
},
["Summon Mishka: Text Aura"] = {
102968,
102969,
},
["Kiryn Rescue Script"] = {
102970,
},
["Invocar a Kiryn"] = {
102971,
105977,
125794,
131004,
},
["Flag Kiryn Tracking Quest"] = {
102972,
},
["Higher Ground Abandon"] = {
102973,
},
["Clear Kiryn Tracking Quest"] = {
102974,
},
["Sombras rastreadoras"] = {
102983,
102984,
102985,
},
["Rivett Rescue Script"] = {
102986,
},
["Flag Rivett Tracking Quest"] = {
102987,
},
["Invocar a Perno"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Salto de Perno"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Andar de las Sombras"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
},
["Perforación de las Sombras"] = {
102995,
102996,
102997,
},
["Lanzar arroz"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Arremetida pasmante"] = {
103000,
166779,
396019,
1259631,
},
["Capa umbría"] = {
103004,
105915,
110231,
1272271,
1272582,
},
["Gorrok Rescue Script"] = {
103007,
},
["Sombras de succión"] = {
103013,
103016,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Invocar a Gorrok"] = {
103015,
105980,
131003,
},
["Emboscador de las Sombras"] = {
103018,
131262,
},
["Clear Gorrok Tracking Quest"] = {
103022,
},
["Shokia Rescue Script"] = {
103026,
},
["Flag Shokia Tracking Quest"] = {
103027,
},
["Invocar a Shokia"] = {
103028,
105981,
125808,
131005,
},
["Clear Shokia Tracking Quest"] = {
103029,
},
["Forcecast Ride Vehicle"] = {
103031,
107050,
},
["Force Reaction Tushui Monks"] = {
103051,
},
["Generic Quest Invisibility Detection 25"] = {
103059,
},
["Rock Jump A"] = {
103069,
},
["Rock Jump B"] = {
103070,
},
["Forcecast Rock Jump A"] = {
103071,
},
["Forcecast Rock Jump B"] = {
103072,
},
["Instakill Spawn Group"] = {
103073,
},
["Tortuga de la Luna Negra"] = {
103074,
},
["Globo de la Luna Negra"] = {
103076,
140218,
},
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Absorber"] = {
103079,
137174,
140564,
180086,
180088,
180089,
211453,
300683,
444458,
458173,
},
["Left Bag Aura"] = {
103080,
},
["Oso bailarín de la Luna Negra"] = {
103081,
},
["Right Bag Aura"] = {
103082,
},
["Aura de electricidad"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Summon Solinoid Cluster"] = {
103107,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Liberar a los jinyu"] = {
103115,
},
["Atrae al espíritu del agua"] = {
103116,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Atrapar al espíritu del agua"] = {
103124,
},
["Burujo"] = {
103125,
},
["Llenando barrica"] = {
103126,
},
["Flying Colors: Quest Complete"] = {
103138,
},
["See Fires Script"] = {
103143,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 15"] = {
103144,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 16"] = {
103145,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 17"] = {
103146,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 18"] = {
103147,
},
["Corte de rectitud"] = {
103149,
103151,
103161,
},
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["Residuo de ruboroja"] = {
103153,
},
["Teleport to Playful Spirit Location 2"] = {
103154,
},
["Teleport to Playful Spirit Location 3"] = {
103155,
},
["Teleport to Playful Spirit Location 4"] = {
103156,
},
["A Strong Back: Dragging Aura On"] = {
103157,
},
["A Strong Back: Dragging Aura Off"] = {
103158,
},
["Invocar espíritu del agua"] = {
103163,
103538,
104017,
105891,
108983,
},
["Achispado"] = {
103164,
118101,
158559,
1300575,
1303890,
},
["Cancel See Eastern Fire"] = {
103165,
},
["Cancel See Western Fire"] = {
103166,
},
["Cancel See Southern Fire"] = {
103167,
},
["Cancel See Northern Fire"] = {
103168,
},
["Reno de ayudante"] = {
103170,
},
["Venganza de la Tierra"] = {
103173,
103174,
103176,
103177,
103178,
},
["Sombras acuosas"] = {
103175,
103182,
201037,
205014,
205015,
},
["Sangre negra de la tierra"] = {
103180,
103785,
103851,
},
["Salvar cachorro"] = {
103181,
},
["Caballo de montaña"] = {
103195,
},
["Caballo de montaña presto"] = {
103196,
},
["Invocar dinamita improvisada"] = {
103205,
},
["An Windfur Companion (Summon)"] = {
103206,
},
["Riesgo de proximidad"] = {
103220,
},
["Dejadificación"] = {
103224,
},
["Activación de catapulta"] = {
103231,
122204,
},
["Invocar soldado caído"] = {
103233,
},
["Mirada penetrante"] = {
103236,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Barco de la Alianza"] = {
103240,
},
["Total obediencia"] = {
103241,
110096,
},
["Proximity Risk - TEST VERSION"] = {
103242,
},
["Spirit of Water Guardian Aura"] = {
103244,
},
["Water Spirit Guardian Aura"] = {
103245,
105890,
},
["Icy Tomb Summon Effect"] = {
103249,
},
["Icy Tomb Summon Trigger"] = {
103250,
},
["Montar jaula para mapaches"] = {
103253,
},
["Jade atronador"] = {
103254,
},
["Recoger orco"] = {
103259,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
177502,
232929,
334265,
},
["Informe de Sully"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Shadowcloak Threat Clear"] = {
103319,
},
["Contenidos de carro de globos"] = {
103320,
},
["Thundering Jade (effect)"] = {
103323,
},
["Hora del Crepúsculo"] = {
103327,
106174,
106370,
106371,
106389,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["Activar dispensador de zánganos"] = {
103366,
},
["Bungie Jump 01"] = {
103367,
},
["Summon Bungie Bunny 01"] = {
103368,
},
["Bungie Beam"] = {
103397,
},
["Center AOI"] = {
103399,
},
["Reverse Cast Bungie Beam"] = {
103401,
},
["Reemplazar guía del aventurero de la Luna Negra"] = {
103413,
},
["Beneficio de sigilo de emboscador de las Sombras"] = {
103420,
},
["Defensor heroico"] = {
103421,
},
["Informe de Rell"] = {
103422,
},
["The Debriefing 01: Summon Rell Vehicle"] = {
103425,
},
["The Debriefing 01: Teleport In"] = {
103428,
},
["An Windfur Companion Aura"] = {
103429,
},
["The Debriefing 01: Summon Sully"] = {
103430,
},
["The Debriefing 01: Summon Little Yu"] = {
103431,
},
["The Debriefing 01: Despawn Summons"] = {
103432,
},
["Reverse Cast Beam"] = {
103433,
},
["Sombras perturbadoras"] = {
103434,
103948,
286567,
},
["Bungie Beam 02"] = {
103436,
},
["The Debriefing 01: Summon Master"] = {
103437,
},
["Summon Bungie BEAM Bunny 01"] = {
103439,
},
["Cancel Beam"] = {
103442,
151134,
},
["Bungie Beam 03"] = {
103443,
},
["The Debriefing 01: Amber's Anim Aura"] = {
103444,
},
["The Debriefing 01: Summon Foe"] = {
103445,
},
["Invocar cajón de suministros intacto"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Jadificación"] = {
103475,
104147,
104563,
134216,
},
["Examinar estatua de jade"] = {
103487,
},
["Cristal resonador"] = {
103494,
103545,
103640,
},
["Vacío de destrucción"] = {
103521,
103571,
103627,
103946,
104002,
105336,
109187,
110780,
},
["Difusión del vacío"] = {
103527,
104031,
106836,
},
["Seleccionar objetivo"] = {
103528,
},
["Shadowcloak Aggro Check, Stealth"] = {
103530,
},
["The Debriefing 02: Southeastern Credit"] = {
103531,
},
["The Debriefing 02: Southwestern Credit"] = {
103532,
},
["The Debriefing 02: Northern Credit"] = {
103533,
},
["Peligro"] = {
103534,
250391,
257332,
262032,
280756,
305439,
359761,
},
["Trigger Water Spirit Completion"] = {
103535,
},
["The Debriefing 02: Summon Amber"] = {
103537,
},
["The Debriefing 02: Summon Little Yu"] = {
103539,
},
["The Debriefing 02: Summon Rell"] = {
103540,
},
["A salvo"] = {
103541,
291444,
291445,
317106,
},
["The Debriefing 02: Summon Master"] = {
103542,
},
["The Debriefing 02: Despawn Summons"] = {
103543,
},
["Tonque de la Luna Negra"] = {
103544,
},
["Zepelín de la Luna Negra"] = {
103549,
},
["Activar Limpiar espíritu"] = {
103551,
},
["Invocar al almirante Taylor"] = {
103552,
},
["Objetivo de Limpiar espíritu"] = {
103553,
},
["Descarga de jade"] = {
103554,
},
["Tortura de jade"] = {
103555,
},
["Bomba de humo asfixiante"] = {
103558,
103790,
1266593,
1266595,
},
["Interrumpir tortura de jade"] = {
103560,
},
["Barrera de filos inferior"] = {
103562,
},
["The Debriefing 03: Teleport In"] = {
103563,
},
["The Debriefing 03: Summon Yu Vehicle"] = {
103564,
},
["The Debriefing 03: Summon Sully"] = {
103566,
},
["The Debriefing 03: Summon Amber"] = {
103567,
},
["The Debriefing 03: Summon Rell"] = {
103568,
},
["The Debriefing 03: Summon Master"] = {
103569,
},
["Informe de Yu"] = {
103570,
},
["Test - Fire Nova Aura"] = {
103574,
},
["The Debriefing 03: Sign Credit"] = {
103575,
},
["Torso Kill Credit"] = {
103576,
},
["Charco de fuego"] = {
103577,
144692,
144693,
144694,
155325,
254802,
269155,
269402,
},
["Crecimiento de Luz purificadora"] = {
103579,
},
["The Debriefing 03: Despawn Summons"] = {
103580,
},
["Arm Kill Credit"] = {
103581,
},
["Purifying Light Summon 1"] = {
103584,
},
["Purifying Light Summon 2"] = {
103585,
},
["Purifying Light Summon 3"] = {
103586,
},
["Poni de mar"] = {
103588,
},
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["Invocar a Karasshi el Audaz"] = {
103592,
105882,
105899,
113087,
},
["Shoulder Kill Credit"] = {
103593,
},
["Frozen Servitor Spawn Visual"] = {
103595,
},
["Head Kill Credit"] = {
103596,
},
["Purifying Light Targeting"] = {
103600,
},
["¡Cerrada!"] = {
103602,
},
["Embelesar a Taylor"] = {
103605,
},
["The Debriefing 04: Teleport In"] = {
103608,
},
["The Debriefing 04: Summon Amber Vehicle"] = {
103609,
},
["Summon Scroll Completion Controller"] = {
103610,
},
["The Debriefing 04: Summon Master"] = {
103611,
},
["The Debriefing 04: Despawn Summons"] = {
103615,
},
["Informe de Amber"] = {
103616,
103823,
103824,
},
["Blood Spurts Periodic"] = {
103617,
},
["Blood Spurt Eyes Visual"] = {
103618,
},
["The Debriefing 04: Summon Sniper Rifle"] = {
103619,
},
["The Debriefing 04: Sniper Rifle Teleport"] = {
103620,
},
["The Debriefing 04: Summon Sully"] = {
103623,
},
["Corrupción profunda"] = {
103628,
105171,
105173,
107975,
107976,
107977,
108220,
109389,
109390,
116319,
117739,
217942,
1256276,
1256278,
},
["The Debriefing 04: Summon Hozen Guard, Idle"] = {
103629,
},
["Summon Trained Riding Rhino"] = {
103633,
},
["Vapores imbuidos"] = {
103635,
103968,
108233,
108235,
},
["Invocar cristal resonador"] = {
103639,
},
["Salpicadura de inmundicia"] = {
103644,
151052,
151079,
152423,
152693,
152694,
250684,
},
["Explosión purificadora"] = {
103648,
103651,
241345,
295337,
295338,
295352,
295354,
295357,
295358,
295364,
295366,
299345,
299347,
303765,
323072,
323195,
334053,
389443,
454605,
1247922,
},
["Humo onírico"] = {
103652,
},
["Purificado"] = {
103653,
103654,
117235,
122840,
142654,
143523,
144452,
146022,
229279,
310362,
412101,
1216088,
1301963,
},
["Summon Lotus Completion Controller"] = {
103659,
},
["Magigolpe"] = {
103669,
109888,
143431,
145563,
},
["[DND] Release Spirit"] = {
103672,
},
["Knockback Self 50 Vertical"] = {
103673,
},
["Ola de virtud"] = {
103676,
103677,
103678,
103680,
103681,
103684,
},
["Wave of Virtue Grow"] = {
103683,
},
["The Debriefing 01: Force Summon Foe"] = {
103685,
},
["[DND] Wailing Ancestor Transform"] = {
103694,
},
["Golpe maestro"] = {
103695,
192967,
291481,
},
["Golpe gemelo"] = {
103696,
271455,
},
["Invocación de la Bruja de Jade"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Sangre de Go'rath"] = {
103704,
103932,
109352,
109361,
109365,
},
["[DND] Soul Visual TEMP"] = {
103708,
},
["Shadowbat Cosmetic"] = {
103714,
103756,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Asira Drake Force Asira to Dismount"] = {
103719,
},
["Bajar de Asira"] = {
103720,
},
["Pandaren Cub Tree Climb"] = {
103721,
},
["The Debriefing 02: Rell Credit"] = {
103722,
},
["Cosmetic - Hydra Sleep"] = {
103723,
},
["Fuegos artificiales de la Luna Negra"] = {
103740,
},
["Dar patada a destructor vacío"] = {
103745,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit (Death Cancels)"] = {
103749,
},
["The Debriefing 03: Little Statue Aura"] = {
103752,
},
["The Debriefing 03: Big Statue Aura"] = {
103753,
},
["Epifanía Crepuscular"] = {
103754,
103755,
},
["Crepúsculo sepultador"] = {
103762,
},
["Displacement Removal"] = {
103764,
},
["Crepúsculo corruptor"] = {
103767,
103769,
},
["Corrupting Twilight Targeting"] = {
103768,
},
["Corrupting Twilight Summon 1"] = {
103770,
},
["Corrupting Twilight Summon 2"] = {
103771,
},
["Corrupting Twilight Summon 3"] = {
103772,
},
["Crecimiento de Crepúsculo corruptor"] = {
103773,
},
["Crepúsculo"] = {
103774,
103775,
243499,
},
["Ola del Crepúsculo"] = {
103778,
103780,
103781,
103782,
103783,
103784,
},
["Generic Quest Invisibility Detection 29"] = {
103786,
},
["Control GUID Script Cast Dest (Use Override Points)"] = {
103789,
},
["Shadowcloak Aggro Check, Base"] = {
103793,
},
["The Debriefing 04: Hozen Guard Check"] = {
103794,
},
["The Debriefing 04: Spacer Aura 01"] = {
103811,
},
["The Debriefing 04: Spacer Aura 02"] = {
103812,
},
["The Debriefing 04: Spacer Aura 03"] = {
103814,
},
["The Debriefing 04: Spacer Aura 04"] = {
103815,
},
["The Debriefing 04: Spacer Aura 05"] = {
103816,
},
["Tótem de fuego creciente"] = {
103819,
108374,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Vórtice terráneo"] = {
103821,
104512,
109615,
163743,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Doble carga"] = {
103827,
},
["Belisario"] = {
103828,
213427,
237744,
340718,
356353,
356356,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 5"] = {
103839,
},
["Disparando a Sully"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["Esencia misteriosa superior"] = {
103847,
},
["Esencia misteriosa inferior"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["Crear fragmento etéreo"] = {
103850,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Lanzamiento de jade"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Nova de jade"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["Teletransportarse al Santuario de Dragones Negro"] = {
103868,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Invocar a Zin'Jun"] = {
103883,
},
["Empower Staff of Pei-Zhi"] = {
103884,
},
["Bastón de Pei-Zhi"] = {
103885,
},
["Descansa en paz"] = {
103897,
},
["The Debriefing 04: Copy Damage Aura"] = {
103898,
},
["The Debriefing 04: Body Aura"] = {
103899,
},
["Ping Zin'Jun 01"] = {
103900,
},
["Ping Zin'Jun 02"] = {
103901,
},
["Ping Zin'Jun 03"] = {
103902,
},
["Ping Zin'Jun 04"] = {
103903,
},
["Torrente de Escarcha"] = {
103904,
103962,
104050,
104055,
104058,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Invocar gato de la Bruja de Jade"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Infundir miedo"] = {
103913,
245231,
},
["¡Lucha conmigo!"] = {
103920,
},
["Romper tumba helada"] = {
103921,
},
["Duración de combate"] = {
103925,
},
["Duración de celebración"] = {
103929,
},
["¡Bebida de celebración!"] = {
103930,
},
["¡Celebración!"] = {
103931,
401050,
},
["Aguas de la Eternidad"] = {
103952,
103954,
},
["Aguas de sanación"] = {
103956,
164887,
178661,
260874,
303437,
389312,
},
["Hoja mácula"] = {
103966,
203557,
204497,
213241,
213243,
232893,
233710,
236167,
290286,
290287,
290288,
472802,
1225127,
1225130,
},
["Conferir sangre"] = {
103969,
},
["Quemadura vil"] = {
103972,
197747,
216829,
231848,
239180,
239642,
241262,
243255,
248500,
248501,
248502,
251993,
},
["Interrupt Ritual Completion"] = {
103975,
},
["Placa de cocción craneal"] = {
103977,
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["Estilo del tigre fiero"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Llamas abisales"] = {
103992,
245208,
},
["The Debriefing 02: Summon Tiger"] = {
103994,
},
["The Debriefing 02: Force Summon Tiger"] = {
103995,
},
["Invocar buey"] = {
103999,
},
["Invocar carro de buey"] = {
104000,
},
["Ox Follow Trigger"] = {
104003,
},
["Ox Despawn Trigger"] = {
104004,
},
["Mira de luz"] = {
104005,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["Objetivo válido"] = {
104016,
198294,
},
["The Debriefing 02: Summon Raccoon"] = {
104021,
},
["Water Splash Credit"] = {
104023,
},
["Interrupt the Ritual - Summon Pei-Zhi"] = {
104030,
},
["Interrupt the Ritual - Summon Shan Jitong"] = {
104032,
},
["Portal Beam: Green, Connector"] = {
104034,
},
["Portal Beam: Green, Self"] = {
104038,
},
["Farol lunar"] = {
104047,
},
["Farol del festival"] = {
104049,
},
["Selector de objetivo"] = {
104052,
},
["The Debriefing 02: Summon Ambushing Hozen"] = {
104053,
},
["The Debriefing 02: Force Summon Hozen"] = {
104054,
},
["Generic Dummy"] = {
104080,
},
["See Quest Invis 6 (Targeted)"] = {
104087,
},
["Bastón de Pei-Zhi desatado"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Liberar espíritu de fuego"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["Monkey Wisdom Text"] = {
104126,
},
["Sabiduría de monos"] = {
104127,
},
["See Quest Invis 2 (Targeted)"] = {
104132,
},
["[DND] Shan Jitong's Ritual Magic"] = {
104149,
},
["The Mission: Forcecast Summon Cannon Bunny"] = {
104157,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["[DND] Trigger Ritual Bolt"] = {
104183,
},
["Mordisco embriagador"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Ataque de demonio"] = {
104205,
188857,
},
["Unit Frame Test"] = {
104212,
},
["Disparo lunar"] = {
104214,
104313,
104688,
423924,
},
["Entregar muestra de toxina"] = {
104215,
},
["Veneno hozen de Kiryn"] = {
104236,
},
["Consomé de carpa dorada"] = {
104237,
},
["Lanzar veneno de Kiryn"] = {
104238,
},
["[DND] Shan Escape"] = {
104241,
},
["Efecto de hierba serenadora"] = {
104244,
},
["Bebida"] = {
104270,
172786,
175787,
192001,
192128,
201312,
215753,
216339,
217880,
225738,
227227,
236393,
236817,
236819,
236820,
236822,
236823,
236824,
236825,
236826,
236827,
236879,
260151,
262568,
274913,
274914,
396919,
396920,
428659,
452382,
452384,
461072,
1232924,
1269918,
1269919,
1277461,
1286536,
1290929,
1291791,
1291831,
1291949,
1291950,
1291951,
1291952,
1291953,
1291954,
1291955,
1300125,
1303338,
},
["Pastel de pescado"] = {
104297,
},
["Filete de tigre a la brasa"] = {
104298,
},
["Pescado de Flor Eterna"] = {
104299,
},
["Costillas a la pimienta negra con gambas"] = {
104300,
},
["Zanahorias salteadas"] = {
104301,
},
["Revuelto del valle"] = {
104302,
},
["Tallarines de arroz Niebla Marina"] = {
104303,
},
["Sopa de niebla espiral"] = {
104304,
},
["Tortuga estofada"] = {
104305,
},
["Guiso de pescado mogu"] = {
104306,
},
["Empanadillas de gambas"] = {
104307,
},
["Salmón de espíritu de fuego"] = {
104308,
},
["Sorpresa de cangrejo al vapor"] = {
104309,
},
["Ave silvestre asada"] = {
104310,
},
["Fuente de peces gemelos"] = {
104311,
},
["Rollitos de primavera de Chun Tian"] = {
104312,
},
["Invocar Acechadores nefastos"] = {
104316,
193331,
193332,
196273,
196274,
196281,
334727,
364750,
364751,
418540,
418543,
},
["Diablillo salvaje"] = {
104317,
215817,
215818,
215819,
279910,
296553,
464894,
1250204,
},
["Eyectar a todos tus pasajeros"] = {
104321,
104325,
104327,
104328,
104329,
104331,
},
["Drenaje psíquico"] = {
104322,
104323,
207175,
207412,
},
["Vientos aterrorizados"] = {
104332,
},
["Frightened Winds Aura"] = {
104333,
},
["+9 en todas las estadísticas"] = {
104335,
},
["Informe de Riko"] = {
104342,
104344,
},
["Informe de Kiryn"] = {
104343,
},
["Informe de Shokia"] = {
104345,
104474,
104475,
},
["Scouting Report 01: Summon Gorrok Vehicle"] = {
104348,
},
["Scouting Report 01: Summon Riko"] = {
104350,
},
["Scouting Report 01: Summon Shokia"] = {
104351,
},
["Scouting Report 01: Summon Kiryn"] = {
104353,
},
["Scouting Report 01: Teleport In"] = {
104354,
},
["Scouting Report 01: Summon Master"] = {
104355,
},
["Scouting Report 01: Despawn Summons"] = {
104357,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 1)"] = {
104361,
},
["Acid Rain Initialize"] = {
104362,
},
["Invocar vehículo"] = {
104364,
207456,
207506,
207574,
207575,
209635,
267258,
267453,
332712,
339160,
345064,
1250260,
1250261,
1253883,
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["Invocar a Tizón"] = {
104366,
},
["Scouting Report 02: Summon Riko"] = {
104367,
},
["Scouting Report 02: Summon Shokia"] = {
104368,
},
["Scouting Report 02: Teleport In"] = {
104369,
},
["Scouting Report 02: Summon Master"] = {
104370,
},
["Scouting Report 02: Despawn Summons"] = {
104371,
},
["Sangre negra de Go'rath"] = {
104377,
104378,
},
["Maestro zen cocinero"] = {
104382,
125322,
},
["Esquivar sublime"] = {
104385,
},
["Superintelecto"] = {
104389,
},
["Superarmadura"] = {
104392,
},
["Lanza oscura"] = {
104394,
255553,
255554,
255845,
327481,
},
["Estadísticas gloriosas"] = {
104395,
},
["Corriente ascendente"] = {
104396,
109064,
315597,
396016,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Muro de Sombras"] = {
104400,
},
["Protección superior"] = {
104401,
},
["Golpe crítico excelente"] = {
104404,
},
["Precisión superior"] = {
104408,
},
["Velocidad borrosa"] = {
104409,
},
["Scouting Report 03: Summon Shokia"] = {
104410,
},
["Acid Rain Ejection Spell"] = {
104411,
},
["Scouting Report 03: Summon Kiryn"] = {
104412,
},
["Scouting Report 03: Teleport In"] = {
104413,
},
["Paso del pandaren"] = {
104414,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Superfuerza"] = {
104419,
},
["Maestría excelente"] = {
104420,
},
["Salpicadura serenadora"] = {
104422,
},
["Son del viento"] = {
104423,
104425,
104509,
104510,
125373,
126014,
},
["Espíritu de jade"] = {
104427,
104993,
},
["Elemental Force (DND)"] = {
104428,
},
["Fuerza elemental"] = {
104430,
116616,
154457,
154458,
},
["Acid Rain INVOLUNTARY Ejection Spell"] = {
104431,
},
["Acero danzante"] = {
104434,
118334,
118335,
120032,
272026,
408975,
408976,
},
["Coloso"] = {
104440,
116631,
},
["Flowing Water (DND)"] = {
104441,
},
["Canto del río"] = {
104442,
116660,
},
["Scouting Report 03: Summon Jinyu"] = {
104443,
},
["Scouting Report 03: Summon Scout"] = {
104444,
},
["Scouting Report 03: Force Summon Jinyu"] = {
104446,
},
["Scouting Report 03: Force Summon Scout"] = {
104447,
},
["Invocar a Ji Zarpa Ígnea"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Lanzar estrella"] = {
104463,
137120,
137139,
},
["Throwing Star Impact"] = {
104464,
},
["Entrada vil"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["Peces explotados"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["Detener historia"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Cargar anillo descodificador"] = {
104480,
},
["Scouting Report 04: Teleport In"] = {
104481,
},
["Scouting Report 04: Summon Jinyu Guard, Idle"] = {
104484,
},
["Scouting Report 04: Summon Jinyu Guard, Patrol"] = {
104485,
},
["Scouting Report 04: Summon Jinyu Guard, Wander"] = {
104486,
},
["Trigger Ji Air Plateau Departure"] = {
104489,
},
["Forcecast Trigger Ji Air Plateau Departure"] = {
104490,
},
["Jeremy's Dummy Aura"] = {
104494,
},
["Aguas alcohólicas"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Agua refrescante"] = {
104513,
367177,
},
["Poni de la Luna Negra"] = {
104515,
},
["Luz tamizada"] = {
104516,
104528,
},
["Carnero de Khaz Modan"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Flor venenosa"] = {
104527,
},
["Estrella mortal 01"] = {
104529,
},
["Estrella mortal 02"] = {
104530,
},
["Estrella mortal 03"] = {
104531,
},
["Estrella mortal 04"] = {
104532,
},
["Estrella mortal 05"] = {
104533,
},
["Estrella mortal 06"] = {
104535,
},
["Estrella mortal 07"] = {
104536,
},
["Estrella mortal 08"] = {
104538,
},
["Estrella mortal 09"] = {
104539,
},
["Tromba de lava"] = {
104540,
104545,
173480,
173482,
173484,
173489,
176356,
176357,
176358,
176369,
469713,
469716,
},
["Impacto de Estrella mortal"] = {
104541,
},
["Entregar ciervo borracho"] = {
104542,
},
["Inicializar"] = {
104555,
143694,
196755,
217137,
218127,
},
["Ping pájaro"] = {
104560,
},
["Windsong (DND)"] = {
104561,
104562,
},
["Dar clave chamuscada a jugador"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["Invocar a Aysa"] = {
104571,
106636,
114728,
115332,
115334,
115493,
117497,
118499,
120344,
126059,
},
["Play Movie - Deathwing 3"] = {
104574,
},
["Boss Emote - Jes-Tereth 01"] = {
104575,
},
["Boss Emote - Jes-Tereth 02"] = {
104576,
},
["Boss Emote - Varian 01"] = {
104577,
},
["Boss Emote - Varian 02"] = {
104578,
},
["Boss Emote - Varian 03"] = {
104579,
},
["Boss Emote - Varian 04"] = {
104580,
},
["Boss Emote - Varian 05"] = {
104582,
},
["Boss Emote - Jes-Tereth 03"] = {
104583,
},
["Boss Emote - Taylor 01"] = {
104584,
},
["Boss Emote - Taylor 02"] = {
104585,
},
["Boss Emote - Taylor 03"] = {
104587,
},
["Boss Emote - Taylor 04"] = {
104588,
},
["Boss Emote - Taylor 05"] = {
104592,
},
["Forcecast Summon Aysa, Wind Chamber"] = {
104593,
},
["Llamada del sabio espiritual"] = {
104596,
},
["Sentinel Eloria Credit"] = {
104609,
},
["Lumian Starwhisper Credit"] = {
104610,
},
["Nayeth Frostmoon Credit"] = {
104611,
},
["Trigger Aysa Wind Chamber Middle"] = {
104612,
},
["Finelar Mistwalker Credit"] = {
104613,
},
["Forcecast Trigger Aysa Wind Chamber Middle"] = {
104614,
},
["Trigger Aysa Wind Chamber Rear"] = {
104615,
},
["Forcecast Trigger Aysa Wind Chamber Rear"] = {
104616,
},
["Alimaña feliz"] = {
104619,
354102,
},
["Roll Control"] = {
104621,
105036,
105740,
105773,
105777,
},
["Create Merchant's Petition"] = {
104629,
},
["Recoger petición de mercader"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Invocar a Brisa Nocturna"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Tortura debilitadora"] = {
104678,
},
["Scouting Report 02: Force Summon Alliance Soldier"] = {
104679,
},
["Scouting Report 02: Force Summon Raccoon"] = {
104680,
},
["Inversión de jade"] = {
104681,
},
["Otra ronda"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Fragmento vorágine"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["Red jinyu"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Casco de soldado"] = {
104720,
},
["Scouting Report 04: Summon Soldier"] = {
104721,
},
["Scouting Report 04: Summon Master"] = {
104722,
},
["An Windfur Companion (Initial Summon)"] = {
104723,
},
["Hawk Wing Fire Effect"] = {
104724,
107476,
107477,
117638,
},
["Equipo de asesino"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Summon Peaceful Spirit Beast"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["Infusión de hierbas"] = {
104735,
},
["Summon Raging Beast Spirit"] = {
104736,
},
["Lanzar botella de espíritus"] = {
104737,
},
["Disparando"] = {
104739,
116413,
189100,
259174,
263397,
263701,
279640,
290203,
386192,
414549,
452681,
452689,
452694,
},
["Spirit Bottle Summon"] = {
104740,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 3"] = {
104741,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 4"] = {
104744,
},
["Vista demoníaca"] = {
104746,
186631,
},
["Sumersión de máquina topo"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["Fragmento de alma"] = {
104756,
104759,
123171,
224369,
224370,
224372,
247054,
264944,
265024,
281592,
296967,
296981,
297017,
328957,
345802,
345803,
356042,
357275,
421879,
421977,
422427,
1222385,
1223412,
1225208,
1231086,
1286765,
1286772,
1286774,
1286839,
1297886,
1309400,
},
["Teletransporte al Santuario de Dragones Esmeralda"] = {
104761,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["Teletransporte al Santuario de Dragones Bronce"] = {
104764,
},
["The Debriefing 04: Arrow"] = {
104766,
},
["Arcurion Spawn Visual"] = {
104767,
},
["Scouting Report 04: Knock Out Soldier"] = {
104769,
},
["Invocar compañero de Jian"] = {
104770,
},
["Collar State"] = {
104771,
},
["Resolución inagotable"] = {
104773,
173189,
},
["Autoinvisibilidad"] = {
104775,
},
["Summon Shadow Bunny"] = {
104782,
104866,
104867,
},
["Hoja mágica de Varo'then"] = {
104815,
104816,
104817,
104818,
104819,
},
["Hoja incrustada"] = {
104820,
104823,
109542,
422303,
},
["Arco de Magigolpe"] = {
104822,
105523,
105524,
},
["Fuego serenador"] = {
104838,
},
["Fuegos artificiales sobrecargados"] = {
104855,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Efecto de área de Dolor atroz"] = {
104876,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Furia de Shango"] = {
104888,
},
["Sangre negra de Shu'ma"] = {
104894,
110746,
},
["Birravil"] = {
104895,
},
["Sangre ensombrecida de Shu'ma"] = {
104896,
110748,
},
["Sangre carmesí de Shu'ma"] = {
104897,
110750,
},
["Sangre ácida de Shu'ma"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["Sangre cobalto de Shu'ma"] = {
104900,
105027,
110747,
},
["Sangre resplandeciente de Shu'ma"] = {
104901,
108221,
110753,
},
["Cerveza rubia explosiva"] = {
104909,
},
["Blastbarrel Crew Primer"] = {
104910,
},
["Hobgoblin iracundo"] = {
104917,
104918,
},
["Festín pandaren"] = {
104924,
104958,
105190,
},
["Toque corruptor"] = {
104939,
108101,
203150,
203180,
245746,
245748,
254602,
254604,
},
["First Mate Williams Credit"] = {
104941,
},
["Meditar"] = {
104946,
104973,
107200,
118697,
119098,
121801,
124416,
125163,
130088,
141923,
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Fade to Black"] = {
104948,
104982,
105129,
105278,
114426,
154008,
},
["Duerme Zzz"] = {
104951,
104984,
},
["Equipo de paracaidista de Alma de dragón"] = {
104953,
105008,
},
["Summon Stealth Bomber 1"] = {
104960,
},
["Drenaje vil"] = {
104961,
},
["Lazo para pandas rojos"] = {
104962,
},
["Summon Stealth Bomber 2"] = {
104966,
},
["Summon Stealth Bomber 3"] = {
104969,
},
["Summon Stealth Bomber 4"] = {
104970,
},
["Panda rojo enlazado"] = {
104971,
105512,
},
["Use Standing"] = {
104975,
114246,
123475,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Arrodillado"] = {
104978,
105591,
114247,
197227,
259299,
316094,
},
["Invocar vela"] = {
104979,
114248,
291342,
},
["Sentarse"] = {
104980,
139814,
149278,
149279,
1282505,
},
["Invocar a Zen Pao"] = {
104985,
105094,
105667,
105838,
114561,
},
["Invocar atacante mogu"] = {
104986,
},
["Summon Mogu Attacker Force Cast"] = {
104987,
},
["Agua en la cara"] = {
104988,
105142,
105604,
105719,
},
["Ofrenda de Sargeras"] = {
104998,
105009,
180106,
233458,
233459,
233460,
233461,
233462,
233463,
233464,
233465,
233466,
233467,
233468,
233469,
},
["Invocar babosa"] = {
104999,
105537,
313024,
336359,
361077,
412330,
},
["Invocar elemental"] = {
105000,
135279,
158365,
222149,
267496,
267535,
287517,
346132,
346134,
347796,
347797,
354554,
354555,
364507,
370332,
455814,
},
["Invocar globo aerostático"] = {
105002,
},
["Spawning Controller"] = {
105003,
},
["Destrozar cristal vil"] = {
105004,
},
["Cometa llameante"] = {
105007,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["50% Increased Scale"] = {
105014,
},
["To Bridge Earth and Sky"] = {
105015,
},
["Summon Pei-Zhi Actor (To Bridge Earth and Sky)"] = {
105016,
},
["Summon Apprentice Ji Alerage Companion"] = {
105017,
},
["Arco de cristal vil"] = {
105018,
},
["Force Cast - To Bridge Earth and Sky Intro"] = {
105019,
},
["See Quest Invis 2 (demon creator)"] = {
105029,
},
["Phase Transition (Fist)"] = {
105032,
},
["Sangre abrasadora"] = {
105033,
108218,
},
["[ph] Undead"] = {
105037,
},
["Hendedura abisal"] = {
105041,
140138,
140258,
186953,
189891,
},
["Summon Stealth Seat"] = {
105042,
},
["Fel Crystal Switch Glow"] = {
105046,
},
["Wisdom of the Ages ACCEPT"] = {
105049,
},
["Ping Ka Pao"] = {
105051,
},
["Summon Dust Bunny"] = {
105052,
105650,
194044,
},
["Invocar can manáfago"] = {
105053,
105054,
148736,
148855,
168023,
170129,
180150,
180213,
224503,
224504,
360610,
},
["Fel Crystal Arc Periodic"] = {
105055,
},
["Nube de humo de Zen Pao"] = {
105060,
},
["The Mission: Triggered Script"] = {
105062,
124897,
},
["The Mission: Summon Stealth Bomber 1"] = {
105063,
},
["Detect Quest Invis 4 Target"] = {
105064,
},
["Odio hirviente"] = {
105065,
105067,
105069,
444409,
444410,
444466,
},
["Tromba de misiles Arcanos"] = {
105066,
105068,
},
["Tan-Chao State"] = {
105071,
},
["Mano de Elune"] = {
105072,
109546,
},
["Licuar de arco de cristal vil"] = {
105074,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["Fel Crystal Stalker Destruction"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
368971,
},
["Tumba exánimes"] = {
105086,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Paladar sombrío"] = {
105088,
},
["Stun Phase Summon"] = {
105089,
105262,
105664,
114258,
},
["Trigger Spirit of Fire at Temple"] = {
105090,
},
["Cerveza de fuego"] = {
105091,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Nova de Fuego vil"] = {
105093,
189957,
192440,
},
["Player See Incense"] = {
105097,
},
["The Mission: Summon Stealth Seat"] = {
105099,
},
["The Mission: Summon Stealth Bomber 2"] = {
105100,
},
["The Mission: Summon Stealth Bomber 3"] = {
105101,
},
["The Mission: Summon Stealth Bomber 4"] = {
105102,
},
["Humo de incienso"] = {
105104,
},
["Clear Auras"] = {
105105,
105288,
105670,
114267,
270706,
271954,
},
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["Nube de meditación"] = {
105112,
105272,
105716,
114266,
},
["Relajarse"] = {
105114,
},
["Overseer Moxx Credit"] = {
105116,
},
["Apertura del Tan-Chao"] = {
105117,
},
["Fel Crystal Stalker Destroyed"] = {
105119,
},
["Tan-Chao Energize"] = {
105120,
},
["Cachorro de la Luna Negra"] = {
105122,
},
["A través del tiempo"] = {
105123,
105124,
105425,
105426,
},
["Meditation Bar Movement"] = {
105125,
105276,
114424,
},
["Periodic Meditation Check"] = {
105127,
105275,
105672,
114423,
},
["Meditation FAIL"] = {
105128,
105277,
114425,
},
["¡Inferno!"] = {
105141,
},
["Espejo de veramira"] = {
105147,
},
["Brumas esmeralda"] = {
105148,
209251,
},
["Golpe de Zen Pao"] = {
105153,
},
["Player Summon Critters"] = {
105164,
},
["To Bridge Earth and Sky: General Trigger to Tan-Chao"] = {
105165,
},
["Ganar misión"] = {
105167,
105317,
105669,
},
["Tan-Chao Flash"] = {
105168,
},
["Force Cast Summon Spy"] = {
105170,
},
["[DND] Spooky Vehicle Root"] = {
105172,
},
["Summon Butterfly 01"] = {
105175,
},
["Summon Butterfly 02"] = {
105176,
},
["Summon Butterfly 03"] = {
105178,
},
["Helen's Test Spell"] = {
105179,
},
["Mirror of Truesight - Innocent"] = {
105180,
},
["Mirror of Truesight - Guilty"] = {
105181,
},
["Tan-Chao State Final"] = {
105182,
},
["Summon Squirrel 01"] = {
105183,
},
["Summon Squirrel 02"] = {
105184,
},
["Summon Rabbit 01"] = {
105186,
},
["Summon Rabbit 02"] = {
105187,
},
["Tan-Chao Flash Final"] = {
105188,
},
["Fel Crystal Connector Cosmetic"] = {
105192,
},
["Gran festín pandaren"] = {
105193,
105194,
},
["Conector muerto"] = {
105201,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Summon Butterfly 04"] = {
105203,
},
["Goteo"] = {
105204,
},
["Ultraxion Cosmetic"] = {
105211,
109414,
},
["Ralentización temporal"] = {
105214,
},
["Esfera Arcana Pasivo Periódico"] = {
105217,
},
["Lanzallamas abisal"] = {
105218,
},
["Invocar espía elfa de la noche"] = {
105220,
},
["Echar un trago"] = {
105222,
},
["Residuo"] = {
105223,
120938,
122055,
145786,
145790,
248821,
295517,
323551,
323573,
328832,
},
["Night Elf Landing Boat Fire"] = {
105227,
},
["Globo verde"] = {
105228,
},
["Globo amarillo"] = {
105229,
},
["Dolor de cabeza atroz"] = {
105234,
},
["Dolor de cabeza inminente"] = {
105235,
},
["To Bridge Earth and Sky: Clear My Mogu Summons"] = {
105236,
},
["To Bridge Earth and Sky: Force Cast Clear Summons"] = {
105237,
},
["Llama inmortal"] = {
105238,
1243320,
},
["Implosión de portal de demonios"] = {
105239,
},
["Absorber sangre"] = {
105241,
105244,
279036,
},
["One Hand Clapping Initialize"] = {
105242,
},
["Invocar muro de fuego"] = {
105243,
},
["Manual de Tótem de navegación"] = {
105245,
},
["Recoger Manual de Tótem de navegación"] = {
105246,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
},
["Sangre absorbida"] = {
105248,
},
["Summon Fel Firewall Cosmetic Pulse PH"] = {
105250,
},
["To Bridge Earth and Sky: Summon Shan Jitong Actor Outro"] = {
105251,
},
["To Bridge Earth and Sky: Summon Pei-Zhi Actor Outro"] = {
105252,
},
["The Mission: Horde Cannon"] = {
105253,
105257,
105258,
},
["Tempestad helada"] = {
105256,
213083,
213085,
213130,
213131,
214191,
230330,
278487,
1235656,
1235658,
1235684,
1297738,
1297739,
1297740,
1297749,
1312759,
1312760,
},
["Atrincheramiento acuático"] = {
105259,
110317,
113836,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["Ola de hielo"] = {
105265,
105314,
111854,
120036,
120037,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Objetivo"] = {
105285,
143717,
143720,
149469,
149470,
1292917,
1292918,
},
["Hielo destrozado"] = {
105289,
396667,
408763,
},
["Invocar jefe hozen"] = {
105290,
},
["Golpe de cabecilla"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["Lanzar naba"] = {
105296,
105511,
105513,
},
["Lanzar sandía"] = {
105301,
105519,
110769,
110973,
118657,
129088,
},
["Collar cristalino"] = {
105311,
105482,
},
["Sobrecarga cristalina"] = {
105312,
1233917,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["Cólera onírica"] = {
105325,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Summon Questgiver Bunny"] = {
105330,
},
["Invocar al maestro Shang Xi"] = {
105333,
106623,
126040,
},
["Atracción de portal"] = {
105334,
105335,
105339,
105386,
105438,
105531,
},
["Sombras"] = {
105340,
151151,
151152,
173497,
305026,
},
["Hunting Channel"] = {
105353,
},
["Reata de ranchero"] = {
105355,
105402,
},
["Stag Count"] = {
105356,
},
["Agrietar armadura"] = {
105363,
105385,
198944,
},
["To Bridge Earth and Sky: Summon Shan Jitong Gate Bunny Outro"] = {
105364,
},
["Estado de puerta"] = {
105365,
},
["Plate Fly Off Left"] = {
105366,
},
["Conducto de relámpagos"] = {
105367,
105369,
105371,
105377,
275388,
275389,
275391,
275393,
275394,
318065,
415403,
467778,
468226,
},
["Tromba de orquídeas"] = {
105368,
},
["Puñetazo de orquídeas"] = {
105370,
},
["Huida"] = {
105374,
294974,
388103,
465224,
},
["Hunting Lock on Stalker"] = {
105375,
},
["Estado de horror oscurecido"] = {
105378,
},
["Hunting Cosmetic Pulse"] = {
105379,
},
["Recoger trucha"] = {
105382,
},
["Limpieza de orquídeas"] = {
105383,
},
["Plate Fly Off Right"] = {
105384,
},
["Rajadura de dragón"] = {
105387,
},
["Cosmetic - Polution Aura"] = {
105389,
},
["Estado de terror oscurecido"] = {
105390,
},
["Summon Crash Seat"] = {
105393,
},
["Quest - Teleport: Caverns of Time (LFD Compatible)"] = {
105394,
},
["Looping Ground Suck Animkit"] = {
105395,
},
["Abalanzamiento de dragón"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["Devorar de dragón"] = {
105400,
},
["Aceite electrificado"] = {
105406,
},
["Recently Shocked (DND)"] = {
105412,
},
["Vómito de crocolisco"] = {
105414,
},
["The Mission: Summon Rell Nightwind"] = {
105415,
},
["Feign Death (Drowned)"] = {
105419,
},
["Combinación de color"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Mannoroth Finale Animkit"] = {
105422,
},
["Sentencias del sabio"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Arañazo de dragón"] = {
105429,
},
["Aturdimiento demoníaco"] = {
105430,
},
["¡Proles!"] = {
105434,
},
["Socavado"] = {
105442,
135873,
135875,
135876,
},
["Calor virulento"] = {
105444,
105445,
417039,
420950,
420968,
427895,
428358,
428359,
452008,
},
["Colocar trampa"] = {
105447,
189038,
257903,
302587,
319980,
},
["Tapar madriguera"] = {
105450,
},
["Hyjal Wisp: Boss Emote 1"] = {
105452,
},
["Hyjal Wisp: Boss Emote 2"] = {
105453,
},
["Hyjal Wisp: Boss Emote 3"] = {
105454,
},
["Hyjal Wisp: Boss Emote 4"] = {
105455,
},
["Patear marmota"] = {
105456,
},
["Enojar marmota"] = {
105457,
},
["Aura marmótica"] = {
105459,
},
["Hunting Summon Circle Cosmetic"] = {
105460,
},
["Hunting Summon Circle Spawn"] = {
105462,
},
["Hunting Summon Circle Trigger"] = {
105463,
},
["Lightning Storm Cosmetic"] = {
105466,
},
["Fel Fireball Aggro"] = {
105469,
105491,
},
["Lanzar tofu hiperpicante"] = {
105471,
105503,
105504,
},
["Aura Tall - Blue"] = {
105473,
126271,
135610,
},
["Aura Tall - Red"] = {
105474,
126276,
135608,
},
["Aura Tall - Green"] = {
105475,
126267,
135611,
},
["Aura Tall - Yellow"] = {
105476,
132482,
135603,
135997,
},
["Aura Tall - Purple"] = {
105477,
126272,
135609,
151531,
},
["Aura Tall - Black"] = {
105478,
},
["Plasma ardiente"] = {
105479,
109379,
},
["Agarre ígneo"] = {
105490,
},
["Cancel Fel Fireball Aggro"] = {
105492,
},
["Presa fácil"] = {
105493,
},
["Tracked Lock on Player"] = {
105496,
},
["Puñetazo Pelaje Recio"] = {
105497,
},
["Summon Windfur Cyclone"] = {
105498,
},
["Hoguera serenadora"] = {
105499,
},
["Estado zen"] = {
105501,
1241136,
},
["Invocar a la señorita Fanny"] = {
105508,
115583,
},
["Atácame Peroth'arn"] = {
105509,
},
["Zarcillos enredadores"] = {
105510,
105563,
161559,
161560,
315175,
315176,
330897,
337097,
1282887,
1282889,
},
["Caja abierta"] = {
105518,
},
["Rescatar a marinero herido"] = {
105520,
129340,
},
["Frenesí infinito"] = {
105521,
},
["Lanzar nuevo amigo"] = {
105522,
},
["Aceleración vil"] = {
105526,
},
["Tono azul"] = {
105527,
108268,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["Explosión vil de bola de fuego"] = {
105538,
},
["Difusión de maná"] = {
105539,
108228,
110742,
},
["Camouflage End"] = {
105541,
},
["Absorber energía vil"] = {
105543,
},
["Descomposición vil"] = {
105544,
},
["Confundido vil"] = {
105545,
},
["Final exhausto"] = {
105548,
},
["Spawn Blistering Tentacle"] = {
105549,
},
["Blistering Tentacle Ride Vehicle"] = {
105550,
},
["Spawn Blistering Tentacles"] = {
105551,
},
["Item - Death Knight T13 Blood 2P Bonus"] = {
105552,
},
["Entregar semillas de loto"] = {
105553,
},
["Voluntad heroica"] = {
105554,
106108,
106175,
},
["Back to the Pen: Create Jian"] = {
105557,
},
["Back to the Pen: Create Ling"] = {
105558,
},
["Back to the Pen: Create Smelly"] = {
105559,
},
["Llamas crepusculares"] = {
105572,
105605,
105607,
105610,
105614,
105652,
105653,
105654,
105655,
105656,
105700,
109703,
109704,
302387,
302388,
302390,
},
["Piedra de alquimista zen"] = {
105574,
136197,
},
["Mannoroth Achievement Spell"] = {
105576,
},
["Brebaje apetitoso"] = {
105583,
127894,
},
["Invocar niebla inadvertida"] = {
105584,
},
["Item - Death Knight T13 Blood 4P Bonus"] = {
105587,
},
["Linaje vampírico"] = {
105588,
},
["Mouthwatering Brew - Stun and Invis"] = {
105589,
},
["Lightning Cosmetic"] = {
105592,
109405,
109406,
},
["Ebrio"] = {
105594,
128800,
},
["Begin Dream Sequence"] = {
105597,
},
["Invocar al eremita Cho"] = {
105598,
120476,
124222,
124377,
},
["Meteorito de elementium"] = {
105599,
106242,
},
["Poza emergente"] = {
105600,
105601,
105603,
424522,
424523,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Disolver sagrado"] = {
105616,
1233527,
1233824,
1244042,
1252820,
1278134,
1283589,
},
["Frasco de alquimista"] = {
105617,
114786,
},
["Fetiche chamán"] = {
105633,
105665,
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["Regresa a las Sombras"] = {
105635,
},
["Esbirros corruptos"] = {
105636,
105637,
},
["Item - Death Knight T13 DPS 4P Bonus"] = {
105646,
},
["Maestría rúnica"] = {
105647,
229684,
},
["Descarga de elementium"] = {
105651,
},
["Invocar meteorito de elementium"] = {
105658,
},
["Tajo psíquico"] = {
105671,
108922,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Elixir mántide"] = {
105681,
114755,
},
["Elixir de hozen loco"] = {
105682,
114754,
},
["Elixir de armamento"] = {
105683,
114756,
},
["Elixir de los rápidos"] = {
105684,
114759,
},
["Elixir de paz"] = {
105685,
114764,
},
["Elixir de perfección"] = {
105686,
114762,
},
["Elixir de espejos"] = {
105687,
114763,
},
["Elixir de monje"] = {
105688,
114758,
},
["Frasco de flores primaverales"] = {
105689,
114769,
116539,
},
["Confalón de Theramore"] = {
105690,
},
["Frasco del sol cálido"] = {
105691,
114771,
},
["Frasco de hojas otoñales"] = {
105693,
114772,
},
["Frasco de la Tierra"] = {
105694,
114770,
},
["Frasco de inclemencia invernal"] = {
105696,
114773,
},
["Mordisco de mur"] = {
105697,
114765,
},
["Poción de las montañas"] = {
105698,
114753,
},
["Poción de suerte superior"] = {
105699,
},
["Poción de enfoque"] = {
105701,
114782,
1246673,
1246702,
1293868,
},
["Poción del Dragón de Jade"] = {
105702,
114757,
},
["Rejuvenecimiento de alquimista"] = {
105704,
114751,
},
["Poción de poder mogu"] = {
105706,
114760,
},
["Poción Aguaoscura"] = {
105707,
114774,
},
["Inspirado"] = {
105710,
133461,
133928,
134116,
134454,
134885,
135077,
135414,
135435,
192943,
224693,
235727,
256539,
301972,
343503,
},
["Guerrero presto"] = {
105711,
},
["Sanador presto"] = {
105712,
},
["Item - Druid T13 Restoration 2P Bonus (Healing Touch and Rejuv)"] = {
105715,
},
["Item - Druid T13 Balance 4P Bonus (Starsurge)"] = {
105717,
},
["Marching Demon React"] = {
105721,
},
["Item - Druid T13 Balance 2P Bonus (Insect Swarm)"] = {
105722,
},
["Explosión de elementium"] = {
105723,
110628,
110632,
},
["Radio cohete"] = {
105724,
},
["Item - Druid T13 Feral 2P Bonus (Savage Defense and Blood In The Water)"] = {
105725,
},
["Mini Mana Bomb Visual"] = {
105729,
},
["Item - Hunter T13 2P Bonus (Steady Shot and Cobra Shot)"] = {
105732,
},
["Item - Druid T13 Feral 4P Bonus (Might of Ursoc and Stampede)"] = {
105735,
},
["Poderío de Ursoc"] = {
105737,
},
["Regeneración en masa"] = {
105739,
},
["Vigor del santo"] = {
105742,
},
["Item - Paladin T13 Holy 2P Bonus (Avenging Wrath)"] = {
105743,
},
["Item - Paladin T13 Protection 4P Bonus (Divine Guardian)"] = {
105744,
},
["Llamar draco"] = {
105748,
105749,
105750,
105916,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Easy Prey Summon"] = {
105761,
},
["Lanzar cantos"] = {
105762,
114249,
},
["Estímulo espiritual"] = {
105763,
},
["Item - Shaman T13 Restoration 2P Bonus (Mana Tide)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Calling of the Highborne Visual"] = {
105766,
},
["Potenciación virtuosa"] = {
105767,
},
["Item - Druid T13 Restoration 4P Bonus (Rejuvenation)"] = {
105770,
},
["Invocar merodeador del bosque sometido"] = {
105772,
107012,
},
["Salto temporal"] = {
105776,
105840,
109236,
385384,
404977,
409464,
},
["Despawn Wracking Pain Area"] = {
105778,
},
["Furia de los ancestros"] = {
105779,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["Acumulación de niebla"] = {
105781,
105782,
105783,
106234,
},
["Tiempo robado"] = {
105785,
105791,
377510,
377511,
406543,
},
["Item - Warlock T13 4P Bonus (Soulburn)"] = {
105787,
},
["Item - Mage T13 2P Bonus (Haste)"] = {
105788,
},
["Horror de la niebla"] = {
105789,
},
["Item - Mage T13 4P Bonus (Arcane Power, Combustion, and Icy Veins)"] = {
105790,
},
["Zona temporal"] = {
105793,
105799,
105802,
105830,
105831,
106761,
106919,
107055,
107057,
108646,
376333,
455344,
},
["Lanzar pergamino"] = {
105794,
},
["Ultraxion Gauntlet Initialize"] = {
105795,
},
["Item - Warrior T13 Arms and Fury 2P Bonus (Inner Rage)"] = {
105797,
},
["Item - Paladin T13 Holy 4P Bonus (Holy Radiance)"] = {
105798,
},
["Item - Paladin T13 Protection 2P Bonus (Judgment)"] = {
105800,
},
["Sentencia postergada"] = {
105801,
},
["Agarrar oveja"] = {
105804,
},
["Salvaguardia"] = {
105805,
379021,
},
["Vengador sagrado"] = {
105809,
},
["Summon Shang 01"] = {
105810,
},
["Summon Shang 02"] = {
105811,
},
["Item - Shaman T13 Elemental 4P Bonus (Elemental Overload)"] = {
105816,
},
["Item - Paladin T13 Retribution 4P Bonus (Zealotry)"] = {
105820,
},
["Ruptura en el tiempo"] = {
105821,
},
["See Quest Invisibility 10"] = {
105822,
},
["Presencia de Nozdormu"] = {
105823,
106027,
411076,
411079,
},
["Presencia de Alexstrasza"] = {
105825,
106028,
411069,
411071,
412351,
420291,
},
["Favor temporal"] = {
105826,
},
["Item - Priest T13 Healer 2P Bonus (Power Word: Barrier and Divine Hymn)"] = {
105827,
},
["Invocar vehículo de Mostrasz"] = {
105829,
},
["Item - Priest T13 Healer 4P Bonus (Holy Word and Power Word: Shield)"] = {
105832,
},
["Núcleo sobrecalentado"] = {
105834,
106264,
},
["Chen and Li Li: Summon Chen"] = {
105835,
},
["Chen and Li Li: Summon Li Li"] = {
105836,
},
["Chen and Li Li: Abandon"] = {
105837,
},
["Item - Priest T13 Shadow 2P Bonus (Shadow Word: Death)"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Explosión nuclear"] = {
105845,
105846,
},
["Sellar brecha de armadura"] = {
105847,
105848,
},
["Item - Rogue T13 2P Bonus (Tricks of the Trade)"] = {
105849,
},
["Tono púrpura"] = {
105850,
},
["Invocar brebaje de ensueño"] = {
105852,
},
["Torbellino de hojas"] = {
105855,
105856,
105857,
168981,
168982,
168983,
168984,
461817,
461819,
1275176,
},
["Secretos del tiempo"] = {
105864,
},
["Item - Rogue T13 4P Bonus (Shadow Dance, Adrenaline Rush, and Vendetta)"] = {
105865,
},
["Item - Shaman T13 Enhancement 2P Bonus (Maelstrom Weapon)"] = {
105866,
},
["Reúnete con Mostrasz en el Reducto Bermellón"] = {
105867,
},
["Lanzar jade"] = {
105868,
115363,
},
["Vorágine temporal"] = {
105869,
},
["Sujetando jade"] = {
105871,
},
["Item - Shaman T13 Enhancement 4P Bonus (Feral Spirits)"] = {
105872,
},
["Item - Shaman T13 Enhancement 4P Effect (Feral Spirits)"] = {
105873,
},
["Item - Shaman T13 Restoration 4P Bonus (Spiritwalker's Grace)"] = {
105876,
},
["Caminante del tiempo"] = {
105877,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Invocar al pequeño Lu"] = {
105883,
},
["Invocar a Sully"] = {
105884,
106179,
107543,
113094,
125965,
},
["Invocar a Rell"] = {
105885,
119485,
130889,
},
["Item - Warlock T13 2P Bonus (Haste)"] = {
105888,
},
["Earth Spirit Guardian Aura"] = {
105889,
},
["Invocar espíritu de la tierra"] = {
105892,
108982,
118036,
},
["Trigger Spirit of Earth at Temple"] = {
105893,
},
["Hot Air Balloon Credit"] = {
105895,
},
["Esencia de los sueños"] = {
105900,
105996,
106047,
106049,
109342,
109344,
214616,
214623,
412884,
412885,
412886,
423997,
424000,
424258,
424666,
},
["Summon Jinyu Captive Tiger match"] = {
105901,
},
["Invocar a Ikki"] = {
105902,
},
["Fuente de magia"] = {
105903,
106048,
106050,
109346,
109347,
375783,
408083,
411212,
1289630,
},
["Completamente imbuida"] = {
105904,
},
["Cuerda de prisionero jinyu"] = {
105906,
},
["Item - Warrior T13 Arms and Fury 4P Bonus (Colossus Smash)"] = {
105907,
},
["Item - Warrior T13 Protection 2P Bonus (Revenge)"] = {
105908,
},
["Escudo de furia"] = {
105909,
},
["Item - Warrior T13 Protection 4P Bonus (Shield Wall)"] = {
105911,
},
["Soltar jade"] = {
105912,
},
["Fortaleza de escudo"] = {
105914,
},
["Summon Jade Chunk"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["Cronocazador"] = {
105919,
108687,
},
["Item - Hunter T13 4P Bonus (Arcane Shot)"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Shadowcloak Illidan Helper"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["Luz mortecina"] = {
105925,
105926,
109075,
109200,
129378,
405768,
405790,
},
["Desvanecido en el Crepúsculo"] = {
105927,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Sangre regenerativa"] = {
105932,
105934,
105937,
105969,
263933,
277247,
277564,
},
["Invocar al ancestro Lusshan-Om"] = {
105938,
},
["Invocar guerrero jinyu"] = {
105940,
},
["Perch"] = {
105944,
190279,
},
["Salto del Shadopan"] = {
105946,
105947,
105948,
105949,
105950,
105951,
105952,
105953,
105954,
105955,
105956,
105957,
105958,
105959,
105965,
105966,
106165,
106166,
106167,
106168,
106169,
106170,
115414,
115415,
115416,
},
["Signal Flare Initialize"] = {
105960,
},
["Bastón de orador del agua"] = {
105961,
105970,
},
["Initial Timer"] = {
105964,
},
["Reúnete con Mostrasz en la cueva Ravenholdt"] = {
105968,
},
["Summon Camera"] = {
105971,
},
["Invocar bastón"] = {
105975,
105976,
120109,
339772,
},
["Invocar bengala"] = {
105982,
},
["Arrojar bastón"] = {
105983,
},
["Bucle temporal"] = {
105984,
105992,
413701,
452924,
},
["Hablar con el agua"] = {
105991,
106001,
},
["Falla acuática"] = {
105994,
105997,
106000,
},
["Ver hozen"] = {
105998,
},
["Lanzar bomba de pesca goblin"] = {
105999,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["Degradación"] = {
106005,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Invocar bandera"] = {
106007,
},
["Visión de Mostrasz"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Impacto de Lanzar pergamino"] = {
106018,
},
["Crear carne de basilisco Crestajade"] = {
106020,
},
["Presencia de Kalecgos"] = {
106026,
106029,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Tejehechizos"] = {
106039,
},
["Tejer hechizos"] = {
106040,
},
["Arco del Shadopan"] = {
106045,
106046,
106171,
106211,
106274,
119054,
119060,
119320,
},
["Teletransportar a todos a nave de guerra"] = {
106051,
},
["Dynamite Aura"] = {
106052,
},
["Teletransportar a uno al lomo de Alamuerte"] = {
106054,
},
["Aguas corruptoras"] = {
106055,
179538,
259320,
259751,
276166,
298760,
299271,
464607,
464633,
},
["Invocar pez"] = {
106057,
125640,
130498,
},
["Teletransportar a todos a La Vorágine"] = {
106058,
110758,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["Infiltrarse en Ravenholdt"] = {
106067,
136227,
},
["Invocar a Anduin"] = {
106077,
106176,
113714,
113825,
133981,
133992,
135298,
238700,
242028,
242160,
431921,
439072,
},
["Último defensor de Azeroth"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Calmar espíritu"] = {
106084,
424702,
},
["Play Movie - Deathwing 2"] = {
106085,
},
["Ping Splash 02"] = {
106086,
},
["Play Movie - Deathwing 1"] = {
106087,
},
["Invocar ancestro"] = {
106088,
292404,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["Teletransportar a todos a la base del Reposo del Dragón"] = {
106092,
},
["Teletransportar a todos a la Cima del Reposo del Dragón"] = {
106093,
},
["Teletransportar a uno al Ojo de la Eternidad"] = {
106094,
},
["Rescatar minero"] = {
106095,
155270,
},
["Despawn Fish"] = {
106099,
},
["Purificar a Ling"] = {
106102,
},
["Descarga de agua corruptora"] = {
106104,
},
["Descarga de agua corrupta"] = {
106105,
},
["Invocar a Ling"] = {
106107,
},
["Liberar duda"] = {
106112,
},
["Toque de la nada"] = {
106113,
},
["Ling Completion Phase"] = {
106152,
106154,
},
["Forcecast Rescue Injured Sailor"] = {
106155,
},
["Blackout into Ship Cinematic Timer Aura"] = {
106157,
},
["Jade Mine Shale Spider Ping Miners"] = {
106158,
},
["Jade Mine Shale Spider Periodic"] = {
106159,
},
["Clear Phase Aura"] = {
106164,
},
["Launch A Prince's Decision"] = {
106172,
},
["Invocar a Ren Zarpa Blanca"] = {
106177,
},
["Invocar a Lina Zarpa Blanca"] = {
106178,
},
["Invocar a Amber"] = {
106180,
452843,
452844,
},
["Nazgrim está cerca"] = {
106188,
},
["Shokia Kill Credit"] = {
106189,
},
["Gorrok Kill Credit"] = {
106190,
},
["Kiryn Kill Credit"] = {
106191,
},
["Misil de arquero panda"] = {
106197,
106202,
},
["Alerta máxima"] = {
106198,
182672,
201875,
213980,
216786,
246233,
254769,
386603,
},
["Corrupción de sangre: Muerte"] = {
106199,
},
["Corrupción de sangre: Tierra"] = {
106200,
},
["Sangre de Alamuerte"] = {
106201,
},
["Golpe con hacha de Nazgrim"] = {
106203,
},
["Kah Kah Kill Credit"] = {
106204,
},
["Invocar conductor de carro"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Corte con hacha de Nazgrim"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["Estuvo cerca"] = {
106212,
109168,
109380,
},
["Sangre de Neltharion"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["Hydrolance Splash"] = {
106216,
},
["Crear ala de brasacielo"] = {
106219,
},
["Aura de tiempo de teletransportación"] = {
106220,
109170,
109383,
},
["Skat Shoot FAIL"] = {
106221,
106481,
},
["Abandon Nazgrim"] = {
106223,
},
["Nada"] = {
106228,
151181,
424987,
},
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["Invocar gotita corrupta"] = {
106233,
106762,
121517,
123983,
},
["Lluvia erosiva"] = {
106236,
106544,
},
["Summon Ravenholdt Stalker"] = {
106237,
},
["Invocar cola"] = {
106239,
106240,
},
["Grog de Nazgrim"] = {
106243,
},
["Alliance Camp Burning Credit"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Dar grog de Nazgrim"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["Lanzar naba pintada de naranja"] = {
106263,
106266,
},
["Pulso de Hidrolanza"] = {
106267,
106319,
},
["Event Initialize"] = {
106268,
},
["Transformación de naba"] = {
106271,
},
["Max Far Clip Plane"] = {
106272,
},
["Marca de garra"] = {
106273,
},
["Trigger Master Li Fei, Fight Completion"] = {
106275,
},
["Li Li's Day Off: Summon Li Li"] = {
106276,
132102,
},
["Remove Quest Invis Detection 3"] = {
106279,
},
["Summon Fire Central Temple Turn-in Controller"] = {
106282,
},
["Reuniendo agua fangosa"] = {
106284,
106318,
},
["Summon Outhouse Hozu"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozu 01"] = {
106289,
},
["Extraer duda"] = {
106290,
},
["Ping Hozu 02"] = {
106291,
},
["Derramar agua fangosa"] = {
106292,
},
["Reunir agua fangosa"] = {
106294,
106309,
},
["Ping Hozu 03"] = {
106295,
},
["Ping Hozu 04"] = {
106296,
},
["Intentando volar"] = {
106297,
109169,
109381,
},
["Beer Color (Cosmetic, Test)"] = {
106616,
},
["Aura de tiempo de teletransportación - Volar"] = {
106298,
109171,
109384,
},
["Habla de Alamuerte"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["Rugido de Alamuerte"] = {
106302,
},
["Ping Hozu KILL"] = {
106303,
},
["Ping Hozu 05"] = {
106305,
},
["Thow Poop"] = {
106306,
},
["Jade Mines Arrival Event: Summon Controller / Trigger Cooldown"] = {
106308,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 1"] = {
106311,
},
["Summon Earth Central Temple Turn-in Controller"] = {
106313,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 2"] = {
106316,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 3"] = {
106317,
},
["Jade Mines Arrival Event: Summon Dust Bunny"] = {
106320,
},
["Summon Player Vehicle"] = {
106321,
188041,
},
["Player Enter Vehicle"] = {
106322,
},
["Lanzar bomba de metano"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["Arrastrar"] = {
106329,
106331,
106334,
115575,
185642,
185651,
220437,
220440,
227783,
227790,
227799,
267973,
289550,
289551,
289553,
289690,
351320,
351328,
351330,
395744,
395745,
397783,
397785,
434006,
434010,
474682,
},
["Embate de tornado"] = {
106330,
106332,
106345,
106352,
},
["Great Minds Drink Alike: Summon Mudmug"] = {
106336,
},
["Jade Mines Arrival Event: Cooldown"] = {
106341,
},
["Jade Mines Arrival Event: Camera Shake"] = {
106346,
},
["Force Cast - Jade Mines Arrival Event"] = {
106347,
},
["Clawblade Visual Aura"] = {
106353,
},
["Aiyu Visual Aura"] = {
106354,
},
["Armadura de batalla de Chufa"] = {
106356,
},
["Monstruosidad inestable"] = {
106372,
106376,
106377,
106378,
106379,
106380,
106381,
106390,
},
["Inestabilidad creciente"] = {
106373,
},
["Inestabilidad Crepuscular"] = {
106374,
106375,
109176,
},
["Summon Hozu with Fish 1"] = {
106386,
},
["Evento de pescado"] = {
106387,
},
["Erupción Crepuscular"] = {
106388,
},
["Summon Hozu with Fish (forcecast)"] = {
106392,
},
["Inestabilidad máxima"] = {
106395,
},
["Embate Crepuscular"] = {
106401,
107586,
107588,
107589,
107927,
},
["Summon Hozu with Fish 2"] = {
106405,
},
["Summon Hozu with Fish 3"] = {
106406,
},
["Summon Hozu with Fish 2 (forcecast)"] = {
106407,
},
["Summon Hozu with Fish 3 (forcecast)"] = {
106408,
},
["Conversación con Anduin"] = {
106410,
},
["Summon Rivett EVENT"] = {
106411,
},
["Trigger Conversing with Anduin"] = {
106412,
},
["Brote de Fuego"] = {
106414,
106547,
106551,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["Vínculo espiritual"] = {
106418,
143723,
143724,
144038,
214914,
336726,
338060,
},
["Golpe de palma"] = {
106421,
128435,
},
["Palma incapacitadora"] = {
106422,
},
["Desatar vibraciones"] = {
106423,
},
["Ready Methane Bomb 03"] = {
106424,
},
["Ready Methane Bomb 01"] = {
106426,
},
["Golpe de cien manos"] = {
106427,
106428,
},
["Patada de tornado"] = {
106433,
106434,
182675,
182677,
196085,
196086,
196087,
},
["Patada voladora"] = {
106439,
110279,
110283,
110646,
110647,
114487,
114488,
118411,
124002,
196052,
197372,
},
["Taumaturgo presto"] = {
106442,
},
["Pícaro presto"] = {
106443,
},
["Ready Methane Bomb 02"] = {
106445,
},
["Estilo de parada"] = {
106447,
106454,
106844,
},
["Efecto de parada"] = {
106455,
},
["Presencia de Ysera"] = {
106456,
106457,
411091,
411103,
},
["Spirit Grasp Summon"] = {
106458,
},
["Spirit Grasp Mimic"] = {
106459,
},
["Spirit Grasp Mimic Effect"] = {
106460,
},
["Invocar agua"] = {
106462,
106526,
195234,
246232,
},
["La Soñadora"] = {
106463,
},
["Entrar en el Sueño"] = {
106464,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["Sueño"] = {
106466,
221635,
},
["An Windfur Cat prompt"] = {
106468,
},
["Invocar táctico jinyu"] = {
106478,
106529,
106541,
106542,
106543,
},
["Summon Jinyu Aura 01"] = {
106479,
},
["Spirit Grasp Tractor Beam"] = {
106480,
},
["Disparo de duende"] = {
106483,
},
["Legacy: Summon Chen"] = {
106484,
},
["Legacy: Summon Li Li"] = {
106485,
},
["Legacy: Summon Mudmug"] = {
106486,
},
["Legacy: Summon Clone"] = {
106487,
},
["Maniobra de agarre"] = {
106488,
106489,
106499,
106500,
123439,
123440,
},
["Legacy: Summon Controller"] = {
106491,
},
["Cosmetic - Throw Knife"] = {
106492,
},
["Summon Jinyu Aura 02"] = {
106495,
},
["Summon Jinyu Aura 03"] = {
106496,
},
["Trigger Cental Brazier Fire Change"] = {
106497,
},
["Oscuridad amenazante"] = {
106498,
109231,
262630,
262634,
262637,
277578,
277580,
277581,
1253325,
1253327,
},
["Cosmetic - Combat Attack 1H (Blocked)"] = {
106501,
},
["Cosmetic - Combat Attack Offhand (Blocked)"] = {
106502,
},
["Cosmetic - Combat Special (w Impact)"] = {
106504,
},
["Cosmetic - Combat Attack Offhand (w Impact)"] = {
106505,
},
["Cosmetic - Sit Zzz Breakable"] = {
106507,
},
["Mirar a la izquierda"] = {
106509,
},
["Encarar centro-izquierda"] = {
106510,
},
["Encarar centro-derecha"] = {
106511,
},
["Mirar a la derecha"] = {
106512,
},
["Face Trigger"] = {
106513,
},
["Trabazón de espíritu"] = {
106514,
106539,
},
["Summon Jinyu Aura 00a"] = {
106515,
},
["Summon Jinyu Aura 00b"] = {
106516,
},
["Summon Jinyu Aura 00c"] = {
106517,
},
["Fuente corrupta"] = {
106518,
},
["Corromper fuente"] = {
106519,
},
["Summon Shokia EVENT"] = {
106520,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Reclamar cuerpo"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
},
["Ping Shokia"] = {
106536,
},
["Objetivos iniciales de Shokia"] = {
106540,
},
["Hinchar"] = {
106546,
},
["Broken Dreams: Teleport In"] = {
106552,
},
["Broken Dreams: Summon Master"] = {
106553,
},
["Broken Dreams: Summon Chen Vehicle"] = {
106554,
},
["Historia de Chen"] = {
106555,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Failure Timer Aura"] = {
106558,
},
["Brebaje chorreante"] = {
106560,
114380,
114381,
},
["Rezón"] = {
106561,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Invocar cuerda de rezón"] = {
106566,
},
["I am a Grappling Hook"] = {
106567,
},
["An Windfur Finale (Summon)"] = {
106570,
},
["Forcecast Summon An Windfur"] = {
106572,
},
["Bigger Fish to Fry: Summon Warrior"] = {
106573,
},
["Bigger Fish to Fry: Summon Healer"] = {
106574,
},
["Bigger Fish to Fry: Summon Caster"] = {
106575,
},
["Bigger Fish to Fry: Summon Melee"] = {
106576,
},
["Update Area Triggers"] = {
106584,
133355,
},
["Wall Off PH"] = {
106586,
},
["Hora de depredar"] = {
106590,
106592,
106601,
106626,
106933,
106934,
},
["Li Li's Day Off: Summon Chen"] = {
106599,
},
["Spirit Grasp Valid Target Aura"] = {
106602,
},
["Summon Balloon Arrival Controller"] = {
106603,
},
["Forcecast Summon Balloon Arrival Controller"] = {
106604,
},
["Broken Dreams: Summon Gao"] = {
106605,
},
["Reventar burbuja"] = {
106612,
411643,
},
["Brew Barrel Ride"] = {
106614,
},
["Espíritu controlado"] = {
106615,
},
["Broken Dreams: Summon Beer Elemental"] = {
106618,
},
["Beer Beam (Cosmetic, Test)"] = {
106619,
},
["Protección del bastón de jade"] = {
106620,
},
["Planting Stave Credit"] = {
106625,
},
["Broken Dreams: Force Summon Beer Elemental"] = {
106627,
},
["Broken Dreams: Summon Wuk-Wuk"] = {
106628,
},
["Broken Dreams: Force Summon Wuk-Wuk"] = {
106629,
},
["Broken Dreams: Summon Beer-Crazed Verming"] = {
106630,
},
["Broken Dreams: Force Summon Beer-Crazed Verming"] = {
106631,
},
["Machaque de espíritu"] = {
106633,
191709,
191710,
},
["Liberar espíritus"] = {
106637,
},
["Forja con agua"] = {
106640,
},
["Acero giratorio"] = {
106645,
106646,
106699,
106706,
162516,
174017,
174024,
174606,
174611,
450991,
451214,
},
["Rolling Barrel Cosmetic"] = {
106647,
},
["Explosión de cerveza"] = {
106648,
106784,
107351,
233413,
233415,
233416,
239177,
239930,
},
["Bengala hozen"] = {
106650,
},
["Ida de coco"] = {
106651,
115978,
125361,
125362,
125363,
},
["Residuo de sha"] = {
106653,
143459,
395828,
395829,
395838,
},
["Sombrero de fiesta hozen 1"] = {
106655,
},
["Vientos transportadores"] = {
106663,
106664,
106666,
106668,
106669,
106670,
106671,
106672,
106673,
106674,
106675,
106676,
106677,
106678,
113025,
113167,
113168,
113169,
113170,
113171,
},
["Forcecast Fire Turn-in Statue/Brazier Change"] = {
106665,
},
["Trigger Cental Statue Earth Change"] = {
106667,
},
["Corrupt Water Cosmetic"] = {
106679,
},
["Liberar bastón"] = {
106680,
},
["Llamar bastón"] = {
106681,
},
["Retorno de bastón"] = {
106682,
},
["Trigger Spirit of Water BEFORE Temple"] = {
106683,
},
["Forcecast Water Spirit Turn-in Trigger"] = {
106684,
},
["Forcecast Earth Turn-in Statue Change"] = {
106686,
},
["Trigger Spirit of Water at Temple"] = {
106688,
},
["Senda de los puños implacables"] = {
106695,
},
["Puño implacable"] = {
106696,
},
["Strike Effect"] = {
106697,
106983,
},
["Tragado"] = {
106698,
106793,
},
["Evasiva"] = {
106709,
140759,
},
["Desconocido"] = {
106727,
},
["Voluntad marchita"] = {
106736,
136822,
},
["Teletransporte del Shadopan"] = {
106738,
106743,
106749,
106750,
},
["Azote de ola"] = {
106739,
},
["Reflejo exacto del Shadopan"] = {
106742,
106747,
106748,
},
["Invocar barril de espíritus enfadados"] = {
106751,
},
["Invocar espíritu enfadado"] = {
106752,
},
["Pandriarch Alerage Defeated"] = {
106753,
},
["Taxi: Dawnblossom to Emperor's Omen"] = {
106758,
},
["General Trigger to Shen-zin Su"] = {
106759,
},
["Lanzar Vara Enzarzada"] = {
106763,
},
["Cesta de lotos"] = {
106764,
130956,
},
["Invocar terror de elementium"] = {
106765,
},
["Terror de elementium"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
},
["Libre del sha"] = {
106770,
},
["Aguas purificadoras"] = {
106771,
117250,
117268,
117283,
117309,
204247,
204248,
333188,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["Combate honorable"] = {
106773,
106774,
},
["Invocar tentáculo empalador"] = {
106775,
},
["Tentáculo empalador"] = {
106776,
106777,
},
["Corrupted Waters NOT READY"] = {
106778,
},
["Carpe Diem: Summon Warrior"] = {
106779,
},
["Carpe Diem: Summon Healer"] = {
106780,
},
["Carpe Diem: Summon Caster"] = {
106781,
},
["Carpe Diem: Summon Melee"] = {
106782,
},
["Carpe Diem: Guardian Aura"] = {
106783,
},
["Fair Far Clip"] = {
106786,
},
["Imbuido de jalapeños"] = {
106787,
},
["Tesoro destellante"] = {
106788,
},
["Metralla"] = {
106789,
106791,
106794,
106818,
135593,
165951,
176306,
247044,
248238,
342690,
407313,
472712,
472727,
472728,
472751,
472755,
},
["Hoptallus Intro Sound"] = {
106790,
},
["Gauntlet Spell Right"] = {
106792,
},
["Unyielding Fists 01: Summon Vehicle"] = {
106796,
},
["Esencia de jade"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["Alumna Yufi"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Base Visual"] = {
106814,
},
["Gauntlet Spell Left"] = {
106815,
},
["Syra Cerveza Colérica"] = {
106816,
},
["Maestro calígrafo Wei"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["Lanzar chi"] = {
106825,
},
["Hojas de humo"] = {
106826,
106827,
},
["Golpe del Dragón de Jade"] = {
106841,
},
["Activar resguardo"] = {
106842,
106849,
106850,
},
["Acumulador de sangre corrupta"] = {
106843,
},
["Sapo en botella"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Cerveza de apagón"] = {
106851,
114930,
},
["Golpe de Puños de furia"] = {
106854,
},
["Patada del dragón"] = {
106856,
},
["Desmayo borrachil"] = {
106857,
173039,
},
["Fermentar"] = {
106859,
114451,
},
["Patada del Dragón de Jade"] = {
106864,
},
["Púa de sha"] = {
106871,
106877,
117010,
117011,
},
["Machaque desorientador"] = {
106872,
},
["Serpent Dance Trigger"] = {
106878,
},
["Jade Serpent Wave Stalker Periodic"] = {
106879,
},
["Dragon Setup, Shrink"] = {
106881,
110969,
},
["Jade Serpent Dance Trigger"] = {
106882,
},
["Jade Serpent Wave Stalker Search"] = {
106883,
},
["Dragon Setup, Stun"] = {
106884,
},
["Recoger huevo de pagaza"] = {
106890,
},
["Recoger huevo de grulla"] = {
106892,
},
["Sentir enemigos"] = {
106894,
},
["Invocar Dragón de Jade"] = {
106895,
108107,
115974,
142685,
},
["Alma de jade"] = {
106909,
},
["Unyielding Fists: Summon Bamboo Stack"] = {
106911,
},
["Unyielding Fists: Summon Wood Stack"] = {
106912,
},
["Unyielding Fists: Summon Stone Stack"] = {
106913,
},
["Veneno ponzoñoso"] = {
106918,
126475,
223057,
223062,
235652,
267410,
1298887,
},
["Regenerar"] = {
106920,
114419,
143356,
339029,
339049,
361672,
365110,
365227,
},
["Salud de Dragón de Jade"] = {
106924,
},
["Mordedura acuciante"] = {
106925,
183232,
260373,
},
["Aura de choque"] = {
106926,
},
["Serpent Wave Summon (S)"] = {
106928,
},
["Serpent Wave Summon (E)"] = {
106930,
},
["Serpent Wave Summon (W)"] = {
106931,
},
["Producto de la duda"] = {
106935,
106936,
106937,
117731,
},
["Ola del dragón"] = {
106938,
},
["Serpent Wave Visual"] = {
106939,
},
["Trigger Concentration"] = {
106940,
},
["Sombras de destrucción"] = {
106942,
106944,
},
["Trigger Aspect Buffs"] = {
106943,
},
["Corazón de río rígido"] = {
106947,
},
["Corazón de río tormentoso"] = {
106948,
},
["Corazón de río chispeante"] = {
106949,
},
["Corazón de río sólido"] = {
106950,
},
["Jade salvaje brumoso"] = {
106953,
},
["Jade salvaje penetrante"] = {
106954,
},
["Jade salvaje de relámpagos"] = {
106955,
},
["Jade salvaje de sensei"] = {
106956,
},
["Jade salvaje refulgente"] = {
106957,
},
["Jade salvaje zen"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["Jade salvaje equilibrado"] = {
106960,
},
["Jade salvaje intenso"] = {
106961,
},
["Jade salvaje turbio"] = {
106962,
},
["Update Phase, Only in Central Chamber"] = {
106963,
},
["Trigger Denalan, Moss-Twined Heart Turn-in"] = {
106967,
},
["Trigger Denalan, Glowing Fruit Turn-in"] = {
106968,
},
["Trigger Denalan, Shimmering Frond Turn-in"] = {
106969,
},
["Trigger Denalan, Denalans Earth Turn-in"] = {
106970,
},
["Unyielding Fists: Break Bamboo Stack"] = {
106971,
},
["Flecha de fuego"] = {
106972,
106973,
106979,
106992,
131241,
},
["Static Charge Power Bar"] = {
106974,
},
["Unyielding Fists: Break Wood Stack"] = {
106977,
},
["Unyielding Fists: Break Stone Stack"] = {
106978,
},
["Unyielding Fists 02: Summon Vehicle"] = {
106980,
},
["Unyielding Fists 03: Summon Vehicle"] = {
106981,
},
["Serpent Wave Summon Controller"] = {
106982,
},
["Convocar relámpagos"] = {
106984,
107202,
262983,
309717,
309727,
},
["Unyielding Fists 01: Summon Master"] = {
106985,
},
["Unyielding Fists 02: Summon Master"] = {
106986,
},
["Unyielding Fists 03: Summon Master"] = {
106987,
},
["Quest Launch: This is Zit"] = {
106990,
},
["Elementium Meteor Transform"] = {
106991,
110663,
},
["Jade Serpent Wave Trail Summon"] = {
106993,
},
["Jade Serpent Wave Search"] = {
106994,
},
["Jade Serpent Wave Summon Controller"] = {
106995,
},
["Preparación de guerra de Fuerte Makaku"] = {
106997,
},
["Jade Serpent Wave Visual"] = {
107002,
},
["See Red Bang: This is Zit"] = {
107005,
},
["Red Bang: This is Zit"] = {
107006,
},
["Kill Credit: The Scryer's Dilemma"] = {
107007,
},
["Cancel Aura - See Red Bang: This is Zit"] = {
107008,
},
["Atacar a Aspectos"] = {
107018,
},
["Portero"] = {
107019,
114809,
114810,
1282959,
1301666,
1301671,
1301687,
},
["Cosmetic - Throw Goblin Fisher"] = {
107020,
},
["Cosmetic - Exploded Fish"] = {
107023,
},
["Cosmetic - Dynamite Aura"] = {
107025,
},
["Empalar Aspecto"] = {
107026,
107029,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["Corrupción del sha"] = {
107034,
107052,
111237,
111785,
115086,
116318,
117052,
120000,
123947,
124055,
124337,
124429,
125270,
125283,
126348,
126618,
126625,
127731,
127887,
128099,
128220,
128240,
131045,
131530,
142872,
142885,
142889,
142891,
142892,
142893,
143579,
143580,
143708,
143869,
143870,
146042,
146049,
397887,
},
["Explosión de jade"] = {
107035,
107048,
},
["Combate crítico"] = {
107043,
},
["Ilusión acuática"] = {
107044,
},
["Golpe empalador"] = {
107047,
121479,
},
["Ola del Dragón de Jade"] = {
107053,
118540,
119508,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Teach Summon Lashtail Hatchling"] = {
107066,
},
["Escalar muralla"] = {
107068,
107069,
107070,
109910,
},
["Chispa llameante"] = {
107071,
107135,
},
["Epicúreo"] = {
107072,
444970,
},
["Gastronomía"] = {
107073,
},
["Paz interior"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["Mullido"] = {
107076,
},
["Fluido viscoso"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["Palma fulminante"] = {
107079,
},
["Abrazo del Destructor"] = {
107082,
},
["Odio"] = {
107084,
107085,
118328,
118524,
190830,
190833,
190836,
202862,
382419,
},
["Teach Summon Panther Cub"] = {
107086,
},
["Neblina de odio"] = {
107087,
107217,
},
["Teach Summon Balloon - ALLIANCE"] = {
107089,
},
["Teach Summon Balloon - HORDE"] = {
107090,
},
["Pick a Player"] = {
107097,
},
["Misil de fuego de jade"] = {
107098,
},
["Jade Fire Summon"] = {
107103,
},
["Jade Fire Periodic"] = {
107108,
},
["Flores"] = {
107117,
160083,
},
["Caparazón indestructible"] = {
107118,
},
["Kill ALL the Mantid Flyers!"] = {
107124,
},
["Faction Override"] = {
107132,
115621,
128361,
160505,
},
["Sha Amalgamation First Transformation"] = {
107134,
},
["Embozo magnético"] = {
107140,
},
["Muro de luz activado"] = {
107141,
107145,
},
["Send Event to Lorna"] = {
107142,
},
["Lorna Ping for Players"] = {
107143,
},
["Explosivos mántides"] = {
107144,
},
["Caparazón roto"] = {
107146,
111742,
126035,
442992,
},
["Asesina Lorna"] = {
107147,
},
["Deflagración de munición mántide"] = {
107153,
107197,
107215,
113654,
113655,
120552,
},
["Sobrecarga de Embozo magnético"] = {
107174,
},
["Ilusión ígnea"] = {
107175,
},
["Sha Fountain Visual"] = {
107184,
},
["Munición mántide"] = {
107188,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Destrero de Tyrael"] = {
107203,
},
["Explosión picante"] = {
107205,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["Explosión de munición mántide"] = {
107216,
120551,
},
["Broken Rope Cosmetic (for bug)"] = {
107219,
},
["Rope Cosmetic"] = {
107221,
129157,
132777,
141148,
},
["Rayos de fuego solar"] = {
107223,
},
["Summon Spitfire Mantid"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["Vientos sepultadores"] = {
107272,
107273,
107274,
107275,
107279,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["Succionar energía"] = {
107283,
111004,
111005,
111006,
155873,
155881,
228342,
228362,
274095,
406981,
1303594,
1303596,
},
["Clear Static Charge"] = {
107292,
},
["Barra de plátanos"] = {
107297,
},
["Mente de la colmena"] = {
107314,
107324,
308166,
313707,
},
["Jadificado"] = {
107339,
125410,
},
["Invocar protectorado de la colmena"] = {
107345,
107346,
},
["Banana Bar Remove"] = {
107347,
},
["Sol"] = {
107349,
137075,
222081,
},
["Floor Scroll"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["Enjambre estridente"] = {
107354,
111600,
111611,
111643,
111644,
},
["Odio en aumento"] = {
107356,
107357,
127471,
},
["Práctica de bombardeo jinyu"] = {
107358,
},
["Energía de jade"] = {
107384,
111452,
},
["Shoe on Head"] = {
107393,
},
["Paracaídas hozen"] = {
107394,
},
["Rodar"] = {
107427,
109131,
109132,
110652,
113512,
127725,
131656,
131956,
131957,
131961,
132015,
132815,
170686,
173400,
173485,
194427,
271823,
286427,
286428,
290029,
290035,
301122,
301142,
327007,
361138,
361458,
361459,
427026,
436457,
439082,
458584,
458585,
},
["Patada del sol naciente"] = {
107428,
125150,
127734,
130784,
138713,
164390,
165145,
172783,
178341,
185099,
190823,
203858,
242006,
262840,
282285,
282286,
283771,
288152,
458593,
458594,
1296687,
},
["Guardián de la Tierra"] = {
107455,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["Teletransportación temporal"] = {
107493,
471454,
},
["Sha Amalgamation North Missile"] = {
107494,
},
["Cancel See Quest Invis 1"] = {
107498,
},
["<DND> Monk Energy Driver"] = {
107500,
},
["Perdiendo velocidad"] = {
107513,
},
["Ganando velocidad"] = {
107514,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
},
["Grifo espectral"] = {
107516,
},
["Jinete del viento espectral"] = {
107517,
},
["1Marcio's Test Spell [DNL]"] = {
107520,
},
["Evacuation Orders: Summon Yoon"] = {
107524,
132044,
},
["Evacuation Orders: Summon Ying"] = {
107525,
},
["Evacuation Orders: Summon Huizhong"] = {
107527,
},
["Llamas castigadoras"] = {
107532,
107536,
},
["Misil de asedio de Morchok"] = {
107541,
110307,
},
["Invocar a Nodd"] = {
107542,
},
["Evacuation Orders: Summon Zhang"] = {
107546,
},
["Mishka Credit"] = {
107548,
},
["Abandon: Against All Odds"] = {
107549,
},
["Desvaído"] = {
107550,
},
["Defender el Reposo del Dragón"] = {
107576,
110763,
},
["Atacar el Reposo del Dragón"] = {
107577,
110768,
},
["Carga de hojas"] = {
107594,
107595,
124277,
124278,
124283,
124288,
124290,
124291,
124307,
124312,
124317,
124327,
124330,
128239,
216035,
216036,
256644,
271877,
271878,
271881,
271896,
},
["Alejandrita equilibrada"] = {
107598,
},
["Alejandrita refulgente"] = {
107599,
},
["Alejandrita energizada"] = {
107600,
},
["Alejandrita fuerte"] = {
107601,
},
["Alejandrita dentada"] = {
107602,
},
["Alejandrita de relámpagos"] = {
107604,
},
["Alejandrita brumosa"] = {
107605,
},
["Alejandrita liviana"] = {
107606,
},
["Alejandrita penetrante"] = {
107607,
},
["Alejandrita enjundiosa"] = {
107608,
},
["Alejandrita radiante"] = {
107609,
},
["Alejandrita regia"] = {
107610,
},
["Alejandrita de sensei"] = {
107611,
},
["Alejandrita destrozada"] = {
107612,
},
["Alejandrita resistente"] = {
107613,
},
["Alejandrita turbia"] = {
107614,
},
["Alejandrita intensa"] = {
107615,
},
["Alejandrita zen"] = {
107616,
},
["Lapislázuli rígido"] = {
107617,
},
["Alex Good Dragon Soul Beam"] = {
107618,
},
["Lapislázuli sólido"] = {
107619,
},
["Lapislázuli chispeante"] = {
107620,
},
["Lapislázuli tormentoso"] = {
107621,
},
["Granate pandaren llamativo"] = {
107622,
},
["Granate pandaren luminoso"] = {
107623,
},
["Granate pandaren delicado"] = {
107624,
},
["Granate pandaren ostentoso"] = {
107625,
},
["Granate pandaren preciso"] = {
107626,
},
["Pistacita de precisión"] = {
107627,
},
["Pistacita del defensor"] = {
107628,
},
["Pistacita con grabados"] = {
107630,
},
["Pistacita destellante"] = {
107631,
},
["Pistacita de guardián"] = {
107632,
},
["Pistacita misteriosa"] = {
107633,
},
["Pistacita purificada"] = {
107634,
},
["Pistacita reprensiva"] = {
107635,
},
["Pistacita cambiante"] = {
107636,
},
["Pistacita soberana"] = {
107637,
},
["Pistacita intemporal"] = {
107638,
},
["Pistacita velada"] = {
107639,
},
["Piedrasol fracturada"] = {
107640,
},
["Piedrasol mística"] = {
107641,
},
["Piedrasol rápida"] = {
107642,
},
["Piedrasol lisa"] = {
107643,
},
["Piedrasol sutil"] = {
107644,
},
["Ópalo tigre adepto"] = {
107645,
},
["Ópalo tigre sagaz"] = {
107646,
},
["Ópalo tigre de Campeón"] = {
107647,
},
["Ópalo tigre artesano"] = {
107648,
},
["Ópalo tigre mortal"] = {
107649,
},
["Ópalo tigre diestro"] = {
107650,
},
["Ópalo tigre fiero"] = {
107651,
},
["Ópalo tigre refinado"] = {
107652,
},
["Ópalo tigre con inscripciones"] = {
107653,
},
["Ópalo tigre cortante"] = {
107654,
},
["Ópalo tigre luciente"] = {
107655,
},
["Ópalo tigre pulido"] = {
107656,
},
["Ópalo tigre pujante"] = {
107657,
},
["Ópalo tigre temerario"] = {
107658,
},
["Ópalo tigre resuelto"] = {
107659,
},
["Ópalo tigre rutilante"] = {
107660,
},
["Ópalo tigre habilidoso"] = {
107661,
},
["Ópalo tigre espléndido"] = {
107662,
},
["Ópalo tigre incondicional"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Ópalo tigre tenue"] = {
107665,
},
["Ópalo tigre cruel"] = {
107666,
},
["Ópalo tigre empecinado"] = {
107667,
},
["Rayo de Alma de dragón maligno"] = {
107668,
},
["Ashyo's Vision: Summon Yue Actor"] = {
107669,
},
["Hunting Lock on Player"] = {
107670,
},
["Hidden Master: Summon Lin"] = {
107673,
},
["Sleep Emote"] = {
107674,
112925,
},
["Explosión de rayo de Alma de dragón maligno"] = {
107680,
},
["Teleport Players - Courtyard Portal 1"] = {
107686,
},
["Teleport Players - Courtyard Portal 2"] = {
107687,
},
["Teleport Players - Courtyard Portal 3"] = {
107688,
},
["Teleport Players - Courtyard Boss"] = {
107689,
},
["Teletransportar jugadores al palacio de Azshara"] = {
107690,
},
["Teleport Players - Well of Eternity"] = {
107691,
109885,
},
["Amatista imperial de precisión"] = {
107693,
},
["Amatista imperial del defensor"] = {
107694,
},
["Amatista imperial con grabados"] = {
107695,
},
["Amatista imperial destellante"] = {
107696,
},
["Amatista imperial de guardián"] = {
107697,
},
["Amatista imperial misteriosa"] = {
107698,
},
["Amatista imperial purificada"] = {
107699,
},
["Amatista imperial reprensiva"] = {
107700,
},
["Amatista imperial cambiante"] = {
107701,
},
["Amatista imperial soberana"] = {
107702,
},
["Amatista imperial intemporal"] = {
107703,
},
["Amatista imperial velada"] = {
107704,
},
["Rubí primordial llamativo"] = {
107705,
},
["Rubí primordial luminoso"] = {
107706,
},
["Rubí primordial delicado"] = {
107707,
},
["Rubí primordial ostentoso"] = {
107708,
},
["Rubí primordial preciso"] = {
107709,
},
["Resplandor solar fracturado"] = {
107710,
},
["Resplandor solar místico"] = {
107711,
},
["Resplandor solar rápido"] = {
107712,
},
["Resplandor solar liso"] = {
107713,
},
["Resplandor solar sutil"] = {
107714,
},
["Ónice bermellón adepto"] = {
107715,
},
["Ónice bermellón sagaz"] = {
107716,
},
["Ónice bermellón de Campeón"] = {
107717,
},
["Ónice bermellón artesano"] = {
107718,
},
["Ónice bermellón mortal"] = {
107719,
},
["Ónice bermellón diestro"] = {
107720,
},
["Ónice bermellón fiero"] = {
107721,
},
["Ónice bermellón refinado"] = {
107722,
},
["Ónice bermellón con inscripciones"] = {
107723,
},
["Ónice bermellón cortante"] = {
107724,
},
["Ónice bermellón luciente"] = {
107725,
},
["Ónice bermellón pulido"] = {
107726,
},
["Ónice bermellón pujante"] = {
107727,
},
["Ónice bermellón temerario"] = {
107728,
},
["Ónice bermellón resuelto"] = {
107729,
},
["Ónice bermellón rutilante"] = {
107730,
},
["Ónice bermellón habilidoso"] = {
107731,
},
["Ónice bermellón espléndido"] = {
107732,
},
["Ónice bermellón incondicional"] = {
107733,
},
["Ónice bermellón tenue"] = {
107734,
},
["Ónice bermellón cruel"] = {
107735,
},
["Ónice bermellón empecinado"] = {
107736,
},
["Jade salvaje energizado"] = {
107737,
},
["Jade salvaje fuerte"] = {
107738,
},
["Jade salvaje dentado"] = {
107739,
},
["Jade salvaje liviano"] = {
107740,
},
["Jade salvaje enjundioso"] = {
107742,
},
["Jade salvaje radiante"] = {
107743,
},
["Jade salvaje regio"] = {
107744,
},
["Jade salvaje destrozado"] = {
107745,
},
["Jade salvaje resistente"] = {
107746,
},
["Cerveza robada"] = {
107747,
},
["Diamante primigenio ágil"] = {
107753,
},
["Diamante primigenio austero"] = {
107754,
},
["Diamante primigenio ardiente"] = {
107756,
},
["Diamante primigenio destructivo"] = {
107757,
},
["Diamante primigenio refulgente"] = {
107758,
},
["Diamante primigenio de ascuas"] = {
107759,
},
["Diamante primigenio enigmático"] = {
107760,
},
["Evadir"] = {
107761,
260135,
402620,
425857,
425860,
1217201,
1217204,
1217205,
1233678,
1233798,
1284461,
1324278,
},
["Diamante primigenio eterno"] = {
107762,
},
["Diamante primigenio apresurado"] = {
107763,
},
["Diamante primigenio de desamparo"] = {
107764,
},
["Diamante primigenio impasible"] = {
107765,
},
["Diamante primigenio potente"] = {
107766,
},
["Diamante primigenio resonante"] = {
107767,
},
["Diamante primigenio revitalizante"] = {
107768,
},
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Muerte instantánea del Anillo de la Tierra"] = {
107772,
107773,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Fuego de motor"] = {
107799,
1312420,
},
["Ralentizar las arenas"] = {
107804,
109842,
109844,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword"] = {
107810,
},
["Invocar dragón azur juguetón"] = {
107811,
},
["Invocar tentáculo de los Antiguos"] = {
107818,
109838,
109840,
},
["Hablando de rabia"] = {
107821,
109856,
109858,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["¡Nadie pasará!"] = {
107825,
},
["Ashyo's Vision: Force Cast - Summon Yue Actor"] = {
107826,
},
["Explosión de corrupción"] = {
107831,
109851,
109854,
},
["Item - Dragon Soul - Proc - Int Hit Dagger"] = {
107832,
},
["See Quest Invis 3 (Demon Creator)"] = {
107834,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H"] = {
107836,
},
["Ashyo arrodillado"] = {
107838,
},
["Ver a Ashyo sentado"] = {
107839,
},
["Draco llameante"] = {
107842,
},
["Chat Emote Aura"] = {
107843,
},
["Presagista Crepuscular"] = {
107844,
},
["Fámula de la Protectora"] = {
107845,
},
["Drenar energía de soldado terráneo"] = {
107849,
},
["Cascarrabias"] = {
107863,
169710,
},
["Aniquilación Arcana"] = {
107865,
107867,
},
["Rabia Crepuscular"] = {
107872,
},
["Taumaturgo disciplinado"] = {
107877,
},
["Maná infinito"] = {
107880,
245264,
},
["Fresco"] = {
107882,
176097,
335693,
358430,
},
["Veloz"] = {
107883,
1256859,
1269651,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Face Highest Threat Target"] = {
107897,
},
["Amparo demoníaco"] = {
107900,
245268,
},
["Glifo de las Sombras"] = {
107906,
107907,
},
["Invocar gusanos de biblioteca"] = {
107909,
},
["Launch Starting Quest, Monk"] = {
107915,
},
["Launch Starting Quest, Mage"] = {
107916,
},
["Launch Starting Quest, Hunter"] = {
107917,
},
["Crecimiento milagroso de Pan"] = {
107918,
},
["Launch Starting Quest, Priest"] = {
107919,
},
["Launch Starting Quest, Rogue"] = {
107920,
},
["Launch Starting Quest, Shaman"] = {
107921,
},
["Launch Starting Quest, Warrior"] = {
107922,
},
["Lanzamiento de grano"] = {
107931,
107933,
},
["Teletransportar jugadores a Entrada del Patio"] = {
107934,
},
["Patada trasera"] = {
107936,
331747,
331748,
331749,
},
["Back Kick Knockback"] = {
107937,
},
["Cola apaleadora"] = {
107938,
265908,
265909,
265910,
415062,
415066,
469090,
469093,
469167,
469168,
469173,
469174,
},
["Aliento de zanahoria"] = {
107943,
107944,
112944,
112945,
},
["Ágil"] = {
107947,
109714,
109715,
126554,
},
["Poder definitivo"] = {
107948,
109791,
109792,
113309,
},
["Fuerza titánica"] = {
107949,
107966,
109746,
109747,
109748,
109750,
124976,
},
["Li Li Conversation"] = {
107950,
},
["Esquivo"] = {
107951,
109778,
109779,
115997,
183748,
373810,
373814,
},
["Chen's Resolution: Summon Chen"] = {
107954,
},
["Chen's Resolution: Summon Li Li A"] = {
107955,
},
["The Golden Dream: Initialize"] = {
107957,
},
["The Golden Dream: Play Scene"] = {
107958,
},
["Invocar destructor de asedio"] = {
107959,
},
["Trance de combate"] = {
107960,
109717,
109719,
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
["The Golden Dream: Outro Transition"] = {
107964,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Evasión sobrenatural"] = {
107968,
109780,
109782,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Mentalidad de combate"] = {
107970,
109793,
109795,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Explosión de Alma de dragón"] = {
107973,
},
["Penumbra densa"] = {
107974,
},
["Teletransportar jugadores a Alto de Azshara"] = {
107979,
},
["Cebada cavernaria malteada"] = {
107990,
130787,
},
["Limb Emerge Visual"] = {
107991,
},
["Summon Siege Breaker Visual"] = {
107996,
},
["Fauce giratoria"] = {
107997,
107998,
109752,
109753,
109754,
109755,
},
["Justo a tiempo"] = {
108000,
108002,
109822,
109823,
109825,
109826,
368412,
368415,
368435,
376204,
428802,
428803,
},
["Salva de Descarga de las Sombras"] = {
108005,
108006,
109798,
109799,
109800,
109801,
175679,
175681,
207406,
239632,
},
["Summon Siege Breaker Periodic"] = {
108009,
},
["Proyectil pesado"] = {
108010,
426891,
},
["Furia de la bestia"] = {
108011,
109861,
109864,
},
["Summon Cosmetic Siege Breaker Periodic"] = {
108012,
110160,
},
["Summon Cosmetic Siege Breaker"] = {
108013,
110161,
},
["Furia bestial"] = {
108016,
109860,
109863,
},
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Cosmetic Detonate"] = {
108024,
108054,
108062,
},
["Baluarte del dragón"] = {
108035,
},
["Arpón"] = {
108038,
125245,
147613,
147625,
186260,
190925,
190927,
209035,
212331,
212353,
232977,
232978,
232979,
235913,
271282,
271625,
288386,
288387,
324485,
324488,
324493,
348486,
361142,
374876,
377081,
386460,
468630,
468631,
468632,
468635,
1243587,
1243599,
1243603,
1243638,
1243644,
1243646,
1243711,
1263682,
1266476,
1266483,
1271760,
1271765,
1271775,
},
["Rugido perturbador"] = {
108044,
160838,
160845,
160847,
160848,
160850,
},
["Caída lenta B"] = {
108052,
},
["Eliminar arma"] = {
108055,
108056,
108057,
108058,
108059,
108060,
108061,
},
["Chen's Resolution: Summon Li Li B"] = {
108070,
},
["Chen's Resolution: Summon Mudmug"] = {
108071,
},
["Transformarse en Fei"] = {
108074,
},
["Boss Emote - Jade Serpent 01"] = {
108083,
},
["Boss Emote - Jade Serpent 02"] = {
108084,
},
["Boss Emote - Jade Serpent 03"] = {
108085,
},
["Boss Emote - Jade Serpent 04"] = {
108086,
},
["Boss Emote - Jade Serpent 05"] = {
108087,
},
["Boss Emote - Jade Serpent 06"] = {
108088,
},
["Haz de portal Crepuscular"] = {
108096,
},
["Summon escalador de cuerda"] = {
108097,
},
["Summon Rope Rappel"] = {
108098,
},
["Boss Emote - Jade Serpent 07"] = {
108100,
},
["Force Cast Rope Channel"] = {
108104,
},
["Regar espinaca verde brillante"] = {
108106,
},
["Regar zanahorias gigantes"] = {
108108,
},
["Regar repollos"] = {
108109,
},
["Regar remolachas dulces"] = {
108110,
},
["Regar melones enormes"] = {
108111,
},
["Regar ajo desmesurado"] = {
108112,
},
["Regar lechuga de hoja roja"] = {
108114,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Regadera"] = {
108123,
159431,
282241,
282420,
282423,
291403,
291405,
347910,
1303847,
},
["Aura de sanación de Descomposición vil"] = {
108124,
},
["Idioma pandaren neutral"] = {
108127,
},
["Oleada vil"] = {
108128,
184740,
184835,
186407,
211081,
241339,
242496,
},
["Regar plantas"] = {
108129,
},
["Idioma pandaren Alianza"] = {
108130,
},
["Idioma pandaren Horda"] = {
108131,
},
["Explosión monumental"] = {
108132,
142438,
163008,
265920,
},
["Fire Crash Cover"] = {
108149,
},
["Fire Crash Invis"] = {
108150,
},
["Fire Crash Kick"] = {
108152,
},
["Cancel Fire Crash Phase Shift"] = {
108153,
},
["Cosmetic - Stand, 40%"] = {
108155,
},
["Bofetada desagradable"] = {
108156,
},
["Arrancar mala hierba"] = {
108157,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["Resguardo de tiempo"] = {
108160,
},
["Resguardo de tierra"] = {
108161,
},
["Guarda de magia"] = {
108162,
},
["Guarda de vida"] = {
108163,
},
["Resguardo de sueños"] = {
108164,
},
["Sanación de espíritu"] = {
108171,
},
["Salva Crepuscular"] = {
108172,
},
["Alivio de la Naturaleza"] = {
108174,
},
["Cheer Up, Yi-Mo: Push"] = {
108175,
},
["Weed War: Summon Nasty Weed 2"] = {
108176,
},
["Weed War: Summon Nasty Weed 3"] = {
108177,
},
["Cheer Up, Yi-Mo: Roll Trigger"] = {
108178,
},
["Weed War: Summon Nasty Weed 4"] = {
108179,
},
["Sumisión Crepuscular"] = {
108183,
},
["Weed War: Summon Ugly Weed 1"] = {
108184,
},
["Weed War: Summon Ugly Weed 2"] = {
108185,
},
["Weed War: Summon Ugly Weed 3"] = {
108186,
},
["Weed War: Summon Ugly Weed 4"] = {
108187,
},
["Weed War: Summon Tiny Weed 1"] = {
108188,
108205,
},
["Weed War: Summon Tiny Weed 2"] = {
108189,
},
["Weed War: Summon Tiny Weed 3"] = {
108191,
},
["Weed War: Summon Tiny Weed 4"] = {
108192,
},
["Succión mortal"] = {
108196,
116783,
},
["Pisar mala hierba"] = {
108197,
},
["Abrazo de Sanguino"] = {
108199,
114869,
146599,
374050,
397268,
397269,
397270,
},
["Suelo profanado"] = {
108201,
115018,
118009,
201066,
201076,
223122,
345009,
365909,
},
["Teletransportar a uno a la base del Reposo del Dragón"] = {
108202,
},
["Teleport Visual - Active"] = {
108203,
},
["Agarre de lengua"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["Subterfugio"] = {
108208,
115192,
309003,
},
["Enfoque de las Sombras"] = {
108209,
112942,
187665,
},
["Golpe en el nervio"] = {
108210,
112947,
},
["Jugarreta"] = {
108216,
},
["Guerra de malas hierbas"] = {
108219,
114494,
},
["Teleport Visual - Disabled"] = {
108227,
},
["Bomba de gas Ni-rastrojos"] = {
108229,
108237,
},
["Summon Facing Check"] = {
108231,
},
["Cielo de sha"] = {
108232,
124350,
124355,
135689,
},
["Talk to Sad Panda"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Cargar Alma de dragón"] = {
108242,
108243,
108471,
108472,
108473,
108833,
108836,
108837,
108838,
},
["Weed War: Summon Gas Bomb"] = {
108244,
},
["Patada giratoria"] = {
108262,
189469,
197250,
229843,
229851,
},
["Teletransportar a uno a nave de guerra"] = {
108263,
},
["La alegría del extractor de datos"] = {
108267,
},
["Tótem de Baluarte pétreo"] = {
108270,
},
["Tótem de Surcar el viento"] = {
108273,
114896,
},
["Invocar aparición de sha"] = {
108277,
},
["Tótem de Marea de sanación"] = {
108280,
127945,
143474,
145558,
146722,
146753,
270497,
343205,
},
["Guía ancestral"] = {
108281,
114911,
},
["Eco de los elementos"] = {
108283,
333919,
},
["Persistencia totémica"] = {
108284,
},
["Regreso totémico"] = {
108285,
383256,
},
["Proyección totémica"] = {
108287,
},
["Corazón de fiera"] = {
108291,
108292,
108293,
108294,
1261867,
1261868,
1261870,
1261872,
},
["Instinto asesino"] = {
108299,
272369,
273887,
372555,
372556,
454625,
1310253,
},
["Phase Normal + Dungeon Encounter 2"] = {
108338,
},
["Regeneración oscura"] = {
108359,
},
["Parasitar alma"] = {
108366,
108370,
150679,
150709,
150710,
152331,
405908,
1311653,
},
["Mina Mudclaw Guardian Aura"] = {
108399,
},
["Seeing Orange: Summon Mina"] = {
108404,
},
["Pacto oscuro"] = {
108416,
151327,
200816,
441741,
441744,
441745,
1297684,
1297686,
},
["Lavaburst Trigger"] = {
108437,
},
["Flecha de hielo"] = {
108443,
110695,
126111,
126113,
126114,
126115,
},
["Lanzar zanahoria"] = {
108444,
118560,
409408,
429970,
},
["Seda sin refinar"] = {
108448,
},
["Teletransportar a uno a La Vorágine"] = {
108449,
110658,
},
["Desesperación"] = {
108450,
114739,
128168,
128169,
132229,
132367,
144728,
145725,
200642,
202863,
202866,
216020,
223100,
270830,
291910,
297548,
297555,
297556,
304634,
307359,
307375,
357144,
365220,
390147,
390157,
1249034,
1249035,
1265323,
1271469,
1297986,
1297992,
1307009,
1307032,
},
["Lanzar zanahoria con fuerza"] = {
108458,
},
["Crushing Leap Visual"] = {
108481,
},
["Agro al Reposo del Dragón"] = {
108488,
},
["Grito de dragón 1"] = {
108496,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Grimorio de servidumbre"] = {
108501,
159021,
216187,
},
["Grimorio de sacrificio"] = {
108503,
159024,
196099,
196100,
},
["Regüeldo sedoso"] = {
108504,
},
["Grito de dragón 2"] = {
108513,
},
["Grito de dragón 3"] = {
108514,
},
["Grito de dragón 4"] = {
108515,
},
["Jump to Dest"] = {
108516,
},
["Jump to Dest Forcecast"] = {
108517,
},
["Alma de dragón cargada"] = {
108530,
108531,
},
["Nuke de defensa del Reposo del Dragón"] = {
108536,
},
["Alimentar larva de gusano de seda."] = {
108554,
},
["Cabeza de Caolín"] = {
108564,
},
["Cañón de fuegos artificiales robados"] = {
108565,
127932,
},
["Sad Panda Town Weather - Light"] = {
108577,
},
["Montar sobre draco"] = {
108582,
149852,
149885,
210463,
},
["Forzar a invocador a montar en vehículo"] = {
108583,
165986,
183066,
183432,
184069,
213505,
},
["Invocar draco"] = {
108584,
108650,
108651,
149175,
149176,
212233,
212235,
262402,
316728,
319269,
},
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["Parásito corruptor"] = {
108597,
108601,
108649,
},
["Cosmetic - Fly"] = {
108599,
114243,
},
["Sad Panda Roll Effect"] = {
108607,
},
["Cosmetic - Shadowstep Visual"] = {
108611,
108614,
},
["Ysera Good Dragon Soul Beam"] = {
108615,
},
["Sori Good Dragon Soul Beam"] = {
108616,
},
["Ox Cart Rope Left"] = {
108627,
108877,
111809,
115269,
120795,
},
["Vehicle Shrink"] = {
108628,
108641,
},
["Cosmetic - Purple Moonbeam"] = {
108642,
},
["Tira del cordón"] = {
108689,
},
["Ox Cart Rope Right"] = {
108691,
108878,
111810,
115270,
120801,
},
["Ox Cart Hay Bales"] = {
108692,
},
["Balance Pole Visual, Short"] = {
108696,
},
["Balance Pole Exit Me Aura"] = {
108697,
},
["Balance Pole Ejection"] = {
108698,
},
["Crear loto fulgurante"] = {
108700,
},
["Rayo de Alma de dragón maligno (Alamuerte)"] = {
108759,
},
["Salto en paracaídas"] = {
108764,
108774,
},
["Time-Twisted Cosmetic Effect"] = {
108780,
},
["Distorsionado en el tiempo"] = {
108781,
},
["Invocar montón de juncos"] = {
108786,
},
["Contragolpe parasitario"] = {
108787,
},
["Tirar barril"] = {
108793,
108810,
109488,
109489,
109490,
109567,
118273,
},
["Erupción de sangre negra"] = {
108794,
108799,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["Romper barril"] = {
108800,
108803,
108816,
108817,
284268,
},
["Escudo de seda"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Invocar a Jojo Frente Recia"] = {
108808,
108830,
108845,
108857,
},
["Rayo de Alma de dragón maligno (dios antiguo)"] = {
108809,
},
["Liberar luchador de polillas"] = {
108811,
},
["Corrupción inestable"] = {
108813,
147183,
147198,
147389,
147391,
429493,
429499,
1302756,
1302757,
1302761,
1314090,
1314091,
1314092,
1314093,
1315798,
},
["Invocar engendro de seda vil"] = {
108815,
},
["Lágrimas de Pandaria"] = {
108818,
},
["Embarrilado"] = {
108825,
},
["Explosión de rayo de Alma de dragón maligno (dios antiguo)"] = {
108826,
},
["Invocar montón de tablas"] = {
108827,
},
["Jojo Headbash, Stack of Planks Impact"] = {
108831,
},
["Témpanos de hielo"] = {
108839,
1246982,
1246984,
},
["Tyrygosa Image Effect"] = {
108841,
},
["Jojo Headbash, Stack of Blocks Impact"] = {
108846,
},
["Invocar montón de bloques"] = {
108847,
},
["Sleep (Hozu)"] = {
108848,
},
["Taxi - Stair of Destiny to Thrallmar"] = {
108849,
},
["Sacudida de Alamuerte"] = {
108850,
},
["Invocar soporte de tigre"] = {
108858,
},
["Lanzar mantra"] = {
108863,
},
["Invocar mantra"] = {
108865,
},
["Patada del trueno"] = {
108866,
387748,
},
["Tyrygosa Intro"] = {
108867,
},
["Charca de la rana"] = {
108870,
},
["Invocar a Chen Cerveza de Trueno"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
203737,
},
["Invocar a Li Li"] = {
108872,
109484,
109508,
110414,
198322,
211890,
1257557,
1259854,
1285458,
1285943,
1286038,
},
["Invocar a Caolín"] = {
108873,
109485,
109509,
110431,
111635,
111707,
111708,
111710,
111711,
115466,
},
["Ox Cart Invisibility"] = {
108887,
},
["Cancel Ox Cart Invisibility"] = {
108888,
},
["Invocar a Ashyo el Astuto"] = {
108889,
},
["Invocar a Kang Vara Enzarzada"] = {
108890,
110110,
110111,
111678,
111681,
},
["Invocar a Ken-Ken"] = {
108891,
},
["Invocar a Lin Zarpa Blanda"] = {
108892,
},
["Pandaren Faction Choice"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["Bastón del maestro Shang Xi"] = {
108900,
126160,
126161,
},
["Tañido final"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Entrar en combate a muerte"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Salir de combate a muerte"] = {
108923,
113246,
213414,
},
["Invocar imagen de Tyrygosa"] = {
108924,
},
["Teleporter Trigger"] = {
108925,
},
["Blackout into Healed Phase"] = {
108926,
},
["Blackout into Healed Phase Timer Aura"] = {
108927,
},
["Teletransportar a Arcurion muerto"] = {
108928,
},
["Teletransportar a Asira muerta"] = {
108929,
},
["Teletransportar a Benedictus muerto"] = {
108930,
},
["Summon Ox, Skyfire Crash > Temple"] = {
108932,
},
["Summon Ox Cart, Skyfire Crash > Temple"] = {
108933,
},
["Halcón en picado"] = {
108935,
108955,
108971,
},
["Patada voladora de las Sombras"] = {
108936,
108943,
108944,
},
["Baño del elefantito"] = {
108937,
108938,
},
["Combate a muerte de la Luna Negra"] = {
108941,
},
["Espectro"] = {
108942,
114239,
158823,
158824,
163677,
193681,
195138,
216764,
247369,
247370,
247371,
247372,
247393,
261140,
261204,
329465,
335984,
335986,
468317,
},
["Baluarte angélico"] = {
108945,
114214,
114216,
},
["Pies de furia"] = {
108957,
108958,
},
["Atizar"] = {
108967,
109079,
119007,
120799,
127727,
128630,
130257,
145746,
148196,
},
["Allanamiento de morada"] = {
108969,
},
["Summon Cosmetic Tentacle"] = {
108970,
},
["Modified Gear Level (PTR Only)"] = {
108972,
},
["Alterar el tiempo"] = {
108978,
110909,
127140,
342245,
342246,
342247,
347402,
348245,
348432,
348490,
361147,
371159,
397315,
397316,
397317,
397318,
397319,
397320,
397321,
397322,
397323,
1219545,
1231066,
},
["Invocar espíritu del aire"] = {
108985,
},
["Invocar a Fahrad"] = {
108987,
109913,
},
["Invocar a Mostrasz"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Invocar a Wrathion"] = {
108990,
109914,
126714,
140019,
141646,
141745,
141809,
141860,
142122,
142276,
142288,
142652,
147214,
307524,
376347,
376351,
},
["Summon Cutscene Vehicle"] = {
108991,
109916,
110990,
},
["Summon Player Stunt Double"] = {
108993,
109915,
110988,
},
["Reúnete con Fahrad en el balcón"] = {
109004,
},
["Ignoto reiniciado"] = {
109016,
},
["Invocar a Kohcrom"] = {
109017,
},
["Reúnete con Fahrad en la sala de mapas"] = {
109018,
},
["Tromba de seda"] = {
109019,
},
["Reúnete con Wrathion en la sala de mapas"] = {
109020,
},
["Destruir toda vida"] = {
109048,
},
["Lluvia de morera"] = {
109058,
},
["Pandaren \"I am a girl\" Bow"] = {
109060,
},
["Ocultar a Wrathion temporalmente"] = {
109065,
},
["Dragonizo pandaren"] = {
109078,
131411,
},
["¡Toma esto!"] = {
109081,
},
["Sangre coagulante"] = {
109082,
109087,
109089,
109091,
109102,
463730,
},
["Boxeo ebrio"] = {
109084,
},
["Mira de fatalidad de Lord Bombington"] = {
109085,
109086,
127115,
},
["Picotazo cortante"] = {
109088,
117457,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["Mira de espejo"] = {
109092,
109093,
127116,
},
["Barril de pólvora del cerrajero"] = {
109094,
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["Propulsores de esquí acuático"] = {
109099,
131459,
},
["¡Dispara todos los fuegos artificiales!"] = {
109103,
109104,
},
["Fan the Flames: Blow Air Big"] = {
109105,
},
["Fan the Flames: Credit"] = {
109107,
},
["Fan the Flames: Blow Air Bigger"] = {
109109,
},
["Zero Mana + Zero Regen + 90 Max"] = {
109121,
},
["Reflejos"] = {
109126,
118220,
183731,
183740,
183780,
187043,
187044,
},
["Time-Twisted Huntress Anim Replacement Set"] = {
109127,
},
["Terraburón G91"] = {
109130,
124199,
127127,
},
["¡Mono en la espalda!"] = {
109134,
109136,
119451,
},
["Keg Carry"] = {
109137,
},
["Drunk Keg Carry"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["Giro del destino"] = {
109142,
123254,
265258,
265259,
390972,
390978,
},
["Trigger Master Shang Xi Final Escort Say"] = {
109143,
},
["Force Trigger Master Shang Xi Final Escort Say"] = {
109144,
},
["Ojo de Zazzo"] = {
109156,
109374,
},
["Infiltrarse en la Ciudad de Gilneas"] = {
109157,
136229,
},
["Reúnete con Zazzo en Gilneas"] = {
109158,
},
["Drenaje de Sombras"] = {
109177,
458853,
1264328,
},
["Despawn Fire Spirit"] = {
109178,
},
["Summon Blackhowl Stalker"] = {
109179,
},
["La campana de los mil susurros"] = {
109181,
},
["Aura de logro de Ultraxion"] = {
109188,
},
["Cancelar auras de Zazzo"] = {
109189,
109386,
},
["Ojo de Go'rath"] = {
109190,
},
["Zarpa de Go'rath"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["Apéndice de Go'rath"] = {
109193,
},
["Logro de Ultraxion no conseguido"] = {
109194,
},
["Sangre clara"] = {
109195,
},
["Lanzamiento tentacular"] = {
109197,
109214,
109233,
109237,
109238,
109240,
109241,
109243,
109258,
},
["Apéndice salvaje"] = {
109199,
162133,
221298,
226935,
271401,
271492,
317499,
},
["Inmediatez"] = {
109215,
118922,
},
["Teleport Back Timing Aura - Victory"] = {
109235,
109385,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["¡De vuelta al cañón!"] = {
109244,
},
["Fuego de nave"] = {
109245,
},
["Presencia del Alma de dragón"] = {
109247,
},
["Disparo vinculante"] = {
109248,
117405,
117526,
117553,
285290,
292451,
},
["Poder de los Aspectos"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["Halcón de hierro"] = {
109260,
},
["Archival"] = {
109265,
109266,
109270,
109271,
109273,
109274,
109277,
109278,
109279,
109283,
109284,
109285,
109287,
109288,
109289,
109291,
109292,
109293,
},
["Cheer Up, Yi-Mo: Summon Yi-Mo Vehicle"] = {
109267,
},
["Summon Completion Event Bunny"] = {
109275,
109309,
109658,
109676,
},
["Cheer Up, Yi-Mo: Guardian Aura"] = {
109280,
},
["Ultraxion Aura Canceller"] = {
109281,
},
["Garra helada"] = {
109295,
109296,
109305,
109307,
109317,
109318,
336445,
336469,
},
["Transformar: Alurmi"] = {
109297,
},
["Sad Panda Roll Impact"] = {
109300,
},
["Exaltación"] = {
109304,
128594,
282225,
282227,
284341,
284342,
337790,
373042,
},
["Reúnete con Zazzo en Karazhan"] = {
109320,
},
["Cañón de agua"] = {
109322,
467568,
467570,
1217725,
1217727,
},
["Hora del Crepúsculo: Lanzar"] = {
109323,
},
["Despawn Earth and Water"] = {
109324,
},
["Copo de Escarcha"] = {
109325,
},
["Rastreador de logros"] = {
109326,
219163,
261954,
261955,
261956,
},
["Fuego de sha"] = {
109328,
130773,
},
["Absorber barra de sangre"] = {
109329,
},
["Cheer Up, Yi-Mo: Completion Ping"] = {
109330,
},
["Cheer Up, Yi-Mo: Completion Effect"] = {
109332,
},
["Corrupción de Escarcha"] = {
109333,
},
["Invocar cachava"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Trampa de Copo de Escarcha"] = {
109337,
110316,
},
["Cheer Up, Yi-Mo: Completion Aura"] = {
109338,
},
["Ojo de lo Arcano"] = {
109366,
},
["Summon Mage Backup"] = {
109370,
},
["Cheer Up, Yi-Mo: Intro Transition"] = {
109375,
},
["Infiltrarse en las Ruinas de Karazhan"] = {
109376,
136230,
},
["Eliminar Alma de dragón"] = {
109377,
},
["Equipar objeto aleatorio"] = {
109388,
},
["Ultraxion Intro Cosmetic"] = {
109395,
},
["Saliva de moco"] = {
109396,
},
["Ultraxion Intro Cosmetic Lightning"] = {
109397,
109399,
109402,
109403,
109404,
109407,
109408,
109412,
},
["Portales"] = {
109400,
109401,
},
["Grilletes de hielo"] = {
109423,
},
["¡Fuera de control!"] = {
109433,
225001,
},
["Los acontecimientos se desarrollan"] = {
109438,
109439,
109451,
109452,
109453,
109498,
109499,
109500,
109501,
109502,
109503,
109660,
109661,
109662,
109663,
110946,
110952,
},
["Fuego de cubierta"] = {
109445,
110095,
},
["Invocar dragón de guerra"] = {
109469,
127885,
},
["Aparición de fuego de cubierta"] = {
109470,
},
["Enfrentarse a Hagara"] = {
109474,
},
["Alma de dragón"] = {
109475,
109707,
109726,
467861,
},
["Tribuna de La Vorágine en calma"] = {
109480,
},
["Vagoneta de cerveza"] = {
109481,
109493,
109494,
},
["Invocar vagoneta de cerveza"] = {
109486,
109510,
},
["Montar sobre vagoneta de cerveza"] = {
109495,
},
["Palma atronadora"] = {
109497,
},
["Falla de duda"] = {
109504,
},
["Summon Controller"] = {
109506,
111185,
111254,
122988,
123272,
135246,
154454,
162109,
163925,
164040,
},
["Invocar a Ook-Ook"] = {
109511,
},
["Knocking B: Phase Aura"] = {
109514,
},
["Diálogo"] = {
109518,
109519,
109520,
109521,
109522,
109523,
109524,
109644,
109645,
109646,
109647,
109648,
109652,
109653,
109675,
110440,
275133,
334620,
},
["Abrir portal del Ojo de la Eternidad"] = {
109527,
},
["Bendición de Pelaje Recio"] = {
109536,
},
["Bendición de Brisa Dorada"] = {
109537,
},
["Bendición de Vara Enzarzada"] = {
109538,
},
["Retirar a mamut huérfano"] = {
109555,
},
["Pilares de relámpagos"] = {
109557,
},
["Llamando a la puerta"] = {
109559,
},
["Furia de jade"] = {
109643,
},
["Jadefication - ReadyBow"] = {
109651,
},
["Ruido de motor"] = {
109654,
},
["Lifebinder Res"] = {
109655,
},
["Despawn Master Shang Xi and Update Auras"] = {
109656,
},
["Voluntad Aullido Negro"] = {
109664,
},
["Return to the Temple[PH ICON]"] = {
109668,
},
["Hachas de relámpagos de Hagara"] = {
109670,
},
["Hachas de Escarcha de Hagara"] = {
109671,
},
["Embestida de araña"] = {
109677,
},
["Aparición Crepuscular"] = {
109684,
109906,
},
["Máscara de la Duda"] = {
109705,
},
["Rabia Aullido Negro"] = {
109706,
},
["Trigger Aspect Yell"] = {
109708,
109727,
},
["Proteger vida"] = {
109756,
},
["Cleaning House: Defeated Mudmug, Blackout"] = {
109757,
},
["Cleaning House: Defeated Li Li, Blackout"] = {
109758,
},
["Cleaning House: Defeated Chen, Blackout"] = {
109759,
},
["Cleaning House: Enter Dungeon, Blackout"] = {
109760,
},
["Cheer Up, Yi-Mo: Summon Attacker"] = {
109768,
},
["Corrupción de portal"] = {
109809,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Teleport Single - To Wyrmrest Summit"] = {
109835,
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
["Trigger Bronze Taxi Event"] = {
109845,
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
["Zon'ozz Whisper: Aggro"] = {
109874,
},
["Zon'ozz Whisper: Intro"] = {
109875,
},
["Zon'ozz Whisper: Death"] = {
109876,
},
["Zon'ozz Whisper: Slay"] = {
109877,
},
["Zon'ozz Whisper: Phase"] = {
109878,
},
["Zon'ozz Whisper: Shadows"] = {
109879,
},
["Zon'ozz Whisper: Void"] = {
109880,
},
["Desguarnecer mejorado"] = {
109882,
109883,
},
["Arma Arcana imbuida"] = {
109886,
109887,
},
["Armadura Arcana imbuida"] = {
109892,
109893,
},
["Yor'sahj Whisper: Intro"] = {
109894,
},
["Yor'sahj Whisper: Aggro"] = {
109895,
},
["Yor'sahj Whisper: Death"] = {
109896,
},
["Yor'sahj Whisper: Slay"] = {
109897,
},
["Yor'sahj Whisper: Minions"] = {
109898,
},
["Yor'sahj Whisper: Corruption"] = {
109899,
},
["Mostrasz habla mientras vuela"] = {
109902,
},
["Fuga Crepuscular"] = {
109904,
},
["Generación de amenaza reducida"] = {
109905,
},
["Furia de Wrathion"] = {
109920,
},
["Alas legendarias"] = {
109921,
},
["Verdadera forma de Fahrad"] = {
109922,
},
["Muerte de Fahrad"] = {
109923,
},
["Verdadera forma de Wrathion"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["Asesino Paso de las Sombras"] = {
109932,
109938,
},
["Aguardiente de la Luna Negra"] = {
109933,
185562,
},
["Vista de asesino"] = {
109934,
109935,
},
["Assassin's Sight Cosmetic"] = {
109936,
109937,
},
["Item - Dragon Soul Legendary Daggers"] = {
109939,
109956,
109960,
},
["Destruir pilar"] = {
109940,
},
["Sombras del Destructor"] = {
109941,
},
["Inmune a PNJ"] = {
109942,
},
["Sabor a carne"] = {
109943,
},
["Geoda cristalina"] = {
109946,
151112,
},
["Geoda cubierta de elementium"] = {
109947,
},
["Geoda perfecta"] = {
109948,
},
["Furia del Destructor"] = {
109949,
109950,
},
["Tirar cadáver"] = {
109952,
},
["Descubrir las sombras"] = {
109954,
},
["Coraza espiritual"] = {
109964,
114908,
},
["Sombras llameantes"] = {
109968,
109969,
109970,
109980,
109981,
109988,
},
["Alma de dragón de Fuego"] = {
109971,
110065,
},
["¡Fuera!"] = {
109972,
109976,
109977,
110966,
123441,
123461,
123467,
134772,
134810,
268303,
352159,
407808,
445247,
456632,
456650,
1252079,
1252081,
1252085,
1298258,
},
["Retirar pequeña ayudante del Invierno"] = {
109978,
},
["Retirar ayudante del Padre Invierno"] = {
109979,
},
["Anti-Exploit LOS Check"] = {
109983,
109984,
},
["Munición volátil"] = {
109985,
109986,
},
["Munición estable"] = {
109987,
},
["Durmiendo en el trabajo"] = {
109989,
},
["Lanzar misión: El Calculador"] = {
109991,
},
["Maestro luchador de fosa"] = {
109993,
109996,
120411,
},
["Luchador de fosa"] = {
109994,
109995,
173455,
},
["Placeholder"] = {
109997,
109998,
453350,
461147,
461148,
},
["Rosario"] = {
109999,
110000,
},
["Soy una unidad de almacenamiento Arcana"] = {
110005,
},
["Defensa de Halthar"] = {
110006,
},
["Amago del Alto chamán"] = {
110007,
},
["Llama de la Atalaya de Zhu"] = {
110027,
},
["Alma de los Aspectos"] = {
110029,
},
["Experimento 12-B"] = {
110039,
},
["Ojo de elfo de la noche corrupto"] = {
110048,
},
["Corazón de los Aspectos"] = {
110051,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["Aspectos de Alma de dragón de Fuego"] = {
110067,
},
["Distract Demons Stationary"] = {
110082,
},
["Teleport Players - Courtyard Portal 1 Fixed"] = {
110083,
},
["Teleport Players - Courtyard Portal 2 Fixed"] = {
110084,
},
["Teleport Players - Courtyard Portal 3 Fixed"] = {
110085,
},
["Teleport Players - Courtyard Boss Fixed"] = {
110086,
},
["Teleport Players - Azshara's Palace Fixed"] = {
110087,
},
["Teleport Players - Well of Eternity Fixed"] = {
110088,
},
["Teleport Players - Courtyard Entrance Fixed"] = {
110089,
},
["Teleport Players - Azshara's Overlook Fixed"] = {
110090,
},
["Deck Fire Damage Periodic"] = {
110092,
},
["Llama honorífica"] = {
110093,
},
["Saboteando"] = {
110097,
152744,
153064,
165603,
211643,
246520,
252164,
281102,
442595,
},
["Garra de las Sombras"] = {
110098,
110549,
116128,
128059,
273653,
459210,
},
["Sombras de duda"] = {
110099,
443436,
443437,
448560,
448561,
},
["Distraer demonios 2"] = {
110100,
},
["Vómito de lodo"] = {
110102,
110297,
215667,
470277,
},
["Trigger Out of Bounds!"] = {
110104,
},
["Agarre de cuerda"] = {
110108,
},
["Spawn Sha Manifestation"] = {
110109,
},
["Presencia de Vara Enzarzada"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["Retirar a Kang Vara Enzarzada"] = {
110116,
},
["Explosión de sha"] = {
110117,
114999,
117009,
122034,
138681,
},
["Tortura de sha"] = {
110119,
},
["Nova de sha"] = {
110120,
129886,
145989,
},
["Distract Demon Missile"] = {
110121,
},
["Cayendo"] = {
110122,
140936,
150875,
256852,
275479,
307313,
324199,
350544,
351341,
351345,
357080,
358299,
1284473,
},
["Mostrasz Falls Down Stairs"] = {
110124,
},
["Resolución quebrantada"] = {
110125,
307371,
397927,
397928,
},
["Fuente de la juventud"] = {
110126,
},
["Reúnete con Wrathion en el terreno de combate"] = {
110128,
},
["Viajar en el tiempo"] = {
110134,
110135,
110136,
},
["Andanada"] = {
110153,
110157,
193356,
219015,
268246,
268260,
278439,
278441,
278443,
279577,
279585,
286409,
286437,
287937,
288067,
288070,
288077,
288078,
288209,
288211,
288212,
288214,
288218,
288220,
288223,
290242,
290881,
384791,
388909,
400456,
1239445,
1239486,
1239488,
},
["Jump Charge Dest"] = {
110159,
194000,
268593,
},
["(DND) Tonk Target Tracker (ENEMY VEHICLE)"] = {
110162,
},
["Poseída por el sha"] = {
110164,
},
["Aplicar máscara"] = {
110169,
110697,
115092,
},
["Cuerda de seda"] = {
110171,
},
["Invocar prole roja"] = {
110172,
110573,
},
["Invocar prole verde"] = {
110174,
110354,
110459,
110572,
127148,
},
["Invocar prole azul"] = {
110175,
110353,
110458,
110571,
127149,
},
["Resbaladizo"] = {
110182,
126236,
134536,
142753,
169593,
169598,
229141,
239420,
253709,
253710,
253713,
257833,
257949,
280619,
318684,
318689,
338760,
404573,
424269,
},
["Tiene un barril en la cabeza"] = {
110183,
},
["Cancelar barril"] = {
110184,
},
["Reventar burbuja diminuta"] = {
110186,
},
["Burbuja pequeña"] = {
110187,
},
["Burbujas pequeñas"] = {
110188,
401322,
},
["Reventar burbuja de Eddy"] = {
110199,
},
["Summon Possessing Sha"] = {
110203,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Limpieza de demonio huérfano"] = {
110205,
},
["Hojas pesadas"] = {
110211,
},
["Embozo acuciante"] = {
110214,
110215,
},
["See Monument in Combat Ring"] = {
110224,
},
["Legendary Replay Phase Aura"] = {
110225,
},
["Ping Roanlark"] = {
110229,
},
["Devolver huevo de dragón rojo"] = {
110237,
},
["Devolver huevo de dragón verde"] = {
110238,
},
["Devolver huevo de dragón azul"] = {
110239,
},
["Tromba de plátanos"] = {
110240,
114143,
114144,
114145,
},
["Devolver huevo de dragón"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["Corrompido por el sha"] = {
110253,
},
["Corromper mente"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["Palabra de sha: Dolor"] = {
110290,
},
["Palabra de sha: Corrupción"] = {
110291,
},
["Efluvios nocivos"] = {
110292,
110295,
},
["Palabra de sha: Duda"] = {
110294,
},
["Eructo"] = {
110296,
282071,
282104,
1266509,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["Atenuación"] = {
110310,
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
122970,
123721,
123722,
127834,
386941,
394514,
397766,
1252974,
1252975,
},
["Succionar vitalidad"] = {
110312,
350339,
1256883,
1256887,
},
["Siphon Vitality (DND)"] = {
110315,
},
["Cheer Up, Yi-Mo: Outro Transition Trigger"] = {
110318,
},
["Palabra de sha: Sufrimiento"] = {
110323,
},
["Desvanecimiento del Shadopan"] = {
110324,
110443,
110451,
110454,
115410,
},
["Palabra de sha: Agonía"] = {
110326,
},
["Bomba de humo del Shadopan"] = {
110331,
110347,
110348,
110444,
},
["Cheer Up, Yi-Mo: Outro Transition Effect"] = {
110333,
},
["Invocar al instructor Punta Celeste"] = {
110338,
111047,
},
["Cultivar hierba"] = {
110349,
},
["Invocar huevo azul"] = {
110350,
},
["Invocar huevo verde"] = {
110351,
},
["Invocar huevo amarillo"] = {
110352,
},
["Invocar prole amarilla"] = {
110355,
110460,
127147,
},
["Tirar carne"] = {
110356,
},
["Semilla misteriosa"] = {
110366,
110369,
110370,
110371,
110372,
110373,
},
["Create Green Tea Leaf (DND)"] = {
110374,
},
["Create Rain Poppy (DND)"] = {
110375,
110376,
},
["Bola explosiva"] = {
110377,
},
["Maestro zen arqueólogo"] = {
110394,
},
["Invocar manifestación de la desesperación"] = {
110397,
},
["Maestro zen herrero"] = {
110398,
},
["Maestro zen encantador"] = {
110401,
},
["Maestro zen ingeniero"] = {
110404,
},
["Maestro zen de primeros auxilios"] = {
110408,
},
["Maestro zen pescador"] = {
110412,
},
["Maestro zen herborista"] = {
110415,
},
["Maestro zen escriba"] = {
110418,
},
["Maestro zen joyero"] = {
110421,
},
["Maestro zen peletero"] = {
110424,
},
["Barreling Along: Holding 3 Barrels"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
},
["Crear cepillo de águila pescadora"] = {
110434,
},
["Apply Directly to the Forehead: Mask Kill Credit"] = {
110437,
},
["Apply Directly to the Forehead: Citizen Cured Script Cast"] = {
110438,
},
["Sha Corruption Shrink Cloud"] = {
110441,
},
["Cosmetic - Loot Sparkles Med-Large (Mod Aura Vision 1)"] = {
110448,
},
["Respiración de róbalo"] = {
110449,
110450,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Apply Directly to the Forehead: Sha Repossess Citizen"] = {
110453,
},
["Alimentar prole"] = {
110455,
},
["Crear carne de caparazón salino"] = {
110456,
},
["Invocar prole"] = {
110457,
110569,
127146,
},
["Apply Directly to the Forehead: Mask Visual"] = {
110461,
},
["Nalice Transform [INTERNAL ONLY]"] = {
110464,
},
["Summon Chufa Cannon Target"] = {
110465,
},
["Cañón de armadura de Chufa"] = {
110466,
110471,
110475,
},
["Tromba de armadura de Chufa"] = {
110467,
},
["Reduce la probabilidad de parar y de bloquear un 100%"] = {
110470,
},
["Zhu's Despair: Summon Epitome of Despair"] = {
110472,
},
["Zhu's Despair: Outro Transition 1"] = {
110473,
},
["Zhu's Despair: Outro Transition 2"] = {
110476,
},
["Invocar abejas"] = {
110480,
278895,
},
["Roof Jump"] = {
110487,
},
["Dragon Soul Cosmetic (Charged)"] = {
110489,
},
["Summon Hatchling Vehicle"] = {
110511,
},
["Mordisco"] = {
110514,
142996,
167929,
167933,
169163,
169164,
169441,
169443,
169444,
182829,
194469,
201152,
271295,
332656,
335863,
340631,
346861,
466308,
},
["Dust Visual"] = {
110518,
},
["Retorno corpóreo"] = {
110536,
110537,
110544,
},
["Zhu's Despair: Summon Ken-Ken"] = {
110552,
},
["Invocar a quebrantasuelos Brojai"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["Lanzar balón"] = {
110557,
110558,
110559,
110576,
110577,
110579,
188393,
191266,
191274,
191278,
191317,
191429,
191430,
253418,
266135,
279690,
279691,
279693,
366940,
366950,
366951,
366953,
},
["Ball Toss Shadow"] = {
110560,
},
["Summon Survive Krasarang Ambush"] = {
110561,
},
["Malabarista"] = {
110562,
114718,
114743,
114744,
114745,
465264,
},
["Materia Medica Outro"] = {
110563,
},
["Why So Serious?: Outro"] = {
110564,
},
["Invocar objetivo"] = {
110568,
175957,
465286,
},
["¡Has dejado caer la pelota!"] = {
110584,
},
["Shadow Area"] = {
110603,
110622,
},
["Summon Null Target"] = {
110605,
465307,
},
["Summon Manifestation of Despair Actor (Why So Serious?)"] = {
110606,
},
["Sad Rain Cloud"] = {
110613,
},
["Why So Serious?: Ken's Freakout"] = {
110616,
},
["Why So Serious?: See Ken's Cower"] = {
110620,
},
["Visión de centinela"] = {
110623,
},
["Emote"] = {
110644,
131797,
154756,
},
["Máscara de calavera caprichosa"] = {
110648,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["Cerveza de Trueno Fu"] = {
110653,
},
["Zhu's Despair: Summon Yi-Mo"] = {
110654,
},
["Unknown Evil Cosmetic Test"] = {
110656,
},
["Zhu's Despair: Intro Transition"] = {
110657,
},
["Sad Panda Town Weather - Medium"] = {
110666,
},
["Sad Panda Town Weather - Heavy"] = {
110667,
},
["Vientos apresurados"] = {
110668,
},
["Anillo de nubes"] = {
110669,
110678,
110679,
},
["Zhu's Despair: GT to Ken"] = {
110670,
},
["Cloud Ring Visual"] = {
110671,
110672,
110673,
129282,
},
["Cosmetic - Freeze Anim"] = {
110674,
},
["Zhu's Despair: Abandon Cleanup"] = {
110676,
},
["Ping Cloud"] = {
110677,
},
["Summon Serpent Vehicle"] = {
110680,
110732,
110847,
110856,
},
["Invocar dragón verde"] = {
110682,
110734,
110858,
110949,
110978,
111045,
384955,
},
["Montar en dragón"] = {
110699,
},
["Zhu's Despair: GT to Yi-Mo"] = {
110703,
},
["Cometas"] = {
110723,
209141,
},
["Zhu's Despair: Yi-Mo Cured Credit"] = {
110729,
},
["Invocar dragón azul"] = {
110733,
110857,
110948,
110977,
111044,
384927,
},
["Invocar dragón rojo"] = {
110735,
110979,
111043,
383285,
},
["Invocar a la instructora Hoja Liviana"] = {
110736,
110875,
110976,
111042,
},
["Invocar a Rel'ara"] = {
110737,
},
["Presencia ominosa"] = {
110740,
},
["Estrella divina"] = {
110744,
110745,
122121,
122128,
383356,
390845,
390981,
},
["Cuerda guía"] = {
110749,
110757,
110759,
},
["Invocar a Hemet Nesingwary Jr."] = {
110751,
},
["Invocar a Hemet Nesingwary"] = {
110752,
},
["Forcecast Summon Hemet"] = {
110754,
},
["Reset Parental Mastery"] = {
110756,
},
["Enchant Weapon - Pandamonium (DNT)"] = {
110764,
},
["¡Sandía en la cara!"] = {
110770,
},
["¡En toda la cara!"] = {
110771,
},
["Lanzar calabacín"] = {
110772,
},
["¡Calabaza en la cara!"] = {
110773,
},
["Lanzar calabaza"] = {
110774,
},
["Verduras mortales"] = {
110775,
111268,
},
["Zhu's Despair: Force Cast Summon Epitome of Despair"] = {
110776,
},
["Zhu's Despair: Force Cast GT to Yi-Mo"] = {
110777,
},
["Fallido"] = {
110779,
},
["Disparo en la oscuridad"] = {
110781,
257505,
257506,
},
["Nozdormu Teleport Spell 1"] = {
110793,
},
["Nozdormu Teleport Spell 2"] = {
110794,
},
["Nozdormu Teleport Spell 3"] = {
110795,
},
["See Quest Invis 8 (Ken-Ken)"] = {
110796,
},
["Zhu's Despair: Force Cast See Ken-Ken Questgiver"] = {
110800,
},
["Got Flag 1"] = {
110815,
},
["Got Flag 2"] = {
110816,
},
["Got Flag 3"] = {
110817,
},
["Got Flag 4"] = {
110818,
},
["Got Flag 5"] = {
110819,
},
["Got Flag 6"] = {
110820,
},
["Got Flag 7"] = {
110821,
},
["Got Flag 8"] = {
110822,
},
["Got Flag 9"] = {
110823,
},
["Got Flag 10"] = {
110824,
},
["Floating Combat Text Bug"] = {
110834,
},
["La bestia está cerca"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["Alma sobrecargada"] = {
110852,
111129,
},
["Invocar dragón amarillo"] = {
110859,
110950,
},
["Summon Rider 1"] = {
110860,
},
["Summon Rider 1 Mount"] = {
110861,
},
["Summon Rider 2 Mount"] = {
110862,
},
["Summon Rider 3 Mount"] = {
110863,
},
["Summon Rider 4 Mount"] = {
110864,
},
["Summon Rider 5 Mount"] = {
110865,
},
["Summon Rider 5"] = {
110866,
},
["Summon Rider 4"] = {
110867,
},
["Summon Rider 3"] = {
110868,
},
["Summon Rider 2"] = {
110869,
},
["Posición"] = {
110876,
370621,
},
["Emote - 'GO'"] = {
110879,
},
["Primer puesto"] = {
110880,
},
["Segundo puesto"] = {
110881,
},
["Tercer puesto"] = {
110882,
},
["Cuarto puesto"] = {
110883,
},
["Quinto puesto"] = {
110884,
},
["Sexto puesto"] = {
110885,
},
["Eastern Fire Aura"] = {
110939,
},
["Summon Eastern Fire Bunny"] = {
110940,
},
["Fiery Aura Small"] = {
110941,
},
["Alma electrizante"] = {
110945,
},
["Rugido cavernoso"] = {
110947,
201289,
},
["Track Master Auras"] = {
110951,
},
["Manos de pureza"] = {
110953,
110954,
},
["Golpe fanático"] = {
110956,
},
["Summon Northern Fire Bunny"] = {
110957,
},
["Northern Fire Aura"] = {
110958,
},
["Player Farm - Plots 1-4"] = {
110961,
},
["Player Farm - Summon Tilled Soil"] = {
110962,
},
["Player Farm - Summon Untilled Soil"] = {
110964,
},
["Player Farm - Summon Parched Green Cabbage"] = {
110965,
},
["Player Farm - Summon Growing Green Cabbage"] = {
110967,
},
["Player Farm - Summon Ripe Green Cabbage"] = {
110970,
},
["Southern Fire Aura"] = {
110971,
},
["Summon Southern Fire Bunny"] = {
110972,
},
["Invocar a Doza"] = {
110974,
},
["Invocar a Dezco"] = {
110984,
},
["Invocar a Nala"] = {
110985,
},
["Invocar a Leza"] = {
110986,
},
["Invocar a Kang"] = {
110987,
},
["Invocar armígero"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["Labrar tierra"] = {
111003,
115344,
},
["Telaraña Telaceniza"] = {
111009,
},
["Player Farm - Crop Where Am I?"] = {
111011,
},
["Player Farm - Plot You Are Here"] = {
111016,
},
["Arc Lightning Prevention"] = {
111018,
},
["Player Farm - Summon Plot 1"] = {
111019,
},
["Invocar voz de Leza"] = {
111020,
},
["Player Farm - Summon Plot 2"] = {
111021,
},
["Player Farm - Plot 1 Bit A Flag"] = {
111022,
},
["Player Farm - Plot 1 Bit B Flag"] = {
111023,
},
["Player Farm - Plot 1 Mod Bit A Flag"] = {
111025,
},
["Player Farm - Plot 1 Mod Bit B Flag"] = {
111026,
},
["Player Farm - Plot 1 Bit A Clear"] = {
111027,
},
["Player Farm - Plot 1 Bit B Clear"] = {
111028,
},
["Player Farm - Plot 1 Mod Bit A Clear"] = {
111029,
},
["Player Farm - Plot 1 Mod Bit B Clear"] = {
111030,
},
["Player Farm - Tilled"] = {
111034,
},
["Player Farm - Creator Check Heartbeat"] = {
111035,
},
["Invocar a la ancestro Anli"] = {
111048,
},
["Invocar a Jenova"] = {
111049,
},
["Lluvia de flores de cerezo"] = {
111083,
},
["Player Farm - Plot 2 Bit A Flag"] = {
111084,
},
["Player Farm - Plot 2 Bit A Clear"] = {
111085,
},
["Player Farm - Plot 2 Bit B Clear"] = {
111086,
},
["Player Farm - Plot 2 Bit B Flag"] = {
111087,
},
["Player Farm - Plot 2 Mod Bit A Flag"] = {
111088,
},
["Player Farm - Plot 2 Mod Bit A Clear"] = {
111089,
},
["Player Farm - Plot 2 Mod Bit B Clear"] = {
111090,
},
["Player Farm - Plot 2 Mod Bit B Flag"] = {
111091,
},
["Invocar flores"] = {
111092,
},
["Plantar repollo verde"] = {
111102,
},
["Player Farm - Green Cabbage Planted"] = {
111105,
},
["Invocar proles de Telaceniza"] = {
111106,
},
["Emitir sentencia"] = {
111107,
},
["Regadera oxidada"] = {
111108,
251780,
},
["Atendido"] = {
111109,
},
["Player Farm - Plot 1 Daily Bit Flag"] = {
111114,
},
["Player Farm - Plot 1 Daily Bit Clear"] = {
111115,
},
["Player Farm - Plot 2 Daily Bit Flag"] = {
111116,
},
["Player Farm - Plot 2 Daily Bit Clear"] = {
111117,
},
["Cosechar repollo verde"] = {
111123,
},
["Player Farm - Harvested"] = {
111126,
},
["Baby Front"] = {
111135,
},
["Muffin Cosmetic"] = {
111148,
},
["Summon Player 1"] = {
111175,
111244,
},
["Summon Player 2"] = {
111176,
111245,
},
["Summon Player 3"] = {
111177,
111246,
},
["Summon Player 4"] = {
111178,
111247,
},
["Summon Player 5"] = {
111179,
111248,
},
["Summon Master 1"] = {
111180,
111249,
},
["Summon Master 2"] = {
111181,
111250,
},
["Summon Master 3"] = {
111182,
111251,
},
["Summon Master 4"] = {
111183,
111252,
},
["Summon Master 5"] = {
111184,
111253,
},
["Summon Camera Vehicle"] = {
111186,
111255,
},
["Portal a la Cima Kun-Lai"] = {
111194,
},
["Liberar cautivo"] = {
111206,
170007,
170019,
170021,
170022,
170023,
172710,
172711,
172712,
172713,
312101,
1259069,
1264901,
},
["Yugo gélido"] = {
111209,
111239,
111856,
114886,
278542,
279684,
279685,
},
["Anduin Skin Sea Snake"] = {
111214,
},
["Hojas de Luz"] = {
111215,
111216,
111394,
112955,
193108,
},
["Alcance de dragón"] = {
111217,
},
["Summon Watermelon 1"] = {
111225,
},
["Summon Watermelon 2"] = {
111226,
},
["Summon Watermelon 3"] = {
111227,
},
["Muro de hielo"] = {
111231,
122443,
122449,
122450,
122451,
122482,
134587,
205161,
250732,
265041,
290445,
290446,
302457,
352278,
353703,
354036,
355623,
397239,
397240,
397241,
},
["Santuario de duendes"] = {
111235,
},
["Foo Dog State"] = {
111241,
},
["Revivir guardián"] = {
111242,
},
["Phylactery Filled"] = {
111256,
},
["Preparar para explotar"] = {
111260,
},
["Invocar explosivos"] = {
111261,
},
["Lanzar huevo"] = {
111262,
111273,
141952,
466593,
1266874,
1284661,
},
["Comer huevo pequeño"] = {
111265,
},
["Comer huevo medio"] = {
111267,
},
["Pegar puñetazo a huevo grande"] = {
111269,
},
["Calabacín mortal"] = {
111270,
},
["Calabaza mortal"] = {
111272,
},
["Punch Trigger"] = {
111274,
},
["Sandía mortal"] = {
111278,
},
["Invocar huevo"] = {
111279,
161003,
242378,
242384,
},
["Invocar pájaro"] = {
111280,
},
["Atacar al maestro"] = {
111302,
},
["Sostener huevo pequeño"] = {
111313,
},
["Memorial Flame Impact"] = {
111314,
},
["Sostener huevo medio"] = {
111317,
},
["Armadura pesada"] = {
111323,
113959,
235614,
},
["Barrera de escudos"] = {
111324,
},
["Dog Charge PH"] = {
111335,
},
["Extraer sha"] = {
111393,
111395,
111431,
111764,
111768,
111806,
111807,
},
["Beneficio de carrera de ruedo"] = {
111396,
},
["Entregar salud"] = {
111398,
},
["Ímpetu ardiente"] = {
111400,
137205,
175370,
176092,
176106,
176115,
176117,
178204,
201270,
201276,
201286,
202541,
202542,
202543,
202544,
202545,
456728,
456729,
456730,
},
["Calmándose"] = {
111406,
},
["Resolución impávida"] = {
111418,
},
["Fill Phylactery"] = {
111441,
},
["Speed Buff"] = {
111445,
},
["Revivir enviado de Villarroca"] = {
111446,
},
["Invocar a Yoon"] = {
111466,
111536,
114602,
},
["Pasos de hielo"] = {
111524,
},
["Summon Western Fire Bunny"] = {
111525,
},
["Western Fire Aura"] = {
111526,
},
["Smoke From Fire Wide"] = {
111534,
},
["Invocar a Mung-Mung"] = {
111537,
114605,
131310,
},
["Invocar a Fung"] = {
111538,
114604,
131321,
},
["Invocar a Zarpa Fangosa"] = {
111539,
114603,
},
["Cosechar fulgente del claro"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["Trabazón de la muerte"] = {
111570,
111573,
},
["Fire Tome"] = {
111574,
},
["Perro hambriento"] = {
111578,
111581,
111582,
111589,
111598,
},
["Deflagración de sha"] = {
111579,
111812,
114340,
129696,
},
["Purga ígnea"] = {
111580,
},
["Llamarada oscura"] = {
111585,
111587,
111609,
111628,
},
["Sha ardiente"] = {
111588,
},
["Destrozar alma"] = {
111594,
111596,
115438,
209980,
209981,
210038,
219811,
219814,
219818,
219819,
219820,
219821,
222797,
222798,
222799,
222802,
321126,
328955,
395035,
395037,
395043,
},
["Destrozar calabozo"] = {
111595,
},
["Cauterizar la herida"] = {
111601,
111632,
},
["Cólera de hielo"] = {
111610,
111616,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["Tinta"] = {
111627,
185163,
195107,
314789,
314790,
},
["Torturar alma"] = {
111631,
111637,
114658,
321038,
337809,
338063,
},
["Conjurar portal"] = {
111633,
114567,
400905,
},
["Perro malo"] = {
111638,
},
["Alma llameante"] = {
111642,
235365,
238118,
389176,
411008,
422067,
423530,
426898,
},
["Tinta onírica"] = {
111645,
},
["Tinta de luz estelar"] = {
111646,
},
["Perro enfadado 1"] = {
111647,
},
["Perro enfadado 2"] = {
111648,
},
["Angustia desatada"] = {
111649,
295427,
295428,
295866,
352013,
},
["Perro enfadado 3"] = {
111650,
},
["Swirling Pool Aura"] = {
111651,
},
["The Great Water Hunt: Credit"] = {
111654,
},
["Mudmug Gathering Aura"] = {
111655,
},
["Invocar tanque saboteado"] = {
111657,
},
["Dog Fixate, Apply"] = {
111658,
},
["Dog Fixate, Clear Last"] = {
111659,
},
["Dog Fixate, Clear All"] = {
111660,
},
["¡Machaque!"] = {
111662,
111666,
},
["Pulso de tanque"] = {
111663,
111664,
},
["Dog Fixate, Clear End"] = {
111665,
},
["Cabezazo arremetedor"] = {
111668,
111671,
118685,
121468,
130772,
},
["Summon Books"] = {
111669,
141345,
141346,
},
["Requisito de resurrección"] = {
111672,
},
["Controlar no-muerto"] = {
111673,
},
["Reiniciar perro"] = {
111674,
},
["Invocar vagador Tarascada"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["Succionar glóbulos de agua"] = {
111677,
},
["Invocar reptador Brealinfa"] = {
111679,
},
["Invocar punzador del claro"] = {
111680,
},
["Vulnerability Visual"] = {
111682,
},
["Fuego solar arremolinado"] = {
111683,
111720,
},
["Lilian Recombine Cosmetic"] = {
111687,
},
["Explosión de glóbulo de agua"] = {
111689,
},
["Ritual de purificación"] = {
111690,
126848,
207215,
407402,
408146,
408171,
410895,
},
["The Great Water Hunt: Holding 2 Barrels"] = {
111692,
},
["The Great Water Hunt: Holding 3 Barrels"] = {
111693,
},
["The Great Water Hunt: Holding 1 Barrel"] = {
111694,
},
["Bowmen Dummy"] = {
111697,
111699,
},
["Apariciones"] = {
111698,
112060,
},
["Invocar liberador de enjambres"] = {
111702,
},
["Stake Checker"] = {
111703,
111704,
},
["Sombrío"] = {
111705,
131234,
244816,
278370,
464040,
1215813,
1253899,
1268703,
},
["Spirit-Touched Water Effect"] = {
111709,
},
["Invocar a monstruos agregados"] = {
111714,
111740,
131260,
131261,
144489,
154467,
156694,
160959,
181156,
181301,
182262,
230262,
287161,
287440,
},
["Sirviente esclavo"] = {
111715,
},
["Bowmen Engulfing Mantid"] = {
111716,
111718,
},
["Poder oscuro"] = {
111719,
136507,
180054,
180238,
185105,
185106,
187484,
},
["Pacto necrótico"] = {
111722,
},
["Deflagración de fuego solar"] = {
111737,
},
["Ping Haohan"] = {
111741,
},
["Incineración de las Sombras"] = {
111752,
},
["Talismán de Tejecanto"] = {
111760,
},
["Bowmen Engage"] = {
111763,
111767,
},
["Periodic Trigger P2"] = {
111769,
},
["Cosmetic - Trapped Portal to Darnassus"] = {
111770,
},
["Portal demoníaco"] = {
111771,
113886,
113890,
113895,
113896,
113899,
113900,
113902,
113904,
113942,
120729,
130935,
138649,
143251,
154934,
159326,
159720,
160035,
160036,
168039,
169967,
174035,
176726,
176729,
183004,
186459,
189169,
189170,
189816,
189817,
196982,
207940,
207944,
210230,
211596,
211751,
226321,
229591,
229599,
229607,
229610,
231809,
233153,
233154,
233249,
233299,
233301,
234298,
236671,
236762,
247189,
311699,
361652,
362227,
384645,
1214675,
1214730,
1214740,
1216137,
1216138,
1218104,
1218334,
1219353,
1264230,
1264231,
1264264,
1264266,
},
["Desatado"] = {
111772,
443938,
1227956,
1249247,
1249248,
},
["Puyazo de las Sombras"] = {
111773,
111775,
},
["Tromba espiritual"] = {
111774,
125621,
125622,
134674,
168621,
168622,
168624,
256869,
256873,
256875,
256879,
329754,
},
["Shadow Shiv Vehicle Aura"] = {
111776,
},
["Deflagración de carne"] = {
111778,
111779,
111780,
130618,
130620,
130621,
130622,
144378,
151953,
151954,
151957,
},
["Entrega de regalo"] = {
111784,
},
["Summon Ox Cart, Two Statues -> Village, Uneventful"] = {
111788,
},
["Dar regalo favorito"] = {
111791,
},
["Dar comida"] = {
111795,
111799,
111815,
111817,
111819,
111821,
111823,
111825,
111904,
111906,
},
["Dar regalo"] = {
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
1249821,
},
["Filo profano"] = {
111801,
},
["Viaje gratis"] = {
111803,
},
["Invocar ceniza"] = {
111808,
},
["Forcecast Summon Ash"] = {
111811,
},
["Invocar a Lyalia"] = {
111814,
111833,
},
["Exaltado"] = {
111820,
},
["Veneno antiguo"] = {
111826,
},
["Delivery Cart Start Trigger"] = {
111827,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["Naipe de la Luna Negra de Nieblas"] = {
111830,
},
["Invocar centinela de La Incursión"] = {
111831,
111832,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["Instinto de la manada"] = {
111837,
111839,
289415,
289416,
},
["Miembro de la manada"] = {
111838,
},
["Saludable"] = {
111840,
1240647,
},
["Bebida refrescante"] = {
111841,
297379,
298012,
303241,
1265140,
1265145,
},
["Comida refrescante"] = {
111842,
},
["Invocar a Vaeldrin"] = {
111843,
112872,
},
["Visión mental de Vaeldrin"] = {
111844,
},
["Impale Disarm Self"] = {
111846,
},
["Recuperar espada"] = {
111847,
},
["Cancel Impale"] = {
111848,
},
["Transferir vida"] = {
111849,
112853,
},
["Prisión de relámpagos"] = {
111850,
117398,
117436,
122874,
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["Explosión de fuego solar"] = {
111853,
},
["Hoja oxidada"] = {
111855,
222471,
},
["Creación de naipe de la Luna Negra"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Grimorio: Diablillo"] = {
111859,
},
["Baraja del Tigre"] = {
111860,
},
["Baraja del Buey"] = {
111868,
},
["Baraja de la grulla"] = {
111876,
},
["Baraja del Dragón"] = {
111884,
},
["Pandaren Spirit Kill Credit"] = {
111893,
},
["Comida para perros"] = {
111894,
113098,
113099,
},
["Grimorio: Abisario"] = {
111895,
},
["Grimorio: Súcubo"] = {
111896,
},
["Grimorio: Manáfago"] = {
111897,
},
["Grimorio: Guardia vil"] = {
111898,
},
["Sabroso"] = {
111900,
122913,
},
["Provocación sabrosa"] = {
111901,
},
["Abanico con inscripciones"] = {
111908,
},
["Abanico de jade con inscripciones"] = {
111909,
},
["Abanico rojo con inscripciones"] = {
111910,
},
["Informe de Alynna"] = {
111914,
},
["Fuegos artificiales recogepomas"] = {
111915,
},
["Atiborrado"] = {
111916,
139037,
163871,
214573,
214574,
424057,
428642,
467924,
467925,
1227319,
1227566,
1240377,
1285031,
},
["Bastón de amapola de lluvia"] = {
111917,
},
["Bastón de grulla con inscripciones"] = {
111918,
},
["Bastón de dragón con inscripciones"] = {
111919,
},
["Bastón de hierro fantasma"] = {
111920,
},
["Bastón de tigre con inscripciones"] = {
111921,
},
["Extinción"] = {
111961,
329107,
407658,
1238764,
1238765,
1238766,
1238773,
1238774,
1238775,
1245734,
1252455,
},
["Blanche's Boomer Brew Power Bar"] = {
112038,
},
["Fuegos artificiales del Shadopan"] = {
112039,
112875,
},
["Brebaje"] = {
112040,
474005,
},
["Explosión de fuegos artificiales del Shadopan"] = {
112041,
},
["Presencia amenazadora"] = {
112042,
134477,
328203,
328205,
441181,
441201,
},
["Pergamino de runas de entereza III"] = {
112045,
},
["Invocar atracador mogu"] = {
112050,
},
["Forcecast Summon Mogu Reaver"] = {
112051,
},
["Aura pequeña"] = {
112052,
},
["Medium Aura"] = {
112053,
},
["Gran aura"] = {
112054,
},
["Orbe de Poder"] = {
112055,
116524,
121164,
121175,
121176,
121177,
125344,
125345,
125346,
125347,
127163,
127959,
141681,
},
["Víctima de Calabozo Arcano"] = {
112056,
},
["Cosmetic Soul Rip (Lilian Voss)"] = {
112057,
112058,
},
["Encantar pechera: temple poderoso"] = {
112059,
},
["Shadowpan Scout Found Credit"] = {
112061,
},
["Camo-vertex (pink-purple)"] = {
112062,
},
["Invocar espíritu de Lilian Voss"] = {
112063,
},
["Small Zone Rectangle"] = {
112072,
},
["Medium Zone Rectangle"] = {
112073,
},
["Large Zone Rectangle"] = {
112074,
},
["Perro muy hambriento"] = {
112075,
112076,
112077,
112090,
112093,
},
["Cosmetic Soul Rip Beam (Spirit)"] = {
112081,
},
["Shadowpan Scout Speak Ping"] = {
112083,
},
["Disparar luz"] = {
112085,
},
["Unsafe Passage: Kill Credit"] = {
112094,
},
["Small Zone Sphere"] = {
112097,
},
["Medium Zone Sphere"] = {
112098,
},
["Large Zone Sphere"] = {
112099,
},
["Facultad de glifo"] = {
112104,
},
["Establecer glifo"] = {
112105,
124403,
},
["Glifo de Festín de halcones"] = {
112429,
115943,
},
["Glifo de Cólera ardiente"] = {
112430,
115946,
},
["Glifo de Relámpago crepitante del tigre"] = {
112462,
125931,
},
["Glifo de Honor"] = {
112464,
125732,
},
["Glifo de Tigre del sol naciente"] = {
112466,
125151,
},
["Glifo de Pose de lucha"] = {
112469,
125872,
},
["Cielos"] = {
112660,
},
["Festín del halcón"] = {
112792,
115944,
},
["Cólera ardiente"] = {
112793,
115993,
414992,
422696,
423259,
424771,
},
["Figura espectral"] = {
112833,
119012,
119030,
119032,
},
["Survival Ring Flame Area"] = {
112834,
},
["Survival Ring Flame Power Bar"] = {
112836,
},
["Estrella arrojadiza de duende"] = {
112837,
},
["Invocar orbe del Valle del Poder"] = {
112839,
},
["Summon Cocoon Collision"] = {
112845,
},
["Invocar capullo"] = {
112846,
},
["Clear Cocoon"] = {
112851,
},
["Infusión de Vaeldrin"] = {
112852,
},
["Afligido por el sha"] = {
112855,
129572,
},
["Estrella arrojadiza envenenada"] = {
112856,
},
["Veneno agresivo"] = {
112865,
},
["Invocar señor del vacío"] = {
112867,
},
["Invocar shivarra"] = {
112868,
267994,
},
["Invocar observador"] = {
112869,
168138,
},
["Invocar guardia de cólera"] = {
112870,
159005,
184351,
202967,
267995,
360609,
},
["Shadowpan Firework Player Trigger"] = {
112876,
},
["Survival Ring Flame Success Credit"] = {
112877,
},
["Alimentación primaria"] = {
112879,
140741,
},
["Unsafe Passage: Begin"] = {
112881,
},
["Unsafe Passage: Ambush 1"] = {
112886,
},
["Nube de humo de trampa hozen"] = {
112895,
},
["Drenar sangre"] = {
112896,
274787,
292349,
},
["Ring de batalla"] = {
112897,
292248,
292293,
297014,
442633,
1227534,
1227590,
},
["Battle Ring Attacker Ping"] = {
112898,
292301,
297015,
312205,
420519,
442634,
467623,
1227591,
},
["Battle Ring Area"] = {
112899,
},
["Unsafe Passage: Summon Ambusher A"] = {
112900,
},
["Unsafe Passage: Summon Ambusher B"] = {
112901,
},
["Unsafe Passage: Riverblade Volley"] = {
112903,
},
["Rechazo derrotado"] = {
112905,
},
["Forcecast Defeated Knockback"] = {
112906,
},
["On Kill Proc"] = {
112907,
},
["Battle Ring Sanctuary"] = {
112909,
},
["¡+10 puntos de victoria!"] = {
112910,
},
["Salva de odio"] = {
112911,
},
["¡+3 puntos de victoria!"] = {
112912,
},
["¡+4 puntos de victoria!"] = {
112913,
},
["¡+5 puntos de victoria!"] = {
112914,
},
["Cancel Battle Ring"] = {
112915,
},
["Unsafe Passage: Arrow Visual"] = {
112916,
},
["Charco de las Sombras"] = {
112918,
112929,
221212,
221213,
},
["Desguarnecido"] = {
112920,
113969,
113970,
116535,
153464,
},
["Invocar abisal"] = {
112921,
112922,
140762,
140763,
157214,
157216,
157899,
157904,
159562,
159569,
159603,
159610,
159613,
159617,
159655,
159656,
159657,
159658,
159659,
159660,
159681,
164508,
170046,
171064,
},
["Unsafe Passage: Summon Ambusher C"] = {
112923,
},
["Unsafe Passage: Summon Ambusher D"] = {
112924,
},
["Invocar guarda terrorífico"] = {
112926,
112927,
157897,
},
["Golpe decapitador"] = {
112930,
223948,
},
["Anillo de malicia"] = {
112932,
112933,
112969,
131521,
131522,
},
["Vómito de cerveza"] = {
112954,
},
["Carrot Breath Summon"] = {
112956,
},
["Unsafe Passage: Summon Refugees"] = {
112959,
},
["Open Keg Cosmetic"] = {
112960,
},
["Murbellino"] = {
112992,
112993,
},
["Ojo de la Legión"] = {
112994,
172119,
172120,
172133,
},
["Pergamino de sabiduría"] = {
112996,
},
["Unsafe Passage: Arrow Visual Until Canceled"] = {
113008,
},
["Informe de Nala"] = {
113010,
},
["Flechas de fuego infernal"] = {
113017,
126581,
},
["Dar cubo de comida a un perro"] = {
113019,
},
["Toque de debilidad"] = {
113022,
},
["Unsafe Passage: Summon Refugee A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
},
["Lanzar cubo de comida para perros carnosa"] = {
113029,
},
["Trigger Nearby Pandaren Spirit"] = {
113031,
},
["Unsafe Passage: Summon Refugee B"] = {
113032,
},
["Unsafe Passage: Summon Refugee C"] = {
113033,
},
["Unsafe Passage: Summon Refugee D"] = {
113034,
},
["Binan Village Intro Event: Summon Yaungol Invader 000"] = {
113035,
},
["Binan Village Intro Event: Kill Refugee 000"] = {
113036,
},
["Binan Village Intro Event: Kill Yaungol Invader 000"] = {
113038,
},
["Binan Village Intro Event: Summon Binan Warrior 000"] = {
113040,
},
["Unsafe Passage: Force Cast Ambush 1"] = {
113042,
},
["Inscripción de perla de dragón secreta"] = {
113044,
127022,
},
["Inscripción de ala de grulla secreta"] = {
113045,
127023,
},
["Inscripción de garra de tigre secreta"] = {
113046,
127021,
},
["Inscripción de colmillo de tigre secreta"] = {
113047,
127020,
},
["Inscripción de cuerno de buey secreta"] = {
113048,
127024,
},
["Unsafe Passage: Koro's Roll"] = {
113053,
},
["Caminaniebla"] = {
113066,
215576,
353110,
353111,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 001"] = {
113070,
},
["Binan Village Intro Event: Summon Yaungol Invader 001"] = {
113071,
},
["Binan Village Intro Event: Summon Binan Warrior 001"] = {
113077,
},
["Binan Village Intro Event: Kill Refugee 001"] = {
113079,
},
["Binan Village Intro Event: Kill Yaungol Invader 001"] = {
113080,
},
["Invocar a Rell Brisa Nocturna"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Porte de cazador de demonios"] = {
113095,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Dogs to Location"] = {
113106,
},
["Perro dormido"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["Calabozo Arcano"] = {
113119,
},
["Draco vil"] = {
113120,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Crear cerveza"] = {
113126,
124926,
},
["Unsafe Passage: Help Koro Up"] = {
113142,
},
["Generic Red Cat's Mark"] = {
113145,
},
["Unsafe Passage: GT to Koro"] = {
113146,
},
["Capullo diminuto"] = {
113149,
113151,
113152,
113823,
113824,
},
["Unsafe Passage: Ambush 2"] = {
113153,
},
["Unsafe Passage: Force Cast Ambush 2"] = {
113154,
},
["Unsafe Passage: Summon Ambusher E"] = {
113155,
},
["Unsafe Passage: Summon Ambusher F"] = {
113156,
},
["Unsafe Passage: Waylayer Slide Effect"] = {
113157,
},
["Unsafe Passage: Waylayer Slide Trigger"] = {
113158,
},
["Yaungol muerto"] = {
113161,
},
["Call Out Their Leader: Summon Yaungol War Leader"] = {
113165,
},
["Cancel Generic Quest Invisibility Detection 2"] = {
113166,
},
["Unsafe Passage: Cancel Ambusher E Aura"] = {
113172,
},
["Unsafe Passage: Cancel Ambusher F Aura"] = {
113173,
},
["Objetivo andante"] = {
113174,
},
["Escafandra"] = {
113175,
119689,
203260,
262788,
264846,
276114,
1213473,
},
["Unsafe Passage: Koro's Beatdown"] = {
113189,
},
["Unsafe Passage: Summon Scout Actor"] = {
113191,
},
["Cosmetic - Bloodlust (State Only)"] = {
113192,
},
["Dragón nimbo de jade"] = {
113199,
},
["Call Out Their Leader: Area Aura"] = {
113243,
},
["Faction Choice Trigger Spell: Alliance"] = {
113244,
},
["Faction Choice Trigger Spell: Horde"] = {
113245,
},
["Cosmetic - Fire"] = {
113258,
130483,
130492,
150436,
},
["Cosmetic - Smoke"] = {
113259,
185867,
329330,
},
["Generic Dummy Aura"] = {
113262,
114350,
119895,
130282,
131054,
135782,
136526,
143824,
288171,
},
["NPC Indicator"] = {
113270,
},
["Dolor explosivo"] = {
113280,
113312,
114882,
},
["Combinar restos"] = {
113282,
},
["Dit Da Jow"] = {
113285,
},
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["Intensidad"] = {
113315,
113316,
113394,
246163,
246164,
434254,
1264649,
},
["Registrar aldeano Aleta de Nácar"] = {
113343,
},
["Desmayo etílico"] = {
113351,
},
["Into the Wilds: Credit and Item"] = {
113352,
},
["Fragmento restaurador"] = {
113354,
},
["Vaina maldita"] = {
113355,
},
["Launch Quest - Face to Face"] = {
113358,
},
["Quemador de libros"] = {
113364,
113366,
},
["Yak Statuette Cosmetic"] = {
113365,
},
["Permanent Feign Death (Stun) (No Visual)"] = {
113368,
},
["Into the Wilds: I'm A Spear"] = {
113371,
},
["Disipación"] = {
113379,
113819,
121094,
137105,
137187,
142522,
143592,
194283,
195543,
195993,
195997,
207108,
209360,
214369,
227379,
232896,
233167,
237134,
248602,
251806,
255602,
256068,
258626,
261191,
265007,
280002,
280292,
307746,
307771,
323438,
323488,
411006,
411007,
1245869,
1279148,
1286963,
1292531,
1297637,
},
["Scan for Enemies"] = {
113384,
},
["Efecto de portal: Floralba"] = {
113391,
},
["Dura lección"] = {
113395,
113420,
113473,
124003,
315254,
},
["Archery Target Dummy Vehicle Record"] = {
113399,
114877,
},
["Kill Credit - Peiji Alerage"] = {
113431,
},
["Kill Credit - Toya Flamelager"] = {
113432,
},
["Copiar nombre"] = {
113435,
},
["Defensa heroica"] = {
113436,
125574,
125575,
125576,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["Contaminado por la ira"] = {
113468,
},
["Crecer champiñón"] = {
113499,
},
["Sacudida de dolor"] = {
113501,
454192,
454193,
},
["Invocar guerrero hozen"] = {
113502,
},
["Golpe de jade"] = {
113503,
126949,
},
["Espada de viento"] = {
113504,
},
["Boss Emote - Emperor 1"] = {
113527,
},
["Boss Emote - Emperor 2"] = {
113528,
},
["Boss Emote - Emperor 3"] = {
113529,
},
["Boss Emote - Emperor 4"] = {
113530,
},
["Keg on Back"] = {
113532,
},
["Forcecast Player to Summon Flag"] = {
113538,
},
["Golden Lotus Banner, On The Ground"] = {
113540,
},
["Invocar a Lo Aguardiente"] = {
113541,
113834,
},
["Golden Lotus Banner, Erect"] = {
113543,
},
["Golden Lotus Banner Interact Ping"] = {
113556,
},
["Refugee Camp Act II: Begin"] = {
113615,
},
["Libros ardientes"] = {
113616,
113620,
373919,
390521,
},
["Force Cast - Refugee Camp Act II: Begin"] = {
113617,
},
["Refugee Camp Act II: Ping to Begin"] = {
113619,
},
["Infección malyrian"] = {
113624,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["Recoger polvo"] = {
113635,
113640,
},
["Aliento de dragón superior"] = {
113641,
113653,
113657,
114795,
},
["Disparo pasmante"] = {
113642,
},
["Boneweaving"] = {
113647,
},
["Reptador de la espesura"] = {
113649,
},
["Hunter Commander Controller"] = {
113670,
113688,
},
["Saco de grano"] = {
113671,
130197,
},
["Soltar saco de grano"] = {
113681,
},
["Mente acelerada"] = {
113682,
},
["Quemadura Bocardiente"] = {
113684,
113698,
},
["Phylactery Destroyed"] = {
113685,
},
["Invocar guardahuesos tejido"] = {
113686,
113803,
113820,
113821,
},
["Force Cast Free Mothfighter"] = {
113692,
},
["Boss Emote - Meditation Instruction"] = {
113693,
},
["Salto fijado"] = {
113708,
124112,
},
["Atrapado en seda"] = {
113715,
},
["Invocar hozen"] = {
113716,
113717,
113718,
},
["Hadas serviciales"] = {
113720,
114887,
},
["Staggering Shot Dummy"] = {
113725,
},
["Torbellino de ilusión"] = {
113730,
113737,
113774,
113775,
113808,
114048,
115130,
},
["Los sudores sombríos"] = {
113732,
},
["Desplazamiento espiritual"] = {
113735,
184293,
184553,
},
["Puño de Zarpa Blanca"] = {
113736,
},
["Aturdimiento de Zarpa Blanca"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Invocar a Ren"] = {
113744,
},
["Force Cast Summon Ren"] = {
113745,
},
["Abandon Aura"] = {
113748,
},
["Wood Sprite Channel"] = {
113749,
},
["Vórtice de agua"] = {
113762,
123807,
},
["Oxidación"] = {
113763,
113765,
296077,
395755,
432098,
},
["Patada de tormenta de Fuego"] = {
113764,
113766,
},
["Quemar cuerda"] = {
113771,
},
["Invocación potenciada"] = {
113782,
303679,
303681,
},
["Lanzamiento de escudo antidisturbios"] = {
113783,
121628,
121629,
},
["Granada de crocolisco"] = {
113790,
},
["Lanzar objetivo de tiro con arco"] = {
113791,
},
["Transformación de crocolisco"] = {
113793,
},
["Bendición del agua"] = {
113797,
},
["Water Sprite Channel"] = {
113798,
124134,
},
["Revitalizar naturaleza"] = {
113804,
113805,
123836,
},
["Tormenta de cólera"] = {
113806,
115831,
115832,
119915,
122302,
123862,
123863,
159033,
159034,
},
["Anti-Exploit Teleport"] = {
113817,
},
["Burning"] = {
113822,
},
["Puño de falcón"] = {
113826,
401292,
401293,
},
["Invocar a Syra Cerveza Colérica"] = {
113835,
},
["Summon Actors"] = {
113837,
},
["Force Cast Summon Actors"] = {
113839,
},
["Force Cast Summon Syra Alerage"] = {
113840,
},
["Cosmetic - Ready Thrown (Upper Body) Anim Kit"] = {
113841,
},
["Contaminación de la ira"] = {
113843,
},
["Disparo perfecto"] = {
113845,
},
["Último recurso"] = {
113846,
209258,
},
["Masacrar a los débiles"] = {
113847,
},
["Alma oscura: inestabilidad"] = {
113858,
},
["Alma oscura: miseria"] = {
113860,
},
["Llevando tesoro"] = {
113863,
113874,
113875,
113876,
363697,
387070,
387082,
},
["Kunzen Ritual Ember"] = {
113864,
},
["Escudo óseo mejorado"] = {
113865,
374715,
},
["Destello cegador"] = {
113866,
158431,
160066,
167954,
195636,
219679,
255645,
271741,
},
["Kunzen Ritual Beam"] = {
113870,
},
["Espíritus rotatorios"] = {
113871,
113872,
},
["Eliminar talento"] = {
113873,
127649,
127650,
},
["Kunzen Ritual Area"] = {
113877,
},
["Kunzen Ritual Damage"] = {
113879,
},
["Sha Wall Crawler Despawn Aura"] = {
113887,
},
["Unsafe Passage: Arrow Visual Until Canceled (NE)"] = {
113888,
},
["Unsafe Passage: Arrow Visual Until Canceled (TA)"] = {
113889,
},
["Dar patada a una brasa"] = {
113891,
},
["Taxi: Glassfin Village to Dawnblossom"] = {
113893,
},
["Colocar fuegos artificiales"] = {
113897,
},
["0 cargas verdes"] = {
113930,
},
["0 cargas moradas"] = {
113931,
},
["Cañón listo"] = {
113933,
},
["Carrying Treasure Cancel"] = {
113940,
},
["Crear estofado"] = {
113950,
},
["Soltar oro"] = {
113951,
113954,
113956,
},
["Echando una cabezada"] = {
113955,
},
["Inspirar a defensor Ala de Grulla"] = {
113958,
},
["Crane Temple - Transform to Haunt of Despair"] = {
113960,
},
["Wail of Despair Effect"] = {
113961,
},
["Dardos espinados"] = {
113967,
},
["Juego de té pandaren"] = {
113968,
},
["Tablero de juego pandaren"] = {
113971,
},
["Jarras gemelas del cervecero fundador Quan Tou Kuo"] = {
113972,
},
["Bastón para caminar del cervecero fundador Ren Yun"] = {
113973,
},
["Barril vacío del cervecero fundador Xin Wo Yin"] = {
113974,
},
["Espejo de bronce tallado"] = {
113975,
},
["Figurilla funeraria de porcelana taraceada en oro"] = {
113976,
},
["Tarros de boticario"] = {
113977,
},
["Perla de Yu'lon"] = {
113978,
},
["Confalón de Niuzao"] = {
113979,
},
["Sombrilla de Chi-Ji"] = {
113980,
},
["Lanza de Xuen"] = {
113981,
},
["Esposas de rebelión"] = {
113982,
},
["Piedra rúnica mogu rajada"] = {
113983,
},
["Brazo de terracota"] = {
113984,
},
["Látigo de huesos petrificado"] = {
113985,
},
["Insignia del Rey del Trueno"] = {
113986,
},
["Edictos del Rey del Trueno"] = {
113987,
},
["Amuleto de hierro"] = {
113988,
},
["Hierro de marcar de Señor de la Guerra"] = {
113989,
},
["Moneda mogu"] = {
113990,
},
["Libro mayor de monumentos desgastado"] = {
113991,
},
["Estatuilla de quilen"] = {
113992,
130486,
},
["Muñeco anatómico"] = {
113993,
130505,
},
["CLICK ME!"] = {
113995,
},
["Lamento de desesperación"] = {
113998,
},
["Púa ósea"] = {
113999,
321654,
321662,
321756,
339642,
339647,
339650,
339652,
1292613,
1292615,
1292616,
1292617,
1305703,
1305704,
1305705,
1305767,
1305768,
1305771,
1311772,
},
["Sacudida"] = {
114000,
167594,
183369,
214485,
216755,
263318,
269616,
269672,
271149,
277164,
279000,
285311,
288000,
297284,
448684,
},
["Lanzamiento perforador"] = {
114004,
114017,
114020,
114021,
114086,
114087,
},
["Bramido profundo"] = {
114006,
218117,
},
["Llama del alma"] = {
114007,
114009,
189536,
189944,
189945,
358689,
359315,
},
["Anticipación"] = {
114015,
344994,
},
["Carrera del toro"] = {
114016,
114019,
114031,
174460,
178948,
187406,
255654,
255723,
306398,
309655,
309659,
314371,
356457,
356458,
},
["Embozo de encubrimiento"] = {
114018,
115834,
115851,
115855,
262176,
264521,
264599,
264888,
275302,
297000,
297001,
297095,
360316,
471143,
},
["Lanzar estatua"] = {
114022,
},
["Herida sañosa"] = {
114026,
115774,
140274,
334960,
368651,
},
["Houndmaster Controller Aura"] = {
114027,
},
["Máscara Qu Mo"] = {
114033,
},
["Fatiga de calabozo"] = {
114034,
},
["Houndmaster Controller, Dog Pause"] = {
114036,
},
["Llevando máscara de Qu Mo"] = {
114037,
},
["Exorcizando manifestación de la ira"] = {
114040,
},
["Houndmaster Controller, Transition Pause"] = {
114041,
},
["Houndmaster Controller, Death Pause"] = {
114042,
},
["Alga regeneradora"] = {
114054,
114058,
114060,
120013,
},
["Despejar vacíos"] = {
114055,
},
["Carnicería sangrienta"] = {
114056,
114084,
160247,
272554,
315261,
381626,
},
["Soulflame Visual"] = {
114057,
},
["Rapidez maravillosa"] = {
114061,
114062,
},
["Flag Tracking Quest"] = {
114063,
118463,
234985,
267190,
286719,
371096,
423387,
423883,
425628,
425629,
425630,
425631,
428497,
428498,
428499,
428501,
428502,
428503,
428504,
428505,
428506,
428507,
431951,
432951,
447279,
1215022,
1246760,
},
["Clear Tracking Quest"] = {
114064,
129834,
},
["Montar yak"] = {
114065,
114793,
305782,
305789,
305928,
306306,
},
["Lavar yak"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["Olor a pino fresco"] = {
114072,
},
["Bone Cosmetic"] = {
114076,
114077,
},
["¡DIENTES ENORMES Y AFILADOS!"] = {
114078,
114080,
114109,
},
["Bone Whirlwind"] = {
114079,
},
["Niebla restauradora"] = {
114083,
294020,
},
["Saña atroz"] = {
114085,
},
["Latigazo de viento"] = {
114089,
118339,
147051,
},
["Conejo de la Luna Negra"] = {
114090,
},
["Latigazo de viento de mano izquierda"] = {
114093,
},
["Invocar yak"] = {
114096,
306530,
306559,
},
["Alma del bosque"] = {
114107,
114108,
114113,
158476,
158477,
158478,
168250,
168255,
},
["Invocar yak raptado"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["Rabieta de mono"] = {
114117,
114140,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["Ataque de yak"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["Sed de sangre hirviente"] = {
114141,
114148,
114155,
},
["Charco de ira en erupción"] = {
114146,
},
["Carga potente"] = {
114147,
225101,
},
["Zas zas"] = {
114149,
},
["Abandon Quest Spell"] = {
114151,
},
["Espíritu inquebrantable"] = {
114154,
392911,
1256763,
1256765,
},
["Summon Jombo Exposition"] = {
114156,
},
["Martillo de la Luz"] = {
114158,
114918,
114919,
122773,
135517,
158402,
158411,
158412,
215382,
215383,
414966,
},
["Estudiando"] = {
114159,
339962,
339985,
344039,
344050,
353692,
392063,
392118,
1243844,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["Prisma Sagrado"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["So Much Fury: Pool of Fury 01"] = {
114167,
},
["Summon Anointed Yak Herd"] = {
114169,
114501,
},
["Pastor de yaks"] = {
114171,
114534,
},
["Charco de ira"] = {
114172,
},
["Despawn Anointed Yak Herd"] = {
114173,
},
["Coagulación"] = {
114176,
1304666,
},
["Muerte de injerto de carne"] = {
114177,
},
["Injerto de carne"] = {
114178,
},
["Suicidio de horror de carne"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["Protección Escarlata"] = {
114185,
114219,
},
["Ride Vehicle Seat 1"] = {
114186,
},
["Seat 2 Despawn"] = {
114188,
},
["Lilian Voss Intro Beam Left"] = {
114194,
},
["So Much Fury: Cosmetic Beam to Jinyu Consumables"] = {
114195,
},
["Llevar jade"] = {
114196,
},
["Lilian Voss Intro Beam Right"] = {
114199,
},
["Lilian Voss Intro Beam Center"] = {
114200,
},
["Intro Gandling Channel"] = {
114201,
},
["So Much Fury: Cosmetic Shadowbolt to Fury Leviathan"] = {
114204,
},
["Estandarte de calavera"] = {
114206,
385348,
385377,
},
["Taxi: Serpent's Spine to Statue Top"] = {
114210,
},
["Taxi: Statue Top to Serpent's Spine"] = {
114211,
},
["Corcoveando"] = {
114215,
},
["Binan Village: Area Trigger A Talk Controller Aura"] = {
114217,
},
["Taxi Spline - Fort Grookin to Ka Pao Rise"] = {
114218,
},
["Binan Village: Area Trigger E Talk Controller Aura"] = {
114220,
},
["Dummy Summon"] = {
114221,
},
["Binan Village: Area Trigger Mayor Talk Controller Aura"] = {
114224,
},
["Intro Ending"] = {
114225,
},
["Lilian Cosmetic"] = {
114231,
},
["Entrega de jade"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Estrella mortal"] = {
114241,
114242,
119887,
119888,
119890,
119944,
119945,
215761,
215763,
215836,
218415,
219196,
337651,
337653,
337655,
341693,
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Colocación de reliquia"] = {
114245,
},
["Cosmetic Channel"] = {
114252,
145431,
145479,
147392,
147449,
151839,
164714,
287547,
337217,
1225822,
1252439,
1252446,
1255201,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["La lección ha terminado"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["Llamar a perro"] = {
114259,
114260,
114390,
124927,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["Reanimate Corpse"] = {
114262,
},
["Boss Hungry Dog"] = {
114265,
},
["Culpa sobrecogedora"] = {
114272,
},
["Invocar esencia de sha"] = {
114273,
},
["Essence of Sha Spawn Effect"] = {
114275,
},
["Essence of Sha Transform"] = {
114276,
},
["So Much Fury: Fury Leviathan Dies"] = {
114277,
},
["Forma de antárbol"] = {
114282,
176295,
201171,
},
["Zumbido en los oídos"] = {
114283,
},
["Hopper Anim Replacement Set"] = {
114284,
},
["Obscenidad inmunda"] = {
114285,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["Colocar munición"] = {
114288,
},
["Mecha de explosión parpadeante"] = {
114290,
},
["Brebaje explosivo"] = {
114291,
116027,
441518,
453810,
},
["Invocar cabra de batalla"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Energía pura"] = {
114297,
},
["Tesla Arcs"] = {
114298,
114303,
114304,
},
["Forma astral"] = {
114302,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Sha Haunt Missile Impact"] = {
114306,
},
["Misil de sha"] = {
114307,
128790,
},
["Player Summon Paos"] = {
114315,
},
["Cosmetic - Heal (Kneeling)"] = {
114325,
},
["Camuflaje de espíritu"] = {
114326,
},
["Control del jade"] = {
114331,
},
["Tabla de oráculo"] = {
114332,
114348,
},
["Emperor's Omen: Reveal Panel 1"] = {
114334,
},
["Emperor's Omen: Reveal Panel 2"] = {
114335,
},
["Detect Quest Invis 5"] = {
114336,
},
["Detect Quest Invis 6"] = {
114337,
},
["¡Exterminar!"] = {
114342,
114345,
},
["Jade Mines Arrival Event: Dust Explosion Effect"] = {
114343,
},
["Jade Mines Arrival Event: Dust Explosion Trigger"] = {
114344,
},
["Monkey Idol: Explode Idol 001"] = {
114346,
},
["No me vuelvas a encoger"] = {
114347,
},
["Hopling Summoner 1"] = {
114351,
114352,
},
["Hopling Summoner 2"] = {
114353,
114354,
},
["Hopling Summoner 3"] = {
114356,
114357,
},
["Hopling Summoner 4"] = {
114358,
114359,
},
["Hopling Summoner 5"] = {
114360,
114361,
},
["So Much Fury: Pool of Anger 05"] = {
114362,
},
["Hopper Summoner (Explosive)"] = {
114363,
114364,
},
["Hoptallus Keg Scene"] = {
114366,
},
["Hoptallus Screech Sound"] = {
114367,
},
["Borracho"] = {
114370,
251260,
251712,
252300,
258256,
258871,
262613,
275612,
409892,
1216714,
1216719,
1216720,
1259494,
},
["Summon Pao 01"] = {
114375,
},
["Gushing Brew"] = {
114379,
},
["Pa Pao Transform 01"] = {
114383,
},
["Fuego nato"] = {
114384,
114447,
},
["Carbonación"] = {
114386,
115003,
116162,
116164,
116168,
116170,
},
["Summon Pao 02"] = {
114387,
},
["Summon Pao 03"] = {
114388,
},
["Sha Ping Paos"] = {
114389,
},
["Pao Kills Sha"] = {
114392,
},
["Scouting Report 02: Anduin Credit"] = {
114396,
},
["Palmatoria ígnea"] = {
114399,
},
["Vela negra"] = {
114400,
114411,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["Tentáculos del Vacío"] = {
114404,
245049,
251285,
277595,
369063,
1250691,
1269866,
1269878,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["Ácaros arácnidos"] = {
114418,
},
["Meditation Beam"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["Fumigador de malas hierbas"] = {
114427,
},
["Matahierbajos"] = {
114429,
},
["Plantar esporas"] = {
114430,
},
["Ampliando la granja"] = {
114431,
114483,
114624,
},
["Pei-Back: Cancel Spiritbound"] = {
114433,
},
["Clear Auras (Subset)"] = {
114436,
},
["Killl Credit"] = {
114437,
},
["Boss Emote - Cinematic"] = {
114438,
},
["Lanzar vela"] = {
114439,
211956,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Dinamita lanzada"] = {
114443,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["Dolor de estómago"] = {
114448,
149851,
151547,
},
["Hojas danzantes"] = {
114449,
391683,
391688,
458120,
458125,
},
["Curar dolor de estómago"] = {
114450,
},
["Cosmetic - On Fire"] = {
114452,
},
["Summon Ox Cart, Farmlands -> Temple"] = {
114453,
},
["Summon Ox, Farmlands -> Temple"] = {
114454,
},
["Tromba de filos"] = {
114456,
217221,
217222,
217226,
221866,
221867,
221876,
222543,
222596,
222600,
222604,
222605,
222615,
222670,
222686,
222688,
222690,
257870,
257871,
280293,
280295,
},
["Huellas sospechosas identificadas"] = {
114457,
},
["Burbujas gaseosas"] = {
114458,
114459,
193018,
},
["Invocar tótem de tormenta"] = {
114462,
127011,
},
["Muro de espuma"] = {
114466,
114467,
},
["Cangrejos"] = {
114471,
},
["Bastión afilado"] = {
114472,
114476,
},
["Piel como la cera"] = {
114479,
},
["Sonrisa irresistible"] = {
114480,
},
["Idle Anim Dummy"] = {
114485,
},
["Trabajando"] = {
114486,
186310,
189193,
255134,
263194,
446029,
453055,
1227346,
1278125,
1297042,
},
["Flying Kick Targeting"] = {
114495,
},
["Agarrar carro"] = {
114496,
},
["Preparación de guerra de Poblado Aleta de Nácar"] = {
114497,
},
["Bomba de tigre: ¡REBOTA!"] = {
114498,
},
["Tiger Bomb Interact Summon"] = {
114499,
},
["Weed War II: Training Complete"] = {
114503,
},
["Saltar sobre marmota"] = {
114505,
},
["Pest Problems: Summon Marmot N"] = {
114507,
},
["Pest Problems: Summon Marmot S"] = {
114508,
},
["Pest Problems: Summon Insects N"] = {
114509,
},
["Pest Problems: Summon Insects S"] = {
114510,
},
["Pest Problems: Get Sprayed"] = {
114511,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Invocar perro perdido"] = {
114514,
},
["La bendición de la arpillera"] = {
114516,
128081,
},
["Plagas problemáticas"] = {
114517,
114573,
},
["Pest Problems: Summon Marmot Close"] = {
114523,
},
["Pest Problems: Get Sprayed Visual"] = {
114525,
},
["Hammer Cosmetic"] = {
114530,
114531,
114532,
114533,
},
["Incienso de viaje"] = {
114535,
},
["Esencia de grúmel"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Burlap Trail Ambush pull"] = {
114544,
},
["Descarga de cerveza"] = {
114548,
115650,
115651,
115652,
116155,
118104,
147345,
},
["Hopper Summoner (Hammer)"] = {
114553,
114554,
},
["Invocar perro guardián"] = {
114555,
},
["Purgatorio"] = {
114556,
123982,
235308,
},
["Tormenta totémica"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["Invocar objetivo de tanque"] = {
114564,
},
["Cañón del Gran Bessa"] = {
114565,
114568,
},
["Mira de máquina de guerra"] = {
114570,
},
["Pest Problems: Training Complete"] = {
114575,
},
["Lanzar melón"] = {
114576,
114593,
294510,
},
["Invocar melón"] = {
114577,
},
["Pergamino ardiente"] = {
114580,
127401,
127403,
},
["Teleport to Scenario Start"] = {
114583,
},
["Lugar polvoriento"] = {
114584,
},
["Veneno de Yoon"] = {
114586,
},
["Cometa de Fung"] = {
114587,
},
["Usar melón"] = {
114590,
},
["Gauntlet Spell"] = {
114595,
},
["Clear Gauntlet Spell"] = {
114596,
},
["Chillido de sha"] = {
114599,
122527,
},
["Ofrenda del maestro Shang Xi"] = {
114600,
},
["Final Event Aura"] = {
114606,
},
["Cancel Final Event Aura"] = {
114607,
},
["Move to First Cairn"] = {
114609,
},
["La llama del maestro"] = {
114610,
},
["Crear la llama del maestro"] = {
114611,
},
["Incienso de jazmín"] = {
114612,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["Incienso de salviargenta"] = {
114618,
114619,
127769,
127771,
},
["Glassfin Village Training Ping"] = {
114622,
},
["Crear pago del maestro de especias Jin Jao"] = {
114623,
},
["Crear pago del comerciante Jambeezi"] = {
114625,
},
["Crear pago de la tabernera Lei Lan"] = {
114627,
},
["Crear pago de Lolo Lio"] = {
114628,
},
["Money Matters: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["Incienso de sanación"] = {
114632,
167281,
167282,
410250,
},
["Incienso enfurecedor"] = {
114633,
},
["Sha Can Awe: Summon Anduin Guardian"] = {
114640,
132342,
},
["Aura de esperanza"] = {
114644,
1289629,
},
["Mirada mortificadora"] = {
114646,
114650,
},
["Pócima del bosque"] = {
114648,
},
["Recibir pócima del bosque"] = {
114649,
},
["Ráfaga de esperanza"] = {
114651,
},
["Gallina perdida"] = {
114652,
},
["Round 'Em Up: Interaction Spell"] = {
114653,
},
["Watery Illusion Removed"] = {
114655,
},
["Fiery Illusion Removed"] = {
114656,
},
["Yak capturado"] = {
114661,
},
["Elixir de reabastecimiento de Clara"] = {
114663,
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["Entregar gallina perdida"] = {
114667,
},
["Coge al pollo"] = {
114668,
},
["Zambullir gallo amoroso"] = {
114669,
},
["Gallo amoroso"] = {
114670,
},
["Dar patada a un pollo salvaje"] = {
114671,
},
["Pollo de la pradera salvaje"] = {
114672,
},
["Salto de pollo"] = {
114673,
},
["Tótem de tormenta Pasivo"] = {
114674,
},
["Revelar marmota disfrazada"] = {
114676,
},
["Marmota disfrazada"] = {
114677,
},
["Chicken Chasing: Create Chicken"] = {
114678,
},
["Taxi Spline - Glassfin Village to Ka Pao Rise"] = {
114679,
},
["Sombra de Chorro de llamas"] = {
114688,
},
["Bomba de ácido"] = {
114697,
115110,
115455,
115457,
115458,
330496,
448675,
448678,
448679,
448722,
449839,
449848,
451994,
452027,
454000,
},
["Invocar alborotador Hojámbar"] = {
114698,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Cosmetic - Chef's Hat visual for Yaungol"] = {
114707,
},
["Percent Stat Buff"] = {
114708,
},
["Forcecast Summon Amberleaf Troublemaker"] = {
114710,
},
["Stamina Buff"] = {
114713,
},
["Pata de halcón de la llanura a la brasa"] = {
114714,
},
["Bebistrajo de manzana y bayas"] = {
114715,
},
["Beneficio de poder de ataque"] = {
114716,
},
["Beneficio de poder con hechizos"] = {
114717,
},
["Beneficio de celeridad"] = {
114719,
},
["Melee and Ranged Haste Percent"] = {
114720,
},
["Beneficio crítico"] = {
114721,
160292,
},
["Mastery Buff"] = {
114722,
},
["Vehicle: Hide Self and Passengers (Invis 1)(Broke)"] = {
114723,
},
["Spell Damage % Taken Debuff"] = {
114724,
},
["Reduce Armor 12 % Debuff"] = {
114727,
},
["Damage Taken % Debuff"] = {
114729,
},
["Reduce Damage Dealt Percent Debuff"] = {
114730,
},
["Reduce Cast Speed Percent Debuff"] = {
114732,
},
["Barril de petróleo explosivo"] = {
114737,
114890,
123767,
},
["Disable Gift Dailies"] = {
114741,
},
["Barril a la espalda"] = {
114742,
},
["Quitarle la llama al maestro"] = {
114746,
},
["Wascally Werming: Grab Root Vegetable"] = {
114747,
},
["Chi-Ji Despair Beam Effect"] = {
114748,
},
["Wascally Werming: Eat Root Vegetable"] = {
114749,
},
["Chi-Ji Despair Beams Trigger"] = {
114750,
},
["Poción de sanación maestra"] = {
114752,
},
["Aceite profanado"] = {
114761,
127562,
127563,
},
["Transmutar: corazón de río"] = {
114766,
},
["Transmutar: jade salvaje"] = {
114767,
},
["Poción de maná maestra"] = {
114775,
},
["Transmutar: ónice bermellón"] = {
114776,
},
["Transmutar: amatista imperial"] = {
114777,
},
["Transmutar: resplandor solar"] = {
114778,
},
["Poción de suerte"] = {
114779,
135855,
},
["Transmutar: acero vivo"] = {
114780,
},
["Transmutar: diamante primigenio"] = {
114781,
},
["Transmutar: barra de trillium"] = {
114783,
},
["Transmutar: rubí primordial"] = {
114784,
},
["Invocar a Borla"] = {
114788,
},
["Pájaro cantor"] = {
114789,
},
["Crybaby Tears"] = {
114791,
},
["Crybaby Hozu"] = {
114792,
},
["Pandaren Rake"] = {
114796,
},
["Poción de ácido polifórmico"] = {
114800,
124293,
124294,
124295,
124934,
},
["Patada aérea"] = {
114805,
},
["Puños llameantes"] = {
114807,
114808,
452134,
452136,
},
["Rocío de burbujas"] = {
114811,
},
["Explosión de ácido polifórmica"] = {
114821,
},
["Shen-zin Su's Turtle Head Emerged"] = {
114825,
},
["Serenata del pájaro cantor"] = {
114826,
},
["Cancelar Uniforme"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
},
["Llamada de desesperación"] = {
114849,
},
["Efecto de Llamada de desesperación"] = {
114850,
},
["Exploding Shot Ground Impact"] = {
114853,
},
["Call of Despair Target Picker [DNT]"] = {
114856,
},
["Exploding Shot Ground"] = {
114861,
},
["Poción de fuerza salvaje"] = {
114874,
},
["Barril de combustible"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["Desgarre de águila"] = {
114881,
},
["Quest Turn-In"] = {
114883,
},
["See Shen-zin Su's Turtle Head Emerged"] = {
114885,
},
["See Shen-zin Su's Turtle Head Emerge"] = {
114888,
},
["Tótem de Baluarte pétreo pasivo"] = {
114889,
},
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["Baluarte pétreo"] = {
114893,
164597,
166584,
169732,
395871,
462844,
},
["Embelesar a Daggin"] = {
114894,
},
["Launch Quest - Yakity Yak"] = {
114895,
117769,
},
["General Trigger to Shen-zin Su + Talk Anim 0"] = {
114898,
},
["End Honorable Combat"] = {
114901,
},
["Flame Thrower Cosmetic"] = {
114902,
},
["Cosmetic Flames"] = {
114904,
114905,
114910,
160132,
},
["Corriendo"] = {
114907,
432366,
},
["Velocidad del tigre"] = {
114909,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["Breakin' Stuff"] = {
114914,
},
["Tempestad abisal"] = {
114923,
114954,
114956,
},
["Serpent's Spine Post Apacolypse"] = {
114926,
},
["Purga de relámpagos"] = {
114927,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["Cerveza hinchadora"] = {
114929,
},
["Cerveza burbujeante"] = {
114931,
140393,
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Cerveza con sabor a levadura"] = {
114932,
},
["Cerveza espumosa"] = {
114933,
119418,
},
["Cerveza con burbujas"] = {
114934,
},
["La resolución de la arpillera"] = {
114935,
},
["Transición heroica"] = {
114936,
120193,
},
["Player Farm - Plot 1 Guardian Aura"] = {
114937,
},
["Player Farm - Plot 2 Guardian Aura"] = {
114938,
},
["Marea de sanación"] = {
114941,
114942,
127942,
127944,
143477,
143478,
145556,
145557,
146725,
146726,
146754,
146755,
239404,
239455,
239456,
239909,
270495,
270496,
},
["Freeze Anim (Ready 2H)"] = {
114946,
},
["Freeze Anim (Ready 2HL)"] = {
114947,
},
["Montón de cadáveres"] = {
114951,
},
["Encender incienso"] = {
114957,
1270474,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["Incienso: arpillera ardiente"] = {
114960,
114961,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["Reanimación"] = {
114969,
115310,
124338,
205650,
208870,
210130,
210141,
210158,
228104,
234199,
297850,
323753,
323892,
328977,
346631,
356722,
410266,
466806,
1257716,
1257728,
1257729,
},
["A Zandalari Troll?: Soulraiser's Channel"] = {
114970,
},
["Tiger Bomb Target Picker"] = {
114981,
},
["Vientos huracanados"] = {
114994,
123633,
124069,
171471,
171475,
171476,
200908,
266015,
268187,
268188,
378977,
378978,
400142,
417368,
},
["Invocar odio aglutinante"] = {
115002,
},
["Debuff Spam Test"] = {
115005,
},
["Ira hozen"] = {
115006,
},
["Torpedo de chi"] = {
115008,
118600,
118601,
119085,
119539,
},
["Enfocar energía"] = {
115009,
115433,
119358,
304951,
},
["Atracción de odio"] = {
115010,
},
["Recoger mochila de mochilero"] = {
115011,
},
["Packer Interact"] = {
115012,
},
["Machaque de pantano"] = {
115013,
},
["Esporas mortales"] = {
115016,
116612,
},
["Gas de pantano"] = {
115017,
116560,
135494,
135495,
135496,
},
["Toque cargado"] = {
115020,
115021,
1236132,
1236161,
1236277,
1241242,
},
["Montar sobre Raigonn"] = {
115022,
115023,
115085,
},
["Huevo de grulla prístino"] = {
115027,
},
["Llenar de petróleo"] = {
115029,
117812,
117814,
},
["Arrojar barro"] = {
115030,
},
["Forma de montura"] = {
115034,
210053,
},
["Viaje herbal de Ling-Ting"] = {
115037,
},
["Golden Verming Caught"] = {
115038,
},
["Devastación de la tierra"] = {
115039,
122142,
122143,
122144,
122145,
122146,
268078,
268079,
268216,
268218,
268219,
272758,
272759,
},
["Golpe hozen"] = {
115041,
},
["Mogujia: Area Trigger Bao Jian Talk Controller Aura"] = {
115042,
},
["Kill Credit - Pristine Crane Egg"] = {
115044,
},
["Player Farm - Tutorial Quest - Harvest"] = {
115047,
},
["Player Farm - Tutorial Quest - General Trigger to Yoon"] = {
115049,
},
["Great Wall Boss 3 Add Spawn Periodic Effect"] = {
115051,
},
["Great Wall Boss 3 Add Spawn Periodic Trigger"] = {
115052,
},
["Player Farm - Tutorial Despawn Growing Cabbages"] = {
115053,
},
["Atracón"] = {
115054,
115056,
126924,
126925,
134554,
134555,
245068,
247783,
314488,
443336,
443342,
443361,
443364,
443511,
450042,
450532,
1229474,
1262579,
1262581,
1262594,
1262595,
1262637,
1307098,
1307144,
},
["Explosivo"] = {
115055,
155612,
158371,
170518,
412651,
412652,
412653,
412662,
469987,
1239166,
1241182,
},
["Golpe de brebaje relámpago"] = {
115058,
115075,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["Cosechar repollo verde orgánico"] = {
115063,
},
["Canto de Lodomante"] = {
115065,
},
["Player Farm - Tutorial Crop Loot - Tutorial Cabbage"] = {
115067,
},
["Tripas instantáneas"] = {
115068,
},
["Aplazar"] = {
115069,
124255,
322522,
324393,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["Expulsar daño"] = {
115072,
115129,
122400,
122405,
123367,
322101,
322102,
322104,
344939,
451968,
},
["Coraje ardiente"] = {
115079,
},
["Garra feroz"] = {
115083,
},
["Mount Speed Mod: 40% Ground Speed"] = {
115084,
},
["Veneno furioso"] = {
115087,
},
["Sparkles Visual"] = {
115088,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["Arrebato de miedo"] = {
115093,
},
["Invocar manifestación del miedo"] = {
115094,
},
["Extraer agua"] = {
115097,
124667,
170840,
170849,
},
["Ola de chi"] = {
115098,
132463,
132464,
132466,
132467,
173527,
173545,
282354,
282370,
282371,
282372,
282373,
283776,
283958,
283959,
283962,
283965,
450380,
450391,
},
["Blanche's Boomer Brew Power Button"] = {
115101,
},
["Summon Shazboodle Exposition 001"] = {
115102,
},
["Summon Experienced Guide"] = {
115115,
},
["Resucitar cruzado caído"] = {
115139,
115140,
},
["Creature Spawner - Flying Mantids"] = {
115141,
115142,
},
["Panda Archer Instakill Flying Mantid"] = {
115146,
128514,
},
["Invocar espíritus potenciadores"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["Summon Spirits Effect"] = {
115150,
154272,
},
["Niebla renovadora"] = {
115151,
119607,
119611,
126608,
127735,
144080,
147769,
347561,
387999,
448430,
1238851,
1242480,
},
["Baile del agua"] = {
115152,
115153,
},
["Pausar daño"] = {
115155,
},
["Espíritu potenciador"] = {
115157,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["Aguas corruptas"] = {
115165,
115167,
117217,
117227,
239503,
},
["See Momo at Serpent's Spine"] = {
115171,
},
["Niebla reconfortante"] = {
115175,
117899,
125759,
129952,
131121,
131572,
132218,
165129,
165510,
172826,
193778,
198533,
209195,
209525,
248887,
260170,
328283,
344239,
1260617,
1268958,
},
["Meditación zen"] = {
115176,
209153,
328682,
},
["Taxi Spline - Serpent's Spine to VotFW"] = {
115177,
},
["Momo aparece"] = {
115179,
},
["Estupor mareante"] = {
115180,
116330,
118022,
},
["Tromba de zarpas"] = {
115183,
},
["Esfera aterrorizadora Pasivo"] = {
115187,
},
["Esfera aterrorizadora"] = {
115188,
},
["Choque tóxico"] = {
115195,
},
["Force Cast See Momo"] = {
115200,
},
["Monkey Idol Ritual Beam"] = {
115201,
115572,
115699,
},
["Brebaje reconstituyente"] = {
115203,
120954,
122498,
201318,
243435,
292300,
325208,
388917,
458604,
},
["Sacrificar a chamán hozen"] = {
115206,
115256,
115257,
},
["Force Cast See Jade Serpent Ride"] = {
115207,
},
["Monkey Idol: Summon Hozen 001"] = {
115208,
},
["Esferas aterrorizadoras"] = {
115211,
},
["Tajo de tendón"] = {
115217,
},
["Hydrolance Precast"] = {
115220,
},
["Invocar refugiado"] = {
115221,
115223,
115230,
115267,
115285,
},
["Desorientado"] = {
115226,
167831,
207342,
229600,
242085,
256050,
261435,
339683,
354330,
382025,
385185,
1243388,
1243389,
1314781,
},
["Hydrolance Precast Top"] = {
115227,
},
["Sha Trash Visual"] = {
115228,
},
["Hydrolance Precast Bottom"] = {
115229,
},
["Monkey Idol Impact"] = {
115235,
},
["Potenciar zombi"] = {
115239,
115249,
115250,
},
["Void Shield Charge 1"] = {
115241,
},
["Void Shield Charge 2"] = {
115242,
},
["Void Shield Charge 3"] = {
115243,
},
["Player Farm - Despawn Crop"] = {
115244,
},
["Shadow Shield Charge 1"] = {
115245,
},
["Shadow Shield Charge 2"] = {
115246,
},
["Shadow Shield Charge 3"] = {
115247,
},
["Corromper kunchong"] = {
115248,
},
["Monkey Idol: Explode Idol 002"] = {
115251,
},
["Monkey Idol: Explode Idol 003"] = {
115252,
},
["Spawn Visual"] = {
115253,
180976,
388314,
},
["Poner huevo"] = {
115254,
115259,
134367,
255505,
255516,
340188,
},
["Empower Zombie Transform"] = {
115258,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["Consumir cría"] = {
115263,
115280,
},
["Spear Fish - Miss"] = {
115264,
},
["Caravan Cart Start Trigger"] = {
115265,
},
["Coffer of Forgotten Souls"] = {
115272,
},
["Abrasar magia"] = {
115276,
173512,
},
["Barriles de carro de buey"] = {
115283,
},
["Elixir tonificante"] = {
115288,
},
["Vendaval espiritual"] = {
115289,
115290,
115291,
},
["Remolinos"] = {
115292,
},
["Emerge From Snow - Kun Lai"] = {
115293,
},
["Té de maná"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["En guardia"] = {
115295,
126741,
395111,
1238644,
1238656,
1253255,
1324281,
},
["Expulsar alma"] = {
115297,
115299,
115304,
115305,
115548,
},
["Creature - Fire Lotus Incense"] = {
115300,
},
["The Show Must Go On!: Surge Visual"] = {
115301,
},
["Quilen Freeze Standing Anim Kit"] = {
115302,
116412,
118468,
},
["Challenge Accepted: See Invis 15 Aura"] = {
115303,
},
["Brebaje piel de hierro"] = {
115308,
322119,
},
["Alma expulsada"] = {
115309,
1225199,
1242304,
},
["Invocar estatua del Dragón de Jade"] = {
115313,
395487,
},
["Invocar estatua del Buey Negro"] = {
115315,
163178,
},
["Despawn All Passengers"] = {
115318,
},
["Estrella arrojadiza"] = {
115319,
},
["Estrellas arrojadizas"] = {
115320,
125512,
},
["Player Farm - Tutorial Area Aura"] = {
115322,
},
["Bofetada de cola"] = {
115326,
131626,
},
["Player Farm - Tutorial Summon Untilled Soil"] = {
115327,
},
["Player Farm - Tutorial Summon Parched Cabbage"] = {
115329,
},
["Player Farm - Tutorial Summon Tilled Soil"] = {
115331,
},
["Player Farm - Tutorial Summon Growing Cabbage"] = {
115333,
},
["Invocar a Ji"] = {
115335,
115336,
115494,
117597,
118500,
120749,
},
["Invocar a Jojo"] = {
115337,
115338,
115495,
120345,
},
["Ping Jaluu"] = {
115342,
},
["Summon Mandori Gate NPCs"] = {
115343,
},
["Trigger Mandori Gate NPCs"] = {
115345,
},
["Trigger Pei-Wu Gate NPCs"] = {
115346,
},
["Plantar repollo verde orgánico"] = {
115347,
},
["Move Speed Decrease"] = {
115348,
115349,
},
["Fijar ira"] = {
115350,
},
["Summon Pei-Wu Gate NPCs"] = {
115351,
},
["Aysa Guardian Aura"] = {
115352,
},
["Ji Guardian Aura"] = {
115353,
},
["Jojo Guardian Aura"] = {
115354,
},
["Garra feral"] = {
115355,
385824,
},
["Golpe de viento"] = {
115356,
115357,
145375,
262117,
1223950,
},
["Travesuras"] = {
115358,
225761,
1304551,
1304552,
1304553,
1304554,
1304830,
},
["Invocar asesino mogu"] = {
115359,
115384,
},
["Golpe de viento de mano izquierda"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["Pescar con lanza"] = {
115369,
},
["Suicidio silencioso"] = {
115372,
149421,
163832,
167319,
173279,
177623,
186875,
204576,
241441,
241442,
245885,
257510,
257511,
257520,
257521,
257523,
257524,
258045,
258046,
265245,
265246,
283087,
283089,
290407,
291103,
291104,
291259,
291260,
298149,
325159,
328036,
328041,
331371,
339099,
344817,
346363,
349877,
349878,
349897,
352307,
352313,
352314,
361529,
361530,
361637,
362335,
362340,
362923,
363745,
363747,
366579,
373122,
373125,
456524,
1245160,
1245162,
1249819,
1250955,
1256755,
1256758,
1289091,
},
["Player Farm - Criteria Debug - All Tutorial Untilled"] = {
115383,
},
["Tutorial atendido"] = {
115387,
},
["Picotear"] = {
115388,
119594,
121908,
134537,
162921,
171186,
222179,
229126,
255975,
256498,
258823,
265347,
316974,
331044,
331046,
340798,
355664,
377344,
392322,
394628,
429803,
1243939,
1244958,
1250996,
1264402,
},
["Darting Carp Death"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Bengala de maná"] = {
115394,
218449,
},
["Invocar maleante mogu"] = {
115395,
},
["Brebaje del Buey Negro"] = {
115399,
},
["Invocar clamamuerte mogu"] = {
115400,
},
["Suministros del carro de Ji-Lu"] = {
115402,
},
["Golpe de espíritu de jade"] = {
115405,
},
["Cancelar Pacto necrótico"] = {
115406,
},
["Cortina de las Sombras"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["Maldición de Shan'ze"] = {
115417,
},
["Fuerza de vendaval"] = {
115419,
115421,
128137,
261825,
263776,
263777,
263778,
263779,
274822,
274829,
376467,
376475,
376755,
376760,
376767,
404461,
404465,
451580,
451582,
451585,
1251369,
1276798,
1289059,
1289062,
1289065,
1289086,
1289090,
1292460,
1310712,
1310713,
1310714,
1310715,
1310716,
1310717,
1311803,
1315239,
1327777,
},
["Trigger Hermit Hut NPCs"] = {
115420,
},
["Aparición del espíritu de Shan'ze"] = {
115423,
115432,
115434,
115439,
},
["Invocar a Zheng Paso Cauto"] = {
115424,
126846,
127673,
},
["Invocar puerta Mandori"] = {
115426,
},
["Krastinovian Achievement Spell"] = {
115427,
},
["Focus Energy Aura Canceller"] = {
115429,
},
["Cosmetic - Red Arrow"] = {
115431,
},
["Invocar puerta Pei-Wu"] = {
115435,
},
["Rajar salvaje"] = {
115436,
265019,
},
["Colocar explosivos"] = {
115437,
},
["Mandori Gate Entrance Credit"] = {
115442,
},
["Pei-Wu Gate Entrance Credit"] = {
115443,
},
["Lilian Voss Achievement Spell"] = {
115444,
},
["Carro de Ji-Lu"] = {
115445,
},
["Depuración"] = {
115450,
173335,
209192,
218164,
},
["Liberar al viejo Mu Mu"] = {
115452,
116424,
},
["It Does You No Good In The Keg: Holding 8 Kegs"] = {
115454,
},
["It Does You No Good In The Keg: Holding 6 Kegs"] = {
115461,
},
["It Does You No Good In The Keg: Holding 4 Kegs"] = {
115462,
},
["It Does You No Good In The Keg: Holding 2 Kegs"] = {
115463,
},
["Esfera de sanación"] = {
115464,
123033,
123055,
125355,
128641,
128643,
128824,
163212,
202531,
205234,
224863,
386049,
386057,
},
["Invocar carro de Ji-Lu"] = {
115468,
},
["Caravana de carro del Monte Nieverest"] = {
115475,
},
["Adelante"] = {
115479,
123733,
154955,
334368,
334374,
},
["Pulverizador de insectos añoso"] = {
115481,
},
["Malicia"] = {
115482,
147209,
147229,
1290779,
1290991,
1309774,
},
["¡Infestado!"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["Player Farm - Summon Wiggling Green Cabbage"] = {
115490,
},
["Summon Hermit Hut NPCs"] = {
115491,
},
["In Tents Channeling: Jilvici Fire Beam"] = {
115499,
},
["Agarrar cultivo atrayente"] = {
115503,
},
["Iniciar misión"] = {
115508,
336364,
345901,
},
["Puño atronador"] = {
115509,
455250,
},
["Trampa para el espíritu de Shan'ze"] = {
115510,
117741,
117743,
},
["Liberar sherpen"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["Summon Ji-Lu's Yaks"] = {
115514,
},
["Muerte de pez globo espinoso"] = {
115516,
},
["Salto incapacitador"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["Wiggling Effect"] = {
115520,
},
["Espíritu demenciado"] = {
115523,
115524,
115542,
115570,
},
["Wiggling Trigger Aura"] = {
115525,
},
["Summon Ji-Lu's Yak 2"] = {
115526,
},
["Huida de pez globo espinoso"] = {
115527,
},
["Mella espiritual"] = {
115530,
},
["Cadena de pinchos"] = {
115531,
115534,
138142,
182529,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["Invocar emboscador mogu"] = {
115538,
},
["Pandaren Prisoners: Interaction Spell"] = {
115540,
},
["Yaks Get Moving"] = {
115541,
},
["Golpes desequilibrantes"] = {
115545,
},
["Burla"] = {
115546,
116189,
118635,
173338,
196727,
202517,
204181,
209892,
290797,
1304558,
},
["Barril de explosivos"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Ira de quilen"] = {
115561,
},
["Dar patada al mono"] = {
115562,
},
["Player Farm - Wiggling Crop Complete Script Cast"] = {
115563,
},
["Despawn Visual"] = {
115564,
187968,
201956,
},
["Player Farm - Wiggling Crop Complete"] = {
115566,
},
["Monkey Idol: Explode Idol 004"] = {
115567,
},
["Explode Statue Demon Creator Forcecast"] = {
115568,
},
["Player Farm - Crop Appears Poof"] = {
115571,
},
["Invocar explorador del Shadopan"] = {
115577,
},
["Destello de acero"] = {
115579,
115581,
115582,
115614,
115615,
115616,
115617,
115627,
115629,
268352,
268355,
268356,
268357,
268359,
268373,
268408,
},
["Creature - Snow Visual on Cart"] = {
115584,
},
["Trigger Snow Visual"] = {
115585,
},
["Lanzar amigo"] = {
115587,
},
["Atrayente"] = {
115588,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Invocar coloso mántide"] = {
115590,
},
["Proteger cultivo atrayente"] = {
115591,
},
["Dentro del bicho"] = {
115592,
},
["Player Farm - Summon Swooping Plainshawk"] = {
115594,
},
["Player Farm - Alluring Demon Ping"] = {
115595,
},
["Player Farm - Alluring Crop Complete Script Cast"] = {
115596,
},
["Player Farm - Alluring Crop Complete"] = {
115597,
},
["Golpear a mogu en la cara"] = {
115600,
},
["Invocar luchador hozen"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["Señorita Fanny"] = {
115605,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Summon the Other Shazboodle"] = {
115609,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Abalanzamiento Niebla Eterna"] = {
115619,
115620,
},
["Recuperar agua"] = {
115622,
},
["Esguince"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["Defensas debilitadas"] = {
115630,
418755,
},
["Maestría: Golpes de combo"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["Salivar"] = {
115639,
441517,
441519,
441529,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["CSA Area Trigger Dummy Timer Aura, Self"] = {
115644,
118501,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Dientes afilados"] = {
115656,
115657,
126922,
170373,
175372,
214675,
214676,
258798,
},
["Saludando"] = {
115658,
213360,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["Puñetazo especiado"] = {
115660,
},
["Esquirlas Verdemar"] = {
115661,
115662,
115663,
117761,
117762,
},
["Barrels of Fun: Eastern Oil Rig Kill Credit"] = {
115669,
},
["Monkey Idol: Abandon"] = {
115671,
},
["Arma de pilar de animal"] = {
115672,
},
["Mosh Pit"] = {
115674,
},
["Convicción infinita"] = {
115675,
},
["Golpe arrasador"] = {
115676,
115704,
115735,
115736,
115739,
115769,
120789,
120794,
120800,
120807,
120813,
122329,
122519,
122520,
148805,
220470,
220471,
261528,
261529,
351567,
433821,
1251830,
1251893,
1251950,
},
["Puñetazo de dragón"] = {
115680,
},
["Barrels of Fun: Oil Gusher"] = {
115683,
},
["Barrels of Fun: Eastern Oil Rig Cosmetic Aura"] = {
115684,
},
["Barrels of Fun: Cosmetic Phasing Area Check"] = {
115685,
},
["Monkey Idol: Abandon 2"] = {
115686,
},
["Barrels of Fun: Southern Oil Rig Cosmetic Aura"] = {
115688,
},
["Barrels of Fun: Western Oil Rig Cosmetic Aura"] = {
115690,
},
["Packing a Packer Pack"] = {
115711,
},
["Rafting"] = {
115716,
115841,
116032,
},
["Rafting Visual, Basic"] = {
115720,
},
["Lágrimas de mogu"] = {
115724,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["Inversión: Puños de relámpagos"] = {
115730,
118302,
},
["Abrir grifo de cerveza"] = {
115732,
},
["Puño aturdidor"] = {
115734,
},
["Invocar mochilero sin mochila"] = {
115737,
},
["Espíritu de la lanza"] = {
115740,
},
["Espíritu del escudo"] = {
115741,
},
["Espíritu del bastón"] = {
115742,
},
["Espíritu del puño"] = {
115743,
},
["Camorra ebria"] = {
115744,
},
["Piedra sólida"] = {
115745,
416233,
},
["Descarga vil"] = {
115746,
131390,
173506,
199100,
211769,
217439,
224082,
229912,
234628,
234629,
234630,
234634,
234635,
234636,
234655,
235950,
441612,
450394,
450395,
450522,
465175,
1242355,
},
["Tambaleo"] = {
115747,
215655,
1249735,
},
["Danza de las espadas"] = {
115748,
},
["Packless Packer Check"] = {
115749,
},
["Patada de huracán"] = {
115753,
115754,
},
["Tromba de suministros"] = {
115759,
115805,
115806,
116066,
},
["Explosión de chi"] = {
115761,
126644,
},
["Sombrero de pirata hozen"] = {
115762,
},
["Emboscada de las Sombras"] = {
115763,
115765,
},
["Latigazo vil"] = {
115770,
119913,
153234,
174872,
177120,
177121,
240914,
247604,
},
["Forma verdadera"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["Hojas dentadas"] = {
115773,
166594,
},
["Grúmel sin mochila"] = {
115777,
},
["Rafting Visual, Raccoon"] = {
115779,
},
["Explosión óptica"] = {
115781,
119911,
133195,
133198,
133199,
169903,
170918,
173947,
173949,
173954,
174492,
174493,
174494,
174496,
174497,
174498,
211776,
211777,
211778,
219426,
253634,
253640,
253644,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["Crear regadera oxidada"] = {
115785,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["Artimaña"] = {
115788,
115809,
115812,
115813,
115814,
115816,
115825,
115826,
126750,
126751,
126752,
},
["Escudo impenetrable de Ordo"] = {
115789,
},
["Crear pulverizador de insectos añoso"] = {
115794,
},
["Barrels of Fun: Southern Oil Rig Kill Credit"] = {
115795,
},
["Barrels of Fun: Western Oil Rig Kill Credit"] = {
115796,
},
["Heridas letales"] = {
115804,
201075,
201091,
213667,
246249,
378782,
410497,
1261062,
},
["Impacto de Tromba de suministros"] = {
115807,
115880,
115883,
},
["Sherpen Packages Ping"] = {
115810,
},
["Barrera anuladora"] = {
115811,
115817,
115856,
120472,
156803,
163134,
163612,
183126,
183131,
264422,
462846,
462847,
462856,
},
["Control de vagoneta"] = {
115815,
115900,
},
["Invocar verdugo mogu"] = {
115818,
115819,
115820,
115822,
},
["Mustio"] = {
115824,
},
["Rescatando a Yombo"] = {
115835,
},
["Destreza de la matriarca"] = {
115838,
},
["Invocar compañero yombo"] = {
115839,
},
["Sobrecarga de cobalto"] = {
115840,
},
["Sobrecarga de jade"] = {
115842,
},
["Sobrecarga de jaspe"] = {
115843,
},
["Sobrecarga de amatista"] = {
115844,
},
["Yombo Rescue Credit"] = {
115845,
},
["Easterly Rest: Area Trigger Shademaster Kiryn Talk Controller Aura"] = {
115847,
},
["Forcecast Yombo Rescue Credit"] = {
115849,
},
["Presteza Cuernoplata"] = {
115850,
},
["Petrificación de cobalto"] = {
115852,
115861,
115864,
131268,
},
["Ira de búho"] = {
115853,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["¡Tira!"] = {
115857,
389067,
},
["Player Farm - Summon Stubborn Weed"] = {
115858,
},
["Stubborn Periodic Trigger"] = {
115863,
},
["Cosmetic - Sit Chair High (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
115865,
},
["Reanimar"] = {
115870,
155213,
259531,
319149,
386076,
},
["Invocar a Kamu"] = {
115872,
},
["Resolución furiosa"] = {
115876,
},
["Totalmente petrificado"] = {
115877,
125091,
210138,
},
["Arañitas voraces"] = {
115878,
115881,
115884,
},
["Obcecado"] = {
115894,
282831,
},
["Matado con fuego"] = {
115895,
},
["Mátalo con fuego"] = {
115896,
},
["Yak Herd Quest Credit"] = {
115897,
},
["Forcecast Yak Herder Credit"] = {
115898,
},
["Invocar al Tigre blanco"] = {
115901,
},
["Furia del Tigre Blanco"] = {
115903,
115960,
},
["Tapa de vagoneta"] = {
115904,
116488,
116490,
116491,
116492,
430207,
},
["Despawn Area Triggers"] = {
115905,
124044,
138175,
144200,
165609,
170844,
171034,
172595,
276861,
},
["Tierra despejada"] = {
115906,
},
["Protección del santuario"] = {
115908,
117750,
117751,
},
["Embozo de inversión"] = {
115911,
115958,
115972,
},
["Sabiduría de los cuatro vientos"] = {
115913,
115916,
},
["Travel Incense: Summon Incense"] = {
115919,
},
["Sha-Infested Yaungol: Sha-Infested"] = {
115920,
},
["Snatch Master's Flame Say Trigger"] = {
115930,
},
["Chomp Chomp Chain"] = {
115938,
},
["Tajo de la bestia"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["Gruñido sañoso"] = {
115949,
},
["Depredar"] = {
115957,
144285,
144286,
178503,
},
["Pisotear tierra ocupada"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["Mighty Mojo"] = {
115964,
},
["Proteger a los jóvenes"] = {
115965,
115968,
240369,
240370,
},
["Player Farm - Occupied Demon Ping"] = {
115966,
},
["Player Farm - Occupied Soil Complete Script Cast"] = {
115967,
},
["Player Farm - Summon Occupied Soil"] = {
115969,
},
["Player Farm - Occupied Soil Complete"] = {
115970,
},
["Protegido"] = {
115971,
221484,
229584,
262305,
280072,
363582,
462132,
1233904,
1250023,
},
["Garras de gatito"] = {
115973,
},
["Player Farm - Summon Smothered Cabbage"] = {
115975,
},
["Cólera del Dragón de Jade"] = {
115976,
115988,
},
["Crecimiento excesivo"] = {
115977,
},
["Trabazón espiritual"] = {
115982,
116158,
118421,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["Relámpago de jade"] = {
115986,
116017,
117406,
120869,
125626,
126612,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["Rugido devastador"] = {
115990,
146897,
147204,
155529,
158866,
175209,
176604,
211786,
211787,
211788,
211792,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["Hierbajo invasor arrancado"] = {
115992,
},
["Muñecos de vudú"] = {
115999,
116000,
},
["Carrot Door"] = {
116005,
},
["Petrificación de jade"] = {
116006,
116008,
116009,
131269,
},
["Puñotrueno"] = {
116007,
238131,
242387,
242390,
392985,
393565,
393566,
},
["Veneno Lustrejade"] = {
116010,
},
["Ira de Puñotrueno"] = {
116013,
},
["Epicentro"] = {
116018,
116040,
116937,
142551,
142552,
159043,
159044,
159045,
162277,
374819,
},
["Damage Self 30k"] = {
116020,
},
["Damage Self 100k"] = {
116021,
},
["Damage Self 10k"] = {
116022,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Fiebre del pantano"] = {
116026,
183695,
256034,
},
["Grummle Threat Nuke"] = {
116028,
},
["Grummle Threat Nuke Aura"] = {
116029,
},
["Grummle Ambusher Threat Nuke"] = {
116030,
},
["Grummle Ambusher Threat Nuke Aura"] = {
116031,
},
["Arrullo"] = {
116034,
300419,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["Petrificación de jaspe"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["Petrificación de amatista"] = {
116057,
116060,
116063,
131255,
},
["Llamas Gormali"] = {
116070,
116071,
},
["Big Monkey Idol Impact"] = {
116072,
},
["Sacar músculo"] = {
116073,
306638,
306668,
463533,
466525,
},
["Gritar"] = {
116075,
148978,
159124,
167814,
167823,
167824,
167826,
167827,
245150,
264034,
264035,
265544,
269557,
388633,
388997,
427586,
427587,
427599,
454697,
454698,
454701,
466521,
},
["¡Mirada ardiente del mono enfadado!"] = {
116076,
},
["Invocar a Rokko"] = {
116083,
},
["Embate de parra"] = {
116084,
},
["Control Visual (Horde)"] = {
116085,
430220,
},
["Control Visual (Alliance)"] = {
116086,
430221,
},
["Incienso de yak"] = {
116088,
116093,
},
["Invocar Buey Negro"] = {
116090,
142712,
},
["Fuerza del Buey Negro"] = {
116091,
116096,
443110,
443112,
443113,
443127,
},
["Sublimación"] = {
116092,
117032,
196707,
322719,
448119,
},
["Incapacitar"] = {
116095,
116706,
203543,
329310,
343731,
1254937,
1254938,
},
["Carga de buey"] = {
116098,
116099,
117868,
117869,
147385,
147386,
196728,
},
["Dominancia"] = {
116100,
145620,
145632,
328865,
},
["The Hozen King: Summon Tassle"] = {
116101,
},
["The Hozen King: Summon Yakshoe 02"] = {
116102,
},
["The Hozen King: Summon Rabbitsfoot 01"] = {
116103,
},
["The Hozen King: Summon Exposition Controller"] = {
116104,
},
["The Hozen King: Summon Actors"] = {
116106,
},
["Player Farm - Wild Crop Dominated"] = {
116109,
},
["Player Farm - Wild Crop Complete"] = {
116110,
},
["Bomba de pesca goblin"] = {
116111,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["Impacto de bomba de pesca goblin"] = {
116113,
},
["Ocupado"] = {
116114,
263998,
273302,
276034,
286945,
286975,
309515,
1282608,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["Enano"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["Agarrar cultivo enano"] = {
116119,
},
["Runty Crop Complete"] = {
116120,
},
["Runty Crop Cleanup Aura"] = {
116137,
},
["Holed Up: Cosmetic Phasing Area Check"] = {
116138,
},
["Rabia sangrienta"] = {
116140,
127953,
127955,
127956,
148295,
242952,
242953,
251937,
263187,
385827,
},
["Runty Crop Complete Script Cast"] = {
116141,
},
["Holed Up: Summon Jin Warmkeg"] = {
116145,
},
["Holed Up: Jin Warmkeg Aura"] = {
116146,
},
["Holed Up: Summon Mayor Firebough"] = {
116147,
},
["Holed Up: Summon Old Lady Fung"] = {
116149,
},
["Refugiados: invocar a Sya Zhong"] = {
116151,
},
["Houndmaster Base Vehicle Record"] = {
116152,
},
["Poder celestial"] = {
116153,
},
["Puños de relámpagos"] = {
116157,
116200,
116225,
116282,
116283,
116291,
116292,
116295,
118533,
118570,
124643,
},
["Runty Crop Boss Whisper"] = {
116159,
},
["Veneno relumbrante"] = {
116160,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Cruzar"] = {
116166,
116195,
117730,
216094,
216108,
242866,
245249,
253032,
255441,
255442,
373025,
373026,
373033,
413771,
413772,
},
["Soplo de polvo pequeño"] = {
116169,
},
["Dog Reposition 1"] = {
116171,
},
["Invocar tótem de espíritu"] = {
116173,
116174,
116964,
},
["Espuma"] = {
116178,
116179,
116182,
},
["Summon Child 1"] = {
116190,
116196,
163602,
},
["Summon Child 2"] = {
116191,
116197,
163603,
},
["Niebla tóxica"] = {
116192,
116193,
116194,
117777,
117778,
144089,
300665,
300670,
300675,
},
["Cobalto viviente"] = {
116199,
},
["Summon Child 3"] = {
116201,
163604,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["Niebla asfixiante"] = {
116217,
206702,
272004,
272005,
272006,
278823,
412331,
},
["CSA Area Trigger Dummy Timer Aura A"] = {
116219,
127973,
131599,
131654,
137519,
194571,
},
["CSA Area Trigger Dummy Timer Aura B"] = {
116220,
127974,
131600,
138041,
},
["CSA Area Trigger Dummy Timer Aura C"] = {
116221,
127975,
138053,
},
["Mella de perro"] = {
116222,
},
["Fragmentos de jade"] = {
116223,
},
["Dientes rechinantes"] = {
116224,
357938,
},
["Lanzamiento de botín"] = {
116226,
},
["Frágil hilo de la vida"] = {
116227,
121475,
},
["Dog Reposition 2"] = {
116229,
},
["Enredado"] = {
116233,
203321,
263196,
397022,
440179,
1237380,
1247202,
1252101,
1259356,
1303827,
},
["Charco de amatista"] = {
116235,
130774,
132301,
},
["Tanglevine Beam"] = {
116236,
},
["Desaparición de invocaciones"] = {
116237,
118263,
207301,
208217,
230899,
230978,
239634,
256020,
259334,
267582,
304458,
305417,
321961,
328555,
1282646,
1288456,
},
["Arrancando enredaderas"] = {
116242,
203318,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Tangled Crop Complete"] = {
116248,
},
["Alas de esperanza"] = {
116252,
116253,
116254,
},
["Púa de odio"] = {
116255,
116256,
},
["Veneno esmeralda"] = {
116258,
},
["Yeast Spawn Cosmetic"] = {
116259,
},
["BLACKSMITHING TEMPLATE"] = {
116266,
},
["Golden Verming Achievement Spell"] = {
116270,
},
["Clinger Achievement Spell"] = {
116271,
},
["Segar alma"] = {
116274,
116275,
116276,
131673,
131675,
131677,
160674,
189533,
239810,
256542,
258399,
287848,
288011,
288012,
288311,
288388,
303909,
337667,
337668,
337670,
337671,
337672,
337673,
337674,
337675,
337676,
},
["Explosión de mina de cobalto"] = {
116281,
},
["Smash! Achievement Spell"] = {
116286,
},
["Finale Completion Phase"] = {
116289,
116290,
135646,
135820,
},
["Angustia"] = {
116293,
170176,
202443,
202446,
239741,
239745,
239750,
305792,
305794,
306455,
309991,
317331,
326891,
356382,
356383,
357230,
357231,
1265650,
},
["Flag Control Visual"] = {
116296,
},
["Hopling Despawner"] = {
116299,
},
["Jade viviente"] = {
116301,
},
["Jaspe viviente"] = {
116304,
},
["Invocar a Leven Hoja Clara"] = {
116306,
},
["Player Farm - Plots 5-8"] = {
116309,
},
["Player Farm - Summon Plot 3"] = {
116310,
},
["Player Farm - Summon Plot 4"] = {
116311,
},
["Player Farm - Summon Plot 5"] = {
116314,
},
["Player Farm - Summon Plot 6"] = {
116315,
},
["Player Farm - Summon Plot 7"] = {
116316,
},
["Horde Hub Swap Scene"] = {
116317,
},
["Golden Verming Cosmetic"] = {
116320,
},
["Amatista viviente"] = {
116322,
},
["Monkey Idol: Statue 1 Destroyed"] = {
116326,
},
["Monkey Idol: Idol Status Check"] = {
116327,
},
["Player Farm - Plot 3 Guardian Aura"] = {
116331,
},
["Player Farm - Plot 4 Guardian Aura"] = {
116332,
},
["Player Farm - Plot 5 Guardian Aura"] = {
116333,
},
["Player Farm - Plot 6 Guardian Aura"] = {
116334,
},
["Player Farm - Plot 7 Guardian Aura"] = {
116336,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Nahassa Injured Anim"] = {
116342,
},
["Mordisco letal febril"] = {
116343,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["Muriendo"] = {
116348,
208394,
208396,
436197,
436198,
},
["Recoger lanza"] = {
116350,
116353,
330307,
1291452,
},
["Lanzar semillas de repollo verde"] = {
116356,
},
["Arado maestro"] = {
116357,
},
["Master Plow Effect - Untilled Soil"] = {
116358,
},
["Plow Charge Trigger"] = {
116359,
},
["Monkey Idol: Statue 2 Destroyed"] = {
116360,
},
["Monkey Idol: Statue 3 Destroyed"] = {
116361,
},
["Fuerza de espíritu"] = {
116363,
274762,
274771,
274774,
387276,
},
["Velocidad Arcana"] = {
116364,
116365,
116939,
},
["Boss Emote - PH"] = {
116368,
},
["Invocar carpa escuálida"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["Pesca hozen"] = {
116371,
119734,
},
["Llevando un pez"] = {
116375,
129722,
184091,
},
["USE ME"] = {
116391,
116395,
},
["Packless Packer Cleanup"] = {
116400,
},
["Trigger Snow Visual (Off)"] = {
116402,
},
["The Show Must Go On!: Fire Rockets"] = {
116407,
},
["Tirar pez"] = {
116408,
},
["Forcecast Attack Me"] = {
116419,
},
["Physical Proc Trinket"] = {
116420,
},
["Meditation Timer Bar"] = {
116421,
},
["Trinket Buff 1"] = {
116422,
},
["Hozen Scavenging Idle"] = {
116425,
},
["All Caster Proc Trinket"] = {
116426,
},
["Healer Proc Trinket"] = {
116427,
},
["Spell DPS Proc Trinket"] = {
116428,
},
["Medallón del grillo cantarín"] = {
116431,
116432,
117642,
117652,
},
["Medallón de víbora de la arboleda"] = {
116435,
116436,
117643,
117653,
},
["Medallón de víboris de coral"] = {
116437,
116438,
117644,
117654,
},
["The Show Must Go On!: Cannon A Aura"] = {
116440,
},
["The Show Must Go On!: Cannon A Kill Credit"] = {
116442,
},
["The Show Must Go On!: Reset Cannon Animation"] = {
116443,
},
["The Show Must Go On!: Cannon B Aura"] = {
116444,
},
["The Show Must Go On!: Cannon B Kill Credit"] = {
116445,
},
["The Show Must Go On!: Cannon C Aura"] = {
116446,
},
["The Show Must Go On!: Cannon C Kill Credit"] = {
116447,
},
["Medallón de Aguardiente"] = {
116448,
116449,
117645,
117655,
},
["Ídolo Brasacielo"] = {
116450,
116451,
117646,
117656,
},
["Emblema Rastroseda"] = {
116452,
116453,
117647,
117657,
},
["Emblema de zapatero diáfano"] = {
116454,
116455,
117648,
117658,
},
["Emblema Zarpaverde"] = {
116456,
116457,
},
["Brotes de vida"] = {
116460,
116461,
117650,
117660,
},
["Ídolo de jade brumoso"] = {
116462,
116463,
117651,
117661,
},
["Huck Fish Visual"] = {
116465,
129726,
},
["Holed Up: Goo Flow State Wheat Beer"] = {
116466,
},
["Shado-Pan Retreat: Area Trigger Master Chong Talk Controller Aura"] = {
116469,
},
["Tótem de mono enfadado"] = {
116470,
},
["Ojos del ídolo"] = {
116472,
121892,
122390,
},
["Summon Grummle Yak Herd"] = {
116473,
},
["Trampa de púas Hojarrío"] = {
116474,
},
["Prueba completada"] = {
116477,
},
["Invocar vagonetas"] = {
116478,
116479,
},
["Make Vehicle"] = {
116480,
160363,
},
["Explosión de cesta"] = {
116482,
},
["Golden Banana FX"] = {
116483,
},
["El plátano de oro"] = {
116484,
116485,
},
["Montar sobre jugador"] = {
116489,
},
["Esencia misteriosa"] = {
116497,
},
["Fragmento etéreo"] = {
116498,
},
["Cristal de sha"] = {
116499,
},
["Activar trampa Hojarrío"] = {
116500,
},
["Abandonar prueba"] = {
116502,
},
["Soltando bombas"] = {
116503,
},
["Lucha por tu vida"] = {
116504,
116506,
},
["Baldosas energizadas"] = {
116505,
116507,
116509,
116541,
116542,
116561,
116579,
},
["Soltar grúmel"] = {
116511,
},
["Invocar a Zhi"] = {
116517,
},
["Zhi the Harmonious Aura"] = {
116519,
},
["Invocar guerrero del Loto Dorado"] = {
116520,
116521,
},
["Tirar balsa"] = {
116528,
},
["Kobeyak Brew"] = {
116532,
},
["Golpe en las agallas"] = {
116533,
},
["Media placa"] = {
116537,
},
["Placa total"] = {
116540,
},
["Visual: Punch Shark"] = {
116544,
},
["Explosivos trol"] = {
116545,
},
["Conducto de energía"] = {
116546,
116598,
116604,
116661,
116663,
132265,
154294,
154315,
166168,
177587,
337724,
},
["Clear the Battlements: Spearthrower Spear Cosmetic"] = {
116547,
},
["Muro de falange"] = {
116549,
135339,
},
["Machaque energizador"] = {
116550,
116556,
},
["Disparar cañón antiaéreo"] = {
116554,
116555,
},
["Deshabilitar conducto de energía"] = {
116558,
},
["Invocar bomba trol"] = {
116564,
},
["Lanza de relámpagos"] = {
116570,
116614,
116625,
},
["Bendición del zancudo acuático"] = {
116571,
},
["Armas de relámpagos"] = {
116580,
},
["Chispa de fuego salvaje"] = {
116583,
116586,
116587,
116717,
116784,
116924,
116925,
},
["Old Poot Poot Aura"] = {
116585,
},
["Cosmetic - Hiding Grummle Hat"] = {
116588,
},
["Montar en el viejo Mu Mu"] = {
116589,
},
["Lorewalker Mist"] = {
116590,
},
["Old Poot Poot Aura Ping"] = {
116597,
},
["Reacción rápida"] = {
116600,
},
["Timer Aura to Teleport"] = {
116601,
117755,
},
["Timer Aura to Update"] = {
116603,
},
["Carga trol"] = {
116606,
116607,
116608,
120942,
},
["Alpinismo"] = {
116609,
},
["See Lorewalker Mist"] = {
116611,
},
["Swirling Mists Visual"] = {
116613,
},
["Croc Tale: Summon Actor A"] = {
116618,
},
["Croc Tale: Summon Actor B"] = {
116619,
},
["Great Wall Boss 3 Big Add Spawn Periodic Effect"] = {
116620,
},
["Great Wall Boss 3 Big Add Spawn Periodic Trigger"] = {
116621,
},
["Croc Tale: Summon Actor C"] = {
116622,
},
["Croc Tale: Transform to Crocolisk"] = {
116623,
},
["Círculo de jade"] = {
116624,
116632,
},
["Croc Tale: Transform to Fish"] = {
116626,
},
["Croc Tale: Transform to Shark"] = {
116627,
},
["Croc Tale: Transform to Hozen"] = {
116628,
},
["Croc Tale: Transform to Pandaren"] = {
116629,
},
["Croc Tale: Summon Controller"] = {
116630,
},
["Bombardear"] = {
116633,
120199,
120200,
120202,
120559,
126824,
126826,
126827,
126828,
126829,
126830,
126831,
126837,
129244,
133556,
133557,
148301,
148302,
148310,
148311,
165855,
165857,
165858,
178103,
265918,
265919,
265921,
265922,
265925,
265926,
265930,
267271,
267447,
275471,
275588,
275591,
275592,
275656,
275657,
275658,
275663,
275664,
275668,
275669,
279616,
279617,
280631,
285826,
285827,
285828,
286279,
286281,
286292,
286299,
286300,
286329,
286360,
286362,
286383,
286384,
286385,
289779,
290030,
290233,
290236,
290237,
290239,
468131,
468135,
468136,
473714,
},
["Enseñanzas del monasterio"] = {
116645,
202090,
},
["Shark Ride Grip Aura"] = {
116668,
},
["Vivificar"] = {
116670,
157851,
242693,
242694,
283006,
283775,
290817,
458601,
},
["Agarrar fuerte"] = {
116671,
},
["Corcoveo de tiburón"] = {
116672,
},
["Energía de la creación"] = {
116673,
116805,
117734,
117735,
117766,
127758,
176794,
177478,
},
["Energy Cascade Targeting"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Té de enfoque del trueno"] = {
116680,
231876,
353936,
407058,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["Plantar margarita"] = {
116683,
},
["Push Daisy Aura"] = {
116684,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Aviso de chorro de agua"] = {
116695,
118029,
},
["Ráfaga de chorro de agua"] = {
116696,
118030,
},
["Trigger Random Water Spout"] = {
116697,
},
["Presencia de Chi-Ji"] = {
116701,
},
["Presence of Chi-Ji Aura"] = {
116702,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 2)"] = {
116703,
},
["Obsequio de la grulla cerúleo"] = {
116704,
},
["Golpe de mano de lanza"] = {
116705,
131772,
173320,
209150,
282315,
283774,
},
["Obsequio de la grulla bronce"] = {
116707,
},
["Obsequio de la grulla carmesí"] = {
116708,
},
["Extraer llama"] = {
116711,
},
["Trinket Buff 2"] = {
116718,
},
["Trinket Buff 3"] = {
116719,
},
["Medallón de carroñero"] = {
116720,
116763,
},
["Emblema de carroñero"] = {
116721,
116764,
},
["Medalla de carroñero"] = {
116722,
116765,
},
["Insignia de carroñero"] = {
116723,
116766,
},
["Distintivo de carroñero"] = {
116724,
116767,
},
["Colisión de relámpagos"] = {
116725,
123795,
123798,
127252,
127467,
127552,
138271,
138272,
138273,
229471,
229479,
242284,
274085,
330757,
373487,
373494,
373535,
373555,
373557,
373565,
375451,
390361,
397358,
400635,
427514,
427515,
427516,
427517,
},
["Furia de los Dienterroto"] = {
116738,
},
["Sacrificar grúmel"] = {
116758,
},
["¡Patada oscura!"] = {
116768,
},
["Defensa enfocada"] = {
116778,
},
["Gas titánico"] = {
116779,
116782,
116803,
118320,
118327,
},
["USEME"] = {
116780,
},
["Regaining Honor: Zhen's Banner - Player"] = {
116785,
},
["Archimonde Fire"] = {
116787,
},
["Regaining Honor: Summon Zhen's Banner"] = {
116788,
},
["Emboscada de monos"] = {
116792,
},
["Monkey Ambush Summon"] = {
116794,
116795,
116796,
},
["Montura Zandalari"] = {
116797,
116806,
116807,
116884,
},
["Montar a Kher Shan"] = {
116798,
},
["Mark Kafa'goot Deposit"] = {
116799,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["AICast: Get Kafa'goot Beans"] = {
116801,
},
["Avatar de jade"] = {
116802,
},
["Golpe oportunista"] = {
116808,
116809,
},
["Invocar chorro de agua"] = {
116810,
},
["Armadura magnética"] = {
116815,
117193,
},
["Infusión de fuego salvaje"] = {
116816,
116817,
116821,
116927,
116929,
116940,
271014,
271615,
460198,
},
["Magnetizado"] = {
116818,
117195,
386756,
386773,
},
["Estado de emboscada"] = {
116820,
},
["Conducto al reino de los espíritus"] = {
116827,
122180,
122181,
},
["Regaining Honor: Zhen's Banner - Humongous"] = {
116828,
},
["Energía enfocada"] = {
116829,
295246,
295248,
295251,
295252,
299335,
299337,
},
["Jeringar"] = {
116830,
116831,
116832,
},
["Canalización"] = {
116833,
171199,
171201,
244818,
248445,
250853,
250897,
252628,
254735,
261393,
271070,
272181,
274175,
274382,
274385,
274390,
274632,
274638,
303076,
1250718,
1289512,
},
["Arco devastador"] = {
116835,
117003,
117005,
117006,
124946,
126032,
},
["Deseo del tigre"] = {
116841,
124009,
},
["Anillo de paz"] = {
116844,
142895,
237371,
},
["Platanorang"] = {
116845,
125311,
125317,
125321,
},
["Rolling Downhill: Quest Accept"] = {
116846,
},
["Viento de jade impetuoso"] = {
116847,
148187,
163316,
163317,
237618,
261715,
281955,
443626,
451505,
},
["Entregando barril bomba"] = {
116848,
},
["Crisálida vital"] = {
116849,
165128,
209194,
343744,
},
["Negative Shark Grip Boss Emote"] = {
116861,
},
["Subidón de kafa"] = {
116863,
116958,
117164,
1254941,
1277385,
1277388,
},
["Colisión de kafa"] = {
116864,
116952,
},
["Kafa-Crazy Effect"] = {
116865,
},
["Loco por el kafa"] = {
116866,
116953,
},
["Teach Visual (DNT)"] = {
116882,
},
["Embozo de Purgatorio"] = {
116888,
},
["Change Seat - 1"] = {
116891,
},
["Change Seat - 2"] = {
116894,
},
["Change Seat - 3"] = {
116895,
},
["Change Seat - 4"] = {
116896,
},
["Change Seat - 5"] = {
116897,
},
["Change Seat - 6"] = {
116898,
},
["Change Seat - 7"] = {
116899,
},
["Change Seat - 8"] = {
116900,
},
["Quest - Kun-Lai Summit - Summon Keg Bomb"] = {
116913,
},
["Barril bomba"] = {
116914,
121010,
121011,
122425,
125279,
},
["Rolling Downhill: Keg Bomb Run -> Walk"] = {
116919,
},
["Inversión: Chispa de fuego salvaje"] = {
116922,
118307,
},
["Bomba de tigre"] = {
116923,
117037,
117060,
},
["Keg Bob-Omb!: Keg Bomb Exit Spell"] = {
116928,
},
["Keg Bob-Omb!: Keg Bomb Exit Master"] = {
116930,
},
["Keg Bob-Omb!: Proximity Master"] = {
116933,
},
["Keg Bob-Omb!: Proximity Master Effect"] = {
116934,
},
["Compañero mecánico armado hasta los dientes"] = {
116935,
},
["Inversión: Epicentro"] = {
116936,
118300,
},
["Inversión: Velocidad Arcana"] = {
116938,
118305,
},
["Invocar a la Grulla Roja"] = {
116941,
142716,
},
["Tiger Master Weapon Aura (Left)"] = {
116944,
},
["Tiger Master Weapon Aura (Right)"] = {
116945,
},
["Keg Bob-Omb!: Shoot Me Master"] = {
116950,
},
["Keg Bob-Omb!: Shoot Me Master Effect"] = {
116951,
},
["Impulso de energía (positiva)"] = {
116954,
},
["Impulso de energía (negativa)"] = {
116955,
},
["Pandaren Alliance Teleport"] = {
116957,
},
["Keg Bob-Omb!: Cosmetic Shoot - Always Miss"] = {
116959,
},
["Tajo de Viento de tigre"] = {
116960,
116961,
},
["Pandaren Horde Teleport"] = {
116962,
346952,
},
["Gran trol Zandalari"] = {
116966,
},
["Alas de seguridad"] = {
116967,
},
["Arc Left"] = {
116968,
},
["Mordedura rompedora"] = {
116970,
309801,
},
["Arc Right"] = {
116971,
},
["Arc Center"] = {
116972,
},
["Cascada de energía"] = {
116973,
116975,
116976,
116978,
116991,
117318,
119722,
122198,
122199,
},
["Piedra destrozadora"] = {
116977,
309802,
334932,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Blake Talk Controller Aura"] = {
116979,
},
["Aura de fortificación de piedra"] = {
116980,
},
["Tiger Bomb Return"] = {
116981,
},
["Frenesí protector"] = {
116982,
145365,
161182,
175586,
},
["Gate of Winter's Blossom: Area Trigger Tiger Adept Leesa Li Talk Controller Aura"] = {
116983,
},
["Cradle of Chi-Ji: Summon Thelonius"] = {
116984,
},
["Cradle of Chi-Ji: Summon Kuo-Na"] = {
116986,
},
["Cradle of Chi-Ji: Summon Yan"] = {
116987,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Maikee Talk Controller Aura"] = {
116988,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["Llamas de ónice"] = {
116996,
},
["Ir a las Sombras"] = {
116999,
},
["Become Boss Shadow"] = {
117001,
},
["Tap into the Spirit World"] = {
117002,
},
["Avatar de desesperación"] = {
117007,
},
["Stand Anim Replacement"] = {
117008,
1217447,
},
["Elementalista primigenio"] = {
117013,
},
["Gran Long el Gordo"] = {
117015,
},
["Summon Aysa, Cave of Scrolls Intro COVER"] = {
117016,
},
["Challenge Accepted: See Invis 16 Aura"] = {
117017,
},
["Easterly Rest: Area Trigger Rivett Clutchpop Talk Controller Aura"] = {
117029,
},
["Trigger Jump to Front Right"] = {
117033,
},
["Trigger Jump to Front Left"] = {
117034,
},
["Trigger Jump to Back Right"] = {
117035,
},
["Trigger Jump to Back Left"] = {
117036,
},
["Trigger Continuous Water Spouts"] = {
117038,
},
["Easterly Rest: Area Trigger General Nazgrim Talk Controller Aura"] = {
117049,
},
["Casco de inmersión avanzado"] = {
117053,
},
["Water Spout Quest Credit"] = {
117054,
},
["Water Spout Geyser Aura"] = {
117057,
118031,
},
["Cradle of Chi-Ji: Friendly Aura"] = {
117074,
},
["Viento de tigre"] = {
117078,
117079,
117089,
},
["Westerly Rest: Area Trigger Sully Talk Controller Aura"] = {
117082,
},
["Mischievous Dream of the Fool's Cap"] = {
117100,
},
["Westerly Rest: Area Trigger Mishka Talk Controller Aura"] = {
117107,
},
["Westerly Rest: Area Trigger Admiral Taylor Talk Controller Aura"] = {
117117,
},
["Escudo succionador"] = {
117203,
117209,
117240,
117716,
117717,
117736,
117740,
117744,
117754,
117763,
117781,
118071,
118384,
118523,
121296,
},
["Derechazo"] = {
117215,
},
["Masa crítica"] = {
117216,
201668,
231630,
242251,
276900,
278407,
304841,
},
["Patada de barrido"] = {
117222,
},
["Reflejos del vacío"] = {
117225,
},
["Furia controlada"] = {
117275,
},
["Bomba de tigre: ¡EXPLOTA!"] = {
117279,
},
["Machaque de las profundidades"] = {
117287,
},
["Tiger Wind Return"] = {
117298,
},
["Phase Transition (Shield)"] = {
117303,
},
["Rueda de combate"] = {
117312,
117314,
117326,
},
["Sanación de Sed de sangre"] = {
117313,
1283442,
},
["Energy Cascade Summon"] = {
117338,
117339,
122200,
},
["Corrupción sobrecogedora"] = {
117351,
117353,
},
["Pinzamiento"] = {
117372,
129438,
},
["Abandonarse a la desesperación"] = {
117385,
},
["Tiger Wind Target Picker"] = {
117391,
},
["Matriz de energía (negativa)"] = {
117393,
},
["Matriz de energía (positiva)"] = {
117394,
},
["A Fair Trade: Summon Kota Kon"] = {
117397,
},
["Invocar agresor de las profundidades"] = {
117400,
},
["Forcecast Summon Deep Sea Aggressor"] = {
117403,
},
["A Fair Trade: Summon Burrberry"] = {
117404,
},
["Salto agresivo"] = {
117407,
},
["A Fair Trade: Pick up Burrberry"] = {
117410,
},
["Sabotear olla"] = {
117426,
},
["Antorcha giratoria"] = {
117428,
},
["Burbujas verdes"] = {
117429,
},
["See Broken Torch"] = {
117432,
},
["Dojani Eel Zap"] = {
117434,
},
["Desecration Sputter"] = {
117440,
},
["Ruptura de las profundidades"] = {
117456,
117467,
},
["Invocar rondador Pozafría"] = {
117458,
},
["Invocar antorcha"] = {
117461,
174517,
174518,
},
["Despojar antorcha"] = {
117469,
},
["Jarabe de sanación pandaren"] = {
117472,
},
["¡Viene hacia aquí!"] = {
117474,
117475,
},
["Liquid Rage"] = {
117476,
},
["Torch Trigger"] = {
117477,
},
["Lanzada incapacitadora"] = {
117485,
},
["Recoger arma"] = {
117489,
323937,
323955,
323956,
},
["Tiralanzas"] = {
117490,
},
["Deep Sea Nightmare Completion, See Invis 10"] = {
117491,
},
["See Invis: Deep Sea Nightmare Completion"] = {
117492,
},
["Aysa Crashed Ship Guardian Aura"] = {
117496,
},
["A Fair Trade: Completion Event"] = {
117498,
},
["Forcecast Summon Aysa, Cinematic Intro"] = {
117499,
},
["Mistlurker Spawn"] = {
117502,
},
["Sombras imperecederas"] = {
117504,
117506,
117514,
117529,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["Toque de sha"] = {
117510,
117519,
},
["Phase Shift: Destroyed Fishing Village Intro State"] = {
117527,
},
["Quest - Kun-Lai Summit - Emergency Care:Award Heal Credit"] = {
117534,
},
["Ancient Evil Quest Abandon"] = {
117535,
},
["Sombras aglomeradas"] = {
117539,
117558,
117590,
150383,
150385,
150386,
150388,
391242,
391243,
391244,
},
["Xiao Follower Summon"] = {
117542,
},
["Impulso espiritual"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
},
["Apiladora de Encoger"] = {
117550,
117554,
},
["Deep Sea Boss Death Invis/Phase"] = {
117555,
},
["Súbete"] = {
117559,
117560,
117893,
117894,
369313,
369314,
},
["Recolectar duda"] = {
117570,
117571,
133599,
},
["Ping Beast"] = {
117578,
134928,
},
["Cachiporrazo"] = {
117586,
259872,
288819,
},
["Golgoss Summon FX"] = {
117593,
},
["Ji Crashed Ship Guardian Aura"] = {
117598,
},
["Forcecast Summon Ji, Cinematic Intro"] = {
117600,
},
["Ira del sha"] = {
117609,
},
["Forcecast Cinematic Blackout"] = {
117610,
},
["Binding Shot Visual"] = {
117614,
118306,
},
["Cinematic End Credit/Teleport"] = {
117615,
},
["The Burlap Grind: Begin Ride"] = {
117621,
},
["Salto con embate"] = {
117623,
117632,
157922,
157923,
157925,
157926,
161906,
},
["Suicide, No Blood, No Logging"] = {
117624,
290671,
},
["Quest - Kun-Lai Summit - Emergency Care:Escort Despawn Force"] = {
117641,
},
["Ídolo Zarpaverde"] = {
117649,
117659,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
},
["Invocar esquejes"] = {
117664,
119093,
131110,
},
["Límite de la realidad"] = {
117665,
131498,
},
["Summon Shado-Pan 1"] = {
117670,
},
["Tentempié hozen"] = {
117671,
117673,
},
["Hozen Snack - Stun and Trigger"] = {
117672,
},
["Ride Vehicle Seat 2 (Death Cancels)"] = {
117674,
},
["Brío"] = {
117675,
117676,
},
["Poison Visual Effect"] = {
117678,
},
["Veneno de Escama Sombría"] = {
117681,
},
["Sudores sombríos"] = {
117682,
},
["Sombras cargadas"] = {
117684,
117685,
},
["Trigger Ambush Event"] = {
117686,
},
["Invocar guerrero mogu"] = {
117689,
117742,
},
["Sha Mask - Anger"] = {
117691,
},
["Estandarte"] = {
117692,
255296,
378085,
394130,
394132,
394133,
394290,
394812,
394813,
394815,
421899,
422539,
422540,
422543,
},
["Fragmento de cristal de jade"] = {
117702,
},
["Invocar a Sho Lien"] = {
117703,
},
["¡Bomba de humo!"] = {
117704,
},
["Comer"] = {
117705,
134321,
192410,
192418,
192419,
213306,
213392,
236747,
248211,
250264,
257823,
258168,
258270,
267631,
270392,
276030,
280927,
283383,
359953,
360693,
392481,
407750,
413736,
1216742,
1217108,
1232891,
},
["Drenaje de energía"] = {
117707,
181500,
181502,
181503,
212103,
},
["Grito enloquecedor"] = {
117708,
},
["Crush Trigger"] = {
117709,
},
["Vórtice de energía"] = {
117713,
129472,
129473,
132233,
},
["Zarpazo de desesperación"] = {
117715,
},
["Alma endeble"] = {
117723,
},
["Cargar vórtice"] = {
117727,
118965,
118983,
},
["Líder de la manada"] = {
117738,
117760,
202626,
202636,
289241,
317110,
341450,
345115,
377835,
},
["Alliance Hub Swap Scene"] = {
117745,
},
["Invocar chispas titánicas"] = {
117746,
},
["Nazgrim Chat Timer Aura"] = {
117764,
},
["Taxi Spline - Neverrest Peak -> Valley of Emperors"] = {
117768,
},
["Muro de luz listo"] = {
117770,
117775,
},
["Brío (pasivo)"] = {
117771,
},
["Sacar escudo"] = {
117776,
},
["¡Ponles los cuernos!"] = {
117779,
},
["Aullido salvaje"] = {
117780,
155198,
155208,
},
["La sanación de Shen-zin Su"] = {
117783,
},
["Sanando la herida de Shen-zin Su"] = {
117784,
117932,
},
["Taylor Chat Timer Aura"] = {
117785,
},
["Sacrificando animal"] = {
117787,
},
["Plantar estandarte"] = {
117788,
165613,
265924,
272019,
292178,
375846,
375886,
1218068,
1277187,
1277189,
},
["Energía estable"] = {
117789,
},
["Start Turtle Healed Scene"] = {
117790,
},
["Throw Torches A"] = {
117792,
},
["Throw Torches B"] = {
117794,
},
["Throw Torches C"] = {
117796,
},
["Throw Torches D"] = {
117798,
},
["Throw Torches E"] = {
117800,
},
["Throw Torches F"] = {
117802,
},
["Lanzar antorchas"] = {
117805,
},
["Llevando antorchas"] = {
117806,
},
["Bastión de poder"] = {
117809,
144569,
287377,
287378,
287379,
},
["Super profanación"] = {
117811,
},
["Repeler de Jahesh"] = {
117813,
},
["Will of the Mistlurkers Effect"] = {
117815,
},
["Voluntad de los rondadores de bruma"] = {
117817,
},
["Jahesh's Beam Shield"] = {
117820,
},
["Incienso de arpillera ardiente"] = {
117821,
},
["Cosmetic - Fireball to Random Loc"] = {
117822,
},
["Idea loca"] = {
117833,
},
["Delirante"] = {
117837,
295850,
},
["Garra de tigre"] = {
117840,
},
["Reforzado"] = {
117843,
136864,
157252,
291293,
293709,
303952,
1271523,
1278773,
1291104,
1309499,
},
["Mordisco salvaje"] = {
117844,
126062,
168902,
168923,
270591,
},
["Remove Wreckage Ping"] = {
117848,
},
["Patada de las Sombras"] = {
117851,
117852,
},
["¡Me han dado!"] = {
117853,
},
["Oportunidad creciente"] = {
117854,
132422,
},
["Restos sueltos"] = {
117855,
},
["Summon Possessed Loose Wreckage"] = {
117857,
},
["Ox Target Summon"] = {
117859,
},
["Ox Target Summon Trigger"] = {
117860,
},
["Muro de luz"] = {
117865,
117964,
117999,
},
["Campeón de la Luz"] = {
117866,
120268,
},
["Ataque Brillenvés"] = {
117867,
117872,
},
["Toque de los titanes"] = {
117870,
117874,
117875,
117876,
130287,
},
["Unbalanced Strike Periodic Check Forcecast"] = {
117871,
},
["Restos voladores"] = {
117873,
},
["Lanza de Orbiss"] = {
117879,
},
["Flato"] = {
117880,
117881,
},
["Invocar Patada de las Sombras"] = {
117883,
117884,
},
["Brew Bubble Visual"] = {
117890,
},
["Comida para peces"] = {
117897,
117898,
222682,
},
["Liberando vapor"] = {
117900,
},
["Reunir vapor"] = {
117901,
},
["Gather Steam Aura"] = {
117902,
},
["Ghostly Visual"] = {
117904,
},
["Esencia corrupta superior"] = {
117905,
118190,
},
["Maestría: Púgil esquivo"] = {
117906,
},
["Maestría: Ráfaga de niebla"] = {
117907,
},
["Órdenes de flanco"] = {
117910,
},
["Flujo de estabilidad"] = {
117911,
117912,
},
["Aniquilación total"] = {
117914,
129711,
132232,
},
["Golpe descendente"] = {
117917,
117918,
237762,
237763,
342570,
357932,
},
["Arco de energía"] = {
117919,
117944,
117945,
185144,
386135,
386141,
386240,
386242,
},
["Ataques masivos"] = {
117920,
175745,
},
["Ataque masivo"] = {
117921,
175756,
},
["Chica guapa"] = {
117922,
},
["Extraer lanza"] = {
117924,
289836,
401004,
401006,
401007,
401012,
401034,
406814,
},
["Invocar a Taran"] = {
117927,
},
["Invocar a Taoshi"] = {
117929,
119745,
121549,
121675,
121773,
122467,
124158,
125248,
129220,
129221,
138405,
138944,
302853,
},
["Aliento de fango"] = {
117931,
},
["Mists' Opportunity: Summon Orbiss"] = {
117937,
},
["Mists' Opportunity: Summon Golgoss"] = {
117938,
},
["Mists' Opportunity: Summon Arconiss"] = {
117939,
},
["Cosmetic - Caster Death"] = {
117940,
},
["Mists' Opportunity: Complete"] = {
117941,
},
["Corrupción expulsada"] = {
117943,
117955,
144480,
144547,
145134,
370023,
370024,
370025,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["Circuito cerrado"] = {
117949,
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["Relámpago crepitante de jade"] = {
117952,
117953,
117959,
123333,
131576,
172724,
209181,
390255,
},
["Materializar protector"] = {
117954,
117958,
},
["Desactivar trampa"] = {
117956,
},
["Aliento celestial"] = {
117960,
124947,
199640,
199641,
199656,
214411,
325210,
325212,
325213,
},
["Escudo indestructible"] = {
117961,
},
["Choque de jade crepitante"] = {
117962,
449891,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 2"] = {
117965,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 3"] = {
117966,
},
["Quest - Kun-Lai Summit - Spawn Incense"] = {
117968,
},
["Shen-zin Su Pain Shake"] = {
117969,
},
["Quest - Kun-Lai Summit - Spawn Li Po"] = {
117970,
},
["Invocar a Suna"] = {
117974,
},
["Expulsar corrupción"] = {
117975,
144479,
144548,
145064,
258165,
258177,
258190,
258194,
},
["Quest - Kun-Lai Summit - Funeral:Escort Despawn Force"] = {
117978,
},
["Quest - Kun-Lai Summit - Funeral: Despawn Summons"] = {
117981,
},
["Surca el viento"] = {
117983,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Cancel Injured Sailor Rescue Aura"] = {
117987,
},
["Lanzar botín"] = {
117995,
},
["Rugido de dragón"] = {
118000,
163011,
167242,
177477,
189302,
290764,
412500,
},
["Control Visual (Neutral)"] = {
118001,
185401,
430178,
},
["Asalto facial"] = {
118002,
},
["Lanzamiento de plátano"] = {
118006,
127412,
127413,
130803,
},
["Invocar núcleos"] = {
118010,
118011,
118012,
118013,
118014,
118015,
118016,
},
["Abandon Jung Duk"] = {
118017,
},
["Spectre Kill Credit"] = {
118020,
},
["Descargar"] = {
118023,
118299,
136692,
136935,
137166,
137172,
138820,
139398,
139399,
161629,
223579,
260267,
261714,
291540,
299986,
314357,
332196,
344334,
368956,
404188,
1278010,
},
["Core Checker"] = {
118024,
},
["SpecialUnarmed w/ Gong Song"] = {
118026,
},
["Salpicadura de agua de Shu"] = {
118027,
},
["Water Spout Laugh Trigger"] = {
118033,
128576,
},
["Water Spirit Laugh"] = {
118035,
},
["Despawn Water and Earth"] = {
118037,
},
["Muerte a espada"] = {
118038,
236385,
315948,
},
["Terracotta Stone Cosmetic"] = {
118039,
138401,
},
["Terracotta Spawn Visual Spawned"] = {
118042,
},
["Mordisco febril"] = {
118043,
},
["Saquear"] = {
118045,
118047,
118049,
131190,
151797,
155380,
166787,
175715,
182747,
254389,
295637,
325798,
362928,
},
["Saqueado"] = {
118048,
118050,
118856,
175716,
175717,
175718,
},
["Core Controller"] = {
118052,
},
["Chomp Chomp Credit - Event"] = {
118056,
},
["Daño de vudú"] = {
118058,
118059,
},
["Terracotta Spawn Visual Skybeam Medium"] = {
118060,
},
["Lanzando plátanos"] = {
118061,
},
["Permanent Feign Death (Sit High Anim Kit + Stun)"] = {
118062,
},
["Terracotta Spawn Visual Skybeam Small"] = {
118063,
},
["Terracotta Spawn Visual Skybeam Large"] = {
118065,
},
["¡Mono loco!"] = {
118072,
},
["El doctor ha llegado"] = {
118076,
},
["Modified Gear Level (5.0 Testing Only)"] = {
118078,
},
["Shadowy Minion Cosmetic Spell"] = {
118086,
138719,
},
["Summon Shadowy Minion Orb"] = {
118087,
},
["Zancudo acuático azur"] = {
118089,
},
["Tierra en los ojos"] = {
118090,
397161,
},
["Pursue Lowests Council"] = {
118095,
},
["Brebajeje"] = {
118099,
},
["Force Reaction Sparring Trainees BACKUP"] = {
118107,
},
["Force Reaction Jaomin Ro BACKUP"] = {
118108,
},
["Force Reaction Tushui Monks BACKUP"] = {
118109,
},
["Minion of Fear Controller"] = {
118110,
},
["Invocar a Xiao Tu"] = {
118115,
118119,
},
["Energía alta"] = {
118118,
},
["Carga de núcleo"] = {
118120,
},
["Lluvia de flechas"] = {
118121,
118122,
118138,
118151,
119525,
174632,
174633,
174635,
174637,
219287,
219288,
219289,
219291,
261572,
269324,
269325,
269334,
269338,
274937,
274939,
306774,
306777,
306779,
330102,
330103,
330111,
330112,
384476,
384477,
384479,
384866,
432239,
432353,
438965,
439559,
440021,
440032,
453258,
453261,
453264,
1261577,
1261590,
1261643,
},
["Core Tracking"] = {
118124,
118129,
},
["Incienso de lirio de las nieves"] = {
118131,
127768,
127772,
},
["Vapores ligeros del lirio de las nieves"] = {
118132,
},
["Incienso: lirio de las nieves"] = {
118133,
},
["Minion of Fear Summon"] = {
118134,
},
["Clavado"] = {
118135,
118136,
118145,
154960,
1213803,
},
["Muerte instantánea de Lluvia de flechas"] = {
118137,
},
["Madre enfurecida"] = {
118139,
229904,
},
["¡Pellizco!"] = {
118140,
},
["Flecha perforadora"] = {
118141,
},
["Caparazón grueso"] = {
118142,
142667,
245638,
265133,
},
["Invocar espíritu del valle"] = {
118143,
},
["Invocar espíritu agradecido"] = {
118148,
},
["Invocar espíritu intranquilo"] = {
118149,
},
["Invocar espíritu de tumba"] = {
118150,
},
["Prestidigitación"] = {
118162,
145211,
295108,
341543,
381839,
391983,
397132,
413407,
},
["Desvalijado"] = {
118163,
},
["Digging"] = {
118164,
130732,
167553,
171372,
171373,
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["Transformación: acechador invisible"] = {
118169,
143563,
228474,
},
["Cosmetic - Combat Attack Unarmed"] = {
118179,
153797,
},
["Cosmetic - Combat Attack Unarmed Special"] = {
118180,
},
["Cosmetic - Combat Attack Monk Off. Unarmed"] = {
118182,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Off"] = {
118183,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Special"] = {
118184,
},
["Training Target Impact"] = {
118185,
},
["Esencia del miedo superior"] = {
118186,
},
["Cosmetic - Combat Special Attack 2H"] = {
118187,
},
["Trigger Phase A1"] = {
118188,
},
["Trigger Phase A"] = {
118189,
},
["Esencia corrupta"] = {
118191,
208568,
208569,
317358,
},
["Cosmetic - Combat Attack 2HL"] = {
118192,
},
["Inversión: Resonancia Arcana"] = {
118194,
118304,
},
["Inversión: Lanza llameante"] = {
118197,
118308,
},
["Esencia del miedo"] = {
118198,
151137,
},
["Find Mei Kill Credit"] = {
118199,
},
["Find Wu Peng Kill Credit"] = {
118200,
},
["Cosmetic - Combat Attack Offhand (Thrust)"] = {
118201,
},
["Turtle Healed Cinematic Timer Aura"] = {
118202,
},
["Pipe Burst Visual"] = {
118203,
},
["Inactive Visual"] = {
118205,
118861,
118862,
119310,
},
["Activación"] = {
118212,
361212,
383510,
383526,
386198,
389353,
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
466709,
466718,
466726,
470918,
1219620,
1227524,
1247655,
1249106,
1253199,
1276940,
1286596,
},
["Cancelar activación"] = {
118219,
},
["Sha Mask"] = {
118221,
},
["Lanzar perla"] = {
118222,
},
["Niebla acuciante"] = {
118223,
},
["Charco de armonía"] = {
118224,
118321,
118369,
},
["Lanzamiento de arma"] = {
118225,
176805,
},
["Harmonious Light"] = {
118226,
},
["Start Turtle Healed Stun/Phase Update"] = {
118232,
},
["Turtle Healed Phase Timer Aura"] = {
118233,
},
["Difusión misteriosa"] = {
118237,
},
["Fragmentación etérea"] = {
118238,
},
["Fragmentación sha"] = {
118239,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Invocar a Yalia"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["The Mantidote: Mask Visual"] = {
118252,
},
["Ver tótems"] = {
118254,
},
["Spawn Milkpool"] = {
118255,
},
["Presencia de sha"] = {
118258,
},
["Odio ciego"] = {
118259,
145226,
145227,
145571,
145573,
145613,
},
["Charco vaporoso"] = {
118260,
},
["Aura de Cerveza amarga"] = {
118262,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
