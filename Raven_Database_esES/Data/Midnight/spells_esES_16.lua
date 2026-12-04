local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Segar izquierdo"] = {
403731,
405228,
},
["La Dama de los Sueños"] = {
403732,
403733,
},
["Fuerza de Wrathion"] = {
403735,
403736,
403738,
},
["Rugido de ignición"] = {
403740,
403747,
404975,
409853,
409854,
413546,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Hoja de justicia mejorada"] = {
403745,
},
["Meteorito ígneo"] = {
403748,
404732,
407253,
},
["Destruir pilón de tierra"] = {
403750,
403764,
},
["Destruir juguete"] = {
403751,
},
["Llevando un corazón de tierra"] = {
403754,
},
["Destruir misil de juguete"] = {
403757,
},
["Destruir pilón de fuego"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Llevando un corazón de fuego"] = {
403762,
},
["Void Blossom - Test FX Max A"] = {
403768,
},
["El Atemporal"] = {
403770,
403773,
},
["Machaque sombrío"] = {
403772,
403774,
},
["Emanaciones ácidas"] = {
403776,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Emanaciones básicas"] = {
403780,
},
["Pluma prendida"] = {
403786,
},
["Zarpazo sañoso"] = {
403790,
},
["Segar derecho"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
405952,
405954,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["¡A recoger!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Hoja de venganza"] = {
403826,
},
["Pisotón de Sombras demencial"] = {
403827,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["Poder parasitado"] = {
403838,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Campo abrasador"] = {
403855,
403856,
403857,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["Generar de nuevo"] = {
403867,
1288210,
1300040,
},
["Barra de poder alternativa"] = {
403875,
},
["Fácil de asustar"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["Taivan al rescate"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Difusión tóxica"] = {
403890,
403893,
},
["¡Más problemas!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Hender realidad"] = {
403903,
403908,
403964,
407936,
},
["Napalm de guanita"] = {
403906,
403907,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["Tiempo en descomposición"] = {
403910,
405672,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Acelerando el tiempo"] = {
403912,
405671,
},
["Absorbiendo recuerdos temporales"] = {
403913,
},
["Explotar filón de oro"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Cosmetic - Fire + Smoke Trail"] = {
403916,
468393,
},
["Skip Scene (DNT)"] = {
403917,
},
["Impartir recuerdo"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Ciclón virulento"] = {
403940,
403947,
403948,
404317,
},
["Enfoque galvánico"] = {
403941,
403943,
403950,
403959,
403974,
404004,
},
["Concentración intensa"] = {
403949,
},
["[DNT] Destroyed"] = {
403951,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Martillo y yunque"] = {
403955,
433717,
433718,
433722,
1271674,
},
["Powering Shield [DNT]"] = {
403957,
},
["Buscador de oro"] = {
403958,
},
["Sosteniendo runa de Tierra"] = {
403961,
403969,
403972,
403980,
},
["Vial alquímico"] = {
403965,
403990,
404020,
},
["Despertar Marea de Hierro"] = {
403966,
403967,
},
["Vesania del inquisidor"] = {
403975,
403976,
},
["Fragmento de la mente"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403981,
403985,
404024,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["Comida de fogata"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Romper cuba"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
404005,
},
["Perdidos en el espacio"] = {
404008,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Golosina de vástago rubí"] = {
404012,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Invocar aberraciones"] = {
404016,
},
["Bakar de pelo negro"] = {
404018,
},
["Cambiamareas"] = {
404019,
404072,
},
["Sosteniendo runa de Fuego"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["[DNT] Carrying Crate"] = {
404036,
422098,
},
["Aniquilación umbría"] = {
404038,
404045,
404068,
405433,
405434,
405436,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["Martillos benditos"] = {
404047,
404139,
404140,
410640,
},
["Matar al guardián del portal Cindra"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Sosteniendo la llave de fuego"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Sosteniendo el fragmento del guardián del portal de fuego"] = {
404061,
404339,
},
["Sosteniendo la llave de tierra"] = {
404064,
404065,
404066,
},
["Matar a la guardiana de portal Rocani"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["Favor de la tormenta y la llama"] = {
404074,
},
["Cuba rajada"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Favor de la escarcha y la tierra"] = {
404078,
},
["Engendrar experimento fallido"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - End Scenario RTC"] = {
404088,
407538,
411844,
412426,
412616,
},
["Collar de piraña milmordiscos"] = {
404089,
404113,
},
["Trozos de morrocotudo"] = {
404090,
404114,
},
["Aceite de hígado de Skrog"] = {
404091,
404115,
},
["Polvo de pescado \"multiusos\" de Norukk"] = {
404092,
404116,
},
["Pasta de caballa fermentada"] = {
404093,
404117,
},
["Tinta de calamar de las profundidades"] = {
404094,
404118,
},
["Cecina de cangrejo isleño"] = {
404095,
404119,
},
["Ojo de lubina"] = {
404096,
404120,
},
["Brúfalo a las siete especias"] = {
404097,
404121,
},
["Argalí a la llama de dragón"] = {
404098,
404122,
},
["Costillas de mamut carbonizadas tres veces"] = {
404099,
404123,
},
["Pato \"al volcán\""] = {
404100,
404124,
},
["Bayas verdes"] = {
404101,
404125,
},
["Fruta del dragón fresca"] = {
404102,
404126,
},
["Forraje jugoso"] = {
404103,
404127,
},
["Sagittata muerdescarcha deshidratada"] = {
404104,
404128,
},
["Patata de Ohn'ahra exquisita"] = {
404105,
404129,
},
["Masa de hojaldre"] = {
404106,
404130,
},
["Cacao en polvo thaldraszsiano"] = {
404107,
404131,
},
["Mezcla de cuatro quesos"] = {
404108,
404132,
},
["Raciones de sorpresa de escórpido"] = {
404109,
404133,
},
["Raciones de sopa de almejas de Minahonda"] = {
404110,
404134,
},
["Raciones de estofado de los Páramos de Poniente"] = {
404111,
404135,
},
["Raciones de ají aliento de dragón"] = {
404112,
404136,
},
["Cronoborrado"] = {
404141,
405478,
405696,
},
["Cronoborrar"] = {
404142,
404193,
405448,
},
["Extrayendo lanza"] = {
404144,
},
["Lanza extraída"] = {
404145,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["Potenciar artefacto"] = {
404158,
404254,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["Carro eliminado"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Desvanecimiento del Vacío"] = {
404169,
1234079,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["Invocación estática"] = {
404178,
404186,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["A ras del suelo"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["Aullido de piel de piedra"] = {
404189,
},
["Desafiar al destino"] = {
404195,
404196,
404197,
404240,
404381,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["¿B-bombas? ¡¿En mi mochila?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Presa Arcana"] = {
404204,
},
["Estocada iónica"] = {
404209,
},
["Grappling Hook Visual"] = {
404211,
413686,
414439,
441190,
441735,
470171,
1241670,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Tempestad hechicera"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Fractura del Vacío"] = {
404218,
404246,
410642,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["Soplo Arcano"] = {
404220,
1241107,
},
["Sentencia de mando"] = {
404222,
},
["Grabación de Neltharion"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Hojas ensombrecidas"] = {
404233,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["Bendición de la tierra"] = {
404243,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["Agarre agostador"] = {
404259,
404267,
404279,
404282,
404284,
404298,
},
["Package Dropped"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
409024,
409409,
409481,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Bebé a la espalda"] = {
404278,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Coacción infinita"] = {
404288,
407496,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["Susurros ahogados"] = {
404293,
404294,
404297,
404305,
404393,
404394,
404395,
},
["Meter la mano"] = {
404295,
404466,
404649,
404662,
},
["Técnica de la Mano Infinita"] = {
404296,
410239,
},
["Babosa disolvente"] = {
404299,
404664,
},
["Cortable"] = {
404302,
404304,
},
["Enjuiciador divino"] = {
404306,
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Sacando carne"] = {
404314,
},
["Esencia temporal"] = {
404315,
406523,
406528,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - Battle RP Starts, Companions Conversation"] = {
404325,
},
["Lanzar runa de tierra"] = {
404326,
},
["Lanzar runa de fuego"] = {
404327,
},
["Sosteniendo un trozo de tierra"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["Sosteniendo un trozo de fuego"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["Sosteniendo el fragmento del guardián del portal de tierra"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["Plegaria guiada"] = {
404357,
},
["Coger la gema"] = {
404359,
404699,
406939,
},
["Acercarte"] = {
404360,
},
["Demasiado lejos"] = {
404361,
},
["Agarrar gema"] = {
404362,
404397,
404700,
406938,
},
["Reloj de arena vacío"] = {
404369,
},
["Slime Spell U.I."] = {
404370,
404698,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["Ayudante de campo zaqali"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Florecimiento desolador"] = {
404384,
404403,
404405,
404417,
404422,
404425,
411030,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["Eclosión detonante"] = {
404388,
},
["Arpón de cazador"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Sangre de aparecido"] = {
404407,
404424,
404783,
404784,
404789,
404793,
407488,
408132,
408133,
},
["S1 - Start/Player Load In Conversation"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["Hechizos aleatorios"] = {
404421,
},
["[DNT] 10FX Earth Energy Sphere"] = {
404432,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Luz de justicia"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Salir de la babosa"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Ola de calor agostadora"] = {
404445,
404448,
},
["Restauración de pilar"] = {
404446,
407747,
},
["Camuflaje olfativo"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["Arma básica"] = {
404459,
},
["Cojín de preguntas"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Estilo de vuelo: surcacielos"] = {
404464,
},
["Rugido provocador"] = {
404467,
423120,
},
["Estilo de vuelo: constante"] = {
404468,
},
["Borrasca en espiral"] = {
404470,
404473,
404477,
404479,
404481,
404483,
404487,
404488,
404490,
404491,
404492,
404493,
404494,
},
["Cambiar estilo de vuelo"] = {
404471,
436854,
459987,
459988,
460002,
460003,
},
["Investigación de campo hostil"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Drop Crystal [DNT]"] = {
404497,
},
["Bloqueo de runas zafiro"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Recolección vacía"] = {
404505,
404689,
},
["Titilo de la nada"] = {
404507,
404691,
},
["Throw Frond [DNT]"] = {
404508,
},
["Rociada de cristal"] = {
404509,
},
["Eliminando imagen"] = {
404510,
411047,
},
["Anular rastro niffen"] = {
404511,
},
["Cólera del alto señor"] = {
404512,
},
["Eclipse agostador"] = {
404513,
404515,
404516,
404517,
},
["Piedras primordiales"] = {
404518,
404861,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["Bengala de las Sombras"] = {
404528,
},
["Belígero"] = {
404529,
405698,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Trampa eruptiva"] = {
404534,
404536,
404537,
404765,
404771,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["Aguas resonantes"] = {
404539,
},
["Golpes de cruzado"] = {
404542,
406833,
406834,
408385,
1226662,
1307499,
},
["Fragmentos de tiempo"] = {
404544,
404650,
405431,
},
["Superdescarga elemental"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Fragmentos Aceroinfernal"] = {
404553,
404593,
404595,
},
["Haciendo una bola de nieve"] = {
404554,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Bloqueo de runas musical"] = {
404559,
407945,
},
["Hundebarcos"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Cecina cuestionable"] = {
404578,
},
["Create Jerky [DNT]"] = {
404580,
},
["Negociar"] = {
404583,
},
["Réplica de barrera"] = {
404585,
404687,
410876,
},
["Pisotón de tormenta"] = {
404586,
404601,
404624,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["Combinar restos de receta"] = {
404592,
407373,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["Equipo de rata de receta"] = {
404614,
},
["Piedra impenetrable"] = {
404615,
404631,
},
["Vitalidad debilitada"] = {
404616,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Ciclón cortante"] = {
404626,
404627,
404629,
404630,
},
["Elemental de viento"] = {
404628,
},
["Pirosombra energizada"] = {
404632,
406719,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Vendaval detonante"] = {
404639,
},
["Brillo de botín, exterior"] = {
404641,
},
["Succionar poder elemental"] = {
404642,
404696,
},
["Poderío de Gholna"] = {
404645,
},
["Puñetazo ultrarrápido"] = {
404648,
404659,
404665,
404678,
},
["Todo a babor"] = {
404653,
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Desenrollar brillo plateado"] = {
404670,
},
["Bomba de humo de Efervesta"] = {
404671,
},
["Agarrar golondrina"] = {
404674,
},
["Poderío de Vakan"] = {
404676,
},
["Camino de pasarela"] = {
404677,
404679,
404685,
},
["Combinar babosas"] = {
404680,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["Rescisión"] = {
404705,
404711,
},
["Llamar mascota tocada por el Vacío"] = {
404706,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["Llamar mascota tocada por la ira"] = {
404717,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["Llama invocada"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Ataques azures"] = {
404726,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["Corriente ascendente súbita"] = {
404737,
405215,
406025,
407255,
407256,
},
["Bombardeo salobre"] = {
404738,
404739,
},
["Machaque del Cataclismo"] = {
404740,
},
["¡AY!"] = {
404742,
},
["Aura de Fyrakk"] = {
404749,
},
["Instrumento de reprensión"] = {
404752,
},
["Grito explosivo"] = {
404754,
},
["Salva de llamas vivas"] = {
404756,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
1213650,
1235837,
1235838,
1235839,
},
["Motivación codiciosa"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["Fuegos de Wrathion"] = {
404766,
404767,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["Golpe vacío"] = {
404769,
},
["Curso intensivo"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["Carga ejecutora"] = {
404778,
404782,
404785,
405428,
},
["Protocolo de reconstrucción"] = {
404779,
404799,
},
["Machacar tierra"] = {
404780,
404938,
404962,
},
["Fyrakk se acerca"] = {
404790,
421621,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["Salva de energía"] = {
404807,
},
["[DNT] Invis Tyr"] = {
404810,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["Saloma terrorífica"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["Fluir como el agua"] = {
404818,
404824,
404826,
404914,
404915,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["Congelación estancada"] = {
404831,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Aniquilación ígnea"] = {
404833,
},
["Poción brillante apestosa"] = {
404840,
405832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["Resistencia al viento"] = {
404853,
},
["Vientos zarandeantes"] = {
404855,
},
["El daño aumenta el aura de velocidad"] = {
404856,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["Cuidador de esporas"] = {
404859,
405727,
405728,
405729,
405734,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Tormenta de botarangs"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["Espejo del destino"] = {
404908,
412774,
413786,
},
["[DNT] Paint Pool"] = {
404918,
},
["Salva de géiseres"] = {
404919,
404924,
404928,
404934,
},
["Deber del capitán"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Alas de ébano"] = {
404930,
},
["Ira del capitán"] = {
404932,
},
["Impulso de ascenso"] = {
404933,
},
["Bloqueo de runas amatista"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Elección de talento extra"] = {
404946,
},
["Desgarro devastador"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Avión de lava"] = {
404950,
},
["Invocar al jefe de investigación Sytorian"] = {
404952,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Cancelar Seísmo sobre todos los jugadores"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Lanzar fragmento de inyector"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Tiempo de reutilización del zapacelerador"] = {
404984,
},
["Activar tótem"] = {
404989,
404991,
404992,
404993,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["Succionababas 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["Invocar a Voraxian"] = {
405007,
},
["Tirar de la cometa"] = {
405015,
},
["Deflagración umbría"] = {
405016,
405036,
405082,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["Colera del orden"] = {
405020,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["Ascenso llameante"] = {
405040,
405041,
},
["Esencia inestable"] = {
405042,
405063,
405074,
405077,
407327,
407452,
407499,
408462,
408486,
408559,
412045,
413550,
1232577,
1232578,
1292506,
},
["Lanzar Pirosombra"] = {
405043,
405048,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["Escena 5 de conversación JR de la entrada de Aberrus"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Escena 6 de conversación JR de la entrada de Aberrus"] = {
405060,
},
["Núcleo elemental oscurecido"] = {
405064,
},
["Núcleo de orbe zumbador"] = {
405066,
405211,
},
["Poder desbordante"] = {
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Envoltorio de Pirosombra"] = {
405076,
405764,
405765,
405766,
406753,
406764,
406770,
},
["Sombrero putrefacto"] = {
405081,
},
["Umbra persistente"] = {
405083,
405084,
},
["Ira llameante"] = {
405091,
406144,
406165,
411738,
411739,
426289,
426306,
},
["Aguas restauradoras"] = {
405101,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Suerte del invocador"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["Escudo cauterizador"] = {
405109,
},
["Maleficio crustáceo"] = {
405115,
405122,
405137,
405143,
405283,
406675,
},
["Traslación de Escarcha"] = {
405117,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["Depósito de serevita metamórfica"] = {
405120,
},
["Depósito de draconio metamórfico"] = {
405121,
},
["Lumbreflor luminiscente"] = {
405123,
},
["Amapola burbuja luminiscente"] = {
405124,
},
["Saxifraga luminiscente"] = {
405126,
},
["Pino retorcido luminiscente"] = {
405127,
},
["Sobrecargar depósito metamórfico"] = {
405131,
405140,
},
["Sobrecargar hierba luminiscente"] = {
405134,
},
["Sentidos de can de guerra"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
},
["[DNT] Critter Ping"] = {
405144,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["Núcleo elemental de bolsillo"] = {
405165,
},
["Fijación fatal"] = {
405166,
},
["Explosión de núcleo elemental oscurecido"] = {
405167,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["Portal: Trono de los Aspectos"] = {
405193,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Se intensifica el zumbido"] = {
405197,
},
["Orbe activado"] = {
405201,
405202,
},
["Oso de peluche"] = {
405203,
405204,
},
["Montura cuadrada"] = {
405205,
},
["Descarga de astillas"] = {
405207,
405213,
405214,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["Adaptación de esporas"] = {
405226,
405232,
406793,
406795,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Puerta ancestral: Confín Olvidado"] = {
405260,
},
["Favor dragontino"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Favor con Iskaara"] = {
405263,
},
["Favor con los Maruukai"] = {
405264,
},
["Favor con Valdrakken"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Pesca en cuba asquerosa"] = {
405274,
},
["Pesca en cuba"] = {
405275,
},
["Rebanador Arcano"] = {
405281,
405306,
405315,
405341,
},
["Liberar susurros"] = {
405282,
},
["¡Cortes!"] = {
405288,
},
["Cruzada ardiente"] = {
405289,
},
["Dummy Channel Aura [DNT]"] = {
405294,
},
["Crabby Totem Spawn [DNT]"] = {
405297,
405298,
405299,
},
["Cuba asquerosa de invocaciones"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Erima se une a la conversación"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Potenciación totémica"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Marcar pasajeros 1 y 2"] = {
405323,
},
["Virtuosidad oscura"] = {
405327,
},
["Fundiendo monedas"] = {
405328,
},
["Malicia avivada"] = {
405330,
},
["Protección marina"] = {
405331,
},
["Alarido sísmico"] = {
405332,
405336,
405349,
},
["Reforzar piedra primordial"] = {
405335,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Víbora de piedra agresiva"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Bastón de Azuregos"] = {
405346,
},
["Infusión esmeralda"] = {
405351,
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Vestimentas del Vuelo Negro"] = {
405356,
},
["Scout Ping [DNT]"] = {
405357,
},
["¡A volar alto!"] = {
405358,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["Marca de misiones y omitir campaña"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Cadena descendiente"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["Teletransporte al Confín Olvidado"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Contaminación de Pirosombra"] = {
405394,
406779,
406780,
},
["Ira insaciable"] = {
405407,
438041,
},
["Brillo verde"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Oleada escalofriante"] = {
405412,
405415,
405416,
},
["Tótem de chorro de agua"] = {
405417,
405647,
406756,
406759,
},
["Rociar chorro"] = {
405419,
},
["Infusión carmesí"] = {
405420,
405421,
},
["Succionar elementos"] = {
405424,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Conflagración de penumbra"] = {
405437,
405458,
405630,
407293,
},
["Destrucción táctica"] = {
405438,
405439,
406202,
406205,
406206,
406207,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["Teletransporte de portal"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["Infusión temporal"] = {
405444,
405446,
},
["Infusión prismática"] = {
405449,
405451,
},
["Infusión primordial"] = {
405452,
405453,
},
["Infusión pétrea"] = {
405454,
405455,
},
["Trampas de fuego de dragón"] = {
405459,
405462,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
417229,
},
["Escupir hacia arriba"] = {
405460,
},
["Salto 4"] = {
405465,
},
["Cogiendo aire"] = {
405467,
},
["Centrado en la batalla"] = {
405468,
},
["Prole de gusano de roca"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["Luz rubí"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Ayuda del Vuelo Verde"] = {
405480,
405481,
405489,
405495,
},
["Sucumbiendo a la corrupción"] = {
405484,
406562,
},
["Vuelo Rubí"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["Esputo volátil"] = {
405492,
405586,
405599,
405600,
405601,
410019,
413068,
},
["[DNT] Disintegrate"] = {
405494,
},
["Luz obsidiana"] = {
405496,
},
["Vuelo Negro"] = {
405498,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Eligiendo a Rosy"] = {
405506,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Tótem de hogar Morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Eligiendo babosas"] = {
405523,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Eligiendo a Gregg"] = {
405529,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Conjunto de clase de paladín Reprensión 10.1 (2 piezas)"] = {
405549,
},
["Conjunto de clase de paladín Reprensión 10.1 (4 piezas)"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Conjunto de clase de guerrero Armas 10.1 (2 piezas)"] = {
405577,
},
["Conjunto de clase de guerrero Armas 10.1 (4 piezas)"] = {
405578,
410191,
},
["Conjunto de clase de guerrero Furia 10.1 (2 piezas)"] = {
405579,
},
["Conjunto de clase de guerrero Furia 10.1 (4 piezas)"] = {
405580,
},
["Conjunto de clase de guerrero Protección 10.1 (2 piezas)"] = {
405581,
},
["Conjunto de clase de guerrero Protección 10.1 (4 piezas)"] = {
405582,
},
["Invocar a Rosy"] = {
405583,
405584,
},
["Invocar a Gregg"] = {
405587,
405588,
},
["Piezas recuperadas"] = {
405592,
408136,
},
["Luz verdeante"] = {
405594,
},
["Desbordamiento de magma"] = {
405595,
405596,
405675,
405676,
405678,
405679,
405689,
405690,
405691,
},
["Vuelo Verde"] = {
405598,
},
["Luz azur"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Vuelo Azur"] = {
405606,
},
["Juez, jurado y verdugo"] = {
405607,
406157,
453433,
1253174,
1253175,
},
["Resonancia esmeralda menor"] = {
405608,
},
["Luz bronce"] = {
405609,
},
["Vuelo Bronce"] = {
405610,
},
["Resonancia azur menor"] = {
405611,
},
["Resonancia bronce menor"] = {
405612,
},
["Resonancia rubí menor"] = {
405613,
},
["Objetivo de moneda"] = {
405614,
},
["Resonancia obsidiana menor"] = {
405615,
},
["Furia de Ignara"] = {
405618,
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Vociferador celeste"] = {
405625,
},
["Cesta de huevos"] = {
405628,
},
["Desplegar vociferador celeste"] = {
405629,
},
["Ira tormentosa"] = {
405632,
},
["Huevoscelencia con jinete de dragones"] = {
405634,
},
["Pergamino de percepción del Relicario"] = {
405637,
},
["Esencia de adivinación"] = {
405638,
},
["Cristal de visión azur"] = {
405639,
},
["Combustión de penumbra"] = {
405640,
},
["Crepúsculo virulento"] = {
405641,
405642,
405643,
},
["Calor envolvente"] = {
405644,
405645,
},
["Adorno ilusorio: Esporas"] = {
405650,
405658,
},
["Oscuridad liberada"] = {
405661,
},
["Marca de misiones y omitir campaña - Un nido dividido"] = {
405662,
},
["Teletransporte al Confín Olvidado (Morqut)"] = {
405664,
},
["ICR - Canalización de Fuego"] = {
405666,
},
["Create Test Ring Test"] = {
405667,
},
["Odio inmutable"] = {
405670,
405681,
405685,
},
["Orden: erupción"] = {
405693,
405694,
},
["Zarcillo"] = {
405697,
405701,
405767,
405831,
407737,
407742,
407743,
1290883,
1290885,
1290888,
1290889,
},
["Comprobar jugadores - 100 metros - Comprobar canalización"] = {
405700,
},
["Pirosombra arremolinada"] = {
405702,
405704,
405709,
},
["Objeto cercano"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["Regalo de To'no"] = {
405714,
},
["Sosteniendo polvoxtintor"] = {
405715,
},
["Lanzar polvoxtintor"] = {
405716,
},
["Tarro de gravilla"] = {
405718,
},
["Bomba fétida niffen"] = {
405719,
405724,
405749,
405762,
},
["¡Atrapado en el fuego!"] = {
405720,
},
["Romper piedra primordial"] = {
405721,
405774,
405777,
405906,
408818,
},
["Conceptos básicos del armadillo de montar"] = {
405722,
},
["Impulso hacia delante"] = {
405723,
408096,
408661,
},
["Revolucionar motores"] = {
405726,
},
["Ofrecer joyas Hakkari plateadas"] = {
405730,
},
["Ofrecer joyas Hakkari doradas"] = {
405732,
},
["Ofrecer joyas Hakkari bronce"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["Revertir petrificación"] = {
405737,
},
["Ofrecer joyas Hakkari moradas"] = {
405738,
},
["Ofrecer joyas Hakkari naranjas"] = {
405739,
},
["Encantando huevo"] = {
405747,
},
["Huevo en eclosión"] = {
405750,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Impulso rodante"] = {
405754,
},
["Salto espontáneo"] = {
405755,
407755,
},
["Luz del interior profundo"] = {
405757,
},
["Andanada de plátanos"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["Rectitud del guardián de los titanes"] = {
405761,
},
["[DNT] Enable Dark Whispers"] = {
405771,
},
["[DNT] Enable Twisted Earth"] = {
405772,
},
["[DNT] Enable Calamitous Strike"] = {
405773,
},
["[DNT] Enable Sweeping Shadows"] = {
405775,
},
["[DNT] Enable Touch of Corruption"] = {
405776,
},
["[DNT] Enable Sunder Reality"] = {
405779,
},
["[DNT] Enable Quaking Fissure"] = {
405781,
},
["Carrying Body [DNT]"] = {
405782,
},
["Envejecimiento rápido"] = {
405783,
},
["¡Derribar!"] = {
405784,
},
["[DNT] Enable Umbral Annihilation"] = {
405785,
},
["4 incendios"] = {
405786,
},
["3 incendios"] = {
405787,
},
["2 incendios"] = {
405788,
},
["¡Apestoso!"] = {
405789,
},
["Desaparición de marcado"] = {
405791,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1 fuego"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Mamut despierto"] = {
405795,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Luz armoniosa"] = {
405799,
},
["Chest Cover [DNT]"] = {
405800,
},
["Bordón de guardián de las esporas"] = {
405803,
},
["Extraer piedra primordial"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Lección de Shaohao - Ira"] = {
405807,
},
["Lección de Shaohao - Duda"] = {
405808,
},
["Lección de Shaohao - Miedo"] = {
405809,
},
["Lección de Shaohao - Desesperación"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Animar gólems"] = {
405812,
405816,
405877,
405878,
408194,
},
["Fortuna de las Sombras de Sayge"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Tajo cargado"] = {
405824,
1236348,
},
["Estallido de conducto"] = {
405828,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT] Totem Despawn"] = {
405841,
413722,
},
["Invocar tarro de gravilla"] = {
405842,
411946,
411968,
411970,
411971,
},
["Invocar tarro"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["Transmutar: dracotista"] = {
405847,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Ganar primer brillo"] = {
405852,
},
["Vale de obsequio"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Hacer cumplidos"] = {
405857,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["Egg Basket WD"] = {
405864,
},
["Egg Basket VD"] = {
405865,
},
["Egg Basket PD"] = {
405866,
},
["Soltar agua"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Caldera de putrescencia extraída"] = {
405879,
405892,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Abandonar partida"] = {
405882,
},
["Activar trampa de fuego de dragón"] = {
405883,
405884,
405886,
405891,
405912,
405919,
406130,
411125,
},
["[DNT] Fire Spot"] = {
405885,
},
["Remolino de marea"] = {
405893,
456320,
},
["Llamas retorcidas"] = {
405894,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Invocar a Agrul"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["¡Lanza!"] = {
405900,
405942,
405945,
},
["Persii"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["Pegote pegajoso"] = {
405905,
},
["Vista del viento"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Vulnerabilidad marchitadora"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Tromba espantosa"] = {
405917,
405921,
405922,
},
["Implosión ígnea"] = {
405918,
},
["Cronorreducto"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["Calcificando"] = {
405930,
},
["Devolver el fuego"] = {
405931,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["Astucia de Socrethar"] = {
405936,
},
["Matriz de entrenamiento titánica V"] = {
405937,
},
["Sombras derrumbadas"] = {
405939,
},
["Descenso hirviente"] = {
405940,
405961,
406059,
},
["Desgarro temporal"] = {
405944,
406408,
},
["Cronocontragolpe"] = {
405946,
},
["Descenso aullante"] = {
405948,
},
["Desbaratar resguardos"] = {
405949,
},
["Técnica Sargerei"] = {
405955,
},
["Desactivar trampa de fuego de dragón"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Vaticinio ancestral"] = {
405960,
},
["Hálito terráneo"] = {
405962,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Fragmentos de eón"] = {
405965,
405968,
405970,
406179,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["Brinco alado"] = {
405967,
},
["Bloqueo de escama"] = {
405969,
},
["Entrenar con Amythora"] = {
405972,
},
["Bolsa de componentes fabricada a zarpa de los Pelaje Invernal"] = {
405974,
},
["Lanzamiento de escombros"] = {
405976,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["Caída de roca"] = {
406031,
406035,
406667,
406683,
},
["Juego de joyero primordial"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Yunque primordial"] = {
406034,
},
["Trituración de roca"] = {
406036,
406038,
},
["Arenas fortalecedoras"] = {
406041,
406043,
406054,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["Gusano de roca atacante"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["Invocar objeto oloroso"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Lanzamiento por los aires"] = {
406073,
406074,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["Hallado en el espacio"] = {
406076,
1288240,
},
["Cuerno de batalla obsidiana"] = {
406077,
},
["Conceptos básicos del vociferador celeste"] = {
406079,
},
["Ascensión acelerada"] = {
406080,
},
["Desplegar alas planeadoras"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Calmar al lobo"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["Potenciar pluma"] = {
406094,
},
["Surcacielos"] = {
406095,
415581,
445964,
459188,
1227904,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["[DNT] Consume Buff"] = {
406099,
},
["Contragolpe temporal"] = {
406100,
429363,
},
["Movimiento de Agrul a la marca de la ubicación"] = {
406103,
},
["¡Cava aquí!"] = {
406104,
},
["Drógbar servicial"] = {
406105,
},
["Caldera de ampollas dracónica"] = {
406106,
},
["Blasón de Pirosombra de vástago encantado"] = {
406108,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["Poderío de los titanes"] = {
406120,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["Echando humo"] = {
406124,
1219035,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Ilusión horripilante"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Canalizar fuego"] = {
406138,
},
["Crisálida de chi"] = {
406139,
406220,
432772,
451299,
1260681,
},
["¡Botín robado!"] = {
406142,
473536,
},
["Inspeccionando el botín"] = {
406143,
473535,
},
["Explosión de lava de las Sombras"] = {
406145,
406332,
406333,
456711,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["Llamas de fatalidad"] = {
406151,
406152,
406153,
406322,
406851,
408857,
},
["Corazón del cruzado"] = {
406154,
},
["Enseñanzas de la Luz"] = {
406156,
},
["Ayudante divino"] = {
406158,
408386,
},
["Vórtice de lava"] = {
406160,
406321,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Cámara de catalogación dragontina"] = {
406174,
406175,
406176,
},
["Potenciación primigenia"] = {
406177,
406208,
406240,
406336,
},
["Tajo temporal"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Resguardo de Pirosombra"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["Lanza de viento"] = {
406209,
},
["Flor sanadora"] = {
406210,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Refuerzo para armadura luminiscente"] = {
406214,
},
["Ráfaga sanadora"] = {
406217,
},
["Escamapiedras adaptables"] = {
406219,
406921,
406927,
406928,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["Garraparthas"] = {
406225,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["Esporas de descomposición eterna"] = {
406244,
407087,
407090,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Pirosombra arrolladora"] = {
406251,
406254,
406889,
412547,
},
["Evidence Marker [DNT]"] = {
406256,
},
["Guardahombros de colonia de esporas"] = {
406266,
},
["Guardabrazos de dracotista adaptables"] = {
406267,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Huida de cría"] = {
406274,
406602,
},
["Parche de armadura templado por la Pirosombra"] = {
406275,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["Clic en objeto de botín del mundo"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Ráfaga onírica"] = {
406282,
406288,
418095,
418113,
418114,
433832,
433850,
1246652,
},
["Pira ruinosa"] = {
406283,
406360,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["Posición en el torneo recibida"] = {
406293,
},
["Aplicar refuerzo para armadura luminiscente"] = {
406295,
406298,
406299,
},
["Create Circle [DNT]"] = {
406296,
},
["Poder de fuego de dragón"] = {
406309,
},
["Exquisitez frutal dracthyr"] = {
406312,
410188,
},
["Embestida desgarradora"] = {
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
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["Achicharrándose"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - Ashes on Fire"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["Final funesto"] = {
406346,
406347,
406352,
},
["Cadenas de los olvidados"] = {
406348,
406376,
},
["Corazón de vermis"] = {
406349,
406359,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["Salva de Pirosombra"] = {
406366,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Vinculado a su voluntad"] = {
406378,
},
["Maestría: Caminante del Tiempo"] = {
406380,
},
["Crear chispa de Pirosombra"] = {
406381,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["Agilidad flotante"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["Rastreador de recompensas de objetivo público"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Zona de Poderío azur"] = {
406399,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["[DNT] Helped Moth"] = {
406403,
},
["Defensas olfativas"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["Blasón de Pirosombra de vermis encantado"] = {
406413,
},
["Poderío azur"] = {
406414,
},
["Motas de olvido"] = {
406416,
406427,
406428,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Blasón de Pirosombra de Aspecto encantado"] = {
406418,
},
["Tumba de lágrimas"] = {
406423,
406426,
},
["Impacto aplastante"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Saquito de esporas de sanación"] = {
406442,
406448,
406823,
},
["Raciones de filete ahumado"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Festín notable de Rommen"] = {
406453,
},
["Esencia volátil"] = {
406454,
406455,
406460,
1248980,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Rollo de cuerda"] = {
406461,
},
["Eliminar intruso"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Sol de agujero negro"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["Armadura Escarlata"] = {
406476,
},
["Incensario de amistad"] = {
406477,
},
["Saltos voraces"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Amistad alentadora"] = {
406485,
406542,
},
["Amistad cariñosa"] = {
406487,
406496,
406553,
},
["Amistad furiosa"] = {
406488,
406584,
},
["Amistad con buen gusto"] = {
406489,
406548,
},
["Bombardero de plátano"] = {
406495,
},
["Fade to Black (DNT)"] = {
406497,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["[DNT] Enable P3 Tank Combo"] = {
406509,
},
["Coalescencia Arcana"] = {
406510,
},
["Tiempo bala"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["Fallas aterradoras"] = {
406516,
407196,
407198,
407199,
407200,
},
["Falla aterradora"] = {
406517,
406525,
406526,
407046,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["Baluarte Arcano de Khadgar"] = {
406524,
},
["Asalto azur"] = {
406529,
},
["Quemadura de falla"] = {
406530,
},
["Esencia del tiempo"] = {
406533,
},
["Potenciado por el azur"] = {
406534,
},
["Lanzar escombros de cueva"] = {
406535,
},
["S4 - Complete"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Estalagmita de cristal"] = {
406555,
406556,
406560,
406606,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["[DNT] Enable P3 Corruption"] = {
406570,
},
["[DNT] Enable Shatter Reality"] = {
406573,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Miasma ardiente"] = {
406587,
},
["Aniquilación de penumbra"] = {
406589,
},
["Llamar a Ignara (norte)"] = {
406590,
},
["Llamar a Ignara"] = {
406591,
},
["Fundición ruinosa"] = {
406592,
407608,
408070,
},
["Daño de puerta"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Regeneración azur"] = {
406598,
},
["Protección del Guardián de la Tierra"] = {
406600,
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Recuerdos antiguos de herrería"] = {
406604,
407191,
},
["Tablillas de fanfarronería djaradin"] = {
406610,
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["Rinoceronte blindado infernal"] = {
406637,
},
["[DNT] Have Disguise"] = {
406638,
},
["Pozo de sufrimiento"] = {
406640,
},
["Orbe purificante"] = {
406641,
406642,
406643,
406644,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Golpes de templario"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["Tajo de templario"] = {
406647,
447142,
},
["[DNT] Give Disguise"] = {
406649,
},
["Hacedles kraku"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Piroclasto rebotador"] = {
406659,
},
["Barrido de templario"] = {
406661,
},
["Erradicar enemigo"] = {
406671,
457046,
457048,
},
["Forjado con fuego"] = {
406682,
406686,
406694,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Preparado para la erradicación"] = {
406690,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["Comprobar jugadores - 100 m"] = {
406702,
406703,
1309566,
1309571,
},
["Construct (DNT)"] = {
406707,
},
["Invocar auxiliar"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["La vencedora"] = {
406713,
},
["Pergamino de teletransporte: Cámaras de Zskera"] = {
406714,
},
["Rotura de vapor"] = {
406724,
406727,
412979,
},
["Inestabilidad del crisol"] = {
406730,
},
["Paradoja espacial"] = {
406732,
406789,
407497,
415305,
},
["Invocar aventurero"] = {
406733,
},
["Fuera del espacio"] = {
406734,
407521,
411215,
1234552,
1234553,
1241540,
1248181,
1255271,
1304198,
1304199,
},
["Revelar el alma de dragón"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["Gota sulfúrica suspendida"] = {
406743,
406747,
},
["Quemadura sulfúrica"] = {
406744,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Cono de destrucción"] = {
406752,
},
["Magmabola"] = {
406757,
406761,
406762,
406815,
407157,
408516,
408517,
412160,
412161,
},
["Invocar maligno"] = {
406758,
406760,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Subyugar voluntad"] = {
406771,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Patada del espíritu volador"] = {
406774,
406775,
406776,
},
["Agresividad en aumento"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Nube de esporas vigorizante"] = {
406785,
},
["Canalización de primalista terráneo"] = {
406786,
412167,
412590,
412605,
},
["Cesta de huevos: CS"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Recuerdos antiguos"] = {
406791,
},
["Ráfaga volcánica"] = {
406792,
},
["Algo animado"] = {
406796,
},
["Enfoque depredador"] = {
406798,
406802,
448691,
448698,
},
["Prueba de Larry"] = {
406805,
},
["Prueba de Magmabola"] = {
406807,
},
["Bastante animado"] = {
406812,
},
["Extremadamente animado"] = {
406816,
411222,
},
["Mareas de arrabio"] = {
406817,
406818,
406819,
406820,
406822,
406929,
},
["EOB Blocker"] = {
406825,
},
["S2 - Wrathion/Sabellian Banter A"] = {
406829,
},
["S3 - Wrathion/Sabellian Banter B"] = {
406830,
},
["S3 - Wrathion/Sabellian Banter C"] = {
406831,
},
["S4 - Wrathion/Sabellian Banter D"] = {
406832,
},
["Cólera de venganza"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Marca de un campeón"] = {
406837,
},
["Canalización de primalista de fuego"] = {
406838,
412175,
412185,
412191,
412193,
412194,
412198,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["Reacción negativa"] = {
406847,
410917,
410918,
410920,
410934,
},
["Campo de batalla"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["Conversación 02 del Campamento de Carga de misión del mundo"] = {
406853,
},
["Conversación 03 del Campamento de Carga de misión del mundo"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Marcar pasajero 4"] = {
406867,
},
["Respuesta de urgencia"] = {
406869,
},
["Mortero de ánade real"] = {
406870,
408230,
},
["Avalancha fulminante"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Infusión corrosiva"] = {
406878,
406886,
407680,
408840,
},
["Presencia llameante"] = {
406879,
406885,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["Pirosombra reanimada"] = {
406887,
},
["Acuerdo de fuego de jade"] = {
406888,
},
["Oleadas salvajes"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["Acuerdo de las sílfides"] = {
406896,
},
["Vulcanismo"] = {
406904,
},
["Bomba de polaridad"] = {
406905,
406906,
407005,
},
["Quitina regenerativa"] = {
406907,
},
["Final de magma"] = {
406908,
406909,
406910,
406926,
},
["Cauterización brutal"] = {
406911,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["¡Ignición!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Pintado de rojo"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["Líneas temporales"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413415,
413417,
413642,
413983,
413986,
414383,
415128,
415268,
415269,
415787,
415803,
415804,
415806,
415808,
416281,
416283,
417407,
417470,
417471,
417483,
417485,
417502,
417865,
418164,
419647,
419900,
419902,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["Crear poción elemental fugaz de poder definitivo"] = {
406966,
406967,
406968,
},
["Fuego de arbalesta"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["Expulsión corrosiva"] = {
406994,
406995,
406998,
407026,
407027,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Estrella voladora"] = {
407003,
1246948,
},
["Summon Automated Defense Orb"] = {
407004,
},
["Bomba de polaridad para tontos"] = {
407006,
407019,
407020,
},
["Vendaval vigoroso"] = {
407009,
407017,
},
["No se puede comer"] = {
407013,
468482,
},
["Solla olvidada"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Tormenta de fuego flamígera"] = {
407024,
407219,
407223,
407226,
},
["Bomba de alquitrán pegajoso"] = {
407028,
407031,
407032,
407033,
},
["Furia de los zaqali"] = {
407030,
},
["Invocar a Grasámbar"] = {
407034,
},
["Oculto en el Vacío"] = {
407036,
410200,
},
["Tocado por la realidad"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Potenciar sombras"] = {
407039,
},
["Plegaria cauterizante"] = {
407040,
407041,
407043,
},
["Disparar kraku"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Intensidad del olor"] = {
407056,
1276078,
},
["Filtración de añublo"] = {
407057,
407073,
407099,
407147,
445988,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Llamas reverentes"] = {
407060,
407061,
407062,
},
["Rocas a la piedra"] = {
407063,
407066,
},
["Sujetando un ingrediente"] = {
407064,
1276069,
},
["Torrente de Luz"] = {
407065,
407067,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["Enterrando a un valiente Shikaar"] = {
407081,
},
["Recuerdo de un herrero"] = {
407082,
},
["Cheddar caritativo"] = {
407089,
407100,
407515,
},
["Inicio de emboscada 001"] = {
407091,
},
["Esporas de putrefacción inmediata"] = {
407092,
},
["Fin de emboscada 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["Temblor de tierra violento"] = {
407107,
407108,
407110,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["Grito alentador"] = {
407124,
},
["Embate hendedor"] = {
407125,
},
["Armadura de forjadraco"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["[DNT] Bolster"] = {
407134,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["Armas de forjadraco"] = {
407143,
},
["Cachorro faldero pelámbar"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["Reclamación de añublo"] = {
407159,
},
["Oscuridad premurosa"] = {
407160,
407182,
407207,
407210,
407220,
407221,
410984,
413230,
},
["Dracotista fusionada inmaculada"] = {
407161,
},
["Inicio de emboscada 002"] = {
407162,
},
["Lanzar fetiburbuja"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["Fin de emboscada 002"] = {
407164,
},
["Recalibrador de orden inspirado"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Teletransporte al Bosque Canto de Cristal"] = {
407175,
},
["Recuerdo de un joyero"] = {
407178,
},
["Recuerdo de un ingeniero"] = {
407179,
},
["Atrapar fetiburbuja"] = {
407183,
407350,
407424,
407436,
},
["Lanzar rocisombrero"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["[PH] Temporary Boss Emote"] = {
407193,
1237119,
1237183,
},
["Recuerdos antiguos de joyería"] = {
407194,
},
["Recuerdos antiguos de ingeniería"] = {
407195,
},
["Mortero volátil"] = {
407204,
407205,
407312,
419637,
},
["Candelero"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Agarre de garfa"] = {
407211,
407212,
407230,
},
["Pérdida de esencia"] = {
407217,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["Teletransporte a Theramore"] = {
407233,
},
["Esporas sospechosas"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["Favor de los Aspectos"] = {
407243,
},
["Favor del Aspecto Bronce"] = {
407244,
},
["Cólera de los ancianos"] = {
407245,
407249,
407251,
407258,
},
["Remolino de plátanos"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["Favor del Aspecto Negro"] = {
407254,
},
["[DNT] Enable Rushing Darkness"] = {
407265,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["Amistoso con Bahía del Botín"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["Abanico de cuchillos salvajes"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Arrebato tenebroso"] = {
407292,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Explosión imbuida"] = {
407302,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Proyectil de metralla"] = {
407316,
407317,
},
["Esporabrillo de Zaralek"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Polvobrillo de Zaralek"] = {
407326,
},
["Polvo estupefaciente"] = {
407331,
407332,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["Pisotear cría de magmagarra"] = {
407355,
},
["Aura de cría de magmagarra"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["Deflagración de magma"] = {
407359,
407369,
407372,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 - Earth Portal 1 - Open"] = {
407361,
},
["S3 - Fire Portal 1 - Open"] = {
407362,
},
["S3 - Fire Portal 2 - Open"] = {
407363,
},
["Remanente errático"] = {
407364,
},
["S3 - Fire Portal 3 - Open"] = {
407365,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Conversación de Voraxian"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Escapada tormentosa"] = {
407378,
},
["Invocar forestal"] = {
407380,
407383,
},
["Escapada flamígera"] = {
407381,
},
["Fin del Kosh'harg"] = {
407382,
},
["Escapada terrestre"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["Vomitar fuego"] = {
407389,
407390,
407391,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Indumentaria: Atavío de diplomático olanato"] = {
407401,
},
["Ritual de limpieza"] = {
407402,
408146,
408171,
410895,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] Ping Kite Piece 001"] = {
407407,
},
["[DNT] Ping Kite Piece 002"] = {
407408,
},
["[DNT] Ping Kite Piece 003"] = {
407409,
},
["Herramienta de minería titánica"] = {
407410,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Tarjeta de control de los titanes"] = {
407418,
},
["Temblor rodante"] = {
407420,
},
["Destrucción de peñascos"] = {
407422,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Pizcabrasa inestable"] = {
407431,
},
["Atenuación de fuego"] = {
407434,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Anillos vinculantes"] = {
407440,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Pizcabrasa templada"] = {
407446,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Cogiendo el cebo apestoso"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a - Relic Name Override"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Horrores fantasmales"] = {
407469,
},
["Ojo de la mente"] = {
407470,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["Golpe de templario"] = {
407480,
444722,
1260091,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["Mochila explosiva"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["Asalto de cachorro"] = {
407490,
},
["Roland"] = {
407492,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["Enterrando a un Shikaar caído"] = {
407500,
},
["Soltar muestra"] = {
407505,
407511,
411196,
411199,
},
["Disruption [DNT]"] = {
407506,
},
["Llevando una muestra de mena curiosa"] = {
407510,
411213,
411214,
},
["Liberación de calor"] = {
407512,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Soltar pieza"] = {
407518,
407520,
407525,
407526,
},
["Llevando una pieza de los titanes"] = {
407519,
411176,
},
["Foco de clamafuegos"] = {
407523,
407524,
407536,
},
["Desplegar planeador"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Transición de gesta - 2 - Escena"] = {
407534,
},
["Desplegar zapadores goblin"] = {
407535,
407592,
},
["Deflagración de clamafuegos"] = {
407537,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["Centella astral"] = {
407562,
407564,
407576,
},
["Rivalidad potenciada"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["Estallido flamígero"] = {
407573,
407577,
407579,
407586,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["Salto sombrío de Lilian"] = {
407583,
},
["Llamas amontonadas"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Armazón forjado en magma"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Convergencia de las sombras"] = {
407605,
407611,
407640,
},
["Lava rabiosa"] = {
407606,
407607,
407609,
407622,
407629,
407633,
411825,
},
["Transferencia maligna"] = {
407612,
407616,
407623,
407630,
407637,
407825,
407826,
407830,
407860,
407923,
408355,
413416,
413422,
413454,
413457,
413463,
413466,
413468,
413469,
413471,
413472,
413535,
413537,
413543,
413614,
413615,
415085,
415097,
415099,
415106,
415108,
415109,
415114,
415116,
415118,
415120,
415121,
415122,
415123,
415124,
415125,
415126,
415127,
415139,
415576,
420247,
420249,
420258,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Volando libre"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Cólera de Djaruun"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["Prerrogativa de zapador"] = {
407651,
419639,
},
["Propagar espora"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Muerte en el agua"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Overload - Metamorphic (DNT)"] = {
407670,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["Fingir muerte permanente (charco de sangre y moscas)"] = {
407677,
},
["Infusión de lava"] = {
407678,
407692,
428472,
428473,
428589,
},
["Infusión de tierra"] = {
407679,
407693,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
419625,
421071,
421472,
422247,
428426,
},
["Channeling Earth [DNT]"] = {
407696,
},
["¡Catabum!"] = {
407701,
407715,
407838,
407839,
},
["Parcialmente invocado"] = {
407702,
},
["Pellejo ígneo"] = {
407704,
407768,
407770,
},
["Escudado por Aberrus"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Llevando un fragmento de pilar"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["Sombra hendida"] = {
407728,
407842,
1244302,
1244303,
},
["Caída de fragmento de pilar"] = {
407729,
408292,
},
["Caída de piedra de altar"] = {
407730,
408189,
},
["Elegir un jefe djaradin"] = {
407732,
},
["Olovisión"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["Lamer cristales"] = {
407749,
},
["Selecciona a Vakan para energizarlo"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Utilizando"] = {
407754,
},
["Selecciona a Gholna para energizarla"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Furia de la caldera"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["Carcajada de Fyrakk"] = {
407785,
},
["Muro antihechizos"] = {
407789,
},
["Hender sombra"] = {
407790,
407793,
},
["Rabieta llameante"] = {
407795,
407879,
407911,
411843,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["Pupilo de Alexstrasza"] = {
407814,
},
["Baluarte fundido"] = {
407815,
407818,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Dar el visto bueno"] = {
407827,
},
["Q06a - Spot 1 All Clear"] = {
407828,
},
["Q06a - Spot 2 All Clear"] = {
407829,
},
["Q06a - Spot 1 - Mob Ping"] = {
407833,
},
["Q06a - Spot 2 - Mob Ping"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Rededicando"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["¡Inspirado!"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Peñasco de tierra"] = {
407865,
407868,
},
["Planificar el futuro"] = {
407866,
420358,
},
["Afectado por la Pirosombra."] = {
407867,
},
["Anacronismo"] = {
407869,
},
["Arrastre de los kóbolds"] = {
407871,
407873,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["Cámara de Eric"] = {
407886,
407887,
407901,
},
["Rocas drógbar"] = {
407895,
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Piedras drógbar"] = {
407903,
407904,
407907,
},
["[DEP]"] = {
407905,
},
["¡Entrega!"] = {
407908,
407910,
474768,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Poderío de los drógbar"] = {
407913,
407914,
407939,
},
["Caos kóbold"] = {
407916,
},
["Destrucción de ébano"] = {
407917,
408270,
408420,
},
["Blaise"] = {
407918,
},
["Realidad hendida"] = {
407919,
411575,
},
["Ambre"] = {
407921,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Reflujo"] = {
407924,
1271740,
},
["Cornisapito azur"] = {
407926,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Cornisapito esmeralda"] = {
407930,
},
["Annuna"] = {
407932,
414181,
},
["Cornisapito carmesí"] = {
407933,
},
["Cornisapito de bronce"] = {
407935,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Enter Prototype (DNT)"] = {
407943,
},
["Lechuga"] = {
407946,
},
["Cohetes de Pirosombra"] = {
407949,
408011,
},
["Byrn"] = {
407955,
},
["Barra de pociones"] = {
407970,
407971,
},
["Materiales cargados"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Vientos necróticos"] = {
407978,
407996,
408003,
408006,
408007,
408008,
415254,
415259,
},
["Tierra hendida"] = {
407979,
407980,
407990,
},
["[DNT] Enable Ebon Destruction"] = {
407981,
},
["Lava caliente"] = {
407982,
},
["[DNT] Enable Sunder Shadow"] = {
407985,
},
["Crolusco perturbado"] = {
407987,
},
["Polilla del polvo perturbada"] = {
407997,
},
["Alaesquisto perturbado"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Fragmentos contaminados"] = {
408000,
},
["Guijarros contaminados"] = {
408001,
},
["Enclave tectónico"] = {
408002,
},
["Cambio de inercia"] = {
408004,
408005,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Explosión de cohetes de Pirosombra"] = {
408015,
},
["Burning Breath [DNT]"] = {
408016,
},
["Escurrinsecto de jade"] = {
408023,
},
["Necroescarcha"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["Lord Stantley"] = {
408027,
},
["Langostrok salvaje"] = {
408032,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["Cheddar"] = {
408036,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["Langostrok devorador"] = {
408039,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Sombras debilitantes"] = {
408042,
},
["Recién ordeñada"] = {
408045,
},
["Recogiendo veneno"] = {
408046,
408066,
},
["Rondador abisal"] = {
408048,
},
["Modificación: cohetes de Pirosombra"] = {
408052,
},
["Q07b - Bait Placed"] = {
408053,
},
["Colocando el cebo apestoso"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["Djaradin trabajador"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
408061,
420198,
420208,
420209,
421238,
421270,
421500,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
429044,
458742,
1320809,
},
["Rondador quijaforte"] = {
408062,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["Puño de mejores bruls para siempre"] = {
408067,
408231,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["Fervor de cambiaformas"] = {
408071,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Paulie"] = {
408081,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Coalescencia de Pirosombra"] = {
408085,
},
["Coger llave del baúl"] = {
408086,
},
["Palabras debilitadoras"] = {
408087,
},
["Rango"] = {
408088,
},
["Enjambre debilitador"] = {
408090,
},
["Fuego desencadenado"] = {
408094,
},
["[DNT] Apply Area Trigger"] = {
408098,
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["Prueba - Iniciar ritual"] = {
408099,
},
["Miloh"] = {
408100,
},
["Aura rodante"] = {
408101,
},
["Oxidado"] = {
408106,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Escena 7 de conversación JR de la entrada de Aberrus"] = {
408111,
},
["Escena 8 de conversación JR de la entrada de Aberrus"] = {
408112,
},
["Escena 9 de conversación JR de la entrada de Aberrus"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Escena 10 de conversación JR de la entrada de Aberrus"] = {
408116,
},
["Justica caótica"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Arcana caótica"] = {
408126,
},
["Ira de dragón caótica"] = {
408127,
},
["Furia caótica"] = {
408128,
},
["Jerrie"] = {
408130,
},
["Velo rasgado"] = {
408131,
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Vahofétido incinerador"] = {
408139,
408140,
408141,
408177,
413596,
413616,
},
["Mostrar músculos"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["Fusión infernal"] = {
408147,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Conchadiamante"] = {
408150,
},
["Escena 11 de conversación JR de la entrada de Aberrus"] = {
408152,
},
["Vergoncín"] = {
408153,
},
["Escena 13 de conversación JR de la entrada de Aberrus"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Trileracol"] = {
408158,
},
["Marrullero"] = {
408161,
},
["Escena 14 de conversación JR de la entrada de Aberrus"] = {
408162,
},
["Concharrosa"] = {
408163,
},
["Escena 15 de conversación JR de la entrada de Aberrus"] = {
408164,
},
["Brulee"] = {
408165,
},
["Escena 16 de conversación JR de la entrada de Aberrus"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Escena 17 de conversación JR de la entrada de Aberrus"] = {
408170,
},
["Crisis existencial"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Burbuja de azufre"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["Erupción convergente"] = {
408182,
408190,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["Guijarros perturbados"] = {
408187,
},
["Llevando una piedra resistente"] = {
408188,
408192,
408300,
408301,
},
["Elemental enfurecido"] = {
408195,
408196,
408197,
},
["Restauración del altar"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Carne agostada"] = {
408204,
},
["Escena 18 de conversación JR de la entrada de Aberrus"] = {
408205,
},
["Escena 19 de conversación JR de la entrada de Aberrus"] = {
408206,
},
["Escena 20 de conversación JR de la entrada de Aberrus"] = {
408207,
},
["Escena 21 de conversación JR de la entrada de Aberrus"] = {
408208,
},
["Escena 22 de conversación JR de la entrada de Aberrus"] = {
408209,
},
["Escena 23 de conversación JR de la entrada de Aberrus"] = {
408210,
},
["Escena 25 de conversación JR de la entrada de Aberrus"] = {
408211,
},
["Escena 26 de conversación JR de la entrada de Aberrus"] = {
408212,
},
["Escena 27 de conversación JR de la entrada de Aberrus"] = {
408213,
},
["Escena 28 de conversación JR de la entrada de Aberrus"] = {
408214,
},
["Destrucción convergente"] = {
408216,
},
["Remove DoTs"] = {
408217,
416134,
416136,
416675,
416706,
},
["Reptadraco sinuoso: armadura azul y plateada"] = {
408218,
},
["Reptadraco sinuoso: armadura amarilla y plateada"] = {
408220,
},
["Reptadraco sinuoso: pelo blanco"] = {
408221,
},
["Reptadraco sinuoso: barbilla con cuerno curvo"] = {
408222,
},
["Reptadraco sinuoso: garganta con aletas pequeñas"] = {
408223,
},
["Orbe convergente"] = {
408224,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["Otorgar piedra de alascuadrón"] = {
408233,
410318,
410334,
410502,
410504,
410508,
410513,
},
["Activar piedra de alascuadrón"] = {
408234,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Test Sound Infinite Dragon Nova Heavy"] = {
408237,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
},
["Iniciar conversación, 1A y 1B completados"] = {
408249,
},
["Alaesquisto con cresta"] = {
408251,
},
["Alaesquisto manchado de hollín"] = {
408252,
},
["Alaesquisto voraz"] = {
408253,
},
["Devorador alaesquisto"] = {
408254,
},
["Demonios dominantes"] = {
408256,
},
["Cardesseno"] = {
408257,
411721,
411722,
},
["Elementos dominantes"] = {
408259,
},
["Técnica dominante"] = {
408260,
},
["Bestias dominantes"] = {
408262,
},
["Skaarn"] = {
408264,
},
["Víbora de los riscos de jade"] = {
408265,
},
["Destrucción de esencia"] = {
408268,
},
["Runa siseante"] = {
408271,
409654,
409659,
409660,
},
["Runa Vantus: Aberrus, el Crisol Ensombrecido"] = {
408272,
409611,
410290,
410291,
},
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Contrato: Niffen de Loamm"] = {
408278,
409664,
409665,
409666,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["Aleación ensombrecida"] = {
408282,
},
["Aniquiladora arrasadora ensombrecida"] = {
408283,
408711,
408753,
411024,
411594,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Broche de cinto ensombrecido"] = {
408288,
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Removiendo..."] = {
408294,
},
["Anillo de rescate resistente al calor"] = {
408299,
},
["Paracaídas de reserva"] = {
408304,
409838,
},
["Aquapo"] = {
408308,
},
["Polilla buscacorazones"] = {
408311,
},
["Gran Resbalón en la Ciudad"] = {
408313,
},
["Sondapolilla"] = {
408314,
},
["Burning Ice Water Visual"] = {
408315,
},
["Venda de combate imbuida de esporas"] = {
408316,
},
["Polilla lágrima"] = {
408317,
},
["Capaespora ondulante"] = {
408318,
408391,
410230,
410231,
410232,
410233,
415571,
426944,
428427,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["Línea temporal sagrada"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Rodela de impacto ensombrecida"] = {
408326,
408392,
410227,
410228,
},
["Rebobinar hora de dormir"] = {
408327,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["Kromos"] = {
408332,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["Sombras del depredador"] = {
408340,
},
["Aura de Capaz de rodar"] = {
408346,
},
["Fuerza vampírica"] = {
408356,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Corazón infernal"] = {
408367,
408370,
408372,
408373,
},
["Cólera de la vermis de escarcha"] = {
408368,
},
["Teletransporte a: La Cumbre del Vórtice"] = {
408371,
},
["Camuflaje olfativo aplazado"] = {
408374,
},
["Repartidor de fatalidad"] = {
408377,
},
["Previsualización del cono de fuego"] = {
408378,
},
["En el sitio para el ritual"] = {
408380,
},
["Cristal cubierto"] = {
408381,
},
["Misil ritual"] = {
408382,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
408764,
408772,
408774,
},
["Estatuilla de poder presagiado"] = {
408397,
},
["Figurilla de la tormenta inminente"] = {
408398,
},
["Corafuego"] = {
408399,
408400,
408461,
},
["Cronoportal"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["Acelerón de traslación"] = {
408408,
},
["Colocar piedra ígnea"] = {
408410,
},
["Practicar"] = {
408413,
},
["Aceleración Arcana"] = {
408415,
},
["Restauración acelerada"] = {
408416,
},
["Restauración del santuario"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Viento de la naturaleza"] = {
408421,
},
["Nube de purpurina"] = {
408445,
408463,
},
["Tótem de sanación de Iskaara"] = {
408450,
408451,
},
["Marcador de objetivo"] = {
408452,
1234262,
1234302,
},
["¡Purpurina!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Birlador niffen"] = {
408467,
},
["Depredador revelado"] = {
408468,
411344,
},
["Ráfaga errática"] = {
408476,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Trrrgjo mrrrgly"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Apalancamiento"] = {
408503,
},
["Regeneración furiosa"] = {
408504,
},
["Sobrecalentamiento"] = {
408509,
},
["Tótem de Minaoro"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["Guardián indomable"] = {
408522,
},
["Llamada al agua"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Florecimiento tenaz"] = {
408546,
},
["Sacar brillo a un fragmentizo"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Infusión floreciente"] = {
408571,
429433,
429438,
429474,
},
["Fogata del Solsticio de Verano"] = {
408573,
},
["Anillo de rescate"] = {
408580,
408814,
409286,
413395,
},
["Instakill [DNT]"] = {
408587,
},
["Puntos de desafío"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Combinar fragmentos de dracotista"] = {
408595,
},
["Teletransporte a la llama de las Sombras viviente"] = {
408596,
},
["Time of Day (DNT)"] = {
408597,
},
["Teletransporte a la evolución de los dracthyr"] = {
408598,
},
["Teletransporte a la invasión de los zaqali"] = {
408599,
},
["Teletransporte a Rashok"] = {
408600,
},
["Teletransporte a Zskarn"] = {
408601,
},
["Teletransporte a Magmorax"] = {
408602,
},
["Teletransporte a Neltharion"] = {
408603,
},
["Teletransporte al escamandante Sarkareth"] = {
408604,
},
["Explosión de llama viva"] = {
408605,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Globo Sondaluz"] = {
408607,
408984,
},
["Fragmento de cristal volátil"] = {
408609,
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Caparazón de despellejador resistente"] = {
408612,
},
["Participante del desafío"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Rugido agostador"] = {
408620,
408624,
},
["Espina de espinacristal fracturada"] = {
408625,
408903,
},
["Vientos de vida"] = {
408626,
},
["Alaesquisto ígneo"] = {
408627,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["[DNT] Test Sound Shadowflame Bolt"] = {
408630,
408720,
408721,
},
["Talismán de magma forjadraco"] = {
408631,
409096,
},
["Control esmeralda"] = {
408632,
},
["Fallas temporales"] = {
408633,
},
["Volver a la reserva"] = {
408634,
},
["-"] = {
408638,
},
["Ascua crepuscular agitada"] = {
408641,
408644,
409067,
},
["Aura de Capaz de impulsar"] = {
408642,
},
["El Reconciliador"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["Alaesquisto de cobalto"] = {
408647,
},
["Alaesquisto escaldante"] = {
408648,
},
["Alaesquisto de Pirosombra"] = {
408649,
},
["Alaesquisto catalogado"] = {
408651,
},
["Aullido humeante"] = {
408652,
},
["Transportapeñascos"] = {
408653,
},
["Alaesquisto arenoso"] = {
408654,
},
["Olfateador de bocados"] = {
408655,
},
["Levantando pesas de roca"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Aura de Capaz de flotar"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["Ascuas calcinantes"] = {
408665,
453122,
453338,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Calefacción"] = {
408673,
408674,
},
["Guardia de la Horda de Hierro"] = {
408676,
408677,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["Pisotón de brul"] = {
408710,
},
["Llamas astilladas"] = {
408712,
408713,
408714,
},
["Sombra astillada"] = {
408715,
408716,
408717,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
411563,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Nova Heavy"] = {
408725,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Nova Heavy"] = {
408728,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["[DNT] Test Sound Shadowlava Bolt"] = {
408731,
408732,
408734,
},
["Recogiendo papel"] = {
408735,
},
["Furia hirviente"] = {
408737,
408757,
},
["¿Por qué ibas a saltar aquí?"] = {
408739,
408741,
},
["Paradoja"] = {
408742,
413564,
414916,
417543,
417792,
},
["Arqueólogo ayudante"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Grrrgto mrrrgle"] = {
408749,
},
["Potencial hirviente"] = {
408754,
},
["[DNT] Ignara Teleport to Kagni"] = {
408756,
},
["Vuelo carmesí"] = {
408760,
},
["Agotamiento rubí"] = {
408761,
},
["Tótem volcánico"] = {
408767,
408786,
1228141,
1228162,
1230340,
1242036,
1262041,
},
["Destello de inspiración"] = {
408770,
408773,
},
["Escorpiones de las cavernas"] = {
408771,
408803,
408810,
},
["Carga de ignición"] = {
408775,
},
["Dejar de observar"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Ashkandur, Perdición de la Hermandad"] = {
408790,
408791,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Dulces para caracoles"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["¡Relleno para caracoles!"] = {
408797,
415048,
},
["Pulso de lava"] = {
408798,
408799,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Djaruun, Pilar de la Llama Ancestral"] = {
408815,
408832,
408836,
},
["Scareloc Trigger [DNT]"] = {
408816,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["Montar en calesa"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["Colisión tuneladora"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Bruma de maná de Brumilla"] = {
408842,
},
["JR cosmético"] = {
408843,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Cancelar hechizos"] = {
408846,
},
["Polen fúngico"] = {
408847,
408848,
},
["Ping Controller DONT USE ME"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["Fe absoluta"] = {
408853,
410183,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["Estación de recopilación"] = {
408867,
408868,
408943,
},
["Escaneando..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Potenciador estimulante"] = {
408872,
},
["Misiones del mundo de la Caverna Zaralek"] = {
408876,
},
["Muestra de tejido"] = {
408886,
},
["Lanzamiento de pedrusco"] = {
408888,
424328,
465337,
465338,
},
["Esterilización"] = {
408900,
},
["Llama de conmoción"] = {
408901,
408904,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Montar en la diligencia de Don Sombra"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Cebo de magma antiguo"] = {
408912,
408913,
408919,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Cebo de magma"] = {
408915,
},
["Tocar tambores de pellejo feral"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["Llamas gemelas"] = {
408923,
408927,
409647,
409648,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Llamas corruptas"] = {
408929,
408931,
408933,
470226,
1257542,
},
["Llamas incineradoras"] = {
408930,
408932,
408934,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Recuperación del Guardián de la Tierra"] = {
408937,
},
["Rapidez medida de Garram"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Escaneo completado"] = {
408942,
},
["Enter Prototype 02 (DNT)"] = {
408945,
},
["Aliento purificador"] = {
408946,
408947,
408957,
},
["Roggy"] = {
408949,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["Cogiendo una vela"] = {
408963,
408965,
425110,
428568,
},
["Inspiración hermosa de Fanilly"] = {
408964,
},
["Sabellian Ch2 bridge to Ch3 Event"] = {
408968,
},
["Proyectil de dragón"] = {
408970,
},
["Q09 - Market Event"] = {
408974,
},
["Reptadraco de Gladiador obsidiana"] = {
408977,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["Armonía Sondaluz"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Kill Credit - Blue Racer Won"] = {
408999,
},
["Dummy Spell Event"] = {
409006,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Porquería infectada"] = {
409018,
409042,
},
["Desenterrados por el terremoto"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Kill Credit - Teal Racer Won"] = {
409025,
},
["Kill Credit - Roggy Racer Won"] = {
409027,
},
["Kill Credit - Orange Racer Won"] = {
409028,
},
["Emergencia niffen"] = {
409029,
},
["Niffen sumergiéndose"] = {
409031,
},
["Caracol de guerra sañoso"] = {
409032,
409034,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Oliendo el peligro"] = {
409035,
},
["Descarga desplazadora"] = {
409036,
409037,
410737,
410776,
},
["Maná coagulado"] = {
409041,
410357,
410360,
410361,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["Rescatando a Wrathion"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["Aura de Montar en vehículo"] = {
409052,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["Lava filtrada"] = {
409058,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["Objeto de valor de los Niffen de Loamm"] = {
409074,
},
["Celeridad crepuscular"] = {
409077,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Gratitud sincera del maestro fogonero"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Maestría: Mano de Luz"] = {
409089,
},
["Desvanecerse + Materializarse (Hasta que se cancele)"] = {
409090,
461977,
},
["Recuerdo de vínculos reavivados"] = {
409092,
},
["Salva de magma"] = {
409095,
},
["Invocaciones cristalinas"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Brújula de explorador honorífico"] = {
409125,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["Generosidad solemne de Rossmar"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Pestilencia salvaje"] = {
409139,
409183,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Mitones de excavación niffen"] = {
409147,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["Test de Alex"] = {
409155,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
},
["Dulces de Azotín"] = {
409167,
},
["Dulces para Marrullero"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Dulces para Brulee"] = {
409171,
409200,
409201,
},
["Dulces para Roggy"] = {
409173,
409206,
409207,
},
["Dulces para Vergoncín"] = {
409176,
409181,
},
["Tinieblas acuciantes"] = {
409177,
418134,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Carga arrolladora elemental"] = {
409190,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["Marcar caracol"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
},
["Proyectil azur"] = {
409216,
},
["Destreza azur"] = {
409217,
},
["Otorgar recuerdos antiguos"] = {
409218,
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["Chasis de guantelete recuperado"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Poder parasitante"] = {
409226,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Guía de Shalasar - Orbes"] = {
409229,
},
["Fijar misión"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Recuperar cabeza"] = {
409244,
414972,
414980,
414981,
},
["Soltar cabeza"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["Cebo de magmagarra"] = {
409257,
409265,
409269,
409296,
},
["Explosión de extinción"] = {
409260,
409261,
409266,
409268,
410901,
414300,
416259,
419278,
419279,
419282,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Recuperar esfera"] = {
409264,
},
["Motas de posibilidad"] = {
409267,
409274,
419934,
419954,
},
["Púas de tierra desgarradoras"] = {
409283,
409287,
409288,
409297,
409590,
410903,
},
["Investigadores bajo el fuego"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["[DNT] Magma Puddle"] = {
409294,
},
["Recargar vigor"] = {
409295,
409302,
},
["Sombras persistentes"] = {
409299,
},
["Escena 12 de conversación JR de la entrada de Aberrus"] = {
409300,
},
["Soltar esfera"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Pico llameante"] = {
409307,
},
["Cebo de despellejador"] = {
409308,
409309,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["Devastar la tierra"] = {
409313,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Modo de observación"] = {
409319,
},
["Soltar brazo"] = {
409321,
},
["Recuperar brazo"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Llama de las Sombras volátil"] = {
409328,
},
["Pellejo reactivo"] = {
409329,
410256,
},
["Imbuido de Naturaleza"] = {
409332,
409334,
409384,
},
["Imbuido de poder Sagrado"] = {
409342,
409343,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Tenacidad de despellejador"] = {
409347,
},
["Restablecer posición"] = {
409350,
},
["Gafas de tela de combatiente obsidiana"] = {
409351,
},
["Gafas de cuero de combatiente obsidiana"] = {
409353,
},
["Aguas de marea"] = {
409354,
462424,
462425,
},
["Gafas de malla de combatiente obsidiana"] = {
409355,
},
["Gafas de placas de combatiente obsidiana"] = {
409356,
},
["[DNT] Buzzing Orbs charge"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["Restaurado"] = {
409369,
423447,
},
["Listo para sudar"] = {
409370,
},
["Border Check"] = {
409371,
409586,
409588,
},
["Perturbar la tierra"] = {
409373,
409415,
},
["Tierra en colapso"] = {
409377,
},
["Llamas y sombras"] = {
409385,
410808,
1221620,
1221634,
1221647,
1221695,
1221698,
1221746,
1221747,
1221831,
1222390,
},
["Levantar peso"] = {
409389,
},
["Push Conversation [DNT]"] = {
409392,
},
["Estallido sísmico"] = {
409398,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["¡Subidón de caramelo de roca!"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Buscando tesoro"] = {
409420,
409422,
409427,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["La estrella silente"] = {
409434,
409600,
410762,
},
["Icor abrasador"] = {
409437,
},
["La llamada de la voz"] = {
409442,
},
["Voz de la estrella silente"] = {
409443,
411780,
},
["Machaque piroclástico"] = {
409445,
},
["Inside Tank [DNT]"] = {
409446,
},
["Poder inimaginable"] = {
409447,
},
["Usurpación desde el más allá"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Terraluvión"] = {
409456,
409584,
410712,
410715,
410719,
414452,
455590,
457566,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["Defensa reforzada"] = {
409462,
1263306,
},
["Reforzada"] = {
409463,
1271523,
},
["Espíritu maldito"] = {
409465,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Espíritu envenenado"] = {
409470,
},
["Yelmos de draco"] = {
409471,
},
["Espíritu enfermo"] = {
409472,
},
["Purga de lava"] = {
409473,
409474,
409476,
},
["Alma afligida"] = {
409475,
409489,
1306913,
},
["La furia de Fyrakk"] = {
409477,
409486,
409498,
409501,
410090,
410091,
410092,
},
["Palabra inspirada"] = {
409479,
},
["Filos envenenados"] = {
409483,
409587,
458504,
458505,
},
["Convo [DNT]"] = {
409484,
409485,
447147,
447163,
},
["Insignia de los Niffen de Loamm"] = {
409490,
409643,
411580,
425591,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["Grito quejumbroso"] = {
409492,
},
["Disipación del Vacío"] = {
409496,
409505,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["Ascuas de Flama Oscura"] = {
409502,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Colocando vela"] = {
409509,
409548,
},
["Montar en un helicóptero"] = {
409511,
409795,
},
["Acceso al relicario"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Llevando piezas de asustamúrloc"] = {
409518,
},
["[DNT]Incense Herbs"] = {
409523,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["FX Test Shader [DNT]"] = {
409531,
422531,
1249816,
},
["[DNT] Enable Repair"] = {
409533,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Place Me (DNT)"] = {
409546,
},
["Tambores de escamas lustrosas"] = {
409555,
},
["Tambores forrados de pellejo"] = {
409557,
},
["Embestida aplastante"] = {
409558,
414075,
},
["Herida temporal"] = {
409560,
409722,
409992,
409993,
409994,
},
["Boulder Visual"] = {
409577,
},
["Precarga de cancelación de bloqueo"] = {
409591,
},
["Haz de elemento de fuego"] = {
409594,
410331,
410339,
410343,
},
["Fachada desmoronada"] = {
409595,
409596,
409597,
409598,
},
["Indumentaria: Ropa de laboratorio de dragón negro ornamentada"] = {
409603,
},
["Desgarro de alma"] = {
409604,
},
["Atraco de almas"] = {
409605,
409836,
},
["Desgarrador de almas"] = {
409606,
},
["Teletransporte a: Azmerloth"] = {
409609,
},
["Teletransporte a: Reserva de Tyrhold"] = {
409610,
},
["Runa vantus: Eco de Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Runa vantus: Kazzara la Infernoforjada"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Runa vantus: Elemental de llama de las Sombras"] = {
409621,
409622,
},
["Runa vantus: Los experimentos olvidados"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Runa vantus: Invasión de los zaqali"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Runa vantus: Rashok"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["Exhalación pulverizadora"] = {
409633,
409634,
409635,
409642,
409667,
409875,
417484,
},
["Runa vantus: Administrador vigilante Zskarn"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Runa vantus: Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Runa vantus: Escamandante Sarkareth"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["Fuegos viles"] = {
409645,
},
["Compensación de expedición"] = {
409646,
},
["Ascuas de fuego sombrío"] = {
409652,
},
["Armonizar seguimiento de objetos"] = {
409653,
},
["Armonizar toque de objetos"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["Modo de adivinación"] = {
409668,
431142,
},
["Rugido de dragón negro"] = {
409670,
409673,
409674,
},
["Cronorresguardo"] = {
409676,
409678,
},
["Infusión Sagrada"] = {
409681,
414214,
},
["Encantar Fuego"] = {
409683,
},
["Esencia de la Escarcha"] = {
409684,
},
["Congelación de las Sombras"] = {
409685,
411579,
},
["Encantar Escarcha"] = {
409686,
},
["Esencia de las Sombras"] = {
409688,
},
["Encantar sombra"] = {
409690,
},
["Táctico paciente"] = {
409692,
409729,
},
["Potenciación de magma"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Aliento de fuego aterrador"] = {
409703,
409704,
},
["Marca de agro"] = {
409705,
433867,
433893,
1287216,
},
["¡Lanzar!"] = {
409707,
450953,
450954,
},
["Furia de Ruvaraad"] = {
409708,
},
["Fire Cast [DNT]"] = {
409709,
},
["Rastreador de recompensa semanal de nivel 4 de Investigadores bajo el fuego"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Rastreador de recompensa semanal de nivel 3 de Investigadores bajo el fuego"] = {
409714,
},
["Rastreador de recompensa semanal de nivel 2 de Investigadores bajo el fuego"] = {
409715,
},
["Rastreador de recompensa semanal de nivel 1 de Investigadores bajo el fuego"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aura de agro"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Conjuro de libertad"] = {
409721,
},
["Seguridad de hechizos del tratante de polvo"] = {
409723,
},
["Rito de Ruvaraad"] = {
409725,
},
["Invocar despellejador esquivo"] = {
409726,
},
["Invocar garrapétrea esquivo"] = {
409727,
},
["Invocar rajapiedras escamacristal esquivo"] = {
409728,
},
["Invocar víbora esquiva"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Invocar colmillolava esquivo"] = {
409733,
},
["Invocar cobra de magma esquiva"] = {
409734,
},
["Defensor de Pavethal"] = {
409735,
412541,
},
["Invocar zancaprofunda esquivo"] = {
409736,
},
["Invocar zancaprofunda colosal esquivo"] = {
409739,
},
["Invocar colmisquisto esquivo"] = {
409741,
},
["Invocar zancasulfuro esquivo"] = {
409742,
},
["Invocar zancasulfuro colosal esquivo"] = {
409743,
},
["Tempestad arrasadora"] = {
409745,
409747,
},
["Palabra de las Sombras: perfidia"] = {
409746,
},
["Ataque enloquecido"] = {
409756,
},
["Ataque devastador"] = {
409757,
},
["Montando cóptero buscador"] = {
409764,
409770,
},
["Dolencia"] = {
409765,
458036,
458219,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Temperamento glacial"] = {
409772,
411551,
},
["[DNT] Throw Seeds"] = {
409773,
},
["Fragmentos de obsidiana"] = {
409776,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Fuerza volcánica"] = {
409833,
},
["Instintos retorcidos"] = {
409835,
},
["Kit de vendas"] = {
409839,
409923,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["Fragmentos llameantes"] = {
409848,
},
["Campo de Escarcha"] = {
409850,
413440,
440747,
440759,
455090,
},
["Cuidado, quema"] = {
409873,
},
["Recriminación"] = {
409877,
},
["Creaciones pulverizadoras"] = {
409879,
409882,
409883,
409884,
},
["Dispersión pétrea"] = {
409881,
409969,
},
["Pisotón desgarrador"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Ingenio oloroso de Scridorsa"] = {
409888,
},
["Ceniza de llama de las Sombras llameante"] = {
409891,
},
["Recolección de esencia"] = {
409896,
},
["Jugador"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["Atrapacosas"] = {
409912,
409926,
434664,
},
["Kit de vendas - Primeros auxilios"] = {
409915,
},
["Ataque aturdidor"] = {
409921,
},
["Perforación dimensional"] = {
409927,
409937,
409939,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
1265413,
1269188,
},
["Furia de la llama"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Ira infernal"] = {
409973,
409975,
409980,
},
["Montar hasta Tal'gurub"] = {
409982,
409985,
409986,
413838,
},
["Victoria simbólica"] = {
409987,
457062,
457167,
},
["Abandono de jugador"] = {
409989,
440972,
1269063,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["Infusión de Almadiente"] = {
410007,
},
["El maravilloso placer errante de Scrybbil"] = {
410017,
},
["Fractura primigenia"] = {
410018,
},
["Celeridad natural"] = {
410022,
},
["Conjuro umbrío"] = {
410024,
411708,
},
["Revocación"] = {
410031,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["Liberar Pirosombra"] = {
410070,
},
["Senda del filibustero"] = {
410071,
},
["Energía de Pirosombra"] = {
410073,
410075,
410077,
410084,
},
["Senda de putrefacción purulenta"] = {
410074,
},
["Senda del Guardián de la Tierra"] = {
410078,
},
["Senda del dominio del viento"] = {
410080,
},
["Vitalidad de Almadiente"] = {
410082,
},
["Disonancia en el vacío"] = {
410087,
410088,
},
["Tambor de Dinn"] = {
410127,
},
["Trago drógbar"] = {
410128,
},
["Medianoche en la feria"] = {
410129,
},
["Tom"] = {
410130,
},
["[DNT] Emerge"] = {
410131,
455650,
1213245,
1314959,
1314992,
},
["Carretilla de los investigadores"] = {
410132,
},
["Lanzar jarra"] = {
410133,
},
["Protección de línea temporal"] = {
410134,
410136,
410314,
410316,
414330,
414332,
414333,
414363,
414365,
414654,
414655,
},
["Estofado ígneo de Phiary"] = {
410135,
},
["Dragontina perdida"] = {
410137,
410148,
},
["Avance aplastante"] = {
410138,
411639,
411703,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["Espíritu de llama de las Sombras"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["Ritual fundido"] = {
410172,
410177,
410178,
411205,
412264,
412287,
},
["Colapso inminente"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["Huida de la cueva"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Chistera curiosa"] = {
410186,
410192,
},
["Iniciar misión de vuelo"] = {
410194,
},
["Iniciar misión de vuelo de la Horda"] = {
410195,
},
["Iniciar misión de vuelo de la Alianza"] = {
410196,
},
["[DNT] Oathbinder"] = {
410197,
},
["Haz de elemento de hielo"] = {
410198,
410337,
410340,
410341,
},
["Haz de elemento de tierra"] = {
410203,
410329,
410330,
410336,
},
["Haz de elemento de aire"] = {
410204,
410335,
410338,
410342,
},
["Vale multipropiedad de Destellorogg"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["Start Dig [DNT]"] = {
410211,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["Colega de excavación de Myrrit"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Tenacidad terránea"] = {
410218,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["Aliento de llama de las Sombras"] = {
410223,
410225,
418468,
418469,
420994,
421925,
448564,
448566,
449443,
449494,
1291519,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["Inmolación sombría"] = {
410226,
},
["Rodela de impacto Aceroinfernal"] = {
410229,
455213,
},
["Crema de Ponzo"] = {
410242,
410281,
},
["Mente destrozada"] = {
410246,
410833,
},
["Maestro pastor"] = {
410248,
410259,
},
["Protección radiante"] = {
410249,
414493,
415828,
1248847,
1248865,
1249595,
1261023,
},
["Destino azaroso"] = {
410253,
439606,
},
["Levantamiento de peso"] = {
410257,
},
["Señor Supremo"] = {
410260,
},
["Refrigerio agonizante"] = {
410267,
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Muñeco de pato descomunal"] = {
410269,
},
["Vacío apresador"] = {
410270,
410271,
1257597,
1257599,
1257602,
1257604,
1257610,
},
["Invocar ayudante drógbar"] = {
410273,
410274,
410282,
410283,
},
["Pedazo de carne"] = {
410277,
410279,
410286,
1257612,
1257616,
1257720,
},
["Ratoncito olfateador"] = {
410280,
},
["Por los cuernos"] = {
410284,
},
["Garra chasqueadora"] = {
410288,
465735,
},
["Quest Launch"] = {
410292,
},
["Cadenas de arrastre"] = {
410299,
},
["Canalización alfa"] = {
410300,
410826,
},
["Armadura forjada con sangre"] = {
410301,
410305,
},
["Cargamento de cristal"] = {
410306,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["Pegote clariescama pegajoso"] = {
410322,
410323,
},
["Clariescama pegajoso"] = {
410324,
},
["Llevando un bebé múrloc"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Aceleración de línea temporal"] = {
410327,
410332,
410394,
414496,
414600,
},
["Lanzar bebé múrloc"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Baba profunda"] = {
410333,
},
["Ganancias"] = {
410345,
},
["Rechazo de línea temporal"] = {
410349,
410356,
410359,
413976,
},
["Cayada llameante"] = {
410351,
410353,
410365,
410369,
410371,
},
["Estirar tiempo"] = {
410352,
410355,
413924,
414356,
},
["Armonización salvaje"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["Sollozar"] = {
410374,
},
["Bendición de línea temporal"] = {
410407,
410411,
410413,
410415,
410416,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Área de descanso"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Embate catastrófico"] = {
410506,
410516,
410535,
410540,
},
["Calor explosivo"] = {
410509,
451812,
},
["Tormento inagotable"] = {
410511,
410515,
410517,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Varita de fuego"] = {
410519,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Vapores de hongos fétidos"] = {
410533,
},
["Lluvia de rescoldos"] = {
410537,
410538,
410539,
421328,
421329,
421332,
421333,
421334,
427252,
},
["Introducción de Kazzara"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["Receptáculo de esencia"] = {
410607,
410649,
410660,
410661,
413973,
414513,
414514,
414515,
414895,
414896,
415421,
415422,
},
["Mochila de lava fundida"] = {
410610,
},
["Fin de la existencia"] = {
410611,
410625,
},
["Marcador de emanaciones básicas"] = {
410612,
},
["Marcador de emanaciones ácidas"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
410621,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["Esencia de Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["Trasladar Carga hacia delante a la barra de acción"] = {
410627,
},
["Trasladar Ascenso hacia el cielo a la barra de acción"] = {
410630,
},
["Trasladar Oleada giratoria a la barra de acción"] = {
410632,
},
["Trasladar Cerradura temporal bronce a la barra de acción"] = {
410633,
},
["Trasladar Freno aéreo a la barra de acción"] = {
410634,
},
["Fractura temporal"] = {
410635,
},
["Trasladar los hechizos de jinete de dragones a la barra de acción"] = {
410637,
},
["Providencia radiante"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["¡Cuánta purpurina!"] = {
410652,
},
["Zarpas azures"] = {
410655,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["¡Tienes correo!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Perturbación de receptáculo"] = {
410682,
},
["Florecimiento simbiótico"] = {
410685,
410686,
},
["Prolongar vida"] = {
410687,
},
["Conducto reventado"] = {
410690,
410883,
410889,
},
["Anticipación ardiente"] = {
410692,
410693,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410694,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["Invocar anomalía de la línea temporal"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Fusión ardiente"] = {
410713,
410734,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Marcador de escolta"] = {
410727,
},
["Canalización beta"] = {
410733,
410824,
},
["Atacar múrloc"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Restablecer marcadores"] = {
410739,
},
["Prole renovada"] = {
410742,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Summon Dark 02 [DNT]"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
411595,
},
["Restablecer todo"] = {
410772,
},
["Esferas zen"] = {
410777,
1243554,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["Parar el tiempo"] = {
410783,
},
["Golpe reverberante"] = {
410784,
},
["Forzar llevar bebé múrloc"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Geomancia"] = {
410787,
},
["Aroma dulce"] = {
410788,
},
["Temblores de la tierra"] = {
410792,
411152,
},
["Marcador de objetivo de múrloc"] = {
410795,
},
["Hedor caótico"] = {
410800,
},
["Puertas de la ciudadela"] = {
410801,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Arrastrando huevo gigante"] = {
410811,
410818,
},
["Saeta de tiempo"] = {
410819,
},
["Canalización omega"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
447426,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Movimiento de huevo"] = {
410852,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Sudario de flama oscura"] = {
410871,
},
["Viento impetuoso"] = {
410873,
410997,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Golpe desplazador"] = {
410875,
410890,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["Mente fracturada"] = {
410878,
},
["Escalofrío persistente"] = {
410879,
},
["[DNT] ping ollie"] = {
410880,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Controller Periodic"] = {
410891,
415531,
415535,
432302,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["Frost Breath [DNT]"] = {
410896,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["Orbe de infinidad"] = {
410904,
410905,
410906,
410907,
417403,
},
["Nova de infinidad"] = {
410908,
},
["Soldado desplazado en el tiempo"] = {
410911,
},
["[DNT] Phase"] = {
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Montón de peces"] = {
410919,
430335,
},
["Start Conversation"] = {
410921,
410922,
410923,
410924,
410925,
410926,
410927,
410928,
410929,
},
["Fétido y apestoso"] = {
410930,
410932,
},
["Garra chasqueadora vibrante"] = {
410931,
},
["Piel de baba"] = {
410933,
410936,
},
["Traslación etérea"] = {
410939,
410941,
},
["Piedra de alma de Madame Sombra"] = {
410940,
411286,
412234,
413964,
413965,
},
["Invocar sabiduría de Senegos"] = {
410944,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Barril de pescado"] = {
410949,
},
["Grimorio de Madame Sombra"] = {
410952,
},
["Corazón volcánico"] = {
410953,
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["Probando el tótem búhico"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Latido volcánico"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Enable Living Bomb"] = {
410969,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["Escena 4 de conversación JR de la entrada de Aberrus"] = {
410990,
},
["Efecto visual de Príncipe de las Nubes"] = {
410991,
},
["Efecto visual de disolución del viento"] = {
410992,
},
["Efecto visual de borrasca turbulenta"] = {
410993,
},
["Ventolera"] = {
410998,
},
["Explosión presurizada"] = {
410999,
},
["Guardia de nubes"] = {
411000,
},
["Turbulencia"] = {
411002,
411003,
1216044,
},
["Ciclón de bombas"] = {
411004,
411005,
},
["Añadir afijo de piedra angular: Enredadera"] = {
411013,
},
["Añadir afijo de piedra angular: Afligida"] = {
411014,
},
["Añadir afijo de piedra angular: Incorpórea"] = {
411015,
},
["Estrella de Hundecielos"] = {
411016,
},
["Magma de introducción de Kazzara"] = {
411020,
},
["Desplazamiento en el tiempo"] = {
411023,
418085,
418086,
418091,
},
["[DNT] Door"] = {
411026,
411027,
411033,
411042,
411086,
411147,
},
["[DNT] - VFX"] = {
411029,
},
["[DNT] Verificar solución"] = {
411031,
},
["[DNT] Check GUIDS"] = {
411035,
},
["Esfera de esperanza"] = {
411036,
},
["[DNT] Eject Self"] = {
411037,
},
["Esfera de desesperación"] = {
411038,
},
["Campamento de Carga: Abrasión de Escarcha"] = {
411039,
},
["[DNT] Language Immunity"] = {
411040,
},
["Oro pesado"] = {
411045,
},
["Portal a Uldum"] = {
411046,
},
["Portal a las Tierras Inhóspitas"] = {
411048,
},
["Portal al Estrecho de Tiragarde"] = {
411052,
462565,
},
["Prueba de esclusa - Cancelar/descargar"] = {
411053,
},
["Prueba de esclusa - Precargar"] = {
411054,
},
["Prueba de esclusa - Transferir"] = {
411056,
},
["[DNT] Sweetly Scented"] = {
411058,
},
["Portal a Nazmir"] = {
411059,
},
["Nuevo tónico antiolores niffen"] = {
411060,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT] Chaotic Stench"] = {
411062,
},
["[DNT] Summon Buried Wealth"] = {
411064,
},
["Hedor abrumador"] = {
411065,
},
["[DNT] Overwhelming Odor"] = {
411066,
},
["[DNT] Bell Toll - Ping"] = {
411072,
},
["Cancel Auras [DNT]"] = {
411074,
411358,
411699,
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1234704,
1235099,
1240477,
1240478,
1243001,
},
["Teletransporte a: Azegonía"] = {
411080,
},
["Presencia de Malygos"] = {
411081,
411089,
},
["Aura de introducción de fase 2"] = {
411082,
},
["[DNT] Bell Toll - Aura"] = {
411084,
412565,
},
["[DNT] Bell Toll - Audio"] = {
411085,
412567,
},
["Artefacto muy pesado"] = {
411087,
411088,
},
["DNT - Valdrakken Accord - Rank 26 - Winding Slitherdrake Armor Fixup"] = {
411090,
},
["Vigilante de sanación de bebé múrloc"] = {
411095,
},
["Soltar artefacto"] = {
411096,
},
["Conjunto de clase de sacerdote Sagrado 10.1 (2 piezas)"] = {
411097,
},
["Golpes de espíritu de tormenta"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Fragmentos de artefacto"] = {
411101,
},
["Complete Ch 5 and Delay for Ch 6 (DNT)"] = {
411104,
},
["[DNT]Aurantia Ping 1"] = {
411105,
},
["[DNT]Aurantia Ping 2"] = {
411106,
},
["[DNT]Aurantia Ping 3"] = {
411107,
},
["Idioma nativo"] = {
411108,
},
["[DNT] Levitating Prototype"] = {
411109,
},
["Noticiero"] = {
411110,
},
["Liberación maloliente"] = {
411111,
},
["Bomba de olor"] = {
411112,
411114,
},
["Phase: Guards During Fire [DNT]"] = {
411121,
},
["Phase: Guards NOT During Fire [DNT]"] = {
411123,
422571,
422575,
},
["Campamento de Carga completado"] = {
411135,
},
["Examinar dispositivo"] = {
411137,
},
["Indumentaria: Galas de renovación azures"] = {
411139,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Pompito"] = {
411145,
411168,
411169,
},
["Magma explosivo"] = {
411149,
411182,
411848,
},
["Presencia de Neltharion"] = {
411155,
411156,
},
["Flema de arena"] = {
411158,
},
["Flema de Naturaleza"] = {
411160,
},
["Erupción dorada"] = {
411161,
},
["Flema de tierra"] = {
411162,
},
["Llave con grabados de luz"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["[DNT] Elemental Binding"] = {
411172,
411494,
},
["[DNT] Summon Skelethyr"] = {
411180,
},
["Invocar moco"] = {
411183,
},
["Botín de pieza"] = {
411185,
411190,
411192,
411193,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Acariciar a Raidon"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["Sales olfativas"] = {
411211,
},
["Cenizas de magma"] = {
411219,
411221,
411223,
411303,
411305,
},
["Brotando"] = {
411225,
},
["Llama de Ignara"] = {
411230,
},
["¡Enfriado!"] = {
411243,
},
["[DNT]Snail Go Home Aura"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Q06 - Aceptar hechizo"] = {
411247,
411248,
},
["Equipo local"] = {
411250,
},
["Equipo visitante"] = {
411252,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["Vientos de Santuario"] = {
411256,
},
["[DNT]Cancel Smell-o-vision Aura"] = {
411257,
},
["[DNT] Attack Me"] = {
411258,
},
["Invocar espíritu de djaradin"] = {
411260,
},
["[DNT] Remove Flag Aura"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Transformación de Ebyssian"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["Lazo para alimañas"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Attackable Target"] = {
411287,
},
["Olorcillo caprichoso"] = {
411292,
},
["Invocar matriz de conocimiento de los titanes"] = {
411293,
},
["[DNT] Whimsical Whiff"] = {
411294,
},
["Salva de descarga de pescado"] = {
411300,
},
["Salva cósmica"] = {
411302,
},
["Murciélago ruidoso y enfadado"] = {
411304,
},
["Regurgitar lítico"] = {
411306,
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["Tornillo expuesto"] = {
411351,
},
["Fuerza de Tyr"] = {
411353,
411371,
},
["Túnel de madriguera niffen"] = {
411356,
412369,
},
["Champiabrazón"] = {
411357,
411403,
},
["Lanzar orbe"] = {
411359,
412257,
},
["Reiniciando"] = {
411360,
},
["[DNT] Hugshroom"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Cancel All Private Conversations [DNT]"] = {
411366,
},
["Caracol de lava picante"] = {
411367,
413311,
},
["Alimentar a Magmorax"] = {
411368,
},
["Suelo bendito"] = {
411372,
411374,
},
["Invocar dúo de espíritus djaradin - A"] = {
411373,
},
["Conjunto de clase de monje Viajero del viento 10.1 (4 piezas)"] = {
411375,
},
["Vulnerabilidad a Pirosombra"] = {
411376,
},
["Imagen de Neltharion"] = {
411388,
411389,
},
["Eyección de agua"] = {
411393,
},
["Cristal vil potenciado"] = {
411398,
411456,
},
["Ráfaga salobre"] = {
411399,
},
["Bofetón espectral"] = {
411404,
},
["Ira de espíritu"] = {
411405,
},
["Tromba espumosa"] = {
411407,
411596,
411597,
411604,
411610,
},
["Pesadilla enfocada"] = {
411408,
},
["Chupando"] = {
411409,
},
["Soltar cristal vil"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Té de Don Girasol"] = {
411412,
456854,
},
["Cristal de aspecto inocente"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Mr. Sunflower Reaction conversation [DNT]"] = {
411418,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Receptáculo"] = {
411422,
},
["Enter Delves (DNT)"] = {
411423,
},
["Invocar dúo de espíritus djaradin - B"] = {
411425,
},
["Urna de espíritus djaradin"] = {
411427,
},
["Pedir escaneo"] = {
411428,
},
["Cronotejido"] = {
411429,
411433,
411434,
},
["Pringue de caracol"] = {
411431,
},
["Scan Target [DNT]"] = {
411435,
},
["Abriendo cofre"] = {
411436,
},
["Laceraciones brutales"] = {
411437,
},
["[DNT] Slam Screenshake"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["Ysergle"] = {
411448,
},
["Ráfaga de calor"] = {
411449,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmético - Tomando notas, drógbar"] = {
411451,
},
["Paso de caracol"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Pasos babosos"] = {
411459,
},
["Baba de Azmerloth"] = {
411460,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Asaltos de Fyrakk: Precarga de humo"] = {
411463,
},
["Dolencia de caracol"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Desactivando elementos"] = {
411472,
},
["Olor fétido"] = {
411473,
},
["Desechar guijarro"] = {
411474,
},
["Scan Target Cancel [DNT]"] = {
411475,
},
["Runa vantus: Elemental de Pirosombra"] = {
411476,
411477,
411514,
411515,
},
["Polvo de guijarro"] = {
411484,
},
["Tirar de tornillo expuesto"] = {
411495,
},
["Preparando girocóptero"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Petardo"] = {
411502,
471811,
},
["[DNT]Gold Spell Effect"] = {
411506,
},
["[DNT] Summon Smelly Object Trigger"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Aura de sonido"] = {
411529,
1246509,
},
["Círculo rejuvenecedor"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["Teletransporte temporal a Lordaeron"] = {
411545,
},
["[DNT] Pressure Plate On"] = {
411546,
},
["[DNT] Placa de presión desactivada"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["Virote"] = {
411550,
},
["Expedición fructífera"] = {
411552,
},
["Dar el mapa a Myrrit"] = {
411553,
414403,
},
["[DNT] Drogbar Weights"] = {
411554,
},
["Teletransporte temporal al Margen del Eón"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["Escorpión de cristal vil"] = {
411565,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Lanzar cristal vil"] = {
411570,
411571,
},
["Cupón de cueva de bandera comprado"] = {
411572,
},
["Magmosnax"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Caracolada"] = {
411581,
},
["Tormenta de dinamita"] = {
411585,
411586,
411587,
},
["Topodeka 3000"] = {
411588,
411589,
},
["Recién escaneado"] = {
411592,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
424554,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["Olor horrible"] = {
411600,
},
["Retumbo"] = {
411601,
415474,
415475,
},
["Símbolo de amistad"] = {
411602,
},
["Hirviendo"] = {
411607,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["Establecer mapa de piedra angular: Cumbre del Vórtice"] = {
411613,
},
["Impacto elemental"] = {
411618,
},
["[DNT] Credit: Final Boss Room Entry Reached"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["Ráfaga Ley"] = {
411625,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Cadenas ardientes"] = {
411633,
},
["Escultor volcánico"] = {
411634,
},
["Revuelto de huevo"] = {
411638,
},
["Capón empapado"] = {
411644,
},
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["[DNT] Candle Visual"] = {
411651,
},
["Estandarte de pesadilla"] = {
411653,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Recuperar diseños"] = {
411656,
411662,
411663,
411665,
},
["Argumentos de peso"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
411791,
},
["Arrogancia dominante"] = {
411661,
},
["Flame intro bolt [DNT]"] = {
411664,
},
["[DNT] Scrolls Visual"] = {
411668,
},
["[DNT] Experiment Visual"] = {
411683,
},
["Conjurar pluma"] = {
411685,
},
["Cancel Frost [DNT]"] = {
411686,
},
["Cancel Fire [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["Progreso de objetivo"] = {
411691,
},
["[DNT] Summon Crystal Worm"] = {
411694,
},
["Escarcha extintora"] = {
411696,
411702,
411768,
},
["Llama de descongelación"] = {
411698,
411705,
},
["Mordedura babosa"] = {
411700,
},
["Formar a Cardesseno"] = {
411706,
412013,
},
["Sentidos primigenios"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["Revestimiento obsidiana"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Indumentaria: Caperuza y capa de enemistad"] = {
411727,
},
["Combinar fragmentos"] = {
411729,
411838,
450842,
},
["Invocar a Djaruun"] = {
411740,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["Visión verdadera"] = {
411745,
420845,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Fragmentos de elementium"] = {
411747,
411748,
411749,
411750,
},
["[DNT] Trash Worldstate Check"] = {
411751,
},
["Flame Intro Explosion [DNT]"] = {
411752,
},
["Efectos visuales de Ministro del Aire"] = {
411753,
},
["[DNT]Kill Trash"] = {
411757,
411758,
},
["Flame Intro Bolt Aura [DNT]"] = {
411759,
414810,
},
["Shadow intro bolt [DNT]"] = {
411760,
},
["Shadow Intro Bolt Aura [DNT]"] = {
411761,
414811,
},
["Shadow Intro Explosion [DNT]"] = {
411762,
},
["Ráfaga infinita"] = {
411763,
},
["Muuurrrrrrrrrrrrrrrrgle"] = {
411765,
},
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Dejar de jugar al lavalón"] = {
411776,
},
["[DNT] Area Trigger Aura"] = {
411778,
414049,
416558,
416813,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Piedra de alma en la cabeza"] = {
411783,
},
["¡Abordados!"] = {
411786,
411790,
},
["Prueba de invocación"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["Castigo de pilón"] = {
411792,
},
["Anillo de resplandor flamígero"] = {
411794,
411826,
411827,
411831,
411833,
411846,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Moco trepador"] = {
411798,
411799,
},
["Mota de Nasz'uro"] = {
411800,
412624,
412637,
},
["Escamas envolventes de Voraxian"] = {
411801,
},
["Comprobación de jugador"] = {
411806,
1310091,
1310093,
},
["Frenesí de Fyrakk"] = {
411807,
411810,
411812,
},
["Eyección de baba"] = {
411808,
411811,
411813,
},
["[DNT] Neltharion Hologram Replay"] = {
411815,
},
["[DNT] Q07a - Sabellian Ping"] = {
411816,
},
["10.1 Asaltos de Fyrakk - Fyrakk se acerca - Visual de jugador (ZTO)"] = {
411818,
},
["Transición a dracónido mutado Zskarn VO"] = {
411819,
},
["Transición a dracthyr Zskarn VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Neutralizar cargas"] = {
411828,
411829,
},
["Guijarro de la cueva"] = {
411834,
411835,
411836,
411840,
},
["Ruina ígnea"] = {
411837,
411839,
411842,
},
["Llamar gusano de magma"] = {
411847,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["Teletransporte a Sarkareth"] = {
411861,
},
["Bilis ácida"] = {
411862,
},
["HOLA"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["Guijarros de la cueva"] = {
411870,
},
["Aterrizaje aterrador"] = {
411872,
411873,
411874,
411877,
},
["Bilis mucilaginosa"] = {
411892,
411893,
},
["Aplicar broche de cinto ensombrecido"] = {
411897,
411898,
411899,
},
["Fluido de penumbra"] = {
411900,
},
["Bote sombrío"] = {
411901,
411902,
411903,
411904,
},
["Hervor de llamarada"] = {
411905,
},
["Bote flamígero"] = {
411906,
411907,
411908,
411909,
},
["Consumir Pirosombra"] = {
411912,
},
["Escape de Pirosombra"] = {
411913,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Golpe de fuego aterrador"] = {
411916,
},
["Emisión de fuego aterrador"] = {
411917,
411918,
},
["Aceroinfernal destrozado"] = {
411921,
413141,
},
["Mandíbulas taladradoras"] = {
411923,
411924,
},
["Elevación cósmica"] = {
411927,
411928,
412599,
412600,
},
["Roquibatido de bayarraíz"] = {
411931,
},
["Imán de desesperabot"] = {
411933,
},
["Motilidad magnética"] = {
411934,
},
["Arenas vigorizantes"] = {
411935,
411937,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["Ayuda del milenio"] = {
411949,
411952,
412029,
},
["Tejido de portal"] = {
411954,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Defensa del milenio"] = {
411969,
},
["Escamas recogidas"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cronofusión"] = {
411994,
412393,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
421433,
},
["Cuerpo a cuerpo acelerado"] = {
412011,
412017,
},
["Tempotajo"] = {
412012,
412044,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["Grímpola obsidiana"] = {
412015,
},
["Acechando a la presa"] = {
412021,
412022,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Quemadura cronal"] = {
412027,
},
["Light Trigger - Player"] = {
412037,
},
["¡Aparece el goblin del tesoro!"] = {
412038,
},
["Carga de lava"] = {
412046,
412047,
423406,
423410,
423411,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Ruptura temporal"] = {
412052,
412055,
412060,
412063,
412065,
412099,
412110,
412111,
412125,
412126,
},
["Enlace al Infinito"] = {
412061,
},
["Análisis térmico"] = {
412062,
},
["Misil de sangre"] = {
412068,
412071,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["Contaminado"] = {
412074,
412075,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["Draco Ala Abisal de las grutas"] = {
412088,
},
["Esfera de purificación"] = {
412089,
412090,
412093,
412095,
},
["Pisotear criatura"] = {
412094,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Investigación sísmica"] = {
412104,
412105,
412119,
412124,
},
["Resistencia magnética"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["De turisteo"] = {
412112,
412654,
},
["Orbe de contemplación"] = {
412128,
412129,
412130,
412131,
418418,
418435,
},
["Golpe temporal"] = {
412135,
412136,
412137,
412138,
},
["Cosmetic RP"] = {
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["Añadir afijo de piedra angular: Protectora"] = {
412150,
},
["Raíces aferradoras profundas"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Oscuridad ensombrecida"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Cancelar oscuridad"] = {
412158,
},
["Temple luminoso"] = {
412168,
},
["Mordisqueo incesante"] = {
412172,
},
["Desvío de magma"] = {
412176,
},
["Arcada de guijarros"] = {
412177,
412186,
412187,
412213,
},
["Gigaexplosión electropotenciada"] = {
412200,
412225,
},
["Tormenta de arena protectora"] = {
412212,
412215,
412238,
412242,
412244,
412246,
412708,
412709,
414922,
},
["Colocando rocas"] = {
412216,
},
["Emberthal Ch2 Singed on accept Event"] = {
412217,
},
["Ventaja oscura"] = {
412222,
},
["Babosa pringosa"] = {
412226,
412227,
},
["Vigilante de sanación de vigía herido"] = {
412229,
},
["Salva de descarga de cohetes"] = {
412233,
412239,
},
["Hoja emponzoñada"] = {
412235,
412240,
451758,
1239775,
},
["Carrera de cajón"] = {
412241,
},
["Coger bombas"] = {
412247,
},
["Desplazamiento Arcano"] = {
412252,
412275,
412276,
},
["Puñetazo estático"] = {
412262,
},
["Luz persistente"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Agitación Arcana"] = {
412284,
412289,
},
["Tormenta de Flama Oscura"] = {
412288,
412310,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["El cebo de la criatura se ha colocado aquí recientemente"] = {
412299,
},
["Haz limpiador de impurezas"] = {
412301,
},
["Plumas de Flama Oscura"] = {
412312,
412313,
412332,
},
["Limpiador de impurezas"] = {
412315,
},
["¡Sal volando!"] = {
412320,
},
["Formar"] = {
412321,
},
["Torpe"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Capitán de los cielos Kragg"] = {
412329,
},
["Veneno verde"] = {
412334,
},
["Objeto personal de la Luz (5 cargas)"] = {
412347,
},
["Gasa temporal potenciada"] = {
412350,
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["Ráfaga calcificadora"] = {
412360,
412361,
},
["Luz de Attica"] = {
412363,
426361,
},
["Tierra desintegradora"] = {
412366,
412370,
412372,
412394,
420476,
420477,
420481,
},
["Sondaluz cegadora"] = {
412368,
},
["Refugio de polvo"] = {
412371,
},
["Pedazo de tierra"] = {
412373,
412377,
412379,
},
["Arenas vertiginosas"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Arrojar Luz"] = {
412381,
412382,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Blub"] = {
412389,
},
["Aullidos aterrorizadores"] = {
412402,
},
["Amalgama volátil"] = {
412403,
413342,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Somanta de palos"] = {
412408,
},
["Alquimia gastronómica"] = {
412414,
412415,
},
["Rádula cristalina"] = {
412420,
412459,
},
["Mugre repugnante"] = {
412431,
},
["Evacuación gastronómica"] = {
412436,
},
["Gran salto"] = {
412441,
412444,
412446,
412460,
412463,
},
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["Zarpas desolladoras"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Subyugando demonio"] = {
412453,
},
["Fundirse con el entorno"] = {
412454,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Resucitado"] = {
412468,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Sobrecarga volcánica"] = {
412474,
412476,
412482,
412490,
},
["Sombrero de criomántico"] = {
412484,
},
["Lenguas de llamas"] = {
412486,
},
["Sombrero de piromántico"] = {
412487,
},
["Pez con pancita"] = {
412489,
},
["Sombrero de archimago"] = {
412491,
},
["Brazocalipsis"] = {
412492,
412493,
412494,
},
["Piernas de acero"] = {
412495,
412496,
},
["Aullido de dragón"] = {
412500,
},
["Aura: aroma a canela"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura: aroma invisible"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Vencedor - Pulso"] = {
412523,
},
["Grímpola de Leyenda obsidiana"] = {
412530,
},
["Senda de los naaru"] = {
412555,
},
["Vencedor - Pose"] = {
412561,
421062,
},
["Vencedor - Pose b"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["Sombrero de druida"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["Zancada de ébano"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Chorro de Pirosombra"] = {
412622,
412627,
412628,
},
["Vertido de Pirosombra"] = {
412625,
},
["Estandarte de la Llama Hendida"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["Donar remanente radiante"] = {
412635,
412638,
415778,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431257,
431260,
431261,
431262,
431945,
431947,
432019,
432020,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
},
["Ajustar tamaño"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Transfigurador etéreo"] = {
412643,
},
["Marcar misiones"] = {
412645,
423727,
423729,
427527,
1214772,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["Explosiva"] = {
412651,
412652,
412653,
412662,
},
["[DNT] Legion You Gear"] = {
412659,
},
["Oleada destructiva"] = {
412661,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Cogiendo oro"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Muchos pellizcos"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Acumulación de aura"] = {
412677,
442519,
},
["Pellizco enorme"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Temporizador de acumulaciones"] = {
412680,
442548,
},
["Eliminador de acumulaciones"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Invocación de espada"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["Hambre inagotable"] = {
412695,
412697,
412699,
412762,
},
["Más o menos"] = {
412701,
},
["Cancelar Más o menos"] = {
412702,
},
["Atemporalidad"] = {
412710,
412712,
1289631,
},
["Hilos entrelazados"] = {
412713,
},
["Muéstrame tu fuerza"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Mañana, hoy"] = {
412723,
},
["Embozo de centinela"] = {
412731,
412766,
412804,
},
["Dominio implacable"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Clone Testing [DNT]"] = {
412741,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["Eliminador de Cargas de luz"] = {
412746,
},
["Luz vinculante"] = {
412747,
415223,
},
["Cargas de luz"] = {
412748,
},
["Transportando cachorro perdido en el tiempo"] = {
412760,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["Cinco blasones de Pirosombra de vástago"] = {
412767,
},
["Descomposición anacrónica"] = {
412768,
412769,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Dominio corrupto"] = {
412772,
412777,
412794,
},
["Diez blasones de Pirosombra de vástago"] = {
412773,
},
["Solo de batería"] = {
412775,
412778,
412781,
},
["Quince blasones de Pirosombra de vástago"] = {
412776,
},
["Diez blasones de Pirosombra de draco"] = {
412779,
},
["Cinco blasones de Pirosombra de draco"] = {
412780,
},
["Quince blasones de Pirosombra de draco"] = {
412786,
},
["Garras más afiladas"] = {
412795,
},
["Reflejos más veloces"] = {
412796,
},
["Cerebro más grande"] = {
412799,
},
["Articulaciones más ágiles"] = {
412801,
},
["Piel más gruesa"] = {
412802,
},
["Flema de añublo"] = {
412803,
412806,
412810,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Embelesar a la multitud"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Músculos más grandes"] = {
412828,
},
["Pelaje más esponjoso"] = {
412829,
},
["Glúteos más definidos"] = {
412832,
412847,
412848,
417637,
417638,
},
["Visión más aguda"] = {
412833,
},
["Corazón más poderoso"] = {
412834,
},
["Revelación agostadora"] = {
412837,
412838,
412927,
},
["Saludar a tus fans"] = {
412844,
417109,
},
["Orbe mutagénico de Ulderoth"] = {
412846,
},
["¡Pete el Curioso!"] = {
412853,
412854,
},
["Hacer cola para las Cámaras de Parasitación"] = {
412855,
},
["Hacer cola para el Relicario de Opulencia"] = {
412856,
},
["Hacer cola para la Sangre de la piedra"] = {
412857,
},
["Hacer cola para Una audiencia con arrogancia"] = {
412858,
},
["Hacer cola para la Vanguardia del Carcelero"] = {
412859,
},
["Hacer cola para la Bastilla Tenebrosa"] = {
412860,
},
["Hacer cola para los Grilletes del Destino"] = {
412861,
},
["Hacer cola para La Venganza"] = {
412862,
},
["Hacer cola para la Piedra Angular de la Creación"] = {
412863,
},
["Hacer cola para las Llanuras Efímeras"] = {
412864,
},
["Hacer cola para el Yugo de la Dominación"] = {
412865,
},
["Hacer cola para el Plan Maestro"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Pedrusco en caída"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["Saco de residuos de Pirosombra"] = {
412880,
},
["Saco grande de residuos de Pirosombra"] = {
412881,
},
["Llama de resguardo"] = {
412887,
},
["[DNT]Unstable Embers"] = {
412890,
413110,
},
["Erupción abrasadora"] = {
412895,
412901,
412902,
412903,
412905,
1241114,
1241116,
1241117,
1241118,
1241121,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["Carga de luz añadida (añadir 1 carga) Parte 2 (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Talismán de inteligencia"] = {
412909,
},
["Analizando cáliz"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["Grímpola de Leyenda carmesí"] = {
412912,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Carne y hueso"] = {
412916,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["Presa implacable"] = {
412920,
412922,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["Embate fundido"] = {
412928,
412963,
412995,
413011,
427432,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Rebosante de conocimiento"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["Tierra fundida"] = {
412943,
},
["Inspeccionando la escena"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Obtener pista"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
},
["Indumentaria: Ropas soleadas de vagabundo"] = {
412949,
},
["Indumentaria: Ropas acuáticas de vagabundo"] = {
412950,
},
["Indumentaria: Ropas ciruela de vagabundo"] = {
412951,
},
["Indumentaria: Ropas desgastadas de vagabundo"] = {
412952,
},
["Indumentaria: Ropas anaranjadas de vagabundo"] = {
412953,
},
["Indumentaria: Ropas de camuflaje de vagabundo"] = {
412954,
},
["Indumentaria: Ropas profundas de vagabundo"] = {
412955,
},
["Indumentaria: Ropas nubladas de vagabundo"] = {
412956,
},
["Indumentaria: Ropas verdeantes de vagabundo"] = {
412957,
},
["Indumentaria: Ropas vivaces de vagabundo"] = {
412958,
},
["Indumentaria: Ropas sepia de vagabundo"] = {
412960,
},
["Indumentaria: Ajuar soleado de errante"] = {
412966,
},
["Indumentaria: Ajuar acuático de errante"] = {
412967,
},
["Indumentaria: Ajuar ciruela de errante"] = {
412968,
},
["Indumentaria: Ajuar desgastado de errante"] = {
412969,
},
["Indumentaria: Ajuar anaranjado de errante"] = {
412970,
},
["Indumentaria: Ajuar de camuflaje de errante"] = {
412971,
},
["Indumentaria: Ajuar profundo de errante"] = {
412973,
},
["Indumentaria: Ajuar nublado de errante"] = {
412974,
},
["Indumentaria: Ajuar verdeante de errante"] = {
412975,
},
["Indumentaria: Ajuar vivaz de errante"] = {
412976,
},
["Indumentaria: Ajuar sepia de errante"] = {
412977,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Teletransporte temporal al Templo del Orden"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["Teletransporte temporal a Tyrhold"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Peste de cadáver"] = {
412989,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["Orbe de protección"] = {
412997,
412999,
},
["Absorber sanación"] = {
412998,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Cronocorte"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["Dummy [DNT]"] = {
413019,
1284128,
1284181,
1284760,
1284761,
1284762,
1284763,
1284764,
1284765,
1284766,
1284767,
1284768,
1284769,
1284770,
1284771,
1284772,
1284773,
1284774,
1285703,
1302798,
1302799,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["Radiancia ancestral"] = {
413023,
},
["Talismán de maniquí"] = {
413025,
413036,
413038,
},
["Combinar llama"] = {
413033,
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["Esperanza de vida hendida"] = {
413041,
416716,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Ecos oscuros"] = {
413044,
413047,
},
["Agarre aterrador"] = {
413046,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["Disfraz con sombrero de Boralus"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Silbato de centinela"] = {
413061,
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Cancelar acción en bucle de IA"] = {
413081,
},
["Potenciar esencia espectral"] = {
413086,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["Poder del Vacío"] = {
413106,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["¡Trampa temporal!"] = {
413111,
413112,
},
["Realizando un ritual"] = {
413113,
417799,
},
["¡Se acaba el tiempo!"] = {
413115,
},
["Babosa de magma"] = {
413119,
},
["Mamut de asedio"] = {
413121,
},
["Tirarrayos zaqali"] = {
413122,
},
["Pisotón de fatalidad"] = {
413123,
},
["Caracol de roca"] = {
413125,
},
["Alfazaque de cueva"] = {
413126,
},
["Daga giratoria"] = {
413127,
413131,
413136,
},
["Ratón de ascuas"] = {
413128,
},
["Esputo de fatalidad"] = {
413129,
413130,
413137,
413138,
},
["Rugido virulento"] = {
413133,
467176,
467177,
},
["Golpe de lava de las Sombras"] = {
413134,
413135,
},
["Fragmento de escudo de ciclón"] = {
413157,
413158,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["Perdido en las nubes"] = {
413165,
413166,
413167,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Salva temporal"] = {
413177,
413193,
413194,
413195,
413196,
413202,
413220,
413222,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["Antifase"] = {
413205,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Invocar: arañita sombraceguera"] = {
413207,
413216,
},
["Azotado por la arena"] = {
413208,
},
["Alineación de fases"] = {
413209,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Tocado por el tiempo"] = {
413211,
},
["Cargar gasa temporal"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Cronorráfaga"] = {
413219,
413315,
415554,
415769,
},
["Cromi normal"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["Máximo de acumulaciones"] = {
413239,
},
["Invocando al heraldo"] = {
413240,
},
["Ubicación capturada"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Despejar auras de recuerdos antiguos"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Teletransporte temporal a la Morada de las Sombras"] = {
413250,
},
["Reparar comisión de El Alba Argenta"] = {
413253,
},
["Tormenta Hundecielos"] = {
413262,
},
["Nova Hundecielos"] = {
413263,
413264,
},
["[DNT] Summon Portal"] = {
413266,
},
["Eléctrico"] = {
413269,
413270,
413327,
},
["Impacto descendente"] = {
413271,
},
["Golpe voltaico"] = {
413280,
413281,
413282,
413283,
413284,
413288,
413293,
413300,
},
["Piedras de la Plaga"] = {
413285,
},
["Ráfaga descendente"] = {
413295,
413296,
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["Vientos cambiantes"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["A sotavento de Altairus"] = {
413319,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["Robopatada"] = {
413322,
},
["Destruir resguardo de Naxxramas"] = {
413328,
},
["[DNT] Stun Aura"] = {
413333,
},
["Llama vinculaheridas"] = {
413334,
},
["Meteorito de llama de las Sombras"] = {
413339,
413340,
413341,
413343,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Marca de sanación"] = {
413347,
},
["Calidez aliviadora"] = {
413348,
},
["Eyección de lava"] = {
413351,
413360,
413364,
413365,
413367,
413379,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
["[DNT] Say to Player"] = {
413359,
},
["Angustia terminal"] = {
413363,
},
["Raszageth Player Tracker"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["¡Saludos!"] = {
413371,
417120,
},
["Llorar tras la señal"] = {
413372,
417122,
},
["¡Más rugidos!"] = {
413373,
417126,
},
["¡A ver cómo te ríes!"] = {
413374,
417127,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Sobrecargar campo derribador"] = {
413385,
413386,
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Vista verdadera"] = {
413394,
},
["Teletransporte temporal a Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Jinetes de draco de Azeroth"] = {
413409,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Glifo de los Shath'yar"] = {
413413,
416125,
416137,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Corazón de trueno"] = {
413419,
},
["Pulso atronador"] = {
413423,
},
["Potenciar comisión"] = {
413424,
},
["Himno ondulante"] = {
413426,
},
["Haz temporal"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Anillo infinito"] = {
413436,
},
["Lanzar tercera especialización de evocador"] = {
413441,
413484,
},
["Expulsión soñolienta"] = {
413442,
426851,
},
["Resguardo vital"] = {
413443,
423459,
425794,
428983,
428984,
},
["Arenas cambiadas por el tiempo"] = {
413444,
},
["Invocar arácnido mortal"] = {
413450,
413531,
},
["Detección de Faucedraco"] = {
413452,
},
["Retraso de Borde de la tormenta"] = {
413455,
},
["Ola maldita"] = {
413458,
413464,
},
["Teletransporte temporal a Dun Algaz"] = {
413459,
},
["Valunei protegida"] = {
413461,
},
["Desenergizar"] = {
413467,
},
["Acumulaciones"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Acoplamiento de vida"] = {
413481,
413577,
420892,
420898,
420915,
420920,
423360,
423361,
423362,
423370,
423455,
423456,
425120,
425214,
},
["Aliento de corrosión"] = {
413483,
},
["Llama de ataque"] = {
413485,
},
["Atadura onírica"] = {
413486,
413534,
413539,
413540,
413572,
422074,
422076,
422097,
422143,
422147,
422167,
423854,
},
["Sombrero glacial"] = {
413490,
},
["Cubrehombros glaciales"] = {
413491,
},
["Atadura glacial"] = {
413492,
},
["Leotardos glaciales"] = {
413494,
},
["Calzado glacial"] = {
413495,
},
["Yelmo polar"] = {
413496,
},
["Bufas polares"] = {
413497,
},
["Cinturón polar"] = {
413498,
},
["Leotardos polares"] = {
413499,
},
["Calientasuelas polares"] = {
413500,
},
["Corona de escamas heladas"] = {
413501,
},
["Hombreras de escamas heladas"] = {
413502,
},
["Ajustador de escamas heladas"] = {
413503,
},
["Leotardos de escamas heladas"] = {
413504,
},
["Apisonadoras de escamas heladas"] = {
413505,
},
["Almófar Deliriohelado"] = {
413506,
},
["Manto Deliriohelado"] = {
413507,
},
["Guardarrenes Deliriohelado"] = {
413508,
},
["Leotardos Deliriohelado"] = {
413509,
},
["Chapines Deliriohelado"] = {
413510,
},
["Espada de guerra de Castel Darrow"] = {
413511,
},
["Daga de Darrow"] = {
413512,
},
["Protector de Villa Darrow"] = {
413513,
},
["Arrullo de Mirah"] = {
413514,
},
["Esquirla cambiante"] = {
413515,
},
["Yelmo de poder persistente"] = {
413516,
},
["Tocado de furia del cielo"] = {
413517,
},
["Fuerza de Menethil"] = {
413518,
},
["Arúspice de almas"] = {
413519,
},
["Rasguño de medianoche"] = {
413520,
},
["Colmillo de tejedor"] = {
413521,
},
["Sollozo de viuda"] = {
413522,
},
["Filo sombrío"] = {
413523,
},
["Edicto del cruzado redimido"] = {
413524,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Desenredar madeja temporal"] = {
413529,
413532,
413536,
},
["Granada de chatarra sobrecargada"] = {
413530,
},
["[DNT] Check Unstable Essence Casts"] = {
413541,
},
["[DNT] Timeport to Naxxramas"] = {
413549,
},
["[DNT]  Check Unstable Essence Casts"] = {
413551,
},
["Berrinche de la tempestad"] = {
413552,
413592,
},
["Lanzar granada de chatarra sobrecargada"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Atraer objetivo"] = {
413556,
},
["Madre Esthra colgante"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Create Note [DNT]"] = {
413571,
},
["[DNT] Throw Potato At Rift"] = {
413574,
419786,
},
["[DNT] Throw Potato Select Target"] = {
413575,
},
["Quest Giver [DNT]"] = {
413576,
},
["[DNT] Threatening Roar"] = {
413578,
},
["Araña colgante grande"] = {
413581,
},
["Arrebato cromático"] = {
413585,
413767,
413768,
413769,
413776,
413777,
413781,
},
["Matriz Verdeante"] = {
413587,
418423,
420554,
420563,
423316,
423318,
424842,
425292,
425295,
425296,
426759,
426760,
426761,
427127,
},
["Eyección nociva"] = {
413588,
413590,
},
["Estudiando la piedra de juramento"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Más agua"] = {
413601,
413707,
},
["Detener el agua"] = {
413602,
},
["Conexión de esencia"] = {
413608,
413610,
415184,
},
["Maldición intemporal"] = {
413618,
413619,
413620,
413621,
},
["Devolver páginas"] = {
413625,
},
["Pavethal"] = {
413645,
413646,
},
["[DNT] Extra Action Blocker Aura"] = {
413647,
},
["[DNT] Hot Potato Time Rift Aura"] = {
413649,
},
["[DNT] Time Rift Ping"] = {
413650,
},
["[DNT] Time Rift Impact"] = {
413653,
},
["Efecto de pantalla de falla temporal"] = {
413656,
},
["Cromiestasis"] = {
413657,
414262,
417460,
},
["Time Rift Spawn FX"] = {
413661,
417614,
417615,
},
["Time Rift Spawn FX (Large)"] = {
413662,
},
["Time Rift Spawn FX (Extra Large)"] = {
413663,
},
["Time Rift Spawn FX (Huge)"] = {
413665,
},
["Crear gancho"] = {
413666,
},
["¡Tic-tac!"] = {
413667,
},
["Guardar gancho"] = {
413668,
},
["Augmentation Evoker NPC Booster"] = {
413669,
},
["[DNT] Capacitor Charge"] = {
413675,
},
["[DNT] Control Panel Stacks Up"] = {
413678,
},
["[DNT] Capacitor Ping On"] = {
413680,
},
["[DNT] Capacitor Ping Off"] = {
413681,
},
["Capacitador de apaleamiento"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["¡Atrapado en el tiempo!"] = {
413699,
413705,
413706,
417136,
},
["Q05 - Abandonar hechizo"] = {
413700,
},
["¡Tirar!"] = {
413702,
},
["Tirar juguetes"] = {
413703,
413704,
414056,
},
["Widget Icons - Fire [DNT]"] = {
413708,
},
["[DNT]  Summon Rotpaw"] = {
413709,
},
["Fragmento paracausal de Seschenal"] = {
413710,
413711,
414838,
418896,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
},
["Descomposición vinculante"] = {
413717,
418550,
},
["[DNT] Shades of Scarlet Guardian"] = {
413718,
},
["[DNT] Shades  of Scarlet Guardian"] = {
413719,
},
["[DNT] Kill Credit: Speak to Fearful Crusader"] = {
413721,
},
["[DNT] Gear Distributed"] = {
413723,
},
["Distribuir equipo"] = {
413724,
},
["[DNT] Kill Credit: Crusader Fades Away"] = {
413725,
},
["[DNT] Kill Credit: Speak to Dathrohan"] = {
413726,
},
["[DNT] Kill Credit: Dathrohan Fades Away"] = {
413727,
},
["[DNT] Travard goes to HQ"] = {
413728,
},
["[DNT] Kill Credit: Speak to Suzannah"] = {
413729,
},
["[DNT] Kill Credit: Suzannah Fades Away"] = {
413730,
},
["Inducción presenciada"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Soltar llave inglesa"] = {
413734,
},
["Confluencia de línea temporal"] = {
413737,
413809,
413810,
416888,
417482,
419379,
419380,
419383,
421080,
},
["Persuasora nerubiana"] = {
413738,
},
["Filo de poderío profano"] = {
413739,
},
["Hacha de hueso partido"] = {
413740,
},
["El eructaplagas"] = {
413741,
},
["Brazales de venganza"] = {
413742,
},
["Gema de los nerubianos"] = {
413743,
},
["El sueño final"] = {
413744,
},
["Caja torácica de ensamblaje con placas"] = {
413745,
},
["Hoja del serafín caído"] = {
413746,
},
["Ataduras del alma recolectada"] = {
413747,
},
["Corazón gélido atrapado"] = {
413748,
},
["La cara de la fatalidad"] = {
413749,
},
["Mirada helada de vermis de escarcha"] = {
413751,
},
["Mirada gélida de vermis de escarcha"] = {
413752,
},
["Ocaso de la perdición"] = {
413753,
},
["Vestido necrótico"] = {
413754,
},
["Guanteletes del Inflexible"] = {
413755,
},
["Botines de desplazamiento"] = {
413756,
},
["Apuesta con la muerte"] = {
413757,
},
["Cinturón del Mentor"] = {
413758,
},
["Brazo de servo recolocado"] = {
413759,
},
["Suelas perdidas de Lucien"] = {
413761,
},
["[DNT] Controller Aura"] = {
413762,
},
["Modificador de amenaza de tanque"] = {
413765,
},
["Reunirse con Cromi"] = {
413770,
},
["Crear portal: Templo del Orden"] = {
413773,
},
["Crear portal: Reposo de Galakrond"] = {
413774,
},
["Crear portal: Imperio Negro"] = {
413775,
},
["Embozo de magia prohibida"] = {
413788,
},
["[DNT] Kill Credit: Talthis and Valunei Through Portal"] = {
413789,
},
["[DNT] Charged Aura"] = {
413790,
},
["[DNT] Pylon Explosion Ping"] = {
413791,
},
["[DNT] Kill Credit: Thomas Turn-In Ready"] = {
413794,
},
["[DNT] RTC - MRC"] = {
413795,
},
["[DNT] Kill Credit: Hadwin and Nolaki Through Portal"] = {
413796,
},
["[DNT] Kill Credit: Travard Through Portal"] = {
413799,
},
["[DNT] Terrified Shade Conversation 01"] = {
413801,
},
["[DNT] Terrified Shade Conversation 02"] = {
413802,
},
["Burbuja de sanación"] = {
413804,
},
["Forma de tiburón temible"] = {
413805,
},
["Dentellada temible"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
},
["[DNT] Terrified Shade Conversation 03"] = {
413820,
},
["[DNT] Mad Shade Conversation 01"] = {
413821,
},
["[DNT] Berserk Energy"] = {
413822,
},
["[DNT] Antlered Skull"] = {
413823,
},
["Grano apestado"] = {
413824,
},
["Pterrordáctilo escarlata"] = {
413825,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Grifo del puerto"] = {
413827,
},
["Recoger grano"] = {
413828,
},
["Colisión reptante"] = {
413829,
417532,
},
["AI Cast AoE"] = {
413834,
413896,
413900,
428461,
428785,
428793,
430475,
445785,
1233799,
1233818,
1233820,
1233878,
1253645,
1258596,
1258854,
1258863,
1266559,
1266988,
1286838,
1308373,
1308374,
1308397,
1321603,
1326068,
},
["Transformación llameante"] = {
413840,
417840,
420056,
427135,
},
["Carrying Papers [DNT]"] = {
413842,
},
["Cancel Conversations [DNT]"] = {
413844,
1249955,
1282925,
1282927,
1282929,
1282938,
},
["Fire Conversation 01 [DNT]"] = {
413845,
},
["[DNT] Zul - Area Trigger"] = {
413846,
},
["Time Signature - Start Coffee Conversation [DNT]"] = {
413847,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Vertido de aceite"] = {
413853,
467844,
1215673,
1215674,
1216332,
1216333,
1216441,
1218516,
},
["Ubicación bajo amenaza"] = {
413855,
415441,
415471,
415487,
415538,
},
["Time Signature - Start Five-Eon Energy Conversation [DNT]"] = {
413856,
},
["Time Signature - Start Eonized Latte Conversation [DNT]"] = {
413857,
},
["[DNT] Start Escape"] = {
413858,
},
["Mocriestado"] = {
413859,
},
["Frotar charco de aceite"] = {
413862,
},
["Time Displaced Titanic Device 001 [DNT]"] = {
413863,
},
["Time Displaced Titanic Device 002 [DNT]"] = {
413864,
},
["Time Displaced Titanic Device 003 [DNT]"] = {
413865,
},
["[DNT] Oil Puddle - Control Aura"] = {
413866,
},
["[DNT] Summon Oil Creature"] = {
413867,
},
["[DNT] Oman Teleport Wrapper"] = {
413868,
},
["Revelar pergamino antiguo"] = {
413869,
413906,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["Lluvia tóxica"] = {
413875,
413885,
413887,
413888,
413947,
1300709,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
["Identificar casco"] = {
413876,
},
["Identificar sobrehombros"] = {
413877,
},
["Identificar pechera"] = {
413878,
},
["Identificar brazales"] = {
413879,
},
["Identificar guanteletes"] = {
413880,
},
["Identificar cinturón"] = {
413881,
},
["Identificar leotardos"] = {
413882,
},
["Identificar botas"] = {
413883,
},
["Muro ígneo"] = {
413891,
413892,
413893,
413894,
},
["Líder del grupo"] = {
413899,
},
["Activación de baliza"] = {
413901,
},
["Manto glacial peculiar"] = {
413903,
},
["Robot cosechador animado"] = {
413907,
},
["Cabezazo valeroso"] = {
413909,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["Diablillo fiestero"] = {
413912,
413913,
},
["Ímpetu ardiente de Madame Sombra"] = {
413914,
},
["Teleport to Current Target [DNT]"] = {
413915,
},
["[DND] Camera Flash"] = {
413916,
},
["Conversation Aura: Talk/Point/Question/Yes/No/ [DNT]"] = {
413917,
},
["Otorgar a Denuedo"] = {
413918,
},
["Extraer esencia perdida en el tiempo"] = {
413920,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Denuedo"] = {
413922,
432919,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["[DNT] Kick Bot"] = {
413933,
},
["Tromba triturapiedras"] = {
413943,
},
["Minor Find - Excavation Area Trigger [DNT]"] = {
413945,
},
["[DNT] Jaina Wand"] = {
413946,
},
["[DNT] Clue Spot - Spawn Spell"] = {
413948,
415550,
415890,
416295,
416359,
416632,
418368,
418701,
421549,
},
["[DNT] Boss Emote at Self"] = {
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Mecánicamente activo"] = {
413951,
},
["Aburrimiento mortal"] = {
413958,
},
["Toquecito delicado"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["[DNT] Subjugator Subjugate Demon Push"] = {
413971,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["Soul Despawn Visual"] = {
413980,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Transacciones mutuamente beneficiosas"] = {
413989,
},
["Tirar azotador completado"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["Planta arrancada"] = {
414005,
416826,
430465,
430466,
454771,
},
["[DNT] Kill Credit: Valunei & Iriska Black Empire Conversation"] = {
414006,
},
["[DNT] Magnifying Glass Visual"] = {
414008,
},
["Obtener pista jugosa"] = {
414021,
414023,
414027,
414034,
415600,
415601,
415602,
415607,
415912,
415913,
415915,
415916,
416312,
416313,
416314,
416315,
416475,
416477,
416478,
416480,
416668,
416669,
416671,
416672,
418393,
418394,
418395,
418396,
418706,
418707,
418708,
418709,
421553,
421555,
421589,
421590,
},
["Café de luto"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Tiempo errante"] = {
414031,
414032,
414033,
421012,
},
["Despertar de la tierra"] = {
414035,
},
["Lanzar a Wrathion"] = {
414043,
414054,
},
["Agarrando al Wrathion vástago"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Investigando pista"] = {
414051,
414733,
414735,
415788,
415981,
416305,
416348,
416622,
418362,
418712,
418713,
418714,
430539,
430541,
430903,
430904,
430925,
430926,
430937,
430938,
430945,
430946,
1284819,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["[DNT] Kill Credit: Iriska Illusion Dispelled"] = {
414063,
},
["Amanecer glorioso"] = {
414065,
461246,
},
["Desaparición propia"] = {
414068,
},
["Ausencia temporal"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Convicción de la Luz"] = {
414073,
},
["Destello agostador"] = {
414078,
414189,
},
["Desecrate Cloth Item (DNT)"] = {
414089,
},
["Desecrate Leather Item (DNT)"] = {
414092,
},
["Desecrate Mail Item (DNT)"] = {
414093,
},
["Desecrate Plate Item (DNT)"] = {
414094,
},
["Profanar con tela maldita"] = {
414097,
},
["Profanar con cuero languidecido"] = {
414098,
},
["Profanar con escamas plagadas"] = {
414099,
},
["Profanar con metal no-muerto"] = {
414100,
},
["Túmulo fúngico"] = {
414101,
},
["Masa fúngica"] = {
414102,
},
["Casco de pensar trucado"] = {
414103,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Purificar casco"] = {
414105,
},
["Purificar hombros"] = {
414106,
},
["Purificar pechera"] = {
414107,
},
["Purificar brazales"] = {
414108,
},
["Purificar guanteletes"] = {
414109,
},
["Purificar cinturón"] = {
414110,
},
["Purificar leotardos"] = {
414111,
},
["Purificar botas"] = {
414112,
},
["Sentencia intachable"] = {
414113,
},
["Checkpoint 1 [DNT]"] = {
414115,
},
["Checkpoint 2 [DNT]"] = {
414116,
},
["Checkpoint 3 [DNT]"] = {
414117,
},
["Checkpoint 4 [DNT]"] = {
414118,
},
["Summon Clue Morsels [DNT]"] = {
414126,
415774,
415973,
416308,
416347,
416626,
418366,
418693,
421560,
},
["Luz desbordante"] = {
414127,
414133,
461244,
461499,
},
["Obtener bocados de pista"] = {
414128,
414129,
414130,
414331,
415775,
415776,
415777,
415972,
415974,
415976,
416301,
416302,
416303,
416343,
416345,
416346,
416623,
416624,
416625,
418363,
418364,
418365,
418690,
418691,
418692,
421561,
421563,
421564,
},
["Baile del viento"] = {
414132,
432180,
432181,
},
["Liberación de Adamanthia"] = {
414134,
414137,
},
["Misil de tierra excavador"] = {
414135,
},
["Resplandor reluciente"] = {
414139,
461245,
1241805,
1241866,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Arrebato de tormenta"] = {
414145,
417048,
417335,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Alliance (NJS)"] = {
414146,
},
["[DNT] Flamethrower Turret Control Aura"] = {
414147,
},
["Raíz de parasidioso"] = {
414148,
},
["[DNT] Lava Beam Main Aura Caster - Direction+"] = {
414149,
},
["[DNT] Flame Jet Periodic Aura"] = {
414150,
},
["[DNT] Rotate+"] = {
414151,
},
["[DNT] Flame Jet Area Trigger"] = {
414153,
},
["Time Rift Death FX"] = {
414156,
},
["Lanzar al Wrathion vástago"] = {
414157,
},
["[DNT] Flame Jet Area Trigger - Rotated 90"] = {
414159,
},
["[DNT] Flame Jet Periodic Aura - Rotated 90"] = {
414160,
},
["[DNT] Flamethrower Explosion"] = {
414163,
},
["[DNT] Rotate-"] = {
414165,
},
["[DNT] Lava Beam Main Aura Caster - Direction-"] = {
414166,
},
["Cólera de Encarnación"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Desintegración cataclísmica"] = {
414177,
414182,
414183,
414184,
414205,
414241,
414243,
414285,
414482,
414483,
414652,
},
["Transcendencia de la línea temporal"] = {
414178,
414293,
417384,
417385,
},
["Pico Onírico creciente"] = {
414194,
418560,
421783,
422114,
},
["Soltar batería cargada"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Luz solar creciente"] = {
414204,
461250,
1277651,
},
["Recolector protector"] = {
414210,
},
["Corazón de la montaña"] = {
414212,
414223,
},
["[DNT] Destroy Creature"] = {
414215,
},
["Confluencia de líneas temporales"] = {
414216,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Apretadores sombrarraizados"] = {
414219,
},
["Destroy Whistle [DNT]"] = {
414220,
},
["Spawn Mechanized Item [DNT]"] = {
414221,
414222,
},
["[DNT] Explode - Transform"] = {
414224,
},
["[DNT] Summon Bolts"] = {
414225,
},
["[DNT]Cancel Black Whelp Intro Conversation"] = {
414227,
},
["Ebyssian Dummy Nuke"] = {
414229,
},
["Teletransporte al Ojo de Ysera"] = {
414231,
414233,
414236,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["Sueños cinéreos"] = {
414235,
414239,
414244,
414248,
},
["[DNT] Q03 - Small Clue Line Ping"] = {
414237,
},
["[DNT] Q03 - Clue Line Ping"] = {
414240,
},
["Blizzard [DNT]"] = {
414247,
},
["Apretadores de Raíz Oscura"] = {
414250,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Datos cíclicos - Tiempo de aparición de criatura enferma"] = {
414258,
},
["Teletransporte temporal a Tanaris"] = {
414260,
},
["Teletransporte temporal desde Tanaris"] = {
414261,
},
["Eliminar Cromiestasis"] = {
414263,
},
["Vivesueños de ceniza"] = {
414264,
},
["[DNT] Periodic Fire the Missiles"] = {
414265,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Horde (NJS)"] = {
414270,
},
["[PH] Calibrate Thinking Hat"] = {
414272,
415588,
},
["Mano de divinidad"] = {
414273,
1242008,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Guía de la llama"] = {
414279,
414282,
414284,
414286,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["10.0.7 Intro / 10.1.0 Intro Quest Launch"] = {
414287,
},
["[DNT] Grasp Family Clones"] = {
414295,
},
["Rock Transformation [DNT]"] = {
414296,
},
["Volver atrás"] = {
414303,
414304,
414305,
},
["Cosechador de Remy invocado - Abandonar vehículo"] = {
414313,
},
["Palanca de anulación de bomba de emergencia"] = {
414314,
},
["Lobo de guerra blanco"] = {
414316,
},
["Asador de bichos"] = {
414317,
414318,
},
["Ídolo en cabeza"] = {
414320,
},
["Dirección del ídolo"] = {
414322,
},
["Grifo negro voraz"] = {
414323,
},
["Albatros de garfas doradas"] = {
414324,
418938,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Dragón de tormenta vil"] = {
414326,
418941,
},
["Can de azufre"] = {
414327,
},
["Gigante perfeccionado"] = {
414328,
418890,
},
["Vencedor vinculado a la Plaga"] = {
414334,
},
["Salto de Remy"] = {
414335,
414344,
},
["Cuchillas empapadas"] = {
414336,
414339,
414340,
414342,
},
["Ídolo de Ohn'ahra"] = {
414338,
459700,
},
["Soltar palanca de anulación de bomba de emergencia"] = {
414341,
},
["Interactuar (montar en mochila cohete a la cubierta de El Abrasacielos)"] = {
414345,
},
["Interactuar (montar en mochila cohete a la cubierta del barco de la Horda)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Aterrizaje de Salto de Remy"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Postura de cuchillo espada"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Levantando elemental"] = {
414359,
},
["ShowOff(Shadow)>Applaud [DNT]"] = {
414360,
},
["Conversation Aura: Talk/Question/Exclaim/ShowOff(Shadow) [DNT]"] = {
414361,
},
["[DNT] Lightning Orb Attack"] = {
414362,
},
["[DNT] Lightning Orb Aura"] = {
414364,
},
["[DNT] Summon Raygun"] = {
414366,
},
["Tormento creciente"] = {
414367,
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Suelo perforado"] = {
414375,
414376,
},
["Rusziona"] = {
414377,
},
["Piedra de vuelo de tormenta resonante"] = {
414380,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Grifo corrupto"] = {
414386,
},
["Control remoto"] = {
414394,
459652,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
},
["Cosmetic Aura: Book Creature [DNT] - Fade Out"] = {
414402,
414404,
},
["[DNT] Dowsing - Dragonskull Cave"] = {
414405,
},
["Oleada refrescante"] = {
414409,
414410,
},
["[DNT] Slow Up Jump Test"] = {
414413,
414418,
414432,
414441,
424672,
424676,
424681,
425185,
},
["Interact with Jetpack [DNT]"] = {
414414,
},
["Calabacín prensil"] = {
414415,
414417,
},
["Cerbatana pompero"] = {
414419,
414636,
424612,
424636,
},
["[DNT] Slow Up Jump Test - fall to ground"] = {
414421,
424677,
425186,
},
["Off the Page Despawn Visual"] = {
414423,
414517,
},
["Lanza virulenta"] = {
414425,
414426,
414427,
414572,
414888,
424663,
424664,
425414,
426155,
426185,
426202,
426263,
427230,
427269,
},
["Belastrasza"] = {
414428,
},
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Rectitud reluciente"] = {
414443,
414444,
414445,
414448,
414450,
},
["[DNT] Summon Hostile Elemental"] = {
414453,
415415,
417203,
419317,
427703,
},
["Branquias dentadas"] = {
414466,
},
["Bomba de tinta verde"] = {
414468,
},
["Superficie de distribución del bofetón"] = {
414473,
},
["Contrabando de la Llama Hendida"] = {
414474,
},
["Modo de visualización de fuegodañino"] = {
414475,
},
["[DNT] Firehurts Display Mode - Summon"] = {
414484,
},
["Killed HvA Varian [DNT]"] = {
414487,
},
["[DNT] Soulstone Cosmetic"] = {
414490,
414495,
},
["Fuegos artificiales de fuegodañino"] = {
414491,
},
["Explosión de fuegodañino"] = {
414492,
},
["Presencia perturbadora"] = {
414501,
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Marca de Fyr'alath"] = {
414532,
417443,
417457,
417630,
422805,
},
["Bumazulín"] = {
414533,
},
["Tromba partepiedras"] = {
414535,
414580,
414581,
414582,
414583,
414604,
414605,
414625,
414656,
416717,
416718,
416720,
},
["Rugido de dolor"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Metronógrafo de Melly"] = {
414551,
},
["Partepiedras"] = {
414552,
},
["Invocaciones llameantes"] = {
414558,
414561,
},
["Adamanthia - Secuelas"] = {
414563,
416033,
},
["Tela maldita"] = {
414564,
},
["Cuero languidecido"] = {
414565,
},
["Escamas plagadas"] = {
414566,
},
["Metal no-muerto"] = {
414567,
},
["Limpieza de Adamanthia"] = {
414568,
},
["Artifact Transformation [DNT]"] = {
414571,
415390,
417155,
417977,
419255,
427414,
427497,
428183,
428441,
},
["Escudo ciclón"] = {
414573,
},
["Hiedra venenosa"] = {
414579,
},
["Rastro de flores"] = {
414584,
414587,
414588,
424618,
},
["Bola de lava"] = {
414586,
},
["Golpes cargados de relámpago"] = {
414589,
414591,
},
["Pateacubos"] = {
414590,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Soplo de veneno"] = {
414595,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Llamas fundealas"] = {
414603,
414606,
414608,
},
["Índice de tiempo de reutilización"] = {
414611,
},
["Bandera de batalla"] = {
414612,
},
["Aprender a Iggy"] = {
414631,
},
["Smoke [DNT]"] = {
414632,
1292091,
1303985,
},
["Totalmente cubierto de tierra"] = {
414633,
415022,
},
["Bastante cubierto de tierra"] = {
414637,
415101,
},
["Catcher 1 [DNT]"] = {
414638,
414639,
447436,
1255576,
1255578,
},
["Generic Ride Aura Seat 1 - 1000 yard range"] = {
414640,
},
["Apenas cubierto de tierra"] = {
414641,
415103,
},
["Generic Ride Aura Seat 2 - 1000 yard range"] = {
414643,
},
["Generic Ride Aura Seat 3 - 1000 yard range"] = {
414645,
},
["Generic Ride Aura Seat 4 - 1000 yard range"] = {
414646,
},
["Empowering [DNT]"] = {
414648,
414649,
},
["Frío polar"] = {
414658,
414659,
},
["Barrera en masa"] = {
414660,
},
["Machaque piscícola"] = {
414665,
},
["Suministros encontrados"] = {
414667,
414682,
},
["Poción de maná de Arathor"] = {
414668,
},
["Equipándose con un campeón de veraplata"] = {
414669,
414670,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Invocar calabacín gigante"] = {
414674,
414676,
429477,
429478,
},
["Score Area Trigger"] = {
414675,
},
["[DNT] Area Trigger Enter Spell - Summon Clone"] = {
414681,
},
["Atar calabacín gigante"] = {
414685,
},
["[DNT] Player Clone"] = {
414688,
1261929,
1261930,
},
["[DNT] Player Clone - Reverse Cast"] = {
414690,
},
["[DNT] Frozen Time Rift Spawn - No Missile"] = {
414699,
},
["Medidor de engranajes y tornillos"] = {
414701,
},
["Foco bendito"] = {
414708,
},
["Killed Black Empire Boss [DNT]"] = {
414709,
},
["[DNT] Clone Summoned"] = {
414710,
},
["[DNT] Ping Lysander and Arko'narin in Stormwind"] = {
414712,
},
["Céfiros del Pico Onírico"] = {
414731,
},
["Plataforma de salto champiñón"] = {
414744,
414745,
414746,
414781,
414797,
414997,
416776,
1269267,
1282870,
1282872,
},
["[DNT] 20% Ping"] = {
414749,
},
["[DNT] 40% Ping"] = {
414750,
},
["[DNT] 60% Ping"] = {
414752,
},
["[DNT] 80% Ping"] = {
414753,
},
["Embate de escoria"] = {
414758,
414761,
414765,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Muy cubierto de tierra"] = {
414767,
415088,
},
["Llamar infernales"] = {
414768,
},
["Tormento virulento"] = {
414770,
},
["Tormento desgarrador"] = {
414777,
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Escoriamita fundida"] = {
414793,
414794,
414795,
},
["Channel [DNT]"] = {
414798,
472042,
},
["Elemental Energize Ping - Minor Finds [DNT]"] = {
414804,
},
["Elemental De-Energize Ping - Minor Finds [DNT]"] = {
414805,
},
["[DNT] Channel to Minor Find"] = {
414807,
},
["Aliento de calabaza"] = {
414817,
414820,
414839,
414841,
414842,
414843,
414844,
414851,
},
["Regalo del pimpollo de vida"] = {
414819,
418783,
},
["[DNT] Summon Collider"] = {
414821,
414822,
416764,
},
["Transform: Visage -> Dragon (Vyranoth) [DNT]"] = {
414833,
414835,
419533,
419534,
},
["[DNT] Quest Launch"] = {
414840,
},
["Transform: Visage -> Dragon (Fyrakk) [DNT]"] = {
414845,
414846,
},
["[DNT] Suffusion Camp Complete"] = {
414847,
},
["Aura de antorcha"] = {
414848,
424115,
},
["Moneda final"] = {
414849,
416275,
},
["Ocultar nombre"] = {
414853,
},
["Fragmento paracausal de Sulfuras"] = {
414856,
414857,
414858,
418894,
},
["Area Trigger"] = {
414860,
422349,
},
["Invocar a Boffins"] = {
414861,
},
["Salto de champiñón"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Choque de Sulfuras"] = {
414865,
},
["Explosión de Sulfuras"] = {
414866,
},
["Torch Aura (beam)"] = {
414868,
},
["Azotador oculto"] = {
414871,
},
["Fragmento paracausal de Val'Anyr"] = {
414872,
418892,
},
["Bendición de los reyes eternos"] = {
414873,
},
["Toque de fragmento de Val'anyr"] = {
414875,
414912,
},
["Torch Aura (Energized)"] = {
414876,
},
["Evoker Augmentation 10.1 Class Set 2pc"] = {
414877,
},
["Evoker Augmentation 10.1 Class Set 4pc"] = {
414878,
},
["Darkmoon Faire Teleport - Phineas [DNT]"] = {
414879,
},
["Selector"] = {
414880,
},
["Mirada ardiente de Fyrakk"] = {
414885,
},
["[DNT] Ruska Ping - Artifact Found"] = {
414886,
},
["[DNT] Ruska Ping - Monster Found"] = {
414889,
},
["[DNT] Ruska Ping - Rock Found"] = {
414890,
},
["BIG Bunny Visual [DNT]"] = {
414894,
},
["[DNT] Ruska Ping - Unique Find Unearthed"] = {
414897,
},
["Player Detection Pulse"] = {
414911,
},
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Fragmento paracausal de Martillo Maldito"] = {
414928,
418898,
},
["Q03 - Abandonar"] = {
414930,
},
["Conversación - Misión de Ferronus 01"] = {
414931,
},
["Princesa Vorquistrasza"] = {
414934,
416679,
},
["Golpe de fatalidad"] = {
414935,
},
["Golpes de guerra"] = {
414936,
414951,
},
["Hijo de la llama"] = {
414937,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Adorno ilusorio: Sueños"] = {
414946,
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["Golpe regio"] = {
414955,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["Espinas de llamas"] = {
414959,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
},
["Zhusadormu"] = {
414962,
},
["[DNT] Hologram Rotation"] = {
414963,
},
["[DNT] Ping Hologram Projector"] = {
414964,
},
["Cuidado de champiñones"] = {
414965,
414987,
415298,
415366,
},
["Fragmento paracausal de Azzinoth"] = {
414968,
418899,
},
["Sueño primaveral"] = {
414969,
},
["Onda desplazada en el tiempo"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Zalethgos"] = {
414973,
},
["Raíces agostadoras"] = {
414974,
417660,
417662,
417663,
418654,
422614,
},
["Ira de Azzinoth"] = {
414976,
},
["Fuegos de Azzinoth"] = {
414977,
417468,
},
["Onda invisible desplazada en el tiempo"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Blasón de ensueño de vástago encantado"] = {
414985,
},
["Enjambrista real"] = {
414986,
},
["Blasón de ensueño de vermis encantado"] = {
414988,
},
["Blasón de ensueño de Aspecto encantado"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Orbe torrencial"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Fragmento paracausal de la Agonía de Escarcha"] = {
415006,
418897,
},
["Marcha de vides"] = {
415009,
415011,
415047,
},
["Postura de espada"] = {
415020,
},
["[DNT]Aurantia Summon Zone Aura Version"] = {
415026,
},
["[DNT]Aurantia Maintain Guardian Zone Aura Version"] = {
415027,
},
["[DNT]Ping Aurantia for Guardian"] = {
415030,
},
["Major Find Excavation Area Trigger [DNT]"] = {
415031,
416223,
417370,
},
["Forma de exánime"] = {
415033,
415133,
415170,
},
["Descanso helado"] = {
415035,
},
["Teme por tu vida"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Toque de exánime"] = {
415052,
},
["Elemental Energize Ping [DNT}"] = {
415053,
},
["Kill Credit Timer [DNT]"] = {
415056,
415418,
417196,
417236,
417247,
420970,
427574,
430663,
472257,
},
["[DNT]Incense Brew Accept Aura"] = {
415060,
},
["[DNT]Cancel Incense Brew Aura"] = {
415061,
},
["[DNT]Cancel Incense Herbs Aura"] = {
415064,
},
["[DNT]Cancel Incense Crystals Aura"] = {
415065,
},
["[DNT]Cancel All Incense Auras"] = {
415067,
},
["[DNT]Incense Slime Mix In Kill Credit"] = {
415074,
},
["¡Excavación comenzada!"] = {
415075,
},
["Postura de hacha"] = {
415090,
},
["Postura de cuchillo"] = {
415094,
},
["Reanudar el tiempo"] = {
415095,
417816,
418758,
},
["Ligeramente cubierto de tierra"] = {
415102,
},
["Riverbed - Despawn De-Energize Objects [DNT]"] = {
415107,
},
["[DNT] Back En-masse"] = {
415110,
},
["[DNT] Valunei Hammer of Wrath Event"] = {
415111,
},
["[DNT] Generic - Void Beam Channel"] = {
415115,
},
["Eyección maligna"] = {
415117,
415189,
},
["Muerte encarnada"] = {
415130,
415245,
},
["Burbujeante"] = {
415131,
424674,
},
["Escarcha del exánime"] = {
415132,
},
["Recolectando escarcha"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Calmando a un potro vorquin"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Caos de lechúcico lunar"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Capturando una escurriposa"] = {
415149,
},
["Atrapando a un cornisapo bebé"] = {
415152,
},
["Gafas de sol doradas periódicas"] = {
415163,
},
["Portal a Exoramas"] = {
415164,
},
["Estabilizando resguardos"] = {
415166,
},
["\"Tomando prestado\" el libro"] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["General de la Plaga"] = {
415172,
415195,
},
["Metronógrafo de Melly++"] = {
415175,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Ordenar a no-muerto"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Salto de lechúcico lunar"] = {
415185,
415186,
},
["Tsunami primigenio"] = {
415187,
},
["Puestaluna"] = {
415188,
415190,
},
["Invocar ola"] = {
415191,
},
["Cansancio lunar"] = {
415192,
},
["Hojas purulentas"] = {
415193,
415196,
415197,
415199,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["Orden directa - \"Ponle fin\""] = {
415200,
},
["Quitar hierbajo"] = {
415201,
1277321,
},
["Tirar hierbajo completado"] = {
415202,
},
["[DNT] Send Event: To Wisp"] = {
415203,
},
["[DNT] Tracking Quest"] = {
415206,
436735,
436766,
436768,
436777,
436778,
438930,
466959,
1232626,
},
["Hilos de tejido perpetuo"] = {
415207,
418220,
418491,
420889,
},
["Hilos de la vida"] = {
415208,
415209,
418490,
420890,
423094,
423357,
425745,
425746,
425753,
425772,
425773,
425778,
425780,
425781,
426244,
427136,
427137,
427138,
427139,
427140,
427141,
427186,
427741,
427870,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["Cadáver tocado por la vileza purificado"] = {
415212,
},
["Ritual de embrujamiento"] = {
415213,
},
["Florcorazón del Pico Onírico"] = {
415216,
415224,
415225,
415239,
},
["Conjunto de clase de evocador Aumento 10.0 (4 piezas)"] = {
415221,
},
["Conjunto de clase de evocador Aumento 10.0 (2 piezas)"] = {
415222,
},
["Vórtice de vientos"] = {
415226,
415227,
415228,
415229,
},
["Bala de cañón de residuos"] = {
415234,
415235,
},
["Contraola"] = {
415238,
},
["Marcar portal"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Escudo de llama perpetua"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Carcajada insidiosa"] = {
415262,
415272,
418131,
418132,
418135,
422280,
},
["Flamethrower Visual"] = {
415271,
},
["Sniper Rifle Visual"] = {
415273,
},
["Hibernación del Pico Onírico"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Fragmento paracausal de Aletatrueno, hoja húmeda del Buscamareas"] = {
415284,
415410,
418893,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["Bomb Visual"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["Esparcir igneosemillas"] = {
415294,
415296,
415302,
},
["Cabeza en llamas"] = {
415295,
415300,
415301,
415313,
415314,
415316,
415318,
415329,
415330,
416342,
423621,
423623,
423626,
},
["Brote enredador"] = {
415307,
},
["Germinación ardiente"] = {
415310,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Invocar tu yo murlificado"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Cataclismo del Buscamareas"] = {
415339,
415395,
},
["Intervalo"] = {
415347,
415348,
415350,
415351,
415353,
},
["Sueños agotados"] = {
415349,
},
["Cuchillas terroríficas"] = {
415355,
415360,
415365,
415367,
},
["Tiempo caótico"] = {
415357,
415359,
},
["Summon (DNT)"] = {
415376,
418277,
461206,
1307514,
},
["Death Ping [DNT]"] = {
415379,
},
["Start Conversation: Talking Heads 4 [DNT]"] = {
415381,
},
["Start Conversation: Talking Heads 5 [DNT]"] = {
415382,
},
["Start Conversation: Talking Heads 8 [DNT]"] = {
415384,
},
["Start Conversation: Talking Heads 7 [DNT]"] = {
415385,
},
["Start Conversation: Talking Heads 6 [DNT]"] = {
415386,
},
["Start Conversation: Talking Heads 9 [DNT]"] = {
415387,
},
["Start Conversation: Talking Heads End [DNT]"] = {
415389,
},
["Mayor sacudida"] = {
415393,
415394,
},
["Detener la sacudida"] = {
415396,
415397,
},
["Tower - Clear All + Despawn [DNT]"] = {
415400,
},
["Minor Find Excavation Area Triggers [DNT]"] = {
415402,
417198,
422665,
},
["Tormenta fúngica"] = {
415404,
415406,
425293,
},
["Trueno del Buscamareas"] = {
415412,
},
["Benevolencia"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Camino del Sueño de la Llama"] = {
415419,
},
["Invocar ácaro (SHY)"] = {
415432,
},
["Mancha de pescado"] = {
415433,
415434,
},
["Descarga del Infinito"] = {
415435,
},
["Arenas corruptas"] = {
415436,
},
["Canalización Arcana con portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Cuchillas astrales"] = {
415455,
415458,
415463,
415464,
},
["Transportando balas de cañón pesado"] = {
415461,
},
["¡Rebobinar!"] = {
415468,
},
["Bunny Visual + Area Trigger [DNT]"] = {
415476,
417152,
417972,
422633,
},
["Step 06 Mulch [DNT]"] = {
415477,
},
["Devorador de esencia"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Desvanecimiento de portal de falla temporal"] = {
415490,
},
["Carga fúngica"] = {
415491,
415492,
415493,
415494,
415496,
},
["Hongo viscoso"] = {
415495,
},
["Vestimentas del reparador de fallas"] = {
415497,
},
["Destruir bomba"] = {
415500,
415501,
415529,
},
["Medallas"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Salto fúngico"] = {
415508,
415509,
415510,
},
["En defensa del Árbol"] = {
415512,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Abrazo de la Caminasueños"] = {
415516,
415649,
415651,
},
["Guía del Pico Onírico"] = {
415520,
415615,
415627,
415840,
415841,
420429,
420432,
420433,
420434,
420435,
420436,
420437,
420438,
420439,
420440,
},
["Mina de metralla"] = {
415521,
415522,
415523,
415524,
},
["Límite de oleadas"] = {
415526,
},
["[DNT] Tree Defender"] = {
415527,
},
["[DNT] EAB Spot Rewind"] = {
415528,
},
["[DNT] Tree Defender 2"] = {
415534,
},
["Hombre de mimbre y sombras"] = {
415536,
415547,
},
["Tiempos de carrera: circuito del Vitasagrario Rubí"] = {
415541,
},
["Montar en vehículo de Superfloración"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Bomba de ceniza"] = {
415555,
415556,
415557,
415559,
},
["Corazón de Lobo"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Plata"] = {
415566,
},
["Poción de sanación de la Caminasueños"] = {
415569,
415628,
},
["[DNT] Summon Guardian: Lysander Starshade"] = {
415573,
415583,
418649,
418650,
},
["[DNT] Summon Guardian: Arko'narin Starshade"] = {
415574,
415580,
},
["Hombre de mimbre y delirios"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["En comunión con la piedra"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Vigilancia de la celadora"] = {
415592,
415597,
},
["[DNT] Small Clue Line Ping"] = {
415595,
415910,
416309,
416460,
416661,
418376,
},
["Destino confinado"] = {
415603,
421662,
},
["[DNT] Medium Clue Line Ping"] = {
415608,
415917,
416310,
416470,
416662,
418375,
},
["Hombre de mimbre y espinas"] = {
415611,
415612,
},
["Destino confinado superior"] = {
415613,
415621,
415622,
417275,
417276,
},
["Asesinar"] = {
415616,
415617,
415637,
1222005,
1222007,
1248339,
1249943,
1302558,
},
["[DNT] Wickerman of Thorns Cosmetic"] = {
415618,
},
["Activate Murloc Heroes [DNT]"] = {
415619,
},
["[DNT] Spellvis for Djaradin Spear"] = {
415620,
},
["Parar corazón"] = {
415623,
415624,
415636,
426420,
426447,
},
["Hombre de mimbre y ascuas"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Tiempos de carrera: eslalon de la Reserva Agreste"] = {
415638,
},
["Tiempos de carrera: vuelo del Flujo de Ascuas"] = {
415639,
},
["Tiempos de carrera: curso fluvial de la Fronda de la Cúspide"] = {
415640,
},
["Tiempos de carrera: montaña rusa de Uktulut"] = {
415641,
},
["Tiempos de carrera: rotonda de Reposo Alado"] = {
415642,
},
["Tiempos de carrera: recorrido aéreo de Raudoescarcha"] = {
415643,
},
["Tiempos de carrera: circuito de la Reserva Agreste"] = {
415644,
},
["Tal como estaba previsto"] = {
415646,
},
["Tiempos de carrera: circuito del Soto Llamanzana"] = {
415650,
},
["Tiempos de carrera: vuelo del pantano"] = {
415652,
},
["Tiempos de carrera: curso fluvial del barranco"] = {
415653,
},
["Tiempos de carrera: ascensión a los Jardines Esmeralda"] = {
415654,
},
["Tiempos de carrera: carrera Maruukai"] = {
415656,
},
["Tiempos de carrera: carrera del Espejo del Cielo"] = {
415657,
},
["Tiempos de carrera: ruta de los rápidos del río"] = {
415658,
},
["Tiempos de carrera: sprint de las Tierras Azures"] = {
415659,
},
["Tiempos de carrera: eslalon de las Tierras Azures"] = {
415660,
},
["Tiempos de carrera: ascenso Vakthros"] = {
415661,
},
["Tiempos de carrera: recorrido de Iskaara"] = {
415662,
},
["Tiempos de carrera: recorrido aéreo de las Tierras de Escarcha"] = {
415663,
},
["Tiempos de carrera: ámbito del archivo"] = {
415664,
},
["Tiempos de carrera: vuelo del Bosque Fluyente"] = {
415665,
},
["Tiempos de carrera: prueba de Tyrhold"] = {
415666,
},
["Tremor de tierra"] = {
415667,
},
["Tiempos de carrera: circuito del acantilado"] = {
415668,
},
["Tiempos de carrera: ascenso de la academia"] = {
415669,
},
["Tiempos de carrera: paseo por los jardines"] = {
415670,
},
["Tiempos de carrera: cruces de las cavernas"] = {
415671,
},
["Expositor de armas de la Horda de Sangre"] = {
415686,
415687,
415688,
},
["Expositor de armas de la grande y gloriosa Alianza"] = {
415689,
415690,
415691,
},
["Fumijarly"] = {
415692,
},
["Arrastrando bomba gigante"] = {
415694,
415695,
},
["Movimiento de bomba"] = {
415696,
},
["Mina de sangre"] = {
415698,
415700,
415701,
415702,
},
["Escudo de la Luz impenetrable"] = {
415721,
415722,
},
["Salva de Descarga del Infinito"] = {
415770,
},
["[DNT] Listener"] = {
415772,
},
["Detonación temporal"] = {
415773,
1240105,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["Cadenas de prisionero de guerra"] = {
415784,
415785,
},
["Tiempos de carrera: circuito del Cráter Hiendetormenta"] = {
415789,
},
["Tiempos de carrera: ascenso Morqut"] = {
415790,
},
["Tiempos de carrera: circuito de la Sima Nidal"] = {
415791,
},
["Tiempos de carrera: ruta sureña"] = {
415792,
},
["Tiempos de carrera: circuito de la Caldera"] = {
415793,
},
["Tiempos de carrera: etapa del Confín Olvidado"] = {
415794,
},
["Tiempos de carrera: circuito de cristal"] = {
415795,
},
["Tiempos de carrera: recorrido de la Caldera"] = {
415796,
},
["Tiempos de carrera: tumulto de azufre"] = {
415797,
},
["Tiempos de carrera: eslalon reluciente"] = {
415798,
},
["Tiempos de carrera: excursiónn por Loamm"] = {
415799,
},
["Tiempos de carrera: esprint de azufre"] = {
415800,
},
["[DNT] Arcane Familiar - Split Up"] = {
415802,
415807,
415809,
415855,
415856,
415857,
416472,
416473,
416474,
416664,
416665,
416667,
418382,
418391,
418392,
418686,
418687,
418688,
},
["Poción de sueños fulminantes"] = {
415810,
423414,
423416,
},
["Armadura ceremonial de Valhalas"] = {
415811,
},
["Camisote de disciplina"] = {
415814,
},
["Ropas de dador de vida"] = {
415823,
},
["Ropas decorosas"] = {
415824,
},
["Hechizo de aparición de capitán de la guardia"] = {
415825,
444462,
},
["Triangular"] = {
415826,
},
["Paso onírico"] = {
415827,
},
["[DNT] Horseman Aura A"] = {
415830,
},
["[DNT] Horseman Aura B"] = {
415831,
},
["[DNT] Horseman Aura C"] = {
415832,
},
["[DNT] Horseman Aura D"] = {
415833,
},
["[DNT] Horseman Aura E"] = {
415834,
},
["[DNT] Horseman Unique Auras"] = {
415844,
},
["Armagedón sagrado"] = {
415847,
},
["¡Ahí te va, colega!"] = {
415849,
416105,
},
["Veneno de llamas"] = {
415850,
},
["Maldición de ascuas"] = {
415858,
415861,
415862,
415865,
415923,
415925,
415930,
415941,
415944,
415949,
415955,
415956,
415957,
415958,
415960,
415961,
415984,
415985,
415987,
415990,
416019,
416021,
416022,
416024,
416164,
416165,
416167,
416168,
416172,
416173,
416175,
416177,
416178,
416179,
416180,
416181,
},
["[DNT] Earth Site Marker Aura"] = {
415859,
},
["[DNT] Water Site Marker Aura"] = {
415860,
},
["Desincronización"] = {
415863,
418619,
},
["Sombra de hombre de mimbre"] = {
415864,
},
["Tiempos de carrera: recorrido aéreo de Frondavil"] = {
415866,
},
["Tiempos de carrera: paseo invernal"] = {
415867,
},
["Tiempos de carrera: espiral de Nordrassil"] = {
415868,
},
["Tiempos de carrera: esprint de Hyjal"] = {
415869,
},
["Tiempos de carrera: circuito de la Cohetepista"] = {
415870,
},
["Tiempos de carrera: vuelta de Vallefresno"] = {
415871,
},
["Tiempos de carrera: recorrido de Durotar"] = {
415872,
},
["Tiempos de carrera: tramo de las Tejedoras"] = {
415873,
},
["Tiempos de carrera: desvío de Desolace"] = {
415874,
},
["Tiempos de carrera: salto de La Gran División"] = {
415875,
},
["Tiempos de carrera: rotonda de Rajacieno"] = {
415876,
},
["Tiempos de carrera: trazado de Las Mil Agujas"] = {
415877,
},
["Tiempos de carrera: paseo por las ruinas de Feralas"] = {
415878,
},
["Tiempos de carrera: circuito de Ahn'Qiraj"] = {
415879,
},
["Tiempos de carrera: paseo por Uldum"] = {
415880,
},
["Tiempos de carrera: circuito del Cráter de Un'Goro"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Prueba de misil"] = {
415884,
},
["Ofrenda del lobo de guerra blanco"] = {
415887,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Lanzador de bombas"] = {
415893,
415894,
415951,
416725,
417214,
417215,
},
["Propagador de metralla"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Metrallenivela"] = {
415902,
415903,
415904,
415905,
416564,
416730,
},
["[DNT]Whelp: Sleep Zzz (small)"] = {
415911,
},
["Invisibilidad en masa mejorada"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Acechando a su presa"] = {
415954,
1282382,
},
["Barra de habilidad de medidor de engranajes y tornillos"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Cervezas burbujeantes"] = {
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Cancelar burbujas de Valdrakken"] = {
415969,
},
["Avisos de evocador"] = {
415970,
416016,
416025,
416026,
416107,
416110,
},
["[DNT] Spellvis for Tuskarr Scaling Knife"] = {
415979,
},
["[DNT] Spellvis for Kebab"] = {
415982,
},
["Entrar en minimazmorra"] = {
415983,
},
["Té de flor de paz durmiente"] = {
416001,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Hacer señales a Lysander"] = {
416036,
},
["Devoción soñadora"] = {
416047,
416120,
416122,
416123,
416127,
416132,
},
["Destrucción ensartadora"] = {
416052,
426765,
},
["Preocupación de Lysander"] = {
416061,
416070,
},
["Charco putrefacto"] = {
416067,
416071,
416072,
},
["Phase Blocker [DNT]"] = {
416078,
},
["BIG Bunny Visual + Area Trigger [DNT]"] = {
416088,
418597,
418677,
},
["Avivar la llama"] = {
416094,
},
["Sobrecarga de los eones"] = {
416096,
},
["[DNT] On the Move"] = {
416097,
417853,
434979,
441721,
441774,
444457,
447896,
},
["[DNT] Cancel On the Move"] = {
416098,
417854,
},
["Caída onírica del Pico Onírico"] = {
416101,
416103,
},
["Ofrenda del grifo negro voraz"] = {
416104,
},
["Recuperación fúngica"] = {
416108,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Atraer líneas temporales"] = {
416121,
416130,
},
["Event Push [DNT]"] = {
416126,
424112,
424118,
425744,
425776,
427232,
427903,
428899,
429041,
430911,
431155,
431237,
431369,
431930,
432848,
434667,
436959,
437170,
454639,
455204,
458394,
458451,
458837,
458862,
459354,
459701,
460481,
461469,
464214,
464436,
468155,
470144,
472274,
472586,
472857,
472967,
473404,
474403,
1214045,
1222198,
1222200,
1223045,
1223208,
1223737,
1223849,
1224820,
1224846,
1225289,
1225821,
1227970,
1230625,
1252011,
1256669,
1261450,
1264647,
1265401,
1265975,
1266771,
1266959,
1267224,
1269174,
1270950,
1286811,
},
["RTC 1st Pass [DNT]"] = {
416129,
},
["(DNT) Summon Klaxxi Warriors"] = {
416131,
},
["Tiro de vid de matojo vil"] = {
416138,
},
["Aliento temporal"] = {
416139,
},
["Cosechador - Hablar"] = {
416140,
},
["Exposición a la peste"] = {
416142,
},
["Bandeja de fiesta portátil"] = {
416145,
416149,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Invocar guardián infinito"] = {
416148,
416152,
420049,
420058,
},
["Haz de tirón de intestinos"] = {
416160,
},
["[DNT] Clue Spot, Jackpot"] = {
416161,
416163,
416169,
416176,
416193,
417001,
},
["(DNT) Amber Pool"] = {
416171,
},
["Radiancia de línea temporal"] = {
416182,
416184,
416185,
},
["Destreza maligna"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Desactivar botín"] = {
416190,
},
["Llevar trozo de abominación"] = {
416191,
},
["[DNT] Infinite Summoner Enter Combat Lockout"] = {
416195,
},
["[DNT] Encounter: In Lower Floor Area Trigger"] = {
416202,
},
["[DNT] Test Mounting in Combat"] = {
416203,
},
["[DNT]Cancel Red Whelp Intro Conversation"] = {
416204,
},
["Desplazado en el tiempo"] = {
416205,
419648,
},
["Lanzar a la falla"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Cubierta de dibujos groseros"] = {
416214,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Piedra de alma de lord Pesadilla"] = {
416219,
416229,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Medicina enana"] = {
416224,
419775,
421373,
449197,
458119,
460909,
1226262,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["Proyección temporal"] = {
416231,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Ver el desarrollo de la historia"] = {
416240,
},
["[DNT]Cancel Bronze Whelp Intro Conversation"] = {
416243,
},
["Ping De-Energize Creature [DNT]"] = {
416248,
},
["De-Energize Stomp Aura [DNT]"] = {
416249,
},
["[DNT] Create Item: Waking Lotus"] = {
416253,
},
["[DNT] Dormant Temporal Rift"] = {
416260,
},
["Falla temporal en colapso"] = {
416261,
},
["Corrupción de los Infinitos"] = {
416263,
416264,
416265,
416266,
416290,
},
["Arrebato necrótico"] = {
416267,
417404,
},
["Armadura corroída"] = {
416268,
418345,
},
["RAF2"] = {
416269,
},
["Honor de los Renegados"] = {
416270,
},
["[DNT] RP Aura"] = {
416279,
435549,
},
["[DNT] Elemental Familiar - Split Up"] = {
416286,
416289,
416291,
},
["Cabeza en llamas maldita"] = {
416327,
416331,
416332,
416334,
416335,
},
["Grimorio de diablillo vil de fuego infernal"] = {
416330,
},
["Grimorio de diablillo vil tocado por el Vacío"] = {
416336,
},
["Grimorio de diablillo vil timador"] = {
416339,
},
["Impacto maléfico"] = {
416341,
},
["Grimorio de diablillo maligno"] = {
416344,
},
["Grimorio de diablillo de fuego oscuro"] = {
416352,
},
["[DNT] Book Storm"] = {
416353,
},
["Grimorio de diablillo escarcha vil"] = {
416360,
},
["Acólito de llama de las Sombras"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["Grimorio de diablillo de fuego aterrador"] = {
416364,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["Grimorio de diablillo de vínculo abisal"] = {
416366,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Grimorio de diablillo llamarada vil"] = {
416368,
},
["Escarcha cegadora"] = {
416369,
},
["Pala martillo neumático"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["Inferno desatado"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["Corazón onírico humeante"] = {
416560,
},
["Corazón onírico cinéreo"] = {
416561,
},
["Corazón onírico llameante"] = {
416562,
},
["Corazón onírico atormentado"] = {
416563,
},
["Corazón onírico glauco"] = {
416565,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Arrancar páginas"] = {
416592,
420230,
},
["Gambito de Xavius"] = {
416615,
},
["Invocar graznaterror"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Flor de fatalidad"] = {
416621,
416699,
},
["En pausa"] = {
416633,
420108,
424193,
424437,
},
["[DNT] Despawn Bunny"] = {
416666,
},
["[DNT] Delusions AT Cosmetic Despawn"] = {
416670,
416674,
416677,
416680,
416698,
416700,
416702,
416703,
416704,
416705,
},
["[DNT] Book Destroyed"] = {
416673,
},
["Aprender Princesa Vorquistrasza"] = {
416678,
},
["Hoja corta intrépida"] = {
416682,
},
["Hoja corta valerosa"] = {
416683,
},
["Nexo aterramagos"] = {
416684,
},
["Pistola de fuego y humo"] = {
416685,
},
["Vigía de tormenta"] = {
416686,
},
["Guardián sagrado"] = {
416687,
},
["Cercenadora de icor"] = {
416688,
},
["Cachiporra Calapetra"] = {
416689,
},
["Guía de errante"] = {
416690,
},
["Purificador reformado"] = {
416691,
},
["Sombrero de cuero santificado"] = {
416692,
},
["Aprender Annuna"] = {
416693,
},
["Aprender Pallibrius"] = {
416695,
},
["Aprender Somnius"] = {
416696,
},
["Objeto identificado"] = {
416697,
},
["Consola de la Legión desactivada"] = {
416701,
},
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["Quest Launch [DNT]"] = {
416710,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Esencia necrótica"] = {
416713,
},
["Intensificación de llama"] = {
416714,
419800,
},
["Zona de explosión"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Arma de la Horda de Sangre"] = {
416731,
},
["Arma de la grande y gloriosa Alianza"] = {
416732,
},
["[DNT] Facial Marking: Conversation Start"] = {
416733,
},
["[DNT] Facial Marking: Completed"] = {
416734,
},
["[DNT] Facial Marking: Cancel Scene"] = {
416735,
},
["Teletransporte a: Ulderoth"] = {
416736,
},
["Teletransporte a: Azoteroth"] = {
416737,
},
["Teletransporte a: Azq'roth"] = {
416738,
},
["Teletransporte a: Tierras del Conflicto"] = {
416739,
},
["Teletransporte a: A.Z.E.R.O.T.H."] = {
416740,
},
["Mandíbulas venenosas"] = {
416744,
},
["Veneno de Anub'ar"] = {
416745,
},
["Lanzamiento apresador"] = {
416750,
},
["Miasma de peste"] = {
416751,
417220,
},
["[DNT] Test Sound Titan Nova Heavy"] = {
416755,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Test Sound Titan Bolt"] = {
416757,
416758,
416759,
},
["[DNT] Ice Block Aura"] = {
416762,
},
["Engaño de Menethil"] = {
416766,
},
["Altercado congelado"] = {
416773,
},
["[DNT] Ghostly Cosmetic"] = {
416779,
423645,
},
["[DNT] Kick Ice Block Extra Action Aura"] = {
416781,
},
["[DNT] Infinite Summoner - Cosmetic Channel - Out of Combat"] = {
416783,
},
["Patear cristal pulsante"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Calentado"] = {
416787,
},
["Colocar antorcha de la cosecha"] = {
416791,
416794,
},
["Lanza devuelta"] = {
416795,
416823,
416824,
},
["Antorcha de la cosecha de repuesto"] = {
416796,
},
["[DNT] Face Crystal"] = {
416797,
},
["[DNT] Ice Block Enters Portal"] = {
416801,
},
["[DNT] Fightin' Greens"] = {
416802,
419586,
421864,
},
["[DNT] Into the Portal"] = {
416808,
},
["Porrazo de pterrordáctilo"] = {
416810,
},
["Criatura del Sueño"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Scene"] = {
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Eliminar objetos de piñas viles"] = {
416815,
},
["Exterminio infernal"] = {
416817,
},
["Explosión de devastador"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Eclipse de Luna"] = {
416827,
416833,
416845,
416855,
},
["Marca del caos - Copia"] = {
416829,
416830,
},
["Monstruosidad maleable"] = {
416831,
},
["[DNT] Ride Frost Giant"] = {
416832,
},
["[DNT] Despawn Ping"] = {
416835,
429035,
433965,
1232525,
},
["10.1 Loamm Niffen Alt Rep Buff Quick Change [DNT]"] = {
416836,
417362,
},
["Tiempos de carrera: gambito de Gilneas"] = {
416839,
},
["Tiempos de carrera: circuito de Loch Modan"] = {
416840,
},
["Tiempos de carrera: eslalon abrasador"] = {
416841,
},
["Tiempos de carrera: terror crepuscular"] = {
416842,
},
["Tiempos de carrera: derbi del Paso de la Muerte"] = {
416843,
},
["Tiempos de carrera: esprint del Bosque de Elwynn"] = {
416844,
},
["Tiempos de carrera: gala de Gurubashi"] = {
416846,
},
["Tiempos de carrera: fiesta de Forjaz"] = {
416847,
},
["Tiempos de carrera: esprint de Las Tierras Devastadas"] = {
416848,
},
["Tiempos de carrera: salto de las Tierras de la Peste"] = {
416849,
},
["Tiempos de carrera: vuelta de Bahía del Botín"] = {
416850,
},
["Tiempos de carrera: vuelo nocturno del Diodo"] = {
416851,
},
["Tiempos de carrera: karrera de La Krazzería"] = {
416852,
},
["Tiempos de carrera: carrera de Crestagrana"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Maldición sombría"] = {
416856,
416864,
416865,
416987,
416988,
417019,
417020,
417224,
417228,
417233,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Polimorfia de Señor del Terror"] = {
416862,
},
["Asiento de ídolos - Objetivos"] = {
416866,
},
["Bendición Forjaluz"] = {
416871,
},
["Inspiración de Forjaluz"] = {
416872,
416873,
},
["Como estaba previsto"] = {
416874,
},
["Forjaluz"] = {
416876,
},
["Armonización con el Sueño"] = {
416877,
422306,
422812,
426871,
426931,
426932,
426933,
427352,
},
["[PH] Interact with Idol Objective"] = {
416878,
},
["Aliento de Tierra"] = {
416879,
416880,
},
["[DNT] Active Temporal Rift"] = {
416883,
},
["[DNT] Through the Rift"] = {
416884,
416885,
},
["[DNT] Open Rift"] = {
416886,
},
["Reparando líneas temporales"] = {
416959,
},
["Val'kyr contenida"] = {
416961,
},
["Soltar Val'kyr nonata"] = {
416985,
},
["Lanzamiento de Val'kyr"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
420227,
},
["[DNT] Grasp of Shadow Cosmetic"] = {
416992,
},
["[DNT] Rift Impact"] = {
416995,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Fyr'alath, la Rajasueños"] = {
417000,
420248,
},
["[DNT] Tracking Quest - Small"] = {
417005,
},
["[DNT] Tracking Quest - Medium"] = {
417006,
},
["[DNT] Tracking Quest - Large"] = {
417007,
},
["[DNT] On Death"] = {
417008,
},
["[DNT] Q03 - Medium Clue Line Ping"] = {
417009,
},
["[DNT] Q03 - Large Clue Line Ping"] = {
417010,
},
["Transmutar información"] = {
417012,
433811,
},
["10.1.5 Secrets - Idol - 00"] = {
417015,
},
["Bar Tab Covered [DNT]"] = {
417021,
},
["[DNT] Frozen Shackles"] = {
417022,
417031,
417032,
},
["Hoja indómita"] = {
417033,
417121,
417125,
417129,
417248,
},
["Juego de ingredientes - Activo"] = {
417034,
},
["Juego de ingredientes activo - Cancelar"] = {
417036,
},
["Invocar asignador de misión de ingredientes"] = {
417037,
417070,
420743,
420745,
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
1287491,
1287492,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["Bendición de Freya"] = {
417041,
},
["[DNT] Sentinel React"] = {
417047,
},
["Escamapiedra profética"] = {
417049,
417050,
417069,
417139,
417290,
417356,
},
["Un hombre y su montura cabalgan juntos"] = {
417055,
},
["Reloj de arena imbuido"] = {
417124,
417140,
417144,
417153,
417154,
417156,
},
["Vestimentas Lunadón"] = {
417130,
},
["Ira de Fyr'alath"] = {
417131,
417132,
417134,
417138,
420564,
424094,
},
["Agarrar reloj de arena"] = {
417133,
},
["Colocar reloj de arena"] = {
417137,
},
["Añadir ingrediente D"] = {
417143,
},
["Soplar"] = {
417150,
417151,
},
["Arena de reloj de arena imbuido"] = {
417160,
},
["Añadir ingrediente C"] = {
417163,
},
["Añadir ingrediente B"] = {
417167,
},
["Añadir ingrediente A"] = {
417168,
},
["Rastreador de progreso"] = {
417172,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["Más brisa"] = {
417180,
417181,
},
["Quitar una acumulación"] = {
417183,
1257919,
},
["Trigger Stalker D"] = {
417186,
},
["Ingredient A,B,C,D Visuals"] = {
417187,
1287750,
},
["Trigger Stalker C"] = {
417188,
},
["Trigger Stalker B"] = {
417189,
},
["Trigger Stalker A"] = {
417190,
},
["Sacerdote inicial"] = {
417191,
},
["Detener la brisa"] = {
417193,
417194,
},
["Rewind Viewed [DNT]"] = {
417195,
},
["Minor Finds - Clear All Auras [DNT]"] = {
417197,
},
["Blistering Shalewing: Target Selector [DNT]"] = {
417200,
},
["Caja de realidad manipulada"] = {
417205,
},
["Caja de realidad volátil"] = {
417207,
},
["Caja de realidad colapsada"] = {
417208,
},
["[DNT] Banshee Aura"] = {
417209,
},
["[DNT] Summon Vereesa"] = {
417216,
},
["[DNT] Vereesa Spawn"] = {
417217,
},
["(DNT) Void Prison Breaking"] = {
417219,
},
["Punto de aparición en base enemiga"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Ver el desarrollo de los acontecimientos"] = {
417235,
},
["Pez de Grugl'dan"] = {
417237,
417241,
417242,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Crear glifo de Piedra de alma de lord Pesadilla"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Uñagrieta ancestral"] = {
417245,
},
["Barbacoa y relax"] = {
417246,
},
["Este trato huele mal"] = {
417250,
},
["Invocar fruta"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["Babosa perdida"] = {
417254,
417255,
417256,
417257,
417258,
417259,
},
["Reunidos"] = {
417260,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Reunirse con Eternus"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Pergamino de forma líquida"] = {
417273,
417277,
},
["Filacteria del zelote"] = {
417274,
},
["[DNT] Travard flies to Brackenhide"] = {
417279,
},
["[DNT] Sky Time"] = {
417281,
},
["[DNT] Lich Aura"] = {
417284,
},
["[DNT] Marithos Chains"] = {
417286,
},
["Remolino acuático"] = {
417292,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Ver la historia... de nuevo"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Impacto acuático"] = {
417301,
},
["Llamar Val'kyr"] = {
417303,
417329,
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Deteniendo el tiempo"] = {
417309,
419298,
},
["Remolino húmedo"] = {
417313,
417314,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Gloria a la Alianza"] = {
417320,
417321,
417322,
417337,
},
["[DNT] Destroy Channel"] = {
417323,
},
["[DNT] Emberbloom Cosmetic Aura"] = {
417324,
417341,
},
["Llevando un cubo de agua"] = {
417326,
},
["[DNT] Carrying Marithos"] = {
417328,
},
["Cubo de agua de limpieza"] = {
417331,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Tremor de tierra 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Espíritu aislado"] = {
417353,
417354,
417357,
417359,
417361,
417371,
417600,
417616,
417628,
},
["Incomparable"] = {
417360,
},
["Huida de espíritu aislado"] = {
417364,
417366,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Chamán inicial"] = {
417374,
},
["[DNT] Air Site Marker Aura"] = {
417375,
},
["[DNT] Niffen Site Marker Aura"] = {
417376,
},
["[DNT] Dragonkin Site Marker Aura"] = {
417377,
},
["[DNT] Despawn EVERYTHING ping"] = {
417379,
434898,
434912,
},
["Indicador de texto"] = {
417380,
},
["Druida inicial"] = {
417382,
},
["Paladín inicial"] = {
417383,
},
["Lanzamiento sombrío"] = {
417386,
417496,
},
["Comisión de El Alba Argenta potenciada"] = {
417391,
},
["Andanada aérea"] = {
417393,
417394,
417395,
417396,
},
["Cosmetic - Reading Book"] = {
417397,
425593,
435565,
441838,
448184,
450339,
1214683,
},
["[DNT] Cancel Scene"] = {
417398,
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["Aura de activación de Berrinche de la tempestad"] = {
417405,
},
["Veneno de sangre"] = {
417406,
417409,
1284208,
1284210,
1284470,
1290178,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Cicatriz temporal"] = {
417412,
417413,
417414,
},
["Asustamúrloc"] = {
417417,
417418,
},
["Charco de baba de Azmerloth"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Fuente evolutiva"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Forja de purificación"] = {
417426,
417427,
},
["Mordedura de Fyr'alath"] = {
417431,
417445,
417446,
421506,
},
["Tiro de vid de matojo vil grande"] = {
417435,
},
["Sorpresa espinosa"] = {
417436,
417889,
417896,
417897,
417898,
417900,
417901,
417905,
417907,
417908,
417910,
417922,
},
["Storm Snatch Target Aura Cancel [DNT]"] = {
417442,
},
["Reloj de arena acelerador"] = {
417449,
417452,
417456,
417458,
},
["Desgarrar el Sueño"] = {
417455,
419161,
419217,
420644,
425481,
428956,
428957,
428958,
429002,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
},
["Astutín"] = {
417464,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Enardecer"] = {
417467,
},
["Apoyo de Loszkeleth"] = {
417469,
},
["Barrera de desplazamiento"] = {
417474,
417475,
},
["Desplazar cronosecuencia"] = {
417481,
},
["Potenciación gélida"] = {
417487,
417488,
},
["Bendición invernal"] = {
417489,
},
["Explosión entumecedora"] = {
417490,
},
["Criopatía"] = {
417491,
417492,
},
["Mordedura congelante"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Mancha de fango"] = {
417497,
},
["Fango prendido"] = {
417498,
},
["Examinar tierra"] = {
417504,
417506,
422714,
422716,
422725,
422727,
422728,
422729,
422730,
422731,
422754,
422755,
422756,
422757,
422758,
422760,
422762,
422763,
422764,
422765,
422766,
422767,
422768,
422769,
422770,
422771,
422772,
422773,
422774,
422775,
422777,
422780,
422781,
423157,
423158,
423982,
423983,
424287,
424288,
},
["Al polvo"] = {
417507,
1271098,
},
["Semilla del Sueño gigante"] = {
417508,
417526,
417550,
417867,
425848,
},
["Skardyn"] = {
417509,
},
["Ritual del manáfago fauces del Vacío"] = {
417510,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visiones de N'Zoth"] = {
417520,
},
["Dragonskull Island - Abereth Betrayal Scene [DNT]"] = {
417523,
},
["Abereth Betrayal Scene Complete [DNT]"] = {
417525,
},
["Clone Check [DNT]"] = {
417528,
419542,
444038,
444041,
1216724,
1216726,
},
["Grimorio de manáfago de Xoroth"] = {
417529,
},
["Trigger 1 [DNT]"] = {
417530,
419547,
},
["Trigger 2 [DNT]"] = {
417531,
419548,
},
["Retreat (Visual Only)"] = {
417533,
},
["Gambito de ladrón temporal"] = {
417534,
417545,
},
["¡Araña aplastada!"] = {
417535,
417536,
},
["Araña aplastada - Cancelar"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Grimorio de manáfago antoran"] = {
417546,
},
["Grimorio de caninovil voraz"] = {
417547,
},
["Protodraco de jinetes de Azeroth"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Velocidraco de jinetes de Azeroth"] = {
417552,
},
["Shift Phase"] = {
417553,
},
["Dracosalvaje de jinete de Azeroth"] = {
417554,
},
["Reptadraco de jinetes de Azeroth"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Elegir montura"] = {
417560,
417563,
417564,
417565,
417566,
431051,
431052,
},
["Eligibility Check [DNT]"] = {
417562,
},
["Pies gélidos"] = {
417568,
},
["Gurrbllluurrbbblluurrr vil"] = {
417570,
417573,
417574,
},
["Cristal de sesenta minutos"] = {
417912,
},
["Canalización de dragauro verde en ataque de fuego"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["Presencia combustionadora"] = {
417583,
417585,
1283546,
1283547,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Sablear, salpicar y sajar"] = {
417586,
},
["Estandarte humeante de los Aspectos"] = {
417591,
},
["Cristal de minutos"] = {
417592,
},
["Velo desplazado en el tiempo"] = {
417593,
419566,
},
["Agarre dracónido"] = {
417594,
417597,
},
["Explosión enloquecedora"] = {
417598,
417626,
},
["Dreamseed Sapling - Unused"] = {
417599,
417601,
},
["Tap List - Reward World Text [DNT]"] = {
417603,
428149,
428201,
429764,
},
["Convenciendo al primalista..."] = {
417607,
},
["Cáliz devuelto"] = {
417608,
},
["¡Abeja como puedas!"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["Cristal de un minuto"] = {
417618,
},
["Drenar blurrgggllbbluub"] = {
417619,
},
["Crecimiento invasor"] = {
417622,
},
["Embozado en sombras"] = {
417623,
417651,
1308499,
},
["Cazar a la Alianza"] = {
417635,
},
["Cazar a la Horda"] = {
417636,
},
["Celada cuántica"] = {
417639,
},
["Semilla del Sueño pequeña"] = {
417642,
417643,
417644,
417886,
425872,
},
["Semilla del Sueño carnosa"] = {
417645,
417646,
417647,
417885,
425871,
},
["Fuerza de la Naturaleza ígnea"] = {
417652,
417653,
417654,
422611,
426522,
},
["Time Rift Boss Visual"] = {
417655,
417657,
417658,
417659,
417661,
417669,
},
["Cosmetic - Dream Disperse [DNT]"] = {
417656,
},
["Antárbol ígneo"] = {
417666,
},
["Antárbol carbonizado"] = {
417667,
1288354,
},
["Antárbol renovado"] = {
417668,
},
["Tentáculo enorme"] = {
417671,
417673,
417674,
},
["Menú épico A"] = {
417672,
},
["Gran Joyatrón"] = {
417675,
},
["M.O.D.O. fiesta"] = {
417677,
},
["Descombobulador orgánico"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Entrar en Aberrus"] = {
417682,
},
["Llamar tentáculos"] = {
417683,
},
["Propagador de dolor electroacelerado"] = {
417689,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Salir de Aberrus"] = {
417693,
},
["Invocaciones de teletransporte de Oman"] = {
417695,
417696,
},
["Jardín de la corrupción"] = {
417697,
417698,
417704,
417717,
418251,
418252,
418253,
418254,
},
["No estás reparado"] = {
417701,
417721,
},
["Tiempos de reutilización reiniciados"] = {
417703,
},
["Nido de espinatrueno"] = {
417705,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["Una transacción ponderada y vigorosa"] = {
417709,
},
["Canalizar poder"] = {
417711,
429116,
},
["Luz creciente, noche menguante"] = {
417712,
},
["Luz creciente, noche menguante - Día"] = {
417714,
},
["Luz creciente, noche menguante - Noche"] = {
417715,
},
["¡Aplastado!"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Lentes oculares de cristal"] = {
417722,
},
["Bubón micelar"] = {
417725,
417731,
},
["Barra de los tecnoadivinadores"] = {
417728,
},
["Ajustando automáticamente..."] = {
417729,
},
["Cañonámbar 2000, por patentar"] = {
417732,
},
["Donar semilla del Sueño gigante"] = {
417734,
},
["Celosía micelar"] = {
417735,
},
["Ojo con las rodillas"] = {
417738,
},
["Cuenta pagada"] = {
417739,
},
["Donar gotas de rocío esmeralda"] = {
417746,
422824,
},
["Reprensión de Forjaluz"] = {
417747,
},
["Viento de barrido"] = {
417748,
},
["Hipergigachispazo"] = {
417752,
417754,
417757,
},
["Ocultar A"] = {
417756,
},
["Descarnador 3000"] = {
417763,
417765,
417767,
417770,
},
["Mordisco de terror potenciado"] = {
417764,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Quitar gafas"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Invocar guardia vil potenciado"] = {
417774,
},
["Juntarlo todo"] = {
417775,
},
["Salvador temporal"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Base de hilos"] = {
417779,
},
["Descarga de rayos"] = {
417780,
},
["Imán enorme"] = {
417781,
417813,
},
["Porrazo con miedo por definir"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["Dolor GOTO"] = {
417784,
},
["Marcar tierra - Menor"] = {
417787,
},
["Marcar tierra - Mayor"] = {
417788,
},
["Agonía segadora"] = {
417791,
417794,
417797,
417798,
},
["Tinieblas..."] = {
417796,
},
["Salud por debajo del 20 %"] = {
417801,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Espíritu de cooperación"] = {
417805,
},
["Descarga bifurcada"] = {
417808,
},
["Cambio onírico"] = {
417809,
},
["Ocultar B"] = {
417810,
},
["Ocultar C"] = {
417811,
},
["Timador temporal"] = {
417814,
},
["Una amistad predecible"] = {
417815,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Cancelar ocultar A"] = {
417818,
},
["Cancelar ocultar B"] = {
417819,
},
["Cancelar ocultar C"] = {
417820,
},
["Ocultar D"] = {
417821,
},
["Ocultar E"] = {
417822,
},
["Ocultar F"] = {
417823,
},
["Ocultar G"] = {
417824,
},
["Ocultar H"] = {
417825,
},
["Ocultar I"] = {
417826,
},
["Ocultar J"] = {
417827,
},
["Cancelar ocultar D"] = {
417828,
},
["Cancelar ocultar E"] = {
417829,
},
["Cancelar ocultar F"] = {
417830,
},
["Cancelar ocultar G"] = {
417831,
},
["Cancelar ocultar H"] = {
417832,
},
["Cancelar ocultar I"] = {
417833,
},
["Perturbado por el rebobinado"] = {
417834,
},
["Cancelar ocultar J"] = {
417835,
},
["Séquito de Wrathion"] = {
417837,
417841,
},
["Ancla de hilos"] = {
417839,
},
["Cargado de polen"] = {
417846,
},
["Transferir polen"] = {
417847,
},
["Vuelo del abejorro"] = {
417848,
},
["Sobrecogimiento"] = {
417855,
},
["Polvo del Sueño"] = {
417860,
},
["Sueño en profundidad"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Cofre activo"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Pelajepúa"] = {
417868,
},
["Vegetación espontánea"] = {
417872,
417873,
417881,
},
["Limpieza A"] = {
417874,
432370,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Diablillos malignos"] = {
417884,
},
["Jinete de la tormenta de Algar"] = {
417888,
},
["Garra podrida"] = {
417899,
},
["Cristal de dos minutos"] = {
417902,
},
["Cristal de cinco minutos"] = {
417903,
},
["Bendición de la Guardia de Tyr"] = {
417904,
},
["Cristal de diez minutos"] = {
417906,
},
["Cristal de treinta minutos"] = {
417909,
},
["[DNT] Fel Corruption Title"] = {
417913,
},
["[DNT] Faction Traitor Title"] = {
417914,
},
["(DNT) Activate Beacon"] = {
417916,
},
["(DNT) Beacon Light, Dispell Darkness"] = {
417918,
},
["Semilla del Sueño activa"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Ataque imbuido de orden"] = {
417926,
417932,
417933,
417936,
},
["Limpieza B"] = {
417935,
432371,
},
["Muerte carmesí"] = {
417937,
},
["Cólera de valor"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Piedra de Tyr resonante"] = {
417939,
417957,
417959,
417960,
417961,
417967,
418080,
418115,
418127,
418268,
418291,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["Cerca de una flor"] = {
417946,
},
["Limpieza C"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Llama achicharrantes"] = {
417953,
},
["Purgar forasteros"] = {
417955,
418010,
},
["Green dragon channel, flight fly [DNT]"] = {
417956,
},
["Sobrehombros cuánticos"] = {
417963,
},
["Guantes cuánticos"] = {
417964,
},
["Pechera cuántica"] = {
417965,
},
["Piernas cuánticas"] = {
417966,
},
["Espada cuántica"] = {
417968,
1286293,
},
["Maza cuántica"] = {
417969,
1286292,
},
["Hacha cuántica"] = {
417973,
1286291,
},
["Espada magna cuántica"] = {
417974,
1286290,
},
["Gran hacha cuántica"] = {
417975,
1286289,
},
["Gran martillo cuántico"] = {
417976,
1286288,
},
["Bastón cuántico"] = {
417978,
1286287,
},
["Arma de asta cuántica"] = {
417979,
1286277,
},
["Detener el calor"] = {
417980,
417981,
422656,
422659,
},
["Arco cuántico"] = {
417982,
1286286,
},
["Ballesta cuántica"] = {
417983,
1286285,
},
["Arma de fuego cuántica"] = {
417984,
1286284,
},
["Cuchillo cuántico"] = {
417985,
1286283,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Nudillos cuánticos"] = {
417987,
1286282,
},
["Gujas de guerra cuánticas"] = {
417988,
1286281,
},
["Varita cuántica"] = {
417989,
1286280,
},
["Enfoque cuántico"] = {
417990,
1286279,
},
["Escudo cuántico"] = {
417991,
1286278,
},
["Calor leve"] = {
417992,
417993,
},
["Tutorial - Clear All + Despawn [DNT]"] = {
417995,
},
["[DNT] Fire Site Marker Aura"] = {
417998,
},
["[DNT] Tutorial Site Marker Aura"] = {
417999,
437993,
},
["Amplificar vida"] = {
418011,
418012,
},
["Adquisiciones de tasación"] = {
418013,
},
["Regresar"] = {
418014,
},
["Cenizas del crepúsculo"] = {
418016,
},
["Aperitivo de picnic"] = {
418023,
},
["Corrupción de la Crematoria"] = {
418024,
},
["Sello de los corruptos"] = {
418025,
},
["Prole cuernozarza"] = {
418029,
418955,
},
["Llamada del centinela"] = {
418031,
},
["Abrazar la oscuridad"] = {
418033,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Grugl'dan"] = {
418036,
418939,
},
["Jeepers"] = {
418038,
418931,
},
["Ruinascombro"] = {
418039,
418950,
},
["Invocar árbol"] = {
418040,
418044,
418048,
424045,
},
["Matabot 9000"] = {
418041,
418905,
},
["Menú poco común A"] = {
418042,
},
["Menú común A"] = {
418043,
},
["Cría de guerra obsidiana"] = {
418045,
418902,
},
["¡POR LA HORDA!"] = {
418046,
},
["¡POR LA ALIANZA!"] = {
418047,
},
["N'rubí"] = {
418050,
418904,
},
["Atractor común"] = {
418052,
},
["Atractor épico"] = {
418053,
},
["Atractor poco común"] = {
418055,
},
["Menú poco común B"] = {
418064,
},
["Menú épico B"] = {
418066,
},
["Menú común B"] = {
418067,
},
["Menú poco común C"] = {
418068,
},
["Calco de tablilla"] = {
418069,
},
["Menú épico C"] = {
418070,
},
["Sentidos de batalla"] = {
418071,
419609,
419611,
419616,
},
["Menú común C"] = {
418072,
},
["Espejo del mañana fracturado"] = {
418076,
418527,
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Líneas temporales retorcidas"] = {
418083,
418092,
},
["Bala de cañón de Kul Tiras"] = {
418088,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Lanzar sueños"] = {
418096,
},
["Fuerza para atrapar sueños"] = {
418097,
},
["Sueño ligero"] = {
418098,
},
["Triturado"] = {
418099,
1272290,
},
["Recolector onírico"] = {
418100,
},
["Maná potente"] = {
418101,
},
["Resquicio temporal"] = {
418102,
418103,
418148,
},
["Contribución"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Selección de daño de tanque"] = {
418116,
},
["Empujar moneda"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["¡Gloria a la Alianza!"] = {
418137,
418152,
},
["Selección de principal"] = {
418141,
},
["El poder debería ser mío"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
429840,
430259,
430268,
1235310,
1235474,
1240299,
1240515,
},
["Max A FX Test Priest less lesser shadowform"] = {
418150,
},
["Salto cauterizante"] = {
418153,
418155,
},
["Tormenta de hojas de sierra"] = {
418159,
418160,
418162,
418171,
},
["Ventisca ferviente"] = {
418161,
418163,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Beneficio de Impulso vital"] = {
418166,
},
["Impulso vital"] = {
418167,
418247,
},
["Minor Find Tutorial De-Energize Area Triggers [DNT]"] = {
418168,
},
["[DNT] Area Trigger: In Traitor's Rest"] = {
418170,
434914,
},
["Tutorial - Used Energize Ability [DNT]"] = {
418172,
},
["Tutorial - Used De-Energize Ability [DNT]"] = {
418173,
},
["[DNT] AA Collection - Surveying Relic 01; Riverbed"] = {
418174,
},
["[DNT] AA Collection - Dowsing Relic 01; Observatory"] = {
418177,
},
["Miedo contra los fanáticos"] = {
418178,
},
["Armadura de placas del vengador de la Luz"] = {
418179,
},
["¡Por el rey!"] = {
418180,
418184,
},
["Armamento del vengador de la Luz"] = {
418181,
},
["Secretos del culto sin nombre"] = {
418182,
},
["Hojas de ónice de sangre"] = {
418183,
},
["Torch Area Trigger"] = {
418186,
423240,
423241,
423242,
423243,
423244,
423245,
423254,
423255,
423272,
423421,
423443,
423449,
423453,
423966,
1215465,
},
["Vileza gélida"] = {
418188,
},
["Purga vil"] = {
418192,
418193,
418194,
419244,
423012,
},
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Quemadura infinita"] = {
418200,
},
["Lluvia de burbujas"] = {
418201,
},
["Sumirse en el sueño"] = {
418203,
},
["Cronodesplazamiento"] = {
418204,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
429850,
429851,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["Destrozar almas"] = {
418222,
418231,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Corte de la Plaga"] = {
418225,
},
["Protección del hombre de mimbre"] = {
418228,
418230,
},
["Enjambre resentido"] = {
418233,
418234,
},
["[DNT] Controller: Area Trigger 01"] = {
418239,
},
["[DNT] Controller: Area Trigger 02"] = {
418242,
},
["[DNT] Controller: Ping from Area Trigger 01"] = {
418248,
},
["Rain Bubble Jump [DNT]"] = {
418255,
},
["Cuchillada vil"] = {
418257,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Esperando a Coronapícea"] = {
418270,
},
["Pincho segador"] = {
418271,
418330,
418414,
418415,
419769,
419809,
419811,
419812,
},
["Superfloración"] = {
418272,
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Marcado para el tormento"] = {
418274,
418290,
422334,
422776,
422783,
422784,
422786,
422793,
422794,
422795,
422803,
422954,
422961,
424136,
425669,
425705,
425708,
426088,
426104,
426107,
430672,
430673,
430674,
},
["Destrozar bloqueo temporal"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["Golpe de señor supremo"] = {
418280,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Vermis arbórea auspiciosa"] = {
418286,
},
["Dowsing - Igira's Watch - Trader Scene [DNT]"] = {
418293,
},
["Step 03 Focus [DNT]"] = {
418299,
},
["Summon Geology Textbook [DNT]"] = {
418301,
},
["Maintain Summoned Geology Textbook [DNT]"] = {
418303,
},
["Igira's Watch Scene Complete [DNT]"] = {
418305,
},
["Recordar a Garrosh Grito Infernal"] = {
418306,
},
["¡Comanda lista!"] = {
418317,
442077,
442078,
1219198,
},
["La oscuridad y cómo arrojarla"] = {
418319,
},
["Cronosalva"] = {
418328,
418331,
418338,
},
["Triunfo de Gjalerbron"] = {
418329,
},
["Poderío del rey"] = {
418333,
},
["Ruinas de Ymiron"] = {
418335,
},
["Polvo somnoliento"] = {
418336,
425311,
},
["Martillo cronoforjado"] = {
418340,
},
["Menú épico D"] = {
418341,
},
["Cancel: Dream [DNT]"] = {
418342,
},
["[DNT] Fade Back"] = {
418343,
},
["[DNT] Transition to Party"] = {
418344,
},
["Pico Onírico"] = {
418351,
},
["Menú épico E"] = {
418352,
},
["Menú poco común D"] = {
418353,
},
["Menú poco común E"] = {
418354,
},
["Menú común D"] = {
418355,
},
["Menú común E"] = {
418356,
},
["Boffins"] = {
418357,
418416,
},
["Aprovechar la ventaja"] = {
418359,
418360,
418361,
},
["Flor mágica"] = {
418397,
422945,
},
["Rain Bubble Spawn [DNT]"] = {
418398,
},
["Invocando la lluvia"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["Limpieza D"] = {
418401,
432373,
},
["Favor de las Tierras de Fuego"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Salpicadura de burbujas"] = {
418405,
419086,
419130,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418409,
418994,
},
["Conducto verdeante"] = {
418410,
418523,
418562,
418579,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Luz de apuntado"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Entregar la nota"] = {
418422,
},
["Invocar diablillo potenciado"] = {
418425,
},
["Invocar manáfago potenciado"] = {
418426,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Limpieza E"] = {
418432,
432374,
},
["Crear tablilla"] = {
418446,
},
["Marra de relojería"] = {
418448,
},
["Tormenta vil potenciada"] = {
418453,
418455,
1279575,
},
["Traición dentada"] = {
418454,
},
["Evaluación"] = {
418456,
},
["Mordedura de las Sombras potenciada"] = {
418467,
},
["Aullido perturbador"] = {
418474,
},
["[DNT] Flame Dryad Aura"] = {
418475,
},
["Nutrición del Sueño"] = {
418478,
418482,
418484,
},
["Soltar trozo"] = {
418479,
},
["Drenar almas"] = {
418493,
418497,
418498,
},
["Llovizna ligera"] = {
418499,
},
["Incendio en la biblioteca"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Encarar objetivo de ídolo"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Astillas virulentas"] = {
418520,
418522,
},
["Salto de caos"] = {
418526,
418528,
418553,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Vísceras aplastantes"] = {
418531,
418532,
418533,
419134,
424344,
424456,
426976,
429346,
430477,
430479,
430482,
},
["Corteza explosiva"] = {
418534,
418535,
418536,
418537,
418538,
431579,
},
["Invocar terracechadores"] = {
418540,
418543,
},
["Teletransportándose al Vindicaar"] = {
418549,
419500,
423208,
},
["Tutorial - Major Find Area Trigger [DNT]"] = {
418551,
},
["Teleport to Krokuun [DNT]"] = {
418552,
419594,
},
["Tutorial - Excavation Started For Real Ping [DNT]"] = {
418556,
},
["19.º aniversario de WoW"] = {
418563,
},
["Semillas de corrupción"] = {
418564,
418565,
418574,
418575,
418586,
},
["Barrel Ride [DNT]"] = {
418567,
419264,
422468,
1219006,
1219008,
1219710,
1219718,
},
["Mitad temporal"] = {
418573,
418577,
},
["Inmolación de caos"] = {
418578,
418582,
},
["Cuarto y mitad temporal"] = {
418580,
418581,
},
["Metamorfosis - Copia de Alex S"] = {
418583,
},
["Transformándose"] = {
418584,
},
["Tajo de arena"] = {
418588,
},
["Riendas cuánticas"] = {
418593,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Babosa temporal"] = {
418602,
418603,
},
["Fuegos fatuos serviciales"] = {
418604,
418739,
418751,
418762,
422449,
427362,
427363,
427364,
430777,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Final ruinoso"] = {
418610,
419048,
419100,
419125,
422177,
429607,
429620,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
},
["Armadura vil potenciada"] = {
418616,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Devoción fanática"] = {
418621,
},
["Torbellino de mandíbulas"] = {
418622,
418623,
},
["Limpieza F"] = {
418626,
432375,
},
["Menú épico F"] = {
418627,
},
["Menú común F"] = {
418628,
},
["Menú poco común F"] = {
418629,
},
["Rebotatrueno del Pico Onírico"] = {
418630,
418631,
418633,
418638,
},
["Donar A"] = {
418634,
418646,
418648,
},
["Cancelar lanzamiento"] = {
418643,
},
["Dolencia de falla"] = {
418644,
1250953,
1252698,
1252699,
1252740,
1252908,
},
["Florcólera del Pico Onírico"] = {
418652,
},
["Barrera de zarzas renovada"] = {
418653,
},
["Zarzas carbonizadas"] = {
418655,
},
["Urracas del Pico Onírico"] = {
418656,
},
["Zarzas agostadoras"] = {
418657,
},
["Donar B"] = {
418660,
418661,
418662,
},
["Donar C"] = {
418663,
418664,
418665,
},
["Donar D"] = {
418666,
418669,
418672,
},
["Donar E"] = {
418667,
418670,
418673,
},
["Donar F"] = {
418668,
418671,
418674,
418675,
},
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Ruptura de límites"] = {
418683,
430839,
430849,
430861,
430929,
430932,
431133,
431134,
431138,
431139,
431144,
},
["Desplegar bombarderos enanos"] = {
418684,
419634,
419643,
},
["Ayudantes del Pico Onírico"] = {
418694,
418699,
},
["Montar en R'owch"] = {
418715,
},
["Unpause [DNT]"] = {
418721,
},
["Combat Phase - Enter [DNT]"] = {
418722,
432506,
1227660,
},
["Unpause Timer [DNT]"] = {
418723,
},
["Limpieza G"] = {
418724,
432376,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menú común G"] = {
418727,
},
["Donar G"] = {
418728,
418734,
418737,
},
["Menú poco común G"] = {
418729,
},
["Menú épico G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Rayo astillante"] = {
418733,
418735,
1281789,
},
["Fin de registro A"] = {
418741,
},
["Fin de registro B"] = {
418742,
},
["Fin de registro C"] = {
418743,
},
["Descubrimientos del Pico Onírico"] = {
418744,
},
["Fin de registro D"] = {
418745,
},
["Fin de registro E"] = {
418746,
},
["Fin de registro F"] = {
418747,
},
["Fin de registro G"] = {
418748,
},
["Fin de registro H"] = {
418749,
},
["Fin de registro I"] = {
418750,
},
["Fin de registro J"] = {
418752,
},
["Nana poderosa"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Bloqueador de polimorfia"] = {
418760,
},
["Caminante verde del Pico Onírico"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Limpieza H"] = {
418780,
432377,
},
["Limpieza I"] = {
418781,
432378,
},
["Limpieza J"] = {
418782,
432380,
},
["Menú poco común H"] = {
418785,
},
["Donar H"] = {
418788,
418800,
418801,
},
["Menú común H"] = {
418789,
},
["Lanzar hoja"] = {
418790,
418791,
418792,
},
["Encendida"] = {
418798,
},
["Menú épico H"] = {
418799,
},
["Defensor de la línea temporal verdadera"] = {
418806,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Lobos solitarios del Pico Onírico"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Autosuficiente"] = {
418813,
418814,
418834,
418838,
},
["Artefacto perdido en el tiempo"] = {
418815,
418832,
418840,
418959,
419114,
419187,
419188,
419189,
419190,
},
["[DNT] Teleport Race 001 - Repeatable"] = {
418817,
},
["[DNT] Teleport Race 002 - Repeatable"] = {
418818,
},
["[DNT] Teleport Race 003 - Repeatable"] = {
418819,
},
["[DNT] Teleport Race 004 - Repeatable"] = {
418820,
},
["[DNT] Teleport Race 005 - Repeatable"] = {
418821,
},
["[DNT] Delay Race Quit Teleport"] = {
418823,
},
["[DNT] Spellvis for Destroyed Spear"] = {
418825,
},
["Llevando las gafas de sol de Pedgi"] = {
418826,
},
["Menú poco común I"] = {
418839,
},
["Cazadores en manada del Pico Onírico"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["Capacete de belicista"] = {
418848,
},
["Toga de belicista"] = {
418849,
},
["Destripadora de belicista"] = {
418850,
},
["Bolsa de equipo de placas de belicista"] = {
418851,
},
["Bolsa de equipamiento de placas de belicista"] = {
418852,
},
["Bolsa de armaduras de placas de belicista"] = {
418853,
},
["Bombachos de belicista"] = {
418854,
},
["Bolsa de equipo de malla de belicista"] = {
418855,
},
["Bolsa de equipamiento de malla de belicista"] = {
418856,
},
["Bolsa de armaduras de malla de belicista"] = {
418858,
},
["Quijotes de belicista"] = {
418859,
},
["Musleras de belicista"] = {
418860,
},
["Leotardos de belicista"] = {
418861,
},
["Bolsa de trajes de cuero de belicista"] = {
418862,
},
["Bolsa de equipo de cuero de belicista"] = {
418863,
},
["Bolsa de equipamiento de cuero de belicista"] = {
418864,
},
["Bolsa de armaduras de cuero de belicista"] = {
418865,
},
["Cimera de belicista"] = {
418866,
},
["Gran yelmo de belicista"] = {
418867,
},
["Bolsa de equipo de tela de belicista"] = {
418868,
},
["Bolsa de equipamiento de tela de belicista"] = {
418869,
},
["Bolsa de armaduras de tela de belicista"] = {
418870,
},
["Malla de anillas de belicista"] = {
418871,
},
["Borgoñota de belicista"] = {
418872,
},
["Menú épico I"] = {
418873,
},
["Coraza de belicista"] = {
418874,
},
["Tabardo de la Plaga victorioso"] = {
418875,
},
["Pacificadora de Valhalas"] = {
418876,
},
["Tajacora de Valhalas"] = {
418877,
},
["Tabardo utópico"] = {
418878,
},
["Lápida alzada"] = {
418879,
},
["Brazo de Horror Desconocido"] = {
418880,
},
["Reloj de arena de los titanes"] = {
418881,
},
["Hoja corta de vigía de los titanes"] = {
418882,
},
["Correa de can de azufre"] = {
418883,
},
["Escudo de subyugador"] = {
418884,
},
["Sistema de cierre con bordes de acero"] = {
418885,
},
["Parásito Dentado"] = {
418886,
},
["Riendas del vencedor vinculado a la Plaga"] = {
418887,
},
["Riendas del grifo negro voraz"] = {
418888,
},
["Báculo tocado por la Peste"] = {
418889,
},
["Espaldares del señor del fuego"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Fragmento paracausal de Shalamayne"] = {
418895,
},
["Cañón de mano sobrecargado"] = {
418900,
},
["Mecahoja alimentada por el Orden"] = {
418901,
},
["Balista del norte"] = {
418903,
},
["Cercenadora de jingoísta"] = {
418906,
},
["Toga de jingoísta"] = {
418907,
},
["Bolsa de equipo de placas de jingoísta"] = {
418908,
},
["Bolsa de equipamiento de placas de jingoísta"] = {
418909,
},
["Bolsa de armaduras de placas de jingoísta"] = {
418910,
},
["Bombachos de jingoísta"] = {
418911,
},
["Bolsa de trajes de malla de jingoísta"] = {
418912,
},
["Bolsa de equipo de malla de jingoísta"] = {
418913,
},
["Bolsa de equipamiento de malla de jingoísta"] = {
418914,
},
["Bolsa de armaduras de malla de jingoísta"] = {
418915,
},
["Quijotes de jingoísta"] = {
418916,
},
["Musleras de jingoísta"] = {
418917,
},
["Leotardos de jingoísta"] = {
418918,
},
["Bolsa de equipo de cuero de jingoísta"] = {
418919,
},
["Bolsa de equipamiento de cuero de jingoísta"] = {
418920,
},
["Bolsa de armaduras de cuero de jingoísta"] = {
418921,
},
["Caperuza de jingoísta"] = {
418922,
},
["Cimera de jingoísta"] = {
418923,
},
["Gran yelmo de jingoísta"] = {
418924,
},
["Loriga de jingoísta"] = {
418925,
},
["Bolsa de equipo de tela de jingoísta"] = {
418926,
},
["Bolsa de equipamiento de tela de jingoísta"] = {
418927,
},
["Bolsa de armaduras de tela de jingoísta"] = {
418928,
},
["Borgoñota de jingoísta"] = {
418929,
},
["Coraza de jingoísta"] = {
418930,
},
["Su Mirada Enfocada"] = {
418932,
},
["Vara infernal"] = {
418933,
},
["Cuerno del lobo de guerra blanco"] = {
418934,
},
["Mazo herético"] = {
418935,
},
["Cercenadora de corazones"] = {
418936,
},
["Mano del Orden"] = {
418937,
},
["Gujascarcha"] = {
418940,
},
["Fragmentadora rebosavil"] = {
418942,
},
["Arma de asta imbuida de vileza"] = {
418943,
},
["Indumentaria: Armadura ceremonial de Valhalas"] = {
418944,
},
["Indumentaria: Ropas de dador de vida"] = {
418945,
},
["Indumentaria: Camisote de disciplina"] = {
418946,
},
["Indumentaria: Ropas decorosas"] = {
418947,
},
["Regulador de proyección de energía"] = {
418948,
},
["Cuchilla de energía"] = {
418949,
},
["Machacahuesos demoníaco"] = {
418951,
},
["Herramienta de retirada defectuosa"] = {
418952,
421659,
},
["Hoja maldita de la Plaga"] = {
418953,
},
["Garras de consunción"] = {
418954,
},
["Gran mazo marcado"] = {
418956,
},
["Gran hacha vientohueso"] = {
418957,
},
["Gran arco contagiado"] = {
418958,
},
["Invocar esquejes nocivos"] = {
418960,
},
["Menú común I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Dejar artefacto perdido en el tiempo"] = {
418965,
},
["Mentalidad de grupo"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menú poco común J"] = {
418979,
},
["Menú épico J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menú común J"] = {
418984,
},
["Persecución presta"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Transform into Adult Owlbear [DNT]"] = {
418989,
},
["Maldición de los hombres de mimbre"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Escudo de arena"] = {
418999,
},
["Grímpola de corredor bronce"] = {
419002,
},
["Amuleto con joyas de Combatiente verdeante"] = {
419004,
},
["Sello con joyas de Combatiente verdeante"] = {
419005,
},
["Máscara resistente de Combatiente verdeante"] = {
419006,
},
["Pechera resistente de Combatiente verdeante"] = {
419007,
},
["Calzas resistentes de Combatiente verdeante"] = {
419008,
},
["Hombreras resistentes de Combatiente verdeante"] = {
419009,
},
["Guantes resistentes de Combatiente verdeante"] = {
419010,
},
["Botas resistentes de Combatiente verdeante"] = {
419011,
},
["Cubremuñecas resistentes de Combatiente verdeante"] = {
419012,
},
["Cinturón resistente de Combatiente verdeante"] = {
419013,
},
["Capucha de adamantita de Combatiente verdeante"] = {
419014,
},
["Malla de anillas de adamantita de Combatiente verdeante"] = {
419015,
},
["Leotardos de adamantita de Combatiente verdeante"] = {
419016,
},
["Cubrehombros de adamantita de Combatiente verdeante"] = {
419017,
},
["Guanteletes de adamantita de Combatiente verdeante"] = {
419018,
},
["Botines de adamantita de Combatiente verdeante"] = {
419019,
},
["Puños de adamantita de Combatiente verdeante"] = {
419020,
},
["Faja de adamantita de Combatiente verdeante"] = {
419021,
},
["Capa de tela salvaje de Combatiente verdeante"] = {
419022,
},
["Guerrera de tela salvaje de Combatiente verdeante"] = {
419023,
},
["Botines de tela salvaje de Combatiente verdeante"] = {
419024,
},
["Guantes de tela salvaje de Combatiente verdeante"] = {
419025,
},
["Caperuza de tela salvaje de Combatiente verdeante"] = {
419026,
},
["Leotardos de tela salvaje de Combatiente verdeante"] = {
419027,
},
["Hombreras de tela salvaje de Combatiente verdeante"] = {
419028,
},
["Fajín de tela salvaje de Combatiente verdeante"] = {
419029,
},
["Braciles de tela salvaje de Combatiente verdeante"] = {
419030,
},
["Guardabrazos de draconio de Combatiente verdeante"] = {
419031,
},
["Coraza de draconio de Combatiente verdeante"] = {
419032,
},
["Guanteletes de draconio de Combatiente verdeante"] = {
419033,
},
["Grebas de draconio de Combatiente verdeante"] = {
419034,
},
["Yelmo de draconio de Combatiente verdeante"] = {
419035,
},
["Espaldares de draconio de Combatiente verdeante"] = {
419036,
},
["Escarpes de draconio de Combatiente verdeante"] = {
419037,
},
["Guardarrenes de draconio de Combatiente verdeante"] = {
419038,
},
["Medallón de Combatiente verdeante"] = {
419039,
},
["Insignia de prontitud de Combatiente verdeante"] = {
419040,
},
["Emblema de Combatiente verdeante"] = {
419041,
},
["Gafas de tela de Combatiente verdeante"] = {
419042,
},
["Gafas de cuero de Combatiente verdeante"] = {
419043,
},
["Gafas de malla de Combatiente verdeante"] = {
419044,
},
["Gafas de placas de Combatiente verdeante"] = {
419045,
},
["Fel Magic [DNT]"] = {
419049,
},
["Arenas restauradoras"] = {
419052,
420532,
},
["Veneno de magma"] = {
419054,
419056,
427052,
},
["Marca de Oman de Lord Pesadilla"] = {
419055,
},
["Fel Empowered [DNT]"] = {
419064,
},
["[DNT] To Headquarters"] = {
419065,
},
["Fel Channel Large [DNT]"] = {
419067,
},
["Cosmetic - Spit Water"] = {
419074,
},
["Decreto del Principal designado"] = {
419075,
},
["Defensores del Pico Onírico"] = {
419079,
419081,
419092,
419147,
419148,
419149,
419151,
},
["[DNT] - Area Trigger Spell"] = {
419083,
1219597,
1219720,
},
["Cancelar pose"] = {
419085,
},
["Consunción temporal"] = {
419087,
},
["[DNT] Grow Missile"] = {
419088,
},
["[DNT] Grow Aura"] = {
419090,
},
["Boss Cosmetic [DNT]"] = {
419093,
},
["Crystal Visual [DNT]"] = {
419096,
419366,
443807,
},
["Vencedor - Pose c"] = {
419098,
},
["Entrega la nota"] = {
419099,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Crescendo seráfico"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Frenazo silenciador"] = {
419116,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Descenso de la Llama"] = {
419123,
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Línea temporal en contracción"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Glorious Vanguard - Sound Only"] = {
419139,
},
["Cancel Hammer [DNT]"] = {
419141,
},
["[DNT] Generic Sound Squisher - NPC Combat Reducer"] = {
419143,
},
["Charge Visual [DNT]"] = {
419145,
},
["10.1.5 Secrets - Idol Secret 1 - Complete Spell"] = {
419146,
},
["Palabra de poder: mrglflurg"] = {
419150,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Fanatismo vil"] = {
419153,
},
["Trigger RTC [DNT]"] = {
419154,
419455,
431174,
432339,
1226884,
1227758,
1227940,
1227947,
1236509,
1255628,
},
["[DNT] Kill Credit: Moonwell Visited"] = {
419156,
},
["Grito de amonestación"] = {
419157,
},
["Choque planetario"] = {
419158,
419507,
419508,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Crear chispa de sueños"] = {
419168,
429179,
},
["Veneno agonizante"] = {
419169,
419173,
},
["Ember Visual [DNT]"] = {
419170,
},
["[DNT] Quantum Teleport: Location 002"] = {
419171,
},
["[DNT] Quantum Teleport: Location 003"] = {
419172,
},
["Tajo caótico"] = {
419174,
},
["Spawn Visual [DNT]"] = {
419175,
464206,
464302,
473217,
474074,
1232171,
1244053,
1251518,
},
["Despawn Visual [DNT]"] = {
419176,
},
["[DNT] Quantum Teleport: Location 001"] = {
419177,
},
["Sedas del culto sin nombre"] = {
419178,
},
["Inspiración valiente"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Susurros del Pico Onírico"] = {
419195,
},
["Enséñame"] = {
419197,
},
["Caminante de fuego fatuo"] = {
419198,
419222,
},
["[DNT] Area Trigger"] = {
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["Aliento profanador"] = {
419210,
419211,
455931,
455932,
1217646,
1217648,
},
["[DNT] Fel Corrupted Champion Name"] = {
419213,
},
["Desbloquear Guardería de Crías"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Destruyendo piedra de alma"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Uniforme de ónice de sangre"] = {
419220,
},
["Send Start Event [DNT]"] = {
419224,
},
["[DNT] No Laughing Matter Guardian - Suzannah"] = {
419225,
419226,
},
["Send Complete Event [DNT]"] = {
419227,
},
["¡Reanudar!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Modo de análisis"] = {
419234,
423560,
},
["Sobrecrecimiento del Pico Onírico"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Vientos oníricos"] = {
419239,
},
["Vapuleo vil"] = {
419241,
},
["Archivo de Azeroth"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Carpa valiente"] = {
419246,
},
["Arcana del sumo erudito"] = {
419249,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Burbuja valiente"] = {
419253,
419272,
419947,
419948,
419950,
419951,
420589,
},
["Resguardo de Ysera"] = {
419256,
},
["Hold Up Sword [DNT]"] = {
419257,
},
["Ysera's Ward - effect on invis bunny in temple [DNT]"] = {
419258,
},
["Ysera's Ward - effect on invis bunny in temple - FLOAT [DNT]"] = {
419260,
},
["Desgarro del jefe de guerra"] = {
419261,
419262,
},
["Nova horripilante"] = {
419263,
},
["Luz del León"] = {
419267,
419268,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Cronoestasis"] = {
419271,
},
["Inmolación solar"] = {
419274,
},
["Time Charge [DNT]"] = {
419276,
},
["[DNT] Ping!: Fight Me"] = {
419283,
},
["[DNT] Ping!: Ignore Me"] = {
419284,
},
["[DNT] Area Trigger: Fight Arko'narin"] = {
419285,
},
["Missile Trail [DNT]"] = {
419286,
},
["Brecha caótica"] = {
419289,
419292,
419370,
},
["Cronogolpe"] = {
419290,
419737,
420144,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["Taladro de fuego activo"] = {
419295,
419296,
},
["Penitencia definitiva"] = {
419305,
421256,
421354,
421434,
421453,
421543,
421544,
421602,
432154,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["[DNT] Marking: Change Display"] = {
419312,
},
["10.1.5 Secrets - Thinking Cap Tutorial - Complete Spell"] = {
419320,
},
["10.1.5 Secrets - Thinking Cap Secret 1 - Complete Spell"] = {
419321,
},
["10.1.5 Secrets - Torch Tutorial - Complete Spell"] = {
419322,
},
["10.1.5 Secrets - Torch Secret 1 - Complete Spell"] = {
419323,
},
["10.1.5 Secrets - Idol Tutorial - Complete Spell"] = {
419324,
},
["Entregar lista"] = {
419325,
},
["Cisma del Infinito"] = {
419327,
419328,
},
["Exhalación ardiente"] = {
419329,
},
["Ira de la Legión"] = {
419331,
419332,
419333,
419334,
419335,
419336,
1247004,
1247005,
1247006,
1247007,
1247008,
1272245,
},
["Baluarte del desorden"] = {
419337,
419338,
},
["Cisma radiante"] = {
419339,
},
["Aullavísceras, Poderío del Jefe de Guerra"] = {
419341,
},
["Residuos ígneos"] = {
419342,
},
["Montura espectral de Eve"] = {
419345,
},
["Exhalación bronce"] = {
419351,
},
["Name Override [DNT]"] = {
419353,
429841,
1223559,
1260578,
1263646,
1263650,
1297864,
1297868,
1299259,
1299260,
1299261,
1299262,
},
["Piedra vil quebradiza"] = {
419355,
},
["Destrucción infernal"] = {
419356,
419509,
},
["Treant Spawn Spell [DNT]"] = {
419359,
},
["[DNT]Ping Buri to Walk Away"] = {
419361,
},
["Teleport Out [DNT]"] = {
419365,
443334,
},
["Talismán de cuidasueños"] = {
419368,
420740,
420750,
420751,
420754,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Objetivo de carrera de jinete de dragones"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT] Ping!: Gotcha Back"] = {
419375,
},
["Sustitución de gafas"] = {
419376,
},
["[DNT]Vyranoth Appear FX"] = {
419377,
},
["Ping Gardener [DNT]"] = {
419382,
},
["[DNT] Player: Portal to Stormwind"] = {
419384,
},
["Supremacía en el aire"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Agostamiento infernal"] = {
419390,
},
["Arcane Explosion Visual"] = {
419391,
455438,
1244362,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Ocultar K"] = {
419397,
},
["Ocultar L"] = {
419398,
},
["Ocultar M"] = {
419399,
},
["Ocultar N"] = {
419400,
},
["Ocultar O"] = {
419401,
},
["Ocultar P"] = {
419402,
},
["Ocultar Q"] = {
419403,
},
["Ocultar R"] = {
419404,
},
["Ocultar S"] = {
419406,
},
["Ocultar T"] = {
419407,
},
["Cancelar ocultar K"] = {
419408,
},
["Fagor de la batalla"] = {
419413,
},
["Place Crystal [DNT]"] = {
419414,
},
["Cast on Ember [DNT]"] = {
419415,
},
["[DNT]Kill Credit Vyranoth Appear"] = {
419418,
},
["Dominio del Infinito"] = {
419421,
419423,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Represalia ígnea"] = {
419429,
419437,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Fuente de magma"] = {
419435,
419436,
419441,
419442,
419906,
420010,
420015,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["Radiancia bronce"] = {
419447,
},
["Radiancia del Infinito"] = {
419448,
421057,
},
["Calor de antorcha"] = {
419452,
},
["Enfrentarse a Odyn"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Mortificación de carne"] = {
419457,
419462,
419465,
419468,
419469,
419470,
419472,
428596,
},
["Coalescencia del Pico Onírico"] = {
419459,
430264,
},
["Option 1 [DNT]"] = {
419463,
},
["Option 2 [DNT]"] = {
419464,
},
["Option 3 [DNT]"] = {
419466,
},
["Fyrn"] = {
419467,
},
["Fragor de la batalla"] = {
419471,
},
["Represalias demoníacas"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Celada de placas cuánticas"] = {
419476,
},
["Celada de malla cuántica"] = {
419477,
},
["Celada de cuero cuántico"] = {
419478,
},
["Celada de tela cuántica"] = {
419479,
},
["Sobrehombros de placas cuánticas"] = {
419480,
},
["Sobrehombros de malla cuántica"] = {
419481,
},
["Sobrehombros de cuero cuántico"] = {
419482,
},
["Sobrehombros de tela cuántica"] = {
419483,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Baluarte de la Naturaleza"] = {
419485,
420906,
420926,
420953,
432326,
},
["Guantes de placas cuánticas"] = {
419486,
},
["Guantes de malla cuántica"] = {
419487,
},
["Guantes de cuero cuántico"] = {
419488,
},
["Guantes de tela cuántica"] = {
419489,
},
["Pechera de placas cuánticas"] = {
419490,
},
["Pechera de malla cuántica"] = {
419491,
},
["Pechera de cuero cuántico"] = {
419492,
},
["Pechera de tela cuántica"] = {
419493,
},
["Pantalones de placas cuánticas"] = {
419494,
},
["[DNT] Play Scene 02"] = {
419495,
},
["Pantalones de malla cuántica"] = {
419496,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Pantalones de cuero cuántico"] = {
419498,
},
["Pantalones de tela cuántica"] = {
419499,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["Quemadura diabólica"] = {
419510,
},
["Enlace temporal"] = {
419511,
419512,
},
["Erupción cronal"] = {
419516,
419517,
},
["Intro de SL"] = {
419518,
},
["Intro de DF"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
444992,
457884,
},
["Tiempo laxo"] = {
419523,
419524,
419526,
419527,
},
["Enredo purificador"] = {
419528,
419537,
419538,
419559,
419561,
},
["Capaespina del Pico Onírico"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["Sabor a infinité"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["Concha de magma"] = {
419546,
},
["Metronógrafo de Melly+++"] = {
419549,
},
["Create Melly's Metronographer+++ item [DNT]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["Remove Melly's Metronographer+++ item [DNT]"] = {
419557,
},
["¡Gatitos!"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Grrloc grlenorme"] = {
419567,
},
["Añadir anuncio"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Cantimplora"] = {
419583,
419662,
419698,
419699,
419819,
419830,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["Soldado de magma"] = {
419595,
},
["[DNT] Summon Whelp"] = {
419597,
419605,
419613,
419620,
419622,
},
["[DNT] Maintain Summon Whelp"] = {
419598,
419606,
419614,
419621,
419623,
},
["Animación de inactividad"] = {
419599,
},
["Abriendo portal"] = {
419600,
421205,
423825,
},
["Invocar volcán"] = {
419601,
},
["Guanteletes de rabioso"] = {
419607,
},
["[DNT] Generic: Blocker Aura"] = {
419608,
1226264,
},
["[DNT] Generic: Blocker Aura Cancel"] = {
419610,
},
["Transform into Cub Owlbear [DNT]"] = {
419612,
},
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["Escudo de llama de las Sombras"] = {
419626,
},
["[DNT] Show Energy UI"] = {
419628,
},
["Enfoque de maestro destructor"] = {
419633,
419640,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Canalización de Haz de Vacío"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Monasterio Escarlata de Antaño"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["La llave escarlata"] = {
419657,
},
["Tormenta de chispas"] = {
419663,
419665,
419668,
419669,
419709,
},
["Arrancando 90 s"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
},
["Explosión de sol"] = {
419675,
1256730,
},
["[DNT] Inside Light"] = {
419676,
},
["Maniquíes maravillosos"] = {
419682,
419683,
},
["Llamas nutrientes"] = {
419684,
419688,
419693,
},
["Bomba de ola de choque"] = {
419686,
419689,
419690,
419692,
419694,
1256550,
1256551,
1256552,
1256554,
},
["Attune Teleporter [DNT]"] = {
419687,
},
["[DNT] Gear Checker"] = {
419691,
},
["Equipamiento"] = {
419696,
419717,
},
["Cabeza"] = {
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Transformación de Vyranoth"] = {
419703,
419705,
419712,
419713,
},
["Invocar blongobomba"] = {
419714,
419721,
},
["Terreno alto"] = {
419715,
465420,
1256574,
},
["Indumentaria: Atuendo adicional de campeón renegado"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Teletransporte temporal al Bastión Nocturno"] = {
419720,
},
["Anillos de humo"] = {
419723,
},
["Abandonar gesta del Bastión Nocturno"] = {
419725,
},
["¡BlongoBUM!"] = {
419726,
},
["Default Stance"] = {
419729,
},
["Pollo encerrado"] = {
419730,
1257208,
1257777,
},
["Finalizar gesta del Bastión Nocturno"] = {
419733,
},
["Sortija incondicional"] = {
419734,
},
["Solín"] = {
419736,
1256746,
},
["Amuleto San'layn"] = {
419738,
},
["Sello de teúrgo"] = {
419739,
},
["Invocar elementales de vapor"] = {
419740,
},
["Plátano mítico"] = {
419741,
419831,
},
["Nube de vapor"] = {
419742,
419746,
419749,
419753,
419804,
419805,
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["Darse prisa"] = {
419748,
},
["Anomalía dimensional"] = {
419751,
419993,
419994,
419998,
419999,
420192,
},
["Munición armonizada"] = {
419755,
},
["Marcar a Nuo"] = {
419757,
},
["Sobrehombros"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Barrera de cáscaras"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Cosquilláculos"] = {
419768,
419772,
419777,
1257187,
1257188,
1257189,
1257215,
1257232,
},
["Mini Alaescarcha"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["Torso"] = {
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
},
["[DNT] Buff 1 - Add 10"] = {
419779,
},
["[DNT] Buff 1 - Add 50"] = {
419780,
},
["[DNT] Buff 1 - Add 100"] = {
419782,
},
["[DNT] Kill Cultist Cosmetic"] = {
419785,
},
["Balas rojas"] = {
419787,
419788,
},
["Torbellino de fuerza de vendaval"] = {
419789,
419791,
},
["[DNT]Big Banana Missile"] = {
419799,
419801,
419814,
},
["Mark Elemental with Frost [DNT]"] = {
419802,
},
["¡Comprobación de talla!"] = {
419806,
420177,
},
["Desastre de la moda"] = {
419807,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Indumentaria: Atavío de acólito del Infinito"] = {
419820,
421485,
421486,
421487,
},
["Fogata encendida"] = {
419822,
},
["Descarga de vapor"] = {
419823,
},
["Ping Vyranoth [DNT]"] = {
419825,
},
["Vyranoth Breath at Elemental [DNT]"] = {
419827,
},
["Vyranoth Ping Elemental [DNT]"] = {
419828,
},
["Llama ruinosa"] = {
419836,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Balas bronce"] = {
419848,
419850,
},
["Disparo imbuido: base"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Bebida de sorbos"] = {
419855,
},
["Bomba de teletransporte"] = {
419856,
419857,
419862,
419864,
},
["Disparo imbuido: rojo"] = {
419858,
},
["Disparo imbuido: negro"] = {
419859,
},
["Reparando pala"] = {
419860,
},
["Terremoto sísmico"] = {
419868,
419873,
419888,
419897,
},
["Reparar pala"] = {
419869,
},
["Carrera relámpago"] = {
419870,
419871,
461590,
},
["Llamas extintoras"] = {
419872,
420360,
},
["Clavando pala"] = {
419874,
419881,
},
["Sentencia de cruzado"] = {
419876,
},
["Aura de eco bronce"] = {
419878,
},
["Disparo imbuido"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Bomba fusionaequipo"] = {
419885,
419901,
419912,
419913,
419917,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Pieles de plátano"] = {
419893,
419896,
419898,
},
["Piel de plátano"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Jugador veterano"] = {
419907,
},
["¡Gira!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Llevando un fragmento de pedrusco"] = {
419914,
},
["Jugador veterano (breve)"] = {
419916,
},
["Lanzar fragmento de pedrusco"] = {
419918,
},
["Potenciación del Pico Onírico"] = {
419919,
419921,
},
["La tormenta"] = {
419920,
419923,
419924,
1256648,
1256649,
1256650,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["Interrumpir acción"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["Hacia Tyrhold"] = {
419937,
},
["Forma de reclamación"] = {
419938,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["¡Cuac!"] = {
419940,
420409,
424323,
1257209,
},
["Tajo alado"] = {
419952,
},
["Hojeando volumen"] = {
419955,
},
["Vinculación mental"] = {
419956,
},
["Clasificación de libros"] = {
419958,
419961,
419963,
419968,
},
["Hidrocañón"] = {
419960,
419962,
419964,
419976,
1257190,
1257191,
1257193,
1257195,
},
["Frozen [DNT]"] = {
419965,
},
["Disparo imbuido: bronce"] = {
419966,
},
["Colocando volumen"] = {
419967,
},
["Jugando"] = {
419974,
423134,
465639,
},
["El petardazo"] = {
419977,
},
["Entrega de suministros"] = {
419981,
419987,
419990,
420011,
420012,
420111,
1256643,
1256644,
1256645,
1256646,
1256647,
1256671,
},
["Discobomba"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["Cantidad de pegote"] = {
420001,
},
["Despojadora renegada"] = {
420008,
1256544,
},
["Chispas corruptoras"] = {
420009,
420136,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Jarra de traguitos"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Cohete cuádruple"] = {
420022,
420023,
420024,
420025,
1256651,
1256652,
1256653,
1256654,
},
["Tengo un cubo"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Platanazo"] = {
420033,
},
["Devorar jóvenes"] = {
420035,
420060,
},
["Equiparse con Fyr'alath"] = {
420036,
},
["Triturador nemoroso"] = {
420038,
},
["Furia del cuaquen"] = {
420039,
420093,
420109,
420112,
1257207,
1257212,
1257334,
1257335,
},
["Fragancias de las esporas"] = {
420046,
},
["Llenar el cubo"] = {
420048,
},
["Ungüento Cenarion"] = {
420050,
},
["Evisceración"] = {
420051,
},
["Disparo en eco"] = {
420055,
},
["Cordura menguante"] = {
420059,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medalla de conquista"] = {
420078,
432160,
455075,
471864,
471865,
1263647,
1317434,
},
["Checkpoint 2 Aura [DNT]"] = {
420080,
},
["Checkpoint 3 Aura [DNT]"] = {
420081,
},
["Checkpoint 4 Aura [DNT]"] = {
420082,
},
["Floración creciente"] = {
420085,
},
["Mano de expiación"] = {
420095,
},
["Hielamundos azur"] = {
420097,
},
["Encontrar yo perdido en el tiempo"] = {
420098,
},
["Sueño a medio formar"] = {
420105,
},
["Spawn Cosmetic"] = {
420106,
},
["Dominación susurrante"] = {
420110,
},
["¡Lanzar ropa!"] = {
420116,
420172,
420173,
420174,
},
["Difundiendo conocimiento"] = {
420118,
420325,
420327,
},
["Resalpicar"] = {
420121,
420175,
1256178,
1256179,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["Preparando comidas"] = {
420132,
},
["Regando la planta"] = {
420134,
420153,
},
["Entregando comida"] = {
420135,
420140,
435801,
},
["Una simple roca"] = {
420137,
},
["¡Entrega esa comida!"] = {
420139,
420272,
},
["Roca de importancia arqueológica"] = {
420143,
},
["Erupción de púas"] = {
420147,
420148,
420154,
1256772,
1256773,
1256775,
},
["Brillantez a la moda"] = {
420150,
},
["Regar la planta"] = {
420151,
},
["Fragmentos recogidos"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Acechador de transformación"] = {
420160,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Oleada emergente"] = {
420163,
420165,
420270,
},
["Energizar a Glorp"] = {
420166,
},
["Throw Rock [DNT]"] = {
420168,
},
["Tormenta de nieve furiosa"] = {
420169,
},
["Pegotón"] = {
420176,
1256193,
},
["[DNT] Flynn's Pistol"] = {
420178,
},
["Invento inestable"] = {
420185,
420186,
420191,
},
["Parasítico"] = {
420188,
420190,
},
["Anomalía en erupción"] = {
420189,
},
["Hostil"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
454196,
1216640,
1224565,
1259807,
1267042,
},
["[DNT] Spawn Script"] = {
420200,
},
["Aparición de parasíticos"] = {
420201,
},
["Toque anómalo"] = {
420202,
},
["Invocar cuenta atrás"] = {
420204,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
420215,
470796,
471715,
},
["Oscuridad reculante"] = {
420229,
},
["Llama solar"] = {
420238,
420239,
420240,
428673,
1253446,
},
["Fragmentos de estrella"] = {
420241,
422503,
424945,
1240204,
},
["Erupción de llama de las Sombras"] = {
420242,
420244,
420245,
429866,
},
["Vela"] = {
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["Luz de la vela"] = {
420250,
420256,
420296,
420307,
420316,
422807,
424714,
424721,
426125,
426866,
435270,
1217779,
},
["Cosecha de alaridos"] = {
420251,
},
["Comido"] = {
420261,
1271301,
},
["Cuencos vacíos"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Incubación antinatural"] = {
420267,
420279,
420336,
420569,
},
["Entrega de cuenco vacío"] = {
420268,
424547,
},
["Tyr restaurado"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Pasiva de chamán"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["Montar en Zarzabedul"] = {
420288,
420294,
},
["Tajo estático"] = {
420289,
},
["Ráfagas cortantes"] = {
420292,
420293,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Golpe de ceniza"] = {
420306,
},
["Conversation Arrival Delay [DNT]"] = {
420317,
},
["Push conversation [DNT]"] = {
420318,
430690,
1256796,
1262275,
1262276,
1284611,
1284612,
},
["[DNT] Hallow - Phase Check - Foci Three"] = {
420319,
},
["Propagando el fertilizante"] = {
420324,
420328,
},
["Goteo de ascuas"] = {
420326,
420331,
420332,
420339,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Reaparición periódica de enemigos"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["Espejo de humildad"] = {
420343,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["El espíritu Barbabronce"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Alaesquisto virulento"] = {
420356,
},
["Vestimentas de renacimiento de Crinceniza"] = {
420359,
},
["Bendición de renacimiento de Crinceniza"] = {
420361,
},
["Exoesqueleto de saronita enredado"] = {
420362,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["Armamento de saronita enredado"] = {
420365,
},
["Llamas de blasfemo de Nathreza"] = {
420366,
},
["Gujas de blasfemo de Nathreza"] = {
420367,
},
["Disfraz de vigía poseído"] = {
420368,
},
["Arsenal de vigía poseído"] = {
420369,
},
["Joyas de la llamada atrayente"] = {
420370,
},
["Instrumentos de la llamada atrayente"] = {
420371,
},
["Trofeos de campeón salvaje"] = {
420372,
},
["Agresión de campeón salvaje"] = {
420373,
},
["Reclamación corrosiva"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Salva de bellotas"] = {
420377,
420382,
420446,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
},
["Bola de hielo"] = {
420388,
420390,
420392,
420393,
420414,
420423,
},
["Raging Inferno Max A FX Test"] = {
420394,
},
["Max A FX Test Raging Inferno Radial"] = {
420395,
},
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["Putrefacción concentrada"] = {
420403,
},
["Max A Fx Test Raging Inferno Area Trigger No Decal"] = {
420404,
},
["Choque Abrasacola"] = {
420410,
420411,
420412,
420415,
420421,
420424,
420425,
421356,
421359,
421684,
428137,
428142,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Piedra de hogar terránea de habitante las profundidades"] = {
420418,
},
["Corte nimbo"] = {
420419,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Manifestar sombra"] = {
420428,
420430,
420478,
420480,
420485,
420487,
},
["Cerdabedul"] = {
420441,
426403,
},
["Aluvión glacial"] = {
420442,
420444,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Suelo corruptor"] = {
420457,
},
["Carámbano descendente"] = {
420468,
},
["Machaque de zarzas"] = {
420475,
420827,
422347,
422367,
422369,
},
["Maldición inefable"] = {
420488,
},
["[DNT] Missile"] = {
420489,
421585,
421586,
421588,
},
["Fisura excavadora"] = {
420490,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Sello retorcido"] = {
420492,
},
["Engendrar al Despiadado"] = {
420494,
},
["Defendiendo a los druidas"] = {
420496,
},
["Pisotón de anciano"] = {
420500,
},
["Llamas entrelazadas"] = {
420501,
},
["En burbuja"] = {
420503,
424675,
430912,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Llamarada rebosante"] = {
420509,
420528,
420533,
459937,
459938,
},
["Apuesta por el verde"] = {
420511,
},
["Runa de succión"] = {
420512,
420514,
},
["Anciano defensor"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Atavío del magister de batalla"] = {
420520,
},
["Encantamiento del magister de batalla"] = {
420521,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Látigo fiable"] = {
420530,
421285,
433627,
450443,
},
["Atacando a Tuercerraíces"] = {
420534,
},
["Encarnación: Lechúcico lunar"] = {
420540,
422080,
},
["Persecución agostadora"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Poder creciente del Sueño"] = {
420553,
},
["Inflorescencia"] = {
420557,
422615,
422819,
423195,
428112,
429087,
429127,
429150,
429178,
430524,
430525,
},
["Atacando a Cirrocanto"] = {
420559,
},
["Atacando a Ramañeja"] = {
420560,
},
["[DNT] Override Button"] = {
420562,
431694,
433685,
436795,
454571,
455217,
455372,
1235488,
1240538,
},
["[DNT] Collect Essence"] = {
420565,
},
["[DNT] Give 100 Stacks"] = {
420566,
},
["[DNT] Growth Beam on Soil"] = {
420567,
},
["[DNT] Shield Break"] = {
420568,
},
["Energización de Ja'serah"] = {
420573,
},
["Energía inicial de Ja'serah"] = {
420574,
461582,
},
["Tótem druídico"] = {
420578,
},
["Escudo perfecto"] = {
420579,
459279,
},
["Cultivo de fatalidad"] = {
420580,
421013,
421090,
421421,
422366,
422370,
426623,
426652,
427005,
},
["Succionar veneno"] = {
420581,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Botella de relámpagos"] = {
420585,
459274,
},
["Aura de relámpagos"] = {
420586,
},
["Objetivo del tótem druídico"] = {
420587,
},
["Misil de drenaje de tótem druídico"] = {
420591,
424761,
},
["Escamas del acaparador plateado"] = {
420596,
},
["Tesoro del acaparador plateado"] = {
420597,
},
["Camuflaje de guerrero zancacuerno"] = {
420598,
},
["Preferencia del guerrero zancacuerno"] = {
420599,
},
["Inminencia de ejecutor de Krag'wa"] = {
420600,
},
["Herramientas de ejecutor de Krag'wa"] = {
420601,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["Mordedura imbuida de vileza"] = {
420613,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Ceguera entrópica"] = {
420615,
},
["Bálsamo purificador"] = {
420616,
421380,
433620,
434854,
434855,
452552,
452566,
457730,
},
["Atracción esmeralda"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Cargaescamas"] = {
420624,
},
["Menú poco común K"] = {
420627,
},
["Menú épico K"] = {
420628,
},
["Menú común K"] = {
420629,
},
["Limpieza K"] = {
420631,
432379,
},
["[DNT] Time Rift Boss Kill Credit to Taplist"] = {
420632,
420635,
},
["[DNT] Time Rift Boss Kill Credit Cast Self"] = {
420633,
420634,
420636,
420637,
420638,
420639,
420640,
},
["Cancelar ocultar L"] = {
420641,
},
["Fin de registro L"] = {
420642,
},
["Fin de registro K"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Colocar notas de Eadward"] = {
420649,
},
["Poción de pícaro"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
420655,
},
["Trigger Treasure check"] = {
420658,
},
["Moldes inquietantes"] = {
420659,
420665,
420676,
420677,
420918,
420919,
420949,
422119,
426011,
},
["Flor nociva"] = {
420671,
420701,
420713,
420714,
420715,
420722,
422130,
426402,
429119,
},
["Continuo"] = {
420672,
420846,
420849,
421430,
421431,
421473,
422413,
423375,
423670,
425337,
428465,
428786,
428929,
428936,
},
["Vientos de tornado"] = {
420679,
420680,
},
["Flores nocivas"] = {
420690,
},
["Cera derretida"] = {
420691,
420959,
420963,
421067,
},
["Quemadura de vela"] = {
420694,
420894,
420913,
421152,
421153,
421156,
432059,
455881,
455884,
456263,
463576,
},
["Arrojar piqueta"] = {
420695,
421037,
421042,
421043,
421046,
},
["Lanzar Flama Oscura"] = {
420696,
421145,
421146,
421250,
453278,
},
["Entromorfo"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Resonancia entrópica"] = {
420700,
},
["Salir de las profundidades"] = {
420703,
420706,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
},
["Llamas solares"] = {
420712,
422693,
},
["[DNT] 10.2.0 Mount Unlock - Stage 3->4 Tracking Quest Timer"] = {
420717,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Scene Watch Complete"] = {
420720,
},
["[DNT] Teleport Near Horseman"] = {
420723,
420730,
},
["Fuego para ayudar a las sombras, sombras para ayudar al fuego"] = {
420724,
},
["Lanza de vainete"] = {
420727,
422631,
},
["Llamas consuntivas"] = {
420731,
463503,
463504,
},
["Pira inextinguible"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Hadas de fuego"] = {
420737,
},
["Carga inestable"] = {
420739,
464978,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["Summon Shandris"] = {
420747,
420748,
},
["[DNT] Summon Pet"] = {
420756,
427049,
427164,
427166,
},
["Limpieza L"] = {
420757,
432381,
},
["Borrascoso"] = {
420759,
},
["Polen de cuidasueños"] = {
420762,
},
["Menú común L"] = {
420763,
},
["Menú épico L"] = {
420764,
},
["Menú poco común L"] = {
420765,
},
["Llamar a un esporiélago"] = {
420777,
420778,
},
["Entrada de las profundidades"] = {
420779,
},
["Llegada a las profundidades"] = {
420780,
420786,
},
["Tormenta de magma"] = {
420782,
420788,
420789,
421754,
421757,
421759,
},
["Ataques poderosos"] = {
420792,
420793,
},
["Golpe lanzador"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Recuperando poder"] = {
420812,
},
["Furia de los kaldorei"] = {
420817,
},
["Influencia de Alamuerte"] = {
420821,
},
["Agenda de construcción: Colocar notas de Eadward"] = {
420824,
},
["Aliados en enjambre"] = {
420826,
420837,
420838,
420842,
420852,
},
["Machaque de puño arbóreo"] = {
420828,
424937,
},
["Espiral de llamas"] = {
420833,
421207,
421228,
421264,
421269,
421284,
421286,
421441,
421443,
422105,
423148,
424342,
424361,
424362,
424363,
424364,
},
["Trance onírico"] = {
420834,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Hechizo de la naturaleza (omni)"] = {
420836,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Engendrar dragón feérico"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Cambio insólito"] = {
420847,
433486,
447478,
447485,
447545,
456836,
},
["Llamar a un somnobúho"] = {
420851,
},
["Jabalina venenosa"] = {
420856,
420857,
420858,
420859,
},
["Llamar a Alexstrasza"] = {
420864,
},
["Extra Action Button [DNT]"] = {
420865,
438579,
468747,
1246108,
1264206,
1265525,
1266484,
1279229,
1286481,
},
["Alexstrasza Dragon Breath [DNT]"] = {
420869,
},
["Play Scene FBB [DNT]"] = {
420870,
},
["Cleanup After Cutscene FBB [DNT]"] = {
420871,
},
["Acobardamiento de antárbol"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["Pisotón volcánico"] = {
420881,
420888,
},
["Azote tambaleante"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Lluvia veridiana"] = {
420907,
420908,
420911,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Arrebato pulverizador"] = {
420921,
420925,
420942,
420945,
422570,
422581,
422752,
},
["Raíces reptantes"] = {
420923,
420924,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Inundación de las Tierras de Fuego"] = {
420929,
420930,
420933,
420934,
420952,
421047,
421049,
421142,
422096,
},
["Trozo de cera"] = {
420932,
456441,
},
["[DNT] Nymue Effects"] = {
420936,
},
["Tromba despiadada"] = {
420937,
421016,
421018,
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["Impacto atronador"] = {
420966,
},
["Crecimiento en oleada"] = {
420971,
420977,
423858,
424481,
424598,
425357,
429829,
429983,
430099,
430102,
430284,
},
["[DNT] Spawn Fearful Shade"] = {
420972,
420973,
},
["[DNT] Hallow - Phase Check - Fearful Crusader"] = {
420974,
},
["[DNT] Wisp Visibility"] = {
420980,
},
["In Tunnel [DNT]"] = {
420981,
},
["[DNT] Spawn Deception Shade"] = {
420982,
420983,
},
["[DNT] Hallow - Phase Check - Dathrohan"] = {
420984,
},
["[DNT] Spawn Guilt Shade"] = {
420985,
420987,
},
["[DNT] Hallow - Phase Check - Suzannah"] = {
420986,
},
["[DNT] 10.2 Legendary - Push Quest Starter"] = {
420991,
},
["[DNT] Summon Snaggle 1"] = {
420992,
},
["Ping Bunny [DNT]"] = {
420995,
422399,
424386,
},
["Agenda de construcción: Continuación de las notas de Eadward"] = {
420996,
420997,
421034,
421362,
421363,
421422,
421709,
},
["Exit Scenario [DNT]"] = {
420999,
427334,
},
["Flames [DNT]"] = {
421000,
421002,
421004,
},
["Flag Breadcrumb [DNT]"] = {
421003,
},
["Rabieta de cascarrabias"] = {
421006,
421015,
421017,
421052,
421055,
421059,
421061,
421902,
},
["Sin poder"] = {
421009,
1228290,
},
["Garras agonizantes"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Empujar cubo"] = {
421028,
},
["Canción del dragón"] = {
421029,
421031,
421236,
421252,
421261,
423036,
426956,
427097,
427098,
},
["Llenando el cubo"] = {
421030,
},
["Desenlace cautivador"] = {
421032,
423488,
},
["Cubo lleno"] = {
421033,
},
["Canalizar haz de Naturaleza"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Carbón astillador"] = {
421045,
421064,
421350,
421427,
425957,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
},
["Hojas kaldorei de tradicionalista"] = {
421070,
},
["Channeling Fire From [DNT]"] = {
421073,
},
["[DNT] Kill Credit: Alexstrasza Nozdormu and Tyr"] = {
421074,
},
["[DNT] Summon Snaggle 2"] = {
421075,
},
["[DNT] Summon Snaggle 3"] = {
421076,
},
["[DNT] Dryad Daughter Spawn"] = {
421077,
},
["Hervor infernal"] = {
421082,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Invocar disco titánico"] = {
421085,
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["Recuperación de artefactos eredar"] = {
421107,
},
["[DNT] Kill Credit: Speak to Tyr"] = {
421111,
421313,
},
["Ping Elemental for VO [DNT]"] = {
421112,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Donar I"] = {
421124,
421125,
421126,
},
["Figurine Color (DNT)"] = {
421128,
},
["Donar J"] = {
421129,
421130,
421132,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Proc (ataque)"] = {
421133,
},
["[DND] Proc (Kill)"] = {
421134,
},
["[DND] Transmurked"] = {
421135,
},
["[DND] Proc Kill VFX"] = {
421137,
},
["Donar K"] = {
421139,
421144,
421157,
},
["Piedra de hogar de Medivh"] = {
421147,
},
["Donar L"] = {
421150,
421151,
421154,
},
["Transombrado"] = {
421158,
425176,
},
["[DNT] Kill Credit: Speak to Travard"] = {
421160,
},
["[DND] Face 01"] = {
421161,
},
["[DND] Face 02"] = {
421165,
},
["[DND] Eye 01"] = {
421167,
},
["Menú poco común M"] = {
421168,
},
["Menú épico M"] = {
421169,
},
["Menú común M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["Amapola burbuja desmesurada"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["Hechizo de sequedad"] = {
421182,
},
["[DNT] Clear All"] = {
421184,
422663,
429470,
435279,
},
["Limpieza M"] = {
421186,
432382,
},
["Fin de registro M"] = {
421187,
},
["Cancelar ocultar M"] = {
421193,
},
["Donar M"] = {
421194,
421195,
421198,
},
["[DND] Head 02"] = {
421196,
},
["[DND] Head 03"] = {
421199,
},
["[DND] Head 04"] = {
421200,
},
["[DND] Head 05"] = {
421201,
},
["[DND] Head 06"] = {
421202,
},
["[DND] Head 07"] = {
421203,
},
["[DNT] Fireball Cosmetic Aura"] = {
421204,
},
["[DNT] Firestorm Cosmetic Aura"] = {
421206,
},
["[DND] Head 08"] = {
421208,
},
["[DND] Head 09"] = {
421209,
},
["[DNT] Surging Bloom"] = {
421210,
},
["[DND] Head 10"] = {
421211,
},
["[DND] Head 11"] = {
421212,
},
["[DND] Head 12"] = {
421214,
},
["[DND] Head 13"] = {
421215,
},
["[DNT] Summon Clone"] = {
421217,
427302,
429720,
448595,
},
["[DNT] RC Mirror"] = {
421219,
427308,
429719,
448596,
1243498,
},
["Backup Krokuun Teleport [DNT]"] = {
421220,
},
["[DNT] Bubble Target Aura"] = {
421222,
},
["Fiery Ancient - Test Create Root"] = {
421223,
},
["Lumbreflor desmesurada"] = {
421224,
},
["Trazar el circuito"] = {
421225,
},
["Saxifraga desmesurada"] = {
421226,
},
["Pino retorcido desmesurado"] = {
421227,
},
["Anillo de carreras"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["Colocando paquete de ayuda"] = {
421234,
},
["Corredor de circuitos"] = {
421235,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Trazador de circuitos"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Depósito de serevita viviente"] = {
421244,
},
["Rugido soñoliento"] = {
421245,
421260,
},
["[DND] Head 15"] = {
421246,
},
["Depósito de draconio viviente"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["Llave de los titanes de Tyr"] = {
421255,
},
["[DND] Back 02"] = {
421257,
},
["[DND] Back 03"] = {
421258,
},
["[DND] Eye 06"] = {
421259,
},
["[DNT]Clues Kill Credit"] = {
421263,
},
["[DND] Eye 07"] = {
421265,
},
["[DND] Eye 08"] = {
421266,
},
["[DND] Back 04"] = {
421267,
},
["[DND] Back 05"] = {
421272,
},
["[DND] Back 06"] = {
421273,
},
["Piqueta de Flama Oscura"] = {
421274,
421277,
421282,
421283,
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Dejar de buscar suelo ardiente"] = {
421278,
},
["Somnolencia vulnerable"] = {
421279,
},
["[DND] Eye 13"] = {
421287,
},
["[DND] Eye 14"] = {
421288,
},
["Cancel Scene [DNT]"] = {
421290,
1221431,
1266121,
},
["Scene Credit [DNT]"] = {
421291,
426324,
433275,
433527,
440711,
460652,
463951,
471032,
1224984,
1266498,
},
["Matorral constrictor"] = {
421292,
421298,
421337,
},
["[DND] Face 03"] = {
421293,
},
["[DND] Face 04"] = {
421294,
},
["[DND] Face 05"] = {
421296,
},
["[DND] Face 06"] = {
421297,
},
["[DND] Face 07"] = {
421301,
},
["[DND] Face 08"] = {
421307,
},
["[DND] Face 09"] = {
421308,
},
["Excavate Dragon Bones [DNT]"] = {
421309,
},
["Carga de la Guardia de Tyr"] = {
421314,
},
["Explosión de humo ardiente"] = {
421318,
421591,
429973,
},
["Tierra cinérea"] = {
421319,
421320,
421834,
423690,
423691,
},
["Mariposa"] = {
421321,
},
["Pavesa abrasadora"] = {
421323,
421324,
421407,
421409,
},
["Llamada cinérea"] = {
421325,
421950,
421951,
422461,
},
["Destello ígneo"] = {
421326,
421456,
421461,
421462,
421467,
427299,
427319,
},
["Parte izquierda"] = {
421330,
425611,
},
["Parte derecha"] = {
421331,
425612,
},
["Armamento despierto"] = {
421340,
421341,
},
["Marca de condenación"] = {
421343,
421429,
421450,
422048,
427969,
428036,
},
["Channeling Fire Missiles - Pylon 1 [ DNT]"] = {
421345,
},
["Destroy Communicator [DNT]"] = {
421349,
421353,
},
["[DNT] Check for Dragon"] = {
421358,
},
["Decoración atrapada en el tiempo"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Reliquia de Uldum"] = {
421376,
449326,
461281,
462761,
464467,
464802,
},
["Treinta metros de cuerda"] = {
421378,
423419,
433621,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Huevo épico de Brann"] = {
421382,
432647,
432648,
433907,
},
["Ráfaga de agua"] = {
421383,
},
["Correa de mono"] = {
421387,
433402,
463413,
},
["Suministros de emergencia"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Arnés de batalla de Gryphadin"] = {
421397,
433428,
433603,
},
["Burbujas de agua"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Recoger fruta"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Mandíbulas de sable"] = {
421432,
},
["Fel Beam [DNT]"] = {
421435,
},
["Listo2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Bendición de Mylune"] = {
421446,
},
["Marcado por la llama"] = {
421454,
},
["Recalentado"] = {
421455,
421515,
425372,
425382,
429280,
430677,
},
["Recuerdo del fin de Ysera"] = {
421457,
},
["Recuerdo del rechazo del obsequio"] = {
421458,
},
["Recuerdo del reino del tormento"] = {
421459,
},
["Recuerdo del trato de Bwonsamdi"] = {
421460,
},
["Encerrado en ceniza"] = {
421463,
426739,
426743,
426746,
426777,
426781,
427306,
427529,
427530,
427531,
427535,
427536,
427538,
427539,
427541,
427542,
427543,
},
["Recuerdo de Revendreth"] = {
421464,
},
["Recuerdo de Ardenweald"] = {
421465,
},
["Recuerdo de Raszageth y Alexstrasza"] = {
421466,
},
["Recuerdo de los secretos del confín"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Flor de barrera"] = {
421474,
423369,
429762,
},
["Probabilidad de invocar"] = {
421481,
421578,
},
["Espectro perturbado"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["Burbujas"] = {
421484,
},
["Trabajar"] = {
421496,
421499,
425779,
1260503,
1286545,
1303769,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Cancelar tirar de cuerda A"] = {
421511,
},
["Tirando de cuerda A"] = {
421512,
},
["Maggzito"] = {
421516,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["Tirando de cuerda B"] = {
421520,
},
["Cancelar tirar de cuerda"] = {
421521,
},
["Suelo humeante"] = {
421527,
421532,
425604,
427999,
},
["Transition Info Dummy"] = {
421528,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["Tirando de cuerda C"] = {
421542,
},
["Tirando de cuerda D"] = {
421546,
},
["Tirando de cuerda E"] = {
421547,
},
["Tirando de cuerda F"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Observar la ceremonia"] = {
421556,
421573,
},
["Barrera milagrosa"] = {
421557,
421676,
},
["Coagulación de sueños"] = {
421562,
},
["Portal de los Primalistas"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["Asfixia humeante"] = {
421594,
423787,
423807,
423814,
423834,
423838,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Vial de agua de la Poza de la Luna"] = {
421601,
421612,
422282,
422283,
422298,
422299,
422314,
422315,
426003,
426004,
},
["Encarnación: Búho de la Llama"] = {
421603,
425582,
427654,
},
["Participación en Fragor de la batalla"] = {
421604,
},
["Victoria en Fragor de la batalla"] = {
421605,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Regurgitar volcánico"] = {
421613,
421614,
421615,
421616,
421847,
421848,
421849,
},
["Cenizas de Flama Oscura"] = {
421622,
},
["Tromba prendemechas"] = {
421627,
421631,
421637,
421638,
421817,
422759,
},
["[DNT]Lord Banehollow Healing Increase"] = {
421629,
},
["¿Recolectar hierbas...?"] = {
421632,
421818,
422040,
422042,
422043,
422044,
422045,
422046,
},
["[DNT]Frost Ground State"] = {
421634,
},
["Copa de Kalimdor"] = {
421640,
},
["Marca de Brasaescara"] = {
421643,
},
["Cervecasco"] = {
421645,
},
["Cera maldita"] = {
421648,
421653,
422079,
422087,
422088,
},
["Sombrero: DS"] = {
421649,
},
["Sombrero: VD"] = {
421650,
},
["Sombrero: PD"] = {
421651,
},
["Sombrero: RD"] = {
421652,
},
["Viento poderoso"] = {
421654,
},
["Turbulencia enorme"] = {
421655,
},
["Herida cauterizante"] = {
421656,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Tributo del enviado"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Llamavela atrayente"] = {
421664,
421816,
421842,
421844,
422162,
422163,
423039,
423693,
460839,
},
["Revientarrocas"] = {
421665,
422245,
422246,
},
["Indumentaria: Adorno de protector kaldorei"] = {
421666,
},
["Encender"] = {
421668,
},
["Sombrero de sol de arqueólogo"] = {
421670,
421673,
},
["Furia de serpiente"] = {
421671,
421672,
},
["Vértebras ardientes"] = {
421674,
421675,
},
["Colocando disco"] = {
421677,
},
["Debatir el segundo plan"] = {
421678,
},
["Moldear Pico Onírico"] = {
421679,
422680,
},
["Fuga temporal de Elisande"] = {
421680,
},
["Agenda de construcción: Bandeja de fiesta portátil"] = {
421681,
},
["[DNT] Dummy Nuke"] = {
421682,
458682,
},
["[DNT] World Quest Unlock"] = {
421687,
},
["[DNT] \"The Voice of Thunder\" Backup Credit"] = {
421690,
},
["Espíritu de coordinación"] = {
421691,
},
["Grifo de tormenta de arenero"] = {
421692,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Cólera de serpiente"] = {
421702,
421703,
421705,
},
["[ph] Root Fire Explosion"] = {
421704,
},
["Consejo Esmeralda"] = {
421713,
421748,
},
["Amirdrassil arde"] = {
421741,
425231,
425232,
429870,
429871,
429872,
},
["Vómito de magma volátil"] = {
421746,
421747,
421749,
},
["Analizando disco"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["[DNT] Speed Boost"] = {
421752,
425145,
1217502,
1241902,
1241903,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel Analysis"] = {
421768,
},
["Dummy Ping [DNT]"] = {
421769,
433147,
433235,
464855,
465287,
465351,
466682,
1224568,
1227141,
1246716,
1256740,
1281435,
},
["Ha recibido cuidados recientemente"] = {
421771,
},
["[DNT] Ceremony: Create Trigger Aura"] = {
421774,
},
["Flema brillante"] = {
421777,
421778,
},
["Con los loa"] = {
421781,
},
["Idioma terráneo"] = {
421782,
},
["Fauna enloquecida"] = {
421784,
},
["Subyugación de llama de las Sombras"] = {
421785,
424916,
425257,
},
["Suelo seguro"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Viajar con Lukou"] = {
421812,
431852,
432568,
432642,
432643,
432829,
432830,
432831,
432835,
447265,
447457,
},
["[DNT]Defector Camp Ping Vyranoth and Buri"] = {
421813,
},
["Onda de agua"] = {
421814,
},
["¡Sobrecalentado!"] = {
421819,
},
["Arsenal: alijo de armas cósmicas"] = {
421823,
},
["Arbustos"] = {
421837,
421877,
},
["Floración emergente"] = {
421838,
},
["Agonía desarraigada"] = {
421840,
424734,
425083,
430324,
},
["Regadera encantada"] = {
421843,
},
["Carga galopante"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Fragor de la batalla - Equipo morado"] = {
421854,
},
["Fragor de la batalla - Equipo dorado"] = {
421855,
},
["[Test] Guardian Summon Dismiss"] = {
421856,
},
["Esencia prendida"] = {
421858,
421859,
},
["Viaja a Bambala"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Fragor de la batalla - Iniciar mecánico"] = {
421872,
},
["Guerrilla kóbold"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
445629,
},
["Nightmare [DNT]"] = {
421878,
},
["Cancel Cast on Rider [DNT]"] = {
421880,
},
["Crystal Spawns [DNT]"] = {
421881,
},
["Crystal Despawns [DNT]"] = {
421882,
},
["Vendaval esmeralda"] = {
421884,
426511,
},
["Lilian guardian trigger"] = {
421885,
},
["Manantiales burbujeantes"] = {
421888,
421893,
421897,
},
["Cristal de enfoque de los titanes"] = {
421889,
},
["Hand Fel [DNT]"] = {
421890,
},
["Llave de bloqueo de los titanes"] = {
421891,
},
["Cubo de energía de los titanes"] = {
421892,
},
["Condensador de los titanes grande"] = {
421894,
},
["Cosmetic - Path of Cenarius"] = {
421896,
},
["Pestilencia llameante"] = {
421898,
421956,
421960,
421962,
425366,
425506,
427163,
427165,
429982,
},
["Viajar a Zul'Gurub"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Soplo extintor"] = {
421910,
422407,
422480,
422700,
423080,
423573,
429113,
1218321,
},
["Burbujas persistentes"] = {
421911,
427707,
461106,
},
["Overgrown Hochenblume Visual"] = {
421917,
},
["Overgrown Saxifrage Visual"] = {
421918,
},
["Overgrown Writhebark Visual"] = {
421919,
},
["Disfraz de Merithra totalmente auténtico"] = {
421920,
},
["Crystal Trail [DNT]"] = {
421921,
},
["Cancel Convos [DNT]"] = {
421926,
471037,
1221792,
},
["Viajar a las Islas del Eco"] = {
421927,
},
["Pluma agostadora"] = {
421928,
421929,
424053,
424054,
424138,
},
["Nube agostadora"] = {
421930,
421939,
424052,
},
["Árbol llameante"] = {
421933,
422324,
422325,
424089,
},
["Orbes de llama de las Sombras"] = {
421937,
430417,
},
["Llama de las Sombras condensada"] = {
421940,
425485,
429931,
429933,
431975,
},
["Orbe de llama de las Sombras"] = {
421942,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["[DNT]Create Edge"] = {
421945,
},
["[DNT]Create Flame Walls"] = {
421946,
},
["Aiding the Accord - Dreamsurge - Quest Complete [DNT]"] = {
421947,
},
["Marcar dragón"] = {
421949,
},
["¡Flama Oscura!"] = {
421953,
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Invocar a Yvelyn"] = {
421959,
421963,
},
["[DNT] Forcecast Resolve"] = {
421964,
},
["Ride Mole Cosmetic Aura"] = {
421966,
},
["[DNT] Aura Removed"] = {
421967,
},
["Salpicadura cáustica"] = {
421975,
421976,
421979,
},
["Llama fatal"] = {
421978,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Flor corrupta"] = {
421981,
421986,
},
["Explosión de la naturaleza"] = {
421982,
421985,
422078,
},
["Llama de las Sombras enfocada"] = {
421984,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Ofrenda de venganza osuna"] = {
421990,
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Represalia osuna"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar de Ceniza"] = {
421998,
},
["Medidor cervecero"] = {
421999,
},
["Recuerdo de la Batalla por Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Recuerdo del enfrentamiento entre Thrall y Garrosh"] = {
422004,
},
["Recuerdo del final de la Costa Abrupta (Alianza)"] = {
422005,
},
["Recuerdo del final de la Costa Abrupta (Horda)"] = {
422006,
},
["Recuerdo del final de Antorus"] = {
422007,
},
["Poner sombrero sigilosamente"] = {
422008,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Recuerdo del terror de Costa Oscura"] = {
422010,
},
["Recuerdo de juicio"] = {
422011,
},
["Recuerdo de Visiones de N'Zoth"] = {
422014,
},
["Furia de Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Tierra agostada por las sombras"] = {
422023,
},
["Espíritus de los kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["[DNT] Cover"] = {
422025,
431397,
434748,
462295,
1241897,
1260048,
1282093,
1282122,
1282126,
1282154,
1282834,
1288591,
1289648,
1306717,
1306718,
},
["Grito de tortura"] = {
422026,
},
["Transmisión"] = {
422027,
427846,
431488,
},
["Fallecimiento"] = {
422030,
427645,
427646,
},
["Rabia interior"] = {
422033,
},
["Aplicar aura: Transportar cofre"] = {
422035,
},
["Espíritu del Sueño angustiado"] = {
422036,
},
["Tajo de llama de las Sombras"] = {
422039,
424791,
429753,
451241,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Aplicar aura: Transportar cofre (oculto)"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Espinas de sombras"] = {
422053,
422464,
422466,
},
["Volcoross"] = {
422056,
},
["Portador del caos"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Iniciador de teleportal"] = {
422059,
},
["Carga de tejedora"] = {
422066,
426519,
427721,
427722,
},
["Transformación de Yvelyn"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["Sorbete de aguardiente sin azúcar"] = {
422075,
},
["Esqueje humeante"] = {
422081,
422083,
426566,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["Mar hirviente"] = {
422085,
422086,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["Flora violenta"] = {
422102,
422136,
423856,
423857,
423864,
424329,
424477,
424936,
424940,
},
["Crisol de la serpiente"] = {
422104,
423759,
424102,
429278,
430358,
432363,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Perseguido por la pesadilla"] = {
422108,
422109,
},
["Infernapocalipsis"] = {
422110,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Encarnación: Árbol de llamas"] = {
422115,
422120,
},
["Aluvión de llamas"] = {
422117,
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Bajo la maldición de Mueh'zala"] = {
422124,
},
["Ayudante de camino"] = {
422126,
},
["[DNT] Mod Phase Shift"] = {
422127,
453045,
464644,
},
["Romuul Working [DNT]"] = {
422128,
},
["Living Serevite Visual"] = {
422129,
},
["[DNT] Spriggan Reveal"] = {
422132,
},
["¿Minería...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Belor'relos, invocador del sol"] = {
422141,
},
["Reclutar a un elemental"] = {
422145,
422236,
},
["Remolino solar"] = {
422146,
425417,
},
["Reparar los fuelles"] = {
422148,
},
["[DND] Proc Kill Summon"] = {
422149,
},
["[DNT] Private Conversation"] = {
422151,
422214,
422239,
422240,
459564,
459807,
460028,
},
["[DND] Clean Up"] = {
422155,
},
["Living Draconium Visual"] = {
422160,
},
["Depositando ingrediente"] = {
422164,
422418,
422431,
422433,
422434,
422435,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Despareciendo"] = {
422168,
},
["¡Rgl! ¡Rgl!"] = {
422170,
},
["Semilla de la vida"] = {
422173,
422184,
426389,
426393,
426394,
426399,
426441,
426517,
426536,
426696,
},
["Assistant Archaeologist Name Override [DNT]"] = {
422180,
},
["Coger semilla"] = {
422181,
422456,
426543,
},
["¡Abrumado por la responsabilidad!"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
},
["Teletransportal"] = {
422197,
422198,
422199,
422200,
422201,
422202,
422203,
422204,
422205,
422206,
422207,
422208,
422209,
422210,
422211,
422212,
422258,
},
["Talthonei Susurroceniza"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Atrezo - Gafas"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Molde de arma"] = {
422226,
},
["Oleada de llama de las Sombras"] = {
422227,
422228,
422229,
},
["Machaque cristalino"] = {
422233,
},
["Kill Credit: Forging 3"] = {
422235,
},
["Kill Credit: Forging 2"] = {
422237,
},
["Kill Credit: Forging 1"] = {
422238,
},
["Corte de cincel"] = {
422241,
},
["Añadir bolitas rojas polvorientas"] = {
422248,
422252,
},
["Teleportal experimental"] = {
422251,
422253,
},
["Añadir flujo ígneo"] = {
422254,
422255,
},
["Cosmetic - Holding Relic"] = {
422256,
},
["[DND] Player got a kill"] = {
422257,
},
["[DNT] Completion: Lysander Leaves"] = {
422259,
},
["[DNT] Don't Tread on Me"] = {
422262,
},
["Impacto de llama de las Sombras"] = {
422264,
},
["Raíces ardientes"] = {
422276,
422320,
422321,
422322,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Piedra de hogar de la Llama"] = {
422284,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Sobrecargar hierba desmesurada"] = {
422293,
},
["Vehículo de masa - Montura"] = {
422296,
},
["Bandolera de cuchillas retorcidas"] = {
422297,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Espíritu del Sueño enfadado"] = {
422301,
},
["Hoja hundida"] = {
422303,
},
["Sujetando una naranjarraíz"] = {
422304,
422391,
},
["Vehículo de masa - Montura forzosa"] = {
422307,
},
["[DNT] Clean Up"] = {
422309,
422311,
1285468,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Champiñón llameante"] = {
422323,
423260,
423264,
424576,
424577,
424578,
424662,
},
["Guía de Erden"] = {
422326,
423317,
},
["Guía de Lydiara"] = {
422327,
424303,
},
["Guía de Shalasar"] = {
422328,
424317,
},
["Despejar auras de maestro artesano"] = {
422329,
},
["Empuñadura de esporas brillantes de Erden"] = {
422330,
},
["Chispa de ignición"] = {
422331,
422332,
},
["Guía de Erden - Eliminar"] = {
422335,
},
["Guía de Shalasar - Eliminar"] = {
422336,
},
["Runa de vínculo de Lydiara"] = {
422337,
},
["Vitela sófica de Shalasar"] = {
422338,
},
["Guía de Lydiara - Eliminar"] = {
422340,
},
["[DNT] Conversation: Start 001"] = {
422341,
},
["[DNT] Conversation: Start 002"] = {
422342,
},
["[DNT] Conversation: Start 003"] = {
422343,
},
["[DNT] Conversation: Start 004"] = {
422344,
},
["[DNT] Conversation: Start 005"] = {
422345,
},
["[DNT] Conversation: Start 006"] = {
422346,
},
["Tormenta de furia"] = {
422352,
443725,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Latigazo dracónico"] = {
422365,
},
["Descanso de la Luna"] = {
422371,
424424,
},
["Atusarte"] = {
422372,
423225,
},
["Marga tóxica"] = {
422373,
424970,
},
["Dragón feérico"] = {
422374,
},
["Descarga feérica"] = {
422375,
},
["Marca de Vyranoth"] = {
422377,
},
["Acometida de esporas"] = {
422379,
},
["[DNT] Fearful Shade Conversation"] = {
422383,
},
["Cancel Stealth [DNT]"] = {
422384,
},
["[DNT] Deception Shade Conversation"] = {
422385,
},
["[DNT] Guilt Shade Conversation"] = {
422386,
},
["Raíces cinéreas"] = {
422389,
422451,
422452,
422459,
},
["Oscuridad agobiante"] = {
422393,
449217,
1286944,
1286947,
1286954,
1286955,
1286958,
1300247,
1302949,
1302951,
1303165,
1303392,
1310730,
},
["Corromper llama"] = {
422420,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Sosteniendo verduras salvajes"] = {
422423,
422425,
},
["Sujetando un melón escamarrubí"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["Indumentaria: Atuendo de campeón renegado"] = {
422437,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Rama del anciano atormentado"] = {
422440,
},
["Raíces del anciano atormentado"] = {
422441,
425515,
425551,
425570,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Desenfreno botánico"] = {
422443,
422444,
422445,
422448,
},
["Antárbol cinéreo"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Corazón de Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Corazón ardiente"] = {
422458,
1264650,
1283067,
},
["Contribuyente del Pico Onírico"] = {
422460,
},
["[DNT] Dream Channel"] = {
422463,
},
["[DNT] Conversation: Heard Spawn Conversation"] = {
422467,
},
["[DNT] Wall of Flame"] = {
422474,
},
["Preparando remedio"] = {
422476,
},
["Marca de sello cataclísmico"] = {
422479,
},
["Rinoceronte blindado verdeante"] = {
422486,
},
["[DNT]Instant Kill adds self"] = {
422489,
},
["[DNT] Override Display"] = {
422490,
422492,
422493,
},
["Anciano ígneo"] = {
422491,
422494,
424313,
},
["10.1.5 Secretos - Influenciador - Aviso - Pista encontrada"] = {
422506,
},
["10.1.5 Secretos - Influenciador - Fuegos artificiales"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Pluma potenciada"] = {
422509,
422510,
424372,
425095,
425646,
427651,
428629,
},
["10.1.5 Secretos - Influenciador - Área de fuegos artificiales"] = {
422511,
},
["10.1.5 Secretos - Influenciador - Cámara"] = {
422512,
},
["10.1.5 Secretos - Influenciador - Barrido de cámara"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Devastación de llama de las Sombras"] = {
422516,
422524,
422525,
422526,
429956,
432388,
432389,
},
["Núcleo pulsante"] = {
422517,
422523,
},
["Tormenta de fuego superior"] = {
422518,
422519,
422520,
422522,
},
["Los grandes dragones"] = {
422521,
430433,
430435,
430436,
430437,
430438,
430439,
430440,
430953,
},
["Llamas henchidas"] = {
422528,
422529,
},
["Drenar luz"] = {
422541,
422692,
427176,
439010,
},
["Aumento del daño porcentual sufrido con evasión"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Campo de descomposición"] = {
422550,
453506,
},
["[DNT] Override Name: Warden Commander"] = {
422551,
},
["[DNT] Override Name: Warden Initiate"] = {
422552,
},
["[DNT] Override Name: Novice Darnassian Mage"] = {
422553,
},
["Indumentaria: Hologafas con calibración cromática"] = {
422554,
},
["Sky Change [DNT]"] = {
422555,
},
["Indumentaria: Matasombras bio-óptico con calibración cromática"] = {
422556,
},
["Indumentaria: Armadura de retina con calibración cromática"] = {
422557,
},
["Activar misión de componentes"] = {
422561,
422674,
},
["Comedor de muertos"] = {
422564,
422628,
457535,
457536,
457537,
},
["Inicio de misión - Pasando la antorcha"] = {
422569,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Secuelas abrasadoras"] = {
422577,
422578,
},
["Indumentaria: Cañones craneales con calibración cromática"] = {
422579,
},
["Indumentaria: Lentes ectoplásmicas con calibración cromática"] = {
422580,
},
["Semilla de formación"] = {
422582,
422590,
422637,
422638,
426695,
426699,
427653,
},
["Potenciador de fuerza de vida"] = {
422584,
426701,
},
["Tomar notas"] = {
422585,
422586,
422587,
422591,
422593,
422670,
422671,
422672,
422787,
422788,
422789,
422790,
422791,
422792,
1218459,
},
["[DNT] Conversation: Start A2/S2"] = {
422592,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["<DNT>"] = {
422602,
463086,
463129,
463131,
463132,
463136,
463138,
463140,
463156,
463157,
463158,
463613,
464398,
466902,
467852,
468121,
468123,
471523,
1223527,
1223574,
1223672,
1224014,
1224354,
1224511,
1224561,
1225186,
1225601,
1245538,
1270924,
1271483,
1298995,
1302978,
1306863,
1306864,
1307209,
1308842,
1308847,
1309257,
1309368,
1309893,
1309895,
1309896,
},
["Barrera de fuerza de vida"] = {
422605,
},
["Tormenta fundida"] = {
422606,
422608,
},
["[DNT] Cancel Vehicle"] = {
422607,
1225020,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["Devuelto"] = {
422622,
422623,
},
["[DNT] Shadow Hold: Conversation 002"] = {
422625,
},
["[DNT] Shadow Hold: Conversation 003"] = {
422626,
},
["[DNT] Shadow Hold: Conversation 004"] = {
422627,
},
["[DNT] Shadow Hold: Conversation 005"] = {
422629,
},
["[DNT] Shadow Hold: Conversation 006"] = {
422630,
},
["Summon Cloud [DNT]"] = {
422636,
},
["Llevando las nubes"] = {
422642,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Tajo agostador"] = {
422649,
},
["Corazón colérico corrupto"] = {
422652,
},
["Más calor"] = {
422653,
422654,
},
["Indumentaria: Atuendo de jinete de la tormenta"] = {
422666,
},
["Activar misión de componentes de encantamiento"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Cargar simbionte agostado"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Armas rudimentarias"] = {
422682,
425555,
425565,
443694,
},
["Llama arrasadora"] = {
422685,
},
["Niebla somnolienta"] = {
422686,
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Géiseres de lava"] = {
422691,
422742,
422823,
},
["Transferir orbe de poder"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Lanzar magma"] = {
422699,
},
["Release [DNT]"] = {
422705,
},
["Espíritu del Sueño purificado"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Liberar espíritu del Sueño"] = {
422713,
},
["Pisotón de magma"] = {
422717,
422720,
},
["Floritura radial"] = {
422721,
425370,
426848,
430309,
430311,
430312,
},
["Indumentaria: Atuendo de jinete de la tormenta atronador"] = {
422722,
},
["Ataque combinado"] = {
422734,
422735,
422745,
422782,
422801,
422804,
422808,
422814,
422816,
422817,
},
["Teletransporte a escena"] = {
422736,
423053,
},
["Ahuyentar a todos los kóbolds"] = {
422738,
},
["Combinar restos de elemental"] = {
422739,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Contador del recolector de bolas de energía"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Ira de llama de las Sombras"] = {
422750,
425703,
},
["Frenesí humeante"] = {
422751,
},
["[DNT] Olivia Test Scenario Aura - Corpse Catcher Teleport"] = {
422753,
},
["[DNT] Immunity"] = {
422761,
425063,
1240065,
1249664,
},
["Tormento segador"] = {
422798,
430172,
},
["Tormento cortante"] = {
422799,
},
["Tormento desollador"] = {
422800,
426527,
426534,
},
["Sobrecargar depósito viviente"] = {
422809,
},
["Notas recopiladas"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Propagando fuego salvaje"] = {
422832,
},
["Spreading Fire [ DNT]"] = {
422833,
},
["[DNT] Target Guardian"] = {
422834,
422888,
},
["(DNT) Kill Credit - Cave Scuttler"] = {
422835,
},
["Escamas ardientes"] = {
422836,
423704,
423705,
},
["Rugido apocalíptico"] = {
422837,
422839,
},
["Aprender receta legendaria - Peletería"] = {
422838,
},
["Champiñón sano"] = {
422840,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Champiñón de maestría"] = {
422842,
},
["Champiñón apresurado"] = {
422843,
},
["Nivel de objeto"] = {
422844,
},
["[DNT] KC: Felflame Brazier"] = {
422845,
},
["Barrier Channel: Fire Missiles 2. [DNT]"] = {
422846,
},
["Barrier Channel: Fire Missiles [DNT]"] = {
422847,
},
["Fire Missiles [DNT]"] = {
422848,
422931,
},
["[DNT]Fire Missiles 1"] = {
422849,
},
["Death Knight Blood 10.2 Class Set 2pc"] = {
422850,
},
["Death Knight Blood 10.2 Class Set 4pc"] = {
422851,
},
["Death Knight Frost 10.2 Class Set 2pc"] = {
422852,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
422853,
424350,
},
["Death Knight Unholy 10.2 Class Set 2pc"] = {
422854,
},
["Death Knight Unholy 10.2 Class Set 4pc"] = {
422855,
},
["Demon Hunter Havoc 10.2 Class Set 2pc"] = {
422857,
},
["Distintivo de amistad esmeralda de Pip"] = {
422858,
},
["Demon Hunter Havoc 10.2 Class Set 4pc"] = {
422859,
},
["Demon Hunter Vengeance 10.2 Class Set 2pc"] = {
422860,
},
["Demon Hunter Vengeance 10.2 Class Set 4pc"] = {
422861,
},
["Druid Balance 10.2 Class Set 2pc"] = {
422862,
},
["Druid Balance 10.2 Class Set 4pc"] = {
422863,
},
["Druid Guardian 10.2 Class Set 2pc"] = {
422864,
},
["Druid Guardian 10.2 Class Set 4pc"] = {
422865,
},
["Druid Restoration 10.2 Class Set 2pc"] = {
422866,
},
["Druid Restoration 10.2 Class Set 4pc"] = {
422867,
},
["Evoker Augmentation 10.2 Class Set 2pc"] = {
422868,
},
["Evoker Augmentation 10.2 Class Set 4pc"] = {
422869,
},
["Conjunto de clase de evocador Devastación 10.2 (2 piezas)"] = {
422870,
},
["Conjunto de clase de evocador Devastación del 10.2 (4 piezas)"] = {
422871,
},
["Evoker Preservation 10.2 Class Set 2pc"] = {
422872,
},
["Evoker Preservation 10.2 Class Set 4pc"] = {
422873,
},
["Hunter Beast Mastery 10.2 Class Set 2pc"] = {
422874,
},
["Hunter Beast Mastery 10.2 Class Set 4pc"] = {
422875,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["Hunter Survival 10.2 Class Set 2pc"] = {
422878,
},
["Hunter Survival 10.2 Class Set 4pc"] = {
422879,
},
["Mage Arcane 10.2 Class Set 2pc"] = {
422880,
},
["Mage Arcane 10.2 Class Set 4pc"] = {
422881,
},
["Mage Fire 10.2 Class Set 2pc"] = {
422882,
},
["Mage Fire 10.2 Class Set 4pc"] = {
422883,
424289,
},
["Mage Frost 10.2 Class Set 2pc"] = {
422884,
},
["Mage Frost 10.2 Class Set 4pc"] = {
422885,
},
["Monk Brewmaster 10.2 Class Set 2pc"] = {
422886,
},
["Monk Brewmaster 10.2 Class Set 4pc"] = {
422887,
},
["Monk Mistweaver 10.2 Class Set 2pc"] = {
422889,
},
["Monk Mistweaver 10.2 Class Set 4pc"] = {
422890,
},
["Monk Windwalker 10.2 Class Set 2pc"] = {
422891,
},
["Monk Windwalker 10.2 Class Set 4pc"] = {
422892,
},
["Paladin Holy 10.2 Class Set 2pc"] = {
422893,
},
["Paladin Holy 10.2 Class Set 4pc"] = {
422894,
},
["Paladin Protection 10.2 Class Set 2pc"] = {
422895,
},
["Paladin Protection 10.2 Class Set 4pc"] = {
422896,
},
["Priest Discipline 10.2 Class Set 2pc"] = {
422899,
},
["Priest Discipline 10.2 Class Set 4pc"] = {
422900,
},
["Priest Holy 10.2 Class Set 2pc"] = {
422901,
},
["Priest Holy 10.2 Class Set 4pc"] = {
422902,
},
["Priest Shadow 10.2 Class Set 2pc"] = {
422903,
},
["Priest Shadow 10.2 Class Set 4pc"] = {
422904,
},
["Rogue Assassination 10.2 Class Set 2pc"] = {
422905,
},
["Rogue Assassination 10.2 Class Set 4pc"] = {
422906,
},
["Rogue Outlaw 10.2 Class Set 2pc"] = {
422907,
},
["Rogue Outlaw 10.2 Class Set 4pc"] = {
422908,
},
["Rogue Subtlety 10.2 Class Set 4pc"] = {
422909,
},
["Rogue Subtlety 10.2 Class Set 2pc"] = {
422910,
},
["Shaman Elemental 10.2 Class Set 2pc"] = {
422911,
},
["Shaman Elemental 10.2 Class Set 4pc"] = {
422912,
},
["Shaman Enhancement 10.2 Class Set 2pc"] = {
422913,
},
["Shaman Enhancement 10.2 Class Set 4pc"] = {
422914,
},
["Shaman Restoration 10.2 Class Set 2pc"] = {
422915,
},
["Shaman Restoration 10.2 Class Set 4pc"] = {
422916,
},
["Warlock Affliction 10.2 Class Set 2pc"] = {
422917,
},
["Warlock Affliction 10.2 Class Set 4pc"] = {
422918,
},
["Warlock Demonology 10.2 Class Set 2pc"] = {
422919,
},
["Warlock Demonology 10.2 Class Set 4pc"] = {
422920,
},
["Warlock Destruction 10.2 Class Set 2pc"] = {
422921,
},
["Warlock Destruction 10.2 Class Set 4pc"] = {
422922,
},
["Warrior Arms 10.2 Class Set 2pc"] = {
422923,
},
["Warrior Arms 10.2 Class Set 4pc"] = {
422924,
},
["Warrior Fury 10.2 Class Set 2pc"] = {
422925,
},
["Warrior Fury 10.2 Class Set 4pc"] = {
422926,
},
["Warrior Protection 10.2 Class Set 2pc"] = {
422927,
},
["Warrior Protection 10.2 Class Set 4pc"] = {
422928,
},
["Arboledas en llamas"] = {
422929,
423722,
423728,
423824,
424090,
424091,
424092,
424302,
},
["[DNT]Fire Missiles 3"] = {
422930,
},
["[DNT] Fire Missiles 2"] = {
422933,
},
["Partículas de manta cálida"] = {
422934,
},
["Tormenta de Fuego eterna"] = {
422935,
423706,
423707,
423708,
423751,
425524,
425525,
429782,
432420,
},
["Kill Credit: Orb"] = {
422936,
422967,
},
["Teletransporte a Tyrhold"] = {
422937,
},
["Recolectado"] = {
422938,
},
["Reiniciar forja"] = {
422942,
},
["Semillas de Amirdrassil"] = {
422944,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["Huso desovillado de Nymue"] = {
422953,
422956,
427072,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Energización del barón Braunpyke"] = {
422963,
},
["Runa de frecuencia"] = {
422968,
},
["Cólera vindicativa"] = {
422969,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Frozenheart's Wrath - 3 [DNT]"] = {
422974,
},
["Coleguita de estudio"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Desbordamiento Arcano"] = {
422979,
422980,
422981,
1231408,
1231469,
1253597,
1253648,
},
["Frozenheart's Wrath - 2 [DNT]"] = {
422984,
},
["Comprobación"] = {
422985,
422987,
},
["Orbe de Rathmus"] = {
422986,
},
["Cólera de Corazón Helado"] = {
422988,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["Vínculo de almas"] = {
422994,
},
["[DNT] Creature Actions: Invisibility Trigger"] = {
422995,
},
["Shout>Laugh [DNT]"] = {
423006,
},
["Shout>Shout [DNT]"] = {
423007,
},
["Conversation Aura: Talk/Laugh/Shout [DNT]"] = {
423009,
},
["Escudo de castigador"] = {
423015,
444731,
444732,
446645,
446649,
},
["Detonación de castigador"] = {
423018,
423019,
},
["Superfloración exitosa"] = {
423020,
},
["Cenizas del Ascuaalma"] = {
423021,
426906,
426911,
427958,
},
["Menú épico N"] = {
423022,
},
["Menú poco común N"] = {
423023,
},
["Menú común N"] = {
423024,
},
["Menú épico O"] = {
423025,
},
["Menú poco común O"] = {
423026,
},
["Menú común O"] = {
423027,
},
["Semilla del Sueño"] = {
423029,
425856,
429182,
429183,
},
["Menú épico P"] = {
423030,
},
["Menú poco común P"] = {
423031,
},
["Menú común P"] = {
423032,
},
["Confluencia Piroarcana"] = {
423033,
423035,
423038,
423040,
423041,
423042,
423044,
423045,
423059,
423084,
423085,
},
["Mirada del guardián"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Convocar llama vil"] = {
423048,
},
["Infusión de llama vil"] = {
423049,
},
["Camino sangriento"] = {
423054,
},
["[DNT]Barrier Magic Fly Ping"] = {
423056,
},
["[DNT] Area Trigger: Spell Visual"] = {
423057,
423600,
435014,
},
["Sanar barrera"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Pinusaraña temblorosa"] = {
423061,
},
["Martillo de pureza"] = {
423062,
423072,
423076,
423121,
446587,
446598,
458280,
458281,
458283,
458284,
},
["Passenger Aura [DNT]"] = {
423065,
425015,
426356,
438990,
440416,
443948,
448077,
453290,
457041,
459832,
460639,
461249,
1255186,
},
["Indumentaria: Vestiduras de Amirdrassil"] = {
423067,
},
["Llama vil corruptora"] = {
423073,
},
["Cristal fulgurante"] = {
423074,
446749,
},
["Robar poder"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Objetivo de topo objetivo"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Inferno incendiario"] = {
423099,
423109,
423582,
423627,
423745,
429106,
443812,
443969,
1218308,
},
["Ráfaga de fuego salvaje"] = {
423102,
423104,
423105,
423125,
},
["Fauces del cataclismo"] = {
423117,
423118,
423119,
424156,
424159,
},
["Augurio de la Llama primigenia"] = {
423124,
},
["Merithra"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Comprobación periódica de compañero de juegos"] = {
423141,
},
["Agitación nula"] = {
423145,
423305,
423356,
428126,
440207,
457972,
},
["Phase Change"] = {
423146,
},
["Cancelar ocultar N"] = {
423153,
},
["Fin de registro N"] = {
423154,
},
["Poder desviado"] = {
423156,
423162,
423163,
423165,
441219,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Auras ambulantes"] = {
423170,
},
["Atraer ladrón"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Hierbas recolectadas"] = {
423173,
423182,
423183,
423184,
},
["Fracaso de bola de energía"] = {
423180,
},
["Aura de compañero de juegos"] = {
423181,
},
["Buscar al invocador"] = {
423185,
},
["Limpieza N"] = {
423188,
432383,
432384,
},
["Limpieza O"] = {
423189,
432387,
},
["Limpieza P"] = {
423190,
432385,
},
["Vacío dispersado"] = {
423196,
},
["Vacío dispersante"] = {
423197,
423221,
423230,
},
["Concha reforzada"] = {
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Auto-Adjuster Highlight - 2. Highlighting [DNT]"] = {
423201,
},
["[DNT] Seeker Mode Highlight"] = {
423202,
},
["Gerithus channel - post imbuement [DNT]"] = {
423203,
},
["Cancel Auto-Adjuster Highlight [DNT]"] = {
423204,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Seeker Mode Highlight"] = {
423205,
},
["[DNT] Remove Goggles Highlight"] = {
423206,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Remove Goggles Highlight"] = {
423207,
},
["Mena recolectada"] = {
423209,
},
["Sed de sangre furiosa"] = {
423211,
},
["Fin de registro O"] = {
423215,
},
["Cancelar ocultar O"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["Fin de registro P"] = {
423223,
},
["Cancelar ocultar P"] = {
423224,
},
["Donar N"] = {
423229,
423232,
423233,
},
["[DEBUG] Duck Polymorph"] = {
423231,
},
["Rompesueños verdeante"] = {
423234,
423250,
428764,
428769,
430379,
430381,
430382,
430384,
},
["[DNT] Trigger Every Curse"] = {
423235,
},
["[DNT] Remove Every Curse"] = {
423236,
},
["Observation Mode Highlight [DNT]"] = {
423238,
},
["Cancel Observation Mode Highlight [DNT]"] = {
423239,
},
["Caparazón destrozado"] = {
423246,
438773,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["Transferir orbe de poder enorme"] = {
423248,
},
["Orbe de poder enorme"] = {
423249,
},
["Germinación llameante"] = {
423265,
423266,
423270,
427928,
},
["Llamarada furiosa"] = {
423267,
423268,
423269,
423286,
423287,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["Florecer ígneo"] = {
423294,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Guardián espiritual oso"] = {
423306,
423315,
},
["Donar P"] = {
423307,
423308,
423309,
424004,
},
["Donar O"] = {
423310,
423311,
423312,
430030,
430032,
},
["Aprender receta legendaria - Inscripción"] = {
423313,
},
["Aprender receta legendaria - Encantamiento"] = {
423314,
},
["Aura persistente"] = {
423320,
},
["Alquimia de Khaz Algar"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["Aura de escalado de The War Within"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Herrería de Khaz Algar"] = {
423332,
423344,
},
["Cocina de Khaz Algar"] = {
423333,
423345,
},
["Encantamiento de Khaz Algar"] = {
423334,
423346,
},
["Ingeniería de Khaz Algar"] = {
423335,
423347,
},
["Pesca de Khaz Algar"] = {
423336,
423348,
},
["Inscripción de Khaz Algar"] = {
423338,
423350,
},
["Joyería de Khaz Algar"] = {
423339,
423351,
},
["Peletería de Khaz Algar"] = {
423340,
423352,
},
["Minería de Khaz Algar"] = {
423341,
423353,
},
["Desuello de Khaz Algar"] = {
423342,
423354,
},
["Sastrería de Khaz Algar"] = {
423343,
423355,
},
["Herboristería de Khaz Algar"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Eliminar clones y cancelar conversaciones."] = {
423372,
},
["¡Lanzar dinamita!"] = {
423374,
423384,
},
["Reverberación sagrada"] = {
423377,
423379,
},
["Cristal de diseminación"] = {
423385,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Sobrecargar depósito potenciado"] = {
423394,
},
["Sobrecargar hierba potenciada"] = {
423395,
},
["Frenesí fundido"] = {
423396,
423397,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["Cristal de dispersión despojado"] = {
423404,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Marea ígnea"] = {
423407,
423476,
423494,
423897,
423898,
423899,
423900,
},
["Orbe restaurado"] = {
423408,
},
["Sobre"] = {
423412,
},
["Torbellino ardiente"] = {
423417,
423423,
},
["Flor de Amirdrassil"] = {
423418,
426678,
426718,
426726,
429204,
},
["Enigmamental"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Armonía de chi"] = {
423439,
423458,
448392,
448554,
448555,
457013,
457110,
},
["Somnolencia reconfortante"] = {
423469,
},
["Transformación ardiente"] = {
423473,
423559,
424256,
429335,
},
["Descarga prendemechas"] = {
423479,
425674,
428043,
441035,
},
["El Carnero Asado"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Paliza cerúlea"] = {
423498,
},
["Notas de Eadweard"] = {
423499,
},
["Golpetazo salvaje"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Combustión final"] = {
423503,
},
["Jinete de la tormenta de Algar con armadura negra y roja"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Jinete de la tormenta de Algar con armadura dorada y azul"] = {
423506,
},
["Jinete de la tormenta de Algar con armadura plateada y amarilla"] = {
423507,
},
["Jinete de la tormenta de Algar con armadura broncínea y púrpura"] = {
423508,
},
["Reverencia sagrada"] = {
423510,
427810,
},
["Nova flamígera"] = {
423511,
423512,
423514,
430416,
},
["Anuncio de historiador honorario"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Mecha encendida"] = {
423517,
},
["Levantando a Gran Garrabroza"] = {
423518,
},
["Barrido agónico"] = {
423523,
},
["Impulsado por la lluvia"] = {
423525,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Descreación angustiosa"] = {
423529,
},
["Lamento atormentado"] = {
423531,
},
["Susurros de ensueño distantes"] = {
423532,
},
["¡Potenciado elementalmente!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Susurros de ensueño tangibles"] = {
423537,
},
["Colisión inestable"] = {
423538,
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Soplo caprichoso"] = {
423548,
423551,
},
["Salto ralentizado JcJ"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["Fragmentos inestables"] = {
423557,
443405,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Capa tenebrosa"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Frenesí demoníaco"] = {
423576,
1294770,
1294774,
},
["Dejar huellas"] = {
423578,
423581,
},
["Maligno de fatalidad"] = {
423585,
},
["Ecos de cólera"] = {
423590,
},
["[DNT] Abandon Quest: Teleport to Top of Shadow Hold"] = {
423594,
},
["[DNT] Area Trigger: Maiev Point At Me"] = {
423595,
423681,
},
["[DNT] Guardian: Teleport to Demon Creator"] = {
423597,
},
["Semilla llameante"] = {
423598,
423720,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["Semilla de Amirdrassil"] = {
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["Fin de carrera"] = {
423609,
},
["Llevando sopa"] = {
423616,
},
["Explosión de descarga vil"] = {
423619,
},
["Invocar descarga vil"] = {
423620,
},
["Repartiendo sopa"] = {
423622,
424586,
424591,
},
["Componente de barra de energía de jinete de dragones"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Poción de caminar sobre el agua inestable"] = {
423637,
472467,
472470,
},
["Pepe festivo"] = {
423638,
423641,
423674,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["Astucia grácil"] = {
423647,
},
["Eyección explosiva"] = {
423648,
423650,
423651,
},
["Remanente radiante"] = {
423652,
430843,
431966,
433279,
},
["¡Ay!"] = {
423654,
1215576,
},
["Frenesí esmeralda"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Gran frenesí esmeralda"] = {
423659,
},
["Frenesí esmeralda masivo"] = {
423660,
},
["Mortaja de quietud"] = {
423662,
},
["Impacto destructor"] = {
423663,
},
["Abrazar la Luz"] = {
423664,
423665,
423682,
425011,
425014,
},
["Ignore"] = {
423666,
},
["[DNT] Area Trigger: Controller Spell"] = {
423667,
1226223,
1226224,
},
["On Fire [DNT]"] = {
423671,
},
["Minor Finds - Artifact Transformation Controller [DNT]"] = {
423672,
},
["Minor Finds - Kill Credit Controller [DNT]"] = {
423673,
},
["[DNT] Reveal Hr'qoth"] = {
423675,
},
["Cristal de dispersión"] = {
423680,
},
["Pies veloces"] = {
423683,
},
["[DNT] Local Event"] = {
423684,
},
["Desgastado"] = {
423695,
},
["[DNT] AHHHH"] = {
423696,
},
["Carga onírica"] = {
423697,
425323,
},
["Tormento floreciente"] = {
423699,
428628,
},
["Mezcla superior"] = {
423701,
},
["Descerrajar disparo"] = {
423703,
424254,
},
["Chispas abrasadoras"] = {
423711,
423712,
423713,
423715,
426150,
},
["Puñetazo rocoso"] = {
423718,
},
["Recuerdo difuso de Pico Onírico"] = {
423721,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Tormento de la muerte"] = {
423726,
423760,
1240364,
},
["Salva de descargas de fatalidad"] = {
423734,
1251989,
},
["Bendición de Athianne"] = {
423735,
423742,
423744,
},
["Forjando hacha"] = {
423736,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["Crear daga Hablaespinas"] = {
423747,
423748,
423749,
},
["Proximity Discovery - Highlight Aura [DNT]"] = {
423750,
},
["[DNT] Discovered 50%"] = {
423752,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Atrapapicos"] = {
423764,
},
["Reavivar fuego sombrío"] = {
423765,
},
["Golpes fisuradores"] = {
423766,
},
["Phase Shift Normal"] = {
423770,
},
["Muérete"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["Favor de Tyr"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Indispensables para fiestas"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["[DNT]Center Visual"] = {
423810,
},
["Rotura de telaraña"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["Raíces chamuscada reptantes"] = {
423820,
},
["Barrera prismática masiva de Khadgar"] = {
423821,
},
["Raíces chamuscadas reptantes"] = {
423822,
},
["[DNT] Nightmare"] = {
423823,
},
["Polimorfia picante de Khadgar"] = {
423831,
},
["Venganza de la tormenta"] = {
423839,
424371,
463423,
464271,
},
["Raíces apresadoras del archidruida"] = {
423840,
},
["Desgarro verdeante"] = {
423842,
429798,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Anular tecla de salto o carrera"] = {
423859,
},
["Conocimiento de las líneas temporales"] = {
423860,
471543,
1229052,
1258529,
1269517,
},
["Maestría de las líneas temporales"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Defensores del Pico Amistoso"] = {
423865,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Sueñovenado en flor"] = {
423871,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Sueñovenado tocado por el sol"] = {
423873,
},
["Invocar guardián de la primavera"] = {
423875,
},
["Invocar bastión del invierno"] = {
423876,
},
["Sueñovenado reavivado"] = {
423877,
},
["Marca de Q'onzu"] = {
423878,
423895,
},
["Giro contagioso"] = {
423879,
},
["Guardián de la primavera"] = {
423880,
423881,
},
["Overload Test Deposit"] = {
423882,
},
["Te está entrando sueño..."] = {
423887,
423889,
431391,
},
["Sueñovenado lunar"] = {
423891,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Luz pequeña"] = {
423901,
},
["Bastión del invierno"] = {
423902,
423903,
},
["Flores del Sueño danzantes"] = {
423905,
423906,
},
["Gran salto (delante, grande)"] = {
423911,
},
["_QID76398 Accept Spell [DNT]"] = {
423913,
},
["Cancel Maintain Summon [DNT]"] = {
423914,
425163,
428801,
444465,
},
["¡Caíste!"] = {
423918,
},
["Roca favorita de Moragh"] = {
423920,
423932,
},
["Pluma verdeante de Ori"] = {
423921,
424141,
},
["Colmillo del garranoche enloquecido"] = {
423923,
423925,
},
["Runa del umbramelena"] = {
423926,
424173,
424175,
424177,
},
["Pellizco de magia onírica"] = {
423927,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Charco de cera"] = {
423931,
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Pegamento de tejedora"] = {
423940,
},
["Latigazo venenoso"] = {
423941,
},
["¡UEEEEEE!"] = {
423942,
},
["Gran salto (delante, grande, otro)"] = {
423943,
},
["Gran salto (delante, grande, área)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["Compartir frondasueño ajada"] = {
423947,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["Montar en fuegos artificiales"] = {
423949,
423955,
424049,
},
["Gran salto (delante, recto)"] = {
423950,
},
["¡Ha fallado!"] = {
423951,
},
["Gran salto (delante, fallo)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Ermitaño Crepuscular"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Frondasueño ajada"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<DNT> Hat"] = {
423970,
423971,
},
["Vínculo de las Sombras tenso"] = {
423973,
423974,
424812,
424830,
424832,
424843,
424844,
},
["Llama de las Sombras rugidora"] = {
423975,
},
["Compartir notas de Shalasar"] = {
423976,
},
["Coleguita de estudio: motas radiantes de ceniza"] = {
423978,
},
["Limpieza Q"] = {
423984,
432386,
},
["Fin de registro Q"] = {
423987,
},
["Ocultar cancelar Q"] = {
423988,
},
["Menú épico Q"] = {
423989,
},
["Menú poco común Q"] = {
423990,
},
["Menú común Q"] = {
423991,
},
["Carga súbita"] = {
423992,
},
["Escape del Sueño"] = {
423993,
423994,
428480,
428481,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Donar Q"] = {
423998,
424001,
},
["[DNT] Hide"] = {
423999,
},
["Esporagénesis"] = {
424002,
424003,
424773,
},
["Engendrar espora"] = {
424005,
424008,
},
["Señor del Fuego vincularrunas"] = {
424009,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Cerca de un anillo de carreras"] = {
424018,
},
["Canalización de llamas y naturaleza"] = {
424020,
},
["Estandarte de celebración gélido"] = {
424022,
424023,
},
["Empuñadura de esporas brillantes simbiótica"] = {
424024,
425065,
425077,
427446,
429135,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Gerente de monturas"] = {
424026,
},
["Estado de seguimiento de montura voladora"] = {
424027,
},
["Semilla del Sueño intemporal"] = {
424029,
424031,
424042,
},
["Lanzar orbe de poder"] = {
424032,
},
["Lanzar orbe de poder enorme"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Ventaja furtiva"] = {
424044,
},
["Canalización de rayo de fuego"] = {
424046,
427970,
427988,
},
["[DNT] Poly Lockout"] = {
424048,
},
["Ristra de manjares"] = {
424051,
},
["Sudario de somnobúho"] = {
424056,
424408,
},
["Luz lunar infinita"] = {
424058,
425206,
425217,
425219,
428682,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Ventaja furtiva (Hacer picadillo)"] = {
424066,
},
["Menú del tutorial"] = {
424068,
424098,
424099,
},
["Kris ígneo de Fystia"] = {
424073,
424075,
},
["Cicatrices de fuego"] = {
424074,
},
["Ventaja furtiva (Aluvión de acero)"] = {
424080,
},
["Ventaja furtiva (Subidón de adrenalina)"] = {
424081,
},
["Aviones a reacción de Mimiron"] = {
424082,
},
["Fusión de aviones a reacción"] = {
424084,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["Gran embate"] = {
424086,
1307116,
},
["Puntos% de salud"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Detectar enemigos"] = {
424096,
},
["Indumentaria: Cargas temporales"] = {
424097,
},
["Alivio de la oscuridad"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Regeneración de vigor acelerada"] = {
424104,
},
["Raíz de fuego"] = {
424105,
424107,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["La luna eterna"] = {
424113,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["No quedan enemigos"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Invocar zombi de Luz"] = {
424122,
425021,
},
["Recuerdo de Ursoc"] = {
424123,
424125,
424273,
424475,
},
["Senda del Cazamareas"] = {
424142,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Dictámenes de Fyrakk"] = {
424150,
},
["Senda de los horrores antiguos"] = {
424153,
},
["Trance esmeralda"] = {
424155,
424402,
},
["Recuerdo de L'ghorek"] = {
424157,
424158,
424231,
},
["Golpes rápidos"] = {
424161,
},
["Senda del Señor de la Pesadilla"] = {
424163,
},
["Ira escalofriante"] = {
424165,
},
["Paseo en vagoneta terránea"] = {
424166,
424383,
},
["Senda del terror del corazón"] = {
424167,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Erupción tormentosa"] = {
424174,
},
["Colisión ancestral"] = {
424176,
},
["Senda de la tumba dorada"] = {
424187,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["Senda del tiempo retorcido"] = {
424197,
},
["Reflejos exactos"] = {
424198,
424208,
1264095,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 2 [DNT]"] = {
424200,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 2 [DNT]"] = {
424204,
},
["NOODLING NOT FINAL - Summon Monster Bunny 1 [DNT]"] = {
424206,
},
["NOODLING NOT FINAL - Maintain Monster Bunny 1 [DNT]"] = {
424207,
},
["Lanza de la espesura"] = {
424213,
424214,
},
["Bendición de L'ghorek"] = {
424215,
424216,
},
["Ira combustionadora"] = {
424218,
424221,
424222,
},
["Aplicar zumo de fruta"] = {
424219,
},
["Barrera de llama de las Sombras"] = {
424224,
424226,
},
["Pellizco de magia onírica: sueñovenado"] = {
424228,
},
["Imagen mala"] = {
424229,
},
["Imagen buena"] = {
424230,
},
["Explosión cauterizada"] = {
424233,
424255,
},
["Indumentaria: Cargas temporales (B)"] = {
424247,
},
["Establecer mapa de piedra angular: Trono de las Mareas"] = {
424249,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Shadowflame Corpse Fire [DNT]"] = {
424262,
},
["Restraining Ancient - Left Hand [DNT]"] = {
424263,
1286049,
},
["Restraining Ancient - Chest Back [DNT]"] = {
424264,
1286047,
},
["Restraining Ancient - Chest Front [DNT]"] = {
424265,
1286048,
},
["Restraining Ancient - Breath [DNT]"] = {
424266,
1286046,
},
["Restraining Ancient - Mammoth [DNT]"] = {
424267,
1286045,
},
["[DEBUG] Noxious Blossoms"] = {
424268,
},
["Pellizco de magia onírica: oso rúnico"] = {
424272,
},
["Pellizco de magia onírica: helechogarfa"] = {
424274,
},
["Pellizco de magia onírica: sable onírico"] = {
424275,
},
["Pellizco de magia onírica: garfasueño"] = {
424276,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Rescate de garfasueño"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["Ira abrasadora"] = {
424285,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Previsión"] = {
424293,
},
["Empujar la balista"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["Abrigo caliente de Henri"] = {
424297,
424316,
},
["[DNT] Eject Player"] = {
424298,
},
["[DNT] Plant Poems - Set 1 - Random"] = {
424300,
},
["[DNT] Client Scene: Dracthyr Reconciliations Capper"] = {
424304,
},
["[DNT] Opening"] = {
424305,
427979,
427982,
},
["[DNT] Ancient Freed"] = {
424306,
},
["Despawn Cleanup [DNT]"] = {
424311,
426907,
},
["Friendly Fire Protection Aura [DNT]"] = {
424312,
},
["Llama de las Sombras voraz"] = {
424320,
424324,
},
["Llama explosiva"] = {
424322,
426770,
426773,
426779,
469604,
},
["Tejedor del destino"] = {
424325,
443374,
443568,
1219422,
1240695,
},
["Throw Wax [DNT]"] = {
424330,
},
["Artillería Arcana"] = {
424331,
424624,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Vagoneta oxidada"] = {
424333,
424335,
},
["Batería Arcana"] = {
424334,
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Saco de garfadulces"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Tromba de fuego aterrador"] = {
424352,
424355,
424366,
426106,
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["Flujo helado"] = {
424379,
424384,
},
["Orden desatado"] = {
424385,
424388,
},
["Erupción de ráfaga de cera"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Llamas errantes"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Garra Clamaespinas"] = {
424406,
425177,
},
["Orden desatado (otro, lento)"] = {
424409,
},
["Orden desatado (otro, medio)"] = {
424412,
},
["Orden desatado (otro, rápido)"] = {
424413,
},
["Orden desatado (atrapar)"] = {
424417,
},
["Explosión de ceniza"] = {
424420,
},
["Golpe en embestida"] = {
424423,
424425,
424426,
},
["[DND] Proc Kill response from followers"] = {
424427,
},
["[DNT]Aura for Vyranoth Phasing"] = {
424434,
},
["[DNT]Cancel aura for Vyranoth Phasing"] = {
424435,
},
["[DNT] Aura"] = {
424441,
463190,
463755,
},
["Artefacto explosivo"] = {
424444,
433283,
433681,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Refuerzo oscuro"] = {
424454,
},
["Tormenta de ascuas"] = {
424460,
424462,
424463,
424466,
424467,
},
["Reserva de marea"] = {
424461,
424464,
},
["Cornocuerno"] = {
424465,
426751,
426752,
426753,
},
["Emboscada de admirador"] = {
424471,
424478,
424483,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["Sable onírico del anochecer sombrío"] = {
424474,
},
["Sable onírico de la noche invernal"] = {
424476,
},
["Sable onírico del sol de poniente"] = {
424479,
},
["Sable onírico del florecer matutino"] = {
424482,
},
["Anu'relos, Guía de la Llama"] = {
424484,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Eviscerar de las Sombras"] = {
424491,
431297,
},
["Pólvora de las Sombras"] = {
424492,
431298,
},
["Kill Credit for Air Defense Pylon 1 [DNT]"] = {
424500,
},
["Kill Credit for Air Defense Pylon 2 [DNT]"] = {
424501,
},
["Kill Credit for Air Defense Pylon 3 [DNT]"] = {
424502,
},
["[DNT] Whirlpool"] = {
424503,
},
["Cisma"] = {
424509,
},
["Succión de llamas"] = {
424510,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["Despertar del enviado"] = {
424524,
},
["Cornisapo enloquecido"] = {
424528,
424585,
},
["Envío de lumbreflor"] = {
424529,
},
["Evitar carga estática"] = {
424531,
},
["Bestia lunar sañosa"] = {
424534,
424535,
},
["Envío de hierbas poco comunes"] = {
424538,
},
["Draco del Gladiador dracónico"] = {
424539,
},
["Atuendo formal de capitán del cielo"] = {
424542,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Atuendo de mascarada de capitán del cielo"] = {
424544,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Propulsión pútrida"] = {
424551,
424560,
},
["Propulsión hedionda"] = {
424552,
424555,
},
["Canalizar meditación ígnea"] = {
424559,
},
["Bellota explosiva"] = {
424565,
425245,
},
["Lanzar bellota"] = {
424566,
425246,
},
["Cesta de bellotas explosivas"] = {
424568,
425247,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Ascua supresora"] = {
424579,
},
["Crecimiento ígneo"] = {
424581,
424712,
426207,
427339,
},
["Ceniza persistente"] = {
424582,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["Latigazo enloquecido"] = {
424584,
1258391,
},
["Luna menor"] = {
424588,
},
["Sanción colérica"] = {
424590,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Gracia del bosque"] = {
424599,
},
["Pinchazo venenoso"] = {
424600,
1221948,
1287629,
},
["Bakar con púas de pelo marrón"] = {
424601,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
424607,
457317,
},
["[PH] White-Furred Bakar"] = {
424608,
},
["[PH] Yellow-Furred Spiky Bakar"] = {
424610,
},
["[PH] YellowBlack-Furred Bakar"] = {
424611,
},
["Conectar matriz"] = {
424620,
424623,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
},
["¡Aterrado!"] = {
424650,
},
["Spawn Spell - Artifact Bunny 2 [DNT]"] = {
424651,
427199,
},
["[DNT]Akritai Kagan Power Bar Color"] = {
424652,
},
["[DNT]Akritai Kagan Energy"] = {
424653,
},
["[DNT]Amira Devrim Energy"] = {
424656,
},
["[DNT]Tarkan Dogu Energy"] = {
424657,
},
["[DNT]Elina Eser Energy"] = {
424658,
},
["[DNT]Amira Devrim Power Bar Color"] = {
424659,
},
["[DNT]Tarkan Dogu Power Bar Color"] = {
424660,
},
["[DNT]Elina Eser Power Bar Color"] = {
424661,
},
["[DNT] Racing Flourish"] = {
424667,
},
["Héroe de lord Andestrasz"] = {
424668,
},
["Adalid de lord Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Burbuja reventada"] = {
424673,
},
["Desbordamiento feral"] = {
424687,
424822,
424835,
},
["Cuidar los champiñones"] = {
424688,
424692,
},
["Examinar fruta"] = {
424691,
424693,
},
["Envío de serevita"] = {
424694,
},
["Envío de draconio"] = {
424695,
},
["Puñaladas sañosas"] = {
424704,
424710,
},
["Llamar a un garfasueño"] = {
424705,
424707,
},
["Marca de D'ore"] = {
424717,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Aparición Skarden"] = {
424723,
424725,
424758,
424866,
448154,
},
["Jarabe de Fyrakk"] = {
424727,
},
["Cuidarraíces aturdido"] = {
424729,
},
["Extraer zumo de fruta"] = {
424730,
},
["Blandón de Auchenai"] = {
424731,
424733,
},
["Envío de pieles"] = {
424736,
},
["Corrupción caótica"] = {
424737,
424739,
424766,
461976,
462418,
},
["Esporas infecciosas"] = {
424738,
424741,
424750,
440185,
440187,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Comandante del campo de batalla"] = {
424742,
424840,
},
["Candles Lit [DNT]"] = {
424745,
424747,
},
["Large Candle 1 [DNT]"] = {
424751,
},
["Medium Candle 1 [DNT]"] = {
424753,
},
["Small Candle 1 [DNT]"] = {
424754,
},
["El jardinero cruel"] = {
424757,
424911,
439871,
},
["Riddle A Correct [DNT]"] = {
424763,
},
["Riddle A Wrong [DNT]"] = {
424764,
},
["Large Candle 2 [DNT]"] = {
424768,
},
["Large Candle 3 [DNT]"] = {
424769,
},
["Santuario de las velas"] = {
424772,
},
["Medium Candle 2 [DNT]"] = {
424774,
},
["Medium Candle 3 [DNT]"] = {
424776,
},
["Medium Candle 4 [DNT]"] = {
424778,
},
["Small Candle 2 [DNT]"] = {
424780,
},
["Small Candle 3 [DNT]"] = {
424782,
},
["Grant Kill Credit: Riddle (any) [DNT]"] = {
424784,
},
["Acoplar al objetivo"] = {
424786,
1252094,
},
["Llamar a un sacudidor"] = {
424789,
424790,
},
["Ciruela espinosa"] = {
424792,
424802,
424813,
},
["Llamarada lunar"] = {
424793,
424808,
424819,
425796,
},
["Haz refractante"] = {
424795,
424805,
448207,
452738,
464888,
},
["Cierva chamuscada"] = {
424796,
},
["Vulnerabilidad caótica"] = {
424797,
},
["Erupción hinchada"] = {
424798,
},
["Hinchazón inestable"] = {
424801,
},
["Fiery Metamorphosis - PUBLIC - do not display auras [DNT]"] = {
424806,
},
["Envío de telas"] = {
424810,
},
["Transportando cera"] = {
424814,
},
["Colisión a alta velocidad"] = {
424815,
424817,
424818,
424821,
},
["Lanzar cera"] = {
424816,
450330,
},
["Extinguida"] = {
424820,
},
["Envío de comida"] = {
424823,
},
["Plumas llameantes"] = {
424825,
},
["Pluma llameante"] = {
424826,
424827,
424828,
424829,
},
["Recuerdos torturadores"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Vínculo de ataduraspiral"] = {
424845,
424917,
},
["Devorasueños"] = {
424846,
},
["Visiones del más allá"] = {
424847,
426515,
427403,
},
["Sueños salvajes"] = {
424848,
425243,
},
["Terror demoníaco"] = {
424849,
},
["Sueños devastadores"] = {
424850,
427407,
},
["Augurio elemental"] = {
424851,
},
["Majestuosidad colosal"] = {
424852,
},
["Tenacidad de Kalimdor"] = {
424853,
},
["Recuperación del Sueño"] = {
424854,
425127,
},
["Sueños del submundo"] = {
424855,
},
["Suministros apilados con prisas"] = {
424858,
424859,
424860,
424873,
424874,
424875,
424880,
424894,
},
["Riddle B Correct [DNT]"] = {
424861,
},
["Riddle B Wrong [DNT]"] = {
424862,
},
["Minor Finds - Monster Transformation Controller [DNT]"] = {
424865,
},
["Minor Finds - Rock Transformation Controller [DNT]"] = {
424867,
},
["Riddle C Correct [DNT]"] = {
424868,
},
["[DNT] AI Cast Cover"] = {
424869,
424878,
424928,
425761,
},
["Riddle C Wrong [DNT]"] = {
424870,
},
["Verduras oníricas etéreas"] = {
424871,
},
["Envío de khaz'gorita"] = {
424876,
},
["Caracoles a las tres especias"] = {
424877,
},
["Envío de pellejos"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Lanza de enredadera"] = {
424890,
424891,
424897,
424944,
424950,
424954,
},
["Spawn Spell - Monster Bunny 1 [DNT]"] = {
424898,
427032,
427205,
},
["Envío de dorados islaaletas"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Ataduraespiral estricta"] = {
424902,
},
["Púa volátil"] = {
424903,
424908,
424909,
448195,
452161,
},
["Mi amor"] = {
424912,
},
["Spawn Spell - Rock Bunny [DNT]"] = {
424914,
427036,
427213,
},
["Riddle D Correct [DNT]"] = {
424915,
},
["Bomba de llama de las Sombras"] = {
424920,
424960,
425300,
425313,
425316,
430034,
},
["Riddle E Correct [DNT]"] = {
424922,
},
["Riddle F Correct [DNT]"] = {
424923,
},
["Riddle G Correct [DNT]"] = {
424926,
},
["Cuenco de sopa abundante"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Soltar fruta"] = {
424942,
424943,
},
["Ride Taxi [DNT]"] = {
424952,
426358,
438989,
457039,
457082,
460642,
461247,
},
["Legión de un solo dragón"] = {
424955,
},
["Vela encantada"] = {
424956,
438363,
},
["Machacar realidad"] = {
424958,
425113,
451843,
451868,
},
["Espíritu de espinas"] = {
424965,
},
["Vientos de ignorancia"] = {
424974,
},
["Tácticas del Sueño"] = {
424975,
},
["Resguardo de Merithra"] = {
424985,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Dejar de buscar la semilla del Sueño"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Frondasueño restaurada"] = {
425023,
425024,
},
["Frenesí inmolador"] = {
425033,
425034,
},
["Buscando aliados"] = {
425036,
},
["Explosión entretejida"] = {
425038,
425039,
426147,
426154,
},
["Salva de podredumbre"] = {
425040,
448276,
},
["faerie knock up [DNT]"] = {
425041,
},
["Oleada de esporas"] = {
425042,
},
["Descanso de Velen"] = {
425046,
425049,
1240363,
},
["Gravedad oscura"] = {
425048,
425052,
426160,
},
["Entusiasta de las nanas"] = {
425051,
},
["[DNT] Join the Fight!"] = {
425053,
425058,
},
["[DNT] Plant Jokes - Set 2 - Random"] = {
425056,
},
["[DNT] Plant Poems - Set 2 - Random"] = {
425057,
},
["[DNT] Dummy Hit"] = {
425059,
},
["Embate potenciado por las Sombras"] = {
425062,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Crear cera"] = {
425076,
425331,
428231,
443864,
443869,
},
["Cera"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["Llevado por Q'onzu"] = {
425087,
},
["Residuo de llama de las Sombras"] = {
425093,
425368,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["Pájaros del mismo plumaje..."] = {
425109,
},
["Ira osuna"] = {
425114,
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Lanzamiento de fruta"] = {
425115,
},
["¡Mi vela!"] = {
425116,
438654,
},
["Tromba de semillas"] = {
425117,
425118,
},
["Engendrar cera"] = {
425123,
443872,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Pluma de hada de Q'onzu"] = {
425126,
},
["Recuperado recientemente"] = {
425128,
},
["Imagen del intruso"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Llamamiga"] = {
425132,
425134,
425144,
},
["Devolver elemento resuelto"] = {
425135,
},
["Test WS Replacement"] = {
425150,
},
["Rugido galvanizador"] = {
425152,
},
["Marca sañosa"] = {
425154,
425180,
},
["Marca radiante"] = {
425156,
},
["Maintain Summons [DNT]"] = {
425157,
463219,
},
["Dummy Ping - Done [DNT]"] = {
425159,
},
["Trigger Spell, Controller [DNT]"] = {
425160,
},
["Sky Battle Time [DNT]"] = {
425161,
},
["Dummy Aura, validates client scene [DNT]"] = {
425162,
},
["Ping to cancel summoned dragon mount [DNT]"] = {
425164,
},
["Grant Kill Credit: Q'onzu Rumor [DNT]"] = {
425167,
},
["Abandon Spell - Cancel Aura [DNT]"] = {
425174,
434631,
436283,
436572,
1219042,
1220397,
},
["Teletransportarme"] = {
425175,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["El telar magnífico"] = {
425196,
},
["Velen Guardian [DNT]"] = {
425199,
425201,
},
["Hatuun Guardian [DNT]"] = {
425202,
425203,
},
["Destroy First Crystal [DNT]"] = {
425208,
},
["Destroy Crystal [DNT]"] = {
425221,
425286,
425287,
425320,
425322,
},
["Cover [DNT]"] = {
425222,
425223,
1229006,
1229009,
1229010,
1229011,
1229012,
1251422,
1295931,
},
["Estabilidad despierta"] = {
425240,
425244,
425248,
426924,
426927,
426928,
},
["Fuego inestable"] = {
425241,
},
["Portal al Sueño Esmeralda"] = {
425242,
},
["Flor del Sueño"] = {
425249,
425468,
425469,
425470,
425596,
425793,
425962,
425963,
425964,
426161,
426334,
},
["Somnobúho"] = {
425250,
},
["Contrato: Celadores Oníricos"] = {
425263,
425305,
425306,
425308,
},
["Fel Effects [DNT]"] = {
425278,
},
["Postura de hacha y cuchillo"] = {
425282,
},
["Postura de hacha espada"] = {
425283,
},
["Crear vela"] = {
425288,
425289,
},
["Sueños carbonizados"] = {
425298,
425299,
},
["Hongoexplosión"] = {
425315,
425318,
425319,
},
["Porrazo de vela"] = {
425324,
425328,
428230,
443870,
},
["Draco extravagante floreciente"] = {
425338,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Llama de Fyr'alath"] = {
425345,
428960,
428961,
429014,
430442,
431300,
431301,
431302,
},
["Raíces de Amirdrassil"] = {
425346,
432427,
432428,
},
["¡Bombomba!"] = {
425347,
},
["Equipo de ensueño"] = {
425360,
425361,
425362,
425389,
},
["Fuego cauterizador"] = {
425363,
},
["Engendro de antárbol"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["Abalanzamiento piroclásmico"] = {
425374,
425376,
},
["[DNT] Make player eligible for superbloom"] = {
425375,
},
["[DNT] Rambleshire Conversation Starter"] = {
425377,
},
["[DNT] Overheated"] = {
425378,
427558,
},
["Pulso llameante"] = {
425381,
425384,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["[DNT] Rambleshire Training Aura"] = {
425387,
},
["Infernocorazón"] = {
425388,
425390,
},
["Ráfagas de llamas"] = {
425392,
425395,
425396,
430040,
},
["Aliento sofocante"] = {
425394,
425459,
},
["Control remoto del S.O.D.I."] = {
425399,
428367,
430206,
430227,
},
["Espinas oníricas"] = {
425402,
425407,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Guardián espiritual lobo"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Reptadraco de Gladiador verdeante"] = {
425416,
},
["Guardián espiritual pantera"] = {
425426,
425427,
},
["Guardián espiritual alado"] = {
425432,
425434,
},
["Vides virulentas"] = {
425437,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Espinas llameantes"] = {
425441,
425448,
426203,
426206,
426209,
},
["Sargento Galletita"] = {
425454,
},
["Tormenta de pétalos"] = {
425455,
425456,
425457,
1259716,
},
["Corazón máculo"] = {
425461,
},
["En apuros"] = {
425471,
448272,
},
["Bendición del Sueño"] = {
425478,
425479,
426309,
429709,
},
["Ascuas oscuras"] = {
425484,
426375,
},
["Fuertemente perfumado"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Fauce infernal"] = {
425492,
425494,
429672,
},
["Forma de pato"] = {
425493,
},
["Agresión acorralada"] = {
425495,
425496,
},
["Semilla de rápido crecimiento"] = {
425503,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Ascuas cercenadas"] = {
425509,
},
["Idle Ping [DNT]"] = {
425511,
},
["Descarga onírica"] = {
425516,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Tormenta de Fuego turbulenta"] = {
425527,
425530,
429707,
},
["Fatiga onírica"] = {
425531,
},
["Mensaje urgente de Melsysra"] = {
425532,
},
["Mordisco fervoroso"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Frenesí tálpido"] = {
425536,
},
["Descanso del viento"] = {
425537,
425663,
},
["Vuelo raso presto"] = {
425539,
},
["Descarga onírica pesada"] = {
425540,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["La Llama sagrada"] = {
425544,
},
["Protective Ward [DNT]"] = {
425545,
},
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["Bocado cruel"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Muro de odio"] = {
425571,
},
["Bomba destellante"] = {
425576,
425592,
425602,
425607,
425652,
433135,
},
["Recolectar cera"] = {
425577,
},
["Presencia enriquecedora"] = {
425579,
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["Insignia de los Celadores Oníricos"] = {
425586,
425587,
425588,
425590,
429240,
},
["Explosión nocturna"] = {
425594,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
},
["Llama potenciadora"] = {
425606,
425610,
},
["Cosmetic Aura: STINK [DNT]"] = {
425608,
},
["Cosmetic Aura: STINK 2 [DNT]"] = {
425613,
},
["[DNT] Sansok Greeting - Welcome"] = {
425620,
},
["[DNT] Sansok Greeting - Can you help?"] = {
425622,
},
["[DNT] Sansok Greeting - Thank you"] = {
425623,
},
["[DNT] Summon Spriggan"] = {
425625,
428328,
},
["Axe Corpse"] = {
425632,
},
["Sword Corpse"] = {
425633,
},
["Knife Corpse"] = {
425634,
},
["[DNT] First Clue Found"] = {
425635,
},
["[DNT] Second Clue Found"] = {
425636,
},
["[DNT] Third Clue Found"] = {
425637,
},
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["¡Bombombas fuera!"] = {
425641,
},
["[DNT] Get Bombs"] = {
425642,
},
["Raíces de fatalidad"] = {
425648,
425659,
425660,
},
["Toxina de vainete"] = {
425650,
425658,
},
["Pluma caída"] = {
425655,
425656,
425657,
427652,
429592,
429908,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Misil de Latigazo de llama de las Sombras"] = {
425664,
},
["¡Tótem listo!"] = {
425665,
},
["Remove Corpse"] = {
425666,
},
["Invocar tótem de Roska"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Invocar garrasombría esquivo"] = {
425678,
},
["Invocar garrasombría picoférreo esquivo"] = {
425679,
},
["Invocar garfasueño esquivo"] = {
425680,
},
["Invocar erizapúas esquivo"] = {
425682,
},
["Invocar erizapúas pellejozarza esquivo"] = {
425683,
},
["Invocar sable onírico esquivo"] = {
425684,
},
["Invocar ciervo del claro esquivo"] = {
425687,
},
["Invocar sable onírico dienteluna esquivo"] = {
425688,
},
["Invocar ciervo del claro pezuñapresta esquivo"] = {
425689,
},
["Cuna de la Naturaleza"] = {
425693,
},
["[DNT] Look Normal"] = {
425696,
},
["Disolución del Sueño fuera y dentro"] = {
425699,
},
["Rastreador de eventos"] = {
425700,
465907,
465911,
465912,
465913,
465914,
465915,
465916,
465918,
465919,
465920,
465921,
465922,
465923,
465924,
465925,
465926,
465927,
465928,
465929,
465930,
465931,
465932,
465933,
465934,
465935,
465936,
465937,
},
["Latigazo de llama de las Sombras"] = {
425701,
},
["Porrazo Arcano"] = {
425706,
},
["Manía creciente"] = {
425709,
},
["Descomposición cinérea"] = {
425719,
425721,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Muy cansado"] = {
425739,
},
["Perdidos en la oscuridad"] = {
425751,
},
["Frutadragón en vinagre iridiscente"] = {
425763,
},
["Cancel Rider Cast [DNT]"] = {
425766,
},
["[DNT] Mass Cancel WAT"] = {
425767,
},
["De-Energize Object Clone Ping [DNT]"] = {
425768,
},
["Don de Fusión de las Sombras"] = {
425769,
425775,
},
["Sabiduría añeja"] = {
425770,
},
["Coloca Segundo aliento en la barra de acción"] = {
425783,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Collision Warning Trigger"] = {
425786,
},
["Velador de recuerdos"] = {
425788,
},
["Invocar pielespina floreciente esquivo"] = {
425792,
},
["Sudario del protector"] = {
425795,
},
["Invocar celadora del claro verdeante esquiva"] = {
425799,
},
["Inferno envolvente"] = {
425800,
425822,
},
["[DNT] Caerheart 04 Phasing"] = {
425802,
},
["[DNT] Caerheart 04 Phasing Undo"] = {
425803,
},
["[DNT] Received Tracing Instructions"] = {
425811,
},
["[DNT] Received Racing Instructions"] = {
425812,
},
["Botella de luz"] = {
425813,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Polen llameante"] = {
425816,
},
["Savia llameante"] = {
425819,
425820,
},
["Quemadura de polen"] = {
425821,
},
["Llega la oscuridad"] = {
425825,
449667,
451026,
451032,
453859,
},
["Golpes furiosos"] = {
425830,
},
["Base transombrada"] = {
425837,
},
["Esencia incandescente"] = {
425838,
426327,
430170,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Viaje en barco - Fundido a negro"] = {
425840,
425981,
},
["NPC Interact Aura"] = {
425841,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Murkamorfoseado"] = {
425846,
},
["Aliento del Sueño"] = {
425847,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Evitar"] = {
425857,
425860,
1233678,
1233798,
},
["Alimentarse en la oscuridad"] = {
425875,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Inferno buscador"] = {
425880,
425884,
425885,
426010,
426018,
426067,
426074,
426144,
426146,
428892,
430327,
},
["Crecimiento en llamas"] = {
425888,
425889,
425890,
428636,
430020,
},
["Runa vantus: Tuercerraíces"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Runa vantus: Igira la Cruel"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Runa vantus: Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Runa vantus: El Consejo de los Sueños"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Runa vantus: Larodar"] = {
425900,
425909,
425921,
425929,
},
["Runa vantus: Tindral Sabioveloz"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Runa vantus: Arderon"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["Runa vantus: Fyrakk el Llameante"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["Runa vantus: Nymue"] = {
425904,
425910,
425922,
425930,
},
["Runa vantus: Amirdrassil, la Esperanza del Sueño"] = {
425914,
425915,
425916,
425954,
},
["Runa vantus: Larodar, Vigilante de las Llamas"] = {
425938,
425947,
},
["Runa vantus: Nymue, Tejedora del Ciclo"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Prole rescatada"] = {
425953,
428261,
},
["Reptadraco sinuoso: barbilla peluda"] = {
425958,
},
["Draco Ala Abisal de las grutas: mandíbula con pinchos"] = {
425959,
},
["Draco Ala Abisal de las grutas: barbilla con zarcillos"] = {
425961,
},
["Libro de potenciación"] = {
425968,
},
["Descarga de Naturaleza"] = {
425970,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Grímpola de Leyenda Verdeante"] = {
425994,
},
["Potenciación de esencia efímera en eco"] = {
425996,
},
["Explosivos inestables"] = {
425997,
425998,
425999,
},
["Somnolencia de flor de paz"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["Ruptura vital"] = {
426017,
426032,
426056,
429174,
},
["Tiempos de carrera: carrera por invitación de Ysera"] = {
426026,
},
["Tiempos de carrera: sprint humeante"] = {
426027,
},
["Tiempos de carrera: aventura veridiscente"] = {
426028,
},
["Tiempos de carrera: ribera serpenteante"] = {
426029,
},
["Tiempos de carrera: confluencia arbórea"] = {
426030,
},
["Tiempos de carrera: paseo esmeralda"] = {
426031,
},
["Increase Size - Cosmetic"] = {
426033,
449967,
},
["Ensoñito"] = {
426037,
},
["[DNT] VS Mode Start"] = {
426041,
},
["[DNT] VS Mode Client Scene Aura"] = {
426046,
},
["Equiparse con escudo"] = {
426047,
},
["Validation Aura [DNT]"] = {
426050,
440074,
465043,
1226626,
1231187,
},
["Kill Credit Send [DNT]"] = {
426051,
428132,
428133,
428134,
428135,
429156,
},
["Kill Credit Send Offering Choice [DNT]"] = {
426052,
},
["[DNT] Combat Threat Reset"] = {
426054,
426055,
},
["Irreconocible"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Azulaco"] = {
426060,
},
["Aroma tóxico"] = {
426071,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Marca del somnobúho durmiente"] = {
426075,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["Salva de toxinas"] = {
426079,
},
["[DNT] VS Mode Vehicle Interact"] = {
426081,
},
["[DNT] VS Mode Vehicle Controller Aura"] = {
426089,
},
["Contribuir con remanente radiante"] = {
426092,
433208,
442523,
442524,
},
["[DNT] Sleepy Sheep Renaming"] = {
426095,
},
["[DNT] VS Mode Vehicle Target Channel"] = {
426099,
},
["(DNT) Cargo - Crystal"] = {
426105,
},
["[DNT] Force Face Camera Creature"] = {
426112,
},
["Devolver hoja"] = {
426113,
},
["Cuchilla retorcida"] = {
426114,
426253,
427430,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Teletransporte a: Amanecer del Infinito"] = {
426121,
},
["Establecer mapa de piedra angular: Amanecer del Infinito: la Caída de Galakrond"] = {
426122,
},
["Establecer mapa de piedra angular: Amanecer del Infinito: el Ascenso de Murozond"] = {
426123,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Luzoscura"] = {
426127,
426152,
},
["Teletransporte a: Trono de las Mareas"] = {
426132,
426464,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["Escarabajo natosueño"] = {
426137,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Cone Attack"] = {
426141,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["Test Script (DNT)"] = {
426143,
},
["Mente paranoica"] = {
426145,
},
["Pezuñasueño"] = {
426148,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["Hiedra"] = {
426156,
},
["Memorie"] = {
426168,
},
["Crear fibra de plumas de somnobúho"] = {
426169,
},
["Prueba de Hechizo de cobertura de objetivo"] = {
426170,
},
["Crear marca del somnobúho durmiente"] = {
426172,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Robando plumas con cuidado"] = {
426183,
},
["Siestez"] = {
426187,
},
["Ronquidos"] = {
426193,
},
["Statue Shrine Visual"] = {
426204,
},
["Resucitado recientemente"] = {
426208,
465627,
},
["Flujo de vida"] = {
426211,
},
["Wolf Treasure Stalker [DNT]"] = {
426216,
},
["[DNT] Abort"] = {
426220,
},
["Velen Stone [DNT]"] = {
426222,
},
["Hatuun Stone [DNT]"] = {
426224,
},
["Romuul Stone [DNT]"] = {
426226,
},
["Ataanya Stone [DNT]"] = {
426227,
},
["Arzaal Stone [DNT]"] = {
426228,
},
["Boros Stone [DNT]"] = {
426229,
},
["Nobundo Stone [DNT]"] = {
426230,
},
["Ishanah Stone [DNT]"] = {
426231,
},
["Naielle Stone [DNT]"] = {
426234,
},
["Akama Stone [DNT]"] = {
426238,
},
["Coalescencia llameante"] = {
426242,
426249,
426256,
431314,
431315,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Actualizador de interacción"] = {
426250,
},
["Stone Credit [DNT]"] = {
426255,
},
["Piropuñetazo"] = {
426259,
426260,
440627,
},
["Llama incesante"] = {
426261,
426265,
440625,
},
["Ensueño ígneo de Larodar"] = {
426262,
},
["Chi-Ji, la Grulla Roja"] = {
426268,
437072,
437108,
},
["Barrera de zarzas"] = {
426269,
426297,
426382,
},
["Corazón roto"] = {
426271,
},
["Recién arrancada"] = {
426272,
},
["Mareas de Kul Tiras"] = {
426274,
},
["Llave con una mano"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
},
["Bendición salvaje de Zandalar"] = {
426276,
},
["Susurros de Rasganorte"] = {
426279,
},
["Luz de los Reinos del Este"] = {
426280,
},
["Rastros de la Fuente de la Noche"] = {
426281,
},
["Maestría con especias pandaren"] = {
426282,
},
["Herida final"] = {
426284,
},
["Incendio forestal"] = {
426285,
426286,
426290,
426305,
},
["Delirios de grandeza de Arderon"] = {
426288,
},
["Atadura llameante"] = {
426295,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Rising Flames [DNT]"] = {
426304,
},
["Infección del Vacío"] = {
426308,
426314,
},
["Quintaesencia soñadora"] = {
426312,
},
["Kal'andu"] = {
426319,
},
["Zarzas restauradoras"] = {
426321,
},
["Zarzas vigorizadoras"] = {
426322,
},
["Pluma de amigo"] = {
426328,
},
["Yelmo de sueño floreciente"] = {
426332,
426386,
},
["Party Visible [DNT]"] = {
426333,
},
["Marca del umbramelena"] = {
426335,
},
["¡Extinguir!"] = {
426337,
426342,
},
["Pesadilla cruel de Igira"] = {
426339,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Fantasía rapaz de Tindral"] = {
426341,
},
["Semillita"] = {
426343,
},
["Mal de ojo"] = {
426352,
},
["Marca del sable onírico de mirada aguda"] = {
426354,
},
["Polvoristo"] = {
426355,
},
["Somnolillo"] = {
426357,
},
["Antorcha de cueva de Attica"] = {
426360,
443037,
},
["PRUEBA - Tótem de índice de tiempo de reutilización de la IA rápida"] = {
426363,
},
["Oscuridad fría"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Tajo de Flama Oscura"] = {
426368,
426369,
426370,
426371,
426373,
426374,
426392,
},
["Calcetines festivos"] = {
426377,
426379,
},
["Botella de perfume desechada"] = {
426380,
},
["Examinar cajón sospechoso"] = {
426381,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Raíces protectoras"] = {
426385,
},
["Gujaespino agostador"] = {
426387,
427160,
},
["Sueño durmiente"] = {
426388,
426603,
},
["Polen corrosivo"] = {
426390,
},
["Sueño floreciente"] = {
426391,
426409,
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Metamorfosis ígnea"] = {
426398,
429143,
},
["Explosión de espinas"] = {
426405,
},
["Salva de piedras"] = {
426407,
426408,
426417,
},
["Teletransporte a: Vergel Eterno"] = {
426410,
},
["[DNT]Empowered Feather Visual"] = {
426413,
432367,
},
["Sootsnout Target [DNT]"] = {
426418,
426419,
},
["Proyectarse en el Sueño"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Marca del sable onírico perenne"] = {
426426,
},
["Portal del Sueño"] = {
426427,
426428,
426529,
426530,
428959,
429343,
429849,
430411,
430412,
},
["Ciudadano de la Llama"] = {
426431,
426486,
},
["Sobre alas ardientes"] = {
426432,
426480,
426481,
},
["Atadura verdeante"] = {
426434,
426468,
426474,
426552,
426554,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Reducción de daño de lugarteniente kóbold"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Disipación en masa mejorada"] = {
426438,
},
["Marca del garfasueño azabache"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428396,
428640,
428754,
428755,
428756,
1227057,
},
["Recuperación de Explosión de espinas"] = {
426450,
},
["Marca de la matriarca garfasueño"] = {
426455,
},
["Marca del garfasueño floreciente"] = {
426457,
},
["Escama del pezbigotes prismático"] = {
426459,
},
["Marca del erizapúas verdeante"] = {
426460,
},
["Muestra de pelaje de erizapúas polinizado"] = {
426462,
},
["Marca del garrasombría margoso"] = {
426465,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["Marca del garrasombría nevado"] = {
426473,
},
["Marca del sueñovenado exuberante"] = {
426475,
},
["Marca del sueñovenado áurico"] = {
426476,
427956,
},
["Marca del sueñovenado humeante"] = {
426477,
},
["Pluma del somnobúho llameante"] = {
426478,
},
["Marca del oso rúnico hibernante"] = {
426483,
},
["Runa sobrecargada"] = {
426484,
},
["Garra bendecida por la luna"] = {
426485,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["Raíces Nudosas"] = {
426500,
426513,
426514,
463433,
},
["[DNT] Tracking Quest: Troll Heritage"] = {
426505,
},
["DNT - Valdrakken Accord - Rank 26 - Netherdrake and Whimsydrake Armor Fixup"] = {
426509,
},
["DNT - Loamm Niffen - Rank 19 - Netherdrake and Whimsydrake Helm Fixup"] = {
426510,
},
["[DNT] Beckon Ping"] = {
426518,
},
["Prueba de duende de fuego"] = {
426528,
},
["Disparar conversación"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["Aparición de azotador"] = {
426532,
},
["Tormento agostador"] = {
426535,
},
["Hociquete"] = {
426539,
},
["Elmer"] = {
426540,
},
["Descarga rúnica"] = {
426541,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Enebro"] = {
426545,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["Zarza abrasadora"] = {
426548,
426616,
426617,
},
["[DNT] Music Aura"] = {
426550,
},
["Llama aniquiladora"] = {
426553,
426564,
},
["Señales de advertencia"] = {
426555,
},
["¡Muestra gratuita!"] = {
426556,
},
["Hidromiel de Tragoceniza"] = {
426557,
426558,
426562,
434695,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["Vínculo efímero"] = {
426563,
},
["¡EN LLAMAS!"] = {
426565,
},
["Plaga de la naturaleza"] = {
426568,
},
["Dolor de Lukou"] = {
426572,
},
["Encontrar atadura"] = {
426573,
},
["Cura del esqueje"] = {
426575,
},
["Carga fundida"] = {
426578,
},
["Secreto aturdidor"] = {
426588,
},
["Bilis glotona"] = {
426590,
},
["Arte sombrío"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Asalto serpenteante"] = {
426618,
428291,
},
["Hologema de repuesto"] = {
426620,
426621,
426622,
},
["Agradecimiento de esqueje"] = {
426624,
426631,
},
["Brazo fuerte"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Escapada romántica"] = {
426636,
},
["Escapada emocionante"] = {
426637,
},
["Escapada relajante"] = {
426638,
},
["Desanimado"] = {
426641,
},
["Esqueje de antárbol humeante"] = {
426642,
427177,
},
["Tromba de ácido"] = {
426645,
426727,
432393,
432394,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Amistad eterna con Pip"] = {
426647,
},
["Bastón de canto de la grulla"] = {
426648,
},
["Escapada a las Colinas Pardas"] = {
426654,
},
["Fuego fatuo servicial"] = {
426658,
},
["Mandíbulas de cuchilla"] = {
426659,
426660,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Champiñones salvajes"] = {
426669,
429680,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Amistad eterna con Urctos"] = {
426672,
},
["Mandíbulas eléctricas"] = {
426673,
426675,
426681,
448002,
},
["Amistad eterna con Aerwynn"] = {
426676,
},
["Descarga de llamavela"] = {
426677,
},
["Poste para búhos"] = {
426679,
},
["Corteza de Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Andanada volátil"] = {
426684,
426685,
},
["Salpicadura volátil"] = {
426689,
},
["[DNT] Bee Flower"] = {
426704,
},
["[DNT] Lasher Flower"] = {
426705,
},
["[DNT] Critter Flower"] = {
426706,
},
["Alimaña curiosa"] = {
426709,
427314,
},
["¡Eso no era una flor!"] = {
426711,
},
["Oscuridad en colapso"] = {
426712,
426713,
426714,
426715,
426717,
426719,
426720,
426721,
426722,
426723,
426724,
445996,
446008,
},
["Destrucción inexorable"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Emblema de celador onírico"] = {
426729,
427475,
427623,
428818,
428836,
428839,
428890,
428980,
428982,
},
["Llama corruptora"] = {
426733,
427429,
},
["Rompecaparazones"] = {
426741,
},
["[DNT] Fiery Ancient Achievement Stalker - Spawn Cosmetics"] = {
426744,
},
["[DNT] Fiery Ancient Achievement Stalker - Area Trigger"] = {
426749,
},
["[DNT] Fiery Ancient Achievement Stalker - On Fire Aura"] = {
426750,
},
["[DNT] Despawn Sprucecrown and Clarelle"] = {
426755,
},
["Asistencia de mazmorra"] = {
426756,
},
["Cámara prestada"] = {
426767,
426769,
},
["Arrebato del Vacío"] = {
426771,
426786,
},
["Hacer una foto"] = {
426772,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Lluvia de fuego"] = {
426785,
426788,
426789,
426795,
426843,
426844,
426977,
},
["Descomposición sombría"] = {
426787,
426793,
451101,
451102,
},
["Explosión de la nada"] = {
426796,
426797,
426808,
426835,
1216048,
1247419,
1247495,
1254900,
1254910,
1254927,
1266971,
},
["Olla destruida"] = {
426799,
426856,
426857,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Esporas replicantes"] = {
426809,
},
["Don de Urctos"] = {
426810,
432329,
},
["Corrupción de la llama de las Sombras"] = {
426815,
},
["Florecilla inofensiva"] = {
426817,
},
["PH.Melee spell"] = {
426818,
},
["Ídolo de serpiente enroscada"] = {
426827,
426840,
427056,
427057,
427058,
},
["Alcance"] = {
426828,
426829,
426830,
},
["Guadaña de Santificación"] = {
426838,
426839,
429417,
429419,
432470,
},
["Fusión fría"] = {
426845,
426846,
426849,
},
["Esclusa"] = {
426853,
460685,
462053,
1246744,
},
["Salva de naturaleza"] = {
426854,
428995,
},
["Carne humeante"] = {
426858,
},
["Escapada a Nagrand"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Disolución de propagallamas"] = {
426864,
426867,
426868,
426870,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Portacera"] = {
426879,
426885,
},
["Conversión umbría"] = {
426880,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Bolsa reluciente de blasones de ensueño de draco"] = {
426882,
},
["¡Capón!"] = {
426883,
432135,
456823,
1233209,
},
["Escapada a Feralas"] = {
426886,
},
["Devorador de luz"] = {
426887,
},
["Golpe de hendidura"] = {
426890,
},
["Perdigón pesado"] = {
426891,
},
["Sujetando una vela"] = {
426892,
426896,
},
["Vacío vinculante"] = {
426893,
426938,
426968,
},
["Sujetando una espada"] = {
426899,
},
["[DNT] Clone Despawn"] = {
426903,
427614,
445253,
1237034,
1245147,
1266352,
},
["[DNT] Durzan Stun"] = {
426904,
},
["[DNT] Durzan Fed"] = {
426909,
},
["Armonizado recientemente con"] = {
426910,
},
["Sosteniendo una carta"] = {
426915,
},
["Sosteniendo flores"] = {
426918,
443809,
},
["Aire inestable"] = {
426921,
},
["Sosteniendo un libro de favores"] = {
426922,
},
["Copos de pescado"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Nidada centelleante de blasones de ensueño de vermis"] = {
426937,
},
["Ramo veridiscente de blasones de ensueño de Aspecto"] = {
426939,
},
["Montón de cera"] = {
426941,
},
["Penumbra emergente"] = {
426943,
},
["Impulso de pescado"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Dentro del túnel secreto"] = {
426954,
},
["Garfasueño de primarea"] = {
426955,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Disolver piedras de recuerdos"] = {
426959,
426960,
431426,
},
["Invocar mota del Sueño"] = {
426961,
},
["Consumido por el fuego"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["Bolsa de blasones de ensueño de draco"] = {
426966,
},
["Whisper"] = {
426970,
426971,
},
["Disrupción espacial"] = {
426974,
426982,
},
["Avalancha de cenizas"] = {
426986,
426989,
1281525,
1281526,
},
["Cenizas abrasadoras"] = {
426991,
},
["Llevando una barrica de vino"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Llevando un cachorro"] = {
427006,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["[DNT] Rum Trigger"] = {
427013,
},
["Orden de Pip"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Barrera del Sueño"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["Frenesí de enjambre"] = {
427035,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["Garfasueño ocre"] = {
427041,
},
["Garfasueño nevadito"] = {
427043,
},
["Tótem de viento de Roska"] = {
427046,
427048,
},
["Yvelyn"] = {
427050,
427051,
427827,
427839,
427845,
},
["Oportunista"] = {
427054,
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh de la reencarnación"] = {
427064,
427071,
443858,
443988,
},
["Abrazo de Fyr'alath"] = {
427075,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Cuarzo crepitante"] = {
427079,
},
["[DNT]Player Lost Dream Infusion"] = {
427083,
},
["[DNT] Fungarian Mind Rot"] = {
427085,
427094,
427095,
},
["(DNT) Knockback!"] = {
427092,
},
["Ronqui"] = {
427104,
},
["Blue Bandana [DNT]"] = {
427105,
},
["Red Bandana [DNT]"] = {
427107,
},
["Purple Bandana [DNT]"] = {
427108,
},
["Envío de gemas poco comunes"] = {
427109,
},
["Vinculasueños, telar del gran ciclo"] = {
427110,
},
["Envío de diamantes"] = {
427111,
},
["Telaraña de sueños"] = {
427113,
427209,
427212,
427796,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, el pezbigotes de grandes dotes"] = {
427125,
427126,
},
["Indumentaria: Ropa de abrigo elegante de dragón verde"] = {
427129,
},
["Esencia de pez lunar"] = {
427130,
},
["Esencia de pezsol"] = {
427134,
},
["Pescador armonizado"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Potenciación radiante"] = {
427147,
427148,
},
["Potenciación aterradora"] = {
427153,
427154,
},
["La Oscuridad"] = {
427155,
427156,
473435,
},
["Invocar engendros oscuros"] = {
427157,
427158,
},
["Cambio de forma: diente de sable"] = {
427159,
},
["Acoplamiento de esencia"] = {
427161,
427206,
},
["Cambio de forma: ohuna"] = {
427162,
},
["Canalizar luz"] = {
427167,
},
["Cambio de forma: sacudidor"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Infestación fúngica"] = {
427172,
442197,
454199,
1271151,
},
["Experimentación salvaje"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Temor a la penumbra"] = {
427180,
},
["Imbuyendo el rush'kah de mojo"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Piedra de alquimista algariana"] = {
427185,
432421,
},
["Poderío superior"] = {
427187,
427192,
},
["Erupción en espiral"] = {
427197,
427201,
427204,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Vientos vigorosos"] = {
427200,
427202,
427203,
},
["Ajustar energía a un 50%"] = {
427210,
},
["Llamas evisceradoras"] = {
427211,
},
["Neutralizar brebajes"] = {
427214,
},
["Grilletes oníricos"] = {
427215,
},
["Raudal"] = {
427222,
},
["Gran salva de descargas de ceniza"] = {
427223,
427225,
},
["Garfón"] = {
427224,
},
["Rumiantestelar"] = {
427226,
},
["Tótem de tierra de Roska"] = {
427228,
427229,
},
["[DNT] Seeking Inferno"] = {
427233,
},
["Cosmetic - Run, 500%"] = {
427236,
},
["10.2 Dream Wardens Alt Rep Buff Quick Change [DNT]"] = {
427237,
427240,
},
["Reemplazar muerte con ahogamiento (después, congelar)"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Puño fúngico"] = {
427245,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["Contenidos de carro de comida"] = {
427248,
430343,
},
["Commune Visual [DNT]"] = {
427249,
},
["[DNT] Durzan Go Away"] = {
427250,
},
["[DNT] Despawn Self"] = {
427251,
1223937,
},
["[DNT] Failure Teleport"] = {
427253,
},
["¡Rebota!"] = {
427254,
427255,
},
["Arena"] = {
427256,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Trinchasueños cruel"] = {
427265,
},
["Resguardo de serpiente esmeralda"] = {
427266,
},
["Collar uroboreal"] = {
427267,
},
["Resguardo de serpiente rubí"] = {
427268,
},
["Ira de Razageth"] = {
427270,
},
["Llama gemela"] = {
427271,
427276,
1265979,
1265980,
1265991,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["Ceniza dimensional"] = {
427285,
460805,
},
["Cama de hojas improvisada"] = {
427288,
},
["Mitzita"] = {
427289,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Saqueando"] = {
427300,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
434637,
434638,
},
["Visión de spriggan"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Bombardeo cargado"] = {
427323,
427325,
427331,
427332,
432595,
432605,
},
["Punto de apoyo natural"] = {
427324,
},
["Cazador Gilgoblin"] = {
427326,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Sueño proyectado"] = {
427349,
427358,
},
["Ignorar"] = {
427355,
436736,
442611,
465239,
},
["Recorrido de lavasfera"] = {
427371,
},
["Posar para una foto"] = {
427375,
},
["Cicatrices oscuras"] = {
427378,
460135,
},
["Orbe oscuro potenciado"] = {
427379,
450857,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Champiñón saltón"] = {
427381,
},
["Indumentaria: Ajuar de zelote Escarlata"] = {
427383,
},
["Serio"] = {
427385,
},
["Lados"] = {
427387,
},
["[DNT] Spellvis for Drakonid Cup"] = {
427388,
},
["[DNT] Spellvis for Drakonid Jar 01"] = {
427389,
},
["[DNT] Spellvis for Drakonid Bowl 01"] = {
427390,
},
["[DNT] Spellvis for Drafting Compass 01"] = {
427391,
},
["[DNT] Spellvis for Drakonid Fork"] = {
427392,
},
["[DNT] Spellvis for Drakonid Goblet 01"] = {
427393,
},
["Spawn Spell - Repeatable - Artifact Bunny 1[DNT]"] = {
427394,
427481,
427501,
},
["Spawn Spell - Repeatable - Artifact Bunny 2 [DNT]"] = {
427395,
427502,
},
["Spawn Spell - Repeatable - Monster Bunny 2 [DNT]"] = {
427398,
427488,
427504,
},
["Spawn Spell - Repeatable - Monster Bunny 1 [DNT]"] = {
427399,
427486,
},
["Spawn Spell - Repeatable - Rock Bunny [DNT]"] = {
427400,
427489,
427505,
},
["[DNT] Sunny Skies"] = {
427401,
},
["Machaque crepitante"] = {
427402,
},
["[DNT] Respect"] = {
427405,
},
["[DNT] Fight Aura"] = {
427408,
},
["[DNT] Vernon Kill Credit"] = {
427409,
},
["[DNT] Has Sword"] = {
427410,
},
["Sombra fusionada"] = {
427411,
427442,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Oposición ferviente"] = {
427413,
},
["Explosión sofocante"] = {
427415,
427416,
428997,
429000,
},
["[DNT] Dump Gifts"] = {
427418,
},
["A la caza de comida"] = {
427428,
427454,
427457,
},
["Faltriquera de blasones de ensueño de vástago"] = {
427431,
},
["Bálsamo refrigerante adaptable"] = {
427434,
},
["Pieltitilo carmesí"] = {
427435,
},
["Memory Credit [DNT]"] = {
427436,
},
["Major Finds - Artifact Transformation Controller [DNT]"] = {
427438,
},
["Spawn Spell - Repeatable - Unique Find Bunny [DNT]"] = {
427440,
427499,
428184,
},
["Major Finds - Kill Credit Controller [DNT]"] = {
427443,
},
["Guía de la Luz"] = {
427445,
},
["Moco coagulado"] = {
427451,
427452,
427674,
},
["Despertar moco"] = {
427456,
429344,
},
["Moco viscoso"] = {
427458,
},
["Flor tóxica"] = {
427459,
427460,
},
["Nidada de blasones de ensueño de vermis"] = {
427476,
},
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Furia torrencial"] = {
427498,
427500,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Furia terrestre"] = {
427508,
427509,
},
["Carga nociva"] = {
427510,
427511,
427512,
428477,
428478,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Amor propio"] = {
427521,
},
["[DNT] Challenge to Duel"] = {
427523,
430121,
},
["[DNT] Matley Kill Credit"] = {
427524,
},
["[DNT] Choice: Challenge"] = {
427532,
},
["[DNT] Choice: Treats"] = {
427533,
},
["[DNT] Choice: Rest"] = {
427534,
},
["[DNT] Spellvis for Duck Carving 01"] = {
427537,
},
["[DNT] Spellvis for Magnifying Glass 01"] = {
427540,
},
["Mammyth"] = {
427546,
},
["Sombra de loa"] = {
427548,
},
["Imaginala"] = {
427549,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Aterrizaje pesado"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Fisura burbujeante"] = {
427563,
427565,
427672,
},
["Escapada al lago"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Comenzar el ritual"] = {
427572,
},
["Ritual de la prueba de los loa"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["Azote potente"] = {
427580,
427581,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Ira incondicional"] = {
427585,
427590,
427591,
},
["Escombros en erupción"] = {
427588,
427589,
427593,
427594,
427595,
},
["Sello de furia de la Luz"] = {
427596,
427597,
},
["Canal de WAShovelLoop"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Reunión de equipo de ensueño"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Vial lleno"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Tótem de fuego de Roska"] = {
427611,
427613,
428523,
428525,
428541,
},
["Tromba energizada"] = {
427616,
429987,
},
["[DNT] Flower Crown"] = {
427624,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Gorila cachas"] = {
427638,
427666,
},
["Druida de la Llama"] = {
427655,
},
["Machaque primigenio"] = {
427656,
427657,
427658,
427659,
427660,
},
["Ola de choque degenerativa"] = {
427668,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["Alara'shinu"] = {
427676,
},
["[DNT] Cancel Relax"] = {
427677,
},
["Relajándose"] = {
427679,
1298312,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Onda expansiva ígnea"] = {
427681,
},
["Mini Wrathion"] = {
427682,
},
["Reinado de la tiranía"] = {
427684,
427687,
1276748,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
},
["Ráfaga de guijarros"] = {
427690,
427692,
},
["[DNT] Generate Lore Book"] = {
427691,
},
["[DNT] Portal Aura"] = {
427695,
},
["Spawn Spell - Tutorial - Artifact Bunny 1[DNT]"] = {
427698,
},
["[DNT] Thunderstorm"] = {
427699,
},
["¡He cogido el ramo!"] = {
427701,
},
["Géiser en erupción"] = {
427702,
466823,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Corrientes letales"] = {
427708,
427709,
},
["Loaned Dragonriding Mount [DNT]"] = {
427716,
428350,
428352,
428353,
428354,
428355,
428365,
428440,
},
["[DNT] Aggro Spriggans"] = {
427720,
},
["Spawn Spell - Tutorial - Rock Bunny [DNT]"] = {
427723,
},
["Salamatrance"] = {
427724,
},
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
},
["Recuerdo despojado"] = {
427731,
},
["Fel Visual [DNT]"] = {
427734,
1253165,
},
["Distance Tracker [DNT]"] = {
427749,
435344,
435426,
435427,
438612,
1215177,
},
["Oleada del invierno"] = {
427759,
427760,
427761,
427762,
427763,
},
["Géiseres"] = {
427771,
},
["Un fuego interno"] = {
427775,
427918,
1224451,
},
["Danza deflectora"] = {
427776,
427901,
},
["Raya de maná buscacorazones"] = {
427777,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Ojos solo para ti"] = {
427779,
},
["Invocar modulador de simulación de citas"] = {
427782,
},
["Shooting Fire [DNT]"] = {
427784,
},
["Shoot Fire at Air Target [DNT]"] = {
427786,
},
["[DNT] Casting Rebirth"] = {
427787,
},
["[DNT] Donate 1"] = {
427788,
},
["[DNT] Donate 2"] = {
427789,
},
["[DNT] Donate 3"] = {
427790,
},
["[DNT] Donate 4"] = {
427791,
},
["Carrera del caos"] = {
427793,
428160,
428393,
},
["La muerte no se nombra"] = {
427794,
},
["Furia del Sueño"] = {
427795,
},
["Hígado de jabalí muy poco común de perfección prístina"] = {
427797,
427801,
},
["Moruud"] = {
427798,
},
["[DNT] Ringing Bell"] = {
427799,
},
["[DNT] Group Cheer"] = {
427806,
},
["[DNT] Defeated RP VO"] = {
427809,
},
["[DNT] Smolderon + Fyrakk Defeated RP Conversation"] = {
427811,
},
["Combinar los viales"] = {
427813,
},
["[DNT] Donate 4 - Tracker"] = {
427814,
},
["[DNT] Donate 3 - Tracker"] = {
427815,
},
["[DNT] Donate 2 - Tracker"] = {
427816,
},
["[DNT] World State Script"] = {
427818,
},
["[DNT] Create Item - Generic"] = {
427819,
},
["[DNT] Visible Aura"] = {
427820,
},
["Disfrazado de la Llama"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Ajustes de cuentas entrópico"] = {
427823,
427828,
427852,
427854,
},
["Fragmento de sargerita"] = {
427824,
},
["[DNT] Smell Visual"] = {
427829,
},
["[DNT] Send O.D.I.E."] = {
427830,
},
["Crystal Ping [DNT]"] = {
427831,
427832,
427833,
427834,
427835,
},
["Potenciación de inmunidad"] = {
427836,
},
["Engranajerang"] = {
427837,
427841,
427861,
427864,
427877,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["Esporas reactivas"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["Luz lunar fusionada"] = {
427844,
},
["[DNT] Reveal Clues"] = {
427847,
},
["Yelmo despojado"] = {
427849,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Vacío desenfrenado"] = {
427865,
427869,
},
["Vacío expuesto"] = {
427872,
427879,
427880,
427882,
427883,
1226709,
1228151,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["Ventilar la forja"] = {
427894,
},
["Tormenta de descarga de ceniza"] = {
427899,
427919,
427920,
427921,
427922,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["Copias de Pip"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Objeto 1 - Aplicar/mantener aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Envenenamiento"] = {
427938,
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
},
["Creatravesuras varios de Bayalunar"] = {
427939,
},
["Objeto 2 - Aplicar/mantener aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Objeto 3 - Aplicar/mantener aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["Primera luz"] = {
427946,
},
["Miasma lúcido"] = {
427949,
428012,
428474,
},
["Sello de llamas"] = {
427950,
427951,
427952,
1230657,
1230658,
},
["Current Target RP Point [DNT]"] = {
427953,
},
["[DNT] Aura - Disable Autoattack"] = {
427959,
},
["[DNT] Prototype - Attack 01"] = {
427961,
},
["Vínculo llameante"] = {
427964,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Investigando con Tuerceganzúas"] = {
427966,
427967,
430204,
430205,
},
["Talismán de Kevo ya Siti"] = {
427968,
},
["Invocar cornisapados"] = {
427972,
427973,
},
["Orbe de fuego"] = {
427977,
428553,
428556,
428558,
443918,
},
["Infusion Unlock Tracking Quest [DNT]"] = {
427978,
},
["[DNT] Hogger Scenario Marker"] = {
427981,
},
["[DNT] Prototype - Attack Generic"] = {
427990,
},
["Bengala centinela"] = {
427993,
433949,
},
["Cornisapados abrasadores"] = {
427995,
},
["Mandíbulas"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Entrar en la Sala del Despertar"] = {
428002,
459284,
},
["Escarabajo de cobre con joyas"] = {
428005,
},
["Llamar a Romuul"] = {
428007,
428008,
431236,
},
["Explosión de luz"] = {
428011,
448158,
1264696,
},
["Incognitro, la vilcicleta indescifrable"] = {
428013,
},
["Marcha de cornisapo"] = {
428015,
428016,
},
["Salir de la Sala del Despertar"] = {
428017,
},
["Hilo de poder"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Cólera del Sueño"] = {
428023,
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Marca del garfasueño boreal"] = {
428045,
},
["Orbe de choque"] = {
428046,
428048,
},
["Campeón Corno"] = {
428049,
},
["Marca del garfasueño auroral"] = {
428050,
},
["Escarabajo regio dorado"] = {
428060,
},
["Escarabajo de zafiro con joyas"] = {
428062,
},
["Escarabajo de jade con joyas"] = {
428065,
},
["Rugido abrumador"] = {
428066,
},
["Motoinfernal odioforjada"] = {
428067,
},
["Mortocicleta de fuego del Vacío"] = {
428068,
1231057,
},
["Aparecer/Esfumarse"] = {
428070,
},
["Golpes de tempestad"] = {
428071,
428078,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Paseo onírico"] = {
428077,
428102,
428641,
431820,
},
["Indumentaria: Carga de justicia implacable"] = {
428081,
},
["Fusión glacial"] = {
428082,
428083,
428084,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Carga de salto de múrloc"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Blasón de ensueño de vástago"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["Tirando..."] = {
428101,
428123,
},
["[DNT] Fish 2 Ridden"] = {
428104,
},
["[DNT] Fish 3 Ridden"] = {
428105,
},
["[DNT] Fish 4 Ridden"] = {
428106,
},
["Bocaditos de nae'dra"] = {
428110,
},
["Charco de agua"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Cera ilimitada"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Indumentaria: Kit de rastreador Vagayermo"] = {
428119,
},
["Cañón de lava"] = {
428120,
429114,
449129,
449130,
449167,
449169,
},
["Medalla de honor gloriosa"] = {
428121,
432165,
},
["Lente feérica"] = {
428124,
},
["Camuflado"] = {
428125,
},
["[DNT] Bomb Credit"] = {
428127,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Compresión espacial"] = {
428139,
428148,
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["Colisión a baja velocidad"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Runa vinculasombras agitada"] = {
428153,
},
["[DNT] Test Conversation"] = {
428154,
434615,
434617,
434618,
434619,
434620,
434621,
434623,
434813,
434815,
434816,
434817,
434818,
434819,
434821,
434822,
463983,
464222,
},
["[DNT] Prototype - Enemy Spell 01"] = {
428158,
},
["Metal fundido"] = {
428161,
428919,
428922,
430097,
430098,
447401,
},
["[DNT] Cinder Q'onzu Transformation"] = {
428162,
},
["[DNT] Guardian: Dagran Thaurissan II"] = {
428164,
428165,
},
["[DNT] Guardian: Magni Bronzebeard"] = {
428166,
428167,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Infestación creciente"] = {
428177,
},
["Afinidad inestable"] = {
428179,
},
["Infusión de albaza hirviendo"] = {
428180,
429916,
455019,
},
["Omnitormenta"] = {
428181,
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Ráfaga de arañas"] = {
428186,
428187,
},
["Arenas desentrañantes"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["Icono de Mueh'zala"] = {
428189,
},
["Llamar a Lilian"] = {
428190,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Riendas de Anu'relos, Guía de la Llama"] = {
428195,
},
["Brebaje arrojadizo hirviente"] = {
428196,
},
["Canción de chatarra"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Aniquilación arácnida"] = {
428203,
},
["Imagen de espora"] = {
428205,
428206,
},
["[DNT] Reset"] = {
428210,
460431,
461729,
463600,
1266955,
},
["[DNT] Durzan Go Away Test"] = {
428211,
},
["[DNT] Prototype - Ability 2"] = {
428214,
428250,
},
["Invocar orbes"] = {
428215,
428217,
428870,
428875,
},
["Lilian te sigue"] = {
428216,
},
["Indumentaria: Armadura de placas de rompedracos"] = {
428218,
},
["Aura de Quemar alma"] = {
428219,
428245,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Indumentaria: Armadura de placas de guardiaescama"] = {
428222,
},
["Santuario de vela"] = {
428225,
},
["Cicatrices de sufrimiento"] = {
428232,
},
["Indumentaria: Armadura de malla de rompedracos"] = {
428234,
},
["Indumentaria: Armadura de malla de guardiaescama"] = {
428236,
},
["Conductos de ventilación"] = {
428239,
428819,
428820,
429467,
443954,
445541,
462372,
471583,
471646,
},
["Indumentaria: Armadura de cuero de rompedracos"] = {
428240,
},
["Pellejo de demonio"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["Indumentaria: Armadura de cuero de guardiaescama"] = {
428246,
},
["Indumentaria: Armadura de tela de rompedracos"] = {
428247,
},
["Indumentaria: Armadura de tela de guardiaescama"] = {
428248,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Desfibriladores de expedición"] = {
428256,
},
["Arsenal: martillo con pinchos de rompedracos"] = {
428259,
428262,
},
["Arsenal: garrote de rompedracos"] = {
428260,
},
["Arsenal: cuchillo de rompedracos"] = {
428264,
},
["Arsenal: guja de guerra de rompedracos"] = {
428265,
},
["Trúc-ticas sucias"] = {
428268,
429093,
429138,
442334,
},
["Arsenal: hacha de rompedracos"] = {
428270,
},
["Arsenal: escudo de rompedracos"] = {
428272,
},
["Resonancia tejida"] = {
428273,
},
["Arsenal: arma de asta de rompedracos"] = {
428274,
},
["Arsenal: espada magna de rompedracos"] = {
428275,
},
["Arsenal: báculo de rompedracos"] = {
428277,
},
["Reiniciar vueltas decrecientes de plantación de semillas"] = {
428280,
},
["Autorreiniciar vueltas decrecientes de plantación de semillas"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Arsenal: mano izquierda de rompedracos"] = {
428286,
},
["Arsenal: varita de rompedracos"] = {
428287,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Arsenal: pistola de rompedracos"] = {
428289,
},
["Optimizar configuración"] = {
428292,
},
["Aluvión de tridentes"] = {
428293,
428294,
},
["[DNT] Spellvis for Djaradin - Broken Torch 01"] = {
428295,
},
["[DNT] Spellvis for Djaradin - Bloody Mug"] = {
428296,
},
["Dynamite Cosmetic [DNT]"] = {
428298,
},
["[DNT] Spellvis for Djaradin - Ancient Bolt 01"] = {
428299,
},
["[DNT] Spellvis for Djaradin - Deteriorated Banner 01"] = {
428300,
},
["Arsenal: pistola de guardiaescama"] = {
428301,
},
["Arsenal: varita de guardiaescama"] = {
428302,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["Arsenal: mano izquierda de guardiaescama"] = {
428305,
},
["Arsenal: báculo de guardiaescama"] = {
428306,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["Arsenal: espada magna de guardiaescama"] = {
428308,
},
["Regar flor"] = {
428309,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["Arsenal: arma de asta de guardiaescama"] = {
428311,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Arsenal: escudo de guardiaescama"] = {
428313,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["Arsenal: hacha de guardiaescama"] = {
428315,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["Arsenal: guja de guerra de guardiaescama"] = {
428318,
},
["Arsenal: daga de guardiaescama"] = {
428319,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["Arsenal: maza de guardiaescama"] = {
428321,
},
["Arsenal: garrote de guardiaescama"] = {
428322,
},
["Arsenal: espada corta de guardiaescama"] = {
428323,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Invocar gnomos parias"] = {
428333,
428335,
},
["Picadura fundente"] = {
428338,
428339,
430044,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["Garras de arrabio"] = {
428345,
},
["Invocar jefe de tinta"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Invocación vil"] = {
428351,
},
["Pisotón fundente"] = {
428360,
},
["[DNT] Send O.D.I.E. Find Crown"] = {
428368,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 10+ Seconds (DTM)"] = {
428369,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 5+ Seconds (DTM)"] = {
428370,
},
["[DNT] Kill Credit: Departure Witnessed"] = {
428371,
},
["[DNT] Tour Credit"] = {
428372,
},
["Tempestad enfocada"] = {
428374,
428375,
428376,
},
["¡Puntapié!"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1214313,
1214314,
1223347,
1223407,
1243709,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
1292522,
1330890,
},
["Vela despojada"] = {
428379,
453791,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Ritmo terrorífico"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Reconstitución rencorosa"] = {
428394,
},
["Eliminar clones y cancelar conversaciones"] = {
428395,
440741,
458805,
467129,
1314579,
},
["Floreciendo"] = {
428398,
1246343,
1261171,
},
["Tromba tintórea"] = {
428399,
428401,
428405,
428406,
428407,
},
["Núcleo detonante"] = {
428400,
},
["Pringoso"] = {
428403,
428531,
},
["Oscuridad tintórea"] = {
428404,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Invocar tesoro"] = {
428411,
428432,
430742,
433657,
433661,
452835,
452851,
452852,
462631,
462632,
465330,
469206,
469335,
1213906,
1213907,
1213908,
1213909,
1216180,
1216854,
1217086,
1217428,
1238068,
1247231,
1247232,
1247238,
1247239,
1247240,
1247241,
1247242,
1247243,
1247245,
1247246,
1247248,
1257001,
1257002,
1259133,
1259134,
1259272,
1271461,
1278145,
1278146,
1280878,
1286133,
1294167,
1294169,
1298265,
1299575,
1309593,
1309594,
1309622,
1309623,
1309809,
1314035,
1317775,
1320397,
1322662,
1322663,
1322664,
1322665,
1322666,
},
["¡Es hora de machacar!"] = {
428412,
},
["Refresco burbujeante"] = {
428413,
428414,
},
["Visión de los Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["De pesca"] = {
428420,
},
["[DNT] Cancel Fishing"] = {
428421,
},
["[DNT] Goggles"] = {
428422,
},
["Maladaar Teleport [DNT]"] = {
428436,
},
["Rope Bindings - Akuda [DNT]"] = {
428443,
},
["[DNT] Pumpkin Ping"] = {
428445,
},
["Spawn Spell - Unique Find Bunny [DNT]"] = {
428446,
},
["Rope Bindings - Otharia [DNT]"] = {
428447,
},
["Venda de corredor temporal"] = {
428448,
},
["[DNT] Get Plagued"] = {
428449,
},
["Presencia infernal"] = {
428453,
428455,
},
["Arsenal: martillos de tormenta de jinete de la tormenta"] = {
428460,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Exterminio del despertar"] = {
428471,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Vulnerabilidad lúcida"] = {
428479,
},
["Ejecución estimulante"] = {
428486,
428487,
428488,
},
["Disposición caótica"] = {
428492,
428493,
},
["[DNT] Rose Buff"] = {
428494,
},
["Rosa del romance"] = {
428495,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Crescendo llameante"] = {
428508,
428519,
428520,
428535,
},
["Ingredient A Visual"] = {
428509,
},
["Sombra pulsante"] = {
428510,
},
["Ingredient B Visual"] = {
428511,
},
["Ingredient C Visual"] = {
428512,
},
["Ingredient D Visual"] = {
428513,
},
["Ritual diabólico"] = {
428514,
470479,
},
["Extinguido"] = {
428516,
},
["Almas rajadas"] = {
428517,
},
["Secretos de la cábala"] = {
428518,
},
["Arte demoníaco: Señor supremo"] = {
428524,
},
["Explosión de tinta"] = {
428526,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Escupitajo turbio"] = {
428530,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Comprobación de Prueba de combate"] = {
428539,
437423,
1249144,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Antárboles de la luna"] = {
428544,
},
["Detección de temblor"] = {
428546,
428551,
429264,
429276,
431696,
},
["Cubo de chatarra"] = {
428547,
428555,
},
["[DNT] Teleport Out of Scenario Completed"] = {
428550,
},
["Cancel Fire Totem [DNT]"] = {
428552,
},
["[DNT] RP Scene"] = {
428554,
1281314,
1282065,
},
["Sigilos iluminados"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Elección"] = {
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Iniciar festín"] = {
428562,
},
["Invocar madre del caos"] = {
428565,
},
["Invocar señor supremo"] = {
428571,
},
["Iniciar cacería"] = {
428573,
},
["Iniciar asedio"] = {
428574,
},
["Iniciar MM"] = {
428575,
},
["Iniciar cámaras"] = {
428576,
},
["Iniciar investigadores"] = {
428578,
},
["Iniciar olfatobúsqueda"] = {
428579,
},
["Iniciar carga"] = {
428580,
},
["Iniciar falla temporal"] = {
428581,
},
["Iniciar Pico Onírico"] = {
428582,
},
["Iniciar Superfloración"] = {
428583,
},
["Iniciar regalo esmeralda"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Eco de Nihilam"] = {
428587,
},
["Sonido molesto"] = {
428588,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Atacar a 2M > HeridaCombate - Se puede interrumpir"] = {
428593,
},
["Inundación de inmundicia"] = {
428594,
428616,
428617,
428618,
428619,
428632,
},
["Iniciar retirada"] = {
428599,
449866,
},
["Llama ascendiente"] = {
428603,
},
["Flamaforja"] = {
428605,
},
["Vida a guja"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Tinta chorreante"] = {
428621,
428627,
428809,
},
["Pluma de la luna roja de humo"] = {
428622,
},
["Haz de crecimiento invasor"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Llevando un rush'kah"] = {
428638,
448177,
},
["Consolado"] = {
428643,
},
["Salir de las Salas del Despertar"] = {
428649,
},
["Contragolpe ardiente"] = {
428650,
},
["Frenesí chocolateado"] = {
428653,
},
["La Luz de Elune"] = {
428655,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["[DNT]Cosmetic Fireball"] = {
428666,
},
["Revelando los presagios"] = {
428667,
},
["Flujo purificador"] = {
428668,
428672,
428674,
428694,
429332,
431368,
},
["[DNT] Void Zone - Creature Control - Aura - Disable Autoattack"] = {
428671,
},
["[DNT]Cosmetic Flamestrike"] = {
428675,
428676,
428677,
},
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Arsenal: hojas del Templo Susurrante"] = {
428681,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Soltar llama"] = {
428689,
},
["Burbuja de aire"] = {
428690,
430239,
465541,
1306514,
1306516,
},
["Arrojar somnofruta"] = {
428702,
},
["La llamada de la máquina"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Martillo ígneo"] = {
428711,
},
["Group Visible [DNT]"] = {
428712,
},
["[DNT]Kagan Dummy"] = {
428714,
},
["Objective 1 - Step 3 Event [DNT]"] = {
428719,
},
["Anillo de hierbas"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Marca de atacante de ring de hierba"] = {
428729,
},
["Armonía de la arboleda"] = {
428731,
428735,
428737,
},
["Indumentaria: Legado de los draenei"] = {
428734,
1270287,
},
["Ceniza de compañerismo"] = {
428736,
},
["Indumentaria: Símbolos adicionales de Telhamat"] = {
428742,
},
["Indumentaria: Símbolos adicionales de los Embaari perdidos"] = {
428744,
},
["Indumentaria: Robustez del Templo Telhamat"] = {
428745,
},
["Engendro llameante"] = {
428748,
428749,
},
["[DNT] Ahh, Bees!"] = {
428752,
},
["[DNT] Druid Owl RP Ability"] = {
428757,
},
["Port [DNT]"] = {
428759,
},
["Bloqueo de montura"] = {
428760,
},
["Bomba de plumas"] = {
428765,
428766,
428767,
428770,
},
["Cuentas de oración divina"] = {
428768,
},
["Ayudar al Acuerdo de Valdrakken aceptada"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Cría rescatada"] = {
428781,
},
["Caparazón de escarabajo"] = {
428788,
},
["Suministros de arqueología"] = {
428790,
},
["Gigantizador"] = {
428791,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Cosmetic Forge Blast"] = {
428799,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Purified [DNT]"] = {
428808,
},
["Dancing Dreamtalon Kits Summon 2 NE[DNT]"] = {
428810,
},
["Dancing Dreamtalon Kits Summon 3 NW[DNT]"] = {
428811,
},
["Purifier Death [DNT]"] = {
428812,
},
["Garfasueños danzarines"] = {
428814,
428883,
},
["Rosa de la amistad"] = {
428817,
},
["Generic Hint"] = {
428821,
},
["Erupción verdeante"] = {
428822,
428823,
428825,
428834,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["Rosa de la pureza"] = {
428826,
},
["Rosa de la alegría"] = {
428827,
},
["Conexión a tierra"] = {
428829,
428854,
428860,
443957,
},
["Rosa de la independencia"] = {
428830,
},
["Rosa de los sueños cumplidos"] = {
428831,
},
["Rosa de la tragedia"] = {
428832,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["A tierra"] = {
428852,
1233239,
},
["Poder de la naturaleza"] = {
428859,
428866,
449001,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
},
["Rugido pútrido"] = {
428868,
},
["Activar ventilación"] = {
428871,
428877,
},
["[DNT]Dreamtalon Kit 1 Maintain"] = {
428873,
},
["[DNT]Dreamtalon Kit 2 Maintain"] = {
428874,
},
["[DNT]Dreamtalon Kit 3 Maintain"] = {
428876,
},
["Roca aplastante"] = {
428879,
},
["Supresión de conexión a tierra"] = {
428880,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Tormenta de esquirlas"] = {
428884,
},
["¡Entrega de artefactos para Zenata!"] = {
428891,
},
["Golpe rompepiedras"] = {
428894,
},
["Devastación cinérea"] = {
428896,
428901,
428902,
428904,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Sueñotesoro germinado"] = {
428903,
},
["Sueñotesoro floreciente"] = {
428905,
},
["Sueñotesoro en flor"] = {
428906,
},
["Página subastada"] = {
428910,
},
["Círculos con grabados de alma"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Tentáculos constrictores"] = {
428926,
428939,
428942,
},
["Subasta en masa"] = {
428928,
428978,
428981,
},
["Abandonando la Superfloración"] = {
428931,
},
["Premonición de perspicacia"] = {
428933,
438734,
},
["Premonición de consuelo"] = {
428934,
438854,
443526,
459971,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Asfixia cinérea"] = {
428946,
},
["Cuerda de seguridad estropeada"] = {
428947,
},
["Floritura vibrante"] = {
428948,
428949,
428951,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["Sombras de Flama Oscura"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Guantelete fundido"] = {
428962,
428963,
428964,
},
["Guantelete de las Sombras"] = {
428965,
428966,
428967,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Matorral sañoso"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Saquear página"] = {
429004,
},
["Prueba de los loa"] = {
429013,
448476,
},
["Presencia de cambio"] = {
429015,
},
["Hojas corruptoras"] = {
429016,
429017,
},
["Dispersión de vela"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Sobrecarga de corrupción"] = {
429029,
},
["Llamarada imperecedera"] = {
429032,
},
["Teletransporte de Valdrakken al Campamento Central"] = {
429033,
},
["Portal al Campamento Central"] = {
429034,
},
["Tótem de aluvión tormentoso"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Precipitación de oscuridad"] = {
429046,
429047,
429049,
},
["Furiaterrenal"] = {
429051,
429052,
429054,
429057,
},
["Patito valiente"] = {
429053,
},
["Patito salvaje"] = {
429055,
},
["Ácaro primigenio"] = {
429058,
},
["Delay for Stun Visuals - Cloudsong [DNT]"] = {
429059,
},
["[DNT] Fiery Entrance"] = {
429060,
429065,
},
["Transform Invisible [DNT]"] = {
429061,
1281991,
},
["Follaje concentrado"] = {
429062,
},
["Ciervoley"] = {
429064,
},
["Aliviar la frustración"] = {
429066,
},
["Cachorro de fol'ya"] = {
429068,
},
["Salvichasca"] = {
429070,
},
["Barrera de piedra fundida"] = {
429071,
},
["Bramido de aniquilante"] = {
429072,
},
["Vainascarlata"] = {
429073,
},
["Conchaguijarro"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Aura de Mueh'zala"] = {
429081,
},
["Delay for Stun Visuals - Gnarlroot [DNT]"] = {
429082,
},
["Stun Visuals - Elderbranch [DNT]"] = {
429084,
},
["Delay for Stun Visuals - Elderbranch [DNT]"] = {
429085,
},
["Reset Trigger"] = {
429089,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["It's Gonna Blow! [DNT]"] = {
429095,
429096,
},
["[DNT] Invis Vision"] = {
429097,
473228,
},
["Lukou Aura (DNT)"] = {
429100,
},
["Controlador de gesta de la zona maestra"] = {
429102,
445299,
450755,
},
["Avance de gesta de la zona maestra"] = {
429104,
445296,
450753,
},
["Restaurando metales"] = {
429109,
},
["Descarga de aleación"] = {
429110,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Desconexión de gesta de la zona maestra"] = {
429112,
445298,
450751,
},
["Vitalidad infernal"] = {
429115,
434559,
},
["[DNT] Periodic Scaling Spawn"] = {
429126,
429371,
429464,
429471,
432097,
432336,
432337,
432342,
433320,
433393,
433394,
436164,
436165,
436166,
436167,
440109,
440110,
440111,
440112,
445775,
445888,
463177,
464057,
1218296,
1234204,
1234205,
1234206,
1234207,
1237383,
},
["[DNT] Summon Envoy Spirit"] = {
429129,
},
["Baluarte infernal"] = {
429130,
434561,
},
["Tromba de Fuego"] = {
429131,
429134,
1287790,
1287791,
1287792,
1287796,
},
["[DNT] Elemental Barrage - Fire"] = {
429132,
},
["Runa vinculasombras"] = {
429136,
},
["Vitela sófica concentrada"] = {
429137,
429239,
},
["Glifo del camaleón lunar"] = {
429140,
429149,
},
["El camaleón lunar"] = {
429141,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Quemadura retorcida"] = {
429153,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Calor astral"] = {
429166,
},
["Visión terrorífica"] = {
429172,
},
["Acuaexplosión"] = {
429176,
},
["Invocar vendedor ambulante Lenguavermis"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
429702,
},
["[DNT] Elite Loot"] = {
429187,
},
["[DNT] Rare Elite Loot"] = {
429188,
},
["[DNT] Zone Boss Loot"] = {
429189,
463134,
463142,
},
["Puesta de sol romántica"] = {
429190,
},
["Mantener Puesta de sol romántica"] = {
429191,
},
["Luciérnagas a medianoche"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Mantener Luciérnagas a medianoche"] = {
429194,
},
["Mantener Diluvio"] = {
429197,
},
["Dancer Lukou Aura (DNT)"] = {
429203,
},
["Invisible Channel Beam [DNT]"] = {
429205,
},
["[DNT] Witness Ram Brothers Reunited"] = {
429208,
},
["Campeón de la guja"] = {
429211,
},
["Floritura de Caminante del Sol"] = {
429214,
429216,
436465,
},
["Floración abundante"] = {
429215,
},
["Bendición del Sueño Esmeralda"] = {
429219,
429223,
429226,
429929,
429943,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Esporas de prontitud"] = {
429225,
},
["Durabilidad de la naturaleza"] = {
429227,
},
["Escudo del maestro manitas"] = {
429230,
429231,
429232,
436466,
},
["Orden desatado (otro, yo)"] = {
429235,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Sangre de genosaurio coagulada"] = {
429244,
},
["Génesis primigenia"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Búsqueda acuosa"] = {
429257,
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Enriquecimiento acuoso"] = {
429262,
},
["¡¡Socorrooo!!"] = {
429266,
},
["Defensa de Xeri'tac"] = {
429267,
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Filo del arcanista"] = {
429270,
429273,
436459,
},
["Protección anciana"] = {
429271,
},
["Resurgimiento ancestral"] = {
429272,
},
["Portal a Vashj'ir"] = {
429274,
},
["Brutalizado"] = {
429277,
},
["Suelo grueso"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["¡Entrega de artefactos para Roska!"] = {
429291,
},
["¡Entrega de artefactos para Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Coraje del lobo solitario"] = {
429296,
},
["Ajuste de cuentas de la naturaleza"] = {
429297,
429300,
429324,
429326,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Núcleo carbonizado"] = {
429301,
429700,
},
["Portal a Drustvar"] = {
429302,
},
["Resonancia con el Sueño"] = {
429316,
429317,
429323,
429325,
},
["Portal a las líneas temporales"] = {
429322,
},
["Oily Visual"] = {
429330,
},
["Despejar auras de peletería"] = {
429331,
},
["Despejar auras de encantamiento"] = {
429333,
},
["Despejar auras de inscripción"] = {
429334,
},
["Quitar esquivar y parar"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Estandarte onírico de los Aspectos"] = {
429364,
},
["Recuerdos poco equipados"] = {
429376,
},
["[DNT] Hitch"] = {
429392,
},
["[DNT] Heart Visual Aura"] = {
429395,
429397,
},
["[DNT] Heart Visual"] = {
429396,
},
["Expansividad"] = {
429399,
},
["Inspiración de la arboleda"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Fuego de la victoria"] = {
429410,
429412,
436467,
},
["Bendición de dríade"] = {
429415,
},
["Encantamientos potentes"] = {
429420,
},
["Teele"] = {
429423,
},
["Perspicacia del lobo solitario"] = {
429424,
},
["Tótem de ráfaga de tierra"] = {
429427,
},
["Ráfaga de tierra"] = {
429428,
1263871,
},
["Not Used"] = {
429430,
455992,
},
["Excavación grande - Excavación - Busto parlante"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Excavación grande - Tecnoadivinación - Busto parlante"] = {
429440,
429447,
429449,
},
["Large Site - Generic - Talking Head"] = {
429442,
429444,
429454,
429455,
429456,
429457,
430353,
430354,
430356,
},
["Excavación grande - Investigación - Busto parlante"] = {
429443,
429445,
429446,
429450,
429451,
},
["¡La búsqueda de conocimientos!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["Excavación grande - Preparación para el jefe - Busto parlante"] = {
429465,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Indumentaria: Legado de los Lanza Negra"] = {
429468,
},
["Puñalada de pesadilla"] = {
429476,
},
["No llevarte vela"] = {
429479,
429480,
},
["Gancho de calabacín"] = {
429481,
429561,
442382,
},
["[DNT] Alliance Approach Harbor"] = {
429482,
},
["Korgran stealthing to cave"] = {
429484,
},
["Fire Conversation [DNT]"] = {
429486,
429915,
429923,
},
["Empujar rocas"] = {
429488,
},
["Calabacín arrancado"] = {
429489,
},
["[DNT] Devour Essence"] = {
429492,
},
["Teleport to Rubble [DNT]"] = {
429500,
440763,
},
["Rubble Pile Backup [DNT]"] = {
429502,
},
["Clear Rubble [DNT]"] = {
429506,
429508,
},
["Theater Troupe: OPT-IN Aura [DNT]"] = {
429507,
},
["Reset Auras [DNT]"] = {
429509,
453362,
},
["[DNT] Spellvis for Shovel 01"] = {
429510,
},
["Rock Eject [DNT]"] = {
429512,
},
["[DNT] Spellvis for Blacksmith Hammer 02"] = {
429513,
},
["Rubble Despawn [DNT]"] = {
429514,
},
["[DNT] Spellvis for Test Tube 02"] = {
429515,
},
["[DNT] Question Mark"] = {
429516,
},
["Invocar ácaro sombramargo"] = {
429517,
429518,
},
["Guardián lunar"] = {
429520,
430581,
},
["Vocación lunar"] = {
429523,
1253852,
},
["Unleash Corruption - (Reuse)"] = {
429525,
},
["Korgran walks back home"] = {
429527,
},
["Conocimiento lunar"] = {
429530,
},
["Exposición atmosférica"] = {
429532,
430589,
},
["Pelaje brillante"] = {
429533,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Conocimiento astral"] = {
429536,
},
["Lunación"] = {
429539,
},
["Equipo de censura"] = {
429545,
452897,
},
["Suelo corrupto"] = {
429546,
},
["[DNT] Love Letter"] = {
429554,
},
["Energizar magnetita"] = {
429555,
},
["Zapatos de pisotón"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["¡Naranja!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Dominio abisal"] = {
429581,
456323,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["Charco de sangre envenenada"] = {
429588,
},
["[DNT] Spellvis for Garden Shovel 02"] = {
429590,
},
["[DNT] Spellvis for Blacksmith Tongs 01"] = {
429591,
},
["[DNT] Summon Faerin and Anduin"] = {
429605,
},
["[DNT]Beetle Pen Rewards Medium"] = {
429606,
},
["[DNT] Summon Faerin"] = {
429609,
},
["[DNT] Summon Anduin"] = {
429611,
},
["[DNT] Relaxed Sit with Drink"] = {
429612,
430464,
},
["Telar inminente"] = {
429615,
429681,
429682,
429684,
429714,
429785,
},
["Tótem de maleficio"] = {
429622,
429623,
},
["Poderío colosal"] = {
429634,
440989,
},
["Dominio del coloso"] = {
429636,
},
["Experto marcial"] = {
429638,
},
["Sacudehuesos"] = {
429639,
458480,
},
["Cambiar el curso de la batalla"] = {
429641,
},
["Montaña de músculos y cicatrices"] = {
429642,
},
["Sin miedo al dolor"] = {
429644,
},
["El poder crea poder"] = {
429645,
},
["Pulmones poderosos"] = {
429646,
},
["Golpes practicados"] = {
429647,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["Zapatos despojados"] = {
429656,
},
["Sonido enfurecedor"] = {
429664,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["Orden estelar"] = {
429668,
},
["[DNT] Loom Node"] = {
429669,
},
["Llama de vela"] = {
429670,
429675,
429706,
431203,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Café frío"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Evento del teatro [NND]"] = {
429698,
},
["[DNT] Void Zone - Ranged Attacker Behavior Area Trigger Aura"] = {
429703,
},
["[DNT]Snail Go Home Ping"] = {
429705,
},
["[DNT] Void Zone - Ranged Attacker Flee Aura"] = {
429708,
},
["Formando llamas"] = {
429710,
},
["Gesta maestra, jefe previo al evento + Aviso"] = {
429715,
445297,
450750,
},
["Salto de kóbold"] = {
429717,
429718,
429727,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Remy"] = {
429739,
451914,
},
["Cristal cargado"] = {
429741,
429744,
432902,
1236135,
1236169,
1236279,
1241240,
},
["[DNT] Beetle Health Reset"] = {
429745,
},
["Jaina Channel [DNT]"] = {
429751,
429752,
},
["[DNT]Award Small Amount of Beetle Currency"] = {
429755,
},
["[DNT] Elemental Barrage - Water"] = {
429767,
},
["[DNT] Elemental Barrage - Air"] = {
429770,
},
["Tromba de tierra"] = {
429774,
429776,
},
["[DNT] Elemental Barrage - Earth"] = {
429775,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Bocata de nudillos de latón"] = {
429799,
},
["Nudillos de latón de Brax"] = {
429802,
},
["Survivor Credit [DNT]"] = {
429810,
},
["Void Beam [DNT]"] = {
429814,
451443,
451810,
453198,
1254308,
1263483,
},
["[DNT] 10.2.5 AA Technoscrying - WQ - Cancel Scrying Mode"] = {
429815,
},
["Montando en alfazaque"] = {
429816,
},
["Conversación / Crédito de muerte"] = {
429817,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Recuerdos de Teldrassil"] = {
429873,
},
["Espíritu de Teldrassil"] = {
429874,
431585,
},
["Orbes de las Sombras"] = {
429876,
},
["Bocanada de viento"] = {
429877,
429879,
},
["Quítatelo de encima"] = {
429878,
},
["Santuario del aire"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Aire respirable"] = {
429881,
},
["Lanzar poción de maná"] = {
429882,
429883,
},
["Iniciando investigación"] = {
429887,
430355,
430889,
430898,
430920,
430933,
},
["[DNT]Controller Cast See Egg Sac"] = {
429888,
},
["[DNT] Surging Growth"] = {
429891,
429981,
430575,
},
["Toque de Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Penumbra de Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Crueldad de Kerxan"] = {
429902,
},
["Vinculado a las llamas"] = {
429903,
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Usando piedra de alma"] = {
429911,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Máquina infernal"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["Montón de repollos"] = {
429920,
},
["Crear chispa del despertar"] = {
429921,
},
["[DNT] Target Point"] = {
429922,
},
["Subidón de cafeína"] = {
429924,
},
["¡Tren de troggs!"] = {
429925,
},
["Cosechar trufa"] = {
429927,
},
["Repollo"] = {
429928,
429957,
},
["Lanzar antídoto"] = {
429935,
429938,
},
["Blasón despierto de vermis encantado"] = {
429945,
},
["Blasón despierto de Aspecto encantado"] = {
429947,
},
["Blasón despierto de vástago encantado"] = {
429948,
},
["Arcane Beam [DNT]"] = {
429954,
456511,
},
["[DNT] Ramulost Rumors Kill Credit 3X"] = {
429962,
},
["[DNT] Ramulost Rumors Kill Credit Kinnisant"] = {
429963,
},
["[DNT] Ramulost Rumors Kill Credit Langan"] = {
429964,
},
["[DNT] Ramulost Rumors Kill Credit Fuoleim"] = {
429965,
},
["[DNT] Ramulost Rumors Kill Credit Tofstrun"] = {
429966,
},
["[DNT] Ramulost Rumors Kill Credit Silbarspra"] = {
429967,
},
["[DNT] Ramulost Rumors Kill Credit Buhisan"] = {
429968,
},
["Montón de zanahorias"] = {
429971,
},
["[DNT] Awake"] = {
429977,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["¡Cava, alfazaque, cava!"] = {
429979,
},
["[DNT] Impending Loom"] = {
429986,
430367,
430368,
430369,
430370,
430371,
430372,
},
["Misiles salvajes"] = {
429992,
429993,
},
["[DNT] Mysterious Entity"] = {
429994,
},
["[DNT] Slumbering Druid"] = {
429995,
},
["Chatarra llameante"] = {
429996,
429999,
430000,
462373,
462376,
},
["Maleficio acuático"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["¡Palas para Eadweard!"] = {
430028,
},
["¡Libros para Eadweard!"] = {
430033,
},
["Alaridos abrasadores"] = {
430051,
430052,
430053,
430444,
431887,
431888,
},
["[DNT] Talking Head"] = {
430054,
445173,
464218,
1241054,
1242029,
1245165,
},
["Amuleto con joyas de Combatiente dracónico"] = {
430055,
},
["Sello con joyas de Combatiente dracónico"] = {
430056,
},
["Máscara resistente de Combatiente dracónico"] = {
430057,
},
["Pechera resistente de Combatiente dracónico"] = {
430058,
},
["Calzas resistentes de Combatiente dracónico"] = {
430059,
},
["Hombreras resistentes de Combatiente dracónico"] = {
430060,
},
["Guantes resistentes de Combatiente dracónico"] = {
430061,
},
["Botas resistentes de Combatiente dracónico"] = {
430062,
},
["Cubremuñecas resistentes de Combatiente dracónico"] = {
430063,
},
["Cinturón resistente de Combatiente dracónico"] = {
430064,
},
["Capucha de adamantita de Combatiente dracónico"] = {
430065,
},
["Malla de anillas de adamantita de Combatiente dracónico"] = {
430066,
},
["Leotardos de adamantita de Combatiente dracónico"] = {
430067,
},
["Cubrehombros de adamantita de Combatiente dracónico"] = {
430068,
},
["Guanteletes de adamantita de Combatiente dracónico"] = {
430069,
},
["Botines de adamantita de Combatiente dracónico"] = {
430070,
},
["Puños de adamantita de Combatiente dracónico"] = {
430071,
},
["Faja de adamantita de Combatiente dracónico"] = {
430072,
},
["Capa de tela salvaje de Combatiente dracónico"] = {
430073,
},
["Guerrera de tela salvaje de Combatiente dracónico"] = {
430074,
},
["Botines de tela salvaje de Combatiente dracónico"] = {
430075,
},
["Guantes de tela salvaje de Combatiente dracónico"] = {
430076,
},
["Caperuza de tela salvaje de Combatiente dracónico"] = {
430077,
},
["Leotardos de tela salvaje de Combatiente dracónico"] = {
430078,
},
["Hombreras de tela salvaje de Combatiente dracónico"] = {
430079,
},
["Fajín de tela salvaje de Combatiente dracónico"] = {
430080,
},
["Braciles de tela salvaje de Combatiente dracónico"] = {
430081,
},
["Guardabrazos de draconio de Combatiente dracónico"] = {
430082,
},
["Coraza de draconio de Combatiente dracónico"] = {
430083,
},
["Guanteletes de draconio de Combatiente dracónico"] = {
430084,
},
["Grebas de draconio de Combatiente dracónico"] = {
430085,
},
["Yelmo de draconio de Combatiente dracónico"] = {
430086,
},
["Espaldares de draconio de Combatiente dracónico"] = {
430087,
},
["Escarpes de draconio de Combatiente dracónico"] = {
430088,
},
["Guardarrenes de draconio de Combatiente dracónico"] = {
430089,
},
["Medallón de Combatiente dracónico"] = {
430090,
},
["Insignia de prontitud de Combatiente dracónico"] = {
430091,
},
["Emblema de Combatiente dracónico"] = {
430092,
},
["Gafas de tela de Combatiente dracónico"] = {
430093,
},
["Gafas de cuero de Combatiente dracónico"] = {
430094,
},
["Gafas de malla de Combatiente dracónico"] = {
430095,
},
["Gafas de placas de Combatiente dracónico"] = {
430096,
},
["[DNT] Death"] = {
430106,
430158,
430290,
1219173,
1330019,
},
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["Kit de reparación empapado"] = {
430115,
},
["Conducción remota"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Cañón antikobismal"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Asiento alternativo"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Escudo de entropía"] = {
430125,
450628,
},
["Reparación de emergencia"] = {
430128,
430148,
},
["Electrocución dirigida"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["Registro de transporte 8.0"] = {
430135,
},
["Cañón de repuesto"] = {
430138,
},
["Rama de Secacorteza"] = {
430142,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["Hacking Torment"] = {
430150,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Lost Whelp 2 RP Line Aura"] = {
430152,
},
["[DNT]Lost Whelp 3 RP Line Aura"] = {
430153,
},
["[DNT]Lost Whelp 4 RP Line Aura"] = {
430154,
},
["[DNT]Lost Whelp 5 RP Line Aura"] = {
430155,
},
["[DNT]Lost Whelp 6 RP Line Aura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["Crear cieno elemental"] = {
430164,
},
["Devastación templada"] = {
430171,
},
["Corrupción sangrante"] = {
430179,
430183,
430186,
433067,
458017,
},
["[DNT] Phase Start Teleport"] = {
430187,
},
["Kit despojado"] = {
430190,
},
["Orientación para subida de nivel de banda guerrera"] = {
430191,
},
["Mueh'zala Ritual (DNT)"] = {
430196,
},
["[DNT] Pogg Kill Credit"] = {
430198,
},
["[DNT] Make Sheep Unexposed"] = {
430200,
},
["[DNT] Rest Fail"] = {
430201,
},
["Descansar"] = {
430202,
},
["[DNT] Rest Success"] = {
430203,
},
["Unidad de punto de captura de control de vagoneta este"] = {
430211,
},
["Aura de Montar"] = {
430214,
},
["Unidad de punto de captura de control de vagoneta oeste"] = {
430216,
},
["Merodeador gilneano"] = {
430225,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["De cera y llama"] = {
430241,
},
["Purificación fervorosa"] = {
430247,
430248,
430249,
430250,
430267,
430270,
430272,
430545,
430548,
},
["Pródiga"] = {
430253,
462453,
462939,
462940,
470387,
1239024,
1246779,
1279394,
},
["Comandar el Vacío"] = {
430256,
432638,
432914,
469962,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Recuerdos de Gilneas"] = {
430265,
},
["Ram Carrying Crate [DNT]"] = {
430269,
},
["Ram Pulling Wagon [DNT]"] = {
430271,
},
["[DNT] Bad Liver"] = {
430273,
},
["Aparición congelada"] = {
430274,
},
["Sanador arathi"] = {
430281,
},
["Indumentaria: Traje de noble gilneano"] = {
430283,
},
["Purificación ardiente"] = {
430291,
430292,
},
["[PH] Spider"] = {
430294,
430295,
430296,
430297,
},
["[DNT] Reforge Started"] = {
430300,
},
["[DNT] Slag Scatter"] = {
430304,
430305,
430306,
430307,
},
["Selección de profundidad"] = {
430308,
},
["Taumaturgia"] = {
430315,
},
["Profundidades"] = {
430317,
1221194,
},
["[DNT] Sword Trigger - H"] = {
430326,
},
["[DNT] Hug"] = {
430328,
},
["[DNT] All Done"] = {
430329,
},
["Invocar a Remy"] = {
430330,
},
["Lanzar almeja"] = {
430333,
},
["Montón de almejas"] = {
430336,
},
["[DNT] Ringing Bell - Right Hand"] = {
430337,
},
["[DNT] Pirate Jump - Grounded Tracker Aura"] = {
430338,
},
["[DNT] Pirate Double Jump - Cast Aura - Calculate Destination"] = {
430339,
},
["¡Runas para Eadweard!"] = {
430344,
},
["Experimentación meticulosa"] = {
430345,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Instrucciones para la reparación"] = {
430351,
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Pegarse"] = {
430360,
430450,
430451,
431061,
431078,
431116,
436272,
449973,
452765,
460783,
462621,
472805,
472821,
},
["Cepillando huesos"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Ram Brother Permanent FX"] = {
430418,
},
["[DNT] Summon Guardian: Magni Bronzebeard"] = {
430423,
430424,
},
["[DNT] Summon Guardian: Dagran Thaurissan II"] = {
430428,
430429,
},
["[DNT] Streamer Visual"] = {
430446,
},
["Teletransporte en curso..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Devastación radiante"] = {
430462,
1280394,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["Item Level"] = {
430470,
},
["Maldad alimentada por la llama"] = {
430474,
430478,
},
["L2 Credit [DNT]"] = {
430480,
},
["R1 Credit [DNT]"] = {
430481,
},
["R2 Credit [DNT]"] = {
430483,
},
["Barca del amor exquisita"] = {
430487,
430488,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Protección de Brisaveloz"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["Vómito de llama de las Sombras"] = {
430503,
430507,
430519,
431065,
431252,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Grímpola de Leyenda dracónica"] = {
430508,
},
["Mostrar la Luz"] = {
430509,
430551,
},
["Ragged Retch [DNT]"] = {
430514,
430520,
},
["[DNT] Ephemeral Flora"] = {
430521,
430531,
430547,
430553,
430560,
430562,
},
["[DNT] Smoking"] = {
430527,
},
["Auto-Adjuster Highlight 1. Delay Spell [DNT]"] = {
430528,
},
["Flora efímera"] = {
430533,
430563,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC: Equipo minero"] = {
430540,
},
["10.2.5 HSAnn - HS Board - Minion Visual"] = {
430544,
},
["Crate Credit [DNT]"] = {
430552,
440439,
440472,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["¡Aparece Zumbang!"] = {
430557,
},
["Mostrar el farol"] = {
430558,
},
["CM: Puerta abierta"] = {
430561,
},
["Aviso - Reclutar"] = {
430564,
},
["Invocar a Valeir Disparoacero"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Llevando draenita"] = {
430572,
430578,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Aura germinante"] = {
430583,
430588,
},
["Poción de sanación algariana"] = {
430590,
431416,
},
["Poción de maná algariana"] = {
430591,
431418,
},
["Deleite de morador de cuevas"] = {
430592,
431419,
},
["Suero de alma durmiente"] = {
430593,
431422,
},
["Jarabe de pisadas silenciosas"] = {
430594,
},
["Jarabe de revelaciones sorprendentes"] = {
430595,
431432,
431438,
},
["Vial grotesco"] = {
430596,
460074,
460076,
},
["Poción de concentración inquebrantable"] = {
430597,
431914,
},
["Poción de vanguardia"] = {
430598,
431925,
},
["Poción templada"] = {
430599,
431932,
},
["Poción del guepardo renacido"] = {
430600,
431941,
},
["Frasco de agresión templada"] = {
430601,
431971,
},
["Frasco de presteza templada"] = {
430602,
431972,
},
["Frasco de versatilidad templada"] = {
430603,
431973,
},
["Frasco de maestría templada"] = {
430604,
431974,
},
["Frasco de caos alquímico"] = {
430605,
432021,
},
["Frasco de espíritus clásicos sañoso"] = {
430607,
432403,
},
["Frasco de honor sañoso"] = {
430608,
432430,
},
["Alijo desactivador"] = {
430609,
},
["Frasco de la bola de demolición sañoso"] = {
430611,
432452,
},
["Frasco de excepciones redentoras"] = {
430612,
432473,
},
["Ampolla de ingenio concentrado"] = {
430614,
432306,
},
["Ampolla de vista verdadera"] = {
430615,
432265,
},
["Ampolla de ambidexteridad mejorada"] = {
430616,
432304,
},
["Ampolla de estaciones generosas"] = {
430617,
432286,
},
["Bendiciones mercúricas"] = {
430618,
},
["Tormentas mercúricas"] = {
430619,
},
["Tejido volátil"] = {
430620,
},
["Piedra volátil"] = {
430621,
},
["Llamada agorera"] = {
430622,
},
["Penumbra agorera"] = {
430623,
},
["Gloria resplandeciente"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Manos de vela"] = {
430629,
},
["Generación de vigor"] = {
430633,
},
["Conservado"] = {
430635,
},
["Invocar a Gaeret Velhan"] = {
430637,
430639,
},
["Invocar a Lallie Bastionígneo"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Feromonas de Anub'azal"] = {
430649,
440812,
},
["¡Aparece el Yeti Viento Gélido!"] = {
430653,
432249,
},
["¡Aparece el doctor Bum!"] = {
430654,
432251,
},
["Cañón de nave arathi"] = {
430655,
},
["¡Aparece Parches!"] = {
430656,
432248,
},
["[DNT] Spellvis for Drakonid Blade"] = {
430660,
},
["[DNT] Spellvis for Drakonid Spyglass"] = {
430661,
},
["10.2.5 HSAnn - Whizbang - Despawn Visual"] = {
430662,
},
["[DNT] Credit send"] = {
430665,
437031,
445155,
446347,
448408,
459334,
463649,
463965,
1243625,
1243837,
1244948,
1247727,
1248188,
1252627,
1258674,
1258675,
1258821,
1264965,
1266780,
1275844,
},
["Señal de tormentas despiertas"] = {
430666,
},
["Señal de ascuas despiertas"] = {
430668,
},
["Señal de sueños despiertos"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["¡Aparece un robot bum!"] = {
430675,
430691,
430693,
},
["Add Boom Area Trigger"] = {
430676,
},
["Tormenta de falla de Vacío"] = {
430679,
430683,
1252565,
1252577,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Trueno itinerante"] = {
430681,
430684,
},
["Llamando a los loa"] = {
430682,
},
["Falla de Vacío inestable"] = {
430685,
1252578,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Abrazando la entropía"] = {
430692,
},
["Loa Ritual [DNT]"] = {
430695,
},
["Riverbed Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430697,
},
["Cliffside - Clear All + Despawn [DNT]"] = {
430698,
},
["Tower Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430699,
},
["Cliffside Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430700,
},
["Abrazar la sombra"] = {
430704,
451569,
451571,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Canes sombríos"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Cadenas oscuras"] = {
430712,
442391,
442392,
442396,
442399,
},
["[DNT] Create Game Object"] = {
430724,
442540,
442796,
442911,
448414,
451972,
462378,
},
["[DNT] Flowers Trigger"] = {
430725,
430960,
},
["[DNT] Bront Kill Credit"] = {
430726,
},
["Portal: ¿Gala de los regalos...?"] = {
430728,
430729,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi está hablando"] = {
430731,
},
["Ella sigue hablando"] = {
430732,
},
["¿Cuánto más puede durar esto?"] = {
430733,
},
["¡Por fin!"] = {
430734,
},
["Disfraz: kóbold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Regreso de jefe 2"] = {
430739,
},
["Teletransporte de regreso de jefe 2"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Regreso de jefe 3"] = {
430744,
},
["Teletransporte de regreso de jefe 3"] = {
430745,
},
["Espera un minuto..."] = {
430746,
448350,
458107,
},
["Prueba de robot bum"] = {
430749,
},
["Burbuja abisal"] = {
430750,
430761,
},
["Generador de robots bum"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["Cuerno de clamasimas"] = {
430760,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Rifle de tirador de Auebry"] = {
430770,
430772,
430775,
430778,
460610,
},
["Chapel Phase"] = {
430774,
},
["Esencia"] = {
430780,
},
["Ping: Knock Door B [DNT]"] = {
430783,
},
["Ping: Knock Door C [DNT]"] = {
430784,
},
["Ping: Knock Door D [DNT]"] = {
430785,
},
["Ping: Knock Door E [DNT]"] = {
430786,
},
["Ping: AT 1 - Enter Town [DNT]"] = {
430787,
},
["Ping: AT 2 - Market Stall [DNT]"] = {
430788,
},
["Ping: AT 3 - Fountain [DNT]"] = {
430789,
},
["Ping: AT 4 - Rubble [DNT]"] = {
430790,
},
["Ping: AT 5 - Forge [DNT]"] = {
430791,
},
["Ping: AT 6 - Tools [DNT]"] = {
430792,
},
["Ping: Interact 1 - Slate [DNT]"] = {
430793,
},
["Ping: Interact 2 - Cart [DNT]"] = {
430794,
},
["Cachivache de Exgi"] = {
430795,
430801,
},
["Ping: Interact 3 - Slate [DNT]"] = {
430796,
},
["Ping: Interact 4 - Dead Wildlife [DNT]"] = {
430797,
},
["Ping: Interact 5 - Slate [DNT]"] = {
430798,
},
["Inercia entrópica"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Cachivache de Egzi"] = {
430802,
},
["Marca de vela"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Destruir mesas de juego"] = {
430808,
},
["Atrayendo sombras"] = {
430812,
430814,
430834,
452932,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["Está oscureciendo"] = {
430815,
430819,
438868,
438873,
},
["Memory Despawn [DNT]"] = {
430821,
},
["[DNT] Pirate Double Jump - Face Dest"] = {
430822,
},
["Mesa destruida (derribo)"] = {
430824,
},
["Tubería de agua"] = {
430826,
430838,
},
["Barrica de agua"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Treta de la Tejedora"] = {
430831,
430832,
},
["Jani Aura (DNT)"] = {
430840,
},
["Korgran Running to Terrace"] = {
430842,
},
["KC: Weapon Crate [DNT]"] = {
430845,
},
["Remontamiento potenciado"] = {
430846,
},
["Ping Speaker [DNT]"] = {
430848,
431132,
},
["Interact with Weapon Crate [DNT]"] = {
430850,
},
["Lukou Impact (Impact Only - Large) [DNT]"] = {
430853,
},
["[DNT] Oops - H"] = {
430854,
},
["[DNT] Oops - A"] = {
430855,
},
["Ping Speaker via Event [DNT]"] = {
430857,
},
["[DNT] Arcane Pop & Dust Cloud"] = {
430860,
},
["Alimentar nubegrajo"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Invocar mesa de juego"] = {
430884,
},
["Prueba de profundidades"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Cerca de otra mesa"] = {
430887,
},
["10.2.5 HSAnn - HS Table - Child Channel"] = {
430891,
},
["Learn Empowered Soaring [DNT]"] = {
430892,
},
["Interact with Weapon Crate 1 [DNT]"] = {
430893,
},
["Absorción de cera"] = {
430894,
},
["[DNT] Letter Trigger"] = {
430897,
},
["[DNT] Yellow Tint"] = {
430899,
430971,
},
["[DNT] Pirate Double Jump - Uncontrollable Speed Air Dodge"] = {
430900,
},
["Interact with Weapon Crate 2 [DNT]"] = {
430901,
},
["Interact with Weapon Crate 3 [DNT]"] = {
430902,
},
["Large Candle Final [DNT]"] = {
430905,
},
["Medium Candle Final [DNT]"] = {
430906,
},
["Small Candle Final [DNT]"] = {
430907,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Ground"] = {
430908,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Water"] = {
430909,
},
["[DNT] Dragon Isles - Sound Squisher - Creature Crusher"] = {
430910,
443942,
},
["Soltar semillas"] = {
430913,
430914,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune, WADead04 cíclicos al 0%)"] = {
430916,
},
["Lanzar pupila de cristal"] = {
430921,
430924,
},
["Jugar carta común"] = {
430923,
},
["Plantar"] = {
430934,
},
["Despegue urgente"] = {
430935,
},
["Invocar a Velhan"] = {
430956,
},
["Velhan se ha unido"] = {
430957,
},
["[DNT] Gave Flowers"] = {
430961,
},
["[DNT] Flowers in Hair"] = {
430962,
},
["[DNT] Fishing"] = {
430963,
1224346,
1224497,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["Emoción de lo salvaje"] = {
430966,
},
["Jugar carta poco común"] = {
430968,
},
["Jugar carta épica"] = {
430969,
},
["Jugar carta legendaria"] = {
430970,
},
["10.2.5 HSAnn - HS Minion  - Transform - Chillwind Yeti"] = {
430972,
},
["10.2.5 HSAnn - HS Table onSpawn"] = {
430973,
},
["[DNT] Void Zone - Grant Experience - Kill Player"] = {
430974,
449492,
449495,
449496,
449499,
},
["Ayuda de Carreritas"] = {
430977,
430978,
},
["Emplasto de memoria"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Acomodando"] = {
430988,
},
["Aura de asesino"] = {
430993,
},
["[DNT] Proc Test Reaction"] = {
430994,
},
["[DNT] Aura - Proc Surge Forward"] = {
430995,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Fluff Pillow"] = {
430998,
},
["[DNT] Void Zone - Set Next Level Experience"] = {
431002,
},
["[DNT] Bugs"] = {
431004,
},
["[DNT] Aura - Proc Skyward Ascent"] = {
431006,
},
["[DNT] Aura - Proc Whirling Surge"] = {
431007,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Barretechos"] = {
431013,
},
["¡Atrapado en una telaraña!"] = {
431014,
},
["Aviso - ¡Retirada!"] = {
431016,
},
["Jugar un comodín"] = {
431019,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Invocar a Brinthe"] = {
431024,
431025,
432314,
432315,
},
["Invocar a Moira"] = {
431026,
431027,
435188,
435189,
},
["Candle Convo Ping 1"] = {
431028,
},
["Candle Convo Ping 2"] = {
431029,
},
["Holding Sargerite [DNT]"] = {
431036,
},
["10.2.5 HSAnn - HS Board - Minion Visual - Dies"] = {
431037,
},
["Maestría en Pirofrío"] = {
431038,
},
["Maestría de Escarcha"] = {
431039,
},
["Maestría de Fuego"] = {
431040,
},
["Draco Ala Abisal de jinetes de Azeroth"] = {
431049,
},
["Draco extravagante de jinetes de Azeroth"] = {
431050,
},
["[DNT] Motes of Storm Rooks"] = {
431053,
},
["[DNT] Stormrider Mount Up"] = {
431054,
},
["[DNT] Remove Motes of Storm Rooks"] = {
431055,
},
["[DNT] Spiral Triburst Fireworks"] = {
431056,
},
["[DNT] Pink Fireworks"] = {
431057,
},
["Lanzar ráfagas brillantes rosas"] = {
431058,
},
["Afinidad con Pirofrío"] = {
431064,
},
["Resguardo imbuido"] = {
431066,
},
["Afinidad elemental"] = {
431067,
},
["Grados oscilantes"] = {
431068,
},
["Remanentes de maraña"] = {
431070,
455520,
},
["Invocar pieza de juego 1"] = {
431080,
},
["Teletransporte a falla de Vacío"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Núcleo isotérmico"] = {
431095,
},
["Llama y Escarcha"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Acondicionamiento térmico"] = {
431117,
},
["Maintain Summon - Dagran [DNT]"] = {
431120,
431121,
431122,
},
["Maintain Summon - Apply both Moira and Dagran [DNT]"] = {
431123,
},
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["Mandíbula de poltergeist"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Cambiar a tajo"] = {
431149,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Copia de cera"] = {
431158,
431160,
431163,
431180,
431211,
459963,
},
["Maintain Summon - stormrook mount 1 [DNT]"] = {
431159,
431502,
431512,
},
["Cambiar a patada"] = {
431161,
},
["Infusión de Pirofrío"] = {
431166,
431171,
},
["Conjunto de clase de cazador Puntería 10.2 (2 piezas)"] = {
431168,
},
["Invocar pieza de juego 2"] = {
431170,
},
["Conjunto de clase de cazador Puntería 10.2 (4 piezas)"] = {
431172,
},
["Potenciación de Pirofrío"] = {
431176,
431177,
431186,
},
["Pirocongelación apresurada"] = {
431178,
1278079,
},
["Estatua de cera"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Temperaturas terribles"] = {
431189,
431190,
},
["Abandonar el vehículo y montarse en el del objetivo"] = {
431193,
},
["Steam - Cosmetic - 0d rotation"] = {
431194,
},
["Steam - Cosmetic - 45d rotation"] = {
431196,
},
["Steam - Cosmetic - 90d rotation"] = {
431197,
},
["Steam - Cosmetic - 135d rotation"] = {
431198,
},
["Steam - Cosmetic - 225d rotation"] = {
431199,
},
["Steam - Cosmetic - 270d rotation"] = {
431201,
},
["Steam - Cosmetic - 315d rotation"] = {
431202,
},
["Steam - Cosmetic - Top Angle Versions"] = {
431204,
},
["[DNT] Random Fireworks"] = {
431208,
},
["Lightning Spark - Cosmetic - Top Angle Versions"] = {
431209,
},
["[DNT] Fireworks Glow"] = {
431210,
431215,
},
["Candle Convo Ping 3"] = {
431212,
},
["Create Backup Trigger [DNT]"] = {
431213,
},
["Spawn Portal [DNT]"] = {
431214,
},
["Spawn Portal Large [DNT]"] = {
431217,
},
["Propagando vileza"] = {
431218,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Llamarada del Vacío"] = {
431240,
431241,
431249,
431259,
434210,
434211,
1257572,
1257573,
1257578,
1257583,
1257646,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Recordatorio de disfraz"] = {
431243,
},
["Marca de conversación al entrar en la sala de cera"] = {
431244,
},
["Marca de conversación por matar a Ceráximus"] = {
431245,
},
["Marca de conversación al entrar en la Sala del Trono"] = {
431246,
},
["Marca de conversación por matar a Cerumen"] = {
431247,
},
["Marca de conversación por tener corona"] = {
431248,
},
["Aura ardiente"] = {
431256,
},
["Completador de misión"] = {
431258,
},
["[DNT]Barn Debris Kill Credit"] = {
431265,
},
["[DNT] Summon Void Monsters"] = {
431267,
431269,
},
["[DNT]Barn Dust Missiles"] = {
431275,
},
["Bache - Ralentizar"] = {
431276,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Mapa de banda guerrera de todo a la vez en todas partes"] = {
431280,
},
["Mención honorífica dracónica"] = {
431284,
},
["Bengala encendida"] = {
431285,
431288,
431295,
431353,
431643,
431700,
},
["Embate de vela"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Témpanos oscuros"] = {
431304,
431305,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["Sombras enredadoras"] = {
431309,
455662,
458840,
459541,
1225385,
},
["[DNT] Large Fire"] = {
431310,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile (RPS)"] = {
431313,
},
["[DNT] Missile Target Strike"] = {
431316,
},
["Weapon Visual Swap [DNT]"] = {
431317,
431327,
431328,
},
["Bomba de conocimiento"] = {
431318,
431321,
431343,
431344,
431361,
},
["Blandón de las Sombras"] = {
431319,
},
["Descarga de cera"] = {
431322,
461879,
},
["[DNT] Cosmic Void Channeling"] = {
431324,
443653,
1220963,
1252378,
},
["Indumentaria: Atavío de sombraflagelo de Señor del Terror"] = {
431325,
},
["Indumentaria: Atavío de venenoflagelo de Señor del Terror"] = {
431326,
},
["Indumentaria: Atuendo de bruja del amor"] = {
431329,
},
["Indumentaria: Atuendo de bruja del cielo"] = {
431330,
},
["Indumentaria: Atuendo de bruja crepuscular"] = {
431331,
},
["Inspeccionando azada"] = {
431334,
},
["Aturdimiento congelador"] = {
431336,
},
["Blandón vil"] = {
431338,
},
["Blandón de llamas"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Evento de Fuego"] = {
431345,
},
["Atuendo del tishamaat"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["Erupción atormentadora"] = {
431349,
431350,
431352,
452972,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
},
["Zorro coleguita"] = {
431357,
},
["Zorro estelar volador"] = {
431359,
},
["Merodeador del cielo crepuscular"] = {
431360,
},
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["Rayo atormentador"] = {
431364,
431365,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["LLevar a Talvez"] = {
431370,
},
["Cuerda enrollada"] = {
431371,
},
["Inspeccionando lámpara"] = {
431374,
},
["Posición de guardia"] = {
431378,
1279959,
1279960,
},
["Inspeccionando mochila"] = {
431379,
},
["Comprobación de área"] = {
431385,
431387,
448641,
},
["Martillo empíreo"] = {
431398,
431625,
},
["Salto de taxi"] = {
431400,
431403,
},
["¡Empujón!"] = {
431401,
446126,
446759,
},
["Gracia solar"] = {
431404,
},
["Voluntad del alba"] = {
431406,
431462,
431467,
431752,
456779,
},
["Radiancia persistente"] = {
431407,
},
["[DNT] Set Faction Reputation"] = {
431408,
431409,
434530,
434728,
434960,
434961,
434962,
434963,
436709,
436710,
436711,
436712,
436714,
442193,
442194,
444927,
},
["[DNT] Decoration"] = {
431410,
},
["[DNT] TEMPLATE - Set Faction Rep - Friendly"] = {
431411,
},
["[DNT] TEMPLATE - Set Faction Rep - Hostile"] = {
431412,
},
["Abrasamiento solar"] = {
431413,
431414,
431415,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Reanimar restos"] = {
431420,
431421,
},
["Caminando con cuidado"] = {
431424,
},
["Avatar del sol"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Correa de lince"] = {
431430,
431465,
},
["Runic Circle [DNT]"] = {
431431,
},
["Atuendo ceremonial draénico"] = {
431434,
},
["Invocar Ronroneos"] = {
431437,
431440,
},
["Grimorio"] = {
431439,
},
["Cronollama"] = {
431442,
431483,
431582,
431583,
431584,
},
["Cronollamas"] = {
431443,
1237591,
},
["Sorprendentemente revelado"] = {
431444,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Sol eterno"] = {
431452,
},
["Guard Reassurance Choice Ping 01"] = {
431453,
},
["Guard Reassurance Choice Ping 02"] = {
431454,
},
["Guard Reassurance Choice Ping 03"] = {
431455,
},
["Guard Reassurance Choice Ping 04"] = {
431456,
},
["Vindicación ferviente"] = {
431463,
},
["Vigilia del templario"] = {
431464,
431469,
},
["Vil"] = {
431470,
432611,
1320231,
},
["Invocar abalanzador sombrío"] = {
431471,
431472,
},
["Arrojar telarañas"] = {
431473,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Rayos relucientes"] = {
431480,
431481,
},
["Estrella de la mañana"] = {
431482,
431539,
431568,
},
["Matriz de inestabilidad"] = {
431484,
},
["Lanzar caja de yesca"] = {
431485,
},
["Luz de la Torre del Alba"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Filoscuro"] = {
431493,
},
["Filo negro"] = {
431494,
453860,
},
["Cebo ilusorio"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Marcar vehículo para lanzar ilusión"] = {
431499,
445128,
},
["Esfera de maná"] = {
431501,
431510,
431513,
431540,
431541,
431542,
432725,
432726,
432727,
432728,
432729,
432730,
432731,
432732,
432733,
432734,
432736,
432737,
432738,
432739,
432740,
432741,
432742,
432744,
440975,
},
["Recuerdo incipiente"] = {
431503,
431506,
431509,
},
["Gases extraños"] = {
431504,
431516,
},
["Presenciar recuerdo"] = {
431505,
431507,
431508,
},
["Cebo kobismal de criatura alfa"] = {
431511,
452170,
},
["[DNT] Void Zone - Teleport - Lobby"] = {
431514,
},
["[DNT] Void Zone - Teleport - Game"] = {
431515,
},
["Maintain Summon - stormrook mount 2 [DNT]"] = {
431523,
431524,
431525,
},
["Contenedor extraño"] = {
431530,
431545,
},
["Temblarán los cielos"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Poderío preciso"] = {
431548,
},
["Gritos de redención"] = {
431550,
},
["Descenso colérico"] = {
431551,
},
["Tarro despojado"] = {
431553,
},
["Cadera destrozada"] = {
431569,
},
["Atracarse de carne"] = {
431571,
442794,
},
["Calcificar cordyceps"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Archivo de Azeroth: lugares del lecho del río, Observatorio Concordia y Ateneo Perdido"] = {
431591,
},
["Archivo de Azeroth: Mirador del Señor Alado, lugar del Confín Olvidado"] = {
431592,
},
["Archivo de Azeroth: Isla Calavera de Dragón, lugar del Confín Olvidado"] = {
431593,
},
["Archivo de Azeroth: Atalaya de Igira, lugar de la Caverna Zaralek"] = {
431594,
},
["Archivo de Azeroth: Mirada de Neltharion, lugar de la Caverna Zaralek"] = {
431595,
},
["Empujando vagoneta"] = {
431596,
},
["Destrozar remanente radiante"] = {
431597,
431598,
},
["Invocar compañeros"] = {
431599,
},
["¡Dinamita!"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
},
["Grant Kill Credit: Interact 1 - Slate [DNT]"] = {
431614,
},
["[DNT] Theater - Painter (RPS)"] = {
431626,
},
["[DNT] Theater - Cancel Painter (RPS)"] = {
431627,
},
["Grant Kill Credit: Interact 2 - Minecart [DNT]"] = {
431628,
},
["[DNT/UNUSED] AICast"] = {
431629,
},
["[DNT] Glitched"] = {
431631,
},
["Grant Kill Credit: Interact 3 - Slate [DNT]"] = {
431632,
},
["Grant Kill Credit: Interact 4 - Dead Creature [DNT]"] = {
431634,
},
["Carga umbría"] = {
431637,
431638,
431660,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Piedra del hogar"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Supremacía"] = {
431654,
431657,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Canalización: magia acuática oscura sobre objetivo"] = {
431665,
452280,
},
["Escalamuros"] = {
431667,
435425,
1226763,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Cántico de chasquidos"] = {
431674,
},
["Feromonas de cornaconcha"] = {
431682,
},
["Hidratar"] = {
431683,
},
["Feromonas de volador"] = {
431686,
},
["Vocación superior"] = {
431687,
},
["Grilletes de tejido nefasto"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["Excavar mente"] = {
431702,
456748,
},
["Lanzamiento inverso: Recluta a recluta de Arathi"] = {
431703,
},
["Posibilidades infinitas"] = {
431709,
1248240,
1248244,
},
["Alambre de cuchillas sedoso"] = {
431713,
431714,
},
["Adepto de Nozdormu"] = {
431715,
},
["Hilo del destino"] = {
431716,
432895,
432896,
443515,
443519,
443590,
},
["[DNT] Credit"] = {
431717,
460776,
462022,
464737,
1240317,
1253823,
1258369,
1266532,
1268776,
1286312,
1287502,
1293676,
},
["Levantando pesas"] = {
431718,
},
["Mina reptadora invocada"] = {
431719,
},
["Explosivos birlados"] = {
431721,
431722,
431723,
431724,
431726,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Cruzada sacrosanta"] = {
431730,
461867,
461885,
461926,
},
["Cliffside Complete - Clear All + Despawn [DNT]"] = {
431736,
},
["Tower Complete - Clear All + Despawn [DNT]"] = {
431737,
},
["Riverbed Complete - Clear All + Despawn [DNT]"] = {
431738,
},
["Reclutando..."] = {
431739,
},
["Capa de potencial infinito"] = {
431760,
},
["Tallando"] = {
431762,
453120,
458980,
1231428,
1266789,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["Reproducir escena: Magni protege a Dagran"] = {
431764,
1267075,
},
["Canalizar telaraña"] = {
431770,
445067,
},
["Extremidades entumecidas"] = {
431773,
},
["Create Area Trigger [DNT]"] = {
431780,
431784,
431787,
432066,
432067,
432166,
434703,
452878,
452880,
452886,
457019,
458202,
466711,
467288,
474405,
1215160,
},
["Pistola - Prueba de Nathan"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Nidada de blasones despiertos de vermis"] = {
431789,
},
["Tiempos de carrera: vuelta de Fuego Infernal"] = {
431798,
},
["Tiempos de carrera: carrera de Colmillo Torcido"] = {
431799,
},
["Tiempos de carrera: camorra de Filospada"] = {
431800,
},
["Tiempos de carrera: tramo de Telaar"] = {
431801,
},
["Tiempos de carrera: esprint del Alto Rajaespina"] = {
431802,
},
["Tiempos de carrera: montaña rusa de Auchindoun"] = {
431803,
},
["Tiempos de carrera: barrido del Castillo de la Tempestad"] = {
431804,
},
["Tiempos de carrera: paseo de la ciudad de Shattrath"] = {
431805,
},
["Tiempos de carrera: trecho de Sombraluna"] = {
431806,
},
["Tiempos de carrera: excursión del ecodomo"] = {
431807,
},
["Tiempos de carrera: zigzag de Mazo de Guerra"] = {
431808,
},
["Tiempos de carrera: serpenteo de Skettis"] = {
431809,
},
["Tiempos de carrera: frenesí de la Fosa Vil"] = {
431810,
},
["Corazón en erupción"] = {
431811,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Apoyándose"] = {
431815,
1286439,
},
["¡Aparece el ogro Puño de Roca!"] = {
431817,
432250,
},
["Aparece el bruto"] = {
431818,
},
["Actuando"] = {
431819,
},
["Invocar esquife de prendelámparas"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Instrucciones del recorrido del agua"] = {
431824,
},
["Nidada vivaz de blasones de ensueño de vermis"] = {
431825,
},
["Pieza de cosechador"] = {
431828,
431830,
431837,
},
["Invocar esquife de prendelámparas, restablecer"] = {
431831,
442145,
442154,
447524,
447527,
447528,
448059,
448070,
},
["[DNT] Kobold Steals Sack"] = {
431836,
},
["[DNT] Player Appearance Aura - Party Leader"] = {
431838,
},
["Maestro del destino"] = {
431840,
431846,
436156,
},
["Trazando un camino"] = {
431844,
},
["Más especias"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Engranaje de control principal"] = {
431855,
},
["Cesta amplia de blasones despiertos de Aspecto"] = {
431857,
},
["Bolsa inquieta de blasones despiertos de draco"] = {
431859,
},
["Máquina topoderosa"] = {
431860,
},
["Inmutable"] = {
431864,
},
["[DNT] Summons Ride Skiff"] = {
431866,
441170,
441997,
442049,
442050,
447924,
447925,
},
["Nidada vivaz de blasones despiertos de vermis"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["Incondicional"] = {
431870,
},
["Invocar a Faerin"] = {
431871,
439068,
},
["Temporalidad"] = {
431872,
431873,
},
["Doble tiempo"] = {
431874,
460688,
},
["[DNT] 11.0 Z1 - Theater - Award Participation to Target - 1 (RPS)"] = {
431877,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T0"] = {
431878,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T1"] = {
431879,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2"] = {
431880,
},
["Compañeros valerosos"] = {
431881,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Impertérrito"] = {
431885,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["Llave ardiente inferior"] = {
431892,
436047,
436048,
},
["Llevando Tragoceniza"] = {
431895,
437165,
},
["Arrojar Tragoceniza"] = {
431902,
431906,
},
["Detección ascendida"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["Descerar"] = {
431924,
},
["Quest Objective Push [DNT]"] = {
431928,
431956,
},
["Convoy move Timer [DNT]"] = {
431929,
431955,
},
["[DNT] Trigger Faerin and Anduin to Despawn"] = {
431933,
},
["Separación enredada"] = {
431934,
431935,
},
["Bendición de prendelámparas"] = {
431936,
431937,
431963,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action - Ground Cancel"] = {
431938,
},
["[DNT] Barrel Roll - Cancel"] = {
431940,
},
["[DNT] Barrel Roll - Area Trigger Collider"] = {
431943,
},
["Ritual diabólico: Señor supremo"] = {
431944,
},
["Clientes alborotadores"] = {
431948,
1256706,
},
["Parasol de seda delicado"] = {
431949,
},
["Sanación de prendelámparas"] = {
431953,
},
["Cera voladora"] = {
431968,
431997,
432000,
},
["Frasco"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Detector de vagonetas"] = {
431978,
},
["Phase Out"] = {
431979,
},
["Plummet [DNT]"] = {
431982,
},
["Marcar zona alrededor"] = {
431983,
},
["Convergencia temporal"] = {
431984,
431991,
},
["[DNT] Theater - Set Striker (RPS)"] = {
431986,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 10 (RPS)"] = {
431987,
},
["[DNT] Theater - Cancel Striker (RPS)"] = {
431988,
},
["Phase Out (Delay Trigger)"] = {
431989,
},
["Rosa de los vientos"] = {
431992,
},
["Parasol de jade delicado"] = {
431994,
},
["Parasol carmesí delicado"] = {
431998,
},
["Parasol de ébano delicado"] = {
432001,
},
["Oportunidad de oro"] = {
432004,
464705,
},
["Motas de aceleración"] = {
432008,
432060,
432061,
432101,
},
["Marcar zona alrededor (2)"] = {
432010,
},
["Fragmento de caparazón"] = {
432026,
},
["Colmillo brutal"] = {
432028,
},
["Sangre enredadora"] = {
432031,
433662,
},
["Amenaza cortante"] = {
432035,
432036,
},
["Alivio a la luz de las velas"] = {
432037,
432038,
},
["Leer libro"] = {
432040,
},
["Tiempos de carrera: ruta sinuosa del pillastre"] = {
432043,
},
["Tiempos de carrera: galopada de Cubredaga"] = {
432044,
},
["Tiempos de carrera: burbujeo de Río Negro"] = {
432045,
},
["Tiempos de carrera: céfiro de Zul'Drak"] = {
432046,
},
["Tiempos de carrera: maratón de los creadores"] = {
432047,
},
["Tiempos de carrera: crisis de Canto de Cristal"] = {
432048,
},
["Tiempos de carrera: vuelo de dragón del Cementerio de Dragones"] = {
432049,
},
["Tiempos de carrera: paseo de la ciudadela"] = {
432050,
},
["Tiempos de carrera: recorrido de Sholazar"] = {
432051,
},
["Tiempos de carrera: excursión geotérmica"] = {
432052,
},
["Faerin - Aura de aparición"] = {
432053,
},
["Tiempos de carrera: vía rápida de Gundrak"] = {
432054,
},
["Tiempos de carrera: ascenso de Gelidar"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Calidez intensificada"] = {
432065,
},
["Baba contaminante"] = {
432073,
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["[DNT] Exclusion Aura"] = {
432096,
},
["Oxidándose"] = {
432098,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["Hidratado"] = {
432103,
1279691,
1280337,
},
["[DNT] - Seedbloom Grant Spell"] = {
432104,
},
["[DNT] Creature Storm Aura"] = {
432107,
},
["[DNT] Hold Picket Sign - Right Arm"] = {
432108,
},
["[DNT] Creature Storm Aura Kill"] = {
432110,
},
["[DNT] Hold Picket Sign - Left Arm"] = {
432111,
},
["[DNT] Creature Storm Fly"] = {
432112,
},
["Singularidad cósmica"] = {
432117,
439680,
439683,
447504,
},
["Colmillo enmarañador"] = {
432118,
444260,
},
["Lanzamiento de lecho de roca"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["Secreción tóxica"] = {
432124,
442621,
},
["Mordedura de veneno"] = {
432125,
458311,
459565,
1265527,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["Caparazón envenenado"] = {
432127,
449896,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Telarañas en erupción"] = {
432130,
432132,
432161,
433843,
433844,
433845,
},
["Baluarte iluminado con velas"] = {
432131,
432133,
},
["Tajo enmarañado"] = {
432136,
},
["Tajo gélido"] = {
432141,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Alarma"] = {
432159,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Vamos de paseo"] = {
432170,
},
["Dirigir tropas"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["Lanzar Tragoceniza"] = {
432179,
432182,
432183,
434573,
450393,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Miel caliente"] = {
432186,
432194,
432196,
},
["Unwanted Heroes Personal Phase [DNT]"] = {
432188,
},
["Cosmetic Flare"] = {
432189,
},
["Channel Void Bubble [DNT]"] = {
432192,
432200,
432201,
465601,
},
["Eructo llameante"] = {
432198,
432203,
},
["Horticultura armoniosa"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Liberar cuidador de monumento"] = {
432244,
},
["Llamar a Brann"] = {
432245,
433122,
440350,
440351,
},
["En un carro"] = {
432247,
432253,
},
["Senda de la prisión primigenia"] = {
432254,
},
["Senda del legado amargo"] = {
432257,
},
["Senda del sueño agostador"] = {
432258,
},
["[DNT] Pirate Recovery Aura"] = {
432267,
},
["[DNT] Wheelchair"] = {
432278,
432279,
},
["[DNT] Wheels"] = {
432280,
},
["[DNT] Cancel Wheelchair"] = {
432282,
},
["[DNT] Wheelchair Moving"] = {
432283,
},
["[DNT] Wheelchair Still"] = {
432284,
},
["High Speaker Guard Ping [DNT]"] = {
432285,
},
["[DNT] Standing + Talking With Cane"] = {
432287,
},
["Whizbang Area Trigger"] = {
432307,
},
["Whizbang Track Taplist and Kill Credit"] = {
432309,
},
["[DNT] Cane Standing"] = {
432311,
},
["Particularmente observador"] = {
432313,
},
["Carrying Crate [DNT]"] = {
432316,
432319,
435275,
436812,
464262,
1216926,
1297047,
},
["Channel: Lava Orb (Above Head - Omni) [DNT]"] = {
432318,
},
["[DNT] Adventurer Class Double Jump Visuals HARDCODED"] = {
432320,
},
["[DNT] Cane Walking"] = {
432321,
},
["[DNT] Cane"] = {
432322,
},
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["Cantoférreo herida"] = {
432335,
432358,
},
["Almuerzo de trabajador"] = {
432341,
},
["[DNT] Periodic Scaling Summons"] = {
432343,
432344,
432345,
432346,
1288017,
1288019,
1288022,
1288023,
1288025,
1288026,
},
["Arsenal: hojas natocielo de Quel'Serrar"] = {
432347,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Saltar hasta la última fase de la gesta"] = {
432350,
},
["Marca de blandón"] = {
432354,
432390,
440891,
440932,
},
["Azeek on Shoulder [DNT]"] = {
432355,
},
["Teleport Cosmetic to Shoulder [DNT]"] = {
432357,
},
["Remanente enorme"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["Esprintando"] = {
432366,
},
["Blandón ardiente"] = {
432391,
432392,
432397,
432398,
},
["[DNT] Convince Actor 01A"] = {
432395,
},
["[DNT] Convince Actor 02A"] = {
432396,
},
["[DNT] Theater - Cancel Actors Dispute (RPS)"] = {
432399,
},
["[DNT] Convince Actor 02B"] = {
432400,
},
["[DNT] Convince Actor 02C"] = {
432401,
},
["Espíritus clásicos"] = {
432404,
},
["Concentración espiritual"] = {
432405,
},
["Dentellada implacable"] = {
432406,
},
["10.2.5 HSAnn - HS Spell  - Attack - Arcane Shot"] = {
432408,
},
["[DNT] Convince Actor 02D"] = {
432409,
},
["[DNT] Convince Actor 01B"] = {
432410,
},
["[DNT] Convince Actor 01C"] = {
432411,
},
["[DNT] Convince Actor 01D"] = {
432412,
},
["Latigazo de telaraña"] = {
432414,
},
["Golpe traicionero"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Frasco sañoso"] = {
432429,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Terror incendiario"] = {
432437,
432438,
432441,
433360,
1249422,
1316407,
1316408,
1316409,
1316857,
},
["Semilla estigia"] = {
432448,
432454,
},
["Huevos nerubianos"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Alfombra voladora noble"] = {
432455,
},
["Aguas urticantes"] = {
432458,
},
["Vengador de demolición"] = {
432460,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Combinar mitades de llave"] = {
432471,
},
["Arma sacra"] = {
432472,
432502,
432616,
432757,
441590,
},
["¡Estruja!"] = {
432474,
432480,
444349,
1251018,
},
["Excepciones redentoras"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["Anular armamento sacro"] = {
432478,
1289922,
1289943,
},
["Event to spawn mage [DNT]"] = {
432481,
436282,
},
["Mage Arrival [DNT]"] = {
432483,
},
["Sarge"] = {
432486,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Hacha abrasadora"] = {
432490,
432493,
432751,
432752,
432753,
432754,
432755,
432756,
1256549,
},
["Disfraz de pato"] = {
432494,
434348,
436280,
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Frasco de furia manifestada sañoso"] = {
432497,
},
["10.2.5 HSAnn - Table - Stool - Aura"] = {
432498,
},
["Trigger RTC and apply Combat Phase [DNT]"] = {
432500,
},
["Naaru Cosmetic [DNT]"] = {
432501,
},
["Monta en el extranjero"] = {
432503,
},
["Recolocando planta"] = {
432504,
432505,
},
["Barrera umbría"] = {
432520,
432522,
1249714,
1251612,
},
["10.2 Dream - World Boss- Aurostor - Push Loot on WQ Complete [DNT] - UNUSED"] = {
432521,
},
["[DNT] Change Name"] = {
432524,
},
["[DNT] Actor Dispute Delay 01B"] = {
432533,
},
["[DNT] Actor Dispute Resolved 01"] = {
432534,
},
["[DNT] Actor Dispute Resolved 02"] = {
432535,
},
["[DNT] Actor Dispute Delay 02B"] = {
432536,
},
["Abrojos explosivos"] = {
432541,
432542,
432544,
432758,
432759,
432761,
432762,
432763,
432764,
440628,
440629,
450015,
450024,
450026,
450027,
450028,
450029,
450030,
450032,
450033,
450035,
},
["[DNT] Despawn Channel Target"] = {
432543,
},
["Cultist Death [DNT]"] = {
432545,
},
["Fundido a sombra"] = {
432547,
432765,
432766,
432767,
},
["[DNT] Name/Title Override - Aspects"] = {
432548,
432552,
432554,
432556,
432557,
432560,
},
["Pavo real azur majestuoso"] = {
432558,
},
["Sílex y yesca"] = {
432561,
1272120,
},
["Pavo real de ráfaga solar luminoso"] = {
432562,
},
["Furia manifestada"] = {
432563,
},
["Pavo real crepuscular estrellado"] = {
432564,
},
["Granizo negro"] = {
432565,
432603,
432606,
},
["Barrera subacuática"] = {
432566,
432570,
},
["Sin tareas"] = {
432567,
432683,
},
["Salva de caos"] = {
432569,
432592,
432596,
},
["[DNT] Transition"] = {
432571,
444002,
},
["[DNT] Return"] = {
432572,
},
["Ira calmada"] = {
432574,
},
["Sala de espera"] = {
432575,
},
["Guardian Ping [DNT]"] = {
432584,
432587,
432588,
1215187,
1215188,
1215189,
1215190,
1215191,
1215192,
},
["Montar en niffen"] = {
432590,
432591,
},
["Carne de cañón"] = {
432593,
},
["Forma de sílfide"] = {
432594,
432768,
432769,
432770,
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["Zancacuerno escamarcilla"] = {
432610,
},
["Cólera infinita"] = {
432615,
452244,
},
["Donar remanente enorme"] = {
432623,
432632,
},
["Mando indiscutible"] = {
432626,
432629,
},
["Cielos juiciosos"] = {
432630,
},
["Fuera de combate"] = {
432631,
1247606,
},
["[DNT] Start RP"] = {
432634,
433370,
1223683,
1223684,
1224069,
1224071,
1254315,
1254316,
1271659,
1271664,
1271665,
1272156,
1279345,
1279346,
},
["[DNT] Lukou Visual"] = {
432635,
},
["[DNT] Lukou Transport Aura"] = {
432636,
},
["[DNT] Throw Rotten Apple"] = {
432649,
},
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["Invocar a Bocafilada"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Conseguir botín"] = {
432673,
},
["Invocar saqueador"] = {
432676,
432677,
},
["Excavando retiro"] = {
432678,
},
["Despojar remanentes"] = {
432684,
432780,
},
["[DNT] Interact"] = {
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["Manantial congelado"] = {
432775,
},
["Abrazar el Vacío"] = {
432781,
432799,
432903,
438848,
456468,
},
["Arte demoníaco: Madre del caos"] = {
432794,
},
["Arte demoníaco: Señor del foso"] = {
432795,
},
["Solidaridad"] = {
432802,
},
["Periódico de Sarge"] = {
432803,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Hechizo de entrenamiento - Iniciar conversación"] = {
432809,
},
["Golpe táctico"] = {
432813,
439147,
439148,
439149,
},
["Ritual diabólico: Madre del caos"] = {
432815,
},
["Ritual diabólico: Señor del foso"] = {
432816,
},
["Prueba de categoría de alquimia"] = {
432817,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Contar emboscada de los tiburones"] = {
432820,
432823,
432853,
},
["Resolución compartida"] = {
432821,
},
["No temerás peligro alguno"] = {
432834,
1265541,
},
["Ídolo de voluntad final"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Nelle"] = {
432844,
},
["Vínculo sombrío"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Hechizo de entrenamiento - Aura visible"] = {
432850,
},
["Hechizo de entrenamiento - Aura invisible"] = {
432851,
},
["Hechizo de entrenamiento - Efectos dobles"] = {
432852,
},
["Fragmentos negros"] = {
432854,
432855,
432856,
},
["Lanzar flores"] = {
432857,
432859,
},
["[DNT] On Throw Flowers"] = {
432858,
},
["[DNT] Theater - Cancel Throw Flowers (RPS)"] = {
432860,
},
["Grant Kill Credit: Office object investigated [DNT]"] = {
432861,
},
["Deponer las armas"] = {
432866,
},
["Baluarte de los débiles"] = {
432868,
432870,
432874,
432905,
432953,
448352,
448354,
448370,
},
["10.2.5 HSAnn Send Mailer"] = {
432869,
},
["Canto de las profundidades"] = {
432871,
},
["Orbe de sangre negra"] = {
432876,
443029,
443030,
443041,
},
["Preparar caldera de frascos algariana"] = {
432877,
432878,
432879,
},
["Dig Visual: Jaw Bone (Med)"] = {
432880,
},
["Dig Visual: Tuskarr Figurine (Lg)"] = {
432881,
},
["Dig Visual: Tuskarr Box (Sm)"] = {
432882,
},
["Dig Visual: Tuskarr Dummy (Med)"] = {
432883,
},
["Agenda de construcción: Caldera de frascos algariana"] = {
432884,
},
["Dig Visual: Statue Foot (Lg)"] = {
432885,
},
["[DNT] Ping Arathi Captive"] = {
432886,
},
["Dig Visual: Smith Hammer (Med)"] = {
432887,
},
["Bichi"] = {
432888,
},
["Dig Visual: Djaradin Jar (Sm)"] = {
432889,
},
["Dig Visual: Djaradin Tablet (Lg)"] = {
432890,
},
["Algari Flask Cauldron Tracker (DNT)"] = {
432893,
432894,
},
["[DNT] Summon Guardians: Magni & Dagran"] = {
432900,
},
["Oscuridad viscosa"] = {
432909,
441216,
441222,
441289,
443150,
447146,
459961,
},
["Aura de dios antiguo"] = {
432918,
},
["Resonancia con el canto de las profundidades"] = {
432926,
432928,
},
["Carry Egg basket [DNT]"] = {
432927,
441480,
},
["Create Flask of Tempered Aggression (DNT)"] = {
432930,
432937,
432944,
},
["Create Flask of Tempered Swiftness (DNT)"] = {
432931,
432938,
432945,
},
["Create Flask of Tempered Versatility (DNT)"] = {
432932,
432939,
432946,
},
["Create Flask of Tempered Mastery (DNT)"] = {
432933,
432940,
432947,
},
["Create Flask of Alchemical Chaos (DNT)"] = {
432934,
432941,
432948,
},
["Create Flask of Rampant Toxicity (DNT)"] = {
432935,
432942,
432949,
},
["Create Flask of Saving Graces (DNT)"] = {
432936,
432943,
432950,
},
["Grimorio del observador antiguo"] = {
432954,
},
["Rescatar terráneo herido"] = {
432955,
},
["[DNT] Kevo ya Siti's Empowerment"] = {
432956,
432983,
},
["Drew's Test Reverse Cone"] = {
432958,
432961,
},
["Caldera de frascos algariana"] = {
432962,
},
["Caldera de pociones algariana"] = {
432963,
},
["Berrido de alarma"] = {
432967,
},
["Embestida de fase"] = {
432969,
435403,
435410,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Flema repugnante"] = {
432982,
439177,
},
["Gunked! [DNT]"] = {
432986,
},
["Destrero implacable"] = {
432990,
442221,
442264,
},
["Lazos de avenencia"] = {
432992,
433710,
},
["Reliquia aerodinámica"] = {
432994,
439688,
439732,
440951,
459121,
459122,
459123,
459124,
459125,
459126,
459127,
459128,
459129,
459130,
459131,
459132,
},
["[DNT] Activate Keg Taps"] = {
432996,
},
["[DNT] Deactivate Keg Taps"] = {
432997,
},
["Descarga pestilente"] = {
432998,
444414,
},
["Golpe de extracción"] = {
433002,
},
["Golpe de continuación"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Bendición de la forja"] = {
433011,
434132,
434255,
},
["Teletransporte de Amirdrassil a Ventormenta"] = {
433012,
},
["Garantía bendita"] = {
433015,
433019,
},
["Succionador de aliento"] = {
433016,
433027,
},
["Teletransporte de Amirdrassil a Hyjal"] = {
433017,
},
["Portal al Monte Hyjal"] = {
433018,
},
["Teletransporte de Amirdrassil a Costa Oscura"] = {
433021,
433022,
},
["Portal a Costa Oscura"] = {
433023,
},
["Teletransporte de Amirdrassil a Val'sharah"] = {
433024,
},
["Niebla densa"] = {
433026,
},
["[DNT] Safe Landing + Movement Slow"] = {
433032,
},
["[DNT] On Actor Dispute"] = {
433034,
},
["[DNT] Theater - Cancel Actor Dispute (RPS)"] = {
433035,
},
["[DNT] Void Zone Quest Step Complete"] = {
433036,
},
["Teletransporte de Costa Oscura a Bel'ameth"] = {
433037,
444643,
},
["Portal a Bel'ameth"] = {
433038,
433049,
433056,
433175,
433911,
444644,
444649,
444655,
444658,
444663,
1252942,
},
["[DNT] Large Site - Pick Stones - Rock Visual"] = {
433039,
},
["Paso ilusorio"] = {
433040,
444915,
444920,
},
["Ilusión pálida"] = {
433041,
444928,
},
["Teletransporte de Hyjal a Bel'ameth"] = {
433050,
444646,
},
["Final necrótico"] = {
433054,
433057,
445252,
445255,
},
["Teletransporte de Val'sharah a Bel'ameth"] = {
433055,
444654,
},
["Mochila llena de rocas"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Error en la mezcla"] = {
433063,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Victoria de Hearthstone"] = {
433071,
},
["Algo no encaja"] = {
433072,
433648,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Derrota de Hearthstone"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Grimorio del tirano vil"] = {
433076,
},
["Grimorio del tirano sanguinario"] = {
433077,
},
["Fragmentación misteriosa"] = {
433080,
},
["Grimorio del tirano bruto vil"] = {
433081,
},
["Grimorio del tirano caminante abisal"] = {
433083,
},
["Patito precioso"] = {
433085,
},
["Coraje formulado"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["Abejatriz"] = {
433098,
},
["Pútrido"] = {
433099,
433649,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["Guía divina"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["[DNT] Character Fix"] = {
433108,
},
["Bendición de Jani"] = {
433109,
},
["Punto de reaparición"] = {
433110,
1248809,
},
["Canalizar ojo"] = {
433111,
433487,
433489,
433491,
433494,
433497,
},
["Clicar ojo"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["Portador de la llama"] = {
433114,
466730,
466731,
466733,
467320,
467324,
467325,
1237817,
},
["[DNT] Ping Arathi Area Trigger Holder"] = {
433118,
1224482,
1263290,
},
["[DNT] Teleport: Skip Scenario"] = {
433119,
},
["Rope Visual [DNT]"] = {
433121,
457576,
463436,
463553,
1253490,
},
["Succionando vida"] = {
433123,
},
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Copiar armas"] = {
433128,
1264619,
},
["Ping: Interrupt [DNT]"] = {
433129,
},
["Grant Kill Credit: conversation heard [DNT]"] = {
433130,
},
["[DNT] Interjection Override Aura"] = {
433131,
},
["Dejar que terminen"] = {
433132,
},
["10.2.5 HSAnn - HS Minion  - Divine Shield"] = {
433134,
},
["[DNT] Finish Investigating pt. 2"] = {
433136,
},
["[DNT] Finish Investigating pt. 1"] = {
433137,
},
["10.2.5 HSAnn - HS Minion  - Transform - Alleycat"] = {
433138,
},
["Ping: outbreak started [DNT]"] = {
433139,
},
["Grant Kill Credit: magni dagran retreated [DNT]"] = {
433140,
},
["[DNT] Delayed kill credit: magni & dagran retreat"] = {
433141,
},
["[DNT] MDD post-scene teleport"] = {
433142,
},
["[DNT] Attach investigation area trigger"] = {
433143,
},
["[DNT] Guardian Ping + Root w/anim + Remove leash"] = {
433145,
},
["[DNT] Fog Aura"] = {
433148,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["10.2.5 HSAnn - HS Minion  - Transform - Tabby Cat"] = {
433150,
},
["Jugar carta no coleccionable"] = {
433151,
},
["Grant Kill Credit: Clue Slate 01 [DNT]"] = {
433153,
},
["Grant Kill Credit: Clue Slate 02 [DNT]"] = {
433154,
},
["Grant Kill Credit: Clue Slate 03 [DNT]"] = {
433155,
},
["Grant Kill Credit: Clue Slate 04 [DNT]"] = {
433156,
},
["Grant Kill Credit: Clue Slate 05 [DNT]"] = {
433157,
},
["Grant Kill Credit: Clue Slate 06 [DNT]"] = {
433158,
},
["Grant Kill Credit: Clue Slate 07 [DNT]"] = {
433159,
},
["Grant Kill Credit: Clue Slate 08 [DNT]"] = {
433160,
},
["Grant Kill Credit: Foreman scroll Found (any) [DNT]"] = {
433161,
},
["[DNT] Taelloch Cave COMBAT PHASE aura"] = {
433162,
},
["Ping: Blockage inspected [DNT]"] = {
433163,
},
["[DNT] blockage destroyed"] = {
433164,
},
["Grant Kill Credit: Memory viewed [DNT]"] = {
433165,
},
["[DNT] Timeline Scene: The Foreman's Memory"] = {
433166,
},
["Grant Kill Credit: gem examined [DNT]"] = {
433167,
},
["Ping: Q8 accepted [DNT]"] = {
433168,
},
["A cada pez le llega su vez"] = {
433170,
433650,
},
["Teletransporte de Amirdrassil a Plumaluna"] = {
433171,
},
["Hora de contar historias"] = {
433172,
441492,
441793,
451240,
1298009,
1301003,
},
["Portal al Bastión Plumaluna"] = {
433173,
},
["Teletransporte de Plumaluna a Bel'ameth"] = {
433174,
444662,
},
["Lanzallamas sagrado"] = {
433176,
},
["Mena despojada"] = {
433179,
},
["Inspeccionar explorador"] = {
433181,
},
["Excedente de pociones"] = {
433187,
},
["Excedente de frascos"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Carta de Hearthstone: Cruzada Escarlata"] = {
433197,
},
["Marea oscura"] = {
433198,
433691,
442657,
448225,
455120,
455125,
455127,
455128,
455175,
455275,
466926,
466937,
467328,
467335,
1225399,
1230931,
1253569,
1258788,
1269636,
1279519,
1286883,
},
["Haz peligroso"] = {
433200,
442528,
462892,
462898,
462922,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["Carta de Hearthstone: Palabra de Sombras: ruina"] = {
433202,
},
["[DNT] Quest - Kill Credit - Picked Up - Spell"] = {
433203,
},
["[DNT] Theater - Builder (RPS)"] = {
433218,
},
["[DNT] Theater - Cancel Builder (RPS)"] = {
433222,
},
["Aura visible"] = {
433223,
},
["Aura invisible"] = {
433229,
},
["Excedente de ampollas"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Machaque de estalactita"] = {
433236,
433238,
433260,
},
["[DNT] Darkness wave"] = {
433241,
433276,
},
["Rubble Credit [DNT]"] = {
433242,
},
["Invocar garranoche"] = {
433243,
433247,
},
["Explosión de vagoneta"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Voluntad de la máquina"] = {
433261,
},
["[DNT] Combat Phase - Aura"] = {
433262,
},
["Kuldas Channel [DNT]"] = {
433266,
},
["[DNT] Rocket Item"] = {
433268,
},
["[DNT] Rocket Item - Jump Charge"] = {
433269,
},
["[DNT] Rocket Item - Jump Charge - Land - Eject Passengers"] = {
433272,
},
["[DNT] Darkness wave visual"] = {
433277,
},
["Tortuga de batalla azul salvaje"] = {
433281,
},
["Lanzamiento de mena"] = {
433285,
453857,
},
["Golpe con comida"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Preparar caldera de pociones algariana"] = {
433292,
433293,
433294,
},
["Agenda de construcción: Caldera de pociones algariana"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Carta de Hearthstone: Yeti Viento Gélido"] = {
433298,
},
["Carta de Hearthstone: Gato callejero"] = {
433299,
},
["Carta de Hearthstone: Cuidadora de arboleda"] = {
433300,
},
["Infestación parasitaria"] = {
433301,
},
["Carta de Hearthstone: Abominación"] = {
433302,
},
["Carta de Hearthstone: Gólem Arcano"] = {
433303,
},
["Carta de Hearthstone: Anciano del Conocimiento"] = {
433304,
},
["Carta de Hearthstone: Hogger"] = {
433305,
},
["Carta de Hearthstone: Barón Geddon"] = {
433306,
},
["Carta de Hearthstone: Bendición de reyes"] = {
433307,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Carta de Hearthstone: Misiles Arcanos"] = {
433309,
},
["Carta de Hearthstone: Deflagración Arcana"] = {
433310,
},
["Carta de Hearthstone: Disparo Arcano"] = {
433311,
},
["Carta de Hearthstone: Piroexplosión"] = {
433312,
},
["Carta de Hearthstone: Ventisca"] = {
433313,
},
["Carta de Hearthstone: Rectitud"] = {
433314,
},
["Carta de Hearthstone: Preparación"] = {
433315,
},
["Carta de Hearthstone: Demosaurio cargado"] = {
433316,
},
["Carta de Hearthstone: ¡BAILA, INSECTO!"] = {
433317,
},
["Not Visible Aura [DNT]"] = {
433318,
},
["Kill Credit and Conversation [DNT]"] = {
433319,
},
["Create Algari Mana Potion (DNT)"] = {
433322,
433332,
433342,
},
["Create Cavedweller's Delight (DNT)"] = {
433323,
433333,
433343,
},
["Create Slumbering Soul Serum (DNT)"] = {
433324,
433334,
433344,
},
["Create Draught of Silent Footfalls (DNT)"] = {
433325,
433335,
433345,
},
["Create Draught of Shocking Revelations (DNT)"] = {
433326,
433336,
433346,
},
["Create Grotesque Vial (DNT)"] = {
433327,
433337,
433347,
},
["Create Potion of Unwavering Focus (DNT)"] = {
433328,
433338,
433348,
},
["Create Frontline Potion (DNT)"] = {
433329,
433339,
433349,
},
["Create Tempered Potion (DNT)"] = {
433330,
433340,
433350,
},
["Create Potion of the Reborn Cheetah (DNT)"] = {
433331,
433341,
433351,
},
["Indumentaria: Colección lavanda de juerguista primaveral"] = {
433352,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Volver a la entrada de la mazmorra"] = {
433367,
},
["[DNT] Item - Rocket - Mount"] = {
433372,
},
["[DNT] Item - Rocket - Boost"] = {
433379,
},
["[DNT] Item - Rocket - Boost - Start"] = {
433381,
},
["Muro de pinchoenjambres"] = {
433382,
433383,
433384,
433385,
},
["[DNT] Item - Rocket - Boost - Gravity"] = {
433386,
},
["[DNT] Bind"] = {
433388,
443315,
443316,
},
["Extraer gema"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Carga correteadora"] = {
433403,
433405,
433406,
450194,
450197,
450198,
},
["[DNT] Tracking"] = {
433404,
1245832,
1245944,
},
["Mina de telaraña"] = {
433409,
433419,
},
["Chillido atemorizador"] = {
433410,
},
["Evacuación"] = {
433413,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Desmontar de tormengrajo"] = {
433420,
434516,
},
["Mina globo de seda nerubiana - Larga"] = {
433423,
},
["Invocar a Gryphadin"] = {
433424,
},
["Desvanecer telaraña - 2,5"] = {
433429,
433437,
},
["Telaraña - 2,5"] = {
433430,
},
["Marcador de Engendrar cadáver"] = {
433431,
},
["Telaraña - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Telaraña - 10"] = {
433440,
453944,
},
["Desvanecer telaraña - 10"] = {
433441,
},
["Lanzamiento de telaraña"] = {
433448,
433449,
433450,
433513,
458982,
459000,
459004,
459006,
459012,
},
["Grimorio del observador maldito"] = {
433451,
},
["Grimorio del observador fervoroso"] = {
433452,
},
["Nerubiano"] = {
433453,
433454,
434110,
439808,
441551,
446312,
446315,
449503,
449699,
451030,
452752,
452753,
452763,
453240,
453501,
455388,
455390,
456681,
456683,
464869,
1295497,
},
["Grimorio del observador atiborrado de maná"] = {
433456,
},
["Grimorio del observador temible"] = {
433467,
},
["Grimorio del observador apestado"] = {
433468,
},
["Grimorio del observador susurrante"] = {
433469,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Hojas de fase"] = {
433475,
433517,
433518,
433519,
433869,
433877,
433880,
433897,
434155,
434860,
435143,
442984,
454721,
460161,
464224,
464225,
464227,
464231,
464232,
464233,
1235246,
1235576,
},
["Decor Item Test"] = {
433476,
},
["Teleport to Coreway [DNT]"] = {
433477,
},
["End Scene [DNT]"] = {
433478,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["Montar en volador de huida"] = {
433496,
442291,
},
["Antorcha despojada"] = {
433500,
436338,
440810,
},
["Mordedura de colmillo"] = {
433509,
},
["Resucitando miembro del equipo"] = {
433515,
434438,
436758,
},
["[DNT]Give Player Conch Whistle"] = {
433516,
},
["Frost Cosmetic [DNT]"] = {
433525,
},
["Grimorio del miradaoscura de Xoroth"] = {
433532,
},
["Grimorio del miradaoscura de Eredath"] = {
433533,
},
["Grimorio del miradaoscura abisal"] = {
433534,
},
["Grimorio del miradaoscura moldeafallas"] = {
433535,
},
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["Cosmetic - Reciting a Spell"] = {
433541,
},
["Carta de Hearthstone: Cairne Pezuña de Sangre"] = {
433543,
},
["Alijo de vigor"] = {
433547,
},
["Cristalización"] = {
433549,
433666,
433667,
433668,
433670,
433673,
453210,
453250,
},
["Rito de santificación"] = {
433550,
433568,
},
["[DNT] Explode"] = {
433552,
436715,
1295169,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Arrastrando un huevo dorado"] = {
433555,
433556,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["Movimiento de huevo dorado"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Entrada de máquina topo"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Rito de ruego"] = {
433583,
433584,
433682,
},
["¡Salpicado!"] = {
433600,
433651,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["Hilo de golpe crítico"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Hilo de celeridad"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Hilo de parasitar"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Hilo de maestría"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Hilo de velocidad"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Hilo de aguante"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Hilo de versatilidad"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Estrago sin mesura"] = {
433618,
},
["Pedir máquina topo"] = {
433642,
433643,
435558,
1217905,
1217906,
},
["Indumentaria: Vestimentas lavanda de juerguista primaveral"] = {
433644,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["Tesoro despojado"] = {
433659,
436108,
436238,
436250,
},
["10.2.5 HSAnn - HS Minion - Buff - Taunt"] = {
433663,
},
["[DNT] Ozumat"] = {
433664,
},
["10.2.5 HSAnn - HS Minion  - End of Your Turn - Baron Geddon"] = {
433675,
},
["Tótem de agua de Roska"] = {
433676,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["[DNT] Player - Game Starting Aura"] = {
433686,
},
["Cancel Totem Marker Aura [DNT]"] = {
433687,
},
["Shadow Orb Visual"] = {
433690,
},
["Abandonar vagoneta"] = {
433694,
},
["Despawn Totem Ping [DNT]"] = {
433695,
},
["Minor Find - Totem Area Trigger - Need Excavation Aura [DNT]"] = {
433696,
},
["[DNT] Pages Acquired"] = {
433697,
433698,
},
["10.2.5 HSAnn - HS Spell  - Ragnaros - EndYourTurn"] = {
433701,
},
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["Procuratierra"] = {
433712,
433714,
433715,
},
["Uno con la oscuridad"] = {
433716,
},
["Égida de Forjaz"] = {
433720,
434904,
463154,
},
["Agua de manantial primigenia"] = {
433726,
},
["Cortar telaraña"] = {
433727,
433756,
433836,
},
["Canalización de cristal"] = {
433729,
},
["Agua de manantial purificada"] = {
433734,
434218,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Lanzador de gravedad gnómico"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433793,
433851,
},
["Enjambre incesante"] = {
433746,
433747,
433781,
450969,
450981,
1242046,
},
["Crecimiento protector"] = {
433748,
},
["[DNT]Pen Plant Kill Credit"] = {
433750,
},
["Holy Visual [DNT]"] = {
433754,
},
["10.2.5 HSAnn - HS Spell - Arcane Explosion"] = {
433760,
},
["Despertar de la ambición del traidor"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Ojo del enjambre"] = {
433765,
433766,
433779,
434408,
435151,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Ancient of Lore"] = {
433775,
},
["[DNT] 10FX Void Beam, Cosmic -> STATE_OMNI"] = {
433782,
},
["Tajo enredador"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Bolsa de blasones despiertos de draco"] = {
433790,
},
["Reese"] = {
433791,
},
["Energía errática"] = {
433795,
433796,
433798,
1246224,
},
["Faltriquera de blasones despiertos de vástago"] = {
433800,
},
["Hap'he"] = {
433802,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["¡Derrota!"] = {
433816,
},
["TEMP [DNT]"] = {
433818,
1217174,
},
["Indumentaria: Equipo de la general forestal oscura"] = {
433822,
},
["Piel de la tierra"] = {
433823,
},
["Escarcha de manantial"] = {
433826,
433829,
},
["Oleada onírica"] = {
433831,
},
["Huge Shadow Portal Visual"] = {
433833,
},
["Kill Credit and Dummy Ping [DNT]"] = {
433837,
455517,
1225374,
},
["Phase: Kobyss Stealthed"] = {
433838,
},
["Ojos de los centinelas"] = {
433839,
},
["Inspeccionar cuerpo"] = {
433842,
},
["Ritos de la llama"] = {
433846,
},
["Ritos del relámpago"] = {
433847,
},
["Ritos del metal"] = {
433848,
},
["Prueba de ángulo"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Fireball"] = {
433855,
433856,
433858,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
},
["Currency Drop [DNT]"] = {
433870,
},
["Currency Award [DNT]"] = {
433872,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Facultad de compañero"] = {
433878,
},
["¡Propulsión!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Golpe vampírico"] = {
433895,
433899,
433901,
434422,
434674,
445669,
},
["Excoriación"] = {
433896,
439632,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Levantando felino"] = {
433904,
440657,
440659,
440660,
472374,
},
["Voluntad del profeta"] = {
433905,
},
["[DNT] Summon Cat"] = {
433906,
},
["Teletransporte de Ventormenta a Bel'ameth"] = {
433910,
444656,
},
["Teletransporte a: Amirdrassil"] = {
433914,
},
["[DNT] Get Thread"] = {
433916,
439862,
},
["[DNT] Kuldas Machine Speaker Ritual - Cosmetic Channel"] = {
433923,
},
["Warlock Visual [DNT]"] = {
433926,
},
["WAMartillo rompible - Arrodillado - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["Tromba inestable"] = {
433930,
434021,
434022,
434070,
434071,
434072,
},
["Nature Beam [DNT]"] = {
433933,
},
["Recién convertido"] = {
433934,
433981,
434493,
},
["Reading [DNT]"] = {
433937,
},
["[DNT] Play Restore the Flame RTC"] = {
433941,
},
["Un cáliz dracónico pequeño"] = {
433944,
},
["Acometida potenciada"] = {
433946,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["Registro"] = {
433948,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Aplicar cataplasma"] = {
433951,
434045,
},
["Mage Visual [DNT]"] = {
433952,
433959,
},
["[DNT] Summon - Random Chance"] = {
433953,
433960,
455506,
},
["¡Excavar!"] = {
433964,
},
["Bomba arathi"] = {
433966,
434670,
434671,
434675,
434676,
434677,
448462,
448465,
448630,
448835,
451077,
451089,
451090,
451093,
},
["[DNT] Alt Skip"] = {
433967,
},
["Veneno de reptador"] = {
433968,
434080,
438941,
},
["[DNT] Broadcast Text"] = {
433971,
},
["Un sombrero de expedicionario pequeño"] = {
433972,
},
["Un gorro orejero pequeño"] = {
433975,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["Forma de vuelo huargen"] = {
434017,
},
["Prospección algariana"] = {
434018,
},
["Aplastamiento algariano"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["Misiones del mundo y modo aventura"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Suelo empapado en sangre"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
},
["Widget Icons - Water [DNT]"] = {
434039,
},
["Widget Icons - Earth [DNT]"] = {
434040,
},
["Widget Icons - Air [DNT]"] = {
434041,
},
["Facultad de las profundidades"] = {
434042,
434043,
434240,
},
["Targeting Trigger"] = {
434046,
434848,
436131,
436135,
436137,
442369,
462793,
},
["[DNT] Summon - Drakonid"] = {
434047,
},
["Trampa de llamas"] = {
434048,
},
["Tromba de Fuegoscuro"] = {
434049,
434053,
434109,
434116,
},
["[DNT] Summon - Djaradin"] = {
434052,
},
["Summon Spiders from Grub Eggs [DNT]"] = {
434054,
},
["[DNT] Summon - Tuskarr A"] = {
434055,
},
["[DNT] Summon - Tuskarr B"] = {
434056,
},
["[DNT] Summon - Centaur"] = {
434057,
},
["[DNT] Summon - Scarabs"] = {
434058,
},
["[DNT] Summon - Gnolls"] = {
434059,
},
["10.2.5 HSAnn - HS Table - Stool - Your Turn"] = {
434066,
435764,
},
["10.2.5 HSAnn - HS Table - Stool - NOT Your Turn"] = {
434067,
},
["Invocar vehículo cañonero"] = {
434068,
},
["Excavación grande - Quitar malas hierbas 1 - Busto parlante"] = {
434074,
},
["Excavación grande - Quitar malas hierbas 2 - Busto parlante"] = {
434076,
},
["Rebote oscuro"] = {
434077,
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Carta de Hearthstone: Mano de protección"] = {
434088,
},
["Hebras de hilera"] = {
434089,
434090,
434091,
434093,
434113,
439779,
439781,
439782,
439783,
439784,
439801,
442037,
442038,
451124,
456170,
459649,
465674,
},
["Tiempo embotellado"] = {
434097,
434099,
434104,
434117,
434134,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Sostener parasol"] = {
434106,
},
["Atrapar alfazaque"] = {
434115,
},
["Alfazaque atrapado"] = {
434118,
},
["Chasquido de tela de hilera"] = {
434119,
439778,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Entereza sangrienta"] = {
434136,
},
["Flor onírica"] = {
434141,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Infligir pesar"] = {
434143,
434144,
460049,
},
["Tentempiés de loro"] = {
434146,
434148,
434149,
434219,
434221,
434224,
},
["[DNT]Beetle Phase Kill Credit"] = {
434147,
435179,
},
["[DNT] Void Zone - Parrot Snacks - Spawn Setup"] = {
434150,
},
["Don de los San'layn"] = {
434152,
434153,
},
["Pedidos"] = {
434156,
434158,
434161,
},
["Fuerza visceral"] = {
434157,
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 - Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 - Tracking"] = {
434170,
434171,
434172,
},
["Caramelo dracónido antiguo"] = {
434173,
},
["Diente astillado"] = {
434174,
},
["[DNT] Research Site 01 - Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 - Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 - Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 - Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 - Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 - Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 - Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 - Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 - Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 - Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
434750,
434928,
434929,
434930,
434931,
434932,
434933,
434934,
434936,
434937,
434938,
434939,
434940,
434944,
434945,
},
["[DNT] Dummy Aura - VFX"] = {
434204,
434205,
434206,
434207,
},
["Vacío ambiental"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["[DNT] Player Tracker"] = {
434216,
434217,
},
["Poder del Sueño"] = {
434220,
},
["Aplicar feromonas"] = {
434225,
434232,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445199,
},
["Muñeco de nieve extraño"] = {
434228,
434243,
434247,
},
["Bestia de sangre"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Coágulo de sangre"] = {
434242,
439209,
439210,
},
["La sangre es vida"] = {
434246,
434260,
434273,
},
["Control del Sueño"] = {
434249,
},
["Carga oscura de Alleria"] = {
434253,
},
["[DNT] Build the Set - Rock02"] = {
434256,
},
["[DNT] Build the Set - Haystack"] = {
434258,
},
["[DNT] Build the Set - Tree"] = {
434259,
},
["Pacto de los San'layn"] = {
434261,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
