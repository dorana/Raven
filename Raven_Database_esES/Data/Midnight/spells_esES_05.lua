local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Adivinación"] = {
77375,
86382,
154873,
292082,
300172,
300335,
1227628,
},
["Erunak Vision Teleport"] = {
77376,
},
["Erunak Vision Teleport Return"] = {
77377,
},
["Erunak Vision Aura 01"] = {
77378,
},
["Cuchillo de piedra"] = {
77380,
},
["Transferir alma"] = {
77382,
},
["Defend the Drill: Oil Drilling Rig Visual/Sound Aura Master"] = {
77383,
},
["Plataforma petrolífera cercana"] = {
77384,
},
["Defend the Drill: Summon Galak Mauler"] = {
77385,
},
["Defend the Drill: Summon Galak Stormer"] = {
77386,
},
["Defend the Drill: Summon Galak Wrangler"] = {
77387,
},
["Aturdimiento de demonio Loramus"] = {
77388,
},
["Lanzar piedra"] = {
77389,
163085,
185980,
282893,
369055,
394948,
450180,
1214711,
},
["Establecer plataforma petrolífera"] = {
77390,
},
["Tiempo restante para bombear"] = {
77391,
},
["Huevo resplandeciente"] = {
77392,
},
["Lanzador personal ultraseguro"] = {
77393,
},
["Una oración por Aviana"] = {
77394,
},
["Rastro de calor"] = {
77395,
},
["Rescue Injured Soldier Credit"] = {
77398,
},
["Defend the Drill: Big Gusher"] = {
77401,
},
["Ver el huevo de aviana en el santuario"] = {
77402,
},
["Ver a Aviana en el santuario"] = {
77403,
},
["Paracaídas gnómico DMT"] = {
77404,
77436,
},
["Loramus' Demise"] = {
77406,
},
["Quest Credit: Leave No Man Behind"] = {
77408,
},
["No dejes atrás a nadie"] = {
77412,
},
["Scoop Sand"] = {
77414,
},
["Lanzar porquería"] = {
77415,
1243267,
},
["Colocación de carga de dinamita"] = {
77416,
},
["Recogiendo granito carbonizado"] = {
77420,
},
["See Pollard P2"] = {
77421,
},
["See Pollard Q2"] = {
77423,
},
["¡Prepararse para el lanzamiento!"] = {
77424,
},
["Invocar esbirro ardiente"] = {
77426,
},
["Invocar a Erunak en Brumadensa"] = {
77429,
},
["Summon Moanah at Deepmist"] = {
77430,
},
["Force Cast Deploy-a-tron"] = {
77431,
},
["Summon Rendel at Deepmist"] = {
77432,
},
["Spelunking Completion"] = {
77433,
},
["Go Blow that Horn: Whrrrl's Lightning"] = {
77435,
},
["Protocolo de destrucción"] = {
77437,
},
["Rendel Force Player Summon Totem"] = {
77439,
},
["Invocar tótem"] = {
77440,
118293,
118294,
118295,
118296,
374057,
375065,
},
["Strip See Invis"] = {
77444,
103108,
129615,
147215,
},
["See Deepmist Grotto Q3"] = {
77445,
},
["Player Cast See Invis Q3 - ALLIANCE"] = {
77446,
},
["Summon Pollard at Deepmist"] = {
77447,
},
["Player Cast Pollard Summon"] = {
77448,
},
["Sobrecarga de Ráfaga de lava"] = {
77451,
285466,
290424,
290427,
},
["Deshonra de Sargeras"] = {
77452,
77469,
},
["Invocar tramposo ilusorio"] = {
77453,
},
["Rockpool Rope Beam Tigger"] = {
77454,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Rockpool Ropes"] = {
77456,
},
["Luces deslumbrantes"] = {
77457,
196810,
},
["Missile State"] = {
77463,
},
["Deshonrado"] = {
77468,
},
["Ráfaga de Vacío"] = {
77475,
153320,
170111,
186128,
186129,
186130,
186914,
280056,
294638,
294639,
294640,
315919,
317695,
318525,
318532,
1227052,
1233814,
1239828,
1239829,
1245798,
1252952,
1252953,
1269172,
1269173,
1269183,
1270066,
},
["Invocar cajón de la Playa de Sangre"] = {
77476,
},
["Invocar renacuajo Pozarroca"] = {
77480,
},
["Invocar múrloc Pozarroca"] = {
77481,
},
["Maestría: Eco de Luz"] = {
77485,
},
["Maestría: Locura"] = {
77486,
},
["Eco de Luz"] = {
77489,
1242991,
1243021,
1243022,
1245974,
1252844,
1252850,
1252851,
1252854,
1252855,
1252899,
1252907,
1256319,
1256320,
},
["Aura de Nordu ardiente"] = {
77490,
},
["Maestría: Garras tajantes"] = {
77493,
},
["Maestría: Armonía"] = {
77495,
},
["Aliento de Al'Akir"] = {
77496,
77497,
77498,
},
["Gnaws Death Anim Aura"] = {
77499,
},
["Ojos petrificantes"] = {
77503,
},
["Aura de amenaza de Grundig"] = {
77506,
77507,
},
["Añadir huevo"] = {
77509,
},
["Añadir anca de carnero"] = {
77510,
},
["Añadir queso"] = {
77511,
},
["El CRUJIDO"] = {
77512,
},
["Maestría: Escudo de sangre"] = {
77513,
},
["Maestría: Corazón congelado"] = {
77514,
},
["Maestría: Hoja terrorífica"] = {
77515,
1250728,
},
["Toxina de temeridad"] = {
77517,
},
["See Hamuul at Shrine of Malorne"] = {
77519,
},
["See Hamuul at Grove of Aessina"] = {
77520,
},
["Force Reaction: Grimtotem Friendly"] = {
77521,
},
["Bloodwash Crate Visual"] = {
77523,
},
["Transformación: león (guerrero)"] = {
77524,
},
["Transformación: maestro"] = {
77525,
},
["Lanzar cajón de armas de la Alianza"] = {
77526,
},
["¡Fervor renovado!"] = {
77527,
77528,
},
["Tótem Siniestro ardiente"] = {
77529,
},
["Soltar cofre de general de la Horda"] = {
77530,
},
["Tribuna del Campamento Aparaje"] = {
77532,
},
["Escudo de sangre"] = {
77535,
179364,
259620,
262190,
262211,
263217,
265139,
266230,
276540,
277999,
292345,
},
["False Idols: Idol to Bunny"] = {
77542,
},
["The Future of the Rockpool: Quest Launch"] = {
77549,
},
["Aura del Mar Adusto"] = {
77551,
},
["Invocar trueno encadenado"] = {
77553,
},
["Nespirah Channel Beam"] = {
77554,
},
["Atado"] = {
77555,
79724,
167469,
171967,
181555,
193585,
214139,
248932,
250699,
254203,
254963,
256441,
262096,
268975,
274603,
275757,
275758,
284671,
305504,
317763,
327797,
372280,
429628,
1226278,
1239006,
1249333,
1312429,
1312464,
1312486,
1312488,
},
["Golpe de sangre"] = {
77558,
87359,
175105,
186729,
240936,
240937,
240939,
262750,
},
["Llameante"] = {
77559,
},
["Abandoned Bloodwash Crate Kill Credit"] = {
77563,
},
["Forcecast Summon Battlemaiden, Vision 2"] = {
77566,
},
["Marca de los Magram"] = {
77567,
},
["Liberar aberraciones"] = {
77569,
92703,
92704,
},
["Ritual de sangre"] = {
77573,
80761,
136374,
136376,
158078,
158079,
159722,
159724,
164870,
165663,
180486,
187299,
187395,
187410,
202013,
215070,
215073,
215075,
215079,
215083,
215119,
248300,
253221,
254014,
254956,
261922,
265031,
268264,
268265,
274466,
277813,
277814,
279011,
279012,
279886,
},
["Invocar vehículo flotante"] = {
77574,
},
["Aliento de piedra"] = {
77576,
93559,
96127,
96134,
156844,
156845,
156852,
163816,
173180,
173181,
174615,
174617,
254843,
270408,
330453,
346866,
374192,
},
["Invocar a Aessina"] = {
77577,
},
["Save the Sentinel: Captured Feralas Sentinel's Anim & Invis"] = {
77578,
},
["The Brave and the Bold: Captured Freewind Brave's Anim & Invis"] = {
77579,
},
["Ritual del amuleto"] = {
77581,
},
["Save the Sentinel: Captured Feralas Sentinel On Interact"] = {
77583,
},
["The Brave and the Bold: Captured Freewind Brave On Interact"] = {
77584,
},
["Sobrecargar bomba"] = {
77585,
},
["Explosión de petróleo"] = {
77586,
77587,
77588,
},
["Return Player to Second Vision Point"] = {
77590,
},
["Void Infusion Visual"] = {
77591,
77592,
},
["¡Revitalizado!"] = {
77593,
},
["Force Player to Summon Aessina"] = {
77594,
},
["Force Player to Summon Float Bunny"] = {
77595,
},
["Lágrimas de Cenarius"] = {
77597,
},
["Remove Hyjal Burning Phase"] = {
77598,
},
["Taxi to Thal'darah Overlook Validate"] = {
77599,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Baba debilitadora"] = {
77602,
77615,
77948,
92910,
},
["Desarraigar retoños"] = {
77603,
77604,
},
["Simulación oscura"] = {
77606,
77608,
77616,
94984,
},
["Portal de caos"] = {
77607,
},
["Fragor resonador"] = {
77611,
77709,
78168,
},
["Modulación"] = {
77612,
},
["Anhelo ardiente"] = {
77617,
77625,
},
["Invocar cangrejo Buscaprofundo"] = {
77621,
},
["Descarga de represión"] = {
77626,
},
["Invocar esbirro ígneo"] = {
77627,
},
["Rescatar a druida joven"] = {
77628,
},
["Dejar a druida joven"] = {
77629,
},
["Comandante del hipogrifo de Thal'darah"] = {
77630,
},
["Silbato de hipogrifo de Thal'darah"] = {
77631,
},
["Invocar a Duarn"] = {
77632,
},
["Fathom-Lord Zin'jatar Credit"] = {
77633,
},
["Overseer Idra'kess Credit"] = {
77634,
},
["Lady Sira'kess Credit"] = {
77635,
},
["Nuke"] = {
77636,
78187,
84321,
103119,
133259,
},
["Humo nuclear"] = {
77637,
},
["Invocar hipogrifo de Thal'darah"] = {
77638,
},
["Marca de ejecución Kvaldir"] = {
77641,
},
["Estandarte del Martillo Crepuscular"] = {
77642,
},
["Fuego Crepuscular"] = {
77643,
},
["Ping Bunny"] = {
77644,
122816,
407668,
429526,
},
["Sangrevil"] = {
77645,
80174,
245114,
431146,
},
["Imbuido de vileza"] = {
77647,
84325,
168772,
186204,
190145,
206980,
217905,
217908,
217912,
230294,
233482,
233994,
233995,
234402,
237733,
240368,
240909,
241181,
242973,
1214966,
1290882,
},
["Montar hipogrifo de Thal'darah"] = {
77648,
},
["Green Braid Channel (Duarn)"] = {
77651,
},
["Ejecución"] = {
77654,
83519,
85584,
85685,
85944,
98594,
98959,
98960,
150826,
150833,
150834,
202361,
202364,
205233,
371072,
1283606,
},
["Eyectar bomba"] = {
77660,
},
["Entrada de La tercera puerta de llamas"] = {
77662,
},
["Lanzar cuerda"] = {
77664,
398591,
},
["Phase Shift 5: Ruins of Vashj'ir"] = {
77665,
},
["Remolino de fuego"] = {
77666,
77670,
361451,
362178,
397207,
397208,
397714,
397715,
397716,
397717,
421469,
421470,
427343,
427344,
427348,
428999,
431777,
432746,
432748,
432750,
443931,
443935,
443936,
443937,
},
["Piedra de aliento"] = {
77671,
},
["Impulso de sónar"] = {
77672,
77675,
92526,
92530,
147976,
147979,
},
["Sonar Pulse Summon"] = {
77673,
},
["Sonar Pulse Periodic Trigger"] = {
77674,
},
["Ready Thrown w/ Javelin"] = {
77677,
},
["Encarcelarse"] = {
77678,
},
["Explosión agostadora"] = {
77679,
294292,
294548,
294550,
355736,
355737,
355738,
371786,
381292,
383347,
388371,
412560,
419248,
},
["Summon Imprisoned Soldier 000"] = {
77680,
},
["Force Player Summon Imprisoned Soldier 000"] = {
77681,
},
["Despojar cangrejo Buscaprofundo"] = {
77684,
},
["Force Player Summon Imprisoned Soldier 001"] = {
77685,
},
["Summon Imprisoned Soldier 001"] = {
77686,
},
["Force Player Summon Imprisoned Soldier 002"] = {
77687,
},
["Summon Imprisoned Soldier 002"] = {
77688,
},
["Vómito de lava"] = {
77689,
77690,
77839,
99335,
99336,
99868,
153494,
153498,
153513,
175259,
213778,
},
["Dummy Spacer Aura - 0.5 Second"] = {
77691,
},
["Force Player Summon Imprisoned Soldier 003"] = {
77696,
},
["Summon Imprisoned Soldier 003"] = {
77697,
},
["Ráfaga de magma"] = {
77703,
152598,
382563,
382564,
390974,
392125,
392126,
403578,
403579,
403583,
1228152,
1254719,
},
["Summon Imprisoned Soldier 004"] = {
77704,
},
["Force Player Summon Imprisoned Soldier 004"] = {
77705,
},
["Rescue Balloon Aura"] = {
77706,
},
["Aura sangrienta roja"] = {
77707,
},
["Force Player Summon Imprisoned Soldier 005"] = {
77708,
},
["Summon Imprisoned Soldier 005"] = {
77710,
},
["Summon Imprisoned Soldier 006"] = {
77713,
},
["Force Player Summon Imprisoned Soldier 006"] = {
77714,
},
["Vértigo"] = {
77717,
173586,
},
["Invocar emboscador Idra'kess"] = {
77719,
},
["Tejer sombras"] = {
77721,
90673,
90674,
90678,
186686,
},
["Látigo de Vacío"] = {
77722,
},
["Summon Imprisoned Soldier 007"] = {
77723,
},
["Force Player Summon Imprisoned Soldier 007"] = {
77724,
},
["Invocar hijo de Tortolla"] = {
77725,
},
["Summon Imprisoned Soldier 008"] = {
77726,
},
["Force Player Summon Imprisoned Soldier 008"] = {
77727,
},
["Summon Imprisoned Soldier 009"] = {
77728,
},
["Force Player to Summon Child of Tortolla"] = {
77729,
},
["Force Player Summon Imprisoned Soldier 009"] = {
77730,
},
["Gota de agua"] = {
77731,
},
["Summon Imprisoned Soldier 010"] = {
77732,
},
["Force Player Summon Imprisoned Soldier 010"] = {
77733,
},
["Summon Imprisoned Soldier 011"] = {
77734,
},
["Force Player Summon Imprisoned Soldier 011"] = {
77735,
},
["¡Poder tortuga!"] = {
77736,
},
["Summon Imprisoned Soldier 012"] = {
77737,
},
["Force Player Summon Imprisoned Soldier 012"] = {
77738,
},
["Summon Imprisoned Soldier 013"] = {
77739,
},
["Force Player Summon Imprisoned Soldier 013"] = {
77740,
},
["Centella de rescate"] = {
77741,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Summon Idra'kess Ambusher - 50% Hit"] = {
77750,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Force Player to Examine Nemesis Crystal"] = {
77754,
},
["Oleada de lava"] = {
77756,
77762,
100549,
148204,
174928,
449556,
},
["Perforador Plataarena"] = {
77759,
},
["Escalofrío cortante"] = {
77760,
77763,
207072,
373678,
373679,
373681,
},
["Rugido de estampida"] = {
77761,
77764,
106898,
259168,
441493,
441497,
441498,
},
["Caparazón de Tortolla"] = {
77770,
77775,
},
["Invocar lanzagujas darnassiano"] = {
77771,
77772,
},
["Sigilo de asaltante Peloescarcha"] = {
77780,
},
["Llamas sónicas"] = {
77782,
78864,
78945,
},
["Casi feroz"] = {
77783,
},
["Immortal Coil Quest Invisibility Detection 1"] = {
77784,
},
["Remove Turtle Aura"] = {
77785,
},
["Llamas acuciantes"] = {
77786,
100505,
100506,
126033,
134394,
134395,
134396,
134981,
134982,
358013,
358017,
358018,
358042,
358070,
},
["Aliento asolador"] = {
77788,
77791,
346612,
},
["Fuego de pantano"] = {
77789,
},
["Immmortal Coil See Invisibility Erunak"] = {
77790,
},
["Amberstill Defense Credit"] = {
77792,
},
["Salida de La tercera puerta de llamas"] = {
77802,
},
["Forcecast: Summon Deepseeker Crab"] = {
77804,
},
["Collera de mastín"] = {
77807,
},
["Cadenas de mastín"] = {
77809,
},
["Plaf de huevo"] = {
77810,
},
["Second Flamegate Exit"] = {
77815,
},
["Dar runa de retorno"] = {
77819,
},
["Runa de retorno"] = {
77820,
},
["Buscar un artefacto"] = {
77821,
},
["Ver guerreros sumidos"] = {
77822,
},
["Ver soldados sumidos"] = {
77823,
},
["Generic Quest Invisibility D 2.0"] = {
77824,
},
["Aliento de Pirosombra"] = {
77826,
213607,
213608,
216006,
405829,
405830,
406368,
406369,
},
["Cue Fandral to Despawn"] = {
77828,
},
["Dormir trogg"] = {
77831,
},
["Forcecast Summon Idra'kess Ambusher - Master"] = {
77834,
},
["Horde Pay It Forward See Inv"] = {
77835,
},
["Horde Quest Invisibility Detection 2"] = {
77837,
},
["Esfera impenetrable"] = {
77841,
},
["Resolución incumplida"] = {
77843,
},
["Invocar vagón Krom'gar"] = {
77847,
},
["Subir en vagón Krom'gar"] = {
77848,
},
["General Trigger 1 to Vehicle"] = {
77849,
128871,
},
["Bruto Krom'gar"] = {
77851,
},
["See Quest Invis 4, Quest"] = {
77852,
77860,
},
["Quest Complete: 25945"] = {
77853,
},
["Cosmetic - Dark Channeling (State Effect, Non-Channeled)"] = {
77854,
},
["Cosmetic - Arcane Channeling (State Effect, Non-Channeled)"] = {
77855,
},
["Those Aren't Masks: Create Merciless Head"] = {
77856,
},
["Transformación de Nazgrim"] = {
77857,
},
["Immortal Coil Invis Swap 2-3"] = {
77858,
},
["Immortal Coil Quest Invisibility Detection 3"] = {
77859,
},
["See Quest Invis 5"] = {
77861,
85339,
88234,
90342,
90528,
90747,
91952,
92358,
92550,
94445,
95477,
97745,
98540,
102393,
102873,
104083,
104567,
106196,
108914,
109303,
110477,
114897,
127435,
},
["Cancel See Invis Jorlan"] = {
77862,
},
["Generic Quest Invisibility \"5,\" Dungeon Set 2.0"] = {
77863,
},
["Enter Fight Phase Aura HORDE"] = {
77864,
},
["Summon Nazgrim [P-7]"] = {
77865,
},
["Summon Erunak [P-7]"] = {
77866,
},
["Summon Warrior1 [P-7]"] = {
77867,
},
["Summon Warrior 2 [P-7]"] = {
77868,
},
["Summon Warrior 3 [P-7]"] = {
77869,
},
["Summon Warrior 4 [P-7]"] = {
77870,
},
["Summon Warrior 5 [P-7]"] = {
77871,
},
["Phase 8 Aura - Immortal Coil and Legion's Fate"] = {
77872,
},
["Phase 7 Aura - Immortal Coil and Legion's Fate"] = {
77873,
},
["Immortal Coil Invis Self"] = {
77874,
},
["Nazgrim Ping Companions"] = {
77875,
},
["Nazgrim Tag Naga"] = {
77877,
},
["Summon Naga 01"] = {
77879,
},
["Summon Nespirah Abscess (East)"] = {
77880,
},
["Invocar explorador de Azsh'ir"] = {
77882,
},
["Nazgrim Ping Companions 01"] = {
77883,
},
["Corriente de agua"] = {
77885,
131948,
131950,
},
["Summon Nespirah Abscess (North)"] = {
77886,
},
["Summon Nespirah Abscess (Northeast)"] = {
77887,
},
["Summon Nespirah Abscess (Northwest)"] = {
77888,
},
["Summon Nespirah Abscess (South)"] = {
77890,
},
["Summon Nespirah Abscess (Southeast)"] = {
77891,
},
["Summon Nespirah Abscess (Southwest)"] = {
77892,
},
["Summon Nespirah Abscess (West)"] = {
77893,
},
["Aliento de Azshara"] = {
77894,
},
["Bubble and Abscess Summon - Master"] = {
77895,
},
["Remove Impenetrable Sphere Stack"] = {
77897,
},
["Remove Impenetrable Sphere Stack - Forcecast"] = {
77899,
},
["Transfer Phase 7-8"] = {
77903,
},
["Spike Visual"] = {
77904,
83480,
},
["Invocar tumba congelada"] = {
77906,
},
["Autoempalarse"] = {
77907,
},
["Freeze Anim (Ready 1H)"] = {
77910,
},
["Red Radiation (Small)"] = {
77911,
},
["Remedio"] = {
77912,
},
["Impulsar gancho"] = {
77913,
},
["See Quest Invis 6"] = {
77914,
85817,
90436,
90726,
92275,
94703,
97746,
98541,
102395,
102874,
104134,
105005,
114455,
127436,
132667,
},
["Summon Escape Seahorse (Horde)"] = {
77915,
},
["Selector de caldera"] = {
77916,
},
["Lanzar gancho"] = {
77917,
77941,
182725,
184306,
187766,
},
["Tormenta de relámpagos"] = {
77918,
79047,
81562,
105465,
105467,
118003,
118004,
118005,
118007,
118008,
118040,
118053,
118054,
118055,
118064,
118077,
120562,
136192,
137260,
137261,
137283,
137313,
137966,
138187,
138234,
138299,
139982,
140549,
140551,
140553,
140554,
140555,
140560,
140774,
140775,
140808,
140811,
163724,
205467,
205475,
205476,
205520,
213079,
213087,
213088,
213093,
238620,
240171,
240173,
240176,
245137,
276258,
276260,
276262,
302722,
302733,
302734,
302736,
307308,
307311,
308176,
372136,
372138,
372144,
376182,
377760,
377762,
382173,
382174,
392486,
392488,
392572,
396986,
404707,
404708,
404709,
404710,
404712,
404715,
447926,
447927,
447929,
447930,
1296942,
},
["Summon Escape Seahorse (Alliance)"] = {
77920,
},
["Filogolpe"] = {
77921,
},
["See Quest Invis 5, D Set 2.0"] = {
77923,
78042,
},
["Lanzar botella roja"] = {
77925,
77928,
},
["Summon Escape Seahorse (Master)"] = {
77927,
},
["Visual de cadena"] = {
77929,
77940,
79025,
79026,
79573,
85851,
178080,
},
["Phase Shift 6: Ruins of Vashj'ir"] = {
77930,
},
["Phase Shift 7: Ruins of Vashj'ir"] = {
77931,
},
["Lanzar botella azul"] = {
77932,
77934,
},
["Confalón de la Alianza"] = {
77935,
},
["Invocar a Erunak (Nespirah)"] = {
77936,
},
["Lanzar botella verde"] = {
77937,
77938,
},
["Forcecast Summon Erunak (Nespirah)"] = {
77945,
},
["Generic Quest Invisibility \"6,\" Shaman Spirit"] = {
77947,
},
["Confalón de la Horda"] = {
77951,
},
["Forcecast Summon Duarn/Erunak"] = {
77958,
},
["Invocar cangrejo Buscaprofundo II"] = {
77959,
},
["Sebordisco"] = {
77962,
},
["Searing Flame Missile Effect"] = {
77967,
},
["Parásito de lava"] = {
77969,
78019,
78020,
78936,
},
["Arma una mina terrestre."] = {
77976,
},
["\"Mataelfos\""] = {
77979,
},
["Temporary Player Invisibility"] = {
77980,
},
["Cancel Temp Invis"] = {
77981,
},
["[DND]Play"] = {
77984,
},
["Put It On: Teleport - Alliance"] = {
77986,
},
["Catalizador de crecimiento"] = {
77987,
},
["Put It On: Summon Merciless One in Control of You"] = {
77988,
},
["Aura de artefacto"] = {
77989,
},
["Liberar todos los esbirros"] = {
77991,
},
["Golpe de conmoción"] = {
77993,
},
["Put It On: Merciless One Controlled You's Mirror Image Aura"] = {
77996,
},
["Creator Summon Erunak Rescue P8"] = {
77997,
},
["[DND] Play"] = {
77999,
78000,
78001,
78002,
78003,
},
["El Despiadado"] = {
78004,
265006,
},
["Summon Erunak Rescue P8"] = {
78005,
},
["Summon Thunk Rescue P8"] = {
78007,
},
["Put It On: Summon Merciless One Controlled You"] = {
78008,
},
["Summon Rendel Rescue P8"] = {
78009,
},
["Paquete de Fiasco"] = {
78012,
},
["Llama rugidora"] = {
78018,
78023,
78272,
78540,
78545,
78554,
78555,
78970,
78971,
78995,
78998,
294865,
294867,
294869,
},
["Put It On: Summon Engineer Hexascrub"] = {
78021,
},
["Put It On: Summon Fiasco Sizzlegrin"] = {
78022,
},
["Roaring Flame Visual"] = {
78024,
},
["Dun Morogh - Unlearned Flight to Ironforge Airfield"] = {
78025,
},
["Sonic Fireball Trigger"] = {
78030,
},
["Force Cast Begin Flight to Airfield"] = {
78035,
},
["See Gurrok P1"] = {
78036,
},
["Cosmetic - Strangulate State"] = {
78037,
},
["See Quest Invis 4 (Quest)"] = {
78041,
},
["See Quest Invis 6, Shaman Spirit"] = {
78044,
},
["See Gurrok Q1"] = {
78045,
},
["Cebo"] = {
78047,
81945,
321826,
},
["Summon Tamed Bombing Ray Horde"] = {
78051,
},
["Despejar lentes focales infrarrojas"] = {
78052,
},
["Forcecast Ruins Assault Horde"] = {
78053,
},
["Sargento Krom'gar"] = {
78054,
},
["See Quest Invis 7, Brew of the Month"] = {
78055,
},
["Generic Quest Invisibility \"7,\"  Brew of the Month"] = {
78056,
},
["Spelunking Completion - HORDE"] = {
78063,
},
["Summon Moanah at Deepmist - HORDE"] = {
78065,
},
["Player Cast Gurrok Summon"] = {
78067,
},
["Summon Gurrok at Deepmist"] = {
78070,
},
["Aliento sónico"] = {
78075,
78098,
78100,
},
["Strip See Invis Gurrok"] = {
78076,
},
["Summon Rendel at Deepmist HORDE"] = {
78077,
},
["See Pollard Q4"] = {
78078,
},
["See Gurrok D2"] = {
78079,
},
["Player Cast See Invis Q3 - HORDE"] = {
78080,
},
["Completar la misión diaria de La Batalla por Gilneas"] = {
78081,
78082,
},
["Put It On: Summon Jorlan Trueblade"] = {
78083,
},
["Put It On: Summon Bloodguard Toldrek"] = {
78084,
},
["Put It On: Summon Lieutenant \"Foxy\" Topper"] = {
78085,
},
["Put It On: Summon Sergeant Gertrude"] = {
78086,
},
["Cosmetic - Cower (Upper Body) Anim Kit"] = {
78087,
160138,
217783,
},
["Sonic Breath Summon"] = {
78091,
},
["Rastrear"] = {
78092,
99826,
178842,
324610,
375338,
397741,
404923,
406605,
423477,
},
["Chorros de magma"] = {
78094,
78095,
78124,
78194,
93018,
93022,
125394,
133608,
},
["Infección parasitaria"] = {
78097,
78941,
},
["Red Streaks Firework (Do Not Log)"] = {
78102,
},
["Yellow Rose Firework (Do Not Log)"] = {
78103,
},
["Blue Firework (Do Not Log)"] = {
78104,
},
["Green Firework (Do Not Log)"] = {
78105,
},
["Purple Firework (Do Not Log)"] = {
78106,
},
["Teletransporte a Rut'theran"] = {
78107,
},
["Invocar invasor Hierro Negro"] = {
78109,
},
["No seleccionable"] = {
78111,
328544,
},
["Put It On: Teleport - Horde"] = {
78112,
},
["Ola de choque Crepuscular"] = {
78113,
79565,
100016,
},
["Carga Crepuscular"] = {
78114,
86584,
},
["Bola de Fuego sónica"] = {
78115,
},
["Ver soldados encarcelados"] = {
78118,
},
["Ver guerreros encarcelados"] = {
78119,
},
["Poder total sin regen"] = {
78120,
},
["Escudo llameante"] = {
78125,
101484,
},
["Llamarada potenciante"] = {
78133,
78134,
78135,
},
["Armadura llameante"] = {
78137,
247083,
},
["Fisura Crepuscular"] = {
78160,
93546,
},
["Refuerzo para armadura salvaje pesado"] = {
78166,
78437,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 00"] = {
78167,
},
["Armadura para pierna agostada"] = {
78169,
78419,
},
["Armadura para pierna Crepuscular"] = {
78170,
78420,
},
["Armadura para pierna de dragontina"] = {
78171,
78477,
},
["Armadura para pierna de carboescamas"] = {
78172,
78478,
},
["Emote State Hold Rifle"] = {
78174,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 02"] = {
78182,
},
["Cauterizar herida"] = {
78183,
166661,
1290199,
},
["Trinchar carne"] = {
78184,
82563,
167133,
303162,
442615,
1226037,
},
["Force Player Summon Imprisoned Warrior 000"] = {
78185,
},
["Atraer a Mordisqueador"] = {
78186,
},
["Summon Imprisoned Warrior 000"] = {
78188,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 04"] = {
78190,
},
["Mordisqueador capturado"] = {
78191,
},
["Cosmetic - Deepholm Rock"] = {
78193,
},
["Llamar a meteoro"] = {
78196,
288920,
288921,
288922,
288925,
},
["Canalización Crepuscular"] = {
78198,
88113,
293044,
},
["Armadura sofocante"] = {
78199,
},
["Cero absoluto"] = {
78201,
78206,
78208,
78223,
206585,
258660,
334692,
334693,
372456,
372458,
372990,
373004,
375450,
377047,
377048,
377233,
377237,
387838,
387880,
387928,
388008,
396722,
},
["Intro 1 Transform Visual"] = {
78205,
},
["Aliento de llama rugidora"] = {
78207,
78221,
78354,
78503,
},
["Impacto de meteorito"] = {
78209,
87701,
99287,
182580,
212380,
},
["Force Player Summon Imprisoned Warrior 001"] = {
78210,
},
["Fundir canalización de armadura"] = {
78211,
79536,
},
["Summon Imprisoned Warrior 001"] = {
78212,
},
["Roaring Flame Breath Summon"] = {
78213,
},
["Force Player Summon Imprisoned Warrior 002"] = {
78214,
},
["Summon Imprisoned Warrior 002"] = {
78215,
},
["Efecto de burbuja"] = {
78216,
392725,
},
["Activador de velocidad de construcción"] = {
78217,
},
["Efecto de velocidad de construcción"] = {
78218,
},
["Resplandor de cangrejo"] = {
78224,
},
["Nova de ácido"] = {
78225,
145686,
460092,
},
["Canalización de llama nativa Crepuscular"] = {
78226,
},
["Roaring Flame Breath Reverse Cast"] = {
78230,
},
["Force Player Summon Imprisoned Warrior 003"] = {
78231,
},
["Summon Imprisoned Warrior 003"] = {
78232,
},
["Summon Imprisoned Warrior 004"] = {
78233,
},
["Summon Imprisoned Warrior 005"] = {
78234,
},
["Summon Imprisoned Warrior 006"] = {
78235,
},
["Summon Imprisoned Warrior 007"] = {
78236,
},
["Summon Imprisoned Warrior 008"] = {
78237,
},
["Summon Imprisoned Warrior 009"] = {
78238,
},
["Summon Imprisoned Warrior 010"] = {
78239,
},
["Summon Imprisoned Warrior 011"] = {
78240,
},
["Summon Imprisoned Warrior 012"] = {
78241,
},
["Summon Imprisoned Warrior 013"] = {
78242,
},
["Precisión Crepuscular"] = {
78243,
},
["Force Player Summon Imprisoned Warrior 004"] = {
78246,
},
["Force Player Summon Imprisoned Warrior 005"] = {
78247,
},
["Force Player Summon Imprisoned Warrior 006"] = {
78248,
},
["Force Player Summon Imprisoned Warrior 007"] = {
78249,
},
["Force Player Summon Imprisoned Warrior 008"] = {
78250,
},
["Force Player Summon Imprisoned Warrior 009"] = {
78251,
},
["Force Player Summon Imprisoned Warrior 010"] = {
78252,
},
["Force Player Summon Imprisoned Warrior 011"] = {
78253,
},
["Force Player Summon Imprisoned Warrior 012"] = {
78254,
},
["Force Player Summon Imprisoned Warrior 013"] = {
78255,
},
["Llamar a Gran papá"] = {
78256,
},
["Controlar a Gran papá"] = {
78257,
},
["Susurrar a Gran Papá"] = {
78258,
78259,
},
["Invocar a Sr. D"] = {
78260,
},
["Return Player to Final Vision Point"] = {
78262,
},
["Phase Shift 3: Que'Dormir Terrace"] = {
78263,
},
["Forcecast Summon Battlemaiden, Vision 3"] = {
78265,
},
["Sira'kess Tide Priestess Orders Credit"] = {
78266,
},
["Fathom-Caller Azrajar Orders Credit"] = {
78267,
},
["Naz'jar Honor Guard Orders Credit"] = {
78268,
},
["Quest Credit: That's Why They Call Them Peons"] = {
78269,
},
["Invocar ajustador de cuentas Kvaldir"] = {
78270,
},
["Phase Shift 1 Kelp Forest and Holding Pens"] = {
78271,
},
["Criatura: Proc de Arma Lengua de Fuego"] = {
78275,
},
["Escafandra de Doggie"] = {
78276,
},
["Invocar dispositivo anguilexplosivo"] = {
78277,
78514,
},
["Atraer anguila"] = {
78278,
78511,
},
["Anguila-sión"] = {
78279,
78516,
},
["Invocar a Oskar Buenacanción"] = {
78283,
},
["Controlar pistola pesada goblin"] = {
78286,
},
["Dominar criatura"] = {
78287,
294156,
},
["Dominar al gran tiburón: ACTIVADO"] = {
78288,
},
["Force Player Ride Shark"] = {
78289,
},
["Montar sobre tiburón famélico"] = {
78290,
},
["Aura de bombardero de Forjaz"] = {
78291,
},
["¡Bombas fuera!"] = {
78292,
122160,
122207,
124439,
132935,
132938,
132939,
132940,
141440,
141441,
176297,
271438,
275545,
275546,
352359,
1262561,
},
["Comer naga"] = {
78296,
},
["Volver a un lugar seguro"] = {
78297,
},
["Shark Bait Aura"] = {
78300,
},
["Shark Attack Enabler"] = {
78301,
},
["¡Cómeme!"] = {
78302,
267926,
267929,
435132,
435134,
1282210,
},
["Hechizo para comer naga"] = {
78303,
},
["Kill Credit to Target's Master"] = {
78305,
},
["Legionario Krom'gar"] = {
78306,
78310,
},
["Quest Check Aura"] = {
78307,
},
["Habilitar aura de retorno"] = {
78308,
},
["Control de rango militar Krom'gar"] = {
78309,
},
["Despejar auras"] = {
78311,
283941,
456232,
},
["More Blood for the Depths: Wavespeaker Valoren's Shark Pushback"] = {
78313,
},
["Rider Cheer"] = {
78314,
},
["Azótalos"] = {
78315,
},
["¡Alterado!"] = {
78317,
78327,
},
["Transfer Phase 2-1"] = {
78319,
},
["Phase Shift 8: Quel'Dormir Terrace"] = {
78322,
},
["Phase Shift 9: Quel'Dormir Terrace"] = {
78323,
},
["Phase Shift 10: Quel'Dormir Terrace"] = {
78324,
},
["Free Wil'hai: Wil'hai Break Free Check"] = {
78326,
},
["Forcecast Phase Shift 9: Quel'Dormir Terrace"] = {
78329,
},
["Forcecast Phase Shift 10: Quel'Dormir Terrace"] = {
78330,
},
["Battlemaiden Final Phase Master"] = {
78332,
},
["Free Wil'hai: Tentacle Horror - Constrict Cover"] = {
78333,
},
["Subdued Kobold Debuff"] = {
78334,
},
["Dispel Subdued Kobold Counter"] = {
78335,
},
["Poder de vudú"] = {
78336,
78337,
78338,
258950,
},
["Tentacle Horror: Constrict Ride Vehicle"] = {
78339,
},
["Soplar cuerno de guerra kóbold"] = {
78341,
},
["Clearing the Defiled: Defile Me Aura"] = {
78342,
},
["Clearing the Defiled: Corruption from Below Beam"] = {
78343,
},
["Clearing the Defiled: Defiled Visual"] = {
78344,
},
["Campeón Krom'gar"] = {
78345,
78346,
},
["Bomba de gas natural"] = {
78348,
78349,
},
["Ver espías de la Alianza"] = {
78350,
},
["Alliance Spy Visual"] = {
78351,
},
["Aliento de llamas rugidoras"] = {
78353,
},
["Estado de bombardero ardiendo"] = {
78357,
},
["Clearing the Defiled: Corruption from Below Bolt Visual"] = {
78361,
},
["Equipo de lucha contra el fuego"] = {
78363,
},
["Tótem de confinamiento de Erunak"] = {
78365,
},
["Into the Totem: Dummy to Totem on Death"] = {
78366,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Trigger"] = {
78368,
},
["Invocar demoledor Krom'gar"] = {
78374,
},
["Refuerzo para armadura salvaje"] = {
78379,
},
["Capa salvaje"] = {
78380,
},
["Mini thor"] = {
78381,
},
["Cosmetic - Searing Flame"] = {
78382,
},
["Cosmetic - Searing Flame Missile Effect"] = {
78383,
},
["Searing Flame Visual"] = {
78387,
},
["Brazales tsunami"] = {
78388,
},
["Convocar defensores de base aérea"] = {
78389,
},
["Mordisqueador oculto"] = {
78392,
},
["Plantar estandarte de Forjaz"] = {
78395,
},
["Cinturón tsunami"] = {
78396,
},
["Red a prueba de fuego"] = {
78397,
},
["Brazales Marca Oscura"] = {
78398,
},
["Guantes Marca Oscura"] = {
78399,
},
["Brazales ligados al aire"] = {
78400,
},
["Guantes ligados al aire"] = {
78401,
},
["Brazales Conchafilada"] = {
78402,
},
["Rabieta de arrabio"] = {
78403,
},
["Sobrehombros Conchafilada"] = {
78404,
},
["Capa de escamas endurecidas"] = {
78405,
},
["Guantes tsunami"] = {
78406,
},
["Botas Marca Oscura"] = {
78407,
},
["Botas ligadas al aire"] = {
78408,
},
["Botas Conchafilada"] = {
78409,
},
["Botas tsunami"] = {
78410,
},
["Sobrehombros Marca Oscura"] = {
78411,
},
["Cinturón ligado al aire"] = {
78413,
},
["Guantes Conchafilada"] = {
78414,
},
["Sobrehombros tsunami"] = {
78415,
},
["Cinturón Marca Oscura"] = {
78416,
},
["Sobrehombros ligados al aire"] = {
78417,
},
["Cinturón Conchafilada"] = {
78418,
},
["Coselete tsunami"] = {
78423,
},
["Yelmo Marca Oscura"] = {
78424,
},
["Leotardos ligados al aire"] = {
78425,
},
["Yelmo Conchafilada"] = {
78426,
},
["Leotardos tsunami"] = {
78427,
},
["Coselete Marca Oscura"] = {
78428,
},
["Pechera ligada al aire"] = {
78429,
},
["Leotardos Conchafilada"] = {
78430,
},
["Roaring Flame Breath Fire Periodic"] = {
78431,
},
["Yelmo tsunami"] = {
78432,
},
["Leotardos Marca Oscura"] = {
78433,
},
["Yelmo ligado al aire"] = {
78434,
},
["Pechera Conchafilada"] = {
78435,
},
["Cuero salvaje pesado"] = {
78436,
},
["Capa de las bestias"] = {
78438,
},
["Capa de guerra"] = {
78439,
},
["Brazales de pellejo de vermis sañoso"] = {
78444,
},
["Cinturón de pellejo de vermis sañoso"] = {
78445,
},
["Brazales de cuero sañoso"] = {
78446,
},
["Guantes de cuero sañoso"] = {
78447,
},
["Brazales de carboescamas sañosas"] = {
78448,
},
["Guantes de carboescamas sañosas"] = {
78449,
},
["Brazales de dragontina sañosa"] = {
78450,
},
["Sobrehombros de dragontina sañosa"] = {
78451,
},
["Guantes de pellejo de vermis sañoso"] = {
78452,
},
["Botas de pellejo de vermis sañoso"] = {
78453,
},
["Botas de cuero sañoso"] = {
78454,
},
["Sobrehombros de cuero sañoso"] = {
78455,
},
["Botas de carboescamas sañosas"] = {
78456,
},
["Cinturón de carboescamas sañosas"] = {
78457,
},
["Botas de dragontina sañosa"] = {
78458,
},
["Guantes de dragontina sañosa"] = {
78459,
},
["Cinturón de susurros nefarios"] = {
78461,
},
["Fajín Cuerotormenta"] = {
78462,
},
["Cinturón de víbora atado"] = {
78463,
},
["Sobrehombros de pellejo de vermis sañoso"] = {
78464,
},
["Lure Stalk Visual"] = {
78466,
},
["Pechera de pellejo de vermis sañoso"] = {
78467,
},
["Cinturón de cuero sañoso"] = {
78468,
},
["Yelmo de cuero sañoso"] = {
78469,
},
["Sobrehombros de carboescamas sañosas"] = {
78470,
},
["Pantalones de carboescamas sañosas"] = {
78471,
},
["Cinturón de dragontina sañosa"] = {
78473,
},
["Yelmo de dragontina sañosa"] = {
78474,
},
["Capa afilada"] = {
78475,
},
["Capa de dragontina Crepuscular"] = {
78476,
},
["Pantalones de pellejo de vermis sañoso"] = {
78479,
},
["Yelmo de pellejo de vermis sañoso"] = {
78480,
},
["Pechera de cuero sañoso"] = {
78481,
},
["Pantalones de cuero sañoso"] = {
78482,
},
["Pechera de carboescamas sañosas"] = {
78483,
},
["Yelmo de carboescamas sañosas"] = {
78484,
},
["Pantalones de dragontina sañosa"] = {
78485,
},
["Pechera de dragontina sañosa"] = {
78486,
},
["Coselete de furia de la Naturaleza"] = {
78487,
},
["Peto de asesino"] = {
78488,
},
["Coselete de escamas Crepuscular"] = {
78489,
},
["Túnica de asesino de dragones"] = {
78490,
},
["Llamada de cría"] = {
78491,
},
["Bomba de martillo de hierro"] = {
78499,
},
["Dun Morogh: Unlearned Airfield Taxi"] = {
78510,
},
["Vórtice de arena"] = {
78515,
79109,
79399,
79441,
79447,
83096,
83097,
93570,
173390,
306516,
306517,
},
["Cliffwalker Post Phase Quest 05"] = {
78517,
},
["Cliffwalker Post Phase Quest 06"] = {
78518,
},
["Invocar lobo"] = {
78519,
153723,
164384,
164398,
},
["Invocar cascahuesos Kvaldir"] = {
78520,
},
["Forcecast Summon Kvaldir Bonesnapper"] = {
78522,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Effect"] = {
78523,
},
["Transfer Phase 1-2"] = {
78525,
},
["La Batalla por Gilneas"] = {
78528,
},
["General Krom'gar"] = {
78529,
},
["Teletransporte a vórtice de arena"] = {
78531,
},
["... It Will Come: Energy Fountain Visual"] = {
78532,
},
["... It Will Come: Ground Rumble Visual"] = {
78541,
},
["Extraer aceite"] = {
78547,
},
["... It Will Come: Ground Rift"] = {
78552,
},
["Misiles oscuros"] = {
78556,
},
["Indagar"] = {
78557,
78558,
129508,
149463,
},
["Efecto de Extraer aceite"] = {
78559,
},
["... It Will Come: Quest Accept Visual"] = {
78571,
},
["Volver transparente"] = {
78572,
93403,
},
["Fuego de Caminarrisco"] = {
78573,
},
["Flecha escupefuego"] = {
78587,
},
["The Perfect Fuel: Mix Logic"] = {
78598,
},
["Modulation Blind Flame Trigger"] = {
78603,
},
["... It Will Come: Ick'thys Beam Controller"] = {
78604,
},
["... It Will Come: Ick'thys Beam Visual"] = {
78605,
},
["... It Will Come: Ground Rumble Earthquake"] = {
78607,
},
["Cosmetic - Billowing Smoke Cloud (5 sec)"] = {
78608,
},
["Cosmetic - Billowing Smoke Cloud (1 sec)"] = {
78609,
},
["Cosmetic - Burn (1 sec)"] = {
78610,
},
["Lazo de caballito de mar"] = {
78612,
},
["Our Aquatic Neigh-bors: Seahorse Transform"] = {
78615,
},
["Our Aquatic Neigh-bors: Thresher Transform"] = {
78616,
},
["Hijos de Alamuerte"] = {
78619,
78620,
80785,
80787,
},
["Tromba de Pirosombra"] = {
78621,
},
["Temporary Aura Phase Quest 01"] = {
78626,
},
["Aceite Piedraprofunda"] = {
78627,
78639,
78640,
80486,
},
["Detener"] = {
78628,
91362,
248417,
248457,
322712,
},
["Furia de tormenta"] = {
78630,
157375,
157382,
157384,
267003,
269005,
334175,
1239375,
},
["Vía rápida"] = {
78631,
78632,
},
["Al galope"] = {
78633,
},
["Don de gentes"] = {
78634,
78635,
},
["Perp Walk Pulse"] = {
78641,
},
["Crédito de arresto de Martillo de Escoria"] = {
78642,
},
["Tótem Siniestro"] = {
78648,
},
["Asfixia de Garrosh"] = {
78666,
84749,
},
["Ride Garrosh"] = {
78668,
},
["Arqueología"] = {
78670,
88961,
89718,
89719,
89720,
89721,
89722,
110393,
158762,
195127,
278910,
},
["Quest Complete Cliffwalker Finale"] = {
78671,
},
["Ironforge: Unlearned Loch Modan Taxi"] = {
78672,
},
["Morder anzuelo"] = {
78673,
},
["Oleada de estrellas"] = {
78674,
98994,
98995,
99118,
123330,
162627,
164087,
197626,
213797,
292659,
1236640,
1236917,
1264677,
1271222,
},
["Rayo solar"] = {
78675,
81261,
97547,
129888,
129889,
129891,
165282,
165283,
165286,
177454,
295521,
295532,
295533,
300660,
300678,
300682,
311930,
313030,
420231,
420235,
421399,
421934,
421935,
421936,
422955,
422957,
1244290,
1264225,
1264226,
1264227,
},
["Cliffwalker Post Phase Quest 07"] = {
78676,
},
["Granizo de huesos"] = {
78679,
78682,
78684,
},
["Dun Morogh - Unlearned Flight to Gol'Bolar Quarry"] = {
78680,
},
["Efectos de mini ave de justa azul"] = {
78681,
},
["Mini ave de justa azul"] = {
78683,
},
["Mini ave de justa dorada"] = {
78685,
},
["Efectos de mini ave de justa dorada"] = {
78686,
},
["Unplug L'ghorek: Water Beam to Ogres"] = {
78688,
},
["Unplug L'ghorek: Water Beam to Tentacle"] = {
78689,
},
["Update Cathedral Auras and Sanctuary"] = {
78690,
},
["Toxic Sludge Visual 1"] = {
78691,
},
["Intro 4 Lift Off Anim Kit"] = {
78692,
},
["The Undershell: Earthquake"] = {
78694,
},
["Rigor Mortis Flag"] = {
78695,
},
["Recargar controlador"] = {
78696,
},
["Recargando"] = {
78697,
78698,
78699,
78700,
107280,
108039,
108490,
108491,
108492,
108493,
108494,
114578,
114579,
114589,
141391,
149313,
158343,
160680,
161673,
161674,
183365,
183367,
185039,
232309,
232866,
259604,
306474,
361570,
387420,
397419,
1215100,
},
["Goblin Zeppelin Engines"] = {
78701,
},
["Forma fantasmal"] = {
78703,
78837,
},
["Grito amenazante"] = {
78710,
81753,
91034,
},
["L'ghorek: Ascendant Light Beam"] = {
78715,
},
["Communing with the Ancient: L'ghorek's Brain Activity"] = {
78716,
},
["See Quest Invis 8"] = {
78717,
83069,
83071,
85315,
97748,
98989,
102397,
105308,
108701,
108834,
114441,
},
["Generic Quest Invisibility 8"] = {
78718,
},
["Forcecast Spirit Trance"] = {
78720,
},
["Rechazo de Budd"] = {
78721,
},
["Conciliar Drenaje de energía"] = {
78725,
},
["Disfraz despiadado"] = {
78729,
},
["Intro 5A Start Fight Proc"] = {
78730,
},
["Selector de aparición"] = {
78731,
},
["Remolino"] = {
78732,
78733,
124378,
124380,
125564,
125566,
143309,
143410,
143412,
143413,
143415,
154663,
167206,
167207,
167208,
167210,
168214,
168226,
168228,
168229,
276957,
394439,
394467,
394475,
394477,
424516,
456889,
456893,
1286672,
1286674,
1287249,
1291223,
1291224,
1291495,
1291496,
1291507,
1293110,
1293111,
1293112,
1293113,
},
["Activado"] = {
78740,
78741,
165430,
216047,
266232,
266233,
266234,
266235,
1247313,
1250415,
1250843,
1263098,
1265393,
},
["Haz de burbujas"] = {
78742,
78743,
78744,
93500,
93501,
96996,
96997,
101683,
101684,
106717,
106718,
446222,
1261775,
},
["Controller Recharge Periodic Trigger"] = {
78745,
},
["Apagándose"] = {
78746,
208370,
208371,
1252974,
1252975,
},
["Mano de Azshara"] = {
78747,
78748,
},
["Intro 2 Stalker Transform"] = {
78750,
},
["Intro 3 Shrink Aura"] = {
78753,
},
["Tentacle Slam 01"] = {
78758,
},
["Runestones of Binding: Candidate Beam"] = {
78766,
},
["Runestones of Binding: Compelled Elemental Beam"] = {
78767,
},
["Runestones of Binding: Elemental Summoning In"] = {
78768,
},
["Ascend No More!: Ancient Conduit Bunny Explosion"] = {
78771,
},
["Runestones of Binding: Compelled Elemental Transform 1"] = {
78774,
},
["Cosmetic - Fire Force Shield (Blue)"] = {
78775,
},
["Poción misteriosa"] = {
78778,
80487,
},
["Toxic Sludge Visual 2"] = {
78779,
},
["Ping Soldiers (Jump Off Ship)"] = {
78782,
},
["Toxic Sludge Visual 3"] = {
78783,
},
["Invocar al rey Varian Wrynn"] = {
78786,
78794,
134468,
},
["Summon Zep 1"] = {
78787,
},
["King Wrynn Response Trigger"] = {
78803,
78804,
78805,
},
["Formación de zepelín 7"] = {
78806,
},
["Incandescente"] = {
78810,
101089,
101092,
101093,
148430,
148468,
186505,
186510,
251445,
254384,
},
["Granada de mano de Saucebotón"] = {
78811,
79059,
},
["Summon Zep 2"] = {
78818,
},
["Summon Zep 3"] = {
78819,
},
["Summon Zep 4"] = {
78820,
},
["Torpedo"] = {
78824,
78825,
94827,
95659,
287202,
},
["Invocar a naga"] = {
78829,
},
["Surtidor de vómito"] = {
78830,
},
["Cancelar aura de Wrynn"] = {
78833,
},
["Flecha llameante (blanco)"] = {
78834,
},
["Flecha llameante (fallo)"] = {
78836,
},
["Flecha explosiva de Enohar"] = {
78838,
},
["Matanza oscura"] = {
78839,
},
["Temporizador de Matanza oscura"] = {
78840,
},
["Gran flota aérea FX"] = {
78843,
},
["Small Air Fleet FX - Left"] = {
78844,
},
["Summon Drowned Gilnean Spirit (Male)"] = {
78847,
},
["Summon Drowned Gilnean Spirit (Female)"] = {
78848,
},
["Summon Drowned Gilnean Spirit (Master)"] = {
78849,
},
["Ascend No More!: Channel to Twilight Candidate Flavor"] = {
78850,
},
["Arenas asfixiantes"] = {
78851,
138742,
},
["Llamar a destrero de Ventormenta"] = {
78852,
},
["Vuelo de espíritu de gilneano ahogado"] = {
78853,
},
["Force Stormwind Charger"] = {
78854,
},
["Portador de la bandera de Ventormenta"] = {
78855,
240406,
},
["Escala de cuerda"] = {
78856,
137626,
150850,
182883,
182889,
182890,
182891,
182892,
183711,
265903,
269225,
273849,
277196,
278048,
281151,
284680,
286327,
287427,
288444,
289784,
317555,
},
["Rope Ladder Forcecast"] = {
78857,
137627,
},
["Estado técnico irradiado"] = {
78858,
},
["Small Air Fleet FX - Right"] = {
78860,
},
["Pulso Crepuscular periódico"] = {
78861,
92957,
},
["Pulso Crepuscular"] = {
78862,
92958,
},
["Abyssal Breach Event Phase 10 - Alliance"] = {
78863,
},
["Garrosh Airship FX"] = {
78865,
},
["Convertir: elementos vivos"] = {
78866,
},
["Devastación"] = {
78868,
78875,
78891,
126631,
154617,
170964,
201093,
226414,
330508,
356926,
356927,
357941,
357949,
357952,
365740,
367960,
375922,
375928,
375931,
385000,
385006,
405850,
406357,
424345,
424347,
454735,
1226304,
1242195,
1242196,
1242198,
1242199,
1242206,
1242236,
1256004,
1259064,
1268822,
},
["Estado de gafas en la frente"] = {
78874,
},
["Mella con salto"] = {
78894,
83622,
90905,
96437,
132247,
208192,
},
["Imbuido en Escarcha"] = {
78895,
82666,
},
["Imbuido en fuego"] = {
78896,
},
["¡Ruidoso!"] = {
78897,
},
["Devastation Trigger"] = {
78898,
},
["Equipo de primeros auxilios de Gus"] = {
78899,
},
["Cosmetic - Worshipping Anim Kit"] = {
78900,
},
["Sanación de camillero goblin"] = {
78901,
},
["Efecto de Tierra agostada"] = {
78902,
},
["Spinning Out of Control State"] = {
78905,
},
["Camillero goblin"] = {
78906,
},
["Romper enfoque de hechizo"] = {
78909,
},
["Air Fleet Veers Off"] = {
78911,
},
["Toque de ternura de enfermero goblin"] = {
78920,
},
["Invocar a enfermero goblin"] = {
78922,
},
["Cutregolpe"] = {
78925,
},
["Sanación de enfermero goblin"] = {
78929,
},
["Gafas de sol de Horatio"] = {
78935,
},
["Vómito infeccioso"] = {
78937,
},
["Baluarte de elementium"] = {
78939,
95331,
196153,
1228492,
1230226,
1230277,
1230278,
1230293,
1230311,
1230615,
},
["Ascend No More!: Twilight Candidate Transform into Ascendant"] = {
78942,
},
["Teletransportar (Submarino de la Alianza)"] = {
78947,
},
["Teletransportar (Submarino de la Horda)"] = {
78948,
},
["Twilight Extermination: Attuned Runestone of Binding - Summon Possessed Torrent"] = {
78952,
},
["Cosmetic - Twilight Breath"] = {
78954,
},
["Torrente"] = {
78955,
124935,
195525,
197805,
198495,
200072,
201991,
201992,
220390,
220391,
220394,
228514,
267096,
267101,
267105,
267110,
267111,
267112,
275848,
275849,
275970,
275976,
275978,
368452,
368453,
1264307,
},
["¡Vuelve a L'ghorek!"] = {
78956,
},
["Resonating Clash Air Clear"] = {
78958,
},
["Cosmetic - Combat Attack 1H (Thrust)"] = {
78959,
},
["Impacto de herida"] = {
78960,
},
["Impacto de herida crítico"] = {
78961,
},
["Hechizo de sanación de enfermero goblin"] = {
78962,
},
["Aura de sanación de enfermero goblin"] = {
78963,
},
["Toque de ternura"] = {
78965,
},
["Roaring Flame Reverse Cast"] = {
78967,
},
["Fatalidad de agua"] = {
78968,
79019,
1241853,
},
["Velocidad de edificación"] = {
78969,
},
["Feeling Crabby?: Create Canal Crab Cover"] = {
78974,
},
["Feeling Crabby?: Create Canal Crab"] = {
78975,
},
["Twilight Extermination: Twilight Devotee to Ascendant Missile"] = {
78977,
},
["Faltriquera de pellejo máculo"] = {
78978,
},
["Pata de acechador nocturno aplastada"] = {
78979,
},
["Pasta de cerebro de estridador"] = {
78980,
},
["Mezcla demoníaca"] = {
78981,
78983,
},
["Vasija demoníaca"] = {
78982,
78984,
},
["Romper trance de Marl"] = {
78985,
},
["Escudo de Marl"] = {
78986,
},
["Concentración"] = {
78993,
98229,
98256,
106641,
106642,
106643,
106644,
110071,
110072,
110076,
110077,
384374,
384379,
1259485,
1259486,
1264997,
1265675,
1265676,
1265677,
1265678,
1265679,
1265680,
1265681,
1265682,
},
["Cosmetic - Neptulon Summon"] = {
78997,
},
["Fragmento de seísmo"] = {
79002,
79009,
79015,
79021,
86856,
86858,
86860,
86862,
86863,
},
["Abyssal Breach Event Phase 20 - Alliance"] = {
79003,
},
["Punto vulnerable"] = {
79010,
79011,
},
["Recuperación acelerada"] = {
79012,
},
["Seismic Shard Targeting"] = {
79013,
80511,
},
["Seismic Shard Charge"] = {
79014,
},
["Desecar"] = {
79020,
},
["Medida de seguridad de incineración"] = {
79023,
79035,
},
["Balanceo de trampolín"] = {
79024,
79040,
79043,
79044,
79046,
},
["Phase - Quest Zone-Specific 21"] = {
79041,
},
["Piedra rúnica armonizada de Vínculo"] = {
79045,
},
["Wavespeaker Post Vision 1 Trigger"] = {
79048,
},
["The Amulet of Grol: Summon Grol"] = {
79049,
},
["Escudo de energía"] = {
79050,
82858,
133154,
262412,
296571,
466299,
1236134,
1236278,
1236993,
1241241,
},
["Player Summon Naga Aura"] = {
79051,
81375,
},
["Player Summon Naga"] = {
79053,
},
["Sense Demons Visual"] = {
79083,
},
["Energía desatada"] = {
79084,
180908,
180909,
181825,
189276,
285420,
307818,
},
["Fragmentos de tierra"] = {
79088,
81563,
84931,
84934,
84935,
84945,
159079,
159080,
},
["Cólera de Neptulon"] = {
79091,
},
["Hojas inquietas"] = {
79096,
},
["Aguas violentas"] = {
79111,
},
["Oscuridad ancestral"] = {
79113,
79115,
},
["Cachava de pordiosero"] = {
79116,
145536,
},
["Tótem de encogimiento de Valoren"] = {
79127,
},
["Encogimiento"] = {
79129,
},
["Heridas envenenadas"] = {
79134,
},
["Free Wil'hai: Shrinkage Beam"] = {
79139,
},
["Vendetta"] = {
79140,
256495,
},
["Cosmetic - Abyssal Summoning (Caster)"] = {
79142,
},
["Vagoneta de pordiosero"] = {
79143,
},
["Cosmetic - Abyssal Summoning (Target)"] = {
79144,
},
["Cosmetic - Abyssal Summoning (Summon)"] = {
79145,
},
["Abismo eterno"] = {
79149,
},
["Cuerpo corrupto"] = {
79155,
},
["Royal Guard - Attention Stance"] = {
79157,
},
["Cosmetic - Carry Rifle at attention"] = {
79158,
},
["Remove Frost Nova"] = {
79159,
},
["Botas de Bum"] = {
79160,
79161,
79162,
79167,
},
["Boom Boots Bunny Aura"] = {
79163,
},
["Marcar Taylor"] = {
79164,
},
["Boom Boots Bunny Scale"] = {
79166,
},
["Agro a pordiosero"] = {
79168,
},
["Summon Ragamuffin Looter"] = {
79169,
79170,
79171,
79172,
79173,
},
["Pulverizador de arena"] = {
79174,
152258,
},
["Cortar y rebanar"] = {
79175,
79176,
133056,
133057,
},
["Información de pordiosero"] = {
79177,
79178,
79179,
79181,
79182,
79183,
79184,
},
["Iniciar cola de muerte"] = {
79180,
},
["Cue Thisalee String ID Change"] = {
79185,
},
["Release Cue Start"] = {
79186,
},
["Disparo multisombras"] = {
79187,
},
["Quest Complete: The Spirits of Golakka Hot Springs"] = {
79188,
},
["Sudario de las Sombras"] = {
79192,
},
["Invocar seguidor"] = {
79193,
79196,
79199,
79200,
79201,
},
["Llamada de la Hermandad"] = {
79202,
},
["Ahuyentada"] = {
79203,
},
["Bajar a la plataforma"] = {
79205,
},
["Gracia del caminaespíritus"] = {
79206,
412180,
441615,
441617,
441619,
441620,
},
["Radiation Bomb State"] = {
79212,
},
["Explosión acuática"] = {
79222,
},
["Salpicadura de conmoción"] = {
79223,
},
["Bendición de Sira'kess"] = {
79226,
},
["Op: Gnomeregan Recap Credit"] = {
79227,
},
["Rugido de Neptulon"] = {
79228,
},
["Detect Quest Invis 1"] = {
79229,
},
["Submarine Ship Phase Group"] = {
79230,
},
["Phase Shift 16: The Verne"] = {
79231,
},
["Himno de Sira'kess"] = {
79232,
},
["Llama grande"] = {
79235,
},
["Llama pequeña"] = {
79236,
},
["Boarding Sub Kill Credit"] = {
79237,
83107,
},
["Sub Cavern Kill Credit"] = {
79238,
83106,
},
["Mover ocupantes de la Alianza a tierra"] = {
79239,
},
["Forcecast Move Alliance Occupants to Land"] = {
79240,
},
["Mover ocupantes de la Horda a tierra"] = {
79241,
},
["Forcecast Move Horde Occupants to Land"] = {
79242,
},
["Tromba antiaérea"] = {
79247,
87985,
94069,
195744,
},
["Búsqueda de jugador"] = {
79248,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Stolen Explosives State"] = {
79253,
},
["Invocar la casa de Lou"] = {
79262,
},
["Invocar a Glubtok"] = {
79263,
79762,
},
["Invocar figura enigmática"] = {
79265,
79551,
79552,
167449,
234957,
},
["Impacto de Tromba antiaérea"] = {
79266,
},
["Invocar vehículo naga congelado"] = {
79267,
},
["Marcar naga"] = {
79271,
},
["Destrozahielo naga"] = {
79272,
81037,
},
["Despawn Jangolode Actors"] = {
79273,
},
["Force Despawn Jangolode Actors"] = {
79274,
},
["Quest Credit: Jangolode Event"] = {
79275,
},
["Crawfish Creole: Create Muddy Crawfish Cover"] = {
79276,
},
["Crawfish Creole: Create Muddy Crawfish"] = {
79277,
},
["General Trigger 1: Figure"] = {
79278,
79279,
},
["General Trigger 2: Figure"] = {
79281,
79283,
},
["General Trigger 3: Figure"] = {
79284,
79285,
},
["General Trigger 4: Figure"] = {
79287,
79288,
},
["General Trigger 1: Glubtok"] = {
79290,
79291,
},
["General Trigger 2: Glubtok"] = {
79292,
79293,
},
["General Trigger 3: Glubtok"] = {
79294,
79295,
},
["General Trigger 4: Glubtok"] = {
79297,
79298,
},
["General Trigger 5: Glubtok"] = {
79299,
79300,
},
["Dominio"] = {
79318,
94211,
95900,
},
["Bofetada de dragón"] = {
79320,
79321,
},
["Libera tu mente"] = {
79323,
98932,
145111,
145112,
},
["¡Pinchazo!"] = {
79324,
386481,
},
["Naga Freeze Visual"] = {
79325,
},
["Golpes potenciantes"] = {
79329,
},
["Zeppelin ardiente de Garrosh"] = {
79331,
},
["Lanzar caracola"] = {
79337,
},
["Cenizas explosivas"] = {
79339,
79347,
},
["Invocar pozo de gravedad"] = {
79340,
},
["Detect Quest Invis 2"] = {
79341,
},
["Apply Quest Invis Zone 2"] = {
79343,
80671,
80697,
80699,
83738,
89276,
90827,
92286,
},
["Cosmetic - Mage Shattershield"] = {
79344,
},
["Strip See Quest Invis 01/Apply Quest Invis 02"] = {
79346,
},
["Naga Freeze Visual 01"] = {
79348,
},
["Naga Freeze Visual 02"] = {
79349,
},
["Naga Freeze Visual 03"] = {
79350,
},
["Agarre de fuerza"] = {
79351,
79354,
79357,
79358,
79359,
180727,
180729,
},
["Sombra de cobardía"] = {
79353,
79355,
80963,
},
["Babosa serpenteante"] = {
79356,
},
["Summon Camera Bunny"] = {
79360,
82257,
83027,
84294,
84672,
85330,
86268,
86792,
87684,
91539,
93464,
93941,
93982,
94052,
94134,
94189,
94238,
94270,
94536,
94572,
97261,
},
["Fénix Crepuscular"] = {
79361,
},
["Babosa Resbalapiel"] = {
79362,
},
["AOE Summon Player Camera"] = {
79363,
},
["Reverse Cast Ride Camera Bunny"] = {
79364,
},
["Ride Camera"] = {
79365,
},
["Estado de portal de agua"] = {
79366,
},
["Sujetando una bala de cañón"] = {
79367,
134062,
},
["Vashj'ir Event Teleport"] = {
79369,
},
["Flat Spin State"] = {
79371,
},
["Shoe Head"] = {
79372,
},
["Goblin Zeppelin Engines - Flatspin Enabled"] = {
79373,
},
["Net Summon Effect"] = {
79375,
},
["Net Instakill"] = {
79378,
},
["Azote de bala de cañón"] = {
79379,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Embate de mar"] = {
79384,
},
["Erupción tóxica"] = {
79391,
175719,
175720,
175722,
175731,
175742,
395987,
395988,
1224114,
1296567,
},
["Control de detonante Fuegoarbusto"] = {
79392,
},
["Crecimiento de Fuegoarbusto"] = {
79393,
},
["Mordedura de mero"] = {
79395,
},
["Aura de quemadura de Fuegoarbusto"] = {
79396,
},
["Nube de cieno"] = {
79398,
},
["Veneno de Escamasalada"] = {
79400,
},
["Comprobar emplazamiento válido de Fuegoarbusto"] = {
79401,
},
["Tambores Sañadiente"] = {
79402,
},
["Invocación de Fuegoarbusto"] = {
79405,
},
["Perlatar"] = {
79409,
},
["Perlatado"] = {
79410,
},
["Aguas hediondas"] = {
79411,
},
["Invocar multi robot"] = {
79412,
},
["Secreto brillante"] = {
79413,
},
["Toque frágil"] = {
79414,
},
["Multi-bot Aura"] = {
79415,
},
["Multi-bot Aura Periodic"] = {
79416,
},
["Mordedura tóxica"] = {
79417,
172377,
172378,
260307,
1216320,
},
["Parachute Fling"] = {
79418,
94154,
},
["Force Cast Summon Multi-Bot"] = {
79419,
},
["Desaparición de poza tóxica"] = {
79421,
},
["Toxic Pool Credit to Master"] = {
79422,
},
["Arremetida segadora"] = {
79423,
79425,
},
["Limpiar poza tóxica"] = {
79424,
},
["Carga frenética"] = {
79426,
255567,
265541,
299914,
299915,
299917,
300550,
357512,
},
["Desde el abismo"] = {
79427,
230227,
},
["Parachute Holder"] = {
79428,
},
["Tótem de resistencia elemental"] = {
79429,
},
["Tótem Lengua de Fuego"] = {
79431,
},
["Despegue de cohete"] = {
79434,
},
["Desaparición de multi robot GS-9x"] = {
79435,
},
["Despertar gólem de la cosecha"] = {
79436,
},
["Quijaforte"] = {
79442,
87471,
124835,
},
["Paso de arena"] = {
79443,
1243007,
},
["Embate corporal"] = {
79448,
79449,
80180,
80184,
97198,
97199,
97252,
118650,
118651,
127342,
140199,
140202,
153395,
153686,
154175,
154785,
155747,
155962,
155984,
156892,
159646,
176738,
303687,
303689,
},
["Ofrecer estofado de los Páramos de Poniente"] = {
79450,
},
["Tripa llena"] = {
79451,
215365,
377087,
437114,
},
["Shadow Channeling w/Bubble"] = {
79452,
},
["Copa de beber enana"] = {
79453,
},
["Emote - Magmaw Lava Splash"] = {
79461,
},
["Elixir de fantasma"] = {
79468,
80477,
},
["Frasco de piel de acero"] = {
79469,
80719,
92729,
},
["Frasco de la mente dracónica"] = {
79470,
80720,
92730,
},
["Frasco de los vientos"] = {
79471,
80721,
92725,
},
["Frasco de fuerza titánica"] = {
79472,
80723,
92731,
},
["Explosive Bonding Compound: Rock Flayer Visual"] = {
79473,
},
["Elixir de los nagas"] = {
79474,
80480,
},
["Armadura terránea"] = {
79475,
358231,
},
["Poder volcánico"] = {
79476,
},
["Elixir de la cobra"] = {
79477,
80484,
},
["Forceitem Blade of the Naz'jar Battlemaiden"] = {
79478,
},
["Golpe del Punzacarne"] = {
79479,
},
["Elixir del interior de la tierra"] = {
79480,
80488,
},
["Precisión imposible"] = {
79481,
},
["Camera Vehicle Ping Clone"] = {
79485,
},
["Alas de Akil'darah"] = {
79486,
79496,
83482,
},
["Rueda rotunda"] = {
79487,
},
["Apply Quest Invis Zone 0"] = {
79488,
},
["Detect Quest Invis 0"] = {
79489,
},
["Mordedura enfermiza"] = {
79490,
369818,
440996,
1270791,
},
["Clone Bunny Transform"] = {
79491,
},
["Detonante Fuegoarbusto"] = {
79492,
},
["Teleport to Clone Bunny"] = {
79493,
},
["Force Rescue Flare"] = {
79494,
},
["Reverse Cast Teleport to Bunny"] = {
79495,
},
["Apply Quest Invis Zone 3"] = {
79497,
80815,
83988,
89956,
90828,
92288,
},
["Detect Quest Invis 3"] = {
79498,
},
["Fijando objetivo"] = {
79499,
79501,
88492,
229241,
},
["Controlar Akil'darah"] = {
79500,
},
["Summon Clone Bunny"] = {
79502,
},
["Habla de emoticono"] = {
79506,
},
["Poderío de los Kvaldir"] = {
79507,
},
["Neptulon Beam 00"] = {
79511,
},
["Ringing Gong"] = {
79512,
},
["Antorcha tiki"] = {
79513,
96810,
96822,
},
["Phase Shift 19: Abyssal Breach"] = {
79514,
},
["Pierna rota"] = {
79517,
163685,
},
["Pavor sobrecogedor"] = {
79518,
83229,
308100,
308101,
308192,
},
["Naz'jar's Beam 00"] = {
79519,
},
["Kearnen Scope"] = {
79520,
},
["Shadow Crash Neptulon Attack"] = {
79521,
},
["Sniper Fire Proc"] = {
79522,
},
["Fuego de francotirador"] = {
79523,
},
["Cuerpo corrupto (propio)"] = {
79527,
79898,
},
["Apply Quest Invis Zone Magic"] = {
79531,
},
["Dispersión visual"] = {
79532,
},
["Dispersion Bomb Visual"] = {
79533,
},
["Quest Credit: 26290"] = {
79534,
},
["Neptulon v Naz'jar Spell Effect"] = {
79535,
},
["Cuerda estranguladora"] = {
79537,
},
["Reverse Cast Ride Naga"] = {
79538,
},
["Sobrecarga psiónica"] = {
79544,
},
["Inspección"] = {
79545,
248712,
333717,
},
["¡Ataque de ancla!"] = {
79546,
},
["Cuerda de anclaje"] = {
79547,
},
["Invocar ancla"] = {
79548,
},
["Apply Quest Invis Dungeon Set 2.0"] = {
79549,
},
["Detect Quest Invis Dungeon Set 2.0"] = {
79550,
},
["Estandarte de la Hermandad"] = {
79553,
},
["Bofetada con pez"] = {
79554,
115040,
131702,
},
["Shadowy Figure Despawn"] = {
79555,
},
["Lanzamiento de pez"] = {
79556,
216486,
225322,
368413,
},
["Cancel Shadow Figure Summon Aura"] = {
79557,
},
["Bioluminiscencia"] = {
79558,
128094,
276896,
276913,
277449,
278905,
291111,
291113,
291115,
291118,
291120,
292133,
292200,
292426,
295260,
301968,
441340,
},
["Luz Escama Luminosa"] = {
79559,
},
["Mordedura aplastante"] = {
79560,
80362,
80604,
123918,
131226,
147430,
153697,
206795,
343722,
393411,
},
["Manía sangrienta"] = {
79561,
1247193,
},
["Bola de Fuego Crepuscular"] = {
79564,
100015,
105555,
105556,
294222,
},
["Disciplinar"] = {
79568,
148462,
},
["Falta demoledor"] = {
79569,
},
["Signal to Captured Demolitionist"] = {
79570,
},
["Lanza"] = {
79572,
191903,
192021,
271882,
359233,
359257,
361324,
365281,
368951,
369351,
374859,
398860,
398887,
},
["Bufido de enfado"] = {
79581,
},
["Barrera"] = {
79582,
170146,
170150,
170663,
170665,
231705,
254866,
257318,
286103,
286104,
286163,
300531,
300532,
313319,
372821,
373018,
376458,
417319,
424108,
1226439,
1229008,
1229016,
1249573,
1319315,
1319322,
},
["Llamada de la serpiente"] = {
79585,
},
["Visión del pasado"] = {
79586,
79620,
},
["Vision of the Past (Ride Aura)"] = {
79587,
},
["Crear cubierta de arañita deslizante"] = {
79588,
},
["Teletransporte a la entrada de las Minas de la Muerte"] = {
79590,
},
["Crear arañita deslizante"] = {
79591,
},
["Invocar mascota"] = {
79593,
79594,
79595,
79596,
79597,
79598,
79599,
79600,
79601,
79602,
79603,
107924,
117782,
143601,
153724,
156647,
159584,
178622,
189444,
196616,
216120,
259084,
259085,
259086,
259087,
272652,
274905,
274907,
275255,
294659,
294662,
298535,
298536,
312338,
312339,
314013,
339559,
450464,
464086,
1227416,
1230110,
},
["Invocar submarino: Alianza"] = {
79605,
},
["Salpicadura de tósigo"] = {
79607,
126227,
1289620,
1289622,
1289623,
1300576,
1303316,
1303318,
1303319,
},
["Submarine Intro"] = {
79612,
},
["Explosión de humo"] = {
79617,
98839,
98972,
117828,
137188,
151501,
152208,
169129,
169131,
169132,
196406,
295419,
322908,
344801,
377014,
465910,
467249,
},
["Generador de poder"] = {
79624,
79626,
79628,
79629,
233855,
470071,
470072,
470073,
470074,
470075,
},
["Veneno mortisangre"] = {
79625,
80479,
},
["Carga dracónida"] = {
79630,
},
["Velocidad poderosa"] = {
79632,
},
["Agilidad tol'vir"] = {
79633,
},
["Fuerza del gólem"] = {
79634,
},
["Elixir del maestro"] = {
79635,
80497,
},
["Sin Caída de pluma"] = {
79636,
},
["Fuerza mejorada"] = {
79638,
},
["Agilidad mejorada"] = {
79639,
},
["Invocar submarino: Horda"] = {
79641,
},
["Teleport Alliance Camera Vehicle"] = {
79642,
82258,
},
["Mount Camera Bunny"] = {
79644,
},
["Summon Submarine Camera Bunny"] = {
79647,
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Teleport to Sub"] = {
79649,
},
["A Lashtail Hatchling: Hatchling Guardian Aura"] = {
79651,
},
["Force Player Summon Camera"] = {
79652,
},
["Crear mapa"] = {
79653,
},
["A Lashtail Hatchling: Periodic Aura"] = {
79656,
},
["Hablar con espíritu caído"] = {
79657,
79658,
79699,
79700,
},
["A Lashtail Hatchling: Approach Murloc Meat"] = {
79659,
},
["A Lashtail Hatchling: Charge Murloc"] = {
79660,
},
["A Lashtail Hatchling: Eat Murloc Kill Credit"] = {
79661,
},
["A Lashtail Hatchling: Eat Murloc Visual Aura"] = {
79662,
},
["Invocar a Gryan Mantorrecio"] = {
79663,
},
["Invocar a Horatio Laine"] = {
79664,
},
["Invocar a Esperanza Saldean"] = {
79665,
},
["Summon Stormwind Investigator 01"] = {
79666,
},
["Summon Stormwind Investigator 02"] = {
79667,
},
["Invocar al capitán Danuvin"] = {
79668,
},
["Invocar explorador Galiaan"] = {
79669,
},
["Invocar a Rasgagruñido"] = {
79670,
},
["Despawn ROB Actors"] = {
79672,
},
["Submarine Bubbles"] = {
79676,
},
["Update Phase Shift (Player)"] = {
79677,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual"] = {
79678,
},
["Summon All Actors"] = {
79679,
},
["Run Action Set"] = {
79680,
},
["A Lashtail Hatchling: Skull Bunny Calls Players"] = {
79681,
},
["Controlar mascota"] = {
79682,
93321,
93322,
},
["A Lashtail Hatchling: Approach Skull Pile"] = {
79685,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual (Spawn)"] = {
79686,
},
["Rezón de elementium"] = {
79688,
},
["Túnel pasivo"] = {
79690,
82786,
84862,
},
["Activar explosiones de barril de pólvora"] = {
79695,
},
["A Lashtail Hatchling: Approach Buried Fetish (H)"] = {
79696,
},
["See Frostmane Hold Invis"] = {
79701,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (H)"] = {
79702,
},
["Spawn Smoke (Defias Blackguard)"] = {
79705,
},
["A Lashtail Hatchling: Dig Visual"] = {
79706,
},
["Invocar guardanegro Defias"] = {
79708,
79712,
},
["Vanessa Transform"] = {
79709,
},
["Aniquilador Arcano"] = {
79710,
},
["Pre-Submarine Intro"] = {
79713,
},
["A Lashtail Hatchling: Create Fetish (H)"] = {
79714,
},
["Proclamación del Anillo de la Tierra"] = {
79715,
},
["Localizar"] = {
79719,
208197,
},
["Saltar de la jaula"] = {
79720,
},
["Atar a los chicos buenos"] = {
79723,
79795,
},
["Prisión de las Sombras de alta seguridad"] = {
79725,
},
["A Lashtail Hatchling: Approach Gan'zulah's Face"] = {
79734,
},
["Poder transformado"] = {
79735,
},
["Earthguard Relieved Credit"] = {
79736,
},
["Generic Eject All Passengers - Always Allow"] = {
79737,
},
["Ripsnarl Transform Human"] = {
79745,
},
["Destruir mecanotanque"] = {
79751,
},
["Goblin Hanging From Something"] = {
79752,
},
["Vanessa VanCleef TriggerSelf"] = {
79755,
},
["Goblin que lleva un cajón de metal"] = {
79756,
},
["Giant Tripped Trigger"] = {
79757,
},
["Quest Credit: Defias Finale Event"] = {
79758,
},
["Invocar a Helix"] = {
79763,
},
["Gigante tropezado"] = {
79764,
},
["Bloodlord Mandokir: Mandokir's Pose"] = {
79769,
},
["Bloodlord Mandokir: Nimboya's Pose"] = {
79770,
},
["Invocar centinela Guardatierra"] = {
79775,
},
["Cañón pesado"] = {
79776,
79777,
458048,
458050,
458854,
},
["Torch Toss Trigger"] = {
79779,
},
["Cosmetic - Cauldron Explosion"] = {
79780,
},
["Cegar a centinela"] = {
79781,
},
["Orbe de corrupción"] = {
79782,
227903,
227906,
227920,
227921,
227926,
227930,
227938,
227939,
228382,
228592,
228593,
229119,
231180,
232497,
234637,
265677,
265783,
267234,
267239,
267334,
},
["Bloodlord Mandokir: Summon Mandokir Running (H)"] = {
79783,
},
["A Lashtail Hatchling: Summon Hatchling (Mandokir)"] = {
79784,
},
["General Trigger: 1 Gryan"] = {
79785,
},
["General Trigger: 1 Hope"] = {
79786,
},
["General Trigger: 1 Ripsnarl"] = {
79787,
},
["General Trigger: 1 Horatio"] = {
79788,
},
["General Trigger: 10 Blackguards"] = {
79789,
},
["General Trigger: 2 Gryan"] = {
79790,
},
["General Trigger: 10 Helix"] = {
79791,
},
["General Trigger: 10 Ripsnarl"] = {
79792,
},
["General Trigger: 10 Glubtok"] = {
79793,
},
["General Trigger: 10 Hope"] = {
79794,
},
["Asfixia de Monorokk"] = {
79796,
},
["Haz de rezón de elementium"] = {
79798,
},
["Salto de Monorokk"] = {
79799,
},
["Tripped Giant Stun Swirl"] = {
79800,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Brushfire Start"] = {
79813,
},
["Visión mental de Zul'Gurub"] = {
79821,
},
["Invocar champiñón inestable"] = {
79825,
},
["[DND] War Harness Visual 03"] = {
79827,
},
["Carga feral: felino"] = {
79830,
},
["[DND] War Harness Visual 02"] = {
79832,
},
["See Raptor: Summon Raptor"] = {
79834,
},
["Bala empapada de veneno"] = {
79835,
},
["Cadenas de bastardo"] = {
79836,
85866,
},
["Lustrar zapatos"] = {
79837,
192930,
},
["See Raptor: Summon Mandokir"] = {
79838,
},
["See Raptor: Forcecast Summon Mandokir"] = {
79839,
},
["Endurecer"] = {
79840,
270444,
378420,
381721,
1218053,
1227478,
1248317,
1270890,
},
["Goblin Holding a Rivet Gun"] = {
79841,
},
["Imposing Confrontation Credit"] = {
79843,
},
["Goblin Using a Rivet Gun"] = {
79844,
},
["See Raptor: Teleport In"] = {
79845,
},
["See Raptor: Forcecast Teleport Out"] = {
79861,
},
["Phase 20 to Normal"] = {
79867,
},
["¡Machaque Ongolongo!"] = {
79875,
},
["Conductor de relámpagos"] = {
79888,
79889,
},
["Escudo inestable"] = {
79900,
79910,
},
["Choque estático"] = {
79908,
79911,
79912,
84546,
84547,
84553,
84554,
84555,
84556,
87873,
93267,
107099,
135680,
135695,
135703,
136813,
151681,
151683,
151684,
161204,
161205,
204655,
204656,
204657,
255830,
255831,
263257,
284118,
300492,
366538,
},
["Llevando un churumbele"] = {
79919,
},
["Salud compartida"] = {
79920,
114711,
115667,
115729,
117189,
117190,
144224,
144225,
161041,
161042,
167090,
167091,
167093,
167094,
172386,
172387,
172450,
172452,
173769,
173770,
173771,
173772,
185508,
185524,
185525,
185534,
185535,
185595,
186366,
212403,
212404,
228748,
228750,
229009,
229010,
235215,
235216,
235878,
235879,
236963,
236964,
245260,
245261,
248884,
248885,
282895,
282896,
309723,
335927,
365991,
365995,
365997,
370200,
370201,
420088,
467056,
467057,
470653,
470654,
},
["Registrar Vilrama"] = {
79929,
},
["Defeat Crushcog Credit"] = {
79931,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 06"] = {
79935,
},
["Embate contra Smoot"] = {
79936,
},
["Invocar churumbele"] = {
79948,
},
["Be Raptor: Summon Raptor 1"] = {
79952,
},
["Be Raptor: Forcecast Teleport In (Master)"] = {
79953,
},
["Enlace de alma"] = {
79957,
108415,
108446,
108447,
150297,
186144,
190614,
203409,
203436,
244051,
249929,
281541,
281542,
},
["Sello de Rectitud"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura de concentración"] = {
79963,
81455,
317920,
344220,
},
["Sello de Verdad"] = {
79972,
165745,
},
["Control mental de Zul'Gurub"] = {
79975,
},
["Invocar elementalista Guardatierra"] = {
79983,
},
["Sentinel Hill Skybox"] = {
80005,
},
["Summon Earthguard Elementalist (Reporting)"] = {
80008,
},
["Empapado de veneno"] = {
80011,
467918,
},
["Disparo de quimera: serpiente"] = {
80013,
},
["Expurgar veneno"] = {
80014,
},
["Regañar"] = {
80017,
221362,
301160,
},
["Morder red"] = {
80022,
},
["Filo sangrante"] = {
80028,
466860,
1215218,
1218318,
1229338,
},
["Tajo llameante"] = {
80031,
384597,
397011,
},
["Ira vengativa"] = {
80035,
327155,
},
["Erupción de magma"] = {
80038,
80039,
80052,
99572,
99573,
99580,
99581,
99582,
148139,
148147,
150764,
150776,
150777,
150783,
150784,
162296,
162297,
162340,
200481,
200509,
200591,
207292,
207294,
270365,
274005,
274012,
306788,
306789,
306794,
306820,
306898,
306899,
306900,
307205,
346209,
346210,
346212,
359051,
374366,
374367,
375547,
375557,
375890,
378141,
378828,
383061,
389357,
389366,
389368,
389390,
389725,
392019,
395349,
403101,
403110,
403112,
406593,
406594,
426778,
426782,
428971,
428988,
428991,
432277,
445048,
},
["Suciedad agitada"] = {
80040,
92788,
192297,
264867,
276684,
318836,
322788,
1220973,
1221160,
1247035,
},
["Prender fuego a tiki"] = {
80046,
},
["Soltar calavera"] = {
80049,
},
["Protocolo de veneno"] = {
80053,
80085,
},
["Ráfaga Crepuscular"] = {
80058,
106415,
},
["Deepholm - Mornorokk Event - Chain"] = {
80069,
},
["Red Streaks Firework (No Cast)"] = {
80072,
},
["Impacto de ciclón de huesos"] = {
80073,
},
["Red de tejido de hierro"] = {
80074,
},
["Robar comida de raptor"] = {
80080,
},
["Be Raptor: Create Burning Twig"] = {
80083,
},
["Bomba de veneno"] = {
80086,
80089,
80092,
124777,
124778,
124787,
192660,
255544,
255545,
255546,
266129,
266142,
266144,
340564,
340565,
340566,
419666,
1257178,
1257271,
1257272,
1257273,
},
["Throw Dice 01"] = {
80087,
},
["Teletransporte a las Cavernas Roca Negra"] = {
80088,
80090,
},
["Throw Dice 02"] = {
80091,
},
["Charco venenoso"] = {
80095,
80097,
96796,
107114,
213123,
213124,
213781,
213789,
213790,
215489,
215492,
222925,
223065,
224860,
225046,
225519,
295360,
},
["Cañón de Mekkatorque"] = {
80098,
},
["[DND] Yell"] = {
80099,
80100,
80104,
80105,
80106,
},
["Seleccionar"] = {
80101,
80147,
80197,
271450,
},
["[DND] Ping Mekkatorque"] = {
80107,
},
["Ramita ardiente"] = {
80108,
},
["Pasándose un poco"] = {
80109,
91951,
},
["Misiles de Mekkatorque"] = {
80110,
},
["Be Raptor: Create Gurubashi Skull"] = {
80111,
},
["Rockling Chain, Left Hand"] = {
80112,
},
["Rockling Chain, Right Hand"] = {
80113,
},
["Calavera Gurubashi"] = {
80114,
},
["Haz de Mekkatorque"] = {
80115,
80165,
80172,
},
["Rockling Chain, Main"] = {
80116,
},
["Be Raptor: Teleport In 1"] = {
80119,
},
["Be Raptor: Teleport In 2"] = {
80120,
},
["Be Raptor: Teleport In 3"] = {
80121,
},
["Be Raptor: Teleport In 4"] = {
80122,
},
["Be Raptor: Summon Raptor 2"] = {
80123,
},
["Be Raptor: Summon Raptor 3"] = {
80124,
},
["Be Raptor: Summon Raptor 4"] = {
80125,
},
["Goblin que lleva un cajón de la Horda"] = {
80126,
},
["Be Raptor: Teleport In (Master)"] = {
80131,
},
["Oscuridad desligada"] = {
80132,
},
["Agarre perforador"] = {
80145,
80155,
},
["Rayo de Mekkatorque"] = {
80148,
},
["Bomba química"] = {
80157,
80159,
463829,
463830,
},
["Perdiendo el equilibrio"] = {
80160,
152556,
},
["Nube química"] = {
80161,
80162,
80163,
80164,
},
["Cosmetic - Zap!"] = {
80170,
},
["Cosmetic - Zap! Right Hand"] = {
80171,
},
["Incendio de viñedo"] = {
80175,
80187,
},
["Emote State Stun (half speed)"] = {
80181,
105358,
},
["Agro a objetivos cercanos"] = {
80189,
80196,
82390,
82391,
},
["Be Raptor: Jindo Blast 2"] = {
80191,
},
["Be Raptor: Jindo Blast 3"] = {
80192,
},
["Be Raptor: Ride Vehicle Seat 2"] = {
80193,
},
["Be Raptor: Ride Vehicle Seat 3"] = {
80194,
},
["Manguera"] = {
80198,
430811,
430816,
430820,
432079,
},
["Haz de objetivo"] = {
80201,
133316,
176329,
},
["Flagelo furioso"] = {
80206,
80340,
100875,
122735,
164634,
},
["Faltriquera de comida de raptor"] = {
80210,
},
["Placeholder's Teleport"] = {
80211,
128798,
301063,
},
["Viento Seco"] = {
80215,
},
["Silenciarse"] = {
80217,
},
["¡Daño de Mekkatorque!"] = {
80220,
},
["Pegar fuerte"] = {
80221,
80222,
138413,
138414,
220986,
220987,
},
["Vapor"] = {
80223,
172087,
290554,
391237,
391238,
},
["Phase 2 Intro Aura"] = {
80224,
},
["Periodic Trigger Phase Aura (2)"] = {
80225,
},
["Sambino's Air Balloon Guardian Aura"] = {
80226,
},
["Cuerda para arrastrar naga muerto"] = {
80227,
},
["Presura demoníaca"] = {
80228,
80229,
},
["Cuerno de los ancestros"] = {
80230,
},
["Taxi - Thunder Bluff to Orgrimmar"] = {
80231,
},
["Transmutar: diamante de espíritu de las Sombras"] = {
80237,
},
["Estragos"] = {
80240,
194831,
194835,
335174,
},
["Tentacle Knockback (H)"] = {
80241,
},
["Invocar hipogrifo Plumaluna"] = {
80242,
},
["Transmutar: veraoro"] = {
80243,
},
["Transmutar: barra de pirium"] = {
80244,
},
["Transmutar: rubí inferno"] = {
80245,
},
["Transmutar: zafiro oceánico"] = {
80246,
},
["Transmutar: ambarina"] = {
80247,
},
["Transmutar: ojo de demonio"] = {
80248,
},
["Player Cast Tentacle Summon HORDE"] = {
80249,
},
["Transmutar: topacio de ascuas"] = {
80250,
},
["Transmutar: esmeralda onírica"] = {
80251,
},
["Summon Tentacle HORDE"] = {
80253,
},
["Find My Tentacle HORDE"] = {
80254,
},
["Teletransporte a: Infralar"] = {
80256,
80262,
},
["Tentacle vs. Turgore"] = {
80257,
},
["Ride Tentacle A HORDE"] = {
80258,
},
["Tentacle vs. Kurzel"] = {
80259,
},
["Ride Tentacle B HORDE"] = {
80260,
},
["Tentacle Slam HORDE"] = {
80261,
},
["Poción de hallazgo de tesoros"] = {
80263,
80726,
},
["Poción de ilusión"] = {
80265,
80269,
},
["Camuflaje de Talrendis"] = {
80266,
},
["Tentacle Knockback HORDE"] = {
80267,
},
["Saltar del puente"] = {
80273,
},
["Cosmetic - Troll Talking"] = {
80274,
},
["The Universal Key: Create Opened Mosh'Ogg Bounty"] = {
80277,
},
["Saltar del borde"] = {
80300,
},
["Saltar sobre Karsh"] = {
80303,
},
["Saltar sobre cavapozos"] = {
80305,
},
["Saltar hacia Obsidius"] = {
80320,
},
["Montar sobre vehículo de draco"] = {
80343,
103989,
},
["Descarga de fuego vil"] = {
80344,
104318,
138747,
150688,
175479,
180327,
191434,
228930,
234497,
237865,
242355,
247423,
251044,
334591,
340760,
342534,
423464,
464893,
1296875,
},
["Machacar cadena"] = {
80351,
},
["Desplazamiento temporal"] = {
80354,
99952,
99959,
167541,
167582,
178802,
178803,
207300,
220070,
220071,
225138,
225766,
225767,
225768,
225769,
225770,
225771,
225772,
288293,
383031,
419596,
435472,
435476,
},
["Bombing Run Protection Trigger"] = {
80364,
},
["Bombing Run Protection Effect"] = {
80366,
},
["Despejar poder del linaje"] = {
80373,
},
["Ultrasafe Personnel Launcher State"] = {
80381,
},
["Estofado de pordiosero"] = {
80384,
},
["Trizar racimo de cristal de jade"] = {
80389,
},
["Inspeccionar cañonero asesinado"] = {
80393,
},
["Ilusión"] = {
80396,
94632,
131784,
133119,
150036,
150054,
150077,
},
["Summoned Tunneler Transform"] = {
80407,
},
["Crear compuesto de enlace explosivo"] = {
80410,
},
["Invocar celador del anochecer Crepuscular"] = {
80412,
},
["Compuesto de enlace explosivo"] = {
80413,
},
["Tock Sprysprocket Goggle Transform"] = {
80414,
},
["Apply and Flash Dry: Explosive Bonding Compound Visual"] = {
80417,
},
["Inmunidad"] = {
80418,
255716,
330780,
1224583,
1311574,
1311637,
},
["Force Cast Ghoul Threat"] = {
80434,
},
["Inspect Fragmented Shell"] = {
80436,
},
["Take Him to the Earthcaller: Quest Accept"] = {
80439,
},
["Take Him to the Earthcaller: Resummon Flint Oremantle"] = {
80441,
},
["Sílex Mantomena"] = {
80442,
},
["Inspeccionar al capitán Aplastacráneos"] = {
80446,
},
["Estudiar"] = {
80451,
261856,
},
["Explosión de gravilla"] = {
80453,
},
["Compuesto de cristal de jade"] = {
80462,
},
["On /Wave Emote to Stolen Ram"] = {
80464,
},
["Muerte instantánea"] = {
80468,
99316,
101333,
102133,
118443,
190345,
195625,
213303,
233218,
419503,
420645,
456976,
1228328,
1290726,
},
["Ritual de Shadra"] = {
80469,
},
["White Braid Channel"] = {
80470,
83481,
},
["Poción de fuerza"] = {
80471,
},
["Tónico de salud"] = {
80473,
},
["Shadra Chopped - Goo Visual Green"] = {
80474,
},
["Marca de los Zarparrío"] = {
80475,
},
["Explosión (tiempo de lanzamiento)"] = {
80476,
},
["Poción terránea"] = {
80478,
},
["Poción volcánica"] = {
80481,
},
["Poción de concentración"] = {
80482,
},
["White Mist Retrieve Channel"] = {
80485,
},
["White Mist Expel Channel"] = {
80489,
},
["Poción de rejuvenecimiento poderosa"] = {
80490,
},
["Elixir de precisión imposible"] = {
80491,
},
["Elixir centelleante"] = {
80492,
134873,
},
["Elixir de velocidad poderosa"] = {
80493,
},
["Poción de maná mítica"] = {
80494,
},
["Poción de los tol'vir"] = {
80495,
},
["Poción de sangre de gólem"] = {
80496,
},
["Poción de sanación mítica"] = {
80498,
},
["¡Rana salvaje!"] = {
80499,
},
["Piedra de alquimista vinculavida"] = {
80508,
},
["Arrojar porquería"] = {
80512,
83012,
104717,
},
["Hacer papilla"] = {
80513,
},
["Frenesí inmortal"] = {
80514,
80515,
88616,
},
["Tentacle vs Samir (H)"] = {
80516,
},
["Tentacle vs Adarra (H)"] = {
80517,
},
["Tentacle vs Mack (H)"] = {
80518,
},
["Ride Tentacle D (H)"] = {
80519,
},
["Ride Tentacle E (H)"] = {
80520,
},
["Ride Tentacle F (H)"] = {
80521,
},
["Conducción ebria"] = {
80523,
},
["Invocar compuesto de cristal de jade"] = {
80524,
},
["Oceanic Broadhead Exlusion Aura"] = {
80526,
},
["Be Raptor: Alert Troll"] = {
80528,
},
["Be Raptor: Aggro Troll"] = {
80529,
},
["Be Raptor: Threat Aura"] = {
80530,
},
["Cuenta atrás de explosión gnoma"] = {
80531,
},
["Be Raptor: Player Invisibility"] = {
80533,
},
["Cebo de gusano"] = {
80534,
1250067,
1250232,
},
["Cosmetic - FlyWalkbackwards"] = {
80545,
},
["Explosión de bilis"] = {
80546,
268234,
},
["Designer Notes"] = {
80554,
80556,
80558,
},
["Filo de llamas"] = {
80561,
},
["Invocar contaminación viviente"] = {
80562,
},
["Ruptura de la tierra"] = {
80563,
},
["Taxi - Hammerfall to Revantusk"] = {
80568,
},
["Mímica"] = {
80569,
80570,
420814,
},
["Mind Fog Mirror Visual"] = {
80581,
80582,
80583,
},
["Kor's Base Dust"] = {
80584,
},
["Chaparrón de hojarrocas"] = {
80586,
80590,
},
["Azotar y machacar"] = {
80597,
213208,
},
["Invocar contendiente Gurubashi"] = {
80598,
82594,
},
["Rollin' And Trollin' - Oh I'm A Barrel"] = {
80599,
},
["Pisotón de llamas"] = {
80600,
81064,
99530,
404203,
404208,
404223,
425045,
},
["Gurubashi Challenge: Set Spell Template"] = {
80603,
},
["Mella malvada"] = {
80606,
},
["Paso entre llamas"] = {
80607,
},
["Invocar a Guijarro"] = {
80608,
80665,
92939,
},
["Planeo acuático"] = {
80610,
},
["Blue Ghost Visual"] = {
80611,
},
["Pisotón aplastante"] = {
80613,
126232,
131046,
139378,
166032,
182866,
182868,
218305,
224440,
224513,
228388,
232202,
232203,
254877,
329909,
343072,
372701,
395402,
395404,
395407,
417945,
1230619,
1230621,
1230634,
1231887,
1231890,
1231893,
},
["Bandera de desafío Gurubashi"] = {
80614,
},
["Filetear rape real"] = {
80615,
},
["Ácido muriático"] = {
80616,
},
["Barrido colosal"] = {
80618,
236387,
},
["White Mist Expel"] = {
80619,
},
["Recuperar niebla blanca"] = {
80620,
},
["Poder robado"] = {
80627,
211529,
211530,
211583,
211592,
214936,
241010,
273680,
363609,
363611,
387602,
387603,
387604,
387605,
448305,
},
["Grifo acelerador de Brazie"] = {
80628,
},
["Aceleración de montura voladora"] = {
80629,
},
["Tentacle Slam 01 HORDE"] = {
80630,
},
["Corazón frío"] = {
80631,
235599,
248397,
248406,
281208,
281209,
281210,
358109,
},
["Vanguard Ride Vehicle"] = {
80632,
},
["Mor'norokk Credit"] = {
80633,
},
["Fingido"] = {
80636,
},
["Toque abrasador"] = {
80638,
160111,
160112,
160354,
259829,
269644,
304820,
330397,
402824,
404694,
404703,
},
["Inside Forgeworks"] = {
80640,
},
["Carcaj de Keeshan"] = {
80642,
},
["Estalactita"] = {
80643,
80647,
80650,
80654,
80656,
81027,
81028,
81035,
133360,
133385,
133387,
133388,
133572,
133638,
238027,
238302,
451892,
1233017,
1233018,
1233019,
1233020,
1233021,
1233022,
},
["Sangrepiedra"] = {
80655,
280475,
1240171,
1240227,
1332071,
},
["Sharpbeak Taxi - Camp to Jintha'Alor"] = {
80657,
},
["Estandarte del Padre Pétreo"] = {
80658,
},
["Ácido Puntajaspe"] = {
80659,
80660,
},
["Stonefather's Boon: Stonefather's Banner Visual"] = {
80664,
},
["Aura guardiana de Guijarro"] = {
80666,
92613,
},
["Pebble Summon Aura"] = {
80667,
},
["El favor del Padre Pétreo"] = {
80668,
},
["Stonefather's Boon: Banner Hits Ground"] = {
80669,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Detect: Quest Invis Zone 2"] = {
80672,
80696,
83739,
89277,
91068,
92287,
},
["Battlemaiden Backup Quest Credit"] = {
80674,
},
["Componente de desprendimiento de rocas"] = {
80675,
},
["Submerge Bunny Phase - Horde"] = {
80677,
},
["Invocar empachacristales Puntajaspe"] = {
80678,
},
["Submerge Bunny Entrance - Master"] = {
80679,
},
["Pebble Crystal Event Credit"] = {
80680,
},
["Forcecast Summon Jaspertip Crystal-gorger"] = {
80686,
},
["Send Naga Spawn Event HORDE"] = {
80687,
},
["Guión de evento naga"] = {
80688,
},
["Picotormenta"] = {
80690,
84071,
218230,
},
["Ping Passengers"] = {
80691,
},
["Invocar transporte de orilla"] = {
80700,
},
["Sangre por todas partes"] = {
80701,
},
["Controlar ettin"] = {
80702,
80704,
},
["Deepholm - Interrogation Event - Chain"] = {
80706,
},
["Desaparición de ettin"] = {
80707,
},
["Invocar sirviente del viento"] = {
80708,
80709,
80710,
80711,
80712,
},
["Forcecast Wind Servants"] = {
80713,
80714,
},
["Shore Transport - Forcecast"] = {
80717,
},
["El peso de la corona"] = {
80718,
80722,
},
["Poción de Infralar"] = {
80725,
},
["Sentencia de ejecución"] = {
80727,
80728,
80729,
80736,
80738,
85176,
127314,
127324,
163250,
280483,
280484,
280486,
280492,
343527,
356759,
356766,
386579,
386581,
386593,
386594,
386595,
386596,
386597,
386598,
387113,
387200,
387212,
404745,
406919,
1234189,
1248983,
1248985,
1248994,
1249008,
1249024,
1249066,
1249067,
1249122,
1249123,
1249127,
1250839,
1260251,
1276368,
1276386,
1280159,
1283763,
},
["Ilustre gran maestro alquimista"] = {
80732,
},
["Sujetando un remo"] = {
80733,
81534,
},
["Invocar transporte en barco"] = {
80737,
},
["Levantar pedrusco gigante"] = {
80739,
},
["Ship Transport - Forcecast"] = {
80742,
},
["Bomba de barriga de Orgus"] = {
80746,
},
["Rocketway Takeoff"] = {
80749,
97256,
},
["Invocar transporte de cohetepista"] = {
80751,
80793,
80822,
80840,
80865,
80866,
80867,
80896,
80897,
80898,
80899,
80900,
80901,
80902,
80903,
80904,
80905,
80906,
80907,
80908,
},
["Departure Aura, Org Exchange"] = {
80752,
},
["Quemar a Shadra"] = {
80753,
},
["Defunción de Bartholomew"] = {
80754,
},
["Cortar Shadra"] = {
80755,
},
["Hardwrench Instakill Shot"] = {
80756,
},
["Bajar de objetivo"] = {
80757,
85894,
},
["Pastel sucio de los Páramos del Poniente"] = {
80760,
},
["Espíritu de Forjainquina"] = {
80762,
},
["Espíritu de Coramartillo"] = {
80763,
},
["Espíritu de Puñofundido"] = {
80764,
},
["Espíritu de Thaurissan"] = {
80766,
},
["Espíritu de Ferroestrella"] = {
80767,
},
["Espíritu de Yunque Colérico"] = {
80768,
},
["Espíritu de Forjatiniebla"] = {
80769,
},
["Espíritu de Ojoardiente"] = {
80770,
},
["Departure Aura, South End"] = {
80774,
},
["Departure Aura, Gallywix Exchange"] = {
80775,
},
["Departure Aura, North Exchange"] = {
80777,
},
["Departure Aura, North End"] = {
80779,
},
["Alimentar picovaja adiestrado"] = {
80782,
},
["[DND] Summon Technician"] = {
80783,
80823,
},
["Shatter Them!: Summon Deadly Crystalgazer"] = {
80784,
},
["Invocar al negociador"] = {
80786,
},
["Escoltando al negociador"] = {
80788,
},
["Alas de Hir'eek"] = {
80789,
},
["Force Player to Summon Negotiator"] = {
80790,
},
["Backdoor Dealings: Ride Bat"] = {
80791,
},
["Backdoor Dealings: Reverse Cast Ride Bat"] = {
80792,
},
["Disminuir velocidad"] = {
80795,
},
["Forcecast Speed Boost"] = {
80796,
},
["Generic Quest Invisibility 5"] = {
80797,
},
["Fisura de lava"] = {
80798,
80803,
},
["Forcecast Slow Speed"] = {
80799,
},
["Charco de lava"] = {
80801,
90391,
90406,
93519,
93547,
93682,
93721,
94340,
98378,
98712,
98870,
98871,
123967,
131096,
145621,
145622,
153523,
212899,
229402,
370034,
370036,
370042,
370049,
371504,
371514,
393562,
393563,
396748,
401368,
401374,
404848,
412199,
449337,
454810,
458662,
464198,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 1"] = {
80802,
},
["Ride Vehicle Rocketway"] = {
80804,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 2"] = {
80805,
},
["Cosmetic - Alpha State 0%"] = {
80808,
168396,
},
["Force Cue: Medicine Man"] = {
80809,
},
["Cue Comment: Medicine Man"] = {
80810,
},
["Backdoor Dealings: Summon Zanzil"] = {
80811,
},
["Backdoor Dealings: Summon Jin'do"] = {
80812,
},
["Backdoor Dealings: Forcecast Summon Trolls"] = {
80813,
},
["Backdoor Dealings: Force Summon Wings of Hir'eek and Credit"] = {
80814,
},
["Apply Quest Invis Zone 4"] = {
80816,
84183,
90117,
90829,
92290,
},
["Detect: Quest Invis Zone 3"] = {
80817,
83989,
89957,
91069,
92289,
},
["Detect: Quest Invis Zone 4"] = {
80818,
84184,
90115,
91070,
92291,
},
["Paso del bosque"] = {
80820,
},
["Tronco del bosque"] = {
80821,
},
["Cue Comment: Long Life"] = {
80825,
},
["Cue Comment: Warchief"] = {
80826,
},
["Force Cue: Long Life"] = {
80827,
},
["Force Cue: Warchief"] = {
80828,
},
["[DND] Summon"] = {
80829,
213432,
},
["Through the Troll Hole: Portal to ZG"] = {
80830,
},
["Cue: Spawn Warchief"] = {
80832,
},
["Force Cue: Spawn Warchief"] = {
80833,
},
["Aprendiz arqueólogo"] = {
80836,
},
["High Priestess Jeklik: Jeklik Dead Visual"] = {
80837,
},
["High Priestess Jeklik: Jeklik Healing Visual"] = {
80838,
},
["Aura secreta de Zanzil"] = {
80839,
},
["High Priestess Jeklik: AOE Credit"] = {
80841,
},
["Invocar a Mor'ghor"] = {
80842,
},
["Rayo de luna"] = {
80843,
82109,
145312,
},
["High Priestess Jeklik: Troll Explosion"] = {
80844,
},
["High Priestess Jeklik: Bone"] = {
80845,
},
["High Priestess Jeklik: Meat"] = {
80846,
},
["High Priestess Jeklik: Bloody Meat"] = {
80847,
},
["Suspensión hiperacelerada"] = {
80848,
},
["Rocket Explode Aura"] = {
80851,
},
["Generic Quest Invisibility 10"] = {
80852,
},
["High Priestess Jeklik: Zanzil Teleport 05"] = {
80853,
},
["High Priestess Jeklik: Teleport Jeklik"] = {
80854,
},
["Cohetes de carro de munición"] = {
80855,
},
["Elixir de Zanzil"] = {
80856,
80924,
81073,
83864,
83867,
},
["Cosmetic Orange Glow"] = {
80857,
},
["Summon Mor'ghor Goon 1"] = {
80858,
},
["Summon Mor'ghor Goon 2"] = {
80859,
},
["Force Player to Summon Warchief"] = {
80862,
},
["Tiempo de reutilización: criatura especial 2 (25 s)"] = {
80864,
136938,
},
["Cebo de ojo de venado"] = {
80868,
},
["Haz de Suspensión hiperacelerada"] = {
80869,
},
["Concesión de Thaurissan"] = {
80871,
},
["Concesión de Ojoardiente"] = {
80872,
},
["Concesión de Forjatiniebla"] = {
80873,
},
["Concesión de Yunque Colérico"] = {
80874,
},
["Concesión de Ferroestrella"] = {
80875,
},
["Concesión de Puñofundido"] = {
80876,
},
["Concesión de Coramartillo"] = {
80877,
},
["Concesión de Forjainquina"] = {
80878,
},
["High Priestess Jeklik: Zanzil Threat"] = {
80880,
},
["Pistola de rayos de zapador"] = {
80881,
},
["High Priestess Jeklik: Zanzil Teleport 04"] = {
80882,
},
["High Priestess Jeklik: Zanzil Teleport 03"] = {
80883,
},
["High Priestess Jeklik: Zanzil Teleport 02"] = {
80884,
},
["High Priestess Jeklik: Zanzil Teleport 01"] = {
80885,
},
["Liberar a Danforth"] = {
80887,
},
["High Priestess Jeklik: Force Face Jeklik"] = {
80888,
},
["Invocar a Messner"] = {
80893,
},
["Fragmentos de cristal"] = {
80895,
80912,
80913,
92116,
92117,
92122,
159030,
159031,
160284,
160285,
178515,
178516,
194209,
216981,
216987,
216990,
220603,
220604,
220605,
220607,
220609,
220611,
323001,
357657,
422250,
422272,
422273,
422294,
},
["Cue Mor'Ghor Negotiations"] = {
80909,
},
["Force Cue: Mor'ghor Start"] = {
80910,
},
["Plunging Into Zul'Gurub: Portal to Venoxis"] = {
80914,
},
["Baba de caracol"] = {
80917,
},
["High Priest Venoxis: Force Face Venoxis"] = {
80923,
},
["Redridge Team Aura"] = {
80925,
},
["Estado de escudo de trogg"] = {
80928,
},
["Mark Master as Desummoned"] = {
80929,
},
["High Priest Venoxis: Venoxis Dead Visual"] = {
80931,
},
["High Priest Venoxis: Venoxis Healing Visual"] = {
80932,
},
["High Priest Venoxis: Zanzil Teleport 01"] = {
80934,
},
["High Priest Venoxis: Zanzil Teleport 02"] = {
80935,
},
["High Priest Venoxis: Zanzil Teleport 03"] = {
80936,
},
["High Priest Venoxis: Zanzil Teleport 04"] = {
80937,
},
["High Priest Venoxis: Zanzil Teleport 05"] = {
80938,
},
["High Priest Venoxis: Teleport Venoxis"] = {
80939,
},
["Invocar a Jorgensen"] = {
80940,
81447,
81552,
},
["Invocar a Krakauer"] = {
80941,
},
["Invocar a Danforth"] = {
80943,
},
["Arrojar hongo"] = {
80944,
},
["Murciélago petrificado"] = {
80945,
},
["Summon Feathermoon Hippogryph - Return"] = {
80946,
},
["Cuchillo para filetear de Razgar"] = {
80948,
},
["Dirigible de paseo Malallave"] = {
80949,
},
["Remove Negotiator Aura"] = {
80950,
},
["Force Petrified Bat"] = {
80952,
},
["Carga atronadora"] = {
80953,
80954,
80957,
316499,
316503,
316508,
},
["High Priest Venoxis: Teleport Out H"] = {
80955,
},
["High Priest Venoxis: Summon Balloon"] = {
80956,
},
["Gigante petrificado"] = {
80958,
},
["Noqueado"] = {
80959,
148030,
200565,
213899,
235596,
449661,
457094,
1224526,
1227179,
1253314,
},
["High Priest Venoxis: Forcecast Summon Rescue Vehicle"] = {
80960,
},
["High Priest Venoxis: Summon Hexxer"] = {
80961,
},
["Matar pez piedra dorado"] = {
80962,
},
["Maldición de los Legashi"] = {
80966,
},
["Fetiche de Chabal"] = {
80985,
},
["Tromba de llamas"] = {
80986,
80993,
80996,
137704,
137705,
455933,
455935,
455936,
},
["Juego de parches Venaprofunda"] = {
80987,
},
["Convocar dragón feérico"] = {
80989,
},
["Invocar a saboteador"] = {
80994,
},
["Convocar gigante montés salvaje"] = {
80995,
},
["Convocar una reunión"] = {
81000,
},
["Ira de Jin'do"] = {
81002,
},
["Apply Quest Invis Zone 5"] = {
81003,
84240,
90119,
92292,
},
["Detect: Quest Invis Zone 5"] = {
81004,
84241,
86749,
90116,
92293,
},
["Hadouken"] = {
81005,
},
["Llamarada de las Sombras"] = {
81007,
195401,
},
["Apply Quest Invis Zone 6"] = {
81009,
84449,
},
["Detect: Quest Invis Zone 6"] = {
81010,
84450,
},
["Trabazón de Jin'do"] = {
81011,
},
["High Priest Venoxis: Jin'do's Teleport"] = {
81012,
},
["Patada dragón llameante"] = {
81014,
},
["Apply Quest Invis Zone 7"] = {
81018,
84684,
},
["Detect: Quest Invis Zone 7"] = {
81019,
84685,
},
["Gigante petrificado 2"] = {
81025,
},
["Salpicadura de mar"] = {
81026,
},
["Chispa de llamarada de las Sombras"] = {
81031,
},
["See Quest Invis 10"] = {
81032,
83936,
84891,
85088,
85355,
85484,
85805,
85808,
86835,
87006,
87176,
87424,
87468,
87690,
87820,
88144,
88475,
88582,
89536,
89699,
90836,
96876,
98538,
102399,
106471,
108844,
114735,
124237,
129212,
131436,
149130,
151349,
},
["Nova tóxica"] = {
81039,
},
["Sack Carry State"] = {
81041,
},
["Tajo de cuchilla"] = {
81043,
135892,
},
["Mordisco presuroso"] = {
81045,
81046,
},
["Quemadura hirviente"] = {
81049,
},
["Golpe abrasador"] = {
81050,
164364,
470635,
},
["Golpe de láser"] = {
81063,
81065,
81066,
81067,
144456,
},
["Ritual de Tarak"] = {
81071,
},
["Explosión de eco"] = {
81072,
},
["Soltar elixir de Zanzil"] = {
81078,
},
["Apply Quest Invis Zone 8"] = {
81079,
84705,
},
["Detect: Quest Invis Zone 8"] = {
81080,
84706,
},
["Cadenas de crueldad"] = {
81081,
81085,
},
["Trogg Mushroom Shield, Red (Arm)"] = {
81083,
},
["Trogg Mushroom Shield, White (Arm)"] = {
81084,
},
["Trogg Mushroom Shield, White (Back)"] = {
81086,
},
["Niebla roja"] = {
81095,
81096,
84510,
214638,
302455,
1265789,
},
["Empuñadura de titán: Furia enfocada"] = {
81099,
},
["Cueracero"] = {
81122,
},
["Camera Transform - Vashj'ir Submarine"] = {
81124,
},
["Teleport Camera Vehicle"] = {
81129,
},
["Desgarrar tierra"] = {
81133,
},
["Plaga carmesí"] = {
81136,
81141,
},
["Grogui"] = {
81153,
},
["Battlefront Triage: Loot FX"] = {
81154,
},
["Mensaje de equipo panadero"] = {
81155,
},
["Chains A Lightning"] = {
81158,
},
["Chains A Steel"] = {
81159,
},
["Summon HORDE Submarine Camera Bunny"] = {
81160,
},
["Baker Team Broadcast Master"] = {
81161,
},
["Órdenes a la llama"] = {
81171,
81172,
81186,
81188,
87578,
87579,
87582,
176753,
},
["Chains B Steel"] = {
81174,
},
["Chains B Lightning"] = {
81175,
},
["Chains C Steel"] = {
81176,
},
["Chains C Lightning"] = {
81177,
},
["Niebla de memoria"] = {
81178,
},
["Plumaligera"] = {
81179,
},
["Invocar a Zaela"] = {
81180,
},
["Estallido de aire"] = {
81181,
83492,
},
["Invocar a Gorthul"] = {
81182,
},
["Trono de Nefarius"] = {
81183,
},
["Blandón enano"] = {
81184,
},
["Teletransporte al Trono de las Mareas"] = {
81185,
81187,
},
["Cue Zaela to Approach"] = {
81189,
},
["Force Cue: Zaela Approach"] = {
81190,
},
["Angustia implacable"] = {
81193,
122832,
},
["Destrucción flameante"] = {
81194,
81527,
81528,
82131,
82132,
82133,
82722,
218642,
218650,
218654,
248763,
248765,
248766,
},
["Cue Zaela Quest Completion Comment"] = {
81197,
},
["Electrocutar"] = {
81198,
81272,
88427,
126350,
189509,
206642,
206647,
267013,
267278,
267521,
267526,
291132,
},
["Ilustre gran maestro peletero"] = {
81200,
},
["Apply Quest Invis Zone 9"] = {
81201,
84710,
},
["Detect: Quest Invis Zone 9"] = {
81202,
84711,
},
["I am a Fake Flight Master"] = {
81204,
281877,
291836,
},
["Marca de los Zarpaleña"] = {
81211,
},
["Millhouse Safe Check"] = {
81213,
},
["Cegar cría"] = {
81214,
},
["Crecimiento elemental"] = {
81215,
},
["Emborronar"] = {
81216,
177566,
},
["Poción en mano"] = {
81217,
},
["Mezcla especial de Tigule"] = {
81220,
},
["Aplicar mezcla"] = {
81221,
},
["Lorvarius' Whirly-wind, Clean"] = {
81222,
},
["Lorvarius' Whirly-wind, Red"] = {
81223,
},
["Toxina silítida"] = {
81224,
},
["Lorvarius' Whirly-wind, Summoned Clean"] = {
81225,
},
["Whirly-wind Guardian Aura"] = {
81226,
},
["Potenciación rúnica"] = {
81229,
193486,
197892,
},
["Rotura de puerta"] = {
81232,
},
["Absorb Fire Reverse Cast"] = {
81233,
},
["Cinta de Keeshan"] = {
81234,
},
["Ring Wyrm Knockback"] = {
81235,
},
["Ring Wyrm Charge"] = {
81237,
},
["Cosmetic - State Dead"] = {
81238,
},
["Apply Quest Invis Zone 10"] = {
81240,
81242,
84938,
96314,
},
["Detect: Quest Invis Zone 10"] = {
81241,
81255,
84937,
},
["Invocar bote de río de Keeshan"] = {
81243,
},
["Orco que lleva unos troncos"] = {
81245,
},
["Cosmetic - Desecration"] = {
81247,
},
["Cosmetic - Desecration (scale x0.5)"] = {
81250,
},
["Lleno de carne"] = {
81252,
},
["Riverboat Trigger 01"] = {
81257,
},
["Riverboat Trigger 02"] = {
81258,
},
["Motor de barco de Messner"] = {
81260,
},
["Floración"] = {
81262,
81269,
145205,
220184,
228952,
418227,
423710,
423714,
423717,
426692,
429570,
429573,
429575,
429860,
1232285,
},
["Riverboat Trigger 03"] = {
81263,
},
["Riverboat Trigger 04"] = {
81264,
},
["Riverboat Quest Credit"] = {
81265,
},
["Apply Quest Invis Zone 11"] = {
81266,
85038,
},
["Detect: Quest Invis Zone 11"] = {
81267,
85039,
},
["Update Player Aura"] = {
81270,
},
["Poción en cadera"] = {
81271,
},
["Diablo de polvo"] = {
81276,
},
["Ráfaga de sangre"] = {
81280,
269795,
269907,
269908,
269911,
269916,
269924,
272941,
272942,
278637,
278641,
},
["Crecimiento fúngico"] = {
81281,
164717,
169945,
287402,
414091,
452699,
452702,
1242750,
1242753,
1242758,
1280213,
1295745,
1299484,
1299485,
1299486,
},
["Venado"] = {
81284,
},
["Llamar a Umbraluna"] = {
81293,
},
["Hora del martillo"] = {
81295,
81296,
123974,
170615,
170618,
209229,
},
["Enjambre de arañas"] = {
81302,
440387,
},
["Evolución fúngica"] = {
81304,
159666,
159692,
159702,
159715,
},
["Ráfaga de rocas"] = {
81305,
81306,
190008,
},
["Invocar horror fúngico"] = {
81307,
},
["Forcecast Summon Fungal Horror"] = {
81308,
},
["Getting In With the Bloodsail: Set Bloodsail Faction Friendly"] = {
81310,
},
["Looks Like a Tauren Pirate to Me: Bossy's Sacrifice"] = {
81311,
},
["Looks Like a Tauren Pirate to Me: Bossy Death"] = {
81313,
},
["Looks Like a Tauren Pirate to Me: Create Hat"] = {
81315,
},
["Explosión de champitumba"] = {
81318,
},
["Champiexplosión"] = {
81319,
},
["Lanzar champiexplosión"] = {
81320,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 1"] = {
81321,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 2"] = {
81322,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 1"] = {
81323,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 2"] = {
81324,
},
["Quest - Kick Seahorn's Head"] = {
81329,
},
["Poder de los Baldíos Helados"] = {
81333,
343252,
},
["CustomSpell03"] = {
81341,
212632,
},
["Colocar seforio"] = {
81342,
81365,
82585,
},
["Close Escort: Earthen Catapult - FX Master"] = {
81344,
},
["Paquete de campo de la Compañía Bravo"] = {
81345,
81373,
81462,
82580,
82587,
},
["Swabbing Duty: Summon Stain"] = {
81346,
},
["Swabbing Duty: Summon Controller"] = {
81347,
},
["Fregar la cubierta"] = {
81349,
},
["Pillar Shake"] = {
81350,
},
["Trogg caído"] = {
81352,
},
["Swabbing Duty: Mop Stain"] = {
81353,
},
["Aura de Marca del cazador"] = {
81355,
446883,
},
["Swabbing Duty: Credit"] = {
81357,
},
["Lovarius Return Ping"] = {
81359,
},
["Rockcandy Escort Credit"] = {
81360,
},
["Submarine Explosion 00"] = {
81364,
},
["Distracción"] = {
81366,
81369,
82578,
194424,
227513,
255526,
},
["Crear distracción"] = {
81367,
211036,
},
["Ping carruaje"] = {
81368,
},
["Visual de Distracción"] = {
81370,
},
["Cloroformo"] = {
81371,
81372,
82579,
1262834,
1262835,
1262838,
},
["Veneno Alaorgullo"] = {
81376,
},
["Phase 21 - HORDE Neptulon Event"] = {
81377,
},
["Golpe con salto"] = {
81378,
157922,
157923,
157925,
157926,
161906,
},
["El martillo del dolor"] = {
81419,
},
["Salto 1"] = {
81421,
},
["Salto 2"] = {
81422,
405463,
},
["Salto 3"] = {
81423,
405464,
},
["Forcecast Gunship Jump 01"] = {
81424,
},
["Forcecast Gunship Jump 02"] = {
81425,
},
["Detectar Sigilo"] = {
81426,
},
["Retórica"] = {
81427,
},
["Canto de persuasión"] = {
81428,
},
["Corazón helado"] = {
81430,
288424,
288425,
288426,
356364,
},
["Summon Surface to Other Surface Transport"] = {
81432,
},
["The Bane of Many a Pirate: Summon Lime Thief"] = {
81443,
},
["Marcar montaraz"] = {
81446,
},
["Desaparición de Jorgensen"] = {
81458,
},
["Golpe feroz"] = {
81460,
293580,
341349,
},
["Tormenta de polvo"] = {
81463,
81508,
107675,
107677,
107682,
340831,
340832,
412387,
412388,
412390,
412391,
},
["Generic Quest Invisibility 1 (Break on Combat)"] = {
81464,
},
["Teletransporte ninja"] = {
81465,
},
["Ninja Teleport Effect"] = {
81466,
},
["Intuición de Certero"] = {
81471,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Speed Boost, Improved"] = {
81492,
},
["Slow Speed, Improved"] = {
81494,
},
["Apply Quest Invis Zone 12"] = {
81496,
85089,
},
["Detect: Quest Invis Zone 12"] = {
81497,
85090,
95468,
},
["Our Mortal Enemies: Dead-Eye Area Aura"] = {
81498,
},
["Our Mortal Enemies: Cancel Dead-Eye Area Aura"] = {
81501,
},
["Dispositivo de distribución de lodo"] = {
81503,
},
["Pulverizador de lodo"] = {
81504,
298904,
301760,
},
["Trituradora de soporte lanzada con cohete"] = {
81505,
},
["¡Fuego!"] = {
81506,
81541,
125611,
132971,
133364,
141844,
141845,
141846,
143219,
143220,
143222,
277963,
279654,
313286,
411227,
434051,
434114,
442363,
442364,
443908,
443909,
1214601,
1216521,
},
["Efecto de ¡Fuego!"] = {
81507,
81540,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 2)"] = {
81509,
},
["Preparados..."] = {
81513,
},
["Apuntar..."] = {
81514,
},
["Abriendo cercado de contención Roca Negra"] = {
81515,
},
["Onyxia Start Fight 1 Periodic"] = {
81516,
},
["Onyxia Start Fight 2 Effect"] = {
81517,
},
["Nazgrim Ice Shatter"] = {
81520,
},
["Ice Shard Shatter 00"] = {
81522,
},
["Ice Shard Shatter 01"] = {
81523,
},
["Ol' Blasty: Credit"] = {
81524,
},
["Erunak's Naga Retrival"] = {
81525,
},
["Choque de suelo"] = {
81530,
},
["Periodically Refresh Naga Aura"] = {
81533,
},
["Invocar paquete de rocaramelos"] = {
81535,
},
["Blaze Periodic Trigger"] = {
81536,
82136,
82182,
},
["Barco de ataque Velasangre"] = {
81537,
},
["Rockcandy Guardian Aura"] = {
81539,
},
["Cloroformo utilizado"] = {
81544,
},
["Distracción utilizada"] = {
81545,
},
["Rockcandy Completion Ping"] = {
81546,
},
["Camuflaje utilizado"] = {
81547,
},
["Mod Aura Vision, Quest Zone-Specific 01"] = {
81548,
91870,
92551,
94623,
},
["Respect for the Fallen: Loot FX - Feero Ironhand"] = {
81550,
},
["Cancelar camuflaje"] = {
81554,
},
["Cosmetic - Tree Fire 2 (With Sound)"] = {
81555,
},
["Órdenes a las Sombras"] = {
81556,
81557,
81558,
81559,
87574,
87575,
87583,
},
["Phase 21 to Normal"] = {
81564,
},
["Absorb Shadow Reverse Cast"] = {
81565,
},
["Absorber Sombras"] = {
81566,
},
["Volver a la orilla"] = {
81570,
274196,
274494,
},
["Sombras desatadas"] = {
81571,
194093,
325594,
377814,
},
["Aliento rugidor"] = {
81573,
},
["Apply Quest Invis Zone 13"] = {
81580,
85319,
},
["Detect: Quest Invis Zone 13"] = {
81581,
85320,
},
["Nefarian Phase 2 Health Aura"] = {
81582,
},
["Apply Quest Invis Zone 14"] = {
81583,
85368,
},
["Detect: Quest Invis Zone 14"] = {
81584,
85369,
},
["Lanzar hueso"] = {
81586,
202104,
260136,
279786,
279791,
370598,
1229728,
1229729,
},
["Cámara del Valle de Render"] = {
81607,
},
["Red de trogg de piedra"] = {
81608,
},
["Naz'jar Camera Bunny Beam"] = {
81610,
},
["Invocar partidario en corrupción"] = {
81611,
81618,
81628,
82712,
82713,
},
["Invocar guerrero Faucedraco"] = {
81612,
81647,
},
["Reverse Cast Ride Camera Bunny (Seat 2)"] = {
81616,
84311,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
},
["Render's Valley Camera (Ride Aura)"] = {
81619,
},
["Detonation Quest Credit"] = {
81620,
},
["Teletransporte al Cañón del Viento Calizo"] = {
81621,
},
["Close Escort: Summon Earthen Catapult"] = {
81622,
},
["Making Mutiny: Trigger 1"] = {
81623,
},
["Guerrero Faucedraco"] = {
81624,
},
["Veneno viscoso"] = {
81630,
1245286,
},
["Deflagración de Valle de Render (GRANDE)"] = {
81631,
},
["Tromba de cristal"] = {
81634,
81637,
81638,
86881,
92012,
216300,
216306,
216308,
1298266,
1298267,
1298268,
},
["Deflagración de Valle de Render (NUCLEAR)"] = {
81639,
},
["Making Mutiny: Trigger 2"] = {
81640,
},
["Neptulon Beam 01"] = {
81641,
},
["Apéndice polvoriento"] = {
81642,
81643,
81644,
81646,
81652,
81673,
83856,
83857,
134556,
359829,
},
["Chamán Faucedraco"] = {
81645,
},
["Force Cue: Summon Warrior Male"] = {
81649,
},
["Erizapúas"] = {
81653,
},
["Disparo torpe"] = {
81654,
},
["Smokey Skybox"] = {
81663,
},
["Dominion Determine Farthest Portal Stalker"] = {
81664,
},
["Summon Dominion Stalker (North)"] = {
81665,
},
["Force Cue: Summon Warrior Female"] = {
81676,
},
["Invocar a chamán Faucedraco"] = {
81684,
81686,
},
["Colisión en corrupción"] = {
81685,
81689,
},
["Force Cue: Summon Shaman Male"] = {
81687,
},
["Force Cue: Summon Shaman Female"] = {
81688,
},
["Cuernoespín"] = {
81691,
},
["Guerrero Faucedraco liberado o muerto"] = {
81692,
},
["Chamán Faucedraco liberado o muerto"] = {
81693,
},
["Brashtide Crew: Transform John"] = {
81696,
},
["Brashtide Crew: Transform Shawn"] = {
81697,
},
["Brashtide Crew: Transform Mary"] = {
81698,
},
["Brashtide Crew: Transform Back to Human"] = {
81699,
},
["Arcángel"] = {
81700,
84594,
197862,
},
["Solución de curtido"] = {
81702,
81704,
},
["Tanning Solution Periodic Trigger"] = {
81703,
},
["Tajo a la cabellera"] = {
81705,
},
["Ira venenosa"] = {
81706,
},
["Dominion Portal Beam"] = {
81709,
},
["Fractura"] = {
81710,
81711,
146744,
146899,
146901,
146906,
147200,
147201,
147202,
147203,
148513,
148514,
163208,
163209,
163214,
170892,
170893,
170894,
191435,
193505,
198752,
198891,
225919,
225921,
227202,
263642,
370763,
385331,
398447,
398448,
398449,
398450,
398451,
400381,
427361,
1222337,
1222365,
1241833,
1241837,
1241856,
1241908,
1241940,
1241999,
1242224,
1242257,
},
["Depravación"] = {
81713,
},
["Matasombras bio-óptico reforzado"] = {
81714,
},
["Matasombras bio-óptico especializado"] = {
81715,
},
["Matasombras bio-óptico mortal"] = {
81716,
},
["Generic Quest Invisibility 14"] = {
81717,
86877,
},
["Matasombras bio-ópticos energizado"] = {
81720,
},
["Matasombras bio-óptico ágil"] = {
81722,
},
["Matasombras bio-óptico de camuflaje"] = {
81724,
},
["Matasombras bio-óptico de peso ligero"] = {
81725,
},
["Generic Quest Invisibility Detection 14"] = {
81742,
},
["Doublerum: Apply Phase Aura with Boom"] = {
81743,
},
["Horda"] = {
81744,
193864,
195838,
244530,
245597,
280669,
285861,
},
["Summon Dominion Stalker (East)"] = {
81745,
},
["Summon Dominion Stalker (South)"] = {
81746,
},
["Summon Dominion Stalker (West)"] = {
81747,
},
["Alianza"] = {
81748,
193863,
195843,
227577,
244529,
273398,
285860,
},
["Expiación"] = {
81749,
81751,
94472,
194384,
195178,
292010,
292011,
331836,
346703,
451513,
451577,
451769,
},
["Dominion Portal Trigger"] = {
81752,
},
["Sangre del dios antiguo derramada"] = {
81757,
81761,
81771,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Llamarada de linterna"] = {
81767,
},
["Worgen Combat Transform FX"] = {
81768,
108142,
},
["Sonido estático"] = {
81769,
},
["Piedra de trueno"] = {
81770,
},
["Horas extra"] = {
81772,
},
["Explosión de final"] = {
81774,
},
["Mordedura corrupta"] = {
81775,
81777,
102224,
102226,
260147,
},
["Abrir resguardo de Ilgalar"] = {
81776,
},
["Trial of the Crypt: Set Argent Dawn Faction To Min Revered"] = {
81778,
},
["Invocar dracoleón"] = {
81779,
262172,
262183,
},
["Force Cast Summon Wyvern"] = {
81780,
},
["Damsel's Bad Luck: Summon Boarding Bunny"] = {
81783,
},
["Damsel's Bad Luck: Summon Disembarking Bunny"] = {
81784,
},
["Damsel's Bad Luck: Force Board"] = {
81785,
},
["Damsel's Bad Luck: Force Disembark"] = {
81786,
},
["Damsel's Bad Luck: Rope Visual"] = {
81787,
},
["Damsel's Bad Luck: Force Rope"] = {
81788,
},
["Damsel's Bad Luck: Cancel Rope"] = {
81789,
},
["¡Por Gilneas!"] = {
81790,
},
["Doane Credit"] = {
81791,
},
["Detect: Quest Invis Zone 15"] = {
81794,
85513,
},
["Apply Quest Invis Zone 15"] = {
81795,
85514,
},
["Teleport (LF)"] = {
81796,
},
["Teleport (RF)"] = {
81798,
},
["Teleport (RB)"] = {
81799,
},
["Teleport (LB)"] = {
81800,
},
["Carga apaleadora"] = {
81801,
81816,
81828,
},
["Detect: Quest Invis Zone 16"] = {
81804,
85598,
},
["Apply Quest Invis Zone 16"] = {
81805,
81806,
85599,
},
["Invocar tanque de asedio de la Compañía Bravo"] = {
81808,
},
["Haz de tierra"] = {
81810,
},
["Summon Spirit of Farseer Gadra Timer Aura"] = {
81811,
},
["Visión de espíritu 3"] = {
81812,
},
["Make Interactible Cone"] = {
81813,
},
["AoBB: Cannon Fire NE 01"] = {
81815,
},
["AoBB: Cannon Fire NE 02"] = {
81818,
},
["AoBB: Cannon Fire NE 03"] = {
81819,
},
["Reverse Cast Ride Camera Bunny (Seat 3)"] = {
81820,
84301,
},
["AoBB: Cannon Fire NW 01"] = {
81821,
},
["AoBB: Cannon Fire NW 02"] = {
81822,
},
["AoBB: Cannon Fire NW 03"] = {
81823,
},
["Ride Camera - Seat 3"] = {
81824,
84780,
98707,
},
["AoBB: Cannon Fire SW 01"] = {
81825,
},
["AoBB: Cannon Fire SW 02"] = {
81826,
},
["AoBB: Cannon Fire SW 03"] = {
81827,
},
["Corrupción: dolencia"] = {
81829,
81831,
82235,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 08"] = {
81832,
},
["AoBB: Cannon Fire from Cape"] = {
81833,
},
["Dirigirse a dirección aleatoria"] = {
81834,
1261762,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Corrupción: acelerada"] = {
81836,
81943,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["Thrashing Charge Teleport"] = {
81838,
81839,
81864,
},
["Ride Submarine Chase Vehicle"] = {
81849,
},
["Mella de Cuernomarino"] = {
81850,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 15"] = {
81859,
},
["Alliance Submarine Camera Tracking Beam"] = {
81860,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 17"] = {
81862,
},
["Anim Kit Replacement"] = {
81865,
},
["Horde Submarine Camera Tracking Beam"] = {
81867,
},
["Invocar hipogrifo"] = {
81877,
229743,
279480,
285745,
311750,
337767,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Update Interactions"] = {
81882,
94482,
95926,
107829,
111845,
125433,
134730,
},
["Invocar alfazaque"] = {
82188,
82190,
},
["The Final Voyage of the Brashtide: Summon Wind Rider"] = {
81883,
},
["Final Voyage of the Brashtide: Explosives Impact"] = {
81885,
},
["Lanzar bombas de mano"] = {
81886,
},
["Volver a Bahía del Botín"] = {
81887,
},
["Summon Camera Channel Test Case"] = {
81889,
},
["Final Voyage of the Brashtide: Force AoBB Phase"] = {
81890,
},
["Final Voyage of the Brashtide: Strip AoBB Phase Aura"] = {
81891,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 19"] = {
81892,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 21"] = {
81893,
},
["Final Voyage of the Brashtide: Explosives Effect"] = {
81895,
},
["Wyvern Exit Spell"] = {
81896,
},
["Apply Quest Invis Zone 17"] = {
81897,
},
["Detect: Quest Invis Zone 17"] = {
81898,
},
["Bloodsail's End: Summon Explosion 01"] = {
81909,
},
["Bloodsail's End: Huge Explosion"] = {
81912,
},
["Bloodsail's End: Summon Explosion 02"] = {
81916,
},
["Bloodsail's End: Summon Explosion 03"] = {
81918,
},
["Bloodsail's End: Summon Explosion 04"] = {
81920,
},
["Bloodsail's End: Summon Explosion 05"] = {
81921,
},
["Bloodsail's End: Summon Explosion 06"] = {
81922,
},
["Bloodsail's End: Summon Explosion 07"] = {
81923,
},
["Bloodsail's End: Summon Explosion 08"] = {
81924,
},
["Bloodsail's End: Summon Explosion 09"] = {
81925,
},
["Bloodsail's End: Summon Explosion 10"] = {
81926,
},
["Seat 2"] = {
81927,
236859,
},
["Force Cast Seat 2"] = {
81928,
},
["Mira de rayos X gnómica"] = {
81932,
84428,
},
["Buscamenazas R19"] = {
81933,
84408,
},
["Equipo de retirada de seguro"] = {
81934,
84410,
},
["Destruyemundos personal"] = {
81937,
84412,
},
["Furia del cielo"] = {
81939,
81940,
81941,
81942,
462854,
465660,
465661,
},
["Movimiento vudú"] = {
81944,
},
["Abalanzamiento aturdidor"] = {
81949,
81957,
},
["Summon Personal Guardian (Friendly)"] = {
81950,
},
["Reverse Cast Ride - Seat 2"] = {
81951,
},
["Ride Submarine Chase Vehicle - Seat 2"] = {
81952,
},
["Invocar a Llamaoscura"] = {
81953,
82097,
},
["Escudo de tierra corrupto"] = {
81954,
},
["Showdown Phase Shift"] = {
81955,
},
["Cosmetic - Panic Arms"] = {
81959,
},
["Bloodsail's End: Summon Explosion Self"] = {
81963,
},
["Free Wil'hai: Shrunken Tentacle Horror - Constrict Cover"] = {
81965,
},
["Rope 1"] = {
81974,
},
["Bloodsail's End: Stun Self"] = {
81981,
},
["Bloodsail's End: Spacer Aura"] = {
81986,
},
["Bloodsail's End: Teleport"] = {
81991,
},
["Rope 2"] = {
81992,
},
["Summon Personal Guardian (Keeshan)"] = {
82002,
82091,
},
["Summon Personal Guardian (Messner)"] = {
82004,
82090,
},
["Summon Personal Guardian (Jorgensen)"] = {
82005,
82089,
},
["Summon Personal Guardian (Danforth)"] = {
82007,
82088,
},
["Summon Personal Guardian (Krakauer)"] = {
82008,
82087,
},
["Enfrentamiento"] = {
82010,
82086,
},
["Clase alta"] = {
82020,
},
["Player Summon Naga HORDE"] = {
82021,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 01"] = {
82022,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 02"] = {
82023,
},
["Taking Care of Business: Sassy's Incentive"] = {
82025,
},
["Bloodsail's End: Summon Yell"] = {
82026,
},
["Close Escort: Summon Needlerock Pummeller"] = {
82027,
},
["Vudú Juju"] = {
82028,
},
["Llamar a Stalvan"] = {
82029,
},
["Iramanía vil"] = {
82033,
},
["Rompecolumnas"] = {
82036,
82040,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["Tótem de fuego de Minaoro"] = {
82044,
},
["Catapulta terránea"] = {
82046,
82261,
},
["Vertex Color Black (100%)"] = {
82047,
},
["Embate de Mor'ghor"] = {
82048,
82049,
82050,
},
["Bloodsail's End: Summon Wind Rider"] = {
82051,
},
["Advertencia objetivo"] = {
82052,
},
["Bloodsail's End: Sleeping"] = {
82054,
},
["Invocar a Oliver Harris"] = {
82055,
},
["Invocar a Alterio"] = {
82056,
},
["Invocar guillotina"] = {
82057,
},
["Pipeta de Harris"] = {
82058,
294343,
},
["Apply Quest Invis Zone 18"] = {
82059,
},
["Detect: Quest Invis Zone 18"] = {
82060,
},
["Mensaje de la Compañía Bravo"] = {
82065,
},
["Llamar a Llamaoscura"] = {
82066,
},
["Transformación de Llamaoscura"] = {
82067,
},
["Llamaoscura"] = {
82068,
82069,
},
["Stitches Attacks - Fire Skybox"] = {
82071,
},
["Llamaoscura derrotado"] = {
82077,
},
["Clear Darkblaze Aura"] = {
82092,
},
["Summon Periscope Vehicle"] = {
82093,
},
["Trigger to Keeshan"] = {
82095,
},
["Darkblaze Kill Credit"] = {
82096,
},
["Montar Llamaoscura"] = {
82098,
},
["Apply Quest Invis Zone 19"] = {
82099,
},
["Detect: Quest Invis Zone 19"] = {
82100,
},
["Temblor de tierra"] = {
82102,
259721,
276046,
276053,
276055,
304196,
304199,
304201,
1318810,
1318817,
1318829,
1318831,
1318833,
1318834,
1318858,
},
["Sub Camera Beam"] = {
82103,
},
["Marca de Shandris"] = {
82108,
},
["Pillar llameante de fatalidad"] = {
82119,
},
["Shadra Taunt Aura"] = {
82121,
},
["Taunt Pulse"] = {
82122,
},
["Corrupción: malformación"] = {
82125,
82167,
},
["Pedir ayuda"] = {
82137,
158590,
173233,
186668,
218535,
249306,
261499,
292217,
299784,
299903,
325716,
330039,
338471,
342378,
364986,
444808,
444836,
444918,
445126,
445312,
448251,
449830,
449837,
463103,
463110,
1227400,
1318983,
},
["Invocar al clamatierras Torunscar"] = {
82138,
},
["Therazane Ping 000"] = {
82141,
},
["Therazane Ping 000, Master"] = {
82142,
},
["Therazane Ping 001"] = {
82143,
},
["Therazane Ping 001, Master"] = {
82144,
},
["Therazane Ping 002"] = {
82145,
},
["Therazane Ping 002, Master"] = {
82146,
},
["Therazane Ping 003"] = {
82147,
},
["Therazane Ping 003, Master"] = {
82148,
},
["Therazane Ping 004"] = {
82149,
},
["Therazane Ping 004, Master"] = {
82150,
},
["Therazane Ping 005"] = {
82152,
},
["Therazane Ping 005, Master"] = {
82153,
},
["Therazane Ping 006"] = {
82154,
},
["Therazane Ping 006, Master"] = {
82155,
},
["Therazane Ping 007"] = {
82156,
},
["Therazane Ping 007, Master"] = {
82157,
},
["Therazane Ping 008"] = {
82159,
},
["Therazane Ping 008, Master"] = {
82160,
},
["Therazane Ping 009"] = {
82161,
},
["Therazane Ping 009, Master"] = {
82162,
},
["Therazane Ping 010"] = {
82164,
},
["Therazane Ping 010, Master"] = {
82165,
},
["Anclado"] = {
82166,
262924,
262925,
262930,
269509,
269649,
274885,
336153,
336154,
},
["Rezo de la diosa luna"] = {
82169,
88813,
},
["Corrupción: absoluta"] = {
82170,
82193,
},
["Respuesta de Elune"] = {
82171,
1270774,
},
["Efecto de respuesta de Elune"] = {
82172,
},
["Compañero mecánico sin armas"] = {
82173,
84413,
},
["Frasco flameante"] = {
82178,
},
["Inyector de sanación espinal"] = {
82184,
82200,
},
["Tragamaná Z50"] = {
82186,
},
["Nube de incienso reconfortante"] = {
82194,
82198,
82199,
},
["Lamento de oscuridad"] = {
82195,
82197,
82203,
82425,
82533,
},
["Descenso desgarrador"] = {
82202,
391308,
},
["Ingeniero Jr."] = {
82204,
},
["Virotes explosivos"] = {
82207,
},
["Stone Dragon Attack Me Ping"] = {
82208,
},
["Soothing Incense Threat Transfer Reaction"] = {
82211,
},
["Spared From Madness: Summon Berrin"] = {
82212,
},
["Spared From Madness: Summon Junis"] = {
82213,
},
["Spared From Madness: Summon Osborn"] = {
82214,
},
["Stone Drake Ping Master"] = {
82222,
},
["Teletransporte al Asentamiento Rebelde"] = {
82223,
},
["Machaque de Hojaogra"] = {
82228,
82247,
82248,
82249,
82250,
},
["Naz'jar vs. Sub 00"] = {
82229,
},
["Force Player to Summon Guillotine"] = {
82231,
},
["Generic Quest Invisibility 1 Cancel (CURRENT TARGET)"] = {
82232,
},
["A Lashtail Hatchling: Approach Basilisk Meat"] = {
82233,
},
["Force Player to Summon Oliver Harris"] = {
82234,
},
["Force Player to Summon Jitters"] = {
82236,
},
["Actualizar cambio de fase"] = {
82238,
1285945,
1299477,
},
["Chapter III Phase Shift Aura"] = {
82239,
},
["Camera Transform - Vashj'ir - Naz'jar vs Submarine"] = {
82251,
},
["Golpear cristal resonador"] = {
82260,
},
["Asfixiar a Alterio"] = {
82262,
},
["Almas fusionadas"] = {
82263,
},
["Bosque del Ocaso (tragado por Sven)"] = {
82266,
},
["Invocar a Emerine"] = {
82269,
},
["Strip See Quest Invis 1"] = {
82270,
},
["Summon Zaela Finale and Update Invis"] = {
82273,
},
["Summon Krogg Finale"] = {
82274,
},
["Generic - Dummy to Demon Creator"] = {
82279,
},
["Update Phase Shift and Summon NPCs"] = {
82283,
},
["Estasis elemental"] = {
82285,
},
["Cry For The Moon - Regain Quest Invis Detection"] = {
82286,
},
["Raven Hill Questgiver Vision (Quest 01)"] = {
82288,
},
["Raven Hill Questgiver Vision (Quest 02)"] = {
82289,
},
["Player Cues Garrosh 01"] = {
82290,
},
["Player Cues Garrosh 02"] = {
82291,
},
["Force Garrosh Cue 01"] = {
82292,
},
["Cry For The Moon Quest Invis - Accept Cancel"] = {
82293,
},
["Disparar catapulta"] = {
82294,
124017,
},
["Muerte de draco volador"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["Piedra de trueno explosiva"] = {
82297,
},
["Keep Them off the Front: Fire Catapult - NPC A"] = {
82298,
},
["Infestar sangre"] = {
82299,
82337,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Reverse Cast Ride - Seat 2 - Generic"] = {
82315,
},
["Ride Vehicle - Seat 2 - From Generic Reverse Cast"] = {
82316,
},
["A Lashtail Hatchling: Approach Buried Fetish (A)"] = {
82323,
},
["A Lashtail Hatchling: Create Fetish (A)"] = {
82324,
},
["Cue Dragonmaw Minions to Despawn"] = {
82325,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (A)"] = {
82328,
},
["Teleport (Earth)"] = {
82329,
},
["Teleport (Air)"] = {
82330,
},
["Teleport (Fire)"] = {
82331,
},
["Teleport (Water)"] = {
82332,
},
["Sangre purulenta"] = {
82333,
82914,
},
["Orco que lleva un bloque de piedra"] = {
82334,
},
["Bloodlord Mandokir: Summon Mandokir Running (A)"] = {
82340,
},
["Generic Quest Invisibility 4"] = {
82343,
},
["Fusionar salud"] = {
82344,
},
["Keep Them off the Front: Fire Catapult - NPC B"] = {
82351,
},
["Succión de las Sombras"] = {
82354,
82355,
136319,
136987,
138312,
138313,
294119,
295312,
},
["Felicidad"] = {
82357,
291561,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["Desactivado"] = {
82360,
88348,
91732,
156538,
183779,
210257,
241358,
245357,
247196,
267367,
271965,
272438,
273247,
274503,
298139,
305671,
313594,
326926,
332673,
341601,
346619,
349274,
349912,
350270,
363447,
363448,
363449,
365591,
397498,
397723,
397891,
397895,
462043,
1216492,
1217629,
1236921,
1236978,
1294737,
},
["Respiración subacuática"] = {
82367,
},
["Machaque frontal"] = {
82376,
},
["Fangoso"] = {
82383,
},
["Detener corazón"] = {
82393,
},
["Post-Sub Drown Effect"] = {
82398,
},
["See Raptor: Teleport Out A"] = {
82399,
},
["Transfer to Neptulon Event - Alliance"] = {
82400,
},
["See Raptor: Teleport Out H"] = {
82401,
},
["¡Imantado!"] = {
82403,
},
["See Raptor: Teleport Out Master"] = {
82404,
},
["Cosmetic - Chain Lightning (single)(long pre-cast)"] = {
82405,
},
["Escudo al revés"] = {
82406,
},
["Choque doloroso"] = {
82407,
},
["Haz debilitador"] = {
82411,
324744,
346257,
},
["Creaciones oscurecidas"] = {
82414,
82433,
},
["Ola de atenuación"] = {
82415,
},
["Muerte de draco volador en el suelo"] = {
82418,
},
["Post-Sub Drown Effect (Alliance)"] = {
82440,
},
["Teleport Alliance Camera Vehicle 01"] = {
82449,
},
["Portal Faucedraco a Orgrimmar"] = {
82450,
},
["Transformación de tentáculo ocular"] = {
82451,
},
["Therazane Audience Credit"] = {
82453,
},
["Portal to Orgrimmar Visual"] = {
82454,
},
["Invocar barco de rueda"] = {
82457,
},
["Sprout No More: Ground Eruption then Despawn Aura"] = {
82458,
},
["Celebración del Puerto Faucedraco"] = {
82472,
},
["Visibilidad de portal Faucedraco"] = {
82477,
},
["Above My Pay Grade: Taxi Flight"] = {
82501,
},
["Excavación de la Liga de Expedicionarios: vuelo de taxi"] = {
82504,
},
["Cincuenta latigazos"] = {
82506,
},
["Explosión de Cho"] = {
82518,
86028,
},
["Cinco latigazos"] = {
82522,
},
["Explosión de Gall"] = {
82523,
86029,
},
["Furia de Cho'gall"] = {
82524,
86027,
},
["Cosmetic - Earth Channel (Omni w/World effects)"] = {
82526,
},
["Submarine Bubbles Sideways"] = {
82527,
},
["Explosión petrificante"] = {
82528,
82534,
},
["Rayo ocular"] = {
82529,
},
["Enfrentarse a jugador aleatorio"] = {
82530,
82532,
136393,
140764,
140772,
141064,
1304503,
},
["Oscuridad envolvente"] = {
82531,
125760,
220308,
287876,
404171,
404173,
404176,
455793,
1226844,
1244997,
1264505,
1264522,
},
["Sprout No More: Summon War Guardian"] = {
82535,
},
["Guardián de guerra"] = {
82537,
},
["OLD_Matar"] = {
82538,
},
["Fetiche de Maywiki"] = {
82540,
},
["Impunidad Crepuscular"] = {
82548,
},
["Summon Zoltrik + Drake"] = {
82553,
},
["Aura de roca"] = {
82555,
82556,
386554,
},
["Camera Channel Beam"] = {
82557,
106506,
},
["Canyon Ettin Spawn Spell"] = {
82558,
},
["Canyon Ettin Despawns"] = {
82561,
},
["Lift Boulder Ride"] = {
82566,
},
["Generic Guardian Aura, Trigger 98"] = {
82568,
},
["Make Pet Wait"] = {
82569,
},
["Make Pet Follow"] = {
82570,
},
["Cosmetic - Shaman Rocks"] = {
82571,
},
["Cepo Crepuscular Norte"] = {
82572,
},
["Cepo Crepuscular Oeste"] = {
82573,
},
["Cepo Crepuscular Sur"] = {
82574,
},
["Cepo Crepuscular Este"] = {
82575,
},
["Haz de Cepo Crepuscular"] = {
82576,
},
["Reverse Cast Ride Camera Bunny (Seat 4)"] = {
82581,
84318,
},
["Ride Camera - Seat 4"] = {
82582,
94066,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["Ride Vehicle (Kraken vs Neptulon)"] = {
82584,
},
["Invocar vehículo de draco de piedra"] = {
82586,
90287,
},
["Bombas de humo asfixiantes"] = {
82589,
},
["Forcecast Summon Drakes"] = {
82590,
},
["Cancelar paquete de campo de la Compañía Bravo"] = {
82591,
82592,
},
["Mala leche"] = {
82604,
},
["High Priest Venoxis: Summon Balloon (H)"] = {
82605,
},
["High Priest Venoxis: Summon Plane (A)"] = {
82606,
},
["High Priest Venoxis: Teleport Out A"] = {
82607,
},
["Biplano de la Liga de Expedicionarios"] = {
82609,
},
["Carga de jabaespín"] = {
82610,
},
["Golpe vengativo"] = {
82611,
},
["Orco que lleva una bala de paja"] = {
82612,
},
["Bailing Hay"] = {
82614,
},
["Golpes enfocados"] = {
82615,
82616,
124982,
124983,
245331,
255628,
255632,
265371,
384760,
472047,
},
["Portal to Dragonmaw Visual"] = {
82620,
},
["Portal de Orgrimmar a Faucedraco"] = {
82621,
},
["Peste de los tiempos"] = {
82622,
82637,
82640,
},
["Rescue the Stonefather... and Flint: Left Hand Chains"] = {
82623,
},
["Rescue the Stonefather... and Flint: Right Hand Chains"] = {
82624,
},
["Escudo de plasma con toma de tierra"] = {
82626,
84427,
},
["Forcecast Despawn Trigger"] = {
82628,
},
["Bonus de ataque de torre"] = {
82629,
},
["Consumir sangre del dios antiguo"] = {
82630,
82634,
82659,
},
["Égida de llamas"] = {
82631,
244383,
246707,
},
["Salto llameante"] = {
82635,
223433,
223435,
1298300,
1298301,
1298302,
},
["Llamas crecientes"] = {
82636,
82639,
82643,
163284,
282037,
},
["Sauranok is Visible"] = {
82638,
},
["Moco llameante"] = {
82644,
94730,
},
["Dragonizo de elementium"] = {
82645,
84418,
},
["Be Raptor: Freeze Hatchling"] = {
82646,
},
["Weather - Heavy Rain"] = {
82651,
},
["Ride Vehicle (Force Owner to Ride, No Restrictions)"] = {
82653,
88197,
},
["Sangre ardiente"] = {
82660,
82662,
96326,
96330,
98957,
105401,
105408,
131040,
143781,
143782,
143783,
143784,
213686,
238988,
353236,
390213,
},
["Imbuido en llamas"] = {
82663,
413977,
},
["Corazón de hielo"] = {
82665,
82667,
299818,
1247799,
},
["Punta de escudo con filo"] = {
82671,
},
["Teletransportar con error"] = {
82674,
1220498,
},
["Teleport (DND)"] = {
82677,
82678,
82679,
82680,
82681,
94962,
95063,
95064,
95065,
95066,
95067,
95068,
95069,
95070,
95071,
95072,
95073,
95074,
95075,
95076,
95077,
95078,
95079,
95080,
95081,
95082,
95083,
95084,
95085,
95086,
95087,
95088,
95089,
95090,
95091,
95092,
95093,
95094,
95095,
95096,
95097,
95098,
95099,
95100,
95101,
95102,
95103,
95104,
95105,
95106,
95107,
95108,
95109,
95110,
95111,
95112,
95113,
95114,
95115,
95116,
95117,
95118,
95119,
95120,
95121,
95122,
95123,
95124,
95125,
95126,
95127,
95128,
95129,
95130,
95131,
95132,
95133,
95134,
95135,
95136,
95137,
95138,
95139,
95140,
95141,
95142,
95143,
95144,
95145,
95146,
95147,
95148,
95149,
95150,
95151,
95152,
95153,
95154,
95155,
95156,
95157,
95158,
95159,
95160,
95161,
95162,
147465,
147467,
147468,
147469,
147470,
147471,
147472,
147473,
147475,
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["Anillo de Escarcha"] = {
82691,
91264,
96197,
96369,
113724,
136511,
140376,
140384,
221701,
258406,
321329,
},
["Tirar dinamita"] = {
82698,
},
["Bomba de agua"] = {
82699,
82700,
405555,
405619,
},
["Mina terrestre detonante"] = {
82702,
},
["Atracción de las mareas"] = {
82703,
},
["Usar y tirar"] = {
82704,
},
["Mezcla de Pip"] = {
82705,
91106,
},
["Placeholder's Teleport Start"] = {
82709,
128799,
301062,
},
["Gorro de mocos"] = {
82710,
},
["Huir en la oscuridad"] = {
82715,
},
["Aparición de aguaceros"] = {
82718,
},
["Aparición de aguacero"] = {
82719,
},
["Reverse Cast Ride Vehicle (HC) on Demon Creator"] = {
82721,
203470,
},
["Ojo de la tormenta"] = {
82724,
89107,
136824,
192304,
192305,
200682,
200715,
200901,
200902,
200906,
200911,
203955,
203963,
211127,
263795,
295919,
296393,
300498,
300499,
372963,
376129,
381708,
387620,
394938,
404584,
420610,
1235836,
1235840,
1239315,
1323050,
},
["Ametrallamiento Crepuscular"] = {
82725,
82743,
},
["Maestro de Ametrallamiento Crepuscular"] = {
82727,
},
["Aliento de Llamas Crepusculares"] = {
82730,
85349,
},
["Aura de Aliento de Llamas Crepusculares"] = {
82740,
85350,
},
["Twilight Flame Breath Timer"] = {
82741,
},
["Lengua marcada"] = {
82744,
},
["Helar"] = {
82746,
92548,
388316,
388379,
388381,
388459,
391804,
1247798,
},
["El hacha de hendimiento terrestre"] = {
82747,
},
["Suero de Tormento"] = {
82750,
93585,
277111,
},
["Hidrolanza"] = {
82752,
106097,
106098,
106241,
106250,
125988,
396904,
396906,
397801,
397888,
},
["Ritual de flebotomía"] = {
82753,
93587,
},
["Sanguijuelas sañosas"] = {
82754,
},
["Invocar sanguijuelas sañosas"] = {
82757,
},
["Twilight Flame Breath Timer, Short"] = {
82758,
},
["Mezcla de ira controlada"] = {
82759,
},
["Salto de leviatán"] = {
82761,
},
["Peste infecciosa"] = {
82768,
82769,
},
["Flight Start Trigger"] = {
82770,
},
["Deepholm - Stormstone Visual"] = {
82771,
82780,
},
["Flight Start Yell Trigger"] = {
82773,
},
["Ilustre gran maestro ingeniero"] = {
82775,
},
["¡Abordar draco!"] = {
82776,
82779,
93807,
93808,
},
["Torrente flamígero"] = {
82777,
88558,
100794,
100795,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Me siento raro"] = {
82783,
},
["Bebedor profesional"] = {
82784,
},
["Elástico"] = {
82785,
},
["Naz'jar's Beam 01"] = {
82787,
},
["Astuto disfraz de planta"] = {
82788,
},
["Túnel de boca"] = {
82790,
},
["Llamar crocolisco"] = {
82791,
},
["Llamar falcón"] = {
82792,
},
["Disparo de fuego bifurcado"] = {
82794,
277113,
},
["Quemado de gravedad"] = {
82795,
},
["Segador"] = {
82796,
147644,
391260,
436749,
436757,
436759,
436762,
1245040,
1245041,
1245042,
1245043,
1250845,
1250846,
1250847,
1250848,
1295754,
},
["Salto con mordedura"] = {
82797,
98701,
248471,
},
["Ojos como platos"] = {
82798,
},
["Feromonas de múrloc potentes"] = {
82799,
},
["Piqueta de supervisor"] = {
82801,
},
["Furia de azotes"] = {
82802,
82803,
207658,
207659,
415568,
415570,
},
["Anduin Wrynn Quest Invis"] = {
82804,
},
["Murloc Pheromone Mass Trigger"] = {
82805,
},
["Escoltar al Príncipe"] = {
82806,
},
["Fulgor"] = {
82807,
82808,
217096,
374563,
},
["Anduin en la sala del trono"] = {
82809,
},
["Espora salvaje"] = {
82810,
},
["Sueños corruptos"] = {
82811,
},
["Maldad ardiente"] = {
82813,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Represalia helada"] = {
82817,
},
["No enfrentarse al objetivo actual"] = {
82818,
},
["No te enfrentes a mí"] = {
82819,
},
["Campo de invisibilidad"] = {
82820,
84348,
84424,
164675,
},
["Summon Anduin [Throne Room]"] = {
82823,
},
["Recover the Fallen: Summon Laughing Sister's Corpse"] = {
82824,
},
["Force Player to Update Auras"] = {
82826,
103068,
},
["Llamar impacto de relámpago"] = {
82827,
},
["Polvo asfixiante"] = {
82829,
176354,
176355,
176361,
176368,
176370,
192799,
192800,
},
["Azote aplastante"] = {
82830,
},
["Estado de explosión de polvo"] = {
82831,
},
["Toxicología"] = {
82832,
82833,
},
["Sand Vortex (Double w/ Offset)"] = {
82835,
},
["Azote de roca"] = {
82841,
},
["Montar sobre globo de rescate a cohete"] = {
82842,
},
["Uldum Lightning Storm Cloud (Large)"] = {
82843,
},
["Disparo tóxico"] = {
82844,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Visiones de Agamaggon"] = {
82846,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["Fijación flameante"] = {
82850,
},
["One With the Ground: Summon Ground Vehicle"] = {
82852,
},
["Uno con el suelo"] = {
82853,
},
["Perturbación de campo"] = {
82854,
},
["Despampanante"] = {
82855,
},
["Salto inferno"] = {
82856,
82857,
87645,
87647,
87650,
87653,
},
["Carga inferno"] = {
82859,
82860,
88579,
},
["Invocar Rabioso Pegahueso"] = {
82861,
},
["One With the Ground: Ground Vehicle Burrow Aura"] = {
82863,
},
["Protección contra Embate empalador"] = {
82864,
},
["Transformador de elemental de aire"] = {
82865,
},
["Revenant Birth"] = {
82866,
85981,
},
["Cepo Crepuscular"] = {
82869,
83852,
},
["Invocar grifo de Anduin"] = {
82870,
},
["Misil de babosa cáustica"] = {
82871,
82913,
},
["Invocar Rabioso Pegahueso: misil"] = {
82875,
},
["Tromba de falla"] = {
82878,
},
["Ataques cuerpo a cuerpo de Chimaeron"] = {
82879,
},
["Estado de Llama de las Sombras"] = {
82880,
},
["Romper"] = {
82881,
434651,
1262624,
},
["Gafas de Godfrey"] = {
82888,
},
["Mortalidad"] = {
82890,
82934,
},
["Summon Vashj'ir Whirlpool Vehicle"] = {
82891,
},
["Update Bind to Greymane Manor"] = {
82892,
},
["Update Zone Auras - AoE"] = {
82896,
},
["Teletransporte bajo remolino"] = {
82903,
},
["Facultades de Chimaeron"] = {
82904,
},
["Summon Vashj'ir Whirlpool Vehicle Trigger"] = {
82905,
},
["Teletransporte 2"] = {
82916,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["Corrupción dispersada"] = {
82919,
},
["Bombardeo"] = {
82921,
106729,
106866,
106885,
107284,
107290,
107342,
107343,
116297,
116298,
119512,
119798,
125997,
125998,
126000,
126001,
129612,
133676,
133703,
133713,
133714,
147088,
147122,
147131,
147132,
147133,
147135,
147138,
147139,
147140,
156640,
156641,
156657,
156659,
156660,
156821,
171876,
171879,
180282,
180285,
180358,
180359,
184281,
197786,
197787,
197788,
229283,
229285,
229286,
229287,
229288,
229290,
229291,
235077,
235078,
238127,
240230,
244161,
249666,
249667,
249668,
249671,
251624,
253913,
253915,
254996,
260287,
262521,
262548,
269144,
284724,
284726,
327757,
327760,
327763,
327764,
327789,
333003,
355167,
355173,
356200,
360391,
375613,
378880,
386875,
404443,
405804,
412156,
412165,
412169,
412178,
412181,
412182,
412251,
430222,
430228,
1223093,
1288342,
1288347,
1288348,
1296949,
1296951,
},
["Ever So Lonely: Rope Channel"] = {
82922,
},
["Deflagración de bomba viva"] = {
82923,
},
["Twin Peaks Instakill"] = {
82927,
135352,
135354,
},
["A Little Oomph: Cauldron Explosion"] = {
82933,
},
["Babosa cáustica"] = {
82935,
244838,
244849,
301352,
301393,
301406,
301869,
},
["A Little Oomph: Cauldron Projectile"] = {
82936,
},
["Piratería"] = {
82942,
},
["Cosmetic Ice Block"] = {
82950,
},
["AoBB: Drunken Singing Worgen Pirate"] = {
82951,
},
["Resortes"] = {
82952,
},
["Tinta de Ozumat"] = {
82953,
},
["Summon Fathom-Stalker Azjentus"] = {
82956,
},
["Sira'kess Ping 000"] = {
82957,
},
["Sira'kess Ping 000 (Master)"] = {
82958,
},
["El lobo: jugador cambia de sitio"] = {
82959,
},
["Ulthok Intro Jump"] = {
82960,
},
["Tiene caramelos"] = {
82961,
82962,
82966,
},
["Activador de Durak"] = {
82963,
},
["Lady Naz'jar Ping 000"] = {
82964,
},
["Lady Naz'jar Ping 000 (Master)"] = {
82965,
},
["Lady Naz'jar Ping 001"] = {
82967,
},
["Lady Naz'jar Ping 001 (Master)"] = {
82968,
},
["Transformación de Durak"] = {
82969,
},
["Has Candy - Can I Has Some?"] = {
82970,
},
["Espíritu de Agamaggan"] = {
82971,
},
["Explosión eléctrica"] = {
82973,
289153,
300755,
460847,
460863,
460873,
},
["Rompevientos"] = {
82974,
},
["Summon Zin'jatar Fathom-Stalker"] = {
82975,
},
["Invocar esclavista Idra'kess"] = {
82976,
},
["Invocar a la sacerdotisa de las mareas Sira'kess"] = {
82977,
},
["Cosmetic - Alpha State 25%"] = {
82978,
110277,
110533,
},
["Generic Quest Invisibility, Magic"] = {
82979,
},
["Submarine Ambient"] = {
82983,
},
["Northern Tunnel Exlusion Aura"] = {
82990,
},
["Northwest Terrace Exlusion Aura"] = {
82991,
},
["Cámara de Liam"] = {
82993,
},
["Forcecast Liam Camera"] = {
82994,
},
["Summon Rescue Balloon, Horde"] = {
82995,
},
["Montar sobre tentáculo"] = {
82996,
83040,
},
["Forcecast Summon Rescue Balloon, Horde"] = {
82997,
},
["Sambino's Air Supply Rope"] = {
82998,
},
["See Quest Invis 14"] = {
82999,
83365,
84035,
84501,
86876,
89153,
91947,
98352,
98549,
105157,
106475,
119306,
124264,
},
["Defending the Rift Kill Credit"] = {
83000,
},
["Arma enfermiza"] = {
83011,
},
["Anticipación de la guerra"] = {
83020,
83022,
},
["Shapeshift Check"] = {
83023,
},
["Naz'jar vs. Sub 01"] = {
83024,
},
["Muerte de superviviente"] = {
83025,
},
["Camera Transform - Vashj'ir - Naz'jar vs HORDE Sub"] = {
83026,
},
["Teleport HORDE Camera Vehicle"] = {
83028,
},
["Horde Sub Camera Bunny Beam"] = {
83029,
},
["Horde Sub Camera Bunny Beam 01"] = {
83030,
},
["Post-Sub Drown Effect (HORDE)"] = {
83031,
},
["Transfer to Neptulon Event - HORDE"] = {
83032,
},
["Phase 20 - Neptulon Event - Alliance"] = {
83033,
},
["AOE Summon Player Camera HORDE"] = {
83034,
},
["Summon Camera Bunny - HORDE"] = {
83035,
},
["Naz'jar Camera Bunny Beam H"] = {
83036,
},
["Kraken Camera Bunny Beam HORDE"] = {
83037,
},
["Naz'jar's Beam HORDE 00"] = {
83038,
},
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
},
["Naz'jar's Beam 01 HORDE"] = {
83041,
},
["Quest Invisibility Detection 6"] = {
83042,
102612,
},
["Invisibility Detection 8"] = {
83043,
},
["AOE See Quest Invis 8"] = {
83044,
},
["AOE See Quest Invis 6"] = {
83045,
},
["Ráfaga de nubes"] = {
83048,
83051,
83790,
88170,
100714,
100751,
100756,
100758,
100759,
124065,
138856,
385558,
420115,
420119,
420120,
420129,
420131,
420133,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Force Cast"] = {
83052,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Periodic"] = {
83053,
},
["Cosmetic Frost Effect"] = {
83056,
},
["Cosmetic Frost Cloud Effect"] = {
83065,
},
["Bebé de espaldas"] = {
83072,
109810,
},
["Player Bails Cue"] = {
83075,
96614,
96746,
115558,
},
["I Ain't Sayin'...: Corn Aura"] = {
83076,
},
["I Ain't Sayin'...: Apple Aura"] = {
83079,
},
["Generic Quest Invisibility 15"] = {
83080,
},
["See Quest Invis 15"] = {
83081,
83671,
84712,
86879,
89184,
91948,
98361,
98550,
105158,
106493,
119307,
124265,
},
["Invocar zombis"] = {
83086,
},
["Piel de babosa"] = {
83088,
},
["Spam de Fuego lunar"] = {
83091,
},
["Madriguera terrestre"] = {
83095,
118646,
164276,
194175,
202142,
281397,
},
["Pararrayos"] = {
83099,
89666,
89667,
89668,
89690,
96698,
105342,
105343,
109180,
116569,
123489,
137114,
156498,
156501,
156505,
156507,
156509,
156733,
168391,
168466,
197209,
197568,
210689,
211466,
211499,
212943,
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
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["Granada de mano"] = {
83108,
},
["The Endless Flow: Kill Credit"] = {
83109,
},
["Tol'vir Land Mine Visual"] = {
83110,
},
["Land Mine Player Search Trigger"] = {
83111,
},
["Efecto de búsqueda de jugador de mina terrestre"] = {
83112,
},
["Malas intenciones"] = {
83113,
338576,
},
["Irresistible Pool Pony: Summon Naga Hatchling 03"] = {
83115,
},
["Irresistible Pool Pony: Summon Naga Hatchling 04"] = {
83116,
},
["Soy un Portal Crepuscular"] = {
83117,
},
["Ozumat Ride Aura"] = {
83119,
},
["Ozumat Globe Impact"] = {
83120,
},
["Invocar a guardia de la muerte de Andorhal"] = {
83121,
},
["Lanzar minas terrestres"] = {
83122,
},
["Ozumat Globe Impact Periodic"] = {
83126,
},
["Shockwave Stalker Visual"] = {
83127,
},
["Shockwave Visual Periodic Summon Effect"] = {
83128,
},
["Shockwave Visual Periodic Summon Trigger"] = {
83129,
},
["Summon Shockwave Target N"] = {
83131,
},
["Summon Shockwave Target S"] = {
83132,
},
["Summon Shockwave Target E"] = {
83133,
},
["Summon Shockwave Target W"] = {
83134,
},
["Invocar a defensor de Andorhal"] = {
83135,
},
["Mella Panzaabierta"] = {
83136,
83939,
},
["Mod Speed 100%"] = {
83141,
},
["Irresistible Pool Pony: Loot FX"] = {
83142,
},
["Forsaken Trooper Master Script"] = {
83149,
83997,
84139,
84140,
},
["Forsaken Trooper (Male, Human 01)"] = {
83150,
},
["Absorber tormentas"] = {
83151,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Velocidad de nado 65"] = {
83159,
},
["Forsaken Trooper (Male, Human 02)"] = {
83163,
},
["Forsaken Trooper (Male, Human 03)"] = {
83164,
},
["Forsaken Trooper (Male, Human 04)"] = {
83165,
},
["Forsaken Trooper (Female, Human 02)"] = {
83166,
},
["Forsaken Trooper (Female, Human 03)"] = {
83167,
},
["Forsaken Trooper (Female, Human 04)"] = {
83168,
},
["Tormenta tempestuosa"] = {
83170,
83406,
83414,
83446,
84512,
84616,
188212,
},
["Trampa mística"] = {
83171,
83644,
},
["Buscar zorro Coliblanca"] = {
83172,
},
["Levantar renegado"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Aura de Buscar zorro Coliblanca"] = {
83174,
},
["Agazapar"] = {
83175,
177586,
177958,
248724,
250247,
260619,
262090,
265543,
292042,
310175,
},
["Colocar tambor de Dithers"] = {
83176,
},
["Who Needs Cauldrons: Drum Placed"] = {
83230,
},
["Felstone Field - Green Radiation (Very Large)"] = {
83234,
},
["Cosmetic - Purple Vertex State"] = {
83237,
},
["White Black Hole"] = {
83238,
},
["Cargar a ventana"] = {
83240,
83653,
},
["Saltar al suelo"] = {
83241,
83652,
144956,
145231,
161346,
162742,
181436,
355533,
359091,
359099,
1285628,
},
["Llamar a mascota 2"] = {
83242,
321186,
},
["Llamar a mascota 3"] = {
83243,
},
["Llamar a mascota 4"] = {
83244,
},
["Llamar a mascota 5"] = {
83245,
},
["See Quest Invis 11"] = {
83304,
83937,
84890,
84907,
85356,
85753,
85806,
85967,
86836,
87007,
87425,
87692,
89700,
90845,
91868,
97466,
98510,
102400,
106472,
109100,
117501,
124261,
127678,
129211,
131438,
151381,
},
["Generic Quest Invisibility 11"] = {
83305,
},
["See Quest Invis 12"] = {
83322,
83938,
85797,
86837,
87428,
97523,
98512,
102521,
106473,
124262,
127679,
},
["Generic Quest Invisibility 12"] = {
83323,
},
["Impacto contundente"] = {
83339,
},
["Summon Murloc Add Periodic"] = {
83357,
83416,
},
["Summon Murloc Add Effect"] = {
83358,
},
["Summon Murloc Add Trigger"] = {
83360,
},
["Tótem de fuego"] = {
83361,
120217,
},
["Deepholm - Intro Camera"] = {
83362,
},
["Generic Dummy Channel"] = {
83363,
},
["See Quest Invis 13"] = {
83364,
84019,
85818,
86875,
91898,
98344,
98513,
105156,
106474,
119305,
124263,
127680,
},
["Aullido de diemetradón"] = {
83367,
224933,
},
["Throw Visual"] = {
83371,
},
["Tótem de tierra"] = {
83373,
120218,
},
["Tótem de agua"] = {
83374,
97499,
120214,
},
["Tótem de aire"] = {
83375,
120219,
443880,
},
["Seat 3"] = {
83376,
236860,
},
["Force Cast Seat 3"] = {
83377,
},
["Seat 4"] = {
83379,
236861,
},
["Force Cast Seat 4"] = {
83380,
},
["Corriente de vapor"] = {
83382,
83383,
92399,
92401,
147865,
147866,
153160,
222091,
222092,
293602,
393751,
393752,
393997,
437107,
452882,
1286890,
1286892,
1286893,
1286894,
1294228,
1294231,
1294232,
},
["Welcome to Silverpine Credit"] = {
83384,
},
["Forcecast Intro Camera"] = {
83390,
},
["Maruut Conversation Credit"] = {
83407,
},
["I Ain't Sayin': Summon Thrashing Pumpkin"] = {
83409,
},
["I Ain't Sayin': Summon Pome Wraith"] = {
83410,
},
["I Ain't Sayin': Summon Corn Stalker"] = {
83411,
},
["Force Flying"] = {
83412,
},
["Dark Ranger Velonara Shadow Channel Cathedral gjc"] = {
83413,
},
["Atar voluntad"] = {
83432,
84246,
},
["Summon Lt Add Effect"] = {
83435,
},
["Summon Lt Add Periodic"] = {
83436,
},
["Summon Lt Add Trigger"] = {
83437,
},
["Summon Caster Add Periodic"] = {
83440,
},
["Summon Caster Add Trigger"] = {
83441,
},
["Summon Caster Add Effect"] = {
83442,
},
["Liberar dragón"] = {
83447,
83589,
83590,
83591,
122132,
},
["Forma acuática (visual)"] = {
83448,
},
["Force Player to Summon Anduin"] = {
83451,
},
["Escoltando a Zen'kiki"] = {
83456,
83819,
},
["Sin coste de maná ni regeneración de maná"] = {
83458,
},
["Trabazón enredador"] = {
83463,
159068,
169632,
169635,
},
["Cadenas mágicas"] = {
83464,
83467,
84238,
86802,
86803,
86805,
},
["Shockwave Summon Search"] = {
83466,
},
["Elemental Spawn Effecct"] = {
83469,
},
["Instructor de Misiles Arcanos"] = {
83470,
},
["Vientos azotadores"] = {
83472,
83498,
375569,
},
["Agro de Ciclón"] = {
83475,
},
["Eyectar pasajeros 3-8"] = {
83477,
},
["Water Explosion (Down)"] = {
83479,
},
["Stormcaller Ping"] = {
83483,
},
["El peor druida: matanza de fauna"] = {
83484,
},
["Aura de guardián de Zen'Kiki"] = {
83485,
},
["Sharpbeak Taxi - Camp to Jintha'Alor - Force Cast"] = {
83486,
},
["Cadena"] = {
83487,
90106,
122071,
144171,
152686,
154200,
154201,
155751,
155753,
159528,
159531,
169946,
175770,
175774,
178670,
179847,
182257,
182383,
191992,
192104,
202024,
202025,
211409,
234022,
234023,
237616,
255821,
255822,
321096,
337588,
347160,
347637,
1311852,
1311853,
1311854,
},
["Remate"] = {
83489,
83490,
306740,
},
["Llamar vientos"] = {
83491,
},
["Bendición de Al'Akir"] = {
83493,
},
["Taxi: Aerie Peak to Stormfeather Outpost"] = {
83496,
},
["Pellejo de cristal"] = {
83497,
},
["Vientos espirales"] = {
83500,
160948,
167203,
296389,
328576,
359592,
},
["Llama eterna"] = {
83503,
156322,
187053,
187054,
461432,
},
["Añublo de Ozumat"] = {
83506,
83518,
83525,
83561,
83585,
83607,
83608,
83672,
},
["Poder antinatural"] = {
83507,
299150,
299151,
},
["Sin coste de maná"] = {
83511,
},
["¡Sáname!"] = {
83514,
83517,
84281,
129534,
},
["Liberar esclavo"] = {
83522,
155666,
},
["Neblina de apocalípsea"] = {
83523,
},
["Invocar añublo de Ozumat"] = {
83524,
83606,
},
["Arenas chispeantes"] = {
83567,
},
["[DND] Falling"] = {
83569,
},
["Brebaje de añublo"] = {
83573,
83575,
},
["Adhesivo acídulo"] = {
83574,
},
["Interrogando"] = {
83577,
247396,
1244409,
1244418,
1282106,
},
["Toma de tierra"] = {
83581,
116610,
139252,
},
["Invocar murciélago renegado"] = {
83584,
},
["Verborrea demente"] = {
83586,
},
["Preguntar a esclavo"] = {
83588,
},
["Ascensión terránea"] = {
83593,
},
["Zancada de las Sombras"] = {
83599,
87543,
},
["Aura de murciélago renegado"] = {
83600,
},
["Dilatación temporal"] = {
83601,
210339,
210345,
233296,
233297,
233298,
357170,
361029,
393828,
},
["Throw Land Mines Summon"] = {
83602,
},
["Toque pétreo"] = {
83603,
},
["Invocar caballo mesteño de Vega del Amparo"] = {
83604,
},
["Relinchar"] = {
83605,
},
["Veneno atrófico"] = {
83609,
381637,
392388,
},
["Humano que lleva un barril"] = {
83610,
},
["Ceguera abisal"] = {
83611,
},
["Vientos ciclónicos"] = {
83612,
84092,
},
["Humano que lleva una tabla"] = {
83615,
},
["Spider Slay"] = {
83621,
},
["Electrogolpe"] = {
83624,
83625,
},
["Baño de sangre"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
186727,
186728,
335096,
461288,
473995,
1213797,
1213832,
},
["Spider Slay Kill Credit"] = {
83642,
},
["Espuma resbaladiza"] = {
83643,
83645,
274507,
274516,
},
["Throw Land Mines Target Trigger"] = {
83646,
},
["Summon Kite Add Effect"] = {
83647,
},
["Summon Kite Add Trigger"] = {
83648,
},
["Summon Kite Add Periodic"] = {
83649,
},
["Machaque enfurecido"] = {
83650,
},
["Kite Add Spawn Speed"] = {
83651,
},
["Puño martillo"] = {
83654,
83655,
117219,
141104,
},
["Invocar espíritus ardientes"] = {
83656,
},
["Mirada infernal"] = {
83657,
},
["Summon Temple Finale Camera"] = {
83659,
},
["Evocación dracónica"] = {
83660,
},
["Test Missile"] = {
83663,
271430,
271432,
},
["Aliento de Koristrasza"] = {
83664,
},
["Kte Add Visual"] = {
83665,
},
["Comprobar Gélido"] = {
83674,
},
["Cue Anduin Interrogation"] = {
83679,
},
["Set Health (Random 75-100%)"] = {
83680,
},
["Asalto frenético"] = {
83693,
107120,
107121,
125900,
125902,
134983,
146527,
146531,
146535,
146536,
236720,
236725,
279051,
279052,
279056,
279061,
340056,
391140,
},
["Preludio de Latigazo de llamas"] = {
83694,
},
["Temple Finale Camera Timer"] = {
83696,
},
["Cajón trogg"] = {
83699,
},
["Phase Shift: Temple Completion"] = {
83700,
},
["Summon Berserkers"] = {
83701,
},
["Cosmetic - Uldum Statue Anim Kit"] = {
83702,
87617,
87640,
},
["Sobre el agua"] = {
83704,
},
["Interrogación de Anduin"] = {
83708,
},
["Rotura terrestre"] = {
83714,
83736,
84175,
153600,
153632,
153636,
153637,
},
["Bomba de peste"] = {
83716,
266459,
266926,
266948,
266953,
267648,
269676,
277542,
277553,
328489,
328498,
328501,
332310,
332330,
341408,
357608,
},
["Alas ígneas"] = {
83729,
},
["Cosmetic - Fire Beam State Base"] = {
83740,
},
["Cosmetic - Frost Beam State Base"] = {
83741,
},
["Cosmetic - Lightning Beam State Base"] = {
83742,
},
["Cosmetic - Twilight Fire Beam State Base"] = {
83743,
},
["Resguardo contra el Agua"] = {
83745,
},
["Resguardo de aire"] = {
83746,
},
["Encogeseta"] = {
83747,
},
["Summon Deathstalker Yorick"] = {
83751,
},
["Invocar a Crowley"] = {
83752,
84055,
85877,
187008,
187011,
187020,
},
["Invocar Colmillo de Sangre"] = {
83753,
84054,
85878,
90209,
},
["Desaparición de todas las invocaciones"] = {
83754,
83770,
83840,
83935,
84011,
84065,
84066,
84173,
84174,
84940,
85080,
85165,
85166,
85520,
85865,
88763,
88794,
89294,
89982,
90127,
90131,
90204,
90414,
90749,
91357,
91392,
91606,
94430,
97583,
110766,
129857,
168608,
362926,
},
["Cancelar invocar"] = {
83755,
},
["Invocar escondite"] = {
83756,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Waterbolt"] = {
83757,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Firebolt"] = {
83758,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Airbolt"] = {
83759,
},
["Spider Slay Aura"] = {
83761,
},
["Summon Crowley/Bloodfang Master"] = {
83762,
},
["Armoire Camera"] = {
83763,
83764,
84103,
84111,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Earthbolt"] = {
83765,
},
["Forma de oso (visual)"] = {
83766,
},
["Armore Camera"] = {
83768,
83769,
84104,
84112,
},
["Caballo mesteño de Vega del Amparo"] = {
83771,
},
["Conversation Trigger 01"] = {
83773,
83774,
83782,
84076,
},
["Conversation Trigger 02"] = {
83775,
83777,
83955,
84077,
85602,
},
["Conversation Trigger 03"] = {
83779,
83787,
85604,
},
["Dardo tóxico"] = {
83780,
254962,
256480,
453887,
},
["Reverse Cast Ride Vehicle"] = {
83781,
83904,
84109,
84470,
84898,
91945,
119963,
183933,
192549,
198177,
},
["Conversation Trigger 04"] = {
83784,
85202,
85606,
},
["Kill Credit Yorick"] = {
83786,
},
["Esconderse en ropero"] = {
83788,
},
["Aplastar champiñón"] = {
83789,
},
["Descarga de aire"] = {
83791,
83822,
},
["Llena una bolsa de brotes milagrosos de Verlok"] = {
83792,
},
["Armoire Invis"] = {
83793,
},
["Manía fúngica"] = {
83796,
},
["Flema de Kirtonos"] = {
83797,
},
["Descarga terrestre"] = {
83799,
301888,
392530,
},
["Aura de flema de gárgola"] = {
83800,
},
["Pierevuelto"] = {
83803,
},
["Trampiñón"] = {
83804,
},
["Trufameneo"] = {
83805,
},
["Cosmetic - Air Channel"] = {
83809,
},
["Cosmetic - Water Channel"] = {
83810,
},
["Cosmetic - Fire Channel"] = {
83811,
},
["Oso apestado cautivo liberado"] = {
83813,
},
["Tierra aplastante"] = {
83824,
165314,
165346,
240634,
240636,
240653,
240688,
374238,
409258,
},
["Red Corretela"] = {
83826,
83827,
},
["Entrañas de vaca visibles"] = {
83828,
},
["Lobo de mar borracho"] = {
83829,
83831,
83832,
},
["Cosmetic Wildhammer Fog"] = {
83830,
},
["Invocar cajón orco"] = {
83835,
},
["Invocar asediador Crepuscular"] = {
83836,
},
["Recoger cajón orco"] = {
83837,
83838,
},
["Grumete orco"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["Acabar emboscada"] = {
83846,
},
["Colocar carne de basilisco"] = {
83851,
},
["North Tide's Fire"] = {
83859,
},
["Púa de piedra"] = {
83861,
170925,
170926,
170927,
170928,
343060,
343063,
343067,
369674,
},
["Sea Pup Trigger"] = {
83865,
},
["Idle 1.25 sec - Explode"] = {
83880,
83881,
},
["Interrumpir puerta"] = {
83883,
},
["Twilight Gate Complete"] = {
83886,
},
["Puerta Elemental completa"] = {
83887,
},
["Mulgore - Coldridge Valley - Judgment Credit Periodic"] = {
83888,
},
["Idle 1.50 sec - Explode"] = {
83890,
83891,
},
["Idle 1.75 sec - Explode"] = {
83892,
83893,
},
["Idle 2 sec - Explode"] = {
83894,
83895,
},
["Efecto de Consumo"] = {
83900,
},
["Azote con barril"] = {
83901,
},
["Liberar pollo de matorral mutante malsano"] = {
83902,
},
["¡Explosión de pollo de matorral!"] = {
83903,
},
["Boca del ettin"] = {
83907,
},
["Despejar Fuerza del oleaje"] = {
83909,
},
["Cancel Consumption Ride"] = {
83911,
},
["Aura de entrada"] = {
83912,
},
["Leaving Aura"] = {
83913,
},
["Púa cerebral"] = {
83915,
},
["Eavesdropping Credit"] = {
83916,
},
["Lanzamiento de shuriken"] = {
83918,
114014,
193411,
193412,
1269343,
1269680,
},
["Liberar víctima enredada"] = {
83919,
83921,
83927,
},
["Lanzar plátanos"] = {
83920,
},
["Hoja empapada en grog"] = {
83930,
},
["Invocar a Perico Jr."] = {
83932,
},
["Plantar estandarte del Anillo de la Tierra"] = {
83934,
},
["Refuerzo"] = {
83942,
83943,
126736,
},
["Piedra presta"] = {
83944,
},
["Este muerto está muy vivo"] = {
83950,
84559,
},
["Tienes un correo"] = {
83951,
},
["Envuelto en las Sombras"] = {
83952,
1247091,
},
["Por gran justicia"] = {
83953,
118483,
},
["Aliento sobrecalentado"] = {
83956,
},
["Llamas bailarinas"] = {
83957,
83962,
84106,
120348,
149975,
149980,
150529,
217603,
217607,
246654,
},
["Banca móvil"] = {
83958,
},
["Mención de honor"] = {
83959,
83960,
},
["Agatha Broadcast"] = {
83978,
},
["Vínculo de las Val'kyr"] = {
83979,
84204,
},
["Invocar zancudo volador"] = {
83980,
},
["Invocar a Agatha"] = {
83982,
85152,
85870,
91768,
},
["Zumo de lima"] = {
83983,
},
["Llamas de escape de zancudo volador"] = {
83984,
},
["Pulverizador de añublo"] = {
83985,
83986,
88945,
88946,
89440,
89441,
96365,
96366,
192613,
192614,
248956,
255226,
261748,
268652,
282163,
282167,
282781,
283878,
284989,
286400,
},
["Despejar poder de espíritu"] = {
83987,
},
["Notificar a Agatha"] = {
83990,
},
["Deslizamiento diagonal"] = {
83991,
},
["Invocar gárgola de ébano"] = {
83994,
},
["Efecto de deslizamiento diagonal"] = {
83995,
},
["Summon FTM 01"] = {
83998,
},
["Summon FTM 02"] = {
83999,
},
["Summon FTM 03"] = {
84000,
},
["Summon FTM 04"] = {
84001,
},
["Summon FTF 01"] = {
84002,
},
["Summon FTF 02"] = {
84003,
},
["Summon FTF 03"] = {
84004,
},
["Summon FTF 04"] = {
84005,
},
["Montar sobre gárgola"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Rotura de rezón de elementium"] = {
84008,
},
["Liberar gárgola de ébano"] = {
84009,
},
["Aullasino"] = {
84012,
84992,
},
["Oscuridad profana"] = {
84013,
},
["Punición profana"] = {
84014,
},
["Invocar Val'kyr sometida"] = {
84016,
84149,
84198,
},
["Vuelo de las Val'kyr"] = {
84017,
84691,
84692,
84693,
84695,
85073,
85074,
1252190,
1252191,
1252192,
1252516,
1252517,
1252527,
},
["Escudo de aire"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["¡Levántate!"] = {
84022,
113143,
113144,
},
["Close Escort: Earthen Catapult Arm"] = {
84023,
},
["Close Escort: Earthen Catapult Trunk 01"] = {
84024,
},
["Close Escort: Earthen Catapult Trunk 02"] = {
84025,
},
["Close Escort: Earthen Catapult Wheel"] = {
84026,
},
["Close Escort: Earthen Catapult Beam 01"] = {
84027,
},
["Close Escort: Earthen Catapult Beam 02"] = {
84028,
},
["Rise! Summon Effect"] = {
84029,
},
["Perforar espina"] = {
84031,
96099,
},
["Samuelson desenmascarado"] = {
84033,
},
["Update Zone Auras and Phase Shift (Demon Creator)"] = {
84034,
},
["Fundir obsidium"] = {
84038,
},
["Diamant Ping 000"] = {
84040,
},
["Diamant Ping 000, Master"] = {
84041,
},
["Diamant Ping 001"] = {
84042,
},
["Diamant Ping 001, Master"] = {
84043,
},
["Diamant Ping 002"] = {
84044,
},
["Diamant Ping 002, Master"] = {
84045,
},
["Diamant Ping 003"] = {
84046,
},
["Diamant Ping 003, Master"] = {
84047,
},
["Diamant Ping 004"] = {
84048,
},
["Diamant Ping 004, Master"] = {
84049,
},
["Diamant Ping 005"] = {
84050,
},
["Diamant Ping 005, Master"] = {
84051,
},
["Escudo Crepuscular"] = {
84052,
},
["Summon Fenris Actors"] = {
84053,
},
["Invocar a Phin Odelic"] = {
84056,
},
["Summon Bartolo Ginsetti"] = {
84057,
},
["Invocar al maestro cultural Dibbs"] = {
84058,
},
["Invocar al magistrado Henry Maleb"] = {
84059,
},
["Invocar al custodio Herrera"] = {
84060,
},
["Invocar Sophia"] = {
84061,
},
["Emote State - Applause / Cheer"] = {
84062,
},
["Cosmetic - State Dead (Animation Kit)"] = {
84063,
359824,
},
["Explosión de Púa de piedra"] = {
84064,
},
["Summon Fenris Camera"] = {
84068,
},
["Invocar a Therazane"] = {
84069,
},
["Emote State - Shout / Cheer"] = {
84070,
},
["Emote State - Exclaim / No"] = {
84072,
},
["Deepholm Intro Teleport"] = {
84073,
},
["Summon Chest Visual"] = {
84074,
},
["General Trigger 08"] = {
84078,
},
["General Trigger 09"] = {
84079,
},
["Lanzar cuchillo"] = {
84088,
103597,
197131,
278092,
278093,
278096,
328969,
419460,
440105,
440107,
448030,
1222072,
1222086,
},
["Seat 02"] = {
84090,
84091,
90791,
90792,
91658,
91659,
},
["Forcecast Teleport"] = {
84093,
},
["Sangre de los huargen"] = {
84094,
84095,
84096,
84097,
84098,
84099,
},
["Lanzas de rebanacabezas"] = {
84100,
},
["Deepholm Intro Taxi"] = {
84101,
},
["General Trigger 10"] = {
84102,
84107,
},
["Mancha de babaexplosión"] = {
84105,
},
["Ozumat Channel Backwards"] = {
84110,
},
["Force Cast Fenris Camera"] = {
84113,
},
["General Trigger 11"] = {
84114,
},
["Canal de absorción de cristal"] = {
84115,
},
["Set Therazane Faction Neutral"] = {
84116,
},
["See Quest Invis 16"] = {
84117,
87015,
89340,
91970,
98415,
98539,
105160,
106494,
124266,
},
["Sit Ground / Sit Loop / Ground Up on fade"] = {
84119,
},
["Cosmetic - Strike Impact (Visual Only - Base - no sound)"] = {
84121,
},
["Tósigo paralizador"] = {
84125,
88876,
},
["Llamar escórpido"] = {
84126,
89424,
},
["Summon Lordaeron Actors"] = {
84127,
},
["Summon Sylvanas + Horse"] = {
84128,
},
["Summon FT Felstone 01"] = {
84129,
},
["Summon FT Felstone 02"] = {
84130,
},
["Summon FT Felstone 03"] = {
84131,
},
["Summon FT Andorhal 01"] = {
84132,
},
["Summon FT Andorhal 02"] = {
84133,
},
["Summon FT Andorhal 03"] = {
84134,
},
["Summon FT Andorhal 04"] = {
84135,
},
["Proyectil de mercancías"] = {
84136,
84138,
84141,
84142,
84144,
},
["Notificar Val'kyr"] = {
84145,
84195,
},
["Filo de navaja"] = {
84146,
1253053,
},
["Pistola de irradiación"] = {
84148,
},
["Sirena gemebunda"] = {
84152,
},
["Petrified Delicacies Complete Trigger"] = {
84153,
},
["Llamamiento a las armas"] = {
84155,
160051,
161332,
161334,
161337,
161340,
161341,
161363,
161364,
161368,
161369,
161370,
161371,
161676,
161677,
161678,
161679,
161904,
161929,
161930,
161931,
164978,
166291,
166331,
173678,
174884,
174888,
176427,
176429,
176455,
176456,
188735,
258372,
283662,
284524,
338387,
339625,
339626,
339637,
339646,
345917,
348123,
356684,
364858,
395266,
395268,
397251,
},
["Cancel Pebble Summon Aura"] = {
84156,
},
["Draco caído"] = {
84160,
},
["Capturar energía"] = {
84163,
},
["Invocar caballo de guerra renegado"] = {
84164,
},
["Montar sobre el caballo de Sylvanas"] = {
84166,
},
["Invocar tótem mermado"] = {
84169,
},
["Depleted Totem Credit"] = {
84170,
},
["Soldado de caballería renegado"] = {
84177,
},
["Petrified Gloom Bat Cover"] = {
84178,
},
["General Trigger 01"] = {
84179,
84194,
},
["Mátame"] = {
84180,
84181,
244898,
},
["Lordaeron Complete"] = {
84185,
},
["Stand Anim w/ No Variants"] = {
84188,
110851,
},
["Lordaeron Area Aura"] = {
84189,
},
["Desaparición de guardiana val'kyr sometida"] = {
84191,
},
["Baraja de Oficios"] = {
84193,
},
["Saludo de guardia del Terror"] = {
84199,
84200,
},
["The Reckoning: Summon Sylvanas"] = {
84208,
},
["The Reckoning: Summon Koltira"] = {
84209,
},
["Glifo de Desvío"] = {
84210,
84212,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["Ingenuidad gnoma"] = {
84213,
194543,
},
["The Reckoning: Channel Target Sylvanas"] = {
84214,
},
["Adoración naga"] = {
84216,
},
["Twilight Sermon Completion Credit"] = {
84217,
},
["The Reckoning: Summon Portal"] = {
84218,
},
["The Reckoning: Channel Target Koltira"] = {
84219,
},
["The Reckoning: Channel Target Portal"] = {
84221,
},
["Vehicle - Switch to Seat 1"] = {
84223,
},
["Vehicle - Switch to Seat 2"] = {
84224,
},
["Vehicle - Switch to Seat 3"] = {
84225,
},
["Vehicle - Switch to Seat 4"] = {
84226,
},
["Vínculo de espíritu feral"] = {
84230,
84231,
84236,
84237,
},
["The Reckoning: Chain 01"] = {
84239,
},
["Invocar crocolisco"] = {
84242,
105309,
},
["En sigilo"] = {
84244,
342366,
343019,
},
["Esporas viles"] = {
84245,
1291510,
1291512,
1291513,
1291607,
1291612,
},
["The Reckoning: Force Phase"] = {
84252,
},
["The Reckoning: Master Script"] = {
84255,
},
["Aplastamiento de cráneo"] = {
84256,
277112,
407284,
407285,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["Garra trepadora"] = {
84263,
92137,
},
["Tonel de pólvora"] = {
84265,
119033,
119034,
196318,
196321,
196322,
205236,
205237,
205238,
205239,
205291,
},
["Invocar caballo"] = {
84267,
},
["Invocar a lady Jorobas"] = {
84268,
},
["Reverse Cast Ride - CUSTOM"] = {
84273,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Pequeño estado de explosión de polvo"] = {
84277,
},
["Invocar Harrison"] = {
84278,
87673,
89360,
90384,
90727,
91527,
92855,
94010,
94051,
94249,
94276,
94576,
},
["Summon Chest 00"] = {
84279,
},
["Summon Chest 01"] = {
84280,
},
["Tajo de la Plaga"] = {
84282,
},
["Summon Brazier Bunny"] = {
84284,
},
["Invocar imagen clonada"] = {
84285,
85911,
86266,
86782,
87668,
90717,
94055,
94141,
},
["Reverse Cast Mirror Image"] = {
84287,
85913,
86271,
86783,
87669,
90745,
91429,
93995,
97281,
97650,
98066,
98580,
111233,
153034,
},
["Release Ebon Gargoyle Credit"] = {
84289,
},
["A Different Approach: Bunny to Zen'Kiki"] = {
84290,
},
["Invocar pigmeo"] = {
84291,
},
["Phase Timer"] = {
84292,
},
["Phase Quest 1 and Transform"] = {
84293,
},
["Ping All Summons 01"] = {
84295,
},
["Autoatontarse"] = {
84296,
87691,
},
["Encender mecha"] = {
84299,
137481,
450716,
453207,
456523,
465559,
1218010,
},
["Fuse Mod Aura Vision"] = {
84300,
},
["Ping All Summons 02"] = {
84302,
},
["Ping Harrison 00"] = {
84303,
},
["Reverse Cast - Ping Harrison"] = {
84304,
},
["Empapado"] = {
84305,
257607,
257854,
},
["Empapar"] = {
84306,
163183,
375249,
458290,
458292,
},
["Resurrección oscura"] = {
84307,
332697,
332830,
333031,
1252852,
},
["The Good People of Hearthglen: Vant Credit"] = {
84312,
},
["The Good People of Hearthglen: Mendelev Credit"] = {
84313,
},
["Invocar cofres"] = {
84314,
},
["The Good People of Hearthglen: Bree Credit"] = {
84315,
},
["The Good People of Hearthglen: Alphus Credit"] = {
84316,
},
["Ride Vehicle - Seat 4"] = {
84319,
},
["Player Spawn Nuke"] = {
84320,
},
["Summon Nuke Bunny"] = {
84322,
},
["Play Alarm Sound"] = {
84326,
},
["Sacrificio ardiente"] = {
84327,
147422,
},
["Player Spawn Chests Vehicle"] = {
84328,
},
["Haz invisible de cofres"] = {
84329,
},
["Summon Chests Vehicle"] = {
84330,
},
["Forma vil"] = {
84331,
},
["Metamorphosis Visual"] = {
84332,
},
["Invocar Machacamiedo"] = {
84333,
},
["Teleport Camera"] = {
84334,
84830,
86952,
89322,
89351,
90802,
91427,
93475,
93944,
93948,
94018,
94056,
94190,
94250,
95489,
97399,
98080,
},
["Reverse Cast Ride Camera Bunny (Seat 5)"] = {
84335,
},
["Ride Vehicle - Seat 5"] = {
84336,
},
["Eyectar creador demoníaco"] = {
84337,
},
["Teletransportar a jugador"] = {
84338,
89349,
90093,
90341,
90496,
90812,
91747,
91820,
92101,
94546,
94670,
94689,
95222,
95856,
97003,
97410,
97629,
97665,
97714,
97932,
97937,
98063,
98156,
98823,
102784,
102835,
104421,
104548,
105056,
106009,
110360,
110535,
110778,
110998,
113741,
114601,
116373,
116602,
117759,
125382,
129944,
129947,
137541,
139936,
140740,
141311,
170303,
170392,
217765,
236016,
246089,
272114,
290972,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Camera Bunny Eject"] = {
84339,
},
["Paquexplosivo de seforio volátil"] = {
84340,
84409,
},
["Autoeyectarse"] = {
84341,
},
["Despojador a distancia"] = {
84342,
84421,
140736,
225762,
},
["Rayo de relaciones"] = {
84343,
},
["Proyector holográfico"] = {
84349,
},
["Zumbido molesto"] = {
84350,
},
["Barbacoa goblin"] = {
84351,
84352,
84429,
},
["Muy satisfecho"] = {
84354,
},
["Stone Visual"] = {
84355,
},
["Crear portal (portal azul)"] = {
84358,
},
["Portal azul"] = {
84359,
},
["Montar sobre Picotormenta"] = {
84362,
},
["Without Captain or Crew Completion"] = {
84363,
},
["Cámara 1"] = {
84364,
},
["Cámara 2"] = {
84365,
},
["Teleport - Baradin Hold"] = {
84367,
},
["Grilletes Arcanos"] = {
84368,
210603,
375237,
392337,
399025,
452448,
452451,
},
["Invocar montón de oro"] = {
84369,
},
["Zeppy Cosmetic"] = {
84371,
},
["Llamas crepitantes"] = {
84372,
128880,
219832,
},
["Summon Drum & Flames"] = {
84373,
},
["Turíbulo sagrado"] = {
84375,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["Bendición de Uther"] = {
84378,
85752,
187359,
},
["Recoger insignia de los Renegados"] = {
84379,
},
["Teleport - Slagworks"] = {
84380,
},
["Teleport - Warden's Vigil"] = {
84381,
},
["Teleport - Ironclad Garrison"] = {
84382,
},
["Teleport - East Spire"] = {
84383,
},
["Teleport - South Spire"] = {
84384,
},
["Teleport - West Spire"] = {
84385,
},
["Halo de Ophelia"] = {
84388,
},
["Tawn Winterbluff Credit"] = {
84397,
},
["Stormcaller Mylra Credit"] = {
84398,
},
["Hargoth Dimblaze Credit"] = {
84399,
},
["Transformación de Ophelia"] = {
84400,
},
["Sobrehombros de calavera"] = {
84401,
},
["Puñado de tornillos de obsidium"] = {
84403,
},
["Auténticas gafas de ingeniero Jr."] = {
84406,
},
["Pistola de descarga de gran potencia"] = {
84411,
},
["Caja de aparejos Maestro del Cebo"] = {
84415,
},
["Caja de herramientas de elementium"] = {
84416,
},
["Truenopalo volátil"] = {
84417,
},
["Taladro de garganta bien afinado"] = {
84420,
},
["Asesino de cartón"] = {
84425,
94548,
},
["Cebo giratorio tratado con calor"] = {
84430,
95244,
},
["Machacapollos derrotado"] = {
84431,
},
["Culatazo 5000"] = {
84432,
},
["Lanzar misión"] = {
84437,
85968,
86592,
87965,
93079,
93217,
96356,
102470,
102796,
103090,
105423,
106467,
111622,
111765,
112086,
115653,
118019,
118577,
124050,
128267,
129199,
129202,
129207,
129209,
129214,
130044,
130057,
130058,
130059,
130064,
130072,
130565,
130566,
130567,
130568,
130570,
130572,
130578,
130582,
131745,
131749,
400524,
},
["Cortar cara"] = {
84440,
89217,
},
["Efecto de Aliento vil"] = {
84443,
},
["Bloody Explosion (Green) (World)"] = {
84444,
},
["Barrera cristalina"] = {
84445,
},
["Crear bastón de las estrellas"] = {
84446,
},
["Azotar hasta hacer puré"] = {
84447,
},
["Aliento abrasador"] = {
84448,
99384,
196621,
305978,
313973,
316704,
316875,
369799,
371017,
402048,
402049,
402050,
402051,
407393,
412556,
417312,
418680,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Lavado de sangre"] = {
84454,
90946,
},
["Summon Provincial Minuteman 2"] = {
84456,
},
["Summon Provincial Minuteman 3"] = {
84457,
},
["Summon Provincial Minuteman 4"] = {
84458,
},
["Aura de Detectar chispa"] = {
84459,
},
["Instrucción de combate"] = {
84460,
323071,
343235,
},
["Sparkle Aura"] = {
84461,
89097,
93096,
},
["Comunión terrestre"] = {
84462,
},
["Portal a la Vorágine"] = {
84463,
84464,
},
["General Trigger 2 to Current Target"] = {
84471,
},
["Inicializar Escoltar a Harrison"] = {
84473,
},
["Summon Harrison 00"] = {
84475,
},
["Harrison Escort Periodic"] = {
84476,
},
["Aura de Harrison"] = {
84477,
},
["Harrison Ping Self Applied"] = {
84478,
},
["Harrison Ping Self Removed"] = {
84479,
},
["La milicia de granjeros"] = {
84480,
},
["Generic Quest Invisibility Detection 10"] = {
84481,
96718,
},
["Summon Provincial Minuteman 1 (Guardian)"] = {
84482,
},
["The Depravity of the Forsaken: Summon Camera"] = {
84483,
},
["The Depravity of the Forsaken: Summon Aradne"] = {
84484,
},
["Guijarro"] = {
84492,
243631,
},
["Oleada cristalina"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["Mácula vil"] = {
84497,
84498,
278350,
386931,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["Forcecast Trapcap"] = {
84508,
},
["Herido de muerte"] = {
84511,
93469,
130854,
130855,
183989,
247540,
},
["Teletransporte a Infralar"] = {
84513,
84515,
},
["Barril de cerveza explosiva"] = {
84514,
84516,
84517,
},
["Colisión de relámpago"] = {
84521,
84522,
},
["[DND] Immune"] = {
84523,
},
["The Depravity of the Forsaken: Force Phase"] = {
84525,
},
["Inestabilidad eléctrica"] = {
84526,
84527,
84529,
},
["Frenesí de cerveza"] = {
84528,
},
["Generic Camera Channeling Beam"] = {
84530,
88168,
},
["Cosmetic Net"] = {
84531,
84536,
112838,
160214,
},
["The Depravity of the Forsaken: Aradne Lightning"] = {
84532,
},
["Fanatismo"] = {
84535,
111376,
269262,
269267,
270596,
278615,
278982,
278989,
284459,
314179,
1237886,
},
["Adhesión estática"] = {
84545,
87618,
87619,
171094,
171098,
210927,
211062,
211400,
351960,
390286,
390335,
390338,
390437,
390438,
390450,
394391,
394406,
396004,
412610,
412611,
412612,
415214,
},
["Montar sobre demoledor orco"] = {
84549,
84569,
},
["Pérdida"] = {
84550,
146360,
},
["Lying Wounded 1"] = {
84557,
},
["Lying Wounded 2"] = {
84558,
},
["Sangre en el agua"] = {
84563,
128014,
142212,
153237,
153248,
175378,
175379,
216263,
270547,
276431,
276433,
279893,
279895,
297927,
297942,
358443,
358459,
358460,
358461,
},
["Barrera de filos"] = {
84567,
103419,
149661,
149664,
149696,
},
["Retorcer fase"] = {
84568,
84737,
84838,
},
["Abandonar demoledor"] = {
84573,
},
["Corriente propulsora"] = {
84576,
84577,
84578,
84610,
89771,
90675,
90676,
390949,
390956,
390995,
391000,
391001,
405103,
405113,
405125,
462817,
462820,
465947,
465948,
465949,
},
["Vientos de desvío"] = {
84589,
},
["[DND] Branching Death"] = {
84592,
},
["Oleada tormentosa"] = {
84596,
84603,
88055,
88056,
136498,
201845,
201846,
275336,
276726,
386694,
387261,
387269,
387333,
388691,
388762,
396158,
399054,
404238,
427518,
447996,
456045,
456046,
456047,
456048,
456049,
466486,
},
["Empedrado"] = {
84597,
141200,
141201,
},
["Viento arremolinado"] = {
84598,
131682,
131683,
131684,
131693,
131694,
263255,
263758,
468439,
468440,
468442,
471805,
1213229,
1213233,
1279961,
1279996,
},
["Summon Harrison 01"] = {
84600,
},
["Harrison Throw Staff"] = {
84602,
},
["Defender bonus de control"] = {
84606,
},
["Bastión de defensa"] = {
84608,
199128,
},
["Salva de descarga acuática"] = {
84618,
84623,
},
["Summon Staff Bunny"] = {
84624,
},
["On To Something Quest Complete"] = {
84625,
},
["Staff Impact"] = {
84639,
},
["Tormenta de granizo"] = {
84644,
86367,
258754,
258755,
1286760,
1286762,
1286763,
1286769,
1286788,
1286949,
1287414,
},
["Viento escalofriante"] = {
84645,
239549,
449731,
},
["Vehicle Timer Aura"] = {
84648,
},
["Norsala Interact Credit"] = {
84649,
},
["Transformar bastón"] = {
84656,
},
["Centinela de Feralas"] = {
84657,
},
["Valiente Viento Libre"] = {
84658,
},
["Moonbeam Visual"] = {
84660,
96433,
98717,
128281,
193218,
240200,
},
["Generic Quest Invisibility 16"] = {
84667,
},
["Phase Shift 1"] = {
84676,
},
["Staff Camera Beam"] = {
84681,
},
["Ride Vehicle - Seat 1 - From Generic Reverse Cast"] = {
84683,
},
["Reverse Cast Ride S2"] = {
84686,
},
["Player Cast Beam"] = {
84688,
},
["Short Circuit Visual"] = {
84689,
93530,
94659,
},
["Short Circuit Visual 01"] = {
84690,
},
["[DND] Create Item - Sapta (H)"] = {
84694,
},
["[DND] Create Item - Sapta (A)"] = {
84696,
},
["[DND] Create Item - Totem (H)"] = {
84697,
},
["[DND] Create Item - Totem (A)"] = {
84698,
},
["Teletransporte al Trono de Therazane"] = {
84699,
100335,
},
["Teletransporte al Templo de la Tierra"] = {
84700,
},
["Impacto de relámpago"] = {
84701,
111544,
},
["Resplandor azul"] = {
84702,
},
["Staff to Watcher Beam"] = {
84703,
},
["See Quest Invis 17"] = {
84704,
90941,
91971,
94680,
98218,
105161,
109067,
124267,
},
["See Quest Invis 18"] = {
84707,
87236,
89216,
94477,
98071,
105162,
124268,
175590,
},
["Presencia de Cenarius"] = {
84708,
86464,
},
["Poción tóxica"] = {
84713,
114873,
},
["Control de cabeza de playa"] = {
84719,
84720,
},
["Base de Resplandor azul"] = {
84744,
},
["Staff to Watcher Beam Backup"] = {
84750,
},
["Raptor fosilizado"] = {
84751,
90619,
},
["Prole fosilizada"] = {
84752,
89693,
},
["Quest Invisibility 10"] = {
84753,
},
["Montar sobre vehículo de Tol Barad"] = {
84754,
},
["Quest Invisibility 15"] = {
84755,
},
["Quest Invisibility 5"] = {
84756,
88195,
},
["Quest Invisibility 20"] = {
84757,
},
["Invisibility Detection Quest 5"] = {
84758,
89521,
89531,
89559,
91416,
},
["Invisibility Detection Quest 10"] = {
84759,
},
["Invisibility Detection Quest 20"] = {
84760,
},
["Invisibility Detection Quest 1"] = {
84761,
},
["Prueba de haz"] = {
84764,
},
["Invisibility Detection Quest 10 PLAYER"] = {
84771,
},
["Invisibility Detection Quest 5 PLAYER"] = {
84772,
},
["Timer Aura - Invis Detect 10"] = {
84773,
},
["Invisibility Detection Quest 15 PLAYER"] = {
84774,
},
["Timer Aura - Invis Detect 20"] = {
84775,
},
["Invisibility Detection Quest 20 PLAYER"] = {
84777,
},
["Timer Aura - Cancel See Invis 5 and 10"] = {
84778,
},
["Reverse Cast Ride S3 (DEMON CREATOR)"] = {
84779,
101334,
},
["Camera to Statue Beam"] = {
84781,
85333,
},
["Timer Aura - Add See Invis 15"] = {
84787,
},
["Fleshburner Cosmetic Fire Aura"] = {
84788,
},
["Fleshburner Cosmetic Fire Start"] = {
84789,
},
["Dispositivo de comunicación de los Renegados"] = {
84793,
},
["Copa de beber enana 2"] = {
84796,
},
["Dardo paralizador"] = {
84799,
87341,
193258,
},
["Augh"] = {
84805,
84808,
84809,
},
["Hoja orca"] = {
84818,
},
["Enana que lleva un barril Crepuscular"] = {
84823,
},
["Sound FX 00"] = {
84826,
},
["Maestría con escudos"] = {
84827,
184927,
},
["Desguarnecer"] = {
84832,
207777,
359282,
},
["Golpe de hoja"] = {
84834,
},
["Artillería en camino"] = {
84841,
},
["Hoja de alma"] = {
84849,
84850,
189188,
200084,
},
["Poza oscura"] = {
84853,
},
["Sombras hambrientas"] = {
84856,
84859,
103021,
103023,
},
["Astillador de rocas"] = {
84857,
},
["Tromba de artillería"] = {
84858,
84864,
108040,
108041,
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177876,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
269089,
269090,
269091,
269092,
285929,
467424,
467426,
467427,
},
["Tentacle Ground Burst Effects"] = {
84860,
},
["Tentacle of Isorath Transform"] = {
84861,
},
["Descarga dorada"] = {
84869,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Revolcarse"] = {
84873,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Protohaz"] = {
84878,
},
["Cruce de cables"] = {
84881,
139324,
139325,
246185,
},
["Cámara de Gilneas 01"] = {
84882,
84884,
},
["Cámara de Gilneas 02"] = {
84885,
},
["Generic Quest Invisibility 9"] = {
84886,
},
["Magulladura oscura"] = {
84887,
84888,
195767,
354358,
},
["See Quest Invis 9"] = {
84889,
84894,
94050,
98115,
99040,
102398,
108842,
108879,
114608,
131437,
},
["Earthen Wing Flight Aura (ADD AREA RESTRICT)"] = {
84895,
},
["Invocar caravana de Fiona"] = {
84897,
85066,
85393,
},
["Pudrir"] = {
84900,
139315,
139316,
139317,
159228,
163240,
163241,
203095,
203096,
203097,
203535,
203536,
390220,
1244030,
1247378,
1255821,
1270443,
1270475,
1277016,
},
["Grupo de viaje"] = {
84901,
},
["Invocar a Tarena Golpe Solar"] = {
84902,
85217,
85402,
85405,
},
["The Rattle of Bones: Summon Arikara"] = {
84903,
},
["The Writ of History: Summon Arikara"] = {
84905,
},
["The Drums of War: Summon Arikara"] = {
84906,
},
["Generic Quest Invisibility 2 (Vehicle)"] = {
84908,
},
["Hoja de cazar de Joseph"] = {
84910,
},
["Semilla de lava"] = {
84911,
84913,
},
["Columna de lava"] = {
84912,
166516,
166518,
166519,
},
["Hielo líquido"] = {
84914,
84915,
84917,
},
["Aura criogénica"] = {
84918,
},
["Seat 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Artefactos Shu'halo"] = {
84925,
},
["Seat 01"] = {
84926,
84927,
},
["Quest Credit: What Tomorrow Brings"] = {
84929,
},
["Teletransporte a telescopio"] = {
84930,
},
["Summon Gilneas Camera"] = {
84936,
},
["Invocar a Arthura"] = {
84941,
85154,
85869,
},
["Arthura/Belmont Broadcast"] = {
84942,
},
["Gilneas Summon Master Aura"] = {
84943,
},
["Summon Belmont"] = {
84944,
85079,
},
["Machaque de gravedad"] = {
84948,
84952,
},
["Invoking the Serpent: The Rattle of Bones"] = {
84949,
},
["Invoking the Serpent: The Writ of History"] = {
84953,
},
["Invoking the Serpent: The Drums of War"] = {
84954,
},
["See Quest Invis 19"] = {
84955,
94478,
94683,
98070,
108694,
124269,
},
["Llamada del cielo"] = {
84956,
90750,
90755,
},
["Generic Quest Invisibility 19"] = {
84957,
},
["Tranquilizado"] = {
84958,
286380,
465184,
},
["Amidst Death, Life: Flower Aura"] = {
84961,
},
["Inquisición"] = {
84963,
111341,
200439,
202527,
204239,
207028,
219697,
},
["Semilla de Rayne"] = {
84964,
},
["Arrastracorrientes"] = {
84965,
84978,
84980,
84988,
84989,
85016,
85017,
85021,
85063,
85394,
85395,
85396,
85397,
87713,
87740,
87742,
89498,
89499,
89500,
89501,
95911,
95912,
207065,
207067,
207090,
207095,
207119,
207146,
212034,
212058,
214244,
},
["Llamada de victoria"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Llamada de dominancia"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Llamada de conquista"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Efecto de Sobrecarga"] = {
84972,
},
["Desplegar modo de asedio"] = {
84974,
},
["General Trigger 01 => Belmont"] = {
84975,
},
["Buscador de alcance de torres"] = {
84979,
},
["No Weapons for You!: Weapon Rack Fire"] = {
84981,
},
["Tormentas reunidas"] = {
84982,
84983,
84986,
84987,
},
["Creator See Invis"] = {
84984,
},
["Cosmetic - Chains (Base -> Left Hand)"] = {
84990,
},
["Cosmetic - Chains (Base -> Right Hand)"] = {
84991,
},
["Rayne Transform"] = {
84995,
},
["Marca de banda 1"] = {
84996,
},
["Marca de banda 2"] = {
84997,
},
["Marca de banda 3"] = {
84998,
},
["Marca de banda 4"] = {
84999,
},
["Marca de banda 5"] = {
85000,
},
["Aceite aterralobos"] = {
85003,
},
["Oleada de conquista"] = {
85011,
85022,
92216,
92220,
92221,
99717,
99718,
99748,
99749,
102439,
102440,
105135,
105136,
126707,
126708,
182059,
182060,
182068,
182072,
190026,
190028,
},
["Inicializar evento"] = {
85012,
},
["Oleada de dominancia"] = {
85013,
85024,
85027,
92218,
92219,
99719,
99720,
99742,
99743,
102435,
102436,
105137,
105138,
126705,
126706,
182057,
182058,
182067,
182070,
190027,
190030,
},
["Oleada de victoria"] = {
85014,
85032,
85034,
92217,
99721,
99722,
99746,
99747,
102432,
102433,
105139,
105140,
126700,
126702,
182062,
182063,
182069,
182071,
190025,
190029,
},
["Summon Harrison 02"] = {
85018,
},
["Summon Watcher 00"] = {
85019,
},
["Godfrey Quest Credit"] = {
85036,
},
["Update Godfrey Interactions"] = {
85037,
},
["Teletransporte a Vashj'ir"] = {
85040,
221694,
},
["Gran cruzado"] = {
85043,
85416,
},
["Harrison's Rope Beam"] = {
85051,
},
["Crecimiento de la cerveza fuerte de Cebatruenos"] = {
85070,
},
["Sombras tejidas"] = {
85072,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["Abandonar modo de asedio"] = {
85078,
},
["General Trigger 02"] = {
85081,
},
["Vendaval aullante"] = {
85084,
85085,
85086,
85136,
85137,
85158,
85159,
129963,
129964,
217966,
217967,
217968,
},
["Quest Credit: The Great Escape"] = {
85091,
},
["Update Player Auras"] = {
85092,
},
["Honor and Strength: Summon Rogues"] = {
85093,
},
["Honor and Strength: Summon Rogue SW"] = {
85094,
},
["Honor and Strength: Summon Rogue SE"] = {
85095,
},
["Generic Quest Invisibility 7"] = {
85096,
},
["See Quest Invis 7"] = {
85097,
90431,
91950,
92033,
94704,
97747,
98542,
102396,
102875,
105307,
105396,
118028,
127437,
},
["Creator Summon Debris"] = {
85116,
},
["Thrown Visual"] = {
85118,
},
["Cañón de asedio"] = {
85122,
85123,
85125,
85167,
183699,
224969,
235536,
235542,
260164,
263277,
},
["Disfraz de cultor de la Muerte"] = {
85141,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Recoger muestra de líquido"] = {
85144,
},
["Summon Neferset Infantry 1"] = {
85148,
},
["Summon Forsaken Front Actors"] = {
85149,
},
["Invocar a Cromush"] = {
85151,
85868,
90407,
90408,
},
["Invocar Daschla"] = {
85153,
85871,
},
["Invocar a Walden"] = {
85155,
85518,
85926,
},
["Invocar a Godfrey"] = {
85156,
85517,
85925,
},
["Invocar a Ashbury"] = {
85157,
85519,
85927,
},
["Watcher Ride Bunny"] = {
85160,
},
["Summon Neferset Infantry 2"] = {
85162,
},
["Summon Neferset Infantry 3"] = {
85163,
},
["Summon Forsaken Front Camera"] = {
85164,
},
["Summon Neferset Watcher 1"] = {
85168,
},
["Summon Neferset Watcher 2"] = {
85169,
},
["Defensa de choque"] = {
85170,
86611,
86613,
86614,
86618,
86630,
86635,
94490,
96042,
},
["Maestro de batalla Nahom"] = {
85171,
},
["Cosmetic - Cauldron Explosion (AOE)"] = {
85172,
},
["Cosmetic - BIG Cauldron Explosion (AOE)"] = {
85173,
},
["Llamas frías"] = {
85174,
},
["Godfrey Kill Credit"] = {
85177,
},
["Summon Ramkahen Infantry 1"] = {
85180,
},
["Forjar chispas"] = {
85185,
},
["Marcar infantería Ramkahen"] = {
85187,
},
["Mover infantería Ramkahen"] = {
85188,
85212,
},
["Orco que lleva un huevo de dragón Rojo"] = {
85193,
},
["Comienzo falso"] = {
85194,
363282,
},
["Orco que lleva un huevo de dragón Rojo al hombro"] = {
85196,
},
["Transformación de Godfrey"] = {
85198,
},
["Transformación de Ashbury"] = {
85200,
},
["Transformación de Walden"] = {
85201,
},
["Target Demon Creator"] = {
85203,
},
["Forcecast Nahom Battle Master"] = {
85204,
},
["Cancel 85149"] = {
85206,
},
["Summon Nahom Battle Camera"] = {
85208,
},
["Quest Invis 12"] = {
85213,
},
["Invocar bruto Muerdehacha"] = {
85214,
},
["Despawn Same Creator"] = {
85215,
},
["Invocar a Gidwin Trenzadorada"] = {
85218,
85404,
96564,
},
["Luz del alba"] = {
85222,
185984,
210376,
295710,
295712,
295736,
},
["Summon Ramkahen Archers 1"] = {
85224,
},
["Ping Light Bunny"] = {
85225,
},
["Mover arqueros Ramkahen"] = {
85226,
},
["Resplandor solar"] = {
85227,
90113,
92728,
131695,
},
["Humano que lleva un huevo de dragón Rojo"] = {
85229,
},
["Humano que lleva un huevo de dragón Rojo al hombro"] = {
85230,
},
["Enano que lleva un huevo de dragón Rojo"] = {
85231,
},
["Aliento fétido"] = {
85234,
161509,
183051,
215820,
215825,
251355,
261716,
290241,
397401,
},
["Putrefacción de cadáver"] = {
85236,
331651,
},
["Impacto de Traslación"] = {
85237,
},
["Explosión de polvo"] = {
85238,
94026,
120296,
133874,
138970,
165427,
283759,
298776,
327169,
359902,
359904,
359905,
393856,
440704,
},
["Summon Dust Bunny 00"] = {
85239,
},
["Invocar enjambre vibrátil"] = {
85243,
},
["Mácula huargen"] = {
85244,
98531,
98532,
},
["Pigmeo"] = {
85246,
},
["Impacto de ráfaga mágica"] = {
85249,
134651,
},
["Enterrar hoja"] = {
85252,
},
["Hedor podrido"] = {
85253,
85254,
},
["Veredicto del templario"] = {
85256,
138165,
138169,
192218,
213842,
224266,
267346,
283585,
339538,
383302,
404427,
},
["Encantamiento de Lucan"] = {
85262,
},
["Summon Argent Warden NW"] = {
85263,
},
["Summon Argent Warden NE"] = {
85264,
},
["Summon Argent Warden SE"] = {
85265,
},
["Summon Argent Warden SW"] = {
85266,
},
["Atrapar caída"] = {
85268,
85269,
85274,
85275,
85282,
89517,
89522,
89524,
89525,
89526,
214109,
214110,
255634,
255635,
255636,
255637,
391049,
},
["Invocar a Lirastrasza"] = {
85270,
},
["Lirastrasza High Elf Transform"] = {
85271,
},
["Portal Cosmetic Beam"] = {
85273,
97703,
},
["Portal Beam Periodic Effect Summon"] = {
85276,
},
["Veneno de Shadra"] = {
85278,
},
["Testarazo a dos manos"] = {
85279,
85280,
},
["Lurk Resurrect"] = {
85281,
},
["Ride Watcher - Foot Seat"] = {
85286,
},
["Transport Phase Aura"] = {
85287,
},
["Arremetida enfurecida"] = {
85288,
85384,
96103,
316452,
316453,
},
["Pooled Blood Puddle Visual"] = {
85290,
102254,
},
["Buscar a escondidas"] = {
85291,
85294,
86456,
86493,
413555,
413557,
413565,
},
["Vermillion Sentinel Grab State"] = {
85292,
},
["Descenso de draco"] = {
85293,
},
["Invocar centinela Bermellón"] = {
85295,
},
["Summon Ride Bunny - Foot"] = {
85296,
},
["Load Screen Phase Aura"] = {
85297,
},
["Marcar asiento de pie"] = {
85298,
},
["Reverse Cast Ride Seat 1"] = {
85299,
192114,
280937,
280938,
280963,
280964,
280965,
280966,
280967,
280968,
280969,
280970,
280971,
280972,
280973,
280974,
280975,
280976,
280977,
280978,
280979,
},
["Summon Ride Bunny - Calf"] = {
85300,
},
["Ping Calf Seat"] = {
85301,
},
["Summon Ride Bunny - Hand"] = {
85302,
},
["Ping Hand Seat"] = {
85303,
},
["Summon Ride Bunny - Arm"] = {
85304,
},
["Marcar asiento de brazo"] = {
85305,
},
["Summon Ride Bunny - Neck"] = {
85306,
},
["Marcar asiento de cuello"] = {
85307,
},
["Prueba de la cripta"] = {
85308,
},
["Watcher Ping Head Seat"] = {
85309,
},
["Ping Head Seat"] = {
85310,
},
["Summon Ride Bunny - Head"] = {
85312,
},
["Marcar transportín"] = {
85313,
},
["Generic Quest Invisibility 4 (Vehicle)"] = {
85314,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Portal al Cráter de Dalaran"] = {
85317,
},
["Portal a El Sepulcro"] = {
85318,
},
["Invocar transportín"] = {
85321,
},
["Invocar portal"] = {
85322,
162408,
189995,
199495,
199952,
203523,
217643,
298360,
318091,
323840,
323857,
389588,
421526,
421579,
1287924,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Sorpresa de la caja de regalos de Landro"] = {
85325,
},
["Ping Watcher Mount"] = {
85326,
},
["Destruir cuerpo de Thresh'jin"] = {
85327,
},
["Impacto incapacitante"] = {
85328,
},
["Camera to Harrison Beam"] = {
85329,
},
["Creator Summon Camera"] = {
85331,
},
["Lirastrasza Credit"] = {
85332,
},
["Invocar a Vex'tul"] = {
85334,
},
["Muerte de Vex'tul"] = {
85337,
},
["Summon Chest Target"] = {
85338,
},
["Alivio dracónico"] = {
85340,
85343,
85344,
85345,
363986,
376247,
},
["Ping Dust Bunnies"] = {
85341,
},
["Cosmetic - Alpha State 0% - Allow While Dead"] = {
85342,
},
["Summon Dust Bunny 01"] = {
85346,
},
["Ping Watcher Rider"] = {
85347,
},
["Summon Dust Bunny 02"] = {
85348,
},
["Gravemente herido"] = {
85352,
148491,
307887,
431918,
},
["Vermillion Mender Credit"] = {
85353,
},
["Aliento de globo"] = {
85354,
91722,
},
["Ping Finale Actors"] = {
85357,
},
["Transport Phase Bunny Spell"] = {
85358,
},
["Forma de druida huargen"] = {
85359,
},
["Portal a Molino Ámbar"] = {
85360,
},
["Cambio transdimensional"] = {
85361,
},
["Furia de Al'akir"] = {
85365,
85367,
},
["Blowdart Anim Replacement"] = {
85370,
},
["Rescatar superviviente"] = {
85372,
},
["Haz dimensional"] = {
85373,
},
["Skeleton Spawn Effect"] = {
85374,
},
["Invocar relámpago"] = {
85375,
109062,
},
["Kill Credit: TD Warfare Chapter III"] = {
85376,
},
["Ráfaga de arena"] = {
85377,
85843,
},
["Invocar a Thordun"] = {
85378,
},
["Kill Credit for Wildhammer Escort"] = {
85382,
},
["Plantar semilla de rubí"] = {
85389,
},
["Update Player Phase/Auras"] = {
85398,
85954,
89457,
94634,
134209,
150096,
152542,
153431,
154665,
387852,
1228505,
},
["Generic Quest Invisibility 5 (Vehicle)"] = {
85399,
},
["Colapso dimensional"] = {
85400,
},
["Llama acuciante"] = {
85401,
221093,
221269,
221270,
286541,
421315,
421316,
423610,
423614,
},
["Detect: Quest Invis Zone 20 (Ambermill Shield)"] = {
85406,
},
["Ogres & Ettins: Cosmetic Throw Boulder - South"] = {
85407,
},
["Estado de sueño gravemente herido"] = {
85408,
},
["Transformación de mago de Molino Ámbar"] = {
85409,
},
["Transformación de Archimago Altaeric"] = {
85410,
},
["Sangre encharcada"] = {
85412,
85470,
85471,
85476,
},
["Pooled Blood Grow Visual"] = {
85413,
85414,
},
["See Thordun in the Shores"] = {
85426,
},
["See Thordun in Highbank"] = {
85427,
},
["Pooled Blood Transform"] = {
85430,
},
["Bengala de Alaocaso"] = {
85431,
},
["Visual de bengala de Alaocaso"] = {
85432,
},
["Maldición del guardián de la tumba"] = {
85434,
},
["Caja de botín de Landro"] = {
85435,
},
["Hoja maligna"] = {
85436,
115024,
333376,
333387,
344230,
},
["Summon Flower, Red"] = {
85439,
},
["Summon Flower, Red Stemmed"] = {
85440,
},
["Summon Flower, Blurple"] = {
85441,
},
["Summon Flower, Blurple Stemmed"] = {
85442,
},
["Summon Flower, Green"] = {
85443,
},
["Summon Flower, Green Stemmed"] = {
85444,
},
["Encantamiento de Narianna"] = {
85447,
},
["Maestro de detonación"] = {
85450,
},
["Andares de la muerte"] = {
85451,
},
["Stray Land Mine - Summon Explosion Bunny"] = {
85452,
},
["Scourge Siege Engineer Information"] = {
85453,
},
["Ogres & Ettins: Cosmetic Throw Boulder - North"] = {
85465,
},
["Hand Cast Visual"] = {
85469,
85475,
},
["Reiniciar fuerza de rayo láser"] = {
85472,
},
["[DND] Hide Text"] = {
85474,
},
["Sangre coagulada"] = {
85477,
258525,
273198,
311145,
},
["Bengala de artillería"] = {
85478,
85481,
},
["Call in the Artillery: Cannonball - South"] = {
85485,
},
["Call in the Artillery: Cannonball - Southwest"] = {
85486,
},
["Call in the Artillery: Cannonball - Northeast"] = {
85489,
},
["Force Vermillion Egg"] = {
85491,
},
["Call in the Artillery: Cannonball - North"] = {
85493,
},
["Velocidad de la Luz"] = {
85499,
252088,
1227878,
1253055,
},
["Equipo de mercenario de Uldum"] = {
85500,
},
["Vermillion Flame Breath Timer"] = {
85501,
},
["Aura de Aliento de llamas Bermellón"] = {
85502,
},
["Aliento de llamas Bermellón"] = {
85503,
},
["Ametrallamiento Bermellón"] = {
85505,
85506,
},
["Vermillion Strafe Master"] = {
85507,
},
["Battlefront Broadcast"] = {
85515,
},
["Battlefront Summon Master Aura"] = {
85516,
},
["Égida vil"] = {
85521,
},
["Mina terrestre periódica"] = {
85523,
},
["Poder de los Renegados"] = {
85524,
416272,
},
["Llamada de Lordaeron"] = {
85525,
},
["Portal de forma"] = {
85528,
85529,
},
["Portal a Ventormenta Visual"] = {
85530,
},
["Prefight Visual: North"] = {
85532,
},
["See Portal in Highbank"] = {
85533,
},
["Arremetida sañosa"] = {
85534,
186692,
248353,
},
["Hojarasca de extinción"] = {
85535,
},
["Explosión de espectro"] = {
85536,
},
["Prefight Visual: West"] = {
85537,
},
["Prefight Visual: East"] = {
85538,
},
["Portal de Ventormenta a Bancalto"] = {
85545,
},
["Portal de Bancalto a Ventormenta"] = {
85546,
},
["Mod Aura Vision - Scout's Journal"] = {
85548,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 1)"] = {
85549,
112882,
116228,
},
["Reanimar bestia cadáver"] = {
85550,
},
["Invocar hojarasca de extinción"] = {
85551,
},
["SI:7 Drop: Summon Wildhammer Gryphon"] = {
85552,
},
["The Baron's Cannon - Parachute Periodic"] = {
85557,
},
["The Baron's Cannon - Force Cast Fall Aura"] = {
85558,
},
["Loot Sparkles (Mod Aura Vision 1)"] = {
85560,
},
["Portal a Bancalto Visual"] = {
85561,
},
["Realidad cambiada"] = {
85564,
291411,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Vientos ensordecedores"] = {
85573,
89136,
93166,
},
["Atenuación de las Sombras"] = {
85575,
85577,
176516,
205099,
205100,
207166,
},
["Vientos fulminadores"] = {
85576,
89137,
93168,
},
["Vientos escalofriantes"] = {
85578,
89135,
93163,
198348,
198484,
326787,
326788,
326795,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["Paraexplosión Bonvapor"] = {
85582,
},
["Invocar Pozo de Luz Argenta"] = {
85590,
},
["Brillo de Pozo de Luz"] = {
85591,
},
["Tromba ligera"] = {
85593,
258051,
258052,
258055,
288481,
312631,
312632,
312633,
455905,
455906,
459194,
1254706,
1266210,
1266212,
1266223,
1271228,
1271229,
1271233,
1271234,
},
["Sobrecarga Sagrada"] = {
85594,
},
["Light Barrage Visual"] = {
85601,
},
["Force Trigger"] = {
85603,
85605,
85607,
85744,
},
["Piedra de hogar de Gidwin"] = {
85609,
},
["Cuerda de la mano izquierda de Fiona"] = {
85610,
},
["Cuerda de la mano derecha de Fiona"] = {
85611,
},
["Talismán de la suerte de Fiona"] = {
85612,
},
["Aceite para armas de Gidwin"] = {
85613,
},
["Talismán de Tarenar"] = {
85614,
},
["Muñeca de Pamela"] = {
85615,
},
["Bandas de Vex'tul"] = {
85616,
},
["Diario de Argus"] = {
85617,
},
["Piedra de Rimblat"] = {
85618,
},
["Engranaje de Beezil"] = {
85619,
},
["Tarot de alquimia"] = {
85621,
85857,
85858,
85859,
85860,
},
["Hamburguesa especial de Yance"] = {
85624,
},
["Quest Invis 7"] = {
85629,
},
["Slower Tentacle Stand"] = {
85630,
85632,
85633,
},
["Kor'kron Drop: Summon Crushblow Wind Rider"] = {
85631,
},
["Explosión de Luz"] = {
85634,
191508,
228216,
235877,
358410,
},
["Fuerza de Vex'tul"] = {
85635,
},
["Reposo de espíritu de tierra"] = {
85636,
},
["Sanación periódica de compañía"] = {
85642,
},
["Lanza ensombrecida"] = {
85644,
85645,
},
["GFR: Summon Gidwin Goldbraids"] = {
85649,
},
["GFR: Summon Baroness Anastari"] = {
85650,
},
["GFR: Summon Tarenar Sunstrike"] = {
85651,
},
["GFR: Summon Fiona"] = {
85652,
},
["GFR: Summon Rimblat Earthshatter"] = {
85653,
},
["Visual de Azil"] = {
85654,
},
["GFR: Summon Argus Highbeacon"] = {
85655,
},
["GFR: Summon Vex'tul (Live)"] = {
85656,
},
["GFR: Summon Lord Raymond George"] = {
85657,
},
["GFR: Summon Vex'tul (Dead)"] = {
85658,
},
["GFR: Summon Pamela Redpath"] = {
85659,
},
["GFR: Summon Camera"] = {
85663,
},
["Llamas umbrías"] = {
85664,
},
["Move the Mountain: Hidden Explosives Detonated"] = {
85665,
},
["Provocación de guardián"] = {
85667,
},
["Patada circular"] = {
85668,
115156,
121250,
128304,
128305,
128436,
131761,
138708,
165553,
182680,
255288,
1238360,
},
["Script de protectores campestres"] = {
85670,
},
["Tower Range Finder Periodic"] = {
85671,
},
["Protectores campestres"] = {
85672,
},
["Palabra de gloria"] = {
85673,
150631,
280098,
315921,
},
["Invocar a Dempsey"] = {
85678,
},
["Llamas de umbral"] = {
85679,
},
["GFR: Summon Doppelganger"] = {
85680,
},
["Lanzamiento de bota"] = {
85681,
},
["GFR: Mirror Image Aura"] = {
85682,
},
["GFR: Script Effect Player Cast Mirror Image"] = {
85683,
},
["Stand Anim Variation 0 Only"] = {
85684,
},
["Summon Infernal Dummy"] = {
85686,
},
["Aura de protectores campestres"] = {
85688,
},
["Astucia del zorro"] = {
85690,
},
["Comulgar con los espíritus"] = {
85695,
85707,
85708,
85781,
85782,
85783,
140251,
},
["Vista de zafiro"] = {
85697,
},
["Move the Mountain: Summon Skullcrusher the Mountain"] = {
85698,
},
["Golpe de Faucedraco"] = {
85700,
146704,
146747,
},
["Move the Mountain: Purple Cloud"] = {
85701,
},
["Cancelar vista de zafiro"] = {
85703,
},
["Choking Sands Visual"] = {
85704,
},
["¡Poder Sagrado!"] = {
85705,
},
["Bendecido por el fuego"] = {
85709,
},
["Bendecido por el aire"] = {
85711,
},
["Bendecido por la tierra"] = {
85712,
},
["Flor de fuego"] = {
85717,
85718,
99017,
166489,
166490,
166491,
166492,
166560,
166562,
166567,
166572,
},
["Hundecielos"] = {
85719,
87850,
124084,
189634,
189635,
},
["Señal de ataque"] = {
85720,
},
["Maíz explosivo"] = {
85723,
85724,
85729,
},
["Machaque desarmado"] = {
85732,
},
["Zumo hediondo"] = {
85733,
},
["Aplastacalabazas"] = {
85735,
},
["Podrido hasta el alma"] = {
85737,
},
["Conversation Trigger 06"] = {
85743,
},
["Crowley subyugado y capturado"] = {
85750,
},
["Invocar trogg iracundo"] = {
85754,
},
["Comprobador de distancia de los vientos"] = {
85763,
},
["Bruma de bomba de peste"] = {
85764,
85765,
},
["Haz tractor TAD"] = {
85771,
},
["Montar TAD"] = {
85772,
},
["Bombardeo goblin"] = {
85773,
85774,
},
["Force Cast Ride TAD"] = {
85775,
},
["Cosmetic - Alpha State 50% (Allow While Dead)"] = {
85779,
},
["Lamento de agonía"] = {
85780,
},
["Invocar Heth'Jatar"] = {
85784,
},
["Pergamino de runas de entereza II"] = {
85785,
},
["Corruptor de alma"] = {
85788,
},
["Ira del Nube Negra"] = {
85791,
},
["Despedazar alma"] = {
85792,
318349,
1218617,
1218619,
1218620,
1317484,
1317487,
1317490,
1317491,
1317564,
},
["Crear diario del explorador"] = {
85796,
},
["Crear anteojos rotos"] = {
85798,
},
["Quemadura en fases"] = {
85799,
},
["DPS Caster Crit Damage Bonus"] = {
85801,
},
["Sanación desinteresada"] = {
85804,
114250,
128863,
216777,
469434,
469435,
},
["Cancelar invocar a Tarena Golpe Solar"] = {
85807,
},
["Generic Quest Invisibility 6 (Vehicle)"] = {
85809,
},
["See Quest Invis 20"] = {
85810,
87867,
89215,
89949,
91953,
98304,
99354,
107027,
108695,
152426,
},
["Llamada del cabecilla"] = {
85812,
85814,
85815,
},
["Generic Quest Invisibility 20"] = {
85813,
},
["GFR: Summon Beezil Linkspanner"] = {
85833,
},
["Entereza ancestral"] = {
85838,
85856,
239934,
},
["Hechizo de chat de compañía"] = {
85848,
},
["Muñeca de Pamela: Invocar"] = {
85849,
},
["Alma de Vacío"] = {
85850,
85852,
85853,
140521,
140522,
175816,
},
["Visual de cadena 2"] = {
85861,
},
["Mortero siendo disparado"] = {
85862,
},
["Machaque troglodita"] = {
85867,
},
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["Flujo de gratitud"] = {
85873,
},
["Consola chispeante con humo"] = {
85875,
},
["Invocar a Aterravermis"] = {
85879,
},
["Silverpine Finale Master Summon Script (Bad Guys)"] = {
85880,
},
["AICast Bad Guy Summon"] = {
85881,
},
["Powder Keg Mod Aura Vision"] = {
85884,
},
["Summon Watcher 01"] = {
85885,
},
["Deathblade Shredder - Missile Launcher Visual"] = {
85886,
},
["Summon Watcher Mount Bunny 01"] = {
85887,
},
["Argent Flare Visual"] = {
85888,
},
["Bengala Argenta"] = {
85889,
},
["Ping Watcher Mount 01"] = {
85890,
},
["Camera to Statue Beam 01"] = {
85893,
},
["Summon Watcher 02"] = {
85895,
},
["Summon Watcher Mount Bunny 02"] = {
85896,
},
["Invocar experto de salvamento"] = {
85897,
},
["Invocar hostigador de Bancalto"] = {
85899,
},
["Up to the Citadel: Summon SI:7 Squad Commander"] = {
85902,
},
["Up to the Citadel: Summon SI:7 Agent"] = {
85903,
},
["Ping Finale Actors 01"] = {
85905,
},
["Summon Watcher 03"] = {
85907,
},
["Summon Watcher Mount Bunny 03"] = {
85908,
},
["Reparaciones"] = {
85910,
},
["Invocar machacador Hojamuerte"] = {
85914,
},
["Tromba de cohetes Hojamuerte"] = {
85915,
},
["Up to the Citadel: Summon Kor'kron Squad Commander"] = {
85916,
},
["Up to the Citadel: Summon Kor'kron Assassin"] = {
85917,
},
["Defender una trituradora"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["AICast Godfrey+ Summon"] = {
85928,
},
["Transform Creator"] = {
85929,
},
["Summon Falling Rocks 00"] = {
85930,
},
["Sylvanas Trigger 01"] = {
85931,
},
["Reverse Cast Summon Rocks"] = {
85932,
},
["Summon Rocks Script"] = {
85933,
},
["Escudo de las Val'kyr"] = {
85934,
},
["Summon Falling Rocks 01"] = {
85935,
},
["Summon Falling Rocks 02"] = {
85936,
},
["Summon Dust Bunny 03"] = {
85937,
},
["Summon Dust Bunny 04"] = {
85938,
},
["Summon Dust Bunny 05"] = {
85939,
},
["Summon Dust Bunny 06"] = {
85940,
},
["Summon Dust Bunny 07"] = {
85941,
},
["Summon Dust Bunny 08"] = {
85942,
},
["Summon Dust Bunny 09"] = {
85943,
},
["See Invis 10"] = {
85945,
152674,
},
["Creator Cast See Invis"] = {
85947,
},
["Golpe purulento"] = {
85948,
295871,
295893,
1240994,
},
["Expulsar cámara"] = {
85949,
},
["Ping clon"] = {
85951,
86841,
87399,
87686,
97653,
},
["Cities in Dust"] = {
85952,
},
["AICast Arthura & Co. Summon"] = {
85956,
},
["Cancelar Daschla"] = {
85957,
},
["Cancelar Arthura"] = {
85958,
},
["Cancelar Agatha"] = {
85959,
},
["Cancelar Cromush"] = {
85960,
},
["BFF Finale Zone Aura"] = {
85961,
},
["Summon Air Ravagers 01"] = {
85969,
},
["Summon Air Ravagers 02"] = {
85970,
},
["Summon Air Ravagers 03"] = {
85971,
},
["Summon Ramkahen Infantry 0"] = {
85972,
},
["Summon Sandstorm Elemental 01"] = {
85973,
},
["Summon Sandstorm Elemental 02"] = {
85974,
},
["Maestro de batalla de la Expansión Agostada"] = {
85975,
},
["Forcecast Scorched Expanse Battle Master"] = {
85976,
},
["Summon Scorched Expanse Camera"] = {
85977,
},
["Invisibilidad de cámara 19"] = {
85978,
},
["Up to the Citadel: Summon Cho'gall - Alliance"] = {
85998,
},
["Absorción fétida"] = {
86002,
},
["No responde"] = {
86003,
86022,
},
["Tinta Fangonegro"] = {
86004,
},
["Tinta de inferno"] = {
86005,
},
["Ilustre gran maestro escriba"] = {
86009,
},
["Meteorito Crepuscular"] = {
86013,
86014,
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["Mano de Gul'dan"] = {
86040,
105174,
176725,
194227,
196282,
206844,
209125,
209126,
210015,
212256,
212258,
212262,
212721,
212722,
215736,
215738,
215739,
270215,
464890,
464895,
1250188,
1250273,
},
["Desatar tierra"] = {
86042,
99708,
},
["Baraja de Volcanes"] = {
86043,
},
["Cancel See Invis 11"] = {
86060,
},
["Up to the Citadel: Summon Cho'gall - Horde"] = {
86062,
},
["Sombras vagantes"] = {
86064,
86065,
},
["Mochila de lanzallamas"] = {
86066,
158495,
},
["Descontaminar fase 1"] = {
86075,
},
["Tajo voraz"] = {
86076,
},
["Tecnología genérica de la Compañía Bravo"] = {
86078,
},
["Tajo de tierra"] = {
86079,
147103,
174769,
184027,
},
["Limpiar cañón Limpiar ráfaga"] = {
86080,
},
["Nova de relámpagos periódica"] = {
86083,
},
["Descontaminar fase 2"] = {
86084,
},
["Descontaminar fase 3"] = {
86086,
},
["Disparo de gran potencia"] = {
86090,
},
["Abismancia"] = {
86091,
},
["Especialización en cuero"] = {
86092,
86093,
86096,
86097,
86104,
120224,
120225,
120227,
178976,
226359,
1277734,
},
["Descontaminar fase 2 (alternativa)"] = {
86098,
},
["Especialización en malla"] = {
86099,
86100,
86108,
86538,
366524,
},
["Especialización en placas"] = {
86101,
86102,
86103,
86110,
86113,
86535,
86536,
86537,
86539,
},
["Descontaminación"] = {
86106,
},
["Zona de hielo"] = {
86107,
86111,
86122,
},
["Invocar loros de los Mares del Sur"] = {
86109,
86114,
86196,
86197,
86198,
},
["Rompecolinas"] = {
86112,
},
["Invocar ingeniero de los Mares del Sur"] = {
86115,
86225,
},
["Invocar granadero de los Mares del Sur"] = {
86116,
86117,
86186,
86187,
86188,
},
["Invocar maestro de quema de los Mares del Sur"] = {
86118,
86119,
86120,
86178,
86179,
},
["Abrir"] = {
86131,
86306,
151824,
167573,
232354,
232397,
235647,
238601,
256838,
257387,
289932,
291165,
312418,
317780,
320424,
322097,
324813,
328630,
328634,
328635,
329044,
329997,
330332,
331656,
331657,
332171,
336558,
337509,
339279,
339475,
340004,
340010,
340013,
340014,
340291,
343885,
343964,
344392,
344393,
344498,
345352,
345400,
346000,
346270,
351857,
352728,
352932,
353227,
355192,
355377,
355378,
355776,
356030,
356539,
356634,
358165,
358761,
358867,
367217,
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
376808,
383606,
404574,
421833,
421860,
421862,
432024,
438787,
439051,
440078,
440081,
449502,
462130,
467260,
1216653,
1219095,
1219488,
1231763,
1235645,
1237086,
1237627,
1243962,
1248091,
1254849,
1260250,
1260256,
1260259,
1260260,
1260262,
1260504,
1265461,
},
["Cerrar"] = {
86135,
86312,
257388,
289933,
291164,
324054,
324814,
350178,
350387,
352977,
363120,
},
["Animus de peste"] = {
86137,
},
["FX de transformación de combate de Cringrís"] = {
86141,
},
["Vendaval cortante"] = {
86182,
239432,
274434,
},
["Tornados"] = {
86189,
},
["Invocar tornados"] = {
86192,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["Brisa calmante"] = {
86204,
86205,
86206,
86207,
86208,
95217,
95218,
184907,
185098,
290654,
374426,
},
["Dimensión Crepuscular"] = {
86210,
86214,
93553,
},
["Baraja de Huracanes"] = {
86217,
},
["Extinción Crepuscular"] = {
86226,
86227,
87945,
},
["Baraja de Terremotos"] = {
86229,
},
["Acecho"] = {
86237,
206676,
},
["Baraja de Tsunamis"] = {
86241,
},
["Right Check, Master"] = {
86252,
},
["Left Check, Master"] = {
86253,
},
["Speed Check, Master"] = {
86254,
},
["Buck Left Warning"] = {
86255,
},
["Buck Right Warning"] = {
86256,
},
["Aviso de velocidad"] = {
86257,
},
["Orbes de las estrellas"] = {
86263,
},
["Activar baliza de teletransporte"] = {
86264,
},
["Disparo máximo"] = {
86265,
87021,
},
["Escudo de ciclón"] = {
86267,
86292,
},
["Camera to Clone Beam"] = {
86269,
},
["Apply Dummmy Aura"] = {
86272,
},
["Teletransporte a la superficie"] = {
86278,
350876,
},
["Move the Mountain: Skullcrusher's Jump Anim Kit"] = {
86283,
},
["Borde de la tormenta"] = {
86284,
86295,
86299,
86309,
86310,
86311,
86329,
413156,
},
["Canal de cámara de Liam"] = {
86285,
},
["Rajar cajón"] = {
86286,
},
["Portal Crepuscular en colapso"] = {
86291,
86296,
},
["[DND] Vehicle Force Passenger 1 Send Event Points"] = {
86294,
},
["Refresh Gnomeregan Zone Aura"] = {
86297,
},
["Force Cast Refresh Gnomeregan Zone Aura"] = {
86298,
},
["Forged Documents Trigger Spell"] = {
86300,
},
["Crepúsculo inestable"] = {
86301,
86302,
86305,
103766,
},
["Reunir fuerza"] = {
86307,
245754,
},
["Portal Overload: Lightning Xplosion"] = {
86313,
},
["Portal Overload: Dust Xplosion"] = {
86322,
},
["Portal Overload: Frost Xplosion"] = {
86323,
},
["Clic para montar"] = {
86324,
},
["Smuggler's Hole Kill Credit"] = {
86325,
},
["Gimme Shelter Qualification Aura"] = {
86326,
},
["Señalar Adarrah"] = {
86327,
},
["Picar filibustero"] = {
86328,
},
["Unbinding: Enslaved Inferno On Death"] = {
86333,
},
["Invocación de inferno"] = {
86334,
},
["Unbinding: Enslaved Tempest On Death"] = {
86335,
},
["Bendición de la tempestad"] = {
86336,
267830,
},
["Unbinding: Enslaved Waterspout On Death"] = {
86337,
},
["Favor de los lanzaguas"] = {
86338,
},
["Invocar tempestad"] = {
86340,
398707,
398710,
398711,
398712,
413150,
413151,
413152,
413153,
413154,
413155,
},
["Warden's Game: Summon Pawn"] = {
86342,
},
["Warden's Game: Summon Controller"] = {
86343,
},
["Consola chispeante con menos humo"] = {
86348,
},
["Instrucción de montura de caballito de mar"] = {
86358,
},
["Estandarte Faucedraco"] = {
86366,
86409,
},
["Warden's Game: Teleport Effect"] = {
86368,
},
["Adorno de escudos"] = {
86370,
},
["Erunak Success Ping"] = {
86372,
},
["Ult Checker"] = {
86373,
},
["Torbellino de barrido"] = {
86374,
},
["Inscripción de acero presto"] = {
86375,
},
["Estandarte Martillo Salvaje"] = {
86376,
86393,
},
["Destrucción deslumbrante"] = {
86379,
86380,
86386,
86406,
86408,
93063,
},
["Dazzling Destruction Stalker Visual"] = {
86383,
},
["Distract Them for Me: Alys Finnsson's Worgen Transform"] = {
86384,
},
["Dazzling Destruction Summon"] = {
86385,
},
["Presencia de Hakkar"] = {
86387,
86390,
},
["Daga de guardamano"] = {
86392,
},
["Warden's Game: Despawn All Summons"] = {
86394,
},
["SUMMON DRAGONSPAWN VEHICLE (RENAME)"] = {
86399,
},
["Goteo de baba de gnomo paria"] = {
86400,
},
["Inscripción de melena de león"] = {
86401,
},
["Inscripción del príncipe terráneo"] = {
86402,
},
["Inscripción de fuego vil"] = {
86403,
},
["Choque de caparazón"] = {
86405,
144669,
274355,
274356,
274357,
1252931,
},
["Prisión opalescente"] = {
86407,
},
["Animación de zombi de gnomo paria"] = {
86414,
},
["Beneficio de protección Crepuscular"] = {
86415,
},
["Deconstruyendo"] = {
86416,
},
["Cayden Ambush Quest Credit"] = {
86417,
},
["Invocar núcleo de fusión"] = {
86418,
},
["Núcleo de fusión"] = {
86419,
86427,
},
["Fusion Core Aura"] = {
86420,
},
["Fusion Core Trample"] = {
86422,
},
["Gnaws to Bait Beam Ping"] = {
86423,
},
["Explosión de macho cabrío"] = {
86425,
},
["Sentinel's Game: Summon Start Pawn"] = {
86429,
},
["Sentinel's Game: Summon Complete Pawn"] = {
86430,
},
["Sentinel's Game: Summon Pawn 01"] = {
86431,
},
["Sentinel's Game: Beam"] = {
86432,
},
["Estremecimiento de Bocados"] = {
86433,
},
["Sentinel's Game: Validated Beam"] = {
86435,
},
["Teletransportar larva"] = {
86436,
},
["Observe Gnaws 02"] = {
86437,
},
["Deflagración sangrienta GRANDE"] = {
86438,
105920,
},
["Tormenta de viento"] = {
86453,
86454,
86455,
136577,
145286,
145817,
165820,
167561,
252934,
285151,
304361,
304363,
304365,
304367,
304368,
381911,
403706,
433252,
433253,
433256,
433263,
433264,
433265,
435257,
435258,
435259,
435260,
435261,
435262,
},
["Mount Speed Mod: Standard Ground Mount"] = {
86457,
},
["Mount Speed Mod: Epic Ground Mount"] = {
86458,
},
["Mount Speed Mod: Standard Flying Mount"] = {
86459,
},
["Mount Speed Mod: Epic Flying Mount"] = {
86460,
},
["Mount Speed Mod: Legendary Flying Mount"] = {
86461,
},
["Launch Shark Weak Aura"] = {
86462,
},
["Launch Shark Weak"] = {
86463,
},
["El hacha de elementium"] = {
86466,
},
["Aliento subacuático"] = {
86482,
},
["Arcoíris único"] = {
86483,
},
["[DND] Gossip NPC Master Appearance"] = {
86484,
442190,
},
["Coup de Grace: Lirastrasza's Fireball - Trigger"] = {
86485,
},
["Coup de Grace: Lirastrasza's Fireball - Effect"] = {
86486,
},
["Llamas portentosas"] = {
86495,
86497,
86503,
86505,
86506,
},
["Mount Speed Mod: Walking Speed Ground Mount"] = {
86496,
86518,
},
["Agua de vida"] = {
86499,
308296,
308303,
},
["Gnaws II Timer"] = {
86509,
},
["Mount Speed Mod: Epic Swimming Mount"] = {
86510,
},
["Gnaws II to Bait Beam Ping"] = {
86511,
},
["Ping Self"] = {
86515,
95842,
147307,
155739,
161564,
161565,
190267,
190910,
376877,
},
["Bocados aturde a jugador"] = {
86517,
},
["Invisible Beam - track channel target"] = {
86520,
},
["Montar sobre Bocados II"] = {
86521,
},
["Sentencia de muerte de Bocados"] = {
86523,
},
["Loot Coilshell Sifter Ping"] = {
86527,
},
["Globo aerostático inflado"] = {
86533,
},
["Coup de Grace: Loot FX + Stun"] = {
86540,
},
["Summon Harpoon Chain Bunny"] = {
86542,
},
["Ramkahen Prisoner Credit"] = {
86544,
},
["Sentinel's Game: Summon Pawn 02"] = {
86546,
},
["Sentinel's Game: Summon Pawn 03"] = {
86547,
},
["Sentinel's Game: Summon Pawn 04"] = {
86548,
},
["Sentinel's Game: Summon Pawn 05"] = {
86549,
},
["Sentinel's Game: Summon Pawn 06"] = {
86550,
},
["Sentinel's Game: Summon Pawn 07"] = {
86551,
},
["Sentinel's Game: Summon Pawn 08"] = {
86552,
},
["Sentinel's Game: Summon Pawn 09"] = {
86553,
},
["Sentinel's Game: Despawn All Summons"] = {
86555,
},
["Summon Nar'shola Ward Bunny"] = {
86556,
},
["TDDC 1: Summon Theldurin"] = {
86557,
},
["Bloody Explosion (HUGE - Purple)"] = {
86558,
},
["¡Mátame!"] = {
86559,
},
["¡Detectar exclamación!"] = {
86560,
89811,
},
["Puño de Theldurin"] = {
86561,
},
["TDDC 1: Knockback Elemental"] = {
86563,
},
["TDDC 1: Destroy Rock Heap"] = {
86564,
},
["Teletransporte a Claro de la Luna"] = {
86565,
86587,
224881,
},
["Elemental de tierra modificado"] = {
86566,
},
["Cancelar visión de espíritu"] = {
86567,
},
["Aura de fondo"] = {
86568,
86576,
},
["¡Pequeños dientes!"] = {
86569,
86593,
},
["Aluvión de esquisto"] = {
86570,
86571,
},
["Mirada carmesí"] = {
86572,
},
["Sacudirse los cocodrilos"] = {
86573,
},
["Champisotón"] = {
86574,
},
["Golpe fúngico"] = {
86575,
},
["Ride Aura"] = {
86577,
},
["Cesta de crocoliscos"] = {
86578,
},
["Balsa de madera"] = {
86579,
},
["Armadura en fase"] = {
86583,
},
["Matar grifo capturado"] = {
86586,
},
["Ping Caimas"] = {
86588,
},
["Forcecast Ping Caimas"] = {
86590,
},
["Activar huevo de Caimas"] = {
86594,
},
["Periódico de Caimas"] = {
86595,
},
["Cancelar vinculación de fase"] = {
86596,
},
["Ver emboscada de MacHurley"] = {
86597,
},
["Kill Credit Backup"] = {
86598,
},
["Ping Budd"] = {
86599,
},
["Enano que lleva un barril"] = {
86600,
},
["Quemar cuerpo Faucedraco"] = {
86601,
},
["Tajo sañoso"] = {
86604,
87337,
1223111,
},
["Carga resonante"] = {
86606,
},
["Trago de magia"] = {
86607,
86622,
86631,
},
["Carta de la fortuna misteriosa"] = {
86609,
},
["Patada cristalina"] = {
86610,
},
["TDDC 1: Skybox Effect"] = {
86612,
},
["Naipe de la Luna Negra de Destrucción"] = {
86615,
},
["Libro de sangre"] = {
86616,
},
["Lluvia esmeralda"] = {
86617,
86639,
86651,
},
["Llamada enloquecedora"] = {
86620,
1223112,
},
["TDDC 1: Theldurin Transform"] = {
86621,
},
["Mr. Goldmine's Wild Ride: Summon Mine Cart"] = {
86625,
},
["TDDC 1: Summon Deathwing"] = {
86628,
},
["SOTS Targeting"] = {
86632,
},
["Libro del fuego fatuo sentido de lord Rottington"] = {
86640,
},
["Guía de ingeniería de mazmorras"] = {
86641,
},
["Compañero divino"] = {
86642,
},
["Escrito de batalla"] = {
86643,
},
["Babosa de origami"] = {
86644,
89211,
},
["Roca de origami"] = {
86645,
89201,
},
["Alfazaque de origami"] = {
86646,
89187,
89188,
},
["Llave de los planos"] = {
86648,
},
["Bastón rúnico"] = {
86649,
},
["Bastón Rosaespina"] = {
86652,
},
["Bastón con incrustaciones de plata"] = {
86653,
},
["Documentos falsificados"] = {
86654,
89244,
},
["Guardián ancestral"] = {
86657,
97978,
97980,
},
["SOTS Summon"] = {
86658,
},
["Guardián de los antiguos reyes"] = {
86659,
174535,
175548,
212641,
337851,
393108,
},
["Halthar Sends His Mount Away"] = {
86671,
},
["TDDC 3: Summon Martek's Hog"] = {
86675,
},
["Luz de los antiguos reyes"] = {
86678,
},
["TDDC 3: Martek's Hog Transform"] = {
86680,
},
["TDDC 2: Summon Deathwing"] = {
86681,
},
["Vehicle - Switch to Seat 5"] = {
86683,
},
["Summon Baron's Cannon Bunny (South)"] = {
86685,
},
["Cañón del Barón: paracaídas periódico (dirección sur, hacia Baba)"] = {
86686,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["Cruzado antiguo"] = {
86701,
86703,
},
["Furia antigua"] = {
86704,
405316,
406172,
},
["Barrido de poder"] = {
86709,
},
["Golpe Crepuscular"] = {
86713,
203112,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["Supremacía de la tormenta"] = {
86715,
86930,
87328,
87518,
87521,
87553,
413191,
},
["Terror de draco"] = {
86717,
},
["TDDC 2: Weather"] = {
86723,
},
["Tierra agitada"] = {
86725,
},
["Puñaladas salvajes"] = {
86726,
86727,
},
["Lágrima del alma"] = {
86728,
190753,
},
["Mr. Goldmine's Wild Ride: Summon Initiate Goldmine QG"] = {
86730,
},
["Cosmetic - Thin Rope (Base -> Left Hand)"] = {
86731,
},
["Cosmetic - Thin Rope (Base -> Right Hand)"] = {
86732,
},
["Aluvión despellejador"] = {
86733,
86734,
},
["Iniciado Minaoro"] = {
86735,
},
["Magulladura profunda"] = {
86738,
},
["Mr. Goldmine's Wild Ride: Resummon Initiate Goldmine QG"] = {
86739,
},
["Golpe sucio"] = {
86740,
},
["Mr. Goldmine's Wild Ride: Mine Cart Sound 02"] = {
86742,
},
["Gancho de cadena"] = {
86744,
158615,
158616,
158618,
302173,
343369,
346608,
},
["Begin Croc Pit Event"] = {
86746,
},
["Tahet Freed Credit"] = {
86747,
},
["Initialize Uldum Intro"] = {
86748,
},
["Player Prep"] = {
86750,
},
["Invocar caravana"] = {
86752,
87170,
93641,
118780,
154666,
286221,
},
["Invocar a Lady Jorobas"] = {
86753,
},
["Invocar mula de carga"] = {
86754,
},
["Invocar camello de Budd"] = {
86755,
},
["Invocar camello de Samir"] = {
86756,
},
["Invocar camello de Mack"] = {
86757,
},
["Summon Adarrah's Camel"] = {
86758,
},
["Inspeccionar ciudadano en espera"] = {
86762,
87143,
},
["Invocar guardia de Ventormenta"] = {
86764,
},
["Absorción mercúrica"] = {
86766,
},
["Leer proclamación del Rey"] = {
86767,
},
["Show Me Your Papers Completion Inquiry"] = {
86775,
87190,
},
["Alexplosión ígnea"] = {
86776,
},
["Crear nota sospechosa"] = {
86779,
},
["Mercurio acuoso"] = {
86785,
},
["Corrupción mercúrica"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["Misiles cristalinos"] = {
86798,
86799,
},
["Energía salvaje"] = {
86800,
136738,
232017,
232020,
232021,
232023,
389007,
1225834,
},
["Energía salvaje pasivo"] = {
86801,
},
["Campo de repulsión"] = {
86806,
166892,
173922,
},
["Montar sobre transportista de la Horda"] = {
86807,
},
["Derrame hirviente"] = {
86808,
},
["Prendiendo fuego"] = {
86809,
123729,
255010,
255053,
256870,
284805,
284808,
284810,
285455,
396954,
},
["Lluvia de mercurio"] = {
86810,
86811,
},
["Player Transform"] = {
86813,
},
["Golpe en la cabeza"] = {
86814,
215535,
},
["Ping Camera 00"] = {
86815,
},
["Pesadilla del gigante"] = {
86816,
},
["Resguardo contra hechizos"] = {
86817,
410320,
},
["Carrerilla loca"] = {
86820,
161088,
161089,
161090,
161102,
162160,
169225,
175726,
},
["Talk (With UseStanding impact)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["Sobrio"] = {
86829,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Llamas devoradoras"] = {
86832,
86833,
86840,
86844,
90944,
90945,
90949,
90950,
},
["Arrestar cultor"] = {
86839,
87355,
},
["Madriguera experimental"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Erupción de las Sombras"] = {
86845,
86846,
86849,
170181,
179155,
317782,
317783,
373513,
413012,
413059,
457446,
457448,
1226917,
1226918,
1226919,
1244599,
1244600,
1315574,
1315575,
1315576,
},
["Inscripción de cuarzo irrompible"] = {
86847,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["Inscripción de cuarzo irrompible superior"] = {
86854,
},
["Recogiendo"] = {
86855,
143394,
149927,
162411,
170102,
170122,
170161,
173973,
173984,
173987,
173991,
174001,
180123,
188791,
188951,
197697,
200098,
214697,
214766,
215338,
218934,
220364,
221238,
221250,
233060,
233885,
238572,
238573,
238575,
243708,
243709,
243710,
250662,
252532,
252557,
252665,
253249,
253270,
254800,
256161,
256492,
258249,
258250,
258252,
258288,
258290,
260488,
262151,
262752,
262767,
262823,
263030,
263032,
263876,
265253,
265610,
267985,
268054,
268782,
269490,
269638,
270057,
272498,
272616,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284400,
284559,
284565,
284682,
284683,
284766,
284767,
285494,
285503,
285600,
286685,
286686,
286751,
286752,
286767,
286768,
289021,
290581,
291920,
292180,
296433,
298960,
301108,
301161,
301658,
303470,
310335,
311162,
311583,
311674,
312244,
312290,
312291,
312292,
312293,
312294,
312295,
312296,
312297,
312298,
312299,
312300,
312301,
312302,
312303,
312304,
312305,
312306,
312307,
312308,
312942,
315433,
315455,
315457,
315458,
323328,
327328,
348492,
348493,
349292,
355140,
355152,
355178,
355182,
355193,
355213,
355227,
355242,
355443,
356345,
356349,
356350,
357299,
357301,
357307,
357319,
358928,
361757,
362113,
362297,
365763,
366819,
370480,
371684,
374373,
374608,
375310,
375858,
377924,
384768,
386739,
386777,
386974,
387177,
387435,
387540,
387794,
388711,
388727,
389120,
389150,
389899,
391134,
394442,
396468,
399000,
399001,
399015,
400125,
405056,
405471,
405911,
405947,
406306,
407417,
407741,
408064,
409086,
410726,
410809,
411785,
411996,
421886,
431489,
433042,
433978,
434065,
434534,
434643,
434644,
448404,
449771,
451190,
452228,
452312,
452315,
452698,
453234,
453260,
454445,
454453,
456758,
456927,
457319,
458911,
458983,
458989,
459247,
461493,
462691,
464304,
464709,
465893,
470131,
474250,
474270,
474508,
474518,
474558,
1213605,
1213606,
1213999,
1216089,
1216847,
1216849,
1216850,
1217112,
1217781,
1219563,
1221103,
1226259,
1231449,
1231508,
1233199,
1239073,
1242423,
1242639,
1243468,
1243820,
1245140,
1246454,
1246641,
1246710,
1246719,
1246789,
1250180,
1256061,
1258229,
1258359,
1258366,
1259445,
1265473,
1265477,
1265506,
1265508,
1270167,
1270168,
1275597,
1275599,
1275624,
1275627,
1275661,
1276333,
1277248,
1277858,
1279395,
1282377,
1283568,
1283683,
1283698,
1286607,
1286668,
1286671,
1289501,
1290282,
1294043,
1294625,
1299132,
1299250,
1299548,
1300039,
1303020,
1306080,
1306085,
1306088,
1306089,
1306374,
1306701,
1307416,
1307770,
1308133,
1310407,
1310788,
1310823,
1311631,
1312747,
1313453,
1314198,
1315312,
1315317,
1315318,
1315319,
1317829,
1318729,
},
["Jarra de beber de peltre"] = {
86857,
},
["Urna funeraria de cerámica"] = {
86864,
},
["Cuchillo de caza desgastado"] = {
86865,
},
["Dados de juego de hueso"] = {
86866,
},
["Tormento de la tierra hendida"] = {
86867,
},
["Summon Beak"] = {
86868,
},
["Beak Guardian Aura"] = {
86869,
},
["Controlador de portal de fuego"] = {
86873,
},
["Hork"] = {
86878,
},
["Inscribir boceto de joyería"] = {
86887,
},
["Inscribir patrón de peletería"] = {
86889,
},
["Inscribir boceto de encantamiento"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
},
["Inscripción de magnetita cargada"] = {
86898,
},
["Inscripción de magnetita cargada superior"] = {
86899,
},
["Inscripción de piedra dentada"] = {
86900,
},
["Inscripción de piedra dentada superior"] = {
86901,
},
["Inscripción de cristal destrozado"] = {
86906,
86909,
},
["Inscripción de cristal destrozado superior"] = {
86907,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Campo inestable de puesta a tierra"] = {
86911,
},
["Take Off Anim Kit"] = {
86915,
92569,
},
["Storm Rune Beam A"] = {
86921,
},
["Storm Rune Beam B"] = {
86923,
},
["[DND] Arrested Cultist Delivery Credit"] = {
86924,
},
["Storm Rune Beam C"] = {
86925,
},
["SOTS Trigger"] = {
86926,
},
["Arcanum de El Anillo de la Tierra"] = {
86931,
},
["Arcanum de Hyjal"] = {
86932,
},
["Arcanum de las Tierras Altas"] = {
86933,
},
["Arcanum de Ramkahen"] = {
86934,
},
["Arrestado"] = {
86938,
87177,
99365,
},
["Leer diario"] = {
86939,
},
["Colocar vela de cultor"] = {
86940,
},
["Summon Beam Target Bunny"] = {
86942,
105109,
105270,
105668,
},
["Ping Camera 01"] = {
86943,
},
["Ping objetivo de haz"] = {
86944,
},
["Rune Ruination: Twilight Rune of Fire"] = {
86945,
},
["Rune Ruination: Twilight Rune of Air"] = {
86946,
},
["Marcar cultor detenido"] = {
86950,
},
["Detained Cultist Credit"] = {
86951,
},
["Ping All Actors 01"] = {
86953,
},
["Hechizo de eyección"] = {
86954,
},
["Rune Ruination: Twilight Rune of Water"] = {
86955,
},
["Rune Ruination: Twilight Rune of Earth"] = {
86957,
},
["Master Summon Beam Target 02"] = {
86960,
},
["Aprendiendo del ejemplo"] = {
86963,
},
["Summon Beam Target Bunny 02"] = {
86964,
},
["Switch to Seat 3"] = {
86967,
},
["Forcecast Switch to Seat 3"] = {
86968,
},
["Ping Camera 02"] = {
86970,
97927,
},
["Pre-Forcecast Switch to Seat 3"] = {
86971,
},
["Experto del terreno"] = {
86972,
},
["Área de vuelo permitida"] = {
86973,
},
["Aterradragones"] = {
86975,
},
["Fuego y agua"] = {
86976,
},
["Cortarrótulas"] = {
86977,
},
["Invisible Beam TEST"] = {
86979,
},
["Instinto mortal"] = {
86980,
},
["Storm Rune Beam AA"] = {
86981,
},
["Aptitud mecánica"] = {
86982,
},
["28 capítulos después"] = {
86983,
},
["Forma de piedra tol'vir"] = {
86985,
},
["Ritual de portales"] = {
86986,
87149,
},
["Donnelly Ping"] = {
86987,
86996,
86998,
},
["Vivir para siempre"] = {
86988,
},
["Teletransportar a Lady Jorobas"] = {
86990,
},
["La gran cacería"] = {
86992,
},
["Teletransportar camello de Adarrah"] = {
86993,
},
["Cosmetic - Goblin Lightbulb"] = {
86994,
},
["Teletransportar mula"] = {
86995,
},
["Teleport Caravan"] = {
86997,
},
["Teletransportar camello de Mack"] = {
86999,
},
["Teletransportar camello de Samir"] = {
87001,
},
["Teletransportar Camello de Budd"] = {
87002,
},
["Dwarf Pushing a Wheelbarrow [Looks bad - don't use]"] = {
87005,
},
["Master Summon Skarf"] = {
87010,
},
["Beak Timer Aura"] = {
87011,
},
["Invocar a Mogrollo"] = {
87012,
},
["Encogimiento de Epicus"] = {
87016,
},
["Invocar proyector holográfico"] = {
87017,
87018,
87019,
87020,
},
["Cauterizado"] = {
87024,
},
["Torreta de Blam"] = {
87027,
},
["Troggish Troubles: Summon Ruffian (Random)"] = {
87029,
},
["Troggish Troubles: Summon Goon (Random)"] = {
87031,
},
["Hacking the Gibson Visual"] = {
87032,
},
["Hacking the Gibson Animkit"] = {
87033,
},
["Ráfaga de poder"] = {
87034,
353245,
353252,
353256,
353291,
437118,
437121,
},
["Master Summon Pygmies"] = {
87035,
},
["Summon Pygmy 00"] = {
87036,
},
["Summon Pygmy 01"] = {
87037,
},
["Summon Pygmy 02"] = {
87039,
},
["Summon Pygmy 03"] = {
87040,
},
["Summon Pygmy 04"] = {
87041,
},
["Summon Pygmy 05"] = {
87042,
},
["Hacking the Gibson FX 01"] = {
87043,
},
["Summon Hyena 00"] = {
87044,
},
["Summon Hyena 01"] = {
87045,
},
["Summon Hyena 02"] = {
87046,
},
["Summon Hyena 03"] = {
87047,
},
["Hacking the Gibson FX 02"] = {
87048,
},
["Summon Hyena 04"] = {
87049,
},
["Summon Hyena 05"] = {
87050,
},
["Summon Hyena 06"] = {
87051,
},
["Hacking the Gibson FX 03"] = {
87052,
},
["Tormenta de hielo"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87470,
87472,
88239,
91020,
159475,
190201,
190203,
190204,
1243575,
1243596,
1294028,
},
["Disrupt Ritual: Dwarven District"] = {
87054,
},
["Disrupt Ritual: Cathedral Square"] = {
87056,
},
["Disrupt Ritual: The Park"] = {
87058,
},
["Cosmetic - Gift of the Water Spirit"] = {
87062,
},
["Periodic Water Visual"] = {
87063,
},
["Retroceso de portal"] = {
87064,
},
["Cancel Hacking the Gibson Visual"] = {
87072,
},
["Troggish Troubles: KC1"] = {
87073,
},
["Troggish Troubles: KC2"] = {
87074,
},
["Troggish Troubles: KC3"] = {
87075,
},
["Troggish Troubles: KC4"] = {
87076,
},
["Summon Pygmy 06"] = {
87078,
},
["Summon Pygmy 07"] = {
87079,
},
["Invocar arañita"] = {
87082,
98893,
98895,
99281,
203499,
217622,
221381,
239946,
260892,
260893,
266141,
},
["Invocar arañitas"] = {
87084,
155215,
190558,
202029,
227307,
257498,
339540,
394918,
394920,
},
["Triciclo goblin"] = {
87090,
},
["Turbo triciclo goblin"] = {
87091,
},
["Velocidad de fusión"] = {
87094,
},
["Envuelto"] = {
87097,
134111,
},
["Poder de Lordaeron"] = {
87104,
},
["Marshtide Knight - Kill Ogre Instantly"] = {
87105,
},
["Stonard Ogre - Kill Knight Instantly"] = {
87106,
},
["Fundido a negro"] = {
87107,
88267,
88629,
89147,
89315,
89321,
90060,
90092,
91102,
93371,
93481,
93488,
93949,
94044,
94053,
94198,
94642,
95942,
97526,
97710,
98819,
98894,
99989,
100025,
100039,
100046,
100047,
100139,
102687,
102846,
102852,
104363,
111015,
125471,
130411,
144149,
171505,
177484,
200621,
204817,
234405,
240188,
260099,
267543,
267544,
268065,
283894,
283895,
287160,
287221,
287934,
288141,
296001,
310198,
313007,
347845,
382682,
382683,
392153,
396550,
407836,
418973,
460120,
1227390,
1239421,
1241663,
1242630,
1256099,
1285146,
},
["Teleport Camera 01"] = {
87108,
94096,
94279,
},
["Master Summon Scene"] = {
87109,
},
["Summon Beam Target Bunny 03"] = {
87110,
},
["Ping Camera 03"] = {
87111,
},
["Clon de teletransporte"] = {
87112,
91569,
97652,
},
["Ritual of Summoning - Summon Portal"] = {
87116,
},
["Invocar príncipe Nadun"] = {
87119,
89077,
},
["Summon Final Pygmy 00"] = {
87120,
},
["Summon Final Pygmy 01"] = {
87121,
},
["Holographic Projector Effect - Eredar"] = {
87122,
},
["Summon Neferset Guardian 00"] = {
87123,
},
["Summon Neferset Guardian 01"] = {
87124,
},
["Holographic Projector Effect - Strider"] = {
87125,
},
["Holographic Projector Effect - Shark"] = {
87126,
},
["Invocar celador"] = {
87127,
},
["Summon Samir FINAL"] = {
87128,
},
["Summon Adarrah FINAL"] = {
87129,
},
["Summon Mack FINAL"] = {
87130,
},
["Summon Budd FINAL"] = {
87131,
},
["Ping All Actors 02"] = {
87132,
},
["Master Ping All Actors 02"] = {
87133,
},
["Ancient Protectors: Guardian Freeze Aura"] = {
87134,
},
["Leer la proclamación del Jefe de Guerra"] = {
87140,
},
["Disrupt Ritual: The Drag"] = {
87144,
},
["Disrupt Ritual: Valley of Honor"] = {
87145,
},
["Disrupt Ritual: West Gate"] = {
87146,
},
["Ancient Protectors: Awaken"] = {
87147,
},
["Invocar Bruto de Orgrimmar"] = {
87148,
},
["Summon Tanzar FINAL"] = {
87150,
},
["Summon Harkor FINAL"] = {
87157,
},
["Ping All Actors 03"] = {
87165,
},
["Caravana lista"] = {
87167,
},
["Prisión de Nyxondra"] = {
87169,
},
["Largo brazo de la ley"] = {
87172,
87173,
205279,
205280,
},
["Enable Caravan Event"] = {
87181,
},
["Invocar bandido"] = {
87183,
},
["Player Summon Bandit Aura"] = {
87184,
},
["Return to Blam: Summon Whelp Corpse + Aura"] = {
87186,
},
["Return to Blam: Summon Wild Egg"] = {
87196,
},
["Return to Blam: Summon Nyxondra's Egg"] = {
87197,
},
["Return to Blam: Eye Visual"] = {
87199,
},
["Return to Blam: Summon Eye"] = {
87203,
},
["Pecado y castigo"] = {
87204,
131556,
292485,
},
["Return to Blam: Corruption Visual"] = {
87206,
},
["Return to Blam: Summon Corruption 1"] = {
87207,
},
["Return to Blam: Summon Corruption 2"] = {
87208,
},
["Return to Blam: Summon Corruption 3"] = {
87209,
},
["I am a Wheelbarrow"] = {
87211,
},
["¡Inclínate a la izquierda!"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["¡Inclínate a la derecha!"] = {
87219,
},
["Poder Crepuscular"] = {
87220,
},
["Resolución fiera"] = {
87221,
425653,
},
["Lanzar hoja de zahorí"] = {
87222,
},
["Invocar loboides"] = {
87223,
87224,
},
["Invocar a Craneomuerte"] = {
87225,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["Barrera ígnea"] = {
87229,
87231,
95791,
},
["Choque de haz"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Poder cero"] = {
87239,
123476,
},
["Expulsión Arcana"] = {
87249,
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1249133,
1283395,
},
["Mitigar fuego"] = {
87250,
87269,
161761,
313232,
313464,
},
["Water of Life: Ribbon of Souls"] = {
87254,
},
["Water of Life: Loot FX + Ghost State"] = {
87256,
},
["Cancelar evento"] = {
87258,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
87259,
153706,
167503,
195137,
231580,
},
["Agro a bandido"] = {
87260,
87261,
},
["The Lost Vikings: Summon Eric"] = {
87262,
},
["The Lost Vikings: Summon Baelog"] = {
87263,
},
["The Lost Vikings: Summon Olaf"] = {
87264,
},
["Lost Vikings: Guardian Aura - Alliance"] = {
87265,
},
["The Hammer of Twilight: Hammer Visual State + Invis"] = {
87266,
},
["Tiene el cubo de agua"] = {
87268,
87270,
},
["Player Water Bucket Check"] = {
87271,
},
["Dar cubo de agua a jugador"] = {
87272,
},
["Grito poderoso de Olaf"] = {
87274,
87283,
},
["Muro de escudo de Olaf"] = {
87275,
87282,
},
["Disparo del Valhalla de Baelog"] = {
87276,
87281,
},
["Alarido de guerra de Baelog"] = {
87277,
87280,
87285,
},
["Carga de Eric"] = {
87278,
},
["Poción de bolsillo de Eric"] = {
87279,
87284,
},
["Stonard Attack - Skybox"] = {
87292,
},
["Marcado para la recuperación"] = {
87293,
87296,
},
["Luchando por respirar"] = {
87294,
87295,
},
["Play Sound: Rock Loop"] = {
87297,
},
["Cuerno de Ramkahen"] = {
87298,
},
["Only Swimming/Surface Swimming Mounts Underwater"] = {
87300,
},
["Harrison Cast Sound Foot Seat"] = {
87301,
},
["Harrison Foot Seat Sound"] = {
87302,
},
["Harrison Cast Sound Calf Seat"] = {
87303,
},
["Harrison Calf Seat Sound"] = {
87304,
},
["Harrison Cast Sound Hand Seat"] = {
87306,
},
["Harrison Hand Seat Sound"] = {
87307,
},
["Harrison Cast Sound Shoulder Seat"] = {
87308,
},
["Harrison Arm Seat Sound"] = {
87311,
},
["Harrison Shoulder Seat Sound"] = {
87312,
},
["Harrison Head Seat Sound"] = {
87313,
},
["Harrison Cast Sound Head Seat"] = {
87314,
},
["[PH] Enchanted Lantern Passive"] = {
87315,
},
["Holographic Projector Periodic - Shark"] = {
87316,
},
["Holographic Projector Periodic - Eredar"] = {
87317,
},
["Holographic Projector Periodic - Strider"] = {
87318,
},
["Sonido de caída de roca"] = {
87319,
},
["Temporizador de caída de roca"] = {
87320,
},
["Velo de arena brillante"] = {
87322,
},
["Enfoque pírrico"] = {
87323,
},
["Harrison Rope Sound"] = {
87331,
},
["Force Player to Ride Goldrinn"] = {
87332,
},
["Harrison Cast Sound Calf Seat EXIT"] = {
87333,
},
["Harrison Calf Seat Exit Sound"] = {
87334,
},
["Harrison Long Swing Sound"] = {
87340,
},
["Harrison Cast Sound Calf Seat EXIT 02"] = {
87343,
},
["Mini Alamuerte"] = {
87344,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Champiñón venenoso"] = {
87347,
426670,
426683,
426686,
426687,
426690,
426691,
},
["Statue Impact Sound 02"] = {
87348,
},
["Statue Impact Sound 03"] = {
87349,
},
["Statue Impact Sound 04"] = {
87350,
},
["[DND] Cloned Cultist - 02 - Summon"] = {
87353,
},
["Forma etérea"] = {
87354,
190917,
199738,
199745,
207886,
208258,
236067,
267978,
296497,
},
["Skullcrusher the Mountain: Summon Skullcrusher the Mountain"] = {
87357,
},
["Skullcrusher the Mountain: Summon Cho'gall"] = {
87358,
},
["Golpe del acechador de tumbas"] = {
87360,
},
["Skullcrusher the Mountain: Cast Mirror Image"] = {
87361,
},
["Skullcrusher the Mountain: Summon Mirror Image"] = {
87362,
},
["Skullcrusher the Mountain: Summon Camera Vehicle"] = {
87363,
},
["Desarmar bombabot"] = {
87365,
},
["Codificador de meca-control"] = {
87368,
},
["Starting Emote"] = {
87371,
},
["Gesto de victoria"] = {
87372,
},
["Quest Invisibility 25"] = {
87375,
90510,
},
["I am a Twilight Cage"] = {
87380,
},
["Maldición de las tumbas"] = {
87382,
},
["Casco vikingo"] = {
87391,
},
["Mirada de zafiro"] = {
87396,
},
["Poder estelar"] = {
87397,
202942,
},
["Master Cast See Invis"] = {
87400,
},
["Invisibility Detection Quest 25"] = {
87401,
89323,
90511,
93947,
94259,
},
["Carga del aventurero"] = {
87402,
},
["Estrella en colapso"] = {
87405,
136800,
227161,
227236,
306989,
307772,
307795,
311957,
311960,
311985,
312733,
350799,
353632,
353635,
1221150,
1221162,
1221167,
1221171,
1223174,
1223183,
1223186,
1223194,
1224785,
1226096,
1226098,
1227308,
1227349,
1227352,
1227429,
1227431,
1227432,
1227434,
1227460,
1227476,
1227702,
1233093,
1233098,
1233103,
1233104,
1233165,
1233175,
1244886,
1271343,
1319061,
1319066,
},
["Succionar estrellas"] = {
87409,
},
["Summon Worgen Vandal 01"] = {
87411,
},
["Summon Worgen Vandal 02"] = {
87412,
},
["Summon Worgen Vandal 03"] = {
87413,
},
["Summon Worgen Vandal 04"] = {
87414,
},
["Summon Worgen Vandal 05"] = {
87415,
},
["Summon Worgen Vandal 06"] = {
87416,
},
["Invisibility Detection Quest 24"] = {
87418,
},
["Explosión de Pirosombra"] = {
87420,
169020,
184724,
184725,
407290,
},
["Arrojar y matar"] = {
87421,
},
["Camera Dummmy Aura"] = {
87422,
},
["Camera to Big Beam"] = {
87423,
},
["RG: Summon Rhea"] = {
87433,
},
["RG: Summon Player Mirror Image"] = {
87434,
},
["RG: Summon Camera"] = {
87435,
},
["RG: Master Force Phase/Invis"] = {
87436,
},
["RG: Cancel Phase and Teleport"] = {
87437,
},
["RG: Mirror Image Aura"] = {
87439,
},
["RG: Script Effect Player Cast Mirror Image"] = {
87440,
},
["RG: Summon Deathwing"] = {
87442,
},
["Madera"] = {
87443,
261665,
269789,
282590,
291925,
},
["RG: Channel to Deathwing"] = {
87444,
},
["RG: Trigger to Deathwing"] = {
87445,
},
["RG: Channel to Player Mirror Image"] = {
87446,
},
["Skullcrusher the Mountain: Skullcrusher's Backhand"] = {
87448,
},
["RG: Summon Note"] = {
87456,
},
["RG: Hold Egg"] = {
87457,
},
["Deathwing FlySitGround"] = {
87458,
},
["RG: Summon Egg"] = {
87460,
},
["Cosmetic - Emote State: Fall"] = {
87462,
},
["Cosmetic - Stand Variation 2"] = {
87463,
},
["HOLY POWWAAAAA"] = {
87464,
},
["Ciudadano de Ventormenta: actualización de interacción"] = {
87473,
},
["Campo derribador"] = {
87474,
87514,
87725,
87726,
411914,
},
["Released Gryphon Ping"] = {
87475,
},
["Ciudadano de Orgrimmar: actualización de interacción"] = {
87476,
},
["Boca sucia"] = {
87478,
126195,
130311,
},
["Periodic Player Search Trigger"] = {
87482,
},
["Periodic Player Search Effect"] = {
87483,
},
["Periodic Player Search Event"] = {
87484,
},
["Summon Goldrinn Hub Ysera"] = {
87486,
},
["Estado de portal de El Exodar"] = {
87488,
},
["Mullan Gryphon Credit"] = {
87513,
},
["Summon Tortolla Hub Ysera"] = {
87516,
},
["Grounding Field Visual Beams"] = {
87517,
},
["Lazo de princesa"] = {
87519,
},
["Summon Aviana Hub Ysera"] = {
87522,
},
["Extremaunción"] = {
87524,
},
["Alzarse hacia la Luz"] = {
87525,
},
["Remember the Light - Master Summon Trigger"] = {
87530,
},
["Remember the Light - Summon Anchorite Avuun"] = {
87534,
},
["Remember the Light - Summon Prophet Velen"] = {
87536,
},
["Remember the Light - Summon Magtoor"] = {
87538,
},
["Harrison Anim Replacement"] = {
87541,
},
["Shadow Volley Boss Emote"] = {
87542,
},
["Un escalofrío te recorre la espalda"] = {
87569,
294293,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
},
["Crear dispositivo de activación titánico"] = {
87585,
},
["Ex-KEF: Summon Amakkar"] = {
87589,
},
["Ex-KEF: Summon Gargal"] = {
87590,
},
["Ex-KEF: Summon Jurrix"] = {
87591,
},
["Ex-KEF: Active Aura"] = {
87592,
},
["Explosión ígnea de Jurrix"] = {
87593,
87612,
},
["Distorsión temporal de Jurrix"] = {
87596,
87598,
87611,
},
["Lanzamiento opuesto de Zancada de las Sombras"] = {
87600,
},
["Summon Shadowstride Bunny"] = {
87605,
},
["Grito poderoso de Gargal"] = {
87606,
87614,
},
["Muro de escudo de Gargal"] = {
87607,
87613,
},
["Golpe en los riñones de Amakkar"] = {
87608,
},
["Poción de bolsillo de Amakkar"] = {
87609,
87610,
},
["Bola de Fuego de guardián titánico"] = {
87620,
},
["Línea de borrasca"] = {
87621,
87652,
87855,
87856,
87860,
88779,
88781,
91104,
91110,
91115,
91129,
95757,
},
["Activar guardián"] = {
87623,
},
["Sombras adherentes"] = {
87624,
87629,
186350,
190482,
190736,
221208,
221217,
249465,
249466,
249467,
274245,
},
["Gripping Shadows Search Periodic"] = {
87625,
},
["[DNT] Cancel"] = {
87626,
367625,
368565,
372676,
375202,
398955,
399791,
406226,
406248,
407340,
416274,
416724,
417267,
417305,
417389,
417719,
417850,
419515,
419525,
421498,
421582,
421871,
422231,
423091,
423112,
423492,
429367,
429369,
430449,
434238,
434239,
434392,
434882,
434959,
434988,
435545,
437220,
444464,
445472,
455965,
455999,
456009,
456014,
456015,
456016,
456019,
456484,
456921,
463336,
1231193,
1231269,
1231791,
1239462,
1239465,
1239796,
1239921,
1240087,
1241607,
1241891,
1246646,
1266226,
1276886,
1279776,
1281346,
1282102,
1286030,
1286031,
1286032,
},
["Galleta de la fortuna"] = {
87628,
88019,
},
["Actitud sanguinaria"] = {
87631,
},
["Explosión de conmoción"] = {
87632,
87638,
212127,
273388,
336875,
367975,
400296,
1296247,
1297860,
1299947,
},
["Concussive Blast Search Periodic"] = {
87633,
},
["Remember the Light - Reapply Quest Invis"] = {
87639,
},
["Festín de dragón a la parrilla"] = {
87643,
87763,
88011,
},
["Festín de marisco magnífico"] = {
87644,
87806,
88036,
},
["Cebo de plumas"] = {
87646,
88017,
},
["Bebedizo de fuego estelar"] = {
87648,
88045,
},
["Satisfecho"] = {
87649,
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Caparazón Crepuscular"] = {
87654,
},
["Infusión Crepuscular"] = {
87655,
95564,
},
["Ruina decrépita"] = {
87656,
},
["Ataque de adrenalina ardiente"] = {
87657,
},
["Caída casi letal"] = {
87658,
},
["Mirada ardiente"] = {
87659,
87660,
87661,
87662,
87663,
87665,
89001,
89002,
89013,
89208,
194312,
209254,
209255,
209263,
209268,
209278,
209282,
1282105,
1308818,
},
["Tailgunner Initialize"] = {
87664,
},
["Notificar a acechador de presencia"] = {
87674,
},
["Invocar soldado marino fornido"] = {
87675,
},
["Ataque de barrido"] = {
87680,
88102,
88105,
313332,
317943,
345232,
352674,
},
["Invocar soldado inconsciente"] = {
87681,
},
["Invocar bombardero"] = {
87682,
185760,
186131,
186139,
311398,
319344,
},
["Venganza de dragón"] = {
87683,
},
["Skullcrusher the Mountain: Lightning Storm Cloud"] = {
87685,
},
["Reverse Cast Generic Invisible Beam"] = {
87687,
},
["Phase Player"] = {
87688,
88111,
130750,
},
["Harrison Ping Plane"] = {
87695,
},
["Clone Ping Plane"] = {
87696,
},
["Reverse Cast Ride S2 (Current Target)"] = {
87700,
},
["Casco de motociclista"] = {
87703,
},
["Explosión de camorrista"] = {
87705,
},
["Brawler Parts 00"] = {
87706,
},
["Brawler Parts 01"] = {
87708,
},
["Brawler Parts 02"] = {
87711,
},
["Teletransporte a Itharius"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Tótem de tormenta"] = {
87720,
114569,
114675,
127010,
210651,
210652,
262396,
262397,
304673,
382765,
},
["Haz A"] = {
87721,
},
["Haz B"] = {
87722,
},
["Haz C"] = {
87723,
},
["Haces de prisma"] = {
87724,
},
["Invocar oficial"] = {
87730,
},
["Invocar tropas marinas"] = {
87731,
},
["Transformar jugador"] = {
87734,
1292909,
},
["TDDC 2: Summon Lucien"] = {
87737,
},
["Summon Trooper 01"] = {
87738,
},
["Helgrum - Master Summon Trigger"] = {
87739,
},
["TDDC 2: Lucien Transform 1"] = {
87741,
},
["Encoger el mundo"] = {
87743,
},
["Summon Trooper 02"] = {
87744,
},
["Walk (Anim Replacement)"] = {
87745,
361671,
},
["Put It On: Camera Channel"] = {
87746,
},
["Lanzar meteorito"] = {
87747,
},
["TDDC 2: Lucien Transform 2"] = {
87748,
},
["Put It On: Summon Quartermaster Rallings"] = {
87752,
},
["Erupción llameante"] = {
87753,
87754,
87755,
89547,
244912,
300852,
300853,
300865,
300868,
300910,
375059,
375061,
},
["Descubrimiento del Trono de las Mareas"] = {
87758,
},
["Put It On: Summon Darkbreak Guard"] = {
87760,
},
["Cloud Visual"] = {
87769,
},
["Ráfaga de viento"] = {
87770,
88858,
89638,
123499,
153719,
157352,
171189,
189766,
204147,
204475,
204477,
214812,
223114,
226872,
269914,
270155,
275877,
370138,
371812,
384761,
385098,
385106,
385170,
392424,
427045,
1243102,
1246211,
1296700,
},
["Golpe seguro"] = {
87771,
103693,
},
["Diamant Ping 006"] = {
87773,
},
["Diamant Ping 006, Master"] = {
87774,
},
["Diamant Ping 007"] = {
87775,
},
["Diamant Ping 007, Master"] = {
87776,
},
["Buscar nube"] = {
87777,
},
["Velocidad desesperada"] = {
87780,
},
["Invocar torreta"] = {
87781,
351290,
},
["Ride Vehicle Seat 3 - JSB"] = {
87782,
},
["TDDC 2: Ride Vehicle - Seat 8"] = {
87783,
},
["See Quest Invis 1 - Vehicle"] = {
87785,
},
["TDDC 2: Lucien Boss Whisper 08"] = {
87786,
},
["Put It On: Summon Taley"] = {
87787,
},
["TDDC 2: Sunny Weather Effect"] = {
87788,
},
["Put It On: Summon Innkeeper Nerius"] = {
87789,
},
["TDDC 2: Summon the Sun"] = {
87790,
},
["Put It On: Summon Cavern Grunt"] = {
87792,
},
["Cancel Transform"] = {
87797,
},
["Reverse Cast Ride Tailgun"] = {
87798,
},
["TDDC 2: Lucien Boss Whisper 09"] = {
87799,
},
["TDDC 2: Lucien Boss Whisper 10"] = {
87800,
},
["TDDC 2: Summon Cowardly Deathwing"] = {
87802,
},
["Spider Egg Aura"] = {
87803,
},
["TDDC 2: Helm Visual"] = {
87808,
},
["TDDC 2: Lucien Boss Whisper 11"] = {
87809,
},
["TDDC 2: Lucien Boss Whisper 12"] = {
87810,
},
["TDDC 2: Eject Passenger 8"] = {
87811,
},
["TDDC 2: Force Summon Cowardly Deathwing"] = {
87814,
},
["Free Wil'hai: Tentacle Horror - Base Effect"] = {
87815,
},
["Lens of the Sun - Completion Effect"] = {
87817,
},
["TDDC 2: Deathwing Falling Effect"] = {
87818,
},
["Ignition Completion Spell"] = {
87819,
},
["Script See invis 10"] = {
87821,
},
["TDDC 3: Summon Attractive Night Elf"] = {
87823,
},
["TDDC 3: Summon Attractive Human"] = {
87824,
},
["TDDC 3: Summon Attractive Orc"] = {
87825,
},
["TDDC 3: Summon Attractive Blood Elf"] = {
87826,
},
["TDDC 3: Ride Vehicle - Seat 5 (BE)"] = {
87830,
},
["Velocidad de invisibilidad"] = {
87833,
},
["Galopada salvaje"] = {
87840,
94098,
223350,
262421,
},
["Salto salvaje"] = {
87844,
87846,
140080,
140081,
140082,
278976,
278988,
},
["TDDC 3: Ride Vehicle - Seat 5 (NE)"] = {
87847,
},
["TDDC 3: Ride Vehicle - Seat 5 (Human)"] = {
87848,
},
["TDDC 3: Ride Vehicle - Seat 5 (Orc)"] = {
87849,
},
["TDDC 3: Fly"] = {
87853,
},
["TDDC 3: Summon Theldurin"] = {
87857,
},
["TDDC 3: Summon Lucien"] = {
87858,
},
["Puños de llamas"] = {
87859,
87874,
87896,
87897,
},
["Puños de Escarcha"] = {
87861,
87899,
87900,
87901,
},
["Death State Visual"] = {
87862,
},
["Comer el huevo"] = {
87863,
},
["See Quest Invis 21"] = {
87868,
89950,
90742,
99355,
107028,
129240,
152492,
152494,
},
["See Quest Invis 22"] = {
87869,
89951,
94525,
97995,
107032,
129241,
},
["Viento huracanado"] = {
87870,
422997,
422998,
422999,
423001,
1291181,
1292812,
1292813,
1292814,
},
["Generic Quest Invisibility 21"] = {
87871,
},
["Generic Quest Invisibility 22"] = {
87872,
},
["Tormenta de vendaval violento"] = {
87875,
87880,
},
["TDDC 3: Martek Boss Whisper 04a"] = {
87876,
},
["TDDC 3: Martek Boss Whisper 04b"] = {
87877,
},
["TDDC 3: Martek Boss Whisper 04c"] = {
87878,
},
["TDDC 3: Martek Boss Whisper 04d"] = {
87879,
},
["TDDC 3: Martek Boss Whisper 05"] = {
87881,
},
["TDDC 3: Martek Boss Whisper 06"] = {
87882,
},
["TDDC 3: Martek Boss Whisper 07"] = {
87883,
},
["TDDC 3: Martek Boss Whisper 08"] = {
87885,
},
["TDDC 3: Martek Boss Whisper 09a"] = {
87886,
},
["TDDC 3: Martek Boss Whisper 09b"] = {
87888,
},
["TDDC 3: Martek Boss Whisper 09c"] = {
87889,
},
["TDDC 3: Martek Boss Whisper 09d"] = {
87890,
},
["TDDC 3: Martek Boss Whisper 10"] = {
87892,
},
["TDDC 3: Martek Boss Whisper 11"] = {
87893,
},
["TDDC 3: Martek Boss Whisper 12"] = {
87894,
},
["TDDC 3: Martek Boss Whisper 13"] = {
87895,
},
["Ráfaga de arrabio"] = {
87898,
382565,
390908,
408478,
408483,
},
["Cólera volcánica"] = {
87903,
87910,
},
["Tormentilla"] = {
87905,
87906,
87907,
87908,
87913,
87914,
87919,
88272,
388913,
},
["TDDC 3: Martek Boss Whisper Empty"] = {
87911,
},
["TDDC 3: Punch Deathwing"] = {
87912,
},
["Festín de barbacoa goblin"] = {
87915,
87916,
},
["Petrificar piel"] = {
87917,
},
["Temblores"] = {
87920,
87931,
87932,
125176,
265349,
315761,
376257,
376258,
376260,
390554,
},
["Ambassador Kill Credit"] = {
87924,
},
["Nova de aire"] = {
87933,
},
["Gentleman Kill Credit"] = {
87936,
},
["Artist Kill Credit"] = {
87938,
},
["Starlet Kill Credit"] = {
87939,
},
["Cancel Whirly-wind Guardian Aura"] = {
87940,
},
["Lorvarius' Whirly-wind, Summoned Red"] = {
87941,
},
["Inform Controller of Jump"] = {
87942,
},
["Teleport: Temple Completion"] = {
87943,
},
["Temple Finale Phase Timer"] = {
87944,
},
["Espectáculo de luz"] = {
87949,
},
["Mr. Goldmine's Wild Ride: Mine Cart Visual"] = {
87955,
},
["Viaje en cohete a las Tierras Inhóspitas"] = {
87956,
142902,
},
["Crear zorro del desierto"] = {
87960,
},
["Crear cubierta de zorro del desierto"] = {
87961,
},
["See Desert Fox Sparkles"] = {
87962,
},
["Crear zorro"] = {
87963,
},
["Interactuar con zorro del desierto"] = {
87964,
},
["Alimentando a la prole"] = {
87966,
},
["Haz de activación"] = {
87968,
},
["Liberar haz"] = {
87970,
87979,
87980,
},
["Fashionism Interact"] = {
87974,
},
["Crear cubierta de uniforme"] = {
87975,
},
["Huevo de trepador"] = {
87978,
},
["See Trooper Sparkles"] = {
87981,
},
["Zumo de trepador"] = {
87982,
},
["Dead Trooper Transform 01"] = {
87983,
},
["Dead Trooper Transform 02"] = {
87984,
},
["Dead Trooper Transform 03"] = {
87986,
},
["Dead Trooper Transform 04"] = {
87987,
},
["Estado del cajón"] = {
87992,
},
["Disparar LPAC"] = {
87996,
},
["Pez de roca al horno"] = {
88003,
},
["Pastel de hígado de basilisco"] = {
88004,
},
["Crocolisco a la cerveza"] = {
88005,
},
["Sorpresa ennegrecida"] = {
88006,
},
["Fuego Arcano"] = {
88007,
},
["Tónico de nado de Brochargento"] = {
88008,
88026,
88416,
},
["Trucha de montaña a la parrilla"] = {
88012,
},
["Perrunilla de chocolate"] = {
88013,
},
["Crocolisco gratinado"] = {
88014,
},
["Cerveza negra Birroscura"] = {
88015,
},
["Cola de sabiola deliciosa"] = {
88016,
},
["Fritura de pescado"] = {
88018,
},
["Dragón a la parrilla"] = {
88020,
},
["Sopa de marisco suculenta"] = {
88021,
},
["Licor de las Tierras Altas"] = {
88022,
},
["Embozo de oro"] = {
88023,
},
["Filete de lavesco"] = {
88024,
},
["Sopa minestrone de lavesco"] = {
88025,
},
["Rondador medio frito"] = {
88028,
},
["Almuerzo de rondador"] = {
88030,
},
["Pezfango con salsa de champiñones"] = {
88031,
},
["Lebistes en vinagre"] = {
88033,
},
["Sushi de panzanegra"] = {
88034,
},
["Ojo salado"] = {
88035,
},
["Cangrejo sazonado"] = {
88037,
},
["Hielo de Brochargento robado"] = {
88038,
},
["Cabeza de sabiola cortada"] = {
88039,
},
["Residuo de amatista"] = {
88041,
88049,
},
["Pincho de anguila"] = {
88042,
},
["Té helado Isla Sur"] = {
88044,
},
["Tortuga al horno tierna"] = {
88046,
},
["Potaje de crestablanca"] = {
88047,
},
["Detonación estática"] = {
88048,
},
["Absorción estática"] = {
88050,
},
["Attack Me Ping"] = {
88051,
},
["Attack Me Aura"] = {
88052,
116459,
},
["Ilustre gran maestro cocinero"] = {
88054,
},
["Vientos crecientes"] = {
88057,
88058,
195263,
},
["Fortachón"] = {
88059,
88062,
88069,
88070,
},
["Golpe de vendaval"] = {
88060,
88061,
444957,
},
["Potenciar elemental"] = {
88065,
372665,
408678,
409188,
425867,
},
["Crear uniforme"] = {
88068,
},
["Haz de Fuego Arcano"] = {
88072,
},
["Látigo de vientos"] = {
88081,
},
["Invocar grifo de Mullan poseído"] = {
88083,
},
["Haz de Escarcha Arcano"] = {
88093,
},
["Bombas fuera"] = {
88094,
102209,
102210,
102211,
133329,
153802,
153805,
155913,
155917,
287277,
287281,
472627,
472628,
472629,
1231792,
},
["Llevando cachorro Fauces de madera"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["Descarga de relámpagos Crepusculares"] = {
88106,
88209,
88255,
},
["Gobbles Initialize"] = {
88107,
},
["Invocar a Schnottz 00"] = {
88108,
},
["Invocar a Ve'vah"] = {
88109,
},
["Firebeard's Attack Flight Aura"] = {
88110,
},
["See Invis Q1"] = {
88112,
},
["Creator Summon Gobbles"] = {
88116,
},
["Invocar Gluber"] = {
88117,
},
["Disparar LPAC a Gluber"] = {
88118,
},
["Gobbles Ping"] = {
88119,
},
["Schnottz Ping"] = {
88121,
},
["Forgotten Hill - Force Cast"] = {
88122,
},
["Static Charge Boss Emote"] = {
88125,
},
["Clean-up Ping"] = {
88128,
96450,
96451,
},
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
279581,
279582,
279584,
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
258715,
262271,
279923,
280638,
290622,
290708,
291565,
298819,
299311,
299462,
333830,
334976,
343513,
344584,
344585,
344667,
345354,
347752,
363040,
363177,
372531,
418032,
1240460,
1250159,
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
["Sacudida helada"] = {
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
356130,
387561,
398902,
405602,
445773,
473831,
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
["Muñeca vudú de Zandalar"] = {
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
159165,
159166,
267343,
331994,
372454,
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
236750,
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
275196,
275197,
278063,
328994,
332866,
364319,
426537,
474631,
},
["Invocar máquina voladora de la hermandad"] = {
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
282071,
282104,
306803,
306805,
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
["Palabra sagrada: condena"] = {
88625,
200196,
200200,
247587,
290110,
},
["Cañón del Barón: caída segura"] = {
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
143893,
143911,
143914,
143923,
143927,
143931,
324846,
361724,
392996,
},
["Camello de montar marrón"] = {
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
452706,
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
288063,
288064,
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
312377,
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
344210,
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
471620,
471621,
471622,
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
201643,
201652,
201672,
201848,
201852,
201865,
398526,
398527,
398528,
398530,
398531,
398532,
398533,
398534,
398535,
398536,
398592,
398594,
398595,
398806,
398807,
398810,
398811,
398812,
398813,
398814,
399953,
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
217951,
},
["Meteor Slash Visual Effect"] = {
88950,
217950,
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
["Tormenta de fuego vil"] = {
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
182050,
182053,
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
},
["Light of Souls Target Spell"] = {
88982,
},
["Luz purificadora"] = {
88983,
103565,
103578,
183962,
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
391340,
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
147616,
},
["Mod velocidad 20%"] = {
89031,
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
1217117,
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
167356,
177625,
181728,
181739,
192355,
192357,
213334,
223692,
244473,
248815,
250227,
261604,
273686,
279506,
283112,
283862,
288801,
290125,
293784,
324285,
378062,
393398,
413488,
417807,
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
1315378,
228650,
325994,
326437,
336415,
411117,
445811,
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
263595,
330968,
348575,
386061,
420253,
420274,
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
210418,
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
198217,
258859,
266116,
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
182536,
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
1283029,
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
357222,
357223,
410683,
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
},
["Terreno rico"] = {
89545,
},
["Bebida de vid"] = {
89546,
},
["Maldición del taumaturgo de runas"] = {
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
176760,
281925,
298902,
298903,
299281,
338439,
368983,
377365,
377366,
377934,
422960,
424615,
428521,
1295681,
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
258635,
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
1271303,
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
288018,
},
["Misticismo"] = {
89745,
},
["Tormenta Vil"] = {
89751,
89753,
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
422388,
1232432,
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
["Magia de carbonización"] = {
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
254285,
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
460977,
471185,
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
["Ondín giratorio"] = {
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
["Eliminar glifo"] = {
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
151181,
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
["Mochila tol'vir"] = {
90085,
},
["Invocar Máquina de Almas"] = {
90086,
},
["Máquina de Almas"] = {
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
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
312493,
322716,
359624,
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
["Embozo de los Creadores"] = {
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
1214238,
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
337407,
337411,
455359,
455360,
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
274496,
309029,
309058,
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
263780,
291076,
311403,
330428,
330429,
330433,
407658,
414140,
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
["Diente de demosaurio"] = {
90432,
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
["Vulperix"] = {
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
["Cámara de Molino Tarren"] = {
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
183341,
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
["Llegada de los naaru"] = {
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
["Huella de tentáculo de Kraken"] = {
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
["Item - Proc Spirit On Crit"] = {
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
["Himno fluyente"] = {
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
["Item - Proc Spirit"] = {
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
["Caja de puzles de Yogg-Saron"] = {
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
1231544,
1238947,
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
216040,
216041,
274289,
280012,
352325,
352572,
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
296120,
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
["Item - Proc Stacking Spirit"] = {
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
["Summon Drek'Thar/Crew"] = {
91332,
91360,
},
["Levantamiento de pesos"] = {
91336,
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
["Transformación en Operativo de IV:7"] = {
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
246748,
246753,
},
["Decapitación"] = {
91414,
},
["Ping Vehicle"] = {
91417,
104508,
105131,
115050,
},
["Finalización"] = {
91422,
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
466429,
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
271819,
287800,
310110,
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
355508,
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
181308,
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
["Obtener energía solar"] = {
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
293593,
312466,
439565,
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
216716,
216717,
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
254127,
262803,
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
266511,
306873,
1270724,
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
1287274,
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
["Gas de peste"] = {
92084,
262252,
279769,
279776,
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
294691,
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
1232738,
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
126237,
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
383133,
383135,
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
194202,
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
["Fin de la Pesadilla"] = {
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
370021,
370610,
400226,
410814,
428168,
1294487,
1302703,
1307465,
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
["Invocar a déspota"] = {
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
["Invocar portal de diablillos"] = {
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
409340,
409341,
410653,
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
443831,
443833,
443842,
445980,
451409,
451411,
451412,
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
318102,
409931,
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
1251033,
1251034,
1251082,
1253649,
1253652,
1253726,
1254427,
1254428,
1272387,
1272395,
1272406,
1272413,
1272421,
1272424,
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
286090,
286114,
297567,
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
["Aliento de peste"] = {
93050,
287537,
288482,
315077,
315081,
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
["Secretos tol'vir"] = {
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
["Fertilizante"] = {
93101,
328965,
434586,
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
270723,
277944,
322967,
322968,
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
["Campeón del Anillo de la Tierra"] = {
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
},
["Umbranse Arc"] = {
93427,
},
["Umbranse State"] = {
93429,
},
["Visualización de Eclipse (Solar)"] = {
93430,
},
["Visualización de Eclipse (Lunar)"] = {
93431,
},
["Ataque de enterramiento"] = {
93433,
95711,
95714,
361873,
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
219162,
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
["Sacudida Crepuscular"] = {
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
330722,
365210,
423472,
431003,
460523,
1223432,
1303864,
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
357697,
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
1280276,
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
298932,
298949,
298953,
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
427525,
427560,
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
["Actualizar cambio de fase (objetivo actual) y aura de zona (Creador de demonios)"] = {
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
156897,
181028,
181041,
206717,
229674,
231051,
254798,
271315,
284239,
284240,
310971,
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
},
["Invocar draco de piedra joven"] = {
94614,
},
["Become Tapped by Target (1 dmg effect)"] = {
94619,
},
["Become Tapped by Target (1 dmg) - Passenger 1"] = {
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
322820,
451245,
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
},
["[DND] Hold Guild Pennant, Alliance"] = {
95479,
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
["+3 p. en minería"] = {
95521,
},
["Disparo"] = {
95522,
132982,
132983,
183397,
188164,
191754,
206097,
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
234580,
251381,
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
["Coger cachorro de sableinvernal"] = {
95954,
97178,
105245,
105246,
},
["Coger cachorro de Cuna del Invierno"] = {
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
["Transformación en huargen de Genn Cringrís"] = {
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
234229,
271747,
272495,
272496,
274249,
321572,
325738,
332639,
365638,
369282,
383151,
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
["+12 en pesca"] = {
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
1310096,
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
["Resolución de Cringrís"] = {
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
["Telaraña del Paso de la Muerte"] = {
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
["Invocar nova Hundecielos"] = {
96260,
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
1273394,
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
["Pantera Zulian presta"] = {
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
["Invocar a guardia de la muerte Darnell"] = {
96589,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Machaque vengativo"] = {
96593,
},
["Invocar a Zen'kiki"] = {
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
324243,
326881,
327700,
331218,
331220,
340626,
349924,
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
["Emboscada del clan Filo Ardiente"] = {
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
["Red del clan Filo Ardiente"] = {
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
["Eliminar red del clan Filo Ardiente"] = {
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
119561,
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
298209,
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
["Combustión tiki"] = {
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
["Ojos de tiki"] = {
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
180864,
181878,
280037,
280754,
280824,
310204,
312327,
312328,
332787,
333726,
359958,
360408,
427602,
439599,
1287956,
1307054,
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
1272816,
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
["Trizar artefacto"] = {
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
["Máscara tiki aterradora"] = {
97095,
100315,
},
["Máscara de orco hembra"] = {
97096,
},
["Máscara de orco macho"] = {
97097,
228687,
228689,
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
1214078,
1214084,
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
226876,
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
175328,
175354,
175363,
176352,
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
["Señal a lady Sylvanas"] = {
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
["Halcón de fuego vil"] = {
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
357128,
357129,
360158,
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
282207,
415311,
441558,
1253913,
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
},
["Pasivo de prole de colazote"] = {
97809,
},
["Deflagración de núcleo solar"] = {
97820,
},
["Tocado por el Vacío"] = {
97821,
150930,
159078,
166166,
177303,
186135,
200921,
203500,
277754,
281184,
294623,
299171,
300743,
303898,
313198,
313228,
407430,
426298,
1226720,
1264167,
1264426,
1312027,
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
165092,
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
["Chorro de llamas"] = {
98002,
98030,
98031,
98035,
100378,
114684,
114685,
114686,
120320,
120321,
120322,
120353,
127468,
330753,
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
["Sigilo de llamas"] = {
98006,
204513,
204596,
204598,
208710,
228973,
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
["Trizar sigilo"] = {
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
445824,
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
["Summon Wyrmkin Bunny (MAIN)"] = {
98121,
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
442465,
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
261553,
300407,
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
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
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
["Cabeza de aletazur cortada"] = {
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
449561,
449566,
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
["Prole de pterrordáctilo"] = {
98571,
98576,
98577,
98582,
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
425220,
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
252727,
374812,
374839,
374842,
374846,
375046,
377165,
377170,
377172,
377174,
377175,
377176,
377185,
377186,
392626,
392666,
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
314802,
423376,
435789,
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
371788,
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
["Trizar puerta"] = {
99302,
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
["Coger bebé pulpo"] = {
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
336650,
375330,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["Hambrienta"] = {
99361,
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
},
["Explosión ardiente"] = {
99400,
136925,
221308,
229083,
},
["Erupción de hielo"] = {
99407,
99408,
270023,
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
214141,
220280,
282041,
373087,
373614,
375801,
375802,
426897,
1271177,
1271335,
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
["Coger pollo"] = {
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
232279,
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
246540,
320014,
331765,
},
["Brillo"] = {
99495,
158192,
209826,
244539,
244540,
268398,
274744,
283307,
296259,
320177,
320184,
354839,
1266503,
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
322436,
338309,
342689,
342891,
344162,
344163,
344164,
363644,
382003,
394884,
417579,
439894,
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
424504,
424505,
424507,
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
415263,
415265,
415266,
415278,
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
["Martillo Maldito"] = {
99681,
470132,
1229317,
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
["Portal a Coldarra"] = {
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
449264,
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
262405,
},
["Alysrazor lleno de energía"] = {
99920,
},
["Prendido"] = {
99922,
386682,
1214181,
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
300728,
319284,
320706,
320853,
323951,
323952,
328248,
329104,
329106,
330957,
337252,
337254,
340570,
341749,
341796,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
362198,
374133,
441569,
441570,
441571,
460213,
460366,
460367,
460368,
460369,
460370,
460377,
461496,
461779,
462305,
462489,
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
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Tenazas algo calientes"] = {
99984,
99987,
},
["Trampolín"] = {
99985,
1214633,
1214635,
1214639,
1214648,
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
464532,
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
198406,
317743,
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
281171,
},
["Rechazo atrás"] = {
100087,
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
369061,
369062,
369200,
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
457399,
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
},
["Fundir"] = {
100265,
155223,
155224,
155225,
372538,
1221530,
1235402,
1269376,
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
},
["Animado"] = {
100322,
155665,
176234,
1224312,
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
392288,
},
["Bengala de magma"] = {
100495,
244160,
244162,
244163,
244169,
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
256109,
257234,
269650,
269651,
1231014,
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
372858,
372859,
},
["Herida virulenta"] = {
100526,
},
["Furioso"] = {
100527,
103846,
131910,
289449,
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
["Invocar a señor del cielo Omnuron"] = {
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
["Invocar pozas de la luna"] = {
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
225425,
225509,
225511,
238140,
240836,
242705,
243454,
243455,
253295,
253804,
253857,
254003,
254016,
254148,
255585,
255593,
255605,
260087,
278529,
279607,
297896,
297897,
298424,
298428,
305915,
384724,
384725,
384764,
388473,
388474,
388954,
455281,
458920,
467137,
1307765,
1307768,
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
["Invocar Vacío desatado"] = {
100668,
100789,
101379,
},
["Deflagración del Vacío"] = {
100669,
100790,
101380,
268686,
276301,
312617,
411352,
442605,
443143,
457031,
1236697,
1236869,
1239776,
1245588,
1245935,
1247164,
1252375,
1258979,
1261223,
1280886,
1281340,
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
216043,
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
["Aura de control de llama aterradora"] = {
100695,
100696,
100823,
100905,
100906,
100965,
100966,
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
319003,
319007,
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
197235,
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
["8.º aniversario de WoW"] = {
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
385007,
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
157259,
},
["Eructo Lengua de Ceniza"] = {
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
207108,
323438,
323488,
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
171362,
171364,
},
["Hojas de Escarcha"] = {
101337,
101338,
101339,
218931,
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
374399,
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
273167,
},
["Battle Pet Control Frames"] = {
101373,
},
["Estrangulado"] = {
101385,
},
["Carga piroclástica"] = {
101395,
},
["Humo reponedor"] = {
101399,
},
["Señal para desaparecer globo"] = {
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
244632,
404070,
415562,
},
["Instantánea temporal"] = {
101592,
101593,
},
["Tótem de Baine"] = {
101594,
},
["Armadura para pierna de pellejo de draco"] = {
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
254729,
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
["Transcendencia"] = {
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
434763,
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
["Coger rana rolliza"] = {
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
254048,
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
318090,
323044,
417518,
1262026,
1262045,
1291384,
1301410,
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
241276,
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
223307,
223308,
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
312265,
343348,
346998,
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
},
["Corteza de hierro"] = {
102342,
159089,
195041,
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
["Cuero tocado por la niebla"] = {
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
149123,
149206,
149224,
149257,
149258,
149261,
149265,
149266,
149267,
149271,
149272,
149273,
149380,
149381,
149382,
149431,
149432,
149923,
149924,
149936,
150463,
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
1294649,
1294651,
1294653,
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
["Encarnación: Avatar de Crinceniza"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Enraizar a Thrall"] = {
102550,
},
["Coger naranja"] = {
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
["Encarnación: Guardián de Ursoc"] = {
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
247886,
},
["Cadenas de Escarcha"] = {
102582,
373239,
397252,
397253,
397254,
397255,
397256,
397257,
397258,
397259,
397260,
397261,
397262,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban Taunts A Mogu"] = {
102587,
},
["Mano de Escarcha"] = {
102593,
288412,
288414,
288416,
288419,
288434,
288569,
288676,
1262769,
1262935,
1262981,
1263249,
1263263,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
