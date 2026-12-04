local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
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
171983,
182313,
334079,
339346,
342826,
343415,
344391,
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
1244624,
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
1237880,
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
193365,
211453,
217184,
239492,
300683,
342342,
342345,
342346,
342347,
368709,
369028,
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
["Coger orco"] = {
103259,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
177502,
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
["Difusión de Vacío"] = {
103527,
104031,
106836,
245584,
245585,
249078,
249079,
254615,
254616,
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
269428,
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
["Draco Asira obliga a Asira a bajar"] = {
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
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Doble carga"] = {
103827,
350517,
358974,
1240213,
1240214,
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
304507,
304508,
304509,
304512,
304514,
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
400385,
426561,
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
158487,
401050,
444674,
444676,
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
184256,
217521,
217526,
217530,
218360,
222141,
224688,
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
369161,
369162,
394315,
394316,
428659,
452382,
452384,
461072,
1232924,
1269918,
1269919,
1277461,
1286536,
1291791,
1291831,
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
["Llamar a terracechadores"] = {
104316,
193331,
193332,
196273,
196274,
196281,
334727,
364750,
364751,
464874,
464880,
464881,
474397,
474398,
474399,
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
283563,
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
["Armadura excelente"] = {
104392,
},
["Lanza oscura"] = {
104394,
327481,
},
["Estadísticas gloriosas"] = {
104395,
},
["Corriente ascendente"] = {
104396,
109064,
160007,
200203,
200232,
200257,
256404,
275881,
308199,
332436,
332437,
332519,
345305,
347421,
359891,
371824,
396016,
396575,
396995,
397005,
397008,
406055,
420405,
420406,
420413,
463162,
463163,
1217131,
1217132,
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
["Celeridad excelente"] = {
104417,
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
207821,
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
1265129,
1265138,
1265141,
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
281592,
357275,
},
["Teletransporte al Santuario de Dragones Esmeralda"] = {
104761,
247889,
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
260165,
290724,
320718,
320728,
378446,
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
165407,
167161,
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
["Despertar"] = {
104992,
105608,
122531,
154767,
195738,
195739,
196244,
196246,
200566,
203824,
203829,
210000,
214015,
214017,
226072,
235595,
257330,
262040,
296340,
339465,
348916,
387434,
387521,
389638,
389640,
389641,
389644,
389645,
390913,
392392,
392826,
430942,
1253341,
1308121,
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
["Trizar cristal vil"] = {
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
["Nova de fuego vil"] = {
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
335528,
335532,
335538,
335544,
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
["Maestro zen alquimista"] = {
105208,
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
341866,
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
391272,
391376,
391425,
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
257277,
271674,
276663,
276664,
292001,
309312,
372267,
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
286682,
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
["Como una cuba"] = {
105594,
128800,
174714,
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
1258343,
1258384,
1258393,
1258396,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Fin de disolver Sagrado"] = {
105616,
241547,
245626,
1244042,
1252820,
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
1244601,
1250857,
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
["Poción aguaoscura"] = {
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
390860,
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
246834,
247004,
247006,
247007,
248050,
248051,
248466,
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
236668,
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
["Caminante del Tiempo"] = {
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
412884,
412885,
412886,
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
369459,
372571,
372581,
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
417352,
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
["Ráfaga de agua corruptora"] = {
106104,
},
["Ráfaga de agua corrupta"] = {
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
["Broken Dreams: Summon Wuk-Wuk"] = {
106628,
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
289550,
289551,
289553,
289690,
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
235815,
235846,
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
246232,
},
["La Soñadora"] = {
106463,
},
["Entrar en el Sueño"] = {
106464,
206813,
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
["Beer Color (Cosmetic, Test)"] = {
106616,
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
257756,
257757,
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
239935,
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
272471,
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
305348,
456302,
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
398282,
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
150782,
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
["Marcio's Test Spell [DNL]"] = {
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
256645,
271877,
271878,
271881,
271896,
377013,
418793,
418794,
418796,
1254460,
1254475,
1254477,
1254478,
1254479,
1254497,
1254498,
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
1217201,
1217204,
1217205,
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
234728,
242386,
242394,
245263,
245265,
272927,
272929,
272930,
272931,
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
},
["Veloz"] = {
107883,
1302091,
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
376204,
428802,
428803,
},
["Summon Siege Breaker Periodic"] = {
108009,
},
["Proyectil pesado"] = {
108010,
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
236442,
236516,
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
["Jugarretas"] = {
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
254413,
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
["Corazón de lo Salvaje"] = {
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
435276,
435278,
435287,
435288,
435289,
435290,
435293,
435295,
},
["Lanzar zanahoria"] = {
108444,
118560,
286684,
409408,
429970,
460618,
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
240481,
258827,
302158,
1226787,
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
197976,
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
243828,
243904,
244132,
247369,
247370,
247371,
247372,
247393,
261140,
261204,
468317,
},
["Baluarte angelical"] = {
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
271291,
272240,
342000,
454883,
470696,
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
["Mira de fatalidad de lord Bombington"] = {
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
183734,
183740,
183780,
183885,
184268,
187043,
187044,
282046,
282047,
282049,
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
388535,
388552,
449298,
449321,
449451,
},
["Inmediatez"] = {
109215,
118922,
261616,
390599,
1230335,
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
["Excitación"] = {
109304,
128594,
282225,
282227,
284341,
284342,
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
378838,
378839,
406849,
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
271405,
271407,
271408,
271413,
271414,
271415,
271417,
271418,
271419,
271420,
271421,
271422,
271423,
271424,
271425,
271426,
271453,
271454,
271458,
271459,
271460,
275133,
278327,
278329,
278330,
278331,
278333,
278335,
278336,
278337,
278339,
278340,
278342,
278348,
278352,
278358,
278360,
278361,
278362,
278363,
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
373267,
373268,
373270,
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
287772,
350775,
352159,
442414,
442415,
456632,
456650,
1252079,
1252081,
1252085,
1281715,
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
271108,
271114,
271186,
272378,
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
1271693,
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
307313,
351341,
351345,
357080,
358299,
376372,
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
268249,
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
1239445,
1239486,
1239488,
},
["Jump Charge Dest"] = {
110159,
194000,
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
427661,
427662,
427663,
427664,
427665,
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
["Maestro zen sastre"] = {
110427,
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
283159,
455158,
455164,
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
194469,
201152,
271295,
301234,
332656,
335863,
340631,
345669,
429894,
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
["Lanzar bola"] = {
110557,
110558,
110559,
110576,
110577,
110579,
},
["Ball Toss Shadow"] = {
110560,
465281,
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
465302,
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
182097,
182990,
182998,
226786,
303555,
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
286683,
},
["¡Calabaza en la cara!"] = {
110773,
},
["Lanzar calabaza"] = {
110774,
286661,
286681,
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
219296,
251312,
261380,
417173,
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
242146,
},
["Segundo puesto"] = {
110881,
242147,
},
["Tercer puesto"] = {
110882,
242148,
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
["Rastrear auras de maestro"] = {
110951,
},
["Manos de pureza"] = {
110953,
110954,
},
["Golpe fanático"] = {
110956,
270833,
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
274501,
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
403664,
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
1263756,
1263763,
1263764,
1263766,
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
["Trizar calabozo"] = {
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
333679,
333682,
333687,
419840,
419841,
433708,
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
308754,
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
1318749,
1318750,
1318751,
1318752,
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
314787,
316646,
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
384645,
1214675,
1214730,
1214740,
1216137,
1216138,
1218104,
1218334,
1219353,
},
["Desatado"] = {
111772,
443938,
},
["Puyazo de las Sombras"] = {
111773,
111775,
276729,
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
},
["Miembro de la manada"] = {
111838,
317109,
},
["Saludable"] = {
111840,
1240647,
},
["Bebida refrescante"] = {
111841,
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
245068,
247783,
329032,
335367,
424057,
428642,
450047,
450048,
467924,
467925,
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
383686,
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
["Festín de halcones"] = {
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
["Invocar señor del Vacío"] = {
112867,
1254080,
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
292499,
292506,
},
["Forcecast Defeated Knockback"] = {
112906,
292370,
292498,
292505,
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
249469,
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
167753,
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
["Fragmento restablecedor"] = {
113354,
},
["Vaina fastidiosa"] = {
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
195993,
195997,
209360,
214369,
227379,
232896,
233167,
248602,
251806,
255602,
256068,
258626,
261191,
280002,
280292,
1279148,
1286963,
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
["Coger polvo"] = {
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
231622,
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
["Alma oscura: Inestabilidad"] = {
113858,
},
["Alma oscura: Angustia"] = {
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
324205,
364905,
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
177102,
183369,
214485,
216755,
263318,
269616,
269672,
271149,
277164,
287169,
448684,
1294849,
1294859,
1294876,
1294920,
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
202420,
242602,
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
["Despejar Vacíos"] = {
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
1256016,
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
392063,
392118,
392779,
392780,
392781,
392782,
392783,
392784,
392785,
392786,
392787,
392788,
392789,
392923,
393123,
393124,
393125,
393126,
393127,
393128,
393129,
393130,
393131,
393132,
393133,
393134,
393135,
393136,
393137,
393138,
393139,
393140,
393141,
393142,
393144,
393145,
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
409538,
409540,
409544,
409545,
409547,
409549,
409550,
409551,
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
453883,
454023,
454355,
454358,
454451,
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
1243844,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1258394,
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
1294335,
1294802,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294816,
1294818,
1294819,
1309200,
1309202,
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
311508,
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
362481,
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
378824,
378827,
378831,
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
150395,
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
["Beodo"] = {
114370,
173037,
176156,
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
["Zarcillos del Vacío"] = {
114404,
1250691,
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
["Crit Buff"] = {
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
149669,
369968,
377560,
381455,
381533,
381539,
381540,
382177,
382488,
386383,
387551,
387797,
395101,
395124,
395126,
395127,
395128,
395698,
395701,
395702,
398031,
400188,
400197,
403199,
405111,
405223,
406264,
406490,
407007,
407012,
407016,
409880,
413676,
414424,
414534,
414881,
414882,
415042,
415043,
415232,
417342,
417349,
418283,
420350,
420353,
426043,
426044,
439335,
466411,
471634,
471914,
473873,
1285129,
1285569,
1285727,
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
255021,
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
320857,
321108,
334119,
334182,
335007,
335008,
1287896,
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
149819,
203168,
205650,
208870,
210130,
210141,
210158,
228104,
229086,
234199,
297850,
323753,
323892,
328977,
334629,
346631,
356722,
376869,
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
},
["Explosivo"] = {
115055,
155612,
158371,
170518,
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
339683,
354330,
376392,
382025,
385185,
1243388,
1243389,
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
202679,
388314,
},
["Poner huevo"] = {
115254,
115259,
134367,
255505,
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
["Magia abrasadora"] = {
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
["Guardia"] = {
115295,
128849,
171452,
173343,
263060,
263063,
272880,
385212,
395111,
1249564,
1253255,
1298064,
1304368,
1313549,
1319915,
1319916,
1324281,
1328705,
},
["Expulsar alma"] = {
115297,
115299,
115304,
115305,
115548,
181433,
213625,
213638,
213648,
272233,
272234,
272238,
288857,
288858,
288859,
290085,
319390,
319414,
319420,
319633,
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
["Brebaje de piel de hierro"] = {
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
371200,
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
1304459,
1309774,
1311537,
1311539,
1311540,
1312662,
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
203311,
},
["Iniciar misión"] = {
115508,
180189,
180190,
180191,
180194,
180201,
180206,
184570,
184577,
227326,
231367,
234651,
235106,
235665,
235715,
235716,
235722,
235858,
236050,
236051,
236052,
236053,
254294,
264733,
273245,
273250,
275292,
278113,
279850,
279851,
281532,
284076,
285139,
285147,
285241,
285242,
285244,
285249,
285251,
285782,
310656,
310657,
321200,
321201,
325496,
326143,
336364,
337925,
345901,
349792,
444445,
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
260160,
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
159709,
167179,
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
164755,
164756,
164757,
173506,
199100,
211769,
217439,
224082,
229912,
235191,
235906,
235950,
237578,
239022,
240921,
423587,
1213778,
1242355,
1289330,
1289334,
},
["Tambaleo"] = {
115747,
215655,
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
325245,
331818,
333353,
333442,
333443,
333444,
1272283,
},
["Latigazo vil"] = {
115770,
119913,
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
234955,
260046,
265941,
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
295749,
295750,
295842,
296061,
300018,
300020,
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
251787,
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
1225022,
1225026,
1225030,
1225157,
1225160,
1225173,
1225701,
1227885,
1228279,
1228302,
1228315,
1228337,
1228340,
1230918,
1230922,
1231131,
1231134,
1256727,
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
429009,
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
448463,
448470,
466525,
},
["Gritar"] = {
116075,
148978,
167814,
167823,
167824,
167826,
167827,
264034,
264035,
388633,
388997,
427586,
427587,
427599,
454697,
454698,
454701,
466521,
1322315,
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
448119,
},
["Incapacitar"] = {
116095,
116706,
203543,
292785,
343731,
345358,
345360,
345362,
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
386831,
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
425546,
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
["Rechinar los dientes"] = {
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
265277,
408556,
408777,
412051,
440179,
463278,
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
189533,
194956,
239810,
256542,
258399,
259088,
287848,
288011,
288012,
288388,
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
216412,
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
384640,
436197,
436198,
},
["Recoger lanza"] = {
116350,
116353,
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
269442,
},
["Corcovo de tiburón"] = {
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
274254,
316322,
1217999,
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
254735,
269022,
272181,
274382,
274385,
274390,
274632,
339283,
339313,
340069,
346804,
346806,
346815,
350817,
359491,
374474,
384952,
443309,
463255,
1250718,
1298321,
1298404,
1314419,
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
450669,
1254941,
1277385,
1277388,
1289374,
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
400877,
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
["Escudo sifón"] = {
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
276900,
278407,
304841,
},
["Patada de barrido"] = {
117222,
},
["Reflejos del Vacío"] = {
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
291233,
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
["Coger arma"] = {
117489,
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
250502,
250503,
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
158502,
158811,
158812,
278703,
278705,
1257840,
1257841,
},
["Suicide, No Blood, No Logging"] = {
117624,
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
410530,
410531,
410532,
410964,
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
243647,
248211,
250264,
257823,
258168,
258270,
263557,
267631,
270392,
276030,
280927,
283383,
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
345115,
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
410951,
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
270400,
463949,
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
["Maestría: Racha de niebla"] = {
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
342570,
357932,
},
["Arco de energía"] = {
117919,
117944,
117945,
185144,
258220,
258226,
1214991,
1221483,
1221484,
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
330307,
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
260262,
260267,
1277548,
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
254389,
325798,
434747,
},
["Saqueado"] = {
118048,
118050,
118856,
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
472537,
472546,
472548,
472556,
472567,
472570,
472632,
472634,
472668,
474668,
474669,
474671,
474686,
1216449,
1216450,
1216451,
1216454,
1261577,
1261590,
1261643,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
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
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["Transformación: acechador invisible"] = {
118169,
143563,
228474,
271570,
334636,
334651,
336633,
414161,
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
335664,
337259,
337529,
339419,
353449,
361212,
466709,
466718,
466726,
472247,
1221144,
1233198,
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
["Abandonar"] = {
118266,
119069,
121971,
229898,
229921,
244753,
247473,
256159,
261941,
263068,
270440,
273179,
273197,
275686,
278882,
301903,
305283,
320849,
339678,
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
471000,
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
333841,
442914,
442917,
},
["Inversión: Escudo sifón"] = {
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
["Fuera de control -> Bosque de Jade (Alianza)"] = {
118396,
},
["Fuera de control -> Bosque de Jade (Horda)"] = {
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
186854,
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
["Explosión elemental: golpe crítico"] = {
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
["Invocar al sha del odio"] = {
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
255569,
275341,
383722,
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
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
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
265244,
268250,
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
},
["Fase 3"] = {
118716,
269803,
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
268492,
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
242471,
252438,
253932,
274102,
277189,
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
186471,
186472,
187121,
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
["Estampida de bueyes de carga"] = {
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
217781,
259239,
260807,
332832,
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
200397,
202197,
434518,
434528,
468994,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Patear"] = {
119506,
1293466,
1293469,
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
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Supervenda"] = {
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
152551,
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
386031,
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
181533,
277073,
365877,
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
386024,
386025,
418784,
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
["Dominar demonio"] = {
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
["Anular Dominar demonio"] = {
119904,
},
["Taoshi Force Stealth"] = {
119908,
},
["Acariciar con suavidad"] = {
119912,
},
["Ofrecer comida"] = {
119916,
256177,
261420,
},
["Empujoncito"] = {
119917,
203745,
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
["Transcendencia: Transferencia"] = {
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
262054,
263692,
272433,
272434,
274018,
297746,
297747,
308454,
308455,
308463,
374073,
374075,
393406,
393419,
393420,
393436,
393437,
393472,
407502,
407503,
408543,
408544,
409397,
409438,
409601,
450183,
456942,
1276317,
1276320,
1276323,
1276863,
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
1300803,
1303446,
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
245728,
371790,
420216,
420218,
420221,
427397,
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
154793,
154809,
211967,
228394,
228395,
228470,
255589,
307786,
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
1302519,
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
["Coger barril"] = {
120405,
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
1225869,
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
["¡Echadlos por la muralla!"] = {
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
338290,
338292,
338299,
338314,
338316,
340062,
344974,
381843,
386121,
386122,
},
["Desnudo y asustado"] = {
120669,
131852,
131853,
},
["Golpe implacable"] = {
120672,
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
260883,
260884,
260885,
260886,
264014,
277190,
277191,
277192,
277197,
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
318060,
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
451033,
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
["The Klaxxi Council: Begin Taxi"] = {
121637,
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
["Controlador de notificación de Toque de la muerte"] = {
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
150822,
183702,
193254,
208488,
263169,
264891,
272919,
284807,
286159,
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
1310453,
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
456112,
456113,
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
200647,
200662,
274061,
277524,
},
["Hoja de las Sombras para mano izquierda"] = {
121474,
},
["Bendición del orador del agua"] = {
121483,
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
307261,
430823,
1266682,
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
156128,
156129,
168129,
168148,
168384,
168385,
168390,
168511,
168514,
168515,
168537,
168539,
168540,
168541,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
172596,
172597,
173470,
173477,
173479,
175118,
175119,
175144,
175145,
176126,
176127,
176128,
176129,
176131,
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
["Coger barrica"] = {
121863,
},
["Coger jarra"] = {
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
348501,
348502,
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
},
["Corazón de caos"] = {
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
424077,
424195,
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
359626,
361332,
361416,
361468,
361647,
384419,
384438,
384457,
399076,
405326,
422072,
1246767,
1249576,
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
215996,
216715,
216831,
216908,
221296,
227380,
231421,
296086,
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
270720,
429937,
1222895,
1222896,
1238920,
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
["Niebla rejuvenecedora de Bo"] = {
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
["Agarrar barril"] = {
122297,
155438,
},
["Fei Li Guardian Aura"] = {
122298,
},
["Cancel Impaling Spear"] = {
122299,
},
["zzOldPsyfiend Visual"] = {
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
415821,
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
["Armadura para pierna de escamas de hierro"] = {
122386,
124128,
},
["Armadura para pierna Cuerosombrío"] = {
122387,
124129,
},
["Armadura para pierna Odiocrín"] = {
122388,
124127,
},
["Golpe de ámbar"] = {
122389,
},
["Shoot Crossbow"] = {
122391,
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
359951,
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
150742,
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
1243287,
},
["Haz de ámbar"] = {
122785,
128110,
},
["Pata rota"] = {
122786,
123500,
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
1235476,
1257704,
1302361,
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
292963,
299966,
302503,
303619,
341492,
404300,
404307,
404310,
450097,
1301354,
1320915,
1329781,
1329859,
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
["Parasitar poder"] = {
123050,
200010,
262484,
262485,
284621,
284622,
343727,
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
168509,
257325,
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
1239195,
1257125,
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
156872,
156898,
166004,
166252,
166390,
180742,
181034,
181108,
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
255520,
255959,
255964,
256023,
256169,
259345,
260484,
260558,
265627,
266503,
269923,
272579,
272922,
273311,
275035,
275474,
277759,
280397,
280399,
280558,
280603,
281453,
285941,
293061,
296353,
298035,
298547,
299798,
300040,
305013,
307942,
309487,
309489,
311923,
314097,
316589,
317287,
319907,
320043,
322361,
322524,
325150,
325659,
327680,
329901,
330337,
330993,
332844,
334055,
337950,
338188,
340487,
344212,
344364,
344365,
344515,
344623,
345051,
345587,
345746,
348942,
350727,
352333,
352910,
353042,
354110,
355163,
355800,
360348,
367900,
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
["Fuego creciente giratorio"] = {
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
440995,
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
161360,
185404,
186282,
186284,
194066,
199479,
199480,
199482,
200030,
202362,
210215,
235657,
236758,
269299,
361906,
361907,
361908,
427825,
469729,
1213284,
1225971,
1226643,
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
252331,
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
361282,
361442,
448718,
462126,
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
["Superpatada oscura"] = {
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
258889,
261714,
270005,
272820,
274949,
274986,
277199,
279000,
283005,
285311,
288000,
291540,
299986,
300211,
300242,
300642,
301726,
303392,
303951,
304064,
314357,
329889,
332196,
344334,
362317,
368956,
404188,
464506,
472742,
1278010,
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
},
["Niebla aterradora"] = {
123705,
123712,
123797,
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
["+1 de Té de maná"] = {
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
249278,
249822,
253684,
253685,
255341,
341929,
401466,
423155,
423275,
423276,
423289,
423290,
423291,
423292,
423293,
423295,
423296,
1262073,
1262092,
1266836,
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
["Corazón del Miedo"] = {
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
265566,
272272,
277530,
288518,
299212,
302221,
302223,
302232,
302236,
368032,
368034,
368048,
368060,
436271,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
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
["Aura de comprobación de Niebla rejuvenecedora de Bo"] = {
123888,
},
["Marcar aura de comprobación de Niebla rejuvenecedora de Bo"] = {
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
255363,
279777,
280093,
298707,
302648,
311190,
312451,
312461,
316844,
317008,
322350,
359936,
367764,
377990,
382067,
382069,
382072,
382073,
383139,
388568,
398499,
398842,
398862,
398965,
398989,
398990,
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
},
["Cosmetic - Kneel and Use"] = {
123964,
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
151051,
191450,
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
["+8 en pesca"] = {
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
["Defensor incondicional"] = {
124071,
395182,
},
["Soplo"] = {
124072,
171180,
171183,
259343,
259344,
263775,
269901,
271147,
272456,
278667,
278668,
377383,
450507,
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
["Armadura para pierna fortalecida"] = {
124116,
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["Armadura para pierna influenciada por el sha"] = {
124118,
124124,
},
["Armadura para pierna brutal"] = {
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
["+4 p. en desuello"] = {
124181,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["Invocar provisiones"] = {
124191,
279143,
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
303382,
303384,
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
["Guantes Escama Tormentosa"] = {
124582,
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
["Bollo de judías rojas"] = {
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
473444,
473559,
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
["+4 p. de habilidad en minería."] = {
124349,
},
["+3 p. en minería, desuello y herboristería."] = {
124351,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["+4 p. en herboristería"] = {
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
193866,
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
["Leotardos de pellejo de niebla"] = {
124575,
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
["Guantes de lord Cuervo"] = {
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
["Cachorro de quilen de la suerte"] = {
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
276887,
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
204504,
204506,
260477,
266008,
269781,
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
1217344,
1235245,
},
["Veneno imbuido"] = {
124833,
1294756,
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
["Superexplosión de chi"] = {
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
312622,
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
307028,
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
333952,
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
278322,
400439,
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
["Superbrebaje"] = {
125194,
125287,
356133,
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
["Nube de Vacío"] = {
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
276903,
276904,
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
154569,
154570,
154576,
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
300525,
300547,
300560,
303221,
316690,
324127,
324129,
324147,
324150,
354572,
372486,
472555,
472576,
472578,
},
["Recuperación"] = {
125367,
125368,
163947,
168178,
168179,
168180,
174798,
176598,
220971,
220972,
220973,
298674,
338026,
474222,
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
441790,
442084,
448537,
451328,
1237195,
1237199,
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
459679,
459683,
459685,
468129,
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
["Coger lirio de marisma"] = {
125479,
},
["Tajo abrasador"] = {
125480,
173828,
173829,
173830,
246444,
},
["Tejido de luz"] = {
125487,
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
189742,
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
374763,
383363,
384752,
404191,
1232705,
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
126655,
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
279189,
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
276901,
304167,
385315,
385711,
385716,
385719,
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
182000,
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
276882,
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
259500,
373051,
1250937,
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
["Liberar al sha del odio"] = {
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
404896,
404897,
404910,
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
272432,
403573,
403612,
403734,
403787,
1239831,
1269682,
},
["Activar artefacto"] = {
126022,
},
["Apagado"] = {
126025,
264334,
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
147117,
383725,
383867,
401573,
1217794,
1217801,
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
267637,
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
},
["Abalanzamiento aplastante"] = {
126107,
126108,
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
212333,
212335,
320007,
320019,
320465,
1250379,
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
238144,
242834,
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
197828,
240288,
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
["Cerveza vudú"] = {
126331,
127638,
127639,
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
259065,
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
194325,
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
["Campeón tushui"] = {
126434,
},
["Campeón huojin"] = {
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
378901,
378906,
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
},
["Theramore Embers Bunny Visual"] = {
126488,
},
["Item - Attack Crits Proc Agi"] = {
126490,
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
["Cohete de kiparium empobrecido"] = {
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
["Item - Proc Bonus Amor"] = {
126534,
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
296255,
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
405677,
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
["Item - Heals Proc Spirit"] = {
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
435564,
435572,
435583,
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
258945,
270479,
272699,
277201,
377335,
438618,
1249712,
1250640,
1256518,
1268707,
1268804,
1300393,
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
["Forma del Vacío"] = {
126733,
126738,
185916,
194249,
218413,
227386,
228260,
228264,
250844,
284508,
1223398,
1235796,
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
["En guardia"] = {
126741,
1238644,
1238656,
},
["Explosión de veneno"] = {
126742,
131979,
146606,
216510,
224459,
396475,
1286873,
1308947,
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
245524,
257795,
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
255671,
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
235891,
235946,
357160,
},
["Campo de atenuación"] = {
126816,
407428,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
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
226794,
226796,
233229,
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
["Abrir bolsa de judías rojas"] = {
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
305690,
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
},
["Teleport Out Of Pool"] = {
127160,
},
["Dragón nimbo carmesí célico"] = {
127161,
},
["Dragón nimbo dorado célico"] = {
127164,
},
["Yu'lei, Hija del Jade"] = {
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
["Memoria de don Mamporro"] = {
127196,
127205,
127206,
127207,
129571,
},
["Yak de montar negro"] = {
127209,
},
["Yak de expedición modesto"] = {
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
337412,
337465,
337467,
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
1263355,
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
378081,
448898,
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
1277043,
1277045,
1277049,
},
["Detonador de cadáver"] = {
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
377387,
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
262377,
262391,
279825,
311530,
311531,
311533,
311534,
311535,
311570,
463733,
463734,
463738,
471434,
471437,
1215356,
1215357,
1217689,
1219526,
1219528,
1219538,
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
220147,
298295,
298297,
},
["Patada en la espinilla"] = {
127434,
332394,
1217311,
},
["Sigiloso"] = {
127438,
128434,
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
346530,
348744,
356957,
356958,
},
["Invocar a Martar"] = {
127464,
},
["Congelación total"] = {
127465,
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
199951,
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
245008,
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
325070,
325374,
325601,
325612,
325613,
1240533,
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
["Aura de taumaturgo"] = {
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
381357,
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
["Coger el truquillo"] = {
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
270451,
276876,
278935,
1257920,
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
["Renombrar señor del Vacío"] = {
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
250453,
277310,
277311,
289585,
289586,
375685,
389113,
389117,
389133,
397639,
397641,
397643,
408995,
408996,
418119,
433216,
435018,
435020,
435021,
435022,
435023,
435024,
435025,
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
180933,
192257,
246863,
248962,
264172,
266079,
266164,
267574,
267579,
309865,
309866,
309869,
316309,
317530,
320328,
328848,
328856,
361396,
361869,
363264,
385912,
400132,
408488,
409293,
409304,
411370,
430018,
432976,
438881,
438888,
441618,
441625,
441631,
445995,
446000,
446006,
450670,
450671,
450672,
451160,
456174,
460183,
460351,
472853,
473527,
1217739,
1217808,
1217810,
1217816,
1224086,
1224089,
1224090,
1224094,
1224300,
1224302,
1224389,
1224390,
1224391,
1224392,
1227759,
1229316,
1229318,
1229319,
1229320,
1229321,
1251138,
1251795,
1290760,
1290787,
1297305,
1298777,
1304972,
1304974,
1304977,
1306828,
1309060,
1309063,
1309066,
1309068,
1310313,
1310323,
1310742,
1314074,
1315876,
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
1227341,
1227342,
1303831,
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
165253,
239387,
239397,
272333,
1239523,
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
["Invocar sha pequeño"] = {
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
["Máxima potencia"] = {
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
335962,
},
["Terror paralizador"] = {
128297,
},
["Brebaje de Jin Barril Caliente"] = {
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
},
["Firework Cosmetic 3"] = {
128314,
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
["Alcanzar el Vacío"] = {
128339,
128340,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Energía del Vacío"] = {
128343,
186072,
267255,
267260,
283173,
283174,
283179,
285973,
285980,
285982,
286314,
301643,
301644,
432225,
432226,
1225836,
1233771,
1233813,
1233998,
1234957,
1235498,
1235514,
1236143,
1236147,
1236149,
1238130,
1238150,
1238151,
1239478,
1239495,
1241895,
1241896,
1242124,
1242126,
1247040,
1253784,
1257097,
1259839,
1259840,
1260263,
1260725,
1261319,
1276169,
1281901,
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
299745,
304224,
314217,
410496,
412479,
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
368402,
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
186386,
208120,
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
267930,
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
["Fuera de control -> Valle de los Cuatro Vientos (Horda)"] = {
128792,
},
["Zorrocóptero"] = {
128793,
},
["Fuera de control -> Valle de los Cuatro Vientos (Alianza)"] = {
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
304304,
473457,
473567,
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
["Carga de brebaje de piel de hierro"] = {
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
149482,
149483,
162318,
163283,
166547,
170053,
174856,
179380,
190004,
193665,
200011,
203258,
214671,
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
320333,
324518,
324601,
324706,
326219,
326254,
328590,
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
1287986,
1293601,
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
412455,
412457,
412461,
412462,
412465,
},
["Picotazo"] = {
129081,
129083,
429803,
1243939,
1244958,
1250996,
1264402,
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
279191,
1303337,
1303342,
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
["Lightning Storm Visual"] = {
129326,
138192,
138193,
138194,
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
1238901,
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
151012,
151014,
151015,
168083,
183791,
253523,
267412,
355806,
365870,
365907,
404472,
407011,
407733,
412117,
434252,
1214754,
1230087,
1230089,
1230091,
1230144,
1231195,
1242095,
1242096,
1242097,
1242822,
1249206,
1331716,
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
272105,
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
214064,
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
["Purge All Debuffs"] = {
130286,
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
293054,
298528,
313622,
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
["Corriente de Hojas"] = {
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
416556,
416728,
417243,
466574,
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
253768,
253810,
309369,
320961,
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
["+10 p. de cocina de Pandaria"] = {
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
274338,
276291,
286505,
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
["Aura de Vacío"] = {
130397,
163535,
174857,
427555,
451695,
463270,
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
367512,
367572,
371446,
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
["Fuerza excepcional (en escala)"] = {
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
1243486,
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
314411,
322816,
322817,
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
468561,
1245888,
1250968,
1263528,
1269902,
1270528,
1270529,
1332069,
1332070,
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
["Tentáculos del Vacío"] = {
131037,
131038,
131039,
189421,
245049,
251285,
277595,
369063,
1269866,
1269878,
},
["Permanent Feign Death (Blood Pool and Flies)"] = {
131041,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
