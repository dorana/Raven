local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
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
["Life of the Party: Summon Bucket"] = {
66931,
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
390404,
417561,
417633,
455111,
455116,
455119,
455121,
455124,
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
["Recoger carnaza"] = {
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
},
["Mirada pasmada"] = {
66758,
},
["Espumarajo"] = {
66759,
86872,
182666,
228174,
278143,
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
261731,
282898,
282945,
291263,
320144,
320145,
330434,
450580,
452715,
452716,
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
455393,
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
223355,
223357,
223361,
223364,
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
436856,
436868,
},
["Quest Phase - Defend the Gates"] = {
66886,
},
["Lanzagranadas"] = {
66893,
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
346250,
},
["Pulverizador paralizador"] = {
66901,
},
["Pulverizador ardiente"] = {
66902,
},
["Martillo de la justicia"] = {
66903,
66904,
66905,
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
415131,
424674,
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
["Eliminar aura"] = {
66932,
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
["Rompepuntas de saronita"] = {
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
},
["Lluvia de Luz"] = {
67196,
67197,
102406,
102407,
125604,
279873,
279874,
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
["Item - Shaman T9 Enhancement 2P Bonus (Stormstrike)"] = {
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
188951,
218934,
262767,
262820,
289021,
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
338268,
342833,
343139,
346732,
365920,
365938,
365945,
383927,
439016,
439017,
466771,
466794,
466800,
466804,
470131,
1216847,
1216849,
1216850,
1217112,
1217707,
1217820,
1224360,
1224362,
1226259,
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
1279395,
1286668,
1286671,
1286986,
1289501,
1290282,
1290975,
1294043,
1294625,
1299132,
1299250,
1299548,
1300039,
1302186,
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
1312747,
1313453,
1314198,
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
283321,
300946,
1287968,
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
299253,
305488,
305499,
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
["Acometida de zerguezno"] = {
67397,
1224657,
1224666,
1224667,
},
["Zerguezno periódico"] = {
67398,
1224658,
1224660,
1224664,
},
["Zerguezno pasivo"] = {
67399,
1224659,
1224661,
1224663,
},
["Ataque de zerguezno"] = {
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
305541,
306817,
309650,
316918,
316920,
321073,
321930,
322332,
322334,
329907,
343291,
343292,
343766,
349900,
350504,
350516,
350524,
350551,
350620,
350621,
350782,
350783,
350785,
350786,
350787,
350788,
352185,
355654,
355655,
355656,
355657,
355658,
355659,
355660,
359271,
359279,
362547,
362548,
362549,
362550,
362551,
362552,
372868,
372869,
372870,
372871,
372872,
372873,
372874,
},
["Bendición Tralladón"] = {
67591,
},
["Knockback Periodic"] = {
67601,
99908,
351069,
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
208428,
210922,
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
["Levantar a muerto Arelas Estrellaclara"] = {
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
["Levantar a muerto Jaeren Jurasol"] = {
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
455241,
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
289212,
369074,
374122,
1246151,
1249135,
1254942,
},
["Golpeando"] = {
67869,
260289,
264918,
292181,
292191,
292192,
326640,
326643,
326664,
430982,
431653,
431656,
431658,
462130,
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
["Invocar Carga arcana"] = {
67922,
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
317530,
361869,
363264,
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
279236,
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
454843,
454847,
},
["Rescatar a Krennan"] = {
68219,
68228,
},
["Montar a Hydronis"] = {
68220,
},
["Invocar caballo de Cringris"] = {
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
["Invocar asesino Renegado"] = {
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
["Embelesar a Lord Azrethoc"] = {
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
["Bramido de Lord Azrethoc"] = {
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
338147,
338148,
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
["Invocar carga Arcana"] = {
68601,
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
["Invocar Cringris personal"] = {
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
394644,
394648,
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
241362,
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
1291131,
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
405412,
405415,
405416,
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
412571,
412572,
412573,
456598,
459258,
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
455944,
469296,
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
["Ímpetu oscuro"] = {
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
},
["Embozo de runas"] = {
69056,
},
["Cementerio de púas osarias"] = {
69057,
73142,
165842,
273088,
273089,
273090,
},
["Descarga de friosombra"] = {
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
315178,
315180,
315543,
320196,
320197,
329865,
331223,
331224,
357480,
1256874,
1256876,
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
217017,
229596,
243398,
248320,
249238,
265427,
287825,
326868,
355561,
},
["Barrera Crepuscular"] = {
69135,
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
1271074,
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
205362,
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
280014,
280169,
280170,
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
},
["Explosión incineradora"] = {
69401,
69402,
70174,
70175,
202290,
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
199853,
288307,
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
1246803,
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
228731,
231295,
231296,
231298,
267364,
267382,
267385,
271487,
271491,
271596,
277249,
303831,
303832,
304076,
304077,
304079,
304083,
313363,
341839,
343435,
406057,
406058,
456879,
456880,
456884,
1213426,
1213427,
1227280,
1227621,
1243723,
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
250592,
254731,
258854,
263344,
263362,
275300,
308179,
310586,
311775,
311848,
315257,
330931,
330938,
330948,
423256,
434722,
434723,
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
263123,
263124,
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
412636,
466753,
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
368791,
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
380154,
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
234026,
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
269043,
269626,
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
236126,
236127,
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
195446,
195448,
200202,
205027,
205766,
210268,
216291,
216294,
288980,
338325,
342736,
342744,
386855,
},
["Escalofrío penetrante"] = {
70107,
70109,
370898,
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
314103,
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
},
["Whirlwind Visual (Quel'Delar)"] = {
70300,
},
["Summon Alliance"] = {
70301,
180924,
181906,
181909,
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
234399,
357224,
357225,
378146,
413961,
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
},
["Llevar barril"] = {
70350,
131820,
249732,
260516,
302318,
306708,
312430,
317266,
317397,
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
282527,
430713,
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
148820,
148821,
175292,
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
["Estandarte del Filo Ardiente"] = {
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
160606,
180442,
180444,
196633,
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
254830,
254869,
255889,
256330,
257991,
258632,
258654,
261753,
264831,
341409,
341410,
368994,
369194,
369389,
369390,
369440,
370089,
371064,
417462,
453499,
461287,
461471,
470110,
1242230,
1256761,
1288072,
1290613,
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
73923,
73924,
73925,
73927,
73928,
73929,
73930,
73931,
73932,
73933,
73934,
73935,
73936,
73937,
73938,
73939,
73940,
73941,
73942,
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
["Talismán de Belysra"] = {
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
259921,
259928,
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
299854,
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
["Desertor de calabozos"] = {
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
},
["Cabeza de quesito"] = {
71230,
},
["Mograine Forge Gossip"] = {
71231,
},
["Abalanzamiento salvaje"] = {
71232,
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
["Tiempo de descanso de calabozo"] = {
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
224413,
390451,
423227,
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
},
["Condensador de inquina"] = {
71406,
71545,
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
["+10 de pesca"] = {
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
449282,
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
287843,
310787,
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
220881,
},
["The Biggest Egg Ever: Egg Fountain"] = {
71608,
},
["Ecos de Luz"] = {
71610,
71641,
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
370610,
400226,
410814,
1294487,
1302703,
1307465,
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
["Nube de peste Renegada"] = {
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
150813,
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
255503,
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
["Ataque de asesino alimaña"] = {
71847,
},
["Asesino alimaña"] = {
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
1292499,
1297029,
1297030,
1317601,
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
288014,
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
["Lamento de la Reina alma en pena"] = {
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
305768,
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
159386,
168404,
168406,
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
1229455,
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
186426,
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
285222,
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
196078,
196925,
273081,
273082,
273083,
273084,
273085,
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
172701,
177405,
177406,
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
["Aroma de sangre"] = {
72769,
72771,
81690,
123857,
124389,
124390,
124434,
125478,
126063,
169752,
193532,
196801,
196828,
196838,
198800,
210663,
210664,
213887,
213888,
270588,
277679,
277731,
285564,
285646,
322871,
342794,
381799,
394080,
1265355,
1265399,
1310378,
1310428,
1310433,
1310434,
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
["Cringris marca a Crowley"] = {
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
["Botas con súper cohetes propulsores"] = {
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
317961,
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
333693,
450384,
454679,
454680,
},
["Cosmetic - Corpse Explosion"] = {
73163,
251295,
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
279951,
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
["Ilustre gran Maestro de joyería"] = {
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
["Chorro de llamas"] = {
73491,
87238,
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
330753,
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
["Estallido sombrío"] = {
73510,
1231479,
},
["Escape de vapor"] = {
73511,
83382,
83383,
92399,
92401,
147865,
147866,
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
284447,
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
["Falla del Vacío"] = {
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
["Infusión de vacío"] = {
73700,
77461,
77470,
161578,
207048,
207058,
242848,
243416,
244300,
244303,
251623,
251692,
254580,
288525,
307334,
307377,
417327,
450088,
450089,
450090,
450093,
},
["Piernas de mar"] = {
73701,
74516,
75966,
76377,
86672,
99828,
194615,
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
194912,
198299,
211805,
218552,
218553,
218557,
218563,
260084,
260086,
260090,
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
272675,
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
152530,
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
245549,
267999,
298488,
300434,
305961,
306204,
330393,
340622,
389129,
454694,
1213352,
1245186,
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
["Raptor de montar"] = {
74030,
},
["Message For Saurfang: Summon Raptor"] = {
74031,
},
["Message For Saurfang: Quest Accept"] = {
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
260918,
260950,
261103,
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
382688,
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
104417,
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
["Caminaviento"] = {
74243,
76534,
76557,
166812,
166841,
166842,
175362,
175367,
175368,
183480,
},
["Surcar el viento"] = {
74244,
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
["Pasos del asesino"] = {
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
},
["Ilustre gran maestro encantador"] = {
74259,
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
298616,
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
372209,
372210,
372211,
394966,
394967,
394968,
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
107828,
148939,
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
1226628,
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
263345,
365680,
365681,
365682,
369184,
369268,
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
189984,
200185,
204808,
206920,
210227,
210234,
210236,
212834,
222110,
225899,
247009,
425873,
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
105579,
105580,
105611,
105612,
105613,
105615,
105657,
105659,
105661,
105662,
105663,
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
194116,
243720,
244682,
245423,
254276,
255799,
258695,
259492,
263220,
264816,
265300,
265906,
266943,
267051,
270377,
272373,
272734,
273129,
273138,
273619,
278796,
278828,
278829,
278832,
278839,
278843,
278845,
278846,
278852,
278854,
278855,
278856,
283939,
284021,
284672,
471537,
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
396406,
396439,
396455,
396463,
396552,
396891,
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
["¡Sujétate fuerte!"] = {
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
262976,
262977,
341867,
418711,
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
},
["Summon Vashj'ir Fathom-Stalker (for NPC)"] = {
74861,
},
["Tyrus Cuerno Negro está cautivo"] = {
74862,
},
["Favor de los Loa"] = {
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
1232785,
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
["Recoger rana de Sen'jin"] = {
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
["Descarga de flechas incendiarias"] = {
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
187018,
190305,
190320,
191491,
191922,
192080,
192137,
192409,
192411,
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
210090,
210190,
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
259062,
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
265617,
265620,
265622,
265718,
278166,
278228,
279528,
282148,
283212,
287625,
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
309691,
310009,
310342,
311645,
311954,
318422,
333013,
333036,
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
432261,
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
467431,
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
["Brumagris"] = {
74972,
},
["Bajar"] = {
74974,
75070,
240576,
303871,
343826,
377135,
426657,
1214626,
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
220963,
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
1227547,
1255192,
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
231249,
239661,
288251,
308762,
353464,
392055,
396827,
419254,
453267,
453285,
453289,
453302,
453303,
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
1298457,
1298460,
1298462,
1298466,
1298591,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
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
171112,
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
254160,
254165,
272644,
},
["Toshe's Vortex Trigger"] = {
75109,
},
["Coche teledirigido (azul) Mirar y Pacificar"] = {
75110,
},
["Control del autito chocón azul"] = {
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
367379,
367380,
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
},
["Sueño de Muro Celeste"] = {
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
["Caballito de mar Vashj'ir"] = {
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
["Invocación de la llama de las sombras"] = {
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
["Llama de las sombras invocada"] = {
75235,
},
["Transformación de barrita de carne seca"] = {
75236,
},
["Nova de pirosombra"] = {
75238,
203346,
222575,
222576,
410139,
},
["Snuffle Cue"] = {
75239,
},
["Pisotón retumbante"] = {
75241,
360213,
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
320007,
320019,
320465,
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
1250379,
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
230442,
237599,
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
413426,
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
381358,
381360,
381361,
381362,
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
394019,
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
407124,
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
336166,
350831,
433115,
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
209138,
361082,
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
223620,
225042,
232350,
232357,
232358,
232364,
287042,
307274,
307283,
309624,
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
209873,
216346,
250485,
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
213743,
213748,
261906,
261909,
261914,
261915,
393985,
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
198242,
219535,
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
1214215,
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
1261283,
1261284,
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
75991,
162896,
162897,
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
400864,
400878,
400887,
400889,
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
472111,
},
["Crecimiento desenfrenado"] = {
75790,
164290,
164294,
164295,
164296,
164302,
164306,
164375,
164554,
164556,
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
["Agentes listos"] = {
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
148816,
172181,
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
449447,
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
194678,
194680,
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
373628,
413544,
413545,
413547,
413617,
418227,
423710,
423714,
423717,
426692,
429860,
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
277536,
277547,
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
232720,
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
450047,
450048,
1271301,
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
["Mindbender Player Vehicle Aura"] = {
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
413891,
413892,
413893,
413894,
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
194206,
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
153679,
153732,
153735,
167246,
167514,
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
422420,
426733,
427429,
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
163289,
163297,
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
311622,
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
150504,
176028,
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
408476,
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
92432,
92433,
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
["Golpe de sombra"] = {
76590,
288694,
295214,
295215,
296142,
296155,
310780,
422414,
432675,
432743,
474511,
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
},
["Summon Spinning Trident Bunny"] = {
76602,
},
["Desgarro de vacío"] = {
76604,
76609,
199598,
426913,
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
403601,
403602,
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
["Quemadura de Caos"] = {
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
265579,
268930,
268934,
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
1241512,
1241828,
1241829,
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
187818,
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
["Maestría: Asesino potente"] = {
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
213864,
216389,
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
193755,
208621,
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
301196,
305476,
310825,
315877,
318049,
326164,
331103,
350708,
350710,
350711,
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
368022,
372812,
1248122,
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
},
["Transformación de Battok"] = {
77369,
},
["Resolución del cazademonios"] = {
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
["Adivinación"] = {
77375,
86382,
154873,
292080,
292081,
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
199037,
199038,
},
["Scoop Sand"] = {
77414,
},
["Lanzar porquería"] = {
77415,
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
201988,
},
["Ráfaga de vacío"] = {
77475,
153320,
170111,
186128,
186129,
186130,
280056,
294638,
294639,
294640,
315919,
318525,
318532,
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
218281,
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
151820,
162671,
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
263330,
268975,
274603,
275757,
275758,
284671,
285689,
288790,
305504,
312113,
333229,
337114,
337727,
347929,
347930,
372280,
429628,
469263,
1226278,
1226440,
1226840,
1231169,
1238239,
1239006,
1248669,
1249333,
1251028,
1312429,
1312464,
1312486,
1312488,
},
["Golpe de sangre"] = {
77558,
87359,
186729,
262750,
},
["Llameante"] = {
77559,
244473,
248815,
413488,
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
["Portal de Caos"] = {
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
["Sangre vil"] = {
77645,
80174,
162908,
167129,
180248,
202314,
202315,
215284,
431146,
},
["Vil-imbuido"] = {
77647,
84325,
206980,
217905,
217908,
217912,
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
383055,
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
["Látigo de vacío"] = {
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
1264138,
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
332512,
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
181361,
195528,
195539,
195541,
215666,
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
["Armando mina terrestre"] = {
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
198576,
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
295794,
296017,
300479,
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
},
["Sonic Breath Summon"] = {
78091,
},
["Rastrear"] = {
78092,
99826,
178842,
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
["Armadura para piernas agostada"] = {
78169,
78419,
},
["Armadura para piernas Crepuscular"] = {
78170,
78420,
},
["Armadura para piernas de dragontina"] = {
78171,
78477,
},
["Armadura para piernas de carboescamas"] = {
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
268214,
303162,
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
278614,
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
233827,
233828,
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
322712,
348003,
404746,
459315,
1233982,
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
190917,
199738,
199745,
207886,
267978,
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
177764,
178006,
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
["Escudo de púas de elementium"] = {
78835,
78859,
94660,
95333,
95334,
95336,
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
170964,
327879,
356926,
356927,
357941,
357949,
357952,
365740,
367960,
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
324683,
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
285420,
1231043,
},
["Fragmentos de tierra"] = {
79088,
81563,
84931,
84934,
84935,
84945,
151124,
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
386993,
392285,
395174,
},
["Cortar y rebanar"] = {
79175,
79176,
133056,
133057,
262308,
263313,
337214,
383873,
383877,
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
167199,
170874,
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
193401,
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
386831,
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
260096,
278390,
288422,
293859,
},
["Controlar Akil'darah"] = {
79500,
},
["Summon Clone Bunny"] = {
79502,
},
["Habla de emoticono"] = {
79506,
375002,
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
["Antorcha Tiki"] = {
79513,
96810,
96822,
},
["Phase Shift 19: Abyssal Breach"] = {
79514,
},
["Pierna rota"] = {
79517,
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
243391,
248712,
254961,
254964,
254965,
254969,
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
260533,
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
292133,
292200,
292426,
295260,
301968,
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
268604,
268605,
378063,
1247193,
},
["Bola de Fuego Crepuscular"] = {
79564,
100015,
105555,
105556,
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
["Agilidad Tol'vir"] = {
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
255157,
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
["Ráfaga arcana"] = {
79868,
234254,
250171,
252608,
301166,
301167,
303295,
303629,
303657,
303672,
371670,
371671,
384269,
384271,
384272,
401092,
412488,
1249138,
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
337407,
337411,
365991,
365995,
365997,
370200,
370201,
420088,
455359,
455360,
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
["Vanguardia hemorrágica"] = {
80028,
466860,
1215218,
1218318,
1229338,
},
["Tajo llameante"] = {
80031,
163662,
163664,
163665,
163668,
163669,
163670,
173828,
173829,
173830,
384597,
397011,
407544,
407547,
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
1283609,
1283610,
1283611,
1283617,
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
301012,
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
411082,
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
["Poción de búsqueda de tesoros"] = {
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
196191,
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
["Descarga de Fuego vil"] = {
80344,
104318,
138747,
150688,
191434,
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
220070,
220071,
288293,
296644,
299137,
299138,
299139,
299894,
383031,
411023,
418085,
418086,
418091,
435472,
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
["Destrozar racimo de cristal de jade"] = {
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
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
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
474307,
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
["Poción del Tol'vir"] = {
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
241828,
254877,
315413,
329909,
343072,
372701,
395402,
395404,
395407,
417945,
466865,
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
1261049,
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
403838,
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
259829,
269644,
304820,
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
105208,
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
272648,
305449,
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
357657,
422250,
422272,
422273,
422294,
1259409,
1259413,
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
290238,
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
394943,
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
348618,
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
166902,
166926,
166927,
403443,
403450,
435148,
435165,
456275,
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
["Empuñadura de titán: Furia enfilada"] = {
81099,
},
["Cueracero"] = {
81122,
192081,
201629,
231070,
292601,
389157,
426512,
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
298669,
298671,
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
195450,
198589,
202818,
202819,
212800,
292222,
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
429570,
429573,
429575,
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
},
["Veneno Alaorgullo"] = {
81376,
},
["Phase 21 - HORDE Neptulon Event"] = {
81377,
},
["Golpe con salto"] = {
81378,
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
235592,
235599,
248397,
248406,
281208,
281209,
281210,
288424,
288425,
288426,
299819,
299848,
342905,
356364,
358109,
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
401286,
401378,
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
["Abriendo cercado de Roca Negra"] = {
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
},
["Sombras desatadas"] = {
81571,
325594,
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
["Contrición"] = {
81749,
81751,
94472,
194384,
195178,
292010,
292011,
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
203004,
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
161006,
186527,
187114,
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
257747,
259721,
304196,
304199,
304201,
415667,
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
279091,
336153,
336154,
},
["Rezo de la diosa luna"] = {
82169,
88813,
1270773,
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
["Invocar alfazaque"] = {
82188,
82190,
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
210257,
241358,
245357,
247196,
267367,
305671,
326926,
332673,
350270,
397498,
397723,
397891,
397895,
421009,
462043,
1216492,
1228290,
1236921,
1236978,
},
["Respiración subacuática"] = {
82367,
},
["Machaque frontal"] = {
82376,
},
["Fangoso"] = {
82383,
153270,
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
["Explorers' League Digsite: Taxi Flight"] = {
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
384760,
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
},
["Llamas crecientes"] = {
82636,
82639,
82643,
163284,
282037,
422528,
422529,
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
301011,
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
},
["Ojo de la tormenta"] = {
82724,
89107,
136824,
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
259978,
259981,
259985,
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
186538,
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
240230,
249666,
249667,
249668,
249671,
251624,
254996,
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
355167,
355173,
356200,
360391,
375613,
378880,
386875,
404443,
405804,
412251,
430222,
430228,
1266151,
1266165,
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
404278,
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
},
["Vara relámpago"] = {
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
156498,
156501,
156505,
156507,
156509,
156733,
168391,
168466,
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
["Levantar a Renegado"] = {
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
330722,
431003,
460523,
1223432,
1303864,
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
["Escoltando a Zen'Kiki"] = {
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
351371,
351381,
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
231637,
247396,
295773,
295775,
295776,
295816,
295826,
295827,
1244409,
1244418,
},
["Toma de tierra"] = {
83581,
116610,
139252,
204719,
},
["Invocar murciélago Renegado"] = {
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
["Aura de murciélago Renegado"] = {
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
1315935,
83640,
90394,
90395,
90923,
90925,
113344,
186727,
186728,
197039,
335096,
461288,
473995,
474001,
474335,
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
289028,
292278,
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
279908,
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
["Cachorro de mar orco"] = {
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
300423,
300984,
300985,
300986,
300987,
336010,
369906,
409463,
410951,
1233782,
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
287815,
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
1289720,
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
364075,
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
278092,
278093,
278096,
328969,
419460,
464635,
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
253555,
263800,
281053,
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
["Invocar caballo de guerra Renegado"] = {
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
["Soldado de caballería Renegado"] = {
84177,
},
["Petrified Gloom Bat Cover"] = {
84178,
},
["General Trigger 01"] = {
84179,
84194,
270887,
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
["Invocar a Lady Jorobas"] = {
84268,
86753,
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
93995,
85913,
86271,
86783,
87669,
90745,
91429,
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
280513,
288201,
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
231770,
241511,
257607,
257854,
1282404,
1292875,
1307352,
},
["Empapar"] = {
84306,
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
175328,
175354,
175363,
176352,
180194,
180201,
180206,
227326,
231367,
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
281532,
284076,
285241,
285242,
285244,
285249,
310656,
321200,
321201,
325496,
326143,
337925,
349792,
444445,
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
223008,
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
188644,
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
233962,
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
275336,
404238,
427518,
447996,
456045,
456046,
456047,
456048,
456049,
},
["Empedrado"] = {
84597,
141200,
141201,
397705,
},
["Viento arremolinado"] = {
84598,
131682,
131683,
131684,
131693,
131694,
154663,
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
348617,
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
277409,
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
169688,
184927,
},
["Desguarnecer"] = {
84832,
207777,
359282,
386488,
386490,
390515,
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
364373,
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
301491,
303540,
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
147115,
147116,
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
314054,
315576,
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
236457,
255809,
298705,
301180,
301190,
301428,
302036,
305085,
322893,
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
281699,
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
179475,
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
294204,
294210,
300294,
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
204237,
208093,
210985,
211699,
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
260068,
263540,
263544,
263563,
263600,
263603,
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
221842,
387852,
1218007,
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
306396,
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
237957,
},
["Mina terrestre periódica"] = {
85523,
},
["Poder de los Renegados"] = {
85524,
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
["Tromba de luz"] = {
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
1264696,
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
},
["Hechizo de chat de compañía"] = {
85848,
},
["Muñeca de Pamela: Invocar"] = {
85849,
},
["Alma de vacío"] = {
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
229273,
231932,
232354,
232397,
233629,
235647,
238601,
256838,
257387,
289932,
312418,
317780,
324813,
339586,
352846,
352932,
355776,
356030,
356634,
358867,
363810,
368867,
383606,
404574,
421833,
421860,
421862,
449502,
463397,
463758,
465320,
467241,
1216189,
1216653,
1219095,
1219488,
1231763,
1313734,
1318408,
1318414,
1319488,
},
["Cerrar"] = {
86135,
86312,
257388,
289933,
324814,
352977,
},
["Animus de peste"] = {
86137,
},
["FX de transformación de combate de Cringris"] = {
86141,
},
["Vendaval cortante"] = {
86182,
239432,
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
414573,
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
371986,
381558,
381560,
382622,
382627,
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
1294953,
1294955,
1300349,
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
210243,
265932,
311099,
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
["Libro del fuego fatuo sentido de Lord Rottington"] = {
86640,
},
["Guía de ingeniería de calabozos"] = {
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
["The Baron's Cannon - Parachute Periodic (South to Baba's)"] = {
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
390667,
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
197697,
200098,
214697,
214766,
220364,
221238,
221250,
256492,
259055,
262823,
265610,
268782,
272612,
278103,
278104,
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
303470,
323328,
338755,
338757,
348492,
348493,
349292,
353079,
355140,
355152,
355178,
355182,
355193,
355213,
355227,
355242,
355443,
357299,
357301,
357307,
357319,
358928,
361757,
361898,
362113,
362297,
365763,
368483,
368486,
368487,
370480,
374373,
374579,
374608,
375310,
375858,
377924,
384768,
386739,
386777,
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
411996,
464709,
465893,
468174,
474250,
474270,
474508,
474518,
474558,
1213605,
1213606,
1213999,
1217781,
1219563,
1221103,
1233199,
1242639,
1243820,
1246454,
1246641,
1246710,
1246719,
1250180,
1260304,
1283683,
1283698,
1286607,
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
["Forma de piedra Tol'vir"] = {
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
280583,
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
301737,
301742,
376657,
376658,
376659,
393914,
393915,
393917,
397023,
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
},
["Invocar arañitas"] = {
87084,
155215,
227307,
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
205900,
209714,
212229,
212230,
278820,
294329,
296135,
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
165407,
167161,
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
["Dardo afilado"] = {
87341,
193258,
248988,
270302,
270510,
272693,
272704,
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
208258,
236067,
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
300947,
428643,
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
177600,
177602,
189766,
192082,
204147,
204475,
204477,
214812,
223114,
226872,
260633,
260634,
269914,
270155,
275877,
319541,
319559,
319569,
370138,
371812,
374797,
384761,
385098,
385106,
385170,
392424,
410998,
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
["Impulso salvaje"] = {
87840,
94098,
205673,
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
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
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
["Galleta de chocolate"] = {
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
["Lebistes escabechado"] = {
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
472663,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
