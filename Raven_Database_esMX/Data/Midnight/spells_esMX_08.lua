local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Boleadoras explosivas"] = {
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
["Justicia para Thrall: fin de la cinemática 01 -sanar por completo"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["Hoja de destrucción"] = {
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
["Bendición del líder"] = {
168947,
},
["Larry prueba la polimorfia saberon"] = {
168949,
},
["Visual de Colisión violenta"] = {
168951,
},
["Cinemática de Hacia el portal"] = {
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
["Tótem de tierra sagrado"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["Invocar un ciudadano"] = {
168973,
},
["Falla de Zep"] = {
168974,
},
["Cría marina"] = {
168977,
},
["Reshad"] = {
168978,
},
["Ráfaga demoníaca"] = {
168985,
},
["Botín de recompensa"] = {
168990,
},
["Marcar Aggra"] = {
168991,
},
["Sin retirada"] = {
168992,
},
["Muerte del Guerrero"] = {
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
["Tormenta de Fuego V2 Periódico"] = {
168996,
},
["Torrente de espadas"] = {
169000,
169001,
169002,
169004,
169007,
},
["Marcar héroes de la Horda"] = {
169003,
169337,
},
["Estrella de hierro"] = {
169005,
169006,
},
["Explosión de Fuego vil"] = {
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
},
["Invocar familiar de fuego vil"] = {
169021,
178577,
},
["Invocar familiar Llama de las Sombras"] = {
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
["Asiento eyectable explosivo"] = {
169032,
},
["Paracaídas del asiento eyectable"] = {
169034,
},
["Nova Llama de las Sombras"] = {
169035,
169036,
},
["Prototipo de meca-jarly"] = {
169037,
},
["Gran bota Roca Negra"] = {
169041,
},
["Erupción de la estrella de hierro"] = {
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
["Portando bomba nociva"] = {
169049,
},
["Portando bomba de humo"] = {
169050,
},
["Portando bomba psíquica"] = {
169051,
},
["Misión de rastreo - Ataque a fortaleza - Esconder al viejo Baros / Espina / Piedraluz"] = {
169052,
},
["Portando bomba cegadora"] = {
169053,
},
["Limpiar misión de rastreo - Ataque a fortaleza - Esconder al viejo Baros / Espina / Piedraluz"] = {
169054,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Completar misión - Misión de rastreo - Ataque a fortaleza - Ver NUEVA piedraluz, espina de lobo"] = {
169057,
},
["Cancela Marcado para morir"] = {
169065,
},
["Cosmetic - Archaeology"] = {
169068,
},
["Run to Group Credit"] = {
169070,
},
["Cancela Tromba"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["Piñón de bloqueo Grasenlace"] = {
169076,
},
["El magnífico aparato de Morden"] = {
169077,
},
["Piezas de resorte de engranaje"] = {
169080,
178242,
},
["Pinturas de guerra"] = {
169081,
178240,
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
["Cofre de impacto del veneno"] = {
169099,
},
["Sangre reanimadora"] = {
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
["Génesis de azotador"] = {
169125,
337558,
337561,
},
["Piernas saltarinas"] = {
169133,
169137,
169138,
},
["Residuo de Glotón saltador"] = {
169134,
},
["Glotón saltador"] = {
169135,
},
["Salto del anacoreta"] = {
169139,
},
["Crea una escala de cuerda"] = {
169141,
},
["Visual de escala de cuerda"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["Te doy la bienvenida a Ashran"] = {
169144,
169146,
},
["Portal de Ventormenta"] = {
169147,
},
["Zambullida pútrida"] = {
169148,
169149,
169150,
},
["Aguijón electrificado"] = {
169152,
},
["Invocar un pícaro Llama de las Sombras"] = {
169153,
},
["Invocar un tramposo Fuego vil"] = {
169154,
},
["Invocar un tramposo ardiente"] = {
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
["Prueba del hechizo En todo lugar de Jeremy"] = {
169160,
},
["Herido y echado"] = {
169161,
},
["El jugador daña a Puño Negro"] = {
169162,
},
["Escena de machaque magnaron"] = {
169173,
},
["Fuerza al jugador a infligir daño final a Puño Negro"] = {
169176,
},
["Escena de salida ogron"] = {
169181,
},
["Gas venenoso"] = {
169182,
169186,
171871,
175187,
1294797,
},
["Objeto de cuero 1"] = {
169193,
},
["Objeto de cuero 2"] = {
169194,
},
["Examinando cuerpo"] = {
169195,
},
["Torre de aniquilación D"] = {
169198,
169199,
},
["Lobos espina fuera"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["Semilla de Tomen tierno - Venta"] = {
169213,
},
["Prole Miramuerte"] = {
169220,
},
["Llamando a Caragolpeada"] = {
169222,
},
["Achievement - Check Militaristic, Expansionist"] = {
169226,
169227,
},
["Marcar final de Durotan"] = {
169228,
},
["Poder de la Horda"] = {
169230,
},
["Lanza de trueno"] = {
169232,
},
["Prisión de tiempo"] = {
169235,
},
["Headbutt (Cosmetic)"] = {
169236,
169238,
169239,
},
["El chamán mata al combatiente invocado"] = {
169242,
169243,
169245,
},
["Invocar - Azuka Filofurioso"] = {
169244,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancel Dummy Aura - Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169253,
},
["Bandera de botas de Tanaan"] = {
169254,
},
["Bandera de anillo de Tanaan"] = {
169255,
},
["Bandera de manos de Tanaan"] = {
169256,
},
["Bandera de muñeca de Tanaan"] = {
169257,
},
["Germinar filoglorieta"] = {
169265,
169266,
169306,
169320,
},
["Desfibrilador hipercargado 9000-XL"] = {
169268,
},
["Trepa telaraña"] = {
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
["Demolisher Volley Cosmetic"] = {
169282,
169285,
169286,
},
["Bestia quemada"] = {
169283,
},
["Crecimiento revitalizador"] = {
169287,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["Armadura exoesquelética neumática"] = {
169292,
},
["Portal: lanza de guerra"] = {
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
["Aturde a Durotan"] = {
169305,
169450,
},
["Garrison - Attack - Primals - Spawn Plant Visual Spawn"] = {
169313,
},
["Forcecast Summon Orc Ancestor"] = {
169315,
},
["Reproducir el primer hechizo de adivinación de Khadgar"] = {
169316,
},
["Invocar ancestro orco"] = {
169321,
},
["Descender - Haz"] = {
169326,
},
["Invocar ogro anciano"] = {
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
["Palmatierra"] = {
169331,
169332,
},
["Justicia para Thrall: muerte fingida de Garrosh"] = {
169333,
},
["Tierra desquebrajada"] = {
169334,
169342,
169343,
},
["Salvar armadura"] = {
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
["Machaque de la victoria"] = {
169344,
},
["Pilar vil"] = {
169350,
},
["Pincho vil"] = {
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
},
["Intrépidos Desi y Pug"] = {
169353,
},
["Flor musical"] = {
169355,
},
["Serenata Cantaflor pura"] = {
169356,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["Bendición de los Naaru"] = {
169365,
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["Picadura venenosa"] = {
169376,
256468,
366418,
},
["Vainitas mordedoras"] = {
169378,
},
["Visual de Escudo de roca"] = {
169379,
169380,
169381,
226238,
226239,
226240,
},
["Salvas gaseosas"] = {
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
195428,
195430,
195432,
195433,
195434,
195435,
195444,
195445,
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
386093,
},
["Liberar a Formapiedra"] = {
169386,
},
["Sombrero de hechicero en entrenamiento"] = {
169394,
},
["Invocar a Kairoz (Jefe)"] = {
169396,
},
["Teletransporte de formapiedras"] = {
169397,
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
["Clamando"] = {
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
},
["Misil rompedor de asedio"] = {
169427,
},
["Objeto de carne 1"] = {
169434,
},
["Objeto de carne 2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
179295,
233282,
236418,
256010,
284473,
288127,
292109,
301486,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
367495,
367529,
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
["Objeto de piel 1"] = {
169437,
},
["Objeto de piel 2"] = {
169438,
},
["Erupción nociva"] = {
169445,
174921,
175997,
177145,
},
["Alas de las Sombras"] = {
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
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.00"] = {
169460,
},
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.25"] = {
169461,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Male"] = {
169462,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Female"] = {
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
["Mapa de estrellas"] = {
169468,
177938,
},
["Summon Khadgar - Upgrade Ring"] = {
169473,
},
["Destruir el cañón"] = {
169474,
},
["Canalizar Sombras"] = {
169475,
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
211662,
297147,
297162,
297168,
297177,
297178,
298274,
298275,
1284613,
},
["Dejando hojas"] = {
169494,
169495,
169497,
},
["Grito ensordecedor"] = {
169498,
191527,
},
["Escena del público"] = {
169501,
},
["Habla con Gurgthock"] = {
169505,
179941,
},
["Crédito por muerte: Damek Barbaflorida"] = {
169506,
},
["Potenciado con sangre"] = {
169507,
273568,
},
["Imbuir paño"] = {
169508,
170566,
},
["Iniciar La prueba de fe"] = {
169509,
},
["Revisión de engendro"] = {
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
["Interrumpe el encanto de Escarcha."] = {
169515,
},
["Invocar a Torag Furia Pétrea"] = {
169517,
},
["Tromba venenosa"] = {
169519,
169522,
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
["Golpe de ola explosiva"] = {
169569,
},
["Garrison - Attack - Primals - Leaf Blow"] = {
169573,
},
["Aniquilar armadura"] = {
169581,
},
["Destrozo de encantamientos"] = {
169582,
},
["Flecha roja"] = {
169583,
},
["Espinas dentadas"] = {
169584,
},
["Velo Terokk a Vigilancia de la Garra"] = {
169588,
},
["Deshielo efectivo"] = {
169589,
},
["Graznido clamoroso"] = {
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
["Baba resbaladizo"] = {
169595,
169597,
},
["Encuentro con Maraad"] = {
169600,
169646,
},
["Sometido"] = {
169601,
},
["Deagolo"] = {
169605,
},
["Club del dólar plateado"] = {
169606,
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
["Reproducir escena DP"] = {
169627,
},
["Danza de las Sombras"] = {
169629,
169630,
185313,
185422,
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
["Betsi Canastabum"] = {
169654,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Garras venenosas"] = {
169657,
169658,
172734,
177141,
219523,
255754,
},
["Seguidor: Phylarch el Siempreverde"] = {
169659,
169661,
169663,
169664,
},
["Garrosh Intro Horde"] = {
169660,
},
["Reverse Cast Ride Yrel"] = {
169662,
},
["Escudo de llamas"] = {
169665,
209109,
209592,
397387,
470643,
},
["Microdefensor draenei"] = {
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
["Poder ardiente"] = {
169691,
169698,
169700,
},
["Guisado de elekk completo"] = {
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
["Aura escalada de la muchedumbre de Costasur"] = {
169704,
},
["Camuflaje de Filarca"] = {
169713,
},
["Flor espina evasiva"] = {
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
["Terreno volcánico"] = {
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
["Fragmento de la montaña hueco"] = {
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
["Summon Khadgar - Scrying Game"] = {
169745,
},
["Contagio de espora"] = {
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
["Agarre justiciero"] = {
169754,
},
["Seleccionado para ser eliminado"] = {
169759,
},
["Abriendo un cofre de suministros de la Alianza"] = {
169760,
},
["Abriendo un cofre de suministros de la Horda"] = {
169761,
178292,
},
["Teletransporte: Muelles de Hierro"] = {
169763,
},
["Teletransporte: Auchindoun"] = {
169764,
},
["Teletransporte: Trecho Celestial"] = {
169765,
},
["Teletransporte: Depósito Riel Siniestro"] = {
169766,
},
["Teletransporte: Puesto de avanzada de Crecimiento Excesivo"] = {
169767,
},
["Teletransporte: Cementerios de Sombraluna"] = {
169768,
396131,
},
["Teletransporte: Cumbre de Roca Negra superior"] = {
169769,
},
["Teletransporte: Gran Magullador"] = {
169770,
},
["Teletransporte: Fundición de Roca Negra"] = {
169771,
},
["Limpiar teletransporte"] = {
169772,
169773,
169977,
169978,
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
169913,
},
["Tajo de pata"] = {
169779,
},
["Cosmetic - HoldBow and Shoot C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["Grupo"] = {
169785,
247167,
},
["Atacar a mayor amenaza"] = {
169791,
},
["La prueba de campeones: abandonar"] = {
169794,
},
["Alcanza el teletransporte"] = {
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
["Teletransporte bajo elevador"] = {
169799,
169800,
},
["Disminución de control"] = {
169801,
},
["Escala 300%"] = {
169802,
},
["Estallido solar"] = {
169810,
313021,
},
["Copia la imagen en el objetivo"] = {
169817,
},
["Spore Image Spawn Spell"] = {
169818,
169819,
169820,
169821,
169822,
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
["Mordisco congelado"] = {
169847,
169848,
169850,
},
["Recuperar pertenencias"] = {
169853,
},
["Infección de espora"] = {
169854,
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
["Summon Podlings - 0"] = {
169864,
},
["Enfermedad de transformación"] = {
169869,
},
["Aura del vacío oscura"] = {
169870,
},
["Autodeflagración del vacío"] = {
169871,
},
["Invocar a Pepi"] = {
169875,
},
["Cosmetic Void Omni"] = {
169882,
},
["Hechizo de engendro de imagen de espora"] = {
169884,
},
["Evolución de espora"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["El ojo que todo lo ve"] = {
169902,
185295,
},
["Barricada de aniquilación de la Alianza"] = {
169904,
},
["Barricada de aniquilación Garrosh de la Alianza"] = {
169907,
},
["Torre de aniquilación A de la Alianza"] = {
169908,
},
["Torre de aniquilación B de la Alianza"] = {
169909,
},
["Torre de aniquilación D de la Alianza"] = {
169910,
},
["Demolisher Volley Alliance Cosmetic"] = {
169911,
169912,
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
["Peletería de Draenor"] = {
169925,
264588,
264589,
},
["Joyería de Draenor"] = {
169926,
264544,
264545,
},
["Sosteniendo carne"] = {
169927,
},
["Override Interact Radius - 10 Yards"] = {
169928,
},
["Flagelo forestal"] = {
169929,
169930,
277482,
},
["Crear fragmentos de Tectus"] = {
169931,
},
["Reagrupar Alianza"] = {
169934,
},
["Defensor mutado"] = {
169935,
},
["Bastón de Orukai"] = {
169936,
},
["Aturdir a Yrel"] = {
169937,
},
["Marcar héroes de la Alianza"] = {
169938,
},
["Marcar final de Yrel"] = {
169939,
},
["Depurar fases"] = {
169940,
},
["Marcar a Yrel"] = {
169941,
},
["Corriente vil"] = {
169943,
184162,
184165,
},
["Bastón de Oru'kai."] = {
169944,
},
["Agrandamiento fúngico"] = {
169945,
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
["Sosteniendo pluma"] = {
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
["Municiones de la Horda de Hierro"] = {
169964,
},
["Vaina de polen destruida"] = {
169965,
},
["Extracción temporal"] = {
169970,
},
["Interrumpe el encantamiento de tiempo en el objetivo"] = {
169973,
},
["Entrar a la máquina topo"] = {
169974,
169975,
169983,
170105,
170110,
176639,
176641,
},
["Poderío de la Alianza"] = {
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
["Seguidor: Almirante Taylor"] = {
169987,
169991,
},
["Interrumpe el lanzamiento del encantamiento de tiempo"] = {
169990,
},
["Anomalía temporal de Orukai"] = {
169996,
},
["Fortaleza - Ataque - Primigenios - Inicio de defensor mutado"] = {
169999,
},
["Cosmetic Ice Thrower"] = {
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
["Captivo"] = {
170010,
},
["Cristal de almas"] = {
170011,
171966,
},
["Come fruta"] = {
170013,
1285000,
},
["Polen del bulbo brillante"] = {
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
["Escape de Filarca"] = {
170034,
},
["Haz de Orbe de ritual de sangre"] = {
170044,
187398,
},
["Fortaleza - Ataque - Primigenios - Muerte del defensor mutado"] = {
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
["Intercalado de dinamita"] = {
170055,
},
["Horde 01 Currency Turn-in Everything"] = {
170057,
},
["Override Interact Radius - 7 Yards"] = {
170060,
},
["Override Interact Radius - 6 Yards"] = {
170064,
},
["Override Interact Radius - 8 Yards"] = {
170065,
},
["Override Interact Radius - 9 Yards"] = {
170066,
},
["Canal de runa"] = {
170070,
170071,
170072,
170073,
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
["Runa del bastión violeta de encarcelamiento"] = {
170076,
},
["Invocar tocón"] = {
170079,
258413,
},
["Invocar un tripulante"] = {
170082,
},
["Polen de la orquídea de fuego"] = {
170083,
170084,
170085,
},
["Conocimiento comprobado"] = {
170086,
},
["Efecto estatua"] = {
170087,
186895,
187967,
},
["Cadena derecha de Durn"] = {
170088,
171392,
},
["General Trigger 5"] = {
170089,
258642,
321879,
},
["Forzar al invocador a activar evento"] = {
170090,
},
["Cadena de Durn liberada"] = {
170093,
},
["Invocar a Kimzee"] = {
170096,
},
["¡Carrera de contrabando!"] = {
170097,
170108,
},
["Invocar bólido"] = {
170100,
},
["Transición de Kimze"] = {
170101,
},
["Cetro de Oru'kai"] = {
170103,
},
["Anomalía de Escarcha de Orukai"] = {
170104,
},
["Cetro de Orukai"] = {
170106,
},
["Cadena izquierda de Durn"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Aura de objetivo invisible"] = {
170115,
},
["Durn machaca orcos"] = {
170130,
},
["Pera draénica"] = {
170131,
},
["Enforce LOD 1"] = {
170133,
},
["Enforce LOD 2"] = {
170134,
},
["Polvo de gema"] = {
170140,
},
["Aura de rastreo de Duna"] = {
170142,
},
["Considerando el bloque de hielo"] = {
170144,
},
["Aceite de Hoja de las Sombras"] = {
170145,
},
["Genérico - Escala de PNJ de -50%"] = {
170147,
},
["Interrumpe el lanzamiento del encanto de Escarcha"] = {
170149,
},
["Roca rompeánima"] = {
170151,
172371,
},
["Explosión de Hoja de las Sombras"] = {
170152,
},
["Lava babosa"] = {
170153,
},
["Raíz de Durn"] = {
170154,
},
["Canal de hielo"] = {
170157,
},
["Alimentar a los lobos del vacío"] = {
170158,
170168,
},
["Lamer"] = {
170159,
411409,
},
["Duna regresa con su padre"] = {
170160,
},
["Spore Colony Cosmetic"] = {
170165,
170166,
170172,
},
["Desaparecer Duna"] = {
170167,
},
["Ancestro petrificado"] = {
170169,
},
["Listo para triturar"] = {
170174,
},
["Destrozar canal"] = {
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
["Conocimiento en clima frío"] = {
170184,
},
["Conductor de objetivo mortal"] = {
170186,
},
["Giro desgarrador"] = {
170196,
217235,
251936,
256476,
260025,
273622,
275011,
1223077,
},
["Summon Khadgar - Ring Upgrade"] = {
170197,
170589,
},
["Proximidad del santuario"] = {
170198,
},
["Acuerdo de comercio"] = {
170200,
},
["Estocada siniestra"] = {
170201,
},
["Aura de Escarcha de Oru'kai"] = {
170203,
},
["Descarga de Escarcha de Oru'kai"] = {
170209,
},
["Cancela Visión de las Sombras"] = {
170210,
},
["Descarga Arcana de Oru'kai"] = {
170212,
},
["Aura temporal de Oru'kai"] = {
170213,
},
["Implosión de sombra"] = {
170215,
},
["Desintegración de leñador"] = {
170217,
},
["Oscuridad extendida"] = {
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
["Reproducir Leyendas de Azeroth"] = {
170229,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["Reproducir La Legión Ardiente"] = {
170232,
},
["Reproducir La Cólera del Rey Exánime"] = {
170233,
},
["Reproducir Devastación"] = {
170234,
},
["Reproducir El Corazón de Pandaria"] = {
170257,
},
["Reproducir Asedio de Mundos"] = {
170264,
},
["Reproducir Ventormenta"] = {
170265,
},
["Reproducir Mareas Altas"] = {
170266,
},
["Cerdos"] = {
170267,
},
["Chispa de odio el Pequeño"] = {
170268,
},
["Engendro abisal, Engendro del Engendro abisal"] = {
170269,
},
["Ikky"] = {
170270,
177399,
},
["Alevín del cielo"] = {
170271,
},
["Diente de león aterrador"] = {
170272,
},
["Cría de hidra"] = {
170273,
},
["Cachorro de fantasma Lobo Gélido"] = {
170274,
},
["Ojo de observación"] = {
170275,
234155,
},
["Alma de la Forja"] = {
170276,
177169,
},
["Hijo de Sethe"] = {
170277,
},
["Sirviente de Demidos"] = {
170278,
},
["Terror de pozas"] = {
170279,
},
["Comemenas"] = {
170280,
},
["Cachorro Lobo Gélido"] = {
170281,
},
["Triturapiedras"] = {
170282,
},
["Prole vigilavelo"] = {
170283,
},
["Vaca pigmea (G4BC)"] = {
170284,
},
["Cazador de frutas"] = {
170285,
},
["Avispa ósea"] = {
170286,
},
["Cría de río albina"] = {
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
["Cielo Bo"] = {
170292,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["Crear una caja bum"] = {
170296,
},
["Pisotón doble"] = {
170299,
},
["Pisotón de tocón"] = {
170300,
},
["Pisotear tocón"] = {
170302,
},
["Void Phase Screen Effect"] = {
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
176838,
178710,
},
["Sierra Grommash"] = {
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
["Muñeco de Curar infección"] = {
170321,
},
["¡+5 de munición!"] = {
170323,
172874,
},
["¡+15 de munición!"] = {
170324,
},
["Giro con guadaña"] = {
170325,
},
["Horde 02 Currency Turn-in Everything"] = {
170326,
265113,
},
["Horde 03 Currency Turn-in Everything"] = {
170327,
},
["Horde 04 Currency Turn-in Everything"] = {
170328,
},
["Gorgrond - Mill Treasure Barrier - A - Riding Shredder Check"] = {
170329,
},
["Alliance 01 Currency Turn-in Everything"] = {
170330,
},
["Alliance 02 Currency Turn-in Everything"] = {
170331,
},
["Alliance 03 Currency Turn-in Everything"] = {
170332,
},
["Alliance 04 Currency Turn-in Everything"] = {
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
["Invocar a Hanuk (Pináculos)"] = {
170340,
},
["Invocar a Kuruk (Sombraluna)"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["Horde 00 Currency Turn-in Everything"] = {
170343,
},
["Máscara Riecráneos"] = {
170345,
},
["Martillo de botín"] = {
170346,
},
["Can del Núcleo"] = {
170347,
},
["Consumiendo nada"] = {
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
["Giro de zarza"] = {
170369,
},
["Invocación de carro"] = {
170370,
},
["Ira terránea"] = {
170374,
170377,
170379,
391632,
451837,
455564,
},
["Usar chakrams"] = {
170378,
},
["[DND]Aumentar habilidad en alquimia"] = {
170380,
},
["Invocar a Rakthoth"] = {
170382,
},
["La sublevación de la flora"] = {
170383,
},
["Forcecast Summon Ore Protector"] = {
170384,
},
["Recargando teletransportador..."] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["Pájaro bebé: evento de finalización"] = {
170387,
},
["Invocar a Disparaespinas Cañada Umbría"] = {
170388,
},
["Invocar a Escupidora Cañada Umbría"] = {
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
["Crédito de misión Los diamantes son para siempre"] = {
170399,
},
["Tirón de vid"] = {
170400,
170404,
},
["Grillete de alma"] = {
170402,
321005,
321006,
321010,
321952,
},
["Poción de salud de Ashran"] = {
170403,
},
["Llamado de sangre de Marak"] = {
170405,
},
["Mensajero cohete personal"] = {
170406,
},
["Item - Mage T17 Frost 4P Proc Driver"] = {
170408,
},
["Aliento de espora"] = {
170411,
},
["Deflagración de la cápsula"] = {
170412,
},
["Tótem hediondo"] = {
170414,
170416,
170417,
170426,
174845,
},
["Tajo malvado"] = {
170418,
},
["Conversación de Durotan"] = {
170419,
},
["Espora cubierta"] = {
170421,
},
["Aspecto de asesino de árboles"] = {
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
["Soltarse"] = {
170436,
394408,
},
["Crear fragmento luminoso"] = {
170440,
},
["Pilón de arconita"] = {
170441,
},
["Crear cristal temporal"] = {
170443,
},
["Aro de humo"] = {
170445,
172847,
419731,
419829,
},
["Rollo de vapor"] = {
170448,
170449,
170464,
170475,
170483,
172351,
},
["Reclutar a Sappy"] = {
170451,
},
["Grabadora de LeBlanc"] = {
170453,
178408,
},
["Destrozar arconita"] = {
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
["Cristal de arconita"] = {
170461,
170462,
},
["Tajo carmesí"] = {
170465,
190133,
},
["Justicia para Thrall: invocar flecha de golpe Grito de Guerra"] = {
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
["Justicia para Thrall: flecha de golpe Grito de Guerra 01"] = {
170471,
},
["Efecto de pantalla del Elixir de Sombras"] = {
170472,
},
["Justicia para Thrall: flecha de golpe Grito de Guerra 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["Giro entrópico"] = {
170480,
312831,
312832,
312836,
},
["Justicia para Thrall: flecha errada de Grito de Guerra"] = {
170492,
},
["Sujeto al honor"] = {
170493,
},
["Frasco de conquista"] = {
170494,
},
["Fusta veloz"] = {
170495,
},
["Grupo de granadas"] = {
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
["Fortaleza - Reserva de mascotas"] = {
170506,
},
["Justicia para Thrall: invocar flecha errada de Grito de Guerra"] = {
170513,
},
["Niebla nociva"] = {
170515,
170519,
265680,
265682,
325836,
326574,
326629,
327100,
},
["Visual de muñeco de Barov"] = {
170516,
},
["Gafas de rayos X endebles"] = {
170522,
},
["Conductor del espíritu feral Viento Furioso"] = {
170523,
},
["Visión de rayos X"] = {
170524,
170525,
177609,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["Deflagración N.U.K.U.L.A.R."] = {
170529,
},
["Poción arremolinada de Ashran"] = {
170530,
},
["Invocar protector de hierbas hierbaescarcha"] = {
170531,
},
["Destreza de Ashran"] = {
170532,
170535,
170536,
170537,
170538,
},
["Criatura - Fracaso 95"] = {
170534,
},
["Invocar protector de hierbas epilobio"] = {
170539,
},
["Forcecast Summon Fireweed Herb Protector"] = {
170540,
},
["Invocar protector de hierbas borraja"] = {
170541,
},
["Forcecast Summon Starflower Herb Protector"] = {
170542,
},
["Invocar protector de hierbas orquídea de Talador"] = {
170543,
},
["Forcecast Summon Talador Orchid Herb Protector"] = {
170544,
},
["Invocar protector de hierbas atrapamoscas de Gorgond"] = {
170545,
},
["Forcecast Summon Gorgond Flytrap Herb Protector"] = {
170546,
},
["Invocar protector de hierbas florflechada de Nagrand"] = {
170547,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector"] = {
170548,
},
["Seguidor: Alexi Barov"] = {
170550,
},
["Seguidor: Weldon Barov"] = {
170551,
},
["Crea cobre"] = {
170552,
},
["Suero milagroso de Krixel"] = {
170553,
170554,
},
["Bengala de Penny"] = {
170555,
},
["Sombras fluidas"] = {
170558,
},
["Batería de almas"] = {
170559,
170561,
170576,
},
["Trigger Creature Special 5 Sec"] = {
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
["Puntapié de huevo"] = {
170568,
170570,
},
["Huevado"] = {
170569,
},
["Visual de Hojarruna congelada"] = {
170575,
},
["Llamado de roca"] = {
170577,
170603,
170606,
},
["Sombras descuartizadoras"] = {
170578,
},
["Barrera oscura"] = {
170580,
365890,
445013,
472504,
472505,
},
["Fingir muerte (sin caer)"] = {
170581,
},
["Naturaleza de explosión de polvo"] = {
170582,
},
["Reproducir escena de Penny"] = {
170583,
},
["Aceleración de hoja"] = {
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
["Bengala de auxilio"] = {
170591,
170593,
285052,
},
["Estilo del Maestro"] = {
170595,
},
["Invocar a Altauur"] = {
170600,
},
["Llamar a leñadores"] = {
170601,
},
["Summon Khadgar - Garona Scene"] = {
170609,
},
["Invoca a Alexi Barov y a campesinos"] = {
170611,
},
["Invocar al maestro de peones/leñadores"] = {
170612,
},
["Visual de bengala de auxilio"] = {
170613,
170649,
},
["Desertor de mascotas"] = {
170616,
},
["Consumo del Vacío"] = {
170617,
177307,
1227351,
1255168,
},
["Yugo maléfico"] = {
170619,
235155,
1261149,
1261153,
1279659,
},
["Reducción de personal del activador de área"] = {
170623,
},
["Garrison - Attack - Shadowmoon - Summoning Circle 1"] = {
170626,
},
["Gloria de los Señor del Trueno"] = {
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
["Chillidos de almas"] = {
170633,
},
["0Garrison - Attack - Shadowmoon - Building Void Vortex"] = {
170634,
},
["Arrastrado cadáver"] = {
170638,
},
["Misiones de Penny completadas"] = {
170641,
},
["Misiones de Glirin completadas"] = {
170642,
},
["Cazador de cabezas"] = {
170644,
170645,
},
["Quebrándote"] = {
170648,
},
["Orbe del vacío"] = {
170657,
170660,
216455,
216479,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["Lanzamiento de agua"] = {
170668,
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
["Canal del Vacío"] = {
170677,
},
["Cadena de salva"] = {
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
["Play Anim Kit Mill Treasure Obstacle"] = {
170692,
},
["Crear cargamento de hierbas"] = {
170693,
178655,
},
["Crear cargamento de minería"] = {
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
["Pendiente de taladita resplandeciente"] = {
170716,
},
["Pendiente de taladita cambiante"] = {
170717,
},
["Pendiente de taladita susurrante"] = {
170718,
},
["Taladita de Golpe crítico"] = {
170719,
},
["Taladita de Celeridad"] = {
170720,
170722,
},
["Taladita de maestría"] = {
170721,
},
["Taladita de Versatilidad"] = {
170723,
},
["Taladita de Aguante"] = {
170724,
},
["Taladita de Golpe crítico superior"] = {
170725,
},
["Taladita de Celeridad superior"] = {
170726,
},
["Taladita de maestría superior"] = {
170727,
},
["Taladita de celeridad superior"] = {
170728,
},
["Taladita de Versatilidad superior"] = {
170729,
},
["Taladita de Aguante superior"] = {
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
339971,
405933,
405934,
1246230,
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
["Activador de huevo goren"] = {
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
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Beber frasco"] = {
170770,
},
["Visual de Hojenjambre"] = {
170771,
},
["Lar el Calamar"] = {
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
["Liberando tromba"] = {
170786,
},
["Anillo de las promesas rota"] = {
170788,
},
["Visual de Corteza sombría"] = {
170789,
},
["Teletransportarse al Valle Sombraluna"] = {
170790,
},
["Sana al objetivo herido."] = {
170791,
},
["Copia de esencia"] = {
170793,
170795,
170797,
},
["Invocar un arakkoa bajonato"] = {
170798,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandonar la misión Rescate rylak (Nidal Marea Oscura)"] = {
170805,
},
["Protección de Chi-Ji"] = {
170808,
},
["Libera a un marginado arakkoa"] = {
170810,
},
["Charco de pestilencia"] = {
170811,
170812,
170867,
170868,
},
["Transportador de estandarte de la Horda de Hierro"] = {
170814,
},
["Invoca anillos"] = {
170815,
170817,
},
["Cortador está cerca"] = {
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
["Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170822,
},
["Anillo llameante"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
},
["Paranoia de Zorkra"] = {
170830,
},
["Soplo de Talador"] = {
170833,
},
["Ilusión de reptador de magma"] = {
170839,
},
["Función de empuje ajustada a uno mismo"] = {
170841,
},
["Deshidratado"] = {
170842,
},
["Desecado"] = {
170843,
228105,
},
["Item - Druid WoD PvP Feral 2P Bonus"] = {
170848,
},
["Beso con celos"] = {
170852,
},
["Item - Druid WoD PvP Restoration 2P Bonus"] = {
170853,
},
["Item - Paladin WoD PvP Holy 2P Bonus"] = {
170860,
},
["Discutir muerte"] = {
170861,
},
["10 hechizos de victoria de anillo"] = {
170862,
},
["25 hechizos de victoria de anillo"] = {
170863,
},
["50 hechizos de victoria de anillo"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["Alas flameantes"] = {
170869,
},
["Erupción acuática"] = {
170872,
},
["Descarga podrida"] = {
170873,
269897,
273514,
339934,
414945,
1221970,
},
["Grasa luminosa"] = {
170875,
170876,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["Soplo del vacío"] = {
170878,
215797,
215798,
401448,
401449,
407823,
},
["Cambio de sombra"] = {
170879,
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
["+4 en Pesca"] = {
170885,
},
["Hilo de pescar de la suerte de Rook"] = {
170886,
},
["Ofrecer alma"] = {
170887,
},
["Fauces que pulverizan"] = {
170889,
170890,
170891,
},
["Piedra del hechicero de Ango'rosh"] = {
170895,
},
["Potenciación de piedra"] = {
170896,
170897,
},
["2H Golpe cuerpo a cuerpo"] = {
170899,
},
["Comida y bebida"] = {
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
462177,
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
["Almuerzo sabroso de Talador"] = {
170908,
},
["Vuelo del puesto de avanzada a los Engranajes Silbapellizco"] = {
170911,
170912,
},
["Death Cosmetic"] = {
170929,
276274,
},
["Death Cosmetic Buff"] = {
170930,
},
["Envuelto en telarañas."] = {
170932,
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
["Bebida saberon"] = {
170937,
},
["Invocar a Khadgar (Tanque)"] = {
170938,
},
["Invocar a Cromi (Sanaciones)"] = {
170939,
},
["Pelea contra la maestra Aura - DPS"] = {
170940,
},
["Despejar engendros"] = {
170941,
},
["Derribar piedra rúnica"] = {
170943,
171449,
},
["Transformar en una efigie de ilusión"] = {
170944,
},
["Invocar transición de Raastok"] = {
170945,
},
["Llamada del Caminante del tiempo"] = {
170946,
},
["Animación de Invocación de Kairoz"] = {
170951,
},
["Marcar Cortador"] = {
170959,
},
["El tiempo de nuestra parte"] = {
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
["La manada"] = {
170970,
170976,
},
["La Distorsión"] = {
170971,
},
["El Bárbaro"] = {
170972,
},
["Distorsión del rocío"] = {
170973,
},
["Victory Cleanup"] = {
170977,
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
["Fight Master Aura - HEALS"] = {
170989,
},
["Fight Master Aura - TANK"] = {
170990,
},
["Sangre de Sethe"] = {
170991,
},
["El tiempo sana todas las heridas."] = {
170994,
171004,
},
["Una enmendadura en el tiempo"] = {
171001,
171003,
},
["General Trigger 6"] = {
171007,
179206,
179396,
259270,
},
["Forzar al invocador a activar evento 6"] = {
171008,
},
["Crecimiento de malignidad"] = {
171009,
171010,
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
["Crecimiento vigorizante"] = {
171013,
171016,
},
["Estado de bólido destrozado"] = {
171015,
},
["Armadura de los archimagos"] = {
171019,
},
["Machaque fúngico"] = {
171020,
},
["Antorcha mágica"] = {
171021,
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
["Grito de guerra férreo"] = {
171036,
173042,
},
["Carga abrasadora"] = {
171037,
171038,
171040,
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
["Tromba aclaradora"] = {
171039,
},
["Estocada de empalamiento"] = {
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
["Calor creciente"] = {
171063,
234573,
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
["Fuegos artificiales de Serpiente"] = {
171074,
171083,
171100,
171101,
},
["Cancela Escudo entrópico"] = {
171075,
},
["Revivir mascotas de duelo mejorado"] = {
171081,
},
["Unirse a El Vacío"] = {
171088,
171089,
171091,
},
["Clear"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
},
["Globo de agua"] = {
171102,
171106,
225183,
},
["Fuego negro"] = {
171103,
},
["Revierte el lanzamiento de Copia de lista negra al objetivo"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
171109,
},
["Pilar de llamas"] = {
171110,
171111,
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
["Agregar Aura de ataque"] = {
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
["Conversación de Duna y Heaphest"] = {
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
["Cerrojo sombrío"] = {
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
["Cielos del vacío"] = {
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
["Vides aplastantes"] = {
171159,
},
["Invoca a Weldon Barov y a campesinos"] = {
171160,
},
["Enfoque sagrado"] = {
171162,
},
["Trineo de madera rojo"] = {
171164,
192060,
},
["Incandescencia mustia"] = {
171166,
171168,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["La tormenta de fuego"] = {
171170,
},
["Ascuas inmoladoras"] = {
171171,
171174,
171177,
171179,
171181,
171200,
},
["Antídoto para el veneno"] = {
171173,
},
["Libertador alegre"] = {
171182,
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["Moho de Babosa tóxica aplastado"] = {
171191,
},
["Seguidor: vinculadora de almas Tuulani"] = {
171192,
},
["Infierno absoluto"] = {
171194,
171196,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["Maldición retorcida"] = {
171197,
171486,
171488,
1310017,
},
["Seguidor: Aeda Alba Brillante"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["Pellejo removido."] = {
171204,
},
["Cargar cajón"] = {
171209,
},
["Seguidora: Defensora Illona"] = {
171221,
},
["Ramo de retoño místico"] = {
171222,
},
["Efecto de portal: Peñón Devastado, Horda"] = {
171229,
},
["Summon Kenos - Mid Point Cosmetics"] = {
171230,
},
["Pergamino cuenta cuentos"] = {
171234,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Seguidor: Ahm"] = {
171244,
},
["Pergamino de invisibilidad"] = {
171245,
255878,
},
["Pergamino del portal del pueblo"] = {
171247,
},
["Efecto de portal: Cabeza de Playa Devastada, Alianza"] = {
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
["Launch Daily Max-Level Choice"] = {
171252,
172141,
},
["Piedra de hogar de la fortaleza"] = {
171253,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Tracking Quest - Shadowmoon Darktide Roost"] = {
171255,
171318,
},
["Lanzar elección: Machacasangre Pirofrío vs. rylak Sombraluna"] = {
171257,
},
["Yelmo de viaje"] = {
171260,
},
["Togas de viaje"] = {
171261,
},
["Pantalones de viaje"] = {
171262,
},
["Yelmo itinerante"] = {
171263,
},
["Túnica itinerante"] = {
171264,
},
["Leotardos itinerantes"] = {
171265,
},
["Juego de cuero renovado"] = {
171266,
},
["Capa bruñida potente"] = {
171267,
},
["Capa bruñida liviana"] = {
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
["Chaleco flexible"] = {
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
["Guardahombros del caminante"] = {
171278,
},
["Yelmo del caminante"] = {
171279,
},
["Leotardos del caminante"] = {
171280,
},
["Guantes del caminante"] = {
171281,
},
["Guerrera del caminante"] = {
171282,
},
["Brazales del caminante"] = {
171283,
},
["Botas del caminante"] = {
171284,
},
["Cinturón del caminante"] = {
171285,
},
["Esencia pulida"] = {
171286,
},
["Esencia pulida superior"] = {
171287,
},
["Bolsa de cuero pulido"] = {
171288,
},
["Bolsa de minería pulida"] = {
171289,
},
["Bolsa de inscripción pulida"] = {
171290,
},
["Arnés para montar"] = {
171291,
},
["Tracking Quest - Frostfire Iron Siegeworks"] = {
171294,
171313,
},
["Tracking Quest - Frostfire Magnarok"] = {
171295,
171314,
},
["Tracking Quest - Shadowmoon Sanctum of Othaar"] = {
171296,
171319,
},
["Tracking Quest - Gorgrond Primal Forest"] = {
171297,
171315,
},
["Tracking Quest - Nagrand Broken Precipice"] = {
171298,
171316,
},
["Tracking Quest - Nagrand Sunspring Watchpost"] = {
171299,
171317,
},
["Tracking Quest - Spires Mushroom Swamp"] = {
171300,
171320,
},
["Tracking Quest - Spires Shadowmoon Cliffs"] = {
171301,
171321,
},
["Tracking Quest - Spires Upper Skettis"] = {
171302,
171322,
},
["Tracking Quest - (GROUP) Gorgrond Blackrock Foundry"] = {
171303,
171308,
},
["Tracking Quest - (GROUP) Nagrand Ring of Blood"] = {
171304,
171309,
},
["Tracking Quest - (GROUP) Talador Shattrath City, West"] = {
171305,
171310,
},
["Tracking Quest - (PVP) Ashran"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["Flema de Sombras"] = {
171329,
},
["Kenos Summon - Cosmetic Vortex"] = {
171330,
},
["Llamas saqueadoras"] = {
171331,
171332,
171335,
},
["Cosmetic - Kenos Summon - MRN"] = {
171337,
},
["Llamar peones"] = {
171338,
},
["Huevo de hidra"] = {
171339,
265554,
},
["Destruir trampa"] = {
171340,
},
["Doblar realidad"] = {
171342,
},
["Negar"] = {
171343,
},
["Hebilla de instancia"] = {
171344,
},
["Item - Mage WoD PvP Arcane 2P Bonus"] = {
171349,
},
["Item - Mage WoD PvP Arcane 4P Bonus"] = {
171351,
},
["Camino de magma"] = {
171352,
},
["Almádena"] = {
171353,
299438,
314611,
},
["Inflamar"] = {
171354,
171430,
},
["Montar sobre vehículo curado"] = {
171356,
},
["Kimzee's Flying Machine - Cured Infected"] = {
171357,
},
["Generic - Anim Replacement Set (Run/Sprint --> Roll)"] = {
171358,
},
["Kimzee's Flying Machine - Cured Infected 2"] = {
171360,
},
["Huevo pintado"] = {
171361,
171363,
171376,
},
["Nube de sulfuro"] = {
171362,
171364,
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
},
["Reemplazar piedra de hogar radiante"] = {
171367,
},
["Fetiche Vinculacrúor"] = {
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
["Puntapié de vainita"] = {
171389,
174732,
},
["Cuero pulido"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["Pinchos de cuerda"] = {
171395,
},
["Entereza demoníaca"] = {
171397,
386617,
},
["Encadenándome a mí mismo"] = {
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
["Invocar pinchos de cuerda"] = {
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
["Interrumpir jugadores canalizando"] = {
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
["Destroy Rope Cosmetic"] = {
171419,
},
["Filete frito en grasa de engranaje"] = {
171421,
},
["Detonación ardiente"] = {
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
["Gronnito Zancacrúor"] = {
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
["Granada altamente explosiva"] = {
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
["Flying Machine Dismount - Rivett"] = {
171450,
},
["Lumber Mill/ Sparring Arena Choice - Choice Change"] = {
171453,
171870,
},
["Cosmetic - Throw Spear"] = {
171455,
},
["Item - Death Knight WoD PvP Blood 4P Bonus"] = {
171456,
},
["El Ojo de Aman'Thul"] = {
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
197514,
197515,
197518,
197520,
205066,
219294,
232215,
235919,
235920,
1302616,
1302618,
1302619,
},
["Invocar a los goblin"] = {
171464,
},
["Tromba de astillas"] = {
171467,
171468,
171469,
},
["Disfraz de \"alquimista loco\""] = {
171470,
},
["Flying Machine Dismount - Kimzee"] = {
171472,
},
["Cristal de vacío sin contenido"] = {
171473,
},
["Maestro de volver a aprender a talar"] = {
171474,
},
["Esencia del vacío"] = {
171477,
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
["Disfraz de \"pequeña estrella\""] = {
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
["Flying Machine Dismount - Rescue 1"] = {
171493,
},
["Item - Druid WoD PvP Guardian 4P Bonus Heal Driver"] = {
171494,
},
["Flying Machine Dismount - Rescue 2"] = {
171495,
},
["Haz de infusión solar con estado de objetivo"] = {
171497,
},
["Invocar espíritus acuáticos"] = {
171498,
171499,
},
["Pollo de matorral"] = {
171500,
},
["Play Client-Side Scene: Bony Xuk vs. Magnaron"] = {
171501,
},
["Sube la escalera"] = {
171502,
},
["Detonación acuática"] = {
171504,
},
["Visual de sombrero de pirata"] = {
171506,
},
["Cosmetic Solar Explosion"] = {
171507,
},
["Rastreando misión - Ataque a fortaleza - Ver el cofre cerrado (Completar misión)"] = {
171508,
},
["Rastreando misión - Ataque a fortaleza - Ver el cofre cerrado (Pasar misión)"] = {
171510,
},
["Completar misión - Donde hay humo..."] = {
171511,
},
["Invocar a Luma"] = {
171512,
},
["6.0 Pet Battles - Pandaren Pet Supplies"] = {
171513,
178508,
},
["Batalla acuática - Piedra de entrenamiento"] = {
171515,
},
["Batalla de dragón murciélago - Piedra de entrenamiento"] = {
171516,
},
["Batalla humanoide - Piedra de entrenamiento"] = {
171517,
},
["Batalla aérea - Piedra de entrenamiento"] = {
171518,
},
["Batalla de los no-muertos - Piedra de entrenamiento"] = {
171519,
},
["Batalla de alimaña - Piedra de entrenamiento"] = {
171520,
},
["Batalla mágica - Piedra de entrenamiento"] = {
171521,
},
["Batalla elemental - Piedra de entrenamiento"] = {
171522,
},
["Batalla mecánica - Piedra de entrenamiento"] = {
171523,
},
["Batalla perfecta - Piedra de entrenamiento"] = {
171525,
},
["Poza de ácido"] = {
171530,
171533,
},
["Invocar ancestro Sombraluna"] = {
171531,
171532,
},
["Puerta de teletransporte 01"] = {
171534,
},
["Puerta de teletransporte 02"] = {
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
["Giro segador"] = {
171537,
},
["Cancela invocar Aura de prueba"] = {
171538,
},
["Alma redentora"] = {
171541,
},
["Solidaridad de trabajador"] = {
171543,
171545,
},
["Fruta Cola de cardo"] = {
171548,
},
["Fogata acogedora"] = {
171549,
},
["Huevo de rylak machacado"] = {
171550,
},
["Reptador de brasas llameante"] = {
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
["Trampa de púas repleto de retoños"] = {
171571,
171572,
},
["Espíritu de pena"] = {
171573,
},
["Espíritu de paz"] = {
171574,
},
["Espíritu de ansiedad"] = {
171575,
},
["Lanzar alijo de munición masiva"] = {
171580,
171583,
},
["Aliento de Tormenta de Fuego"] = {
171581,
171582,
171590,
},
["Engendro de Kimzee"] = {
171587,
},
["Invocar vuelo en taxi de Dragón feérico a la gesta"] = {
171589,
},
["Media luna"] = {
171591,
171592,
},
["Invocar vuelo en taxi de Devastador jocoso a la gesta"] = {
171593,
},
["Quitar máquina voladora"] = {
171594,
},
["Portal al Valle Sombraluna"] = {
171595,
396417,
},
["Portal a Cresta Pirofrío"] = {
171596,
},
["Portal a Pináculos de Arak"] = {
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
["Etiqueta de desarme rápido"] = {
171603,
},
["Desarme rápido"] = {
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
["Final de Gorgrond"] = {
171610,
172526,
172535,
176740,
176741,
176743,
},
["Alma reptadora"] = {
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
["Tótem del infierno"] = {
171613,
},
["Fuegos artificiales encantadores"] = {
171615,
},
["Trotacantilados pelajemarchito"] = {
171616,
},
["Cascohielo entrenado"] = {
171617,
},
["Piel de cuero anciano"] = {
171618,
},
["Cascohielo de la tundra"] = {
171619,
},
["Toro Pezuña de Sangre"] = {
171620,
},
["Destructor Patahierro"] = {
171621,
},
["Trotacampos moteado"] = {
171622,
},
["Trotacampos entrenado"] = {
171623,
},
["Dentoperla Pielsombra"] = {
171624,
},
["Rocapiel polvoriento"] = {
171625,
},
["Colmihierro acorazado"] = {
171626,
},
["Jabaguerrero de acero negro"] = {
171627,
},
["Jabaguerrero Rocamuela"] = {
171628,
},
["Jabaescarcha acorazado"] = {
171629,
},
["Picovaja acorazado"] = {
171630,
},
["Jabaguerrero de las llanuras congeladas"] = {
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
["Gran Colmigris"] = {
171636,
},
["Rocamuela entrenado"] = {
171637,
},
["Revolcarríos entrenado"] = {
171638,
},
["Cosmetic - Dead Bird"] = {
171639,
},
["50 hechizos de victoria de aura"] = {
171643,
},
["25 hechizos de victoria de aura"] = {
171644,
},
["10 hechizos de victoria de aura"] = {
171645,
},
["Font de Power"] = {
171646,
171651,
},
["Escombros del cañón de hierro"] = {
171650,
},
["Cohetes de fuego rápido"] = {
171654,
171659,
},
["Elegir seguidor: Rangari Chel"] = {
171655,
},
["Elegir seguidor: aprendiz de artificiero Andren"] = {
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
["Elige a un seguidor: Abandonar misión"] = {
171661,
178302,
},
["Elegir a un seguidor: Finalizar selección"] = {
171662,
178301,
},
["Generar escombros de cañón"] = {
171663,
171667,
171670,
},
["Misil de escombros de cañón de hierro"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["Lingote de acero puro"] = {
171690,
171718,
},
["Yelmo ardiente"] = {
171691,
},
["Coraza ardiente"] = {
171692,
},
["Grebas ardientes"] = {
171693,
},
["Gran hacha de forja de acero"] = {
171694,
},
["Sable de forja de acero"] = {
171695,
},
["Daga de forja de acero"] = {
171696,
},
["Martillo de forja de acero"] = {
171697,
},
["Escudo de forja de acero"] = {
171698,
},
["Molinillo de acero verdadero"] = {
171699,
173347,
},
["Espaldares de acero puro"] = {
171700,
},
["Yelmo de acero puro"] = {
171701,
},
["Grebas de acero puro"] = {
171702,
},
["Guanteletes de acero puro"] = {
171703,
},
["Coraza de acero puro"] = {
171704,
},
["Guardabrazos de acero puro"] = {
171705,
},
["Botas de acero puro"] = {
171706,
},
["Guardarrenes de acero puro"] = {
171707,
},
["Esencia de acero verdadero"] = {
171708,
},
["Esencia de acero verdadero superior"] = {
171709,
},
["Esencia de forja de acero"] = {
171710,
},
["Esencia de forja de acero superior"] = {
171711,
},
["Explosión de granada"] = {
171719,
},
["Granada de lanzamiento"] = {
171720,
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
},
["Aura de zona - Probar aura"] = {
171724,
},
["Varita de Escudo de relámpagos"] = {
171725,
},
["Hechizo de salida de torreta ápice"] = {
171726,
},
["Marcar Torre eléctrica principal"] = {
171729,
},
["Marcar Torre eléctrica secundaria"] = {
171730,
},
["Marcar Torre eléctrica terciaria"] = {
171731,
},
["Invocar a Ahm"] = {
171734,
},
["Arrojar poodad"] = {
171739,
},
["Cebo de Disparo de anzuelo de Nat"] = {
171740,
},
["Cancelar aura de cebo de Disparo de anzuelo"] = {
171741,
},
["Seguidor: Nat Pagle"] = {
171742,
},
["Toxina virulenta"] = {
171747,
},
["Visual del espíritu perdido"] = {
171748,
},
["Destrozar roca negra"] = {
171749,
},
["Rebote de Rocanegra"] = {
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
["Elemental corpulento"] = {
171758,
},
["Parrilla para salchichas de Estación de vapor"] = {
171760,
},
["Estandarte de la Fiesta de la Cerveza"] = {
171761,
},
["[DND] Sello"] = {
171765,
},
["Aura de chequeo de estado flotante"] = {
171766,
},
["Leyendo"] = {
171767,
172524,
172694,
180437,
188192,
188872,
210401,
215272,
215278,
215298,
228937,
243876,
243878,
243880,
243930,
243936,
243947,
243954,
245653,
290602,
290603,
376362,
389743,
395613,
396727,
426210,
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
["Cojín del salón Piña"] = {
171775,
},
["Cojín del salón Pelusa Verde"] = {
171776,
},
["Verificador de nivel de Roardan"] = {
171778,
},
["Cojín del salón Zebra"] = {
171779,
},
["Cojín del salón Safari"] = {
171780,
},
["Control de la trituradorita chocona"] = {
171782,
},
["Conjuro de supremacía"] = {
171783,
},
["Proyección guardada"] = {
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
["Proyección guardada aturdida"] = {
171789,
},
["Desactivar"] = {
171796,
200500,
204447,
236077,
236236,
244026,
244027,
244028,
292785,
311672,
334072,
432242,
447203,
1230535,
1277830,
1286388,
1291481,
},
["Visibilidad de rastro 01"] = {
171797,
},
["Visibilidad de rastro 02"] = {
171798,
},
["Visibilidad de rastro 03"] = {
171800,
},
["Visibilidad de rastro 04"] = {
171801,
},
["Visibilidad de rastro 05"] = {
171802,
},
["Glifo del Sol"] = {
171803,
182158,
},
["Positiva"] = {
171804,
},
["Bestia de río zafiro"] = {
171824,
},
["Revolcarríos Pellejomusgo"] = {
171825,
},
["Bestia de río Lomofango"] = {
171826,
},
["Infernal fuego infernal"] = {
171827,
},
["Halconguja Solar"] = {
171828,
},
["Destrero Sombramelena"] = {
171829,
},
["Zancabrisa presto"] = {
171830,
},
["Pielplateada entrenado"] = {
171831,
},
["Semental Zancabrisa"] = {
171832,
},
["Raspaespina pálido"] = {
171833,
},
["Carnero de guerra feroz"] = {
171834,
},
["Raptor de guerra feroz"] = {
171835,
},
["Garn Fauceacero"] = {
171836,
},
["Colmitemible Grito de Guerra"] = {
171837,
},
["Lobo gélido acorazado"] = {
171838,
},
["Lobo de guerra Lomoférreo"] = {
171839,
},
["Infernal llamafría"] = {
171840,
},
["Gruñidor entrenado"] = {
171841,
},
["Lobo Gélido presto"] = {
171842,
},
["Lobo temible humeante"] = {
171843,
},
["Lobo temible Polvomelena"] = {
171844,
},
["Rueda mortal del Señor de la Guerra"] = {
171845,
},
["Motocuchilla del campeón"] = {
171846,
},
["Destrero Crin cinérea"] = {
171847,
},
["Yeti de guerra del contendiente"] = {
171848,
},
["Gronnito Pellejosol"] = {
171849,
},
["Merodeador Llothien"] = {
171850,
},
["Aullanoches Garn"] = {
171851,
},
["¡Convocar!"] = {
171853,
171855,
177847,
177848,
},
["Visual de Portavoz de demonios"] = {
171854,
},
["Rayo hiriente"] = {
171859,
},
["Destruir suministros"] = {
171860,
282782,
},
["Entrometerse"] = {
171864,
248518,
248519,
},
["Espinas enredadoras"] = {
171873,
263891,
},
["Servo-salto"] = {
171874,
171875,
},
["Crear Cargamento - Herrería - Introducción de misión"] = {
171885,
173056,
},
["Sanación deshonrada"] = {
171886,
},
["Force LOD low"] = {
171887,
},
["Embate Solar"] = {
171889,
},
["El Sol"] = {
171891,
},
["Red devastadora"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["Invocar vuelo de Nisha a Fisura de furia"] = {
171896,
171898,
},
["Crea una fortaleza"] = {
171903,
171910,
171976,
171977,
},
["Mejorar fortaleza"] = {
171905,
171913,
},
["Toque al Vacío"] = {
171907,
},
["Defensas sombrías"] = {
171908,
},
["Birman maldito"] = {
171912,
},
["Comosellame de los difuntos"] = {
171915,
},
["¡Tierra! ¡Levántate!"] = {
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
["Disfraz de \"Yipp-Saron\""] = {
171930,
},
["Aprender planos"] = {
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
["Desgarre de carne"] = {
171946,
177066,
1233453,
},
["Garrison - Attack - Terrified Townie1 - Self"] = {
171947,
},
["Create Shipment - Blacksmithing"] = {
171949,
},
["Monta el demoledor de hierro"] = {
171956,
},
["Disfraz exquisito del Rey Exánime."] = {
171958,
},
["Create Shipment - Blacksmithing - Shipment"] = {
171959,
173066,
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
["Dar recursos"] = {
171964,
171965,
219962,
},
["Muerte de cristal"] = {
171969,
},
["Otorgar seguidores"] = {
171971,
171972,
171978,
171979,
},
["La espada de cristal de Torvath"] = {
171973,
},
["Taxi: Fortaleza Sombraluna a la zona de escala de Ashran"] = {
171974,
},
["Grimorio de sinergia"] = {
171975,
},
["Sinergia demoníaca"] = {
171982,
},
["Soltando"] = {
171983,
268304,
},
["Canal Arcano"] = {
171984,
},
["Consumir rylak"] = {
171985,
171986,
171988,
},
["Sostener poción"] = {
171987,
175959,
333186,
1232222,
},
["Adoctrinar"] = {
171991,
172013,
},
["Explosión sangrienta de huevo de rylak (verde, objeto seleccionado)"] = {
171995,
},
["Explosión sangrienta de huevo de rylak grande (verde, objeto seleccionado)"] = {
171996,
},
["Disfraz de babosa"] = {
172003,
172004,
},
["Rayo abrasador"] = {
172005,
232569,
233295,
236880,
236885,
236955,
264971,
355495,
355496,
454861,
1253538,
1253539,
1253540,
1253541,
1253542,
1253543,
1253544,
1253908,
},
["Disfraz de necrófago"] = {
172006,
172008,
},
["Disfraz de abominación"] = {
172009,
172010,
},
["Consumir Vacío"] = {
172011,
},
["Vapores asfixiantes"] = {
172014,
172024,
172379,
172382,
387582,
387584,
387589,
},
["Disfraz de geist"] = {
172015,
172017,
},
["Enslaver Spawn Cosmetics"] = {
172016,
},
["Veneno de Colaguijón"] = {
172019,
172023,
},
["Disfraz de araña"] = {
172020,
172022,
},
["Rosa floreciente"] = {
172027,
172045,
},
["Sostener canasta de pan"] = {
172032,
},
["No se completó la misión 34355 Invisibilidad 25"] = {
172036,
},
["Escalar cuerda"] = {
172037,
191253,
291202,
},
["Disfraz de luchador"] = {
172039,
},
["Destruir el portal"] = {
172041,
184693,
200598,
},
["Ensartahuesos"] = {
172042,
},
["Fantasma morado"] = {
172047,
172048,
},
["Sol de Santo"] = {
172049,
172050,
},
["Demonio de la noche"] = {
172051,
172052,
},
["Lechuza de las nieves"] = {
172053,
172054,
},
["No se completó la misión 34355 Ver invisible 25"] = {
172055,
},
["Puñetazo rápido"] = {
172057,
172614,
},
["Descarga de rayo de piedra"] = {
172058,
},
["Invocar Huesos reanimados"] = {
172059,
},
["Portar espada rota"] = {
172063,
},
["Invocar un emboscador de hierro"] = {
172064,
172065,
},
["Veneno irradiante"] = {
172066,
172069,
},
["Portar espada caliente"] = {
172067,
},
["Cognitor amórfico"] = {
172068,
172709,
172945,
173250,
178901,
},
["Portar espada nueva"] = {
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
["Se completó la misión 34355 Invisibilidad 26"] = {
172076,
},
["Ráfaga cristalina"] = {
172077,
172108,
172109,
339693,
},
["Invocar al ánima Sombranoche"] = {
172079,
},
["Se completó la misión 34355 Ver invisible 26"] = {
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
["Cancela Aura 172076"] = {
172091,
},
["Reproducir introducción de la misión"] = {
172095,
},
["Pico de minero del peón"] = {
172100,
},
["Activar a Ziri'ak"] = {
172102,
},
["Avanzar gesta"] = {
172103,
},
["Agarre gentil de Pétalo sangriento"] = {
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
246589,
1260918,
1260919,
},
["Incienso meloso"] = {
172117,
},
["Apóyate sobre la pala"] = {
172121,
},
["Visual de Máscara de Riecráneos"] = {
172123,
},
["Invocar aviso"] = {
172124,
},
["¡Me atacan!"] = {
172134,
},
["Pacto Torcenoche"] = {
172138,
},
["Shivarra"] = {
172143,
172144,
242811,
},
["Invocar Fragmento de vacío"] = {
172151,
},
["Portal del Vacío inestable"] = {
172152,
},
["Reproducir la primera pista"] = {
172154,
},
["Reproducir la segunda pista"] = {
172155,
},
["Saludo a amigos en un radio de 10 m."] = {
172156,
},
["Visual de fantasma perdido en el tiempo"] = {
172157,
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
["Energía atrofiante"] = {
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
["Temporal Juxtaposition - OnAbandon"] = {
172180,
},
["Pelota de agua"] = {
172182,
240478,
247041,
257968,
258050,
},
["Un especial de Nakada"] = {
172183,
},
["Amedeo"] = {
172184,
},
["Jettison"] = {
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
["Teletransportar hacia abajo"] = {
172323,
},
["Misiles-busca-rylak"] = {
172324,
179948,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Manejar Rylakinator-3000 Marea Oscura"] = {
172326,
},
["Colócate en fase normal"] = {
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
["Vientos furiosos"] = {
172336,
172337,
184920,
198133,
221202,
221204,
228887,
384637,
386849,
401178,
401217,
401227,
},
["Doblo de realidad"] = {
172338,
172339,
},
["Manejar controles del cañón"] = {
172340,
},
["Llamar a los vientos furiosos"] = {
172341,
},
["Montar torreta de hierro"] = {
172342,
},
["Reproducir la tercera pista"] = {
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
["Montar estrella de hierro"] = {
172348,
283274,
},
["Lanzar estrella de hierro"] = {
172349,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["Animar huesos viejos"] = {
172355,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["Pisotón polvoriento"] = {
172362,
},
["Reproducir la cuarta pista"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["Contravenenos de Aguasnegras"] = {
172368,
172541,
},
["Abandonar \"El llamado de la Madre Cuervo\""] = {
172369,
},
["¡Directo a la cárcel!"] = {
172370,
172372,
},
["Mordisco de tendón"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["Aceite de amonita de fuego"] = {
172376,
172542,
},
["Invoca SH-33p"] = {
172381,
},
["Probar veneno"] = {
172389,
},
["Chorro de veneno"] = {
172390,
310245,
1264265,
1264303,
1283385,
1299902,
1300044,
1300107,
1300147,
1303375,
1303376,
},
["Seguidor: Abu'gar"] = {
172392,
},
["Llevando munición"] = {
172396,
172469,
172581,
462521,
},
["Vademécum: Esfumarse"] = {
172399,
},
["Soltar munición"] = {
172407,
},
["Estado sombrío del vacío"] = {
172408,
413720,
},
["Marcar jinete"] = {
172409,
},
["Probar enfermedad"] = {
172410,
},
["Fragmentando cristal"] = {
172411,
},
["Vacío imbuido"] = {
172412,
220335,
420876,
1227471,
1233734,
1255429,
},
["Tienda de brea"] = {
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
["Vendaval de Tornado"] = {
172415,
},
["Vacío tocado: Vendaval de Tornado"] = {
172416,
},
["Test Effect - Poison"] = {
172418,
},
["Vacío colapsante"] = {
172421,
188267,
189210,
244789,
244906,
303926,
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
["Force Send Event 1.0"] = {
172423,
},
["Aura de rastreo bien descansada"] = {
172424,
222119,
230389,
},
["Bien descansado"] = {
172425,
222116,
230390,
},
["Explosión desorientadora"] = {
172426,
},
["Taxi: Fortaleza Pirofrío a la zona de escala de Ashran, Ashran"] = {
172428,
},
["Vacío tocado: Explosión desorientadora"] = {
172429,
},
["Efecto de introducción 2"] = {
172430,
},
["Force Send Event 2.0"] = {
172431,
},
["Taxi: Fortaleza Sombraluna a Minas de escoria Machacasangre, Cresta Pirofrío"] = {
172432,
},
["Force Send Event 3"] = {
172433,
},
["Efecto de introducción 3"] = {
172434,
},
["Probar perjuicio mágico"] = {
172435,
},
["Efecto de introducción 4"] = {
172439,
},
["Force Send Event 4"] = {
172440,
},
["Efecto de introducción 5"] = {
172441,
},
["Force Send Event 5"] = {
172442,
},
["Efecto de introducción 6"] = {
172443,
},
["Force Send Event 6"] = {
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
["Probar perjuicio mágico - Enemigo"] = {
172447,
},
["Canal de escarcha Rompevil"] = {
172448,
},
["Aullido fantasmal"] = {
172449,
172451,
172453,
174555,
},
["Canal de fuego Rompevil"] = {
172455,
},
["Cosmetic Void Whirl"] = {
172456,
},
["Guardián del nido ancestral"] = {
172460,
172632,
},
["Rastreo de Reshad"] = {
172461,
},
["Colmillo de Lobo Gélido ancestral"] = {
172466,
},
["Teletransporte a la biblioteca"] = {
172475,
},
["Ébano inicial de Reshad"] = {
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
["Puedes ver el verdadero aspecto de Kairoz"] = {
172506,
},
["Explosión de oveja"] = {
172525,
},
["General Trigger 55"] = {
172530,
253734,
},
["Tirar Manual"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["Vendaje antiséptico"] = {
172539,
},
["Pergamino de Reposición"] = {
172548,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["Furia del Rey Garra"] = {
172553,
},
["Sostener gato"] = {
172554,
},
["¡Aleluya!"] = {
172566,
},
["Cancelar Aura controladora de engendro de Nat Pagle"] = {
172569,
},
["Trufa fantasma"] = {
172571,
},
["Giro delimitador"] = {
172576,
172577,
172578,
172579,
},
["Excavar sabor goren"] = {
172580,
},
["Temporizador de pollo"] = {
172584,
},
["Sostener peluche elekk"] = {
172587,
},
["Invocar al soldado Pisapezuña"] = {
172590,
},
["Barrido fuerte"] = {
172602,
172615,
},
["Toque de fusión"] = {
172607,
},
["Infestación subversiva"] = {
172609,
},
["Gotas trepadoras"] = {
172612,
},
["Vendaval de interrupción"] = {
172613,
},
["Crear chicos buenos"] = {
172617,
},
["Llamas imparables"] = {
172618,
175854,
},
["Rayo sangriento"] = {
172619,
179362,
},
["Rastreador de logros del luchador"] = {
172621,
185307,
},
["Aguas torrenciales"] = {
172622,
231768,
},
["Vientos chillones"] = {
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
["Hondonada Sethekk: Invocar al guardián Kurekk"] = {
172633,
},
["Hondonada Sethekk: Guardián Kurekk"] = {
172634,
},
["Espina dentada"] = {
172635,
},
["Grasa resbaladiza"] = {
172636,
},
["Estado de control Eje Punto de anclaje"] = {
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
["Vara de la muerte"] = {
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
["Garra punzante"] = {
172650,
},
["Esporas peculiares"] = {
172652,
},
["Iniciar conversación de introducción"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["Rompevil Canal vil"] = {
172664,
},
["Toque fulminante"] = {
172667,
386722,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["Acceder al artefacto"] = {
172674,
},
["Runa de tierra"] = {
172684,
172687,
172812,
172815,
172821,
375418,
},
["Iniciar conversación posdestrucción"] = {
172686,
},
["Anulación de salto"] = {
172689,
},
["Carga desatada"] = {
172690,
172692,
1231691,
},
["Reflector de Pirofrío"] = {
172693,
},
["Tiburón de tierra"] = {
172695,
},
["Guardián Kurekk: controlador de líneas de nido"] = {
172699,
},
["Carnada de pesca atrapa-todo de Nat"] = {
172700,
},
["Conservación de poder"] = {
172707,
},
["Piedra retumbante"] = {
172721,
},
["Embate de piedra"] = {
172722,
},
["Veneno en aerosol"] = {
172727,
173052,
202411,
202414,
},
["Grito de la Madre de linaje"] = {
172729,
172730,
172731,
},
["Seguidora: Penny Apaleanalgas"] = {
172735,
},
["Venganza primigenia"] = {
172738,
172739,
172740,
},
["Desgarrador de extremidades"] = {
172744,
172754,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["Rayo de escudo divino"] = {
172755,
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
["Bala incendiaria"] = {
172771,
176281,
176902,
},
["Arañas gong"] = {
172776,
},
["Esquirlas sangrientas"] = {
172788,
},
["Canalización primigenia"] = {
172789,
},
["Llena el medidor de poder del ritual"] = {
172790,
},
["Medidor de poder de ritual"] = {
172791,
},
["Aftermath Aura - Applause Trigger"] = {
172792,
},
["Canalización en jefe"] = {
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
["Guardián Kurekk: activador de aceptar misión"] = {
172798,
},
["Balas incendiarias"] = {
172802,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["Convertir estatua"] = {
172805,
179469,
180514,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Seguidor: Glirin"] = {
172808,
},
["Encender fogata"] = {
172809,
372795,
},
["Aura refrescante"] = {
172811,
},
["Arco de carreras"] = {
172820,
},
["Velocidad de carrera"] = {
172822,
},
["Explosión arácnida"] = {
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
["Manejar lanzador de tropa"] = {
172831,
},
["Create Shipment - Alchemy - Intro Quest"] = {
172833,
173063,
},
["Create Shipment - Enchanting - Intro Quest"] = {
172834,
173064,
},
["Create Shipment - Engineering - Intro Quest"] = {
172835,
173062,
},
["Create Shipment - Inscription - Intro Quest"] = {
172836,
173060,
},
["Create Shipment - Jewelcrafting - Intro Quest"] = {
172837,
173059,
},
["Create Shipment - Leatherworking - Intro Quest"] = {
172838,
173058,
},
["Create Shipment - Tailoring - Intro Quest"] = {
172839,
173057,
},
["Create Shipment - Alchemy - Shipment"] = {
172840,
173067,
},
["Create Shipment - Enchanting - Shipment"] = {
172841,
173065,
},
["Create Shipment - Engineering - Shipment"] = {
172842,
173072,
},
["Create Shipment - Inscription - Shipment"] = {
172843,
173071,
},
["Create Shipment - Jewelcrafting - Shipment"] = {
172844,
173070,
},
["Create Shipment - Leatherworking - Shipment"] = {
172845,
173069,
},
["Create Shipment - Tailoring - Shipment"] = {
172846,
173068,
},
["Energía azul"] = {
172848,
},
["\"El hijo mayor\" - Precarga de fase personal"] = {
172849,
},
["Crear envío: alquimia"] = {
172853,
},
["Create Shipment - Enchanting"] = {
172854,
},
["Create Shipment - Engineering"] = {
172855,
},
["Create Shipment - Inscription"] = {
172856,
},
["Crear cargamento - Joyería"] = {
172857,
},
["Crear cargamento - Peletería"] = {
172858,
},
["Create Shipment - Tailoring"] = {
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
["Trineo de municiones"] = {
172863,
172867,
},
["Indulto de la fogata"] = {
172868,
},
["Tiembla"] = {
172871,
},
["Cargando cortar"] = {
172885,
172889,
},
["Seguidor: Espíritu de Xuk Huesudo"] = {
172894,
},
["Expulsar magia: vil"] = {
172895,
172915,
172917,
},
["Lanza bengala periódicamente"] = {
172896,
},
["Invocar PNJ"] = {
172900,
172927,
204701,
209283,
210441,
210620,
212664,
217285,
316409,
339110,
340044,
},
["Enjambre de arañitas"] = {
172902,
172905,
},
["Visual del gancho"] = {
172909,
182959,
183002,
215221,
218237,
221043,
},
["Infestación arácnida"] = {
172913,
},
["Ráfaga infestada"] = {
172914,
309403,
},
["Seguidora: Erdanii Rangari"] = {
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
["Add Incense - First"] = {
172930,
},
["Desactivando puerta"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["Canal de espíritus"] = {
172932,
},
["Invocar a Erdanii Rangari"] = {
172933,
},
["Canal Filarca (Revitalizar crecimiento)"] = {
172936,
},
["Prueba visual del encanto LeCraft"] = {
172938,
},
["El rugido más destrozador del mundo"] = {
172942,
},
["Inspiración brutal"] = {
172943,
},
["Detona la granada de hierro"] = {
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
["Add Blessed Water - First"] = {
172954,
},
["Rastreador de frascos"] = {
172956,
},
["Quítales todo lo que tengan"] = {
172957,
},
["Busca frutas"] = {
172958,
},
["Busca gemas"] = {
172959,
},
["Busca cajones"] = {
172960,
},
["Rompepuertas"] = {
172963,
},
["Golpe destrozador"] = {
172982,
172983,
174930,
176296,
177182,
248375,
391470,
},
["Add Feathers - First"] = {
172985,
},
["Visual Test Spell [Internal Only]"] = {
172988,
},
["Add Scroll - First"] = {
172991,
},
["Disparo de rifle amañado"] = {
172992,
},
["Explosión de arma"] = {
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
["Engendrito de lanticora"] = {
172998,
},
["Cuerda de trampa"] = {
172999,
173007,
},
["Varita de Robo de maná"] = {
173001,
},
["Activador general 50"] = {
173004,
},
["Invocar a Awbee"] = {
173012,
173013,
},
["Canal de ritual de zelote"] = {
173019,
},
["Invocar zelote 1"] = {
173030,
},
["Invocar zelote 2"] = {
173031,
},
["Descarga electrostática"] = {
173033,
173034,
283808,
},
["Invocar zelote 3"] = {
173036,
},
["Invocar zelote 4"] = {
173038,
},
["Roben - Cocinero de campo - Conversación"] = {
173041,
},
["Marcador de suelo"] = {
173048,
173073,
},
["Vides atrapadoras"] = {
173050,
},
["Inhalando incienso"] = {
173053,
},
["Bastón de relámpagos y Vórtice"] = {
173074,
},
["Cadenas giratorias"] = {
173075,
173105,
173108,
},
["Presencia del campeón"] = {
173091,
177188,
},
["Esencia persistente de Aegwynn"] = {
173101,
},
["¡Abejas! ¡ABEJAS! ¡ABEJAAAAAAAAAAAS!"] = {
173102,
},
["Invocar comida"] = {
173110,
316038,
},
["Invocar Vacío alfa"] = {
173119,
},
["Tormenta de escarcha"] = {
173120,
233579,
233584,
233585,
233586,
363535,
363544,
364544,
},
["AUGH"] = {
173125,
},
["Temblores retumbantes"] = {
173128,
173130,
},
["Teletransportar búho"] = {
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
["Teleport to Ashran - Alliance"] = {
173140,
},
["Sethe: Aceptar misión"] = {
173141,
},
["Teleport to Ashran - Horde"] = {
173143,
176802,
},
["Flechas flamígeras"] = {
173148,
173149,
173150,
},
["Vides rejuvenecedoras"] = {
173159,
},
["Efecto de portal: Talador"] = {
173162,
},
["Portal: Talador"] = {
173163,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Detonación de vapor"] = {
173172,
},
["Garras sajadoras"] = {
173173,
173876,
174820,
184025,
185425,
194639,
258143,
304538,
1284583,
},
["Mordedura de llamas gemelas"] = {
173174,
222049,
},
["Explosión elemental: Celeridad"] = {
173183,
},
["Explosión elemental: Maestría"] = {
173184,
},
["Seguidor: Benjamín Gibb"] = {
173193,
},
["Estado de Zangar Rojo"] = {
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
["Arma prototipo"] = {
173223,
173224,
},
["Visual de arma prototipo"] = {
173225,
},
["Cristal Filo Ardiente"] = {
173226,
},
["Taxi: Fortaleza Sombraluna a Engranajes Silbapellizco, Pináculos."] = {
173227,
},
["Rajadura brutal"] = {
173237,
174491,
},
["Ira de batalla de hierro"] = {
173238,
},
["Golpe severo"] = {
173240,
221139,
339975,
},
["Invocar cognitor amórfico"] = {
173242,
},
["¡Machaque, machaque!"] = {
173243,
},
["Pústulas explosivas"] = {
173247,
173249,
173252,
1221787,
1222278,
1281443,
},
["Crédito por muerte solo de jugador"] = {
173248,
},
["Taxi: Fortaleza Pirofrío a Engranajes Silbapellizco, Pináculos."] = {
173251,
},
["Golpe espantoso"] = {
173253,
1261758,
},
["Llama espíritus"] = {
173254,
173255,
},
["Corporalidad fugaz"] = {
173256,
},
["Orden profana"] = {
173257,
316941,
},
["Ruta de transporte en Ashran"] = {
173259,
},
["Escudo escudotrónico"] = {
173260,
173309,
},
["El destino de la arboleda"] = {
173262,
173263,
173298,
},
["¡Potenciado!"] = {
173264,
173676,
440655,
},
["¡Zap!"] = {
173265,
247424,
284182,
},
["Cohete de mecaexplosión"] = {
173266,
173308,
},
["Aullido de huesos sonoros"] = {
173267,
175358,
228204,
},
["Teletransportar a Ashran"] = {
173268,
176807,
176809,
},
["Corte devastador"] = {
173269,
173270,
173271,
214430,
},
["Fragmentos espinales"] = {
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
458266,
458267,
},
["Invocar fango volátil"] = {
173282,
},
["Energía holográfica"] = {
173283,
},
["Polvo lleno de esporas"] = {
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
["Sensible mutado"] = {
173305,
},
["Juicio"] = {
173313,
247676,
247677,
284099,
284449,
291770,
343724,
392885,
},
["Marca del Foso Sangrante"] = {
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
["Colocar comida mágica"] = {
173333,
},
["Tierra cargada"] = {
173341,
173344,
},
["Crea un tributo del conquistador"] = {
173348,
},
["Estampida aplastante"] = {
173350,
173351,
173352,
173384,
263588,
270823,
},
["Remoldeador de acero verdadero"] = {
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
["Ogro aterrador"] = {
173359,
},
["Marca de machaque aéreo"] = {
173361,
},
["Juego de reacondicionamiento de cuero"] = {
173362,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["Frío como la piedra"] = {
173365,
175397,
},
["Desarmado listo"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["Vapuleo salvaje"] = {
173374,
173375,
173376,
},
["Brebaje de energía"] = {
173377,
422031,
},
["Mordedura desgarradora"] = {
173378,
263900,
265536,
285874,
285875,
365336,
366275,
375475,
},
["Radiancia Sagrada"] = {
173379,
215433,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["Sethe: Misión completada"] = {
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
["Iniciar P2"] = {
173389,
},
["Dolores por hambre"] = {
173391,
},
["Poder de Kairoz"] = {
173392,
},
["Sethe: Misión completada 02"] = {
173393,
},
["Activador general 3 (Seleccionar a sí mismo y a las invocaciones)"] = {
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
["Atajo a Zangarra"] = {
173402,
},
["Summon - Khadgar - Alliance - (After Telescope Interact)"] = {
173403,
},
["Prueba de hechizo para falla"] = {
173405,
},
["Pet Toy - Fetch Ball - Has Ball (Bone)"] = {
173407,
},
["Pet Toy - Fetch Ball (Bone) - Change Action Trigger"] = {
173408,
},
["Ruptura Arcana"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["Pelota de fútbol pequeña"] = {
173416,
},
["Crea un hueso roto"] = {
173417,
173492,
},
["Rejuvenecimiento Arcano"] = {
173422,
},
["Sostener artefacto"] = {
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
["Efectos especiales de derribo de muro"] = {
173433,
},
["Maniático"] = {
173434,
173435,
220974,
220975,
},
["VeVeVe"] = {
173436,
213818,
},
["Misil imparable"] = {
173442,
},
["Summon - Khadgar - Horde - (After Telescope Interact)"] = {
173443,
},
["Create Shipment - Trading Post"] = {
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
["Standing in the Light [INTERNAL ONLY]"] = {
173462,
},
["Give Item - Wayfarer's Bonfire"] = {
173463,
},
["Cancel Light [INTERNAL ONLY]"] = {
173464,
},
["Drenar medidor de poder de ritual"] = {
173465,
},
["Dar crédito de misión: Capitana Brak"] = {
173466,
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
["Cancela Columna de luz"] = {
173478,
174587,
},
["Fail - Krika Says Timeout Failure Text"] = {
173483,
},
["Medidor de poder del ritual inferior"] = {
173486,
},
["Activación de la puerta ogra"] = {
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
["Fingir muerte permanente (Equipo de animación para desplomarse)"] = {
173495,
},
["Cirujano de huesos"] = {
173496,
},
["Derribo en el ring"] = {
173500,
174144,
},
["Activando puerta"] = {
173503,
173553,
173797,
173808,
173816,
173820,
190374,
},
["Garrison - Attack - Shadow Council - Summon Circle Beam"] = {
173508,
},
["Facing Spell (1) - Unit Face A Unit"] = {
173509,
},
["Facing Spell (2) - Unit Face A Unit"] = {
173510,
},
["Lanza Hechizo de tiempo"] = {
173511,
},
["Espíritu tenaz"] = {
173519,
},
["Solapa del comandante vigía Branson"] = {
173520,
},
["Súplica divina"] = {
173521,
415244,
415246,
},
["Aura de rastreo del objetivo"] = {
173523,
},
["Invocar estrella de hierro"] = {
173524,
173525,
283266,
},
["Observación de las Sombras"] = {
173528,
},
["Copia la lista de amenaza al vehículo"] = {
173531,
},
["Espora de Zangar"] = {
173532,
},
["Inalterable"] = {
173534,
},
["Defender las torres"] = {
173541,
},
["Espora carmesí"] = {
173542,
},
["Espora Umbropantano"] = {
173543,
},
["Espora acuática"] = {
173544,
},
["Bombardeo con bombas de Fuego vil"] = {
173546,
178633,
},
["Espora brillante"] = {
173547,
},
["Trabajo siniestro"] = {
173548,
},
["¡Firmes!"] = {
173549,
325070,
325374,
325601,
325612,
325613,
},
["Lluvia de Fuego vil"] = {
173561,
204736,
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
},
["Inervar"] = {
173565,
},
["Fuerza parable"] = {
173567,
},
["Equipar casco."] = {
173568,
},
["Bolas de polilla"] = {
173569,
173570,
173573,
},
["Partetesta"] = {
173577,
269187,
269192,
},
["Rugido estruendoso"] = {
173585,
223730,
1283721,
},
["Viajar a Engranajes Silbapellizco, Pináculos."] = {
173589,
},
["Polvo putrefacto"] = {
173592,
173593,
},
["Los ritos de los sacerdotes de la Garra"] = {
173594,
173610,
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
["Seleccionando némesis humano"] = {
173598,
},
["Seleccionando némesis enano"] = {
173599,
},
["Seleccionando némesis gnomo"] = {
173600,
},
["Seleccionando némesis elfo de la noche"] = {
173601,
},
["Seleccionando némesis draenei"] = {
173602,
},
["Seleccionando némesis huargen"] = {
173603,
},
["Seleccionando némesis pandaren"] = {
173605,
174263,
},
["Invocar el guion maestro"] = {
173606,
},
["Disparo destellante"] = {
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
["Némesis completado totalmente"] = {
173617,
173747,
174213,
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
["Fuego de Némesis"] = {
173620,
},
["Bote de humo"] = {
173623,
173645,
},
["Misión de rastreo de Vivianne"] = {
173624,
},
["Aeda Alba Brillante Misión de rastreo"] = {
173625,
},
["Misión de rastreo del sacerdote de la Garra Ishaal"] = {
173626,
},
["Misión de rastreo de Delvar Puño de Hierro"] = {
173627,
},
["Misión de rastreo de Defensora Illona"] = {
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
["Invocar al sacerdote de la Garra Ishaal"] = {
173632,
},
["Invocar a Delvar Puño de Hierro"] = {
173633,
175947,
},
["Invocar a la defensora Ilona"] = {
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
["Mantener al Sacerdote de la Garra Ishaal"] = {
173637,
},
["Mantener a Delvar Puño de Hierro"] = {
173638,
175948,
},
["Mantener a Defensora Illona"] = {
173639,
175945,
},
["Marca de centinela"] = {
173641,
1253601,
1266960,
},
["Puño de taladro"] = {
173643,
},
["Invocar un búho de compañía"] = {
173644,
},
["Ogre Waygate - Activation"] = {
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
["Sacerdote de la Garra Ishaal derrotado"] = {
173659,
173665,
},
["Aeda Alba Brillante derrotado"] = {
173660,
173663,
},
["Vivianne derrotada"] = {
173661,
173666,
},
["Crédito de muerte: Peón superior II"] = {
173673,
},
["Arcano tocado"] = {
173679,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["Crisálida"] = {
173684,
173696,
173715,
173733,
202424,
},
["Sekara inicia la muerte de Ralshiara"] = {
173687,
},
["Defense of Karabor - Celebration Scene"] = {
173694,
},
["Activación del logro ¡Me engañaron!"] = {
173698,
},
["Confirmación de crédito de la Horda"] = {
173699,
},
["Madurando"] = {
173700,
},
["Efecto de lazo muy lejos"] = {
173701,
224787,
},
["Lazo roto"] = {
173702,
224788,
},
["Confalón de batalla temible"] = {
173703,
175077,
175087,
176302,
176314,
176316,
},
["Golpe de espora"] = {
173711,
273489,
},
["Summon Scene - Chapter 09 Aftermath"] = {
173712,
},
["Ilusión: agilidad"] = {
173716,
},
["Ilusión: maestro de batalla"] = {
173717,
},
["Ilusión: rabiar"] = {
173718,
},
["Ilusión: poder con hechizos superior"] = {
173719,
},
["Ilusión: cruzado"] = {
173720,
},
["Ilusión: fuerza elemental"] = {
173721,
},
["Ilusión: verdugo"] = {
173722,
217253,
},
["Ilusión: arma ígnea"] = {
173723,
},
["Ilusión: oculto"] = {
173724,
},
["Ilusión: Derrumblo"] = {
173725,
},
["Ilusión: robo de vida"] = {
173726,
},
["Ilusión: mangosta"] = {
173727,
217255,
},
["Ilusión: envenenado"] = {
173728,
217768,
},
["Ilusión: torrente de poder"] = {
173729,
217263,
},
["Ilusión: oleada de hechizos"] = {
173730,
},
["Ilusión: golpear"] = {
173731,
},
["Ilusión: profano"] = {
173732,
},
["Invocar a Keegan"] = {
173734,
},
["Escena de cliente de limpieza"] = {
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
["Defense of Karabor - Celebration Conversation"] = {
173739,
},
["Luz de Rukhmar"] = {
173742,
},
["Transformación de  acechador (2.0)"] = {
173743,
},
["Talbuk Kill Credit"] = {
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
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["Canalizar el Vacío"] = {
173753,
173754,
},
["Invocar crédito de Aluneth"] = {
173755,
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
["Matar crédito de Aluneth"] = {
173765,
},
["Pergamino de texto de Aluneth 01"] = {
173767,
},
["Pergamino de texto de Aluneth 02"] = {
173774,
},
["Pergamino de texto de Aluneth 03"] = {
173775,
},
["Pergamino de texto de Aluneth 04"] = {
173776,
},
["Pergamino de texto de Aluneth 05"] = {
173777,
},
["Summon Summoning Circle - N"] = {
173780,
174801,
},
["Summon Summoning Circle - E"] = {
173781,
174802,
},
["Summon Summoning Circle - S"] = {
173782,
174803,
},
["Summon Summoning Circle - W"] = {
173783,
174804,
},
["Garrison - Attack - Shadow Council - Summon Summoning Circle Parent"] = {
173784,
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
["Reinicio total de misión de Némesis"] = {
173800,
},
["Aliento petrificado"] = {
173826,
},
["MACHAQUE DE ROLKOR"] = {
173834,
173835,
},
["Libro de planos de fortaleza"] = {
173838,
},
["Filo Ardiente"] = {
173839,
173842,
},
["Charco de bruma"] = {
173841,
},
["Manzana"] = {
173844,
},
["Aprende los planos de la fortaleza nivel 1"] = {
173845,
},
["Beber poción restauradora"] = {
173848,
},
["Prueba de agilidad"] = {
173850,
},
["Siemprequemado"] = {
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
["Prueba de celeridad"] = {
173865,
243119,
},
["Katsou Spawn Cosmetics"] = {
173867,
174269,
},
["Conversación de introducción (Aliado)"] = {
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
["Carrerilla llameante"] = {
173884,
173889,
173890,
174259,
174261,
174264,
},
["Conversación de introducción (Horda)"] = {
173887,
},
["Petrificar alimaña"] = {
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
},
["Mejorado"] = {
173907,
205607,
214338,
},
["Invocar conversación correcta"] = {
173909,
},
["Equipo cervecero ogro"] = {
173910,
},
["Sin poder"] = {
173912,
230013,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["Aplastalópago"] = {
173914,
},
["Aumentado"] = {
173916,
},
["Runa de tierra temblorosa"] = {
173917,
},
["Gran Machaque"] = {
173918,
},
["Cristal de runa: Fuego"] = {
173921,
173923,
173925,
},
["Campo repulsor"] = {
173922,
},
["Explosión del repulsor"] = {
173927,
},
["Jaula de Garona"] = {
173928,
},
["Crédito de puerta"] = {
173932,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Visuales de Champiñón de Khaano"] = {
173936,
},
["Reinicio de puerta ogra"] = {
173938,
},
["Tierra temblorosa"] = {
173939,
259598,
263845,
370467,
424368,
1218248,
},
["Golpe descomunal"] = {
173942,
173943,
173944,
292903,
320734,
347091,
},
["Haz de prisión de Garona"] = {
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
["Crea un corazón humano"] = {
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
["Obsequio de Anzu"] = {
173981,
},
["Llamada de la madre lobo"] = {
173982,
},
["Lobo guardián de Nagrand"] = {
173983,
},
["Recupera objetos robados."] = {
173986,
},
["Misión de rastreo de Leorajh"] = {
173988,
},
["Cristal de runa: Almas"] = {
173989,
174005,
174006,
},
["Zona de neutralización"] = {
173990,
359410,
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
426814,
},
["Mantener a Leorajh"] = {
173995,
},
["Crea un corazón de elfo de la noche"] = {
173996,
},
["Crea un corazón de enano"] = {
173997,
},
["Crea un corazón de gnomo"] = {
173998,
},
["Crea un corazón draenei"] = {
173999,
},
["Crea un corazón panda"] = {
174000,
174290,
},
["Crea corazón huargen"] = {
174002,
},
["Grito de los Grito de Guerra"] = {
174007,
},
["Daga perforadora"] = {
174013,
},
["Fragmento del vacío"] = {
174014,
174015,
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
["Cristal de runa: Nova de Fuego vil"] = {
174025,
},
["Base Visual de runa de desplazamiento"] = {
174026,
},
["Cristal de runa: Nova de Fuego"] = {
174027,
},
["Cristal de runa: Nova de Almas"] = {
174028,
174029,
},
["Ofrenda a la Madre Cuervo"] = {
174031,
},
["Visual de runa de runa de desplazamiento"] = {
174033,
},
["Invocar a la vinculadora de almas Aedraa"] = {
174036,
},
["Completa la misión de rastreo de Tormmok"] = {
174042,
},
["Base Visual de runa de fortificación"] = {
174043,
},
["Base Visual de runa de replicación"] = {
174044,
},
["Completa la misión de rastreo de Aeda Alba Brillante"] = {
174051,
},
["Completa la misión de rastreo de la Defensora Illona"] = {
174052,
},
["Completa la misión de rastreo de Delvar Puño de Hierro"] = {
174053,
},
["Completa la misión de rastreo de Leorajh"] = {
174054,
},
["Completa la misión de rastreo del Sacerdote de la Garra Ishaal"] = {
174055,
},
["Completa la misión de rastreo de Vivianne"] = {
174056,
},
["8.0 Islands - Questgiver - Royston - Generic Aid"] = {
174065,
},
["Incendia la guarida de los lobos."] = {
174068,
},
["Runa de replicación activa"] = {
174085,
},
["Activador general 60"] = {
174086,
},
["Debug - Garrison - Attack - Traitorous Turncoat"] = {
174088,
},
["Activador general 60 Vehículo"] = {
174090,
},
["Activador general 70 Vehículo"] = {
174091,
},
["Invocar a Tormak"] = {
174093,
},
["Generar todo"] = {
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
["Haz enfocado"] = {
174107,
},
["Toque ardiente"] = {
174108,
330397,
373869,
},
["Incendia el cuartel."] = {
174109,
},
["Extremidades largas"] = {
174110,
174111,
},
["Cosmetic Small Fireball"] = {
174115,
},
["Haz de sangre"] = {
174119,
304591,
},
["Summon Windswept Ka'alu - Master"] = {
174121,
},
["Incendia la taberna."] = {
174122,
177671,
},
["Hematofagia"] = {
174123,
},
["Aura de dominancia"] = {
174126,
174128,
},
["Usar Arrodillado"] = {
174127,
1264579,
1279770,
},
["Diálogo ola 1"] = {
174129,
},
["El éxito de Ka'alu"] = {
174132,
},
["Siseo desconcertante"] = {
174135,
},
["Garrison - Attack - Horde Infiltrator"] = {
174136,
178668,
},
["Diálogo ola 2"] = {
174138,
},
["Diálogo ola 3"] = {
174142,
},
["Gran incendio"] = {
174150,
},
["Berrido de los Grito de Guerra"] = {
174151,
},
["Rocío de icor"] = {
174152,
},
["Grito sometedor"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["Revisión de reputación"] = {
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
["Habilidad de Tormmok: Avatar"] = {
174189,
},
["Crédito humano"] = {
174190,
},
["Crédito de enano"] = {
174191,
},
["Crédito de elfo de la noche"] = {
174192,
},
["Crédito de gnomo"] = {
174193,
},
["Crédito draénico"] = {
174194,
},
["Crédito de huargen"] = {
174195,
},
["Crédito de pandaren"] = {
174196,
174284,
},
["Agarre radiante"] = {
174205,
174206,
174207,
},
["Brecha sagrada"] = {
174214,
},
["Summon Snarler-In-Training"] = {
174216,
},
["Invocar cascohielo en entrenamiento"] = {
174218,
},
["Summon Meadowstomper-In-Training"] = {
174219,
},
["Summon Riverwallow-In-Training"] = {
174220,
},
["Summon Rocktusk-In-Training"] = {
174221,
},
["Summon Silverpelt-In-Training"] = {
174222,
},
["Quitar String_ID"] = {
174226,
},
["Reentrenar seguidor"] = {
174254,
},
["Seleccionando némesis orco"] = {
174255,
},
["Seleccionando némesis renegado"] = {
174256,
},
["Seleccionando némesis tauren"] = {
174257,
},
["Seleccionando némesis trol"] = {
174258,
},
["Seleccionando némesis elfo de sangre"] = {
174260,
},
["Seleccionando némesis goblin"] = {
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
["Crédito de orco"] = {
174278,
},
["Crédito renegado"] = {
174279,
},
["Crédito de trol"] = {
174280,
},
["Crédito tauren"] = {
174281,
},
["Crédito de elfo de sangre"] = {
174282,
},
["Crédito de goblin"] = {
174283,
},
["Crea un corazón orco"] = {
174285,
},
["Crea corazón trol"] = {
174286,
},
["Crea un corazón de los Renegados"] = {
174287,
},
["Crea un corazón tauren"] = {
174288,
},
["Crea un corazón de elfo de sangre"] = {
174289,
},
["Crea un corazón de goblin"] = {
174291,
},
["Idea de receta: tragona a la parrilla"] = {
174308,
},
["Idea de receta: caldo de acechador"] = {
174309,
},
["Idea de receta: Festín marino"] = {
174310,
},
["Idea de receta: Festín de sangre"] = {
174311,
},
["Idea de receta: jamón de Roca Negra"] = {
174312,
},
["Idea de receta: barbacoa de Roca Negra"] = {
174313,
},
["Idea de receta: estofado de esturión"] = {
174314,
},
["Idea de receta: talbuk salteado"] = {
174315,
},
["Idea de receta: estofado gélido"] = {
174316,
},
["Idea de receta: pasteles de durmiente gordo"] = {
174317,
},
["Idea de receta: estofado de bestia de río"] = {
174318,
},
["Idea de receta: sorpresa de durmiente"] = {
174319,
},
["Idea de receta: calamares picantes"] = {
174320,
},
["Idea de receta: crepé de rylak"] = {
174321,
},
["Idea de receta: crepé de calamares"] = {
174322,
},
["Idea de receta: salchichas de uñagrieta"] = {
174323,
},
["Idea de receta: Sopa de pescado de Gorgrond"] = {
174324,
},
["Idea de receta: escorpión al vapor"] = {
174325,
},
["Idea de receta: suculento filete de elekk"] = {
174326,
},
["Idea de receta: platillo de mar y tierra de Talador"] = {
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
["Tralladón Kill Credit"] = {
174339,
174340,
174341,
},
["Crédito por muerte de Gezz'ran"] = {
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
["Crédito por muerte de ogro"] = {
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
["Crédito por muerte de orco"] = {
174362,
174363,
174364,
174365,
174366,
174367,
},
["Crédito por muerte de Polilla"] = {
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
["Tajo masivo"] = {
174409,
},
["Tiro mortal"] = {
174411,
272935,
272936,
272940,
},
["Granizo de balas"] = {
174413,
},
["Lluvia de balas"] = {
174414,
184800,
184802,
184804,
},
["Combina el Módulo de cristal arcano"] = {
174418,
},
["Espinas fijadoras"] = {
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
["Enfurece larvillas"] = {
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
["Cachiporrazo feroz"] = {
174439,
},
["El sigilo de la Mano Negra"] = {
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
1244249,
1244252,
1244265,
1244964,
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
["Explosión fulminante"] = {
174499,
199686,
199687,
271148,
275384,
471303,
},
["Triturizador X-5023"] = {
174501,
},
["Protocolo P.A.E.I"] = {
174502,
174504,
},
["Protocolo Sublimega-Z"] = {
174506,
},
["Convocar a la fiesta"] = {
174507,
178158,
178159,
},
["Unidad espita"] = {
174508,
},
["Combina el Módulo de control de subasta"] = {
174513,
},
["Une el módulo de idioma universal"] = {
174515,
},
["Une el módulo de súper enfriamiento"] = {
174521,
},
["Une el módulo de poder cíclico"] = {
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
["Habilidad de Illona: guardián de los antiguos reyes"] = {
174537,
},
["Esporas de champiñón"] = {
174539,
},
["Visual de solo Trascendencia de teletransporte"] = {
174542,
},
["Lluvia de cenizas"] = {
174547,
175308,
175309,
},
["Habilidad de Aeda: Invocar infernal"] = {
174550,
},
["Hueva de pez"] = {
174551,
},
["Habilidad de Delvar: Aliento de Sindragosa"] = {
174553,
},
["Destruir el tótem Grito de Guerra"] = {
174554,
},
["Habilidad de Vivianne: Meteoro"] = {
174557,
},
["Habilidad de Ishaal: Los últimos ritos"] = {
174560,
},
["Habilidad de Leorajh: ansia de sangre primigenia"] = {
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
["Aliviar armadura"] = {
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
["Daño Arcano"] = {
174576,
},
["Moriste"] = {
174577,
},
["Prueba de texto de transmisión mundial"] = {
174582,
},
["Invocar un porteador"] = {
174583,
174603,
},
["Invocar un tótem de chamán"] = {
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
["Summon Beam Bunny"] = {
174588,
},
["Espada del verdugo"] = {
174589,
},
["Coleta láser"] = {
174590,
174591,
},
["Salpicadura pestilente"] = {
174593,
},
["Come costillas"] = {
174594,
},
["Come pollo"] = {
174598,
174778,
197742,
243870,
370740,
},
["Hoja segadora"] = {
174599,
},
["Invocar un cajón"] = {
174602,
},
["Alma de llamas"] = {
174604,
174612,
174623,
202420,
242602,
},
["Engendro de armas fantasmales"] = {
174605,
},
["Invocar arma fantasmal"] = {
174608,
},
["Pez pálido ciego"] = {
174613,
},
["Grieta de viento"] = {
174614,
},
["Un portador digno: Terokk se transforma"] = {
174616,
},
["Seguidor: Thisalee Cuervo"] = {
174618,
},
["Seguidor: Choluna"] = {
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
},
["Regreso espectral"] = {
174625,
174626,
},
["Caravana Gran Magullador"] = {
174630,
176184,
},
["Cristales resonadores"] = {
174634,
},
["El cuerno perdido de Nesingwary"] = {
174650,
},
["Pergamino de convocar a Yu'lon, el Dragón de Jade"] = {
174662,
},
["Visual de Invocar a Yu'lon"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["Legión Ají"] = {
174707,
},
["Renacimiento de Yu'lon"] = {
174710,
174711,
},
["Borracho."] = {
174714,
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
["Avivar la llama de la fogata"] = {
174723,
},
["Tirar bombas encendidas"] = {
174726,
},
["Tomar arma"] = {
174728,
},
["Tromba de bolas de Fuego vil"] = {
174730,
174733,
},
["Grupo de bombas encendidas"] = {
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
["Hachadistante"] = {
174744,
174757,
},
["Ligado a la muerte"] = {
174745,
174746,
174747,
174748,
},
["Invocar un maligno en llamas"] = {
174749,
},
["Susurro de jefe Azuka"] = {
174751,
},
["Invocar un maligno Llamas de las Sombras"] = {
174753,
},
["Esferas Arcanas"] = {
174755,
174756,
},
["Patada descomunal"] = {
174758,
198549,
},
["Hachas de Pokhar"] = {
174759,
},
["Cuerno de señales"] = {
174760,
},
["Aura rylak"] = {
174762,
174763,
},
["Nube de polvo de tierra"] = {
174764,
},
["Quemar misiva"] = {
174765,
},
["Misiva Sargerei"] = {
174766,
},
["Lanzador del coliseo"] = {
174767,
176148,
},
["Invocar pergamino"] = {
174771,
174772,
},
["Gases agotados"] = {
174773,
174774,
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
["Send Local Event 42929 to Headhunter"] = {
174783,
},
["Crecimiento regenerativo"] = {
174787,
},
["Coliseum Debug"] = {
174789,
},
["Explosión profunda"] = {
174793,
},
["Temblor de estampida"] = {
174797,
},
["Raider Sack Cosmetic"] = {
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
["Expulsión del vacío"] = {
174811,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["Viñeta de conversación de Víborazote"] = {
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
["Collar de diente de garn"] = {
174823,
},
["Maga de la fortaleza"] = {
174827,
},
["Aprende a bailar"] = {
174828,
},
["Profesional de Hearthstone"] = {
174829,
},
["Engullir"] = {
174830,
174831,
321392,
321396,
321397,
},
["Ataque acuático"] = {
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
["Salva de Rayo de lava vil"] = {
174843,
},
["Tajo debilitante"] = {
174844,
},
["Verificador de la muerte"] = {
174846,
},
["Abandonar \"Salvando la situación\""] = {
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
["Huevos machacadores"] = {
174866,
174870,
175060,
},
["Portando mena"] = {
174871,
},
["Canal de Fuego"] = {
174883,
},
["Beneficio de Tormmok: Maestro armero"] = {
174886,
},
["Beneficio de Illona: luz guía"] = {
174887,
},
["Beneficio de Aeda: ritual de invocación"] = {
174889,
},
["Te están desplazando"] = {
174890,
},
["¡Golpe Wibson!"] = {
174891,
},
["Ocultarse detrás de Wibson"] = {
174895,
},
["Ácido arcado"] = {
174898,
1262616,
1262645,
1262649,
1262653,
1262655,
},
["Cólera de Wibson"] = {
174899,
},
["Minas de Escoria inestables"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["Beneficio de Delvar: Portón de la muerte"] = {
174904,
},
["Coliseum Faction Override"] = {
174906,
},
["Grilletes de Garrosh"] = {
174907,
},
["Beneficio de Vivianne: Portal: fortaleza"] = {
174909,
},
["Mina de Escoria inestable"] = {
174910,
},
["Llama a retorcedores Espinácida"] = {
174912,
174929,
},
["Reliquias de Grito de Guerra"] = {
174913,
},
["¡Potenciar!"] = {
174914,
},
["Matar: Wibson"] = {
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
["Hueso retorcido"] = {
174924,
},
["Beneficio de Ishaal: mensajero cuervo"] = {
174927,
},
["Misil extra de Lanzamiento empalador"] = {
174933,
},
["Agua rejuvenecedora"] = {
174934,
},
["¡Escoria ácida!"] = {
174935,
},
["Monzón de espinas"] = {
174936,
174937,
},
["Depósito Riel Siniestro"] = {
174940,
174941,
178417,
387282,
387287,
387366,
},
["Montón de barro"] = {
174942,
},
["Invocar los restos de los Grito de Guerra"] = {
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
["Invocar los restos de lobato"] = {
174948,
},
["Invocar hueso retorcido"] = {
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
["Rugido de los sacudetierras"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["Beneficio de Leorajh: hablavientos"] = {
174965,
},
["Unused"] = {
174966,
247820,
429884,
429886,
},
["Mensaje del ganador"] = {
174969,
},
["Nagrand: nódulo de taxi de la Alianza"] = {
174970,
},
["Nagrand: nódulo de taxi de la Horda"] = {
174972,
},
["Seguidor: Aknor Liberacero"] = {
174973,
},
["Seguidor: Sacerdote de la Garra Ishaal"] = {
174975,
},
["Tempestad inestable"] = {
174976,
174981,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Ilusión: drenar sangre"] = {
174979,
217262,
},
["Cubierta ácida resbaladiza"] = {
174980,
174982,
},
["Machaca y agarra"] = {
174983,
},
["Seguidor: Leeroy Jenkins"] = {
174984,
},
["Espadas de Tormmok"] = {
174985,
175019,
},
["Pensamientos fragmentados"] = {
174988,
},
["Tropel de embates"] = {
174989,
},
["Seguidor: Kurekk Guardia de la Garra"] = {
174991,
},
["Invocar aguijoneros Hojenjambre"] = {
174993,
},
["Aire cáustico"] = {
174994,
},
["Fallaste"] = {
174995,
},
["Corriente de purificación"] = {
174996,
},
["Aliento zumbador"] = {
174997,
},
["Tank Healing"] = {
175000,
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
["Siuuup"] = {
175008,
},
["Siup"] = {
175009,
},
["Seguidor: Delvar Puño de Hierro"] = {
175015,
176224,
},
["Seguidor: Leorajh"] = {
175017,
},
["Prueba de frasco"] = {
175021,
},
["Reclamando"] = {
175024,
269033,
269035,
274140,
276746,
276747,
1233250,
1294640,
},
["Seguidor: Ziri'ak"] = {
175025,
},
["Rociador asqueroso"] = {
175027,
},
["Invocación Arcana"] = {
175028,
175029,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["Modo asedio"] = {
175032,
},
["Puesto de avanzada Lanza de Guerra a Bastión Escudo de Tormenta"] = {
175042,
},
["Liberándote"] = {
175051,
193017,
257322,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["Campeón del coliseo"] = {
175059,
176747,
},
["Coscorrón"] = {
175062,
253396,
},
["Picar finamente"] = {
175064,
175066,
175067,
175068,
},
["¡A bailar!"] = {
175065,
413375,
417128,
},
["Tick"] = {
175069,
},
["Ilusión: espíritu de jade"] = {
175070,
217266,
},
["Ilusión: estigma de Escarcha"] = {
175071,
217448,
},
["Ilusión: lengua de fuego"] = {
175072,
217447,
},
["Ilusión: viento furioso"] = {
175074,
217450,
},
["Goren Nibbler"] = {
175075,
},
["Ilusión: vida terrestre"] = {
175076,
217446,
},
["Ilusión: muerdepiedras"] = {
175078,
217449,
},
["Sumersión de muelas"] = {
175082,
},
["Ilusión: aliviar"] = {
175085,
217264,
},
["Ilusión: canto del río"] = {
175086,
},
["Escoria reanimada"] = {
175088,
175089,
175091,
175941,
175954,
175963,
},
["Actualizar recursos en Aplicar"] = {
175090,
},
["Estandarte de batalla del comandante"] = {
175092,
175095,
},
["Recompensa"] = {
175093,
175094,
178365,
178366,
361920,
384914,
384965,
385093,
395081,
397191,
461316,
},
["Coraza de hierro"] = {
175097,
},
["Sangre profanada"] = {
175098,
175101,
},
["Rayo de rocío"] = {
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
["Portar saco"] = {
175121,
175394,
},
["Aliento de espíritu de fuego"] = {
175124,
},
["Montar gronnito"] = {
175125,
},
["Fuera de los límites del coliseo"] = {
175126,
},
["Iniciar P2 (Suelo dañado)"] = {
175127,
},
["Enjambre de misiles"] = {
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
["Baba explosiva"] = {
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
["Triturador filoso"] = {
175147,
175148,
175149,
175150,
},
["Mil colmillos"] = {
175151,
},
["Frenesí colmillador"] = {
175153,
},
["Vínculo de la manada"] = {
175154,
},
["Listo 2HL"] = {
175155,
},
["Pellizco doloroso"] = {
175156,
},
["Bastión Escudo de Tormenta a puesto de avanzada Lanza de Guerra"] = {
175157,
177799,
},
["Lanzamiento de misión de marginados exaltados"] = {
175159,
},
["Empujón de misión de marginados exaltados"] = {
175160,
},
["Chorro burbujeante"] = {
175161,
},
["Estallido de piedra"] = {
175162,
},
["Ilusión: llamas de Ragnaros"] = {
175165,
217451,
},
["¡Hora de comer!"] = {
175169,
175170,
175171,
175172,
},
["Campo del vacío"] = {
175174,
175177,
175181,
175183,
},
["Destrucción de las terrazas"] = {
175178,
178300,
},
["Tierra ácida"] = {
175179,
},
["Desaparece a Maraad"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["Caída de la oscuridad"] = {
175191,
175193,
},
["Destrucción de las terrazas: Cancelar escena"] = {
175198,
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
["Daga envenenadas"] = {
175236,
175240,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["Salivar paralizadora"] = {
175241,
},
["Set Health (Random 65%-85%)"] = {
175248,
244972,
},
["Bajo presión"] = {
175256,
},
["Sumersión goren cultivada"] = {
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
["Supresión arqueada"] = {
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
["Portando cajón de contención de escoria"] = {
175285,
},
["Armadura del vacío"] = {
175286,
},
["Conversación de Sean Marblanco"] = {
175288,
},
["Lanzar cajón de contención de escoria"] = {
175290,
},
["Deflagración de escoria"] = {
175295,
},
["La oscuridad cae: Fase personal desaparece instantáneamente"] = {
175298,
},
["Aliento de cenizas"] = {
175302,
180033,
228785,
236561,
1283598,
1283600,
},
["El lado oscuro de la luna: Fase personal desaparece instantáneamente"] = {
175304,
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
["Festival de sangre"] = {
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
["Cascabel aterrador"] = {
175360,
},
["El Rey Garra: aura de bloqueo de objetivo de bonificación"] = {
175361,
},
["Sanketsu"] = {
175364,
},
["Expiación"] = {
175366,
211348,
331836,
346703,
},
["Encanto de Nat"] = {
175369,
},
["Apaleador de cadáveres"] = {
175373,
},
["Visual de guardaespaldas"] = {
175374,
175375,
175376,
175380,
175382,
175383,
175384,
175385,
},
["Listo 1H"] = {
175387,
},
["Tarot oceánico"] = {
175389,
},
["Tarot jocoso"] = {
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
["En el balcón B"] = {
175398,
},
["En el balcón A"] = {
175399,
},
["Aplastador de hierro"] = {
175400,
175401,
},
["Aliento de lava giratorio"] = {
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
["¡¡¡EXCAVA!!!"] = {
175415,
},
["Un disfraz ingenioso"] = {
175416,
175819,
},
["Viendos llameantes"] = {
175417,
175420,
175421,
175423,
175424,
},
["Sin aura de resucitación"] = {
175422,
},
["Sacudidor de tierra"] = {
175428,
},
["Bendición de K'ara"] = {
175431,
175432,
},
["Aumento fuerte"] = {
175439,
},
["Completa el Aura de no resucitación"] = {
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
["Molinillo de hueso"] = {
175453,
175454,
204892,
204903,
},
["Rendir pleitesía"] = {
175455,
191515,
191516,
220291,
220293,
220525,
220526,
},
["Híper aumento"] = {
175456,
},
["Aumento de enfoque"] = {
175457,
},
["¡Llama prendida!"] = {
175458,
175459,
},
["Ayudante de esclavos"] = {
175460,
},
["Corte sádico"] = {
175461,
},
["Flagelo azotador"] = {
175462,
},
["Frenesí sádico"] = {
175463,
},
["Caricia"] = {
175466,
175469,
224326,
255537,
261363,
277560,
373227,
375502,
381914,
382575,
383177,
383712,
384569,
384984,
386060,
389957,
390584,
391971,
394200,
405390,
406024,
427686,
428973,
438995,
456849,
457673,
457698,
467800,
470334,
473259,
473314,
1242794,
1259154,
1263138,
1270728,
1291365,
1292019,
1313809,
},
["Toxina potente"] = {
175467,
},
["Recuperar artefactos"] = {
175470,
},
["Rayo de Fuego vil"] = {
175479,
180327,
228930,
},
["Lluvia vil"] = {
175480,
175484,
218760,
218761,
218762,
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
["Bengala vil"] = {
175487,
175488,
175489,
},
["Atacar pálido"] = {
175491,
175505,
},
["Pálido cercano"] = {
175492,
175504,
},
["Crédito por muerte Magnarok"] = {
175493,
175580,
177658,
},
["Teletransportar al comienzo del Coliseo"] = {
175494,
},
["Llama retorcida"] = {
175495,
175497,
175501,
175506,
},
["Cancela Auras inválidas"] = {
175496,
},
["Llamarada de la Legión"] = {
175507,
175512,
},
["Un portador digno: abandonar"] = {
175508,
},
["Luz guiadora"] = {
175509,
175511,
175516,
},
["Carta de Hearthstone autografiada"] = {
175513,
},
["Elige un objetivo de consumo"] = {
175514,
},
["Jugador en el balcón A"] = {
175515,
},
["Jugador en el balcón B"] = {
175518,
},
["La esencia de la llama"] = {
175519,
175600,
},
["Carga de Murloc"] = {
175520,
175521,
175523,
175524,
},
["Portal: fortaleza"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["Alivio Arcano"] = {
175535,
},
["Primera vez en la fortaleza"] = {
175536,
},
["¡Abajo!"] = {
175537,
175538,
175889,
175890,
},
["Comunión del vacío"] = {
175539,
},
["Crédito por muerte de Firaga"] = {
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
["¡Quemados!"] = {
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
["Toque del vacío"] = {
175581,
},
["Esencia de Gota de llama"] = {
175582,
175584,
},
["Llamarada viviente"] = {
175583,
175585,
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
293947,
293948,
293959,
293980,
293982,
403973,
403977,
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
["Misión Invis 18"] = {
175591,
},
["Potenciación arconita"] = {
175592,
},
["Suministros del concejo: Fortaleza"] = {
175595,
175669,
},
["Suministros del concejo: Velocidad"] = {
175596,
175667,
},
["Suministros del concejo: Renovación"] = {
175597,
175662,
},
["Salto devorador"] = {
175598,
339629,
339649,
},
["Garras corruptas"] = {
175601,
},
["Escoria atrapadora"] = {
175603,
175605,
},
["Ascender a Aguja del Filo"] = {
175604,
},
["Recogiendo..."] = {
175606,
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
["Latigazo arterial"] = {
175611,
219182,
},
["Quemar posesiones"] = {
175615,
},
["Colmihielo"] = {
175617,
},
["Golpe de tentáculo"] = {
175619,
245005,
},
["Valor del Consejo"] = {
175623,
},
["Heridas letales severas"] = {
175624,
},
["Cabezazo ardiente"] = {
175626,
},
["Garra de los desterrados"] = {
175630,
},
["Calavera burlona"] = {
175632,
175639,
},
["Estandarte de batalla inspirador"] = {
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
1236583,
1236711,
},
["Fusión... ¿por fuego?"] = {
175655,
},
["Escoragnarok"] = {
175659,
},
["Portar pergamino"] = {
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
["Empacando mena explosiva"] = {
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
["Enjambre de colaguijón"] = {
175676,
175677,
},
["Control de la Naturaleza"] = {
175682,
},
["Derribo feral"] = {
175684,
},
["Poder cesante"] = {
175686,
},
["Vacío del alma"] = {
175694,
175695,
175696,
175698,
},
["Técnica de inutilización"] = {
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
["Invocar un pícaro ardiente"] = {
175711,
},
["Invocar pícaro de fuego vil"] = {
175712,
},
["Invocar un tramposo Llamasombra"] = {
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
["Paladín protector"] = {
175733,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Guardaespaldas saberon"] = {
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
["Garras desagradables del gran Afilado"] = {
175747,
},
["Aliento de escoria"] = {
175748,
175752,
196694,
207284,
226424,
},
["Prisión de viento"] = {
175749,
},
["Cristal llameante"] = {
175750,
},
["Sr. Pellizcos"] = {
175753,
},
["El salvaje viaje de Tenacitas"] = {
175754,
},
["Distribuir perdigón de comida"] = {
175758,
175794,
},
["Tictac"] = {
175759,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["Ídolo arakkoa"] = {
175761,
},
["Notas del cartógrafo draénico"] = {
175764,
},
["Poder del ogron"] = {
175766,
176029,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Alas de los desterrados"] = {
175771,
},
["Pila de rocas"] = {
175772,
176610,
},
["Ultra-refined Nutrient Sphere Cosmetic"] = {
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
["Babosas de Aggro"] = {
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
["Liberar al trabajador arakkoa"] = {
175795,
},
["Súper bien alimentado"] = {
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
["Pisotón hambriento"] = {
175810,
},
["FX temp. de gigante marino"] = {
175813,
},
["Poción de acción viva draénico"] = {
175817,
175867,
},
["Festín (Lanzamiento de IA)"] = {
175818,
},
["Ira pura"] = {
175821,
},
["Invocar martillo"] = {
175822,
},
["Invocar un busto"] = {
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
["Energía ápice"] = {
175838,
175843,
},
["Camino sobre el agua draénico"] = {
175841,
},
["Pesadillas ilusorias"] = {
175847,
},
["Invocar a Grulkor en Corazón Exánime"] = {
175852,
},
["Teletransporte de Mar'gok"] = {
175855,
},
["Lava aplastadora"] = {
175857,
175878,
175882,
175883,
175886,
},
["Retake Faronaar: Libram of Fel Knowledge Impact"] = {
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
["Elixir draénico para caminar sobre el agua"] = {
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
["Vestidos flotantes"] = {
175885,
175908,
},
["Obtener mapa del tesoro: Pirofrío"] = {
175887,
},
["Saltar al foso"] = {
175888,
},
["Obtener mapa del tesoro: Valle Sombraluna"] = {
175894,
},
["Obtener mapa del tesoro: Gorgrond"] = {
175895,
},
["Obtener mapa del tesoro: Talador"] = {
175896,
},
["Obtener mapa del tesoro: Pináculos de Arak"] = {
175897,
},
["Obtener mapa del tesoro: Nagrand"] = {
175898,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["Destripador llameante"] = {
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
["El silbato del Capitán"] = {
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
["Giga machaque"] = {
175953,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["Pisada trepidante"] = {
175956,
},
["Ping Summoner"] = {
175958,
273033,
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
["Lluvia de escoria"] = {
175981,
175982,
},
["Visual de Lluvia de escoria"] = {
175983,
175985,
},
["Convertir demonio"] = {
175984,
},
["Invocar demonio convertido"] = {
175989,
},
["Gran cerveza del gran Grob"] = {
175990,
},
["Aullador de la Muerte"] = {
175992,
},
["Fuerza torpe"] = {
175993,
},
["Cinemática final de Pirofrío"] = {
175994,
175995,
175996,
176929,
},
["Estado tocado del vacío"] = {
175999,
},
["Vides salvajes"] = {
176001,
176004,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["Erigir pilares de fuego"] = {
176008,
329419,
},
["Ira demoníaca"] = {
176009,
176932,
177888,
193439,
193440,
240934,
474197,
1223533,
},
["Cultivar mandrágora salvaje"] = {
176013,
176014,
},
["Libro del renacimiento"] = {
176021,
},
["Enfadándose"] = {
176023,
176024,
241594,
},
["Corona de lava"] = {
176025,
176027,
192571,
192631,
193353,
213212,
213216,
},
["Céfiro del vacío"] = {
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
["Café de minero"] = {
176049,
},
["Brebaje elegante de Grob"] = {
176057,
},
["Secretos de la sastrería de Draenor"] = {
176058,
},
["Manía desatada"] = {
176059,
},
["Pico de minería preservado"] = {
176061,
},
["Dar crédito de misión de Ketya Hierrotriturado"] = {
176063,
},
["Esporas siniestras"] = {
176064,
},
["Golpe de fénix"] = {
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
["Viaje en el tiempo: las Tierras Devastadas"] = {
176068,
},
["Vigía de salud del jugador"] = {
176073,
},
["Seguidora: Forestal oscura Velonara"] = {
176075,
},
["Seleccionado por el mago de la torre."] = {
176076,
},
["Lanza Destello de Luz"] = {
176077,
},
["Lanza Imposición de manos"] = {
176078,
},
["Rompedor de voluntad"] = {
176079,
227670,
227672,
},
["Secretos de la joyería de Draenor"] = {
176087,
},
["Los secretos de la peletería de Draenor"] = {
176089,
},
["El secreto de la herrería de Draenor"] = {
176090,
},
["Llamas del Fénix"] = {
176098,
194466,
224637,
257541,
257542,
420182,
420183,
450463,
450506,
},
["Seguidora: Hulda Hoja de las Sombras"] = {
176101,
},
["Fíjate en Maladaar"] = {
176102,
176103,
},
["Instrucciones"] = {
176104,
},
["Misiles de búsqueda de no-rylak"] = {
176105,
},
["Poción de agilidad draénica de Camorrista"] = {
176107,
},
["Poción de intelecto draénica de Camorrista"] = {
176108,
},
["Poción de fuerza draénica de Camorrista"] = {
176109,
},
["Transformar: Genio"] = {
176110,
},
["Tónico sanador de Camorrista"] = {
176114,
},
["Pezuña temible"] = {
176118,
326400,
},
["Arenas punzantes"] = {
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
["Polluelo Sempibrote"] = {
176137,
},
["Compañero de centinela"] = {
176140,
},
["Escoria endurecida"] = {
176141,
},
["Asesinar a elemental"] = {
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
["Susurros demenciales"] = {
176151,
385481,
},
["La suerte juega a favor de los valientes"] = {
176153,
176154,
},
["Marca jugadores para cola gratuita"] = {
176155,
},
["Martillado"] = {
176156,
},
["Introducción de cinemática final de Tanaan"] = {
176159,
177078,
177079,
},
["Transformar: Doubtfire"] = {
176161,
},
["Aura seleccionadora de la torre del mago"] = {
176162,
},
["Campo de congelamiento"] = {
176163,
176165,
176169,
},
["Runa antigua"] = {
176164,
176216,
176229,
},
["Invocar clamavacío"] = {
176166,
1262523,
},
["Desaparición del clamavacío"] = {
176167,
},
["Aura de desaparición del clamavacío"] = {
176168,
},
["Tormenta de Fuego de magma"] = {
176171,
176172,
176178,
176181,
176182,
176183,
},
["Fuego de la duda"] = {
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
["Duplicar molino"] = {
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
["Misión completada Pelear/Matar/Rendir pleitesía"] = {
176200,
},
["Invocar a Mok'e"] = {
176201,
},
["Vientos congelados"] = {
176207,
176215,
},
["Cargando rodar"] = {
176210,
},
["Cargando carga"] = {
176211,
},
["Fragmento de hielo de Viento congelado cosmético"] = {
176213,
},
["¡Poderoso!"] = {
176214,
},
["Patear canasta"] = {
176222,
},
["Enviar al perdedor el premio al último"] = {
176223,
},
["Señalar para premio al último"] = {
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
["Establecer activadores de gladiadores"] = {
176239,
},
["Teletransporte: Lanza de guerra"] = {
176242,
},
["Teletransporte: Escudo de Tormenta"] = {
176248,
},
["Puños de madera"] = {
176249,
},
["Recuperación rápida"] = {
176253,
391368,
},
["Ráfaga terránea"] = {
176259,
178679,
178682,
},
["Vientos Rasganorte"] = {
176267,
},
["Visual de ánima de sombra"] = {
176272,
},
["Vacío usurpador"] = {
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
["Activador de área de controlador de conejillo"] = {
176294,
},
["¡Abran las compuertas de bombas!"] = {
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
["Infiltrarse en los Sargerei"] = {
176319,
},
["Cinemática de la batalla por Shattrath"] = {
176320,
176321,
176323,
176880,
},
["Llave de jaula para ogro"] = {
176324,
},
["Pacto atemporal"] = {
176325,
},
["Crear brebaje cabeza nublada"] = {
176348,
},
["Tiene el brebaje cabeza nublada"] = {
176372,
},
["Brebaje cabeza nublada"] = {
176375,
},
["Brebaje cabeza nublada (consumir brebaje)"] = {
176376,
},
["Bebe el brebaje cabeza nublada"] = {
176378,
},
["Cordero grasoso"] = {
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
["Tienda fina azul y dorada"] = {
176392,
},
["[DND]Anillo de mejora"] = {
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
["Hachas Llama de las Sombras"] = {
176395,
176396,
176400,
},
["Tienda fina azul y morada"] = {
176397,
},
["Collera con pinchos"] = {
176398,
176428,
},
["Tienda fina azul y verde"] = {
176399,
},
["Tienda piel de hierro"] = {
176401,
},
["Tienda del exiliado"] = {
176402,
},
["Llavero"] = {
176403,
176406,
258254,
},
["Tienda del encantador"] = {
176404,
},
["Tienda de cuero salvaje"] = {
176405,
},
["Tienda del archimago"] = {
176408,
},
["Tienda del bruto"] = {
176409,
},
["Enredar vides"] = {
176410,
178118,
},
["Tienda de robustez"] = {
176411,
},
["Tienda del cruzado"] = {
176412,
},
["Tienda de elfo de sangre"] = {
176413,
},
["Tienda del elfo noble"] = {
176414,
},
["Casucha del Tejemuerte"] = {
176415,
},
["Cabaña de retazos"] = {
176416,
},
["Retiro de Elune"] = {
176417,
},
["Alcance de Orgrimmar"] = {
176418,
},
["Tienda simple"] = {
176420,
},
["Tienda angustiosamente peluda"] = {
176421,
},
["Tienda de la Alianza decorada"] = {
176422,
},
["Tienda de la Horda decorada"] = {
176424,
},
["Casucha del doctor vudú"] = {
176425,
},
["Tienda de púas del nómada"] = {
176426,
},
["El famoso pulidor de Moroes"] = {
176438,
},
["Fin del tiempo"] = {
176439,
},
["Pira de Llama de las Sombras"] = {
176440,
176441,
176442,
176445,
176446,
176449,
},
["Mundo - Sin pantalones, sin cinturón, sin camisa"] = {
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
},
["Un parpadeo en el tiempo"] = {
176459,
},
["La insensata perseverancia de Kyb"] = {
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
["Last Steps - Abandon"] = {
176477,
176478,
},
["Prisión solar"] = {
176479,
},
["Interactuar con la mesa de dibujo"] = {
176480,
176723,
},
["Enfrentar a los demonios: abandonar"] = {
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
420286,
463482,
1250167,
1250183,
1276358,
},
["Red de púas"] = {
176502,
},
["Orden de mercader de Draenor"] = {
176513,
},
["Veneno emergente"] = {
176515,
},
["Generación de hechizos de llamas"] = {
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
193642,
320003,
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
["Recoge los planes"] = {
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
["Abrir el códice"] = {
176535,
},
["Ojos del Abismo"] = {
176537,
},
["Indicador de rango de la mirada"] = {
176539,
},
["Garras de las Sombras"] = {
176542,
183946,
183948,
183952,
},
["Invocar emboscador de la Horda de Hierro"] = {
176547,
176557,
176558,
},
["Garrison - Invasion - Assign Score Credit - Bronze"] = {
176550,
},
["Garrison - Invasion - Assign Score Credit - Silver"] = {
176551,
},
["Cadena de púas"] = {
176552,
178045,
178046,
},
["Garrison - Invasion - Assign Score Credit - Gold"] = {
176553,
},
["Engendro de orco macho (emerger)"] = {
176554,
176555,
},
["Precio por tu cabeza"] = {
176556,
176562,
176564,
},
["Vientos veloces"] = {
176559,
},
["Invocar prevención del emboscador de la Horda de Hierro"] = {
176561,
},
["Aparición de humo (espíritu de león)"] = {
176563,
},
["Seguidor: Molino"] = {
176571,
215152,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["Visuales de transición"] = {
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
["Toque de los Naaru"] = {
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
["Poza de ácido sulfúrico"] = {
176622,
176623,
},
["Golpe aniquilante"] = {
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
["Tajacarne"] = {
176634,
176635,
},
["Carga santificada"] = {
176637,
176638,
},
["Furtivo"] = {
176643,
176645,
176661,
},
["Consuelo de la forja"] = {
176644,
},
["Atracción abisal"] = {
176646,
176647,
176684,
},
["Empuja el cadáver a la fase de secuelas"] = {
176650,
176651,
},
["Debug"] = {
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
451009,
},
["Invoca una furia de lava"] = {
176663,
176664,
},
["Cráneo Ríefeliz"] = {
176665,
},
["Tótem hace cosquillas"] = {
176668,
176669,
},
["Pelota titánica"] = {
176674,
},
["Gotas del cielo"] = {
176675,
176677,
176680,
},
["Ojo demoníaco"] = {
176678,
211911,
},
["Escudo de los Naaru"] = {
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
336666,
336667,
336668,
336669,
},
["Machaque divino"] = {
176689,
176694,
},
["Sacroarcano"] = {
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
["Rayo fantasma"] = {
176696,
1250059,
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
["Invoca al cristal de defensa de Shattrath"] = {
176706,
},
["Estrellas de Hierro explosivas"] = {
176714,
},
["Estrella de Hierro explosiva"] = {
176717,
176746,
},
["Aura de chirrido"] = {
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
["Goren \"Tronco\" Rodante"] = {
176759,
},
["Rodillo de Estrella de Hierro"] = {
176762,
},
["¡Impacto!"] = {
176763,
},
["Piedra del Campeón"] = {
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
["¡ADVERTENCIA!"] = {
176781,
},
["Energía vital"] = {
176783,
177479,
178073,
257673,
},
["Campo de dolor"] = {
176784,
},
["Salvalmas"] = {
176785,
176787,
},
["Reflejalmas"] = {
176788,
176789,
},
["Portal: Ashran"] = {
176792,
},
["Energía rejuvenecedora"] = {
176793,
177480,
},
["Indagar alimentos"] = {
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
["Quest Complete: 37318"] = {
176801,
},
["Quest Accept: 37318"] = {
176808,
},
["Dar un golpecito"] = {
176821,
310063,
310072,
},
["Evocador del Ancestro"] = {
176832,
},
["Reproducción genérica temporal mono"] = {
176834,
},
["Temporizador de música del destino de Karabor"] = {
176835,
178705,
},
["Sin martillo"] = {
176839,
},
["Cantidades de recompensa de misión de joyería"] = {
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
["Híper"] = {
176853,
},
["Vides monstruosas"] = {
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
["Resistencia impecable"] = {
176869,
},
["Reproducir quinta pista"] = {
176872,
},
["Terror de tensor"] = {
176873,
},
["Visión del Cíclope"] = {
176876,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
},
["Lub-Dub"] = {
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
["Vial de toxina turbulento"] = {
176883,
},
["Reliquia de mendacidad turbulenta"] = {
176884,
},
["Sello de desafío turbulento"] = {
176885,
},
["Fíjate en Yrel"] = {
176886,
},
["Carta furiosa de la Fiesta de la Cerveza"] = {
176887,
},
["Tablero de Hearthstone"] = {
176888,
},
["Carta de Hearthstone dorada: Lord Jaraxxus"] = {
176889,
},
["Mano ganadora"] = {
176890,
},
["Invocar pincho"] = {
176893,
235342,
},
["Diario de Farondis"] = {
176894,
177080,
},
["Bandera de victoria de la Alianza"] = {
176895,
},
["Bandera de victoria de la Horda"] = {
176896,
},
["Bandera de victoria del señor de la Guerra"] = {
176897,
},
["Gnomobulación"] = {
176898,
},
["Estandarte de gladiador"] = {
176899,
176900,
},
["Estandarte de señor de la Guerra"] = {
176901,
},
["Locura de Chispobang"] = {
176903,
},
["Objeto - Ataques Proc Maestría [Locura de Chispobang]"] = {
176904,
},
["Bomba brillante superpegajosa"] = {
176905,
},
["Decontamination Credit"] = {
176908,
},
["Brazalete de Bajheric"] = {
176912,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Hibisco espinoso Sempibrote"] = {
176914,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Daga dentada"] = {
176916,
},
["Acertijo perpetuo de Pajeet-Nov"] = {
176917,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Señor de las bestias Darmac de Festival de Invierno"] = {
176919,
},
["Controlallamas Ka'graz de Festival de Invierno"] = {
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
["Objeto - Ataques Proc Versatilidad [Estatua de elekk de bronce]"] = {
176930,
},
["Colmillo formidable"] = {
176935,
},
["Objeto - Ataques Proc Maestría [Colmillo formidable]"] = {
176936,
},
["Reliquia de sangre formidable"] = {
176937,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Vasija de fatalidad formidable"] = {
176939,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Orbe de putrefacción formidable"] = {
176941,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Incensario de fe formidable"] = {
176943,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Puño de Hierro"] = {
176948,
},
["Comando Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artífice Romuul"] = {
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
["Phylarch el Siempreverde"] = {
176966,
},
["Aknor Liberacero"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Molino Tormenta de maná"] = {
176971,
220213,
},
["Lantresor del Filo"] = {
176972,
},
["Crindorada"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Champiñón viviente inmaculado"] = {
176978,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Corazón de la Furia"] = {
176980,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Ídolo Corazón de piedra"] = {
176982,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Medallón del Agente Corazón Negro"] = {
176984,
},
["Kimzee Silbapellizco"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Objeto - Ataques Proc Celeridad [Medallón de déspota Corazón Negro]"] = {
176987,
},
["Sacerdote de la Garra Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Robo-placer 8000"] = {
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
["Penny Apaleanalgas"] = {
177002,
},
["Glirin"] = {
177003,
},
["Luchador de foso Vaandaam"] = {
177005,
},
["Espíritu de Xuk Huesudo"] = {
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
["Profesora Vilexplosión"] = {
177010,
},
["Buscalba Rukaryx"] = {
177011,
},
["Hueso Carcajo"] = {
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
["Magister Serena"] = {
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
["Acechagronns Rokas"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Pellejocre"] = {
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
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Monumento a Velen [INTERNAL ONLY]"] = {
177037,
},
["Destino equilibrado"] = {
177038,
},
["Objeto - Ataques Proc Maestría [Destino equilibrado]"] = {
177039,
},
["Latido de Tectus"] = {
177040,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Espíritus gritones"] = {
177042,
},
["Secretos del encantamiento de Draenor"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Secretos de la inscripción de Draenor"] = {
177045,
},
["Alma aullante"] = {
177046,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Ojo contemplativo"] = {
177053,
297314,
297316,
297811,
297843,
359625,
},
["Secretos de la ingeniería de Draenor"] = {
177054,
},
["Objeto - Ataques Proc Versatilidad [Ojo contemplativo]"] = {
177055,
},
["Alto horno"] = {
177056,
188252,
192039,
194487,
194522,
375510,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Esposas y familiares [INTERNAL ONLY]"] = {
177058,
},
["Iiiiic iiiiiic"] = {
177060,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Objeto - Ataques Proc Golpe crítico [Escudo elemental]"] = {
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
},
["Vertiendo escoria"] = {
177083,
},
["Objeto - Proc Maestría"] = {
177085,
177098,
},
["Desinfección"] = {
177086,
},
["Vapor de limpieza"] = {
177087,
},
["Lanzamiento rápido de daga"] = {
177094,
},
["Vigor del maestro de forja"] = {
177096,
},
["Arremetidas con martillo"] = {
177099,
},
["Apaleador"] = {
177102,
},
["¡Grietas!"] = {
177103,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["Aura de tiropuro"] = {
177112,
},
["Invocar bestia"] = {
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
["Grito estridente"] = {
177150,
},
["Presteza devastadora"] = {
177153,
177156,
177162,
},
["Remedio salvaje"] = {
177154,
},
["¡Patada COLOSAL!"] = {
177157,
},
["Incandescencia del Archimago"] = {
177159,
177160,
177161,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Favor de Kor'lok"] = {
177164,
},
["Remolino de cuchillas"] = {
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
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Incandescencia mayor del Archimago"] = {
177172,
177175,
177176,
},
["Pisotón de tiempo"] = {
177179,
},
["Lanzar Rompemundos"] = {
177183,
177184,
177186,
},
["Escupitajo de sulfuro"] = {
177185,
},
["Técnica de espada"] = {
177189,
},
["Morketh Aullidofiloso"] = {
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
177194,
177195,
},
["Generación cosmética de elemental de magma"] = {
177196,
178451,
},
["Selección de bandera de provocar de la Alianza"] = {
177197,
},
["Selección de bandera de provocar de la Horda"] = {
177198,
},
["Selección de bandera de provocar de Señor de la Guerra"] = {
177199,
},
["Bandera de provocar de la Alianza"] = {
177200,
},
["Bandera de provocar de la Horda"] = {
177201,
},
["Bandera de provocar de Señor de la Guerra"] = {
177202,
},
["Marca del rebanacabezas"] = {
177203,
},
["Invocar compañero murciélago"] = {
177204,
},
["Crear demoledor sobrecargado"] = {
177205,
},
["Camino del Vacío"] = {
177206,
},
["Camuflaje botani"] = {
177207,
},
["Crear máquina de asedio sobrecargada"] = {
177208,
},
["Camino de las llamas del Vacío"] = {
177211,
},
["Quimerizo albino"] = {
177212,
},
["Camino de llamas"] = {
177214,
177245,
201909,
},
["Cría de kaliri"] = {
177215,
},
["Vaca pigmea"] = {
177216,
},
["Mordedor"] = {
177217,
},
["Talbuk joven"] = {
177218,
},
["Pezuñitas"] = {
177219,
},
["Luz de Nathaera"] = {
177220,
},
["Céfiro travieso"] = {
177221,
},
["Gélido juguetón"] = {
177222,
},
["Anguila choquedesliz"] = {
177223,
},
["Pétreo risueño"] = {
177224,
},
["Llama jocosa"] = {
177225,
},
["Flor de cardomaleza"] = {
177226,
},
["Fuego solar kaliri"] = {
177227,
},
["Escórpido muertaguijón"] = {
177228,
},
["Tiritón valvarena"] = {
177229,
},
["Cachorro de yesca"] = {
177230,
},
["Nudillatroz falso"] = {
177231,
},
["Argi"] = {
177232,
},
["Baúles"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Escarpezuñas joven"] = {
177235,
},
["Arañuelo pirorred"] = {
177236,
},
["Reptador de la arena chisparazón"] = {
177237,
},
["Serpiente ósea"] = {
177238,
},
["Tintón"] = {
177239,
},
["Alevín octópodo"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Capitán Plumín"] = {
177243,
},
["Escurridizo"] = {
177244,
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
["Calzado de entrenamiento"] = {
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
["Ruedas de entrenamiento"] = {
177257,
},
["Cabeza de ogro gigante"] = {
177258,
},
["Ácido horrible"] = {
177260,
},
["Redirección mágica"] = {
177261,
},
["Cortaalmas"] = {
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
["Tejido de almas"] = {
177263,
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Agilidad de los arakkoa"] = {
177265,
},
["Puñalada mejorada"] = {
177266,
319949,
},
["Proclamación heroica"] = {
177267,
},
["Disparo certero"] = {
177269,
211327,
288613,
},
["Sempibrote"] = {
177270,
392167,
1244286,
1244315,
1244331,
1244341,
1244470,
},
["Cuchilla para miembros"] = {
177271,
177577,
},
["Defensa titánica"] = {
177272,
},
["Daga arrojadiza"] = {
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
["Zumo de sombrafructus"] = {
177304,
},
["Farol del Vacío"] = {
177305,
},
["Cañón antialimaña"] = {
177309,
},
["Aura de diálogo ancestral"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["Camera Shake - Large"] = {
177317,
},
["Deflagración de rocas"] = {
177318,
},
["Bruma de la cascada"] = {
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
["Quest Complete - Ping Questgiver"] = {
177329,
},
["Ojo de Shirrak"] = {
177342,
},
["On Abandon \"On Ebon Wings\""] = {
177343,
},
["Award Loot - PvP - Skirmish - Winner"] = {
177346,
},
["Award Loot - PvP - Skirmish - Loser"] = {
177347,
},
["Invocar champiñón salvaje"] = {
177348,
177349,
},
["Eliminar ilusión"] = {
177355,
},
["Activador de hierro genuino"] = {
177363,
},
["Estría de Roca Negra"] = {
177364,
},
["Dessicus Spawn Visual"] = {
177372,
},
["Repair [DNT]"] = {
177373,
},
["Activar [DNT]"] = {
177382,
177383,
177384,
177385,
},
["Crisol inferior preparado [DNT]"] = {
177386,
177387,
},
["Ola explosiva [DNT]"] = {
177388,
},
["Tormento [DNT]"] = {
177389,
},
["Artefactos recogidos"] = {
177393,
},
["Cargando [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["Sin activación [DNT]"] = {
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
["_JKL Aura de prueba invisible23"] = {
177418,
},
["Hechizo de selección de trampa congelante"] = {
177419,
},
["Forma de cuervo"] = {
177425,
187983,
229645,
},
["Garrison - Summon Lightning Strike, MANY"] = {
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
["Contenido [DNT]"] = {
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
},
["Garrison - Remove Follower on Patrol"] = {
177435,
},
["Is Sitting"] = {
177436,
},
["Darkscryer's Dome"] = {
177437,
},
["Mount-In-Training Whistle: Talbuk"] = {
177440,
},
["Mount-In-Training Whistle: Clefthoof"] = {
177441,
},
["Mount-In-Training Whistle: Boar"] = {
177442,
},
["Mount-In-Training Whistle: Riverbeast"] = {
177443,
},
["Mount-In-Training Whistle: Elekk"] = {
177444,
},
["Mount-In-Training Whistle: Wolf"] = {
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
["Cancelar Abedulus"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["Amistoso con los duendes de jardín ahogados"] = {
177456,
},
["Crédito de muerte 1"] = {
177457,
},
["Rito final"] = {
177459,
266207,
},
["Garrison - Attack - Summon Wounded Defender Kill Credit"] = {
177464,
},
["Crédito de muerte 2"] = {
177468,
},
["Crédito de muerte 3"] = {
177469,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Success"] = {
177471,
},
["Sanador"] = {
177474,
230325,
},
["Cargando el final [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["Piso destrozado"] = {
177487,
},
["Tintura de mercurio de Gak"] = {
177488,
177821,
},
["Visual de avatar de Terokk"] = {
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
["Aguardiente del retozón"] = {
177495,
},
["Sidra para tomar a sorbos de Grom'kar"] = {
177496,
177836,
},
["Crédito de muerte: usar estandarte"] = {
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
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Success"] = {
177540,
},
["Cultivar bestia de vid"] = {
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
342277,
},
["Picadura ponzoñosa"] = {
177575,
313744,
},
["Toxina de sangre"] = {
177576,
},
["Comer elekk"] = {
177580,
},
["Capturar a los espíritus resucitados"] = {
177583,
},
["Capturar al espíritu resucitado"] = {
177584,
},
["Espíritus resucitados capturados"] = {
177585,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Canalización de magma [SOLO USO INTERNO]"] = {
177589,
},
["Claridad repentina"] = {
177594,
},
["Voltereta \"afortunada\""] = {
177597,
},
["Invocar fragmento de hielo"] = {
177598,
177599,
},
["Invocar máquina voladora de bolsillo"] = {
177610,
177611,
},
["Entrega de monedas de 99 de la Horda 100X"] = {
177612,
},
["Arenas del tiempo inferiores"] = {
177619,
},
["Desaparición de bombas de tiempo"] = {
177624,
},
["Invocar lanzallamas"] = {
177628,
},
["Lanzallamas sobrecalentado"] = {
177635,
177636,
},
["Flecha ardiente"] = {
177641,
177642,
177644,
},
["Alfa"] = {
177646,
},
["Rejuvenecer"] = {
177647,
},
["Hechizo 8"] = {
177648,
},
["Hechizo 9"] = {
177649,
},
["Ráfaga nociva"] = {
177652,
},
["Musgo burbujeante"] = {
177653,
},
["Apariencia de guerrero Kor'kron"] = {
177655,
},
["Disfraz de soldado de infantería de Kor'kron"] = {
177656,
177657,
},
["Bajar de un salto [DNT]"] = {
177662,
177663,
},
["El poder del gladiador"] = {
177666,
},
["Fumigación"] = {
177669,
177670,
},
["Sumersión de gusano roca"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["Carga de la Alianza"] = {
177701,
},
["Carga de la Horda"] = {
177702,
},
["Árbol de sanación"] = {
177703,
},
["Garrison - Cosmetic - Human - Accessory"] = {
177706,
},
["Mira de fatalidad de Lord Bombington (DND)"] = {
177707,
},
["Mira de espejo (DND)"] = {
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
["Memoria A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["Canalización de Farondis"] = {
177720,
},
["Sin huesos rotos"] = {
177721,
},
["Aguas encantadas"] = {
177722,
298347,
},
["Memory A: Triggered Scene"] = {
177723,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["Memoria B"] = {
177728,
},
["Aguas agitadas"] = {
177731,
177732,
177733,
177734,
293656,
},
["Bandera de victoria"] = {
177739,
177759,
},
["Doug Test - Script"] = {
177747,
},
["Reducción de pérdida de durabilidad (Camino de Gloria)"] = {
177748,
},
["Marca de jugador de Awbee"] = {
177753,
},
["Invocar a Farondis"] = {
177755,
177816,
178100,
},
["Darle crédito de misión a Iyu"] = {
177758,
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
["Aura de guardián Farondis/Idri"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Barredor de la arena"] = {
177776,
},
["Insignia de la lanza de Vol'jin"] = {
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
["Memoria C"] = {
177789,
},
["Memoria D"] = {
177798,
},
["Puesto de avanzada de Lanza de guerra a Bastión Escudo de Tormenta"] = {
177801,
},
["Impacto de barredor de la arena"] = {
177802,
},
["Llama del horno"] = {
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
["Invocar Mole"] = {
177818,
},
["Cargamento de carne 1"] = {
177827,
},
["Cargamento de carne 2"] = {
177828,
},
["Cargamento de pieles 1"] = {
177829,
},
["Alambique de aguardiente de Retozón"] = {
177830,
},
["Cargamento de pieles 2"] = {
177831,
},
["Cargamento de cuero 1"] = {
177832,
},
["Cargamento de cuero 2"] = {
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
},
["Brasas en el viento"] = {
177854,
177855,
177856,
177858,
177859,
177860,
},
["Come fruta Cola de cardo"] = {
177857,
},
["Sangre sulfúrica"] = {
177866,
177873,
},
["Boss Whalebelly's in Charge: Summon Boss Whalebelly"] = {
177867,
},
["Boss Whalebelly's in Charge: Summon Bildgerudder"] = {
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
["Flema relámpago"] = {
177885,
},
["Aliento fulminante"] = {
177887,
177898,
253880,
},
["Control de enfrentamiento"] = {
177889,
},
["Patada de llamas ascendente"] = {
177891,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["Abre la jaula de ogro"] = {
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
["Suelo fulminante"] = {
177904,
178601,
},
["Capa tóxica"] = {
177905,
177906,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound (Music) - Alliance"] = {
177910,
},
["Cornada tóxica"] = {
177911,
},
["Power Down [DNT]"] = {
177913,
},
["Invocar a Petey"] = {
177914,
},
["Invocar a Pete Jr."] = {
177915,
},
["Invocar al pequeño Peter"] = {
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
["Vínculos de cadena"] = {
177925,
},
["Invocar puesto de esclavos"] = {
177926,
},
["Cosmético de hechizo de engendro amarillo de la sacerdotisa Chakra"] = {
177927,
},
["Reponerse"] = {
177928,
},
["Residuo de las Sombras"] = {
177929,
181205,
181208,
191453,
},
["Purgar con fuego"] = {
177930,
177933,
298991,
},
["Transmisor de misivas"] = {
177936,
},
["Cancelar aura de mina de escoria"] = {
177937,
},
["Controlador de VO"] = {
177947,
},
["Empower [DNT]"] = {
177948,
177953,
177954,
177955,
},
["Abriendo la puerta oxidada de la bóveda"] = {
177956,
},
["Empowered [DNT]"] = {
177957,
},
["Garrison - Attack - Ogron Intro Sound (Ogre Boss)"] = {
177961,
},
["Paliza alucinante"] = {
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
["Aprender taxi: Mirador Sempibrote"] = {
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
["Prototipo de torbellino"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["Derribo de la puerta de la bóveda E"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["Electricidad de la puerta de la bóveda"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound (Iron Horde Boss)"] = {
177988,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Force Group To Start Conversation"] = {
177995,
},
["Parada de taxi de Ashran 03"] = {
177997,
},
["Parada de taxi de Ashran 02"] = {
177998,
},
["Parada de taxi de Ashran 01"] = {
177999,
},
["Parada de taxi de Ashran 00"] = {
178000,
},
["Parada de taxi de Ashran 05"] = {
178001,
},
["Parada de taxi de Ashran 06"] = {
178002,
},
["Depot Boss 1 Conversation 01"] = {
178004,
},
["Depot Boss 1 Conversation 02"] = {
178005,
},
["Prototipo de Ráfaga de lava"] = {
178009,
},
["Prototipo de Descarga de relámpagos"] = {
178010,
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
["Evento: Recolección de mena potenciada"] = {
178019,
},
["Evento: Espíritus resucitados"] = {
178020,
},
["Evento: Fuegos de ogro"] = {
178021,
},
["Evento: Carrera en el estadio"] = {
178022,
},
["Sin ojos"] = {
178027,
},
["Memory D: See Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["Reproducir conversación"] = {
178049,
334052,
342178,
349551,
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
["Teletransporte a la cueva del esclavo"] = {
178078,
},
["Invocar a Athissa"] = {
178079,
},
["Ubicación de zona de Ashran 02"] = {
178084,
},
["Ubicación de zona de Ashran 00"] = {
178085,
},
["Ubicación de zona de Ashran 03"] = {
178086,
},
["Ubicación de zona de Ashran 04"] = {
178087,
},
["Ubicación de zona de Ashran 05"] = {
178088,
},
["Ubicación de zona de Ashran 06"] = {
178089,
},
["Comenzar modo desafío"] = {
178092,
},
["Pacificar de cadena"] = {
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
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Failure"] = {
178106,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Failure"] = {
178108,
},
["Aura de estadística de negación - Sub 10 - Fuerza/Intelecto"] = {
178112,
},
["Aura de estadística de negación - Sub 10 - Agilidad/Intelecto"] = {
178113,
},
["Sternfathom's Pet: Summon Okuna Longtusk"] = {
178117,
},
["Aprendiendo rápidamente"] = {
178119,
},
["La fuga"] = {
178120,
178124,
178126,
178128,
},
["Poder acumulado"] = {
178122,
287071,
375796,
},
["Boss Whalebelly's in Charge: Summon Brashtide Pirate"] = {
178127,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Male"] = {
178133,
},
["Misión completa - Rastreando misión - Ver cofre cerrado - Horda - Ataque de fortaleza"] = {
178136,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Female"] = {
178137,
},
["Lobo Agro"] = {
178138,
},
["Boss Whalebelly's in Charge: Summon Vrykul Harpooner"] = {
178141,
},
["Aura de prueba - Ver corazón cerrado de Gorgorek (Ataque de fortaleza)"] = {
178142,
},
["Cancelar Aura de prueba - Ver corazón cerrado de Gorgorek"] = {
178143,
},
["Boss Whalebelly's in Charge: Summon Zandalaari Striker"] = {
178145,
},
["Activa multihechizos - Aceptar misión - El corazón robado"] = {
178146,
},
["Boss Whalebelly's in Charge: Summon Steamwheedle Rocketeer"] = {
178148,
},
["Limpieza de abandonar misión"] = {
178151,
178483,
178572,
179826,
},
["Encantar armamento"] = {
178168,
},
["Canal cosmético de mutagén botani"] = {
178171,
178172,
},
["Ilusión: mariposas"] = {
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
["El corazón hueco de la montaña"] = {
178191,
},
["Bulbo explosivo"] = {
178192,
},
["Reducción de daño de Tectus te tamaño mediano"] = {
178193,
},
["Mota de reducción de daño de Tectus"] = {
178194,
},
["Crear cargamento: armería"] = {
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
["Pantalones de hierro"] = {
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
["Hombreras de hierro"] = {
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
["Hacha de forja de acero"] = {
178243,
},
["Entrar a las Tierras de las Sombras"] = {
178244,
},
["Égida de forja de acero"] = {
178245,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["Tarot hechizado"] = {
178248,
},
["Tarot hechizado superior"] = {
178249,
},
["Mezcla de espíritu"] = {
178251,
178252,
178253,
178254,
},
["Carga aterrada."] = {
178256,
},
["Colisión de piedra de ritual"] = {
178257,
178258,
},
["Round 1, Fight!: Fight Started Kill Credit"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["Round 1, Fight!: Sternfathom Ride Vehicle Spell"] = {
178267,
},
["Round 1, Fight!: Summon Sternfathom"] = {
178268,
},
["Atar al Manitas Mayor Mekkatorque"] = {
178270,
},
["Round 1, Fight!: Sternfathom's Exit Seat Spell"] = {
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
["Atar al Vindicador Aldar"] = {
178280,
},
["Save Yourself: Summon Farondis Vehicle"] = {
178283,
},
["Informe de Farondis"] = {
178284,
},
["Save Yourself: Teleport In, Start Loc"] = {
178285,
},
["Atar al Sacerdote de las Sombras Sarvis"] = {
178287,
},
["Save Yourself: Summon Doppelganger"] = {
178288,
},
["Atar a Yunquemar"] = {
178289,
},
["Martillo de Yrel"] = {
178290,
},
["Destruction of the Terraces - cancel scene"] = {
178295,
},
["Seguidora: Abuela Geyah"] = {
178303,
},
["Seguidor: Kal'gor el Honorable"] = {
178304,
},
["Ilusión: tiranía gloriosa"] = {
178308,
217454,
},
["Ilusión: victoria primigenia"] = {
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
["Reproducir escena de Cho'gall"] = {
178333,
},
["Rescatando al marinero"] = {
178335,
},
["Cancelar fase de escolta de Maraad"] = {
178336,
},
["Machaque de rocas"] = {
178337,
222378,
222397,
222417,
1306192,
},
["Invocar taxi"] = {
178339,
296011,
296024,
312882,
349039,
349804,
349884,
349885,
363915,
},
["Desaparecer Haratha"] = {
178340,
},
["Acelerador de combate de la fortaleza"] = {
178343,
},
["Maraad Escort Range Check"] = {
178344,
},
["Save Yourself: Summon Athissa A"] = {
178347,
},
["Save Yourself: Summon Parjesh A"] = {
178348,
},
["Save Yourself: Summon Athissa B"] = {
178349,
},
["Save Yourself: Summon Parjesh B"] = {
178350,
},
["Save Yourself: Summon Parjesh C"] = {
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
["Respaldo de evento de introducción"] = {
178370,
},
["Hechizo de defensa de lanzamiento de cañón"] = {
178374,
178375,
178376,
},
["Kor'lok, el Rey ogro"] = {
178380,
},
["Latido de corazón"] = {
178384,
},
["Teletransporte a la Torre de Khadgar"] = {
178386,
},
["Ojo del archimago"] = {
178387,
205305,
},
["Jaula de agarre [DNT]"] = {
178388,
},
["Suelta la jaula [DNT]"] = {
178391,
},
["A Rather Long Walk: Summon Aldryth"] = {
178392,
},
["Agonizar"] = {
178393,
328593,
},
["Atizar fuego [DNT]"] = {
178396,
},
["Algo que hay que hacer: Crédito por muerte de Reúne restos de Recoger artefacto"] = {
178397,
},
["Caldo tibio de asado de yak"] = {
178398,
},
["Atizar fuego B [DNT]"] = {
178399,
},
["El avatar de Terokk: Activar fase de desaparición"] = {
178401,
},
["El avatar de Terokk: Objetivo de bonificación Obstructor de aura"] = {
178403,
},
["Caída de pluma caminante por el tiempo"] = {
178404,
},
["Tiempo de reutilización de Invasión"] = {
178438,
},
["Agujero goren"] = {
178443,
},
["Crea una mejora de armadura"] = {
178444,
212000,
},
["Crear impulso de arma"] = {
178445,
},
["Desplomar agujero goren"] = {
178446,
},
["Invocar al Rodador Lomoácido"] = {
178449,
},
["Comentario del locutor 01"] = {
178455,
},
["Comentario del locutor 02"] = {
178457,
},
["Comentario del locutor Rugido 01"] = {
178460,
},
["Haz psiónico"] = {
178461,
},
["Comentario del locutor Rugido 02"] = {
178462,
},
["Comentario del locutor Rugido 03"] = {
178463,
},
["Comentario del locutor Rugido 04"] = {
178464,
},
["Comentario del locutor Muerte 01"] = {
178465,
},
["Comentario del locutor Muerte 02"] = {
178466,
},
["Comentario del locutor Muerte 03"] = {
178467,
},
["Energía abisal"] = {
178468,
224153,
224154,
224155,
344349,
},
["Ritual pálido [DNT]"] = {
178469,
},
["Ritual pálido activo [DNT]"] = {
178470,
},
["Mejorar seguidor"] = {
178473,
},
["Ritual pálido solo [DNT]"] = {
178474,
},
["Comida de luchador"] = {
178475,
193399,
201514,
201541,
201561,
},
["Paquete de estrella de hierro"] = {
178477,
},
["Barril de beber"] = {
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
["Premio de bronce"] = {
178490,
},
["Premio de plata"] = {
178491,
},
["Premio de oro"] = {
178492,
182787,
},
["Tinta de Ligaguerra"] = {
178497,
},
["El futuro de los Pozarroca: Lanzamiento invertido de inicio de misión"] = {
178498,
},
["Levantar esqueleto"] = {
178499,
},
["Cosmético de transformación de Socrethar"] = {
178500,
},
["Pelea fallida"] = {
178501,
},
["Automarcado en daño del jugador"] = {
178502,
},
["Abandonar afuera: desaparecer instantáneamente fase personal"] = {
178511,
},
["Aullido de sombras"] = {
178526,
},
["Runa del vacío"] = {
178527,
178528,
434640,
},
["Runa de nulificación"] = {
178529,
},
["Teletransportar runa"] = {
178530,
},
["Recompensa de la Alianza"] = {
178531,
},
["Recompensa de la Horda"] = {
178533,
},
["Portal del brujo"] = {
178534,
178535,
},
["Jinetes de lobo"] = {
178536,
},
["Jinetes Caballeros"] = {
178537,
},
["Mago del Portal"] = {
178538,
178539,
},
["Rey Prisión"] = {
178540,
178546,
178547,
178548,
},
["Premio por participación"] = {
178544,
},
["Guía: puntería certera"] = {
178545,
178549,
},
["Usar mortero draénico"] = {
178550,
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
1232606,
1232607,
1232611,
1232623,
1232634,
},
["Base vidual de runa de nulificación"] = {
178559,
},
["Finale"] = {
178560,
},
["Aura de prueba - Introducción de fortaleza - En misión \"Por la Alianza\""] = {
178563,
},
["Eyectar pasajero 5 y Disipar"] = {
178566,
},
["Destructor de cadenas"] = {
178567,
},
["Agitación tectónico"] = {
178568,
},
["Force Beam [DNT]"] = {
178570,
},
["Música de Las sombras despiertan"] = {
178571,
},
["Detectar jugador cercano"] = {
178573,
},
["Corpse [DNT]"] = {
178574,
},
["Llave de las ofrendas Odio Espiral"] = {
178575,
},
["Bombardeo gélido"] = {
178579,
178580,
178581,
178585,
},
["Invocar armamento arcano"] = {
178582,
},
["Furia primigenia: abandonar"] = {
178587,
},
["Kill Credit \"Por la Alianza\""] = {
178588,
},
["Ignore Combat 15s"] = {
178589,
},
["Retirada arcana"] = {
178590,
178591,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["Objetivo del asesino"] = {
178593,
},
["Aura debilitadora"] = {
178594,
178596,
},
["Reduciendo la marea oscura - Aplicar aura \"Invocar a Haratha\""] = {
178595,
},
["Bombardeo estruendoso"] = {
178597,
178598,
178599,
178600,
},
["Conceder logro"] = {
178605,
},
["Invis de seguidor de la fortaleza"] = {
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
["Fortaleza - Ataque - Sombraluna Generar en, Pre-"] = {
178645,
},
["Volver a la realidad"] = {
178648,
},
["Reagrupándose"] = {
178649,
},
["Cristal encantado de congelación"] = {
178651,
178652,
},
["Cristal encantado de reposición"] = {
178653,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [INTERNAL ONLY]"] = {
178659,
},
["Vial duradero de presteza"] = {
178660,
},
["Controlador de aura V.O."] = {
178662,
186812,
},
["Lanzamiento invertido de Latigazo de lava"] = {
178674,
},
["Fortaleza - Generador Walla - Concejo"] = {
178675,
},
["Velocidad [DNT]"] = {
178681,
},
["Llevando cajón (Orco macho)"] = {
178683,
},
["Seguidor herido"] = {
178684,
},
["Radio de interacción de anulación - 20 m"] = {
178706,
},
["The Scythe of Souls: Quest Accept - Summon Allari the Souleater"] = {
178711,
},
["Reignite the Wards: Bunny Area Trigger"] = {
178712,
},
["Invocar naga (Portada)"] = {
178714,
},
["Error si hay demasiados jugadores"] = {
178715,
},
["Cosmetic - Ball & Chain (Chain Breaking Sound on State Done)"] = {
178744,
},
["Introducción de Teron'gor"] = {
178749,
178880,
},
["The Scythe of Souls: Summon Maintained Allari the Souleater"] = {
178750,
},
["Demon Souls: Soul Gem Transform"] = {
178752,
},
["Demon Souls: Soul Missile"] = {
178753,
},
["Toxina de salmuera"] = {
178755,
181390,
196059,
303439,
},
["Criatura - Suicidio (Explosión craneana)"] = {
178756,
},
["Save Yourself: Dragging Aura"] = {
178757,
},
["Save Yourself: Rope A"] = {
178758,
},
["Save Yourself: Summon Player A"] = {
178759,
},
["Save Yourself: Rope B"] = {
178760,
},
["Save Yourself: Summon Player B"] = {
178761,
},
["Alma atrapada"] = {
178763,
1251112,
1251140,
1251291,
1251335,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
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
["El velo de la muerte"] = {
178780,
178781,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Queen's Reprisal Sailor: Forsaken Food Meat Chunks"] = {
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
["Reglas de JcJ activadas para muñeco"] = {
178806,
228695,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["Whirlwind Prototype - Visual Test - 50% - AWK"] = {
178836,
},
["Energize [DNT]"] = {
178844,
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
["Faronaar: Summon Kor'vas Bloodthorn"] = {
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
["Reignite the Wards: Ward Reignited"] = {
178889,
},
["Limpiar a Acog"] = {
178900,
178905,
},
["Resguardo del carcelero"] = {
178902,
},
["Pañuelo elegante"] = {
178906,
},
["Okuna Longtusk: Cosmetic Stealth"] = {
178907,
},
["Morale Booster: Ooka Dooker Throw Bottle"] = {
178908,
},
["Esporas arruinadoras"] = {
178918,
},
["Enjambre de cognitores amórficos"] = {
178921,
},
["Dark Revelations: Summon Nethrandamus Ride"] = {
178923,
188357,
},
["Sin escapatoria (NYI)"] = {
178927,
},
["Carga extensa (NYI)"] = {
178928,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Female"] = {
178934,
},
["Encoger vehículo"] = {
178935,
},
["Túneles"] = {
178936,
},
["Hace diez mil años: Reproducir escena - El consejo en Val'Sharah"] = {
178938,
},
["The Scythe of Souls: Scythe Beam"] = {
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
1223445,
1223448,
1223450,
1227619,
1238732,
1238733,
1238734,
1270641,
1285387,
},
["Tirón fúngico"] = {
178953,
178954,
178955,
178996,
179067,
},
["Tiene champiñones"] = {
178958,
},
["Saving Stellagosa: Summon Stellagosa"] = {
178960,
},
["Invocar a Idri"] = {
178969,
},
["La Guadaña de Almas: muñeco de alma demoníaca liberada 1"] = {
178973,
},
["Demon Souls: Soul Gem Ping"] = {
178974,
},
["Rastreador de pañuelo elegante"] = {
178975,
},
["Conversación escuchada"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
334956,
354239,
355216,
1256079,
1281986,
},
["Golpe de aluvión"] = {
178988,
273394,
450617,
450620,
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
["Mole de las sombras"] = {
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
["The Fate of Nar'thalas: Play Scene - Memory"] = {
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
["Burbuja de seguridad"] = {
179038,
197875,
299344,
},
["Unión mental"] = {
179052,
231114,
232200,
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
["Hatecoil Gonna Hate: Cosmetic Knockdown"] = {
179070,
},
["Montón de armas"] = {
179071,
281937,
},
["Subyugado por Oublion"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["Saludador de los jardines ahogado"] = {
179083,
},
["Greeter Area Trigger"] = {
179084,
},
["Carga de múrloc"] = {
179088,
},
["Carga de serpiente"] = {
179089,
},
["Llamada a las tormentas"] = {
179090,
},
["Runa de prontitud"] = {
179092,
179093,
388334,
388335,
},
["Fortaleza - Construcción - Invocar"] = {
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
["Onda de luz"] = {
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
["Reflejos adeptos"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["Puntas convergentes"] = {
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
["Rune Drawing 101: Rune A"] = {
179151,
},
["Rune Drawing 101: Rune B"] = {
179152,
},
["Rune Drawing 101: Rune C"] = {
179153,
},
["Erupción de Fuego"] = {
179154,
},
["Erupción de Escarcha"] = {
179156,
},
["Presentation is Everything: Quest Complete - Summon Magister Garuhod"] = {
179162,
},
["Orbe de llamas condensadas"] = {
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
["Quitar sombrero"] = {
179179,
},
["Sin sombrero"] = {
179180,
},
["The Scythe of Souls: Cancel \"In the Soul Gem\" Aura"] = {
179182,
},
["En la gema de alma"] = {
179183,
},
["La Guadaña de Almas: muñeco de alma demoníaca liberada 2"] = {
179184,
},
["Despojando"] = {
179185,
345071,
408738,
410251,
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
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
},
["Togas de la Academia Nar'thalas"] = {
179186,
},
["Sombrero de la Academia Nar'thalas"] = {
179187,
},
["Varita de la Academia Nar'thalas"] = {
179188,
},
["Libro de la Academia Nar'thalas"] = {
179189,
},
["Disfraz de la Academia Nar'thalas"] = {
179190,
},
["Interruptor de la silla de Farondis"] = {
179195,
},
["\"Combustible nitro\" Silbapellizco"] = {
179198,
179201,
},
["Dressing With Class: Quest Complete"] = {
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
["Meca-jarly con chofer"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["Desintegración fanstasmal"] = {
179218,
},
["Bomba vil fantasmal"] = {
179219,
181822,
},
["Augurios siniestros: el Rayo de luna del Ojo que todo lo ve"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["Giro con guja"] = {
179225,
},
["Barra de hechizos - Sembrador de poder, Transeúnte, Básico"] = {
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
["Aquatic Diving Helm"] = {
179241,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["Invocar Chauffer"] = {
179244,
179245,
179247,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Barra de hechizos - Cohetero, montura, básica"] = {
179248,
},
["Caminante de fuego"] = {
179249,
179261,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["Sembrador de poder"] = {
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
["Andarín"] = {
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
["Mejora visual - Parada en boxes - Andarín, montura, avanzada"] = {
179273,
},
["Powerup Visual - Pitstop - Powermonger Standard"] = {
179274,
},
["Powerup Visual - Pitstop - Powermonger Advanced"] = {
179275,
},
["Mejora visual - Parada en boxes - Sembrador de poder, montura, estándar"] = {
179276,
},
["Mejora visual - Parada en boxes - Sembrador de poder, montura, avanzada"] = {
179277,
},
["Powerup Visual - Pitstop - Rocketeer Standard"] = {
179278,
},
["Powerup Visual - Pitstop - Rocketeer Advanced"] = {
179279,
},
["Mejora visual - Parada en boxes - Cohetero, montura estándar"] = {
179280,
},
["Mejora visual - Parada en boxes - Cohetero, montura avanzada"] = {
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
["Emisor holográfico del campo draénico"] = {
179311,
},
["Reconducción de la energía auxiliar"] = {
179325,
},
["Activar el subsistema de reparación"] = {
179326,
},
["Autorreparación de emergencia"] = {
179327,
},
["Apuntar láser"] = {
179328,
},
["Cargar láser"] = {
179329,
},
["Disparar láser"] = {
179330,
},
["Marca de Autorreparación de emergencia"] = {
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
228324,
228336,
1214066,
},
["Borde de agua"] = {
179344,
},
["Taxi: H - de la fortaleza a los Muelles de Hierro"] = {
179346,
},
["Punto de control invisible, azul hasta el fin"] = {
179349,
},
["Invocar acechadores de cristal"] = {
179351,
179352,
179353,
},
["Forma cristales"] = {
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
["A martillazo limpio."] = {
179367,
179368,
183101,
183211,
},
["Jaula cristalina"] = {
179369,
179372,
179373,
},
["Apagando"] = {
179370,
179371,
183104,
414140,
453118,
},
["Comer uñagrieta"] = {
179374,
},
["Mejora de interacción"] = {
179376,
},
["Invocar Hora de comer"] = {
179383,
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
["Invocar huevo de rafaescarcha"] = {
179404,
},
["Saberon espectral"] = {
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
["Emisor holográfico del campo draénico - Efecto en el suelo"] = {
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
["Ver flechas del puesto"] = {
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
["Event - AO - Achievement - DMF 1 = Under 15"] = {
179424,
},
["Event - AO - Achievement - DMF 1 = Under 14"] = {
179425,
},
["Event - AO - Achievement - DMF 1 = Under 11"] = {
179426,
},
["Fisura estruendosa"] = {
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
["Completion Cleanup"] = {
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
["Throw Trident, Cosmetic"] = {
179470,
},
["Portal solar"] = {
179471,
179486,
},
["Cuerda tortuga"] = {
179472,
},
["Garfa del vacío de la estrella de la oscuridad"] = {
179478,
},
["Impacto de invocar portal"] = {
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
["Sellando la falla"] = {
179501,
179502,
},
["Copiar daño de Yaeger 357 a 368"] = {
179506,
180566,
},
["Icor de Escarcha"] = {
179507,
},
["Haz de poder"] = {
179508,
},
["Repetidor Omega"] = {
179509,
},
["Energizar servos"] = {
179510,
},
["Embate Omega"] = {
179511,
},
["Invoca a un trabajador de los Muelles de Hierro"] = {
179513,
179781,
},
["Rift Port: Floating Rock"] = {
179516,
},
["Rift Port: Ley-Ruins"] = {
179517,
},
["Lanzar Crematoria"] = {
179518,
179519,
179521,
179522,
},
["Depósito de Asedios"] = {
179520,
180069,
180153,
180154,
},
["Iniciar gesta Garfa del vacío"] = {
179523,
},
["Refuerzo de garfa del vacío"] = {
179526,
},
["Invocar zángano muelehielo"] = {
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
["onDash - Pásame por arriba"] = {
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
["Bomba de hierro genuino"] = {
179561,
},
["Bomba de hierro genuina"] = {
179562,
},
["ResueMe 179563"] = {
179563,
},
["Borde de arena"] = {
179565,
},
["¡Enredado!"] = {
179569,
179578,
179630,
},
["Taxi: H - desde los Muelles de Hierro hasta la fortaleza"] = {
179570,
},
["Daga - Hablando de los Talleres de Asedio de Hierro"] = {
179572,
179765,
},
["Daga - Hablando de las Puertas de Tanaan"] = {
179573,
179764,
},
["Daga - Hablando del Puerto de Puño de Hierro"] = {
179574,
179766,
},
["Daga - Hablando de los Muelles de Hierro"] = {
179575,
179767,
},
["Red llena de arena"] = {
179576,
},
["Ritual del orador de rencor Odio Espiral"] = {
179580,
},
["Fisuras estruendosas"] = {
179583,
179741,
},
["Infusión templaria"] = {
179584,
179586,
179588,
179589,
},
["Comenzar prueba, marcador 1 (púrpura), largo"] = {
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
["Aguarda la condición del creador de demonios"] = {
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
["Piedra de mejora de reliquia"] = {
179621,
},
["Explosiones viles"] = {
179622,
179664,
179743,
},
["Submerge"] = {
179624,
},
["Explosión vil potenciada"] = {
179627,
179663,
241233,
241242,
241244,
241250,
241255,
241256,
},
["Salud del acorazado"] = {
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
["Disparo infernal"] = {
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
["Cañón de puerto de control"] = {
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
["Súper armado"] = {
179671,
179672,
259188,
},
["Hacha retornante"] = {
179673,
179674,
179675,
},
["Efecto de barrera"] = {
179676,
},
["Energía de línea ley"] = {
179677,
},
["Afluencia arcana"] = {
179678,
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Refugio seleccionado de huevo eclosionado"] = {
179682,
},
["Efecto Bomba"] = {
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
["Comienza la invasión de Tanaan"] = {
179693,
},
["Ojo de Darkoor"] = {
179694,
},
["Hediondo"] = {
179709,
315304,
},
["Piroestallido hediondo"] = {
179714,
179715,
179718,
179719,
},
["Portando bombas"] = {
179724,
179727,
},
["Soltar bombas"] = {
179725,
179732,
},
["Llamas abrazadoras"] = {
179737,
},
["Escabulléndose con Garona"] = {
179738,
},
["Conversación - Comienzo del concejo"] = {
179739,
179784,
},
["Cancelar planeador"] = {
179740,
399677,
399679,
},
["Blindaje de hierro genuino"] = {
179742,
},
["Fuerza máxima"] = {
179747,
245759,
},
["Saltar a Estandarte"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["Inmunidad vil: magia"] = {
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
["Prototipo visual de Invasión"] = {
179769,
179770,
180449,
},
["Saltar a Mejora (consigue el objetivo) - Trinche, largo, más ancho"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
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
["Taxi: A - desde la fortaleza hasta los Muelles de Hierro"] = {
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
["Trineo bomba"] = {
179786,
},
["Transferencia de Miall"] = {
179791,
},
["Transferencia de Morketh Aullidofiloso"] = {
179797,
},
["Quema el cuerpo"] = {
179801,
},
["Saltar a Corredor"] = {
179804,
},
["Cable trampa electrificado"] = {
179807,
396529,
396530,
396535,
396541,
396548,
},
["Encuentro inicial con Tirion"] = {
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
["Ubicación de lanzamiento opuesto"] = {
179814,
},
["Follower: Zeros"] = {
179815,
},
["Zeros se transforma"] = {
179817,
},
["Rayo de maná concentrado"] = {
179818,
},
["Portal al Sagrario de la Esperanza de la Luz"] = {
179819,
},
["Aura de Bengala de maná"] = {
179820,
},
["Anhelo de asesinar"] = {
179821,
},
["Cargar Pestañear"] = {
179823,
},
["Revisión de estatua"] = {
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
["Abyssius"] = {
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
["Putrepeste"] = {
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
["Sirviente miserable"] = {
179840,
180519,
},
["K'ute"] = {
179841,
180666,
180667,
180668,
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
["Khadgar te atrapó"] = {
179851,
182266,
182694,
},
["Abrir cadena"] = {
179852,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Cancelar aura de apoyo"] = {
179856,
},
["Skull Visual"] = {
179857,
},
["Reúne a Lady Liadrin"] = {
179859,
},
["Visiones erráticas"] = {
179860,
},
["Construcción oxidada"] = {
179861,
},
["Invocar vástagos"] = {
179862,
},
["Rastro chispeante"] = {
179863,
179912,
},
["Corrupción de Sanguino"] = {
179867,
},
["Khadgar atrapó a Garona"] = {
179868,
},
["Mirada de la Luna Negra"] = {
179869,
},
["Mecánico letal Sanguino"] = {
179871,
},
["Pluma de arakkoa maldita dos veces"] = {
179872,
},
["Observador Luna Negra"] = {
179873,
},
["Observador Luna Negra pasivo"] = {
179874,
},
["Descartar cristal"] = {
179876,
},
["Montar al devastador"] = {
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
["Perturbando"] = {
179882,
299491,
346076,
},
["Fin de la transformación del vástago"] = {
179887,
},
["Control del tonquito chocón"] = {
179892,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Base de las Sombras"] = {
179906,
},
["Detonador de explosivos"] = {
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
["Bruma Piedrapresta"] = {
179925,
},
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["Explosión del recolector de maná"] = {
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
["Letrero de atracción"] = {
179942,
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["Tratando las heridas"] = {
179945,
189084,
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
["Blandón Fuego vil"] = {
179957,
180848,
180851,
181860,
181869,
181876,
},
["Salto de escape de cañón"] = {
179965,
},
["Reúne a Gryan Mantorrecio"] = {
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
["Visual del martillo de herrero"] = {
179970,
},
["Cañón Luna Negra"] = {
179971,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["Encendiendo estandarte"] = {
179974,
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
["Extractor de maná"] = {
179996,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["Sello de descomposición"] = {
179999,
180000,
184985,
184986,
},
["Reúnete con Liadrin para volar"] = {
180001,
},
["Garona está triste"] = {
180002,
},
["Embellish"] = {
180003,
},
["Embate del Agente"] = {
180004,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Muerte de monstruo cosmético"] = {
180006,
},
["Arremetida reverberante"] = {
180008,
182635,
},
["Garona habla"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Khadgar te lleva a casa"] = {
180011,
},
["Anillos de las Sombras"] = {
180012,
},
["Invocar video de victoria"] = {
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
["Aura del guardián de Runas"] = {
180020,
},
["Atenuación del presagista"] = {
180025,
180826,
181989,
181990,
183523,
},
["Iniciar gesta Costa Quebrada"] = {
180028,
},
["Bóveda de teletransporte"] = {
180029,
191484,
},
["Cartera de bombas dispersivas"] = {
180030,
},
["Destruyendo estandarte"] = {
180031,
},
["Portando Disparo infernal"] = {
180036,
},
["Resguardo del Soberano"] = {
180040,
187355,
},
["Guisa espantosa"] = {
180042,
182533,
189608,
},
["Reúnete con el archimago Khadgar en Dalaran"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["Cargar Cañón de puerto"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Invocar a Mutumba para correr al punto principal"] = {
180051,
},
["Cinemática de Dalaran"] = {
180053,
},
["Objetivo de bonificación desbloqueado"] = {
180056,
},
["Seguidor: Garona Semiorco"] = {
180057,
},
["Fusionar cristal"] = {
180058,
},
["Girar anillo"] = {
180059,
180060,
180061,
},
["Revisar anillo"] = {
180062,
},
["Desaparecer zánganos"] = {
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
["Invocar al guardián de Runas"] = {
180066,
},
["Runas the Shamed: Senegos Conversation"] = {
180074,
},
["Succión de corrupción"] = {
180076,
187448,
187655,
190735,
244056,
244578,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["Municiones de Fuego vil"] = {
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
["Portando Disparo de cañón"] = {
180084,
},
["Mecagnomo"] = {
180091,
},
["Conversación de draco que se puede montar"] = {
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
["Invocar Micromelotrón"] = {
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
["Destruir Torre"] = {
180113,
},
["Invocar Torre vil"] = {
180114,
},
["Energía explosiva"] = {
180116,
186880,
189198,
},
["Energía hedionda"] = {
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
["Activador de glóbulo"] = {
180121,
},
["Collecting"] = {
180123,
},
["Oleada de sangre"] = {
180127,
384361,
384362,
438620,
438658,
438824,
443275,
443641,
461510,
461512,
461519,
461596,
461880,
461881,
461920,
1254826,
},
["Edicto de condenación"] = {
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
["Aparición del diablillo"] = {
180134,
212787,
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
["Lanzar misión de asesinato"] = {
180144,
},
["Limpieza de registro de misión"] = {
180151,
180152,
180196,
},
["Justicia equitativa"] = {
180157,
},
["Hechizo objetivo de Martillo de Justicia que rebota"] = {
180158,
},
["Aguijón Micromelotrón 1"] = {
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
["Aguijón Micromelotrón 2"] = {
180165,
},
["Aguijón Micromelotrón 3"] = {
180169,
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
["Fel Machinations: Summon Demon Hunter - Night Elf Female"] = {
180174,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Male"] = {
180175,
},
["Fel Machinations: Summon Demon Hunter - Night Elf Male"] = {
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
["Draw Power Trigger"] = {
180186,
},
["Efectos de encantamiento"] = {
180188,
},
["Sumersión al morir"] = {
180193,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["Cargamento de Bomba"] = {
180197,
},
["Armadura desgarrada"] = {
180200,
410167,
},
["Invocar a Senegos A"] = {
180208,
},
["Invocar a Senegos B"] = {
180209,
},
["Ataduras de Malignaterrador"] = {
180214,
},
["Orbe vil volátil"] = {
180221,
182992,
189627,
},
["Cañón gronn montado"] = {
180222,
},
["Vilexplosión volátil"] = {
180223,
},
["Armonía vil"] = {
180227,
},
["Reproducir Ciudad Manitas"] = {
180228,
},
["Reproducir Lamento de los Altonato"] = {
180229,
},
["Reproducir Canción nocturna"] = {
180233,
},
["Reproducir Gnomeregan"] = {
180235,
},
["Reproducir Exodar"] = {
180237,
},
["Reproducir Maldición de los huargen"] = {
180239,
},
["Reproducir Senda del monje"] = {
180240,
},
["Reproducir La canción de Liu Lang"] = {
180241,
},
["Reproducir Angelical"] = {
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
["Reproducir Fantasma"] = {
180245,
},
["Recolectar Municiones de Fuego vil"] = {
180247,
},
["Reproducir Jungla"] = {
180249,
},
["Reproducir Magia"] = {
180250,
},
["Llamas rugidoras"] = {
180252,
},
["Reproducir El Templo Oscuro"] = {
180253,
},
["Reproducir Invencible"] = {
180255,
},
["Golpe aniquilador"] = {
180256,
180260,
183502,
187170,
197807,
197829,
1252802,
1252806,
},
["Ensamblaje maligno"] = {
180257,
},
["Ensamblaje bueno"] = {
180258,
},
["Reproducir Atasco de bronce"] = {
180259,
},
["Grimorio de Celeridad"] = {
180265,
},
["Glóbulo de sombras"] = {
180270,
},
["Oleada morada"] = {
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
["Impacto de la fusión del cristal"] = {
180276,
},
["Recoger cristal"] = {
180277,
},
["Invocar a Lobo vil"] = {
180279,
},
["Mantener Invocar: Guardia vil"] = {
180286,
},
["Mantener Invocar: Diablillo"] = {
180287,
},
["Mantener Invocar: Súcubo"] = {
180288,
},
["Mantener Invocar: Lobo"] = {
180289,
},
["Golpe cinéreo"] = {
180290,
193984,
193985,
193986,
193987,
},
["Saving Stellagosa: Fel Chain"] = {
180291,
},
["Agapanthus: Conversation"] = {
180292,
},
["Cortar en pedazos"] = {
180293,
180294,
},
["Semilla Camu Tanaan"] = {
180297,
},
["Invocar Perla Gaiju"] = {
180299,
},
["Tempestad infernal "] = {
180300,
180309,
180312,
187592,
187593,
187594,
187595,
},
["Oleada naranja"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Oleada verde"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["Lanzar Ojo de Anzu"] = {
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
["Teletransportarse a Estómago"] = {
180315,
},
["Teletransportarse a Salida de Estómago"] = {
180318,
},
["Invocar rugido"] = {
180319,
189535,
},
["Protodraco de El Encuentro Hyldnir sin jinete periódico"] = {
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
["Seguidor por contrato: Harrison Jones"] = {
180332,
},
["Invocar diablillo fuego vil"] = {
180333,
180334,
180339,
183286,
183287,
184292,
184294,
},
["Invocar a Khadgar - Escena de Liberar a Garona"] = {
180335,
},
["Invocar bestia viscosa"] = {
180337,
180338,
180341,
},
["Invocar timador vil"] = {
180340,
},
["Perla gigante"] = {
180342,
},
["Sostén el orbe"] = {
180344,
},
["Luchando contra Garona de las Sombras [USO INTERNO]"] = {
180346,
},
["Invocar a Garona de las Sombras"] = {
180347,
},
["Timing Aura de Garona de las Sombras"] = {
180348,
},
["Aura de victoria [USO INTERNO]"] = {
180349,
},
["Player Detection"] = {
180350,
243546,
247354,
},
["Invocar Contemplador"] = {
180352,
},
["Reproducir Forjaz"] = {
180357,
},
["Reproducir Música predeterminada de la fortaleza"] = {
180360,
180694,
},
["Elimina el Aura de corrupción vil al tirar"] = {
180362,
},
["Reproducir Montañas"] = {
180363,
},
["Agoste vil"] = {
180367,
},
["Golpe volador"] = {
180368,
180369,
180371,
201024,
204573,
},
["Crear Tabardo de Theramore"] = {
180373,
},
["Espadas terroríficas"] = {
180374,
180376,
201027,
204086,
204087,
219653,
219654,
233404,
},
["¡Red afilada!"] = {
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
["Reducción de daño de la pasiva del guardia vil"] = {
180390,
},
["Orbe llama vil"] = {
180391,
},
["Reproducir Casa de la ópera de Karazhan"] = {
180393,
},
["Maldición de tormento"] = {
180395,
1258434,
1287484,
},
["Reproducir El Torneo Argenta"] = {
180397,
},
["Reproducir Dragón feérico"] = {
180398,
},
["Reproducir Tótem de los Fauceparda"] = {
180400,
},
["Reproducir Montañas de Trueno"] = {
180401,
},
["Invocar Guardia del Terror"] = {
180402,
},
["Reproducir Carrusel de la Luna Negra"] = {
180403,
},
["Invocar Encolerizador"] = {
180404,
},
["Reproducir Isla Shalandis"] = {
180405,
},
["Salva de Fuego vil"] = {
180417,
183449,
183452,
},
["Pluma de Rukhmar tocada por el sol"] = {
180420,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Preevento de invasión grande"] = {
180428,
},
["Preevento de invasión mediana"] = {
180430,
},
["Preevento de invasión pequeña"] = {
180431,
},
["Engendro de Invasión de la Legión"] = {
180433,
216240,
216241,
220433,
},
["Disipar runa"] = {
180434,
},
["Cortar alma"] = {
180435,
199061,
228363,
},
["Pozo de alma potenciado"] = {
180438,
},
["El recuerdo sagrado de Rukhmar"] = {
180441,
},
["Trampa de Red afilada sin usar"] = {
180454,
},
["Trampa de red afilada"] = {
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
["Engendro de Glóbulo de sangre"] = {
180459,
},
["Quemar pergamino"] = {
180462,
},
["Resucitando"] = {
180463,
180709,
180713,
210602,
420661,
420678,
424968,
426874,
},
["Ancla dimensional cosmético"] = {
180465,
},
["Liberar a los vástagos"] = {
180466,
},
["Llamas bailarinas HD"] = {
180468,
},
["Invocar representante"] = {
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
},
["prueba de actualización en vivo"] = {
180479,
},
["Nexo de Almas"] = {
180491,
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
["Invocar Canalizador BH"] = {
180494,
180495,
},
["Invocar mago del Kirin Tor"] = {
180496,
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
["Levantamiento sutil"] = {
180515,
},
["Invocar halcón (Portador de los ojos gigantes)"] = {
180518,
},
["Cosmético - Exteriorizar comer cristal - Mascota"] = {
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
["Sombras deshonradas"] = {
180533,
180568,
180569,
189748,
},
["Reventar corrupto"] = {
180534,
},
["Invocar a Agapanto"] = {
180535,
},
["Invocar al seguidor de Agapanto A"] = {
180536,
},
["Invocar al seguidor de Agapanto B"] = {
180537,
},
["El descanso del buscador"] = {
180538,
},
["Transformación en dragón"] = {
180541,
},
["¡Escondidas!"] = {
180543,
180544,
},
["Tigre de runas místico"] = {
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
["Cosmético - Infernal - Derrumbar/Reconstruir - Mascota"] = {
180551,
},
["Cosmético - Persuadir y forzar una reacción amorosa - Mascota"] = {
180553,
},
["Bomba fétida"] = {
180555,
258979,
258986,
401214,
432156,
},
["Cosmetic - Cultivar un árbol pequeño - Mascota"] = {
180557,
},
["Bendición de Aggramar"] = {
180558,
197102,
197103,
},
["Relámpagos viles del Microdefensor Filosol"] = {
180560,
},
["Copiar daño de Yaeger 357 a 369"] = {
180562,
180567,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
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
["Reproducir Montaña Helada"] = {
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
["Portando un libro instructivo"] = {
180589,
},
["Sueño adormilado - Mascota de duelo"] = {
180590,
},
["Congelar (sin visual) - AWK"] = {
180591,
},
["Adorada - Mascota"] = {
180594,
},
["Terrie's Awesome Time Warp Test Spell"] = {
180597,
},
["Terrie's Awesome Heroism Test Spell"] = {
180598,
},
["Empujar semana con 2 misiones"] = {
180599,
232603,
},
["Baluarte del Tirano"] = {
180600,
180602,
181692,
},
["<NNF> Cantidad de Espíritus"] = {
180601,
},
["Suelo saqueado"] = {
180604,
},
["Martillo de la tirana"] = {
180608,
229037,
229038,
229039,
},
["Golpe letal recientemente utilizado"] = {
180612,
},
["_JKL Prueba Un sombrero en un gato"] = {
180615,
},
["Reproducir Orgrimmar"] = {
180616,
},
["Cristal vil inactivo"] = {
180625,
180626,
180627,
},
["Pellejo Cristal vil"] = {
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
["Puño cerrado"] = {
180644,
},
["Paquete transpondedor"] = {
180645,
224454,
},
["Susurros de sufrimiento"] = {
180646,
},
["Recolectando Oscuridad"] = {
180660,
180661,
180678,
182273,
},
["Invocar espíritu de Renault"] = {
180673,
},
["Mirada del guardián"] = {
180675,
183198,
294537,
},
["Empujar semana con 3 misiones"] = {
180679,
232604,
},
["Escamas cargadas"] = {
180681,
},
["Reproducir Marcha de guerra"] = {
180682,
},
["Iniciar Cima del Trueno"] = {
180683,
},
["Reproducir Llanuras de Mulgore"] = {
180685,
},
["Reproducir Entrañas"] = {
180687,
},
["Iniciar Vudú en Zul'Gurub"] = {
180689,
},
["Reproducir Los Zandalari"] = {
180691,
},
["Reproducir Lunargenta"] = {
180692,
},
["Reproducir Rescata al Jefe de Guerra"] = {
180693,
},
["Posesión tormentosa"] = {
180695,
},
["Salud del jefe"] = {
180696,
},
["Nova de Jeremy"] = {
180697,
},
["Desbloquear \"Leyendas de Azeroth\""] = {
180698,
},
["Interacción con el vástago"] = {
180700,
},
["Efectos de pantalla de Costa Quebrada"] = {
180701,
},
["Reentrenar habilidad de seguidor"] = {
180702,
},
["Reentrenar característica de seguidor"] = {
180703,
},
["Visual de Pedido urgente"] = {
180704,
},
["Portal de la Legión destruido"] = {
180705,
},
["Desbloquear \"La Legión Ardiente\""] = {
180706,
},
["Azote de Legión"] = {
180707,
180782,
},
["Conversación de introducción 1"] = {
180708,
225430,
},
["Dalaran invisible"] = {
180710,
},
["Visual de tocadiscos"] = {
180711,
},
["Aliento final"] = {
180712,
183991,
183993,
1266500,
},
["Visual de reproductor de tocadiscos"] = {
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
236436,
237175,
237176,
237187,
237393,
237846,
237847,
239026,
239461,
240087,
241424,
241429,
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
["Quitando el corcho"] = {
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
["Comprobar barra de progreso"] = {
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
246711,
247249,
247251,
410840,
410842,
412882,
412894,
412988,
413396,
413397,
425694,
425695,
425715,
425749,
425752,
441874,
441875,
441876,
441878,
441880,
},
["Liberando campo estático"] = {
180737,
},
["Item - Mage WoD PvP Frost 4P Bonus"] = {
180741,
},
["Objeto - Monje Viajero del viento WoD JcJ 21P bonificación"] = {
180743,
},
["Órdenes de misión perdidas"] = {
180744,
},
["Rollo de calamar salado"] = {
180757,
},
["Anguila al escabeche"] = {
180758,
},
["Lobo de mar Jumbo"] = {
180759,
},
["Filete de colátigo"] = {
180760,
},
["Esturión en mantequilla"] = {
180761,
},
["Sushi de durmiente"] = {
180762,
},
["Traición"] = {
180763,
310567,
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
["Llamas abrumadoras"] = {
180776,
},
["Llamado de llamas"] = {
180779,
180793,
180794,
180799,
},
["Jardín de Elune"] = {
180786,
},
["Teletransportarse a la fortaleza"] = {
180791,
188792,
},
["Canal de luz de luna"] = {
180792,
},
["Llamar a Alatemible de los Renegados"] = {
180797,
185582,
},
["Canal del oráculo"] = {
180800,
},
["Destruir Centinela"] = {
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
["Empujar semana con 1 misión"] = {
180823,
},
["Espora adormilada"] = {
180824,
180825,
},
["Pincho rúnico"] = {
180830,
180831,
180832,
},
["Informe de explorador de la fortaleza"] = {
180833,
},
["You Scratch My Back: Conversation"] = {
180835,
},
["Ascensión de fuego"] = {
180841,
},
["Ascensión de aire"] = {
180842,
},
["Ascensión de agua"] = {
180843,
},
["Invocar goren ráfaga de ácido"] = {
180845,
180879,
},
["Death of the Eldest: Accept Conversation"] = {
180847,
},
["Enjambre de vainitas"] = {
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
["Informe de exploración: Magnarok"] = {
180852,
},
["Ataque Fuego infernal"] = {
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
["Visión de la muerte"] = {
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
["Ansiando"] = {
180864,
},
["Ver a Runas con maná"] = {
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
["Transporte al frente de batalla"] = {
180874,
},
["Contaminación vil"] = {
180893,
232128,
232129,
232130,
247267,
471316,
473602,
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
["Tide Pool Splash State"] = {
180895,
},
["Misión de rastreo completada - Bóveda de Aggramar"] = {
180896,
},
["Aparición de Cabeza de Hidra"] = {
180897,
180898,
},
["Misión de rastreo despejada - Bóveda de Aggramar"] = {
180900,
},
["Retirar Aura Sombra de muerte"] = {
180901,
},
["Pedido urgente: granja"] = {
180905,
},
["Pedido urgente: aserradero"] = {
180906,
},
["Invocar demonio - Misión Arrasar a los rivales"] = {
180907,
},
["Energía liberada"] = {
180908,
180909,
181825,
189276,
307818,
},
["Revivir fuego fatuo"] = {
180910,
},
["Invocar demonio - Misión Diablillo capturado"] = {
180911,
},
["Evento de ola Tanaan: invocar a Reshad"] = {
180912,
},
["Cielo Ardiente"] = {
180914,
189062,
193243,
},
["Voluntad de los Nathrezim"] = {
180915,
},
["Vuela hacia la Costa Quebrada"] = {
180919,
197545,
197552,
197878,
197881,
},
["Alexandros Mograine vengado"] = {
180920,
},
["Cuatro Jinetes derrotados"] = {
180921,
},
["Alexandros Mograine derrotado"] = {
180922,
180978,
},
["Invocar a un paladín"] = {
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
["Objeto de fuerza: Escrito de las Sombras de Iskar"] = {
180929,
},
["Vacío giratorio"] = {
180932,
180937,
1259685,
},
["Druida despertado"] = {
180935,
},
["Tratado de conocimiento vil"] = {
180938,
180941,
241545,
},
["Bomba de vacío"] = {
180939,
180940,
},
["Dark Ascension - Abandon Cleanup"] = {
180942,
},
["Ascensión oscura: abandonar limpieza 1"] = {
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
["Meteorito vil (grande)"] = {
180947,
},
["Activador de creación de área"] = {
180949,
180951,
244385,
},
["Sangre de Malinoth"] = {
180953,
},
["Evento de ola Tanaan: invocar Escena 2"] = {
180957,
},
["Evento de ola Tanaan: escena"] = {
180958,
},
["Sanación aumentada recibida"] = {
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
["CC reducido"] = {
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
["Demonio en el hombro"] = {
180975,
180985,
181013,
},
["Vuela hacia el Sagrario de la Esperanza de la Luz"] = {
180977,
},
["Mesa de comando"] = {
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
["Introducción de Pilar de la creación"] = {
181011,
},
["Demonio en el hombro - Limpiar"] = {
181015,
},
["Invocar piedras de la creación"] = {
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
["Prototipo de carga"] = {
181051,
},
["Atadura de la falla"] = {
181054,
},
["Transferencia de línea ley"] = {
181055,
},
["Magia de línea ley"] = {
181056,
},
["Falla de línea ley"] = {
181057,
224760,
224761,
224762,
233023,
233091,
233092,
},
["Entrenamiento de batalla definitivo"] = {
181062,
},
["Llamar a Esbirros"] = {
181063,
199817,
},
["Visual de Asaltasombras invisible"] = {
181064,
},
["Ver Asaltasombras"] = {
181065,
181066,
},
["Drenador"] = {
181068,
},
["Guarida de los Durmientes"] = {
181069,
},
["Brebaje volátil de Reshad"] = {
181070,
181071,
},
["Corazón de Roble"] = {
181072,
},
["Defensa de los reyes antiguos"] = {
181074,
},
["Invocar a Koda"] = {
181076,
},
["Drenar Luna de sangre"] = {
181077,
},
["Charco sombrío"] = {
181079,
181082,
204345,
355137,
},
["Charco ígneo"] = {
181080,
},
["Charco hediondo"] = {
181081,
186560,
},
["Gran piedra rúnica"] = {
181083,
},
["Estandarte de la Horda de Hierro ensangrentado"] = {
181084,
},
["Tumbas"] = {
181086,
},
["Salud de la Luna de sangre"] = {
181087,
},
["Baliza de la legión"] = {
181088,
},
["Evento de encuentro"] = {
181089,
},
["Reliquia de Gran Magullador arcana"] = {
181095,
},
["Salud del Jefe de Luna de sangre"] = {
181097,
},
["Marca de Fatalidad"] = {
181099,
184073,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Erupción de Marcas"] = {
181102,
190477,
},
["Aparición de encuentro"] = {
181113,
},
["Pulso de choque conductor"] = {
181114,
185806,
186762,
187052,
},
["Pinchos de fatalidad"] = {
181116,
181119,
181122,
189717,
},
["Misil de Tormenta vil cosmético"] = {
181123,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
181124,
183082,
},
["Aparición Teluur In Visual"] = {
181130,
},
["Fase Traslación"] = {
181138,
},
["Aparición Gaur In Visual"] = {
181139,
},
["Poder arco iris"] = {
181140,
},
["Invocar Ribalimpia"] = {
181142,
},
["Grappling Hook"] = {
181145,
181168,
181174,
467403,
},
["Trampa hedionda"] = {
181152,
181153,
239663,
239665,
},
["Erupción de arena"] = {
181157,
},
["Trailing the Tidestone: Citizen A Conversation"] = {
181164,
},
["Arenas estrepitosas"] = {
181167,
},
["Aparición Gogg'nathog In Visual"] = {
181169,
},
["Arenas inestables"] = {
181177,
393043,
},
["Grappling Hook Visual"] = {
181178,
324311,
347372,
352420,
404211,
413686,
414439,
441190,
441735,
470171,
1241670,
},
["Aparición Abrasacarne In Visual"] = {
181181,
},
["Aparición Abrasacarne terminada"] = {
181182,
},
["Salpicadura de arena"] = {
181183,
},
["Activación periódica de Fijación de objetivo de Veta vil"] = {
181184,
},
["Fijar objetivo de Veta vil"] = {
181185,
},
["Aparición Annihilon In Visual"] = {
181186,
},
["Bear Test"] = {
181187,
},
["Bear Test 2"] = {
181189,
},
["Llamas infernales viles"] = {
181191,
181192,
},
["Luz guía"] = {
181197,
181198,
293726,
293727,
294216,
294219,
294371,
1248423,
},
["Retake Faronaar: Legion Portal Explosion"] = {
181199,
},
["Distinción de Gladiador"] = {
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Arúspice oscuro"] = {
181207,
},
["Limpio de residuos"] = {
181209,
},
["Cable de gancho"] = {
181211,
},
["Pedido urgente: búnker enano"] = {
181215,
},
["Taxi: Avanzada de León a la base de Aktar"] = {
181216,
},
["Pedido urgente: molino de guerra"] = {
181217,
},
["Portal a Azsuna"] = {
181218,
241132,
296901,
},
["Pedido urgente: cargamento del jardín"] = {
181219,
181220,
},
["Pedido urgente: cargamento de minería"] = {
181221,
181222,
},
["Portal de la Legión"] = {
181223,
183212,
184696,
191891,
201133,
236679,
236709,
236791,
238669,
239569,
245234,
},
["Taxi: Vol'mar a la base de Aktar"] = {
181225,
},
["Colisión atronadora"] = {
181227,
187030,
211083,
},
["Pedido urgente: laboratorio de alquimia"] = {
181228,
181229,
181507,
},
["Pedido urgente: la forja"] = {
181230,
181231,
181520,
},
["Pedido urgente: estudio del encantador"] = {
181232,
181233,
181524,
},
["Pedido urgente: obras de ingeniería"] = {
181234,
181235,
181525,
},
["Pedido urgente: scriptorium"] = {
181236,
181237,
181519,
},
["Pedido urgente: boutique de gemas"] = {
181238,
181239,
181522,
},
["Pedido urgente: la peletería"] = {
181240,
181241,
181518,
},
["Pedido urgente: emporio de sastrería"] = {
181242,
181243,
181521,
},
["Pedido urgente: sagrario del Gladiador"] = {
181244,
},
["Pedido urgente: puesto de venta"] = {
181245,
181246,
},
["Trailing the Tidestone: Farondis Arrives Conversation"] = {
181247,
},
["Nar'thalas Has Fallen: Farondis' Torment Conversation"] = {
181248,
},
["Pedido urgente: meca-taller gnómico"] = {
181249,
},
["Pedido urgente: taller goblin"] = {
181250,
},
["Pedidos para completar misiones"] = {
181253,
},
["Diablimplosión vil"] = {
181255,
229051,
229054,
237716,
},
["Fuego fatuo túmulo"] = {
181258,
181259,
},
["Espíritu de aura"] = {
181260,
203950,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["Salpicadura de marea"] = {
181265,
181267,
181450,
181452,
},
["Crear piedra de sabiduría"] = {
181271,
},
["Engendro Reshad"] = {
181272,
181279,
},
["Engendro Percy"] = {
181273,
181278,
},
["Desbloquear \"Wrath of the Lich King\""] = {
181277,
},
["Desbloquear \"Devastación\""] = {
181280,
},
["Furia vil"] = {
181282,
182601,
1235034,
1235048,
1235049,
},
["Haz explotar la puerta del tren"] = {
181287,
183148,
},
["Invocar a Ariok 1"] = {
181289,
},
["Crisol Abisal"] = {
181290,
},
["Promontorio del Maestro: activador de área del atrapacaídas"] = {
181291,
},
["Flujo vil"] = {
181292,
},
["Flujo vil potenciado"] = {
181293,
},
["Digerir"] = {
181295,
189862,
},
["Runas explosivas potenciadas"] = {
181297,
},
["Manos codiciosas"] = {
181299,
},
["Manos arrastradoras"] = {
181300,
},
["Sabor Piedra de hogar"] = {
181304,
},
["Ráfaga explosiva"] = {
181306,
181324,
256101,
256105,
256128,
},
["Machaque hediondo"] = {
181307,
181345,
195571,
253987,
},
["Portal en Visual"] = {
181308,
},
["Spirit Form - Targeting Aura"] = {
181309,
},
["Empujar semana con 1 misión de cobertura"] = {
181310,
},
["Twisting in the Nether: Kayn Shadowfury Backup Teleport for PC"] = {
181318,
},
["Prueba de clima"] = {
181319,
},
["Weather Test - Effect"] = {
181320,
},
["Fuerza honrada"] = {
181328,
181337,
181352,
181911,
},
["Mundos pasados: aura del guardián de Illidan Tempestira"] = {
181329,
},
["Mundos pasados: invocar a Illidan Tempestira"] = {
181330,
},
["Invocar Añejo y aceitoso"] = {
181332,
181333,
181334,
},
["Invocar a Ariok 2"] = {
181336,
},
["Invocar flujo de corrupción"] = {
181342,
},
["Proyección astral"] = {
181343,
226448,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["Flagelo lacerante"] = {
181346,
288516,
308938,
311748,
},
["Pistola lanzaganchos"] = {
181347,
},
["Mordedura hambrienta"] = {
181348,
},
["¡Emboscada BH!"] = {
181350,
},
["Combo Guja"] = {
181354,
},
["Puño energizado"] = {
181355,
},
["Estocada Guja"] = {
181358,
183377,
},
["Reventar masivo"] = {
181359,
183376,
},
["Invocar Emboscador"] = {
181360,
291396,
},
["Reacción volátil"] = {
181365,
181370,
181371,
240884,
252172,
252174,
252185,
},
["Nota encontrada"] = {
181373,
},
["Ruina encontrada"] = {
181376,
},
["Santuario encontrado"] = {
181377,
},
["Salto inestable"] = {
181378,
181379,
181380,
},
["Sudario de Kil'jaeden"] = {
181381,
181754,
},
["Luz reveladora"] = {
181382,
181387,
181707,
},
["Colmillo de maná"] = {
181383,
209515,
209516,
},
["Escrito encontrado"] = {
181384,
},
["Pellizco en la pierna"] = {
181386,
},
["Luz de revelación"] = {
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
433919,
},
["Infusión de línea ley"] = {
181392,
},
["Rociador de sal"] = {
181393,
228890,
},
["Llamada del Alto señor"] = {
181395,
},
["La furia de la Maretista"] = {
181402,
},
["Head of the Snake: Farondis Finale Conversation"] = {
181404,
},
["6.1 Duelos de mascotas - Suministros para mascotas (del viajero)"] = {
181405,
},
["Esencia pulida potente"] = {
181415,
},
["Esencia de forja de acero potente"] = {
181416,
},
["Esencia de acero puro potente"] = {
181417,
},
["Esencia tejemaleficios potente"] = {
181418,
},
["Amplificador de taladita potente"] = {
181419,
},
["Cristal de arma potente"] = {
181420,
},
["Tarot hechizado potente"] = {
181421,
},
["Juego de ajuste de mira de precisión"] = {
181422,
},
["Lentes octogonales de Oglethorpe"] = {
181423,
},
["Gemido perturbador"] = {
181426,
},
["Ha recibido daño"] = {
181432,
},
["Expeler alma"] = {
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
["Tormentinferno vil"] = {
181434,
181557,
181563,
181566,
181567,
181571,
181572,
181961,
},
["Tajo sinuoso"] = {
181437,
181548,
181549,
181550,
181554,
181890,
197002,
},
["Exceso de maná"] = {
181438,
181439,
},
["¡Ariok está aquí!"] = {
181440,
181441,
},
["Toque resonador"] = {
181442,
},
["Tempestad lunar"] = {
181445,
181446,
181448,
181449,
298992,
298993,
},
["Achievement Spell de Tonque de la Luna Negra"] = {
181451,
},
["Tridente de almas"] = {
181454,
},
["Quitar tridente"] = {
181456,
210231,
},
["Vision of Azshara Despawn"] = {
181460,
},
["Cavitación"] = {
181461,
189009,
189964,
247415,
247416,
247417,
292079,
292083,
292084,
416154,
416157,
},
["Flagelo vil"] = {
181462,
181463,
238618,
250701,
250703,
251358,
316192,
},
["Gemido espantoso"] = {
181466,
215693,
221117,
221120,
329430,
329862,
455012,
},
["Lágrimas congeladas"] = {
181468,
181469,
},
["Desconcertar"] = {
181470,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["Maldecir alma"] = {
181473,
},
["Núcleo expuesto"] = {
181477,
181479,
219102,
219104,
269898,
269899,
360409,
360412,
366514,
366556,
366608,
366609,
367224,
1224760,
1246761,
},
["Invocar a Malfurion"] = {
181481,
181853,
185825,
189996,
191653,
202555,
},
["Conversation - Reshad Ruin"] = {
181482,
},
["Hechizo de Victoria en 10 lanzamientos de anillos"] = {
181484,
},
["El aprieto de Cenarius: Conversación"] = {
181485,
},
["Aflicción maldita"] = {
181486,
},
["Conversation - Reshad Note"] = {
181487,
187297,
},
["Trigger Convo - Reshad Shrine"] = {
181489,
},
["Rolling With the Tidestone: Conversation"] = {
181490,
},
["Hechizo Engendro de ojo"] = {
181493,
},
["Botón de pistola lanzaganchos"] = {
181497,
},
["Estela de destrucción"] = {
181498,
181499,
183876,
184578,
184617,
184687,
210913,
210916,
234807,
234808,
247419,
247432,
247440,
254201,
},
["Semilla de destrucción"] = {
181501,
181508,
181515,
210879,
210896,
247437,
247438,
},
["Oscuridad creciente"] = {
181504,
181509,
231817,
247915,
341370,
},
["Test - Inflict Shadow Damage"] = {
181514,
},
["Ataque colérico"] = {
181516,
},
["Aprender Amigo ogro"] = {
181523,
},
["Seguidor: Fen Tao"] = {
181526,
},
["Desafío a la muerte"] = {
181528,
187034,
338596,
391757,
401304,
401305,
},
["Aprender Cuidador de aves"] = {
181529,
},
["Aprender Salvaje"] = {
181530,
},
["Aprender Loco por las máquinas"] = {
181531,
},
["Marea destructora"] = {
181535,
},
["Cohetero, aura básica"] = {
181537,
},
["Andarín, aura básica"] = {
181538,
},
["Sembrador de poder, aura básica"] = {
181539,
},
["Conversación de introducción de Khadgar"] = {
181544,
187989,
},
["Escudo de caos"] = {
181545,
},
["Escenario 3 Puerto"] = {
181546,
224997,
},
["Libérate"] = {
181547,
254972,
429878,
},
["¡Encantamiento glorioso!"] = {
181551,
},
["Influenciado por el sha"] = {
181552,
},
["Invocara a la Emperatriz"] = {
181556,
},
["Invocar goblin confundido por esporas"] = {
181558,
},
["Mirada de Sargeras."] = {
181559,
},
["Crear cargamento - Torre de los Magos"] = {
181564,
181565,
181677,
},
["Desbloquear \"El Corazón de Pandaria\""] = {
181570,
},
["Arrastrar ancla"] = {
181573,
},
["Desbloquear \"Asedio de Mundos\""] = {
181575,
},
["Desbloquear \"Ventormenta\""] = {
181576,
},
["Desbloquear \"Mareas Altas\""] = {
181577,
},
["Desbloquear \"Forjaz\""] = {
181578,
},
["Desbloquear \"Montaña Helada\""] = {
181579,
},
["Desbloquear \"Canción Nocturna\""] = {
181580,
},
["Desbloquear \"Gnomeregan\""] = {
181581,
},
["Grito bramante"] = {
181582,
},
["Desbloquear \"Ciudad Manitas\""] = {
181583,
},
["Desbloquear \"Exodar\""] = {
181584,
},
["Desbloquear \"Maldición de los huargen\""] = {
181585,
},
["Desbloquear \"Orgrimmar\""] = {
181586,
},
["Desbloquear \"Marcha de guerra\""] = {
181587,
},
["Desbloquear \"Entrañas\""] = {
181588,
},
["Desbloquear \"Cima del Trueno\""] = {
181589,
},
["Desbloquear \"Llanuras de Mulgore\""] = {
181590,
},
["Desbloquear \"Vudú en Zul'Gurub\""] = {
181591,
},
["Desbloquear \"Los Zandalari\""] = {
181592,
},
["Elimina a los jugadores de la fase Muerte"] = {
181595,
},
["Desbloquear \"Lunargenta\""] = {
181596,
},
["Mirada de Mannoroth"] = {
181597,
181617,
},
["Desbloquear \"Rescate del Jefe de Guerra\""] = {
181598,
},
["Desbloquear \"Senda del monje\""] = {
181599,
},
["Desbloquear \"La canción de Liu Lang\""] = {
181600,
},
["Desbloquear \"Angelical\""] = {
181601,
},
["Desbloquear \"Fantasma\""] = {
181602,
},
["Desbloquear \"Montañas\""] = {
181603,
},
["Desbloquear \"Magia\""] = {
181604,
},
["Desbloquear \"El Templo Oscuro\""] = {
181605,
},
["Desbloquear \"Invencible\""] = {
181607,
},
["Desbloquear \"Casa de la ópera de Karazhan\""] = {
181609,
},
["Desbloquear \"El Torneo Argenta\""] = {
181611,
},
["Vigor de la Luz"] = {
181618,
181619,
181620,
},
["Sanador legítimo"] = {
181621,
181622,
181623,
},
["Transmutar: Fuego de hechicería en Tierra"] = {
181625,
},
["Invocar Espíritu de sangre"] = {
181626,
},
["Transmutar: Fuego de hechicería en Aire"] = {
181627,
},
["Transmutar: Fuego de hechicería en Agua"] = {
181628,
},
["Transmutar: Agua de hechicería en Tierra"] = {
181629,
},
["Transmutar: Agua de hechicería en Aire"] = {
181630,
},
["Transmutar: Tierra de hechicería en Aire"] = {
181631,
},
["Transmutar: Tierra de hechicería en Fuego"] = {
181632,
},
["Transmutar: Aire de hechicería en Fuego"] = {
181633,
},
["Transmutar: Agua de hechicería en Fuego"] = {
181634,
},
["Transmutar: Tierra de hechicería en Agua"] = {
181635,
},
["Transmutar: Aire de hechicería en Agua"] = {
181636,
},
["Transmutar: Aire de hechicería en Tierra"] = {
181637,
},
["Escrito de los elementos de hechicería"] = {
181638,
},
["Transmutar: Sangre salvaje"] = {
181643,
},
["Piedra de viento"] = {
181647,
},
["Piedra de la Tierra"] = {
181648,
},
["Piedra de las aguas"] = {
181649,
},
["Piedra de fuego"] = {
181650,
212284,
},
["Escrito de las piedras elementales"] = {
181651,
},
["Misión de exploración "] = {
181652,
},
["Desbloquear \"Lamento de los Altonato\""] = {
181654,
},
["Desbloquear \"Dragón feérico\""] = {
181655,
},
["Desbloquear \"Tótem de los Fauceparda\""] = {
181656,
},
["Desbloquear \"Montañas de Trueno\""] = {
181657,
},
["Desbloquear \"Carrusel de la Luna Negra\""] = {
181658,
},
["Desbloquear \"Isla Shalandis\""] = {
181659,
},
["Engendro Desterrado ilusorio"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["Salto vil"] = {
181670,
181674,
181675,
182207,
182208,
182210,
183308,
233812,
},
["Visiones de Kilrogg"] = {
181672,
181673,
181680,
181681,
181682,
184282,
188440,
189037,
},
["Conversation - Visions of Kilrogg"] = {
181676,
},
["Escenario 3 Escena lista"] = {
181678,
224996,
},
["Cancelar escena de Kilrogg"] = {
181685,
},
["Invocar explorador"] = {
181686,
183448,
205485,
205487,
248474,
},
["Teletransporte a escaleras"] = {
181687,
244451,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["Residuo ígneo"] = {
181694,
185686,
191452,
419342,
},
["Residuo hediondo"] = {
181695,
185687,
191451,
},
["Ritual del despertar"] = {
181703,
181850,
1227477,
1227479,
1227668,
1289683,
1289734,
1295124,
},
["Liberar cría"] = {
181704,
},
["Disfraz de kvaldir"] = {
181705,
193226,
},
["Entereza salvaje"] = {
181706,
},
["Mirada de Helira"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["Desbloquear rocola de la fortaleza"] = {
181715,
},
["Cancelar Guardaespaldas Ariok"] = {
181716,
},
["Invocar a Ariok 4"] = {
181727,
},
["Humeando"] = {
181734,
305788,
436634,
},
["Buscador vil"] = {
181735,
181736,
181738,
181792,
181793,
427688,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["Entereza de Xuen"] = {
181744,
},
["Taza de Gul'dan"] = {
181745,
181761,
181763,
},
["Detonación vil"] = {
181748,
183353,
184537,
193610,
200619,
202473,
211464,
212551,
250169,
1216538,
1290812,
},
["Event - Ariok Sees Ritual Site"] = {
181755,
},
["Rescatar al cachorro sable de la noche"] = {
181756,
},
["Engendro de Glóbulo de sangre vil"] = {
181757,
},
["Huella demoníaca"] = {
181760,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Cámara S.E.L.F.I.E."] = {
181765,
286166,
},
["Filtro de boceto"] = {
181767,
},
["FX de transformación de Iskar"] = {
181768,
},
["Efecto de Aliento de Senegos"] = {
181769,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["Filtro en blanco y negro"] = {
181773,
},
["Botín musical \"Fantasma\""] = {
181774,
},
["Cancelar cámara S.E.L.F.I.E."] = {
181775,
257752,
262340,
355384,
385092,
1226562,
1231661,
},
["Visual de Espíritu enfadado"] = {
181776,
},
["Furia de la Crematoria2"] = {
181777,
},
["Filtro de muerte"] = {
181779,
},
["Evento de ola Tanaan: invocar Escena 3"] = {
181780,
},
["Efecto de Charco de Maretista"] = {
181782,
},
["Cosmetic - Reshad's Vision"] = {
181784,
},
["Auto Aura A de Cadenas de desesperación"] = {
181786,
},
["Auto Aura B de Cadenas de desesperación"] = {
181787,
},
["Farol de Helira"] = {
181790,
},
["Transformación - Guerrero digno"] = {
181794,
},
["Retake Faronaar: Lord Perdition's Cosmetic Aura"] = {
181795,
},
["Cinemática final de Azsuna"] = {
181797,
181798,
},
["Fuerza de las Sombras"] = {
181799,
181838,
181839,
181841,
181847,
181849,
182112,
213503,
213506,
308914,
},
["Respuesta"] = {
181800,
307446,
307447,
307448,
307498,
307499,
307500,
307503,
307504,
307505,
},
["Radiancia fantasmal"] = {
181823,
},
["Corrupción fantasmal"] = {
181824,
187990,
},
["Conducto vil"] = {
181827,
181864,
184452,
185297,
185298,
187998,
188438,
190426,
190429,
190430,
},
["Aura de Marca del cazador de Adam - Depuración doble"] = {
181830,
},
["Cadena de relámpagos vil"] = {
181832,
241198,
},
["Tomar una selfie"] = {
181842,
257754,
262332,
385090,
1226560,
1231358,
},
["Invocar draco alazul"] = {
181843,
},
["Genérico - Aura azul alta  (grande)"] = {
181846,
},
["Invocar a E'lothir"] = {
181855,
},
["Invocar a Koda Garra de Acero"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Destruyendo el armamento"] = {
181858,
181859,
},
["Botín musical \"Tótems de los Fauceparda\""] = {
181866,
},
["Devorar energía"] = {
181868,
186575,
186577,
},
["Ilusión: Infusión sagrada"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["Escape de las Sombras"] = {
181873,
},
["Habla con Elalrea"] = {
181877,
},
["Invocar a Nyandra"] = {
181879,
},
["Hojas de Reshad"] = {
181882,
},
["Equipo de mejora para lentes S.E.L.F.I.E."] = {
181883,
},
["Cámara S.E.L.F.I.E. MkII"] = {
181884,
},
["Mounted Gronn Cannons - Disabled"] = {
181891,
},
["Tromba de bombas viles"] = {
181892,
181893,
181894,
},
["Nunca usar este aura"] = {
181895,
},
["Inquisición oscura"] = {
181899,
181900,
181901,
181902,
181903,
181904,
},
["Portal ley"] = {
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
["Activador general 1 a DPS"] = {
181916,
},
["Activador general 1 a Sanador"] = {
181919,
},
["Activador general 1 a Tanque"] = {
181920,
},
["Deflagración hedionda"] = {
181921,
},
["Fase base"] = {
181923,
},
["Escenario 3 Escena"] = {
181926,
224998,
},
["Chorro de combustible"] = {
181931,
181932,
182003,
182668,
},
["Sagrario santificado"] = {
181933,
181944,
},
["Explosión de escoria vil"] = {
181945,
181947,
202590,
},
["Canal Drenaje de alma"] = {
181946,
},
["Tormentinferno vil potenciado"] = {
181948,
181951,
181954,
189279,
189280,
189281,
},
["Oteador del guardián"] = {
181949,
181950,
},
["Vientos fantasmales"] = {
181953,
181956,
181957,
182017,
182082,
182691,
185752,
185757,
187037,
187038,
187041,
},
["Abrazo de Sargeras"] = {
181958,
181960,
},
["Objetivo de Haz de alma"] = {
181967,
},
["Reanimación oscura"] = {
181969,
331605,
331607,
},
["Unidad de contención"] = {
181970,
182151,
},
["Destruir Icor"] = {
181971,
181972,
},
["Retirar Energía de alma"] = {
181976,
},
["Torre destruida 1"] = {
181978,
218618,
224901,
224902,
},
["Efecto visual de nave final"] = {
181979,
},
["Aumento"] = {
181981,
182144,
263823,
328712,
413420,
},
["Restos oscuros"] = {
181982,
},
["En Arena"] = {
181983,
340413,
},
["Represalias duraderas"] = {
181984,
182034,
182035,
},
["Guardián duradero"] = {
181986,
},
["GJC"] = {
181995,
},
["Iniciar misión: Objetos nuevos"] = {
181996,
182175,
},
["Orbe inestable"] = {
182001,
185248,
185250,
187172,
303118,
303132,
},
["Mirada potenciada de Mannoroth"] = {
182006,
182011,
},
["Bomba de Fuego volátil"] = {
182010,
182523,
182534,
},
["Aumento de salud máxima"] = {
182012,
},
["Saltar al charco"] = {
182013,
},
["Interacción con muñeco (patada)"] = {
182014,
},
["Invocar audiófono portátil"] = {
182015,
},
["El movimiento oculto del Ojo de Anzu fuerza la neutralización del aura"] = {
182016,
},
["Limpieza de Vientos fantasmales"] = {
182019,
},
["Aumentando"] = {
182021,
182139,
},
["Invocar a Jarl vagabundo"] = {
182023,
},
["Desaparecer explorador"] = {
182029,
},
["Sombras observadoras"] = {
182031,
185072,
185092,
189425,
},
["Forzar despeje de aviso"] = {
182036,
},
["Invocar a Senegos"] = {
182037,
},
["Defensas desarmadas"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["Paralizado por bomba"] = {
182039,
},
["Buscador vil potenciado"] = {
182040,
182076,
182077,
182336,
},
["Destruir ataduras"] = {
182046,
193480,
193637,
},
["Sombras emergentes"] = {
182049,
182052,
299471,
299485,
},
["Tormenta de fuego vil"] = {
182050,
182053,
},
["Ataque de llamarada vil"] = {
182051,
182997,
184247,
190161,
},
["Carga total"] = {
182055,
},
["Bola de escoria de fuego vil"] = {
182056,
},
["Crematoria - Carcelero - Escena de sabor flotante"] = {
182061,
},
["Preparar Final de Azsuna"] = {
182064,
},
["Golpe en caída"] = {
182066,
182348,
182362,
182370,
186445,
186449,
187377,
},
["Explosión de cañón de trueque"] = {
182081,
},
["Fuerza de las Sombras potenciada"] = {
182084,
182085,
182086,
182088,
185080,
},
["¡Mano de Gul'dan lista!"] = {
182087,
},
["Protección de Fuerza de las Sombras"] = {
182090,
},
["Canalizar corrupción vil"] = {
182091,
},
["Nova de corrupción"] = {
182092,
187638,
},
["Pinzas furiosas"] = {
182096,
},
["Montar dragón"] = {
182097,
182990,
182998,
226786,
},
["Lanzar montar dragón"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["Destruir farol de Helira"] = {
182107,
},
["Evadir a Guarm: quitarse disfraz Kvaldir"] = {
182109,
},
["Tajo de la Legión"] = {
182110,
182136,
182146,
},
["Bendición de Elothir"] = {
182111,
},
["Fuerzas persistentes"] = {
182113,
},
["Obtienes energía."] = {
182114,
},
["Enigma de acero puro"] = {
182116,
},
["Despertando"] = {
182117,
185252,
203824,
210035,
221582,
226072,
280522,
295432,
295506,
295507,
295509,
295510,
295511,
295512,
325543,
325783,
334629,
361979,
379695,
381472,
381473,
381474,
381860,
383171,
415182,
1261063,
1261064,
},
["Frenesí vil"] = {
182118,
217975,
227913,
237307,
254293,
417641,
},
["Soldadura primigenia"] = {
182120,
},
["Trabajo en cuero espiritual"] = {
182121,
},
["Tejido primigenio"] = {
182123,
},
["Deflagración de Cristal"] = {
182124,
},
["El espíritu de guerra"] = {
182125,
},
["Cristal de enfoque infeccioso"] = {
182126,
},
["Talla de gemas primigenia"] = {
182127,
},
["Atadura temporal"] = {
182129,
},
["Eructar bilis"] = {
182132,
182134,
},
["Maldito"] = {
182142,
246908,
246932,
247182,
248423,
248917,
258625,
262911,
262912,
278677,
288023,
323833,
323834,
341767,
341770,
1238241,
1283470,
1283474,
1309980,
},
["Golpe infeccioso"] = {
182145,
},
["Nube de mugre"] = {
182147,
},
["Rayo de peste"] = {
182148,
221285,
235255,
277812,
320120,
416747,
},
["Rayos de peste"] = {
182150,
},
["Garras viles"] = {
182153,
183678,
184419,
190679,
190680,
213575,
239931,
239932,
245509,
259519,
420668,
420669,
432789,
472327,
1262015,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Escena: Teron derrotado"] = {
182164,
},
["Scene: Teron Defeated - Gorefiend Summon"] = {
182165,
},
["Scene: Teron Defeated - Liadrin Summon"] = {
182166,
},
["Scene: Teron Defeated - Yrel Summon"] = {
182167,
},
["Sangre de Mannoroth"] = {
182168,
182171,
420083,
},
["Descarga de Llama de las Sombras"] = {
182172,
},
["Chakram vil"] = {
182173,
182178,
182198,
182200,
182202,
182216,
182244,
184874,
184941,
},
["Mundo, sin zapatos"] = {
182176,
},
["Robar botas"] = {
182177,
},
["Escudo de Sanguino"] = {
182181,
},
["Paso de distorsión"] = {
182184,
},
["Guja de distorsión"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["Cachorro vil"] = {
182188,
184480,
},
["Cancelar escena de Sanguino"] = {
182190,
},
["Llamarada infernal"] = {
182191,
182192,
},
["¡Recicla, por favor!"] = {
182201,
},
["Visual de Portal de demonios"] = {
182206,
},
["Recibiendo impactos de láser"] = {
182211,
},
["Aura de prevención de convocar"] = {
182213,
},
["¡Fuera, Teron!"] = {
182214,
},
["Test Grid"] = {
182215,
},
["Residuo de llamarada vil"] = {
182218,
},
["Interrumpir borrasca"] = {
182219,
},
["Portal a Vol'mar"] = {
182220,
},
["Generación de Visual de Gul'dan"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Escena: explota Cañón vil"] = {
182223,
},
["Visual canal cosmético Pincho de Gul'dan"] = {
182224,
},
["Anzuelo hueso filoso"] = {
182226,
},
["Portal a Avanzada de León"] = {
182228,
},
["Recicla, por favor"] = {
182229,
},
["Manos imbuidas"] = {
182238,
182239,
182240,
},
["Luz entregadora"] = {
182241,
182242,
182243,
182479,
200294,
},
["Repeler las sombras"] = {
182245,
182246,
182247,
},
["Alcance de la hoja noble"] = {
182248,
183306,
},
["Rompemaldiciones"] = {
182249,
},
["Encolerizador"] = {
182250,
},
["Exigir justicia (suele funcionar)"] = {
182251,
},
["Activar portal"] = {
182252,
182253,
182256,
182260,
182261,
253909,
318094,
318095,
318096,
318097,
318098,
358845,
472482,
472486,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Visual arrasar Mannoroth"] = {
182258,
182259,
186648,
},
["Transformación P3"] = {
182263,
182264,
},
["Detección de trampa de cohete"] = {
182265,
},
["Retirar a Garona"] = {
182267,
},
["Destripar pescado"] = {
182268,
},
["Limpieza de misión abandonada"] = {
182269,
},
["Escena cancelada"] = {
182270,
},
["Color de poder"] = {
182274,
},
["Sueño adormilado - Prole de leviatán"] = {
182277,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Poder liberado al contacto"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["Múrloc profundo"] = {
182284,
},
["Hendidura vil"] = {
182285,
188909,
387399,
387402,
387417,
},
["Transportar tablón"] = {
182286,
182301,
262418,
},
["Morgan Test 5"] = {
182288,
},
["Machaque abisal"] = {
182289,
185764,
206886,
206887,
238648,
238649,
251969,
251971,
314943,
},
["Gran Explosión vil"] = {
182291,
189069,
},
["Furia de la espada"] = {
182294,
182296,
182505,
182507,
},
["Agarre preparado"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
245477,
347381,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["Transportar barril de peste"] = {
182305,
327657,
},
["Supresión de transformación clasificada JcJ"] = {
182306,
},
["A contraviento"] = {
182308,
191769,
191770,
390865,
},
["Bala Fuego Infernal"] = {
182309,
183813,
183919,
183920,
183947,
183955,
183957,
},
["Embestida voraz"] = {
182314,
182315,
},
["Ritual oscuro"] = {
182316,
253240,
306456,
306457,
306458,
308579,
309511,
309537,
309582,
309656,
309657,
322171,
322411,
322414,
455619,
455803,
455808,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["Ayuda de Yrel"] = {
182318,
182319,
182320,
},
["Conversation - Yrel Off Bridge"] = {
182321,
},
["Conversation - Yrel Near Bleeding Hollow"] = {
182322,
},
["Heridas fantasmales"] = {
182323,
182324,
182325,
},
["Auto Aura C de Cadenas de desesperación"] = {
182326,
},
["¡Mrgggrrrll!"] = {
182327,
},
["Presencia demoníaca"] = {
182335,
200382,
},
["Mordida infecciosa"] = {
182338,
195303,
337945,
373581,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["Caparazón con púas"] = {
182341,
182342,
195103,
195104,
219171,
219174,
298909,
298938,
369823,
369826,
401209,
457872,
457873,
},
["Flautín de la llama flameante"] = {
182346,
259875,
259892,
},
["Coral empalador"] = {
182347,
},
["Conversation - Yrel - Death of Rulkrik"] = {
182349,
},
["Conversation - Yrel - Death of Magril"] = {
182350,
},
["Conversation - Yrel Near Cultists"] = {
182351,
},
["Conversation - Yrel at the Gates"] = {
182353,
},
["_JKL Test Anim State Kit"] = {
182361,
},
["Diálogo de activador de área"] = {
182363,
182474,
182481,
182501,
},
["Aplicar aura: Alma atrapada"] = {
182364,
},
["Poder temerario"] = {
182367,
},
["Invocar a Naielle para correr al punto principal"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Vulnerabilidad a las llamas"] = {
182373,
376784,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["Cancelar aura: Alma atrapada"] = {
182376,
},
["Invocar a Crinocturna - 1"] = {
182377,
},
["Invocar a Oldrin"] = {
182378,
},
["Invocar a Elalrea"] = {
182379,
},
["Palabra de angustia"] = {
182384,
},
["Forzar lanzamiento: Invocar"] = {
182385,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["Aura del Esqueleto de las Sombras"] = {
182400,
},
["Nathanos abandona la isla"] = {
182411,
},
["Cosmetic - Shadowy Construct Death"] = {
182414,
},
["Equipo de entrenamiento"] = {
182422,
},
["Atácame Cosmético"] = {
182424,
},
["Nathanos llega a la playa"] = {
182426,
},
["Activador de área de equipo de entrenamiento"] = {
182432,
},
["Teletransporte al portal"] = {
182435,
206576,
1271107,
},
["Conversación de combate de Arganoth"] = {
182441,
},
["Portado por Valk"] = {
182460,
},
["Flecha de peste"] = {
182463,
182465,
182466,
},
["Portal a la fortaleza"] = {
182464,
},
["Contaminar"] = {
182472,
203401,
1284257,
1284258,
1294930,
1294931,
1294932,
},
["Rayo de alma"] = {
182473,
182498,
260698,
260699,
264024,
329322,
357086,
426596,
1239732,
1247403,
1247404,
1294971,
1294972,
1311494,
1314108,
},
["Punto de agarre"] = {
182476,
182484,
222312,
275484,
286593,
309392,
324236,
352430,
404260,
413677,
439625,
441183,
441728,
1239130,
},
["Invocar a Oldrin (Caverna de Alzaluna)"] = {
182482,
},
["Lentitud de Glóbulo de sangre"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["Llamada de la Legión"] = {
182510,
182511,
196977,
1237707,
1237710,
1242433,
1249771,
},
["Foto B.O.M.B."] = {
182512,
182563,
290843,
},
["Tormento tortuoso"] = {
182513,
},
["Llamada del Alto señor (NYI)"] = {
182514,
},
["Disfraz de cuervoso"] = {
182517,
},
["Fuego repentino"] = {
182522,
421326,
421456,
421461,
421462,
421467,
427299,
427319,
},
["Llaga explosiva"] = {
182524,
182525,
182528,
183532,
183533,
186847,
186853,
},
["Invocar a Lady Liadrin"] = {
182527,
182538,
185877,
186059,
186076,
186141,
186249,
186280,
187343,
222622,
},
["Digerir Aura de aviso"] = {
182530,
},
["Delirios oscuros"] = {
182535,
},
["Agua de la poza de la Luna"] = {
182536,
},
["Corrupción de Gul'dan"] = {
182537,
},
["Invocar a Sangrevalor"] = {
182539,
185878,
186060,
186077,
186250,
},
["Invocar a Sangre Colérica"] = {
182540,
185879,
186062,
186079,
186251,
},
["Invocar a Kelerun"] = {
182541,
},
["Haz de Corrupción de Gul'dan"] = {
182542,
},
["Invocar a Mehlar"] = {
182543,
},
["Heridas contaminadas"] = {
182544,
182545,
},
["Salta hacia el objetivo actual"] = {
182558,
237347,
},
["Llamado afligido"] = {
182561,
},
["Conversación de introducción"] = {
182564,
198226,
198227,
204004,
204161,
204168,
204173,
204177,
204670,
204673,
204675,
204997,
205010,
205529,
205859,
206322,
206324,
206325,
206437,
206501,
206511,
206518,
206521,
206522,
206582,
206691,
206692,
206693,
206703,
206736,
207015,
207019,
207021,
207024,
207026,
207031,
207211,
207482,
208251,
208254,
208259,
208261,
208263,
208265,
208267,
208303,
208305,
208310,
208441,
208449,
208457,
208484,
208502,
208603,
208632,
208711,
208745,
208750,
208754,
208787,
208810,
208933,
208976,
209051,
209053,
209074,
209077,
209143,
209265,
209305,
209327,
209361,
209397,
209550,
209588,
209710,
209736,
209750,
209759,
209761,
209763,
209770,
209772,
209774,
209776,
209899,
209922,
209995,
210192,
210407,
210440,
210561,
210627,
210709,
210869,
211323,
211351,
211355,
211358,
211360,
211363,
211373,
211518,
211595,
211604,
211608,
211620,
211651,
211889,
212249,
212344,
212345,
212346,
212347,
212417,
212446,
213067,
213069,
213071,
213073,
213346,
213926,
213928,
214387,
214981,
214983,
215340,
215360,
215371,
215473,
215610,
215612,
215614,
215616,
215676,
215823,
215894,
215958,
215989,
216049,
216052,
216061,
216081,
216083,
216102,
216148,
216737,
217405,
217406,
217407,
217408,
217409,
217775,
217797,
218030,
218031,
218032,
218033,
218034,
218037,
218044,
218045,
218046,
218047,
218048,
218049,
218050,
218066,
218067,
218068,
218069,
218070,
218071,
218074,
218364,
218978,
218980,
218981,
218982,
218984,
218985,
219850,
220798,
220800,
220804,
220806,
220809,
220811,
220813,
220818,
220820,
220822,
220824,
220826,
220828,
220830,
220833,
220837,
220858,
220863,
220866,
221066,
221072,
221073,
221074,
221077,
221125,
221644,
221712,
221716,
221717,
221850,
221852,
221854,
221870,
221879,
221888,
221892,
221894,
222107,
222263,
222496,
222698,
222700,
222708,
222718,
222721,
222723,
222729,
222732,
222736,
222739,
222742,
222745,
222750,
222753,
222757,
222765,
222817,
222940,
223072,
223073,
223139,
223293,
223319,
223349,
223367,
223680,
223859,
223877,
223879,
223881,
223883,
223888,
223890,
223906,
223909,
223950,
224493,
224644,
224645,
226485,
226488,
226490,
226981,
226985,
226986,
227831,
227835,
227863,
228892,
229047,
229068,
229078,
229364,
229446,
229472,
229482,
229552,
229668,
229672,
229801,
229814,
229891,
229896,
229901,
230019,
230127,
230128,
230129,
230130,
230131,
230151,
230278,
230279,
230393,
230402,
230426,
230427,
230485,
230494,
230856,
230876,
230895,
230938,
231011,
231128,
231274,
231365,
231366,
231471,
231472,
231473,
231474,
231475,
231476,
231477,
231478,
231703,
231712,
231883,
232064,
232288,
232333,
232410,
232420,
232614,
232625,
232970,
233042,
233825,
233889,
234116,
234118,
234465,
234467,
234470,
234471,
234484,
234486,
234601,
234695,
234708,
234961,
234963,
234981,
234982,
234988,
235000,
235066,
235093,
235145,
235147,
235149,
235233,
235244,
235290,
235428,
235481,
235546,
235548,
235549,
235593,
235632,
235634,
235636,
235643,
235668,
235671,
235717,
235771,
235865,
236080,
236083,
236084,
236085,
236090,
236091,
236092,
236096,
236097,
236098,
236099,
236100,
236250,
236266,
236270,
236331,
236342,
236533,
236580,
236759,
237224,
237334,
237556,
237694,
237717,
237877,
238248,
239025,
239028,
239030,
239032,
239034,
239036,
239062,
239332,
239347,
239801,
239839,
239841,
239844,
239848,
239850,
239853,
239857,
239861,
239864,
239866,
239868,
239869,
239872,
239889,
239894,
241029,
241037,
241051,
241054,
241073,
241075,
241080,
241086,
241126,
242095,
249020,
250196,
254319,
257080,
257082,
257083,
258268,
258894,
258934,
259118,
262386,
262565,
263000,
263491,
263530,
264043,
264182,
269190,
269209,
269211,
270245,
270253,
270255,
273965,
277368,
277370,
305610,
305614,
324674,
324675,
324711,
324799,
},
["Mordedura arcana"] = {
182566,
232971,
},
["Llamado de Odyn"] = {
182568,
},
["Nube vaporosa"] = {
182571,
182579,
},
["Barrera elemental vil"] = {
182573,
},
["Prisión lúcida"] = {
182578,
182581,
},
["Incineración vil"] = {
182582,
182588,
182595,
184630,
184839,
219395,
230333,
233798,
236608,
238985,
},
["La capitana Velandrajo se va"] = {
182584,
},
["Búsqueda de alma: forzar lanzamiento - clonar objetivo"] = {
182586,
},
["Mantener invocación: Jarl vagabundo"] = {
182587,
},
["Incineración fija"] = {
182589,
},
["Controlando rastro de polvo"] = {
182590,
270973,
},
["Firmando contrato"] = {
182592,
182593,
},
["Invocar acechador oscuro"] = {
182596,
184417,
},
["Invocar caminasoles"] = {
182598,
182613,
182614,
182615,
182616,
182617,
182624,
182683,
182684,
182685,
182686,
182687,
182688,
186159,
186161,
186162,
186163,
186177,
186178,
186179,
186180,
},
["Arrodíllate ante Helira"] = {
182599,
},
["Marcador de punto de agarre"] = {
182605,
182634,
182636,
},
["Area Dummy"] = {
182607,
182610,
},
["Marcador de agarre"] = {
182612,
},
["Periódico de Gólem de la tumba"] = {
182625,
182626,
},
["Ayuda de Cenarion"] = {
182628,
},
["Kill Credit: Oronok at Hub"] = {
182630,
191457,
},
["Activador de área de marcador de agarre"] = {
182633,
182645,
182646,
182656,
},
["Desaparición periódica de objetos del juego"] = {
182641,
469130,
470622,
},
["Destino oscuro"] = {
182644,
182659,
182664,
},
["Conversación de muerte de Arganoth"] = {
182647,
},
["Consumir magia"] = {
182657,
186562,
189215,
229714,
245000,
278326,
338834,
1277738,
1295135,
},
["Visual de Invocar naves"] = {
182662,
},
["Aspecto de Ursol"] = {
182665,
},
["Efecto de desaparición de objetos del juego"] = {
182669,
402892,
470621,
},
["Inevitable"] = {
182670,
328934,
328935,
328936,
330182,
330217,
337783,
1280658,
},
["Invocar paladines"] = {
182673,
182674,
184627,
184705,
186152,
186172,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["Destruir cristal"] = {
182678,
},
["Brebaje extraño"] = {
182681,
},
["Liberar"] = {
182682,
190979,
234025,
236723,
262085,
263850,
264017,
272857,
273161,
285868,
302375,
315595,
336250,
374581,
},
["Cadena demoníaca"] = {
182690,
182765,
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
},
["Núcleo infernal"] = {
182692,
188989,
363744,
363812,
363814,
},
["Detección de trampa de pluma"] = {
182695,
},
["Salidas de cierre del portal"] = {
182696,
},
["Activador de área de configuración de cierre del portal"] = {
182697,
},
["Interrumpir portal"] = {
182698,
183102,
},
["Golpe de pescado"] = {
182701,
},
["Infundir muerte"] = {
182710,
189736,
189738,
},
["Montura"] = {
182711,
1245622,
},
["Tormenta férrea"] = {
182712,
182722,
},
["Escena: Gul'dan roba Clave"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["Autobús fantasma"] = {
182718,
},
["Tierra de agarre"] = {
182719,
218238,
347374,
470173,
1294161,
1295675,
},
["Aspecto de Shakama"] = {
182723,
},
["Aspecto de Elune"] = {
182724,
},
["Lanzar rezón"] = {
182725,
184306,
187766,
},
["Embate de barriga"] = {
182728,
212878,
222239,
385531,
385691,
},
["Canalización de Fuego de Gul'dan"] = {
182729,
},
["Recoger cordón de soga"] = {
182730,
226390,
},
["Invocar murciélagos carroñeros"] = {
182731,
},
["Carga primigenia"] = {
182732,
},
["Aturdimiento primigenio"] = {
182733,
},
["Activador periódico"] = {
182736,
209259,
209271,
215877,
216536,
217479,
217510,
217675,
217872,
223407,
223455,
224455,
225255,
232765,
262011,
324719,
},
["Apretar cuerda"] = {
182737,
226396,
},
["Escena: Gul'dan después de la muerte de Cyrukh"] = {
182738,
},
["Rencor"] = {
182739,
224005,
226787,
258913,
335872,
335873,
354479,
354486,
354510,
354519,
354531,
354532,
354533,
354534,
354626,
354628,
354634,
354636,
354749,
354863,
354864,
354865,
354866,
356974,
356977,
358976,
358977,
358978,
358979,
362096,
382425,
383852,
384979,
384980,
384981,
},
["Protegiendo"] = {
182740,
267140,
267141,
361836,
},
["Flagelo primigenio"] = {
182741,
},
["Visual de invocación"] = {
182742,
},
["Usa un rezón para llegar al búnker"] = {
182745,
},
["Soy una cuerda enrollada"] = {
182746,
},
["Arroja la cuerda al suelo"] = {
182748,
184301,
},
["Activador de área de Picosangre"] = {
182750,
},
["Conversación de llegada de Picosangre"] = {
182751,
},
["Scene: Oronok Destroys Wall - H"] = {
182752,
},
["Scene: Oronok Destroys Wall - Oronok"] = {
182753,
190936,
190937,
190938,
},
["Escoltando a Roark"] = {
182755,
189973,
},
["Iluminar"] = {
182756,
287299,
292878,
294468,
294469,
294470,
417970,
417971,
431423,
},
["Dile a Roark que desaparezca"] = {
182757,
},
["Activador de área del mandrágora desenfrenada"] = {
182761,
},
["Escena: final de Gul'dan"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Fijación espantosa"] = {
182769,
},
["Marca de Roark: sabor a muelles"] = {
182771,
},
["Marca de Roark: sabor a rezón"] = {
182772,
},
["Armamento pesado"] = {
182773,
401772,
},
["Vanguardia de Wrynn"] = {
182775,
},
["Prototipo de Sentencia"] = {
182776,
},
["Perdiendo vapor"] = {
182777,
},
["Delirios"] = {
182778,
182780,
245050,
},
["Perder vapor"] = {
182779,
},
["Activador de área del beso de Elune"] = {
182781,
},
["Luz"] = {
182782,
218349,
218358,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
419658,
426766,
444346,
444419,
445876,
446053,
446065,
1265531,
1270211,
1284936,
1313973,
},
["Infernal drenado"] = {
182784,
},
["Cuerda de Roark"] = {
182785,
},
["Marca de Roark: usa el rezón"] = {
182786,
},
["Rugido primigenio"] = {
182789,
305894,
355417,
355418,
397096,
},
["Invocar a la víctima de Roark"] = {
182790,
},
["Crédito de Sentencia"] = {
182792,
182793,
182796,
},
["Salpicadura de espíritus"] = {
182794,
},
["Mutilación primigenia"] = {
182795,
},
["Teletransporte a Montaña"] = {
182799,
182800,
},
["Puerta abisal"] = {
182802,
},
["Crédito de interrupción"] = {
182803,
182804,
182805,
},
["_JKL Objeto de prueba en lanzamiento de hechizo"] = {
182810,
},
["Saborear espíritu"] = {
182811,
},
["Envejecer espíritu"] = {
182812,
},
["Veneno Sangrepiedra"] = {
182815,
},
["RESUE_182816"] = {
182816,
},
["Activador de área de Hoja de roble"] = {
182818,
},
["Haz de purificación de Hoja de roble"] = {
182821,
},
["Núcleo infernal transmutado"] = {
182825,
},
["Activador de rescate de Tayla"] = {
182827,
},
["Invocar Infernal"] = {
182831,
},
["Soltar huevo"] = {
182834,
1298273,
1298282,
1306390,
1306391,
1306392,
1312181,
1312195,
1316952,
},
["Descenso Sangrepiedra"] = {
182836,
},
["Extraer maná"] = {
182837,
},
["Géiser Sangrepiedra"] = {
182844,
182847,
},
["Invocar a Brimbil: Mantener invocación"] = {
182850,
},
["Invocar corruptor de sátiros"] = {
182851,
},
["Sirviente Infernal inestable"] = {
182852,
},
["Invocar castor"] = {
182858,
374884,
},
["Kill Credit: El viaje de Brimbil"] = {
182859,
},
["La ira de sangre"] = {
182860,
},
["Esencia vil cristalizada"] = {
182863,
182865,
},
["Follower: Oronok Torn-Heart"] = {
182864,
},
["Bendición de la Arboleda"] = {
182870,
},
["Carga Sangrepiedra"] = {
182871,
},
["Lanzar objetivo de bonificación"] = {
182873,
192414,
220051,
220065,
},
["Fuego apocalíptico selecciona"] = {
182879,
},
["Crédito de muerte del portal"] = {
182881,
},
["Invocar larvas infecciosas"] = {
182884,
182897,
183086,
183087,
},
["Golpecito"] = {
182885,
395021,
417930,
422595,
422668,
422669,
},
["Infusión de reliquia"] = {
182886,
},
["Larva apestada"] = {
182893,
},
["Mirada arcana"] = {
182894,
},
["Atravesar el vacío"] = {
182895,
182896,
},
["Persecución virulenta"] = {
182900,
182901,
182925,
},
["Launch Docks Bonus Objective - Alliance"] = {
182902,
},
["Escupir pesadilla"] = {
182906,
},
["Tratado sobre Conocimiento"] = {
182910,
},
["Deflagración nefaria"] = {
182911,
},
["Aniquiladora de Acero vil"] = {
182912,
},
["Alto Señor de la Mano de plata"] = {
182913,
},
["Efecto cosmético ilusorio"] = {
182919,
},
["Montar Vethir"] = {
182921,
209076,
215846,
},
["Diablillo engendro"] = {
182922,
},
["Engendro ilusorio"] = {
182923,
182927,
184413,
},
["Enciende el Mapa de la Alianza"] = {
182924,
},
["Guardabrazos de piedra Ley"] = {
182928,
182962,
182970,
},
["Guardarrenes de piedra Ley"] = {
182929,
182963,
182971,
},
["Espaldares de piedra Ley"] = {
182930,
182964,
182972,
},
["Grebas de piedra ley"] = {
182931,
182965,
191931,
},
["Yelmo de piedra ley"] = {
182932,
182966,
191929,
},
["Guanteletes de piedra ley"] = {
182933,
182967,
191930,
},
["Botas de piedra ley"] = {
182934,
182968,
191928,
},
["Coraza de piedra ley"] = {
182935,
182969,
182973,
},
["Test Glowing Eye"] = {
182936,
},
["Marcar atacante"] = {
182937,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Marcar atacante conejillo"] = {
182940,
},
["Invocar a Ariok 3"] = {
182942,
},
["Guardabrazos de acero demoníaco"] = {
182944,
182974,
182982,
235159,
},
["Guardarrenes de acero demoníaco"] = {
182945,
182975,
182983,
235160,
},
["Espaldares de acero demoníaco"] = {
182946,
182976,
182984,
235161,
},
["Grabas de acero demoníaco"] = {
182947,
182977,
182985,
},
["Yelmo de acero demoníaco"] = {
182948,
182978,
182986,
235163,
},
["Guanteletes de acero demoníaco"] = {
182949,
182979,
182987,
235164,
},
["Botas de acero demoníaco"] = {
182950,
182980,
182988,
235165,
},
["Coraza de acero demoníaco"] = {
182951,
182981,
182989,
235166,
},
["Duras lecciones"] = {
182952,
},
["Invocar Ilusión de sombra"] = {
182953,
183011,
183028,
183029,
183030,
183031,
183032,
183033,
183034,
183035,
183036,
183037,
183038,
183039,
183040,
183041,
183043,
183044,
183045,
183046,
183047,
183048,
183049,
183972,
},
["Desgarralmas"] = {
182954,
189247,
247957,
452436,
},
["_JKL Rojo Sombrío"] = {
182955,
},
["_JKL Azul Sombrío"] = {
182956,
},
["Tesoros de Stormheim"] = {
182957,
},
["Tesoros de Azsuna"] = {
182958,
},
["Disciplina estricta"] = {
182960,
},
["Prelanzar Montar en dragón"] = {
182961,
},
["Placas de piedra ley para pezuñas"] = {
182993,
182999,
233044,
},
["Activador de área de agarre del atacante"] = {
182995,
},
["Espada vil"] = {
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
},
["Encarcelamiento vil"] = {
183020,
226382,
},
["Eyectar alma"] = {
183022,
183023,
},
["Latigazo desgarrador"] = {
183025,
},
["Maldición de fragilidad"] = {
183026,
288104,
},
["Desatar furia de la tormenta"] = {
183042,
},
["Repulsión vil"] = {
183050,
184241,
},
["Captar debilidad"] = {
183052,
},
["Escena: Oronok y aliados dentro del refugio"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["Máquina voladora gnómica"] = {
183057,
},
["Dentellada del trueno"] = {
183058,
193338,
},
["Garra de magma"] = {
183059,
},
["Cancelar algo al final"] = {
183063,
},
["Llamado de la tempestad"] = {
183065,
191761,
},
["James Shadowy Test"] = {
183071,
},
["Daño de tempestad"] = {
183072,
},
["Activador de área de Llamado de la tempestad de conejillo"] = {
183073,
},
["Armaduras para magos"] = {
183079,
},
["Crédito de tempestad"] = {
183084,
},
["Sacerdote corrupto engendra cosmético"] = {
183085,
},
["Llamarada abrasadora"] = {
183089,
183090,
185502,
185503,
},
["Arcanum de fuerza"] = {
183098,
183099,
},
["Pateando diablillos"] = {
183105,
183106,
},
["Las propiedades de la piedra ley: Iniciar escena - Explosión"] = {
183107,
},
["Alatemible corrupto"] = {
183117,
},
["Corrupción de pesadilla"] = {
183119,
208931,
212886,
217427,
224942,
226451,
},
["Vigor de Augur"] = {
183120,
},
["Launch Docks Bonus Objective - Horde"] = {
183121,
},
["Llamada demoníaca"] = {
183122,
205145,
205146,
1276947,
},
["Inscribiendo tu nombre"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["Voltear"] = {
183136,
183137,
},
["Caída del titán"] = {
183143,
},
["Saliva apestada"] = {
183145,
183146,
183151,
183155,
184842,
},
["Usar forja"] = {
183149,
},
["Llamado de la arpía"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["Invocar Remanentes de Cindral"] = {
183154,
},
["Aparecer Guardia vil"] = {
183157,
},
["Rayo Sangrepiedra"] = {
183160,
188660,
},
["Drenar Filo abisal"] = {
183168,
183169,
},
["Aceite de Filo abisal"] = {
183170,
},
["_JKL Test Possess"] = {
183171,
},
["Botella abierta"] = {
183172,
},
["Brebaje de sangre de dragón"] = {
183180,
},
["Drinking Precast"] = {
183181,
210005,
215285,
},
["JKL - ABA - Swift Dodge <Passive>"] = {
183182,
},
["JKL - ABA - Swift Dodge <Effect>"] = {
183183,
},
["Cosmético - Autoexplosión del vacío"] = {
183185,
},
["Barril hacia la izquierda"] = {
183187,
},
["Barril hacia el medio"] = {
183188,
},
["Barril hacia la derecha"] = {
183189,
},
["Iluminar mapa de la Horda"] = {
183190,
},
["Teletransporte - Misión - Vehículo titán - Teletransporte al inicio"] = {
183193,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["Tajo descendente"] = {
183202,
},
["Pacto de agonía"] = {
183205,
},
["Golpe dañino"] = {
183209,
},
["Viaje en barril"] = {
183213,
},
["Embate de Fuego vil"] = {
183214,
},
["Establecer tipo de invasión de estado mundial"] = {
183215,
},
["Invocar portal de la Legión"] = {
183217,
183340,
},
["Mano de impedimento"] = {
183218,
},
["Engendrar Legión"] = {
183219,
230280,
},
["Explosión vrykul"] = {
183228,
},
["Destruir conducto vil"] = {
183229,
183230,
183231,
},
["Flagelo de las Sombras"] = {
183233,
},
["Baba de ámbar"] = {
183234,
183235,
183238,
},
["Cámara tutorial"] = {
183236,
183237,
183450,
183451,
},
["Impacto de agarre"] = {
183240,
},
["Luz inspiradora"] = {
183242,
183244,
183338,
184769,
},
["Prole liberada"] = {
183245,
},
["Ráfaga de plaga"] = {
183246,
183252,
236150,
327439,
},
["Tifón Aguablanca cosmético"] = {
183247,
},
["Torrente enfurecido"] = {
183249,
},
["Fiesteros Agro"] = {
183250,
183253,
},
["Atracción de llamas"] = {
183254,
183591,
190048,
190119,
},
["Efecto de prototipo de Consagración"] = {
183255,
},
["Escena: Sistema de diagnóstico aéreo"] = {
183258,
183259,
},
["Sentarse en el regazo"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["Inspiración divina"] = {
183262,
432964,
},
["Arma poderosa"] = {
183264,
},
["Señal de auxilio"] = {
183266,
183267,
470354,
},
["Mordida cáustica"] = {
183275,
},
["Escoria de piedra ley"] = {
183278,
184181,
184308,
},
["Barra de piedra ley"] = {
183279,
},
["Barra de piedra Ley candente"] = {
183280,
},
["Placa de puños de piedra ley"] = {
183281,
},
["Aullido feroz"] = {
183282,
286810,
290605,
471287,
473533,
},
["Guardadedos de piedra ley"] = {
183283,
},
["Latigazo de sombra"] = {
183288,
243509,
312908,
430717,
},
["Especialidad de Plomocorto"] = {
183289,
183293,
183299,
282359,
282360,
},
["Invocar a Tiza Forjabatalla"] = {
183294,
183295,
},
["Escena del Rey dios"] = {
183296,
183300,
183301,
},
["Invocar al hermano Sammuel"] = {
183297,
183298,
},
["Explosión de Plomocorto"] = {
183302,
282684,
},
["Herrando"] = {
183315,
},
["Colocando sensor"] = {
183320,
190825,
},
["Exigir justicia"] = {
183321,
183403,
},
["Lanzamiento súper vil"] = {
183322,
},
["Ejercer Dominancia"] = {
183331,
},
["Aura de Fuego de alma"] = {
183334,
},
["Escena de bolas de cañón"] = {
183341,
225502,
},
["Canal cosmético de la naturaleza"] = {
183343,
},
["Apuñalar alma"] = {
183347,
},
["Visual Colmillo Negro"] = {
183351,
},
["Salto rápido"] = {
183355,
1281788,
},
["Transformación de cadáver dinámico"] = {
183358,
183360,
},
["Conjunto de armadura de piedra ley"] = {
183359,
},
["Ofrenda vil"] = {
183361,
183362,
183371,
183372,
},
["Lanzamiento inverso de dejar de montar alatemible"] = {
183364,
},
["Choque triturador"] = {
183379,
},
["Trampa titánica"] = {
183381,
},
["Misión completada - Objetivo de bonificación de vehículo titánico"] = {
183384,
},
["Cuchillas destructoras"] = {
183390,
},
["Conocimiento tribal: Conversación"] = {
183392,
},
["Teletransporte: Dalaran"] = {
183398,
183402,
208625,
223352,
224317,
234445,
239570,
240913,
251162,
1262928,
},
["Forzar herrería"] = {
183400,
},
["Pesadilla viviente"] = {
183404,
210068,
221057,
313274,
1253461,
1253462,
1253488,
1253491,
1254168,
},
["Teletransporte: Capilla de la Esperanza de la Luz"] = {
183405,
},
["Invocar a Magus del Kirin Tor"] = {
183406,
},
["Protección Arcana"] = {
183409,
197868,
},
["Temblores viles"] = {
183410,
183412,
183413,
183414,
183419,
},
["Auras piadosas"] = {
183415,
210291,
},
["Bendición del amanecer"] = {
183416,
210372,
210380,
210383,
333122,
337747,
385127,
462807,
463422,
1241948,
1266116,
},
["Fijando objetivo de Veta vil"] = {
183420,
},
["¡Oye, Muirn!"] = {
183421,
},
["Reubicador personal B-2"] = {
183422,
},
["Vorágine estática"] = {
183423,
183424,
183427,
183434,
183453,
183469,
183478,
259997,
260006,
260007,
260013,
260014,
260020,
},
["Pesadilla desatada"] = {
183428,
211433,
211437,
306654,
312909,
313114,
},
["Tierra del gran jefe"] = {
183429,
200460,
},
["Bilis viscosa"] = {
183430,
183443,
183465,
411892,
411893,
},
["Súbete en el cohete"] = {
183431,
},
["Emerge Test"] = {
183437,
},
["Visual de señal de auxilio"] = {
183439,
},
["Obliterium"] = {
183440,
183441,
183442,
183484,
193027,
193028,
193029,
193030,
193031,
193032,
193033,
193034,
193035,
193036,
193037,
193038,
193039,
193040,
193041,
193042,
193043,
207520,
},
["Invocar Acechador vil"] = {
183444,
233317,
233318,
233319,
234247,
},
["Quemándose"] = {
183445,
183446,
},
["Velo de ilusión"] = {
183447,
},
["Piernas débiles"] = {
183456,
},
["Machaque poderoso"] = {
183457,
184424,
188147,
202328,
202339,
202340,
202343,
452545,
1215741,
},
["Mod de daño infligido -25%"] = {
183467,
},
["Finalizar vuelo"] = {
183471,
191803,
191804,
},
["Espada"] = {
183472,
246038,
},
["Rezo divino"] = {
183474,
},
["Casco de control mental"] = {
183481,
},
["Atrasado"] = {
183485,
},
["Al filo de la muerte"] = {
183486,
191056,
},
["Hora de aplastar"] = {
183494,
},
["Poder irritante"] = {
183497,
},
["Orbe de destrucción"] = {
183498,
183499,
188057,
188061,
205343,
205344,
205347,
205348,
205361,
221107,
225133,
229700,
},
["Convocar campesinos"] = {
183500,
},
["Tónico misterioso y burbujeante"] = {
183501,
183503,
183505,
},
["Quitar ataque de odio más cercano"] = {
183504,
},
["Infusión elemental"] = {
183508,
218295,
288315,
304727,
},
["Imbuir de energía vil: Hender"] = {
183509,
},
["Invocar Comandante guardia vil"] = {
183511,
},
["Disipándose"] = {
183513,
239806,
},
["Manipulación vil"] = {
183515,
},
["Imbuir de energía vil: Nova"] = {
183516,
},
["Proteger muerte de cristal"] = {
183518,
},
["Disparo de Fuego apocalíptico"] = {
183529,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Maza"] = {
183534,
},
["Lengua con púas"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["Teleport to Dest"] = {
183544,
321022,
},
["Atrayendo al Alafunesta alfa"] = {
183546,
},
["Llamada del gusano"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["Controlador de Sobrechispa"] = {
183557,
},
["Charco rancio"] = {
183560,
183566,
193605,
320335,
},
["Guanteletes de piedra ley hechos a mano"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Tormento atroz"] = {
183568,
335685,
338665,
},
["Invocar dragón de la tormenta - Taxi al Portero"] = {
183570,
},
["Fuego aterrador"] = {
183571,
},
["Destruye un cajón reforzado con hierro"] = {
183572,
184470,
},
["Blindaje infernoforjado"] = {
183574,
184322,
},
["Ofrenda de las Sombras"] = {
183575,
183577,
},
["Propósito oscuro"] = {
183582,
},
["Haz de vid"] = {
183587,
183588,
317760,
},
["Colisión devastadora"] = {
183605,
183606,
183618,
183619,
183620,
183628,
186369,
203777,
203778,
203780,
},
["Condenado"] = {
183610,
224234,
317491,
357543,
},
["Marcado por el Cazador Nocturno"] = {
183612,
192618,
},
["Ver Cazador Nocturno"] = {
183613,
},
["Pergamino rúnico"] = {
183614,
},
["Ira de eredar"] = {
183617,
183636,
},
["Maestro del ataque 9000"] = {
183621,
},
["Inferno almavil"] = {
183623,
183673,
},
["Llamas corruptas"] = {
183625,
408929,
408931,
408933,
419903,
470226,
1257542,
},
["Invocar dragón de tormenta - Taxi al portal"] = {
183627,
},
["Disco dentado"] = {
183633,
},
["Llevar pila de objetos"] = {
183635,
},
["Rearmar"] = {
183639,
184058,
184074,
256489,
256490,
256494,
256588,
256706,
},
["Notificación de Alma acechadora"] = {
183644,
},
["Resguardo de Sargeras"] = {
183650,
},
["Efectos de Imbuir energía vil"] = {
183659,
},
["Invocar al Cazador Nocturno"] = {
183664,
},
["Martillo de Llama vil"] = {
183665,
183671,
},
["Periódico de Cañón de Fuego infernal 1"] = {
183675,
},
["Vuela a la Costa Quebrada"] = {
183677,
183681,
184177,
193478,
195236,
195237,
197554,
197879,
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
},
["Crédito por muerte - Misión: tocando las puertas de Valhalla"] = {
183687,
},
["Invocar dragón 001 - Misión derrotar al guardián de la puerta"] = {
183688,
},
["Invocar - Ashildir - Misión derrotar a Barba Sangrienta"] = {
183689,
},
["Invocar dragón 002 - Misión derrotar al guardián de la puerta"] = {
183690,
},
["Fuerza del pantano"] = {
183693,
},
["Fruta misteriosa del pantano "] = {
183694,
},
["Marca de amenaza demoniaca"] = {
183696,
184649,
185446,
187816,
196225,
},
["1000 Threat to Current Target"] = {
183697,
},
["Rugido inspirador"] = {
183698,
217470,
},
["Embate en erupción"] = {
183707,
218684,
218686,
218687,
316517,
316518,
316520,
1306017,
1306049,
1306056,
},
["Invocar a Tirion"] = {
183717,
183738,
},
["Conjunto de huesos lenguavermis - Nivel 1"] = {
183718,
},
["Ataque definitivo 1"] = {
183724,
},
["Ataque definitivo 2"] = {
183725,
},
["Ataque definitivo 3"] = {
183726,
},
["Invocar a Jinete de grifos"] = {
183727,
},
["Corrupción demoníaca"] = {
183728,
183729,
184431,
189235,
189986,
},
["Luz del elegido"] = {
183730,
250384,
},
["Pisotear"] = {
183732,
193976,
222171,
222172,
222175,
227843,
235868,
235910,
252044,
252045,
253974,
253975,
253976,
257744,
257749,
257769,
257783,
257787,
262466,
262708,
263589,
263940,
264684,
272874,
275589,
275594,
278177,
280176,
284214,
289103,
289125,
289138,
297326,
299707,
303193,
305556,
305557,
306601,
306602,
334336,
337946,
337953,
339931,
341118,
369073,
369075,
369076,
369985,
370000,
370001,
370003,
370028,
370032,
370320,
374123,
374124,
374125,
374126,
376442,
396231,
408134,
418424,
452516,
452539,
453067,
453071,
453072,
454436,
463819,
463828,
463842,
473194,
},
["Portal del Cazador de manada"] = {
183733,
183735,
183739,
},
["Reflejos exactos"] = {
183734,
183885,
184268,
282046,
282047,
282049,
424198,
424208,
1264095,
},
["Disparar esqueleto"] = {
183736,
},
["La Legión perdida: Completado"] = {
183741,
},
["Salto de las Sombras"] = {
183742,
183758,
189187,
},
["Nube de polen"] = {
183744,
183747,
326703,
367180,
},
["Estrellas fugaces"] = {
183745,
202342,
202497,
211285,
211286,
1272339,
1282909,
1283436,
},
["Láser del espacio"] = {
183746,
},
["Atrapa a Rhodes"] = {
183750,
},
["Destruir fragmento vil"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Summon Cosmetic Ysera at Nightmare"] = {
183755,
},
["Protección contra el polen"] = {
183756,
},
["Brote vil"] = {
183759,
},
["Cubierta de mejora A"] = {
183761,
},
["Espina hosca"] = {
183764,
},
["Pasto lunar"] = {
183765,
},
["Trébol de caos"] = {
183766,
},
["Seta fatal"] = {
183767,
270152,
270153,
270156,
327552,
327995,
328000,
330513,
415560,
415561,
1221975,
1221980,
},
["Invocar demonio de invasión aleatorio (Pequeño)"] = {
183770,
},
["Invocar diablillo llama infernal"] = {
183771,
},
["Invocar familia 1 - Maestro"] = {
183772,
},
["Invocar familia 1 - Niño"] = {
183773,
},
["Insignia de Sombraluna profanada"] = {
183775,
},
["Family 1: Force Credit"] = {
183777,
},
["Furia interruptora"] = {
183782,
},
["Antimateria"] = {
183786,
183799,
364885,
364904,
1243700,
1243701,
1243702,
1243703,
1243704,
1250051,
},
["Soltar Caparazón de Llamas infernales"] = {
183792,
},
["Portando Caparazón de Llamas infernales"] = {
183793,
},
["Invocar capitán de guardia vil"] = {
183796,
},
["Pacto de las Sombras"] = {
183797,
202623,
207421,
249700,
},
["Invoca a Eredar"] = {
183798,
184418,
210085,
},
["Invocar familia 2 - Esposa"] = {
183807,
},
["Espíritu de la retribución"] = {
183809,
},
["Rugido acelerador"] = {
183814,
185221,
},
["Formación vil"] = {
183815,
},
["Destruir portal demoníaco"] = {
183816,
},
["Invocar a Penelope"] = {
183818,
186926,
},
["Family 3: Force Credit"] = {
183819,
},
["Fauce ardiente"] = {
183820,
210173,
},
["Aluvión Sagrado"] = {
183823,
183824,
183825,
184959,
184960,
185016,
},
["1 p. de daño"] = {
183826,
},
["Mano del Alto Señor"] = {
183827,
185269,
},
["Marca de la muerte"] = {
183828,
187622,
189003,
190120,
},
["Muerte de Tanque de asedio Fuego infernal"] = {
183829,
},
["Teletransporte de Acechador nefasto"] = {
183830,
186661,
},
["Golpes santificados"] = {
183831,
183832,
183833,
},
["Llamas de la Legión"] = {
183834,
213382,
225268,
225269,
225270,
},
["Senda del templario"] = {
183835,
},
["Abandonar misión"] = {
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
230896,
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
243649,
243650,
247210,
251199,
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
["Revisando"] = {
183838,
437024,
},
["Desaparición de portal"] = {
183842,
},
["Voz de los naaru"] = {
183844,
184756,
184757,
},
["La venganza de Alexandros"] = {
183845,
},
["Escudo de llama vil"] = {
183847,
183849,
214716,
214717,
217805,
217806,
},
["Sed aplacada"] = {
183848,
},
["Transición de hoja sanguinaria"] = {
183850,
},
["Invocar Taxi Ysera a Pesadilla"] = {
183851,
},
["Toxina volátil"] = {
183852,
},
["Detonación de Fuego vil"] = {
183853,
183856,
183860,
},
["Modificar nombre"] = {
183855,
},
["Vial de Sangre de demonio"] = {
183863,
},
["Estrago demoniaco"] = {
183865,
183908,
},
["Lazo demoníaco"] = {
183866,
183884,
183891,
183892,
},
["Máscara de calavera jocosa sobre la cabeza"] = {
183867,
},
["El objetivo de Jubei"] = {
183869,
183877,
},
["Poison Debuff Spam Test"] = {
183871,
},
["Curse  Debuff Spam Test"] = {
183873,
},
["Disease Debuff Spam Test"] = {
183874,
},
["Nightmare 01 Kill Credit"] = {
183875,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Latigazo abrasador"] = {
183881,
246444,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["Aullido de ira"] = {
183883,
},
["Vitalidad corrupta"] = {
183886,
},
["Mecazancudo de guerra sañoso"] = {
183889,
},
["Asuntos sangrientos"] = {
183893,
},
["Fuerza robada"] = {
183901,
},
["Maldición de letargo"] = {
183902,
351451,
351939,
351941,
420486,
},
["Velocidad robada"] = {
183904,
},
["Maldición de apatía"] = {
183905,
},
["Fervor robado"] = {
183907,
},
["Cadenas de tormento (NYI)"] = {
183909,
},
["Invocar al Rey sin nombre"] = {
183911,
},
["Aullido desgarrador"] = {
183917,
186919,
189612,
216843,
357123,
383953,
385479,
385636,
},
["¡Desafiando a los Colmillo Negro!"] = {
183918,
183973,
183975,
},
["Sello de la Estrella de la oscuridad"] = {
183924,
},
["Avance de grieta"] = {
183925,
},
["Semblante de tiranía"] = {
183926,
},
["Incensario malicioso"] = {
183927,
},
["Intuición repentina"] = {
183929,
},
["Vuelo de Anzu"] = {
183931,
},
["Pluma maldita de Anzu"] = {
183932,
},
["Their Numbers Are Legion: King Voras Dies 02 - TH Conversation"] = {
183937,
},
["Machaque infernal"] = {
183938,
192142,
192709,
245866,
251470,
},
["Cosmética de mochila"] = {
183939,
},
["Cosmético - Lanzamiento de lanza"] = {
183940,
},
["Arremetidas voraces"] = {
183941,
},
["Combustible limitado"] = {
183945,
250001,
},
["Rayo de luzoscura"] = {
183950,
},
["Mirada penetrante de Sethe"] = {
183951,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["7.0 Tesoro de artefacto - Efecto de interacción - Bueno - Haz"] = {
183954,
},
["Invocar infernal llamarada vil"] = {
183956,
184044,
},
["Druida herido - Credit Aura"] = {
183958,
},
["Vial de agualuna"] = {
183959,
},
["7.0 Tesoro artefacto - Invocar Acechador - Bueno"] = {
183966,
184026,
},
["Notificación de Canalizador de sombra"] = {
183971,
},
["Inmunidad vil"] = {
183974,
},
["TEMP - DEBUG - Creature Area Trigger Test"] = {
183976,
},
["Demon Invasion Vignette Marker Test"] = {
183980,
},
["Demon Invasion Vignette Marker Test (100 Yds)"] = {
183981,
},
["Engendrar vástago"] = {
183986,
},
["La ira ciega de la matriarca"] = {
183987,
},
["Consejo de Cristal de etapa 1"] = {
183988,
},
["Maestría: Iluminado"] = {
183997,
},
["Luz del mártir"] = {
183998,
196917,
219562,
447985,
447988,
447998,
448005,
},
["Presentando respetos"] = {
183999,
184000,
223415,
251373,
285525,
305185,
461042,
1243274,
},
["Colocar flores: Lanzamiento de IA"] = {
184002,
},
["Invocar esqueleto: Lanzamiento de IA"] = {
184004,
},
["Imágenes de desaparición"] = {
184008,
420053,
},
["Entrar a fase de combate de pesadilla"] = {
184011,
},
["Regateo vil"] = {
184017,
},
["Abandonar chequeo de combate"] = {
184019,
184020,
},
["Detonación temporizada"] = {
184022,
256137,
},
["Cosméticos del Espíritu estómago"] = {
184024,
},
["Explosión de pesadilla"] = {
184029,
187565,
203147,
203151,
203153,
209471,
210048,
213162,
214711,
277588,
},
["Desactivar bomba"] = {
184033,
470522,
470525,
470526,
470527,
470528,
470529,
},
["Furia protectora"] = {
184039,
},
["Activar Estómago"] = {
184040,
184041,
184042,
},
["Afiladísimo"] = {
184046,
184050,
316422,
1272138,
},
["Escupir corrupción"] = {
184049,
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["Invocar a Maxwell Neófitus"] = {
184052,
204822,
},
["Hacha"] = {
184055,
281075,
351314,
356904,
410526,
},
["Destruir tótem"] = {
184060,
211828,
},
["Tierra resonadora"] = {
184064,
270494,
270498,
275339,
308971,
309031,
309318,
318122,
375384,
408388,
411593,
412644,
448948,
448953,
459120,
459152,
},
["Rayo de corrupción"] = {
184065,
184072,
189598,
189599,
219807,
},
["Profecía de miedo"] = {
184066,
},
["Restringir fijación de objetivo"] = {
184068,
},
["Montar zarcillo"] = {
184070,
},
["Nova de fatalidad"] = {
184075,
},
["Machaque ardiente"] = {
184077,
198597,
204982,
},
["Lanzamiento de zarcillo"] = {
184078,
184079,
},
["Llamado de objeto interactivo"] = {
184080,
},
["Vuela a Dalaran"] = {
184082,
184083,
184084,
184213,
191715,
191718,
191720,
191723,
195171,
195270,
197572,
199693,
202105,
208341,
212060,
212065,
212073,
212077,
217082,
217083,
217088,
217089,
224109,
},
["Invocar a Tirion y a Neófitus"] = {
184085,
184086,
184087,
},
["Arco sangriento"] = {
184090,
},
["Rescate encantado"] = {
184093,
189904,
199813,
199815,
204414,
204421,
206639,
233128,
245475,
245478,
},
["Energía residual"] = {
184096,
184101,
186534,
298220,
393605,
393606,
},
["Merodeo primigenio"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Activador de área de rescate de aliado"] = {
184104,
},
["Salto primigenio"] = {
184105,
184109,
},
["Red eléctrica"] = {
184110,
184111,
},
["Raciones de campo de batalla"] = {
184112,
184115,
},
["Inyectores de nitroglicerina"] = {
184114,
},
["Regalo de los Man'ari"] = {
184124,
184125,
},
["Teletransportarse propio - Arboleda de Cenarius"] = {
184131,
},
["Seguidor: Ariok"] = {
184133,
},
["Crédito por muerte de las Fuerzasd de la Legión vía jugador"] = {
184151,
},
["Gronn de guerra insuflado"] = {
184163,
184192,
},
["Invocar a Glaciela"] = {
184169,
},
["Alma fragmentada"] = {
184170,
184186,
},
["Cañones gronn montados"] = {
184171,
},
["Imagen de alma"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["Destripar alma"] = {
184174,
189547,
},
["Arañazo primigenio"] = {
184175,
},
["Mordedura primigenia"] = {
184180,
},
["Barra de piedra ley dura"] = {
184182,
184309,
},
["Barra de piedra ley dura calentada"] = {
184183,
},
["Guardabrazos de piedra ley duros y mates"] = {
184184,
},
["Guardabrazos de piedra ley duros"] = {
184185,
},
["Refresco viscoso"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["Fuego lunar primigenio"] = {
184196,
},
["Barrera atormentada"] = {
184198,
186786,
189683,
},
["Misiles de corto alcance"] = {
184202,
},
["Invocar espíritu cosmético"] = {
184203,
184685,
},
["Fuego estelar primigenio"] = {
184204,
},
["Vendaval de llama vil"] = {
184206,
184209,
},
["Lluvia de estrellas primigenia"] = {
184207,
},
["Cosmético de Mano de las Sombras"] = {
184210,
},
["Chatarra caliente pequeña"] = {
184214,
},
["Chatarra caliente mediana"] = {
184215,
},
["Chatarra caliente grande"] = {
184216,
},
["Placas de chatarra para dedos"] = {
184217,
},
["Placas de chatarra para palmas"] = {
184218,
},
["Manopla de chatarra"] = {
184219,
},
["Placas de chatarra para puños"] = {
184220,
},
["Bandera neutral"] = {
184221,
},
["Libera a los cautivos del Atormentador"] = {
184224,
},
["Calor vil"] = {
184228,
184233,
217803,
217804,
240378,
240379,
251975,
},
["Notificación de Dominador Sargerei"] = {
184230,
},
["Vial sangriento"] = {
184231,
},
["Espada del caos"] = {
184236,
},
["¡Tiembla!"] = {
184238,
190739,
},
["Palabra de las sombras: Agonía"] = {
184239,
},
["Pala de herborista simple"] = {
184240,
},
["Cola para las Fauces de Nashal"] = {
184245,
228712,
},
["Locura aullante"] = {
184249,
},
["Cólera de Ysera"] = {
184253,
184254,
184255,
185887,
185893,
187586,
187587,
187588,
187589,
187599,
187600,
187601,
187602,
193185,
193186,
193189,
193205,
193206,
193207,
193208,
193487,
193488,
},
["Quemazón vil"] = {
184256,
186073,
217521,
217526,
217530,
218360,
222141,
224688,
},
["Pulverizador de sangre del Señor del foso"] = {
184257,
},
["Recargado"] = {
184258,
},
["Runa de protección"] = {
184260,
},
["Invocar al Lord caballero Sangrevalor"] = {
184261,
},
["Invocar a Mehlar Hojalba"] = {
184262,
},
["Caos forjado"] = {
184265,
186123,
186124,
},
["Desenfreno victorioso"] = {
184267,
},
["Activar Final"] = {
184269,
},
["Espejo ardiente"] = {
184270,
184271,
184272,
184273,
184274,
},
["Carga de llamarada vil"] = {
184277,
184283,
184295,
185049,
193658,
193659,
193660,
222035,
222036,
},
["Rayo de cadena"] = {
184284,
184286,
184287,
184288,
219071,
226422,
},
["Rompiendo atadura"] = {
184285,
},
["Condensador de almas"] = {
184291,
},
["Quemando"] = {
184296,
196223,
246460,
246462,
251029,
253011,
253012,
254388,
255790,
258303,
258304,
260032,
260048,
266963,
266964,
267053,
273297,
274265,
274593,
279759,
303867,
305528,
306785,
400829,
1233307,
1233354,
1233382,
1289372,
},
["Soy un mapa Goblin"] = {
184299,
},
["Aliento torturado"] = {
184302,
},
["Implosión de caos"] = {
184303,
184305,
184318,
184321,
},
["Ayuda de Ysera"] = {
184304,
},
["¡Rezón!"] = {
184307,
},
["Fragmentos de piedra ley"] = {
184310,
},
["Liberando a Maiev"] = {
184311,
},
["Trozos de escoria de piedra ley"] = {
184312,
},
["Lingotes de piedra ley duros"] = {
184313,
},
["Lingote de piedra ley duro y caliente"] = {
184314,
},
["Clavo de piedra ley duro"] = {
184315,
},
["Ojo muerto"] = {
184324,
},
["Invocar Visión de la muerte"] = {
184326,
184594,
},
["Descenso al delirio"] = {
184327,
296262,
302468,
304726,
304728,
304731,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["Plantando semilla del mundo"] = {
184332,
},
["Capture Point Kill Credit"] = {
184333,
},
["Barra de piedra ley al rojo vivo"] = {
184336,
},
["Placas de piedra ley para espinillas"] = {
184337,
},
["Talonera de piedra ley"] = {
184338,
},
["Guardapiés de piedra ley"] = {
184339,
},
["Placa de piedra ley para suela"] = {
184340,
},
["Visera de piedra ley"] = {
184341,
},
["Domo de piedra ley"] = {
184342,
},
["Placa de piedra ley para cuello"] = {
184343,
},
["Botas de piedra ley hechas a mano"] = {
184344,
},
["Yelmo de piedra ley hecho a mano"] = {
184345,
},
["Nightmare 02 Tracking Flag Complete"] = {
184349,
},
["Hacha aulladora"] = {
184350,
184369,
184370,
184379,
184392,
},
["Sangre mácula"] = {
184357,
255558,
255559,
255592,
260670,
1214373,
1241785,
1310013,
1310099,
1310102,
1310104,
},
["Regeneración iracunda"] = {
184364,
316474,
397410,
397411,
397412,
},
["Salto demoledor"] = {
184365,
184366,
185379,
185384,
185584,
188562,
},
["Espíritus cosméticos"] = {
184375,
184451,
},
["Pico de minería simple"] = {
184376,
},
["Consumir espíritu"] = {
184378,
422527,
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Embate interruptor"] = {
184381,
},
["Black Rook Hold Ghost Visual"] = {
184387,
},
["Fingir muerte permanente (área de efecto de 25 m, aturde, imposible de rastrear, inmune a PJ y PNJ)"] = {
184390,
},
["Puñalada sanguinaria"] = {
184399,
184411,
184415,
},
["Objetivo de bonificación: Hueso"] = {
184400,
},
["Guardabrazos de piedra ley grabados"] = {
184403,
},
["Guardabrazos cubiertos de azufre"] = {
184405,
},
["Guardabrazos con costra de azufre"] = {
184407,
},
["Guardabrazos de piedra ley magistral"] = {
184408,
},
["Coerción"] = {
184409,
348095,
348096,
},
["Semilla de peste"] = {
184416,
1233900,
},
["Explosión antiaérea"] = {
184420,
184427,
186304,
},
["Guerrero crispado: caja torácica"] = {
184423,
},
["Portando lanzas"] = {
184426,
},
["Canal cosmético Agua Makrura"] = {
184432,
},
["Lanzando red"] = {
184433,
382762,
},
["Limpiar cobertura"] = {
184434,
},
["Invocar misil"] = {
184435,
},
["Alma inestable"] = {
184437,
186634,
201521,
235117,
235125,
235133,
235138,
240170,
240209,
243275,
243276,
249912,
254062,
272248,
318893,
318894,
339639,
1249198,
1281512,
},
["Barra de acero demoníaco"] = {
184442,
},
["Titán de piedra"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["Cosmético de Haz de las Sombras"] = {
184445,
},
["Patear papel"] = {
184446,
},
["Pateando"] = {
184447,
1242533,
},
["Marca del nigromante"] = {
184449,
184450,
184676,
185065,
185066,
185074,
187183,
},
["Depósito de piedra ley"] = {
184454,
184456,
184457,
},
["Engendro de deflagración de trampa del tesoro"] = {
184462,
},
["Invocar - Orbe de almas"] = {
184466,
},
["Trama - Elemental de agua"] = {
184467,
},
["Haz titánico"] = {
184468,
184523,
},
["Espíritu reforzado"] = {
184469,
210544,
210549,
},
["Neblina del vacío"] = {
184471,
184472,
184473,
184475,
},
["Teletransporte Eredar"] = {
184474,
},
["Prototipo de daño de Retribución divina"] = {
184477,
},
["Cachorro abisal perdido"] = {
184481,
},
["Cachorro de cenizas"] = {
184482,
},
["Salto al suelo cosmético"] = {
184483,
},
["Veta de piedra ley"] = {
184484,
184485,
184486,
},
["Piedra ley viva"] = {
184488,
184489,
184490,
},
["Depósito de laja vil"] = {
184492,
184493,
184494,
},
["Veta de laja vil"] = {
184496,
184497,
184498,
},
["Laja vil viva"] = {
184500,
184501,
184502,
},
["Azufre infernal"] = {
184504,
184505,
191970,
},
["Sentar/Dormir/Bailar/Usar/Especial mascota"] = {
184506,
},
["Orbe de almas - Desaparición"] = {
184509,
},
["Soy un transporte de la Horda de Hierro"] = {
184512,
},
["Baile de mascota"] = {
184513,
},
["Uso de mascota"] = {
184514,
},
["Especial de mascota"] = {
184515,
},
["Crear - Activador de área (Orbe de almas)"] = {
184516,
},
["Tiempo de reutilización: Especial de criatura 1 (3 s)"] = {
184517,
},
["Invocar a Maiev"] = {
184518,
239995,
},
["El transporte explota"] = {
184522,
},
["Caída de meteorito"] = {
184524,
},
["Impacto de ráfaga mágica (Base / Compensación aumentada)"] = {
184536,
},
["Escudo vil"] = {
184538,
184949,
191170,
199103,
202311,
206638,
231831,
244909,
244910,
245218,
248623,
249131,
253277,
253278,
254364,
256055,
1217415,
1217989,
},
["Invocar al Espíritu de la Vieja bruja"] = {
184539,
184541,
},
["Hundimiento"] = {
184544,
234214,
306149,
},
["El Velo"] = {
184546,
},
["Limpieza del velo"] = {
184547,
},
["Canal de dríade de aguaoscura"] = {
184548,
},
["¡Que cunda el pánico!"] = {
184549,
},
["Restos profanados"] = {
184550,
},
["Égida profana"] = {
184552,
184554,
},
["Portal de pesadilla"] = {
184555,
204617,
208738,
312722,
},
["Erupción de espíritu"] = {
184559,
},
["Lanzamiento al revés de entrega de grifo esqueletal"] = {
184569,
},
["Lanzar misión de introducción Muelles"] = {
184570,
184577,
},
["Nova de asedio enorme"] = {
184571,
},
["Ilusión de Aktar"] = {
184572,
184581,
},
["Imbuir sombras"] = {
184573,
},
["Capa de magia aliviadora"] = {
184574,
},
["Cuchilla de justicia"] = {
184575,
283580,
294072,
327981,
357784,
357786,
363971,
404358,
},
["Girar piedra rúnica"] = {
184579,
},
["Cancelar aura cosmética"] = {
184580,
},
["Invocar piedra rúnica"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["Eye On the Prize: Summon Infernal Ball Bunny"] = {
184583,
},
["Piedra rúnica activada"] = {
184585,
},
["Toque de mortalidad"] = {
184586,
184587,
},
["Activar pilares inicio"] = {
184588,
},
["Despawn Runestone"] = {
184589,
184796,
184797,
},
["Fisura del alma"] = {
184591,
184606,
184611,
184619,
184628,
184631,
188288,
239001,
239004,
336806,
336807,
336809,
338599,
338601,
342328,
344864,
},
["Plantando"] = {
184593,
184604,
184605,
219448,
223210,
223213,
226504,
226505,
268950,
290794,
293884,
319376,
370892,
406701,
430927,
430930,
},
["Pistas de ubicación de Bombas de luz"] = {
184598,
},
["Explosión de Fuego infernal"] = {
184607,
184608,
184621,
},
["Despeja todas las auras"] = {
184609,
189878,
},
["Esclavizar mente"] = {
184614,
184615,
},
["Hechizo de logro de Gnoll Luna Negra"] = {
184616,
},
["Espíritus de fusión"] = {
184618,
},
["Detonación de Fuego infernal"] = {
184623,
},
["Bendición de los Reyes caídos"] = {
184624,
},
["Invocar Mano de Argus"] = {
184625,
184661,
184663,
184664,
184667,
184668,
184706,
184708,
184711,
184712,
184713,
184715,
186153,
186154,
186156,
186157,
186173,
186174,
186175,
186176,
},
["Luz deshonrada"] = {
184629,
},
["Calmar mascota"] = {
184634,
},
["Congelada"] = {
184641,
184799,
187776,
196314,
202037,
},
["Muerte de Ariok"] = {
184642,
},
["Val'sharah - Fall of the Awakened Scene - JSB"] = {
184643,
},
["Instigador demoníaco"] = {
184648,
},
["Ysera (Circling) - OnSpellHit Ping - twh"] = {
184650,
},
["Visión de pesadilla"] = {
184657,
184673,
184677,
184678,
203025,
},
["Barrera demoníaca"] = {
184658,
184660,
229900,
235139,
},
["Lanzamiento de explosión de agua cosmética (grande)"] = {
184659,
},
["Activador de área de desaparición"] = {
184666,
},
["Forma de ilusión"] = {
184669,
},
["Emisión de Sombra vil"] = {
184670,
},
["Infusión de Sombra vil"] = {
184671,
},
["Horror gemebundo"] = {
184679,
184680,
184681,
184683,
184684,
},
["Anillo de destrucción"] = {
184690,
184697,
185426,
},
["Glaciela Congelación"] = {
184691,
},
["Copiar nombre y apariencia"] = {
184694,
},
["Marca de muerte de jugador"] = {
184695,
184702,
},
["Apariencia de clon de jugador"] = {
184701,
1286563,
},
["Allari Demon Interrogation: Scythe Beam"] = {
184710,
},
["Canal del guardián de aguaoscura"] = {
184716,
},
["Especial"] = {
184717,
184718,
184719,
184786,
},
["Muerte de monstruo mítico"] = {
184722,
},
["Vial de purificación vil"] = {
184727,
},
["Barrica"] = {
184728,
184741,
184751,
184752,
186818,
186821,
},
["Cosmético de haz vil"] = {
184731,
187195,
218551,
},
["Cargar barril"] = {
184732,
184733,
},
["Tajo de Fuego infernal"] = {
184734,
},
["Piedra del firmamento"] = {
184735,
184737,
184738,
184758,
},
["Cosmético de mano vil"] = {
184736,
186150,
186151,
250923,
},
["Invocar guardián de portal"] = {
184739,
190402,
190403,
190404,
190405,
},
["Invocar Diablillo de portal"] = {
184742,
},
["Invocar Can de portal"] = {
184743,
},
["Pinned Wrathguard Invader: Permanent Feign Death w/ Salute in Freeze Frame"] = {
184744,
},
["El arte del acero demoníaco: Reproducir escena - Golpe triple"] = {
184749,
},
["Borde afilado"] = {
184759,
},
["Ojo muerto de Kilrogg"] = {
184762,
},
["Espíritu de oso (Invocación)"] = {
184765,
},
["¡Clóname! (Propio)"] = {
184766,
},
["Decreto del tirano"] = {
184767,
},
["Cosmético de Saltar al suelo"] = {
184768,
},
["Inmortalidad del tirano"] = {
184770,
},
["Vitalidad del Vindicador"] = {
184771,
},
["ForceCast - Creador de clones de demonios"] = {
184772,
},
["Into the Fray: Summon Archmage Khadgar"] = {
184775,
},
["Ysera (Circling) - OnSpawn Periodic Aura - twh"] = {
184776,
},
["Rejuvenecimiento de Ysera"] = {
184781,
},
["Temp - Cutscene"] = {
184782,
184790,
194132,
},
["Infestados y sobrecrecidos Kill Credit"] = {
184789,
},
["Escape de Ariok"] = {
184791,
184795,
},
["Agitar"] = {
184793,
184807,
184808,
184811,
184814,
184815,
184816,
255615,
299067,
299107,
391187,
391188,
391190,
},
["Activar pilares cancelar"] = {
184798,
},
["Invocar elemental defensor"] = {
184803,
},
["Seguidora: Lady Liadrin"] = {
184818,
},
["Seguidora: Aponi Crin Brillante"] = {
184819,
},
["Vulnerabilidad temeraria"] = {
184824,
},
["Seguidor: Vindicador Boros"] = {
184825,
},
["Cosmético de Fuente de almas"] = {
184829,
},
["Torch Flame Visual"] = {
184830,
},
["Incense Visual"] = {
184831,
},
["Irradiar"] = {
184832,
},
["Cinéreo"] = {
184833,
186015,
316820,
355559,
356198,
393785,
},
["Manos resplandecientes"] = {
184834,
335359,
},
["Reemplazo de anim flotante"] = {
184840,
},
["_JKL Prueba de errores - Nuevo hechizo + Visual"] = {
184841,
},
["Espada justa"] = {
184843,
251628,
},
["Espada santificada"] = {
184848,
184849,
184850,
},
["Tormenta de la venganza"] = {
184851,
184855,
},
["Radiactivo"] = {
184852,
184853,
184854,
},
["Conejo VFX - Cadena de espíritus"] = {
184856,
},
["Exposure - Shadow"] = {
184858,
},
["Enfermedad por radiación"] = {
184861,
184888,
184889,
304802,
304803,
469076,
},
["Canalización de runa"] = {
184862,
209164,
216329,
},
["Modificación de daño % Done +100% (todas las escuelas de magia)"] = {
184868,
},
["Almas retorcidas"] = {
184870,
184871,
},
["Calavera chillona"] = {
184872,
184873,
},
["Celeridad de gato salvaje"] = {
184877,
},
["Guardián inquebrantable"] = {
184878,
185321,
334993,
1225672,
},
["Conversación de Aktar"] = {
184882,
192524,
192525,
192527,
},
["7.0Tesoro artefacto - Altar - Plegaria"] = {
184883,
},
["Exposure - Fire"] = {
184884,
},
["Exposure - Nature"] = {
184885,
},
["Cosmético de aparición de estructura de la legión"] = {
184892,
},
["Espiral Profana"] = {
184897,
184968,
},
["Desintegración congelada"] = {
184898,
184982,
},
["Señor de las bestias"] = {
184900,
},
["Vista larga"] = {
184901,
},
["Arcanista salvaje"] = {
184903,
},
["Oleada de fuego"] = {
184904,
264099,
264282,
395557,
395558,
},
["Trizalanza"] = {
184905,
185058,
},
["Movimientos elusivos"] = {
184906,
},
["Sol furioso"] = {
184908,
},
["Luz Amplificadora"] = {
184909,
185100,
},
["Bendición del salvador"] = {
184910,
185101,
},
["Enfoque de venganza"] = {
184911,
185102,
},
["Disciplina de Naaru"] = {
184912,
185103,
},
["Fatiga mental"] = {
184915,
185104,
},
["Mutilador tóxico"] = {
184916,
},
["Espada eviscerante"] = {
184917,
},
["Marea baja"] = {
184921,
185201,
429045,
1242662,
},
["Epidemia"] = {
184922,
207317,
212739,
215969,
1237172,
},
["Enjambre de Gul'dan"] = {
184923,
},
["Oleada táctica"] = {
184925,
186604,
},
["Furia del Rabioso"] = {
184926,
185230,
},
["Chorro de corrupción"] = {
184928,
212850,
},
["Tormento encadenado"] = {
184931,
184942,
184943,
184964,
185005,
},
["Protección rúnica"] = {
184932,
454788,
},
["Percepción de muerte"] = {
184934,
469642,
},
["Controlar siervo terrenal"] = {
184935,
},
["Invocar magas del Kirin Tor"] = {
184950,
},
["Invocar Caballeros de Ventormenta"] = {
184951,
},
["7.0Tesoro artefacto - Altar - Charco de plegaria"] = {
184953,
},
["7.0Tesoro artefacto - Altar - Maestro de plegaria"] = {
184961,
},
["7.0Tesoro artefacto - Altar - Relámpago de plegaria"] = {
184962,
},
["Marca del Rastreador"] = {
184969,
},
["Recuperar hacha"] = {
184970,
},
["Orbe del caos"] = {
184972,
184974,
185001,
185024,
185028,
195050,
195052,
},
["Engendro acechador vil"] = {
184973,
},
["Luz de Nethaera periódica"] = {
184977,
},
["Luz de Nethaera"] = {
184978,
},
["Engendro Guardia de cólera"] = {
184981,
},
["Cadena superior derecha"] = {
184988,
264563,
},
["Cadena superior izquierda"] = {
184992,
264564,
},
["Cadena inferior derecha"] = {
184993,
264565,
},
["Romper espíritu"] = {
184994,
185006,
305366,
305368,
305369,
1270278,
},
["Cadena inferior izquierda"] = {
184995,
264566,
},
["Detección de sanación"] = {
184998,
},
["Cañón de Fuego infernal"] = {
185007,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["Pose de sacrificio"] = {
185010,
},
["Catapulta A"] = {
185012,
},
["Caos concentrado"] = {
185014,
328438,
},
["Advertencia"] = {
185015,
235767,
265750,
288906,
288907,
289944,
289945,
305413,
306541,
306585,
313270,
326155,
332966,
333238,
337377,
370437,
370580,
371319,
371321,
402708,
1214676,
1238836,
1257667,
},
["Erupción volátil"] = {
185429,
286907,
307582,
307583,
307587,
307593,
308178,
314583,
314584,
331026,
453044,
453046,
453057,
453066,
455156,
460036,
462251,
462252,
462253,
462254,
462255,
464989,
465941,
474007,
1261067,
1261069,
1261070,
1277946,
1316812,
},
["7.0 Tesoro de artefacto - DK/Paladín detectado"] = {
185018,
},
["¡Llamamiento a las armas!"] = {
185020,
185021,
185023,
185025,
},
["Catapulta B"] = {
185022,
},
["Visual de la Mano de Tyr"] = {
185029,
185031,
},
["Invocando"] = {
185030,
199966,
199967,
199971,
208042,
208058,
212241,
212424,
212434,
292733,
295482,
295486,
295487,
295488,
329659,
350572,
1250163,
},
["Vidente de runas confrontado"] = {
185032,
},
["Teletransporte a Helheim"] = {
185033,
185037,
},
["Ronda de Fuego infernal"] = {
185042,
185044,
185067,
},
["A Favor for Mr. Shackle: Summon Seska Seafang"] = {
185045,
},
["Comenzar evento"] = {
185051,
241025,
},
["Kodo de guerra sañoso"] = {
185052,
},
["A Favor for Mr. Shackle: Summon Cleave Thunderhill"] = {
185054,
},
["Campana pesadilla"] = {
185055,
},
["A Favor for Mr. Shackle: Summon Gentle Rosh"] = {
185056,
},
["Deterioro"] = {
185057,
},
["Invocar espíritu guerrero"] = {
185060,
253532,
},
["Romper lanza"] = {
185061,
398998,
},
["Invocar espíritu místico"] = {
185063,
},
["Invocar espíritu de jinete de dragones"] = {
185064,
},
["Crematoria purificada"] = {
185068,
198754,
199685,
},
["Enredaderas de Cardohoja"] = {
185069,
},
["Invocar Crematoria"] = {
185070,
185078,
},
["Liberar alalunar"] = {
185071,
225082,
234146,
},
["A Favor for Mr. Shackle: Summon Grace the Green"] = {
185073,
},
["Invocar alalunar liberado"] = {
185076,
},
["Invocar Ilusión de furiarena"] = {
185079,
185081,
185082,
185084,
185085,
},
["Resolución infinita"] = {
185086,
},
["Bendición del vigía anciano"] = {
185088,
},
["Presencia inspiradora"] = {
185089,
185090,
192944,
320973,
320980,
327808,
327812,
335034,
343502,
382310,
1264923,
},
["Puñetazo inesperado"] = {
185096,
277375,
},
["Antorcha encendida"] = {
185109,
277541,
280588,
280590,
280591,
289578,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Marcar Invasores de la Legión"] = {
185111,
},
["Montar Crinocturna"] = {
185112,
},
["Lanzar zarzas"] = {
185113,
186638,
},
["Tajo de Hoja mácula"] = {
185119,
212950,
212951,
},
["Invocación - Colborn el Indigno 001"] = {
185120,
},
["Invocar guardias reales gilneanas"] = {
185122,
},
["Aberrante"] = {
185124,
},
["Invocar reparadores gnomeregan"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["Llevar paño"] = {
185132,
},
["Cosmético de Haz sagrado"] = {
185133,
},
["Frenesí rúnico"] = {
185151,
},
["Ataduras de llamas"] = {
185152,
},
["Quemazón"] = {
185156,
185157,
},
["Extender Vida"] = {
185158,
185208,
},
["Invocar sable pesadilla"] = {
185161,
},
["Maestría: Presencia demoniaca"] = {
185164,
},
["Sea Dog Visual"] = {
185166,
},
["7.0 Val'sharah - BO: Faerie Pond - Monster - Sprite - twh"] = {
185174,
},
["Sanado completamente"] = {
185176,
},
["Golpe de hacha"] = {
185177,
461882,
},
["Forzar lanzamiento - Drenar alma"] = {
185179,
},
["Torreta de hierro"] = {
185184,
},
["Transformación del Señor de fatalidad"] = {
185192,
185193,
185194,
185196,
185198,
},
["Gossip Interact"] = {
185195,
209897,
245551,
},
["Afinidad bestial"] = {
185202,
},
["Leyfall: Play Scene - Dragon Lifts Big Crystal"] = {
185203,
},
["Activación de bestia temible"] = {
185204,
},
["Sanación de piedad"] = {
185207,
},
["Forzar lanzamiento - Arrodillarse ante Helira"] = {
185211,
},
["Crear Hombro"] = {
185215,
187905,
187917,
187925,
187933,
189834,
},
["Actualización de fase medida - 7 Segundos"] = {
185225,
},
["Radiancia de Anzu"] = {
185239,
},
["Engendro de Resonancia fantasmal"] = {
185243,
},
["Activador general 1 al objetivo"] = {
185246,
},
["Drunk Sea Dog Visual"] = {
185247,
},
["Invocar Resonancia fantasmal"] = {
185251,
},
["Scene: Oronok Destroys Wall - Yrel"] = {
185253,
},
["Scene: Oronok Destroys Wall - Drek'thar"] = {
185254,
},
["Visual de Potenciar Aguja"] = {
185256,
185257,
186633,
},
["Item - Monk T18 Mistweaver 4P Bonus"] = {
185258,
},
["Grommash"] = {
185263,
185578,
190734,
},
["Invocar Crinocturna - 2"] = {
185264,
},
["¡Por la Alianza!"] = {
185265,
279533,
289062,
425720,
460680,
},
["Invocar Crinocturna - 3"] = {
185266,
},
["Aura de vehículo"] = {
185270,
257384,
},
["Conversación de Arganoth al 25%"] = {
185271,
},
["Canalización de la Tierra nivel 2"] = {
185272,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Tormenta caótica"] = {
185277,
185278,
185279,
},
["Mancha de combustible"] = {
185283,
},
["Resucitar a Elindya"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["Extraer espíritu"] = {
185287,
185722,
},
["7.0 - Deflagración de alma"] = {
185289,
},
["Marcador de camino vertical"] = {
185290,
},
["Marcador de camino horizontal"] = {
185292,
},
["Item - Druid T18 Restoration 2P Bonus"] = {
185294,
},
["Engendro infernal v2"] = {
185302,
185303,
185309,
185310,
205266,
205267,
227657,
},
["Invocar a sátiro Demonio Oscuro"] = {
185305,
},
["Invocar guardia de Ashildir   001 - Misión derrotar a Barba Sangrienta"] = {
185308,
},
["Vial carmesí"] = {
185311,
212198,
224557,
248774,
283672,
354494,
1293149,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["Cadena vil"] = {
185322,
202825,
202826,
214625,
216819,
216821,
230875,
},
["Golpe engañoso"] = {
185325,
199232,
199235,
199250,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Establecer salud 1 y estado muerto"] = {
185333,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["Establecer salud al 50% y estado muerto"] = {
185341,
},
["Invocar Mariscal del cielo Petratrenza"] = {
185342,
},
["Contestación sombría"] = {
185343,
185345,
185348,
185349,
},
["Potenciado recientemente"] = {
185344,
},
["Doug Test - Phase Shift Spell"] = {
185346,
},
["Scene: Oronok and Allies Inside Refuge - Shamans"] = {
185351,
},
["Aura - Shards Gathered"] = {
185352,
},
["Embrujado"] = {
185354,
262278,
264840,
272229,
292111,
292115,
292116,
1255268,
},
["Rayo de cuerda"] = {
185355,
185356,
220958,
226884,
228846,
},
["Disparo arcano"] = {
185358,
255644,
295320,
400069,
459844,
},
["En el Abrasacielos"] = {
185359,
},
["Activador de área de osezno fauceniza tembloroso"] = {
185363,
},
["Poderío del templario"] = {
185368,
},
["Marea de Sombras"] = {
185376,
185377,
185382,
185383,
185386,
},
["Aventurero de la Luna Negra"] = {
185381,
185387,
185391,
},
["Señuelo de las Sombras"] = {
185385,
201885,
201892,
},
["Furia ensangrentada"] = {
185388,
},
["Pisotón de trituradora"] = {
185389,
185395,
257767,
257768,
},
["Negrura tintórea"] = {
185394,
},
["Contador de imágenes"] = {
185396,
186956,
},
["Item - Druid T18 Restoration 4P Bonus"] = {
185397,
},
["Item - Monk T18 Brewmaster 2P Bonus"] = {
185398,
},
["Item - Monk T18 Brewmaster 4P Bonus"] = {
185399,
},
["Copia visual de arma artefacto"] = {
185402,
},
["Veneno Sangrepiedra oculto"] = {
185403,
},
["Vendaval de Tormenta Vil"] = {
185405,
185406,
185407,
185408,
185410,
},
["Recompensa de viñeta - osezno fauceniza tembloroso"] = {
185412,
},
["Canalización Sagrada nivel 2"] = {
185414,
190933,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["TEST LOL"] = {
185423,
},
["Golpesombra"] = {
185438,
245623,
312845,
313928,
345121,
429003,
429006,
429008,
1269336,
1269676,
},
["Permitir misión de osezno tembloroso"] = {
185439,
},
["Amenaza a invasores de la Legión"] = {
185441,
},
["Impacto nitroeléctrico"] = {
185443,
185572,
185573,
},
["Hacer trizas"] = {
185450,
185451,
},
["Teletransporte al fondo"] = {
185453,
187745,
},
["Teletransporte al punto medio"] = {
185454,
187744,
},
["Cadenas de desesperación"] = {
185456,
},
["Invocación de brujo"] = {
185463,
},
["Jarabe de Supremacía"] = {
185464,
},
["Reutilización de MRN"] = {
185466,
},
["Tintura de Supremacía"] = {
185470,
},
["Jarabe de Flexibilidad"] = {
185471,
},
["Tintura de Flexibilidad"] = {
185472,
},
["Jarabe de Desvío"] = {
185474,
},
["Tintura de Desvío"] = {
185475,
},
["Tintura de Destreza"] = {
185476,
},
["Jarabe de Destreza"] = {
185477,
},
["Jarabe de Defensa"] = {
185478,
},
["Tintura de Defensa"] = {
185479,
},
["Jarabe de Divergencia"] = {
185480,
},
["Tintura de Divergencia"] = {
185481,
},
["Jarabe de Prontitud"] = {
185482,
},
["Tintura de Prontitud"] = {
185483,
},
["Jarabe de Precisión"] = {
185484,
},
["Tintura de Precisión"] = {
185485,
},
["Custom 01 Loop"] = {
185486,
},
["Custom 02 Loop"] = {
185487,
},
["Custom 03 Loop"] = {
185488,
},
["Tónico sanador Luna Negra"] = {
185490,
},
["Poción de sanación de Gladiador"] = {
185491,
},
["Trampa de minería: depósito de piedra ley"] = {
185496,
},
["Embate Ígneo"] = {
185500,
185501,
},
["Pesadilla envolvente"] = {
185504,
},
["Invocar a Rethu A"] = {
185505,
},
["Crear fortaleza: artefacto"] = {
185506,
192190,
192191,
309389,
309390,
393759,
462901,
},
["NPC  Aggro Area Trigger Large"] = {
185507,
},
["Vínculos oscuros"] = {
185510,
307914,
},
["Fuego vil pequeño"] = {
185511,
},
["Fuego vil mediano"] = {
185514,
},
["Detector de vehículo de Cadenas de desesperación"] = {
185516,
},
["Aura de objetivo A de Cadenas de desesperación"] = {
185517,
185526,
185527,
185537,
},
["Llamarada vil caótica"] = {
185518,
186082,
},
["Glóbulo ígneo"] = {
185519,
},
["Glóbulo hediondo"] = {
185521,
},
["Trampa de minería: veta de piedra ley"] = {
185528,
},
["Trampa de minería - Piedra ley viviente"] = {
185529,
},
["Invocar a Rethu B"] = {
185530,
},
["Invocar a Rethu C"] = {
185531,
},
["Cancelar Misión - Máquinas de guerra"] = {
185532,
},
["Obtener energía"] = {
185538,
193245,
197394,
200086,
201444,
223304,
},
["Ruptura rápida"] = {
185539,
197952,
},
["Suplente y Bar"] = {
185540,
},
["Presencia impresionante"] = {
185541,
185544,
185610,
},
["Item - Monk T18 Windwalker 2P Bonus"] = {
185542,
},
["Item - Monk T18 Windwalker 4P Bonus"] = {
185543,
},
["Item - Paladin T18 Holy 2P Bonus"] = {
185545,
},
["Aura de objetivo B de Cadenas de desesperación"] = {
185546,
185547,
185548,
185549,
},
["Aura de objetivo C de Cadenas de desesperación"] = {
185550,
185551,
185552,
185553,
},
["Frenesí ensangrentado"] = {
185554,
265633,
},
["Pico desgarrador"] = {
185557,
},
["Flagelo poderoso"] = {
185559,
326997,
},
["Antydas Nightcaller Interaction Tracking"] = {
185560,
},
["Salvación inmortal"] = {
185563,
185577,
},
["Dar iniciador nitroeléctrico"] = {
185564,
},
["Cuchillo envenenado"] = {
185565,
291355,
},
["Conversación A"] = {
185566,
},
["Conversación B"] = {
185567,
},
["Conversación C"] = {
185568,
},
["Conversación D"] = {
185569,
},
["Conversación E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Tributo del Guía"] = {
185576,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["Despausar"] = {
185583,
},
["Dar una paliza"] = {
185586,
},
["Rosquilla de la Luna Negra de ayer"] = {
185587,
},
["Aporreado"] = {
185588,
330290,
372365,
},
["Cangrejo caparazón fantasmal"] = {
185591,
},
["Visión de destrucción del portal"] = {
185595,
},
["Cañones de Fuego infernal"] = {
185596,
185597,
200461,
200463,
224955,
224957,
224959,
},
["Erupción violenta"] = {
185598,
185599,
185600,
185602,
185608,
185612,
185617,
219913,
405375,
405383,
407507,
407775,
408992,
409004,
},
["Blorp"] = {
185601,
},
["Construir destructor"] = {
185603,
189658,
},
["Disparo entorpecedor"] = {
185605,
},
["Bomba de sentina"] = {
185606,
},
["Teletransporte: Restos del Abrasacielos"] = {
185613,
},
["Cierre de Alianza de Fauces de Nashal"] = {
185614,
},
["Teletransporte: Restos de la flota renegada"] = {
185615,
},
["Cierre de la Horda de Fauces de Nashal"] = {
185616,
},
["Muerte a Valhallas"] = {
185620,
185622,
},
["Mejora de la Horda"] = {
185621,
228742,
},
["Mejora de la Alianza"] = {
185623,
228741,
228836,
},
["Disipar Cadenas de desesperación"] = {
185624,
185629,
},
["Muerte falsa de guerrero"] = {
185627,
},
["Bombas de Malwick"] = {
185628,
186126,
},
["Esperanza perdida"] = {
185630,
344971,
344973,
344975,
365904,
},
["Vacío creciente"] = {
185635,
},
["Golpe de empuñadura de lanza "] = {
185641,
},
["Alas de la Libertad"] = {
185647,
239737,
239738,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["Ignorar ataque"] = {
185654,
},
["Conductor de Alas de la Libertad"] = {
185655,
},
["Aniquilación de Sombra vil"] = {
185656,
},
["Escena: Val'kyr rescata al jugador"] = {
185673,
185674,
},
["Item - Paladin T18 Protection 2P Bonus"] = {
185675,
},
["Indulto del Vengador"] = {
185676,
},
["Item - Paladin T18 Protection 4P Bonus"] = {
185677,
},
["Golpe de barrido"] = {
185684,
221354,
221356,
313332,
317943,
345232,
352674,
},
["Picotazo furioso"] = {
185685,
188894,
},
["Error de hardware"] = {
185688,
},
["Transformación P4"] = {
185690,
190401,
},
["Imbuir brazo"] = {
185691,
},
["Gran cohete rojo"] = {
185696,
185697,
270276,
270277,
270278,
270279,
270281,
270282,
},
["Corte sangriento"] = {
185698,
},
["Filete de hierba de limón"] = {
185703,
185704,
},
["Elegante festín de la Luna Negra"] = {
185705,
185706,
185707,
347524,
},
["Festín de pescado dulce"] = {
185708,
185709,
185710,
347184,
},
["Flauta del navegante"] = {
185712,
},
["Llenar de energía vil"] = {
185713,
},
["Garfas desgarradoras"] = {
185715,
186319,
259836,
286313,
311811,
1257780,
1257781,
1257782,
1265819,
1270822,
},
["¡Más potencia!"] = {
185717,
},
["Tesoros de Val'sharah"] = {
185719,
},
["Cargar v2"] = {
185720,
},
["Explosión vil muy grande"] = {
185725,
},
["Impulso"] = {
185729,
185741,
198108,
201362,
375541,
1224693,
1256702,
1256703,
1290695,
1290696,
},
["Dispositivo de transporte improvisado"] = {
185730,
185731,
},
["Dando la señal a los bombarderos"] = {
185740,
185745,
185756,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["Fijar Haz vil"] = {
185747,
},
["Invocar a Skald"] = {
185749,
},
["Agregar tanque Protección de explotación"] = {
185753,
185754,
},
["Estornudo arcano"] = {
185755,
},
["Machaque de maná"] = {
185761,
},
["Disparo de pistola"] = {
185763,
207820,
214779,
223933,
240073,
255966,
267241,
267452,
268229,
274253,
275000,
285167,
294934,
450550,
472566,
473199,
1257324,
},
["Maná imbuido"] = {
185765,
},
["Trampa de minería: depósito de laja vil"] = {
185768,
},
["Trampa de minería: veta de laja vil"] = {
185769,
},
["Trampa de minería - Laja vil viva"] = {
185770,
},
["Invocar a Rin'thissa"] = {
185772,
},
["Invocar a Lyrelle"] = {
185774,
},
["Invocar a Ondri"] = {
185775,
},
["Create Shipment - Shipyard - Destroyer"] = {
185781,
189246,
},
["Puñetazo llameante"] = {
185782,
},
["Barrera de runas viles"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["Usar aura de pie"] = {
185787,
},
["Llamada salvaje"] = {
185789,
185791,
},
["Item - Warrior T18 Protection 2P Bonus"] = {
185796,
},
["Item - Warrior T18 Protection 4P Bonus"] = {
185797,
},
["Item - Warrior T18 Fury 2P Bonus"] = {
185798,
},
["Item - Warrior T18 Fury 4P Bonus"] = {
185799,
},
["Item - Warrior T18 Arms 2P Bonus"] = {
185800,
},
["Nova fantasmal"] = {
185803,
187991,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Fase estomacal"] = {
185807,
},
["Item - Druid T18 Feral 4P Bonus"] = {
185811,
},
["Item - Druid T18 Guardian 2P Bonus"] = {
185813,
},
["Item - Druid T18 Guardian 4P Bonus"] = {
185814,
},
["Comilona abundante"] = {
185815,
185833,
185834,
185837,
},
["Embate ígneo"] = {
185819,
185823,
227097,
},
["Explosión masiva potenciada"] = {
185821,
185826,
185830,
191581,
},
["Inmolado"] = {
185822,
202662,
},
["Arco abrasador"] = {
185827,
},
["Scorching"] = {
185829,
},
["Estocada de guja potenciada"] = {
185831,
185847,
},
["Construir submarino"] = {
185842,
189660,
},
["Armadura de la marea"] = {
185843,
},
["Create Shipment - Shipyard - Submarine"] = {
185844,
189226,
},
["Transformar: Venado de Malfurion"] = {
185846,
},
["Machaque de ola"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
},
["Bomba de pesadilla"] = {
185854,
194450,
194456,
},
["Derribo explosivo"] = {
185859,
381991,
387654,
},
["Explosión de ciudadela demoniaca"] = {
185860,
188746,
},
["Crédito de entrar a Corona de Hielo"] = {
185861,
},
["Hambre de maná"] = {
185862,
185863,
185864,
},
["Sed de maná"] = {
185868,
},
["Teletransporte al Trono"] = {
185869,
},
["Rugido desgarrador"] = {
185870,
346807,
355256,
1307109,
},
["Item - Shaman T18 Enhancement 2P Bonus"] = {
185871,
},
["Item - Shaman T18 Enhancement 4P Bonus"] = {
185872,
},
["Item - Shaman T18 Restoration 2P Bonus"] = {
185873,
},
["Item - Shaman T18 Restoration 4P Bonus"] = {
185874,
},
["Item - Shaman T18 Elemental 2P Bonus"] = {
185880,
},
["Item - Shaman T18 Elemental 4P Bonus"] = {
185881,
},
["Item - Warlock T18 Affliction 2P Bonus"] = {
185882,
},
["Item - Warlock T18 Affliction 4P Bonus"] = {
185883,
},
["Item - Warlock T18 Demonology 2P Bonus"] = {
185884,
},
["Orden de Sanguino"] = {
185898,
185899,
},
["Maldición reductora"] = {
185900,
},
["Inutilizando"] = {
185904,
201919,
203297,
206722,
},
["Estatua del mundo incinerado"] = {
185906,
},
["Misión completada"] = {
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
197896,
198172,
200877,
200968,
201168,
201170,
201281,
202733,
203855,
204099,
204101,
204549,
204553,
206864,
221245,
221253,
221255,
221262,
221265,
232623,
247289,
261514,
295484,
302646,
320815,
321033,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
},
["Demencia 1"] = {
185908,
},
["Demencia 2"] = {
185909,
},
["Demencia 3"] = {
185910,
},
["Demencia 4"] = {
185911,
},
["Astillero de la fortaleza"] = {
185915,
186007,
},
["Brazales de filoseda"] = {
185918,
185934,
185942,
},
["Cincha de filoseda"] = {
185919,
185935,
185943,
},
["Hombreras de filoseda"] = {
185920,
185936,
185944,
},
["Bombachos de filoseda"] = {
185921,
185937,
186020,
208353,
},
["Capucha de filoseda"] = {
185922,
185938,
186023,
208351,
},
["Guantes de filoseda"] = {
185923,
185939,
186022,
208350,
},
["Zapatillas de filoseda"] = {
185924,
185940,
186021,
208352,
},
["Toga de filoseda"] = {
185925,
185941,
185945,
},
["Brazales de filoseda imbuidos"] = {
185926,
185946,
185954,
186029,
},
["Cincha de filoseda imbuida"] = {
185927,
185947,
185955,
186031,
},
["Hombreras de filoseda imbuidas"] = {
185928,
185948,
185956,
186032,
},
["Bombachos de filoseda imbuidos"] = {
185929,
185949,
185957,
186033,
186611,
},
["Caperuza de filoseda imbuida"] = {
185930,
185950,
185958,
186034,
},
["Guantes de filoseda imbuidos"] = {
185931,
185951,
185959,
186035,
186603,
},
["Zapatillas de filoseda imbuidas"] = {
185932,
185952,
185960,
186036,
},
["Toga de filoseda imbuida"] = {
185933,
185953,
185961,
186037,
186623,
},
["Filoseda imbuida"] = {
185962,
},
["Item - Warlock T18 Demonology 4P Bonus"] = {
185964,
},
["Item - Warlock T18 Destruction 2P Bonus"] = {
185965,
},
["Item - Warlock T18 Destruction 4P Bonus"] = {
185967,
},
["Flecha de luz"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["Cadenas de sumisión"] = {
185970,
185972,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["Orbe relampagueante de la defensa titánica"] = {
185974,
},
["Vulnerabilidad de Bomba de Fuego"] = {
185978,
},
["Égida de pesadilla"] = {
185981,
},
["Entereza de Sanguino"] = {
185982,
449701,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["Temblores cavernosos"] = {
185985,
185986,
},
["Golpe de ruptura"] = {
185990,
185992,
235927,
235956,
238627,
},
["Delirio fantasmal"] = {
185993,
},
["Conversación de los muelles (Horda)"] = {
185994,
},
["Arco bendito"] = {
185998,
},
["Black Rook Micro Boss Fight Conversation 01"] = {
186003,
},
["Digest Screen Effect"] = {
186004,
},
["Flechas de fuego"] = {
186006,
186008,
186012,
},
["Expurgar debilidades"] = {
186009,
},
["Descartar bengala volátil"] = {
186010,
},
["Conversación de los muelles (Aliado)"] = {
186011,
},
["Caos repentino"] = {
186013,
},
["Introducción al tejido de filoseda"] = {
186017,
},
["Filoseda para principiantes"] = {
186018,
},
["Filoseda para intermedios"] = {
186019,
186351,
},
["Filoseda para avanzados"] = {
186025,
},
["Introducción a la filoseda imbuida"] = {
186028,
186587,
},
["Grito de intro de Arganoth"] = {
186030,
},
["Filoseda imbuida avanzada"] = {
186038,
},
["Puerta de Corona de Hielo"] = {
186039,
191275,
},
["Encounter Botanist TRACKING AURA"] = {
186043,
},
["Chakram solar"] = {
186044,
186045,
186046,
309059,
309060,
401140,
},
["Advertencia de flecha de plaga"] = {
186047,
},
["Activador de área de hechicería y succión"] = {
186050,
},
["Vacío devastador"] = {
186051,
186063,
186896,
},
["Marcando objetivo"] = {
186052,
300618,
416112,
},
["Mordisco con pinza"] = {
186054,
186055,
271482,
271483,
276165,
276771,
445704,
445705,
445745,
445746,
},
["[UNUSED]Invocar representantes"] = {
186056,
},
["Gárgola - Mátame"] = {
186058,
},
["Random Circumference Point Meat"] = {
186066,
},
["Random Circumference Point TJ Large Rock C03"] = {
186067,
},
["Explosión de gárgola"] = {
186068,
},
["Aliento de Senegos"] = {
186071,
186074,
186078,
186120,
},
["Invocar representantes"] = {
186075,
},
["Quemar vida"] = {
186081,
},
["Campeón de Senegos"] = {
186083,
},
["Rama de Nordrassil"] = {
186087,
},
["Sombra de filoseda"] = {
186091,
},
["Floritura de filoseda"] = {
186094,
},
["Cubierta de filoseda"] = {
186097,
},
["Tela de filoseda"] = {
186100,
},
["Sombra de filoseda imbuida"] = {
186106,
186107,
186108,
},
["Floritura de filoseda imbuida"] = {
186109,
186110,
186111,
},
["Cubierta de filoseda imbuida"] = {
186112,
186113,
186114,
},
["Tela de filoseda imbuida"] = {
186115,
186116,
186117,
},
["Plague Bomb Visual"] = {
186119,
186121,
},
["Orden: ¡Matar!"] = {
186122,
186125,
274121,
},
["Aura rastreadora de daño"] = {
186133,
},
["Tocado por vileza"] = {
186134,
217009,
},
["Orden: ¡A la carga!"] = {
186136,
186137,
186140,
216158,
216245,
216253,
216254,
216276,
},
["Explosión cosmética 01"] = {
186145,
186147,
},
["Explosión cosmética 02"] = {
186146,
},
["Purga de alma"] = {
186158,
},
["Invocar murciélago carroñero"] = {
186164,
},
["Item - Mage T18 Arcane 4P Bonus"] = {
186165,
},
["Item - Mage T18 Arcane 2P Bonus"] = {
186166,
},
["Item - Mage T18 Fire 2P Bonus"] = {
186167,
},
["Item - Mage T18 Fire 4P Bonus"] = {
186168,
},
["Revuelta de Ícaro"] = {
186170,
},
["Conjurar fénix"] = {
186181,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["AI Brain - AI Need - Add Need (Override Points)"] = {
186184,
},
["Sacrificio demoníaco"] = {
186185,
186187,
186188,
186197,
},
["Preparar gesta del Templo de Elune"] = {
186186,
},
["Mordedura trituradora"] = {
186189,
195105,
312542,
},
["Chirrido interruptor"] = {
186190,
471643,
},
["Aura de visión"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["Glifo de Ascensión"] = {
186199,
186200,
186201,
},
["Las Espadas del Príncipe Caído"] = {
186202,
190435,
190789,
201217,
},
["Recuperando las hojas gemelas de Agonía de Escarcha."] = {
186203,
186209,
},
["Qué podría ser esta vez: Conversación"] = {
186210,
},
["DEPURAR - 25 Puntos de demonios"] = {
186212,
},
["Diablillo sujetando gema"] = {
186213,
},
["Create Shipment - Shipyard - Carrier"] = {
186219,
},
["Create Shipment - Shipyard - Transport"] = {
186220,
},
["Create Shipment - Shipyard - Battleship"] = {
186221,
189228,
},
["Construir acorazado"] = {
186222,
189659,
},
["Construir transportador"] = {
186223,
},
["Construir portanaves"] = {
186225,
},
["Fuego embravecido"] = {
186227,
186237,
258785,
260873,
},
["Aprendizaje"] = {
186228,
186230,
186231,
186232,
186233,
469627,
1281791,
1295508,
},
["Hipercarga"] = {
186229,
},
["Escala de modificación 50-150%"] = {
186243,
},
["Evento: Marcas de los ápices"] = {
186255,
},
["Unión oscura"] = {
186262,
186273,
},
["Alivio de las sombras"] = {
186263,
186439,
186440,
187464,
260281,
292029,
292034,
292040,
299268,
301184,
1252217,
},
["Aspecto de la tortuga"] = {
186265,
210761,
437461,
},
["Haz de Taladro vil"] = {
186266,
},
["Rescatando"] = {
186268,
189686,
193939,
208125,
208126,
210119,
210328,
220835,
220844,
220845,
230375,
230475,
239487,
242632,
283839,
286382,
288657,
310141,
310591,
311331,
327057,
334646,
337763,
350281,
354450,
354852,
355997,
358089,
358094,
359909,
363254,
367877,
370237,
371595,
374756,
374777,
386239,
387512,
415156,
415161,
418157,
421148,
429234,
431277,
431281,
431282,
431538,
435208,
439831,
443523,
448793,
452189,
459352,
464657,
468627,
473584,
1214622,
1216691,
1226248,
1227849,
1257535,
1257944,
1285812,
1286608,
1288510,
1288924,
1291579,
1309764,
},
["Muñeco AoE"] = {
186275,
192420,
209465,
222994,
},
["Item - Rogue T18 Assassination 4P Bonus"] = {
186277,
},
["Item - Rogue T18 Subtlety 2P Bonus"] = {
186278,
},
["Item - Rogue T18 Subtlety 4P Bonus"] = {
186279,
},
["Item - Rogue T18 Combat 2P Bonus"] = {
186285,
},
["Cosmético de invocación del Botánico Arboleda Oscura"] = {
186287,
},
["Item - Rogue T18 Combat 4P Bonus"] = {
186288,
},
["Aspecto del águila"] = {
186289,
},
["El sastre obstinado: Conversación"] = {
186291,
},
["El sastre obstinado: Conversación de terminación"] = {
186297,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["Gruñón"] = {
186299,
},
["Aluvión de plumas"] = {
186301,
186303,
186306,
186307,
186308,
286315,
286316,
286317,
286319,
286320,
311812,
311813,
311814,
311815,
311816,
},
["Mordida de podredumbre"] = {
186302,
228571,
260138,
277037,
},
["Lobo temible infernal"] = {
186305,
},
["Ver a Tiffany Cartier trabajar"] = {
186311,
},
["Marca de redención de los ápices"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["Gran maestro de arena"] = {
186318,
},
["Zancarboleda"] = {
186320,
},
["Entereza del campeón"] = {
186323,
},
["Toque de la naturaleza"] = {
186324,
186329,
186330,
186331,
},
["Diligencia del campeón"] = {
186325,
},
["Descarga salobre"] = {
186327,
228373,
228868,
257063,
272016,
278433,
299781,
356843,
},
["Efecto de desaparición del Botánico Arboleda Oscura"] = {
186328,
},
["Chirrido furioso"] = {
186332,
311810,
},
["Oleada del vacío"] = {
186333,
},
["Campeón respetado"] = {
186334,
},
["Invocar a Lyndras"] = {
186335,
186359,
186392,
186405,
},
["Genérico - Automuerte instantánea"] = {
186336,
},
["Espíritu profano"] = {
186337,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["Alfanje oxidado"] = {
186343,
},
["Machaque de la marea"] = {
186344,
286992,
286994,
388540,
455277,
464761,
471181,
},
["Cadena del ancla"] = {
186346,
346547,
},
["Cólera de Gul'dan"] = {
186348,
186362,
186374,
},
["Visual de Escrito del Caos"] = {
186349,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["Explosión del Abrasacielos"] = {
186355,
},
["Agarre vil"] = {
186357,
},
["Explosión cosmética 03"] = {
186361,
},
["Hoja de barrido"] = {
186365,
},
["Represalia del orador"] = {
186367,
},
["Marca del cambio"] = {
186370,
186372,
224392,
},
["AI Brain - AI Advert - Add Advertisement (Override Points)"] = {
186373,
},
["AI Brain - AI Advert - Remove Advertisement (Override Points)"] = {
186375,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["Toxina letárgica"] = {
186380,
196058,
},
["Toxina entumecedora"] = {
186381,
196060,
275081,
},
["Restaura el equilibrio"] = {
186385,
},
["Disparo de ráfaga"] = {
186387,
205439,
224729,
238559,
256707,
1253978,
1253979,
1253986,
1253990,
1282966,
},
["Bolsón de filoseda"] = {
186388,
186390,
186391,
},
["Espadas del Príncipe Caído"] = {
186389,
192436,
192437,
197962,
},
["Corolas de G'Hanir"] = {
186393,
},
["Haz de pentagrama vil"] = {
186394,
},
["Perseverancia"] = {
186396,
300573,
300575,
300576,
300577,
308443,
312927,
312928,
362479,
395134,
1251406,
1251407,
},
["Cosmetic - SitGround (Breakable)"] = {
186399,
},
["Señal de ápices"] = {
186400,
},
["Señal del hostigador"] = {
186401,
},
["Semillas de vida"] = {
186402,
},
["Señal de batalla"] = {
186403,
},
["Señal del emisario"] = {
186404,
225788,
415451,
},
["Señal de la alimaña"] = {
186406,
},
["Visual de Cólera de Gul'dan"] = {
186408,
},
["Golpe cercenante"] = {
186409,
},
["Mordedura inmovilizadora"] = {
186410,
186647,
},
["Mantener portal"] = {
186411,
},
["Kill Credit de Muerte falsa de guerrero"] = {
186412,
},
["Cosmetic - EmoteEat (Breakable)"] = {
186413,
},
["Llamarada giratoria"] = {
186414,
186415,
186416,
},
["Llamado del rey sin nombre"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Muerte falsa de guerrero"] = {
186422,
},
["Legion Command: Kill!"] = {
186423,
},
["Invocar escudero de Argenta"] = {
186424,
},
["Invulnerabilidad caótica"] = {
186427,
},
["Eliminar acumulación de escudo"] = {
186428,
},
["Indicador de salto"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Maldición sin nombre"] = {
186437,
},
["Cosmetic - EmoteWork (Breakable)"] = {
186438,
},
["Cosmético de nave de mando"] = {
186442,
},
["Fase Aire"] = {
186443,
},
["Arcadas repugnantes"] = {
186446,
},
["Conversación sobre pista de cristal de Jaina"] = {
186447,
},
["Aluvión de llamarada vil"] = {
186448,
186453,
},
["Visual de Guja de Cordana"] = {
186451,
},
["Reg. energía"] = {
186452,
256579,
256586,
257247,
257536,
258681,
306224,
310965,
314966,
317554,
324065,
324251,
346590,
347021,
347022,
},
["Explosión de fase"] = {
186458,
346480,
},
["Visual de Energizar"] = {
186465,
},
["Tinta pegajosa"] = {
186468,
},
["Tromba de cañón derecha del Abrasacielos"] = {
186473,
},
["Criatura invocada - Introducción del Rey dios"] = {
186475,
},
["Lluvia de acero"] = {
186476,
277039,
455896,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["Reparación"] = {
186478,
239187,
239189,
272322,
279604,
286562,
314204,
316364,
316372,
316373,
316374,
316375,
317723,
320080,
323768,
333306,
336034,
338876,
338878,
338879,
338880,
338881,
338882,
338883,
338884,
338885,
338886,
338887,
398284,
412192,
412197,
412228,
412563,
412564,
429256,
445817,
450541,
},
["Ceguera vil"] = {
186481,
205097,
},
["Fingir muerte permanente (área de efecto de 50 m, aturde, imposible de rastrear, inmune a PJ y PNJ)"] = {
186482,
},
["Tromba de cañón izquierda fallida del Abrasacielos"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["Revisar progreso de misión"] = {
186487,
},
["Tajo aéreo"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
1283402,
},
["Cadenas de vileza"] = {
186490,
186491,
186500,
186504,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Lanzagujas"] = {
186495,
},
["Misión de rastreo - Completar misión \"Introducción del Rey dios\""] = {
186498,
},
["Tromba de cañón izquierda del Abrasacielos"] = {
186502,
},
["Tromba de cañón derecha fallida del Abrasacielos"] = {
186503,
},
["Detonar carga"] = {
186513,
203706,
241984,
},
["Set de filoseda"] = {
186514,
},
["Tacleada con el hombro"] = {
186516,
217030,
294337,
294339,
},
["Disparo de balista"] = {
186519,
186520,
197012,
197025,
205754,
205767,
225910,
225913,
225955,
1266332,
1266387,
},
["Tótem petrificante"] = {
186522,
202108,
226371,
},
["Desgarrar a la multitud draenei"] = {
186525,
},
["Pincho de Fatalidad explosiva"] = {
186526,
},
["Intro de Alianza de Fauces de Nashal"] = {
186528,
},
["Crecimiento salobre"] = {
186529,
186531,
186536,
},
["Planeador mal hecho"] = {
186530,
},
["Orbe vil"] = {
186532,
189951,
208275,
226219,
226220,
245266,
},
["Nube petrificante"] = {
186533,
186576,
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["Hoja bañada en veneno vil"] = {
186541,
},
["Eructar llama"] = {
186545,
186883,
186887,
188101,
188103,
188888,
},
["Montar dragón duende Cardohoja"] = {
186548,
},
["Invocar a Yotnar - Bóveda de Aggramar - Yotnar entra a la bóveda"] = {
186550,
},
["Mantener invocación de Sylvanas"] = {
186552,
},
["Alma de la niebla"] = {
186553,
188271,
217140,
277040,
},
["Desenterrar reliquia"] = {
186556,
},
["Cancelar invocación de Sylvanas"] = {
186557,
},
["Imbuimiento aterrador"] = {
186558,
},
["Charca abrasadora"] = {
186559,
},
["Crédito de telar"] = {
186564,
},
["Alma vrykul"] = {
186565,
186567,
186568,
},
["De rodillas"] = {
186566,
186804,
234219,
234220,
234221,
311758,
312008,
313220,
317228,
317229,
325061,
343497,
343499,
350625,
350627,
429175,
1235420,
1264544,
1279134,
},
["Fingir muerte permanente  (Quemado, vil)"] = {
186571,
},
["Aturdir (arrodillado)"] = {
186573,
},
["Libera al sobreviviente"] = {
186585,
},
["El telar de gracia de la reina: Conversación de finalización"] = {
186586,
},
["Cadenas viles"] = {
186589,
232717,
248656,
248657,
248658,
248659,
252621,
252622,
252623,
252624,
},
["Lanzar Arena encantada"] = {
186592,
},
["Laceración"] = {
186594,
205437,
459552,
459555,
459560,
1327340,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["Saltar al medio"] = {
186597,
},
["Conversación en fondo del abismo"] = {
186598,
224945,
},
["Explosión putrefacta"] = {
186599,
186600,
186601,
186602,
332431,
},
["Piedra desgarradora"] = {
186608,
215350,
},
["Carroña putrefacta"] = {
186609,
186610,
186612,
},
["Penumbra incapacitante"] = {
186620,
186622,
},
["Dominando Ashran, semanal"] = {
186626,
186829,
190538,
190539,
},
["Abriendo la piedra guarda"] = {
186628,
},
["Drenar invocadores, visual"] = {
186632,
},
["¡Mrrgrl!"] = {
186636,
},
["Grrlmmggr..."] = {
186637,
},
["Sucios, grandes y afilados dientes"] = {
186639,
277077,
},
["Bomba de Fuego Mecharápida"] = {
186652,
186660,
},
["Añadir temporizador mítico"] = {
186659,
},
["Corazón de Argus"] = {
186662,
},
["Llamas de Argus"] = {
186663,
216465,
216685,
218507,
248652,
253097,
},
["Infección de plaga"] = {
186665,
},
["Bomba de Fuego ardiente"] = {
186666,
186667,
},
["Llevar"] = {
186669,
186677,
186678,
360356,
368497,
369324,
1303023,
1303507,
},
["Tormenta de relámpagos - Bóveda de Aggramar \"Misión aceptada\""] = {
186670,
},
["Vuela al Bastión Almavil"] = {
186671,
186709,
227214,
227218,
},
["Dejar"] = {
186672,
198413,
198420,
285498,
285683,
285711,
290293,
330923,
330924,
356358,
},
["Test Teleport"] = {
186673,
},
["Choque tembloroso"] = {
186674,
454875,
454889,
454891,
},
["Bomba de Fuego reactiva"] = {
186676,
186684,
},
["Salto reactivo"] = {
186680,
},
["Destrucción reactiva"] = {
186681,
},
["Gujas de guerra"] = {
186685,
195304,
},
["Debilitamiento superior"] = {
186687,
},
["Pájaro comepesadillas"] = {
186690,
},
["Evento de ola Tanaan: invocar Escena 1"] = {
186698,
},
["Cristal claro"] = {
186703,
},
["Bendecido por K'ara"] = {
186708,
},
["Manada de plaga"] = {
186725,
},
["Heridas expuestas"] = {
186730,
197381,
},
["Forzar sastrería"] = {
186732,
},
["Zambullida"] = {
186733,
186734,
186735,
186758,
188554,
188555,
188556,
188557,
188584,
188588,
188589,
188590,
188694,
191889,
191890,
191994,
199199,
200648,
200651,
218027,
251078,
251084,
251085,
251147,
252328,
279090,
304386,
304389,
312979,
312983,
318305,
339718,
339767,
1255472,
1255473,
1255474,
},
["Toga hecha a mano con filoseda"] = {
186738,
},
["Sentencia de Crematoria"] = {
186742,
186743,
186744,
186753,
186759,
},
["Alijo de plaga ardiente"] = {
186745,
186746,
186747,
186748,
},
["Potenciación elemental"] = {
186756,
263487,
303320,
303322,
},
["Play Client-Side Scene: DH Camp Explosion"] = {
186760,
},
["Toga de filoseda tejida con runas"] = {
186763,
},
["Brazales de filoseda tejidos con runas"] = {
186764,
},
["Dominando Ashran, repetición"] = {
186765,
186830,
190540,
190541,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["Poza de almas"] = {
186770,
},
["DH Camp Explosion (Event)"] = {
186771,
},
["Influencia demoníaca"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["Tempestad divina"] = {
186773,
186775,
1272324,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["Renderizar orcos"] = {
186782,
},
["Mirada marchitante"] = {
186783,
186785,
},
["Pronóstico - Invocar halcón (Portador de los ojos gigantes)"] = {
186784,
},
["Eco del Alto Señor"] = {
186788,
186800,
186802,
186811,
186825,
186878,
186902,
},
["Misión de asesinato, Ashran"] = {
186789,
186806,
190536,
190537,
},
["Toga de filoseda básica"] = {
186799,
},
["Toga de filoseda bordada"] = {
186801,
},
["Bolsa hecha a mano con filoseda"] = {
186803,
},
["La bendición de Draenor"] = {
186809,
},
["Puñetazo doble"] = {
186814,
324779,
324781,
351972,
351975,
},
["Aura de filtro del objetivo"] = {
186817,
},
["Colección de almas"] = {
186819,
186910,
186913,
},
["Conversación"] = {
186822,
186823,
186824,
186832,
186834,
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197658,
197659,
197660,
197661,
197662,
197663,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199588,
199611,
199628,
199633,
199634,
199636,
199647,
199648,
199669,
199670,
199729,
199730,
199731,
199732,
199733,
199774,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200012,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
200455,
200519,
201650,
203291,
203989,
204941,
205328,
209578,
209822,
209823,
213487,
213493,
213514,
214091,
214094,
214100,
214296,
214300,
214703,
214710,
216382,
216383,
216386,
216388,
216390,
216392,
216393,
216394,
216395,
216396,
216398,
216399,
216400,
216401,
216402,
220325,
220327,
220328,
220329,
220330,
220331,
220337,
220338,
220339,
220341,
220342,
220343,
220344,
220346,
220347,
220348,
220349,
220350,
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
224193,
224217,
224287,
224294,
224296,
226428,
226429,
226430,
226431,
226432,
226433,
226434,
226435,
226436,
226437,
226438,
226439,
226462,
226463,
226464,
226466,
226468,
226470,
226472,
226473,
226474,
226475,
226476,
226477,
226517,
226518,
226519,
226520,
226521,
226522,
226532,
226534,
226537,
226539,
226541,
226542,
226543,
226544,
226546,
226547,
226548,
226549,
226551,
226554,
226556,
226559,
226561,
226563,
226597,
226598,
226602,
226604,
226606,
226609,
226612,
226614,
226616,
226617,
226620,
226623,
226628,
226630,
226631,
226632,
226664,
226665,
226671,
226672,
226673,
226674,
226675,
226676,
227746,
228496,
229494,
229671,
230012,
231195,
231253,
231496,
232264,
233529,
233992,
234447,
234448,
234692,
235835,
236552,
236554,
236557,
236620,
236625,
236785,
236787,
236789,
237193,
237212,
237213,
237697,
237698,
237699,
237700,
237958,
237959,
237960,
237961,
237962,
237963,
237964,
237965,
237966,
237967,
237968,
237969,
237970,
237971,
237972,
237973,
237975,
237977,
237978,
237979,
237980,
237981,
237982,
237983,
237984,
237985,
237986,
237987,
237988,
237989,
237990,
237991,
238010,
238011,
238487,
238488,
239064,
239065,
239074,
239075,
240021,
240024,
240044,
240049,
240053,
240056,
240057,
240058,
240060,
241439,
242336,
242337,
242338,
242339,
242340,
242342,
242349,
242354,
243494,
244109,
244116,
246802,
248994,
250094,
250180,
250181,
250920,
250972,
251066,
251099,
251194,
251214,
251348,
251950,
251951,
252079,
252081,
252332,
252333,
252466,
252467,
252491,
252492,
252604,
252805,
252806,
252807,
252808,
252809,
252810,
252811,
252812,
252813,
252814,
252815,
252816,
252817,
252818,
252819,
252820,
252821,
252822,
252823,
252824,
252825,
252826,
253637,
253638,
253792,
253800,
253811,
253812,
253835,
253836,
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
255003,
255766,
255823,
256541,
256839,
256840,
256844,
256904,
256905,
256906,
256907,
256908,
258350,
258542,
259238,
259636,
259637,
259638,
259639,
259640,
259641,
259642,
259643,
259644,
259645,
259646,
259647,
259648,
259649,
259650,
259651,
259652,
259653,
259987,
260423,
260429,
260435,
260436,
260437,
260438,
260637,
260862,
260863,
261408,
261449,
261450,
261451,
261452,
261453,
261454,
261455,
261456,
261493,
261494,
261495,
262179,
262180,
262181,
263044,
263045,
263047,
263048,
263061,
263062,
263131,
263132,
263161,
263162,
263230,
263233,
263298,
263300,
263387,
263388,
263456,
263457,
263507,
263508,
263602,
263605,
263650,
263651,
263689,
263693,
263694,
263695,
263711,
263712,
263727,
263728,
263731,
263732,
263735,
263736,
263737,
263738,
263756,
263757,
263787,
263788,
264041,
264042,
264196,
264197,
264269,
264272,
264291,
264292,
264293,
264371,
264372,
264424,
264425,
264553,
265603,
265619,
265696,
265697,
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
273925,
273926,
273928,
273929,
283872,
283873,
283874,
283875,
284303,
284304,
284531,
284533,
284535,
284536,
284537,
284538,
284539,
284541,
284574,
284575,
285102,
285103,
285104,
285105,
285106,
285107,
285108,
285109,
285110,
285111,
285112,
285113,
285114,
285115,
285116,
285117,
285119,
285121,
285122,
285123,
285129,
285130,
285131,
285132,
285133,
286303,
287008,
287010,
287012,
287013,
287014,
287018,
287019,
287022,
287023,
287029,
287031,
287032,
287077,
287078,
287628,
287842,
287856,
287857,
287858,
287985,
288003,
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316819,
316876,
319488,
319489,
325071,
325287,
333025,
333026,
333169,
363492,
391860,
391861,
396546,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
454221,
455677,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1277753,
1286383,
1299936,
1307000,
},
["Gronnito Sangre vil del Gladiador primigenio"] = {
186828,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["Sacar"] = {
186839,
308365,
308370,
393514,
},
["Cristal de refinamiento"] = {
186840,
},
["Disfraz de vainita"] = {
186842,
},
["Línea de veneno"] = {
186844,
},
["Marcar objetivo"] = {
186849,
186851,
186852,
186858,
186860,
186867,
186868,
193866,
252103,
333014,
333543,
359527,
359697,
363153,
432171,
444293,
},
["Cosmético: Nova de las Sombras"] = {
186854,
},
["Maldición de fatalidad persistente"] = {
186861,
},
["Someter demonio"] = {
186870,
},
["Invocar Golpe de relámpagos"] = {
186871,
},
["Invocar conejito Agonía de Escarcha"] = {
186886,
},
["Transición de Agonía de Escarcha"] = {
186888,
},
["Aura de Agonía de Escarcha"] = {
186892,
},
["Conversación de llegada de Bradensbrook"] = {
186894,
},
["Salpicadura poderosa"] = {
186897,
},
["Voz del Rey Exánime"] = {
186904,
},
["Teletransporte del Consejo"] = {
186905,
},
["Invocar tirolina"] = {
186906,
187364,
},
["Celeridad impaciente"] = {
186907,
},
["Energía de alma corrupta, periódico"] = {
186908,
},
["Teletransporte de El Nexo"] = {
186909,
},
["Teletransporte de Mannoroth"] = {
186911,
},
["Teletransporte del Portal Oscuro"] = {
186912,
},
["Explosión de vacío"] = {
186914,
206965,
214425,
214426,
214486,
},
["Tirolina"] = {
186915,
191711,
363650,
363673,
363926,
377862,
378064,
},
["1% Credit"] = {
186916,
},
["Fragmento de Agonía de Escarcha"] = {
186921,
},
["Teletransporte del ensamblaje"] = {
186922,
},
["Cosmético - Haz del Vacío"] = {
186924,
},
["Impartir la justicia"] = {
186927,
},
["Gracia de la Luz"] = {
186930,
216327,
216328,
249891,
250290,
295706,
},
["Test Invisibility"] = {
186933,
},
["Abraza la Luz"] = {
186934,
423664,
423665,
423682,
425011,
425014,
},
["Una audiencia con el rey"] = {
186935,
200023,
},
["Libertad de la Crematoria"] = {
186938,
186939,
186940,
},
["Sentencia del Alto Señor"] = {
186941,
},
["Protector de la Hoja de la ceniza"] = {
186944,
},
["Caballero de la Muerte de Escarcha - Aura de Dalaran"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["Revisa si los Muelles ya están construidos."] = {
186949,
191500,
},
["Golpe malvado"] = {
186950,
186979,
186993,
187969,
188180,
190605,
},
["Destierro abisal"] = {
186952,
186961,
186978,
},
["Plano de la muerte abisal"] = {
186954,
190798,
190799,
190802,
},
["Gracia de Ashildir"] = {
186962,
187785,
},
["Forma de sueño"] = {
186963,
189483,
},
["Vigor del aspirante"] = {
186964,
},
["Sabiduría del aspirante"] = {
186965,
},
["Transformación P2"] = {
186966,
},
["Canto de sirena"] = {
186969,
245526,
255606,
255607,
255689,
255690,
255691,
258858,
264010,
},
["Poder del aspirante"] = {
186972,
},
["Sentencia de Eyir"] = {
186973,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["Hojas máculas"] = {
186984,
},
["Poderío Sagrado"] = {
186986,
186987,
215970,
},
["Abanico de hojas máculas"] = {
186988,
186990,
186991,
186992,
},
["Muerte por flecha envenenada"] = {
186989,
},
["Exclusión"] = {
186995,
},
["Capturar dragón duende Cardohoja"] = {
186996,
},
["Invocar captura Cardohoja"] = {
186997,
},
["Cola para las Fauces de Nashal, Horda"] = {
186998,
228560,
},
["Luces para niebla de alta intensidad"] = {
187001,
},
["Tanque de tiburones entrenados"] = {
187002,
},
["Activar portal vil"] = {
187003,
190306,
},
["Activar portal del Vacío"] = {
187006,
190307,
},
["Encarar objetivo"] = {
187007,
433280,
},
["Mantener invocación de Crowley"] = {
187009,
},
["Cancelar invocación de Crowley"] = {
187010,
},
["Portal vil activo"] = {
187012,
},
["Portal del Vacío activo"] = {
187013,
},
["Fuerza de la naturaleza"] = {
187017,
248280,
286510,
427992,
428381,
},
["Explosión de huesos"] = {
187021,
1287854,
},
["Imagen de desaparición"] = {
187024,
},
["Golpe terráneo"] = {
187032,
187035,
188160,
410219,
},
["Invocar proyectil gran vil"] = {
187033,
187040,
},
["Invocar gran vil"] = {
187036,
187039,
},
["Devorar vida"] = {
187047,
},
["Peso del Vacío"] = {
187048,
187049,
},
["Marca de la Legión"] = {
187050,
187051,
188514,
190399,
211632,
250551,
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Teñir tejido"] = {
187055,
187061,
},
["Tinte ámbar"] = {
187056,
},
["Dye Bunny Visual"] = {
187057,
187063,
},
["Forro de caperuza de filoseda"] = {
187058,
},
["Caperuza de filoseda: capa externa"] = {
187059,
},
["Caperuza de filoseda hecha a mano"] = {
187060,
},
["Tinte verde imbuido de azufre"] = {
187062,
},
["Revestimiento de brazales de filoseda"] = {
187064,
},
["Brazal de filoseda: capa externa"] = {
187065,
},
["Brazales de filoseda magistrales"] = {
187066,
},
["Conseguir virutas"] = {
187067,
},
["Añadir maná mítico, periódico"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["Mente retorcida"] = {
187076,
307785,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["Teleport: Azsuna"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["Aura de purificación"] = {
187089,
239814,
},
["Bladesquall Cosmetics"] = {
187097,
},
["Sombras residuales"] = {
187099,
187100,
187103,
},
["Enfoque abisal destruido"] = {
187102,
},
["Ciudadela de crédito por muerte vía jugador"] = {
187104,
},
["Misiones de seguimiento, despejar base de ataque"] = {
187109,
},
["Aparición de Fatídico infernal"] = {
187111,
},
["Invocar elemental de agua de pesadilla"] = {
187116,
},
["Limpiando calderas"] = {
187118,
},
["Teletransporte a Tótem de Trueno"] = {
187119,
207954,
207955,
},
["Teletransporte a la base de Tótem de Trueno"] = {
187120,
},
["Energías primigenias"] = {
187122,
187123,
187130,
1223479,
1223491,
},
["Purgar pantano muerto"] = {
187125,
},
["Levantar barrera"] = {
187128,
},
["Item - LFR T18 Cloth Healer 2P Bonus"] = {
187132,
},
["Item - LFR T18 Leather Caster DPS 2P Bonus"] = {
187133,
},
["Item - LFR T18 Leather Healer 2P Bonus"] = {
187134,
},
["Item - LFR T18 Leather Melee DPS 2P Bonus"] = {
187135,
},
["Item - LFR T18 Leather Tank 2P Bonus"] = {
187136,
},
["Item - LFR T18 Mail Agility 2P Bonus"] = {
187137,
},
["Item - LFR T18 Mail Caster 2P Bonus"] = {
187138,
},
["Item - LFR T18 Mail Healer 2P Bonus"] = {
187139,
},
["Item - LFR T18 Plate Healer 2P Bonus"] = {
187140,
},
["Item - LFR T18 Plate Melee 2P Bonus"] = {
187141,
},
["Item - LFR T18 Plate Tank 2P Bonus"] = {
187142,
},
["Item - LFR T18 Plate Tank 4P Bonus"] = {
187143,
},
["Baluarte vil"] = {
187145,
254342,
254356,
456193,
456204,
},
["Tomo de secretos"] = {
187146,
},
["Vientos viles"] = {
187147,
193906,
193907,
193908,
193909,
193910,
216681,
},
["Artifact Class Shrine Teleport Storage Aura I"] = {
187149,
},
["Joya de Fuego infernal"] = {
187150,
187174,
},
["Item - LFR T18 Plate Melee 4P Bonus"] = {
187151,
},
["Conversación de alcalde y Penelope"] = {
187152,
},
["Item - LFR T18 Plate Healer 4P Bonus"] = {
187155,
},
["Invocar pequeño vil"] = {
187156,
},
["Invocar proyectil pequeño vil"] = {
187157,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["Invocar pequeño vacío"] = {
187161,
},
["Invocar proyectil pequeño vacío"] = {
187163,
},
["Honor de sangre"] = {
187175,
187177,
},
["Honor de sangre: marca de latido"] = {
187176,
},
["Honor de sangre: cumplido"] = {
187178,
},
["Demonio sangriento"] = {
187179,
},
["Rebote demoníaco"] = {
187180,
187182,
189203,
},
["Luz de Argus / Alba naciente"] = {
187184,
},
["Luz de Argus"] = {
187185,
187186,
},
["Luz de Argus: desvanecida"] = {
187187,
},
["Niebla de pantano muerto"] = {
187189,
},
["Mano de sacrificio"] = {
187190,
},
["Tajo brutal"] = {
187191,
202028,
218613,
236973,
274252,
283720,
292625,
},
["Kill Credit - Purificación del pozo"] = {
187192,
},
["Forzar lanzamiento - \"Purificación de los pozos\" [WIP]"] = {
187193,
},
["Corte incapacitante"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["Rebote vil"] = {
187196,
},
["Alba naciente"] = {
187198,
187199,
},
["Alba naciente: elevado"] = {
187200,
},
["Invocar efectos especiales - Purificación del pozo"] = {
187201,
},
["Protección devota"] = {
187202,
187215,
},
["Caos abrumador"] = {
187204,
187209,
},
["Rayo de Thorim"] = {
187207,
},
["Protección devota: marca de latido"] = {
187211,
},
["Mente impaciente"] = {
187213,
},
["Protección devota: juramentado"] = {
187214,
},
["Impaciencia"] = {
187216,
},
["Invocar taxi Nathanos 1"] = {
187217,
},
["Aura final de Agonía de Escarcha"] = {
187222,
},
["Mordisco de tiburón ballena"] = {
187224,
297429,
},
["Modo Morado"] = {
187225,
},
["Invocar vehículo de jugador invisible"] = {
187227,
187280,
},
["Asesinado por lanza"] = {
187234,
300998,
301170,
304956,
},
["Magnetita"] = {
187235,
187273,
},
["Magnetita cosméticos"] = {
187236,
187992,
},
["Larry Test Swarm"] = {
187245,
},
["TEST Vision of Death"] = {
187246,
},
["Entereza del archimago"] = {
187247,
},
["Tormenta abisal"] = {
187250,
187254,
187255,
188537,
188551,
188558,
188561,
189893,
240763,
240782,
240784,
240790,
260324,
260325,
260326,
260327,
},
["Despertar amatista"] = {
187251,
},
["Vara detonante"] = {
187258,
},
["Comando de Aegwynn"] = {
187264,
},
["Luz desde el cielo"] = {
187267,
187268,
},
["Fuente de sangre vil - Impacto"] = {
187270,
},
["Wicked Strike Test"] = {
187271,
},
["Sensibilidad etérea"] = {
187276,
},
["Invocar a Theryssia"] = {
187279,
},
["Furia de Aegwynn"] = {
187287,
},
["Regla de tres"] = {
187292,
215463,
264354,
264774,
},
["Invocar a Oakin"] = {
187296,
},
["Jale Crin de Río está cerca"] = {
187298,
},
["En todos lados a la vez"] = {
187301,
},
["Tromba torrencial"] = {
187304,
},
["Energía chisporroteante"] = {
187310,
224549,
246224,
321752,
391281,
391282,
1221071,
},
["Purificación Arcana"] = {
187313,
},
["Poder de los guardianes"] = {
187318,
},
["Cólera de Aegwynn"] = {
187321,
},
["Ve a tierra alta: Resolución"] = {
187324,
211009,
},
["Lazo de luz"] = {
187326,
187407,
187428,
},
["Teletransporte: Ciudadela del Fuego Infernal"] = {
187328,
},
["Teletransporte: Jungla Tanaan (Alianza)"] = {
187329,
},
["Teletransporte: Jungla Tanaan (Horda)"] = {
187330,
},
["Arrasar Espectro"] = {
187334,
},
["Cremación fantasmal"] = {
187344,
},
["Invocar - Ashildir - Misión derrotar al Guardián de la puerta"] = {
187345,
},
["Combo Guja potenciado"] = {
187347,
},
["Poder de la Crematoria"] = {
187348,
187350,
192716,
192717,
192718,
192719,
192720,
192721,
},
["Sudario de espíritu"] = {
187349,
},
["Patear comida Cardohoja"] = {
187351,
},
["Dando la señal a los cañones"] = {
187352,
187353,
187354,
},
["Imagen mística"] = {
187356,
187358,
},
["Invocar conejitos cañones"] = {
187357,
187419,
187476,
},
["Invocar - Dragón de la tormenta - \"Derrota al Guardián de la puerta: despierta al Guardián\""] = {
187360,
},
["Cannon Bunny Fire"] = {
187361,
187415,
187472,
},
["Cosmetic - Fel Barrier Explosion"] = {
187362,
},
["Visual - Aliento del dragón de la tormenta"] = {
187363,
},
["Summon Left Cannon Bunny"] = {
187366,
187416,
187473,
},
["Summon Right Cannon Bunny"] = {
187367,
187417,
187474,
},
["Summon Center Cannon Bunny"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["Abertura inestable"] = {
187370,
219290,
387979,
387983,
},
["Kill Credit: Chief Lasa Skyhorn"] = {
187371,
},
["Kill Credit: Chief Ragebull Bloodtotem"] = {
187373,
},
["Kill Credit: Chief Molan Rivermane"] = {
187374,
},
["Esporiélago brillante"] = {
187376,
},
["Cuerno de Odyn - \"Derrota al Guardián de la puerta: despierta al Guardián\""] = {
187378,
},
["The Invasion Begins: Quest Accept"] = {
187379,
},
["The Invasion Begins: Summon Wrath Warrior"] = {
187382,
},
["Esporala polvorienta"] = {
187383,
},
["Prole de espinosangriento"] = {
187384,
},
["Tromba de caos"] = {
187385,
187394,
187412,
387984,
387985,
387986,
1230298,
},
["Invocar sangre del viento"] = {
187387,
},
["Disparar gancho"] = {
187388,
187390,
187391,
},
["Estructura de ataque"] = {
187389,
},
["Portal de aparición de Atracador vil"] = {
187392,
},
["Fire Bunny Effect"] = {
187397,
},
["Hueso indestructible"] = {
187399,
},
["Energías del alma"] = {
187400,
187402,
188452,
},
["Bradensbrook - Conversación del halcón muerto"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Visual"] = {
187404,
200882,
292930,
306443,
306939,
306950,
306951,
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371101,
371291,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
436657,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
458527,
458528,
458529,
458530,
458531,
458532,
458533,
458534,
458535,
458536,
458537,
458539,
458540,
458541,
458542,
458544,
458547,
458548,
458550,
458551,
458552,
458553,
458554,
458555,
458556,
458557,
458558,
458559,
458560,
458561,
458563,
458564,
458565,
458566,
458567,
458568,
458569,
458570,
458571,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1244323,
1244352,
1244358,
1244363,
1244368,
1244369,
1244370,
1244371,
1258068,
1258632,
1267005,
1268702,
1268715,
1268717,
1268720,
1268721,
1268723,
1268724,
1268726,
1268728,
1268732,
1268734,
1268736,
1268737,
1268738,
1268739,
1268743,
1268745,
1268746,
1268748,
1268751,
1268753,
1268754,
1268757,
1268758,
1268761,
1268762,
1268763,
1268765,
1268767,
1268768,
1268931,
1268934,
1268935,
1268937,
1268938,
1268940,
1268942,
1268943,
1268944,
1268945,
1285032,
1285155,
1286823,
1291361,
1291778,
1294468,
1294475,
1300789,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Invocar a Dargrul"] = {
187405,
},
["El llamado de Corona de Hielo"] = {
187409,
},
["Salto descomunal"] = {
187411,
187414,
},
["Comienza la invasión de Tanaan 2"] = {
187413,
},
["Impacto de atracador"] = {
187420,
187421,
},
["Pistola espectral"] = {
187422,
},
["Grifo Fundir"] = {
187423,
187424,
},
["Combate aéreo"] = {
187425,
},
["Poder corrupto"] = {
187427,
},
["Cuerno de Hrydshal"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["Oleada Cardohoja"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Caos vil"] = {
187436,
},
["Aura de lanzamiento de bomba de pesadilla"] = {
187437,
},
["Reverse Cast Summon Nyandra"] = {
187438,
},
["Imagen de Aegwynn"] = {
187443,
},
["Poder de artefacto asignado"] = {
187446,
187447,
191787,
191790,
},
["Calavera del Jefe loco"] = {
187451,
},
["Ecos de Aegwynn"] = {
187452,
},
["Fatalidad suprema"] = {
187466,
187471,
},
["Invocar a Drago Piedra Negra"] = {
187467,
},
["Invocar escena"] = {
187468,
189997,
207598,
207657,
437149,
},
["Portal del verdugo"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["Portal de alma"] = {
187480,
241646,
},
["Perder alma"] = {
187481,
},
["Fractura de cráneo"] = {
187486,
},
["Patear champiñón"] = {
187487,
},
["Cubierto de esporas"] = {
187488,
248517,
},
["Esencia pulida poderosa"] = {
187489,
},
["Esencia de forja de acero poderosa"] = {
187490,
},
["Esencia de acero puro poderosa"] = {
187491,
},
["Esencia tejemaleficios poderosa"] = {
187492,
},
["Amplificador de taladita poderoso"] = {
187493,
},
["Cristal de arma poderoso"] = {
187494,
},
["Tarot hechizado poderoso"] = {
187495,
},
["Bocapiñón avanzado"] = {
187496,
},
["Reductor de siseo bidireccional"] = {
187497,
},
["Arco cargado"] = {
187510,
},
["PE"] = {
187511,
187512,
},
["Esencia pulida salvaje"] = {
187513,
},
["Esencia de forja de acero salvaje"] = {
187514,
},
["Esencia de acero puro salvaje"] = {
187515,
},
["Esencia tejemaleficios salvaje"] = {
187516,
},
["Amplificador de taladita salvaje"] = {
187517,
},
["Cristal de arma salvaje"] = {
187518,
},
["Tarot hechizado salvaje"] = {
187519,
},
["Aguja percutora de taladita"] = {
187520,
},
["Lentes de bloqueo de infrazul"] = {
187521,
},
["Descubrimiento"] = {
187531,
205071,
205079,
205083,
205085,
205086,
205087,
205176,
205253,
205257,
205457,
216767,
256799,
256800,
317965,
317966,
317967,
317968,
317969,
317970,
317973,
317974,
317975,
318013,
318014,
318039,
318040,
319244,
319246,
319247,
},
["Guardián del nido corrupto"] = {
187532,
},
["El vehículo y piloto comparten salud"] = {
187533,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Forma de ardilla mecánica"] = {
187542,
},
["Explosión"] = {
187545,
189907,
194039,
198550,
201690,
201694,
201796,
209813,
209814,
211562,
214974,
215401,
215760,
222060,
232889,
233015,
240446,
243237,
250089,
250361,
252619,
255511,
258130,
261618,
262970,
263621,
267778,
269002,
269107,
269416,
269420,
269984,
270974,
273731,
273732,
273735,
273736,
273739,
273740,
278029,
281081,
281098,
281973,
282435,
282709,
283543,
283863,
284399,
285762,
286807,
287096,
287117,
291907,
300561,
300676,
302487,
303220,
309024,
309703,
324210,
339273,
339380,
339381,
339382,
339776,
345789,
345808,
345809,
345810,
345814,
357506,
360176,
360177,
366566,
369526,
370893,
372130,
374569,
375614,
377937,
378055,
378057,
381993,
388635,
388652,
390442,
394027,
405531,
411666,
440768,
445566,
446807,
451579,
451581,
451584,
454636,
466183,
467008,
472740,
473473,
473589,
1217872,
1217884,
1217998,
1232754,
1232848,
1248453,
1252444,
1268769,
1270419,
1283132,
1284965,
1296937,
1308751,
1309171,
},
["Colocando explosivos"] = {
187547,
208365,
208366,
261765,
273176,
273177,
285943,
1264533,
1264627,
},
["Próxima víctima"] = {
187549,
187739,
188013,
188014,
},
["Cría de piralúpido"] = {
187555,
},
["Desafiante"] = {
187556,
},
["Visual de rayo de agujero negro"] = {
187557,
},
["Rescate"] = {
187558,
188842,
190238,
200385,
210250,
233663,
235185,
245673,
252077,
272477,
272883,
273186,
273712,
286773,
297706,
308075,
308076,
328166,
355169,
367294,
370409,
370412,
370665,
370666,
370667,
374286,
383420,
383502,
383739,
389563,
397277,
400634,
411226,
420217,
425654,
455967,
474449,
1237051,
1257553,
},
["Restaurar estabilidad"] = {
187566,
187568,
187569,
187570,
187571,
187572,
187573,
187574,
187575,
187576,
187577,
187578,
187579,
187580,
187581,
187582,
187583,
187584,
188595,
188596,
188597,
188598,
188599,
188601,
188602,
188603,
188604,
},
["Piedra de entrenamiento de batalla tocada por la vileza"] = {
187567,
},
["Aura de recoger muestra"] = {
187597,
187662,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["Maalus"] = {
187605,
187615,
187620,
187623,
187626,
187806,
},
["Nithramus"] = {
187607,
187611,
187616,
187625,
},
["Thorasus"] = {
187608,
187614,
187619,
187624,
},
["Sanctus"] = {
187609,
187613,
187617,
187720,
187808,
},
["Etheralus"] = {
187610,
187612,
187618,
187805,
187807,
},
["Jugando el Juego del tótem."] = {
187627,
},
["Influencia totémica"] = {
187628,
},
["Tiro vil"] = {
187630,
},
["Fauces de fuego vil"] = {
187631,
},
["Fatalidad explosiva"] = {
187632,
},
["Taladita de golpe crítico inmaculada"] = {
187634,
187750,
},
["Taladita de celeridad inmaculada"] = {
187635,
187637,
187754,
187756,
},
["Taladita de maestría inmaculada"] = {
187636,
187755,
},
["Taladita de versatilidad inmaculada"] = {
187639,
},
["Taladita de aguante inmaculada"] = {
187640,
187757,
},
["Creación de ilusión"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["Salto desangrante"] = {
187645,
187647,
},
["Alivio vil"] = {
187649,
},
["Rajadura de llamarada vil"] = {
187653,
},
["Encender hoja mácula"] = {
187656,
187661,
233563,
},
["Bomb Collected Credit"] = {
187657,
},
["Runa explosiva potenciada"] = {
187658,
},
["Apexis Crystal Credit"] = {
187666,
},
["Enfoque de fuego"] = {
187673,
},
["La flor perfecta"] = {
187676,
},
["Ascensión de Aegwynn"] = {
187677,
187680,
210847,
},
["Invocar ensamblaje tallador de gemas"] = {
187679,
},
["Pétalo vil"] = {
187681,
},
["Cajón de Fuego vil"] = {
187682,
187683,
187692,
},
["Sylvanas - Conversación - 01"] = {
187684,
},
["Aura periódica"] = {
187687,
240788,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["Runa eliminada"] = {
187693,
},
["Radiancia descontrolada"] = {
187694,
},
["Amordazar"] = {
187707,
282220,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Maldición de las arpías"] = {
187713,
},
["Sed febril"] = {
187715,
},
["Cajón de llama vil"] = {
187721,
187722,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["Invocar Valkyra"] = {
187735,
},
["Sylvanas - Conversación - 02"] = {
187736,
},
["Vinculando a Eyir"] = {
187740,
},
["Llama caótica"] = {
187741,
187773,
},
["Invocar val'kyr oscura"] = {
187746,
187747,
},
["Blandón del Despertar"] = {
187748,
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Trash Event Stalker Grow"] = {
187758,
},
["Golpeado"] = {
187762,
1236781,
},
["Caída lenta."] = {
187763,
196453,
219572,
220485,
},
["Canalización de las Sombras 2"] = {
187764,
},
["Soltar vela"] = {
187765,
},
["Visiones de pesadilla"] = {
187767,
218533,
218534,
218543,
218546,
},
["Invocar fantasma vrykul"] = {
187771,
},
["Soy una lanza del Señor del Trueno"] = {
187772,
},
["A Hunter at Heart: Quest Complete"] = {
187774,
},
["Misil de tormento"] = {
187775,
352632,
353045,
},
["Resucitado"] = {
187777,
212051,
412468,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["Convicción del aspirante"] = {
187780,
},
["Invocar vehículo de lanza"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Neutral a Kurenai"] = {
187786,
},
["Fortaleza: astillero, nivel 2"] = {
187787,
},
["Fortaleza: astillero, nivel 3"] = {
187788,
},
["Nova de Pirofrío"] = {
187789,
},
["Haz de cárcel"] = {
187790,
187796,
},
["Sosteniendo una lanza"] = {
187792,
205449,
},
["Descongelar catapultas"] = {
187794,
},
["Evento - Iniciar pelea de amuleto"] = {
187795,
},
["Evento - Terminar pelea de amuleto"] = {
187799,
},
["Ir a gesta prototipo"] = {
187803,
},
["Chosen Visual"] = {
187804,
},
["Carga iracunda"] = {
187814,
187815,
},
["Recogiendo cordón de cadenas"] = {
187817,
},
["Romper olla"] = {
187820,
},
["Escena: Explorador demonio en la tumba"] = {
187822,
187823,
},
["Tregua"] = {
187825,
},
["Bendición de Ashildir"] = {
187826,
},
["Invocar a Ashildir"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Invocar taxi Nathanos 2"] = {
187838,
},
["Summon Levitate Bunny"] = {
187860,
192666,
192667,
228702,
},
["Shared Fate - Clear Auras"] = {
187861,
},
["Item - LFR T18 Leather Tank 4P Bonus"] = {
187862,
},
["Item - LFR T18 Leather Melee DPS 4P Bonus"] = {
187863,
},
["Item - Death Knight T18 Unholy 2P Bonus"] = {
187865,
},
["Item - Death Knight T18 Unholy 4P Bonus"] = {
187866,
},
["Invocar taxi Nathanos 3"] = {
187867,
},
["Item - Death Knight T18 Frost 2P Bonus"] = {
187868,
},
["Taxi Path Cosmetics"] = {
187869,
},
["Item - Death Knight T18 Frost 4P Bonus"] = {
187870,
},
["Item - Death Knight T18 Blood 2P Bonus"] = {
187872,
},
["Item - Death Knight T18 Blood 4P Bonus"] = {
187873,
},
["Relámpago estruendoso"] = {
187874,
187878,
193730,
195592,
217856,
333964,
420301,
451456,
1252415,
1252433,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["Mirada vacía"] = {
187879,
},
["Cosmético de Haz de las Sombras 2"] = {
187882,
},
["Rayo despampanante"] = {
187892,
432989,
},
["Estela congelada"] = {
187894,
201142,
},
["Colapso catastrófico"] = {
187896,
187897,
337336,
337337,
},
["Vara despampanante"] = {
187935,
},
["Prerrequisito de fase de bóveda"] = {
187962,
},
["Ensuciar"] = {
187964,
},
["Disparo cosmético"] = {
187966,
},
["Monstruosidad enloquecida"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["Deslumbrado"] = {
187973,
187982,
285059,
},
["Puntuación de Vara despampanante"] = {
187974,
},
["Dummy"] = {
187975,
192169,
195657,
197411,
205173,
205669,
205670,
205671,
207034,
226925,
226926,
226928,
227962,
244411,
244452,
244459,
244492,
244537,
251508,
252002,
257958,
258795,
259304,
279331,
279334,
279338,
279339,
279343,
279344,
279345,
279346,
279348,
279350,
279351,
279352,
279354,
279355,
279356,
279357,
279417,
279418,
279419,
279420,
279421,
279422,
279424,
279425,
279428,
279429,
279431,
279432,
285509,
288264,
289824,
289825,
289826,
289827,
289828,
289829,
289830,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
290192,
290193,
290854,
296338,
296677,
310776,
314065,
317127,
317251,
319084,
319097,
319335,
320000,
320598,
357308,
357309,
357310,
357311,
357312,
357313,
357314,
357315,
357316,
357317,
365628,
370118,
370609,
391633,
427218,
464773,
1219326,
},
["Listo para olvidar crédito"] = {
187977,
},
["Busca los fragmentos - Abortar limpieza"] = {
187978,
},
["Tamaño de Vara despampanante"] = {
187980,
},
["Magnetita cargada"] = {
187985,
187987,
187988,
280633,
280634,
404669,
},
["Portal destructor"] = {
187993,
},
["Destruir vela"] = {
188001,
},
["Grito brutal"] = {
188004,
188012,
},
["Aura de vela de pesadilla"] = {
188005,
},
["Rebote arcano"] = {
188006,
196028,
210817,
371666,
1223800,
1223801,
},
["Invocar taxi Nathanos 4"] = {
188007,
},
["Estallido del Guardarrunas"] = {
188009,
},
["Latinefasto"] = {
188011,
188125,
188505,
188512,
213447,
230403,
},
["Poción de sanación ancestral"] = {
188016,
188297,
188299,
188300,
},
["Poción de maná ancestral"] = {
188017,
188301,
188302,
188303,
},
["Poción de rejuvenecimiento ancestral"] = {
188018,
188304,
188305,
188306,
},
["Jarabe de magia pura"] = {
188019,
188151,
188152,
188153,
188155,
188178,
188227,
188307,
188308,
188309,
188854,
188856,
},
["Elixir Sylvan"] = {
188020,
188310,
188311,
188312,
},
["Elixir de avalancha"] = {
188021,
188313,
188314,
188315,
188414,
188416,
},
["Corona de Hielo - Marca de Mograine"] = {
188022,
},
["Poción de soplo aéreo"] = {
188024,
188319,
188320,
188321,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["Piedra de alquimista infernal"] = {
188026,
188322,
188323,
188324,
237235,
},
["Poción de gracia letal"] = {
188027,
188325,
188326,
188327,
208646,
208653,
},
["Poción de la guerra antigua"] = {
188028,
188328,
188329,
188330,
233150,
},
["Poción inalterable"] = {
188029,
188331,
188332,
188333,
},
["Poción de torrente ley"] = {
188030,
188334,
188335,
188336,
},
["Frasco del pacto susurrado"] = {
188031,
188337,
188338,
188339,
},
["Vestido cosmético - Havi"] = {
188032,
},
["Frasco del séptimo demonio"] = {
188033,
188340,
188341,
188342,
},
["Frasco de los ejércitos interminables"] = {
188034,
188343,
188344,
188345,
},
["Frasco de las diez mil cicatrices"] = {
188035,
188346,
188347,
188348,
},
["Caldero de espíritus"] = {
188036,
188115,
188349,
188350,
188351,
},
["Summon Taldath"] = {
188037,
189977,
},
["Brillo estelar"] = {
188038,
},
["Jarro pútrido"] = {
188039,
188040,
223799,
},
["Bendición sondaluz"] = {
188042,
201948,
},
["Empapado de agualuna"] = {
188044,
188066,
},
["Misil hada"] = {
188046,
},
["Derribo de dragón"] = {
188047,
},
["Demon Interrogation: Master Aura"] = {
188049,
},
["Summon Spikes Scene"] = {
188050,
},
["Bendición Sondaluz"] = {
188051,
},
["Enviar evento de inicio de prueba"] = {
188052,
},
["Generic Quest Zone-Specific 23 Invisibility"] = {
188055,
},
["Tormenta caótica permitida"] = {
188062,
},
["Completar prueba"] = {
188064,
},
["Tomando las armas"] = {
188067,
188068,
188074,
},
["Visual de Orbe de destrucción"] = {
188069,
},
["Destrucción vil"] = {
188072,
204452,
204453,
204876,
204878,
220501,
},
["Estallido dimensional"] = {
188073,
},
["Reunir médula"] = {
188077,
},
["Mano codiciosa"] = {
188078,
188082,
188088,
229022,
229023,
236751,
},
["Lunala hada"] = {
188083,
},
["Tiburón abandonado"] = {
188084,
188094,
188096,
},
["Tejido infernal"] = {
188085,
188087,
},
["Bendición feérica"] = {
188086,
345773,
},
["Gracia mortal"] = {
188091,
},
["Golpe vil potenciado"] = {
188092,
418464,
},
["Impacto de Salto con escudo"] = {
188093,
},
["Vara deslumbrante"] = {
188095,
},
["Salto con escudo"] = {
188097,
188098,
},
["Heridas fatales"] = {
188099,
287672,
},
["Generar - Explosión de naturaleza"] = {
188102,
},
["Explosión localizada"] = {
188104,
188106,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["Forja profana"] = {
188108,
},
["Sobrecogimiento dimensional"] = {
188109,
},
["Cementerio Cresta Cuervo"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["Frasco de espíritu"] = {
188116,
},
["Tyrande Susurravientos"] = {
188117,
},
["Demon Interrogation: Result 1"] = {
188118,
},
["Demon Interrogation: Result 2"] = {
188119,
},
["Demon Interrogation: Result 3"] = {
188120,
},
["End Scene"] = {
188121,
},
["Demon Interrogation: Result 4"] = {
188122,
},
["Llamas de los caídos"] = {
188154,
188161,
188167,
188170,
188171,
},
["Tajo abrasador bloqueado"] = {
188157,
},
["Patada de mula"] = {
188165,
188166,
},
["Ascua repentina"] = {
188168,
},
["Fragmentos afilados"] = {
188169,
188207,
197920,
209718,
},
["Foco personal"] = {
188172,
},
["Interacción de Señor del Terror sangrante"] = {
188174,
},
["Foco de luz personal"] = {
188175,
},
["Dominar voluntad"] = {
188177,
},
["Barra de tempestad"] = {
188179,
},
["Paso sombrío"] = {
188181,
188185,
205094,
205095,
254993,
},
["Sylvanas - Conversación - 03"] = {
188184,
},
["Control de tempestad disminuyendo"] = {
188186,
},
["Disminución de Poder de tempestad"] = {
188187,
},
["Incremento de Poder de tempestad"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Pista 3"] = {
188193,
},
["Silla de champiñón de cueva"] = {
188194,
},
["Pista 3: Kill Credit"] = {
188195,
},
["Collision Area Trigger"] = {
188197,
200116,
200126,
},
["Item - Hunter T18 Survival 2P Bonus"] = {
188198,
},
["Item - Hunter T18 Survival 4P Bonus"] = {
188199,
},
["Item - Hunter T18 Beast Mastery 2P Bonus"] = {
188200,
},
["Item - Hunter T18 Beast Mastery 4P Bonus"] = {
188201,
},
["Security Panel Credit"] = {
188203,
},
["Médula cosechada"] = {
188209,
},
["Cauterización vil"] = {
188213,
},
["Choque de tormenta"] = {
188214,
381530,
396206,
1246210,
1262602,
1278253,
},
["Jaina Valiente"] = {
188217,
283992,
},
["Lanzamiento de médula"] = {
188218,
188219,
},
["Lanzar cajón explosivo"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["Impacto de cajón explosivo"] = {
188223,
},
["Haz de lava vil"] = {
188225,
205118,
},
["Un casco vikingo pequeño"] = {
188226,
},
["Gorro de Barbaférrea"] = {
188228,
},
["Salpicadura de agua (Auto)"] = {
188229,
},
["Un sudario ninja pequeño"] = {
188230,
},
["Residuo vil"] = {
188231,
221676,
221680,
1214079,
},
["Espada de la verdad"] = {
188232,
188233,
188377,
},
["Foco leve"] = {
188234,
},
["Mod escama 125%"] = {
188236,
},
["Canalizar rayo vil"] = {
188237,
},
["Un yelmo de placas pequeño"] = {
188239,
},
["Un sombrero pirata pequeño"] = {
188241,
},
["Iniciar gesta Las gujas de guerra de Kil'Jaeden"] = {
188242,
},
["Aclamación de Diablo"] = {
188243,
},
["Destrucción de Fuego infernal"] = {
188248,
},
["Seguidor: Altruis el Sufridor"] = {
188249,
},
["Reservas de munición"] = {
188250,
},
["Escáner aéreo automatizado"] = {
188251,
},
["Cuarteles adicionales"] = {
188253,
},
["Lanzador de humo vil"] = {
188254,
},
["Almacén de comida"] = {
188255,
},
["Catalejo fantasmal"] = {
188256,
},
["Estabilizador interno giroscópico"] = {
188257,
},
["Cortador de hielo"] = {
188258,
},
["Tanques de combustible nitro"] = {
188259,
},
["Minas ruidosas Q-43"] = {
188260,
},
["Tripulación salada"] = {
188261,
},
["Campo de amplificación sónica"] = {
188262,
},
["Timón de hierro genuino"] = {
188263,
},
["Red de pesca Tuskarr"] = {
188264,
},
["Inhundible"] = {
188265,
},
["Módulo de recuperación de restos"] = {
188266,
},
["Golpe de carga"] = {
188269,
},
["Chirrido amargo"] = {
188270,
},
["Cosmética de fantasma"] = {
188272,
290565,
326088,
332899,
336751,
425486,
431487,
},
["Usados por Rangari vil Anaara para no tener que volver a usar sigilo"] = {
188274,
},
["Disparo espectral"] = {
188279,
},
["Sylvanas Brisaveloz"] = {
188280,
},
["Sanación de la sacerdotisa"] = {
188285,
1307233,
},
["Príncipe Arthas Menethil"] = {
188289,
},
["Estocada etérea"] = {
188291,
},
["Bomba de Fuego reforzada"] = {
188293,
188294,
},
["Chorro de pantano muerto"] = {
188295,
},
["Llamar sangre del viento"] = {
188296,
},
["Brebajeskaggl"] = {
188316,
188317,
188318,
},
["Haz de Bosqueputre"] = {
188354,
},
["Dark Revelations: Summon Stellagosa Ride"] = {
188358,
},
["Objetivo de Cauterización vil"] = {
188359,
},
["Aura de las Sombras"] = {
188360,
},
["Create Shipment - Shipyard - Transport - Both - Tutorial"] = {
188361,
},
["Shhhhhh..."] = {
188363,
},
["Trampa de escoria"] = {
188364,
188367,
188373,
188376,
},
["Aura de Fuego"] = {
188366,
},
["Energizar Tempestad"] = {
188372,
},
["Durotan habla"] = {
188374,
},
["Control de tempestad incrementando"] = {
188379,
},
["Aura de la verdad"] = {
188381,
},
["Maladaar habla"] = {
188382,
},
["Charco de la verdad"] = {
188383,
},
["Summon Altruis the Sufferer"] = {
188388,
188415,
},
["Pelota"] = {
188390,
393253,
},
["Summon Nethrandamus"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["Desenfreno desquiciado"] = {
188394,
188396,
188399,
},
["Fogata llama vil"] = {
188401,
188409,
},
["Gesta Lanza las Hojas del Príncipe Caído "] = {
188406,
},
["Provocar doncella escudera"] = {
188407,
},
["Invocar holograma de Cresta Cuervo"] = {
188412,
},
["Montar grifo de asalto"] = {
188417,
},
["Summon Altruis"] = {
188418,
188419,
188458,
188460,
188472,
188522,
188710,
188825,
},
["Pechera de Fuego infernal"] = {
188421,
},
["Guantes de Fuego infernal"] = {
188422,
},
["Yelmo de Fuego infernal"] = {
188423,
},
["Piernas de Fuego infernal"] = {
188425,
},
["Sobrehombros de Fuego infernal"] = {
188426,
},
["Distintivo de Fuego infernal"] = {
188427,
},
["Suelta al águila"] = {
188432,
},
["Agujero de vórtice de sombras"] = {
188433,
},
["Águila atrapada"] = {
188434,
},
["Allari the Souleater: Scythe of Souls Beam"] = {
188437,
},
["Onda de realidad"] = {
188441,
},
["Trago con rifle"] = {
188442,
},
["Tenazario masivo"] = {
188446,
},
["Patear carpa"] = {
188447,
196798,
296563,
},
["Toque vil llameante"] = {
188448,
188450,
},
["Explosión infernal"] = {
188449,
202661,
215354,
394426,
438447,
},
["Controlador abisal"] = {
188451,
},
["Distracción revoloteante"] = {
188453,
275769,
340674,
},
["11º aniversario de WoW"] = {
188454,
},
["Caparazón espinoso"] = {
188456,
456124,
},
["Fragmentar muerte"] = {
188457,
},
["Liberar prisionero 3"] = {
188463,
},
["Criatura: Forma de vuelo épica (NE)"] = {
188464,
},
["Rociador de insectos"] = {
188465,
188466,
190419,
190420,
201854,
201857,
204482,
204484,
},
["Poder de la Luna de Sangre"] = {
188467,
},
["Marca del Control abisal"] = {
188468,
},
["Tormenta de espinas"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["Infección vil"] = {
188479,
188482,
188483,
},
["Invocar larvas enemigas"] = {
188481,
188487,
190421,
},
["Enfermedad vil"] = {
188484,
},
["Canalización vil"] = {
188485,
195898,
214820,
215282,
228243,
229992,
230001,
230860,
232325,
232501,
233324,
234145,
234149,
236484,
237587,
237692,
237706,
237888,
240638,
241024,
242061,
242679,
243513,
244481,
245270,
245915,
247596,
248541,
249157,
249172,
249179,
251154,
253390,
255246,
418037,
},
["Explosión vil pesada"] = {
188488,
},
["Cántico de cólera"] = {
188489,
188491,
389275,
389276,
},
["Fauce rancia"] = {
188492,
188493,
188494,
205549,
205609,
215404,
215405,
},
["Invocar taxi de murciélago de invasión"] = {
188497,
188540,
},
["Visión espectral"] = {
188501,
199461,
199490,
202688,
214175,
215725,
220239,
220243,
233028,
320379,
1251417,
1251707,
1268900,
},
["Summon Allari"] = {
188502,
188518,
188688,
188689,
188708,
188814,
189978,
189979,
189980,
},
["Jabalí vil"] = {
188507,
},
["Dispel Jarod Summon Aura"] = {
188509,
},
["Machaque de Graggra"] = {
188510,
188511,
188516,
},
["Peste explosiva"] = {
188515,
188574,
},
["Brillo refrescante"] = {
188519,
},
["Pasiva de Tótem de terremoto"] = {
188524,
},
["Summon Illidari"] = {
188527,
188528,
188529,
188690,
188691,
},
["Kick Carp Kill Credit"] = {
188532,
296564,
},
["Hexing Harpies: Hexbag Explosion"] = {
188535,
},
["Meeting With the Queen: Ritual Complete"] = {
188539,
},
["Destructor de PNJ"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["Eredar Summoner: Fel Channel Omni"] = {
188560,
},
["Prisión del alma"] = {
188567,
188568,
188573,
188609,
188873,
193125,
193166,
241207,
241208,
},
["Black Rook Micro Boss Health Dummy 01"] = {
188569,
},
["¡Volcar!"] = {
188570,
},
["Locura desatada"] = {
188571,
188578,
188605,
188612,
188619,
},
["Black Rook Micro Boss Fight Dummy"] = {
188572,
},
["Efecto de pasivo de amenaza de PNJ"] = {
188581,
},
["Pasivo de amenaza de PNJ"] = {
188582,
},
["Invocar a Jale Crin de Río"] = {
188583,
},
["Pielquemada"] = {
188587,
},
["Elemental de Fuego"] = {
188592,
198067,
},
["Aguja de Zan Mannoroth"] = {
188611,
},
["Elemental de Tierra"] = {
188616,
198103,
235429,
},
["Protección de objetivo"] = {
188617,
},
["Nacimiento de visión de pesadilla"] = {
188620,
},
["Cosmético de Venganza"] = {
188621,
},
["Corrompe la espesura"] = {
188622,
},
["Cosmético de Velhari"] = {
188623,
},
["Tajo pesado"] = {
188625,
189869,
257287,
257288,
257289,
257292,
279760,
279761,
279762,
279763,
1213140,
1213141,
},
["Black Rook Micro Boss Fight Conversation 02"] = {
188628,
},
["Black Rook Micro Boss Fight Conversation 03"] = {
188631,
},
["Consistencia"] = {
188632,
194286,
201259,
},
["Escudo de entrenamiento vrykul"] = {
188635,
},
["Destruir los huesos"] = {
188639,
},
["Aspecto de fuerza de la tierra"] = {
188647,
},
["Oleada de Fuego de Tótem de tempestad"] = {
188650,
188653,
},
["Voz estrepitosa"] = {
188651,
},
["Fijación periódica"] = {
188654,
},
["Encuentra a Maiev"] = {
188657,
188684,
},
["Antes de que nos invadan: teletransporte de la reina de linaje Tyranna"] = {
188658,
},
["Seguidor: Allari la Comealmas"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["Hambre eterna"] = {
188666,
203462,
208985,
216758,
270212,
270361,
337381,
1268903,
},
["Acometida vil"] = {
188669,
192611,
195072,
197922,
197923,
199737,
200879,
202817,
202829,
208101,
223107,
223109,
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
["Flagelo tormentoso"] = {
188671,
},
["Blindaje reflector"] = {
188672,
203234,
},
["Tormento de pesadilla"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["Agua de la espesura"] = {
188674,
},
["Destilado elemental"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["Tenacidad imparable"] = {
188692,
},
["Ráfaga vil apocalíptica"] = {
188693,
188703,
190651,
},
["Eye On the Prize: Doomguard Eradicator's Soul"] = {
188695,
},
["Almizcle de murciélago"] = {
188696,
},
["Sombras mortales"] = {
188700,
340092,
341202,
350964,
},
["Niño indígena tauren flotante"] = {
188702,
},
["Invocar Protector de hierbas de Tanaan"] = {
188705,
},
["Forcecast Summon Tanaan Herb Protector"] = {
188706,
},
["Canalización de las Sombras 2 Grande"] = {
188711,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["Guardaespaldas Mechanegra"] = {
188713,
188716,
},
["Invocar a Addie"] = {
188720,
194936,
194964,
194977,
},
["Addie está cerca"] = {
188723,
194937,
194963,
194978,
},
["Invocando diablillo"] = {
188728,
188803,
188804,
188805,
188806,
188807,
188808,
188809,
188810,
188811,
188812,
},
["Carpa"] = {
188729,
188740,
281597,
304618,
},
["Cohetes despiadados"] = {
188732,
188733,
460587,
},
["Traje mecánico"] = {
188739,
392357,
392361,
},
["Tesoros de Altamontaña"] = {
188741,
},
["Aura de prueba de carpa"] = {
188742,
},
["Test Black Out Screen"] = {
188743,
},
["Cosmetic - Structure Explosion"] = {
188744,
},
["Bombas furiosas"] = {
188747,
188765,
},
["Chequeo de área de carpa"] = {
188748,
262756,
},
["Cosmetic - Citadel Explosion Missiles"] = {
188751,
},
["Esencia destilada de Zanzil"] = {
188755,
188756,
},
["Cosmetic - Structure Explosion Nova"] = {
188760,
},
["Quebrantador de voluntades"] = {
188763,
237585,
253624,
322823,
323024,
323026,
1264367,
1296733,
},
["Rastreador ensangrentado"] = {
188767,
},
["Descarga de relámpagos de tempestad"] = {
188768,
},
["Tomador de vela"] = {
188769,
},
["Bonificación de Tanaan"] = {
188772,
},
["Lob-omba sumergida"] = {
188773,
188777,
},
["Poder de los vrykul"] = {
188778,
188783,
189041,
189046,
},
["Premonición"] = {
188779,
428924,
443056,
450796,
},
["Eyir Visual Effect"] = {
188780,
},
["Caja aérea P4"] = {
188781,
},
["Invocar perseguidores de gárgolas"] = {
188785,
188786,
},
["Levantando"] = {
188791,
215338,
386543,
409298,
419911,
424527,
445460,
1225014,
1233793,
},
["Cancelar las marcas del Cazador de la noche"] = {
188797,
188798,
},
["Forzar alquimia"] = {
188799,
},
["Transmutación salvaje"] = {
188800,
188801,
188802,
224505,
224506,
},
["Visión de Syndrelle"] = {
188817,
},
["Esposas de las Sombras"] = {
188818,
},
["Invocar mascota de cazador"] = {
188819,
189436,
193916,
},
["[TEMP]Inferno Peak: Fel Lava Pillar Cosmetic"] = {
188827,
},
["Buscatesoros"] = {
188830,
188843,
188844,
},
["Sadismo [Efectos de PH]"] = {
188831,
},
["Rugido depredador"] = {
188833,
},
["Megalomanía [Efectos de PH]"] = {
188835,
},
["Efectos secundarios del brebaje de champiñón"] = {
188840,
192489,
},
["Objeto potenciador"] = {
188845,
189832,
189833,
},
["Masoquismo [Efectos de PH]"] = {
188846,
188848,
},
["Engendro salpicado de sangre"] = {
188847,
},
["Pánico [Efectos de PH, ícono de PH]"] = {
188849,
},
["Lamento desgarrador"] = {
188851,
},
["Sombras devoradoras"] = {
188858,
},
["Guarida de Neltharion"] = {
188860,
219727,
},
["Portal a mundo de la Legión"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["Aura fantasmal"] = {
188874,
227526,
230196,
236752,
1286911,
},
["Invocar a Theryssia: Lanzamiento de IA"] = {
188877,
},
["Invocar acechador de almas voraz"] = {
188890,
188891,
},
["Bombarrayo"] = {
188892,
},
["Invocar Mecanoamigo"] = {
188897,
},
["Barco de mando cosmético"] = {
188899,
201057,
207004,
213496,
217825,
},
["Artillería vil"] = {
188901,
188902,
192942,
192946,
192964,
207540,
207541,
212437,
223951,
225717,
225718,
228701,
232425,
232435,
233944,
233945,
241973,
},
["Adaptar"] = {
188903,
264702,
274072,
274073,
274075,
274076,
274079,
},
["Carnada de pez Furia bocavil"] = {
188904,
},
["Critter Kill Credit"] = {
188906,
},
["Golpe aterrador"] = {
188907,
252027,
},
["Invocar vigías de la cosecha"] = {
188910,
},
["Fuego Cuerno del Cielo"] = {
188911,
188914,
},
["Eliminar visión de Syndrelle"] = {
188915,
},
["Invocar vigía de la cosecha"] = {
188916,
188917,
},
["Sostener pistola"] = {
188921,
188943,
275018,
},
["Teletransporte al Bastión Almavil"] = {
188922,
210920,
},
["Mordedura de inmolación"] = {
188924,
},
["Rayo de tormento"] = {
188927,
},
["Catalizador de caldera"] = {
188932,
188956,
188990,
188991,
188994,
189007,
},
["CastSpellAnimTest - ShaSpellPrecastBoth - ShaSpellCastBothFront"] = {
188935,
},
["Paso del Vacío volátil"] = {
188939,
224179,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["Bomba de caos"] = {
188944,
188945,
189054,
189119,
189120,
189122,
189642,
189643,
189644,
189702,
189703,
189704,
189712,
189716,
189719,
190205,
190234,
190263,
200819,
200820,
205726,
216812,
},
["CastSpellAnimTest - ShaSpellCastBothFront"] = {
188952,
},
["Quest Shadowsong Reunion Summon Maiev"] = {
188954,
},
["Quest Shadowsong Reunion Summon Jarod"] = {
188955,
},
["6.2 Raid Bonus Roll Loot - Boss 01"] = {
188958,
},
["6.2 Raid Bonus Roll Loot - Boss 02"] = {
188959,
},
["6.2 Raid Bonus Roll Loot - Boss 03"] = {
188960,
},
["6.2 Raid Bonus Roll Loot - Boss 04"] = {
188961,
},
["6.2 Raid Bonus Roll Loot - Boss 05"] = {
188962,
},
["6.2 Raid Bonus Roll Loot - Boss 06"] = {
188963,
},
["6.2 Raid Bonus Roll Loot - Boss 07"] = {
188964,
},
["6.2 Raid Bonus Roll Loot - Boss 08"] = {
188965,
},
["6.2 Raid Bonus Roll Loot - Boss 09"] = {
188966,
},
["6.2 Raid Bonus Roll Loot - Boss 10"] = {
188967,
},
["6.2 Raid Bonus Roll Loot - Boss 11"] = {
188968,
},
["6.2 Raid Bonus Roll Loot - Boss 12"] = {
188969,
},
["6.2 Raid Bonus Roll Loot - Boss 13"] = {
188970,
},
["6.2 Raid Bonus Roll Loot - World Boss 01"] = {
188971,
},
["6.2 Raid Bonus Roll Prompt - Boss 01"] = {
188972,
},
["6.2 Raid Bonus Roll Prompt - Boss 02"] = {
188973,
},
["6.2 Raid Bonus Roll Prompt - Boss 03"] = {
188974,
},
["6.2 Raid Bonus Roll Prompt - Boss 04"] = {
188975,
},
["6.2 Raid Bonus Roll Prompt - Boss 05"] = {
188976,
},
["6.2 Raid Bonus Roll Prompt - Boss 06"] = {
188977,
},
["6.2 Raid Bonus Roll Prompt - Boss 07"] = {
188978,
},
["6.2 Raid Bonus Roll Prompt - Boss 08"] = {
188979,
},
["6.2 Raid Bonus Roll Prompt - Boss 09"] = {
188980,
},
["6.2 Raid Bonus Roll Prompt - Boss 10"] = {
188981,
},
["6.2 Raid Bonus Roll Prompt - Boss 11"] = {
188982,
},
["6.2 Raid Bonus Roll Prompt - Boss 12"] = {
188983,
},
["6.2 Raid Bonus Roll Prompt - Boss 13"] = {
188984,
},
["6.2 Raid Bonus Roll Prompt - World Boss 01"] = {
188985,
},
["Aura de Ojo infalible"] = {
188988,
},
["Actualizar Pistas de bomba"] = {
188992,
},
["Alma exhausta"] = {
188998,
},
["Explosión de campamento DH"] = {
189002,
},
["Eyir - Teletransporte"] = {
189005,
},
["Eyir Teleport Trigger"] = {
189006,
},
["Explosión de trabuco"] = {
189011,
189021,
},
["Revisar Cringris"] = {
189014,
},
["Revisar Sylvanas"] = {
189015,
},
["El secreto del moco"] = {
189016,
},
["Cosmetic Main Hand"] = {
189028,
},
["Combate de Cringris"] = {
189033,
},
["Agonía de Escarcha potenciada por Ner'zhul"] = {
189034,
},
["Alfanje con púas"] = {
189035,
},
["Sombreros lunares purificados"] = {
189036,
},
["Trampa de sigilo"] = {
189039,
189050,
},
["Maldición de los profanados"] = {
189040,
},
["Caparazón inestable"] = {
189552,
426351,
},
["Gronnito Sangre vil del Gladiador salvaje"] = {
189043,
},
["Gronnito Sangre vil del Gladiador belicista"] = {
189044,
},
["Scene Trigger"] = {
189045,
},
["Fase de Sombra vil"] = {
189047,
},
["Muerte de Cringris"] = {
189051,
},
["Golpe desvanecedor"] = {
189052,
},
["Disparar a Cringris"] = {
189058,
190054,
},
["Escamas de la tierra"] = {
189059,
189064,
203559,
},
["Fellust"] = {
189061,
},
["Grito del olvidado"] = {
189068,
},
["Oscuridad enceguecedora"] = {
189071,
189072,
189073,
},
["Reuniendo vórtice"] = {
189078,
},
["Machaca y azota"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
213208,
},
["Frío como el hielo"] = {
189080,
241554,
242100,
242151,
245025,
245026,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["Radio de explosión"] = {
189086,
1248016,
},
["Ceficida"] = {
189089,
},
["Ambidextrismo"] = {
189092,
284135,
341542,
381822,
},
["Superpotenciado"] = {
189097,
},
["Otorga puntos de invasión según la salud máxima"] = {
189103,
},
["Mochila visual"] = {
189107,
219748,
},
["Tajo amargo"] = {
189108,
},
["Almas"] = {
189113,
189115,
},
["Golpe acrobático"] = {
189116,
189121,
},
["Alma veloz"] = {
189117,
},
["Teletransportar guerrero a pesadilla"] = {
189125,
},
["Pesadilla de amuleto"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["Teletransportar guerrero de regreso a amuleto"] = {
189130,
},
["Resistiendo"] = {
189131,
},
["Aura activa de fuente de poder de la Legión"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["Nada más que las botas"] = {
189144,
},
["Malo hasta la médula"] = {
189147,
},
["Crear detonador"] = {
189152,
},
["Lanzamiento de IA: Leyendo"] = {
189153,
},
["Hielo en la sangre"] = {
189154,
},
["Llanto mortal"] = {
189157,
194684,
},
["Muros"] = {
189161,
},
["Aura de proximidad de nave"] = {
189162,
},
["Muerte del invierno"] = {
189164,
287250,
287254,
289959,
},
["Despawn Structure"] = {
189167,
},
["Viento supresor"] = {
189168,
},
["El sonido de lo inevitable"] = {
189173,
},
["Disparar barril de peste"] = {
189176,
},
["Legion Kill Bar"] = {
189177,
},
["Sostener barril de peste"] = {
189178,
217948,
},
["Bola de espejos"] = {
189180,
204917,
},
["Levántate y sirve"] = {
189181,
},
["Tótem de los vientos"] = {
189182,
},
["Alma gélida"] = {
189184,
204957,
204959,
},
["Espadas cristalinas"] = {
189186,
205159,
205160,
205164,
205165,
214838,
243122,
},
["Espada del alma"] = {
189188,
},
["Logística mejorada"] = {
189189,
},
["Ver al Profesor Palin trabajando"] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["¡MUY PRONTO!"] = {
189196,
189220,
},
["Hojas saltarinas"] = {
189200,
189216,
},
["Ward Beam"] = {
189204,
189206,
189299,
189645,
200975,
},
["Acuerdo comercial: Desterrados Arakkoa"] = {
189205,
},
["Error con el portal"] = {
189207,
},
["BOT - Estadísticas - Armadura"] = {
189208,
},
["Visual de Portal a Draenor"] = {
189211,
},
["Invocar Portal a Draenor"] = {
189212,
},
["Encounter Botanist TRACKING"] = {
189214,
},
["Cubierta de Teletransportarse fuera"] = {
189221,
},
["Fase del Valle Plumaoscura"] = {
189224,
},
["Pájaro de fuego"] = {
189227,
},
["Visual de alma"] = {
189229,
},
["Armadura fantasmal"] = {
189231,
},
["Mundo - Cancelar todas las escenas con efectos de cámara"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["Disparo de ballesta"] = {
189241,
194155,
260094,
260095,
260144,
},
["Cuerno de Havi"] = {
189244,
},
["Reiniciar trampa"] = {
189249,
189253,
},
["Merodeador de la montaña"] = {
189252,
235519,
239577,
},
["Baba necrótica"] = {
189255,
332902,
332952,
332953,
332954,
332956,
343050,
},
["Epílogo"] = {
189256,
210742,
},
["Cosmético de Esencia torturada"] = {
189257,
},
["Mayal amplio"] = {
189259,
189262,
},
["Alma hendida"] = {
189260,
247444,
434424,
},
["Enter the Illidari: Ashtongue - Play Scene"] = {
189261,
},
["Inhalación masiva"] = {
189264,
},
["Obelisco primigenio corrupto"] = {
189269,
189428,
},
["Frenesí de Cringris"] = {
189270,
189271,
189630,
},
["Invocar taxi de murciélago"] = {
189272,
189273,
190387,
190388,
190440,
190441,
190444,
190445,
190451,
190452,
190460,
190461,
190474,
190475,
194694,
194782,
194800,
194801,
194930,
194931,
194932,
194933,
197187,
197188,
197189,
197190,
197192,
197193,
197194,
197195,
197271,
197272,
197274,
197275,
197511,
197512,
197528,
197529,
197530,
},
["Iniciar gestaLegado del Rompehielo"] = {
189274,
},
["Abrasacielos en picada"] = {
189275,
},
["Aura de Control de PNJ."] = {
189283,
},
["Escombros infernales"] = {
189285,
189286,
},
["Grind"] = {
189287,
},
["Furia de la Legión"] = {
189291,
},
["Príncipe Malchezaar"] = {
189296,
},
["Sátiro Illidari"] = {
189297,
},
["Can del averno sañoso"] = {
189298,
},
["Rey de la selva"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["Fragmento de Cyrukh"] = {
189357,
},
["Burning Blade"] = {
189363,
},
["Gronnito Puño de carbón"] = {
189364,
},
["Mente rápida"] = {
189375,
},
["Medallón de la Legión"] = {
189389,
},
["Convertir en petróleo"] = {
189419,
},
["Convertir en conquista"] = {
189420,
190471,
},
["Invocar tentáculo del vacío"] = {
189422,
},
["[DND] Launch"] = {
189423,
},
["Ola explosiva masiva potenciada"] = {
189424,
},
["No-creación"] = {
189426,
189427,
},
["Interrumpiendo"] = {
189435,
291253,
305219,
305220,
305221,
305222,
374424,
421241,
},
["Marcador de mina de la fortaleza"] = {
189437,
},
["Velas"] = {
189438,
},
["Invocar esquife del capitán"] = {
189439,
},
["Custodio"] = {
189441,
},
["Saber Visual Aura"] = {
189442,
},
["Actual"] = {
189443,
189458,
},
["Hielo cortante"] = {
189445,
189487,
189510,
211067,
232659,
232660,
232661,
},
["Fuente de sueños"] = {
189446,
210743,
210832,
},
["Legion - Spawn from Portal"] = {
189447,
},
["Reverberaciones de Pesadilla"] = {
189448,
},
["Clon soñador Aborb"] = {
189449,
},
["Dardo soplado"] = {
189453,
246146,
},
["Tesoro pequeño"] = {
189461,
},
["Invocar tesoro pequeño"] = {
189462,
189485,
},
["En el terreno de juego de Sanguino"] = {
189465,
},
["Revelación de Varedis Almavil"] = {
189475,
189501,
},
["Sueños retorcidos"] = {
189479,
189625,
},
["Invocar Pelofirme"] = {
189481,
},
["Mazo de la Tirana"] = {
189489,
189493,
},
["Invocar infernal impresionante"] = {
189491,
189494,
189495,
},
["Ola enorme"] = {
189492,
},
["No serás marcado por Lanza explosiva"] = {
189496,
189765,
},
["Addie Speaks: Cave"] = {
189499,
},
["Machaque ogron"] = {
189500,
},
["Burning Fire"] = {
189518,
},
["Las Espadas Gemelas del Falsario"] = {
189523,
189524,
189525,
189916,
201010,
201012,
},
["Cólera del Falsario"] = {
189527,
},
["Ruina de alma"] = {
189531,
},
["Quemar alma"] = {
189532,
189946,
213398,
253599,
253600,
253601,
254959,
385899,
387626,
},
["Campo de siembra"] = {
189542,
},
["Visual de Estandarte"] = {
189543,
},
["Erupción de alma"] = {
189545,
189546,
205101,
205102,
236158,
236160,
266187,
270617,
340683,
},
["Espíritu devorador"] = {
189551,
},
["Dolor consumidor"] = {
189554,
189555,
},
["Hendimiento vampírico"] = {
189557,
198894,
},
["Bolsa de comida para ardillas de Skolleador"] = {
189561,
189656,
189837,
},
["Sopor"] = {
189564,
189565,
},
["Potencia el ensamblaje"] = {
189566,
},
["Tortura"] = {
189572,
353682,
356955,
358497,
358504,
1283029,
},
["Plataforma de Invocación de Kirin Tor"] = {
189574,
},
["Construcción de astillero aliado"] = {
189575,
189576,
},
["Construcción de astillero de la Horda"] = {
189577,
189579,
},
["Invocar pilar del Kirin Tor"] = {
189578,
},
["Construcción de la base de Tanaan de la Horda"] = {
189580,
189581,
},
["Construcción de la base de Tanaan de la Alianza"] = {
189582,
189583,
},
["Invasión de la Alianza a Tanaan"] = {
189584,
189585,
},
["Invasión de la Horda a Tanaan"] = {
189586,
189587,
},
["Banda: introducción de Archimonde"] = {
189588,
189589,
189672,
},
["Banda: final de Archimonde"] = {
189590,
189591,
189790,
},
["Protocolo: pacificador"] = {
189592,
189593,
},
["Protocolo: destrucción"] = {
189594,
},
["Protocolo: control de masas"] = {
189595,
189596,
},
["Llamas de la forja"] = {
189601,
246645,
246646,
},
["Aguilón"] = {
189603,
189605,
189607,
191765,
191766,
199258,
},
["Entrada -> Antecámara"] = {
189610,
},
["Choque del cielo"] = {
189613,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Entrada -> Galerías Sangrientas"] = {
189620,
},
["Escena A de Quemador de llama ley"] = {
189621,
},
["Escena B de Quemador de llama ley"] = {
189622,
},
["Escena C de Quemador de llama ley"] = {
189623,
},
["Quemador de llama vil"] = {
189624,
},
["Sanguino -> Nexo"] = {
189638,
},
["Abrazo del Falsario"] = {
189640,
},
["Entrada -> Nexo"] = {
189647,
},
["Echado de Arena"] = {
189648,
},
["Nexo -> Mannoroth"] = {
189652,
},
["Forzar lanzamiento - Expulsar a Arena"] = {
189653,
},
["Canalización de Khadgar"] = {
189654,
},
["Teleport: Illidari Stand"] = {
189662,
},
["Bellota mágica"] = {
189664,
334348,
334350,
},
["Entrada -> Mannoroth"] = {
189665,
},
["Entrada -> Puerta Negra"] = {
189666,
},
["Llamas vrykul"] = {
189667,
},
["Mannoroth -> Puerta Negra"] = {
189669,
},
["Celda de retención"] = {
189670,
},
["Aguardiente Piel Ardiente"] = {
189671,
},
["Teletransporte a la zona"] = {
189676,
},
["Bandada de cuervos (Visuales)"] = {
189681,
},
["Bandada de cuervos (Visual 002)"] = {
189682,
},
["Xavius Event TRACKING"] = {
189685,
},
["Boleadora de arpía"] = {
189689,
189700,
},
["A la tribu Cuerno del Cielo"] = {
189692,
},
["Matorral piel ardiente: Reacción de fuerza"] = {
189693,
},
["Salto celestial del guerrero - Iniciar"] = {
189695,
},
["Muro de zarzas"] = {
189696,
},
["Carga demoníaca en llamas"] = {
189698,
},
["Explosión flameante"] = {
189699,
},
["Eructo de arcadas"] = {
189707,
197735,
323501,
323503,
340594,
340596,
},
["Punición espectral"] = {
189708,
189709,
},
["Cancelar/Completar escena - Introducción de Magnar"] = {
189718,
},
["Rayo de tierra"] = {
189720,
257181,
270453,
275820,
288729,
302275,
321188,
378155,
382249,
385166,
385171,
385652,
395594,
451261,
452888,
1226991,
1241214,
1278990,
1297935,
},
["Escena de introducción de Magnar"] = {
189721,
},
["Tormenta espectral"] = {
189725,
189726,
},
["Tanque cazador de demonios"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["El llamado de Corona de Hielo - Abandonar"] = {
189732,
189733,
192442,
},
["Dando propina"] = {
189734,
204510,
},
["Escena de revelación de Vigfus"] = {
189740,
},
["Cancelar/Completar escena - Vigfus"] = {
189741,
},
["Cosmético - Duerme Zzz - Zetas pequeñas"] = {
189742,
},
["Bendición del Árbol del Mundo"] = {
189744,
},
["Alivio natural"] = {
189749,
260386,
260387,
270581,
},
["Absorber tótems"] = {
189751,
},
["Armadura de los ancestros"] = {
189754,
},
["Infusión de naturaleza"] = {
189757,
242199,
409332,
409334,
409384,
},
["Esencia de Nordrassil"] = {
189760,
},
["Rugido de Ysera"] = {
189763,
},
["Meeting With the Queen: Play Scene"] = {
189767,
},
["Semillas del Árbol del Mundo"] = {
189768,
},
["Saber de los ancestros"] = {
189772,
},
["Cadenas de vileza potenciadas"] = {
189775,
189776,
189777,
189778,
},
["Agujero negro potenciado"] = {
189779,
189780,
},
["Singularidad potenciada"] = {
189781,
},
["Fragmento vil"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["Invocar draco para luchar"] = {
189785,
},
["Esencia de la Naturaleza"] = {
189787,
189800,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["Rastro de llamas"] = {
189799,
227778,
393833,
393838,
},
["Salto celestial"] = {
189802,
231166,
231167,
231168,
231173,
231179,
247825,
247832,
247865,
247953,
319738,
319741,
319746,
340149,
355017,
},
["Bendición de Malorne"] = {
189803,
213178,
},
["Lanzamiento de vela"] = {
189805,
261179,
407201,
407202,
456746,
461836,
},
["Rebote de vacío"] = {
189806,
},
["Te llevaste la vela"] = {
189807,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["Marca de Mal'Ganis"] = {
189812,
},
["Invasión"] = {
189818,
277614,
279483,
280771,
280774,
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
291261,
291262,
291629,
295055,
295057,
},
["Crédito de Mal'Ganis"] = {
189819,
},
["Vista de la Legión"] = {
189822,
},
["Murciélago"] = {
189823,
},
["Otorga 1 punto de invasión"] = {
189824,
},
["Carga del Nigromante"] = {
189829,
},
["Bombero"] = {
189830,
},
["Invocar murciélago vil estridente"] = {
189831,
},
["Llamada estridente"] = {
189835,
},
["Marcar desaparición de murciélago estridente"] = {
189836,
},
["Teletransporte al astillero"] = {
189838,
189842,
189843,
},
["Diálogo de Elothir"] = {
189839,
189840,
189841,
},
["Ritual de la Muerte"] = {
189844,
},
["Drogbar Weights - Bicep Curl"] = {
189845,
225363,
},
["Aura de exclusión de objetivo"] = {
189846,
},
["Kill Credit: Demon Detainment"] = {
189847,
191833,
191987,
},
["Objetivo aliado"] = {
189848,
},
["Drogbar Weights - Walking Bicep Curls"] = {
189850,
},
["Demon Detainment: Finished"] = {
189851,
},
["Flechado"] = {
189852,
190076,
},
["Dreamwalker"] = {
189853,
189854,
},
["Mente sosegada"] = {
189857,
194850,
403521,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["Mochila para incendios de Ventura y Cía"] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["Acuabomba"] = {
189865,
257880,
374332,
374342,
378943,
378949,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Colocando carne"] = {
189867,
},
["Comió la carne"] = {
189868,
},
["Poder del archidruida"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["Recuerdo del Árbol Madre"] = {
189877,
339064,
},
["Retraso de VO de Yrel"] = {
189879,
},
["Estrella del Vacío"] = {
189894,
1231909,
1231921,
1231925,
1232397,
1253759,
1253761,
1253763,
1254000,
},
["Fijación de estrella del Vacío"] = {
189895,
190806,
190807,
190808,
},
["Detonación del vacío"] = {
189896,
},
["Invocar a Deucus"] = {
189900,
},
["Invocar a Svena y Escena"] = {
189901,
},
["Lanzamiento al revés de Embelesar"] = {
189905,
190239,
197215,
},
["Pesas de drogbar"] = {
189910,
},
["Envenenado y vulnerable"] = {
189911,
},
["Llevar pesas"] = {
189912,
189915,
191382,
},
["Tajo de Crinocturna"] = {
189913,
},
["Prisión de pesadilla"] = {
189914,
},
["Ritual de nexo de almas"] = {
189919,
189927,
},
["Trituradora de rocas"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["Toque de druida"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["Amenaza aumentada"] = {
189926,
},
["Invocación de ritualista"] = {
189930,
},
["Mirada del Sufridor: Evitada"] = {
189932,
},
["Mirada del Sufridor"] = {
189933,
189934,
},
["Gaze of the Sufferer: Heartbeat Ping"] = {
189935,
},
["Souleater's Bond: Severed"] = {
189936,
},
["Lazo de la Comealmas"] = {
189937,
189938,
},
["Abrazo del Tejeoscuro"] = {
189939,
189942,
},
["Abrazo del Tejeoscuro: marca de latido"] = {
189940,
},
["Abrazo del Tejeoscuro: Libre"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Invocar arpía vengativa"] = {
189955,
},
["Impacto de llama vil"] = {
189956,
},
["Explosión de meteorito vil"] = {
189959,
189961,
},
["Pedido urgente: astillero"] = {
189962,
191353,
191358,
191359,
191360,
191361,
191362,
191363,
191364,
191365,
191366,
191367,
191368,
191373,
},
["Marca de conejillo de FX de Ritualista"] = {
189965,
},
["Calabozo Tormento de pesadilla NIVEL 1 PH"] = {
189968,
},
["Eliminar calabozo Tormento de pesadilla NIVEL 1 PH"] = {
189969,
},
["Calabozo Tormento de pesadilla NIVEL 2 PH"] = {
189970,
},
["Eliminar calabozo Tormento de pesadilla NIVEL 2 PH"] = {
189971,
},
["Calabozo Tormento de pesadilla NIVEL 3 PH"] = {
189972,
},
["Eliminar calabozo Tormento de pesadilla NIVEL 3 PH"] = {
189974,
},
["Ping Target Ritualista"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["Invocar a Xavius"] = {
189993,
190934,
193120,
},
["Acechador vil Illidari"] = {
189998,
},
["Celador de arboleda"] = {
189999,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
},
["Crear envío - Astillero - Destructor - Tutorial"] = {
190001,
},
["Muñeco AOE"] = {
190005,
197357,
212111,
},
["Explosión pétrea"] = {
190008,
},
["Giro parasitante"] = {
190017,
},
["Persecución oscura"] = {
190018,
1267121,
1267122,
1267124,
},
["Mordiscos"] = {
190020,
301234,
},
["Set Health 1 with Death Anim"] = {
190023,
},
["Calabozo Tormento de pesadilla NIVEL 4 PH"] = {
190031,
},
["Eliminar calabozo Tormento de pesadilla NIVEL 4 PH"] = {
190032,
},
["Invocar a Pata brillante"] = {
190035,
},
["Invocar a Murkidan"] = {
190036,
},
["Golpe de sangre vil"] = {
190043,
},
["Corrupción de sangre vil"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Corrupción abisal"] = {
190049,
190341,
448057,
448064,
},
["Toque de las sombras"] = {
190050,
259998,
279253,
323727,
},
["Vale POI Event TRACKING"] = {
190055,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["Armas imbuidas con lava"] = {
190057,
190058,
},
["Disparo de Sylvanas"] = {
190059,
190061,
},
["Ira insensata"] = {
190060,
},
["Erupción de Pesadilla"] = {
190063,
190066,
200686,
},
["Aparición de jefe Elemental de fuego vil"] = {
190065,
},
["Rebosando de Energía vil"] = {
190068,
190070,
190071,
190077,
},
["Invoca un Ciclón Cuerno del Cielo"] = {
190069,
},
["Embrujar"] = {
190074,
197905,
211470,
},
["Zephyrus Clean-Up"] = {
190075,
},
["Zephyrus Closing Scene"] = {
190079,
},
["Vinculación incompleta"] = {
190087,
190466,
},
["Invocar Portón de la muerte"] = {
190089,
357781,
},
["Especial - Lanzamiento de misión de Caballero de la Muerte de Escarcha"] = {
190092,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 01"] = {
190093,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 02"] = {
190095,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 03"] = {
190096,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 04"] = {
190097,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 01"] = {
190098,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 02"] = {
190099,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 03"] = {
190100,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 04"] = {
190101,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 01"] = {
190102,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 02"] = {
190103,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 03"] = {
190104,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 01"] = {
190105,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 02"] = {
190106,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 03"] = {
190107,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 04"] = {
190108,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 01"] = {
190109,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 02"] = {
190111,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 03"] = {
190112,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 04"] = {
190113,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 01"] = {
190114,
},
["Bradensbrook - Conversación Thorntons"] = {
190116,
},
["Permitir hechizos de la fase 2"] = {
190117,
},
["Permitir hechizos de la fase 3"] = {
190118,
},
["Ataque de guardia del terror"] = {
190121,
},
["Flecha envenenada"] = {
190122,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 02"] = {
190123,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 03"] = {
190124,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 04"] = {
190125,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 05"] = {
190126,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 01"] = {
190127,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 02"] = {
190128,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 03"] = {
190129,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 04"] = {
190130,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 01"] = {
190131,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 02"] = {
190134,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 03"] = {
190135,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 04"] = {
190136,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 05"] = {
190137,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 01"] = {
190138,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 02"] = {
190139,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 03"] = {
190140,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 04"] = {
190141,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 01"] = {
190142,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 02"] = {
190143,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 03"] = {
190144,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 04"] = {
190146,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 01"] = {
190147,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 02"] = {
190148,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 03"] = {
190149,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 01"] = {
190150,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 02"] = {
190151,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 03"] = {
190152,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 04"] = {
190153,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 01"] = {
190154,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 02"] = {
190155,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 03"] = {
190156,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 04"] = {
190157,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 01"] = {
190158,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 02"] = {
190159,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 03"] = {
190160,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 04"] = {
190162,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 05"] = {
190163,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 01"] = {
190164,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 02"] = {
190165,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 03"] = {
190166,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 04"] = {
190167,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 01"] = {
190168,
},
["Carga de seforio volátil"] = {
190169,
190174,
190175,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 02"] = {
190170,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 03"] = {
190171,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 04"] = {
190172,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 05"] = {
190173,
},
["Havi se transforma en Odyn"] = {
190176,
},
["Transform Trigger"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["Adquirir mapa del tesoro: Jungla Tanaan"] = {
190180,
},
["Savia mágica"] = {
190182,
},
["Marca de Conejillo de Orbe vil de Ritualista"] = {
190183,
},
["Prep teletransporte a Portón de la muerte"] = {
190184,
},
["Aura de escala Legión"] = {
190188,
},
["Invocar cofre de recompensa"] = {
190189,
195706,
},
["Llave inglesa pesada"] = {
190190,
},
["Cosmetic - Fel Missiles"] = {
190191,
},
["Escudo de repulsión gnómico"] = {
190192,
},
["Aliento de pesadilla"] = {
190193,
190197,
190206,
192754,
197049,
197056,
197503,
204667,
208291,
208292,
215821,
218824,
315440,
412888,
},
["Réplica vil"] = {
190194,
},
["Canalizar tótem"] = {
190199,
},
["Sable trampa"] = {
190200,
},
["Transformar: furia de cristal"] = {
190208,
},
["Aura de tótem de pesadilla"] = {
190209,
},
["Hacerse amigo de tortuga"] = {
190210,
},
["Aura de Zarpaluna corrupta"] = {
190211,
},
["Genérico - Muerte instantánea desarmado"] = {
190213,
},
["Aura de prueba de jinete de grifo"] = {
190215,
190219,
},
["Marcar jinete de grifo"] = {
190216,
190217,
190221,
190222,
},
["Protección de Fuego apocalíptico"] = {
190227,
},
["¡Solicitar bombardeo!"] = {
190228,
},
["Retirada vengativa"] = {
190229,
195327,
198793,
198795,
198813,
200899,
218205,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["Emprender vuelo"] = {
190236,
196617,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["It's Game Time: Addie Speaks"] = {
190245,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["Ataque en picada"] = {
190250,
190254,
196618,
196655,
324407,
324408,
},
["Rescata a lugareño Dummy Ping Self"] = {
190260,
},
["Montar vehículo"] = {
190262,
193555,
207433,
215636,
215637,
224773,
224979,
225192,
225451,
227140,
227274,
229435,
232721,
234082,
240676,
243683,
245830,
248547,
250616,
250637,
250673,
251347,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
256857,
256881,
256929,
257799,
257816,
260342,
261371,
261381,
263610,
263670,
263671,
264320,
264321,
264323,
266183,
266204,
268394,
268757,
270231,
270272,
270273,
272858,
272962,
275076,
279440,
279949,
280294,
280415,
280472,
280945,
280946,
280947,
280948,
280949,
280950,
280951,
280952,
280953,
280954,
280955,
280956,
280957,
280958,
280959,
280961,
280962,
281058,
281059,
281314,
281587,
281691,
281700,
286660,
288633,
291544,
292243,
294743,
295571,
296747,
297724,
300024,
300820,
304227,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
317119,
317591,
319571,
320832,
328161,
330654,
330992,
332636,
332758,
333644,
333706,
333968,
334764,
335272,
335880,
338482,
340663,
342518,
344851,
345273,
346805,
355241,
355869,
356815,
356880,
364984,
365029,
365854,
365902,
365910,
371056,
374909,
381248,
387931,
396462,
396464,
400594,
407857,
415472,
415801,
417472,
419579,
421644,
422195,
426813,
427336,
427345,
427350,
427426,
427526,
427528,
430116,
430213,
430390,
431395,
432281,
432589,
434061,
436078,
438449,
438450,
438451,
438452,
438453,
438454,
438455,
438456,
438457,
438458,
438459,
438493,
443717,
445780,
452513,
452803,
459291,
464176,
1215210,
1215239,
1223660,
1225956,
1231054,
1232799,
1233892,
1236204,
1237719,
1243087,
1252122,
1256030,
1270680,
1271207,
1282528,
1285748,
1285900,
1287915,
1299045,
1325690,
},
["Corazón del dragón de la tormenta"] = {
190276,
},
["Efecto rayo de dragón de la tormenta"] = {
190285,
},
["Rescatar prole"] = {
190286,
},
["Invocar prole rescatada"] = {
190288,
192608,
},
["Prole rescatada Abandonar periódico"] = {
190290,
},
["Test carga"] = {
190293,
},
["Invocar acechador"] = {
190294,
223867,
},
["Flagelo sorpresivo"] = {
190297,
190298,
194881,
207876,
1251569,
},
["Saludo a Celador"] = {
190299,
190318,
},
["Correr"] = {
190302,
190304,
265531,
286032,
286061,
286062,
443051,
1254165,
1254166,
1254167,
},
["Pata brillante"] = {
190303,
},
["Canal de combate de fase mítica"] = {
190310,
},
["Shalis Cazasombras"] = {
190311,
},
["Ascenso abisal"] = {
190313,
190314,
190327,
},
["Disparo de quemadura de las sombras"] = {
190315,
278027,
284051,
330062,
330063,
331254,
331416,
},
["Knockback [Do Not Translate]"] = {
190322,
},
["Arrancando"] = {
190324,
1266106,
},
["Dile al jugador que arranque mi corazón"] = {
190328,
},
["Especial de Helbrim"] = {
190337,
},
["Portal a Tanaan"] = {
190343,
},
["Estandarte Argenta"] = {
190349,
},
["Flechas con plaga"] = {
190351,
190353,
190354,
190364,
208027,
208050,
208054,
208055,
289718,
289720,
289721,
289722,
304523,
},
["Dummy to Elothir Bunny"] = {
190352,
},
["Cuerno de guerra Argenta"] = {
190359,
190360,
},
["Facultad cuerpo a cuerpo de corrupción de pesadilla creciente [PH]"] = {
190361,
},
["Facultad a distancia de corrupción de pesadilla creciente [PH]"] = {
190363,
},
["Facultad cuerpo a cuerpo sumergida [PH]"] = {
190365,
},
["Facultad a distancia sumergida [PH]"] = {
190366,
},
["Invocar a Jale"] = {
190369,
190370,
},
["11th Anniversary Test Spell"] = {
190378,
},
["Moler hierbaescarcha en masa"] = {
190381,
},
["Moler epilobio en masa"] = {
190382,
},
["Moler atrapamoscas de Gorgrond en masa"] = {
190383,
},
["Moler borraja en masa"] = {
190384,
},
["Moler florflechada de Nagrand en masa"] = {
190385,
},
["Moler orquídeas de Talador en masa"] = {
190386,
},
["Invocador -> Mannoroth"] = {
190393,
},
["Conducto oscuro"] = {
190394,
190395,
190396,
190397,
},
["Sombra enfocada"] = {
190398,
},
["Toque de la Legión"] = {
190400,
},
["Gritos de locura"] = {
190406,
190407,
},
["Chakram en vuelo - Derecha"] = {
190409,
},
["Guja giratoria"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["Chakram lanzado - Izquierda"] = {
190412,
},
["Regeneración de alma"] = {
190413,
},
["Conducto de alma"] = {
190418,
190423,
190424,
},
["Spawn Set Health 1 and State Dead"] = {
190425,
},
["Chakram con objetivo alcanzado - Mano derecha"] = {
190431,
},
["Chakram con objetivo alcanzado - Mano izquierda"] = {
190432,
},
["Mareo de ambrosía"] = {
190434,
},
["Lanzamiento de alimañas"] = {
190436,
},
["Activador de área"] = {
190437,
190438,
197825,
212757,
233540,
256048,
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
306441,
306442,
306937,
306938,
312089,
366492,
},
["Succión arcaica"] = {
190442,
},
["Chakram protector"] = {
190443,
},
["Liberar maná"] = {
190450,
},
["Ignorar dolor"] = {
190456,
316778,
1277297,
},
["Guía de Brisaveloz"] = {
190457,
378905,
424571,
},
["La puerta trasera"] = {
190465,
},
["Disparo adelantado"] = {
190467,
324984,
352501,
352865,
1231995,
},
["Occulus"] = {
190476,
},
["Fragmento flotante"] = {
190483,
},
["Alma 01"] = {
190484,
},
["Moozy"] = {
190491,
191226,
},
["Fulminación"] = {
190493,
193777,
260111,
},
["Work"] = {
190496,
},
["Alma 02"] = {
190500,
},
["Alma 03"] = {
190501,
},
["Efectos del portal abisal"] = {
190502,
},
["Caparazón curativo"] = {
190503,
203924,
},
["Corrupción hirviente"] = {
190506,
190508,
190510,
190511,
190512,
190513,
190518,
190519,
190521,
190524,
190525,
190530,
190589,
190590,
223490,
224114,
224115,
224116,
316036,
316056,
316062,
},
["Potenciar lava de Tótem de Tempestad"] = {
190507,
},
["Supervivencia del más fuerte"] = {
190514,
190515,
203965,
264735,
281195,
400926,
},
["Invocar portal abisal"] = {
190517,
},
["Guardián de almas"] = {
190531,
346784,
},
["Poción de pústulas burbujeantes"] = {
190532,
},
["Invocar a Peque"] = {
190545,
},
["Dragon Hologram Visual"] = {
190546,
},
["Recolectando huevos"] = {
190547,
},
["Recolectando partes de múrloc"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["Bilis"] = {
190551,
190552,
316258,
316259,
},
["Recolectando sacos de araña"] = {
190554,
},
["Holograma de jugador"] = {
190556,
},
["Invocar controlador de reyes"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
},
["Jarra de arañas"] = {
190559,
239943,
},
["Invocar rey guerrero"] = {
190560,
},
["Invocar rey místico"] = {
190561,
},
["Invocar rey jinete de dragones"] = {
190562,
},
["Invocar reina doncella escudera"] = {
190563,
},
["Kings Move Trigger"] = {
190564,
},
["Kings Point Trigger"] = {
190565,
},
["Kings Despawn Trigger"] = {
190566,
},
["Desmoralizado"] = {
190570,
228466,
1217530,
1264094,
1264795,
},
["Pallas"] = {
190583,
},
["Dowser Buenhacer"] = {
190584,
},
["Sacerdote solar Vayx"] = {
190585,
},
["Dominación de Magnar"] = {
190588,
},
["Redención de Ysera"] = {
190595,
},
["Invocar bestia de pesadilla"] = {
190597,
},
["Engulfed Felstalker Cosmetics"] = {
190600,
},
["Extracto vil experimental"] = {
190603,
},
["Orbe de llamarada vil"] = {
190604,
190620,
239320,
239323,
239326,
},
["Construir plataforma petrolífera"] = {
190606,
},
["Purificando"] = {
190608,
225790,
294449,
296278,
296292,
296315,
300203,
304911,
306608,
307733,
307885,
308210,
319184,
325356,
361487,
406549,
427848,
444171,
1294872,
},
["Fel Orb Cosmetics"] = {
190609,
},
["Assault on Mardum: Legion Portal Explosion"] = {
190610,
},
["Telas de araña imbuidas de energía vil"] = {
190611,
190612,
190613,
192573,
},
["Veneno vil corrosivo"] = {
190616,
},
["Sobrecrecimiento corrupto"] = {
190617,
190624,
192562,
192702,
},
["Poder temporal"] = {
190623,
},
["Sanación de enlace de alma"] = {
190625,
},
["Creando montón"] = {
190626,
},
["Dowser Chispa grande"] = {
190631,
},
["Pionero"] = {
190632,
199921,
231390,
261678,
441347,
441348,
441352,
441355,
441357,
},
["Enseñanzas saberon: Pionero"] = {
190633,
},
["Confalón de batalla de Rebanacabezas de Vol'jin"] = {
190634,
},
["Confalón de batalla de Mano del Profeta"] = {
190639,
},
["Confalón de batalla de Acechadores de sable"] = {
190640,
},
["Confalón de batalla de La orden de los despertados"] = {
190641,
},
["Armas mejoradas con tormenta"] = {
190648,
},
["Armas mejoradas con Fuego"] = {
190649,
},
["Marca del Rey Exánime"] = {
190652,
191295,
},
["Traje ceremonial de Karabor"] = {
190653,
190657,
},
["Equipo de batalla de Bruto Lobo Gélido"] = {
190655,
190660,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["Atiborrado de almas"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["Escrito kaldorei"] = {
190677,
},
["Halcón de fuego llameante"] = {
190681,
},
["Cachorro salvaje"] = {
190682,
},
["Canalización de rey místico"] = {
190685,
},
["Invocar Fuente de caos"] = {
190686,
190726,
},
["Jabainferno Barba crecida"] = {
190690,
},
["Vórtice de alma"] = {
190693,
204462,
204465,
204493,
204499,
206757,
206765,
206883,
206884,
206885,
208581,
},
["BOT - Estadísticas - Encantamientos"] = {
190695,
},
["Fuente de caos"] = {
190698,
190703,
190706,
190721,
},
["Invocar controlados de dragones"] = {
190707,
},
["Pollo encantado"] = {
190710,
},
["Furia mejorada"] = {
190712,
},
["Dragons Powered Visual"] = {
190715,
},
["Invocar tauren Tótem de Sangre"] = {
190716,
},
["Trineo inestable"] = {
190720,
},
["Invocar a Baine Pezuña de Sangre"] = {
190729,
326294,
326295,
},
["Invocar a caminaespíritus Ebacuerno"] = {
190730,
191562,
},
["Mayla está cerca"] = {
190731,
191564,
},
["Maestría: Erudito"] = {
190740,
},
["La vista en el premio: Inquisidor Torvo muere 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["Dragon Roar Trigger"] = {
190749,
},
["Dragon Breath Trigger"] = {
190750,
},
["Voluntad indomable"] = {
190751,
208380,
323775,
324650,
324928,
},
["Aceite para armas de vil destrucción"] = {
190755,
},
["Comprobar aura de jugadores - 30 m"] = {
190756,
},
["BOT - Universal Potion - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["Energizar runa de la muerte"] = {
190759,
192559,
},
["Zeradar Spawn Visual"] = {
190760,
},
["Enfoque de Zeradar"] = {
190761,
},
["Zeradar"] = {
190762,
},
["Watchers Powered Visual"] = {
190763,
},
["Oleada psiónica"] = {
190764,
},
["Pasiva de Murkidan"] = {
190766,
190767,
},
["Activar holograma"] = {
190773,
},
["Extrayendo bálsamo"] = {
190775,
},
["Contingencia de Socrethar"] = {
190776,
},
["Crédito de Crematoria"] = {
190777,
},
["Corcel divino"] = {
190784,
220509,
221883,
221885,
221886,
221887,
254471,
254472,
254473,
254474,
276111,
276112,
294133,
317911,
348489,
353094,
363608,
433693,
453804,
1253723,
1253874,
1253881,
1272854,
1289616,
1289617,
},
["Huevos viles con jamón"] = {
190788,
190829,
190834,
},
["Video legendario 6.1"] = {
190791,
190792,
},
["Enter the Illidari: Coilskar - Play Scene"] = {
190793,
},
["Final de la escena Las Espadas del Príncipe Caído"] = {
190794,
},
["Atrapa cadáveres"] = {
190805,
},
["Buscar presa"] = {
190809,
190810,
190811,
299843,
},
["Visual de runa"] = {
190814,
223037,
},
["Explosión carroñera"] = {
190816,
},
["Trampa abisal"] = {
190820,
435475,
440771,
441228,
441229,
},
["Oscuridad retorcida"] = {
190821,
1255454,
1255455,
1255457,
},
["Disfraz de gnoll"] = {
190826,
370981,
371170,
371320,
},
["Trueno Furioso inflable"] = {
190831,
},
["Disfraz bellísimo de VanCleef"] = {
190837,
},
["3% Credit"] = {
190839,
},
["2% Credit"] = {
190840,
193190,
},
["Descarga de fuego"] = {
190844,
201411,
211406,
216886,
220146,
220151,
220159,
220165,
224374,
231795,
235254,
239951,
247905,
267791,
275983,
291075,
329421,
358226,
393307,
404480,
418430,
430005,
430009,
431706,
436359,
439543,
439575,
455354,
468593,
470176,
1217903,
1226133,
1226134,
1226135,
1249772,
1250724,
},
["Enter the Illidari: Shivarra - Play Scene"] = {
190851,
},
["Legado de los Brisaveloz"] = {
190852,
190854,
406425,
406449,
},
["Llamado de la tormenta"] = {
190863,
190865,
190881,
266977,
266978,
278582,
285259,
392382,
},
["Reúnete con Wrathion"] = {
190864,
},
["Palabra de golpe crítico"] = {
190866,
190992,
191009,
},
["Palabra de celeridad"] = {
190867,
190993,
191010,
},
["Palabra de maestría"] = {
190868,
190994,
191011,
},
["Palabra de versatilidad"] = {
190869,
190995,
191012,
211546,
},
["Vínculo de golpe crítico"] = {
190870,
190996,
191013,
},
["Vínculo de celeridad"] = {
190871,
190997,
191014,
},
["Vínculo de maestría"] = {
190872,
190998,
191015,
},
["Vínculo de versatilidad"] = {
190873,
190999,
191016,
},
["Palabra de fuerza"] = {
190874,
191000,
191017,
},
["Palabra de agilidad"] = {
190875,
191001,
191018,
},
["Palabra de intelecto"] = {
190876,
191002,
191019,
},
["Vínculo de fuerza"] = {
190877,
191003,
191020,
207819,
207850,
},
["Vínculo de agilidad"] = {
190878,
191004,
191021,
},
["Vínculo de intelecto"] = {
190879,
191005,
191022,
},
["Chain Dummy Beam"] = {
190880,
},
["Transformación de Wrathion"] = {
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["Kill Credit: Ebisio"] = {
190885,
},
["Invocar a Lord Maxwell Neófitus"] = {
190886,
216037,
216261,
},
["Marca de la Zarpa"] = {
190888,
190892,
190909,
191006,
191023,
},
["Marca del ejército distante"] = {
190889,
190893,
191007,
191024,
191380,
},
["Marca del sátiro oculto"] = {
190890,
190894,
191008,
191025,
191080,
191259,
},
["Cuerno de Helheim"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["Disparo de pesadilla"] = {
190897,
},
["Hoja arrojadiza"] = {
190898,
191026,
191029,
},
["Invocar a Oakin Toro Férreo"] = {
190902,
190903,
},
["Bendición de Yotnar"] = {
190904,
190905,
},
["Trial of Might Credit"] = {
190908,
},
["Ver a Lalla Hilargénteo teletransportarse"] = {
190912,
},
["Vrykul Spirit Spawn Cosmetics"] = {
190918,
},
["Orbes guardianes"] = {
190919,
190921,
190940,
190942,
},
["Aura roja y sombría"] = {
190924,
},
["Invocar mascota araña"] = {
190926,
},
["Muerte del defensor de titán"] = {
190930,
},
["Sostener la cabeza de Yotnar"] = {
190939,
},
["Lanzar la cabeza de Yotnar"] = {
190941,
},
["Scene Tracker"] = {
190944,
190964,
},
["Activador de creación de área - PE"] = {
190946,
},
["Invocar Rey Dios"] = {
190947,
},
["Portal del Rey Dios"] = {
190948,
},
["Favor del carroñero"] = {
190949,
190954,
},
["Favor del Buscagemas"] = {
190950,
190955,
},
["Favor del Cosechador"] = {
190951,
190956,
},
["Favor del Carnicero"] = {
190952,
190957,
},
["Activador de creación de área - Rep"] = {
190961,
},
["Activador de creación de área - PE de artefacto"] = {
190962,
},
["Activador de creación de área - Alfombra de intercambio"] = {
190963,
},
["Teletransporte a cueva pequeña desde Caverna de las pruebas"] = {
190967,
190983,
196790,
},
["Cerveza misteriosa"] = {
190968,
},
["Cerveza misteriosa eliminada"] = {
190969,
},
["Herboristería veloz"] = {
190970,
255034,
},
["Minería veloz"] = {
190971,
255037,
},
["Guadaña de almas"] = {
190972,
190975,
205350,
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Desuello veloz"] = {
190973,
255038,
},
["Reconocimiento veloz"] = {
190974,
255039,
},
["Jabalí vil Colmillo de la muerte"] = {
190977,
},
["Choque de puños drogbar"] = {
190980,
},
["Herboristería de Legion"] = {
190988,
265832,
},
["Minería de Legion"] = {
190989,
265850,
},
["Desuello de Legion"] = {
190990,
265868,
},
["Topografía de Legion"] = {
190991,
},
["Activar Halloween"] = {
191036,
},
["Activar Festival de Invierno"] = {
191040,
},
["Desactivar Fiestas"] = {
191041,
},
["Flecha de viento"] = {
191043,
},
["Control de Poder lunar"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["Llamada del cazador"] = {
191048,
191070,
191323,
210642,
},
["Nadar deprisa"] = {
191049,
},
["Estatua durmiente"] = {
191054,
191821,
},
["Call of the Hunter Periodic"] = {
191060,
},
["Tromba de flechas de viento"] = {
191061,
},
["Hechizo cosmético Fantasma sombrío azul"] = {
191065,
},
["Tamborilero tauren"] = {
191069,
},
["Caldero encantado"] = {
191071,
191074,
},
["Antorcha encantada"] = {
191072,
191075,
},
["Lápiz encantado"] = {
191073,
191076,
},
["Traumatizador ley"] = {
191077,
222924,
},
["Brasero de luz ley"] = {
191078,
223297,
},
["Presentar las armas"] = {
191084,
191090,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["Goteando"] = {
191087,
},
["Desterrar a Infralar"] = {
191088,
},
["PX-238 Winter Wondervolt TRAP"] = {
191089,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["Aluvión de lanzamiento"] = {
191102,
},
["Eco de los titanes"] = {
191103,
},
["Winter Veil Tyrant Velhari"] = {
191105,
},
["Eco de Helheim"] = {
191106,
},
["The Merry Reaver"] = {
191107,
},
["Eco de la tormenta"] = {
191108,
},
["Invocar a Navarrogg"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["Give Me Sight Beyond Sight: Jace Darkweaver Option 1 Gossip"] = {
191126,
},
["Tormentas espiraladas"] = {
191127,
191149,
191160,
191162,
210845,
},
["Winter Veil Ancient Enforcer"] = {
191128,
},
["Winter Veil Ancient Harbinger"] = {
191129,
},
["Winter Veil Ancient Sovereign"] = {
191130,
},
["Wolf Pack Attack: Critter Taunt 01"] = {
191133,
},
["Bola de nieve salvaje"] = {
191135,
},
["Conversación del Recinto de los Espíritus"] = {
191142,
195622,
},
["Invisibilidad mágica genérica"] = {
191143,
},
["Rescatar niños"] = {
191145,
},
["Wolf Pack Attack: Critter Taunt 02"] = {
191147,
},
["Invocar a Mayla Altamontaña"] = {
191148,
206461,
207991,
},
["Ofrenda de sacrificio"] = {
191151,
},
["Espíritu de Morashu"] = {
191152,
},
["ANTIGUO - Teletransportar guerrero a la misión suicida"] = {
191154,
},
["Control de escolta Ebacuerno"] = {
191155,
191156,
},
["Drenar luz de orbe"] = {
191159,
191166,
191169,
191171,
},
["Invocar orbe vil"] = {
191161,
},
["Dispersión de alimañas"] = {
191163,
196973,
},
["Globo de nieve"] = {
191165,
219624,
219626,
219643,
219644,
219645,
246235,
246236,
253969,
253973,
1216698,
},
["Limpieza de escolta Ebacuerno"] = {
191172,
},
["Drogbar Weights - Overhead Press"] = {
191173,
},
["Invisibilidad vil"] = {
191174,
191175,
},
["Cañón endotérmico"] = {
191176,
},
["Kill Credit: Habla con Odyn"] = {
191178,
},
["Reglas del torneo activas"] = {
191180,
},
["Estallido níveo"] = {
191181,
},
["Fel Creeper: Descend from Ceiling Web Channel"] = {
191183,
},
["Nova tempestuosa"] = {
191186,
191187,
382434,
382449,
385120,
390463,
390464,
390465,
},
["Núcleo llameante"] = {
191192,
191193,
},
["Disfraz bellísimo de Alamuerte"] = {
191194,
},
["Disfraz de gárgola"] = {
191204,
191210,
},
["Disfraz de nerubiano"] = {
191205,
191211,
},
["Disfraz de ente"] = {
191206,
191208,
},
["Flagelo abrasador"] = {
191207,
233048,
252005,
288368,
},
["Sidra de manzana burbujeante"] = {
191212,
},
["Bola de nieve amarilla"] = {
191214,
},
["Ilusión: agarre del invierno"] = {
191215,
217452,
},
["Ir a la gesta prototipo"] = {
191216,
},
["Arrancando el corazón"] = {
191217,
},
["Limpieza de escolta de jefe"] = {
191218,
},
["\"Pequeño feliz\""] = {
191219,
},
["Herida de punción"] = {
191231,
},
["Visual de estatua de búho"] = {
191235,
191287,
191297,
},
["Introducción a la herrería de piedra ley"] = {
191237,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["Herrería de piedra ley para principiantes"] = {
191243,
},
["Velocidad de las Val'kyr"] = {
191245,
},
["Atrapando"] = {
191246,
191273,
208159,
290695,
295903,
318207,
339745,
360720,
369947,
374651,
381562,
396205,
417894,
443468,
451402,
463043,
470702,
1249075,
1253891,
1267204,
1269002,
},
["Destierro de Alamuerte"] = {
191254,
194994,
},
["Crear envío - Astillero - Destructor - Tutorial 2"] = {
191256,
191372,
},
["Despejar botones de acción de Valgrin"] = {
191257,
},
["Engendro de diablillo de pesadilla"] = {
191262,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["Hierro nitroso"] = {
191282,
},
["Cuerno de valor"] = {
191284,
228012,
228871,
228874,
},
["Regalo extraño"] = {
191285,
191291,
191298,
191299,
},
["Mortero llameante"] = {
191289,
191290,
},
["Activar Combatientes festivos"] = {
191300,
},
["Activar Destello de Halloween"] = {
191301,
},
["Activar Invitados espantosos"] = {
191302,
},
["Activar Cerveza de la bruja"] = {
191303,
},
["Activa Reptadores espeluznantes"] = {
191304,
},
["Paquete de fiesta \"A encenderlo\""] = {
191305,
},
["Árboles y obsequios"] = {
191306,
},
["Trineo y combatientes de nieve"] = {
191307,
},
["Guardias y Criswold"] = {
191308,
},
["Muérdago y calcetines"] = {
191309,
},
["Esbirro de Gruñus"] = {
191314,
},
["Orders for Your Captains: Play Scene - Ashtongue"] = {
191315,
},
["Cuerno de Valhallas"] = {
191318,
191322,
191327,
},
["Receta: Coraza de piedra ley"] = {
191324,
},
["Aliento de corrupción"] = {
191325,
191326,
199329,
199332,
337741,
339393,
339397,
339398,
1305395,
},
["Receta: Guanteletes de piedra ley"] = {
191330,
},
["Receta: placas de piedra ley para pezuñas"] = {
191331,
},
["Kill Credit: Naval Equipment Gossip"] = {
191333,
},
["Maestría: Compañero de caza"] = {
191334,
},
["Compañero de caza"] = {
191335,
191336,
201096,
376280,
},
["Lista de recetas: Herrería de piedra ley avanzada"] = {
191338,
},
["Muerte rápida"] = {
191339,
191342,
1238286,
},
["Efecto de bomba de espíritu"] = {
191340,
},
["Explosión de energía arcana"] = {
191343,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Arma forjada"] = {
191347,
},
["Receta: Guardabrazos de piedra ley"] = {
191348,
},
["Cólera cristalina"] = {
191350,
},
["Estado de vuelo de Señor del Terror"] = {
191351,
},
["Receta: Grebas de piedra ley"] = {
191354,
},
["Lamer heridas"] = {
191379,
},
["Esquirlas perforadoras"] = {
191395,
191396,
191417,
191418,
191422,
226291,
226296,
226303,
226304,
226305,
259959,
259960,
370764,
370765,
},
["Astucia bestial"] = {
191397,
},
["Reproducir escena: Discurso fúnebre de Gryan Tirion"] = {
191398,
191399,
},
["Orders for Your Captains: Play Scene - Coilskar"] = {
191400,
},
["Instantánea"] = {
191401,
},
["Órdenes para tus capitanes: Iniciar escena - Shivarra"] = {
191402,
},
["Estruendo vil"] = {
191403,
},
["Revisión de lanzamiento de bola"] = {
191404,
},
["Citación real"] = {
191405,
191467,
},
["Ferocidad bestial"] = {
191413,
},
["Tenacidad bestial"] = {
191414,
},
["Y nos reconocerás por el rastro de nuestros muertos"] = {
191415,
},
["Haz de tormento"] = {
191416,
431333,
},
["Espiral letal"] = {
191419,
334949,
},
["Chisporroteo vil"] = {
191423,
240742,
240744,
},
["Enviar evento de celebración de formación de orden"] = {
191424,
},
["Osezno fauceniza"] = {
191425,
},
["Reproducir escena: Caballero de la muerte - Discurso de pronunciamiento de orden"] = {
191426,
},
["Invocar a Svena"] = {
191431,
},
["Toque podrido"] = {
191442,
390275,
390276,
},
["Limpiar clones"] = {
191445,
},
["¡Bang, bang, bang!"] = {
191447,
191448,
191468,
},
["Escala de modificación 95-120%"] = {
191450,
},
["Stop the Bombardment: Legion Devastator Fire"] = {
191454,
},
["Quest Credit - Leyweaver Erenyi"] = {
191458,
},
["Herrería de piedra ley de los Ferrocorno"] = {
191462,
},
["Aparecer Bailarín de espadas"] = {
191463,
},
["Runa Vantus: Ursoc"] = {
191464,
192808,
192860,
192891,
208843,
},
["Refuerzos Illidari"] = {
191466,
},
["Salto celestial a Dalaran"] = {
191473,
191474,
},
["Salto celestial del guerrero - Visual de impacto"] = {
191477,
},
["Liberando al señor de la batalla Gaardoun"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["Llevaplaga"] = {
191485,
},
["La Cruzada más oscura"] = {
191488,
},
["La plaga del no creyente"] = {
191492,
191494,
265147,
269357,
},
["Llamada al trueno"] = {
191493,
260897,
},
["La tierra tiembla"] = {
191499,
},
["Imbuido de lava"] = {
191504,
},
["Explosión de luz"] = {
191508,
228216,
235877,
358410,
},
["Elementalista"] = {
191512,
1260667,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["Seguidor: Alto señor Darion Mograine"] = {
191521,
},
["Maestría: Compañeros unidos"] = {
191528,
191529,
},
["Derribo de agujero negro"] = {
191536,
},
["Anulación de cuerpo a cuerpo"] = {
191541,
191585,
230045,
296344,
301621,
},
["Helheim"] = {
191542,
191543,
191558,
191559,
191560,
191806,
191835,
191849,
194496,
196024,
196025,
201147,
203081,
203154,
},
["As de Dominio"] = {
191545,
},
["Fertilizante aterrador"] = {
191546,
},
["Dos de Dominio"] = {
191548,
},
["Tres de Dominio"] = {
191549,
},
["Cuatro de Dominio"] = {
191550,
},
["Cinco de Dominio"] = {
191551,
},
["Seis de Dominio"] = {
191552,
},
["Siete de Dominio"] = {
191553,
},
["Ocho de Dominio"] = {
191554,
},
["Baraja de Dominio"] = {
191563,
191654,
},
["Durabilidad mortal"] = {
191565,
},
["Stop the Bombardment: Devastator Frost State"] = {
191568,
},
["Protección de los elementos"] = {
191569,
},
["Sanación del chamán"] = {
191580,
191582,
191591,
},
["Aparecer Saris malvada"] = {
191583,
},
["Robustez profana"] = {
191584,
389682,
},
["Peste virulenta"] = {
191587,
263691,
441277,
},
["Tatuajes rúnicos"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["Pesadilla enredada"] = {
191596,
},
["Armonización terránea"] = {
191598,
},
["Destruir raíces"] = {
191601,
},
["As de Fuego infernal"] = {
191603,
},
["Dos de Fuego infernal"] = {
191604,
},
["Tres de Fuego infernal"] = {
191605,
},
["Cuatro de Fuego infernal"] = {
191606,
},
["Cinco de Fuego infernal"] = {
191607,
},
["Seis de Fuego infernal"] = {
191608,
},
["Siete de Fuego infernal"] = {
191609,
},
["Ocho de Fuego infernal"] = {
191610,
},
["Baraja de Fuego infernal"] = {
191611,
191655,
},
["Machaque de tanque"] = {
191614,
},
["As de Promesas"] = {
191615,
},
["Dos de Promesas"] = {
191616,
},
["Tres de Promesas"] = {
191617,
},
["Cuatro de Promesas"] = {
191618,
},
["Cinco de Promesas"] = {
191619,
},
["Seis de Promesas"] = {
191620,
},
["Siete de Promesas"] = {
191621,
},
["Ocho de Promesas"] = {
191622,
},
["Baraja de Promesas"] = {
191623,
191656,
},
["As de Inmortalidad"] = {
191624,
},
["Dos de Inmortalidad"] = {
191625,
},
["Tres de Inmortalidad"] = {
191626,
},
["Cuatro de Inmortalidad"] = {
191627,
},
["Cinco de Inmortalidad"] = {
191628,
},
["Seis de Inmortalidad"] = {
191629,
},
["Siete de Inmortalidad"] = {
191630,
},
["Ocho de Inmortalidad"] = {
191631,
},
["Baraja de Inmortalidad"] = {
191632,
191657,
},
["Aterracielos volador"] = {
191633,
},
["Guardatormentas"] = {
191634,
205495,
214864,
320137,
350247,
383009,
392714,
392763,
},
["Portal al Inframundo"] = {
191636,
191637,
},
["Abrecaminos de Draenor"] = {
191645,
329284,
},
["Aprender Abrecaminos de Draenor"] = {
191646,
},
["Comienzo del cazador de demonios"] = {
191649,
193284,
223536,
},
["Invocar a Adaira Fraguanata"] = {
191658,
},
["Naipe de la Luna Negra de la Legión"] = {
191659,
192859,
192890,
},
["Aura de mezcla"] = {
191661,
},
["Enter the Illidari: Summon Ashtongue Stalker"] = {
191662,
},
["Enter the Illidari: Shivarra - Soul Missiles 02"] = {
191664,
},
["The Gauntlet Event: Devastator Bombardment to Random StringID 01"] = {
191666,
},
["Bombardeo con devastadores"] = {
191667,
243699,
243700,
245035,
245036,
246223,
246231,
250915,
250916,
251186,
251205,
1238442,
},
["Enter the Illidari: Summon Coilskar Sea-Caller"] = {
191668,
},
["The Gauntlet Event: Devastator Bombardment to Player"] = {
191669,
},
["Enter the Illidari: Summon Shivarra Destroyer"] = {
191671,
},
["Hedor"] = {
191672,
191673,
407056,
1276078,
},
["Receta: Guardarrenes de piedra Ley"] = {
191674,
},
["The Invasion Begins: Banner Planted Client-Side Scene"] = {
191677,
},
["Aura de huevo de arpía eclosionando"] = {
191679,
},
["Pisotear huevo de arpía eclosionando"] = {
191681,
},
["Erupción virulenta"] = {
191685,
},
["Lanzar anillo de piedra"] = {
191689,
},
["Receta: Botas de piedra Ley"] = {
191690,
},
["Llama de vela púrpura"] = {
191695,
197784,
},
["Piedra lumen: Abandonar"] = {
191699,
205642,
},
["Lista de recetas: Herrería de piedra ley del Gran Maestro"] = {
191704,
},
["Montar canoa"] = {
191714,
},
["Furia de las tormentas"] = {
191717,
},
["Atracción gravitacional"] = {
191719,
191721,
205984,
214167,
214335,
1263403,
1263449,
1278245,
},
["Cosmético"] = {
191722,
280326,
309677,
312849,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
},
["Hambruna"] = {
191727,
327092,
},
["Guerra"] = {
191728,
327096,
},
["Pestilencia"] = {
191729,
233614,
233631,
277234,
316278,
316279,
327093,
333413,
344716,
1221268,
},
["Ejércitos de Los Malditos"] = {
191731,
},
["Resplandecer"] = {
191738,
212653,
227423,
228521,
228524,
236645,
1294067,
},
["Fatalidad doble"] = {
191741,
},
["Repetir lanzamiento de Intelecto Arcano"] = {
191744,
},
["Plaga de mundos"] = {
191747,
191748,
},
["Crecimiento gigante - 200%"] = {
191749,
},
["Necrobomba"] = {
191758,
},
["El Arrastrapies"] = {
191760,
},
["Marcar explorador"] = {
191763,
},
["Descenso en picada"] = {
191767,
191774,
193592,
193596,
237688,
248829,
248830,
256244,
264208,
264607,
275346,
276108,
277800,
277801,
317370,
317378,
327458,
328937,
},
["Viento a favor"] = {
191771,
191772,
},
["6.2 Shipyard - Tutorial Part 4 - Summon - Alliance"] = {
191776,
191796,
},
["Hurgando"] = {
191778,
228929,
243707,
243711,
302471,
327844,
331337,
396582,
397613,
428111,
432272,
444380,
460176,
464741,
468263,
1220866,
1243143,
1243147,
1243150,
1243817,
1286603,
1296412,
},
["Mod escama 200%"] = {
191779,
},
["Conversación de Vethir"] = {
191780,
},
["Invocar a Arator"] = {
191782,
1232071,
1232073,
},
["Guardián herido"] = {
191788,
},
["7.0 Dalaran - Aplicar avisos al jugador"] = {
191791,
},
["Duelo 2"] = {
191793,
},
["Ídolos pestilentes"] = {
191795,
191810,
},
["Espíritus viles"] = {
191800,
191892,
201173,
207971,
234152,
240327,
240329,
240340,
},
["Vethir Talk Trigger"] = {
191801,
191802,
193485,
193493,
},
["Azsuna seleccionada"] = {
191808,
},
["Val'Sharah seleccionado"] = {
191809,
},
["Selección del jugador"] = {
191811,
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
213702,
219907,
222871,
222877,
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
["Stormheim seleccionado"] = {
191812,
},
["Elegido por Altamontaña"] = {
191813,
},
["Activar caja celeste de lluvia"] = {
191815,
},
["Activar caja celeste de relámpagos"] = {
191816,
},
["Estado de hambre de Silgryn"] = {
191817,
},
["Puente detonante"] = {
191819,
},
["Fantasma durmiente"] = {
191820,
},
["Estallido furioso"] = {
191823,
202765,
216833,
},
["Calavera de Mandoneo"] = {
191824,
201095,
},
["Estado de hambre de Thalyssra"] = {
191825,
},
["Bombardeo rocoso"] = {
191826,
191834,
191836,
191852,
191854,
},
["Destruyendo propagador vil"] = {
191827,
207501,
},
["7.0 Dalaran - Perro furioso"] = {
191828,
},
["¡Más espíritu!"] = {
191830,
},
["Grapple Credit"] = {
191831,
},
["7.0Dalaran - Rince Winded - Invocar Perro furioso"] = {
191832,
},
["Despawn Non-Holiday Guards"] = {
191838,
},
["Chequeo de tanques"] = {
191842,
},
["Flor conmemorativa"] = {
191846,
},
["Cosméticos de aparición de doncella escudera"] = {
191851,
},
["Llamas furiosas"] = {
191853,
202919,
394044,
394045,
394073,
},
["Herida tóxica"] = {
191855,
},
["7.0 Dalaran - Interacción con Perro furioso"] = {
191860,
},
["Poder de la Vorágine"] = {
191861,
191877,
},
["Regeneración fundida"] = {
191862,
},
["Sin cráneo"] = {
191872,
},
["Invocar a Rosalyn"] = {
191874,
},
["Rosalyn está cerca"] = {
191875,
},
["Demon Detainment: Weaken Demon 02"] = {
191879,
},
["Demon Detainment: Weaken Demon 01"] = {
191880,
},
["Pentagolpe"] = {
191883,
191884,
191885,
},
["Tormenta de espadas"] = {
191893,
241954,
241955,
241956,
},
["Ráfaga de niebla"] = {
191894,
328748,
343819,
347647,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["Olmyr el Iluminado - Cosméticos de aparición"] = {
191899,
},
["Caparazón dentado"] = {
191904,
},
["Retención"] = {
191905,
191925,
205596,
},
["Selección de Ronos"] = {
191910,
},
["Animation Test - ArtFistsLoop"] = {
191912,
192575,
},
["Animation Test - ArtDualLoop - Glaives"] = {
191913,
},
["Animation Test - ArtBowLoop"] = {
191914,
192577,
},
["Rotando"] = {
191917,
},
["Cara Melo"] = {
191920,
},
["Caballero de la muerte - Formación de orden"] = {
191921,
218548,
},
["Transformar: taladora terránea"] = {
191923,
},
["Potenciación mística: sagrada"] = {
191924,
192133,
192152,
},
["Efecto de runa"] = {
191926,
},
["Solsten - Cosméticos de aparición"] = {
191932,
192147,
},
["Saludo de Amal'thazad"] = {
191936,
191984,
},
["Domar Arru"] = {
191937,
},
["Saludo de Lady Alistra"] = {
191939,
191986,
},
["Saludo de Lord Thorval"] = {
191940,
191985,
},
["Golpes siniestros"] = {
191941,
204151,
215658,
215659,
363073,
},
["Técnica de minería: depósito de piedra ley"] = {
191943,
191947,
191950,
},
["Técnica de minería: veta de piedra ley"] = {
191944,
191951,
191952,
},
["Técnica de minería: piedra ley viviente"] = {
191945,
191953,
191954,
},
["Estallido hediondo"] = {
191955,
191974,
194242,
201714,
214720,
214721,
215589,
215590,
215591,
215592,
215593,
},
["Técnica de minería: depósito de laja vil"] = {
191956,
191957,
191958,
},
["Técnica de minería: veta de laja vil"] = {
191959,
191961,
191963,
},
["Lanza con púas"] = {
191960,
191972,
191980,
192024,
194673,
194674,
198927,
201238,
215400,
265376,
},
["Fragmento de asedio"] = {
191962,
},
["Técnica de minería: laja vil viviente"] = {
191964,
191965,
191966,
},
["Gruñoncitos"] = {
191967,
},
["Técnica de minería: Azufre infernal"] = {
191968,
191969,
191971,
},
["Rayo arqueado"] = {
191976,
191978,
218531,
},
["Muerte falsa del guerrero e invocación"] = {
191979,
205720,
},
["Estallido congelante"] = {
191982,
191988,
191990,
285173,
285177,
285179,
285181,
285184,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["Teletransporte en picada de guerrero"] = {
191983,
193446,
},
["Espíritu restituido"] = {
191993,
191996,
},
["Energías ocultas"] = {
191999,
204153,
204154,
},
["Potenciación mística: trueno"] = {
192008,
192132,
192150,
},
["Amateur Hour: Hunter Invis"] = {
192009,
},
["Invocar engendro de hidra"] = {
192010,
},
["Seguidor de estación: Lord Maxwell Neófitus"] = {
192011,
},
["Seguidor de estación: Vindicador Boros"] = {
192012,
},
["Seguidor de estación: Aponi Crin Brillante"] = {
192013,
},
["Linterna de oscuridad"] = {
192015,
192019,
195460,
199825,
228619,
228621,
},
["Sudario de concentración"] = {
192016,
},
["Lanza de luz"] = {
192017,
198058,
198059,
198060,
198072,
198284,
198285,
198396,
441815,
441816,
441818,
},
["Chequeo de combate de Ysera"] = {
192025,
192026,
},
["Almas turbulentas"] = {
192032,
241118,
241645,
242898,
},
["Seguidor de estación: Lady Liadrin"] = {
192036,
},
["Expulsar Luz"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214198,
214200,
228028,
228029,
228030,
},
["Spawn Sabletalon"] = {
192045,
},
["Aura de ritual"] = {
192051,
231328,
231333,
},
["Gritos de desesperación"] = {
192061,
},
["Efecto de hueso"] = {
192062,
},
["Misión de juramento de Mograine completada"] = {
192064,
},
["Final de conversación de Magnar"] = {
192065,
},
["Invocar efecto de hueso"] = {
192069,
},
["Guardián de la naturaleza"] = {
192076,
192123,
192129,
},
["Tótem de Ráfaga de viento"] = {
192077,
192078,
243002,
243003,
},
["Salto a Bastión del Cielo"] = {
192084,
192085,
216016,
},
["Bestia de pesadilla - Estrangular"] = {
192086,
},
["Asalto abrasador"] = {
192087,
268429,
},
["Espíritu elegante"] = {
192088,
},
["Trituradora inactiva"] = {
192093,
},
["Elemental inestable"] = {
192101,
},
["Recuperar guja"] = {
192105,
192107,
193575,
211068,
},
["Destrucción de ritual"] = {
192110,
197731,
},
["Lanzamiento inverso de silla de montar 1 1"] = {
192114,
},
["Grito devastador"] = {
192115,
192116,
235969,
236515,
236772,
238418,
255776,
},
["Patear carnada"] = {
192117,
},
["¡De pie!"] = {
192118,
},
["Comer raciones"] = {
192119,
},
["Bendición de los sables de la noche"] = {
192122,
},
["Bendición del oso"] = {
192127,
},
["Rastreador de potenciación mística"] = {
192130,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["Golpe de relámpago"] = {
192138,
192271,
192274,
192794,
193820,
193821,
193883,
194010,
197925,
198911,
198913,
198914,
198917,
198918,
210842,
218963,
238621,
245134,
245135,
245138,
258857,
276278,
283187,
283209,
284078,
284087,
284097,
310057,
310066,
310851,
312051,
356702,
356704,
356744,
356745,
363758,
372139,
376078,
376082,
376087,
376356,
376385,
376681,
377120,
377127,
377131,
377727,
377729,
377763,
381442,
384185,
384186,
384316,
393218,
394868,
394871,
394873,
395283,
396607,
396608,
396609,
396987,
397576,
433857,
433859,
435791,
462845,
1236111,
1251370,
1311712,
},
["Return to the Black Temple: Quest Completion"] = {
192140,
},
["Return to the Black Temple: Teleport"] = {
192141,
},
["Seguidor: Nazgrel"] = {
192144,
},
["Revelación de Balnazzar"] = {
192145,
192146,
},
["Romper piedra"] = {
192148,
286008,
286009,
},
["Seguidora: Lynore Ventostryke"] = {
192151,
},
["ABRIR POR FAVOR"] = {
192154,
193272,
},
["Cancelar invocación de piedra rúnica"] = {
192159,
192160,
192161,
},
["Hilador espectral"] = {
192162,
},
["Saco de arañas"] = {
192164,
192165,
},
["Saco de arañas espectrales"] = {
192166,
192167,
},
["Desterrar cofre (azul)"] = {
192168,
},
["Conversación de Havi"] = {
192170,
},
["Trozando"] = {
192171,
1234313,
1234317,
},
["Revolviendo"] = {
192172,
192175,
256523,
257808,
259900,
311655,
412711,
425836,
},
["Tormenta salvaje"] = {
192173,
},
["Revolver estofado"] = {
192176,
},
["Ciclón devastador"] = {
192177,
192179,
192180,
192181,
192182,
192183,
192184,
},
["Teletransporte de Navarrogg"] = {
192186,
246961,
},
["Cerebro de IA - Necesidad de IA - Quitar necesidad (anular puntos)"] = {
192187,
},
["Liberar a Altruis: Maestro"] = {
192192,
},
["Fragmento de voluntad"] = {
192197,
192207,
},
["Verificando contenidos"] = {
192199,
},
["Teletransporte: Altamontaña"] = {
192201,
},
["Alma miserable"] = {
192209,
192212,
},
["Aura de prevención de clon personal"] = {
192210,
192213,
239981,
239982,
},
["Invocar fragmento"] = {
192211,
192487,
192490,
},
["Mantener invocar fragmento"] = {
192216,
192488,
192491,
},
["Sin guardias"] = {
192221,
223202,
},
["Tótem de Magma líquido"] = {
192222,
192223,
192226,
},
["Moneda de muchas caras"] = {
192225,
},
["Their Numbers Are Legion: Bridge TH Conversation + Kill Credit"] = {
192228,
},
["Guardias de las cloacas"] = {
192229,
223203,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["Poción de protección vil"] = {
192233,
},
["Fusión elemental"] = {
192235,
},
["Receta: Barra de acero demoníaco"] = {
192236,
},
["Receta: Guardabrazos de acero demoníaco"] = {
192239,
},
["Habilitar JcJ"] = {
192243,
},
["Deshabilitar JcJ"] = {
192244,
},
["Barrera de contención cosmética"] = {
192245,
},
["Tormenta estruendosa"] = {
192246,
210797,
372524,
372526,
},
["Furia encadenada"] = {
192247,
},
["Evento A 1 de clon personal"] = {
192248,
},
["BOT - Regeneración de salud del jugador"] = {
192251,
},
["Destruyendo cosechador de almas"] = {
192252,
201623,
231491,
},
["Their Numbers Are Legion: Soul Harvester Destroyed 02 - Missile"] = {
192256,
},
["Their Numbers Are Legion: Soul Fragment, Demon Variant"] = {
192258,
},
["Muñeco de excavación"] = {
192259,
192301,
},
["Marca del acechador"] = {
192260,
193548,
193564,
195696,
},
["Generic - Timer Aura - Duration from Points (Override in Milliseconds)"] = {
192261,
},
["Convocando"] = {
192262,
229270,
324812,
352145,
353215,
353260,
467003,
},
["Illidari moribundo"] = {
192264,
},
["Convocación del maestro"] = {
192265,
},
["Enfoque de Cuenca del Río"] = {
192268,
197459,
},
["Afanar"] = {
192272,
210216,
210217,
1216621,
},
["Recolectar piezas de tortuga"] = {
192273,
},
["Enter the Illidari: Ashtongue - Quest Complete"] = {
192275,
},
["Recolectando muestras de sangre"] = {
192276,
},
["Dummy Burrow End"] = {
192277,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["Invocar a Koltira"] = {
192285,
192286,
192290,
},
["Un festín para los ojos"] = {
192287,
192333,
},
["Invocar seguidor caballero de la Muerte"] = {
192292,
},
["Teletransporte: Sala de retratos"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Structure Explosion on All Bunnies"] = {
192296,
},
["Mantener invocación de Ashildir"] = {
192299,
192471,
},
["Muñeco de excavación (2° efecto)"] = {
192302,
},
["Ojo de la Tormenta"] = {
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
420610,
},
["Desaparecer a Ashildir"] = {
192308,
},
["7.0 Dalaran - Aplicar aviso de reacción al jugador"] = {
192309,
},
["Espadas tóxicas"] = {
192310,
269298,
269302,
1307348,
},
["Entregando muestras"] = {
192313,
192314,
},
["Desaparecer en las sombras"] = {
192323,
},
["Espadas equilibradas"] = {
192326,
201470,
},
["Seguidor: Nazgrim"] = {
192332,
},
["Extrayendo toxinas"] = {
192334,
},
["Genérico - Aura de temporizador - Duración de puntos (Anulación en segundos)"] = {
192338,
},
["Ping Test"] = {
192339,
},
["Follower: Thassarian"] = {
192341,
},
["Luring Irewing: Irewing Dies"] = {
192343,
},
["Caminante de las Sombras"] = {
192345,
},
["Maestro asesino"] = {
192349,
255989,
256735,
470676,
},
["Their Numbers Are Legion: Soul Harvester - Soul Siphon"] = {
192352,
},
["Invocar taxi de Lorna 1"] = {
192354,
},
["Invocar a Evan O'Shivers"] = {
192356,
},
["Larry Test 1"] = {
192360,
},
["Semilla corrupta"] = {
192361,
192371,
192383,
430046,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["Enfoque de Mesa"] = {
192363,
},
["Invocar Lorna taxi 2"] = {
192364,
},
["Larry Test 2"] = {
192365,
},
["Invocar Lorna taxi 3"] = {
192368,
},
["Teletransporte de llegada de Navarrogg"] = {
192369,
},
["Arrastrar objeto"] = {
192374,
},
["Ping de Explosión"] = {
192375,
222056,
},
["Cuchillos venenosos"] = {
192376,
192380,
},
["Barra de experiencia Addie"] = {
192381,
195742,
197877,
},
["Deseo de matar"] = {
192384,
242164,
},
["Seguidor obtenido"] = {
192385,
192386,
},
["Maldición de las profundidades"] = {
192388,
217146,
220565,
220570,
440622,
470588,
},
["Dominación de Helya"] = {
192395,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["Transformación de obrero Addie"] = {
192397,
},
["Vínculo demoníaco"] = {
192399,
},
["Reuniendo muestras de añublo"] = {
192408,
},
["Estás perdido"] = {
192413,
},
["Cosmetic - EmoteEat Rat - EJL"] = {
192416,
},
["Cosmetic - SitGround"] = {
192417,
},
["Presteza de las Sombras"] = {
192422,
},
["Oleada de toxinas"] = {
192424,
192425,
},
["Invocar - Llave de Charon - Almas libres: kvaldir maldito"] = {
192426,
},
["Invocar - Llave de Charon - Almas libres: kvaldir maldito - Seguidor"] = {
192429,
},
["Etiquetar jugador"] = {
192430,
},
["Desaparecer Llave de Charon"] = {
192435,
},
["Invocar contendiente belicista"] = {
192443,
192466,
},
["Daga corrupta"] = {
192445,
192469,
},
["Teletransporte: Val'sharah"] = {
192446,
},
["Perseverancia sombría"] = {
192447,
},
["Escudo de carne"] = {
192453,
319289,
319290,
319357,
323190,
323249,
338435,
338438,
341977,
341983,
356240,
},
["Eliminando espada corrupta"] = {
192456,
},
["Cortavenas"] = {
192457,
},
["Coagulopatía"] = {
192460,
391477,
391481,
},
["Putrefacción que consume todo"] = {
192464,
},
["Teletransporte: El Abrasacielos"] = {
192465,
},
["Escolta Oro Adalid"] = {
192467,
192727,
205051,
},
["Escape de Dargrul"] = {
192468,
},
["Un diminuto disfraz de espantapájaros"] = {
192472,
},
["Flanco descompuesto"] = {
192475,
},
["Teletransporte: La flota de la Dama Oscura"] = {
192477,
},
["Sujeto de prueba"] = {
192478,
},
["Preparándose para el ritual"] = {
192482,
},
["Transición vil"] = {
192484,
},
["Recolectando extracto destilado"] = {
192494,
},
["Transportando extracto destilado"] = {
192496,
},
["Sosteniendo el Orbe de Odyn"] = {
192498,
},
["Lanzar extracto"] = {
192499,
},
["Marcar conejitos cadena"] = {
192500,
},
["Cancelar Fragmento de voluntad"] = {
192509,
},
["Cancelar Fragmento de fuerza"] = {
192510,
},
["Cancelar Fragmento de valor"] = {
192512,
},
["Pútrido"] = {
192513,
203315,
433099,
433649,
},
["Danza de la oscuridad"] = {
192514,
},
["Cancelar mantener invocar a Ashildir"] = {
192518,
192684,
},
["Reutilizar basura de los Bajos Fondos"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["Nacimiento de larva"] = {
192532,
192534,
},
["Quitando maldición"] = {
192533,
},
["Arreglando"] = {
192535,
290637,
333725,
407304,
445540,
446784,
},
["Rompehuesos"] = {
192538,
211936,
211941,
269188,
1220869,
},
["Montar Val'kyr"] = {
192541,
},
["Colmillos vampíricos"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["[UNUSED]"] = {
192554,
282847,
},
["Trampa fija"] = {
192555,
},
["Tribuna de Halloween"] = {
192556,
},
["Destrozar esqueleto"] = {
192558,
225062,
},
["Liberar a Altruis: Revisar"] = {
192560,
},
["¡Enciéndete!"] = {
192561,
},
["Marcar carcelero descompuesto"] = {
192564,
},
["Sed insaciable"] = {
192567,
210081,
210083,
216019,
326982,
333119,
},
["Boca infernal"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["Poder de Aegwynn"] = {
192581,
193779,
211002,
},
["Haz del inquisidor"] = {
192596,
192597,
},
["Bomba de ampollas"] = {
192598,
},
["Reaplicando extracto"] = {
192599,
},
["Aguja de la aflicción"] = {
192603,
},
["Before We're Overrun: Spire of Woe - Area Trigger"] = {
192604,
},
["Conversación: Llegada a la Cámara de Illidan"] = {
192605,
},
["Activador de conversación de Ashildir"] = {
192606,
},
["Val'kyr periódico"] = {
192616,
},
["Inundación masiva"] = {
192617,
192619,
192620,
},
["Piroclasta"] = {
192621,
248604,
},
["Furia de Ra-den"] = {
192623,
192624,
192625,
},
["Conversación: Combate A"] = {
192626,
},
["Conversación: combate B"] = {
192627,
},
["Conversación: combate C"] = {
192628,
},
["Infierno volcánico"] = {
192630,
205532,
205533,
},
["Aguas turbulentas"] = {
192632,
192633,
197752,
197753,
197858,
216197,
288068,
289885,
314150,
314152,
314154,
314162,
358298,
394493,
394495,
394497,
394507,
},
["Kill Credit - Vrykul maldito"] = {
192634,
},
["Biescarcha"] = {
192635,
215634,
},
["Machaque tormentoso"] = {
192636,
},
["Capturando gusano"] = {
192638,
},
["Gusano capturado"] = {
192639,
},
["Lanzapestes"] = {
192641,
},
["Conversación de prueba de obliterium"] = {
192650,
},
["Explosión de brazal"] = {
192655,
},
["Bolsa de trucos"] = {
192657,
192661,
312411,
318128,
},
["Cortar potenciado"] = {
192658,
194528,
},
["Crédito por concejo"] = {
192659,
},
["Conversación de concejo"] = {
192662,
},
["Conversación: pelea"] = {
192663,
},
["Before We're Overrun: Fel Beam"] = {
192664,
196652,
196653,
196654,
},
["Égida de la Legión"] = {
192665,
221754,
},
["Efecto de abandonar Helheim"] = {
192668,
},
["Teletransporte de salida de Helheim"] = {
192669,
192670,
192671,
192672,
},
["Tornado místico"] = {
192673,
192675,
192679,
192680,
192681,
193014,
304170,
304171,
304172,
304175,
304176,
},
["Algoasí Vil"] = {
192674,
},
["Levitate Bunny Eject"] = {
192676,
},
["Portal del Señor del foso"] = {
192682,
},
["Activador de corrida de Ashildir"] = {
192683,
},
["Cancelar aura - Sosteniendo la llave de Charon"] = {
192685,
},
["Bomba destructora de la Legión"] = {
192686,
192687,
},
["Interactuar: Uriah"] = {
192690,
},
["Tormentas iracundas"] = {
192696,
198361,
},
["Visual de Vuelo de Valkyra"] = {
192699,
},
["Torrente de almas"] = {
192714,
199514,
199515,
199516,
199519,
328323,
328377,
328378,
},
["Their Numbers Are Legion: Torrent of Souls Beam"] = {
192715,
},
["¡NEGARSE!"] = {
192724,
192725,
},
["Golpes de relámpagos"] = {
192728,
192732,
192736,
192737,
192741,
192796,
192989,
192990,
376126,
384450,
384451,
388629,
391402,
397577,
434969,
473333,
1223916,
},
["Pergamino de conocimiento olvidado"] = {
192729,
192730,
192731,
192748,
192749,
192802,
},
["Catapulta de ataque/lanzamiento"] = {
192733,
},
["Catapulta cerca"] = {
192734,
},
["Cosméticos de aparición de Val'kyr"] = {
192735,
},
["Conversación: Broma de piloto gnomo"] = {
192738,
},
["Charco de la sentencia: Reproducir video \"Presagista\""] = {
192739,
},
["Charco de la sentencia: Evento de activación"] = {
192740,
},
["Disfraz de alimaña convincente"] = {
192744,
194690,
194691,
194692,
194693,
195427,
},
["Fortaleza de Helya"] = {
192747,
},
["Oculto en las Sombras"] = {
192750,
204461,
},
["Bengala de señalización (Horda)"] = {
192755,
},
["Conversación: Khadgar"] = {
192756,
},
["Perdición de Reyes"] = {
192759,
192760,
192853,
214320,
214905,
222062,
},
["Runa Vantus: Nythendra"] = {
192761,
192809,
192861,
192892,
208844,
},
["Runa Vantus: Il'gynoth, el Corazón de la Corrupción"] = {
192762,
192810,
192862,
192893,
208845,
},
["Runa Vantus: Dragones de Pesadilla"] = {
192763,
192811,
192863,
192894,
208846,
},
["Runa Vantus: Xavius"] = {
192764,
192812,
192864,
192895,
208847,
},
["Runa Vantus: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
208848,
},
["Runa Vantus: Cenarius"] = {
192766,
192814,
192866,
192897,
208849,
},
["Runa Vantus: Skorpyron"] = {
192767,
192815,
192867,
192898,
208850,
},
["Runa Vantus: Anomalía cronomática"] = {
192768,
192816,
192868,
192899,
208851,
},
["Runa Vantus: Trilliax"] = {
192769,
192817,
192869,
192900,
208852,
},
["Runa Vantus: Hoja de Hechizo Aluriel"] = {
192770,
192818,
192870,
192901,
208853,
},
["Runa Vantus: Tichondrius"] = {
192771,
192819,
192871,
192902,
208854,
},
["Runa Vantus: Alto botanista Tel'arn"] = {
192772,
192820,
192872,
192903,
208855,
},
["Runa Vantus: Krosus"] = {
192773,
192821,
192873,
192904,
208856,
},
["Runa Vantus: Estrella Augur Etraeus"] = {
192774,
192822,
192874,
192905,
208857,
},
["Runa Vantus: gran magistrix Elisande"] = {
192775,
192823,
192875,
192906,
208858,
},
["Runa Vantus: Gul'dan"] = {
192776,
192824,
192876,
192907,
208859,
235167,
},
["Kit de novela de romance tórrida"] = {
192804,
211981,
},
["Glifo de desvanecimiento fantasmal"] = {
192838,
219669,
},
["Grimorio del diablillo vil"] = {
192839,
219425,
},
["Glifo de chispas"] = {
192840,
219573,
},
["Glifo de Apagón"] = {
192841,
219693,
},
["Glifo del centinela"] = {
192842,
},
["Glifo de Relámpago de grulla crepitante"] = {
192843,
219513,
},
["Glifo del Raptor espectral"] = {
192844,
212631,
},
["Glifo de Bengala Estelar"] = {
192845,
212462,
},
["Glifo de la Reina"] = {
192846,
212642,
},
["Glifo de las almas tocadas por la vileza"] = {
192849,
219713,
},
["Glifo de llamas chisporroteantes"] = {
192850,
219831,
},
["Glifo de alas fangosas"] = {
192851,
220083,
220179,
},
["Glifo de alas rasgadas"] = {
192852,
220221,
220226,
},
["Tarot de profecía"] = {
192854,
192855,
192856,
},
["Consumible Arcano pequeño"] = {
192857,
},
["Thalyssra Rep - Pequeño"] = {
192858,
},
["10 de maná ancestral"] = {
192922,
},
["Sangre del asesinado"] = {
192923,
192925,
},
["Firma el contrato"] = {
192924,
},
["Consumible Arcano grande"] = {
192926,
},
["Consumible Arcano enorme"] = {
192927,
},
["Teletransportar al flashback de Huln"] = {
192934,
193751,
},
["Garra de Dargrul"] = {
192936,
195593,
195596,
195602,
},
["Maestría vil"] = {
192939,
234244,
},
["Carga carroñera"] = {
192949,
192950,
192951,
},
["Destruyendo tótem"] = {
192952,
200413,
262225,
},
["7.0 Dalaran - Push Advert - Mammoth Parade - BJI"] = {
192957,
},
["7.0 Dalaran - Impose Need - Mammoth Parade - BJI"] = {
192958,
},
["Receta: Glifo de clase"] = {
192962,
},
["Conversación de concejo - Aceptación de misión"] = {
192965,
},
["Golpes de relámpagos dirigidos"] = {
192966,
},
["Lanzar disco"] = {
192968,
},
["Regresar disco"] = {
192982,
},
["Add Currency"] = {
192983,
},
["Grito de cólera"] = {
192985,
},
["Sustraer monedas"] = {
192994,
},
["Huln Flashback: Summon Vehicle"] = {
192995,
193750,
194244,
},
["Tallado salvaje"] = {
192997,
193237,
321818,
321819,
},
["Disfraz de cuervoso de Shwayder"] = {
192999,
},
["Red Aura - Self"] = {
193000,
},
["Sediento de sangre"] = {
193001,
214458,
1254689,
1254690,
1254691,
},
["Dalaran 7.0 - Inicializar desfile de mamut - BJI"] = {
193003,
},
["Receta: Tarot de profecía"] = {
193005,
193386,
193527,
},
["La prisión del carcelero"] = {
193006,
193009,
193010,
193057,
193059,
203923,
},
["Rapiñador de arboleda"] = {
193007,
},
["Pisotón arpón"] = {
193008,
193718,
193719,
193722,
225478,
},
["Actitud de combate"] = {
193011,
463906,
464877,
465221,
467598,
467600,
1272844,
},
["Armonía de Obliterium"] = {
193020,
},
["Ayudante de Obliterium (NO SE MUESTRA)"] = {
193021,
},
["Canalizar poder del artefacto"] = {
193025,
},
["Alimenta a Thalyssra"] = {
193044,
193123,
223434,
},
["Potenciar a Thalyssra"] = {
193045,
193126,
},
["Explosión gaseosa"] = {
193047,
214972,
},
["Receta: Glifo de alas fangosas"] = {
193049,
},
["Receta: Glifo de las almas tocadas por la vileza"] = {
193050,
},
["Invocar a los mares"] = {
193051,
193054,
193055,
},
["Invocar dracos de la tormenta"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["Tormenta de sanación"] = {
193058,
215257,
},
["Duna arenosa"] = {
193060,
193061,
193064,
193066,
},
["Ping Thrall"] = {
193062,
193321,
},
["Luz protectora"] = {
193063,
193065,
198745,
1258877,
1258878,
},
["Aura de área genérica de desmonte de volador"] = {
193068,
},
["Canal de la cámara del Vacío"] = {
193071,
193084,
193087,
},
["Reutilizar"] = {
193072,
},
["La tormenta inminente"] = {
193073,
},
["Teletransporte genérico a ubicación segura"] = {
193074,
},
["Aura de área genérica de teletransporte de jugador volando/cayendo a ubicación segura"] = {
193076,
},
["Colocando gasas en las heridas"] = {
193077,
},
["30 de maná ancestral"] = {
193080,
},
["70 de maná ancestral"] = {
193081,
},
["Barrido flebotómico"] = {
193083,
193092,
},
["Ritual de Baric - Ver runas"] = {
193086,
},
["Invocar vehículo final"] = {
193094,
},
["Dejando caer el martillo"] = {
193100,
},
["Marcador de cronoviaje TBC"] = {
193101,
196969,
472067,
},
["Marcador de cronoviaje WLK"] = {
193102,
196970,
472068,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["Marcador de misión de evento de refriega"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["Marcador de misión de evento de campo de batalla"] = {
193106,
},
["Marcador de misión de evento de duelo de mascotas"] = {
193107,
196645,
},
["Pilar vorágine potenciado"] = {
193114,
},
["Hoja de Luz"] = {
193115,
214081,
288791,
},
["En busca de la Luz"] = {
193116,
193117,
},
["Invocar a Darahir"] = {
193122,
},
["Destruir resguardo"] = {
193124,
},
["Alimentar a Silgryn"] = {
193129,
193130,
},
["Engendrar al vigía supremo Felorax"] = {
193131,
},
["Potenciar a Silgryn"] = {
193132,
193133,
},
["Castigo"] = {
193134,
227854,
319212,
319215,
319221,
339447,
340042,
383136,
392263,
403530,
},
["Invocar a Mograine"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["Tauren petrificado"] = {
193139,
},
["Seguidor de estación: Alto señor Darion Mograine"] = {
193140,
},
["Seguidor de estación: Thassarian"] = {
193141,
},
["Seguidor de estación: Koltira Tejemuerte"] = {
193142,
},
["Infusión de cristal"] = {
193143,
193144,
},
["Envalentonado"] = {
193145,
193146,
193151,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["Resurgimiento de la Luz"] = {
193157,
},
["Animation Test - ArtDualLoop - Swords"] = {
193158,
},
["Animation Test - ArtDualLoop - Daggers"] = {
193160,
},
["Animation Test - ArtDualLoop - Mace + Offhand"] = {
193161,
},
["Animation Test - ArtDualLoop - Maces"] = {
193162,
},
["Guardián de la jauría de lobos"] = {
193170,
},
["Explosión elemental potenciada por vorágine"] = {
193172,
193197,
},
["Manía"] = {
193173,
195290,
},
["Kill Credit: Illidari Prisoner"] = {
193174,
},
["Objeto 7.0 - Viñeta - Stormheim - Proc de manada de lobos"] = {
193179,
},
["¿En qué número de hechizo vamos?"] = {
193181,
},
["Carga turbo"] = {
193187,
193188,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
},
["5% Credit"] = {
193191,
197885,
},
["Patear taza"] = {
193194,
193203,
},
["Fortaleza de la mente"] = {
193195,
},
["Conducto de tormenta"] = {
193196,
329530,
1217092,
1223529,
},
["Teletransporte: fuera de Sacerdote abisal"] = {
193198,
},
["Teletransporte: Sacerdote abisal"] = {
193199,
},
["Decirle al jugador que invoque Explosión elemental"] = {
193200,
},
["Texto de cuartel destruido"] = {
193201,
193204,
},
["Malfurion Holdout Kill Credit"] = {
193202,
},
["Tichondrius Kill Credit"] = {
193212,
232584,
232585,
},
["Umbilicus Eternus"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["Hoja danzante"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
247270,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["Jaula kvaldir"] = {
193215,
204001,
204002,
204003,
204005,
204057,
204058,
204059,
204060,
},
["Taza sangre vil"] = {
193217,
},
["Muñeco Eche'ro"] = {
193220,
},
["Equipar gujas de guerra"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["Vientos de desvío de la grulla"] = {
193231,
193232,
},
["Conversación de refugiado"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["Pergaminos de la grulla"] = {
193248,
193250,
},
["Get to High Ground - Abandon"] = {
193251,
},
["Presa detectada"] = {
193252,
251987,
},
["Credit - Shard Collected"] = {
193253,
},
["Sangrado abundante"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["Recuerdo de la naturaleza"] = {
193264,
},
["Transform - Seacursed Spearman"] = {
193266,
},
["Machaque atrapador"] = {
193268,
193276,
209824,
},
["Activar pozo de esencia"] = {
193269,
193277,
193278,
},
["Machaque de muro"] = {
193275,
209827,
},
["Hijo de Cocosangre"] = {
193279,
},
["Vigor de vrykul"] = {
193283,
},
["Cancelar Carga Huln"] = {
193286,
},
["Rostro de los vrykul"] = {
193287,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["Repulsión de brumas"] = {
193289,
},
["Diario de herboristería"] = {
193290,
},
["7.0 Stormheim - Recompensa de viñeta - Calamar principal - BJI"] = {
193291,
},
["Aethril"] = {
193292,
193293,
193294,
211262,
211268,
},
["Frondasueño"] = {
193295,
193296,
193297,
211263,
211269,
},
["Vulpinia"] = {
193298,
193299,
193300,
211085,
211264,
},
["Fjarnskaggl"] = {
193301,
193302,
193303,
211098,
211266,
},
["Rosa luz estelar"] = {
193304,
193305,
193306,
211100,
211267,
},
["Hierba vil"] = {
193307,
193308,
193309,
211090,
211265,
},
["Lanzar barco de juguete vrykul"] = {
193310,
},
["Regalo de Aviana"] = {
193313,
296240,
},
["Invocar a Vethir"] = {
193327,
193328,
193329,
193330,
193336,
193341,
193342,
},
["Memoria del espíritu de Helheim"] = {
193333,
},
["Saltar a la gesta Furia"] = {
193334,
193335,
232639,
232731,
232825,
},
["Mordedura de Fenri"] = {
193339,
193340,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Explosión de caos"] = {
193344,
400407,
400411,
401198,
},
["Gema incrustada de percebe"] = {
193345,
},
["Espiral de lava"] = {
193354,
},
["Precisión brutal"] = {
193357,
},
["Gran combate cuerpo a cuerpo"] = {
193358,
315997,
},
["Emblema verdadero"] = {
193359,
},
["ABuczacki Test Spell"] = {
193360,
},
["Marcar a Vethir"] = {
193362,
},
["Receta: Pergamino de conocimiento olvidado"] = {
193363,
},
["Absorbiendo"] = {
193365,
217184,
224447,
239492,
255725,
280636,
290822,
291566,
294032,
294034,
342342,
342345,
342346,
342347,
368709,
369028,
373154,
373155,
374068,
},
["Maná en tierra"] = {
193366,
},
["Crispin"] = {
193368,
},
["Visual de orbe Arcano"] = {
193369,
},
["Negociaciones diminutas"] = {
193370,
194133,
},
["Llamado a El Vacío"] = {
193371,
},
["Debajo de las profundidades"] = {
193375,
193376,
},
["Portal Astral"] = {
193377,
204688,
206486,
210252,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["Trampa de herboristería: Frondasueño (saludable)"] = {
193379,
},
["Trampa de herboristería: Frondasueño (Pesadilla)"] = {
193380,
},
["Trampa de herboristería: vulpinia"] = {
193381,
},
["Trampa de herboristería: fjarnskaggl"] = {
193382,
},
["Trampa de herboristería: rosa luz estelar"] = {
193383,
},
["Trampa de herboristería: hierba vil"] = {
193384,
},
["The Keystone: Quest Completion -  Play Metamorphosis Scene"] = {
193387,
},
["Emmigosa"] = {
193388,
},
["Despejar espejos"] = {
193389,
},
["Comenzó a virar a la izquierda"] = {
193390,
},
["Comenzó a virar a la derecha"] = {
193391,
},
["Fuego de pesadilla"] = {
193395,
},
["Activate Object - Custom"] = {
193405,
},
["Player Tether"] = {
193407,
},
["Invocar ancestro inquieto"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2 (Blue)"] = {
193414,
246418,
},
["Técnica de herboristería: Aethril (Rango 1)"] = {
193415,
},
["Técnica de herboristería: Aethril (Rango 2)"] = {
193416,
},
["Técnica de herboristería: Aethril (Rango 3)"] = {
193417,
},
["Técnica de herboristería: Frondasueño (rango 1)"] = {
193418,
},
["Técnica de herboristería: Frondasueño (rango 2)"] = {
193419,
},
["Técnica de herboristería: Frondasueño (rango 3)"] = {
193420,
},
["Técnica de herboristería: vulpinia (rango 1)"] = {
193421,
},
["Técnica de herboristería: vulpinia (rango 2)"] = {
193422,
},
["Técnica de herboristería: vulpinia (rango 3)"] = {
193423,
},
["Técnica de herboristería: fjarnskaggl (rango 1)"] = {
193424,
},
["Técnica de herboristería: fjarnskaggl (rango 2)"] = {
193425,
},
["Técnica de herboristería: fjarnskaggl (rango 3)"] = {
193426,
},
["Técnica de herboristería: rosa luz estelar (rango 1)"] = {
193427,
},
["Técnica de herboristería: Rosa luz estelar (rango 2)"] = {
193428,
},
["Técnica de herboristería: Rosa luz estelar (rango 3)"] = {
193429,
},
["Técnica de herboristería: hierba vil (rango 1)"] = {
193430,
},
["Técnica de herboristería: hierba vil (rango 2)"] = {
193431,
},
["Técnica de herboristería: hierba vil (rango 3)"] = {
193432,
},
["Gelatina de aguaturbia"] = {
193434,
},
["Invocar a Eche'ro"] = {
193436,
193437,
},
["Crédito de muerte de Caída de Ysera"] = {
193441,
193519,
},
["ABuczacki Test Spell 2 (AJB)"] = {
193442,
},
["Air Bubble Area Trigger"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["Mirada de la Legión"] = {
193456,
224804,
224805,
230150,
230152,
},
["Enredo de Eche'ro"] = {
193464,
},
["Maestría: Instrucción de francotirador"] = {
193468,
},
["Llamado eterno del Vacío"] = {
193470,
336214,
336216,
344751,
344753,
},
["Contrato mercenario"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["Yo soy EL MARTILLO MALDITO"] = {
193474,
},
["Columna de Luz"] = {
193476,
},
["Receta: naipe de la Luna Negra de la Legión"] = {
193479,
},
["Retar al Rey Tor"] = {
193481,
},
["Retar al Rey Ranulf"] = {
193482,
},
["Retar al Rey Bjorn"] = {
193483,
},
["Retar al Rey Haldor"] = {
193484,
},
["Armonía con la tempestad"] = {
193491,
197150,
197153,
211882,
},
["ANTIGUO - Vuela a la Costa Quebrada"] = {
193492,
},
["Venganza de Fathnyr"] = {
193495,
},
["Marea creciente"] = {
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
371425,
467665,
},
["Proc de Venganza de Fathnyr"] = {
193498,
},
["En cola para Ashran como parte de la facción opuesta"] = {
193499,
},
["Te dañas a ti mismo 20%"] = {
193500,
},
["Regresar al Valhallas"] = {
193501,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
