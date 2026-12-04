local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Apretón de Slad'ran"] = {
55093,
},
["Fiebre de Escarcha"] = {
55095,
67719,
67767,
69917,
195617,
195621,
283499,
292493,
314859,
1235371,
},
["Frenesí de mojo"] = {
55096,
55163,
},
["Invocar aparición"] = {
55097,
55205,
102200,
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Trampa de serpientes"] = {
55099,
55126,
55128,
},
["Rugido entumecedor"] = {
55100,
},
["Cornada decidida"] = {
55102,
59444,
},
["Puñalada decidida"] = {
55104,
},
["Grito entumecedor"] = {
55106,
},
["Destrero luminoso"] = {
55115,
},
["Snake Wrap - Kill Snakes"] = {
55127,
},
["Corriente de datos"] = {
55134,
},
["Mira buscacorazones"] = {
55135,
56478,
},
["Begin Approach A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["Prelanzamiento de Brunnhildar"] = {
55141,
},
["ProtoDrakeKill Credit"] = {
55143,
},
["Liberated Vrykul Kill Credit"] = {
55144,
},
["Liberated Kill Credit Script"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["Recuperar datos"] = {
55161,
},
["El Ocular: Transformar"] = {
55162,
},
["Grifo espectral presto"] = {
55164,
1289395,
},
["Combinar fragmentos de disco"] = {
55165,
},
["Periodic Proto-Landing A"] = {
55167,
},
["Fuego fatuo presto"] = {
55173,
},
["Cuchilla de cobalto afilada"] = {
55174,
},
["Cercenadora de cobalto indómita"] = {
55177,
},
["Emboscada de saronita"] = {
55179,
},
["Chafarote de saronita"] = {
55181,
},
["Palo para golpear de saronita furioso"] = {
55182,
},
["Filo de saronita corroído"] = {
55183,
},
["Abreheridas de saronita corroída"] = {
55184,
},
["Trituramentes de saronita"] = {
55185,
},
["Peto de conquista"] = {
55186,
},
["Quijotes de conquista"] = {
55187,
},
["Disco cargado"] = {
55197,
},
["Capa de cielos atormentados"] = {
55199,
},
["Hoja rauda de cobalto robusta"] = {
55200,
},
["Ablandador de cobalto"] = {
55201,
},
["Mandoble de cobalto forjado"] = {
55203,
},
["Hacha de guerra de cobalto con muesca"] = {
55204,
},
["Puntilla de saronita mortal"] = {
55206,
},
["Fundir acero de titanes"] = {
55208,
},
["Fundir titanio"] = {
55211,
},
["Histeria"] = {
55213,
55975,
201146,
223894,
250505,
292971,
294670,
312677,
456707,
},
["Avalancha"] = {
55216,
69455,
74196,
74197,
164919,
164921,
164922,
164923,
165424,
183088,
183092,
183094,
183095,
183100,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
419978,
419980,
419983,
419988,
420124,
},
["Presencia profana"] = {
55222,
},
["Escáner del archivista"] = {
55224,
},
["Rescatar a prisionero liberado"] = {
55227,
},
["Periodic Proto-Landing B"] = {
55228,
},
["Begin Approach B"] = {
55229,
},
["Periodic Proto-Landing C"] = {
55230,
},
["Begin Approach C"] = {
55231,
},
["Sangre vampírica"] = {
55233,
},
["Transición de vuelo"] = {
55238,
},
["Cadenas impresionantes"] = {
55240,
},
["Cadenas impresionantes ME"] = {
55241,
},
["Canalizar cadena de protodraco"] = {
55244,
},
["Tajo giratorio"] = {
55249,
55250,
59824,
59825,
115160,
115161,
156160,
156171,
156197,
156257,
},
["Towering Horror Knockback, Self Stun"] = {
55251,
},
["Equipo de construcción de robot chatarra"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["Aumentar efecto de sanación crítica un 3%"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["Descenso en picado de arpía"] = {
55263,
},
["Mirada sepulcral"] = {
55269,
},
["Cartucho de asedio"] = {
55274,
59392,
171605,
171606,
171641,
246826,
246837,
},
["2% de maná máximo"] = {
55275,
},
["Avanzar"] = {
55279,
55286,
84880,
252751,
269900,
271600,
279461,
299077,
361246,
363135,
},
["Quemar poco"] = {
55280,
},
["Toy Plane Cable"] = {
55281,
},
["+1% de valor de bloqueo con escudo"] = {
55283,
},
["Carnero de asedio"] = {
55284,
},
["Suicio de halcón"] = {
55287,
},
["It's All Fun and Games: The Ocular On Death"] = {
55288,
},
["It's All Fun and Games: The Ocular Kill Credit"] = {
55289,
},
["Lanzar porra de hielo"] = {
55290,
},
["Lanzamiento de porra periódico"] = {
55291,
},
["Bajar de destrero de la Muerte"] = {
55294,
},
["Impacto de porrazo"] = {
55295,
},
["Beber vino"] = {
55296,
205641,
222930,
228114,
235276,
281705,
},
["Ataduras de venganza"] = {
55298,
},
["Guanteletes rectos"] = {
55300,
},
["Manoplas desalentadoras"] = {
55301,
},
["Yelmo de mando"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
},
["Quijotes desalentadores"] = {
55303,
},
["Grebas rectas"] = {
55304,
},
["Brazales de saronita salvaje"] = {
55305,
},
["Espaldares de saronita salvaje"] = {
55306,
},
["Guardarrenes de saronita salvaje"] = {
55307,
},
["Botos de saronita salvaje"] = {
55308,
},
["Guanteletes de saronita salvaje"] = {
55309,
},
["Quijotes de saronita salvaje"] = {
55310,
},
["Camisote de saronita salvaje"] = {
55311,
},
["Escudo craneal de saronita salvaje"] = {
55312,
},
["Hambre voraz"] = {
55316,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
},
["Flagelo brutal"] = {
55319,
55324,
56586,
1275810,
},
["Bajar de rinoceronte"] = {
55325,
},
["+2% de maná"] = {
55337,
},
["Regeneración de salud de asedio de tierra vigorizador"] = {
55341,
},
["+2% de valor de armadura de los objetos"] = {
55344,
},
["-2% de daño con hechizos recibido"] = {
55345,
},
["Lentes de enfoque de jade oscuro"] = {
55346,
56205,
},
["Succionar poder"] = {
55349,
57863,
79319,
186244,
186245,
218910,
299104,
299115,
360928,
376706,
376716,
376727,
389056,
389092,
389486,
389490,
454606,
1236189,
1236193,
1236215,
},
["Poder succionado"] = {
55350,
57864,
71605,
71636,
218561,
218713,
218714,
218715,
368792,
368796,
1249041,
1249044,
},
["Invocar a Lo'Gosh"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["-10% de duración de miedo"] = {
55357,
},
["-10% de reducción de aturdimiento"] = {
55358,
},
["Crear baba de necrófago pegajosa"] = {
55363,
},
["Crear cobertura de baba de necrófago"] = {
55364,
},
["-10% de duración de silencio"] = {
55366,
},
["Invocar a Stefan"] = {
55368,
},
["Destructor de acero de titanes"] = {
55369,
},
["Aplastahuesos de acero de titanes"] = {
55370,
},
["Guardián de acero de titanes"] = {
55371,
},
["Yelmo de acero de titanes claveteado"] = {
55372,
},
["Yelmo de acero de titanes templado"] = {
55373,
},
["Yelmo de acero de titanes luminoso"] = {
55374,
},
["Botines de acero de titanes claveteados"] = {
55375,
},
["Botines de acero de titanes templado"] = {
55376,
},
["Botines de acero de titanes luminoso"] = {
55377,
},
["-10% de duración de frenado y enraizado"] = {
55378,
},
["Presteza llama celeste"] = {
55379,
55380,
},
["Invocar a maestro de hachas Natoescarcha"] = {
55383,
56116,
},
["Diamante de llama celeste protegido"] = {
55384,
},
["Summon Persistence Waypoint 00"] = {
55385,
},
["Diamante de llama celeste incansable"] = {
55386,
},
["Diamante de llama celeste de desamparo"] = {
55387,
},
["Diamante de llama celeste impasible"] = {
55388,
},
["Diamante de llama celeste caótico"] = {
55389,
},
["Diamante de llama celeste destructor"] = {
55390,
},
["Summon Persistence Waypoint 01"] = {
55391,
},
["Diamante de llama celeste de ascuas"] = {
55392,
},
["Diamante de llama celeste enigmático"] = {
55393,
},
["Diamante de llama celeste presto"] = {
55394,
},
["Diamante de llama celeste del trueno"] = {
55395,
},
["Diamante de asedio de tierra perspicaz"] = {
55396,
},
["Diamante de asedio de tierra vigorizante"] = {
55397,
},
["Diamante de asedio de tierra eterno"] = {
55398,
},
["Diamante de asedio de tierra potente"] = {
55399,
},
["Diamante de asedio de tierra incansable"] = {
55400,
},
["Diamante de asedio de tierra austero"] = {
55401,
},
["Diamante de asedio de tierra persistente"] = {
55402,
},
["Diamante de asedio de tierra mordaz"] = {
55403,
},
["Diamante de asedio de tierra vigorizador"] = {
55404,
},
["Diamante de asedio de tierra flamante"] = {
55405,
},
["Desaparición de Stefan"] = {
55406,
},
["Diamante de llama celeste revitalizante"] = {
55407,
},
["Navarius CustomSpell01"] = {
55408,
},
["La Cámara de las Sombras:cambio de fase II"] = {
55409,
},
["Clearquests"] = {
55410,
56518,
},
["Clearquest"] = {
55411,
55412,
55413,
107081,
},
["En Voltarus"] = {
55415,
},
["Ligero como una pluma"] = {
55416,
217228,
240980,
241538,
},
["Kill Credit Aura"] = {
55418,
88271,
},
["Descarga de peste vargul"] = {
55419,
},
["Fuegos artificiales de Dalaran"] = {
55420,
243501,
},
["Lanzamiento de Gymer"] = {
55421,
},
["Susurro de Cromi"] = {
55423,
60499,
60507,
60508,
},
["Agarrado"] = {
55424,
98169,
205044,
217969,
366082,
430209,
470154,
1270656,
},
["Machaque de Gymer"] = {
55426,
55427,
},
["Rugido de Gymer"] = {
55429,
},
["Amigo de Gymer"] = {
55430,
},
["Invocar a Gymer"] = {
55431,
},
["Matar flores"] = {
55432,
},
["Invocar flor"] = {
55433,
61818,
130647,
221909,
},
["Zul'Drak Invisibility Master (NPC)"] = {
55434,
},
["Zul'Drak Invisibility Master (PC)"] = {
55435,
},
["Ride Frostbite Primer"] = {
55457,
},
["Montar sobre Mordisquielo"] = {
55460,
},
["Dim Location Ping"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Savage Hill Gnoll Ping"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["¡Salto!"] = {
55473,
97442,
97456,
137263,
},
["Cosmetic - Sleep Zzz"] = {
55474,
66111,
84186,
110165,
145953,
171172,
172852,
178450,
425026,
425028,
425359,
},
["Cultivar zona de flores"] = {
55475,
130648,
},
["Frostbite Boss Emote"] = {
55476,
},
["Frostbite Boss Emote 2"] = {
55477,
},
["Penetración de hechizos mejorada 9"] = {
55478,
},
["Forzar obediencia"] = {
55479,
},
["Cueva en derrumbe"] = {
55486,
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["Flema de Escarcha"] = {
55510,
55511,
57833,
57834,
201493,
392482,
411159,
1262735,
1262739,
1277000,
},
["Llamada de la tierra"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
299393,
},
["Agarrón de Gymer"] = {
55516,
},
["Aplastar necrófago"] = {
55517,
55519,
},
["Cadenas de obediencia"] = {
55520,
},
["Dejar fardo explosivo"] = {
55522,
},
["Hurl Ice Club2"] = {
55524,
},
["Reventar cerrojo de Gymer"] = {
55525,
},
["Montar rinoceronte"] = {
55526,
},
["Efecto de Montar rinoceronte"] = {
55527,
},
["Invocar terráneo"] = {
55528,
465448,
465449,
466594,
466595,
},
["Explosión de cerrojo de Gymer"] = {
55529,
},
["Meca-jarly"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["Perfección de gemas"] = {
55534,
55790,
},
["Red de tejido de Escarcha"] = {
55536,
55898,
},
["Vientos sanadores"] = {
55549,
195380,
195381,
373660,
382214,
387966,
450559,
450560,
},
["Cuchillo de sierra"] = {
55550,
},
["Embate terrenal"] = {
55563,
},
["Aumentar versatilidad 15"] = {
55564,
},
["Aumentar poder con hechizos 15"] = {
55565,
55595,
},
["Arremetida potente"] = {
55567,
58612,
},
["Summon Gymer (Force)"] = {
55568,
},
["Explosión vargul"] = {
55569,
55571,
},
["Autoseñal de Brann"] = {
55578,
},
["Trigger Brann Signal"] = {
55579,
},
["Vínculo de maná"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Tuskarr Turtle Rider CustomSpell01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Force player to speak 1"] = {
55589,
},
["Brann: Force player to speak 2"] = {
55590,
},
["Limpia"] = {
55592,
},
["Aura necrótica"] = {
55593,
199642,
201752,
201753,
214968,
228583,
305621,
},
["Aumentar aguante 25"] = {
55596,
},
["Limpiar magia"] = {
55598,
},
["Peste mortífera"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
},
["Goblin Miner Escort Start"] = {
55611,
},
["Goblin Miner Quest Ready"] = {
55612,
},
["Ola de mojo"] = {
55626,
58993,
},
["Charco de mojo"] = {
55627,
58994,
59451,
459168,
},
["Teniente primero"] = {
55629,
},
["Hilo de hechizo resplandeciente"] = {
55630,
56008,
},
["Hilo de hechizo luminoso"] = {
55631,
56009,
},
["Hilo de hechizo azur"] = {
55632,
56010,
},
["Cuerpo de piedra"] = {
55633,
},
["Hilo de hechizo de zafiro"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["Regurgitar"] = {
55643,
126126,
134385,
180411,
222389,
222390,
237600,
237601,
264177,
264184,
264185,
264188,
308927,
308928,
308931,
310969,
313093,
333895,
1296050,
1296058,
1296067,
1296069,
1304491,
},
["¡Estampida!"] = {
55644,
174785,
174786,
472741,
1258338,
},
["Gymer 15%"] = {
55649,
},
["Manantial"] = {
55652,
197995,
197997,
198117,
},
["Dust Cloud Impact (Bigger) Loop"] = {
55653,
},
["Hebilla eterna"] = {
55655,
55656,
},
["Navarius Kill Credit"] = {
55660,
},
["Algar Kill Credit"] = {
55661,
},
["Thrym Kill Credit"] = {
55662,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
55664,
104186,
},
["Grito petrificador"] = {
55676,
},
["Remove Collapsing Cave Aura"] = {
55693,
},
["Teletransportador goblin: al K·"] = {
55695,
},
["Cosmetic - Sleep Zzz Breakable"] = {
55701,
78677,
96007,
106562,
120703,
131727,
133131,
140387,
159510,
159689,
185095,
261948,
265075,
273800,
281690,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
},
["Golpe de cobra"] = {
55703,
59020,
61550,
},
["Minar tierra encantada"] = {
55705,
},
["Escudo siniestro"] = {
55706,
},
["Invocar avión a control remoto"] = {
55707,
},
["Storm Cloud Visual"] = {
55708,
},
["Corazón debilitado"] = {
55711,
},
["Summon Scripted Eagle"] = {
55712,
},
["Tierra rasgada"] = {
55715,
55800,
61897,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Apretón de muerte"] = {
55718,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (L)"] = {
55731,
},
["Disparo gélido"] = {
55735,
55736,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (R)"] = {
55738,
},
["Pet Toy - Pet Grooming Kit - Sparkle Breath"] = {
55739,
},
["Acelerado"] = {
55742,
96980,
97142,
206825,
},
["Entrada de aparecido de fuego"] = {
55745,
},
["Furia Argenta"] = {
55747,
55748,
},
["Arremetida escalofriante"] = {
55755,
55756,
},
["Entrada de aparición de tierra"] = {
55759,
},
["Entrada de aparición de agua"] = {
55760,
},
["Entrada de aparecido de aire"] = {
55761,
},
["Salto de Orinoko"] = {
55762,
55930,
},
["Machaque colmillarr"] = {
55763,
384530,
},
["Cosmetic - Boulder State"] = {
55766,
},
["Earthen - Boulder Rush"] = {
55770,
},
["Earthen - Boulder Rush (Charge)"] = {
55771,
},
["Earthen - Boulder Rush (Knockback)"] = {
55772,
},
["Cambio de fase bajo control de la Horda"] = {
55773,
60028,
},
["La Alianza controla el cambio de fase"] = {
55774,
60027,
},
["Clearquests Aura"] = {
55778,
55781,
56517,
},
["Clearquest Aura"] = {
55779,
55780,
},
["Cambio de fase 1: Las Estepas Inferiores"] = {
55782,
},
["Cambio de fase 2: Las Estepas Inferiores"] = {
55783,
},
["Pillar a Enormos"] = {
55785,
},
["Enseñar"] = {
55787,
},
["Dragón en caída"] = {
55788,
},
["Dragón en caída finge muerte"] = {
55795,
},
["Get the Key: Vaelen's Chains - Right Hand"] = {
55796,
},
["Cataplasma telúrica"] = {
55797,
},
["Sanación acabada"] = {
55804,
},
["Ayuda de los terráneos"] = {
55808,
},
["Trigger Aid of the Earthen"] = {
55809,
},
["Boss Light Fire Portal State"] = {
55810,
},
["Arpón flamígero"] = {
55812,
},
["Mordedura de Eck"] = {
55813,
},
["Flema de Eck"] = {
55814,
},
["Brinco de Eck"] = {
55815,
55837,
},
["Eck rabioso"] = {
55816,
},
["Residuo de Eck"] = {
55817,
},
["Summon Iron Golem (Phase 1)"] = {
55819,
},
["Deshacerse del guardián"] = {
55820,
},
["Pisotón masivo"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
216480,
253731,
277446,
282676,
286397,
288339,
288344,
298399,
306629,
355050,
373920,
373928,
455877,
1218117,
1290578,
},
["Summon Stormforged Warrior (Phase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Red Wyrmrest Warden Beam"] = {
55824,
},
["Salta tierra"] = {
55832,
},
["Efecto de aparición de terráneo"] = {
55833,
},
["Brazales de cobalto"] = {
55834,
},
["Guanteletes de cobalto"] = {
55835,
},
["Cadena de titanio"] = {
55836,
55839,
},
["Green Wyrmrest Warden Beam"] = {
55838,
},
["Blue Wyrmrest Warden Beam"] = {
55840,
},
["Bronze Wyrmrest Warden Beam"] = {
55841,
},
["Muñeco de entrenamiento"] = {
55842,
55843,
},
["End Fight, Garrosh"] = {
55844,
},
["Chispazo"] = {
55845,
55849,
55852,
56152,
368429,
368430,
},
["Vacío de sombras"] = {
55847,
59014,
80999,
136094,
},
["Vórtice"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
67572,
68446,
73040,
78972,
128078,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
261832,
261833,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Cambio de fase 1: gigantes de escarcha"] = {
55857,
},
["Cambio de fase 2: gigantes de escarcha"] = {
55858,
},
["Aparición de Jormungar"] = {
55859,
},
["Carga colmipala"] = {
55860,
},
["Rotate 360 (Fast)"] = {
55861,
},
["Filo de truenos"] = {
55864,
55866,
},
["Copia de Cataclismo"] = {
55865,
},
["Barba apestosa"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["Orbe de llamas"] = {
55872,
151058,
186841,
186843,
186845,
186848,
187159,
187160,
187162,
187164,
187883,
187884,
187885,
187886,
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
429936,
},
["Trigger Captive Mechagnome Signal"] = {
55874,
},
["Señal de mecagnomo cautivo"] = {
55875,
},
["Contaminación por peste"] = {
55876,
},
["Vendor - Throw Sack (Open at Top)"] = {
55877,
},
["Vendor - Throw Sack (Closed)"] = {
55880,
},
["Orbe de tormentas"] = {
55882,
},
["Orbe de relámpagos"] = {
55885,
},
["Orbe de agua"] = {
55888,
228975,
228977,
},
["Orbe de Escarcha"] = {
55889,
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
},
["Vendor - Throw - Request - Sack (Closed)"] = {
55890,
},
["Efecto de aparición de Esfera de llamas"] = {
55891,
},
["Vendor - Throw - Request - Sack (Open at Top)"] = {
55894,
},
["Invocar Esfera de llamas"] = {
55895,
59511,
59512,
},
["Madeja de tejido de Escarcha"] = {
55899,
},
["Madeja de tejido de Escarcha imbuido"] = {
55900,
},
["Leotardos de tejido del alba"] = {
55901,
},
["Sobrehombros tejidos con Escarcha"] = {
55902,
},
["Toga tejida con Escarcha"] = {
55903,
},
["Guantes tejidos con Escarcha"] = {
55904,
},
["Botas tejidas con Escarcha"] = {
55906,
},
["Capucha tejida con Escarcha"] = {
55907,
},
["Cinturón tejido con Escarcha"] = {
55908,
},
["Sobrehombros tejidos con Escarcha místicos"] = {
55910,
},
["Toga tejida con Escarcha mística"] = {
55911,
},
["Explosión de aire"] = {
55912,
75079,
},
["Cubremuñecas tejidos con Escarcha místicos"] = {
55913,
},
["Cinturón de tejido del alba"] = {
55914,
},
["Ola de magma"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
373742,
373756,
373762,
373767,
400950,
462987,
462988,
463057,
463145,
},
["Capucha de tejido del alba"] = {
55919,
},
["Cubremuñecas de tejido del alba"] = {
55920,
},
["Toga de tejido del alba"] = {
55921,
},
["Guantes de tejido del alba"] = {
55922,
},
["Sobrehombros de tejido del alba"] = {
55923,
},
["Botas de tejido del alba"] = {
55924,
},
["Leotardos de tejido del alba negro"] = {
55925,
},
["Esfera de llamas periódico"] = {
55926,
59508,
},
["Haz de abrasión"] = {
55927,
57748,
58938,
59509,
},
["Flame Sphere Visual"] = {
55928,
},
["Crear Esfera de llamas"] = {
55931,
},
["Vendedor - Lanzar saco - Recibido"] = {
55932,
},
["¡Di tu frase!"] = {
55933,
},
["Fuego de Valkyrion"] = {
55934,
},
["¡Grita tu frase!"] = {
55935,
},
["Aroma a pescado"] = {
55937,
457450,
457452,
},
["Pingüinos hambrientos"] = {
55938,
},
["¡Rompe tu fila!"] = {
55939,
},
["Toga de tejido del alba negro"] = {
55941,
},
["Invocar águila de batalla"] = {
55942,
},
["Cubremuñecas de tejido del alba negro"] = {
55943,
},
["Spectator - Cheer Aura"] = {
55944,
},
["Spectator - Cheer Trigger"] = {
55945,
},
["Invocar a Bigotes"] = {
55946,
455029,
},
["Efecto de muerte de Esfera de llamas"] = {
55947,
},
["Portal Visual (Closed)"] = {
55949,
},
["Sacar ojo"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Cambio de fase 3: yunque de Fjorn"] = {
55952,
},
["Forzar reacción de los Hijos de Hodir"] = {
55953,
},
["Montar sobre Snorri"] = {
55957,
},
["Abrazo de los vampiros"] = {
55959,
59513,
},
["Guiar a Snorri"] = {
55962,
},
["Veranus Chain Channel"] = {
55963,
},
["Vuelo de águila"] = {
55971,
},
["Desvío de hechizos"] = {
55976,
63077,
63089,
},
["Golpe en el corazón"] = {
55978,
59783,
59790,
59792,
79885,
84182,
165760,
206930,
222418,
228645,
270133,
270151,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
445504,
460501,
},
["Barrito de mamut"] = {
55981,
},
["Dar descanso"] = {
55983,
},
["Invocar espíritu de gigante de escarcha"] = {
55986,
},
["Bola de Fuego engullidora"] = {
55987,
55988,
},
["Spirit Particles (Corpse)"] = {
55989,
},
["Invocar espíritu de enano de escarcha"] = {
55991,
},
["Summon Frost Dwarf Spirit 01"] = {
55992,
},
["Camisa de leñador roja"] = {
55993,
},
["Camisa de leñador azul"] = {
55994,
},
["Camisa de leñador amarilla"] = {
55995,
},
["Camisa de leñador verde"] = {
55996,
},
["Camisa de obrero roja"] = {
55997,
},
["Camisa de obrero azul"] = {
55998,
},
["Camisa de obrero rústica"] = {
55999,
},
["Camisa de obrero verde"] = {
56000,
},
["Velo lunar"] = {
56001,
},
["Tejido de ébano"] = {
56002,
},
["Tejido de hechizos"] = {
56003,
106043,
},
["Bolsa abisal"] = {
56004,
},
["Bolsa glacial"] = {
56005,
},
["Bolsa misteriosa"] = {
56006,
},
["Bolsa de tejido de Escarcha"] = {
56007,
},
["Capa de la Luna"] = {
56014,
},
["Capa de espíritus congelados"] = {
56015,
},
["Capa de fuego fatuo"] = {
56016,
59817,
},
["Capa Friomortal"] = {
56017,
59841,
},
["Sombrero de fatalidad invernal"] = {
56018,
},
["Botas de fragmento de hielo sedosas"] = {
56019,
},
["Cordón glacial"] = {
56020,
},
["Pantalones Luna Helada"] = {
56021,
},
["Mitones benditos ligeros"] = {
56022,
},
["Zapatillas aurora"] = {
56023,
},
["Toga de velo lunar"] = {
56024,
},
["Guantes de velo lunar"] = {
56025,
},
["Toga de tejido de ébano"] = {
56026,
},
["Guantes de tejido de ébano"] = {
56027,
},
["Toga de tejido de hechizos"] = {
56028,
},
["Guantes de tejido de hechizos"] = {
56029,
},
["Leotardos tejidos con Escarcha"] = {
56030,
},
["Cubremuñecas tejidos con Escarcha"] = {
56031,
},
["Vara disciplinante"] = {
56033,
},
["Hilo de hechizo de maestro"] = {
56034,
75154,
125496,
},
["Descarga de peste"] = {
56038,
182148,
221285,
235255,
277812,
320120,
416747,
1262941,
1277184,
},
["Hilo de hechizo santificado"] = {
56039,
75155,
125497,
},
["Agua cristalizada"] = {
56040,
},
["Tierra cristalizada"] = {
56041,
},
["Fuego cristalizado"] = {
56042,
},
["Vida cristalizada"] = {
56043,
},
["Sombra cristalizada"] = {
56044,
},
["Aire cristalizado"] = {
56045,
},
["Haz de portal"] = {
56046,
160020,
192578,
194560,
},
["Portal aleatorio"] = {
56047,
},
["Ojo de dragón llamativo"] = {
56049,
},
["Summon Iron Warrior (Phase 1)"] = {
56050,
},
["Summon Iron Caster (Phase 1)"] = {
56051,
},
["Ojo de dragón delicado"] = {
56052,
},
["Ojo de dragón luminoso"] = {
56053,
},
["Ojo de dragón sutil"] = {
56055,
},
["Ojo de dragón ostentoso"] = {
56056,
},
["Savage Ledge: See Instructor Hroegar's Invisibility"] = {
56057,
},
["Get the Key: Instructor Hroegar's Invisibility"] = {
56058,
},
["Spectator - Request Food Trigger"] = {
56059,
},
["Spectator - Request Food Aura"] = {
56060,
},
["Spectator - Force Say"] = {
56066,
63812,
63813,
},
["Invocar dragón Rojo amigo"] = {
56070,
58846,
},
["Ride Red Dragon Buddy"] = {
56071,
56072,
},
["Invocar chatarra ardiente"] = {
56073,
},
["Sphere Visual"] = {
56075,
56102,
},
["Ojo de dragón místico"] = {
56079,
},
["Invocar a Nikita"] = {
56080,
},
["Ojo de dragón preciso"] = {
56081,
},
["Invocar a Billie"] = {
56082,
},
["Ojo de dragón rápido"] = {
56083,
},
["Ojo de dragón rígido"] = {
56084,
},
["Ojo de dragón liso"] = {
56085,
},
["Ojo de dragón sólido"] = {
56086,
},
["Ojo de dragón chispeante"] = {
56087,
},
["Ojo de dragón tormentoso"] = {
56088,
},
["Engullir en llamas"] = {
56092,
61621,
},
["Cosmetic - Parachute"] = {
56093,
74401,
76403,
131372,
141430,
371726,
},
["Vendor - Bark Aura"] = {
56094,
},
["Vendor - Bark Trigger"] = {
56096,
},
["Rondar y caer"] = {
56100,
56157,
60425,
255001,
},
["Invocar fragmento de hierro congelado"] = {
56101,
},
["Mordedura de huargo"] = {
56114,
},
["End Fight, Thrall is wounded"] = {
56115,
},
["End Fight, Thrall"] = {
56117,
},
["Arrasar humo"] = {
56118,
},
["Invocar enjambristas"] = {
56119,
126652,
},
["Invocar guardián del enjambre"] = {
56120,
},
["Liebre rubí"] = {
56121,
},
["Vendor - Throw Sack To Player (Open at Top)"] = {
56122,
},
["Vendor - Throw Sack To Player - Create Popcorn"] = {
56123,
},
["Vendor - Throw Sack To Player - Create Peanuts"] = {
56125,
},
["Vendor - Throw Sack To Player (Closed)"] = {
56127,
},
["Cerveza - Controlador de bebida"] = {
56128,
},
["Cortar"] = {
56129,
126747,
131177,
131978,
143274,
186474,
189263,
194488,
199652,
235964,
247687,
264755,
277575,
317890,
319686,
319957,
334002,
337625,
352676,
355558,
356923,
357217,
365707,
432585,
1299680,
1299682,
1299684,
1299703,
1301681,
1301690,
1312811,
1312812,
},
["Camada de peste"] = {
56130,
59467,
},
["Warbear Force Reaction"] = {
56132,
56351,
},
["Sacrifice Visual"] = {
56133,
},
["Saltar desde huevo"] = {
56134,
},
["Efecto de nova de Escarcha"] = {
56135,
79138,
},
["Esguince de tobillo"] = {
56138,
},
["Vendor - Throw Ale To Player - Create Ale"] = {
56139,
},
["Invocar a Chispazo"] = {
56140,
56142,
},
["Vendor - Throw Ale To Player - Throw"] = {
56141,
},
["Arcadas acídulas"] = {
56143,
275966,
291380,
},
["Vendor - Throw Ale To Player - Check"] = {
56144,
},
["Huesos doloridos"] = {
56147,
},
["Haz de sacrificios"] = {
56150,
},
["Aura de guardián"] = {
56151,
56153,
66160,
},
["Begin Armor Test"] = {
56173,
},
["Serpiente Crepuscular"] = {
56184,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["Búho de zafiro"] = {
56186,
56187,
},
["Jabalí de esmeralda"] = {
56188,
},
["Tocar cuerno de guerra"] = {
56189,
282610,
},
["Lentes de enfoque de cristal de sombras"] = {
56190,
56206,
},
["Lentes de enfoque de jade de las Sombras"] = {
56191,
56208,
},
["Abrir jaula de Jotunheim"] = {
56192,
},
["Sortija de sangrita"] = {
56193,
},
["Anillo de roca al sol"] = {
56194,
},
["Colgante de daga de jade"] = {
56195,
},
["Collar de sol de sangre"] = {
56196,
},
["Sello onírico"] = {
56197,
},
["Teletransporte a Gadgetzan"] = {
56198,
},
["Figurilla: liebre de rubí"] = {
56199,
},
["Toro enfurecido"] = {
56200,
},
["Figurilla: serpiente Crepuscular"] = {
56201,
},
["Figurilla: búho de zafiro"] = {
56202,
},
["Figurilla: jabalí de esmeralda"] = {
56203,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Human)"] = {
56207,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Night Elf)"] = {
56209,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Orc)"] = {
56212,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Troll)"] = {
56214,
},
["Ofrenda del heraldo"] = {
56219,
},
["Canal de Valduran"] = {
56220,
},
["Orden oscura"] = {
56222,
75823,
172962,
222409,
327528,
355492,
},
["Cuerda de telaraña"] = {
56223,
372137,
398274,
398895,
401024,
434868,
438871,
},
["Invocar punto de rechazo"] = {
56225,
},
["Saquear cadáver"] = {
56227,
},
["Crear ojos forjados con Fuego"] = {
56230,
},
["Faca de acero de titanes"] = {
56234,
},
["Crear pedazo de pastel de chocolate"] = {
56236,
},
["Espantar"] = {
56244,
},
["Pastel de celebración de chocolate"] = {
56245,
},
["Glifo de guardia vil"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["End Fight, Thrall recovers"] = {
56253,
},
["Crear pedazo de pastel precioso"] = {
56254,
},
["Pastel precioso"] = {
56255,
},
["Crear pedazo de tarta de bayas"] = {
56260,
},
["Tarta de bayas grande"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["Agujero de gusano: Gadgetzan"] = {
56273,
},
["Bomba de Pedruscón"] = {
56275,
},
["Leer dictamen"] = {
56278,
},
["Cayada de justicia de saronita"] = {
56280,
},
["Guardia vil"] = {
56285,
},
["Thrall's Big Hit, Lightning Bolt"] = {
56287,
},
["Thrall's Big Hit, Lightning Bolt, Summon"] = {
56300,
},
["Hodir's Helm Bunny: Invisibility"] = {
56304,
},
["See Quest Invisibility 1 (Ice Spike Bunny)"] = {
56305,
},
["Juramento roto"] = {
56310,
},
["Enseñar agujero de gusano de Gadgetzan"] = {
56311,
},
["Rayo visual"] = {
56312,
60342,
},
["Invocar huargo etéreo"] = {
56313,
},
["Almas gemelas"] = {
56315,
88680,
312946,
326434,
326967,
327097,
341423,
},
["Sparksocket AA: Positive Response"] = {
56320,
},
["Invocar a infiltrado"] = {
56325,
},
["¡Di tu frase! Post ataque"] = {
56329,
},
["Terror de hierro"] = {
56330,
},
["Egg Open Visual"] = {
56335,
},
["Saltar a la plataforma"] = {
56346,
56347,
431952,
454402,
},
["Puñado de tornillos de cobalto"] = {
56349,
},
["Bomba de saronita"] = {
56350,
61766,
},
["Puñetazo tempestuoso"] = {
56352,
},
["Punta de escudo de titanio"] = {
56353,
56355,
56357,
},
["Abrigo de lana férrea"] = {
56356,
},
["Hielo fragmentado"] = {
56377,
},
["Invocar disco"] = {
56378,
},
["Haz de cadelanza"] = {
56379,
},
["Glifo de Forma de alimaña"] = {
56382,
56986,
},
["Inercia Arcana"] = {
56384,
232062,
232063,
},
["Bomba de Las Profundidades Olvidadas"] = {
56385,
},
["WMO Rebuild Test"] = {
56389,
},
["Penetración de hechizos mejorada 24"] = {
56390,
},
["Penetración de hechizos mejorada 26"] = {
56391,
},
["Penetración de hechizos mejorada 34"] = {
56392,
},
["Alimentar a águila de Las Cumbres Tormentosas"] = {
56393,
},
["Penetración de hechizos mejorada 36"] = {
56394,
},
["Penetración de hechizos mejorada 48"] = {
56395,
},
["Penetración de hechizos mejorada 53"] = {
56396,
},
["Penetración de hechizos mejorada 61"] = {
56398,
},
["Penetración de hechizos mejorada 68"] = {
56399,
},
["Escudo muro de acero de titanes"] = {
56400,
},
["Evitar que monte"] = {
56401,
},
["Embate aplastante"] = {
56402,
126235,
127480,
131377,
152689,
152697,
152698,
152700,
152701,
152702,
152703,
152708,
163182,
178493,
199237,
217325,
224512,
260177,
262004,
272710,
272711,
272712,
272713,
278222,
286763,
288421,
288496,
310614,
317231,
329908,
355950,
1312084,
},
["Inyector de maná rúnico"] = {
56403,
67490,
},
["Bengala alarmante"] = {
56404,
},
["Muro de telarañas nerubiano"] = {
56406,
},
["El juramento terráneo"] = {
56409,
},
["Fe ciega"] = {
56410,
307411,
307419,
314416,
314418,
314437,
355893,
355894,
356070,
364828,
},
["Forcecast Summon Scripted Eagle"] = {
56411,
},
["Aparecer de la nieve"] = {
56418,
},
["Sumersión nerubiana"] = {
56422,
},
["Invocar a cruzado enredado"] = {
56423,
},
["Invocar bomba Arcana"] = {
56429,
176471,
},
["Sobrecarga Arcana"] = {
56432,
56435,
56438,
88183,
88185,
90520,
110004,
138715,
138716,
221131,
221132,
222215,
222216,
388284,
388288,
388291,
404634,
404636,
404651,
404667,
404673,
409022,
470010,
470012,
470014,
470020,
470059,
1220497,
1220511,
1224432,
1238367,
1238369,
1238370,
1238446,
1238449,
1238450,
1238453,
1238454,
1238536,
1238537,
1238540,
1238541,
1238554,
1238555,
1241019,
1241022,
1241024,
1241030,
1241031,
1242237,
1242238,
1242241,
1242242,
},
["City Attacks Defender onSpawn"] = {
56433,
},
["Convertirse en defensor del Puerto de Ventormenta"] = {
56434,
},
["Invocar a defensor del Puerto de Ventormenta"] = {
56437,
},
["Harbor Defender onDismount"] = {
56440,
},
["Pedir defensor del Puerto de Ventormenta"] = {
56442,
},
["Stormwind Harbor Defender, Shield Bash"] = {
56447,
},
["Temple aumentado 100"] = {
56449,
56450,
56509,
},
["Cámbiame de fase"] = {
56452,
},
["Descarga de asedio congelada"] = {
56454,
57534,
57650,
57666,
57667,
},
["Martillo pico"] = {
56459,
},
["Bomba de fragmentación de cobalto"] = {
56460,
67769,
67890,
},
["Piqueta afilada"] = {
56461,
},
["Navaja gnómica"] = {
56462,
},
["Condensador sobrecargado"] = {
56464,
422368,
422380,
},
["Gafas de nieve mecanizadas"] = {
56465,
61481,
61482,
61483,
},
["Propulsor sónico"] = {
56466,
},
["Máquina de ruido"] = {
56467,
},
["Caja de bombas"] = {
56468,
447374,
},
["Tubo de acero gélido reforzado"] = {
56471,
},
["Gafas de rayos X gnómicas"] = {
56473,
},
["Juego de inyección de sanación"] = {
56476,
},
["Juego de inyección de maná"] = {
56477,
},
["Escopeta de combate con placas de armadura"] = {
56479,
},
["Gafas de titanio blindadas"] = {
56480,
},
["Espectralizadores de debilidad"] = {
56481,
},
["Gafas de titanio cargadas"] = {
56483,
},
["Gafas de licuación de rostro"] = {
56484,
},
["La furia de la tormenta"] = {
56485,
},
["Gafas de vistaverde"] = {
56486,
},
["Potenciador de vista de electroflujo"] = {
56487,
},
["Carga de zapador termoglobal"] = {
56488,
56514,
61765,
},
["Calentando"] = {
56489,
173425,
179365,
179366,
183103,
1234200,
},
["Montar sobre jormungar domesticado"] = {
56493,
},
["Brillo de yelmo"] = {
56494,
},
["Sortija impactante de titanio"] = {
56496,
},
["Anillo de guardia de tierra de titanio"] = {
56497,
},
["Anillo de choque de hechizo de titanio"] = {
56498,
},
["Gargantilla impactante de titanio"] = {
56499,
},
["Cadena de guardia de tierra de titanio"] = {
56500,
},
["Collar de choque de hechizo de titanio"] = {
56501,
},
["Helm Sparkle, Large"] = {
56507,
},
["Activar banco de datos móvil"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["Submerged State Aura"] = {
56512,
96725,
},
["Golpe Jormungar"] = {
56513,
},
["Invocar a cruzado liberado"] = {
56515,
56516,
},
["Elixir de sangre de mago poderosa"] = {
56519,
},
["Bendición de poderío"] = {
56520,
79977,
93744,
133535,
165747,
329096,
},
["Bendición de sabiduría"] = {
56521,
175365,
266502,
},
["Escanear datos"] = {
56523,
},
["Bendición de reyes"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
332083,
351292,
},
["Phase Shift (Iron Colossus Battle)"] = {
56526,
},
["Estadísticas sublimes"] = {
56529,
},
["Perla encantada"] = {
56530,
},
["Lágrima encantada"] = {
56531,
},
["Temple of Invention Kill Credit"] = {
56532,
},
["Temple of Winter Kill Credit"] = {
56533,
},
["Temple of Life Kill Credit"] = {
56534,
},
["Temple of Order Kill Credit"] = {
56535,
},
["Force Cast Mount Tamed Jormungar"] = {
56537,
},
["Invocar a Jokkum"] = {
56541,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Jokkum Kill Credit"] = {
56545,
},
["Brazales de saronita ornamentada"] = {
56549,
},
["Espaldares de saronita ornamentada"] = {
56550,
},
["Guardarrenes de saronita ornamentada"] = {
56551,
},
["Botos de saronita ornamentada"] = {
56552,
},
["Guanteletes de saronita ornamentada"] = {
56553,
},
["Quijotes de saronita ornamentada"] = {
56554,
},
["Camisote de saronita ornamentada"] = {
56555,
},
["Escudo craneal de saronita ornamentada"] = {
56556,
},
["Forcecast Phase Shift 2: Foote Steppes"] = {
56557,
},
["Invocar máquina voladora"] = {
56558,
196793,
196794,
},
["Gruñido atrayente"] = {
56560,
322777,
},
["Trinchar costillar de oso"] = {
56562,
},
["Desaparición de maestro de hachas Natoescarcha"] = {
56563,
},
["Forcecast Summon Frostborn Axemaster"] = {
56564,
},
["Maestro de costillar de oso"] = {
56565,
},
["Crear costillar de oso"] = {
56566,
},
["Aliento refrescante"] = {
56567,
56568,
},
["Fracaso de costillar de oso"] = {
56569,
},
["Arpón de fuego rápido"] = {
56570,
56578,
},
["Dark Aura"] = {
56572,
},
["Atraer a Jorcuttar"] = {
56573,
},
["Anteojeras de hielo veramira"] = {
56574,
},
["Construir demoledor"] = {
56575,
},
["Huevo de cloqueadora salvaje"] = {
56576,
},
["Invocar costillar"] = {
56577,
},
["Veneno pegajoso"] = {
56580,
59108,
368163,
368191,
},
["Ver a Brann Barbabronce"] = {
56582,
},
["Toxinas combinadas"] = {
56583,
56584,
},
["Reserva de energía"] = {
56585,
},
["Forma de alimaña"] = {
56599,
},
["Montar sobre Jokkum"] = {
56606,
},
["Flying Machine Dummy"] = {
56607,
},
["Atraído"] = {
56608,
228576,
334772,
335477,
356129,
},
["Player Cast Jokkum Summon"] = {
56609,
},
["La Alianza controla el cambio de fase de fábrica"] = {
56617,
},
["La Horda controla el cambio de fase de la Factoría"] = {
56618,
},
["Llamas iracundas"] = {
56620,
56647,
56657,
405355,
},
["Orbe de truenos"] = {
56621,
56622,
},
["Telarañas enredadas"] = {
56632,
217952,
217982,
217983,
},
["Disparo firme"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["Tajo triple"] = {
56643,
56645,
279459,
},
["Hongo potente"] = {
56648,
},
["Invocar a Veranus y Thorim"] = {
56649,
},
["Player Cast Veranus Summon"] = {
56650,
},
["Flying Machine Jump Trigger"] = {
56652,
},
["Flying Machine Jump Periodic"] = {
56655,
},
["Build Demolisher (Force)"] = {
56659,
},
["Descubrir a Krolmir"] = {
56660,
},
["Construir máquina de asedio"] = {
56661,
61408,
},
["Build Siege Vehicle (Force)"] = {
56662,
61409,
},
["Construir catapulta"] = {
56663,
},
["Build Catapult (Force)"] = {
56664,
},
["Construir caza aéreo"] = {
56665,
},
["Build Fighter Jet (Force)"] = {
56666,
},
["Construir bombardero"] = {
56667,
},
["Build Bomber (Force)"] = {
56668,
},
["Construir trituradora"] = {
56669,
},
["Build Shredder (Force)"] = {
56670,
},
["Lanza de Hodir"] = {
56671,
},
["Player Mount Wyrm"] = {
56672,
},
["Luchar contra vermis"] = {
56673,
60863,
},
["Invocar a Brann Barbabronce"] = {
56675,
94575,
191561,
226782,
},
["Invocar a Yorg Cuoretormenta"] = {
56676,
},
["Derribo de Loken"] = {
56677,
},
["Controlar garfacielo Argenta"] = {
56678,
},
["Llamada del garfacielo Argenta"] = {
56679,
56922,
},
["Reunión Barbabronce 1"] = {
56680,
},
["Campeón Argenta"] = {
56681,
57819,
},
["Vuelo en garfacielo Argenta"] = {
56682,
},
["Agarrar cruzado capturado"] = {
56683,
},
["Soltar cruzado capturado"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["Partir tiempo"] = {
56686,
56691,
56693,
},
["Rechazar a Thorim"] = {
56688,
},
["Agarre"] = {
56689,
74633,
175054,
175063,
259038,
347338,
347340,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
357070,
400672,
403009,
449908,
469702,
470146,
470156,
470157,
470161,
470162,
470947,
470949,
1294153,
1294183,
1294184,
1294186,
1294188,
1295604,
1295605,
1295607,
1295674,
},
["Mandíbulas de muerte"] = {
56692,
60864,
},
["Martillo de Thorim"] = {
56695,
62911,
62912,
},
["Loken: derrotar a Thorim"] = {
56696,
},
["Invocar a Magni Barbabronce"] = {
56697,
199587,
},
["Controlar a Nergeld"] = {
56699,
},
["Hoz de las Sombras"] = {
56701,
56702,
59103,
59104,
},
["Wyrm Kill Credit"] = {
56703,
},
["Esquivar zarpazos"] = {
56704,
},
["Abrir mandíbulas"] = {
56706,
},
["Aura de Esperanza Perdida"] = {
56709,
56710,
61459,
61460,
},
["Canal de imagen"] = {
56711,
56713,
},
["Saquear salud"] = {
56715,
59114,
},
["Vientos helados"] = {
56716,
},
["Channel Visual"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Reunión Barbabronce 2"] = {
56722,
},
["Reunión Barbabronce 3"] = {
56723,
},
["Reunión Barbabronce 4"] = {
56724,
},
["Reunión Barbabronce 5"] = {
56725,
},
["Telarañas nerubianas"] = {
56726,
},
["Diente de Arngrim"] = {
56727,
},
["Ojos en la oscuridad"] = {
56728,
},
["Salto frenético"] = {
56729,
305966,
},
["Contrahechizo oscuro"] = {
56730,
59111,
},
["Disembodied Jormungar Kill Credit"] = {
56731,
},
["Invocar a Arngrim"] = {
56732,
},
["Forcecast Bronzebeard Reunion"] = {
56734,
},
["Marcar Jormungar"] = {
56738,
},
["Power Mushroom Visual"] = {
56740,
},
["Poisonous Mushroom Visual"] = {
56741,
61566,
},
["Reunión Barbabronce completa"] = {
56742,
},
["Beber alcohol"] = {
56745,
58952,
91292,
451982,
1304391,
},
["Rugido"] = {
56748,
66736,
140459,
172025,
188832,
226056,
286046,
286056,
286318,
288769,
338366,
374631,
466500,
470778,
1214669,
1231044,
1231939,
1231940,
1231941,
1231942,
1240905,
1242637,
1264632,
1267112,
1311659,
},
["Llamada de la Plaga"] = {
56749,
},
["Recoger nieve"] = {
56750,
},
["Despertar a Snorri"] = {
56752,
},
["Kill Credit, Seething Revenant"] = {
56754,
},
["KC toTarget Master"] = {
56755,
},
["Quedarse dormido de pie"] = {
56756,
},
["Hechizo de Dormir aleatorio de Knut"] = {
56757,
},
["Knut Sleep Periodic"] = {
56758,
},
["Morder knut"] = {
56759,
},
["Trigger Swiftspear Signal"] = {
56760,
},
["Señal Lanzapresta"] = {
56761,
},
["Estado del tótem del cabecilla"] = {
56762,
},
["Cerrar falla"] = {
56763,
333605,
334380,
473028,
},
["Cerrar falla periódico"] = {
56764,
},
["Tótem del cabecilla"] = {
56765,
},
["Vientos gemebundos"] = {
56766,
56767,
83066,
83089,
83094,
83566,
329526,
},
["Quest Invis Tier 1"] = {
56768,
56779,
},
["Red Frenzy"] = {
56769,
},
["Wailing Winds Beam"] = {
56770,
},
["See Invis Tier 1"] = {
56771,
56780,
},
["See Invis Tier 2"] = {
56772,
},
["See Invis Tier 3"] = {
56773,
},
["See Invis Tier 4"] = {
56774,
},
["Wretched, Infect."] = {
56781,
},
["Dun Nifflelem Area Aura Master"] = {
56782,
},
["Quest Invis Tier 4"] = {
56783,
},
["Invocar a ancestro trastornado"] = {
56784,
},
["ZP - You're a ...! (NPC) Death Scene, Spawn-in"] = {
56787,
},
["Dejar huevos robados"] = {
56788,
},
["Invocar arpón"] = {
56789,
295404,
},
["Crear arpón"] = {
56790,
389030,
},
["Validar máquina voladora de Zak"] = {
56791,
},
["Máquina voladora de Zak"] = {
56792,
},
["Matriarca Faucehielo con arnés"] = {
56795,
},
["Periodo de tiempo correcto"] = {
56796,
},
["Período de tiempo incorrecto"] = {
56797,
},
["Detección"] = {
56814,
130315,
134637,
150428,
155182,
160080,
168805,
210108,
221846,
256977,
376345,
401077,
1261946,
},
["To Icecrown Airship (A) - Summon Vehicle"] = {
56839,
},
["To Icecrown - Airship (A) - Aura - Approach"] = {
56852,
},
["Invocar vehículo cohete"] = {
56859,
56899,
},
["Vendaval"] = {
56861,
56907,
171398,
177460,
183274,
183277,
183290,
183292,
269926,
452221,
},
["Conviértete en Pezuña Tempestuosa"] = {
56863,
},
["Estado de aparecer"] = {
56864,
},
["To Icecrown - Airship (A) - Aura - Approach Trigger"] = {
56865,
},
["Pilar de relámpagos"] = {
56868,
62976,
63238,
109541,
109563,
140118,
},
["Soltar cuerno de Furia elemental"] = {
56890,
56892,
},
["Cuerno de Furia Elemental"] = {
56893,
},
["Invocar a clarividente de la Luna Negra"] = {
56894,
},
["Golpe de rinoceronte"] = {
56896,
},
["Llamada de tormenta"] = {
56897,
289593,
289594,
289595,
377167,
377183,
},
["Poder del martillo de conocimiento"] = {
56900,
},
["Victoria en Conquista del Invierno"] = {
56902,
},
["To Icecrown - Player (A) - Aura - Dismount"] = {
56904,
},
["To Icecrown - Player - Aura (A) - Dismount Trigger"] = {
56905,
},
["Sucesor de haz de tormenta"] = {
56906,
},
["CSA Dummy Effect Self 1"] = {
56913,
},
["Pirosacudida"] = {
56916,
57557,
58903,
58907,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown - Aura - Approach Response"] = {
56918,
},
["To Icecrown - Aura - Dismount Response"] = {
56921,
},
["Cancelar Controlar garfacielo Argenta"] = {
56923,
},
["Zarcillos de Escarcha"] = {
56925,
},
["Thorim Story Kill Credit"] = {
56940,
},
["Presencia el día de ajuste de cuentas"] = {
56941,
},
["Glifo de La orca"] = {
56948,
},
["Glifo de Estrellas"] = {
56965,
114301,
},
["Glifo de Destrero luminoso"] = {
57032,
89401,
126666,
},
["Desaparición de señal para Hemet"] = {
57042,
},
["Hyldsmeet Force Reaction"] = {
57048,
},
["Forcecast Summon Battle Eagle"] = {
57049,
},
["Mini"] = {
57055,
},
["Disuasión de Torvald"] = {
57057,
},
["Atracción Arcana"] = {
57063,
140360,
385351,
385353,
},
["Logro de rechazo de minas terrestres"] = {
57064,
},
["Cosmetic - Fire Beam Mammoth"] = {
57068,
},
["Cosmetic - Fire Beam Snake"] = {
57071,
},
["Cosmetic - Fire Beam Elemental"] = {
57072,
},
["Salva de descarga de tósigo"] = {
57088,
136587,
147713,
},
["Telaraña malvada"] = {
57089,
},
["Devolver a la vida"] = {
57090,
228171,
},
["Landmine Knockback Achievement Aura"] = {
57099,
},
["Escudo de Llamas"] = {
57108,
75563,
75926,
99687,
99691,
100060,
131666,
397387,
470643,
},
["Espiral malvada"] = {
57118,
},
["Ráfaga de vida"] = {
57143,
277667,
278564,
286276,
287472,
399226,
399230,
},
["Glifo de geist"] = {
57209,
58640,
},
["Glifo de Manada impía"] = {
57224,
58642,
},
["Eliminar Poder de champiñón"] = {
57283,
},
["Ojos devastados"] = {
57290,
},
["Punto"] = {
57305,
66735,
187469,
231636,
},
["Baraja de Señores"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Trigger Test"] = {
57323,
209108,
},
["Cuerno de invierno"] = {
57330,
79891,
165762,
224678,
362079,
1229709,
1230243,
},
["Naipe de la Luna Negra: Grandeza"] = {
57345,
},
["Recuperando"] = {
57347,
57380,
134070,
160349,
189687,
248636,
250958,
255082,
260491,
265502,
271237,
272614,
272686,
278105,
278106,
284151,
305151,
307315,
328421,
329453,
330831,
365599,
375864,
390752,
420034,
423164,
441032,
441033,
468749,
471432,
471433,
471438,
1228148,
1236722,
1238220,
1238222,
1238223,
1238224,
1238225,
1238226,
1261420,
1282865,
1287700,
1302710,
1303355,
},
["Llevar un GG-PC"] = {
57348,
296054,
},
["Soltar GG-PC"] = {
57349,
},
["Barrera ilusoria"] = {
57350,
},
["¡Rabioso!"] = {
57351,
60196,
},
["Naipe de la Luna Negra: Muerte"] = {
57352,
60203,
},
["Bonus de experiencia de reliquia +10%"] = {
57353,
},
["Minas terrestres"] = {
57375,
},
["Condenación"] = {
57377,
341374,
355456,
355458,
356381,
},
["Llevar un ILM"] = {
57378,
},
["Soltar ILMs"] = {
57379,
},
["Cañón Argenta"] = {
57382,
57385,
},
["Asalto con cañón Argenta"] = {
57383,
57387,
57542,
},
["Burbuja de 55 m"] = {
57384,
},
["Aperitivo para alimañas"] = {
57388,
},
["Arremetida desesperada"] = {
57395,
},
["Festín de pescado"] = {
57397,
57423,
57426,
},
["Transparente"] = {
57400,
},
["Protodraco Njorndar"] = {
57401,
},
["Protodraco de Jotunheim"] = {
57402,
},
["¡Fuera de Jotunheim!"] = {
57404,
57611,
},
["Arrebato"] = {
57405,
118546,
118547,
193090,
193109,
307345,
333431,
364002,
364010,
364639,
364641,
365646,
422964,
422970,
1238623,
1250178,
1259830,
},
["Nube tormentosa"] = {
57408,
57411,
62797,
65123,
65133,
83003,
83004,
92310,
135234,
135235,
136419,
136420,
136421,
136425,
137657,
137669,
213239,
213240,
414538,
414541,
414542,
414548,
1241131,
1241132,
1241133,
1241134,
1296168,
1296169,
},
["Fracaso de la última línea"] = {
57409,
},
["Éxito de la última línea"] = {
57410,
},
["Bomba de expiación"] = {
57412,
57414,
},
["Sueño intermitente"] = {
57413,
},
["La venganza"] = {
57415,
},
["Inmune a Atontamiento"] = {
57416,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship (H) - Summon Vehicle"] = {
57418,
},
["To Icecrown - Player (H) - Aura - Dismount"] = {
57419,
},
["Icecrown - Player - Aura (H) - Dismount Trigger"] = {
57420,
},
["Estofado del Norte"] = {
57421,
57582,
},
["To Icecrown - Airship (H) - Aura - Approach Trigger"] = {
57422,
},
["To Icecrown - Airship (H) - Aura - Approach"] = {
57424,
},
["Transmutar: diamante de llama celeste"] = {
57425,
},
["Transmutar: diamante de asedio de tierra"] = {
57427,
},
["Invocar campo estático"] = {
57431,
},
["Pulso Arcano"] = {
57432,
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["Arenque frito picante"] = {
57433,
},
["Filete de gusano rinolicioso"] = {
57434,
},
["Aperitivos para alimañas"] = {
57435,
},
["Rinoceronte suculento"] = {
57436,
},
["Pargo extremo"] = {
57437,
},
["Filete de huargo ennegrecido"] = {
57438,
},
["Filete de calamar"] = {
57439,
},
["Delicias de mamut especiado"] = {
57440,
},
["Aletadragón ennegrecido"] = {
57441,
},
["Filete de aletadragón"] = {
57442,
},
["Aperitivo de rastreador"] = {
57443,
},
["Invocar carne de mamut principal"] = {
57444,
},
["Cosmetic - Spike State"] = {
57446,
},
["Mordisquielo"] = {
57455,
57456,
61572,
68246,
},
["Tormenta Arcana"] = {
57459,
57473,
61693,
61694,
77896,
77908,
89160,
89161,
139594,
139596,
139607,
139609,
139620,
139624,
139625,
157857,
387111,
387112,
397653,
397654,
397655,
397656,
397657,
397658,
412814,
412815,
412816,
1227785,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran"] = {
57460,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Carga de zapador periódica"] = {
57462,
},
["Retozar"] = {
57468,
},
["Vile Like Fire!: Spread the Fire"] = {
57469,
},
["Sapper Charge Trigger"] = {
57471,
},
["To Icecrown - Frost Wyrm - Attack"] = {
57474,
},
["To Icecrown - Frost Wyrm - Summon"] = {
57476,
},
["To Icecrown - Frost Wyrm - Attack Aura"] = {
57478,
},
["To Icecrown - Frost Wyrm - Attack Aura Trigger"] = {
57479,
},
["Haz cinético"] = {
57480,
},
["Borrasca"] = {
57481,
57486,
57487,
57488,
181689,
182552,
182560,
382171,
383944,
383951,
},
["La bomba desnuda"] = {
57489,
},
["Bibliotecario manda callar"] = {
57490,
},
["Tsunami de llamas"] = {
57491,
60241,
76430,
},
["Aura de daño de Tsunami de llamas"] = {
57492,
76431,
},
["Flame Tsunami Visual"] = {
57494,
},
["To Icecrown Airship - Frost Wyrm - Waiting to Summon - Aura"] = {
57498,
},
["Summon Twisted Visage (Phase 1)"] = {
57500,
},
["Summon Twisted Visage (Phase 2)"] = {
57501,
},
["Summon Twisted Visage (Phase 3)"] = {
57502,
},
["Summon Twisted Visage (Phase 4)"] = {
57503,
},
["Summon Twisted Visage (Phase 5)"] = {
57504,
},
["Summon Twisted Visage Spawn"] = {
57506,
59982,
},
["Summon Twisted Visage Spawn Effect"] = {
57507,
},
["Despertando de un sueño intermitente"] = {
57515,
57517,
},
["Sanador zombi desdichado"] = {
57523,
},
["Metanoia"] = {
57524,
},
["To Icecrown - Frost Wyrm - Retreat Aura"] = {
57525,
},
["Efecto de inmunidad a ¡Bandazos!"] = {
57526,
},
["To Icecrown - Frost Wyrm - Retreat Aura Trigger"] = {
57527,
},
["Imagen en espejo de producto de la Pesadilla"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["Ojo de Acherus"] = {
57532,
},
["Descarga de asedio"] = {
57533,
383745,
383956,
},
["Portal: Claro de la Luna"] = {
57535,
},
["Forcecast Portal: Moonglade"] = {
57536,
},
["Esencia cortada"] = {
57537,
71906,
},
["Interruptor de locura"] = {
57538,
},
["Portal: efecto regresar de Claro de la Luna"] = {
57539,
},
["Portal: regresar de Claro de la Luna"] = {
57541,
},
["Cosmetic - SpecialUnarmed"] = {
57543,
370716,
},
["Ahuyentar el mal superior"] = {
57546,
},
["Toque Val'kyr"] = {
57547,
57548,
67892,
},
["Agro de Tirion"] = {
57549,
57550,
},
["Twisted Visage Visual Passive"] = {
57551,
},
["Cosmetic - Channel Omni (Cast)"] = {
57552,
},
["Escapar de Voltarus"] = {
57553,
},
["To Icecrown Airship - Teleport to Airship (A) Force Player to Cast"] = {
57554,
},
["Twisted Visage Death Visual"] = {
57555,
},
["To Icecrown Airship - Teleport to Airship (H) Force Player to Cast"] = {
57556,
},
["Eliminar toda la demencia"] = {
57558,
},
["Cyclone Aura"] = {
57560,
},
["Insanity Channel Visual"] = {
57561,
},
["Vanguardia Argenta: Capítulo II"] = {
57569,
},
["Aliento sombrío"] = {
57570,
59126,
80213,
92173,
95536,
109667,
109669,
109673,
122752,
183710,
305515,
403836,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["Golpe de lava"] = {
57571,
57572,
57578,
57591,
57697,
74852,
74906,
76134,
76135,
76156,
76385,
80601,
81884,
82536,
98276,
98489,
98491,
126934,
},
["Cañonero de cañón Argenta"] = {
57573,
},
["Torre destruida"] = {
57575,
59136,
},
["Infusión de relámpagos"] = {
57580,
381935,
},
["Icecrown Airship - H - Attack - 03 Cannon Fire"] = {
57583,
},
["Reparar edificio"] = {
57586,
57592,
},
["Robar ataque"] = {
57587,
57590,
},
["Ruby Flower Aura"] = {
57588,
},
["Copiar arma a distancia"] = {
57593,
57594,
},
["¡Destrozar!"] = {
57596,
322775,
357860,
},
["Invocar lágrimas de Dahlia"] = {
57597,
},
["Cyclone Aura 2"] = {
57598,
58964,
},
["Encender el núcleo"] = {
57608,
},
["Icecrown Airship - N - Attack - Target Smoking Aura"] = {
57613,
},
["Poseer un terror de agua"] = {
57615,
},
["Veneno Hielopunta"] = {
57617,
},
["Cambio crepuscular"] = {
57620,
57874,
61187,
61190,
75328,
85556,
86202,
86293,
86360,
88436,
89684,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire"] = {
57625,
},
["Portal Visual"] = {
57630,
57872,
79754,
82847,
161007,
189614,
189637,
189668,
190813,
202178,
232277,
232744,
233165,
235390,
235448,
246447,
446146,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Evens"] = {
57632,
},
["Magma"] = {
57634,
81114,
81118,
97151,
98472,
99907,
101619,
101819,
108773,
152343,
252713,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Odds"] = {
57637,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - All"] = {
57638,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Random"] = {
57639,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57642,
},
["Crear manzana de Dalaran crujiente"] = {
57651,
},
["Cuenco de manzanas de Dalaran"] = {
57653,
},
["Portal: efecto Claro de la Luna"] = {
57654,
},
["Tótem de cólera"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single Start A"] = {
57659,
},
["The Art of Being a Water Terror: Mod Health Regen %"] = {
57664,
},
["Reposición"] = {
57669,
178654,
},
["Forcecast Portal: Return from Moonglade"] = {
57670,
},
["The Art of Being a Water Terror: Quest Complete Script Effect"] = {
57671,
},
["Runa de destino de propósito nocivo"] = {
57672,
},
["Vanguardia Argenta: Capítulo I"] = {
57673,
},
["Vanguardia Argenta: Capítulo III"] = {
57674,
},
["Vanguardia Argenta: Capítulo IV"] = {
57675,
},
["Efecto de bellota esmeralda"] = {
57678,
},
["Efecto aliento de Alexstrasza"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["Florece el aliento de Alexstrasza"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Pastel de carne de champiñones imbuidos"] = {
57686,
},
["Teleportation Portal Visual"] = {
57687,
},
["Inquina enfocada"] = {
57688,
57689,
104543,
},
["Tinta de cazador"] = {
57703,
},
["Tinta de león"] = {
57704,
},
["Tinta Estrella del Alba"] = {
57706,
},
["Tinta de fuego de jade"] = {
57707,
},
["Tinta real"] = {
57708,
},
["Tinta celestial"] = {
57709,
},
["Tinta ígnea"] = {
57710,
},
["Tinta fulgurante"] = {
57711,
},
["Tinta del cielo"] = {
57712,
},
["Tinta etérea"] = {
57713,
},
["Tinta de Flama Oscura"] = {
57714,
},
["Tinta del mar"] = {
57715,
},
["Tinta de avalancha"] = {
57716,
},
["Harpoon Loot Sparkles"] = {
57718,
},
["Saciado"] = {
57724,
89267,
109891,
176850,
192423,
263537,
263556,
299863,
326809,
390872,
427010,
427437,
463981,
1227319,
1227566,
1235079,
1239149,
},
["Icecrown Airship - A - Attack - Alert Aura"] = {
57726,
},
["Runa de destino de pies de flota"] = {
57727,
},
["Fuente de queso y vino"] = {
57729,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire"] = {
57730,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - All"] = {
57732,
},
["Ira dracónica"] = {
57733,
58942,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Random"] = {
57734,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Odds"] = {
57735,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Evens"] = {
57736,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57737,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single Start A"] = {
57738,
},
["Icecrown Airship - H - Attack - Alert Aura"] = {
57739,
},
["Furia vengadora"] = {
57742,
},
["Invocar a A'dal"] = {
57746,
},
["Invocar espíritu de Bridenbrad"] = {
57747,
},
["Orbe de llamas periódico"] = {
57750,
58937,
},
["Invocar Orbe de llamas"] = {
57752,
},
["Crear Orbe de llamas"] = {
57753,
},
["Lanzamiento heroico"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
},
["Soltar martillo"] = {
57759,
232207,
},
["Cesta de perritos de mostaza"] = {
57760,
},
["Hover (Anim Override)"] = {
57764,
},
["Estofado de verduras"] = {
57768,
},
["Rayo de Luz"] = {
57772,
114382,
286147,
},
["Invocar conejito de Luz"] = {
57773,
},
["Invocar a M'ori"] = {
57782,
},
["Invocar a K'uri"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["Canalizar crepúsculo"] = {
57797,
},
["Icecrown Airship - N - Attack - Target Knockback Pulse"] = {
57800,
},
["Activación de cristal de control"] = {
57804,
},
["Rociar agua bendita"] = {
57806,
},
["Alma de cruzado liberada"] = {
57808,
},
["Muerte de jinete de dracos vrykul"] = {
57809,
},
["Icecrown Airship - N - Attack - Target Fire Aura"] = {
57816,
},
["Tiene tabardo"] = {
57818,
},
["Campeón de ébano"] = {
57820,
},
["Campeón del Kirin Tor"] = {
57821,
138636,
},
["Campeón de Reposo del Dragón"] = {
57822,
},
["Icecrown Airship - N - Attack - Cannoneer - Work on Cannon"] = {
57824,
},
["Icecrown Airship - H - Attack - Forward Cannon Fire"] = {
57828,
},
["Ofrenda del crepúsculo"] = {
57835,
58766,
},
["Invocando canal"] = {
57836,
},
["Transformar súcubo"] = {
57837,
},
["Force Cast Summon Skeletal Constructor"] = {
57838,
},
["Invocar ensamblaje esquelético"] = {
57839,
},
["Resguardo de Fuego potenciado con mojo"] = {
57843,
},
["Almeja aguaoscura"] = {
57844,
},
["Icecrown Airship - A - Attack - Cannon Ball Drop"] = {
57848,
},
["Destruir altar"] = {
57852,
},
["Bastón de maestro invocador"] = {
57853,
},
["Teletransporte a las Cámaras de Relámpagos"] = {
57859,
57860,
},
["Rugido de Rhunok"] = {
57861,
},
["Glifo de Tamaño inferior"] = {
57870,
58301,
},
["Icecrown Airship - H - Attack - 02 Cannon Fire at Shield"] = {
57871,
},
["Efecto de Saltar"] = {
57883,
},
["Through the Eye: Kill Credit to Master"] = {
57884,
},
["Through the Eye: Summon Image of a Shadow Cultist"] = {
57885,
},
["Efecto de aparición de Sistema de defensa"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Through the Eye: Eye of the Lich King Gossip Force Cast"] = {
57888,
},
["Usar el Ojo del Rey Exánime"] = {
57889,
},
["Through the Eye: Summon Image of Vardmadra"] = {
57891,
},
["Tamaño inferior"] = {
57894,
58188,
},
["Dummy Gate"] = {
57895,
},
["Portal: Valle de los Ecos"] = {
57896,
57897,
},
["Portal al Valle de los Ecos"] = {
57899,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["Cuerno de guerra de Acherus"] = {
57906,
},
["Manchar paño"] = {
57908,
},
["Invocar necrófago"] = {
57913,
70617,
101198,
101200,
150736,
150739,
150740,
245067,
245168,
},
["Crear paño AICast"] = {
57914,
},
["Crear paño"] = {
57915,
},
["Cohete buscador"] = {
57922,
93480,
93482,
},
["Armonizar el martillo de conocimiento"] = {
57923,
57939,
},
["Secretos del oficio"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["Tormento del crepúsculo"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["Esencia de Conquista del Invierno"] = {
57940,
58045,
},
["Daño aumentado 1"] = {
57943,
},
["Daño aumentado 3"] = {
57944,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Temblar"] = {
57949,
57951,
57952,
59978,
59979,
},
["Icecrown Airship - N - Attack - 03b Cannon Explosion"] = {
57953,
},
["Glifo de Fuego de los cielos"] = {
57954,
58316,
},
["Dejar orbe de mirada de la Muerte"] = {
57957,
},
["Anomalías del plano"] = {
57959,
57963,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Agro de Anomalía del plano"] = {
57971,
},
["Explosión de plano"] = {
57976,
},
["Glifo de Venganza alada"] = {
57979,
58312,
},
["Left Hand Chains"] = {
57980,
},
["Right Hand Chains"] = {
57983,
},
["Glifo de Encadenar no-muerto"] = {
57986,
58320,
},
["Muerte de maligno de las Sombras"] = {
57989,
},
["Corte de viento"] = {
57994,
77334,
83005,
95038,
128136,
173090,
254410,
262074,
290439,
420320,
},
["Portal periódico"] = {
58008,
201901,
},
["Canalizar portal"] = {
58012,
168650,
187028,
187029,
202268,
299303,
319180,
319183,
1241576,
1268963,
},
["Clavar estandarte bendecido"] = {
58013,
},
["Scourge Package Visual"] = {
58016,
58020,
58022,
58023,
69703,
443887,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - A - Attack - 02b Cannon Explosion, Shield"] = {
58024,
},
["Bendición de la Cruzada"] = {
58026,
60597,
},
["Invocar a cría crepuscular"] = {
58035,
},
["Cuerda geist vil"] = {
58036,
},
["Controlar Acechador ágil"] = {
58037,
},
["Destruir sello de la puerta"] = {
58040,
202708,
},
["Destello de tesoro"] = {
58042,
},
["Invocar a tripulación"] = {
58046,
},
["Invocar a mampostero"] = {
58047,
58048,
58049,
58050,
},
["Invocar paquete de la Plaga"] = {
58051,
69690,
443886,
},
["Invocar a escudero"] = {
58052,
},
["Forcecast Summon Rocket (Alliance)"] = {
58061,
},
["Forcecast Summon Rocket (Horde)"] = {
58062,
},
["Desaparición de tripulación"] = {
58064,
},
["Sopa de almejas de Dalaran"] = {
58065,
},
["Amuleto de jade de sangre"] = {
58069,
},
["Círculo de Invocación"] = {
58071,
58072,
215388,
},
["Figurilla de marfil resplandeciente"] = {
58073,
},
["Broche de sol maligno"] = {
58074,
},
["Figurilla de hueso intrincada"] = {
58075,
},
["Reliquia de armadura brillante"] = {
58076,
},
["Bibelot de sol cambiante"] = {
58077,
},
["Astucia de Kilrogg"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["Victoria de Pináculo de los Cruzados"] = {
58084,
},
["Fundir fragmentos dentados"] = {
58085,
},
["Glifo de Pozo de alma"] = {
58094,
58341,
},
["Glifo de Herida sangrante"] = {
58099,
58345,
},
["Cadena de geists"] = {
58103,
},
["Glifo de Victoria aplastante"] = {
58104,
58347,
},
["Poder de Shadron"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["Cadena de parches"] = {
58108,
},
["Crates Kill Credit"] = {
58109,
},
["Pulso de amenaza"] = {
58110,
58111,
58113,
58114,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Collar de calcedonia hermoso"] = {
58115,
},
["Force Reaction: Scourge"] = {
58117,
},
["Venganza de Parches"] = {
58118,
},
["Fin de control de geist"] = {
58119,
},
["Principio de control de geist"] = {
58120,
},
["Invocar reflejo del jugador"] = {
58122,
},
["Despawn Player Mirror"] = {
58123,
},
["Mal'Ganis Kill Credit"] = {
58124,
},
["Inscripción de disciplina mayor"] = {
58126,
},
["Inscripción de Filoescarcha"] = {
58128,
},
["Inscripción de reyes"] = {
58129,
},
["Glifo de Lobo espectral"] = {
58135,
58332,
},
["Fase de La Factoría de Carne"] = {
58139,
},
["Collar de cristal citrino"] = {
58141,
},
["Amuleto de calcedonia de cristal"] = {
58142,
},
["Anillo de sombra de tierra"] = {
58143,
},
["Anillo de jade de matanza"] = {
58144,
},
["Sortija guardapiedra"] = {
58145,
},
["Anillo de poder de sombra"] = {
58146,
},
["Anillo de poder terráneo"] = {
58147,
},
["Anillo de sombras escarlatas"] = {
58148,
},
["Sortija quemaviento"] = {
58149,
},
["Anillo de lágrimas del norte"] = {
58150,
},
["Acechador ágil subyugado"] = {
58151,
},
["Luz profana"] = {
58153,
},
["Martillo de injusticia"] = {
58154,
},
["Gracia de Solarian"] = {
58157,
},
["El camaleón de Ursol"] = {
58158,
},
["Almeja jaggal"] = {
58160,
},
["Almeja de boca grande"] = {
58165,
},
["Wintergrasp PvP Drop - 5 Stack"] = {
58167,
},
["Almeja de concha espesa"] = {
58168,
},
["Wintergrasp PvP Drop - 6 Stack"] = {
58169,
},
["Percebe pequeño"] = {
58172,
},
["Wintergrasp PvP Drop - 7 Stack"] = {
58174,
},
["Wintergrasp PvP Drop - 8 Stack"] = {
58175,
},
["Wintergrasp PvP Drop - 9 Stack"] = {
58176,
},
["Wintergrasp PvP Drop - 10 Stack"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Frostworg Kill Credit 02"] = {
58183,
},
["Frost Giant Kill Credit 02"] = {
58184,
},
["Poder transferido"] = {
58187,
58270,
},
["Geist Return Kill Credit"] = {
58190,
},
["Crear colores de maestro cultural"] = {
58194,
},
["Malykriss Icy Lookout Pulse"] = {
58195,
},
["Malykriss Altar of Sacrifice Pulse"] = {
58196,
},
["Malykriss Runeworks Pulse"] = {
58197,
},
["Malykriss Blood Forge Pulse"] = {
58198,
},
["Cadena de hierro"] = {
58203,
},
["LK Intro VO"] = {
58204,
58205,
},
["Scourge Bomb Dragging Aura"] = {
58206,
},
["Lich King VO Blocker"] = {
58207,
},
["LichKingDK001"] = {
58208,
},
["LichKingDK002"] = {
58209,
},
["LichKingDK003"] = {
58210,
},
["LichKingDK004"] = {
58211,
},
["LichKingDK005"] = {
58212,
},
["LichKingDK006"] = {
58213,
},
["LichKingDK007"] = {
58214,
},
["LichKingDK008"] = {
58215,
},
["LichKingDK009"] = {
58216,
},
["LichKingDK010"] = {
58217,
},
["LichKingDK011"] = {
58218,
},
["LichKingDK012"] = {
58219,
},
["LichKingDK013"] = {
58220,
},
["LichKingDK014"] = {
58221,
},
["LichKingDK015"] = {
58222,
},
["LichKingDK016"] = {
58223,
},
["Crear tabardo de explorador"] = {
58224,
},
["Scourge Bomb Trigger"] = {
58225,
},
["Scourge Bomb Aura"] = {
58226,
},
["Crear tabardo de fuerza bruta"] = {
58230,
},
["Abominación detonante"] = {
58231,
},
["Venganza alada"] = {
58244,
},
["Fuego de los cielos"] = {
58247,
115995,
},
["Lobo espectral"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["Magia succionada"] = {
58268,
},
["Forma de piedra de piel de hielo"] = {
58269,
},
["Pozo de alma"] = {
58275,
},
["Victoria aplastante"] = {
58281,
},
["Empujón"] = {
58282,
81020,
82617,
83368,
83386,
85257,
91314,
162083,
167592,
218614,
222012,
237328,
249261,
249717,
253675,
253676,
255321,
255322,
258846,
264459,
286648,
321085,
323151,
},
["Deflagración de gárgola"] = {
58285,
186068,
},
["Glifo de Camaleón de Ursol"] = {
58287,
107059,
},
["Disrupción con escudo"] = {
58291,
},
["Icecrown Airship - H - Shield Caster Aura"] = {
58292,
},
["Flight - To Icecrown Airship (A) - Force Cast - Summon Vehicle"] = {
58349,
},
["To Icecrown Airship (N) - Force Response - Salute (1. Target)"] = {
58350,
},
["Flight - To Icecrown Airship (H) - Force Cast - Summon Vehicle"] = {
58352,
},
["Capítulo V"] = {
58354,
},
["Banshee's Revenge: Summon lady Nightswood"] = {
58359,
},
["Recién asesinado"] = {
58371,
},
["Eliminador de glifos de Pat"] = {
58401,
},
["Patchwerk Credit"] = {
58416,
},
["Portal a Orgrimmar"] = {
58418,
58419,
59064,
60900,
60901,
60904,
332477,
349553,
370494,
393379,
1279697,
1282338,
},
["Portal a Ventormenta"] = {
58420,
58421,
59065,
60898,
332489,
370479,
393380,
412891,
433013,
467278,
467279,
},
["Golpes despiadados"] = {
58423,
98440,
373923,
},
["Exterminar"] = {
58426,
58427,
161362,
196142,
203649,
441378,
441416,
441424,
441426,
447954,
},
["Shandaral Visual State"] = {
58429,
},
["Cerveza Avalancha"] = {
58441,
},
["Cerveza rubia aérea"] = {
58442,
58443,
},
["Cerveza de harina de avena de diente de huargo"] = {
58444,
58445,
},
["Cerveza picante Pirodraco"] = {
58446,
58447,
58454,
},
["Festín gigante"] = {
58465,
58466,
58527,
},
["Estupendamente bien alimentado"] = {
58468,
},
["Potenciación Arcana"] = {
58469,
220094,
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Traslación táctica"] = {
58470,
69584,
},
["Pergamino de agilidad"] = {
58472,
},
["Pergamino de agilidad II"] = {
58473,
},
["Festín pequeño"] = {
58474,
58475,
58528,
},
["Pergamino de agilidad III"] = {
58476,
},
["Pergamino de agilidad IV"] = {
58478,
},
["Casi bien alimentado"] = {
58479,
},
["Pergamino de agilidad V"] = {
58480,
},
["Pergamino de agilidad VI"] = {
58481,
},
["Pergamino de agilidad VII"] = {
58482,
},
["Pergamino de agilidad VIII"] = {
58483,
},
["Pergamino de fuerza"] = {
58484,
},
["Pergamino de fuerza II"] = {
58485,
},
["Pergamino de fuerza III"] = {
58486,
},
["Pergamino de fuerza IV"] = {
58487,
},
["Pergamino de fuerza V"] = {
58488,
},
["Pergamino de fuerza VI"] = {
58489,
},
["Pergamino de fuerza VII"] = {
58490,
},
["Pergamino de fuerza VIII"] = {
58491,
},
["Anillo de titanio salvaje"] = {
58492,
},
["¡Mohicanizado!"] = {
58493,
69285,
},
["Derrota en Conquista del Invierno"] = {
58494,
},
["Triste"] = {
58496,
125036,
125258,
226032,
},
["Golpes sobre el tambor de Heb'Jin"] = {
58498,
},
["Feliz"] = {
58499,
438543,
439953,
},
["Enfadado"] = {
58500,
118429,
118433,
123936,
156720,
160248,
241708,
1217803,
1235790,
},
["Petaca de hierro"] = {
58501,
},
["Asustado"] = {
58502,
120065,
151104,
169790,
218958,
221147,
240028,
276948,
294404,
294931,
294933,
389099,
410289,
1256201,
1271282,
1271286,
},
["Golpe de agonía"] = {
58504,
},
["Sortija de titanio salvaje"] = {
58507,
},
["Flagelo lateral"] = {
58508,
},
["Lanzar manzana podrida"] = {
58509,
135445,
454496,
454709,
454710,
},
["Obstáculo mágico"] = {
58510,
},
["Aroma a manzana podrida"] = {
58511,
},
["Pastelito sabroso"] = {
58512,
},
["Lanzar plátano podrido"] = {
58513,
135447,
},
["Aroma a plátano podrido"] = {
58514,
},
["Ahn'kahet Brazier Kill Credit"] = {
58518,
},
["Mamut de la semana pasada"] = {
58521,
},
["Ahn'kahet Brazier Effect"] = {
58522,
},
["Almejas estropeadas"] = {
58523,
194983,
195040,
},
["Controlar vigía de Eidolon"] = {
58524,
},
["Arenque embrujado"] = {
58525,
},
["Ataduras azures"] = {
58526,
},
["Regresar a Ventormenta"] = {
58530,
58533,
},
["Congelación profunda"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
},
["Cadáver de vigía"] = {
58539,
},
["Prisión de Eidolon"] = {
58540,
},
["Salto de fase"] = {
58541,
},
["Desfase"] = {
58543,
},
["Marcador de huevo"] = {
58547,
},
["Etéreo"] = {
58548,
163671,
265591,
284311,
384443,
},
["Regresar a Orgrimmar"] = {
58551,
58552,
60699,
},
["Honorable"] = {
58553,
},
["Lok-Regar"] = {
58554,
},
["Gran honor"] = {
58555,
},
["Honor superior"] = {
58556,
},
["Honor mayor"] = {
58557,
},
["¡Lok-Narash!"] = {
58558,
460558,
},
["Lok'tar"] = {
58559,
},
["¡Lok'tar ogar!"] = {
58560,
460113,
460713,
},
["Patada en el orgullo"] = {
58561,
},
["Alimentar a can de peste hambriento"] = {
58562,
},
["Asesinar a oteador inquieto"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["Escrito místico"] = {
58565,
},
["Force Cast Summon Burning Skeleton"] = {
58566,
},
["Esqueleto ardiente"] = {
58569,
},
["Magia extraída"] = {
58592,
},
["Comprobación de esqueleto"] = {
58593,
},
["Maestro de Comprobación de esqueleto"] = {
58594,
},
["Deflagración de abominación"] = {
58596,
},
["Abom Credit"] = {
58599,
},
["Área de vuelo restringida"] = {
58600,
83100,
91604,
},
["Eliminar auras de vuelo"] = {
58601,
},
["Trigger Abom Credit to Master"] = {
58602,
},
["Autoralentización"] = {
58606,
},
["Draco abisal brutal"] = {
58615,
},
["Glifo de Cadenas de hielo"] = {
58621,
},
["Teletransporte al Lago Conquista del Invierno"] = {
58622,
58632,
58633,
58681,
59096,
},
["Rejuvenecimiento corrupto"] = {
58624,
},
["Antorcha de Olakin"] = {
58641,
444035,
444036,
},
["Invocar pelota de centinela del Vacío"] = {
58650,
},
["Desterrar cristal de la Plaga"] = {
58658,
},
["Banish Scourge Crystal Trigger"] = {
58662,
},
["Shade Control End"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["Maldición Ley"] = {
58667,
},
["Transformación de Cianigosa"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["Fragmentos de roca"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
393306,
458672,
458673,
},
["Hatch Eggs Effect"] = {
58685,
59190,
},
["Energía incontrolable"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
},
["Possessed Skeletal Assault Gryphon"] = {
58698,
},
["Geist"] = {
58707,
219157,
219158,
219160,
},
["Shield Visual"] = {
58712,
94588,
198138,
},
["Manada impía"] = {
58723,
},
["Inmunidad espiritual"] = {
58729,
95332,
},
["Permanent Feign Death (Freeze Jumpend)"] = {
58768,
},
["Sencillamente magnífico"] = {
58783,
},
["Permanent Feign Death (Drowned Anim)"] = {
58806,
},
["Aura de necrófago"] = {
58812,
},
["Huérfano fuera"] = {
58818,
},
["Invocar cría Crepuscular de Sartharion"] = {
58826,
},
["Heredar lista negra del maestro"] = {
58838,
},
["Destroy Platform Channel"] = {
58842,
},
["Maldición de carne retorcida"] = {
58845,
},
["Green Cultist Beam"] = {
58847,
},
["Reanimar al cruzado Olakin"] = {
58856,
},
["Icecrown Airship - A - Shield Caster Aura"] = {
58860,
},
["Phase Shift 2: Malykriss"] = {
58863,
},
["Phase Shift 1: Malykriss"] = {
58865,
},
["Phase Shift 2: Icecrown Citadel"] = {
58866,
},
["Salto de espíritu"] = {
58867,
385412,
385434,
385825,
},
["Poción de maná interminable"] = {
58868,
},
["Phase Shift 1: Weeping Quarry"] = {
58869,
},
["Poción de sanación interminable"] = {
58871,
},
["Camino de espíritu"] = {
58875,
58876,
90328,
273062,
273719,
296637,
441574,
441576,
441577,
441578,
1288761,
1288764,
1292540,
1310216,
1316746,
},
["Caza de espíritu"] = {
58877,
58879,
},
["Piss off Enemy, Far"] = {
58895,
},
["Piss off Enemy Timer, Far"] = {
58897,
},
["Lágrimas de angustia"] = {
58901,
58904,
},
["Ecos del pasado"] = {
58902,
61623,
61624,
1263572,
},
["Embate agresivo"] = {
58905,
},
["Creature - Yogg-Saron Whisper"] = {
58906,
58908,
58909,
58910,
},
["El Líder pródigo"] = {
58911,
},
["Tormenta de muerte"] = {
58912,
},
["Rajar alma"] = {
58913,
179406,
195574,
223630,
228477,
228478,
247410,
321021,
387502,
1303106,
},
["Obsequio del Rey Exánime"] = {
58915,
58916,
},
["Consumir esbirros"] = {
58917,
58919,
},
["Post-Wrath Gate Invisibility Detect"] = {
58918,
},
["Horde Quest Aura"] = {
58922,
},
["Cosmetic - Custom 02 State (Self)"] = {
58930,
},
["Post-Wrath Gate Phase"] = {
58932,
},
["Tiene conjunto completo del solsticio de verano"] = {
58933,
},
["Despawn Dying NPC"] = {
58935,
},
["Invocar a Darion Mograine"] = {
58939,
221764,
325165,
325166,
},
["La marcha vudú"] = {
58943,
},
["Hate Dummy"] = {
58945,
},
["Aura de odio"] = {
58946,
},
["Montar sobre Morbidus"] = {
58949,
},
["Anillo de guardia de Escarcha de titanio"] = {
58954,
},
["Alliance Quest Aura"] = {
58955,
},
["Presencia del maestro"] = {
58958,
},
["Despawn Dying Soldier"] = {
58959,
},
["Salto aplastante"] = {
58960,
58963,
58974,
60894,
60895,
68506,
68507,
68508,
108474,
108479,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
152176,
164817,
164818,
164819,
202910,
202934,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
270040,
270043,
275374,
275375,
279847,
284719,
284725,
284730,
340305,
340310,
340311,
378222,
378223,
397897,
397898,
397903,
448863,
448864,
448865,
453585,
453586,
453589,
458676,
458677,
458679,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["Invocar a caballero de la Muerte experimentado"] = {
58962,
232724,
232725,
},
["Nube asfixiante"] = {
58965,
61672,
204707,
204708,
222189,
222190,
222193,
458678,
459545,
},
["Assaulter Slam, Throw Axe Disarm"] = {
58976,
},
["Gran oso de Blizzard"] = {
58983,
58997,
58999,
},
["Fusión de las sombras"] = {
58984,
59646,
59721,
59722,
62196,
62199,
101675,
133929,
135201,
185087,
277806,
280643,
},
["Transformación de Cromi"] = {
58986,
374053,
374058,
374061,
},
["Skeletal Footsoldier Kill Credit"] = {
58987,
},
["Skeletal Footsoldier Kill Credit Base"] = {
58988,
},
["Prodigal Leader Force Cast"] = {
58989,
},
["Cuerpo detonante"] = {
58995,
},
["Despawn Above Water (NYI)"] = {
58998,
},
["Cortar cuello"] = {
59008,
},
["Invocar muñeco"] = {
59036,
},
["The Sum is Greater than the Parts: Nergeld's Freeze Anim"] = {
59037,
},
["El Campeón elegido"] = {
59041,
},
["Elixir de cólera roto"] = {
59042,
},
["La noche más oscura"] = {
59043,
},
["Cosmetic - Crystalsong Tree Beam"] = {
59044,
},
["Dirigir bombardero"] = {
59050,
},
["Bomber onSpawn"] = {
59051,
},
["Helada blanca"] = {
59052,
59057,
415645,
422856,
1262754,
},
["Apoyar sitio"] = {
59060,
},
["Cargar generador de protección"] = {
59061,
},
["WGH Phase"] = {
59062,
},
["Elixir de poder con hechizos roto"] = {
59066,
},
["Post-Wrathgate Invisibility Detect"] = {
59068,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Elixir de Tragonublo roto"] = {
59070,
},
["Phase - Quest Zone-Specific 01"] = {
59073,
78321,
},
["Phase - Quest Zone-Specific 02"] = {
59074,
78318,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Scourge Bomb Dragging Aura Offtime"] = {
59076,
},
["Scourge Bomb Explosion"] = {
59078,
},
["Destroy Platform Boom Visual"] = {
59084,
},
["Phase - Quest Zone-Specific 03"] = {
59087,
},
["Golosina de mascota feliz"] = {
59090,
},
["Montar sobre Ala Fantasmal"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["Destroy Platform Event"] = {
59099,
},
["Mordedura de maná"] = {
59105,
},
["Topetazo"] = {
59110,
},
["Patches Credit"] = {
59115,
},
["Scourge Fight Kill Credit"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["Vial de añublo"] = {
59122,
286260,
286263,
286267,
},
["Cosmetic - Stun + Immune Permanent (Freeze Anim)"] = {
59123,
},
["Lazos cristalinos"] = {
59124,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["Torre dañada"] = {
59135,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Shadow Vault Assaulter Knockback, Self Stun"] = {
59145,
},
["Assaulter Throws at ME"] = {
59150,
},
["Icecrown Bomber, Far Sight"] = {
59184,
},
["Icecrown Bomber,Request Bind Sight"] = {
59185,
},
["Cambiar asientos"] = {
59186,
229451,
229454,
229455,
229456,
271022,
285924,
286475,
287043,
287125,
287348,
287834,
322434,
322448,
322449,
322456,
322739,
322747,
322748,
333256,
348940,
348944,
348949,
1238809,
1238813,
1238828,
1238829,
1238830,
1238831,
1238832,
1238833,
1238835,
1238837,
},
["Forcecast: See Quest Invis 1"] = {
59187,
82271,
},
["+1000 en pesca"] = {
59188,
170052,
},
["Regio"] = {
59191,
},
["Bahía de bombardero"] = {
59194,
},
["Torreta antiaérea"] = {
59196,
},
["Recompensa de edificio dañado"] = {
59201,
},
["Inteligente"] = {
59202,
},
["Edificio intacto defendido"] = {
59203,
},
["Esencia hambrienta de los dioses antiguos"] = {
59206,
},
["Enfurecido"] = {
59208,
114582,
142708,
155628,
155633,
161601,
165657,
169303,
173950,
208829,
225087,
241587,
247781,
247782,
266267,
294519,
296199,
310613,
312790,
321861,
324737,
342449,
374082,
381275,
406772,
1214623,
1214630,
1258891,
1292688,
1295511,
1301389,
1307104,
},
["Cadáver en llamas"] = {
59216,
151808,
},
["Poderío de la montaña"] = {
59224,
393041,
},
["Acaba con ello"] = {
59226,
},
["Force Cast:Finish It"] = {
59235,
},
["Nube de añublo"] = {
59236,
59238,
287214,
287215,
},
["Rata de cloaca gigante"] = {
59250,
},
["Barril de añublo"] = {
59284,
247425,
247426,
251816,
255844,
262206,
284897,
284898,
286732,
286733,
286736,
286741,
287720,
287721,
287724,
287733,
288521,
288523,
315070,
315072,
315073,
315074,
},
["Escudo infraverde"] = {
59288,
},
["Airship Shield Recently Hit"] = {
59290,
},
["Fake Soldier Freeze Anim"] = {
59292,
},
["Bajada rápida"] = {
59293,
},
["Fast Drop Script"] = {
59294,
},
["¡Eyectar!"] = {
59299,
74153,
75572,
102212,
102551,
280602,
387989,
471468,
1304110,
},
["Invocar vermis de escarcha"] = {
59303,
},
["Teletransporte a Aguja de La Ciudadela Violeta arriba - Rasganorte"] = {
59314,
},
["Teletransporte a Aguja de La Ciudadela Violeta abajo - Rasganorte"] = {
59316,
},
["Teletransportado"] = {
59317,
131263,
131265,
131277,
1243416,
},
["Coger soldado de mentira"] = {
59318,
},
["Montar sobre vermis de escarcha"] = {
59319,
},
["Teletransporte a las cloacas 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Fake Soldier Kill Credit"] = {
59329,
},
["Explotar vermis de escarcha"] = {
59335,
},
["Sincronizar nave con asientos"] = {
59341,
},
["Dañar nave"] = {
59342,
},
["Disgusto"] = {
59345,
},
["Shade Control End Script"] = {
59361,
},
["Geist Control End Script"] = {
59373,
},
["Destrucción de maná"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["Metralla de huesos"] = {
59378,
228833,
303678,
},
["Distorsión bidimensional"] = {
59379,
59380,
},
["Deflagración de cueva"] = {
59383,
77417,
187971,
},
["Certificado de propiedad"] = {
59385,
59387,
},
["Rebuscar tela"] = {
59390,
59423,
},
["Fuego supresivo"] = {
59391,
61103,
160681,
160683,
160684,
160685,
161220,
},
["Latido de guardián Natoescarcha"] = {
59393,
},
["Gancho de abominación"] = {
59395,
224806,
289570,
},
["Icecrown - Pit Fall"] = {
59396,
},
["Pit Fall Force Cast"] = {
59398,
},
["Teletransporte a las cloacas 02"] = {
59399,
},
["Teletransporte a las cloacas 03"] = {
59400,
},
["Teletransporte a las cloacas 04"] = {
59401,
},
["Teletransporte a cloacas"] = {
59402,
},
["Llave esqueleto de titanio"] = {
59403,
59406,
},
["Llave esqueleto de cobalto"] = {
59404,
59405,
},
["Sombras en la oscuridad"] = {
59407,
59408,
},
["Control de daño"] = {
59411,
205932,
},
["Brann Flight Phase Marker"] = {
59412,
},
["Aura de Ola de choque latente"] = {
59414,
},
["Llamada de raptor"] = {
59416,
},
["Poder de Varimathras"] = {
59424,
},
["Cinturón de saronita luminoso"] = {
59436,
},
["Brazales de saronita luminosos"] = {
59438,
},
["Portal a Entrañas"] = {
59439,
59448,
60940,
60941,
},
["Espaldares de saronita luminosos"] = {
59440,
},
["Yelmo de saronita luminoso"] = {
59441,
},
["Hoja de hechizo de saronita"] = {
59442,
},
["Munición de bomba"] = {
59443,
},
["Putress C_C_O"] = {
59447,
},
["Potenciación de añublo"] = {
59449,
},
["Aura de Putress Tesla"] = {
59456,
59457,
},
["Munición de torreta"] = {
59458,
},
["Lanzar barril de añublo"] = {
59460,
},
["Abominación despierta"] = {
59462,
},
["Romper lazos"] = {
59463,
208171,
},
["Ira de linaje"] = {
59465,
},
["Escrito del alba"] = {
59475,
},
["Libro de supervivencia"] = {
59478,
},
["Tarot extraño"] = {
59480,
},
["Aviso de Aura necrótica"] = {
59481,
},
["Escrito de reyes"] = {
59484,
},
["Guía real de rutas de escape"] = {
59486,
},
["Tarot Arcano"] = {
59487,
},
["Guía de tragafuegos"] = {
59489,
},
["Libro de las estrellas"] = {
59490,
},
["Tarot oscuro"] = {
59491,
},
["Escrito vinculado a la tormenta"] = {
59493,
},
["Manual de nubes"] = {
59494,
},
["Escrito de Fuego Infernal"] = {
59495,
},
["Libro de trucos ingeniosos"] = {
59496,
},
["Escrito encuadernado en hierro"] = {
59497,
},
["Rostros de condena"] = {
59498,
},
["Naipe de la Luna Negra"] = {
59502,
},
["Naipe de la Luna Negra superior"] = {
59503,
},
["Naipe de la Luna Negra del norte"] = {
59504,
},
["Vanguardia heroica"] = {
59506,
60966,
},
["Chillido de los Altonato"] = {
59514,
70512,
101412,
},
["Salpicadura"] = {
59516,
78542,
96124,
107030,
114066,
116004,
133825,
141357,
160802,
171394,
175310,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
207667,
216118,
222475,
241393,
241394,
247834,
247838,
247839,
265326,
277407,
277448,
284215,
289540,
289541,
289543,
289544,
289545,
289546,
299792,
326672,
378979,
391230,
395878,
397886,
417843,
441256,
441259,
453100,
456912,
1220877,
1220881,
1258121,
1280427,
},
["Ignore Shadow/Nature School Absorb"] = {
59531,
},
["Abandonar pasajeros en poli"] = {
59532,
},
["Filtro de pantalla de Naz'anak"] = {
59533,
},
["Efecto de Vanguardia heroica"] = {
59534,
60967,
},
["Transport Ship UD FX"] = {
59546,
},
["Whirlwind Visual"] = {
59551,
},
["Summon Airship"] = {
59552,
59780,
},
["Pedir nave"] = {
59554,
59781,
},
["Cancelar Inmunidad a Aturdir"] = {
59556,
},
["Sanación periódica de cataplasma telúrica"] = {
59557,
},
["Summon Airship, Cooldown"] = {
59558,
},
["Cosmetic - Breath Bubbles"] = {
59562,
},
["Esperando al bombero"] = {
59563,
59779,
},
["Invocar abominación reanimada"] = {
59565,
},
["Draco azur"] = {
59567,
},
["Draco azul"] = {
59568,
},
["Draco bronce"] = {
59569,
},
["Draco rojo"] = {
59570,
},
["Draco Crepuscular"] = {
59571,
},
["Oso polar negro"] = {
59572,
},
["Oso polar marrón"] = {
59573,
},
["Cinturón de escarcha salvaje"] = {
59582,
},
["Brazales de escarcha salvaje"] = {
59583,
},
["Sobrehombros de escarcha salvaje"] = {
59584,
},
["Botas de escarcha salvaje"] = {
59585,
},
["Guantes de escarcha salvaje"] = {
59586,
},
["Toga de escarcha salvaje"] = {
59587,
},
["Leotardos de escarcha salvaje"] = {
59588,
},
["Cogulla de escarcha salvaje"] = {
59589,
},
["Assign Ghoul Kill Credit to Master"] = {
59590,
},
["Entrar en saltarrobot de Cadenas"] = {
59592,
},
["Saltarrobot de Cadenas"] = {
59593,
},
["Icecrown Bomber - Bindsight, Opening"] = {
59595,
},
["Cohete antiaéreo"] = {
59622,
59624,
60287,
61496,
62359,
62363,
64979,
88669,
92443,
459838,
},
["Misil con activador antiaéreo"] = {
59623,
62362,
},
["Magia negra"] = {
59625,
59626,
59630,
},
["Furia de las mareas"] = {
59629,
59631,
},
["Elixir de Los Bajos Fondos"] = {
59640,
59645,
59831,
59843,
},
["King of the Mountain: Horde Battle Standard State"] = {
59642,
},
["Plantar confalón de batalla de la Horda"] = {
59643,
},
["Crear líquido de espina pustulosa"] = {
59648,
},
["Icecrown Bomber - Cloak Dome Bunny"] = {
59649,
},
["Draco negro"] = {
59650,
},
["Visión infraverde"] = {
59651,
61352,
},
["Inside Cloak Dome"] = {
59652,
},
["Entrar en saltarrobot de Bombatruenos"] = {
59654,
},
["Neutralizar peste"] = {
59655,
},
["Saltarrobot de Bombatrueno"] = {
59656,
},
["Valor Argenta"] = {
59657,
},
["Heroísmo Argenta"] = {
59658,
},
["Dosis neutralizadora aplicada"] = {
59659,
},
["Inside Cloak Dome, Individual"] = {
59660,
},
["Icecrown Purple Beam"] = {
59661,
},
["Potenciamiento Friomortal"] = {
59663,
},
["¡Fuera de Ymirheim!"] = {
59664,
},
["Aparición de vórtice"] = {
59670,
},
["Residuo de El Nexo"] = {
59675,
},
["Residuo de oscuridad"] = {
59676,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["Bomba de relojería que hace tic tac"] = {
59686,
60227,
79726,
79727,
141600,
141601,
141602,
141604,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["Ira profana"] = {
59694,
69053,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Cloak Dome Enter Trap"] = {
59718,
},
["Dolor de despedida"] = {
59723,
},
["Demoledor reformado"] = {
59724,
},
["Retrieve Data Credit"] = {
59728,
},
["Corromper huevo"] = {
59729,
326910,
},
["+13 en pesca"] = {
59731,
},
["Velocidad doble"] = {
59737,
154616,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["Púa de tierra"] = {
59750,
81361,
142481,
169317,
213509,
257192,
257193,
257195,
261673,
275822,
275823,
302277,
302278,
302281,
381358,
381360,
381361,
381362,
},
["Invocar cría de la Plaga"] = {
59751,
},
["Lucha por la supervivencia"] = {
59752,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["Transfusión de runa"] = {
59754,
194679,
208339,
},
["Furia Corazón Frenético"] = {
59755,
59818,
59821,
},
["Canto de Sylvanas"] = {
59756,
85874,
},
["Figurilla: cangrejo monarca"] = {
59757,
59759,
},
["Teletransporte a: Cementerio de la Fortaleza"] = {
59760,
},
["Teletransporte a: El Anillo Sumergido"] = {
59762,
},
["Teletransporte a: Templo Quebrado"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["Teletransporte a: zona de aterrizaje de la Horda"] = {
59765,
},
["Teletransporte a: Cementerio Fábrica Chispa Occidental"] = {
59766,
},
["Teletransporte a: Cementerio Fábrica Chispa Oriental"] = {
59767,
},
["Teletransporte a: zona de aterrizaje de la Alianza"] = {
59769,
},
["Inscripción de triunfo"] = {
59771,
},
["Inscripción de dominancia"] = {
59773,
},
["Propiedad de Oráculo"] = {
59776,
},
["Arcanum de triunfo"] = {
59777,
},
["Arcanum de dominancia"] = {
59778,
59784,
},
["Invocando efecto de piedra"] = {
59782,
},
["Mamut de guerra negro"] = {
59785,
59788,
},
["Abluciones del Oráculo"] = {
59787,
59789,
},
["Mamut lanudo"] = {
59791,
59793,
},
["Mamut de hielo"] = {
59797,
59799,
},
["Gran mamut de hielo"] = {
59802,
59804,
61469,
61470,
},
["Abluciones"] = {
59812,
59813,
96370,
},
["Ablución"] = {
59814,
59815,
},
["Golpe en el corazón eliminado"] = {
59816,
},
["Drenado"] = {
59820,
89350,
146639,
225247,
246046,
247785,
248941,
253552,
291530,
293028,
294980,
302333,
319735,
321355,
322695,
323878,
324004,
325448,
329307,
338215,
352911,
360931,
429843,
1237046,
1238013,
1244463,
1268827,
1269141,
},
["Zumbaespada"] = {
59830,
182395,
},
["Enganchado"] = {
59832,
236145,
269032,
},
["Paso de ciclón"] = {
59838,
59892,
},
["Cloak Dome Bunny Visual"] = {
59862,
},
["Puntos de honor +25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Event Timer Buff"] = {
59872,
},
["Beneficio de temporizador fluido"] = {
59873,
},
["Cauldron Event Failed"] = {
59874,
},
["Cauldron Event Complete"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["Carga supresiva"] = {
59880,
},
["Arrojar lanza"] = {
59894,
137673,
215185,
215187,
243554,
259603,
259608,
259609,
268378,
268795,
316779,
1255964,
1280665,
1317426,
},
["Llamada del aire"] = {
59898,
89630,
},
["Efecto de portal: Cavernas del Tiempo"] = {
59901,
282905,
},
["Mano presta de justicia"] = {
59906,
59913,
},
["Ebon Blade Marker Visual"] = {
59908,
},
["Invocar esbirros"] = {
59910,
87366,
87367,
165583,
165584,
165585,
165587,
165589,
165591,
1277644,
1277691,
1277692,
1277754,
1277756,
1277770,
},
["Ojo de la bestia exigente"] = {
59914,
59915,
},
["Invocar transporte de la Horda"] = {
59918,
},
["Ebon Blade Marker Periodic"] = {
59919,
},
["Summon Barricade A"] = {
59922,
},
["Summon Barricade B"] = {
59923,
},
["Summon Barricade C"] = {
59924,
},
["Construir barricada"] = {
59925,
372742,
},
["Cuero boreal"] = {
59926,
64661,
},
["Inscripción de la tormenta"] = {
59927,
},
["Inscripción del risco"] = {
59928,
},
["Inscripción del hacha"] = {
59929,
},
["Inscripción del pináculo"] = {
59932,
},
["Inscripción del hacha superior"] = {
59934,
},
["Invocar trol fétido"] = {
59935,
59938,
59939,
59940,
59943,
},
["Inscripción del risco superior"] = {
59936,
},
["Inscripción de la tormenta superior"] = {
59937,
},
["Inscripción del pináculo superior"] = {
59941,
},
["Portaestandarte de la Plaga"] = {
59942,
},
["Arcanum del alma helada"] = {
59944,
},
["Arcanum de amparo tóxico"] = {
59945,
},
["Arcanum de la sombra huida"] = {
59946,
},
["Arcanum de la luna eclipsada"] = {
59947,
},
["Arcanum del alma de la llama"] = {
59948,
},
["Comprobar color de draco"] = {
59949,
},
["Mind Trick: Chains - Left Hand"] = {
59951,
},
["Mind Trick: Chains - Right Hand"] = {
59952,
},
["Baraja de Magos"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["Arcanum de tormento"] = {
59954,
},
["Arcanum del adepto protector"] = {
59955,
},
["Arcanum de alivio de gozo"] = {
59960,
},
["Protodraco rojo"] = {
59961,
},
["Baraja de Demonios"] = {
59962,
59964,
59966,
59967,
59968,
92244,
},
["Arcanum de misterios ardientes"] = {
59970,
},
["Protodraco negro"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["Las Escuelas de la Magia Arcana: Maestría"] = {
59983,
},
["Protodraco azul"] = {
59996,
},
["Protodraco Tiempo Perdido"] = {
60002,
},
["Protodraco apestado"] = {
60021,
},
["Despejar Pinchar"] = {
60022,
},
["Aura de estandarte de la Plaga"] = {
60023,
},
["Protodraco violeta"] = {
60024,
},
["Draco albino"] = {
60025,
},
["Humo"] = {
60034,
167729,
174149,
243049,
250356,
260159,
288373,
382436,
441247,
},
["Teletransporte: Dalaran a Conquista del Invierno"] = {
60035,
},
["Runa de distorsión"] = {
60036,
},
["Assign Skeleton Kill Credit to Master"] = {
60039,
},
["Assign Geist Kill Credit to Master"] = {
60041,
},
["Cosmetic - Wintergrasp Victory Aura"] = {
60044,
},
["Medalla al valor de la Primera Guerra"] = {
60054,
194625,
},
["Invocar necrófago calado de peste"] = {
60055,
},
["Invocar necrófago arrasador"] = {
60056,
},
["Invocar peste viviente"] = {
60058,
},
["Salpicadura verde enorme"] = {
60059,
},
["Cabeza en las nubes"] = {
60060,
},
["Flujo del tiempo"] = {
60061,
234786,
336636,
382268,
},
["¡Es el momento!"] = {
60063,
60064,
101291,
101292,
127923,
127924,
194626,
194627,
},
["Estandarte, Horda"] = {
60070,
},
["Choque de tiempo"] = {
60076,
},
["Salud compartida de vehículo-torreta"] = {
60078,
},
["Disparar SGM-3"] = {
60079,
},
["Cosmetic - Explosion (Target)"] = {
60080,
},
["Campo humidificador de la Plaga"] = {
60082,
},
["El velo de sombras"] = {
60084,
},
["Spear Trigger"] = {
60088,
},
["Explosión demoníaca"] = {
60094,
168986,
168987,
175891,
175892,
183199,
},
["Demonic Blast Trigger"] = {
60095,
},
["Invocar grifo prestado"] = {
60099,
},
["Pistola de dardos de fuego"] = {
60100,
},
["Volar sala"] = {
60101,
},
["Latigazo de lava"] = {
60103,
65974,
78146,
105792,
146475,
147093,
209914,
218170,
295574,
404426,
407055,
420285,
1249149,
},
["Apretón de la oscuridad"] = {
60104,
60105,
},
["Especias viejas"] = {
60106,
},
["Grifo prestado"] = {
60107,
64681,
64749,
},
["Kill Credit South"] = {
60111,
},
["Kill Credit Central"] = {
60112,
},
["Oso marrón acorazado"] = {
60114,
60116,
},
["Kill Credit North"] = {
60115,
},
["Kill Credit Northwest"] = {
60117,
},
["Oso de guerra negro"] = {
60118,
60119,
},
["Invocar jinete del viento prestado"] = {
60120,
},
["Maldición ancestral"] = {
60121,
314337,
314390,
315025,
315083,
316334,
316349,
316358,
316362,
},
["Especias de bebé"] = {
60122,
},
["Send Hate"] = {
60124,
},
["Send Hate Aura"] = {
60125,
},
["Crear riendas de grifo prestado"] = {
60126,
},
["Loaned Gryphon Reins Force Cast"] = {
60127,
},
["Crear riendas de jinete del viento prestado"] = {
60128,
},
["Loaned Wind Rider Reins Force Cast"] = {
60129,
},
["Crítico de Golpe de la Plaga aumentado"] = {
60130,
},
["Oblit/Scourge Strike Runic Power Up"] = {
60132,
},
["Aumento de duración ligada al hielo"] = {
60133,
},
["Scourge/Oblit Crit Up"] = {
60134,
},
["Coste de Flor de vida reducido"] = {
60135,
},
["Gran mamut de caravana"] = {
60136,
60140,
},
["Aumento de Toque de sanación"] = {
60137,
},
["Daño de Enjambre de insectos"] = {
60138,
},
["Crítico de Fuego estelar/Cólera"] = {
60139,
},
["Duración de Destripar/Daño de Lacerar"] = {
60141,
},
["Aumento de duración de Piel de corteza"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["Velocidad de ataque de la víbora"] = {
60144,
},
["Gema abalorio de maná"] = {
60145,
},
["Porcentaje de daño con golpe crítico"] = {
60146,
},
["Probabilidad de crítico de Choque Sagrado"] = {
60147,
},
["Reducción de coste de Luz Sagrada"] = {
60148,
},
["Propulsión de Martillo del honrado"] = {
60149,
},
["Duración de Protección divina"] = {
60150,
},
["Estandarte, lateral, Horda"] = {
60151,
},
["Daño de Tormenta divina"] = {
60152,
},
["Reducción del tiempo de reutilización de Sentencia"] = {
60153,
},
["Rebote de Rezo de alivio"] = {
60154,
},
["Reducción del coste de Sanar"] = {
60155,
},
["Reducción de coste de Explosión mental"] = {
60156,
},
["Crítico de Palabra de las Sombras: muerte"] = {
60157,
},
["Estandarte, Alianza"] = {
60161,
},
["Aumentar daño de Ruptura"] = {
60162,
},
["Movimientos de combo más baratos"] = {
60163,
},
["Lightning Bolt Crit Mana Back"] = {
60164,
},
["Lava Burst Bonus Crit Damage"] = {
60165,
},
["Potenciar Escudo de agua"] = {
60166,
},
["Spirit Link Chain Heal Boost"] = {
60167,
},
["Potenciar Escudo de relámpagos"] = {
60168,
},
["Aceleración de celeridad de Aluvión"] = {
60169,
},
["Corruption Triggers Crit"] = {
60170,
},
["Bonus de espíritu de Transfusión de vida"] = {
60172,
},
["Más daño de Embate con escudo"] = {
60173,
},
["Aumento de daño de Golpe mortal y Sed de sangre"] = {
60174,
},
["Duración de Muro de escudo"] = {
60175,
},
["Reducción de coste de sangrado"] = {
60176,
},
["Hambre de sangre"] = {
60177,
320717,
},
["Teletransportar atacantes"] = {
60178,
},
["Resuelto"] = {
60180,
234793,
431868,
},
["Corriente Arcana"] = {
60181,
60204,
},
["Furia elemental"] = {
60188,
172869,
343190,
1249539,
},
["Estandarte, lateral, Alianza"] = {
60189,
},
["Ver Invisibilidad"] = {
60194,
60197,
},
["Glifo de no-muerte rúnica"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Reducción de duración de Silencio"] = {
60209,
},
["Control de la Plaga"] = {
60212,
60231,
},
["Invocar transporte de la Alianza"] = {
60213,
},
["Sello del Panteón"] = {
60214,
},
["Talismán de Lavanthor"] = {
60215,
},
["Esencia de delicadez"] = {
60218,
60221,
},
["Portal: <Any>"] = {
60223,
},
["Abriendo portales de la Legión"] = {
60224,
60298,
},
["Toy - Race Car Speed Aura"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["Grandeza"] = {
60235,
68130,
},
["Golpe de emboscador gárgola"] = {
60239,
},
["Naipe de la Luna Negra: Ilusión"] = {
60242,
},
["Loro de sangre Despawn"] = {
60243,
},
["Loro de sangre Despawn Aura"] = {
60244,
},
["Baraja de Prismas"] = {
60245,
},
["Baraja de Nobles"] = {
60255,
},
["Recoger muestra"] = {
60256,
187598,
187663,
302005,
},
["Runa de repulsión"] = {
60258,
},
["Baraja de Caos"] = {
60265,
},
["Baraja de No-muertos"] = {
60276,
},
["Portal mundial de la Legión"] = {
60284,
},
["Portal Collapse"] = {
60285,
},
["Código del defensor"] = {
60286,
},
["Disparo de francotirador"] = {
60288,
65951,
88570,
103621,
103866,
104024,
104384,
104682,
178634,
178640,
203155,
348320,
348321,
},
["Aura de Varimathras"] = {
60289,
},
["Volazj Whisper: Aggro"] = {
60291,
},
["Volazj Whisper: Insanity"] = {
60292,
},
["Volazj Whisper: Slay 01"] = {
60293,
},
["Volazj Whisper: Slay 02"] = {
60294,
},
["Volazj Whisper: Slay 03"] = {
60295,
},
["Volazj Whisper: Death 01"] = {
60296,
},
["Volazj Whisper: Death 02"] = {
60297,
},
["Fragmento de incisivo"] = {
60299,
},
["Piedra de afilar de meteorito"] = {
60301,
60302,
},
["Copy of Green Channeling"] = {
60303,
},
["Combinar esencias"] = {
60304,
381273,
},
["Corazón de un dragón"] = {
60305,
},
["Vestigio de Haldor"] = {
60306,
60307,
},
["Canalizar almas"] = {
60309,
},
["Lanzar masa aviesa"] = {
60310,
},
["Discernimiento oscuro"] = {
60311,
},
["Furia de los cinco grupos"] = {
60313,
60314,
},
["Northrend Non-Heroic Image Channel"] = {
60315,
},
["Northrend Heroic Image Channel"] = {
60316,
},
["Sello de Edward el Extraño"] = {
60317,
},
["Perspicacia de Edward"] = {
60318,
},
["Marca de Norgannon"] = {
60319,
256827,
},
["Pergamino de regreso II"] = {
60336,
},
["Pergamino de regreso III"] = {
60337,
},
["Airship Shield Recently Hit, small"] = {
60339,
},
["Golpes letales"] = {
60341,
441824,
441825,
441827,
455485,
},
["Defensa poderosa"] = {
60343,
},
["Pensamientos poderosos"] = {
60347,
},
["Transmutar: titanio"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Acciones de piloto"] = {
60353,
},
["Elixir de Precisión"] = {
60354,
},
["Elixir de Golpes mortales"] = {
60355,
},
["Elixir de Defensa poderosa"] = {
60356,
},
["Elixir de intelecto poderoso"] = {
60357,
},
["Elixir de Perforar armadura"] = {
60365,
},
["Elixir de Velocidad relámpago"] = {
60366,
},
["Elixir de Pensamientos poderosos"] = {
60367,
},
["Piedra de alquimista mercúrica"] = {
60396,
},
["Piedra de alquimista indestructible"] = {
60403,
},
["Piedra de alquimista poderosa"] = {
60405,
},
["Corrupción del tiempo"] = {
60422,
60451,
},
["Chopper de mekigeniero"] = {
60424,
60867,
61666,
61667,
114330,
},
["Estado fantasmal"] = {
60426,
195299,
1239978,
},
["Teleport Visual (Legion)"] = {
60427,
},
["Ácido volátil"] = {
60428,
325413,
325415,
325418,
426688,
447471,
},
["Ritual de almas"] = {
60429,
1289045,
1289051,
1289056,
1289068,
1292466,
1293196,
1293198,
},
["Tañido siniestro"] = {
60436,
60437,
},
["Zona de llamas azules"] = {
60438,
},
["Sombra de Loatheb"] = {
60439,
},
["Insignia de bandido"] = {
60442,
60443,
},
["¡Perdidos!"] = {
60444,
},
["Lanzar moneda"] = {
60450,
81273,
84309,
84766,
118497,
138170,
145552,
173930,
177475,
238566,
},
["Tirion destroza corazón"] = {
60456,
},
["¡Prueba suerte!"] = {
60458,
60476,
},
["See Cloaked Alliance Peeps"] = {
60462,
},
["See Cloaked Horde Peeps"] = {
60463,
},
["Cloaked Alliance Peeps"] = {
60464,
},
["Cloaked Peeps Visual"] = {
60469,
},
["Escrito sobre fenómenos Arcanos"] = {
60471,
},
["Ascua de forja"] = {
60473,
60479,
},
["Salir del portal"] = {
60474,
},
["Marca del prisionero de guerra"] = {
60480,
},
["Cloaked Horde Peeps"] = {
60481,
},
["Péndulo de corrientes telúricas"] = {
60482,
60483,
},
["Explosión de corazón"] = {
60484,
},
["Ilustración del Alma de dragón"] = {
60485,
60486,
},
["Extracto de poder de nigromante"] = {
60487,
60488,
},
["Trabajo de pintura de la Horda"] = {
60489,
},
["Abrazo de la araña"] = {
60490,
60492,
},
["Trabajo de pintura de la Alianza"] = {
60491,
},
["Maldición de muerte"] = {
60493,
60494,
},
["Lanzar cabeza de Putress"] = {
60496,
61219,
},
["Cabeza de Putress aislada"] = {
60497,
60498,
},
["Agonía del cultor caído"] = {
60504,
},
["Furia del cultor caído"] = {
60505,
},
["Sangre del cultor caído"] = {
60506,
},
["Fuerza de Wrynn"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["Conservador de almas"] = {
60510,
},
["Teletransporte en masa superior"] = {
60516,
61225,
61239,
82104,
87999,
243495,
243496,
},
["Dije de divinidad trol"] = {
60517,
},
["Tocado por un trol"] = {
60518,
},
["Chispa de vida"] = {
60519,
60520,
142676,
142694,
142695,
144876,
394552,
396306,
443176,
443177,
},
["Dije alado"] = {
60521,
},
["Alexstrasza: susurro"] = {
60522,
},
["Onda expansiva de bomba"] = {
60523,
},
["Figurilla de dragón majestuosa"] = {
60524,
60525,
},
["Cristales de hielo vivos"] = {
60526,
},
["Flujo de esencia"] = {
60527,
},
["Vara de succión"] = {
60528,
},
["Talismán de previsión"] = {
60529,
60530,
},
["Crear materia oscura"] = {
60531,
},
["Efectos de Explosión de corazón"] = {
60532,
},
["Coger"] = {
60533,
224108,
259037,
},
["Furia del Rey Exánime"] = {
60536,
},
["Alma de los muertos"] = {
60537,
60538,
},
["Sapphiron Achievement Check"] = {
60539,
},
["Apretón encadenado"] = {
60540,
},
["Muerte instantánea de zelote seleccionado"] = {
60541,
},
["Venganza de Koltira"] = {
60545,
},
["Rayo de invocar a mensajero oscuro"] = {
60561,
},
["Invocar a mensajero oscuro"] = {
60563,
},
["Summoning Stone Force Cast"] = {
60578,
},
["Summon Bunny"] = {
60579,
153766,
158465,
159082,
},
["Bajo encantamiento"] = {
60580,
303631,
303632,
},
["Portal Effect: Shadow Vault Escape"] = {
60585,
},
["Estocada con lanza vengativa"] = {
60586,
},
["Golpe fatal"] = {
60587,
60881,
138334,
142990,
1259197,
1265090,
},
["Añublo corruptor"] = {
60588,
},
["Recently Impaled Marker"] = {
60592,
},
["Recently Impaled Marker Clear"] = {
60594,
},
["Battle at Valhalas: Thane Banahogg's Leap Effect"] = {
60595,
},
["Low Health Trigger"] = {
60596,
},
["Brann Achivement FAIL!"] = {
60598,
},
["Brazales de escamas de escarcha"] = {
60599,
},
["Casco de escamas de escarcha"] = {
60600,
},
["Leotardos de escamas de escarcha oscuros"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["Eyectar pasajero 1"] = {
60603,
64629,
68183,
77946,
80743,
105372,
125681,
130861,
259104,
452050,
1218980,
},
["Coraza de escamas de escarcha oscura"] = {
60604,
},
["Apisonadragones"] = {
60605,
},
["Guardamuñecas de contrahielo"] = {
60607,
},
["Yelmo de contrahielo"] = {
60608,
},
["Leotardos de contrahielo oscuros"] = {
60611,
},
["Dalaran - Sewer Arena - Team Green Death Aura"] = {
60612,
},
["Coselete de contrahielo oscuro"] = {
60613,
},
["Dalaran - Sewer Arena - Team Gold Death Aura"] = {
60614,
},
["Aplastabichos"] = {
60620,
},
["Potencia superior"] = {
60621,
},
["Brazales nerubianos"] = {
60622,
},
["Yelmo nerubiano"] = {
60624,
},
["Dalaran - Sewer Arena - Death Auras Maxed Out"] = {
60625,
},
["Golpe necrótico"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
352848,
},
["Leotardos nerubianos oscuros"] = {
60627,
},
["Pechera nerubiana oscura"] = {
60629,
},
["Caminahielos escamados"] = {
60630,
},
["Capa de Vientos violentos"] = {
60631,
},
["Capa de asediador de hielo"] = {
60637,
},
["Venganza del crepúsculo"] = {
60639,
},
["Manteo de pellejo nerubiano durable"] = {
60640,
},
["Bolsa de bolsillos infinitos"] = {
60643,
},
["Golpe de muerte"] = {
60644,
},
["Coraza de navajazo"] = {
60649,
},
["Sello de titanio de Dalaran"] = {
60650,
},
["Bufas virulentas"] = {
60651,
},
["Brazales aterraáguilas"] = {
60652,
},
["Cancelar aura de Montar sobre vehículo"] = {
60654,
},
["Caperuza de choque nocturno"] = {
60655,
},
["Faja de choque nocturno"] = {
60658,
},
["Leotardos de golpes viscerales"] = {
60660,
},
["Guanteletes de espuma de mar"] = {
60665,
},
["Escarpines de jormescama"] = {
60666,
},
["Triturador"] = {
60668,
188235,
375420,
445861,
},
["Coraza Escama Salvaje"] = {
60669,
},
["Bufas de cuerno puro"] = {
60671,
},
["Icecrown Bomber. Airship Shield, on self"] = {
60674,
},
["Mordedura de peste"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["Crear tesis"] = {
60679,
60680,
60681,
},
["Ráfaga hedionda"] = {
60684,
},
["Masacre"] = {
60691,
82848,
206315,
281001,
320013,
320455,
320456,
323785,
330049,
330068,
330077,
330089,
330116,
330137,
330138,
330263,
333111,
336163,
336164,
339326,
1245453,
1245455,
},
["Estadísticas potentes"] = {
60692,
60694,
},
["Máscara facial de eviscerador"] = {
60697,
},
["Hombreras de eviscerador"] = {
60702,
},
["Coselete de eviscerador"] = {
60703,
},
["Ataduras de eviscerador"] = {
60704,
},
["Guanteletes de eviscerador"] = {
60705,
},
["Guardarrenes de eviscerador"] = {
60706,
},
["Potencia excelente"] = {
60707,
},
["Debilitar armadura"] = {
60708,
},
["MOTI, Redux: Past You's Whisper to Controller - Random"] = {
60709,
},
["Musleras de eviscerador"] = {
60711,
},
["Botines de eviscerador"] = {
60712,
},
["Visual: Grab On"] = {
60713,
},
["Poder con hechizos poderoso"] = {
60714,
},
["Protegecabezas encapotado"] = {
60715,
},
["Bufas encapotadas"] = {
60716,
},
["Coselete encapotado"] = {
60718,
},
["Brazales encapotados"] = {
60720,
},
["Manijas encapotadas"] = {
60721,
},
["Cinturón encapotado"] = {
60723,
},
["Leotardos encapotados"] = {
60725,
},
["Botas encapotadas"] = {
60727,
},
["Yelmo Flechapresta"] = {
60728,
},
["Guardahombros Flechapresta"] = {
60729,
},
["Camisote Flechapresta"] = {
60730,
},
["Brazales Flechapresta"] = {
60731,
},
["Guanteletes Flechapresta"] = {
60732,
},
["Cinturón Flechapresta"] = {
60734,
},
["Leotardos Flechapresta"] = {
60735,
},
["Botas Flechapresta"] = {
60737,
},
["Corona de Tormentero"] = {
60743,
},
["Sobrehombros de Tormentero"] = {
60746,
},
["Camisote de Tormentero"] = {
60747,
},
["Guardamuñecas de Tormentero"] = {
60748,
},
["Puños de Tormentero"] = {
60749,
},
["Cinturón de Tormentero"] = {
60750,
},
["Musleras de Tormentero"] = {
60751,
},
["Apisonadoras de Tormentero"] = {
60752,
},
["Send hate to unit"] = {
60753,
},
["Musleras de mutilación gigante"] = {
60754,
},
["Brazales de mutilación gigante"] = {
60755,
},
["Coraza del aparecido"] = {
60756,
},
["Botas del aparecido"] = {
60757,
},
["Bufas de tejido de trol"] = {
60758,
},
["Faja de tejido de trol"] = {
60759,
},
["Musleras dadoras de tierra"] = {
60760,
},
["Botas dadoras de tierra"] = {
60761,
},
["Poder con hechizos excelente"] = {
60767,
},
["Saltar al sur"] = {
60783,
},
["Rescue Craft - Pick up Fallen Pilot"] = {
60784,
60817,
},
["Board Rescue Craft"] = {
60785,
},
["MOTI, Redux: Force Cast to Player of Summon Past You"] = {
60790,
},
["MOTI, Redux: Summon Past You"] = {
60791,
},
["Salto hacia atrás"] = {
60793,
133256,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["Velocidad de mono"] = {
60798,
},
["Invocar equipo de rescate de la Alianza"] = {
60801,
},
["Machaque de mandíbula"] = {
60802,
90908,
435568,
},
["Eyectar de nave, Alianza"] = {
60805,
},
["MOTI, Redux: Past You's Whisper to Controller - Nozdormu"] = {
60807,
},
["Boarded Rescue Craft"] = {
60809,
},
["Visual: Thrust Spear"] = {
60810,
},
["MOTI, Redux: Past You's Whisper to Controller - Farewell"] = {
60811,
},
["MOTI, Redux: Past You's Despawn Timer"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["Eyectar pasajero de nave"] = {
60816,
},
["Crear restos de Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Ligado al alma"] = {
60830,
337466,
337601,
1289798,
1289802,
1295456,
1309987,
1309995,
1312663,
1313196,
1313204,
},
["Restos de Alumeth"] = {
60831,
},
["Gorila de cuerda de juguete"] = {
60832,
},
["Fragor de las Sombras"] = {
60833,
60835,
60848,
60849,
62659,
62660,
63277,
63721,
63722,
65269,
75902,
75903,
79056,
79117,
79118,
82755,
82756,
122744,
122753,
128203,
128205,
129132,
134251,
134260,
138862,
138863,
139312,
139351,
139353,
158819,
158821,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
233217,
236445,
236790,
236792,
236806,
236807,
240015,
240017,
242633,
242635,
242636,
244974,
260306,
260308,
260310,
260311,
260313,
262903,
262904,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
284411,
284412,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["Corredor de cobre de confianza"] = {
60838,
},
["Mystery of the Infinite: Hourglass of Eternity Dies"] = {
60839,
},
["Mystery of the Infinite: Hourglass of Eternity Dies - Quest Fails"] = {
60840,
},
["Exponer armadura"] = {
60842,
158686,
1214733,
},
["Invocar equipo de rescate de la Horda"] = {
60843,
},
["Eyectar de nave, Horda"] = {
60844,
},
["Vial corrosivo"] = {
60846,
313108,
},
["Airship Explodes Sequence"] = {
60852,
},
["Airship Explodes"] = {
60853,
},
["Airship Explodes, BIG"] = {
60855,
},
["Torreta de cohete TF explosivo"] = {
60856,
},
["Drain Soul Visual"] = {
60857,
},
["Airship Explodes, HUGE"] = {
60860,
},
["Airship Explodes with fireball"] = {
60861,
},
["Fly State Visual"] = {
60865,
},
["Embate potente"] = {
60868,
212337,
},
["Golpe aporreador"] = {
60870,
76716,
},
["4000 de Nesingwary"] = {
60874,
},
["Púa dentada"] = {
60876,
},
["WGA Detect Invis"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmetic Enchant Cast"] = {
60888,
},
["Disparo de llamas"] = {
60890,
142449,
468128,
},
["Investigación de alquimia de Rasganorte"] = {
60893,
},
["Portal Effect: Naz'anak Exit"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["Salida terminada"] = {
60918,
},
["Lluvia de rocas"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Preaviso de Aura necrótica"] = {
60929,
},
["Abrasar"] = {
60935,
219589,
219594,
238150,
},
["Estandarte de Abrasar"] = {
60938,
},
["Icecrown Airship - H - Attack - 02b Cannon Explosion, Shield"] = {
60942,
},
["WGA Invis Portal"] = {
60943,
},
["Aura de Disparo de francotirador"] = {
60948,
},
["Cosmetic Fire Cast"] = {
60958,
},
["¡Salta!"] = {
60959,
366479,
466949,
1236831,
1238951,
1239382,
},
["Quest Credit - Bombardment Infantry"] = {
60961,
},
["Montar en cañón de torre"] = {
60962,
},
["See Quest Brann Bronzebeard (TOI)"] = {
60963,
},
["Quest Credit to Player - Bombardment Infantry"] = {
60965,
},
["Montar en vehículo de Conquista del Invierno"] = {
60968,
},
["Alfombra voladora"] = {
60969,
61451,
},
["Alfombra voladora magnífica"] = {
60971,
61309,
},
["Quest Credit - Bombardment Captain"] = {
60972,
},
["Quest Credit to Player - Bombardment Captain"] = {
60973,
},
["Nube agorera"] = {
60977,
60978,
60984,
},
["Quest Credit - Bombardment Gargoyle"] = {
60979,
},
["Quest Credit - Bombardment Frost Wyrm"] = {
60980,
},
["Quest Credit to Player - Bombardment Gargoyle"] = {
60981,
},
["Quest Credit to Player - Bombardment Frost Wyrm"] = {
60982,
},
["Bengala brillante"] = {
60983,
},
["Relámpagos oscuros"] = {
60985,
223939,
223944,
223946,
},
["Medallón de Heroísmo"] = {
60986,
},
["Invocar nube agorera"] = {
60987,
},
["Pretina glacial"] = {
60990,
},
["Toga glacial"] = {
60993,
},
["Zapatillas glaciales"] = {
60994,
},
["Jubón polar"] = {
60996,
},
["Cordón polar"] = {
60997,
},
["Botas polares"] = {
60998,
},
["Coselete de escamas heladas"] = {
60999,
},
["Cinturón de escamas heladas"] = {
61000,
},
["Player Summon Bunny 01"] = {
61001,
},
["Botas de escamas heladas"] = {
61002,
},
["Llave del iris de enfoque"] = {
61003,
},
["Llave heroica del iris de enfoque"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["Coselete Deliriohelado"] = {
61008,
},
["Faja Deliriohelado"] = {
61009,
},
["Botines Deliriohelado"] = {
61010,
},
["Aura de resplandor mejorada"] = {
61011,
},
["Iris abierto"] = {
61012,
},
["Potenciar hojarruna"] = {
61015,
336894,
},
["Hojarruna potenciada"] = {
61016,
},
["Player Summon Bunny 02"] = {
61018,
},
["Corredor de cobre de gasolina"] = {
61021,
},
["Corredor de cobre pesado"] = {
61022,
},
["Alexstrasza's Gift Visual"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Icecrown Airship - H - Attack - Cannon Ball Drop"] = {
61027,
},
["Alexstrasza's Gift Beam"] = {
61028,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Conjunto de trenes de juguete"] = {
61031,
61551,
},
["Rueda de queso añejo de Dalaran envejecido"] = {
61033,
},
["Create Aged Dalaran Sharp"] = {
61034,
},
["Rueda de queso curado de Dalaran"] = {
61035,
},
["Crear queso curado de Dalaran"] = {
61036,
},
["Pan de Dalaran fresco"] = {
61038,
},
["Crear rebanada de pan de Dalaran fresco"] = {
61039,
},
["Dedos de los Malditos"] = {
61040,
},
["Puño brutal"] = {
61041,
},
["Embate mortal"] = {
61042,
1285974,
},
["El levantamiento de Sindragosa"] = {
61043,
},
["Botella de vino tinto de Dalaran"] = {
61045,
},
["Crear copa de vino tinto de Dalaran"] = {
61046,
},
["Botella de vino blanco de Dalaran"] = {
61047,
},
["Crear copa de vino blanco de Dalaran"] = {
61048,
},
["Botella de vino tinto de Dalaran de crianza"] = {
61050,
},
["Crear copa de vino tinto de Dalaran de crianza"] = {
61051,
},
["Tonel de vino blanco de Dalaran"] = {
61052,
},
["Tonel de vino tinto de Dalaran"] = {
61053,
},
["Aura de zona de El Ojo de la Eternidad"] = {
61054,
},
["Invocar arañas osarias"] = {
61055,
61056,
},
["Tonel de vino tinto de Dalaran de crianza"] = {
61057,
},
["Botella de gran vino tinto de Dalaran"] = {
61063,
},
["Crear copa de gran vino tinto de Dalaran"] = {
61064,
},
["Tonel de gran vino tinto de Dalaran"] = {
61067,
},
["Puntapié pútrido"] = {
61080,
},
["Espíritus de los condenados"] = {
61082,
126420,
},
["Arthas 1 Forcecast"] = {
61083,
},
["Invocar hojarruna bailarina"] = {
61086,
},
["Horda de zombis"] = {
61088,
61089,
61098,
61099,
},
["Luchar contra el fuego"] = {
61093,
},
["Deflagración de peste"] = {
61095,
73079,
78367,
194425,
},
["Encarnación"] = {
61097,
61108,
117679,
412761,
421830,
421831,
431905,
},
["Muertes confirmadas"] = {
61100,
},
["Corazón perforado"] = {
61101,
},
["Mecanopatada"] = {
61110,
65071,
133169,
},
["Pierced Heart Dummy"] = {
61113,
},
["Arthas Despawn"] = {
61114,
},
["Planchazo"] = {
61115,
125384,
130677,
131089,
146450,
146458,
256500,
256502,
},
["Inscripción del hacha de maestro"] = {
61117,
},
["Inscripción del risco de maestro"] = {
61118,
},
["Inscripción del pináculo de maestro"] = {
61119,
},
["Inscripción de la tormenta de maestro"] = {
61120,
},
["Desaparición de Brann"] = {
61121,
},
["Ingerir"] = {
61123,
61124,
},
["Aliento de añublo"] = {
61125,
1301070,
},
["Explosión de añublo"] = {
61126,
},
["Muertes informadas"] = {
61127,
},
["Caperuza de cultor"] = {
61131,
},
["Puntapié"] = {
61133,
222476,
223396,
255996,
256624,
257056,
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1224287,
1224289,
1235283,
1248683,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["Golpe cortante enloquecido"] = {
61143,
},
["Lluvia ámbar"] = {
61145,
61147,
61149,
61150,
61153,
},
["Summon Airship, Long"] = {
61151,
61152,
},
["Crear marca de honor de la Playa de los Ancestros (perdedor)"] = {
61159,
},
["Crear marca de honor de la Playa de los Ancestros (ganador)"] = {
61160,
},
["Golpe sepultador"] = {
61162,
},
["Icefang Prep Aura"] = {
61169,
},
["Ardiente"] = {
61171,
70087,
72839,
86426,
98950,
99029,
160719,
},
["Extinguir fuego"] = {
61172,
78369,
115882,
119443,
},
["Intento de extinguir fuego"] = {
61173,
},
["Escurrir"] = {
61174,
191556,
191557,
214548,
214549,
214550,
},
["Bombardero asesinado"] = {
61176,
},
["Periodic Proto-Landing Z"] = {
61179,
},
["Begin Approach Z"] = {
61180,
},
["Sobrecarga de añublo"] = {
61181,
},
["Repulsión"] = {
61182,
206860,
214022,
216682,
217808,
439527,
1319824,
},
["Ráfaga de velocidad - permanente"] = {
61183,
},
["Mordedura helada"] = {
61185,
61186,
},
["Stun (Permanent)"] = {
61204,
74653,
157416,
},
["Tiempo de reutilización: criatura especial 1 (7 s)"] = {
61207,
},
["Fjorn's Anvil - Quest Invisibility 3"] = {
61208,
},
["Fjorn's Anvil - See Quest Invisibility 3"] = {
61209,
},
["Agro del disco de alineación"] = {
61210,
},
["Chillido de hielo"] = {
61211,
61881,
},
["Complete Strand of the Ancients Daily Quest"] = {
61213,
},
["Snorri Casts - See Quest Invisibility 3"] = {
61218,
},
["Snorri See Invis Delay"] = {
61226,
},
["Grifo nevado acorazado"] = {
61229,
},
["Jinete del viento azul acorazado"] = {
61230,
},
["Portal Opened Visual"] = {
61236,
},
["Invocar garfacielo del Reposo del Dragón"] = {
61240,
},
["Periódico de Paseo en garfacielo del Reposo del Dragón"] = {
61244,
},
["Paseo en garfacielo del Reposo del Dragón"] = {
61245,
},
["Poción de sanación intravenosa"] = {
61247,
61263,
},
["Poder de Tenebron"] = {
61248,
},
["Reducción de tiempo de reutilización de Estrangular"] = {
61250,
},
["Poder de Vesperon"] = {
61251,
},
["Daño de Amputar"] = {
61252,
},
["En un bombardero"] = {
61253,
},
["Voluntad de Sartharion"] = {
61254,
},
["Reducción de tiempo de reutilización de Trampa"] = {
61255,
},
["Regeneración de enfoque aumentada"] = {
61256,
},
["Devolución de poder rúnico al frenar/enraizar"] = {
61257,
},
["Devolución rúnica"] = {
61258,
},
["Quest Credit to Player - War Machine"] = {
61259,
},
["Regeneración de salud intravenosa"] = {
61267,
},
["War Machine Explodes Sequence"] = {
61270,
},
["Arcanum de Gladiador indómito"] = {
61271,
},
["Némesis de Alto Señor"] = {
61280,
},
["Órdenes de vuelo"] = {
61281,
},
["¡Misión cumplida!"] = {
61282,
},
["Bajar genérico/Cancelar cambio de forma"] = {
61286,
105381,
},
["Scriptcast Drake-Summon"] = {
61287,
},
["Escoba prestada"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["Protodraco verde"] = {
61294,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["NPC Cloak"] = {
61297,
68604,
},
["Descubrir"] = {
61298,
68608,
284085,
},
["Tiempo de reutilización global"] = {
61304,
337502,
},
["Distintivo de mención del Kirin Tor"] = {
61306,
},
["Distintivo de mención del Reposo del Dragón"] = {
61308,
},
["Distintivo de mención de la Cruzada Argenta"] = {
61311,
},
["Distintivo de mención de la Espada de Ébano"] = {
61312,
420223,
},
["Cargador de cohete de emergencia"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Golpe con Ráfaga de lava aumentado"] = {
61318,
},
["Jokkum Scriptcast"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Objeto: sanación de Choque Sagrado aumentada"] = {
61322,
},
["Daño de escudo del honrado"] = {
61323,
},
["Ráfaga de lava aumentada"] = {
61325,
},
["Forcecast Brann Phase Removal"] = {
61327,
},
["Potencia de combate"] = {
61329,
},
["Chispa de yelmo gigantesco"] = {
61333,
},
["Chispa de yelmo extragrande"] = {
61334,
},
["Disenchant Visual"] = {
61335,
88962,
},
["Brebaje de Corazón Frenético"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["Dominar"] = {
61343,
133774,
351758,
387606,
395102,
396275,
},
["Dominado"] = {
61344,
165225,
165230,
248597,
278985,
280840,
338300,
360371,
360659,
361333,
364481,
364577,
364912,
470350,
470814,
},
["Forcecast World Phase 2"] = {
61347,
},
["Prole de estornino"] = {
61348,
},
["Prole de estornino blanca"] = {
61349,
},
["Cría de protodraco"] = {
61350,
},
["Prole de cobra"] = {
61351,
},
["A veces tus críticos sanan"] = {
61356,
},
["Pengu"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["Teletransporte a la Cámara de Relámpagos"] = {
61361,
},
["Crear esquirla de siemprescarcha"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Waiting for Airship, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["Machaque cargado"] = {
61380,
209495,
224570,
297254,
297256,
297430,
400777,
405825,
408403,
},
["Estado de misil de hielo"] = {
61392,
},
["See Hodir's Spear Primer"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Enseñar facultad"] = {
61414,
},
["Cascada de pétalos de ébano"] = {
61415,
},
["Matar vigías"] = {
61416,
},
["Efecto de portal: El Salón Púrpura"] = {
61419,
134619,
},
["Efecto de portal: La Ciudadela Violeta"] = {
61420,
},
["Fundición"] = {
61422,
88424,
312692,
332413,
450297,
450308,
450318,
},
["Paseo en mamut"] = {
61423,
122730,
},
["Mamut de tundra de viajero"] = {
61424,
61425,
61447,
},
["Espíritu infinito"] = {
61426,
},
["Velocidad infinita"] = {
61427,
},
["Poder infinito"] = {
61428,
139189,
342370,
1232454,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1252790,
1257586,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["Latido de Nass"] = {
61438,
},
["Pedir a Hakmud que se vaya"] = {
61440,
},
["Pedir a Gnimo que se vaya"] = {
61441,
},
["Pedir a Drix que se vaya"] = {
61449,
},
["Pedir a Mojodishu que se vaya"] = {
61450,
},
["Zombi muere"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Familiar del Kirin Tor"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["Gran mamut de guerra negro"] = {
61465,
61466,
61467,
},
["Mira refractaria de corte de diamante"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Resistencia a la Escarcha aumentada 20"] = {
61477,
},
["Tatjana Dummy"] = {
61484,
},
["Tirion's Gambit Event Credit"] = {
61487,
},
["Copy of Access Control Console"] = {
61488,
},
["Drakuru Despawn Blightblood"] = {
61492,
},
["[DND] First Aid"] = {
61493,
94355,
},
["I'm a Turret (DND)"] = {
61497,
},
["I'm a Shield (DND)"] = {
61498,
},
["I'm a Launcher (DND)"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["Teletransportar al acechador"] = {
61524,
61537,
},
["Invocar mascota de Budd"] = {
61544,
},
["Force Cast Budd PET Summon"] = {
61545,
},
["Golpe malintencionado"] = {
61552,
},
["Machaque con alas"] = {
61554,
},
["Enredador cristalino"] = {
61555,
},
["Enredo"] = {
61556,
169192,
169237,
169240,
169247,
169251,
170124,
170126,
170127,
170132,
180836,
180837,
180838,
182591,
269678,
269679,
269680,
269681,
},
["Invocar enredador cristalino"] = {
61564,
},
["Espíritus de los perdidos"] = {
61571,
},
["Estandarte de la Alianza"] = {
61573,
87214,
133808,
134107,
178686,
178691,
178692,
178693,
1246074,
},
["Estandarte de la Horda"] = {
61574,
70535,
79064,
81679,
82259,
86591,
87093,
133801,
134106,
135871,
178685,
178687,
178688,
178689,
193926,
270445,
1246072,
},
["Martillo Furioso"] = {
61575,
61576,
},
["Lightning Marker Visual"] = {
61585,
},
["Lightning Marker Visual Effect"] = {
61586,
},
["Peste viva"] = {
61587,
},
["Arpón llameante"] = {
61588,
},
["Peste hedionda"] = {
61589,
},
["Alma demoníaca"] = {
61595,
449614,
449801,
449811,
450510,
1239715,
},
["[DND] Throw Axe"] = {
61602,
},
["Bombardero de Harry"] = {
61604,
61605,
},
["Marca de sangre"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["Despejar Tormento del crepúsculo"] = {
61608,
},
["Víbora feroz"] = {
61609,
},
["Al otro lado"] = {
61611,
243894,
243895,
244951,
},
["Invocar tu cadáver"] = {
61612,
},
["Resurrección de Gan'jo"] = {
61613,
},
["Invocar a Tabitha"] = {
61615,
},
["Invocar muerdespalda"] = {
61616,
},
["Resplandor cálido"] = {
61617,
},
["Tentáculos"] = {
61618,
61619,
},
["Corazón sangrante"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Arthas 2 Forcecast"] = {
61626,
},
["Arthas 3 Forcecast"] = {
61627,
},
["Sincronizar nave con torreta"] = {
61629,
},
["Poder con hechizos aumentado 26"] = {
61633,
},
["Teletransporte a zona"] = {
61637,
},
["Loaner Vehicle Speed"] = {
61646,
},
["[DND] Shoot Bow"] = {
61647,
},
["Aspecto del camaleón"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Desaparición de falla"] = {
61665,
},
["Gloria de cruzado"] = {
61671,
},
["Comprobación Z"] = {
61678,
},
["Gran aguante"] = {
61688,
},
["Mirada enfurecedora"] = {
61695,
},
["Golpear huevo del Jardín Noble"] = {
61699,
},
["Puntos de honor +150"] = {
61700,
},
["Camino de sigilo"] = {
61704,
},
["Summon Noblegarden Bunny Waypoint"] = {
61706,
},
["Latido de Malmortis"] = {
61707,
},
["Summon Noblegarden Bunny"] = {
61708,
},
["Summon Noblegarden Bunny Aura"] = {
61709,
},
["Summon Noblegarden Bunny Visual"] = {
61710,
},
["Summon Noblegarden Bunny Controller"] = {
61712,
},
["Summon Noblegarden Bunny Shimmer"] = {
61713,
},
["Traje de conejo"] = {
61716,
},
["Rama en flor"] = {
61717,
},
["Poner huevo del Jardín Noble"] = {
61718,
},
["Noblegarden Lay Noblegarden Egg Aura"] = {
61719,
},
["Meditación reciente"] = {
61720,
},
["Nature Portal State"] = {
61722,
},
["Periódico de conejo primaveral"] = {
61723,
},
["Salto de conejo primaveral"] = {
61724,
},
["Conejo primaveral"] = {
61725,
},
["Spring Rabbit Wander"] = {
61726,
},
["Invocar bebé conejo"] = {
61727,
},
["Conejo primaveral enamorado"] = {
61728,
},
["Proc de amenaza"] = {
61732,
61733,
94466,
94467,
},
["Conejito del Jardín Noble"] = {
61734,
227113,
},
["Decepcionado"] = {
61735,
},
["Invocar flores de bebñe conejo"] = {
61736,
},
["Illidan Kill Credit"] = {
61748,
},
["Illidan Kill Credit Master"] = {
61752,
},
["Jump Get Master's Loc"] = {
61753,
},
["Crear fragmento onírico"] = {
61755,
},
["Carnero"] = {
61757,
287099,
327098,
},
["Atraer pavo"] = {
61767,
},
["El pavo empieza a arder"] = {
61768,
},
["El pavo arde"] = {
61769,
},
["Summon Plump Turkey Bunny"] = {
61771,
},
["Summon Plump Turkey Bunny Aura"] = {
61772,
},
["Pavo cebado"] = {
61773,
},
["Aumento de alcance de Sentencia"] = {
61776,
},
["Garras guadaña"] = {
61778,
},
["Revenge for the Vargul: Challenge Issued Kill Credit"] = {
61779,
},
["Plumas de pavo"] = {
61781,
},
["Festín con pavo"] = {
61784,
},
["Festín con arándanos"] = {
61785,
},
["Festín con batatas"] = {
61786,
},
["Festín con tarta"] = {
61787,
},
["Festín con relleno"] = {
61788,
},
["Pasa una porción"] = {
61789,
},
["Teletransporte de Skadi"] = {
61790,
},
["Encargado de arándanos"] = {
61793,
},
["Encargado de la tarta"] = {
61794,
},
["Encargado del pavo"] = {
61795,
61796,
},
["Encargado de las batatas"] = {
61797,
},
["Puede comer - Arándanos"] = {
61798,
},
["Puede comer - Bizcocho"] = {
61799,
},
["Puede comer - Relleno"] = {
61800,
},
["Puede comer - Pavo"] = {
61801,
},
["Puede comer - Batatas"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["Un plato de arándanos"] = {
61804,
61833,
},
["Un plato de tarta"] = {
61805,
61838,
},
["Un plato de relleno"] = {
61806,
61836,
},
["Un plato de pavo"] = {
61807,
61835,
},
["Un plato de batatas"] = {
61808,
61837,
},
["A la caza del huevo"] = {
61810,
},
["Dozing Aura Delay"] = {
61812,
},
["Atiborrado con pavo"] = {
61813,
66291,
},
["Adormilándose"] = {
61814,
},
["¡Brotad!"] = {
61815,
},
["Culpa mía"] = {
61817,
},
["¡Manacaponeado!"] = {
61819,
61834,
},
["Huevo de colores vivos"] = {
61820,
1216789,
},
["On Plate - Cranberries, Throw Visual"] = {
61821,
},
["On Plate - Turkey, Throw Visual"] = {
61822,
},
["On Plate - Stuffing, Throw Visual"] = {
61823,
},
["On Plate - Sweet Potatoes, Throw Visual"] = {
61824,
},
["On Plate - Pie, Throw Visual"] = {
61825,
},
["On Plate - Eat Visual"] = {
61826,
},
["Rifle the Bodies: Create Magehunter Personal Effects Cover"] = {
61832,
},
["Raciones de arándanos"] = {
61841,
},
["Porción de pavo"] = {
61842,
},
["Raciones de relleno"] = {
61843,
},
["Porción de batatas"] = {
61844,
},
["Porción de tarta"] = {
61845,
},
["El espíritu de compartir"] = {
61849,
},
["Sentar mascota"] = {
61853,
61854,
},
["Osezno de Blizzard"] = {
61855,
},
["Correa de lazo rojo para mascota"] = {
61856,
},
["Correa de Apollo"] = {
61857,
},
["Temple arena 1"] = {
61860,
61861,
},
["Disparar rifle de aire comprimido"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["Comprobación de logro"] = {
61863,
72706,
72830,
72888,
94756,
99763,
101091,
124356,
124979,
125625,
125724,
134232,
139051,
139264,
148305,
178604,
356231,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["Bola flameante"] = {
61864,
61865,
62697,
66878,
},
["[PH] Squirt Gun"] = {
61868,
},
["Calado"] = {
61870,
76721,
82762,
107801,
171061,
215887,
228013,
228209,
231770,
240455,
241511,
283779,
296693,
298107,
299152,
387359,
1282404,
1307352,
},
["Defend the Tree!: Summon Shade of Shadumbra"] = {
61872,
},
["La primavera, la sangre altera"] = {
61875,
},
["Zarcillos de relámpagos"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["Residuo Crepuscular"] = {
61885,
},
["Poder sobrecogedor"] = {
61888,
64637,
90551,
133379,
136913,
137553,
139368,
171480,
189540,
189541,
197432,
201464,
206623,
206657,
206658,
206664,
206665,
206668,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211927,
211934,
219823,
221655,
221656,
228770,
237139,
245404,
266180,
271705,
271711,
282914,
314826,
320780,
320782,
320785,
320786,
329605,
329607,
329831,
336225,
342359,
350146,
351064,
351086,
351108,
353242,
387279,
387283,
389011,
422594,
425017,
425018,
425022,
451024,
452225,
452333,
462813,
1225802,
1228502,
1228506,
1228510,
1270330,
},
["Licuar"] = {
61889,
68392,
98646,
98649,
136479,
265217,
277765,
277986,
321786,
321813,
321814,
321815,
436799,
436800,
440899,
440900,
450518,
452395,
453608,
453609,
},
["Alto voltaje"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
},
["Spirit Particles (green - Base)"] = {
61894,
},
["Almeja blanda"] = {
61898,
},
["Reacción a la fuerza 1"] = {
61899,
88235,
229930,
},
["Golpe de fusión"] = {
61903,
63493,
},
["Random Aggro Periodic (5 sec)"] = {
61906,
},
["Random Aggro Effect"] = {
61907,
},
["Random Aggro Periodic (10 sec)"] = {
61910,
},
["On Plate - Cranberries, Throw Visual, Bounce"] = {
61925,
},
["On Plate - Pie, Throw Visual, Bounce"] = {
61926,
},
["On Plate - Stuffing, Throw Visual, Bounce"] = {
61927,
},
["On Plate - Turkey, Throw Visual, Bounce"] = {
61928,
},
["On Plate - Sweet Potatoes, Throw Visual, Bounce"] = {
61929,
},
["Visión de pavo"] = {
61931,
},
["Lightning Channel Pre-fight Visual"] = {
61942,
},
["Invocar Congelación apresurada"] = {
61970,
61989,
},
["Permanent Feign Death (Drowned + Stunned)"] = {
61971,
},
["Usar cornucopia"] = {
61972,
},
["Runa de poder"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
183158,
230249,
342130,
342172,
},
["Comprobar estado muerte"] = {
61976,
},
["Vestido elegante"] = {
61980,
403604,
1270171,
},
["Asteroide"] = {
61984,
61985,
},
["Cervatillo"] = {
61991,
},
["Corrupción e Inmolar mejorados (actualizado)"] = {
61992,
},
["Traslación mejorada"] = {
61995,
1244340,
},
["Dracohalcón azul"] = {
61996,
},
["Dracohalcón rojo"] = {
61997,
},
["Levantar a aliado"] = {
61999,
461621,
},
["Cuesqui Periódico"] = {
62000,
},
["Cuesqui Pasivo"] = {
62001,
},
["Cuesqui enamorado"] = {
62002,
},
["Black Hole Spawn Visual"] = {
62003,
},
["Corazón roto de Cuesqui"] = {
62004,
},
["Llamapavos"] = {
62012,
},
["Cosmetic - Heartbroken"] = {
62013,
},
["Rastreador de pavos"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["Cargar orbe"] = {
62016,
},
["Colapso"] = {
62018,
248228,
254611,
260218,
260220,
276759,
276764,
276766,
276839,
276850,
276893,
276911,
278125,
278485,
278488,
298160,
298170,
298172,
298173,
298198,
353643,
419758,
420205,
420206,
466695,
466703,
466710,
1279087,
1279088,
1279090,
1279091,
1279093,
1279094,
1279096,
1279097,
1279098,
1279099,
1279120,
1288204,
1288205,
1288259,
},
["Runa de invocación"] = {
62019,
62020,
62273,
215189,
236460,
236461,
236468,
236469,
236705,
236773,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["Aliento profundo"] = {
62022,
86059,
125030,
282499,
290289,
339793,
339794,
353759,
357210,
362010,
362019,
367980,
386509,
405814,
406098,
406227,
406229,
406233,
406247,
408570,
408576,
409026,
409675,
413074,
433874,
449647,
459478,
459479,
1236943,
1247728,
},
["Crujir los nudillos"] = {
62023,
},
["Estirar"] = {
62024,
62032,
},
["Prueba de fuerza 4"] = {
62025,
},
["Edificio de prueba de fuerza"] = {
62026,
},
["Canal de prueba de fuerza"] = {
62027,
},
["Fin de prerrequisito de prueba de fuerza"] = {
62028,
},
["¡Pulmones llenos!"] = {
62029,
},
["Aliento petrificador"] = {
62030,
63980,
80942,
164913,
164914,
164949,
164950,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["¡Mudillos chascados!"] = {
62031,
},
["Frío cortante"] = {
62038,
62039,
62188,
136917,
136991,
136992,
137579,
137580,
166057,
334678,
356666,
356667,
356668,
377056,
413330,
413331,
},
["Muñeca de trapo verde diminuta"] = {
62040,
},
["Holiday - Noblegarden Summon Noblegarden Egg Achievement"] = {
62041,
},
["Midsummer - Ahune - DIES, Achievement"] = {
62043,
},
["Tarta de calabaza"] = {
62044,
66036,
},
["Pavo a fuego lento"] = {
62045,
66037,
},
["Crear pavo entero"] = {
62047,
},
["Ruinalcón Illidari"] = {
62048,
},
["Chatni de arándanos"] = {
62049,
66035,
},
["Relleno de pan de especias"] = {
62050,
66038,
},
["Batata confitada"] = {
62051,
66034,
},
["Elemental de relámpagos pasivo"] = {
62052,
63492,
},
["Piel quebradiza"] = {
62055,
},
["Agarre pétreo"] = {
62056,
62166,
63981,
63985,
64290,
64292,
84593,
377320,
},
["Machaque rúnico"] = {
62057,
62058,
62465,
},
["Aura de montura de vacaciones"] = {
62059,
},
["Montura de vacaciones festiva"] = {
62061,
},
["Montura de vacaciones de la Fiesta de la Cerveza"] = {
62062,
},
["Torre controlada"] = {
62064,
},
["Invocar mula fiel"] = {
62067,
},
["Scare the Guano Out of Them!: Cast Spell 1 On Target's Master"] = {
62068,
},
["Rugido salvaje"] = {
62071,
},
["Animación de resultado de prueba de fuerza"] = {
62072,
},
["Fuegos artificiales de prueba de fuerza, pequeños"] = {
62074,
},
["Fuegos artificiales de prueba de fuerza, medianos"] = {
62075,
},
["Mula de carga"] = {
62076,
255379,
371978,
},
["Fuegos artificiales de prueba de fuerza, grandes"] = {
62077,
},
["Brazales de ciclón demente"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["Prueba de fuerza"] = {
62085,
},
["Test of Strength, Channel Firework, large"] = {
62086,
},
["Astucia de infiltrado"] = {
62088,
},
["Zapatos lustrosos"] = {
62089,
},
["Crear fardo de hierbas benditas"] = {
62090,
},
["Fardo de hierbas benditas"] = {
62092,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 1"] = {
62094,
},
["Salpicadura de Oráculo"] = {
62103,
},
["Cerbatana de To'kini"] = {
62105,
},
["Arriba la cola: Invocar leopardo de escarcha hembra"] = {
62108,
},
["Arriba la cola: Aura"] = {
62109,
},
["Arriba la cola: Maestro de género"] = {
62110,
},
["Dulce sorpresa"] = {
62112,
},
["Force Foul Bear Carcass Sample"] = {
62113,
},
["Flujo de conocimiento"] = {
62114,
},
["Fuerza de los titanes"] = {
62115,
},
["Arriba la cola: Invocar osa Patahielo"] = {
62116,
},
["Arriba la cola: Invocar leopardo de fuerza"] = {
62117,
},
["Arriba la cola: Invocar oso de fuerza"] = {
62118,
},
["Mano de juicio"] = {
62124,
210487,
221710,
247956,
},
["Tocar el Cuerno de Furia Elemental"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["Estrellas"] = {
62134,
},
["Teletrasporte al interior de El Bastión Violeta"] = {
62138,
62139,
},
["Captive Animal: Force Cast from Cage"] = {
62141,
},
["Abrir jaula de animal"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 2"] = {
62145,
},
["Valor impávido"] = {
62146,
},
["Aumenta defensa de Toque helado"] = {
62147,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 3"] = {
62149,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 1"] = {
62150,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 2"] = {
62151,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 3"] = {
62152,
},
["Coaxing the Spirits: Taldan's spirit 1"] = {
62153,
},
["Coaxing the Spirits: Taldan's spirit 2"] = {
62154,
},
["Coaxing the Spirits: Taldan's spirit 3"] = {
62155,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 1"] = {
62156,
},
["Gárgola piel de piedra"] = {
62157,
333118,
},
["Runa de la gárgola piel de piedra"] = {
62158,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 2"] = {
62159,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 3"] = {
62160,
},
["Three Hammers to Break: Villain Aura"] = {
62164,
},
["Validar taxi a Rencor Venenoso"] = {
62167,
},
["Estado del portal de estancia nuevo morado"] = {
62170,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["¡Disparo de cañón!"] = {
62172,
228812,
228815,
431255,
},
["¡Diana!"] = {
62173,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["¡Buen disparo!"] = {
62175,
},
["Botas de desgarrador del viento"] = {
62176,
},
["Leotardos de desgarrador del viento"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["¡Qué pena de disparo!"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["Esmoquin de primavera"] = {
62181,
},
["Activar periódico de orbe de relámpagos"] = {
62184,
},
["Activador de Agujero negro"] = {
62185,
},
["Orbe de relámpagos cargado"] = {
62186,
},
["Aterrizaje"] = {
62187,
168007,
168106,
249569,
286372,
350452,
},
["Invocar agujero negro"] = {
62189,
},
["Call Down the Thunder: Spirit Passenger Aura"] = {
62191,
},
["Cosmetic - Ribbon Trail State Visual"] = {
62192,
101511,
105561,
110643,
120522,
},
["Call Down the Thunder: Spirit Channel"] = {
62193,
},
["Call Down the Thunder: Spirit Explosion"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["Blindaje de titanio"] = {
62201,
62202,
},
["Rayo de sol inestable"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["Fotosíntesis"] = {
62209,
274902,
278185,
278186,
278188,
},
["Nombre de espejo"] = {
62214,
143241,
143242,
283706,
378145,
389246,
},
["Oleadas de maná"] = {
62215,
},
["Despejar Arco eléctrico"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["Cuerda de vórtice"] = {
62232,
},
["Explosión de relámpagos inestable"] = {
62238,
},
["Flujo de Hojabrillante"] = {
62239,
62251,
62252,
62262,
},
["Centella solar"] = {
62240,
62920,
64087,
},
["Campo paralizador"] = {
62241,
63540,
},
["Prisma helado"] = {
62242,
},
["Flujo de Hojabrillante CD"] = {
62255,
},
["Protección de titanes"] = {
62257,
},
["Tiempo de reutilización: criatura especial 1 (2 s)"] = {
62258,
},
["Flujo de Hojabrillante CD 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["Rastreador de diana de tonque"] = {
62265,
},
["Trigger 3 Adds"] = {
62266,
},
["Runa de Muerte"] = {
62269,
63490,
},
["Amplificadores de sanación irrompibles"] = {
62271,
},
["Chispa de Raelorasz"] = {
62272,
},
["Escudo de runas"] = {
62274,
62277,
63489,
63967,
},
["Raíces férreas"] = {
62275,
62282,
62283,
62284,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["Vaina de relámpago"] = {
62276,
},
["Cargador de orbe de relámpagos"] = {
62278,
},
["Participante de diana de tonque"] = {
62280,
},
["Autodestruir objetivo"] = {
62281,
},
["Enjambre de espinas"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["Alquitrán"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Alquitrán pasivo"] = {
62288,
},
["Call Down the Thunder: Spirit Channel Effect"] = {
62291,
},
["Machaque cósmico"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
252630,
252634,
},
["Spotlight (Red)"] = {
62296,
},
["Furia de Hodir"] = {
62297,
62533,
},
["Ataque de prueba"] = {
62298,
},
["Acelerón de velocidad"] = {
62299,
66720,
80794,
87851,
91381,
91387,
98332,
218778,
283309,
348518,
361593,
370445,
421807,
422826,
464478,
466291,
466427,
1258763,
},
["Estado de visualización de Machaque cósmico"] = {
62300,
},
["Montar sobre vehículo (Scales w/ Gear)"] = {
62309,
62455,
65030,
65031,
},
["Call Down the Thunder: Vortex Beam"] = {
62313,
},
["Cosmetic - Abolish Magic (visual only)"] = {
62314,
},
["Escudo rúnico"] = {
62321,
62529,
227594,
227595,
227596,
227597,
227598,
346057,
346097,
},
["Golpe rúnico"] = {
62322,
},
["Disparo de anzuelo"] = {
62323,
355179,
355282,
355283,
472490,
},
["Arremetida baja"] = {
62326,
},
["Rayos rúnicos"] = {
62327,
62445,
199770,
199823,
},
["Runa de Aliviar"] = {
62328,
62446,
},
["Aura de Disparo de anzuelo"] = {
62336,
},
["Corteza petrificada"] = {
62337,
62379,
62933,
164713,
},
["Barrera rúnica"] = {
62338,
280010,
280132,
287976,
287978,
},
["Pasajero cargado"] = {
62340,
},
["Lanza sónica"] = {
62342,
80555,
},
["Puños de piedra"] = {
62344,
162348,
162349,
456438,
},
["Carrera de vapor"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
248783,
},
["Black Hole Target Visual"] = {
62348,
},
["Filete tártaro de huargo"] = {
62350,
},
["Huesos rotos"] = {
62354,
62356,
149537,
157354,
},
["Al rojo vivo"] = {
62373,
62530,
62531,
167398,
192382,
193209,
193210,
195188,
253018,
335099,
343642,
343646,
464538,
},
["Perseguido"] = {
62374,
230383,
284586,
313193,
315043,
346188,
431332,
1225784,
1235030,
1235035,
1237918,
1250947,
1293476,
1296161,
},
["Ariete"] = {
62376,
156643,
156646,
394312,
394313,
},
["Puppet Strings 1"] = {
62377,
},
["Puppet Strings 2"] = {
62378,
},
["Quebradizo"] = {
62382,
119858,
187714,
187716,
187793,
192517,
201523,
214964,
236422,
270063,
374504,
374557,
386744,
386746,
386749,
386752,
396379,
396380,
436578,
436580,
436581,
436582,
462734,
1244248,
1249705,
},
["Inscripción de Gladiador superior"] = {
62384,
},
["Esencia de Hojabrillante"] = {
62385,
62968,
65585,
65761,
},
["Esencia de Cortezapiedra"] = {
62386,
65590,
},
["Esencia de Hierrorrama"] = {
62387,
62713,
65586,
},
["Alcance de teletransporte"] = {
62388,
},
["Invocar orbe de relámpagos"] = {
62391,
267356,
},
["Destrucción de relámpagos"] = {
62392,
62393,
},
["Corriente de llamas"] = {
62396,
63847,
144464,
148828,
148875,
167706,
173612,
173615,
177291,
177785,
179898,
191288,
260340,
269847,
269849,
280113,
305710,
307115,
307117,
307129,
460903,
460904,
460916,
},
["Visualización de aura de celeridad"] = {
62398,
},
["Circuito sobrecargado"] = {
62399,
},
["Tromba de misiles"] = {
62400,
62401,
77477,
224018,
276997,
276998,
276999,
277000,
284175,
303156,
1253007,
1253008,
1253009,
1253010,
},
["Señuelo explosivo 2.0"] = {
62405,
},
["Aceite etéreo"] = {
62408,
62409,
},
["Elixir de Caminar sobre el agua"] = {
62410,
},
["Avivar las llamas"] = {
62412,
62423,
102522,
174579,
174580,
178456,
308026,
308030,
329425,
329426,
369846,
383845,
383846,
393827,
405874,
411288,
411299,
426950,
429617,
444318,
},
["Purgar las bujías"] = {
62416,
},
["Ajustar las marchas"] = {
62419,
},
["¡Purga las chispas del demoledor!"] = {
62422,
},
["¡Cambiar los engranajes!"] = {
62424,
},
["Transferir presión a los sistemas de combate"] = {
62425,
},
["Transferir presión a las ruedas"] = {
62426,
},
["Cargado en la catapulta"] = {
62427,
},
["Carga en catapulta"] = {
62428,
64414,
},
["Absorber fuego"] = {
62430,
76068,
81196,
},
["Arrancar motor"] = {
62432,
62472,
},
["Guía de ingeniería de demoledor"] = {
62433,
},
["Salir del modo ayuda"] = {
62434,
},
["Eficacia de motor"] = {
62435,
},
["Raíces férreas reforzadas"] = {
62440,
63601,
},
["Armadura terránea para pierna"] = {
62447,
62448,
},
["Crear collera de Carámbano"] = {
62456,
},
["Fragmentos de hielo"] = {
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
198544,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
},
["Bonus de poder rúnico"] = {
62458,
},
["Poder rúnico de Cadenas de hielo"] = {
62459,
},
["Ventisquero"] = {
62463,
389794,
389823,
389831,
390171,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1266178,
1266193,
},
["Área segura"] = {
62464,
65705,
88350,
},
["Vacío de poder"] = {
62467,
388820,
388821,
388822,
454362,
},
["Trueno ensordecedor"] = {
62470,
161845,
161848,
161849,
161871,
273076,
273077,
280400,
392640,
392641,
392642,
454026,
1316716,
},
["Velocidad aumentada"] = {
62471,
},
["Recargar munición"] = {
62473,
77313,
133496,
},
["Desconexión de sistemas"] = {
62475,
},
["Golpes helados"] = {
62478,
62867,
63511,
63512,
64544,
64545,
},
["Agarrar cajón"] = {
62479,
62482,
67387,
183458,
},
["Granadas"] = {
62480,
62481,
},
["Canal de esencia de Cortezapiedra"] = {
62483,
65589,
},
["Canal de esencia de Hierrorrama"] = {
62484,
65588,
},
["Canal de esencia de Hojabrillante"] = {
62485,
65587,
},
["Activar ensamblaje"] = {
62488,
63850,
},
["Pirita azul"] = {
62489,
68605,
},
["Lanzar barrica de pirita"] = {
62490,
},
["Rebrote de Teldrassil"] = {
62491,
62498,
62499,
62504,
},
["Granada de choque"] = {
62492,
62645,
244722,
244729,
244737,
},
["Pirita líquida"] = {
62494,
62496,
},
["Asible"] = {
62495,
},
["Final Flame Quest Complete"] = {
62497,
},
["sdfds"] = {
62500,
},
["Hacer añicos cofre"] = {
62501,
62502,
65272,
},
["Montar arpón"] = {
62503,
},
["Disparo de arpón"] = {
62505,
62509,
63524,
63657,
63658,
63659,
},
["Botella de fuego salvaje"] = {
62506,
},
["Toque de dominio"] = {
62507,
62565,
},
["Cachorro de Dun Morogh"] = {
62508,
},
["Murciabadejo de Tirisfal"] = {
62510,
62545,
62547,
},
["Of Their Own Design: Bathran's Corpse Fire"] = {
62511,
},
["Forzar pelo de Acechalunas"] = {
62512,
},
["Escorpión de Durotar"] = {
62513,
62679,
},
["Alarmibot"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["Cordero de Elwynn"] = {
62516,
62703,
62704,
},
["Presencia de Elune"] = {
62517,
62518,
},
["Acorde con la Naturaleza"] = {
62519,
},
["Reducción de 25 dosis de Acorde con la Naturaleza"] = {
62521,
},
["Reducción de 2 dosis de Acorde con la Naturaleza"] = {
62524,
},
["Reducción de 10 dosis de Acorde con la Naturaleza"] = {
62525,
},
["Toque de Eonar"] = {
62528,
62892,
},
["Apretón de conservador"] = {
62532,
},
["Harpoon Shot Dummy"] = {
62534,
},
["Beso de rana"] = {
62536,
},
["Amor de rana"] = {
62537,
},
["Visualización de espora sana"] = {
62538,
},
["Eyectar pasajero 2"] = {
62539,
64630,
90124,
256485,
},
["Montar sobre vehículo (Rope)"] = {
62540,
},
["Feromonas pujantes"] = {
62541,
64321,
},
["Prole de Mulgore"] = {
62542,
62585,
62586,
},
["Estocada"] = {
62544,
64588,
66479,
68505,
130515,
226761,
279475,
289636,
329008,
414943,
453142,
},
["Transformación de doncella de Lago Fresno"] = {
62550,
},
["Invocar espada de Lago Fresno"] = {
62554,
},
["Reptador de playa"] = {
62561,
62587,
62588,
},
["Retoño de azotador del Valle Ammen"] = {
62562,
},
["Escoba encantada"] = {
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Invocar Don de la Protectora"] = {
62568,
62869,
},
["Don de la Protectora"] = {
62572,
64185,
},
["Lanza bloqueada"] = {
62573,
},
["Cacao antipupas"] = {
62574,
445525,
},
["Romper escudo"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
},
["Visualización de Don de la Protectora"] = {
62579,
},
["¡Pupas!"] = {
62581,
},
["Invocar espora sana - NO"] = {
62582,
},
["Sanación protectora"] = {
62584,
},
["Furia de la naturaleza"] = {
62589,
62590,
63570,
63571,
65455,
154058,
179119,
179120,
215099,
219275,
354161,
354163,
423719,
1214234,
},
["Criatura - invocar espora sana (NE)"] = {
62591,
},
["Criatura - invocar espora sana (SE)"] = {
62592,
},
["Criatura - invocar espora sana (NO)"] = {
62593,
},
["Grímpola de Campeón de Ventormenta"] = {
62594,
62727,
62728,
},
["Grímpola de Aspirante de Ventormenta"] = {
62595,
},
["Grímpola de Valeroso de Ventormenta"] = {
62596,
},
["Lanza de la Dríade"] = {
62599,
},
["¡Lanza en ristre!"] = {
62607,
},
["Escudero Argenta"] = {
62609,
258663,
},
["Aguijón de escorpión de Durotar"] = {
62610,
},
["Summon Scripted Hippogryph"] = {
62616,
},
["Forcecast Summon Scripted Hippogryph"] = {
62617,
},
["Palabra de poder: barrera"] = {
62618,
81782,
115725,
146810,
204756,
204760,
},
["Feromonas"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
357145,
357149,
},
["TAR Pedestal - Trainer, Death Knight"] = {
62621,
},
["TAR Pedestal - Runeforge"] = {
62622,
},
["Rayo de sol"] = {
62623,
62872,
64201,
78808,
122780,
122782,
122789,
1255931,
1255932,
1255933,
1255934,
},
["Prender fuego a los suministros de los Rompelanzas"] = {
62624,
},
["NPC Hit Buffs"] = {
62627,
},
["Presentar ofrenda"] = {
62629,
},
["NPC - Fight Timer Expire Trigger"] = {
62638,
},
["Visualización de azotador de tormenta"] = {
62639,
},
["Visualización de azotador de tormenta 2"] = {
62640,
},
["Random Lightning Visual Arc Up v2.0"] = {
62641,
},
["Random Lightning Visual Arc Up Effect"] = {
62642,
},
["Encadenar"] = {
62646,
76484,
88797,
158208,
158210,
158212,
158213,
248627,
248690,
350491,
},
["Activar vigilante"] = {
62647,
},
["Latigazo de relámpagos"] = {
62648,
62939,
78460,
87762,
87765,
88963,
131788,
139771,
},
["Entereza de Escarcha"] = {
62650,
},
["Esquivar cargar"] = {
62656,
},
["Tournament - Quest - Charge Dummy Hit"] = {
62658,
},
["Oleada de oscuridad"] = {
62662,
65768,
175763,
184098,
},
["Corteza endurecida"] = {
62663,
62664,
64190,
64191,
337656,
454705,
},
["Vulnerable"] = {
62665,
62891,
82840,
118676,
124802,
179512,
229495,
238247,
250137,
286004,
286186,
307197,
373702,
373705,
1253045,
1289510,
1292190,
},
["Alliance: See Scout Thaelrid's Invisibility"] = {
62667,
},
["Scout Thaelrid: Invisibility Quest Zone-Specific 1"] = {
62668,
},
["Temple de naturaleza"] = {
62670,
},
["Velocidad de invención"] = {
62671,
},
["Tournament - Quest - Block Dummy Hit"] = {
62672,
},
["Tournament - Quest - Special Attack Dummy Hit"] = {
62673,
},
["Mecanopío"] = {
62674,
62675,
62676,
},
["[DND] Scourge Lt. Aura"] = {
62677,
},
["Invocar aliados de la Naturaleza"] = {
62678,
62873,
65626,
},
["Caños de llamas"] = {
62680,
62681,
63472,
175576,
175577,
175579,
177554,
278115,
308939,
},
["Detonación de Carga profunda"] = {
62682,
},
["Murloc Kill Credit"] = {
62683,
},
["Pulso de cuenta atrás de carga de profundidad"] = {
62684,
},
["Summon Wave - 1 Mob"] = {
62685,
},
["Summon Wave - 3 Mob"] = {
62686,
},
["Summon Wave Effect - 10 Mob"] = {
62687,
},
["Summon Wave - 10 Mob"] = {
62688,
},
["Murloc Aggro Pulse"] = {
62689,
},
["Tiro con arco de defensor de Mor'shan"] = {
62691,
},
["Aura de desesperación"] = {
62692,
64848,
365235,
365636,
},
["Forcecast Bind Sight"] = {
62694,
},
["Ligar visión a Carga profunda"] = {
62695,
},
["Estado disparar arpón"] = {
62696,
},
["[DND] Mount force Master to End Duel"] = {
62698,
},
["Lobo del Bosque de Elwynn"] = {
62701,
},
["Furia de la tormenta"] = {
62702,
75945,
382098,
396006,
449100,
},
["Autoreparar"] = {
62705,
},
["Agarrar"] = {
62707,
62708,
62711,
62712,
63535,
64552,
122415,
145329,
148031,
148033,
148038,
148090,
149262,
151098,
151100,
153731,
153733,
153736,
153739,
159188,
171062,
181356,
185638,
185650,
188079,
188080,
217970,
234703,
234704,
242675,
242676,
246598,
249274,
249721,
249812,
249813,
251346,
251627,
253677,
253678,
253686,
253687,
255323,
255324,
255325,
255326,
258124,
258125,
261509,
261512,
268781,
278401,
281472,
338755,
338757,
342440,
342441,
342442,
342443,
345955,
346808,
361898,
367465,
374588,
387987,
387988,
387992,
436968,
446073,
446075,
468963,
468964,
1270563,
1270824,
1280590,
1281793,
1296150,
},
["¡Contraataque!"] = {
62709,
},
["Strong Guy Sundering Thrust Aura"] = {
62710,
},
["Visualización de evocación roja"] = {
62715,
},
["Olla de escoria"] = {
62717,
63477,
65720,
65722,
65723,
},
["White Banish State Large"] = {
62718,
},
["Estado de destierro verde grande"] = {
62720,
},
["Tournament - Mounted Melee - GOSSIP - Initiate Combat"] = {
62722,
},
["Victoria de ataque cuerpo a cuerpo montado"] = {
62724,
62770,
62771,
62995,
62996,
63049,
63516,
63596,
},
["Tournament - Mounted Melee - MOUNT IS DEAD - End Combat"] = {
62726,
},
["Invocar carga profunda"] = {
62730,
},
["Endurecido"] = {
62733,
67727,
67741,
82839,
169302,
169570,
179785,
192188,
353998,
354001,
354003,
363213,
363214,
1299650,
},
["Estandarte de Ventormenta"] = {
62736,
},
["Estandarte de Forjaz"] = {
62737,
},
["Estandarte de Sen'jin"] = {
62738,
},
["Estandarte de Darnassus"] = {
62739,
},
["Estandarte de El Exodar"] = {
62740,
},
["Estandarte de Gnomeregan"] = {
62741,
},
["Estandarte de Orgrimmar"] = {
62742,
},
["Estandarte de Entrañas"] = {
62743,
},
["Estandarte de la Ciudad de Lunargenta"] = {
62744,
},
["Estandarte de Cima del Trueno"] = {
62745,
},
["Brutito Argenta"] = {
62746,
258683,
258685,
},
["Stag Fire Wall"] = {
62756,
},
["Modificador de coste de enfoque de ataque básico"] = {
62762,
},
["Romper Maldición de hielo"] = {
62767,
},
["Crear tabardo de cielos estivales"] = {
62768,
},
["Crear tabardo de llamas estivales"] = {
62769,
},
["Invocar espíritu de Gorat"] = {
62772,
},
["Invocar destrero de torneo"] = {
62774,
62780,
},
["Rabia timpánica"] = {
62775,
62776,
},
["Lanzar jabalina"] = {
62778,
77663,
311792,
322143,
342500,
364955,
373924,
},
["Invocar carnero de torneo"] = {
62779,
},
["Invocar elekk de torneo"] = {
62781,
},
["Invocar mecazancudo de torneo"] = {
62782,
},
["Invocar lobo de torneo"] = {
62783,
},
["Invocar raptor de torneo"] = {
62784,
},
["Invocar kodo de torneo"] = {
62785,
},
["Invocar halcón zancudo de torneo"] = {
62786,
},
["Invocar caballo de guerra de torneo"] = {
62787,
},
["Force Tuft of Mottled Doe Hair"] = {
62788,
},
["Sobrecarga en el corazón"] = {
62789,
},
["Orbe de energía"] = {
62790,
62826,
132809,
474308,
474396,
1244531,
},
["Tiro con arco de Gorat"] = {
62792,
},
["Arponeado"] = {
62794,
153701,
259821,
259823,
295171,
},
["Desequilibrar"] = {
62798,
62799,
},
["Clear Spirit Quests"] = {
62802,
},
["Ritual Bond Quest Complete"] = {
62803,
},
["Comandante de escuadrón de centinelas"] = {
62805,
},
["Recoger el sedal"] = {
62806,
},
["Luz estelar"] = {
62807,
87854,
411017,
411018,
411019,
1238333,
},
["Bowshot Impact Flame Patch"] = {
62811,
},
["Formando Val'anyr, Martillo de los antiguos reyes"] = {
62812,
},
["Dar carrete"] = {
62813,
},
["Invocar a Elendilad"] = {
62814,
},
["Guión de invocación de Elendilad"] = {
62815,
},
["AI Cast Summon Elendilad"] = {
62816,
},
["Capa de Cenarius"] = {
62817,
},
["Fuego calentito"] = {
62819,
62821,
},
["Abrir jaula de torturador"] = {
62820,
},
["Crear fuego calentito"] = {
62823,
},
["Start Escort: Force Cast from Shatterspear Cage"] = {
62824,
},
["Start Escort: Dummy from Player"] = {
62825,
},
["Recargar robot"] = {
62828,
62831,
62835,
},
["A Squad of Your Own: Summon Sentinels"] = {
62830,
},
["Reparar chatarra"] = {
62832,
},
["Pez de pelea"] = {
62833,
},
["¡Bum!"] = {
62834,
189724,
342729,
342764,
384377,
431263,
},
["Escoria imbuida"] = {
62836,
63536,
},
["Respect for the Fallen: Create Feero's Holy Hammer Cover"] = {
62837,
},
["Respect for the Fallen: Create Feero's Holy Hammer"] = {
62838,
},
["Respect for the Fallen: Create The Purifier's Prayer Book Cover"] = {
62839,
},
["NPC Appearance - Valiant 02"] = {
62847,
},
["Visualización de revivir azotador"] = {
62848,
},
["Visualización de revivir azotador de agua"] = {
62849,
},
["Infundir sangre"] = {
62850,
263021,
},
["Storm Lasher Revive Visual"] = {
62851,
},
["NPC Appearance - Champion 01"] = {
62852,
},
["Laza equipada"] = {
62853,
},
["Hacha de leñador"] = {
62854,
},
["Tala"] = {
62855,
63995,
259520,
259521,
272102,
272103,
290604,
290606,
},
["Tigre balancín"] = {
62857,
107926,
135007,
135008,
135009,
},
["Dinah Dummy Spell"] = {
62858,
},
["Invocar sable de la noche poseído"] = {
62860,
64405,
64406,
64407,
65150,
65151,
66158,
},
["Respect for the Fallen: Warning Dummy Aura"] = {
62864,
},
["Activar misil de Don de la Protectora"] = {
62870,
},
["Duelo montado"] = {
62875,
},
["Flash Freeze Initial Aggro Hodir"] = {
62878,
62879,
},
["Vínculo de haz"] = {
62881,
},
["¡MARTILLO!"] = {
62882,
62886,
62913,
},
["¡REVÉS!"] = {
62883,
62887,
},
["¡Parado!"] = {
62884,
},
["Montar sobre Brutusk"] = {
62885,
62896,
},
["¡CONTRAATAQUE!"] = {
62888,
62889,
},
["Ride Brutusk Kill Credit"] = {
62890,
},
["Haz de cielo azul"] = {
62893,
63769,
},
["Haz de cielo rojo"] = {
62894,
63772,
},
["Haz de cielo verde"] = {
62895,
63771,
64117,
},
["Haz de cielo de relámpagos"] = {
62897,
63773,
},
["Estado de objetivo de Haz"] = {
62898,
62914,
114581,
127658,
},
["Infierno de Mimiron"] = {
62909,
62910,
},
["Invocar enano tajoescama"] = {
62916,
},
["Cosmetic - Entangling Roots Visual"] = {
62923,
},
["Invocar guardián enano férrero"] = {
62926,
},
["Diamante negro centelleante"] = {
62941,
},
["Fortificación rúnica"] = {
62942,
},
["Escachatrenes de cuerda"] = {
62943,
62949,
},
["Freya invocar cofre"] = {
62950,
62952,
62953,
62954,
62955,
62956,
62957,
62958,
},
["Aura de invocación de Brutusk"] = {
62966,
},
["Glifo de Oleada de estrellas"] = {
62971,
},
["¡EN GUARDIA!"] = {
62972,
},
["Ataque con espada de gomaespuma"] = {
62973,
},
["Bocina sónica"] = {
62974,
184244,
377697,
},
["Invocar guardián"] = {
62978,
62979,
63031,
75937,
302619,
302640,
1287927,
1287940,
},
["Protect Caravan Quest Complete"] = {
62980,
},
["Brebaje sin sumergir"] = {
62981,
},
["Mirada mortal"] = {
62983,
},
["Expositor para espadas de gomaespuma"] = {
62985,
},
["Cosmetic Left Hand Chain"] = {
62988,
},
["Tournament - Mounted Melee - DISMOUNT sanctuary - End Combat"] = {
62989,
},
["Cortar árbol"] = {
62990,
64605,
},
["¡Toma capón!"] = {
62991,
},
["Cosmetic Right Hand Chain"] = {
62992,
},
["Imbuir"] = {
62993,
241007,
314151,
315696,
319481,
320467,
323924,
344528,
387618,
387619,
454691,
1234208,
1246956,
1251017,
1256227,
1256228,
1264047,
1264909,
1283164,
1284663,
1284669,
1284670,
1284671,
1292137,
1292138,
1292143,
1292197,
1292201,
1292208,
1293172,
1308956,
},
["Derrota con espada de gomaespuma"] = {
62994,
},
["Explosión de plasma"] = {
62997,
64529,
64542,
},
["Aturdir a la Plaga"] = {
62999,
},
["Pisotear Plaga"] = {
63000,
63001,
},
["[DND] NPC Slow"] = {
63004,
},
["Contendiente"] = {
63005,
169616,
177374,
178854,
178856,
178857,
178858,
241963,
241965,
},
["Feromonas de agregación"] = {
63006,
},
["Feromonas de guardián"] = {
63007,
},
["Peon Dummy 00"] = {
63011,
},
["Liberador de feromonas"] = {
63012,
},
["Desplazar raíces"] = {
63013,
63017,
63019,
63044,
},
["Astranaar Bound: Character Force Cast From Gossip"] = {
63020,
},
["Montar en sable de la noche hacia Astranaar"] = {
63021,
},
["Ligado a Astranaar: Invocar sable de la noche de Avana"] = {
63022,
},
["Bomba de gravedad"] = {
63024,
63025,
64233,
64234,
209869,
209870,
209871,
227738,
227739,
227741,
229192,
235061,
1224429,
},
["Summon Aspirant Test NPC"] = {
63026,
},
["Forzar lanzamiento"] = {
63028,
63127,
63171,
63172,
63174,
63175,
112962,
155805,
155889,
156549,
156788,
156811,
156815,
156874,
159184,
162064,
164660,
164663,
164682,
165307,
165315,
165321,
165323,
165326,
165327,
167560,
181020,
181031,
181042,
182608,
182611,
200579,
202369,
202371,
209257,
212215,
216169,
216175,
262030,
},
["Hervor agorero"] = {
63030,
267309,
},
["Player On Tournament Mount"] = {
63034,
},
["Eliminar aura montado"] = {
63035,
},
["Golpe de cohete"] = {
63036,
63041,
63681,
64064,
64402,
65034,
},
["Garra letal"] = {
63037,
},
["Salva oscura"] = {
63038,
148168,
252372,
445809,
445812,
445813,
445838,
445846,
452914,
459246,
459248,
459250,
459251,
1241583,
1274846,
1297891,
1297934,
1297937,
1297941,
},
["Target Cast Summon Wood"] = {
63040,
},
["Invocar madera"] = {
63043,
258700,
258701,
259599,
259600,
259601,
260638,
260640,
260642,
270701,
270702,
270703,
279145,
287383,
287384,
},
["Mortero de arpón"] = {
63045,
},
["Efecto de mortero de arpón"] = {
63046,
},
["Latigazo del Guardián"] = {
63047,
63550,
},
["Cosmetic - Loot Sparkles"] = {
63048,
92376,
111640,
159992,
464044,
},
["Cordura"] = {
63050,
63786,
287740,
307831,
308997,
316295,
317324,
318335,
318336,
},
["Sigilo de Acechador de Vallefresno"] = {
63051,
},
["Summon Ashenvale Stalker"] = {
63052,
},
["Quest Credit - Trigger - Aspirant"] = {
63053,
},
["Spawn Lorien"] = {
63054,
},
["Polinizar"] = {
63059,
},
["Quest Credit - Trigger - 01"] = {
63060,
63597,
},
["Quest Credit - Trigger - 02"] = {
63061,
},
["Quest Credit - Trigger - 03"] = {
63062,
},
["Quest Credit - Trigger - 04"] = {
63063,
},
["Quest Credit - Trigger - 05"] = {
63064,
},
["Investigar tumba"] = {
63070,
},
["Crédito de artefacto de serpiente"] = {
63071,
},
["Sandal Artifact Credit"] = {
63073,
},
["Liberty Artifact Credit"] = {
63074,
},
["Tablet Artifact Credit"] = {
63075,
},
["Invocar vapores de saronita"] = {
63081,
},
["Ligar vida"] = {
63082,
63559,
},
["Sable de la noche de Avana: abandonar vehículo"] = {
63083,
},
["Visualización de nube agorera"] = {
63084,
},
["Vínculo de vida roto"] = {
63085,
},
["Flechas en el pecho"] = {
63088,
},
["Visualización de nube de saronita"] = {
63096,
},
["Luara's Nightsaber: Abandon Vehicle"] = {
63098,
},
["Ligado a Astranaar: Invocar sable de la noche de Luara"] = {
63099,
},
["Montar en sable de la noche hacia Atalaya de Maestra"] = {
63100,
},
["Sentinel Luara: Character Force Cast From Gossip"] = {
63101,
},
["Validar jugador"] = {
63103,
63104,
63105,
},
["Ejército de muertos (Engendro)"] = {
63107,
},
["Gorka Dummy 00"] = {
63110,
},
["Lanza de Escarcha"] = {
63111,
63562,
},
["Invocar a enanos férreros"] = {
63114,
63115,
63116,
63968,
63969,
63970,
},
["Congelamiento"] = {
63118,
63563,
72004,
72120,
136922,
136937,
136990,
137575,
152038,
152041,
152042,
198120,
198121,
201957,
220107,
227592,
372514,
378756,
378760,
404161,
470208,
1248825,
1263716,
1265400,
1265402,
},
["¡Bloquear!"] = {
63119,
64192,
},
["Demente"] = {
63120,
64464,
},
["Despejar Demente"] = {
63122,
},
["Incapacitar a Maloric"] = {
63124,
},
["Registra a Maloric"] = {
63125,
63126,
},
["Escudo nivel 1"] = {
63130,
},
["Escudo nivel 2"] = {
63131,
},
["Escudo nivel 3"] = {
63132,
},
["Despejar cargas"] = {
63133,
},
["Bendición de Sara"] = {
63134,
63745,
},
["Invocar a vigía enano férrero"] = {
63135,
},
["Abrazo del invierno"] = {
63136,
63564,
},
["Summon Valiant Test"] = {
63137,
63173,
},
["Fervor de Sara"] = {
63138,
63747,
},
["Summon Champion Test"] = {
63144,
63176,
},
["Invocar animus de saronita"] = {
63145,
},
["Incapacitar a Maloric (Jugador)"] = {
63146,
},
["Ira de Sara"] = {
63147,
63744,
},
["Tierra violenta"] = {
63149,
63547,
172347,
},
["A Helping Hand: Abandon Vehicle"] = {
63153,
},
["Fisura de tierra"] = {
63154,
63157,
63548,
},
["Invocar a Gorka"] = {
63155,
},
["Activar fisura de tierra"] = {
63159,
},
["A Helping Hand: Summon Palanaar's Elekk"] = {
63160,
},
["A Helping Hand: Character Force Cast From Gossip"] = {
63161,
},
["Invocar a Brutusk II"] = {
63162,
},
["Colocar brida encantada"] = {
63163,
},
["Montar sobre un elekk hacia Canción del Bosque"] = {
63164,
},
["Maestría en sastrería"] = {
63166,
},
["AI Cast Summon Gorka Brutusk"] = {
63168,
},
["Petrificar articulaciones"] = {
63169,
63549,
},
["Target Casts Summon Gorka"] = {
63170,
},
["Quimera de mascota"] = {
63177,
},
["Can del Núcleo de mascota"] = {
63178,
},
["Demosaurio de mascota"] = {
63179,
},
["Rinoceronte de macota"] = {
63180,
},
["Teletransporte a Ulduar deshabilitado"] = {
63181,
63265,
},
["Hoja de hechizo de acero de titanes"] = {
63182,
},
["Silítidos de mascota"] = {
63183,
},
["Bestia espíritu de mascota"] = {
63184,
},
["Gusano de mascota"] = {
63185,
},
["Cinturón de los titanes"] = {
63187,
},
["Botas de placas de señor de la batalla"] = {
63188,
},
["Faja de placas de honradez"] = {
63189,
},
["Botines de destino"] = {
63190,
},
["Faja de placas indestructible"] = {
63191,
},
["Mortíferos claveteados"] = {
63192,
},
["TAR Pedestal - Lexicon of Power"] = {
63193,
63478,
},
["Cinturón de dragones"] = {
63194,
},
["Botas de escama viva"] = {
63195,
},
["Cinturón de caos azul"] = {
63196,
},
["Botas de relámpagos con toma de tierra"] = {
63197,
},
["Cinturón caldeado de muerte"] = {
63198,
},
["Escarpines de silencio"] = {
63199,
},
["Cinturón de vida yerta"] = {
63200,
},
["Botas de robustez invernal"] = {
63201,
},
["Montar sobre Brutusk II"] = {
63202,
},
["Fajín de Poder antiguo"] = {
63203,
},
["Zapatillas de lanzahechizos"] = {
63204,
},
["Cordón del alba blanca"] = {
63205,
},
["Zapatillas de salvador"] = {
63206,
},
["Force Master Ride Brutusk 02"] = {
63207,
},
["Gorka Ride"] = {
63208,
},
["Gorka monta sobre Brutusk"] = {
63209,
},
["Reducción de daño de la Plaga"] = {
63214,
},
["Invocar destrero de campaña"] = {
63215,
},
["Montando montura de campaña"] = {
63216,
},
["Corcel de Ventormenta"] = {
63232,
},
["Necrocución"] = {
63233,
},
["Destrero de Ventormenta fiel"] = {
63234,
},
["Llama devoradora"] = {
63236,
63308,
64704,
64709,
64733,
64734,
448105,
},
["Espinas de raíz férrea"] = {
63240,
63553,
},
["Tsunami vivo"] = {
63247,
63568,
},
["Furia de ajustador"] = {
63250,
},
["Gloria de ajustador"] = {
63251,
},
["Explosión de punto de pesca"] = {
63255,
},
["Pesca explosiva"] = {
63257,
63496,
63497,
},
["Despejar contendiente"] = {
63258,
},
["NPC Clear Challenger"] = {
63260,
},
["NPC - Fight Timer"] = {
63261,
},
["Tiro con arco de Gorka"] = {
63262,
},
["Gorka Periodic"] = {
63263,
},
["Glifo de Disfraz"] = {
63268,
64260,
},
["Tromba de láseres P3Wx2"] = {
63274,
63293,
63297,
63300,
64042,
66490,
},
["Marca de los ignotos"] = {
63276,
63278,
440588,
},
["Tiro con arco de atacante periódico"] = {
63281,
},
["Tiro con arco de atacante"] = {
63282,
},
["Pozo de cordura"] = {
63288,
64169,
64170,
},
["Muñeco de Freya amarillo"] = {
63292,
},
["Muñeco de Freya azul"] = {
63294,
},
["Muñeco de Freya verde"] = {
63295,
},
["Regenerar energía"] = {
63299,
},
["Anzuelo"] = {
63301,
140542,
},
["Represalia siniestra"] = {
63305,
64039,
},
["Multidisparo de Gorka"] = {
63306,
},
["Cinturón cohete"] = {
63307,
63341,
146572,
177614,
177615,
361245,
383331,
},
["Glifo de Destierro carmesí"] = {
63312,
64250,
},
["Murkimus el Gladiador"] = {
63318,
75936,
},
["Visualización de formación de animus de saronita"] = {
63319,
},
["Vapores de saronita"] = {
63322,
63323,
63337,
63338,
},
["Soldar"] = {
63339,
63340,
},
["Activar Haz ocular enfocado"] = {
63342,
},
["Invocar Haz ocular enfocado"] = {
63343,
},
["Haz ocular enfocado"] = {
63346,
63368,
63976,
},
["Haz ocular enfocado periódico"] = {
63347,
63977,
},
["Activar visualización de Haz ocular enfocado (Kologarn)"] = {
63348,
},
["Visualización de Haz ocular enfocado"] = {
63352,
},
["Justicia"] = {
63353,
181624,
181708,
181710,
181711,
},
["Machaque aéreo"] = {
63356,
64003,
79580,
88482,
90063,
147095,
148240,
155299,
155300,
155301,
158631,
173190,
175765,
266998,
304202,
337714,
369751,
376472,
1248475,
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["Explosión polvorienta"] = {
63360,
84509,
85543,
88622,
108851,
115996,
152376,
155278,
184193,
277357,
},
["Scourge Boss 01 Victory"] = {
63361,
},
["Scourge Boss 02 Victory"] = {
63362,
},
["Scourge Boss 03 Victory"] = {
63363,
},
["Barrera de saronita"] = {
63364,
},
["Scourge Boss 01 Victory - Drop Object"] = {
63365,
},
["Scourge Boss 02 Victory - Drop Object"] = {
63366,
},
["Scourge Boss 03 Victory - Drop Object"] = {
63367,
},
["Visualización periódico de Haz ocular enfocado"] = {
63369,
},
["Crear espada de gomaespuma"] = {
63380,
63384,
},
["Cincel goblin"] = {
63381,
},
["Ráfaga rápida"] = {
63382,
63387,
64019,
64531,
64532,
64840,
64841,
},
["Disparo de atacante"] = {
63383,
},
["Estallar el bloque de piedras"] = {
63385,
},
["Invocar bloque de piedra pequeño"] = {
63386,
},
["Daño físico aumentado"] = {
63391,
},
["Lanzar pedazos de piedra"] = {
63392,
},
["Gorka Kill Credit"] = {
63393,
},
["Grímpola de Aspirante de Gnomeregan"] = {
63394,
},
["Grímpola de Valeroso de Gnomeregan"] = {
63395,
},
["Grímpola de Campeón de Gnomeregan"] = {
63396,
63442,
63452,
},
["Grímpola de Aspirante de Sen'jin"] = {
63397,
},
["Grímpola de Valeroso Lanza Negra"] = {
63398,
},
["Grímpola de Campeón Lanza Negra"] = {
63399,
63446,
63448,
},
["Grímpola de Aspirante de Lunargenta"] = {
63401,
66358,
},
["Grímpola de Valeroso de Lunargenta"] = {
63402,
},
["Grímpola de Campeón de Lunargenta"] = {
63403,
63438,
63455,
},
["Grímpola de Aspirante de Darnassus"] = {
63404,
},
["Grímpola de Valeroso de Darnassus"] = {
63405,
},
["Grímpola de Campeón de Darnassus"] = {
63406,
63443,
63449,
},
["Cosmetic - Death & Decay (death knight visual only)"] = {
63407,
},
["Puesta en rotación"] = {
63414,
},
["Vehículo dañado"] = {
63415,
},
["Oscuridad profunda"] = {
63420,
},
["Grímpola de Aspirante de El Exodar"] = {
63421,
},
["Grímpola de Valeroso de El Exodar"] = {
63422,
},
["Grímpola de Campeón de El Exodar"] = {
63423,
63439,
63450,
},
["Gorka Ping Assailants"] = {
63424,
},
["Grímpola de Aspirante de Forjaz"] = {
63425,
},
["Grímpola de Valeroso de Forjaz"] = {
63426,
},
["Grímpola de Campeón de Forjaz"] = {
63427,
63440,
63453,
},
["Grímpola de Aspirante de Entrañas"] = {
63428,
},
["Grímpola de Valeroso de Entrañas"] = {
63429,
},
["Grímpola de Campeón de Entrañas"] = {
63430,
63441,
63451,
},
["Grímpola de Aspirante de Orgrimmar"] = {
63431,
},
["Grímpola de Valeroso de Orgrimmar"] = {
63432,
},
["Grímpola de Campeón de Orgrimmar"] = {
63433,
63444,
63454,
},
["Grímpola de Aspirante de Cima del Trueno"] = {
63434,
},
["Grímpola de Valeroso de Cima del Trueno"] = {
63435,
},
["Grímpola de Campeón de Cima del Trueno"] = {
63436,
63445,
63456,
},
["Toque de Pengoro"] = {
63459,
},
["Rastreador de combatiente"] = {
63462,
},
["Alliance Tournament Eligibility Flag"] = {
63463,
},
["Bandera de elegibilidad del torneo de la Horda"] = {
63464,
},
["Alliance Tournament Eligibility Release"] = {
63465,
},
["Liberar elegibilidad del torneo de la Horda"] = {
63466,
},
["Aparición de charco de sangre"] = {
63471,
303492,
},
["Grímpola de Valeroso de la Cruzada Argenta"] = {
63500,
},
["Grímpola de Campeón de la Cruzada Argenta"] = {
63501,
},
["Throw Boulder, Low"] = {
63508,
},
["Tiro con arco del Hachazo"] = {
63509,
},
["Quest Credit - Trigger - Valiant"] = {
63515,
},
["Machacador Grito de Guerra"] = {
63517,
},
["Colocar bandera de Campeón de la Alianza"] = {
63518,
},
["Colocar bandera de Campeón de la Horda"] = {
63519,
},
["Hoja trituradora Grito de Guerra"] = {
63520,
},
["Tiro con arco de defensor del Hachazo"] = {
63522,
},
["Tiro con arco de asaeteador de Vallefresno"] = {
63523,
},
["Invocar esfera cargada"] = {
63527,
},
["Supercargado"] = {
63528,
293896,
299168,
438605,
},
["Ola de tormenta"] = {
63533,
},
["Esfera cargada"] = {
63537,
},
["Explosives Shredding: Shredder Return Kill Credit"] = {
63555,
},
["Fel Fire Cosmetic"] = {
63558,
187743,
},
["Transformación oscura"] = {
63560,
70895,
70900,
180805,
325554,
344955,
1233448,
1235391,
1306626,
1306636,
1306637,
},
["Extraer fuego vil"] = {
63565,
},
["Machaque aéreo con un brazo"] = {
63573,
64006,
},
["Amparo de alma"] = {
63574,
78500,
78501,
263535,
310588,
364591,
},
["Estela de humo"] = {
63575,
186598,
},
["Efecto de agro de Falla caótica"] = {
63576,
},
["Proc de agro de Falla caótica"] = {
63577,
},
["Rama de Gnarl"] = {
63578,
},
["Gnarl's Bough Dummy"] = {
63579,
},
["Desolación"] = {
63583,
66800,
66801,
66802,
66803,
310323,
310324,
310325,
315906,
327982,
327992,
362427,
365033,
365034,
365035,
369932,
1270946,
1270947,
1270948,
1270949,
1270951,
1270952,
1270953,
1270954,
},
["Ánimo al tigre balancín"] = {
63599,
},
["Explosives Shredding: Horde Explosives Call for Help"] = {
63600,
},
["¡Dale con una llave!"] = {
63603,
},
["Camiseta morada épica de cachas"] = {
63604,
},
["Grímpola de Aspirante de la Cruzada Argenta"] = {
63606,
},
["Grímpola de Aspirante de la Espada de Ébano"] = {
63607,
},
["Grímpola de Valeroso de la Espada de Ébano"] = {
63608,
},
["Grímpola de Campeón de la Espada de Ébano"] = {
63609,
},
["Enseña de relámpagos"] = {
63610,
63612,
63673,
63674,
},
["Devastar armadura"] = {
63615,
63616,
162930,
176721,
185197,
},
["Arrastrarse por las Sombras"] = {
63619,
63620,
},
["Aprender una segunda especialización de talentos"] = {
63624,
},
["Muerte instantánea de brazo de Kologarn"] = {
63628,
},
["Daño por brazo muerto a Kologarn"] = {
63629,
63979,
},
["Marea vengativa"] = {
63630,
},
["Invocar a Escombro"] = {
63633,
63634,
68190,
},
["Raptor Lanza Negra"] = {
63635,
},
["Carnero de Forjaz"] = {
63636,
},
["Sable de la noche darnassiano"] = {
63637,
},
["Mecazancudo de Gnomeregan"] = {
63638,
},
["Elekk de El Exodar"] = {
63639,
},
["Lobo de Orgrimmar"] = {
63640,
},
["Kodo de Cima del Trueno"] = {
63641,
},
["Halcón zancudo de Lunargenta"] = {
63642,
},
["Caballo de guerra renegado"] = {
63643,
},
["Activar especialización secundaria"] = {
63644,
},
["Activar especialización principal"] = {
63645,
},
["Volver a una especialización de talentos"] = {
63651,
},
["Deflagración Arcana visual (masivo)"] = {
63660,
},
["Invocar destrero Argenta de torneo"] = {
63663,
},
["Invocar destrero de la muerte de torneo"] = {
63664,
},
["Bomba de napalm"] = {
63666,
63667,
64539,
65026,
},
["Visualización de Haz ocular enfocado 2"] = {
63676,
},
["Visual de Vida terrestre"] = {
63678,
},
["Enseñar Aprender a alternar especialización de talentos"] = {
63680,
},
["Combinar espíritus incólumes"] = {
63682,
},
["The Forest Heart: See Invisibility - Alliance"] = {
63683,
},
["The Forest Heart: See Invisibility - Horde"] = {
63684,
},
["Cosmetic - Seed of Corruption State"] = {
63686,
},
["Cosmetic - Pestilence State"] = {
63687,
},
["The Forest Heart: Invisibility - Alliance"] = {
63688,
},
["Bola de plasma"] = {
63689,
64535,
65647,
65648,
},
["NPC Juggle Ball"] = {
63692,
},
["NPC Juggle Ball (Catch)"] = {
63693,
},
["NPC Juggle Ball (Juggling)"] = {
63694,
},
["NPC Juggle Ball (No Catch)"] = {
63695,
},
["NPC Juggle Ball II"] = {
63696,
},
["Recoger el corazón del bosque"] = {
63697,
},
["Purgar el corazón del bosque"] = {
63698,
},
["Dar facultades mecánicas"] = {
63699,
},
["Invocar Haz ocular enfocado 2"] = {
63701,
},
["Ojo derecho de visualización de Haz ocular enfocado"] = {
63702,
},
["Ola del Vacío"] = {
63703,
63705,
260474,
446086,
},
["Disfraz de diablillo"] = {
63704,
},
["Aprender a activar tu especialización de talentos primaria"] = {
63706,
},
["Aprender a activar tu especialización de talentos secundaria"] = {
63707,
},
["Invocar bestia del Vacío"] = {
63708,
},
["Agro a creador"] = {
63709,
92902,
},
["Barrera de Vacío"] = {
63710,
76959,
154392,
154399,
154400,
166238,
170163,
200693,
200694,
200695,
200697,
245254,
263848,
278065,
278066,
278068,
278101,
286943,
304790,
304791,
439754,
443636,
443637,
443638,
443639,
448329,
451255,
451257,
457484,
457495,
473405,
1224644,
1225381,
1235807,
1236563,
1265996,
1286012,
1296423,
},
["Fetiche de Sen'jin"] = {
63712,
},
["Grito de piedra"] = {
63716,
63720,
64004,
64005,
},
["Throw Boulder, Phase 2"] = {
63719,
},
["Autopacificación"] = {
63726,
109148,
},
["Precisión menor"] = {
63729,
},
["Elixir de Precisión menor"] = {
63732,
},
["Serendipia"] = {
63733,
},
["Mantón de seda de araña"] = {
63742,
},
["Amuleto de veramira"] = {
63743,
},
["Precisión inferior"] = {
63746,
},
["Linterna"] = {
63748,
227966,
227977,
276821,
287238,
},
["Arco de relámpagos"] = {
63749,
136193,
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
235762,
255586,
255773,
255810,
278465,
},
["Linterna de gran potencia"] = {
63750,
},
["Elegante"] = {
63751,
182311,
303346,
338348,
},
["Efecto de pantalla de Cordura bajo"] = {
63752,
},
["Protección de Subyugar mente"] = {
63759,
},
["Búsqueda de objetivo A"] = {
63761,
},
["Búsqueda de objetivo B"] = {
63762,
},
["Búsqueda de objetivo C"] = {
63763,
},
["Búsqueda de objetivo D"] = {
63764,
},
["Barrido con brazo"] = {
63766,
63983,
},
["Bombabot"] = {
63767,
63801,
63811,
},
["New Auberdine: See Quest Invis 1"] = {
63776,
},
["New Auberdine: See Quest Invis 2"] = {
63777,
},
["Mist's Edge: See Quest Invis 1"] = {
63780,
},
["Cliffspring Hollow: See Quest Invis 1"] = {
63781,
},
["Forest Heart Bunny Invis"] = {
63787,
},
["Shockwave Visual"] = {
63788,
},
["Invocar halcón zancudo de torneo (Aspirante)"] = {
63791,
},
["Invocar corcel de torneo (Aspirante)"] = {
63792,
},
["Cabeza de Mimiron"] = {
63796,
},
["Lanzar sangre"] = {
63797,
},
["Invocar a vrykul férreo"] = {
63798,
},
["Spirit Particles (green) - 20 Seconds"] = {
63799,
},
["Vínculo cerebral"] = {
63802,
63803,
63804,
},
["Forest Heart Kill Credit"] = {
63810,
},
["Grímpola de mano de la Cruzada Argenta"] = {
63814,
},
["Invocar Chatarrobot"] = {
63819,
64398,
64426,
64427,
},
["Activador de invocar Chatarrobot"] = {
63820,
64425,
},
["Escombros que caen"] = {
63821,
64001,
1283351,
1283353,
1283355,
1283357,
1283360,
},
["New Auberdine: See Quest Invis 3"] = {
63822,
},
["Invitación al Torneo Argenta"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Estocada hendiente"] = {
63825,
},
["Poniendo trampa de Babacolmillo"] = {
63828,
},
["Lanzar polvos de santo y seña"] = {
63829,
},
["Mal de la mente"] = {
63830,
63881,
},
["Distintivo de mención de Darnassus"] = {
63832,
},
["Distintivo de mención de El Exodar"] = {
63833,
},
["Distintivo de mención de Gnomeregan"] = {
63834,
},
["Distintivo de mención de Forjaz"] = {
63835,
},
["Distintivo de mención de Ventormenta"] = {
63836,
},
["Distintivo de mención de Orgrimmar"] = {
63837,
},
["Distintivo de mención de Sen'jin"] = {
63838,
},
["Distintivo de mención de Lunargenta"] = {
63839,
},
["Distintivo de mención de Cima del Trueno"] = {
63840,
},
["Distintivo de mención de Entrañas"] = {
63841,
},
["Invocar rocío vil"] = {
63842,
},
["Script Cast Summon Vile Spray"] = {
63843,
},
["Hipogrifo Argenta"] = {
63844,
},
["Crear lanza"] = {
63845,
63914,
63915,
63916,
63917,
63918,
63919,
63920,
63921,
63922,
63923,
63931,
64682,
},
["El brazo de la ley"] = {
63846,
},
["Corazón expuesto"] = {
63849,
},
["Heart Ride Vehicle Spell"] = {
63852,
},
["Cadenas de la ley"] = {
63861,
},
["Visualizacion de alerta de Rayo de muerte"] = {
63882,
},
["Rayo de muerte periódico"] = {
63883,
},
["Visualización de daño de Rayo de muerte"] = {
63886,
63893,
},
["Barrera enigmática"] = {
63894,
64775,
},
["Transformación de fase 3"] = {
63895,
},
["Disfraz"] = {
63899,
121308,
165703,
165708,
202080,
242933,
251833,
251835,
254045,
256026,
256028,
276773,
293965,
294042,
294043,
294047,
306920,
308079,
403597,
406607,
1256125,
1266604,
},
["Trample Aura Offtime"] = {
63909,
},
["Aura de Atropello"] = {
63910,
},
["Bolsa esmeralda"] = {
63924,
},
["Brazier Bunny Flare"] = {
63936,
},
["Corrupción de Costa Oscura"] = {
63939,
63940,
},
["Invocar a Krokk"] = {
63942,
},
["Destierro carmesí"] = {
63943,
},
["Force Cast Summon Krokk"] = {
63946,
},
["Sanar Don de la Protectora"] = {
63947,
},
["Protodraco vinculahierro"] = {
63956,
},
["Stone Grip Enter Visual Spell"] = {
63962,
},
["Protodraco herrumbroso"] = {
63963,
},
["Bola ígnea"] = {
63964,
63971,
},
["NPC Appearance - Champion 02"] = {
63965,
},
["NPC Appearance - Valiant 03"] = {
63966,
},
["Temple aumentado 50"] = {
63972,
},
["Aguante aumentado 75"] = {
63973,
},
["Nova de piedra"] = {
63978,
},
["Odio a cero"] = {
63984,
96735,
},
["Sala de ilusión"] = {
63988,
},
["Teletransporte a la ilusión de Ventormenta"] = {
63989,
},
["Teletransportar a la sala principal"] = {
63992,
},
["Cancelar aura de ilusión de sala"] = {
63993,
},
["Disparo de arquero, Fase 2"] = {
63994,
},
["Oleada lunar"] = {
63996,
},
["Teletransporte a la ilusión de Cámara"] = {
63997,
},
["Teletransporte a la ilusión de Corona de Hielo"] = {
63998,
},
["Quest Phase 1"] = {
64000,
65471,
},
["Stopping the Rituals: See Invisibility - Alliance"] = {
64007,
},
["Demon Duty: See Invisibility - Horde"] = {
64008,
},
["Stopping the Rituals: Invisibility - Alliance"] = {
64009,
},
["Nondescript"] = {
64010,
64013,
},
["Demon Duty: Invisibility - Horde"] = {
64011,
},
["Tentáculo revelado"] = {
64012,
},
["Teletransporte al Campamento Base de la Expedición"] = {
64014,
},
["Zona del Vacío de tentáculo"] = {
64017,
64384,
},
["Teletransporte a El Invernadero"] = {
64024,
},
["Teletransporte a Las Cámaras de la Invención"] = {
64025,
},
["Teletransporte a Las Cámaras del Invierno"] = {
64026,
},
["Teletransporte a El Descenso a la Locura"] = {
64027,
},
["Teletransporte a La Forja Colosal"] = {
64028,
},
["Teletransporte a La Pasarela Devastada"] = {
64029,
},
["Teletransporte a La Antecámara"] = {
64030,
},
["Teletransporte a La Chatarrería"] = {
64031,
},
["Teletransporte al Campo de Formación"] = {
64032,
},
["Invocar espíritu de roble enfadado"] = {
64040,
},
["Rechazo de oleada lunar"] = {
64043,
},
["Escudo mental"] = {
64045,
},
["Luna nueva"] = {
64046,
64047,
64048,
64049,
64052,
202767,
214842,
274281,
373253,
419393,
},
["Hacer invocador de bloque de piedra"] = {
64050,
},
["Rituales de la Luna nueva"] = {
64051,
},
["Escrito Crepuscular"] = {
64053,
},
["Almejate magnífico"] = {
64054,
64081,
},
["Summon Stone Thrower Bunny"] = {
64055,
},
["Inducir a la locura"] = {
64059,
},
["NPC Clear Combatant"] = {
64065,
},
["Ajustar salud"] = {
64066,
64069,
},
["Darkshore - DGK - Green Disease Visual"] = {
64070,
},
["Lanzar mena detestable"] = {
64074,
},
["Summon Felfire Projectile Bunny"] = {
64075,
},
["[DND] Defend Aura (04 seconds)"] = {
64076,
},
["Renovar montura"] = {
64077,
66483,
},
["Cosmetic - Fel Flame Patch 0.25"] = {
64078,
},
["Disparo de fuego vil"] = {
64080,
232897,
233733,
233753,
},
["Recrear estado: justa listo"] = {
64082,
},
["Marcar demoledor"] = {
64083,
},
["Impacto de misil vil"] = {
64084,
},
["Cosmetic - Fel Flame Patch 2.0"] = {
64086,
},
["Impulso de fuego vil"] = {
64089,
},
["Teach River's Heart Taxi Path"] = {
64090,
},
["Fel Immolation - Phased Elves"] = {
64091,
},
["Phased Elf Suicide"] = {
64092,
},
["Visualización de regreso de mano principal"] = {
64097,
},
["Fel Immolation - Phased Ancients"] = {
64099,
},
["Quest Credit - Trigger - Dummy - 01"] = {
64104,
},
["Assign Ancient Credit to Master"] = {
64105,
},
["Ancient Kill Credit"] = {
64106,
},
["Quest Credit - Trigger - Dummy - 02"] = {
64107,
},
["Fel Fire Flame Effect"] = {
64108,
},
["Fel Fire Periodic"] = {
64109,
},
["Fel Immolation Dummy - Phased Ancients"] = {
64110,
},
["Fel Fire Flame Effect, Huge"] = {
64111,
},
["Jeran Lockwood Credit"] = {
64113,
},
["Rugan Steelbelly Credit"] = {
64114,
},
["Valis Cazavientos Credit"] = {
64115,
},
["Force Thistle Bear Fur"] = {
64116,
},
["Cancel Imp Disguise"] = {
64118,
},
["Torso desactivado"] = {
64120,
},
["Penetración de hechizos mejorada 55"] = {
64121,
},
["Explosión de Agujero negro"] = {
64122,
65108,
},
["Embestida"] = {
64123,
64131,
66513,
174923,
214666,
219345,
219588,
226069,
258756,
262588,
262783,
314344,
341435,
341436,
355834,
368644,
368646,
378934,
},
["Penetración de hechizos mejorada 59"] = {
64124,
},
["Exprimir"] = {
64125,
64126,
76026,
76038,
95463,
220601,
258058,
},
["Cuerpo y mente"] = {
64129,
65081,
},
["Penetración de hechizos mejorada 31"] = {
64130,
},
["Tentáculo constrictor"] = {
64132,
64133,
},
["Estado de Agujero negro"] = {
64135,
},
["Tentáculo triturador"] = {
64139,
},
["Upper Deck - Create Foam Sword"] = {
64142,
},
["Tentáculo corruptor"] = {
64143,
456752,
},
["Emerger"] = {
64144,
93534,
159115,
170598,
341442,
341443,
341444,
341445,
},
["Disminuir poder"] = {
64145,
64148,
},
["Veneno drenador"] = {
64152,
},
["Peste negra"] = {
64153,
64155,
203592,
},
["Apatía"] = {
64156,
390668,
390669,
},
["Maldición de fatalidad"] = {
64157,
69969,
70144,
75017,
169030,
223337,
223358,
229716,
265412,
1217973,
1258414,
1294782,
1294789,
},
["Guardián inmortal"] = {
64158,
},
["Potenciado"] = {
64161,
65294,
68255,
68266,
73574,
73772,
78776,
78973,
117230,
127395,
137969,
138947,
138948,
145050,
148714,
157421,
184258,
190678,
190765,
205607,
233960,
237937,
239398,
239399,
244945,
245237,
249095,
250049,
263591,
263720,
272617,
276968,
306287,
314165,
316882,
319809,
322337,
325091,
339345,
346709,
354757,
377024,
404530,
404983,
407429,
407543,
411520,
428656,
463210,
1228303,
1242177,
1247181,
1301201,
},
["Debilitado"] = {
64162,
75573,
117847,
175004,
196651,
253400,
311732,
321107,
327925,
329759,
332177,
338070,
347167,
376834,
413470,
1278768,
1283065,
1283069,
1283070,
},
["Mirada lunática"] = {
64163,
64164,
64167,
64168,
},
["Animación de muerte"] = {
64165,
},
["Extinguir toda vida"] = {
64166,
},
["Tormenta titánica"] = {
64171,
64172,
},
["Ilusión destrozada"] = {
64173,
65238,
},
["Mirada protectora de Hodir"] = {
64174,
},
["Despawn Drakes"] = {
64183,
},
["En las fauces del dios antiguo"] = {
64184,
},
["Escudo de tormenta"] = {
64187,
88027,
93059,
93060,
136748,
166335,
166336,
372491,
372494,
411742,
411743,
411744,
438597,
438598,
1280292,
1280293,
},
["Media sanación"] = {
64188,
},
["Corazón seccionado"] = {
64193,
65737,
},
["Destroy the Workbench 1"] = {
64194,
},
["Destroy the Workbench 2"] = {
64196,
},
["Machacar el banco de trabajo"] = {
64197,
},
["Trance del guardia de la arboleda"] = {
64198,
},
["Almeja aguaoscura gigante"] = {
64202,
},
["Probar objetivo cuerpo a cuerpo"] = {
64204,
},
["Chispazo de vida"] = {
64210,
},
["Probar objetivo a distancia"] = {
64211,
},
["Probar cargar objetivos"] = {
64212,
},
["Explosión sobrecargada"] = {
64219,
},
["[DND] Defend Aura (08 seconds)"] = {
64220,
},
["[DND] Defend Aura (06 seconds)"] = {
64221,
},
["[DND] Defend Aura (07 seconds)"] = {
64222,
},
["[DND] Defend Aura (10 seconds)"] = {
64223,
},
["Amortiguar Agarre pétreo"] = {
64224,
64225,
},
["Cargado estáticamente"] = {
64227,
64236,
},
["Kadrak to Splintertree Prep"] = {
64231,
},
["Invocar a Brutusk III"] = {
64239,
},
["Invocar a Kadrak"] = {
64240,
},
["Quest Phase 2"] = {
64241,
64504,
80219,
},
["Remove Spirit Sight"] = {
64242,
},
["Kadrak Gossip Timer"] = {
64243,
},
["Withering Thicket: See Quest Invis 1"] = {
64245,
},
["Force Master Ride Brutusk 03"] = {
64264,
},
["Montar sobre Brutusk III"] = {
64265,
},
["Canal holográfico de Freya"] = {
64269,
},
["Kadrak Ride"] = {
64272,
},
["Kadrak Ride Brutusk"] = {
64293,
},
["Llamar a ent marchito"] = {
64306,
},
["Libro sobre maestría en glifos"] = {
64323,
},
["Canal holográfico de Sif"] = {
64324,
},
["Tiro con arco de Brutusk especial"] = {
64325,
},
["Tiro con arco de Brutusk"] = {
64326,
},
["Cadena de relámpagos de Brutusk"] = {
64327,
},
["Bendición del oso cardo"] = {
64329,
},
["Oso mascota"] = {
64330,
},
["Cangrejo mascota"] = {
64331,
},
["Crocolisco mascota"] = {
64332,
},
["Gorila mascota"] = {
64333,
},
["Polilla mascota"] = {
64334,
},
["Hiena mascota"] = {
64335,
},
["Esporiélago mascota"] = {
64336,
},
["Zancaalta mascota"] = {
64337,
},
["Avispa mascota"] = {
64338,
},
["Tortuga mascota"] = {
64339,
},
["Bendición del Acechalunas"] = {
64340,
},
["Bendición del venado"] = {
64341,
192074,
},
["Esfuerzos combinados"] = {
64347,
},
["Pulso de mano"] = {
64348,
64352,
64536,
64537,
},
["Ensamblaje robótico XP-001"] = {
64351,
},
["Gelatina negra"] = {
64358,
},
["Vínculo ritual"] = {
64359,
},
["Visualización de Dolor cerebral"] = {
64361,
},
["Nube de vínculo de ritual"] = {
64362,
},
["Espeztro"] = {
64366,
},
["Haz de evento de Algalon"] = {
64367,
1290191,
1290309,
1290401,
},
["La fuerza de la manada"] = {
64369,
64381,
171114,
178149,
178150,
189715,
199184,
199186,
200922,
260057,
341222,
341223,
359768,
365338,
},
["Armisticio"] = {
64373,
},
["Abalanzamiento salvaje"] = {
64374,
64666,
71232,
},
["Destripar carne"] = {
64375,
64667,
128533,
128538,
138410,
138411,
175167,
296060,
},
["Lanzar barril"] = {
64376,
64377,
69094,
76505,
106847,
106848,
116886,
116887,
118275,
119855,
119857,
120457,
120508,
121966,
121967,
122541,
130269,
131406,
131851,
140391,
140392,
146213,
146214,
146217,
155437,
156282,
203574,
279954,
329083,
333354,
333356,
334334,
434376,
448442,
1235366,
1235367,
1237849,
1240344,
1240351,
},
["Lanzamiento destrozador"] = {
64380,
64382,
65940,
65941,
79883,
84817,
372399,
394352,
},
["Girando"] = {
64385,
213361,
290247,
290267,
308596,
452007,
},
["Explosión de centinela"] = {
64389,
64392,
64678,
64679,
},
["Desaparición de Agujero negro"] = {
64391,
},
["Visualización de sueño de Mimiron"] = {
64393,
64394,
},
["Golpe cuántico"] = {
64395,
64592,
},
["Enjambre del guardián"] = {
64396,
},
["Invocar guardián avizor"] = {
64397,
},
["Gusano de luz"] = {
64401,
},
["Forcecast Summon Nightsaber"] = {
64403,
64408,
64409,
64410,
65152,
65153,
66159,
},
["Tiempo de reutilización: criatura especial 2 (20 s)"] = {
64404,
136951,
},
["Bendición de los antiguos reyes"] = {
64411,
186515,
},
["Cambiar de fase"] = {
64412,
64417,
},
["Protección de los antiguos reyes"] = {
64413,
181075,
},
["Efecto de equipar- Val'anyr, Martillo de los antiguos reyes"] = {
64415,
},
["Visualización de portal de teletransporte"] = {
64416,
},
["Cambiar a fase Alfa"] = {
64421,
64428,
64434,
64435,
},
["Chirrido sónico"] = {
64422,
64688,
136751,
151964,
152750,
258347,
266106,
344348,
},
["Bola ígnea: especial"] = {
64433,
},
["Núcleo magnético"] = {
64436,
64444,
},
["Aura de flecha incendiaria"] = {
64437,
},
["Efecto de núcleo magnético"] = {
64438,
},
["Flecha incendiaria"] = {
64439,
},
["Amparo de hojas"] = {
64440,
64442,
442715,
},
["Resguardo de hojas"] = {
64441,
},
["Big Bang"] = {
64443,
64584,
222761,
},
["Elimina al jugador de la fase"] = {
64445,
},
["Activar defensor feral"] = {
64447,
64449,
},
["Activar invocación de activar defensor feral"] = {
64448,
},
["Invocar materia oscura desatada"] = {
64450,
},
["Esencia feral"] = {
64455,
},
["Eliminar aplicación de esencia feral"] = {
64456,
},
["Esencia feral acuosa"] = {
64457,
64458,
64459,
64675,
64676,
},
["Permanent Feign Death (No Anim) (Root)"] = {
64461,
},
["Estado ahogado"] = {
64462,
77564,
117509,
},
["Desaparición de robots de asalto"] = {
64463,
},
["Baliza de las Sombras"] = {
64465,
},
["Visualización de invocar zona de Vacío"] = {
64470,
},
["Generic Dummy (Self-Target)"] = {
64471,
},
["La fuerza del creador"] = {
64473,
64474,
64475,
},
["Lanzar roca de Brutusk"] = {
64477,
},
["Abalanzarse feral"] = {
64478,
64669,
},
["Zarpas de las Sombras"] = {
64479,
},
["Desaparición en Agua"] = {
64480,
},
["Reducir probabilidad de golpe crítico -100%"] = {
64481,
},
["Torre de Vida"] = {
64482,
},
["Subir al cielo"] = {
64487,
},
["Unphase Timer"] = {
64488,
},
["Ataque feral"] = {
64489,
64496,
64674,
74566,
76492,
},
["Transformación de Caballero Negro"] = {
64490,
105159,
},
["Recién aparecido"] = {
64497,
72954,
},
["Transformación de Caballero Negro 2"] = {
64498,
},
["Señal a destrero Argenta"] = {
64500,
},
["Force Cast Signal to Argent Charger"] = {
64501,
},
["Agua"] = {
64502,
64503,
230770,
272831,
401084,
},
["Escudo oscuro"] = {
64505,
301117,
352823,
407779,
},
["Contraataque de Romper escudo"] = {
64507,
},
["Summon and Mount MAG"] = {
64508,
},
["Código de respuesta Alfa"] = {
64510,
64581,
1290194,
1290195,
},
["Inmune a maldiciones"] = {
64515,
},
["Mount Scale 135%"] = {
64523,
},
["Discos de batalla de platino"] = {
64524,
},
["Discos de brujería de platino"] = {
64525,
},
["Mount Scale 115%"] = {
64526,
},
["Discos de presteza de platino"] = {
64527,
},
["Derretir hielo"] = {
64528,
64540,
64543,
},
["Égida de los Rompelanzas"] = {
64549,
},
["Flecha rompescudo"] = {
64550,
},
["[DND] Defend Aura (05 seconds)"] = {
64553,
},
["Demente periódico"] = {
64554,
64555,
},
["Última carga de los Rompelanzas"] = {
64557,
},
["Lanzar cubo de agua"] = {
64558,
64732,
113949,
130754,
160170,
163060,
217784,
258656,
},
["Activar invocar esparcir Llamas"] = {
64562,
},
["Invocar Llamas inicial"] = {
64563,
64567,
},
["Invocar esparcir Llamas"] = {
64564,
},
["Astranaar's Burning!: Smoke"] = {
64565,
},
["Reserva de sangre"] = {
64568,
64569,
},
["Inhibidor de llamas"] = {
64570,
65192,
},
["Drenador de sangre"] = {
64571,
},
["Astranaar's Burning!: See Invisibility 01"] = {
64572,
},
["Astranaar's Burning!: Invisibility"] = {
64573,
},
["Astranaar's Burning!: See Invisibility 02"] = {
64574,
},
["Taxi: Hachazo a Zoramgar"] = {
64575,
},
["Cambio de fase de El Patio de los Huesos"] = {
64576,
},
["El Hachazo a Zoramgar"] = {
64577,
},
["Return Fire: Quest Complete"] = {
64578,
},
["Drenaje de sangre"] = {
64579,
},
["Clímax haz de evento de Algalon"] = {
64580,
1290192,
1290317,
1290402,
},
["Modo de emergencia"] = {
64582,
65101,
},
["Prep de El Patio de los Huesos"] = {
64583,
},
["Bomba de Naturaleza"] = {
64587,
64600,
64604,
64606,
64648,
64650,
},
["Humo de blandón"] = {
64601,
},
["Invocar protector vengativo poseído"] = {
64602,
},
["Forcecast Summon Vengeful Protector"] = {
64603,
},
["Summon Ashenvale Oak Focus"] = {
64608,
},
["Invocar roble de Vallefresno"] = {
64609,
},
["Eyectar pasajero 4"] = {
64614,
64632,
290116,
},
["Partículas de montículo de nieve"] = {
64615,
},
["Sirena ensordecedora"] = {
64616,
84151,
},
["Búsqueda de fuego"] = {
64617,
64618,
},
["Pulverizador de agua"] = {
64619,
80199,
80208,
96028,
96029,
140814,
189827,
189828,
251696,
405440,
405621,
430856,
432090,
},
["Activar invocar Robot antiincendio"] = {
64620,
},
["Invocar Robot antiincendio"] = {
64621,
64622,
},
["Eyectar pasajero 5"] = {
64633,
71767,
290117,
},
["Eyectar pasajero 6"] = {
64634,
},
["Eyectar pasajero 7"] = {
64635,
},
["Eyectar pasajero 8"] = {
64636,
},
["Escudo del aparecido invernal"] = {
64644,
},
["Sabiduría corrupta"] = {
64646,
},
["Ceguera de nieve"] = {
64647,
64654,
},
["Reduce la probabilidad de parar un 100%"] = {
64651,
},
["Caballo de guerra esquelético azul"] = {
64656,
},
["Kodo blanco"] = {
64657,
},
["Ravasaurio Pellejo Venenoso"] = {
64659,
},
["Equipo de primeros auxilios"] = {
64660,
400397,
},
["Jinete del viento prestado"] = {
64665,
64761,
64762,
},
["Campo magnético"] = {
64668,
120099,
120100,
120101,
120102,
120118,
120119,
314455,
314458,
314464,
},
["Lanzar bomba de fuego"] = {
64671,
},
["Throw Fire Bomb Periodic Aura"] = {
64672,
},
["Láser enfocado"] = {
64683,
64684,
64685,
64687,
64691,
86956,
87115,
},
["Visualización de láser enfocado"] = {
64690,
},
["Exprimido hasta morir"] = {
64702,
64708,
78362,
},
["Invocar mecánico de relojería"] = {
64703,
},
["Escama de fortunas"] = {
64707,
},
["Tremor de machaque aéreo"] = {
64710,
64715,
},
["Llama viva"] = {
64712,
101320,
101321,
101322,
101323,
361469,
361500,
361509,
364664,
369398,
370260,
370262,
377277,
383880,
385757,
390389,
399787,
401382,
412551,
418108,
421806,
421820,
421821,
421887,
423904,
424490,
424508,
428500,
428652,
430803,
430806,
430817,
},
["Llama de los cielos"] = {
64713,
64714,
},
["[DND] ReadyJoust Pose Aura"] = {
64718,
},
["Emisión de llamas"] = {
64720,
64721,
},
["Mecánico inmune de Haz ocular enfocado"] = {
64722,
},
["[DND] ReadyJoust Pose Effect"] = {
64723,
},
["Vientos sobrecalentados"] = {
64724,
64737,
64746,
66277,
66278,
76157,
},
["Gargantilla de esmeraldas"] = {
64725,
},
["Amuleto de zafiro celestial"] = {
64726,
},
["Sortija de maná rúnica"] = {
64727,
},
["Anillo escarlata"] = {
64728,
},
["Mantón de guardia de Escarcha"] = {
64729,
},
["Capa de nieve carmesí"] = {
64730,
},
["Tortuga marina"] = {
64731,
},
["Item - Death Knight T8 Melee 2P Bonus"] = {
64735,
},
["Item - Death Knight T8 Melee 4P Bonus"] = {
64736,
},
["Prueba de fe"] = {
64738,
64739,
331754,
331843,
342932,
342945,
},
["Zapa de energía"] = {
64740,
64747,
64863,
64876,
413813,
},
["Petición de Pandora"] = {
64741,
64742,
},
["Item - Death Knight T8 Tank 2P Bonus"] = {
64744,
},
["Item - Death Knight T8 Tank 4P Bonus"] = {
64745,
64748,
},
["¡Vuelve a Astranaar!"] = {
64750,
},
["Loaner Mount Dispel"] = {
64751,
},
["Item - Druid T8 Feral 2P Bonus"] = {
64752,
},
["Visualización de reaparición de brazo de Kologarn"] = {
64753,
},
["Item - Druid T8 Feral 4P Bonus"] = {
64754,
},
["Item - Druid T8 Restoration 2P Bonus"] = {
64756,
},
["Item - Druid T8 Restoration 4P Bonus"] = {
64760,
},
["Corazón de hierro"] = {
64763,
192450,
369684,
391395,
},
["El corazón del General"] = {
64764,
64765,
},
["Tromba de láseres"] = {
64766,
64769,
},
["Dañado"] = {
64770,
67323,
123818,
141340,
278402,
284433,
292841,
295519,
295520,
295524,
295525,
295526,
295528,
296738,
296739,
296740,
304473,
359696,
364440,
405319,
1282767,
1295794,
},
["Estela del cometa"] = {
64772,
64786,
},
["Armadura fundida"] = {
64774,
},
["Transformación de Sif"] = {
64778,
},
["Salto cargado"] = {
64779,
64781,
64788,
64822,
},
["[DND] Joust Music"] = {
64780,
},
["Taxi: Entrada de Azshara a La Empalizada de Mor'shan"] = {
64782,
},
["Dispositivo de desplazamiento"] = {
64783,
},
["[DND] Herald Music"] = {
64787,
},
["Azshara Entrance to Mor'Shan Ramparts Taxi Spell"] = {
64789,
},
["Sangre del dios antiguo"] = {
64790,
64792,
},
["[DND] No Music"] = {
64794,
64857,
75766,
75783,
},
["[DND] Dalaran -> Argent Tournament"] = {
64795,
},
["[DND] NPC Whisper"] = {
64798,
},
["Piedra de cólera"] = {
64800,
},
["Murloc Bomb Bot Control End"] = {
64802,
},
["Darnassus derrotado"] = {
64805,
},
["[DND] NPC Whisper - Balance"] = {
64806,
},
["[DND] NPC Whisper - Lance"] = {
64807,
},
["El Exodar derrotado"] = {
64808,
},
["Gnomeregan derrotado"] = {
64809,
},
["Forjaz derrotado"] = {
64810,
},
["Orgrimmar derrotado"] = {
64811,
},
["Sen'jin derrotado"] = {
64812,
},
["Ciudad de Lunargenta derrotado"] = {
64813,
},
["Ventormenta derrotado"] = {
64814,
},
["Cima del Trueno derrotado"] = {
64815,
},
["Entrañas derrotado"] = {
64816,
},
["Item - Druid T8 Balance 2P Bonus"] = {
64818,
},
["Salto apabullante"] = {
64819,
64820,
64942,
64943,
126902,
126903,
211835,
211852,
211863,
398676,
398678,
398829,
398938,
406287,
406289,
406291,
406363,
406382,
408117,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
420961,
},
["Enojo de Elune"] = {
64823,
103919,
238519,
357439,
422534,
},
["Item - Druid T8 Balance 4P Bonus"] = {
64824,
},
["[DND] No Music - Trigger"] = {
64826,
},
["Murloc Kill Credit (Force spell to player)"] = {
64827,
},
["Threat Wipe Test"] = {
64828,
},
["[DND] Bested Trigger Gnomeregan"] = {
64830,
},
["[DND] Bested Trigger Darnassus"] = {
64831,
},
["[DND] Bested Trigger Ironforge"] = {
64832,
},
["[DND] Bested Trigger Orgrimmar"] = {
64833,
},
["[DND] Bested Trigger Sen'jin"] = {
64834,
},
["[DND] Bested Trigger Silvermoon"] = {
64835,
},
["[DND] Bested Trigger Stormwind"] = {
64836,
},
["[DND] Bested Trigger Thunder Bluff"] = {
64837,
},
["[DND] Bested Trigger Exodar"] = {
64838,
},
["[DND] Bested Trigger Undercity"] = {
64839,
},
["Puños flameantes"] = {
64842,
169804,
175341,
175345,
246907,
388854,
},
["Himno divino"] = {
64843,
64844,
70619,
125562,
131773,
282667,
282668,
},
["Caños de llamas rúnicos"] = {
64847,
64988,
},
["Runa flamante"] = {
64851,
64852,
64989,
64990,
},
["Summon Assassin Aura"] = {
64853,
},
["Item - Hunter T8 2P Bonus"] = {
64854,
},
["Item - Hunter T8 4P Bonus"] = {
64860,
},
["Disparo de precisión"] = {
64861,
244900,
428377,
},
["Invocar asesino"] = {
64862,
196329,
196407,
231604,
231620,
233221,
233235,
233236,
238646,
348745,
349921,
350062,
350064,
},
["Explosión rúnica"] = {
64864,
64945,
275980,
},
["Llama grabada rúnica"] = {
64865,
64946,
},
["Activar acechador periódico de Runa flamante"] = {
64866,
64947,
},
["Item - Mage T8 2P Bonus"] = {
64867,
},
["Praxis"] = {
64868,
},
["Item - Mage T8 4P Bonus"] = {
64869,
},
["Explosión zapadora"] = {
64873,
64875,
},
["Endurecer puños"] = {
64877,
},
["Item - Paladin T8 Retribution 2P Bonus"] = {
64878,
},
["Item - Paladin T8 Retribution 4P Bonus"] = {
64879,
},
["[DND] Squire Shut Off"] = {
64880,
},
["Item - Paladin T8 Protection 2P Bonus"] = {
64881,
},
["Item - Paladin T8 Protection 4P Bonus"] = {
64882,
},
["Égida"] = {
64883,
67631,
},
["[DND] Bested Any Fireworks"] = {
64885,
},
["[DND] Squire Cry"] = {
64886,
},
["[DND] Squire Laugh"] = {
64887,
},
["Item - Paladin T8 Holy 2P Bonus"] = {
64890,
},
["Alivio Sagrado"] = {
64891,
196779,
196781,
391154,
391156,
},
["[DND] Bested Argent Crusade"] = {
64892,
},
["[DND] Bested Trigger Argent Crusade"] = {
64893,
},
["Llanto de niño orco"] = {
64894,
},
["Item - Paladin T8 Holy 4P Bonus"] = {
64895,
},
["[DND] Player Lost  - Trigger"] = {
64896,
},
["Fundir metal"] = {
64897,
64968,
223068,
},
["Muerte instantánea de aracnópodo"] = {
64898,
64900,
},
["Símbolo de esperanza"] = {
64901,
265144,
},
["Fusión"] = {
64902,
64969,
145132,
145765,
352589,
363408,
363955,
364035,
364038,
365324,
365325,
366309,
366312,
389878,
419184,
419185,
419326,
423480,
423482,
431131,
1217954,
1217964,
},
["Fundir relámpagos"] = {
64903,
64970,
},
["Item - Priest T8 Shadow 2P Bonus"] = {
64906,
},
["Mente enrevesada"] = {
64907,
},
["Item - Priest T8 Shadow 4P Bonus"] = {
64908,
},
["Item - Priest T8 Healer 2P Bonus"] = {
64910,
},
["Poder disciplinado"] = {
64911,
},
["Item - Priest T8 Healer 4P Bonus"] = {
64912,
},
["Item - Rogue T8 2P Bonus"] = {
64914,
},
["Item - Rogue T8 4P Bonus"] = {
64915,
},
["Item - Shaman T8 Enhancement 2P Bonus"] = {
64916,
},
["Item - Shaman T8 Enhancement 4P Bonus"] = {
64917,
},
["Item - Shaman T8 Restoration 2P Bonus"] = {
64921,
},
["Item - Shaman T8 Restoration 4P Bonus"] = {
64922,
},
["Summon Possessed Murloc Bomb"] = {
64923,
},
["Forcecast Summon Murloc Bomb"] = {
64924,
},
["Item - Shaman T8 Elemental 2P Bonus"] = {
64925,
},
["Vermis de escarcha de Gladiador mortal"] = {
64927,
},
["Item - Shaman T8 Elemental 4P Bonus"] = {
64928,
},
["Item - Warlock T8 2P Bonus"] = {
64931,
},
["Item - Warlock T8 4P Bonus"] = {
64932,
},
["Item - Warrior T8 Protection 2P Bonus"] = {
64933,
},
["Item - Warrior T8 Protection 4P Bonus"] = {
64934,
64936,
},
["Item - Warrior T8 Melee 2P Bonus"] = {
64938,
},
["Item - Warrior T8 Melee 4P Bonus"] = {
64939,
},
["Cosmetic - Lightning Cloud Low"] = {
64965,
},
["Torreta de hielo"] = {
64966,
},
["Campo de relámpagos"] = {
64972,
132724,
132731,
136717,
136718,
137376,
137990,
138003,
309747,
378459,
378460,
},
["Caballo esquelético negro"] = {
64977,
},
["Invocar tentáculo derrotado aleatorio"] = {
64981,
282131,
},
["Invocar tentáculo triturador derrotado"] = {
64982,
},
["Invocar tentáculo constrictor derrotado"] = {
64983,
},
["Invocar tentáculo corruptor derrotado"] = {
64984,
},
["A lomos del relámpago"] = {
64986,
204357,
263821,
289874,
390397,
427337,
1257319,
},
["Big Blizzard Bear [PH]"] = {
64992,
64993,
},
["Invocar Azeroth"] = {
64994,
97460,
},
["Berserk VO Trigger"] = {
64995,
},
["Recreación"] = {
64996,
369060,
369178,
369180,
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Llegada"] = {
64997,
330312,
333681,
346543,
372112,
387208,
404051,
405212,
405320,
406813,
},
["Inspiración meteórica"] = {
64999,
65000,
},
["Trenza de pelo orco"] = {
65001,
},
["Recuerdo de Sif"] = {
65002,
},
["Recuerdos de amor"] = {
65003,
},
["Prontitud de los elementos"] = {
65004,
65005,
},
["Ojo de la madre de linaje"] = {
65006,
65007,
},
["Montar sobre Thessera"] = {
65009,
65423,
},
["Reducción de coste de hechizos"] = {
65010,
91171,
},
["Piedra de caldera"] = {
65011,
},
["Sello real del rey Llane"] = {
65012,
},
["Infusión de pirita"] = {
65013,
65014,
},
["Deforestation Credit"] = {
65015,
},
["Logro del Aliento de llamas"] = {
65016,
},
["Generic Quest Invisibility \"4,\" Quest"] = {
65017,
},
["Generic Quest Invisibility Detection 0 (DND)"] = {
65018,
},
["Piedra rúnica de Mjolnir"] = {
65019,
65020,
},
["New Auberdine: See Quest Invis 4"] = {
65021,
},
["[DND] Master Ends Duel"] = {
65022,
},
["Enfoque de Enjambre del guardián"] = {
65029,
},
["Aura de Robot bum 321"] = {
65032,
},
["Desgarro constrictor"] = {
65033,
},
["Veneno acídulo"] = {
65035,
},
["[DND] Create Tournament Brew"] = {
65036,
},
["[DND] Toss Tournament Brew"] = {
65039,
},
["Un fuego no tan amistoso"] = {
65040,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Teletransporte de La Prisión de Yogg-Saron"] = {
65042,
},
["Marchituelo"] = {
65046,
},
["Lighthouse Credit"] = {
65054,
},
["Magni Statue Credit"] = {
65055,
},
["Malfurion Visit Credit"] = {
65056,
},
["Ratchet Docks Credit"] = {
65057,
},
["Cairne Pyre Credit"] = {
65058,
},
["Sylvanas Visit Credit"] = {
65059,
},
["Descarga Crepuscular"] = {
65060,
78129,
84883,
103776,
103777,
186975,
343118,
343120,
343121,
},
["Teletransporte al Tranvía de Ulduar"] = {
65061,
},
["Descarga esmeralda"] = {
65063,
},
["Matriz de defensa"] = {
65070,
154916,
245259,
263868,
346579,
348080,
348081,
350419,
350827,
354682,
354686,
412737,
412738,
448230,
},
["Encadenado a los establos"] = {
65072,
},
["Compactador de basura"] = {
65073,
65106,
466336,
466337,
467109,
467132,
467135,
},
["Torre de Llamas"] = {
65075,
},
["Torre de Tormentas"] = {
65076,
},
["Torre de Escarcha"] = {
65077,
65079,
},
["Compactado"] = {
65078,
65105,
},
["Chatarra tallada"] = {
65080,
65104,
},
["Rompiendo las cadenas"] = {
65086,
},
["Visualización de sierra de recuperobot"] = {
65087,
},
["Hoja de sierra de robot chatarra"] = {
65088,
},
["Hojas de sierra"] = {
65089,
65090,
65102,
65103,
},
["Efecto de sonido de Hojas de sierra periódico"] = {
65093,
},
["Sonido de Hojas de sierra periódico"] = {
65094,
},
["Rechazo de elevador"] = {
65096,
65100,
},
["Thunder Peak: Invisibility - Alliance"] = {
65097,
},
["Thunder Peak: See Invisibility - Alliance"] = {
65098,
},
["Desplegar sierras de recuperobot"] = {
65099,
},
["Matar a todos los ensamblajes"] = {
65109,
},
["Ataque de ensamblaje"] = {
65110,
65111,
},
["Don de la Tierra"] = {
65115,
65132,
},
["Aviso de cierre de La Cámara de Archavon"] = {
65124,
},
["Capturando"] = {
65125,
84743,
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
124491,
124492,
133444,
156098,
166018,
184226,
184227,
184275,
184276,
190009,
190016,
223600,
244197,
253820,
253821,
253823,
253824,
255257,
255988,
256486,
256505,
258306,
317255,
318148,
319460,
332571,
357094,
471344,
1224403,
1231088,
1239174,
1280652,
},
["Brillo de fuego fatuo de Costaoscura"] = {
65127,
},
["Dead Target Missile Bug"] = {
65131,
},
["Invocar a asaltante Rompelanzas"] = {
65136,
},
["Malygos Periodic Aura"] = {
65137,
},
["Invocar vehículo de Keristrasza"] = {
65138,
},
["Montar a Keristrasza"] = {
65140,
},
["Generic Phase Shift 1"] = {
65141,
},
["Shatterspear Pass: See Quest Invis 1"] = {
65144,
},
["Shatterspear Pass: See Quest Invis 2"] = {
65145,
},
["Crear semilla de la tierra"] = {
65154,
},
["Transformación de fase 2"] = {
65157,
},
["Efecto de invocar Raíces férreas reforzadas"] = {
65158,
},
["Activar invocar Raíces férreas reforzadas"] = {
65159,
},
["Efecto de invocar Raíces férreas"] = {
65160,
},
["Activar invocar Raíces férreas"] = {
65161,
},
["Jugador monta sobre Keristrasza"] = {
65162,
},
["Velocidad +"] = {
65163,
82560,
},
["Portal Crepuscular"] = {
65164,
95012,
95013,
95014,
95209,
95210,
98094,
98109,
},
["[DND] Combatant Stun Aura"] = {
65165,
},
["Put Out The Fire: Summon Freezing Surger"] = {
65171,
},
["Thunder Peak: Invisibility - Horde"] = {
65175,
},
["Thunder Peak: See Invisibility - Horde"] = {
65176,
},
["[DND] Trigger End Combat"] = {
65177,
},
["Marea helada"] = {
65178,
},
["Shatterspear Pass: Quest Invisibility 1"] = {
65180,
},
["Phase Shift 1: Shatterspear Pass"] = {
65181,
},
["Invocar prole de Pellejo Venenoso"] = {
65183,
},
["Red Dragon Fireball Periodic"] = {
65185,
},
["Vortex: Summon Whirling Vortex"] = {
65186,
},
["Vórtice giratorio"] = {
65187,
164880,
},
["Protección de Costaoscura"] = {
65188,
},
["[DND] Defend Aura (09 seconds)"] = {
65190,
},
["Consumido"] = {
65191,
85261,
100932,
245024,
250464,
389068,
445794,
445795,
453865,
453938,
453939,
453940,
459285,
459286,
459419,
459428,
1263995,
1263997,
1299588,
},
["Protected from the Consumption"] = {
65193,
},
["Defend the Tree!: Character Script Cast From Gossip"] = {
65194,
},
["Crear aceite de brumazote"] = {
65196,
},
["Alimentar prole de Pellejo Venenoso"] = {
65200,
65258,
65265,
},
["Ghostly Cosmetic"] = {
65202,
188272,
414412,
429079,
474318,
1295163,
},
["Lanzar petróleo"] = {
65203,
125413,
125415,
132734,
},
["La Bestia liberada"] = {
65204,
},
["Desestabilización de matriz"] = {
65206,
65210,
},
["Desbaratar el artefacto"] = {
65207,
},
["Marchitar periódico"] = {
65212,
},
["Aura de Lanzar petróleo"] = {
65213,
},
["Inmolar señorial"] = {
65214,
},
["Conflagración infernal"] = {
65215,
},
["Venganza del Vórtice"] = {
65216,
},
["Invocar haz de luz del faro"] = {
65217,
},
["Despejar fuegos"] = {
65224,
65229,
65354,
},
["Rayo celestial"] = {
65231,
},
["Extinguir llamas"] = {
65232,
74359,
103160,
169833,
},
["Volver a El Vórtice"] = {
65233,
},
["Vortex: Whirling Vortex Ride Up & Down Aura"] = {
65234,
},
["Teletransporte a lugar seguro"] = {
65235,
220882,
303045,
303046,
303049,
303050,
339535,
450411,
1287043,
1287044,
},
["Charges Remaining: Summon Satchel Charge A"] = {
65236,
},
["Vortex: Lord Magmathar Kill Credit"] = {
65237,
},
["Muy bien alimentado"] = {
65247,
},
["Mares turbios"] = {
65249,
257073,
257079,
257084,
257265,
},
["Agujero de gusano"] = {
65250,
67833,
163830,
},
["Activar Agujero de gusano"] = {
65251,
},
["Mezcla de ira infinita"] = {
65252,
},
["Mezcla de la vermis de escarcha"] = {
65253,
},
["Mezcla de mojo puro"] = {
65254,
},
["Mezcla de sangrepiedra"] = {
65255,
},
["Aparición de Yoth'al"] = {
65259,
},
["Amenazar a Yoth'al"] = {
65261,
},
["Escala de equipo"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["Construir"] = {
65273,
65275,
188126,
188127,
188128,
188129,
188130,
188131,
188132,
188133,
188134,
188135,
188136,
188137,
188138,
188139,
188140,
188141,
188142,
188143,
188145,
188146,
189327,
189328,
189329,
189330,
189331,
189332,
189333,
189334,
189335,
189336,
189337,
189338,
189339,
189340,
189341,
189342,
189343,
189344,
189345,
189346,
189347,
189348,
189349,
189350,
189351,
189352,
189353,
189354,
189355,
189356,
189365,
189366,
189367,
189368,
189369,
189370,
189371,
189372,
189373,
189374,
189376,
189377,
189378,
189379,
189380,
189381,
189382,
189383,
189384,
189385,
189388,
189390,
189391,
189392,
189393,
189394,
189395,
189396,
189397,
189398,
189399,
189400,
189401,
189402,
189403,
189404,
189405,
189406,
189407,
189408,
189409,
189410,
189411,
189412,
189413,
189414,
189415,
189416,
189417,
189418,
190713,
191189,
191190,
191191,
191942,
191981,
410293,
},
["Nube de construcción"] = {
65274,
},
["Chamuscado"] = {
65280,
194365,
196232,
244091,
245097,
411118,
424595,
1220867,
},
["Marcar para artefacto"] = {
65300,
},
["Venomhide Raptor Daily Counter"] = {
65302,
},
["Equipar lanzallamas"] = {
65303,
},
["El artefacto vuelve a sonar"] = {
65305,
},
["Invocar pila de tesoros enterrados"] = {
65306,
},
["Titan's Terminal Quest Complete"] = {
65310,
},
["Fallo supermasivo"] = {
65311,
},
["Black Hole Credit"] = {
65312,
},
["Cosmetic - Polymorph Impact Visual"] = {
65313,
},
["In the Hands of the Perverse: See Invisibility Quest 2"] = {
65314,
},
["In the Hands of the Perverse: See Invisibility Quest 1"] = {
65315,
},
["In the Hands of the Perverse: Quest Invisibility 1"] = {
65316,
},
["In the Hands of the Perverse: Quest Invisibility 2"] = {
65317,
},
["In the Hands of the Perverse: See Invisibility Switch 1"] = {
65318,
},
["In the Hands of the Perverse: See Invisibility Switch 2"] = {
65319,
},
["Taxi: Zoramgar a la Avanzada Grito Infernal"] = {
65320,
},
["Zoramgar a Avanzada Grito Infernal"] = {
65321,
},
["Ride Vehicle Kologarn Arms"] = {
65343,
},
["Consumido por artefacto"] = {
65344,
},
["Mina de proximidad"] = {
65345,
65346,
156379,
167311,
},
["Unbound Fire Elemental Visual"] = {
65348,
},
["Llamar a huérfano Oráculo"] = {
65352,
},
["Llamar a huérfano wolvar"] = {
65353,
},
["Niebla devoradora"] = {
65356,
},
["Gata tricolor"] = {
65358,
},
["Silbato de huérfano Oráculo"] = {
65359,
},
["Silbato de huérfano wolvar"] = {
65360,
},
["Invocar tótem reconfortante energizado"] = {
65361,
},
["Caracola ocupada"] = {
65364,
},
["Elemental de fuego remanente"] = {
65366,
65367,
65368,
},
["Elemental de fuego furibundo"] = {
65369,
},
["Enfrentarse al jugador más cercano"] = {
65371,
},
["Summon Possessed Ancient Grove Hippogryph"] = {
65372,
},
["Protección de la fauna y flora"] = {
65373,
},
["Matron Aria Credit"] = {
65374,
},
["Grizzlemaw Credit"] = {
65378,
65379,
},
["Prole de Oráculo curiosa"] = {
65381,
},
["Cachorro wolvar curioso"] = {
65382,
},
["Mount Hippogryph Cue"] = {
65383,
},
["Montar sobre hipogrifo del Páramo"] = {
65384,
},
["Grove Hippogryph Takes Off"] = {
65385,
},
["Honrar a los muertos"] = {
65386,
65495,
},
["Bronze Dragonsrhine Credit"] = {
65391,
},
["Bronze Dragonshrine Credit"] = {
65392,
},
["Flores de los muertos"] = {
65393,
},
["Ping Passenger One"] = {
65394,
187543,
},
["Sombra de Shadumbra"] = {
65396,
},
["Eye of the Vortex - Detect Quest Invisibility 1"] = {
65397,
},
["Eye of the Vortex - Detect Quest Invisibility 2"] = {
65398,
},
["Eye of the Vortex - Detect Quest Invisibility 3"] = {
65399,
},
["Empacho comatoso"] = {
65400,
},
["Force Player to Summon Mount"] = {
65401,
},
["¡Vuelve al Refugio de la Algaba!"] = {
65404,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport"] = {
65405,
},
["Favor de la diosa"] = {
65408,
},
["En la pesadilla"] = {
65409,
},
["Defend the Tree!: Shade of Shadumbra's Low Health Boss Emote"] = {
65413,
},
["Demoledor Grito de Guerra explota"] = {
65417,
},
["Force Cast Ride Thessera (Cave)"] = {
65424,
},
["Eye of the Vortex - Detect Quest Invisibility 4"] = {
65425,
},
["Merodear"] = {
65426,
},
["Canal de Sangre vil"] = {
65427,
},
["Invocar sumo Oráculo Soo-lito"] = {
65428,
},
["Artefacto explota"] = {
65429,
},
["Invocar anciano Kekek"] = {
65430,
},
["Dan's Change Vehicle"] = {
65431,
},
["Tendril from Below: Base Effect"] = {
65432,
},
["Lanzar explosivo de Rotagiro"] = {
65433,
65550,
},
["Submerge & Despawn"] = {
65434,
},
["Reconstruir artefacto"] = {
65435,
},
["Elekk rosa tamaño pinta"] = {
65436,
65437,
},
["Deflagración de vagón roto"] = {
65438,
},
["Vermis de escarcha de Gladiador furioso"] = {
65439,
},
["Explotar vagón: haz"] = {
65440,
},
["Remove See Invis"] = {
65445,
99671,
},
["Tendril from Below: Constrict Cover"] = {
65447,
},
["Tendril from Below: Constrict Ride Vehicle"] = {
65448,
},
["Master's Glaive Intelligence Credit"] = {
65449,
65463,
},
["Oprimir"] = {
65450,
71816,
78340,
151800,
},
["Utilizando controlador de minizepelín"] = {
65451,
},
["Abrazo del viento"] = {
65453,
},
["Pan de muerto"] = {
65454,
},
["Explode Demon Trigger"] = {
65456,
},
["Explode Demon Shrink"] = {
65457,
},
["Defend the Tree!: Shade of Shadumbra's Boss Emote Controller"] = {
65458,
},
["Vela de espíritu"] = {
65459,
65460,
},
["Montar Ardeanaar"] = {
65461,
},
["Explode Demon Shrink Countdown"] = {
65462,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport Controller"] = {
65464,
},
["Defend the Tree!: Quest Completion - Exit Shade of Shadumbra"] = {
65465,
},
["Montar sobre kodo de caravana"] = {
65466,
},
["Explode Demon Trigger Countdown"] = {
65467,
},
["Montar sobre jinete del viento"] = {
65469,
},
["Force Master Ride Wind Rider"] = {
65470,
},
["Invocar jinete del viento"] = {
65478,
333254,
398238,
403029,
},
["¡Vuelve a la base!"] = {
65481,
},
["Soltar desde fase"] = {
65484,
},
["Mount Caravan Kodo Cue (Part 01)"] = {
65485,
},
["Invocar kodo parte 1"] = {
65486,
},
["Lanzar explosivo"] = {
65489,
117631,
},
["Armado y peligroso"] = {
65491,
},
["Arre"] = {
65493,
96609,
96745,
},
["Llamar a un kodo de carga"] = {
65494,
},
["Invocar asaltante Crines de Acero enfurecido"] = {
65496,
},
["Quest Invisibility Detection 3"] = {
65497,
},
["See Invis Quest Aura"] = {
65498,
},
["Quest Invisibility 3"] = {
65499,
},
["Invocar compañero de juegos Aleta Invernal"] = {
65500,
},
["Invocar compañero de juegos de Avalancha"] = {
65501,
},
["Playmates Credit"] = {
65502,
65503,
},
["Activador de fase de constelación"] = {
65508,
},
["Efecto de fase de constelación"] = {
65509,
},
["Gossip NPC Appearance - Brewfest"] = {
65511,
},
["Marcar huérfano Oráculo"] = {
65512,
},
["Marcar huérfano wolvar"] = {
65513,
},
["Limpiar lágrima de Elune"] = {
65514,
},
["Krolg's Hut: Area Applied Force Reaction"] = {
65515,
},
["Invocar cazadora centinela"] = {
65517,
},
["Cosmetic - Moonfire Visual (Impact Only - Large)"] = {
65518,
},
["A Trip to the Moonwell: Cleanse Elune's Tear 02"] = {
65519,
},
["Gossip NPC Appearance - Winter Veil"] = {
65522,
},
["Gossip NPC Appearance - Default"] = {
65523,
},
["Gossip NPC Appearance - Lunar Festival"] = {
65524,
},
["Gossip NPC Appearance - Hallow's End"] = {
65525,
},
["Gossip NPC Appearance - Midsummer"] = {
65526,
},
["Gossip NPC Appearance - Spirit of Competition"] = {
65527,
},
["Gossip NPC Appearance - Pirates' Day"] = {
65528,
},
["Gossip NPC Appearance - Day of the Dead (DotD)"] = {
65529,
},
["Sentinel Kill Credit"] = {
65530,
},
["Alexstrasza Credit"] = {
65531,
65532,
},
["Thrower Kill Credit"] = {
65537,
},
["Invocar lanzagujas"] = {
65538,
},
["Marcar lanzador"] = {
65539,
},
["Ban'ethil Barrow Den: See Quest Invis 1"] = {
65548,
},
["Ban'ethil Barrow Den: See Quest Invis 2"] = {
65549,
},
["Impacto de Ardeanaar"] = {
65551,
},
["CSA Dummy Effect Self 2"] = {
65552,
},
["CSA Dummy Effect Self 3"] = {
65553,
},
["CSA Dummy Effect Self 4"] = {
65554,
},
["CSA Dummy Effect Self 5"] = {
65555,
},
["Dismount Caravan Kodo Cue (Part 01)"] = {
65557,
},
["Guiding Mist Visual"] = {
65558,
},
["Invocar bruma orientadora"] = {
65560,
},
["AICast Summon Guiding Mist"] = {
65562,
},
["CSA Dummy Effect Self 6"] = {
65563,
},
["Great One Credit"] = {
65564,
},
["Hemet Credit"] = {
65565,
},
["Summon Blastraaar Bunny"] = {
65568,
},
["Tendril from Below: Constrict Cover vs. NPC"] = {
65569,
},
["Ofrenda de cristal"] = {
65571,
},
["Gossip NPC - Sanctuary Check"] = {
65572,
},
["Alarmado"] = {
65575,
},
["¡Acribillado!"] = {
65576,
67531,
},
["¡Justo en el ojo!"] = {
65578,
},
["Aterrizar Thessera"] = {
65579,
},
["Red de Grol'dom"] = {
65580,
},
["Atrapado en red"] = {
65581,
},
["Preparando rifle de aire comprimido"] = {
65582,
},
["Remove Phase"] = {
65583,
},
["Crecimiento de naturaleza"] = {
65584,
},
["¡Punto de perdigón!"] = {
65591,
},
["[DND] Pellet Point Visual"] = {
65592,
},
["[DND] Pellet Points Visual Max"] = {
65593,
},
["Cancelar Agarre pétreo"] = {
65594,
},
["Invocar Crines de Acero atado"] = {
65595,
},
["Hogtied Razormane Rope"] = {
65596,
},
["Bomba de luz"] = {
65598,
},
["Get a Hogtied Razormane"] = {
65599,
},
["Golpéame"] = {
65600,
100446,
},
["Arrastrar jabaespín Crines de Acero"] = {
65601,
},
["Venganza de Elune"] = {
65602,
66163,
241238,
},
["Entregar Crines de Acero atado"] = {
65603,
},
["Invocar aliado de la naturaleza"] = {
65604,
},
["Semilla detonadora"] = {
65605,
65624,
},
["Sanación de luz de luna"] = {
65606,
},
["Gafas birratizadoras"] = {
65607,
},
["Razormane Dragging Aura"] = {
65608,
},
["w"] = {
65609,
},
["Razormane Dragging Trigger"] = {
65610,
},
["Lanzar muñeca de trapo"] = {
65611,
65613,
65614,
},
["Corazón corrupto"] = {
65615,
300435,
},
["Mantener muñeca de trapo"] = {
65616,
},
["Estado de Mantener muñeca de trapo"] = {
65617,
},
["Pregúntame"] = {
65618,
},
["Pégame"] = {
65619,
},
["Dame un puñetazo"] = {
65620,
},
["Hazme cosquillas"] = {
65621,
},
["Vara de Dartol"] = {
65622,
65752,
},
["Inclínate ante mí"] = {
65623,
},
["Angelito"] = {
65628,
},
["Desagradable"] = {
65629,
},
["Starfall State Visual"] = {
65630,
74265,
},
["Soleado"] = {
65631,
},
["Visualización de Eclipse"] = {
65632,
},
["Visualización de lanzamiento Arcano"] = {
65633,
},
["Charm Break Hardcoded"] = {
65634,
},
["Gran elekk rojo"] = {
65637,
},
["Sable de la luna presto"] = {
65638,
},
["Halcón zancudo rojo presto"] = {
65639,
},
["Corcel gris presto"] = {
65640,
},
["Gran kodo dorado"] = {
65641,
},
["Turbozancudo"] = {
65642,
},
["Carnero violeta presto"] = {
65643,
},
["Raptor morado presto"] = {
65644,
},
["Caballo de guerra esquelético blanco"] = {
65645,
},
["Lobo burdeos presto"] = {
65646,
},
["Bomba fétida de bromista"] = {
65649,
},
["Tiro con arco de centinela de Astranaar"] = {
65650,
},
["Activar bomba fétida"] = {
65652,
},
["Misil de bomba fétida"] = {
65653,
},
["Summon Doomchucker"] = {
65655,
},
["Invocar Sombra de los kaldorei"] = {
65656,
65668,
65672,
65674,
65676,
},
["Forcecast Summon Shade of the kaldorei"] = {
65657,
65678,
},
["Sin grímpola"] = {
65659,
},
["Invocar kodo parte 2"] = {
65662,
},
["Llamar a un kodo de carga 2"] = {
65663,
},
["Raptor Pellejo Venenoso 1,25"] = {
65664,
},
["Raptor Pellejo Venenoso 1,50"] = {
65665,
},
["Raptor Pellejo Venenoso 1,75"] = {
65666,
},
["Mount Caravan Kodo Cue (Part 02)"] = {
65669,
},
["Combustible de guerra azul"] = {
65673,
},
["Lleno"] = {
65675,
65677,
359057,
359071,
359725,
},
["Forcecast Summon Shade of the Kaldorei"] = {
65679,
65680,
65681,
},
["Guerra-bot"] = {
65682,
},
["Combustible de guerra rojo"] = {
65683,
},
["Esencia de la oscuridad"] = {
65684,
272277,
},
["[DND] Warbot Lightning"] = {
65685,
65718,
},
["Esencia de la Luz"] = {
65686,
220356,
},
["[DND] Warbot - Periodic Aura -  Lightning - Red"] = {
65687,
},
["Interrupción de Flooz"] = {
65688,
},
["[DND] Warbot - Periodic Aura - Lightning Blue"] = {
65689,
},
["[DND] Warbot - Periodic Trigger - Blue"] = {
65690,
},
["[DND] Warbot - Periodic Aura - Blue"] = {
65691,
},
["Invocar Filo Ardiente"] = {
65692,
96513,
96786,
},
["[DND] Warbot - Trigger - Move To Battle-Bot"] = {
65693,
},
["[DND] Warbot Melee"] = {
65694,
},
["Dismount Caravan Kodo Cue (Part 02)"] = {
65695,
},
["Invocar perseguir objetivo"] = {
65696,
65701,
96783,
96784,
96938,
96939,
},
["The Skunkworks/Silverwind Refuge: See Invisibility - Alliance"] = {
65697,
},
["[DND] Warbot - Periodic Aura - Red"] = {
65698,
},
["[DND] Warbot - Periodic Trigger - Red"] = {
65699,
},
["Flooz Test"] = {
65700,
},
["Summon Chase Targets Cue"] = {
65702,
96782,
},
["[DND] Warbot Suicide"] = {
65703,
},
["Machaque de cara"] = {
65704,
96792,
131090,
},
["Impacto de Flooz"] = {
65706,
},
["[DND] Warbot Damage Self"] = {
65707,
},
["Atacar cola"] = {
65708,
70865,
96785,
115559,
},
["Bolyun's Camp: Invisibility 01"] = {
65709,
},
["Bolyun's Camp: Invisibility 02"] = {
65710,
},
["Aura de esencia de la luz"] = {
65712,
},
["Golpear a asaltante en la cara"] = {
65713,
96806,
},
["Bolyun's Camp: See Invisibility 01"] = {
65714,
},
["Bolyun's Camp: See Invisibility 02"] = {
65715,
},
["In a Bind: See Invisibility Switch 1"] = {
65716,
},
["In a Bind: See Invisibility Switch 2"] = {
65717,
},
["Oscuridad potenciada"] = {
65724,
},
["[DND] Explosion"] = {
65725,
},
["Asesina de Vallefresno invisible"] = {
65726,
},
["The Shrine of Aessina: Quest Phase Shift I"] = {
65727,
},
["Efecto de portal: Península del Fuego Infernal, Alianza"] = {
65728,
},
["Efecto de portal: Península del Fuego Infernal, Horda"] = {
65729,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["The Shrine of Aessina: See Invisibility 01"] = {
65732,
},
["The Last Stand: Invisibility 01"] = {
65733,
},
["Cosmetic - Blacksmith Smoke (Chest)"] = {
65734,
},
["Escabullida del asesino"] = {
65736,
},
["Jinx's Goggles Dummy Aura"] = {
65738,
},
["Rayo de detección de elfos de Jinx"] = {
65739,
},
["Colocar estandarte Sangradientes"] = {
65740,
},
["Wellspring Hovel: See Quest Invis 1"] = {
65742,
},
["Upper Deck - Chicken Mount"] = {
65744,
},
["Senda de Cenarius"] = {
65745,
174063,
211370,
},
["Luz potenciada"] = {
65748,
},
["Invocar guía de Tonga"] = {
65751,
},
["Ojos de Tonga"] = {
65753,
},
["[DND] Warbot Attack Aura"] = {
65755,
},
["True Power of the Rod: See Invisibility 3 - Alliance"] = {
65756,
},
["True Power of the Rod: Character Force Cast From Gossip"] = {
65757,
},
["True Power of the Rod: Quest Invisibility 3"] = {
65758,
},
["Comenzar ¡Eres la bomba!"] = {
65759,
},
["Invocar trituradora modificada"] = {
65760,
},
["Garras extraafiladas"] = {
65762,
},
["Invocar espíritu de Tonga"] = {
65763,
},
["Force Master Ride Shredder"] = {
65764,
},
["Oleada de Luz"] = {
65766,
109186,
114255,
128654,
176640,
176666,
1247200,
},
["Oleada de luz"] = {
65767,
},
["Oleada oscura"] = {
65769,
254194,
254200,
254202,
254204,
270340,
270341,
361633,
1295603,
1295606,
},
["Summon Ashenvale Guardian 00"] = {
65770,
},
["Thunderhead Summit Quest Start"] = {
65771,
},
["Thunderhead Summit Quest Credit"] = {
65773,
},
["Escarabajo de enjambre"] = {
65774,
},
["Mandíbulas empapadas en ácido"] = {
65775,
},
["Bola de chicle rosa"] = {
65780,
},
["Efecto de bola de chicle rosa"] = {
65781,
},
["Crear bola de chicle rosa"] = {
65782,
},
["Piñata ogra"] = {
65783,
},
["En marcha"] = {
65784,
},
["Generic Eject All Passengers"] = {
65785,
},
["Lanzar hoja de sierra"] = {
65786,
67212,
},
["Montón de caramelos"] = {
65788,
1262890,
},
["Bola de la luz pasiva"] = {
65794,
66312,
},
["Luz desatada"] = {
65795,
68997,
68999,
177264,
264652,
264654,
334447,
},
["Bola de la oscuridad pasiva"] = {
65796,
66314,
},
["Aturdimiento de trituradora"] = {
65803,
},
["Plantar estandarte de la Horda"] = {
65804,
248105,
},
["Summon Ashenvale Archers 00"] = {
65805,
},
["Tiro con arco de arquera de Vallefresno"] = {
65806,
},
["Oscuridad desatada"] = {
65808,
341273,
341282,
341291,
},
["Efecto 2 de esencia de la luz"] = {
65811,
},
["Efecto de Lluvia de estrellas"] = {
65822,
},
["Summon Ashenvale Archers 01"] = {
65823,
},
["Summon Ashenvale Archers 02"] = {
65824,
},
["Clic neutral de estandarte de aeropuerto"] = {
65825,
},
["Clic neutral de estandarte de los muelles"] = {
65826,
},
["Efecto 2 de Esencia de la oscuridad"] = {
65827,
},
["Oleada de velocidad"] = {
65828,
},
["Summon Ashenvale Guardian 01"] = {
65829,
},
["Summon Ashenvale Archers 03"] = {
65830,
},
["Condición de la bomba: Excelente"] = {
65831,
65898,
},
["Condición de la bomba: 80%"] = {
65832,
},
["Condición de la bomba: 60%"] = {
65833,
},
["Condición de la bomba: 40%"] = {
65834,
},
["Condición de la bomba: Crítica"] = {
65835,
},
["Hechizo de salida de trituradora con otro propósito"] = {
65836,
},
["Latigazo de vid"] = {
65837,
231454,
362934,
},
["Master Dummy 80%"] = {
65838,
},
["Master Dummy 60%"] = {
65839,
},
["Master Dummy 40%"] = {
65840,
},
["Master Dummy 20%"] = {
65841,
},
["Esporas desagradables"] = {
65842,
},
["Summon Ashenvale Archers 04"] = {
65844,
},
["Summon Ashenvale Archers 05"] = {
65845,
},
["Summon Ashenvale Guardian 02"] = {
65846,
},
["Summon Ashenvale Guardian 03"] = {
65847,
},
["Summon Ashenvale Guardian 04"] = {
65848,
},
["Plantar cultivo de hongos"] = {
65849,
},
["Summon Ashenvale Archers 06"] = {
65850,
},
["Summon Ashenvale Archers 07"] = {
65851,
},
["Summon Ashenvale Guardian 05"] = {
65852,
},
["Summon Ashenvale Guardian 06"] = {
65853,
},
["Enjambre de insectos"] = {
65855,
83017,
114506,
114512,
114515,
118073,
125010,
131394,
165154,
182907,
210507,
215169,
247076,
251730,
251735,
353652,
415462,
},
["Escudo de la luz"] = {
65858,
},
["Escarcha permanente"] = {
65872,
65882,
66185,
66193,
68786,
70326,
86081,
86082,
207200,
341932,
341933,
372736,
372739,
421173,
461089,
},
["Autorrechazo"] = {
65873,
105528,
117525,
287141,
322807,
348481,
},
["Escudo de la oscuridad"] = {
65874,
117697,
219646,
1302825,
},
["Pacto de las Gemelas"] = {
65875,
65876,
},
["Poder de las Gemelas"] = {
65879,
65916,
},
["Trampa de Escarcha"] = {
65880,
72215,
72216,
80018,
128951,
165769,
245459,
},
["Bomba de sanación"] = {
65886,
69361,
69554,
88394,
88395,
},
["Reparar bomba"] = {
65887,
},
["Summon Ashenvale Archers 08"] = {
65888,
},
["Summon Ashenvale Archers 09"] = {
65889,
},
["Summon Ashenvale Archers 10"] = {
65890,
},
["Summon Ashenvale Archers 11"] = {
65891,
},
["Summon Ashenvale Archers 12"] = {
65892,
},
["Summon Ashenvale Archers 13"] = {
65893,
},
["Summon Ashenvale Guardian 07"] = {
65894,
},
["Summon Ashenvale Guardian 08"] = {
65895,
},
["Summon Ashenvale Guardian 09"] = {
65896,
},
["Summon Ashenvale Guardian 10"] = {
65897,
},
["Master Dummy Healed"] = {
65899,
},
["Summon Ashenvale Guardian 11"] = {
65900,
},
["Summon Ashenvale Guardian 12"] = {
65901,
},
["Summon Ashenvale Guardian 13"] = {
65902,
},
["Summon Ashenvale Guardian 14"] = {
65903,
},
["Summon Ashenvale Archers 14"] = {
65904,
},
["Summon Ashenvale Archers 15"] = {
65905,
},
["Summon Ashenvale Archers 16"] = {
65906,
},
["Summon Ashenvale Guardian 15"] = {
65907,
},
["Summon Ashenvale Guardian 16"] = {
65908,
},
["Summon Ashenvale Guardian 17"] = {
65909,
},
["Summon Ashenvale Guardian 18"] = {
65910,
},
["Enable Vehicle Abilities"] = {
65911,
},
["Luz de luna"] = {
65912,
66164,
102479,
260478,
299283,
425004,
425006,
},
["Deshabilitar trituradora"] = {
65914,
},
["Remove Player Aura"] = {
65915,
},
["Gallo mágico"] = {
65917,
66122,
66123,
66124,
},
["Persecución de púas"] = {
65920,
65921,
65922,
65923,
66169,
66170,
66181,
67470,
},
["Asalto inexorable"] = {
65925,
278662,
278670,
},
["Carga aturdidora"] = {
65929,
96273,
},
["Enfrentarse al jugador más cercano 2"] = {
65933,
},
["Criatura: emoción: eructo"] = {
65937,
},
["Zoom 15"] = {
65942,
},
["Zoom 30"] = {
65944,
},
["Zoom 5"] = {
65945,
},
["Presura Val'kyr"] = {
65949,
},
["Toque de la Luz"] = {
65950,
125561,
385349,
385352,
385354,
},
["Invocar can de sangre gilneano"] = {
65953,
},
["Experiencia"] = {
65964,
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
1270182,
},
["Agazapar + Miedo"] = {
65965,
},
["Bamm Megabomb: Shooting - Cosmetic"] = {
65977,
},
["Arma Lengua de Fuego"] = {
65979,
78150,
78273,
160098,
160099,
318038,
319778,
334294,
420257,
420281,
},
["Sumersión de Anub'arak"] = {
65981,
},
["Atracción de marea"] = {
65984,
286991,
},
["Permanent Feign Death (Root Silence Pacify)"] = {
65985,
},
["Arma vorágine"] = {
65986,
65988,
78152,
78153,
159513,
187880,
187881,
187890,
295547,
295548,
344179,
412692,
420263,
420266,
467442,
1219440,
},
["Destrucción del churumbele"] = {
65996,
},
["VOLUNTARY Exit Spell"] = {
65999,
},
["People-Ported"] = {
66002,
},
["Mano de protección"] = {
66009,
87772,
150630,
151703,
},
["Tajo congelante"] = {
66012,
},
["Frío penetrante"] = {
66013,
1258437,
1283767,
},
["Absorber corrupción"] = {
66015,
},
["Explotar mina de trituradora"] = {
66016,
},
["Muerte detonante"] = {
66022,
},
["Echar red a trituradora"] = {
66024,
},
["Aura de Muerte detonante"] = {
66025,
},
["Quemar red"] = {
66026,
},
["Forcecast Vengeance of Elune"] = {
66027,
},
["Grunty"] = {
66030,
67370,
},
["Autorrechazo 5"] = {
66033,
301642,
399938,
},
["Abrir la puerta del Túmulo de Ban'ethil"] = {
66039,
},
["Forcecast Summon Gilnean Bloodhound"] = {
66040,
},
["Vórtice de la luz"] = {
66046,
66048,
},
["Lúpulo enano fresco"] = {
66050,
},
["Lúpulo goblin fresco"] = {
66051,
},
["Lúpulo de la Fiesta de la Cerveza fresco"] = {
66052,
},
["Vórtice de la oscuridad"] = {
66058,
66059,
},
["Creature Special 2 Dummy Cooldown"] = {
66061,
},
["Punta de las Gemelas"] = {
66069,
66075,
},
["Trabazón con la Naturaleza"] = {
66071,
170856,
247563,
},
["Ataque de las Gemelas Val'kyr"] = {
66072,
66073,
},
["Efecto de portal: Península del Fuego Infernal: Error: Nivel demasiado bajo"] = {
66074,
},
["Bullet Summon Trigger"] = {
66077,
},
["Light Bullet Summon Effect"] = {
66078,
},
["Aura de guardiana cazadora"] = {
66080,
},
["Huntress Guardian Effect"] = {
66082,
},
["Flechas de relámpagos"] = {
66083,
66084,
66085,
66095,
},
["Hipogrifo de El Pacto de Plata"] = {
66087,
},
["Dracohalcón Atracasol"] = {
66088,
},
["Corcel quel'dorei"] = {
66090,
},
["Halcón zancudo Atracasol"] = {
66091,
},
["Vermizo fulgurante"] = {
66096,
66101,
66102,
},
["Rocket Scouting: Summon Short Range Goblin Probe"] = {
66106,
},
["Dark Bullet Summon Effect"] = {
66107,
},
["Montar en sonda goblin de corto alcance"] = {
66108,
},
["Rocket Scouting: Rocket Blast"] = {
66110,
},
["Mano de libertad"] = {
66115,
},
["Sujetar llave"] = {
66119,
},
["Crear marca de Honor Grito de Guerra (empate)"] = {
66126,
},
["Up, Up & Away!: Kill Credit + Explosion"] = {
66127,
},
["Frenesí de araña"] = {
66128,
66129,
},
["Forcecast Summon Sentinel Huntress"] = {
66130,
},
["Empatía gemela"] = {
66132,
66133,
},
["Goblin Escape Pods: Summons Controller"] = {
66136,
},
["Goblin Escape Pods: Summon Live Goblin Survivor"] = {
66137,
},
["Goblin Escape Pods: Summon Dead Goblin Survivor"] = {
66138,
},
["Creature - Ogre - Wear Pirate Hat (DGK)"] = {
66139,
},
["Light Bullet Summon Trigger"] = {
66140,
},
["Dark Bullet Summon Trigger"] = {
66141,
},
["Bomb-Throwing Monkey: Cosmetic Throw Bomb"] = {
66142,
},
["Do it Yourself: Cat's Mark - Sudsy"] = {
66146,
},
["Bullet Controller Periodic"] = {
66149,
},
["Bullet Controller Summon Periodicc Effect Light"] = {
66150,
},
["Bullet Controller Summon Effect Dark"] = {
66151,
},
["Bullet Controller Summon Periodic Trigger Light"] = {
66152,
},
["Bullet Controller Summon Periodic Trigger Dark"] = {
66153,
},
["Crear esquemas de barco"] = {
66155,
},
["Defensor honorable"] = {
66157,
68652,
},
["Colocar bomba lapa"] = {
66165,
},
["Cancel Vengeance of Elune"] = {
66166,
},
["Marioneta macabra"] = {
66175,
},
["Romper esposas"] = {
66176,
},
["Runa constante"] = {
66187,
},
["Golpe letal de mano izquierda"] = {
66188,
283547,
},
["Pregolpe"] = {
66189,
},
["Activation Trigger"] = {
66194,
},
["Golpe de Escarcha de mano izquierda"] = {
66196,
283530,
},
["Llama de la Legión"] = {
66197,
66199,
66200,
66201,
66877,
184289,
184290,
457430,
457431,
},
["Asolar con mano izquierda"] = {
66198,
283522,
1264083,
},
["Sonar cuerno de señales de pirata"] = {
66204,
},
["Immunity Trigger"] = {
66205,
},
["Nivel"] = {
66208,
},
["Toque de Jaraxxus"] = {
66209,
},
["Maldición del infierno"] = {
66210,
66211,
},
["Insignia Lobo Gélido"] = {
66213,
66214,
},
["Invocar árbol de fuego"] = {
66219,
66225,
},
["Jinx Timer"] = {
66220,
},
["Jinx Reset"] = {
66221,
},
["Fizel"] = {
66222,
},
["Motín completado"] = {
66226,
},
["Ver portal de pilares de fuego"] = {
66234,
},
["Incinerar carne"] = {
66237,
66243,
},
["Teletransporte a: Torneo Argenta"] = {
66238,
},
["Estandarte del cruzado Argenta"] = {
66241,
},
["Inferno ardiente"] = {
66242,
},
["Fragmentos de pedrusco"] = {
66247,
},
["Azote de pedrusco"] = {
66249,
145519,
},
["Pasa el pavo"] = {
66250,
},
["Erupción infernal"] = {
66252,
66253,
66255,
66258,
100749,
207881,
207883,
207887,
211457,
248253,
410020,
411647,
},
["Invocar ciclón de fuego"] = {
66254,
},
["Canal ocular"] = {
66256,
},
["Tiro con arco"] = {
66257,
},
["Pasa el relleno"] = {
66259,
},
["Pasa la tarta"] = {
66260,
},
["Pasa los arándanos"] = {
66261,
},
["Pasa las batatas"] = {
66262,
},
["Portal abisal"] = {
66263,
66264,
66269,
104625,
104648,
150795,
150796,
150797,
155062,
186951,
224363,
233246,
233247,
267217,
267218,
273544,
273587,
277607,
277608,
303980,
303981,
303982,
303986,
303987,
314032,
314033,
418544,
1245168,
1251809,
1251814,
1256205,
},
["Bombas de seforio"] = {
66265,
},
["Acelerón de velocidad automático"] = {
66267,
},
["Colocar una bomba de seforio"] = {
66268,
},
["Codocad tdampa de daptod"] = {
66280,
},
["Punta de dolor giratoria"] = {
66281,
66283,
66285,
66316,
68727,
},
["Gemido de tdampa pada daptodes"] = {
66282,
},
["Llenad tdampa de daptod"] = {
66286,
},
["Montar sobre vehículo de Maestra de dolor"] = {
66287,
},
["Atiborrado con batatas"] = {
66292,
},
["Atiborrado con relleno"] = {
66293,
},
["Atiborrado con tarta"] = {
66294,
},
["Atiborrado con arándanos"] = {
66295,
},
["Velo de sombras"] = {
66296,
66305,
307202,
362264,
362265,
362266,
1250738,
1250833,
},
["Tocar bocina"] = {
66298,
},
["Radio"] = {
66299,
},
["A fondo"] = {
66300,
},
["Rolling with my Homies: Hot Rod - Knockback"] = {
66301,
},
["Traje de peregrino"] = {
66303,
},
["Sombrero de peregrino"] = {
66304,
},
["Atontador de cinturón goblin To-2-en-1"] = {
66306,
},
["Recién despertado"] = {
66311,
},
["[DND] Spawn Grow"] = {
66321,
102754,
},
["Fourth and Goal: Summon Deathwing"] = {
66322,
},
["Perforador nerubiano"] = {
66324,
66332,
66333,
},
["Efecto de ataque de Lord Jaraxxus"] = {
66326,
},
["Ataque de Lord Jaraxxus"] = {
66327,
},
["Send Local Event 21959 to Stonetalon Spider"] = {
66329,
},
["Pisotón pasmante"] = {
66330,
},
["Beso de la Maestra"] = {
66334,
66335,
66336,
66359,
66425,
},
["Ojo de Zul regio"] = {
66338,
},
["Invocar escarabajo"] = {
66339,
66340,
310660,
},
["Salto a mano"] = {
66342,
},
["Spectator - Force Chant"] = {
66345,
66348,
66349,
66350,
66352,
66353,
66354,
66355,
66356,
66357,
},
["Grímpola de Lunargenta"] = {
66360,
},
["Grímpola de la Cruzada Argenta"] = {
66361,
},
["Grímpola de El Exodar"] = {
66362,
},
["Grímpola de Forjaz"] = {
66363,
},
["Grímpola de la Espada de Ébano"] = {
66364,
},
["Grímpola de Entrañas"] = {
66365,
},
["Grímpola de Gnomeregan"] = {
66366,
},
["Grímpola de Ventormenta"] = {
66367,
},
["Grímpola de Darnassus"] = {
66368,
},
["Grímpola de Orgrimmar"] = {
66369,
},
["Grímpola de Cima del Trueno"] = {
66370,
},
["Grímpola de Sen'jin"] = {
66371,
},
["[DND] Pass The Cranberries Achievement"] = {
66372,
},
["[DND] Pass The Turkey Achievement"] = {
66373,
},
["[DND] Pass The Pie Achievement"] = {
66374,
},
["[DND] Pass The Stuffing Achievement"] = {
66375,
},
["[DND] Pass The Sweet Potatoes Achievement"] = {
66376,
},
["Tajo shivaísta"] = {
66378,
},
["[DND] Argent Raid - Spectator - Force Response - Salute"] = {
66382,
66383,
},
["[DND] Argent Raid - Spectator - Force Response - Cheer"] = {
66384,
66385,
},
["[DND] Argent Raid - Spectator - Force Response - Rude"] = {
66386,
66387,
},
["Dar la extremaunción"] = {
66390,
},
["Spectator - FX - Trigger - Fireworks - Orc"] = {
66391,
},
["Bólido"] = {
66392,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Argent Raid - Fireworks - Red"] = {
66400,
},
["Spectator - FX - Trigger - Fireworks - Human"] = {
66401,
},
["Argent Raid - Fireworks - Blue"] = {
66402,
},
["Rolling with my Homies: Invisibility 01 - \"Ace\""] = {
66403,
},
["Rolling with my Homies: Invisibility 02 - \"Gobber\""] = {
66404,
},
["Rolling with my Homies: Invisibility 03 - \"Izzy\""] = {
66405,
},
["¡Snoboldado!"] = {
66406,
},
["Sacudir"] = {
66408,
86145,
444659,
444841,
454765,
1254354,
1254378,
},
["Argent Raid - Spectator - Master - FX - Fireworks"] = {
66409,
},
["Argent Raid - Spectator - Master - FX - Cheer"] = {
66410,
},
["Invocar apoderado Tualiq"] = {
66411,
},
["Invocar espíritu Tualiq"] = {
66412,
},
["Invocar grifo Argenta de torneo"] = {
66413,
},
["Attack Me Periodic Aura"] = {
66416,
96781,
115599,
154970,
156403,
},
["Argent Raid - Spectator - Master - FX - Salute"] = {
66417,
},
["Argent Raid - Spectator - Master - FX - Rude"] = {
66420,
},
["Attack Me Cue"] = {
66421,
96780,
115598,
154969,
156402,
},
["Argent Raid - Spectator - Master - FX - Chant"] = {
66423,
66457,
66677,
},
["Just Got Mounted"] = {
66424,
96809,
115633,
},
["Attacker Just Left"] = {
66426,
96779,
115634,
},
["Ojo de Zul resistente"] = {
66428,
},
["Ojo de Zul liviano"] = {
66429,
},
["Ojo de Zul dentado"] = {
66431,
},
["Piedra de terror intemporal"] = {
66432,
},
["Ojo de Zul fuerte"] = {
66434,
},
["Ojo de Zul brumoso"] = {
66435,
},
["Ojo de Zul de relámpagos"] = {
66439,
},
["Ojo de Zul radiante"] = {
66441,
},
["Ojo de Zul energizado"] = {
66442,
},
["Ojo de Zul destrozado"] = {
66443,
},
["Ojo de Zul turbio"] = {
66445,
},
["Rubí cárdeno luminoso"] = {
66446,
},
["Rubí cárdeno llamativo"] = {
66447,
},
["Rubí cárdeno delicado"] = {
66448,
},
["Rubí cárdeno preciso"] = {
66450,
},
["Ámbar del rey sutil"] = {
66452,
},
["Rubí cárdeno ostentoso"] = {
66453,
},
["Argent Raid - Spectator - Master - FX - Confetti"] = {
66460,
},
["Argent Raid - Spectator - Master - FX - Random All"] = {
66461,
},
["Player On Tournament Flying Mount"] = {
66475,
},
["Festín generoso"] = {
66476,
66486,
},
["Festín"] = {
66477,
115642,
115643,
133493,
159953,
159954,
160744,
175216,
201599,
201600,
207073,
236497,
236574,
236575,
259451,
259459,
289535,
290464,
297058,
298777,
300661,
300663,
308457,
308460,
313309,
313312,
377897,
437093,
450523,
451937,
455403,
455404,
1217241,
1217247,
1217252,
1262511,
1269223,
},
["Invocar maleante Tronaforjado"] = {
66491,
},
["Máquina topo Tronaforjado"] = {
66492,
},
["Veta vil"] = {
66493,
66494,
66519,
84390,
84391,
84392,
181188,
181190,
181193,
186554,
190080,
190081,
190083,
190086,
},
["Inferno vil"] = {
66495,
66496,
189813,
189814,
189815,
213860,
213861,
213862,
371761,
371762,
1223720,
1223725,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
1239269,
1245384,
},
["Circón majestuoso sólido"] = {
66497,
},
["Circón majestuoso chispeante"] = {
66498,
},
["Circón majestuoso tormentoso"] = {
66499,
},
["Circón majestuoso rígido"] = {
66501,
},
["Ámbar del rey liso"] = {
66502,
},
["Ámbar del rey místico"] = {
66505,
},
["Ámbar del rey rápido"] = {
66506,
},
["Kraken Spawn Count"] = {
66507,
},
["Reiniciar limpieza"] = {
66508,
},
["Invocar jormungar de las profundidades"] = {
66510,
},
["Aporrear tambor"] = {
66512,
},
["Activador de Inferno vil"] = {
66517,
},
["Cañón de nave"] = {
66518,
66529,
66655,
},
["Tigre de jade"] = {
66520,
},
["Ver montículo de nieve de la Alianza"] = {
66522,
},
["Ver montículo de nieve de la Horda"] = {
66523,
},
["Abrir jaula negra"] = {
66531,
},
["Choque vil"] = {
66533,
187459,
220187,
222265,
238645,
242730,
},
["Cohete incendiario"] = {
66541,
66542,
246445,
246446,
273727,
273728,
},
["Invocar rememoración"] = {
66543,
66545,
66691,
66692,
66694,
66695,
66696,
66697,
66698,
66699,
66700,
66701,
66702,
66703,
66704,
66705,
66706,
66707,
66708,
66709,
66710,
66711,
66712,
66713,
66714,
66715,
},
["Aura amarilla"] = {
66544,
344829,
},
["Confesar"] = {
66547,
66680,
233652,
233679,
234364,
},
["Pesadilla lúcida"] = {
66552,
96757,
183404,
200243,
210068,
221057,
247402,
313274,
1253461,
1253462,
1253488,
1253491,
1254168,
},
["Piedra de terror soberana"] = {
66554,
},
["Piedra de terror purificada"] = {
66556,
},
["Piedra de terror cambiante"] = {
66557,
},
["Piedra de terror del defensor"] = {
66560,
},
["Piedra de terror de guardián"] = {
66561,
},
["Piedra de terror misteriosa"] = {
66562,
},
["Ametrino con inscripciones"] = {
66567,
},
["Ametrino mortal"] = {
66568,
},
["Ametrino pujante"] = {
66569,
},
["Piedra de terror velada"] = {
66570,
},
["Ametrino empecinado"] = {
66571,
},
["Piedra de terror con grabados"] = {
66572,
},
["Piedra de terror destellante"] = {
66573,
},
["Ametrino temerario"] = {
66574,
},
["Piedra de terror de precisión"] = {
66576,
},
["Ametrino de Campeón"] = {
66579,
},
["Ametrino incondicional"] = {
66581,
},
["Ametrino rutilante"] = {
66582,
},
["Ametrino fiero"] = {
66583,
},
["Ametrino diestro"] = {
66584,
},
["Ametrino luciente"] = {
66585,
},
["Ametrino resuelto"] = {
66586,
},
["Crear objeto: gafas birratizadoras"] = {
66592,
},
["Rolling with my Homies: Summon Ace"] = {
66597,
},
["Explosión de diente muerte de Kraken"] = {
66598,
},
["Rolling with my Homies: Summon Gobber"] = {
66599,
},
["Rolling with my Homies: Summon Izzy"] = {
66600,
},
["Aura azul"] = {
66601,
103053,
1216797,
},
["Aura roja"] = {
66602,
1216796,
},
["Gossip NPC Appearance - All, Argent Raid Spectator, Crusader"] = {
66603,
},
["Bucanero Pantoque"] = {
66606,
70016,
70065,
},
["Argent Raid - Spectator - NPC Pennant"] = {
66608,
},
["Rolling with my Homies: Hot Rod - Exit Spell"] = {
66611,
},
["Sombras del pasado"] = {
66619,
},
["Heridas viejas"] = {
66620,
},
["Invocar al Clamaneblina"] = {
66621,
},
["Aura de nube"] = {
66625,
},
["Clic de portal de nave de guerra de la Alianza"] = {
66629,
},
["Portal de nave de guerra de la Alianza"] = {
66630,
66634,
},
["Ira en aumento"] = {
66636,
136323,
136324,
},
["Portal de nave de guerra de la Horda"] = {
66637,
66640,
},
["Clic de portal de nave de guerra de la Horda"] = {
66638,
},
["Llamar a la puerta"] = {
66639,
},
["Cuerno de guerra Kvaldir"] = {
66642,
},
["Rolling with my Homies: Resummon Ace"] = {
66644,
},
["Rolling with my Homies: Resummon Gobber"] = {
66645,
},
["Rolling with my Homies: Resummon Izzy"] = {
66646,
},
["Argent Dungeon - Summon Champion - 01"] = {
66654,
},
["Transmutar: ametrino"] = {
66658,
66891,
},
["Transmutar: rubí cárdeno"] = {
66659,
66887,
},
["Transmutar: ámbar del rey"] = {
66660,
66892,
},
["Mostrar estandarte capturado"] = {
66661,
},
["Transmutar: piedra de terror"] = {
66662,
66890,
},
["Transmutar: circón majestuoso"] = {
66663,
66888,
},
["Transmutar: ojo de Zul"] = {
66664,
66784,
},
["Aliento ardiente"] = {
66665,
66670,
144963,
166040,
166041,
233163,
294914,
294915,
316781,
382566,
392091,
392390,
},
["Bomba de seforio enorme"] = {
66669,
},
["Argent Dungeon - Summon Champion - 02"] = {
66671,
},
["Explosión de seforio enorme"] = {
66672,
},
["Argent Dungeon - Summon Champion - 03"] = {
66673,
},
["Colocar una bomba de seforio enorme"] = {
66674,
},
["Memory Spawn Effect"] = {
66675,
},
["Ceniza flamígera"] = {
66681,
66682,
66684,
66690,
},
["Colisión monumental"] = {
66683,
88253,
88287,
182359,
235581,
271832,
},
["Clic neutral de estandarte de la Cantera"] = {
66686,
},
["Clic neutral de estandarte de torre de perforación"] = {
66687,
},
["Aliento ártico"] = {
66688,
66689,
72847,
72848,
},
["Argent Raid - HERALD - Announce Player"] = {
66716,
},
["Kraken Spear Quest Credit"] = {
66717,
},
["Argent Raid - HERALD - Pulse"] = {
66718,
},
["Bendición de paz"] = {
66719,
},
["Furia ardiente"] = {
66721,
66895,
147703,
195813,
335091,
335092,
390404,
417561,
417633,
},
["Trading Up: Summon Spiny Raptor Egg - Master"] = {
66723,
},
["Transporte de Sassy"] = {
66724,
},
["Puños meteóricos"] = {
66725,
66765,
66808,
66809,
},
["Trading Up: Summon Spiny Raptor Egg"] = {
66726,
},
["Cluster Cluck: Wild Clucker Loot FX"] = {
66727,
},
["Circle the Wagons, Er... Boats: Fire Cannon - Effect"] = {
66728,
},
["Abrasión de Escarcha"] = {
66731,
431103,
},
["Saltar hacia atrás"] = {
66733,
},
["Invocar a Kvaldir enfadado"] = {
66737,
},
["Invocar marrajo de El Mar del Norte"] = {
66738,
},
["Invocar trillador de El Mar del Norte"] = {
66739,
},
["Invocar tiburón azul de El Mar del Norte"] = {
66740,
},
["Arrojar carnaza"] = {
66741,
451878,
456116,
},
["Coger carnaza"] = {
66742,
},
["Ráfaga de Escarcha"] = {
66743,
69168,
69169,
161816,
224692,
381588,
1313450,
},
["Instar a jugador a destruir tótems"] = {
66744,
},
["Summon Frost Burst Bunny"] = {
66746,
},
["Tótem del Anillo de la Tierra"] = {
66747,
},
["Aura de Abrasión de Escarcha"] = {
66748,
},
["Suelo helado"] = {
66757,
1236214,
},
["Mirada pasmada"] = {
66758,
},
["Espumarajo"] = {
66759,
86872,
182666,
228174,
},
["Escudo del Caballero Negro"] = {
66763,
},
["Eye of Frost Beam Dummy 01"] = {
66764,
},
["Magia desatada"] = {
66769,
93556,
204204,
},
["Golpe atroz"] = {
66770,
},
["Temblor de cámara tras terremoto"] = {
66772,
73238,
211965,
245935,
246247,
248719,
},
["Make Player Summon Shredder"] = {
66775,
},
["Reprogramar"] = {
66778,
},
["The New You: Create Macaroons"] = {
66779,
},
["The New You: Create Shiny Bling"] = {
66780,
},
["The New You: Create Hip New Outfit"] = {
66781,
},
["The New You: Create Cool Shades"] = {
66782,
},
["Lápida del Caballero Negro Credit"] = {
66785,
},
["Pilota una trituradora"] = {
66787,
},
["Flema de Fuego"] = {
66796,
70356,
90076,
90077,
413692,
413693,
1216848,
1249236,
1249237,
1249238,
1256811,
1264136,
1266739,
1266745,
1294633,
},
["Empujón de la Muerte"] = {
66797,
},
["Descanso de la Muerte"] = {
66798,
67731,
67745,
},
["[DND] Argent Dungeon - Attack Herald - 03 - Feign Death"] = {
66804,
},
["Argent Raid - Spectator - Master - FX - Bunny - Random Target, Spell"] = {
66810,
},
["Sierra circular"] = {
66811,
83825,
130778,
284158,
320144,
320145,
330434,
1214653,
},
["Argent Raid - Spectator - Master - FX - Bunny Aura - Random Target, Spell"] = {
66812,
},
["Vómito acídulo"] = {
66818,
66819,
166381,
166382,
},
["Vómito de arrabio"] = {
66820,
66821,
98032,
98043,
387960,
},
["Invocar francotirador"] = {
66822,
},
["Toxina paralizadora"] = {
66823,
},
["Mordedura paralizadora"] = {
66824,
162986,
},
["Portal Arcano"] = {
66827,
215317,
215654,
215684,
215696,
215700,
215888,
215889,
215890,
215893,
215895,
305030,
387427,
387452,
387463,
387465,
387487,
387501,
400934,
},
["Uber Spell Controller"] = {
66829,
},
["Invocar huargen voraz"] = {
66836,
},
["Llamada de los elementos"] = {
66842,
89631,
147815,
172830,
267060,
383011,
},
["Llamada de los ancestros"] = {
66843,
443450,
445624,
447206,
447244,
449468,
450511,
451031,
451137,
467646,
1238269,
},
["Llamada de los espíritus"] = {
66844,
256086,
},
["Caballo de guerra esquelético ocre"] = {
66846,
},
["Sable del alba rayado"] = {
66847,
},
["Summon Ravenous Worgen (Alternate Side)"] = {
66849,
},
["Habilitar cola de hojas"] = {
66852,
},
["Gilneas Prison - Periodic Dummy"] = {
66853,
},
["Personal Trainer: Quest Complete"] = {
66854,
},
["Ver montículo de nieve de la Alianza 2"] = {
66855,
},
["Canal invocar Kraken"] = {
66857,
},
["Fourth and Goal: Deathwing's Attack"] = {
66858,
},
["Quest Start Cue"] = {
66859,
66898,
66939,
},
["Salto de energía"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Radiancia"] = {
66862,
66935,
126640,
129981,
129982,
443534,
454785,
1282458,
1296323,
1296324,
1296325,
1296326,
1296327,
1296328,
1296331,
1296332,
1296333,
1296334,
1296361,
1296362,
1296363,
1296398,
1333182,
},
["Arrojar hoja"] = {
66868,
},
["Bilis ardiente"] = {
66869,
66870,
1294163,
1294177,
1294178,
1294182,
1294185,
1294187,
1294191,
1294192,
1295950,
},
["Mordedura ardiente"] = {
66879,
239523,
270280,
289484,
329424,
1290218,
},
["Charco de baba"] = {
66881,
66882,
66883,
70341,
70342,
70343,
70346,
138171,
138173,
160343,
160348,
221115,
221116,
221119,
221121,
223571,
223574,
223601,
226205,
331083,
404837,
404838,
404839,
406561,
406657,
406670,
406685,
406692,
406723,
411457,
413660,
432875,
432910,
432913,
436868,
},
["Quest Phase - Defend the Gates"] = {
66886,
},
["Lanzagranadas"] = {
66893,
229993,
229994,
234683,
280359,
280361,
280362,
},
["Gilneas Prison Periodic"] = {
66894,
},
["Daño de granada"] = {
66896,
},
["Habilitar cola de granadas"] = {
66897,
},
["Clic de portal de nave de guerra"] = {
66899,
131469,
131603,
},
["Pulverizador paralizador"] = {
66901,
},
["Pulverizador ardiente"] = {
66902,
},
["Destrero Argenta"] = {
66906,
},
["Caballo de guerra Argenta"] = {
66907,
67466,
},
["Modelito de fiesta impresionante"] = {
66908,
},
["Espumoso"] = {
66909,
75042,
114468,
114470,
168831,
301975,
},
["Cubo"] = {
66910,
75044,
93236,
},
["Bailar"] = {
66911,
75046,
146573,
195831,
241843,
433086,
1266758,
},
["Aperitivos"] = {
66913,
75050,
},
["Gilneas - Quest - Gilneas Prison Periodic Forcecast"] = {
66914,
},
["Skin of His Teeth Complete"] = {
66915,
},
["Fiestero feliz"] = {
66916,
},
["Life Of The Party: Fireworks - Blue"] = {
66917,
},
["Life of the Party: Fireworks - Green"] = {
66918,
},
["Life of the Party: Fireworks - Red"] = {
66919,
},
["Venomhide Hatchling On Spawn"] = {
66924,
},
["Summon Ravenous Worgen (Alternate Side 2)"] = {
66925,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Life Of The Party: Outfit - Female"] = {
66927,
},
["Life of the Party: Outfit - Male"] = {
66928,
},
["Life of the Party: Paparazzi"] = {
66929,
},
["Life of the Party: Summon Disco Ball"] = {
66930,
},
["Life of the Party: Summon Bucket"] = {
66931,
},
["Eliminar aura"] = {
66932,
156202,
308024,
},
["Habilitar cola de sanación"] = {
66938,
},
["Comprobar estado de asignador de misiones"] = {
66942,
96109,
},
["Comprobar asignador de misiones periódico"] = {
66943,
96021,
},
["Golpe acídulo"] = {
66954,
},
["Clic neutral de estandarte de la Fortaleza de la Alianza"] = {
66955,
},
["Clic neutral de estandarte de la Fortaleza de la Horda"] = {
66957,
},
["Visualización de tierra revuelta"] = {
66969,
68302,
},
["Life of the Party: Outfit - Secondary"] = {
66985,
},
["Argent Dungeon - Get Player Count"] = {
66986,
},
["Casco de pigmeo"] = {
66987,
},
["Quest Phase - Victory Aura"] = {
66993,
},
["Kraken Death Tooth Explosion - Create Tooth"] = {
66994,
},
["Waltz Right In: Beam to Right Hand"] = {
66999,
},
["Invocar caballo de Crowley"] = {
67001,
82992,
},
["Crowley Summon Initialize"] = {
67002,
},
["Summon Crowley (Mounted)"] = {
67003,
},
["Crowley Force Summon"] = {
67004,
},
["Invocar sombra"] = {
67005,
1262236,
1262241,
},
["Spell Steal Bug"] = {
67007,
},
["Frasco del norte"] = {
67019,
105618,
},
["Lanzar cóctel ultraexplosivo"] = {
67020,
},
["Convertido en piedra"] = {
67021,
67023,
67024,
120162,
319611,
1235273,
},
["Arrastrar goblin"] = {
67032,
69619,
91695,
},
["Completar misión diaria de la Isla de la Conquista"] = {
67033,
},
["Activador 1"] = {
67036,
},
["Argent Squire/Gruntling - Mounting Check - Aura"] = {
67039,
},
["Canal de ritualista oscuro"] = {
67040,
},
["Robbing Hoods: Create Stolen Loot"] = {
67041,
},
["Recoger o tirar"] = {
67053,
},
["Aura de Montar sobre montura de Furien"] = {
67054,
},
["Invocar montura de Furien"] = {
67055,
},
["Otorgar poni Argenta"] = {
67056,
},
["Force Master Ride Furien's Mount"] = {
67058,
},
["Montar sobre montura de Furien"] = {
67062,
},
["Toga de velo lunar real"] = {
67064,
67144,
},
["Brazales de velo lunar real"] = {
67065,
67147,
},
["Toga de Merlín"] = {
67066,
67146,
},
["Brazales de zahorí con joyas"] = {
67079,
67145,
},
["Coraza nerubiana embrujada"] = {
67080,
67136,
},
["Brazales de quitina negra"] = {
67081,
67137,
},
["Coraza de dragontina de cruzado"] = {
67082,
67138,
},
["Brazales de dragontina de cruzado"] = {
67083,
67143,
},
["Togas de eclipse lunar"] = {
67084,
67140,
},
["Guardabrazos Sombra Lunar"] = {
67085,
67141,
},
["Caparazón de perdición de Caballero"] = {
67086,
67142,
},
["Brazales de muerte presta"] = {
67087,
67139,
},
["Coraza del Caballero Blanco"] = {
67091,
67130,
},
["Quiebraespadas de saronita"] = {
67092,
67131,
},
["Coraza de cuchillas de titanio"] = {
67093,
67132,
},
["Guardamuñecas con pinchos de titanio"] = {
67094,
67133,
},
["Coraza forjada con sol"] = {
67095,
67134,
},
["Brazales forjados con sol"] = {
67096,
67135,
},
["Cosmetic - Immolation (Area)"] = {
67112,
},
["Item - Death Knight T9 Melee 2P Bonus"] = {
67115,
},
["Poderío profano"] = {
67117,
91107,
316977,
316978,
},
["Item - Death Knight T9 Melee 4P Bonus"] = {
67118,
},
["Item - Death Knight T9 Tank 2P Bonus"] = {
67119,
},
["Item - Death Knight T9 Tank 4P Bonus"] = {
67120,
},
["Item - Druid T9 Feral 2P Bonus"] = {
67121,
},
["Efecto de fuegos artificiales 1"] = {
67122,
},
["Item - Druid T9 Feral 4P Bonus"] = {
67123,
},
["Fuegos artificiales explosivos 2"] = {
67124,
},
["Item - Druid T9 Balance 2P Bonus (Moonfire)"] = {
67125,
},
["Item - Druid T9 Balance 4P Bonus (Starfire)"] = {
67126,
},
["Item - Druid T9 Restoration 2P Bonus (Healing Touch)"] = {
67127,
},
["Item - Druid T9 Restoration 4P Bonus (Rejuvenation)"] = {
67128,
},
["Item - Hunter T9 2P Bonus"] = {
67150,
},
["Item - Hunter T9 4P Bonus (Steady Shot)"] = {
67151,
},
["Item - Mage T9 2P Bonus"] = {
67164,
},
["Item - Mage T9 4P Bonus (Fireball, Frostbolt, Frostfire Bolt, and Arcane Blast)"] = {
67185,
},
["Item - Paladin T9 Tank 2P Bonus"] = {
67186,
},
["Item - Paladin T9 Tank 4P Bonus"] = {
67187,
},
["Item - Paladin T9 Retribution 2P Bonus (Righteous Vengeance)"] = {
67188,
},
["Item - Paladin T9 Retribution 4P Bonus (Judgment)"] = {
67189,
},
["Item - Paladin T9 Holy 2P Bonus (Avenging Wrath)"] = {
67190,
},
["Item - Paladin T9 Holy 4P Bonus (Flash of Light)"] = {
67191,
},
["Item - Priest T9 Shadow 2P Bonus (Vampiric Touch)"] = {
67193,
},
["Fuente de Luz"] = {
67194,
71864,
71866,
102405,
},
["Salva de hojas"] = {
67195,
67199,
67200,
77744,
77745,
77751,
148962,
148963,
214164,
214165,
214166,
325056,
325057,
325058,
325074,
325082,
329103,
},
["Lluvia de Luz"] = {
67196,
67197,
102406,
102407,
125604,
279872,
279873,
279874,
1240098,
1240100,
1240152,
1260602,
1260603,
1260612,
},
["Item - Priest T9 Shadow 4P Bonus (Mind Flay)"] = {
67198,
},
["Item - Priest T9 Healing 2P Bonus (Prayer of Mending)"] = {
67201,
},
["Item - Priest T9 Healing 4P Bonus (Divine Aegis and Empowered Renew)"] = {
67202,
},
["Item - Rogue T9 2P Bonus (Rupture)"] = {
67209,
},
["Item - Rogue T9 4P Bonus (Hemorrhage, Sinister Strike, Backstab, and Mutilate)"] = {
67211,
},
["Puñetazo explosivo"] = {
67219,
},
["Item - Shaman T9 Enhancement 2P Bonus (Static Shock)"] = {
67220,
},
["Item - Shaman T9 Enhancment 4P Bonus (Stormstrike)"] = {
67221,
},
["Item - Shaman T9 Restoration 2P Bonus (Riptide)"] = {
67225,
},
["Item - Shaman T9 Restoration 4P Bonus (Chain Heal)"] = {
67226,
},
["Item - Shaman T9 Elemental 2P Bonus (Flame Shock)"] = {
67227,
},
["Item - Shaman T9 Elemental 4P Bonus (Lava Burst)"] = {
67228,
},
["Item - Warlock T9 2P Bonus"] = {
67230,
},
["Item - Warlock T9 4P Bonus (Immolate, Corruption, and Unstable Affliction)"] = {
67231,
},
["Jugar"] = {
67232,
90347,
},
["Aluvión de golpes"] = {
67233,
76729,
76730,
450617,
450620,
451250,
},
["Item - Warrior T9 Melee 2P Bonus (Berserker Stance and Battle Stance)"] = {
67234,
},
["Luz llameante"] = {
67247,
67254,
413403,
},
["Recoger"] = {
67252,
246294,
262820,
295877,
314724,
320827,
320847,
320848,
321890,
324033,
328639,
333938,
333989,
335400,
335479,
335502,
335530,
335784,
335798,
335837,
336188,
336199,
336203,
336271,
336272,
336273,
338268,
339961,
339965,
340591,
340822,
342275,
342293,
342833,
343139,
346449,
346732,
353079,
365920,
365938,
365945,
368334,
368483,
368486,
368487,
370545,
383927,
419824,
422475,
424381,
428336,
439016,
439017,
457914,
457919,
468174,
1217707,
1217820,
1224360,
1224362,
1226375,
1226430,
1226433,
1226434,
1226435,
1226438,
1226481,
1226490,
1226495,
1231621,
1239068,
1240806,
1241211,
1243407,
1243414,
1243436,
1243440,
1243469,
1243565,
1243810,
1243812,
1243913,
1243992,
1244003,
1244027,
1244041,
1244047,
1244052,
1244060,
1244063,
1244072,
1244086,
1245660,
1245766,
1245781,
1245785,
1245973,
1245977,
1246000,
1246007,
1246012,
1246014,
1246043,
1246045,
1246046,
1246049,
1246050,
1246051,
1246052,
1246054,
1246055,
1248480,
1248482,
1248484,
1248485,
1248486,
1250115,
1250116,
1250117,
1250118,
1250124,
1253756,
1257321,
1258748,
1258766,
1258846,
1258936,
1259065,
1259092,
1260761,
1286986,
1290975,
1302186,
},
["Crear la llave de El Bastión Violeta"] = {
67253,
},
["Meditación final"] = {
67255,
},
["Item - Warrior T9 Melee 4P Bonus (Bonus Crit)"] = {
67268,
},
["Item - Warrior T9 Tank 2P Bonus (Taunt)"] = {
67269,
},
["Item - Warrior T9 Tank 4P Bonus (Shield Block)"] = {
67273,
},
["Invocar montura de Furien II"] = {
67277,
},
["Efecto de cañón rebelde"] = {
67278,
},
["Cañón rebelde"] = {
67279,
},
["Lanzamiento de daga"] = {
67280,
177093,
272379,
369781,
},
["Suicide Dummy Spell"] = {
67285,
},
["Inside the Strip Mine"] = {
67286,
},
["Notificar explosivos"] = {
67287,
},
["Summon Dragonhawk II Aura"] = {
67293,
},
["Shoot Me Cue"] = {
67294,
},
["Argent Dungeon - Summon Champion Retainer Wave"] = {
67295,
},
["Fuego de barca"] = {
67302,
},
["Force Master Ride Furien's Mount II"] = {
67321,
},
["Soldador láser goblin"] = {
67324,
67325,
67326,
},
["Cansado"] = {
67334,
67401,
68852,
233455,
233509,
283321,
},
["Teletransportador de nave de guerra"] = {
67335,
},
["Vermis de escarcha de Gladiador incansable"] = {
67336,
},
["Elune Cathedral Kill Credit"] = {
67342,
},
["Elune Temple Kill Credit"] = {
67343,
},
["Elune Sanctuary Kill Credit"] = {
67344,
},
["Argent Dungeon - Champion - NPC Pennant Selector"] = {
67347,
},
["¡No te muevas!"] = {
67348,
},
["Recibir disparo"] = {
67349,
},
["Invocar a Josiah"] = {
67350,
},
["Focused Eyebeam Dummy Buff"] = {
67351,
},
["Force Cast Summon Josiah"] = {
67352,
},
["Pull-to"] = {
67357,
99020,
},
["Fuego de puerta"] = {
67359,
},
["Recarnificación"] = {
67362,
},
["Rifle gauss C-14"] = {
67366,
},
["Recarnificado"] = {
67367,
},
["Recado bancario"] = {
67368,
68849,
},
["Enfoque de Grunty"] = {
67369,
},
["Agarrar pirita"] = {
67372,
},
["Escudero de establos"] = {
67374,
},
["Escudero cartero"] = {
67376,
},
["Escudero mercader"] = {
67377,
},
["Eyectar pasajero"] = {
67393,
78643,
},
["Argent Dungeon - Summon Boss 4"] = {
67396,
},
["Avance zergling"] = {
67397,
1224657,
1224666,
1224667,
},
["Zergling periódico"] = {
67398,
},
["Zergling pasivo"] = {
67399,
},
["Ataque de zergling"] = {
67400,
1224656,
1224665,
},
["Exprimir melones"] = {
67402,
},
["Reflejo de Elune"] = {
67404,
68708,
},
["Elune Palace Kill Credit"] = {
67405,
},
["Disciple of Elune Invisibility Q1"] = {
67406,
},
["Rondador Colmillo de Sangre: Salto"] = {
67408,
},
["Vórtice fatuo"] = {
67409,
},
["Invocar vórtice fatuo"] = {
67410,
},
["Succionar espíritu"] = {
67411,
203837,
203839,
203840,
203888,
205474,
224438,
319560,
319562,
319563,
319940,
1239739,
1239740,
1299316,
1299317,
},
["Vórtice ventoso"] = {
67412,
463170,
},
["Prole flechada"] = {
67413,
},
["Prole descarriada"] = {
67414,
},
["Prole de Gundrak"] = {
67415,
},
["Prole saltarina"] = {
67416,
},
["Prole obsidiana"] = {
67417,
},
["Prole de ravasaurio"] = {
67418,
},
["Prole Tajobuche"] = {
67419,
},
["Prole Razzashi"] = {
67420,
},
["Vórtice tormentoso"] = {
67421,
},
["Vórtice bramador"] = {
67422,
},
["Vórtice impetuoso"] = {
67423,
},
["Mascota raptor"] = {
67424,
67426,
},
["Vórtice hirviente"] = {
67425,
},
["Salto de prole saltarina"] = {
67427,
},
["Prole saltarina periódico"] = {
67428,
},
["Pasear prole saltarina"] = {
67429,
},
["Salto a maestro de prole saltarina"] = {
67430,
},
["Quest Kill Credit"] = {
67431,
},
["Crear gema de vórtice"] = {
67432,
},
["Goblin Escape Pods: Trade Prince Controller Aura"] = {
67433,
},
["Correa"] = {
67434,
75237,
234094,
240111,
},
["Almete de estupidez de cateto ingenioso de Hobart"] = {
67435,
},
["Sabotaje de explosivos"] = {
67438,
},
["Iron Ingot Cleanup"] = {
67464,
},
["Iron Ingot Cleanup Master"] = {
67465,
},
["Force Player to Get Rid of Ingots"] = {
67467,
},
["Vómito de borracho"] = {
67468,
},
["Caballero Negro Invis"] = {
67469,
},
["See Black Knight Invis"] = {
67471,
},
["Conjunto de herramientas de forzamiento de cámara"] = {
67476,
},
["[DND] Herald Face Black Knight"] = {
67482,
},
["The Great Bank Heist: Summon Bunny Vehicle"] = {
67488,
},
["¡Cámara forzada!"] = {
67492,
},
["The Great Bank Heist: Power Correct"] = {
67493,
},
["The Great Bank Heist: Power Incorrect"] = {
67494,
},
["The Great Bank Heist: Bunny - Drill Aura"] = {
67495,
},
["The Great Bank Heist: Bunny - Explosives Aura"] = {
67496,
},
["The Great Bank Heist: Bunny - Listen Aura"] = {
67497,
},
["The Great Bank Heist: Bunny - Lockpick Aura"] = {
67498,
},
["The Great Bank Heist: Bunny - G-Ray Aura"] = {
67499,
},
["Crear gema de vórtice enfurecido"] = {
67500,
},
["Invocar vórtice enfurecido"] = {
67501,
67504,
},
["Temporizador"] = {
67502,
104949,
104981,
105130,
105279,
105596,
114428,
116423,
125753,
128422,
128423,
141557,
141577,
141578,
141579,
141580,
141581,
141582,
141583,
141584,
141585,
141586,
141588,
141589,
141590,
142039,
142087,
142088,
154131,
167159,
224614,
317440,
319124,
319862,
332919,
333212,
355879,
356896,
356900,
358558,
373661,
373670,
373671,
373672,
373845,
376975,
376981,
412302,
412303,
412304,
412305,
412306,
412307,
412308,
412309,
412412,
412673,
1250658,
},
["Valor rebelde"] = {
67503,
},
["Vórtice enfurecido"] = {
67505,
},
["¡Se acabó el tiempo!"] = {
67506,
},
["Petardontes"] = {
67508,
},
["Force Master Ride Raging Vortex"] = {
67509,
},
["Montar sobre vórtice enfurecido"] = {
67510,
},
["Taladro de kaja'mita"] = {
67522,
},
["Orej-O-scopio"] = {
67524,
},
["Ganzúa infinidobla"] = {
67525,
},
["Rayos goblins alucinantes"] = {
67526,
},
["Pantera de ónice"] = {
67527,
},
["Maleficio de alivio"] = {
67534,
67535,
},
["Buscar anillo de Kalytha"] = {
67536,
},
["Restaurar munición"] = {
67538,
},
["Esfera de Escarcha"] = {
67539,
},
["Rodar hacia atrás"] = {
67546,
67550,
67560,
67730,
67821,
},
["Despejar Esencia Val'kyr"] = {
67547,
},
["Estado de Agujero negro (tumba del Caballero Negro)"] = {
67549,
},
["Argent Raid - Spectator - Master - FX - Salute (Random Player)"] = {
67551,
},
["Cascada de pétalos"] = {
67554,
},
["The Great Bank Heist: Vault Interact"] = {
67555,
},
["Gorro de cocinero"] = {
67556,
91154,
266304,
266454,
275060,
321173,
409057,
},
["Teletransporte Argenta deshabilitado"] = {
67565,
67566,
},
["Invocar perito goblin"] = {
67569,
},
["Escoltar a la perito"] = {
67570,
},
["Survey the Land Quest Start"] = {
67571,
},
["Perseguido por Anub'arak"] = {
67574,
},
["Drenaje de espíritu"] = {
67576,
265511,
337705,
337709,
1294760,
},
["Granada relámpago"] = {
67578,
},
["The Great Bank Heist: Vehicle Exit Spell"] = {
67579,
},
["Invocar sombra de odio"] = {
67581,
},
["North Survey"] = {
67582,
},
["Reconocimiento oeste"] = {
67583,
},
["Estudio de leste"] = {
67584,
},
["North Survey Complete"] = {
67585,
},
["Reconocimiento oeste completo"] = {
67586,
},
["Estudio del este completo"] = {
67587,
},
["Reconocimiento"] = {
67588,
180982,
269557,
339962,
339985,
344039,
344050,
456829,
456848,
456852,
},
["Pulso de estudio"] = {
67589,
},
["Potenciando"] = {
67590,
152188,
152189,
152191,
152192,
152194,
152198,
152200,
152201,
152202,
152203,
190746,
217679,
222192,
222200,
222208,
235111,
235115,
251357,
251581,
251586,
255420,
255439,
257877,
263653,
276223,
276224,
276225,
278427,
280303,
305541,
306817,
309650,
316918,
316920,
321073,
395625,
465339,
469069,
},
["Bendición Tralladón"] = {
67591,
},
["Knockback Periodic"] = {
67601,
99908,
},
["Raging Vortex Knockback"] = {
67605,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Maná de maná"] = {
67666,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Poder esquivo"] = {
67669,
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Fase de portal"] = {
67673,
},
["Bombas Kabum"] = {
67682,
},
["Hospitalidad"] = {
67684,
311316,
317040,
},
["Problemas técnicos"] = {
67685,
},
["Me ha babeado"] = {
67687,
},
["Manitas"] = {
67688,
304824,
395769,
462835,
464961,
464963,
1250967,
1251644,
1323439,
},
["Fallo fantasmal"] = {
67689,
},
["Humo (escala x2.00)"] = {
67690,
},
["Apaciguar la tormenta"] = {
67692,
},
["Caballero Negro Res"] = {
67693,
},
["Tácticas defensivas"] = {
67694,
},
["Replace Phase Mod"] = {
67697,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Dechado"] = {
67703,
67708,
67772,
67773,
219882,
219883,
219884,
},
["Recuerdos de los muertos"] = {
67704,
},
["Levantar muerto Arelas Estrellaclara"] = {
67705,
},
["Regenerar vórtice"] = {
67707,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Mota de llamas"] = {
67713,
343230,
},
["Columna de llamas"] = {
67714,
67760,
77970,
77971,
77973,
77995,
77998,
78006,
78010,
78017,
151623,
151626,
164546,
},
["Levantar muerto Jaeren Jurasol"] = {
67715,
},
["Acorde con Kalytha"] = {
67717,
},
["Intensificación"] = {
67723,
67739,
239676,
239695,
239696,
239698,
239699,
239700,
239701,
239702,
239703,
239704,
239705,
239706,
239707,
239708,
239709,
239710,
239711,
239712,
239713,
239714,
239715,
239716,
239719,
239720,
239722,
239723,
239724,
239725,
239726,
239727,
239728,
239729,
239730,
239731,
239732,
239733,
},
["Poder en aumento"] = {
67726,
67740,
471654,
},
["Endurecer armadura"] = {
67728,
67742,
153674,
201055,
},
["Destroy all Frost Patches"] = {
67732,
},
["Ofrecer sacrificio"] = {
67733,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Volatilidad"] = {
67735,
67743,
325959,
325961,
369089,
369090,
369091,
},
["Poder volátil"] = {
67736,
67744,
1270343,
},
["Furia aumentada"] = {
67737,
67746,
1271799,
},
["Furia en aumento"] = {
67738,
67747,
167148,
195944,
195945,
1271687,
1271783,
1271788,
1271796,
},
["Destruir vehículo"] = {
67748,
},
["Explosión de necrófago"] = {
67751,
67754,
70787,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Fragmento de llamas"] = {
67759,
430346,
},
["Force Cast - Summon Crowley's Horse"] = {
67766,
},
["Dotación divina"] = {
67768,
},
["Humo del blandón de Elune"] = {
67770,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Redil dimensional: K3"] = {
67775,
67790,
},
["Crowley's Detect Invisibility"] = {
67784,
},
["Ritual de guerra de Elune"] = {
67785,
},
["Ofrenda de sable de sátiro"] = {
67786,
},
["Descarga de Elune"] = {
67787,
},
["Impacto de misil de Elune"] = {
67788,
},
["Phase - Quest Zone-Specific 04"] = {
67789,
},
["Insecto polimórfico"] = {
67794,
},
["Cinturón de gravedad"] = {
67795,
},
["Pisotear bicho"] = {
67800,
},
["Brazo de Profanación"] = {
67802,
67803,
196179,
},
["Atacar a rondador"] = {
67805,
},
["Combate mental"] = {
67806,
},
["Invocar mastín gilneano"] = {
67807,
},
["Picadura de la Muerte"] = {
67808,
67820,
},
["Zoquete"] = {
67809,
},
["Batalla mental"] = {
67810,
79674,
79675,
},
["Dino Meat Credit"] = {
67817,
},
["Silithid Meat Credit"] = {
67818,
},
["Silithid Egg Credit"] = {
67819,
},
["Invocar curiana"] = {
67822,
},
["Marcado para morir"] = {
67823,
137619,
140149,
143218,
156096,
168261,
168275,
168347,
173099,
188876,
190529,
190533,
},
["Gorro de pensamiento gnómico"] = {
67824,
},
["Jeeves"] = {
67826,
68067,
},
["Dummy Riding Aura"] = {
67828,
},
["Misil de calavera blanquecina"] = {
67831,
},
["Invocar nido de aguilón"] = {
67832,
},
["Tundra Boreal"] = {
67834,
258517,
258585,
},
["Cuenca de Sholazar"] = {
67835,
258522,
258590,
},
["Corona de Hielo"] = {
67836,
258524,
258592,
385135,
455239,
},
["Las Cumbres Tormentosas"] = {
67837,
258523,
258591,
},
["Fiordo Aquilonal"] = {
67838,
258518,
258586,
},
["Yelmo de control mental"] = {
67840,
},
["Haz de espíritu"] = {
67841,
248039,
248041,
248042,
248043,
283417,
1304586,
},
["Invocar ayudante Arcano personal"] = {
67842,
},
["Forcecast Summon Personal Arcane Assistant"] = {
67843,
},
["Goblin Escape Pods: Summon Trade Prince Gallywix"] = {
67845,
},
["[DND] Salute Trag"] = {
67846,
},
["Quest Phase 01"] = {
67851,
},
["Quest Phase 02"] = {
67852,
},
["Quest Phase 03"] = {
67853,
},
["Quest Phase 04"] = {
67854,
},
["Pisoteado"] = {
67867,
67868,
123847,
173349,
209487,
289212,
369074,
374122,
1246151,
1249135,
1254942,
},
["Golpeando"] = {
67869,
469692,
},
["Ira viviente"] = {
67887,
},
["Colocar huevo de aguilón"] = {
67893,
94215,
},
["Invocar huevo de aguilón"] = {
67894,
},
["Despawn Early Adoption Bunny"] = {
67895,
},
["Despawn Player KC Bunny"] = {
67897,
},
["Invocar aguilón"] = {
67904,
},
["Completar Adopción prematura"] = {
67911,
},
["Early Adoption Kill Credit"] = {
67912,
},
["Invocar basilisco Quijaforte"] = {
67913,
},
["Summon Mortar bunny"] = {
67914,
85778,
},
["Misil de mortero"] = {
67916,
},
["Plátanos de nitropotasio"] = {
67917,
},
["[DND] NPC - Check Target Aura"] = {
67918,
},
["Plátanos detonantes"] = {
67919,
},
["Generador de agujeros de gusano: Rasganorte"] = {
67920,
},
["Invocar carga Arcana"] = {
67922,
68601,
},
["Objetivo de tromba de mortero"] = {
67923,
},
["Cosmetic - Enslave Chains Self New (Lord Jaraxxus)"] = {
67924,
},
["Impulso de detección Arcana"] = {
67926,
},
["Piedra incandescente"] = {
67927,
},
["Daño de mortero"] = {
67928,
},
["Summon Animate Besalt Chunk"] = {
67950,
},
["Summon Besalt Bunny"] = {
67960,
67961,
67962,
},
["Aguante desesperado"] = {
67963,
},
["Besalt Bunny Spell Spawner"] = {
67964,
},
["Lanzar a un sacerdote desde el aire"] = {
68007,
},
["Invocar foco"] = {
68041,
},
["Comenzar visita de Korrah"] = {
68045,
},
["Invocar hipogrifo de Korrah"] = {
68046,
},
["Evol Fingers: Shadow Bolt - Cosmetic"] = {
68047,
},
["Suciedad persistente"] = {
68048,
},
["Force Master Ride Korrah's Mount"] = {
68049,
},
["Montar sobre montura de Korrah"] = {
68050,
},
["Adiós Jeeves"] = {
68052,
},
["Fizz Lighter: Fireball - Cosmetic"] = {
68053,
},
["Compromiso urgente"] = {
68054,
},
["Lobo de la Horda presto"] = {
68056,
},
["Corcel de la Alianza presto"] = {
68057,
},
["Invocar zarpósea famélica"] = {
68058,
},
["Miner Troubles: Summon Frightened Miner"] = {
68059,
},
["Miner Troubles: Despawn Frightened Miner"] = {
68060,
},
["Miner Troubles: Quest Accept"] = {
68061,
},
["Miner Troubles: Frightened Miner Controller Aura"] = {
68062,
},
["Miner Troubles: Quest Complete"] = {
68063,
},
["Miner Troubles: Summon Ore Cart"] = {
68064,
},
["Miner Troubles: Ore Cart Transform"] = {
68065,
},
["Miner Troubles: New Miner from Gossip"] = {
68069,
},
["Invocar ciudadano y huargen"] = {
68070,
80281,
},
["Miner Troubles: Whisper to Controller on Combat Return"] = {
68071,
},
["Miner Troubles: Summon Chunk of Kaja'mite"] = {
68072,
},
["Miner Troubles: Chunk of Kaja'mite Ride Ore Cart on Spawn"] = {
68074,
},
["Reparar cañón"] = {
68077,
68078,
124801,
124810,
},
["Crear traje de naga"] = {
68079,
},
["Anomalía"] = {
68080,
378966,
1263441,
},
["Subterráneo"] = {
68081,
},
["¡Disparar mortero!"] = {
68083,
},
["Despejar Toque de la luz/de la oscuridad Val'kyr"] = {
68084,
},
["Disfraz de naga"] = {
68086,
68165,
68167,
},
["Just Citizen"] = {
68087,
},
["Aliento naga"] = {
68121,
},
["Miner Troubles: Ore Cart Chain"] = {
68122,
},
["Invocar hundebarcos"] = {
68129,
},
["Golpe atronador"] = {
68163,
374185,
374214,
374215,
374216,
374217,
374218,
374219,
374220,
374761,
374767,
374772,
376668,
376669,
376829,
377078,
377080,
397923,
},
["Glifo de Golpe atronador"] = {
68164,
68166,
115942,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Bendición de Neptulon"] = {
68174,
},
["Servant Kill Credit"] = {
68175,
},
["Servant Kill Credit - Female"] = {
68176,
},
["Toque de los nagas"] = {
68177,
},
["Class Training Credit Effect"] = {
68179,
},
["Class Training Credit Periodic"] = {
68180,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Hacer añicos escombros"] = {
68182,
},
["Guardatormenta"] = {
68185,
},
["Logro de 10 de escarabajo de Anub'arak"] = {
68186,
},
["Caballo de guerra blanco de cruzado"] = {
68187,
},
["Caballo de guerra negro de cruzado"] = {
68188,
},
["Esencia de hielo"] = {
68189,
},
["Explosión de escombros"] = {
68191,
},
["Rubble Frag 00"] = {
68192,
},
["Destruir agotar suelo"] = {
68193,
},
["Logro de Eadric"] = {
68197,
},
["Rubble Frag 01"] = {
68199,
},
["Rubble Frag 02"] = {
68200,
},
["Crear tablilla de Neptulon"] = {
68201,
},
["Invocar fragmento de tablilla 01"] = {
68202,
},
["Invocar fragmento de tablilla 02"] = {
68203,
},
["Invocar fragmento de tablilla 03"] = {
68204,
},
["Invocar fragmento de tablilla 04"] = {
68205,
},
["Logro de la confesora"] = {
68206,
},
["Strip Naga Disguise"] = {
68210,
},
["Segador de malas hierbas"] = {
68211,
68212,
68213,
68824,
},
["Weed Whacker: Channel Beam"] = {
68214,
},
["Weed Whacker: Despawn Weed Whacker Channel Bunny"] = {
68215,
},
["Weed Whacker: Summon Weed Whacker Channel Bunny"] = {
68216,
},
["Weed Whacker: Weed Whacker Channel Bunny Ride Character on Spawn"] = {
68217,
},
["Por los pelos"] = {
68218,
109298,
115928,
128405,
136634,
190062,
190067,
190073,
205551,
205552,
205553,
228722,
229076,
298922,
},
["Rescatar a Krennan"] = {
68219,
68228,
},
["Montar a Hydronis"] = {
68220,
},
["Invocar caballo de Cringrís"] = {
68221,
},
["Invocar a Hydronis"] = {
68222,
},
["Vehicle Enter Dummy - LAB"] = {
68223,
},
["Force Master Ride Lord Hydronis"] = {
68224,
},
["Ride Lord Hydronis"] = {
68225,
},
["Weed Whacker: Plant Burst"] = {
68226,
},
["Weed Whacker: Plant Burst Controller"] = {
68227,
},
["Quest Invisibility Detection 1"] = {
68229,
89366,
},
["Capturing The Unknown: Bunny 1 Invis & State Visual"] = {
68231,
},
["Forcecast Summon Greymane's Horse"] = {
68232,
},
["Summon Weeping Soul"] = {
68233,
},
["Forcecast Mastiff"] = {
68234,
},
["Efecto de cañón requisado"] = {
68236,
},
["Cosmetic - Caster Dummy Attack 1H"] = {
68241,
},
["Phase - Quest Zone-Specific 1"] = {
68243,
70889,
},
["Idle .5 sec"] = {
68245,
},
["E-liminar naga"] = {
68247,
},
["Misil de agua"] = {
68250,
396783,
},
["+10 todas las estadísticas"] = {
68251,
},
["Lágrima de pesadilla"] = {
68253,
},
["Goblin Escape Pods: Thermohydratic Flippers Visual"] = {
68256,
},
["Don't Go Into The Light!: Dummy back to the Doc"] = {
68257,
},
["Aletas termohidráticas"] = {
68258,
},
["Attack 1H plus Aggro"] = {
68259,
68262,
},
["Script Invis Detect"] = {
68261,
},
["Strangle Vine: Strangle Cover"] = {
68264,
},
["Strangle Vine: Strangle Ride Vehicle"] = {
68267,
},
["Cosmetic - Arcane Force Shield (Green)"] = {
68268,
},
["Quemificación"] = {
68277,
73671,
134907,
},
["Fuego malo"] = {
68278,
},
["Capturing The Unknown: AICast to Player"] = {
68279,
},
["KTC Fotoflash"] = {
68280,
68281,
},
["Weed Whacker: Summon Orc Hunter 01"] = {
68286,
},
["Weed Whacker: Summon Orc Hunter 02"] = {
68287,
},
["Weed Whacker: Quest Complete"] = {
68289,
},
["Infestación de sanguijuelas"] = {
68290,
},
["Crear sanguijuela llena de sangre"] = {
68291,
},
["Invocar sanguijuela llena de sangre"] = {
68292,
},
["Cubierta de sanguijuela sangrienta"] = {
68293,
},
["Strangle Vine: Entangling Roots Visual"] = {
68295,
},
["Capturing The Unknown: KTC Snapflash Effect"] = {
68296,
},
["Invocar brebaje de kodo"] = {
68304,
},
["Infrared = Infradead: SI:7 Assassin Aura"] = {
68322,
},
["Atraer a kodo iracundo"] = {
68324,
},
["Transformar kodo en recuperación"] = {
68325,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (80%)"] = {
68327,
},
["Portal a Dalaran"] = {
68328,
71512,
181008,
200186,
209812,
215151,
230156,
396418,
},
["Teletransporte de Dan"] = {
68329,
},
["Olvidar ingeniería gnómica"] = {
68333,
},
["Olvidar ingeniería goblin"] = {
68334,
},
["Infrared = Infradead: Summon Orc Scout"] = {
68336,
},
["Infrared = Infradead: Despawn Orc Scout"] = {
68337,
},
["Explorador orco"] = {
68338,
},
["Infrared = Infradead: Quest Accept"] = {
68344,
},
["Infrared = Infradead: Quest Complete"] = {
68345,
},
["Infrared = Infradead: New Orc Scout from Gossip"] = {
68346,
},
["Invocar transporte de laboratorio automático"] = {
68348,
},
["Capturing The Unknown: Remove See Invis 1"] = {
68349,
},
["Cast Venomhide Counter"] = {
68350,
},
["Serpiente azul profundo"] = {
68351,
},
["Invocar montículo fértil"] = {
68353,
},
["Summon Fertile Mound Focus"] = {
68354,
},
["Rubor de núcleo"] = {
68356,
},
["Logro vehículo destruido"] = {
68357,
},
["Feed Meat Visual"] = {
68358,
95967,
},
["Feed Silithid Egg Visual"] = {
68359,
},
["Feed Silithid Meat Visual"] = {
68360,
},
["Driving Credit"] = {
68362,
68363,
68364,
68365,
},
["Crédito de bomba"] = {
68366,
68367,
},
["Encender luces"] = {
68368,
},
["Invocar núcleo de azsharita"] = {
68370,
},
["Infrared = Infradead: Orc Scout on Despawn or Death"] = {
68371,
},
["Summon Hobgoblin Pusher"] = {
68374,
},
["Empújame"] = {
68375,
},
["Lentes focales infrarrojas"] = {
68376,
69303,
77396,
77397,
78049,
78050,
396079,
},
["Llevar seforio enorme"] = {
68377,
},
["Core Delivery Quest Credit"] = {
68379,
},
["Recalentando"] = {
68380,
466753,
},
["Invocar montura de centauro Kolkar"] = {
68381,
},
["Invocar centauro Kolkar"] = {
68382,
},
["Force Master Ride Kolkar Centaur"] = {
68383,
},
["Montar sobre centauro Kolkar"] = {
68384,
},
["Colocar lanza"] = {
68385,
386825,
},
["Precious Cargo: Quest Accept"] = {
68386,
},
["¡Girocóptero!"] = {
68387,
},
["Lanzador de Astranaar"] = {
68388,
},
["Periodic Overheat"] = {
68389,
},
["He explotado"] = {
68393,
},
["Sumersión de perforador"] = {
68394,
},
["Muerte instantánea de Val'kyr de la oscuridad"] = {
68400,
},
["Muerte instantánea de Val'kyr de la luz"] = {
68401,
},
["Aura de estado vulnerable"] = {
68402,
},
["Aura de estado de encuentro de banda"] = {
68403,
},
["Meet Me Up Top: Quest Accept"] = {
68407,
},
["Warchief's Revenge: Quest Accept"] = {
68408,
},
["Warchief's Revenge: To the Wild Overlook Aura"] = {
68409,
},
["Absorber elemental de agua"] = {
68411,
},
["Absorb Water Elemental Credit"] = {
68412,
},
["¡Esponjoso!"] = {
68413,
},
["Spear Kill Credit"] = {
68414,
},
["Ira corrupta"] = {
68415,
1309670,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Absorb Water Elemental Channel"] = {
68419,
},
["Forzar reacción de Magram"] = {
68420,
},
["Meet Me Up Top: Quest Phase Controller Aura"] = {
68421,
},
["Invocar señor Aguarviente"] = {
68422,
},
["Portal de Wilfred"] = {
68424,
},
["Meet Me Up Top: Quest Complete"] = {
68425,
},
["Ciclón de los elementos"] = {
68436,
},
["Warchief's Revenge: On Quest Abandon"] = {
68438,
},
["Warchief's Revenge: On NPC Goal Complete"] = {
68439,
},
["Arrodillar"] = {
68442,
101394,
114045,
115368,
120415,
125920,
142479,
152029,
153964,
185585,
194836,
216481,
234219,
234220,
234221,
429175,
1235420,
},
["Evasión ebria"] = {
68443,
101293,
127967,
},
["Espíritu de la tormenta"] = {
68451,
},
["Espíritu del mar"] = {
68452,
},
["Cataclysm Tremors"] = {
68454,
},
["Forzar reacción de Gelkis"] = {
68455,
},
["Cañón de la fortaleza"] = {
68458,
},
["Lurking Spider Forcecast"] = {
68468,
},
["Invocar araña acechante"] = {
68469,
},
["[ph] Looking for Love"] = {
68470,
68471,
},
["[ph] Perfume In Love"] = {
68472,
},
["Quitar lanza"] = {
68474,
},
["Force Reaction Gelkis 4"] = {
68475,
},
["Maraudon Quest Invisibility Detection 1"] = {
68477,
},
["Aura periódica de perfume"] = {
68478,
},
["Aura periódica de colonia"] = {
68479,
},
["Phase - Quest Zone-Specific 05"] = {
68480,
},
["Phase - Quest Zone-Specific 06"] = {
68481,
},
["Phase - Quest Zone-Specific 07"] = {
68482,
},
["Phase - Quest Zone-Specific 08"] = {
68483,
},
["Warchief's Revenge: Rope Ladder A"] = {
68488,
},
["Warchief's Revenge: Rope Ladder B"] = {
68489,
},
["Destruir reliquias profanadas"] = {
68490,
},
["Invocar asesino renegado"] = {
68491,
},
["Forcecast Summon Forsaken Assassin"] = {
68492,
},
["[ph] Exotic Perfume"] = {
68494,
},
["Bullet Aggro"] = {
68497,
},
["Despegue de OOX"] = {
68499,
},
["Por la puerta trasera"] = {
68502,
},
["[ph] Exotic Cologne"] = {
68513,
},
["Logro de 25 de escarabajo de Anub'arak"] = {
68515,
},
["[DND] Summon Bunny"] = {
68516,
},
["Dominar al demonio"] = {
68524,
213463,
225561,
},
["Embelesar a lord Azrethoc"] = {
68525,
},
["Perfume inmune"] = {
68529,
},
["Colonia inmune"] = {
68530,
},
["Sombrero de zahorí deslucido"] = {
68531,
},
["Dressed to Impress Credit Force Cast"] = {
68536,
},
["Dressed to Impress Credit"] = {
68537,
},
["Dressed to Impress Force Cast Aura"] = {
68543,
},
["Bramido de lord Azrethoc"] = {
68545,
},
["Antorcha de las Sombras"] = {
68548,
232504,
},
["Efecto de antorcha de las Sombras"] = {
68549,
},
["Dan's Clear Vehicle"] = {
68550,
},
["Escudo de vengador de Dan"] = {
68551,
},
["Ride Karnum's Mount Aura"] = {
68553,
},
["Invocar montura de Karnum"] = {
68554,
},
["Barril colocado"] = {
68555,
},
["Force Master Ride Karnum's Mount"] = {
68556,
},
["Montar sobre montura de Karnum"] = {
68557,
},
["Gilneas - Quest - Abomination Kill Me"] = {
68558,
},
["Gilneas - Horrid Abomination Explosion"] = {
68560,
},
["Generic Dummy  - (Infinite) - LAB"] = {
68561,
},
["Lanzar brebaje"] = {
68564,
117830,
276213,
338147,
338148,
1238359,
},
["Impacto de brebaje"] = {
68568,
},
["Siren Kill Credit"] = {
68570,
},
["Cosmetic - Green Radiation (Whole Body)"] = {
68571,
},
["Volar a casa"] = {
68577,
199465,
199466,
},
["Fuerza del centeno"] = {
68578,
},
["Karnum's Mount Bombing Aura"] = {
68579,
},
["Salto de energía 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Deflagración de gigante de mar"] = {
68585,
},
["Perfume atrayente"] = {
68589,
68641,
},
["Égida de Campeón"] = {
68595,
},
["Gilneas - Quest - Save James"] = {
68596,
},
["Gilneas - Quest - Save Cynthia"] = {
68597,
},
["Gilneas - Quest - Save Ashley"] = {
68598,
},
["Vehicle Exit Dummy (Seat 2) - LAB"] = {
68599,
},
["Noquear maquinista"] = {
68600,
},
["Arcane Detonation Aura"] = {
68603,
},
["Arcane Detonation Trigger"] = {
68606,
},
["Pulverizador de perfume atrayente"] = {
68607,
},
["[DND] Summon Love is in the Air Add"] = {
68610,
},
["Arcane Detonation Targetting"] = {
68612,
},
["Derrame de colonia irresistible concentrada"] = {
68614,
68934,
},
["Argent Raid - Spectator - Alliance Cheer"] = {
68616,
},
["Argent Raid - Spectator - Horde Cheer"] = {
68617,
},
["Remove Naga Disguise"] = {
68619,
},
["Maldición de los huargen"] = {
68630,
68631,
69123,
69587,
},
["Invocar Godfrey personal"] = {
68632,
},
["Invocar Krennan personal"] = {
68633,
},
["Invocar Cringrís personal"] = {
68634,
},
["Forcecast Summon Personal Godfrey"] = {
68635,
},
["Forcecast Summon Personal Greymane"] = {
68636,
},
["Forcecast Summon Personal Krennan"] = {
68637,
},
["Finalización de introducción de huargen"] = {
68638,
68643,
},
["Forcecast Worgen Intro Completion"] = {
68639,
},
["Inmune a Grillete/Aturdir"] = {
68642,
},
["[DND] Love is in the Air Boss Validate Area"] = {
68644,
},
["Paquete propulsor"] = {
68645,
68721,
69188,
69193,
72359,
73077,
77814,
77816,
110054,
269585,
287989,
1213208,
},
["Fire Puzzle Credit"] = {
68648,
},
["Frost Puzzle Credit"] = {
68649,
},
["Arcane Puzzle Credit"] = {
68650,
},
["Shadow Puzzle Credit"] = {
68651,
},
["See Quest Invis 1"] = {
68653,
69723,
69949,
73147,
75577,
77639,
77650,
77667,
78038,
78526,
78944,
78946,
79771,
80438,
80759,
80831,
80915,
81802,
82210,
82225,
83303,
83723,
83850,
84021,
84347,
84435,
84595,
84637,
84892,
84893,
85001,
85002,
85087,
86637,
88176,
88507,
88583,
89974,
92359,
92430,
92896,
97741,
98536,
98605,
98675,
99150,
100709,
102868,
102869,
103398,
103974,
104018,
104334,
105001,
105025,
105525,
106035,
106101,
107496,
109268,
113193,
119404,
},
["Montón de carne comido"] = {
68654,
},
["Force Player to Get Rid of Meat"] = {
68655,
},
["Secret of Azsharite Kill Credit"] = {
68656,
},
["Explosión de arma lanzarredes"] = {
68658,
},
["Dame una descarga"] = {
68661,
},
["Pistola de zapador"] = {
68664,
},
["Desestabilización"] = {
68665,
236707,
},
["Forcecast Energized"] = {
68666,
},
["Oleada de adrenalina"] = {
68667,
344782,
1265359,
1265560,
},
["Pedir refuerzos"] = {
68668,
111755,
111756,
158701,
167979,
167980,
192072,
192073,
196563,
239954,
242717,
},
["Invocar aplastador"] = {
68673,
68674,
68679,
},
["Invocar cazavientos"] = {
68675,
},
["Orden de retirada"] = {
68676,
},
["Invocar comandante centauro"] = {
68677,
},
["Pedir sanación"] = {
68680,
292220,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["Llamar a mastines de ataque"] = {
68682,
},
["Aura de piedra de Escarcha"] = {
68688,
},
["Ride Jankie's Mount Aura"] = {
68689,
},
["Aura de piedra de Fuego"] = {
68690,
},
["Shadow Stone Aura"] = {
68691,
},
["Invocar montura de Jankie"] = {
68693,
},
["Ver portal de las Sombras"] = {
68694,
},
["Ver portal de fuego"] = {
68695,
},
["Ver portal de Escarcha"] = {
68696,
},
["Portal de Escarcha"] = {
68697,
},
["Portal de fuego"] = {
68698,
1301470,
},
["Force Master Ride Jankie's Mount"] = {
68700,
},
["Montar sobre montura de Jankie"] = {
68701,
},
["Vapores persistentes"] = {
68704,
},
["Azsharite Experiment 01 Kill Credit"] = {
68705,
},
["Melkins' Dummy"] = {
68706,
},
["Forcecast Cataclysm I"] = {
68709,
69027,
},
["Encogidito"] = {
68710,
},
["Force Reaction Magram 4"] = {
68713,
},
["Force Reaction Magram Zone"] = {
68714,
},
["Force Reaction Magram 4 Zone"] = {
68715,
},
["Refinería"] = {
68719,
68722,
},
["Cantera"] = {
68720,
68723,
},
["Force Reaction Gelkis Zone"] = {
68724,
},
["Force Reaction Gelkis 4 Zone"] = {
68725,
},
["Montado sobre una rata"] = {
68726,
},
["Apresurarse"] = {
68728,
},
["Invocar aura de centauro"] = {
68729,
},
["Ahogarse"] = {
68730,
89662,
235866,
},
["Rescatar a víctima sumida"] = {
68731,
},
["Agogridon Kill Credit"] = {
68734,
},
["Rescatar a velador sumido"] = {
68735,
},
["Rescatar a miliciano sumido"] = {
68736,
},
["Efecto de salvamento de miliciano sumido"] = {
68737,
68738,
},
["Drowning Militia Dummy"] = {
68739,
},
["Drowning Vehicle Exit Dummy"] = {
68740,
68741,
},
["Interact Dummy"] = {
68742,
68743,
142439,
443158,
1259454,
},
["Caer a portal de la muerte"] = {
68744,
},
["Desencogido"] = {
68745,
},
["Pisotón gigante"] = {
68746,
144596,
388844,
388857,
469303,
1214690,
},
["Giant Forcecast"] = {
68747,
},
["Forcecast Unleashed Magic"] = {
68748,
},
["Quest Phase 05"] = {
68750,
},
["[PH] Love is in the Air Boss Perfume Periodic"] = {
68751,
},
["Llamar a Buzzer"] = {
68752,
},
["Buzzer Forcecast"] = {
68765,
},
["Cometa colmillarr"] = {
68767,
},
["Semental blanco pequeño"] = {
68768,
},
["Raptor de marfil pequeño"] = {
68769,
},
["Death to Agogridon Complete"] = {
68770,
},
["Forjar hoja gélida"] = {
68774,
},
["Ola escalofriante"] = {
68778,
},
["Casco de vocalización de raptor"] = {
68779,
},
["Semblante congelado"] = {
68780,
68781,
},
["Forjar maza Natoescarcha"] = {
68785,
},
["Invocar tronadora restituida"] = {
68787,
},
["Lanzar saronita"] = {
68788,
68789,
1261281,
1261282,
1261286,
1261292,
1261294,
1261295,
1261299,
1261335,
1262049,
1272183,
1272761,
1272776,
1278303,
},
["Roca de saronita"] = {
68792,
68794,
68795,
},
["Pesadilla de magia"] = {
68793,
},
["Player Opens Raptor Cage"] = {
68796,
},
["Canal de guarda de almas"] = {
68797,
},
["Derrame de perfume atrayente concentrado"] = {
68798,
68927,
},
["Lanzar perfume"] = {
68799,
},
["Cronómetro de aliento profundo"] = {
68800,
},
["Raptor Cage: Cue from Player"] = {
68801,
},
["Up, Up & Away!: Summon Sling Rocket - Character"] = {
68804,
},
["Lanzador de cohete"] = {
68805,
},
["Up, Up & Away!: Force Cast from Rocket Sling"] = {
68806,
},
["Cachorro de tigre espectral"] = {
68810,
},
["Up, Up & Away!: Force Cast from Sling Rocket"] = {
68813,
},
["Up, Up & Away!: Quest Accept"] = {
68815,
},
["Periodically Spew Blood from Mouth"] = {
68816,
},
["Up, Up & Away!: Summon Sling Rocket - Trade Prince Gallywix"] = {
68817,
},
["Up, Up & Away!: Force Cast from Trade Prince Gallywix"] = {
68819,
},
["Pozo de Almas"] = {
68820,
68853,
68854,
68863,
158798,
182149,
195092,
206507,
206939,
208536,
208803,
227719,
296956,
296961,
1250543,
1250544,
1250545,
1250969,
1250980,
1251600,
},
["Reacción en cadena"] = {
68821,
195418,
195419,
278309,
278310,
},
["Cue from Rocket to Player"] = {
68822,
},
["Cue from Player to Raptors"] = {
68823,
},
["Explorador orco: amenaza"] = {
68830,
},
["Soulguard Channel Beam02"] = {
68834,
},
["Tótem abrasador inestable"] = {
68835,
},
["Cancel Player Vehicle Aura"] = {
68836,
},
["Impacto de canal de alma"] = {
68837,
},
["Warchief's Revenge: Rope Ladder A - Cover"] = {
68838,
},
["Alma corrupta"] = {
68839,
85790,
155229,
184700,
200674,
296295,
387121,
387130,
392269,
392305,
},
["Warchief's Revenge: Rope Ladder B - Cover"] = {
68840,
},
["Lanzar colonia"] = {
68841,
},
["¡Elemental inestable desatado!"] = {
68842,
68880,
68901,
68919,
},
["Reprensión de fuego inestable"] = {
68843,
},
["Periodically Play Attack Anim"] = {
68845,
},
["Extraer alma corrupta"] = {
68846,
},
["Nova de fuego inestable"] = {
68847,
},
["Aturdir reducido"] = {
68848,
318834,
412571,
412572,
412573,
456598,
},
["Brutito cartero"] = {
68850,
},
["Brutito mercader"] = {
68851,
},
["Well of Souls Soul Visual"] = {
68855,
126262,
200521,
},
["Invocar minielemental de fuego"] = {
68856,
},
["Well of Souls Periodic Visual Effect"] = {
68857,
68859,
68860,
200522,
200523,
200524,
},
["Purple Banish Visual"] = {
68862,
},
["Remiendo"] = {
68864,
},
["Encender esta vela"] = {
68865,
},
["Tormenta de almas"] = {
68870,
68872,
68886,
68896,
68897,
68898,
68904,
68905,
68906,
68907,
68921,
68925,
69008,
155105,
155106,
155109,
330716,
330720,
341913,
341914,
357986,
357987,
1288806,
1288872,
1288880,
1288896,
1288897,
1288907,
1288939,
1288948,
1303552,
1303554,
1303555,
},
["Almas gemebundas"] = {
68871,
68873,
68875,
68876,
68899,
68912,
236072,
236075,
242609,
},
["Tótem Corriente de sanación inestable"] = {
68874,
},
["Invocar minielemental de aire"] = {
68877,
},
["Invocar minielemental de agua"] = {
68878,
},
["Reprensión de agua inestable"] = {
68879,
},
["Nova de agua inestable"] = {
68881,
},
["Callar loco"] = {
68884,
},
["Yo ahí no subo"] = {
68885,
},
["Invocar elfo de la noche mohicano"] = {
68887,
},
["Tótem Piel de piedra inestable"] = {
68891,
},
["Maximum Mohicano"] = {
68892,
},
["Invocar minielemental de tierra"] = {
68894,
},
["Reprensión de tierra inestable"] = {
68900,
},
["Nova de tierra inestable"] = {
68902,
},
["Rodear a caballo"] = {
68903,
},
["Cuerda atada a caballo"] = {
68908,
},
["Tótem cólera de aire inestable"] = {
68910,
},
["Invocar a Gurgll"] = {
68911,
},
["Reprensión de aire inestable"] = {
68915,
},
["Mountain Horse Dummy"] = {
68916,
},
["Mountain Horse Credit"] = {
68917,
},
["Forcecast Player to Taunt Bulldozer"] = {
68918,
},
["Capturing The Unknown: See Invis Area Master"] = {
68920,
},
["Nova de aire inestable"] = {
68922,
},
["Enojar al bulldozer"] = {
68923,
},
["Forma de druida"] = {
68929,
226025,
},
["Hijos de Onyxia"] = {
68930,
},
["Druid Morph Periodic Trigger"] = {
68931,
68977,
},
["Tótem cólera de aire"] = {
68933,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 1"] = {
68935,
},
["Capturing The Unknown: Remove See Invis 2"] = {
68936,
},
["Capturing The Unknown: Remove See Invis 4"] = {
68937,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Cover"] = {
68938,
},
["Almas desatadas"] = {
68939,
68967,
68979,
},
["Canalizar cuerda"] = {
68940,
108102,
},
["Capturing The Unknown: Remove See Invis 3"] = {
68943,
},
["Bulldozer Exorcism Kill Credit"] = {
68944,
},
["Volver al campamento"] = {
68945,
312372,
},
["Colonia irresistible"] = {
68946,
68947,
},
["Pulverizador de colonia irresistible"] = {
68948,
},
["Cataclysm Forcecast"] = {
68954,
},
["Reacción inestable"] = {
68957,
461763,
461766,
},
["Ignición de arma"] = {
68959,
68960,
124086,
124090,
},
["[DND] Lingering Fumes Targetting (starter)"] = {
68965,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny"] = {
68966,
},
["Invocar guardia de la Guarida"] = {
68968,
},
["Argent Tournament Alliance Event Counter"] = {
68971,
},
["To The Cliffs: Quest Accept"] = {
68973,
},
["Montado sobre Bastia"] = {
68974,
73531,
},
["Saña"] = {
68975,
148903,
},
["Desviación"] = {
68976,
},
["Despellejador"] = {
68978,
},
["Invierno sin remordimientos"] = {
68981,
68983,
69780,
69781,
72259,
163326,
163327,
184637,
184639,
196770,
196771,
211793,
283559,
283560,
283561,
284349,
284352,
316794,
362542,
362543,
362545,
391934,
391946,
417338,
417350,
417411,
417416,
417419,
459189,
459190,
459191,
1233152,
1240264,
1240265,
1240266,
1243159,
},
["Explosión fantasma"] = {
68982,
},
["Invocar ensamblaje Arcano"] = {
68990,
109367,
220981,
223651,
},
["Huida oscura"] = {
68992,
279042,
},
["Pozo de Luz inestable"] = {
68993,
},
["Despellejados vivos"] = {
68995,
84560,
},
["Dos formas"] = {
68996,
},
["Caos Arcano"] = {
68998,
371688,
384249,
398939,
398940,
398977,
406854,
406858,
406859,
406860,
406862,
406864,
406865,
},
["Argent Tournament Horde Event Counter"] = {
69000,
},
["Vástago de Onyxia"] = {
69002,
69004,
69005,
69006,
},
["[DND] Argent Tournament - Event Controller - Alliance"] = {
69003,
},
["[DND] Argent Tournament - Event Controller - Horde"] = {
69007,
},
["Tromba explosiva"] = {
69009,
69011,
69012,
69015,
69019,
69263,
79567,
79655,
432332,
432333,
432334,
432419,
433361,
1252410,
},
["¡Al filo de la muerte!"] = {
69010,
},
["Don't Go Into The Light!: Quest Complete"] = {
69013,
},
["Teletransporte de cadáver"] = {
69016,
},
["Orbe detonante"] = {
69017,
},
["Don't Go Into The Light!: Summon Doc Zapnozzle"] = {
69018,
},
["Patada poderosa"] = {
69021,
355477,
},
["Desfibrilador"] = {
69022,
},
["Alma reflejada"] = {
69023,
69034,
69048,
69051,
},
["Residuo tóxico"] = {
69024,
70274,
83019,
84150,
305245,
305720,
315900,
315904,
316247,
316249,
316252,
316253,
371002,
},
["Eye of Frost Beam Dummy 02"] = {
69025,
},
["Eye of Frost Beam Dummy 03"] = {
69026,
},
["Confusión de persecución"] = {
69029,
},
["Buscar objetivo Val'kyr"] = {
69030,
},
["Eye of Frost Beam Aura 01"] = {
69032,
},
["Eye of Frost Beam Aura 02"] = {
69033,
},
["Eye of Frost Beam Aura 03"] = {
69036,
},
["Invocar Val'kyr"] = {
69037,
71843,
71844,
84162,
198179,
198526,
198527,
198528,
198530,
274599,
274601,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny B"] = {
69038,
},
["[DND] Holiday - Love is in the Air Boss - Bunny Lockdown"] = {
69039,
},
["Don't Go Into The Light!: Initial Placement Teleport"] = {
69040,
},
["Tromba de cohetes"] = {
69041,
72587,
81529,
84763,
87226,
121961,
153251,
153253,
176624,
188719,
197016,
197017,
212772,
223431,
223432,
271731,
271732,
271734,
271737,
271763,
280154,
294103,
294111,
294112,
294128,
301517,
301526,
301532,
301549,
301550,
466421,
466434,
466437,
466438,
470977,
470978,
472867,
473277,
473279,
473550,
473553,
473556,
473557,
473558,
474052,
474064,
1216113,
1216416,
1216417,
1216455,
1216460,
1216525,
1216526,
1216531,
1216661,
1220490,
1286917,
},
["El tiempo es oro"] = {
69042,
1225537,
1225540,
1225542,
},
["Don't Go Into The Light!: Despawn Doc Zapnozzle"] = {
69043,
},
["Los mejores precios del mercado"] = {
69044,
},
["Es cuestión de química"] = {
69045,
},
["Hobgoblin de bolsillo"] = {
69046,
77534,
},
["Disfraz de embajador"] = {
69054,
},
["Tajo de hueso"] = {
69055,
85736,
338846,
},
["Embozo de runas"] = {
69056,
},
["Cementerio de púas osarias"] = {
69057,
73142,
273088,
273089,
273090,
},
["Descarga de Fríosombra"] = {
69058,
1294811,
1294815,
},
["Amigo de los Faucenegra"] = {
69059,
},
["Cancel Friend Aura"] = {
69064,
},
["Empalado"] = {
69065,
156743,
166765,
175020,
262285,
282772,
283073,
294571,
350940,
384260,
436348,
445864,
449857,
450172,
451572,
1253879,
1265842,
1266621,
},
["Escudo de huesos"] = {
69069,
69642,
91629,
91631,
140524,
140525,
},
["Tormenta ósea"] = {
69075,
69076,
170775,
306141,
306513,
329865,
},
["Phase - Quest Zone-Specific 09"] = {
69077,
},
["Phase - Quest Zone-Specific 10"] = {
69078,
},
["Meet Me Up Top: Summon The Warchief"] = {
69079,
},
["Salva de huesos"] = {
69080,
96871,
96874,
96875,
},
["Precious Cargo: Force Cast from Gyrochoppa"] = {
69081,
},
["Esencia de eliminación de hielo"] = {
69084,
},
["Don't Go Into The Light!: Force Cast from Doc to Character"] = {
69085,
},
["Don't Go Into The Light!: Dummy from Character to Geargrinder Fajardo"] = {
69086,
},
["Esfera de hielo"] = {
69090,
},
["Pulso de hielo"] = {
69091,
69092,
69099,
},
["[DND] Argent Tournament - Event Controller Tirion - Alliance"] = {
69095,
},
["[DND] Argent Tournament - Event Controller Tirion - Horde"] = {
69096,
},
["[DND] Love is in the Air Boss Register Aggro"] = {
69097,
},
["[DND] Love is in the Air Boss Remove Aggro"] = {
69098,
},
["[DND] Love is in the Air Boss Trigger Add Spawn"] = {
69101,
},
["Invocar esfera de hielo"] = {
69103,
69104,
},
["Soul Horror Visual"] = {
69105,
69663,
},
["Aura de Asesinato múltiple"] = {
69106,
77546,
},
["Aura de invis de Asesinato múltiple"] = {
69107,
},
["Ráfaga de hielo"] = {
69108,
206921,
213796,
213807,
},
["Buscar objetivo de Ráfaga de hielo"] = {
69109,
69110,
},
["Greymane's Rescued Watchman Drown"] = {
69112,
},
["Flame Burst Trigger"] = {
69114,
},
["Idle .25 sec - Explode"] = {
69118,
},
["Idle .75 sec - Explode"] = {
69119,
69302,
},
["Idle 1 sec - Explode"] = {
69120,
71428,
},
["Idle .5 sec - Explode"] = {
69122,
69301,
},
["Oscuridad acuosa"] = {
69124,
},
["Añublo gaseoso"] = {
69125,
69126,
69152,
69154,
69157,
69159,
69161,
69162,
69163,
69164,
},
["Escalofrío del trono"] = {
69127,
},
["Devastado"] = {
69129,
173032,
193219,
297012,
313985,
1299405,
1304948,
},
["Enfermedad de alma"] = {
69131,
},
["Letargo"] = {
69133,
81075,
138949,
181494,
181495,
189564,
189565,
243398,
248320,
265427,
287825,
326868,
},
["Barrera Crepuscular"] = {
69135,
1237105,
1252788,
1266578,
1287957,
},
["Spiteful Apparition Visual"] = {
69136,
69658,
},
["See Quest Invis 2"] = {
69141,
69948,
73148,
75344,
77640,
77652,
77668,
78039,
79772,
81803,
82272,
83306,
83823,
83882,
84909,
85015,
87403,
88474,
88585,
89011,
92431,
92897,
94554,
97742,
98537,
98728,
99151,
100710,
102870,
103796,
103980,
104028,
104564,
105026,
106109,
106114,
106244,
106394,
106858,
107497,
108822,
108931,
110026,
113392,
127447,
165879,
196902,
},
["Invocar a Malicion"] = {
69143,
},
["Canalizando relámpago"] = {
69149,
71043,
74742,
82872,
220594,
237593,
},
["Aura de Aliento de Escarcha"] = {
69150,
},
["Machaque enérgico"] = {
69155,
},
["Inhalar añublo"] = {
69165,
69166,
},
["Poder profano"] = {
69167,
93686,
93730,
1250742,
},
["Aura de Ráfaga de Escarcha"] = {
69170,
},
["Low Plague Blight Visual Cancel"] = {
69171,
},
["Enseña del Señor Supremo"] = {
69172,
69189,
69190,
},
["Reflection Window Beam Visual"] = {
69174,
},
["Tighten Cord 01"] = {
69177,
},
["Invocar a Kalecgos"] = {
69178,
98069,
98435,
98573,
99884,
},
["Púas de hielo"] = {
69184,
76876,
132980,
141416,
},
["Pistola de gancho"] = {
69185,
181349,
181351,
181364,
181369,
181453,
182292,
182293,
182295,
182297,
182298,
182467,
182469,
182470,
182471,
182478,
182487,
182488,
182489,
182490,
182491,
182492,
182546,
182547,
182548,
182549,
182550,
182551,
182648,
182649,
182650,
182651,
182652,
182653,
182941,
182943,
183015,
215225,
215226,
215227,
215228,
232931,
324297,
324298,
347339,
},
["Cordón negro curvado"] = {
69186,
},
["Armadura de púas de Escarcha"] = {
69187,
},
["Soy una lanza"] = {
69191,
},
["Ráfaga cohete"] = {
69192,
},
["Force Player to Tighten Grapple Cable"] = {
69194,
},
["Añublo acre"] = {
69195,
},
["En existencias"] = {
69196,
143975,
163149,
},
["Raging Spirit Visual"] = {
69197,
69198,
},
["Activar Púas de hielo"] = {
69199,
},
["Espíritu enfurecido"] = {
69200,
69201,
},
["Lente de congelación 16 criomática"] = {
69202,
69230,
},
["Mascota adormilada"] = {
69204,
69205,
79328,
184620,
},
["Trepar por edificio"] = {
69213,
69214,
69215,
},
["[DND] Holdiay - Love is in the Air - Boss - Table Appear"] = {
69216,
},
["Abrir jaula Crepuscular"] = {
69217,
},
["[DND] Holiday - Love is in the Air - Summon Table"] = {
69218,
},
["Twilight Prisoner: Dummy from Player"] = {
69219,
},
["Twilight Prisoner: Force Cast from Cage"] = {
69220,
},
["Invocar reflexiones"] = {
69223,
},
["Force Player to Tower 01"] = {
69224,
},
["Force Player to Tower 02"] = {
69225,
},
["Force Player to Tower 03"] = {
69226,
},
["Explosión helada"] = {
69232,
69233,
69238,
71376,
71377,
71380,
160085,
160089,
160090,
},
["Thrall Vision Aura 00"] = {
69236,
},
["Gas inmundo"] = {
69240,
69244,
69248,
71307,
72270,
72272,
72274,
72276,
212338,
282161,
318913,
318919,
323750,
},
["Chillido de alma"] = {
69242,
},
["Crear granada mohicana"] = {
69243,
},
["Triza de Escarcha"] = {
69245,
69246,
312839,
},
["Thrall Vision Teleport"] = {
69247,
},
["Tighten Cord 02"] = {
69249,
},
["Force Player to Launch Grapple Sequence"] = {
69250,
},
["Maldición del Señor de los huargen"] = {
69251,
},
["Deflagración de Escarcha"] = {
69252,
153618,
},
["Invocar destellos"] = {
69253,
},
["Paseo en carruaje"] = {
69254,
317513,
},
["Invocar caballo de montaña presto"] = {
69255,
},
["Forcecast Summon Swift Mountain Horse"] = {
69256,
},
["Telescopio de prueba de Gilneas"] = {
69257,
},
["Forcecast Gilneas Telescope"] = {
69258,
},
["Thrall Vision Aura 02"] = {
69259,
},
["Thrall Vision Aura 01"] = {
69260,
},
["Forceitem Military Supplies"] = {
69261,
},
["Military Supplies Cover"] = {
69262,
},
["Armar explosivos"] = {
69265,
},
["Summon Vision Vehicle"] = {
69266,
77379,
},
["Force Master Ride Bunny"] = {
69267,
77418,
},
["Strip Vision Auras"] = {
69268,
77405,
},
["Idioma goblin"] = {
69269,
},
["Idioma huargen"] = {
69270,
},
["Thrall Vision Teleport Return"] = {
69271,
},
["Preparar paracaídas"] = {
69272,
},
["Marca de Dientefrío"] = {
69275,
},
["Espora de gas"] = {
69278,
69279,
},
["Impacto de mortero"] = {
69281,
},
["¡Jerónimo!"] = {
69282,
},
["Don't Go Into The Light!: Master"] = {
69283,
},
["Haz invisible"] = {
69289,
86341,
86424,
86822,
91553,
93476,
},
["Esporas contagiadas"] = {
69290,
},
["Inoculado"] = {
69291,
81227,
403021,
},
["Player AI Cast Beam"] = {
69292,
},
["Saltar desde torre"] = {
69295,
},
["Cámara de invasión"] = {
69296,
69297,
},
["Cancelar Resistencia a añublo"] = {
69298,
},
["Fragmento de prisión congelada"] = {
69299,
},
["Make Lucius Vulnerable"] = {
69300,
},
["Master Send Event 01"] = {
69306,
},
["Send Event 01"] = {
69307,
},
["Invocar a Agallas"] = {
69309,
69598,
88384,
},
["Bengala del Escuadrón Gob"] = {
69310,
},
["Invocar zona"] = {
69311,
69596,
88382,
},
["Invocar tritón"] = {
69312,
69597,
88383,
156846,
},
["Invocar a Volt"] = {
69313,
69595,
88380,
},
["Invocar a Tictac"] = {
69314,
69594,
88381,
157191,
245931,
},
["Morir en un incendio"] = {
69315,
},
["Grit: Rifle Ready"] = {
69317,
88397,
},
["Grit: Rifle Unready"] = {
69318,
88396,
},
["Salud a la mitad"] = {
69319,
},
["Patch: Rifle Ready"] = {
69320,
88390,
},
["Patch: Rifle Unready"] = {
69321,
88389,
},
["Escuadrón Gob: alto el fuego"] = {
69322,
88403,
},
["Escuadrón Gob: descansen armas"] = {
69323,
88402,
},
["Forma de espíritu"] = {
69324,
96568,
96642,
180665,
180822,
349869,
352446,
352749,
353232,
355708,
355789,
360799,
360907,
},
["Poner residuo"] = {
69325,
69326,
},
["Volar sobre jinete del viento"] = {
69329,
},
["Master Send Event 02"] = {
69331,
},
["Send Event 02"] = {
69332,
149912,
},
["Send Event 03"] = {
69333,
},
["Send Event 04"] = {
69334,
},
["Send Event 05"] = {
69335,
},
["Gob Squad Spell Override"] = {
69336,
},
["Master Send Event 03"] = {
69337,
},
["Master Send Event 04"] = {
69338,
},
["Master Send Event 05"] = {
69339,
},
["Invocar espíritu de águila"] = {
69340,
},
["Barca del amor"] = {
69341,
227150,
227155,
394194,
},
["Send Event 06"] = {
69343,
},
["Master Send Event 06"] = {
69344,
},
["Canalización de Thrall"] = {
69345,
},
["Random Idle Trigger"] = {
69346,
88387,
},
["Poder nigromántico"] = {
69347,
69753,
},
["\"Buscar refugio\" Activador"] = {
69348,
88400,
},
["\"Fall In\" Trigger"] = {
69349,
88404,
},
["Romántico"] = {
69352,
},
["¡A cubierto!"] = {
69353,
88379,
1270561,
},
["¡Enfocar Fuego!"] = {
69354,
88843,
},
["Sosteniendo una bomba"] = {
69356,
},
["Granada de azsharita"] = {
69368,
88408,
},
["Invocar barco del amor"] = {
69371,
70846,
70863,
},
["Selector de senda"] = {
69372,
},
["Lanzar fuego"] = {
69375,
88392,
127409,
141403,
141405,
},
["Perdigón de humo"] = {
69376,
88385,
},
["Bendición de los reyes olvidados"] = {
69378,
72586,
},
["Random Agro Trigger"] = {
69379,
88388,
},
["Ticker Bomb Event Trigger"] = {
69380,
},
["Favor de la Luz"] = {
69382,
166781,
},
["Hambre oscura"] = {
69383,
69384,
217138,
},
["Pergamino de runas de entereza"] = {
69385,
},
["Tambores de los reyes olvidados"] = {
69386,
},
["Tambores de lo Salvaje"] = {
69388,
78164,
},
["Bendición oscura"] = {
69391,
76061,
150244,
150265,
1242952,
},
["Tentáculo vs Grembul"] = {
69394,
},
["Draco de Onyxia"] = {
69395,
},
["Montar sobre tentáculo A"] = {
69396,
},
["Destripar almas"] = {
69397,
69398,
190670,
220893,
410598,
410615,
410616,
},
["Explosión incineradora"] = {
69401,
69402,
70174,
70175,
202290,
233220,
254256,
270370,
423467,
},
["Montar sobre tentáculo B"] = {
69407,
},
["Tentáculo vs Belindah"] = {
69408,
},
["Segador de almas"] = {
69409,
69410,
154514,
343294,
343295,
362771,
362772,
362773,
362774,
362775,
362777,
448229,
459495,
459496,
469180,
1241521,
},
["Summon Naga Attacker"] = {
69411,
},
["Fragmento abisal"] = {
69412,
},
["Estrangulando"] = {
69413,
70569,
},
["Tentáculo repele"] = {
69414,
84566,
},
["Golpe con tentáculo"] = {
69415,
},
["Piedra rúnica detonante"] = {
69417,
392393,
},
["Aura de restos de piedra rúnica"] = {
69418,
},
["Invocar tronadora reforzada"] = {
69419,
},
["Spitelash Runestone Credit"] = {
69432,
},
["Montar sobre catapulta de los Renegados"] = {
69434,
},
["Corazón de Arkkoroc"] = {
69437,
},
["Satisfacción de muestra"] = {
69438,
},
["Llevar corazón de Arkkoroc"] = {
69440,
},
["Pringue de perfume"] = {
69445,
},
["Cachorro de can del Núcleo"] = {
69452,
},
["Calmar a espíritu de tierra"] = {
69453,
},
["Subyugación"] = {
69456,
77653,
248040,
254731,
330931,
330938,
330948,
1239762,
1255671,
1255672,
},
["Player Cast Tentacle Summon"] = {
69457,
},
["Invocar tentáculo"] = {
69459,
104972,
105535,
},
["Player Ride Tentacle"] = {
69460,
},
["Crear Espinazo empalador"] = {
69465,
105151,
},
["Drenar calor"] = {
69470,
69471,
},
["Impacto de Espinazo empalador"] = {
69481,
},
["Expiación oscura"] = {
69482,
69483,
},
["Phase - Quest Zone-Specific 11"] = {
69484,
},
["Phase - Quest Zone-Specific 12"] = {
69485,
},
["Phase - Quest Zone-Specific 13"] = {
69486,
},
["Recalentamiento"] = {
69487,
69488,
86633,
218228,
218229,
298571,
299085,
412636,
},
["Muestra de chocolate"] = {
69489,
},
["Aura de la Oscuridad"] = {
69490,
69491,
71110,
93717,
93718,
93719,
337281,
337284,
},
["Cosmetic - Billowing Smoke Cloud"] = {
69494,
},
["Coleccionista de talismanes"] = {
69510,
},
["Talismán de la suerte"] = {
69511,
},
["Loaned Flying Mound Linked Aura (DND)"] = {
69512,
},
["Final Confrontation: Out of Bounds Exit Controller"] = {
69513,
},
["Invocar no-muerto"] = {
69516,
},
["Tentacle Entry Spell"] = {
69518,
},
["Saronita"] = {
69521,
},
["Summon Submerge Bunny"] = {
69522,
},
["Ride Submerge Bunny"] = {
69523,
},
["Submerge Bunny Phase - Alliance"] = {
69524,
},
["Descarga de las Sombras potenciada"] = {
69528,
},
["Tributo elfo de sangre a Grom"] = {
69530,
},
["Crear pulsera de talismanes preciosos"] = {
69531,
},
["Tributo draenei a Uther"] = {
69533,
},
["Invocar montura"] = {
69534,
164049,
},
["Prole de grifo"] = {
69535,
},
["Cachorro de jinete del viento"] = {
69536,
},
["Combinar moco pequeño"] = {
69537,
69538,
},
["Tigre zipao"] = {
69539,
},
["Invocar moco grande"] = {
69540,
},
["Monje pandaren"] = {
69541,
69800,
},
["Trigger Throw Pants"] = {
69542,
},
["Trigger Throw Shirt"] = {
69543,
},
["Trigger Throw Unmentionables"] = {
69544,
},
["Man Down Trigger"] = {
69546,
},
["Trigger Throw Water"] = {
69548,
},
["Teletransportar a maestro"] = {
69550,
69551,
88378,
},
["Combinar moco grande"] = {
69552,
69553,
},
["Gob Squad Master Heartbeat"] = {
69555,
88401,
},
["Despawn Trigger"] = {
69556,
88406,
128058,
},
["Despawn Trigger from Master"] = {
69557,
88405,
},
["Moco inestable"] = {
69558,
},
["Pringue de colonia"] = {
69563,
},
["¡Apaleado!"] = {
69572,
},
["Cercenamiento arqueado"] = {
69579,
},
["Carne pustulosa"] = {
69581,
198547,
},
["Teletransporte a Valormok"] = {
69588,
},
["Invocar imagen de Andorel"] = {
69589,
},
["Force Player to Summon Andorel"] = {
69590,
},
["Tirar lanza"] = {
69592,
71466,
99978,
100002,
100031,
116685,
215194,
215195,
255309,
255310,
255311,
447266,
447270,
447272,
1214509,
},
["Lanzar camisa"] = {
69593,
},
["Aumentar daño con hechizos 222"] = {
69599,
},
["Lanzar pantalones"] = {
69600,
},
["Lanzar ropa interior"] = {
69601,
},
["Posición congelada"] = {
69609,
},
["Combinar ventaja moco grande"] = {
69610,
69611,
69617,
},
["Detonación de superficie a superficie"] = {
69612,
},
["Lanzar agua"] = {
69614,
183769,
192336,
192337,
322891,
331255,
361921,
365330,
365433,
401112,
451050,
},
["Deflagración de bombardeo"] = {
69618,
196034,
},
["Colisión de pedrusco"] = {
69620,
},
["Goblin Shatter Cue"] = {
69621,
},
["Player Voluntarily Ejects From Craft"] = {
69623,
},
["Invocar sacerdote del aire"] = {
69624,
},
["Sabor a sangre"] = {
69634,
73858,
213738,
372011,
372012,
},
["Aura de extintor"] = {
69635,
},
["Raging Ghoul Spawn"] = {
69636,
},
["Risen Witch Doctor Spawn"] = {
69639,
},
["Gryphon/Wyvern Pet - Mounting Check Aura"] = {
69641,
1310138,
1310261,
1310294,
},
["Unstable Ooze Trigger"] = {
69644,
},
["Resolución desesperada"] = {
69647,
},
["Reclamar propiedad en la playa"] = {
69648,
},
["Water Splash (Self)"] = {
69657,
188229,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Brea ardiente"] = {
69660,
70374,
70383,
70397,
70403,
71030,
71335,
71339,
122259,
148181,
148184,
148208,
155426,
191678,
191684,
191687,
205420,
206280,
206281,
206307,
206350,
206376,
215944,
215985,
266279,
266280,
266281,
377824,
377825,
1259257,
},
["Force Player to Summon Labgoblin"] = {
69661,
},
["Lavandería de Aquanos"] = {
69664,
377715,
},
["Disfraz de los Atracasol"] = {
69672,
70973,
70974,
},
["Disfraz de El Pacto de Plata"] = {
69673,
70971,
70972,
},
["Infección mutada"] = {
69674,
69706,
70003,
70004,
70005,
70006,
70090,
},
["Cosmetic - Alpha State 50%"] = {
69676,
},
["Mini K.T."] = {
69677,
},
["Artillería de cohetes"] = {
69678,
69679,
70609,
71371,
},
["Mini Explosión de Escarcha"] = {
69681,
},
["Lil' K.T. Focus"] = {
69682,
},
["Lil' K.T. Passive"] = {
69683,
},
["Phase Shift 1: Forlorn Ridge"] = {
69684,
},
["Forcecast Phase Shift 1: Forlorn Ridge"] = {
69685,
},
["Canguro de raptores"] = {
69704,
},
["Bajo cero"] = {
69705,
194907,
195752,
},
["Desatar al raptor"] = {
69707,
},
["Aumentar daño con hechizos 250"] = {
69709,
},
["Mulgore Quilboar Cage Invisibility Cancel"] = {
69721,
},
["Crear hojas antiguas forjadas por los dragones"] = {
69722,
},
["Lich Pet Aura OnKill"] = {
69731,
},
["Aura de mascota exánime"] = {
69732,
},
["Sanación cauterizante"] = {
69733,
69734,
284973,
285026,
405116,
},
["Lich Pet OnSummon"] = {
69735,
},
["Lich Pet Aura Remove"] = {
69736,
},
["Shiny Shard of the Scale - Equip Effect"] = {
69739,
},
["GCS"] = {
69743,
},
["Generador de campo de sigilo"] = {
69744,
135158,
},
["General Trigger 2 to Vehicle"] = {
69745,
},
["General Trigger 1 From Passenger 2"] = {
69748,
},
["Shiny Shard of the Scale Heal Targeter"] = {
69749,
},
["Moco emanador débil"] = {
69750,
69751,
},
["See Quest Invis 3"] = {
69752,
69915,
73205,
75334,
77669,
77698,
77933,
78040,
82335,
83906,
85077,
88514,
88653,
88703,
90907,
92479,
92901,
97743,
100467,
100711,
102871,
103797,
104161,
104565,
105095,
105110,
106110,
106278,
106622,
107833,
108823,
110052,
113700,
127450,
173258,
},
["Purified Shard of the Scale Heal Targeter"] = {
69754,
},
["Purified Shard of the Scale - Equip Effect"] = {
69755,
},
["Arnés de guerra"] = {
69756,
146989,
190732,
193918,
244142,
},
["Distintivo de mención de los Hijos de Hodir"] = {
69757,
},
["Moco emanador"] = {
69760,
69761,
},
["Magia desencadenada"] = {
69762,
},
["Ruptura de aturdimiento"] = {
69763,
69764,
69765,
70200,
},
["Invocar muro de hielo"] = {
69767,
69768,
},
["Crear fuegos artificiales morados perpetuos"] = {
69773,
},
["Crear ídolo de ogro tallado"] = {
69777,
},
["Raudal de mocos"] = {
69782,
69783,
69785,
69788,
69789,
69796,
69797,
69798,
69799,
69801,
69802,
},
["Destruir muro"] = {
69784,
70224,
70225,
137517,
},
["Southern Rocketway Exchange to Goblin City Taxi Spell"] = {
69791,
},
["Force Player Ride Submerge Bunny"] = {
69792,
},
["Force Cast Ride Gyrocopter"] = {
69793,
},
["Invocar girocóptero"] = {
69794,
92676,
93054,
157260,
157876,
276249,
277238,
280606,
299855,
383484,
383741,
},
["Ooze Flood Trigger"] = {
69795,
},
["Twilight Dragon Trigger"] = {
69803,
},
["Forcecast Twilight Dragon Trigger"] = {
69804,
},
["Confalón de batalla de El Rompecielos"] = {
69808,
},
["Confalón de batalla Kor'kron"] = {
69809,
141394,
},
["Invocar confalón de batalla de El Rompecielos"] = {
69810,
},
["Invocar confalón de batalla Kor'kron"] = {
69811,
},
["¿Muerte?"] = {
69812,
},
["Gas Fighter: Gas Stream"] = {
69813,
},
["Forcecast Fall to Death Port"] = {
69814,
},
["Invocar necrófago enfurecido"] = {
69817,
69818,
},
["Invocar kodo Caminasol"] = {
69820,
},
["Gas Fighter: Gas Hose"] = {
69821,
},
["Cancel Fake Death"] = {
69825,
},
["Invocar gran kodo Caminasol"] = {
69826,
},
["¡Emboscada de los Tótem Siniestro!"] = {
69827,
69834,
},
["Clon de Cámaras de Reflexión"] = {
69828,
69837,
},
["Deflagración de moco inestable"] = {
69832,
69833,
69839,
},
["Invocar abominación torpe"] = {
69835,
},
["Invocar médico brujo resucitado"] = {
69836,
},
["Reforjar Quel'Delar"] = {
69838,
},
["Invocar Deflagración de moco inestable"] = {
69840,
},
["Aliento de Pirofrío"] = {
69841,
150101,
150102,
284911,
},
["Halls of Reflection Targeting"] = {
69843,
},
["Vertex Color Bright Red"] = {
69844,
},
["Kalecgos to Kalec Transform"] = {
69852,
},
["Malicion Kill Credit"] = {
69853,
},
["Invocar crocolisco de pantano"] = {
69854,
},
["Sanar montaraz herido"] = {
69855,
},
["Provocar a Arthas"] = {
69857,
},
["Estandarte de Koroth robado"] = {
69858,
},
["Crisol de almas visual"] = {
69859,
},
["Halls of Reflection Ghost Visual"] = {
69861,
},
["Cebo de sombras"] = {
69862,
},
["Bajo la sombra amenazante"] = {
69863,
},
["Flor de Los Baldíos"] = {
69867,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Corriente de peste"] = {
69871,
},
["Forcecast Shadow Summoning"] = {
69872,
},
["Cosmetic - Combat Attack 1H (Impact)"] = {
69873,
},
["Reclamado"] = {
69874,
272575,
273024,
},
["Warbringer NPC Appearance - Orgrimmar"] = {
69875,
},
["Transformación de general de brigada de la Alianza (Ventormenta)"] = {
69877,
},
["Invocar parra"] = {
69878,
154810,
},
["Summon Weeping Soul Missile"] = {
69881,
},
["Consumir a las Sombras"] = {
69883,
},
["Aura de Consumir a las Sombras"] = {
69884,
},
["Enervado"] = {
69885,
346361,
1221402,
},
["Saltar a unidad"] = {
69886,
82435,
},
["Cancel Frost Credit Application"] = {
69888,
},
["Copy Weapon (No Threat)"] = {
69891,
69893,
153698,
},
["Copy Off-hand Weapon (No Threat)"] = {
69892,
},
["Copy Offhand Weapon (No Threat)"] = {
69896,
},
["Lanzar artefacto de valor incalculable"] = {
69897,
104959,
201175,
201176,
434659,
434661,
434662,
},
["Reflejar hechizos"] = {
69901,
},
["Canal de Cadenas Arcanas"] = {
69907,
},
["Suicide (No Log) - Halls of Reflection"] = {
69908,
},
["Templar Quel'Delar"] = {
69922,
},
["Nonsense Trigger"] = {
69928,
88391,
},
["Corriente de espíritu"] = {
69929,
},
["Golpe aciago"] = {
69933,
},
["Forcecast Nonsense Trigger"] = {
69935,
},
["Phase Normal + Dungeon Encounter 1"] = {
69942,
108333,
},
["Forcecast Summon Gurgll"] = {
69943,
},
["Crear bengala del Escuadrón Gob"] = {
69944,
},
["Forcecast Gob Squad Flare"] = {
69945,
},
["Invocar girocóptero militar"] = {
69946,
},
["Invocar guijarro de basalto"] = {
69947,
},
["Forcecast Ruins of Nordressa Invs Update"] = {
69950,
},
["Latido de ayudante Arcano"] = {
69951,
},
["Ver portal a torre"] = {
69952,
93380,
},
["Portal de la torre"] = {
69953,
},
["Apertura de portal de mago"] = {
69954,
168623,
196603,
},
["Despawn Weeking Souls"] = {
69955,
},
["Devolver Quel'Delar templado"] = {
69956,
},
["Glifo de Golpe de la Plaga"] = {
69961,
},
["Invocar Quel'Delar maligna"] = {
69966,
},
["Necessary Roughness: Summon Steamwheedle Shark 000"] = {
69971,
},
["Necessary Roughness: Summon Steamwheedle Shark 001"] = {
69976,
},
["Necessary Roughness: Summon Steamwheedle Shark 002"] = {
69977,
},
["Necessary Roughness: Summon Steamwheedle Shark 003"] = {
69978,
},
["Necessary Roughness: Summon Steamwheedle Shark 004"] = {
69979,
},
["Necessary Roughness: Summon Steamwheedle Shark 005"] = {
69980,
},
["Necessary Roughness: Summon Steamwheedle Shark 006"] = {
69981,
},
["Necessary Roughness: Summon Steamwheedle Shark 007"] = {
69982,
},
["Necessary Roughness: Despawn Summoned Steamwheedle Sharks"] = {
69987,
},
["Fourth and Goal: Deathwing Sound 4"] = {
69988,
},
["Necessary Roughness: On Quest Aura"] = {
69990,
},
["Trolling for Information: Troll Trigger Aura"] = {
69991,
},
["Lanzar bombalón"] = {
69992,
69993,
},
["Luminosidad"] = {
69994,
429007,
431402,
444109,
453445,
},
["Trolling for Information: Frostmane Soothsayer Speech Trigger"] = {
69995,
},
["Pergamino de runas de Luminosidad"] = {
69996,
},
["Green Abomination Hittin' Ya Proc"] = {
70001,
},
["Green Abomination Hittin' Ya Effect"] = {
70002,
},
["Soothsayer Kill Credit SE"] = {
70007,
},
["Soothsayer Kill Credit SW"] = {
70008,
},
["Soothsayer Kill Credit W"] = {
70009,
},
["Entregar armas confiscadas"] = {
70011,
},
["Redimido"] = {
70012,
290792,
},
["Coacción de Quel'Delar"] = {
70013,
},
["Necessary Roughness: Summon Bilgewater Buccaneer"] = {
70015,
},
["Disparar cañón de nave de guerra"] = {
70017,
70021,
70246,
110254,
110255,
},
["Escalar la colina"] = {
70018,
70019,
70020,
70024,
70025,
70026,
},
["Frost Bomb Targeting Visual"] = {
70022,
},
["Hojatiburón"] = {
70027,
},
["Pack Your Bags - Quest Complete"] = {
70032,
},
["Pack Your Bags: Summon Milo's Gyrocopter"] = {
70035,
},
["Montar en girocóptero de Milo"] = {
70036,
},
["Arnés de guerra grandioso"] = {
70038,
},
["See Coldridge Tunnel Rocks - See Quest Invis 1"] = {
70042,
},
["See Milo Geartwinge - See Quest Invis 2"] = {
70044,
},
["Milo Geartwinge Invisibility - Quest Invis 2"] = {
70045,
},
["A Trip to Ironforge - Quest Complete"] = {
70046,
},
["Follow That Gyro-Copter - Quest Start"] = {
70047,
},
["[DND] Lich Pet"] = {
70049,
70050,
},
["Chutar bombalón"] = {
70051,
70052,
},
["Revivir Campeón"] = {
70053,
},
["Faction ID: Horde"] = {
70056,
70059,
70060,
},
["Faction ID: Alliance"] = {
70057,
70058,
70061,
},
["Fourth And Goal: Signal Back to Shredder"] = {
70062,
},
["Furia de la Agonía de Escarcha"] = {
70063,
72350,
72351,
},
["Muerte de zarza"] = {
70064,
},
["Bramblescar Growth Summon"] = {
70066,
},
["Ooze Flood Periodic Trigger"] = {
70069,
},
["Trolling for Information: Quest Complete"] = {
70071,
},
["Trolling for Information: Quest Start"] = {
70072,
},
["Pulverizar químico"] = {
70074,
227376,
},
["Fourth and Goal: Summon Bilgewater Buccaneer"] = {
70075,
},
["Caricia de muerte"] = {
70078,
285213,
288415,
},
["Ooze Flood Periodic Trigger Cancel"] = {
70079,
},
["Ciclón de fuego"] = {
70085,
87508,
237591,
428986,
},
["Fourth and Goal: Cat's Mark Aura & Invis"] = {
70086,
},
["SetHealth (100%)"] = {
70088,
},
["No-muerto"] = {
70089,
},
["Efecto de Ciclón de fuego"] = {
70091,
},
["Slave Trigger"] = {
70098,
},
["Slave Trigger Aura"] = {
70099,
},
["Slave Formation Trigger"] = {
70100,
},
["Invocar Ciclón de fuego"] = {
70101,
},
["Miedo de Ciclón de fuego"] = {
70102,
},
["Teletransporte a nave enemiga"] = {
70104,
},
["Phase - Quest Zone-Specific 05 - BS"] = {
70105,
},
["Helado hasta los huesos"] = {
70106,
137085,
144216,
200202,
210268,
342736,
342744,
386855,
},
["Escalofrío penetrante"] = {
70107,
70109,
370898,
377351,
377359,
381773,
431145,
},
["Acid Ground Cloud Visual (Purple)"] = {
70108,
},
["Efecto de script de Beso de la Maestra"] = {
70110,
},
["Aura polvorienta"] = {
70111,
337583,
},
["Permanent Feign Death (On Fire)"] = {
70112,
},
["Sprint - No Visual"] = {
70113,
},
["Threat (5k) - player only"] = {
70114,
79246,
},
["Aura de 1% de amenaza"] = {
70115,
74500,
79233,
},
["Agarre helado"] = {
70117,
70122,
160332,
},
["Verificar estado Ausente"] = {
70119,
},
["Sobre la cubierta de El Rompecielo"] = {
70120,
},
["Sobre la cubierta del Martillo de Orgrim"] = {
70121,
},
["Frío virulento"] = {
70123,
},
["Caza de jirafas"] = {
70124,
},
["Señal de Escarcha"] = {
70126,
92307,
},
["Sacudida mística"] = {
70127,
70128,
},
["Cazar presa"] = {
70129,
334610,
383693,
},
["Ventisca potenciada"] = {
70130,
70131,
70132,
},
["Hoja envenenada"] = {
70133,
164460,
170689,
177940,
177943,
412236,
412245,
},
["Vehicle Test"] = {
70143,
},
["Class Credit Effect"] = {
70146,
},
["Dun Morogh - Coldridge Valley - Class Credit Periodic"] = {
70147,
},
["Dun Morogh - Coldridge Valley - Class Credit Forcecast"] = {
70148,
},
["Player Opens Bristleback Cage"] = {
70149,
},
["Throw Torch (Attack 1H)"] = {
70152,
124200,
},
["Jabaguerrero de montar"] = {
70154,
},
["Soplar cuerno de desafío"] = {
70155,
},
["Invocar pirómano Erizapúas"] = {
70156,
},
["Botella verde"] = {
70158,
71630,
71702,
71826,
},
["Botella naranja"] = {
70160,
71627,
71703,
71827,
},
["DEFENSA MENOR"] = {
70163,
},
["Invocar jabalí de asalto Erizapúas"] = {
70165,
},
["Muro de escudo impenetrable"] = {
70166,
},
["Force Player to Summon Boar"] = {
70167,
},
["Pulverizador de vómito"] = {
70169,
70176,
},
["[DND] Dustfall"] = {
70179,
},
["Friendly NPC Defensive Spell"] = {
70187,
},
["Análisis de fragancia en el aire"] = {
70192,
},
["Cambio de fase de Quel'Delar"] = {
70193,
},
["Vínculo oscuro"] = {
70194,
139358,
180796,
183194,
246943,
246944,
246945,
274646,
289165,
289168,
329326,
329431,
},
["[PH] Portable Hole"] = {
70195,
},
["Lanza empaladora"] = {
70196,
71443,
122220,
122224,
126415,
191927,
191946,
191975,
191977,
192094,
193183,
268796,
1302943,
1302944,
1302945,
1302946,
1302948,
},
["447: Force Cast Overloaded Generator Master"] = {
70197,
},
["447: Summon Overloaded Generator"] = {
70198,
},
["Retirada cegadora"] = {
70199,
},
["Es Val'kyr"] = {
70203,
},
["Domesticar jabalí"] = {
70214,
},
["Hinchazón gaseosa"] = {
70215,
70672,
},
["Tame Boar Trigger"] = {
70216,
},
["Aturdir de Domesticar jabalí"] = {
70217,
},
["Red de jabalí"] = {
70218,
},
["Objetivo de cuerpo a cuerpo"] = {
70219,
70222,
70294,
70295,
},
["447: Despawn Overloaded Generator"] = {
70220,
},
["Invocar jabalí Crines de Acero"] = {
70221,
},
["447: Overloaded Generator Master"] = {
70223,
},
["447: Overloaded Generator Visual"] = {
70226,
},
["Sangre potenciada"] = {
70227,
70232,
70304,
70320,
70711,
141484,
141504,
},
["Perfume \"VICTORIA\""] = {
70233,
},
["Perfume \"Encantadora\""] = {
70234,
},
["Perfume \"Para siempre\""] = {
70235,
},
["447: Stove Leak Visual"] = {
70236,
},
["447: Force Cast Stove Leak Master"] = {
70238,
},
["447: Stove Leak Master"] = {
70239,
},
["447: Despawn Stove Leak"] = {
70240,
},
["447: Summon Stove Leak"] = {
70241,
},
["Colonia \"Bravura\""] = {
70242,
},
["Colonia \"INCONDICIONAL\""] = {
70243,
},
["Colonia \"Hechicería\""] = {
70244,
},
["447: Force Cast Smoldering Precast Bed Master"] = {
70245,
},
["447: Smoldering Bed Master"] = {
70247,
},
["447: Despawn Smoldering Bed"] = {
70248,
},
["447: Summon Smoldering Bed"] = {
70249,
},
["447: Smoldering Bed Visual"] = {
70250,
},
["447: Smoldering Bed Precast Master"] = {
70251,
},
["447: Summon Gasbot"] = {
70252,
},
["447: AICast Gasbot Master"] = {
70253,
},
["447: Gasbot Master"] = {
70254,
},
["447: Despawn Gasbot"] = {
70255,
},
["447: Gasbot Gas Stream"] = {
70256,
},
["447: Gasbot Explosion"] = {
70259,
},
["447: Gasbot Scriptcast to Character"] = {
70260,
},
["Validación"] = {
70261,
70364,
70505,
73301,
73328,
73329,
},
["447: Explosion + Fire"] = {
70262,
},
["Capturar bandera"] = {
70263,
70365,
70506,
401576,
},
["Thalorien Buscalba Credit"] = {
70265,
},
["Provocar a invasores necrófagos"] = {
70266,
},
["Provocar a asaltantes de tumbas"] = {
70267,
},
["447: Claims Adjuster Quest Invis 1"] = {
70268,
},
["Invisibilidad de Tuerceganzúas"] = {
70287,
},
["Level Up Effect - Red"] = {
70288,
},
["Crown Thug Repel Trap"] = {
70289,
},
["Crown Thug Repel Call"] = {
70290,
},
["Filoescarcha"] = {
70291,
70305,
70306,
71323,
71325,
},
["Golpe glacial"] = {
70292,
71316,
},
["Controlador de orbe - Activar"] = {
70293,
},
["Defender la zona"] = {
70297,
73321,
350088,
350153,
362482,
},
["Whirlwind Visual (Quel'Delar)"] = {
70300,
},
["Summon Alliance"] = {
70301,
},
["Tierra cegadora"] = {
70302,
},
["Atácame"] = {
70303,
73317,
115532,
116344,
116418,
116458,
136411,
153324,
183507,
209879,
211013,
234280,
240004,
247133,
319546,
404519,
447441,
},
["Summon 4 Alliance"] = {
70307,
},
["Transformación mutada"] = {
70308,
70311,
70402,
70405,
71503,
},
["Lanzamiento desgarrador"] = {
70309,
174500,
204201,
204207,
204209,
214433,
},
["Horde Defense Credit"] = {
70310,
},
["Recuperar"] = {
70312,
70315,
195028,
215656,
234399,
259224,
259368,
312459,
346221,
352820,
360204,
360205,
360208,
362453,
362456,
365598,
365970,
365973,
365974,
368684,
368691,
368692,
378146,
413961,
422993,
1287241,
},
["Cajasesos"] = {
70313,
},
["Aléjate"] = {
70314,
73316,
},
["Life Savings: Hand Over the Keys"] = {
70318,
},
["Life Savings: Force Cast Summon the Hot Rod"] = {
70319,
},
["Life Savings: Summon the Hot Rod"] = {
70321,
},
["Life Savings: Hot Rod Skid"] = {
70325,
},
["Life Savings: Hot Rod - Knockback Trigger"] = {
70329,
},
["Life Savings: Hot Rod - Knockback"] = {
70330,
},
["Peste necrótica"] = {
70337,
70338,
},
["Friendly Boss Damage Mod"] = {
70339,
},
["Furia del león"] = {
70340,
},
["Apiladora de Crecer"] = {
70345,
77117,
91861,
94639,
119937,
143463,
},
["Paquete de cohetes utilizable"] = {
70348,
},
["Invocar barril"] = {
70349,
122167,
262672,
369354,
},
["Llevar barril"] = {
70350,
131820,
214133,
1235262,
1241997,
},
["Experimento inestable"] = {
70351,
},
["Variable de mocos"] = {
70352,
},
["Variable gaseosa"] = {
70353,
},
["Rescatar a habitante esclavizado"] = {
70354,
},
["Efecto de Flema de Fuego"] = {
70357,
},
["Invocar braceros necrófagos"] = {
70358,
},
["Efecto de Invocar braceros necrófagos"] = {
70359,
},
["Cómete los mocos"] = {
70360,
},
["Forjar de Mograine"] = {
70366,
},
["Forjar llama azul"] = {
70367,
},
["Efecto de caminar bajo el agua"] = {
70368,
},
["Invocar horror desgarbado"] = {
70372,
191759,
},
["Abomination Vehicle Power Drain"] = {
70385,
},
["Life Savings: Rope Ladder - Cover"] = {
70389,
},
["Life Savings: Rope Ladder"] = {
70390,
},
["Estigma negro"] = {
70392,
},
["Tajo de necrófago"] = {
70396,
},
["Corrupción del clamainferno"] = {
70401,
70424,
},
["Cinta de Precioso"] = {
70404,
72968,
},
["Gates of Mulgore Kill Credit"] = {
70406,
},
["Polimorfia: araña"] = {
70410,
72106,
},
["Vista de águila"] = {
70411,
},
["Cohete celestial"] = {
70413,
},
["Transformar en invisible"] = {
70414,
},
["Cosmetic - Flame Patch 0.5 (WhileDead)"] = {
70415,
},
["The New You: Create Shiny Bling Cover"] = {
70417,
},
["Objetivo a distancia"] = {
70418,
70419,
},
["Crear espíritu tauren"] = {
70420,
},
["Maldición vampírica"] = {
70423,
},
["Reptador de pesadilla"] = {
70427,
},
["Porrazo de sangre"] = {
70432,
},
["Golpe profano"] = {
70437,
},
["Mutated Transformation Raid Whisper"] = {
70438,
},
["Adder Subtraction: Create Enervated Adder Cover"] = {
70441,
},
["Crear víboris enervada"] = {
70442,
},
["Teletransportar jugadores en puesta a cero"] = {
70446,
71284,
},
["Adhesivo de moco volátil"] = {
70447,
},
["Carga de vampiro"] = {
70449,
},
["Lanzamiento de Escarcha"] = {
70452,
},
["Ooze Eruption Linked Aura"] = {
70453,
},
["The New You: Create Cool Shades Cover"] = {
70454,
},
["The New You: Create Hip New Outfit Cover"] = {
70455,
},
["Ooze Eruption Search Periodic"] = {
70457,
},
["Semillas reconfortantes"] = {
70458,
},
["Ooze Eruption Search Effect"] = {
70459,
},
["Aspersores de Llama fría"] = {
70460,
99286,
},
["Trampa de Llama fría"] = {
70461,
},
["Cosmetic - Owlkin Frenzy"] = {
70462,
},
["Salva de lanzas de hielo"] = {
70464,
},
["Rayo de luz de Fuente del Sol"] = {
70466,
},
["Haz de Forjar de Mograine"] = {
70471,
},
["A Bazillion Macaroons?!: Fiery Boulder"] = {
70472,
},
["A Bazillion Macaroons?!: Summon Fiery Boulder Caster"] = {
70473,
},
["Sunwell Light Ray Aura"] = {
70474,
},
["Enjambre de insectos gigante"] = {
70475,
},
["Rituales funerarios"] = {
70476,
},
["Limpiar Quel'Delar"] = {
70477,
70548,
},
["Kaja'Cola"] = {
70478,
70483,
165312,
165334,
201134,
462426,
466393,
466394,
466396,
},
["Liberar espíritu"] = {
70479,
70480,
70481,
70482,
118580,
134229,
191316,
192615,
221859,
221860,
232027,
232073,
232074,
232075,
232076,
232077,
234833,
234834,
234836,
234837,
234838,
234839,
234841,
234842,
234843,
234844,
234845,
234846,
234847,
234849,
234850,
234851,
234852,
234854,
234855,
234856,
234857,
234858,
257922,
257923,
257924,
262189,
392042,
1292788,
},
["Invocar insectos apestados"] = {
70484,
},
["Saltar a emplazamiento aleatorio"] = {
70485,
},
["Kaja'Cola: tirar vacío"] = {
70486,
},
["Sacred Shield Visual"] = {
70491,
},
["Erupción de mocos"] = {
70492,
},
["Cólera de Quel'Delar"] = {
70493,
},
["Cosmetic - Explosion, Shadow"] = {
70494,
74348,
},
["Summon Vile Spirits Effect"] = {
70497,
70499,
},
["Espíritus malvados"] = {
70498,
},
["Summon Vile Spirits Visual Periodic"] = {
70500,
},
["Vile Spirit Move Target Search"] = {
70501,
},
["Vile Spirit Damage Target Search"] = {
70502,
70534,
},
["Aura de Filo de las Sombras"] = {
70504,
},
["Summon Shadow's Edge Bunny"] = {
70508,
},
["Deflagración azul"] = {
70509,
},
["Secuelas heladas"] = {
70518,
70630,
},
["Secuelas heladas 2"] = {
70520,
},
["Mareo de la Luna Negra"] = {
70523,
},
["Llamada de Jaina"] = {
70525,
70527,
70623,
},
["Summon Axe Bunny"] = {
70526,
},
["Master Summon Axe"] = {
70528,
},
["Invocar hacha Filo de las Sombras"] = {
70529,
},
["Protección contra Rayo de mocos volátiles"] = {
70530,
},
["Invocar montura Sangrastil"] = {
70531,
},
["Invocar vanguardia Sangrastil (delantero)"] = {
70532,
},
["Invocar vanguardia Sangrastil (trasero)"] = {
70533,
},
["Alarma de espíritu"] = {
70536,
70545,
70546,
70547,
},
["Elusión de Rejuvenecimiento"] = {
70538,
},
["Mocos regurgitados"] = {
70539,
},
["Prisión helada"] = {
70540,
383075,
383149,
},
["Infestar"] = {
70541,
170139,
170155,
170156,
170193,
170194,
170195,
191639,
277567,
277774,
277779,
277781,
277786,
277791,
277803,
278440,
278444,
278456,
442257,
442259,
443325,
443654,
443655,
443656,
443657,
450528,
1240586,
1308864,
1308865,
1309382,
1309398,
1311050,
1311053,
1312066,
},
["Tajo mutado"] = {
70542,
},
["Huellas floridas"] = {
70544,
},
["Leotardos de tejido de muerte"] = {
70550,
},
["Botas de Escarcha letal"] = {
70551,
},
["Leotardos de tejido de luz"] = {
70552,
},
["Sandalias de Consagración"] = {
70553,
},
["Ataduras de naturaleza desatada"] = {
70554,
},
["Botas Cenarion benditas"] = {
70555,
},
["Leotardos natoespada"] = {
70556,
},
["Escarpines de Muerte inminente"] = {
70557,
},
["Leotardos imbuidos de relámpago"] = {
70558,
},
["Botas de alma terrestre"] = {
70559,
},
["Musleras partehuesos dracónicas"] = {
70560,
},
["Botines de firmeza de roca"] = {
70561,
},
["Quijotes de acero puro"] = {
70562,
},
["Protectores de la vida"] = {
70563,
},
["Quijotes de muerte dolorosa"] = {
70565,
},
["Crujehuesos de hielo infernal"] = {
70566,
},
["Pilares de poder"] = {
70567,
},
["Botas de agitación regia"] = {
70568,
},
["Force Player to Summon Wolf"] = {
70570,
},
["Holy Zone Visual"] = {
70571,
},
["Agarre de agonía"] = {
70572,
133325,
191030,
},
["Corazón de caramelo"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Aturdimiento del Rey Exánime"] = {
70583,
},
["Lanzar evento"] = {
70585,
70587,
},
["Lanzar Quel'Delar"] = {
70586,
70700,
},
["Martillo de rechazo de Rey Exánime"] = {
70590,
},
["Paraje Pesadilla"] = {
70593,
},
["Descarga de escalofrío mortal"] = {
70594,
70599,
},
["Lanzar Venganza de la Luz"] = {
70595,
},
["Bola de Fuego fallida"] = {
70597,
},
["Furia de Sindragosa"] = {
70598,
70608,
171686,
190778,
224399,
},
["Invocar Venganza de la Luz"] = {
70603,
},
["Venganza de la Luz"] = {
70606,
166184,
251079,
251080,
288631,
1251666,
1251667,
1251669,
1251670,
1251671,
1253867,
1253868,
1253869,
1253870,
1253871,
},
["Teletransporte fallido"] = {
70607,
},
["Periodic Event Fail Check"] = {
70610,
},
["Event Fail Check"] = {
70611,
},
["Perrito faldero"] = {
70613,
},
["Área de efecto especial"] = {
70614,
},
["Invisibilidad fallida"] = {
70621,
},
["Gar'dul está al mando"] = {
70622,
},
["Sangrastil está al mando"] = {
70624,
},
["Agitar antorcha"] = {
70631,
424546,
},
["Pulverizador de tripas"] = {
70633,
},
["Llamada de Sylvanas"] = {
70636,
70638,
70639,
70642,
},
["Make Uninteractible"] = {
70637,
},
["Capturing The Unknown: Player's Bind Sight"] = {
70641,
},
["Zap Vegard Bunny"] = {
70643,
},
["Invocar a Vegard"] = {
70644,
},
["Cadenas de sombra"] = {
70645,
118783,
},
["Amor - Crear libro de contabilidad de Quejica"] = {
70646,
},
["Crear juego de coleccionista de talismanes preciosos"] = {
70648,
},
["Capturing The Unknown: Player's Screen Effect"] = {
70649,
},
["Item - Death Knight T10 Tank 2P Bonus"] = {
70650,
},
["Haz de portal de fuego"] = {
70651,
},
["Item - Death Knight T10 Tank 4P Bonus"] = {
70652,
},
["Lich King Zap Player"] = {
70653,
},
["Item - Death Knight T10 Melee 2P Bonus"] = {
70655,
},
["Item - Death Knight T10 Melee 4P Bonus"] = {
70656,
},
["Aventajado"] = {
70657,
},
["Item - Druid T10 Restoration 2P Bonus"] = {
70658,
},
["Aparato de placer gnómico"] = {
70660,
},
["Capturing The Unknown: See Invis Target Bunny 1"] = {
70661,
},
["Cosmetic - Portal, Shadow"] = {
70662,
},
["Item - Druid T10 Restoration 4P Bonus (Rejuvenation)"] = {
70664,
},
["Soul Spawn"] = {
70665,
},
["Alma encarcelada"] = {
70666,
72611,
},
["Frostmourne Spawn Sound"] = {
70667,
},
["Rot Worm Spawn"] = {
70668,
},
["Putrefacción parasitante"] = {
70671,
70710,
},
["Lich King Despawn"] = {
70673,
},
["Poder vampírico"] = {
70674,
70677,
},
["Rot Worm Spawner"] = {
70675,
70676,
},
["Capturing The Unknown: See Invis Target Bunny 2"] = {
70678,
},
["Soul Despawn"] = {
70679,
},
["Capturing The Unknown: See Invis Target Bunny 3"] = {
70680,
},
["Capturing The Unknown: See Invis Target Bunny 4"] = {
70681,
},
["Misil de crisol de almas"] = {
70682,
},
["Haz de portal de Escarcha"] = {
70684,
},
["Haz de portal de las Sombras"] = {
70685,
},
["Capturing The Unknown: Bunny 2 Invis & State Visual"] = {
70686,
},
["Capturing The Unknown: Bunny 3 Invis & State Visual"] = {
70687,
},
["Capturing The Unknown: Bunny 4 Invis & State Visual"] = {
70688,
},
["Soul Despawn Aura"] = {
70689,
},
["Escudo del Rey Exánime"] = {
70692,
},
["Uther Despawn"] = {
70693,
},
["Dominio de Marca de Guerra"] = {
70694,
70697,
},
["Phase - Quest Zone-Specific 14"] = {
70695,
},
["Phase - Quest Zone-Specific 15"] = {
70696,
},
["Voluntad de Quel'Delar"] = {
70698,
},
["Cosmetic Drowned State (Drowned Anim)"] = {
70699,
},
["Expurgar gas"] = {
70701,
},
["Columna de Escarcha"] = {
70702,
70704,
70715,
},
["Estado del mundo de Quel'Delar"] = {
70703,
},
["Estandarte del clan Filo Ardiente"] = {
70705,
162270,
},
["Level Up Effect - Red - Giant"] = {
70706,
},
["Windfury Visual"] = {
70707,
},
["Level Up Effect - Blue - Giant"] = {
70708,
},
["Eliminar paquete de cohetes"] = {
70713,
},
["Armadura ligada al hielo"] = {
70714,
},
["Roca flameante"] = {
70717,
},
["Item - Druid T10 Balance 2P Bonus"] = {
70718,
},
["Esencia de los capturados"] = {
70719,
70720,
73035,
73036,
},
["Augurio de fatalidad"] = {
70721,
},
["Item - Druid T10 Balance 4P Bonus"] = {
70723,
},
["Item - Druid T10 Feral 2P Bonus"] = {
70724,
},
["Item - Druid T10 Feral 4P Bonus"] = {
70726,
},
["Item - Hunter T10 2P Bonus"] = {
70727,
},
["Item - Hunter T10 4P Bonus"] = {
70730,
},
["Escudo 2 de Vegard"] = {
70731,
},
["Ráfaga de gujas"] = {
70732,
},
["Arrojar guja"] = {
70735,
70736,
70741,
70742,
84875,
84876,
135491,
},
["Vegard Summon Ghouls"] = {
70737,
},
["Alarma de geist"] = {
70739,
70740,
},
["AoD Special - Vegard"] = {
70743,
},
["Ráfaga de ácido"] = {
70744,
158807,
158834,
160255,
160256,
},
["Ping Ghoul Summoner"] = {
70745,
},
["Teletransporte a Fuente del Sol"] = {
70746,
},
["Núcleo cuádruple"] = {
70747,
},
["Item - Mage T10 4P Bonus"] = {
70748,
},
["Item - Mage T10 2P Bonus"] = {
70752,
},
["Item - Paladin T10 Holy 2P Bonus"] = {
70755,
},
["Item - Paladin T10 Holy 4P Bonus"] = {
70756,
},
["Santimonia"] = {
70757,
},
["Item - Paladin T10 Protection 2P Bonus"] = {
70758,
},
["Liberación"] = {
70760,
175051,
193017,
196633,
203219,
257322,
323953,
323993,
388558,
399291,
441163,
441164,
441165,
441166,
461287,
461471,
1242230,
1256761,
},
["Item - Paladin T10 Protection 4P Bonus"] = {
70761,
},
["Item - Paladin T10 Retribution 4P Bonus"] = {
70762,
},
["Dream Portal Visual"] = {
70763,
71304,
},
["Traje de ciudadano"] = {
70764,
71084,
71315,
71368,
73104,
73809,
73810,
73811,
73812,
73813,
73814,
73815,
73922,
73924,
73927,
73929,
73931,
73933,
73935,
73937,
73939,
73941,
},
["Item - Paladin T10 Retribution 2P Bonus"] = {
70765,
},
["Estado onírico"] = {
70766,
408471,
424248,
450346,
},
["Sudario de lo Oculto"] = {
70768,
},
["¡Tormenta divina!"] = {
70769,
},
["Item - Priest T10 Healer 2P Bonus"] = {
70770,
},
["Tarjeta preciosa"] = {
70771,
70774,
70777,
70779,
},
["Sanación bendita"] = {
70772,
},
["Teletransporte a Martillo de la Luz"] = {
70781,
236243,
},
["Toque de necrófago"] = {
70782,
},
["Ping Light's Vengeance"] = {
70784,
},
["Holy Bomb Visual"] = {
70785,
},
["Deflagración de bomba Sagrada"] = {
70786,
},
["Aura Sagrada"] = {
70788,
},
["Zap Ghouls Aura"] = {
70789,
},
["Arrasar necrófagos"] = {
70790,
},
["Holy Aura Timer"] = {
70791,
},
["Matar a Vegard"] = {
70792,
},
["Force Reaction 0 to Friendly, Force Reaction"] = {
70793,
},
["Efecto de Trampa congelante"] = {
70794,
},
["Invocar a exploradora oscura"] = {
70795,
},
["Dije de Belysra"] = {
70797,
},
["Item - Priest T10 Healer 4P Bonus"] = {
70798,
},
["Item - Priest T10 Shadow 2P Bonus"] = {
70800,
},
["Item - Priest T10 Shadow 4P Bonus"] = {
70801,
},
["Item - Rogue T10 4P Bonus"] = {
70803,
},
["Item - Rogue T10 2P Bonus"] = {
70805,
},
["Corrientes rápidas"] = {
70806,
298311,
298341,
304910,
},
["Item - Shaman T10 Restoration 2P Bonus"] = {
70807,
},
["Item - Shaman T10 Restoration 4P Bonus"] = {
70808,
},
["Sanación encadenada"] = {
70809,
},
["Item - Shaman T10 Elemental 2P Bonus"] = {
70811,
},
["Protección contra Hinchazón gaseosa"] = {
70812,
},
["Desmembrar"] = {
70813,
310689,
396348,
1306911,
},
["Item - Shaman T10 Elemental 4P Bonus"] = {
70817,
},
["Muerte de Vegard"] = {
70822,
},
["Ira elemental"] = {
70829,
400473,
},
["Item - Shaman T10 Enhancement 2P Bonus"] = {
70830,
},
["Poder vorágine"] = {
70831,
},
["Item - Shaman T10 Enhancement 4P Bonus"] = {
70832,
},
["Benefactora exploradora oscura"] = {
70833,
},
["Item - Warlock T10 2P Bonus"] = {
70839,
},
["Mentes enrevesadas"] = {
70840,
},
["Item - Warlock T10 4P Bonus"] = {
70841,
},
["Barrera de maná"] = {
70842,
87299,
104221,
190472,
},
["Item - Warrior T10 Protection 2P Bonus"] = {
70843,
},
["Item - Warrior T10 Protection 4P Bonus"] = {
70844,
},
["Item - Warrior T10 Melee 4P Bonus"] = {
70847,
},
["Misil de Quel'Delar"] = {
70848,
},
["¡Carga extra!"] = {
70849,
},
["Item - Warrior T10 Melee 2P Bonus"] = {
70854,
},
["Bebedor de sangre"] = {
70855,
206931,
214976,
291338,
314980,
458687,
},
["Teletransporte al Oratorio de los Malditos"] = {
70856,
},
["Teletransporte a Muralla de las Calaveras"] = {
70857,
},
["Teletransporte al Alto del Libramorte"] = {
70858,
},
["Teletransporte a la Aguja Superior"] = {
70859,
},
["Teletransporte al Trono Helado"] = {
70860,
202645,
205923,
236244,
},
["Teletransporte a la Guarida de Sindragosa"] = {
70861,
},
["Invocar esqueleto de Vegard"] = {
70862,
},
["Venganza de Vegard"] = {
70864,
},
["Esencia de la Reina de Sangre"] = {
70867,
70871,
70872,
70879,
70949,
70950,
433925,
},
["Vigor esmeralda"] = {
70873,
},
["Silbato de Garrasangre"] = {
70874,
},
["Aura de prole Garrasangre"] = {
70875,
},
["Nube onírica"] = {
70876,
},
["Sed de sangre frenética"] = {
70877,
72151,
72649,
202792,
205175,
434075,
},
["Face Ooze Spray Stalker"] = {
70881,
},
["Slime Spray Summon Trigger"] = {
70882,
},
["Invocar pulverizador de babas"] = {
70883,
},
["Escuela de mascotas"] = {
70884,
},
["Disparo de gancho"] = {
70885,
87937,
195155,
256597,
},
["Sed de Vegard"] = {
70886,
},
["Force Player to Cast Chain"] = {
70887,
},
["Cadenas de disparo de gancho"] = {
70888,
},
["Invocar compañero trol"] = {
70892,
},
["Invocar Venganza de la Luz II"] = {
70894,
},
["Potenciación oscura"] = {
70896,
70901,
93747,
185448,
209323,
209329,
211947,
227731,
251321,
252596,
272279,
427151,
427152,
},
["Martirio oscuro"] = {
70897,
70903,
71236,
},
["Invocar raptor nombrado"] = {
70898,
},
["Named Raptor Guardian Aura"] = {
70899,
},
["Summon Named Raptor Aura"] = {
70902,
},
["Explosión de escalofrío mortal"] = {
70905,
70906,
357652,
357653,
},
["Duro aterrizaje"] = {
70910,
122457,
156537,
198150,
199242,
231977,
275777,
371315,
},
["Peste desatada"] = {
70911,
},
["Invocar temporizador: Silenciador"] = {
70912,
},
["Invocar temporizador: Esqueleto llameante"] = {
70913,
},
["Invocar temporizador: Zombi virulento"] = {
70914,
},
["Invocar temporizador: Abominación glotona"] = {
70915,
},
["Invocar temporizador: Archimago resucitado"] = {
70916,
},
["Unbound Plague Search Periodic"] = {
70917,
},
["Lanzar cuerda a raptor"] = {
70918,
},
["Apretar cuerda de raptor"] = {
70919,
},
["Unbound Plague Search Effect"] = {
70920,
},
["Invocar abominación glotona"] = {
70921,
70922,
},
["Frenesí incontrolable"] = {
70923,
70924,
202804,
},
["Montar sobre raptor nombrado"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Cuerda de raptor"] = {
70927,
},
["Blood Queen Lana'thel - Mind Control Me"] = {
70931,
},
["Invocar esqueleto llameante"] = {
70932,
70933,
},
["Invocación de sangre"] = {
70934,
70952,
70981,
70982,
70983,
71582,
71596,
455576,
},
["Invocar silenciador"] = {
70935,
70936,
},
["Despejar todas las dolencias de estado"] = {
70939,
88067,
92594,
105560,
118444,
130421,
132215,
132245,
},
["Raptor Turn-in Credit"] = {
70941,
},
["Hombre de ráfaga de lava"] = {
70942,
},
["Raptor Lasso Credit"] = {
70943,
},
["Forcecast Raptor Summon Aura"] = {
70944,
},
["Mordedura vampírica"] = {
70946,
71726,
71837,
202805,
258825,
367375,
474237,
},
["Cosmetic - Flies (Chest)"] = {
70951,
},
["Dolencia de peste"] = {
70953,
},
["Cosmetic - Flies (Head)"] = {
70954,
},
["Protección contra rebote de Peste desatada"] = {
70955,
},
["Cosmetic - Flies (Chest & Head)"] = {
70956,
},
["Mahka"] = {
70957,
},
["Invocar fanático reanimado"] = {
70958,
},
["Salpicaduras de sangre al masticar"] = {
70959,
},
["Aluvión de huesos"] = {
70960,
91419,
91420,
},
["Huesos destrozados"] = {
70961,
70963,
},
["Invocar partidario reanimado"] = {
70962,
},
["Knockback 50 No Log"] = {
70966,
},
["Invocar Venganza de la Luz III"] = {
70967,
},
["Love Scene Trigger 01"] = {
70968,
},
["Percutir escudo"] = {
70970,
},
["Force Player to Summon Mahka"] = {
70976,
},
["Invocar a Mankrik"] = {
70977,
96590,
262622,
},
["Force Player to Summon Mankrik"] = {
70978,
},
["Embozo de pena"] = {
70985,
70986,
203033,
203035,
203057,
1256683,
},
["Transformación de Kalecgos"] = {
70993,
98612,
382168,
382169,
382172,
382175,
1238361,
},
["Presencia de los Caído Oscuro"] = {
70994,
70995,
71952,
},
["Sample Quest Credit"] = {
71002,
},
["Toque de Vegard"] = {
71003,
71040,
},
["Crear vaporizador de perfume"] = {
71004,
},
["Crear vaporizador de colonia"] = {
71005,
},
["Crear muestra de chocolate"] = {
71006,
},
["Aguijonero"] = {
71007,
313608,
},
["Invocar rastreador Tal'doren"] = {
71008,
},
["Forcecast Summon Tal'doren Tracker"] = {
71011,
},
["Love Scene Start Trigger"] = {
71016,
},
["Force Player to Start Love Scene"] = {
71017,
},
["Retreat Trackers"] = {
71018,
},
["Languidecer"] = {
71023,
142989,
143919,
207689,
254360,
254361,
259921,
259928,
1269304,
},
["Rama de talento Rango 1"] = {
71026,
},
["Rama de talento Rango 2"] = {
71027,
},
["Rama de talento Rango 3"] = {
71028,
},
["Explosión glacial"] = {
71029,
216296,
216304,
368640,
369017,
369018,
424120,
},
["Invocar zombi virulento"] = {
71031,
71032,
},
["Calma del novicio"] = {
71033,
},
["Troll Introduction Tracking Quest"] = {
71035,
},
["Invocar a Tobias"] = {
71036,
72470,
},
["Zuni Lvl 1 Trigger"] = {
71037,
},
["Marcador de tanque"] = {
71038,
71039,
},
["Desertor de mazmorras"] = {
71041,
144075,
},
["Forcecast Summon Tobias"] = {
71042,
72471,
},
["Invocar enjambrista silítido"] = {
71059,
},
["Cuerno de Tal'doren"] = {
71061,
},
["Force Player to Summon Silithid Swarmer"] = {
71062,
},
["Force Player to Summon Silithid Grub"] = {
71063,
},
["Tiki Target Visual 1"] = {
71064,
},
["Tiki Target Visual 2"] = {
71065,
},
["Tiki Target Visual 3"] = {
71066,
},
["Saronita reforjada"] = {
71067,
},
["Ejecutar GCD reducido"] = {
71069,
},
["Invocation of Blood (V) Missile"] = {
71070,
},
["Embate GDC reducido"] = {
71072,
},
["Invocation of Blood (V) Move"] = {
71075,
},
["Invocar archimago resucitado"] = {
71076,
71078,
},
["Machaque de cola"] = {
71077,
},
["Invocation of Blood (K) Move"] = {
71079,
},
["Invocation of Blood (K) Missile"] = {
71080,
},
["Invocation of Blood (T) Missile"] = {
71081,
},
["Invocation of Blood (T) Move"] = {
71082,
},
["Vacío de maná"] = {
71085,
71086,
71179,
105034,
105505,
105530,
105534,
105536,
108222,
108223,
108224,
388863,
388866,
388868,
},
["Rosa preciosa"] = {
71087,
275539,
},
["Pus burbujeante"] = {
71089,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 2"] = {
71091,
},
["Cerveza apenas más grande de Ezra Grimm"] = {
71092,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 01"] = {
71093,
},
["It's A Town-In-A-Box: Dalaran ForgeArms SmokeFX"] = {
71094,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 02"] = {
71095,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 03"] = {
71096,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 04"] = {
71097,
},
["Spray organizador"] = {
71103,
},
["Despertar zombis apestados"] = {
71159,
},
["Hedor de peste"] = {
71160,
71805,
},
["Iluminación divina"] = {
71166,
269243,
},
["Ansia insaciable"] = {
71168,
},
["Destino de las Sombras"] = {
71169,
},
["Fuegos artificiales teledirigidos"] = {
71170,
},
["Modelo de La Fuente del Sol"] = {
71171,
},
["Make me a Tankard"] = {
71185,
},
["Experimentado"] = {
71188,
163079,
},
["Ira de Caminasueños"] = {
71189,
},
["Veterano"] = {
71193,
84655,
163080,
},
["Élite"] = {
71195,
396395,
},
["Resbalón onírico"] = {
71196,
},
["Pozo Tal'doren"] = {
71200,
},
["Experiencia de batalla"] = {
71201,
},
["Toque de insignificancia"] = {
71204,
},
["Aparición de cofre"] = {
71207,
},
["Sabotaje"] = {
71225,
107093,
107094,
107119,
107268,
107291,
113645,
142565,
158148,
184565,
194808,
194809,
282358,
283320,
283376,
284061,
286402,
288860,
288864,
431845,
439981,
440060,
440061,
440062,
440064,
440066,
440067,
440068,
459007,
459008,
459010,
459011,
1263624,
},
["Cabeza de quesito"] = {
71230,
},
["Mograine Forge Gossip"] = {
71231,
},
["Determinación del partidario"] = {
71234,
},
["Determinación del fanático"] = {
71235,
},
["Maldición de sopor"] = {
71237,
},
["Montar sobre lanzagujas"] = {
71238,
},
["Recuerdos ancestrales"] = {
71239,
},
["Muerte de objetivo tiki"] = {
71240,
},
["Summon Zuni (Lvl 1)"] = {
71241,
91404,
},
["Presencia del Señor de la Guerra"] = {
71244,
},
["Suprimir susurros"] = {
71248,
},
["Bomba de gas asfixiante"] = {
71255,
},
["Golpe barbárico"] = {
71257,
},
["Activador periódico de bomba de gas asfixiante"] = {
71259,
},
["Sombras enjambradoras"] = {
71264,
71265,
71266,
71267,
71268,
71277,
71861,
72985,
182801,
238501,
},
["Escalofrío ártico"] = {
71270,
71271,
},
["Invocar bomba de gas asfixiante (Dest)"] = {
71273,
},
["Orbe congelado"] = {
71274,
71285,
71286,
72067,
72068,
72081,
72082,
72091,
72092,
72093,
72094,
82736,
84714,
84721,
92267,
92269,
92270,
92302,
92303,
95883,
99250,
136564,
165443,
165501,
195643,
198149,
250440,
250441,
289308,
327137,
361372,
362625,
397645,
397646,
397709,
397710,
397711,
397712,
1313402,
1313448,
1322163,
1322164,
},
["Invocar bomba de gas asfixiante (Este)"] = {
71275,
},
["Invocar bomba de gas asfixiante (Oeste)"] = {
71276,
},
["Gas asfixiante"] = {
71278,
139469,
139470,
139477,
279195,
279196,
279197,
302139,
325526,
368858,
368859,
369762,
369763,
},
["Explosión de gas asfixiante"] = {
71279,
},
["Activador de explosión periódica de bomba de gas asfixiante"] = {
71280,
},
["Slave Trigger Closest"] = {
71281,
},
["Forcecaster Slave Trigger"] = {
71291,
},
["Invocar portal onírico"] = {
71301,
71305,
72220,
72223,
72224,
72225,
},
["Despertar Ymirjar caído"] = {
71302,
},
["Invocar Ymirjar"] = {
71303,
},
["Vientos retorcidos"] = {
71306,
},
["Krick Kill Credit"] = {
71308,
},
["Tirar del Filo de las Sombras"] = {
71310,
},
["Invisibilidad de Caladis Lanza Reluciente"] = {
71311,
},
["Myralion Sunblaze Invisibility"] = {
71312,
},
["See Caladis Brightspear Invis"] = {
71313,
},
["See Myralion Sunblaze Invis"] = {
71314,
},
["Tiempo de descanso de mazmorra"] = {
71328,
},
["Cosmetic - Blacksmith Smoke (World)"] = {
71333,
},
["Aparición de semilla de azotador"] = {
71334,
},
["Pacto de los Caído Oscuro"] = {
71336,
71340,
71341,
71390,
},
["Choque de conmoción"] = {
71337,
1243018,
1243063,
},
["Rompecorazones X-45"] = {
71342,
},
["Capturar semilla de azotador"] = {
71349,
},
["Iniciar misión de las Cámaras de Reflexión"] = {
71351,
71542,
},
["Escaping Arthas Kill Credit"] = {
71352,
},
["Efecto de Capturar semilla de azotador"] = {
71353,
},
["Bonus de experiencia de reliquia +5%"] = {
71354,
},
["Trading Up: Wild Clucker Egg Visual"] = {
71355,
},
["Ordenar cría"] = {
71357,
},
["Invocar pétalos de sangre jóvenes"] = {
71358,
},
["Haz de canal invisible"] = {
71359,
74345,
76883,
156095,
},
["Un'Goro Lasher Death Effect"] = {
71360,
},
["Lasher Pack Death Effect"] = {
71364,
},
["Congelar guardas"] = {
71365,
},
["Nadando en alquitrán"] = {
71366,
},
["Lakkari Tar Pit Slow Swim Trigger Aura"] = {
71374,
},
["Gaseous Blight Spigot Visual"] = {
71379,
},
["Mograine Axe Timer Aura"] = {
71385,
},
["Estoque de los patriotas gilneanos"] = {
71388,
},
["Desarmar a Mograine"] = {
71389,
},
["Lich King Whisper Event"] = {
71391,
},
["LK Whisper Suppression Aura"] = {
71392,
},
["Ira de los Caídos"] = {
71396,
216272,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Velocidad de acompañante 6->10"] = {
71398,
},
["Velocidad de acompañante 6->13"] = {
71399,
},
["Ira helada"] = {
71401,
71541,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Defectos fatales"] = {
71403,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Lanza de las Sombras"] = {
71405,
89555,
89556,
139465,
341890,
1279666,
1279667,
},
["Condensador de inquina"] = {
71406,
71545,
348249,
},
["A-Me Select and Run To Nearest Gorilla"] = {
71407,
},
["Cosmetic - Conjure Item Visual State"] = {
71408,
},
["Cosmetic - Deterence Visual State"] = {
71409,
},
["Cosmetic - Steam Tank Idle Sound"] = {
71411,
},
["Invocar moco verde"] = {
71412,
71413,
},
["Invocar moco naranja"] = {
71414,
71415,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Trigger"] = {
71416,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Effect"] = {
71417,
},
["Velocidad de acompañante 6->6"] = {
71418,
},
["Cosmetic - Fel Reaver Idle Sound"] = {
71419,
},
["Abrir coco"] = {
71421,
},
["The Biggest Egg Ever: Summon The Biggest Egg Ever Visual Bunny"] = {
71422,
},
["The Biggest Egg Ever: Mechachicken Overload"] = {
71423,
},
["Slime Puddle Trigger"] = {
71424,
},
["Slime Puddle Summon Trigger 1"] = {
71425,
},
["Haz energizado"] = {
71431,
},
["Mota de inquina"] = {
71432,
348251,
},
["Inquina manifiesta"] = {
71433,
71434,
348252,
},
["+10 en pesca"] = {
71435,
95243,
128586,
174472,
},
["Teletransporte a: Bahía del Botín"] = {
71436,
},
["Level Up Effect - Red - Big"] = {
71437,
},
["Unstable Ooze Explosion Suicide Trigger"] = {
71441,
},
["Invocar a Perico"] = {
71442,
},
["Descarga de sangre crepuscular"] = {
71445,
71446,
71471,
71818,
341878,
},
["Salpicadura de descarga de sangre"] = {
71447,
341877,
},
["Force Player to Summon Druid Trainer"] = {
71448,
},
["Invocar instructor de druidas"] = {
71449,
},
["Uniforme del servicio de paquetería La Corona"] = {
71450,
},
["Damsel Finder Pulse Spell"] = {
71452,
},
["Saving Damsels: Quest Accept"] = {
71453,
},
["Forcecast Class Credit Aura"] = {
71454,
79137,
},
["¡Sal corriendo!"] = {
71455,
},
["Damsel Vision - See Invis 1"] = {
71456,
},
["Damsel Invisibility - Quest Invis 1"] = {
71457,
},
["Invocar a Maximillian 1"] = {
71458,
},
["Químicos La Corona, S.L. de contrabando"] = {
71459,
},
["Killing Dragons: Quest Accept"] = {
71460,
},
["Praying to the Spirits: Quest Accept"] = {
71461,
},
["Eliminar lanza"] = {
71462,
},
["Escudo de éter"] = {
71463,
316869,
},
["Oleada divina"] = {
71464,
71465,
},
["Ráfaga de éter"] = {
71468,
},
["Aura de buscador de damiselas"] = {
71470,
},
["Summon View Vehicle"] = {
71472,
},
["Fuerza de los taunka"] = {
71484,
71561,
},
["Agilidad de los vrykuls"] = {
71485,
71556,
},
["Poder de los taunka"] = {
71486,
71558,
449281,
},
["Puntería de los enanos férreos"] = {
71491,
71559,
},
["Velocidad de los vrykuls"] = {
71492,
71560,
449278,
},
["Invocar a Tara y Doreen"] = {
71493,
},
["Explosión vengativa"] = {
71494,
71544,
131034,
258441,
258442,
},
["Force Player to Summon Explosion View"] = {
71496,
},
["Teleport and Remove Aura"] = {
71497,
},
["See Maximillian - See Quest Invis 2"] = {
71498,
},
["Maximillian Invisiblity - Quest Invis 2"] = {
71499,
},
["Un'Goro Maximillian Guardian Aura"] = {
71502,
},
["Aura de Reflejo exacto"] = {
71505,
76757,
79483,
84259,
84286,
85912,
86270,
86784,
87671,
88630,
90746,
91428,
91712,
93996,
97283,
97579,
97651,
98067,
98581,
100856,
111232,
147365,
179401,
179402,
179403,
207669,
},
["Summon Doppleganger"] = {
71506,
},
["Altamente perfumado"] = {
71507,
},
["Recién analizado"] = {
71508,
},
["Soldado de la Batalla por la Ciudad de Gilneas"] = {
71511,
72069,
309714,
},
["Force Player to Cast Mirror Image"] = {
71513,
74317,
88631,
100857,
},
["Unholy Infusion Credit"] = {
71518,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Pulso muy perfumado"] = {
71520,
},
["Suministros de Químicos La Corona, S.L."] = {
71522,
71539,
},
["Finding Sylvanas Credit"] = {
71536,
},
["Finding Jaina Credit"] = {
71538,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Abofetear a Ringo"] = {
71543,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Precisión mortal"] = {
71563,
71564,
381542,
},
["Recuperado"] = {
71566,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgencia"] = {
71568,
114071,
431045,
},
["Entereza aumentada"] = {
71569,
},
["Poder cultivado"] = {
71570,
71572,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Icecrown - Reputation Ring - Caster Path - Clear Others"] = {
71583,
},
["Revitalizado"] = {
71584,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Mochila de lanzapestes"] = {
71589,
71856,
71869,
89285,
89286,
250088,
},
["Cosmetic - Explosion (Chemical Wagon)"] = {
71599,
},
["Poder en oleada"] = {
71600,
71643,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Fuerza mutada"] = {
71603,
71604,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Liberación de Luz"] = {
71607,
71646,
425518,
431562,
433674,
433732,
},
["The Biggest Egg Ever: Egg Fountain"] = {
71608,
},
["Ecos de Luz"] = {
71610,
71641,
238035,
238037,
238041,
238311,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Invocar visión de Charlga"] = {
71612,
},
["Gas lacrimógeno"] = {
71615,
71617,
71618,
257363,
257371,
257398,
268022,
271269,
271270,
463554,
463939,
472041,
1213476,
1217282,
1217283,
},
["Nightmare Scar Criteria Done"] = {
71619,
},
["Cancelar gas lacrimógeno"] = {
71620,
},
["Crear brebaje"] = {
71621,
71704,
220522,
},
["Tajo delirante"] = {
71623,
72261,
72264,
},
["Damsel by the Shore Kill Credit"] = {
71629,
},
["Destruir pertenencias de elfo de sangre"] = {
71632,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Égida de Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Mecatiburón Vapor-X"] = {
71648,
71661,
},
["Damsel in the Cliffs Kill Credit"] = {
71649,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Melee Path - Clear Others"] = {
71651,
},
["Icecrown - Reputation Ring - Tank Path - Clear Others"] = {
71652,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path - Clear Others"] = {
71654,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Habló con Mankrik"] = {
71656,
},
["Descarga mortífera de huevos"] = {
71657,
},
["Descarga de huevos explosivos"] = {
71658,
},
["Alucinante rayo láser"] = {
71659,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam Controller"] = {
71662,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Visual Aura"] = {
71663,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Above Water Controller"] = {
71664,
},
["Asfixia"] = {
71665,
1303257,
},
["Matar a Perico"] = {
71682,
},
["Damsel of the North Kill Credit"] = {
71683,
},
["Buscafósiles 3000"] = {
71684,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Effect"] = {
71685,
},
["Generic Quest Invisibility 1 Cancel (SELF)"] = {
71689,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Master"] = {
71690,
},
["Pescador"] = {
71692,
},
["Limpiar mutación"] = {
71693,
},
["Limpiar mutación susurro de banda"] = {
71694,
},
["Nightmare Mass Kill Tracker"] = {
71695,
},
["Nightmare Mass Killed Aura"] = {
71696,
},
["Desenterrar hueso de dinosaurio enorme"] = {
71697,
},
["Nightmare Mass Aura Cancel"] = {
71701,
},
["Invocar halcón de guerra"] = {
71705,
},
["Visual bola de llamas"] = {
71706,
},
["Centella potenciada"] = {
71708,
245364,
245392,
245415,
245416,
245417,
246037,
246051,
246052,
246053,
246054,
246055,
246056,
},
["Bola de llamas periódica"] = {
71709,
},
["Invocar a Maximillian 2"] = {
71710,
},
["Invocar abominación de Gray"] = {
71711,
},
["Invocar a Quejica"] = {
71712,
71744,
71751,
71762,
71763,
71765,
},
["Buscando en el banco"] = {
71713,
71759,
},
["Bola de llamas"] = {
71714,
},
["Cohete de Quejica"] = {
71715,
},
["Pulso de hechizo de furia de vapor"] = {
71716,
},
["Aura de buscador de furias de vapor"] = {
71717,
},
["Crear llama"] = {
71718,
},
["Invocar bola de llamas"] = {
71719,
72041,
},
["Steam Fury Prayer Kill Credit"] = {
71720,
},
["Maestro de enraizar"] = {
71722,
},
["Tauren Prisoner Trigger"] = {
71724,
},
["Nube de peste renegada"] = {
71732,
},
["Has buscado en el banco"] = {
71734,
},
["A Goblin In Shark's Clothing: Don't Jump"] = {
71735,
},
["Has buscado en la casa de subastas"] = {
71739,
},
["Has buscado en la peluquería"] = {
71742,
},
["Buscando en la casa de subastas"] = {
71745,
71760,
},
["A Goblin In Shark's Clothing: Leaving Dire Strait Warning"] = {
71749,
},
["¡Ciego!"] = {
71750,
},
["Buscando en la peluquería"] = {
71752,
71758,
},
["Voluntad destrozada"] = {
71753,
71754,
225003,
},
["Bomba artesana"] = {
71755,
},
["Proc de bola de llamas"] = {
71756,
},
["Enfermo"] = {
71764,
101864,
215406,
386720,
},
["Phase Shift 1: Echo Isles"] = {
71768,
},
["Protección de tanque del hechizo de mocos"] = {
71770,
},
["Un'Goro Pit Bunny - Instakill Dinosaur"] = {
71771,
},
["Remolino de descarga de sangre"] = {
71772,
71899,
},
["Lanzar carne"] = {
71775,
143825,
145860,
213137,
245489,
320589,
325469,
326745,
334747,
336158,
338653,
338939,
1273082,
1273083,
1291387,
},
["Invisibilidad de Quejica Misilóxido"] = {
71776,
},
["See Snivel Rustrocket Invis"] = {
71777,
},
["Martillo de traición"] = {
71784,
},
["Teletransporte de coloso volantón"] = {
71790,
},
["Deflagración de veneno"] = {
71791,
97516,
166066,
},
["Gorishi Fledgling Colossus Transform"] = {
71794,
},
["Gorishi Fledgling Colossus Kill Credit"] = {
71795,
},
["Lanzamiento de escudo de Maximillian"] = {
71798,
71799,
71800,
72916,
72917,
},
["Vashj'elan Siren: Water Cosmetic"] = {
71802,
},
["Chispas relumbrantes"] = {
71806,
71807,
341957,
341958,
},
["Grifo de baba"] = {
71808,
},
["Vermis de escarcha de Gladiador colérico"] = {
71810,
},
["Strange Tentacle: Constrict Ride Vehicle"] = {
71813,
},
["Strange Tentacle: Constrict Cover"] = {
71814,
},
["Lanza de las Sombras potenciada"] = {
71815,
},
["Phase Transition Cosmetic Beam Orange"] = {
71823,
},
["Phase Transition Cosmetic Beam Green"] = {
71825,
},
["Image of Nozdormu Transform (DO NOT TRANSLATE)"] = {
71832,
},
["Illusory Diemetradon Aura 2"] = {
71833,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Desperdicio tóxico"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Ataque de mataalimañas"] = {
71847,
},
["Mataalimañas"] = {
71849,
},
["Aumentar poder con hechizos"] = {
71851,
71852,
71853,
71860,
},
["Crecimiento de desperdicio tóxico"] = {
71854,
},
["Bilgewater Cartel Represent: Force Cast"] = {
71855,
},
["Estandarte del Cártel Pantoque"] = {
71857,
1218159,
},
["Poder de ataque 150"] = {
71858,
},
["Teletransporte a Corona de Hielo deshabilitado"] = {
71862,
71863,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Devorar de desperdicio tóxico"] = {
71874,
},
["Toque necrótico"] = {
71875,
71877,
71879,
309566,
309567,
315088,
322879,
360261,
},
["Item - Icecrown 25 Normal Slow Melee Weapon Proc"] = {
71876,
},
["Item - Icecrown 25 Heroic Slow Melee Weapon Proc"] = {
71878,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Tragar pociones"] = {
71893,
},
["Plague Barrel Transform Visual"] = {
71895,
},
["Ofrenda funeraria"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Pesadilla de caos"] = {
71904,
73422,
355829,
356043,
356046,
357349,
359396,
359435,
359436,
359437,
},
["Trozo de alma"] = {
71905,
82224,
96962,
97131,
137641,
137643,
137645,
137670,
184178,
190257,
203795,
204062,
204255,
204256,
216195,
219712,
219724,
219739,
219741,
264944,
265024,
296967,
296981,
297017,
328957,
345802,
345803,
356042,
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
["Strange Tentacle: Base Effect"] = {
71910,
},
["Poni flotador irresistible"] = {
71914,
},
["Invocar leñador de El Alto del Honor"] = {
71915,
},
["Irresistible Pool Pony: Naga Hatchling Proximity Control - Master"] = {
71917,
},
["Irresistible Pool Pony: Summon Naga Hatchling 02"] = {
71918,
},
["Irresistible Pool Pony: Summon Naga Hatchling 01"] = {
71919,
},
["Salto feral"] = {
71921,
82828,
100872,
236448,
},
["Habló con Mankrik cancelado"] = {
71922,
},
["Nube pesadilla"] = {
71939,
71970,
},
["Pesadillas retorcidas"] = {
71940,
71941,
},
["Vórtice de choque"] = {
71944,
71945,
72037,
72633,
},
["Pesadillas"] = {
71946,
122770,
122775,
122777,
191641,
191642,
193069,
200177,
205661,
205662,
209709,
209905,
214712,
221791,
224502,
311124,
311772,
331902,
331903,
},
["Marca de gas visual (morada)"] = {
71947,
},
["Copiar daño"] = {
71948,
87230,
125458,
130211,
179505,
180331,
180563,
},
["Frenzied Bloodthirst Visual"] = {
71949,
},
["Aura de radiancia"] = {
71953,
288541,
288543,
},
["Campeón Sagrado"] = {
71954,
},
["Ataques centrados"] = {
71955,
},
["Lluvias reponedoras"] = {
71956,
},
["Raspar alquitrán pegajoso"] = {
71969,
71978,
},
["Proc de golpeándote"] = {
71971,
},
["Efecto de golpeándote"] = {
71972,
},
["Flema de serpiente"] = {
71973,
142772,
},
["Guardián serpiente"] = {
71974,
142770,
210856,
247568,
247570,
258215,
344727,
344729,
},
["Invocar portal pesadilla"] = {
71977,
71987,
72480,
72481,
72482,
72483,
},
["Visual de portal pesadilla (pre-efecto)"] = {
71986,
},
["Emanaciones inmundas"] = {
71988,
},
["Un'Goro Pit Bunny Aura"] = {
71989,
},
["Afinidad sombría"] = {
71990,
},
["Un'Goro Pit Bunny - Quest Credit"] = {
71991,
},
["Force Player to Summon Lumberjack"] = {
71992,
},
["Marra congelada"] = {
71993,
72122,
},
["Visual de portal pesadilla"] = {
71994,
76714,
},
["Invocar manifestación"] = {
71996,
72056,
73295,
},
["Force Player Add Summons"] = {
71997,
},
["Ruins of Vashj'elan: See Ace Quest Invis 1"] = {
71999,
},
["Player Fortress"] = {
72000,
},
["Surrender Or Else!: Quest Accept"] = {
72001,
},
["Efecto de cañón de Piedra Ígnea"] = {
72009,
},
["Cañón de Piedra Ígnea"] = {
72013,
},
["Tormenta de nieve"] = {
72034,
148540,
148544,
162309,
198483,
211712,
278541,
341821,
372452,
373198,
381522,
381706,
385914,
},
["Surrender Or Else!: Kill Credit"] = {
72035,
},
["Visual de tormenta de nieve"] = {
72036,
},
["Vórtice de choque potenciado"] = {
72038,
72039,
},
["Crear llama potenciada"] = {
72040,
},
["Invocar túmulo de barro sospechoso"] = {
72042,
},
["Inundación de Sombras"] = {
72044,
},
["Torrente congelado"] = {
72045,
},
["Summon Channel Bunny"] = {
72046,
},
["Bomba cinética"] = {
72052,
72053,
72080,
},
["Visual de bomba cinética"] = {
72054,
},
["Escudo de absorción"] = {
72055,
},
["Surrender Or Else!: Summon Ace"] = {
72058,
},
["Inestable"] = {
72059,
130977,
133096,
145951,
155826,
162276,
171937,
172383,
236496,
244638,
264869,
375509,
474006,
1256785,
1256786,
1290225,
},
["Sudario de protección"] = {
72065,
},
["Sudario de amparo de hechizos"] = {
72066,
},
["Colocar fetiche territorial"] = {
72070,
},
["Fetiche territorial"] = {
72072,
},
["Surrender Or Else!: Summon Naga Hatchlings"] = {
72073,
},
["Surrender Or Else!: Faceless of the Deep - Beam Effect"] = {
72076,
},
["Surrender Or Else!: Goblin Banner Aura"] = {
72077,
},
["BFGC Cleanup"] = {
72078,
},
["Salud periódica de orbe congelado"] = {
72079,
},
["Agro aleatorio"] = {
72084,
83878,
},
["Surrender Or Else!: Despawn Summons"] = {
72085,
},
["Surrender Or Else!: Summons Master"] = {
72086,
},
["Rechazar con Bomba cinética"] = {
72087,
},
["Tierra helada"] = {
72090,
335960,
336389,
345631,
},
["Blood Orb Cast Visual"] = {
72099,
},
["Blood Orb State Visual"] = {
72100,
},
["Genn contra Sylvanas"] = {
72107,
},
["Escudo de alma en pena"] = {
72112,
},
["Lamento de la Reina Alma en Pena"] = {
72113,
},
["Liam Sylvanas Dummy"] = {
72115,
},
["Disparar a Liam"] = {
72116,
},
["Un'Goro Pylon Beam Effect - West"] = {
72117,
},
["Surrender Or Else!: Faceless of the Deep - Freeze Anim"] = {
72126,
},
["Un'Goro: Titan Vision (See Invis 03)"] = {
72127,
},
["Un'Goro: Titan Vision (See Invis 03) (5 sec duration)"] = {
72128,
},
["Un'Goro: Titan Invisibility (Invis 03)"] = {
72129,
},
["Spirit Activate Visual"] = {
72130,
},
["Eliminar sangre potenciada"] = {
72131,
},
["Dolor y sufrimiento"] = {
72133,
74115,
74116,
74117,
93581,
93605,
93608,
93609,
390689,
1215094,
},
["Amenaza de Gorerot"] = {
72135,
},
["Gorerot Periodic"] = {
72136,
},
["Un'Goro Pylon Cosmetic - West"] = {
72138,
},
["Un'Goro Pylon Cosmetic - North"] = {
72139,
},
["Un'Goro Pylon Beam Effect - North"] = {
72140,
},
["Un'Goro Pylon Beam Effect - East"] = {
72141,
},
["Un'Goro Pylon Cosmetic - East"] = {
72142,
},
["Residuo de añublo naranja"] = {
72144,
},
["Residuo de añublo verde"] = {
72145,
},
["Quest - J.D. Collie - Any Pylon Quest Completed"] = {
72150,
},
["Quest - J.D. Collie - Any Pylon Quest Completed Forcecast"] = {
72152,
},
["Sed saciada"] = {
72154,
},
["Cosechar espécimen de añublo"] = {
72155,
},
["Sangrepétalo ilusorio"] = {
72156,
},
["Quest Phase 06"] = {
72157,
},
["The Shaper's Terrace - Portal to Terrace Effect"] = {
72158,
},
["The Shaper's Terrace - Portal to Terrace"] = {
72159,
},
["The Shaper's Terrace - Portal to Marshal's Stand Effect"] = {
72160,
},
["The Shaper's Terrace - Portal to Marshal's Stand"] = {
72161,
},
["Vuelve con Nablya"] = {
72165,
},
["Ever Watching From Above - Bloodpetal Aura"] = {
72168,
},
["Llamar a bestia de sangre"] = {
72172,
72173,
72356,
72357,
72358,
},
["Pterrordáctilo ilusorio"] = {
72174,
},
["Ever Watching From Above - Pterrordax Teleport Effect"] = {
72175,
},
["Vínculo de sangre"] = {
72176,
72178,
72195,
72202,
276091,
355761,
355767,
355768,
355769,
355804,
357347,
359395,
359420,
359421,
359422,
},
["Corredáctilo"] = {
72177,
},
["Ever Watching From Above - Pterrordax Aura"] = {
72179,
},
["Aggro Nearest Slave"] = {
72180,
},
["Gorila ilusorio"] = {
72181,
},
["Ever Watching From Above - Gorilla Teleport Effect"] = {
72182,
},
["Sabiduría de gorila"] = {
72183,
},
["Sabiduría de vapuleador"] = {
72184,
},
["Sabiduría de tronador"] = {
72185,
},
["Ever Watching From Above - Gorilla Kill Credit"] = {
72186,
},
["Ever Watching From Above - Gorilla Aura"] = {
72187,
},
["Diemetradón ilusorio"] = {
72189,
},
["Mordeduras de humanoide"] = {
72190,
},
["Ever Watching From Above - Diemetradon Teleport Effect"] = {
72191,
},
["Ever Watching From Above - Diemetradon Kill Credit"] = {
72192,
},
["Ever Watching From Above - Pterrordax Kill Credit"] = {
72193,
},
["Ever Watching From Above - Diemetradon Aura"] = {
72197,
},
["Enfurecido torturado"] = {
72203,
},
["Saltar unidad de carga"] = {
72204,
82101,
86212,
124388,
124497,
},
["Haz de Forjar de Mograine II"] = {
72209,
},
["Armadura huesuda"] = {
72210,
},
["Summon Shadowmourne Bunny"] = {
72212,
},
["Invocar hacha Agonía de Sombras"] = {
72213,
},
["Hinchazón gástrica"] = {
72214,
72219,
72231,
212383,
},
["Aura de Trampa de Escarcha"] = {
72217,
80019,
},
["Suertudo del sorteo"] = {
72221,
},
["Flecha maldita"] = {
72222,
},
["Deflagración gástrica"] = {
72227,
},
["Espíritu debilitado"] = {
72232,
191995,
},
["Invocar al general Aullaguerra"] = {
72236,
},
["Ever Watching From Above - Bloodpetal Objective Complete Effect"] = {
72237,
},
["Invocar a Sylvanas"] = {
72238,
85150,
85864,
186524,
186551,
186563,
366540,
},
["Invocar al maestro"] = {
72239,
167419,
},
["Eliminador B.C."] = {
72240,
},
["Ever Watching From Above - Bloodpetal Teleport Effect"] = {
72241,
},
["Zero energía + Zero regeneración"] = {
72242,
},
["Free The Captives: Summon Oomlot Shaman"] = {
72243,
},
["Torbellino de Ithis"] = {
72244,
},
["Invocar a Crenshaw"] = {
72245,
},
["Bomba de hierro"] = {
72246,
72247,
},
["Discarded Supplies Call For Help Forcecast"] = {
72248,
},
["Fuego de los Mares"] = {
72250,
},
["Marca del campeón caído"] = {
72254,
72255,
72256,
72260,
72293,
},
["Eliminar marcas del campeón caído"] = {
72257,
},
["Disparo de hielo"] = {
72268,
},
["Vile Gas Trigger"] = {
72285,
},
["Invencible"] = {
72286,
263570,
263572,
},
["Vile Gas Trigger Summon"] = {
72287,
},
["Frost Infusion Quest Credit"] = {
72289,
},
["Filo imbuido de Escarcha"] = {
72290,
},
["Infusión de Escarcha"] = {
72292,
371887,
372565,
372568,
373727,
386046,
463408,
1308625,
},
["Comiendo refugiados"] = {
72294,
},
["Invocar moco maleable"] = {
72298,
},
["Malleable Goo Summon Trigger"] = {
72299,
},
["Blood Beam Visual RLeg"] = {
72301,
},
["Blood Beam Visual LLeg"] = {
72302,
},
["Blood Beam Visual LHand"] = {
72303,
},
["Blood Beam Visual RHand"] = {
72304,
},
["Tromba de alma"] = {
72305,
255982,
271031,
271033,
271034,
271038,
275448,
287535,
287548,
287556,
1277099,
1280307,
1292384,
1292391,
},
["Twilight Bloodbolt Visual"] = {
72313,
},
["Círculo de destrucción"] = {
72320,
},
["BFGC - Attempt to Start"] = {
72328,
},
["Lanzar daga envenenada"] = {
72333,
},
["Impacto de entrega de cohete"] = {
72337,
},
["Lanzar cohete salvavidas"] = {
72339,
},
["Teletransportar jugadores en victoria"] = {
72340,
},
["Criatura alucinante"] = {
72341,
},
["Alucinación"] = {
72342,
72343,
72344,
150693,
150694,
150695,
150696,
154137,
154219,
154260,
154280,
188821,
188828,
188879,
188880,
188882,
201765,
203140,
220140,
400160,
},
["Lock Players and Tap Chest"] = {
72346,
72347,
},
["Invocar barco de rescate a cohete"] = {
72348,
},
["BFGC Complete"] = {
72349,
},
["Liam Slain Dummy"] = {
72361,
},
["Pozo de corrupción"] = {
72362,
},
["Carne corrupta"] = {
72363,
323694,
},
["Rocket Rescue Pack Blastoff"] = {
72364,
75710,
},
["Poder de sangre"] = {
72370,
72371,
},
["Terenas Menethil"] = {
72372,
},
["Paquete propulsor activado"] = {
72374,
},
["Anunciar objetivo"] = {
72375,
},
["Nova de sangre"] = {
72378,
72379,
72380,
257252,
323544,
332335,
454008,
1277694,
},
["Poder de la tortuga"] = {
72381,
},
["Canalizar Poder de la tortuga"] = {
72382,
},
["Toque corrupto"] = {
72383,
149207,
149209,
185494,
206019,
206020,
318785,
318788,
318875,
318880,
},
["Despawn Forsaken"] = {
72384,
},
["Amenaza de alma en pena"] = {
72386,
},
["Alma en pena periódico"] = {
72387,
},
["Desde la plataforma de observación"] = {
72388,
},
["Invertir lanzamiento de montar sobre tortuga"] = {
72394,
},
["Agonía de Escarcha rota"] = {
72398,
72399,
72405,
},
["Mutated Transformation Mirror Name"] = {
72401,
72402,
},
["Invocar Agonía de Escarcha rota"] = {
72406,
72407,
73017,
73021,
74081,
},
["Runa sangrienta"] = {
72408,
72409,
72410,
},
["Shadowmourne Quest Accept"] = {
72411,
},
["Campeón forjado con Escarcha"] = {
72412,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Defensor forjado con Escarcha"] = {
72414,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Sabio forjado con Escarcha"] = {
72416,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Conocimiento escalofriante"] = {
72418,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Invocar a Terenas"] = {
72420,
},
["Golpe tembloroso"] = {
72422,
1297016,
},
["Resurrección en masa"] = {
72423,
72429,
113134,
151170,
212036,
360447,
398418,
398427,
461532,
1215250,
},
["Infusión de vida"] = {
72424,
72465,
199380,
315603,
315668,
326683,
356188,
385940,
397354,
},
["Desesperación inminente"] = {
72426,
119583,
},
["Desesperado"] = {
72428,
119584,
442300,
},
["Horror profanador"] = {
72435,
341945,
},
["Gaseous Bloat Dummy Targeted"] = {
72437,
},
["Peste mutada"] = {
72451,
72454,
72745,
},
["Preservación de alma"] = {
72466,
},
["Invocar a Alexandros"] = {
72468,
},
["Aparición de Alexandros"] = {
72469,
},
["Murciélago de montar capturado"] = {
72472,
},
["Volar de regreso"] = {
72473,
72849,
},
["HFS General Dummy"] = {
72474,
},
["HFS General Dummy Forcecast"] = {
72475,
},
["AI Cast HFS Master"] = {
72476,
},
["Invocar espíritus"] = {
72478,
115148,
173254,
173255,
},
["Summon A-Me 01 Slow"] = {
72514,
},
["A-Me 01 Escort Quest Credit"] = {
72515,
},
["Summon A-Me 01 Med"] = {
72516,
},
["Summon A-Me 01 Fast"] = {
72517,
},
["Discarded Supplies Call For Help"] = {
72519,
},
["Lanzar ron ardiente"] = {
72520,
},
["Shadowmourne Visual Low"] = {
72521,
},
["Shadowmourne Visual High"] = {
72523,
},
["Invocar vehículo pimiento"] = {
72524,
},
["Hielo asesino"] = {
72531,
},
["Banderas de oficial de semáforo"] = {
72534,
},
["Llamar a Megs"] = {
72547,
},
["Terenas pierde dentro"] = {
72572,
},
["Free The Captives: Dummy to Goblin On Death"] = {
72580,
},
["Body And Soul: Summon Yngwie's Corpse"] = {
72592,
},
["Restaurar alma"] = {
72595,
73650,
256949,
256950,
257246,
},
["Invocar a grifo del Norte"] = {
72596,
72609,
},
["Arrastrar cadáver de Yngwie"] = {
72599,
},
["Force Cast Summon Gryphon"] = {
72600,
72610,
},
["Invocar reina Demosaurio"] = {
72601,
},
["Rocket Barrage Periodic Trigger"] = {
72602,
},
["Body And Soul: Send Spawn Event"] = {
72604,
},
["Body And Soul: AICast Throw Yngwie's Body"] = {
72605,
},
["Dar armadura"] = {
72612,
},
["Naxxramas Teleport - Sapphiron Exit"] = {
72613,
},
["Body And Soul: Blue Flame"] = {
72614,
},
["Lanzar armadura de Maximillian"] = {
72616,
},
["Naxxramas Teleport - Sapphiron Entry"] = {
72617,
},
["Mutated Plague Clear"] = {
72618,
},
["Update Pimento's Spells"] = {
72626,
},
["Zona antimagia (pequeña)"] = {
72628,
},
["Pozo de Almas (pequeño)"] = {
72630,
},
["Body And Soul: Yngwie's Body Dragging Aura"] = {
72631,
},
["Body And Soul: Yngwie's Body Dragging Trigger"] = {
72632,
},
["Body And Soul: Yngwie's Body Dragging Aura Offtime"] = {
72634,
},
["Body And Soul: Throw Yngwie's Body"] = {
72642,
},
["Body And Soul: AICast Send Spawn Event"] = {
72643,
},
["Body And Soul: Yngwie's Body Transform"] = {
72646,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Saw Barrage Periodic Trigger"] = {
72653,
},
["Ráfaga de sierra"] = {
72654,
},
["Body And Soul: Despawn Summons"] = {
72655,
},
["Body And Soul: Character Force Cast From Gossip"] = {
72656,
},
["Body And Soul: Create Yngwie's Body"] = {
72658,
},
["Lanzar trozo de hiena"] = {
72659,
},
["Piratas ardiendo"] = {
72660,
},
["Silithid Bait Spawns"] = {
72661,
},
["Quest Phase 07"] = {
72676,
},
["Invocar silítido enlazado"] = {
72677,
},
["Force Player to Summon Captured Silithid"] = {
72678,
},
["Alma recolectada"] = {
72679,
73028,
209087,
},
["Atando un silítido"] = {
72681,
},
["Update Cathedral Auras"] = {
72683,
},
["Cannon Fodder Kill"] = {
72685,
},
["Rope Ladder - Port Side - Forcecast"] = {
72686,
80692,
},
["Rope Ladder - Port Side"] = {
72689,
80693,
},
["Rope Ladder - Starboard Side - Forcecast"] = {
72690,
},
["Rope Ladder - Starboard Side"] = {
72691,
},
["I Am a Rowboat (Breath)"] = {
72692,
},
["Town-In-A-Box: Under Attack: Fire Cannon - NPC"] = {
72695,
},
["I Am a Rowboat (Head)"] = {
72697,
},
["Charge Target Dest (No Log)"] = {
72700,
107981,
183537,
},
["Invocar trituramareas"] = {
72707,
},
["Patada voladora de trituramareas"] = {
72709,
},
["Hundimiento de bote de remos"] = {
72710,
},
["Invocar almas"] = {
72711,
273081,
273082,
273083,
273084,
273085,
1289040,
},
["Falric/Marwyn Spawn Aura"] = {
72712,
},
["Piel resistente"] = {
72723,
},
["Inmunidad de Valithria"] = {
72724,
},
["Frostmourne Despawn"] = {
72726,
},
["Cosmetic - Plague Strike State - Green"] = {
72727,
},
["Frostmourne Equip"] = {
72729,
},
["Controlar enjambrista"] = {
72736,
},
["Disparar la batería"] = {
72741,
},
["Will of the Forsaken Cooldown Trigger"] = {
72752,
},
["Impacto de batería de Fuerte del Norte"] = {
72755,
},
["PvP - Racial + PvP Trinket Shared Trigger (DPS + Tanks)"] = {
72757,
},
["Force Player to Ride Rocket Rescue Vehicle"] = {
72759,
},
["General Trigger 1 (Target Summoner)"] = {
72760,
},
["Gilneas - Carriage Ride"] = {
72761,
},
["Rocket Rescue Boat Entry Trigger"] = {
72765,
},
["Estela de feromonas"] = {
72766,
123106,
123120,
126057,
},
["Invocar carruaje"] = {
72767,
},
["Aroma a sangre"] = {
72769,
72771,
81690,
123857,
124389,
124390,
124434,
125478,
126063,
158712,
158713,
169752,
188504,
},
["¡Abracadáver!"] = {
72770,
},
["Invocar caballo de montaña recio"] = {
72772,
},
["Forcecast Summon Stout Mountain Horse"] = {
72773,
},
["Gilneas - Tal'doren - Summon Lorna"] = {
72774,
},
["Gilneas - Tal'doren - Summon Godfrey"] = {
72775,
},
["Gilneas - Tal'doren - Summon Greymane"] = {
72776,
},
["Maestro Tal'doren"] = {
72777,
},
["Cosmetic - Plague Strike State - Red"] = {
72778,
},
["Última carga completa"] = {
72788,
72799,
},
["Aprender raciales huargen 1"] = {
72792,
},
["Transformarse"] = {
72794,
350175,
},
["Vencedor Razaescarcha vinculado al hielo"] = {
72807,
},
["Vencedor Razaescarcha bañado en sangre"] = {
72808,
},
["Tal'doren Event Cleanup"] = {
72818,
},
["Lorna Pings Crowley"] = {
72819,
},
["Forcecast Lorna Pings Crowley"] = {
72820,
},
["Godfrey marca a Crowley"] = {
72821,
},
["Forcecast Godfrey Pings Crowley"] = {
72822,
},
["Cringrís marca a Crowley"] = {
72823,
},
["Forcecast Greymane Pings Crowley"] = {
72824,
},
["Forcecast Tal'doren Cleanup"] = {
72825,
},
["Forcecast Tal'doren Master"] = {
72829,
},
["Experimento volátil"] = {
72840,
},
["B.C. Eliminator: Fire Cannon - Cover"] = {
72844,
},
["Elusión de peste"] = {
72846,
},
["Colocar ofrendas benditas"] = {
72853,
},
["Aprender Dos formas"] = {
72857,
},
["Cosmetic - Stun (no Head Swirl)"] = {
72866,
388097,
},
["Mordedura de huargen"] = {
72870,
},
["Banderas"] = {
72880,
},
["Infectado recientemente"] = {
72884,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Trigger"] = {
72885,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Effect"] = {
72886,
},
["Botas con supercohetes propulsores"] = {
72887,
72891,
},
["Zombies vs. Super Booster Rocket Boots: Summon Spell"] = {
72889,
},
["Pistola de campo de Paxton"] = {
72894,
},
["Disparando cañón de campo"] = {
72896,
},
["Zombies vs. Super Booster Rocket Boots: AICast on Enter Seat"] = {
72897,
},
["Start Halls of Reflection Quest AE"] = {
72900,
},
["Forcecast Fire Cannon"] = {
72909,
},
["Arthas Teleporter Ceremony"] = {
72915,
},
["Logro"] = {
72928,
72959,
158942,
186489,
186493,
216968,
229676,
253750,
254759,
298316,
328808,
392838,
},
["Transformación zombi"] = {
72935,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Nord"] = {
72936,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Sor"] = {
72937,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Ost"] = {
72938,
},
["Three Little Pygmies: Turtle Power"] = {
72939,
},
["Three Little Pygmies: Soul Missile"] = {
72941,
},
["Cosmetic - Explode, then Burn"] = {
72942,
},
["Zombies vs. Super Booster Rocket Boots: New Boots from Gossip"] = {
72948,
},
["Invocar orco ardiente"] = {
72950,
},
["Force Player to Summon Rocket Rescue Boat"] = {
72956,
},
["Llamada de los colmipalas"] = {
72957,
},
["Gusano de podredumbre"] = {
72962,
},
["Mordisco carnívoro"] = {
72967,
},
["Rocket Boot Boost: Destroy Quest Accept"] = {
72970,
},
["Botas cohetes imbuidas con polvo del Rock"] = {
72971,
74028,
},
["Enjambrista de control mental"] = {
72976,
},
["Force Player to Summon Mind-Controlled Swarmer"] = {
72977,
},
["Desatar a Gruñefuria"] = {
72978,
178663,
},
["Force Player to Cast Event"] = {
72979,
},
["Disfraz de ogro reformado"] = {
72984,
},
["Generic Gossip Trigger"] = {
72990,
},
["Volcanoth!: Earthquake"] = {
72993,
},
["Filo de las Sombras"] = {
72995,
},
["Force Player to cast Generic Gossip Trigger"] = {
72997,
},
["Volcanoth!: Bootzooka - Extra FX"] = {
73000,
},
["BFGC - Teleport Location 1"] = {
73002,
},
["BFGC - Teleport Location 2"] = {
73006,
},
["BFGC - Teleport Location 3"] = {
73007,
},
["BFGC - Teleport Location 4"] = {
73008,
},
["BFGC - Teleport Location 5"] = {
73009,
},
["BFGC - Teleport Location 6"] = {
73010,
},
["BFGC - Teleport Location 7"] = {
73011,
},
["Teletransportar a la acción"] = {
73012,
},
["Oleada de las Sombras"] = {
73013,
210541,
221732,
221734,
330106,
330299,
330456,
444269,
467936,
},
["Oleada de Escarcha"] = {
73014,
},
["Volcanoth!: Cosmetic Flame Breath"] = {
73016,
},
["Rogue Class Crit/Dodge Debuff"] = {
73059,
},
["Volcanoth!: Kill Credit"] = {
73060,
},
["Quest Phase 08"] = {
73065,
},
["Botazuca"] = {
73066,
},
["Lanzar bocadito"] = {
73068,
},
["Incitar terror"] = {
73070,
434151,
458478,
},
["Provocar a Morbidus"] = {
73075,
},
["Frostmourne Room Teleport Visual"] = {
73078,
},
["Volcanoth!: Fire Jet"] = {
73080,
},
["Desplegar Radiageigatrón"] = {
73082,
},
["Invocar a Lilian Voss"] = {
73084,
91874,
202758,
202837,
},
["Invocar a miembro de la Plaga de Camposanto"] = {
73085,
},
["Invocar a no-muerto aleatorio"] = {
73086,
},
["¡Muerte inminente!"] = {
73090,
},
["Aliento volcánico"] = {
73097,
},
["Scarlet Cannibalize Tracking Aura"] = {
73099,
},
["Scarlet Cannibalize Spacer Aura"] = {
73101,
},
["Old Friends: Summon Flying Bomber"] = {
73105,
},
["Deathknell - Class Credit Periodic"] = {
73106,
},
["Deathknell - Class Credit Forcecast"] = {
73107,
},
["Correa de múrloc"] = {
73108,
74563,
74568,
95847,
},
["Invocar saltacharco Anca Vil capturado"] = {
73109,
},
["Summon Puddlejumper: Force Cast"] = {
73110,
},
["Old Friends: Giant Fireball Bunny State - Trigger"] = {
73111,
},
["Old Friends: Sassy Yell 02"] = {
73112,
},
["Volcanoth!: Flying Bomber's Rope Ladder"] = {
73116,
},
["Recolecta"] = {
73123,
182302,
},
["Volcanoth!: Imminent Death Area Controller"] = {
73125,
},
["Old Friends: Summon Giant Fireball Bunny"] = {
73127,
},
["Summon Zuni (Lvl 4) Aura"] = {
73130,
},
["Summon Zuni (Lvl 4)"] = {
73131,
},
["Aura del guardián Zuni"] = {
73132,
},
["Renacuajo aterrorizado"] = {
73133,
},
["Tadpole Frightening Aura"] = {
73134,
},
["Old Friends: Quest Accept & Bind"] = {
73135,
},
["Summon Vine with Ground Burst"] = {
73136,
},
["Máquina voladora de Sassy"] = {
73137,
},
["Zarzarita"] = {
73141,
},
["Old Friends: Flying Bomber's Rope Ladder"] = {
73149,
},
["Invocar infiltrado huargen"] = {
73150,
},
["Runas verdes"] = {
73151,
},
["Old Friends: Despawn Summons"] = {
73153,
},
["Volcanoth!: Dummy to Sassy Hardwrench"] = {
73156,
},
["Humo de visión Vol'jin"] = {
73158,
},
["Reproducir película"] = {
73159,
93477,
107000,
110112,
226860,
226866,
226867,
228642,
228643,
228644,
231376,
231377,
231378,
231379,
231380,
278255,
279138,
279140,
280063,
285576,
285578,
292716,
293695,
298912,
298913,
298914,
298917,
298918,
298919,
298920,
298924,
325721,
328580,
340763,
342162,
350393,
359204,
364196,
381709,
408936,
408987,
408988,
408989,
408991,
408993,
408994,
449530,
449531,
453777,
453779,
464991,
465250,
466106,
1214016,
1214017,
1214019,
1217772,
1217774,
1217778,
1225198,
1231650,
1240685,
1253711,
1253712,
1279524,
1279738,
1279761,
1282014,
1282414,
1282866,
1301058,
1301490,
1310042,
1310043,
1310044,
1314052,
1322552,
1322555,
1322572,
1322638,
},
["Vigilancia"] = {
73162,
114030,
122710,
134879,
454679,
454680,
},
["Cosmetic - Corpse Explosion"] = {
73163,
},
["Transfusión a Valanar"] = {
73164,
73165,
},
["Worgen Infiltrator - Summon Stealth Trail"] = {
73167,
},
["Rituales de visión"] = {
73169,
},
["Tear Gas Periodic Trigger"] = {
73170,
},
["Old Friends: Area Trigger 1 Bunny to Character"] = {
73171,
},
["Old Friends: Giant Fireball Bunny Fiery End"] = {
73172,
},
["Llamada de los colmipalas <DND>"] = {
73175,
73176,
},
["Summon Worgen Dust Bunny"] = {
73179,
},
["Invocar Sombra de Agamand"] = {
73180,
73183,
73184,
},
["Old Friends: Giant Fireball Bunny State - Visual 01"] = {
73181,
},
["Old Friends: Giant Fireball Bunny State - Visual 02"] = {
73182,
},
["Old Friends: Sassy Yell 03"] = {
73185,
},
["Old Friends: Area Trigger 2 Bunny to Character"] = {
73186,
},
["Old Friends: Area Trigger 3 Bunny to Character"] = {
73187,
},
["Old Friends: Sassy Yell 04"] = {
73188,
},
["Old Friends: Flying Bomber's On Fire"] = {
73191,
},
["Old Friends: Flying Bomber's Smoking"] = {
73192,
},
["Volcanoth!: Volcanoth Dead Explosion"] = {
73193,
},
["Volcanoth!: Summon Volcanoth Dead Explosion Bunny"] = {
73194,
},
["Old Friends: Area Trigger 4 Bunny to Character"] = {
73195,
},
["Old Friends: Sassy Yell 05"] = {
73196,
},
["Old Friends: Area Trigger 5 Bunny to Character"] = {
73197,
},
["Old Friends: Sassy Yell 06"] = {
73198,
},
["Toys - Silithid Explosives"] = {
73199,
},
["Old Friends: Sassy Yell 07"] = {
73200,
},
["Old Friends: Area Trigger 6 Bunny to Character"] = {
73201,
},
["Old Friends: Bomber Speed Up"] = {
73203,
},
["Force Reaction Silithid"] = {
73204,
},
["See Quest Invis 4"] = {
73206,
82336,
84190,
85311,
88516,
88654,
92549,
97744,
102194,
102872,
104566,
104618,
105096,
105397,
106111,
108835,
110053,
113702,
127456,
},
["Captar feromonas"] = {
73207,
},
["Summon Possessed Bloodtalon Thrasher"] = {
73208,
},
["Forcecast Summon Bloodtalon Thrasher"] = {
73209,
},
["Mostrar espejo"] = {
73210,
},
["Detonar silítido"] = {
73211,
},
["Emote - Shout (No Sheath)"] = {
73213,
},
["Teletransporte a Narain Sabelotodo"] = {
73214,
},
["Hechizo de la Colmena Hazzali"] = {
73215,
},
["Old Friends: Area Trigger 7 Bunny to Character"] = {
73216,
},
["Old Friends: Sassy Yell 08"] = {
73217,
},
["Emote - Sit (No Sheath)"] = {
73220,
},
["Cornalina llamativa"] = {
73222,
},
["Cornalina delicada"] = {
73223,
},
["Cornalina ostentosa"] = {
73224,
},
["Cornalina luminosa"] = {
73225,
},
["Cornalina precisa"] = {
73226,
},
["Cefirita sólida"] = {
73227,
},
["Cefirita chispeante"] = {
73228,
},
["Cefirita tormentosa"] = {
73229,
},
["Cefirita rígida"] = {
73230,
},
["Alicita sutil"] = {
73231,
},
["Alicita lisa"] = {
73232,
},
["Alicita mística"] = {
73233,
},
["Alicita rápida"] = {
73234,
},
["Earthquake Trigger"] = {
73235,
},
["Alicita fracturada"] = {
73239,
},
["Piedra nocturna soberana"] = {
73240,
},
["Piedra nocturna cambiante"] = {
73241,
},
["Piedra nocturna del defensor"] = {
73242,
},
["Piedra nocturna intemporal"] = {
73243,
},
["Piedra nocturna de guardián"] = {
73244,
},
["Piedra nocturna purificada"] = {
73245,
},
["Piedra nocturna con grabados"] = {
73246,
},
["Piedra nocturna destellante"] = {
73247,
},
["Piedra nocturna reprensiva"] = {
73248,
},
["Piedra nocturna velada"] = {
73249,
},
["Piedra nocturna de precisión"] = {
73250,
},
["Impacto de bomba destructora de piratas"] = {
73256,
},
["Bomba destructora de piratas"] = {
73257,
},
["Grosularia pulida"] = {
73258,
},
["Grosularia resuelta"] = {
73259,
},
["Grosularia con inscripciones"] = {
73260,
},
["Grosularia mortal"] = {
73262,
},
["Grosularia pujante"] = {
73263,
},
["Grosularia fiera"] = {
73264,
},
["Grosularia diestra"] = {
73265,
},
["Grosularia temeraria"] = {
73266,
},
["Grosularia habilidosa"] = {
73267,
},
["Grosularia adepta"] = {
73268,
},
["Grosularia refinada"] = {
73269,
},
["Grosularia sagaz"] = {
73270,
},
["Grosularia cortante"] = {
73271,
},
["Jaspe regio"] = {
73272,
},
["Jaspe liviano"] = {
73273,
},
["Jaspe dentado"] = {
73274,
},
["Jaspe penetrante"] = {
73275,
},
["Jaspe resistente"] = {
73276,
},
["Jaspe fuerte"] = {
73277,
},
["Jaspe de relámpagos"] = {
73278,
},
["Jaspe enjundioso"] = {
73279,
},
["Jaspe zen"] = {
73280,
},
["Jaspe de sensei"] = {
73281,
},
["Reposar rifle"] = {
73282,
277198,
279937,
},
["Creature Sparkle Vision Aura"] = {
73283,
},
["Brillos de criatura"] = {
73284,
},
["Rifle a los hombros"] = {
73285,
},
["Rifle preparado"] = {
73286,
73911,
279953,
},
["Colocar vela de señalización"] = {
73287,
},
["Idle .1 sec"] = {
73289,
},
["Reparar figurilla: pantera demoníaca"] = {
73290,
},
["Explosión de hamburguesa de morrotormenta"] = {
73293,
},
["Haz de energía de Fuego de los Mares"] = {
73294,
},
["Apagar a pisotones Fuego de los Mares"] = {
73296,
},
["Ráfaga helada"] = {
73297,
165416,
321893,
},
["Regeneración de maná loca"] = {
73299,
},
["Summon Zuni (Lvl 2)"] = {
73302,
},
["Summon Zuni (Lvl 2) Forcecast"] = {
73303,
},
["Aura sombría"] = {
73304,
247836,
},
["Shadowy Aura - Uber"] = {
73305,
},
["Invocar a Lilian Voss (Guardián)"] = {
73306,
},
["Explosión cerebral de Lilian"] = {
73307,
},
["Lilian's Shadow Hop"] = {
73308,
},
["Atracción letal de Lilian"] = {
73309,
407584,
},
["Alliance Defense Credit"] = {
73310,
},
["Invocar Horda"] = {
73311,
180923,
181907,
181910,
},
["Summon 4 Horde"] = {
73312,
},
["Destrero de la muerte carmesí"] = {
73313,
},
["Summon Rocket Rescue Boat Alliance"] = {
73314,
},
["Force Player to Summon Rocket Rescue Boat A"] = {
73315,
},
["Ilustre gran maestro joyero"] = {
73319,
},
["Ilusión Natoescarcha"] = {
73320,
},
["Level Up Effect - Blue"] = {
73322,
},
["Portal: Dalaran"] = {
73324,
135253,
},
["Salto de fe"] = {
73325,
92832,
92833,
95751,
97640,
97817,
173133,
335355,
335373,
335389,
336471,
346428,
346429,
384975,
440206,
441464,
441467,
441471,
441472,
449003,
},
["Tabardo del Iluminado"] = {
73326,
},
["Repel The Paratroopers: Summon Alliance Paratrooper"] = {
73327,
},
["Emote - Question (No Sheath)"] = {
73330,
},
["Lamento de los Altonato"] = {
73331,
73332,
73333,
304933,
},
["Regreso de Vanira"] = {
73334,
},
["Rubí inferno llamativo"] = {
73335,
},
["Rubí inferno delicado"] = {
73336,
},
["Rubí inferno ostentoso"] = {
73337,
},
["Rubí inferno luminoso"] = {
73338,
},
["Rubí inferno preciso"] = {
73339,
},
["Zafiro oceánico sólido"] = {
73340,
},
["Zafiro oceánico chispeante"] = {
73341,
},
["Zafiro oceánico tormentoso"] = {
73343,
},
["Zafiro oceánico rígido"] = {
73344,
},
["Ambarina sutil"] = {
73345,
},
["Ambarina lisa"] = {
73346,
},
["Ambarina mística"] = {
73347,
},
["Ambarina rápida"] = {
73348,
},
["Ambarina fracturada"] = {
73349,
},
["Ojo de demonio soberano"] = {
73350,
},
["Ojo de demonio cambiante"] = {
73351,
},
["Ojo de demonio del defensor"] = {
73352,
},
["Ojo de demonio intemporal"] = {
73353,
},
["Ojo de demonio de guardián"] = {
73354,
},
["Ojo de demonio purificado"] = {
73355,
},
["Ojo de demonio con grabados"] = {
73356,
},
["Ojo de demonio destellante"] = {
73357,
},
["Ojo de demonio reprensivo"] = {
73358,
},
["Ojo de demonio velado"] = {
73359,
},
["Ojo de demonio de precisión"] = {
73360,
},
["Topacio de ascuas pulido"] = {
73361,
},
["Topacio de ascuas resuelto"] = {
73362,
},
["Cosmetic - Parachute (Visual Only - Underwater Cancel)"] = {
73363,
},
["Topacio de ascuas con inscripciones"] = {
73364,
},
["Topacio de ascuas mortal"] = {
73365,
},
["Topacio de ascuas pujante"] = {
73366,
},
["Topacio de ascuas fiero"] = {
73367,
},
["Topacio de ascuas diestro"] = {
73368,
},
["Topacio de ascuas temerario"] = {
73369,
},
["Topacio de ascuas habilidoso"] = {
73370,
},
["Topacio de ascuas adepto"] = {
73371,
},
["Topacio de ascuas refinado"] = {
73372,
},
["Topacio de ascuas sagaz"] = {
73373,
},
["Topacio de ascuas cortante"] = {
73374,
},
["Esmeralda onírica regia"] = {
73375,
},
["Esmeralda onírica liviana"] = {
73376,
},
["Esmeralda onírica dentada"] = {
73377,
},
["Esmeralda onírica penetrante"] = {
73378,
},
["Esmeralda onírica resistente"] = {
73379,
},
["Esmeralda onírica fuerte"] = {
73380,
},
["Esmeralda onírica de relámpagos"] = {
73381,
},
["Esmeralda onírica enjundiosa"] = {
73382,
},
["Esmeralda onírica zen"] = {
73383,
},
["Esmeralda onírica de sensei"] = {
73384,
},
["Yo soy la ley"] = {
73385,
},
["Perder el control"] = {
73386,
},
["Ajústales los hierros"] = {
73387,
},
["Repel The Paratroopers: Shoot - Cover"] = {
73388,
},
["Repel The Paratroopers: Counter"] = {
73390,
},
["Cosmetic - Alpha State 100%"] = {
73391,
},
["Tótem de Corriente de maná"] = {
73393,
},
["Corriente de maná"] = {
73394,
},
["Ojo de quimera llamativo"] = {
73396,
},
["Ojo de quimera delicado"] = {
73397,
},
["Ojo de quimera ostentoso"] = {
73398,
},
["Ojo de quimera luminoso"] = {
73399,
},
["Ojo de quimera preciso"] = {
73400,
},
["Ojo de quimera sólido"] = {
73401,
},
["Ojo de quimera chispeante"] = {
73402,
},
["Ojo de quimera tormentoso"] = {
73403,
},
["Ojo de quimera rígido"] = {
73404,
},
["Ojo de quimera sutil"] = {
73405,
},
["Ojo de quimera liso"] = {
73406,
},
["Ojo de quimera místico"] = {
73407,
},
["Ojo de quimera rápido"] = {
73408,
},
["Ojo de quimera fracturado"] = {
73409,
},
["¡No falles!"] = {
73411,
},
["Mine Disposal, The Goblin Way: See Invisibility 01"] = {
73415,
},
["Cartera de granadas"] = {
73417,
},
["Embajador Gaines es cogido como rehén"] = {
73418,
},
["Embajador Gaines es liberado"] = {
73419,
},
["Mine Disposal, The Goblin Way: Satchel of Grenades - Effect"] = {
73425,
},
["See Invis 1"] = {
73426,
},
["Orgullo de Kezan"] = {
73427,
},
["El orgullo de Kezan: Advertencia de abandono de la zona"] = {
73428,
},
["The Pride Of Kezan: Summon the Pride of Kezan"] = {
73430,
},
["The Pride Of Kezan: Force Cast Summon Bomber From Gossip"] = {
73431,
},
["Cicatriz del alma"] = {
73432,
},
["Invocar oráculo menor Anca Vil capturado"] = {
73433,
},
["Summon Minor Oracle: Force Cast"] = {
73434,
},
["See Quest Invis 01 (Speckle)"] = {
73437,
},
["See Quest Invis 02 (Sparky)"] = {
73438,
},
["Speckle Invisibility"] = {
73439,
},
["Sparky Invisibility"] = {
73440,
},
["Invocar cazabichos capturado"] = {
73441,
},
["Baluarte a Rémol"] = {
73442,
},
["Sanders colgando"] = {
73443,
},
["Sanders Foot Noose"] = {
73444,
},
["The Pride Of Kezan: Flight Speed Aura"] = {
73446,
},
["Cadenas de esclavitud"] = {
73447,
73448,
73449,
},
["Reposo"] = {
73450,
368841,
},
["Lilian's Shadow Hop - Event"] = {
73453,
},
["The Pride Of Kezan: Parachute - Master"] = {
73455,
},
["Domesticar murciumbrío vampírico"] = {
73458,
73461,
},
["Domesticar oso pardusco apestado"] = {
73459,
73462,
},
["Domesticar nocturácnida sañosa"] = {
73460,
73463,
},
["Diamante de espíritu de las Sombras apresurado"] = {
73464,
},
["Diamante de espíritu de las Sombras caótico"] = {
73465,
},
["Diamante de espíritu de las Sombras vigorizante"] = {
73466,
},
["Diamante de espíritu de las Sombras eterno"] = {
73467,
},
["Diamante de espíritu de las Sombras austero"] = {
73468,
},
["Diamante de espíritu de las Sombras refulgente"] = {
73469,
},
["Diamante de espíritu de las Sombras de ascuas"] = {
73470,
},
["Diamante de espíritu de las Sombras revitalizante"] = {
73471,
},
["Diamante de espíritu de las Sombras destructor"] = {
73472,
},
["Diamante de espíritu de las Sombras potente"] = {
73473,
},
["Diamante de espíritu de las Sombras enigmático"] = {
73474,
},
["Diamante de espíritu de las Sombras impasible"] = {
73475,
},
["Diamante de espíritu de las Sombras de desamparo"] = {
73476,
},
["Cohetes Comadreja Salvaje"] = {
73477,
},
["Prisma de fuego"] = {
73478,
},
["Poder de Lilian"] = {
73479,
},
["The Pride Of Kezan: Gnomeregan Stealth Fighter On Fire"] = {
73481,
},
["Disfraz de barril"] = {
73482,
},
["The Pride Of Kezan: Pride of Kezan - Smoking"] = {
73490,
},
["Caño de llamas"] = {
73491,
87238,
159202,
159311,
175942,
175946,
261708,
283947,
285479,
291163,
291166,
295025,
299046,
299048,
325512,
325513,
325514,
327800,
328060,
328061,
328139,
328140,
328142,
328143,
328148,
328149,
328150,
328152,
328154,
328155,
328251,
328300,
328303,
328304,
328307,
396769,
396770,
396771,
414154,
450399,
473054,
1217030,
},
["The Pride Of Kezan: Pride of Kezan - On Fire"] = {
73493,
},
["Anillo de jaspe"] = {
73494,
},
["Sortija de grosularia"] = {
73495,
},
["Colgante de alicita"] = {
73496,
},
["Gargantilla de piedra nocturna"] = {
73497,
},
["Sortija de espadas"] = {
73498,
},
["Almeja abisal"] = {
73500,
},
["Transformación Val'kyr"] = {
73501,
},
["Anillo de elementos enfrentados"] = {
73502,
},
["Cinta de Moebius de elementium"] = {
73503,
},
["Gargantilla de elementium entrelazada"] = {
73504,
},
["Ojo de muchas muertes"] = {
73505,
},
["Guardián de elementium"] = {
73506,
},
["Haz de piedra nocturna"] = {
73507,
},
["Ráfaga sombría"] = {
73510,
1231479,
},
["Escape de vapor"] = {
73511,
},
["Piel de tanque de lobo"] = {
73512,
},
["Cono de relámpagos"] = {
73515,
74088,
76518,
76519,
76521,
76635,
77614,
},
["Efecto de raspadura de tanque de asedio"] = {
73516,
},
["Teletransporte a Tragonublo"] = {
73517,
},
["Vuelo de entrada a Hyjal"] = {
73518,
},
["Puerto de entrada a Hyjal"] = {
73519,
},
["Anillo de destructor de elementium"] = {
73520,
},
["Medallón de elementium broncíneo"] = {
73521,
},
["Rey de los jabalíes"] = {
73522,
},
["Rigor mortis"] = {
73523,
357165,
1258619,
1258638,
1258640,
1315562,
},
["Resurrección de val'kyr"] = {
73524,
},
["Trampa de las Sombras"] = {
73525,
73529,
73530,
74282,
215724,
215727,
215732,
230993,
230994,
230995,
230996,
231632,
282584,
},
["Hawthorne está muerto"] = {
73526,
},
["Nova de choque"] = {
73527,
},
["Hawthorne está vivo"] = {
73528,
},
["Let's Ride: Quest Accept"] = {
73532,
},
["Sea Witch Kill Credit"] = {
73534,
},
["Invocar trampa de las Sombras"] = {
73539,
73540,
},
["Pantera demoníaca"] = {
73549,
},
["Guardián terráneo"] = {
73550,
},
["Serpiente con joyas"] = {
73551,
},
["Búho onírico"] = {
73552,
},
["Lost Isles Mail Bird: Mail Bag - Throw"] = {
73554,
},
["Mailbox Bunny: Find Lost Isles Mail Bird"] = {
73557,
},
["Lost Isles Mail Bird: Mail Bag - Hold"] = {
73558,
},
["Lost Isles Mail Bird: Aura Timer"] = {
73561,
},
["Maldición de la carne"] = {
73562,
},
["Revestimiento de avión"] = {
73563,
},
["Cosmetic - Stun (Permanent - Head Swirl Only)"] = {
73566,
},
["Kaja'Cola Gives You IDEAS! (TM): See Quest Dungeon Set 2.0 Invisibility"] = {
73568,
},
["Gallywix Labor Mine: Earthquake Trigger"] = {
73569,
},
["Gallywix Labor Mine: Earthquake Camera Shake"] = {
73570,
},
["Summon Zuni (Lvl 4) Forcecast"] = {
73571,
},
["Bomba de espíritu"] = {
73572,
134592,
134600,
134609,
134610,
191332,
218677,
218678,
218685,
226376,
226377,
226379,
226380,
247454,
247455,
1222459,
1222499,
1222507,
1242259,
},
["Montar en máquina voladora de Trenzado"] = {
73573,
},
["Force Player to Mount Flying Machine"] = {
73575,
},
["Invocar máquina voladora de Trenzado"] = {
73577,
},
["Force Player to Summon Twinbraid's Flying Machine"] = {
73578,
},
["Invocar bomba de espíritu"] = {
73579,
73581,
74299,
74300,
74302,
},
["¡Aguanta!"] = {
73580,
1238034,
},
["Trigger Vile Spirit (Inside, Heroic)"] = {
73582,
},
["Kaja'Cola Zero-Uno"] = {
73583,
73599,
73605,
171388,
},
["Fjorn's Anvil - See Quest Invisibility 3 (On Summoner)"] = {
73586,
},
["Explosión de ala izquieda"] = {
73587,
},
["Right Wing Explosion"] = {
73588,
},
["Vol'jin Speak Credit"] = {
73589,
},
["Cancel Flight Aura"] = {
73590,
},
["Flying Mission Kill Credit"] = {
73591,
},
["Quest Phase - Bael'dun is Burning"] = {
73592,
},
["Free Their Minds: See Quest Invisibility 01 - Ace"] = {
73593,
},
["Free Their Minds: See Quest Invisibility 02 - Izzy"] = {
73595,
},
["Free Their Minds: See Quest Invisibility 03 - Gobber"] = {
73597,
},
["Víctima de choque de máquina voladora"] = {
73600,
},
["Free Their Minds: Summon Ace"] = {
73601,
},
["Free Their Minds: Ace Freed"] = {
73602,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely"] = {
73603,
},
["Kaja'Cola Gives You IDEAS! (TM): Quest Complete"] = {
73604,
},
["Gallywix Labor Mine: See Invis & Summon Controller"] = {
73606,
},
["Kaja'Cola Gives You IDEAS! (TM): On First Summons Of Assistant Greely"] = {
73607,
},
["Free Their Minds: Resummon Ace"] = {
73608,
},
["Free Their Minds: Summon Izzy"] = {
73609,
},
["Free Their Minds: Resummon Izzy"] = {
73610,
},
["Free Their Minds: Summon Gobber"] = {
73611,
},
["Free Their Minds: Resummon Gobber"] = {
73612,
},
["Free Their Minds: Izzy Freed"] = {
73613,
},
["Free Their Minds: Gobber Freed"] = {
73614,
},
["Kaja'Cola Gives You IDEAS! (TM): Despawn Assistant Greely"] = {
73615,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely Controller"] = {
73616,
},
["Intimidado"] = {
73617,
164504,
262341,
328434,
},
["Polvo estelar"] = {
73619,
73622,
102173,
145236,
225390,
229110,
},
["Puntas de cornalina"] = {
73620,
},
["El Perforador"] = {
73621,
},
["Gafas de sol con bisutería"] = {
73623,
},
["Monóculo zafiro de joyero"] = {
73624,
73626,
},
["Monóculo rubí de joyero"] = {
73625,
},
["Monóculo de ámbar de joyero"] = {
73627,
},
["Cosmetic - Billowing Smoke Cloud (Large)"] = {
73628,
},
["Invocar elekk de exarca"] = {
73629,
120123,
},
["Invocar gran elekk de exarca"] = {
73630,
250373,
},
["Kaja'Cola Gives You IDEAS! (TM): Dummy To Assistant Greely"] = {
73631,
},
["Gallywix Labor Mine: Despawn Summoned Friends"] = {
73632,
},
["Free Their Minds: Summon Ace Controller"] = {
73633,
},
["Free Their Minds: Despawn Ace"] = {
73634,
},
["Free Their Minds: Summon Izzy Controller"] = {
73635,
},
["Free Their Minds: Despawn Izzy"] = {
73636,
},
["Free Their Minds: Summon Gobber Controller"] = {
73637,
},
["Free Their Minds: Despawn Gobber"] = {
73638,
},
["Figurilla: rey de los jabalíes"] = {
73639,
},
["Figurilla: pantera demoníaca"] = {
73640,
},
["Figurilla: guardián terráneo"] = {
73641,
},
["Figurilla: serpiente con joyas"] = {
73642,
},
["Figurilla: búho onírico"] = {
73643,
},
["Kaja'Cola Gives You IDEAS! (TM): Resummon Assistant Greely"] = {
73648,
},
["Recolectar almas"] = {
73654,
73823,
388317,
1262563,
1262567,
},
["Orbe del sol"] = {
73658,
},
["Valley of Trials - Class Credit Periodic"] = {
73661,
},
["Valley of Trials - Class Credit Forcecast"] = {
73662,
},
["Cola de fuego de emergencia"] = {
73664,
},
["Polvo estelar nº. 2"] = {
73667,
},
["Resguardo de fuego de emergencia"] = {
73668,
},
["Cosmetic - Eat Meat (no sparkles)"] = {
73669,
},
["Inferno de Bael'dun"] = {
73670,
},
["Tótem de extracción de veneno"] = {
73673,
73674,
},
["Aura de escombros ardientes"] = {
73677,
},
["Invocar lobo de montar de Durotar"] = {
73678,
},
["Escarbar entre los escombros"] = {
73679,
},
["Desatar vida"] = {
73685,
},
["Desde pasajero: Eyectar a todos los pasajeros"] = {
73690,
},
["Summon Northwatch Caravan A"] = {
73691,
},
["Puños de arrabio"] = {
73692,
101865,
101866,
101867,
126908,
126909,
126910,
224521,
224522,
407508,
407509,
},
["Tajo arqueado"] = {
73693,
99931,
270205,
280570,
},
["Runa de sanación"] = {
73695,
89548,
89549,
126085,
198934,
198936,
372591,
},
["Falla de Vacío"] = {
73698,
73699,
185043,
241675,
241677,
242833,
242960,
243062,
253035,
305244,
305339,
427315,
},
["Infusión de Vacío"] = {
73700,
77461,
77470,
161578,
207048,
207058,
},
["Piernas de mar"] = {
73701,
74516,
75966,
76377,
86672,
99828,
432519,
},
["Piedra de alma de Bombaumbro"] = {
73702,
},
["Throw It On The Ground!: Summon Blastshadow's Soulstone Chest"] = {
73703,
},
["Cosmetic - Soulstone Resurrection"] = {
73704,
},
["Injured Razor Hill Grunt - Cancel Feign Death"] = {
73705,
},
["Throw It On The Ground!: Dummy To Assistant Greely"] = {
73711,
},
["Arthas Court of Bones Exit Dummy"] = {
73712,
},
["Renovar auras de zona Patio de los Huesos"] = {
73714,
},
["Leave Submerge Bunny"] = {
73716,
},
["Conductividad"] = {
73718,
139508,
298591,
298592,
298593,
1270723,
},
["See Frazzlecraz Cave-In"] = {
73720,
},
["Acumulación de tormentas"] = {
73721,
73722,
77518,
77544,
77545,
77557,
198299,
218552,
218553,
218557,
218563,
},
["Throw It On The Ground!: Blastshadow On Death"] = {
73723,
},
["[DND] Test Cheer"] = {
73725,
},
["Teletransportar a jugador de la Alianza"] = {
73727,
},
["Teletransportar a jugador de la Horda"] = {
73728,
},
["Efecto de pantalla ahogado"] = {
73734,
78846,
79042,
},
["Strip Intro Invis"] = {
73735,
},
["Summon Northwatch Caravan B"] = {
73736,
},
["Summon Northwatch Caravan C"] = {
73737,
},
["Ping Questgiver"] = {
73738,
},
["Force Player Into Phase"] = {
73739,
},
["Invocar telescopio 01 (Raggaran)"] = {
73741,
},
["Invocar trabajo de estudio"] = {
73742,
},
["Ilustre gran maestro encantador"] = {
74259,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Trigger"] = {
73744,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Effect"] = {
73745,
},
["Wild Mine Cart Ride: Summon Mine Cart"] = {
73746,
},
["Montar en vagoneta"] = {
73747,
86626,
261487,
},
["Force Cast Summon Survey Craft"] = {
73748,
},
["Send Naga Spawn Event"] = {
73749,
},
["Wild Mine Cart Ride: Exit - Master"] = {
73755,
},
["Quest Phase 09"] = {
73756,
},
["Camino sobre el agua"] = {
73757,
88256,
210634,
274716,
392735,
},
["Water Walk Splash Visual"] = {
73758,
},
["Wild Mine Cart Ride: Quest Accept"] = {
73759,
},
["Golpe naga"] = {
73760,
},
["Icecrown Player Power Increase Primer"] = {
73761,
},
["Invocar telescopio 02 (Tekla)"] = {
73763,
},
["Invocar telescopio 03 (Misha)"] = {
73764,
},
["Invocar telescopio 04 (Zen'Taji)"] = {
73765,
},
["Wild Mine Cart Ride: Abandon Quest Check"] = {
73766,
},
["Wild Mine Cart Ride: Mine Cart Sound 01"] = {
73767,
},
["Wild Mine Cart Ride: Mine Cart Sound 02"] = {
73768,
},
["[DND] Salute Quest Valid"] = {
73770,
},
["[DND] Salute Quest Credit"] = {
73771,
},
["Catalejo de Thonk"] = {
73817,
},
["[DND] Dance Quest Valid"] = {
73829,
},
["[DND] Dance Quest Credit"] = {
73830,
},
["[DND] Roar Quest Valid"] = {
73831,
},
["[DND] Roar Quest Credit"] = {
73832,
},
["[DND] Cheer Quest Credit"] = {
73833,
},
["[DND] Cheer Quest Valid"] = {
73834,
},
["[DND] Test Salute"] = {
73835,
},
["[DND] Test Roar"] = {
73836,
},
["[DND] Test Dance"] = {
73837,
},
["Release The Valves: Dummy to Bunny"] = {
73838,
},
["Cosmetic - Water Steam Impact (Forward Pitch 90 degrees)"] = {
73839,
},
["Invocar al Lobo"] = {
73840,
},
["Cazar"] = {
73841,
115959,
159148,
159153,
202576,
202579,
202656,
470468,
},
["Premio de reputación: Muerte de jefe"] = {
73843,
101620,
},
["Invocar duende tocado por el sol"] = {
73847,
},
["Invocar duendecillo tocado por el sol"] = {
73848,
},
["Shredder Shutdown: Steamwheedle Shark On Death"] = {
73852,
},
["Flame Ring Visual 2"] = {
73853,
},
["Invocar a los canes de guerra"] = {
73854,
},
["Aporrear cráneos"] = {
73855,
},
["Cabezazo"] = {
73859,
80605,
81362,
81363,
117478,
117677,
123931,
131172,
144610,
147354,
147382,
147384,
158252,
158546,
161040,
169716,
176065,
185421,
194585,
194589,
194890,
201283,
201288,
222019,
226083,
235585,
267999,
298488,
300434,
330393,
340622,
389129,
454694,
1213352,
1257915,
},
["Enfermedad corruptora"] = {
73865,
},
["El kodo: aturdir lobo"] = {
73866,
},
["Pezuñas resonantes"] = {
73868,
},
["KTC Oil Bot: Cutting Laser Cosmetic Periodic"] = {
73871,
},
["Golpe del Sol"] = {
73872,
73874,
309295,
},
["Engullido en llamas"] = {
73876,
},
["El jefe te está sacudiendo"] = {
73878,
73879,
91333,
91334,
183870,
},
["[DND] Test Stop Dance"] = {
73886,
},
["Good-bye, Sweet Oil: Summon Explosion Controller Bunny"] = {
73888,
},
["Favor del espíritu del aire"] = {
73889,
},
["Good-bye, Sweet Oil: Explosions 02"] = {
73890,
},
["Good-bye, Sweet Oil: Explosions 03"] = {
73891,
},
["Gran botón rojo"] = {
73892,
275549,
283388,
283392,
283393,
283890,
287792,
},
["Good-bye, Sweet Oil: See Quest Invisibility"] = {
73893,
},
["Good-bye, Sweet Oil: See Invis Controller"] = {
73894,
},
["Pelo de Lo'shall"] = {
73897,
},
["Gótico de Durotar: Lok'lub"] = {
73898,
},
["Golpe primigenio"] = {
73899,
79926,
},
["Good-bye, Sweet Oil: Explosion Check"] = {
73900,
},
["Gótico de Durotar: Krella"] = {
73901,
},
["Good-bye, Sweet Oil: Explosions 01"] = {
73904,
},
["Good-bye, Sweet Oil: Character Camera Shake"] = {
73905,
},
["Caracola"] = {
73907,
134434,
},
["Gail's Flirt Effect"] = {
73908,
},
["Gail's Flirt Aura"] = {
73909,
},
["Gear Scaling Trigger"] = {
73917,
},
["Peso Crepuscular"] = {
73918,
},
["Durotar Quest Invis 1 - Wolf and Kodos"] = {
73919,
},
["Lluvia de sanación"] = {
73920,
73921,
83504,
83505,
132763,
142923,
142924,
166387,
166388,
215729,
215730,
456366,
456770,
1297697,
1298679,
1307888,
},
["Traje de ciudadana"] = {
73923,
73925,
73928,
73930,
73932,
73934,
73936,
73938,
73940,
73942,
},
["Escape Velocity: Cage"] = {
73926,
},
["Motivar"] = {
73943,
73952,
73953,
74035,
74046,
74062,
74071,
74080,
75078,
75086,
75088,
81754,
90095,
91036,
1289853,
},
["Teletransporte al coloso oeste"] = {
73944,
},
["Atar soga"] = {
73945,
},
["Esclavos son liberados"] = {
73946,
},
["Escape Velocity: On Interact"] = {
73947,
},
["Escape Velocity: Rockets"] = {
73948,
},
["Teletransportar de vuelta al campamento"] = {
73949,
},
["Lift Drowned Thunder Lizard - Target"] = {
73950,
},
["Lift Drowned Thunder Lizard - Effect"] = {
73951,
},
["[DND] Persuaded"] = {
73954,
73955,
73960,
75075,
75106,
75107,
},
["Award Ysondre Kill Credit"] = {
73956,
},
["Invocar suministros Crepusculares"] = {
73959,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Toxina cegadora"] = {
73963,
},
["Escape Velocity: Create Single-Stage Booster Rockets"] = {
73966,
},
["Escape Velocity: Character Force Cast From Gossip"] = {
73967,
},
["Summon Hookshot Vehicle (Ground)"] = {
73969,
},
["Board Hookshot Vehicle"] = {
73970,
},
["Invocar proveditor Crepuscular"] = {
73971,
},
["Comprobar proveditor"] = {
73972,
},
["Marcador de posición de cartel"] = {
73973,
74144,
},
["Doncella de batalla Naz'jar"] = {
73974,
77565,
78264,
},
["Aliento vírico"] = {
73976,
93589,
},
["Bendición de Dadanga"] = {
73978,
},
["Búsqueda de artefactos"] = {
73979,
74642,
74643,
74644,
74645,
74646,
74647,
},
["[DND] Random Talk"] = {
73980,
73985,
},
["Sí"] = {
73982,
283978,
283985,
283996,
284008,
284043,
284045,
422093,
464027,
464028,
464029,
},
["No"] = {
73983,
283980,
283986,
283997,
284009,
284044,
284046,
422095,
464035,
464037,
464038,
},
["Adiestramiento mental"] = {
73984,
73996,
},
["Choque profundo"] = {
73987,
},
["Invocar espada Kor'kron"] = {
73988,
},
["El uniforme de bombalón supremo"] = {
73989,
},
["Flagelo Kor'kron"] = {
73990,
},
["Final Confrontation: On Interact - Summon"] = {
73991,
},
["Teleport to Road 01"] = {
73992,
},
["The Slave Pits: See Quest Invisibility 01"] = {
73993,
},
["Gol de campo"] = {
73994,
},
["Respuesta evasiva"] = {
73995,
},
["Ataque relámpago"] = {
73997,
74670,
74675,
155866,
179886,
179889,
179897,
185240,
185242,
190627,
190628,
236839,
238330,
238331,
238332,
238333,
},
["Carga ilegal"] = {
73998,
},
["Acciones tóxicas"] = {
73999,
},
["Descargar acciones tóxicas"] = {
74000,
},
["Disposición al combate"] = {
74001,
},
["Reducir"] = {
74003,
},
["No juegues con fuego"] = {
74004,
},
["Corriente de ingresos"] = {
74005,
},
["Final Confrontation: Trade Prince Gallywix - Revenue Stream - Visual"] = {
74006,
},
["¡Advertencia de abandono de la zona!"] = {
74007,
1242508,
},
["¡Contesta a la pregunta!"] = {
74008,
74009,
},
["Respuesta positiva correcta"] = {
74010,
},
["Respuesta positiva incorrecta"] = {
74011,
},
["Respuesta negativa correcta"] = {
74012,
},
["Respuesta negativa incorrecta"] = {
74013,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Effect"] = {
74014,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Master"] = {
74015,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Master"] = {
74016,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Effect"] = {
74017,
},
["Quitar mano de Fizzle"] = {
74024,
},
["Quest Phase 10"] = {
74025,
},
["Warchief's Emissary: Teleport & Bind to Orgrimmar"] = {
74029,
},
["Montar raptor"] = {
74030,
},
["Mensaje para Colmillosauro: Invocar raptor"] = {
74031,
},
["Mensaje para Colmillosauro: Aceptar misión"] = {
74032,
},
["Colocar cartel"] = {
74033,
74098,
},
["Motivado"] = {
74034,
197495,
257956,
334470,
},
["Invocar flujo de energía"] = {
74042,
82385,
90739,
},
["Energy Flux Visual"] = {
74043,
},
["Flujo de energía periódico"] = {
74044,
},
["Energy Flux Spawn Trigger"] = {
74047,
82377,
90741,
},
["Water Window Jump Through Visual"] = {
74048,
},
["Warchief's Emissary: Quest Accept"] = {
74049,
},
["Warchief's Emissary: Summon Captured Goblin 000"] = {
74050,
},
["Warchief's Emissary: Summon Captured Goblin 001"] = {
74051,
},
["Warchief's Emissary: Summon Captured Goblin 002"] = {
74052,
},
["Warchief's Emissary: Summon Captured Goblin 003"] = {
74053,
},
["Warchief's Emissary: Summon Captured Goblin 004"] = {
74054,
},
["Warchief's Emissary: Summon Captured Goblin 005"] = {
74055,
},
["Warchief's Emissary: Summon Captured Goblin 006"] = {
74056,
},
["Warchief's Emissary: Summon Captured Goblin 007"] = {
74057,
},
["Warchief's Emissary: Summon Captured Goblin 008"] = {
74058,
},
["Warchief's Emissary: Summon Captured Goblin 009"] = {
74059,
},
["Los ojos de Lycanthoth"] = {
74060,
},
["Miasma de terror"] = {
74061,
},
["Warchief's Emissary: Abandon Quest Check"] = {
74064,
},
["Warchief's Emissary: Despawn Captured Goblins"] = {
74065,
},
["¡Congelado!"] = {
74066,
},
["Tentáculo vs Samir"] = {
74067,
},
["Montar sobre tentáculo D"] = {
74068,
},
["Spawn Invisibility Aura"] = {
74069,
},
["Volcano: Fiery Boulder - South"] = {
74070,
},
["Volcano: Fiery Boulder - West"] = {
74072,
},
["Ojo atento del reclutador"] = {
74073,
},
["Succión de peste"] = {
74074,
},
["Incienso ardiente"] = {
74075,
435883,
},
["Volcano: Fiery Boulder - North"] = {
74076,
},
["Invocar espíritu de Lo'Gosh"] = {
74077,
74475,
},
["Invocar espíritu de Goldrinn"] = {
74078,
74474,
},
["Bendición elemental"] = {
74079,
75341,
},
["Validación del dios lobo"] = {
74083,
},
["Force Player to Summon Wolf God"] = {
74084,
},
["Volcano: Fiery Boulder - East"] = {
74085,
},
["Destruir alma"] = {
74086,
},
["Noquear recluta"] = {
74087,
},
["Llamar a recluta"] = {
74089,
},
["Matar a todos los jugadores"] = {
74090,
},
["Goldrinn Shrine is Overrun"] = {
74091,
},
["Fase de las Islas del Eco"] = {
74092,
},
["Phase - Quest Zone-Specific 16"] = {
74093,
},
["Phase - Quest Zone-Specific 17"] = {
74094,
},
["Phase - Quest Zone-Specific 18"] = {
74095,
},
["Phase - Quest Zone-Specific 19"] = {
74096,
},
["Phase - Quest Zone-Specific 20"] = {
74097,
},
["Invocar a ciudadano de Orgrimmar"] = {
74099,
},
["Life Savings: Teleport & Bind to the Lost Isles"] = {
74100,
},
["Volcanoth!: Quest Complete"] = {
74103,
},
["Vientos solares"] = {
74104,
74105,
74106,
74107,
74108,
74109,
309705,
309706,
425548,
425564,
425568,
},
["[DND] Create Motivateatron"] = {
74111,
},
["Volcanoth!: Quest Abandoned Bind"] = {
74113,
},
["Siguiendo"] = {
74114,
160757,
160760,
293039,
299719,
},
["Invocar cartel visual"] = {
74120,
74819,
},
["Tósigo debilitador"] = {
74121,
358447,
424614,
1295123,
1318893,
},
["Rocío corrosivo"] = {
74122,
81635,
81636,
87393,
},
["Creator Spell Test - Trigger 1"] = {
74124,
},
["Cosmetic - Purple Portal Glow"] = {
74127,
185040,
},
["Montar sobre tentáculo E"] = {
74130,
},
["Tentáculo vs Adarra"] = {
74131,
},
["Maestría"] = {
74132,
74226,
74238,
104338,
114585,
165485,
165535,
165824,
},
["Velo del cielo"] = {
74133,
74372,
74373,
79370,
},
["Lluvia astral"] = {
74134,
74135,
74365,
74366,
74370,
74371,
},
["Supernova"] = {
74136,
74137,
76670,
99112,
146815,
154135,
157980,
226739,
244598,
244601,
372373,
395196,
395199,
395201,
424139,
424140,
424146,
424180,
424376,
424377,
426015,
426016,
429162,
429164,
429169,
429170,
429171,
432957,
1232948,
1232973,
1232978,
1232986,
1253066,
1253069,
1253071,
},
["Invocar engendro de Arderos"] = {
74138,
},
["Montar sobre tentáculo F"] = {
74139,
},
["Tentáculo vs Mack"] = {
74140,
},
["Quest Invisibility Detection 123 KELP FOREST"] = {
74141,
},
["Alimentar a engendro de Arderos"] = {
74142,
},
["Pequeño aliento de llama grande"] = {
74143,
76665,
},
["Kelp Forest Quest Invisibility Detection 1"] = {
74145,
},
["Kelp Forest Quest Invisibility Detection 2"] = {
74146,
},
["Kelp Forest Quest Invisibility Detection 3"] = {
74147,
},
["Dar discurso"] = {
74148,
74219,
74222,
},
["Starry Sky Visual"] = {
74149,
},
["Hacer pompa"] = {
74151,
75746,
77825,
},
["Discurso dado"] = {
74154,
74155,
74156,
},
["Pata izquierda"] = {
74157,
},
["Górloc muerto"] = {
74158,
},
["Pata derecha"] = {
74159,
},
["Engendro de Arderos alimentado"] = {
74161,
},
["Robocarnicero cortando carne"] = {
74168,
},
["Cluster Cluck: Create Remote Control Fireworks"] = {
74171,
},
["Cluster Cluck: Character Force Cast From Gossip"] = {
74172,
},
["Desplegar Robocarnicero"] = {
74175,
},
["Invocar robocarnicero para cadáver"] = {
74176,
},
["Cluster Cluck: Remote Control Fireworks Visual"] = {
74177,
},
["Flamanza Crepuscular equipada"] = {
74180,
},
["Aletear"] = {
74183,
164862,
213327,
221186,
221188,
266934,
332710,
389119,
457306,
1214430,
1214472,
1248368,
1252575,
},
["Shoot Credit"] = {
74184,
},
["Disparar respuesta"] = {
74185,
},
["Esencia celestial superior"] = {
74186,
},
["Esencia celestial inferior"] = {
74187,
},
["Crear fragmento celestial"] = {
74188,
},
["Vitalidad terránea"] = {
74189,
},
["+7 en todas las estadísticas"] = {
74190,
},
["Estadísticas poderosas"] = {
74191,
},
["Poder inferior"] = {
74192,
},
["Invocar tanque"] = {
74203,
74204,
74205,
},
["[DND] Create Teleporter"] = {
74206,
},
["Perturbación elemental"] = {
74208,
},
["Reproducir discurso"] = {
74209,
},
["Fuerza excepcional"] = {
74212,
104390,
},
["Armadura poderosa"] = {
74214,
},
["Celeridad superior"] = {
74220,
74239,
104407,
104416,
},
["Cardicanto"] = {
74224,
74225,
},
["Crear objeto de robocarnicero"] = {
74227,
},
["Force Player to Create Butcherbot"] = {
74228,
},
["Nube cerebro"] = {
74233,
},
["Torrente de poder"] = {
74241,
74242,
},
["Surcar el viento"] = {
74243,
74244,
159535,
166812,
166841,
166842,
175362,
175367,
175368,
183480,
201372,
201376,
201381,
201394,
201435,
201447,
390586,
390783,
},
["Golpe crítico superior"] = {
74247,
74248,
},
["+8 en todas las estadísticas"] = {
74249,
},
["Estadísticas incomparables"] = {
74250,
},
["Paso del asesino"] = {
74252,
},
["Corredor de lava"] = {
74253,
},
["Maestría superior"] = {
74255,
},
["Recuperar artefacto"] = {
74257,
175470,
},
["Servidor liberado"] = {
74260,
},
["Reflejo exacto oeste"] = {
74261,
},
["Reflejo exacto este"] = {
74262,
},
["Reflejo exacto norte"] = {
74263,
},
["Mana Shield State Visual"] = {
74266,
},
["Disfraz del culto"] = {
74267,
92240,
},
["Rastrear cofres de arqueología"] = {
74268,
},
["Crisol de fuego"] = {
74269,
},
["En la Sala de la Agonía de Escarcha"] = {
74276,
},
["Aura de cohetes de tierra"] = {
74283,
},
["Aplicar aura de cohetes de tierra"] = {
74285,
74286,
},
["Aura de fuego"] = {
74287,
233958,
},
["Aura de tierra"] = {
74288,
},
["Adds State Visual"] = {
74289,
},
["Aura de aire"] = {
74290,
},
["Invocar bombardero GT"] = {
74291,
},
["Potenciación Crepuscular"] = {
74292,
86724,
373179,
},
["Validación de fuego"] = {
74293,
},
["Concha pulmoespiral"] = {
74298,
},
["Deflagración de imagen"] = {
74301,
},
["Reset all Elemental Auras"] = {
74303,
},
["Validación de tierra"] = {
74304,
},
["Validación de aire"] = {
74305,
},
["Tronchatanques"] = {
74307,
74749,
459627,
465865,
474061,
},
["Validación de agua"] = {
74308,
},
["Antorcha de Shandris"] = {
74309,
},
["GT Phase"] = {
74310,
},
["Cambio astral"] = {
74312,
108271,
263786,
292158,
},
["Impacto de cohete de tierra"] = {
74313,
},
["Invocar Ilusión del Ojo del Crepúsculo"] = {
74315,
},
["Astral Shift Explosion Visual"] = {
74331,
74333,
90443,
},
["Force Player to Summon Eye of Twilight"] = {
74334,
},
["Soy un gancho"] = {
74344,
182727,
},
["Seguido de cerca por Kristoff"] = {
74351,
},
["Alas de los malditos"] = {
74352,
},
["Familiar astral NE"] = {
74353,
},
["Familiar astral NO"] = {
74354,
},
["Llamada celestial"] = {
74355,
74362,
74364,
115948,
116094,
},
["Adds State Visual (orb)"] = {
74356,
},
["Detectar marcador de posición de cartel"] = {
74357,
74358,
},
["Kristoff cuelga de una cadena"] = {
74360,
},
["Invocar Val'kyr Periódico"] = {
74361,
},
["Familiar astral N"] = {
74363,
},
["Force Player to Summon Kristoff"] = {
74368,
},
["Haz de llamas"] = {
74369,
},
["Haz de agua"] = {
74375,
299749,
299800,
304221,
367557,
368149,
368172,
368308,
436053,
},
["Trigger Spell: Kristoff Escapes"] = {
74376,
},
["Force Player to Trigger Kristoff Escape"] = {
74377,
},
["Cancel Kristoff Aura"] = {
74378,
94522,
},
["Haz de relámpagos"] = {
74380,
80409,
145743,
145971,
258355,
258356,
},
["Astral Rain Controller Spell"] = {
74381,
},
["Mana Shield Controller Spell"] = {
74382,
},
["Astral Familiar Controller Spell"] = {
74383,
},
["Visión de espíritu"] = {
74385,
74391,
103691,
207507,
248865,
},
["Trance de espíritu"] = {
74386,
},
["Trigger Spell: Attacked by Ogre"] = {
74387,
},
["Trigger Spell: Discover Apocrypha"] = {
74388,
},
["Force Player to Trigger Ogre Comment"] = {
74389,
},
["Force Player to Trigger Apocrypha Comment"] = {
74390,
},
["Gota de lava"] = {
74394,
82641,
179192,
179193,
179197,
},
["Invocar Clamallamas"] = {
74398,
},
["Cosmetic - Balance of Nature Impact"] = {
74408,
},
["Sellar portal onírico"] = {
74409,
},
["Arena - Periodic Aura"] = {
74410,
},
["Campo de batalla - Atenuador"] = {
74411,
},
["Regreso de emergencia"] = {
74412,
75510,
75553,
},
["Capturar alma de Gordok"] = {
74415,
},
["Aplicar burbuja a sí mismo"] = {
74416,
},
["Invocar elemental de fuego enfurecido"] = {
74418,
},
["Cosmetic - Storm Cloud Base"] = {
74419,
},
["Lanzar misil"] = {
74420,
74421,
74422,
},
["Invocar elemental de tormenta enfurecido"] = {
74423,
74773,
},
["Force Cast Summon Raging Fire Elemental"] = {
74424,
},
["Cosmetic - Lightning Strike"] = {
74425,
221102,
},
["Hover - Force Animation"] = {
74426,
},
["Post-Sea Monster Phase Binding"] = {
74427,
},
["Cosmetic - Ready Spell Directed State (Nature)"] = {
74428,
},
["Mack Bubble"] = {
74432,
},
["Transformar en vitela de encantamiento"] = {
74433,
},
["Invocar burbuja de Mack"] = {
74435,
},
["Ragnaros"] = {
74436,
},
["Forcecast Summon Ragnaros"] = {
74437,
},
["Samir Bubble"] = {
74442,
},
["Invocar a Samir"] = {
74443,
},
["Cancelar aura potenciada"] = {
74444,
},
["Llevar Val'kyr"] = {
74445,
},
["Ysondre Invisibility Detection 1"] = {
74447,
},
["Burbuja de Adarrah"] = {
74448,
},
["Invocar a Adarrah"] = {
74449,
86751,
},
["Crear toga de recluta"] = {
74451,
88001,
},
["Baliza de llamas"] = {
74453,
},
["Escudo de poder XL-1"] = {
74458,
},
["Briny Ripper Quest Invisibility Detection 4567"] = {
74459,
},
["Uninteractable Aura"] = {
74460,
},
["[DND] Boom"] = {
74461,
74463,
},
["Invis Soldiers"] = {
74462,
},
["Temblor de cámara"] = {
74464,
94955,
101106,
220434,
244340,
244341,
252041,
253224,
254270,
254272,
254952,
268949,
1277928,
1295013,
},
["Invocar rocas en caída"] = {
74465,
74545,
},
["Invisibilidad de elemental de fuego enfurecido"] = {
74466,
},
["Detectar invisibilidad de elemental de fuego enfurecido"] = {
74467,
},
["Lightning Rod Aura 01"] = {
74468,
},
["Lightning Rod Aura 02"] = {
74469,
},
["Paquete de paracaídas"] = {
74471,
91835,
94210,
130888,
},
["Miedo guardián"] = {
74472,
},
["Hablar"] = {
74473,
74548,
74549,
74913,
75234,
85192,
86781,
149738,
205580,
205581,
205582,
205584,
205585,
274798,
286065,
286140,
286247,
286249,
286250,
308215,
325998,
355114,
449846,
449870,
449872,
449972,
461362,
1216447,
1216448,
1250558,
},
["Invis Adarrah"] = {
74476,
},
["Invis Samir"] = {
74477,
},
["Invis Mack"] = {
74478,
},
["Quest Invisibility Detection 4567"] = {
74480,
},
["Ver a Adarrah"] = {
74481,
},
["Ver a Mack"] = {
74482,
},
["Ver a Samir CAVE"] = {
74483,
},
["Ver a soldados"] = {
74484,
},
["Transformación de cristal"] = {
74485,
},
["Transmitir mensaje de cristal"] = {
74486,
},
["Force Coilshell Sifter"] = {
74489,
},
["Mensajero del día del Juicio Final"] = {
74491,
81712,
81718,
81719,
81721,
81723,
81726,
81727,
81728,
81729,
81731,
81732,
81733,
81734,
81735,
81736,
81737,
81738,
81739,
81740,
81741,
86619,
},
["Canal de trenza verde"] = {
74492,
1227041,
},
["Cuero salvaje"] = {
74493,
84950,
},
["Trance"] = {
74494,
1240179,
1332072,
1332073,
},
["MultiAttack Test"] = {
74499,
},
["Tácticas brillantes"] = {
74501,
74719,
},
["Marca enervante"] = {
74502,
74505,
},
["Amparo de general cirujano"] = {
74503,
},
["Val'kyr Carry (CAN CAST CHECK)"] = {
74506,
},
["Poderío succionado"] = {
74507,
},
["Mirando a canal"] = {
74508,
116351,
},
["Ola repelente"] = {
74509,
},
["Invocar clon"] = {
74511,
91538,
93976,
94243,
94273,
94537,
94573,
97244,
97631,
98068,
98572,
99810,
99872,
102494,
105973,
146727,
171732,
207668,
429713,
452115,
1220968,
1224778,
},
["Alimentar con bayas"] = {
74513,
},
["Localizar infiltrado"] = {
74514,
},
["Forcecast Spot Infiltrator"] = {
74515,
},
["Ilustre gran maestro minero"] = {
74518,
},
["Ilustre gran maestro herborista"] = {
74520,
},
["Ilustre gran maestro desollador"] = {
74523,
},
["Fundir pirita"] = {
74529,
},
["Fundir elementium"] = {
74530,
},
["Explosión Crepuscular"] = {
74533,
76192,
76194,
78121,
82723,
86369,
86371,
87947,
89280,
99148,
99393,
104504,
107583,
294707,
295667,
295738,
295895,
295896,
300657,
300681,
302386,
},
["Invocar cebo abismal"] = {
74534,
},
["Hyjal ardiendo"] = {
74535,
},
["Cuerda de cebo abismal"] = {
74536,
},
["Colmillos con la punta envenenada"] = {
74538,
126634,
126636,
129462,
},
["Abyssal Ray Trigger"] = {
74539,
},
["Abyssal Ray Trigger Aura"] = {
74540,
},
["Tajo dentado"] = {
74542,
87395,
128051,
131203,
143327,
143328,
145370,
145381,
155701,
172366,
218506,
270463,
277517,
277518,
450176,
451246,
1258207,
},
["Flamestrike Ground Aura"] = {
74543,
},
["Veneno abrasador"] = {
74544,
74547,
},
["Aletas hidrodinámicas"] = {
74546,
},
["Explosión enorme"] = {
74550,
},
["Invocar brasal ardiente"] = {
74551,
},
["Invocar elemental de roca"] = {
74552,
},
["Venda de seda de ascuas"] = {
74556,
},
["Venda de seda de ascuas gruesa"] = {
74557,
},
["Venda de campo: seda de ascuas densa"] = {
74558,
},
["Ilustre gran maestro de primeros auxilios"] = {
74560,
},
["Invocar espíritu de agua"] = {
74561,
},
["Combustión ígnea"] = {
74562,
74607,
74610,
},
["'Invocar árbol"] = {
74565,
},
["Marca de combustión"] = {
74567,
},
["Cuerda de cebo abismal, agarrado por detrás"] = {
74570,
},
["Bendición de Ysondre"] = {
74572,
},
["Asiento, comenzar atrás"] = {
74573,
},
["Forcecast Abyssal Ride"] = {
74574,
},
["Descarga de pesadilla"] = {
74578,
},
["Forcecast Ride Rope"] = {
74580,
},
["Crisis de identidad"] = {
74589,
},
["Deflagración, Naturaleza (3.0)"] = {
74605,
},
["Invocar caballito de mar abisal"] = {
74609,
},
["Twilight Sermon Horde Start Event"] = {
74611,
},
["Twilight Sermon Alliance Start Event"] = {
74614,
},
["Llamas Crepusculares"] = {
74616,
75466,
75473,
75931,
75932,
75938,
75939,
86199,
86228,
86585,
95822,
105572,
105579,
105580,
105605,
105607,
105610,
105611,
105612,
105613,
105614,
105615,
105652,
105653,
105654,
105655,
105656,
105657,
105659,
105661,
105662,
105663,
105700,
105703,
105705,
105817,
108049,
108050,
108051,
108053,
108076,
109681,
109682,
109703,
109704,
302387,
302388,
302390,
},
["Llama azul"] = {
74617,
190596,
267209,
},
["Al rescate"] = {
74618,
74654,
75140,
155123,
},
["Summon Abyssal Everything"] = {
74619,
},
["Durak's Shield Visual"] = {
74621,
},
["Forcecast Abyssal Ride Rope"] = {
74628,
},
["Combustion Periodic"] = {
74629,
},
["Flame Ring Visual"] = {
74632,
},
["Asedio terrestre"] = {
74634,
74636,
},
["Golpe de meteorito"] = {
74637,
74641,
74648,
74712,
74713,
74717,
74718,
98500,
98517,
171017,
171018,
171152,
171154,
171156,
},
["Invocar asedio terrestre"] = {
74639,
},
["Ground Siege Summon Trigger"] = {
74640,
},
["Saltar hacia delante"] = {
74652,
},
["Teletransporte al Colosal Este"] = {
74655,
},
["Teletransportar de vuelta al Reposo de la Soñadora"] = {
74656,
},
["Durak's Shield Channel"] = {
74662,
},
["Llevando a un cervato"] = {
74663,
},
["Cervato herido rescatado o muerto"] = {
74664,
},
["Cuerda de cebo abismal, bien agarrado"] = {
74665,
},
["Cuerda de cebo abismal, agarrado por arriba"] = {
74666,
},
["Durak's Shield Transform Stage2"] = {
74667,
},
["Blitz Summon Trigger"] = {
74668,
},
["Invocar Ataque relámpago"] = {
74669,
},
["Speed Check"] = {
74671,
},
["Éxito del evento"] = {
74672,
},
["Fallo del evento"] = {
74673,
},
["Convocar hipogrifo salvaje"] = {
74674,
},
["Soy un farol"] = {
74676,
},
["Ataduras de Tyrus"] = {
74677,
74678,
},
["Hold Tight Warning (Speed)"] = {
74679,
},
["Canalizar flujo"] = {
74697,
},
["Malicia de Modgud"] = {
74699,
90170,
},
["Port Back to Abyssal Ledge"] = {
74700,
},
["Summon Erunak Rescue"] = {
74701,
},
["Forcecast Erunak Rescue"] = {
74702,
},
["Forcecast Abyssal Lure"] = {
74704,
},
["Invis Special Soldier"] = {
74705,
},
["Ver a soldado especial"] = {
74706,
},
["Quest Invisibility Detection 45678"] = {
74708,
},
["Force Cast Huge Explosion"] = {
74710,
},
["Cuerda de cebo abismal, conectando las manos"] = {
74711,
},
["Cuerno Negro convencido"] = {
74722,
},
["Invocar chispas libres"] = {
74723,
},
["Invocar furtivo de la Horda"] = {
74727,
},
["Force Player to Summon Horde Poacher"] = {
74728,
},
["Lamento frondoso"] = {
74729,
74737,
},
["Invocar draco esmeralda"] = {
74730,
75638,
},
["Asiento, mantener atrás"] = {
74731,
},
["Forcecast - Summon Unbound Flamesparks"] = {
74732,
},
["Asiento, nadar a la izquierda"] = {
74733,
},
["Asiento, nadar a la derecha"] = {
74734,
},
["Gnomoconfianza"] = {
74735,
},
["Aliento de draco Natoviento"] = {
74736,
},
["Convocar fuego fatuo salvaje"] = {
74738,
},
["¡Agárrate fuerte!"] = {
74739,
86332,
},
["Girar a la izquierda"] = {
74740,
75409,
193392,
259933,
271602,
},
["Girar a la derecha"] = {
74741,
75411,
193393,
259944,
271601,
1233906,
1239713,
},
["Asiento, nado atrás"] = {
74743,
},
["Forcecast Ride Seat, Behind Swimming"] = {
74748,
},
["Convocar antárbol"] = {
74756,
},
["Pollard AOE Kill Credit"] = {
74757,
},
["Rastrear rotación"] = {
74758,
138525,
},
["Botella de grog"] = {
74759,
75541,
75542,
},
["Señor del infierno subyugado"] = {
74760,
},
["Cancel Pollard See Invis"] = {
74761,
},
["Subyugar"] = {
74763,
116838,
126261,
151697,
212773,
250592,
258854,
262976,
262977,
263344,
263362,
275300,
308179,
315257,
341867,
418711,
423256,
434722,
434723,
1250040,
1270556,
},
["Bomba de radiación"] = {
74764,
},
["Evento de velocidad"] = {
74765,
},
["Gran flecha azul"] = {
74767,
80185,
87864,
},
["Corte Crepuscular"] = {
74768,
74769,
103362,
103363,
103526,
},
["Left Check"] = {
74770,
},
["Right Check"] = {
74771,
},
["Explosión de tormenta"] = {
74772,
85979,
85980,
147056,
220378,
220379,
220384,
278080,
319930,
375459,
388433,
390287,
392381,
394802,
395531,
395831,
400382,
436249,
436251,
436252,
470466,
},
["Force Cast Summon Raging Storm Elemental"] = {
74774,
},
["Estado de fragmento de estrella"] = {
74780,
},
["Grito ralentizante"] = {
74781,
},
["Shallow's End Invisibility Detection 1"] = {
74783,
},
["Lanzamiento de llave"] = {
74785,
315101,
},
["Detonación de suelo y lava"] = {
74787,
},
["Anillo de fuego"] = {
74788,
74825,
119541,
119544,
119549,
119567,
119573,
119590,
353082,
353084,
353102,
353103,
},
["GT Over Phase"] = {
74789,
},
["Choque estelar"] = {
74791,
},
["Pérdida de agarre"] = {
74794,
},
["Marca de Consumo"] = {
74795,
},
["Bomba de pintura"] = {
74797,
},
["[DND] Quest Credit"] = {
74801,
75389,
96830,
96944,
97371,
97507,
97508,
97738,
97813,
120324,
120875,
412719,
},
["Consumption Periodic"] = {
74803,
},
["Invocar a Verinias"] = {
74804,
},
["Verinias Visual Transform"] = {
74805,
},
["Aliento oscuro"] = {
74806,
248301,
248302,
252769,
252770,
254074,
254075,
1294280,
},
["Reino Crepuscular"] = {
74807,
},
["Fase Crepuscular"] = {
74808,
},
["Invocar portal Crepuscular"] = {
74809,
86287,
86288,
86289,
},
["Dejar Reino Crepuscular"] = {
74812,
},
["Invocar ciudadano de Ventormenta"] = {
74820,
},
["Corporalidad"] = {
74826,
74827,
74828,
74829,
74830,
74831,
74832,
74833,
74834,
74835,
74836,
},
["Mal de Modgud"] = {
74837,
},
["Hora del odio"] = {
74840,
},
["Forcecast Hate"] = {
74841,
},
["Sobretodo de Gnomeregan"] = {
74842,
},
["Summon Vashj'ir Fathom-Stalker"] = {
74843,
},
["Summon Naga AICast"] = {
74844,
},
["Invocar aura de naga"] = {
74845,
74995,
},
["Sobretodo de Orgrimmar"] = {
74847,
},
["Phase Shift 2: Intro Cave"] = {
74848,
},
["Phase Shift 3: Intro Cave"] = {
74849,
},
["Phase Shift 1: Intro Cave"] = {
74850,
},
["Aura de Ciclón de fuego"] = {
74851,
},
["Hipogrifo llameante"] = {
74854,
74855,
74856,
},
["Forcecast Phase Shift 3: Intro Cave"] = {
74857,
},
["Forcecast Phase Shift 2: Intro Cave"] = {
74858,
},
["Invocar skardyn"] = {
74859,
428281,
453049,
453054,
453259,
},
["Summon Vashj'ir Fathom-Stalker (for NPC)"] = {
74861,
},
["Tyrus Cuerno Negro está cautivo"] = {
74862,
},
["Favor de los loa"] = {
74865,
75169,
285974,
},
["Cadenas de Fandral"] = {
74866,
76236,
},
["Enslave Gronn Cosmetic"] = {
74867,
74884,
456859,
},
["Invocar a Polard"] = {
74874,
},
["Aplicar burbuja a Polard"] = {
74877,
},
["Pollard Bind Sight Aura"] = {
74879,
},
["Liberar a Tyrus Cuerno Negro de sus ataduras"] = {
74882,
},
["Cuerno Negro se libera"] = {
74883,
},
["Ligar visión a Polard"] = {
74886,
},
["Trigger Murloc"] = {
74889,
76890,
},
["Estatua instantánea"] = {
74890,
75055,
75058,
75731,
},
["Player Summon Pollard Aura"] = {
74891,
},
["Forcecast Summon Blackhorn"] = {
74892,
},
["Invocar a naga Polard"] = {
74893,
},
["Invocar a Fandral"] = {
74894,
},
["Forcecast Summon Fandral"] = {
74895,
},
["Montar sobre naga"] = {
74896,
75035,
},
["Cancel Zone Aura"] = {
74897,
},
["A Goblin In Shark's Clothing: On 50 Pct Health Boss Emote to Controller"] = {
74899,
},
["Emote - Attack Unarmed"] = {
74900,
100853,
},
["Arrastrar naga muerto"] = {
74901,
},
["Punting Season: Elemental Knockback"] = {
74902,
},
["Armonizar"] = {
74903,
457072,
457101,
465360,
468644,
1245447,
1245926,
},
["Coger rana de Sen'jin"] = {
74904,
74905,
},
["Falange personal"] = {
74908,
74914,
223584,
},
["Golpes de refilón"] = {
74909,
},
["Soy una escalera"] = {
74915,
},
["Final Confrontation: Quest Complete"] = {
74916,
},
["Estado de rana espía"] = {
74917,
},
["Rinoceronte blanco lanudo"] = {
74918,
},
["Escalaárboles"] = {
74920,
97363,
97427,
},
["Trepar"] = {
74922,
93483,
240575,
259945,
263717,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
443051,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1297639,
},
["Warchief's Emissary: Character Force Cast From Gossip"] = {
74924,
},
["[DND] Bat Transform"] = {
74929,
},
["Escudo de Luz"] = {
74930,
74938,
76573,
80747,
83697,
83698,
150762,
192018,
192022,
192035,
228162,
228270,
228272,
249711,
},
["[DND] Tiger Transform"] = {
74931,
},
["Escarchizo gélido"] = {
74932,
},
["¡Inspiración!"] = {
74934,
},
["¡Incitación!"] = {
74935,
},
["¡Complacer!"] = {
74937,
},
["Frigid Frostling Frigid Aura"] = {
74939,
},
["Climb Tree Seat 01"] = {
74940,
},
["Tromba de flechas incendiarias"] = {
74945,
},
["Flame Arrow Barrage Periodic Trigger"] = {
74946,
},
["Dimitir"] = {
74947,
},
["Discurso Crepuscular"] = {
74948,
},
["Remove Climbing Tree Aura"] = {
74949,
97364,
},
["Frigid Frostling Infrigidate Aura"] = {
74957,
},
["Refrigerar"] = {
74960,
232226,
},
["Inspiración"] = {
74961,
150697,
178690,
178694,
190495,
215962,
227098,
227099,
313388,
320105,
343591,
358837,
361950,
390676,
390677,
},
["Loco"] = {
74962,
},
["Divisividad"] = {
74963,
},
["Madeja de paño de seda de ascuas"] = {
74964,
},
["[DND] Summon Crab"] = {
74965,
},
["Marcar"] = {
74966,
98073,
110166,
114391,
120510,
120602,
120603,
133482,
144353,
149505,
149506,
149507,
149508,
149509,
155683,
159713,
166339,
171579,
187976,
190305,
190320,
191491,
191922,
192080,
192137,
193182,
193438,
194156,
194254,
194276,
194309,
194460,
194502,
194893,
194928,
195438,
195554,
195790,
195840,
197004,
197085,
197086,
197236,
197351,
197768,
198264,
198302,
198328,
198366,
198556,
198561,
198568,
198579,
198584,
199029,
199106,
199487,
199893,
199908,
199964,
200231,
201306,
201388,
203290,
206791,
209369,
209670,
210090,
210190,
210243,
210740,
210741,
212607,
212715,
214043,
214823,
218222,
218248,
218528,
218586,
219105,
219431,
220545,
220853,
221271,
225647,
225672,
233800,
234087,
237745,
239506,
239509,
239510,
239983,
240182,
241448,
241685,
241686,
242744,
243927,
243938,
244008,
244110,
244344,
244744,
244870,
244905,
245511,
245901,
246572,
246732,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251209,
251268,
251489,
251507,
252292,
253958,
254056,
254057,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
256029,
256045,
256131,
256463,
256648,
257064,
257203,
258005,
258164,
258716,
258991,
259030,
259063,
259166,
259262,
259460,
259465,
259657,
259775,
260453,
261532,
261980,
262186,
262345,
263091,
263195,
263283,
263565,
263580,
263965,
263966,
264413,
266917,
267826,
268228,
268238,
268354,
268386,
268457,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
278166,
278228,
279528,
281968,
281969,
281970,
281971,
282148,
283212,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
287625,
290077,
290078,
290079,
290080,
291321,
292193,
292647,
292960,
294207,
294447,
294531,
295994,
296109,
298003,
299097,
299270,
299786,
299787,
300520,
300521,
300837,
300930,
305354,
305355,
305511,
305520,
306491,
306496,
306497,
306522,
306570,
306612,
307900,
308563,
308918,
309691,
310009,
310342,
311602,
311645,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
311954,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
318422,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
333013,
333036,
334088,
335281,
335380,
335385,
335386,
336132,
336466,
343586,
343587,
343639,
360234,
360238,
364508,
364559,
364712,
364877,
365447,
385338,
388543,
392267,
398924,
405913,
430917,
430940,
433512,
445793,
449914,
463116,
463117,
463118,
463119,
463120,
463121,
463122,
463123,
463124,
463126,
463127,
463128,
466589,
470688,
1225396,
1225439,
1230307,
1233774,
1238784,
1246133,
1256927,
1321643,
},
["Generic Mod Aura Vision - Quest Zone-Specific 01"] = {
74967,
},
["Generic Mod Aura Vision - Quest Zone-Specific 02"] = {
74968,
},
["Invocar rana armonizada"] = {
74970,
},
["Estado de alerta roja"] = {
74971,
},
["Brumagrís"] = {
74972,
},
["Bajar"] = {
74974,
75070,
240576,
259715,
303871,
},
["Tirón de bolso"] = {
74975,
},
["Rugido desorientador"] = {
74976,
377707,
},
["¡Ranas fuera!"] = {
74977,
},
["Echo Isles: Unlearned Spy Frog Taxi"] = {
74978,
},
["Invisibilidad de rana espía"] = {
74980,
},
["Hojas dobles"] = {
74981,
},
["See Spy Frog Invisibility"] = {
74982,
},
["Mirada petrificante"] = {
74983,
86581,
86676,
133769,
133770,
133772,
140248,
200429,
200431,
257626,
257628,
258390,
263841,
270410,
373521,
374719,
392425,
392432,
461886,
461891,
},
["Pisotón poderoso"] = {
74984,
136855,
147638,
147641,
206355,
216000,
227363,
227586,
228669,
228670,
296691,
322740,
382832,
434761,
449922,
454523,
1236559,
1236560,
1242270,
},
["Subdue Naga - TRIGGERED"] = {
74988,
},
["Invocar ancestro Plumaluna"] = {
74989,
},
["Force Player to Summon Ancient"] = {
74991,
},
["Invocar trol temible"] = {
74992,
},
["Colocar Tótem Nexo Terrestre modificado"] = {
74994,
},
["Invocar cangrejo de arena blanco"] = {
74997,
},
["Elegir arma"] = {
75000,
},
["Carga con salto"] = {
75002,
80585,
121190,
131942,
160072,
200396,
237564,
244991,
1306782,
},
["Invocar anguila Dientepincho"] = {
75003,
},
["Pellizco"] = {
75004,
120468,
214053,
217394,
222180,
243563,
256065,
259462,
297584,
389255,
468672,
468677,
472323,
},
["Subyugar naga"] = {
75005,
},
["Invocar trol temible 2"] = {
75006,
},
["Sobrecargado"] = {
75007,
75198,
79482,
116989,
117204,
117220,
117228,
130636,
167817,
168088,
206057,
211970,
231249,
239661,
288251,
308762,
338744,
338756,
353464,
392055,
392128,
396827,
405827,
414197,
419254,
453267,
453285,
453289,
453302,
453303,
1216544,
1223114,
1223165,
1243947,
},
["Invocar cangrejo de arena jefe"] = {
75009,
},
["Saminbo's Totem Kill Credit"] = {
75010,
},
["Excavar Tótem de Sambino"] = {
75013,
},
["Aullido de locura"] = {
75014,
},
["Maldición de las Sombras"] = {
75015,
284256,
},
["Suelo mancillado"] = {
75016,
117986,
117988,
117989,
118091,
143959,
143960,
143961,
144357,
237710,
237715,
306726,
306750,
306752,
306828,
314565,
},
["Marioneta de Zalazane"] = {
75018,
75496,
},
["Cólera del Crepúsculo"] = {
75019,
75020,
},
["Mirada prismática"] = {
75021,
},
["Soy un trampolín"] = {
75022,
},
["Carga de llamas"] = {
75024,
75025,
170061,
170063,
170067,
170068,
174873,
174874,
174875,
174876,
248368,
248369,
428564,
428566,
},
["Efecto de entrada de Bwonsamdi"] = {
75028,
},
["Force Player Ride Naga"] = {
75030,
},
["Tótem modificado cercano"] = {
75036,
},
["Forceitem Random Earth Totem"] = {
75037,
},
["Tiki Warrior Glow Visual"] = {
75041,
},
["Tiki Warrior Activate Effect"] = {
75053,
},
["Corrupción sombría"] = {
75054,
},
["Embate empalador"] = {
75056,
75057,
199026,
358623,
358627,
358630,
358631,
},
["Enfoque crítico"] = {
75060,
191328,
215107,
372013,
},
["Sabor a corrupción"] = {
75061,
},
["División Crepuscular"] = {
75063,
},
["Tirar de riendas"] = {
75067,
},
["Efecto de Fijar"] = {
75071,
},
["Marca inferno"] = {
75072,
},
["Voluntario"] = {
75076,
},
["Calor ardiente"] = {
75077,
75083,
77768,
82301,
92934,
369006,
421639,
},
["Favor de Bwonsamdi"] = {
75080,
272122,
277237,
278296,
284446,
284568,
285981,
288189,
289169,
290373,
},
["Tambores de guerra de Vol'jin"] = {
75082,
75102,
},
["Boon of Bwonsamdi - Force Cast"] = {
75085,
},
["Forceitem Sambino's Earthbind Totem"] = {
75087,
},
["Colocar tótem Garra de piedra modificado"] = {
75089,
},
["Colocar tótem Fuerza de la tierra modificado"] = {
75090,
},
["Colocar tótem Piel de piedra modificado"] = {
75091,
},
["Efectos de Escalaárboles"] = {
75092,
},
["Forceitem Sambino's Stoneclaw Totem"] = {
75093,
},
["Forceitem Sambino's Stoneskin Totem"] = {
75094,
},
["Forceitem Sambino's Strength of Earth Totem"] = {
75095,
},
["Invocar espíritu del trueno"] = {
75096,
},
["Waltz Right In: Mook Disguise"] = {
75098,
},
["Escudo de Zalazane"] = {
75099,
75223,
75497,
},
["Vórtice de Toshe"] = {
75104,
},
["Restos de Zalazane"] = {
75105,
},
["Invocar a Bwonsamdi"] = {
75108,
244684,
254165,
272644,
},
["Toshe's Vortex Trigger"] = {
75109,
},
["Coche teledirigido (azul) Mirar y Pacificar"] = {
75110,
},
["Mando de coche de carreras triturador azul"] = {
75111,
},
["Invocar vórtice de Toshe"] = {
75112,
},
["Salto de oso"] = {
75119,
},
["Life of the Party: PC - Bubbly"] = {
75122,
},
["Life of the Party: PC - Dance"] = {
75123,
},
["Life of the Party: PC - Hors D'Oeuvres"] = {
75124,
},
["Tormenta de hojas"] = {
75125,
75126,
93372,
93373,
125301,
125310,
125312,
125325,
125327,
164878,
166748,
166849,
173751,
173757,
175194,
175195,
358496,
358501,
},
["Matar jugadores de la Agonía de Escarcha"] = {
75127,
},
["Kezan Citizen on Bleachers: Throw Kaja'Cola Can"] = {
75133,
},
["Robot cohete de cuerda azul"] = {
75134,
},
["Muñeca de trapo azul diminuta"] = {
75135,
},
["Portal etéreo"] = {
75136,
},
["Lanzar oso"] = {
75139,
97395,
387944,
},
["Sueño del Muro Celeste"] = {
75141,
},
["Sueño de Infralar"] = {
75142,
},
["Sueño de Hyjal"] = {
75144,
},
["Sueño de Ragnaros"] = {
75145,
},
["Sueño de Azshara"] = {
75146,
},
["Espíritu del tigre"] = {
75147,
},
["Red de seda de ascuas"] = {
75148,
75247,
},
["Hilo de hechizo fantasmal"] = {
75149,
75255,
},
["Hilo de hechizo encantado fantasmal"] = {
75150,
75310,
},
["Hilo de hechizo encantado"] = {
75151,
75250,
},
["Hilo de hechizo encantado potente"] = {
75152,
75309,
},
["Explosión de esporas"] = {
75153,
172728,
},
["Ilustre gran maestro sastre"] = {
75157,
},
["Destripamiento sangriento"] = {
75160,
},
["Arañazo giratorio"] = {
75161,
},
["Spirit of the Tiger Aura"] = {
75165,
},
["Spirit of the Tiger Aura (Rider)"] = {
75166,
},
["Cancelar Espíritu del tigre"] = {
75167,
},
["Sudario de la matriarca"] = {
75179,
},
["Detectar QZS 3"] = {
75180,
},
["Invocar a Zen'tabra"] = {
75181,
142430,
212691,
},
["Force Cast Summon Zen'tabra"] = {
75182,
},
["Desenvolver paño de seda de ascuas"] = {
75183,
},
["Zen'tabra Cue"] = {
75185,
},
["Force Cast Spirit of the Tiger"] = {
75186,
},
["Invocar matriarca tigresa"] = {
75187,
},
["Force Cast Summon Tiger Matriarch"] = {
75188,
},
["Montar sobre tortuga marina"] = {
75189,
},
["Ping Zen'tabra"] = {
75195,
},
["Force Cast Ping Zen'tabra"] = {
75196,
},
["Zen'tabra Credit"] = {
75197,
},
["Desaparición de tortuga"] = {
75200,
},
["Divisor de llamas"] = {
75206,
},
["Caballito de mar de Vashj'ir"] = {
75207,
},
["Crear caja de tabardo"] = {
75209,
},
["Erunak's Meatstick Visual"] = {
75210,
},
["Acendramiento"] = {
75211,
87373,
},
["Controller Summon Zen'tabra Trigger"] = {
75212,
},
["Boss Emote & No Summon Aura"] = {
75213,
},
["Tiki Mask Visual 01"] = {
75214,
75228,
},
["[DND] Travel Transform"] = {
75216,
},
["Sonido de barrita de carne seca de Erunak"] = {
75217,
},
["Invocación de llamas"] = {
75218,
75222,
75232,
75233,
93777,
93778,
93779,
},
["Tiki Mask Visual 02"] = {
75219,
75229,
},
["Tiki Mask Visual 03"] = {
75220,
75230,
},
["Rango detectado de modificación aumentado"] = {
75224,
76651,
},
["Invocación de llama de las Sombras"] = {
75225,
448013,
448028,
},
["Love Heart - Generic"] = {
75226,
176795,
},
["Invocar jabalí de fuego"] = {
75227,
},
["Llama de las Sombras invocada"] = {
75235,
},
["Transformación de barrita de carne seca"] = {
75236,
},
["Nova de llama de las sombras"] = {
75238,
},
["Snuffle Cue"] = {
75239,
},
["Pisotón retumbante"] = {
75241,
360213,
470025,
473689,
},
["Puñetazo de roca"] = {
75242,
263622,
},
["Phase - Quest Zone-Specific 9 - Emerald Dream"] = {
75243,
},
["Tajo"] = {
75244,
130524,
132966,
158083,
168383,
168598,
170371,
185497,
189067,
260058,
261044,
290434,
290755,
294183,
298580,
341889,
341931,
357082,
387238,
392465,
395028,
406765,
428679,
431147,
455148,
1215092,
1217079,
1223617,
1236626,
1253926,
1253941,
1253959,
1253964,
1254039,
1323252,
1328940,
1332548,
},
["Descarga de las Sombras ardiente"] = {
75245,
75246,
},
["Cinturón sedamuerte"] = {
75248,
},
["Brazales sedamuerte"] = {
75249,
},
["Sobrehombros sedamuerte"] = {
75251,
},
["Botas sedamuerte"] = {
75252,
},
["Guantes sedamuerte"] = {
75253,
},
["Leotardos sedamuerte"] = {
75254,
},
["Capucha sedamuerte"] = {
75256,
},
["Toga sedamuerte"] = {
75257,
},
["Cinturón de remiendos espirituales"] = {
75258,
},
["Brazales de remiendos espirituales"] = {
75259,
},
["Sobrehombros de remiendos espirituales"] = {
75260,
},
["Botas de remiendos espirituales"] = {
75261,
},
["Guantes de remiendos espirituales"] = {
75262,
},
["Leotardos de remiendos espirituales"] = {
75263,
},
["Bolsa de seda de ascuas"] = {
75264,
},
["Bolsa de otro mundo"] = {
75265,
},
["Capucha de remiendos espirituales"] = {
75266,
},
["Toga de remiendos espirituales"] = {
75267,
},
["Bolsa de expedición de Hyjal"] = {
75268,
},
["Cinturón de tejido de fuego sañoso"] = {
75269,
},
["Brazales de seda de ascuas sañosa"] = {
75270,
},
["Flagelo devastador"] = {
75271,
1312026,
},
["Crepúsculo acuoso"] = {
75274,
75317,
75318,
104534,
104537,
},
["Turtle Timer Aura"] = {
75276,
},
["Turtle Timer Expired"] = {
75277,
},
["Invocar tiburón"] = {
75278,
196950,
278136,
},
["Atacar a tortuga"] = {
75279,
},
["Red Radiation Large"] = {
75280,
},
["Summon Turtle Death Bunny"] = {
75281,
},
["Montar sobre tiburón"] = {
75282,
},
["Sangre de tortuga"] = {
75283,
},
["Summon Vashj'ir Fathom-Stalker (for QGs)"] = {
75284,
},
["Area Remove Phase 3 and Invis 3"] = {
75286,
},
["Vestido de seda de ascuas negro"] = {
75288,
},
["Chistera de la alta sociedad"] = {
75289,
},
["Brazales de tejido de fuego sañoso"] = {
75290,
},
["Sobrehombros de seda de ascuas sañosa"] = {
75291,
},
["Sobrehombros de tejido de fuego sañoso"] = {
75292,
},
["Cinturón de seda de ascuas sañosa"] = {
75293,
},
["Botas de tejido de fuego sañoso"] = {
75294,
},
["Guantes de seda de ascuas sañosa"] = {
75295,
},
["Guantes de tejido de fuego sañoso"] = {
75296,
},
["Botas de seda de ascuas sañosa"] = {
75297,
},
["Cinturón de las profundidades"] = {
75298,
},
["Cinturón sin sueños"] = {
75299,
},
["Calzones de pesadillas recompuestas"] = {
75300,
},
["Bombachos soplallamas"] = {
75301,
},
["Pantalones de tejido de fuego sañoso"] = {
75302,
},
["Toga de tejido de fuego sañoso"] = {
75303,
},
["Capucha de tejido de fuego sañoso"] = {
75304,
},
["Toga de seda de ascuas sañosa"] = {
75305,
},
["Capucha de seda de ascuas sañosa"] = {
75306,
},
["Pantalones de seda de ascuas sañosa"] = {
75307,
},
["Bolsa ilusionaria"] = {
75308,
},
["Tsunami"] = {
75311,
76045,
76560,
76567,
89183,
},
["Derribo de tsunami"] = {
75312,
},
["Golpear el gong ritual"] = {
75313,
},
["Omen Event Credit"] = {
75319,
},
["Llama de Valiona"] = {
75321,
},
["Himno resonante"] = {
75322,
75323,
},
["Targeted Remove from Phase 3"] = {
75324,
},
["Two If By Boat: Force Cast from Gossip - Horde"] = {
75325,
},
["Two If By Boat: Force Cast from Gossip - Alliance"] = {
75326,
},
["Voz de los espíritus Levitar"] = {
75333,
},
["Two If By Boat: Summon Water Explorer"] = {
75335,
},
["Explorador de agua"] = {
75337,
},
["Púa terrestre"] = {
75339,
76603,
77975,
80117,
89398,
90302,
90625,
94974,
95729,
160165,
160166,
167055,
167056,
248360,
248361,
270431,
275184,
275188,
275194,
275242,
364023,
375411,
393458,
394978,
394980,
394981,
394986,
457336,
1261264,
1284020,
},
["Poza de pesadillas"] = {
75340,
303818,
303819,
303956,
303958,
},
["Lanza cazadora de Toshe"] = {
75342,
},
["Invocar globo aerostático de Sambino"] = {
75345,
},
["Inflar globo aerostático"] = {
75346,
},
["Sombras en letargo"] = {
75348,
75350,
75351,
},
["Diente de Bocados"] = {
75352,
},
["Granada de tortuga"] = {
75353,
},
["Aullido horripilante"] = {
75355,
84813,
452440,
452441,
452442,
},
["Pugilismo"] = {
75356,
},
["Two If By Boat: Summon Water Traveler"] = {
75357,
},
["Viajero de agua"] = {
75358,
},
["Brandy añejo"] = {
75359,
},
["Tajo de capa y espada"] = {
75361,
255614,
},
["Estoque oxidado"] = {
75363,
82595,
},
["Gran badabum"] = {
75364,
},
["Huesos de Bwonsamdi Dot"] = {
75373,
},
["Bwonsamdi Bones Periodic Fear"] = {
75374,
},
["Turtle Parts 01"] = {
75375,
},
["Turtle Parts 02"] = {
75376,
},
["Carga de Bwonsamdi"] = {
75377,
},
["Enterramiento visual"] = {
75379,
95319,
202496,
},
["¡Parrrlamento!"] = {
75380,
},
["Saminbo's Air Balloon Kill Credit"] = {
75386,
},
["Alfombra de tela lunar pequeña"] = {
75387,
},
["Corte de óxido"] = {
75388,
},
["Crear cebo de tiburón"] = {
75390,
},
["Invocar cebo de tiburón"] = {
75393,
},
["Cebo de Bocados"] = {
75394,
},
["Tablonazo"] = {
75395,
82599,
},
["Eliminar perjuicios"] = {
75396,
131998,
},
["Adiestramiento en agilidad"] = {
75397,
},
["Blazing Trainer Credit"] = {
75398,
},
["Invocar tiburón sanguinario"] = {
75399,
},
["Cebo de tiburón"] = {
75400,
},
["Force Creator Ping Bunny"] = {
75401,
},
["Master Ping Sack"] = {
75402,
},
["Sack Ping Shark"] = {
75403,
},
["Caer a aura de la muerte"] = {
75404,
},
["Shark to Sack Aura"] = {
75405,
},
["Sack Ride Shark"] = {
75406,
},
["Shark to Creator Aura"] = {
75407,
},
["Creador tiburón de montar"] = {
75408,
},
["Ascender"] = {
75410,
166712,
218204,
321218,
321262,
334012,
341851,
389496,
1289903,
1289904,
1289939,
1289940,
1289947,
1289948,
1309739,
},
["Grito de convocación"] = {
75414,
75415,
272972,
272973,
272974,
273004,
},
["Convocar"] = {
75416,
87761,
93954,
165551,
165570,
226071,
238576,
240005,
329415,
336166,
350831,
433115,
461044,
463931,
1217475,
1224481,
1225919,
1263289,
},
["Comprobar montando"] = {
75420,
},
["Echo Isles: Unlearned Troll Recruit Taxi"] = {
75421,
},
["Echo Isles: Unlearned Troll Battle Taxi"] = {
75422,
},
["Huesos de Bwonsamdi"] = {
75425,
},
["Bones of Bwonsamdi Aura"] = {
75426,
},
["El Revientacalaveras"] = {
75428,
75543,
95324,
95326,
},
["Spawn Invisibility Aura (QZS 2)"] = {
75433,
},
["See Sen'jin Frog Invis"] = {
75434,
},
["Garrotazo"] = {
75436,
},
["Cadenas de tragedia"] = {
75437,
75441,
75464,
75539,
82189,
82192,
82196,
95301,
95302,
95311,
95313,
95314,
95315,
},
["Disparo negro"] = {
75439,
140339,
192398,
1213305,
1213313,
},
["Descender"] = {
75443,
98851,
99097,
99442,
169272,
169275,
169278,
169322,
172643,
218107,
445591,
1289889,
1289891,
1289937,
1289938,
1289945,
1289946,
},
["Patada de Bwonsamdi"] = {
75448,
},
["Chapuzón"] = {
75449,
},
["Puntos de honor +16"] = {
75450,
},
["Force Rope Beam"] = {
75451,
},
["Haz de cuerda 2"] = {
75452,
},
["Cosmetic - Arcane Force Shield (Blue - large)"] = {
75454,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Crepúsculo perforador"] = {
75456,
75458,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["¡Eyectar solo visual!"] = {
75459,
},
["Invocar escarabajo con joyas"] = {
75462,
},
["Enterramiento de alfazaque"] = {
75463,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Shark Timer Aura"] = {
75467,
},
["Corrupto"] = {
75468,
79773,
79774,
145052,
191595,
199198,
201988,
223620,
225042,
232350,
232357,
232358,
232364,
267944,
274148,
287042,
291579,
296544,
307274,
307283,
309624,
311260,
312497,
312499,
312500,
312640,
315681,
315897,
316232,
318555,
427764,
463598,
472941,
473313,
1300808,
},
["Guardallamas activado"] = {
75470,
},
["Guardallamas defendido"] = {
75471,
},
["Reverse Cast Creator Ride Shark"] = {
75472,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Embozo del anochecer"] = {
75476,
75483,
251334,
},
["Vivacidad escamosa"] = {
75477,
75480,
},
["Invocar a Chamuscador"] = {
75478,
},
["Spirit Vision Kill Credit"] = {
75479,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Invocar espíritu de clarividente Gadra"] = {
75482,
},
["Puro genio"] = {
75487,
},
["Ira del ogro"] = {
75488,
},
["Cobra"] = {
75489,
},
["Ojos crepusculares"] = {
75490,
75495,
},
["Visión de espíritu 2"] = {
75492,
},
["Renovación Crepuscular"] = {
75493,
75494,
},
["Lanza de hielo visual"] = {
75498,
},
["Shark Bait Timer"] = {
75499,
},
["Shark Timer Expired"] = {
75500,
},
["Invocar tortuga cebo de tiburón"] = {
75501,
},
["Shark Bait Master Notice"] = {
75502,
},
["Wounded Turtle Ping"] = {
75503,
},
["Force Cast Ride Shark"] = {
75504,
},
["Cancelar efecto de pantalla"] = {
75505,
},
["Visión ligada a la cámara"] = {
75508,
75512,
},
["Alivio crepuscular"] = {
75509,
},
["Permanent Feign Death (Drowned State)"] = {
75511,
},
["Spawn Invisibility Aura (QZM)"] = {
75513,
},
["See Celebration Invisibility"] = {
75514,
},
["Invocar cámara"] = {
75516,
97635,
97718,
98065,
98567,
102493,
102805,
},
["Explosión de Ptah"] = {
75519,
},
["Corrupción Crepuscular"] = {
75520,
75566,
75569,
76188,
107852,
107864,
373065,
},
["Invocar horror Huesopolvo"] = {
75521,
},
["Dead Naga Kill Credit"] = {
75522,
},
["Destino de naga muerto alcanzado"] = {
75523,
},
["Boss Emote"] = {
75524,
82943,
82947,
121254,
122133,
122182,
},
["Crear cubierta de prole grisescama"] = {
75525,
},
["Crear prole grisescama"] = {
75526,
},
["Toque embrujado"] = {
75527,
},
["Alma torturada"] = {
75528,
200831,
250709,
},
["Concentración ágil"] = {
75529,
},
["Red pegajosa"] = {
75530,
99219,
99223,
99230,
99231,
224457,
341750,
372030,
372160,
372680,
378232,
397123,
456212,
456213,
},
["Orgullo de Gnomeregan"] = {
75531,
},
["Orgullo de los Lanza Negra"] = {
75532,
},
["Ingenio agudo"] = {
75533,
},
["I am a Heap of Meat"] = {
75537,
},
["Abyssal Ride Kill Credit"] = {
75538,
},
["Descarga de llamas"] = {
75540,
77370,
144568,
144570,
162351,
162369,
219202,
246923,
262166,
289357,
376063,
377447,
383224,
383225,
428563,
456772,
},
["Arenas movedizas"] = {
75546,
75547,
75548,
89396,
89648,
136521,
136851,
136860,
136861,
137572,
137698,
137699,
137700,
137756,
137757,
137759,
137760,
137761,
137762,
137763,
137764,
137765,
137800,
137801,
137802,
137803,
137804,
137805,
137806,
192040,
192041,
192042,
192043,
192046,
192047,
192053,
261906,
261909,
261914,
261915,
},
["Bar Fight!: Throw Bottle of Grog - Alliance"] = {
75551,
},
["Bar Fight!: Throw Bottle of Grog - Horde"] = {
75552,
},
["Ascendencia de llamas"] = {
75554,
75567,
},
["Explosión de lava"] = {
75556,
148205,
152832,
173514,
173516,
173517,
173518,
173529,
173530,
176332,
176333,
176334,
176335,
176336,
176338,
176345,
176767,
176768,
178176,
178177,
178179,
178180,
280041,
394344,
394346,
394361,
406161,
407636,
408855,
445781,
452252,
454767,
454807,
454808,
454809,
},
["Golpe de ascendiente"] = {
75557,
335197,
335215,
335261,
335267,
342957,
},
["Bar Fight!: Throw Turkey Leg - Alliance"] = {
75558,
},
["Bar Fight!: Throw Turkey Leg - Horde"] = {
75559,
},
["Entregar cohete salvavidas"] = {
75560,
75635,
},
["Bomba antipiratas"] = {
75561,
},
["Lanzar orbe acuático"] = {
75564,
},
["Recuperar caparazón"] = {
75570,
},
["Swarming Serpent Trap Credit"] = {
75574,
},
["Swarming Serpent Trap Credit (Final)"] = {
75575,
},
["Force Player to Take Shell Fragment"] = {
75576,
},
["Targeted Remove See Invis 1"] = {
75578,
},
["Barco fluvial: Advertencia de abandono de la zona"] = {
75579,
},
["Desaparición de globo aerostático"] = {
75581,
},
["Infligir daño"] = {
75590,
76497,
},
["Expiación divina"] = {
75591,
75592,
},
["Romper magnetita"] = {
75594,
},
["Wrangling a Silithid Turn-In"] = {
75595,
},
["Alfombra voladora helada"] = {
75596,
75597,
},
["Cannons: Water Cannonball"] = {
75598,
},
["Muro Carmesí"] = {
75599,
},
["Rocket Rescue Faction Check"] = {
75600,
},
["Tromba Crepuscular"] = {
75601,
107286,
107287,
107439,
107501,
302299,
302300,
302301,
302303,
302305,
343147,
343152,
343153,
1281579,
},
["I am a Big Giant Chain"] = {
75602,
},
["Golpe Némesis"] = {
75603,
75604,
},
["See Tortolla Chain 01"] = {
75605,
},
["See Tortolla Chain 02"] = {
75606,
},
["Forcecast Grip Loss"] = {
75607,
},
["Suplicando arrodillado"] = {
75608,
},
["Ruina desmoronada"] = {
75609,
},
["Evolución"] = {
75610,
75697,
136209,
139144,
174069,
174454,
174455,
174456,
174457,
315827,
315829,
454986,
454987,
},
["Deflagración Crepuscular"] = {
75611,
77623,
77624,
78950,
84207,
},
["Dragón celestial"] = {
75613,
},
["Corcel celestial"] = {
75614,
},
["Cancel Chain 01 Invisibility"] = {
75615,
},
["Cancel Chain 02 Invisibility"] = {
75616,
},
["Actitud Omega"] = {
75622,
75623,
77106,
},
["Crecimiento tonificante"] = {
75624,
89124,
},
["Invocar a dominador Crepuscular"] = {
75625,
},
["Force Player to Summon Dominator"] = {
75626,
},
["Escafandra del Barcódromo"] = {
75627,
75651,
},
["Incubar"] = {
75629,
137526,
1292904,
},
["Invocar a tortuga joven"] = {
75630,
},
["Bar Fight!: Throw Bottle of Grog - Rizzle Brassbolts & Zamek"] = {
75631,
},
["Aura de burbujas de agua grandes"] = {
75632,
144352,
},
["Phase 1 Intro Aura"] = {
75633,
},
["Periodic Trigger Phase Aura"] = {
75634,
},
["Vuelo de draco esmeralda"] = {
75639,
},
["Invocar corruptor"] = {
75640,
},
["Cocina extrema"] = {
75643,
},
["Drenar esencia"] = {
75645,
104905,
104906,
108610,
173356,
174740,
176701,
176859,
183510,
184672,
186048,
199837,
205111,
205112,
240314,
256878,
266036,
288411,
310206,
314992,
314993,
314994,
314995,
320861,
325815,
325821,
325823,
325835,
327052,
327771,
327773,
339782,
339788,
339888,
346651,
346653,
346654,
351675,
351676,
382087,
444401,
444461,
448096,
448097,
448098,
1229485,
1229488,
1294356,
1294357,
1294358,
},
["Ride Submerge Bunny Seat 2"] = {
75647,
},
["Monta en el tigre balancín"] = {
75648,
},
["Esencia de dragón abisal"] = {
75649,
75650,
75653,
75654,
},
["In The Outhouse: Summon Drag Master Miglen - Alliance"] = {
75652,
},
["Summon Shadow Gale Stalker"] = {
75655,
},
["Activador de Vendaval de las Sombras"] = {
75656,
},
["Vendaval de las Sombras"] = {
75664,
75692,
75694,
449939,
449983,
449985,
450001,
450006,
450021,
450022,
450645,
461513,
462996,
},
["Consumir energía vital"] = {
75665,
75718,
75725,
75818,
79766,
79767,
79768,
80968,
},
["Second Flamegate Entry"] = {
75667,
},
["Flagelo aéreo"] = {
75668,
},
["Flagelo aéreo (efecto)"] = {
75669,
},
["Find My Tentacle"] = {
75670,
},
["Reverse Cast Creator Ride Tentacle"] = {
75671,
},
["Find My Submerge Bunny"] = {
75672,
},
["Find My Submerge Bunny 2"] = {
75673,
},
["Force Player Ride Submerge Bunny 2"] = {
75674,
},
["Shadow Gale Trigger Run Speed Trigger"] = {
75675,
},
["Wave 0: Intro"] = {
75679,
},
["Invocar asaltante naga"] = {
75680,
},
["Marcar guardia"] = {
75682,
216784,
},
["Marea alta"] = {
75683,
157154,
288675,
409259,
428155,
},
["Atracción empaladora"] = {
75684,
75685,
75686,
79583,
82742,
82745,
92072,
121747,
121754,
},
["Seedling Pod Visual"] = {
75687,
},
["Palanqueta de pirata"] = {
75689,
},
["Aspersor"] = {
75690,
90440,
90444,
90461,
90471,
90479,
90484,
90489,
90495,
90497,
120519,
120520,
120521,
120556,
124648,
124650,
124651,
124652,
127896,
139149,
139158,
139159,
139165,
140809,
270925,
375422,
388941,
},
["Crear flamanza"] = {
75691,
},
["Sobretodo de los Lanza Negra"] = {
75693,
},
["Tridente circular"] = {
75698,
76619,
},
["Esporas nocivas"] = {
75702,
320179,
320180,
320182,
324118,
333136,
341993,
342022,
1215628,
1215630,
1215636,
},
["Ola 1"] = {
75703,
},
["Invocar corruptor ignoto"] = {
75704,
},
["Puñetazo naga"] = {
75705,
75891,
},
["Haz abisal periódico"] = {
75706,
},
["In The Outhouse: Summon Rugfizzle - Horde"] = {
75707,
},
["Ride Submerge Bunny Seat 3"] = {
75711,
},
["Invocar huevo Crepuscular"] = {
75723,
},
["Semillas de discordia"] = {
75724,
},
["Invocar a Erunak"] = {
75726,
77963,
},
["Timer - 005.0 Seconds"] = {
75727,
},
["Jousting Forward Attack"] = {
75728,
},
["Volando sobre un guardián"] = {
75729,
88612,
},
["Paquete de cohetes de emergencia"] = {
75730,
},
["Evolución Crepuscular"] = {
75732,
},
["Descarga de lava"] = {
75733,
76110,
76128,
76171,
81531,
81561,
87710,
98981,
147060,
188618,
206427,
371618,
383231,
388177,
396925,
397386,
406566,
419388,
422037,
426834,
427037,
427059,
458688,
1228176,
1255883,
1289194,
},
["Buscar naga"] = {
75734,
},
["Reverse Cast Lava Burst"] = {
75735,
},
["Fianza de emergencia"] = {
75736,
},
["Invocar globo de rescate a cohete"] = {
75737,
76107,
},
["Force Player to Summon Rocket Rescue Balloon"] = {
75738,
},
["Megs or Kelsey Bailout"] = {
75742,
},
["Summon Naga Death Bunny"] = {
75743,
},
["Explosión naga"] = {
75744,
},
["Underwater Explosion Visual"] = {
75745,
},
["Paracaídas (arreglado)"] = {
75747,
},
["Force Player Bubble Vehicle"] = {
75750,
},
["Bubble Self - Intro"] = {
75751,
},
["Cancelar aura de paquete de cohetes"] = {
75752,
},
["Paquete de cohetes de emergencia Xtremo"] = {
75753,
},
["Fianza de emergencia extrema"] = {
75754,
},
["Temporizador de Desmayo"] = {
75757,
},
["Despertar muerto"] = {
75759,
84356,
98387,
102931,
105280,
122344,
},
["[DND] Music"] = {
75760,
75765,
75767,
75782,
1328409,
1328410,
1328415,
1328416,
1328425,
},
["Explosión de burbujas"] = {
75761,
79765,
86411,
86412,
86413,
114965,
114966,
126923,
220422,
227420,
227434,
256458,
267793,
267806,
304907,
304908,
389257,
389279,
},
["Alivio umbrío"] = {
75763,
79467,
},
["Flor Sangrepétalo"] = {
75768,
},
["Estado de florecimiento de Sangrepétalo"] = {
75770,
},
["Arma ardiente"] = {
75772,
75773,
},
["Invocar flor Sangrepétalo"] = {
75774,
},
["Lanzar engranajes"] = {
75775,
279260,
},
["Hechizo de prueba para seleccionar objetivos"] = {
75776,
75794,
},
["Intro Invis"] = {
75777,
},
["[DND] Marker"] = {
75779,
},
["[DND] See Quest Invisibility 1"] = {
75780,
},
["Remove Mount Aura"] = {
75781,
},
["Golpe debilitante"] = {
75789,
},
["Crecimiento desenfrenado"] = {
75790,
173116,
173132,
182762,
182763,
182764,
184095,
184372,
184373,
210827,
210835,
219248,
266103,
266105,
278515,
338434,
338455,
344783,
390127,
394032,
394033,
404521,
441483,
441487,
},
["Cuerpo débil"] = {
75792,
},
["Invocar brote Sangrepétalo"] = {
75795,
},
["Flying a Guardian [Combat]"] = {
75803,
},
["Jousting Forward Attack [Combat]"] = {
75804,
},
["Resolver combate"] = {
75805,
},
["Water Window Break Visual"] = {
75808,
},
["Escudo de pesadillas"] = {
75809,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Aura de aceleración"] = {
75817,
},
["Cannons: Speedbarge Cannonball"] = {
75819,
},
["Pesadillas manifestadas"] = {
75820,
},
["Pesadilla manifestada"] = {
75821,
},
["Visual de pesadilla manifestada"] = {
75822,
},
["Déspotas listos"] = {
75824,
},
["Crear cubierta de escamas de naga"] = {
75828,
},
["Crear escama de naga prístina"] = {
75832,
},
["Cañón de escarcha"] = {
75833,
},
["Iniciados listos"] = {
75834,
},
["Ola 2"] = {
75836,
},
["Armadura de mercurio"] = {
75842,
75854,
},
["Malleable Goo Visual"] = {
75845,
},
["Armadura de mercurio sobrecalentada"] = {
75846,
76015,
},
["Nube de perfume de anémona"] = {
75850,
},
["Pirate Ambush Master"] = {
75856,
},
["Alliance Pay It Forward See Inv"] = {
75857,
},
["Emboscada pirata"] = {
75858,
},
["Pirate Accuracy Increasing: Summon River Boat"] = {
75859,
},
["Barco fluvial"] = {
75860,
75912,
76003,
76025,
76203,
76204,
},
["Sombras vinculantes"] = {
75861,
79466,
},
["Despejar Sueños/Pesadillas"] = {
75863,
},
["Zona de Naturaleza de vid"] = {
75864,
},
["Activador de bolas de Fuego"] = {
75865,
},
["Montar parra"] = {
75867,
},
["Extracción de químicos de anémona"] = {
75868,
},
["Vashj'ir Intro Dazed"] = {
75869,
},
["Kelp Forest Invis Swap 2-3"] = {
75870,
},
["Aura llameante"] = {
75885,
75886,
},
["Despertar llamas"] = {
75888,
},
["Invocar explorador Zin'jatari"] = {
75890,
},
["Summon Taylor [P-5]"] = {
75892,
},
["Summon Erunak [P-5]"] = {
75893,
},
["Summon Soldier 1 [P-5]"] = {
75894,
},
["Summon Soldier 2 [P-5]"] = {
75895,
},
["Summon Soldier 3 [P-5]"] = {
75896,
},
["Summon Soldier 4 [P-5]"] = {
75897,
},
["Summon Soldier 5 [P-5]"] = {
75898,
},
["Summon Soldier 6 [P-5]"] = {
75899,
},
["Enter Fight Phase Aura"] = {
75900,
},
["Phase 5 Aura - Briny Cutter and Honor's Tomb"] = {
75901,
},
["Summon Naga 00"] = {
75904,
},
["Force Creator Summon Naga"] = {
75905,
77878,
},
["Mini XT"] = {
75906,
},
["Tajo en arco"] = {
75907,
233018,
235916,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Head)"] = {
75908,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Breath)"] = {
75909,
},
["Circle the Wagons, Er... Boats: Rowboat Sinks"] = {
75910,
},
["Olvido"] = {
75911,
297983,
360180,
362319,
364528,
364531,
368962,
368963,
368964,
370133,
370134,
391567,
401951,
401952,
405291,
405293,
406436,
407222,
410086,
410636,
417537,
1229325,
1229326,
1229327,
1230666,
1249077,
},
["I am a Flaming Boulder"] = {
75916,
},
["Taylor Tag Naga"] = {
75917,
},
["Invocar pez guardián de anémonas"] = {
75918,
},
["Pez guardián de anémonas"] = {
75919,
105305,
105329,
},
["Eliminar intervención divina"] = {
75920,
},
["Taylor Ping Companions"] = {
75921,
},
["Piedra abrasadora"] = {
75922,
},
["Rompecorazones"] = {
75924,
210738,
221536,
228528,
247517,
290537,
290555,
444746,
449447,
449452,
449453,
449459,
},
["Enfrentamiento con el salvador"] = {
75925,
},
["Taylor Ping Companions 01"] = {
75927,
},
["Twilight Flames Trigger"] = {
75928,
86194,
},
["Carga subacuática"] = {
75929,
},
["Cebo de Llamas Crepusculares"] = {
75933,
},
["Tragar sangre"] = {
75941,
},
["Ilusión de vudú"] = {
75942,
},
["Fuego y llamas"] = {
75946,
196222,
},
["Cohete de paseo X-53"] = {
75953,
75973,
},
["Disparo enredador"] = {
75961,
},
["Briny Cutter Invis Self"] = {
75963,
},
["Servicio completo"] = {
75968,
75969,
},
["Kelp Forest Quest Invisibility Detection Erunak"] = {
75974,
},
["Invis Erunak"] = {
75975,
},
["Circle the Wagons, Er... Boats: Summon River Boat"] = {
75976,
},
["Rescate aéreo"] = {
75978,
},
["Esperando el rescate"] = {
75981,
},
["Remove Mount Aura with Rescue"] = {
75982,
},
["Crecimiento de edén"] = {
75988,
98142,
},
["Bullido"] = {
75989,
133658,
},
["¡Globo de rescate a cohete armado!"] = {
75990,
},
["Paquete propulsor de emergencia"] = {
75991,
162896,
162897,
},
["Florecer"] = {
75994,
90159,
126605,
176160,
184879,
185019,
197721,
236129,
236133,
290209,
290210,
290211,
413544,
413545,
413547,
413617,
1261079,
},
["[DND]Talk"] = {
75996,
},
["Esporas de hongos"] = {
76001,
80564,
140620,
140621,
173137,
173139,
174704,
174706,
},
["Metal ardiente"] = {
76002,
},
["Absorber tierra"] = {
76004,
76005,
},
["Cosmetic - Fire Pillar"] = {
76006,
},
["Chorro de lava"] = {
76007,
88536,
93692,
94343,
99552,
387950,
1288929,
1288930,
},
["Deflagración ígnea"] = {
76010,
87822,
99977,
102562,
110261,
110263,
},
["Línea aérea"] = {
76011,
},
["Ola de huevo"] = {
76012,
},
["Escudo de rocas dentadas"] = {
76014,
},
["Relámpago de Erunak"] = {
76016,
},
["Ulthok Intro Visual State"] = {
76017,
},
["Ulthok Intro Visual Impact"] = {
76018,
},
["Burbujas de tanque de aire"] = {
76020,
},
["Ulthok Intro Visual Ceiling Impact"] = {
76021,
},
["Rocas dentadas"] = {
76022,
},
["Transfer Phase 5-6"] = {
76024,
},
["Absorber agua"] = {
76029,
170840,
170849,
},
["Aplicar químicos de anémona"] = {
76033,
},
["Hojas imbuidas de agua"] = {
76036,
},
["Phase 6 Aura - Briny Cutter and Honor's Tomb"] = {
76039,
},
["Re-Breather"] = {
76040,
},
["Invocar cabezudo oceánico"] = {
76042,
},
["Tajo de espinas"] = {
76044,
},
["Fisura oscura"] = {
76047,
76066,
76085,
91371,
91375,
243999,
244003,
244005,
},
["[DND] Lil' XT"] = {
76069,
76071,
76079,
76092,
76096,
76098,
76099,
76114,
76116,
},
["Ciclón desatado"] = {
76080,
76081,
217239,
217276,
217279,
},
["Thunderdrome Event Fail"] = {
76082,
},
["Deja de darme"] = {
76091,
},
["Herida ardiente"] = {
76093,
99399,
99401,
201080,
224602,
346278,
346279,
391189,
391191,
394904,
394906,
397113,
1222970,
},
["Absorber truenos"] = {
76095,
},
["Forcecast Shark Summon"] = {
76106,
},
["Pirate Ambush Force Cast"] = {
76115,
},
["Cosmetic - Ice Deep Freeze (visual + root and freeze animation)"] = {
76117,
},
["Carga voraz"] = {
76118,
215928,
215931,
266935,
304204,
304206,
316951,
316952,
318370,
318371,
467105,
467106,
},
["Llevando un oso"] = {
76119,
},
["Deshacerse de oso"] = {
76120,
},
["Summon Abductor Aura"] = {
76121,
77902,
},
["Invocar abductor"] = {
76122,
77990,
81526,
},
["Force Creator Ride Abductor"] = {
76123,
},
["Encontrar abductor"] = {
76124,
},
["Reverse Cast Ride"] = {
76125,
79269,
84682,
90326,
90428,
91550,
93647,
},
["Creator Summon Erunak Rescue 02"] = {
76126,
},
["Summon Erunak Rescue 02"] = {
76127,
},
["Quest Invisibility Detection 1 - Shallow's End"] = {
76129,
},
["See Invis Prevention"] = {
76130,
},
["Treetop Spell Bar Update"] = {
76132,
97400,
},
["Sudor acídulo"] = {
76136,
76137,
},
["Gronn Knockback Cosmetic"] = {
76138,
},
["Potencia del fuego"] = {
76139,
},
["Engullido"] = {
76140,
84599,
},
["Regreso del oso"] = {
76141,
},
["Potencia de la tierra"] = {
76142,
},
["Poca salud"] = {
76143,
89084,
},
["Restauración terránea"] = {
76144,
},
["Potencia del viento"] = {
76145,
},
["Potencia del agua"] = {
76148,
},
["Salpicadura refrescante"] = {
76149,
},
["Transformar Taylor"] = {
76152,
},
["Dispersión de llamas"] = {
76160,
},
["Pirate Accuracy Increasing: Eject - Jump Charge Dest"] = {
76161,
},
["Entrada de la primera puerta de llamas"] = {
76162,
},
["Sombra de Obsidius"] = {
76164,
},
["Golpe de ascuas"] = {
76165,
76166,
},
["Inquieto"] = {
76167,
115489,
203324,
203325,
469903,
1235802,
},
["Hebilla de acero de ébano"] = {
76168,
76439,
},
["Abrir jaula de la Horda"] = {
76172,
},
["Obsidium doblado"] = {
76178,
},
["Brazales de obsidium endurecido"] = {
76179,
},
["Guanteletes de obsidium endurecido"] = {
76180,
},
["Cinturón de obsidium endurecido"] = {
76181,
},
["Botas de obsidium endurecido"] = {
76182,
},
["Tótems Vol'jin"] = {
76183,
},
["Haces Alfa"] = {
76184,
76904,
76907,
76912,
76956,
91205,
},
["Arremetida pétrea"] = {
76185,
},
["99% de reducción de daño"] = {
76187,
101386,
},
["Velo Crepuscular"] = {
76189,
76190,
},
["Invocar naga muerto personal"] = {
76193,
},
["Inferno llameante"] = {
76195,
76217,
92153,
92154,
357179,
357181,
357182,
357183,
405665,
408097,
408201,
},
["Taxi - Vashj'ir - Deepmist -> Silver Tide"] = {
76197,
},
["Taxi - Vashj'ir - Silver Tide -> Smuggler's Hole"] = {
76198,
},
["Furia del lobo"] = {
76201,
97498,
97605,
},
["Machaque sísmico"] = {
76202,
82264,
424888,
},
["Aliento de draco tejedor de fuego esmeralda"] = {
76205,
},
["Aura del vehículo del jugador dominamentes"] = {
76206,
},
["Summon Ancient Vengeance Right"] = {
76208,
},
["Summon Ancient Vengeance left"] = {
76209,
},
["Invocar tejedor de fuego esmeralda"] = {
76212,
},
["Autoaturdimiento - 6 segundos"] = {
76216,
},
["Garra fantasmal"] = {
76218,
},
["Short Invis Detection 1"] = {
76219,
},
["Canal de barrera"] = {
76221,
},
["Mind Control Visual"] = {
76222,
},
["Muro de llamas"] = {
76223,
99243,
123965,
123966,
374927,
391614,
404083,
421944,
},
["See Invis (Normal)"] = {
76226,
},
["Invis (Normal)"] = {
76227,
},
["Invis (Special)"] = {
76228,
},
["See Invis (Special)"] = {
76229,
},
["Niebla mental"] = {
76230,
76231,
76234,
181396,
181397,
245094,
245099,
246318,
273612,
315677,
},
["Ira de la Tierra"] = {
76233,
95724,
},
["Aura de creador Fandral"] = {
76237,
},
["Ping Ysera 1"] = {
76238,
},
["Ping Ysera 2"] = {
76239,
},
["Ping Ysera 0"] = {
76240,
},
["Destruir núcleo"] = {
76241,
},
["Abominación reanimada Script"] = {
76244,
},
["Abom área restringida"] = {
76245,
},
["Bumplosión"] = {
76248,
},
["Habilidades de arma"] = {
76249,
76290,
76292,
76294,
76296,
76297,
76298,
76299,
76300,
76301,
106902,
202783,
352372,
},
["Habilidades de armadura"] = {
76250,
76268,
76271,
76272,
76273,
76275,
76276,
76277,
76279,
76282,
106904,
202782,
366522,
},
["Escalofrío de la Corona de Hielo"] = {
76251,
76253,
76395,
77812,
77813,
},
["Idiomas"] = {
76252,
79738,
79739,
79740,
79741,
79742,
79743,
79744,
79746,
79747,
79748,
79749,
131701,
143368,
143369,
262438,
262486,
273105,
274743,
292489,
292495,
312766,
312769,
362633,
362634,
443602,
443603,
1238201,
1238202,
},
["Naga Perimeter Alarm Visual (Floor)"] = {
76256,
},
["Sobrehombros de obsidium endurecido"] = {
76258,
},
["Musleras de obsidium endurecido"] = {
76259,
},
["Yelmo de obsidium endurecido"] = {
76260,
},
["Coraza de obsidium endurecido"] = {
76261,
},
["Brazales de acero rojo"] = {
76262,
},
["Guanteletes de acero rojo"] = {
76263,
},
["Cinturón de acero rojo"] = {
76264,
},
["Botas de acero rojo"] = {
76265,
},
["Sobrehombros de acero rojo"] = {
76266,
},
["Musleras de acero rojo"] = {
76267,
},
["Yelmo de acero rojo"] = {
76269,
},
["Coraza de acero rojo"] = {
76270,
},
["Amenaza de cajón de suministros"] = {
76278,
},
["Brazales Tronaforjado"] = {
76280,
},
["Guanteletes Tronaforjado"] = {
76281,
},
["Cinturón Tronaforjado"] = {
76283,
},
["Canal de prueba"] = {
76284,
145757,
},
["Botas Tronaforjado"] = {
76285,
},
["Sobrehombros Tronaforjado"] = {
76286,
},
["Musleras Tronaforjado"] = {
76287,
},
["Yelmo Tronaforjado"] = {
76288,
},
["Coraza Tronaforjado"] = {
76289,
},
["Escudo de obsidium endurecido"] = {
76291,
},
["Escudo Tronaforjado"] = {
76293,
},
["Muro de piedra"] = {
76295,
156864,
156931,
156939,
156940,
156946,
156969,
156970,
157008,
157010,
157011,
157012,
161146,
162392,
},
["Invocar avizor de Azsh'ir"] = {
76302,
},
["Protección Crepuscular"] = {
76303,
},
["Forcecast Naga Sentry Summon"] = {
76304,
},
["Aliento de Adarrah"] = {
76305,
76306,
},
["Absorber magia"] = {
76307,
76308,
},
["Totally Generic Dummy"] = {
76309,
},
["Player See Adarrah"] = {
76310,
},
["Invocar morador de las Tierras de Fuego"] = {
76311,
},
["Machaque de tierra"] = {
76312,
176186,
176187,
221126,
221127,
},
["Player Summon Adarrah"] = {
76313,
},
["Escudo Crepuscular llameante"] = {
76314,
},
["Invocar morador del Muro Celeste"] = {
76315,
},
["Invocar morador de Infralar"] = {
76316,
},
["Player See Adarrah CAVE"] = {
76317,
},
["Ver a Adarrah CAVE"] = {
76318,
},
["Casco especial"] = {
76321,
94186,
},
["Invocar cofre de Machacaceniza"] = {
76322,
},
["Ver a Samir"] = {
76326,
},
["Llama corrupta"] = {
76332,
},
["Samir Saved"] = {
76333,
},
["Cooking - Cosmetic"] = {
76334,
},
["Corrupción ardiente"] = {
76335,
},
["Force Spiralung"] = {
76337,
},
["Invocar orbe del sol"] = {
76338,
80352,
},
["Agonía inexorable"] = {
76339,
76341,
},
["Distorsión Arcana"] = {
76340,
79446,
},
["Invocar a Mack"] = {
76342,
},
["Samir Ping Mack"] = {
76343,
},
["Fuga de agua"] = {
76345,
76347,
},
["Mack Ride Samir"] = {
76346,
},
["Samir Drag Mack Rope"] = {
76348,
},
["I am a White Portal"] = {
76349,
},
["Pulmoespiral"] = {
76350,
},
["Bendición del Sol"] = {
76352,
76355,
},
["Portal a la Fauce Abisal"] = {
76353,
},
["Infrared = Infradead: Heat Signature Aura - Beast"] = {
76354,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (120%)"] = {
76356,
},
["Ram Horn Skull Visual"] = {
76357,
},
["Quemadura de Helios"] = {
76359,
},
["Crecimiento de corrupción inestable"] = {
76362,
},
["Ola de corrupción"] = {
76363,
270373,
270385,
270386,
270428,
273477,
273480,
275703,
395843,
395846,
395848,
395849,
},
["Invocar carnero de Sangremelena"] = {
76364,
},
["QID 13913 Complete"] = {
76365,
},
["Infrared = Infradead: Heat Signature Aura - Beast (50%)"] = {
76367,
},
["Poder del sumo sobrestante Sangremelena"] = {
76368,
},
["Descarga de llama de las sombras"] = {
76369,
420575,
447966,
},
["Crepúsculo alabeado"] = {
76370,
76373,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (175%)"] = {
76371,
},
["Invocar meteorito"] = {
76375,
87694,
87698,
87709,
87807,
},
["Asistir a Campeón"] = {
76376,
},
["Transformación de entrañas"] = {
76381,
},
["Poner cebo a orca"] = {
76382,
},
["Aura de lava calcinadora"] = {
76386,
},
["Quiet the Cannons: Holdfast Cannon Cosmetic Fire"] = {
76387,
},
["Invocar orca"] = {
76390,
},
["Tajo Arcano"] = {
76392,
206641,
211428,
231461,
1231222,
1231224,
1235368,
1235408,
},
["Muckbound"] = {
76393,
},
["Maldición de la prole azur"] = {
76394,
},
["Orca Ping Bait"] = {
76396,
},
["Player See UNLIT Bonfire"] = {
76398,
},
["Carga carmesí"] = {
76404,
},
["Salida de la primera puerta de llamas"] = {
76405,
},
["Cohete de agua"] = {
76406,
76410,
110061,
187154,
},
["Ola de choque carmesí"] = {
76409,
},
["Picadora de carne"] = {
76411,
76413,
175665,
175666,
176157,
176158,
198518,
198519,
220966,
220967,
269846,
269848,
453740,
453746,
},
["Meat Grinder Dizzy Trigger"] = {
76414,
},
["Cuerno de Cenarius"] = {
76421,
},
["Amenaza genérica"] = {
76422,
},
["Ira taunka"] = {
76423,
},
["Ráfaga estática"] = {
76429,
137162,
172672,
241216,
241229,
},
["Navaja de decapitador"] = {
76433,
},
["Corvo forjado en frío"] = {
76434,
},
["Daga con grabados de fuego"] = {
76435,
},
["Martillo de fuerza de vida"] = {
76436,
},
["Verdugo de obsidium"] = {
76437,
},
["Llave esqueleto de obsidium"] = {
76438,
94574,
},
["Punta de escudo de pirium"] = {
76440,
92436,
92437,
},
["Punta de escudo de elementium"] = {
76441,
78835,
78859,
92432,
92433,
94660,
95333,
95334,
95336,
},
["Cadena de pirium"] = {
76442,
93448,
},
["Camisote de elementium endurecido"] = {
76443,
},
["Faja de elementium endurecido"] = {
76444,
},
["Placamuerte de elementium"] = {
76445,
},
["Faja de dolor de elementium"] = {
76446,
},
["Coselete de elementium ligero"] = {
76447,
},
["Cinturón de elementium ligero"] = {
76448,
},
["Hoja de hechizo de elementium"] = {
76449,
},
["Martillo de elementium"] = {
76450,
},
["Arma de asta de elementium"] = {
76451,
},
["Partehuesos de elementium"] = {
76452,
},
["Faca de elementium"] = {
76453,
},
["Guardatierra de elementium"] = {
76454,
},
["Escudo de tormenta de elementium"] = {
76455,
},
["Brazales de pirium sañoso"] = {
76456,
},
["Guanteletes de pirium sañoso"] = {
76457,
},
["Cinturón de pirium sañoso"] = {
76458,
},
["Botas de pirium sañoso"] = {
76459,
},
["Sobrehombros de pirium sañoso"] = {
76461,
},
["Musleras de pirium sañoso"] = {
76462,
},
["Yelmo de pirium sañoso"] = {
76463,
},
["Coraza de pirium sañoso"] = {
76464,
},
["Brazales de pirium ornamentado sañoso"] = {
76465,
},
["Guanteletes de pirium ornamentado sañoso"] = {
76466,
},
["Cinturón de pirium ornamentado sañoso"] = {
76467,
},
["Botas de pirium ornamentado sañoso"] = {
76468,
},
["Sobrehombros de pirium ornamentado sañoso"] = {
76469,
},
["Musleras de pirium ornamentado sañoso"] = {
76470,
},
["Yelmo de pirium ornamentado sañoso"] = {
76471,
},
["Coraza de pirium ornamentado sañoso"] = {
76472,
},
["Lanza de filo de obsidium"] = {
76474,
},
["Crear colmillo"] = {
76477,
76482,
},
["Atizador al rojo vivo"] = {
76478,
},
["Gnomograbadora"] = {
76479,
80689,
},
["Player See Adarrah's Chest"] = {
76483,
},
["Paliza salvaje"] = {
76487,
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
["Tesoro falso"] = {
76488,
},
["Emboscada de incinerador"] = {
76493,
},
["Summon Raider Kerr"] = {
76496,
},
["Kill Master"] = {
76498,
76499,
},
["See Harrison"] = {
76501,
},
["Hoja buscacorazones"] = {
76502,
},
["Player See Lit Bonfire"] = {
76503,
},
["Pinchazo de garra"] = {
76507,
},
["Quest Complete Aura"] = {
76513,
},
["Llamas desconcertantes"] = {
76514,
},
["Ping Samir"] = {
76515,
},
["Fuego en erupción"] = {
76517,
121174,
},
["Golpe Alfa"] = {
76523,
81212,
148910,
},
["Remolino doloroso"] = {
76524,
126907,
126912,
},
["Púa de Gahz'rilla"] = {
76525,
},
["Summon Gahz'rilla Spike Bunny"] = {
76527,
},
["Rechazar púa de Gahz'rilla"] = {
76528,
},
["Summon Gahz'rilla Spike Knockback Delayer"] = {
76529,
},
["Selector de objetivo de púa de Gahz'rilla"] = {
76530,
},
["Vientos de Aviana"] = {
76531,
},
["Aliento de candelizo"] = {
76533,
},
["Caminaviento"] = {
76534,
76557,
},
["Crear aperitivo marino encantado"] = {
76536,
},
["Player See Mack"] = {
76538,
},
["Cadenas de bombas"] = {
76541,
76542,
76543,
76544,
76545,
},
["Invis Conscious Mack"] = {
76548,
},
["Lanzar aperitivo marino"] = {
76550,
},
["Summon Gahz'rilla Spike Bunny Trigger"] = {
76553,
},
["Dejar calavera de draco"] = {
76559,
},
["Golpe de gravedad"] = {
76561,
},
["Transformación de acechador de Surcar el viento"] = {
76562,
},
["Invocar asaltante de Azsh'ir"] = {
76563,
},
["Lanzar mena de hierro"] = {
76565,
76566,
96420,
},
["Glaciar de Gahz'rilla"] = {
76568,
},
["Summon Naga Reinforcement Ping"] = {
76569,
},
["Summon Naga Reinforcement Aura"] = {
76570,
},
["Lanzamiento corto"] = {
76572,
},
["Sangre del evolucionado"] = {
76574,
76575,
},
["Despejar mena invocada"] = {
76576,
},
["Bendición de Azshara"] = {
76580,
},
["Entrañas de cangrejo"] = {
76581,
},
["En la mina"] = {
76585,
76586,
},
["Invocar trillador voraz"] = {
76587,
},
["Aporrear suelo"] = {
76593,
93767,
93768,
106807,
106808,
140245,
142640,
144776,
166977,
170905,
176615,
177605,
178623,
180461,
180464,
220395,
220396,
244986,
244987,
265966,
270527,
298531,
298534,
314326,
320028,
320408,
320409,
320530,
320531,
320544,
373637,
377583,
377584,
377586,
394777,
425974,
1215102,
1215103,
1234586,
},
["Portal: Hyjal"] = {
76597,
},
["Portal Effect: Hyjal"] = {
76598,
},
["Activar señales"] = {
76599,
},
["Deshabilitar localizadores"] = {
76600,
246886,
},
["Summon Spinning Trident Bunny"] = {
76602,
},
["Desgarro del Vacío"] = {
76604,
76609,
151004,
151005,
151013,
151303,
151304,
151305,
151306,
199598,
244621,
244667,
245086,
245592,
251478,
254620,
305142,
310832,
317588,
426913,
430696,
430828,
447187,
447202,
447205,
450594,
451407,
472696,
472726,
472759,
472852,
472856,
472859,
472861,
472863,
472866,
1244621,
1245638,
1245646,
1248133,
1248171,
1248424,
1248430,
1265823,
1270906,
1281549,
1281550,
1281551,
},
["Bunny Ride Vehicle"] = {
76605,
},
["Deshabilitar localizador L"] = {
76606,
},
["Tambores del dios tortuga"] = {
76607,
},
["Deshabilitar localizador R"] = {
76608,
},
["Maestría: Carámbanos"] = {
76613,
321684,
},
["Agotamiento por calor"] = {
76617,
1281873,
1281874,
},
["Explosión azur"] = {
76620,
},
["Invocar corrupción inestable"] = {
76623,
},
["Meatstick Rope Beam"] = {
76624,
},
["Invocar corrupciones inestables"] = {
76625,
},
["Crear cara retorcida"] = {
76626,
76673,
},
["Conjure Twisted Visage Trigger Missile"] = {
76627,
},
["Baba de lava"] = {
76628,
},
["Detect: Quest Invis Default"] = {
76629,
},
["Detect: Quest Invis Zone 1"] = {
76630,
80695,
81299,
83232,
89275,
91067,
92285,
},
["Apply Quest Invis Default"] = {
76631,
78285,
},
["Freeze Solid Missile Visual"] = {
76632,
},
["Apply Quest Invis Zone 1"] = {
76633,
78284,
80694,
80698,
83231,
89274,
90826,
92284,
},
["Marejada"] = {
76634,
76636,
285118,
285125,
287900,
288258,
290692,
290693,
290694,
297228,
297231,
297234,
297594,
1298152,
1298154,
1298157,
},
["[PH] Teleport: Hyjal"] = {
76637,
},
["[PH] Teleport: Vashj'ir - Alliance"] = {
76638,
},
["[PH] Teleport: Vashj'ir - Horde"] = {
76639,
},
["[PH] Teleport: Vashj'ir - Alliance Port"] = {
76640,
},
["Player See Facedown Mack"] = {
76641,
},
["Herida de mordedura espantosa"] = {
76642,
},
["Retirar Orbe de Ascensión"] = {
76643,
},
["Crear medallón de La-La"] = {
76644,
},
["Invocar globo aerostático personal"] = {
76645,
78347,
78352,
},
["Montar sobre globo aerostático"] = {
76646,
95187,
95247,
},
["Viaje en globo goblin"] = {
76647,
},
["Balloon Kill Credit"] = {
76648,
},
["Trayecto personalizado de Aronus"] = {
76649,
},
["Doom's Vigil - Update Zone Auras"] = {
76652,
},
["Marcar Jarod"] = {
76653,
},
["Invocar a Jarod Cantosombrío"] = {
76654,
},
["Invocar al elementalista Ortell"] = {
76655,
},
["Maestría: Maestro de bestias"] = {
76657,
},
["Carga sañosa"] = {
76664,
154531,
154532,
154575,
454728,
454730,
454737,
},
["Ilustre gran maestro herrero"] = {
76667,
},
["Maestría: Baluarte divino"] = {
76671,
317907,
},
["Salto de Tobias"] = {
76678,
},
["Llamarada de desarme"] = {
76679,
},
["Calor llameante"] = {
76683,
78136,
99125,
99126,
99128,
99129,
99144,
99145,
100459,
100460,
401862,
402357,
402370,
402499,
402617,
406307,
406728,
407111,
1244188,
1244189,
},
["Quemadura de caos"] = {
76684,
77128,
214907,
},
["Crepúsculo potenciante"] = {
76685,
76692,
76693,
},
["Marcar caballos de montaña"] = {
76689,
},
["Forcecast Ping Mountain Horses"] = {
76690,
},
["Liberar cebo"] = {
76694,
},
["Reverse Cast Ride Bait"] = {
76695,
76744,
},
["Cebo de Ligar visión"] = {
76696,
},
["Reloj de invocación de Bocados"] = {
76697,
},
["Sentado"] = {
76701,
80612,
89279,
432644,
457550,
457551,
1214251,
1215874,
1286438,
},
["Invocar a Bocados"] = {
76707,
},
["Haunted: Summon Spirit of Tony Two-Tusk"] = {
76708,
},
["Ping Gnaws' Bait"] = {
76709,
},
["Mente encadenada"] = {
76711,
451761,
},
["Marcar Bocados"] = {
76712,
},
["Ping Gnaws' Bait 01"] = {
76713,
},
["Explosión engañosa"] = {
76715,
},
["Salva final"] = {
76718,
},
["Ofrenda"] = {
76724,
259140,
259141,
389152,
394242,
},
["Bait Bunny Explosion"] = {
76731,
},
["Chispas encadenadas"] = {
76732,
},
["Apertura de jaula de la Horda"] = {
76734,
},
["Gnaws' Tooth 00"] = {
76736,
},
["Gnaws' Tooth 01"] = {
76738,
},
["Gnaws' Tooth 02"] = {
76739,
},
["Herida de combate crítica"] = {
76740,
},
["Invocar cazadora capturada"] = {
76742,
},
["Luz de Aviana"] = {
76743,
},
["Observar a Bocados"] = {
76745,
},
["Invocar a La Trituramatic"] = {
76746,
},
["Gnaws Kill Credit Teleport See Invis"] = {
76747,
},
["Pies alados"] = {
76748,
},
["Invocar a Chispacero"] = {
76749,
},
["Boca sucia de Bocados"] = {
76750,
},
["With a Little Help...: Rope Ladder A - Cover"] = {
76751,
},
["With a Little Help...: Rope Ladder A"] = {
76752,
},
["Clonar aura propia"] = {
76753,
},
["Script Effect Player Cast Mirror Image"] = {
76754,
79484,
84261,
},
["With a Little Help...: Rope Ladder B - Cover"] = {
76755,
},
["With a Little Help...: Rope Ladder B"] = {
76756,
},
["Haunted: Ribbon of Souls"] = {
76758,
},
["Llamando a Blaithe"] = {
76759,
},
["See Gnaws' Teeth"] = {
76761,
},
["Apertura de jaula de la cazadora Illiona"] = {
76762,
},
["Conducto de llamas"] = {
76766,
76768,
},
["Serraterro"] = {
76771,
76772,
},
["Azjentus Ping 000"] = {
76773,
},
["Azjentus BM Say 000"] = {
76774,
},
["Azjentus Ping 000 (Master)"] = {
76775,
},
["Lodo nocivo"] = {
76776,
77217,
77218,
},
["Azjentus Ping 001"] = {
76777,
},
["Azjentus Ping 001 (Master)"] = {
76778,
},
["Machaque de roca"] = {
76779,
76782,
},
["Canalizar portal de Caos"] = {
76784,
},
["Visión absorbente"] = {
76787,
},
["Intensidad de la doncella de batalla"] = {
76788,
},
["Cubierta de intensidad de la doncella de batalla"] = {
76789,
},
["Escudo de burbujas"] = {
76790,
76793,
84507,
106563,
106720,
128708,
147333,
147340,
147450,
181372,
196031,
200884,
224717,
242533,
275865,
304217,
382125,
456721,
},
["Huevo de Luz de Aviana"] = {
76791,
},
["Piel petrificada"] = {
76792,
},
["Ajustar cadena"] = {
76795,
},
["Compelling Vision Part 02"] = {
76796,
},
["Géiser enfocado"] = {
76797,
76798,
},
["Force Player Ride Player-Bait"] = {
76799,
},
["Ride Player-Bait"] = {
76800,
},
["Llamar a draco Crepuscular"] = {
76802,
},
["Maestría: Asesino pujante"] = {
76803,
319473,
},
["Maestría: Daga de guardamano"] = {
76806,
},
["Maestría: Verdugo"] = {
76808,
},
["Tripas de larva"] = {
76814,
},
["Aliento Crepuscular"] = {
76817,
78143,
82876,
86819,
90083,
92627,
93544,
104230,
104373,
104374,
104375,
104376,
105858,
110212,
275995,
295681,
296480,
296481,
302363,
307020,
307297,
316588,
1237905,
},
["Force Player Summon Gnaws II"] = {
76818,
},
["Invocar a Bocados II"] = {
76819,
},
["Carcass Collection: Wildlife Loot Sparkles"] = {
76821,
},
["Encantamiento de Fuego"] = {
76822,
},
["Encantamiento de hielo"] = {
76823,
},
["Víctima de una emboscada de Thisalee"] = {
76835,
},
["Ping Player-Bait"] = {
76839,
},
["Ping Gnaws II"] = {
76840,
},
["Gnaws Chomp Periodic"] = {
76842,
},
["Dentellada de Bocados"] = {
76844,
},
["Magnetic Pull Stun"] = {
76848,
},
["Efecto de Chispa"] = {
76850,
},
["Chispacero"] = {
76851,
76852,
},
["Ride Bait Bunny"] = {
76853,
},
["Force Player Ride Gnaws II"] = {
76854,
},
["Maestría: Furia indomable"] = {
76856,
},
["Maestría: Bloqueo crítico"] = {
76857,
},
["Disparar rifle de arpón"] = {
76859,
},
["Lanzamiento magnético"] = {
76860,
76872,
78181,
156464,
156465,
156466,
},
["Debilitar carne"] = {
76861,
},
["Thisalee Transform Aura"] = {
76863,
},
["Summon Harpoon Aura Bunny"] = {
76864,
},
["Semilla de Caos"] = {
76865,
76870,
76874,
76888,
},
["Harpoon Aura Bunny Periodic"] = {
76866,
},
["Aura de Arpón"] = {
76867,
},
["Rehén"] = {
76868,
239225,
},
["Palo de alma"] = {
76873,
},
["Shadow Dancing Channel"] = {
76877,
},
["Gnaws Chomp Warmup Timer"] = {
76878,
},
["Arpón a Bocados"] = {
76882,
},
["Invis Passenger"] = {
76884,
},
["The Mad Magus: Fireball - Cosmetic"] = {
76885,
},
["The Mad Magus: Frostbolt - Cosmetic"] = {
76886,
},
["Haz congelante"] = {
76889,
77055,
78178,
78179,
},
["Embestida serpentina"] = {
76892,
},
["Colisión colosal"] = {
76895,
167110,
167111,
},
["Teletransporte con sangrita"] = {
76896,
76897,
78923,
78924,
95274,
},
["Force Backhand"] = {
76898,
},
["Golpe amenazante"] = {
76901,
144527,
},
["Prisión antimagia"] = {
76903,
},
["Gnaws II Eject - Clear Auras"] = {
76911,
},
["Invocar a Sr. P"] = {
76919,
},
["Invocar a Alice"] = {
76920,
},
["Disolver mineral"] = {
76958,
},
["Tornado salvaje"] = {
76963,
76992,
76993,
},
["Llamar a Superpapá"] = {
76966,
},
["Controlar a Superpapá"] = {
76967,
},
["Scavenger Gears"] = {
76973,
},
["Cosmetic - Water Steam Impact"] = {
76974,
},
["The Mad Magus: \"Plucky\" Johnson's Transform"] = {
76988,
},
["Bloody Explosion (HUGE)"] = {
76989,
},
["The Mad Magus: On Soul Stick"] = {
76990,
},
["Spear Bunny Transform"] = {
76991,
},
["Cola de muerte"] = {
76994,
},
["Sonic Tear Periodic"] = {
76995,
},
["Gnaws Cancel Periodic"] = {
76996,
},
["Desaparición de Alice"] = {
76997,
},
["Force Death Cue"] = {
76998,
},
["Rotura sónica"] = {
76999,
77850,
},
["Gnaws Wrap-Up Aura"] = {
77000,
},
["Devorar alma"] = {
77001,
78312,
231735,
240013,
240014,
240019,
304254,
334884,
},
["Release Cue"] = {
77002,
},
["Force Release Cue"] = {
77003,
},
["Gnaws II Kill Credit"] = {
77004,
},
["Gnaws Corpse See Invis"] = {
77005,
},
["Susurrar a Superpapá"] = {
77006,
77008,
},
["Marca de activación de dispositivo élfico"] = {
77007,
},
["Battlemaiden Controller Bunny Ping"] = {
77009,
},
["Visiones de la doncella de batalla Naz'jar"] = {
77010,
},
["The Mad Magus: Resurrection"] = {
77011,
},
["Elemental Sprite Aura, Fire"] = {
77012,
},
["See Quest Invis 6, Magic"] = {
77013,
},
["Alma del mago loco Tirth"] = {
77014,
96000,
},
["Rascador de incendicita"] = {
77020,
},
["Reino del Caos"] = {
77023,
77024,
77026,
77030,
77053,
77059,
77060,
77061,
77213,
1237721,
1240126,
},
["Conjunto 1 de facultades de la Doncella de batalla"] = {
77035,
},
["Conjunto 2 de facultades de la Doncella de batalla"] = {
77036,
},
["Conjunto 3 de facultades de la Doncella de batalla"] = {
77037,
},
["Conjunto 1,5 de facultades de la Doncella de batalla"] = {
77038,
78099,
},
["Conjunto maestro de facultades de la Doncella de batalla"] = {
77039,
},
["See Harrison Skeleton"] = {
77040,
},
["Invocar a Marion Alagusano"] = {
77041,
},
["Forma de cuervo de tormenta"] = {
77042,
},
["Force Summon Marion"] = {
77043,
},
["Box Vehicle Trigger Aura"] = {
77044,
},
["Box Vehicle Trigger Spell"] = {
77049,
},
["Despawn Passengers"] = {
77050,
143553,
},
["Invocar caja"] = {
77052,
},
["Ver a Thisalee en el santuario"] = {
77063,
},
["Haz de torre"] = {
77064,
},
["Puerta subacuática"] = {
77070,
},
["Thal'darah Grove Phase Shift"] = {
77078,
},
["Llamar a Acero Azul"] = {
77079,
77301,
},
["¡Mano dura!"] = {
77080,
},
["Underwater Doorway (Small)"] = {
77081,
},
["Estasis dolorosa"] = {
77085,
},
["Fuego de mortero"] = {
77091,
},
["Summon Shadowsworn Obstructor N"] = {
77092,
},
["Fuego de mortero 2"] = {
77101,
},
["Summon Shadowsworn Obstructor NW"] = {
77115,
},
["Summon Shadowsworn Obstructor SW"] = {
77116,
},
["Summon Shadowsworn Obstructor SE"] = {
77118,
},
["Omega Stance Grow Effect"] = {
77119,
},
["Summon Shadowsworn Obstructor NE"] = {
77120,
},
["Omega Stance Spider Trigger"] = {
77121,
},
["Omega Stance Spider Area Visual"] = {
77126,
},
["Omega Stance Spider Effect"] = {
77127,
},
["Interrumpir ritual"] = {
77129,
87026,
87142,
181690,
},
["Purificar espíritu"] = {
77130,
173153,
210263,
210266,
254420,
262350,
267598,
},
["Ver profeta de porcelana"] = {
77132,
},
["Omega Stance Stalker Visual"] = {
77137,
},
["Invocar cuerpo de Loramus"] = {
77159,
},
["Descarga de nimbo"] = {
77160,
292643,
295811,
},
["Undying Pirate Transform Aura"] = {
77192,
},
["Undead Officer Transform Aura"] = {
77193,
},
["Harrison Transform Aura"] = {
77195,
},
["Ver profeta de peltre"] = {
77207,
},
["Loramus Ritual Aura"] = {
77211,
},
["Loramus Ritual Eye Beam"] = {
77214,
},
["Maestría: Aflicciones poderosas"] = {
77215,
},
["Maestría: Maestro demonólogo"] = {
77219,
},
["Maestría: Energías caóticas"] = {
77220,
},
["Maestría: Elementos mejorados"] = {
77223,
},
["Blindaje de armadura"] = {
77224,
154907,
297166,
342849,
},
["Maestría: Sanación profunda"] = {
77226,
},
["Cosmetic - Lightning Storm Cloud 2"] = {
77227,
},
["Cámara"] = {
77229,
},
["Arrancar armadura"] = {
77231,
},
["Ola de roca"] = {
77234,
167054,
},
["Galak Stormer: Lightning Channeling & Lightning Storm Cloud 2"] = {
77236,
},
["Armadura voladora"] = {
77237,
},
["Puños cargados"] = {
77238,
156759,
156764,
326562,
338638,
338966,
454191,
},
["Inferno enfurecido"] = {
77241,
77262,
391479,
391520,
391544,
391550,
391551,
391552,
391555,
392119,
394415,
394416,
397713,
397718,
405659,
417634,
419330,
419343,
419352,
420866,
420867,
422548,
426994,
426995,
426996,
429557,
429560,
429568,
},
["Quest Complete - The Altar of Storms"] = {
77250,
},
["Erupción de lava"] = {
77273,
97317,
145618,
152809,
163111,
163112,
375397,
392217,
392225,
396178,
396179,
396180,
406581,
},
["Aporrear peltre"] = {
77275,
},
["Pies calientes"] = {
77276,
77277,
393004,
1263476,
1263491,
},
["Punto caliente"] = {
77278,
77279,
77280,
},
["Pewter Pounder Quest Completion"] = {
77281,
},
["See Harrison Final"] = {
77282,
},
["Battlemaiden Vision 1 Kill Credit"] = {
77283,
},
["Battlemaiden Vision 2 Kill Credit"] = {
77284,
},
["Battlemaiden Vision 3 Kill Credit"] = {
77285,
},
["Shadow Cloak Field Aura"] = {
77286,
},
["Return Player to First Vision Point"] = {
77287,
},
["Shadow Cloak Deactivated"] = {
77288,
},
["Transform Bunny Ping - On First Vision"] = {
77289,
},
["Transform Bunny Ping - On Second Vision"] = {
77290,
},
["Transform Bunny Ping - On Third Vision"] = {
77291,
},
["Hoja de la doncella de batalla Naz'jar"] = {
77292,
},
["Forcecast Summon Battlemaiden, Vision 1"] = {
77293,
},
["Invocar prole de Sethria"] = {
77294,
},
["Equipo para calcar rudimentario"] = {
77295,
},
["Crear calco descuidado"] = {
77296,
},
["Crear calco rasgado"] = {
77297,
},
["Crear calco corrido"] = {
77298,
},
["Crear calco emborronado"] = {
77299,
},
["Rifleman Shoot Me"] = {
77300,
},
["Prisión de Altonato"] = {
77303,
77304,
77305,
77306,
77307,
},
["Invocar huevo de Aviana"] = {
77308,
},
["Summon Thisalee to Egg"] = {
77309,
},
["Turtle Parts 00"] = {
77310,
},
["Aura de Tótem de constricción"] = {
77311,
},
["Invocar dragonante"] = {
77312,
},
["Quemar tótem de constricción"] = {
77314,
},
["Invocar a druidas para rescatar huevo"] = {
77319,
},
["Summon Tamed Bombing Ray Alliance"] = {
77322,
},
["Invocar rescate de Thunk"] = {
77324,
},
["Forcecast Ruins Assault Alliance"] = {
77325,
},
["Invocar rescate de Rendel"] = {
77326,
},
["Enseña de Pezuña Quebrada"] = {
77327,
},
["Abandonar caja"] = {
77329,
},
["Explosivos improvisados"] = {
77330,
127408,
264955,
264970,
468988,
},
["Choquemática de Friegahexágonos"] = {
77332,
},
["Atadura de burbuja"] = {
77335,
77336,
77339,
},
["Bubble Bound Summon Effect"] = {
77337,
},
["Bubble Bound Summon Trigger"] = {
77338,
},
["Bombing Run Finished, Near Side"] = {
77340,
},
["Muerte instantánea de Atadura de burbuja"] = {
77341,
},
["Bombing Run Finished, Far Side"] = {
77342,
},
["Forcecast Bombing Run Complete, Near Side"] = {
77343,
},
["Forcecast Bombing Run Complete, Far Side"] = {
77344,
},
["Llamada de la tormenta"] = {
77345,
190863,
190865,
190881,
193755,
208621,
266977,
266978,
278582,
285259,
392382,
393079,
393083,
393087,
471706,
},
["Cohete de señalización"] = {
77346,
},
["Bomba acuática"] = {
77347,
77349,
77350,
77351,
145206,
145208,
},
["Estado de oscuridad"] = {
77348,
77458,
},
["Invocar a Morcillo"] = {
77352,
},
["Transformación de dragón"] = {
77355,
77358,
109232,
307024,
405237,
},
["Phase Shift 4: Ruins of Vashj'ir"] = {
77359,
},
["¡Sorprendido con las manos en la masa!"] = {
77360,
},
["Portal-Sentry Trigger Aura"] = {
77361,
},
["Suministro de aire"] = {
77362,
},
["Portal-Sentry Validation Aura"] = {
77363,
},
["Examinando"] = {
77364,
187307,
188183,
203396,
210122,
211629,
214263,
215521,
215523,
215525,
215527,
215528,
220937,
228020,
228933,
228936,
250855,
250856,
250857,
301196,
310825,
315877,
318049,
326164,
357027,
359092,
359453,
359463,
359623,
360397,
360398,
360399,
360400,
362434,
363545,
366136,
372812,
381332,
386796,
1229750,
1229753,
1233145,
1233358,
1233359,
1233486,
1233864,
1235083,
1235089,
1235092,
1235094,
1276908,
1276931,
1285657,
1287656,
1287765,
1287863,
1288527,
1289381,
1309816,
1309849,
},
["Gimme Shelter! Kill Credit"] = {
77365,
},
["Bendición de Hablaolas"] = {
77367,
77368,
381946,
},
["Transformación de Battok"] = {
77369,
},
["Resolución del cazador de demonios"] = {
77371,
},
["Agarre demoníaco de Loramus"] = {
77372,
},
["Apalear"] = {
77373,
181394,
185409,
270022,
271371,
271484,
275366,
275654,
276164,
347210,
392698,
445706,
445741,
455022,
471760,
1321348,
1321350,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
