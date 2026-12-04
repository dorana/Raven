local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Activador de área de la estrella de hierro"] = {
155693,
},
["Iniciar gesta final de la Horda de Hierro en Talador"] = {
155696,
},
["Encadenar a Orgrim"] = {
155698,
},
["Sembrar la tierra"] = {
155699,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["Bajar del tren"] = {
155719,
156164,
163827,
},
["Ciclón Hierro Umbrío"] = {
155720,
155721,
155728,
166149,
},
["Magmanúcleo"] = {
155723,
},
["Capture Orgrim"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["Salto de magmanúcleo"] = {
155732,
},
["Charco de escoria"] = {
155738,
155743,
163532,
},
["Cuervo aterrador"] = {
155741,
},
["Cristal apexis cargado"] = {
155744,
},
["Prole aterradora"] = {
155748,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancel Summon Functional Iron Shredder"] = {
155750,
166076,
},
["Magma primigenio"] = {
155754,
},
["Carga apexis"] = {
155755,
},
["Khadgar and Durotan Conversation"] = {
155761,
},
["Ráfaga de lava antigua"] = {
155763,
},
["Invocar alma"] = {
155768,
196053,
196073,
306214,
306236,
306243,
310409,
310410,
318327,
},
["Give 49 Mana"] = {
155770,
},
["Crear aparato de supresión"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["Invocar lobos de ceniza"] = {
155776,
},
["Rejuvenecimiento (Germinación)"] = {
155777,
419205,
},
["Wildlife Self Fear"] = {
155778,
},
["Fauces oscuras"] = {
155779,
155781,
197383,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["Maestría: Guardián de la Naturaleza"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["Géiser de lava"] = {
155789,
155792,
216373,
216385,
216407,
402985,
403365,
403367,
},
["Embate con espada"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
173879,
},
["Invocar fragmentos de escoria"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["Invocar a Kaduz"] = {
155808,
},
["Iniciar análisis de datos"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["See Torture"] = {
155813,
},
["Reclutamiento de la Horda de Hierro"] = {
155817,
},
["Quemaduras agostadoras"] = {
155818,
159182,
161813,
161823,
456782,
},
["Impulso hambriento"] = {
155819,
165127,
},
["Fragmentos de escoria"] = {
155821,
},
["Dummy Consume Blackrock Spell"] = {
155822,
},
["Visiones del Vacío"] = {
155825,
155828,
155829,
155831,
},
["Invocar a Romuul"] = {
155833,
},
["Pelaje erizado"] = {
155835,
204031,
362723,
362725,
},
["Estrellita de hierro"] = {
155838,
},
["Víctimas del fuego"] = {
155839,
},
["Desterrar a Samaara"] = {
155846,
},
["Invocar a Kyresh"] = {
155851,
},
["Escafandra de piel de rana"] = {
155853,
},
["Aumenta el nivel de calor"] = {
155855,
},
["Crear mena Roca Negra"] = {
155856,
155857,
155859,
},
["Consumir mena Roca Negra"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["Prototipo de granada de pulso"] = {
155864,
165190,
165191,
165194,
165195,
165206,
},
["Torbellino devastador"] = {
155865,
206851,
219114,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Invocar bastón de Velen"] = {
155871,
155896,
155904,
155914,
241612,
},
["Meeting Request: Summon Cosmetic Slavemaster Ok'mok"] = {
155874,
},
["Loot Sparkles"] = {
155876,
},
["Lirio de sombras"] = {
155877,
},
["Invocar imagen de Velen"] = {
155880,
},
["RKS Dummy Effect Periodic Aura A"] = {
155882,
},
["RKS Dummy Effect Periodic Aura B"] = {
155883,
},
["RKS Dummy Effect Periodic Aura C"] = {
155884,
},
["Sabotage War Machine 02 - Dummy"] = {
155886,
},
["Velen cargando"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
},
["Invocar a Maraad"] = {
155894,
155941,
161665,
164797,
165800,
172898,
178326,
},
["Colisión sacudetierra"] = {
155897,
},
["Furia rodante"] = {
155898,
155900,
174183,
},
["Expulsar escoria inestable"] = {
155907,
155908,
155916,
},
["Ataque de lava"] = {
155909,
155963,
393538,
393540,
393542,
393543,
393553,
393554,
410609,
410641,
},
["Explosión de escoria inestable"] = {
155910,
155923,
},
["Arcano potenciado"] = {
155911,
177603,
241460,
241462,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["Mina de traspiés de la Horda de Hierro"] = {
155918,
155919,
},
["Incendiar"] = {
155921,
168615,
168616,
168617,
168648,
175903,
175904,
185835,
221397,
221399,
225815,
252585,
432440,
432442,
432450,
433362,
444016,
444017,
445740,
},
["Cortar cadenas"] = {
155928,
},
["Wind Ramp B"] = {
155929,
},
["Launch Quest - The Iron March"] = {
155931,
},
["The Prototype: Summon Hansel Actor"] = {
155933,
},
["Finale Cinematic"] = {
155940,
176892,
177097,
177100,
177106,
177107,
},
["Limbflayer Stabbing Scenes"] = {
155944,
},
["Darkness Falls Completion"] = {
155953,
},
["Darkness Falls Completion Event"] = {
155954,
},
["Estado Sagrado de Velen"] = {
155958,
},
["Wind Ramp C"] = {
155964,
},
["Wind Ramp D"] = {
155965,
},
["Wind Ramp E"] = {
155966,
},
["Wind Ramp L"] = {
155968,
},
["Wind Ramp M"] = {
155969,
},
["Wind Ramp R"] = {
155970,
},
["Wind Ramp T"] = {
155971,
},
["Frente de Hierro: explosión de barril de pólvora"] = {
155973,
},
["Debug - Garrison - Population, Remove People and Props"] = {
155975,
},
["Summon Thaelin Suit Transition"] = {
155979,
},
["To the Garrison - Clean Up"] = {
155980,
},
["Summon Suit Transition"] = {
155981,
},
["Summon Suit Guardian"] = {
155982,
},
["Spear Arm Visual"] = {
155983,
},
["Abrir cajón"] = {
155986,
200286,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["Machaque devastador"] = {
155992,
158053,
159142,
165944,
168766,
297990,
297992,
301135,
301145,
301146,
301148,
301150,
301156,
302964,
343911,
408969,
408972,
408973,
1218457,
},
["Resguardo de la Estrella Oscura"] = {
155993,
},
["Placas abrasadoras"] = {
155994,
161570,
162538,
162545,
},
["Prensas aplastantes"] = {
155995,
158139,
160143,
160346,
160578,
160718,
174826,
178334,
},
["Crear muestra de polvo"] = {
155999,
},
["Brazo lanza con cadena"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["Mirada fulminante"] = {
156015,
156017,
},
["Ruptering Gaze Cosmetic"] = {
156019,
158242,
},
["Crear ciudadela: Valle Sombraluna, Alianza"] = {
156020,
},
["Luz de Ata'luur"] = {
156021,
},
["Flagelo triple"] = {
156022,
156023,
156027,
},
["Lanzar bombas de escoria"] = {
156030,
156031,
156033,
156034,
156991,
156996,
156997,
156998,
156999,
159179,
},
["Bomba de escoria"] = {
156032,
156035,
156036,
156037,
156044,
156053,
156057,
157015,
176133,
},
["Que caiga el martillo"] = {
156038,
156039,
156040,
},
["Llamada de las Sombras"] = {
156041,
156048,
207816,
331993,
},
["Escoriado"] = {
156047,
156420,
156548,
157018,
157322,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["Machacamisiles de Oglethorpe"] = {
156050,
156055,
162202,
},
["Cosmetic - Dark Portal"] = {
156051,
},
["Oglethorpe's Missile Splitter (DND)"] = {
156052,
},
["Cosmetic - Shadow Beam - Duskfall Island"] = {
156054,
},
["Agujero de escoria"] = {
156056,
156065,
157021,
},
["Patada brutal"] = {
156058,
176194,
176688,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["Filamento megavatio"] = {
156060,
156061,
162203,
},
["Frasco de agilidad draénico superior"] = {
156064,
156569,
},
["Frasco de versatilidad de Draenor"] = {
156067,
156072,
},
["Canal Arcano"] = {
156068,
174998,
189573,
190953,
194229,
220439,
224431,
224434,
224861,
229527,
237383,
261633,
305886,
468595,
},
["Frasco de celeridad de Draenor"] = {
156069,
},
["Frasco de intelecto draénico"] = {
156070,
156563,
},
["Frasco de fuerza draénico"] = {
156071,
156564,
},
["Frasco de agilidad draénico"] = {
156073,
156561,
},
["Frasco de armadura de Draenor"] = {
156074,
156567,
162289,
},
["Arreglo rápido de Thaelin"] = {
156075,
},
["You Can Summon Thaelin's Quick Fix"] = {
156076,
177844,
},
["Frasco de aguante draénico"] = {
156077,
156568,
},
["Frasco de celeridad de Draenor superior"] = {
156078,
},
["Frasco de intelecto draénico superior"] = {
156079,
156571,
},
["Frasco de fuerza draénico superior"] = {
156080,
156572,
},
["Frasco de versatilidad de Draenor superior"] = {
156081,
},
["Frasco de espíritu de Draenor superior"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156566,
156574,
156575,
156583,
160961,
160967,
160976,
160980,
160985,
160988,
163345,
163521,
281918,
296929,
311807,
316282,
316284,
316289,
316290,
316293,
316294,
316430,
316431,
336831,
1239280,
1239686,
},
["Frasco de aguante draénico superior"] = {
156084,
156576,
},
["Ritual de los Ango'rosh"] = {
156087,
},
["Invocar grimorio de vinculación"] = {
156092,
},
["Explosión de bomba de alquitrán"] = {
156101,
157004,
},
["Invocar libro de hechizos Ango'rosh"] = {
156102,
},
["Lanzamiento empalador"] = {
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["Vaina de esporas gaseosas"] = {
156108,
},
["Sombras convulsivas"] = {
156109,
156112,
156214,
176874,
216106,
216107,
},
["Cosmetic - Red Beam"] = {
156117,
},
["Leash Aura"] = {
156118,
},
["Esporas gaseosas"] = {
156119,
156133,
156159,
},
["Invocar espíritu de ogro"] = {
156121,
},
["Activador periódico"] = {
156122,
156810,
156814,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["Gancho de carnicero"] = {
156125,
156127,
221226,
221231,
221232,
221239,
221462,
221463,
248148,
248151,
257340,
257342,
257348,
257354,
257367,
257394,
257405,
257431,
257434,
275107,
279370,
282065,
301820,
320208,
320314,
320317,
321102,
322548,
322560,
322681,
327028,
327041,
327088,
327461,
327463,
327952,
334606,
454544,
},
["Encogemundos"] = {
156132,
162206,
},
["Mano dura"] = {
156135,
156138,
179003,
179004,
416192,
1235088,
},
["La cuchilla"] = {
156143,
156147,
},
["Submerged + 30% Grow"] = {
156145,
},
["Parra salvaje"] = {
156148,
156149,
},
["Caudal de pensamientos"] = {
156150,
},
["Maceradora"] = {
156151,
},
["Heridas sangrantes"] = {
156152,
156153,
158341,
194051,
194052,
282592,
},
["Poder de Ango'rosh"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["Forzar reacción"] = {
156161,
177138,
268484,
273393,
398826,
},
["Khadgar and Maraad Conversation"] = {
156166,
},
["Quemar cadáveres"] = {
156167,
156168,
160852,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["Roca Negra estragado"] = {
156177,
156179,
156186,
156203,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["Controlador de invocación de restos"] = {
156188,
},
["Encontrar bestia"] = {
156190,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["Cargar contra bestia"] = {
156192,
},
["Cosmetic - Large Fire 6FX 2.00"] = {
156196,
},
["Debug - Garrison - Port to Target"] = {
156200,
},
["Shadowy Ghost Cosmetic Spawn Spell Blue"] = {
156204,
},
["Invocar a Colmillo Blanco"] = {
156205,
},
["Invocar a Acechanoches"] = {
156206,
},
["Sombra persistente"] = {
156210,
156218,
382524,
385960,
386081,
453984,
},
["Runa activa"] = {
156219,
426323,
426330,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Colocar estandarte"] = {
156222,
323154,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["Tanque dañado"] = {
156226,
156227,
156229,
156230,
156231,
156232,
158002,
},
["Cólera Arcana"] = {
156234,
156238,
156239,
160369,
160370,
163968,
178419,
302270,
},
["Prefight Cosmetic Boss Aura"] = {
156237,
},
["Torrente ácido"] = {
156240,
156243,
156297,
156300,
156309,
156324,
160465,
},
["Prefight Cosmetics - Stalker Periodic Aura - MRN"] = {
156255,
},
["Bum de tanque"] = {
156260,
},
["Efecto de pantalla"] = {
156262,
210528,
213294,
325311,
346007,
367709,
369625,
},
["Update Phases and Zone Auras"] = {
156263,
},
["Barril explosivo bum"] = {
156265,
},
["Tengo un barril"] = {
156267,
156271,
156272,
156273,
156275,
156276,
},
["Ore Visual"] = {
156268,
},
["Colisión de mena"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["Disparar rifle"] = {
156270,
360804,
365425,
416162,
1228037,
1233855,
},
["Regañina"] = {
156274,
164684,
},
["Regañado"] = {
156281,
166385,
},
["Lanzar campeón"] = {
156284,
},
["Chest-Bump NPC"] = {
156298,
156299,
},
["Mortero Roca Negra"] = {
156301,
160963,
161258,
163541,
163544,
163550,
163741,
166084,
176116,
},
["Machaque pesado"] = {
156305,
229611,
465905,
},
["Desenfreno de hierro"] = {
156307,
156308,
},
["Choque de lava"] = {
156310,
273448,
273449,
273453,
},
["Chest-Bump VFX Stalker"] = {
156313,
156315,
156316,
},
["Force Player to Cast Rope"] = {
156317,
},
["Spear Throw - Rope"] = {
156318,
},
["Descarga cauterizadora"] = {
156323,
160140,
160177,
1236116,
},
["Alas demoníacas"] = {
156326,
},
["Mod Scale 10-30%"] = {
156328,
},
["Colocando explosivo"] = {
156329,
156360,
156361,
156362,
156364,
238699,
},
["Skall Trigger"] = {
156331,
},
["Conducción de vehículo"] = {
156336,
},
["¿Mami?"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["Escafandra de Grommar"] = {
156344,
},
["Traje de buceo de Grommar"] = {
156347,
156353,
},
["Bomba volcánica"] = {
156348,
156349,
156413,
458651,
458657,
458659,
},
["Metralla Roca Negra"] = {
156357,
160996,
},
["Terminal Malavía"] = {
156363,
161181,
161287,
164736,
164739,
166293,
166324,
166328,
166329,
166583,
167027,
167030,
167042,
167044,
167045,
167046,
167591,
171568,
171756,
171774,
171941,
174940,
174941,
178417,
178494,
178745,
178746,
178747,
178799,
178800,
179033,
387282,
387287,
387366,
},
["Cosmético"] = {
156365,
159522,
179296,
179300,
279498,
279592,
279594,
279601,
279602,
280326,
280597,
280925,
280998,
281040,
281348,
281401,
281421,
281434,
309677,
312849,
313317,
313328,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
398236,
398251,
1224564,
1224566,
1290719,
},
["Torbellino de sangre"] = {
156366,
},
["Vórtice sangriento"] = {
156367,
},
["Sangre apestada"] = {
156368,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["Fragmento explosivo"] = {
156374,
156388,
156390,
160453,
},
["Invocar esqueleto Astillóseo estético"] = {
156375,
},
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["Exercise: Force Cast"] = {
156378,
},
["Transferencia de esencia"] = {
156381,
244494,
252776,
252777,
366744,
366749,
},
["Revientanervios"] = {
156385,
156387,
156389,
},
["Play Yuuri Scene"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["Revés de hierro"] = {
156398,
},
["Explosión de sala de suministros"] = {
156399,
},
["Escoria fundida"] = {
156400,
156401,
156825,
177377,
229394,
229395,
403040,
403043,
427729,
},
["DESINTEGRACIÓN"] = {
156406,
156439,
175139,
},
["Lanzador de campo de minas"] = {
156407,
},
["Bomba muy explosiva"] = {
156408,
156409,
198720,
},
["Placed Proximity Mine"] = {
156416,
},
["Poción de agilidad draénica"] = {
156423,
156577,
},
["Demolición"] = {
156425,
156448,
156451,
156452,
156454,
156455,
156458,
156496,
156497,
295987,
307737,
307923,
329033,
},
["Poción de intelecto draénica"] = {
156426,
156578,
},
["Robocarga"] = {
156427,
},
["Poción de fuerza draénica"] = {
156428,
156579,
},
["Poción de versatilidad draénica"] = {
156430,
156580,
},
["Debug - Garrison - Create Townie, Alchemist"] = {
156431,
},
["Poción de maná canalizado draénica"] = {
156432,
156581,
},
["Debug - Garrison - Create Object, Alchemist - Chair"] = {
156433,
},
["Debug - Garrison - Create Object, Alchemist - Use Standing"] = {
156434,
},
["Invocar acechador venenoso Aguijón Negro"] = {
156435,
156911,
},
["Poción de maná draénica"] = {
156436,
156582,
},
["Acometida aturdidora"] = {
156437,
},
["Tónico sanador"] = {
156438,
172540,
},
["Demolition Random"] = {
156440,
},
["Demolition Player"] = {
156441,
},
["Demolition Falloff"] = {
156442,
},
["Invocar veneno Aguijón Negro"] = {
156443,
},
["Explosión de microondas"] = {
156444,
},
["Poción de rejuvenecimiento draénica"] = {
156445,
156584,
},
["Telaraña de veneno Aguijón Negro"] = {
156447,
},
["Hipermisil taladrador"] = {
156450,
},
["Cuerdas Mascahuesos"] = {
156456,
156459,
156462,
156463,
},
["Demolición masiva"] = {
156460,
156479,
156503,
},
["Visiones tóxicas"] = {
156461,
},
["Resonancia destructiva"] = {
156467,
156469,
156639,
156673,
156734,
156799,
156800,
156923,
156941,
159200,
160342,
164074,
174106,
174116,
178410,
178413,
},
["Prisión de Sanguino"] = {
156468,
},
["Energía infernal"] = {
156470,
},
["Invocar aberración Arcana"] = {
156471,
164318,
},
["Carnicería"] = {
156472,
156619,
175315,
175321,
202922,
212436,
244106,
244122,
329875,
329906,
356924,
356925,
458752,
459269,
459283,
1252539,
},
["Sacudida eléctrica"] = {
156473,
156474,
273457,
273462,
},
["Montón de escombros"] = {
156480,
429490,
429494,
429495,
},
["Personalidad magnética"] = {
156482,
156483,
156484,
},
["Erupción magnética"] = {
156485,
},
["Bomba de asedio tardía"] = {
156489,
158084,
159480,
159481,
159482,
160050,
162286,
174816,
},
["Invocar lanza Mascahuesos"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["Lanza Mascahuesos"] = {
156495,
},
["Vacío de gravedad"] = {
156499,
156502,
156516,
},
["Cosmetic Spear"] = {
156504,
},
["Visiones espeluznantes"] = {
156512,
},
["Ilusiones desaparecidas"] = {
156514,
},
["Esencia demoníaca"] = {
156519,
159803,
221431,
221434,
221436,
221437,
229293,
236493,
},
["Animate Obliterator"] = {
156525,
},
["Send General Trigger 7"] = {
156526,
},
["Animate Obliterator 2"] = {
156528,
},
["Control de llamarada"] = {
156532,
},
["Crecimiento de llamarada"] = {
156533,
},
["Blaze Summon"] = {
156535,
},
["Boss Emote To Player"] = {
156536,
156557,
156558,
},
["Estrella Oscura"] = {
156539,
156545,
156551,
178607,
178609,
184540,
},
["Montar al pálido inmenso"] = {
156540,
},
["Desmontar del pálido inmenso"] = {
156541,
},
["Suplex entorpecedor"] = {
156542,
156543,
156546,
156547,
156609,
156611,
156612,
156613,
156938,
156971,
},
["Tren en marcha"] = {
156553,
156554,
165197,
176312,
176822,
176823,
},
["Piedra filosofal draénica"] = {
156560,
157136,
},
["Frasco de celeridad draénico"] = {
156562,
},
["Frasco de versatilidad draénico"] = {
156565,
},
["Frasco de celeridad draénico superior"] = {
156570,
},
["Frasco de versatilidad draénico superior"] = {
156573,
},
["Aceite de media luna"] = {
156585,
},
["Caldera de alquimista"] = {
156586,
160434,
167622,
},
["Catalizador alquímico"] = {
156587,
168042,
},
["Catalizador alquímico - Adelfilla"] = {
156588,
},
["Catalizador alquímico - Atrapamoscas"] = {
156589,
},
["Catalizador alquímico - Estelaria"] = {
156590,
},
["Alquimia primigenia"] = {
156591,
},
["Catalizador alquímico - Orquídea"] = {
156592,
},
["Catalizador alquímico - Loto"] = {
156593,
},
["Libro quemado"] = {
156594,
},
["Quemar libro"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["Golpes sanguinos"] = {
156601,
156610,
},
["Blaze Check Valid Location"] = {
156602,
156625,
156627,
},
["Dummy Aura"] = {
156603,
157433,
165023,
165024,
165029,
165030,
392404,
414940,
},
["Alquimista de Draenor"] = {
156608,
},
["Un tratado sobre la alquimia de Draenor"] = {
156614,
},
["Invocar hostil"] = {
156615,
353031,
},
["Aplastar arañita"] = {
156622,
},
["Deathweb Spiderling Aura"] = {
156623,
},
["Suero mutante"] = {
156624,
},
["Bola y cadena"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["Artillería ígnea"] = {
156642,
156765,
229352,
229354,
},
["Horrorizado"] = {
156645,
209349,
265350,
343024,
346308,
},
["Objetivo de Fuego rápido"] = {
156649,
},
["Recuerdo de veterano Lobo Gélido"] = {
156654,
},
["Mordedura de veneno Aguijón Negro"] = {
156658,
},
["Water Burst"] = {
156663,
156674,
156680,
156682,
158068,
158072,
158073,
158074,
},
["Antitoxina de araña"] = {
156664,
},
["Disparo férreo"] = {
156666,
156669,
167239,
167365,
168994,
172327,
174177,
174209,
176285,
},
["Blindaje Hierro Negro"] = {
156667,
},
["Invocar a Helga"] = {
156668,
},
["Invocar a Grulk"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["Flecha elemental"] = {
156677,
},
["Head Shot Bloody Explosion"] = {
156679,
},
["Artefacto incendiario"] = {
156681,
156683,
156685,
156688,
},
["Interceptación llameante"] = {
156686,
},
["Detonación incendiaria"] = {
156687,
},
["Llama insaciable"] = {
156689,
156713,
298907,
},
["Helga Cosmetic"] = {
156690,
},
["Helga Leaves Cosmetic"] = {
156691,
},
["Force Player to Summon Helga"] = {
156693,
},
["Proyectil explosivo"] = {
156698,
156728,
156730,
156731,
},
["Bombardment Tracking Quest Complete"] = {
156699,
},
["Alex Force Skybox Debug"] = {
156707,
},
["Thunderlord Middle Barrier Credit"] = {
156711,
},
["Thunderlord Inner Barrier Credit"] = {
156712,
},
["Dar objeto: bebé rylak"] = {
156714,
},
["Bebé rylak"] = {
156715,
},
["Fijación del orbe"] = {
156716,
156721,
},
["Veneno mortífero"] = {
156717,
},
["Ráfaga necrótica"] = {
156718,
313261,
323038,
343165,
343169,
343171,
349861,
},
["Invocar armamento encantado"] = {
156724,
156725,
161409,
163644,
163822,
174217,
},
["Ping Spear Stalker"] = {
156732,
},
["Chain - Baby Rylak"] = {
156735,
},
["\"Mole Machine, Go Home!\""] = {
156736,
},
["Fuera de control -> Cresta Fuego Glacial (Horda)"] = {
156737,
},
["Fuera de control -> Valle Sombraluna (Alianza)"] = {
156740,
},
["Corriente de suciedad"] = {
156741,
246262,
},
["Púas abrasadoras"] = {
156742,
159381,
159382,
1253362,
1253527,
1253528,
},
["Character Upgrade Spell Tier"] = {
156747,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log"] = {
156748,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log - Self"] = {
156749,
},
["GUM-E"] = {
156756,
},
["Explosión de laboratorio"] = {
156760,
},
["Invocar novato de la Horda de Hierro"] = {
156761,
},
["Defensa láser"] = {
156771,
156786,
176565,
},
["Teletransporte a la Cresta Fuego Glacial"] = {
156773,
},
["Teletransporte al Portal Oscuro, Las Tierras Devastadas"] = {
156774,
347354,
},
["Látigo del Vacío sajador"] = {
156776,
},
["Espías ardientes"] = {
156777,
156778,
173421,
},
["Silenciador neural"] = {
156779,
},
["Recuperar fragmento de almas"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["Podling Vignette Boss"] = {
156783,
},
["Garrison - Human Male - Carrying Lumber"] = {
156784,
},
["Oscurecido"] = {
156785,
160131,
267050,
353846,
382799,
412223,
1254758,
1254824,
1300246,
},
["High Soulpriest Durem Visual"] = {
156787,
},
["Drain Soul Cosmetic"] = {
156792,
156862,
175502,
},
["Vórtice de chakram"] = {
156793,
1252843,
1281396,
1281411,
1281786,
1281809,
1281839,
1281845,
},
["Invocar tanque de la Horda de Hierro"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["Desbordamiento"] = {
156802,
156804,
159172,
159173,
159183,
213180,
221772,
224320,
224321,
224323,
224354,
224356,
295346,
299704,
299713,
422815,
422820,
422821,
1262281,
},
["A tiro"] = {
156805,
197985,
205698,
235174,
243750,
},
["Cancel Summon Thrall, Drek'Thar, Durotan"] = {
156820,
},
["Chatarra sobrecalentada"] = {
156823,
},
["Pira infernal"] = {
156824,
},
["Cráter de escoria"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["En el agua"] = {
156830,
1297722,
},
["Draenor Scaling Aura"] = {
156832,
},
["Espinas Roca Negra"] = {
156834,
},
["Haz de corrupción"] = {
156835,
159437,
229665,
362506,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["Canal sónico"] = {
156849,
},
["Garrison - Human Male - Carrying Stone"] = {
156850,
},
["Demonic Circle Visual"] = {
156860,
},
["Transformación de aflicción"] = {
156863,
},
["Transformación destructiva"] = {
156866,
},
["Invocar ciudadano de Telmor que grita"] = {
156869,
},
["Apply Aura"] = {
156870,
156871,
156976,
},
["Invocar a Restalaan y guardias"] = {
156875,
},
["Efecto de script"] = {
156876,
363876,
},
["Tromba Roca Negra"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["Invocar a Corki"] = {
156884,
},
["Aplastamiento de tanque"] = {
156889,
},
["Conjuración de aura"] = {
156894,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Invocar a Restalaan"] = {
156900,
},
["Sobrecarga de presión"] = {
156902,
},
["Chispas de Murmullo"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["Crear mascota Murmullo"] = {
156906,
},
["Summon Guard 1"] = {
156907,
165615,
},
["Summon Guard 2"] = {
156908,
165616,
},
["Señal de la fe"] = {
156910,
295722,
1279303,
},
["Ride Out: Summon Thaelin Actor Outro"] = {
156912,
},
["Garrison - Human Male - Carrying Ingots"] = {
156915,
},
["Debug - Garrison - Push Need - 1-Shot, Mining - Store ingots - Self"] = {
156916,
},
["Regulador de presión"] = {
156918,
},
["Semilla de malevolencia"] = {
156921,
156924,
166451,
},
["Égida de almas"] = {
156922,
},
["Erupción de escoria"] = {
156928,
156930,
157029,
389059,
395656,
},
["Helga Entrance Tmer"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["Erupción de escoria enorme"] = {
156948,
157032,
},
["Helga monta al grandullón"] = {
156949,
156950,
},
["Garrison - LumberJack - Drop Lumber"] = {
156951,
},
["Helga Instant Kill Gargantuan"] = {
156952,
},
["Garrison - Create LumberPile"] = {
156953,
},
["Forma de Vacío"] = {
156955,
163715,
253253,
259404,
266301,
268305,
275135,
277605,
296549,
318538,
427168,
435080,
1228072,
1241877,
1244537,
},
["Mina replicadora"] = {
156957,
},
["Mina fortificadora"] = {
156958,
},
["Mina de desplazamiento"] = {
156959,
},
["Mina básica"] = {
156961,
},
["Toque de caos"] = {
156967,
156968,
169028,
174754,
},
["Visual de réplica"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["Runa de tierra aplastante"] = {
156980,
156981,
157042,
161807,
161839,
161841,
161923,
},
["Visual de fortificación"] = {
156982,
},
["Displacement Visual"] = {
156983,
},
["Explosión del Ultrabliterador"] = {
156985,
},
["Justicia de Turalyon"] = {
156987,
},
["Perspicacia de Uther"] = {
156988,
},
["Rectitud de Liadrin"] = {
156989,
},
["Verdad de Maraad"] = {
156990,
},
["Romper sello"] = {
156992,
315838,
315844,
315846,
356221,
},
["Invocar a Sajador"] = {
156993,
},
["Restaurar parrilla"] = {
156995,
},
["Adherir bombas de escoria"] = {
157000,
},
["Ola de caos"] = {
157001,
157002,
177288,
177289,
217954,
217958,
218118,
248650,
248663,
248665,
},
["Cueva vil"] = {
157003,
},
["Golpe masivo"] = {
157005,
173582,
292903,
320734,
347091,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["Disparo perforapellejos"] = {
157013,
},
["template"] = {
157016,
},
["Cólera solar"] = {
157020,
158429,
177452,
204842,
264125,
283386,
292668,
292669,
312964,
326690,
387091,
1236972,
},
["Tallo roto de verbesina"] = {
157022,
},
["Tallo roto de adelfilla"] = {
157023,
},
["Icor de atrapamoscas de Gorgrond"] = {
157024,
},
["Pétalo de estelaria"] = {
157025,
},
["Pétalo de saeta de Nagrand"] = {
157027,
},
["Pétalo de orquídea de Talador"] = {
157028,
},
["Haz sagrado"] = {
157030,
158565,
313569,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["Temple de los naaru"] = {
157035,
},
["Presteza de los naaru"] = {
157038,
},
["Salto demoníaco"] = {
157039,
157040,
157041,
169157,
169183,
173207,
173697,
176020,
176022,
176340,
179936,
183391,
183408,
185512,
185515,
190011,
190012,
190042,
},
["Salvado por la Luz"] = {
157047,
157128,
461578,
},
["Veredicto final"] = {
157048,
162221,
198038,
282124,
336872,
337228,
337247,
383327,
383328,
383329,
414949,
1251812,
},
["Golpes atronadores"] = {
157054,
157055,
162355,
},
["Runa de tierra enredadora"] = {
157056,
157059,
157060,
157061,
157212,
},
["Tierra enredadora"] = {
157062,
157063,
157064,
157065,
160957,
161163,
},
["Walter"] = {
157066,
},
["Seforio de roca negra"] = {
157067,
},
["Wormhole 01"] = {
157074,
},
["Wind Ramp F"] = {
157075,
},
["Wormhole 02"] = {
157079,
},
["Wormhole 03"] = {
157080,
},
["Ataques del Vacío"] = {
157081,
157094,
157588,
157589,
166749,
},
["Wind Ramp G"] = {
157082,
},
["Wind Ramp H"] = {
157083,
},
["Wind Ramp I"] = {
157084,
},
["Wind Ramp J"] = {
157085,
},
["Wind Ramp K"] = {
157086,
},
["Wind Ramp N"] = {
157087,
},
["Wind Ramp O"] = {
157088,
},
["Wind Ramp P"] = {
157089,
},
["Wind Ramp Q"] = {
157090,
},
["Wind Ramp S"] = {
157091,
},
["Wind Ramp U"] = {
157092,
},
["Wind Ramp V"] = {
157093,
},
["Wormhole 04"] = {
157104,
},
["Wormhole 05"] = {
157105,
},
["Wormhole 06"] = {
157106,
},
["Wormhole 07"] = {
157107,
},
["Wormhole 08"] = {
157108,
},
["Wormhole 09"] = {
157109,
},
["Wormhole 10"] = {
157110,
},
["Wormhole 11"] = {
157111,
},
["Wormhole 12"] = {
157112,
},
["Wormhole 13"] = {
157113,
},
["Wormhole 14"] = {
157115,
},
["Wormhole 15"] = {
157116,
},
["Wormhole 16"] = {
157117,
},
["Phase Transition Teleport"] = {
157119,
157123,
},
["Venganza salvaje aceptada"] = {
157130,
},
["Salvado por la Luz recientemente"] = {
157131,
},
["Saltar a la cubierta"] = {
157137,
157198,
},
["Vértebras destrozadas"] = {
157139,
},
["Iniciar la gesta final de La Caída de Shan Bu"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Wormhole Teleport"] = {
157157,
157186,
157187,
157189,
157190,
157192,
},
["Drill Engine A Death"] = {
157162,
},
["Drill Engine B Death"] = {
157164,
},
["Cortar tendón"] = {
157165,
157167,
375430,
},
["Resurrección específica de clase"] = {
157175,
},
["Agarre del Vacío"] = {
157176,
157204,
418262,
1233794,
1233797,
1234560,
1242623,
},
["Estasis de las Sombras"] = {
157177,
157179,
157188,
157196,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["Llorar a una leyenda caída"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["Invocar limpiahuesos"] = {
157213,
},
["Naturaleza competitiva"] = {
157224,
157658,
},
["Frenesí de búhico"] = {
157228,
231042,
},
["Invocar al forestal Arepheon"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["Descarga caótica"] = {
157240,
243477,
407395,
407396,
407398,
407399,
},
["Aullido de los inquietos"] = {
157241,
},
["Reverberaciones"] = {
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
431615,
},
["Replicador"] = {
157249,
},
["Furia de los olvidados"] = {
157251,
},
["Canción del yunque"] = {
157253,
173709,
176458,
},
["Carga desplazadora"] = {
157254,
},
["Rastreado"] = {
157256,
401505,
},
["Aura Purple Short"] = {
157262,
},
["Phase Controller"] = {
157263,
},
["Anomalías volátiles"] = {
157265,
158503,
158512,
159158,
159159,
161376,
161377,
161378,
161380,
161381,
161382,
},
["Estado de sumersión vigilante"] = {
157266,
},
["Despertar piedra rúnica"] = {
157278,
158025,
},
["Comer presa"] = {
157285,
},
["Elemental de tormenta"] = {
157299,
192249,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["Nova de fuerza"] = {
157316,
157320,
157325,
157327,
157349,
157353,
164227,
203090,
203139,
},
["Elemental de tormenta primigenio"] = {
157319,
},
["Bendición de Raleen"] = {
157321,
},
["Nova de fuerza: Reforzado"] = {
157323,
},
["Invocar a Raleen"] = {
157324,
157456,
},
["Ritual de corrupción"] = {
157326,
157419,
159439,
},
["Break the Seals - Abandon"] = {
157329,
},
["Alma profanada"] = {
157330,
},
["Soplo de viento"] = {
157331,
217185,
226180,
263806,
314120,
314123,
},
["Golpe vital"] = {
157344,
194588,
},
["Estado del Vacío"] = {
157350,
157510,
160041,
250611,
255954,
256112,
256482,
},
["Picadura paralizadora"] = {
157356,
295158,
362976,
},
["Nova de fuerza: Réplica"] = {
157357,
164240,
164254,
178416,
},
["Explosión de terror"] = {
157360,
},
["Controles de velocidad de Rodar"] = {
157361,
},
["Rastro ígneo"] = {
157364,
157420,
167270,
170778,
170779,
170780,
176343,
176344,
176347,
181772,
},
["Cólera del Vacío"] = {
157368,
317019,
1226976,
1226990,
1227018,
1227730,
1227783,
1231581,
1232154,
1232435,
1232436,
1232450,
1232519,
1232838,
1232885,
1237127,
1237129,
1237255,
1244976,
1244979,
1266991,
1266992,
1283772,
},
["Kuu'rat"] = {
157385,
},
["Señal de explorador"] = {
157386,
158374,
},
["Señal de cazador"] = {
157387,
158375,
},
["Señal de asesino"] = {
157388,
158377,
},
["Señal de líder de guerra"] = {
157390,
158378,
},
["Trepasombras"] = {
157405,
},
["Vacío crepitante"] = {
157406,
161632,
},
["Caminavientos"] = {
157411,
166646,
364944,
365080,
377860,
460478,
},
["Launch NPC Pet Battle"] = {
157417,
},
["Cabeza de Gidra"] = {
157418,
},
["Ping Back"] = {
157423,
},
["Aplastar reptador de magma"] = {
157429,
},
["Pisar reptador de magma"] = {
157430,
},
["Golpes críticos"] = {
157442,
157443,
157444,
157445,
157447,
221351,
},
["Cosmetic Phase 3132"] = {
157463,
},
["Descargas Arcanas"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Tierras Sombrías Machacasangre"] = {
157509,
157511,
},
["Fragmento Roca Negra"] = {
157516,
},
["Pepita de verahierro"] = {
157517,
},
["Lanzamiento Sagrado"] = {
157518,
},
["Garrison Test Creature Spell 2"] = {
157519,
},
["Garrison Test Creature Spell 3"] = {
157520,
},
["Garrison Test Creature Spell 4"] = {
157521,
},
["Garrison Test Creature Spell 5"] = {
157522,
},
["Garrison Test Creature Spell 6"] = {
157523,
},
["Kill Credit / Aura"] = {
157524,
164814,
},
["Tótem escudo del Vacío"] = {
157526,
},
["Embate de pantano"] = {
157528,
},
["Tracking Quest: Blook"] = {
157539,
},
["Cancel Aura - Demon Creator"] = {
157540,
},
["Cosmetic Phase - Blook"] = {
157541,
},
["Señal de adivino"] = {
157543,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["Haz de escáner"] = {
157545,
232159,
286700,
},
["Invocar a conejito avizor"] = {
157546,
},
["Dominar tierra"] = {
157548,
157551,
167470,
199207,
},
["Summon Gazlowe Actor"] = {
157550,
},
["Calor de la tierra"] = {
157552,
},
["Regresar a la tierra"] = {
157554,
157555,
},
["Frost Nova"] = {
157563,
},
["Invocar girocóptero de Tictac"] = {
157566,
},
["Test multistrike Buff"] = {
157574,
},
["Test crit Buff"] = {
157575,
},
["Test haste Buff"] = {
157577,
},
["Test mastery Buff"] = {
157579,
},
["Test spirit Buff"] = {
157580,
},
["Test armor Buff"] = {
157587,
},
["NLC Script Test"] = {
157591,
},
["Machaque ondulante"] = {
157592,
157659,
161049,
161437,
173812,
173813,
173825,
},
["Bug 383622 - No Apply Aura Root"] = {
157596,
},
["Bug 383622 - Bug? What bug?"] = {
157597,
},
["Abrir embrague del taladro A"] = {
157600,
},
["Cerrar embrague del taladro B"] = {
157602,
},
["¡Detectado!"] = {
157623,
232158,
245310,
310992,
311300,
321738,
401087,
1243857,
1277033,
},
["Invocar a Tuulani y Mehlar"] = {
157626,
},
["Rayos del Vacío"] = {
157628,
157638,
157639,
157647,
166232,
},
["Ping Void Claw"] = {
157635,
},
["Pirotecnia"] = {
157642,
157644,
228086,
228161,
420863,
1214688,
1215776,
},
["Realidad desgarrada"] = {
157649,
157650,
157655,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["Información de esclavos"] = {
157691,
157692,
157693,
157694,
157706,
},
["General Trigger 99"] = {
157710,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["Sombrero de fruta cautivador"] = {
157737,
},
["At Arms"] = {
157739,
},
["Invocar a Tuulani y Namuun"] = {
157746,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Activar runa de desplazamiento"] = {
157819,
},
["Replication Power Up Visual"] = {
157820,
},
["Invocar a Chasquido"] = {
157827,
},
["Tigretuga voladora"] = {
157829,
},
["Se busca: Bofe el Destructor"] = {
157833,
157835,
},
["Se busca: recompensa de Grondo"] = {
157834,
157836,
},
["Shoulder Charge Visual"] = {
157844,
157845,
},
["Invocar explorador acechagronns"] = {
157847,
},
["Invocar explorador abrecaminos"] = {
157848,
},
["Void State (50% Alpha)"] = {
157849,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["Patrón de bombardeo: Alfa"] = {
157854,
157856,
},
["Desatar el Vacío"] = {
157855,
171901,
428532,
428538,
},
["Alivio de Ango'rosh"] = {
157864,
157865,
},
["Invocar astilla del Vacío"] = {
157866,
157868,
},
["Posición de Owynn"] = {
157869,
},
["Burned Cancel"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["Más allá del velo"] = {
157874,
159396,
178509,
},
["Fly - !INTERNAL!"] = {
157875,
},
["Renombrar guardia apocalíptico"] = {
157877,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
157881,
163469,
172458,
},
["Adam Test Missile"] = {
157883,
},
["Beber jarra de la Horda de Hierro"] = {
157885,
},
["Patrón de bombardeo: Omega"] = {
157886,
},
["Cadena vil en cuello"] = {
157887,
},
["Invocar ataque de rata"] = {
157888,
},
["Modo sumergido en la nieve"] = {
157889,
},
["Cadena vil en mano derecha"] = {
157890,
},
["Cadena vil en mano izquierda"] = {
157891,
},
["Cadena vil en pie derecho"] = {
157892,
},
["Cadena vil en pie izquierdo"] = {
157893,
},
["Renombrar guarda terrorífico"] = {
157894,
},
["Renombrar infernal"] = {
157895,
},
["Renombrar abisal"] = {
157896,
},
["Pájaro de Rexxar"] = {
157911,
},
["Seguidor: Cazador de las Sombras Rala"] = {
157914,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["Cercenador corrupto"] = {
157932,
185977,
228068,
231304,
232162,
},
["Cebo para ratas"] = {
157933,
},
["Owynn"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["Hacha bumerán"] = {
157949,
429411,
429413,
},
["Buscacorazones empapado de sangre"] = {
157950,
158008,
158009,
158010,
},
["Disposición agresiva"] = {
157951,
},
["No-más-ogron"] = {
157954,
},
["Invocar a Thisalee"] = {
157955,
170311,
238701,
239120,
239203,
},
["Invocar a Aren"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["Poder de réplica"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["Levantarse y comer carne"] = {
157989,
},
["Levantarse y comer hueso"] = {
157990,
},
["Excavación goren"] = {
157991,
},
["Goren come piedras"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["Moledor de Almas"] = {
157999,
163157,
176585,
176601,
176602,
},
["Soulgrinder Death Beam"] = {
158000,
},
["Invocar bebé rylak"] = {
158003,
},
["Madriguera de nieve de ciempiés"] = {
158004,
159282,
},
["Colocar mina Hierro Negro"] = {
158005,
},
["Mina Hierro Negro"] = {
158007,
},
["Poder de desplazamiento"] = {
158013,
},
["Carga encabritada"] = {
158014,
158020,
302972,
314852,
330394,
},
["Disposición feroz"] = {
158016,
},
["Disposición salvaje"] = {
158017,
},
["Marcado para morir borrado"] = {
158021,
},
["Golpazo"] = {
158024,
310330,
},
["Rugido debilitante"] = {
158026,
158057,
357233,
},
["Cebo para vagadores mermaquija"] = {
158031,
},
["Midiendo la temperatura"] = {
158033,
},
["Cebo para cotos gordos"] = {
158034,
},
["Cebo para esturiones ciegos de lago"] = {
158035,
},
["Cebo para amonites de fuego"] = {
158036,
},
["Cebo para escorpinas"] = {
158037,
},
["Cebo para anguilas devoradoras abisales"] = {
158038,
},
["Cebo para bagres de Aguasnegras"] = {
158039,
},
["Stone Cosmetic"] = {
158041,
167302,
167537,
168337,
},
["Recoger corazón colosal"] = {
158042,
},
["Los orcos caen al suelo"] = {
158043,
},
["Disipación total"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["Ofrenda de los talbuks"] = {
158050,
158056,
158058,
158059,
},
["La puerta de las Sombras"] = {
158051,
},
["Machaque devastador masivo"] = {
158054,
176447,
},
["Auchindoun Teleporter"] = {
158055,
},
["Sacrificio voluntario"] = {
158060,
260626,
1250957,
},
["Agua bendita de pureza"] = {
158061,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["Invocar guardián de Gazlowe"] = {
158064,
},
["Maintain Summon: Gazlowe Guardian"] = {
158065,
},
["Summon Rylak Taxi"] = {
158077,
},
["Sangre cristalizada"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["Curtido en combate"] = {
158082,
306272,
},
["Carga perforadora"] = {
158085,
165328,
165731,
165732,
165733,
166982,
323752,
336029,
387965,
421400,
},
["Chakram giratorio"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["Grito interruptor"] = {
158093,
158102,
162232,
162256,
162259,
183455,
302398,
304646,
321240,
458397,
1315273,
},
["Summon Owynn Graddock (The Shadow Gate)"] = {
158096,
},
["Chakram electrificado"] = {
158099,
158100,
158105,
158107,
},
["Rajada giratoria"] = {
158101,
},
["Nube electrificada"] = {
158103,
158115,
158116,
},
["Cadenas de Rompevil"] = {
158109,
158121,
158122,
158123,
159000,
},
["Eyección de cohete"] = {
158113,
283038,
1217190,
},
["Chakram amarrado"] = {
158114,
158117,
158118,
},
["Remolino triturador"] = {
158128,
},
["Runa del géiser de piedra"] = {
158130,
158132,
158135,
158137,
158138,
158169,
158170,
158173,
161886,
161892,
161909,
162382,
170469,
},
["Pulverización"] = {
158140,
174452,
174825,
},
["Barrido aplastante"] = {
158141,
158146,
175438,
222452,
357920,
},
["Chakram"] = {
158142,
158143,
166998,
375891,
375892,
375893,
375894,
},
["Chain - Infant Rylak"] = {
158145,
},
["Llave de control de motor de la Horda de Hierro"] = {
158147,
},
["Abanico de chakram"] = {
158149,
},
["Flagelo sangriento"] = {
158150,
162672,
254268,
292179,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["Intimidar"] = {
158158,
158189,
161595,
198557,
374346,
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Caleidoscopio"] = {
158160,
158161,
158163,
158167,
158178,
158179,
158180,
158181,
158182,
160038,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["Tímpanos quebrados"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Montar en partebestias"] = {
158184,
},
["Soltar suministros"] = {
158191,
387873,
},
["Colocar tótem"] = {
158194,
384889,
400932,
408697,
},
["Llevar cajón de suministros"] = {
158196,
},
["Llamar a mamá"] = {
158197,
184038,
194861,
255209,
257554,
},
["Ritual completado"] = {
158202,
173002,
213417,
235035,
298723,
332827,
},
["Disposición vengadora"] = {
158203,
},
["Suministros Lobo Gélido"] = {
158211,
},
["Polimorfia: vinculador de llamas"] = {
158214,
},
["Llamada de la montaña"] = {
158215,
158217,
},
["Send Event to Drek'Thar"] = {
158222,
},
["De lobos y guerreros"] = {
158228,
},
["Of Wolves and Warriors - Clean Up"] = {
158229,
},
["Bombas de racimo"] = {
158240,
158243,
158266,
213974,
},
["Lanzar bomba de racimo"] = {
158244,
158265,
166077,
166078,
172572,
},
["Sangre caliente"] = {
158246,
158247,
213049,
227683,
227684,
227685,
227686,
227687,
239304,
239305,
299992,
},
["Garrison - Guard - Hold Ready Pose"] = {
158248,
},
["Scene: Rocket Chicken Carries Cog"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["Comprobación de equipo"] = {
158251,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Sobrecarga de cristal"] = {
158255,
158262,
220006,
},
["Play Scene: End"] = {
158257,
},
["Equipar armadura"] = {
158258,
},
["Pequebominación"] = {
158261,
},
["Cobarde"] = {
158263,
},
["Equipado"] = {
158264,
},
["Aliento de golpe de luna"] = {
158267,
158268,
},
["Hechizo de montar"] = {
158269,
244993,
348125,
1232173,
1285449,
1285460,
1285717,
1285718,
},
["Camera Shake 1"] = {
158270,
},
["Bomba de racimo"] = {
158271,
158272,
158273,
160529,
163617,
166079,
166080,
177546,
244439,
244464,
246140,
246144,
246148,
246151,
246158,
248730,
268081,
268082,
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Consumir elemental"] = {
158276,
158288,
},
["Purificar alma"] = {
158278,
196166,
323436,
1266496,
1266617,
},
["Ambient Camera Shakes"] = {
158279,
},
["RP Theater - Prop - House"] = {
158281,
},
["Alma purificada"] = {
158282,
158520,
258121,
},
["Scene: Rocket Chicken Carries Carbonfrost Flamecore"] = {
158283,
},
["RP Theater - Prop - Tree"] = {
158284,
},
["Scene: Rocket Chicken Carries Condensed Geyser Gas"] = {
158289,
},
["test area trigger"] = {
158294,
},
["test area trigger effect"] = {
158295,
},
["test area trigger2"] = {
158296,
},
["Explosión intimidante"] = {
158302,
},
["Lanzamiento inverso de Montar en partebestias"] = {
158303,
},
["Ira protectora"] = {
158304,
214464,
},
["RP Theater - Chimney Smoke"] = {
158306,
},
["Ping Nearby Elekk"] = {
158308,
},
["RP Theater - Prop - Bush"] = {
158310,
},
["Fijación suicida"] = {
158311,
158422,
158427,
158451,
},
["RP Theater - Prop - Balcony"] = {
158312,
},
["rp theater - Make Prop Driver Emote - Talk"] = {
158313,
},
["rp theater - Make Prop Driver Emote - Exclaim"] = {
158314,
},
["Cacería oscura"] = {
158315,
201517,
201564,
201595,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["test area trigger3"] = {
158318,
},
["Cacería oscura: Ejecución"] = {
158321,
},
["Expiación helada"] = {
158324,
},
["Invocar a Owynn Graddock"] = {
158325,
158925,
},
["Engendrar atacantes"] = {
158326,
158327,
158672,
158673,
180521,
180522,
},
["Invocar a Orlana Cejafuerte"] = {
158328,
158926,
},
["Lumber Collected"] = {
158329,
},
["Granada de desorientación"] = {
158330,
158470,
158471,
},
["Explosión deflagradora"] = {
158335,
159293,
159295,
173228,
175635,
219463,
219852,
220013,
249447,
396078,
},
["Disparo eléctrico"] = {
158338,
178442,
298669,
298671,
},
["Cartuchos de postas"] = {
158339,
},
["Alma enloquecida"] = {
158344,
},
["Escudos abajo"] = {
158345,
},
["Summon Wave Event 001"] = {
158346,
},
["Lumberjack Test Phase Terrain Aura"] = {
158347,
},
["Wave Event Interaction Aura"] = {
158348,
},
["Cuernos espinosos"] = {
158349,
},
["Musgo trepador 2"] = {
158351,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Explosivo de hierro"] = {
158353,
163496,
163497,
170514,
},
["Summon Wave Event - Rylak Rider Boss"] = {
158354,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Soltar cuerno"] = {
158361,
},
["Equipar lanzador de lava"] = {
158363,
},
["Invocar ánima"] = {
158368,
198276,
198278,
198279,
1245796,
1270080,
},
["Nube de gas"] = {
158369,
238443,
238445,
241804,
},
["Cuerno de caza Señor del Trueno"] = {
158370,
},
["Temporal Dispell"] = {
158379,
},
["Desaparición de batería pulsante"] = {
158383,
158384,
},
["Cadenas de la Horda de Hierro"] = {
158388,
158393,
},
["Iron Binding Summon"] = {
158389,
158391,
},
["Iron Binding Instakill"] = {
158390,
},
["Iron Binding Visual"] = {
158394,
158399,
158400,
},
["Teletransporte a puerta de las Sombras"] = {
158396,
},
["Garrison - Guard - Hold Ready Pose - Bow"] = {
158401,
},
["Puerta de las Sombras cerrada"] = {
158403,
},
["Lanzas Negras"] = {
158404,
},
["Client Scene Teleport"] = {
158406,
178093,
},
["Summon Rylak Wave 001"] = {
158426,
},
["Desaparición de nube de gas"] = {
158428,
},
["Desaparición de espíritu resucitado"] = {
158430,
},
["Temporal Distortion 2"] = {
158432,
},
["Radiancia solar"] = {
158433,
222399,
222402,
222405,
},
["Zona solar"] = {
158438,
158439,
158440,
158441,
160281,
160935,
163330,
},
["Explosión cristalina"] = {
158443,
158444,
243689,
243690,
432364,
},
["Attack Unit"] = {
158446,
},
["Último de la manada"] = {
158456,
},
["Desesperación sobrecogedora"] = {
158458,
158460,
343916,
},
["Void Horror Cosmetic"] = {
158462,
},
["Invocar rylak Señor del Trueno"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["Ceguera temporal"] = {
158472,
},
["Diálogo de actor"] = {
158473,
162803,
169873,
},
["Sombrero de safari salvaje"] = {
158474,
},
["Aura de seguimiento"] = {
158475,
159130,
213409,
299179,
300096,
311285,
331513,
353283,
414784,
},
["Eliminar Aura de seguimiento"] = {
158479,
},
["Tormenta de viento localizada"] = {
158480,
158481,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
181993,
},
["Dispositivo de celebración"] = {
158483,
},
["Patata caliente goblin"] = {
158484,
158494,
},
["Vórtice espiral"] = {
158485,
158488,
160435,
160436,
},
["Sombrero de safari"] = {
158486,
},
["Patata caliente goblin fallida"] = {
158489,
158510,
},
["Competición de culturismo goblin"] = {
158490,
},
["Culturista goblin"] = {
158491,
},
["Machaque elástico"] = {
158493,
158499,
158813,
},
["Trampa para libélulas"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["Desvanecimiento de espíritu"] = {
158514,
1284151,
},
["Pelota de playa de cuero"] = {
158515,
},
["Ritual de sombras"] = {
158516,
158517,
158518,
158522,
158524,
164683,
269067,
269076,
269078,
269079,
269081,
},
["Tajo doble"] = {
158521,
164218,
167198,
299742,
},
["Vertical Tree Chop"] = {
158523,
},
["Sorpresa de oso polar"] = {
158525,
158526,
158527,
158529,
158604,
},
["Derrota tóxica"] = {
158528,
158531,
158532,
},
["Emboscar libélula"] = {
158533,
158545,
},
["Fisión fétida"] = {
158534,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["Charco tóxico"] = {
158537,
191856,
191858,
250585,
263922,
263927,
300867,
320072,
345407,
1285495,
1286082,
1286084,
1286086,
},
["The Totems that Bind - Accept"] = {
158538,
},
["Mind Controller (Visual)"] = {
158539,
},
["Dentellada polar"] = {
158541,
},
["Garrison - Attack - Leadership (Reinforcements) Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["Ola de choque devastadora"] = {
158547,
223155,
336137,
},
["Encerrado en las Sombras"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["Pelota de playa de cuero vers. 2"] = {
158555,
},
["Pelota de playa de cuero vers. 3"] = {
158562,
},
["Garrison Lumberjack Test - Carrying Lumber"] = {
158568,
},
["Cosmetic: Arcane Siphon"] = {
158569,
},
["Garrison - Attack - Enemies Killed - Remove Power Bar"] = {
158577,
},
["Controlador mental"] = {
158581,
},
["Vincular elemental de magma"] = {
158586,
},
["Luz radiante"] = {
158589,
158611,
158612,
167167,
168967,
168968,
185003,
185013,
278365,
449026,
449027,
449042,
449073,
449215,
449498,
449528,
449570,
449684,
449686,
449720,
449722,
451096,
453862,
453864,
465366,
471458,
1246136,
1246137,
1246138,
1263762,
1267096,
1267097,
1267110,
},
["Descarga de relámpagos Arcana"] = {
158592,
},
["Dominator Blast Timing Aura"] = {
158598,
},
["Desplegar torreta"] = {
158599,
159585,
},
["Explosión dominadora"] = {
158601,
158602,
},
["Marca de caos"] = {
158605,
158609,
164161,
},
["Ataque eléctrico"] = {
158606,
171176,
},
["Test - Larry's Prod"] = {
158613,
},
["Grillete"] = {
158619,
374638,
374655,
388523,
389080,
},
["End Intermission"] = {
158622,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["Test Garrison - Strike (Pierce Anim)"] = {
158629,
},
["Timber! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["Orbes de caos"] = {
158639,
160447,
178415,
},
["Dominator Turret Death Visual"] = {
158640,
},
["Sol amarillo"] = {
158642,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["Montar en cadena de carga"] = {
158646,
},
["Disipación Arcana"] = {
158647,
1236627,
},
["Orbe de Caos"] = {
158648,
},
["Liberar las llamas"] = {
158653,
},
["Elemental esclavo"] = {
158654,
},
["Hinchazón de ácido"] = {
158655,
},
["No preparado"] = {
158656,
},
["Arma arrojada"] = {
158661,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["Lanza de líder de guerra"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Invocar guardián rata"] = {
158670,
},
["Estrella marina parásita"] = {
158671,
},
["Summon Rat Guardian 02"] = {
158674,
},
["Multiple Spells - Rat Guardians"] = {
158675,
},
["Preludio"] = {
158676,
},
["Garrison - Attack - Stage 2 - Enemies Killed (Send Event)"] = {
158677,
},
["Añadir enemigo asesinado"] = {
158678,
},
["Recomenzar"] = {
158679,
235742,
261064,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Olas de llamas"] = {
158685,
158697,
158700,
159104,
159460,
421954,
421961,
421969,
424918,
},
["Invocar guardián lobo"] = {
158687,
},
["Multiple Spells - Wolf Guardians"] = {
158688,
},
["Feromonas de pez"] = {
158693,
},
["Entidad en colapso"] = {
158703,
158705,
},
["Zona de las Sombras"] = {
158704,
158711,
158848,
158852,
183161,
183162,
183762,
190818,
},
["Tierra protectora"] = {
158706,
158707,
},
["Summon Spirit 001"] = {
158715,
},
["Encantador de Draenor"] = {
158717,
},
["Invocar figurillas de las Sombras"] = {
158719,
158854,
},
["Lanzar antorcha (granada)"] = {
158720,
},
["End Ship Phase"] = {
158724,
},
["En un barco"] = {
158726,
246946,
246948,
247247,
276918,
},
["Invocar figurilla de las Sombras"] = {
158728,
158853,
},
["Destrucción de acorator"] = {
158730,
178845,
178853,
},
["Aura de Corrupción de sangre"] = {
158731,
},
["Temporal Disturbance is Near"] = {
158736,
},
["Herrero de Draenor"] = {
158738,
},
["Ingeniero de Draenor"] = {
158740,
},
["Primeros auxilios de Draenor"] = {
158742,
},
["Pesca de Draenor"] = {
158744,
271664,
271665,
},
["Herborista de Draenor"] = {
158746,
},
["Escriba de Draenor"] = {
158749,
},
["Joyero de Draenor"] = {
158751,
},
["Peletería de Draenor"] = {
158753,
169925,
264588,
264589,
},
["Minero de Draenor"] = {
158755,
},
["Desollador de Draenor"] = {
158757,
},
["Sastre de Draenor"] = {
158759,
},
["Arqueología de Draenor"] = {
158763,
},
["Cocinero de Draenor"] = {
158766,
},
["Iniciar tesoro congelado"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["Seguidor: Imagen del archimago Vargoth"] = {
158791,
},
["Obsequio de Gul'dan"] = {
158799,
},
["Alma segada"] = {
158800,
158974,
},
["Piel venenosa"] = {
158806,
158808,
1295095,
1295096,
},
["Descarga fantasma"] = {
158809,
176696,
177287,
},
["Wolf Shled: Rope to Left Side"] = {
158814,
},
["Wolf Shled: Rope to Right Side"] = {
158815,
},
["Summon Spirit 000"] = {
158817,
},
["Invocar a Qiana"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["Piedra de hogar resplandeciente"] = {
158825,
171258,
171259,
171324,
171325,
171326,
},
["Ice Block Start Visual"] = {
158826,
},
["Ping Ner'zhul"] = {
158829,
},
["Oscuridad interior"] = {
158830,
158844,
158845,
158846,
},
["Wizard Ping Velen"] = {
158832,
},
["Wizard Ping Ner'zhul"] = {
158833,
},
["Summon Wizards Duel Target"] = {
158835,
},
["Warm Up Frostfire Finale Scenario"] = {
158837,
},
["Grilletes Sagrados"] = {
158838,
422244,
},
["Rainstorm"] = {
158839,
161112,
},
["Haz de Ner'zhul"] = {
158840,
},
["Haz de Velen"] = {
158841,
},
["Shamanstone Visual Effect"] = {
158842,
},
["Garrison Event"] = {
158843,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
158847,
159198,
364316,
},
["Owynn Visual/Pause Aura"] = {
158858,
},
["Hacia el frente"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
},
["Aliento de golpe crítico"] = {
158877,
158880,
158892,
158907,
},
["Aliento de celeridad"] = {
158878,
158893,
158895,
158908,
},
["Aliento de maestría"] = {
158879,
158894,
158909,
158910,
},
["Aliento de versatilidad"] = {
158881,
158896,
158911,
},
["Ofrenda de golpe crítico"] = {
158884,
158887,
158899,
158914,
},
["Ofrenda de celeridad"] = {
158885,
158900,
158902,
158915,
},
["Ofrenda de maestría"] = {
158886,
158901,
158916,
158917,
},
["Destruir parrilla"] = {
158888,
},
["Ofrenda de versatilidad"] = {
158889,
158903,
158918,
},
["Invocar a Nisha"] = {
158921,
258266,
309503,
},
["Force Demon Creator to Ride Haratha"] = {
158922,
},
["Invocar a Manduil"] = {
158930,
},
["Invocar a Elandra"] = {
158932,
},
["Invocar cristal"] = {
158933,
165618,
},
["Yuxtaposición temporal"] = {
158935,
176849,
},
["Invocar a Kaelynara"] = {
158937,
},
["Veneno Golpemortal"] = {
158939,
158940,
176072,
243120,
243121,
},
["Orlana Casting Visual"] = {
158941,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["Otorgar logro"] = {
158945,
},
["¡No hay beneficio para ti!"] = {
158946,
},
["Entropía"] = {
158947,
165103,
165116,
296895,
296898,
296902,
296903,
296904,
296905,
312934,
314345,
314349,
423393,
457456,
457465,
1261684,
},
["El duelo de beber de Temulento"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["Fisura abisal"] = {
158952,
158978,
},
["Asombro de los Ancestros"] = {
158956,
159053,
},
["Hacer cola para Aldea Verdemar"] = {
158957,
},
["Hacer cola para Unga Ingoo"] = {
158958,
},
["Hacer cola para Cripta de los Reyes Olvidados"] = {
158959,
},
["Hacer cola para Arena de la Aniquilación"] = {
158960,
},
["Hacer cola para Cervezas y Truenos"] = {
158961,
},
["Hacer cola para Asalto a Zan'vess"] = {
158962,
442479,
442480,
},
["Hacer cola para Festival de la Cerveza Lunar"] = {
158963,
},
["Hacer cola para Caída de Theramore"] = {
158964,
},
["Hacer cola para Una Daga en la Oscuridad"] = {
158965,
442470,
442472,
},
["Hacer cola para Batalla en Alta Mar"] = {
158966,
442475,
442476,
},
["Hacer cola para Desembarco del León"] = {
158967,
},
["Hacer cola para Punto de Dominio"] = {
158968,
},
["Hacer cola para Templanza"] = {
158969,
442473,
442474,
},
["Hacer cola para Sangre en la Nieve"] = {
158970,
},
["Hacer cola para Corazón Oscuro de Pandaria"] = {
158971,
},
["Hacer cola para Los Secretos de Sima Ígnea"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["Ráfaga de sombra vil"] = {
158977,
183598,
183634,
183795,
183817,
189430,
219143,
219145,
229060,
},
["Pose de arte de caja"] = {
158979,
},
["Invocar a Borgal Puñofatal"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["Mordisco corrosivo"] = {
158982,
205113,
205114,
432549,
},
["Dark Portal: Run In"] = {
158983,
},
["Dark Portal: Run Through"] = {
158984,
},
["Dark Portal: Run Away"] = {
158985,
},
["[DND] Warlord Zaela Dread Eye Visual"] = {
158990,
},
["To Capture Gul'dan: Quest Complete - Play Scene"] = {
158991,
},
["Rechazo de pilar de fuego"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
164512,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["Carga rodante"] = {
158997,
158998,
167508,
167510,
328859,
328860,
},
["Kill Credit 002"] = {
159003,
},
["Acometida rabiosa"] = {
159009,
},
["Caleidoscopio B"] = {
159010,
159011,
159012,
159013,
159014,
},
["Taking Aim"] = {
159016,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["Escudo de negación"] = {
159026,
},
["Cuchilla de cólera"] = {
159035,
},
["Lanzar múltiples hechizos"] = {
159038,
159039,
},
["Posición de Bwu'ja"] = {
159042,
},
["Hacer cola para Batalla en Alta Mar heroico"] = {
159047,
442477,
442478,
},
["Hacer cola para Corazón Oscuro de Pandaria heroico"] = {
159048,
},
["Hacer cola para Los Secretos de Sima Ígnea heroico"] = {
159049,
},
["Hacer cola para Sangre en la Nieve heroico"] = {
159050,
},
["Hacer cola para Cervezas y Truenos heroico"] = {
159051,
},
["Hacer cola para Cripta de los Reyes Olvidados heroico"] = {
159052,
},
["Cinturón de herramientas"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["Bwu'ja"] = {
159060,
},
["Parra enredadora"] = {
159061,
159064,
169610,
169611,
169617,
},
["Fragmentos de fuego"] = {
159062,
159065,
},
["Summon Shadow Hunter Bwu'ja (Seeking The Truth)"] = {
159067,
},
["Trocitos de pellejo de bestia bruto"] = {
159069,
},
["Kargath Trigger"] = {
159070,
159073,
},
["Garrison - Event - Clear Random Event Worldstates"] = {
159071,
},
["Cosmetic Corrutped Growth"] = {
159072,
},
["Campo de arañas"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["Disparar a recolector"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["Cartuchos incendiarios"] = {
159090,
256201,
},
["Cartuchos de mortero"] = {
159092,
},
["Cartuchos de napalm"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
165942,
167079,
180047,
425743,
427101,
468738,
},
["Disparo de napalm"] = {
159097,
159316,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["Alucinando"] = {
159102,
159109,
163592,
164694,
182791,
},
["Fragmentos resonantes"] = {
159106,
159108,
163696,
163699,
},
["Lomácido"] = {
159118,
},
["Charco de lomácido"] = {
159119,
159121,
159686,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Summon Bwu'ja (The Shadow Gate)"] = {
159122,
},
["Grito"] = {
159124,
463987,
463989,
463991,
},
["Escena de la jaula del este"] = {
159126,
},
["Escena de la jaula del sur"] = {
159127,
},
["Invocar a Bwu'ja"] = {
159132,
159143,
243356,
243615,
251185,
},
["Explosión de artillería"] = {
159135,
168338,
178665,
178666,
180080,
180082,
185649,
185658,
188886,
188896,
188898,
},
["Machaque de hacha"] = {
159137,
},
["Giro de las Sombras"] = {
159145,
},
["Void Idle Cosmetic 01"] = {
159146,
},
["Mochila cohete"] = {
159147,
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Garrison - Event - Roll Random Event, Stage 1"] = {
159149,
},
["Garrison - Event - Roll Random Event, Stage 3"] = {
159150,
},
["Machaque de hacha de Rexxar"] = {
159152,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["Ciclón Arcano"] = {
159157,
159162,
159163,
161335,
162343,
167003,
167004,
167005,
},
["Phase Transition Safe Fall"] = {
159160,
161359,
},
["Rylak ensangrentado"] = {
159161,
},
["Maestría: Tenacidad primigenia"] = {
159164,
},
["Desactivar explosivos"] = {
159168,
159174,
},
["Musgo trepador"] = {
159169,
163590,
164125,
164637,
165494,
165495,
173229,
173272,
173274,
},
["¡La cena!"] = {
159170,
},
["Masticar"] = {
159175,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["Heridas abiertas"] = {
159178,
174125,
188400,
210666,
210670,
},
["Invocar rylak herido"] = {
159185,
},
["Alimentar proles"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["Remendejo"] = {
159190,
},
["Summon Rexxar Summon 001"] = {
159191,
},
["Khadgar Transform"] = {
159196,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Agarrar alma"] = {
159201,
258113,
258119,
319298,
1290604,
1290609,
1290610,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["Camorra monstruosa"] = {
159213,
160135,
174838,
177815,
},
["Tormenta solar"] = {
159215,
159216,
159218,
159221,
159226,
},
["Aliento necrótico"] = {
159219,
159220,
288376,
324787,
324788,
324816,
329332,
329333,
333488,
333489,
333493,
334674,
337047,
337073,
337074,
337108,
342137,
342149,
342152,
342154,
342163,
382712,
382720,
382805,
383107,
},
["Emotexto de Lanzar bombas de escoria"] = {
159223,
},
["Eliminar Escudo de negación"] = {
159229,
},
["Osa Mayor"] = {
159233,
},
["Marca de Señor del Trueno"] = {
159234,
159235,
159243,
},
["Marca de los Mano Destrozada"] = {
159236,
159239,
},
["Portal de remolino de las Sombras"] = {
159237,
},
["Sangrado destrozado"] = {
159238,
},
["Posición de defensor"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Mirror Image Spawn"] = {
159246,
159247,
},
["Champiñón rejuvenecedor"] = {
159253,
177820,
},
["Pincho de Ganahma"] = {
159254,
166322,
},
["Runa de los rompeviles"] = {
159255,
159279,
},
["Cuerno de Kairozdormu"] = {
159256,
159281,
},
["Dark Portal: Gul'dan's Freedom"] = {
159260,
},
["Ping Kargath"] = {
159261,
170228,
},
["Remolino de hoja de hielo"] = {
159262,
},
["Divine Star area trigger test"] = {
159263,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["Machaque ártico"] = {
159266,
},
["Invocar a familiar"] = {
159268,
159269,
159270,
159271,
159272,
159273,
159274,
159275,
263773,
},
["Corrupción Hondaescarcha"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["Speak with Ariok Credit"] = {
159278,
},
["Champiñón viviente"] = {
159280,
160022,
},
["Descongelación"] = {
159284,
159346,
159349,
},
["Descongelar"] = {
159285,
159347,
159348,
275810,
422617,
422632,
},
["Esporas vivas"] = {
159291,
159463,
324824,
},
["Esporas rejuvenecedoras"] = {
159292,
159426,
},
["Minisobras"] = {
159296,
},
["Medidor de champiñón"] = {
159299,
},
["Llenar medidor de champiñón"] = {
159300,
},
["Exprimiendo"] = {
159303,
159305,
159306,
159614,
161549,
161550,
161551,
161554,
161557,
162225,
162226,
162235,
162237,
162240,
271831,
292794,
343833,
1231426,
1266800,
},
["Summon Great Rylak Finale"] = {
159312,
},
["Separarse de recolector"] = {
159321,
},
["Explosión escalofriante"] = {
159322,
337049,
337053,
371976,
},
["Qiana/Olin Credit"] = {
159324,
},
["Marchitándose"] = {
159327,
160399,
163113,
163122,
163124,
340363,
361498,
368081,
373753,
374961,
375687,
396102,
397192,
413712,
},
["Incendiary Cancel"] = {
159331,
},
["Rexxar lanza goblin"] = {
159351,
},
["Hacha Cantoescarcha ligada al hielo"] = {
159354,
},
["Alerta de Munición inestable"] = {
159355,
},
["Llamas de forja"] = {
159364,
159368,
338157,
358728,
359033,
},
["Dialog Trigger"] = {
159369,
},
["Muerte de Urukag"] = {
159371,
},
["Combate sostenido"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["Bomba de la Horda de Hierro"] = {
159386,
168404,
168406,
},
["Combate avanzado"] = {
159388,
},
["Control"] = {
159389,
166313,
294354,
395466,
395482,
1257999,
},
["Tiempos de reutilización"] = {
159390,
166314,
},
["Deshacer"] = {
159397,
159398,
159399,
159400,
171165,
296823,
364525,
364582,
364583,
421368,
428623,
428625,
428631,
429655,
456571,
1252047,
1252054,
1252130,
},
["Carga suplex entorpecedora"] = {
159402,
159406,
},
["Invocar a Ariok"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["Rompecombos: Explosión de chi"] = {
159407,
},
["Cerveza magulladora"] = {
159410,
159412,
159413,
159414,
},
["Cesta de frutas"] = {
159411,
},
["Cesta draenei"] = {
159420,
},
["Abandon Vehicle"] = {
159424,
161563,
165117,
},
["Embozo de Gul'dan"] = {
159435,
164322,
},
["Invocar chamán sangrante"] = {
159440,
},
["Atacando altar"] = {
159446,
},
["Comprobar ritualista sangrienta"] = {
159447,
},
["Arrastrar cadáver"] = {
159451,
},
["Sack of Draenor Herbs (TEMP)"] = {
159466,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Ability Timings"] = {
159472,
159512,
159516,
159524,
159529,
159554,
159576,
159590,
159595,
159601,
159694,
159711,
159716,
159719,
159725,
159726,
159779,
159798,
159801,
159917,
159940,
159945,
159950,
159971,
159977,
159983,
159999,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune)"] = {
159474,
188885,
193048,
193842,
},
["Fragmento de corazón corrupto"] = {
159477,
159478,
},
["Tajo temerario"] = {
159483,
163750,
163751,
163752,
166377,
166378,
166379,
166380,
184822,
239855,
},
["Chamanismo"] = {
159488,
193876,
},
["Hongo mental"] = {
159489,
159499,
159500,
159501,
159570,
160136,
160179,
163138,
163140,
171862,
},
["Bridge Credit"] = {
159491,
},
["Shattered Hand: Run to Cave"] = {
159506,
},
["Shadowmoon: Run to Quarry"] = {
159507,
},
["Blackrock: Run to Tank"] = {
159508,
},
["Grommash: Corre al barco"] = {
159509,
},
["Movimiento de rodillo"] = {
159511,
},
["Relámpago del Vacío"] = {
159514,
159695,
159696,
159698,
160717,
1250600,
},
["Asalto acelerado"] = {
159515,
},
["¡Piroexplosión!"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["Horror de otro mundo"] = {
159532,
},
["Invocar lobo fantasma"] = {
159533,
},
["Ofrenda de Yu'lon"] = {
159534,
232879,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Retirar espíritu"] = {
159553,
},
["Nube de muerte de Cerus"] = {
159555,
},
["Tocar cuerno de Rexxar"] = {
159559,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["Invocar mercader goblin"] = {
159563,
159564,
159565,
159566,
},
["Llamada de Rexxar"] = {
159574,
},
["Invocar a Haratha"] = {
159577,
},
["Retirar a Haratha"] = {
159578,
},
["Zanahoria chiflada"] = {
159581,
},
["Resource Cost"] = {
159591,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["Corral de Nagrand"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["Toad Juice"] = {
159619,
},
["Seguidor: Mulverick"] = {
159622,
},
["Apetito insaciable"] = {
159631,
159632,
159700,
258876,
299489,
299490,
299492,
299494,
327823,
353699,
353720,
353729,
361741,
364752,
372441,
1238799,
1238801,
1265629,
1269561,
1269568,
1269593,
1269625,
},
["Summon Rexxar Final Snip Scene"] = {
159633,
},
["Cazador de la manada"] = {
159639,
159641,
286001,
286007,
},
["Invisible Creature"] = {
159645,
},
["Volver a la paz"] = {
159654,
159737,
},
["Cajón de comida de Brotóculus"] = {
159664,
},
["Arm Prisoner Scene"] = {
159668,
161978,
},
["Marca de Grito de Guerra"] = {
159671,
159675,
159682,
},
["Marca de Lobo Gélido"] = {
159672,
159676,
159683,
},
["Marca de Sombraluna"] = {
159673,
159678,
159684,
},
["Marca de los Roca Negra"] = {
159674,
159679,
159685,
},
["Arm Prisoner Credit"] = {
159699,
},
["Fire Pillar Target Selector"] = {
159705,
159712,
},
["Pilar de fuego activado"] = {
159706,
},
["Fire Pillar Killed"] = {
159717,
},
["¡Los cachorros son libres!"] = {
159718,
161651,
},
["Escamas de piedra"] = {
159733,
},
["Desinvocar lobo fantasma"] = {
159745,
},
["Olas explosivas"] = {
159749,
159750,
159751,
159752,
159755,
159757,
159760,
221235,
221236,
221240,
221241,
221242,
249403,
249404,
249406,
249407,
249408,
1266048,
1266065,
1266067,
},
["Salva de fragmentos"] = {
159769,
159775,
159921,
160087,
160088,
160228,
},
["Embate de hostigador"] = {
159770,
},
["Bazwix Phase Aura"] = {
159771,
},
["Aura de torrente del Vacío"] = {
159774,
},
["Velocidad de hostigador"] = {
159780,
},
["Furia de hierro"] = {
159782,
},
["Escudo de león"] = {
159783,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["Piel de arrabio"] = {
159786,
159788,
160124,
194315,
},
["Ratas sucias aceptadas"] = {
159789,
},
["Hacha de tormenta"] = {
159790,
434603,
434609,
434610,
},
["Espíritu de Asha"] = {
159800,
},
["Spawn - Spirit of Asha"] = {
159806,
},
["Marcha de Hierro"] = {
159847,
159857,
},
["Ayuda de los Lobo Gélido"] = {
159890,
159891,
159994,
},
["Senda de los Machacasangre"] = {
159895,
},
["Senda de la Proa de Hierro"] = {
159896,
},
["Senda de los Vigilantes"] = {
159897,
},
["Senda de los cielos"] = {
159898,
},
["Camino de la Luna creciente"] = {
159899,
},
["Senda de la Vía Oscura"] = {
159900,
},
["Senda Verdeante"] = {
159901,
},
["Senda de la Montaña Ardiente"] = {
159902,
},
["Aluvión de Escarcha"] = {
159904,
327325,
327326,
327338,
},
["Campaña del señor de la guerra"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Ataque de La Marcha de Hierro"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["Mordisco mortal"] = {
159936,
362413,
},
["Fauceácida"] = {
159939,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Ring of Fire Scene"] = {
159942,
},
["Guía de Asha"] = {
159943,
},
["Defensa de La Marcha de Hierro"] = {
159944,
},
["Lanzamiento de cadena"] = {
159947,
159948,
159995,
160061,
160062,
},
["Disparo de La Marcha de Hierro"] = {
159949,
168699,
},
["Polvo de vida"] = {
159956,
},
["Pisotón sacudetierra"] = {
159958,
198073,
209895,
216430,
},
["Mapa del tesoro: Cresta Fuego Glacial"] = {
159960,
},
["Estandarte de guerra de La Marcha de Hierro"] = {
159962,
},
["Destino de La Marcha de Hierro"] = {
159963,
},
["Fire w/ Smoke"] = {
159965,
},
["Bomba de La Marcha de Hierro"] = {
159967,
},
["Bomba de fuego vil"] = {
159968,
159969,
159980,
168191,
168192,
168198,
168199,
170091,
170092,
170095,
170834,
170835,
170836,
170837,
173210,
173211,
173212,
174878,
174879,
174880,
180869,
180870,
180871,
190643,
190644,
190650,
190654,
190656,
190658,
190659,
190661,
190662,
190663,
190665,
190666,
190667,
},
["Comecarnes"] = {
159972,
159973,
173245,
},
["Arma Muerdepiedras"] = {
159974,
},
["Elección entre armería/torre de magos"] = {
159975,
160028,
176503,
176587,
},
["Calabaza preciada"] = {
159978,
},
["Calabaza influenciada por el Vacío"] = {
159979,
},
["Avanzada de la armería"] = {
159984,
159985,
160026,
160027,
176505,
176506,
176589,
176590,
180992,
180995,
},
["Avanzada de la torre de magos"] = {
159986,
159987,
160024,
160025,
176508,
176509,
176591,
176592,
180993,
180994,
},
["Proyección magnarónica"] = {
159989,
},
["Lightning Beam - The Great Rylak"] = {
159991,
},
["Ring of Fire Credit"] = {
159993,
},
["Esporas infestadoras"] = {
159996,
163242,
},
["Ed Piper's Base Raid heal"] = {
159998,
},
["Antorcha de La Marcha de Hierro"] = {
160000,
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["Arma marcada con fuego"] = {
160009,
160010,
},
["Reflejos ágiles"] = {
160011,
358874,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["Mordedura sanguinolenta"] = {
160018,
234669,
242114,
},
["Invocar champiñón rejuvenecedor"] = {
160021,
},
["Resucitando"] = {
160029,
161642,
256158,
},
["Resurrección en curso"] = {
160030,
160031,
160032,
160033,
391110,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["Agilidad primigenia"] = {
160044,
},
["Armadura de piedra"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["Lobo de guerra de La Marcha de Hierro"] = {
160055,
},
["Olfateando enemigos"] = {
160056,
},
["Mordedura de lobo"] = {
160059,
},
["Picadura mortal"] = {
160060,
},
["Caparazón sólido"] = {
160063,
},
["Disparo de esporas"] = {
160064,
160180,
160254,
173241,
173244,
178696,
178697,
178698,
},
["Mina terrestre de La Marcha de Hierro"] = {
160071,
},
["Lanza trituradora"] = {
160079,
},
["Detectando vida"] = {
160081,
},
["Rayo de Vacío"] = {
160082,
170898,
170900,
170902,
170904,
170910,
468720,
473728,
1213649,
1214595,
1249001,
1249003,
},
["Seguidor: Acechagronns Rokash"] = {
160086,
},
["Flores cogidas"] = {
160091,
},
["Flores misteriosas"] = {
160093,
},
["Rastreador de sigilador"] = {
160094,
},
["Lanzar bola de cañón"] = {
160095,
},
["Seguidor: Lokra"] = {
160096,
},
["Ataque apaleador"] = {
160102,
258155,
},
["Estatua de ogro"] = {
160105,
},
["Combat Elekk"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["Caparazón de madre de linaje"] = {
160110,
},
["Rueda voraz"] = {
160113,
160114,
160116,
160125,
160126,
},
["Take the Hill Credit"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["Gradas de la arena"] = {
160118,
},
["Aliento mustio"] = {
160119,
},
["Llamarada de forja"] = {
160120,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["Embuche necesita huesos: arroja huesos a la olla de cocina"] = {
160122,
},
["Test Grow"] = {
160123,
},
["Stamping Presses Animation Trigger"] = {
160127,
},
["Timber! (JP3)"] = {
160130,
},
["Invocar leñador de la Alianza"] = {
160134,
167902,
167969,
168201,
170207,
170500,
},
["Cosmetic - Cower - Recast when out of Combat - MRN"] = {
160139,
},
["Grímpola de La Marcha de Hierro"] = {
160145,
},
["Visual de trituradora"] = {
160146,
},
["Invocar trituradora"] = {
160148,
165933,
165945,
178184,
265179,
265293,
287898,
470825,
},
["Distorsión electrostática"] = {
160151,
160152,
173000,
173015,
},
["Cohetes alocados"] = {
160153,
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Ride Vehicle - Infinite Range"] = {
160159,
},
["Maraad Cosmetic Weapon"] = {
160160,
},
["Tótem de terremoto"] = {
160161,
188523,
204036,
220178,
223964,
},
["Bilis de cristal"] = {
160163,
},
["Aliento cristalino"] = {
160164,
},
["Atraer moco"] = {
160171,
160175,
160176,
},
["Llamar al enjambre"] = {
160172,
160173,
316021,
316022,
316023,
316024,
1296473,
1310082,
1310083,
},
["Puerta explosiva"] = {
160174,
},
["Invocar equipo de mortero enano"] = {
160178,
},
["Misil"] = {
160183,
166803,
167244,
287852,
328004,
328758,
331359,
336101,
427840,
1245360,
1325530,
1325541,
},
["Explosión secundaria"] = {
160185,
},
["Invocar mortero enano"] = {
160186,
},
["Armadura de poder"] = {
160188,
},
["Control manual"] = {
160189,
},
["Tanque Telaari"] = {
160192,
},
["Portal Ley"] = {
160196,
171600,
171602,
181914,
181915,
181917,
181918,
185334,
185335,
198818,
199798,
223820,
223821,
},
["Mines After"] = {
160202,
160270,
},
["Set Self to All Phases"] = {
160207,
},
["Vórtice Ley"] = {
160212,
},
["Keg Pack Cosmetic"] = {
160213,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["Invocar oteador Rangari"] = {
160217,
160220,
},
["Tajo de veneno"] = {
160219,
432142,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Golpes de sangre"] = {
160222,
},
["Activador de Golpes de sangre"] = {
160223,
},
["Explosión de artefacto"] = {
160224,
365847,
},
["Carrerilla Ley"] = {
160230,
160234,
},
["Tiempo de reutilización de demoledor de Wor'var"] = {
160232,
},
["Tiempo de reutilización de tanque Telaari"] = {
160238,
},
["Máquina de asedio Telaari"] = {
160240,
},
["Demoledor de Wor'var"] = {
160241,
},
["Lluvia de muerte"] = {
160242,
160283,
177293,
280116,
280117,
456338,
456340,
456342,
},
["Bomb Pack Cosmetic"] = {
160249,
},
["Desplazamiento ocular"] = {
160252,
160258,
},
["Vara de fuego Roca Negra"] = {
160253,
168913,
},
["Carga de sangre"] = {
160257,
256144,
292344,
},
["Poder Ley"] = {
160267,
},
["Carga ácida"] = {
160271,
160272,
160273,
160280,
},
["Lluvia solar"] = {
160274,
160275,
313136,
313137,
313139,
},
["Ner'zhul Event 2"] = {
160276,
},
["Detonación solar"] = {
160282,
160288,
160303,
314721,
314722,
},
["Revestimiento de mercurio"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["Ola de choque congelada"] = {
160290,
},
["Revestimiento de hierro congelado"] = {
160291,
},
["Estela de ácido"] = {
160293,
160294,
160295,
174938,
174958,
},
["Hojas heladas"] = {
160296,
},
["Lanzar ataque de artillería"] = {
160297,
160300,
162333,
163637,
163638,
},
["Ataque de artillería"] = {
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
["Cosmetic Shaz'gul Void Portal"] = {
160301,
160302,
},
["Shaz'gul Void Portal Summon - Reaver"] = {
160304,
},
["Shaz'gul Void Portal Summon - Voidaxe"] = {
160307,
},
["Shaz'gul Void Portal Summon - Ritualist"] = {
160308,
},
["Un tratado sobre minería en Draenor"] = {
160315,
},
["Compendio de las hierbas de Draenor"] = {
160319,
},
["Guía de desuello en Draenor"] = {
160321,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["Garras venenosas"] = {
160323,
160325,
169657,
169658,
172734,
177141,
219523,
255754,
260018,
465882,
},
["Replicar"] = {
160324,
160341,
178406,
178407,
},
["Guía de pesca en Draenor"] = {
160326,
},
["Fishing Guide to Draenor - test"] = {
160327,
},
["Primeros auxilios en Draenor"] = {
160329,
},
["Golpear al prisionero"] = {
160330,
},
["Cosecha"] = {
160333,
213393,
252179,
252180,
298985,
334828,
334855,
334857,
},
["Vórtice Arcano"] = {
160338,
163321,
172638,
172639,
221284,
400576,
400577,
1254342,
},
["Salto de céfiro"] = {
160344,
},
["Carga tóxica"] = {
160345,
252284,
},
["Charco de veneno"] = {
160347,
1222484,
1316768,
},
["Esquivar un tren en marcha"] = {
160350,
},
["Summon Rune Visual"] = {
160351,
},
["Amanita candente"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["Introducción a la cocina en Draenor"] = {
160360,
},
["Lactarius elevador"] = {
160361,
160362,
},
["Mordisco en la cara"] = {
160364,
},
["Derrumbe petrificado"] = {
160365,
},
["Invocar mago de guerra"] = {
160366,
},
["Pulso con impacto"] = {
160367,
178418,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["Robo de vitalidad"] = {
160372,
},
["Susurros enloquecedores"] = {
160378,
222046,
222050,
222052,
304774,
305408,
305409,
},
["Arma nuclear invisible"] = {
160380,
165472,
272522,
330936,
},
["Escarcha cinérea"] = {
160383,
},
["Viento podrido"] = {
160384,
},
["Nuda ligera"] = {
160385,
},
["Reflejo exacto de engendro"] = {
160386,
260826,
307170,
},
["Escudo de venganza"] = {
160387,
184662,
184689,
1261562,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["Cambio ilusorio"] = {
160392,
},
["Forcecast Summon Metamorphic Ooze"] = {
160393,
},
["Invocar moco metamórfico"] = {
160394,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Cosmético - Ancestro en llamas"] = {
160397,
},
["Cosmético - Ancestro derrotado"] = {
160401,
},
["Hachapico mecánico"] = {
160403,
162209,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
160405,
},
["Reacción elemental"] = {
160408,
160409,
160410,
},
["Onda de choque sísmica"] = {
160412,
160414,
},
["Llamada de las mareas"] = {
160413,
160425,
163755,
163798,
263181,
274713,
297322,
},
["Tuulani Unlock Visual"] = {
160415,
},
["Summon - Alliance Garrison Guard 002"] = {
160416,
},
["Summon - Zipfizzle (Portal Summon)"] = {
160417,
},
["Summon - Packmule (Portal Summon)"] = {
160418,
},
["Invocar - Baros Alexston"] = {
160419,
},
["Martillo de Luz"] = {
160420,
160426,
427441,
427453,
429826,
1217116,
1235934,
1246643,
},
["Aplastamiento mental"] = {
160423,
},
["Mente lúcida"] = {
160424,
160678,
},
["Explosión desvanecedora"] = {
160428,
336257,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["Apaciguar"] = {
160430,
262239,
360517,
369724,
},
["Reflejos ardientes"] = {
160433,
},
["Embate de ceniescarcha"] = {
160438,
},
["Embate inestable"] = {
160439,
160443,
160458,
160463,
171890,
177949,
260000,
},
["Invisible Weapon"] = {
160440,
},
["Test - Give Sword"] = {
160441,
},
["Embate de viento pútrido"] = {
160442,
},
["Disparador de esporas"] = {
160446,
163594,
324825,
},
["Carne sabrosa"] = {
160448,
160449,
160450,
160459,
160461,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["Vientos abisales"] = {
160452,
277055,
381585,
},
["Embate corrosivo"] = {
160457,
},
["Embate fulminante"] = {
160462,
},
["Lleno y Somnoliento"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["Asustadísimo"] = {
160469,
},
["Recolección"] = {
160470,
},
["Follower 001"] = {
160471,
},
["Flagelo ardiente"] = {
160473,
},
["Aliento de fuego"] = {
160479,
160480,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["Savia agostadora"] = {
160484,
160485,
160487,
},
["Missile Swarm Test"] = {
160486,
},
["Muerte de Dienterrible"] = {
160499,
160504,
},
["Artefacto de Ashran"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["TEST - Lava Blast"] = {
160507,
},
["Alma atormentada"] = {
160508,
166452,
188948,
199425,
277225,
347017,
347148,
386251,
386309,
1291793,
1291794,
1291795,
1306916,
},
["Oscuridad creciente"] = {
160510,
341370,
443760,
446743,
446753,
446836,
},
["Hechizo"] = {
160511,
209580,
311916,
},
["TEST - Lava Bomb"] = {
160512,
},
["Artículos de planeo gloriosos de Gloria"] = {
160514,
},
["Salto de las Sombras"] = {
160516,
160517,
1247078,
1247115,
1247117,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["Void Skeleton Aura"] = {
160530,
160531,
165419,
},
["Escarcha inestable"] = {
160534,
341897,
341904,
341905,
341906,
394819,
394820,
394821,
394823,
426919,
},
["TEST - Lava Grenade Impact"] = {
160536,
},
["Furia imperturbable"] = {
160538,
160954,
176786,
},
["Jump Aura"] = {
160556,
160666,
},
["TEST -  Lava Grenade"] = {
160577,
},
["Forzar lanzamiento de invocación de tiburón salvaje"] = {
160579,
},
["Abrazo de esperanza"] = {
160580,
160583,
},
["Esquivar estampadora"] = {
160582,
},
["Sentencia de esperanza"] = {
160584,
},
["TEST - Fire Vortex"] = {
160585,
},
["TEST - Fire Vortex Impact"] = {
160586,
},
["Falla de las Sombras"] = {
160589,
353293,
353294,
353821,
441806,
441808,
455671,
1291185,
1291186,
1291211,
},
["Viento inestable"] = {
160591,
},
["Crear reliquia"] = {
160597,
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Shattered Hand: Run to Hill"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["Liberar prisioneros"] = {
160604,
160607,
160608,
160609,
160610,
160612,
160613,
160614,
160615,
160616,
160617,
160618,
160619,
160620,
160621,
160622,
160623,
160624,
160625,
160626,
160627,
160628,
160629,
160630,
160631,
160632,
172113,
1249239,
},
["Canal de sacerdotes de la garra"] = {
160605,
},
["Liberar"] = {
160606,
180442,
180444,
182682,
190979,
202595,
234025,
236723,
262085,
263850,
264017,
272857,
279573,
285868,
302375,
303675,
315595,
324053,
324056,
324060,
330821,
332317,
336250,
340096,
341409,
341410,
342127,
345965,
347724,
352607,
362196,
374581,
417462,
430638,
453499,
468941,
1223090,
1224419,
1290613,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Forma de las Sombras de sacerdote de la garra"] = {
160636,
},
["Llamas inestables"] = {
160639,
279899,
279900,
279902,
401394,
},
["Disfrazado de jaula"] = {
160640,
174083,
},
["TEST - Fire Jet Pop"] = {
160643,
},
["Disfrazado de árbol"] = {
160645,
},
["TEST - Fire Jet Pop Impact"] = {
160647,
},
["Misil abisal"] = {
160649,
},
["TEST - Comet Attack MAIN"] = {
160651,
},
["Puerta del Vacío cerrada"] = {
160652,
},
["Disfraza-dos cabezas"] = {
160653,
},
["Arma de asedio Auchenai"] = {
160655,
},
["Invocar al leñador de la Horda"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["Llamas de Xandros"] = {
160659,
160696,
160697,
160700,
160706,
160709,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["TEST - Summon Trap - JMC"] = {
160661,
},
["Rugido tiemblamuros"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
},
["Fight Started Credit"] = {
160663,
},
["Caja rodante"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["Quemadura ácida"] = {
160668,
402770,
402771,
1264441,
1264442,
1292535,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["Ola profanadora del Vacío"] = {
160673,
},
["Siega de almas"] = {
160674,
199853,
288307,
288311,
303909,
440002,
469172,
},
["Profanación del Vacío"] = {
160675,
309777,
},
["Canalización de Vacío"] = {
160677,
167217,
236616,
241896,
245344,
255522,
276941,
287009,
299214,
305531,
310255,
417495,
447099,
1226122,
},
["Botas humeantes"] = {
160688,
},
["Brillo de cajón"] = {
160691,
},
["Devorar elementos"] = {
160694,
177951,
259999,
},
["Láser Aeluun"] = {
160699,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["Proyectiles de mortero Roca Negra"] = {
160702,
160965,
},
["Granadas Roca Negra"] = {
160703,
160997,
},
["Proyectil teledirigido"] = {
160705,
160776,
167688,
},
["Garrison - Event - Clear Random Events, Stage 1"] = {
160707,
},
["Garrison - Event - Clear Random Events, Stage 3"] = {
160710,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Portals Scene"] = {
160714,
},
["Draenei Shackle Visual"] = {
160716,
},
["Energía cáustica"] = {
160720,
161242,
},
["Carga de runa"] = {
160721,
174415,
},
["Impacto de bomba"] = {
160733,
},
["Vulnerabilidad"] = {
160734,
170967,
183239,
383891,
389976,
1257011,
},
["Festín de sangre"] = {
160740,
173978,
208230,
216421,
216423,
},
["Alcohol excepcional"] = {
160748,
},
["El poderío de los Grito de Guerra: Derribo del cliente"] = {
160751,
},
["Garrison - Event - Roll Random Event, Reset Event Table"] = {
160754,
},
["Mod Scale 140%"] = {
160758,
},
["Create Garrison: Frostfire Ridge Horde"] = {
160767,
},
["El poderío de los Grito de Guerra: Aceptar misión - Reproducir escena"] = {
160770,
},
["Ankova Credit"] = {
160774,
},
["Gazlowe Kill Credit"] = {
160775,
},
["Cielos negros fijados como objetivo"] = {
160785,
},
["Tronco"] = {
160787,
},
["Ashran Currency Handler"] = {
160798,
},
["Summon - Shelly Hamby  (Portal)"] = {
160800,
},
["Summon - Jarrod Hamby (Portal)"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["Iniciar lucha de gladiadores"] = {
160805,
160806,
160807,
160808,
160809,
},
["Sparring"] = {
160810,
195425,
232045,
232245,
1214210,
},
["Shadowmoon Opening"] = {
160811,
},
["Lanzar antorcha (artillería)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Corrosión rápida"] = {
160818,
},
["Item - Attacks Proc Multi-Strike"] = {
160819,
},
["Olin Combat Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["Llamar a dentosangre"] = {
160822,
},
["Flojera"] = {
160823,
160827,
160833,
},
["Llamar limpiahuesos"] = {
160824,
},
["Sanar jugador"] = {
160825,
},
["Summon Karabor Elekk (Walk to Garrison)"] = {
160834,
},
["Force Demon Creator to Ride Elekk"] = {
160837,
},
["Summon Currency Area Trigger"] = {
160842,
},
["Rune Closed Credit"] = {
160849,
},
["Play Client-Side Scene: Iconics Go Up to Top of Hill [Cancel]"] = {
160851,
},
["Summon Maraad 001 (Walk to Garrison)"] = {
160855,
},
["Trigger Multi Spell - Garrison Intro (Walk to Garrison)"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["Glándula ácida"] = {
160858,
},
["Summon Khadgar 001 (Walk to Garrison)"] = {
160859,
},
["[Deprecated] Summon Khadgar 001 (Walk to Garrison) [Deprecated]"] = {
160861,
},
["Summon Cordana Felsong 001 (Walk to Garrison)"] = {
160862,
},
["Ashran Lane Aura"] = {
160866,
},
["Set Health (Uses Override Points) - Emote State: Dead"] = {
160868,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Garrison - Attack - Attack Cleanup"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Scene: Intro Laser"] = {
160882,
},
["Summon Quartermaster Targetting"] = {
160891,
},
["Invocar a Nazgrel"] = {
160892,
},
["Chain Hurl NPC Knockdown"] = {
160904,
},
["Energía de K'ara"] = {
160909,
160936,
},
["Depositar madera"] = {
160910,
160926,
},
["Palabra divina: barrera"] = {
160912,
160993,
},
["Girocóptero de Thaelin"] = {
160913,
160975,
},
["Festín de las aguas"] = {
160914,
173979,
},
["Evento de seguimiento de misión completada Hay que decidirse: establos - Alianza 01"] = {
160919,
},
["Evento de seguimiento de misión completada Hay que decidirse: taller - Alianza 01"] = {
160920,
},
["A Choice to Make: Choice - Stables/Workshop - Alliance"] = {
160921,
},
["Ashran Alliance Currency Turn-in"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["Play Scene: End Camera"] = {
160931,
},
["Cancel Weather (Rainstorm, Snowstorm)"] = {
160934,
},
["Despawn All Summons (Garrison Intro Only)"] = {
160938,
},
["Dramatic Player Death"] = {
160939,
},
["Operation: Surprise Party: Thaelin's Copter Crash"] = {
160940,
},
["Seguidor: Dagg"] = {
160946,
},
["Seguidora: Qiana Umbraluna"] = {
160947,
},
["El Horno de Fundición"] = {
160950,
},
["Seguidor: Olin Piel Parda"] = {
160951,
},
["Escudo de Yrel"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Filete de elekk suculento"] = {
160958,
},
["Jamón Roca Negra"] = {
160962,
},
["Talbuk socarrado"] = {
160966,
},
["Bestia fluvial estofada"] = {
160968,
},
["Creps de rylak"] = {
160969,
},
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["Salchichas de uñagrieta"] = {
160971,
},
["Esencia de K'ara"] = {
160972,
160974,
},
["Escorpión al vapor"] = {
160973,
},
["Ladrón de huevos"] = {
160977,
161770,
},
["Devoradora a la parrilla"] = {
160978,
},
["Estofado de esturión"] = {
160979,
},
["Pasteles de coto gordo"] = {
160981,
},
["Calamares ígneos"] = {
160982,
},
["Sopa de vagador"] = {
160983,
},
["Cocido de Talador"] = {
160984,
},
["Barbacoa Roca Negra"] = {
160986,
},
["Estofado escarchado"] = {
160987,
},
["Sorpresa de durmiente"] = {
160989,
},
["Avizores Arcanos"] = {
160990,
193936,
},
["¡Desafío!"] = {
160991,
192120,
192121,
},
["Contendiente de la arena"] = {
160992,
},
["Avizor Arcano"] = {
160995,
161025,
161057,
161063,
161064,
193931,
193932,
193933,
193934,
193935,
382102,
401088,
},
["Creps de calamares"] = {
160999,
},
["Sopa de Gorgrond"] = {
161000,
},
["Caldo de pez sable"] = {
161001,
},
["Pez sable a la parrilla"] = {
161002,
},
["Lanzar huevo al suelo"] = {
161005,
},
["Actualizar interacciones"] = {
161006,
186527,
187114,
228471,
238589,
239063,
241945,
287223,
319040,
336671,
350386,
448372,
1223915,
1301503,
},
["Ilusión de la Alianza"] = {
161008,
},
["Montar en torreta"] = {
161012,
165324,
},
["Ilusión de la Horda"] = {
161013,
},
["Mo'mor Might Know: Rappelling Rope - Down"] = {
161016,
},
["Mo'mor Might Know: Rappelling Rope Beam"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["¡Jugar!"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["Pergaminos de Percy"] = {
161028,
},
["Vinculados por la sangre"] = {
161029,
161030,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Presencia de K'ara"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["Escala"] = {
161037,
210874,
263817,
263823,
328712,
342190,
345347,
431605,
473480,
473481,
},
["Defensa de K'ara"] = {
161045,
161048,
161154,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Granada Roca Negra"] = {
161060,
161062,
161073,
161150,
161153,
163539,
163742,
},
["Pergaminos de Reshad"] = {
161061,
},
["Invocar a Cordana"] = {
161065,
163448,
},
["Maladaar/Liadrin Credit"] = {
161066,
},
["The Others: Summon Caregiver Felaani"] = {
161067,
},
["The Others: Summon Isel"] = {
161068,
},
["Acechador de puerta explosiva"] = {
161070,
},
["Play Scene: End Orcs"] = {
161071,
},
["Animus demenciado"] = {
161072,
193804,
},
["Alliance Summon Aura"] = {
161074,
},
["Maladaar Summon Aura"] = {
161075,
},
["[INTERNAL] - Destroy Supply Crate"] = {
161076,
},
["Cave Escort Credit"] = {
161078,
},
["Swirling Vortex Restriction Aura"] = {
161079,
},
["Operation: Just Arrowhead - Rangari Arrow Summon Controller"] = {
161081,
},
["Operation: Just Arrowhead - Summon Rangari Arrow Bunny"] = {
161082,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 01"] = {
161083,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 02"] = {
161084,
},
["Scene: Eggtender Thanks"] = {
161086,
},
["¡Nuevo plan!"] = {
161091,
163927,
163929,
163930,
},
["Agresión descontrolada"] = {
161092,
},
["Sujetando un cubo"] = {
161095,
},
["Fisura Arcana"] = {
161096,
388537,
388545,
388546,
388547,
388651,
388653,
454314,
},
["Llamada al más allá"] = {
161097,
161098,
389478,
},
["Manifestación inestable"] = {
161099,
},
["Succión Arcana"] = {
161101,
224934,
225300,
225304,
227073,
227074,
227075,
227590,
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Yrel Escort Credit"] = {
161107,
},
["Yrel Summon Aura"] = {
161109,
},
["Triunfo de K'ara"] = {
161114,
},
["K'ara's Triumph Visual"] = {
161115,
161116,
161130,
161138,
161151,
},
["Colmillo perforador"] = {
161117,
},
["Clear Arena Stands"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["Miedo de dedos viles"] = {
161122,
161124,
161134,
161137,
161139,
161416,
161429,
},
["Quest - Ironfist Harbor - Peon Carrying Supply Crate"] = {
161125,
},
["Quest - Ironfist Harbor - Peon Drop Supply Crate"] = {
161126,
},
["The Others: Summon Hansel Heavyhands"] = {
161127,
},
["Pez sable medialuna pequeño"] = {
161131,
},
["Restaurar mascota"] = {
161132,
},
["Elixir de claridad"] = {
161135,
},
["Destruir elixir de divinidad"] = {
161136,
},
["Maladaar e Yrel se van"] = {
161140,
},
["Play Scene: Epilogue"] = {
161144,
},
["Stand Variation 1 (Medium Priority Anim Kit)"] = {
161149,
},
["Puertas de Hanz y Franz, abiertas y abiertas en bucle"] = {
161155,
},
["Embestida porcina"] = {
161158,
},
["Munición Roca Negra"] = {
161159,
167709,
167716,
167721,
462036,
},
["Cargar buscador"] = {
161160,
},
["Invocar a Olin"] = {
161166,
},
["Invocar a Liadrin"] = {
161167,
},
["Horde Summon Aura"] = {
161168,
},
["Liadrin Summon Aura"] = {
161169,
},
["Shields Down!: Arkonite Shield - Play Scene"] = {
161171,
},
["Liadrin e Yrel se van"] = {
161183,
},
["Shields Down!: Quest Accept 01"] = {
161185,
},
["Shields Down!: Quest Accept 02"] = {
161186,
},
["Shields Down!: Quest Accept 03"] = {
161190,
},
["Carga de céfiro"] = {
161191,
161193,
161357,
161428,
161439,
},
["Summon Timothy Leens (Complete Menace in the Mine)"] = {
161194,
},
["Missile Test"] = {
161195,
},
["Hora de alimentarse"] = {
161196,
161530,
161531,
161534,
161539,
161540,
161553,
162415,
163166,
163189,
164014,
},
["Fijación debilitante"] = {
161199,
161200,
177660,
},
["Saberon Prisoners - Interaction Spell"] = {
161201,
},
["Aluvión triturador"] = {
161206,
},
["Suero sangrevil"] = {
161207,
161209,
161210,
161233,
161235,
161288,
},
["Haz de cadena"] = {
161208,
161271,
164630,
164631,
165259,
165272,
165680,
165681,
165682,
165683,
166827,
166830,
166971,
167113,
167400,
167484,
167485,
167486,
167487,
167501,
167502,
167504,
167505,
167595,
167598,
167599,
167600,
167602,
167603,
167604,
167607,
167609,
167725,
167726,
184284,
184286,
184287,
184288,
189860,
218596,
219071,
226422,
271989,
306749,
312374,
312424,
321769,
321771,
329912,
329914,
329915,
334531,
340119,
346558,
},
["Encantamiento de ciudadela"] = {
161211,
},
["Summon Miner 001"] = {
161213,
},
["Summon Miner 002"] = {
161214,
},
["Summon Miner 003"] = {
161215,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Efecto de Palabra divina: barrera"] = {
161217,
},
["Maul Meaty Explosion 01"] = {
161219,
},
["Maul Meaty Explosion 02"] = {
161221,
},
["Pez sable medialuna"] = {
161225,
},
["Pez sable medialuna enorme"] = {
161226,
},
["Maul Meaty Explosion 03"] = {
161227,
},
["Invocar a Megatrón"] = {
161228,
161285,
},
["Vagador mermaquija pequeño"] = {
161230,
},
["Esturión ciego de lago pequeño"] = {
161231,
},
["Coto gordo pequeño"] = {
161232,
},
["Amonites de fuego pequeño"] = {
161234,
},
["Tajos desgarradores"] = {
161236,
161239,
161243,
161298,
161309,
162910,
168184,
},
["Escorpina pequeña"] = {
161237,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["Anguila devoradora abisal pequeña"] = {
161241,
},
["Area 1"] = {
161244,
},
["Area 2"] = {
161245,
},
["Area 3"] = {
161246,
},
["Area 4"] = {
161247,
},
["Area 5"] = {
161248,
},
["Area 6"] = {
161249,
},
["Marca anuladora"] = {
161252,
172886,
},
["Asalto primigenio"] = {
161256,
171422,
},
["Bagre de Aguasnegras pequeño"] = {
161261,
},
["Flame Breath Stalker"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["Bagre de Aguasnegras"] = {
161266,
},
["Anguila devoradora abisal"] = {
161267,
},
["Escorpina"] = {
161269,
},
["Amonites de fuego"] = {
161270,
},
["Esturión ciego de lago"] = {
161272,
},
["Coto gordo"] = {
161273,
},
["Vagador mermaquija"] = {
161274,
},
["Bagre de Aguasnegras enorme"] = {
161275,
},
["Anguila devoradora abisal enorme"] = {
161276,
},
["Escorpina enorme"] = {
161277,
},
["Amonites de fuego enorme"] = {
161279,
},
["Invocar a Bazwix"] = {
161280,
161432,
},
["Esturión ciego de lago enorme"] = {
161281,
},
["Coto gordo enorme"] = {
161283,
},
["Vagador mermaquija enorme"] = {
161284,
},
["Caer del Malavía"] = {
161289,
178486,
},
["Llama de Alatemible"] = {
161291,
},
["Determinación de Falla"] = {
161292,
},
["Ira de Aplastahierro"] = {
161293,
},
["Presteza de Dientecruel"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["Flema de impacto"] = {
161299,
161304,
161305,
},
["Cadena de amarradero"] = {
161300,
},
["Flema pegajosa"] = {
161308,
161310,
161311,
161314,
316361,
396819,
},
["Flema rezumante"] = {
161315,
161316,
161317,
161319,
161321,
161322,
1291993,
1291999,
1292005,
},
["Cosmetic Flamethrower"] = {
161320,
},
["Flema explosiva"] = {
161323,
161324,
161325,
161327,
},
["Garrison - Orc Male - Carrying Lumber"] = {
161329,
},
["Flema fértil"] = {
161336,
161342,
161344,
},
["Saltar al segundo piso"] = {
161347,
},
["Saltar al tercer piso"] = {
161348,
},
["Pulverizador natural"] = {
161349,
161350,
},
["Abrir jaula de Morketh"] = {
161352,
},
["Seguidor: Lantresor del Filo"] = {
161361,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["Mordido"] = {
161379,
},
["Bonus Armor"] = {
161393,
},
["Bonus Armor %"] = {
161394,
},
["Generic - Spawn Alpha (50%)"] = {
161396,
},
["Pistola S.N.U.R.F."] = {
161398,
},
["Cambio"] = {
161399,
245106,
245107,
245109,
245390,
346613,
346614,
1223215,
1223229,
1223231,
1223255,
1223256,
1223303,
1223309,
1223377,
1223411,
},
["Crear plano de la ciudadela - Alquimia, Nivel 1"] = {
161400,
164105,
},
["Crear plano de la ciudadela - Herrería, Nivel 1"] = {
161401,
},
["Crear plano de la ciudadela - Joyería, Nivel 1"] = {
161402,
},
["Crear plano de la ciudadela - Inscripción, Nivel 1"] = {
161403,
},
["Crear plano de la ciudadela - Sastrería, Nivel 1"] = {
161404,
},
["Crear plano de la ciudadela - Encantamiento, Nivel 1"] = {
161405,
},
["Crear plano de la ciudadela - Peletería, Nivel 1"] = {
161407,
},
["Crear plano de la ciudadela - Ingeniería, Nivel 1"] = {
161408,
},
["Arnokk Area Discovery"] = {
161410,
},
["Expulsar magia: Escarcha"] = {
161411,
172747,
172813,
177709,
},
["Garrison - Fishing Shack - Create Fish Shipment"] = {
161412,
},
["Joyatrón 5000"] = {
161414,
162218,
},
["Comenzar pelea"] = {
161415,
161426,
},
["Inmunidad de ogro"] = {
161417,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["Invocar a Morketh"] = {
161420,
162188,
162189,
162192,
162331,
},
["Tracking Aura"] = {
161421,
},
["En el foso"] = {
161423,
178129,
1308041,
},
["Tracking Aura Remove"] = {
161424,
},
["Tubérculo de estrella"] = {
161427,
161495,
},
["No Mirror Image Test"] = {
161434,
},
["Crear lirio estelar prístino"] = {
161435,
},
["Poison Spit Periodic Buff"] = {
161436,
},
["Misión: Patrulla Fuego Glacial"] = {
161438,
},
["Ilusión Sombraluna"] = {
161440,
},
["Minion Proc Spell"] = {
161441,
163410,
},
["Cancel Minion Proc Spell"] = {
161442,
163411,
},
["Flema rebotadora"] = {
161443,
161444,
161451,
161453,
161462,
},
["Baba fulminadora"] = {
161445,
},
["Test for Jon"] = {
161454,
},
["<Recipe Template>"] = {
161455,
},
["AI Minion Clear Target"] = {
161456,
},
["Baba rebotadora"] = {
161465,
161466,
161467,
161468,
161470,
},
["Moco rebotador"] = {
161471,
161472,
161473,
161475,
161476,
161478,
},
["Recompensa ciega"] = {
161474,
161479,
161502,
176773,
176776,
249681,
249682,
249684,
249852,
},
["Inestabilidad rebotadora"] = {
161480,
161481,
161482,
161483,
161485,
},
["Defensor fanático"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["Semilla rebotadora"] = {
161503,
161504,
161505,
161507,
},
["Aliento vomitado"] = {
161510,
161511,
161512,
},
["Luz de la Verdad"] = {
161513,
161515,
209196,
335059,
},
["Agarre vertical"] = {
161514,
161516,
},
["Aliento seccionador"] = {
161517,
161519,
161520,
},
["Aliento con rastro"] = {
161521,
161524,
161525,
161526,
161528,
171233,
},
["Muñeco de entrenamiento mecánico"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
},
["Abandonar torreta"] = {
161529,
},
["Espora volátil"] = {
161532,
},
["Alchemist's Cauldron"] = {
161535,
},
["Clear Tiger Pits Teleport"] = {
161536,
161537,
178130,
178131,
},
["Spawn K'ara Visual"] = {
161538,
},
["Enfermedad de las Sombras"] = {
161542,
170694,
170695,
},
["Zumo de sapo"] = {
161544,
},
["Invocar a Nadur"] = {
161546,
},
["Elixir de boca de dragón"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["Arrancando pluma"] = {
161556,
386066,
},
["Energía difusa"] = {
161558,
161588,
161589,
},
["Ping Peon"] = {
161566,
},
["Aliento cargado"] = {
161569,
161572,
162239,
162254,
},
["Ping Peasant"] = {
161573,
},
["Energía rebosante"] = {
161574,
161576,
161612,
161700,
163471,
163473,
173029,
263972,
390218,
394195,
},
["Impacto cargado"] = {
161575,
161579,
161580,
},
["Atraco del Vacío"] = {
161590,
},
["Spore Spawn"] = {
161593,
},
["Pisotón de hierro"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["Cuenco de sangre"] = {
161606,
},
["Fisura: Chispas"] = {
161607,
},
["Hechizo de flores"] = {
161609,
165960,
165966,
165973,
165976,
},
["Pylon Spell Effect"] = {
161614,
161638,
},
["Altercado en el altar: Aura de invocación"] = {
161625,
},
["Saberon Follower - Interaction Spell"] = {
161628,
},
["Bomba de magma"] = {
161630,
161631,
161634,
161635,
289516,
289517,
289518,
358482,
358484,
358486,
358488,
369538,
370780,
370803,
370806,
370807,
372926,
373438,
376259,
388601,
389104,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["En el altar"] = {
161637,
},
["Engendrar fragmento"] = {
161639,
},
["Escamas electrificadas"] = {
161640,
214480,
214481,
256111,
256113,
272658,
272659,
},
["Cría de pavo real regio"] = {
161643,
},
["Llevando un cristal"] = {
161644,
},
["Camaleón"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["Invocar fragmento de geoda"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Trueno resonante"] = {
161659,
161660,
161662,
161663,
},
["The Chase Continues: Summon Aura (H)"] = {
161666,
},
["The Chase Continues: Summon Aura (A)"] = {
161667,
},
["Shields Down!: Arkonite Crystal Explosion"] = {
161669,
},
["Invocar a Hataaru"] = {
161671,
165611,
},
["Mo'mor Might Know: Rappelling Rope - Up"] = {
161672,
},
["Lanza explosiva"] = {
161675,
163445,
189460,
189463,
229052,
229053,
229055,
},
["Evento de seguimiento de misión completada Hay que decidirse: establos - Horda 01"] = {
161681,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde"] = {
161682,
},
["A Choice to Make: Choice - Stables/Workshop - Horde"] = {
161683,
},
["Desaparición de Hataaru"] = {
161685,
},
["Invocar al archimago Khadgar"] = {
161686,
161737,
161749,
161752,
161753,
180394,
182193,
199896,
},
["Ping Tiger"] = {
161687,
161688,
},
["Lamento desamparado"] = {
161689,
},
["Facultad de ciudadela"] = {
161691,
},
["Garrison Ability Override"] = {
161693,
161694,
162130,
162131,
166498,
166499,
166500,
166502,
168474,
168478,
170098,
170109,
171333,
171334,
},
["Bleeding Hollow: Khadgar Leaves"] = {
161695,
},
["Estatua cosmética Rocafundida"] = {
161696,
161698,
},
["Hermanos de piedra"] = {
161697,
},
["Invocar a guardián del Kirin Tor"] = {
161704,
161751,
},
["Efectos potenciadores del pilón principal"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["Tentempié"] = {
161711,
},
["¡Huye!"] = {
161714,
169789,
301902,
395158,
1235121,
1269164,
},
["El ojo del tigre"] = {
161716,
},
["Efectos potenciadores del pilón secundario"] = {
161720,
},
["Efectos potenciadores del pilón terciario"] = {
161721,
},
["Portal"] = {
161722,
161727,
162394,
162395,
162659,
162792,
162793,
162797,
163554,
163560,
163562,
163563,
163564,
163565,
163624,
163625,
163639,
163640,
172474,
172477,
172479,
172482,
172485,
172486,
177791,
177792,
177793,
177795,
177796,
183009,
183010,
185996,
190592,
190593,
190594,
190846,
190847,
190848,
190849,
191220,
191221,
191223,
191224,
195835,
200886,
213358,
216299,
220365,
227391,
229063,
229136,
232642,
232909,
233343,
233475,
245804,
250590,
253771,
253772,
253773,
253774,
254464,
255746,
257872,
303468,
303469,
306515,
312176,
312178,
323343,
326775,
326776,
326777,
326778,
329244,
329246,
329248,
333060,
334109,
334415,
334427,
335564,
341125,
342643,
343140,
362779,
369903,
389545,
416102,
416761,
448197,
448199,
448210,
460053,
460382,
462501,
471271,
1224043,
1227635,
1229522,
1230344,
1230597,
1230598,
1231036,
1233921,
1233934,
1233971,
1233975,
1235241,
1235242,
1237150,
1239596,
1241418,
1245598,
1247033,
1259858,
1259884,
1266015,
1266194,
1266198,
1266202,
1268894,
1268909,
1268911,
1268927,
1270119,
1270127,
1270128,
1275544,
1283520,
1283521,
1284540,
1284545,
1290753,
1311052,
1311728,
1311749,
1311753,
1311770,
1311779,
1311789,
1319653,
1320019,
1320547,
1320621,
1321347,
1324000,
1324047,
1324129,
1324275,
},
["Armonización con la esencia"] = {
161724,
375722,
},
["Invocar pilón principal"] = {
161725,
},
["Invocar pilón secundario"] = {
161726,
},
["Invocar pilón terciario"] = {
161728,
},
["Despojable"] = {
161733,
},
["Jabalí de manada"] = {
161734,
},
["Summon Ironbarb Skyreaver Vehicle"] = {
161738,
},
["Otorgar misión de alquimia"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Invocar a Luminrath"] = {
161741,
162384,
},
["Sostener cartel de piquete"] = {
161764,
},
["Hacha de hierro"] = {
161765,
},
["6FX Bonfire"] = {
161766,
},
["Orbe guardián"] = {
161767,
161768,
215900,
215901,
},
["Bleeding Hollow: Kilrogg Reveal"] = {
161771,
},
["Aliento incinerador"] = {
161772,
161882,
161883,
161884,
},
["Gas pútrido"] = {
161774,
240870,
240871,
},
["Extractor de gas goren"] = {
161775,
},
["Invocar a conjurador Luminrath"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["Mirada del Príncipe Negro"] = {
161780,
},
["Felbark Spawn Cosmetics"] = {
161782,
},
["Void Precast Omni"] = {
161783,
},
["Baño de llamas"] = {
161784,
209250,
304392,
},
["Hand Attachment Point"] = {
161785,
},
["Debug - Garrison - Impose Need, Enemy Objective (Run) Self"] = {
161786,
},
["Un tratado sobre la inscripción de Draenor"] = {
161789,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
161790,
},
["Invocar sirviente astral"] = {
161793,
},
["Corazón del valeroso"] = {
161795,
},
["Aliento atronador"] = {
161796,
161801,
165817,
171900,
171902,
171914,
371276,
},
["Invocar miraestrellas Tenueluna"] = {
161799,
},
["Veneno de Escarcha"] = {
161809,
},
["Flema nociva"] = {
161811,
161824,
161827,
161833,
176035,
176037,
204970,
204973,
204974,
204976,
1244478,
1301104,
},
["Trueno crepitante"] = {
161814,
161815,
161817,
161819,
197324,
197326,
203201,
409834,
},
["Complete Quest"] = {
161822,
161870,
162463,
},
["Invocar excavadora goblin"] = {
161829,
161830,
161831,
161832,
},
["Suministros de ingeniería"] = {
161836,
},
["Telaraña de filahielo"] = {
161844,
161852,
},
["Informe de inventario de rompellaves"] = {
161864,
},
["Skaggit's Inventory Report"] = {
161866,
},
["Invocar diablillo fastidioso"] = {
161872,
},
["Trueno torrencial"] = {
161873,
161874,
161875,
161876,
},
["Estrépito estruendoso"] = {
161877,
161878,
161879,
161881,
312737,
312742,
312744,
313750,
313753,
313755,
},
["Garrison - Cosmetic - Orc - Accessory"] = {
161885,
},
["Validar"] = {
161888,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["Campo de alteración"] = {
161889,
161934,
162325,
162779,
254771,
},
["Suelo escarchado"] = {
161894,
178583,
},
["Eructar Escarcha"] = {
161895,
161896,
},
["Invocar a Khadgar"] = {
161898,
161916,
189902,
191739,
202367,
230064,
},
["Take the Hill: Summon Aura"] = {
161899,
},
["Runa de Rompevil"] = {
161901,
},
["Garrison - Force Banter"] = {
161908,
},
["Eructar fuego"] = {
161914,
161915,
162088,
163421,
163423,
170460,
170463,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["Terreno ígneo"] = {
161918,
163422,
},
["Furia del vindicador"] = {
161919,
165903,
326470,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Male)"] = {
161926,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Female)"] = {
161927,
},
["Not Without My Honor: Horde - Open Burning Blade Locker Kill Credit"] = {
161928,
},
["Dentellada perforadora"] = {
161932,
161933,
170487,
170489,
171231,
},
["Invocar a abjuradora Belmara"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["Dentellada zarandeadora"] = {
161937,
161939,
},
["Validate"] = {
161941,
},
["Discipline Under Fire"] = {
161945,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Llegada del terror de las Sombras"] = {
161954,
},
["Dentellada devoradora"] = {
161955,
161967,
},
["Invocar protestante goblin"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["Invocar aparición oscura"] = {
161963,
},
["Invocar al supervisor Thazwix"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["Clear All Shapeshifts, Transforms and Mirror Images"] = {
161969,
},
["Mordisco perforador"] = {
161970,
161971,
1290565,
},
["Mordisco zarandeador"] = {
161973,
161975,
270424,
270425,
270427,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["Mordisco devorador"] = {
161979,
161982,
278671,
},
["Weapon Visual"] = {
161983,
161991,
161992,
161994,
161998,
161999,
174112,
174113,
174114,
175311,
175312,
175316,
177850,
377318,
383160,
},
["Ira de hierro"] = {
161985,
},
["Atracador de la Horda de Hierro"] = {
161987,
161989,
162000,
162458,
162459,
169087,
186246,
},
["Cosmetic Green Fire - MRN"] = {
161988,
179802,
},
["Aura de seguimiento de Hataaru"] = {
161993,
},
["Cosmetic Fel Fireball"] = {
161995,
},
["Cintas transportadoras"] = {
162011,
},
["Inspiración heroica"] = {
162026,
184264,
234042,
299825,
},
["Captain Create Area Trigger"] = {
162027,
},
["Imbuido de almas"] = {
162028,
},
["Flor lunar visual"] = {
162029,
},
["Desaparición de todos los pilones"] = {
162053,
},
["Invocar - Zukaza"] = {
162054,
},
["Sentencia del carcelero"] = {
162056,
},
["Cepo congelante"] = {
162059,
162062,
162065,
162066,
162080,
},
["Cola"] = {
162073,
255372,
255373,
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["Espiral abrasadora"] = {
162078,
175371,
},
["Colmillos fríos"] = {
162079,
162081,
},
["Impacto profundo"] = {
162082,
162101,
162102,
162104,
1254857,
},
["Permanent Feign Death (Burned)"] = {
162084,
166794,
},
["Hacha de hierro imbuida"] = {
162085,
162090,
162091,
162092,
162097,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["Scene: Gyrocopter Carry Crate"] = {
162103,
},
["Antorcha llameante"] = {
162110,
244846,
},
["Golpe desgarratierra"] = {
162111,
},
["Encuentro en la caverna: invocar a Lantresor del Filo"] = {
162115,
},
["Guía: Separación"] = {
162116,
},
["Llegada a Gormaul"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["Estampa inteligente"] = {
162123,
},
["Estampadoras inteligentes"] = {
162124,
162223,
162690,
162730,
},
["Suelo derrumbado"] = {
162125,
},
["Scene: Recovercopter Carry Crate"] = {
162126,
},
["Gesta de entrenamiento de El destino de Karabor"] = {
162129,
},
["Maestro de elección"] = {
162134,
171738,
183257,
},
["Jabalí glacial mecánico realista"] = {
162135,
162210,
},
["Autodesaparición e invocaciones"] = {
162159,
},
["Phase 2 - Leap"] = {
162161,
},
["Terreno elevado"] = {
162162,
},
["Trigger Borka to Charge"] = {
162164,
},
["Cohete germinado"] = {
162167,
162385,
162386,
},
["Grappling Hook and rope aura"] = {
162168,
},
["Gancho y cuerda"] = {
162169,
162173,
162330,
},
["Mejor posición"] = {
162171,
162571,
},
["Inmovilizar entre cambio de posición"] = {
162172,
},
["Supply Recovery Tracking"] = {
162176,
162177,
162931,
162932,
},
["Prized Repossessions Tracking"] = {
162178,
162179,
162928,
162929,
},
["Punching Through Tracking"] = {
162180,
162181,
162926,
162927,
},
["Expulsar magia: Sombras"] = {
162184,
163580,
},
["Expulsar magia: Fuego"] = {
162185,
163582,
172685,
},
["Expulsar magia: Arcana"] = {
162186,
162397,
162398,
},
["Mecagafas cibergenéticas"] = {
162195,
},
["Mecagafas de visión nocturna"] = {
162196,
},
["Mecagafas de plasma"] = {
162197,
},
["Mecagafas de guardiafilado"] = {
162198,
},
["Trituradora de Rasgacero"] = {
162199,
},
["Kit de parapente goblin"] = {
162204,
},
["Saqueatrón de Findle"] = {
162205,
},
["Sigilador 54"] = {
162207,
},
["Navaja gnómica definitiva"] = {
162208,
169140,
},
["Agujero de gusano centrifugador"] = {
162216,
},
["Intercambiador"] = {
162217,
},
["Flagelo elástico"] = {
162227,
},
["Armadura abrasadora"] = {
162231,
177705,
306015,
334456,
},
["Invocar sapo guardián"] = {
162241,
},
["Mordedura de demonio"] = {
162243,
190226,
344859,
472554,
},
["Armadura chamuscada"] = {
162249,
},
["Pergamino"] = {
162250,
174779,
275480,
275628,
},
["Artefacto de Ogrópolis"] = {
162253,
162255,
162266,
},
["Scene: Morketh Runs Off"] = {
162260,
},
["Retirar ranas embarradas"] = {
162262,
},
["Misión - Explosión de portal de mago, parte 1"] = {
162267,
},
["Destruyendo el portal"] = {
162268,
164131,
172041,
184693,
200598,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["Rompetierra"] = {
162271,
162304,
162467,
162472,
162972,
163933,
170573,
375366,
424879,
448218,
448220,
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["Demostrar \"misericordia\""] = {
162273,
170792,
},
["La Montaña Viviente"] = {
162287,
},
["Acrecentamiento"] = {
162288,
162893,
356305,
364569,
407876,
411932,
},
["Armamento potenciado"] = {
162293,
162336,
162337,
},
["Hasta el hueso"] = {
162295,
222789,
1270709,
1270840,
},
["Piedra viva"] = {
162302,
162303,
162305,
162307,
},
["Salvoconducto"] = {
162315,
},
["Destruir cristal astral"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["Rugido potenciador"] = {
162321,
312428,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["Bomba de jovita"] = {
162332,
177455,
},
["Granada de humo"] = {
162334,
},
["Congelar pulmones"] = {
162339,
},
["Tromba cristalina"] = {
162346,
162347,
162370,
162371,
452205,
452210,
452934,
454011,
},
["Marcar catapultas"] = {
162352,
162354,
162376,
162430,
162515,
162550,
},
["Convertir en recursos de la ciudadela"] = {
162367,
170888,
175836,
176549,
189386,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["Cápsulas de misiles"] = {
162372,
},
["Regreso al suelo"] = {
162373,
162374,
203379,
},
["Flagquest"] = {
162389,
},
["Consumir traca Astrapi"] = {
162401,
},
["Perla brillante"] = {
162402,
},
["Tintura transformante"] = {
162403,
},
["Tromba de misiles X21-01A"] = {
162407,
162422,
162423,
},
["Alivio"] = {
162410,
277343,
},
["Salpicadura abrasadora"] = {
162421,
},
["TEST SPELL"] = {
162425,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["En El Vacío Abisal"] = {
162427,
170305,
172082,
172330,
230298,
},
["Mod Scale -50%"] = {
162428,
},
["Invocar babosa de lava"] = {
162429,
162453,
162454,
162456,
170117,
},
["Ga'nar Shovel Visual"] = {
162431,
},
["Cosmetic - Shadowy Windwalk State"] = {
162436,
163728,
},
["I Help Ya Kill Dem: Kajassa Summon Controller"] = {
162441,
},
["Cosmetic - Sit and Drink Breakable Effect"] = {
162442,
280986,
1249255,
},
["Cosmetic - SitGround and Drink Breakable"] = {
162443,
},
["I Help Ya Kill Dem: Summon Shadow Hunter Kajassa"] = {
162444,
},
["Generic - 1H Melee Instakill"] = {
162445,
},
["Cazadora de las Sombras Kajassa: Maleficio de muerte instantánea"] = {
162446,
},
["Cazadora de las Sombras Kajassa: Relámpago de muerte instantánea"] = {
162447,
},
["Invocar traca Astrapi"] = {
162449,
},
["Mod Scale -70%"] = {
162457,
},
["Throw (Garrison Ambient)"] = {
162461,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["Deriva inestable"] = {
162465,
162466,
},
["Invocar a Vulaa"] = {
162470,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["Agitación tectónica"] = {
162475,
162510,
178568,
},
["Trampa de acero"] = {
162480,
162487,
162488,
162496,
287194,
287209,
287218,
432625,
432627,
432783,
432784,
432786,
432787,
432790,
432791,
},
["Garrison - Goblin Explosive Charge, Self"] = {
162481,
},
["Unir esquema de Arrasaciudades"] = {
162483,
162484,
162485,
162486,
},
["Adquiriendo objetivos"] = {
162489,
162491,
162507,
},
["Supresor de objetivos VX18-B"] = {
162494,
162500,
162509,
162513,
},
["Fetiche de Samedi"] = {
162495,
},
["A la caza"] = {
162497,
338069,
346230,
346853,
353711,
1241102,
1241120,
1241123,
1241124,
1241147,
1241154,
1241311,
1241319,
1247734,
1256780,
1262568,
1271711,
1292592,
1292597,
1292609,
},
["The Blessing of Samedi: Shadow Hunter J'wan - Play Scene"] = {
162503,
},
["The Blessing of Samedi: Shadow Hunter Maloa - Play Scene"] = {
162504,
},
["The Blessing of Samedi: Shadow Hunter Spar'kuhl - Play Scene"] = {
162505,
},
["Recoger gusano larva"] = {
162517,
},
["Pilar terráneo"] = {
162518,
162519,
162520,
162522,
166024,
171045,
370991,
371187,
372322,
372323,
373055,
396343,
397130,
397134,
},
["Eclosionar huevo de Ikky"] = {
162521,
},
["Baluarte de hierro"] = {
162523,
162547,
},
["Ciudadela: Cabaña de pesca"] = {
162524,
},
["Aprender especialización de ciudadela: Envío de pescado"] = {
162527,
},
["Viento de jade refrescante"] = {
162530,
196725,
457397,
},
["Munición exótica"] = {
162534,
},
["Batalla de calentamiento de gesta de Shattrath"] = {
162535,
162733,
},
["Munición incendiaria"] = {
162536,
162541,
173832,
264762,
265092,
265097,
265098,
265099,
},
["Munición envenenada"] = {
162537,
162543,
170661,
173831,
},
["Munición congelada"] = {
162539,
162546,
173833,
205784,
205785,
},
["Blackrock: Blackhand Reveal"] = {
162540,
},
["Periodic Taunt Impact (Head - Orange - No Sound)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["Transformar trol"] = {
162551,
},
["Noche infinita"] = {
162552,
},
["Transformar a Agrea"] = {
162553,
},
["Poder de geoda"] = {
162560,
},
["Tras el velo"] = {
162563,
},
["Elixir de Sombras sublime"] = {
162565,
},
["Trillium Geode Death Tracker"] = {
162566,
},
["Invocar magi del Kirin Tor"] = {
162567,
162643,
162646,
},
["Pergamino de Teletransporte en masa"] = {
162568,
164202,
164203,
},
["Fuerza de rompedor"] = {
162569,
},
["Humo de misil"] = {
162572,
},
["Entregar esquemas"] = {
162573,
},
["Gota de llamas"] = {
162574,
162576,
162577,
162578,
176758,
216374,
216375,
216376,
},
["Ayudar a enanos"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["Aniquilación astral"] = {
162586,
162597,
162599,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["Ungüento de emanaciones tóxicas"] = {
162589,
162600,
162644,
},
["Consumir espora"] = {
162592,
},
["Cosmetic - Archimonde Fire (Sha)"] = {
162598,
},
["Prize Visual"] = {
162601,
},
["Ashran Horde QA Test Area Trigger"] = {
162603,
},
["Ashran Alliance QA Test Area Trigger"] = {
162607,
},
["Temp Earth Fury Wall Spawn"] = {
162613,
},
["Amputando"] = {
162618,
},
["Pureza lunar"] = {
162620,
162652,
282773,
282774,
282786,
},
["Pulsar émbolo"] = {
162626,
},
["Vertex Shade Black (Allow While Dead)"] = {
162629,
},
["Consumir presa"] = {
162636,
},
["Invocar a Gar'rok"] = {
162645,
},
["Shields Up!: Telaari Crystal Glow"] = {
162648,
},
["Invocar a Agrea"] = {
162650,
},
["Summon Agrea Aura"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["Fragmento de la montaña"] = {
162658,
162674,
176974,
},
["Licuación"] = {
162661,
164459,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["Barril de pólvora con fugas"] = {
162676,
233370,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Arcana salvaje"] = {
162679,
162686,
162687,
162688,
},
["Visión"] = {
162680,
187396,
187404,
229485,
229594,
229609,
},
["Cancelar visión"] = {
162681,
162755,
162756,
},
["Blackrock: Dam Staff Scene"] = {
162685,
},
["Colisión con estampadora"] = {
162691,
162731,
},
["Falla"] = {
162694,
374335,
374790,
374792,
},
["Cuerda Garrasangre"] = {
162695,
162718,
},
["Stat Negation Aura - Agility DPS"] = {
162697,
},
["Stat Negation Aura - Strength DPS"] = {
162698,
},
["Stat Negation Aura - Intellect DPS"] = {
162699,
},
["Stat Negation Aura - Agility Tank"] = {
162700,
},
["Stat Negation Aura - Intellect Healer"] = {
162701,
},
["Stat Negation Aura - Strength Tank"] = {
162702,
},
["Con un cajón"] = {
162706,
171187,
171198,
171205,
172990,
173166,
188220,
189451,
261780,
},
["Debug - Garrison - Push Need - Put Peon to Work"] = {
162707,
},
["Garrison - Farm - Fear Peons"] = {
162708,
},
["Shields Up!: Telaari Crystal Glow Flavor"] = {
162709,
},
["Debug - Garrison - Push Need - Put Peon to Work, Self"] = {
162712,
},
["Rope Channel (current target)"] = {
162713,
},
["Debug - Garrison - Impose Need, Put Peon to Work (Skaggit)"] = {
162714,
},
["Granizo cosmético"] = {
162715,
},
["Invocar a Lluvia veloz"] = {
162716,
},
["Cuervo aterrador arponeado"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["Liberar a Olin"] = {
162720,
},
["Challenge of the Masters: Blade Pulled Alliance Kill Credit"] = {
162725,
},
["No'losh Stalker Death Cosmetic"] = {
162727,
},
["Cosmetic - Orc Male Carrying Leather Bags"] = {
162728,
},
["Cuervo aterrador sablerón de muerte"] = {
162732,
},
["Llamada del señor brujo"] = {
162735,
162736,
162737,
},
["Finalizando"] = {
162743,
172083,
163215,
164610,
166877,
172040,
172043,
172056,
172104,
172105,
172414,
192963,
},
["Cañones flamígeros"] = {
162745,
162774,
},
["Not Without My Honor: Alliance - Open Burning Blade Locker Kill Credit"] = {
162766,
},
["Seccionar hacia atrás"] = {
162769,
},
["Pergamino de contención arakkoa"] = {
162770,
},
["Reproducir escena de cliente: Dirigirse a Shattrath"] = {
162771,
},
["Rugido colosal"] = {
162772,
164582,
332682,
332687,
332692,
332695,
332696,
332698,
346663,
},
["Piedra de duelo de prueba de entrenamiento"] = {
162784,
},
["Invocar a Belmara"] = {
162791,
},
["¡¡¡Prueba!!!"] = {
162795,
},
["Alchemist's Cauldron Test"] = {
162796,
},
["Summon Dialog Bunny"] = {
162799,
169872,
178332,
},
["Enemigo de pesadilla"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Baraja de Hierro"] = {
162887,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
},
["Baraja de Luna"] = {
162889,
},
["Baraja de Guerra"] = {
162890,
},
["Baraja de Visiones"] = {
162891,
},
["Regalo de tierra"] = {
162894,
162895,
},
["Paracaídas de emergencia"] = {
162898,
272031,
276838,
339156,
},
["Scene: The Only Way to Travel"] = {
162900,
163628,
},
["Moral de batalla"] = {
162902,
},
["Polvo encantado"] = {
162906,
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["Sangre vil"] = {
162908,
167129,
180248,
202314,
202315,
215284,
},
["Visiones del futuro"] = {
162913,
},
["Reloj de arena alado"] = {
162914,
},
["Espíritu de los señores de la guerra"] = {
162915,
},
["Cráneo de guerra"] = {
162916,
},
["Fuerza del acero"] = {
162917,
},
["Insignia de caballero"] = {
162918,
},
["Fuego de la Pesadilla"] = {
162919,
193395,
193400,
221067,
},
["Faltriquera de Sueño"] = {
162920,
},
["¡A-aak!"] = {
162922,
162924,
162970,
},
["Confusión de pesadilla"] = {
162923,
},
["En el escritorio"] = {
162935,
},
["Scene: Miall Runs Off"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["Invocar soldado de la Alianza"] = {
162943,
},
["Invocar a Miall"] = {
162944,
162945,
163646,
163655,
},
["Tifón de péndolas"] = {
162946,
162947,
},
["Espinas lacerantes"] = {
162949,
162951,
165115,
169585,
},
["Hacer cola para Guardianes de Mogu'shan"] = {
162952,
},
["Hacer cola para La cámara de los misterios"] = {
162953,
},
["Hacer cola para Un enfoque aterrador"] = {
162954,
},
["Hacer cola para Pesadilla de Shek'zeer"] = {
162955,
},
["Hacer cola para Veranda de la Primavera Eterna"] = {
162956,
},
["Hacer cola para La carga de la brigada Zandalari"] = {
162957,
},
["Hacer cola para Abismo de la Desidia"] = {
162958,
},
["Hacer cola para Cámaras de Modelado de Carne"] = {
162959,
},
["Hacer cola para Pináculo de las Tormentas"] = {
162960,
},
["Hacer cola para Valle de la Pena Eterna"] = {
162961,
},
["Hacer cola para Las Puertas de la Venganza"] = {
162962,
},
["Hacer cola para El Búnker"] = {
162963,
},
["Hacer cola para El Ocaso"] = {
162964,
},
["Cancelar prueba de escena"] = {
162965,
},
["Garrison - Goblin Explosives - Dustcloud"] = {
162966,
},
["Garrison - Goblin Explosive Charge - Detonate - Damage"] = {
162967,
},
["Dardos explosivos terráneos"] = {
162968,
},
["Espora de somnolencia"] = {
162969,
},
["Rompedor de asedio ígneo"] = {
162971,
},
["Ígneo"] = {
162973,
},
["Ataque giratorio"] = {
162974,
},
["Amarradero de tormento"] = {
162979,
163022,
},
["Sisear"] = {
162981,
275745,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Piedra de entrenamiento de duelo de Bestia"] = {
162984,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Roca Negra: Explosión de edificio de repuesto"] = {
162988,
},
["Rompedor de asedio reforzado"] = {
162989,
},
["Salpicadura durmiente"] = {
162991,
},
["Invocar a Iktis"] = {
162993,
},
["Riendas de tormento"] = {
162997,
},
["Rompedor de asedio supercargado"] = {
163002,
},
["Rompedor de asedio explosivo"] = {
163003,
163004,
},
["Cosmetic - SitChairHigh and Eat Meat Breakable"] = {
163005,
},
["Cosmetic - SitChairMed and Eat Meat Breakable"] = {
163006,
1225595,
},
["Cosmetic - Combat Attack Offhand (Thrust) (No Target)"] = {
163012,
},
["Tormento de guerra"] = {
163016,
163024,
},
["Armonización de tierra"] = {
163018,
},
["Armonización de viento"] = {
163019,
},
["Armonización de fuego"] = {
163020,
411650,
},
["Armonización de agua"] = {
163021,
},
["Shattered Hand: Bridge Explosion"] = {
163023,
},
["Asaltante sonriente"] = {
163025,
},
["Esencia vital huida"] = {
163026,
163027,
},
["Canalización de Rompevil"] = {
163028,
},
["Activador de área para esencia vital huida"] = {
163029,
},
["Hacer cola para Asedio del Templo del Reposo del Dragón"] = {
163031,
},
["Hacer cola para Caída de Alamuerte"] = {
163032,
},
["Summon Snowfury (Spawned)"] = {
163033,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["Golpe de escape"] = {
163035,
},
["Salto abajo"] = {
163036,
190857,
190862,
199132,
200948,
200972,
218382,
320569,
431092,
},
["Bubble Effect (Until Canceled)"] = {
163038,
},
["Ráfaga de llamas cosmética"] = {
163039,
163045,
},
["Vitriolo pálido"] = {
163042,
163046,
},
["Seguidor: Magister Krelas"] = {
163043,
},
["Seguidora: Magistrix Serena"] = {
163044,
},
["Paleobomba"] = {
163047,
163051,
},
["Flagelación"] = {
163048,
323654,
337052,
345316,
345569,
349939,
384631,
394757,
394758,
440334,
},
["Invocar hijo de Sethe"] = {
163049,
},
["Enchanted Armaments Spawn"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["Rugido de adrenalina"] = {
163054,
169775,
},
["Fogata morada"] = {
163055,
163056,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["Cultor petrificado"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["Estatua con un gran nivel de detalle"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["Alma de demonio"] = {
163073,
208195,
347765,
1238675,
1238676,
},
["Infección debilitadora"] = {
163074,
278190,
},
["Veteranía"] = {
163076,
},
["Lanzamiento de roca"] = {
163077,
191509,
191530,
},
["Imbuir arma"] = {
163089,
163093,
327332,
327403,
327404,
},
["Permanent Feign Death ( Untrackable) (no Stun)"] = {
163090,
167084,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Orange Gas State (8.00)"] = {
163094,
},
["Imbuido"] = {
163095,
214336,
323463,
332535,
373805,
376128,
384264,
463944,
},
["Enchanted Armament - Periodic"] = {
163096,
},
["Invocar armamento"] = {
163097,
174215,
296035,
296440,
},
["Tomar armas prestadas"] = {
163104,
163117,
163118,
},
["Marcar a chamán acompañante"] = {
163105,
},
["Don't Imbue Aura"] = {
163106,
},
["Cura de Fiona"] = {
163107,
},
["Sulfurius"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Nova de fragmento terroso"] = {
163116,
},
["Velo de las Sombras"] = {
163120,
163133,
163135,
163137,
},
["Tarea pendiente"] = {
163121,
163125,
},
["Guitarra ósea"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Enardecido"] = {
163130,
411754,
1257343,
1257348,
1257349,
1257350,
1271320,
},
["Tomar arma prestada"] = {
163131,
},
["Summon - Paralyzed Herbalist"] = {
163132,
},
["Summon Iron Horde Battlebeast Vehicle"] = {
163139,
163158,
},
["Invocar hongo mental"] = {
163141,
},
["Invocar comecarnes fúngico"] = {
163142,
},
["Desactivar"] = {
163144,
163163,
163346,
171796,
244026,
244027,
244028,
288774,
311672,
332145,
334072,
432242,
447203,
1213891,
1213896,
1213898,
1214041,
1221430,
1221432,
1277830,
1286388,
1291481,
},
["Runa de oscuridad"] = {
163145,
},
["Bruma de esporas"] = {
163147,
},
["Sumo Oracuervos"] = {
163148,
},
["Recuperar una garra"] = {
163150,
},
["Encantar armamento"] = {
163152,
163153,
178168,
},
["Tiger Target Selector"] = {
163154,
163156,
},
["Desaparición de armas activas"] = {
163159,
},
["Abandonar misión"] = {
163161,
163396,
163406,
163449,
164291,
164293,
164486,
165527,
165528,
165539,
165541,
166525,
168936,
169602,
171175,
172137,
172669,
176618,
176621,
176733,
176737,
183836,
185793,
186014,
186149,
186171,
188430,
188826,
199206,
204329,
204759,
204761,
204796,
204797,
204798,
204799,
204800,
204801,
205469,
205539,
205540,
206142,
206719,
206806,
206975,
206976,
207214,
208657,
208995,
208996,
209145,
209146,
210008,
210454,
210455,
211274,
211275,
211598,
211599,
214310,
214365,
214367,
216321,
217388,
218024,
219651,
220474,
221624,
221848,
221849,
221897,
222013,
222055,
222096,
222161,
222184,
222246,
222301,
222315,
223167,
223323,
223489,
224352,
225180,
227957,
229723,
230405,
231076,
231077,
231078,
231079,
231080,
231081,
231082,
231083,
231084,
231085,
231087,
231088,
231091,
231092,
231095,
231096,
231097,
231098,
231099,
231101,
231102,
231103,
231105,
231106,
231107,
231108,
231109,
231110,
231111,
231113,
231116,
231117,
231118,
231119,
231120,
231121,
231122,
231123,
231125,
231126,
231131,
231132,
231134,
231135,
231138,
231139,
231140,
231141,
231148,
231149,
231560,
232042,
233122,
233231,
240129,
240390,
241284,
243577,
243649,
243650,
247210,
250461,
250462,
250587,
251199,
251331,
251534,
251535,
261584,
261585,
262779,
262780,
262792,
263166,
270990,
272387,
273171,
274630,
275694,
290324,
290326,
290327,
290329,
290330,
290331,
300148,
301724,
313456,
316619,
316683,
319969,
321682,
324924,
344683,
344684,
345038,
346563,
346567,
346765,
356887,
398160,
398163,
398164,
398165,
398166,
456343,
1293188,
1293284,
},
["Dragontina ennegrecida"] = {
163164,
163216,
},
["Muelealmas"] = {
163165,
163238,
163239,
163363,
163364,
},
["Encantar arma"] = {
163167,
},
["Escama marfunda"] = {
163168,
163218,
},
["Escama prismática"] = {
163171,
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["Estatua del Buey Negro"] = {
163177,
},
["Dragontina helada"] = {
163179,
163222,
},
["Detección mortal"] = {
163184,
},
["Set Loot"] = {
163185,
},
["Quitina nerubiana"] = {
163186,
163223,
214492,
214493,
214494,
},
["Pausa (1 segundo)"] = {
163187,
},
["Escama de jormungar"] = {
163188,
163224,
},
["Cuero de uñagrieta grueso"] = {
163190,
163225,
},
["Cuero imbuido de cristales"] = {
163191,
163226,
},
["Escamas viles"] = {
163193,
163228,
},
["Llama final"] = {
163194,
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["Pelaje vil"] = {
163195,
163229,
},
["El martillo de Bult"] = {
163197,
},
["Dragontinas abisales"] = {
163202,
163230,
},
["Escamas de cobra"] = {
163203,
163231,
},
["Escamas de viento"] = {
163204,
163232,
},
["Tomando notas"] = {
163207,
164999,
256935,
298877,
314224,
315292,
343476,
473322,
473325,
474260,
474672,
},
["Throw (Garrison Ambient), Axe Sticks"] = {
163213,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["Prisma reflectante"] = {
163219,
163260,
170731,
},
["Garrison Ambient, Axe Sticks, Choose loc"] = {
163221,
},
["Puntos de valor +100"] = {
163227,
},
["Pisotón colosal"] = {
163233,
342898,
},
["Invocar a Moledor de Almas"] = {
163234,
},
["Moler almas"] = {
163235,
},
["On Arrival Despawn"] = {
163237,
},
["Machaque Okk"] = {
163243,
163244,
},
["Roca Negra: Armar prisioneros (H)"] = {
163246,
},
["Recoger cráneos"] = {
163251,
},
["Salir de la cueva"] = {
163255,
},
["Aura de derribo Colmillo helado"] = {
163258,
},
["Garrison, Practice Axe For Players"] = {
163259,
},
["Garrison Ambient, Axe Sticks, Choose loc, For Players"] = {
163261,
},
["Garrison Ambient, Axe Sticks, Near Bull, 10 oclock"] = {
163262,
},
["Roca Negra: Khadgar a la presa"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Aura de ánima del Vacío"] = {
163266,
},
["Reflejo centelleante"] = {
163267,
},
["Campamento Oracuervos"] = {
163268,
},
["Esfera de chi"] = {
163271,
163272,
179124,
179126,
327561,
},
["Trampas de ogro"] = {
163275,
163278,
163279,
163303,
163304,
163305,
163306,
163307,
163390,
163642,
166568,
177395,
},
["Tendones desgarrados"] = {
163276,
163498,
},
["Trampa de ogro"] = {
163277,
177391,
177392,
177396,
},
["Garrison Ambient, Axe Sticks, Near Bull, 7 oclock"] = {
163280,
},
["Garrison Ambient, Axe Sticks, Near Bull, 6 oclock"] = {
163281,
},
["Garrison Ambient, Axe Sticks, Near Bull, 5 oclock"] = {
163282,
},
["Garrison - Target Axe - Lootable"] = {
163285,
},
["Distorsionado Arcano"] = {
163289,
163297,
},
["Naipe de la Luna Negra de Draenor"] = {
163294,
},
["Attach Spell Template"] = {
163298,
},
["Armas transportadas"] = {
163300,
216352,
},
["Rugido del público"] = {
163302,
213697,
213698,
214996,
214998,
336651,
},
["Asalto salvaje"] = {
163312,
163318,
163323,
},
["Roca Negra: Explosión de la presa"] = {
163319,
},
["Yunque de trabajo"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["Aliento de pira"] = {
163332,
163333,
170457,
170458,
},
["Disparo a las tripas"] = {
163334,
167115,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["El Portal Oscuro: Tren de almas"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["Musgo trepador 1"] = {
163347,
},
["Engendro de Vorka"] = {
163348,
},
["Encender la pira"] = {
163349,
},
["Rangari Station Intro"] = {
163350,
163351,
163354,
163355,
},
["Visión de deconstrucción"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["Fragmento Arcano"] = {
163359,
163360,
163365,
163382,
163915,
166192,
166193,
166194,
166195,
166196,
},
["Bombardete"] = {
163362,
},
["El preferido del público"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["Cosechar esporas"] = {
163371,
},
["Volatilidad Arcana"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Bofetada a traición"] = {
163375,
},
["Desfibriladores averiados 9000-XL"] = {
163376,
},
["Gran bum"] = {
163379,
1262513,
1262515,
},
["Abrir la puerta"] = {
163381,
},
["Iktis transition out to hub"] = {
163383,
},
["Emboscada saltarina"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["Invocar a Thaelin"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["Esbirro del público asesinado"] = {
163392,
},
["Carrera resistente"] = {
163393,
},
["Summon - Paralyzed Troop 001"] = {
163394,
},
["Earthworker Backpack"] = {
163398,
},
["Summon - Paralyzed Troop 002"] = {
163401,
},
["Summon - Paralyzed Troop 003"] = {
163403,
},
["Eructar hielo"] = {
163404,
163407,
},
["Sinuosos"] = {
163405,
},
["Molestar"] = {
163408,
274514,
274515,
302893,
457425,
471274,
471276,
1245372,
},
["Suelo congelado"] = {
163409,
215182,
215323,
246264,
261172,
261174,
300715,
300961,
303473,
303518,
303567,
353143,
353144,
387149,
387150,
1306353,
},
["Madriguera de parra de Gorgrond"] = {
163412,
},
["Hachazos y cuchillazos"] = {
163414,
163581,
164588,
164593,
164595,
262308,
263313,
337214,
383873,
383877,
},
["CK Test Transform"] = {
163418,
},
["Reúnete con nosotros en Avanzada Estrella Fugaz: Abandonar misión"] = {
163419,
},
["Evento de Lithic"] = {
163425,
173420,
},
["Acribillado con flechas"] = {
163426,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Invocar a Grulkor"] = {
163428,
163873,
171565,
173158,
},
["Operación minera draenei"] = {
163429,
},
["Avanzada del aserradero"] = {
163736,
163737,
164026,
164028,
171440,
171460,
171868,
171869,
180989,
180991,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["Viento ancestral"] = {
163437,
},
["Aura de viento ancestral"] = {
163438,
},
["Crédito por logro"] = {
163440,
173444,
173445,
173446,
173447,
173451,
},
["Lentes de enfoque prismático"] = {
163441,
170732,
},
["Invocar al Rangari D'kaan"] = {
163442,
},
["Invocar a la Rangari Kaalya"] = {
163443,
},
["Krikka Spawn"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["Cosechar roca negra volátil"] = {
163453,
},
["Transportar roca negra volátil"] = {
163454,
},
["Lanzar mena volátil"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Entrega del viento ancestral"] = {
163462,
},
["Activar a Miall"] = {
163467,
},
["Detener a Miall"] = {
163470,
},
["Poder dominante"] = {
163472,
173151,
},
["Cho'gall Teleport"] = {
163474,
},
["Engendro de Miall"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Show Pale Spawn Points"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
},
["Credit - Dead Fungal Heart"] = {
163481,
},
["Standing Anim"] = {
163482,
},
["Impacto de operación minera draenei"] = {
163484,
},
["Caldera de alquimista - Orquídea"] = {
163486,
167619,
},
["Caldera de alquimista - Loto"] = {
163487,
167618,
},
["Caldera de alquimista - Verbesina"] = {
163488,
},
["Caldera de alquimista - Adelfilla"] = {
163489,
167623,
},
["Caldera de alquimista - Atrapamoscas"] = {
163490,
167617,
},
["Caldera de alquimista - Estelaria"] = {
163491,
167621,
},
["Caldera de alquimista - Saeta"] = {
163493,
167620,
},
["Explosivos de hierro"] = {
163494,
},
["Bomba explosiva"] = {
163500,
189277,
},
["Lanzar bomba explosiva"] = {
163501,
189278,
},
["Runa de angustia"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Abrir: angustia"] = {
163513,
},
["Abrir: sombra"] = {
163514,
},
["Abrir: oscuridad"] = {
163515,
},
["Arrebatar poder"] = {
163517,
},
["Escena: Miall escala la muralla"] = {
163519,
},
["Cancelar"] = {
163520,
202695,
215606,
232606,
345030,
357598,
369041,
369042,
388506,
397202,
406811,
416135,
427372,
439750,
441911,
464987,
464988,
473419,
1215862,
1221471,
1232735,
1232932,
1234298,
1244992,
1290468,
1299623,
},
["Bomba de penumbra apestosa"] = {
163522,
163523,
},
["Iron Bastion Progress A"] = {
163524,
},
["Iron Bastion Progress B"] = {
163525,
},
["Iron Bastion Progress C"] = {
163526,
},
["Iron Bastion Progress D"] = {
163527,
},
["Iron Bastion Progress E"] = {
163528,
},
["Iron Bastion Progress F"] = {
163529,
},
["Iron Bastion Progress G"] = {
163530,
},
["Hechizo de interacción (Cura)"] = {
163531,
},
["Guanteletes de placas Roca Negra"] = {
163536,
163537,
},
["Summon - Ragari"] = {
163542,
},
["Ore Achievement Completed"] = {
163543,
163556,
},
["Aura Arcana"] = {
163546,
298615,
1250712,
1264016,
},
["Ritual Circle Credit A"] = {
163551,
},
["Invocar a Grulkor al final"] = {
163552,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["Ejecutar con mano izquierda"] = {
163558,
},
["Summon - Ragari 002"] = {
163561,
},
["Summon - Ragari 004"] = {
163566,
},
["Summon - Ragari 003"] = {
163567,
},
["Completar el logro"] = {
163569,
},
["Inmunidad astral"] = {
163572,
},
["Seguidor: Morketh Aullaespada"] = {
163574,
},
["Asesino del esclavista"] = {
163577,
},
["Invocar monstruos"] = {
163578,
163595,
163596,
},
["Start Genesaur Fight"] = {
163579,
},
["Alternate Power Bar"] = {
163584,
163585,
},
["Force Player to Summon Monsters"] = {
163588,
},
["Arremetida salvaje"] = {
163589,
},
["Escena: Círculo A del ritual Sethekk"] = {
163591,
},
["El orgullo de Lok-rath: Invocar a Uruk Rajarrivales"] = {
163593,
},
["Lanzamiento de hachuela"] = {
163597,
163598,
173112,
173113,
193265,
212357,
},
["Check Out of Combat"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
},
["Anciano descansando"] = {
163605,
},
["Pisotear el círculo ritual"] = {
163609,
},
["Despellejado"] = {
163614,
},
["Remolino sangriento"] = {
163616,
},
["Iron Bastion Scene"] = {
163618,
},
["Invocar magi"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
},
["Teletransporte de la Alianza"] = {
163627,
226284,
},
["Seguidora: Miall"] = {
163629,
},
["Ping Firestorm Stalker"] = {
163631,
},
["Firestorm V2 - Targeting"] = {
163632,
},
["Monzón de magma"] = {
163633,
},
["Firestorm V2 - Pick Stalker to Fire"] = {
163634,
},
["Firestorm V2 - Missile"] = {
163636,
},
["Cristalería draenei"] = {
163643,
},
["Sentarse y trabajar"] = {
163645,
},
["Invocar a Croman"] = {
163647,
163652,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Escena: Círculo B del ritual Sethekk"] = {
163656,
},
["Escena: Círculo C del ritual Sethekk"] = {
163658,
},
["Update Interactions (Area 150 yds)"] = {
163659,
166555,
},
["Cancel Combat Check Aura"] = {
163660,
},
["La noche de Cho'gall"] = {
163661,
},
["Tajo flamígero"] = {
163662,
163664,
163665,
163668,
163669,
163670,
407544,
407547,
},
["Calor pulsante"] = {
163666,
429740,
429742,
},
["Flamethrower \"Regen\""] = {
163667,
},
["Cancelar transporte de mena"] = {
163673,
},
["Crecimiento cosmético"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Cortando madera"] = {
163681,
283079,
},
["Espalar"] = {
163682,
},
["Paso raudo"] = {
163683,
},
["Ven conmigo, si quieres vivir"] = {
163684,
},
["Prisma"] = {
163686,
235460,
235461,
235462,
235473,
235474,
235475,
},
["Llama vinculada"] = {
163687,
163692,
163694,
},
["Silenciar las máquinas de guerra: Fuego de máquina de guerra"] = {
163688,
},
["Esfera sanguina"] = {
163689,
166591,
},
["Imagen de recompensa por PE"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Prisionero de Tanaan: Encadenado al cuello"] = {
163701,
},
["Restauración súbita"] = {
163705,
},
["Polvo brillante"] = {
163706,
163707,
},
["Fogata vinculada"] = {
163708,
},
["Transportar heno"] = {
163709,
218099,
},
["Disparo brillante"] = {
163710,
},
["Arañazo de garfas"] = {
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
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Summon - Ragari (Exploring The Bloom)"] = {
163718,
},
["Tocar el arpa"] = {
163720,
311139,
346012,
386734,
},
["Item - 2H Weapon Proc Instant Damage"] = {
163721,
},
["Item - 2H Weapon Proc Instant AoE Damage Effect"] = {
163722,
},
["Objeto - Abalorio de proc de invocar guardián"] = {
163727,
},
["Invocar emboscador goren"] = {
163729,
163730,
164893,
},
["Elección entre el aserradero y la arena de entrenamiento"] = {
163731,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["Avanzada de la arena de entrenamiento"] = {
163734,
163735,
164027,
164029,
171462,
171463,
171865,
171866,
180988,
180990,
},
["Aprender especialización de ciudadela: En busca de cebo"] = {
163738,
},
["Aprender especialización de ciudadela: Morador de cuevas"] = {
163739,
},
["Vórtice de tierra"] = {
163743,
},
["Lanzamiento de cenizas"] = {
163745,
},
["Estado de los misiles de fuego desterrados"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Destruir ese muñeco"] = {
163749,
},
["Fuelle de hierro"] = {
163753,
163754,
},
["Madre viuda"] = {
163758,
},
["Mordedura fría"] = {
163759,
163760,
},
["Invocar al explorador Valdez"] = {
163761,
},
["Guardián Escarchalado"] = {
163764,
163766,
},
["Collar de diente de ogro"] = {
163767,
},
["Lanzar pez"] = {
163769,
260533,
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Roca Negra: Cueva a la cresta"] = {
163770,
},
["Sombraluna: La revelación de Ner'zhul"] = {
163772,
},
["Mazo ensangrentado"] = {
163773,
277014,
},
["Cosmetic - Attack Unarmed w/Large Metal Sound (seen only by caster)"] = {
163774,
},
["Cosmetic - Arakkoa Outcast Read Scroll"] = {
163775,
},
["Sobrecalentada"] = {
163776,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Emergen goren del muro vertical"] = {
163779,
},
["Presa Roca Negra: Fase de fuerza"] = {
163783,
},
["Champiñones detonantes"] = {
163784,
},
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["Injured Crewman Healing Tracker"] = {
163788,
},
["Goren escalan un muro"] = {
163789,
},
["Vendar"] = {
163792,
192960,
249236,
354656,
361386,
440056,
441147,
448091,
463444,
1228234,
1238233,
1294297,
1294574,
1303957,
},
["Hongo explosivo"] = {
163793,
163794,
332946,
},
["Silenciar las máquinas de guerra: Invocar máquina de guerra de la Horda de Hierro - Alianza"] = {
163795,
},
["Evasión especial"] = {
163797,
},
["El Portal Oscuro: Ejército amenazante"] = {
163799,
},
["Dispersión de almas"] = {
163800,
163801,
169694,
188495,
188500,
},
["La llegada de la Estrella Oscura"] = {
163805,
},
["El Portal Oscuro: Khadgar detona las bombas"] = {
163806,
},
["El Portal Oscuro: La revelación de Gul'dan"] = {
163807,
},
["Desviar poder"] = {
163812,
163814,
},
["Destruyendo tótem"] = {
163819,
192481,
192952,
200413,
262225,
},
["Soy una carretilla draenei"] = {
163821,
},
["Madriguera de roca de ciempiés"] = {
163824,
},
["Presencia sagrada"] = {
163825,
163826,
},
["Saltar al punto de salto"] = {
163828,
},
["Teletransporte al punto de salto"] = {
163829,
},
["Invocar introducción del cuervo aterrador"] = {
163831,
165007,
243303,
},
["Teletransporte de agujero de gusano"] = {
163833,
163834,
163835,
163836,
163837,
163838,
163839,
163840,
163841,
163842,
207123,
207130,
207131,
207132,
207136,
250796,
299083,
299084,
324031,
},
["Honor del campeón"] = {
163869,
164012,
164107,
164123,
164139,
164151,
164213,
164221,
164407,
164415,
164420,
},
["Pack Talbuk Aura [INTERNAL ONLY]"] = {
163872,
165141,
},
["Uber Mana Regen"] = {
163874,
},
["Talbuk Bridle [INTERNAL ONLY]"] = {
163875,
},
["Muerte de tentáculo"] = {
163877,
},
["C5"] = {
163879,
},
["Sed de sangre de Carapiño"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["Invocar gladiador"] = {
163881,
163899,
},
["Cosmetic - Mushroom Infection"] = {
163889,
163892,
163894,
},
["Launch A Deal With Darkness"] = {
163890,
},
["Techo en colapso"] = {
163891,
},
["Labor Beam"] = {
163893,
},
["Tank Interstitial"] = {
163895,
},
["Labor Beam (Wood)"] = {
163896,
},
["Desprendimiento de rocas"] = {
163897,
163900,
199458,
199460,
295465,
295469,
295534,
302971,
393336,
393350,
393351,
393362,
393386,
1279809,
},
["We Need An Outpost - Abandon"] = {
163901,
163904,
163905,
},
["Rocas aplastantes"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["Haz titilante"] = {
163909,
163910,
163911,
168484,
168486,
},
["Glimmer Beam Visual"] = {
163914,
},
["Capturar bebé goren"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Intro Narrator"] = {
163922,
},
["Colocar bomba de maná"] = {
163928,
245010,
},
["Don't Target Me!"] = {
163932,
},
["Knockback Inclusion Aura"] = {
163934,
},
["Deséame suerte"] = {
163935,
},
["Knockback Targetting"] = {
163937,
},
["Crushing Rock Knockback"] = {
163938,
},
["Suelo ardiente"] = {
163940,
213278,
228910,
228988,
267874,
377542,
401167,
401168,
401170,
401237,
401244,
401249,
403808,
406988,
406989,
413326,
417610,
417631,
417632,
421788,
426629,
426630,
429265,
430532,
},
["Carrier Has Arrived: Summon Thaelin Darkanvil"] = {
163942,
},
["Deshongar: Quemar hongos"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["Acribillador de llamas QR58"] = {
163949,
},
["Llevando cesta de desterrado"] = {
163951,
},
["Llamas de cauterizador"] = {
163955,
163959,
163960,
},
["Crushing Rock Teleport"] = {
163956,
},
["Descarga de esporas"] = {
163957,
440181,
1258893,
},
["Can Use Slam"] = {
163961,
},
["Cancel 163961 on Brute"] = {
163962,
},
["Carrier Has Arrived: Mod Aura Vision - Quest-Specific 1"] = {
163963,
},
["Fire Pillar Steam Timer"] = {
163967,
},
["Estrella de hierro n.º III"] = {
163969,
163971,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["Impacto vil"] = {
163975,
163977,
163978,
186214,
186216,
197613,
197624,
206433,
208426,
423087,
423093,
423097,
},
["Bola vil"] = {
163981,
163982,
163983,
163985,
163986,
},
["Cólera Arcana: Desplazamiento"] = {
163988,
},
["Cólera Arcana: Fortificación"] = {
163989,
},
["Cólera Arcana: Réplica"] = {
163990,
},
["Bilis concentrada"] = {
163991,
163993,
163994,
163995,
1303484,
},
["Bilis rebosante"] = {
163996,
163998,
163999,
164000,
},
["Teletransportador de Auchindoun"] = {
164001,
172653,
172654,
172706,
},
["Marcado: Desplazamiento"] = {
164004,
},
["Marcado: Fortificación"] = {
164005,
},
["Marcado: Réplica"] = {
164006,
},
["A tiro: Desplazamiento"] = {
164007,
},
["A tiro: Réplica"] = {
164008,
},
["Trascender"] = {
164009,
},
["Invocar prevención de emboscador goren"] = {
164011,
},
["Invocar gronn/Rexxar"] = {
164016,
164056,
164085,
},
["Estandarte Grito de Guerra"] = {
164024,
},
["Lumber Mill/ Sparring Arena Choice"] = {
164025,
},
["Roca Negra: Portal de agua de Khadgar"] = {
164031,
},
["Your Base, Your Choice - Abandon"] = {
164032,
164033,
164034,
},
["Shooting Gallery Teleport"] = {
164041,
},
["Taste of Iron Game Aura"] = {
164042,
},
["Cancel Game Aura"] = {
164043,
},
["Nagrand Warriders Encounter: Earth Dust Cloud, Small Trail"] = {
164045,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Pesadilla de Chapman"] = {
164048,
},
["Invocar Mecatrituradora 5000"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Bruma de esporas rojas"] = {
164057,
},
["Rumble 2"] = {
164060,
},
["Activar estrella de hierro"] = {
164062,
168500,
},
["A tiro: Fortificación"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["Embate eléctrico"] = {
164072,
164073,
},
["Resonancia destructiva: Desplazamiento"] = {
164075,
164086,
},
["Resonancia destructiva: Fortificación"] = {
164076,
164088,
},
["Resonancia destructiva: Réplica"] = {
164077,
164096,
},
["Golpe hidráulico"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Llevando crisol"] = {
164083,
},
["Llenar medidor de petróleo"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Cancel Summons"] = {
164098,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Shredder Ride Vehicle"] = {
164101,
},
["Holding Spear"] = {
164104,
164121,
},
["Estilo Bocaguerra"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["Humo de arma"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["Goren comecristales"] = {
164129,
},
["Invocar - Espíritu de Auchindoun"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["Venganza de Vaandaam"] = {
164133,
164134,
164135,
164136,
},
["Llevando armas"] = {
164137,
},
["Kill Credit Anima"] = {
164138,
},
["Quest Object Interact"] = {
164141,
},
["Restos de trituradora"] = {
164142,
},
["Presteza de Sasha"] = {
164143,
164144,
164145,
},
["Disparo mortal de Kash'drakor"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Generar restos de trituradora"] = {
164157,
},
["Garrison - Attack - Stage 2 - Assign Invasion Kill Credit"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["Flagelo de Hewing"] = {
164163,
},
["Accept Quest"] = {
164164,
164165,
164289,
164292,
},
["Esclavitud"] = {
164166,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Misil de restos de trituradora"] = {
164172,
164184,
164185,
},
["Slavemaster Broon Phasing"] = {
164174,
},
["BFC9000"] = {
164175,
},
["Marca de caos: Desplazamiento"] = {
164176,
},
["Marca de caos: Fortificación"] = {
164178,
},
["Bomba Roca Negra"] = {
164183,
164187,
164188,
164236,
164237,
164238,
168102,
168112,
168118,
168370,
168373,
168386,
169013,
169014,
169015,
169016,
},
["Elemental esclavizado"] = {
164190,
},
["Marca de caos: Réplica"] = {
164191,
},
["50 000 voltios"] = {
164192,
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["Etiqueta de cohete destructor G-14"] = {
164196,
},
["Cohete destructor G-14"] = {
164197,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["Vuelo de la ciudadela a Talador"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
177101,
},
["And Justice for Thrall: Play Cinematic on Gorehowl w/o Teleport"] = {
164205,
177082,
},
["Justicia para Thrall: final del vídeo 02 - Teletransporte a las Rocas de Profecía"] = {
164208,
},
["A cubierto"] = {
164209,
164210,
164211,
1233904,
},
["Prole de garráptero"] = {
164212,
},
["Anulación de Akaani"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["Lobo de guerra Lobo Gélido"] = {
164222,
},
["Ilusión de Y'kish"] = {
164223,
164229,
164230,
},
["Embozo ilusorio"] = {
164226,
},
["Nova de fuerza: Desplazamiento"] = {
164232,
164252,
},
["Flechas ardientes"] = {
164234,
164628,
164632,
164635,
166186,
166805,
166903,
172810,
},
["Nova de fuerza: Fortificación"] = {
164235,
164253,
},
["Achivement Credit"] = {
164239,
164711,
164737,
176251,
176322,
176326,
176328,
176331,
178379,
187045,
188429,
358178,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["Heridas hemorrágicas"] = {
164241,
},
["Living Mushroom L1 VISUAL"] = {
164245,
},
["Rejuvenating Mushroom L1 VISUAL"] = {
164246,
},
["Dar objeto - Informe de Shelly"] = {
164249,
},
["Invocar vehículo subterráneo goren"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["Patada de pie grande"] = {
164251,
276992,
},
["Demonio derribado"] = {
164256,
164267,
},
["Contratar a Ka'la de los Lobo Gélido"] = {
164268,
},
["Llevar la lucha a Nagrand: Vuelo de la ciudadela de la Alianza a Nagrand"] = {
164269,
},
["Pisotón de túnel"] = {
164270,
},
["Vilificado"] = {
164274,
237582,
239407,
},
["Corteza quebradiza"] = {
164275,
177091,
},
["Invocar cristal estropeado"] = {
164277,
},
["Tromba de flechas dentadas"] = {
164278,
164370,
164371,
164373,
164374,
164648,
166896,
166914,
166923,
},
["Explosión de calor"] = {
164280,
395541,
395542,
395543,
395544,
},
["Misión: Fin de la corrupción"] = {
164281,
},
["Gul'dan's Prison: Summon Aura A"] = {
164282,
},
["Gul'dan's Prison: Summon Aura B"] = {
164283,
},
["Gul'dan's Prison: Summon Aura C"] = {
164284,
},
["Transición de Perno"] = {
164285,
},
["Summon Felbreaker A"] = {
164286,
},
["Summon Felbreaker B"] = {
164287,
},
["Summon Felbreaker C"] = {
164288,
},
["Crecimiento descontrolado"] = {
164290,
164294,
164295,
164296,
164302,
164306,
164375,
164554,
164556,
},
["Invocar aberración Arcana desplazante"] = {
164299,
},
["Invocar aberración Arcana reforzada"] = {
164301,
},
["Invocar aberración Arcana replicante"] = {
164303,
},
["Felbreaker Soul FX"] = {
164308,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
178838,
},
["Kickback Targetting"] = {
164312,
},
["Contratar a Daleera Dienteluna"] = {
164316,
},
["Llevar la lucha a Nagrand: Vuelo de la ciudadela de la Horda a Nagrand"] = {
164317,
},
["Crear disfraz Sargerei"] = {
164321,
},
["Comulga con Drek'Thar"] = {
164326,
},
["Maldición de Sethe"] = {
164329,
},
["Disfraz de goren"] = {
164332,
172033,
175832,
183110,
},
["Impacto de la maldición de Sethe"] = {
164335,
},
["Teletransporte a Desplazamiento"] = {
164336,
},
["Cólera de Teron'gor"] = {
164338,
},
["Túnel subterráneo"] = {
164339,
},
["Inmunidad de Rompevil"] = {
164344,
},
["Dar objeto: pelambre perfecta"] = {
164345,
},
["Hatred Undying: Completion Spell"] = {
164346,
},
["Invocar a Burrian Partecarbón"] = {
164347,
166725,
},
["Disfraz Sargerei"] = {
164352,
164353,
164354,
176567,
176568,
176569,
},
["Aliento reseco"] = {
164357,
},
["Órdenes imperiales"] = {
164358,
},
["Recolectando pelambre de lobo"] = {
164365,
},
["Call of the Void Complete"] = {
164372,
},
["Haz de Rompevil"] = {
164376,
164510,
164511,
},
["Lucha 1"] = {
164377,
},
["Llevar cristal"] = {
164379,
179875,
250309,
408554,
408568,
},
["Canalizar hacia cristal"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["Colocar bomba de fuego"] = {
164385,
},
["Globule Cosmetics"] = {
164391,
},
["Cancel Channeling"] = {
164393,
},
["Equipaje de vagoneta de la ciudadela"] = {
164395,
},
["Cuerda izquierda de vagoneta de la ciudadela"] = {
164400,
},
["Invocar - Espíritu defensor"] = {
164401,
164402,
164404,
164405,
},
["Descarga de flechas Aullaguerra"] = {
164403,
},
["Ignición Aullaguerra"] = {
164406,
},
["Locura del Desollabrazos"] = {
164409,
164412,
164413,
164414,
},
["Justicia de Jonaa"] = {
164416,
164417,
164418,
164419,
},
["Cuerda derecha de vagoneta de la ciudadela"] = {
164422,
},
["Pera voladora"] = {
164423,
},
["Fogata de Desollabrazos"] = {
164424,
164425,
164430,
164431,
164432,
},
["Provocación temeraria"] = {
164426,
},
["Invocar a Vexin"] = {
164433,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["Explosión de pera"] = {
164435,
},
["Invocar glóbulo acuoso"] = {
164437,
},
["Dar una patada"] = {
164440,
170014,
170015,
170029,
170030,
170059,
170062,
184447,
189468,
190709,
193853,
209989,
},
["Canalizar escudo"] = {
164442,
},
["Explosión de fango"] = {
164447,
},
["Garrison - Update Conditional Spawns"] = {
164451,
},
["Palabra de las Sombras: locura"] = {
164452,
335467,
471800,
},
["Quitarse disfraz de goren"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Empuñar espada"] = {
164455,
214969,
},
["Veneno vil"] = {
164462,
173965,
173968,
186542,
188189,
205096,
},
["Summon - Qiana Moonshadow - Pale Fight"] = {
164473,
},
["Afilar garras"] = {
164474,
},
["Forma felina presta"] = {
164476,
},
["Summon Anima Flight to Outpost"] = {
164477,
166580,
},
["Fauces purulentas"] = {
164478,
171526,
},
["Invocar brujo"] = {
164483,
},
["Pisotón de Machacamiedo"] = {
164489,
},
["Invocar glóbulos"] = {
164490,
},
["Siesta"] = {
164495,
466728,
},
["Instantly Despawn Personal Phase"] = {
164496,
165853,
165854,
165910,
172128,
173046,
177800,
280048,
280138,
},
["Ciudadela: mina"] = {
164500,
},
["Garrison - Attack - Stage 3 - Exit - Clean Up Units"] = {
164503,
},
["Arrodillarse y sanar"] = {
164505,
174609,
255727,
272673,
307389,
},
["Invocar baba de alquitrán"] = {
164509,
164528,
164529,
164534,
},
["Summon NPCs - Lieutenant A"] = {
164514,
164516,
},
["Summon NPCs - Lieutenant B"] = {
164515,
164517,
179716,
},
["Summon NPCs - Durotan"] = {
164518,
164519,
},
["Summon NPCs - Orgrim"] = {
164520,
164521,
},
["Summon NPCs - Everyone + Credit"] = {
164522,
},
["Summon NPCs - Boat"] = {
164523,
164524,
},
["Test Shot"] = {
164525,
},
["Garrison - Goren scoot back"] = {
164526,
},
["Dark Portal: Power Spires N"] = {
164530,
},
["Hoja de canto"] = {
164532,
164533,
},
["Iniciar conversación"] = {
164536,
164537,
170763,
170787,
171090,
171122,
175319,
175320,
175322,
175323,
175324,
175325,
175326,
175327,
175775,
175776,
177682,
177683,
177685,
177700,
195073,
195085,
196954,
198417,
201962,
201964,
201966,
201968,
201969,
201970,
201974,
201975,
201978,
201985,
212441,
212442,
212443,
212444,
212445,
222500,
222525,
234102,
234307,
243326,
243571,
253292,
253293,
257353,
257360,
257361,
257362,
257365,
258729,
258769,
262222,
262258,
270135,
270138,
277127,
289130,
289136,
289455,
290018,
290126,
301801,
301932,
301967,
302785,
304195,
318288,
318290,
318291,
318292,
320643,
323934,
325198,
325199,
325200,
332715,
340775,
341211,
342336,
343471,
344256,
344409,
352437,
352770,
352989,
352990,
386447,
386455,
386456,
386457,
386459,
386461,
386463,
386464,
386465,
386466,
386467,
386468,
386469,
386470,
386471,
400876,
401035,
401149,
404237,
404345,
404346,
404347,
404348,
404349,
404350,
404351,
404352,
404353,
404354,
404985,
404986,
404987,
404988,
410697,
410986,
413603,
413604,
413673,
413674,
415931,
415937,
415959,
416027,
418302,
418304,
418307,
418310,
428686,
429511,
429795,
429813,
448901,
448902,
448905,
448907,
448908,
448911,
448913,
448916,
448982,
448985,
448989,
449780,
449781,
449782,
449783,
449784,
449785,
452907,
452937,
452939,
452998,
453025,
453832,
453833,
453834,
453835,
458261,
1219014,
1244028,
},
["Toque vil"] = {
164540,
181321,
},
["Colapsar portal"] = {
164541,
},
["Invocar prototipo de trituradora de la Horda de Hierro"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["More Lazy Peons: Summon Motivated Peon"] = {
164552,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Aura montada"] = {
164557,
},
["Dismounted Aura"] = {
164558,
},
["[DNT] Cosmetic - Heart & Shy State"] = {
164559,
},
["Kill Credit - Baros Runs to Barracks"] = {
164560,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Desintegración electromagnética"] = {
164563,
164594,
164596,
},
["Hechizo de ganancia de moneda de PDI de la Legión"] = {
164565,
},
["Hattock Backup Kill Credit"] = {
164566,
},
["_JKL Swap Locations Test"] = {
164580,
},
["Send Personal Phase Begin Event On Periodic"] = {
164584,
},
["Invocar triturador Ango'rosh"] = {
164591,
},
["Invocar a Hansel Manospesadas"] = {
164599,
164654,
},
["Garras afiladas"] = {
164600,
202110,
204056,
204061,
204155,
210637,
268517,
268525,
279943,
303080,
394465,
441315,
472524,
},
["Poni perplejo"] = {
164601,
},
["Dar objeto"] = {
164602,
262339,
264008,
304676,
304714,
346365,
},
["Draenor Master Alchemist"] = {
164606,
},
["Ponipistola"] = {
164607,
},
["Seguidor: Regocibot 8000"] = {
164608,
},
["Foso Sangrante: Resistencia"] = {
164609,
},
["Foso Sangrante: Rastro de llamas"] = {
164611,
},
["Seguidora: Vivianne"] = {
164614,
},
["Canalizar llamas"] = {
164615,
164616,
},
["Llamas detonantes"] = {
164617,
164618,
167701,
},
["Vides espinosas"] = {
164621,
},
["Adam's - Test Explosion Spell"] = {
164622,
},
["Gul'dan"] = {
164623,
206500,
207728,
208903,
210277,
210969,
211101,
211162,
212029,
227260,
227290,
227398,
227399,
227400,
227401,
227639,
227682,
231228,
232852,
},
["Cabezazos furiosos"] = {
164624,
164627,
164629,
},
["Beneficio a distancia"] = {
164626,
},
["Summon Qiana Moonshadow 001 (Follower Quest)"] = {
164640,
},
["Aguas infestadas"] = {
164642,
164644,
291545,
295852,
296028,
296029,
296030,
297174,
305401,
},
["Activar Kimzee"] = {
164647,
},
["Summon Luuka (Follower Quest)"] = {
164649,
},
["Invocar demonio"] = {
164650,
180284,
202949,
209986,
210077,
224482,
243354,
243412,
243413,
243414,
243415,
243417,
243418,
243420,
243421,
243422,
243423,
243424,
463942,
465780,
465781,
},
["Presencia de Iyu"] = {
164651,
},
["Canalizar hacia municiones de asedio"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["Colisión infernal"] = {
164655,
190433,
190470,
194641,
194642,
194643,
194644,
194646,
194648,
194649,
194650,
195142,
195143,
200956,
239649,
},
["Golpe vil"] = {
164656,
179652,
186271,
188105,
190223,
191132,
204092,
205818,
211744,
211745,
219065,
220854,
222617,
222620,
236491,
236737,
239276,
240151,
240276,
240279,
432597,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Alliance"] = {
164664,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Horde"] = {
164666,
},
["Bounty of Bladespire Credit"] = {
164668,
},
["Evento de Thaelin"] = {
164677,
},
["El Portal Oscuro: Evento de enanos"] = {
164678,
},
["Eclipse oscuro"] = {
164685,
164686,
164704,
164705,
164706,
164710,
164974,
361548,
362276,
362806,
370814,
},
["Tiro maldito"] = {
164687,
164688,
173846,
},
["Bandera de evento de Thaelin"] = {
164691,
},
["Trigger Thaelin"] = {
164692,
},
["Runa lunar 1"] = {
164693,
},
["Runa lunar 2"] = {
164695,
},
["Runa lunar 3"] = {
164696,
},
["Furia de Auchindoun"] = {
164703,
},
["Cólera de Liadrin"] = {
164707,
164708,
},
["Parras nocivas"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Cancel Brittle Bark"] = {
164718,
},
["Cancel Petrified Bark"] = {
164719,
},
["Tripulante herido"] = {
164720,
},
["+3 p. en minería y desuello."] = {
164722,
},
["Golpes cortantes"] = {
164730,
164731,
164732,
164733,
164734,
164735,
},
["Piezas preciosas pulverizadas"] = {
164738,
},
["Bilis rodante"] = {
164740,
164741,
164742,
164743,
170824,
460023,
},
["Bilis residual"] = {
164744,
164745,
},
["Devorador carroñero"] = {
164746,
},
["Salir del Vacío Abisal"] = {
164747,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Escupir entrañas"] = {
164750,
},
["Teletransporte a Fortificación"] = {
164751,
},
["unused"] = {
164752,
},
["Impacto ígneo"] = {
164760,
164762,
164763,
168379,
270200,
296392,
296442,
},
["Magma volátil"] = {
164771,
164773,
164774,
164775,
164776,
164804,
462983,
},
["Ráfaga de fuego"] = {
164783,
164785,
164786,
164787,
},
["Descarga ígnea"] = {
164793,
164794,
164795,
253666,
253667,
275789,
},
["Invocar enano"] = {
164799,
},
["Invocar humano"] = {
164800,
},
["Invocar pandaren"] = {
164801,
},
["Invocar caballo de carga"] = {
164802,
281192,
281193,
},
["Azotador de Gorgrond"] = {
164806,
},
["Teletransporte a Réplica"] = {
164810,
},
["Torreta Roca Negra"] = {
164813,
167682,
},
["Fire Crossbow at Target"] = {
164816,
164825,
168476,
168480,
168542,
168543,
172648,
},
["Invocar quimera"] = {
164824,
},
["Fire Bow at Target"] = {
164826,
},
["Fire Crossbow at Ground"] = {
164827,
},
["Invocar orco de sabor"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["Seguidor: Rangari Kaalya"] = {
164832,
},
["Tromba de hojas"] = {
164834,
164836,
165113,
172714,
172715,
275767,
275768,
338490,
338508,
441513,
441515,
},
["Aullido sanguinario"] = {
164835,
372553,
},
["Vapuleo salvaje"] = {
164837,
173374,
173375,
173376,
447429,
447439,
447443,
},
["Luz cegadora potenciada"] = {
164838,
},
["Boleadora dentada"] = {
164839,
171134,
},
["Hoz del honrado"] = {
164840,
},
["Escudo de Ereduun"] = {
164853,
},
["Salto de ogro"] = {
164854,
},
["Superviviente"] = {
164856,
164857,
169612,
194347,
194348,
391011,
1306651,
},
["Fase de Zamaya completada"] = {
164859,
164861,
},
["Entrega de moneda de la Alianza x25"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["Efecto de caída de salto de ogro"] = {
164868,
165096,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["Invocar guardia de la garra de Terokkar"] = {
164873,
164874,
164875,
164876,
},
["Foso Sangrante: Ojo de Kilrogg"] = {
164877,
},
["Vórtice de sangre"] = {
164881,
164883,
165151,
},
["Lanzar huevo de goren"] = {
164884,
},
["Polen de horripétalo"] = {
164885,
164886,
},
["Holy Channeling Test"] = {
164890,
},
["Invocar atacante cuerpo a cuerpo"] = {
164891,
},
["Invocar atacante taumaturgo"] = {
164892,
},
["Invocar tótem de viento llameante"] = {
164896,
},
["Invocar a cazador de las Sombras Ukambe"] = {
164898,
165056,
},
["Viento llameante"] = {
164899,
164903,
},
["Invocar a Jasper Vil"] = {
164900,
165060,
},
["Flagelo de lava"] = {
164901,
164956,
},
["Sujetando arma de asta"] = {
164902,
},
["Transformar: Desterrado esclavizado"] = {
164905,
165033,
},
["Pirocarga"] = {
164906,
164908,
164909,
},
["Tajo del Vacío"] = {
164907,
224723,
251034,
315746,
316439,
408422,
408425,
408429,
408431,
408435,
1252089,
1263440,
1263484,
1263492,
1263494,
},
["Impacto cinético"] = {
164915,
164917,
164918,
},
["Sumidero"] = {
164924,
164926,
164927,
164928,
1226550,
1226576,
},
["Pozo de lodo"] = {
164939,
164940,
164941,
164942,
},
["Vida hendiente"] = {
164943,
164964,
},
["Tormenta sucia"] = {
164944,
164945,
164946,
164947,
164948,
165269,
},
["Descarga terránea"] = {
164951,
164952,
164953,
250586,
409016,
},
["Rumble 3 (Impact)"] = {
164954,
},
["Ride Vehicle/Maintain Summon"] = {
164968,
},
["Aliento robado"] = {
164969,
169291,
181366,
},
["Espinas danzantes"] = {
164973,
169571,
173762,
},
["Elección del jugador"] = {
164977,
165001,
176719,
176720,
191811,
191814,
197124,
197135,
197143,
197999,
198000,
198257,
198430,
198431,
198902,
198922,
199411,
199654,
199699,
199700,
199985,
199992,
201092,
201343,
201344,
203654,
205790,
213702,
219907,
222871,
222877,
223033,
223050,
223051,
223196,
223244,
223261,
223300,
223393,
223569,
223720,
223833,
226031,
226320,
226346,
226384,
226401,
226500,
226503,
226513,
226596,
226601,
226684,
226688,
226729,
226752,
226771,
229720,
305226,
311061,
1226829,
1238790,
1242858,
1244230,
1244231,
1244232,
1244233,
1244234,
1285599,
1310084,
1310085,
1310107,
1310109,
1310111,
1310112,
1310113,
1310114,
1310115,
1310632,
},
["Posada"] = {
164980,
164981,
165002,
165003,
176708,
176709,
176712,
176713,
180997,
181000,
},
["Puesto comercial"] = {
164982,
164983,
165004,
165006,
176710,
176711,
176715,
176716,
180996,
180998,
},
["Círculo de poder natural"] = {
164984,
164985,
},
["Darkscryer's Dome FX Beam"] = {
164986,
},
["Círculo de espinas"] = {
164987,
},
["Cosmetic Swirl State"] = {
164988,
},
["Volando voy, volando vuelvo"] = {
164995,
},
["Himno de fuego"] = {
164998,
165204,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["Manifestar rocío"] = {
165011,
},
["Seguidor: Ang'kra, la alquimista"] = {
165012,
},
["Crear líquido viviente"] = {
165014,
165015,
},
["Sujetar araña cadáver"] = {
165016,
},
["Ride Vehicle Cancel"] = {
165018,
},
["Glifo de La Tormenta"] = {
165020,
},
["Invocar cañón corto"] = {
165022,
},
["Invocar efigie ilusoria"] = {
165025,
165107,
},
["Colocar efigies ilusorias"] = {
165026,
165110,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["Escoltando con Maraad"] = {
165032,
},
["Estornudo helado"] = {
165034,
},
["Congelación cerebral"] = {
165035,
190446,
190447,
205423,
231584,
278813,
280605,
},
["Aura de fase de revelación de Kilrogg"] = {
165052,
},
["Cancel Phase Aura"] = {
165053,
},
["Succión oscura"] = {
165059,
},
["Foso Sangrante: Ejército escurridizo"] = {
165061,
},
["Tastes Like Chicken: Quest Complete"] = {
165066,
},
["Kure's Chamber - Summon Bunny Controller"] = {
165067,
},
["Enriquecer charco"] = {
165068,
},
["Bunny Controller Spell"] = {
165069,
},
["Reverse Cast Summon Camo Outcast"] = {
165070,
},
["Invocar desterrado camuflado"] = {
165071,
},
["Ofensiva de ejército"] = {
165072,
},
["Convencer al pisallanuras joven"] = {
165073,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 01"] = {
165074,
},
["New Babies: Quest Completion - Summon Oli"] = {
165075,
},
["Ciudadela: Jardín de hierbas"] = {
165077,
},
["New Babies: Quest Completion - Summon Vera"] = {
165079,
},
["Fruitful Ventures: Mod Aura Vision - Quest-Specific 1"] = {
165080,
},
["Elekk triste"] = {
165081,
},
["Cerrar fase personal"] = {
165084,
230147,
},
["Fragmentos de carámbano"] = {
165085,
165086,
},
["Ha venido Iyu"] = {
165087,
},
["Santuario congelado"] = {
165090,
},
["Mod Scale -20%"] = {
165091,
},
["Aliento virulento"] = {
165093,
},
["Decimatus Transform"] = {
165095,
},
["Oscuridad infinita"] = {
165102,
268309,
313039,
313040,
313041,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["Cadena a pie derecho del gronn"] = {
165105,
},
["Cadena a pie izquierdo del gronn"] = {
165106,
},
["Cadena a brazo izquierdo del gronn"] = {
165108,
176002,
},
["Cadena a brazo derecho del gronn"] = {
165109,
176003,
},
["SMV - Garrison - Alliance - Bind"] = {
165111,
},
["Wandering Spirit Dummy"] = {
165112,
},
["Shadowy Ghost Visual"] = {
165114,
173216,
},
["Ping Hataaru - First Crystal"] = {
165118,
},
["Ping Hataaru - Finished"] = {
165119,
},
["Traje de goren"] = {
165120,
},
["Ráfaga venenosa"] = {
165123,
426350,
428450,
1289275,
1290774,
1291594,
1292476,
1303366,
1306230,
},
["Zarcillos de arrastre"] = {
165124,
165125,
165130,
165147,
},
["Deja de transportar un cristal"] = {
165126,
},
["Maldición de Krong"] = {
165134,
},
["Inanición"] = {
165135,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 02"] = {
165136,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 03"] = {
165137,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 04"] = {
165139,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 05"] = {
165140,
},
["Play Client-Side Scene: Rexxar's Arrival"] = {
165149,
},
["Barrido de lava"] = {
165152,
},
["Tirar pescado al dragón"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["Teletransporte al Trono de los Elementos"] = {
165158,
},
["Garrison - Has Mug"] = {
165159,
},
["New Babies: Quest Completion Digrem Knocked Down"] = {
165160,
},
["Sujetar pescado"] = {
165163,
},
["Summon Portal and Force Cast Summon Drek'Thar"] = {
165165,
},
["Overgrown Outpost - Ignore Movement Force"] = {
165167,
},
["Armonización espectral"] = {
165170,
},
["Neblina espectral"] = {
165171,
165235,
165801,
165869,
},
["Tonadilla de victoria de la Alianza"] = {
165174,
165176,
},
["En los bulbos"] = {
165177,
},
["Filo del Vacío"] = {
165178,
165181,
165675,
166123,
166128,
},
["Recoger mena"] = {
165184,
},
["Talismán Garrasangre"] = {
165185,
},
["Mena prístina"] = {
165186,
},
["El Cristal de Hataaru se activa"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["Maldición de Kor'lok"] = {
165192,
},
["Zarcillo de arrastre"] = {
165198,
},
["Plantar atrapamoscas viñaespina"] = {
165199,
},
["Tugging Tendril - Death"] = {
165200,
},
["Chirrido desorientador"] = {
165203,
220060,
1238294,
1252805,
},
["Misil de cristal de Hataaru"] = {
165205,
},
["Dentellada de pescado"] = {
165207,
},
["Garras malsanas"] = {
165208,
316226,
1256584,
1256586,
},
["Impacto de cristal de Hataaru"] = {
165212,
},
["Crecimiento enfurecido"] = {
165213,
169486,
},
["Invocar arquitecto"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
},
["Visión de vínculo"] = {
165218,
},
["Rompepiedra"] = {
165220,
165224,
165250,
405075,
405219,
405225,
405286,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["Infusión ardiente"] = {
165223,
},
["Vapores de atrapamoscas"] = {
165226,
165227,
},
["Lanza de acechagronns"] = {
165228,
},
["Seguidor: Ang'kra, la alquimista - ALIANZA"] = {
165229,
},
["Invocar tabernero"] = {
165240,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["Champiñones infinitos"] = {
165244,
165245,
427328,
},
["Precast / Cast Test Missile"] = {
165251,
},
["Llevar cubo (lleno)"] = {
165254,
},
["Invocar hidra arguiana enferma"] = {
165256,
},
["Escape Arena Credit"] = {
165265,
},
["Summon - Pippers (Portal)"] = {
165273,
},
["Summon - Garrison Laborer 001 (Portal)"] = {
165274,
},
["Summon - Assistant Brightstone 002 (Portal)"] = {
165275,
},
["Summon - Garrison Laborer 003 (Portal)"] = {
165276,
},
["Summon - Garrison Laborer 004 (Portal)"] = {
165277,
},
["Summon - Starfall Sentinel 001 (Portal)"] = {
165278,
},
["Invocar torreta apexis"] = {
165279,
},
["Summon - Delas Moonfang (Portal)"] = {
165280,
},
["Invocar - Pila de madera"] = {
165281,
165285,
},
["Garrison - Dwarf Male - Carrying Lumber"] = {
165284,
},
["Erupción solar"] = {
165287,
165288,
309305,
309308,
309310,
309311,
},
["Kill Credit - Portal Opens (Back Up)"] = {
165289,
},
["Cosmetic - Emote Eat"] = {
165290,
},
["Transform - Archmage Khadgar - Raven Form"] = {
165291,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Rifle"] = {
165292,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Dynamite"] = {
165293,
},
["Dummy Aura - See Khadgar (Opening Portal)"] = {
165294,
},
["Cancel Dummy Aura - Dummy Aura - See Khadgar (Opening Portal)"] = {
165295,
},
["Rejilla ígnea"] = {
165296,
165297,
},
["Invocar grifo"] = {
165301,
199492,
199691,
252838,
262018,
262048,
277166,
302683,
322432,
332912,
},
["Investigación: Tinta de medianoche"] = {
165304,
},
["Comulgar con Nobundo"] = {
165306,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Bottle"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
165877,
171058,
},
["Atacando con tierra"] = {
165318,
165322,
},
["Cría de polilla relumbrante"] = {
165319,
},
["Tempestad tormentosa"] = {
165329,
165330,
1281841,
1281897,
1281900,
},
["Controlador de evento de aparición ola 1"] = {
165335,
},
["Item - Warrior T17 Arms 4P Bonus"] = {
165336,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["Maestro de escudos"] = {
165340,
},
["Item - Warrior T17 Arms 2P Bonus"] = {
165345,
},
["Sueño de dragón"] = {
165347,
},
["Barril de cerveza de Hemet"] = {
165348,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["Agente de desenfreno"] = {
165350,
},
["Item - Warrior T17 Protection 4P Bonus"] = {
165351,
},
["Item - Monk T17 Brewmaster 4P Bonus"] = {
165352,
},
["Item - Monk T17 Brewmaster 2P Bonus"] = {
165353,
},
["Reflejos prestos"] = {
165356,
},
["Remolino perforador"] = {
165371,
165373,
165384,
165385,
},
["Defense System Trigger Aura"] = {
165382,
},
["Locura abisal"] = {
165388,
},
["Item - Monk T17 Windwalker4P Bonus"] = {
165402,
},
["Item - Monk T17 Windwalker2P Bonus"] = {
165403,
},
["Item - Monk T17 Mistweaver 2P Bonus"] = {
165404,
},
["Lanzar Hojas de sierra"] = {
165405,
},
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["Anomalía Arcana"] = {
165412,
165413,
165414,
441959,
452865,
1225330,
1225332,
1225561,
1225563,
1225586,
1227776,
},
["Traer animal"] = {
165417,
},
["SpecialUnarmed With Earth"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["Disparar ballesta"] = {
165426,
182106,
276657,
377722,
},
["Engendro sombrío"] = {
165428,
296844,
297007,
},
["Invocar - Talbuk de Hadafeliz"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["Item - Druid T17 Feral 4P Bonus"] = {
165432,
},
["Item - Druid T17 Balance 2P Bonus"] = {
165433,
},
["Vuelve con K'ara"] = {
165434,
},
["Unión de las Sombras"] = {
165435,
165436,
},
["Item - Druid T17 Restoration 2P Bonus"] = {
165437,
},
["Item - Paladin T17 Holy 2P Bonus"] = {
165438,
},
["Item - Paladin T17 Retribution 4P Bonus"] = {
165439,
},
["Item - Paladin T17 Retribution 2P Bonus"] = {
165440,
},
["Larry Test Polymorph Turret"] = {
165444,
},
["Item - Paladin T17 Protection 2P Bonus"] = {
165446,
},
["Barricada de fe"] = {
165447,
},
["Item - Warlock T17 Affliction 2P Bonus"] = {
165448,
},
["Item - Warlock T17 Affliction 4P Bonus"] = {
165449,
},
["Item - Warlock T17 Demonology 2P Bonus"] = {
165450,
},
["Item - Warlock T17 Demonology 4P Bonus"] = {
165451,
},
["Item - Warlock T17 Destruction 4P Bonus"] = {
165452,
},
["Item - Warlock T17 Destruction 2P Bonus"] = {
165455,
},
["Investigación: Tinta de león"] = {
165456,
},
["Item - Mage T17 Fire 2P Bonus"] = {
165458,
},
["Item - Mage T17 Fire 4P Bonus"] = {
165459,
},
["Investigación: Tinta de fuego de jade"] = {
165460,
},
["Investigación: Tinta celestial"] = {
165461,
},
["Investigación: Tinta fulgurante"] = {
165463,
},
["Investigación: Tinta etérea"] = {
165464,
},
["Investigación: Tinta del mar"] = {
165465,
},
["Investigación: Tinta Fangonegro"] = {
165466,
},
["Investigación: Tinta onírica"] = {
165467,
},
["Item - Mage T17 Frost 4P Bonus"] = {
165469,
},
["Item - Mage T17 Frost 2P Bonus"] = {
165470,
},
["Item - Mage T17 Arcane 2P Bonus"] = {
165475,
},
["Item - Mage T17 Arcane 4P Bonus"] = {
165476,
},
["Item - Rogue T17 Combat 4P Bonus"] = {
165478,
},
["Item - Rogue T17 Combat 2P Bonus"] = {
165480,
},
["Item - Rogue T17 Subtlety 2P Bonus"] = {
165482,
},
["Drama máximo"] = {
165483,
},
["Polvo somnífero"] = {
165488,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["Directa"] = {
165491,
177292,
280115,
},
["Invocar a Rexxar"] = {
165492,
165493,
166696,
166703,
167374,
167375,
168957,
220816,
284457,
285773,
285775,
460247,
460306,
},
["Invocar Cortador"] = {
165496,
165709,
165725,
},
["Esfera de sol"] = {
165497,
165498,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["Eructo relámpago"] = {
165502,
165503,
},
["Micena rejuvenecedora"] = {
165504,
},
["Furia de garra"] = {
165506,
165507,
178703,
268739,
268741,
268744,
456255,
},
["Arrollar"] = {
165508,
166828,
181510,
197943,
197946,
197947,
287481,
329774,
463819,
463828,
463842,
1226101,
},
["Hojas rápidas"] = {
165509,
},
["Riecráneos"] = {
165512,
},
["Item - Rogue T17 Subtlety 4P Bonus"] = {
165514,
},
["Item - Rogue T17 Assassination 2P Bonus"] = {
165516,
},
["Item - Hunter T17 Beast Mastery 2P Bonus"] = {
165517,
},
["Item - Hunter T17 Beast Mastery 4P Bonus"] = {
165518,
},
["Item - Hunter T17 Marksmanship 2P Bonus"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["Item - Hunter T17 Marksmanship 4P Bonus"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["Defensor herido"] = {
165538,
},
["Item - Hunter T17 Survival 2P Bonus"] = {
165544,
},
["Item - Hunter T17 Survival 4P Bonus"] = {
165545,
},
["Item - Death Knight T17 Frost 2P Bonus"] = {
165547,
},
["Huir de la arena"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["Desinfectante"] = {
165555,
165560,
},
["Gas desinfectante"] = {
165562,
},
["Temporizador de montura"] = {
165563,
},
["Investigación: Tinta de resplandor lunar"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["Patada con salto"] = {
165567,
},
["Item - Death Knight T17 Frost 4P Bonus"] = {
165568,
},
["Hojarruna congelada"] = {
165569,
170202,
178808,
},
["Item - Death Knight T17 Blood 4P Bonus"] = {
165571,
},
["Volver a montar en Chuletón"] = {
165572,
},
["Item - Death Knight T17 Unholy 4P Bonus"] = {
165574,
},
["Item - Death Knight T17 Unholy 2P Bonus"] = {
165575,
},
["Item - Shaman T17 Restoration 2P Bonus"] = {
165576,
},
["Item - Shaman T17 Elemental 2P Bonus"] = {
165577,
},
["Aliento de cadáver"] = {
165578,
165579,
},
["Item - Shaman T17 Elemental 4P Bonus"] = {
165580,
},
["Quest Complete - Ping the Zealot"] = {
165582,
},
["Veneno de pesadilla"] = {
165586,
168889,
190622,
},
["Invocar cuartel"] = {
165588,
},
["Invocar armería"] = {
165590,
},
["Activar Aluvión de mordiscos"] = {
165592,
},
["Invocación de pesadilla"] = {
165593,
168891,
200687,
},
["Ráfaga de pesadilla"] = {
165594,
168890,
332930,
332931,
},
["Mirada del abismo"] = {
165595,
178543,
},
["Illusion Effigy Mirror Image"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Activar Carga férrea"] = {
165598,
},
["Beneficio de velocidad de persecución"] = {
165599,
},
["Talentos de nivel 1 desbloqueados"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["Item - Shaman T17 Enhancement 2P Bonus"] = {
165605,
},
["Infusión solar"] = {
165606,
171503,
222010,
242544,
303234,
305930,
1252877,
1258205,
},
["Vínculos del Vacío"] = {
165607,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["Item - Shaman T17 Enhancement 4P Bonus"] = {
165610,
},
["Invocar a Naielle"] = {
165612,
},
["Item - Priest T17 Discipline 2P Bonus"] = {
165614,
},
["Summon Guard 3"] = {
165617,
},
["Invocar monstruo fúngico"] = {
165619,
},
["Item - Priest T17 Holy 2P Bonus"] = {
165621,
},
["Garrison - Attack - Victory - Horde - High"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["Garrison - Attack - Victory Sound (Music) - Horde"] = {
165627,
},
["Item - Priest T17 Shadow 2P Bonus"] = {
165628,
},
["Item - Priest T17 Shadow 4P Bonus"] = {
165629,
},
["Entran Maladaar y Qiana"] = {
165632,
},
["Entran Liadrin y Olin"] = {
165633,
},
["Item - Warrior WoD PvP Arms 2P Bonus"] = {
165636,
},
["Cristal de ataque"] = {
165637,
},
["Item - Warrior WoD PvP Fury 2P Bonus"] = {
165639,
},
["Item - Warrior WoD PvP Protection 2P Bonus"] = {
165641,
},
["Matar a Chuletón"] = {
165643,
},
["Colocar campo de minas"] = {
165645,
165646,
165649,
165651,
165652,
165654,
165659,
165661,
},
["Vignette - Summon Nizzix Missfire"] = {
165653,
},
["Invocar - Explosión"] = {
165656,
},
["Isla de las Sombras"] = {
165660,
},
["Sacrificio pactado"] = {
165662,
175555,
175556,
175900,
320004,
320005,
327574,
327611,
327965,
},
["Montar en Chuletón"] = {
165665,
},
["Égida arcana"] = {
165667,
},
["Almas aglomeradas"] = {
165668,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["Ráfaga de llamas viles"] = {
165671,
},
["Ácido de llama vil"] = {
165673,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Beso llameante"] = {
165679,
},
["Vacío lacerante"] = {
165685,
},
["Suelo inestable"] = {
165686,
211750,
256801,
344503,
403207,
403212,
403214,
},
["Tótem de monstruosidad del Vacío"] = {
165689,
},
["Invocar tripulante herido"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["Monstruosidad del Vacío"] = {
165694,
},
["Void Totem Maintain Summon"] = {
165695,
},
["Item - Monk WoD PvP Mistweaver 4P Bonus"] = {
165697,
},
["Item - Druid WoD PvP Feral 4P Bonus"] = {
165698,
},
["Item - Druid WoD PvP Balance 2P Bonus"] = {
165701,
},
["Debug - Garrison - Remove Need, Hotspot (Run)"] = {
165706,
},
["Item - Druid WoD PvP Restoration 4P Bonus"] = {
165707,
},
["Anciano carbonizado"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["Destruir las máquinas de guerra: invocar una máquina de guerra de la Horda de Hierro (Horda)"] = {
165724,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["Aprender especialización de ciudadela: Guardias de mina"] = {
165728,
},
["Seguidor: Kaz la Aulladora"] = {
165729,
},
["Tempestad de forja"] = {
165756,
165759,
166649,
166768,
},
["Resucitar cadáver"] = {
165765,
},
["Telaraña emponzoñada"] = {
165776,
165777,
217382,
},
["Ráfaga de arañitas"] = {
165780,
},
["Runa de voracidad eterna"] = {
165787,
165794,
},
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["Comulgar con el Vacío"] = {
165791,
1248050,
1248055,
1248060,
1262475,
1263376,
1263378,
},
["Misil del Vacío"] = {
165792,
165793,
275584,
307268,
1242161,
1242387,
},
["Ritual de calcinación"] = {
165795,
},
["En el fragor de la batalla"] = {
165796,
202602,
202603,
232342,
235105,
240256,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["Talbuk Telaari"] = {
165803,
},
["Palo de fuego de maestro de guerra"] = {
165804,
},
["Invocar a Carapiño"] = {
165805,
172365,
172380,
},
["Tormenta del Vacío"] = {
165806,
165812,
165815,
165818,
167039,
167040,
171689,
171714,
244922,
244925,
244928,
260226,
260229,
260509,
260524,
260525,
286294,
286301,
316011,
316013,
316014,
316016,
426806,
426819,
427353,
427354,
1225336,
1226380,
1227729,
1259263,
1259408,
1263532,
1263767,
1265030,
},
["Mejorar arma"] = {
165808,
171652,
171653,
177361,
177362,
178250,
181407,
181411,
181413,
187500,
187504,
187506,
187523,
187527,
187529,
187535,
187550,
187552,
189236,
189237,
189238,
189239,
},
["Incinerador"] = {
165813,
165823,
165829,
464149,
464163,
464164,
464165,
467821,
1221385,
},
["Velo profano"] = {
165814,
},
["Escena: Que arda todo"] = {
165816,
},
["Ping Maraad - Starting Exarch Quests"] = {
165827,
},
["Jump Charge Demon Creator + Ride Me"] = {
165834,
},
["Item - Attacks Proc Critical Strike"] = {
165835,
},
["Mejorar armadura"] = {
165836,
168095,
168120,
168865,
168867,
171223,
171224,
171640,
171649,
173014,
173023,
178247,
181406,
181408,
181409,
181410,
181412,
181414,
187499,
187501,
187502,
187503,
187505,
187507,
187522,
187524,
187525,
187526,
187528,
187530,
187537,
187538,
187539,
187541,
187546,
187551,
188675,
188677,
225158,
225160,
225161,
239242,
239245,
239246,
239247,
239248,
},
["Item - Attacks Proc Multi-strike"] = {
165838,
},
["Parras penetrantes"] = {
165839,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Bone Spike Graveyard"] = {
165842,
},
["Venganza terrestre"] = {
165843,
},
["Distinción de Gladiador"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Noche envolvente"] = {
165846,
165876,
},
["Asombro"] = {
165851,
169714,
217745,
},
["Hechizo de vínculo de viento"] = {
165859,
},
["Listo para asaltar"] = {
165860,
},
["Turog Area Trigger"] = {
165861,
},
["Vista previa de la arena"] = {
165862,
},
["Invocar a Dionor"] = {
165863,
},
["Arrastrado"] = {
165865,
165868,
302155,
302156,
352684,
353255,
},
["Romper puente"] = {
165867,
},
["Hueco del Vacío"] = {
165871,
},
["Elegir qué compañero invocar"] = {
165872,
},
["Salva de descarga del Vacío"] = {
165874,
165875,
269282,
288892,
288909,
303627,
309812,
311046,
311576,
314149,
314763,
314771,
315916,
317507,
},
["Abandon \"Flame On\""] = {
165882,
},
["Summon - Alliance Marine 001"] = {
165883,
},
["Infernova"] = {
165884,
},
["Item - Paladin WoD PvP Retribution 2P Bonus"] = {
165886,
},
["Determinación recta"] = {
165889,
},
["Summon - Alliance Marine 002"] = {
165890,
},
["Summon - Alliance Marine 003"] = {
165891,
},
["Aura de champiluz"] = {
165892,
},
["Summon - Alliance Marine 004"] = {
165893,
},
["Summon - Alliance Marine 005"] = {
165894,
},
["Item - Paladin WoD PvP Retribution 4P Bonus"] = {
165895,
},
["Resistencia de Ogrópolis"] = {
165898,
},
["Vida primigenia"] = {
165899,
},
["Casquete de Elune"] = {
165900,
},
["Brutalidad"] = {
165901,
188010,
198114,
1292193,
},
["Item - Paladin WoD PvP Protection 2P Bonus"] = {
165905,
},
["Embate desgarratierra"] = {
165907,
},
["Embate rompeterra"] = {
165908,
1234021,
1235123,
1253268,
1270428,
},
["Llenando contenedor"] = {
165913,
},
["Arrojar cajón"] = {
165915,
259049,
261779,
280146,
280213,
296745,
324786,
430535,
430537,
430542,
430543,
},
["Aura de Shinri"] = {
165916,
},
["Magnieficiencia"] = {
165918,
},
["He visto la luz"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Esporexplosión"] = {
165929,
173737,
427710,
441502,
441504,
445910,
1217589,
1280006,
},
["Aprender especialización de ciudadela: Vagonetas de minería"] = {
165930,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["Cohete goblin"] = {
165932,
},
["Embate devastatierra"] = {
165934,
165935,
166174,
166175,
},
["Aterrizaje de cohete goblin"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["Powerup Visual - Fork - Beams (garrison)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison), parent"] = {
165941,
},
["Activar"] = {
165943,
165946,
171934,
173741,
213850,
229575,
229694,
249972,
255679,
267589,
270010,
270054,
298542,
321865,
322999,
324713,
326089,
330426,
330427,
330432,
339485,
349172,
349180,
349190,
351391,
352830,
363752,
363754,
365986,
365987,
398092,
402701,
402702,
408296,
411401,
411402,
414310,
414311,
414343,
422263,
430331,
434222,
456426,
467383,
467385,
1229425,
1232433,
1240587,
1240588,
1241431,
1247306,
1247307,
1247318,
1247319,
1247320,
1247321,
1251282,
1254531,
1254532,
1254537,
1254538,
1254540,
1254541,
1261673,
1261674,
1263994,
1263996,
1264474,
1264475,
1266229,
1266231,
1266235,
1266457,
1266459,
1267151,
1267152,
1269774,
1269776,
1269777,
1269778,
1269779,
1269780,
1269782,
1269783,
1269923,
1269924,
1277566,
1277567,
1288478,
1299606,
},
["Powerup Visual - Fork (garrison)"] = {
165948,
178732,
178733,
},
["Raíces profundas"] = {
165950,
206852,
233755,
287610,
},
["Cancelar Raíces profundas"] = {
165953,
},
["Activando cohete goblin"] = {
165955,
},
["Jump to Powerup (Get Target) - Fork, Long, (garrison)"] = {
165958,
},
["Item - Warlock WoD PvP Demonology 4P Bonus"] = {
165967,
},
["Furia demoníaca"] = {
165968,
176777,
176780,
176782,
234397,
234398,
},
["Event - AO - PRIMITIVE - Jump to Powerup  (garrison) cooldown"] = {
165969,
},
["Item - Warlock WoD PvP Destruction 4P Bonus"] = {
165970,
189209,
},
["Lanzamiento telequinético"] = {
165971,
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["Haz de cazafantasmas goblin"] = {
165972,
},
["Magical Flying Cat"] = {
165974,
},
["Morgak's Overwatch Portal to Start"] = {
165975,
},
["Item - Mage WoD PvP Fire 2P Bonus"] = {
165977,
},
["Machaque telequinético"] = {
165978,
},
["Máquina voladora de Kimzee"] = {
165982,
166065,
},
["Montar en máquina voladora"] = {
165984,
183067,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["Destruir espora"] = {
165989,
165990,
},
["Trail of Flame Visual (Large)"] = {
165991,
},
["Cancelar visualización de Rastro de llamas"] = {
165993,
},
["Item - Rogue WoD PvP 2P Bonus"] = {
165995,
},
["Círculo de runas de ogro"] = {
165998,
},
["Velocidad espectral"] = {
165999,
},
["Orbe telequinético"] = {
166000,
166069,
},
["Item - Hunter WoD PvP 2P Bonus"] = {
166005,
},
["Visión de túnel"] = {
166007,
},
["Morgak's Overwatch Portal to End"] = {
166011,
},
["Item - Hunter WoD PvP Survival 4P Bonus"] = {
166012,
},
["Mitones ardientes"] = {
166013,
},
["Durmiendo"] = {
166014,
169479,
204765,
207221,
258336,
265229,
274520,
284190,
307464,
370501,
415854,
421213,
422429,
427307,
429729,
451743,
452305,
462833,
1223892,
1270851,
1292086,
1292092,
},
["Mucho mantillo"] = {
166019,
},
["Item - Death Knight WoD PvP 2P Bonus"] = {
166020,
},
["Golpe mórbido"] = {
166021,
},
["Flaming Boomspark (Cosmetic)"] = {
166023,
},
["Entrega de moneda de la Horda x10"] = {
166025,
},
["Burninator Explodes (Cosmetic)"] = {
166026,
},
["Brillo del Vacío"] = {
166027,
},
["Reparar objeto"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["¡Aplastar!"] = {
166031,
201903,
306689,
},
["Shatter Ground Visuals"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["Mapa del tesoro: Valle Sombraluna"] = {
166046,
170681,
},
["Mapa del tesoro: Gorgrond"] = {
166047,
170682,
},
["Mapa del tesoro: Talador"] = {
166048,
170683,
},
["Mapa del tesoro: Cumbres de Arak"] = {
166049,
170684,
},
["Mapa del tesoro: Nagrand"] = {
166050,
170685,
},
["Mapa del tesoro: Selva de Tanaan"] = {
166051,
},
["Ride Vehicle (garrison toy)"] = {
166052,
},
["Saltar del avión"] = {
166053,
},
["Seguidor: Oromelena el Desollador"] = {
166054,
},
["Relleno de musgo"] = {
166055,
},
["Item - Death Knight WoD PvP Frost 4P Bonus"] = {
166056,
},
["Lanzamiento dirigido de cohetes"] = {
166058,
},
["Summon Maraad (Blasted Lands Boss Fight)"] = {
166059,
},
["Polymorph"] = {
166060,
},
["Item - Death Knight WoD PvP Unholy 4P Bonus"] = {
166061,
},
["Guerrero de la muerte"] = {
166062,
387223,
387235,
408376,
},
["Item - Shaman WoD PvP Restoration 4P Bonus"] = {
166063,
},
["Vehículo para montar de Perno"] = {
166064,
},
["Pincel"] = {
166067,
294174,
},
["Máquina voladora de Kimzee: Perno"] = {
166068,
},
["Elekk de peluche"] = {
166071,
168849,
},
["Summon Away Team"] = {
166072,
},
["Summon Away Team (Reverse Cast)"] = {
166073,
},
["Colocando baliza"] = {
166074,
1259434,
},
["Activando parapente"] = {
166083,
166091,
},
["Remolino llameante"] = {
166085,
396856,
},
["Tormenta de venganza"] = {
166087,
166093,
166114,
184851,
184855,
},
["Teleport Off Throne"] = {
166090,
},
["Garrison - Construct - Powerup - Vehicle - OnSpawn"] = {
166094,
},
["Cosmetic - Electric Explosion"] = {
166095,
166446,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
166096,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison)"] = {
166097,
},
["General Trigger 3"] = {
166098,
1300357,
1300359,
},
["Powerup Visual - Fork - Beams (garrison), Cosmetic, While NOT Moving"] = {
166099,
},
["Enfoque ancestral"] = {
166100,
},
["Cromaug Dead - General Trigger 10"] = {
166101,
},
["A- Check if Viziers Dead (Cromaug)"] = {
166102,
166119,
},
["Item - Shaman WoD PvP Enhancement 2P Bonus"] = {
166103,
},
["Zulmork Dead - General Trigger 9"] = {
166104,
},
["A- Check if Viziers Dead (Zulmork)"] = {
166105,
166120,
},
["Vorgorsh Dead - General Trigger 9"] = {
166106,
},
["A- Check if Viziers Dead (Vorgorsh)"] = {
166107,
166121,
},
["Summon - Poison"] = {
166108,
},
["Usar catalejo"] = {
166109,
263113,
287602,
287612,
},
["Seguidor: Artificiero Romuul"] = {
166111,
},
["Powerup Visual - Fork - Beams (garrison), While Moving"] = {
166112,
},
["Seguidora: Fiona"] = {
166113,
},
["Powerup Visual - Fork - (garrison), Track State, NOT moving"] = {
166115,
},
["Seguidor: Gidwin Trenzadorada"] = {
166116,
},
["Seguidor: Tarenar Golpe Solar"] = {
166117,
},
["Cosmetic - Fiery Explosion + Nova"] = {
166124,
},
["Potenciar poza emergente"] = {
166125,
},
["Seguidora: Roona"] = {
166126,
},
["Seguidora: Shelly Hamby"] = {
166127,
},
["Sujetando bola"] = {
166129,
376312,
377111,
},
["Seguidor: Aprendiz artificiero Andren"] = {
166130,
},
["Cosmetic - Knockdown"] = {
166134,
166447,
},
["Seguidor: Rangari Chel"] = {
166135,
},
["Seguidora: Vindicadora Onaala"] = {
166136,
},
["Colmiperla anciano"] = {
166137,
},
["Radiancia cegadora"] = {
166138,
166139,
166140,
309398,
316996,
316997,
},
["Seguidora: Rulkan"] = {
166141,
},
["Interact Spell (Freeing)"] = {
166144,
},
["Hulla el Ardiente"] = {
166146,
},
["Carnicero"] = {
166147,
200554,
474002,
474003,
},
["El Carnicero"] = {
166148,
},
["Summon Khaano 1"] = {
166151,
},
["Morph Powerup: Jump (garrison)"] = {
166152,
},
["Morph Powerup: Dash (garrison)"] = {
166154,
},
["Morph Powerup: Heal (garrison)"] = {
166155,
},
["1 Second Aura"] = {
166158,
},
["Summon Relic Bunny"] = {
166160,
166251,
},
["Stun + KB Immune"] = {
166164,
},
["Seguidor: Abatha, la alquimista"] = {
166167,
},
["Vestigio del conducto de poder"] = {
166169,
},
["Equilibrio"] = {
166176,
169482,
200576,
223256,
226745,
226773,
296665,
364489,
1294856,
1294860,
1294862,
1294864,
1294889,
},
["Defile"] = {
166182,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["Ilusión de Reshad"] = {
166203,
},
["Rocas ogrones"] = {
166206,
166208,
166209,
},
["Destruir ilusión"] = {
166211,
166212,
},
["Liberar prisionero"] = {
166213,
166214,
167022,
167023,
172630,
197448,
197449,
211429,
236504,
240591,
241438,
257814,
265644,
326925,
},
["Bloodmaul Kill Credit"] = {
166215,
166217,
166258,
167102,
177659,
},
["Happy Early Arena Phase Time"] = {
166216,
},
["Interrumpir a los Machacasangre"] = {
166220,
166222,
},
["Armas mejoradas"] = {
166221,
195777,
},
["Sin aliento"] = {
166227,
239775,
374425,
431958,
},
["Canalización botani"] = {
166228,
},
["Sol botani"] = {
166229,
166231,
},
["Summoned Actor Controller"] = {
166235,
166236,
166237,
},
["Zipline Stalker Visuals"] = {
166239,
},
["Estado de zona de las Tierras Sombrías"] = {
166240,
},
["Personal Phase"] = {
166243,
166254,
166256,
},
["Llevar reliquia"] = {
166244,
166249,
},
["Eliminar fase personal"] = {
166245,
},
["Entrega de moneda de la Alianza 01 x5"] = {
166246,
},
["Entrega de moneda de la Alianza x100"] = {
166247,
166485,
167123,
167126,
177613,
},
["Abandonar a Roona"] = {
166248,
},
["Portal del Moledor de Almas"] = {
166250,
},
["Vinculación de espíritus"] = {
166253,
},
["Wave Event Killed"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
194624,
},
["Mordisco rabioso"] = {
166290,
174896,
328273,
372557,
383452,
394287,
1251539,
},
["Piedra de hielo"] = {
166295,
166301,
},
["Invocar a adepto Garranegra"] = {
166297,
},
["Cancel All Targeting Auras"] = {
166299,
},
["Ala reluciente"] = {
166300,
},
["Hora de matar"] = {
166302,
},
["Filo brillante"] = {
166303,
166311,
166312,
166327,
166332,
166344,
166345,
},
["Ecto Breath Summon"] = {
166307,
},
["Vómito de ectoplasma"] = {
166308,
166309,
},
["Rondador del Vacío"] = {
166310,
408063,
},
["Talentos desbloqueados"] = {
166315,
},
["Morph Powerup: Fork (garrison)"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["Under Portal Credit"] = {
166319,
},
["Misil Moledor de Almas"] = {
166320,
166321,
},
["Aprender especialización de ciudadela: Aplastarrocas"] = {
166323,
},
["Estado de Moledor de Almas"] = {
166325,
},
["[INTERNAL] - Destruir barril de toxinas"] = {
166326,
},
["Oleadas de engendros"] = {
166333,
},
["Free Gul'dan Credit"] = {
166334,
},
["Trigger Cho'gall"] = {
166337,
},
["Zona de trueno"] = {
166340,
166341,
166346,
},
["Set Off Mana Bombs Credit"] = {
166343,
},
["Mordedura sanguinaria"] = {
166347,
166348,
330443,
330445,
},
["Garrison - Attack - Make Sergeant Ignore Combat"] = {
166349,
},
["De exploración"] = {
166350,
},
["Garrison - Attack - Force Cast Make Sergeant Ignore Combat"] = {
166351,
},
["Ladrón de almas"] = {
166353,
214934,
},
["Acceso al poder"] = {
166355,
},
["Bastón de hechizos de fuego de cristal"] = {
166356,
},
["Sangre de ogro"] = {
166357,
},
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Bastón de guerra de filo grabado"] = {
166359,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["Visual de madriguera de goren"] = {
166362,
},
["Escrito de las Sombras"] = {
166363,
},
["Summon Khaano At Dead Heart"] = {
166365,
173161,
},
["Cristal de arma"] = {
166366,
},
["Cristal de arma superior"] = {
166367,
},
["Suministros de Malavía"] = {
166368,
166370,
},
["Summon Khaano to Finale"] = {
166383,
171553,
},
["Phase Transition Pet Saver"] = {
166384,
},
["Despojar colmena"] = {
166386,
},
["Replication Achievement"] = {
166391,
},
["Free Cho'gall Credit"] = {
166392,
},
["Free Teron'gor Credit"] = {
166393,
},
["Enterrando a los muertos"] = {
166394,
},
["Wave Event: Summon Reshad"] = {
166395,
},
["Ataque relámpago Arcano"] = {
166397,
166398,
166399,
166404,
197797,
200248,
219536,
235833,
236704,
241069,
1219700,
},
["Llamas rebosantes"] = {
166400,
},
["Dark Portal: Power Spires S"] = {
166402,
},
["Radiancia ardiente"] = {
166403,
166405,
1277557,
},
["Force Item: The Saga of Terokk"] = {
166406,
},
["Dark Portal: Cho'gall's Freedom"] = {
166407,
},
["Dark Portal: Teron'gor's Freedom"] = {
166408,
},
["Conversación de introducción de Cho'gall"] = {
166415,
},
["Conversación de Khadgar"] = {
166416,
},
["Conversación de Grommash"] = {
166417,
},
["Potenciar Reforzado"] = {
166418,
},
["Runa"] = {
166419,
174039,
224349,
261392,
292418,
350401,
350402,
350403,
350404,
},
["Golpe tóxico"] = {
166421,
166428,
175465,
282069,
284737,
},
["BIC Dummy Effect 1"] = {
166423,
},
["Sound -  Offset Test zZ-DO NOT USE-Zz"] = {
166424,
},
["Fortification Rune Active"] = {
166429,
},
["Cristal con inscripciones"] = {
166430,
},
["Aviso (Horda)"] = {
166431,
},
["Cristal volátil"] = {
166432,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["Cancelar ausencia de daño de PNJ por debajo de 45-90%"] = {
166438,
166439,
},
["Cruzado caído"] = {
166441,
333117,
},
["Reliquia de supresión"] = {
166444,
},
["Flecha entorpecedora"] = {
166449,
},
["Invocar taxi Madre cuervo - Maestro"] = {
166450,
},
["Visual de almas de Gul'dan"] = {
166453,
},
["Summon Faerie Dragon Flight to Outpost"] = {
166454,
},
["Syth's Secret: Summon Reshad"] = {
166455,
},
["Tormenta de dudas"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["Colocando"] = {
166459,
166470,
169421,
169422,
169455,
169457,
179988,
179989,
182310,
187380,
187381,
188391,
232083,
251932,
254340,
260288,
261402,
262067,
265309,
269033,
269035,
276438,
277807,
291267,
291322,
291323,
291325,
291326,
295289,
295854,
300953,
303511,
313340,
313348,
315459,
315526,
317360,
321207,
323329,
323364,
343606,
354678,
354680,
354684,
354696,
354697,
354732,
359627,
360360,
361830,
363406,
367299,
369950,
372016,
374799,
374806,
374809,
375636,
388731,
388744,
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
406583,
406586,
410546,
411849,
423519,
427038,
430890,
430896,
434709,
436098,
437202,
443692,
443693,
446763,
448390,
448391,
449865,
450354,
450366,
452729,
454543,
455469,
458907,
463307,
464829,
467130,
471346,
473912,
1215536,
1223535,
1223556,
1225326,
1226916,
1227658,
1227719,
1233238,
1237328,
1239460,
1239461,
1239635,
1240291,
1241855,
1246550,
1246670,
1246671,
1246672,
1246675,
1251292,
1254925,
1259723,
1266336,
1266517,
1272674,
1273069,
1273876,
1283705,
1289680,
1292864,
1295820,
1303118,
1310793,
1310984,
},
["Flor de malevolencia"] = {
166461,
166462,
},
["Pulverizador corrupto"] = {
166463,
},
["Evolución parasitaria: Fuego"] = {
166467,
},
["Evolución parasitaria: Escarcha"] = {
166468,
},
["Evolución parasitaria: Arcano"] = {
166469,
},
["Vuelta al campamento Oracuervos"] = {
166471,
},
["Invocar animado de odio"] = {
166472,
},
["Crisálida de pensamiento"] = {
166474,
},
["Afinidad con el Fuego"] = {
166475,
},
["Afinidad con la Escarcha"] = {
166476,
},
["Tormento desatado"] = {
166478,
183788,
183804,
183806,
185008,
344913,
344914,
},
["Tumba de hielo de Ug'lok"] = {
166480,
178346,
},
["Nullification Rune Empowered"] = {
166482,
},
["Entrega de moneda de la Alianza 02 x5"] = {
166483,
},
["Echo Hunters: Summon Reshad"] = {
166486,
},
["Presencia aterradora"] = {
166495,
166496,
178524,
178525,
307282,
307284,
307588,
307613,
307615,
313273,
399061,
},
["Aura vil"] = {
166497,
231284,
},
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["Lanzando desafío"] = {
166508,
},
["¡A la Cantera!"] = {
166511,
169259,
},
["¡A El Estadium!"] = {
166512,
169258,
},
["Entregar ofrenda de paz"] = {
166515,
},
["A Gathering of Shadows: Summon Reshad"] = {
166521,
},
["Triturando vides"] = {
166522,
170025,
361589,
},
["A Gathering of Shadows: Summon Percy"] = {
166527,
},
["Tierra quebrada"] = {
166530,
166533,
166534,
166535,
172078,
196553,
407015,
407086,
422583,
1237858,
},
["Saladitos de cucaracha tostada"] = {
166532,
166684,
},
["Pincho de rata"] = {
166536,
},
["Vagoneta (Alianza)"] = {
166537,
},
["Vagoneta (Horda)"] = {
166538,
},
["Prisión vil"] = {
166539,
180415,
180418,
181288,
182994,
183017,
184955,
185153,
185185,
185223,
204605,
204607,
204608,
204631,
226405,
241398,
},
["Chuletillas de jabalí carbonizadas"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["Cañón de metralla"] = {
166543,
166545,
166595,
},
["A Gathering of Shadows: Summon Iskar"] = {
166548,
},
["Abandonar la batalla de las cumbres"] = {
166549,
},
["Girar carta"] = {
166550,
},
["A Gathering of Shadows: Summon Raastok"] = {
166552,
},
["A Gathering of Shadows: Summon Kura"] = {
166553,
},
["Cannibalize Loop"] = {
166556,
},
["¡Fijando!"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins con sobrehombros de devoto"] = {
166563,
},
["Carga de escoria"] = {
166565,
166570,
166571,
167370,
},
["Invocar a jefa Enavra"] = {
166575,
},
["Invocar cosmética Enavra"] = {
166576,
},
["Invocar acólito Oracuervos"] = {
166577,
168216,
168249,
},
["Llevando mena potenciada"] = {
166579,
},
["Montarse en el vehículo del invocador"] = {
166581,
168344,
},
["Calma mortal"] = {
166587,
262228,
314522,
},
["Equipo de bruñido para armadura de vindicador"] = {
166592,
},
["Aviso (Alianza)"] = {
166596,
},
["Cosmetic - Ogre Earth Channel (Omni w/World effects)"] = {
166597,
},
["Forzar a jugador a invocar a Ka'alu"] = {
166602,
},
["Remolino de espinas"] = {
166605,
},
["Rabioso"] = {
166607,
202476,
204581,
204582,
256085,
},
["Mascota activa"] = {
166615,
},
["Rocío vil"] = {
166620,
},
["Magma Channeling"] = {
166622,
166816,
},
["Soldado aficionado"] = {
166626,
},
["Bilis venenosa"] = {
166629,
},
["Echo Hunters: Summon Percy"] = {
166630,
},
["Escudo de impacto ablativo"] = {
166634,
},
["Item - Druid T17 Feral 4P Bonus Proc Driver"] = {
166639,
},
["El destino de Sombraluna"] = {
166644,
},
["Garrison - Attack - Terrified Townie1 - Current Target"] = {
166645,
},
["Wave Event: Summon Percy"] = {
166647,
},
["Alijo Machacasangre"] = {
166648,
},
["Baluarte demoníaco"] = {
166650,
},
["Garrison - Terrified NPC"] = {
166651,
},
["Destruyendo cristal"] = {
166653,
167628,
},
["Garrison - Terrified NPC, Post"] = {
166654,
},
["Rocas voladoras"] = {
166656,
166667,
},
["Syth's Secret: Summon Percy"] = {
166657,
},
["Parras untuosas"] = {
166658,
166659,
166662,
},
["Debug - Garrison - Push Need - Terrified Farmer, Following"] = {
166663,
},
["Cosmetic - Daze (Permanent - Head Swirl Only)"] = {
166665,
},
["Give Item -Strumner's Sword"] = {
166666,
},
["Carta de presagios"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["Transformación de Socrethar"] = {
166672,
},
["Golpe cuerpo a cuerpo de una mano"] = {
166674,
},
["Item - Druid T17 Balance 4P Bonus"] = {
166677,
},
["Error si no se es el líder"] = {
166678,
},
["Garrison - Push Advert - Terrified Townie, Follow"] = {
166681,
},
["Puente ardiente"] = {
166683,
166685,
166721,
166730,
},
["Pincho de rata escabechada"] = {
166686,
},
["Cohetes permitidos"] = {
166688,
},
["Balas permitidas"] = {
166689,
},
["Granadas permitidas"] = {
166690,
},
["Falla demoníaca"] = {
166692,
214254,
214255,
214257,
214631,
242647,
242648,
242649,
},
["Golpe decisivo"] = {
166693,
166695,
166845,
166993,
166994,
},
["Elevator Sound Trigger"] = {
166694,
},
["Página de diario ajado"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["Fase de Othaar"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["Lanzar mena"] = {
166711,
174877,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["Invocar bombina"] = {
166717,
166718,
},
["Organismo vivo"] = {
166719,
},
["Magma ardiente"] = {
166720,
398804,
},
["Arma de magma"] = {
166722,
224125,
271924,
272664,
272665,
},
["Lluvia helada"] = {
166723,
166726,
166913,
},
["Garrison - Add Vignette Icon - Terrified Townie"] = {
166724,
},
["Ping Burrian Coalpart"] = {
166741,
166747,
166763,
},
["Cosmetic Ogre Hammer"] = {
166742,
},
["Ocultar crías"] = {
166745,
},
["Summon - Horde Marine 001"] = {
166746,
},
["Morph Powerup: Shield (garrison)"] = {
166750,
},
["Flor Arcana"] = {
166751,
166752,
166753,
166754,
166755,
166756,
166757,
166758,
166759,
166760,
166761,
166802,
},
["Rajar sangriento"] = {
166767,
273316,
348385,
},
["Camera Shake - Huge"] = {
166769,
},
["Barrido de garra"] = {
166774,
176256,
177130,
},
["Debug - Garrison - Terrified Townie3 (Following Player)"] = {
166775,
},
["Palabras legítimas"] = {
166780,
},
["Golpe salvaje"] = {
166783,
256607,
276707,
277593,
344980,
375929,
},
["Corredor de la Alianza"] = {
166784,
236928,
},
["Horcagarra"] = {
166786,
},
["Viento de céfiro"] = {
166789,
166811,
176265,
176266,
177139,
177142,
},
["Invocar a Horcagarra"] = {
166790,
},
["Sister of Secrets Phase"] = {
166791,
},
["Llamada a crías de Horcagarra"] = {
166792,
166793,
166807,
},
["Torrente abisal"] = {
166797,
166799,
},
["Conseguir viento viviente"] = {
166798,
},
["Fantasmificador 12000"] = {
166806,
},
["Amor de cría"] = {
166808,
},
["Invocar maestro del acero anciano"] = {
166809,
},
["Bombing Run Doppleganger"] = {
166810,
},
["Llamas de las Sombras"] = {
166813,
376473,
},
["Vestigios viles"] = {
166814,
},
["Corredor de la Horda"] = {
166819,
236920,
},
["Teletransporte de la arena: atrás"] = {
166823,
},
["Teletransporte de la arena: adelante"] = {
166824,
},
["Línea de meta (Alianza)"] = {
166825,
},
["Determinación llameante"] = {
166831,
},
["Fel Tracking"] = {
166832,
},
["Cancelar rastreo vil"] = {
166834,
},
["Summon Thrall (Blasted Lands Boss Fight)"] = {
166843,
},
["Línea de meta (Horda)"] = {
166851,
},
["Con un cajón (enano)"] = {
166852,
},
["Pelar"] = {
166853,
166857,
166858,
315240,
},
["Teletransporte de la arena: dentro"] = {
166854,
},
["Sujetar la caña de pescar"] = {
166856,
167103,
},
["Vul'gor Dies Crowd Sound"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["Demonio interior"] = {
166862,
181606,
181608,
201471,
202387,
202388,
225198,
242951,
253765,
267216,
272176,
272178,
272182,
279917,
337313,
337548,
337549,
337550,
389693,
390137,
390139,
390145,
},
["Invocar a Nobundo en el trono"] = {
166863,
},
["Problemas de abandono"] = {
166867,
},
["Pirómano"] = {
166868,
205020,
451466,
},
["El vindicador Nobundo te sigue"] = {
166870,
},
["Inestabilidad Arcana"] = {
166872,
390661,
},
["Rayo psíquico"] = {
166873,
166874,
166887,
166889,
167284,
167285,
167286,
},
["Cancelar auras de seguidor"] = {
166876,
},
["Renovar de Pozo de Luz"] = {
166879,
302500,
},
["Permanent Feign Death (Lasered)"] = {
166880,
166883,
166884,
},
["Item - Rogue T17 Assassination 4P Bonus"] = {
166886,
},
["Terokk Ch. I Phase"] = {
166888,
},
["Invocar a Drek'Thar en el trono"] = {
166890,
},
["Ira Machacacráneos"] = {
166898,
},
["Chakram cortante"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["Disparo entorpecedor"] = {
166906,
185605,
260749,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Excavación volcánica"] = {
166919,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 1"] = {
166921,
168571,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 2"] = {
166922,
168573,
},
["Invocar a Ka'alu, la Madre cuervo"] = {
166924,
168014,
168470,
177344,
},
["Cosmetic Feign Death"] = {
166925,
468172,
},
["Monedas de hierro deslucidas"] = {
166929,
166935,
166937,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 3"] = {
166931,
168575,
},
["Canción de batalla"] = {
166932,
},
["Reunión de la Luz"] = {
166933,
166939,
168035,
},
["Vientos vigorizadores"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["Hurgando..."] = {
166966,
},
["Cerca del Bancal del Alba"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["Trigger Multi Spells - Darktide Roost - Accept Quest - Q34450 (Rylak Rescue)"] = {
166974,
},
["Hoja de exarca"] = {
166978,
},
["Céfiro cortante"] = {
166981,
266029,
},
["Summon Anima (Ride to the top of Darktide Roost)"] = {
166983,
},
["Tornado aullante"] = {
166984,
166986,
},
["Invocar a El Morrocotudo"] = {
166987,
},
["Selector de nuke"] = {
166989,
},
["Presencia inquietante"] = {
167009,
167010,
},
["Dominar relámpagos"] = {
167014,
},
["Llave de grilletes"] = {
167020,
},
["Estandarte repelente"] = {
167024,
167025,
167026,
},
["Tormenta explosiva"] = {
167028,
167029,
167031,
167032,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["Tanque de escoria"] = {
167034,
167035,
167036,
167038,
167041,
},
["Sorcerer King Spawn"] = {
167047,
},
["Teletransporte del Rey a la arena"] = {
167048,
},
["Arena Intro Conversation"] = {
167052,
},
["Vul'gor Defeated Conversation"] = {
167059,
},
["Salto agachado"] = {
167063,
167064,
167066,
167067,
},
["Carga doble"] = {
167065,
},
["Machaque antiguo"] = {
167068,
},
["Aliento retorcido"] = {
167071,
167072,
},
["Cho'gall Escapes Explosion"] = {
167073,
},
["Cho'gall Escaped Conversation"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["Cancelar aura de piedra del Vacío"] = {
167083,
},
["Vientos corruptos"] = {
167085,
167086,
167087,
237247,
},
["Cazadora de las Sombras Kajassa: ataque de una mano cuerpo a cuerpo de muerte instantánea"] = {
167099,
},
["Cazadora de las Sombras Kajassa: ataque de dos manos cuerpo a cuerpo de muerte instantánea"] = {
167101,
},
["Test Versatility Buff"] = {
167104,
},
["Quemar cadáver de anciano"] = {
167108,
169216,
170769,
},
["Aguijón terminal"] = {
167109,
175675,
},
["Taxi: Shadowmoon Garrison to Darktide Roost, Shadowmoon Valley"] = {
167114,
},
["Invocar a Trixxy Soldabum"] = {
167116,
167154,
167160,
},
["Invocar a Diliberto Tiralhajas"] = {
167117,
167173,
167174,
167175,
},
["Entrega de moneda de la Alianza 03 x5"] = {
167121,
},
["Entrega de moneda de la Alianza 04 x5"] = {
167124,
},
["Void Glow Small"] = {
167127,
},
["The Talon King: Begin"] = {
167128,
},
["Frenesí zumbador"] = {
167130,
},
["Hologram-ify"] = {
167131,
},
["¡Proteged a la Reina!"] = {
167136,
167137,
},
["Rey Garra"] = {
167138,
},
["The Talon King: Summon Vehicle"] = {
167140,
},
["¡Apuñalado por la espalda!"] = {
167142,
},
["Ver artefacto láser"] = {
167144,
},
["Taxi: Frostfire Garrison to Darktide Roost, Shadowmoon Valley"] = {
167149,
},
["Invocar a Azuka"] = {
167157,
},
["The Talon King: Exit Teleport"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["Placaje sísmico"] = {
167164,
},
["Astucia de rylak"] = {
167165,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["Teletransporte a Primasol"] = {
167169,
},
["Invocar brutalizador de Primasol"] = {
167176,
167177,
},
["Comprimiendo"] = {
167178,
},
["Arcane Cosmetic Spawn Spell Blue"] = {
167181,
},
["Ping Bunny - Despawn Early"] = {
167182,
},
["Trigger Khadgar 01"] = {
167183,
},
["Trigger Khadgar 02"] = {
167184,
},
["Explosión de bomba de racimo"] = {
167185,
},
["Azote Arcano"] = {
167186,
387067,
422813,
},
["Wor'var: motivar al peón"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["¡De vuelta a la base!"] = {
167193,
169295,
},
["Canalizar tormenta"] = {
167196,
289437,
470205,
},
["Viñas crecientes"] = {
167197,
},
["Hidroexplosión"] = {
167199,
170874,
275937,
289472,
289478,
289479,
289482,
},
["Herida Arcana"] = {
167200,
225857,
},
["Enfoque de los elementos"] = {
167205,
},
["Flecha amarilla mediana"] = {
167209,
1225181,
},
["Final: Barco de la Horda"] = {
167212,
},
["Final: Barco de la Alianza"] = {
167213,
},
["Seguidor: Bruto"] = {
167218,
},
["Kill Credit - Ogre Jar"] = {
167219,
},
["Teletransporte de salida: Horda"] = {
167220,
},
["Teletransporte de salida: Alianza"] = {
167221,
},
["Seguidor: luchador de foso Vaandaam"] = {
167225,
},
["Invocar a Bruto"] = {
167226,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["Gran Furia"] = {
167231,
},
["Lanzar cadena al cuello"] = {
167235,
},
["Tunnel Trigger"] = {
167236,
},
["Dummy Aura - See Shelly Hamby (Complete Quest - Game of Thorns)"] = {
167238,
},
["Disparo en la pierna"] = {
167240,
},
["Cancel Dummy Aura - See Shelly Hamby"] = {
167243,
},
["Invocar al luchador de foso Vaandaam"] = {
167245,
},
["Almas malditas"] = {
167247,
351752,
},
["Stabbed with Spears"] = {
167248,
},
["Ganchos de acero"] = {
167252,
167255,
},
["Cenizas de A'kumbo"] = {
167253,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["Petroglifo de Lobo Gélido obsidiana"] = {
167262,
},
["Invocar a Flint Sombramás"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["Flor generosa de Ba'ruun"] = {
167268,
},
["Asediador"] = {
167269,
168988,
},
["Golpes pesados"] = {
167272,
168989,
366823,
},
["Susurros de Rai'Vosh"] = {
167273,
},
["Invocar a Pétalo Sanguino"] = {
167274,
},
["Espíritu de Shinri"] = {
167275,
174004,
},
["Guardián talbuk"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["Ataque temerario"] = {
167287,
360947,
360948,
},
["Teletransporte de vuelta"] = {
167288,
},
["Invocar jaula de Y'kish"] = {
167289,
},
["Abandon Teleport"] = {
167292,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["Lanzar hacia delante"] = {
167299,
},
["Quitar cristales"] = {
167301,
},
["General Trigger 70 to Self and Summons"] = {
167303,
},
["Montar en la madre de linaje de devastadores"] = {
167307,
},
["Detonar mina de proximidad"] = {
167308,
},
["Kill Credit: Colossal Magnaron"] = {
167310,
},
["Soul Well Cosmetics"] = {
167312,
},
["Kill Credit: Blackrock Foundry"] = {
167313,
},
["Matar a tus cien: Invocar combatiente"] = {
167314,
},
["Base de la Horda defendida"] = {
167315,
167425,
},
["Terokk's Fall: Begin"] = {
167316,
},
["El avatar de Terokk: comienzo"] = {
167317,
},
["Machacado"] = {
167318,
213050,
254875,
285671,
289858,
294645,
294928,
300895,
342396,
361941,
364000,
364015,
428887,
430555,
442242,
442296,
1234251,
1241844,
1244367,
},
["Bombing Run - Capture Point Target 1"] = {
167320,
},
["Bombing Run - Capture Point Target 2"] = {
167321,
},
["Bombing Run - Capture Point Target 3"] = {
167322,
},
["Bombing Run - Capture Point Target 4"] = {
167323,
},
["Bombing Run - Capture Point Target 5"] = {
167324,
},
["Bombing Run - Capture Point Target 6"] = {
167325,
},
["Langostrokomancia"] = {
167326,
},
["Vuelo de la avanzada a Desafío de las Sombras"] = {
167328,
167360,
},
["Mordisco de Colmillo del Viento"] = {
167329,
167334,
},
["Carga de camorrista"] = {
167331,
},
["Chain Lightning test"] = {
167332,
},
["La caída de Terokk"] = {
167333,
},
["Terokk's Fall: Summon Vehicle"] = {
167335,
},
["Zomstrok"] = {
167336,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["Invocar a Marblanco"] = {
167338,
},
["Invocar bandolero"] = {
167339,
167340,
},
["Gas debilitante"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["Juan's Aura of Goodness"] = {
167349,
},
["Gorgrond - Mill Treasure Barrier - B1 - Force Cast on Vehicle"] = {
167359,
},
["Pequeña estrella de hierro"] = {
167362,
},
["Invocar moco de magma"] = {
167372,
167376,
167377,
167378,
},
["Incienso de confusión"] = {
167379,
},
["Golpe de prueba"] = {
167381,
},
["Invocar a la forestal oscura Velonara"] = {
167382,
176056,
176074,
},
["Invocar a Hulda Hoja de las Sombras"] = {
167383,
176095,
176100,
},
["HOTDP - Iron Horde Banner"] = {
167384,
167640,
167711,
167712,
},
["Supergolpe"] = {
167385,
335642,
1255962,
},
["Invocar engendro de Magmira"] = {
167386,
167387,
167388,
},
["Germinador otoñal"] = {
167389,
},
["Germinador de bosques"] = {
167390,
},
["Invocar engendro de engendro de Magmira"] = {
167391,
167393,
167396,
},
["Germinador de algas"] = {
167392,
},
["Germinador Sombranoche"] = {
167394,
},
["Germinador descarado"] = {
167395,
},
["Germinador solar"] = {
167397,
},
["Como un árbol"] = {
167399,
},
["Patada frontal"] = {
167404,
},
["Terokk's Fall: Transform to Cursed"] = {
167408,
},
["Beneficio de versatilidad"] = {
167409,
},
["Guardia de Khadgar"] = {
167410,
167421,
167459,
167461,
},
["Anclaje temporal"] = {
167413,
419132,
},
["Caldera de poder"] = {
167414,
},
["Gorgrond, barrera de tesoros del molino: abrir método y validar"] = {
167416,
},
["Embate tectónico"] = {
167417,
372735,
388211,
418121,
455251,
1264503,
},
["Invocar a Kajassa"] = {
167418,
},
["Rugido convulso"] = {
167427,
240577,
},
["Añadir incienso"] = {
167443,
},
["Incienso añadido"] = {
167444,
},
["Incienso"] = {
167448,
198730,
290725,
397747,
},
["Fallo - Krika dice un texto de fracaso aleatorio"] = {
167450,
},
["Incense Credit"] = {
167452,
},
["Terokk's Fall: Blackout"] = {
167454,
},
["Cosmetic - Void Explosion Self"] = {
167460,
183185,
},
["Interacción con el cristal de Vacío"] = {
167462,
},
["Trigger Rokhan"] = {
167464,
},
["Cañón destructor"] = {
167466,
167467,
167468,
167471,
},
["Stuck with Spear"] = {
167473,
},
["Leer pergamino sagrado"] = {
167475,
167476,
167745,
},
["Pergamino sagrado elegido"] = {
167481,
},
["Crédito de pergamino"] = {
167482,
},
["Lanzar plumas sagradas"] = {
167488,
167489,
},
["Plumas sagradas"] = {
167490,
},
["Crédito de plumas"] = {
167491,
},
["Añadir agua bendita"] = {
167493,
},
["Agua bendita añadida"] = {
167494,
},
["Crédito Agua bendita"] = {
167495,
},
["Agua bendita"] = {
167496,
},
["Crédito Habla con Faucefasta"] = {
167500,
176304,
},
["Reproducir escena de cliente: Gronn destrozado"] = {
167506,
},
["Invocar a Krikka"] = {
167507,
},
["Reproducir escena de cliente: Crédito de misión Gronn destrozado"] = {
167509,
},
["Forzar lanzamiento de Invocar a Krikka"] = {
167511,
},
["Reproducir escena de cliente: Cancelar Gronn destrozado"] = {
167512,
},
["En grilletes"] = {
167513,
167515,
167524,
},
["Facultades totalmente desbloqueadas"] = {
167517,
167518,
168021,
},
["Trampa para rylaks"] = {
167520,
},
["Invocar Mano Destrozada"] = {
167521,
},
["Orden del Rey Garra"] = {
167522,
},
["Ojos"] = {
167536,
},
["Transportando cajón"] = {
167539,
279671,
280147,
313797,
372485,
373664,
377278,
377279,
382644,
390430,
390904,
399082,
407964,
457128,
457394,
1229166,
},
["Impacto de orbe de sangre"] = {
167540,
},
["Desenganchando"] = {
167545,
},
["Forzar lanzamiento - Invocar a Greblin Velochispa (asignador de misiones)"] = {
167546,
},
["Caída de Terokk: Invocar actor lítico"] = {
167548,
},
["Teletransporte del altar"] = {
167550,
},
["Canalizar orbe Foso Sangrante"] = {
167551,
},
["Altar Foso Sangrante FX (Vert)"] = {
167552,
},
["Cavando"] = {
167553,
171372,
171373,
246726,
246857,
254080,
259523,
259724,
266072,
296434,
307349,
363325,
369997,
369998,
370464,
374632,
376778,
390753,
433043,
434489,
450155,
455805,
1216541,
1240554,
1244389,
1247037,
1261280,
1273297,
1277032,
1277034,
},
["Hueso encontrado"] = {
167557,
},
["Tajo de sombra"] = {
167558,
167559,
170466,
174433,
211473,
212028,
212030,
212071,
220304,
224607,
224611,
224612,
270601,
272012,
387607,
457502,
1311941,
1311942,
},
["Veneno atroz"] = {
167565,
167566,
167569,
167728,
168589,
168606,
},
["Peckers el Majestuoso"] = {
167568,
},
["Elekk herido"] = {
167570,
},
["Enfoque de aluvión de escarcha"] = {
167572,
},
["Caída de Terokk: Invocar guardia de la garra"] = {
167574,
},
["Activador general 1 para Rexxar"] = {
167575,
},
["Invocar a Drek'Thar en el Bosque de los Espíritus"] = {
167578,
},
["Invocar a Nobundo en el Bosque de los Espíritus"] = {
167579,
},
["Invocar a Ka'alu"] = {
167580,
168579,
174120,
},
["Forzar lanzamiento de Invocar a Ka'alu"] = {
167581,
},
["Aullido primigenio"] = {
167583,
},
["Explosión sobrecalentada"] = {
167589,
},
["Amputación de Garrafilada"] = {
167593,
167613,
177400,
},
["Uñas desgarradoras"] = {
167597,
},
["Garrison - Attack - Stage 3 - End Scenario Stage"] = {
167601,
},
["Mecatrituradora personalizada"] = {
167608,
},
["Escena de luciérnaga"] = {
167611,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["Pico afilado"] = {
167614,
278139,
},
["Golpe resonante"] = {
167616,
224738,
244321,
248475,
254926,
257997,
343209,
1271553,
},
["Lucha a muerte"] = {
167624,
167751,
167776,
},
["Pluma de sangre"] = {
167625,
167626,
167627,
},
["Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167635,
},
["Cancel Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167636,
},
["Salir del Malavía"] = {
167638,
167639,
167644,
167645,
},
["Ráfaga de púas"] = {
167642,
},
["Seguidor: Blook"] = {
167643,
},
["Plumas sueltas"] = {
167647,
167648,
167649,
167650,
},
["Activar todos los montones de ceniza"] = {
167651,
},
["Ruina elemental"] = {
167652,
167653,
167654,
},
["Item - Death Knight T17 Frost 4P Driver"] = {
167655,
170205,
},
["Duerme sentado"] = {
167659,
279653,
},
["Malavía"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["Misil Arcano"] = {
167669,
},
["Romper la Marea Oscura"] = {
167673,
},
["Aliento solar"] = {
167679,
167687,
1242138,
},
["Explosión de roca"] = {
167681,
177318,
380485,
380487,
380557,
381298,
383460,
383461,
383462,
386352,
386360,
386381,
389284,
389555,
397725,
472370,
1228449,
1228462,
1228473,
1229341,
1230365,
1230480,
1303963,
},
["Item - Priest T17 Holy 4P Bonus"] = {
167684,
167697,
},
["Garrison - Construct - Not Moving"] = {
167685,
},
["Evento de Hansel"] = {
167689,
},
["Crédito de muerte: Marea Oscura"] = {
167692,
167750,
170521,
170614,
170870,
171115,
},
["Item - Priest T17 Discipline 4P Bonus (Penance)"] = {
167694,
},
["Pensamientos claros"] = {
167695,
},
["Bandera del evento de Hansel"] = {
167698,
},
["Item - Shaman T17 Restoration 4P Bonus (Chain Heal)"] = {
167702,
},
["Armonía de los elementos"] = {
167703,
},
["Activar a Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
178678,
},
["Radiación solar"] = {
167708,
167710,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["Item - Druid T17 Restoration 4P Bonus (Genesis)"] = {
167714,
},
["Sabiduría de la Naturaleza"] = {
167715,
177794,
},
["Orientación de Chi-Ji"] = {
167717,
},
["Item - Monk T17 Mistweaver 4P Bonus"] = {
167718,
},
["Rocas"] = {
167720,
226230,
},
["Trampa de hierro"] = {
167724,
180609,
},
["Chivo espectral"] = {
167731,
},
["Trampa armada"] = {
167733,
},
["¡Herido!"] = {
167734,
172200,
},
["Entrega de moneda de la Horda 04 x5"] = {
167735,
},
["Entrega de moneda de la Horda 04 x25"] = {
167736,
},
["Entrega de moneda de la Horda 04 x100"] = {
167737,
},
["Aura agostadora"] = {
167738,
167739,
},
["Item - Paladin T17 Protection 4P Bonus"] = {
167740,
},
["Defensor de la Luz"] = {
167742,
},
["Vapor de agua bendita"] = {
167744,
},
["Un posible aliado: escena de transición"] = {
167747,
},
["Victoria de la Alianza"] = {
167748,
177783,
},
["Victoria de la Horda"] = {
167749,
177782,
},
["Cargando roca grande"] = {
167754,
},
["Buscador de sangre"] = {
167755,
167759,
167762,
167765,
167767,
},
["Ciudadela - Portador de confalón - Horda"] = {
167758,
},
["Marcar a jefe para lanzamiento"] = {
167760,
},
["Cosmetic Gore Howl"] = {
167761,
},
["Atraer viento"] = {
167763,
},
["Marcar acechador buscador de sangre"] = {
167766,
},
["Reproducir introducción de Khadgar"] = {
167768,
173155,
},
["Teletransporte a Tanaan"] = {
167771,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["Explosión cegadora"] = {
167774,
396520,
1213327,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Ciudadela - Portador de confalón - Horda (tu facción)"] = {
167779,
},
["Gafas de sol ogras"] = {
167780,
},
["Tajo de vendaval"] = {
167781,
268403,
268419,
},
["Visual de cuadro"] = {
167790,
},
["Hoja de huracán"] = {
167791,
},
["Entrega de moneda de la Horda 03 x5"] = {
167793,
},
["Entrega de moneda de la Horda 03 x25"] = {
167794,
},
["Entrega de moneda de la Horda 03 x100"] = {
167795,
},
["Entrega de moneda de la Horda 02 x5"] = {
167796,
},
["Entrega de moneda de la Horda 02 x25"] = {
167797,
},
["Entrega de moneda de la Horda 02 x100"] = {
167798,
},
["Entrega de moneda de la Horda 01 x5"] = {
167799,
},
["Entrega de moneda de la Horda 01 x25"] = {
167800,
},
["Entrega de moneda de la Horda 01 x100"] = {
167801,
},
["Invocar marrano Picovaja"] = {
167802,
},
["Visual de Jennica"] = {
167804,
},
["Invocar a Velonara"] = {
167805,
},
["Muerte piadosa"] = {
167806,
171961,
},
["Marcar a jefe para Carga de salto"] = {
167813,
},
["Azuka Furiafilo"] = {
167816,
},
["Invocar a Hulda"] = {
167818,
},
["Funda de arma ogra"] = {
167820,
},
["Portal a Ashran"] = {
167821,
167840,
},
["Goren comiendo carne"] = {
167829,
167836,
},
["Destruir cristal de alma"] = {
167832,
},
["Gafas de hipnosis"] = {
167833,
},
["Portal a Gorgrond"] = {
167835,
373516,
},
["Allow Tormmok Follower Quest"] = {
167837,
},
["Hipnotizar alimaña"] = {
167839,
},
["Seguidor: Gran Centurión Tormmok"] = {
167843,
},
["Taxi: Shadowmoon Garrison to Broken Precipice, Nagrand"] = {
167848,
},
["Marco de unidad"] = {
167854,
177684,
244310,
252157,
262260,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["Portal a Talador"] = {
167859,
},
["Portal a Nagrand"] = {
167861,
1223329,
},
["Tog el Procuratierra"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["Gemido de Murmullo"] = {
167865,
},
["Saquear y desvalijar"] = {
167874,
167875,
167876,
},
["Arrastre con cadena"] = {
167879,
167880,
167881,
167882,
172860,
176287,
},
["Golpe de Garfaoscura"] = {
167883,
176227,
177134,
},
["Garrison - Attack - Stage 3 - Begin Scenario Timer"] = {
167886,
},
["Roca Negra: Armar prisioneros (A)"] = {
167887,
},
["Khadgar Animation Small"] = {
167890,
},
["Khadgar Animation Big"] = {
167891,
},
["Serrar"] = {
167895,
167896,
167897,
168641,
},
["Buscar madera de ciudadela"] = {
167898,
167924,
},
["Alma rota"] = {
167899,
167926,
340784,
340786,
344919,
},
["Desaparición de ayudantes"] = {
167900,
},
["Terokk's Fall: Longer Blackout"] = {
167901,
},
["Resistente a llama vil"] = {
167909,
},
["Chalupa Kvaldir"] = {
167910,
230464,
230491,
},
["Aprendiz leñador"] = {
167911,
},
["Códice demoníaco"] = {
167916,
176538,
176543,
176545,
176546,
},
["Summon Grunt Combatant"] = {
167918,
167939,
},
["Ping Combatant Summoner"] = {
167919,
},
["Armar"] = {
167920,
169448,
169449,
237764,
265138,
348276,
348524,
},
["Kill Summoned Combatant"] = {
167921,
},
["Poder"] = {
167922,
183130,
204277,
279106,
279107,
279108,
279110,
279113,
279115,
279117,
281483,
282002,
282003,
283845,
283846,
289667,
289668,
289669,
289670,
289671,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
289749,
289750,
289751,
289752,
289753,
289754,
289755,
289756,
289757,
289758,
289759,
289760,
289761,
289762,
289763,
289764,
289920,
306206,
309006,
309010,
341429,
341430,
342788,
343483,
343518,
343868,
344613,
344687,
344831,
344871,
344902,
345279,
345280,
345366,
346061,
346418,
346514,
347675,
347725,
347979,
348400,
348401,
358653,
358654,
358655,
358656,
358657,
358732,
369889,
369890,
403743,
1249354,
1249355,
1249356,
1249357,
1249358,
1249572,
},
["Meet Me in the Cavern: Quest Accept"] = {
167925,
},
["Cierre"] = {
167929,
167933,
169163,
169164,
169440,
169441,
169442,
169443,
169444,
169446,
182829,
},
["Summon Cavalry Combatant"] = {
167930,
167938,
},
["A Worthy Vessel: Phase Aura"] = {
167934,
},
["Invocar a Homer"] = {
167936,
169166,
169168,
},
["Invocar a Tommy Joe"] = {
167937,
169167,
169169,
},
["Iniciar envío"] = {
167940,
},
["A Worthy Vessel: Teleport"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["Oficial leñador"] = {
167946,
},
["Experto leñador"] = {
167947,
},
["Investigación: Tinta de guerra"] = {
167948,
167950,
},
["Muerte de alma atormentada"] = {
167951,
199383,
},
["Peon Axe Visual"] = {
167957,
},
["Kill Your Hundred: Teleport to Center"] = {
167960,
},
["Invocar peón leñador de la Horda"] = {
167961,
168043,
168200,
170206,
170501,
},
["Summon Lumberjack Faction Picker"] = {
167962,
167970,
168202,
170162,
170499,
},
["Early Cave-In Phase Time"] = {
167963,
},
["Darktide Kill Credit"] = {
167964,
},
["Zona de zarzas"] = {
167966,
167967,
167977,
177497,
},
["Spawn Dead and On Fire"] = {
167968,
},
["Estrella dorada"] = {
167971,
289409,
},
["Rápel de leñador"] = {
167972,
167974,
},
["Área de emboscada"] = {
167973,
},
["Encima del tanque"] = {
167976,
},
["Filo dentado"] = {
167978,
172657,
192315,
298739,
298756,
313673,
344311,
344312,
},
["Cerveza deliciosa"] = {
167982,
},
["Frustrar a los arakkoa"] = {
167990,
},
["Post Wave Event Conversation"] = {
167991,
},
["Llamar al vindicador Mo'mor"] = {
167995,
},
["The Avatar of Terokk: Summon Vehicle"] = {
167996,
},
["Invocar a la cazadora de las Sombras Kajassa"] = {
167997,
},
["Lanzallamas del Taller"] = {
168000,
},
["Entregar"] = {
168001,
168107,
235588,
},
["Poder de los Grito de Guerra"] = {
168008,
168620,
},
["Zona de flechas"] = {
168012,
},
["Invocar a la Madre cuervo de las Tierras Bajas Arrasadas - Maestro"] = {
168022,
},
["Lanzallamas del Taller Silbapellizco - Maestro (ELP)"] = {
168024,
},
["Mochila de mesnadero"] = {
168026,
170069,
},
["Sierra de mano de mesnadero"] = {
168028,
},
["Desafío ardiente"] = {
168029,
168030,
},
["Blazing Arrow Cosmetic"] = {
168031,
168033,
168034,
169188,
169189,
169190,
169191,
169196,
169197,
},
["Cólera de la naturaleza"] = {
168040,
169574,
169575,
176264,
182627,
182654,
207674,
332350,
332351,
},
["Piel de brezo"] = {
168041,
168491,
},
["Excavación"] = {
168044,
168045,
168046,
168057,
168058,
168060,
168061,
168062,
168066,
168073,
169127,
455799,
459344,
},
["Batalla de las cumbres - Reaparición de jefe"] = {
168047,
306859,
},
["Cosmetic - HoldRifle and Shoot B"] = {
168049,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low"] = {
168052,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med"] = {
168054,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic High (Burning)"] = {
168056,
},
["Bendición sombría de Shango"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["Llamar a los héroes"] = {
168065,
},
["Cosmetic - HoldRifle and Shoot A"] = {
168068,
},
["Cosmetic - Shoot A"] = {
168069,
},
["Llamar a los elementos"] = {
168070,
},
["Heal Cosmetic"] = {
168074,
168075,
168076,
},
["Batalla de las cumbres - Invocar campeón"] = {
168077,
},
["Grito desintegrador"] = {
168085,
},
["Barricada de aniquilación"] = {
168086,
168203,
169202,
},
["Torre de aniquilación B"] = {
168087,
168090,
168091,
},
["Muro Arcano"] = {
168089,
168098,
168099,
192933,
373290,
},
["Torre de aniquilación A"] = {
168093,
168094,
168096,
},
["Bomba trituradora"] = {
168097,
},
["Activador de área de quemador de esporas"] = {
168100,
},
["Aullido desconcertante"] = {
168104,
178522,
196543,
255899,
357943,
},
["Mareas rápidas"] = {
168105,
},
["Talentos de nivel 2 desbloqueados"] = {
168109,
},
["Talentos de nivel 3 desbloqueados"] = {
168110,
},
["Talentos de nivel 4 desbloqueados"] = {
168111,
},
["Talentos de nivel 5 desbloqueados"] = {
168113,
},
["Talentos de nivel 6 desbloqueados"] = {
168114,
},
["Establece tu ciudadela"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["Delicado montaje de Didi"] = {
168121,
169078,
},
["Coger llaves"] = {
168122,
233981,
},
["¡A la carga!"] = {
168125,
169784,
183682,
289572,
323965,
325271,
325273,
357760,
357763,
357764,
382431,
1259633,
},
["Lanzador de napalm"] = {
168127,
},
["Bastón de cristalero"] = {
168130,
},
["Avatar de Terokk"] = {
168131,
174708,
},
["Establecer fase"] = {
168136,
271239,
271820,
273047,
273063,
},
["El avatar de Terokk: Fase de desaparición AICast"] = {
168140,
178794,
},
["Nivel de conjunto"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168245,
168389,
},
["Escena de cucaracha"] = {
168145,
},
["Aumentar nivel"] = {
168154,
168155,
168156,
168157,
168158,
168159,
168160,
168161,
168162,
168235,
168236,
168237,
168238,
168239,
168240,
168241,
168246,
168395,
189387,
},
["Llevando calabacín"] = {
168166,
172879,
246680,
},
["Machaque gronn"] = {
168167,
168227,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["Murciélago"] = {
168171,
168173,
189823,
},
["Arena Credit"] = {
168182,
},
["Trigger Charge"] = {
168185,
},
["Llevando un saco"] = {
168189,
172964,
370753,
},
["Resucitando a Dionor"] = {
168190,
},
["Visual de tumba"] = {
168193,
},
["Canalización de nigromante"] = {
168194,
},
["Llevando calabacín 2"] = {
168195,
},
["Misil de canalización de nigromante"] = {
168196,
},
["Cohete guiado \"Diana\" XD-57"] = {
168207,
378089,
},
["Taxi: Ciudadela Fuego Glacial a Despeñadero Quebrado, Nagrand"] = {
168209,
},
["Invocar objetivo de salto"] = {
168211,
},
["Colisión de estrella de hierro"] = {
168217,
168218,
179530,
179531,
},
["Rayo descombobulador conservado"] = {
168224,
},
["Combustible de cohete"] = {
168225,
194021,
},
["Ala rota"] = {
168230,
},
["Dar botín"] = {
168231,
},
["Invocar máquina voladora de bolsillo desechable"] = {
168232,
170407,
},
["Anclaje de la Horda de Hierro"] = {
168251,
168252,
},
["¡Por los aires!"] = {
168253,
184194,
373690,
},
["Tirando"] = {
168254,
168256,
254149,
254166,
307271,
307840,
313684,
462615,
464746,
468294,
468295,
1270894,
},
["Visual de rebelión ogra"] = {
168260,
},
["Marcar Hojatrueno"] = {
168262,
},
["Marcar Hojatrueno periódicamente"] = {
168263,
},
["Garrison - Attack - Victory - Horde - Medium"] = {
168265,
},
["Garrison - Attack - Victory - Horde - Low"] = {
168266,
},
["Activar celador olvidado"] = {
168267,
},
["Cosmetic Channeling"] = {
168271,
},
["Ensamblaje olvidado"] = {
168272,
168276,
},
["Efecto permanente de Dionor invocado"] = {
168277,
},
["Sonido de canto de Kargath"] = {
168278,
},
["Activar energizador olvidado"] = {
168281,
},
["Marcar acólito"] = {
168282,
},
["Unidad de carga flotante"] = {
168283,
},
["Visual de abalorio"] = {
168285,
},
["El avatar de Terokk: Muerte de Kargath"] = {
168287,
170424,
170439,
},
["Modelo de hechizo de arqueología"] = {
168289,
},
["Hacha Lobo Gélido con marcas de colmillos"] = {
168290,
},
["Talla adornada de antepasados Lobo Gélido"] = {
168291,
},
["Zapatos para la nieve de piel de lobo"] = {
168292,
},
["Tambores de anunciaguerras"] = {
168293,
},
["Bramadera gritadora"] = {
168294,
},
["Pica ceremonial Grito de Guerra"] = {
168295,
},
["Martillo de trabajador de metal"] = {
168296,
},
["Fuelle elemental"] = {
168297,
184919,
},
["Cuchilla Roca Negra"] = {
168298,
},
["Hacha partidora pesada"] = {
168299,
},
["Daga ganchuda"] = {
168300,
},
["Anzuelo con púas"] = {
168301,
},
["Ojo calcificado en un tarro"] = {
168302,
},
["Agujas para tatuajes ceremoniales"] = {
168303,
},
["Ídolo de marfil rajado"] = {
168304,
},
["Talismán ancestral"] = {
168305,
},
["Frasco de pirograsa"] = {
168306,
},
["Collar de dientes de gronn"] = {
168307,
},
["Profecía del Juicio Final"] = {
168308,
},
["Piedra de sucesión Quebrantarrocas"] = {
168309,
},
["Esposas de piedra"] = {
168310,
},
["Figurilla de ogro"] = {
168311,
},
["Talla de pictogramas"] = {
168312,
},
["Escudo de gladiador"] = {
168313,
},
["Mortero y majadero"] = {
168314,
},
["Ojo de Har'gunn el Ciego"] = {
168315,
},
["Dentadura postiza de piedra"] = {
168316,
},
["Arnés para montar rylaks"] = {
168317,
},
["Estela de decreto imperial"] = {
168318,
},
["Anillo de dedo del pie del Rey Hechicero"] = {
168319,
},
["Mazo de guerra de cabecilla Mazo de Guerra"] = {
168320,
},
["Atrapasueños"] = {
168321,
},
["Urna funeraria"] = {
168322,
},
["Pergaminos de decreto"] = {
168323,
},
["Orbe solar"] = {
168324,
313017,
1254323,
1254326,
1254353,
1254355,
},
["Reloj de sol"] = {
168325,
},
["Máscara de sacerdote de la garra"] = {
168326,
},
["Atrapasueños de desterrado"] = {
168327,
},
["Cristal apexis"] = {
168328,
},
["Jeroglífico apexis"] = {
168329,
},
["Pergamino apexis"] = {
168330,
},
["Partepicos de Terokk"] = {
168331,
},
["Crear abalorio"] = {
168339,
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
1270703,
},
["Lobo fantasmal Aggra"] = {
168340,
},
["Sistema de reparto personal \"Aterracielos\""] = {
168342,
168343,
},
["Asar malvavisco"] = {
168346,
260079,
1294726,
},
["Olvidar Leña"] = {
168353,
},
["Lanzamiento de cápsula"] = {
168354,
},
["Envuelto en telaraña"] = {
168355,
168357,
168358,
178695,
178699,
178700,
178701,
212483,
212489,
212491,
212511,
212512,
212514,
212579,
212599,
212606,
212608,
212609,
212667,
215188,
226073,
461388,
461392,
},
["Soltar pez"] = {
168359,
202097,
202099,
202103,
214112,
},
["Impacto de cápsula"] = {
168360,
180855,
181326,
181363,
187996,
},
["Micromochila cohete GG-117"] = {
168362,
378090,
},
["Salto propulsado"] = {
168363,
270199,
296383,
404215,
},
["Pez atrapado"] = {
168364,
262060,
373490,
1239108,
},
["Invocar a Helechus"] = {
168365,
177446,
},
["Frenesí bombardero"] = {
168367,
},
["Llegada a Avanzada de las Bestias"] = {
168368,
},
["Garras en la noche"] = {
168369,
168371,
168372,
},
["Vid enredadora"] = {
168375,
168376,
168377,
168378,
},
["Colmillos del depredador"] = {
168392,
},
["Tormenta de lluvia localizada"] = {
168393,
},
["El avatar de Terokk: Transformación en efigie"] = {
168397,
},
["Fijación de objetivo de Fuego rápido"] = {
168398,
},
["Salto rabioso"] = {
168399,
168400,
168964,
168965,
168970,
},
["Aura de asalto trol 2"] = {
168405,
312313,
},
["Robogallo"] = {
168407,
168496,
168508,
},
["Establos de la Horda: cambiar a taller 03"] = {
168411,
},
["Soldado"] = {
168413,
243229,
},
["Sargento"] = {
168415,
168432,
},
["Sargento primero"] = {
168416,
},
["Alférez"] = {
168417,
},
["Caballero"] = {
168418,
},
["Teniente caballero"] = {
168419,
},
["Capitán caballero"] = {
168420,
},
["Campeón caballero"] = {
168421,
},
["Teniente coronel"] = {
168422,
},
["Comandante"] = {
168423,
243231,
},
["Mariscal"] = {
168424,
},
["Mariscal de campo"] = {
168425,
},
["Gran mariscal"] = {
168426,
},
["Protector de la ciudad"] = {
168427,
168428,
168444,
},
["Explorador"] = {
168430,
374678,
},
["Bruto"] = {
168431,
177004,
},
["Capataz primero"] = {
168433,
},
["Gran capataz"] = {
168434,
},
["Guardia de piedra"] = {
168435,
},
["Guardia de sangre"] = {
168436,
},
["Legionario"] = {
168437,
},
["Centurión"] = {
168438,
},
["Campeón"] = {
168439,
277789,
278584,
283792,
},
["Teniente general"] = {
168440,
},
["General"] = {
168441,
},
["Señor de la Guerra"] = {
168442,
},
["Gran Señor de la Guerra"] = {
168443,
},
["Taller de la Horda: cambiar a establos 03"] = {
168445,
},
["Cebo de aguijonero de espinas gélidas"] = {
168448,
},
["Establos de la Alianza: cambiar a taller 03"] = {
168449,
},
["Taller de la Alianza: cambiar a establos 03"] = {
168452,
},
["Armadura rota"] = {
168460,
},
["Invocar colisión de cápsula de la Horda de Hierro"] = {
168461,
168462,
},
["Invocar hostigador de la Horda de Hierro"] = {
168463,
168464,
},
["Pescar peces"] = {
168465,
},
["Caer"] = {
168467,
324199,
350544,
400153,
400455,
412452,
},
["Frenesí antiguo"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["Hogar lejos del hogar"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["¡A por la Luz!"] = {
168492,
},
["Extraer almas"] = {
168493,
168526,
252017,
252018,
270804,
270808,
357119,
},
["Explosion Trigger"] = {
168494,
194040,
},
["Cofre"] = {
168498,
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
433669,
1281682,
},
["Prueba de saltarse construcción de edificio de la ciudadela"] = {
168505,
},
["Artefacto antiguo"] = {
168506,
176722,
},
["Crear envío de madera"] = {
168507,
169082,
},
["Reemplazar cebo"] = {
168510,
169212,
},
["Finalizar taxi"] = {
168512,
},
["Impacto Arcano"] = {
168513,
168516,
168518,
300359,
},
["Fuego de torreta"] = {
168517,
185186,
194408,
},
["Probar torreta centinela"] = {
168519,
},
["Entereza del modelador"] = {
168520,
},
["Crear madera +05"] = {
168523,
},
["Crear madera +10"] = {
168524,
},
["Crear madera +20"] = {
168525,
},
["Forzar explosión"] = {
168528,
},
["Misión - Explosión de portal de mago, parte 2"] = {
168529,
},
["Invocar a Ka'alu, la Madre cuervo - Maestro"] = {
168530,
168567,
},
["Expulsar almas"] = {
168532,
168533,
},
["Maestría: Sobrecarga elemental"] = {
168534,
},
["Guante de poder de megapuñetazo"] = {
168538,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Primals"] = {
168546,
},
["Torreta centinela"] = {
168549,
168550,
173498,
},
["Torretas centinela"] = {
168551,
},
["Guantelete de fuerza neumática"] = {
168555,
168653,
},
["Enviar evento - En alas de ébano completo"] = {
168558,
},
["Venganza de gor'vosh"] = {
168559,
},
["¡Te protegeremos! Horda"] = {
168560,
},
["Vulnerabilidad de la Venganza de gor'vosh"] = {
168561,
},
["Venganza de los Machacabrasas"] = {
168564,
},
["Vulnerabilidad de la Venganza de los Machacabrasas"] = {
168565,
},
["Embozo de llamas"] = {
168566,
},
["Vínculo vil"] = {
168569,
},
["Comer ogro"] = {
168570,
},
["Flagquest 36294"] = {
168572,
},
["Flagquest 36295"] = {
168574,
},
["Invocar a Desollabrazos"] = {
168576,
},
["Cadenas viles"] = {
168577,
186589,
232717,
},
["Summon Raven Rider 1"] = {
168580,
},
["Invocar a la Oracuervo Ka'alu - Maestro"] = {
168581,
},
["Summon Raven Rider 2"] = {
168582,
},
["Summon Raven Rider 3"] = {
168583,
},
["Invocar a Reshad"] = {
168584,
168918,
181338,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Fuerza de los Grito de Guerra"] = {
168586,
168587,
},
["Hoja gemebunda"] = {
168590,
168591,
168592,
},
["Rajar y quemar"] = {
168593,
168594,
168599,
168603,
},
["Venganza del destructor"] = {
168595,
},
["Venganza del modelador"] = {
168596,
},
["Reproducir escena de cliente: Vista de Espíritu"] = {
168597,
},
["+10 madera"] = {
168600,
},
["Vulnerabilidad de la venganza del modelador"] = {
168601,
},
["Vulnerabilidad de la venganza del destructor"] = {
168602,
},
["Administrar"] = {
168609,
168610,
311013,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["Invocar a Kolrigg Stoktron"] = {
168612,
},
["Invocar a Lunzul"] = {
168613,
},
["Colisión de cañón"] = {
168618,
168619,
279578,
279580,
},
["¡Asaltantes Grito de Guerra!"] = {
168626,
170185,
},
["Rebanar alma"] = {
168629,
},
["Azufre"] = {
168630,
168633,
168637,
168638,
},
["El Círculo de los Retos: Varamhu - Aura cosmética"] = {
168631,
},
["Tótem de aire activado"] = {
168632,
},
["Desactivar tótems"] = {
168635,
},
["Haz celestial, Relámpago"] = {
168640,
},
["Color del vórtice rojo brillante (menos feo)"] = {
168642,
},
["Contratar a Ulna Trilladora"] = {
168643,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["Contratar a Bruma Rocapresta"] = {
168645,
176946,
},
["Reptar"] = {
168646,
},
["Crear madera"] = {
168647,
168942,
168954,
258427,
},
["Reagrupar a la Horda"] = {
168651,
},
["Crédito de pedido de leñador"] = {
168652,
},
["Lanzamiento de llamas"] = {
168654,
168656,
},
["Varita de burbujas"] = {
168657,
},
["Cosmetic - Ghost"] = {
168665,
},
["Cría de pisallanuras"] = {
168668,
},
["Kirin Tor Control Aura"] = {
168673,
},
["Crear arma"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
1261787,
},
["Crear objeto para el cuello"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
},
["Crear objeto para las piernas"] = {
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
454411,
469457,
},
["Crear objeto para el pecho"] = {
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
454408,
469461,
},
["Barricada de aniquilación Garrosh"] = {
168692,
168693,
},
["Roobygalleta"] = {
168697,
},
["Invocar a Rooby"] = {
168698,
168767,
},
["Tonterías del Puerto de Hierro 01"] = {
168765,
},
["Tonterías del Puerto de Hierro 02"] = {
168768,
},
["Tonterías del Puerto de Hierro 03"] = {
168769,
},
["Fuerza destructiva"] = {
168770,
175061,
},
["Aturdir a los jugadores"] = {
168771,
},
["Tótem de tierra activado"] = {
168773,
},
["Haz celestial, Naturaleza"] = {
168775,
},
["Haz celestial, Agua"] = {
168777,
},
["Tonterías del Puerto de Hierro 04"] = {
168778,
},
["Haz celestial, Fuego"] = {
168779,
},
["Tótem de agua activado"] = {
168780,
},
["Tótem de fuego activado"] = {
168781,
},
["Marcar jugadores"] = {
168782,
},
["Tonterías del Puerto de Hierro 05"] = {
168784,
},
["Tonterías del Puerto de Hierro 06"] = {
168785,
},
["Jefe final"] = {
168786,
168788,
},
["Tonterías del Puerto de Hierro 07"] = {
168787,
},
["Trigger Conversation"] = {
168789,
285903,
294854,
296217,
296299,
307424,
307425,
316658,
316660,
326681,
326691,
383957,
441654,
450810,
450812,
463695,
},
["Reconstitución vil"] = {
168791,
},
["Sigilo de Atracción letal"] = {
168793,
},
["Escrito sobre Traslación"] = {
168795,
},
["Libro sobre Forma de vuelo"] = {
168796,
},
["Pergamino de Toque de fatalidad"] = {
168797,
},
["Manual del ladrón"] = {
168798,
},
["Tablilla de Lobo fantasmal"] = {
168799,
},
["Grimorio de Convertir demonio"] = {
168800,
},
["Manual de Salto heroico"] = {
168801,
},
["Tratado del carcelero"] = {
168802,
},
["Códice de Ascensión"] = {
168803,
},
["Vines Cosmetic Channel"] = {
168807,
},
["Vete a casa, Rooby"] = {
168813,
},
["Chuchería de Rooby"] = {
168815,
},
["Seguidora: Kimzee Silbapellizco"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["Toxinas atrapamoscas"] = {
168827,
168829,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Coraje embriagador"] = {
168832,
},
["[DND]Todo en su sitio"] = {
168834,
177839,
178541,
178542,
183895,
},
["Paño de tejido de maleficio"] = {
168835,
169669,
},
["Bordado de tejido de maleficio"] = {
168836,
168864,
},
["Manto de tejido de maleficio"] = {
168837,
},
["Capucha de tejido de maleficio"] = {
168838,
},
["Leotardos de tejido de maleficio"] = {
168839,
},
["Guantes de tejido de maleficio"] = {
168840,
},
["Toga de tejido de maleficio"] = {
168841,
},
["Brazales de tejido de maleficio"] = {
168842,
},
["Zapatillas de tejido de maleficio"] = {
168843,
},
["Cinturón de tejido de maleficio"] = {
168844,
},
["Capa de tejido de maleficio poderosa"] = {
168845,
},
["Capa de tejido de maleficio liviana"] = {
168846,
},
["Capa de tejido de maleficio luminosa"] = {
168847,
},
["Bolsa de tejido de maleficio"] = {
168848,
},
["Alfombra deslizante"] = {
168850,
169952,
},
["Alfombra voladora en miniatura"] = {
168851,
},
["Capucha suntuosa"] = {
168852,
},
["Togas suntuosas"] = {
168853,
},
["Leotardos suntuosos"] = {
168854,
},
["Esencia de tejido de maleficio"] = {
168855,
},
["Esencia de tejido de maleficio superior"] = {
168856,
},
["Poner todo en su sitio"] = {
168857,
168899,
},
["Bancal del Alba"] = {
168858,
},
["Bancal de las Tierras Bajas Arrasadas"] = {
168859,
},
["Sustraer 5 monedas"] = {
168860,
},
["Dummy Aura - Garrison Attack 001"] = {
168862,
},
["Cancelar aura de prueba - Aura de prueba - Ataque a la ciudadela 001"] = {
168863,
},
["Cebo de pinza de Caparaluna"] = {
168868,
},
["Eliminar clon"] = {
168869,
},
["Cosmetic Attack Loop"] = {
168872,
},
["Cosmetic - Shoot C"] = {
168875,
},
["Cosmetic - HoldRifle and Shoot C"] = {
168876,
},
["Dummy Aura - Garrison attack fires on"] = {
168882,
},
["Cancelar aura de prueba - Aura de prueba - Fuego de ciudadela activado"] = {
168884,
},
["Escudo elemental activado"] = {
168886,
},
["Seda ácida"] = {
168892,
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["Tierra resonante"] = {
168897,
},
["Ritual de canalización de Krikka"] = {
168898,
},
["Portal: Escudo de Tormenta"] = {
168900,
176246,
176247,
},
["Efecto de portal: Escudo de Tormenta"] = {
168901,
176245,
},
["Efecto de portal: Lanza de Guerra"] = {
168904,
176241,
},
["Esporas de Fuego"] = {
168905,
},
["Esporas de Escarcha"] = {
168906,
},
["Forzar lanzamiento de Invocar a Reshad"] = {
168919,
},
["Invocar a Percy"] = {
168920,
},
["Forzar lanzamiento de Invocar a Percy"] = {
168921,
},
["Invocar guardias de la garra"] = {
168924,
},
["Forzar lanzamiento de Invocar guardias de la garra"] = {
168925,
},
["Patada táctica"] = {
168930,
169413,
401065,
401067,
401069,
},
["Boleadora explosiva"] = {
168931,
168932,
168946,
168953,
},
["Niebla venenosa"] = {
168933,
463833,
463837,
},
["Justicia para Thrall: final del vídeo 01 - Sanación completa"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["Hoja devastadora"] = {
168939,
168955,
169073,
172538,
172891,
207057,
},
["Copia de Disparo de puntería"] = {
168941,
},
["Favor del líder"] = {
168947,
},
["Larry Test Polymorph Saberon"] = {
168949,
},
["Violent Crash Visual"] = {
168951,
},
["Vídeo de Al portal"] = {
168956,
176927,
177075,
177076,
177077,
},
["Cristal de defensa aérea"] = {
168958,
169398,
169399,
169458,
169459,
169496,
170921,
},
["Tótem de tierra sagrada"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["Invocar ciudadano"] = {
168973,
},
["Colisión de zepelín"] = {
168974,
},
["Cachorro de león marino"] = {
168977,
},
["Reshad"] = {
168978,
},
["Ráfaga demoníaca"] = {
168985,
},
["Otorgar botín"] = {
168990,
},
["Ping Aggra"] = {
168991,
},
["Sin retirada"] = {
168992,
},
["Muerte del guerrero"] = {
168993,
},
["Campo demoníaco"] = {
168995,
173604,
173714,
173795,
173885,
175168,
177959,
},
["Tormenta de Fuego V2 periódica"] = {
168996,
},
["Torrente de espadas"] = {
169000,
169001,
169002,
169004,
169007,
},
["Ping Horde Heroes"] = {
169003,
169337,
},
["Estrella de hierro"] = {
169005,
169006,
},
["Explosión de fuego vil"] = {
169017,
169019,
175729,
175730,
175744,
175769,
222570,
222571,
239759,
239760,
240456,
240457,
242356,
242357,
},
["Invocar familiar de fuego vil"] = {
169021,
178577,
},
["Invocar familiar de Pirosombra"] = {
169026,
178578,
},
["Invocar familiar ardiente"] = {
169027,
178576,
},
["Prototipo de chopper de mekigeniero"] = {
169029,
},
["Asiento eyector explosivo"] = {
169032,
},
["Paracaídas del asiento eyector"] = {
169034,
},
["Nova de Pirosombra"] = {
169035,
169036,
203346,
222575,
222576,
410139,
},
["Prototipo de meca-jarly"] = {
169037,
},
["Bota Roca Negra grande"] = {
169041,
},
["Erupción de estrella de hierro"] = {
169045,
169066,
169067,
},
["Bomba nociva"] = {
169048,
169058,
169059,
175647,
175650,
175657,
},
["Bomba nociva equipada"] = {
169049,
},
["Bomba de humo equipada"] = {
169050,
},
["Bomba psíquica equipada"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["Bomba cegadora equipada"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Complete Quest - Tracking Quest - Garrison Attack - See NEW Brightstone, Wolf Thorn"] = {
169057,
},
["Cancelar Marcado para morir"] = {
169065,
},
["Cosmetic - Archaeology"] = {
169068,
},
["Run to Group Credit"] = {
169070,
},
["Cancelar Tromba"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["Clavituerca Grasenlace"] = {
169076,
},
["Artilugio magnífico de Morden"] = {
169077,
},
["Partes de amortiguador"] = {
169080,
178242,
},
["Pinturas de guerra"] = {
169081,
178240,
208154,
},
["Fragmento luminoso"] = {
169091,
},
["Cristal temporal"] = {
169092,
178241,
},
["Furia de viento"] = {
169095,
},
["Furia de fuego"] = {
169096,
},
["Furia de tierra"] = {
169097,
},
["Furia de agua"] = {
169098,
},
["Impacto del veneno en el pecho"] = {
169099,
},
["Sangre vigorizante"] = {
169101,
169102,
169214,
176138,
},
["Logro de bolos"] = {
169103,
169104,
169105,
},
["Seda de araña"] = {
169107,
169109,
169111,
169114,
169115,
169116,
},
["Daño colateral"] = {
169108,
169110,
334779,
334783,
},
["Fuente de vida"] = {
169120,
169121,
169123,
279875,
337209,
},
["Génesis"] = {
169124,
169126,
169390,
169613,
173537,
173539,
175974,
175975,
175976,
175977,
175978,
175979,
175980,
177548,
1302255,
},
["Génesis de azotadoras"] = {
169125,
337558,
337561,
},
["Piernas saltarinas"] = {
169133,
169137,
169138,
},
["Residuo de engullidor saltarín"] = {
169134,
},
["Engullidor saltarín"] = {
169135,
},
["Salto del anacoreta"] = {
169139,
},
["Crear escala de cuerda"] = {
169141,
},
["Visual de escala de cuerda"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["Bienvenida a Ashran"] = {
169144,
169146,
},
["Portal de Ventormenta"] = {
169147,
},
["Inmersión pútrida"] = {
169148,
169149,
169150,
},
["Aguijón electrificado"] = {
169152,
},
["Invocar malandrín Pirosombra"] = {
169153,
},
["Invocar tramposo fuego vil"] = {
169154,
},
["Invocar tramposo ardiente"] = {
169155,
},
["Aliento demoníaco"] = {
169159,
169184,
169185,
173208,
173209,
176337,
176339,
},
["Jeremy's Test Everywhere Spell"] = {
169160,
},
["Herido y en el suelo"] = {
169161,
},
["El jugador daña a Puño Negro"] = {
169162,
},
["Golpe venenoso"] = {
169170,
169171,
169172,
215319,
259006,
278090,
317443,
456125,
456198,
},
["Escena de machaque de magnarón"] = {
169173,
},
["Forzar al jugador a infligir daño final a Puño Negro"] = {
169176,
},
["Arremetida colosal"] = {
169179,
169755,
169756,
175964,
175973,
},
["Escena de salida del ogron"] = {
169181,
},
["Gas venenoso"] = {
169182,
169186,
171871,
175187,
},
["Objeto de cuero 1"] = {
169193,
},
["Objeto de cuero 2"] = {
169194,
},
["Registrar el cadáver"] = {
169195,
224870,
224876,
224883,
263761,
},
["Torre de aniquilación D"] = {
169198,
169199,
},
["Crispación espinada"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancelar aura de prueba - Aura de prueba - Ataque a la ciudadela 002"] = {
169211,
},
["Cuidador de semillas Tomen - Venta"] = {
169213,
},
["Prole Miramuerte"] = {
169220,
},
["Llamar a Carapiño"] = {
169222,
},
["Club dólar de plata"] = {
169606,
},
["Logro - Comprobar Militarista y expansionista"] = {
169226,
169227,
},
["Ping Durotan Finale"] = {
169228,
},
["Poder de la Horda"] = {
169230,
},
["Prisión temporal"] = {
169235,
},
["Headbutt (Cosmetic)"] = {
169236,
169238,
169239,
},
["Shaman Kill Summoned Combatant"] = {
169242,
169243,
169245,
},
["Invocar - Azuka Furiafilo"] = {
169244,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancel Dummy Aura - Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169253,
},
["Marcar botas de Tanaan"] = {
169254,
},
["Marcar anillo de Tanaan"] = {
169255,
},
["Marcar manos de Tanaan"] = {
169256,
},
["Marcar muñecas de Tanaan"] = {
169257,
},
["Germinar hojañada"] = {
169265,
169266,
169306,
169320,
},
["Desfibriladores hipercargados 9000-XL"] = {
169268,
},
["Trepar telaraña"] = {
169271,
169293,
},
["Invocar guardianes de la Horda"] = {
169273,
169349,
169351,
169358,
169359,
169360,
169361,
},
["Geoda de poder"] = {
169281,
172062,
},
["Demolisher Volley Cosmetic"] = {
169282,
169285,
169286,
},
["Bestia quemada"] = {
169283,
},
["Crecimiento revitalizante"] = {
169287,
},
["Aura de seguimiento genérica [INTERNAL ONLY]"] = {
169289,
169290,
},
["Armadura exoesquelética neumática"] = {
169292,
},
["Portal: Lanza de Guerra"] = {
169294,
176243,
176244,
},
["Garrison - Attack - Primals - Spawn Plant Aura"] = {
169299,
},
["Garrison - Attack - Primals - Spawn Plant Visual Aura GetHit"] = {
169301,
},
["Aturdir a Durotan"] = {
169305,
169450,
},
["Garrison - Attack - Primals - Spawn Plant Visual Spawn"] = {
169313,
},
["Forcecast Summon Orc Ancestor"] = {
169315,
},
["Reproducir el primer hechizo de visión de Khadgar"] = {
169316,
},
["Invocar ancestro orco"] = {
169321,
},
["Descender - Haz"] = {
169326,
},
["Invocar anciano ogro"] = {
169327,
},
["Invocar arakkoa fantasmal"] = {
169328,
},
["Forcecast Ghostly Arakkoa Ancestor"] = {
169329,
},
["Forcecast Summon Ancient Ogre"] = {
169330,
},
["Atronatierra"] = {
169331,
169332,
},
["Justicia para Thrall: La muerte fingida de Garrosh"] = {
169333,
},
["Tierra agrietada"] = {
169334,
169342,
169343,
},
["Rescatar armadura"] = {
169335,
},
["Baliza vil"] = {
169338,
},
["Toque de fatalidad"] = {
169340,
179977,
179978,
182170,
185062,
186872,
189434,
},
["Machaque victorioso"] = {
169344,
},
["Pilar vil"] = {
169350,
},
["Púa vil"] = {
169352,
169354,
169362,
169364,
169377,
171239,
171240,
171241,
171243,
199104,
203330,
203331,
203335,
203338,
204075,
218146,
218311,
218322,
218335,
233219,
240107,
240109,
240222,
240224,
240225,
243163,
248696,
248697,
248701,
248702,
1242909,
1242916,
1242973,
1242997,
1250630,
},
["Aventurera Desii y Perrito"] = {
169353,
},
["Flor de canto"] = {
169355,
},
["Serenata melódica pura"] = {
169356,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["Bendición de los naaru"] = {
169365,
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["Con clase"] = {
169374,
},
["Picadura venenosa"] = {
169376,
256468,
313105,
313616,
366418,
1296003,
},
["Vainetes mordedores"] = {
169378,
},
["Escudo de roca visual"] = {
169379,
169380,
169381,
},
["Salva gaseosa"] = {
169382,
169383,
},
["Crear conversación"] = {
169385,
170533,
186024,
187071,
188428,
195372,
195397,
195398,
195404,
195406,
195408,
195411,
195413,
195415,
195426,
195428,
195430,
195432,
195433,
195434,
195435,
195436,
195443,
195444,
195445,
197276,
198029,
198831,
199582,
199662,
199689,
199690,
200808,
200810,
200836,
200838,
200839,
200840,
200841,
201108,
201214,
201224,
201328,
201582,
201586,
201673,
201677,
202023,
202389,
202417,
202683,
203664,
203665,
203680,
204302,
204864,
204865,
204956,
205335,
206510,
206519,
206637,
206771,
206857,
206873,
206874,
206991,
207037,
207045,
207085,
207091,
207110,
207113,
207122,
207207,
207268,
207423,
207676,
207762,
207870,
207941,
208376,
208383,
208388,
208391,
208459,
208460,
208468,
208469,
208471,
208472,
208473,
208475,
208972,
209468,
209473,
209800,
209801,
209802,
209803,
209804,
209805,
209806,
209807,
209808,
210388,
210492,
210494,
210498,
210639,
210646,
210720,
210789,
210790,
210791,
210825,
210831,
210848,
211016,
211017,
211018,
211019,
211028,
211029,
211032,
211034,
211046,
211097,
211113,
211220,
211256,
211354,
211566,
212118,
212119,
212250,
212251,
212252,
212253,
212254,
214412,
214469,
214522,
214524,
214525,
214526,
214527,
214614,
214632,
214636,
214731,
214732,
214734,
214750,
214832,
214874,
214875,
214895,
214896,
214897,
214898,
214899,
214900,
214901,
215098,
215100,
215101,
215102,
215103,
215104,
215105,
215109,
215110,
215268,
215271,
215380,
215399,
215402,
215425,
215780,
215781,
216445,
216446,
216499,
216500,
216694,
216710,
216711,
216712,
216991,
217008,
217032,
217033,
217036,
217478,
217509,
217674,
217860,
217861,
218941,
219078,
219079,
219101,
221221,
223397,
223463,
224342,
224343,
225117,
226278,
228178,
228522,
228529,
228573,
228759,
231653,
231656,
231692,
231694,
231744,
231929,
232541,
232542,
232543,
232544,
232545,
232547,
232548,
232551,
232552,
232553,
232554,
232555,
232556,
232601,
232609,
233110,
233135,
251251,
256380,
258698,
258855,
262648,
262655,
262713,
262735,
262865,
262880,
262889,
268084,
275604,
275740,
281319,
281320,
281324,
281326,
290663,
290664,
290674,
290675,
290676,
290677,
290678,
290679,
334179,
386093,
},
["Liberar al labrapiedras"] = {
169386,
},
["Sombrero de aprendiz de mago"] = {
169394,
},
["Invocar a Kairoz (jefe)"] = {
169396,
},
["Teletransporte Labrapiedras"] = {
169397,
},
["Colocar"] = {
169400,
178402,
223976,
230153,
235042,
241513,
242610,
311144,
311288,
311305,
311370,
316479,
327962,
331617,
331619,
334082,
334681,
334890,
336787,
338347,
344665,
346001,
350465,
468204,
1221270,
1251324,
1251325,
},
["Machaque gronnito"] = {
169401,
169402,
},
["Piedra de sangre"] = {
169403,
169404,
169405,
169406,
169407,
169408,
169409,
169410,
169411,
169412,
169596,
169604,
},
["Ataque triple"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["Explosión de rompedor de asedio"] = {
169419,
169420,
169423,
288372,
288374,
288377,
288379,
288380,
},
["Misil de rompedor de asedio"] = {
169427,
},
["Objeto de carne 1"] = {
169434,
},
["Objeto de carne 2"] = {
169435,
},
["Envío de carne 3"] = {
169436,
},
["Objeto de pelaje 1"] = {
169437,
},
["Objeto de pelaje 2"] = {
169438,
},
["Envío de pelaje 3"] = {
169439,
},
["Erupción nociva"] = {
169445,
174921,
175997,
177145,
},
["Alas sombrías"] = {
169451,
},
["Trampa de hierro mejorada"] = {
169454,
180610,
},
["Trampa de hierro mortal"] = {
169456,
180606,
},
["Libera a nuestros hermanos y hermanas: Invocar a Lobo Gélido - escala x1.00"] = {
169460,
},
["Libera a nuestros hermanos y hermanas: Invocar a Lobo Gélido - escala x1.25"] = {
169461,
},
["Libera a nuestros hermanos y hermanas: Invocar a habitante de Wor'gol - Hombre"] = {
169462,
},
["Libera a nuestros hermanos y hermanas: Invocar a habitante de Wor'gol - Mujer"] = {
169463,
},
["Misiva de la Legión Ardiente"] = {
169464,
172969,
172970,
172971,
172972,
172973,
172974,
172975,
172976,
172977,
172978,
172980,
},
["Garrison - Attack - Primals - Spawn Plant Aura, Vine"] = {
169467,
},
["Carta estelar"] = {
169468,
177938,
},
["Invocar a Khadgar - Mejorar anillo"] = {
169473,
},
["Destruir cañón"] = {
169474,
},
["Canalizar sombra"] = {
169475,
440253,
},
["Llamas de Azuka"] = {
169485,
169578,
169625,
},
["Encuentro con Hataaru"] = {
169487,
},
["Fauces de acero"] = {
169488,
},
["Mochila cohete goblin"] = {
169489,
169490,
},
["Devorar esencia"] = {
169491,
184773,
184777,
187042,
198251,
239833,
239843,
251340,
253102,
253103,
299499,
299504,
328864,
333612,
333616,
333619,
367428,
394333,
394334,
422277,
424367,
455649,
455651,
1215999,
1216000,
1216002,
},
["Bañado en sangre"] = {
169492,
},
["Hojas vivientes"] = {
169494,
169495,
169497,
},
["Grito ensordecedor"] = {
169498,
191527,
},
["Escena de la multitud"] = {
169501,
},
["Hablar con Gurgthock"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["Potenciado con sangre"] = {
169507,
273568,
},
["Imbuir tela"] = {
169508,
170566,
},
["Iniciar La prueba de fe"] = {
169509,
},
["Comprobar reaparición"] = {
169510,
},
["Encuentro con Tuulani"] = {
169511,
},
["Garrison - Primals - Spawn Plant - Summon Podling, melee"] = {
169513,
},
["Garrison - Primals - Spawn Plant - Summon Podling, missile"] = {
169514,
},
["Interrumpir encantamiento de Escarcha"] = {
169515,
},
["Invocar a Torag Rocafuria"] = {
169517,
},
["Tromba de veneno"] = {
169519,
169522,
270507,
270508,
449888,
449889,
},
["Garrison - Attack - Victory - Alliance - High"] = {
169564,
},
["Garrison - Attack - Victory - Alliance - Medium"] = {
169565,
},
["Garrison - Attack - Victory - Alliance - Low"] = {
169566,
},
["Lanzar semilla"] = {
169567,
},
["Golpe de onda expansiva"] = {
169569,
},
["Garrison - Attack - Primals - Leaf Blow"] = {
169573,
},
["Romper encantamiento"] = {
169582,
},
["Flecha roja"] = {
169583,
},
["Espinas dentadas"] = {
169584,
},
["Velo Terokk a la Atalaya de la Garra"] = {
169588,
},
["Fundición completada"] = {
169589,
},
["Chillido clamoroso"] = {
169590,
},
["Llegada de Maraad"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["Baba resbaladiza"] = {
169595,
169597,
390934,
391740,
},
["Encuentro con Maraad"] = {
169600,
169646,
},
["Doblegar"] = {
169601,
},
["Caballería"] = {
169605,
},
["Maestro explorador"] = {
169607,
},
["Recuperación presta"] = {
169608,
169647,
},
["Puerta final de la Horda"] = {
169620,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom"] = {
169624,
},
["Reproducir escena de PO"] = {
169627,
},
["Rey de la colina"] = {
169633,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom (Self)"] = {
169645,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Montado"] = {
169650,
227584,
244457,
261963,
270265,
375372,
1229466,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Betsi Cestapum"] = {
169654,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Seguidor: Filarca el Perenne"] = {
169659,
169661,
169663,
169664,
},
["Introducción de Garrosh de la Horda"] = {
169660,
},
["Lanzamiento inverso de Montar en Yrel"] = {
169662,
},
["Escudo de llamas"] = {
169665,
209109,
209592,
},
["Microdefensor draénico"] = {
169666,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
181298,
195751,
208435,
},
["Lanzar chakram"] = {
169687,
169689,
169690,
},
["Maestría de escudo"] = {
169688,
},
["Poder ardiente"] = {
169691,
169698,
169700,
},
["Elekk guisado entero"] = {
169692,
},
["Corgi de magma"] = {
169695,
},
["Filete de elekk marinado"] = {
169697,
},
["Entrecot de elekk sazonado"] = {
169701,
},
["Southshore Mob Scaling Aura"] = {
169704,
},
["Filarca Camo"] = {
169713,
},
["Flor espinosa invasiva"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["¡CABEZAZOS!"] = {
169720,
169721,
},
["Deflagración volcánica"] = {
169722,
},
["Suelo volcánico"] = {
169723,
169724,
397505,
},
["Salva de ráfaga de lava"] = {
169725,
},
["Summon - Thrall (Running deeper into Blasted Lands)"] = {
169726,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Engendro primigenio"] = {
169728,
},
["Esquirla hueca de la montaña"] = {
169729,
},
["Azote brutal"] = {
169733,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Espora controlada"] = {
169743,
},
["Invocar a Khadgar - Juego de visión"] = {
169745,
},
["Contagio de esporas"] = {
169747,
169828,
169829,
},
["Invocar a Deema"] = {
169748,
},
["Canalización solar"] = {
169751,
170594,
},
["Agarre justo"] = {
169754,
},
["Objetivo de eliminación"] = {
169759,
},
["Desbloquear cofre de suministros de la Alianza"] = {
169760,
},
["Desbloquear cofre de suministros de la Horda"] = {
169761,
178292,
},
["Teletransporte a: Puerto de Hierro"] = {
169763,
},
["Teletransporte a: Auchindoun"] = {
169764,
},
["Teletransporte a: Trecho Celestial"] = {
169765,
},
["Teletransporte a: Terminal Malavía"] = {
169766,
},
["Teleporte a: Avanzada Frondosa"] = {
169767,
},
["Teletransporte a: Cementerio de Sombraluna"] = {
169768,
396131,
},
["Teletransporte a: Cumbre de Roca Negra Superior"] = {
169769,
},
["Teletransporte a: Ogrópolis"] = {
169770,
},
["Teletransporte a: Fundición Roca Negra"] = {
169771,
},
["Eliminar teletransporte"] = {
169772,
169773,
169977,
169978,
286663,
288396,
288397,
288948,
369233,
369234,
369235,
},
["Camuflaje de D'kaan"] = {
169774,
},
["Cosmetic - HoldBow and Shoot B"] = {
169777,
},
["Cosmetic - Shoot Arrow"] = {
169778,
169782,
},
["Tajo en la pierna"] = {
169779,
},
["Cosmético - Tensar y disparar C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["Grupo"] = {
169785,
247167,
},
["Atacar a la mayor amenaza"] = {
169791,
},
["El Consejo de los Tres: abandonar"] = {
169794,
},
["Alcanzar teletransporte"] = {
169795,
},
["Fisura vil"] = {
169797,
169798,
197542,
197573,
197574,
197589,
197765,
197776,
200586,
200587,
212269,
215092,
218885,
218960,
223637,
},
["Teletransporte de elevador subterráneo"] = {
169799,
169800,
},
["Pérdida de control"] = {
169801,
},
["Escala 300%"] = {
169802,
},
["Brote solar"] = {
169810,
},
["Copiar imagen en el objetivo"] = {
169817,
},
["Spore Image Spawn Spell"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["Liberar esporas"] = {
169834,
169835,
169836,
169837,
169838,
208939,
208940,
},
["Ráfaga de lava vil"] = {
169846,
},
["Ola gélida"] = {
169847,
169848,
169850,
},
["Recuperar pertenencias"] = {
169853,
},
["Infección de esporas"] = {
169854,
1280873,
1280874,
1280877,
},
["Pertenencias Sha'tari"] = {
169855,
175616,
},
["Esporas flotantes"] = {
169856,
169877,
},
["Invocar al Dr. Hadley Ricard"] = {
169857,
},
["Invocar vainetes - 0"] = {
169864,
},
["Enfermedad de transformación"] = {
169869,
},
["Aura oscura de Vacío"] = {
169870,
},
["Autoexplosión de Vacío"] = {
169871,
},
["Invocar a Pepinillo"] = {
169875,
},
["Cosmetic Void Omni"] = {
169882,
},
["Evolución de esporas"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["Ojo que todo lo ve"] = {
169902,
185295,
},
["Barricada de aniquilación de la Alianza"] = {
169904,
},
["Barricada de aniquilación Garrosh Alianza"] = {
169907,
},
["Torre de aniquilación de la Alianza A"] = {
169908,
},
["Torre de aniquilación de la Alianza B"] = {
169909,
},
["Torre de aniquilación de la Alianza D"] = {
169910,
},
["Cosmético Salva de demoledor de la Alianza"] = {
169911,
169912,
},
["Cosmético - Disparar flecha"] = {
169913,
},
["¡Te protegeremos! Alianza"] = {
169914,
},
["Embate vil"] = {
169917,
169918,
169919,
171236,
171237,
171238,
184334,
187994,
187995,
194979,
205090,
1216947,
},
["Puerta final de la Alianza"] = {
169921,
},
["Introducción de Garrosh de la Alianza"] = {
169922,
},
["Herrería de Draenor"] = {
169923,
263009,
264444,
264445,
},
["Sastrería de Draenor"] = {
169924,
264626,
264627,
},
["Joyería de Draenor"] = {
169926,
264544,
264545,
},
["Sujetar carne"] = {
169927,
},
["Ignorar radio de interacción - 10 m"] = {
169928,
178706,
},
["Flagelo de madera"] = {
169929,
169930,
277482,
},
["Reaparición de esquirlas de Tectus"] = {
169931,
},
["Reagrupar a la Alianza"] = {
169934,
},
["Defensor mutado"] = {
169935,
},
["Bastón de Oru'kai"] = {
169936,
169944,
},
["Aturdir a Yrel"] = {
169937,
},
["Marcar héroes de la Alianza"] = {
169938,
},
["Marcar el desenlace de Yrel"] = {
169939,
},
["Fases de limpieza"] = {
169940,
},
["Marcar a Yrel"] = {
169941,
},
["Corriente vil"] = {
169943,
},
["Garrison - Attack - Ambient Light - Primals"] = {
169948,
},
["Highmaul Raid - Earth Fury - Spawn Dust Cloud"] = {
169949,
},
["Escena: El exterminador Lemmy sale corriendo"] = {
169950,
},
["Invocar a Penny"] = {
169953,
172890,
},
["Sujetar pluma"] = {
169954,
},
["Invocar cerebro fúngico"] = {
169955,
},
["Anchorite's Rise Kill Credit"] = {
169956,
169957,
169959,
169960,
169961,
},
["Munición de la Horda de Hierro"] = {
169964,
},
["Destruir vaina de polen"] = {
169965,
},
["Extracción temporal"] = {
169970,
},
["Interrumpir objetivo del encantamiento temporal"] = {
169973,
},
["Entrar en la máquina topo"] = {
169974,
169975,
169983,
170105,
170110,
176639,
176641,
279750,
280906,
280907,
280908,
280909,
280910,
280911,
280912,
280913,
280914,
280915,
280916,
280917,
280918,
280919,
280920,
280921,
280922,
280923,
280924,
280928,
281049,
281586,
281698,
288150,
398460,
438396,
438397,
438398,
438399,
438400,
438401,
438402,
438403,
438404,
438405,
438406,
470848,
470850,
1281026,
},
["Poder de la Alianza"] = {
169976,
},
["Invocar guardianes de la Alianza"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["Seguidor: almirante Taylor"] = {
169987,
169991,
},
["Interrumpir lanzamiento del encantamiento temporal"] = {
169990,
},
["Anomalía temporal de Oru'kai"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Lanzador de hielo cosmético"] = {
170002,
},
["Invocar a Lok'lub"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["Cautivo"] = {
170010,
252803,
253048,
259703,
316908,
413100,
1225297,
},
["Cristal de alma"] = {
170011,
171966,
},
["Comer fruta"] = {
170013,
1285000,
},
["Polen Focoluz"] = {
170016,
170017,
170018,
170348,
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["Invocar a Duna"] = {
170031,
},
["Flor del león dorado"] = {
170033,
170043,
170075,
},
["Huida de Filarca"] = {
170034,
},
["Runa de las Sombras 2"] = {
170036,
},
["Runa de las Sombras 1"] = {
170037,
},
["Runa de las Sombras 3"] = {
170038,
},
["Haz del orbe del ritual de sangre"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["Azuka"] = {
170050,
170056,
},
["Invocar a Glirin"] = {
170051,
172892,
},
["Dinamita intercalada"] = {
170055,
},
["Entrega de moneda de la Horda 01 Todo"] = {
170057,
},
["Machacar cajón"] = {
170058,
},
["Ignorar radio de interacción - 7 m"] = {
170060,
},
["Ignorar radio de interacción - 6 m"] = {
170064,
},
["Ignorar radio de interacción - 8 m"] = {
170065,
},
["Ignorar radio de interacción - 9 m"] = {
170066,
},
["Canalizar runa"] = {
170070,
170071,
170072,
170073,
209164,
216329,
216473,
216475,
216849,
216850,
216851,
216852,
216856,
217911,
217913,
217914,
},
["Runa de encarcelamiento del Bastión Violeta"] = {
170076,
},
["Invocar tocón"] = {
170079,
258413,
},
["Invocar tripulante"] = {
170082,
},
["Polen de la orquídea de fuego"] = {
170083,
170084,
170085,
},
["Conocimiento paciente"] = {
170086,
},
["Efecto estatua"] = {
170087,
186895,
187967,
1280251,
},
["Cadena derecha de Durn"] = {
170088,
171392,
},
["Activador general 5"] = {
170089,
},
["Forzar a invocador a activar el evento"] = {
170090,
},
["Cadena de Durn soltada"] = {
170093,
},
["Invocar a Kimzee"] = {
170096,
},
["¡Huida de contrabandistas!"] = {
170097,
170108,
},
["Invocar bólido"] = {
170100,
457968,
},
["Transición de Kimzee"] = {
170101,
},
["Cetro de Oru'kai"] = {
170103,
170106,
},
["Anomalía de Escarcha de Oru'kai"] = {
170104,
},
["Cadena izquierda de Durn"] = {
170112,
},
["Garrison - Attack - Ambient Light - For Tina"] = {
170113,
},
["Rastro ardiente"] = {
170114,
170118,
170772,
},
["Aura de selección invisible"] = {
170115,
},
["Durn tritura orcos"] = {
170130,
},
["Pera draénica"] = {
170131,
},
["Ejecutar LOD 1"] = {
170133,
},
["Ejecutar LOD 2"] = {
170134,
},
["Polvo de gemas"] = {
170140,
},
["Aura de seguimiento de Duna"] = {
170142,
},
["Pensando en Bloque de hielo"] = {
170144,
},
["Aceite de Hoja de las Sombras"] = {
170145,
},
["Generic - Scale NPC by -50%"] = {
170147,
},
["Interrumpir lanzamiento del encantamiento de Escarcha"] = {
170149,
},
["Animación de romper roca"] = {
170151,
172371,
},
["Explosión de Hoja de las Sombras"] = {
170152,
},
["Cubierto de baba de lava"] = {
170153,
},
["Raíz de Durn"] = {
170154,
},
["Canal de hielo"] = {
170157,
},
["Alimentar lobos del Vacío"] = {
170158,
170168,
},
["Lamer"] = {
170159,
256350,
259235,
444946,
},
["Duna vuelve con su padre"] = {
170160,
},
["Cosmético Colonia de esporas"] = {
170165,
170166,
170172,
},
["Desaparición de Duna"] = {
170167,
},
["Anciano petrificado"] = {
170169,
},
["Listo para triturar"] = {
170174,
},
["Romper canalización"] = {
170175,
},
["Sombras envolventes"] = {
170178,
238104,
266216,
298097,
414003,
457902,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["Visión de la Sombras"] = {
170183,
},
["Conocimiento en clima frío"] = {
170184,
},
["Controlador de Objetivo letal"] = {
170186,
},
["Remolino desgarrador"] = {
170196,
217235,
251936,
256476,
260025,
273622,
275011,
1223077,
},
["Invocar a Khadgar - Mejora de anillo"] = {
170197,
170589,
},
["Proximidad de santuario"] = {
170198,
},
["Pacto comercial"] = {
170200,
},
["Estocada macabra"] = {
170201,
},
["Aura de Escarcha de Oru'kai"] = {
170203,
},
["Descarga de Escarcha de Oru'kai"] = {
170209,
},
["Cancelar Visión de la Sombra"] = {
170210,
},
["Descarga Arcana de Oru'kai"] = {
170212,
},
["Aura temporal de Oru'kai"] = {
170213,
},
["Implosión de las Sombras"] = {
170215,
},
["Desintegración del leñador"] = {
170217,
},
["Propagar oscuridad"] = {
170218,
170220,
170415,
170420,
},
["Khadgar se está recuperando"] = {
170219,
},
["Trozo de elemental"] = {
170221,
},
["Quiero escuchar \"Legends of Azeroth\""] = {
170229,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["Quiero escuchar \"The Burning Legion\""] = {
170232,
},
["Quiero escuchar \"Wrath of the Lich King\""] = {
170233,
},
["Quiero escuchar \"The Shattering\""] = {
170234,
},
["Quiero escuchar \"Heart of Pandaria\""] = {
170257,
},
["Quiero escuchar \"A Siege of Worlds\""] = {
170264,
},
["Quiero escuchar \"Stormwind\""] = {
170265,
},
["Quiero escuchar \"High Seas\""] = {
170266,
},
["Hoggito"] = {
170267,
},
["Chispita de odio"] = {
170268,
},
["Engendro abisal, reaparición de engendro abisal"] = {
170269,
},
["Ikky"] = {
170270,
177399,
},
["Alevín celestial"] = {
170271,
},
["Achicoria del terror"] = {
170272,
},
["Hidrita"] = {
170273,
},
["Cachorro fantasmal de lobo gélido"] = {
170274,
},
["Ojo de observación"] = {
170275,
234155,
},
["Alma de la forja"] = {
170276,
177169,
},
["Hijo de Sethe"] = {
170277,
},
["Sirviente de Demidos"] = {
170278,
},
["Terror de charco"] = {
170279,
},
["Comemenas"] = {
170280,
},
["Cachorro de lobo gélido"] = {
170281,
},
["Machacapiedras"] = {
170282,
},
["Prole de Vigilavelo"] = {
170283,
},
["Vaca pigmea (G4BC)"] = {
170284,
},
["Cazafrutas"] = {
170285,
},
["Avispa ósea"] = {
170286,
},
["Cría de bestia fluvial albina"] = {
170287,
},
["Escórpido mecánico"] = {
170288,
176732,
},
["Alatormenta"] = {
170289,
},
["Vaca pigmea (BSG)"] = {
170290,
},
["Alafuego"] = {
170291,
},
["Cielo-Bo"] = {
170292,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["Crear transistor"] = {
170296,
},
["Pisotón doble"] = {
170299,
},
["Pisotón de tocón"] = {
170300,
},
["Tocón de pisotón"] = {
170302,
},
["Efecto de pantalla de la fase del Vacío"] = {
170304,
},
["Fósil el Petrificado"] = {
170309,
},
["Munición"] = {
170310,
},
["Conversación de Yrel"] = {
170315,
},
["Avistamiento de Grommash"] = {
170316,
},
["Impacto infernal"] = {
170317,
170318,
170350,
170351,
180954,
185293,
223394,
},
["Descomposición acelerada"] = {
170319,
},
["Prueba de cura de la infección"] = {
170321,
},
["¡+5 de munición!"] = {
170323,
172874,
},
["¡+15 de munición!"] = {
170324,
},
["Torbellino de guadaña"] = {
170325,
},
["Entrega de moneda de la Horda 02 Todo"] = {
170326,
},
["Entrega de moneda de la Horda 03 Todo"] = {
170327,
},
["Entrega de moneda de la Horda 04 Todo"] = {
170328,
},
["Gorgrond - Mill Treasure Barrier - A - Riding Shredder Check"] = {
170329,
},
["Entrega de moneda de la Alianza 01 Todo"] = {
170330,
},
["Entrega de moneda de la Alianza 02 Todo"] = {
170331,
},
["Entrega de moneda de la Alianza 03 Todo"] = {
170332,
},
["Entrega de moneda de la Alianza 04 Todo"] = {
170333,
},
["Gorgrond - Mill Treasure Barrier - B2 - Summon Quickie Shredder"] = {
170334,
},
["Collera de murciélago"] = {
170335,
},
["Invocar a Loruk (Gorgrond)"] = {
170338,
},
["Invocar a Autuk (Nagrand)"] = {
170339,
},
["Invocar a Hanuk (Cumbres)"] = {
170340,
},
["Invocar a Kuruk (Sombraluna)"] = {
170341,
},
["Entrega de moneda de la Alianza 00 Todo"] = {
170342,
},
["Entrega de moneda de la Horda 00 Todo"] = {
170343,
},
["Máscara Riecráneos"] = {
170345,
},
["Despojar mazo"] = {
170346,
},
["Can del Núcleo"] = {
170347,
},
["La nada acuciante"] = {
170353,
},
["Invocar protector de mena"] = {
170356,
185498,
185776,
},
["Lanzamiento sañoso"] = {
170367,
},
["Fémur de improbabilidad"] = {
170368,
},
["Remolino de zarza"] = {
170369,
},
["Invocación de carro"] = {
170370,
},
["Rabia de la tierra"] = {
170374,
170377,
170379,
391632,
451837,
},
["Empuñar chakrams"] = {
170378,
},
["[DND]Aumentar habilidad en alquimia"] = {
170380,
},
["Invocar a Rakthoth"] = {
170382,
},
["El alzamiento de la flora"] = {
170383,
},
["Forzar invocación del protector de mena"] = {
170384,
},
["Recargando teletransportador..."] = {
170385,
},
["Aura TP de ingeniería - Misión completada - TP activado"] = {
170386,
},
["Bebé ave: Evento de finalización"] = {
170387,
},
["Invocar tiraespinas de Cañada Umbría"] = {
170388,
},
["Invocar escupidor de Cañada Umbría"] = {
170391,
},
["Cauce de almas"] = {
170394,
170396,
175688,
175690,
175691,
},
["Presa de Sorka"] = {
170395,
},
["Adaptación rápida"] = {
170397,
182073,
},
["Caja de música de Kowalski"] = {
170398,
170410,
},
["Crédito de la misión Un diamante es para siempre"] = {
170399,
},
["Parra tractora"] = {
170400,
170404,
},
["Poción de salud de Ashran"] = {
170403,
},
["Llamada de sangre de Marak"] = {
170405,
},
["Cohete mensajero personal"] = {
170406,
},
["Item - Mage T17 Frost 4P Proc Driver"] = {
170408,
},
["Aliento de espora"] = {
170411,
},
["Explosión de cápsula"] = {
170412,
},
["Tótem fétido"] = {
170414,
170416,
170417,
170426,
174845,
},
["Tajo maligno"] = {
170418,
},
["Conversación de Durotan"] = {
170419,
},
["Cubierto de esporas"] = {
170421,
187488,
248517,
1230544,
},
["Apariencia de asesinárbol"] = {
170425,
},
["Infestando"] = {
170427,
},
["Bota de ogro"] = {
170433,
170450,
},
["Escalofrío de Oru'kai"] = {
170434,
},
["Liberándose"] = {
170436,
470110,
},
["Crear fragmento luminoso"] = {
170440,
},
["Pilón de arkonita"] = {
170441,
},
["Crear cristal temporal"] = {
170443,
},
["Anillo de humo"] = {
170445,
172847,
419731,
419829,
},
["Apisonadora"] = {
170448,
170449,
170464,
170475,
170483,
172351,
429643,
},
["Recluta Brotillo"] = {
170451,
},
["Flauta dulce de LeBlanc"] = {
170453,
178408,
},
["Romper arkonita"] = {
170454,
},
["Ilusión de árbol de Talador"] = {
170455,
},
["Flagelo torpe"] = {
170456,
},
["Tempestad de hojas"] = {
170459,
},
["Cristal de arkonita"] = {
170461,
170462,
},
["Tajo carmesí"] = {
170465,
190133,
},
["Justicia para Thrall: Invocar flecha Grito de Guerra en el blanco"] = {
170467,
},
["Tajo espectral"] = {
170468,
189288,
1255570,
1255577,
1262577,
},
["Combinar runas elementales"] = {
170470,
},
["Justicia para Thrall: Flecha Grito de Guerra en el blanco 01"] = {
170471,
},
["Efecto de pantalla de elixir de Sombras"] = {
170472,
},
["Justicia para Thrall: Flecha Grito de Guerra en el blanco 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["Remolino entrópico"] = {
170480,
312831,
312832,
312836,
},
["Justicia para Thrall: La flecha perdida de los Grito de Guerra"] = {
170492,
},
["Vinculado al honor"] = {
170493,
},
["Frasco de conquista"] = {
170494,
},
["Fusta presta"] = {
170495,
},
["Racimo de granadas"] = {
170496,
170497,
170498,
},
["Invocar a Alexi Barov"] = {
170502,
},
["Invocar a Weldon Barov"] = {
170503,
},
["Espora rebotadora"] = {
170504,
170507,
170508,
170510,
342069,
},
["Ciudadela: corral de mascotas"] = {
170506,
},
["Justicia para Thrall: Invocar flecha Grito de Guerra errada"] = {
170513,
},
["Bruma nociva"] = {
170515,
170519,
342109,
342110,
},
["Visual de prueba de Barov"] = {
170516,
},
["Gafas de rayos X endebles"] = {
170522,
},
["Controlador Viento furioso de espíritu feral"] = {
170523,
},
["Visión de rayos X"] = {
170524,
170525,
177609,
},
["Marcar objetivo"] = {
170526,
241831,
285800,
285801,
286098,
286099,
359527,
359697,
363153,
444293,
466882,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["Explosión N.U.C.E.L.A.R."] = {
170529,
466892,
466957,
},
["Poción espiral de Ashran"] = {
170530,
},
["Invocar protector de verbesina"] = {
170531,
},
["Destreza de Ashran"] = {
170532,
170535,
170536,
170537,
170538,
},
["Criatura: Fallo 95"] = {
170534,
},
["Invocar protector de adelfilla"] = {
170539,
},
["Forzar Invocar protector de adelfilla"] = {
170540,
},
["Invocar protector de estelaria"] = {
170541,
},
["Forzar Invocar protector de estelaria"] = {
170542,
},
["Invocar protector de orquídea de Talador"] = {
170543,
},
["Forzar Invocar protector de orquídea de Talador"] = {
170544,
},
["Invocar protector de atrapamoscas de Gorgrond"] = {
170545,
},
["Forzar Invocar protector de atrapamoscas de Gorgrond"] = {
170546,
},
["Invocar protector de saeta de Nagrand"] = {
170547,
},
["Forzar Invocar protector de saeta de Nagrand"] = {
170548,
},
["Seguidor: Alexi Barov"] = {
170550,
},
["Seguidor: Weldon Barov"] = {
170551,
},
["Crear cobre"] = {
170552,
},
["Suero maravilloso de Krixel"] = {
170553,
170554,
},
["Bengala de Penny"] = {
170555,
},
["Caudal de las Sombras"] = {
170558,
},
["Batería de alma"] = {
170559,
170561,
170576,
},
["Activar criatura especial 5 s"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["Semi"] = {
170563,
170564,
},
["Flagelo arqueado"] = {
170565,
},
["Chutar huevo"] = {
170568,
170570,
},
["Hasta arriba de huevos"] = {
170569,
203253,
},
["Agarre con cadena"] = {
170574,
320678,
},
["Visual Hojarruna congelada"] = {
170575,
},
["Llamada de roca"] = {
170577,
170603,
170606,
},
["Sombras atracadoras"] = {
170578,
},
["Barrera oscura"] = {
170580,
365890,
445013,
472504,
472505,
},
["Fingir muerte (sin caída)"] = {
170581,
},
["Autoexplosión de polvo"] = {
170582,
},
["Reproducir escena de Penny"] = {
170583,
},
["Hoja rápida"] = {
170584,
},
["Vorágine"] = {
170585,
170586,
170587,
170588,
187828,
255832,
255834,
255837,
299785,
343725,
},
["Bengala S.O.S."] = {
170591,
170593,
226748,
},
["Estilo del maestro"] = {
170595,
},
["Invocar a Altauur"] = {
170600,
},
["Llamar a leñadores"] = {
170601,
},
["Embate pesado"] = {
170607,
357096,
429108,
429180,
},
["Invocar a Khadgar - Escena de Garona"] = {
170609,
},
["Invocar a Alexi Barov y campesinos"] = {
170611,
},
["Invocar peones/maestro leñador"] = {
170612,
},
["Visual Bengala S.O.S."] = {
170613,
170649,
},
["Desertor de mascotas"] = {
170616,
},
["Vacío acuciante"] = {
170617,
177307,
276767,
306645,
},
["Yugo maléfico"] = {
170619,
235155,
1261149,
1261153,
1279659,
},
["Activador de área de Reducción de fuerza"] = {
170623,
},
["¡Libre!"] = {
170624,
},
["Rugido aullante"] = {
170625,
},
["Garrison - Attack - Shadowmoon - Summoning Circle 1"] = {
170626,
},
["Gloria de Señor del Trueno"] = {
170627,
},
["Gloria de los Sombraluna"] = {
170628,
},
["Gloria de los Roca Negra"] = {
170629,
},
["Gloria de los Grito de Guerra"] = {
170630,
},
["Gloria de los Lobo Gélido"] = {
170631,
},
["Almas vociferantes"] = {
170633,
},
["0Garrison - Attack - Shadowmoon - Building Void Vortex"] = {
170634,
},
["Misiones de Penny completadas"] = {
170641,
},
["Misiones de Glirin completadas"] = {
170642,
},
["Caza de cabezas"] = {
170644,
170645,
},
["Romperse en pedazos"] = {
170648,
},
["Orbe del Vacío"] = {
170657,
170660,
216455,
216479,
250955,
264902,
264904,
264908,
273467,
273502,
275685,
305524,
314202,
314296,
434950,
448138,
1220602,
1236783,
1236786,
1236787,
1252428,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["Lanzamiento de agua"] = {
170668,
250876,
399513,
399682,
399683,
399686,
399698,
399703,
},
["Engendro de goren"] = {
170670,
170671,
172678,
},
["Canal de Vacío"] = {
170677,
207512,
207866,
207873,
244806,
274285,
313454,
448586,
},
["Salva de cadenas"] = {
170679,
170680,
171041,
173043,
},
["Gorgrond - Vine Obstacle - A - Riding Shredder Check"] = {
170688,
},
["Cosmetic - Earth Dustcloud State"] = {
170690,
},
["Reproducir kit de animación del obstáculo del tesoro del aserradero"] = {
170692,
},
["Crear envío de hierbas"] = {
170693,
178655,
},
["Crear envío de la mina"] = {
170696,
178656,
},
["Cristal de taladita"] = {
170700,
170832,
},
["Recristalizador de taladita"] = {
170701,
173016,
178351,
178381,
178382,
178383,
},
["Amplificador de taladita"] = {
170702,
},
["Amplificador de taladita superior"] = {
170703,
},
["Sortija de hierro resplandeciente"] = {
170704,
},
["Sortija de hierro cambiante"] = {
170705,
},
["Sortija de hierro susurrante"] = {
170706,
},
["Gargantilla de hierro resplandeciente"] = {
170707,
},
["Gargantilla de hierro cambiante"] = {
170708,
},
["Gargantilla de hierro susurrante"] = {
170709,
},
["Sortija Roca Negra resplandeciente"] = {
170710,
},
["Sortija Roca Negra cambiante"] = {
170711,
},
["Sortija Roca Negra susurrante"] = {
170712,
},
["Anillo de taladita resplandeciente"] = {
170713,
},
["Anillo de taladita cambiante"] = {
170714,
},
["Anillo de taladita susurrante"] = {
170715,
},
["Colgante de taladita resplandeciente"] = {
170716,
},
["Colgante de taladita cambiante"] = {
170717,
},
["Colgante de taladita susurrante"] = {
170718,
},
["Taladita de golpe crítico"] = {
170719,
},
["Taladita de celeridad"] = {
170720,
170722,
},
["Taladita de maestría"] = {
170721,
},
["Taladita de versatilidad"] = {
170723,
},
["Taladita de aguante"] = {
170724,
},
["Taladita de golpe crítico superior"] = {
170725,
},
["Taladita de celeridad superior"] = {
170726,
170728,
},
["Taladita de maestría superior"] = {
170727,
},
["Taladita de versatilidad superior"] = {
170729,
},
["Taladita de aguante superior"] = {
170730,
},
["Mejoras"] = {
170733,
219866,
281376,
},
["Activar bombabots"] = {
170736,
170737,
170739,
},
["Activar bombabot"] = {
170745,
},
["Entropía oscura"] = {
170746,
170747,
170748,
170749,
},
["Vacío envolvente"] = {
170752,
},
["Sombras endémicas"] = {
170753,
170754,
170765,
170766,
},
["Disfraz de reptador de magma"] = {
170755,
},
["Aliento de las Sombras"] = {
170757,
219960,
219961,
221249,
221251,
},
["Instructor de mascotas"] = {
170758,
},
["Activador de huevo de goren"] = {
170760,
},
["Necrosis"] = {
170761,
207346,
216974,
337982,
338085,
360618,
},
["Mordedura necrótica"] = {
170762,
172720,
172723,
},
["Abandonar misión - Ratas sucias (Nidal Marea Oscura)"] = {
170768,
},
["Beber frasco"] = {
170770,
},
["Visual de Colmefronda"] = {
170771,
},
["Syd el Calamar"] = {
170774,
},
["Esencia destilada"] = {
170776,
},
["Símbolo del Vacío"] = {
170781,
170782,
170783,
170813,
170854,
},
["Tromba de retirada"] = {
170786,
},
["Anillo de promesas rotas"] = {
170788,
},
["Visual de Cortezasombría"] = {
170789,
},
["Teletransporte al Valle Sombraluna"] = {
170790,
},
["Curar a un objetivo herido"] = {
170791,
},
["Copia de esencia"] = {
170793,
170795,
170797,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandonar misión Rescate de rylaks (Nidal Marea Oscura)"] = {
170805,
},
["Protección de Chi-Ji"] = {
170808,
},
["Liberar arakkoa desterrado"] = {
170810,
},
["Charco de pestilencia"] = {
170811,
170812,
170867,
170868,
},
["Portador del estandarte de la Horda de Hierro"] = {
170814,
},
["Invocar anillos"] = {
170815,
170817,
203742,
420498,
},
["Troncho está cerca"] = {
170816,
},
["Viento"] = {
170818,
219113,
220515,
250683,
316460,
385446,
1300930,
},
["Tempestad del Vacío"] = {
170821,
170826,
},
["Aura de prueba - Ocultar rylak - Misión \"Merecen una muerte digna\""] = {
170822,
},
["Anillo llameante"] = {
170823,
},
["Cancelar aura de prueba - Aura de prueba - Ocultar rylak - Misión \"Merecen una muerte digna\""] = {
170829,
},
["Paranoia de Zorkra"] = {
170830,
},
["Aliento de Talador"] = {
170833,
},
["Ilusión de reptador de magma"] = {
170839,
},
["Empujar escenario de acción hacia sí mismo"] = {
170841,
},
["Deshidratar"] = {
170842,
393366,
},
["Deshidratado"] = {
170843,
},
["Item - Druid WoD PvP Feral 2P Bonus"] = {
170848,
},
["Beso celoso"] = {
170852,
},
["Item - Druid WoD PvP Restoration 2P Bonus"] = {
170853,
},
["Item - Paladin WoD PvP Holy 2P Bonus"] = {
170860,
},
["Muerte de Dessicus"] = {
170861,
},
["Hechizo ganador de 10 anillos"] = {
170862,
},
["Hechizo ganador de 25 anillos"] = {
170863,
},
["Hechizo ganador de 50 anillos"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["Alas llameantes"] = {
170869,
409352,
409358,
409363,
},
["Erupción acuática"] = {
170872,
},
["Descarga pútrida"] = {
170873,
243463,
243464,
243465,
395946,
},
["Pirograsa"] = {
170875,
170876,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["Aliento del Vacío"] = {
170878,
215797,
215798,
312591,
401448,
401449,
407823,
1231468,
1231470,
1241864,
1241880,
1242353,
1242376,
1242814,
1242816,
1242819,
1242820,
1242821,
1243775,
1243850,
1243853,
1256762,
1256855,
1257607,
1257629,
1259921,
1259923,
1283430,
1286266,
},
["Cambio de sombra"] = {
170879,
308575,
334973,
334975,
335269,
},
["Sangre fría"] = {
170882,
182304,
213981,
213983,
316449,
456330,
1264297,
},
["Item - Rogue WoD PvP Assassination 4P Bonus"] = {
170883,
},
["Item - Hunter WoD PvP Marksmanship 4P Bonus"] = {
170884,
},
["+4 en pesca"] = {
170885,
},
["Sedal de la suerte de Rook"] = {
170886,
},
["Ofrecer alma"] = {
170887,
},
["Fauces zarandeadoras"] = {
170889,
170890,
170891,
},
["Piedra de hechicero de Ango'rosh"] = {
170895,
},
["Potenciación de piedra"] = {
170896,
170897,
},
["Golpe cuerpo a cuerpo de dos manos"] = {
170899,
},
["Alimentos y bebidas"] = {
170906,
192002,
195472,
225743,
251232,
257427,
257428,
272819,
279739,
297098,
308429,
308433,
318086,
327786,
340109,
360640,
369166,
396921,
452389,
455961,
458739,
460938,
462179,
470284,
470480,
471335,
1232065,
1269916,
1269917,
1284472,
1284501,
1286537,
1290927,
1290928,
1291849,
1291850,
1291851,
1291852,
1291853,
1291854,
1291855,
1291856,
1291857,
1291858,
1291859,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
},
["Comida de Talador sabrosa"] = {
170908,
},
["Vuelo de la avanzada al Taller Silbapellizco"] = {
170911,
170912,
},
["Muerte cosmética"] = {
170929,
276274,
},
["Beneficio de Muerte cosmética"] = {
170930,
},
["Todo envuelto"] = {
170932,
246387,
},
["Radiancia renovadora"] = {
170934,
171052,
171053,
171055,
},
["Veneno de Talador"] = {
170935,
170936,
},
["Sorbito de sablerón"] = {
170937,
},
["Invocar a Khadgar (tanque)"] = {
170938,
},
["Invocar a Cromi (sanaciones)"] = {
170939,
},
["Aura maestra de combate - DPS"] = {
170940,
},
["Limpiar los engendros"] = {
170941,
},
["Dando una voltereta"] = {
170942,
170947,
},
["Derribar piedra rúnica"] = {
170943,
171449,
},
["Transformar en efigie ilusoria"] = {
170944,
},
["Transición de invocar a Raastok"] = {
170945,
},
["La llamada del Caminante del Tiempo"] = {
170946,
},
["Animación de invocación de Kairoz"] = {
170951,
},
["Marcar a Troncho"] = {
170959,
},
["El tiempo está de nuestra parte"] = {
170962,
},
["Vivacidad"] = {
170965,
426702,
454857,
454859,
455391,
463611,
},
["El Vacío"] = {
170969,
361241,
361242,
361501,
361832,
361834,
400659,
},
["El rebaño"] = {
170970,
170976,
},
["La distorsión"] = {
170971,
},
["El bárbaro"] = {
170972,
},
["Rocío deformador"] = {
170973,
},
["Victory Cleanup"] = {
170977,
},
["Sacar carta"] = {
170978,
},
["Crédito por muerte"] = {
170979,
},
["Golpes sónicos"] = {
170983,
170984,
},
["Sethe"] = {
170985,
170986,
},
["Invocar a Cromi (DPS)"] = {
170987,
},
["Invocar a Khadgar (DPS)"] = {
170988,
},
["Aura maestra de combate - SANACIONES"] = {
170989,
},
["Aura maestra de combate - TANQUE"] = {
170990,
},
["El tiempo sana todas las heridas"] = {
170994,
171004,
},
["Una puntada a tiempo"] = {
171001,
171003,
},
["Activador general 6"] = {
171007,
179206,
},
["Forzar a invocador a activar el evento 6"] = {
171008,
},
["Crecimiento maligno"] = {
171009,
171010,
274576,
274577,
274582,
274664,
322304,
1322739,
1322745,
1322788,
1323021,
1323041,
},
["Presencia ardiente"] = {
171011,
171012,
417806,
418974,
418978,
418985,
423463,
1297064,
1297065,
1305901,
1305902,
},
["Crecimiento vigorizador"] = {
171013,
171016,
},
["Hervor"] = {
171014,
456109,
},
["Estado del bólido destrozado"] = {
171015,
},
["Armadura de archimago"] = {
171019,
},
["Machaque fúngico"] = {
171020,
},
["Antorcha mágica"] = {
171021,
},
["Rugido potente"] = {
171022,
235748,
270628,
273074,
377347,
392435,
416868,
416870,
},
["Llamarada mágica"] = {
171023,
},
["Explosión abisal ígnea"] = {
171030,
},
["Limpieza de huida"] = {
171035,
},
["Grito de guerra de hierro"] = {
171036,
173042,
},
["Carga ardiente"] = {
171037,
171038,
171040,
455894,
},
["Tromba limpiadora de cubiertas"] = {
171039,
},
["Lanzada empaladora"] = {
171047,
},
["Actualizar cambio de fase e interacciones"] = {
171048,
240879,
240882,
264261,
1290177,
},
["Pet Battles - Blessed Hammer"] = {
171050,
},
["Vacío devorador"] = {
171057,
450801,
1214523,
1228179,
1228181,
1228182,
1228184,
1228194,
1236689,
1236690,
1236991,
1258585,
1258586,
1267104,
1267105,
1267111,
},
["Implosión del Vacío"] = {
171059,
},
["Calor en aumento"] = {
171063,
311362,
311364,
357194,
371955,
},
["Aura de inmolación vil"] = {
171067,
171328,
},
["Escudo entrópico"] = {
171070,
},
["Fuegos artificiales serpentinos"] = {
171074,
171083,
171100,
171101,
},
["Cancelar Escudo entrópico"] = {
171075,
},
["Exterminio vaporoso"] = {
171078,
},
["Revivir mascotas mejorado"] = {
171081,
},
["Fusionar el Vacío"] = {
171088,
171089,
171091,
},
["Eliminar"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
229886,
229887,
229889,
281604,
365298,
403535,
403810,
1237887,
1246506,
1256709,
1257648,
1284932,
1284934,
1286276,
1288868,
},
["Globo de agua"] = {
171102,
171106,
225183,
},
["Fuego negro"] = {
171103,
},
["Salpicadura acuática"] = {
171107,
193636,
233371,
240066,
241514,
241989,
},
["Reverse Cast Copy Threat List to Target"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 4P Bonus"] = {
171109,
},
["Pilar de llamas"] = {
171110,
171111,
},
["Calor ígneo"] = {
171112,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
171113,
174808,
},
["Prole de periquito"] = {
171118,
},
["Sonido de trampas de ogro"] = {
171119,
},
["Añadir aura de ataque"] = {
171120,
},
["Item - Shaman WoD PvP Enhancement 4P Bonus"] = {
171121,
},
["Item - Priest WoD PvP Discipline 2P Bonus"] = {
171124,
},
["Taxi Path to Gorgrond"] = {
171127,
},
["Conversación de Duna y Haephest"] = {
171128,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Despawn (cosmetic)"] = {
171129,
},
["Lanza dentada"] = {
171132,
173307,
},
["Soldador elemental"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["Cerradura de las sombras"] = {
171138,
171139,
171140,
},
["Item - Priest WoD PvP Discipline 4P Bonus"] = {
171141,
},
["Item - Priest WoD PvP Holy4P Bonus"] = {
171142,
},
["Vacío celestial"] = {
171143,
171144,
171145,
},
["Item - Priest WoD PvP Shadow 2P Bonus"] = {
171146,
},
["Garrison - Attack - Shadowmoon - Void attacking Structure"] = {
171147,
},
["Envenenamiento vil de Garona"] = {
171149,
176091,
},
["Item - Priest WoD PvP Shadow 4P Bonus"] = {
171151,
},
["Item - Priest WoD PvP Holy 2P Bonus"] = {
171158,
},
["Parra aplastante"] = {
171159,
},
["Invocar a Weldon Barov y campesinos"] = {
171160,
},
["Enfoque Sagrado"] = {
171162,
},
["Trineo de madera rojo"] = {
171164,
192060,
},
["Incandescencia marchita"] = {
171166,
171168,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["Acelerador de ignición"] = {
171170,
205026,
378963,
425153,
},
["Ascuas inmoladoras"] = {
171171,
171174,
171177,
171179,
171181,
},
["Antídoto del veneno"] = {
171173,
},
["Acribillador faldero"] = {
171182,
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["Moho pegajoso tóxico aplastado"] = {
171191,
},
["Seguidora: Vinculadora de almas Tuulani"] = {
171192,
},
["Infierno absoluto"] = {
171194,
171196,
},
["Aura TP de ingeniería - Sabor - El jugador abandona Elodar"] = {
171195,
},
["Maldición maligna"] = {
171197,
171486,
171488,
},
["Ascuas intensificadas"] = {
171200,
},
["Seguidora: Aeda Alba Brillante"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["Cargar cajón"] = {
171209,
},
["Seguidora: defensora Illona"] = {
171221,
},
["Ramo de primavera místico"] = {
171222,
},
["Efecto de portal: Desembarco Arrasado, Horda"] = {
171229,
},
["Summon Kenos - Mid Point Cosmetics"] = {
171230,
},
["Pergamino de narración de historias"] = {
171234,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["[DND] Icono de oro incrustado"] = {
171242,
},
["Seguidor: Ahm"] = {
171244,
},
["Pergamino de invisibilidad"] = {
171245,
255878,
},
["Pergamino de portal a la ciudad"] = {
171247,
259731,
270819,
278212,
299697,
299699,
302809,
302810,
1263901,
},
["Efecto de portal: Cabeza de Playa Arrasada, Alianza"] = {
171248,
},
["Pergamino de protección"] = {
171249,
},
["Pergamino de velocidad"] = {
171250,
},
["Garrison - Attack - Shadowmoon - Summon Building Damaged Tracker"] = {
171251,
},
["Lanzar elección diaria de máximo nivel"] = {
171252,
172141,
},
["Piedra de hogar de la ciudadela"] = {
171253,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Misión de rastreo - Nidal Marea Oscura de Sombraluna"] = {
171255,
171318,
},
["Lanzar elección: Machacasangre de Fuego Glacial vs. Rylak de Sombraluna"] = {
171257,
},
["Yelmo de travesía"] = {
171260,
},
["Togas de travesía"] = {
171261,
},
["Pantalones de travesía"] = {
171262,
},
["Yelmo de viaje"] = {
171263,
},
["Guerrera de viaje"] = {
171264,
},
["Leotardos de viaje"] = {
171265,
},
["Kit de reforma de cuero"] = {
171266,
173362,
},
["Capa bruñida poderosa"] = {
171267,
},
["Capa bruñida ligera"] = {
171268,
},
["Capa bruñida brillante"] = {
171269,
},
["Guardahombros flexibles"] = {
171270,
},
["Yelmo flexible"] = {
171271,
},
["Leotardos flexibles"] = {
171272,
},
["Guantes flexibles"] = {
171273,
},
["Jubón flexible"] = {
171274,
},
["Brazales flexibles"] = {
171275,
},
["Botas flexibles"] = {
171276,
},
["Guardarrenes flexibles"] = {
171277,
},
["Guardahombros de caminante"] = {
171278,
},
["Yelmo de caminante"] = {
171279,
},
["Leotardos de caminante"] = {
171280,
},
["Guantes de caminante"] = {
171281,
},
["Guerrera de caminante"] = {
171282,
},
["Brazales de caminante"] = {
171283,
},
["Botas de caminante"] = {
171284,
},
["Cinturón de caminante"] = {
171285,
},
["Esencia bruñida"] = {
171286,
},
["Esencia bruñida superior"] = {
171287,
},
["Bolsa de cuero bruñida"] = {
171288,
},
["Bolsa de minería bruñida"] = {
171289,
},
["Bolsa de inscripción bruñida"] = {
171290,
},
["Arnés para montar"] = {
171291,
},
["Misión de rastreo - Factoría de Hierro, Fuego Glacial"] = {
171294,
171313,
},
["Misión de rastreo - Magnarok, Fuego Glacial"] = {
171295,
171314,
},
["Misión de rastreo - Sagrario de Othaar de Sombraluna"] = {
171296,
171319,
},
["Misión de rastreo - Bosque primigenio de Gorgrond"] = {
171297,
171315,
},
["Misión de rastreo - Despeñadero Quebrado, en Nagrand"] = {
171298,
171316,
},
["Misión de rastreo - Puesto de Vigilancia Primasol en Nagrand"] = {
171299,
171317,
},
["Misión de rastreo - Pantano de los Champiñones, en las Cumbres"] = {
171300,
171320,
},
["Misión de rastreo - Acantilados Sombraluna de las Cumbres"] = {
171301,
171321,
},
["Misión de rastreo - Parte alta de Skettis, en las Cumbres"] = {
171302,
171322,
},
["Misión de rastreo - (GROUP) Fundición Roca Negra de Gorgrond"] = {
171303,
171308,
},
["Misión de rastreo - (GROUP) Círculo de Sangre de Nagrand"] = {
171304,
171309,
},
["Misión de rastreo - (GROUP) Oeste de Ciudad de Shattrath, Talador"] = {
171305,
171310,
},
["Misión de rastreo - (JcJ) Ashran"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["Flema de las Sombras"] = {
171329,
230066,
230067,
330435,
},
["Invocación de Kenos - Vórtice cosmético"] = {
171330,
},
["Llamas de saqueo"] = {
171331,
171332,
171335,
},
["Cosmético - Invocación de Kenos - MRN"] = {
171337,
},
["Llamar a peones"] = {
171338,
},
["Huevo de hidra"] = {
171339,
265554,
},
["Destruir trampa"] = {
171340,
},
["Retorcer realidad"] = {
171342,
302669,
302670,
},
["Instance Bootstrapper"] = {
171344,
},
["Item - Mage WoD PvP Arcane 2P Bonus"] = {
171349,
},
["Item - Mage WoD PvP Arcane 4P Bonus"] = {
171351,
},
["Senda de magma"] = {
171352,
},
["Almádena"] = {
171353,
299438,
314611,
},
["Envolver en llamas"] = {
171354,
171430,
351109,
351110,
},
["Vehículo para montar reparado"] = {
171356,
},
["Máquina voladora de Kimzee - Infectado curado"] = {
171357,
},
["Generic - Anim Replacement Set (Run/Sprint --> Roll)"] = {
171358,
},
["Mordisco triturador"] = {
171359,
171371,
387049,
},
["Máquina voladora de Kimzee - Infectado curado 2"] = {
171360,
},
["Huevo pintado"] = {
171361,
171363,
171376,
},
["Garrison - Attack - Shadowmoon - Summon Circle Controller Beam"] = {
171365,
},
["Prisión Arcana"] = {
171366,
171368,
171369,
171370,
174850,
179809,
229150,
238318,
238320,
238321,
238322,
238323,
398947,
1237728,
},
["Reemplazar piedra de hogar resplandeciente"] = {
171367,
},
["Fetiche Vinculasangre"] = {
171374,
},
["Item - Warlock WoD PvP Affliction 2P Bonus"] = {
171377,
},
["Item - Warlock WoD PvP Affliction 4P Bonus"] = {
171379,
},
["Potenciación demoníaca"] = {
171380,
172681,
172682,
193396,
253430,
},
["Item - Shaman WoD PvP Restoration 2P Bonus"] = {
171381,
},
["Vigor espiritual"] = {
171382,
},
["Item - Warlock WoD PvP Destruction 2P Bonus"] = {
171383,
},
["Destruir cuerda"] = {
171387,
},
["Chutar vainete"] = {
171389,
174732,
},
["Cuero bruñido"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["Púa de cuerda"] = {
171395,
},
["Entereza demoníaca"] = {
171397,
386617,
},
["Encadenarme"] = {
171399,
181963,
182255,
},
["Cadenas"] = {
171401,
184656,
241787,
241803,
246367,
248226,
255910,
267947,
286374,
286375,
287512,
287514,
298148,
298158,
298213,
298215,
317648,
319991,
324505,
326933,
331010,
334216,
334223,
334252,
334254,
346089,
346090,
346091,
346092,
346093,
346094,
347493,
347500,
351696,
370868,
370872,
370873,
376032,
},
["Invocar púa de cuerda"] = {
171403,
},
["Item - Warlock WoD PvP Demonology 2P Bonus (Low HP Buff)"] = {
171404,
},
["Piedra aplastante"] = {
171405,
171407,
171410,
184062,
184063,
334858,
334860,
413387,
},
["Item - Druid WoD PvP Guardian 2P Bonus"] = {
171408,
},
["Interrumpir a los jugadores que están canalizando"] = {
171413,
},
["Bomba botín"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
171437,
171439,
},
["Destruir cuerda cosmética"] = {
171419,
},
["Filete frito en aceite de motor"] = {
171421,
},
["Detonación ígnea"] = {
171425,
244709,
249210,
},
["Item - Paladin WoD PvP Protection 4P Bonus"] = {
171427,
},
["Item - WoD PvP Set Bonus Tank PBAOE Target Finder"] = {
171431,
},
["Garona se teletransporta"] = {
171435,
},
["Gronnito Zancornada"] = {
171436,
},
["Vientos de Kalandrios"] = {
171441,
},
["Mordedura de magma"] = {
171444,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Visual de mina marina"] = {
171447,
},
["Granada muy explosiva"] = {
171448,
171451,
172620,
172666,
177123,
177124,
177125,
178296,
178297,
178298,
178299,
},
["Desmontarse de la máquina voladora - Perno"] = {
171450,
},
["Elección entre el aserradero y la arena de entrenamiento - Cambio de elección"] = {
171453,
171870,
},
["Cosmético - Arrojar lanza"] = {
171455,
183940,
},
["Item - Death Knight WoD PvP Blood 4P Bonus"] = {
171456,
},
["Ojo de Aman'thul"] = {
171458,
206508,
206509,
206516,
206978,
209107,
227081,
227302,
227304,
227310,
227320,
227323,
227378,
227425,
227426,
227427,
227428,
227429,
227430,
227433,
227489,
227494,
227495,
227634,
227694,
227695,
227696,
227698,
227699,
227700,
227701,
227702,
227703,
227704,
227743,
227745,
227749,
227750,
227751,
227752,
227753,
227754,
227755,
227756,
227758,
227759,
227760,
232278,
232751,
232818,
232820,
232821,
232822,
232833,
232848,
232850,
232851,
232853,
},
["Carga vil"] = {
171459,
171461,
171466,
185117,
185118,
188669,
192611,
195072,
197514,
197515,
197518,
197520,
197922,
197923,
199737,
200879,
202817,
202829,
205066,
208101,
219294,
223107,
223109,
232215,
235919,
235920,
239812,
239813,
290322,
290323,
290332,
344865,
346123,
389659,
394564,
418000,
418625,
427747,
427785,
427857,
427867,
427873,
427891,
427909,
429365,
429370,
429469,
429475,
429505,
1222992,
1222993,
1223034,
1223042,
1223068,
1223069,
1223076,
1223080,
1223097,
1223109,
1224987,
1225005,
1233860,
1233861,
1233863,
1233923,
1233959,
},
["Invocar goblins"] = {
171464,
},
["Tromba de esquirlas"] = {
171467,
171468,
171469,
},
["Traje de \"Alquimista loco\""] = {
171470,
},
["Desmontarse de la máquina voladora - Kimzee"] = {
171472,
},
["Cristal de Vacío vaciado"] = {
171473,
},
["Maestro leñador de reaprendizaje"] = {
171474,
},
["Esencia del Vacío"] = {
171477,
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["Item - Hunter WoD PvP Beast Mastery 4P Bonus"] = {
171478,
171481,
171482,
171483,
171484,
174519,
174520,
},
["Traje de \"Pequeña estrella\""] = {
171479,
},
["Explosión de mina marina"] = {
171485,
177814,
},
["Arco acuciante"] = {
171487,
},
["Item - Druid WoD PvP Guardian 4P Bonus"] = {
171489,
},
["Solo haz de infusión solar"] = {
171490,
},
["Alivio salvaje"] = {
171491,
},
["[UNUSED] Logging Relearn Trigger"] = {
171492,
},
["Desmontarse de la máquina voladora - Rescate 1"] = {
171493,
},
["Item - Druid WoD PvP Guardian 4P Bonus Heal Driver"] = {
171494,
},
["Desmontarse de la máquina voladora - Rescate 2"] = {
171495,
},
["Haz de infusión solar con estado del objetivo"] = {
171497,
},
["Invocar espíritus de agua"] = {
171498,
171499,
},
["Pollo de matorral"] = {
171500,
},
["Reproducir escena de cliente: Xuk el Osudo vs. Magnarón"] = {
171501,
},
["Trepar escala"] = {
171502,
},
["Detonación acuática"] = {
171504,
201293,
},
["Visual de sombrero de pirata"] = {
171506,
},
["Explosión solar cosmética"] = {
171507,
},
["Misión de rastreo - Ataque a la ciudadela - Observa el cofre cerrado (Completar misión)"] = {
171508,
},
["Misión de rastreo - Ataque a la ciudadela - Observa el cofre cerrado (Eliminar misión)"] = {
171510,
},
["Completar misión - Donde hay humo..."] = {
171511,
},
["Invocar a Luma"] = {
171512,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Piedra de entrenamiento de duelo de Agua"] = {
171515,
},
["Piedra de entrenamiento de duelo de Dragonante"] = {
171516,
},
["Piedra de entrenamiento de duelo de Humanoide"] = {
171517,
},
["Piedra de entrenamiento de duelo de Volador"] = {
171518,
},
["Piedra de entrenamiento de duelo de No-muerto"] = {
171519,
},
["Piedra de entrenamiento de duelo de Alimaña"] = {
171520,
},
["Piedra de entrenamiento de duelo de Magia"] = {
171521,
},
["Piedra de entrenamiento de duelo de Elemental"] = {
171522,
},
["Piedra de entrenamiento de duelo de Máquina"] = {
171523,
},
["Piedra de entrenamiento de duelo impecable"] = {
171525,
},
["Charco de ácido"] = {
171530,
171533,
239208,
239209,
239210,
313672,
316047,
316049,
438956,
},
["Invocar ancestro Sombraluna"] = {
171531,
171532,
},
["Teletransporte de puerta 01"] = {
171534,
},
["Teletransporte de puerta 02"] = {
171535,
},
["Lluvia lunar"] = {
171536,
171540,
171542,
171576,
171577,
171578,
171584,
171585,
171586,
172403,
},
["Remolino segador"] = {
171537,
},
["Cancelar invocación de aura de prueba"] = {
171538,
},
["Redimir alma"] = {
171541,
},
["Solidaridad laboral"] = {
171543,
171545,
},
["Frutos de cola de cardo"] = {
171548,
},
["Fogata acogedora"] = {
171549,
1303439,
},
["Huevo de rylak machacado"] = {
171550,
},
["Reptacenizas llameante"] = {
171552,
},
["Defensor ardiente"] = {
171554,
},
["Marca de banda 6"] = {
171555,
},
["Marca de banda 7"] = {
171556,
},
["Marca de banda 8"] = {
171557,
},
["Espíritu de venganza"] = {
171567,
185296,
185304,
185312,
185318,
185320,
197442,
197803,
197804,
},
["Trampa de púas con resorte"] = {
171571,
171572,
},
["Espíritu de tristeza"] = {
171573,
},
["Espíritu de paz"] = {
171574,
},
["Espíritu de ansiedad"] = {
171575,
},
["Lanzar alijo de munición enorme"] = {
171580,
171583,
},
["Aliento de Tormenta de Fuego"] = {
171581,
171582,
171590,
},
["Reaparición de Kimzee"] = {
171587,
},
["Invocar vuelo de taxi de dragón feérico al escenario"] = {
171589,
},
["Media luna"] = {
171591,
171592,
401122,
},
["Invocar vuelo de taxi de devastador sonriente al escenario"] = {
171593,
},
["Quitar máquina voladora"] = {
171594,
},
["Portal al Valle Sombraluna"] = {
171595,
396417,
},
["Portal a la Cresta Fuego Glacial"] = {
171596,
},
["Portal a las Cumbres de Arak"] = {
171597,
1277390,
},
["Gesta de calentamiento de Gorgrond"] = {
171598,
},
["Ritual de succión"] = {
171601,
171611,
171679,
171680,
171681,
171682,
171683,
171684,
171685,
},
["Etiqueta de Desensamblaje rápido"] = {
171603,
},
["Desensamblaje rápido"] = {
171604,
},
["Rayo de amor"] = {
171607,
},
["Sonido"] = {
171608,
193726,
237731,
255362,
334416,
378219,
},
["Desenlace de Gorgrond"] = {
171610,
172526,
172535,
},
["Alma acechante"] = {
171612,
171666,
171669,
171672,
171673,
171674,
171675,
171676,
171677,
171678,
},
["Tótem de Inferno"] = {
171613,
},
["Fuegos artificiales preciosos"] = {
171615,
},
["Pisaprecipicios Pielseca"] = {
171616,
},
["Uñagélida adiestrado"] = {
171617,
},
["Pielcuero anciano"] = {
171618,
},
["Uñagélida de la tundra"] = {
171619,
},
["Macho Pezuña de Sangre"] = {
171620,
},
["Destructor uñaférrea"] = {
171621,
},
["Pisallanuras jaspeado"] = {
171622,
},
["Pisallanuras adiestrado"] = {
171623,
},
["Colmiperla Pielsombra"] = {
171624,
},
["Pielroca polvoriento"] = {
171625,
},
["Colmihierro blindado"] = {
171626,
},
["Jabaguerrero de acero negro"] = {
171627,
},
["Jabaguerrero rocamuela"] = {
171628,
},
["Jabalí glacial acorazado"] = {
171629,
},
["Picovaja blindado"] = {
171630,
},
["Jabaguerrero Llanuragélida"] = {
171632,
},
["Dentosangre salvaje"] = {
171633,
},
["Picovaja domesticado"] = {
171634,
},
["Morrofrío gigante"] = {
171635,
},
["Gran Colmillogrís"] = {
171636,
},
["Rocamuela adiestrado"] = {
171637,
},
["Vagorrío adiestrado"] = {
171638,
},
["Cosmetic - Dead Bird"] = {
171639,
},
["Hechizo ganador de 50 auras"] = {
171643,
},
["Hechizo ganador de 25 auras"] = {
171644,
},
["Hechizo ganador de 10 auras"] = {
171645,
},
["Fuente de poder"] = {
171646,
171651,
227054,
227055,
},
["Restos de cañón de la Horda de Hierro"] = {
171650,
},
["Cohetes de fuego rápido"] = {
171654,
171659,
},
["Elegir seguidora: Rangari Chel"] = {
171655,
},
["Elegir seguidor: aprendiz artificiero Andren"] = {
171656,
},
["Elegir seguidora: vindicadora Onaala"] = {
171657,
},
["Dentellada tóxica"] = {
171658,
1217336,
},
["Lleno de poder"] = {
171660,
},
["Elegir seguidor: Abandonar misión"] = {
171661,
178302,
},
["Elegir seguidor: Finalizar selección"] = {
171662,
178301,
},
["Generar restos de cañón"] = {
171663,
171667,
171670,
},
["Lanzar por los aires"] = {
171664,
1243610,
},
["Misil de restos de cañón de la Horda de Hierro"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["Lingote de veracero"] = {
171690,
171718,
},
["Yelmo humeante"] = {
171691,
},
["Coraza humeante"] = {
171692,
},
["Grebas humeantes"] = {
171693,
},
["Gran hacha de acero forjado"] = {
171694,
},
["Sable de acero forjado"] = {
171695,
},
["Daga de acero forjado"] = {
171696,
},
["Martillo de acero forjado"] = {
171697,
},
["Escudo de acero forjado"] = {
171698,
},
["Moledora de veracero"] = {
171699,
173347,
},
["Espaldares de veracero"] = {
171700,
},
["Yelmo de veracero"] = {
171701,
},
["Grebas de veracero"] = {
171702,
},
["Guanteletes de veracero"] = {
171703,
},
["Coraza de veracero"] = {
171704,
},
["Guardabrazos de veracero"] = {
171705,
},
["Botas de veracero"] = {
171706,
},
["Guardarrenes de veracero"] = {
171707,
},
["Esencia de veracero"] = {
171708,
},
["Esencia de veracero superior"] = {
171709,
},
["Esencia de acero forjado"] = {
171710,
},
["Esencia de acero forjado superior"] = {
171711,
},
["Explosión de granada"] = {
171719,
},
["Ascensión demoníaca"] = {
171721,
226285,
226362,
226383,
},
["Varita de neutralización"] = {
171722,
},
["Varita de robo de maná"] = {
171723,
173001,
},
["Zone Aura - Test Aura"] = {
171724,
},
["Varita de Escudo de relámpagos"] = {
171725,
},
["Hechizo de salida de torreta apexis"] = {
171726,
},
["Marcar pilón principal"] = {
171729,
},
["Marcar pilón secundario"] = {
171730,
},
["Marcar pilón terciario"] = {
171731,
},
["Invocar a Ahm"] = {
171734,
},
["Lanzar poodad"] = {
171739,
},
["Cebo de ganchomóvil de Nat"] = {
171740,
},
["Cancelar aura de cebo de ganchomóvil"] = {
171741,
},
["Seguidor: Nat Pagle"] = {
171742,
},
["Toxina virulenta"] = {
171747,
},
["Visual de espíritu perdido"] = {
171748,
},
["Destrozar Rocanegra"] = {
171749,
},
["Resonancia Rocanegra"] = {
171750,
},
["Fragmento de odio"] = {
171751,
171762,
171763,
},
["Ritual del Vacío"] = {
171754,
171755,
171757,
274215,
287788,
305578,
309697,
312336,
313258,
316814,
318286,
318479,
318480,
422265,
458180,
1214717,
1214720,
1227312,
1227313,
1227314,
1227315,
1258682,
1258683,
1258684,
1261650,
},
["Elemental de cerveza negra"] = {
171758,
},
["Parrilla de salchichas al vapor"] = {
171760,
},
["Estandarte de la Fiesta de la Cerveza"] = {
171761,
},
["[DND] Sello"] = {
171765,
},
["Aura de comprobación de estado de vuelo"] = {
171766,
},
["Leer"] = {
171767,
172524,
172694,
180437,
208841,
240226,
278436,
343890,
356716,
359657,
359658,
359706,
366983,
464912,
},
["Conjuro de protección"] = {
171768,
171781,
},
["Unirse al ritual"] = {
171770,
},
["Cañón Blixthraz"] = {
171772,
},
["Cojín de piñas"] = {
171775,
},
["Cojín verde con flecos"] = {
171776,
},
["Roardan el comprobador de nivel"] = {
171778,
},
["Cojín de cebra"] = {
171779,
},
["Cojín de safari"] = {
171780,
},
["Mando de machacador triturador"] = {
171782,
},
["Conjuro de supremacía"] = {
171783,
},
["Proyección almacenada"] = {
171785,
},
["Eructo de veneno"] = {
171786,
171790,
171904,
174990,
174992,
},
["Conjuro de rapidez"] = {
171787,
},
["Proyección almacenada de aturdimiento"] = {
171789,
},
["Visibilidad del rastro 01"] = {
171797,
},
["Visibilidad del rastro 02"] = {
171798,
},
["Visibilidad del rastro 03"] = {
171800,
},
["Visibilidad del rastro 04"] = {
171801,
},
["Visibilidad del rastro 05"] = {
171802,
},
["Glifo de El sol"] = {
171803,
182158,
},
["Positivo"] = {
171804,
},
["Bestia fluvial de zafiro"] = {
171824,
},
["Vagorrío Pellejomusgo"] = {
171825,
},
["Bestia fluvial Lomobarro"] = {
171826,
},
["Infernal de Fuego Infernal"] = {
171827,
},
["Halcón saeta del sol"] = {
171828,
},
["Destrero Sombracrín"] = {
171829,
},
["Brizancada presto"] = {
171830,
},
["Pelliplata adiestrado"] = {
171831,
},
["Semental Brizancada"] = {
171832,
},
["Rumiaespina pálido"] = {
171833,
},
["Carnero de guerra sañoso"] = {
171834,
},
["Raptor de guerra sañoso"] = {
171835,
},
["Garn Fauceacero"] = {
171836,
},
["Dientefasto Grito de Guerra"] = {
171837,
},
["Lobo gélido acorazado"] = {
171838,
},
["Lobo de guerra Ladohierro"] = {
171839,
},
["Infernal Llama Fría"] = {
171840,
},
["Gruñidor adiestrado"] = {
171841,
},
["Lobo gélido presto"] = {
171842,
},
["Lobo temible humeante"] = {
171843,
},
["Lobo temible Melenapolvo"] = {
171844,
},
["Mutiladora de señor de la guerra"] = {
171845,
},
["Apisonadora de campeón"] = {
171846,
},
["Destrero Cenizacrín"] = {
171847,
},
["Yeti de guerra de contendiente"] = {
171848,
},
["Gronnito Pelisol"] = {
171849,
},
["Merodeador de Llothien"] = {
171850,
},
["Garn Sombraullido"] = {
171851,
},
["¡Reunión!"] = {
171853,
171855,
177847,
177848,
},
["Visual de Orador de demonios"] = {
171854,
},
["Descarga hiriente"] = {
171859,
},
["Destruyendo los suministros"] = {
171860,
},
["Intromisión"] = {
171864,
},
["Espinas enredadoras"] = {
171873,
263891,
},
["Servosalto"] = {
171874,
171875,
},
["Crear envío - Herrería - Misión de introducción"] = {
171885,
},
["Forzar LOD bajo"] = {
171887,
},
["Embate solar"] = {
171889,
},
["El Sol"] = {
171891,
},
["Red trituradora"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["Invocar vuelo de Nisha a Fisura de la Furia"] = {
171896,
171898,
},
["Crear ciudadela"] = {
171903,
171910,
171976,
171977,
309391,
316229,
322277,
},
["Mejorar ciudadela"] = {
171905,
171913,
},
["Tocar el Vacío"] = {
171907,
},
["Defensas sombrías"] = {
171908,
},
["Gato birmano maldito"] = {
171912,
},
["Cachivache el Difunto"] = {
171915,
},
["¡Tierra! ¡Álzate!"] = {
171923,
},
["Anomalía temporal FX"] = {
171925,
},
["Trampa Mano Destrozada"] = {
171927,
171931,
171932,
171994,
},
["Cuchilla para huesos"] = {
171928,
},
["Traje de \"Guau-Saron\""] = {
171930,
},
["Aprender los planos"] = {
171936,
171939,
171940,
171954,
171955,
},
["Terminar edificios"] = {
171942,
171944,
172384,
172385,
174881,
174882,
},
["Desgarracarnes"] = {
171946,
177066,
1233453,
},
["Garrison - Attack - Terrified Townie1 - Self"] = {
171947,
},
["Crear envío - Herrería"] = {
171949,
},
["Montar en el demoledor de la Horda de Hierro"] = {
171956,
},
["Disfraz exquisito del Rey Exánime"] = {
171958,
},
["Crear envío - Herrería - Envío"] = {
171959,
},
["Invocar al soldado Tristan"] = {
171960,
},
["Pluma mágica"] = {
171962,
171980,
171981,
313898,
},
["Otorgar recursos"] = {
171964,
171965,
219962,
},
["Muerte cristalina"] = {
171969,
},
["Otorgar seguidores"] = {
171971,
171972,
171978,
171979,
},
["Espada de cristal de Torvath"] = {
171973,
},
["Taxi: Ciudadela Sombraluna a zona de escala de Ashran"] = {
171974,
},
["Grimorio de sinergia"] = {
171975,
},
["Sinergia demoníaca"] = {
171982,
},
["Canalizar Arcano"] = {
171984,
204625,
366750,
},
["Consumir rylak"] = {
171985,
171986,
171988,
},
["Sujetar poción"] = {
171987,
175959,
333186,
1232222,
},
["Adoctrinar"] = {
171991,
172013,
},
["Deflagración sangrienta de huevo de rylak (verde, seleccionar objeto)"] = {
171995,
},
["Deflagración sangrienta de huevo de rylak grande (verde, seleccionar objeto)"] = {
171996,
},
["Traje de babosa"] = {
172003,
172004,
},
["Descarga virulenta"] = {
172005,
264971,
},
["Traje de necrófago"] = {
172006,
172008,
},
["Traje de abominación"] = {
172009,
172010,
},
["Consumir Vacío"] = {
172011,
},
["Emanación asfixiante"] = {
172014,
172024,
},
["Traje de geist"] = {
172015,
172017,
},
["Engendro de esclavista cosmética"] = {
172016,
},
["Tósigo de colaguijón"] = {
172019,
172023,
},
["Traje de araña"] = {
172020,
172022,
},
["Rosa floreciente"] = {
172027,
172045,
},
["Sujetar cesta de pan"] = {
172032,
},
["No se ha completado la misión 34355 Invisibilidad 25"] = {
172036,
},
["Trepar cuerda"] = {
172037,
191253,
291202,
},
["Traje de luchador"] = {
172039,
},
["Ensartar huesos"] = {
172042,
},
["Ataque final"] = {
172046,
320245,
328927,
347594,
1259096,
},
["Fantasma morado"] = {
172047,
172048,
},
["Sol de Santo"] = {
172049,
172050,
},
["Demonio nocturno"] = {
172051,
172052,
},
["Lechuza de las nieves"] = {
172053,
172054,
},
["No se ha completado la misión 34355 Ver invisible 25"] = {
172055,
},
["Puñetazo rápido"] = {
172057,
172614,
},
["Salvas de descarga de piedra"] = {
172058,
},
["Invocar huesos reanimados"] = {
172059,
},
["Llevar espada rota"] = {
172063,
},
["Invocar emboscador de la Horda de Hierro"] = {
172064,
172065,
176547,
176557,
176558,
},
["Veneno radiante"] = {
172066,
172069,
},
["Llevar espada caliente"] = {
172067,
},
["Cognitor amorfo"] = {
172068,
172709,
172945,
173250,
178901,
},
["Llevar espada nueva"] = {
172072,
},
["Aguja de tierra meteórica"] = {
172073,
172110,
},
["Bocarda Bum"] = {
172074,
172075,
},
["Se ha completado la misión 34355 Invisibilidad 26"] = {
172076,
},
["Ráfaga cristalina"] = {
172077,
172108,
172109,
339693,
},
["Invocar ánima Sombranoche"] = {
172079,
},
["Se ha completado la misión 34355 Ver invisible 26"] = {
172080,
},
["Pensamientos prestados"] = {
172084,
},
["Pensamientos almacenados"] = {
172089,
},
["Burbuja de realidad"] = {
172090,
},
["Cancelar aura 172076"] = {
172091,
},
["Reproducir introducción de la misión"] = {
172095,
},
["Pico de minero de peón"] = {
172100,
},
["Activar a Ziri'ak"] = {
172102,
},
["Avanzar gesta"] = {
172103,
},
["Agarre suave de Pétalo Sanguino"] = {
172107,
},
["Salva de maná"] = {
172111,
172112,
1245611,
1245612,
1245615,
1245618,
},
["Estocada terránea"] = {
172115,
},
["Reconstitución"] = {
172116,
172126,
1260918,
1260919,
},
["Incienso empalagoso"] = {
172117,
},
["Inclinarse contra pala"] = {
172121,
},
["Visual de máscara Riecráneos"] = {
172123,
},
["Invocar poste"] = {
172124,
},
["¡Me están atacando!"] = {
172134,
},
["Pacto alterado por las sombras"] = {
172138,
},
["Shivarra"] = {
172143,
172144,
242811,
},
["Invocar fragmento del Vacío"] = {
172151,
},
["Portal del Vacío inestable"] = {
172152,
},
["Reproducir primera pista"] = {
172154,
},
["Reproducir segunda pista"] = {
172155,
},
["Saludar a los amigos en un radio de 10 m"] = {
172156,
},
["Visual de fantasma perdido en el tiempo"] = {
172157,
194413,
},
["Despertar a los muertos"] = {
172158,
172436,
172437,
178433,
178434,
266167,
266176,
},
["Energía atrófica"] = {
172159,
},
["Fragmentos del Vacío"] = {
172161,
172162,
175175,
175176,
176875,
371834,
1235130,
1235136,
1266647,
1266648,
},
["Extraer carga"] = {
172175,
174399,
},
["Carga extraída"] = {
172177,
174408,
},
["Yuxtaposición temporal - Al abandonar"] = {
172180,
},
["Bola de agua"] = {
172182,
195595,
1297596,
},
["Un especial de Nakada"] = {
172183,
},
["Sujeto de pruebas"] = {
172184,
192478,
},
["Tirar por la borda"] = {
172192,
172195,
},
["Ayudando..."] = {
172258,
},
["Ojo de Anzu"] = {
172318,
172665,
172668,
179202,
181492,
181496,
185128,
},
["Serafín"] = {
172320,
172321,
},
["Teletransporte abajo"] = {
172323,
},
["Misiles buscadores de rylaks"] = {
172324,
179948,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Montar en el Rylakinador 3000 Marea Oscura"] = {
172326,
},
["Establecerse en la fase normal"] = {
172329,
},
["Explosión de cajón"] = {
172331,
},
["Seguidor: Albóndiga"] = {
172335,
232004,
330698,
},
["Ciclón furioso"] = {
172336,
172337,
184920,
221202,
221204,
228887,
},
["Distorsión de realidad"] = {
172338,
172339,
},
["Montar en el mando del cañón"] = {
172340,
},
["Invocar ciclón furioso"] = {
172341,
},
["Montar en la torreta de la Horda de Hierro"] = {
172342,
},
["Reproducir tercera pista"] = {
172344,
},
["Esterilizar"] = {
172345,
172346,
208499,
208500,
208501,
208506,
211615,
211617,
214582,
214583,
218247,
},
["Montar en la estrella de hierro"] = {
172348,
283274,
},
["Lanzar estrella de hierro"] = {
172349,
},
["Evento de seguimiento de misión completada Hay que decidirse: taller - Horda 02"] = {
172353,
},
["Evento de seguimiento de misión completada Hay que decidirse: taller - Alianza 02"] = {
172354,
},
["Animar huesos viejos"] = {
172355,
},
["Pepe"] = {
172762,
179795,
181943,
188244,
188245,
188246,
188247,
192473,
221341,
241731,
242014,
275094,
275443,
303586,
316936,
433945,
433973,
433977,
438544,
},
["Evento de seguimiento de misión completada Hay que decidirse: establos - Alianza 02"] = {
172356,
},
["Evento de seguimiento de misión completada Hay que decidirse: establos - Horda 02"] = {
172358,
},
["Pisotón polvoriento"] = {
172362,
},
["Reproducir cuarta pista"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["La llamada de la Madre cuervo - Completar evento"] = {
172367,
},
["Contraveneno Aguasnegras"] = {
172368,
172541,
},
["Abandonar La llamada de la Madre cuervo"] = {
172369,
},
["¡Prisión sin fianza!"] = {
172370,
172372,
},
["Chasquido de tendón"] = {
172374,
},
["La llamada de la Madre cuervo - Invocar"] = {
172375,
},
["Aceite de amonites de fuego"] = {
172376,
172542,
},
["Vapores asfixiantes"] = {
172379,
172382,
387582,
387584,
387589,
443850,
443851,
443852,
},
["Invocar SH-33p"] = {
172381,
},
["Probar veneno"] = {
172389,
},
["Escupir tósigo"] = {
172390,
},
["Seguidor: Abu'gar"] = {
172392,
},
["Llevando munición"] = {
172396,
172469,
172581,
256496,
285497,
288615,
348494,
462521,
},
["Manual: Esfumarse"] = {
172399,
},
["Soltar munición"] = {
172407,
305154,
},
["Estado sombrío del Vacío"] = {
172408,
413720,
},
["Marcar jinete"] = {
172409,
},
["Probar enfermedad"] = {
172410,
},
["Cristal devastador"] = {
172411,
},
["Imbuido de Vacío"] = {
172412,
220335,
420876,
1227471,
1233734,
1255429,
1261356,
},
["Montar tienda"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Tornado de tempestades"] = {
172415,
},
["Tocado por el Vacío: Tornado de tempestades"] = {
172416,
},
["Efecto de prueba - Veneno"] = {
172418,
},
["Vacío en colapso"] = {
172421,
188267,
189210,
244789,
244906,
303926,
360405,
360411,
366078,
448403,
448405,
1263529,
1263530,
1263531,
1263534,
},
["Efecto de introducción 1"] = {
172422,
},
["Forzar enviar evento 1.0"] = {
172423,
},
["Aura de seguimiento de Descansado"] = {
172424,
},
["Descansado"] = {
172425,
222116,
230390,
},
["Explosión desorientadora"] = {
172426,
},
["Taxi: Ciudadela Fuego Glacial a zona de escala de Ashran"] = {
172428,
},
["Tocado por el Vacío: Explosión desorientadora"] = {
172429,
},
["Efecto de introducción 2"] = {
172430,
},
["Forzar enviar evento 2.0"] = {
172431,
},
["Taxi: Ciudadela Sombraluna a Minas Machacasangre, Cresta Fuego Glacial"] = {
172432,
},
["Forzar enviar evento 3"] = {
172433,
},
["Efecto de introducción 3"] = {
172434,
},
["Prueba de perjuicio mágico"] = {
172435,
},
["Efecto de introducción 4"] = {
172439,
},
["Forzar enviar evento 4"] = {
172440,
},
["Efecto de introducción 5"] = {
172441,
},
["Forzar enviar evento 5"] = {
172442,
},
["Efecto de introducción 6"] = {
172443,
},
["Forzar enviar evento 6"] = {
172444,
},
["Huevo de vermis de escarcha"] = {
172445,
},
["Visual de tienda"] = {
172446,
172462,
172463,
172464,
172465,
172467,
172468,
172470,
172471,
172472,
172473,
172476,
172478,
172480,
172484,
172487,
172488,
172489,
172490,
172491,
172492,
172493,
172494,
},
["Prueba de perjuicio mágico - Enemigo"] = {
172447,
},
["Canal de Escarcha del Rompevil"] = {
172448,
},
["Aullido fantasmal"] = {
172449,
172451,
172453,
174555,
},
["Canal de Fuego del Rompevil"] = {
172455,
},
["Remolino del Vacío cosmético"] = {
172456,
},
["Guardián del nido ancestral"] = {
172460,
172632,
},
["Reshad Tracking"] = {
172461,
},
["Colmillo de lobo gélido antiguo"] = {
172466,
},
["Teletransporte a biblioteca"] = {
172475,
},
["Comenzar ébano de Reshad"] = {
172481,
},
["Seguidor: Croman"] = {
172483,
345915,
345962,
},
["Quemar manual de entrenamiento"] = {
172496,
},
["Puede ver la forma verdadera de Kairoz"] = {
172506,
},
["Ovejaxplosión"] = {
172525,
},
["General Trigger 55"] = {
172530,
},
["Soltar manual"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["Venda antiséptica"] = {
172539,
},
["Pergamino de reabastecimiento"] = {
172548,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["Furia del Rey Garra"] = {
172553,
},
["Sujetar gatito"] = {
172554,
},
["¡Acebuya!"] = {
172566,
},
["Cancelar aura de control de reaparición de Nat Pagle"] = {
172569,
},
["Trufa fantasmal"] = {
172571,
},
["Remolino elástico"] = {
172576,
172577,
172578,
172579,
},
["Sabor de madriguera goren"] = {
172580,
},
["Temporizador de pollo"] = {
172584,
},
["Sujetar elekk de peluche"] = {
172587,
},
["Invocar al soldado Pasopezuña"] = {
172590,
},
["Barrido firme"] = {
172602,
172615,
},
["Toque fundente"] = {
172607,
},
["Infestación subversiva"] = {
172609,
},
["Gotas adhesivas"] = {
172612,
},
["Vendaval perturbador"] = {
172613,
},
["Reaparición de buenos chicos"] = {
172617,
},
["Llamas implacables"] = {
172618,
175854,
},
["Descarga sangrienta"] = {
172619,
179362,
},
["Luchador Achievement Tracker"] = {
172621,
185307,
},
["Aguas torrenciales"] = {
172622,
231768,
},
["Vientos chirriantes"] = {
172624,
},
["Botella de grasa"] = {
172625,
},
["Alabada sea la Luz"] = {
172626,
173487,
},
["Barrera divina"] = {
172627,
},
["Vial de grasa"] = {
172628,
172629,
172649,
},
["Cuenca de Sethekk: Invocar al guardián Kurekk"] = {
172633,
},
["Cuenca de Sethekk: Guardián Kurekk"] = {
172634,
},
["Espina dentada"] = {
172635,
},
["Grasa resbaladiza"] = {
172636,
},
["Comprobar estado del eje del punto de anclaje"] = {
172637,
},
["Aliento tóxico"] = {
172640,
177909,
276315,
298502,
315980,
1306668,
1306669,
},
["Varita de la muerte"] = {
172641,
},
["Prueba de reducción de duración"] = {
172642,
},
["Magnetita de arqueólogo de Draenor"] = {
172644,
},
["Mapa de arqueólogo de Draenor"] = {
172645,
},
["Garra perforadora"] = {
172650,
},
["Esporas peculiares"] = {
172652,
},
["Comenzar conversación de introducción"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["Canal vil del Rompevil"] = {
172664,
},
["Toque fulminante"] = {
172667,
386722,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["Artefacto de acceso"] = {
172674,
},
["Runa de tierra"] = {
172684,
172687,
172812,
172815,
172821,
},
["Comenzar conversación posterior"] = {
172686,
},
["Salto de emergencia"] = {
172689,
},
["Carga desatada"] = {
172690,
172692,
},
["Reflector de Pirofrío"] = {
172693,
},
["Tiburón de tierra"] = {
172695,
},
["Guardián Kurekk: Controlador de líneas del nido"] = {
172699,
},
["Cebo pesca-todo de Nat"] = {
172700,
},
["Arrojar martillo"] = {
172703,
},
["Ahorro de energía"] = {
172707,
},
["Piedra resonante"] = {
172721,
},
["Embate de piedra"] = {
172722,
},
["Grito de la madre de linaje"] = {
172729,
172730,
172731,
},
["Seguidora: Penny Collejas"] = {
172735,
},
["Venganza primigenia"] = {
172738,
172739,
172740,
},
["Rasgaextremidades"] = {
172744,
172754,
},
["\"Que comience la cacería\" - Precarga de la fase personal"] = {
172745,
},
["Descarga de Escudo divino"] = {
172755,
},
["Proyectil incendiario"] = {
172771,
176281,
176902,
},
["Destrucción terrestre"] = {
172774,
258199,
314524,
314530,
314540,
314546,
336127,
343125,
343131,
343132,
343134,
343137,
374427,
374428,
374429,
397338,
399065,
465828,
1270860,
},
["Arañas gong"] = {
172776,
},
["Esquirlas de sangre"] = {
172788,
},
["Canalización primigenia"] = {
172789,
},
["Llenar medidor de poder del ritual"] = {
172790,
},
["Medidor de poder del ritual"] = {
172791,
},
["Aftermath Aura - Applause Trigger"] = {
172792,
},
["Canalizando en el jefe"] = {
172793,
},
["Garrison - Attack - Ambient Light - Iron Horde"] = {
172794,
},
["Garrison - Attack - Ambient Light - Shadow Council"] = {
172796,
},
["Garrison - Attack - Ambient Light - Shadowmoon"] = {
172797,
},
["Kurekk Guardian: Quest Accept Trigger"] = {
172798,
},
["Proyectiles incendiarios"] = {
172802,
},
["Fuego verde cosmético - JSB"] = {
172804,
},
["Girar estatua"] = {
172805,
179469,
180514,
},
["Ataque a la ciudadela - Misión de nivel máximo"] = {
172806,
},
["Seguidor: Glirin"] = {
172808,
},
["Encender fogata"] = {
172809,
174723,
372795,
},
["Aura refrigerante"] = {
172811,
},
["Arco de carreras"] = {
172820,
},
["Velocidad de carrera"] = {
172822,
},
["Ráfaga de telarañas"] = {
172827,
172828,
172832,
172850,
372124,
372129,
385083,
450597,
453110,
453114,
458087,
},
["Montar en lanzador de la tropa"] = {
172831,
},
["Crear envío - Alquimia - Misión de introducción"] = {
172833,
},
["Crear envío - Encantamiento - Misión de introducción"] = {
172834,
},
["Crear envío - Ingeniería - Misión de introducción"] = {
172835,
},
["Crear envío - Inscripción - Misión de introducción"] = {
172836,
},
["Crear envío - Joyería - Misión de introducción"] = {
172837,
},
["Crear envío - Peletería - Misión de introducción"] = {
172838,
},
["Crear envío - Sastrería - Misión de introducción"] = {
172839,
},
["Crear envío - Alquimia - Envío"] = {
172840,
},
["Crear envío - Encantamiento - Envío"] = {
172841,
},
["Crear envío - Ingeniería - Envío"] = {
172842,
},
["Crear envío - Inscripción - Envío"] = {
172843,
},
["Crear envío - Joyería - Envío"] = {
172844,
},
["Crear envío - Peletería - Envío"] = {
172845,
},
["Crear envío - Sastrería - Envío"] = {
172846,
},
["Energía azul"] = {
172848,
},
["\"El primogénito\" - Precarga de la fase personal"] = {
172849,
},
["Crear envío: Alquimia"] = {
172853,
},
["Crear envío - Encantamiento"] = {
172854,
},
["Crear envío - Ingeniería"] = {
172855,
},
["Crear envío - Inscripción"] = {
172856,
},
["Crear envío: Joyería"] = {
172857,
},
["Crear envío - Peletería"] = {
172858,
},
["Crear envío: Sastrería"] = {
172859,
},
["Efecto de invocación de cofre"] = {
172861,
172934,
},
["Artefacto primigenio"] = {
172862,
172875,
173905,
},
["Trineo de munición"] = {
172863,
172867,
},
["Indulto de la hoguera"] = {
172868,
},
["Carga con tajo"] = {
172885,
172889,
1258449,
1258450,
1258451,
},
["Seguidor: espíritu de Xuk el Osudo"] = {
172894,
},
["Expulsar magia: Vil"] = {
172895,
172915,
172917,
},
["Lanzar bengala periódicamente"] = {
172896,
},
["Invocar NPCs"] = {
172900,
172927,
},
["Enjambre de arañitas"] = {
172902,
172905,
},
["Visual de gancho"] = {
172909,
181178,
182959,
183002,
215221,
218237,
221043,
324311,
347372,
352420,
},
["Infestación arácnida"] = {
172913,
},
["Ráfaga infestada"] = {
172914,
309403,
},
["Seguidora: Rangari Erdanii"] = {
172916,
},
["Choque de barrera elemental"] = {
172918,
},
["Invocar a Gazlowe"] = {
172926,
296876,
297516,
299856,
},
["Reliquia de Rukhmar"] = {
172929,
},
["Añadir incienso - Primero"] = {
172930,
},
["Desactivar puerta"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["Canal de espíritu"] = {
172932,
},
["Invocar a la Rangari Erdanii"] = {
172933,
},
["Canal del Filarca (Crecimiento revitalizante)"] = {
172936,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["Rugido del destrozamundos"] = {
172942,
},
["Inspiración brutal"] = {
172943,
},
["Detonar granada de hierro"] = {
172944,
},
["¿Quieres un panfleto?"] = {
172946,
},
["Lanzar rompepuertas"] = {
172952,
172953,
172961,
},
["Añadir agua bendita - Primero"] = {
172954,
},
["Rastreador de frasco"] = {
172956,
},
["Arrebatádselo todo"] = {
172957,
},
["Rastreador de fruta"] = {
172958,
},
["Rastreador de gema"] = {
172959,
},
["Rastreador de cajón"] = {
172960,
},
["Rompepuertas"] = {
172963,
},
["Añadir plumas - Primero"] = {
172985,
},
["Visual Test Spell [Internal Only]"] = {
172988,
},
["Añadir pergamino - Primero"] = {
172991,
},
["Disparo de rifle manipulado"] = {
172992,
},
["Explosión de pistola"] = {
172995,
},
["Beber cerveza"] = {
172996,
174780,
174781,
175197,
271692,
271693,
403452,
436802,
1232892,
},
["Escrito prohibido"] = {
172997,
},
["Engendro de lantícora"] = {
172998,
},
["Cable de detonación"] = {
172999,
173007,
},
["Activador general 50"] = {
173004,
217356,
},
["Invocar a Awbee"] = {
173012,
173013,
},
["Ritual de canalización de zelote"] = {
173019,
},
["Invocar a zelote 1"] = {
173030,
},
["Invocar a zelote 2"] = {
173031,
},
["Descarga electrostática"] = {
173033,
173034,
283808,
},
["Invocar a zelote 3"] = {
173036,
},
["Invocar a zelote 4"] = {
173038,
},
["Roben - Cocinera de campo - Conversación"] = {
173041,
},
["Marcador terrestre"] = {
173048,
173073,
},
["Parras atenazantes"] = {
173050,
},
["Inhalar incienso"] = {
173053,
},
["Create Shipment - Blacksmithing - Intro Quest"] = {
173056,
},
["Create Shipment - Tailoring - Intro Quest"] = {
173057,
},
["Create Shipment - Leatherworking - Intro Quest"] = {
173058,
},
["Create Shipment - Jewelcrafting - Intro Quest"] = {
173059,
},
["Create Shipment - Inscription - Intro Quest"] = {
173060,
},
["Create Shipment - Engineering - Intro Quest"] = {
173062,
},
["Create Shipment - Alchemy - Intro Quest"] = {
173063,
},
["Create Shipment - Enchanting - Intro Quest"] = {
173064,
},
["Create Shipment - Enchanting - Shipment"] = {
173065,
},
["Create Shipment - Blacksmithing - Shipment"] = {
173066,
},
["Create Shipment - Alchemy - Shipment"] = {
173067,
},
["Create Shipment - Tailoring - Shipment"] = {
173068,
},
["Create Shipment - Leatherworking - Shipment"] = {
173069,
},
["Create Shipment - Jewelcrafting - Shipment"] = {
173070,
},
["Create Shipment - Inscription - Shipment"] = {
173071,
},
["Create Shipment - Engineering - Shipment"] = {
173072,
},
["Vórtice y bastón de relámpagos"] = {
173074,
},
["Cadenas giratorias"] = {
173075,
173105,
173108,
},
["Presencia de campeón"] = {
173091,
177188,
},
["Esencia persistente de Aegwynn"] = {
173101,
},
["¡Abejas! ¡ABEJAS! ¡ABEJAAAAAAAAAS!"] = {
173102,
},
["Comida mágica"] = {
173110,
},
["Invocar alfa del Vacío"] = {
173119,
},
["Tormenta de Escarcha"] = {
173120,
233579,
233584,
233585,
233586,
363535,
363544,
364544,
},
["ARGH"] = {
173125,
},
["Temblores resonantes"] = {
173128,
173130,
278709,
279522,
279523,
279553,
279556,
},
["Teletransporte de búho"] = {
173136,
},
["Germinar"] = {
173138,
173146,
173152,
210866,
210971,
210974,
212174,
212175,
388796,
388797,
388798,
388799,
419697,
419710,
419724,
419732,
419759,
419797,
419803,
419863,
419894,
419895,
1256732,
1256734,
1256739,
1256741,
1256743,
1256750,
1256751,
1256753,
1256754,
1256759,
},
["Teletransporte a Ashran: Alianza"] = {
173140,
},
["Sethe: Aceptar misión"] = {
173141,
},
["Teletransporte a Ashran: Horda"] = {
173143,
176802,
},
["Flechas flamígeras"] = {
173148,
173149,
173150,
},
["Parras rejuvenecedoras"] = {
173159,
},
["Efecto de portal: Talador"] = {
173162,
},
["Portal: Talador"] = {
173163,
},
["Cena con el anciano de Elodar - Conversación"] = {
173171,
},
["Detonación de vapor"] = {
173172,
},
["Garras desgarradoras"] = {
173173,
173876,
174820,
184025,
185425,
194639,
258143,
304538,
},
["Mordedura de doble llama"] = {
173174,
222049,
},
["Explosión elemental: celeridad"] = {
173183,
},
["Explosión elemental: maestría"] = {
173184,
},
["Seguidor: Benjamin Gibb"] = {
173193,
},
["Estado del Zangar Rojo"] = {
173194,
},
["Invocar a Benjamin Gibb"] = {
173199,
},
["Rescatar ciudadano"] = {
173200,
},
["Imágenes ardientes"] = {
173217,
173218,
173219,
},
["Salto ardiente"] = {
173220,
173221,
},
["Prototipo de arma"] = {
173223,
173224,
},
["Visual de prototipo de arma"] = {
173225,
},
["Cristal Filo Ardiente"] = {
173226,
},
["Taxi: Ciudadela Sombraluna a Taller Silbapellizco, Cumbres de Arak"] = {
173227,
},
["Garfas afiladas"] = {
173230,
},
["Cuchillada brutal"] = {
173237,
174491,
},
["Ira de batalla de hierro"] = {
173238,
},
["Invocar cognitor amorfo"] = {
173242,
},
["¡Machacar, machacar!"] = {
173243,
},
["Reventar pústulas"] = {
173247,
173249,
173252,
},
["Kill Credit to Player Only"] = {
173248,
291630,
298975,
324926,
326565,
328769,
335529,
335983,
337373,
340504,
341376,
342715,
342723,
343077,
344507,
344510,
344992,
345047,
345220,
345526,
346810,
346814,
346915,
346916,
346919,
346920,
346921,
346922,
346923,
346924,
346925,
346926,
346927,
346928,
346929,
346930,
346931,
348955,
394358,
},
["Taxi: Frostfire Garrison to Pinchwhistle Gearworks, Spires"] = {
173251,
},
["Corporalidad efímera"] = {
173256,
},
["Orden profana"] = {
173257,
316941,
},
["Ruta de vuelo de Ashran"] = {
173259,
},
["Escudo protectrónico"] = {
173260,
173309,
},
["En mal estado"] = {
173261,
},
["Destino de la arboleda"] = {
173262,
173263,
173298,
},
["Cargada"] = {
173264,
173676,
207566,
207567,
260102,
297318,
365637,
461911,
},
["¡Zap!"] = {
173265,
247424,
284182,
295303,
366684,
391261,
456414,
1216805,
1294992,
1294995,
},
["Cohete mecaexplosivo"] = {
173266,
173308,
},
["Aullido calahuesos"] = {
173267,
175358,
207865,
228204,
},
["Teletransporte a Ashran"] = {
173268,
176807,
176809,
},
["Tajo devastador"] = {
173269,
173270,
173271,
214430,
},
["Fragmentos de espinas"] = {
173275,
173276,
173277,
173278,
},
["Descarga volátil"] = {
173280,
267156,
277511,
450731,
},
["Invocar lodo volátil"] = {
173282,
},
["Energía holográfica"] = {
173283,
},
["Polvo cargado de esporas"] = {
173284,
},
["Buscacorazones de Hemet (DND)"] = {
173286,
},
["Buscacorazones de Hemet"] = {
173287,
173288,
173289,
},
["Sentiente mutado"] = {
173305,
},
["Juicio"] = {
173313,
175366,
211348,
247676,
247677,
284099,
284449,
291770,
343724,
392885,
},
["Marca de Foso Sangrante"] = {
173321,
173322,
173323,
},
["Abrojos dentados"] = {
173324,
173325,
173336,
1272285,
1272289,
1272299,
1272346,
1289621,
},
["Artillería"] = {
173327,
173332,
173334,
182093,
182094,
182095,
182108,
182280,
182328,
186539,
191455,
},
["A las armas"] = {
173331,
},
["Colocar comida mágica"] = {
173333,
},
["Suelo cargado"] = {
173341,
173344,
258231,
258234,
368476,
368715,
},
["Crear tributo al conquistador"] = {
173348,
},
["Estampida aplastante"] = {
173350,
173351,
173352,
173384,
},
["Remodelador de veracero"] = {
173353,
173355,
},
["Bomba de hielo"] = {
173357,
201960,
201961,
201986,
201989,
201993,
201994,
214584,
},
["Ogro escalofriante"] = {
173359,
},
["Marcar Machaque aéreo"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["Frío como la piedra"] = {
173365,
175397,
},
["Ready Unarmed"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["Brebaje de energía"] = {
173377,
422031,
},
["Mordisco desgarrador"] = {
173378,
196064,
263900,
265536,
277075,
285874,
285875,
322965,
365336,
366275,
375475,
},
["Radiancia Sagrada"] = {
173379,
215433,
349923,
349929,
424431,
424432,
1259212,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["Sethe: Misión completa"] = {
173381,
},
["End Flavor Conversation Bunny"] = {
173382,
},
["Pet Toy - Fetch Ball - Has Ball (Football)"] = {
173385,
},
["Pet Toy - Fetch Ball (Football) - Change Action Trigger"] = {
173387,
},
["Comenzar P2"] = {
173389,
},
["Retortijones"] = {
173391,
},
["Poder de Kairoz"] = {
173392,
},
["Sethe: Misión completa 02"] = {
173393,
},
["General Trigger 3 (Target Self and Summons)"] = {
173394,
},
["Pet Toy - Fetch Ball (Muloc Plush) - Change Action Trigger"] = {
173396,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Pet Toy - Fetch Ball - Has Ball (Murloc Plush)"] = {
173399,
},
["Atajo de Zangarra"] = {
173402,
},
["Invocar - Khadgar - Alianza - (Tras interacción con el telescopio)"] = {
173403,
},
["Hechizo de prueba para error"] = {
173405,
},
["Pet Toy - Fetch Ball - Has Ball (Bone)"] = {
173407,
},
["Pet Toy - Fetch Ball (Bone) - Change Action Trigger"] = {
173408,
},
["Éxtasis Arcano"] = {
173410,
},
["Giro de pergamino [Internal Only]"] = {
173413,
},
["Balón pequeño"] = {
173416,
},
["Crear hueso roto"] = {
173417,
173492,
},
["Rejuvenecimiento Arcano"] = {
173422,
},
["Sujetar artefacto"] = {
173423,
},
["Pus vomitado"] = {
173427,
},
["Muerte ígnea"] = {
173428,
283333,
290044,
},
["Maniaco"] = {
173434,
173435,
220974,
220975,
},
["Vamos, vamos, vamos"] = {
173436,
195355,
213818,
},
["Misil imparable"] = {
173442,
},
["Invocar - Khadgar - Horda - (Tras interacción con el telescopio)"] = {
173443,
},
["Crear envío - Puesto comercial"] = {
173448,
174292,
174293,
174294,
174295,
174296,
174297,
174298,
174299,
174300,
174301,
175225,
175226,
175227,
175228,
175229,
175230,
175231,
175232,
175233,
175234,
175235,
180787,
180788,
},
["Invocar a Tormmok"] = {
173449,
},
["Mantener a Tormmok"] = {
173450,
},
["Misión de rastreo de Tormmok"] = {
173452,
},
["Infusión sangrienta"] = {
173453,
},
["Garrison - Attack - Shadow Council - Summon Circle Controller Beam"] = {
173456,
},
["Garrison - Attack - Shadow Council - Summoning Circle Controller"] = {
173457,
},
["Garrison - Attack - Shadow Council - Summoning Circle"] = {
173460,
},
["Permanecer en la Luz [INTERNAL ONLY]"] = {
173462,
},
["Dar objeto - Fogata de caminante"] = {
173463,
},
["Cancelar luz [INTERNAL ONLY]"] = {
173464,
},
["Medidor de poder del ritual de drenaje"] = {
173465,
},
["Crédito de la misión Entregar a la capitana Brak"] = {
173466,
},
["Armamento encantado"] = {
173467,
173472,
},
["Aura de ritual completo"] = {
173469,
},
["Fauces ácidas"] = {
173471,
},
["Columna de luz de Khadgar"] = {
173473,
174131,
174575,
},
["Garrison - Shadow Council - Spawn Demon"] = {
173475,
},
["Garrison - Attack - Shadow Council - Summoning Circle Spawn Aura"] = {
173476,
},
["Cancelar Columna de luz"] = {
173478,
174587,
},
["Fallo - Krika dice un texto de fallo"] = {
173483,
},
["Medidor de poder de ritual inferior"] = {
173486,
},
["Subir de nivel"] = {
173490,
},
["Activación de puerta ogra"] = {
173493,
173504,
173550,
173554,
173806,
173809,
173811,
173815,
173817,
173819,
173821,
190372,
190375,
},
["Permanent Feign Death (Slump Anim Kit)"] = {
173495,
},
["Cirujano de huesos"] = {
173496,
},
["Derribo del anillo"] = {
173500,
174144,
},
["Activar puerta"] = {
173503,
173553,
173797,
173808,
173816,
173820,
190374,
204229,
},
["Garrison - Attack - Shadow Council - Summon Circle Beam"] = {
173508,
},
["Hechizo de enfrentamiento (1) - Unidad se enfrenta a unidad"] = {
173509,
},
["Hechizo de enfrentamiento (2) - Unidad se enfrenta a unidad"] = {
173510,
},
["Tiempo de lanzamiento del hechizo"] = {
173511,
},
["Espíritu persistente"] = {
173519,
},
["Broche del comandante de vigilancia Branson"] = {
173520,
},
["Súplica divina"] = {
173521,
415244,
415246,
},
["Aura de seguimiento del objetivo"] = {
173523,
},
["Invocar estrella de hierro"] = {
173524,
173525,
283266,
},
["Vigilancia de las Sombras"] = {
173528,
},
["Copy Threat List To Vehicle"] = {
173531,
},
["Espora de Zangar"] = {
173532,
},
["Inamovible"] = {
173534,
332754,
333083,
333085,
333087,
333089,
1239581,
},
["Defender las torres"] = {
173541,
},
["Espora carmesí"] = {
173542,
},
["Espora de Umbropantano"] = {
173543,
},
["Espora marina"] = {
173544,
},
["Bombardear fuego vil"] = {
173546,
178633,
},
["Espora brillante"] = {
173547,
},
["Esfuerzo macabro"] = {
173548,
},
["¡Resistid!"] = {
173549,
},
["Lluvia de fuego vil"] = {
173561,
},
["Alineación celestial"] = {
173562,
194223,
383410,
390381,
395022,
},
["Veneno azotador"] = {
173563,
176000,
337566,
441510,
},
["Fuerza parable"] = {
173567,
},
["Equipar casco"] = {
173568,
},
["Bolas de polilla"] = {
173569,
173570,
173573,
},
["Rompecabezas"] = {
173577,
269187,
269192,
},
["Rugido estremecedor"] = {
173585,
393894,
393901,
394022,
394164,
394257,
1254331,
},
["Viaja a Taller Silbapellizco, Cumbres de Arak"] = {
173589,
},
["Polvo putrefacto"] = {
173592,
173593,
},
["Rituales de los sacerdotes de la garra"] = {
173594,
173610,
},
["Esencia vital"] = {
173595,
330523,
330524,
330525,
330682,
},
["Runa vil"] = {
173596,
173597,
173677,
173680,
173689,
173690,
173691,
173692,
173693,
173695,
173758,
173807,
177978,
180378,
227418,
287391,
},
["Seleccionar némesis humana"] = {
173598,
},
["Seleccionar némesis enana"] = {
173599,
},
["Seleccionar némesis gnoma"] = {
173600,
},
["Seleccionar némesis elfa de la noche"] = {
173601,
},
["Seleccionar némesis draenei"] = {
173602,
},
["Seleccionar némesis huargen"] = {
173603,
},
["Seleccionar némesis pandaren"] = {
173605,
174263,
},
["Invocar misiva maestra"] = {
173606,
},
["Disparo titilante"] = {
173607,
173608,
173609,
},
["Llamas salvajes"] = {
173616,
173618,
173763,
173796,
173799,
173823,
173824,
173827,
400999,
401001,
401254,
401264,
406265,
406272,
1278896,
1278898,
1278901,
1278953,
1278955,
1278956,
1278958,
1278959,
},
["Todas las némesis despejadas"] = {
173617,
173747,
},
["Pilar de piedra"] = {
173619,
173621,
173622,
173744,
173787,
173792,
173840,
173926,
173929,
173931,
173933,
173946,
173972,
175052,
375968,
375990,
375991,
376014,
376015,
},
["Fuego de némesis"] = {
173620,
},
["Bote de humo"] = {
173623,
173645,
},
["Misión de rastreo de Vivianne"] = {
173624,
},
["Misión de rastreo de Aeda Alba Brillante"] = {
173625,
},
["Misión de rastreo del sacerdote de la garra Ishaal"] = {
173626,
},
["Misión de rastreo de Delvar Puño de Hierro"] = {
173627,
},
["Misión de rastreo Defensora Illona"] = {
173628,
},
["Invocar a Vivianne"] = {
173630,
175951,
},
["Invocar a Aeda Alba Brillante"] = {
173631,
175949,
},
["Invocar al sacerdote de la garra Ishaal"] = {
173632,
},
["Invocar a Delvar Puño de Hierro"] = {
173633,
175947,
},
["Invocar a la defensora Illona"] = {
173634,
175943,
},
["Mantener a Vivianne"] = {
173635,
175952,
},
["Mantener a Aeda Alba Brillante"] = {
173636,
175950,
},
["Mantener al sacerdote de la garra Ishaal"] = {
173637,
},
["Mantener a Delvar Puño de Hierro"] = {
173638,
175948,
},
["Mantener a la defensora Illona"] = {
173639,
175945,
},
["Marca de centinela"] = {
173641,
1253601,
1266960,
},
["Puño taladrador"] = {
173643,
},
["Invocar búho de compañía"] = {
173644,
},
["Puerta ogra - Activación"] = {
173646,
},
["Tormmok derrotado"] = {
173649,
173656,
},
["Defensora Illona derrotada"] = {
173657,
173662,
},
["Delvar Puño de Hierro derrotado"] = {
173658,
173664,
},
["Sacerdote de la garra Ishaal derrotado"] = {
173659,
173665,
},
["Aeda Alba Brillante derrotada"] = {
173660,
173663,
},
["Vivianne derrotada"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["Tocado por lo Arcano"] = {
173679,
},
["Defensa de Karabor - Escena final"] = {
173681,
},
["Crisálida"] = {
173684,
173696,
173715,
173733,
202424,
},
["Sekara comienza El fin de Ralshiara"] = {
173687,
},
["Defensa de Karabor - Escena de celebración"] = {
173694,
},
["Activador de logro ¡Menuda encerrona!"] = {
173698,
},
["Crédito de confirmación de la Horda"] = {
173699,
},
["Madurar"] = {
173700,
},
["Efecto de lazo demasiado lejos"] = {
173701,
224787,
},
["Rotura del lazo"] = {
173702,
224788,
},
["Confalón de batalla aterrador"] = {
173703,
175077,
175087,
176302,
176314,
176316,
},
["Golpe de esporas"] = {
173711,
273489,
},
["Escena de invocación - Secuela del capítulo 09"] = {
173712,
},
["Ilusión: Agilidad"] = {
173716,
},
["Ilusión: Maestro de batalla"] = {
173717,
},
["Ilusión: Rabiar"] = {
173718,
},
["Ilusión: Poder con hechizos superior"] = {
173719,
},
["Ilusión: Cruzado"] = {
173720,
},
["Ilusión: Fuerza elemental"] = {
173721,
},
["Ilusión: Verdugo"] = {
173722,
217253,
},
["Ilusión: Arma ígnea"] = {
173723,
},
["Ilusión: Oculto"] = {
173724,
},
["Ilusión: Derrumblo"] = {
173725,
},
["Ilusión: Robo de vida"] = {
173726,
},
["Ilusión: Mangosta"] = {
173727,
217255,
},
["Ilusión: Envenenado"] = {
173728,
217768,
},
["Ilusión: Torrente de poder"] = {
173729,
217263,
},
["Ilusión: Oleada de hechizos"] = {
173730,
},
["Ilusión: Golpear"] = {
173731,
},
["Ilusión: Profano"] = {
173732,
},
["Invocar a Keegan"] = {
173734,
},
["Limpieza de escena de cliente"] = {
173736,
},
["Mount Response"] = {
173738,
178824,
178825,
178826,
178827,
178829,
178830,
178831,
178832,
178833,
178834,
178835,
},
["Defensa de Karabor - Conversación de celebración"] = {
173739,
},
["Luz de Rukhmar"] = {
173742,
},
["Crédito de muerte de talbuk"] = {
173745,
},
["Superarma"] = {
173748,
},
["Disparo de seda"] = {
173749,
173750,
453309,
},
["Visual de Triunfo de K'ara - Fuegos"] = {
173752,
},
["Canalizar el Vacío"] = {
173753,
173754,
},
["Falla oscura"] = {
173756,
249267,
249269,
249270,
254099,
254100,
254101,
},
["Invocar círculo de invocación - N"] = {
173780,
174801,
},
["Invocar círculo de invocación - E"] = {
173781,
174802,
},
["Invocar círculo de invocación - S"] = {
173782,
174803,
},
["Invocar círculo de invocación - O"] = {
173783,
174804,
},
["Garrison - Attack - Shadow Council - Summon Summoning Circle Parent"] = {
173784,
},
["Bocanada vil"] = {
173788,
},
["Tonel de veneno"] = {
173793,
},
["Furia de Sanketsu"] = {
173794,
173822,
174722,
174727,
},
["Ontogénesis salvaje"] = {
173798,
173801,
173804,
},
["Reinicio total de la misión Némesis"] = {
173800,
},
["Aliento petrificado"] = {
173826,
},
["ROLKOR APLASTA"] = {
173834,
173835,
},
["Libro de planos de la ciudadela"] = {
173838,
},
["Filo Ardiente"] = {
173839,
173842,
189363,
241095,
313085,
},
["Charco de nieblas"] = {
173841,
},
["Manzana"] = {
173844,
},
["Aprender los planos de la ciudadela de nivel 1"] = {
173845,
},
["Beber poción de restauración"] = {
173848,
},
["Probar agilidad"] = {
173850,
},
["Quemado para siempre"] = {
173855,
173860,
173863,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low, Demonic"] = {
173858,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med, Demonic"] = {
173859,
},
["Furia desenterrada"] = {
173864,
173888,
174066,
174084,
174089,
174105,
},
["Test Haste"] = {
173865,
},
["Katsou Spawn Cosmetics"] = {
173867,
174269,
},
["Intro Conversation (Ally)"] = {
173868,
},
["Colmillos gemelos"] = {
173869,
439518,
439520,
450162,
1272139,
},
["Salva de fuego"] = {
173870,
173871,
173873,
173874,
},
["Cristal de runa: Fuego vil"] = {
173875,
173904,
173908,
},
["Embate abrasador"] = {
173884,
173889,
173890,
174259,
174261,
174264,
403536,
405819,
405821,
405822,
405854,
405902,
406162,
406164,
406186,
406273,
407642,
408684,
408691,
411377,
467223,
1213692,
1213696,
},
["Intro Conversation (Horde)"] = {
173887,
},
["Petrificar criatura"] = {
173893,
},
["Espíritu de Bashiok"] = {
173895,
},
["Visual de Bashiok"] = {
173899,
},
["Orbe de sangre volátil"] = {
173900,
},
["Baño de sangre volátil"] = {
173901,
},
["Descarga de sangre volátil"] = {
173902,
173911,
174045,
451292,
},
["Mejorado"] = {
173907,
214338,
},
["Summon Correct Conversation"] = {
173909,
},
["Kit de cervecero ogro"] = {
173910,
},
["Sin energía"] = {
173912,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["Machacalúpagus"] = {
173914,
},
["Amplificado"] = {
173916,
214337,
469272,
469274,
1269360,
},
["Runa de tierra convulsa"] = {
173917,
},
["Gran machaque"] = {
173918,
1213641,
},
["Cristal de runa: Fuego"] = {
173921,
173923,
173925,
},
["Descarga repulsora"] = {
173927,
},
["Jaula de Garona"] = {
173928,
},
["Waygate Credit"] = {
173932,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["Ogre Waygate Reset"] = {
173938,
},
["Tierra convulsa"] = {
173939,
259598,
263845,
424368,
1218248,
},
["Golpe descomunal"] = {
173942,
173943,
173944,
},
["Haz aprisionador de Garona"] = {
173945,
},
["Cristal de runa: Arcano"] = {
173948,
173955,
173957,
173960,
},
["Disfraz de pirata de la Horda de Hierro"] = {
173956,
},
["Crear corazón humano"] = {
173961,
},
["Transferencia de materia"] = {
173962,
173963,
},
["Vial de veneno vil"] = {
173964,
},
["Invocar a Murky"] = {
173966,
194088,
194089,
299286,
299382,
},
["Nacimiento de Fangraal"] = {
173967,
},
["Luz renovadora"] = {
173969,
},
["¡Infusión de llamas!"] = {
173974,
173980,
},
["Leorajh derrotado"] = {
173976,
173977,
},
["Ofrenda de Anzu"] = {
173981,
},
["Llamada de la Madre de Lobos"] = {
173982,
},
["Guardián lobo de Nagrand"] = {
173983,
},
["Recupera los bienes robados"] = {
173986,
},
["Leorajh Tracking Quest"] = {
173988,
},
["Cristal de runa: Almas"] = {
173989,
174005,
174006,
},
["Zona de neutralización"] = {
173990,
},
["Invocar a Leorajh"] = {
173993,
},
["Neutralizar"] = {
173994,
174003,
174011,
239544,
339113,
403398,
403399,
403439,
403442,
},
["Mantener a Leorajh"] = {
173995,
},
["Crear corazón de elfo de la noche"] = {
173996,
},
["Crear corazón de enano"] = {
173997,
},
["Crear corazón de gnomo"] = {
173998,
},
["Crear corazón de draenei"] = {
173999,
},
["Crear corazón de pandaren"] = {
174000,
174290,
},
["Crear corazón de huargen"] = {
174002,
},
["Llamamiento Grito de Guerra"] = {
174007,
},
["Daga perforadora"] = {
174013,
},
["Poción de visión pálida"] = {
174018,
},
["Cristal de runa: Nova Arcana"] = {
174019,
},
["Transformación de desplazamiento"] = {
174020,
174023,
},
["Traición resonante"] = {
174021,
174038,
174076,
},
["Transformación de fortificación"] = {
174022,
},
["Cristal de runa: Nova de fuego vil"] = {
174025,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Cristal de runa: Nova de fuego"] = {
174027,
},
["Cristal de runa: Nova de almas"] = {
174028,
174029,
},
["Ofrenda a la Madre cuervo"] = {
174031,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["Invocar a la vinculadora de almas Aedraa"] = {
174036,
},
["Clear Tormmok Tracking Quest"] = {
174042,
},
["Rune of Fortification Base Visual"] = {
174043,
},
["Rune of Replication Base Visual"] = {
174044,
},
["Clear Aeda Brightdawn Tracking Quest"] = {
174051,
},
["Eliminar misión de rastreo Defensora Illona"] = {
174052,
},
["Clear Delvar Ironfist Tracking Quest"] = {
174053,
},
["Clear Leorajh Tracking Quest"] = {
174054,
},
["Clear Talonpriest Ishaal Tracking Quest"] = {
174055,
},
["Clear Vivianne Tracking Quest"] = {
174056,
},
["Activar isla de procedimiento"] = {
174065,
},
["Quemar guarida de los lobos"] = {
174068,
},
["Runa replicadora activa"] = {
174085,
},
["General Trigger 60"] = {
174086,
},
["Debug - Garrison - Attack - Traitorous Turncoat"] = {
174088,
},
["General Trigger 60 Vehicle"] = {
174090,
},
["General Trigger 70 Vehicle"] = {
174091,
},
["Invocar a Tormak"] = {
174093,
},
["Spawn Everything"] = {
174095,
178642,
},
["Wolf Kill Credit"] = {
174096,
174380,
174381,
174382,
174383,
174384,
174386,
},
["Riverbeast Kill Credit"] = {
174097,
},
["Elekk Kill Credit"] = {
174098,
},
["Boar Kill Credit"] = {
174099,
},
["Clefthoof Kill Credit"] = {
174100,
},
["Foucsed Beam"] = {
174107,
},
["Toque ardiente"] = {
174108,
373869,
},
["Quemar cuartel"] = {
174109,
},
["Extremidades largas"] = {
174110,
174111,
},
["Bola de fuego pequeña cosmética"] = {
174115,
},
["Haz de sangre"] = {
174119,
304591,
},
["Invocar a Ka'alu arrastrada por el viento - Maestro"] = {
174121,
},
["Quemar taberna"] = {
174122,
177671,
},
["Hemofagia"] = {
174123,
},
["Aura de dominancia"] = {
174126,
174128,
},
["Usar de rodillas"] = {
174127,
1264579,
1279770,
},
["Wave 1 Dialogue"] = {
174129,
},
["Éxito de Ka'alu"] = {
174132,
},
["Siseo desconcertante"] = {
174135,
},
["Garrison - Attack - Horde Infiltrator"] = {
174136,
178668,
},
["Wave 2 Dialogue"] = {
174138,
},
["Wave 3 Dialogue"] = {
174142,
},
["Fuego grande"] = {
174150,
},
["Llamamiento de los Grito de Guerra"] = {
174151,
},
["Pulverizador de icor"] = {
174152,
},
["Grito subyugador"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["Reputation Check"] = {
174179,
174180,
174181,
174182,
174187,
174199,
174200,
174201,
174202,
174203,
174224,
174225,
174227,
174228,
174229,
174230,
174231,
174232,
174233,
174234,
174235,
174236,
174237,
174238,
174636,
174638,
174639,
174640,
174641,
174642,
174644,
174645,
174646,
174647,
174648,
174649,
174651,
174652,
174653,
174654,
174655,
174656,
174657,
174658,
174659,
174660,
174661,
174663,
174666,
174667,
174668,
174669,
174670,
174671,
174672,
174673,
174674,
174675,
174676,
174677,
174678,
174679,
174680,
174681,
174682,
174683,
174684,
174685,
174686,
174687,
174688,
174689,
174692,
174693,
174694,
174695,
174696,
174697,
174698,
174699,
174700,
174701,
174702,
174703,
},
["Facultad de Tormmok: Avatar"] = {
174189,
},
["Human Credit"] = {
174190,
},
["Dwarf Credit"] = {
174191,
},
["Night Elf Credit"] = {
174192,
},
["Gnome Credit"] = {
174193,
},
["Draenei Credit"] = {
174194,
},
["Worgen Credit"] = {
174195,
},
["Pandaren Credit"] = {
174196,
174284,
},
["Agarre radiante"] = {
174205,
174206,
174207,
},
["Nemesis All Cleared"] = {
174213,
},
["Brecha Sagrada"] = {
174214,
},
["Invocar gruñidor en prácticas"] = {
174216,
},
["Invocar uñagélida en prácticas"] = {
174218,
},
["Invocar pisallanuras en prácticas"] = {
174219,
},
["Invocar vagorrío en prácticas"] = {
174220,
},
["Invocar rocamuela en prácticas"] = {
174221,
},
["Invocar pelliplata en prácticas"] = {
174222,
},
["Remove String_ID"] = {
174226,
},
["Volver a entrenar a seguidor"] = {
174254,
},
["Seleccionar némesis orca"] = {
174255,
},
["Seleccionar némesis renegada"] = {
174256,
},
["Seleccionar némesis tauren"] = {
174257,
},
["Seleccionar némesis trol"] = {
174258,
},
["Seleccionar némesis elfa de sangre"] = {
174260,
},
["Seleccionar némesis goblin"] = {
174262,
},
["Ciclón llameante"] = {
174265,
174543,
174715,
},
["Carga N 25 m"] = {
174270,
},
["Carga NE 25 m"] = {
174271,
},
["Carga NO 25 m"] = {
174272,
},
["Carga bombardera"] = {
174273,
174274,
174275,
174276,
174277,
},
["Orc Credit"] = {
174278,
},
["Forsaken Credit"] = {
174279,
},
["Troll Credit"] = {
174280,
},
["Tauren Credit"] = {
174281,
},
["Blood Elf Credit"] = {
174282,
},
["Goblin Credit"] = {
174283,
},
["Crear corazón de orco"] = {
174285,
},
["Crear corazón de trol"] = {
174286,
},
["Crear corazón de renegado"] = {
174287,
},
["Crear corazón de tauren"] = {
174288,
},
["Crear corazón de elfo de sangre"] = {
174289,
},
["Crear corazón de goblin"] = {
174291,
},
["Idea de receta: Devoradora a la parrilla"] = {
174308,
},
["Idea de receta: Sopa de vagador"] = {
174309,
},
["Idea de receta: Festín de las aguas"] = {
174310,
},
["Idea de receta: Festín de sangre"] = {
174311,
},
["Idea de receta: Jamón Roca Negra"] = {
174312,
},
["Idea de receta: Barbacoa Roca Negra"] = {
174313,
},
["Idea de receta: Estofado de esturión"] = {
174314,
},
["Idea de receta: Talbuk socarrado"] = {
174315,
},
["Idea de receta: Estofado escarchado"] = {
174316,
},
["Idea de receta: Pasteles de coto gordo"] = {
174317,
},
["Idea de receta: Bestia fluvial estofada"] = {
174318,
},
["Idea de receta: Sorpresa de durmiente"] = {
174319,
},
["Idea de receta: Calamares ígneos"] = {
174320,
},
["Idea de receta: Creps de rylak"] = {
174321,
},
["Idea de receta: Creps de calamares"] = {
174322,
},
["Idea de receta: Salchichas de uñagrieta"] = {
174323,
},
["Idea de receta: Sopa de Gorgrond"] = {
174324,
},
["Idea de receta: Escorpión al vapor"] = {
174325,
},
["Idea de receta: Filete de elekk suculento"] = {
174326,
},
["Idea de receta: Cocido de Talador"] = {
174327,
},
["Great-Tusk Kill Credit"] = {
174335,
174336,
},
["Rakkiri Kill Credit"] = {
174337,
174338,
},
["Riplash Kill Credit"] = {
174339,
174340,
174341,
},
["Gezz'ran Kill Credit"] = {
174342,
174343,
174344,
174345,
},
["Bulbapore Kill Credit"] = {
174346,
174347,
174348,
174349,
},
["Ogre Kill Credit"] = {
174350,
174351,
174352,
174353,
174354,
174355,
},
["Roc Kill Credit"] = {
174356,
174357,
174358,
174359,
174360,
174361,
},
["Orc Kill Credit"] = {
174362,
174363,
174364,
174365,
174366,
174367,
},
["Moth Kill Credit"] = {
174368,
174369,
174370,
174371,
174372,
174373,
},
["Elemental Kill Credit"] = {
174374,
174375,
174376,
174377,
174378,
174379,
},
["Arma de dos manos equipada"] = {
174385,
},
["Worm Kill Credit"] = {
174387,
174388,
174389,
174390,
174391,
174392,
},
["Consumir musgo"] = {
174393,
},
["Consumir champiñón"] = {
174396,
},
["Elegir armas"] = {
174397,
},
["Escudo equipado"] = {
174398,
},
["Activar centinela"] = {
174400,
},
["Lanzamiento de escudo"] = {
174401,
174406,
238038,
238152,
238251,
238303,
238304,
293894,
1262503,
1262504,
1262505,
},
["Nova vil"] = {
174403,
192547,
206517,
220627,
223395,
237308,
238643,
474240,
1223906,
},
["Núcleo helado"] = {
174404,
174405,
189179,
190509,
196913,
1292228,
1293880,
1293883,
},
["Tajo monumental"] = {
174409,
},
["Tirador"] = {
174411,
272935,
272936,
272940,
},
["Lluvia de balas"] = {
174413,
},
["Chaparrón de balas"] = {
174414,
184800,
184802,
184804,
},
["Combinar módulo de cristal arcano"] = {
174418,
},
["Espinas entorpecedoras"] = {
174423,
},
["Grilletes de hierro"] = {
174424,
174425,
292942,
346255,
346444,
346811,
346812,
347163,
},
["Missile FX [INTERNAL ONLY]"] = {
174426,
},
["Enfurecer a cuasi larvas"] = {
174427,
},
["Realidad retorcida"] = {
174430,
403900,
},
["Fuente abisal"] = {
174434,
174435,
174437,
},
["Vial debilitante"] = {
174436,
},
["Romper piernas"] = {
174438,
},
["Golpes de cachiporra fieros"] = {
174439,
},
["Sigilo de Puño Negro"] = {
174441,
174443,
174444,
},
["Carga imparable"] = {
174461,
174462,
174465,
174466,
330962,
330963,
334948,
1243993,
},
["Puñetazo en la cara"] = {
174467,
},
["Gusano supremo"] = {
174471,
},
["Escudo de sangre corrupta"] = {
174474,
},
["Esfera de sangre corrupta"] = {
174480,
},
["Pulso solar"] = {
174487,
174488,
174489,
174490,
},
["Explosión electrificante"] = {
174499,
199686,
199687,
271148,
275384,
471303,
},
["Tritura X-5023"] = {
174501,
},
["Protocolo A.U.P.A."] = {
174502,
174504,
},
["Protocolo Sublimega-Z"] = {
174506,
},
["Reunirse en grupo"] = {
174507,
178158,
178159,
},
["Tocar unidad"] = {
174508,
},
["Combinar módulo de control de subastas"] = {
174513,
},
["Combinar módulo de idioma universal"] = {
174515,
},
["Combinar módulo superrefrigerante"] = {
174521,
},
["Combinar módulo de potencia cíclica"] = {
174522,
},
["Raíz fúngica"] = {
174523,
174526,
174527,
},
["¡Genial!"] = {
174524,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["Amargador"] = {
174528,
},
["Facultad de Illona: Guardián de los antiguos reyes"] = {
174537,
},
["Esporas de champiñón"] = {
174539,
},
["Transcendence Teleport Visual Only"] = {
174542,
},
["Chaparrón de cenizas"] = {
174547,
},
["Facultad de Aeda: Invocar infernal"] = {
174550,
},
["Hueva de pescado"] = {
174551,
},
["Facultad de Delvar: Aliento de Sindragosa"] = {
174553,
},
["Destruir tótem Grito de Guerra"] = {
174554,
},
["Facultad de Vivianne: Meteoro"] = {
174557,
},
["Facultad de Ishaal: Los últimos ritos"] = {
174560,
},
["Facultad de Leorajh: Ansia de sangre primigenia"] = {
174562,
},
["Flor de champiñón"] = {
174563,
174565,
178952,
},
["Ráfaga fúngica"] = {
174564,
1292177,
1292292,
1305618,
1305772,
1310992,
},
["Reparar armadura"] = {
174566,
},
["¡Para el carro!"] = {
174567,
174568,
174571,
},
["Despertar comerciante"] = {
174569,
},
["Dar leña"] = {
174570,
},
["Daño arcano"] = {
174576,
},
["Has muerto"] = {
174577,
},
["World Broadcast Text Test"] = {
174582,
},
["Invocar portador"] = {
174583,
174603,
},
["Invocar tótem del chamán"] = {
174584,
174585,
},
["Guadaña segadora"] = {
174586,
275355,
275359,
324079,
324424,
},
["Invocar conejito de haz"] = {
174588,
},
["Hoja de cortacabezas"] = {
174589,
},
["Láser de cola"] = {
174590,
174591,
},
["Salpicadura pestilente"] = {
174593,
},
["Comer costillas"] = {
174594,
},
["Comer pollo"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["Espada segadora"] = {
174599,
},
["Invocar cajón"] = {
174602,
256909,
369529,
369805,
},
["Alma de llama"] = {
174604,
174612,
174623,
},
["Engendro de armas fantasmales"] = {
174605,
},
["Crear arma fantasmal"] = {
174608,
},
["Pez pálido ciego"] = {
174613,
},
["Crujido del viento"] = {
174614,
},
["Una nave digna: Terokk se transforma"] = {
174616,
},
["Seguidora: Thisalee Cuervo"] = {
174618,
},
["Seguidora: Choluna"] = {
174619,
},
["Manada espectral"] = {
174620,
174621,
174622,
},
["¡Petrificado!"] = {
174624,
200434,
461897,
},
["Regreso espectral"] = {
174625,
174626,
},
["Caravana de Ogrópolis"] = {
174630,
176184,
},
["Cristales resonadores"] = {
174634,
},
["Cuerno perdido de Nesingwary"] = {
174650,
},
["Pergamino para invocar a Yu'lon, el Dragón de Jade"] = {
174662,
},
["Imagen de invocar a Yu'lon"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["Chili de la Legión"] = {
174707,
},
["Renacimiento de Yu'lon"] = {
174710,
174711,
},
["Hachas giratorias"] = {
174717,
174720,
264114,
264141,
266206,
1297311,
1300768,
1301203,
1301560,
},
["Bomba vil"] = {
174721,
174724,
174725,
181753,
229618,
229619,
229620,
229677,
229678,
233620,
},
["Soltar bombas encendidas"] = {
174726,
},
["Coger arma de fuego"] = {
174728,
},
["Tromba de bolas de fuego vil"] = {
174730,
174733,
},
["Racimo de bombas encendidas"] = {
174731,
},
["¡Hacha a la cara!"] = {
174734,
},
["Tumor fúngico"] = {
174735,
174739,
174741,
174742,
174743,
},
["Hacharán"] = {
174744,
174757,
},
["Sometido a la muerte"] = {
174745,
174746,
174747,
174748,
},
["Invoca maligno ardiente"] = {
174749,
},
["Susurro de jefe de Azuka"] = {
174751,
},
["Invocar un maligno de Pirosombra"] = {
174753,
},
["Esferas Arcanas"] = {
174755,
174756,
},
["Patada bestial"] = {
174758,
198549,
},
["Hachas de Pokhar"] = {
174759,
},
["Cuerno de señalización"] = {
174760,
329686,
350199,
},
["Aura de rylak"] = {
174762,
174763,
},
["Nube de polvo de tierra"] = {
174764,
246785,
454926,
464653,
},
["Quemar misiva"] = {
174765,
},
["Misiva Sargerei"] = {
174766,
},
["Lanzador del Coliseo"] = {
174767,
176148,
},
["Invocar pergamino"] = {
174771,
174772,
},
["Vapores de combustión"] = {
174773,
174774,
468147,
468149,
468713,
1216987,
},
["Eructo pútrido"] = {
174775,
326175,
326177,
338679,
338706,
339347,
},
["Pisotón fétido"] = {
174777,
},
["Enviar evento local 42929 al cazatalentos"] = {
174783,
},
["Crecimiento regenerador"] = {
174787,
},
["Depuración del Coliseo"] = {
174789,
},
["Explosión con cavitación"] = {
174793,
276785,
},
["Tremor de estampida"] = {
174797,
},
["Saco de asaltante cosmético"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["Explosión de botín"] = {
174805,
175039,
175040,
175041,
},
["Expulsión del Vacío"] = {
174811,
1233819,
1233822,
1233826,
1255368,
1264531,
1264532,
1264569,
1281383,
1282587,
1282625,
1283236,
1287354,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["Viperlash Vignette Conversation"] = {
174815,
},
["Garrison - Attack - Shadow Council - Summon Circle - Despawn Nearby Nodes"] = {
174818,
},
["Yelmo de Khaano"] = {
174819,
},
["Garra negra de Sethe"] = {
174822,
},
["Collar de dientes de garn"] = {
174823,
},
["Magus de la ciudadela"] = {
174827,
},
["Aprender a bailar"] = {
174828,
},
["Profesional de Hearthstone"] = {
174829,
},
["Engullir"] = {
174830,
174831,
314488,
321392,
321396,
321397,
322174,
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
["Ataque a nado"] = {
174836,
},
["Cañón de semillas"] = {
174839,
},
["¡Gracias!"] = {
174841,
},
["Polen reactivo"] = {
174842,
},
["Salva de descarga de lava vil"] = {
174843,
},
["Tajo debilitador"] = {
174844,
},
["Comprobador de muerte"] = {
174846,
},
["Abandonar \"Recuperar la confianza\""] = {
174851,
},
["Golpe infernal"] = {
174858,
189110,
189111,
189112,
207965,
208461,
217392,
226778,
248664,
248715,
248716,
248720,
269778,
320791,
343016,
1220888,
1223602,
1223606,
1223608,
1223619,
1225483,
1227113,
1227115,
1227340,
1227380,
1230539,
1233670,
1233672,
1233674,
1246551,
},
["Detonación de núcleo"] = {
174859,
},
["Piraña salvaje cruda"] = {
174862,
},
["Huevos estrellados"] = {
174866,
174870,
175060,
},
["Llevando mena"] = {
174871,
450692,
},
["Canalización de fuego"] = {
174883,
},
["Ventaja de Tormmok: Maestro armero"] = {
174886,
},
["Ventaja de Illona: Luz inspiradora"] = {
174887,
},
["Ventaja de Aeda: Ritual de invocación"] = {
174889,
},
["Están desplazándote"] = {
174890,
},
["¡Golpe de Wibson!"] = {
174891,
},
["Esconderse tras Wibson"] = {
174895,
},
["Ácido estragado"] = {
174898,
1262616,
1262645,
1262649,
1262653,
1262655,
},
["Ira de Wibson"] = {
174899,
},
["Minas de escoria inestables"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["Ventaja de Delvar: Portón de la muerte"] = {
174904,
},
["Anulación de facción del Coliseo"] = {
174906,
},
["Grilletes de Garrosh"] = {
174907,
},
["Ventaja de Vivianne: Portal: Ciudadela"] = {
174909,
},
["Mina de escoria inestable"] = {
174910,
},
["Invocar zampadores Espinácida"] = {
174912,
174929,
},
["Reliquias Grito de Guerra"] = {
174913,
},
["¡Ventaja!"] = {
174914,
238485,
239221,
239223,
239224,
239227,
377060,
377061,
377062,
},
["Orden de muerte: Wibson"] = {
174915,
},
["Restos de Grito de Guerra"] = {
174918,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Alliance Male"] = {
174919,
},
["Escrito draenei robado"] = {
174920,
},
["Restos de lobato"] = {
174922,
},
["Hueso nudoso"] = {
174924,
},
["Ventaja de Ishaal: Cuervo mensajero"] = {
174927,
},
["Impaling Throw Extra Missile"] = {
174933,
},
["Agua rejuvenecedora"] = {
174934,
},
["Cubierto de ácido"] = {
174935,
},
["Monzón de espinas"] = {
174936,
174937,
},
["Montón de barro"] = {
174942,
},
["Invocar restos de Grito de Guerra"] = {
174946,
},
["Potenciación vil"] = {
174947,
180785,
181831,
183207,
183783,
183784,
183900,
183903,
183906,
185300,
186675,
193744,
219336,
220095,
234069,
245642,
251467,
362994,
},
["Invocar restos de cachorro de lobo"] = {
174948,
},
["Invocar hueso nudoso"] = {
174949,
},
["Ritual rúnico"] = {
174950,
},
["Maldición de la Legión"] = {
174952,
181275,
181276,
183325,
},
["Invocación diabólica"] = {
174953,
},
["Rugido sacudetierra"] = {
174954,
199385,
199389,
218587,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["Ventaja de Leorajh: Hablavientos"] = {
174965,
},
["Unused"] = {
174966,
194092,
247820,
302140,
429884,
429886,
},
["Mensaje de ganador"] = {
174969,
},
["Nagrand: Escala de la Alianza"] = {
174970,
},
["Nagrand: Escala de la Horda"] = {
174972,
},
["Seguidor: Aknor Portacero"] = {
174973,
},
["Seguidor: Sacerdote de la garra Ishaal"] = {
174975,
},
["Tempestad inestable"] = {
174976,
174981,
},
["Ciudadela - Reiniciar raza de guardia"] = {
174977,
},
["Ilusión: Drenaje de sangre"] = {
174979,
217262,
},
["Capa de ácido resbaladizo"] = {
174980,
174982,
},
["Pega y pilla"] = {
174983,
},
["Seguidor: Leeroy Jenkins"] = {
174984,
},
["Espada de Tormmok"] = {
174985,
175019,
},
["Pensamientos fragmentados"] = {
174988,
},
["Embate de enjambre"] = {
174989,
},
["Seguidor: Guardia de la garra Kurekk"] = {
174991,
},
["Invocar aguijoneadores Colmefronda"] = {
174993,
},
["Aire cáustico"] = {
174994,
},
["Has fracasado"] = {
174995,
},
["Corriente purificadora"] = {
174996,
303125,
},
["Aliento zumbador"] = {
174997,
},
["Crecimiento sin control"] = {
175002,
175031,
175038,
},
["Arma encantada"] = {
175007,
201828,
201829,
},
["Lametónnn"] = {
175008,
},
["Lametón"] = {
175009,
282087,
290290,
},
["Seguidor: Delvar Puño de Hierro"] = {
175015,
176224,
},
["Seguidor: Leorajh"] = {
175017,
},
["Frasco de prueba"] = {
175021,
},
["Reclamando"] = {
175024,
274140,
276746,
276747,
303591,
412642,
1233250,
1294640,
},
["Seguidor: Ziri'ak"] = {
175025,
},
["Pulverizador asqueroso"] = {
175027,
},
["Invocación Arcana"] = {
175028,
175029,
},
["Hechizo de prueba legendario [INTERNAL ONLY]"] = {
175030,
},
["Modo asedio"] = {
175032,
},
["Avanzada Lanza de Guerra a Bastión Escudo de Tormenta"] = {
175042,
177801,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["Campeón del Coliseo"] = {
175059,
176747,
},
["Mamporro"] = {
175062,
253396,
446024,
449347,
},
["Picar fino"] = {
175064,
175066,
175067,
175068,
},
["¡A bailar!"] = {
175065,
311113,
311773,
413375,
417128,
},
["Tick"] = {
175069,
},
["Ilusión: Espíritu de jade"] = {
175070,
217266,
},
["Ilusión: Estigma de Escarcha"] = {
175071,
217448,
},
["Ilusión: Lengua de Fuego"] = {
175072,
217447,
},
["Ilusión: Viento furioso"] = {
175074,
217450,
},
["Mordisqueador goren"] = {
175075,
},
["Ilusión: Vida terrestre"] = {
175076,
217446,
},
["Ilusión: Muerdepiedras"] = {
175078,
217449,
},
["Sumersión de mordisqueador"] = {
175082,
},
["Ilusión: Aliviar"] = {
175085,
217264,
},
["Ilusión: Canto del río"] = {
175086,
},
["Babosa animada"] = {
175088,
175089,
175091,
175941,
175954,
175963,
},
["Update Resources on Apply"] = {
175090,
},
["Confalón de batalla de comandante"] = {
175092,
175095,
},
["Recompensa"] = {
175093,
175094,
361920,
384914,
384965,
385093,
395081,
397191,
461316,
},
["Piel de acero"] = {
175097,
},
["Sangre profanada"] = {
175098,
175101,
},
["Descarga de rocío"] = {
175099,
},
["Cohete enorme"] = {
175100,
175106,
182437,
},
["Explosivos personales"] = {
175109,
175114,
175137,
182438,
182443,
182453,
182699,
},
["Llevar saco"] = {
175121,
175394,
255711,
},
["Aliento de espíritu de fuego"] = {
175124,
},
["Montar en gronnito"] = {
175125,
},
["Coliseo no autorizado"] = {
175126,
},
["Start P2 (Damaged Floor)"] = {
175127,
},
["Nube de misiles"] = {
175128,
175130,
175131,
175133,
175134,
175138,
182439,
182440,
182454,
182455,
182456,
182457,
},
["Cieno explosivo"] = {
175129,
175140,
175141,
},
["Ira infecciosa"] = {
175142,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["Triturador afilado"] = {
175147,
175148,
175149,
175150,
},
["Mil colmillos"] = {
175151,
},
["Frenesí de Colmillero"] = {
175153,
},
["Vínculo de la manada"] = {
175154,
},
["Ready 2HL"] = {
175155,
},
["Pellizco doloroso"] = {
175156,
},
["Bastión Escudo de Tormenta a Avanzada Lanza de Guerra"] = {
175157,
177799,
},
["Outcasts Exalted Quest Launch"] = {
175159,
},
["Outcasts Exalted Quest Pusher"] = {
175160,
},
["Chorro de burbujas"] = {
175161,
},
["Explosión de piedra"] = {
175162,
394800,
},
["Ilusión: Llamas de Ragnaros"] = {
175165,
217451,
},
["¡Hora de comer!"] = {
175169,
175170,
175171,
175172,
333392,
342746,
},
["Campo de Vacío"] = {
175174,
175177,
175181,
175183,
1235726,
},
["Destrucción de los bancales"] = {
175178,
178300,
},
["Tierra ácida"] = {
175179,
},
["Desaparición de Maraad"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["Cae la oscuridad"] = {
175191,
175193,
1258608,
},
["Destruction of the Terraces - cancel scene"] = {
175198,
178295,
},
["Garrison - Standard Bearer - Horde - Summon Shieldman"] = {
175200,
},
["Garrison - Standard Bearer - Horde - Summon Shieldmaiden"] = {
175202,
},
["Festín salvaje"] = {
175215,
},
["Dagas envenenadas"] = {
175236,
175240,
277989,
277990,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["Saliva paralizadora"] = {
175241,
},
["Set Health (Random 65%-85%)"] = {
175248,
},
["Bajo presión"] = {
175256,
},
["Sumersión de goren desarrollado"] = {
175258,
},
["Laceración Arcana"] = {
175270,
},
["Forcecast Summon Fireweed Herb Protector - Ashran"] = {
175277,
},
["Forcecast Summon Frostweed Herb Protector - Ashran"] = {
175278,
},
["Arco de supresión"] = {
175279,
},
["Forcecast Summon Talador Orchid Herb Protector - Ashran"] = {
175280,
},
["Forcecast Summon Gorgond Flytrap Herb Protector - Ashran"] = {
175281,
},
["Forcecast Summon Starflower Herb Protector - Ashran"] = {
175282,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector - Ashran"] = {
175284,
},
["Llevando caja de contención de escoria"] = {
175285,
},
["Armadura del Vacío"] = {
175286,
},
["Sean Whitesea Conversation"] = {
175288,
},
["Arrojar caja de contención de escoria"] = {
175290,
},
["Explosión de escoria"] = {
175295,
203607,
203608,
},
["Cae la oscuridad: Fase personal de desaparición instantánea"] = {
175298,
},
["Aliento de cenizas"] = {
175302,
},
["La cara oculta de la luna: Fase personal de desaparición instantánea"] = {
175304,
},
["Lluvia de cenizas"] = {
175308,
175309,
},
["Tormenta azur"] = {
175317,
175318,
175334,
},
["Furia de Kromog"] = {
175329,
175330,
175331,
},
["Sonidos de cohete"] = {
175333,
},
["Azote de sangre"] = {
175335,
178820,
472216,
1214897,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["Huesos encantados"] = {
175359,
},
["Sonajero del terror"] = {
175360,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["Sanketsu"] = {
175364,
},
["Atracción de Nat"] = {
175369,
},
["Apaleador de cadáveres"] = {
175373,
},
["Bodyguard Visual"] = {
175374,
175375,
175376,
175380,
175382,
175383,
175384,
175385,
},
["Ready 1H"] = {
175387,
},
["Tarot del océano"] = {
175389,
},
["Tarot de la risa"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["Tarot salvaje"] = {
175392,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Clear Quest)"] = {
175393,
},
["En balcón B"] = {
175398,
},
["En balcón A"] = {
175399,
},
["Aplastador de la Horda de Hierro"] = {
175400,
175401,
},
["Aliento de lava remolineante"] = {
175407,
175408,
},
["Bendición de K'ure"] = {
175409,
},
["Poder incandescente"] = {
175410,
175411,
175412,
},
["Akatha Cosmetics"] = {
175413,
},
["DIG!!!"] = {
175415,
},
["Un disfraz ingenioso"] = {
175416,
175819,
},
["Vientos llameantes"] = {
175417,
175420,
175421,
175423,
175424,
},
["Sin aura de resurrección"] = {
175422,
},
["Bendición de K'ara"] = {
175431,
175432,
186708,
},
["Aumento recio"] = {
175439,
},
["Eliminar Sin aura de resurrección"] = {
175440,
},
["Agarre aplastante"] = {
175443,
175444,
175452,
204611,
204613,
204643,
204644,
204645,
204646,
204649,
204650,
204651,
204658,
258149,
258151,
258152,
},
["Bendición de D'ore"] = {
175446,
175448,
175449,
},
["Molehuesos"] = {
175453,
175454,
204892,
204903,
},
["Hiperaumento"] = {
175456,
},
["Aumento de enfoque"] = {
175457,
},
["¡Llamas a mí!"] = {
175458,
175459,
},
["Ayudante de esclavos"] = {
175460,
},
["Tajo sádico"] = {
175461,
},
["Flagelo azotador"] = {
175462,
},
["Frenesí sádico"] = {
175463,
},
["Acariciando"] = {
175466,
175469,
224326,
255537,
261363,
277560,
293081,
312368,
321337,
327075,
339596,
366763,
373227,
375502,
381914,
382575,
382727,
383177,
383712,
384569,
384984,
389154,
389957,
390584,
391472,
391971,
392904,
394200,
406024,
410732,
427686,
428973,
431876,
456849,
457673,
457698,
467800,
470334,
473259,
473314,
1213580,
1242794,
1259154,
1260584,
1263138,
1270728,
1276762,
1291365,
1292019,
1313809,
},
["Toxina potente"] = {
175467,
},
["Lluvia vil"] = {
175480,
175484,
218760,
218761,
218762,
238306,
238307,
238312,
238313,
240231,
240232,
},
["Quemadura de magma"] = {
175481,
407354,
407357,
464362,
},
["Controles de batalla"] = {
175482,
175485,
},
["Impacto de magma"] = {
175483,
},
["Destello vil"] = {
175487,
175488,
175489,
},
["Atacar a pálido"] = {
175491,
175505,
},
["Pálido cercano"] = {
175492,
175504,
},
["Magnarok Kill Credit"] = {
175493,
175580,
177658,
},
["Teleport to Coliseum Start"] = {
175494,
},
["Llama retorcida"] = {
175495,
175497,
175501,
175506,
},
["Cancelar auras inválidas"] = {
175496,
},
["Llamarada de la Legión"] = {
175507,
175512,
},
["Un recipiente digno: Abandonar"] = {
175508,
},
["Luz inspiradora"] = {
175509,
175511,
175516,
181197,
181198,
293726,
293727,
294216,
294219,
294371,
1248423,
},
["Carta de Hearthstone firmada"] = {
175513,
},
["Elige consumir objetivo"] = {
175514,
},
["Player On Balcony A"] = {
175515,
},
["Player On Balcony B"] = {
175518,
},
["La esencia de la llama"] = {
175519,
175600,
},
["Carga de múrloc"] = {
175520,
175521,
175523,
175524,
179088,
299814,
1287350,
},
["Portal: ciudadela"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["Alivio Arcano"] = {
175535,
302490,
},
["Primera vez en la ciudadela"] = {
175536,
},
["¡Agáchate!"] = {
175537,
175538,
175889,
175890,
},
["Comunión del Vacío"] = {
175539,
},
["Firaga Kill Credit"] = {
175541,
},
["Intervención divina"] = {
175552,
175553,
175893,
348505,
},
["Abrazo de Terokk"] = {
175560,
175561,
175921,
},
["Reavivando..."] = {
175568,
},
["¡Consumido!"] = {
175569,
175602,
},
["Lluvia de lanzas"] = {
175570,
175571,
175572,
175574,
184453,
184455,
184459,
1235596,
1235597,
1235611,
},
["Fame Jets Visual"] = {
175575,
},
["Toque del Vacío"] = {
175581,
252475,
286296,
310956,
310959,
310967,
1266856,
},
["Esencia de la llama soltada"] = {
175582,
},
["Llamarada viviente"] = {
175583,
175585,
},
["Soltar esencia de la llama"] = {
175584,
},
["Llamada del Vacío"] = {
175589,
201864,
201867,
251468,
251469,
261413,
271700,
276959,
278218,
293947,
293948,
293959,
293980,
293982,
306365,
307376,
403973,
403977,
1221391,
1221395,
1221396,
1228192,
1228325,
1234230,
1234236,
1234237,
1234238,
1237837,
1237868,
1237869,
1237875,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
1246134,
1246135,
1251405,
1251409,
1252408,
1252412,
1255462,
1255465,
1255470,
1256787,
1263866,
1263867,
1263868,
1270923,
},
["Quest Invis 18"] = {
175591,
},
["Potenciación de arkonita"] = {
175592,
},
["Suministros del Consejo: entereza"] = {
175595,
175669,
},
["Suministros del Consejo: velocidad"] = {
175596,
175667,
},
["Suministros del Consejo: renovación"] = {
175597,
175662,
},
["Salto devorador"] = {
175598,
},
["Garras corruptas"] = {
175601,
},
["Escoria atenazante"] = {
175603,
175605,
},
["Ascender a Aguja del Filo"] = {
175604,
},
["Recogiendo..."] = {
175606,
275279,
275280,
278722,
278723,
311733,
311734,
312965,
312966,
377887,
401199,
423485,
423490,
426798,
426801,
438781,
466771,
466794,
466800,
466804,
1295768,
1295784,
1295787,
},
["Frenesí oscuro"] = {
175607,
178586,
1303260,
1303261,
},
["Ascender a Karabor"] = {
175608,
},
["Desatar llama"] = {
175609,
175612,
175613,
},
["Tajo arterial"] = {
175611,
219182,
},
["Quemar posesiones"] = {
175615,
},
["Colmihielo"] = {
175617,
},
["Bofetada con tentáculo"] = {
175619,
245005,
},
["Valor del Consejo"] = {
175623,
},
["Heridas mortalmente graves"] = {
175624,
},
["Cabezazo ígneo"] = {
175626,
},
["Garra de los desterrados"] = {
175630,
},
["Calavera burlona"] = {
175632,
175639,
},
["Confalón de batalla inspirador"] = {
175637,
176252,
176300,
176303,
176313,
176315,
},
["Flecha Arcana"] = {
175641,
399033,
417699,
},
["Runa de desintegración"] = {
175648,
175654,
},
["Que el fuego te... ¿fusione?"] = {
175655,
},
["Escoriarok"] = {
175659,
},
["Llevar pergamino"] = {
175660,
213399,
341380,
},
["Eso fue totalmente innecesario"] = {
175661,
},
["Suministros del Consejo"] = {
175663,
},
["Preparar mena explosiva"] = {
175670,
},
["Saco vacío"] = {
175671,
},
["Lanzar mena explosiva"] = {
175672,
},
["Mena explosiva"] = {
175674,
},
["Enjambre de colaguijones"] = {
175676,
175677,
},
["Control de la naturaleza"] = {
175682,
},
["Rechazo feral"] = {
175684,
},
["Poder de detención"] = {
175686,
},
["Vacío del alma"] = {
175694,
175695,
175696,
175698,
},
["Técnica de anulación"] = {
175697,
},
["Draco esmeralda"] = {
175700,
},
["Explosión de asedio"] = {
175703,
175704,
175705,
175706,
175709,
},
["Invocar malandrín ardiente"] = {
175711,
},
["Invocar malandrín de fuego vil"] = {
175712,
},
["Invocar tramposo de Pirosombra"] = {
175713,
},
["Locura"] = {
175714,
175828,
175829,
175831,
201041,
255612,
305131,
305132,
305133,
305135,
305137,
305139,
311034,
312380,
324660,
391338,
1266768,
1269544,
},
["Birlar"] = {
175715,
182747,
},
["Birlado"] = {
175716,
175717,
175718,
},
["Mareas de sangre"] = {
175721,
175723,
175728,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Lobo Gélido"] = {
175725,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Protectora paladín"] = {
175733,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Guardaespaldas sablerón"] = {
175735,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["El Machacador"] = {
175737,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Rabioso Riecráneos"] = {
175739,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Gólem Sha'tari"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["Garras grandes, afiladas y repugnantes"] = {
175747,
},
["Aliento de escoria"] = {
175748,
175752,
196694,
207284,
226424,
},
["Prisión eólica"] = {
175749,
},
["Cristal llameante"] = {
175750,
},
["Tenacitas"] = {
175753,
},
["Viaje salvaje de Tenacitas"] = {
175754,
},
["Distribuir comida comprimida"] = {
175758,
175794,
},
["Sonido de tic-tac"] = {
175759,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["Ídolo arakkoa"] = {
175761,
},
["Notas de cartógrafo de Draenor"] = {
175764,
},
["Poder de los ogron"] = {
175766,
176029,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Alas de los desterrados"] = {
175771,
},
["Montón de rocas"] = {
175772,
176610,
},
["Esfera nutriente ultrarrefinada cosmética"] = {
175773,
},
["Gemas reveladas"] = {
175777,
175778,
},
["Cofre revelado"] = {
175782,
175783,
},
["Babosas de agro"] = {
175786,
},
["Embate colosal"] = {
175788,
175789,
175791,
175793,
225132,
232044,
268348,
450406,
450407,
468832,
},
["Poción de presteza draénica"] = {
175790,
175853,
},
["Liberar obrero arakkoa"] = {
175795,
},
["Superbien alimentado"] = {
175797,
},
["Moral"] = {
175802,
178197,
},
["Busto"] = {
175803,
},
["Ídolo"] = {
175805,
},
["Collar"] = {
175807,
},
["Alivio del Vacío"] = {
175809,
},
["Pisotón hambriento"] = {
175810,
},
["Poción de acción viva draénica"] = {
175817,
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["Ira pura"] = {
175821,
},
["Invocar martillo"] = {
175822,
},
["Invocar busto"] = {
175823,
},
["Invocar ídolo"] = {
175824,
},
["Invocar collar"] = {
175825,
},
["Carga hambrienta"] = {
175826,
175846,
354255,
354259,
465785,
465791,
},
["Energía apexis"] = {
175838,
175843,
},
["Caminar sobre el agua draénico"] = {
175841,
},
["Pesadillas ilusorias"] = {
175847,
},
["Invocar a Khaano en Corazón Muerto"] = {
175849,
},
["Invocar a Grulkor en Corazón Muerto"] = {
175852,
},
["Teletransporte de Mar'gok"] = {
175855,
},
["Lava batiente"] = {
175857,
175878,
175882,
175883,
175886,
},
["Reconquista Faronaar: impacto del tratado sobre conocimiento vil"] = {
175864,
},
["Poción de invisibilidad draénica"] = {
175865,
},
["Elixir de respiración acuática draénico"] = {
175866,
},
["Poción de ira pura"] = {
175868,
},
["Elixir de Caminar sobre el agua draénico"] = {
175869,
},
["Robasangre"] = {
175875,
175877,
},
["Secretos de la alquimia de Draenor"] = {
175880,
},
["Nova demoníaca"] = {
175881,
},
["Destruir trofeo"] = {
175884,
},
["Prendas flotantes"] = {
175885,
175908,
},
["Adquirir mapa del tesoro: Cresta Fuego Glacial"] = {
175887,
},
["Saltar al foso"] = {
175888,
},
["Adquirir mapa del tesoro: Valle Sombraluna"] = {
175894,
},
["Adquirir mapa del tesoro: Gorgrond"] = {
175895,
},
["Adquirir mapa del tesoro: Talador"] = {
175896,
},
["Adquirir mapa del tesoro: Cumbres de Arak"] = {
175897,
},
["Adquirir mapa del tesoro: Nagrand"] = {
175898,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["Asesino llameante"] = {
175905,
},
["Medidor de aburrimiento de Mar'gok"] = {
175907,
},
["Bomba psíquica"] = {
175909,
175927,
302429,
302431,
},
["Silbato del capitán"] = {
175914,
},
["Conversación de reunión secreta"] = {
175916,
},
["Carga trituradora"] = {
175917,
175918,
175919,
175923,
},
["Aliento de aniquilación"] = {
175922,
223204,
},
["Cometa vil"] = {
175928,
175929,
175930,
175933,
176044,
176045,
176046,
},
["Tendones distendidos"] = {
175934,
175935,
},
["Músculos tensos"] = {
175936,
175937,
},
["Gigagolpe"] = {
175953,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["Ping Summoner"] = {
175958,
},
["Colmillos venenosos"] = {
175960,
254281,
274590,
316915,
316917,
369417,
369419,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["Clear Quest"] = {
175965,
175966,
175967,
175968,
175970,
175971,
175972,
},
["Lluvia de escoria"] = {
175981,
175982,
},
["Rain of Slag Visual"] = {
175983,
175985,
},
["Convertir en demonio"] = {
175984,
},
["Invocar demonio convertido"] = {
175989,
},
["Cerveza grande del gran Grob"] = {
175990,
},
["Aullador de la Muerte"] = {
175992,
},
["Fuerza torpe"] = {
175993,
},
["Frostfire Finale Cinematic"] = {
175994,
175995,
175996,
176929,
},
["Estado de Tocado por el Vacío"] = {
175999,
},
["Parras salvajes"] = {
176001,
176004,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["Levantar pilares de fuego"] = {
176008,
329419,
},
["Cólera demoníaca"] = {
176009,
176932,
177888,
193439,
193440,
},
["Cultivar mandrágora indomable"] = {
176013,
176014,
},
["Libro sobre Renacer"] = {
176021,
},
["Enfadándose"] = {
176023,
176024,
241594,
},
["Espiral de lava"] = {
176025,
176027,
192571,
192631,
193353,
193354,
213212,
213216,
},
["Céfiro del Vacío"] = {
176030,
176036,
},
["Lengua de Fuego"] = {
176031,
176032,
176033,
176034,
176038,
176039,
194084,
295541,
295543,
},
["Golpe triple"] = {
176043,
413487,
413489,
466446,
466449,
466452,
466456,
},
["Café del minero"] = {
176049,
},
["Brebaje exquisito de Grob"] = {
176057,
},
["Secretos de sastrería de Draenor"] = {
176058,
},
["Manía desatada"] = {
176059,
},
["Pico de minero conservado"] = {
176061,
},
["Crédito de misión Dar a Ketya Rasgacero"] = {
176063,
},
["Esporas siniestras"] = {
176064,
},
["Ataque de fénix"] = {
176066,
176086,
282039,
282043,
284388,
284389,
284390,
284392,
284561,
287163,
},
["Atrás en el tiempo: Las Tierras Devastadas"] = {
176068,
},
["Vigía de la salud del jugador"] = {
176073,
},
["Seguidora: Forestal oscura Velonara"] = {
176075,
},
["Objetivo del mago de la torre"] = {
176076,
},
["Lanzar Destello de Luz"] = {
176077,
},
["Lanzar Imposición de manos"] = {
176078,
},
["Rompevoluntades"] = {
176079,
227670,
227672,
},
["Secretos de joyería de Draenor"] = {
176087,
},
["Secretos de peletería de Draenor"] = {
176089,
},
["Secretos de herrería de Draenor"] = {
176090,
},
["Llamas de fénix"] = {
176098,
194466,
224637,
257541,
257542,
420182,
420183,
450463,
450506,
1251907,
1251908,
},
["Seguidora: Hulda Hoja de las Sombras"] = {
176101,
},
["Fijar en Maladaar"] = {
176102,
176103,
},
["Instrucciones"] = {
176104,
},
["Misiles buscadores de no-rylaks"] = {
176105,
},
["Poción de agilidad draénica de camorrista"] = {
176107,
},
["Poción de intelecto draénica de camorrista"] = {
176108,
},
["Poción de fuerza draénica de camorrista"] = {
176109,
},
["Transformación: Genio"] = {
176110,
},
["Tónico sanador de camorrista"] = {
176114,
230038,
},
["Casco Terrorífico"] = {
176118,
},
["Arenas hirientes"] = {
176119,
176461,
177462,
},
["Aluvión de cuchillos"] = {
176120,
176122,
176135,
},
["Fuego volátil"] = {
176121,
176123,
230031,
},
["Disparo venenoso"] = {
176124,
},
["Actividad volcánica"] = {
176130,
176132,
176149,
},
["Pavo real del Vergel Eterno"] = {
176137,
},
["Compañero de centinela"] = {
176140,
},
["Escoria endurecida"] = {
176141,
},
["Asesinar elemental"] = {
176143,
},
["Expuesto"] = {
176145,
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
331989,
430199,
430240,
},
["Radiactividad volcánica"] = {
176146,
176150,
},
["Susurros de locura"] = {
176151,
385481,
},
["La fortuna favorece a los audaces"] = {
176153,
176154,
},
["Flag Players for Freebie Queue"] = {
176155,
},
["Introducción de Tanaan: cinemática final"] = {
176159,
},
["Transformación: Doubtfire"] = {
176161,
},
["Aura de objetivo de mago de la torre"] = {
176162,
},
["Campo congelante"] = {
176163,
176165,
176169,
},
["Runa ancestral"] = {
176164,
176216,
176229,
},
["Invocar clamavacío"] = {
176166,
1262523,
},
["Desaparición de clamavacío"] = {
176167,
},
["Aura de desaparición de clamavacío"] = {
176168,
},
["Tormenta de fuego de arrabio"] = {
176171,
176172,
176178,
176181,
176182,
176183,
},
["Doubtfire"] = {
176175,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["Espíritu heroico de Gamon"] = {
176179,
176197,
},
["Duplicar Molino"] = {
176180,
176196,
},
["Barril misterioso"] = {
176199,
176202,
176203,
176205,
176206,
176209,
176212,
},
["Misión completa Luchar/Matar/Saludar"] = {
176200,
},
["Invocar a Mok'e"] = {
176201,
},
["Vientos congelados"] = {
176207,
176215,
},
["Cargando rodillo"] = {
176210,
},
["Cargando carga"] = {
176211,
},
["Ice Shard Cosmetic Frozen Wind"] = {
176213,
},
["¡Poderoso!"] = {
176214,
},
["Patear cesta"] = {
176222,
},
["Un premio de consolación para el perdedor"] = {
176223,
},
["Bandera de premio de consolación"] = {
176226,
},
["Réplicas"] = {
176237,
176240,
178441,
194431,
194432,
375494,
},
["Set Gladiator Triggers"] = {
176239,
},
["Teletransporte a: Lanza de Guerra"] = {
176242,
},
["Teletransporte a: Escudo de Tormenta"] = {
176248,
},
["Puños de madera"] = {
176249,
},
["Recuperación rápida"] = {
176253,
391368,
457924,
},
["Vientos de Rasganorte"] = {
176267,
193977,
204088,
},
["Shadow Wraith Visual"] = {
176272,
},
["Vacío invasor"] = {
176277,
178801,
},
["Aguas revitalizadoras"] = {
176280,
444127,
1246664,
},
["Pluma de Aviana"] = {
176282,
176286,
},
["Disparo a la rodilla"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["¡Abrir puertas de Bombay!"] = {
176298,
},
["Géiseres en erupción"] = {
176305,
176307,
176308,
176311,
176317,
},
["Latigazo feral"] = {
176309,
},
["Señal de advertencia de Lilian"] = {
176310,
},
["Infiltrarse entre los Sargerei"] = {
176319,
},
["Escena de vídeo de la Batalla por Shattrath"] = {
176320,
176321,
176323,
176880,
},
["Llave de jaula ogra"] = {
176324,
},
["Pacto intemporal"] = {
176325,
},
["Crear cerveza Foggy Noggin"] = {
176348,
},
["Carga abrasadora"] = {
176359,
176360,
176386,
176387,
176389,
176391,
233098,
375431,
375436,
375439,
375447,
375449,
375455,
375465,
375486,
},
["Tiene un elixir Foggy Noggin"] = {
176372,
},
["Cerveza Foggy Noggin"] = {
176375,
},
["Cerveza Foggy Noggin (Consumir cerveza)"] = {
176376,
},
["Beber cerveza Foggy Noggin"] = {
176378,
},
["Cordero grasiento"] = {
176382,
176383,
176384,
},
["Crédito de objetivo de bonificación"] = {
176385,
176423,
176448,
176450,
},
["Segunda jarra"] = {
176390,
},
["Tienda refinada azul y dorada"] = {
176392,
},
["[DND]Mejorar anillo"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Hachas de Pirosombra"] = {
176395,
176396,
176400,
},
["Tienda refinada azul y morada"] = {
176397,
},
["Collera con pinchos"] = {
176398,
176428,
},
["Tienda refinada azul y verde"] = {
176399,
},
["Tienda de piel de hierro"] = {
176401,
},
["Tienda de desterrado"] = {
176402,
},
["Llavero"] = {
176403,
176406,
},
["Tienda de encantador"] = {
176404,
},
["Tienda de cuero salvaje"] = {
176405,
},
["Tienda de archimago"] = {
176408,
},
["Tienda de tosco"] = {
176409,
},
["Parras enredadoras"] = {
176410,
178118,
207908,
284458,
284476,
362183,
387038,
},
["Tienda robusta"] = {
176411,
},
["Tienda de cruzado"] = {
176412,
},
["Tienda de elfo de sangre"] = {
176413,
},
["Tienda de elfo noble"] = {
176414,
},
["Cobertizo de Tejemuerte"] = {
176415,
},
["Cabaña de retales"] = {
176416,
},
["Refugio de Elune"] = {
176417,
},
["Mando de Orgrimmar"] = {
176418,
},
["Tienda sencilla"] = {
176420,
},
["Tienda preocupantemente peluda"] = {
176421,
},
["Tienda ornamentada de la Alianza"] = {
176422,
},
["Tienda ornamentada de la Horda"] = {
176424,
},
["Cobertizo de doctor vudú"] = {
176425,
},
["Tienda de nómada con pinchos"] = {
176426,
},
["La famosa cera de Moroes"] = {
176438,
},
["Fin de los tiempos"] = {
176439,
},
["Pira de Pirosombra"] = {
176440,
176441,
176442,
176445,
176446,
176449,
},
["World - No Pants, no Belt, no shirt"] = {
176443,
},
["Aliento cáustico"] = {
176444,
176707,
298768,
298769,
},
["Garras rancias"] = {
176451,
176454,
},
["Clear Mage Bonus Objective Auras"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["Lanzar manzana"] = {
176457,
277339,
277938,
1284615,
},
["Un destello a tiempo"] = {
176459,
},
["Perseverancia insensata de Kyb"] = {
176460,
},
["Ondas en el tiempo"] = {
176464,
},
["Supernova Arcana"] = {
176465,
176642,
177569,
},
["Manipulación Arcana"] = {
176466,
},
["Últimos escalones - Abandonar"] = {
176477,
176478,
},
["Prisión solar"] = {
176479,
},
["Interactuar con mesa de bocetos"] = {
176480,
176723,
},
["Prueba diabólica: Abandonar"] = {
176481,
},
["Combinar"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176791,
176934,
1250167,
1250183,
1276358,
},
["Red con pinchos"] = {
176502,
},
["Pedido de mercader de Draenor"] = {
176513,
},
["Veneno en erupción"] = {
176515,
},
["Llamas de hechizo engendrado"] = {
176520,
},
["Desde las sombras"] = {
176523,
176524,
184918,
192428,
192431,
192432,
192434,
192439,
},
["Sombras crecientes"] = {
176525,
176533,
185314,
197551,
197578,
212267,
213395,
213397,
213411,
213576,
213583,
216870,
216871,
216872,
216873,
216875,
226312,
1271702,
},
["Asalto aplastante"] = {
176526,
176527,
176528,
278751,
278824,
278826,
},
["Formas de las Sombras"] = {
176529,
176530,
},
["Conseguir planes"] = {
176531,
},
["Planes de batalla Sargerei"] = {
176532,
},
["Forma sombría"] = {
176534,
176536,
176541,
},
["Abrir Códice"] = {
176535,
},
["Ojos del abismo"] = {
176537,
},
["Gaze Range Indicator"] = {
176539,
},
["Garras de las Sombras"] = {
176542,
183946,
183948,
183952,
260019,
307545,
310129,
314903,
314904,
315880,
315881,
321249,
337246,
373509,
374273,
},
["Garrison - Invasion - Assign Score Credit - Bronze"] = {
176550,
},
["Garrison - Invasion - Assign Score Credit - Silver"] = {
176551,
},
["Cadena con púas"] = {
176552,
178045,
178046,
},
["Garrison - Invasion - Assign Score Credit - Gold"] = {
176553,
},
["Engendro de orco macho (aparece)"] = {
176554,
176555,
},
["Precio a tu cabeza"] = {
176556,
176562,
176564,
},
["Vientos prestos"] = {
176559,
},
["Invocar prevención de emboscador de la Horda de Hierro"] = {
176561,
},
["Spawn Smoke (Spirit Lion)"] = {
176563,
},
["Seguidor: Molino"] = {
176571,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["Transition Visuals"] = {
176576,
176578,
176579,
176580,
176581,
176582,
176583,
176584,
},
["Guardián de la forja"] = {
176588,
},
["Toque de los naaru"] = {
176594,
180670,
},
["Tótem de furia de fuego"] = {
176595,
},
["Nova de combustión"] = {
176605,
176608,
},
["Ácido sulfúrico"] = {
176606,
},
["Fragmento de hierro"] = {
176607,
},
["Fragmento corroído"] = {
176609,
},
["Fumarola"] = {
176611,
176612,
176613,
176614,
},
["Nova santificada"] = {
176617,
176636,
176667,
1295033,
},
["Charco de ácido sulfúrico"] = {
176622,
176623,
},
["Golpe eviscerador"] = {
176628,
176631,
},
["Lanzallamas Roca Negra"] = {
176632,
176653,
176686,
177381,
177627,
177908,
},
["Brutalidad sin igual"] = {
176633,
},
["Desgarrador de carne"] = {
176634,
176635,
},
["Carga santificada"] = {
176637,
176638,
},
["Merodeando"] = {
176643,
176645,
176661,
358696,
},
["Consuelo de la forja"] = {
176644,
},
["Atracción abisal"] = {
176646,
176647,
176684,
},
["Empujar cadáver a la fase de secuela"] = {
176650,
176651,
},
["Depurar"] = {
176654,
176656,
176657,
176658,
176771,
176772,
176774,
176775,
318134,
344092,
},
["Invocar Furia de lava"] = {
176663,
176664,
},
["Calavera de diversión feliz"] = {
176665,
},
["Tótem de cosquillas"] = {
176668,
176669,
},
["Bola titánica"] = {
176674,
},
["Procedente del cielo"] = {
176675,
176677,
176680,
},
["Ojo demoníaco"] = {
176678,
},
["Escudo de los naaru"] = {
176679,
},
["Inhalación de alma"] = {
176681,
176699,
176700,
178485,
178489,
178602,
},
["Invocar a actor Leorajh"] = {
176682,
},
["Pisotón de poder"] = {
176683,
},
["Machaque divino"] = {
176689,
176694,
},
["Divino"] = {
176690,
},
["Cristal de defensa de Shattrath"] = {
176692,
},
["Sistema de defensa de Shattrath"] = {
176693,
176697,
},
["Trozos de hueso"] = {
176695,
},
["Tier 1 Kill Credit"] = {
176698,
},
["Cadena derecha"] = {
176703,
},
["Cadena izquierda"] = {
176705,
},
["Invoca un cristal de defensa de Shattrath"] = {
176706,
},
["Estrellas de hierro explosivas"] = {
176714,
},
["Gorgrond Finale"] = {
176740,
176741,
176743,
},
["Aura chirriante"] = {
176744,
},
["Torbellino negro"] = {
176750,
},
["Cristal"] = {
176751,
176752,
176754,
176757,
176769,
176770,
176861,
176862,
176863,
195987,
423967,
1243781,
1246077,
},
["El Filo Ardiente"] = {
176755,
},
["Rodador de \"troncos\" goren"] = {
176759,
},
["Estrella de hierro rodadora"] = {
176762,
},
["¡Impacto!"] = {
176763,
},
["Piedra del campeón"] = {
176764,
},
["¡Ráfaga volátil!"] = {
176765,
},
["Regreso arriesgado"] = {
176766,
},
["Campo de energía"] = {
176778,
230292,
245082,
},
["¡AVISO!"] = {
176781,
},
["Energía de la vida"] = {
176783,
177479,
178073,
},
["Campo de dolor"] = {
176784,
},
["Salvador de almas"] = {
176785,
176787,
},
["Portal: Ashran"] = {
176792,
},
["Energía de rejuvenecimiento"] = {
176793,
177480,
},
["Disparo flamígero"] = {
176796,
257144,
},
["Rebuscar comida"] = {
176797,
},
["Bendición de los espíritus"] = {
176798,
},
["Colisión ígnea"] = {
176800,
176803,
176804,
},
["Misión completa: 37318"] = {
176801,
},
["Aceptar misión: 37318"] = {
176808,
},
["Chinchar"] = {
176821,
},
["Memoria de los ancestros"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
178705,
},
["Yrel Conversation"] = {
176838,
178710,
},
["Sin martillo"] = {
176839,
},
["Cantidad de recompensa de las misiones de joyería"] = {
176844,
},
["Esporas"] = {
176847,
405648,
405649,
1294524,
},
["Rocío de esporas"] = {
176848,
333832,
},
["Embate maléfico"] = {
176851,
176852,
176854,
176855,
},
["Hiper"] = {
176853,
},
["Parras monstruosas"] = {
176856,
176857,
176858,
176860,
},
["Cólera celestial"] = {
176866,
176867,
176868,
176870,
176871,
421558,
1256894,
},
["Desafío impecable"] = {
176869,
},
["Reproducir quinta pista"] = {
176872,
},
["Terror tensor"] = {
176873,
},
["Visión de los cíclopes"] = {
176876,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
},
["Bum bum"] = {
176878,
},
["Sanación cáustica"] = {
176879,
},
["Emblema turbulento"] = {
176881,
},
["Cristal de enfoque turbulento"] = {
176882,
},
["Vial de toxinas turbulento"] = {
176883,
},
["Reliquia de mendacidad turbulenta"] = {
176884,
},
["Sello de desafío turbulento"] = {
176885,
},
["Centrar en Yrel"] = {
176886,
},
["Carta furiosa de la Fiesta de la Cerveza"] = {
176887,
},
["Tablero de Hearthstone"] = {
176888,
},
["Carta de Hearthstone dorada: lord Jaraxxus"] = {
176889,
},
["Mano ganadora"] = {
176890,
},
["Invocar pincho"] = {
176893,
},
["Diario de Farondis"] = {
176894,
177080,
},
["Bandera de la victoria de la Alianza"] = {
176895,
},
["Bandera de la victoria de la Horda"] = {
176896,
},
["Bandera de la victoria del Señor de la guerra"] = {
176897,
},
["Gnomobulación"] = {
176898,
},
["Estandarte del gladiador"] = {
176899,
176900,
},
["Estandarte del señor de la guerra"] = {
176901,
},
["Locura de Chispobang"] = {
176903,
},
["Objeto - Proc de ataques multigolpe [Locura de Chispobang]"] = {
176904,
},
["Bomba de purpurina superpegajosa"] = {
176905,
},
["Crédito de descontaminación"] = {
176908,
},
["Broche de Bajheric"] = {
176912,
},
["Objeto - Proc de ataques de fuerza [Broche de Bajheric]"] = {
176913,
},
["Hibisco espinoso de brote perpetuo"] = {
176914,
},
["Objeto - Proc de ataques de celeridad [Hibisco espinoso de brote perpetuo]"] = {
176915,
},
["Daga dentada"] = {
176916,
},
["Puzle perpetuo de Pajeet-Nov"] = {
176917,
},
["Objeto - Proc de ataques de agilidad [Puzle perpetuo de Pajeet-Nov]"] = {
176918,
},
["Señor de las bestias Darmac del Festival de Invierno"] = {
176919,
},
["Dominallamas Ka'graz del Festival de Invierno"] = {
176920,
},
["El Carnicero Feliz"] = {
176921,
},
["Comandante Tharbek del Festival de Invierno"] = {
176922,
},
["Ner'zhul del Festival de Invierno"] = {
176923,
},
["Oshir del Festival de Invierno"] = {
176924,
},
["Gug'rokk del Festival de Invierno"] = {
176925,
},
["Vinculadora de almas Nyami del Festival de Invierno"] = {
176926,
},
["Estatua de elekk de bronce"] = {
176928,
},
["Objeto - Proc de ataques de armadura [Estatua de elekk bronceada]"] = {
176930,
},
["Colmillo formidable"] = {
176935,
},
["Objeto - Proc de ataques multigolpe [Colmillo formidable]"] = {
176936,
},
["Reliquia de sangre formidable"] = {
176937,
},
["Objeto - Proc de ataques de celeridad [Reliquia de sangre formidable]"] = {
176938,
},
["Tarro de fatalidad formidable"] = {
176939,
},
["Objeto - Proc de ataques de maestría [Tarro de fatalidad formidable]"] = {
176940,
},
["Orbe de putrescencia formidable"] = {
176941,
},
["Objeto - Proc de ataques de maestría [Orbe de putrescencia formidable]"] = {
176942,
},
["Incensario de fe formidable"] = {
176943,
},
["Objeto - Proc de ataques de celeridad [Incensario de fe formidable]"] = {
176944,
},
["Delvar Puño de Hierro"] = {
176948,
},
["Rangari Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artificiero Romuul"] = {
176952,
},
["Vindicadora Onaala"] = {
176953,
},
["Artificiero Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Umbraluna"] = {
176956,
},
["Daleera Dienteluna"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Almirante Taylor"] = {
176960,
},
["Defensora Illona"] = {
176961,
},
["Albóndiga"] = {
176962,
231702,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Archimago Vargoth"] = {
176965,
},
["Filarca el Perenne"] = {
176966,
},
["Aknor Portacero"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Molino Tormenta de Maná"] = {
176971,
220213,
},
["Lantresor del Filo"] = {
176972,
},
["Oromelena"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Objeto - Proc de ataques de versatilidad [Fragmento de la montaña]"] = {
176976,
},
["Croman"] = {
176977,
},
["Champiñón viviente inmaculado"] = {
176978,
},
["Objeto - Proc de ataques multigolpe [Champiñón viviente inmaculado]"] = {
176979,
},
["Corazón de la Furia"] = {
176980,
},
["Objeto - Proc de ataques de celeridad [Corazón de la Furia]"] = {
176981,
},
["Ídolo de corazón de piedra"] = {
176982,
},
["Objeto - Proc de ataques de golpe crítico [Ídolo Corazón de Piedra]"] = {
176983,
},
["Medallón de déspota de Negrozón"] = {
176984,
},
["Kimzee Silbapellizco"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Objeto - Proc de ataques multigolpe [Medallón Déspota Corazón Negro]"] = {
176987,
},
["Sacerdote de la garra Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Regocibot 8000"] = {
176992,
},
["Vinculadora de almas Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Cuervo"] = {
176998,
235500,
235501,
235502,
235503,
239109,
239110,
292100,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Collejas"] = {
177002,
},
["Glirin"] = {
177003,
},
["Luchador de foso Vaandaam"] = {
177005,
},
["Espíritu de Xuk el Osudo"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Clérigo Maluuf"] = {
177008,
},
["Karg Furia Sangrienta"] = {
177009,
},
["Profesora Explotavil"] = {
177010,
},
["Buscalba Rukaryx"] = {
177011,
},
["Riehuesos"] = {
177012,
},
["Vindicadora Heluun"] = {
177013,
},
["Forestal oscura Velonara"] = {
177014,
},
["Hulda Hoja de las Sombras"] = {
177015,
},
["Magister Krelas"] = {
177017,
},
["Magistrix Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Maestra del acero Na'Shra"] = {
177021,
},
["Acechagronns Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Piel Parda"] = {
177027,
},
["Cazador de las Sombras Rala"] = {
177028,
},
["Kaz la Aulladora"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Alba Brillante"] = {
177031,
},
["Trofeo de espinazo de dragón carnoso"] = {
177035,
},
["Objeto - Proc de ataques de celeridad [Trofeo de espinazo de dragón carnoso]"] = {
177036,
},
["Monumento a Velen [INTERNAL ONLY]"] = {
177037,
},
["Destino equilibrado"] = {
177038,
},
["Objeto - Proc de ataques multigolpe [Destino equilibrado]"] = {
177039,
},
["Latido de Tectus"] = {
177040,
},
["Objeto - Proc de ataques de golpe crítico [Corazón palpitante de Tectus]"] = {
177041,
},
["Espíritus que gritan"] = {
177042,
},
["Secretos de encantamiento de Draenor"] = {
177043,
},
["Objeto - Proc de ataques de maestría [Espíritus que gritan]"] = {
177044,
},
["Secretos de inscripción de Draenor"] = {
177045,
},
["Alma aullante"] = {
177046,
},
["Objeto - Proc de ataques de golpe crítico [Alma aullante]"] = {
177047,
},
["Objeto - Proc de ataques de celeridad [Inestabilidad]"] = {
177052,
},
["Ojo contemplador"] = {
177053,
297314,
297316,
297811,
297843,
359625,
},
["Secretos de ingeniería de Draenor"] = {
177054,
},
["Objeto - Proc de ataques de armadura [Ojo contemplador]"] = {
177055,
},
["Horno de Fundición"] = {
177056,
},
["Objeto - Proc de ataques de maestría [Horno de Fundición]"] = {
177057,
},
["Esposas y familia [INTERNAL ONLY]"] = {
177058,
},
["Cruje cruje"] = {
177060,
},
["Objeto - Proc de ataques de espíritu [Cruje cruje]"] = {
177062,
},
["Objeto - Proc de ataques multigolpe [Escudo elemental]"] = {
177064,
},
["Tier 3 Kill Credit"] = {
177069,
},
["Detonando"] = {
177070,
189132,
189134,
189135,
189137,
247002,
247003,
266471,
285993,
286029,
},
["Tanaan Intro Finale Cinematic"] = {
177078,
177079,
},
["Escoria chorreante"] = {
177083,
},
["Objeto - Proc de multigolpe"] = {
177085,
177098,
},
["Desinfección"] = {
177086,
1284159,
},
["Vapor purificador"] = {
177087,
},
["Lanzamiento rápido de dagas"] = {
177094,
},
["Vigor del maestro de forja"] = {
177096,
},
["Golpes de martillo"] = {
177099,
},
["¡Se rompe!"] = {
177103,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["Aura de disparo puro"] = {
177112,
},
["Llamar bestia"] = {
177129,
177136,
178409,
261913,
261919,
},
["Pureza divina"] = {
177146,
},
["Salto de gladiador"] = {
177148,
177149,
177151,
},
["Grito retumbante"] = {
177150,
},
["Rapidez de devastador"] = {
177153,
177156,
177162,
},
["Remedio salvaje"] = {
177154,
},
["¡Patada MASIVA!"] = {
177157,
},
["Incandescencia del archimago"] = {
177159,
177160,
177161,
},
["Objeto - Proc de ataques Incandescencia del archimago"] = {
177163,
},
["Favor de Kor'lok"] = {
177164,
},
["Tuercehojas"] = {
177165,
177167,
177465,
177473,
177547,
178795,
178796,
178797,
178798,
},
["Objeto - Proc de ataques Incandescencia superior del archimago"] = {
177171,
},
["Incandescencia superior del archimago"] = {
177172,
177175,
177176,
},
["Pisotón del tiempo"] = {
177179,
},
["Lanzar Rompemundos"] = {
177183,
177184,
177186,
},
["Escupitajo de azufre"] = {
177185,
},
["Técnica de espada"] = {
177189,
},
["Morketh Aullaespada"] = {
177190,
},
["Miall"] = {
177191,
},
["Medallón del defensor Sha'tari"] = {
177192,
},
["Defensora Sha'tari"] = {
177193,
},
["Defensor Sha'tari"] = {
177194,
177195,
},
["Magma Elemental Spawn Cosmetic"] = {
177196,
178451,
},
["Bandera de provocación dirigida a la Alianza"] = {
177197,
},
["Bandera de provocación dirigida a la Horda"] = {
177198,
},
["Bandera de provocación dirigida al señor de la guerra"] = {
177199,
},
["Bandera de provocación de la Alianza"] = {
177200,
},
["Bandera de provocación de la Horda"] = {
177201,
},
["Bandera de provocación del señor de la guerra"] = {
177202,
},
["Marca del rebanacabezas"] = {
177203,
},
["Invocar murciélago de compañía"] = {
177204,
},
["Crear demoledor sobrecargado"] = {
177205,
},
["Senda del Vacío"] = {
177206,
},
["Camuflaje botani"] = {
177207,
},
["Crear máquina de asedio sobrecargada"] = {
177208,
},
["Senda de las llamas del Vacío"] = {
177211,
},
["Cría de quimera albina"] = {
177212,
},
["Camino de las llamas"] = {
177214,
201909,
210621,
},
["Cría de kaliri"] = {
177215,
},
["Vaca pigmea"] = {
177216,
},
["Sacudidor"] = {
177217,
},
["Talbuk joven"] = {
177218,
},
["Pezuñitas"] = {
177219,
},
["Luz de Nethaera"] = {
177220,
184978,
},
["Céfiro travieso"] = {
177221,
},
["Escarchín juguetón"] = {
177222,
},
["Angula golpe serpenteante"] = {
177223,
},
["Piedrafín risueño"] = {
177224,
},
["Llama sonriente"] = {
177225,
},
["Coleguita cardozarza"] = {
177226,
},
["Kaliri de fuego solar"] = {
177227,
},
["Escórpido Muertaguijón"] = {
177228,
},
["Coleóptero Valvarena"] = {
177229,
},
["Cachorro de yesca"] = {
177230,
},
["Golpenudillo artificial"] = {
177231,
},
["Argi"] = {
177232,
},
["Trompitas"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Pezuñarrisco joven"] = {
177235,
},
["Arañita Telaígnea"] = {
177236,
},
["Reptador de arena conchabrillo"] = {
177237,
},
["Dragón óseo"] = {
177238,
},
["Tintoso"] = {
177239,
},
["Pulpito"] = {
177240,
},
["Soro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Capitán Eminencia"] = {
177243,
},
["Escurridizo"] = {
177244,
447900,
1302083,
1302100,
1302280,
},
["Llamas del camino de las llamas"] = {
177245,
},
["Máquina de asedio sobrecargada"] = {
177246,
},
["Demoledor sobrecargado"] = {
177247,
},
["Puñetazo en el estómago"] = {
177248,
},
["Abandonar misión de gesta"] = {
177249,
},
["Zapatos de instrucción"] = {
177250,
},
["Crear silbato"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Ruedas de instrucción"] = {
177257,
},
["Cabeza de ogro gigantesca"] = {
177258,
},
["Ácido horrible"] = {
177260,
},
["Redirección mágica"] = {
177261,
},
["Cercenaalmas"] = {
177262,
206232,
206986,
208229,
208830,
211109,
220957,
221064,
221065,
227070,
227293,
227294,
},
["Tejiendo almas"] = {
177263,
},
["Agilidad arakkoa"] = {
177265,
},
["Puñalada mejorada"] = {
177266,
319949,
},
["Proclamación heroica"] = {
177267,
},
["Tiro real"] = {
177269,
},
["Vergel Eterno"] = {
177270,
},
["Rajamiembros"] = {
177271,
177577,
},
["Defensa titánica"] = {
177272,
},
["Arrojar daga"] = {
177273,
},
["Hidromachacador 10000"] = {
177275,
177276,
177277,
},
["Hechizo 1"] = {
177294,
},
["Hechizo 2"] = {
177295,
},
["Hechizo 3"] = {
177296,
},
["Reino del Vacío"] = {
177297,
244061,
244620,
},
["Hechizo 5"] = {
177298,
},
["Hechizo 6"] = {
177299,
},
["Hechizo 7"] = {
177300,
},
["Usar efigie"] = {
177301,
},
["Crear efigie"] = {
177302,
},
["Zumo de baya de las sombras"] = {
177304,
},
["Linterna del Vacío"] = {
177305,
},
["Aceptar misión"] = {
177308,
178185,
180505,
181058,
181059,
181060,
181061,
185746,
186701,
191185,
198604,
204814,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
262337,
387535,
},
["Cañón antialimañas"] = {
177309,
},
["Aura de diálogo ancestral"] = {
177313,
},
["AdE - Prueba - 60"] = {
177316,
},
["Temblor de cámara - Grande"] = {
177317,
201795,
209055,
},
["Niebla de cascada"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
177324,
177325,
177326,
177327,
},
["Misión completada: Asignador Ping"] = {
177329,
},
["Ojo de Shirrak"] = {
177342,
},
["Abandonando \"En alas de ébano\""] = {
177343,
},
["Botín de premio - JcJ - Escaramuza - Victoria"] = {
177346,
},
["Botín de premio - JcJ - Escaramuza - Derrota"] = {
177347,
},
["Invocar champiñón salvaje"] = {
177348,
177349,
},
["Eliminar ilusión"] = {
177355,
},
["Gatillo de verahierro"] = {
177363,
},
["Ánima Roca Negra"] = {
177364,
},
["Dessicus Spawn Visual"] = {
177372,
},
["Repair [DNT]"] = {
177373,
},
["Activate [DNT]"] = {
177382,
177383,
177384,
177385,
227105,
},
["Lower Crucible Ready [DNT]"] = {
177386,
177387,
},
["Blast Wave [DNT]"] = {
177388,
},
["Torment [DNT]"] = {
177389,
},
["Artefactos recogidos"] = {
177393,
},
["Loading [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["No Activation [DNT]"] = {
177408,
},
["Fire Pillar Yell 01"] = {
177411,
},
["Fire Pillar Yell 02"] = {
177412,
},
["Fire Pillar Yell 03"] = {
177413,
},
["Impale Yell"] = {
177414,
},
["Berserker Rush Yell"] = {
177415,
},
["_JKL Invisible test aura23"] = {
177418,
},
["Hechizo de objetivo Trampa congelante"] = {
177419,
},
["Forma de cuervo"] = {
177425,
187983,
229645,
},
["Ciudadela: Invocar Golpe de relámpagos, MUCHOS"] = {
177426,
},
["Caída de pluma"] = {
177430,
230477,
245071,
335675,
378153,
1235339,
1246024,
},
["Contained [DNT]"] = {
177434,
178719,
178720,
178721,
178722,
178723,
178724,
178725,
178726,
178727,
178728,
378388,
},
["Garrison - Remove Follower on Patrol"] = {
177435,
},
["Is Sitting"] = {
177436,
},
["Cúpula del arúspice"] = {
177437,
},
["Silbato de montura en prácticas: talbuk"] = {
177440,
},
["Silbato de montura en prácticas: uñagrieta"] = {
177441,
},
["Silbato de montura en prácticas: jabalí"] = {
177442,
},
["Silbato de montura en prácticas: bestia fluvial"] = {
177443,
},
["Silbato de montura en prácticas: elekk"] = {
177444,
},
["Silbato de montura en prácticas: lobo"] = {
177445,
},
["Invocar arenas del tiempo"] = {
177447,
177448,
177463,
177620,
},
["Learn Blueprints - Max Level Cheat Only"] = {
177449,
},
["Cancel Birchus"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["Amistoso con los elfos de Jardines Inundados"] = {
177456,
},
["Kill Credit 1"] = {
177457,
},
["Rito final"] = {
177459,
266207,
},
["Garrison - Attack - Summon Wounded Defender Kill Credit"] = {
177464,
},
["Kill Credit 2"] = {
177468,
},
["Kill Credit 3"] = {
177469,
},
["No despertar a un gigante dormido: Aura del guardián de Dhow el Dormilón - Correcto"] = {
177471,
},
["Sanador"] = {
177474,
230325,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["Suelo destrozado"] = {
177487,
},
["Tintura de mercurio de Gak"] = {
177488,
177821,
},
["Avatar of Terokk Visual"] = {
177490,
},
["Brebaje de jengibre de Jaluk"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["Aguardiente de Revoltoso"] = {
177495,
},
["Sidra para sorber Grom'kar"] = {
177496,
177836,
},
["Kill Credit: Use Banner"] = {
177498,
},
["Summon Qiana Moonshadow - Garrison Intro - Complete Delegating Draenor"] = {
177499,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Kargath Bladefist Bonus Loot"] = {
177503,
},
["Butcher Bonus Loot"] = {
177504,
},
["Tectus Bonus Loot"] = {
177505,
},
["Brackenspore Bonus Loot"] = {
177506,
},
["Twin Ogron Bonus Loot"] = {
177507,
},
["Ko'ragh Bonus Loot"] = {
177508,
},
["Imperator Mar'gok Bonus Loot"] = {
177509,
},
["Gruul Bonus Loot"] = {
177510,
},
["Oregorger Bonus Loot"] = {
177511,
},
["Blast Furnace Bonus Loot"] = {
177512,
},
["Hans'gar & Franzok Bonus Loot"] = {
177513,
},
["Flamebender Ka'graz Bonus Loot"] = {
177515,
},
["Kromog Bonus Loot"] = {
177516,
},
["Beastlord Darmac Bonus Loot"] = {
177517,
},
["Operator Thogar Bonus Loot"] = {
177518,
},
["The Iron Maidens Bonus Loot"] = {
177519,
},
["Blackhand Bonus Loot"] = {
177520,
},
["Kargath Bladefist Bonus"] = {
177521,
},
["Butcher Bonus"] = {
177522,
},
["Tectus Bonus"] = {
177523,
},
["Brackenspore Bonus"] = {
177524,
},
["Twin Ogron Bonus"] = {
177525,
},
["Ko'ragh Bonus"] = {
177526,
},
["Imperator Mar'gok Bonus"] = {
177528,
},
["Gruul Bonus"] = {
177529,
},
["Oregorger Bonus"] = {
177530,
},
["Blast Furnace Bonus"] = {
177531,
},
["Hans'gar & Franzok Bonus"] = {
177533,
},
["Flamebender Ka'graz Bonus"] = {
177534,
},
["Kromog Bonus"] = {
177535,
},
["Beastlord Darmac Bonus"] = {
177536,
},
["Operator Thogar Bonus"] = {
177537,
},
["The Iron Maidens Bonus"] = {
177538,
},
["Blackhand Bonus"] = {
177539,
},
["No despertar a un gigante dormido: invocar Dhow el Dormilón - Correcto"] = {
177540,
},
["Crear bestia de parra"] = {
177541,
177542,
},
["Pústulas Iyun"] = {
177543,
177544,
177545,
},
["Bálsamo de sanación"] = {
177563,
177564,
257397,
},
["Picadura ponzoñosa"] = {
177575,
313744,
1287032,
1287036,
},
["Toxina de sangre"] = {
177576,
},
["Comer Elekk"] = {
177580,
},
["Capturar espíritus resucitados"] = {
177583,
},
["Capturar espíritu resucitado"] = {
177584,
},
["Espíritus resucitados capturados"] = {
177585,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["Claridad repentina"] = {
177594,
},
["Salto \"con suerte\""] = {
177597,
},
["Invocar fragmento de hielo"] = {
177598,
177599,
},
["Carga de viento"] = {
177600,
177602,
192082,
260633,
260634,
},
["Invocar máquina voladora de bolsillo"] = {
177610,
177611,
},
["Entrega de moneda de la Horda 99 x100"] = {
177612,
},
["Arenas del tiempo inferiores"] = {
177619,
},
["Despawn Time Bombs"] = {
177624,
},
["Invocar lanzallamas"] = {
177628,
},
["Lanzallamas sobrecalentado"] = {
177635,
177636,
},
["Alfa"] = {
177646,
},
["Rejuvenecer"] = {
177647,
},
["Spell 8"] = {
177648,
},
["Spell 9"] = {
177649,
},
["Ráfaga nociva"] = {
177652,
},
["Musgo burbujeante"] = {
177653,
},
["Disfraz de guerrero Kor'kron"] = {
177655,
},
["Traje de soldado de a pie Kor'kron"] = {
177656,
177657,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["Poderío de gladiador"] = {
177666,
},
["Fumigación"] = {
177669,
},
["Fumigar"] = {
177670,
},
["Sumersión de gusano de roca"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["Mirror Image"] = {
177699,
185339,
},
["Alliance Charge"] = {
177701,
},
["Horde Charge"] = {
177702,
},
["Sanar árbol"] = {
177703,
},
["Searing Armor"] = {
177704,
},
["Garrison - Cosmetic - Human - Accessory"] = {
177706,
},
["Lord Blastington's Scope of Doom (DND)"] = {
177707,
},
["Mirror Scope (DND)"] = {
177708,
},
["Mina de escoria explosiva"] = {
177710,
177711,
177712,
177727,
177729,
177730,
177817,
},
["Rememoración A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["Canalización de Farondis"] = {
177720,
},
["No Broken Bones"] = {
177721,
},
["Aguas encantadas"] = {
177722,
298347,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["Rememoración B"] = {
177728,
},
["Agua perturbada"] = {
177731,
177732,
177733,
177734,
},
["Bandera de victoria"] = {
177739,
177759,
},
["Doug Test - Crash [INTERNAL ONLY]"] = {
177747,
},
["Durability Loss Reduction (Road of Glory)"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["Invocar a Farondis"] = {
177755,
177816,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Invocar naga"] = {
177764,
178006,
},
["Invocar múrloc"] = {
177765,
202718,
296391,
1292066,
1292068,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["Aura de guardián de Farondis/Idri"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Arena Sweeper"] = {
177776,
},
["Insignia de la Lanza de Vol'jin"] = {
177780,
},
["Insignia de la Vanguardia de Wrynn"] = {
177781,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Open Fur Shipment NPC L1"] = {
177787,
},
["Invocar semilla de mandrágora"] = {
177788,
},
["Rememoración C"] = {
177789,
},
["Rememoración D"] = {
177798,
},
["Arena Sweeper Impact"] = {
177802,
},
["Llama de caldera"] = {
177806,
},
["Open Fur Shipment NPC L2"] = {
177808,
},
["Open Leather Shipment NPC L2"] = {
177809,
},
["Open Meat Shipment NPC L2"] = {
177810,
},
["Open Leather Shipment NPC L1"] = {
177811,
},
["Open Meat Shipment NPC L1"] = {
177812,
},
["Invocar mole"] = {
177818,
},
["Envío de carne 1"] = {
177827,
},
["Envío de carne 2"] = {
177828,
},
["Envío de pelaje 1"] = {
177829,
},
["Aguardiente sin gas de Revoltoso"] = {
177830,
},
["Envío de pelaje 2"] = {
177831,
},
["Envío de cuero 1"] = {
177832,
},
["Envío de cuero 2"] = {
177833,
},
["Activate Esence Font (CustomSpell01: Start)"] = {
177834,
},
["Activate Esence Font (CustomSpell01: Stop)"] = {
177835,
},
["Garrison - Attack - Alliance Infiltrator"] = {
177842,
},
["Romper huevo"] = {
177853,
227306,
300137,
},
["Ascuas en el viento"] = {
177854,
177855,
177856,
177858,
177859,
177860,
},
["Comer frutos de cola de cardo"] = {
177857,
},
["Sangre sulfúrica"] = {
177866,
177873,
},
["El jefe Tripaballena es el que manda: invocar al jefe Tripaballena"] = {
177867,
},
["El jefe Tripaballena es el que manda: invocar a Cañotimón"] = {
177868,
},
["Ritual of Siphoning [DNT]"] = {
177870,
177871,
177872,
},
["The Iron Wolf: Despawn Phase AICast"] = {
177875,
},
["Flema de relámpago"] = {
177885,
},
["Aliento fulminante"] = {
177887,
177898,
},
["Enfrentarse al control"] = {
177889,
},
["Patada ascendente ardiente"] = {
177891,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["Abrir jaula ogra"] = {
177897,
},
["Eructar relámpagos"] = {
177901,
177902,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["Terreno fulminante"] = {
177904,
178601,
},
["Revestimiento tóxico"] = {
177905,
177906,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound (Music) - Alliance"] = {
177910,
},
["Crúor tóxico"] = {
177911,
},
["Power Down [DNT]"] = {
177913,
},
["Invocar a Pedrín"] = {
177914,
},
["Invocar a Pete Jr."] = {
177915,
},
["Invocar a Mini Peter"] = {
177916,
},
["Pilar de poder"] = {
177921,
177923,
177924,
447034,
447035,
447044,
447050,
447053,
447058,
447194,
},
["Liberar esclavos"] = {
177922,
222235,
},
["Chain Binds"] = {
177925,
},
["Invocar poste de esclavo"] = {
177926,
},
["Priest Chakra Yellow Spawn Spell Cosmetic"] = {
177927,
},
["Reponerse"] = {
177928,
314597,
1231411,
1231418,
1248165,
},
["Residuo sombrío"] = {
177929,
181205,
181208,
191453,
307343,
},
["Purgar con fuego"] = {
177930,
177933,
298991,
},
["Transmisor de misivas"] = {
177936,
},
["Cancel Slag Mine Aura"] = {
177937,
},
["VO Controller"] = {
177947,
},
["Empower [DNT]"] = {
177948,
177953,
177954,
177955,
},
["Abriendo la puerta oxidada de la cámara"] = {
177956,
},
["Empowered [DNT]"] = {
177957,
},
["Garrison - Attack - Ogron Intro Sound (Ogre Boss)"] = {
177961,
},
["Derrota flipante"] = {
177962,
177964,
177965,
},
["Superimage [DNT]"] = {
177963,
177966,
177967,
177971,
},
["Garrison - Attack - Void Intro Sound (Shadowmoon Boss)"] = {
177968,
},
["Alivio primigenio"] = {
177969,
},
["Garrison - Attack - Infernal Intro Sound (Shadow Council Boss)"] = {
177970,
},
["Learn Taxi: Everbloom Overlook"] = {
177973,
},
["Garrison - Attack - Gronn Intro Sound (Breakers Boss)"] = {
177974,
},
["Relic Spell Visual"] = {
177977,
},
["Garrison - Attack - Carrion Worm Intro Sound"] = {
177979,
},
["Ashran Taxi Stop 04"] = {
177980,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Rechazo de la puerta de la cámara"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["Electricidad de la puerta de la cámara"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound (Iron Horde Boss)"] = {
177988,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Forzar al grupo a iniciar conversación"] = {
177995,
},
["Ashran Taxi Stop 03"] = {
177997,
},
["Ashran Taxi Stop 02"] = {
177998,
},
["Ashran Taxi Stop 01"] = {
177999,
},
["Ashran Taxi Stop 00"] = {
178000,
},
["Ashran Taxi Stop 05"] = {
178001,
},
["Ashran Taxi Stop 06"] = {
178002,
},
["Depot Boss 1 Conversation 01"] = {
178004,
},
["Depot Boss 1 Conversation 02"] = {
178005,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Horde Male"] = {
178014,
},
["Forcecast Summon Razorfang"] = {
178016,
},
["Invocar colmillo tajante"] = {
178017,
},
["Evento: Consigue mena potenciada"] = {
178019,
},
["Evento: Espíritus resucitados"] = {
178020,
},
["Evento: Fuego ogro"] = {
178021,
},
["Evento: Carrera en El Estadium"] = {
178022,
},
["Sin ojos"] = {
178027,
},
["Rememoración D: ver a Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["Play Conversation"] = {
178049,
356905,
356907,
356961,
358851,
},
["Lanzar ancla"] = {
178065,
178067,
178068,
271979,
},
["Random Infection [DNT]"] = {
178066,
},
["Teletransporte a Cueva de esclavos"] = {
178078,
},
["Invocar a Athissa"] = {
178079,
},
["Ashran Zone Location 02"] = {
178084,
},
["Ashran Zone Location 00"] = {
178085,
},
["Ashran Zone Location 03"] = {
178086,
},
["Ashran Zone Location 04"] = {
178087,
},
["Ashran Zone Location 05"] = {
178088,
},
["Ashran Zone Location 06"] = {
178089,
},
["Comenzar modo desafío"] = {
178092,
},
["Pacificar en cadena"] = {
178096,
},
["Invocar naga A"] = {
178097,
},
["Invocar naga B"] = {
178098,
},
["Invocar naga C"] = {
178099,
},
["Matar naga"] = {
178105,
},
["No despertar a un gigante dormido: invocar Dhow el Dormilón - Error"] = {
178106,
},
["No despertar a un gigante dormido: aura del guardián de Dhow el Dormilón - Error"] = {
178108,
},
["Stat Negation Aura - Sub 10 - Strength/Intellect"] = {
178112,
},
["Stat Negation Aura - Sub 10 - Agility/Intellect"] = {
178113,
},
["Mascota de Severicio: invocar a Okuna Colmillo Largo"] = {
178117,
},
["Aprendizaje acelerado"] = {
178119,
},
["Fuga"] = {
178120,
178124,
178126,
178128,
463988,
1307374,
1307378,
1307380,
1307381,
},
["Poder acumulado"] = {
178122,
287071,
},
["El jefe Tripaballena es el que manda: invocar pirata Fuertemarea"] = {
178127,
},
["El jefe Tripaballena es el que manda: invocar marinero de Kul Tiras"] = {
178133,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["El jefe Tripaballena es el que manda: invocar marinera de Kul Tiras"] = {
178137,
},
["Agro de lobo"] = {
178138,
},
["El jefe Tripaballena es el que manda: invocar arponero vrykul"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancel Dummy Aura - See Closed Heart of Gorgorek"] = {
178143,
},
["El jefe Tripaballena es el que manda: invocar asediador Zandalari"] = {
178145,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["El jefe Tripaballena es el que manda: invocar artificiera de Bonvapor"] = {
178148,
},
["Abandon Quest Cleanup"] = {
178151,
178483,
178572,
179826,
},
["Botani Mutagen Cosmetic Channel"] = {
178171,
178172,
},
["Ilusión: Mariposas"] = {
178174,
},
["Comer cangrejo"] = {
178181,
},
["Ráfaga de experiencia"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227195,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1217705,
1303631,
},
["Corazón hueco de la montaña"] = {
178191,
},
["Bulbo detonante"] = {
178192,
},
["Reducción de daño de Tectus media"] = {
178193,
},
["Reducción de daño de Mota de Tectus"] = {
178194,
},
["Crear envío: Armería"] = {
178195,
178196,
},
["Reset Morale [DNT]"] = {
178199,
},
["Ghost-Talon Owl Cosmetics"] = {
178200,
},
["Check Skettis Ruins Still Active [DNT]"] = {
178203,
},
["Tambores de furia"] = {
178207,
178208,
},
["Pechera de hierro"] = {
178209,
178217,
178225,
178227,
},
["Piernas de hierro"] = {
178210,
178218,
178221,
178228,
},
["Guantes de hierro"] = {
178211,
178219,
178222,
178229,
},
["Yelmo de hierro"] = {
178212,
178216,
178224,
178226,
},
["Sobrehombros de hierro"] = {
178213,
178220,
178223,
178230,
},
["Smart Alpha Fade Out (3 sec)"] = {
178233,
},
["Smart Alpha Fade Out"] = {
178234,
178235,
},
["Hacha de acero forjado"] = {
178243,
},
["Entrada de las Tierras Sombrías"] = {
178244,
},
["Égida de acero forjado"] = {
178245,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["Tarot embrujado"] = {
178248,
},
["Tarot embrujado superior"] = {
178249,
},
["Mezcla de espíritus"] = {
178251,
178252,
178253,
178254,
},
["Carrera de pánico"] = {
178256,
},
["Colisión de piedras rituales"] = {
178257,
178258,
},
["Ball and Chain [DNT]"] = {
178263,
},
["Primer asalto, ¡a luchar!: hechizo para que Severicio suba al vehículo"] = {
178267,
},
["Primer asalto, ¡a luchar!: invocar a Severicio"] = {
178268,
},
["Vincular al manitas mayor Mekkatorque"] = {
178270,
},
["Primer asalto, ¡a luchar!: hechizo para que Severicio salga del vehículo"] = {
178272,
},
["¡Mrgrgrgrgrll!"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["Invocar a Parjesh"] = {
178278,
},
["Vincular al vindicador Aldar"] = {
178280,
},
["Sálvate tú: invocar vehículo de Farondis"] = {
178283,
},
["Explicación de Farondis"] = {
178284,
},
["Sálvate tú: teletransporte, punto de inicio"] = {
178285,
},
["Vincular al sacerdote de las Sombras Sarvis"] = {
178287,
},
["Sálvate tú: invocar doble"] = {
178288,
},
["Vincular a Yunquemar"] = {
178289,
},
["Martillo de Yrel"] = {
178290,
},
["Seguidora: Abuela Geyah"] = {
178303,
},
["Seguidor: Kal'gor el Honorable"] = {
178304,
},
["Ilusión: Tiranía gloriosa"] = {
178308,
217454,
},
["Ilusión: Victoria primigenia"] = {
178309,
217455,
},
["Energize Glowy Orbs [DNT]"] = {
178321,
178330,
},
["Energize Glowy Orbs - Trigger [DNT]"] = {
178322,
178331,
},
["Energize Glowy Orbs - Cover [DNT]"] = {
178324,
},
["Cosmetic: Cancel Dummy Aura - See Thrall Static 002"] = {
178325,
},
["Escolta completada"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["Rescatando a marinero"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["Pedrusco machacador"] = {
178337,
222378,
222397,
222417,
1306192,
},
["Summon Taxi"] = {
178339,
265029,
},
["Desaparición de Haratha"] = {
178340,
},
["Garrison Combat Throttle"] = {
178343,
},
["Maraad Escort Range Check"] = {
178344,
},
["Sálvate tú: invocar a Athissa A"] = {
178347,
},
["Sálvate tú: invocar a Parjesh A"] = {
178348,
},
["Sálvate tú: invocar a Athissa B"] = {
178349,
},
["Sálvate tú: invocar a Parjesh B"] = {
178350,
},
["Sálvate tú: invocar a Parjesh C"] = {
178356,
},
["Fangraal"] = {
178358,
},
["Kronus"] = {
178359,
},
["Capitán de la Alianza"] = {
178360,
},
["Capitán de la Horda"] = {
178361,
},
["Gladiadores Lanza de Guerra"] = {
178362,
},
["Gladiadores Escudo de Tormenta"] = {
178363,
},
["Reward"] = {
178365,
178366,
369830,
},
["Intro Event Backup"] = {
178370,
},
["Cannon Launch Cover Spell"] = {
178374,
178375,
178376,
},
["Kor'lok, el Rey Ogro"] = {
178380,
303877,
},
["Latido"] = {
178384,
260817,
271708,
},
["Teletransportar a Torre de Khadgar"] = {
178386,
},
["Ojo del archimago"] = {
178387,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["Un paseo más bien largo: invocar a Aldryth"] = {
178392,
},
["Agonizar"] = {
178393,
328593,
},
["Stoke Fire [DNT]"] = {
178396,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Caldo de asado de yak templado"] = {
178398,
},
["Stoke Fire B [DNT]"] = {
178399,
},
["The Avatar of Terokk: Trigger Despawn Phase"] = {
178401,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["Caída de pluma de Paseo temporal"] = {
178404,
},
["Invocar a la Camarera"] = {
178422,
286577,
},
["Invasion Cooldown"] = {
178438,
},
["Agujero goren"] = {
178443,
},
["Crear mejora de armadura"] = {
178444,
212000,
240860,
},
["Crear mejora de arma"] = {
178445,
},
["Colapso de agujero goren"] = {
178446,
},
["Invocar rodador lomácido"] = {
178449,
},
["Announcer Commentary 01"] = {
178455,
},
["Announcer Commentary 02"] = {
178457,
},
["Announcer Commentary Roar 01"] = {
178460,
},
["Haz psiónico"] = {
178461,
},
["Announcer Commentary Roar 02"] = {
178462,
},
["Announcer Commentary Roar 03"] = {
178463,
},
["Announcer Commentary Roar 04"] = {
178464,
},
["Announcer Commentary Death 01"] = {
178465,
},
["Announcer Commentary Death 02"] = {
178466,
},
["Announcer Commentary Death 03"] = {
178467,
},
["Energía abisal"] = {
178468,
224153,
224154,
224155,
344349,
},
["Pale Ritual [DNT]"] = {
178469,
},
["Activate Pale Ritual [DNT]"] = {
178470,
},
["Mejorar seguidor"] = {
178473,
},
["Solo Pale Ritual [DNT]"] = {
178474,
},
["Condumio de luchador"] = {
178475,
193399,
201514,
201541,
201561,
},
["Iron Star Pack"] = {
178477,
},
["Barril con grifo"] = {
178478,
},
["Cerrar portal"] = {
178481,
178482,
186272,
233382,
233383,
236505,
240522,
295931,
350941,
},
["Decreto de superioridad"] = {
178487,
178488,
},
["Bronze Award"] = {
178490,
},
["Silver Award"] = {
178491,
},
["Gold Award"] = {
178492,
182787,
},
["Tinta de guerra"] = {
178497,
},
["The Future of the Rockpool: Quest Launch Reverse Cast"] = {
178498,
},
["Levantar a esqueleto"] = {
178499,
288215,
},
["Socrethar Transform Cosmetic"] = {
178500,
},
["Fight Failed"] = {
178501,
},
["Ping Self on Player Damage"] = {
178502,
},
["Abandon Outside: Instantly Despawn Personal Phase"] = {
178511,
},
["Aullido de las Sombras"] = {
178526,
},
["Runa del Vacío"] = {
178527,
178528,
434640,
},
["Runa de invalidación"] = {
178529,
},
["Teletransporte de runas"] = {
178530,
},
["Alliance Reward"] = {
178531,
},
["Horde Reward"] = {
178533,
},
["Portales de brujos"] = {
178534,
178535,
},
["Jinetes de lobos"] = {
178536,
},
["Jinetes caballero"] = {
178537,
},
["Portal de mago"] = {
178538,
178539,
356697,
},
["Prisión del rey"] = {
178540,
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["Guía: Puntería"] = {
178545,
178549,
},
["Coger mortero draénico"] = {
178550,
},
["Bomba real"] = {
178551,
},
["Mecha larga"] = {
178554,
},
["Bomba volátil"] = {
178557,
271045,
271047,
271048,
271049,
271050,
},
["Detonación volátil"] = {
178558,
310288,
351694,
367903,
389627,
1225306,
},
["Rune of Nullification Base Visual"] = {
178559,
},
["Finale"] = {
178560,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["Eject Passenger 5 & Dispell"] = {
178566,
},
["Despedazador de grilletes"] = {
178567,
},
["Force Beam [DNT]"] = {
178570,
},
["Shadows Awaken Music"] = {
178571,
},
["Detect Nearby Player"] = {
178573,
},
["Corpse [DNT]"] = {
178574,
},
["Llave de las ofrendas de Espiral de Odio"] = {
178575,
},
["Bombardeo helado"] = {
178579,
178580,
178581,
178585,
},
["Invocar armamento Arcano"] = {
178582,
},
["Primal Fury: Abandon"] = {
178587,
},
["Kill Credit \"For the Alliance\""] = {
178588,
},
["Ignore Combat 15s"] = {
178589,
},
["Retirada Arcana"] = {
178590,
178591,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["Objetivo de un asesino"] = {
178593,
},
["Aura debilitadora"] = {
178594,
178596,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["Bombardeo atronador"] = {
178597,
178598,
178599,
178600,
},
["Conceder logro"] = {
178605,
},
["Garrison Follower Invis"] = {
178606,
},
["Throw Chakram [DNT]"] = {
178612,
},
["Twister [DNT]"] = {
178617,
},
["Conjure Sun Orb [DNT]"] = {
178618,
},
["Charged [DNT]"] = {
178619,
},
["Charge [DNT]"] = {
178620,
},
["Beat Low-Born [DNT]"] = {
178635,
},
["Herido 35%"] = {
178638,
},
["Herido 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["Volver a la realidad"] = {
178648,
296300,
},
["Reagruparse"] = {
178649,
},
["Cristal de congelación encantado"] = {
178651,
178652,
},
["Cristal de reabastecimiento encantado"] = {
178653,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [ ONLY]"] = {
178659,
},
["Vial de presteza duradero"] = {
178660,
},
["V.O. Aura Controller"] = {
178662,
186812,
},
["Lava Slashes Reverse Cast"] = {
178674,
},
["Garrison - Walla Generator - Town Hall"] = {
178675,
},
["Speed [DNT]"] = {
178681,
},
["Con un cajón (orco)"] = {
178683,
},
["Seguidor herido"] = {
178684,
},
["La Guadaña de Almas: aceptar misión - Invocar a Allari la Devoraalmas"] = {
178711,
},
["Invocar naga (cubierta)"] = {
178714,
},
["Error If Too Many Players"] = {
178715,
},
["Teron'gor Intro"] = {
178749,
178880,
},
["La Guadaña de Almas: Mantener invocación de Allari la Devoraalmas"] = {
178750,
},
["Almas demoníacas: Transformación de gema de alma"] = {
178752,
},
["Almas demoníacas: Misil de alma"] = {
178753,
},
["Toxina de salmuera marina"] = {
178755,
181390,
196059,
303439,
},
["Sálvate tú: arrastrar aura"] = {
178757,
},
["Sálvate tú: cuerda A"] = {
178758,
},
["Sálvate tú: invocar a jugador A"] = {
178759,
},
["Sálvate tú: cuerda B"] = {
178760,
},
["Sálvate tú: invocar a jugador B"] = {
178761,
},
["Alma atrapada"] = {
178763,
1251112,
1251140,
1251291,
1251335,
},
["Teletransporte cambiante"] = {
178769,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Runas de poder"] = {
178777,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
178778,
},
["Velo de la muerte"] = {
178780,
178781,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Marinera de La Represalia de la Reina: comida abandonada. Trozos de carne"] = {
178785,
},
["Gema de alma"] = {
178787,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Reglas JcJ activadas para muñeco de entrenamiento"] = {
178806,
228695,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["Energize [DNT]"] = {
178844,
202143,
205272,
247143,
347779,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Drov Bonus"] = {
178847,
},
["Drov Bonus Loot"] = {
178848,
},
["Tarlna Bonus"] = {
178849,
},
["Tarlna Bonus Loot"] = {
178850,
},
["Rukhmar Bonus"] = {
178851,
},
["Rukhmar Bonus Loot"] = {
178852,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Faronaar: invocar a Kor'vas Sangrespina"] = {
178860,
},
["Maiden Abandon Cannon"] = {
178861,
},
["RBG Win Loot Roll"] = {
178867,
},
["Invocar naga D"] = {
178884,
},
["Reactiva los resguardos: resguardo reactivado"] = {
178889,
},
["Purgar cognitor amorfo"] = {
178900,
178905,
},
["Resguardo del carcelero"] = {
178902,
},
["Pañuelo con estilo"] = {
178906,
},
["Potenciador de moral: Okeya Makeya lanza una botella"] = {
178908,
},
["Esporas dañinas"] = {
178918,
},
["Enjambre de cognitores amorfos"] = {
178921,
},
["Revelaciones oscuras: invocar montura Stellagosa"] = {
178923,
188358,
},
["Maquinaciones viles: invocar cazador de demonios - Elfa de sangre"] = {
178934,
},
["Encoger vehículo"] = {
178935,
},
["Túneles"] = {
178936,
},
["Hace diez mil años: reproducir escena - El Consejo de Val'sharah"] = {
178938,
},
["La Guadaña de Almas: Haz de guadaña"] = {
178939,
},
["Almas destrozadas"] = {
178940,
204254,
209651,
209687,
209693,
209788,
219760,
219767,
221461,
226258,
226259,
226263,
226264,
226370,
228533,
228534,
228535,
228536,
228537,
237867,
237868,
237869,
328950,
328951,
328954,
328956,
1238732,
1238733,
1238734,
1270641,
},
["Arrastre fúngico"] = {
178953,
178954,
178955,
178996,
179067,
},
["Tiene champiñones"] = {
178958,
},
["Salvar a Stellagosa: invocar a Stellagosa"] = {
178960,
},
["Invocar a Idri"] = {
178969,
},
["Almas demoníacas: marca de gema de alma"] = {
178974,
},
["Rastreador de pañuelo con estilo"] = {
178975,
},
["Parloteo escuchado"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
354239,
355216,
1256079,
1281986,
},
["Golpe de inundación"] = {
178988,
273394,
},
["Larry Test Summon"] = {
178989,
},
["Larry Test Maintain"] = {
178990,
},
["Larry Test Abandon"] = {
178991,
},
["Portal de huida"] = {
178997,
406141,
1244962,
},
["Gigante glotón"] = {
178998,
},
["Mole de las Sombras"] = {
178999,
},
["Invocar barril de pañuelos"] = {
179001,
},
["Resguardo radiante"] = {
179005,
179015,
},
["Lanza de marea"] = {
179016,
179017,
179020,
179042,
},
["Baba"] = {
179021,
259849,
299326,
304767,
333740,
},
["El destino de Nar'thalas: reproducir escena - Rememoración"] = {
179022,
},
["Pez globo"] = {
179023,
179040,
179041,
218504,
218529,
220153,
299329,
299330,
299342,
301809,
},
["Fusión mental"] = {
179052,
231114,
232200,
1266566,
},
["Marcha de los múrlocs"] = {
179062,
179063,
179064,
179066,
232451,
232453,
232455,
299362,
299363,
299365,
299366,
},
["Montón de armas"] = {
179071,
281937,
},
["Subyugada por Oublion"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["Representante de los Jardines Inundados"] = {
179083,
},
["Carga de serpiente"] = {
179089,
},
["Invocar a las tormentas"] = {
179090,
},
["Runa de prontitud"] = {
179092,
179093,
388334,
388335,
},
["Garrison - Construct - Summon"] = {
179106,
},
["Item - LFR T17 Cloth DPS 4P Bonus"] = {
179107,
},
["Item - LFR T17 Cloth DPS 2P Bonus"] = {
179108,
},
["Item - LFR T17 Cloth Healer 2P Bonus"] = {
179110,
},
["Item - LFR T17 Cloth Healer 4P Bonus"] = {
179111,
},
["Ola de Luz"] = {
179112,
179113,
283587,
283590,
283598,
283617,
283619,
284530,
},
["Item - LFR T17 Leather Melee DPS 2P Bonus"] = {
179114,
},
["Item - LFR T17 Leather Melee DPS 4P Bonus"] = {
179115,
},
["Item - LFR T17 Leather Caster DPS 2P Bonus"] = {
179117,
},
["Item - LFR T17 Leather Caster DPS 4P Bonus"] = {
179118,
},
["Item - LFR T17 Leather Healer 2P Bonus"] = {
179121,
},
["Item - LFR T17 Leather Healer 4P Bonus"] = {
179122,
},
["Item - LFR T17 Leather Tank 2P Bonus"] = {
179127,
},
["Item - LFR T17 Leather Tank 4P Bonus"] = {
179128,
},
["Reflejos de adepto"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["Pinchos convergentes"] = {
179132,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["Orbe eléctrico"] = {
179135,
179136,
1289165,
1289169,
1289177,
},
["Item - LFR T17 Mail Healer 2P Bonus"] = {
179137,
},
["Item - LFR T17 Mail Healer 4P Bonus"] = {
179138,
},
["Item - LFR T17 Plate Melee 2P Bonus"] = {
179139,
},
["Item - LFR T17 Plate Melee 4P Bonus"] = {
179140,
},
["Item - LFR T17 Plate Tank 2P Bonus"] = {
179142,
},
["Item - LFR T17 Plate Tank 4P Bonus"] = {
179143,
},
["Muro de acero"] = {
179144,
203261,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["Haz de Luz"] = {
179147,
179171,
334360,
},
["Dibujo de runas 101: runa A"] = {
179151,
},
["Dibujo de runas 101: runa B"] = {
179152,
},
["Dibujo de runas 101: runa C"] = {
179153,
},
["Erupción de Fuego"] = {
179154,
413060,
},
["Erupción de Escarcha"] = {
179156,
377608,
},
["La presentación lo es todo: misión completada - Invocar al magister Garuhod"] = {
179162,
},
["Orbe de llama condensada"] = {
179168,
179175,
},
["Capaz de saltar: misión completada"] = {
179173,
},
["Disparo de varita"] = {
179174,
179178,
},
["Award Honor - PvP - Battleground - Winner"] = {
179176,
},
["Award Honor - PvP - Battleground - Loser"] = {
179177,
},
["Perder sombrero"] = {
179179,
},
["Sin sombrero"] = {
179180,
},
["La Guadaña de Almas: cancelar aura \"En la gema de alma\""] = {
179182,
},
["En la gema de alma"] = {
179183,
},
["Despojando"] = {
179185,
181399,
203719,
345071,
408738,
410251,
439757,
449121,
452956,
452957,
452958,
452959,
452960,
452961,
452962,
454516,
454517,
454518,
465774,
1218106,
1282123,
},
["Togas de la Academia de Nar'thalas"] = {
179186,
},
["Sombrero de la Academia de Nar'thalas"] = {
179187,
},
["Varita de la Academia de Nar'thalas"] = {
179188,
},
["Libro de la Academia de Nar'thalas"] = {
179189,
},
["Disfraz de la Academia de Nar'thalas"] = {
179190,
},
["Cambio de asiento de Farondis"] = {
179195,
},
["\"Nitrocombustible\" de Silbapellizco"] = {
179198,
179201,
},
["Vestirse con clase: misión completada"] = {
179203,
},
["Piloto 1 detectado"] = {
179208,
},
["Piloto 2 detectado"] = {
179209,
},
["Hélice izquierda"] = {
179210,
},
["Hélice derecha"] = {
179211,
},
["Boss Emote 1"] = {
179212,
},
["Meca-jarly con conductor"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["Desintegración fantasmal"] = {
179218,
},
["Bomba vil fantasmal"] = {
179219,
181822,
},
["Presagios ominosos: rayo de luna del Ojo que todo lo ve"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["Gujas giratorias"] = {
179225,
},
["Spellbar - Powermonger, Pedestrian, Basic"] = {
179231,
},
["Boss Emote 3"] = {
179232,
},
["Boss Emote 4"] = {
179233,
},
["Boss Emote 5"] = {
179234,
},
["Boss Emote 6"] = {
179235,
},
["Boss Emote 7"] = {
179236,
},
["Boss Emote 8"] = {
179237,
},
["Boss Emote 9"] = {
179238,
},
["Boss Emote 10"] = {
179239,
},
["Boss Emote 11"] = {
179240,
},
["Escafandra acuática"] = {
179241,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["Invocar chófer"] = {
179244,
179245,
179247,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Spellbar - Rocketeer, Mount, Basic"] = {
179248,
},
["Caminante de fuego"] = {
179249,
179261,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["Donapoder"] = {
179251,
},
["Spellbar - Powermonger, Pedestrian, Advanced"] = {
179253,
},
["Spellbar - Rocketeer, Pedestrian, Advanced"] = {
179254,
},
["Spellbar - Wanderluster, Pedestrian, Advanced"] = {
179255,
},
["Andariego"] = {
179256,
},
["Powerup Visual - Pitstop - Wanderluster Basic"] = {
179270,
},
["Powerup Visual - Pitstop - Wanderluster Advanced"] = {
179271,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Standard"] = {
179272,
},
["Powerup Visual - Pitstop - Wanderluster, Mount Advanced"] = {
179273,
},
["Powerup Visual - Pitstop - Powermonger Standard"] = {
179274,
},
["Powerup Visual - Pitstop - Powermonger Advanced"] = {
179275,
},
["Powerup Visual - Pitstop - Powermonger, Mount Standard"] = {
179276,
},
["Powerup Visual - Pitstop - Powermonger, Mount Advanced"] = {
179277,
},
["Powerup Visual - Pitstop - Rocketeer Standard"] = {
179278,
},
["Powerup Visual - Pitstop - Rocketeer Advanced"] = {
179279,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Standard"] = {
179280,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Advanced"] = {
179281,
},
["Powerup Visual - Pitstop - Tallstrider Standard"] = {
179284,
},
["Event - AO - Score Timer"] = {
179291,
},
["Estado"] = {
179293,
},
["REUSE"] = {
179295,
183988,
199399,
200239,
239516,
292109,
301486,
336112,
349124,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
438009,
443939,
445743,
445749,
470395,
1244523,
1261247,
1271435,
1293121,
1293317,
1293324,
1293860,
1293861,
1293862,
1293865,
1295906,
1311814,
1312151,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Push Quest Test"] = {
179301,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Clear Quest Test"] = {
179302,
},
["Event - AO - Invis to Non-Racers"] = {
179303,
},
["Generic - Scale by spell points"] = {
179306,
},
["Event - AO - Player - Personal Aggro Radius"] = {
179307,
},
["On a Trial - Timer Running (i.e. mobs and powerups enabled)"] = {
179308,
},
["Emisor holográfico de campo draénico"] = {
179311,
},
["Reconducir poder auxiliar"] = {
179325,
},
["Activar subsistema de reparación"] = {
179326,
},
["Autoreparación de emergencia"] = {
179327,
},
["Apuntar láser"] = {
179328,
},
["Cargar láser"] = {
179329,
},
["Láser de Fuego"] = {
179330,
},
["Emergency Auto-Repair Ping"] = {
179332,
},
["Tridente equipado"] = {
179336,
202204,
267797,
},
["Crédito"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
187508,
198889,
227818,
228324,
228336,
272147,
273379,
273749,
274833,
274854,
276246,
276247,
276661,
276662,
280775,
1214066,
},
["Falda de agua"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["Invocar acechadores de cristal"] = {
179351,
179352,
179353,
},
["Formar cristales"] = {
179355,
},
["Llamas espirituales"] = {
179356,
251131,
},
["Humo espiritual"] = {
179357,
},
["Vapor espiritual"] = {
179358,
},
["Crystal Stalker Aura"] = {
179360,
},
["Efecto de forja"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["Martilleando"] = {
179367,
179368,
183101,
183211,
210205,
210206,
329839,
329844,
329853,
1275843,
1309608,
},
["Jaula cristalina"] = {
179369,
179372,
179373,
},
["Saciando"] = {
179370,
179371,
},
["Comer uñagrieta"] = {
179374,
},
["Actualizar interacción"] = {
179376,
},
["Feeding Time Summon"] = {
179383,
},
["General Trigger 6"] = {
179396,
},
["La Crematoria"] = {
179397,
181511,
181513,
},
["Granizada"] = {
179400,
179411,
179447,
180046,
334195,
334196,
358895,
358896,
384547,
384548,
384550,
386757,
436565,
436566,
436567,
436568,
436569,
436571,
440862,
454670,
1249385,
1316440,
1316441,
1316444,
},
["Invocar huevo de explosión de Escarcha"] = {
179404,
},
["Sablerón espectral"] = {
179405,
},
["Carne fresca"] = {
179408,
179410,
179412,
179532,
215568,
220713,
259568,
316044,
340395,
340403,
465380,
465384,
465389,
1307703,
1307921,
1307924,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["Marea aplastante"] = {
179415,
179416,
257861,
257862,
257866,
257868,
261563,
261564,
261565,
},
["Ver flechas en poste"] = {
179418,
},
["Boss Emote - Return to the Start Banner"] = {
179419,
},
["Event - AO - Achievement - DMF Starter"] = {
179420,
},
["Event - AO - Achievement - DMF 1 = Under 25"] = {
179421,
},
["Event - AO - Achievement - DMF 1 = Under 20"] = {
179422,
},
["Event - AO - Achievement - DMF 1 = Under 18"] = {
179423,
},
["Event - AO - Achievement - DMF 1 = Under 16"] = {
179424,
},
["Event - AO - Achievement - DMF 1 = Under 14"] = {
179425,
},
["Event - AO - Achievement - DMF 1 = Under 12"] = {
179426,
},
["Fisura resonante"] = {
179428,
179582,
179648,
181937,
},
["_JKL Test Visual"] = {
179430,
},
["Iniciar gesta La Leyenda de la Crematoria"] = {
179431,
},
["Géiseres viles"] = {
179443,
},
["Limpieza de finalización"] = {
179444,
},
["Event - AO - Achievement - DMF 1 = Under 20 Rocketeer"] = {
179451,
},
["Event - AO - Achievement - DMF 1 = Under 18 Rocketeer"] = {
179452,
},
["Event - AO - Achievement - DMF 1 = Under 16 Rocketeer"] = {
179453,
},
["Event - AO - Achievement - DMF 1 = Under 14 Rocketeer"] = {
179454,
},
["Event - AO - Achievement - DMF 1 = Under 12 Rocketeer"] = {
179455,
},
["Event - AO - Achievement - DMF 1 = Under 11 Rocketeer"] = {
179456,
},
["Event - AO - Achievement - DMF 1 = Under 20 Powermonger"] = {
179457,
},
["Event - AO - Achievement - DMF 1 = Under 18 Powermonger"] = {
179458,
},
["Event - AO - Achievement - DMF 1 = Under 16 Powermonger"] = {
179459,
},
["Event - AO - Achievement - DMF 1 = Under 14 Powermonger"] = {
179460,
},
["Event - AO - Achievement - DMF 1 = Under 12 Powermonger"] = {
179461,
},
["Event - AO - Achievement - DMF 1 = Under 11 Powermonger"] = {
179462,
},
["Event - AO - Achievement - DMF 1 = Under 20 Wanderluster"] = {
179463,
},
["Event - AO - Achievement - DMF 1 = Under 18 Wanderluster"] = {
179464,
},
["Event - AO - Achievement - DMF 1 = Under 16 Wanderluster"] = {
179465,
},
["Event - AO - Achievement - DMF 1 = Under 14 Wanderluster"] = {
179466,
},
["Event - AO - Achievement - DMF 1 = Under 12 Wanderluster"] = {
179467,
},
["Event - AO - Achievement - DMF 1 = Under 11 Wanderluster"] = {
179468,
},
["Portal solar"] = {
179471,
179486,
},
["Cuerda de tortuga"] = {
179472,
},
["Portal Summon"] = {
179475,
},
["Garfavacua de la Estrella Oscura"] = {
179478,
},
["Portal Summon Impact"] = {
179479,
},
["Dedo de dolor"] = {
179488,
192497,
192521,
194552,
194554,
},
["Frostburst Egg Area Trigger Setup"] = {
179489,
},
["Falla de maná"] = {
179500,
235903,
235904,
235905,
},
["Sellar la falla"] = {
179501,
179502,
},
["Copy Damage from Yaeger 357 to 368"] = {
179506,
180566,
},
["Icor de Escarcha"] = {
179507,
},
["Haz de poder"] = {
179508,
1213871,
1259985,
1259986,
1259987,
},
["Relé Omega"] = {
179509,
},
["Energizar servos"] = {
179510,
},
["Golpe Omega"] = {
179511,
},
["Invocar trabajador del Puerto de Hierro."] = {
179513,
179781,
},
["Fuego espiritual"] = {
179515,
197928,
251129,
},
["Teletransporte de la falla: roca flotante"] = {
179516,
},
["Teletransporte de la falla: ruinas Ley"] = {
179517,
},
["Lanzar la Crematoria"] = {
179518,
179519,
179521,
179522,
},
["Campo de asedio"] = {
179520,
180069,
180153,
180154,
},
["Iniciar gesta de garfavacua"] = {
179523,
},
["Respaldo de garfavacua"] = {
179526,
},
["Invocar zángano de espinas gélidas"] = {
179528,
},
["Salto gigante"] = {
179533,
283008,
283009,
283014,
298400,
300378,
300379,
},
["Activador de proximidad"] = {
179536,
},
["Recompensa de diario"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["Sello de la Crematoria"] = {
179545,
179564,
},
["Cenizas a las cenizas"] = {
179546,
363677,
364370,
364371,
383276,
},
["onDash - Surface Me"] = {
179548,
},
["Cólera de la Crematoria"] = {
179560,
180765,
183649,
183862,
184323,
186945,
},
["Bomba de verahierro"] = {
179561,
179562,
},
["ResueMe 179563"] = {
179563,
},
["Falda de arena"] = {
179565,
},
["¡Enredado!"] = {
179569,
179578,
179630,
},
["Taxi: H - Iron Docks to Garrison"] = {
179570,
},
["Dagger - Talk About Iron Siegeworks"] = {
179572,
179765,
},
["Dagger - Talk About Tanaan Gates"] = {
179573,
179764,
},
["Dagger - Talk About Ironfist Harbor"] = {
179574,
179766,
},
["Dagger - Talk About Iron Docks"] = {
179575,
179767,
},
["Red arrastrada por la arena"] = {
179576,
},
["Ritual de orarrencor Espiral de Odio"] = {
179580,
},
["Fisuras resonantes"] = {
179583,
179741,
},
["Infusión del templario"] = {
179584,
179586,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["Invocar múrlocs"] = {
179587,
235774,
278462,
428088,
},
["Aliento de polvo"] = {
179590,
179591,
},
["Esperar a condición de creador de demonios"] = {
179592,
},
["Event - AO - Achievement - DMF 2 = Under 35"] = {
179593,
},
["Event - AO - Achievement - DMF 2 = Under 32"] = {
179594,
},
["Event - AO - Achievement - DMF 2 = Under 30"] = {
179595,
},
["Event - AO - Achievement - DMF 2 = Under 40"] = {
179596,
},
["Event - AO - Achievement - DMF 2 = Under 28"] = {
179597,
},
["Event - AO - Achievement - DMF 2 = Under 24"] = {
179598,
},
["Event - AO - Achievement - DMF 2 = Under 26"] = {
179599,
},
["Event - AO - Achievement - DMF 2 = Under 35 Wanderluster"] = {
179600,
},
["Event - AO - Achievement - DMF 2 = Under 32 Wanderluster"] = {
179601,
},
["Event - AO - Achievement - DMF 2 = Under 30 Wanderluster"] = {
179602,
},
["Event - AO - Achievement - DMF 2 = Under 40 Wanderluster"] = {
179603,
},
["Event - AO - Achievement - DMF 2 = Under 28 Wanderluster"] = {
179604,
},
["Event - AO - Achievement - DMF 2 = Under 26 Wanderluster"] = {
179605,
},
["Event - AO - Achievement - DMF 2 = Under 35 Rocketeer"] = {
179606,
},
["Event - AO - Achievement - DMF 2 = Under 32 Rocketeer"] = {
179607,
},
["Event - AO - Achievement - DMF 2 = Under 30 Rocketeer"] = {
179608,
},
["Event - AO - Achievement - DMF 2 = Under 40 Rocketeer"] = {
179609,
},
["Event - AO - Achievement - DMF 2 = Under 28 Rocketeer"] = {
179610,
},
["Event - AO - Achievement - DMF 2 = Under 26 Rocketeer"] = {
179611,
},
["Event - AO - Achievement - DMF 2 = Under 35 Powermonger"] = {
179612,
},
["Event - AO - Achievement - DMF 2 = Under 32 Powermonger"] = {
179613,
},
["Event - AO - Achievement - DMF 2 = Under 30 Powermonger"] = {
179614,
},
["Event - AO - Achievement - DMF 2 = Under 40 Powermonger"] = {
179615,
},
["Event - AO - Achievement - DMF 2 = Under 28 Powermonger"] = {
179616,
},
["Event - AO - Achievement - DMF 2 = Under 26 Powermonger"] = {
179617,
},
["Cristales viles"] = {
179619,
181653,
188900,
},
["Cristal vil"] = {
179620,
180619,
180621,
180622,
180623,
184036,
186467,
186537,
229165,
229166,
229171,
229428,
230194,
234853,
},
["Piedra de mejora de reliquias"] = {
179621,
},
["Deflagraciones viles"] = {
179622,
179664,
179743,
},
["Deflagración vil potenciada"] = {
179627,
179663,
},
["Salud del buque de combate"] = {
179628,
},
["Salud del capitán"] = {
179647,
},
["Trampa de haz"] = {
179650,
},
["Carga ciega"] = {
179651,
179653,
389412,
389439,
389441,
391066,
1288933,
1288934,
1288941,
1288944,
},
["Buscar magia"] = {
179654,
179751,
},
["Disparo inferno"] = {
179656,
179657,
180041,
},
["Desactivar TODAS las monturas"] = {
179665,
407635,
421175,
421177,
1214501,
},
["Controlar cañón del puerto"] = {
179666,
},
["Hacha vil"] = {
179669,
184929,
196894,
196984,
204723,
223538,
223557,
223575,
223613,
223618,
223619,
},
["Muy armado"] = {
179671,
179672,
259188,
},
["Retirar hacha"] = {
179673,
179674,
179675,
184970,
},
["Efecto de barrera"] = {
179676,
},
["Energía de línea Ley"] = {
179677,
231950,
},
["Influjo Arcano"] = {
179678,
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Cobertura de objetivo de eclosión de huevo"] = {
179682,
},
["Efecto de bomba"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["Reemplazar Ataque desarmado"] = {
179690,
189023,
},
["Iniciar invasión de Tanaan"] = {
179693,
},
["Ojo de Darkoor"] = {
179694,
},
["Infectar"] = {
179709,
187964,
},
["Piroestallido infecto"] = {
179714,
179715,
179718,
179719,
},
["Llevando bombas"] = {
179724,
179727,
},
["Soltar bombas"] = {
179725,
179732,
},
["Llamas envolventes"] = {
179737,
},
["Escabullirse con Garona"] = {
179738,
},
["Conversation - Council Start"] = {
179739,
179784,
},
["Cancelar deslizador"] = {
179740,
399677,
399679,
},
["Blindaje de verahierro"] = {
179742,
},
["Fuerza máxima"] = {
179747,
},
["Saltar hasta estandarte"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["Inmunidad a vil: Magia"] = {
179752,
},
["Cadenas de hierro"] = {
179753,
312080,
},
["Como el viento"] = {
179768,
355119,
},
["Jump to Powerup (Get Target) - Fork, Long Wider"] = {
179771,
},
["Recibir bendición"] = {
179773,
179774,
179775,
179776,
243757,
243765,
243770,
247534,
247535,
247536,
252857,
252862,
252864,
252867,
252870,
252874,
336703,
336704,
337624,
370173,
399314,
1280258,
},
["Taxi: A - Garrison to Iron Docks"] = {
179777,
179790,
192029,
192030,
},
["Ensangrentando"] = {
179778,
179779,
179780,
},
["Trineo con bombas"] = {
179786,
},
["Transferir a Miall"] = {
179791,
},
["Transferencia de Morketh Aullaespada"] = {
179797,
},
["Quemar el cuerpo"] = {
179801,
},
["Saltar a vehículo"] = {
179804,
},
["Cuerda con trampa electrificada"] = {
179807,
},
["Saludo inicial de Tirion"] = {
179808,
},
["Invocar vástago"] = {
179810,
179816,
180722,
180728,
},
["Grotesco"] = {
179811,
179812,
},
["Ubicación de lanzamiento inverso"] = {
179814,
},
["Seguidor: Zeros"] = {
179815,
},
["Transformación de Zeros"] = {
179817,
},
["Rayo de maná concentrado"] = {
179818,
},
["Portal al Sagrario de la Esperanza de la Luz"] = {
179819,
},
["Aura de bengala de maná"] = {
179820,
},
["Buscar asesinato"] = {
179821,
},
["Recarga de traslación"] = {
179823,
},
["Comprobar estatua"] = {
179824,
180517,
},
["Liberar vástagos"] = {
179825,
},
["Ayuda de Draka"] = {
179828,
179829,
179855,
},
["Abisalius"] = {
179831,
180549,
},
["Fragmento de ira"] = {
179832,
180639,
},
["Fragmento de sufrimiento"] = {
179833,
180640,
},
["Fragmento de deseo"] = {
179834,
180641,
},
["Hermana de la tentación"] = {
179835,
180552,
},
["Putrinfecto"] = {
179836,
180554,
},
["Fuego fatuo de Hyjal"] = {
179837,
180556,
},
["Microdefensor Filosol"] = {
179838,
180559,
},
["Cachorro del caos"] = {
179839,
180624,
},
["Sirviente desdichado"] = {
179840,
180519,
},
["C'uco"] = {
179841,
},
["Invocar cadáver de Normantis"] = {
179842,
},
["Invocar superviviente de Normantis"] = {
179843,
},
["Invocar guardia"] = {
179845,
212830,
230903,
},
["Piedra de sacrificios"] = {
179849,
},
["Khadgar te tiene"] = {
179851,
182266,
182694,
},
["Desatar cadena"] = {
179852,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Cancel Backup Aura"] = {
179856,
},
["Skull Visual"] = {
179857,
},
["Llamar a lady Liadrin"] = {
179859,
},
["Visiones erráticas"] = {
179860,
},
["Ensamblaje oxidado"] = {
179861,
},
["Invocar vástagos"] = {
179862,
},
["Estela brillante"] = {
179863,
179912,
},
["Corrupción de Sanguino"] = {
179867,
},
["Khadgar tiene a Garona"] = {
179868,
},
["Mirada de la Luna Negra"] = {
179869,
},
["Gorefiend Death Mechanic"] = {
179871,
},
["Pluma arakkoa dos veces maldita"] = {
179872,
},
["Observador de la Luna Negra"] = {
179873,
},
["Pasiva de observador de la Luna Negra"] = {
179874,
},
["Soltar cristal"] = {
179876,
},
["Montar devastador"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["Arrojar anillos"] = {
179880,
179884,
},
["Interrumpiendo"] = {
179882,
189435,
291253,
305219,
305220,
305221,
305222,
344424,
374424,
421241,
},
["Transformar vástago"] = {
179887,
},
["Mando de tonque triturador"] = {
179892,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Base de sombra"] = {
179906,
262863,
},
["Detonador de explosivo"] = {
179911,
179921,
182629,
},
["Lanzar cristales"] = {
179915,
179916,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["Tromba solar"] = {
179919,
179920,
179926,
},
["Abuela Geyah"] = {
179922,
},
["Kal'gor el Honorable"] = {
179923,
},
["Bruma Rocapresta"] = {
179925,
},
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["Explosión de colector de maná"] = {
179935,
180254,
},
["Golpes delirantes"] = {
179937,
179939,
},
["Carga delirante"] = {
179938,
},
["Señal llamativa"] = {
179942,
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["Curando heridas"] = {
179945,
189084,
230266,
326969,
330012,
},
["Injured Soldier - Kill Credit"] = {
179946,
},
["Aura de opresión"] = {
179947,
179949,
179951,
181683,
181718,
184990,
},
["Vial de tragafuegos"] = {
179950,
},
["Minizepelín de carreras"] = {
179954,
},
["_JKL Area Trigger Charge Test <Effect>"] = {
179955,
},
["_JKL Area Trigger Charge Test"] = {
179956,
},
["Blandón de fuego vil"] = {
179957,
180848,
180851,
181860,
181869,
181876,
},
["Poder extraído"] = {
179960,
},
["Cannon Exit Jump"] = {
179965,
},
["Llamar a Gryan Mantorrecio"] = {
179966,
},
["Armadura bien engrasada"] = {
179967,
},
["Agarrar botella"] = {
179968,
},
["Bandera a cuadros"] = {
179969,
},
["Cañón de la Luna Negra"] = {
179971,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["Quemando estandarte"] = {
179974,
378156,
},
["Aura de desprecio"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
355826,
355827,
1276929,
1276934,
},
["Sombras glotonas"] = {
179990,
206922,
222326,
},
["Aura de malicia"] = {
179991,
179993,
180804,
180806,
180810,
},
["Pozo de fatalidad"] = {
179992,
179995,
},
["Marcadores"] = {
179994,
180103,
},
["Sifón de maná"] = {
179996,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["Sello de Descomposición"] = {
179999,
180000,
184985,
184986,
},
["Reunirse con Liadrin para marcharse volando"] = {
180001,
},
["Garona está triste"] = {
180002,
},
["Ataque del déspota"] = {
180004,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Cosmetic Add Death"] = {
180006,
},
["Arremetida resonante"] = {
180008,
182635,
},
["Garona habla"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Khadgar te trae a casa"] = {
180011,
},
["Anillos de sombra"] = {
180012,
},
["Summon Victory Movie"] = {
180013,
},
["Oscuridad aplastante"] = {
180016,
180017,
181534,
182788,
182797,
185513,
185520,
185522,
185523,
186358,
222043,
229162,
229163,
229164,
250821,
254008,
277548,
430282,
430288,
432633,
1233074,
1247719,
1247720,
1247721,
},
["Invocar a Runas"] = {
180019,
180081,
},
["Aura de guardián de Runas"] = {
180020,
},
["Alivio de la presagista"] = {
180025,
180826,
181989,
181990,
183523,
},
["Iniciar gesta de la Costa Abrupta"] = {
180028,
},
["Cámara de teletransporte"] = {
180029,
191484,
},
["Bolsa de bombas de racimo"] = {
180030,
},
["Destruyendo estandarte"] = {
180031,
},
["Aliento de ceniza"] = {
180033,
228785,
236561,
1283598,
1283600,
},
["Llevando disparo inferno"] = {
180036,
},
["Resguardo del Soberano"] = {
180040,
187355,
},
["Apariencia espantosa"] = {
180042,
182533,
189608,
},
["Reunirse con el archimago Khadgar en Dalaran"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["Cargar cañón del puerto"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["Escena de vídeo de Dalaran"] = {
180053,
},
["Objetivo de bonificación desbloqueado"] = {
180056,
},
["Seguidora: Garona Semiorco"] = {
180057,
},
["Fundir cristal"] = {
180058,
},
["Girar anillo"] = {
180059,
180060,
180061,
},
["Comprobación de anillo"] = {
180062,
},
["Desaparición de zánganos"] = {
180064,
},
["Engendro infernal"] = {
180065,
180067,
188002,
188003,
190195,
190196,
190704,
190705,
199393,
199396,
219418,
219419,
219443,
219452,
239528,
239530,
239538,
},
["Invocar guardián de Runas"] = {
180066,
},
["Runas el Avergonzado: conversación con Senegos"] = {
180074,
},
["Succión de corrupción"] = {
180076,
187448,
187655,
190735,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["Munición de fuego vil"] = {
180079,
180145,
180147,
180226,
180230,
180236,
180264,
181431,
186016,
},
["Llevando bala de cañón"] = {
180084,
},
["Soltar proyectil"] = {
180085,
},
["Mecagnomo"] = {
180091,
},
["Paseo en vástago"] = {
180101,
},
["Absorber maná"] = {
180104,
230218,
},
["Error Message Test"] = {
180105,
},
["Invocar alijo de Mogor"] = {
180107,
180108,
},
["Invocar Minimeloditrón"] = {
180109,
},
["Conversation - Draka Off Bridge"] = {
180110,
},
["Conversation - Draka - Death of Rulkrik"] = {
180111,
},
["Conversation - Draka - Death of Magril"] = {
180112,
},
["Destruir pilón"] = {
180113,
},
["Invocar pilón vil"] = {
180114,
},
["Energía explosiva"] = {
180116,
186880,
189198,
},
["Energía infecta"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["Choque explosivo"] = {
180119,
},
["Activar glóbulo"] = {
180121,
},
["Oleada de sangre"] = {
180127,
345397,
},
["Edicto de Condenación"] = {
180128,
180156,
180160,
180161,
180167,
180686,
182425,
182429,
182459,
185241,
188670,
},
["Hambre de vida"] = {
180133,
180146,
180148,
185034,
185038,
},
["Engendro de diablillo"] = {
180134,
212787,
296558,
},
["Potenciar espíritus"] = {
180142,
180192,
180202,
180203,
180204,
180205,
180422,
180886,
180887,
180890,
},
["Oleada de sangre vil"] = {
180143,
},
["Launch Kill Quest"] = {
180144,
},
["Questlog Cleanup"] = {
180151,
180152,
180196,
},
["Dispensar justicia"] = {
180157,
},
["Púa 1 del Minimeloditrón"] = {
180162,
},
["Toque de daño"] = {
180164,
180166,
180168,
180684,
185237,
185238,
188176,
},
["Púa 2 del Minimeloditrón"] = {
180165,
},
["Púa 3 del Minimeloditrón"] = {
180169,
},
["Tumefacto"] = {
180171,
},
["Rúnico"] = {
180172,
},
["Ondulación"] = {
180173,
200071,
216251,
463865,
},
["Maquinaciones viles: invocar cazador de demonios - Elfa de la noche"] = {
180174,
},
["Maquinaciones viles: invocar cazador de demonios - Elfo de sangre"] = {
180175,
},
["Maquinaciones viles: invocar cazador de demonios - Elfo de la noche"] = {
180176,
},
["Pacto de sangre"] = {
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445257,
445272,
1288480,
},
["Invasión de la Legión"] = {
180179,
184190,
187092,
216776,
217514,
218273,
218285,
218336,
218337,
227520,
227521,
232186,
233539,
240622,
384604,
384664,
384666,
1240253,
},
["Corazón de llama"] = {
180182,
},
["Efectos embrujados"] = {
180188,
},
["Se sumerge al morir"] = {
180193,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["Cargamento de bombas"] = {
180197,
},
["Armadura triturada"] = {
180200,
410167,
},
["Invocar a Senegos A"] = {
180208,
},
["Invocar a Senegos B"] = {
180209,
},
["Ataduras de maligno aterrador"] = {
180214,
},
["Orbe vil volátil"] = {
180221,
182992,
189627,
},
["Cañones gronns montados"] = {
180222,
184171,
},
["Explosión vil volátil"] = {
180223,
},
["Armonización vil"] = {
180227,
},
["Quiero escuchar \"Tinkertown\""] = {
180228,
},
["Quiero escuchar \"Lament of the Highborne\""] = {
180229,
},
["Quiero escuchar \"Night Song\""] = {
180233,
},
["Quiero escuchar \"Gnomeregan\""] = {
180235,
},
["Quiero escuchar \"Exodar\""] = {
180237,
},
["Quiero escuchar \"Curse of the Worgen\""] = {
180239,
},
["Quiero escuchar \"Way of the Monk\""] = {
180240,
},
["Quiero escuchar \"Song of Liu Lang\""] = {
180241,
},
["Quiero escuchar \"Angelic\""] = {
180242,
},
["Ruptura vil"] = {
180243,
184556,
184560,
184564,
186382,
190694,
217459,
217463,
217464,
217466,
217494,
217497,
217499,
241664,
241665,
241666,
241667,
241668,
241669,
241676,
243382,
},
["Quiero escuchar \"Ghost\""] = {
180245,
},
["Recoger munición de fuego vil"] = {
180247,
},
["Quiero escuchar \"Jungle\""] = {
180249,
},
["Quiero escuchar \"Magic\""] = {
180250,
},
["Llamas rugidoras"] = {
180252,
345457,
358749,
393781,
393782,
},
["Quiero escuchar \"The Black Temple\""] = {
180253,
},
["Quiero escuchar \"Invincible\""] = {
180255,
},
["Golpe aniquilador"] = {
180256,
180260,
183502,
187170,
},
["Ensamblaje malvado"] = {
180257,
},
["Ensamblaje bueno"] = {
180258,
},
["Quiero escuchar \"Bronze Jam\""] = {
180259,
},
["Grimorio de celeridad"] = {
180265,
},
["Glóbulo sombrío"] = {
180270,
},
["Ola morada"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["Piedra de salud potenciada"] = {
180272,
262031,
262080,
1271699,
},
["Impacto de fusión de cristal"] = {
180276,
},
["Recoger cristal"] = {
180277,
},
["Invocar lobo vil"] = {
180279,
},
["Mantener invocación: guardia vil"] = {
180286,
},
["Mantener invocación: diablillo"] = {
180287,
},
["Mantener invocación: súcubo"] = {
180288,
},
["Mantener invocación: lobo"] = {
180289,
},
["Golpe cinéreo"] = {
180290,
193984,
193985,
193986,
193987,
},
["Salvar a Stellagosa: cadena vil"] = {
180291,
},
["Agapanthus: conversación"] = {
180292,
},
["Te hace pedazos"] = {
180293,
180294,
},
["Semilla de camu de Tanaan"] = {
180297,
},
["Invocar perla de Gaiju"] = {
180299,
},
["Tempestad infernal"] = {
180300,
180309,
180312,
187592,
187593,
187594,
187595,
249854,
249855,
249856,
249857,
},
["Ola naranja"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Ola verde"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["Lanzar ojo de Anzu"] = {
180310,
},
["Posesión demoníaca"] = {
180313,
180314,
190687,
190688,
238540,
238647,
284011,
291799,
},
["Teletransporte a estómago"] = {
180315,
},
["Teletransporte a salida de estómago"] = {
180318,
},
["Rugido de convocación"] = {
180319,
189535,
468053,
468059,
468070,
468134,
468221,
469804,
469832,
470867,
472043,
472044,
472045,
472046,
1251211,
1251464,
1251472,
1283271,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["Haz tractor"] = {
180326,
},
["Ráfaga de fuego vil"] = {
180328,
180329,
1223204,
1293157,
},
["Contrato de seguidor: Harrison Jones"] = {
180332,
},
["Invocar diablillo de fuego vil"] = {
180333,
180334,
180339,
183286,
183287,
184292,
184294,
},
["Summon Khadgar - Free Garona Scene"] = {
180335,
},
["Invocar bestia viscosa"] = {
180337,
180338,
180341,
},
["Invocar tramposo vil"] = {
180340,
},
["Perla gigante"] = {
180342,
},
["Hold the Orb"] = {
180344,
},
["Fighting Shadow Garona [INTERNAL ONLY]"] = {
180346,
},
["Summon Shadow Garona"] = {
180347,
},
["Shadow Garona Timing Aura"] = {
180348,
},
["Victory Aura [INTERNAL ONLY]"] = {
180349,
},
["Player Detection"] = {
180350,
},
["Invocar a contemplador"] = {
180352,
},
["Quiero escuchar \"Ironforge\""] = {
180357,
},
["Quiero escuchar la música por defecto de la ciudadela"] = {
180360,
180694,
},
["Buscador de corazones"] = {
180361,
180372,
180387,
180389,
180410,
180413,
188929,
190555,
},
["Elimina el aura de Corrupción vil al salir"] = {
180362,
},
["Quiero escuchar \"Mountains\""] = {
180363,
},
["Calcinación vil"] = {
180367,
252457,
},
["Golpe fluyente"] = {
180368,
180369,
180371,
201024,
204573,
},
["Crear tabardo de Theramore"] = {
180373,
},
["Hojas aterradoras"] = {
180374,
180376,
201027,
204086,
204087,
219653,
219654,
233404,
},
["¡Red de cuchillas!"] = {
180380,
},
["Lanzamiento pesado"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
424235,
},
["Reducción de daño pasivo de guardia vil"] = {
180390,
},
["Orbe de llama vil"] = {
180391,
},
["Quiero escuchar \"Karazhan Opera House\""] = {
180393,
},
["Maldición de tormento"] = {
180395,
1258434,
1287484,
},
["Quiero escuchar \"The Argent Tournament\""] = {
180397,
},
["Quiero escuchar \"Faerie Dragon\""] = {
180398,
},
["Quiero escuchar \"Totems of the Grizzlemaw\""] = {
180400,
},
["Quiero escuchar \"Mountains of Thunder\""] = {
180401,
},
["Invocar guardia del Terror"] = {
180402,
},
["Quiero escuchar \"Darkmoon Carousel\""] = {
180403,
},
["Invocar encolerizador"] = {
180404,
},
["Quiero escuchar \"Shalandis Isle\""] = {
180405,
},
["Salva de fuego vil"] = {
180417,
183449,
183452,
340793,
342532,
},
["Pluma de Rukhmar tocada por el sol"] = {
180420,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Engendro de invasión de la Legión"] = {
180433,
216240,
216241,
220433,
231533,
},
["Disipar runa"] = {
180434,
},
["Corte de alma"] = {
180435,
1286573,
1286617,
1286620,
1286628,
1286725,
1297885,
1307959,
1307967,
1308809,
1312630,
1312824,
1312825,
},
["Pozo de alma potenciado"] = {
180438,
},
["Memoria sagrada de Rukhmar"] = {
180441,
},
["Trampa de red de cuchillas sin usar"] = {
180454,
},
["Trampa de red de cuchillas"] = {
180455,
180485,
182875,
},
["Resurrección profana"] = {
180457,
226096,
},
["Campeón de la Alianza"] = {
180458,
},
["Aparición de glóbulo de sangre"] = {
180459,
},
["Quemar pergamino"] = {
180462,
},
["Reanimando"] = {
180463,
180709,
180713,
182117,
210602,
250084,
280522,
280574,
302508,
307183,
307214,
310682,
325783,
386076,
386258,
386269,
386317,
420661,
420678,
424968,
426874,
},
["Liberar a los vástagos"] = {
180466,
},
["Grandes llamas danzantes en alta definición"] = {
180468,
},
["Invocar a representante"] = {
180471,
180475,
180476,
181560,
181561,
181562,
181613,
},
["Roca rodante"] = {
180472,
180474,
288739,
288741,
},
["live update test"] = {
180479,
},
["Hexágono"] = {
180492,
181127,
181214,
182025,
183983,
197569,
197861,
260979,
261235,
261236,
261287,
261288,
286206,
286207,
},
["Inferno de la Legión"] = {
180493,
},
["Summon BH Channeler"] = {
180494,
180495,
},
["Invocar a mago del Kirin Tor"] = {
180496,
},
["Enviar evento"] = {
180497,
197770,
202492,
202962,
204124,
204129,
204130,
204131,
204191,
204193,
204194,
204200,
204202,
204203,
204322,
204323,
204325,
204326,
204815,
205130,
205193,
205194,
205195,
207467,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
209101,
209815,
209975,
210200,
210527,
210530,
212651,
214745,
214943,
215091,
215574,
215577,
215579,
221386,
222304,
222429,
222435,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
225475,
225483,
225490,
228349,
228544,
228580,
229505,
229715,
229719,
232764,
232824,
232914,
233148,
233425,
234407,
234590,
234593,
234595,
234832,
243678,
244082,
244083,
244119,
244563,
246788,
247265,
247295,
247297,
247299,
247903,
247907,
247979,
248109,
248388,
248391,
248393,
248613,
248708,
248710,
248717,
250371,
250860,
251001,
251168,
251169,
251415,
251991,
251996,
251997,
252657,
254004,
254096,
254371,
254938,
255347,
255348,
255353,
255355,
255356,
255357,
255358,
255359,
256412,
256426,
256431,
256448,
257009,
257796,
258129,
258392,
259924,
260236,
260238,
260239,
260298,
260299,
260346,
260424,
260499,
260500,
260501,
260502,
260743,
260744,
260745,
260746,
260747,
260748,
261650,
262352,
262353,
262354,
262355,
262356,
262452,
262453,
263354,
263726,
263968,
264414,
264852,
264853,
264854,
264856,
264978,
264979,
264980,
264981,
269196,
269385,
270300,
270301,
272141,
272328,
272335,
274620,
274652,
274653,
274654,
274655,
274656,
274657,
274658,
274659,
274660,
274661,
274662,
274663,
276670,
277727,
280804,
281552,
281618,
281619,
281623,
281624,
281671,
281717,
282693,
282696,
283639,
283788,
283841,
284746,
284982,
286307,
286677,
287529,
291780,
292497,
297926,
298560,
301732,
301733,
302541,
305568,
306450,
307045,
307522,
307921,
311606,
314781,
315816,
317028,
317036,
319270,
319561,
320292,
326117,
326119,
326687,
326688,
328598,
331739,
332286,
333592,
333665,
335405,
340610,
344062,
349639,
},
["Tracking Quest - Zeth'Gol"] = {
180499,
180501,
},
["Invocar a Stellagosa"] = {
180503,
180542,
180770,
},
["Levantando con cuidado"] = {
180515,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["Fuente de corrupción"] = {
180526,
299463,
},
["Crear vástago"] = {
180527,
},
["Lanzar vástagos"] = {
180529,
180530,
},
["Lanzar vástago"] = {
180531,
},
["Sombras corruptas"] = {
180533,
180568,
180569,
189748,
},
["Explosión corrupta"] = {
180534,
228053,
1310105,
},
["Invocar a Agapanthus"] = {
180535,
},
["Invocar seguidor de Agapanthus A"] = {
180536,
},
["Invocar seguidor de Agapanthus B"] = {
180537,
},
["Sueño del buscador"] = {
180538,
},
["Transformar en dragón"] = {
180541,
},
["¡Escondite!"] = {
180543,
180544,
},
["Sable de runas"] = {
180545,
},
["Misil vil"] = {
180546,
194541,
194557,
},
["Fuerza vil"] = {
180547,
},
["Prole de leviatán"] = {
180548,
},
["Estimulante de combate"] = {
180550,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["Bomba fétida"] = {
180555,
258979,
258986,
401214,
432156,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["Bendición de Aggramar"] = {
180558,
197102,
197103,
},
["Relámpagos viles de microdefensor Filosol"] = {
180560,
},
["Copy Damage from Yaeger 357 to 369"] = {
180562,
180567,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Clima"] = {
180577,
238513,
238514,
238516,
262869,
346701,
},
["Cosmetic - Blood Spirit"] = {
180579,
},
["Dispositivo de miniaturización de guardaespaldas"] = {
180580,
181639,
181640,
181641,
181642,
181644,
181645,
181646,
},
["Quiero escuchar \"Cold Mountain\""] = {
180581,
},
["Soltar libro"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["Llevando libro instructivo"] = {
180589,
},
["Sueño adormilado - Mascota de duelo"] = {
180590,
},
["Adorado - Mascota"] = {
180594,
},
["Salir de la barca"] = {
180599,
208702,
208703,
258828,
259019,
},
["Baluarte del tirano"] = {
180600,
180602,
181692,
},
["Spirit Count <NNF>"] = {
180601,
},
["Suelo arrasado"] = {
180604,
},
["Mazo del tirano"] = {
180608,
189489,
189493,
229037,
229038,
229039,
},
["Golpe letal usado recientemente"] = {
180612,
},
["_JKL Hat on a cat test"] = {
180615,
},
["Quiero escuchar \"Orgrimmar\""] = {
180616,
},
["Cristal vil inactivo"] = {
180625,
180626,
180627,
},
["Cristal vil oculto"] = {
180630,
180631,
180632,
},
["Línea enemiga rota"] = {
180634,
},
["Runas explosivas"] = {
180638,
180642,
181296,
187660,
},
["Enfurecer - Mascota de duelo"] = {
180643,
},
["Puño apretado"] = {
180644,
},
["Paquete transpondedor"] = {
180645,
224454,
},
["Suspiros de sufrimiento"] = {
180646,
},
["Acumulación de oscuridad"] = {
180660,
180661,
180678,
182273,
1255749,
1255750,
1261253,
},
["K'ute"] = {
180666,
180667,
180668,
},
["Invocar espíritu de Renault"] = {
180673,
},
["Mirada de guardián"] = {
180675,
183198,
294537,
},
["Escamas cargadas"] = {
180681,
},
["Quiero escuchar \"War March\""] = {
180682,
},
["Reproducir \"Thunder Bluff\""] = {
180683,
},
["Quiero escuchar \"Mulgore Plains\""] = {
180685,
},
["Quiero escuchar \"Undercity\""] = {
180687,
},
["Reproducir \"Zul'Gurub Voo Doo\""] = {
180689,
},
["Quiero escuchar \"The Zandalari\""] = {
180691,
},
["Quiero escuchar \"Silvermoon\""] = {
180692,
},
["Quiero escuchar \"Rescue the Warchief\""] = {
180693,
},
["Aparición atormentadora"] = {
180695,
},
["Salud de jefe"] = {
180696,
},
["Jeremy's Nova"] = {
180697,
},
["Desbloquear \"Legends of Azeroth\""] = {
180698,
},
["Interacción con vástago"] = {
180700,
},
["Volver a entrenar facultad de seguidor"] = {
180702,
},
["Volver a entrenar rasgo de seguidor"] = {
180703,
},
["Rush Order Visual"] = {
180704,
},
["Portal de la Legión destruido"] = {
180705,
},
["Desbloquear \"The Burning Legion\""] = {
180706,
},
["Terror de la Legión"] = {
180707,
180782,
},
["Progress Bar"] = {
180708,
},
["Dalaran invisible"] = {
180710,
},
["Jukebox Visual"] = {
180711,
},
["Aliento final"] = {
180712,
183991,
183993,
1266500,
},
["Jukebox Player Visual"] = {
180714,
},
["Corrupción vil"] = {
180715,
180771,
182042,
182159,
184383,
184396,
184398,
184430,
184817,
184820,
184821,
184823,
184826,
184827,
185856,
188796,
189508,
193979,
227287,
227318,
228658,
230142,
232068,
232872,
236137,
236436,
237175,
237176,
237187,
237393,
237846,
237847,
239026,
239088,
239444,
239461,
240087,
241424,
241429,
250631,
314387,
314392,
416206,
422562,
1214370,
1272258,
},
["Oleada de estrellas enredada"] = {
180716,
},
["Item - Druid WoD PvP Balance 4P Bonus"] = {
180717,
},
["Furia celestial"] = {
180719,
},
["Quitar corcho"] = {
180720,
},
["Item - Mage WoD PvP Frost 2P Bonus"] = {
180721,
180723,
},
["Hielo resbaladizo"] = {
180724,
180740,
327508,
327509,
327511,
368849,
382144,
382148,
382151,
},
["Comprobación de barra de progreso"] = {
180730,
},
["Energizar barra de progreso"] = {
180732,
181044,
181050,
},
["Mejora"] = {
180733,
180734,
180735,
180736,
205786,
223052,
247249,
247251,
},
["Desactivando campo estático"] = {
180737,
},
["Item - Mage WoD PvP Frost 4P Bonus"] = {
180741,
},
["Item - Monk WoD PvP Windwalker 2P Bonus"] = {
180743,
},
["Órdenes de misión perdidas"] = {
180744,
},
["Rollito de calamar salado"] = {
180757,
},
["Anguila en conserva"] = {
180758,
},
["Perrito de mar gigante"] = {
180759,
},
["Filete de bagre"] = {
180760,
},
["Esturión con mantequilla"] = {
180761,
},
["Sushi de coto"] = {
180762,
},
["Traición"] = {
180763,
457030,
},
["Item - Paladin WoD PvP Holy 4P Bonus"] = {
180766,
},
["Búnker de fe"] = {
180767,
},
["Stellagosa"] = {
180768,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Invocar al bodeguero Voodani"] = {
180773,
},
["Llamas sobrecogedoras"] = {
180776,
},
["Llamas explosivas"] = {
180777,
},
["Clamor de la llama"] = {
180779,
180793,
180794,
180799,
338303,
1259712,
},
["Jardín de Elune"] = {
180786,
},
["Teletransporte a la ciudadela"] = {
180791,
188792,
},
["Canalización de Luz de luna"] = {
180792,
},
["Invocar alatemible renegado"] = {
180797,
185582,
},
["Canalización del oráculo"] = {
180800,
},
["Destruir centinela"] = {
180801,
},
["Luz de salvación"] = {
180803,
180807,
180811,
},
["Invocar a Alexandros Mograine"] = {
180812,
337245,
},
["Espora soporífera"] = {
180824,
180825,
},
["Púa rúnica"] = {
180830,
180831,
180832,
},
["Informe de exploración de la ciudadela"] = {
180833,
},
["Tú me rascas la espalda...: conversación"] = {
180835,
},
["Fire Ascendance"] = {
180841,
},
["Ascensión de aire"] = {
180842,
},
["Ascensión de agua"] = {
180843,
},
["Invocar goren revientácido"] = {
180845,
180879,
},
["Muerte del primogénito: aceptar conversación"] = {
180847,
},
["Enjambre de vainetes"] = {
180849,
180856,
180858,
180902,
},
["Recuperando la Crematoria"] = {
180850,
180903,
181257,
182354,
199827,
225110,
},
["Misiva de exploración: Magnarok"] = {
180852,
},
["Asalto a Fuego Infernal"] = {
180854,
180934,
181096,
182004,
182044,
183843,
185026,
185592,
185593,
185634,
185643,
185644,
185645,
185646,
185664,
185665,
185671,
185672,
185678,
185679,
185680,
185681,
185682,
185683,
185700,
185701,
185758,
185832,
185885,
185888,
185894,
185895,
185896,
185991,
186002,
},
["Paquete transpondedor cargado"] = {
180860,
},
["Visión de muerte"] = {
180861,
180866,
181488,
181517,
182030,
182428,
182433,
184320,
184329,
185458,
189242,
},
["Charco vil"] = {
180863,
184067,
184991,
185011,
189106,
244415,
},
["Ver a Runas sobre maná"] = {
180865,
},
["Embate terráneo"] = {
180868,
223963,
394765,
394770,
},
["Ritual de invocación mejorado"] = {
180873,
},
["Transporte al frente"] = {
180874,
},
["Atadura con cadena"] = {
180880,
},
["Brinco de hierro"] = {
180885,
180888,
180889,
},
["Mancha vil"] = {
180893,
},
["Tromba vil"] = {
180894,
182705,
192991,
199833,
200728,
200740,
200742,
200744,
200746,
211052,
211053,
222703,
222707,
235458,
241981,
241982,
242747,
258925,
258926,
388070,
400185,
},
["Estado de la salpicadura de la poza de las mareas"] = {
180895,
},
["Aparición de cabeza de hidra"] = {
180897,
180898,
},
["Remove Shadow of Death Aura"] = {
180901,
},
["Pedido rápido: cuadra"] = {
180905,
},
["Pedido rápido: aserradero"] = {
180906,
},
["Revivir fuego fatuo"] = {
180910,
},
["Tanaan Wave Event: Summon Reshad"] = {
180912,
},
["Cielo en llamas"] = {
180914,
189062,
193243,
},
["Voluntad de los Nathrezim"] = {
180915,
},
["Volar a la Costa Abrupta"] = {
180919,
183677,
183681,
184177,
193478,
195236,
195237,
197545,
197552,
197554,
197878,
197879,
197881,
197883,
199021,
201568,
202229,
202261,
209441,
209758,
216520,
227213,
227226,
227230,
232728,
233134,
233518,
233953,
},
["Alexandros Mograine vengado"] = {
180920,
},
["Cuatro jinetes derrotados"] = {
180921,
},
["Alexandros Mograine derrotado"] = {
180922,
180978,
},
["Invocar Alianza"] = {
180924,
181906,
181909,
},
["Invocar paladín"] = {
180925,
181905,
181908,
},
["Ráfaga corrosiva"] = {
180926,
420791,
420795,
420796,
421014,
},
["Propulsores Roca Negra"] = {
180927,
},
["Force Item: Iskar's Tome of Shadows"] = {
180929,
},
["Vacío giratorio"] = {
180932,
180937,
274712,
274714,
},
["Despertar a druida"] = {
180935,
},
["Tratado sobre conocimiento vil"] = {
180938,
180941,
241545,
},
["Bomba del Vacío"] = {
180939,
180940,
245903,
246026,
247175,
247176,
247180,
247197,
404027,
404033,
404035,
404040,
404042,
404046,
404048,
404059,
404060,
404062,
404167,
1220962,
1248138,
1248219,
},
["Dark Ascension - Abandon Cleanup"] = {
180942,
},
["Dark Ascension: Abandon Cleanup 1"] = {
180943,
},
["Nova de asedio"] = {
180944,
180945,
180955,
181094,
187760,
188575,
188576,
188577,
188579,
188580,
189563,
189600,
},
["Fel Meteor (Large)"] = {
180947,
},
["Mente retorcida"] = {
180950,
},
["Sangre de Malinoth"] = {
180953,
},
["Tanaan Wave Event: Summon Scene 2"] = {
180957,
},
["Tanaan Wave Event: Scene"] = {
180958,
},
["Sanación recibida aumentada"] = {
180959,
},
["Salud aumentada"] = {
180960,
223762,
},
["Regeneración de salud aumentada"] = {
180961,
},
["Celeridad aumentada"] = {
180963,
},
["Daño de golpe crítico aumentado"] = {
180964,
},
["Velocidad de carrera aumentada"] = {
180965,
},
["Daño físico recibido reducido"] = {
180966,
},
["CM reducido"] = {
180967,
},
["Daño periódico aumentado"] = {
180968,
},
["Daño de mascota aumentado"] = {
180969,
},
["Poder aumentado"] = {
180970,
},
["Demonio de hombro"] = {
180975,
180985,
181013,
239343,
239353,
},
["Volar al Sagrario de la Esperanza de la Luz"] = {
180977,
},
["Mesa de mando"] = {
180983,
185718,
187275,
192250,
192254,
192377,
193406,
194904,
203050,
280629,
280630,
},
["Bendecido por la Luz"] = {
180984,
245272,
},
["Árbol de la vida"] = {
180987,
282298,
282976,
},
["Invocar caballeros de sangre"] = {
181006,
185876,
186057,
186080,
186252,
},
["Disipar petrificación"] = {
181007,
},
["Seguidor: Maxwell Neófitus"] = {
181009,
},
["Invocar a Eslasea"] = {
181010,
},
["Introducción de los Pilares de la Creación"] = {
181011,
},
["Demonio de hombro - Limpiar"] = {
181015,
239354,
},
["Engendrar"] = {
181018,
181045,
181046,
181048,
189057,
193737,
207969,
208247,
209366,
209377,
209396,
210755,
210756,
211008,
216178,
216686,
216713,
227298,
236170,
236172,
236193,
236215,
237834,
240045,
241342,
245325,
245625,
246182,
246183,
246951,
246959,
246960,
247934,
250086,
255685,
259018,
259020,
259468,
259469,
259470,
259472,
261373,
261374,
263911,
264597,
265272,
265296,
265338,
265769,
266020,
266315,
266971,
267047,
267584,
267790,
268641,
268737,
271772,
271966,
272000,
272048,
272943,
273011,
274184,
276853,
278885,
279780,
279784,
281864,
281865,
284396,
288500,
289567,
291603,
292146,
303204,
319739,
319793,
319801,
320055,
320107,
320296,
320303,
320470,
320479,
320760,
320765,
320795,
323991,
324753,
324847,
325000,
325048,
325306,
325307,
326924,
326950,
326961,
327019,
327042,
327799,
327837,
327838,
327840,
327843,
327846,
327853,
327854,
327855,
327858,
327869,
327874,
327906,
327916,
328066,
328083,
328088,
328102,
328113,
328114,
328116,
328138,
328144,
328147,
328151,
328153,
328156,
328159,
328240,
328244,
328245,
328252,
328340,
328794,
329024,
329039,
329833,
329847,
330126,
330281,
330283,
330291,
330293,
330306,
330321,
330322,
330328,
330441,
330442,
330533,
330534,
330536,
330539,
330876,
331111,
331281,
331298,
331308,
331556,
331560,
331564,
331602,
331996,
332297,
332465,
333039,
333048,
333052,
333055,
333566,
333569,
333572,
333591,
333594,
333596,
334105,
334841,
336032,
336072,
336173,
336174,
336175,
336565,
336589,
337226,
338326,
339337,
339611,
340614,
342642,
343544,
343545,
344586,
345664,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
351347,
351592,
351610,
351616,
352375,
352395,
352931,
430140,
432105,
432484,
434614,
434731,
434867,
435002,
447109,
450171,
458024,
471283,
473382,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1234346,
1257108,
1282597,
1282926,
1283765,
1283768,
1292394,
1294259,
1316603,
1316605,
1316607,
1316608,
},
["Invocar Piedras de la Creación"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["Invocar a Sharazaan"] = {
181029,
},
["Invocar a Tirion Vadín"] = {
181032,
},
["No interactuable"] = {
181033,
},
["Marcar Daglop 1"] = {
181035,
},
["Marcar Daglop 2"] = {
181036,
},
["Marcar Daglop 3"] = {
181037,
},
["Marcar Daglop 4"] = {
181038,
},
["Piedra de hogar cosmética"] = {
181040,
1220723,
},
["Vínculo de la falla"] = {
181054,
},
["Transferencia de línea Ley"] = {
181055,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
