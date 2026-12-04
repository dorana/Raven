local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Eve festiva"] = {
1254212,
},
["Bob abrigado"] = {
1254213,
},
["[DNT] Give Me Swirly Ball"] = {
1254218,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Desmaterialización errática"] = {
1254239,
},
["Explosión inmovilizadora"] = {
1254240,
1254241,
},
["Saltar sobre objetivo"] = {
1254242,
},
["Repulsión del Vacío"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Lágrimas de L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Corriente de marea"] = {
1254251,
},
["Lamento de los naaru"] = {
1254256,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Dardo de Vacío"] = {
1254261,
},
["Dagas de toque mortal"] = {
1254265,
},
["Rayo ceniciento"] = {
1254307,
1254310,
},
["Cosmetic - Fireball Always misses current Target"] = {
1254313,
},
["Read Scroll [DNT]"] = {
1254317,
},
["[DNT] Seal"] = {
1254319,
},
["[DNT] Seal!!"] = {
1254334,
},
["Aprender evadir"] = {
1254335,
},
["Traición etérea"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["Cristal de corazón vil inestable"] = {
1254339,
1255200,
1266821,
},
["Energía proyectada"] = {
1254343,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
},
["(PH LEGION REMIX MOUNT)"] = {
1254363,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Grab More"] = {
1254366,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Drop"] = {
1254367,
},
["Propulsión umbría"] = {
1254370,
},
["Papasapo maldito"] = {
1254376,
},
["Compañero de celador nidífugo"] = {
1254381,
},
["Inundación cósmica"] = {
1254387,
1254388,
1254389,
},
["Fango cósmico"] = {
1254392,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Huevo de papasapo"] = {
1254394,
},
["Lanzar papasapo"] = {
1254399,
},
["Senda de los Brisaveloz"] = {
1254400,
},
["Interrupt [DNT]"] = {
1254402,
},
["Periodic [DNT]"] = {
1254404,
},
["Talking [DNT]"] = {
1254405,
},
["Masas inquietas"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Arremetida rajavacío"] = {
1254455,
1254456,
1254457,
1254561,
1254583,
1254769,
1286394,
1286397,
},
["[DNT] Boo!"] = {
1254458,
1254459,
1254467,
1254468,
1254469,
1254485,
1254501,
1254502,
1254503,
1254922,
1254923,
},
["[DNT] Kids Keep Talking 01"] = {
1254470,
},
["[DNT] Kids Keep Talking 02"] = {
1254471,
},
["[DNT] Kids Keep Laughing"] = {
1254472,
},
["[DNT] Kid Done Laughing"] = {
1254473,
},
["[DNT] Kid Done Talking 02"] = {
1254474,
},
["[DNT] Kid Done Talking 01"] = {
1254476,
},
["[DNT] Delay While Moving - 1 sec"] = {
1254481,
},
["[DNT] Done Delaying"] = {
1254482,
},
["[DNT] Random Delay Dummy Aura 1-3 Seconds"] = {
1254483,
},
["[DNT]Animate Codex"] = {
1254493,
},
["[DNT] Fragile Supplies"] = {
1254511,
},
["Que todo arda"] = {
1254512,
},
["Guardián de los portales del tiempo"] = {
1254513,
},
["Gelatina concentrada"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Marcar sobreviviente"] = {
1254519,
},
["Protección de Gelatinoso"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["¡Sobrecarga arcana!"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["Orbe de reabastecimiento"] = {
1254534,
1254570,
1254577,
1254752,
},
["[DNT] Ping Arcane Charge Summon"] = {
1254535,
},
["[DNT]Bookcase Sparkle"] = {
1254536,
},
["[DNT]Book Missile"] = {
1254542,
1254544,
1254554,
},
["[DNT]Summon Arcane Tome"] = {
1254543,
},
["[DNT] Summon Arcane Charge on Death"] = {
1254547,
},
["Sendero de negligencia oscura"] = {
1254551,
},
["Sendero de desgracia inflexible"] = {
1254555,
},
["Sendero de la cima suprema"] = {
1254557,
},
["Camino de las profundidades cavernosas"] = {
1254559,
},
["Camino del núcleo fracturado"] = {
1254563,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["Senda del magister devoto"] = {
1254572,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Aparición de cristal"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["Liberación de energía"] = {
1254595,
},
["[DNT] Outro"] = {
1254597,
1261353,
1261406,
1261408,
1269083,
1269115,
},
["Recoger silla tapizada del almirantazgo"] = {
1254602,
},
["Recoger cerca de Boralus"] = {
1254603,
},
["Recoger poste de cerca de Boralus"] = {
1254604,
},
["Recoger cajón de embalaje Valiente"] = {
1254605,
},
["Recoger mesa pequeña de Mar y Madera"] = {
1254606,
},
["Recoger mesa grande de Mar y Madera"] = {
1254607,
},
["Recoger candelabro de almirante"] = {
1254608,
},
["Recoger cómoda de Mar y Madera"] = {
1254609,
},
["Recoger biblioteca de cascoproa"] = {
1254610,
},
["Recoger gallinero de Presabrenna"] = {
1254611,
},
["Recoger farol de cobre del almirantazgo"] = {
1254612,
},
["Recoger picadora de Presabrenna"] = {
1254613,
},
["Recoger bomba de agua de Canto Tormenta"] = {
1254614,
},
["Recoger estufa de Canto Tormenta"] = {
1254615,
},
["Recoger emblema de Tiragarde"] = {
1254616,
},
["Recoger estantería de Boralus"] = {
1254617,
},
["Recoger estantería doble de maresabio"] = {
1254618,
},
["Recoger cama del almirante"] = {
1254619,
},
["Recoger silla de Mar y Madera"] = {
1254620,
},
["Recoger candelabro colgante del almirante"] = {
1254621,
},
["Recoger tienda de mercado verde de Boralus"] = {
1254623,
},
["Bendición radiante"] = {
1254624,
},
["Recoger antorcha enmarcada de Punto del Fundador"] = {
1254625,
},
["Recoger cerca de Punto del Fundador extensa y antigua"] = {
1254626,
},
["Recoger cerca de Punto del Fundador antigua"] = {
1254627,
},
["Recoger poste de cerca de Punto del Fundador"] = {
1254628,
},
["Recoger poste de cerca de Punto del Fundador antiguo"] = {
1254629,
},
["Recoger molino de agua de Punto del Fundador"] = {
1254630,
},
["Botín de buscador de tesoros"] = {
1254631,
1293799,
},
["Recoger cerca de Punto del Fundador rota"] = {
1254632,
},
["Recoger cerca de Punto del Fundador antigua y rota"] = {
1254633,
},
["Disenchant [DNT]"] = {
1254634,
},
["Marea negra"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Recoger silla acolchada de felpa"] = {
1254636,
},
["Encendido de núcleo solar"] = {
1254638,
1257988,
1257989,
},
["Recoger cuenco fúngico de jardín frondoso"] = {
1254639,
},
["Prisma de erupción solar"] = {
1254640,
1255504,
},
["Glóbulo putrefacto"] = {
1254641,
1257925,
1257969,
},
["Pozo atronador"] = {
1254642,
1254644,
},
["Desobediencia despierta"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["Chakram rebotador"] = {
1254666,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["Garfa ardiente"] = {
1254671,
1254672,
},
["Alba abrasadora"] = {
1254673,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["Garras de viento"] = {
1254676,
1254677,
},
["Viento iracundo"] = {
1254678,
1254679,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Canción de vendaval"] = {
1254682,
1254683,
1254684,
1254685,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Reparar mecanotanque"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Elíxir evasivo"] = {
1254699,
1254700,
1261065,
},
["[DNT] Suspicious Rock"] = {
1254701,
},
["[DNT] Ping Rock"] = {
1254702,
},
["[DNT] Highlight Spectral Sight"] = {
1254703,
},
["[DNT] Summon Bonus Power"] = {
1254705,
1254765,
1254920,
1254930,
},
["Fervor de medianoche"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Lluvia rejuvenecedora"] = {
1254714,
},
["Baluarte del crepúsculo"] = {
1254715,
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["Velo anochecedor"] = {
1254722,
1254929,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Devoción crepuscular"] = {
1254724,
1254891,
},
["Ojo de revelación"] = {
1254731,
1254733,
1254751,
1254754,
1254755,
},
["Beber de jarra"] = {
1254732,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["[DNT] Q03 - Quest Abandon"] = {
1254736,
},
["[DNT] Lockbox Destroyed"] = {
1254737,
},
["[TEST] Mysterious Opalescent Iridescence"] = {
1254749,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Enter Scenario Only"] = {
1254759,
},
["Golpe paranoide"] = {
1254760,
},
["Salva de saeta de época"] = {
1254761,
1255423,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["Fragmento de llave de arca"] = {
1254774,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Scrubbing Floor (w/ sponge + bubbles) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Acometida de garras"] = {
1254816,
},
["Descarga atrapante"] = {
1254817,
},
["TEST - Material Orb"] = {
1254821,
},
["Oyente cuorebrillo"] = {
1254822,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Teletransporte: Aguja Brisaveloz"] = {
1254840,
},
["Canción interminable"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["Recoger pozo cobrizo de Canto Tormenta"] = {
1254844,
},
["Recoger cofre del tesoro de Tiragarde"] = {
1254846,
},
["Recoger cortina verde Valiente"] = {
1254847,
},
["Recoger aplique cobrizo de maresabio"] = {
1254848,
},
["Sorpresa de suministros de la expedición científica k'areshi"] = {
1254850,
},
["Recoger cortinas de cuero recogidas del lado derecho"] = {
1254852,
},
["Establecer mapa de piedra angular: Aguja Brisaveloz"] = {
1254855,
},
["Nova devoradora"] = {
1254856,
},
["Recoger entrada principal de Punto del Fundador"] = {
1254859,
},
["Elección de zona realizada"] = {
1254861,
},
["Elección de zona restablecida"] = {
1254863,
},
["Puerta astral"] = {
1254872,
1254873,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Excedente de investigación"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Vientos estivales cálidos"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Portador de gallinas"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Tajo crepuscular"] = {
1254886,
1255244,
1255245,
},
["[DNT] Riding Yak - Maintain Summons"] = {
1254887,
1287215,
},
["[DNT] Grab Hen"] = {
1254888,
},
["Poder del crepúsculo"] = {
1254889,
1254890,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["Pegajosidad"] = {
1254907,
1266464,
},
["Zona nula"] = {
1254908,
1254909,
1256000,
1256013,
1256014,
1256045,
1286512,
1287010,
1287014,
},
["Contar gallinas"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
},
["Agregar cuadro \"El alto exarca\""] = {
1254913,
},
["Agregar cuadro \"La forestal del Vacío\""] = {
1254914,
},
["Agregar cuadro \"La Emisaria\""] = {
1254915,
},
["Agregar cuadro \"El Redentor\""] = {
1254916,
},
["[dnt] Crystalline Vessel visuals"] = {
1254917,
},
["[DNT] Riding Hen Anim Replacement"] = {
1254919,
},
["[DNT] Riding Yak - Override"] = {
1254921,
},
["[DNT] Remove Hen Holder"] = {
1254924,
},
["Is Caster"] = {
1254931,
},
["Llamada totémica"] = {
1254933,
1254934,
1254948,
},
["[DNT] Ping Nomi"] = {
1254939,
},
["[dnt] Cast Ritual Override Aura"] = {
1254943,
},
["[DNT] Deposit Candy"] = {
1254946,
},
["Lanzando magia ritual"] = {
1254947,
1255180,
},
["Lanzar ritual"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incinerar raíces"] = {
1254955,
},
["Disparo especial abrasador"] = {
1254956,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Recapitulación"] = {
1254960,
},
["Recolección de bayas"] = {
1254962,
1255266,
},
["[DNT] Splat Spill"] = {
1255148,
},
["Cosmetic - SitMedium and Talk Breakable [DNT]"] = {
1255149,
},
["[DNT] Berry Splat Spill"] = {
1255150,
},
["[DNT] Trapped Aura"] = {
1255151,
},
["Rayo malicioso"] = {
1255152,
1261439,
1278899,
},
["Abandonar resumen"] = {
1255153,
},
["Abandonar recapitulación"] = {
1255154,
1255155,
1271820,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Saciedad del Vacío"] = {
1255158,
},
["Prototipo mecánico Pantera MK-0"] = {
1255159,
},
["Fuente de sombras"] = {
1255161,
1255167,
1255172,
1255444,
},
["Orb Visual [DNT]"] = {
1255162,
},
["Orb Transform [DNT]"] = {
1255163,
1255188,
1255189,
1255190,
1255191,
},
["Disparo de dispersión explosivo"] = {
1255170,
1255171,
1255174,
},
["Prototipo de acero Pantera MK-0"] = {
1255179,
},
["Murciélago colgado"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["Marcha de Bellamy"] = {
1255193,
},
["Textos robados"] = {
1255197,
},
["Succionar maná"] = {
1255199,
1255209,
},
["Llamar dracohalcón"] = {
1255202,
1255206,
},
["Recoger cofre de almacenamiento demoníaco"] = {
1255212,
},
["Recoger campana de navegación de Boralus"] = {
1255213,
},
["Recoger alfombra enmarcada de Dornogal"] = {
1255214,
},
["Recoger mesada de Rocalumbre"] = {
1255215,
},
["Recoger tumbona de Manantiales Peñascosos"] = {
1255216,
},
["Recoger jacuzzi de Manantiales Peñascosos"] = {
1255217,
},
["Tempestad obsidiana"] = {
1255218,
},
["Pila de textos robados"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Impacto de bayas"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["Dracohalcón clamallamas"] = {
1255237,
1255239,
},
["[DNT] Bee Hive"] = {
1255238,
},
["Draco abisal de chispa estelar"] = {
1255246,
},
["Teletransporte: Cavernas de Maisara"] = {
1255247,
},
["Establecer mapa de piedra angular: Cavernas de Maisara"] = {
1255252,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Vencedor vilretama vildesdén"] = {
1255264,
},
["Llamas incendiarias"] = {
1255267,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["Esencia vinculada con Aln"] = {
1255277,
1255460,
},
["Maraña de vides vibrantes"] = {
1255278,
1255296,
1255333,
1255357,
1255367,
},
["Cicatriz radiante"] = {
1255310,
1255389,
1257746,
1277597,
},
["Baya remadora de río"] = {
1255331,
},
["Regalo de la floración"] = {
1255332,
},
["acechado"] = {
1255334,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["Establecer mapa de piedra angular: Foso de Saron"] = {
1255365,
},
["Teletransporte: Foso de Saron"] = {
1255366,
},
["Grisgrís llevados"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Atadura del Vacío"] = {
1255390,
1269545,
},
["Teletransporte: Punto del Nexo Xenas"] = {
1255391,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Establecer mapa de piedra angular: Punto del Nexo Xenas"] = {
1255396,
},
["Inmunidad al control"] = {
1255397,
},
["Soltar grisgrís"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["Puñetazo salvaje sanador de luchador"] = {
1255411,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["Establecer mapa de piedra angular: Bancal del Magister"] = {
1255430,
},
["Aullador vildesdén del destripador"] = {
1255431,
},
["Tónico de combate para la fuerza de luchador"] = {
1255432,
},
["Teletransporte: Bancal del Magister"] = {
1255433,
},
["Invocar vehículo de balista"] = {
1255435,
},
["Tónico de combate para la agilidad de luchador"] = {
1255439,
},
["Tónico de combate para el intelecto de luchador"] = {
1255440,
},
["Recoger antorcha de pie de Punto del Fundador"] = {
1255442,
},
["Recoger maceta con bandas del Ventajo"] = {
1255443,
},
["Recoger trono con grabado terráneo"] = {
1255445,
},
["Recoger banco de Bosques de Freya"] = {
1255446,
},
["Recoger biblioteca de Dornogal"] = {
1255447,
},
["Recoger plataforma de descanso de Comarca de los Carneros"] = {
1255448,
},
["Forma aladesdénica de druida vil"] = {
1255451,
},
["Martillo ferviente"] = {
1255452,
},
["Lobohalcón vildesdén"] = {
1255456,
},
["Disco vildesdén del archimago"] = {
1255463,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Justicia ineludible"] = {
1255466,
1255468,
1255469,
},
["Compañero del gran maestro vildesdén"] = {
1255467,
},
["Destrero del alto señor vildesdén"] = {
1255471,
},
["Buscador vildesdén del sumo sacerdote"] = {
1255475,
},
["Presagio vildesdén de la hoja oculta"] = {
1255477,
},
["Tempestad vildesdén del clarividente"] = {
1255478,
},
["Corcel nefasto del señor abisal vildesdén"] = {
1255480,
},
["Vermis de guerra vildesdén"] = {
1255482,
},
["Vuelo sincronizado"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
},
["Recoger farol del Salto"] = {
1255490,
},
["Recoger asiento de Bosques de Freya"] = {
1255491,
},
["Recoger mesa de Bosques de Freya"] = {
1255492,
},
["Recoger brasero de Dornogal"] = {
1255493,
},
["Recoger farol colgante de Dornogal"] = {
1255494,
},
["Recoger aplique colgante de Dornogal"] = {
1255495,
},
["Recoger farola centinela de Paso Horadado"] = {
1255496,
},
["Rodado nevado"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Amenaza abrumadora"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Encantamiento inconcluso de estudiante"] = {
1255535,
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["Proyección de llamas"] = {
1255547,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Diario con anotaciones de lanzamiento de hechizos"] = {
1255549,
1255551,
1255552,
},
["Texto antiguo plagiado"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Is Enforcer"] = {
1255559,
},
["Tormenta de cruzado"] = {
1255567,
},
["Intermedio 1"] = {
1255568,
1255571,
},
["Intermedio 2"] = {
1255572,
1255573,
},
["Intermedio 3"] = {
1255574,
1255575,
},
["Vacío mordisqueador"] = {
1255579,
1255680,
1255683,
},
["Juicio de la noche"] = {
1255580,
1255581,
1255582,
1255583,
1320932,
},
["Nulleaus"] = {
1255592,
1255593,
},
["Tromba umbría"] = {
1255594,
1255624,
},
["Experimento de alquimia estudiantil"] = {
1255596,
1255597,
1255598,
},
["Alba radiante"] = {
1255622,
1255623,
1255627,
},
["Residuo espectral"] = {
1255629,
},
["Sabiduría infinita de Moratari"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["[DNT] Summon Domanaar Brute"] = {
1255664,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Paso de espinas"] = {
1255669,
1255673,
1255674,
1255675,
1255676,
1255748,
1318772,
},
["Portal de previsualización de marcha eterna"] = {
1255679,
1285065,
1285069,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocolo de violencia"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocolo de sustento"] = {
1255687,
},
["Protocolo de depredación"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Levantamiento cristalino"] = {
1255690,
1255693,
1255695,
1255698,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Potenciar orbe del Vacío"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Baluarte masivo"] = {
1255702,
1271432,
},
["Llamar baba"] = {
1255703,
1255705,
},
["Recoger estante de pared con cadenas terráneo"] = {
1255714,
},
["Recoger tienda de almacenamiento del Salto"] = {
1255715,
},
["Recoger cerca algari"] = {
1255716,
},
["Recoger poste de cerca algari"] = {
1255717,
},
["Recoger fuente de Bosques de Freya"] = {
1255718,
},
["Recoger canastas del mercado de las Tierras Forjadoras"] = {
1255719,
},
["Recoger cajón de almacenamiento terráneo"] = {
1255720,
},
["Recoger cofre de almacenamiento de hidromielería"] = {
1255721,
},
["Recoger blanco de contrincante terráneo"] = {
1255722,
},
["Recoger réplica de célula de estasis de la Máquina del Despertar"] = {
1255723,
},
["Recoger gran barril de Gundargaz"] = {
1255724,
},
["Recoger barril de depósito de hidromielería"] = {
1255725,
},
["Recoger rosas gilneanas secas"] = {
1255726,
},
["Recoger vid trepadora de Hyjal"] = {
1255727,
1262464,
},
["Recoger pergamino de ritual zandalari antiguo"] = {
1255728,
1262465,
},
["Recoger fragmento de pilar"] = {
1255729,
1262472,
},
["Recoger lámpara lunar de filigrana inactiva"] = {
1255730,
},
["Recoger ancla Valiente ornamental"] = {
1255731,
1262476,
},
["Recoger cama con dosel élfica elegante"] = {
1255732,
},
["Recoger cofre élfico enjoyado"] = {
1255733,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01_Unlit.m2"] = {
1255734,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02_Unlit.m2"] = {
1255735,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Special_TargetDummy01.m2"] = {
1255736,
},
["Radiancia abrasadora"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273071,
1273072,
1273073,
1276639,
1278092,
},
["Oscuridad en ciernes"] = {
1255749,
1255750,
1261253,
},
["Manifestación de medianoche"] = {
1255763,
1258744,
1259275,
},
["Sostener pescado atravesado por una lanza"] = {
1255769,
},
["Rechazado"] = {
1255775,
1255776,
},
["Guadaña vildesdén del Asolador"] = {
1255777,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["Llave de la Arcantina"] = {
1255786,
1255801,
1255802,
1258080,
1258081,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["Piedrasol radiante"] = {
1255804,
1255947,
},
["Núcleos energizados"] = {
1255807,
1255812,
1255818,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Haz anulador"] = {
1255819,
1255822,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Hojas corrompidas del Rey Caído"] = {
1255831,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Infectando"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["Encontrado"] = {
1255850,
},
["Portal de singularidad"] = {
1255852,
},
["Quemadura alascuas"] = {
1255853,
1255856,
1255857,
},
["Puerto del Vacío"] = {
1255858,
},
["Entrega de piedra rúnica"] = {
1255859,
1303821,
},
["Recoger tienda del relicario"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Recoger trono de señor de la guerra de la Horda"] = {
1255876,
},
["Recoger entrada principal de Bel'ameth"] = {
1255877,
},
["Recoger acuario de celebrante lunar"] = {
1255878,
},
["Proyectil cósmico"] = {
1255879,
},
["Baba llamada"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Haz umbrío"] = {
1255884,
1255885,
1269935,
1269936,
},
["Caparazón del olvido"] = {
1255886,
},
["Void Spawn Portal Spawn in"] = {
1255890,
},
["Dissolve in Beam"] = {
1255892,
1255910,
1255915,
1258162,
},
["Devoción oscura"] = {
1255893,
1255896,
1256352,
},
["Recoger fogata de valle de Tirisfal"] = {
1255900,
},
["Recoger vela de fuego maldito"] = {
1255901,
},
["Recoger réplica de taladro de los Páramos Rugientes"] = {
1255902,
},
["Recoger candelabro de Gundargaz"] = {
1255903,
},
["Recoger cuna de celebrante lunar"] = {
1255904,
},
["Recoger almohada cilíndrica amplia de celebrante lunar"] = {
1255905,
},
["Recoger almohada cilíndrica de celebrante lunar"] = {
1255906,
},
["Recoger biombo de privacidad de celebrante lunar"] = {
1255907,
},
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["Objetivo enfocado"] = {
1255930,
},
["Kill Procs"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["Recuerdo de escarcha"] = {
1255967,
},
["Guadaña del Asolador"] = {
1255968,
1255977,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["¡Marcar!"] = {
1255972,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["Desenredar las raíces"] = {
1255985,
},
["Recoger tocador ornamentado de celebrante lunar"] = {
1255991,
},
["Recoger neceser de maquillaje de celebrante lunar"] = {
1255992,
},
["Recoger contenedor de bambú de celebrante lunar"] = {
1255993,
},
["Recoger bandeja de té de celebrante lunar"] = {
1255994,
},
["Recoger taza de té de celebrante lunar"] = {
1255995,
},
["Recoger tetera de celebrante lunar"] = {
1255996,
},
["Recoger juego de té de celebrante lunar"] = {
1255997,
},
["Recoger jarrón con rama de arce de celebrante lunar"] = {
1255998,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Pasoscuro"] = {
1256005,
1256006,
1256042,
1256132,
1286327,
},
["Excursión del murosombra"] = {
1256007,
},
["Espíritu implacable"] = {
1256016,
},
["Zona nula periódica"] = {
1256017,
1257329,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["Fervor temerario"] = {
1256021,
1256540,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["Poder aterrador"] = {
1256027,
1293726,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Visiones acechantes"] = {
1256031,
},
["Medidor de aire - Reducir X"] = {
1256033,
},
["Medidor de aire - Reducir 5"] = {
1256036,
},
["Vacío nulo"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Asesino en alto"] = {
1256049,
},
["Trampa: arenas del tiempo"] = {
1256050,
},
["Agujero de Vacío"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Sigilo falcónido de máximo acercamiento 90"] = {
1256056,
1256057,
1269952,
},
["Cornada desgarradora"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
},
["Conjunto: Atavío vildesdén de comandante sargerei"] = {
1256063,
},
["Conjunto: Atavío lazoluz de comandante sargerei"] = {
1256064,
},
["Conjunto: Atavío infernoforjado de comandante sargerei"] = {
1256065,
},
["Conjunto: Atavío vaciodañado de comandante sargerei"] = {
1256066,
},
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["Final de cuerda de arpón"] = {
1256071,
1256098,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Letrero de las Tierras de las Sombras"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Generar montones de utilería"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["Velo de sombras aniquilador"] = {
1256093,
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["Drenando poder"] = {
1256097,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["Ilusión: Vil destrucción"] = {
1256110,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["Disfrazarse"] = {
1256125,
1266604,
},
["Pensando en comer"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Presencia helada"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["Conjunto: Municiones de cazador Marvilis"] = {
1256149,
},
["Conjunto: Carcajes Brisaveloz"] = {
1256152,
},
["Arsenal: Armas del caballero de forja vil"] = {
1256156,
},
["Conjunto: Mantos de la Fuente de la Noche"] = {
1256159,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Semblante intimidante"] = {
1256169,
},
["Pulso excentrimágico"] = {
1256171,
1266042,
},
["Rabia umbría"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["[DNT] Energize Glorp"] = {
1256176,
},
["[DNT] Gloopness"] = {
1256177,
},
["Inmóvil"] = {
1256188,
1284069,
},
["Terminar buceo"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Contorno del enfocador de línea ley"] = {
1256195,
},
["[DNT] Mark 11.2 Chapter 2 pre rep buff completion"] = {
1256199,
},
["[DNT] Mark 11.2 Chapter 4 pre rep buff completion"] = {
1256200,
},
["[DNT] Fixup - Grant K'aresh Rep"] = {
1256202,
},
["Diver - CANCEL AURAS"] = {
1256203,
},
["Prop Hunt - Get Furniture - Dining Chair"] = {
1256206,
},
["Insalar enfocador de línea ley"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Transportando enfocador de línea ley"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Exit - Confirmation Prompt"] = {
1256221,
},
["Medidor de aire - Aumentar X"] = {
1256226,
},
["Brasa del sol"] = {
1256237,
1256244,
1256271,
1256315,
},
["Agh y Puagh"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT] Harbinger Delay"] = {
1256252,
},
["[DNT] Mark 11.2 Chapter 1 pre rep buff completion"] = {
1256253,
},
["[DNT] Mark 11.2 Chapter 3 pre rep buff completion"] = {
1256254,
},
["Portador de saronita"] = {
1256255,
},
["Barrera de ritual"] = {
1256261,
1289227,
1289228,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["Ruptura profana"] = {
1256267,
1256323,
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["Ponzoña mortal"] = {
1256273,
1297338,
1297422,
1315732,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Regalo robado recuperado"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging03_NonAnimated.m2"] = {
1256285,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging06_NonAnimated.m2"] = {
1256286,
1262493,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_StringlightsHanging03_NonAnimated.m2"] = {
1256287,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Spear01.m2"] = {
1256289,
},
["Recoger hacha rudimentaria purificada"] = {
1256290,
},
["Recoger mesa piedraprofunda venerada"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Aceptar el fin"] = {
1256294,
1256309,
},
["Aceleración de masa"] = {
1256295,
},
["Infusión en exceso"] = {
1256299,
},
["Detonación vil gigante"] = {
1256300,
},
["Meteoro de lluvia del Vacío"] = {
1256303,
1256304,
1256305,
1256306,
1266127,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Nulamarea"] = {
1256317,
1256318,
1256629,
},
["[DNT] Dropping Berries"] = {
1256321,
},
["[DNT] Spawn Stolen Red Present"] = {
1256326,
},
["[DNT] Present - Cannot Spawn More Enemies"] = {
1256328,
},
["Soltar baya"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["Nigromancia"] = {
1256333,
1256385,
},
["Engendrar baya"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["Vacuidad del Vacío"] = {
1256351,
1280086,
},
["Matamundos"] = {
1256353,
1256616,
1256617,
1256618,
1256619,
1266123,
},
["Erupción no-muerta"] = {
1256354,
1256356,
1256357,
1256378,
1256381,
1256382,
1256383,
},
["Golpe implosivo"] = {
1256355,
1280087,
},
["Esencia devoradora"] = {
1256358,
1256359,
1280088,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["Desgarro dentado"] = {
1256366,
},
["Cólera de Luz"] = {
1256367,
1256368,
1256369,
1256370,
1256371,
},
["[DNT] Kill Credit for Flier Riding"] = {
1256373,
},
["[DNT] Kill Credit for Yak Riding"] = {
1256374,
},
["[DNT] Kill Credit for Lost Luckydos"] = {
1256375,
},
["[DNT] Overkafanated Flier - Override"] = {
1256376,
},
["Pixiu auspicioso"] = {
1256380,
},
["Desgarro mortal"] = {
1256388,
1312082,
},
["Haz de cadenas"] = {
1256390,
},
["El huevo eterno"] = {
1256391,
},
["Sellador de fallas"] = {
1256395,
},
["Add NYI 12PH_Opulent_INE01_Partition_Pillar.wmo to storage"] = {
1256398,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L.wmo to storage"] = {
1256399,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_S.wmo to storage"] = {
1256400,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L_Arch.wmo to storage"] = {
1256401,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_L.wmo to storage"] = {
1256402,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_S.wmo to storage"] = {
1256403,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01.m2 to storage"] = {
1256404,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01_NoCloth.m2 to storage"] = {
1256405,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Tall01.m2 to storage"] = {
1256406,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_CrystalBall01.m2 to storage"] = {
1256407,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingBanner03.m2 to storage"] = {
1256408,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 to storage"] = {
1256409,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet03_Small.m2 to storage"] = {
1256410,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2 to storage"] = {
1256421,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2 to storage"] = {
1256422,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2 to storage"] = {
1256423,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01.m2 to storage"] = {
1256425,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus01.m2 to storage"] = {
1256426,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2 to storage"] = {
1256427,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus02.m2 to storage"] = {
1256428,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2 to storage"] = {
1256429,
},
["Recoger banco cubierto elegante"] = {
1256430,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Recoger banco tallado elegante"] = {
1256432,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Recoger gran biblioteca élfica"] = {
1256434,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Recoger réplica de Esperanza del cielo"] = {
1256436,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Recoger cortinas de Lunargenta abiertas"] = {
1256442,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Recoger fuente de Rutavelo"] = {
1256444,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Recoger tapa de sarcófago amani desenterrada"] = {
1256448,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Recoger estante de pared haranir forrado de cuero"] = {
1256450,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Salto espinoso"] = {
1256458,
1256510,
1259110,
1289606,
1289607,
1289608,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Recoger vaina de esporas rutaani"] = {
1256461,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Recoger sarcófago de ritual maldito"] = {
1256463,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Recoger base de sarcófago amani desenterrada"] = {
1256467,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Recoger silla acolchada elegante pequeña"] = {
1256473,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Recoger lápida sin'dorei magistral"] = {
1256475,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Recoger piedra de honor sin'dorei"] = {
1256479,
},
["Recoger piedra de honor de diamante"] = {
1256482,
},
["Recoger escritorio élfico elegante"] = {
1256484,
},
["Recoger biblioteca tallada élfica"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Recoger gran banco élfico"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Recoger silla de Furia del Sol bordada"] = {
1256491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 - DUPLICATE do not use"] = {
1256492,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 - DUPLICATE do not use"] = {
1256493,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2"] = {
1256494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 - DUPLICATE do not use"] = {
1256495,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 - DUPLICATE do not use"] = {
1256496,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 - DUPLICATE do not use"] = {
1256497,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 - DUPLICATE do not use"] = {
1256498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2"] = {
1256499,
},
["Recoger tanque raizatado"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Recoger letrero de Harandar"] = {
1256502,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Comunicación sombría"] = {
1256512,
1256592,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["Laceración consumidora"] = {
1256519,
1256527,
},
["Tanque usado de sumergidor"] = {
1256521,
},
["Maldición de duda"] = {
1256526,
},
["Chillido perturbador"] = {
1256528,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["Despojador renegado"] = {
1256544,
},
["Parte de gigante de carne"] = {
1256545,
1256585,
},
["Saeta bendecida por la Luz"] = {
1256546,
1256559,
},
["Pedazo de carne"] = {
1256553,
1256560,
},
["Colapsar materia"] = {
1256555,
1256580,
},
["Constructor"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Sorber brebaje"] = {
1256575,
},
["Sacrificio prohibido"] = {
1256576,
},
["Recoger cofre thalassiano"] = {
1256587,
},
["Recoger narguile de Astalor"] = {
1256588,
},
["Recoger botella de exhibición de tinto de Quel'Lithien de 590"] = {
1256589,
},
["Recoger dispositivo de dictado académico thalassiano"] = {
1256590,
},
["Recoger vitrina de vinos sin'dorei"] = {
1256591,
},
["Recoger guardarropas de Villadorada"] = {
1256595,
},
["Recoger tienda abierta iskaareña"] = {
1256596,
},
["Recoger yunque de herrero iskaareño"] = {
1256597,
},
["Recoger olla iskaareña"] = {
1256598,
},
["Recoger lámpara de pez colgante iskaareña"] = {
1256599,
},
["Recoger farol colgante iskaareño"] = {
1256600,
},
["Recoger farol de pie iskaareño"] = {
1256601,
},
["Recoger quemador de incienso para meditación colmillarr"] = {
1256602,
},
["Recoger cesta de cangrejero colmillarr"] = {
1256603,
},
["Recoger mesa de trabajo con piel iskaareña"] = {
1256604,
},
["Recoger bolsa postal colmillarr"] = {
1256605,
},
["Recoger tetera con aletas iskaareña"] = {
1256606,
},
["Recoger tabla de charcutería iskaareña"] = {
1256607,
},
["Recoger olla de sopa legendaria del Gran Kinook"] = {
1256608,
},
["Recoger arco de Iskaara"] = {
1256609,
},
["Recoger lanza orca desgarrada"] = {
1256610,
},
["Recoger alfombra de cuero de uñagrieta"] = {
1256611,
},
["Recoger historia desgastada de los jefes de guerra"] = {
1256612,
},
["Recoger tapiz vulpera arenoso"] = {
1256613,
},
["Recoger aplique de mariposa de jardín frondoso"] = {
1256614,
},
["Recoger corona de flores de primavera"] = {
1256615,
},
["Arsenal: Espadas mo'arg"] = {
1256620,
},
["Arsenal: Guadañas óseas"] = {
1256623,
},
["Arsenal: Mazas inmortales"] = {
1256624,
},
["Arsenal: Cuernomazas mo'arg"] = {
1256625,
},
["Arsenal: Gemas de los draenei templeluz"] = {
1256626,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Acometida amenazante"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Contendiente Tuktuk"] = {
1256637,
},
["Contendiente Ziny"] = {
1256639,
},
["Punzada vampírica"] = {
1256640,
1297863,
},
["Contendiente Brakko"] = {
1256642,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["Cazador de fase de cobalto"] = {
1256677,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Tormenta de Aln"] = {
1256681,
1256684,
},
["Devorador de adalides"] = {
1256685,
},
["Roca eterna"] = {
1256686,
},
["Devoración arcana"] = {
1256691,
1256693,
},
["Buscar madera"] = {
1256697,
},
["[DNT] Timerunner's Might"] = {
1256699,
},
["12.0.5 Event - Prop Hunt - Location Bunny - Put a controller here!"] = {
1256700,
},
["[DNT] Legion Remix Dungeon Start"] = {
1256701,
},
["[DNT] Cancel Delivery Aura"] = {
1256715,
},
["[DNT] Void Assaults - System - Major Attack Eligible"] = {
1256718,
1292148,
1298074,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["Comenzar Thrall"] = {
1256723,
1256725,
1256726,
1256735,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["¡Listo para trabajar!"] = {
1256736,
},
["Agonía resonante"] = {
1256737,
},
["Event Time - Calculate in Script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["Embestida asesina"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["Potenciar angustia"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["Vestigio supurante del Dios Jamás Soñado"] = {
1256790,
},
["Template - Trinket - Use"] = {
1256791,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Bendición de Aln'sharan"] = {
1256798,
},
["Regalo de Aln'sharan"] = {
1256801,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["Conjunto: Armadura de batalla de profanador de mundos"] = {
1256805,
},
["Recoger armario de madera bajo"] = {
1256806,
},
["Recoger anafe de carbón"] = {
1256807,
},
["Recoger palangana de madera sólida"] = {
1256808,
},
["Recoger bañera de madera sólida"] = {
1256809,
},
["Conjunto: Armadura de batalla de viltiradores fanáticos"] = {
1256810,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Recoger tienda de exhibición artesanal"] = {
1256818,
},
["Recoger vaso de cristal de Canción Eterna"] = {
1256819,
},
["Recoger tinto de Quel'Lithien de 590"] = {
1256820,
},
["Agregar cuadro \"Lunargenta en verano\""] = {
1256821,
},
["Agregar cuadro \"El último día del semestre\""] = {
1256822,
},
["Agregar cuadro \"Un puente sobre aguas calmas\""] = {
1256823,
},
["Agregar cuadro \"Retrato familiar\""] = {
1256824,
},
["Agregar cuadro sin marco \"Desayuno y un libro\""] = {
1256825,
},
["Agregar cuadro \"Canción Eterna en flor\""] = {
1256826,
},
["Agregar cuadro \"Fuerza de la naturaleza\""] = {
1256827,
},
["Agregar cuadro sin marco \"Protectores del río\""] = {
1256828,
},
["Agregar cuadro sin marco \"Aislamiento\""] = {
1256829,
},
["Agregar cuadro sin marco \"Los protectores caídos\""] = {
1256830,
},
["Agregar cuadro sin marco \"Canción Eterna otoñal\""] = {
1256831,
},
["Agregar cuadro sin marco \"Reclamación\""] = {
1256832,
},
["Agregar cuadro \"Desayuno y un libro\""] = {
1256833,
},
["Agregar cuadro \"Canción Eterna otoñal\""] = {
1256834,
},
["Agregar cuadro \"Aislamiento\""] = {
1256835,
},
["Agregar cuadro \"Reclamación\""] = {
1256836,
},
["Agregar cuadro \"La Luz florece\""] = {
1256837,
},
["Agregar cuadro \"Los protectores caídos\""] = {
1256838,
},
["Agregar cuadro \"Protectores del río\""] = {
1256839,
},
["Teleport - String ID [DNT]"] = {
1256840,
},
["[DNT] Berserker Control Metal"] = {
1256847,
1279132,
},
["[DNT] Domanaar Shackles"] = {
1256848,
},
["Taxinodo: Santuario Matasoles"] = {
1256854,
},
["Empaparse"] = {
1256857,
},
["Enfoque disipador"] = {
1256860,
1269649,
},
["Salto disipador"] = {
1256861,
1256885,
1269650,
},
["Flecha antimagia"] = {
1256862,
1257283,
1269652,
},
["Centinela de relojería"] = {
1256863,
1269654,
},
["Mueble casi encontrado"] = {
1256866,
},
["Tanque apto para profundidades"] = {
1256868,
},
["Tanque de aliento de Nalorakk"] = {
1256869,
},
["Uniones reforzadas"] = {
1256871,
},
["Grasa de las profundidades"] = {
1256872,
},
["Aletas de trinchera de Pahk"] = {
1256873,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Agotamiento atroz"] = {
1256881,
1257015,
1257016,
1261028,
1261030,
},
["Llamarada disipadora"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Niebla disonante"] = {
1256890,
},
["Visión del vidente de Aln"] = {
1256896,
},
["Sellar cajón"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Sobrecarga de nucelochispa"] = {
1256921,
1257053,
1257126,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Cargamento"] = {
1256924,
1256925,
},
["Estallido erizado"] = {
1256933,
1256934,
},
["Flanqueado"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["¡Cumple con la entrega!"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["¡Entrega el cajón!"] = {
1256997,
},
["[DNT] Disable AI Brain"] = {
1256998,
},
["[DNT] Enable AI Brain"] = {
1256999,
},
["Shadow Leap [DNT]"] = {
1257000,
},
["[DNT] Yak Destination Spell Visuals"] = {
1257003,
},
["Artista herido"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Esporas activas"] = {
1257006,
},
["[DNT] Bubble Attack Target Finder (DELETE ME)"] = {
1257008,
},
["Prop Hunt - Get Furniture - Blood Elf Chair"] = {
1257009,
},
["Prop Hunt - Get Furniture - Armillary Chair"] = {
1257012,
},
["Corrompiendo luximadera"] = {
1257054,
},
["Ave carroñera calamitosa"] = {
1257058,
},
["Conducto nucleochispa"] = {
1257063,
1265319,
},
["Brillo del honrado"] = {
1257064,
1257066,
},
["Vástago de fragmento estelar"] = {
1257069,
},
["Recoger estandarte vulpera arenoso"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Recoger martillo rudimentario purificado"] = {
1257073,
},
["Recoger lienzo nuevo"] = {
1257074,
},
["Agregar cuadro sin marco \"La Luz florece\""] = {
1257075,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Recoger cajón de madera sólido abierto"] = {
1257077,
},
["Oleada de nucleochispa"] = {
1257078,
1257079,
1257091,
1262499,
1265332,
1265334,
1284664,
},
["Ave carroñera convaleciente"] = {
1257081,
},
["Escape fundido"] = {
1257084,
1257086,
},
["Miasma consumidora"] = {
1257085,
1257087,
1258202,
1272102,
},
["Oleada necrótica"] = {
1257088,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Miasma persistente"] = {
1257093,
1258192,
1276611,
},
["Muerte confirmada"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Electrocución errática"] = {
1257099,
1257105,
},
["Sentido del circuito"] = {
1257100,
},
["Bola de las sombras tétrica"] = {
1257104,
1260831,
},
["Escaramuza"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["[DNT] Mechagon Jump Pad [normal]"] = {
1257131,
},
["[DNT] Mechagon Jump Pad"] = {
1257132,
},
["[DNT] Jump Pad Fire Visual"] = {
1257133,
},
["[DNT] Jump Pad Object Summon"] = {
1257134,
},
["[DNT] Jump Pad Trigger Aura [normal]"] = {
1257135,
},
["[DNT] Spawn Aura"] = {
1257136,
1316732,
1322501,
},
["Papasapo vil"] = {
1257161,
1257163,
1257164,
},
["Recolección de grisgrís"] = {
1257162,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Agrega una recompensa de almacenamiento de Deposición de armas al almacenamiento"] = {
1257166,
},
["Reliquia hundida"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
1321036,
},
["Manifestación sombría"] = {
1257175,
1257197,
1318256,
1318258,
1318281,
1321031,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Insignia de las Islas Quebradas"] = {
1257179,
},
["Cancelar Quédate aquí y escucha"] = {
1257182,
},
["[DNT] Summon Maw Shade"] = {
1257194,
1318257,
1318259,
1318282,
1321032,
},
["[DNT] Summon Wicker Man"] = {
1257198,
1318236,
1318240,
1318284,
1321034,
},
["[DNT] Step 04 Wave Aura"] = {
1257199,
},
["Recoger criatura"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Impacto astral"] = {
1257216,
1257220,
1257221,
},
["Imán grande"] = {
1257217,
},
["Romper puerta"] = {
1257218,
1257219,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["Olvido del ojo"] = {
1257299,
1257322,
1257327,
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["Mota radiante"] = {
1257320,
1257323,
1257325,
},
["[DNT] Summon Tome"] = {
1257340,
1257353,
1257649,
1258015,
1267133,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Advance Next Step"] = {
1257342,
},
["Granadas mechaoscura"] = {
1257344,
},
["Granada mechaoscura"] = {
1257346,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Restart Scenario"] = {
1257347,
},
["[DNT]Tazavesh Entrance Teleport"] = {
1257351,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - End Scenario"] = {
1257352,
},
["Aluvión erizado"] = {
1257354,
1257355,
},
["Atrio Umbrío"] = {
1257357,
},
["Channel: Cosmic Void Beam to Target Chest [DNT]"] = {
1257358,
},
["[dnt] Ensnared Elves Reverse Cast - Channeled"] = {
1257360,
},
["12.0.7 Event - Prop Hunt - Label Bunny - Seeking"] = {
1257362,
},
["Radiancia deslumbrante"] = {
1257367,
1257618,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Explosión ruinosa"] = {
1257504,
1257510,
},
["Resguardo lúgubre"] = {
1257505,
1270079,
1270085,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["Detonación de nucleochispa"] = {
1257509,
1257512,
1257521,
1257523,
1257524,
1257525,
1257526,
1265873,
1265894,
1265895,
},
["Recoger caballete de artesano sin'dorei"] = {
1257513,
},
["[DNT] Debug - Deactivate Dest Conduit (x1)"] = {
1257515,
},
["[dnt] Boss Pull Ping (2) - 50m (DAS)"] = {
1257519,
},
["[dnt] Boss Die or Reset Ping - 50m (DAS)"] = {
1257522,
},
["Florecimiento forestal"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["¡Acceso denegado!"] = {
1257539,
},
["Portal illidari"] = {
1257547,
},
["Deflagración umbría"] = {
1257548,
},
["Trampa: humo y espejos"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Recuerdo de desafíos de época"] = {
1257555,
1282312,
},
["Égida de sacrificios"] = {
1257556,
1257587,
1257592,
1257873,
1260820,
1260821,
1260824,
},
["Hablar con Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Oprimido por el Vacío"] = {
1257562,
1284950,
},
["Portal: Argus [DNT]"] = {
1257564,
},
["Astucia divina"] = {
1257567,
1257595,
1257601,
1257613,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["Llamarada del Vacío"] = {
1257572,
1257573,
1257578,
1257583,
1257646,
},
["En vuelo"] = {
1257584,
},
["Minería abundante de artesano"] = {
1257589,
},
["Flag Midnight Promotional"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["Enfrentar a la muerte"] = {
1257600,
},
["Colisión crepuscular"] = {
1257609,
1257637,
1260827,
1260829,
},
["Trozo de carne"] = {
1257612,
1257616,
1257720,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["Glóbulos a la deriva"] = {
1257651,
1263157,
1273030,
1281393,
1282537,
1309527,
},
["Salva de friosombra"] = {
1257653,
},
["Escarcha persistente"] = {
1257654,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["Devastación indecorosa"] = {
1257658,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Barniz astral de Conquistador"] = {
1257668,
},
["Laca astral de Conquistador"] = {
1257669,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Aplastatristezas"] = {
1257685,
},
["Recoger cama con colmillos pequeña de Orgrimmar"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Recoger puerta tejida con raíces"] = {
1257691,
},
["Perdido en la Falla"] = {
1257694,
1257695,
1257696,
1258078,
},
["Echoes Rekindled - Complete"] = {
1257702,
},
["Esquirla centelleante"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Burbuja atrayente"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["Monstruo de tentácuacklos"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["Erupción de fragmento"] = {
1257737,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Réplica de El Exodar"] = {
1257742,
1288866,
},
["prueba"] = {
1257743,
},
["Observando primera cura"] = {
1257744,
},
["Nova de nucleochispa"] = {
1257748,
1257751,
1257752,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["Herboristería de artesano"] = {
1257756,
},
["Desuello artesano"] = {
1257758,
},
["Desencantamiento artesano"] = {
1257759,
},
["Sastrería de artesano"] = {
1257760,
},
["Alquimia de artesano"] = {
1257761,
},
["Herrería de artesano"] = {
1257762,
},
["Ingeniería de artesano"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Juego de ingredientes - Tapa"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Peletería artesana"] = {
1257767,
},
["Inscripción de artesano"] = {
1257768,
},
["Joyería artesana"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Descargas de Halazzi"] = {
1257775,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Monstruosidad carnosa"] = {
1257783,
1257784,
},
["[DNT] First Time Neighborhood Entry Credit"] = {
1257785,
},
["[DNT]Suck the Murloc"] = {
1257793,
},
["[DNT]Fly to bubble"] = {
1257795,
1261307,
},
["Desfile de Lunargenta"] = {
1257796,
1259659,
},
["Trampa: esfera del Vacío"] = {
1257798,
},
["Sombreador del Vacío fantasmal"] = {
1257803,
},
["Maleficio de aislamiento"] = {
1257806,
1257807,
1257813,
},
["Saeta pesada"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Atropello ancestral"] = {
1257839,
1257847,
1257853,
1257879,
},
["Antorcha de la memoria"] = {
1257846,
},
["Embate necrótico"] = {
1257855,
1257856,
1283703,
},
["Efigie maldita"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Observando segunda cura"] = {
1257867,
},
["Observando tercera cura"] = {
1257868,
},
["Histeria enloquecedora"] = {
1257869,
},
["Colocando urna"] = {
1257872,
},
["Potenciación de llamas de las sombras"] = {
1257874,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Semillas antiguas"] = {
1257878,
1257905,
1257906,
1276152,
1276516,
1276517,
},
["Máscara destrozada"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Aplastamiento ancestral"] = {
1257895,
1257898,
},
["Engendrar pena"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Estallido de carne"] = {
1257908,
1257912,
},
["[DNT]How many Murloc inside"] = {
1257909,
},
["[DNT] Profession Check"] = {
1257910,
},
["[DNT]1 Murloc in bubble"] = {
1257911,
},
["[DNT]2 Murloc in bubble"] = {
1257918,
},
["Patógeno de transmisión sanguínea"] = {
1257927,
},
["Recoger martillo de herrero del Ventajo"] = {
1257929,
},
["Recoger piqueta de minero del Ventajo"] = {
1257930,
},
["Recoger sierra de mano de ebanista del Ventajo"] = {
1257931,
},
["Recoger cincel de artesano del Ventajo"] = {
1257932,
},
["Recoger pala de peón del Ventajo"] = {
1257933,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["¡Festín!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Tormento del Vacío"] = {
1257940,
},
["Eliminar infección de Natosangre"] = {
1257941,
},
["Toque del archimago"] = {
1257942,
1257947,
1257950,
1258036,
1258134,
},
["Tragar carbón"] = {
1257945,
1257946,
1282650,
1282651,
},
["Gólem vil"] = {
1257949,
},
["Recoger válvula de vapor de verificación triple"] = {
1257951,
},
["Recoger planos de ciencia demencial"] = {
1257952,
},
["Recoger cableado eléctrico de seguridad"] = {
1257953,
},
["Recoger consola de control de Mecalópolis"] = {
1257954,
},
["Recoger palanca pegajosa"] = {
1257955,
},
["Recoger palanca profesional turbo de doble acción"] = {
1257956,
},
["Recoger medidor mecánico"] = {
1257957,
},
["Recoger medidor mecánico dual"] = {
1257958,
},
["Recoger pistones vivaces"] = {
1257959,
},
["Recoger correa serpentina robusta"] = {
1257960,
},
["Recoger farol de brillo azul"] = {
1257961,
},
["Recoger dispositivo mecánico Z-205"] = {
1257962,
},
["Recoger engranaje de máquina bien aceitado"] = {
1257963,
},
["Recoger acoplador eléctrico improvisado"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Recoger estación de carga miniatura"] = {
1257966,
},
["Recoger dispositivo de mantenimiento y almacenamiento galvánico"] = {
1257967,
},
["Recoger silla colgante de flores de primavera"] = {
1257968,
},
["Borrón"] = {
1257982,
1257983,
},
["Energía naciente"] = {
1257984,
},
["Agitapavor"] = {
1257986,
},
["Invocar águila vilrama"] = {
1258005,
},
["Tirar de rienda"] = {
1258006,
1258007,
1258008,
},
["¡Tirar!"] = {
1258010,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Recitando palabras"] = {
1258014,
1258051,
},
["Bendición de loa"] = {
1258017,
},
["Poder floral"] = {
1258018,
},
["[DNT] Accept"] = {
1258022,
},
["Lokura de kafa"] = {
1258023,
},
["Incense Smoke Cloud [DNT]"] = {
1258024,
},
["[DNT]3 Murloc in bubble"] = {
1258025,
},
["[DNT]4 Murloc in bubble"] = {
1258026,
},
["[DNT]5 Murloc in bubble"] = {
1258027,
},
["[DNT]6 Murloc in bubble"] = {
1258028,
},
["[DNT]7 Murloc in bubble"] = {
1258031,
},
["[DNT]8 Murloc in bubble"] = {
1258034,
},
["[DNT]9 Murloc in bubble"] = {
1258035,
},
["[DNT] Boss 4 RP - Breath Channel"] = {
1258040,
},
["Asalto en enjambre"] = {
1258042,
1258052,
},
["[DNT] Boss 4 RP - Missile Area Units"] = {
1258048,
1258056,
},
["Carrying a Fish [DNT]"] = {
1258049,
},
["Portal: Argus to Voidstorm [DNT]"] = {
1258057,
},
["[DNT] Boss 4 RP - Stomp w/FX"] = {
1258061,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["En la Falla"] = {
1258064,
},
["[DNT] Kafanated Wyvern - Summon 01"] = {
1258066,
},
["[DNT] Kafanated Wyvern - Maintain Summons 01"] = {
1258067,
},
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Ungiendo"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Establecer valor necesitado"] = {
1258076,
},
["Profanar cadáveres"] = {
1258077,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["Robar sombra"] = {
1258086,
},
["Reconstitución siniestra"] = {
1258092,
1258093,
1258095,
1258096,
1258097,
1258098,
},
["Trozo de hielo"] = {
1258099,
},
["[dnt] Runic Locks Bind Idago Right Hand"] = {
1258100,
},
["[DNT] Delay While Moving - 2 sec"] = {
1258101,
},
["[DNT] Delay While Moving - 3 sec"] = {
1258102,
},
["[DNT] Delay While Moving - 1.5 sec"] = {
1258103,
},
["[DNT] Delay While Moving - 2.5 sec"] = {
1258104,
},
["[DNT] Create  Square- Area Area-Trigger"] = {
1258105,
},
["[dnt] Runic Locks Bind Idago Left Hand"] = {
1258107,
},
["Elegido de Dundun"] = {
1258112,
},
["[dnt] Generic - ArtDualLoop - Neck Down - Looping (DAS)"] = {
1258115,
},
["[DNT]Knockback"] = {
1258116,
},
["[DNT]Tornado cosmic visual"] = {
1258117,
},
["Cada cual por su cuenta"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
1263365,
},
["Trampa elegida: Vacío"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Trampa elegida: humo"] = {
1258126,
},
["Trampa elegida: arena"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["Viento fusionado"] = {
1258140,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["Reseña de tres estrellas"] = {
1258145,
},
["Reseña de una estrella"] = {
1258146,
},
["Portal aterrador"] = {
1258147,
1258157,
1258167,
},
["Chakram de viento"] = {
1258148,
1258152,
1258160,
},
["Trazar círculo ritual"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Salto con Golpe"] = {
1258168,
},
["Embate de salto"] = {
1258173,
},
["Engendrar arrepentimiento"] = {
1258175,
},
["Decline Offer (DNT)"] = {
1258182,
},
["[DNT] Boss 1 Heavy Cosmetics"] = {
1258183,
},
["Cosmetic - Generic - AttackSpecial"] = {
1258184,
},
["[DNT]Summon LT"] = {
1258185,
1258186,
},
["Engendrar pérdida"] = {
1258194,
},
["Dummy Spell (DNT)"] = {
1258195,
},
["[DNT]Pop!"] = {
1258198,
},
["[DNT] - Add soup item after delay"] = {
1258203,
1258204,
},
["12.0.5 Event - Prop Hunt - Funiture - Anchor"] = {
1258208,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Recoger mesa cuadrada pequeña del Ventajo"] = {
1258212,
},
["Recoge calavera premio de campeón ogro"] = {
1258213,
},
["Fuego del sol"] = {
1258217,
1258218,
1258219,
1258220,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Línea de celda media"] = {
1258224,
1258225,
},
["Vara aojadora vilrama"] = {
1258230,
1258246,
1258247,
},
["No de nuevo"] = {
1258240,
},
["Kill Credit - Remember the Sunwell (NJS)"] = {
1258261,
},
["[DNT] Clean Up Summons"] = {
1258266,
},
["[DNT] Riding Yak - Task Complete"] = {
1258269,
},
["[DNT] Count Loot"] = {
1258271,
},
["Letanía de cólera cegada por la luz"] = {
1258275,
1263721,
1263727,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["¡Hora de planear!"] = {
1258280,
},
["¡Arriba! ¡Arriba!"] = {
1258281,
},
["¡Haz un tonel volado!"] = {
1258282,
},
["Faro de cólera cegada por la luz"] = {
1258283,
1263725,
},
["Recolectando hierbas"] = {
1258284,
1258286,
},
["On Endeavor [DNT]"] = {
1258287,
1291589,
1310347,
},
["[DNT] Clear Trap"] = {
1258321,
},
["[DNT] Boss Emote Clear"] = {
1258322,
},
["Moldeado de metales"] = {
1258334,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Baratijólogo"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Escape de Durnholde"] = {
1258342,
1260571,
},
["Poza de engendración"] = {
1258343,
1258384,
1258393,
1258396,
},
["Recompensa de grisgrís"] = {
1258346,
},
["[DNT] Self Ping"] = {
1258348,
},
["Eliminar utilería"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Eliminar buscadores"] = {
1258353,
},
["[DNT] Puppet Beams"] = {
1258354,
},
["[DNT] Overkafanated Spline 01 - Alliance"] = {
1258355,
},
["[DNT] Overkafanated Spline 02 - Alliance"] = {
1258356,
},
["Hoja de afilar"] = {
1258357,
1258405,
},
["Invocar señuelo de ruiseñor"] = {
1258358,
},
["Comenzar Loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Trampa: ruiseñor"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["Regresa a la fortaleza"] = {
1258383,
},
["Infección abrumadora"] = {
1258385,
},
["Rana frenética"] = {
1258386,
1258389,
},
["Maestría: Maestro armero"] = {
1258398,
},
["Toque del césped"] = {
1258402,
},
["Aspecto del guepardo mejorado"] = {
1258407,
},
["Devolver libros"] = {
1258408,
1258415,
},
["Tajo tóxico"] = {
1258417,
},
["Recoger hacha de maderero del Ventajo"] = {
1258421,
},
["Deflagración radiante - Marcar"] = {
1258422,
},
["Deflagración radiante"] = {
1258423,
1258424,
1258425,
1258427,
},
["Brasa radiante"] = {
1258426,
},
["Filo atormentador"] = {
1258432,
1258433,
},
["Ataque hendidor"] = {
1258435,
},
["Frío envolvente"] = {
1258437,
1283767,
},
["Impacto segador"] = {
1258438,
},
["Tajo escarchado"] = {
1258439,
1258445,
1282170,
},
["Infusión nigromántica"] = {
1258448,
1259791,
},
["Tajo arremetedor"] = {
1258449,
1258450,
1258451,
},
["Vínculo inmortal"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Ataques putrefactos"] = {
1258458,
1258459,
1262929,
1262930,
},
["Salpicadura de añublo"] = {
1258469,
1258470,
1259116,
1259155,
1282147,
},
["Carrera desprolija"] = {
1258473,
},
["Oleada de magma"] = {
1258475,
},
["Teletransporte a Punto del Fundador"] = {
1258476,
},
["Draga de Ciénaga Aterradora"] = {
1258479,
},
["Teletransporte a Costas del Ventajo"] = {
1258484,
},
["Aspecto de la tortuga mejorado"] = {
1258485,
},
["Agarre de Cienagarro"] = {
1258488,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Próximo silbido"] = {
1258493,
1258566,
},
["Absorción debilitante"] = {
1258498,
1260742,
1261329,
},
["Rugido gutural"] = {
1258509,
},
["[DNT]Blind Ping"] = {
1258515,
},
["[DNT]Blind Trigger"] = {
1258516,
},
["[dnt] Lost Revantusk Reverse Cast - Channeled"] = {
1258517,
},
["Explosión devoradora"] = {
1258521,
1320906,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Cancelar primeros auxilios"] = {
1258532,
},
["Infusor de Vacío volátil"] = {
1258535,
},
["Enter Voidspire Raid Story Mode"] = {
1258536,
},
["Invocar vermis"] = {
1258537,
1258538,
1258540,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Joyería preciosa"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Ataque sorpresa"] = {
1258556,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["Celestial Pezuña Trueno"] = {
1258573,
},
["Celestial tormentáureo"] = {
1258574,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Tormenta amenazante"] = {
1258587,
1258589,
1258591,
1258592,
1258593,
1258767,
1258768,
1258769,
1258770,
1258771,
1258892,
1284022,
1284023,
1284024,
1284025,
1284026,
1284027,
1284029,
1284030,
1284098,
1288778,
1289077,
1289204,
1289299,
1289333,
},
["Maleficio necrótico"] = {
1258590,
1258604,
1258845,
},
["Campo de restricción"] = {
1258595,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["¡Matanza!"] = {
1258601,
1258616,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Propagación de la oscuridad"] = {
1258608,
},
["Maldición de friosombra"] = {
1258609,
},
["Conjunto: Equipo de batalla de guardia superior del Triunvirato"] = {
1258612,
},
["Repulsión contundente"] = {
1258613,
1292135,
1320887,
},
["Conjunto: Ropa del conservatorio olvidado"] = {
1258614,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Conjunto: Atavío de buscador de Luz de Eredath"] = {
1258617,
},
["¡Extragruñón!"] = {
1258618,
1282633,
},
["Mención de la Corte de Cosechadores"] = {
1258627,
},
["Mención de los Cazadores salvajes"] = {
1258629,
},
["Veneno voraz"] = {
1258630,
},
["Mención del Ejército Inmortal"] = {
1258631,
},
["Mención de los Ascendidos"] = {
1258633,
},
["Mención de Ve'nari"] = {
1258634,
},
["Mención de los Declarados"] = {
1258635,
},
["Mención de la Corte de la Noche"] = {
1258636,
},
["Mención de la Corte de Brasas"] = {
1258637,
},
["Zarcillos trituradores"] = {
1258639,
1258641,
1258649,
1258663,
1258781,
1258789,
},
["Mención de los Maestros de puntadas"] = {
1258642,
},
["Recoger biombo de privacidad mecánico ineficaz"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Mención de Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Mención de Avanzada de la Muerte"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Recoger cuadro \"Farol de Canción Eterna"] = {
1258651,
},
["Mención del Códice del Archivista"] = {
1258652,
},
["Mención de los Iluminados"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["[DNT]Light Infused"] = {
1258664,
},
["Descomposición mortal"] = {
1258667,
},
["Remolinos turbulentos"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
1258677,
},
["Luz de crescendo cósmico"] = {
1258672,
},
["[DNT] Dundun Explodes Enemy"] = {
1258680,
},
["[DNT] Summon Callum"] = {
1258741,
},
["[DNT] Summon Imperia"] = {
1258742,
},
["[DNT] Ping Callum"] = {
1258743,
},
["[DNT] Cancel Summons Aura"] = {
1258745,
},
["Descomposición espacial"] = {
1258749,
},
["Sanguijuelas explosivas"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Lanzador de calabazas"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Muro de olor"] = {
1258794,
},
["Embate de tres cabezas"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Aprender habilidades de combate"] = {
1258800,
1258801,
},
["Marca de fuego ritual"] = {
1258806,
1258813,
1258823,
1262411,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Impacto descomunal"] = {
1258808,
1258809,
},
["Pingüinos emperador gemelos"] = {
1258810,
1258811,
},
["Torrente de miseria"] = {
1258817,
1258820,
1258826,
},
["Inscripción del Vacío"] = {
1258818,
},
["[DNT] Kill Blingtron Summons"] = {
1258825,
},
["[DNT] Remove Control Metal"] = {
1258828,
1258835,
1258842,
},
["Filos despiadados"] = {
1258831,
1258833,
},
["Erupción rancia"] = {
1258834,
1258839,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["Ira fundida"] = {
1258843,
},
["[DNT] Flag Intro"] = {
1258848,
},
["Té de florespectral con fruta del sol"] = {
1258850,
},
["Asistente de C.A.R.T.A."] = {
1258852,
},
["Torrente punitivo"] = {
1258853,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Aceptación"] = {
1258861,
},
["Recoger ventana tejida con raíces"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["[DNT] Hold Head"] = {
1258879,
},
["Caída del Vacío"] = {
1258880,
1258881,
1258882,
1258883,
1266786,
1269160,
},
["Cepo necrótico"] = {
1258884,
1258888,
},
["Tenacidad de Teldrassil"] = {
1258885,
},
["Sagacidad de Nordrassil"] = {
1258886,
},
["Presteza de Amirdrassil"] = {
1258887,
},
["Fuerza de Shaladrassil"] = {
1258890,
},
["Mareas ecoicas"] = {
1258894,
1271380,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["Colapso tectónico"] = {
1258899,
},
["Reparada"] = {
1258900,
},
["Recoger glorieta grande del Ventajo"] = {
1258902,
},
["Furia de la muerte"] = {
1258903,
},
["Robando poder de la muerte"] = {
1258904,
},
["[DNT] Make Taplist Cast Summon"] = {
1258910,
},
["[DNT] Summon Zapgut Gland @ Eel Dest"] = {
1258933,
},
["[DNT] Ping Taplist"] = {
1258934,
1284055,
1289159,
1316939,
},
["Desgarro fúngico"] = {
1258966,
},
["Agresión enfocada"] = {
1258967,
1258968,
1258972,
1272261,
1290575,
1290576,
},
["Taeshalach"] = {
1258970,
},
["Picofiero"] = {
1258975,
},
["Arsenal: Lanzas de Odyn"] = {
1258983,
},
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["12.0 Devourer - LLS - Q05 Failed Portal [DNT]"] = {
1258994,
},
["Estrujamiento aplastante"] = {
1258995,
1258996,
1258997,
1258998,
1259071,
},
["[DNT] Give Totem"] = {
1259000,
1259237,
},
["Flagelo de raptor"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
1262361,
},
["[DNT] Murloc Wave Heroic"] = {
1259018,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["Invocación de falla"] = {
1259023,
},
["[DNT] Step"] = {
1259024,
1259084,
1259097,
1265499,
1315750,
1315751,
1315752,
1315753,
1315754,
},
["Trampa: muerte de ruiseñor"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Arco infernal"] = {
1259047,
},
["Favorecido por Kulzi"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["[DNT] Change PDEC"] = {
1259070,
1259423,
1259462,
1286081,
1286083,
},
["[DNT] Test Plaguefall"] = {
1259072,
},
["[DNT] Test Necrotic Wake"] = {
1259074,
},
["[DNT] Test Halls of Atonement"] = {
1259075,
},
["[DNT] Test De Other Side"] = {
1259076,
},
["[DNT] Test Sanguine Depths"] = {
1259077,
},
["[DNT] Make Vulnerable"] = {
1259078,
},
["[DNT] Face Player"] = {
1259079,
},
["[DNT] Activate Object"] = {
1259082,
},
["Machaque de lava"] = {
1259086,
},
["¡Zas de Zed!"] = {
1259087,
1259088,
},
["Ríndete ante la oscuridad"] = {
1259090,
1259091,
},
["[DNT]Summon 1"] = {
1259094,
1259098,
},
["[DNT]Summon 3"] = {
1259099,
},
["[DNT]Summon 5"] = {
1259100,
},
["Rito de agonía"] = {
1259102,
},
["Vendas de locura cósmica"] = {
1259103,
1259153,
1263475,
},
["Marcador de celda"] = {
1259105,
1259106,
1259107,
1259117,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["Protección del Vacío"] = {
1259118,
1296408,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Azote astillahuesos"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Explosión de esporas primigenias"] = {
1259128,
1259130,
},
["¡Entrega de regalo!"] = {
1259131,
},
["Recoger lámpara colgante de mecánico de Minahonda"] = {
1259136,
},
["Recoger aplique de callejón de Minahonda"] = {
1259137,
},
["Recoger barril de Lunargenta"] = {
1259138,
},
["Recoger manzano de Elwynn"] = {
1259139,
},
["Sacar de la puerta"] = {
1259140,
},
["El último núcleo"] = {
1259144,
},
["Escupitajo de plaga"] = {
1259145,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["Apuesta de agente de desafíos"] = {
1259156,
},
["Envolviendo un regalo de alegría"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
},
["Recoger manzano de Punto del Fundador"] = {
1259161,
},
["Recoger indicador propulsado por resorte"] = {
1259162,
},
["Recoger fuente ancestral de Zul'Aman"] = {
1259163,
},
["Recoger pozo de agua amani"] = {
1259164,
},
["Recoger lámpara de mesa elegante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Recoger aro trol purificado"] = {
1259167,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack05.m2"] = {
1259168,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle02.m2"] = {
1259169,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle03.m2"] = {
1259170,
},
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["\"Cabezazo\" de ogro"] = {
1259180,
},
["Haranir - Allied Race - No Mount"] = {
1259181,
},
["Crioestallido"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Teletransporte: Ciudad de Lunargenta"] = {
1259190,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Portal: Ciudad de Lunargenta"] = {
1259194,
1259200,
},
["Cama de nido dracónico"] = {
1259195,
},
["Efecto de portal: Ciudad de Lunargenta"] = {
1259201,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Phase Transition P4 Fail State"] = {
1259204,
},
["Crioparche"] = {
1259205,
1264695,
},
["Resurgimiento de zedeznos"] = {
1259206,
},
["Exploración fásica"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Reanimación vil"] = {
1259209,
},
["Invocar orbes sagrados"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["Descarga devoradora"] = {
1259218,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Recuperar cabezas de gnarldin"] = {
1259222,
},
["Guardia glacial"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Guardia concentrada"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
1278754,
},
["Poder arrebatado"] = {
1259230,
},
["Tienda de mercado de Valdrakken"] = {
1259233,
},
["Alfombra circular dracónica"] = {
1259247,
},
["Acceder a la fase B"] = {
1259248,
},
["En fase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["Recoger torre Tesla gnómica"] = {
1259251,
},
["Recoger bolsón con broche de luna"] = {
1259252,
},
["Recoger lámpara de mesa del Incontinental"] = {
1259253,
},
["En fase C"] = {
1259258,
},
["Acceder a la fase C"] = {
1259259,
},
["Heridas infectadas con Vacío"] = {
1259260,
1259402,
},
["En fase D"] = {
1259261,
},
["Acceder a la fase D"] = {
1259262,
},
["Faca de El Frontal de la Muerte"] = {
1259264,
1259504,
},
["Golpes espectrales"] = {
1259270,
1259274,
},
["Arcanocristal levemente estabilizado"] = {
1259273,
1259503,
},
["Tónico sanador de emergencia"] = {
1259276,
1259508,
},
["Espacio desprotegido"] = {
1259278,
},
["Ampolla de golpepresto de El Frontal de la Muerte"] = {
1259280,
1259591,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Terror del alma del mundo"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Recuperación lenta"] = {
1259287,
},
["Inyección cósmica"] = {
1259291,
},
["Mirada final de Vaelgor"] = {
1259293,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Orbes de Midnight"] = {
1259298,
},
["Recoger candelabro de hierro del Ventajo"] = {
1259312,
},
["Cinta del Caminante intersticial"] = {
1259314,
},
["Recoger candelabro de hierro colgante del Ventajo"] = {
1259315,
},
["Recoger enrejado dentado pequeño de Orgrimmar"] = {
1259316,
},
["Tentación del caminafallas"] = {
1259317,
},
["Recoger canoa de Costas del Ventajo"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Recoger urna ancestral purificada"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Zona celestial"] = {
1259328,
1259329,
},
["[Do Not Use][testing]"] = {
1259331,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["Rocamusgo grande"] = {
1259363,
1259366,
1266200,
},
["Trono dorado de Valdrakken"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Cerca de Valdrakken"] = {
1259384,
},
["Poste de cerca de Valdrakken"] = {
1259386,
},
["Telescopio de Thaldraszus"] = {
1259404,
},
["Agregando gajo"] = {
1259415,
},
["Sofocación envolvente"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Literatura del Vuelo Azul"] = {
1259422,
},
["Apariencia escarchada"] = {
1259424,
},
["Pila de bienes robados"] = {
1259427,
},
["Conjunto: Atavío plumaígnea"] = {
1259428,
},
["Literatura del Vuelo Rojo"] = {
1259429,
},
["Conjunto: Alas de duende dardo"] = {
1259430,
},
["Rastro del depredador"] = {
1259431,
},
["Literatura del Vuelo Verde"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Barril con anillos de Valdrakken"] = {
1259441,
},
["Cortando en gajos"] = {
1259446,
},
["No beber té"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Cajón de almacenamiento de Valdrakken"] = {
1259451,
},
["Salud baja de víctima"] = {
1259453,
},
["Pista de hielo"] = {
1259456,
},
["Buscar la oportunidad"] = {
1259457,
},
["Muebles"] = {
1259458,
},
["Cajón de almacenamiento de Valdrakken largo"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Subidón agudizado"] = {
1259465,
},
["Trampa desarmada"] = {
1259467,
},
["Conjunto: Observador celestial"] = {
1259468,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Trampa rearmada"] = {
1259472,
1259706,
},
["Colección: Alas del despertar"] = {
1259474,
},
["Súplica de fragmentos de cielo"] = {
1259475,
1259476,
},
["Acción rápida"] = {
1259480,
},
["Dados de hueso de dragón"] = {
1259481,
},
["Ritos finales"] = {
1259482,
1259483,
1264234,
},
["Colección: Mochila de cascarones de múrlocs bebés"] = {
1259484,
},
["Precisión extrema"] = {
1259485,
1259486,
},
["Parche helado"] = {
1259488,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Acero oscilante"] = {
1259492,
1259493,
},
["Duelista experto"] = {
1259498,
},
["Crescendo de violencia"] = {
1259499,
},
["Carga fracturada"] = {
1259500,
},
["Reproducir EeTR: Cap 1 M02 Lady Liadrin y Lothemar (RRN) OBSOLETO; NO USAR"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Sombra del réquiem empíreo"] = {
1259518,
1264325,
1268775,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["Libro de hechizos"] = {
1259550,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["Prop Hunt - Get Furniture - [BE Glass Lamp]"] = {
1259568,
},
["Prop Hunt - Get Furniture - [BE Cooking Pot]"] = {
1259569,
},
["Prop Hunt - Get Furniture - [Empty Tookbox]"] = {
1259570,
},
["Persecución letal"] = {
1259612,
1259613,
1259614,
},
["Expansión cósmica"] = {
1259616,
1260022,
1260023,
1260075,
},
["Recoger guantes de luchador campeón"] = {
1259617,
},
["Enfermedad cósmica"] = {
1259618,
1260033,
},
["Protección atiborrada"] = {
1259620,
},
["Vara de polimorfia de entrenamiento"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Señor de la Plaga Tyrannus"] = {
1259634,
},
["Reunir refuerzos"] = {
1259635,
},
["Cautivo fugado"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["Tormentas de almas"] = {
1259651,
1259661,
1259663,
1259664,
1259665,
},
["Asado increíblemente real"] = {
1259654,
},
["Filete thalassiano"] = {
1259655,
},
["Celebración de Harandar desbordante"] = {
1259658,
},
["Frenesí floral"] = {
1259660,
},
["Jacuzzi de Manantiales Peñascosos"] = {
1259673,
},
["Banco atornillado oxidado"] = {
1259675,
},
["Cofre de almacenamiento de rueda trituradora"] = {
1259681,
},
["Caballo balancín"] = {
1259687,
},
["Réplica de célula de estasis de la Máquina del Despertar"] = {
1259690,
},
["Ingreso a la realidad"] = {
1259711,
},
["Aplique colgante de Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Balista de bendición solar"] = {
1259720,
},
["Guirnalda de luces goblin elegantes"] = {
1259724,
},
["Pasando el tiempo con Ani"] = {
1259760,
1259763,
},
["Llega a la cascada con Ani"] = {
1259770,
},
["Réplica de taladro de los Páramos Rugientes"] = {
1259778,
},
["Canastas del mercado de las Tierras Forjadoras"] = {
1259784,
},
["Montar caballo balancín"] = {
1259787,
},
["Colapso de escudo"] = {
1259788,
},
["Árbol quemado"] = {
1259793,
},
["Biblioteca de Dornogal"] = {
1259796,
},
["Invocar acechador cautivo"] = {
1259797,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Cofre de almacenamiento de hidromielería"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Act 1 Testing Prep"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Tótem destrozado"] = {
1259810,
},
["Pestilencia practicada"] = {
1259811,
},
["Frenesí tocado por Aln"] = {
1259814,
1259819,
},
["Fragmentos de alma potentes"] = {
1259815,
},
["Mesa de Bosques de Freya"] = {
1259818,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["Semillas de destrucción"] = {
1259838,
},
["Recoger silla con gemas de Lunargenta"] = {
1259841,
},
["Recoger banco de Lunargenta"] = {
1259843,
},
["Recoger poste de cerca de Lunargenta"] = {
1259844,
},
["Recoger dormidor sin'dorei"] = {
1259847,
},
["Recoger entrada principal de Costas del Ventajo"] = {
1259849,
},
["Simulacro de plata"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["Tambores rituales"] = {
1259882,
1259887,
1261451,
1262900,
},
["Jugo de ciruela espinosa"] = {
1259899,
1259901,
1259902,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["Flauta kaldorei"] = {
1259933,
1259934,
},
["Arcanocristal estable"] = {
1259935,
},
["Inicio del modo desafío"] = {
1259952,
},
["Acrobacias arcanas"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Gato de la fortuna"] = {
1259999,
},
["Cerca algari"] = {
1260005,
},
["Conversación de cocina con Ani"] = {
1260006,
},
["Enfoque lúgubre"] = {
1260008,
1260013,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Haces umbríos"] = {
1260015,
1260028,
1260029,
1260030,
1260204,
1266016,
1266017,
1266019,
1266021,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Animar a Ani"] = {
1260017,
},
["Reacción de simulacro"] = {
1260018,
1260019,
},
["Persecución más rápida"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Poste de cerca algari"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Rugido primordial"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["El poliedro pentáureo del profesor"] = {
1260050,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["Recoger aplique dracónico"] = {
1260067,
},
["Recoger horno de Valdrakken"] = {
1260068,
},
["Recoger fuente de escriba dracónico"] = {
1260069,
},
["Recoger grimorio de los cinco Vuelos"] = {
1260070,
},
["Recoger cerca de Lunargenta"] = {
1260071,
},
["Recoger entrada principal de Lunargenta"] = {
1260072,
},
["[Not Show]Water Jet"] = {
1260073,
},
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["Flor escudada por la luz"] = {
1260084,
1260195,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Cataclismo de falla"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Ventana ocre octagonal"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Candelabro de Gundargaz"] = {
1260172,
},
["Potenciamiento inestable"] = {
1260173,
1305774,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Alfombra enmarcada de Dornogal"] = {
1260215,
},
["Recoger cajón de almacenamiento con placas oxidadas abierto"] = {
1260218,
},
["Recoger sobras de comida para llevar de Minahonda"] = {
1260219,
},
["Recoger colmillo de pie del Ventajo"] = {
1260220,
},
["Recoger cama de piedra de Kharanos"] = {
1260221,
},
["Recoger farola de Forjatiniebla"] = {
1260222,
},
["Protección de Jaina"] = {
1260225,
1260233,
1260242,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Versatilidad de belicista"] = {
1260237,
},
["Recuperar abalorio"] = {
1260239,
},
["Recoger guardarropas enano ornamentado"] = {
1260241,
},
["Ídolo fétido de rana flecha"] = {
1260244,
1260522,
1260734,
},
["Recuperación de fuerza"] = {
1260245,
1260302,
},
["Distinción de belicista"] = {
1260249,
},
["Medidor de aire - Reducir"] = {
1260252,
1293688,
},
["Medidor de aire - Aumentar"] = {
1260253,
},
["Polvo a prueba de tontos de Griftah para ornamentar"] = {
1260254,
},
["Registro sangriento de los Descoronados"] = {
1260257,
1260258,
},
["Insignia iridiscente de capitán forestal"] = {
1260265,
},
["Disparo con truco golpeargento"] = {
1260266,
},
["Producción nocturna"] = {
1260271,
},
["Cenizas de inspiración"] = {
1260272,
},
["Recoger goulash qalashi"] = {
1260274,
},
["Recoger incensario humosol"] = {
1260275,
},
["Recoger silla de porche del Ventajo"] = {
1260276,
},
["Recoger colgante trol purificado"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Paciente cero"] = {
1260285,
},
["Vivir la historia como un trol"] = {
1260305,
1261109,
1261150,
1281858,
1281859,
1281860,
},
["Honda"] = {
1260309,
1260487,
1260575,
},
["Enviar manacita"] = {
1260310,
},
["Enviar vantacita"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Demasiado pesado para un puntapié"] = {
1260315,
},
["¡Estirar elástico!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Teletransporte a Tierras Altas de Arathi"] = {
1260320,
},
["Sillón puf de Minahonda"] = {
1260326,
},
["Alfombra con patrón de zhevra"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Bandeja con fruta floral de Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Bandeja con costillas de brúfalo"] = {
1260333,
},
["Plato de fideos con menta y caramelo"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Bandeja de langostas al estilo de Boralus"] = {
1260337,
},
["Recalibrador atómico desactivado"] = {
1260349,
},
["Megabobina de Tesla gnómica"] = {
1260352,
},
["Reptador de arboledas incólume"] = {
1260354,
},
["Eco de Aln'sharan"] = {
1260356,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Recoger silla de piedra de Forjatiniebla"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Recoger brasero de señal de Reposo Alado"] = {
1260363,
},
["Recoger lámpara colgante de Valdrakken"] = {
1260364,
},
["Recoger farola de Valdrakken"] = {
1260365,
},
["Recoger caldero colgante de Valdrakken"] = {
1260366,
},
["Bocanada de aire"] = {
1260398,
},
["Pulmones llenos"] = {
1260411,
},
["Miniatura de sol artificial de Mecalópolis"] = {
1260425,
},
["¡Salir a la superficie!"] = {
1260426,
},
["Tajo dimensional"] = {
1260427,
1260448,
1260482,
1260506,
1260513,
1260838,
1260839,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Exacción divina"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["Alfombra de Dazar'alor roja"] = {
1260458,
},
["Amplivisión"] = {
1260459,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["Tapiz zanchuli"] = {
1260475,
},
["Aceptar el regalo"] = {
1260476,
},
["Retornamático de Umbric"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["Semilla rutaani glauca"] = {
1260483,
},
["Cronobendición"] = {
1260484,
},
["Tambor ritual zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Lámpara de fuego craneal zandalari"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["Máscara pequeña de Bwonsamdi, loa de las tumbas"] = {
1260501,
},
["Poste de cerca de Zuldazar"] = {
1260508,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Cerca de Zuldazar"] = {
1260564,
},
["Golpe de aojo"] = {
1260567,
1260744,
},
["Ciclos energéticos"] = {
1260568,
},
["Viento succionante"] = {
1260569,
1260572,
1260594,
},
["Mesa zandalari dorada"] = {
1260577,
},
["Vigor nigromántico"] = {
1260579,
1260746,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["Barril de Boralus"] = {
1260583,
},
["Cancelar Oleada volátil"] = {
1260587,
},
["Rasguño de gato"] = {
1260589,
},
["Pluma radiante"] = {
1260592,
1260615,
1265806,
},
["Cajón de embalaje Valiente"] = {
1260593,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["Estantería de Boralus"] = {
1260596,
},
["Embate espiritual"] = {
1260597,
},
["¡Entrega nívea!"] = {
1260598,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Andanada piroarcana"] = {
1260616,
},
["Aplazar elevado"] = {
1260619,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Desbloqueando consola..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Aterraescama salpicada de penumbra"] = {
1260627,
1260633,
1263141,
1263332,
},
["Cuchillas anímicas"] = {
1260628,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Prontitud vilrama"] = {
1260631,
},
["Impulso totémico"] = {
1260644,
},
["Aura de repulsión de patada de gnomo"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["Recoger forja de Ventormenta"] = {
1260651,
},
["Recoger archivo conjurado del Tirisgarde"] = {
1260652,
},
["Recoger tienda illidari"] = {
1260653,
},
["Recoger réplica del Martillo de Khaz'goroth"] = {
1260654,
},
["Recoger vela grande de la Legión"] = {
1260655,
},
["Recoger vela pequeña de la Legión"] = {
1260656,
},
["Recoger réplica de La crónica de las eras"] = {
1260657,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["Recoger fuente de alta presión del arcan'dor"] = {
1260659,
},
["Recoger fuente de la Aguja de la noche"] = {
1260660,
},
["Recoger fuente de jardín de magistrix"] = {
1260661,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["Recoger muñeco de entrenamiento de Lunargenta"] = {
1260663,
},
["Recoger amuleto trol purificado"] = {
1260664,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Armando la bola de nieve perfecta"] = {
1260672,
},
["Pirocosmos"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Picadora de Presabrenna"] = {
1260691,
},
["Estufa de Canto Tormenta"] = {
1260692,
},
["Cerca de Suramar"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Poste de cerca de Suramar"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Olla de sopa tauren"] = {
1260698,
},
["Atravesando planos"] = {
1260699,
},
["Celda de contención de Suramar"] = {
1260700,
},
["Espíritu ren'dorei"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Cofre de almacenamiento tauren"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Aguijón vilrama"] = {
1260709,
1261658,
},
["Mesa de Suramar cuadrada con mantel"] = {
1260711,
},
["Cólera del olvido"] = {
1260712,
1260714,
1260716,
1260718,
1281728,
1281734,
1281735,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Mesa de joyero natonocturna"] = {
1260719,
},
["Surcarraíces: Teldrassil"] = {
1260722,
},
["Cajón de almacenamiento de Suramar"] = {
1260730,
},
["Cómoda de Suramar"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["Recoger cubo horádrico de Santuario"] = {
1260747,
},
["Dardo fétido"] = {
1260748,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Malos sueños"] = {
1260751,
},
["Niño haranir"] = {
1260756,
},
["Ventana opaca de Suramar"] = {
1260757,
},
["Haranir Child - Cancel Aura"] = {
1260759,
},
["Arco de Competidor thalassiano"] = {
1260760,
},
["Cerca de cuero tauren"] = {
1260762,
},
["Edicto del guardián"] = {
1260763,
1260826,
1260832,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Poste de cerca tauren"] = {
1260765,
},
["Dibujando runas"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Tienda abierta shal'dorei"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Alfombra circular shal'dorei"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Corte dentado de acechador"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["Baratija de auxiliar"] = {
1260784,
1260809,
1260815,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Surcarraíces: Amirdrassil"] = {
1260806,
},
["Ojos de centinela"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["Fin de la Luz"] = {
1260816,
1284699,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Trampa: esfera del Vacío [original]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["Lluvia abisal"] = {
1260837,
1260843,
1260847,
1260849,
1260865,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["Marca de dragador miserable"] = {
1260864,
},
["Acribillador invernal eXtremo"] = {
1260869,
1262048,
},
["Oleada de humedales"] = {
1260870,
},
["¡Diversión invernal!"] = {
1260871,
1260882,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Catalizador primordial"] = {
1260874,
1260880,
},
["Recoger farola de humo"] = {
1260891,
},
["Recoger cajón rayado gilneano"] = {
1260897,
},
["Recoger mesa gilneana pequeña"] = {
1260901,
},
["Recoger réplica del Tomo de implementos infestados"] = {
1260903,
},
["Recoger rodillo de joyero tauren"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Recoger candelabro de guerra zandalari"] = {
1260915,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Recoger tapiz pentagonal de Valdrakken"] = {
1260926,
},
["Recoger estante de herramientas de fabricante amani"] = {
1260927,
},
["Recoger caldero de caldo de corazón hash'ey"] = {
1260928,
},
["Recoger asador de tiralanzas amani"] = {
1260929,
},
["Recoger caldero amani vacío"] = {
1260930,
},
["Recoger ídolo tallado de Nalorakk, loa de la guerra"] = {
1260931,
},
["Recoger estandarte de la tribu amani"] = {
1260932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense01.m2"] = {
1260933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent01.m2"] = {
1260934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning02.m2"] = {
1260935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent02.m2"] = {
1260936,
},
["Nivel ??"] = {
1260977,
},
["Recoger ídolo tallado de Jan'alai, loa del fuego"] = {
1260978,
},
["Recoger caldero amani hirviendo"] = {
1260979,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["Barril de vino"] = {
1260985,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["Forja de Muro de Escarcha"] = {
1260987,
},
["Expositor de armas Roca Negra"] = {
1260988,
},
["[DNT] Infused"] = {
1260989,
},
["Brasero de señal ancestral"] = {
1260990,
},
["Guirnalda de luces draenetista"] = {
1261008,
},
["Potenciación de kaiju"] = {
1261009,
},
["Potenciación de Salhadaar"] = {
1261010,
},
["Abanico de espinas"] = {
1261011,
1261013,
1261015,
},
["Sin transición de fase"] = {
1261012,
1295074,
},
["Surcarraíces: Shaladrassil"] = {
1261018,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Surcarraíces: Nordrassil"] = {
1261022,
},
["Bash Tree (DNT)"] = {
1261024,
},
["Telescopio de astrónomo draenei"] = {
1261025,
},
["Mesa de arquitecto de Muro de Escarcha"] = {
1261027,
},
["Brasero elevado de Muro de Escarcha"] = {
1261032,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["Cúmulo de poder"] = {
1261036,
1261038,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Curiosidad extraviada"] = {
1261039,
},
["Cazador haranir"] = {
1261041,
},
["Haranir Hunter - Cancel Aura"] = {
1261042,
},
["Adoración incondicional"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["Cajón de embalaje de madera"] = {
1261045,
},
["Entrada en calor"] = {
1261048,
},
["Impulso poderoso"] = {
1261050,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Combo aplastante"] = {
1261056,
1261189,
},
["Debilítalos"] = {
1261061,
1261220,
},
["Barril con anillos orco"] = {
1261066,
},
["Fuente draénica"] = {
1261071,
},
["Mini loa"] = {
1261072,
1276972,
},
["Códice alquímico de los Descoronados"] = {
1261073,
1261074,
},
["Aplique draenetista"] = {
1261075,
},
["Manual de artimañas de los Descoronados"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Astillas infundidas"] = {
1261080,
},
["Litera Roca Negra"] = {
1261081,
},
["Enfoque pulido"] = {
1261082,
},
["Recoger estandarte de bronce del exiliado"] = {
1261084,
},
["Recoger yunque de herrero draenei"] = {
1261085,
},
["Recoger holoestrado draenei"] = {
1261086,
},
["Recoger holocamino draenei"] = {
1261087,
},
["Recoger forja de cristal draenei"] = {
1261088,
},
["Recoger yunque rúnico de Dalaran"] = {
1261089,
},
["Recoger poción negra con tapón"] = {
1261090,
},
["Recoger horqueta gilneana"] = {
1261091,
},
["Recoger retorta de alquimista pandaren"] = {
1261092,
},
["Recoger caldera de sangre vil orca"] = {
1261093,
},
["Recoger estanque de adivinación estrellado"] = {
1261094,
},
["Anciano haranir"] = {
1261095,
},
["Recoger lámpara de botella de Boralus"] = {
1261096,
},
["Recoger cargamento de botellas zandalari"] = {
1261097,
},
["Recoger estanque de meditación de aspirante"] = {
1261098,
},
["Recoger cáliz venthyriano con joyas"] = {
1261099,
},
["Recoger bellota de ánima asegurada con velo"] = {
1261100,
},
["Recoger velas de sebo pecaminoso"] = {
1261101,
},
["Recoger botella de elíxir de dragón"] = {
1261102,
},
["Recoger tapiz de los cinco Vuelos"] = {
1261103,
},
["Familiar armonizado"] = {
1261106,
},
["Luz interior"] = {
1261111,
1261113,
1261159,
1261160,
},
["Haranir Elder - Cancel Aura"] = {
1261121,
},
["Catre orco"] = {
1261122,
},
["Avaro anímico"] = {
1261147,
1261181,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["Rayatormenta aumentada"] = {
1261155,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Gran teletransportación"] = {
1261162,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Patas pegajosas"] = {
1261183,
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Bocarda"] = {
1261193,
1261215,
},
["Recoger consola estelar de los Aldor"] = {
1261194,
},
["Recoger marca del ojo de los magos"] = {
1261195,
},
["Recoger lata de fuego crepuscular"] = {
1261196,
},
["Recoger lámpara de mesa pandaren"] = {
1261197,
},
["Recoger blandón mogu intenso"] = {
1261198,
},
["Recoger botella de ánima venthyriana"] = {
1261199,
},
["Recoger pozo tapado del Ventajo"] = {
1261200,
},
["Recoger mesa de trabajo de boticario"] = {
1261201,
},
["Recoger portal postal de Estampisilbato"] = {
1261204,
},
["Recoger retorta de alquimista nerubiano"] = {
1261205,
},
["Orbes de Midnight - En carrera"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["Proyectiles de fuego salvaje"] = {
1261229,
},
["Alfombra circular argusiana"] = {
1261231,
},
["Cama de Karabor"] = {
1261232,
},
["Retorta de alquimista pandaren"] = {
1261233,
},
["Chimenea pandaren"] = {
1261234,
},
["Brasero de señal pandaren"] = {
1261235,
},
["Olla de El Alcor"] = {
1261236,
},
["Faroles de papel colgantes"] = {
1261237,
},
["Mesa de madera pandaren"] = {
1261238,
},
["Mesa pandaren cuadrada"] = {
1261239,
},
["Banco de viajero de la suerte"] = {
1261240,
},
["Biblioteca de eremita"] = {
1261241,
},
["Fuente de dragón del Templo de Jade"] = {
1261242,
},
["Pared de piedra pandaren"] = {
1261243,
},
["Poste de piedra pandaren"] = {
1261244,
},
["Tienda de Cumbre Serenidad"] = {
1261245,
},
["Cama de pandaren sabio"] = {
1261248,
},
["Alfombra de meandro pandaren"] = {
1261250,
},
["Progreso de portal"] = {
1261252,
},
["Caldero gilneano"] = {
1261255,
},
["Horqueta gilneana"] = {
1261256,
},
["Solucionador de problemas gilneano"] = {
1261258,
},
["Mesa de madera gilneana"] = {
1261259,
},
["Liturgia oscura"] = {
1261260,
},
["Bombear fuelles"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Mecedora gilneana"] = {
1261278,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Estante de pared gilneano"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["Dracohalcón ígneo"] = {
1261291,
},
["Dracohalcón peridoto"] = {
1261293,
},
["Dracohalcón umbrío"] = {
1261296,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Dracohalcón carmesí"] = {
1261298,
},
["Dracohalcón cobalto"] = {
1261302,
},
["Candelero de humo"] = {
1261305,
},
["Esporas paralizantes"] = {
1261306,
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Gargelus"] = {
1261312,
},
["Garfafilada amani"] = {
1261316,
},
["Tienda de expedición de Mechasur"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Otorgar Mandato de muerte sagrada"] = {
1261321,
},
["Halcón zancudo de Lunargenta carmesí"] = {
1261322,
},
["Halcón zancudo cerúleo"] = {
1261323,
},
["Yunque rúnico de Dalaran"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Holoestrado draenei"] = {
1261331,
},
["Torturador brutocaso"] = {
1261332,
},
["Defensor de Tormentarion contenido"] = {
1261334,
},
["Arrogancia de buscapresa"] = {
1261336,
},
["Cólera de buscapresa"] = {
1261337,
},
["Pesadilla de buscapresa"] = {
1261338,
},
["Portal cósmico"] = {
1261339,
},
["Holocamino draenei"] = {
1261340,
},
["Zambullida eólica"] = {
1261345,
1261346,
},
["Estandarte de bronce del exiliado"] = {
1261347,
},
["Perforador amani bendito"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Pango secacorteza"] = {
1261351,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Oso bendecido por los amani"] = {
1261357,
},
["Forja de cristal draenei"] = {
1261359,
},
["Oso de guerra ancestral"] = {
1261360,
},
["Mamá osa de guerra secacorteza"] = {
1261362,
},
["Levantamiento nigromántico"] = {
1261363,
1261366,
1261367,
1261370,
1261371,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Oso aojador amani"] = {
1261369,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Yunque de herrero draenei"] = {
1261383,
},
["Destrero escarlata del sacrificio"] = {
1261391,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Fuerza macabra"] = {
1261407,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Náuseas de teletransporte"] = {
1261411,
},
["Armadura de almas"] = {
1261414,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Salva de floraluz"] = {
1261419,
1262705,
1262709,
1262715,
1262716,
1262718,
},
["Trophy (DNT)"] = {
1261421,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["Buen guiso"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Esencia refinada"] = {
1261452,
},
["Recogiendo uvas"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261471,
1261472,
},
["Reino de los caídos"] = {
1261460,
},
["Área"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Recoger ícono de cristal de naaru"] = {
1261465,
},
["Recoger relato del penúltimo Rey Exánime"] = {
1261467,
},
["Recoger brasero de Elune grande"] = {
1261468,
},
["Recoger corazón oscuro drenado de Galakrond"] = {
1261469,
},
["Recoger pergamino de la caída de K'aresh"] = {
1261470,
},
["Recoger tomo del sobreviviente"] = {
1261473,
},
["Recoger par de adoquines de losa"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Recoger enfoque de energía de Lunargenta"] = {
1261488,
},
["Puntas de tela de Competidor thalassiano"] = {
1261490,
},
["Deslizadores de cuero de Competidor thalassiano"] = {
1261491,
},
["Calzado eslabonado de malla de Competidor thalassiano"] = {
1261492,
},
["Inmersores de placas de Competidor thalassiano"] = {
1261493,
},
["Poción negra con tapón"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Aplique de Forjatiniebla"] = {
1261497,
},
["Emblema de acero de Forjaz"] = {
1261499,
},
["Fogata de valle de Tirisfal"] = {
1261501,
},
["Cama de vapor gnómica"] = {
1261504,
},
["Recoger adoquín de losa"] = {
1261506,
},
["Recoger ventana de madera reforzada con hierro"] = {
1261507,
},
["Recoger camino de adoquines de losa"] = {
1261508,
},
["Sierra de mesa de los Hierro Negro"] = {
1261509,
},
["Recoger trío de adoquines de losa"] = {
1261510,
},
["Recoger piedra de sendero de Suramar"] = {
1261511,
},
["Phased (DNT)"] = {
1261512,
},
["Recoger antorcha de guerra zandalari"] = {
1261513,
},
["Recoger rincón de alimentos del Recinto del Disparo Certero"] = {
1261514,
},
["Recoger réplica de Saga de los Valarjar"] = {
1261515,
},
["Recoger marco de narrador tauren"] = {
1261516,
},
["Agregar cuadro \"Retrato de la artista como una joven goblin\""] = {
1261517,
},
["Recoger brasero de guerra zandalari"] = {
1261518,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Justicia amani"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Recoger marco de curtidor de Altamontaña"] = {
1261523,
},
["Recoger estandarte Cuerno del Cielo"] = {
1261524,
},
["Enjuiciador de la Luz"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Recoger tapiz \"Unidad de las espinas\""] = {
1261527,
},
["Recoger lámpara de lava de la Vorágine"] = {
1261528,
},
["Recoger botella de vidrio de piroleña"] = {
1261529,
},
["Artillería viviente"] = {
1261530,
1261532,
1261535,
1261536,
},
["Recoger expositor de pesca de Bahía de Baradin"] = {
1261533,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Recoger lámpara de humo"] = {
1261537,
},
["Recoger lámpara de humo de pie"] = {
1261538,
},
["Recoger barril gilneano con tapa"] = {
1261539,
},
["Rompemenas"] = {
1261540,
1261546,
1261680,
1261966,
1275695,
1277170,
1278276,
},
["Recoger aplique sin'dorei ornamentado"] = {
1261542,
},
["Recoger forja de fabricante sin'dorei"] = {
1261544,
},
["Recoger fuente de torre de Lunargenta"] = {
1261545,
},
["Recoger candelabro de Lunargenta enjoyado"] = {
1261547,
},
["Recoger silla Furia del Sol dorada"] = {
1261548,
},
["Tapa de ataúd de Rémol"] = {
1261549,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack02.m2"] = {
1261550,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent03.m2"] = {
1261551,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack01.m2"] = {
1261552,
},
["Muerte sagrada"] = {
1261555,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Luz de Moira"] = {
1261563,
},
["Eclipses ascendientes"] = {
1261564,
1261565,
1261566,
},
["Ataúd de Rémol"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Águila plumavil embrujada"] = {
1261576,
},
["Convo Start (DNT)"] = {
1261578,
},
["Trizagarras devorador"] = {
1261579,
},
["Trizagarras insaciable"] = {
1261583,
},
["Trizagarras merodeador"] = {
1261584,
},
["Trizagarras frenético"] = {
1261585,
},
["Biblioteca de Kharanos"] = {
1261587,
},
["Aliento de fin veloz"] = {
1261589,
},
["Lagarto mordedor sañoso"] = {
1261629,
1261648,
},
["Mesa de madera de Forjaz"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Sombra cercenada"] = {
1261655,
},
["Candelabro de Forjaz"] = {
1261659,
},
["Cola para sitio de ritual: Reposo del Portavoz"] = {
1261662,
},
["Invocar serpiente alada"] = {
1261666,
},
["Farola de Roca Negra"] = {
1261667,
},
["Salvajezno de bronce"] = {
1261668,
},
["Salir de sitio de ritual"] = {
1261669,
1265465,
1272259,
1290794,
},
["Aquilón de bronce"] = {
1261671,
},
["Alfombra de piel de oso de Loch Modan"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["Pequeño Carbonito"] = {
1261676,
},
["Mosca cadavérica de bronce"] = {
1261677,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Alatumba de bronce"] = {
1261681,
},
["Tithe"] = {
1261682,
1333146,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
1270148,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Pequeña Cenicita"] = {
1261687,
},
["Alfombra del Alto de los Ancestros"] = {
1261688,
},
["Fango rebosante"] = {
1261690,
1261705,
1261706,
1261708,
},
["Desenrollando"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Estandarte del Distrito de los Enanos"] = {
1261695,
},
["Colisión espantosa"] = {
1261704,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["Reconocimiento de la Corte de Lunargenta"] = {
1261718,
},
["Agregar al yunque"] = {
1261721,
1266380,
1266399,
1266412,
},
["Ping Leona - Ravenor defeated"] = {
1261722,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["Conjunto: Conquistador sofocante"] = {
1261729,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["Hueso"] = {
1261760,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Recoger publicidad \"Esa cosa que siempre necesitaste\""] = {
1261767,
},
["Recoger piedras de sendero de Suramar"] = {
1261768,
},
["Bombardeo burbujeante"] = {
1261771,
},
["Fango de saronita"] = {
1261777,
1261799,
},
["Teletransporte nigromántico"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["Punta del filo de porcelana"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["Comenzar Zul'Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Ventaja en la altura"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["Escalofrío absorbente"] = {
1261806,
1261808,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Pistola fantasma"] = {
1261815,
1263765,
1263846,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["Nulinúcleo deshilvanado"] = {
1261831,
},
["Nulinúcleo corrupto"] = {
1261832,
},
["Serrado"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Nulinúcleo fanático"] = {
1261837,
},
["Nulinúcleo hambriento"] = {
1261838,
},
["Flor de la falla"] = {
1261839,
},
["Comenzar Harandar"] = {
1261841,
},
["Comenzar Tormenta del Vacío"] = {
1261842,
},
["Criopisotón"] = {
1261847,
},
["Recoger molino gilneano pequeño"] = {
1261850,
},
["Recoger chaise-longue acolchada elegante"] = {
1261851,
},
["Recoger barril élfico elegante abierto"] = {
1261852,
},
["Recoger mesa curvada elegante"] = {
1261853,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Recoger tótem ahuyentador de la tribu Avalancha"] = {
1261857,
},
["Recoger poción verde gilneana"] = {
1261858,
},
["Recoger buzón gilneano"] = {
1261859,
},
["Recoger mapa gilneano"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Ojo de halcón de errante"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
1262341,
1262344,
},
["Tres en fila"] = {
1261869,
},
["Retorta de alquimista nerubiano"] = {
1261878,
},
["Activar defensa"] = {
1261879,
1261880,
1261881,
},
["Botella de elíxir de dragón"] = {
1261882,
},
["Estabilización de singularidad"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Jarrón de Valdrakken glauco"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["Caldero colgante de Valdrakken"] = {
1261892,
},
["Ojo de lince de contrabandista"] = {
1261893,
1262294,
1262295,
1262297,
1262298,
1262299,
1262300,
},
["Prestodisparos envenenados"] = {
1261895,
1262056,
1262057,
1262108,
1262109,
1262110,
1262111,
},
["Brasero de señal de Reposo Alado"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Armas embrujadas"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Ayuda de artefacto"] = {
1261900,
},
["Cúmulos de Tormenta del Vacío"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Filovacío devorador"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["Niebla electrificada"] = {
1261909,
},
["Empezar a mezclar ingredientes"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Bombabalas pesadas"] = {
1261913,
1262120,
1262121,
1262123,
1262140,
1262141,
1262142,
1262146,
1262147,
},
["Criofragmentos"] = {
1261915,
1261916,
1261921,
},
["Grimorio de los cinco Vuelos"] = {
1261919,
},
["Entrando en el Espacio Desatado"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Fuente de escriba dracónico"] = {
1261933,
},
["Huevo de kaiju"] = {
1261935,
},
["Tapiz de los cinco Vuelos"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["Desviando energía"] = {
1261944,
},
["B0P, curador de bums"] = {
1261945,
1261968,
1262512,
},
["Descarga convocante"] = {
1261948,
1262702,
},
["Recoger cometa de flecha Cuerno del Cielo"] = {
1261949,
},
["Recoger cometa de flecha colgante"] = {
1261950,
},
["Recoger cometa de águila Cuerno del Cielo"] = {
1261951,
},
["Recoger estandarte Tótem de Sangre"] = {
1261952,
},
["Recoger alfombra del Campamento Narache"] = {
1261953,
},
["Bellota de ánima asegurada con velo"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["Falla avasallante"] = {
1261970,
1261973,
1261986,
1261987,
},
["M0LL1, anomalía atómica"] = {
1261971,
},
["Velas de sebo pecaminoso"] = {
1261972,
},
["Caído por un pez"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Piedra de hogar de invocaluz"] = {
1261979,
},
["Cáliz venthyriano con joyas"] = {
1261980,
},
["Estanque de meditación de aspirante"] = {
1261982,
},
["Sombra de Nathreza"] = {
1261984,
1261990,
1261992,
1262710,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Lanzar pétalo de sangre"] = {
1261991,
},
["Botella de ánima venthyriana"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["Lámpara de botella de Boralus"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["Caldero de sangre vil orco"] = {
1262011,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Combustible para el fuego"] = {
1262017,
1262035,
1262040,
},
["Cell Chosen 001"] = {
1262018,
},
["Golpes colosales"] = {
1262020,
1262053,
1262059,
1262195,
1262197,
1262199,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Sobrecarga glacial"] = {
1262022,
1262029,
1262043,
1262098,
1275679,
1275687,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Furia de Nathreza"] = {
1262028,
1278047,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["Don de lo salvaje"] = {
1262034,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["¡Entrega acribilladora!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Eclipsado"] = {
1262055,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["Remanente oscurecido"] = {
1262060,
1262097,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Channel: Arcane Lightning to Target [DNT]"] = {
1262065,
},
["Ketan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Colapso de flujo"] = {
1262074,
1262084,
1262088,
1262089,
1264026,
1264029,
1264037,
1264040,
1264048,
1264134,
},
["Imprecación coalescente"] = {
1262075,
1262351,
},
["Granada de mano de inmovilización sagrada"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["Impacto sagrado"] = {
1262083,
1289366,
},
["Invocar alma desesperada"] = {
1262094,
},
["Crecimiento maldito"] = {
1262096,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Recolección de trampa de caza de utilería: humo y espejos"] = {
1262102,
},
["Recolección de trampa de caza de utilería: esfera del Vacío"] = {
1262103,
},
["Agregar pétalos de sangre a la mezcla"] = {
1262104,
},
["Recolección de trampa de caza de utilería: distorsión de arena"] = {
1262106,
},
["Recolección de trampa de caza de utilería: ruiseñor"] = {
1262107,
},
["Edicto perdido en el tiempo"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Bombas del Vacío"] = {
1262115,
1262116,
1262118,
},
["Mezclando ingredientes"] = {
1262117,
1262219,
1262225,
},
["Llenar bolsa con arena"] = {
1262119,
},
["Recoger prensa de kafa de Dalaran"] = {
1262122,
},
["Lanzar hígado"] = {
1262127,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01_Off.m2"] = {
1262131,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_Off.m2"] = {
1262132,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_ChaiseLounge01.m2"] = {
1262133,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Recoger mosaico crepuscular escamado"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Constelación oscura"] = {
1262148,
1266344,
1266353,
1266388,
1266584,
1266586,
1266587,
1271586,
1271777,
1271789,
1271790,
1271794,
1271795,
1276040,
1276041,
1289691,
1289692,
1289693,
1289694,
1289697,
1289698,
1289699,
},
["Cargamento de botellas zandalari"] = {
1262151,
},
["Estanque de adivinación estrellado"] = {
1262152,
},
["Fuente de alta presión del arcan'dor"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Combustible a las llamas"] = {
1262159,
},
["Despertar a los caídos"] = {
1262162,
1262165,
1262171,
1262177,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["Canalizando energías del Vacío"] = {
1262235,
},
["Fuente de la Aguja de la noche"] = {
1262238,
},
["Peso ligero"] = {
1262242,
1262260,
1262634,
},
["Rendirse a la cacería"] = {
1262251,
1262342,
1266149,
1266158,
},
["Trampa elegida"] = {
1262254,
},
["Esencia del Vacío persistente"] = {
1262255,
1262258,
},
["Engendrar sangrador pululante"] = {
1262264,
1268729,
1270420,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Marco de curtidor de Altamontaña"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Aguja del Vacío rebosante"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["Rebosante"] = {
1262281,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Magnitud máxima"] = {
1262301,
},
["Blandón mogu intenso"] = {
1262302,
},
["Misil de ola de falla"] = {
1262304,
1266430,
},
["Lámpara de mesa pandaren"] = {
1262306,
},
["Lámpara de humo de pie"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Lata de fuego crepuscular"] = {
1262318,
},
["Furia de raptor"] = {
1262323,
},
["Vaciar la bodega"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Botella de vidrio de piroleña"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Destello de jade"] = {
1262334,
},
["Molino gilneano pequeño"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Lámpara de humo"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["Tapiz \"Unidad de las espinas\""] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Arrancar repollo"] = {
1262403,
},
["Infección bizarra"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Dilucidando sueño"] = {
1262406,
},
["Calibración letal"] = {
1262408,
1262409,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Chispa de resplandor"] = {
1262418,
1270579,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Recogiendo coco"] = {
1262423,
},
["Cell Chosen By Function"] = {
1262426,
},
["Recogiendo bananas"] = {
1262430,
},
["Desdén de Astalor"] = {
1262431,
},
["Hurgando entre bananas"] = {
1262432,
1262433,
1262434,
},
["Alquitrán de fuego salvaje"] = {
1262435,
},
["Recogiendo manzana de pino"] = {
1262440,
},
["Unión"] = {
1262442,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Arrancar lechuga gigante"] = {
1262444,
},
["Collect [DNT] [AUTOGEN] ZANGARLAMPPOST01.M2"] = {
1262445,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOM05.M2"] = {
1262446,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMSHELF01.M2"] = {
1262447,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMTREE06.M2"] = {
1262448,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER02.M2"] = {
1262449,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER03.M2"] = {
1262450,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEBLUE03.M2"] = {
1262451,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEGREEN03.M2"] = {
1262452,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEPURPLE03.M2"] = {
1262453,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED01.M2"] = {
1262454,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED02.M2"] = {
1262455,
},
["[DNT] Create Lettuce"] = {
1262456,
},
["Collect [DNT] [AUTOGEN] EBONBLADE_BANNER01.M2"] = {
1262457,
},
["Collect [DNT] [AUTOGEN] G_SporeMushroom.m2"] = {
1262458,
},
["Collect [DNT] [AUTOGEN] SPORELIGHT01.M2"] = {
1262459,
},
["Collect [DNT] [AUTOGEN] SPORELIGHTYELLOW01.M2"] = {
1262460,
},
["[DNT] Truffle Mound"] = {
1262461,
},
["Almacenar carro de madera pandaren"] = {
1262462,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["Recoger saco abierto de kafa rostizado"] = {
1262468,
},
["[DNT] Ping Arfus"] = {
1262473,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ControlConsole01.m2"] = {
1262477,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart05.m2"] = {
1262478,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart07.m2"] = {
1262479,
},
["Collect [DNT] [AUTOGEN] 8DU_MECHAGON_LANTERN.m2"] = {
1262480,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_LargeMachine01_BLANK.m2"] = {
1262481,
},
["Recoger Ecohorno de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Cadenas de subyugación"] = {
1262509,
1262537,
1262541,
1262704,
1277343,
1277345,
},
["Explosión horripilante"] = {
1262525,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["Llevando espora explosiva"] = {
1262560,
},
["Fuerza de conexión"] = {
1262562,
},
["Don de la hoja"] = {
1262565,
},
["Arco de tormenta"] = {
1262569,
1262580,
1262586,
1262600,
1262614,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["Conjunto: Atuendo de medianoche de hechicero"] = {
1262572,
},
["Bendición cinérea"] = {
1262573,
1267140,
},
["Conjunto: Atuendo azur de hechicero"] = {
1262576,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Marca de señor de la Plaga"] = {
1262582,
1262596,
},
["Cell Chosen 002"] = {
1262583,
},
["Conjunto: Atuendo sepia de hechicero"] = {
1262584,
},
["Conjunto: Atuendo gramíneo de hechicero"] = {
1262585,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Sparring Aura: 1H>Wound/1H>Dodge (Faster)"] = {
1262590,
},
["Conjunto: Atuendo nuboso de hechicero"] = {
1262591,
},
["Conjunto: Atuendo profundo de hechicero"] = {
1262592,
},
["Invocar celda"] = {
1262597,
1270284,
},
["Cavatumbas"] = {
1262598,
1263400,
1265861,
1265862,
1265863,
1265935,
1276644,
1276645,
1276646,
1276647,
1279356,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Armas de la muralla"] = {
1262610,
},
["Shado en el campo de batalla"] = {
1262612,
},
["Conjunto: Atuendo camuflado de hechicero"] = {
1262613,
},
["Conjunto: Atuendo terracota de hechicero"] = {
1262615,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["Nulirrayo"] = {
1262623,
1262651,
1262656,
1262676,
1262688,
1262999,
1263057,
1283856,
},
["Infusión ósea"] = {
1262625,
1276648,
},
["Poposapo"] = {
1262626,
},
["Salpicadura de saco de huevo"] = {
1262627,
},
["Espíritu del despertar"] = {
1262628,
1263631,
},
["Derrame arcano"] = {
1262630,
1264042,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Campo quebradizo"] = {
1262632,
1270246,
},
["Conjunto: Atuendo vivaz de hechicero"] = {
1262639,
},
["Conjunto: Atuendo descolorido de hechicero"] = {
1262640,
},
["Conjunto: Atuendo zanahoria de hechicero"] = {
1262641,
},
["Conjunto: Atuendo rosado de hechicero"] = {
1262642,
},
["Conjunto: Vestiduras ciruela de hechicero"] = {
1262644,
},
["Tumbas poco profundas"] = {
1262646,
1262726,
1263115,
1276640,
},
["Extinguir almas"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Gran mordedura vieja"] = {
1262658,
},
["Embate aplacador"] = {
1262660,
1262661,
},
["Void Rift RP Text"] = {
1262666,
},
["Avatar de Yu'lon"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Sabiduría fluida"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Conjunto: Atuendo de danzarraíces hara'ti"] = {
1262677,
},
["Conjunto: Ropa de guardarraíces hara'ti"] = {
1262685,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Conjunto: Indumentaria de explorador hara'ti"] = {
1262689,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Conjunto: Armadura de guardián hara'ti"] = {
1262693,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["Tótem maldito"] = {
1262721,
},
["Conjunto: Vestiduras carmesí de hechicero"] = {
1262725,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Conjunto: Vestiduras violetas de hechicero"] = {
1262728,
},
["Conjunto: Vestiduras acuáticas de hechicero"] = {
1262729,
},
["Conjunto: Vestiduras nevadas de hechicero"] = {
1262730,
},
["Feed - Override"] = {
1262731,
},
["Conjunto: Vestiduras soleadas de hechicero"] = {
1262732,
},
["Eco de Luz en erupción"] = {
1262736,
},
["Eco de Vacío en erupción"] = {
1262737,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Explosión de helada"] = {
1262742,
1262745,
1262750,
1262772,
1262842,
1263119,
1276191,
1276239,
1276511,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Estampida de los ancestros"] = {
1262756,
},
["Carga de escondido"] = {
1262759,
1262771,
1263134,
},
["Salva de barriles"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["[DNT] Soothing Mist Held Item Test"] = {
1262780,
},
["Marca del ojo de los magos"] = {
1262824,
},
["Portal postal de Estampisilbato"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Consola estelar de los Aldor"] = {
1262828,
},
["Mesa de trabajo de boticario"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["Cría esmeralda"] = {
1262832,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Cloroforma"] = {
1262834,
1262835,
1262838,
},
["Espira retorcida dorada"] = {
1262837,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["Dracosangre de Gladiador galáctico"] = {
1262840,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Dualidad"] = {
1262843,
},
["Escalofrío de arrabio"] = {
1262844,
},
["Vapuleo espiritual"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1262913,
1262924,
1262927,
1263142,
1263143,
1263144,
1263145,
1263146,
1263147,
1269144,
},
["¡¡Fuera!!"] = {
1262849,
},
["Pilar retorcido de trueno azur"] = {
1262850,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["Tinta virulenta"] = {
1262855,
},
["Poción de sanación potente"] = {
1262857,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Círculo demoníaco: teletransporte"] = {
1262866,
},
["Recoger poste de marco de Nazjatar"] = {
1262867,
},
["Recoger anémonas espirituales"] = {
1262868,
},
["Recoger bandeja para postres elegante de Lunargenta"] = {
1262869,
},
["Bandeja de fiesta de Canción Eterna"] = {
1262870,
},
["Recoger biblioteca de eremita vacía"] = {
1262871,
},
["Recoger bañera de Orgrimmar"] = {
1262872,
},
["Esencia carroñera"] = {
1262873,
},
["Rugemotores Mk. 11"] = {
1262886,
},
["Haz de esporas"] = {
1262892,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Rehabilitar a Gruñón"] = {
1262898,
},
["Cuchillo de peletero forjado con sol"] = {
1262899,
},
["Congregar sombras"] = {
1262901,
1263593,
},
["Rehabilitar a F'liks"] = {
1262904,
},
["Cuchillo para desollar forjado con sol"] = {
1262905,
},
["Rehabilitar a T'omm"] = {
1262906,
},
["Rehabilitar a N'ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Conjunto: Atavío corrupto del cruzado"] = {
1262915,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["Piqueta forjada con sol"] = {
1262919,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["Do, hijo de Fi'lo"] = {
1262925,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["Verificar"] = {
1262934,
1262938,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Cargando poder"] = {
1262940,
},
["Recoger estandarte mag'har de Terrallende"] = {
1262944,
},
["Recoger espantapájaros señuelo arakkoa"] = {
1262945,
},
["Recoger tótem del Rey Garra"] = {
1262946,
},
["Recoger pedestal de holoproyección draenei"] = {
1262947,
},
["Recoger criocápsula del Castillo de la Tempestad"] = {
1262948,
},
["Recoger telar de tejedor draenei"] = {
1262949,
},
["Recoger transmisor draenei"] = {
1262950,
},
["Recoger letrero de cristal"] = {
1262951,
},
["Recoger mesa redonda draenei dorada"] = {
1262952,
},
["Recoger biblioteca de los Aldor"] = {
1262953,
},
["Recoger aplique de Shattrath"] = {
1262954,
},
["Recoger farola de Shattrath"] = {
1262955,
},
["Recoger gran estandarte de los exiliados"] = {
1262956,
},
["Recoger banco de Dalaran plateado"] = {
1262957,
},
["Recoger poste de Dalaran"] = {
1262958,
},
["Reaparición del encuentro"] = {
1262959,
},
["Recoger bolsa postal de wolvar"] = {
1262960,
},
["Recoger estandarte de Dalaran dorado"] = {
1262963,
},
["Recoger biblioteca de erudito de Dalaran"] = {
1262964,
},
["Recoger candelabro solar del Kirin Tor"] = {
1262965,
},
["Recoger cajón del Kirin Tor"] = {
1262966,
},
["Recoger cartel de calle de Dalaran"] = {
1262968,
},
["Recoger mesa de vidrio del Kirin Tor"] = {
1262969,
},
["Recoger orbe de sangre san'layn"] = {
1262970,
},
["Recoger lata de peste de Corona de Hielo"] = {
1262971,
},
["Recoger equipo de alquimista pandaren"] = {
1262976,
},
["Recoger banco de Halaa"] = {
1262977,
},
["Recoger taladro de relámpagos mogu reconstruido"] = {
1262979,
},
["Loa de la guerra"] = {
1262986,
},
["Recoger barril de madera a la deriva"] = {
1262991,
},
["Recoger choza de madera a la deriva de múrloc"] = {
1262992,
},
["Recoger montón de basura de madera a la deriva"] = {
1262993,
},
["Recoger estandarte caparaescama"] = {
1262994,
},
["Recoger campanilla de viento de múrloc"] = {
1262995,
},
["Pulso purulento"] = {
1262997,
1263000,
},
["Runa de fuego liberado"] = {
1263002,
1279599,
1286970,
},
["Recoger estantes de exhibición de Dalaran"] = {
1263006,
},
["Recoger pilón detector de errores fallido"] = {
1263007,
},
["Recoger martillo automático de Dalaran"] = {
1263008,
},
["Recoger surtido de joyero de Suramar"] = {
1263009,
},
["Recoger bolsa escamada naga"] = {
1263010,
},
["Recoger premio eterno de Azshara"] = {
1263011,
},
["Recoger brasero de Azshara"] = {
1263012,
},
["Recoger silla de alma aspirante"] = {
1263013,
},
["Recoger farola de Ardenweald"] = {
1263014,
},
["Recoger cajón maldraxxi"] = {
1263015,
},
["Recoger tomo de rituales maldraxxi"] = {
1263016,
},
["Recoger barril de ánima kyriano"] = {
1263017,
},
["Recoger santuario de noctifeéricos vacío"] = {
1263018,
},
["Recoger hexamesa de negociante"] = {
1263019,
},
["Recoger cestas colgantes de Ardenweald"] = {
1263020,
},
["Recoger cajón de almacenamiento de Revendreth grande"] = {
1263021,
},
["Recoger alfombra de cuero cosida de margrave"] = {
1263022,
},
["Recoger biblioteca del cártel Ta"] = {
1263025,
},
["Movimiento rápido"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["Recoger cajón de captura del cártel Xy"] = {
1263029,
},
["Conjunto: Atavío crepuscular del cruzado"] = {
1263030,
},
["Recoger fuente de Fuerte Tyr titánica"] = {
1263035,
},
["Recoger silla de cavador kóbold"] = {
1263037,
},
["Recoger trío de velas kóbold"] = {
1263038,
},
["Recoger carreta kóbold"] = {
1263039,
},
["Recoger toldo de madera adornado con velas"] = {
1263040,
},
["Recoger expositor de velas de maestro de la cera"] = {
1263042,
},
["Conjunto: Atavío vengativo del cruzado"] = {
1263043,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Azotador desarraigado"] = {
1263077,
1263087,
},
["Sombrolince irritado"] = {
1263081,
},
["Búsqueda de madera"] = {
1263084,
},
["Recoger tótem de Cima del Trueno"] = {
1263085,
},
["Recoger ídolo tallado de Halazzi, loa de la caza"] = {
1263088,
},
["Cancel Vanish and Reapper (With Sound)"] = {
1263091,
},
["Llamado fúngico"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Azote floraluz"] = {
1263101,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy04.m2"] = {
1263103,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy05.m2"] = {
1263105,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner03.m2"] = {
1263106,
},
["Recoger estatua gnómica de jardín frondoso"] = {
1263112,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Difundir la verdad"] = {
1263118,
},
["Muerte de savia"] = {
1263121,
},
["Recoger estandarte de horizonte del Kirin Tor"] = {
1263122,
},
["Recoger jaula colgante de acero vil"] = {
1263123,
},
["Recoger estante de pescador de Ventajo amplio"] = {
1263124,
},
["Recoger tendedero gilneano"] = {
1263125,
},
["Recoger red de pesca pandaren"] = {
1263126,
},
["Recoger peluche de elekk amado"] = {
1263127,
},
["Recoger cometa de águila Cuerno del Cielo voladora"] = {
1263128,
},
["Recoger plataforma de teletransporte k'areshi"] = {
1263132,
},
["Recoger estante de pescador de Ventajo"] = {
1263133,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["Conjunto: Atavío devoto del cruzado"] = {
1263140,
},
["Recoger brasero naakroano"] = {
1263150,
},
["Recoger pilar de recolección de la Guardia de las Sombras"] = {
1263151,
},
["Recoger portal del Protectorado k'areshi"] = {
1263152,
},
["Recoger succionador de energía de la Guardia de las Sombras"] = {
1263153,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Fuente de Fuerte Tyr titánica"] = {
1263237,
},
["Farola de Ardenweald"] = {
1263238,
},
["Barril de ánima kyriano"] = {
1263239,
},
["Cajón de captura del cártel Xy"] = {
1263240,
},
["Hexamesa de negociante"] = {
1263241,
},
["Ritmo de tambores"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Biblioteca del cártel Ta"] = {
1263243,
},
["Corazón del buey"] = {
1263245,
},
["Cestas colgantes de Ardenweald"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["Abrasión astral"] = {
1263250,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["Vanguard - Devouring Host Name Override"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Silla de alma aspirante"] = {
1263272,
},
["Viviendas"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Invocación de martillo de tormenta"] = {
1263276,
},
["Cajón de almacenamiento de Revendreth grande"] = {
1263278,
},
["Tomo de rituales maldraxxi"] = {
1263285,
},
["Conjunto: Wendigo lanudo"] = {
1263286,
},
["Inspiración esperanzadora"] = {
1263287,
},
["Santuario de noctifeéricos vacío"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Vacío aplastante"] = {
1263297,
1263304,
1279354,
1279437,
},
["[DNT] Murloc Wave"] = {
1263301,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Defensa reforzada"] = {
1263306,
},
["Alfombra de cuero cosida de margrave"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Cajón maldraxxi"] = {
1263313,
},
["Empuñar arma"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["Viento despierto"] = {
1263318,
},
["Martillo automático de Dalaran"] = {
1263319,
},
["Pilón detector de errores fallido"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Estantes de exhibición de Dalaran"] = {
1263344,
},
["Surtido de joyero de Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Marcado para ejecución"] = {
1263355,
},
["Ejecución inminente"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["Peluche de elekk amado"] = {
1263360,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Fuegos ascendientes"] = {
1263363,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 de Vacío"] = {
1263367,
},
["2 de Vacío"] = {
1263368,
},
["Merodeador lumipelaje celespata"] = {
1263369,
},
["1 de Vacío"] = {
1263370,
},
["0 de Vacío"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Estrellas ascendientes"] = {
1263382,
1263401,
},
["Alaflagelada oscurantino"] = {
1263384,
},
["Subir la escalera"] = {
1263385,
1263386,
},
["Lupino carmesí"] = {
1263387,
},
["Cell Chosen 003"] = {
1263391,
},
["Cell Chosen 004"] = {
1263392,
},
["Cell Chosen 005"] = {
1263394,
},
["Cell Chosen 006"] = {
1263395,
},
["Cell Chosen 007"] = {
1263396,
},
["Cell Chosen 008"] = {
1263397,
},
["Cell Chosen 009"] = {
1263398,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["L'ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Microsingularidad"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Destrozos y porrazos"] = {
1263444,
},
["Susurro de crepusculánima"] = {
1263445,
},
["Infusión de crepusculánima"] = {
1263446,
1263447,
},
["Arrojar arma"] = {
1263448,
},
["Gancho gravitacional"] = {
1263451,
},
["Recoger talismán simple atado con hueso"] = {
1263452,
},
["Recoger talismán tribal marca del viento"] = {
1263453,
},
["Recoger talismán del soñador amani"] = {
1263454,
},
["Recoger talismán de cuerda y hueso"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Recoger anillo trol purificado"] = {
1263457,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01.m2"] = {
1263458,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02.m2"] = {
1263459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03.m2"] = {
1263460,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04.m2"] = {
1263461,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05.m2"] = {
1263462,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope06.m2"] = {
1263463,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07.m2"] = {
1263464,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08.m2"] = {
1263465,
},
["Recoger piña amani en llamas"] = {
1263466,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02_NoAnim.m2"] = {
1263467,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03_NoAnim.m2"] = {
1263468,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04_NoAnim.m2"] = {
1263469,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05_NoAnim.m2"] = {
1263470,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08_NoAnim.m2"] = {
1263471,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09_NoAnim.m2"] = {
1263472,
},
["Pies en llamas"] = {
1263476,
1263491,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Recoger peluche de raptor amado"] = {
1263485,
},
["Recoger estandarte de diplomático furiarena"] = {
1263486,
},
["Recoger tótem de maresabio"] = {
1263487,
},
["Recoger vara de encantador drust"] = {
1263488,
},
["Recoger cojín cilíndrico de aspirante kyrian"] = {
1263489,
},
["Quemadura de pie en llamas"] = {
1263490,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09.m2"] = {
1263493,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07_NoAnim.m2"] = {
1263495,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope10_Long_NoAnim.m2"] = {
1263496,
},
["Recoger barril de madera reforzado"] = {
1263497,
},
["Recoger barril de madera reforzado vacío"] = {
1263498,
},
["Recoger silla fúngica de jardín frondoso"] = {
1263499,
},
["Recoger ventana de flores de primavera"] = {
1263500,
},
["Recoger glorieta de flores de primavera"] = {
1263501,
},
["Recoger cama de madera refinada"] = {
1263502,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Carrera fásica"] = {
1263506,
1263509,
1263510,
1263511,
1263512,
1263516,
1263517,
1263518,
1263519,
1263520,
1263521,
1263522,
1277351,
1277352,
1277353,
1277354,
1277355,
1277356,
1280064,
1280065,
1280066,
1280067,
1280070,
1280889,
1284778,
1284790,
1284792,
1284793,
},
["Bomba del Vacío potenciada"] = {
1263507,
},
["Nova umbría"] = {
1263508,
},
["Aura de rayos"] = {
1263513,
1263515,
},
["Tajo hemorrágico"] = {
1263527,
},
["Fuerza repulsora"] = {
1263533,
},
["Infusión del Vacío masiva"] = {
1263542,
},
["Equipo de alquimista pandaren"] = {
1263548,
},
["Taladro de relámpagos mogu reconstruido"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Red de pesca pandaren"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Orbe de sangre san'layn"] = {
1263558,
},
["Lata de peste de Corona de Hielo"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Banco de Dalaran plateado"] = {
1263562,
},
["Cartel de calle de Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Biblioteca de erudito de Dalaran"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Maldición de transformación"] = {
1263573,
},
["Cajón del Kirin Tor"] = {
1263574,
},
["Poste de Dalaran"] = {
1263575,
},
["Mesa de vidrio del Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Crecimiento de luz"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Sombra etérea"] = {
1263589,
},
["Golpe alentador"] = {
1263591,
},
["Detonación helada"] = {
1263597,
},
["Pluma en mano"] = {
1263599,
},
["Sumisión al Vacío"] = {
1263601,
1263615,
1284095,
1284096,
},
["Candelabro solar del Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Bolsa postal de wolvar"] = {
1263613,
},
["Inversión nigromántica"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Ritual de asedio entrópico"] = {
1263619,
},
["Estandarte de Dalaran dorado"] = {
1263620,
},
["Dominar almas"] = {
1263621,
},
["Cosmosis"] = {
1263623,
1263626,
1263821,
},
["Falla del olvido"] = {
1263625,
1282133,
1282134,
1282135,
1282136,
},
["Estandarte de horizonte del Kirin Tor"] = {
1263627,
},
["Florcilla borboteante"] = {
1263628,
1271385,
},
["Alfombra del Campamento Narache"] = {
1263633,
},
["Halcón zancudo espectral"] = {
1263635,
},
["Eructar esporas"] = {
1263636,
1263637,
1263639,
1263642,
},
["Criocápsula del Castillo de la Tempestad"] = {
1263643,
},
["Semilla de esperanza radiante"] = {
1263644,
1263652,
1285918,
},
["Semilla con brillo suave"] = {
1263648,
},
["En realidad"] = {
1263649,
},
["Pedestal de holoproyección draenei"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Depredador invisible"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Transmisor draenei"] = {
1263663,
},
["Conjunto: Legado de la Isla Errante"] = {
1263665,
1263719,
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Gran estandarte de los exiliados"] = {
1263669,
},
["Juicio de señor de la Plaga"] = {
1263671,
1263691,
1263695,
1263700,
1263701,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["Esporas de luz"] = {
1263680,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Cincel"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["Telar de tejedor draenei"] = {
1263692,
},
["Eligiendo lápida"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["Mordisco cercenador"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Flor de esperanza radiante"] = {
1263715,
},
["Himno disonante"] = {
1263718,
1263722,
1263724,
1263728,
1263731,
1263732,
},
["Niebla de sangre"] = {
1263729,
1263743,
1263752,
1263774,
},
["[DNT] Pickup"] = {
1263734,
},
["Recoger manzano otoñal de Elwynn"] = {
1263736,
},
["Recoger manzano otoñal de Punto del Fundador"] = {
1263737,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Gresca a puro puño"] = {
1263745,
},
["Enjambre radiante"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["Cerradura del Vacío"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["Ráfaga sanguinaria"] = {
1263781,
1263786,
1263789,
},
["Adentrarse en la Luz"] = {
1263782,
1263963,
},
["Eco sagrado"] = {
1263783,
1263785,
1266724,
},
["Resplandor infinito"] = {
1263787,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Comunidad"] = {
1263791,
},
["Recoger remo de río de Ventajo"] = {
1263792,
},
["Recoger alfombra cosida adornada con colmillos"] = {
1263793,
},
["Recoger alfombra cosida pequeña"] = {
1263794,
},
["Recoger tramo de tubería etéreo"] = {
1263795,
},
["Recoger tramo de tubería etéreo en ángulo"] = {
1263796,
},
["Recoger tramo de tubería etéreo extenso"] = {
1263797,
},
["Recoger tramo de tubería etéreo de rincón"] = {
1263798,
},
["Recoger bañera de madera vacía"] = {
1263799,
},
["Arremetida de luz"] = {
1263800,
1263801,
1263802,
1263803,
1263804,
1263805,
},
["Biblioteca de los Aldor"] = {
1263810,
},
["Mesa redonda draenei dorada"] = {
1263811,
},
["Banco de Halaa"] = {
1263812,
},
["Letrero de cristal"] = {
1263813,
},
["Tótem del Rey Garra"] = {
1263814,
},
["Farola de Shattrath"] = {
1263815,
},
["Aplique de Shattrath"] = {
1263817,
},
["Espantapájaros señuelo arakkoa"] = {
1263818,
},
["Estandarte mag'har de Terrallende"] = {
1263819,
},
["Corte invisible"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Daño de cristal"] = {
1263828,
1285687,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["Conjunto: Tejido mágico de carbón elaborado"] = {
1263852,
},
["Cojín cilíndrico de aspirante kyrian"] = {
1263853,
},
["Conjunto: Tejido mágico de lavanda elaborado"] = {
1263854,
},
["Conjunto: Tejido mágico de rubí elaborado"] = {
1263856,
},
["Conjunto: Tejido mágico dorado elaborado"] = {
1263857,
},
["Peluche de raptor amado"] = {
1263858,
},
["Estandarte de diplomático furiarena"] = {
1263859,
},
["Tótem de maresabio"] = {
1263870,
},
["Vara de encantador drust"] = {
1263877,
},
["Alkahest"] = {
1263882,
},
["Anhelo desolador"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Flagelo invisible"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["Dardero selénico"] = {
1263911,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["Reptahielo"] = {
1263916,
},
["Brazales de guardia apocalíptico"] = {
1263917,
},
["Misterioso"] = {
1263918,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["Nacido bajo el sol"] = {
1263920,
1264050,
},
["Recoger colgante glorioso de Rukhmar"] = {
1263925,
},
["Recoger escritos de Reshad, el desterrado"] = {
1263926,
},
["Recoger pergamino de los partidarios"] = {
1263927,
},
["Recoger instrumentos de alquimia arakkoa"] = {
1263928,
},
["Recoger mesa circular del Trecho Celestial"] = {
1263929,
},
["Recoger estante de biblioteca arakkoa alto"] = {
1263930,
},
["Recoger estante de alquimista arakkoa alto"] = {
1263931,
},
["Recoger estante arakkoa alto"] = {
1263932,
},
["Recoger estatua \"Gloria creciente de Rukhmar\""] = {
1263933,
},
["Armamentos viles"] = {
1263935,
1263938,
},
["Recoger ojo incorrupto de Terokk"] = {
1263936,
},
["Teletransporte a la ciudad de Lunargenta"] = {
1263937,
},
["Ansia del depredador invisible"] = {
1263939,
},
["Orbes del caos"] = {
1263940,
1263943,
1263950,
1263953,
1263958,
1264232,
},
["Rapidez infernal"] = {
1263941,
},
["Fuera..."] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
},
["Depredador al acecho"] = {
1263962,
},
["Celo del Vacío portátil"] = {
1263966,
},
["Recoger ventana de Mar y Madera"] = {
1263973,
},
["Recoger tramo de tubería etéreo de rincón expuesto"] = {
1263974,
},
["Recoger tramo de tubería etéreo grande expuesto"] = {
1263975,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Masa condensada"] = {
1263983,
1285807,
1287450,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Conjunto: Vestiduras de plata de guardia austral"] = {
1264004,
},
["Invocar ojo de Gul'dan"] = {
1264006,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Esperanza floreciente"] = {
1264008,
1264012,
},
["Conjunto: Vestiduras de oro de guardia austral"] = {
1264009,
},
["Entrar en el modo historia de la banda Marcha sobre Quel'Danas"] = {
1264010,
},
["Conjunto: Vestiduras de cobre de guardia austral"] = {
1264011,
},
["Conjunto: Vestiduras de hierro de guardia austral"] = {
1264013,
},
["Rencor infernal"] = {
1264017,
1277151,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Recoger banco de madera acolchado"] = {
1264021,
},
["Recoger cajón de madera sólido"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Última luz"] = {
1264024,
1305425,
1305427,
1308834,
1311977,
1317724,
},
["Cambio sombrío"] = {
1264027,
1264043,
1264051,
1264085,
1264088,
1264090,
1264099,
1264113,
1264162,
1264220,
1264241,
1264246,
1264252,
},
["Cauterizar toxinas"] = {
1264030,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
},
["Recoger tramo de tubería etéreo en cruz expuesto"] = {
1264045,
},
["Recoger tramo de tubería etéreo de rincón reforzado"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Don de leyendas"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["Apariciones del Vacío"] = {
1264096,
1264104,
1264107,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Fauces hostigadoras"] = {
1264105,
1264109,
},
["El puño fúngico"] = {
1264111,
1264124,
1264132,
1264169,
},
["Escudo vil potenciado"] = {
1264114,
},
["Fuente dorada (mediana)"] = {
1264117,
1264145,
},
["Mención de la Expedición Dragontina"] = {
1264120,
},
["Mención de los Centauros Maruuk"] = {
1264121,
},
["Mención de los Colmillarr de Iskaara"] = {
1264122,
},
["Mención del Acuerdo de Valdrakken"] = {
1264123,
},
["Mención de los Olfatopos de Loamm"] = {
1264125,
},
["Mención de los Celadores Oníricos"] = {
1264127,
},
["Recuperación subterránea"] = {
1264131,
},
["Fauces de gravilla"] = {
1264135,
},
["Bombardeo de esquisto"] = {
1264139,
1264142,
1264155,
1264160,
},
["Cascarón eterno"] = {
1264144,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Celeridad renacida"] = {
1264150,
},
["Fuente dorada (grande)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["Temple oscuro"] = {
1264164,
},
["Papadas tóxicas"] = {
1264168,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Auxilio de Nalorakk"] = {
1264172,
1266516,
1266571,
1266572,
1266573,
1266574,
},
["Jarra D.I.A.B.L.I.L.L.O."] = {
1264174,
},
["Orbe cosmético"] = {
1264178,
1264179,
},
["Masticando un hueso"] = {
1264180,
},
["Vacío durmiente"] = {
1264181,
},
["Descarga reveladora"] = {
1264182,
},
["Portal a la Costa Quebrada"] = {
1264183,
},
["Engendro de Vyranoth"] = {
1264184,
},
["Oscuridad atrapante"] = {
1264187,
},
["Conocimiento gnómico"] = {
1264189,
},
["Necroenlace"] = {
1264192,
1264193,
},
["Recoger tramo de tubería etéreo en ángulo expuesto"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Recoger fuente fúngica de jardín frondoso"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["Mod Scale 50-150%"] = {
1264218,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Mordida succionante"] = {
1264222,
},
["Begin Despawn"] = {
1264224,
},
["Alcance letal"] = {
1264235,
},
["Percival"] = {
1264236,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Protección siniestra"] = {
1264240,
1284604,
1324100,
},
["Alpha Out"] = {
1264242,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["Olas umbrías"] = {
1264250,
1264257,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["Sombras de Puagh"] = {
1264259,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Legado de la Protectora"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["Paracaídas de saltahongos"] = {
1264273,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["Puerta del abismo"] = {
1264286,
1264288,
1277359,
},
["Machaque de añublo"] = {
1264287,
},
["Clamacadáveres"] = {
1264289,
},
["Dominio de Argus"] = {
1264292,
1276163,
1276166,
1276190,
1276222,
1276318,
},
["Regalo de fluochampiñón"] = {
1264294,
},
["Bendición modesta de la astuta"] = {
1264302,
},
["Rejuvenecimiento de hongo fluochampiñón"] = {
1264305,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Juramento de venganza de los capibaras"] = {
1264314,
1292164,
},
["Exhalación profunda"] = {
1264321,
},
["Explosión de friosombra"] = {
1264327,
},
["Enfoque devastador"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Expulsión de peste"] = {
1264336,
},
["Presteza empírea"] = {
1264337,
},
["Esbirro oscuro"] = {
1264345,
},
["Micelio amenazador"] = {
1264346,
},
["Glóbulos de peste"] = {
1264347,
1264349,
1264352,
1264459,
1264460,
1264461,
},
["Conjunto: Atavío elegante de caballero de sangre"] = {
1264348,
},
["Conjunto: Atavío elegante del Refugio"] = {
1264350,
},
["Danza de medianoche"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["Bengala de luciferina"] = {
1264354,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["Fauces infectadas"] = {
1264361,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["¡A ellos, Agh!"] = {
1264363,
1264372,
1264416,
1264417,
1264418,
1264434,
1264447,
1264451,
1264454,
1264492,
1264508,
},
["Cenizas en movimiento"] = {
1264365,
},
["Recoger plato de agua para amigo de cuatro patas"] = {
1264368,
},
["Recoger cama y manta para amigo de cuatro patas"] = {
1264369,
},
["Recoger cama para amigo de cuatro patas"] = {
1264370,
},
["Otorgar reputación"] = {
1264371,
},
["Espíritu aniñado"] = {
1264373,
1264375,
1264410,
},
["Erupción rasgavacío"] = {
1264374,
},
["Recoger alfombra de piel de lobo del Odio"] = {
1264380,
},
["Recoger cofre del Mal Primigenio"] = {
1264381,
},
["Recoger partida de ajedrez de Santuario"] = {
1264382,
},
["Recoger tablero de ajedrez de Santuario"] = {
1264383,
},
["Recoger alfil oscuro de ajedrez de Santuario"] = {
1264384,
},
["Recoger torre oscura de ajedrez de Santuario"] = {
1264385,
},
["Recoger reina oscura de ajedrez de Santuario"] = {
1264386,
},
["Recoger peón oscuro de ajedrez de Santuario"] = {
1264387,
},
["Recoger caballo oscuro de ajedrez de Santuario"] = {
1264388,
},
["Recoger rey oscuro de ajedrez de Santuario"] = {
1264389,
},
["Recoger alfil luminoso de ajedrez de Santuario"] = {
1264390,
},
["Recoger torre luminosa de ajedrez de Santuario"] = {
1264391,
},
["Recoger reina luminosa de ajedrez de Santuario"] = {
1264392,
},
["Recoger peón luminoso de ajedrez de Santuario"] = {
1264393,
},
["Recoger caballo luminoso de ajedrez de Santuario"] = {
1264394,
},
["Recoger rey luminoso de ajedrez de Santuario"] = {
1264395,
},
["Recoger bolsa de boxeo del Gremio de luchadores"] = {
1264396,
},
["Latigazo macabro"] = {
1264397,
},
["Bendición común de la astuta"] = {
1264399,
},
["Arsenal: Armas de los hara'ti"] = {
1264403,
},
["Succión cósmica"] = {
1264404,
},
["Espíritu anciano"] = {
1264406,
1264408,
},
["Conjunto: Atavío elegante de magíster"] = {
1264409,
},
["Espíritu de cazadora"] = {
1264411,
},
["Conjunto: Atavío elegante robado"] = {
1264412,
},
["Conjunto: Atavío elegante de errante"] = {
1264414,
},
["Conjunto: Ajuar de dignatario errante"] = {
1264420,
},
["Conjunto: Ajuar de dignatario magíster"] = {
1264421,
},
["Conjunto: Ajuar de dignatario caballero de sangre"] = {
1264422,
},
["Conjunto: Ajuar de dignatario del Refugio"] = {
1264423,
},
["Conjunto: Ajuar de dignatario robado"] = {
1264424,
},
["Conjunto: Atuendo de aristócrata robado"] = {
1264428,
},
["Conjunto: Atuendo de aristócrata caballero de sangre"] = {
1264430,
},
["Conjunto: Atuendo de aristócrata magíster"] = {
1264432,
},
["Conjunto: Atuendo de aristócrata errante"] = {
1264433,
},
["Conjunto: Atuendo de aristócrata del Refugio"] = {
1264435,
},
["Caída de ácido"] = {
1264443,
},
["Bendición generosa de la astuta"] = {
1264444,
},
["Poción de acción libre teñida de Vacío"] = {
1264446,
},
["Recoger marco de casita de perro para amigo de cuatro patas"] = {
1264448,
},
["Recoger techo de Elwynn de casita de perro para amigo de cuatro patas"] = {
1264449,
},
["Fijación pesada"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Tinte teca cálida"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Casi agotado"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Capturador de hazañas"] = {
1264476,
1264477,
1264726,
},
["Fauces dentellantes"] = {
1264490,
1264491,
1264708,
1270395,
},
["Cambiar de buscador"] = {
1264493,
},
["Succionar poder del Vacío"] = {
1264495,
},
["Sorteando..."] = {
1264500,
1264624,
},
["Cambiar de buscador (raíz)"] = {
1264509,
},
["Proyector de rayos montado en la cabeza"] = {
1264523,
},
["Casco antirrocas"] = {
1264524,
},
["Asistente de rocas de alta resistencia"] = {
1264525,
},
["Pincitas sin'dorei autoafilantes"] = {
1264526,
},
["Caña de carreteador sin'dorei"] = {
1264527,
},
["Pinzas de gigagema"] = {
1264528,
},
["Multiherramienta de turbochatarrero v9"] = {
1264529,
},
["Escalera"] = {
1264534,
},
["Sobrecargando..."] = {
1264537,
1264629,
},
["Temblemoto"] = {
1264540,
},
["Veneno divino"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Vara mezcladora de alquimista dorada"] = {
1264550,
},
["Rodillo sin'dorei dorado"] = {
1264551,
},
["Pluma sin'dorei dorada"] = {
1264552,
},
["Lluvia rancia"] = {
1264553,
1264559,
1264598,
1264723,
1264761,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Muda de cenizas"] = {
1264562,
1264563,
},
["Barrera de energía"] = {
1264564,
1264590,
1264594,
1291278,
},
["Cenizas de fénix"] = {
1264565,
},
["Receptáculo de Caminante del Sol"] = {
1264567,
},
["Almacenar cristal ambiental etercargado"] = {
1264573,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Use - Upper Body Only"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["Barrera de sombra láser"] = {
1264595,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Reflejo desplazado"] = {
1264603,
},
["Dracohalcón rimbombante"] = {
1264611,
},
["Llamado silvano"] = {
1264614,
1264618,
1264680,
},
["Guanteletes de centinela revientacabezas"] = {
1264616,
1264620,
1264981,
},
["Bruno, el camorrista"] = {
1264621,
},
["Flag [DNT]"] = {
1264622,
},
["Elegido de la diosa"] = {
1264633,
},
["Clonar"] = {
1264637,
1265070,
},
["Autodesplazamiento"] = {
1264638,
1266108,
1278250,
},
["Bronco balístico"] = {
1264643,
},
["Caja de herramientas de herrero forjada con sol"] = {
1264644,
},
["Juego de herramientas de peletero forjado con sol"] = {
1264645,
},
["Conjunto de agujas forjado con sol"] = {
1264646,
},
["Velocipangolín"] = {
1264648,
1264656,
1264982,
},
["Hoz forjada con sol"] = {
1264651,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Reactivando orbe"] = {
1264668,
},
["Reverse Cast Copy Weapons"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack02.m2"] = {
1264683,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug02.m2"] = {
1264684,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack09.m2"] = {
1264685,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack10.m2"] = {
1264686,
},
["Golpe devorador"] = {
1264687,
},
["Cielos descendentes"] = {
1264688,
},
["Poción fásica del Vacío"] = {
1264689,
},
["Pacto de los vacíos"] = {
1264690,
},
["Don natural"] = {
1264691,
},
["Crioescalofrío"] = {
1264697,
},
["Shadow Phalanx Cosmetic"] = {
1264700,
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["Tinte Hierro Negro"] = {
1264712,
1265112,
},
["Tinte blanco hueso"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Tinte violeta Kirin Tor"] = {
1264715,
},
["Tinte verde azulado vórtice"] = {
1264717,
},
["Chica más lista"] = {
1264718,
1264724,
1264978,
},
["Tinte azul Alianza"] = {
1264719,
},
["Tinte verde frondoso"] = {
1264720,
},
["Tinte dorado"] = {
1264721,
1264760,
},
["Tinte calabaza Elwynn"] = {
1264722,
},
["Tinte rojo flor de fuego"] = {
1264725,
},
["Masqui"] = {
1264733,
},
["Pozotormenta"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Mural deslustrado"] = {
1264767,
},
["Danza de dríade"] = {
1264776,
},
["Piedra rúnica antigua"] = {
1264779,
},
["Púas letales"] = {
1264781,
1264783,
},
["Mural abandonado"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Mural olvidado"] = {
1264786,
},
["Atrapacadáveres"] = {
1264787,
1275454,
},
["Un pergamino desgarrado"] = {
1264789,
},
["Mirada de dracoleón"] = {
1264792,
},
["Pezuña y espada"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Blood 12.0 Class Set 2pc"] = {
1264799,
},
["Death Knight Blood 12.0 Class Set 4pc"] = {
1264800,
},
["Death Knight Frost 12.0 Class Set 2pc"] = {
1264801,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1264802,
1269322,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Havoc 12.0 Class Set 4pc"] = {
1264807,
},
["Demon Hunter Vengeance 12.0 Class Set 2pc"] = {
1264808,
},
["Demon Hunter Vengeance 12.0 Class Set 4pc"] = {
1264809,
},
["Druid Balance 12.0 Class Set 2pc"] = {
1264810,
},
["Druid Balance 12.0 Class Set 4pc"] = {
1264811,
},
["Druid Feral 12.0 Class Set 2pc"] = {
1264812,
},
["Druid Feral 12.0 Class Set 4pc"] = {
1264813,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Druid Guardian 12.0 Class Set 2pc"] = {
1264815,
},
["Druid Guardian 12.0 Class Set 4pc"] = {
1264816,
},
["Druid Restoration 12.0 Class Set 2pc"] = {
1264817,
},
["Druid Restoration 12.0 Class Set 4pc"] = {
1264818,
},
["Evoker Augmentation 12.0 Class Set 2pc"] = {
1264819,
},
["Evoker Augmentation 12.0 Class Set 4pc"] = {
1264820,
},
["Evoker Devastation 12.0 Class Set 2pc"] = {
1264821,
},
["Evoker Devastation 12.0 Class Set 4pc"] = {
1264822,
},
["Evoker Preservation 12.0 Class Set 2pc"] = {
1264823,
},
["Evoker Preservation 12.0 Class Set 4pc"] = {
1264824,
},
["Hunter Beast Mastery 12.0 Class Set 2pc"] = {
1264825,
},
["Hunter Beast Mastery 12.0 Class Set 4pc"] = {
1264826,
},
["Hunter Marksmanship 12.0 Class Set 2pc"] = {
1264828,
},
["Hunter Marksmanship 12.0 Class Set 4pc"] = {
1264829,
},
["Hunter Beast Survival 12.0 Class Set 2pc"] = {
1264830,
},
["Hunter Beast Survival 12.0 Class Set 4pc"] = {
1264831,
},
["Mage Arcane 12.0 Class Set 2pc"] = {
1264832,
},
["Mage Arcane 12.0 Class Set 4pc"] = {
1264833,
},
["Mage Fire 12.0 Class Set 2pc"] = {
1264834,
},
["Mage Fire 12.0 Class Set 4pc"] = {
1264835,
},
["Mage Frost 12.0 Class Set 2pc"] = {
1264836,
},
["Mage Frost 12.0 Class Set 4pc"] = {
1264837,
},
["Monk Brewmaster 12.0 Class Set 2pc"] = {
1264838,
},
["Monk Brewmaster 12.0 Class Set 4pc"] = {
1264839,
},
["Monk Mistweaver 12.0 Class Set 2pc"] = {
1264840,
},
["Monk Mistweaver 12.0 Class Set 4pc"] = {
1264841,
},
["Monk Windwalker12.0 Class Set 2pc"] = {
1264842,
},
["Monk Windwalker12.0 Class Set 4pc"] = {
1264843,
},
["Paladin Holy 12.0 Class Set 2pc"] = {
1264844,
},
["Paladin Holy 12.0 Class Set 4pc"] = {
1264845,
},
["Paladin Protection 12.0 Class Set 2pc"] = {
1264846,
},
["Paladin Protection 12.0 Class Set 4pc"] = {
1264847,
},
["Paladin Retribution 12.0 Class Set 2pc"] = {
1264848,
},
["Paladin Retribution 12.0 Class Set 4pc"] = {
1264849,
},
["Priest Discipline 12.0 Class Set 2pc"] = {
1264850,
},
["Priest Discipline 12.0 Class Set 4pc"] = {
1264851,
},
["Priest Holy 12.0 Class Set 2pc"] = {
1264852,
},
["Priest Holy 12.0 Class Set 4pc"] = {
1264853,
},
["Priest Shadow 12.0 Class Set 2pc"] = {
1264854,
},
["Priest Shadow 12.0 Class Set 4pc"] = {
1264855,
},
["Rogue Assassination 12.0 Class Set 2pc"] = {
1264856,
},
["Rogue Assassination 12.0 Class Set 4pc"] = {
1264857,
},
["Rogue Outlaw 12.0 Class Set 2pc"] = {
1264858,
},
["Rogue Outlaw 12.0 Class Set 4pc"] = {
1264859,
},
["Rogue Subtlety 12.0 Class Set 2pc"] = {
1264860,
},
["Rogue Subtlety 12.0 Class Set 4pc"] = {
1264861,
},
["Shaman Elemental 12.0 Class Set 2pc"] = {
1264862,
},
["Shaman Elemental 12.0 Class Set 4pc"] = {
1264863,
},
["Shaman Enhancement 12.0 Class Set 2pc"] = {
1264864,
},
["Shaman Enhancement 12.0 Class Set 4pc"] = {
1264865,
},
["Shaman Restoration 12.0 Class Set 2pc"] = {
1264866,
},
["Shaman Restoration 12.0 Class Set 4pc"] = {
1264867,
},
["Recoger saco de papel marrón"] = {
1264868,
},
["Warlock Affliction 12.0 Class Set 2pc"] = {
1264869,
},
["Warlock Affliction 12.0 Class Set 4pc"] = {
1264870,
},
["Warlock Demonology 12.0 Class Set 2pc"] = {
1264871,
},
["Warlock Demonology 12.0 Class Set 4pc"] = {
1264872,
},
["Warlock Destruction 12.0 Class Set 2pc"] = {
1264873,
},
["Warlock Destruction 12.0 Class Set 4pc"] = {
1264874,
},
["Warrior Arms 12.0 Class Set 2pc"] = {
1264875,
},
["Warrior Arms 12.0 Class Set 4pc"] = {
1264876,
},
["Warrior Fury 12.0 Class Set 2pc"] = {
1264877,
},
["Warrior Fury 12.0 Class Set 4pc"] = {
1264878,
},
["Warrior Protection 12.0 Class Set 2pc"] = {
1264879,
},
["Warrior Protection 12.0 Class Set 4pc"] = {
1264880,
},
["Demon Hunter Devourer 12.0 Class Set 2pc"] = {
1264881,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Rescatando a Ani"] = {
1264883,
1264884,
1264893,
},
["Tinte negro obsidium"] = {
1264885,
},
["Tinte gris Stormheim"] = {
1264886,
},
["Tinte gris lirio crepuscular"] = {
1264889,
},
["Tinte azul céfirus"] = {
1264891,
},
["Tinte azul medianoche"] = {
1264894,
},
["Tinte azul marino Nazjatar"] = {
1264895,
},
["Sostener juguete"] = {
1264896,
},
["Abrazo del infortunio"] = {
1264897,
1264898,
1264900,
1264906,
1320933,
},
["Espíritu de la espesura"] = {
1264899,
1264905,
1264911,
},
["Chakram de luz lunar"] = {
1264902,
1264946,
1264949,
1266081,
1266082,
},
["Filo radiante"] = {
1264903,
},
["Réquiem crepuscular"] = {
1264904,
1266096,
},
["Vuelve a la aldea con Ani"] = {
1264908,
},
["Clonar (invocar)"] = {
1264910,
},
["Tinte abedul básico"] = {
1264912,
1277205,
},
["Tinte abedul de las Tierras Altas"] = {
1264913,
1277204,
},
["Tinte mármol altonato"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Tinte marrón mezquite"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["Tinte leñoscuro"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Tinte ocre pálido"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Tinte caoba"] = {
1264926,
1277206,
},
["Tinte duramen"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Tinte oro oscuro"] = {
1264936,
1265111,
},
["Tinte marrón terráneo"] = {
1264938,
},
["Tinte marrón pellejo de kodo"] = {
1264940,
},
["Tinte gris pardo Vol'dun"] = {
1264942,
},
["Tinte óxido Trinquete"] = {
1264944,
},
["Tinte marrón Fauces de Madera"] = {
1264945,
},
["Crescendo cósmico"] = {
1264948,
},
["Tinte raíz de tierra"] = {
1264950,
},
["Tinte cobre"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Tinte bronce"] = {
1264954,
1265115,
},
["Tinte arena Kalimdor"] = {
1264955,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["Orden radiante"] = {
1264966,
1264969,
},
["Presencia velada"] = {
1264974,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Puerta de maleficio"] = {
1264979,
1264983,
1264984,
1264986,
1265316,
1265333,
1265335,
1265339,
},
["Miasma debilitante"] = {
1264987,
1264989,
1284477,
1284485,
1284486,
},
["Merodeador lumipelaje patanieve"] = {
1264988,
},
["Cuchillo desollador"] = {
1264990,
1265591,
},
["Ingenio"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["Inventiva"] = {
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["Destreza"] = {
1264996,
1265728,
1265729,
1265730,
},
["Energizante de artesano"] = {
1264998,
1265812,
},
["Delicadeza"] = {
1265000,
1265720,
1265722,
1265723,
},
["Percepción"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Fabricación múltiple"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["Habilidad"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Paso relámpago"] = {
1265008,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Cuchillada explosiva"] = {
1265012,
},
["Intersitial 02 Setup"] = {
1265017,
},
["Himno cósmico"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
},
["Recoger cueros de Ventajo enrollados"] = {
1265031,
},
["Recoger cuerdas de Ventajo colgantes bajas"] = {
1265032,
},
["Recoger cuerdas de Ventajo colgantes anudadas"] = {
1265033,
},
["Recoger cuerdas de Ventajo colgantes con colmillos"] = {
1265034,
},
["Recoger cuerdas de Ventajo colgantes simples"] = {
1265035,
},
["Recoger cuerdas de Ventajo colgantes adornadas"] = {
1265036,
},
["Recoger cuerdas de Ventajo colgantes levemente adornadas"] = {
1265037,
},
["Afiladas como cuchillas"] = {
1265052,
},
["Tinte garraférrea"] = {
1265077,
1265113,
},
["Tinte verde salviargenta"] = {
1265078,
},
["Tinte verde Un'Goro"] = {
1265079,
},
["Tinte verde Revolcafango"] = {
1265080,
},
["Tinte verde moho de tumba"] = {
1265081,
},
["Tinte verde Colinas Pardas"] = {
1265082,
},
["Tinte fucsia Tormenta Abisal"] = {
1265084,
},
["Tinte violeta Vacío"] = {
1265085,
},
["Tinte lila arrullanoche"] = {
1265086,
},
["Tinte arcavino"] = {
1265087,
},
["Tinte amatista baya lunar"] = {
1265088,
},
["Tinte ciruela Renegado"] = {
1265089,
},
["Tinte rojo Horda"] = {
1265091,
},
["Tinte rosa gilneano"] = {
1265092,
1265121,
},
["Tinte rojo marregal profundo"] = {
1265093,
1265122,
},
["Tinte nogal de las Tierras del Interior"] = {
1265094,
},
["Tinte rojo amapola de lluvia"] = {
1265097,
},
["Tinte ensoñación Esmeralda"] = {
1265098,
},
["Tinte aceromenta"] = {
1265099,
1265116,
},
["Tinte acero kultirano"] = {
1265100,
1265117,
},
["Tinte verde azulado maresabio"] = {
1265101,
},
["Tinte pinar"] = {
1265102,
1277200,
},
["Tinte tostado de roble sagrado"] = {
1265103,
1277201,
},
["Tinte oro zandalari"] = {
1265104,
1265119,
},
["Tinte latón"] = {
1265105,
1265120,
},
["Tinte amarillo furiarena"] = {
1265106,
},
["Tinte amarillo solea"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Tinte oro sabana"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Descifrando sabiduría oscura"] = {
1265125,
1267053,
1267061,
},
["Rama de esencia próspera"] = {
1265127,
},
["Otra ronda más"] = {
1265129,
1265138,
1265141,
},
["Lince de batalla"] = {
1265130,
1265134,
},
["Alavael"] = {
1265131,
1265139,
1265143,
1265146,
1280434,
},
["Velocidad absorbida"] = {
1265132,
},
["Barril vacío"] = {
1265133,
1265307,
1265351,
},
["Robo de vida elevado"] = {
1265135,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visitar casa"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Descifrar sabiduría oscura"] = {
1265158,
1267051,
1267052,
1267062,
},
["Montar lince"] = {
1265226,
},
["Cuerno cinéreo del guardián caído"] = {
1265309,
1265311,
1265312,
1265313,
},
["Ráfaga cegadora"] = {
1265317,
1265320,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Estado de nucleochispa"] = {
1265321,
1265322,
1265324,
},
["Pantano de desesperación"] = {
1265325,
1265369,
},
["Espina florida"] = {
1265326,
},
["Aura profanada"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Pantano profanado"] = {
1265329,
},
["Aliento de Halazzi"] = {
1265330,
},
["Escudo del árbol guardián"] = {
1265336,
1282103,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["Represalia del árbol guardián"] = {
1265342,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Lanza de Russula"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Incuestionablemente fuerte"] = {
1265353,
},
["Beberrabia"] = {
1265356,
1265403,
},
["Ruina desenfrenada"] = {
1265357,
1299944,
},
["Mata o muere"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["Rugido sombrío"] = {
1265362,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Pantano consagrado"] = {
1265370,
},
["Aura consagrada"] = {
1265371,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["Aterrallamas"] = {
1265378,
},
["Ingreso de energía"] = {
1265380,
1265383,
1265404,
1265405,
1265407,
1265408,
1279965,
1279966,
1287476,
1287483,
1300736,
1300737,
1300738,
},
["Echar un maleficio"] = {
1265382,
},
["Buscapresas pequeño"] = {
1265397,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["Nota de desesperación"] = {
1265418,
1265420,
1265469,
1265584,
},
["Notas de desesperación"] = {
1265419,
},
["Réquiem de desesperación"] = {
1265421,
1265422,
1265424,
1265997,
1266638,
},
["Amplificar"] = {
1265423,
},
["Rayo discordante"] = {
1265426,
1265427,
1265463,
1265464,
1265468,
1265585,
1266478,
1266481,
1266490,
1267142,
1281376,
},
["Vehículo de catalogación"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["Arrojar fragmento de piedra de juramento"] = {
1265476,
},
["Furia de Halazzi"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Sed de sangre de la naturaleza"] = {
1265481,
1265485,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Gloria del imperator"] = {
1265487,
1265490,
1270853,
},
["Despellejamiento de espíritu"] = {
1265488,
1265495,
1265496,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Piedra de juramento rebotadora"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Coro lúgubre"] = {
1265504,
1265505,
1265512,
1265519,
1265589,
1265689,
1267064,
1271666,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Envenenamiento"] = {
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
},
["Destello maligno"] = {
1265511,
},
["Esfera de permaescarcha"] = {
1265517,
},
["Asistir invocación"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Consejo ingenioso"] = {
1265528,
},
["Recoger esencia"] = {
1265533,
1265535,
1267126,
1267135,
},
["[DNT] Add Checker"] = {
1265536,
},
["Llamarada de pico"] = {
1265539,
},
["Heridas penumbrosas"] = {
1265540,
},
["Miseria interminable"] = {
1265543,
},
["Acometida de depredador"] = {
1265544,
},
["Regresar a Lunargenta"] = {
1265546,
},
["Fervor de la sangre"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Sacar a la luz"] = {
1265549,
1265595,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Alma sometida"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Coraje de tomarreliquias"] = {
1265565,
},
["Un alma inquieta"] = {
1265566,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["Recoger semblante de Akil'zon, loa de la victoria"] = {
1265622,
},
["Fuegos fatuos"] = {
1265624,
1265885,
},
["Elegido de los Razaescarcha"] = {
1265630,
1265632,
1265633,
1265635,
1265637,
1265639,
1265640,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Monólogo impactante"] = {
1265644,
},
["Potenciando altar"] = {
1265648,
1266357,
1277676,
},
["Energizante de alquimista artesano"] = {
1265667,
},
["Energizante de artesano herrero"] = {
1265668,
},
["Energizante de artesano encantador"] = {
1265669,
},
["Energizante de artesano ingeniero"] = {
1265670,
},
["Energizante de artesano joyero"] = {
1265671,
},
["Energizante de artesano peletero"] = {
1265672,
},
["Energizante de artesano escriba"] = {
1265673,
},
["Energizante de artesano sastre"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["Saliendo del ritual"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Pasorraíz"] = {
1265764,
},
["Brasas de Nihilam"] = {
1265770,
1265772,
1265774,
},
["Una luz aflora en el jardín"] = {
1265773,
},
["Ojos de Antenorian"] = {
1265777,
},
["Saliendo del sitio de ritual"] = {
1265782,
},
["Edicto del sagrario: matar"] = {
1265783,
},
["Halcón zancudo luciente"] = {
1265784,
},
["Halcón zancudo esmeralda"] = {
1265785,
},
["Llave esqueleto thalassiana"] = {
1265786,
1265906,
},
["Golpes implacables"] = {
1265787,
1265794,
1265795,
1310754,
1310755,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Añublo de debilidad"] = {
1265799,
1271748,
1271798,
1271803,
},
["Acero templado"] = {
1265800,
},
["Viajero frecuente"] = {
1265801,
1271712,
},
["Estrellas destrozadoras"] = {
1265802,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Pluma umbría"] = {
1265805,
1265808,
1265809,
},
["Beneficiario infernal"] = {
1265810,
1272114,
},
["Boca abyecta"] = {
1265813,
1307124,
},
["Energizante de artesano herborista"] = {
1265814,
},
["Energizante de artesano minero"] = {
1265815,
},
["Espiral mortal mejorada"] = {
1265816,
},
["Energizante de artesano desollador"] = {
1265817,
},
["Bestia vengativa"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["Andanada estelar"] = {
1265826,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arterias arcanas"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Potenciar altar"] = {
1265853,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Determinación gélida"] = {
1265859,
1289932,
},
["Hambre frígida"] = {
1265860,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Barrido azur"] = {
1265867,
1265871,
1265872,
1279796,
},
["Infusión de peste"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Eco de Sargeras"] = {
1265884,
1277879,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Suspender demonio"] = {
1265900,
},
["Puños mágicos"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Golpe de bribón"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Espíritu reclamado"] = {
1265928,
1266350,
},
["Espíritu despellejado"] = {
1265929,
},
["Balas ocultas"] = {
1265931,
},
["[DNT] Combine"] = {
1265934,
},
["Encantar señuelo"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Visión de Nihilam"] = {
1265939,
},
["Entropía abisal"] = {
1265941,
},
["Andar floreciente"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Que reine el terror"] = {
1265949,
},
["Estandarte de conocimiento"] = {
1265951,
},
["Espíritus enfurecidos"] = {
1265958,
1265962,
1266022,
1266023,
1266027,
},
["¡Montar o morir!"] = {
1265959,
},
["¡Reacciona!"] = {
1265965,
},
["Despertar al anciano del conocimiento"] = {
1265966,
},
["Señuelo encantado"] = {
1265967,
},
["Recuerdo distorsionado"] = {
1265969,
},
["Echar ingredientes"] = {
1265970,
1265972,
},
["Armamentos profanos"] = {
1265971,
},
["Machaque de Nalorakk"] = {
1265974,
1266053,
1266054,
},
["Represalia encantada"] = {
1265976,
},
["Colapso de agujero"] = {
1265978,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Open L'ura's Door Conversation V2"] = {
1265988,
},
["Tótem vudú revitalizante"] = {
1265990,
},
["Pozo de esencia"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Succionar Vacío"] = {
1265999,
1266000,
},
["Sinfonía de la noche eterna"] = {
1266003,
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["Enredo de espinas"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Enjambre de polillas de Aln"] = {
1266020,
1266025,
1266038,
1266074,
1266342,
1269347,
},
["Portal oscuro"] = {
1266028,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["Colocar núcleo de vermis vil"] = {
1266040,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Infundir magia vil"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Acechar y atacar"] = {
1266069,
},
["Raíz de guerra destruida"] = {
1266071,
},
["Modificadores de sanación"] = {
1266076,
},
["Zancarboleda bebé"] = {
1266080,
},
["Engendrando brote bélico"] = {
1266087,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["Tranquilizando..."] = {
1266098,
},
["Golpes de las sombras"] = {
1266104,
1292226,
1296035,
1296051,
1296056,
1296057,
},
["Astro, el Dragón afortunado"] = {
1266115,
},
["Portal de desplazamiento"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["Arrebato blindado"] = {
1266125,
},
["Orden de medianoche"] = {
1266126,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Velocidad regenerativa"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Veneno de vulnerabilidad"] = {
1266142,
},
["Cuchillada oportuna"] = {
1266143,
1280041,
},
["Tomar sopa (SIN SONIDO)"] = {
1266144,
},
["Gomi, el vermis brillante"] = {
1266148,
},
["Maldición de inevitabilidad"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Despertando al anciano de la guerra"] = {
1266161,
},
["Rendirse a la guerra"] = {
1266172,
1275807,
1275808,
1277229,
},
["Rendirse a la llama"] = {
1266173,
1275820,
1275821,
1277224,
1284720,
},
["Rendirse a la victoria"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolín"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Lince"] = {
1266197,
},
["Auxiliares de batalla"] = {
1266206,
1266215,
1266239,
},
["Recoger biblioteca de Valdrakken"] = {
1266209,
},
["Dracosangre de Gladiador venenoso"] = {
1266211,
},
["Llamado del crepúsculo"] = {
1266213,
},
["Evolución forzada"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["Brotes de floraluz"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["Bastón de mago falso"] = {
1266234,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Cosmetic - Counterfeit Staff Spawn"] = {
1266237,
},
["Explosión de cargamento"] = {
1266241,
1266250,
1269261,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Mostachosol desplazado"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Florecido"] = {
1266247,
},
["Tortuga de batalla carmesí salvaje"] = {
1266248,
},
["Gravedad debilitada"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Guja del cielo"] = {
1266257,
1266591,
1266592,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Despertando al anciano protector"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["¿Embrujado?"] = {
1266270,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Rabia concentrada"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Inspiración fanática"] = {
1266299,
1266300,
},
["Chillando"] = {
1266305,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["Fuego curativo"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Asalto feroz"] = {
1266319,
1266321,
},
["Espinas repelentes"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Sin remordimientos"] = {
1266328,
},
["Mutilador de almas"] = {
1266330,
},
["Descarga de Vacío resonante"] = {
1266333,
1266338,
1266341,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Reclamar espíritus"] = {
1266337,
1266848,
},
["Desgarro de talón"] = {
1266343,
},
["Mazo fúngico"] = {
1266347,
},
["Bobinas de singularidad"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Águila"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Vientos de los loa"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Cazacráneos"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Fingir muerte permanente (Desaturar, Disolución necrótica)"] = {
1266393,
},
["Texto sagrado"] = {
1266394,
},
["Libro de leyes de Anasterian"] = {
1266400,
1266410,
},
["Quemadura del Vacío"] = {
1266404,
1266413,
},
["Anular juramento"] = {
1266405,
},
["El tiempo vuela"] = {
1266406,
1266411,
1266414,
1266415,
1266528,
1277281,
1277283,
1277286,
1277291,
},
["Ignición de texto"] = {
1266407,
},
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["Teletransporte desde la Torre de Entrenamiento Sigilo y Secuestro"] = {
1266422,
},
["Ver libro de leyes de Anasterian"] = {
1266423,
},
["Recoger montón de heno de granjero de Ventajo grande"] = {
1266426,
},
["Recoger montón de heno de granjero de Ventajo"] = {
1266427,
},
["Recoger montón de heno de granjero de Ventajo pequeño"] = {
1266428,
},
["Teletransporte a la Torre de Entrenamiento Sigilo y Secuestro"] = {
1266429,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Recoger semblante de Nalorakk, loa de la guerra"] = {
1266440,
},
["Recoger semblante de Halazzi, loa de la caza"] = {
1266441,
},
["Recoger semblante de Jan'alai, loa del fuego"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Nova Test - KM"] = {
1266444,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["Vacío desgarrador"] = {
1266449,
1266450,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["Presentar la corona"] = {
1266470,
},
["Lanza lateral"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["La invocación"] = {
1266489,
},
["Trampa de viento"] = {
1266491,
},
["Alas de cólera"] = {
1266493,
},
["Purga espiritual"] = {
1266496,
1266617,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Ojo de medianoche"] = {
1266505,
},
["Huevo"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["Catalizador"] = {
1266521,
1295818,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Quemaduras de los loa"] = {
1266523,
},
["Velocidad de depredador"] = {
1266524,
},
["Don de visión singular"] = {
1266536,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Surtido de depredador kaheti"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Anima a Ani... ¡de nuevo!"] = {
1266551,
},
["Bandeja con kebab de draco"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Bandeja de humano hambriento"] = {
1266560,
},
["Pila de dumplings de mushan"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
1266588,
},
["Fundir mente"] = {
1266566,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["Nulidispersión"] = {
1266570,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Anim Replace - Force Walk Var 1"] = {
1266577,
},
["Alatajo natonube"] = {
1266579,
},
["Recoger brasero de Elune"] = {
1266581,
},
["Recoger jaula de coleccionista del cártel"] = {
1266582,
},
["Recoger estantes de cantinero arathi"] = {
1266583,
},
["Recoger réplica del Tratado de los Muertos"] = {
1266585,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Linda, la afortunada"] = {
1266590,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Desvanecimiento del alma del mundo"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Quemaduras de Jan'alai"] = {
1266602,
},
["Danza de Puñal del Alba"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Serpiente alada"] = {
1266610,
},
["Agregando fragmentos"] = {
1266611,
},
["Sin bendición"] = {
1266612,
},
["Auxilio de Akil'zon"] = {
1266613,
},
["Conectar energía"] = {
1266614,
},
["Auxilio de Jan'alai"] = {
1266615,
},
["Tiene la daga"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["[DNT] Ping Child"] = {
1266639,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Núcleo de Tormentarion de Maella"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["Tomar alma"] = {
1266673,
},
["Alimentar ritual"] = {
1266674,
},
["Fish Missle"] = {
1266678,
},
["Espíritu olvidado"] = {
1266679,
1266688,
},
["Esencia de desdeñados de Aln"] = {
1266687,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Huevo de la Fuente del Sol"] = {
1266695,
1266795,
1266798,
1266807,
1266880,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Torturador sanguíneo"] = {
1266700,
},
["Manifestación de desdeñados de Aln"] = {
1266701,
},
["Rayatormenta unida al Vacío"] = {
1266702,
},
["Rayatormenta de laboratorio"] = {
1266703,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Restos fantasmales"] = {
1266706,
},
["Tutorial de señuelo encantado encontrado"] = {
1266707,
},
["Tutorial de señuelo encantado"] = {
1266708,
},
["Máscara ritual temible"] = {
1266709,
1266710,
1266730,
1266731,
},
["Desgarro reflejado"] = {
1266713,
1269218,
1269220,
1271955,
1271956,
1282791,
},
["Santuario silencioso"] = {
1266719,
1266720,
},
["Despejar cielos"] = {
1266721,
},
["Recoger pila de tesoros kóbold"] = {
1266725,
},
["Recoger tablilla rúnica maldraxxi"] = {
1266726,
},
["Recoger montón de basura gobcánica"] = {
1266727,
},
["Recoger brocha roja del Ventajo"] = {
1266728,
},
["Recoger parche de césped del Ventajo seco"] = {
1266729,
},
["Espiral de paso tranquilo"] = {
1266733,
},
["Oleada serena"] = {
1266734,
1266735,
},
["Regreso a la sala de espera (raíz)"] = {
1266737,
},
["Claridad vital"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Felicitaciones"] = {
1266755,
},
["Rugidos"] = {
1266759,
},
["Canción"] = {
1266760,
},
["Melancolía"] = {
1266761,
},
["Ayudante de botánica Frondoso"] = {
1266770,
},
["Espiritualmente agotado"] = {
1266775,
},
["Imaginario del Vacío"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Carroñeros del Vacío"] = {
1266796,
},
["A través de la vid vil"] = {
1266799,
},
["Iniquidad de Alzzin"] = {
1266803,
},
["Fruta del diablo"] = {
1266805,
},
["Succionar luz"] = {
1266808,
1266809,
1266810,
1266897,
},
["Clamaneblina"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Botín reutilizado"] = {
1266815,
1266817,
},
["Resistencia mortal"] = {
1266818,
},
["Notas mortales"] = {
1266819,
},
["Recolección de Luz"] = {
1266820,
1296952,
},
["Recolección de Vacío"] = {
1266823,
},
["Jabalí ampollacero"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Recoger tapete de la Alianza"] = {
1266832,
},
["Recoger tapete de la Horda"] = {
1266833,
},
["Esporiélago perturbado"] = {
1266834,
},
["Infusión vacioluz"] = {
1266839,
},
["Apresurar la fatalidad"] = {
1266843,
1266844,
},
["Maldición de Segalengua"] = {
1266846,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Abriendo con inquietud..."] = {
1266864,
1266867,
},
["Recoger puesto de mercado de los Descoronados"] = {
1266882,
},
["Sombras abrumadoras"] = {
1266883,
},
["Llamas de los loa"] = {
1266885,
1267031,
1267198,
1273042,
1273313,
1276197,
1276203,
},
["Recoger réplica en miniatura del Portal Oscuro"] = {
1266894,
},
["Quitando tesoros"] = {
1266895,
},
["Implosión estelar"] = {
1266898,
1266903,
},
["Cristales del alba"] = {
1266945,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["Bendición de posibilidades"] = {
1266962,
},
["Bendición crítica"] = {
1266965,
},
["Bendición de celeridad"] = {
1266966,
},
["Bendición de maestría"] = {
1266967,
},
["[DNT] Secret"] = {
1266968,
},
["Bendición de versatilidad"] = {
1266969,
},
["Favor de poder"] = {
1266972,
1279740,
1279753,
},
["Favor de potencia"] = {
1266974,
1279746,
},
["Restos de Llama de las Sombras"] = {
1266976,
},
["Favor de templanza"] = {
1266977,
1279741,
},
["Torturador tenebroso"] = {
1266980,
},
["Lanzamiento arcano"] = {
1266981,
},
["Grito fantasmal"] = {
1266989,
},
["Pseudocaparazón arbóreo"] = {
1266993,
},
["Andanada de reciclaje"] = {
1266994,
1266996,
1266999,
1267000,
},
["Pseudocaparazón repollo"] = {
1266997,
},
["Tentáculos explosivos"] = {
1267001,
1267013,
},
["Pseudocaparazón lavanda"] = {
1267002,
},
["Golpes con precisión"] = {
1267003,
},
["Pseudocaparazón acentuado"] = {
1267004,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["A las sombras"] = {
1267009,
1267012,
1267021,
},
["Conjunto: Equipo de batalla de celador de la tierra"] = {
1267011,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Tótem corretormenta"] = {
1267016,
1267068,
1267089,
1267093,
1267120,
1267745,
1267765,
},
["Bendición de Décimo"] = {
1267017,
},
["Dardo tranquilizante"] = {
1267019,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["Invocación de arboleda"] = {
1267029,
},
["Oscuridad inmovilizante"] = {
1267033,
},
["Bendición de vitalidad"] = {
1267036,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Bendición de entereza"] = {
1267038,
},
["Arsenal: Llave de saqueo perdida"] = {
1267040,
},
["Bendición carmesí"] = {
1267041,
1272710,
},
["Arsenal: Llave de saqueo encontrada"] = {
1267043,
},
["Impulso de fanático"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Bendición de centinela"] = {
1267055,
1267063,
1268669,
1272713,
},
["Conjunto: Druida de la llama de las sombras"] = {
1267056,
},
["[DNT] [No Visual]Murloc move to point 01"] = {
1267069,
},
["[DNT] [No Visual]Murloc move to point 02"] = {
1267072,
},
["[DNT] [No Visual]Murloc move to point 03"] = {
1267074,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] [No Visual]Murloc move to point 04"] = {
1267084,
},
["Guillotina del Vacío"] = {
1267085,
1267086,
1267087,
},
["Boquilla burbujeante"] = {
1267090,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Pigmento de tinte marrón"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Aliento de Jan'alai"] = {
1267123,
1269342,
1273039,
1273040,
1275803,
1275804,
1281692,
1281693,
1286857,
1288219,
1288314,
1306269,
1308728,
1308824,
1310951,
},
["Parásito de tamaño inusual"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Inspirar el espíritu"] = {
1267129,
},
["Espíritu inspirador"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Portazo"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
1267156,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Golpes necróticos"] = {
1267161,
1307112,
},
["Florespora"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["Umbra retorcida"] = {
1267178,
1267180,
1267181,
1267184,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Estilete tóxico"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Desenfreno de garra del Vacío"] = {
1267191,
1267195,
1267196,
},
["Gloria de la vanguardia"] = {
1267203,
1267211,
1267215,
1267228,
1269142,
1269175,
1307639,
},
["Cojera"] = {
1267205,
1267213,
1267226,
1300938,
},
["Ataque desde las alturas"] = {
1267206,
},
["Lanza abisal"] = {
1267207,
1268598,
1268646,
1268647,
},
["Dedos ágiles"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Expulsión de anguilas"] = {
1267217,
},
["Muro de caparazón"] = {
1267218,
},
["Esporiliano"] = {
1267219,
},
["Sensación de peligro"] = {
1267220,
},
["Anguila estridente"] = {
1267221,
},
["Rajadura de sombra"] = {
1267225,
1267227,
1268873,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Recoger candelabro de cristal draenei"] = {
1267636,
},
["Golpes reflejados"] = {
1267744,
1267816,
},
["Tentación más profunda"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Recoger alfombra cósmica ornamentada"] = {
1268653,
},
["Recoger alfombra de Telogrus frondosa"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Recoger piedra de falla"] = {
1268656,
},
["Recoger iluminante entrópico"] = {
1268657,
},
["Recoger agentes de preservación haranir"] = {
1268658,
},
["Disparo en ráfaga"] = {
1268660,
1269076,
1269078,
},
["Pigmento de tinte negro"] = {
1268662,
1269228,
},
["Renovación enfurecida"] = {
1268663,
},
["Proyector de pigmentos"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Barrida poderosa de pigmentos"] = {
1268668,
},
["Halo de centinela"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Bendición velada"] = {
1268677,
1268680,
1268681,
1268682,
1272711,
},
["Pozo tormentoso"] = {
1268684,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["Espori"] = {
1268686,
},
["Dómanus ominoso"] = {
1268687,
},
["Mordisquín"] = {
1268690,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["Trepah'zoide"] = {
1268693,
},
["Blitzy"] = {
1268696,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Ziorg'faron"] = {
1268698,
},
["Tormenta de polillas de Aln"] = {
1268699,
1268731,
1268741,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1279973,
1283713,
1283716,
1283717,
1283993,
},
["Auxilio de Zul'jarra"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Conejito embrujado"] = {
1268704,
},
["Llamado magistral"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Óculos diabólicos"] = {
1268709,
},
["Penumbra insidiosa"] = {
1268711,
},
["Ojos de la mente"] = {
1268716,
1269879,
},
["Estrella perdida"] = {
1268718,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["En peligro"] = {
1268749,
},
["Unitardo de kóbold con luz de vela rosa"] = {
1268750,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Unitardo de kóbold con luz de vela azul"] = {
1268755,
},
["Unitardo de kóbold con luz de vela marrón"] = {
1268756,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Unitardo de kóbold con luz de vela canela"] = {
1268764,
},
["Spirit Missile - Cosmetic"] = {
1268766,
},
["Pigmento de tinte blanco"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Atadura sombría"] = {
1268772,
},
["Champiñón rebotador"] = {
1268773,
},
["Plataforma de salto champiñón de bolsillo"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Canalizando fuerza"] = {
1268784,
},
["Detención de ovoxplosión"] = {
1268806,
},
["Elixir del emperador"] = {
1268807,
},
["Trizaolas goblin fantástico"] = {
1268809,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["[DNT] Egg Shell"] = {
1268816,
},
["Coalescencia neblinosa"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["Personalización eredar"] = {
1268825,
},
["Razas aliadas"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Conjunto: Galas de erudito dracónico prístino"] = {
1268831,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["Conjunto: Atuendo de sueño del invierno"] = {
1268835,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Repulsión del escudo del Vacío"] = {
1268837,
},
["Recoger alfombra de piel sin'dorei estampada"] = {
1268842,
},
["Recoger escoba embrujada"] = {
1268843,
},
["Recoger yunque de Lunargenta dorado"] = {
1268844,
},
["Recoger martillo de creador de obras maestras"] = {
1268845,
},
["Recoger hoguera armilar"] = {
1268846,
1280666,
},
["Recoger reloj de arena sin'dorei brillante"] = {
1268847,
},
["Recoger fuente de agua resplandeciente"] = {
1268848,
},
["Recoger colgadura de Lunargenta ornamental"] = {
1268849,
},
["Recoger colgadura de Lunargenta dorada"] = {
1268850,
},
["Recoger pico sin'dorei animado"] = {
1268851,
},
["Recoger martillo sin'dorei animado"] = {
1268852,
},
["Recoger yunque ren'dorei"] = {
1268853,
},
["Recoger armilar ren'dorei tenebrosa"] = {
1268855,
},
["Recoger tintero del Vacío oscuro"] = {
1268856,
},
["Recoger depósito de cenizas del Vacío cósmico"] = {
1268857,
},
["Recoger tomo flotante tocado por el Vacío"] = {
1268858,
},
["Recoger miraastros ren'dorei"] = {
1268859,
},
["Recoger mesa de los elfos del Vacío"] = {
1268860,
},
["Recoger mesa redonda de los elfos del Vacío"] = {
1268861,
},
["Recoger repositorio de envíos ren'dorei"] = {
1268862,
},
["Recoger arpa de fénix brillante"] = {
1268863,
},
["Recoger tomo vinculahechizos de magias thalassianas"] = {
1268864,
},
["Recoger lira sin'dorei enjoyada"] = {
1268865,
},
["Recoger tetera cósmica"] = {
1268866,
},
["Recoger cáliz cósmico"] = {
1268867,
},
["Ralentización mejorada"] = {
1268868,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["Desafiar al hado mejorado"] = {
1268881,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Conjunto: Espaldares de Tajoescama"] = {
1268883,
},
["Avaricia manifestada"] = {
1268884,
1269050,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Cuerpo compartido"] = {
1268889,
},
["Rastro del Vacío"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Recolectando suministros"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["Gólem arcano de surcabismos"] = {
1268919,
},
["Defensor arcano de Lunargenta"] = {
1268924,
},
["Guardián arcano élfico"] = {
1268926,
},
["Pilar del Vacío"] = {
1268928,
},
["Artes ancestrales"] = {
1268932,
1268936,
1268939,
1269163,
1269579,
1269584,
1269592,
},
["Chirrido cósmico"] = {
1268948,
1270341,
},
["Ensamblaje arcanovacío"] = {
1268949,
},
["Deleite crepuscular"] = {
1268950,
},
["Crack Visual Aura"] = {
1268951,
},
["Abrazo crepuscular"] = {
1268956,
1268960,
},
["Recolección de suministros completada"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Pigmento de tinte azul"] = {
1268984,
1269226,
},
["Pigmento de tinte verde"] = {
1268985,
1269230,
},
["Pigmento de tinte amarillo"] = {
1268989,
1269234,
},
["Conjunto: Guardahombros de piedragón"] = {
1268990,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["Pigmento de tinte naranja"] = {
1268993,
1269233,
},
["Alimento del Vacío"] = {
1268996,
},
["Pigmento de tinte rojo"] = {
1268998,
1269229,
},
["Pigmento de tinte verde azulado"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["Bolsa sin fondo de cadenas cantovacío"] = {
1269001,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Viaje a la Isla de Colmillos"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Entrando en las llamas"] = {
1269007,
},
["Recoger mesa haranir simple"] = {
1269008,
},
["Recoger fogata llamarraíz"] = {
1269009,
},
["Recoger cojín del salón de Lunargenta lujoso"] = {
1269010,
},
["Recoger cama de Lunargenta de peluche"] = {
1269011,
},
["Recoger almohada de Lunargenta chic"] = {
1269012,
},
["Recoger estante sin'dorei casero"] = {
1269013,
},
["Recoger estantes de pared caseros"] = {
1269014,
},
["Recoger libro dorado de Canción Eterna"] = {
1269015,
},
["Recoger pergamino sin'dorei abierto"] = {
1269016,
},
["Recoger cortinas de Lunargenta"] = {
1269018,
},
["Recoger alfombra haranir cosida"] = {
1269019,
},
["Recoger pergamino colgante salvaje"] = {
1269020,
},
["Recoger orbe de distorsión ren'dorei"] = {
1269021,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug01.m2"] = {
1269022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire01.m2"] = {
1269023,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire_Unlit01.m2"] = {
1269024,
},
["Recoger forja de energía abrasadora"] = {
1269025,
},
["Recoger trono de los elfos del Vacío"] = {
1269026,
},
["Recoger taburete de los elfos del Vacío"] = {
1269027,
},
["Recoger farol flotante de los elfos del Vacío"] = {
1269028,
},
["Recoger pedestal de ritual arremolinado"] = {
1269029,
},
["Recoger alforja de zancavacío"] = {
1269030,
},
["Recoger tonel ren'dorei sólido"] = {
1269031,
},
["Recoger réplica de mural haranir"] = {
1269032,
},
["Recoger piedra rúnica de Harandar"] = {
1269033,
},
["Recoger pluma de fénix sin'dorei"] = {
1269034,
},
["Recoger pluma de compositor vivaz"] = {
1269035,
},
["Recoger marco de fabricación ren'dorei"] = {
1269036,
},
["Recoger proyector de Vacío ren'dorei"] = {
1269037,
},
["Regurgitar crías"] = {
1269038,
1269040,
},
["Armamentos infundidos por el Vacío"] = {
1269041,
},
["Alma demoníaca manifestada"] = {
1269042,
},
["Recoger réplica de forja de la Montaña Rugiente"] = {
1269043,
},
["Kit \"Forestal arcano\""] = {
1269046,
},
["Estofado vilrama abundante"] = {
1269056,
1269118,
},
["Pigmento de tinte púrpura"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["La bendición de una segunda oportunidad"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
1269114,
},
["[DNT] Notes Aura"] = {
1269116,
},
["Recoger habitación RoomName"] = {
1269117,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["Recoger estilo de pared HouseTheme"] = {
1269124,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["Garfas venenosas"] = {
1269136,
},
["Recoger material de pared RoomComponentTexture"] = {
1269149,
},
["Relajado"] = {
1269152,
1269167,
1269168,
1269170,
1269171,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["Resentimiento natural"] = {
1269158,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["Gasterópodo"] = {
1269181,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Sin cambio de forma"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["Zambullida abisal"] = {
1269190,
1269193,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["Recoger lámpara flotante kyriana"] = {
1269200,
},
["Recoger guía completa de envolturas k'areshi, vol. 11"] = {
1269201,
},
["Recoger proyector de holocristal k'areshi"] = {
1269202,
},
["Recoger quemador de incienso k'areshi"] = {
1269203,
},
["Recoger escama de juramento"] = {
1269204,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Quest Campaign Turn in Bang"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Bálsamo de raíces"] = {
1269219,
},
["Toque demoníaco"] = {
1269221,
},
["Recoger ExteriorComponent"] = {
1269237,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Mordevid sañosa"] = {
1269273,
},
["Pasos viles"] = {
1269276,
1269284,
},
["Mordevid feroz"] = {
1269277,
},
["Mordevid sangrienta"] = {
1269279,
},
["Mordevid salvaje"] = {
1269280,
},
["Un Vacío de curiosidad constante"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["Golpes potenciados"] = {
1269300,
},
["[DNT] Light Orb"] = {
1269303,
},
["Maestro de la guerra"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Rabioso arrasador"] = {
1269308,
1269309,
1269310,
},
["Reanimar víctimas"] = {
1269317,
1269318,
1269319,
},
["Kit \"Salto disipador\""] = {
1269320,
},
["Kit \"Veloz"] = {
1269321,
},
["Kit \"Campo nulificador\""] = {
1269324,
},
["Kit \"Zancafallas\""] = {
1269326,
},
["Kit \"Centinela de relojería\""] = {
1269328,
},
["[DNT] Glow"] = {
1269329,
},
["Kit \"Sigilo\""] = {
1269331,
},
["Mandrágora gruñona"] = {
1269346,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Mandrágora rechoncha"] = {
1269350,
},
["Mandrágora adormilada"] = {
1269356,
1300722,
},
["Protección de Zul'jan"] = {
1269357,
},
["Mandrágora chillona"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Camino del vidente"] = {
1269364,
},
["Zarza empaladora"] = {
1269369,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["Espíritu de cazador"] = {
1269377,
},
["Fin del templo"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Cosmos destructor"] = {
1269397,
1269398,
1269399,
1269405,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["Interrogatorio nigromántico"] = {
1269407,
1279241,
1300856,
},
["Tenacidad de los shul'ka"] = {
1269409,
},
["Poderío de la ofensiva de la Fuente del Sol"] = {
1269410,
},
["Estandarte santificado"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Invocar élite del Vacío"] = {
1269415,
},
["Habilidad en pesca"] = {
1269417,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["Recoger lámpara de Telogrus pequeña"] = {
1269419,
},
["Recoger banco de bronce cómodo"] = {
1269420,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["Enrutamiento inventivo"] = {
1269426,
},
["Colector de fabricación múltiple"] = {
1269427,
},
["Identidad ingeniosa"] = {
1269429,
},
["Perforación de colmillo"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["Nigromancia reciente"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["Traición repentina"] = {
1269442,
},
["Raíces estranguladoras"] = {
1269443,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["Registro de artesano"] = {
1269450,
},
["Manualidad útil de mentor"] = {
1269451,
},
["Estrella de oro de la Sociedad de Artesanos"] = {
1269452,
},
["Brotesedal hilado"] = {
1269453,
},
["Brotesedal débil"] = {
1269454,
},
["Brotesedal de pescador"] = {
1269455,
},
["Sedalumbrante hilado"] = {
1269458,
},
["Sedalumbrante débil"] = {
1269459,
},
["Sedalumbrante de pescador"] = {
1269460,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Gran sedal de pescador de Midnight"] = {
1269472,
1269474,
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Canalizar: Haz necrótico al objetivo"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Apaleada"] = {
1269486,
},
["Agua azul, cielo azul"] = {
1269487,
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Tótem de Cima del Trueno"] = {
1269495,
},
["Candelabro de cristal draenei"] = {
1269496,
},
["Tótem ahuyentador de la tribu Avalancha"] = {
1269499,
},
["Cerca orca"] = {
1269500,
},
["Poste de cerca orco"] = {
1269501,
},
["Lámpara flotante kyriana"] = {
1269502,
},
["Tablilla rúnica maldraxxi"] = {
1269504,
},
["Poción verde gilneana"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Llamado de las almas perdidas"] = {
1269512,
},
["Trampa congelante masiva"] = {
1269519,
1269520,
},
["Mapa gilneano"] = {
1269534,
},
["Mini estrellópodo"] = {
1269535,
},
["Buzón gilneano"] = {
1269540,
},
["Mejora \"Metamorfosis mayor\""] = {
1269541,
},
["Mejora \"Crear señuelo"] = {
1269542,
},
["Mejora \"Pulso excentrimágico"] = {
1269543,
},
["Esuritus"] = {
1269547,
},
["Mosaico crepuscular escamado"] = {
1269550,
},
["Hipoveloz X6000"] = {
1269556,
},
["Recoger poste brillante del consorcio"] = {
1269559,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer01.m2"] = {
1269564,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer02.m2"] = {
1269566,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Lynx01.m2"] = {
1269567,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Eagle01.m2"] = {
1269569,
},
["Recoger yunque de Harandar"] = {
1269570,
},
["Recoger narguile tazaveshi"] = {
1269571,
},
["Molienda de Midnight"] = {
1269575,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Flema volátil"] = {
1269591,
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Flemocalipsis"] = {
1269597,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Recoger estandarte de la Vanguardia andrajoso"] = {
1269607,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Esculpiendo"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1279711,
1306484,
1306485,
1309606,
},
["Guardián salvaje"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["Recoger silla de madera tallada"] = {
1269615,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["Rufus"] = {
1269627,
},
["Orbe de entropía"] = {
1269631,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Óculos demoníacos"] = {
1269643,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Poción ritual"] = {
1269646,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Recoger grímpola haranir"] = {
1269681,
},
["Recoger resguardo del shul'ka"] = {
1269683,
},
["Recoger parche de hierba de Cuenca Xilobruma"] = {
1269684,
},
["Recoger plancha de hierba de Cuenca Xilobruma"] = {
1269685,
},
["Recoger parche de hierba de Punto del Fundador"] = {
1269686,
},
["Recoger plancha de hierba de Punto del Fundador"] = {
1269687,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["Recoger prensa de vino sólida"] = {
1269689,
},
["Recoger barricada de camorrista"] = {
1269690,
},
["Recoger brasero místico de maestro oscuro"] = {
1269691,
},
["Recoger rollo de cuerda retorcido"] = {
1269693,
},
["Recoger red de pesca del Ventajo"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Recoger biblioteca alta y magnífica"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Recoger flor del alba colgante"] = {
1269698,
},
["Recoger réplica de Resguardo de Wey'nan"] = {
1269699,
},
["Recoger cama reclinada haranir"] = {
1269700,
},
["Recoger farol floreciente de Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Recoger réplica de la raíz del mundo"] = {
1269703,
},
["Recoger farola lumirraíz"] = {
1269704,
},
["Recoger barril de energía del consorcio"] = {
1269705,
},
["Recoger barril de energía del consorcio vacío"] = {
1269706,
},
["Recoger recolector de energía del consorcio"] = {
1269708,
},
["Recoger cajón de energía del consorcio"] = {
1269709,
},
["Recoger cajón de energía del consorcio vacío"] = {
1269710,
},
["Recoger estandarte de energía del consorcio"] = {
1269711,
},
["Recoger poste de luz ren'dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Recoger peluche de león amado"] = {
1269715,
},
["Recoger peluche de lobo amado"] = {
1269716,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Fuente de línea ley"] = {
1269766,
},
["Pulso de línea ley"] = {
1269768,
},
["Rotar interconexión"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Deshaciéndose"] = {
1269773,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Embestida del terror"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["Alivio abundante"] = {
1269881,
},
["Mirada diabólica"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["Luma"] = {
1269889,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["Agregar aparición de sigilo"] = {
1269895,
},
["Esencia maliciosa"] = {
1269897,
},
["Plancha podrida"] = {
1269898,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Recoger aplique vidbrillo de Harandar"] = {
1269938,
},
["Marcador de anomalías"] = {
1269939,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["Recoger farola vidbrillo de Harandar"] = {
1269943,
},
["Recoger farol vidbrillo de Harandar"] = {
1269944,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Recoger expositor de armas de Lunargenta"] = {
1269951,
},
["Recoger camino de Lunargenta carmesí"] = {
1269953,
},
["Tehd Summon Spell"] = {
1269954,
},
["Recoger alfombrilla de Canción Eterna ciruela"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Toque de color de creador de mitos"] = {
1269961,
},
["Recoger copa dorada de Canción Eterna"] = {
1269963,
},
["Recoger cojín cómodo de Errante"] = {
1269964,
},
["Cepillo de creador de mitos"] = {
1269965,
},
["Recoger guardarropas de luximadera dorado"] = {
1269968,
},
["Soplos de Akil'zon"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Recoger cortinado azul cielo dorado"] = {
1269974,
},
["Arrepentimiento persistente"] = {
1269976,
1269977,
},
["Puente de huesos"] = {
1269980,
1270093,
},
["Recoger maceta flotante delicada"] = {
1269989,
},
["Buscanulidades"] = {
1269990,
1271138,
},
["Pacto de agotamiento"] = {
1269991,
},
["Recoger espejo iluminado por el sol"] = {
1270008,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Yugo del cosmos"] = {
1270011,
1270013,
},
["Pacto de lenguas"] = {
1270032,
},
["Impacto vorpal"] = {
1270033,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["La barrera se desploma"] = {
1270063,
},
["Zarzas sañosas"] = {
1270065,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Conjunto: Armadura de tela de Aspirante galáctico"] = {
1270075,
},
["Derrame de Vacío"] = {
1270077,
1270078,
1270082,
1270084,
},
["Ola de choque reveladora"] = {
1270088,
},
["Conjunto: Armadura de cuero de Aspirante galáctico"] = {
1270090,
},
["Conjunto: Armadura de malla de Aspirante galáctico"] = {
1270091,
},
["Conjunto: Armadura de placas de Aspirante galáctico"] = {
1270092,
},
["Caída lenta de Umbric"] = {
1270095,
},
["Asistencia de Liadrin"] = {
1270096,
1270097,
},
["Arsenal: Armas de Aspirante galáctico"] = {
1270100,
},
["Moneda de deseos"] = {
1270101,
1270103,
},
["Conjunto: Armadura de tela de Belicista galáctico"] = {
1270109,
},
["Conjunto: Armadura de cuero de Belicista galáctico"] = {
1270110,
},
["Conjunto: Armadura de malla de Belicista galáctico"] = {
1270111,
},
["Conjunto: Armadura de placas de Belicista galáctico"] = {
1270112,
},
["Arsenal: Armas de Belicista galáctico"] = {
1270113,
},
["Portal al peligro"] = {
1270126,
},
["Recoger gran mesa de luximadera"] = {
1270129,
},
["Recoger mesa de luximadera ornamentada"] = {
1270130,
},
["Recoger estante de magíster"] = {
1270131,
},
["Recoger estantes de curiosidades de Lunargenta"] = {
1270132,
},
["Recoger estante de pináculo flotante"] = {
1270133,
},
["Recoger biblioteca giratoria sin'dorei"] = {
1270134,
},
["Recoger archivos de Lunargenta giratorios"] = {
1270135,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd02.m2"] = {
1270136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent01.m2"] = {
1270137,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd03.m2"] = {
1270138,
},
["Recoger mesa larga ilícita"] = {
1270139,
},
["Recoger grrgle canela suavecito"] = {
1270140,
},
["Recoger cajón de los elfos del Vacío sólido"] = {
1270141,
},
["Recoger grrgle espuma de mar suavecito"] = {
1270142,
},
["Recoger grrgle azafrán suavecito"] = {
1270143,
},
["Recoger grrgle salvia suavecito"] = {
1270144,
},
["Fuente enigmática"] = {
1270149,
},
["Proyectiles de fuente enigmática"] = {
1270150,
},
["Invocación de fuente enigmática"] = {
1270151,
},
["Chispa arcana inestable"] = {
1270166,
1285713,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Estado durmiente"] = {
1270180,
},
["Preferencia de Azeroth"] = {
1270181,
},
["Vínculo crepuscular"] = {
1270189,
},
["Tehd & Marius Wrap Up"] = {
1270192,
},
["Adorno de protector kaldorei"] = {
1270193,
},
["Misión de Alto del Asesino"] = {
1270194,
},
["Recoger habitación cuadrada mediana"] = {
1270196,
},
["Recoger habitación octogonal grande"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["Rabia primigenia"] = {
1270241,
},
["Réplica ingeniosa"] = {
1270244,
},
["Invocar chispa arcana"] = {
1270247,
1285716,
},
["Pinchazo salvaje"] = {
1270248,
},
["Reactivar orbe"] = {
1270251,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Parálisis incapacitante"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Corte ocular"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Reanimar muertos"] = {
1270281,
1270282,
1270283,
},
["Celda elegida por función"] = {
1270285,
},
["Misdirection Missile by Function"] = {
1270286,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["Divisón del Vacío"] = {
1270290,
},
["Marca mística"] = {
1270294,
},
["Misdirection Missile 01"] = {
1270295,
},
["Misdirection Missile 02"] = {
1270296,
},
["Misdirection Missile 03"] = {
1270297,
},
["Dispositivo de reclamación"] = {
1270298,
},
["Misdirection Missile 04"] = {
1270299,
},
["Misdirection Missile 05"] = {
1270300,
},
["Misdirection Missile 06"] = {
1270301,
},
["Misdirection Missile 07"] = {
1270302,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["Misdirection Missile 08"] = {
1270304,
},
["Misdirection Missile 09"] = {
1270305,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Legado de la Isla Errante"] = {
1270310,
},
["Volver de casa"] = {
1270311,
},
["Flema del Vacío"] = {
1270314,
},
["Cell Chosen 01"] = {
1270316,
},
["Cell Chosen 02"] = {
1270317,
},
["Cell Chosen 03"] = {
1270318,
},
["Cell Chosen 04"] = {
1270319,
},
["Cell Chosen 05"] = {
1270320,
},
["Cell Chosen 06"] = {
1270322,
},
["Cell Chosen 07"] = {
1270323,
},
["Cell Chosen 08"] = {
1270324,
},
["Cell Chosen 09"] = {
1270326,
},
["Encantamiento menor de monedas"] = {
1270333,
},
["Celda de maná volátil modificada"] = {
1270337,
},
["Personalización de forestal oscuro"] = {
1270347,
},
["Ropajes de Campeón de los Renegados"] = {
1270348,
},
["Imbuimientos instintivos"] = {
1270350,
},
["Legado de los Lanza Negra"] = {
1270355,
},
["Orbe de sellado"] = {
1270357,
1270391,
1270392,
1270393,
},
["Recoger árbol de flores de primavera"] = {
1270358,
},
["Recoger estanque de árbol de flores de primavera"] = {
1270359,
},
["Recoger grrgle lavanda suavecito"] = {
1270360,
},
["Recoger grrgle rosa suavecito"] = {
1270361,
},
["Recoger grrgle de color oro suavecito"] = {
1270362,
},
["Recoger grrgle lima suavecito"] = {
1270363,
},
["Recoger grrgle naranja suavecito"] = {
1270364,
},
["Recoger grrgle cerúleo suavecito"] = {
1270365,
},
["Recoger grrgle azul Alianza suavecito"] = {
1270366,
},
["Recoger grrgle rojo Horda suavecito"] = {
1270367,
},
["Recoger grrgle púrpura suavecito"] = {
1270368,
},
["Recoger grrgle verde suavecito"] = {
1270369,
},
["Recoger grrgle rojo suavecito"] = {
1270370,
},
["Recoger grrgle azul suavecito"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Recoger caldero haranir burbujeante"] = {
1270377,
},
["Recoger cajón de almacenamiento amani"] = {
1270378,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Recoger cajón de mimbre amani"] = {
1270380,
},
["Recoger cesta amani simple"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Recoger cesta amani con cuerda"] = {
1270383,
},
["Recoger canasta de ofrendas amani desgastada"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Ozono perturbador"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["Hoja incomparable"] = {
1270413,
1270414,
1270416,
},
["Colección de \"tintas\" del Vacío de Leona"] = {
1270423,
},
["Colección de vitalidad del Vacío"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["Corrupción arterial"] = {
1270430,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Furia liberada"] = {
1270444,
1270448,
1270449,
1270476,
},
["Recoger botella encorchada de misterio líquido"] = {
1270445,
},
["Influencia ancestral"] = {
1270446,
},
["Hablavientos"] = {
1270447,
},
["Conocimiento místico"] = {
1270450,
1270453,
},
["Púas de piedra"] = {
1270454,
1270455,
1270456,
1270457,
1270468,
1270471,
1270813,
1285030,
1305950,
1321488,
1321843,
1321844,
1321847,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Brasero místico de maestro oscuro"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["La poción mas fuerte"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["Marca de las sombras"] = {
1270497,
1270509,
1270513,
1270515,
1270516,
1271655,
1271660,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["Reacción alquímica"] = {
1270506,
1270525,
1270526,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Suplicar a espíritu"] = {
1270510,
},
["Traje de múrloc de repuesto"] = {
1270517,
},
["Edredón volador cómodo y suave"] = {
1270520,
},
["Edredón volador cómodo y áspero"] = {
1270521,
},
["Edredón volador cómodo de Bel'ameth"] = {
1270522,
},
["Edredón volador cómodo de Lunargenta"] = {
1270523,
},
["Fango alquímico"] = {
1270524,
},
["Sombra vengativa"] = {
1270541,
1270542,
},
["Colocando tributo"] = {
1270545,
},
["Ira incontenible"] = {
1270547,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Willie"] = {
1270553,
},
["Estallido de estofado"] = {
1270555,
},
["¡Cúbrete!"] = {
1270561,
},
["Maleficio tóxico"] = {
1270562,
},
["Marca vengativa"] = {
1270564,
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Consumo controlado"] = {
1270580,
1270582,
},
["Post Quest [DNT]"] = {
1270581,
},
["Protección de naaru"] = {
1270583,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["Custodio paciente"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["Engendrar bola"] = {
1270603,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Nova de llamas"] = {
1270618,
1270620,
1282007,
1282011,
1286398,
},
["Té tranquilo"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket06.m2"] = {
1270624,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Weaponrack01.m2"] = {
1270625,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WeaponrackEmpty01.m2"] = {
1270626,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue04.M2"] = {
1270627,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent02.m2"] = {
1270628,
},
["Recoger baúl de los elfos del Vacío sólido"] = {
1270629,
},
["Desviador rebosante"] = {
1270634,
},
["Llevar espejo"] = {
1270637,
1270639,
1270640,
},
["Contrabando vil"] = {
1270638,
},
["Pedir entrega de pescado"] = {
1270649,
},
["Conjunto: Atuendo proliferante"] = {
1270653,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Entregar pescado"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Conjunto: Ropa oseorrevestida"] = {
1270664,
},
["Brillo de espejo"] = {
1270665,
},
["Restricción de jaula"] = {
1270668,
},
["Conjunto: Traje de musgo anciano"] = {
1270669,
},
["Conjunto: Armadura de espinas desenfrenada"] = {
1270670,
},
["Arsenal: Armamentos de las Tierraíces"] = {
1270671,
},
["Cloroceronte vivaz"] = {
1270673,
},
["Cloroceronte vívido"] = {
1270675,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Recoger teja de techador del Ventajo"] = {
1270683,
},
["Recoger pila de tejas de techador del Ventajo"] = {
1270684,
},
["Recoger montón de heno pequeño"] = {
1270685,
},
["Recoger grúa de construcción del Ventajo"] = {
1270686,
},
["Matar pasajero 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Pacto de los nathrezim"] = {
1270690,
},
["Pacto de los sátiros"] = {
1270691,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Barrera deforme"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Avaricia de Sanguino"] = {
1270701,
},
["Conclusión acelerada"] = {
1270710,
1270843,
1270846,
},
["Euforia violenta"] = {
1270717,
1270731,
},
["Enfoque letal"] = {
1270718,
},
["Recoger yunque amani"] = {
1270720,
},
["Recoger banco de trabajo de maestro de forja amani"] = {
1270721,
1306490,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Soltar espejo"] = {
1270732,
},
["Abriendo alijo del Corvento"] = {
1270733,
},
["Correa para mascotas sagrada"] = {
1270734,
},
["Agarre cósmico"] = {
1270735,
1270739,
1271457,
1271470,
1271471,
},
["Llave robada"] = {
1270736,
},
["Posiciones avanzadas"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Conformación venenosa"] = {
1270743,
1290345,
},
["Presa: Dificultad difícil"] = {
1270744,
},
["Presa: Dificultad pesadilla"] = {
1270745,
},
["Recoger forja amani"] = {
1270747,
},
["Recoger cráneo ritual amani con esmeraldas incrustadas"] = {
1270748,
},
["Recoger calavera aojadora cambiatamaño de Griftah"] = {
1270749,
},
["Recoger espejo campestre purificado"] = {
1270751,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WallLamp01.m2"] = {
1270752,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Table_Bar_Small01.m2"] = {
1270753,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Gazebo02.M2"] = {
1270754,
},
["Recoger alfombra de mascota preciada"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Recoger enrejado de madera sólido pequeño"] = {
1270758,
},
["Aullido aturdidor"] = {
1270764,
},
["Astucia de Astalor"] = {
1270768,
},
["Escudo de mando"] = {
1270776,
},
["Cascada corpórea"] = {
1270778,
1271378,
},
["Velovacío"] = {
1270779,
},
["Channel Necromancy [DNT]"] = {
1270780,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["Marca de lo salvaje del rey Mrgl-Mrgl"] = {
1270788,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Incrustajoyas radiante"] = {
1270804,
},
["Piedra de hogar de buscapresa"] = {
1270814,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["Descarga de inercia"] = {
1270819,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Robar hechizo mejorado"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Cronograma desactivado"] = {
1270833,
},
["Sillón del Incontinental bien iluminado"] = {
1270836,
},
["Fase 1 del cronograma"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Recoger habitación circular diurna"] = {
1270839,
1290139,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Confluencia de maná"] = {
1270845,
},
["Eliminar maldición mejorado"] = {
1270847,
},
["Vibras"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Pensamientos capturados"] = {
1270872,
},
["El Pacto de Plata llega a Lunargenta"] = {
1270874,
1270880,
},
["Soldado agraviado"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Detector de sentimientos Mk. 7"] = {
1270879,
},
["Espinas de veneno"] = {
1270882,
},
["Midnight: Final del viaje (temporada 1)"] = {
1270883,
},
["Expulsar veneno"] = {
1270885,
},
["Convergencia en colapso"] = {
1270887,
1270888,
1270908,
},
["Desmalezar"] = {
1270894,
},
["Enloquecido por envenenamiento"] = {
1270895,
1295657,
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Cacería eterna"] = {
1270898,
1270900,
1270901,
1271092,
},
["Comprobación de desmalezamiento"] = {
1270902,
},
["Paquete de crestalboradas de aventurero"] = {
1270905,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Cartera venerable de crestalboradas de veterano"] = {
1270910,
},
["Lanzamiento de El Pacto de Plata"] = {
1270911,
},
["Ayuda de Dak'zor"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Impacto arrasaestrellas"] = {
1270921,
1283590,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug03.m2"] = {
1270925,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug04.m2"] = {
1270926,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01.m2"] = {
1270927,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle01.m2"] = {
1270928,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch01.m2"] = {
1270929,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock01.m2"] = {
1270930,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock02.m2"] = {
1270931,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock03.m2"] = {
1270932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug05.m2"] = {
1270933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02.m2"] = {
1270934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch02.m2"] = {
1270935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch03.m2"] = {
1270936,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01_Unlit.M2"] = {
1270937,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02_Unlit.M2"] = {
1270938,
},
["Portal a la Arena Rajavacío"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["Defensa de puesto del Vacío"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Entregar arma"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["Ajuar de fuego solar"] = {
1270977,
},
["Divergencia crepuscular"] = {
1270980,
1270981,
1270982,
1270983,
},
["Temeridad de fuego solar"] = {
1270985,
1285051,
},
["Marcarse para opciones de acciones de Q04A"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["¡No retrocedan!"] = {
1270994,
},
["Marcarse para opciones de acciones de Q04B"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Baliza arcana"] = {
1271003,
},
["Engendrar enfocador de línea ley"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Buscar la liberación"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Recoger cofre fúngico"] = {
1271024,
},
["Recoger arca abundante de surcabismos"] = {
1271025,
},
["Recoger tabernáculo crepuscular"] = {
1271026,
},
["Abandonar forma de torturador"] = {
1271027,
},
["Recoger letrero de tienda de alquimista de Midnight"] = {
1271028,
},
["Recoger letrero de tienda de herrero de Midnight"] = {
1271029,
},
["Recoger letrero de tienda de cocinero de Midnight"] = {
1271030,
},
["Recoger letrero de tienda de encantador de Midnight"] = {
1271031,
},
["Recoger letrero de tienda de ingeniero de Midnight"] = {
1271032,
},
["Recoger letrero de tienda de pescador de Midnight"] = {
1271033,
},
["Recoger letrero de tienda de herborista de Midnight"] = {
1271034,
},
["Recoger letrero de tienda de escriba de Midnight"] = {
1271035,
},
["Recoger letrero de tienda de joyero de Midnight"] = {
1271036,
},
["Recoger letrero de tienda de peletero de Midnight"] = {
1271037,
},
["Recoger botín de guardanúcleos"] = {
1271038,
},
["Recoger relicario envuelto en raíces"] = {
1271039,
},
["Cielo unido al Vacío"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Launch Hakkar Delay"] = {
1271056,
},
["Comenzar Hakkar"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["Sobrecarga divina"] = {
1271077,
},
["Colisión explosiva"] = {
1271079,
1271080,
1271083,
},
["Infusión del Vacío 1"] = {
1271082,
},
["Infusión del Vacío 2"] = {
1271085,
},
["¿Capturado?"] = {
1271086,
},
["Infusión del Vacío 3"] = {
1271087,
},
["Infusión del Vacío 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Garras machacadoras"] = {
1271099,
},
["Acuerdo terráneo"] = {
1271104,
},
["Enfoque meditativo"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["Déjenmelo a mí: Nullaeus"] = {
1271114,
1284796,
},
["Rugido diminuto"] = {
1271121,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Haz ocular potenciado"] = {
1271144,
},
["Infestación fúngica"] = {
1271151,
},
["Gorro de rataraña"] = {
1271154,
1271156,
1271407,
1281351,
1285013,
},
["Brezo de espinas"] = {
1271158,
1271159,
1271160,
1271161,
1271307,
1271309,
},
["Zancada de raíces"] = {
1271162,
1285427,
1321053,
},
["Oleada real"] = {
1271168,
},
["Aturdimiento del Vacío"] = {
1271169,
},
["Aparición ensombrecida"] = {
1271172,
1271202,
1271208,
},
["Extenuación abrasadora"] = {
1271177,
1271335,
},
["Aparición de furibundo vaciofundido"] = {
1271184,
},
["Furibundo vaciofundido"] = {
1271189,
},
["Favor del ascendiente de agua"] = {
1271192,
},
["Atiborramiento de Vacío"] = {
1271193,
1271194,
1271197,
},
["Sangre rejuvenecedora"] = {
1271198,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Cascada estelar"] = {
1271206,
},
["Chirrido aislante"] = {
1271209,
1271210,
},
["Cadena cantovacío eterna"] = {
1271211,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Recoger alfombra redonda de Cenarion"] = {
1271214,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador galáctico"] = {
1271215,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador galáctico"] = {
1271216,
},
["Conjunto: Armadura para druidas de Gladiador galáctico"] = {
1271217,
},
["Conjunto: Armadura para evocadores de Gladiador galáctico"] = {
1271218,
},
["Conjunto: Armadura para cazadores de Gladiador galáctico"] = {
1271220,
},
["Recoger tapete de bienvenida"] = {
1271224,
},
["Conjunto: Armadura para magos de Gladiador galáctico"] = {
1271227,
},
["Conjunto: Armadura para monje de Gladiador galáctico"] = {
1271230,
},
["Generador de energía averiado"] = {
1271231,
},
["Conjunto: Armadura para paladines de Gladiador galáctico"] = {
1271232,
},
["Conjunto: Armadura para sacerdotes de Gladiador galáctico"] = {
1271235,
},
["Módulo protector descompuesto"] = {
1271237,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Conjunto: Armadura para pícaros de Gladiador galáctico"] = {
1271239,
},
["Unidad de reparación averiada"] = {
1271240,
},
["Conjunto: Armadura para chamanes de Gladiador galáctico"] = {
1271241,
},
["Iniciar logro"] = {
1271242,
},
["Conjunto: Armadura para brujos de Gladiador galáctico"] = {
1271243,
},
["Conjunto: Armadura para guerreros de Gladiador galáctico"] = {
1271244,
},
["Arsenal: Armas de Gladiador galáctico"] = {
1271245,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador galáctico de élite"] = {
1271246,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador galáctico de élite"] = {
1271247,
},
["Conjunto: Armadura para druidas de Gladiador galáctico de élite"] = {
1271248,
},
["Conjunto: Armadura para evocadores de Gladiador galáctico de élite"] = {
1271249,
},
["Conjunto: Armadura para cazadores de Gladiador galáctico de élite"] = {
1271250,
},
["Conjunto: Armadura para magos de Gladiador galáctico de élite"] = {
1271251,
},
["Conjunto: Armadura para monjes de Gladiador galáctico de élite"] = {
1271252,
},
["Conjunto: Armadura para paladines de Gladiador galáctico de élite"] = {
1271253,
},
["Conjunto: Armadura para sacerdotes de Gladiador galáctico de élite"] = {
1271254,
},
["Conjunto: Armadura para pícaros de Gladiador galáctico de élite"] = {
1271255,
},
["Conjunto: Armadura para chamanes de Gladiador galáctico de élite"] = {
1271256,
},
["Conjunto: Armadura para brujos de Gladiador galáctico de élite"] = {
1271257,
},
["Conjunto: Armadura para guerreros de Gladiador galáctico de élite"] = {
1271258,
},
["Arsenal: Armas de Gladiador galáctico de élite"] = {
1271259,
},
["Repulsión poderosa"] = {
1271260,
},
["Intensificación penumbral"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Polimorfia rápida: oveja"] = {
1271265,
},
["Hacer una pregunta (demora)"] = {
1271267,
},
["Recoger cofre kaldorei ancestral"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Recoger letrero de tienda de minero de Midnight"] = {
1271270,
},
["Recoger letrero de tienda de desollador de Midnight"] = {
1271271,
},
["Recoger letrero de tienda de sastre de Midnight"] = {
1271272,
},
["Recoger caja fuerte amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Recoger tabla de charcutería de Harandar"] = {
1271276,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike01.m2"] = {
1271278,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike02.m2"] = {
1271279,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd04.m2"] = {
1271281,
},
["Búsqueda hambrienta"] = {
1271283,
1291444,
1291458,
},
["Respuesta de sacerdote"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Respuesta de brujo + cazador de demonios"] = {
1271287,
},
["Reliquias de Atal'Aman"] = {
1271291,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Respuesta de paladín"] = {
1271295,
},
["Respuesta de evocador"] = {
1271296,
},
["Brebaje ritual"] = {
1271298,
1271300,
1271302,
},
["Llamado de agua"] = {
1271303,
},
["Enlistarse"] = {
1271304,
},
["Deleite lunar"] = {
1271305,
},
["Teletransporte al portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Regalo de Eternus: Protector"] = {
1271318,
},
["Baño de sangre primigenio"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["Regalo de Eternus: Asesino"] = {
1271324,
},
["Regalo de Eternus: Salvador"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Recoger huevo de fénix bendito"] = {
1271354,
},
["Marca del Vacío"] = {
1271355,
},
["[DNT] Wood Witch Cosmetic Channel"] = {
1271367,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercesión disponible"] = {
1271374,
},
["Obra maestra: baluarte"] = {
1271383,
},
["Resaltar Resurrección de batalla"] = {
1271390,
1271398,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Iniciar el viaje de Arator"] = {
1271406,
},
["Martillo del Vacío"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Faro abundante"] = {
1271425,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Obra maestra: arma"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["Conditioned Fighting Visual"] = {
1271448,
1271452,
1271462,
},
["Ahorcar guardia"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["Reflejo de radiancia"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Void Fog [DNT]"] = {
1271480,
},
["Recoger mapa de planificación de batalla de Cicatriz Aterradora"] = {
1271486,
},
["Recoger almohada haranir firme"] = {
1271488,
},
["Recoger almohada de cuero haranir mullida"] = {
1271489,
},
["Recoger manta cálida haranir"] = {
1271490,
},
["Recoger fungifalla iridiscente espeluznante"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Recoger jarro de almacenamiento sin'dorei"] = {
1271493,
},
["Recoger taburete de bloque de madera"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Recoger asador para cocinar de sumergidor"] = {
1271496,
},
["Recoger hamaca del bosque de Zul'Aman"] = {
1271497,
},
["Recoger barricada marcada por el Vacío galáctica"] = {
1271498,
},
["Recoger estantería de tres niveles de Zul'Aman"] = {
1271499,
},
["Recoger marco de trofeo amani"] = {
1271500,
},
["Recoger trofeo de animal amani de pared"] = {
1271501,
},
["Recoger soporte de armamento de Zul'Aman"] = {
1271502,
},
["Recoger forja floreciente"] = {
1271503,
},
["Recoger llamado de On'ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Recoger flecha silbante haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Recoger poste de vigilia dorado"] = {
1271509,
},
["Recoger farol de llama santificada"] = {
1271510,
},
["Exposición al núcleo"] = {
1271511,
},
["Recoger montículo de musgo de floraluz"] = {
1271512,
},
["Recoger comedero de aves rutaani"] = {
1271515,
},
["Recoger baño de aves rutaani"] = {
1271516,
},
["Recoger posadero de aves rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Recoger tótem ritual amani"] = {
1271519,
},
["Tiránico"] = {
1271524,
},
["Astucia de Xal'atath"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Quemar incienso"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Una extremidad a la vez"] = {
1271540,
},
["Medidor de aire - 5%"] = {
1271541,
1271542,
1271544,
},
["Incienso de resguardo"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["Espirhalcón vil"] = {
1271549,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Recoger techo de Durotar de casita de perro para amigo de cuatro patas"] = {
1271555,
},
["Recoger techo de Canción Eterna de casita de perro para amigo de cuatro patas"] = {
1271556,
},
["Recoger techo de Cañada Umbría de casita de perro para amigo de cuatro patas"] = {
1271558,
},
["Recoger cofre de hielo portátil sólido"] = {
1271559,
},
["Recoger botella alta encorchada de misterio líquido"] = {
1271560,
},
["Recoger botella corta encorchada de misterio líquido"] = {
1271561,
},
["Recoger regalo preservado de Gilneas"] = {
1271562,
},
["Recoger jaula dorada de azulejo"] = {
1271563,
},
["Recoger juego de tablero y aro"] = {
1271564,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["Golpes desestabilizadores"] = {
1271577,
1271579,
1284963,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Cadáver confundido por el Vacío"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["Flagelo de cuchillo"] = {
1271610,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["Credencia perdida entre fases"] = {
1271633,
},
["Garra gemela"] = {
1271635,
1271636,
1271657,
},
["Sombra del Vacío"] = {
1271650,
1271653,
1271658,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Salto ralentizador"] = {
1271661,
1271662,
1271671,
1271692,
},
["Furia de la estrella"] = {
1271663,
},
["Marcar Décimo de campaña"] = {
1271669,
1271752,
},
["Modo de guerra revisado"] = {
1271673,
1271675,
},
["Bomba de sombra"] = {
1271678,
1271679,
1271690,
1282138,
},
["Hongorrojo rabiaseta"] = {
1271680,
1287298,
},
["Hambre atroz"] = {
1271681,
},
["Abrasión nívea"] = {
1271683,
},
["Halcón zancudo calmo"] = {
1271685,
},
["Drenar vida potenciado"] = {
1271689,
},
["Garra de las sombras"] = {
1271693,
},
["Alma fortificada"] = {
1271694,
},
["Vermis de maná desligado"] = {
1271698,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Descifrar runas"] = {
1271713,
1271714,
},
["Recoger mesa de comedor amani"] = {
1271716,
},
["Recoger brasero colgante amani"] = {
1271717,
},
["Recoger antorcha de caminante amani"] = {
1271718,
},
["Recoger altar de ritual amani"] = {
1271719,
},
["Recoger quemador de incienso amani"] = {
1271720,
},
["Recoger tambor de guerra amani"] = {
1271721,
},
["Recoger rostro de piedra amani colosal"] = {
1271722,
},
["Recoger brasero vacioluz"] = {
1271723,
},
["Recoger muñeco de entrenamiento del Vacío cósmico"] = {
1271724,
},
["Saliva entrópica"] = {
1271725,
},
["Recoger consola de control domanaar"] = {
1271726,
},
["Recoger cristal de invocación del Vacío cósmico"] = {
1271727,
},
["Recoger barril cósmico"] = {
1271728,
},
["Recoger cajón del Vacío cósmico"] = {
1271730,
},
["Recoger alijo del Vacío cósmico"] = {
1271731,
},
["Recoger orbe gravitacional del Vacío cósmico"] = {
1271732,
},
["Recoger orbe del Vacío cósmico"] = {
1271733,
},
["Recoger orbe de Comandante galáctico"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Runa de anclaje"] = {
1271737,
},
["Descarga de angustia"] = {
1271741,
},
["Golpe torbellino"] = {
1271744,
},
["Devorar agonía"] = {
1271745,
1271746,
},
["Lluvia entrópica"] = {
1271747,
1271750,
1271751,
1271756,
1281952,
1281955,
1281957,
},
["diver test"] = {
1271772,
},
["Llevar cuenco con cangrejo"] = {
1271776,
1271780,
},
["Cielos de Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Recoger palanquín laqueado de Kun-Lai"] = {
1271782,
},
["Recoger ídolo tallado de Akil'zon, loa de la victoria"] = {
1271784,
},
["Recoger estandarte cósmico ornamentado"] = {
1271785,
},
["Recoger bañera élfica elegante"] = {
1271786,
},
["Recoger bañera élfica elegante vacía"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Añublo de agotamiento"] = {
1271800,
1272126,
1272127,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Añublo de las lenguas"] = {
1271802,
1272122,
1272123,
},
["Reptador enloquecido por el Vacío"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["Recoger biombo de privacidad pandaren dorado"] = {
1271810,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["Alto del Asesino"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Heridas exacerbantes"] = {
1271839,
},
["Razeshi I."] = {
1271843,
},
["Espora de hogar de micomante"] = {
1271852,
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
1299014,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["Recoger visor del Maestro del ataque 3000"] = {
1271900,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Resaltar Abrasacielos"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Intelecto arcano destacado"] = {
1271907,
},
["Grito de guerra destacado"] = {
1271909,
},
["Resaltar Marca de lo salvaje"] = {
1271910,
},
["Resaltar Palabra de poder: entereza"] = {
1271911,
},
["Resaltar Bendición de bronce"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["Toque santificado"] = {
1271918,
1271945,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Recoger tapete naturalmente elegante"] = {
1271935,
},
["Recoger jarrón y flores sencillamente adornados"] = {
1271936,
},
["Lanzajabalinas"] = {
1271948,
1277104,
1277108,
},
["Escudo sacrificial"] = {
1271958,
1273829,
},
["Comenzar base"] = {
1271965,
},
["Escupitajo de yema"] = {
1271966,
1271968,
1271969,
},
["Victoria dominante"] = {
1271970,
1271973,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Invocar vendedor de abismo"] = {
1271978,
1271983,
1271984,
},
["Salto del campeón"] = {
1271985,
},
["Proyección ren'dorei"] = {
1271986,
},
["Vacilín"] = {
1271988,
},
["Abandono de Alto del Asesino - Aviso de desactivación de modo de guerra"] = {
1271989,
1278112,
},
["Almohada perdida entre fases"] = {
1271991,
},
["Bandeja de queso perdida entre fases"] = {
1271992,
},
["Flamenco de jardín decorativo perdido entre fases"] = {
1271993,
},
["Silla artesanal perdida entre fases"] = {
1271994,
},
["Olla perdida entre fases"] = {
1271995,
},
["Candelabro perdido entre fases"] = {
1271996,
},
["Diarios perdidos entre fases"] = {
1271997,
},
["Marido perdido entre fases"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Tejiendo objetos desvinculados"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["Plomería etérea"] = {
1272036,
},
["Tecnología etérea"] = {
1272037,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Recoger buzón de Tótem del Trueno"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Recoger tapiz tejecielo amani"] = {
1272042,
},
["Recoger tapiz de enredadera verde amani"] = {
1272043,
},
["Recoger tapiz de cuero terrestre amani"] = {
1272044,
},
["Recoger antorcha de los elfos del Vacío"] = {
1272045,
},
["Recoger fogata del Vacío cósmico"] = {
1272046,
},
["Recoger tapiz amani azul"] = {
1272047,
},
["Recoger tapiz amani verde"] = {
1272048,
},
["Recoger tapiz amani marrón"] = {
1272049,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Tendril_Top_B01.m2"] = {
1272050,
},
["Collect [DNT] [AUTOGEN] 12VDL_Main_Plant_JellyPod_B02.m2"] = {
1272051,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_GlowShrub_A03.m2"] = {
1272052,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_VoidFingers_B01.m2"] = {
1272053,
},
["Recoger celda de retención del unido al Vacío"] = {
1272054,
},
["Recoger fauces del Vacío caótico"] = {
1272055,
},
["Recoger cajón de almacenamiento domanaar abierto"] = {
1272056,
},
["Recoger cajón de almacenamiento domanaar atado"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Recoger cristal de tormento del Imperator"] = {
1272060,
},
["Recoger huevo de tritesta voltaico"] = {
1272061,
},
["Recoger motor del ritual de la Hueste Devoradora"] = {
1272063,
},
["Hoja del traidor"] = {
1272065,
1272080,
1273800,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Recoger barricada de los elfos del Vacío sólida"] = {
1272087,
},
["Recoger barril de los elfos del Vacío"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crisol de energías erráticas"] = {
1272091,
},
["Piel de guardián"] = {
1272094,
1272097,
},
["Velocidad atronadora"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Disfraz ingenioso"] = {
1272108,
1273896,
},
["Engañado"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Daga entumecedora"] = {
1272125,
},
["Cóctel paralizante"] = {
1272132,
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["Recarga veloz"] = {
1272136,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["Favor de velocidad"] = {
1272148,
1279743,
1279747,
1279752,
},
["Arte de la espada"] = {
1272153,
},
["Oleada primigenia"] = {
1272154,
},
["Apagar vela"] = {
1272157,
},
["Faltriquera de marga vacioluz de surcabismos"] = {
1272164,
},
["Cría de alascuas"] = {
1272165,
},
["Energía universal"] = {
1272175,
},
["Recoger banco de losa amani"] = {
1272177,
},
["Bandera de victoria galáctica"] = {
1272178,
},
["Pulso excentrimágico (no comprado)"] = {
1272179,
},
["Crear señuelo (no comprado)"] = {
1272180,
},
["Encantar señuelo (no comprado)"] = {
1272181,
},
["Recoger expositor de armas de elfos del Vacío"] = {
1272186,
},
["Recoger baúl de los elfos del Vacío sólido abierto"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Recoger bolsón del viajero cósmico"] = {
1272191,
},
["Recoger tienda puntiaguda ren'dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Disfraz parcial de cultista crepuscular"] = {
1272225,
1272226,
},
["Finalizando disfraz"] = {
1272227,
},
["Tomando capucha"] = {
1272228,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["Infusión abrasadora"] = {
1272260,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Garras mutilador"] = {
1272265,
},
["Sosteniendo a Rayito"] = {
1272267,
1280563,
},
["Exangustiar"] = {
1272269,
1272270,
1272272,
1272297,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Devolviendo a Rayito"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["Masticado"] = {
1272290,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Escudo bendecido por la Luz"] = {
1272298,
},
["Bendición de potencia"] = {
1272300,
1272321,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["Ritual cósmico"] = {
1272307,
},
["Conservación de energía"] = {
1272308,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Sobrevuelo necrótico"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Nigromancia crepuscular"] = {
1272319,
},
["Arrebato enfocado"] = {
1272320,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Espuma primordial"] = {
1272325,
1272344,
1280096,
},
["Potencial alcanzado"] = {
1272326,
},
["test (hufton)"] = {
1272330,
},
["Vórtice estelar"] = {
1272337,
1272450,
1272603,
1275778,
1275780,
1279703,
1279706,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["Poison Missile - Cosmetic"] = {
1272345,
1273400,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Bendición de fanatismo"] = {
1272350,
1272353,
1272388,
},
["Bendición de Ori'kassi"] = {
1272351,
},
["Palabras de los sabios"] = {
1272352,
},
["Recoger habitación cuadrada grande"] = {
1272357,
},
["Perspicacia de profeta"] = {
1272359,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Visión expansiva"] = {
1272363,
},
["Enfoque ciego"] = {
1272364,
},
["Recoger puerta de cloacas de Dalaran"] = {
1272373,
},
["Recoger alfombra de escarabajo enrollada"] = {
1272374,
},
["Recoger estandarte listón de aspirante"] = {
1272375,
},
["Poderío celestial"] = {
1272376,
},
["Recoger estante de pared de Valdrakken"] = {
1272377,
},
["Espíritu ferviente"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Distorsión estelar"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Recoger grrgle verdemar suavecito"] = {
1272391,
},
["Recoger grrgle marrón suavecito"] = {
1272392,
},
["Recoger grrgle rubio suavecito"] = {
1272393,
},
["Recoger grrgle sanguino suavecito"] = {
1272394,
},
["Recoger grrgle chicle suavecito"] = {
1272396,
},
["Recoger grrgle violeta suavecito"] = {
1272397,
},
["Recoger grrgle oliva suavecito"] = {
1272398,
},
["Recoger grrgle ciruela suavecito"] = {
1272399,
},
["Recoger grrgle mandarina suavecito"] = {
1272400,
},
["Recoger grrgle zafiro suavecito"] = {
1272401,
},
["Recoger grrgle trébol suavecito"] = {
1272402,
},
["Recoger grrgle durazno suavecito"] = {
1272403,
},
["Recoger ventana de jardín frondoso"] = {
1272404,
},
["Tridente fulminante"] = {
1272408,
1280255,
1280256,
1280257,
1280263,
1280285,
},
["Vaciado"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Espiral de fuego solar"] = {
1272415,
},
["Contemplar el abismo"] = {
1272416,
},
["Ráfaga del Vacío"] = {
1272422,
1272778,
},
["Avatar de reprensión"] = {
1272426,
},
["Avatar de cólera"] = {
1272427,
},
["Avatar de protección"] = {
1272428,
},
["Trozos de mena"] = {
1272429,
1272433,
1275965,
1275967,
},
["Hojas almaforjadas"] = {
1272432,
},
["Preparando sales"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Root Self & Invis (Permanent)"] = {
1272445,
},
["Transferencia de chi"] = {
1272452,
1272454,
},
["Instinto volátil"] = {
1272453,
1272462,
},
["Loriga de ultradonte"] = {
1272460,
},
["Señal de parcela interdimensional"] = {
1272463,
},
["Patada extrapotente"] = {
1272464,
},
["Espíritu de la ensalmadora"] = {
1272471,
},
["Avatar sagrado"] = {
1272478,
1272489,
},
["Campana cósmica"] = {
1272479,
1272482,
},
["Recoger vial sin'dorei esmaltado"] = {
1272499,
},
["Recoger antorcha del Consejo de la Sombra"] = {
1272500,
},
["Recoger engranaje multiusos redimensionable"] = {
1272501,
},
["Recoger dispositivo de defensa hogareño"] = {
1272502,
},
["Recoger bolsa de alga estranguladora"] = {
1272504,
},
["Recoger aplique solar de Dalaran"] = {
1272505,
},
["Recoger muro de trenes de juguete de Jugarreta"] = {
1272506,
},
["Recoger silla de montar de repuesto gilneana"] = {
1272507,
},
["Recoger estandarte de Corazón del Bosque"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Recoger cuna de llama de Zul'Aman"] = {
1272511,
},
["Recoger brasero de tumba embrujado"] = {
1272512,
},
["Recoger maleficio protector amani"] = {
1272513,
},
["Recoger canoa pesquera amani"] = {
1272514,
},
["Recoger remo amani usado"] = {
1272515,
},
["Recoger saco de dormir de los elfos del Vacío"] = {
1272516,
},
["Recoger expositor de curiosidades auspicioso"] = {
1272517,
},
["Recoger escritorio de maestro calígrafo auspicioso"] = {
1272518,
},
["Recoger árbol de la fortuna auspicioso"] = {
1272519,
},
["Recoger farol de carpa dorada auspicioso"] = {
1272520,
},
["Recoger león imperial auspicioso"] = {
1272521,
},
["Escupitajo de alimaña"] = {
1272527,
1273159,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Estante de pared de Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Estandarte de Corazón del Bosque"] = {
1272575,
},
["Brann-O-Visión 3000"] = {
1272576,
},
["Estandarte listón de aspirante"] = {
1272578,
},
["Silla de montar de repuesto gilneana"] = {
1272580,
},
["Oscuro y tormentoso"] = {
1272583,
},
["Alfombra de escarabajo enrollada"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Tormentas proféticas"] = {
1272590,
1272592,
1280911,
1280912,
},
["Parasitismo"] = {
1272598,
},
["Fervor sagrado"] = {
1272609,
1272666,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Aplique solar de Dalaran"] = {
1272614,
},
["Quitar atuendo de transfiguración"] = {
1272615,
1283375,
},
["Canalizar angustia"] = {
1272616,
},
["Empujar volante"] = {
1272650,
},
["Miasma de falla"] = {
1272653,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Puerta de cloacas de Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Muro de trenes de juguete de Jugarreta"] = {
1272676,
},
["Arma de viento"] = {
1272678,
},
["Atracción de agua"] = {
1272679,
},
["Calabozo: Aguja Brisaveloz"] = {
1272680,
},
["Impacto de alimaña"] = {
1272683,
},
["Agilidad marcial"] = {
1272685,
},
["Dispositivo de defensa hogareño"] = {
1272688,
},
["Agitador de angustia de Astalor"] = {
1272690,
1272693,
1272720,
},
["Visión umbría"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Pisotón cenital"] = {
1272694,
1272696,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Angustia agitada"] = {
1272698,
},
["Espíritu del vindicativo"] = {
1272699,
},
["Espíritu de la defensora"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Engranaje multiusos redimensionable"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Vial sin'dorei esmaltado"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Bolsa de alga estranguladora"] = {
1272715,
},
["Revelar enemigos ocultos"] = {
1272717,
},
["Calabozo: Frontal de la Muerte"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Antorcha del Consejo de la Sombra"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Calabozo: Bancal del Magister"] = {
1272725,
},
["Calabozo: Cavernas de Maisara"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Calabozo: Guarida de Nalorakk"] = {
1272730,
},
["Calabozo: El Valle Enceguecedor"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Calabozo: Arena Rajavacío"] = {
1272734,
},
["Calabozo: Punto del Nexo Xenas"] = {
1272735,
},
["Aura de arreglo de viviendas"] = {
1272741,
},
["Engendrando"] = {
1272745,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Resguardo de luz"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["Colgadura de Lunargenta dorada"] = {
1276110,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Golpes singulares"] = {
1272770,
},
["Wall 1 Trigger"] = {
1272774,
},
["Buscadores crepusculares"] = {
1272775,
},
["Principios de invocación"] = {
1272780,
1273875,
},
["Colmillo de tigre"] = {
1272781,
},
["Ascensión venenosa"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["Pruebas de cazador de florafaunos"] = {
1272785,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Acumulación de aura"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["Recoger brebaje de alquimista arakkoa"] = {
1272805,
},
["Recoger botella de alquimista arakkoa"] = {
1272806,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["+1000 de aura"] = {
1272811,
},
["Cautivado."] = {
1272816,
},
["Consumir mejorado"] = {
1272817,
},
["Arañazo infeccioso"] = {
1272824,
},
["Espíritu chamuscado"] = {
1272832,
},
["+10.000 de aura"] = {
1272833,
},
["Aura máxima"] = {
1272834,
},
["-10.000 de aura"] = {
1272841,
},
["Hoja umbría"] = {
1272842,
},
["Legado de los haranir"] = {
1272845,
},
["Furia frenética de Aln"] = {
1272846,
},
["Error de invocación"] = {
1272848,
1273856,
},
["Ventaja del iniciador"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Grifo de Tarjasenda"] = {
1272853,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura de luz"] = {
1272867,
},
["Recoger mesa subterránea decorada"] = {
1272869,
},
["Recoger puesto de regateo de Loamm"] = {
1272870,
},
["Recoger cuenco de Loamm de cerámica"] = {
1272871,
},
["Recoger velas de Zaralek"] = {
1272872,
},
["Recoger arco de Loamm"] = {
1272873,
},
["Recoger frasco olfatopo viscoso"] = {
1272874,
},
["Recoger carreta para caracoles de Zaralek"] = {
1272875,
},
["Recoger incienso con olor fuerte"] = {
1272876,
},
["Recoger mesa subterránea sin decorar"] = {
1272877,
},
["Recoger vasija con ruedas de Loamm"] = {
1272878,
},
["Recoger cubo de maestro fogonero"] = {
1272879,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Engaño ilusorio"] = {
1272903,
1272933,
1272935,
1272972,
1273098,
},
["Herida del Vacío"] = {
1272936,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["Florley telúrica"] = {
1272939,
1272942,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Ojo de Antenorian"] = {
1272946,
1272948,
1273005,
1273121,
},
["Determinación de acechapeces"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["Cazador de demonios elfo del Vacío"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["Tentáculos cósmicos"] = {
1272971,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["El Paso Oscuro - Cabeza parlante de Thalyssra - Paso 2"] = {
1272985,
},
["El Paso Oscuro - Cabeza parlante de Thalyssra - Paso 3"] = {
1272986,
},
["El Paso Oscuro - Cabeza parlante de Thalyssra - Paso 4"] = {
1272987,
},
["Asesino preciso"] = {
1272989,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Membrana mucosa fresca"] = {
1272996,
},
["Provisiones de Tormenta del Vacío"] = {
1272997,
},
["Suministros esenciales para el final"] = {
1272998,
},
["Recoger habitación circular nocturna"] = {
1273003,
1276735,
},
["Impacto de Tromba de veneno"] = {
1273014,
},
["Quietus celeris"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["Chillido desgarrador"] = {
1273034,
},
["Bajas en masa"] = {
1273035,
},
["Lanzar el otro brazo"] = {
1273037,
1291601,
},
["Aliado de la naturaleza"] = {
1273043,
1273065,
1273126,
1273144,
1273145,
1276720,
1281527,
1282474,
},
["Recoger juego de mesa \"Hol'da\""] = {
1273056,
},
["Refuerzos sagrados"] = {
1273058,
1273066,
},
["Botella de alquimista arakkoa"] = {
1273064,
},
["Brebaje de alquimista arakkoa"] = {
1273070,
},
["Ejecución en masa"] = {
1273075,
},
["Portal a Tormenta Abisal"] = {
1273076,
},
["Portal a Loamm"] = {
1273078,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Someterse a Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Escudo de aguaniebla"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["Golpe de Guerrero de la Luz"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["Guardapelo de lince de la suerte"] = {
1273106,
},
["Conjunto: Vestimentas carmesí de cortesano"] = {
1273109,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Kai"] = {
1273131,
},
["Recoger portal de traslado del consorcio desactivado"] = {
1273136,
},
["Recoger vianda de olfatopos abundante"] = {
1273137,
},
["Recoger soporte de brasero de Zul'Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Perspicacia letal"] = {
1273147,
1277131,
1277134,
1277136,
},
["Resolución inquebrantable"] = {
1273148,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Senda de la estrella fugaz"] = {
1273154,
},
["¡Flagelo de raptor!"] = {
1273155,
1275630,
},
["Presencia necrótica"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Potenciación de plagafragmento"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Velocidad de victoria"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Calidez de un fuego frío"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["Hacer tu ofrenda"] = {
1273321,
},
["Llama del éter"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["¡Persistir!"] = {
1273331,
1283780,
},
["Hibernación"] = {
1273333,
},
["Flujo de relajación"] = {
1273337,
1286521,
},
["Momento de simplicidad"] = {
1273340,
},
["Bloqueo de resaltado de potenciador de banda"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Barrera solar"] = {
1273356,
1273358,
},
["Mota de sol resplandeciente"] = {
1273357,
1294776,
},
["Bendición: Transportabolsos de la caza"] = {
1273360,
},
["Doomsday Messenger Visual"] = {
1273363,
1273364,
},
["Reliquias de Atal'Aman: carcaj"] = {
1273365,
},
["Táctica victoriosa"] = {
1273371,
},
["Fase tres"] = {
1273378,
},
["Filo mejorado"] = {
1273390,
},
["Llama crepitante"] = {
1273394,
},
["Preparativos confiables"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Piedra de hogar de guardanúcleos"] = {
1273401,
1273403,
},
["Reclamo de angustia"] = {
1273407,
1283553,
},
["Fase uno"] = {
1273408,
},
["¡Aceleración gloriosa!"] = {
1273418,
},
["Fase cuatro"] = {
1273446,
},
["Fase cinco"] = {
1273452,
},
["Plenitud permanente"] = {
1273481,
},
["Flujos de lava"] = {
1273485,
},
["Aparición periódica"] = {
1273728,
1276347,
},
["Engendro reptante"] = {
1273804,
1276351,
},
["Impacto de Engendro reptante"] = {
1273816,
1276642,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["Cazador paciente"] = {
1274316,
},
["Recoger estatua de orgullo de los Errantes"] = {
1274824,
},
["Escudo del Nexo"] = {
1275056,
},
["Miasma negra"] = {
1275059,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Traslocador del sagrario"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["Recoger holocruce draenei"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["Plantar incienso"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["Red mágica"] = {
1275638,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Área de vibración de pantalla"] = {
1275686,
},
["Luximaestro 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Quitar escudos del Nexo"] = {
1275708,
},
["Caracol de carrera"] = {
1275717,
1275722,
1275726,
1275727,
},
["Arsenal: Hoja Crepuscular"] = {
1275718,
},
["Invocación de delfín hambriento"] = {
1275731,
},
["Recoger marquesina amani fortificada"] = {
1275754,
},
["Desaparición de vehículo de delfín"] = {
1275756,
},
["Recoger grrgle tomate suavecito"] = {
1275763,
},
["Recoger grrgle limón suavecito"] = {
1275764,
},
["Recoger grrgle algodón de azúcar suavecito"] = {
1275765,
},
["Recoger grrgle menta suavecito"] = {
1275766,
},
["Recoger grrgle magenta suavecito"] = {
1275767,
},
["Recoger grrgle ocaso suavecito"] = {
1275768,
},
["Recoger grrgle malva suavecito"] = {
1275769,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["Recoger grrgle perla suavecito"] = {
1275771,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Recoger grrgle carbón suavecito"] = {
1275773,
},
["Recoger grrgle ónice suavecito"] = {
1275774,
},
["Recoger grrgle brillante suavecito"] = {
1275775,
},
["Recoger grrgle enebro suavecito"] = {
1275776,
},
["Summon Add 05"] = {
1275783,
1275784,
},
["Entregar correspondencia"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Infestación viscosa"] = {
1275800,
},
["Peso de la Guerra"] = {
1275813,
1275814,
},
["Estampida alocada"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["Quitar cosmético de escudo del Nexo"] = {
1275849,
},
["Proteger a las proles"] = {
1275854,
1275855,
},
["Rendirse ante el vencedor"] = {
1275860,
1275861,
1277226,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["Llamar a los relámpagos"] = {
1275866,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["Conjunto: Vestimentas veridianas de cortesano"] = {
1275879,
},
["Conjunto: Vestimentas azures de cortesano"] = {
1275881,
},
["Conjunto: Vestimentas umbrías de cortesano"] = {
1275882,
},
["Conjunto: Vestimentas lucientes de cortesano"] = {
1275883,
},
["Conjunto: Prendas carmesí de augurio"] = {
1275884,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["Conjunto: Prendas veridianas de augurio"] = {
1275892,
},
["Conjunto: Prendas azures de augurio"] = {
1275893,
},
["Conjunto: Prendas umbrías de augurio"] = {
1275894,
},
["Conjunto: Prendas lucientes de augurio"] = {
1275896,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["Conversación del despertar de los ancianos"] = {
1275959,
},
["Torbellino maldito"] = {
1275961,
},
["Enlace dimensional"] = {
1276062,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Incursión en lo desconocido"] = {
1276075,
1311901,
},
["Soltar incienso"] = {
1276077,
},
["Recolección de incienso"] = {
1276079,
},
["Presencia del vencedor"] = {
1276084,
},
["Rédito garantizado"] = {
1276087,
},
["Escape de lo desconocido"] = {
1276090,
1311902,
},
["Bendición: Rédito garantizado"] = {
1276094,
},
["Embelesado por la llama"] = {
1276097,
},
["[DNT] Channel Visual"] = {
1276098,
},
["Despojos de guerra"] = {
1276106,
},
["Yunque de Lunargenta dorado"] = {
1276108,
},
["Colgadura de Lunargenta ornamental"] = {
1276109,
},
["Yunque ren'dorei"] = {
1276111,
},
["Martillo de creador de obras maestras"] = {
1276112,
},
["Recoger tierra margosa"] = {
1276120,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Cría alimentada"] = {
1276125,
},
["Recoger grrgle albahaca suavecito"] = {
1276128,
},
["Recoger grrgle del Vacío suavecito"] = {
1276129,
},
["Recoger grrgle vil suavecito"] = {
1276130,
},
["Recoger grrgle espectral suavecito"] = {
1276131,
},
["Recoger grrgle esmeralda suavecito"] = {
1276132,
},
["Recoger grrgle metálico suavecito"] = {
1276133,
},
["Recoger grrgle verde glauco suavecito"] = {
1276134,
},
["Recoger grrgle cobalto suavecito"] = {
1276135,
},
["Recoger grrgle verde azulado suavecito"] = {
1276136,
},
["Recoger grrgle ocre suavecito"] = {
1276137,
},
["Recoger escalón de flores de primavera"] = {
1276140,
},
["Recoger biombo de privacidad de flores de primavera"] = {
1276141,
},
["Recoger par de escalones de flores de primavera"] = {
1276142,
},
["Recoger trío de escalones de flores de primavera"] = {
1276143,
},
["Recoger colección de escalones de flores de primavera"] = {
1276144,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Combina las piezas"] = {
1276160,
},
["Ráfaga del victorioso"] = {
1276175,
},
["Ráfaga del emboscador"] = {
1276176,
},
["Ráfaga del eficiente"] = {
1276178,
},
["Nulo olfato"] = {
1276179,
},
["Ráfaga del rabioso"] = {
1276180,
},
["Dominio de Argus: carcelero antoriano"] = {
1276182,
},
["Regurgitación"] = {
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
},
["Armed [DNT]"] = {
1276187,
},
["Sobrecarga de nucleochispa"] = {
1276209,
},
["Cambio de turno de guardia"] = {
1276227,
},
["Logro conseguido"] = {
1276229,
},
["Iniciar la Congregación de los elfos"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Disfraz de orco de la Arcantina"] = {
1276240,
1276253,
},
["Iniciar la Batalla del Puente"] = {
1276244,
},
["Iniciar El amanecer de una nueva fuente"] = {
1276246,
},
["Aliento de albafuego"] = {
1276247,
1276373,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Reintegración"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Dominio de Argus: doncella de la fatalidad"] = {
1276282,
},
["Dominio de Argus: inquisidor antoriano"] = {
1276283,
},
["Azote de lince de la suerte"] = {
1276284,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Invocar rana nociva"] = {
1276331,
1276332,
1276740,
1276741,
1276742,
1277379,
1277381,
},
["Salto venenoso"] = {
1276335,
1276336,
1276338,
},
["Sónar"] = {
1276337,
},
["Baba venenosa"] = {
1276341,
1276343,
1276344,
1276345,
1276346,
1277039,
1277097,
1281911,
1281912,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Invocar lobo colmillovil"] = {
1276353,
1276354,
1276781,
1276782,
1277395,
1277396,
},
["Montones de huesos"] = {
1276357,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Invocar Madre de linaje"] = {
1276384,
1276385,
1276387,
},
["Montones de huesos infundidos"] = {
1276391,
},
["Eclosionar escupidoras"] = {
1276392,
1276393,
1313540,
},
["Halo de locuralba"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Princesa Masacre"] = {
1276430,
},
["Mano hábil"] = {
1276433,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Grimorio: Señor de los diablillos"] = {
1276452,
},
["Grimorio: devastador vil"] = {
1276467,
},
["Hora de las entregas"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["Chispa abrasadora"] = {
1276485,
},
["La última luz"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
},
["Explosión del alma"] = {
1276488,
},
["Recoger estatua de gloria de los Errantes"] = {
1276489,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["Cielo e infierno"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Fisura dimensional"] = {
1276529,
1276531,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Demo Shout"] = {
1276555,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["Bendiciones de la medicina"] = {
1276570,
},
["Bendiciones de los niños"] = {
1276571,
},
["Bendiciones de las profundidades"] = {
1276572,
},
["Bendiciones de pestilencia"] = {
1276573,
},
["Bendiciones de los viajeros"] = {
1276574,
},
["Bendiciones del subterfugio"] = {
1276575,
},
["Bendiciones de la abundancia"] = {
1276576,
},
["Salir del Espacio Desatado"] = {
1276577,
},
["Bendiciones del peligro"] = {
1276578,
},
["Bendiciones del crecimiento"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["Oleada de cimientos"] = {
1276586,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Aburrimiento de delfín"] = {
1276591,
},
["Invocación venenosa"] = {
1276603,
},
["Triquiñuela"] = {
1276626,
},
["Avanzar al nivel 90 en Midnight"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["Recoger mueble de guardado elegante"] = {
1276634,
},
["Recoger palangana élfica elegante"] = {
1276636,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Cara de inocente"] = {
1276649,
},
["Anu'shalla, Guía de la Sombra"] = {
1276650,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Portales estabilizados"] = {
1276661,
},
["Runa vantus: Belo'ren, hijo de Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fibra de agonía viviente"] = {
1276677,
1276678,
1276680,
},
["Combatiente astuto"] = {
1276679,
},
["Runa vantus: Cae la medianoche"] = {
1276682,
},
["Runa vantus: L'ura"] = {
1276683,
},
["Runa vantus: Quimerus, el Dios Jamás Soñado"] = {
1276685,
1276686,
},
["Runa vantus: Imperator Averzian"] = {
1276687,
1276688,
},
["Pausa de olfabúsqueda 01"] = {
1276690,
},
["Runa vantus: Vorasius"] = {
1276691,
1276698,
},
["Entrega resbaladiza"] = {
1276694,
1276696,
1276697,
1276703,
},
["Pausa de olfabúsqueda 02"] = {
1276695,
},
["Pausa de olfabúsqueda 03"] = {
1276699,
},
["Runa vantus: Rey Caído Salhadaar"] = {
1276704,
1276705,
},
["Runa vantus: Vaelgor y Ezzorak"] = {
1276708,
1276709,
},
["Runa vantus: Vanguardia Cegada por la Luz"] = {
1276711,
1276712,
},
["Runa vantus: Corona del Cosmos"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["Oblación de tirano"] = {
1276746,
1276767,
},
["Recoger efigie de magíster de buscapresa"] = {
1276749,
},
["Recoger efigie abalorio de buscapresa"] = {
1276751,
},
["Vientos ruinosos"] = {
1276752,
1276770,
},
["Recoger efigie etérea de buscapresa"] = {
1276753,
},
["Recoger efigie de rompedor de buscapresa"] = {
1276754,
},
["Recoger efigie amani de buscapresa"] = {
1276755,
},
["Recoger efigie rutaani de buscapresa"] = {
1276756,
},
["Recoger efigie de vindicador de buscapresa"] = {
1276757,
},
["Recoger efigie de cónsul de buscapresa"] = {
1276758,
},
["Recoger efigie de verdugo de buscapresa"] = {
1276760,
},
["Recoger efigie de caballero errante de buscapresa"] = {
1276761,
},
["Recoger efigie desdichada de buscapresa"] = {
1276763,
},
["Recoger efigie de orador de espinas de buscapresa"] = {
1276765,
},
["Recoger efigie crepuscular de buscapresa"] = {
1276766,
},
["Recoger busto de magíster de buscapresa"] = {
1276768,
},
["Recoger busto abalorio de buscapresa"] = {
1276769,
},
["Resurgimiento del heraldo"] = {
1276771,
},
["Recoger busto etéreo de buscapresa"] = {
1276772,
},
["Recoger busto de rompedor de buscapresa"] = {
1276773,
},
["Recoger busto amani de buscapresa"] = {
1276774,
},
["Recoger busto rutaani de buscapresa"] = {
1276775,
},
["Recoger busto de vindicador de buscapresa"] = {
1276776,
},
["Recoger busto de cónsul de buscapresa"] = {
1276777,
},
["Recoger busto de verdugo de buscapresa"] = {
1276778,
},
["Recoger busto de caballero errante de buscapresa"] = {
1276779,
},
["Recoger busto desdichado de buscapresa"] = {
1276780,
},
["Recoger busto de orador de espinas de buscapresa"] = {
1276783,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Recoger busto crepuscular de buscapresa"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Zonas dinámicas"] = {
1276787,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Acuñación de Ravenholdt"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["Angustia estremecedora"] = {
1276883,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["Transmutar núcleo del Vacío elemental"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["Escudo imbuido"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["Fauces contagiadas"] = {
1276956,
1276960,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Abeja recolectora"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Icor mutagénico"] = {
1276977,
},
["Resto del Vacío"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Consagración divina"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Salpicadura de toxinas"] = {
1276988,
},
["Cobertura de toxinas"] = {
1276995,
},
["Impacto de Icor mutagénico"] = {
1277001,
},
["Invocar conejito de línea ley con fallas"] = {
1277004,
},
["Dictamen"] = {
1277005,
1277038,
1277046,
},
["Fervor mutagénico"] = {
1277014,
1277028,
1288266,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Suerte ocasional"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["Recoger estandarte"] = {
1277040,
},
["Estandarte andrajoso"] = {
1277041,
},
["Charco biliar"] = {
1277043,
1277045,
1277049,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["Elegir un portador de estandarte"] = {
1277076,
},
["Red de los bajíos"] = {
1277090,
},
["Red de hilo triple"] = {
1277091,
},
["Planar estandarte"] = {
1277100,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["Celda de estandarte elegida por función"] = {
1277111,
},
["Invocar celda de estandarte"] = {
1277113,
},
["Descarga vil superior"] = {
1277116,
},
["Mordedura abisal"] = {
1277117,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrumento de la divinidad"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Abrir el alijo"] = {
1277169,
},
["Recoger cama con dosel haranir"] = {
1277171,
},
["Recoger cerca de vid fungálida"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Recoger plinto de buscapresa"] = {
1277174,
},
["Recoger plinto ornamentado de buscapresa"] = {
1277175,
},
["Recoger efigie ren'dorei de buscapresa"] = {
1277176,
},
["Recoger efigie de Errante de buscapresa"] = {
1277177,
},
["Recoger busto ren'dorei de buscapresa"] = {
1277178,
},
["Recoger busto de Errante de buscapresa"] = {
1277179,
},
["Ataques hendidores"] = {
1277183,
},
["Estandartes de logros"] = {
1277186,
},
["Colección de ajedrez de Santuario"] = {
1277191,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["Vitalidad profana"] = {
1277235,
},
["Rondadores palosavia"] = {
1277243,
},
["Cinosura del Crepúsculo"] = {
1277264,
},
["Presa: Dificultad normal"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Relocalizatrón de Mecalópolis inestable"] = {
1277282,
},
["Brisa temprana"] = {
1277302,
},
["Combinar página de sonetos"] = {
1277307,
},
["Gafas de técnico"] = {
1277314,
1277316,
1277319,
},
["Destruir un estandarte"] = {
1277318,
},
["Resurgimiento del Vacío"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Puertas del abismo"] = {
1277358,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["La forja del Vacío"] = {
1277384,
},
["Poder de clamaolas"] = {
1277386,
},
["Recoger candelabro de cuenco elevado del Ventajo"] = {
1277392,
},
["Recoger candelabro de cuenco del Ventajo"] = {
1277393,
},
["Recoger candelabro de cuenco colgante del Ventajo"] = {
1277394,
},
["Escudo floraluz"] = {
1277404,
},
["Alapétalo de Orweyna"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["Portal a Ciudadela de la Corona de Hielo"] = {
1277411,
},
["Portal a la Academia Algeth'ar"] = {
1277414,
},
["Portal a Eredath"] = {
1277416,
},
["Restaurando páginas"] = {
1277423,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Bolsón del alma del mundo"] = {
1277436,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["<DNT> Direct"] = {
1277438,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Recoger trofeo áureo de vencedor de Marcha sobre Quel'Danas"] = {
1277440,
},
["Recoger trofeo resplandeciente de vencedor de la Onirifalla"] = {
1277441,
1278756,
},
["Recoger trofeo áureo de vencedor de la Aguja del Vacío"] = {
1277442,
},
["Armería de la Luz"] = {
1277443,
},
["Protección de chi"] = {
1277444,
1277446,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Cosmosis: Penumbra"] = {
1277470,
},
["Cosmosis: Nulirrayo"] = {
1277471,
},
["Cosmosis: Aliento pavoroso"] = {
1277472,
},
["Cosmosis: Aullido del Vacío"] = {
1277473,
},
["Conducto activo"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Expulsión de Midnight"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["Justo en los ojos"] = {
1277565,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Precisión crítica"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lanzamiento de luximadera"] = {
1277649,
},
["Recoger chaise-longue con almohadones elegante"] = {
1277650,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Infección reptante"] = {
1277661,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Recoger juego de té de flores de primavera"] = {
1277669,
},
["Recoger mesa de flores de primavera"] = {
1277670,
},
["Recoger mesa fúngica de jardín frondoso"] = {
1277671,
},
["Recoger silla de madera auspiciosa"] = {
1277672,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02.M2"] = {
1277673,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02_Open.M2"] = {
1277674,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bench_Long01.M2"] = {
1277675,
},
["Succionador abisal"] = {
1277679,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["¡Energía arcana!"] = {
1277682,
},
["Heraldo"] = {
1277683,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["Definitivamente no es una roca"] = {
1277697,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Marca tres estandartes en fila"] = {
1277699,
},
["Un poquito de dolor"] = {
1277700,
},
["Patada a la lata"] = {
1277701,
},
["Roca ambigua"] = {
1277702,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Tesoro de otro"] = {
1277704,
1277705,
},
["Llama fluida"] = {
1277706,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["Bestias valiosas"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Buscamentes"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Esporulado"] = {
1277745,
1277747,
1277761,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Logro completado"] = {
1277752,
},
["Destruir estandartes al finalizar"] = {
1277758,
},
["Recoger glorieta de Lunargenta dorada"] = {
1277766,
},
["Rasguñado"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Lanzar caja torácica"] = {
1277772,
1291596,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Conversación en esquife"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Golpe cortante brutal"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Transportando una batería etérea"] = {
1277801,
},
["Arrojar batería"] = {
1277802,
1278135,
1295003,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Cortador preciso"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Cortes feroces"] = {
1277809,
},
["Recoger cercado de jardín frondoso"] = {
1277810,
},
["Recoger maceta fúngica de jardín frondoso"] = {
1277811,
},
["Recoger pícnic fúngico de jardín frondoso"] = {
1277812,
},
["Recoger farol de flores de primavera"] = {
1277813,
},
["Recoger jardín de la tranquilidad de flores de primavera"] = {
1277814,
},
["Recoger estanque de flores de primavera"] = {
1277815,
},
["Recoger dosel de enrollaalmas"] = {
1277817,
},
["Recoger toldo de piel de serpiente plano"] = {
1277818,
1306508,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["¡Disparen TODO!"] = {
1277863,
},
["Agotar deflectores de energía"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["Agotar energía"] = {
1277875,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["Conjunto: Armadura refinada de buscapresa"] = {
1277891,
},
["Conjunto: Armadura delicada de buscapresa"] = {
1277892,
},
["Conjunto: Armadura rústica de buscapresa"] = {
1277893,
},
["Conjunto: Armadura pulida de buscapresa"] = {
1277894,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["Entrando..."] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Pezagalla"] = {
1277952,
},
["Invocar chispa de las sombras"] = {
1277954,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Recoger faroles de taberna colgantes pequeños"] = {
1277985,
},
["Recoger cúmulo de jardín grande de Bajíos Colmisalobre"] = {
1277986,
},
["Recoger cúmulo de jardín grande de cactus del Ventajo"] = {
1277987,
},
["Recoger cúmulo de jardín grande de flores del Ventajo"] = {
1277988,
},
["Recoger cúmulo de jardín grande de Generosidad de Tótem de Runa"] = {
1277989,
},
["Recoger cúmulo de jardín grande de Tierras Altas Riscoespina"] = {
1277990,
},
["Recoger cúmulo de jardín grande de Bancos Exteriores"] = {
1277991,
},
["Impulso con lanza"] = {
1277993,
1278006,
1278008,
},
["Recoger cúmulo de jardín grande de Punto del Fundador"] = {
1277994,
},
["Recoger cúmulo de jardín grande de Cuenca Xilobruma"] = {
1277995,
},
["Recoger cúmulo de jardín grande de Robles Dorados"] = {
1277996,
},
["Recoger cúmulo de jardín grande de Cresta Velopétreo"] = {
1277997,
},
["Recoger esquina de camino de adoquines de granito"] = {
1277998,
},
["Recoger arco de camino de adoquines de granito"] = {
1277999,
},
["Lanza arrojadiza"] = {
1278002,
1296395,
1296411,
1296414,
1296417,
},
["Energizar a Fractilus"] = {
1278007,
},
["Recoger faroles de taberna colgantes"] = {
1278013,
},
["Recoger faroles de taberna colgantes grandes"] = {
1278014,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Triturador de carne"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["Recoger altar del shul'ka"] = {
1278045,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["Deflectores potenciados"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Salva eterna"] = {
1278063,
1278064,
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["Efecto visual arcano aleatorio"] = {
1278071,
1278239,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Falla ley inestable"] = {
1278074,
},
["Serpientes contagiadas"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["Método de viaje de abundancia de Dundun"] = {
1278093,
1278094,
1278095,
1278096,
1278097,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["Dormir de área (TEST)"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["Caída de inmersión"] = {
1278147,
},
["Fauces del Vacío caótico"] = {
1278151,
1278152,
},
["Emparejar las cartas"] = {
1278155,
},
["Guía de Lindormi"] = {
1278156,
1284818,
},
["Lanzas de sombras"] = {
1278157,
1278160,
1278161,
},
["Exponiendo líneas ley"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Proyectos estudiantiles"] = {
1278216,
},
["[SOL] Reproducir película"] = {
1278217,
},
["Hongomanía"] = {
1278218,
},
["Sobrevivientes de la Guardia de las Sombras"] = {
1278219,
},
["Arrojar bocadillos espectrales"] = {
1278220,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Llevar barril etéreo"] = {
1278226,
1279058,
},
["Recoger camino largo de adoquines de granito"] = {
1278237,
},
["Recoger camino de adoquines de granito"] = {
1278238,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["Tránsito singular"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Accesorios de ritual"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["Explode TEST (Hufton)"] = {
1278262,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Alternar posición de haz alto"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Purificando altar"] = {
1278275,
1278928,
},
["Andanada de anulación"] = {
1278278,
1278279,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["Recoger trofeo resplandeciente de vencedor de Marcha sobre Quel'Danas"] = {
1278755,
},
["Recoger trofeo resplandeciente de vencedor de la Aguja del Vacío"] = {
1278757,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Aguja escarlata de Benthar"] = {
1278764,
1278765,
1287462,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Zarcillos"] = {
1278771,
},
["Favores malévolos"] = {
1278772,
1291098,
},
["Peligros en los alrededores"] = {
1278774,
},
["Campanas de alarma mágicas"] = {
1278775,
1291112,
},
["Tesoros de las profundidades"] = {
1278776,
1279964,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestaciones"] = {
1278786,
1291110,
},
["Resiliencia natural"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Aliado"] = {
1278793,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["Conjunto: Vestimentas de sumergidor"] = {
1278883,
},
["Conjunto: Vestiduras abundantes"] = {
1278884,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Guía onírica"] = {
1278886,
1278914,
1292031,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Tuberías de energía: explosión"] = {
1278890,
},
["Desfile de Lunargenta abundante"] = {
1278895,
},
["Festín floreciente abundante"] = {
1278909,
},
["Cosmético de teletransportación de Fuera de los límites"] = {
1278911,
},
["Activador de Fuera de los límites"] = {
1278912,
},
["Mezcla quel'dorei abundante"] = {
1278915,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Celebración de Harandar profusa"] = {
1278929,
},
["Disolver arcano"] = {
1278930,
},
["Choque arcano"] = {
1278936,
},
["Apariencia de jugador"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Vehículo con apariencia de jugador"] = {
1278966,
},
["Chirrido tembloroso"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["Elegir objetivo sustituto"] = {
1278993,
1297518,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Recoger ojo de Acherus"] = {
1278997,
},
["Recoger estante de crisoles votivos"] = {
1278998,
},
["Recoger muñeco de entrenamiento amani"] = {
1278999,
},
["Clarividencia de línea ley"] = {
1279026,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Barril energizado"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["¡Fragmentos de Dundun!"] = {
1279071,
},
["Estandarte de la Hueste Devoradora"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Invocación de Ulan"] = {
1279107,
},
["Túnel activo"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Salto de Ulan"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Agonía purificada"] = {
1279118,
1285770,
1285772,
1285774,
1285775,
1289759,
1289788,
1290103,
1322419,
},
["Festín de líneas ley"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Overol de alquimia thalassiano"] = {
1279123,
},
["Sombrero de chef thalassiano"] = {
1279124,
},
["Capota de encantador thalassiano"] = {
1279125,
},
["Capucha de herborista thalassiano"] = {
1279128,
},
["Hilos de sastre thalassiano"] = {
1279129,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Compañero enmascarado"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Sadismo placentero"] = {
1279189,
1279208,
1279211,
1279216,
},
["Omitir campaña para subir de nivel"] = {
1279190,
1291689,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Activador de área de rampa"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] Hookshot"] = {
1279217,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Caída de cadáveres"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["Canaliza el cosmos"] = {
1279247,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["Faro de fe"] = {
1279303,
},
["Recoger estufa élfica ornamentada"] = {
1279319,
},
["Seguido por el mal"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Pesadilla invocada"] = {
1279350,
},
["Sitio de ritual"] = {
1279351,
},
["Centinela petraforjado"] = {
1279352,
},
["Tentáculos enloquecedores"] = {
1279353,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["Aura genérica"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["Recoger candelabro de llama azul amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Recoger mesa cósmica ornamentada"] = {
1279376,
},
["Recoger parrilla de fogata del Ventajo"] = {
1279377,
},
["Recoger fardo de heno de Punto del Fundador"] = {
1279378,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Recoger farol de vela férreo"] = {
1279396,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["B1P, Agostador de almas"] = {
1279407,
},
["Presencia maldita"] = {
1279409,
1282280,
1303790,
},
["Temporizador de Enfurecer"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Transportando un fármaco fúngico"] = {
1279438,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Fármaco fúngico"] = {
1279443,
},
["Técnica secreta mejorada"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["En la Carrera Lanza Negra"] = {
1279458,
},
["Iris del olvido"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["Métodos de Niskara"] = {
1279510,
},
["Alimenta el Vacío"] = {
1279511,
1299724,
},
["Astroastilla"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Contrato ocular"] = {
1279521,
},
["Luego de Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["Bifurcación"] = {
1279590,
1279592,
1279624,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Runa de orbes tocados por el Vacío"] = {
1279596,
1286690,
1286716,
1286721,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["Runa de autoalivio"] = {
1279603,
1287908,
},
["Runa de coraza corrompida por el Vacío"] = {
1279604,
1287955,
},
["Runa de reflejos de lince"] = {
1279605,
1287978,
},
["Runa de poder crítico"] = {
1279609,
1287772,
},
["Runa de celeridad ardiente"] = {
1279610,
1287774,
},
["Runa de astucia magistral"] = {
1279612,
1287771,
},
["Runa de versatilidad marcial"] = {
1279613,
1287770,
},
["Runa de sobrecarga"] = {
1279614,
},
["Runa de energía residual"] = {
1279615,
},
["Runa de ecos"] = {
1279616,
1289063,
1303048,
1303071,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Algo que decir"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Reflejo sangriento"] = {
1279633,
1279656,
},
["Jin'dan dice"] = {
1279658,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Recoger pozo élfico elegante"] = {
1279661,
},
["Recoger establo de jardín frondoso"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Recoger vela campestre purificada"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Lancero de las sombras"] = {
1279668,
},
["Protocolo defensivo"] = {
1279669,
1283770,
},
["Recoger tótem territorial amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Recoger saco de dormir abierto de los elfos del Vacío"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Recoger cerca dorada de explorador luminante"] = {
1279674,
},
["Cargando la celda de maná sobrecargada"] = {
1279687,
1279689,
1282371,
},
["Hidratado"] = {
1279691,
1280337,
},
["Generación de portales"] = {
1279693,
},
["Portal a las Tierras de la Peste del Oeste"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["Añublo de cámara"] = {
1279708,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["Eres el objetivo de torretas de Tormenta del Vacío"] = {
1279714,
1279716,
},
["Grof acerca de Zul'jan"] = {
1279718,
},
["[DNT] Create Rune Object"] = {
1279720,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Summon"] = {
1279722,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Team Hide Time"] = {
1279723,
},
["[DNT] Flavor - Holding Rubble"] = {
1279724,
1283078,
},
["[DNT] Boss Room"] = {
1279731,
1280876,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spell Visual"] = {
1279734,
},
["Favor de posibilidades"] = {
1279742,
},
["Favor de entereza"] = {
1279744,
1279751,
},
["Favor de vitalidad"] = {
1279745,
1279748,
1279750,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka acerca de los desaparecidos"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Maldición del colmillo"] = {
1279766,
},
["[DNT] Conditional Event"] = {
1279771,
1279773,
1279956,
},
["[DNT] Tum Ook Rejected"] = {
1279772,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU WIN"] = {
1279774,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU LOST"] = {
1279775,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - IT'S A TIE"] = {
1279778,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Mensaje urgente de exploradora errante"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Paracaídas a gancho"] = {
1279801,
},
["Canalizar: Estrangular"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Orweyna's Beam [DNT]"] = {
1279806,
},
["Liadrin's Beam [DNT]"] = {
1279807,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Desprendimiento de rocas"] = {
1279809,
},
["Mara'kor dice"] = {
1279814,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Cancelar Aura bloqueadora"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
},
["[DNT] emote ping"] = {
1279914,
},
["[DNT] Damaged Fence Visuals"] = {
1279915,
},
["[DNT] Interact Sparkles (<20 yds)"] = {
1279916,
},
["[DNT] Skip Midnight Intro - Push Adventuring Quest"] = {
1279932,
},
["Inspiración ancestral"] = {
1279935,
},
["Portal a la Carrera Lanza Negra"] = {
1279936,
},
["[DNT] Soridormi Lounging"] = {
1279937,
},
["Haranir - WA Carry Vine (Upper Body Anim Kit) [DNT]"] = {
1279943,
},
["[DNT] Intro Skip - Soridormi - Cover"] = {
1279944,
},
["[DNT] Level Up Skip - Soridormi - Cover"] = {
1279946,
},
["Recupera enfocadores de línea ley para activar"] = {
1279951,
},
["Extracción de cartílago"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Cataplasma desintoxicante"] = {
1279975,
},
["Enter Follower Dungeon [DNT]"] = {
1279984,
},
["Seed of Corruption Is Out [DNT]"] = {
1279998,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Your Hide Time"] = {
1279999,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - TagsTest"] = {
1280000,
},
["[DNT] Orweyna Healing"] = {
1280005,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Pegamento para llave de arca"] = {
1280020,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["Caparazón cósmico"] = {
1280035,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Expulsión de sangre"] = {
1280039,
1298582,
},
["Traicionar a mentor"] = {
1280042,
},
["Fisura caótica"] = {
1280051,
1280054,
1280055,
1280224,
},
["Invocar - Ulan"] = {
1280056,
1280072,
1280094,
1289574,
},
["Play StayAwhile LOA - 2 [DNT]"] = {
1280058,
},
["Play StayAwhile LOA - 1 [DNT]"] = {
1280059,
},
["Enter Follower Dungeon - Maisara Caverns [DNT]"] = {
1280060,
},
["Misiles divinos"] = {
1280062,
},
["Corredor Lanza Negra"] = {
1280078,
1280079,
},
["Carga magnoestática"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Favores"] = {
1280098,
},
["Convocación de tropas"] = {
1280103,
},
["Fragmento descomunal"] = {
1280106,
1280107,
1280113,
1280119,
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Solo la cabeza"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Sendero arcoíris"] = {
1280126,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell, Large"] = {
1280129,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 5 stacks)"] = {
1280141,
},
["[DNT] Venom  Creation - Shadow"] = {
1280142,
},
["Familiar ígneo de Ofi"] = {
1280143,
},
["Invocar al familiar ígneo de Ofi"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["Sanación de chamán amani"] = {
1280151,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Extracción de cartílago (versión de máscara)"] = {
1280153,
},
["Marcar la máscara de Ofi"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Aplastamiento cáustico"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Augurios abundantes"] = {
1280165,
},
["Pergamino trol de rueda arcoíris"] = {
1280169,
},
["Rueda arcoíris"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Charco de veneno de Ula'tek"] = {
1280182,
},
["Erosionado"] = {
1280187,
},
["Atraparla..."] = {
1280190,
},
["Zul'jan, tras la cinemática"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Salto grácil"] = {
1280206,
1280207,
1280208,
1280209,
1280210,
1284987,
1284989,
},
["Efecto de estatua"] = {
1280251,
},
["Recoger espejo élfico purificado"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["[DNT] Have Bees"] = {
1280272,
},
["Destellos de flor"] = {
1280273,
},
["Generador de arcoíris"] = {
1280276,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Iniciar transporte"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Rastro de niebla"] = {
1280297,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Recoger estandarte de los Cinco Albores"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Recoger monolito ritual de Ula'tek"] = {
1280314,
},
["Recoger canalizador de erudito de venenos"] = {
1280315,
},
["[DNT] Murloc Wave Mythic"] = {
1280321,
},
["[DNT]Summon 5 Mythic"] = {
1280323,
},
["[DNT]Summon mythic fish"] = {
1280324,
},
["Reconocimiento con la tribu Amani"] = {
1280327,
},
["Reconocimiento con los Hara'ti"] = {
1280328,
},
["Reconocimiento de la Singularidad"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal a la gran carrera de Gnomeregan"] = {
1280335,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Destrozo del alba"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Babaexplosión"] = {
1280415,
1280422,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Silenciamiento neuronal"] = {
1280436,
},
["Advertencia de jefe - Crítica"] = {
1280439,
},
["Advertencia de jefe - Media"] = {
1280440,
},
["Advertencia de jefe - Menor"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Proyector gnomático"] = {
1280448,
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Aprender Buscar madera"] = {
1280456,
},
["Listo para rodar"] = {
1280462,
},
["Rueda trol"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["Conducto de Xoroth"] = {
1280482,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["¡Construye!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Recoger vela kaldorei purificada"] = {
1280494,
},
["[DNT] Mood Decor - NONE"] = {
1280495,
},
["[DNT] Mood Decor - 1 - Inky Black"] = {
1280496,
},
["[DNT] Mood Decor - 2 - Stinky Bright"] = {
1280497,
},
["[DNT] Mood Decor Player Choice"] = {
1280498,
},
["Mood - Stinky Brightness [DNT]"] = {
1280499,
},
["Void-Festered Wounds [DNT]"] = {
1280528,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Waves - Caustic Crush: Area Trigger + Sound"] = {
1280535,
},
["Capa de contrabandista"] = {
1280541,
},
["Mantón de agente de Lunargenta"] = {
1280542,
},
["Esclavina de explorador"] = {
1280543,
},
["Cubierta bordada de errante"] = {
1280544,
},
["Capa templada en sangre"] = {
1280545,
},
["Sudario de rompehechizos"] = {
1280546,
},
["Pulir arma"] = {
1280547,
},
["Vanguardia de la Luz"] = {
1280554,
},
["Baúl de suministros"] = {
1280556,
},
["Putritallo despreciable"] = {
1280560,
},
["Construcción improvisada"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["Test Remove Cosmic Shell"] = {
1280588,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["Jarra de taberna"] = {
1280595,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Proyección gnómica"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Atavío del Pacto Solargenta"] = {
1280609,
},
["Teletransportación de Mojo"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["Taza simple"] = {
1280627,
},
["[DNT] Fall"] = {
1280628,
},
["Buceador: puntos de CANCELACIÓN/RESTABLECIMIENTO"] = {
1280630,
},
["¡A punto de explorar!"] = {
1280640,
},
["¡Poder gnomo!"] = {
1280642,
1283443,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Ráfaga enervante"] = {
1280659,
},
["Presencia de la Mirada Oscura"] = {
1280663,
},
["Acceso concedido"] = {
1280667,
},
["¡Inmovilizado!"] = {
1280668,
},
["[DNT] Mood Decor - 3 - Sunset"] = {
1280671,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Hold Mug [DNT]"] = {
1280730,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Drink [DNT]"] = {
1280731,
},
["Mood - Sunset [DNT]"] = {
1280732,
},
["Blindaje abisal"] = {
1280733,
1280940,
},
["Barniz galáctico de Conquistador"] = {
1280759,
},
["Laca galáctica de Conquistador"] = {
1280764,
},
["Frío glacial"] = {
1280779,
},
["[DNT] Mood Decor - 4 - Midnight"] = {
1280782,
},
["Mood - Midnight [DNT]"] = {
1280783,
},
["[DNT] Random Chat - Targeted - Positive"] = {
1280798,
},
["[DNT] Ook Off"] = {
1280822,
},
["[DNT] Tum Ook Transform"] = {
1280823,
},
["[DNT] Frustrated"] = {
1280824,
},
["[DNT] Recently Rejected Tum"] = {
1280825,
},
["[dnt] Surge Visuals"] = {
1280847,
},
["Recoger manojos de heno sueltos"] = {
1280848,
},
["Cáliz sofisticado"] = {
1280849,
},
["Jarra pesada"] = {
1280850,
},
["Bandeja de bambú"] = {
1280851,
},
["Furia de la madre serpiente"] = {
1280852,
1282454,
},
["Pan rancio"] = {
1280854,
},
["Queso decorativo"] = {
1280855,
},
["Cadáver infectado de esporas"] = {
1280864,
1280883,
},
["Tomo de historiador"] = {
1280865,
},
["[DNT] Drowned"] = {
1280867,
},
["Secuestrar taumaturgo"] = {
1280870,
},
["Infección de esporas"] = {
1280873,
1280874,
1280877,
},
["Regeneración del Vacío"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT]Remove trigger"] = {
1280894,
},
["[DNT] End the Phase"] = {
1280898,
},
["[DNT] Hanging"] = {
1280899,
1280932,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Noot Mounts"] = {
1280901,
},
["[DNT] Vines"] = {
1280902,
1280903,
1280933,
1280944,
1280945,
},
["Apuesta de depredador"] = {
1280905,
},
["Salespuma ahogada"] = {
1280907,
1281536,
1281537,
1281540,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Recoger trofeo argénteo de vencedor de la Onirifalla"] = {
1280916,
},
["Recoger trofeo argénteo del vencedor de Marcha sobre Quel'Danas"] = {
1280917,
},
["Herida de filo de las sombras"] = {
1280919,
},
["[DNT] On Complete"] = {
1280920,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Favor de vigor"] = {
1280923,
1280924,
1280925,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["Manual de entrenamiento de los Caballeros de sangre"] = {
1280929,
},
["Tratado del escudero de la Mano de Plata"] = {
1280930,
},
["Paso reptante"] = {
1280936,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Eagle Glyph Green [DNT]"] = {
1280943,
},
["[DNT] Create Conversation Trigger"] = {
1280947,
},
["Wave Event Convo A [DNT]"] = {
1280948,
},
["Jarra imperial"] = {
1280950,
},
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Vine Strangle"] = {
1280957,
},
["[DNT] Kill Self"] = {
1280959,
},
["Dominio de estilos"] = {
1280961,
},
["Recoger pináculo sólido"] = {
1280962,
},
["Recoger pináculo elegante"] = {
1280964,
},
["Recoger chimenea extravagante"] = {
1280965,
},
["Recoger chimenea acampanada"] = {
1280966,
},
["Recoger chimenea alada sólida"] = {
1280967,
},
["Recoger chimenea majestuosa"] = {
1280968,
},
["Recoger chimenea alada"] = {
1280969,
},
["Recoger buhardilla abovedada"] = {
1280970,
},
["Recoger buhardilla majestuosa"] = {
1280971,
},
["Recoger ventana de fénix majestuosa"] = {
1280972,
},
["Recoger ventana de fénix abovedada"] = {
1280973,
},
["Recoger entrada sutil"] = {
1280974,
},
["Recoger entrada majestuosa"] = {
1280975,
},
["Recoger entrada elegante"] = {
1280976,
},
["Recoger techo abovedado"] = {
1280977,
1280984,
1280991,
1281073,
1281074,
1281075,
1281078,
1281081,
1281087,
1281088,
1281089,
1281090,
1281091,
1281107,
1281108,
1281109,
1281110,
1281111,
},
["Recoger grabados"] = {
1280978,
1280989,
1280990,
},
["Recoger techo facetado"] = {
1280979,
1280985,
1280994,
1281066,
1281067,
1281068,
1281071,
1281072,
1281082,
1281083,
1281084,
1281085,
1281086,
1281102,
1281103,
1281104,
1281105,
1281106,
},
["Recoger artesano"] = {
1280980,
1280986,
1280995,
},
["Recoger arcos"] = {
1280981,
1280987,
1280993,
},
["Recoger techo escalonado"] = {
1280982,
1280983,
1281003,
1281061,
1281062,
1281063,
1281064,
1281065,
1281092,
1281093,
1281094,
1281095,
1281096,
1281097,
1281098,
1281099,
1281100,
1281101,
},
["Recoger ventana de filigrana"] = {
1280996,
},
["Recoger ventana con macetero"] = {
1280997,
},
["Recoger ventana alada"] = {
1280998,
},
["Recoger buhardilla elegante"] = {
1280999,
},
["Recoger pináculo simple"] = {
1281000,
},
["Recoger pináculo facetado"] = {
1281001,
},
["Recoger pináculo arqueado"] = {
1281002,
},
["Recoger ventana de fénix abovedada - Ciruela"] = {
1281004,
},
["Recoger ventana de fénix majestuosa - Ciruela"] = {
1281005,
},
["Recoger ventana de fénix abovedada - Gris oscuro"] = {
1281006,
},
["Recoger ventana de fénix majestuosa - Gris oscuro"] = {
1281007,
},
["Recoger ventana de fénix abovedada - Esmeralda"] = {
1281008,
},
["Recoger ventana de fénix majestuosa - Esmeralda"] = {
1281009,
},
["Recoger ventana de fénix abovedada - Océano"] = {
1281011,
},
["Recoger ventana de fénix majestuosa - Océano"] = {
1281012,
},
["Taza rústica"] = {
1281013,
},
["Recoger ventana de fénix abovedada - Zafiro"] = {
1281014,
},
["Recoger ventana de fénix majestuosa - Zafiro"] = {
1281015,
},
["Recoger buhardilla majestuosa - Ciruela"] = {
1281016,
},
["Recoger buhardilla majestuosa - Gris oscuro"] = {
1281017,
},
["Recoger buhardilla majestuosa - Esmeralda"] = {
1281018,
},
["Recoger buhardilla majestuosa - Océano"] = {
1281019,
},
["Recoger buhardilla majestuosa - Zafiro"] = {
1281020,
},
["Recoger pináculo arqueado - Ciruela"] = {
1281021,
},
["Recoger pináculo arqueado - Carbón"] = {
1281022,
},
["Recoger pináculo arqueado - Esmeralda"] = {
1281023,
},
["Recoger pináculo arqueado - Océano"] = {
1281024,
},
["Recoger pináculo arqueado - Zafiro"] = {
1281025,
},
["Recoger buhardilla elegante - Ciruela"] = {
1281027,
},
["Recoger buhardilla abovedada - Ciruela"] = {
1281028,
},
["Recoger buhardilla elegante - Gris oscuro"] = {
1281029,
},
["Recoger buhardilla abovedada - Gris oscuro"] = {
1281030,
},
["Recoger buhardilla elegante - Esmeralda"] = {
1281031,
},
["Recoger buhardilla abovedada - Esmeralda"] = {
1281032,
},
["Recoger buhardilla elegante - Océano"] = {
1281033,
},
["Recoger buhardilla abovedada - Océano"] = {
1281034,
},
["Recoger buhardilla elegante - Zafiro"] = {
1281035,
},
["Recoger buhardilla abovedada - Zafiro"] = {
1281036,
},
["Recoger pináculo simple - Ciruela"] = {
1281038,
},
["Recoger pináculo facetado - Ciruela"] = {
1281039,
},
["Recoger pináculo sólido - Ciruela"] = {
1281040,
},
["Recoger pináculo elegante - Ciruela"] = {
1281041,
},
["Recoger pináculo simple - Gris oscuro"] = {
1281042,
},
["Recoger pináculo facetado - Gris oscuro"] = {
1281043,
},
["Recoger pináculo sólido - Gris oscuro"] = {
1281044,
},
["Recoger pináculo elegante - Gris oscuro"] = {
1281045,
},
["Recoger pináculo simple - Esmeralda"] = {
1281046,
},
["Recoger pináculo facetado - Esmeralda"] = {
1281047,
},
["Cría de aladía"] = {
1281048,
},
["Recoger pináculo sólido - Esmeralda"] = {
1281049,
},
["Recoger pináculo elegante - Esmeralda"] = {
1281050,
},
["Recoger pináculo simple - Océano"] = {
1281051,
},
["Recoger pináculo facetado - Océano"] = {
1281052,
},
["Recoger pináculo sólido - Océano"] = {
1281053,
},
["Recoger pináculo elegante - Océano"] = {
1281054,
},
["Recoger pináculo simple - Zafiro"] = {
1281056,
},
["Recoger pináculo facetado - Zafiro"] = {
1281057,
},
["Recoger pináculo sólido - Zafiro"] = {
1281058,
},
["Recoger pináculo elegante - Zafiro"] = {
1281060,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones01.M2"] = {
1281076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones02.M2"] = {
1281077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones03.M2"] = {
1281079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones04.M2"] = {
1281080,
},
["Recoger entrada elegante - Ciruela"] = {
1281112,
},
["Recoger entrada elegante - Gris oscuro"] = {
1281113,
},
["Recoger entrada elegante - Esmeralda"] = {
1281114,
},
["Recoger entrada elegante - Océano"] = {
1281115,
},
["Recoger entrada elegante - Zafiro"] = {
1281116,
},
["Recoger entrada majestuosa - Ciruela"] = {
1281117,
},
["Recoger entrada majestuosa - Gris oscuro"] = {
1281118,
},
["Recoger entrada majestuosa - Esmeralda"] = {
1281119,
},
["Recoger entrada majestuosa - Océano"] = {
1281120,
},
["Recoger entrada majestuosa - Zafiro"] = {
1281121,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Recoger chimenea de piedra - Nuez moscada"] = {
1281125,
},
["Recoger chimenea de piedra - Óxido"] = {
1281126,
},
["Recoger chimenea de piedra - Océano"] = {
1281127,
},
["Recoger chimenea de piedra - Mostaza"] = {
1281128,
},
["Recoger chimenea de piedra - Verde bosque"] = {
1281129,
},
["Recoger entrada de chatarra - Nuez moscada"] = {
1281130,
},
["Recoger entrada de chatarra - Óxido"] = {
1281132,
},
["Recoger entrada de chatarra - Océano"] = {
1281133,
},
["Recoger entrada de chatarra - Mostaza"] = {
1281134,
},
["Recoger entrada de chatarra - Verde bosque"] = {
1281135,
},
["Recoger entrada de puente levadizo - Óxido"] = {
1281136,
},
["Recoger entrada de puente levadizo - Nuez moscada"] = {
1281137,
},
["Recoger entrada de puente levadizo - Océano"] = {
1281138,
},
["Recoger entrada de puente levadizo - Mostaza"] = {
1281139,
},
["Recoger entrada de puente levadizo - Verde bosque"] = {
1281140,
},
["Recoger entrada cubierta - Nuez moscada"] = {
1281141,
},
["Recoger entrada cubierta - Óxido"] = {
1281142,
},
["Recoger entrada cubierta - Océano"] = {
1281143,
},
["Recoger entrada cubierta - Mostaza"] = {
1281144,
},
["Recoger entrada cubierta - Verde bosque"] = {
1281145,
},
["Recoger madera del bosque"] = {
1281146,
1281149,
1281152,
},
["Recoger ornamentos"] = {
1281147,
1281150,
1281153,
},
["Recoger piedra"] = {
1281148,
1281151,
1281154,
},
["Recoger chimenea de madera - Violeta"] = {
1281155,
},
["Recoger chimenea de madera - Nuez moscada"] = {
1281156,
},
["Recoger chimenea de madera - Verde bosque"] = {
1281157,
},
["Recoger chimenea de madera - Ciruela"] = {
1281158,
},
["Recoger chimenea de madera - Océano"] = {
1281159,
},
["Recoger chimenea de madera - Ocre"] = {
1281160,
},
["Recoger chimenea antigua alta - Violeta"] = {
1281161,
},
["Recoger chimenea antigua alta - Nuez moscada"] = {
1281162,
},
["Recoger chimenea antigua alta - Verde bosque"] = {
1281163,
},
["Recoger chimenea antigua alta - Ciruela"] = {
1281164,
},
["Recoger chimenea antigua alta - Océano"] = {
1281165,
},
["Recoger chimenea antigua alta - Ocre"] = {
1281166,
},
["Recoger chimenea rústica - Violeta"] = {
1281167,
},
["Recoger chimenea rústica - Nuez moscada"] = {
1281168,
},
["Recoger chimenea rústica - Verde bosque"] = {
1281169,
},
["Recoger chimenea rústica - Ciruela"] = {
1281170,
},
["Recoger chimenea rústica - Océano"] = {
1281171,
},
["Recoger chimenea rústica - Ocre"] = {
1281172,
},
["Recoger chimenea ornamentada - Violeta"] = {
1281173,
},
["Recoger chimenea ornamentada - Nuez moscada"] = {
1281174,
},
["Recoger chimenea ornamentada - Verde bosque"] = {
1281175,
},
["Recoger chimenea ornamentada - Ciruela"] = {
1281176,
},
["Recoger chimenea ornamentada - Océano"] = {
1281177,
},
["Estado crítico"] = {
1281178,
1281184,
1284702,
},
["Recoger chimenea ornamentada - Ocre"] = {
1281179,
},
["Recoger chimenea antigua baja - Violeta"] = {
1281180,
},
["Recoger chimenea antigua baja - Nuez moscada"] = {
1281181,
},
["Recoger chimenea antigua baja - Verde bosque"] = {
1281182,
},
["Recoger chimenea antigua baja - Ciruela"] = {
1281183,
},
["Recoger chimenea antigua baja - Océano"] = {
1281185,
},
["Recoger chimenea antigua baja - Ocre"] = {
1281186,
},
["Recoger entrada de madera del bosque - Violeta"] = {
1281187,
},
["Recoger entrada de madera del bosque - Nuez moscada"] = {
1281188,
},
["Recoger entrada de madera del bosque - Verde bosque"] = {
1281189,
},
["Recoger entrada de madera del bosque - Ocre"] = {
1281190,
},
["Recoger entrada de madera del bosque - Ciruela"] = {
1281191,
},
["Recoger entrada de madera del bosque - Océano"] = {
1281192,
},
["Recoger entrada ornamentada - Violeta"] = {
1281193,
},
["Recoger entrada ornamentada - Nuez moscada"] = {
1281195,
},
["Recoger entrada ornamentada - Verde bosque"] = {
1281196,
},
["Recoger entrada ornamentada - Ocre"] = {
1281197,
},
["Recoger entrada ornamentada - Ciruela"] = {
1281198,
},
["Recoger entrada ornamentada - Océano"] = {
1281199,
},
["Recoger entrada rústica - Violeta"] = {
1281200,
},
["Recoger entrada rústica - Nuez moscada"] = {
1281201,
},
["Recoger entrada rústica - Verde bosque"] = {
1281202,
},
["Recoger entrada rústica - Ocre"] = {
1281203,
},
["Recoger entrada rústica - Ciruela"] = {
1281204,
},
["Recoger entrada rústica - Oceano"] = {
1281205,
},
["Recoger techo de madera del bosque"] = {
1281206,
1281207,
1281208,
1281209,
1281210,
1281211,
1281224,
1281225,
1281226,
1281227,
1281228,
1281229,
1281242,
1281244,
1281245,
1281246,
1281247,
1281248,
},
["Recoger techo ornamentado"] = {
1281212,
1281213,
1281214,
1281215,
1281216,
1281217,
1281230,
1281231,
1281232,
1281233,
1281234,
1281235,
1281249,
1281250,
1281251,
1281252,
1281253,
1281254,
},
["Recoger techo rústico"] = {
1281218,
1281219,
1281220,
1281221,
1281222,
1281223,
1281236,
1281237,
1281238,
1281239,
1281240,
1281241,
1281255,
1281256,
1281257,
1281258,
1281259,
1281260,
},
["Recoger buhardilla de madera del bosque - Violeta"] = {
1281261,
},
["Recoger buhardilla de madera del bosque - Nuez moscada"] = {
1281262,
},
["Recoger buhardilla de madera del bosque - Verde bosque"] = {
1281263,
},
["Recoger buhardilla de madera del bosque - Ocre"] = {
1281264,
},
["Recoger buhardilla de madera del bosque - Ciruela"] = {
1281265,
},
["Recoger buhardilla de madera del bosque - Océano"] = {
1281266,
},
["Recoger buhardilla antigua"] = {
1281267,
},
["Recoger buhardilla ornamentada - Violeta"] = {
1281268,
},
["Recoger buhardilla ornamentada - Nuez moscada"] = {
1281269,
},
["Recoger buhardilla ornamentada - Verde bosque"] = {
1281270,
},
["Recoger buhardilla ornamentada - Ocre"] = {
1281271,
},
["Recoger buhardilla ornamentada - Ciruela"] = {
1281272,
},
["Recoger buhardilla ornamentada - Océano"] = {
1281273,
},
["Recoger torre de madera del bosque - Violeta"] = {
1281274,
},
["Recoger torre de madera del bosque - Nuez moscada"] = {
1281275,
},
["Recoger torre de madera del bosque - Verde bosque"] = {
1281276,
},
["Recoger torre de madera del bosque - Ocre"] = {
1281277,
},
["Recoger torre de madera del bosque - Ciruela"] = {
1281278,
},
["Recoger torre de madera del bosque - Océano"] = {
1281279,
},
["Recoger torre de madera ornamentada - Violeta"] = {
1281280,
},
["Recoger torre de madera ornamentada - Nuez moscada"] = {
1281281,
},
["Recoger torre de madera ornamentada - Verde bosque"] = {
1281282,
},
["Recoger torre de madera ornamentada - Ocre"] = {
1281283,
},
["Recoger torre de madera ornamentada - Ciruela"] = {
1281284,
},
["Recoger torre de madera ornamentada - Océano"] = {
1281285,
},
["Recoger torre de piedra rústica - Violeta"] = {
1281286,
},
["Recoger torre de piedra rústica - Nuez moscada"] = {
1281287,
},
["Recoger torre de piedra rústica - Verde bosque"] = {
1281288,
},
["Recoger torre de piedra rústica - Ocre"] = {
1281289,
},
["Recoger torre de piedra rústica - Ciruela"] = {
1281290,
},
["Recoger torre de piedra rústica - Océano"] = {
1281291,
},
["Recoger torre de madera rústica - Violeta"] = {
1281292,
},
["Recoger torre de madera rústica - Nuez moscada"] = {
1281293,
},
["Recoger torre de madera rústica - Verde bosque"] = {
1281294,
},
["Sector de Observación"] = {
1281747,
},
["Recoger torre de madera rústica - Ocre"] = {
1281295,
},
["Recoger torre de madera rústica - Ciruela"] = {
1281296,
},
["Recoger torre de madera rústica - Océano"] = {
1281297,
},
["Recoger torre de piedra ornamentada - Violeta"] = {
1281298,
},
["Recoger torre de piedra ornamentada - Nuez moscada"] = {
1281299,
},
["Bramido de Nalorakk"] = {
1281300,
},
["Recoger torre de piedra ornamentada - Verde bosque"] = {
1281301,
},
["Recoger torre de piedra ornamentada - Ocre"] = {
1281302,
},
["Recoger torre de piedra ornamentada - Ciruela"] = {
1281303,
},
["Recoger torre de piedra ornamentada - Océano"] = {
1281304,
},
["Recoger ventana de madera del bosque"] = {
1281305,
},
["Recoger ventana antigua"] = {
1281306,
},
["Recoger ventana arqueada"] = {
1281307,
},
["Recoger ventana con entramado"] = {
1281308,
},
["Recoger ventana ornamentada"] = {
1281309,
},
["[no visual][DNT] Target by iceGround within 30s"] = {
1281310,
},
["[no visual][DNT] Target by Calling within 30s"] = {
1281311,
},
["[no visual][DNT] Target by mythic bubble within 30s"] = {
1281312,
},
["Jarra pesada para beber"] = {
1281320,
},
["Recoger manojos de heno dispersos"] = {
1281321,
},
["Recoger manojos de heno arrastrados por el viento"] = {
1281322,
},
["Recoger manojos de heno pisoteados"] = {
1281323,
},
["Recoger farol de Punto del Fundador montado"] = {
1281324,
},
["Recoger farol de taberna montado"] = {
1281325,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Receptáculo oxidado"] = {
1281328,
},
["Adorno ilusorio conjurado: Luz floreciente"] = {
1281332,
},
["Adorno ilusorio conjurado: Abrazo de la naturaleza"] = {
1281333,
},
["Adorno ilusorio conjurado: Tocado por el Vacío"] = {
1281334,
},
["Invocar vitela"] = {
1281335,
1281336,
1281337,
},
["[DNT]Water Higher out of combat"] = {
1281338,
},
["[DNT] Decimus LBR Transition VFX"] = {
1281339,
},
["Códice interminable de luz floreciente"] = {
1281342,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["Códice interminable de gracia de la naturaleza"] = {
1281348,
},
["Códice interminable de toque del Vacío"] = {
1281349,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Recoger códice interminable de luz floreciente"] = {
1281355,
},
["Recoger códice interminable de gracia de la naturaleza"] = {
1281356,
},
["Recoger códice interminable de toque del Vacío"] = {
1281357,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["[DNT] Jungle Spore"] = {
1281366,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Sumersión en el Vacío"] = {
1281371,
1281375,
1287837,
},
["Atraer Vacío"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Boss Kill RP Event"] = {
1281387,
},
["Recoger trofeo argénteo de vencedor de la Aguja del Vacío"] = {
1281392,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Reliquia antigua"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Abismos de pretemporada de Midnight"] = {
1281407,
1304440,
},
["[DNT] Diver Suit - Speed"] = {
1281414,
},
["[DNT] Red Armor"] = {
1281415,
},
["[DNT] Black Armor"] = {
1281416,
},
["[DNT] White Armor"] = {
1281417,
},
["[DNT] Green Armor"] = {
1281418,
},
["[DNT] Purple Armor"] = {
1281419,
},
["Lanzas del Vacío"] = {
1281420,
1281423,
},
["Necro Explosion - Destroyed - Way Smaller [DNT]"] = {
1281422,
},
["Ritual Underway [DNT]"] = {
1281432,
},
["[DNT] Play Soundkit - Invite Guest Kill Credit Sound"] = {
1281433,
},
["Carrying items [DNT]"] = {
1281451,
},
["Vaso para cócteles"] = {
1281452,
},
["Rupturas del Vacío"] = {
1281453,
},
["Ventaja umbría"] = {
1281468,
},
["Fel Channeling [DNT]"] = {
1281476,
},
["[DNT] Conversations"] = {
1281487,
1281492,
1281493,
1281494,
1281495,
1287239,
1288860,
},
["[DNT] Sitting"] = {
1281489,
},
["[DNT] Flower Invis Bunny FX"] = {
1281491,
},
["Pieza cosmética"] = {
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
},
["[DNT] Achievement - A Most Violent Loa"] = {
1281499,
},
["[DNT] Bee Pings Flowers"] = {
1281500,
},
["[DNT] Ping Star"] = {
1281501,
},
["[DNT] Flowers Pollinated Aura"] = {
1281502,
},
["[DNT] Flowers Pollinated Cover"] = {
1281504,
},
["Escudo de emergencia"] = {
1281506,
},
["Ira del protector"] = {
1281509,
1281510,
1292350,
1292379,
1292380,
1292382,
1292386,
1292392,
1292413,
1292414,
1292415,
1292416,
1292418,
1292421,
1292422,
1292425,
1292472,
1292473,
},
["Ida y vuelta al infierno"] = {
1281511,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Dar órdenes al lince"] = {
1281515,
},
["Arma infundida con Vacío"] = {
1281517,
1281760,
},
["Hondazo de alga"] = {
1281521,
},
["Velo cinéreo"] = {
1281528,
},
["Acometida del olvido"] = {
1281532,
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guía de la cosecha"] = {
1281572,
1281573,
},
["Ataduras de vacioluz"] = {
1281574,
1281580,
1281581,
},
["Zarpazo de gravedad"] = {
1281582,
},
["Cazaserpientes"] = {
1281600,
},
["Picada relámpago"] = {
1281602,
1281605,
},
["Palidecer"] = {
1281638,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Punición abrasadora"] = {
1281657,
},
["Por poco..."] = {
1281658,
},
["Ayudar a Noot"] = {
1281659,
},
["[DNT] Zul'jarra Fight Complete"] = {
1281660,
},
["[DNT] Noot Talk"] = {
1281661,
},
["[DNT] Despawn Noot Summon"] = {
1281662,
},
["[DNT] No Monologuing"] = {
1281664,
},
["[DNT] Zul'jarra Guardian"] = {
1281665,
},
["[DNT] Zul'jarra maintain"] = {
1281666,
},
["Tabla de quesos"] = {
1281667,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Faro encendido"] = {
1281673,
1281674,
},
["Cristal de Lunargenta encantado"] = {
1281676,
},
["Cajón de suministros de Lunargenta"] = {
1281677,
},
["Farol thalassiano encantado"] = {
1281678,
},
["Tomo thalassiano encantado"] = {
1281679,
},
["Equipo de anotación encantado"] = {
1281680,
},
["[DNT] 6"] = {
1281681,
},
["[DNT] Spell 1"] = {
1281683,
},
["[DNT] Spell 2"] = {
1281684,
},
["[DNT] 3"] = {
1281685,
},
["[DNT] 4"] = {
1281686,
1281687,
1281688,
},
["Nutriendo"] = {
1281689,
},
["Enriqueciendo"] = {
1281690,
},
["Cenizas de Jan'alai"] = {
1281691,
1287065,
},
["[DNT] Palim died"] = {
1281697,
},
["Ping 10yd [DNT]"] = {
1281698,
},
["Ping Vision [DNT]"] = {
1281699,
},
["Ping Anywhere [DNT]"] = {
1281700,
},
["Dona cocida en exceso"] = {
1281702,
},
["Portal a Feeris"] = {
1281721,
1281722,
1281723,
1281732,
1281733,
1281741,
1281753,
1281754,
1281755,
1281757,
},
["Haz gélido"] = {
1281724,
1292229,
1293929,
1293931,
1293932,
1294119,
},
["<DNT> Fog Turned On"] = {
1281726,
},
["Erradicación"] = {
1281727,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Paquete de suministros de aprendiz ávido"] = {
1281792,
},
["Escudo torrencial"] = {
1281803,
},
["Teletransporte al Nido del Amo"] = {
1281818,
1281819,
},
["Tempestad devastadora"] = {
1281841,
1281897,
1281900,
},
["Objetivo pequeño de Frenesí aplastante"] = {
1281850,
},
["Constellarium"] = {
1281855,
},
["Abrumado por el Vacío"] = {
1281875,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["[DNT] Spell 2A"] = {
1281892,
},
["[DNT] Spell 2B"] = {
1281893,
},
["[DNT] Spell 2C"] = {
1281894,
},
["[DNT] Spell 2D"] = {
1281895,
},
["[DNT]Wind Wall Visual"] = {
1281904,
1319198,
},
["Espuma de plaga"] = {
1281907,
1281908,
1281910,
1281913,
1281925,
1282078,
1295672,
},
["Borramente"] = {
1281909,
},
["Recordar"] = {
1281915,
},
["Viento tenaz"] = {
1281919,
},
["Antídoto A de Ula'tek"] = {
1281936,
},
["Antídoto B de Ula'tek"] = {
1281938,
},
["Antídoto C de Ula'tek"] = {
1281939,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Interact"] = {
1281944,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Spawn Spell"] = {
1281968,
},
["[DNT] Disable VO"] = {
1281970,
1311011,
},
["[DNT] Credit Timer and Convo cleanup"] = {
1281977,
},
["Range Buff [DNT]"] = {
1281980,
},
["Fade to Black [DNT]"] = {
1281983,
},
["Ride Me [DNT]"] = {
1281984,
1281985,
},
["Teleport to Ground [DNT]"] = {
1281989,
},
["Threat Reduction [DNT]"] = {
1281990,
},
["Update All - Self [DNT]"] = {
1281992,
},
["Dummy - Zul'jan Boss - Visibility Aura [DNT]"] = {
1281993,
},
["[DNT] Teleport to Korthia"] = {
1281996,
},
["Recordado"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["Charco abisal"] = {
1282004,
1282006,
1282008,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Banco animado"] = {
1282018,
1282100,
},
["Summon Add 06"] = {
1282025,
1282026,
},
["La Fuente Oscura"] = {
1282027,
1282028,
},
["Collar de Blinky"] = {
1282029,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Camino a la Fuente Oscura"] = {
1282034,
1282035,
1282036,
1282037,
1282039,
1282040,
1282043,
1282047,
1282048,
1282049,
1282052,
1284589,
1286406,
1292420,
},
["Vorasius"] = {
1282041,
},
["Rey Caído Salhadaar"] = {
1282042,
},
["Arma de asedio"] = {
1282045,
},
["[DNT] Switch Seat Dummy"] = {
1282063,
},
["[DNT]Stabilizing Singularity"] = {
1282064,
},
["[DNT] Tomb Time"] = {
1282066,
1282072,
},
["Mirada de Ula'tek"] = {
1282070,
1282080,
1282084,
1282087,
1308812,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Mirada ardiente de Ula'tek"] = {
1282086,
1308810,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - WALKING"] = {
1282088,
},
["[DNT] Soulcoil FX - Base"] = {
1282098,
},
["[DNT] Despawn Tomb Time"] = {
1282101,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Temp Root"] = {
1282104,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Néctar de flor reliquia"] = {
1282111,
},
["Infección adaptable"] = {
1282114,
1282116,
1282117,
1282159,
1282184,
1298788,
},
["Llamas de Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Salto desesperado"] = {
1282139,
1282140,
1285968,
},
["[DNT] Alndust Split"] = {
1282142,
},
["[DNT] Housing - Tutorials - Feathering the Nest Failsafe - Launch"] = {
1282145,
},
["[DNT] Feathering the Nest Failsafe"] = {
1282146,
},
["[DNT] Cancel Spear Aura"] = {
1282150,
},
["[DNT] This Old Hearth Fixup"] = {
1282153,
},
["[DNT] Summon Nightmare Cache"] = {
1282157,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass"] = {
1282158,
},
["Explosión floreciente"] = {
1282160,
1282161,
1282162,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Inmune al daño"] = {
1282186,
},
["Apocalipsis del Vacío"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["Fuerza en las sombras"] = {
1282201,
1294288,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Idioma hara'ni"] = {
1282215,
},
["Collect DO NOT USE - new asset coming - Well-Lit Incontinental Couch"] = {
1282216,
},
["Cosmetic - On Fire [DNT]"] = {
1282219,
1303784,
},
["Cleanup After Cutscene SFO - Cancel Version [DNT]"] = {
1282220,
},
["[DNT] Give Vista Point Rep"] = {
1282224,
1282225,
1282226,
1282227,
},
["¡Atravesado por una lanza!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["Núcleos del Vacío"] = {
1282246,
},
["Núcleo del Vacío"] = {
1282247,
1282248,
1282250,
},
["Fisión cósmica"] = {
1282249,
1282372,
1282390,
},
["[DNT] Talking Head: Scenario C3 S2"] = {
1282255,
},
["[DNT] Talking Head: Scenario C4 S2"] = {
1282257,
},
["[DNT] Talking Head: ZA Scenario C1 S4"] = {
1282261,
},
["Impacto del alma"] = {
1282263,
},
["Destrero de hierro gilneano"] = {
1282268,
},
["Núcleo cargado"] = {
1282269,
1282373,
1282375,
},
["Corte doble"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["Caballo de servicio de viajante de Molino Ámbar"] = {
1282274,
},
["Caballo de servicio de rebelde de Piroleña"] = {
1282275,
},
["Caballo de servicio de partidario de Gilneas"] = {
1282276,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Presa aferrada"] = {
1282285,
},
["Inundación de floraluz"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Familiar eléctrico de Ofi"] = {
1282299,
},
["Invocar al familiar eléctrico de Ofi"] = {
1282310,
},
["Fulminación de Atal'Utek"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Ayuda de centinelas"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Vorágine implacable"] = {
1282364,
1282365,
1282368,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Cosmético - Estado alfa 15% en sigilo"] = {
1282379,
},
["Arrojar panal"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Cosecha de núcleos"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Conjunto: Ropa casual de partidario de Gilneas"] = {
1282420,
},
["Conjunto: Ropa casual de partidario de Piedra Ígnea"] = {
1282421,
},
["Conjunto: Ropa casual de rebelde de Piroleña"] = {
1282424,
},
["Conjunto: Atuendo de viajante de Molino Ámbar"] = {
1282426,
},
["Sangre supurante"] = {
1282427,
1282480,
1282484,
1282499,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["Crea una celda de maná sobrecargada"] = {
1282438,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Recoger farol de estilo Tiffin sin'dorei"] = {
1282449,
},
["Ramandril lomoflor"] = {
1282450,
},
["Ramandril lomodorado"] = {
1282453,
},
["Golpeador de domo sempinúcleo"] = {
1282455,
},
["P.G. x3"] = {
1282456,
},
["Rifle de competidor thalassiano"] = {
1282457,
},
["Mareo leve"] = {
1282462,
},
["Abeja destructora"] = {
1282471,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Colmillos del Altar Serpenteante"] = {
1282487,
1282500,
1282512,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Favor de perseverancia"] = {
1282488,
1282490,
},
["Favor de prontitud"] = {
1282491,
1282492,
},
["Favor de prosperidad"] = {
1282493,
1282494,
1286184,
1286218,
},
["Favor de gloria"] = {
1282496,
1282497,
},
["Dominio de Argus: Lady Sacrolátigo"] = {
1282501,
},
["Dominio de Argus: Bruja suprema Alythess"] = {
1282502,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Toxina doblecolmillo"] = {
1282520,
1283345,
1283356,
1300322,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["Cancelar invis."] = {
1282524,
},
["Cosmético - Interrumpible con llave inglesa"] = {
1282575,
},
["Suicidio fantasmal"] = {
1282578,
},
["Piedra de balasto"] = {
1282581,
},
["Construyendo un lanzahielo"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Suelta el cañón"] = {
1282586,
},
["Fuentes de locura"] = {
1282589,
1282596,
1282599,
1282613,
1282667,
1282673,
},
["Invocar cartera"] = {
1282592,
},
["Toque de apatía"] = {
1282593,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Bilis catalítica"] = {
1282601,
1282602,
1282616,
1282622,
1282874,
1282931,
1287540,
},
["Maná interrumpido"] = {
1282604,
1282605,
1282610,
},
["[DNT] Cosmetic - Scroll check"] = {
1282614,
},
["[PH] Attacker Aura - Tree B"] = {
1282630,
},
["[PH] Attacker Aura - Heating Up - Tree B"] = {
1282632,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["Cuervos de luz de luna"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["A quemarropa"] = {
1282658,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["Contrarreloj"] = {
1282696,
},
["Patrullas"] = {
1282714,
1291109,
},
["Cadáver maculado"] = {
1282716,
1290671,
},
["Cadáveres maculados"] = {
1282739,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Corazón de la manada"] = {
1282747,
},
["Desdén del guardián"] = {
1282750,
1282751,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Núcleo del Vacío ascendente"] = {
1282778,
},
["Forjado por el Vacío ascendente"] = {
1282784,
1282787,
1282876,
},
["Recoger alfombra de jardín frondoso"] = {
1282788,
},
["Pergamino de reflejo"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["[DNT] Jump to Surface"] = {
1282833,
},
["[DNT] Jump to Surface - Knockback"] = {
1282835,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["Botas de pesca de Gral"] = {
1282846,
},
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Detonación de Luz"] = {
1282868,
},
["Veneno corroyente"] = {
1282869,
1282873,
},
["Velocidad de distorsión"] = {
1282875,
},
["Ráfaga de línea ley"] = {
1282880,
},
["Situaciones del Desafío de estilos"] = {
1282881,
},
["Equipar atuendo de transfiguración del Desafío de estilos"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Comunión felina"] = {
1282885,
},
["Resguardo de polvo de Aln fugaz"] = {
1282888,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Arrival"] = {
1282896,
},
["DNT [Send Event]"] = {
1282898,
},
["Detonación del Vacío"] = {
1282899,
},
["[DNT] Cosmetic - Diver Helm"] = {
1282900,
},
["Sentarse + Pescar"] = {
1282907,
},
["[DNT] Port to Orgrimmar"] = {
1282908,
},
["[DNT] Port to Stormwind"] = {
1282910,
},
["[DNT] Flag Tracking Quest - 95247"] = {
1282912,
},
["Caldero burbujeante"] = {
1282916,
1282918,
1282935,
1285454,
1285455,
1288464,
1288466,
1291787,
1291788,
1291790,
1291814,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["Marcador de puerta"] = {
1282928,
1291124,
1291125,
1291126,
},
["Fuente de almas tormentosa"] = {
1282932,
1282934,
1282942,
1282954,
1282955,
1282963,
1282965,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Halcón zancudo corrompido por el Vacío"] = {
1282936,
},
["Aluvión criofilo"] = {
1282937,
1282945,
1282947,
},
["[DNT] Boss Emote - Ambush"] = {
1282939,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Excellence"] = {
1282940,
1294416,
1294418,
1294425,
},
["Debilidad acumulada"] = {
1282944,
},
["Tesoro de héroe"] = {
1282946,
},
["Abrepuertas"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Control de acceso"] = {
1282960,
1282961,
1282962,
},
["Orbes propagatormenta"] = {
1282967,
1282968,
1282969,
1282970,
},
["Influencia oscura"] = {
1282981,
1282982,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["Lanzar glándula de voltitripas"] = {
1282990,
},
["[DNT] Feed Credit Ping"] = {
1282992,
},
["[DNT] Shark Explode"] = {
1282998,
},
["[DNT] Shark Explode - Scale"] = {
1282999,
},
["[DNT] Talking Head: Scenario C3 S4"] = {
1283000,
},
["Conjunto: Guardia de caminasol azul"] = {
1283002,
},
["Ofrendas máximas obtenidas"] = {
1283004,
},
["Veneno lacerante"] = {
1283005,
},
["[DNT] Shark Explode - Missiles"] = {
1283015,
},
["[DNT] Kill Credit - Agility Course - Checkpoint"] = {
1283025,
},
["[DNT] Kill Credit - Agility Course - End"] = {
1283026,
},
["Trigger IGC - TSA [DNT]"] = {
1283035,
},
["Cielos rasgados por líneas ley"] = {
1283036,
},
["[DNT] Feed - Override Aura"] = {
1283056,
},
["[DNT] Kill Credit: Shark"] = {
1283059,
},
["[DNT Spawn Storm LT"] = {
1283063,
},
["Sszorak"] = {
1283077,
1286036,
},
["Descarga aojadora"] = {
1283079,
},
["Monstruosidad mutagénica"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Regeneración mutante"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["Zan"] = {
1283105,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Atadura venenosa"] = {
1283131,
},
["Arrastre de contracorriente"] = {
1283138,
1283303,
1283310,
},
["Colisión sondeadora"] = {
1283139,
},
["Oleada torrencial"] = {
1283140,
1283149,
1283243,
1311644,
1311679,
},
["Embeber"] = {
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
["Combinar fragmentos del Vacío ascendentes"] = {
1283168,
},
["[DNT] Toxic Water"] = {
1283230,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A: Spawn Spell"] = {
1283232,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A1: Interact"] = {
1283235,
},
["GENERIC Spell Visual: Poof"] = {
1283240,
},
["[DNT] Wolf Pup Color Shift"] = {
1283245,
1283445,
1283446,
1283449,
1283451,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A2: Interact"] = {
1283256,
},
["[dnt] Arcane Conduit Knockback"] = {
1283259,
},
["[DNT] Convo end"] = {
1283261,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A3: Interact"] = {
1283262,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A4: Interact"] = {
1283263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A5: Interact"] = {
1283264,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Regreso dimensional"] = {
1283277,
1283278,
1283280,
1283330,
1283331,
1283332,
},
["Suelo nocivo"] = {
1283281,
1283283,
1283290,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["Ataca a este"] = {
1283282,
},
["Cohesión espiritual"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Marea enfurecida"] = {
1283296,
1299530,
},
["Arañas invernales"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Resguardo de polvo de Aln reducido"] = {
1283314,
},
["Controla el santuario"] = {
1283317,
},
["Lluvia de escombros"] = {
1283351,
1283353,
1283355,
1283357,
1283360,
},
["Ruptura doblecolmillo"] = {
1283359,
},
["Carencia de Luz"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Fragmento de luz quebrada"] = {
1283377,
1283379,
},
["Fragmento de luz consagradora"] = {
1283378,
},
["Reliquia de cripta enigmática"] = {
1283380,
},
["Sobrecarga de reliquia"] = {
1283381,
},
["Conjunto: Atuendo de batalla pintado de trotaocasos"] = {
1283382,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Corredores arcoíris"] = {
1283386,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Erupción de maná"] = {
1283392,
1283396,
1283397,
1283398,
},
["Rayo desplazador"] = {
1283394,
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Muévete aquí"] = {
1283417,
},
["Fin del juego de Midnight"] = {
1283431,
},
["Camino serpenteante"] = {
1283435,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Preparación final"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Velocista de los gnomos"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["¡Así se hace!"] = {
1283458,
},
["Lluvia de polvo de Aln"] = {
1283468,
},
["Resguardo de polvo de Aln"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Fe extinta"] = {
1283473,
},
["Blindaje de pango"] = {
1283490,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril07.m2"] = {
1283492,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril08.m2"] = {
1283493,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Table_Bar_Small01.M2"] = {
1283494,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sconce01.M2"] = {
1283495,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS02.M2"] = {
1283497,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS03.M2"] = {
1283498,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS04.M2"] = {
1283499,
},
["Collect [DNT] [AUTOGEN] 12PH_LEG_undead_alchemy_table.M2"] = {
1283500,
},
["Recoger diván de Manantiales Peñascosos"] = {
1283501,
},
["Bálsamo de plantor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Conjunto: Atuendo de batalla pintado de librasoles"] = {
1283515,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Esquife del nexo"] = {
1283519,
},
["Acariciar a cachorro callejero"] = {
1283524,
},
["Campo de minas"] = {
1283525,
1283529,
1283552,
1283564,
1283614,
1289671,
1289750,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Descarga del nexo"] = {
1283538,
},
["Barrera del nexo"] = {
1283539,
1283543,
},
["Crear celda de maná sobrecargada"] = {
1283540,
1289848,
},
["Cargando celda de maná sobrecargada"] = {
1283545,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guiar al cachorro"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Energía agotada"] = {
1283554,
},
["¡Infiltración!"] = {
1283556,
},
["Transportar \"ingrediente\" excéntrico"] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["Beso de viuda"] = {
1283623,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Toque de viuda"] = {
1283631,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Juguete más preferido"] = {
1283661,
1284438,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["Conjunto: Atuendo de batalla pintado de cazador del alba"] = {
1283673,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Martillo de la nada ascendente"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Potenciación de amenaza"] = {
1283720,
},
["Golpe de kapara"] = {
1283722,
},
["Visitar cachorro callejero"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teletransporte a Sagrario de Astalor"] = {
1283730,
},
["Elección de trampa de caza de utilería: esfera del Vacío"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Beneficio de la victoria"] = {
1283753,
},
["Precio de la victoria"] = {
1283754,
},
["Elección de trampa de caza de utilería: trampa de arena"] = {
1283759,
},
["Elección de trampa de caza de utilería: humo y espejos"] = {
1283760,
},
["Elección de trampa de caza de utilería: ruiseñor"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmutar olvido hambriento"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Pergamino de búsqueda"] = {
1283790,
},
["Estrujando"] = {
1283802,
1287548,
},
["Burbuja de pulmohinchado"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Sujetar al cachorro con una correa"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Verificación de reinicio"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Fuente de serpientes de las sombras"] = {
1283829,
},
["Fuente de serpientes ardientes"] = {
1283830,
},
["Fuente de serpientes sangrientas"] = {
1283831,
},
["Muelehachas"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1311619,
1312846,
},
["Estación de chucherías preparada"] = {
1283833,
},
["Buscasombras alazoth"] = {
1283837,
},
["Buscaprofundo alazoth"] = {
1283838,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Dispositivo arcano mejorado"] = {
1283876,
},
["Periódico de elemental de tierra emocionado"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Crear grilla"] = {
1283886,
},
["Erupción de rocas"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Grilla de mago: Decoración de pared"] = {
1283890,
},
["Roca muy grande"] = {
1283891,
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Roc de sol pintado por el ocaso"] = {
1283908,
},
["Roc de sol pintado por las llamas"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Invasión de némesis"] = {
1283918,
},
["Use Hotel Back Entrance (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magia coalescente"] = {
1283942,
},
["Impulso purificador"] = {
1283944,
},
["Abundancia de salud"] = {
1283946,
},
["Magias ágiles"] = {
1283947,
},
["Resiliencia de ritual"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Conjunto: Tótem de caminasol azul"] = {
1283969,
},
["Entrada grandiosa de Nullaeus"] = {
1283973,
},
["Conjunto: Tótem de caminasol oscuro"] = {
1283980,
},
["Poder de ritual"] = {
1283983,
},
["Conjunto: Tótem de caminasol dorado"] = {
1283985,
},
["Conjunto: Tótem de caminasol blanco"] = {
1283986,
},
["Jefe de la Hueste Devoradora"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Llevar cesta"] = {
1284028,
},
["Pozo enrollaalmas"] = {
1284032,
1285620,
1285623,
1290390,
1300735,
},
["Ritual enrollaalmas"] = {
1284033,
1288772,
1288773,
1288780,
1290407,
},
["Ira desenrollada"] = {
1284034,
},
["Teletransporte a Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Onda radiactiva"] = {
1284059,
1284064,
1284067,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Reflejos disonantes"] = {
1284080,
1284081,
1284085,
},
["Reflejo disonante"] = {
1284082,
1289906,
},
["Realidades disonantes"] = {
1284083,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Pasear al cachorro"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nebulosa atrapante"] = {
1284097,
1284101,
1284102,
1284104,
1284105,
1284106,
1284107,
1284125,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Ráfaga de posesión"] = {
1284103,
1292034,
1292036,
1292055,
1306988,
},
["Golpes de vaciamiento"] = {
1284109,
1284110,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Gazebo02.M2"] = {
1284111,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones01.M2"] = {
1284112,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones02.M2"] = {
1284113,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones03.M2"] = {
1284114,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones04.M2"] = {
1284115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallLamp01.M2"] = {
1284116,
},
["Recoger lámpara brillante élfica purificada"] = {
1284117,
},
["Un poco hueco"] = {
1284120,
},
["Muy hueco"] = {
1284121,
},
["MUY, muy hueco"] = {
1284122,
},
["Yugo de zarcillo"] = {
1284130,
},
["Crecimiento lento"] = {
1284131,
},
["Cadáveres secos"] = {
1284132,
},
["Antitoxinas"] = {
1284133,
},
["Pergamino otorgado"] = {
1284134,
},
["Interferencia de favor"] = {
1284137,
},
["Trueque de potenciaciones"] = {
1284138,
},
["Protección abrumadora"] = {
1284139,
},
["Tajo devastador"] = {
1284140,
},
["Versatilidad de ritual"] = {
1284141,
},
["Amparo de guardianes"] = {
1284144,
},
["Batalla general"] = {
1284145,
},
["No te metas"] = {
1284146,
},
["Eliminación peligrosa"] = {
1284147,
},
["Magias invertidas"] = {
1284152,
},
["Equilibrio de estandartes"] = {
1284153,
},
["Desprecio por el ejército"] = {
1284154,
},
["Destreza de ritual"] = {
1284155,
},
["Campaña de cordura"] = {
1284159,
},
["Cuidados de cordura"] = {
1284160,
},
["Magias menos opresivas"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Brechas mágicas"] = {
1284171,
},
["Peligros adicionales"] = {
1284172,
},
["Peligros reducidos"] = {
1284173,
},
["Exploración de tesoros"] = {
1284174,
},
["Lluvia de tesoros"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Aparición de fantasma"] = {
1284186,
},
["Aura: Clic en escamas habilitado"] = {
1284187,
},
["Aura: Clic en agallas habilitado"] = {
1284188,
},
["Aura: Clic en perla habilitado"] = {
1284189,
},
["Cóctel hediondo"] = {
1284190,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Bendición de poder abisal"] = {
1284220,
},
["Escamas malignas"] = {
1284221,
1284353,
},
["Bendición de tormentas proféticas"] = {
1284222,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Coagulación venenosa"] = {
1284251,
1284252,
1284429,
1284454,
},
["Impregnado por el Vacío"] = {
1284260,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Arrojar al fuego"] = {
1284304,
},
["Agregar ingredientes"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Preparación de huevo"] = {
1284378,
},
["Crías"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Poder de los amani"] = {
1284399,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Gotas tóxicas"] = {
1284434,
1284441,
1284443,
1284444,
1284447,
1284449,
1284451,
1285799,
},
["Embate potenciador"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Tutorial de núcleo del Vacío nebuloso aceptado"] = {
1284478,
},
["Inyección de veneno de sangre"] = {
1284487,
1284491,
1310126,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Llevando baba ponzoñosa"] = {
1284546,
},
["Gases coalescentes"] = {
1284550,
},
["Ráfaga de reubicación"] = {
1284552,
1284554,
1284592,
},
["Lanzar baba ponzoñosa"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Vapor tóxico"] = {
1284561,
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["Arsenal: Armas de destrozadracos"] = {
1284566,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["Arsenal: Armas de flor infernal"] = {
1284569,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Muerte de larva"] = {
1284572,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Hemorrágico"] = {
1284586,
},
["Llevando urna de espíritus"] = {
1284587,
},
["Estasis vitriólica"] = {
1284588,
1284606,
1284610,
1284626,
1284635,
1284719,
1284721,
1284735,
1284736,
},
["Toxinas helicoidales"] = {
1284590,
1284799,
1284801,
1284802,
1284810,
1284813,
1284940,
1288336,
1288341,
1301774,
1301776,
1301777,
1301779,
1301781,
1301782,
1301853,
1301854,
1301899,
1311488,
},
["[DNT] Unlocking"] = {
1284593,
},
["Lanzar urna de espíritus"] = {
1284596,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Nado veloz"] = {
1284614,
},
["Llevando huevo petrificado"] = {
1284624,
},
["Astillas umbrías"] = {
1284627,
},
["Icor estigio"] = {
1284628,
1284633,
},
["Lanzar huevo petrificado"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Cataclismo cenizo dorado"] = {
1284640,
1284656,
},
["Baba ponzoñosa"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Huevo petrificado"] = {
1284654,
},
["Arrojar urna de espíritus"] = {
1284657,
},
["Lanzar baba"] = {
1284660,
},
["Muerte familiar"] = {
1284662,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["Lobo de montar transmutado por el sha"] = {
1284679,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["Micelio del señor de esporas"] = {
1284696,
1284698,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Bomba de maná saltarina"] = {
1284713,
1284714,
1284717,
1284718,
},
["Charco de maná"] = {
1284715,
1284716,
},
["Amago magistral"] = {
1284726,
1284730,
},
["Energía de veneno"] = {
1284728,
},
["Energía vitriólica"] = {
1284729,
1285190,
},
["Conducto inestable"] = {
1284738,
1285384,
1285402,
1285414,
1285417,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Recitando un hechizo"] = {
1284779,
},
["Expulsión penumbrosa"] = {
1284785,
1284795,
1298583,
},
["Orden: Carrera fásica"] = {
1284791,
},
["Patahollín"] = {
1284800,
},
["Expulsión de conflagración"] = {
1284814,
1284815,
1298587,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Prisma de ejecución"] = {
1284931,
},
["Matriz de ejecución"] = {
1284933,
},
["Ráfaga cultivada"] = {
1284941,
1284947,
1284948,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["Flotaesporas luminoso"] = {
1284973,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Combinar esporadillos deliciosos"] = {
1284976,
},
["Enviando gato perdido a casa"] = {
1284979,
},
["Sinfonía lúgubre"] = {
1284980,
1284984,
1284994,
1284995,
1284996,
1285707,
1285708,
1286294,
1294752,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Disparador de aturdimiento en ráfaga"] = {
1284991,
},
["Pesca de Midnight +20"] = {
1284998,
},
["Puacaracol puntiagudo"] = {
1284999,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Esfera del alma liberada"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Esfera del alma"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Comenzar Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Invocar vuelo paranormal"] = {
1285050,
},
["Orbe gravitacional"] = {
1285066,
},
["Recoger aguja de ritual devorador"] = {
1285071,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_A01.m2"] = {
1285072,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B02.m2"] = {
1285073,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B01.m2"] = {
1285074,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B01.m2"] = {
1285075,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B02.m2"] = {
1285076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B03.m2"] = {
1285077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_C02.m2"] = {
1285078,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D01.m2"] = {
1285079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D02.m2"] = {
1285080,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_A01.m2"] = {
1285081,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B01.m2"] = {
1285082,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B02.m2"] = {
1285083,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_C01.m2"] = {
1285084,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_D01.m2"] = {
1285085,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B03.m2"] = {
1285086,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A01.m2"] = {
1285087,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A02.m2"] = {
1285088,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_A01.m2"] = {
1285089,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_B02.m2"] = {
1285090,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_C01.m2"] = {
1285091,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A01.m2"] = {
1285092,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A02.m2"] = {
1285093,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A03.m2"] = {
1285094,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B01.m2"] = {
1285095,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B02.m2"] = {
1285096,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A01.m2"] = {
1285097,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A02.m2"] = {
1285098,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A01.m2"] = {
1285099,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A02.m2"] = {
1285100,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_A01.m2"] = {
1285101,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B01.m2"] = {
1285102,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B02.m2"] = {
1285103,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A01.m2"] = {
1285104,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A02.m2"] = {
1285105,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A03.m2"] = {
1285106,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B01.m2"] = {
1285107,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B02.m2"] = {
1285108,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_B01.m2"] = {
1285109,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_D02.m2"] = {
1285110,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A01.m2"] = {
1285111,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A02.m2"] = {
1285112,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A01.m2"] = {
1285113,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A03.m2"] = {
1285114,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_A01.m2"] = {
1285115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_B02.m2"] = {
1285116,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_C01.m2"] = {
1285117,
},
["Recoger estante de \"No se permiten armas\" del cantinero Bob"] = {
1285118,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Anillo florecido de clamaesporas"] = {
1285138,
},
["Cuorespora de Cienagadumbre"] = {
1285139,
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
["Peligro de agua"] = {
1285145,
},
["Lanzamiento de cuchillos"] = {
1285148,
1285149,
1285150,
1285153,
1285167,
1285168,
1285169,
1285171,
1285396,
1295429,
},
["[DNT] Summon Spider - Knockback"] = {
1285152,
},
["[DNT] Smash Cosmetic Aura"] = {
1285154,
},
["[DNT] Smash Cover"] = {
1285156,
1293728,
},
["[DNT] Smash Jump Charge"] = {
1285157,
1293724,
},
["Celeridad postal"] = {
1285160,
},
["Hongos protectores"] = {
1285161,
},
["Hongos detonantes"] = {
1285163,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["Castigo divino"] = {
1285178,
1285186,
1285189,
1285376,
1318892,
1318936,
1318937,
1318939,
1318940,
1318941,
},
["[DNT] Investigate Dagger"] = {
1285185,
},
["Generator - Aqir Egg - Summon Larva"] = {
1285194,
1285195,
1285200,
},
["[DNT] Talking Head: Scenario C1 S3"] = {
1285208,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A01.m2"] = {
1285217,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A02.m2"] = {
1285218,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_B01.m2"] = {
1285219,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A01.m2"] = {
1285220,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A02.m2"] = {
1285221,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_B01.m2"] = {
1285222,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A01.m2"] = {
1285223,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A02.m2"] = {
1285224,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_B01.m2"] = {
1285225,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Pine_B01.m2"] = {
1285226,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B02.m2"] = {
1285227,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B03.m2"] = {
1285228,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B04.m2"] = {
1285229,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B05.m2"] = {
1285230,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A01.m2"] = {
1285231,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A02.m2"] = {
1285232,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_B01.m2"] = {
1285233,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_A02.m2"] = {
1285234,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_B01.m2"] = {
1285235,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_A01.m2"] = {
1285236,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B01.m2"] = {
1285237,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B02.m2"] = {
1285238,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B03.m2"] = {
1285239,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A01.m2"] = {
1285240,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A02.m2"] = {
1285241,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A01.m2"] = {
1285242,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A02.m2"] = {
1285243,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_B01.m2"] = {
1285244,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C01.m2"] = {
1285245,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C02.m2"] = {
1285246,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_B01.m2"] = {
1285247,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C01.m2"] = {
1285248,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C02.m2"] = {
1285249,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineRed_A01.m2"] = {
1285250,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_A01.m2"] = {
1285251,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C01.m2"] = {
1285252,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C02.m2"] = {
1285253,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_D01.m2"] = {
1285254,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A02.m2"] = {
1285255,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_A01.m2"] = {
1285256,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_B01.m2"] = {
1285257,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_A01.m2"] = {
1285258,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_B01.m2"] = {
1285259,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushLeafy_B01.m2"] = {
1285260,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A01.m2"] = {
1285261,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A02.m2"] = {
1285262,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_B01.m2"] = {
1285263,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B01.m2"] = {
1285264,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B02.m2"] = {
1285265,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_B01.m2"] = {
1285266,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C01.m2"] = {
1285267,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_C01.m2"] = {
1285268,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B01.m2"] = {
1285269,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B02.m2"] = {
1285270,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C02.m2"] = {
1285271,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B01.m2"] = {
1285272,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineLog_B01.m2"] = {
1285273,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A01.m2"] = {
1285274,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B02.m2"] = {
1285275,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B01.m2"] = {
1285276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B02.m2"] = {
1285277,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B01.m2"] = {
1285278,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B02.m2"] = {
1285279,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B03.m2"] = {
1285280,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_B01.m2"] = {
1285281,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C01.m2"] = {
1285282,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C02.m2"] = {
1285283,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_D01.m2"] = {
1285284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A01.m2"] = {
1285285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A02.m2"] = {
1285286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_B01.m2"] = {
1285287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B01.m2"] = {
1285288,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B02.m2"] = {
1285289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B03.m2"] = {
1285290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B04.m2"] = {
1285291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C01.m2"] = {
1285292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C02.m2"] = {
1285293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C03.m2"] = {
1285294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C03.m2"] = {
1285295,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B02.m2"] = {
1285296,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B03.m2"] = {
1285297,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B01.m2"] = {
1285298,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B02.m2"] = {
1285299,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_C01.m2"] = {
1285300,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_Flower_B01.m2"] = {
1285301,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B04.m2"] = {
1285302,
},
["Enviando al raptor perdido a casa"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Cazador de demonios inicial"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["Velo de domanaar"] = {
1285392,
1294419,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Romper velo"] = {
1285401,
1297522,
},
["Perspicacia de domanaar"] = {
1285403,
},
["Rompiendo velo"] = {
1285404,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Llevado por el Vacío"] = {
1285418,
},
["Vientos cruzados furiosos"] = {
1285419,
1285425,
1285443,
1285444,
1285453,
1285616,
1297096,
1297111,
1312219,
},
["Licuado"] = {
1285423,
},
["[DNT] Homeowner is Present"] = {
1285424,
},
["[DNT] Weekly - Attend Gathering Area Aura"] = {
1285428,
},
["[DNT] Postal Race Complete - Cover"] = {
1285429,
1287479,
},
["[DNT] Go Go Go"] = {
1285431,
},
["Ráfagas turbulentas"] = {
1285447,
1285587,
},
["[DNT] Blood+ Shadow Active Aura"] = {
1285456,
},
["[DNT] Snow Pile Interact"] = {
1285462,
},
["[DNT] Talking Head: Zul'Aman - Major 01 - Intro"] = {
1285466,
},
["[DNT] Elemental Progress Tracker - Player"] = {
1285467,
},
["Continuar"] = {
1285473,
},
["[DNT] Shadow + Fire Fountain Active Aura"] = {
1285483,
},
["[DNT] Cosmetic Spawnin Missile"] = {
1285484,
1285501,
},
["[DNT] Magic Snow Pile"] = {
1285485,
},
["Cascada cósmica"] = {
1285493,
1285580,
1285581,
},
["Collar del Vacío"] = {
1285496,
},
["Mordiscos frenéticos"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["Recoger brote de palmera de Zuldazar"] = {
1285511,
},
["Recoge palmera madura de Zuldazar"] = {
1285512,
},
["Recoge palmera en crecimiento de Zuldazar"] = {
1285513,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_A01.m2"] = {
1285514,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B01.m2"] = {
1285515,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B02.m2"] = {
1285516,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_C01.m2"] = {
1285517,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D01.m2"] = {
1285518,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D02.m2"] = {
1285519,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D03.m2"] = {
1285520,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B01.m2"] = {
1285521,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B02.m2"] = {
1285522,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B03.m2"] = {
1285523,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_C01.m2"] = {
1285524,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_A01.m2"] = {
1285525,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_C01.m2"] = {
1285526,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_D01.m2"] = {
1285527,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B01.m2"] = {
1285528,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B02.m2"] = {
1285529,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B03.m2"] = {
1285530,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A01.m2"] = {
1285531,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A02.m2"] = {
1285532,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A01.m2"] = {
1285533,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A02.m2"] = {
1285534,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A03.m2"] = {
1285535,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A04.m2"] = {
1285536,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A05.m2"] = {
1285537,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A01.m2"] = {
1285538,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A02.m2"] = {
1285539,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A03.m2"] = {
1285540,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B01.m2"] = {
1285541,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B02.m2"] = {
1285542,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_C01.m2"] = {
1285543,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B01.m2"] = {
1285544,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B02.m2"] = {
1285545,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_C01.m2"] = {
1285546,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_A01.m2"] = {
1285547,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B01.m2"] = {
1285548,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B02.m2"] = {
1285549,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B03.m2"] = {
1285550,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B04.m2"] = {
1285551,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_A01.m2"] = {
1285552,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B01.m2"] = {
1285553,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B02.m2"] = {
1285554,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C01.m2"] = {
1285555,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C02.m2"] = {
1285556,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_D01.m2"] = {
1285557,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Paso precipitado"] = {
1285571,
},
["A toda máquina"] = {
1285572,
},
["[DNT] Ley Lightning Visual"] = {
1285575,
},
["[DNT] Throwing Mail - Aura"] = {
1285577,
},
["[DNT] Active Fountain Aura"] = {
1285578,
1289049,
},
["Calma helada"] = {
1285583,
},
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Tempestad arreciante"] = {
1285602,
1285604,
1285622,
1285665,
1285988,
1286658,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Regresar a forma"] = {
1285609,
1285611,
1315104,
1315106,
},
["Tajos venenosos"] = {
1285617,
1285618,
},
["Pináculo del nexo"] = {
1285621,
},
["Esfuerzo potenciado"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["Expulsión inestable"] = {
1285633,
1285634,
1285635,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Marcha pavorosa"] = {
1285640,
1285643,
1285647,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1297445,
1312865,
1312866,
},
["Escoltando a cachorro de kapara"] = {
1285642,
},
["Embate de los vientos"] = {
1285646,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Bolsa sospechosamente movediza"] = {
1285650,
},
["Play TLS [DNT]"] = {
1285658,
1285675,
1296970,
1297097,
1297315,
1297347,
},
["Comenzar Tyr"] = {
1285666,
1285667,
1285668,
1285670,
1302913,
1302915,
1302916,
1302923,
1302924,
1302925,
},
["Carrera potenciada"] = {
1285669,
},
["¡Oculto en una bolsa!"] = {
1285671,
},
["Cancelar ¡Oculto en una bolsa!"] = {
1285673,
},
["Examinado"] = {
1285677,
},
["Ignición enrollaalmas"] = {
1285681,
1287301,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Sudario negro"] = {
1285685,
},
["Corrida potenciada"] = {
1285686,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Prisa"] = {
1285691,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Torio deslumbrante"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["Medianoche perpetua"] = {
1285722,
1285723,
1287447,
},
["Punto de control"] = {
1285728,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Vorágine aullante"] = {
1285732,
1285828,
1286215,
1287225,
1287243,
1287302,
1301549,
1309058,
},
["Recoger cesta de picnic auspiciosa"] = {
1285734,
},
["Recoger canasto de comida auspicioso"] = {
1285735,
},
["Escape reptante"] = {
1285752,
1285759,
},
["Impacto de escape reptante"] = {
1285753,
1285760,
},
["¡Serpientes en fuga!"] = {
1285755,
1285762,
},
["[DNT] Cosmetic Cast - Shadow"] = {
1285764,
1285765,
1285769,
1285802,
1286363,
1291456,
},
["Cámara pin-o-mática"] = {
1285766,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Cancelar cámara pin-o-mática"] = {
1285768,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Liberar a las bestias"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["[DO NOT USE]monk ring but 10 min"] = {
1285805,
},
["Limpieza de juguete"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT]Summon 1 for ux test"] = {
1285826,
},
["Corriente aniquiladora"] = {
1285827,
},
["Recoger olla tapada sin'dorei"] = {
1285829,
},
["Recoger olla abierta sin'dorei"] = {
1285830,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestación del pavor"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Inexpugnable"] = {
1285847,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE01.M2"] = {
1285855,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE06.M2"] = {
1285856,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW03.M2"] = {
1285857,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW04.M2"] = {
1285858,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] PA_CROP_BIGBANANA.M2"] = {
1285859,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_01.m2"] = {
1285860,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_02.m2"] = {
1285861,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10DG_Dragon_Fruit02.m2"] = {
1285862,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_B01.m2"] = {
1285863,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C01.m2"] = {
1285864,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C02.m2"] = {
1285865,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Banana_Bunch01.m2"] = {
1285866,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B01.m2"] = {
1285867,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B02.m2"] = {
1285868,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_A01.m2"] = {
1285869,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B01.m2"] = {
1285870,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B02.m2"] = {
1285871,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A01.m2"] = {
1285872,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A02.m2"] = {
1285873,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A03.m2"] = {
1285874,
},
["Recoger tapa de olla sin'dorei"] = {
1285875,
},
["Recoger púa de llamaserpientes"] = {
1285876,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["Terminar carrera"] = {
1285882,
},
["[DNT] Speed Zone"] = {
1285884,
},
["[DNT] Race Cancel"] = {
1285888,
},
["[DNT] Player On Race Course"] = {
1285889,
},
["¡Vuelve a la pista!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["Búho transmutado por el sha"] = {
1285897,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Soltar veneno"] = {
1285901,
},
["Modo de marco vertical"] = {
1285910,
},
["Fijación inquietante"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["Modo de marco cuadrado"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Teletransporte a Quel'Danas"] = {
1285921,
},
["Comenzar Titanes"] = {
1285927,
1285928,
1285929,
1285930,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["[DNT] Poison Orb Channeling"] = {
1285952,
},
["Presencia de Ula'tek"] = {
1285961,
1285965,
},
["Explosión de esquife"] = {
1285966,
1297371,
},
["Invocaciones espectrales"] = {
1285971,
1286136,
},
["Oleada cáustica"] = {
1285979,
1285985,
},
["Misiles venenosos"] = {
1285980,
1285981,
1289232,
1289241,
1289242,
1289243,
1291587,
1291588,
1291668,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["Tormento cacofónico"] = {
1285986,
1292022,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Erupción de pilar"] = {
1286009,
},
["Runas vantus perfeccionadas"] = {
1286013,
},
["Misivas perfeccionadas"] = {
1286014,
},
["Molienda perfeccionada"] = {
1286015,
},
["Tintas perfeccionadas"] = {
1286016,
},
["Contratos perfeccionados"] = {
1286017,
},
["Claves perfeccionadas"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["[DNT] Cancel All"] = {
1286035,
},
["[DNT] Dirty Dogs"] = {
1286053,
},
["Kill Credit (DNT) + Hog Aggro"] = {
1286054,
},
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["Teletransporte: Tol Dagor O Base de los eremitas"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Mostrar widget"] = {
1286088,
1286091,
},
["Aqir Spawn Action Cleanup (DNT)"] = {
1286093,
},
["[DNT] 12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel - Ulatek (RRN)"] = {
1286098,
},
["Kill Credit & Teleport (DNT)"] = {
1286103,
},
["Play movie [DNT]"] = {
1286104,
1286108,
1286122,
1286160,
1298000,
},
["Cambiar relación de aspecto"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["Teletransporte: Arena Rajavacío"] = {
1286119,
1289777,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["Recuerdos de Alleria"] = {
1286142,
1286143,
},
["[DNT] Runner Speed Boost + Cosmetic"] = {
1286147,
},
["[DNT] Runner Speed Boost Periodic"] = {
1286148,
},
["[DNT] Immune to Smash"] = {
1286149,
},
["[DNT] Frostbolt Target"] = {
1286159,
},
["Descomposición frenética"] = {
1286161,
1286168,
},
["¡En piedra!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["¡En piedra 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Expulsión involuntaria"] = {
1286222,
},
["Iniciar control"] = {
1286228,
},
["Grilletes del Vacío"] = {
1286239,
1286305,
1286306,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["Agregar a gesta"] = {
1286248,
},
["[DNT] Add to Scenario Big One"] = {
1286249,
},
["[DNT] Shadow Barrier"] = {
1286250,
1312875,
1317725,
1320510,
},
["[DNT] Abandon Q1"] = {
1286265,
},
["[DNT] Root Ghost"] = {
1286267,
},
["[DNT]Died and summon a ghost"] = {
1286268,
},
["Activador de detección de fantasmas"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Sorpresa de la caja de botín dorada de Landro"] = {
1286271,
},
["Persecución vengativa"] = {
1286272,
1286274,
1286325,
},
["Bendición de vigor"] = {
1286273,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Colmillo oscuro"] = {
1286308,
1286310,
1286324,
1286326,
1286330,
1295673,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Dissolve Delay and Transport"] = {
1286314,
},
["Bastón de grilletes"] = {
1286315,
},
["Putreflor virulenta"] = {
1286316,
},
["Llevando bastón de grilletes"] = {
1286317,
},
["Ataduras opresivas"] = {
1286319,
1286730,
},
["[DNT Poison Breath"] = {
1286321,
},
["Scenario 01 Aura (DNT)"] = {
1286322,
},
["DNT - Shadowguard"] = {
1286328,
},
["DNT - Ethereal"] = {
1286329,
},
["Cuenta regresiva para salir"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Bonus Event (DNT)"] = {
1286336,
},
["Play conversation  [DNT]"] = {
1286341,
},
["The Stormwind Extraction Scenario Launch [DNT]"] = {
1286348,
},
["Reacción sanguínea"] = {
1286354,
1286355,
1291544,
1291547,
},
["Llevar bastón de veneno"] = {
1286359,
},
["Bastón de veneno"] = {
1286360,
},
["Llevando bastón de veneno"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Reacción ardiente"] = {
1286368,
1286377,
},
["Goteo de vileza"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Acceder a los archivos"] = {
1286385,
1286387,
1292074,
},
["Recién medicalizado"] = {
1286395,
1286401,
},
["Llanto de terror"] = {
1286399,
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Chispa del Vacío"] = {
1286408,
},
["Evadir relámpagos"] = {
1286423,
1286428,
},
["[DNT] Profaned Sarcophagus Aura"] = {
1286429,
1286432,
},
["[DNT] Lightning"] = {
1286430,
1286431,
1286433,
},
["Danzante de relámpagos"] = {
1286434,
},
["Espíritus jocosos"] = {
1286441,
1286449,
1286498,
1310751,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Horde (RPS)"] = {
1286445,
},
["[DNT] Storyteller Conversation"] = {
1286450,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Alliance (RPS)"] = {
1286459,
},
["Bendición de victoria tenaz"] = {
1286499,
},
["Enrollaalmas rencoroso"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["Recoger bolsa colmiampolla cosida"] = {
1286526,
},
["Recoger faltriquera de cuerescamas cosida"] = {
1286527,
},
["Conjunto: Vestiduras escama oscura de Azshara"] = {
1286531,
},
["Conjunto: Vestiduras escama profunda de Azshara"] = {
1286532,
},
["[DNT] Venom Empowered Cosmetic"] = {
1286538,
1286544,
},
["[DNT] Cosmetic Channel - WAChant"] = {
1286539,
},
["[DNT] 12.0.5 Prop Hunt - End of Game, after looting reward chest (object)"] = {
1286550,
},
["[DNT] Remove Guardian Pup Aura"] = {
1286551,
},
["[DNT] RP Ongoing"] = {
1286555,
1286556,
},
["[DNT] Kill Credit: Barricade"] = {
1286561,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Infiltración de Vacío"] = {
1286571,
},
["Falla cavernosa"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Paquete de niebloemblemas de aventurero"] = {
1286592,
},
["Cartera de niebloemblemas de campeón"] = {
1286602,
},
["Paquete de niebloemblemas de héroe"] = {
1286604,
},
["Faltriquera de niebloemblemas de veterano"] = {
1286605,
1296002,
},
["Águila maldecida corrompida por el Vacío"] = {
1286606,
},
["Aguilucho marcado por el Vacío"] = {
1286610,
},
["Cartera triunfante de niebloemblemas de campeón"] = {
1286611,
},
["Paquete de celebración de niebloemblemas de héroe"] = {
1286612,
},
["Conjunto glorioso de niebloemblemas míticos"] = {
1286613,
},
["Cartera venerable de niebloemblemas de veterano"] = {
1286614,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["Ira aqir"] = {
1286619,
},
["División de coágulo"] = {
1286621,
1286622,
1286626,
1286627,
1286630,
1286631,
},
["[DNT]Highlight + Quest DoT"] = {
1286624,
},
["[DNT] Teleport to Dalaran"] = {
1286625,
},
["[DNT] Void Torch"] = {
1286633,
},
["Bodoque"] = {
1286634,
1289605,
1289806,
},
["[DNT] Spawn VFX"] = {
1286649,
},
["[DNT] Is Spawngroup Alive - Periodic"] = {
1286650,
},
["[DNT] Is Spawngroup Alive - Ping"] = {
1286651,
},
["[DNT] Citizens of Dalaran!"] = {
1286652,
},
["[DNT] Ping Brann"] = {
1286656,
1286657,
1290326,
1290328,
},
["Poder prestado del narrador"] = {
1286661,
1286663,
},
["Final poseído"] = {
1286662,
1307883,
},
["Monedas ilusorias"] = {
1286664,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Teletransporte a la Puerta occidental exterior"] = {
1286676,
},
["Teletransporte a la Puerta occidental interior"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Vivificación espiritual"] = {
1286681,
1289369,
},
["Infusión fantasmal"] = {
1286682,
1289373,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Recoger banco de peces"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Pesca de pescador abisal"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Invocar burbuja abisal"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Red envenenada"] = {
1286720,
},
["Cepo tóxico"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["La marca del sacrificio"] = {
1286734,
1291027,
1291030,
1291031,
},
["[DNT] Spirit Pyre Cosmetic"] = {
1286738,
},
["[DNT] Spirit Flame - Ping 01"] = {
1286739,
},
["[DNT] Spirit Flame - Ping 02"] = {
1286740,
},
["[DNT] Spirit Flame - Ping 03"] = {
1286741,
},
["[DNT] Spirit Flame - Bonfire Aura"] = {
1286742,
},
["[DNT] Summon Spirit Flame - Multi"] = {
1286750,
},
["[DNT] Summon Spirit Flame - Missile"] = {
1286751,
},
["Algalon"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["Ritual infundido de energía arcana"] = {
1286766,
},
["[DNT] Spirit Flame Summon - Ping"] = {
1286768,
},
["Supply Wagon Player Area Trigger [DNT]"] = {
1286771,
},
["[DNT] Summon Undead Buff - Multi"] = {
1286777,
},
["[DNT] Summon Undead Buff - Missile"] = {
1286779,
},
["[DNT] Summon Undead Buff - Summon"] = {
1286780,
},
["[DNT] Summon Vis"] = {
1286781,
},
["Escolta de carro de suministros"] = {
1286783,
},
["Ice Block {DNT}"] = {
1286787,
},
["Tejido tembloroso"] = {
1286790,
1286794,
1286795,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Completo"] = {
1286799,
1286803,
1290785,
1290786,
1298544,
1299083,
},
["Camino del Verdor floreciente"] = {
1286801,
},
["Camino del Combatiente brutal"] = {
1286804,
},
["Camino del Aspirante digno"] = {
1286807,
},
["Camino del Contrabandista astuto"] = {
1286809,
},
["Camino de la Evolución venenosa"] = {
1286812,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Recoger burbuja abisal"] = {
1286822,
},
["Emboscada en manada"] = {
1286825,
},
["Cancelar corcho"] = {
1286826,
1293619,
},
["Camino del Templo sagrado"] = {
1286828,
},
["Ping Fishing Bubble - Despawn"] = {
1286830,
},
["Camino del Conquistador durmiente"] = {
1286831,
},
["Vapores necróticos"] = {
1286834,
1286835,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Tumbaunión"] = {
1286837,
1286840,
1297906,
1308330,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestación glacial"] = {
1286847,
1286853,
1286854,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Explosión de cadáver serpentina"] = {
1286849,
},
["Ira de la encadenada"] = {
1286860,
1286881,
1286884,
1294924,
1307367,
1312633,
1318311,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Contorno del equipo"] = {
1286865,
},
["Carro de suministros en peligro"] = {
1286870,
},
["Impacto venenoso"] = {
1286875,
1286876,
1286878,
},
["Risa de Jaktu - Evento"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bomba penumbrosa"] = {
1286895,
1286901,
1286902,
1310881,
1310882,
1310883,
},
["Buscador de huevos estético"] = {
1286903,
1287935,
1310510,
1320142,
1320143,
1320159,
1320161,
},
["Velo del crepúsculo"] = {
1286912,
1290964,
1292572,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Llamas ligadas al hielo"] = {
1286921,
1286922,
1294562,
},
["Retiro hal'hadar"] = {
1286938,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Agarre de pescador"] = {
1286943,
},
["Nevatrueno"] = {
1286948,
},
["Planeador de esporas"] = {
1286950,
},
["[DNT] Test Screen Effect"] = {
1286952,
},
["[DNT] Test NPC Aura"] = {
1286956,
},
["d 12.0.7 Showdowns - Naigtal - Nagle Pool - WQ Floating Shroom Jump"] = {
1286962,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual"] = {
1286965,
},
["[DNT] Angler Grapple"] = {
1286968,
1287277,
1287279,
1289749,
1289752,
1289753,
1294265,
1294266,
},
["Marca del señor aojador"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Suministros de reparación"] = {
1286983,
1287019,
1288212,
},
["Expulsión venenosa"] = {
1286987,
1286992,
1286997,
1287003,
1287177,
1305959,
1305960,
1305962,
1305963,
1306120,
1312156,
},
["Cuerda de arpón - Carga de salto"] = {
1286995,
1293633,
},
["Quiste viscoso"] = {
1287008,
1287205,
1287460,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Marea venenosa"] = {
1287023,
1287024,
1287034,
1288076,
1288078,
1288082,
1288083,
1288086,
1297613,
1297614,
1297615,
1297616,
1313101,
1313109,
},
["12.1 Ulatek - Faction Feature - Temple - Major Event 02 - Repair Supplies 03 - Heal % [DNT]"] = {
1287030,
},
["[DNT] Fish - Glow Aura"] = {
1287031,
},
["Colocar bastón de veneno"] = {
1287040,
},
["Colocando bastón de veneno"] = {
1287048,
},
["Cultista latente"] = {
1287060,
1287198,
1287264,
1288554,
1289180,
1289182,
1289183,
1289184,
1289985,
1292899,
1307936,
},
["Colocar bastón de grilletes"] = {
1287061,
},
["Colocando bastón de grilletes"] = {
1287062,
},
["Avisar a Zul'jarra"] = {
1287064,
},
["Bastón de serpientes"] = {
1287066,
},
["Llevar bastón de grilletes"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Colocando bastón de serpientes"] = {
1287069,
},
["Gracia de los loa"] = {
1287070,
1287081,
1314938,
},
["Protección adicional"] = {
1287079,
},
["Exuvia vil"] = {
1287082,
1287086,
1287113,
1287172,
1287173,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Defensa arbórea"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["Cancelar teletransporte a un lugar seguro"] = {
1287093,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Llevar bastón de serpientes"] = {
1287098,
1287163,
},
["Barrera elemental"] = {
1287117,
},
["Llenar vida"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Reacción umbría"] = {
1287145,
1287146,
},
["Llamas turbulentas"] = {
1287147,
1292797,
1294018,
1294020,
},
["Torbellino de hielo"] = {
1287148,
1292798,
1294073,
1294074,
},
["Ritual de poderío"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Trampa para espíritus"] = {
1287156,
},
["Arrancando cables"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Cables arrancados"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["El corazón de los med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Renovación de la serpiente"] = {
1287189,
1312144,
1312145,
},
["Inspiration Banner - Area Trigger Visual [DNT]"] = {
1287192,
},
["[DNT] Signal Self"] = {
1287194,
},
["Escupitajo nocivo"] = {
1287195,
1287223,
1287224,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Toxina contagiada"] = {
1287200,
1287222,
1287226,
1287227,
1287230,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Marca de las ascuas"] = {
1287209,
1289240,
1289252,
},
["[DNT] Venom Totem - Danger Zone"] = {
1287211,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["Cordaje"] = {
1287235,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Espirales espectrales"] = {
1287250,
1287260,
1287265,
1299010,
1299033,
1299059,
1299063,
1299069,
1300012,
1300530,
1300531,
1302692,
1308927,
1316710,
},
["[DNT]Boss 1 Jump Charge"] = {
1287251,
1287253,
},
["[DNT] Gorger Mining"] = {
1287259,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Horizontal)"] = {
1287261,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump Visual (Horizontal)"] = {
1287262,
},
["Santuario de grilletes"] = {
1287269,
},
["Hoja de venolmillo"] = {
1287271,
},
["Muerte instantánea de otro objetivo"] = {
1287274,
},
["Extracción rechinante"] = {
1287278,
1287551,
1287553,
1287578,
1287878,
1287899,
1288052,
1288151,
1288268,
1288493,
1288784,
1289421,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Poseer a Zul'jan"] = {
1287284,
1287290,
1287673,
},
["Fuerza del Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Hoja de viborazote"] = {
1287295,
1287305,
},
["Impulso venenoso"] = {
1287312,
1287314,
1287315,
1287316,
1287320,
},
["Desgarro de esencia"] = {
1287322,
1287426,
1287427,
1287434,
1287983,
1287987,
},
["Succión de veneno"] = {
1287331,
1287355,
},
["Fisura de escarcha"] = {
1287337,
1287343,
1287347,
1287351,
1306285,
},
["Vermizno sobrecargado"] = {
1287339,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Boca de dragón tocado por el Vacío"] = {
1287357,
},
["Lince corrompido por el Vacío"] = {
1287359,
},
["[DNT] Player In Area"] = {
1287363,
},
["[DNT] React - Trigger"] = {
1287364,
},
["[DNT] React"] = {
1287365,
},
["Boca de dragón bañado en el Vacío"] = {
1287374,
},
["Cría tocada por el Vacío"] = {
1287376,
},
["Cachorro de lince tocado por el Vacío"] = {
1287380,
},
["[DNT] Flag Cooldown Quest"] = {
1287382,
},
["[DNT] Clear Cooldown Quest"] = {
1287383,
},
["[DNT] Adoption!"] = {
1287386,
},
["[DNT] Delayed Adoption"] = {
1287387,
},
["[DNT] Denied Adoption"] = {
1287388,
},
["[DNT] Diver - Boss Despawn"] = {
1287392,
1287393,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Recarga de aire"] = {
1287404,
1287408,
},
["Medidor de aire - Aumentar 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Entrenamiento de precarga"] = {
1287409,
1287410,
1287411,
1287412,
},
["Barrier B3 Monster"] = {
1287415,
},
["Barrier B Monster"] = {
1287416,
1287441,
},
["Explosión de máquina de ira"] = {
1287422,
},
["Barrier C Monster"] = {
1287423,
1287424,
},
["Orbes tocados por el Vacío"] = {
1287425,
},
["Barrier B2  Monster"] = {
1287429,
1287442,
},
["Intercambio térmico"] = {
1287430,
1287440,
},
["Explosión principal de máquina de ira"] = {
1287431,
},
["Barrier B3  Monster"] = {
1287432,
},
["Vacío rasgado"] = {
1287451,
1287452,
},
["Lazo gancholuz"] = {
1287466,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["Aniquilación de alma"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["Pequeño Kruul"] = {
1287493,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Acelerón aéreo"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Pisotón de huevo"] = {
1287505,
},
["Crear señuelo"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Retiro de mente de colmena"] = {
1287531,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avance de tumbaunión"] = {
1287533,
1287558,
1288792,
},
["Furiostraza"] = {
1287534,
},
["Parásito envenenado"] = {
1287537,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Conjunto: Atuendo ornamentado del sir"] = {
1287542,
},
["Estético: Autodeflagración del Vacío"] = {
1287554,
},
["Runa persistente"] = {
1287555,
1287663,
1287665,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Ola de mugre"] = {
1287559,
},
["Invocaciones oscuras"] = {
1287562,
1287564,
},
["Llamado de eclosión"] = {
1287563,
1287567,
1287577,
},
["Imagen residual arcana"] = {
1287566,
1287658,
1287694,
},
["Golpes fulminantes"] = {
1287568,
1287575,
1287576,
},
["Moco"] = {
1287569,
1287581,
},
["Interrumpir posesión"] = {
1287572,
1287580,
},
["Perturbada"] = {
1287574,
},
["Lodoso"] = {
1287579,
},
["Palo de pantano nudoso"] = {
1287583,
},
["Descarga de lodo"] = {
1287586,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Rebote elástico"] = {
1287591,
},
["Retorcezno cáustico"] = {
1287592,
},
["Deslizador ictérico"] = {
1287593,
},
["Kapara noctipelaje"] = {
1287594,
},
["Comeserpientes brilloso"] = {
1287598,
},
["Croarrana firme"] = {
1287599,
},
["Engendro maldito"] = {
1287600,
},
["Lodorrayo"] = {
1287602,
1288361,
},
["Boquilla otoñal"] = {
1287603,
},
["[DNT] Create Red Snap Lizard"] = {
1287604,
},
["[DNT] Create Green Python"] = {
1287605,
},
["[DNT] Create Blue Swamp Toad"] = {
1287606,
},
["[DNT] Create Dark Ferret"] = {
1287607,
},
["[DNT] Create Dark Capybara"] = {
1287608,
},
["[DNT] Create Yellow Python"] = {
1287609,
},
["[DNT] Create Caustic Writhling"] = {
1287610,
},
["Lanza de ritual perdida"] = {
1287611,
1287631,
1287703,
1288949,
},
["Telequinesis pétrea"] = {
1287614,
1287615,
1287616,
1287633,
1287636,
1287640,
1288326,
1288330,
1288331,
1288349,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Esparcir corrosión"] = {
1287641,
1287642,
1287644,
1287645,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Desencadenando"] = {
1287647,
1292525,
1292543,
},
["Sueltaesporas"] = {
1287652,
1287654,
},
["Coloso desatado"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Marca de acechafondos"] = {
1287659,
},
["Inmortalidad furiosa"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Exhalar muerte"] = {
1287670,
1287671,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Sed de los loa"] = {
1287675,
1287676,
1287678,
1287682,
},
["Precipicio de la locura"] = {
1287686,
1290736,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Boca de dragón acechaabismos"] = {
1287693,
},
["Nombre aleatorio"] = {
1287697,
1287698,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Oleada aislada"] = {
1287702,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Aliento purgante"] = {
1287711,
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Borrar espíritu"] = {
1287722,
1300665,
},
["Aspecto de la serpiente"] = {
1287723,
1287732,
},
["Mandato del Vacío"] = {
1287725,
},
["Vendedor de vecindario"] = {
1287726,
1287729,
1287783,
1288307,
},
["Habilidad 1"] = {
1287736,
},
["Tumba de tierra"] = {
1287737,
1287741,
1287743,
1287745,
1287746,
1287769,
},
["[DNT] Outside"] = {
1287739,
1287740,
1291509,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Right Hand"] = {
1287749,
},
["[DNT] Summon Skeleton"] = {
1287751,
1287762,
1287776,
1287785,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Left Hand"] = {
1287753,
},
["Amante de la diversión"] = {
1287755,
},
["Falla desatada"] = {
1287761,
1287763,
1287764,
1287766,
},
["Juguete rústico"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Memories of Alleria"] = {
1287778,
1287779,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Inmunidad al aura de germinación de Tindral"] = {
1287784,
},
["Tabla de surf de Bajíos Colmisalobre"] = {
1287788,
},
["Esqueleto perdido"] = {
1287789,
},
["Tajo de hojaveneno"] = {
1287794,
1287861,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["Desenrollarse"] = {
1287805,
1287806,
1287807,
1287811,
},
["[DND] Invis Clone"] = {
1287816,
},
["Carne helada"] = {
1287819,
},
["Marca ritualista"] = {
1287820,
},
["El Sidéreo"] = {
1287843,
},
["Random Circumference Point Spine"] = {
1287844,
},
["Random Circumference Point Dark Bone"] = {
1287846,
},
["Random Circumference Point HD Bone"] = {
1287848,
},
["Cría de dracohalcón rescatado"] = {
1287849,
},
["Random Circumference Point Necro Skull"] = {
1287850,
},
["Random Circumference Point Skeletal Arm"] = {
1287851,
},
["Random Circumference Point HD Skull"] = {
1287852,
},
["Habilidad 2"] = {
1287853,
},
["Alevín rompementes imbuido por el Vacío"] = {
1287856,
},
["Atracción intergaláctica"] = {
1287857,
1287858,
1287860,
1287862,
1287871,
1287887,
},
["Porción de pastel de carne abundante con pan crujiente"] = {
1287864,
},
["Invocar serpientes"] = {
1287866,
1287868,
1287869,
},
["Turbomiel"] = {
1287870,
},
["Veneno adictivo"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Arreglo de suculentas en flor"] = {
1287877,
},
["Habilidad 3"] = {
1287880,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault"] = {
1287881,
},
["[DNT] Option - Angry"] = {
1287888,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider OLD"] = {
1287889,
},
["Residuo de traslado"] = {
1287890,
1287891,
},
["Nova de traslado"] = {
1287892,
1287894,
1287933,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Habilidad 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Habilidad 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Alfombra de piel de lobo"] = {
1287909,
},
["Balacera cósmica"] = {
1287911,
1287912,
1287913,
},
["Invocar visitante amani"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Vencer al Vacío"] = {
1287917,
1287919,
},
["Regalos del más allá"] = {
1287922,
1288221,
1288222,
1288223,
1288225,
1288226,
1288227,
1288230,
},
["Psicoquinesis"] = {
1287923,
1287925,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Temblor en cascada"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Cáscara maligna"] = {
1287934,
1295360,
1297213,
1301504,
1305037,
},
["Tormenta de caparazones"] = {
1287936,
1290357,
},
["Entusiasta de la madera"] = {
1287958,
},
["Curioso"] = {
1287959,
},
["Amante de la naturaleza"] = {
1287960,
},
["Entusiasta botánico"] = {
1287965,
},
["Aficionado a los muebles"] = {
1287971,
},
["Desterrar el crepúsculo"] = {
1287974,
},
["Marca de Gral"] = {
1287977,
1288012,
1290337,
},
["Portal a la bóveda"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Sobrevivir al Espacio Nulo"] = {
1288010,
},
["Escultura de cera"] = {
1288011,
1289472,
},
["Drenaje necrótico"] = {
1288013,
},
["[DNT] Ping Wax Sculptor: Lyssabel Dawnpetal [cost: 1]"] = {
1288018,
},
["[DNT] Sculptor Working Channel"] = {
1288028,
},
["[DNT] Summon Banner"] = {
1288036,
1288051,
},
["Transition 1 Trigger"] = {
1288038,
},
["Transition 2 Trigger"] = {
1288040,
},
["Transition 3 Trigger"] = {
1288041,
},
["Transición 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transición 2"] = {
1288044,
},
["Transición 3"] = {
1288045,
},
["Gemelos"] = {
1288046,
1288401,
1288425,
1292593,
1294225,
1295102,
1295128,
1295129,
1308193,
1308513,
},
["Carga central"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["[DNT] Dak'zor gets kidnapped Play Scene"] = {
1288066,
},
["Destierro espiritual"] = {
1288068,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Fuente de energía"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Botas encantadas de lava"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Aparición de topo"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Portal del Vacío activado"] = {
1288101,
},
["Sermón de Ula'tek"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["Portal del Vacío desactivado"] = {
1288106,
},
["Activación de portal del Vacío"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Lectura de huesos"] = {
1288122,
1288187,
},
["Eco de Ula'tek"] = {
1288125,
1298876,
},
["Ira de Ula'tek"] = {
1288126,
1313418,
},
["Barricade Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288129,
},
["Barricade Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288130,
},
["Barricade Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288134,
},
["Barricade Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288135,
},
["Da-Nel's Arrival [DNT]"] = {
1288150,
},
["Escudo de cuernos"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Carga de salvajismo"] = {
1288190,
},
["Forma familiar de Philippa"] = {
1288207,
1290351,
},
["Nueva oportunidad"] = {
1288210,
1300040,
},
["Abre el camino"] = {
1288211,
1290758,
1290771,
1290986,
1290987,
1290988,
1293385,
1293386,
1293387,
1293388,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["Freno aéreo"] = {
1288217,
},
["Woldo's Wartcraft"] = {
1288218,
},
["Pausa aérea"] = {
1288224,
},
["Rocío venenoso"] = {
1288228,
1288231,
1288236,
},
["Miasma inestable"] = {
1288232,
1288260,
1288282,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Hambre de Hogger"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Cinturón de asteroides"] = {
1288257,
},
["Establecer salud entre 25 y 45"] = {
1288258,
},
["Orbe machacador de Mogor"] = {
1288262,
1288301,
1290344,
},
["[DNT] Test Pit of Saron"] = {
1288267,
},
["[DNT] Transform 7TR_Tauren_Pot01"] = {
1288270,
},
["[DNT] Transform 11EA_Earthen_Cooking_Country_HoneyPot03"] = {
1288271,
},
["[DNT] Transform 11GO_Goblin_Decor_TikiCup01"] = {
1288273,
},
["[DNT] Transform 10DG_Dragon_Cup01"] = {
1288275,
},
["[DNT] Transform 12PH_Folk_Mirror_Wall01"] = {
1288277,
},
["[DNT] Transform 12PH_Opulent_Mirror_Wall01"] = {
1288279,
},
["[DNT] Transform 12BE_BloodElf_Lighting_LanternFloating02"] = {
1288280,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack03"] = {
1288281,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack04"] = {
1288283,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack07"] = {
1288284,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack08"] = {
1288285,
},
["[DNT] Transform 12PH_Opulent_TableLight02"] = {
1288286,
},
["[DNT] Transform 12TR_Amani_Ritual_FuneraryUrn04"] = {
1288287,
},
["[DNT] Transform 12PM_Primitive_Storage_Urn02"] = {
1288288,
},
["[DNT] Transform 12PM_Primitive_Defense_Axe01"] = {
1288289,
},
["Lobreguez persistente"] = {
1288297,
1303097,
},
["[DNT] Snow Pile"] = {
1288299,
},
["[DNT] Snow Slow"] = {
1288303,
},
["Void Old God Shader - Visual - KM"] = {
1288308,
},
["[DNT] Goal"] = {
1288309,
1288311,
},
["Juguete de madera"] = {
1288310,
},
["Cuenco de ensalada con cordero crujiente"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Arreglo floral"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Sidra con kafeína"] = {
1288317,
},
["Cojín encantador"] = {
1288318,
},
["Falling (DNT)"] = {
1288319,
1290559,
},
["Charge Area Trigger (DNT)"] = {
1288321,
1290441,
},
["Murcalipsis de Tormenta de Maná"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Revestimiento de piel de serpiente"] = {
1288335,
1296550,
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["Marea fantasmal"] = {
1288373,
},
["Invocaciones fantasmales"] = {
1288374,
},
["Invocaciones espeluznantes"] = {
1288375,
},
["Interferencia fantasmal"] = {
1288376,
1288377,
},
["Capibara retozante"] = {
1288378,
},
["Capi"] = {
1288380,
},
["Cachorro de lince curioso"] = {
1288381,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Vine Pulling Sound [DNT]"] = {
1288384,
},
["Twisted Vine [DNT]"] = {
1288385,
},
["[DNT] Contribute Water"] = {
1288398,
},
["[DNT] Achievement Credit"] = {
1288399,
},
["Carry 12TR_AMANI_STORAGE_CRATE01 [DNT]"] = {
1288402,
},
["Conjunto: Tejido de pétalos soleado"] = {
1288433,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Conjunto: Tejido de pétalos escarlata"] = {
1288438,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["Conjunto: Tejido de pétalos rosa"] = {
1288441,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Conjunto: Tejido de pétalos azur"] = {
1288444,
},
["Viento cargado"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Equipamiento"] = {
1288454,
},
["Lanzar equipo"] = {
1288458,
1288459,
},
["[DNT] Small Repeatables Selector"] = {
1288460,
},
["Scared Recruit (DNT)"] = {
1288461,
},
["[DNT] Wax Sculpture Player Choice"] = {
1288463,
},
["Genuflexo"] = {
1288473,
},
["Ayuda contractualmente obligatoria de Niby"] = {
1288477,
},
["[DNT] Medium Event Scheduler - Upper"] = {
1288481,
},
["[DNT] Cosmetic Void Drain"] = {
1288482,
},
["Throw Equipment (DNT)"] = {
1288483,
1290612,
},
["Detonablillo dinamitaverno"] = {
1288487,
1288488,
1288491,
1288495,
1288497,
1288498,
},
["[DNT] Kaldorei Spirit Heal %"] = {
1288489,
},
["[DNT] Ping Wax Sculptor: Tocho Cloudhide [cost: 1]"] = {
1288501,
},
["[DNT] Ping Wax Sculptor: TLA [cost: 1]"] = {
1288502,
},
["[DNT] Ping Wax Sculptor: Dire Kobold [cost: 1]"] = {
1288503,
},
["[DNT] Ping Wax Sculptor: Ancient Kobold [cost: 1]"] = {
1288504,
},
["[DNT] Ping Wax Sculptor: Waxtail Mole [cost: 1]"] = {
1288505,
},
["[DNT] Ping Wax Sculptor: Pet Candle [cost: 1]"] = {
1288506,
},
["[DNT] Ping Wax Sculptor: Fog Beast [cost: 1]"] = {
1288507,
},
["[DNT] Ping Wax Sculptor: Deepflayer [cost: 1]"] = {
1288509,
},
["[DNT] Ping Wax Sculptor: Thrall [cost: 5]"] = {
1288511,
},
["[DNT] Ping Wax Sculptor: Jaina [cost: 5]"] = {
1288512,
},
["[DNT] Ping Wax Sculptor: Sylvanas [cost: 5]"] = {
1288513,
},
["[DNT] Ping Wax Sculptor: Anduin [cost: 5]"] = {
1288514,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["Conjurar piedra de fuego"] = {
1288517,
1288520,
},
["Demoralized Aura (DNT)"] = {
1288519,
},
["(DNT) Ritual Sites"] = {
1288523,
},
["[DNT] stun"] = {
1288526,
},
["Astucia del monje tortollano"] = {
1288528,
1288580,
},
["[DNT] Delay Cast Stun"] = {
1288531,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire"] = {
1288532,
},
["Gal'fon's Interact [DNT]"] = {
1288534,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Impact"] = {
1288535,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Pastelitos de emergencia"] = {
1288541,
1288544,
1288570,
},
["Objetos perdidos"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["Hueco"] = {
1288555,
},
["12.1.5  TLS/RTC Start [DNT]"] = {
1288557,
},
["[DNT] Medium Event - Upper Area"] = {
1288562,
},
["[DNT] Medium Event - Lower Area"] = {
1288563,
},
["[DNT] Cursed Curios - Scenario Entry - Legion"] = {
1288566,
},
["[DNT] Fishing Icon Bubble"] = {
1288594,
},
["Ping Leaves [DNT]"] = {
1288598,
1288601,
},
["Equitación simple"] = {
1288599,
1299969,
1299971,
},
["[DND] Pet Interact Check"] = {
1288600,
},
["[DNT] Rotleaf Pile"] = {
1288602,
},
["[DNT] Score - Update Current Points"] = {
1288621,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Invocar baba ponzoñosa"] = {
1288638,
},
["[DNT] Came from Razorwind"] = {
1288640,
},
["[DNT] Came from FP"] = {
1288641,
},
["[DNT] Hidden in Well"] = {
1288656,
},
["[DNT] Ping Flametender"] = {
1288678,
},
["Client Scene Linger (DNT)"] = {
1288681,
1292517,
},
["[DNT] Enemy Type Checker"] = {
1288685,
},
["Cola para El Baluarte Primigenio"] = {
1288699,
},
["Cola para Cavernas de Infusión"] = {
1288706,
},
["Cola para Furia de la Tormenta"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Cola para Trabajos desechados"] = {
1288710,
},
["Cola para Furia de gigantes"] = {
1288714,
},
["Cola para La sombra de Neltharion"] = {
1288715,
},
["Cola para El filo del Vacío"] = {
1288716,
},
["Cola para El despertar de la encarnación"] = {
1288717,
},
["Cola para El tejido veridiano"] = {
1288718,
},
["Aniquilación de espíritu"] = {
1288719,
},
["Cola para El destino de Amirdrassil"] = {
1288720,
},
["Corrupción contenida"] = {
1288722,
1294253,
1294440,
1295156,
1299281,
1299282,
1299283,
1301813,
1301814,
},
["Artefacto robado"] = {
1288723,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Recoger obelisco oscuro"] = {
1288725,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Window_Interior02.M2"] = {
1288726,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Chandelier02.M2"] = {
1288727,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_BloodElf_Decor_Chair_Porchswing01.M2"] = {
1288728,
},
["Recoger columpio de jardín sin'dorei"] = {
1288729,
},
["Recoger collar venenojade"] = {
1288742,
},
["Recoger talismán emplumado de Ula'tek"] = {
1288743,
},
["Oscuridad turbulenta"] = {
1288744,
1288746,
1288748,
},
["Recoger relicario serpentino abierto"] = {
1288745,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Cola para La incursión fundida"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Carnada para aletín"] = {
1288763,
},
["Cebo de plecoaleta"] = {
1288766,
},
["Carne de sondeafondos"] = {
1288768,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Gafas presurizadas"] = {
1288771,
},
["Brasalina"] = {
1288774,
},
["Aura del exánime"] = {
1288779,
},
["Infusión ponzoñosa"] = {
1288781,
1288782,
1288783,
1288785,
1288786,
1289295,
1289303,
1290035,
1296184,
1296210,
1302935,
1304499,
1305686,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Trampa de esencia"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1295921,
1295974,
1295975,
1295978,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Ídolo de serpentisca"] = {
1288794,
1288795,
1288796,
1288797,
1288798,
1308277,
1313649,
1314513,
1314541,
1314550,
1314564,
1314565,
1314566,
1314567,
1314568,
1314569,
1314570,
1314572,
1314573,
},
["Tótem de los loa polvoriento"] = {
1288801,
1288802,
1288803,
1288804,
1288805,
1314952,
1314955,
1314971,
1314972,
1314973,
1314974,
1314978,
},
["Investigación de fragmento de poder"] = {
1288808,
},
["Bóvedas"] = {
1288825,
},
["Corroer espíritu"] = {
1288829,
1288830,
1292723,
1292724,
1292725,
1292726,
1292727,
1292728,
1292729,
1292730,
1292731,
1292732,
1292733,
1292734,
1292735,
1292736,
1303258,
1303500,
1305036,
1314214,
},
["Recoger obelisco crepuscular"] = {
1288843,
},
["[DNT] Use Shield"] = {
1288863,
},
["Despejar"] = {
1288868,
},
["Florecimiento micelial"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["Granada de angustia"] = {
1288878,
1288881,
},
["Combinar tajavacío galáctico"] = {
1288884,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matriz del Vacío galáctico"] = {
1288889,
1288902,
1296214,
},
["Desafío a desbloquear: Zarcillos"] = {
1288893,
},
["Desafío a desbloquear: Cadáveres maculados"] = {
1288895,
},
["Desafío a desbloquear: Manifestaciones"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Desafío a desbloquear: Reforzado"] = {
1288912,
},
["Telaraña colgante"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Desafío a desbloquear: Campanas de alarma mágicas"] = {
1288916,
},
["Desafío a desbloquear: Patrullas"] = {
1288917,
},
["Desafíos para desbloquear: Favores malévolos"] = {
1288918,
},
["Desafío a desbloquear: Ascuas"] = {
1288920,
},
["Telaraña de esquina"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Cocinando pescado"] = {
1288927,
},
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Señor de los diablillos"] = {
1288945,
},
["Devastador vil"] = {
1288950,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Activador de área de rejilla de las sombras"] = {
1288960,
},
["Recoger nidada de Ula'tek"] = {
1288966,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Combinar llave"] = {
1289036,
},
["Araña agotada"] = {
1289038,
},
["Invocación de almas"] = {
1289040,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Empaquetando"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Efecto visual de desaparición de pilar"] = {
1289070,
1289071,
},
["Fuente mejorada GENERAL activa"] = {
1289072,
},
["12.1 Ula'tek - LS5 - Q03a - Thaze'ala Attack 1"] = {
1289073,
},
["Fire Grate Area Trigger"] = {
1289074,
},
["12.1 Ula'tek - LS5 - Q03a - Kill Credit to Demon Creator: Soul Annihilated"] = {
1289075,
},
["[DNT] Venom Creation - Fire - ENHANCED"] = {
1289076,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Favor malévolo"] = {
1289089,
1289102,
1289103,
1289105,
1289106,
1289107,
1291648,
1291737,
1291738,
1291739,
1291741,
1291742,
1291743,
1291744,
1291745,
1291746,
1291747,
1291750,
1291751,
1291752,
1291753,
1291754,
1291755,
1291756,
},
["Ritual de la hidra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Velo venenoso"] = {
1289098,
},
["Conjunto: Justiciero honrado"] = {
1289099,
},
["Conjunto: Forajido vigiasangre"] = {
1289100,
},
["Conjunto: Forajido de la Guardia Umbría"] = {
1289101,
},
["Conjunto: Justiciero de las Tierras Inhóspitas"] = {
1289104,
},
["Conjunto: Forajido de medianoche"] = {
1289108,
},
["Escupitajo relampagueante"] = {
1289109,
1289587,
1289588,
1289602,
1291734,
1291735,
1298329,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[UNUSE]Trueno de cielocaída"] = {
1289111,
},
["Recoger huevo de Ula'tek"] = {
1289113,
},
["Recoger nidada de Ula'tek destruida"] = {
1289118,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Estudiando partículas oscuras"] = {
1289146,
1289150,
},
["Don de Ula'tek"] = {
1289148,
1291581,
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["Agregar afijo de piedra angular: Guía de Lindormi"] = {
1289155,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["Develar portal"] = {
1289160,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Crecimiento de raíces"] = {
1289166,
1289170,
},
["Expurgación de don"] = {
1289168,
},
["Abalorio 4 activado"] = {
1289172,
1295028,
},
["Abalorio 3 activado"] = {
1289173,
1295023,
},
["Abalorio 2 activado"] = {
1289174,
1295020,
},
["Abalorio 1 activado"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["Contragolpe venenoso"] = {
1289181,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["Potenciación de ritual"] = {
1289191,
1289234,
1307171,
},
["Inundación cáustica"] = {
1289192,
1289237,
1289994,
1290324,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["[DNT]Summon Poison egg"] = {
1289207,
1289286,
},
["[DNT]Summon Sand egg"] = {
1289208,
1289293,
},
["[DNT]RP Void AoE"] = {
1289211,
},
["Colmillo de Ula'tek"] = {
1289212,
1308794,
1308808,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Recompensa de guardián de la luz"] = {
1289221,
},
["Regresa a la Ciudad de Lunargenta"] = {
1289222,
},
["Embate de hidra"] = {
1289223,
1289224,
},
["Erupción negra"] = {
1289225,
1289226,
1289231,
1289244,
1289254,
},
["Bendición de tormenta"] = {
1289229,
1310311,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Súplica espiritual"] = {
1289239,
1289245,
},
["Agrega efecto visual de desaparición"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["[DNT] Void Creature Death"] = {
1289261,
},
["Herida envenenada"] = {
1289262,
},
["Hoja con punta envenenada"] = {
1289263,
},
["Cascada podrida"] = {
1289267,
1289268,
1289269,
1289270,
},
["Resto de Hakkar"] = {
1289281,
},
["Veneno solidificado"] = {
1289282,
},
["Reliquia de Dambala"] = {
1289283,
},
["Efigie de Hethiss"] = {
1289284,
},
["Ídolo de Sseratus"] = {
1289285,
},
["Ícono de Mot'amra"] = {
1289287,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Barrera venenosa"] = {
1289294,
},
["El estridador fantasmal del sir"] = {
1289296,
},
["Remendando"] = {
1289298,
},
["Paso entrelazado"] = {
1289306,
1289828,
1293497,
},
["[DNT] Cosmetic Summon"] = {
1289309,
},
["[DNT]Blister Creep Visual Aura"] = {
1289314,
1290274,
},
["Met Grave Person (DNT)"] = {
1289324,
},
["Met Person A (DNT)"] = {
1289325,
},
["Met Person B (DNT)"] = {
1289326,
},
["Met Person C (DNT)"] = {
1289327,
},
["[DNT] Cosmetic Cast - Void"] = {
1289331,
1289669,
},
["Lanzamiento de rapirrayas"] = {
1289335,
1289337,
1289338,
},
["[DNT] Spirit Realm"] = {
1289340,
},
["[DNT] Small 09 Target"] = {
1289347,
1289348,
1289349,
},
["En busca de venganza"] = {
1289350,
},
["Título: Voluntario"] = {
1289351,
},
["Manifestar angustia"] = {
1289354,
},
["Título: Civil responsable"] = {
1289357,
},
["Recoger elemento fijo de viviendas: base de casa del árbol de jardín frondoso"] = {
1289358,
},
["Recoger elemento fijo de viviendas: puerta de casa del árbol de jardín frondoso"] = {
1289359,
1291538,
},
["Recoger elemento fijo de viviendas: techo de casa del árbol de jardín frondoso"] = {
1289361,
1291539,
},
["Título: El pilar del reino"] = {
1289362,
},
["Título: El filántropo"] = {
1289363,
},
["Título: El imperecedero"] = {
1289364,
},
["Título: Alfa mundial"] = {
1289365,
},
["Título: Top diez jóvenes de Azeroth"] = {
1289367,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["Título: Modelo de la era"] = {
1289370,
},
["Título: Gran hermano"] = {
1289371,
},
["[DNT] Rune 01"] = {
1289383,
1289491,
},
["[DNT] Rune 02"] = {
1289389,
1289492,
},
["[DNT] Rune 03"] = {
1289391,
1289493,
},
["Interrumpir lanzamiento"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Agitar las profundidades"] = {
1289400,
1289521,
1290956,
1292806,
1292807,
1295175,
1295457,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["Mejora corrosiva"] = {
1289423,
1292295,
1293602,
},
["Disco de seguridad de Tyr"] = {
1289424,
1298434,
1299904,
},
["<DNT> - Quest Credit"] = {
1289438,
1289439,
1289440,
1289441,
1289442,
1289443,
1289444,
1289445,
1289446,
},
["[DNT] Wax Statue EAB"] = {
1289454,
},
["[DNT] Ping Wax Sculptor: Alexstrasza [cost: 10]"] = {
1289456,
},
["[DNT] Ping Wax Sculptor: Candle Art [cost: 1]"] = {
1289457,
},
["[DNT] Ping Wax Sculptor: Dragon [cost: 10]"] = {
1289458,
},
["[DNT] Ping Wax Sculptor: Awakened Phalanx [cost: 5]"] = {
1289459,
},
["A pedido de:"] = {
1289460,
},
["[DNT] Ping Wax Sculptor: Mushroom Lasher [cost: 1]"] = {
1289461,
},
["[DNT] Ping Wax Sculptor: Skipper [cost: 1]"] = {
1289462,
},
["[DNT] Ping Wax Sculptor: Strider [cost: 3]"] = {
1289463,
},
["[DNT] Ping Wax Sculptor: Wax Hulk [cost: 3]"] = {
1289464,
},
["[DNT] Ping Wax Sculptor: Torchsnarl [cost: 5]"] = {
1289465,
},
["[DNT] Ping Wax Sculptor: Wax Golem [cost: 10]"] = {
1289466,
},
["[DNT] Ping Wax Sculptor: Rock Snail [cost: 1]"] = {
1289467,
},
["[DNT] Ping Wax Sculptor: Lava Snail [cost: 3]"] = {
1289468,
},
["[DNT] Ping Wax Sculptor: Kobyss [cost: 3]"] = {
1289469,
},
["[DNT] Ping Wax Sculptor: Kobold Friend [cost: 1]"] = {
1289470,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["Posar"] = {
1289473,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Donar cera de la comunidad"] = {
1289475,
},
["Recibir cera de la comunidad"] = {
1289476,
},
["Donación de cera recibida recientemente"] = {
1289477,
},
["Donación de cera hecha recientemente"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["¡Dejar en caldero de cera!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["¡Más brillante!"] = {
1289482,
1289511,
},
["[DNT] Rune01 Active"] = {
1289485,
},
["[DNT] Rune02 Active"] = {
1289486,
},
["[DNT] Rune03 Active"] = {
1289487,
},
["[DNT] Periodic Rune Selector"] = {
1289488,
},
["[DNT] Rune01 Credit"] = {
1289494,
},
["[DNT] Rune02 Credit"] = {
1289495,
},
["[DNT] Rune03 Credit"] = {
1289496,
},
["[DNT] Ritual Completed"] = {
1289497,
},
["[DNT] Er'inye Spawn Spell"] = {
1289498,
},
["[DNT] Community Wax visuals"] = {
1289499,
},
["[DNT] Ritual Complete - NPC"] = {
1289502,
},
["[DNT] Ritual Complete - Player"] = {
1289507,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Seguridad presta"] = {
1289513,
},
["Reconocimiento en los sitios de ritual"] = {
1289514,
1292799,
1292800,
},
["Galardones de campo"] = {
1289516,
1298536,
1298537,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["Botín de ritual"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["[DNT] Speak to Tortured Spirit"] = {
1289528,
},
["[DNT] Crossbow Visual"] = {
1289529,
},
["[DNT] Teleport to Ashenvale"] = {
1289533,
},
["Met Final Person (DNT)"] = {
1289538,
},
["Met Chef Person (DNT)"] = {
1289539,
},
["Got Potion (DNT)"] = {
1289540,
},
["[DNT] Teleport to Durotar"] = {
1289541,
1322813,
},
["[DNT]Poison Spawn"] = {
1289544,
},
["[DNT]Sand Spawn"] = {
1289547,
},
["Looted the Treasure [DNT]"] = {
1289548,
},
["Pasoánima"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Teletransporte de ánima"] = {
1289560,
1289568,
1320566,
},
["[DNT] Push Key"] = {
1289564,
},
["[DNT] Push Stew"] = {
1289565,
},
["[DNT] Push Potion"] = {
1289566,
},
["Kill Credit [DNT] Broadcast"] = {
1289569,
1296980,
},
["Marcar a Thrall"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Emerger de madriguera"] = {
1289585,
},
["Tormenta persistente"] = {
1289589,
1293133,
},
["Aliento y sangre"] = {
1289592,
1289593,
},
["12.0.7 Showdowns - Naigtal - Skiff - Transport Rider"] = {
1289599,
},
["[DNT] Add to Big Micro"] = {
1289601,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot"] = {
1289604,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact"] = {
1289609,
},
["[DNT] Bear's Burden - Grasping Vines"] = {
1289614,
1290175,
1290176,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact Prompt"] = {
1289619,
},
["Recoger zarcillo venenoso"] = {
1289634,
},
["Recoger barricada heridavil supurante"] = {
1289635,
},
["Cosmetic - Shadow Spawn"] = {
1289649,
},
["Visage Chosen Identity Tracker [DNT]"] = {
1289650,
},
["[DNT] Serpent Burrow Bunny"] = {
1289652,
},
["[DNT] Energy Missile"] = {
1289656,
1293582,
},
["[DNT] Void Decal 01"] = {
1289657,
},
["[DNT] Void Decal 02"] = {
1289658,
},
["[DNT] Void Decal 03"] = {
1289659,
},
["[DNT] Void Decal 04"] = {
1289660,
},
["[DNT] Void Decal 05"] = {
1289661,
},
["[DNT] Void Decal 06"] = {
1289662,
},
["Sostener portavelas con cera"] = {
1289663,
},
["Jardín"] = {
1289667,
},
["Teletransporte: Ventormenta"] = {
1289676,
},
["Adorno de perla"] = {
1289685,
},
["Atadura del despertar"] = {
1289696,
1295196,
1306178,
1312137,
},
["Vacuidad invocada"] = {
1289700,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["Llamado a la nada"] = {
1289702,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["Desgarro espacial"] = {
1290720,
1290755,
1290756,
1290757,
1290979,
1293495,
1293496,
1324571,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Engendro de Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Submerged Skiff"] = {
1289730,
},
["[DNT] Ritual Site OOB"] = {
1289732,
1289733,
},
["[DNT] Quest Start Ping"] = {
1289736,
},
["Arnés de oso de guerra secacorteza"] = {
1289737,
1289799,
},
["Agarre saviaférreo"] = {
1289743,
},
["Poción de sanación de Lunargenta concentrada"] = {
1289744,
1295247,
},
["Lustre líquido"] = {
1289745,
1295132,
},
["Panacea atractiva"] = {
1289746,
1295015,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Tirada de bonus de arca abundante"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portal a Desembarco de Tokka"] = {
1289768,
},
["Teletransporte: Altar de Colmillos"] = {
1289772,
},
["Teletransporte: Guarida de Nalorakk"] = {
1289773,
},
["Teletransporte: El Valle Enceguecedor"] = {
1289776,
},
["Teletransporte: Estanques de Vida Rubí"] = {
1289780,
},
["Forma humanoide de batalla"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["Establecer mapa de piedra angular: Altar de Colmillos"] = {
1289791,
},
["Establecer mapa de piedra angular: El Frontal de la Muerte"] = {
1289792,
},
["Establecer mapa de piedra angular: Arena Rajavacío"] = {
1289793,
},
["Establecer mapa de piedra angular: Guarida de Nalorakk"] = {
1289794,
},
["Establecer mapa de piedra angular: El Valle Enceguecedor"] = {
1289795,
},
["[DND] Firework - Green - Normal or Triburst"] = {
1289803,
},
["[DND] Firework - Pink - Triburst"] = {
1289816,
},
["[DND] Firework - Explosion"] = {
1289818,
},
["[DND] Firework - Anniversary"] = {
1289819,
},
["Kill Swarm - Damage Spell [DNT]"] = {
1289821,
},
["[DND] Firework - Alliance"] = {
1289823,
},
["[DND] Firework - Horde"] = {
1289824,
},
["[DNT] Ghost Shift"] = {
1289825,
},
["Recoger Escrito de reyes"] = {
1289826,
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Pira hambrienta"] = {
1289855,
1294742,
1305399,
1305421,
1306666,
},
["Furia de los loa"] = {
1289870,
1289874,
},
["[DNT] Balloon"] = {
1289876,
1289877,
},
["[DNT] Rope Beam"] = {
1289878,
},
["[DNT] Balloon Scale"] = {
1289880,
1289881,
1299359,
},
["Escolta secreto"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Rastreador de escolta secreto a distancia"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Pesadilla eterna"] = {
1289915,
},
["Amani sin reposo"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["Llamado de devoción"] = {
1289923,
1289971,
1291558,
},
["Hedor del llamavides"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Colocar vela"] = {
1289934,
},
["Cera muy pegajosa"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Pergamino arrugado"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Nidada escamacorrupta"] = {
1289962,
1289970,
1289974,
1290409,
1301799,
1311061,
1315354,
},
["Area Trigger Visual, Dark Red"] = {
1289963,
},
["Area Trigger Visual, Green"] = {
1289965,
},
["12.0.7 Showdowns - Naigtal - Skiff - Exit Skiff (with random delay)"] = {
1289969,
},
["[DNT] Knockback Aura"] = {
1289976,
},
["Fly Through Snakes - Normal [DNT]"] = {
1289977,
},
["Almas perdidas"] = {
1289978,
1290272,
1290310,
},
["Atrapaalmas"] = {
1289986,
1290071,
1290327,
1290469,
1290627,
1290630,
},
["Lamento de Velen"] = {
1290000,
},
["Ayuda de Nalorakk"] = {
1290025,
},
["¡Cera en el portavelas!"] = {
1290027,
},
["Agarre necrótico"] = {
1290032,
},
["Glóbulo de veneno"] = {
1290033,
},
["Infundido con veneno"] = {
1290037,
},
["[DNT] Recording Start"] = {
1290048,
},
["Poción desechada"] = {
1290049,
},
["Reliquia maltratada"] = {
1290053,
},
["Cámara de exploración"] = {
1290055,
},
["Advertencia: Fuera de alcance"] = {
1290062,
},
["Black Hole Trigger"] = {
1290069,
},
["Advertencia de cercanía"] = {
1290087,
},
["Libertad espiritual"] = {
1290093,
},
["Misil de libertad espiritual"] = {
1290094,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["De vuelta a tiro óptimo"] = {
1290098,
},
["Proyectil de vómito de serpiente"] = {
1290108,
},
["Malestar estomacal"] = {
1290109,
},
["Dar un bocado"] = {
1290110,
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Ahora toca \"Sonar ambos\""] = {
1290141,
1331085,
},
["Sonar ambos"] = {
1290142,
},
["Seguir avanzando"] = {
1290143,
},
["Corazón repleto de música"] = {
1290148,
1290204,
},
["Esperar a Thromnil"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Dominio de Ula'tek"] = {
1290189,
1290193,
},
["Clímax de haz de evento de Algalon"] = {
1290192,
1290317,
1290402,
},
["Infusión de toxinas"] = {
1290198,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Evento de encender la baliza"] = {
1290206,
},
["Firmeza de la flor de vid"] = {
1290208,
1290216,
1290217,
},
["Evento de clímax"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["Expulsión tóxica"] = {
1290224,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["¡Portavelas lleno!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["¡Mecha en el portavelas!"] = {
1290238,
},
["¡Cera muy caliente!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["¡Portavelas no lleno!"] = {
1290246,
},
["¡Portavelas con una mecha caliente!"] = {
1290248,
},
["¡Portavelas frío!"] = {
1290249,
1290305,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["Piel del Vacío"] = {
1290254,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Inspeccionando alga"] = {
1290262,
},
["Hay algo malo adentro"] = {
1290266,
},
["Cascabel"] = {
1290269,
1290977,
},
["[DNT] Ping Public"] = {
1290277,
1290278,
1290279,
},
["[DNT] Ping Private"] = {
1290280,
1290281,
1290283,
},
["Recoger olla tauren purificada"] = {
1290284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7TR_Tauren_Pot02.m2"] = {
1290285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT01.m2"] = {
1290286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT02.m2"] = {
1290287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 9MW_IronMaiden_Torch01.m2"] = {
1290288,
},
["Recoger antorcha de hierro del vigía"] = {
1290289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery01.m2"] = {
1290290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated02.m2"] = {
1290291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated03.m2"] = {
1290292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02.m2"] = {
1290293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02_Closed.m2"] = {
1290294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot03_Closed.m2"] = {
1290295,
},
["Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_HoneyPot01.m2"] = {
1290296,
},
["Recoger olla terránea purificada"] = {
1290297,
},
["Cantando villancicos"] = {
1290303,
},
["[DNT] Add to WorldBoss01"] = {
1290311,
},
["[DNT] Add to WorldBoss02"] = {
1290313,
},
["[DNT] Add to WorldBoss03"] = {
1290314,
},
["[DNT] Hide Child"] = {
1290315,
},
["[DNT] Hide Self"] = {
1290325,
},
["Veneno eterno"] = {
1290336,
1290480,
1292348,
1295670,
1303196,
1310470,
1319318,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Recoger casa del árbol de jardín frondoso"] = {
1290352,
},
["Colgada"] = {
1290353,
1290376,
},
["Alma enrollada"] = {
1290358,
1290361,
1290368,
1290369,
1292751,
1292760,
1311760,
1311763,
1311788,
1313728,
},
["Inspeccionando arbustos"] = {
1290359,
},
["Start Conversation - Fisher 1"] = {
1290362,
1290374,
},
["Start Conversation - Speed up"] = {
1290371,
},
["[DNT] Talking Head: Scenario C2 S2"] = {
1290372,
},
["Dar regalo 02"] = {
1290377,
},
["[DNT] Dalaran Skybox Change"] = {
1290384,
},
["[DNT] Skybox change cover"] = {
1290388,
},
["Start Conversation - End Route"] = {
1290389,
},
["[DNT] Area Visuals"] = {
1290391,
1290411,
1290461,
1290465,
},
["Extinguir sombra fusionada"] = {
1290397,
},
["Aura de sombra fusionada"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Material de forja de maná"] = {
1290406,
},
["Aqir en estampida"] = {
1290412,
},
["Aire venenoso"] = {
1290415,
},
["Ayuda de Anduin y Faerin"] = {
1290416,
},
["Una noble velada"] = {
1290417,
},
["Curiosidad de Astalor"] = {
1290418,
},
["Disparar saeta"] = {
1290419,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 6OR_Garrison_Torch01.m2"] = {
1290426,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch01.m2"] = {
1290427,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch02.m2"] = {
1290428,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch03.m2"] = {
1290429,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Sobrecargando portal"] = {
1290452,
},
["Criezno venenoso"] = {
1290453,
1290456,
1290459,
1290521,
},
["Recalibrando con cuidado"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Desenredar mecha"] = {
1290474,
},
["Locura eterna"] = {
1290475,
1290486,
1290489,
1290494,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Oír la conversación"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["12.0.7 - Lorewalking - Loa - Rampage - Cosmetic - Loot Sparkles (5.00)"] = {
1290519,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Hiders)"] = {
1290522,
},
["[DNT] Untangle Win"] = {
1290524,
},
["Baño cáustico"] = {
1290525,
1290534,
},
["Fire Buff Area Trigger Visual [DNT]"] = {
1290527,
},
["[DNT]Player Detection Aura"] = {
1290529,
},
["[DNT]Hatch Single"] = {
1290535,
},
["[DNT]Hatch Multiple"] = {
1290540,
},
["[DNT]Player Detection Aura Multiple"] = {
1290541,
},
["Blood Grate Area Trigger"] = {
1290543,
},
["[DNT]Cobra Birth"] = {
1290544,
1290546,
1290547,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Lluvia mutagénica"] = {
1290548,
1290549,
1290551,
1290562,
},
["Rugido reverberante"] = {
1290552,
1290558,
},
["Escudo del segundo"] = {
1290553,
1290640,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Hiders)"] = {
1290554,
},
["[DNT] Power Source Cosmetic Missile"] = {
1290555,
1290557,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Seekers)"] = {
1290556,
},
["Runa vantus: Mareas"] = {
1290561,
1303164,
1303166,
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Bendición de llamas"] = {
1290566,
},
["Mordedura doble"] = {
1290570,
1290571,
1298361,
1299067,
1299068,
1301065,
},
["Residuo de gomámbar"] = {
1290572,
},
["Desenredando..."] = {
1290580,
},
["¡Desenredada!"] = {
1290581,
},
["[DNT] Kill Credit: Medium Event"] = {
1290584,
},
["[DNT] Kill Credit: Major Event"] = {
1290585,
},
["[DNT] Small Repeatable Abandon All"] = {
1290586,
},
["Muerto volátil"] = {
1290605,
1290632,
1290649,
1290658,
},
["Toque de carne en descomposición"] = {
1290606,
1290625,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Locura chirriante"] = {
1290611,
},
["Todo listo para bañar cachorros"] = {
1290615,
},
["Silbato de hueso de Minchi"] = {
1290626,
},
["Ping Gal'fon and Let'aka [DNT]"] = {
1290631,
},
["Ping Stage 1 Boss Corpse [DNT]"] = {
1290637,
},
["[DNT] Placing Fire"] = {
1290639,
},
["Pisotón iracundo"] = {
1290643,
},
["Tapete para siesta"] = {
1290644,
},
["Ultracongelado"] = {
1290646,
},
["Medición del campo de camuflaje"] = {
1290653,
},
["Burbujas de veneno"] = {
1290655,
1300742,
1300743,
1309887,
1309889,
},
["Etiqueta - Fase de búsqueda (con demora)"] = {
1290657,
},
["Invocar criatura alimaña"] = {
1290660,
},
["Sumergir -> Emerger"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Escupitajo de nidada"] = {
1290666,
1290672,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Atadura comprobada"] = {
1290677,
},
["Siseo vengativo"] = {
1290679,
},
["[DNT] sleep visual"] = {
1290681,
},
["Emerge -> Burst [DNT]"] = {
1290697,
},
["[DNT] East Graveyard"] = {
1290700,
},
["[DNT] Middle Graveyard"] = {
1290701,
},
["[DNT] North Graveyard"] = {
1290702,
},
["MountSpecial -> Brokenheart [DNT]"] = {
1290705,
},
["Invisibilidad de Y'mera"] = {
1290707,
},
["Nova de traslación"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1294334,
1296021,
1296025,
},
["Núcleo de poder volátil"] = {
1290715,
1290718,
1290730,
},
["Iniciar misiones"] = {
1290739,
},
["Portal a Asalto Rayogélido"] = {
1290741,
},
["Sudario estigio"] = {
1290744,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Explosión de megatones"] = {
1290751,
1290775,
1290777,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["¡Rayo de aprendizaje!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["¿Dónde está el portavelas?"] = {
1290764,
},
["Portal a Monte Mugamba"] = {
1290765,
},
["Atadura de invisibilidad rota"] = {
1290768,
},
["Portal a Vol'dun"] = {
1290769,
},
["Tomar portavelas de cera"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
1290790,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Atrapar cachorros"] = {
1290795,
},
["¡Hacer velas!"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Desvío arcano"] = {
1290802,
1290806,
1290808,
},
["Listón de fatalidad"] = {
1290804,
1290931,
1291063,
},
["Armonía espectral de Leona"] = {
1290807,
},
["Icor constrictor"] = {
1290809,
1290811,
1290814,
1290878,
1292445,
1292619,
},
["[DNT] Controller"] = {
1290813,
1291243,
1292030,
1306492,
1332652,
1332654,
},
["Despertar del linaje"] = {
1290815,
},
["[DNT] Void Creature Portal Grow"] = {
1290816,
},
["[DNT] Void Creature Portal Opening"] = {
1290821,
},
["[DNT]End of Dungeon Run Ping for BI"] = {
1290857,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Interact"] = {
1290869,
},
["Preparación para el vuelo"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Armonía espectral umbría"] = {
1290886,
1290971,
},
["Destino ineludible"] = {
1290890,
},
["Frío gélido"] = {
1290892,
1290894,
},
["Onda sifoide"] = {
1290935,
1290949,
},
["Baila mientras todos te miran"] = {
1290939,
},
["Conjunto: Atuendo de dragón azur de Varian"] = {
1290952,
},
["Estandarte ilustre de campeón umbrío"] = {
1290957,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Expulsión de tinta"] = {
1290962,
1291021,
1291022,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Angered Ritualist - Name Override [DNT]"] = {
1290974,
},
["Angered Cryptguard - Name Override [DNT]"] = {
1290976,
},
["Gestación reptante"] = {
1290990,
1295201,
1295228,
1302950,
1313754,
1313756,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon01.m2"] = {
1290992,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_BoarRug01.m2"] = {
1290993,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe01.m2"] = {
1290994,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe02.m2"] = {
1290995,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon02.m2"] = {
1290996,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elekk02.m2"] = {
1290997,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Lion02.m2"] = {
1290998,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_ShovelTusk02.m2"] = {
1290999,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tigger02.m2"] = {
1291000,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elk02.m2"] = {
1291001,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame01.m2"] = {
1291002,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame02.m2"] = {
1291003,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tiger01.m2"] = {
1291004,
},
["Recoger bol glauco auspicioso"] = {
1291006,
},
["Recoger león de piedra auspicioso"] = {
1291007,
},
["Recoger orquestrión de expiación resonante"] = {
1291008,
},
["Recoger trono de almas subyugadas"] = {
1291009,
},
["Recoger jarro de luciérnagas costero"] = {
1291010,
},
["Recoger alfombra de lana cuadrada"] = {
1291011,
},
["Recoger piedra de ritual de Ula'tek"] = {
1291012,
},
["Recoger pira venenosa"] = {
1291013,
},
["Recoger cuerdas lazoveneno"] = {
1291014,
},
["Proyección de Décimo"] = {
1291025,
},
["Manifestar pergamino ren'dorei"] = {
1291032,
},
["Arnés de cuerda para linces"] = {
1291046,
},
["Capítulo 1 del Trecho Azur completado"] = {
1291047,
},
["Abandonar cambio de forma"] = {
1291062,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Colocar el relicario en el altar"] = {
1291079,
},
["Llevando reliquia: Guja llameante"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Inspeccionar reliquia"] = {
1291094,
},
["Soltar reliquia"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Recoger montón de madera pequeño"] = {
1291114,
},
["Recoger caja de herramientas de madera vacía"] = {
1291115,
},
["Recoger cuenco de arcafruta de Suramar"] = {
1291116,
},
["Recoger ópalo decorativo de Dornogal pequeño"] = {
1291117,
},
["Recoger ópalo decorativo de Dornogal"] = {
1291118,
},
["Recoger ópalo decorativo de Dornogal grande"] = {
1291119,
},
["Fixup [DNT]"] = {
1291122,
},
["Push Flier"] = {
1291123,
},
["Anillos de tormenta"] = {
1291132,
1291133,
1291134,
1292898,
1319391,
1319392,
1319393,
},
["Tesoro de investigación"] = {
1291155,
},
["Ritual profano"] = {
1291157,
1291267,
1291491,
1291492,
},
["¡Cierren las escotillas!"] = {
1291158,
},
["¡Lanzamiento de sopa!"] = {
1291159,
1291443,
},
["¡Fuego inminente!"] = {
1291160,
1291161,
1291348,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Marcar águilas invisibles"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Atrapaalmas: Expulsión"] = {
1291174,
1291178,
},
["Refuerzos abisales"] = {
1291221,
},
["Phase Transition Intermission 01 -> Stage 02"] = {
1291254,
},
["Phase Transition Stage 02 -> Intermission 02"] = {
1291255,
},
["Phase Transition Intermission 02 -> Stage 03"] = {
1291256,
},
["Sumersión intermedia"] = {
1291260,
},
["Colocando anclaje de partículas oscuras"] = {
1291263,
1291428,
},
["Recoger reliquia"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Llevando reliquia: Dagas"] = {
1291272,
},
["Buscador de arena"] = {
1291276,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Llevando reliquia: Gran hacha"] = {
1291307,
},
["Llevando reliquia: Lanza"] = {
1291314,
},
["Panda primaveral"] = {
1291315,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Abrir la falla"] = {
1291333,
1291424,
},
["Al otro lado de la falla"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Capa veloluz"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["Polilla de parpadeo solar"] = {
1291367,
},
["[DNT] Successful Hit On Pylon"] = {
1291370,
},
["[DNT] Moth Torch Summon"] = {
1291374,
},
["Grant Kill Credit: Candle Workshop [DNT]"] = {
1291376,
},
["[DNT] Summon Venom Pickup Multi"] = {
1291381,
},
["Invocación cataclísmica"] = {
1291390,
},
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Surgimiento venenoso"] = {
1291397,
1291404,
1307764,
1308122,
1308123,
},
["Arremetida dentada"] = {
1291399,
1291400,
},
["[DNT] Port to Acropolis"] = {
1291407,
1291408,
},
["[DNT] Port to Val"] = {
1291409,
1291410,
},
["Recoger guja"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Recoger hacha"] = {
1291451,
},
["Recoger dagas"] = {
1291453,
},
["Diluvio ácido"] = {
1291454,
1291462,
1291469,
1291470,
1291476,
1292766,
1300504,
1300505,
1300506,
1300507,
1300511,
1300513,
},
["Inferno poderoso"] = {
1291457,
},
["Humo virulento"] = {
1291461,
1291467,
},
["Disparar rayo"] = {
1291473,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Apariencia de clon de cachorro"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Glóbulo de alma"] = {
1291520,
},
["Dínamo cronal"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Entereza sanguínea"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Rastro de alma nueva"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Recoger casa de árbol de flores de primavera"] = {
1291534,
},
["Recoger elemento fijo de viviendas: base de casa del árbol de flores de primavera"] = {
1291535,
},
["Recolectar elemento fijo de viviendas: puerta de casa del árbol de flores de primavera"] = {
1291536,
},
["Recoger elemento fijo de viviendas: techo de casa del árbol de flores de primavera"] = {
1291537,
},
["Rugido alfa"] = {
1291543,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Bilis nociva"] = {
1291555,
1294984,
1295043,
1298880,
1298882,
1298884,
1311673,
},
["Plumaje volátil"] = {
1291559,
1291603,
1291604,
1291605,
1291610,
},
["Alma corrosiva"] = {
1291561,
1301467,
1302170,
1302172,
1302174,
1302175,
1302176,
1302177,
1302178,
1302180,
1302181,
1302182,
1302183,
1302184,
1302212,
1302213,
1302258,
1302259,
1304717,
1304871,
1304882,
1304887,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["Teletransporte al Bancal del Magister"] = {
1291578,
1312047,
},
["Fauces de ofidio"] = {
1291580,
1291657,
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Alteración corrosiva"] = {
1291585,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Explosión serpentina"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Espora vil"] = {
1291613,
},
["¡Eres el último escondido!"] = {
1291616,
},
["Espíritu arremolinado"] = {
1291619,
1291620,
1291621,
1300239,
1300468,
1309288,
1309541,
},
["Llevando relicario"] = {
1291623,
1292285,
1292286,
},
["Barrera temporal"] = {
1291636,
1296064,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Apariencia de clon de vehículo cachorro"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["¡Soltar el portavelas!"] = {
1291653,
},
["[UNUSE]Catalizador de tormenta"] = {
1291654,
},
["Definir velocidad 2.5"] = {
1291655,
},
["Definir velocidad 10"] = {
1291656,
},
["Círculo verde"] = {
1291658,
},
["[DNT] Succeeded in Finding Forever Family"] = {
1291659,
},
["[DNT] Remove Succeeded in Finding Forever Family"] = {
1291660,
},
["[DNT] Cancel Fake Walking Aura"] = {
1291664,
},
["Prole de hipogrifo transmutada por el sha"] = {
1291667,
},
["Area Trigger: Turn In (Circle) [DNT]"] = {
1291669,
},
["[DNT] Hide Adopted Pup"] = {
1291670,
},
["[DNT] Pot Pile Highlight"] = {
1291671,
},
["[DNT] Down with the Catch!"] = {
1291673,
1291680,
},
["Desestabilizar y aturdir"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Aleación odiosa"] = {
1291682,
},
["Piedra de ritual de caza"] = {
1291683,
1295897,
1297382,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Ojo de serpiente enrollada"] = {
1291687,
1297384,
1297385,
},
["Amolito pulido"] = {
1291690,
1296982,
1301037,
1301039,
},
["Colmillo adornado"] = {
1291691,
1296870,
1296881,
},
["Concentración serpentina"] = {
1291693,
},
["Encantar arma: Rito de los hash'ey"] = {
1291694,
},
["¡Liberar vela!"] = {
1291695,
},
["Llamado del Señor de linaje"] = {
1291699,
1291703,
1291707,
1291708,
},
["Ecos sañosos"] = {
1291700,
1310762,
1310764,
},
["Ojo corrosivo"] = {
1291701,
},
["Escama corrosiva"] = {
1291702,
},
["Ala corrosiva"] = {
1291705,
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Lanza de punta venenosa"] = {
1291716,
1291721,
},
["Asalto icariano"] = {
1291722,
1291765,
1291766,
1291774,
},
["Yugo viperino"] = {
1291723,
1291869,
1291878,
1291899,
1303471,
},
["Nube mefítica"] = {
1291724,
1292064,
1302009,
1302014,
1302015,
1303470,
},
["Mirada de gorgona"] = {
1291725,
1292117,
1302040,
1302873,
1303469,
1303487,
1303502,
},
["Mordedura de Zul'jan"] = {
1291726,
},
["Alimentar pezlince"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Ráfaga corrupta"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Escudo de radiación"] = {
1291772,
1291773,
1294857,
},
["Inundación de veneno"] = {
1291779,
1291780,
1292032,
},
["Minchi"] = {
1291781,
},
["Recoger escritorio flotante de elfos del Vacío"] = {
1291783,
},
["Return to Location (DNT)"] = {
1291798,
},
["Recoger papiro rúnico"] = {
1291799,
},
["Recoger tintero del Vacío"] = {
1291804,
},
["Judgment, NPC (DNT)"] = {
1291810,
},
["Farstrider Shot (DNT)"] = {
1291811,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["Campo de inducción"] = {
1291815,
},
["[DNT] Wick Winder channel"] = {
1291819,
},
["[DNT] Orweyna Leaves"] = {
1291820,
},
["[DNT] Wick Winder apply stack"] = {
1291821,
},
["Push Trigger (DNT)"] = {
1291823,
},
["Colmillo corrosivo"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Mirada corrosiva"] = {
1291861,
},
["Escamas corrosivas"] = {
1291862,
},
["Castigo infeccioso"] = {
1291865,
1292524,
},
["Tempestad maculada"] = {
1291867,
1291868,
},
["Recoger vela de llama del Vacío"] = {
1291871,
},
["[DNT] Create Gear"] = {
1291874,
},
["Recoger escritorio de escriba de elfos del Vacío"] = {
1291875,
},
["Receptáculo de ritual enrollaalmas"] = {
1291885,
1291894,
1307599,
},
["Detonación de espora"] = {
1291886,
1292539,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["[DNT] Being Sacrificed"] = {
1291910,
1291912,
},
["Hebras pegajosas"] = {
1291911,
1292002,
1292004,
},
["Ráfaga fétida"] = {
1291913,
},
["Lanzar fango"] = {
1291914,
},
["Batacazo poderoso"] = {
1291922,
1291923,
1293460,
1296092,
1296094,
1296095,
1296133,
1296135,
1296138,
1300237,
1311871,
},
["Haz nocivo"] = {
1291924,
},
["Tierra contaminada"] = {
1291925,
1291926,
1291927,
},
["Golpes constantes"] = {
1291929,
1291930,
},
["Infección por contacto"] = {
1291931,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["¡Vela atascada!"] = {
1291937,
},
["¡Vela completada!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Comunicación"] = {
1291985,
1292496,
1292759,
},
["Hebra pegajosa"] = {
1291986,
1291995,
1292000,
},
["[DNT] Agility Course - End"] = {
1291988,
},
["[DNT] Swing Test"] = {
1291989,
1291992,
1291996,
},
["Escupitajo supurante"] = {
1291993,
1291999,
1292005,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Llamado de la muerte"] = {
1291998,
1292001,
1292006,
},
["Veneno supurante"] = {
1292007,
1292010,
1300603,
1300605,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Rayos viles"] = {
1292018,
1292020,
1292023,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Recoger detector"] = {
1292037,
},
["Inventario"] = {
1292038,
1292632,
},
["Colocando baliza de telemetría"] = {
1292045,
},
["[DNT] Placing Beacon"] = {
1292046,
1298140,
1298141,
1298142,
1298245,
1298246,
1298247,
},
["Barrera atada"] = {
1292051,
1296065,
},
["Impulso corrosivo"] = {
1292053,
},
["Corazón corrosivo"] = {
1292056,
},
["Poderío heroico"] = {
1292058,
},
["Eliminación de inventario"] = {
1292061,
},
["Núcleo hirviente de guardián"] = {
1292065,
},
["Cebo venenoso"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["Vial de limonada intrépida"] = {
1292077,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["Recoger colección de velas kóbold"] = {
1292079,
},
["Recoger cristal del Exodar grande"] = {
1292080,
},
["Recoger farol de la Cervecería del Trueno"] = {
1292081,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Restos en pena"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Elementales de agua"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["Cohete pirotécnico X-TREMO de Aguasnegras"] = {
1292102,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Lanzamiento de champiñones"] = {
1292104,
1292105,
1292147,
1300378,
},
["Anamnesis del Omnium"] = {
1292108,
},
["[DNT] Medium Event Scheduler - All Events"] = {
1292109,
},
["[DNT] Ice Elemental Channel"] = {
1292110,
},
["[DNT] Fade Effect"] = {
1292111,
},
["Presencia corrosiva"] = {
1292112,
1292144,
},
["Chispa de Omnium"] = {
1292113,
},
["Cola corrosiva"] = {
1292114,
},
["Tormenta de tormento"] = {
1292127,
1292128,
1292129,
1292130,
1292140,
1292141,
1292146,
1292178,
1292424,
1292659,
1292663,
1293125,
1293126,
},
["Hekte corrosivo"] = {
1292153,
},
["Plumaje lítico"] = {
1292159,
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Regreso devoto"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Olas cáusticas"] = {
1292188,
1292196,
1292209,
1292211,
1292235,
1292403,
1298570,
1298616,
1298685,
1298687,
1303622,
1308459,
1308460,
1308973,
1309070,
1309074,
1310098,
1311801,
1311802,
1311807,
1313945,
1319282,
},
["Pergaminos tortollanos"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Poder enfurecido"] = {
1292199,
},
["Golpes atormentadores"] = {
1292202,
1298972,
},
["Petulancia"] = {
1292203,
1298974,
},
["Exposición arcana"] = {
1292204,
1298978,
},
["Heridas serias"] = {
1292205,
1298984,
},
["Eructo de miasma"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["FX TEST - Wrath of the Shackled - DNT"] = {
1292212,
1292215,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Toque gélido"] = {
1292217,
1293536,
1293538,
},
["Tótem del despertar"] = {
1292218,
1295150,
},
["Red micelial"] = {
1292221,
},
["Escudos del Vacío"] = {
1292224,
1293851,
},
["Grilletes de gravedad"] = {
1292225,
1293565,
1293567,
1293843,
},
["Sacrificio arcano"] = {
1292227,
1295987,
},
["Pústula corrosiva"] = {
1292230,
},
["Faucevacío"] = {
1292231,
1293947,
1294004,
},
["Ataduras cósmicas"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
1294041,
},
["Hongomancia"] = {
1292238,
},
["Replicación dimensional"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ciclo de uróboros"] = {
1292247,
1292249,
1303468,
},
["Recoger orbe de ánima condensada"] = {
1292255,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Recoger el hacha de Shadra'kor"] = {
1292269,
},
["Corrientes de vapor"] = {
1292271,
},
["Horror cósmico"] = {
1292272,
1294610,
1294611,
1294643,
},
["Cuásar giratorio"] = {
1292273,
1294681,
1294750,
1294751,
},
["Vid espinosa"] = {
1292274,
1297708,
1297710,
1297711,
1297720,
},
["Cultivo de champrimaverales"] = {
1292275,
1297754,
1297755,
1297756,
1297757,
1297800,
},
["Elevadora de veneno"] = {
1292276,
1292544,
},
["Equilibrio de esencia"] = {
1292277,
1297829,
1297831,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Cápsula flotante"] = {
1292288,
},
["Burbuja de remanentes"] = {
1292290,
},
["Bolsa sin fondo de Gebbo"] = {
1292291,
},
["[DNT] Reacting"] = {
1292294,
},
["Caracola bien afilada"] = {
1292299,
1308341,
},
["Tótem de Torga frágil"] = {
1292300,
},
["Adquiere lazo de control mental"] = {
1292301,
},
["[DNT] Summon Reliquary"] = {
1292302,
1292335,
1292336,
},
["[DNT] Pot knock up"] = {
1292306,
},
["Eco de Jawae"] = {
1292313,
},
["Recoger el bastón de vigilia del águila"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Cohete pirotécnico X-TREMO de Pantoque"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Recogiendo el brasero de la llama olvidada"] = {
1292347,
},
["Recogiendo la corona de las siete peticiones"] = {
1292351,
},
["Lazo de control mental de devorador"] = {
1292354,
1292355,
},
["Polilla de erupción solar"] = {
1292356,
},
["Recogiendo los huesos de la orientación"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Recogiendo la espada del reflejo de Zan'jali"] = {
1292364,
},
["Toc, toc; ¿quién anda ahí?"] = {
1292366,
},
["[DNT] Time of Day - Sunset"] = {
1292370,
},
["[DNT] Time of Day - Sunrise"] = {
1292371,
},
["[DNT] Time of Day - Noon"] = {
1292372,
},
["[DNT] Time of Day - Revert"] = {
1292373,
},
["Ojos malignos"] = {
1292388,
1292752,
1292758,
1292761,
1292764,
1294682,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Control de devorador"] = {
1292408,
},
["Espuma tóxica"] = {
1292427,
1292454,
1292457,
},
["Embestida de la muerte"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Pisotón primordial"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Devorar restos"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["DNT"] = {
1292471,
1294759,
1294779,
},
["Conjunto: Municiones de lanzador"] = {
1292477,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Lluvia de seda"] = {
1292480,
1292481,
1292484,
1292485,
},
["Impacto de fuego"] = {
1292488,
},
["Pez repugnante"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Detector de peces"] = {
1292494,
1295448,
},
["Lanza ancestral"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Plasma coagulado"] = {
1292505,
1292552,
1306922,
1306925,
},
["Rugido vengativo"] = {
1292507,
},
["Hélice del Vacío"] = {
1292509,
1292510,
1292511,
1292512,
},
["[DNT] Corpse Explosion - Countdown"] = {
1292513,
},
["Aura de brillo caótico"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Arremetida debilitante"] = {
1292534,
1292537,
},
["Investigar montón maléfico"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Marcar misión de seguimiento"] = {
1292545,
1294673,
1298241,
1298242,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Miasma alteramentes"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Esporas de Naigtal"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Flecha de explosión terrestre"] = {
1292582,
1292585,
1292623,
},
["Ruptura del control mental"] = {
1292584,
},
["[DNT] Template - Studying"] = {
1292586,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Cosmético invisible"] = {
1292595,
1293855,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Damage"] = {
1292599,
},
["Object Vehicle - Despawn on Exit [DNT]"] = {
1292600,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Crash"] = {
1292620,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Splash"] = {
1292624,
},
["Cargar inventario"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Ácido por sangre"] = {
1292642,
},
["Vínculo de sacrificio"] = {
1292643,
},
["Protección de los med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["No importa."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Tirar con fuerza"] = {
1292661,
},
["¡Teletransportado!"] = {
1292662,
},
["Barrido necrótico"] = {
1292665,
1292666,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["Espíritu de Tok'jara"] = {
1292668,
},
["[DNT] Is Active Participant - Cancel Aura"] = {
1292671,
},
["[DNT] Heal Ally"] = {
1292672,
},
["[DNT] Heal Nearest Enemy - 1"] = {
1292673,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["Teletransporte inminente"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Fin aterrador"] = {
1292682,
},
["Incitador de furia"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Caos encantado"] = {
1292697,
},
["Propulsión arcana"] = {
1292703,
},
["Profession Heartbeat"] = {
1292704,
},
["Llama encantada"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Alma sin descanso"] = {
1292744,
},
["Barrido de escarcha"] = {
1292747,
},
["Charco de toxina"] = {
1292774,
},
["Influencia corruptora"] = {
1292776,
},
["Transformación de Epu"] = {
1292784,
},
["Transformación de Nema"] = {
1292785,
},
["Transformación de Gebbo"] = {
1292786,
},
["Epu derrotada"] = {
1292787,
},
["Gebbo derrotado"] = {
1292789,
},
["Nema derrotado"] = {
1292790,
},
["Llama ligada al hielo"] = {
1292795,
},
["Llamas escalofriantes"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Bendición de Shaja"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Cielo caído"] = {
1292809,
},
["Estallido de hielo subterráneo"] = {
1292816,
1292818,
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Coraza contraveneno"] = {
1292822,
1292846,
},
["Suspendido"] = {
1292824,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["Esfera de desintegración"] = {
1292829,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["Vórtice de la falla"] = {
1292831,
},
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Boleadoras con peso"] = {
1292841,
1293095,
1293417,
1293419,
},
["Toxina escarchada"] = {
1292842,
1292843,
1292844,
},
["Colocando ancla de enfoque"] = {
1292845,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Enable ExtraAbilities"] = {
1292849,
},
["[DNT] Command Snakeoids"] = {
1292850,
},
["Invocar alaespíritu"] = {
1292852,
},
["Colmillos de cristal"] = {
1292853,
1292870,
},
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Conectando ancla de enfoque"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Caída espiritual"] = {
1292863,
1305692,
},
["Ectoralentización"] = {
1292867,
},
["Espíritu volátil"] = {
1292869,
},
["Conexión anclada"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Countdown - Nearby"] = {
1292876,
},
["12.0.7 Showdowns - Naigtal - Skiff - On Bombing Run"] = {
1292882,
},
["[DNT] Range Increase"] = {
1292884,
},
["12.0.7 Showdowns - Naigtal - Skiff - Show Health DISABLED"] = {
1292886,
},
["Portal anclado"] = {
1292888,
},
["Perforación virulenta"] = {
1292889,
1292890,
1293004,
},
["Controlar veneno"] = {
1292892,
},
["Trampas para el alma"] = {
1292905,
1293042,
1293104,
},
["Kroluskos pululantes"] = {
1292990,
},
["Arenas pululantes"] = {
1292992,
1292993,
},
["Contrato negociable"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Revelación del Vacío"] = {
1293017,
},
["Lluvia de sssacrificio de Ula'tek"] = {
1293018,
1293322,
},
["Devorador controlado"] = {
1293019,
},
["Trampa de cadáveres"] = {
1293025,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Transporte embrujado"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Aluvión de tormento"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Serpentormenta"] = {
1293048,
1296887,
1296895,
1296897,
1296899,
},
["Espíritu de rebelión"] = {
1293052,
1293053,
1293055,
},
["Bomba de aceleración"] = {
1293054,
1293056,
1293060,
1293094,
1293099,
1293116,
},
["Alma redimida"] = {
1293058,
},
["[DNT] Port to Transit Platform"] = {
1293061,
1293062,
1293089,
1293090,
},
["[DNT Dripping Water"] = {
1293064,
},
["[DNT] Waiting for Pick-Up"] = {
1293065,
},
["Detección del Vacío"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Cápsula de remanentes"] = {
1293097,
},
["Activar trampas para el alma"] = {
1293114,
},
["Llevando la espada del reflejo de Zan'jali"] = {
1293120,
},
["Saltación"] = {
1293122,
},
["Cascabel cruento"] = {
1293123,
1298559,
1298726,
1298727,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Llamada de la tormenta de la serpiente"] = {
1293131,
1310396,
1310402,
},
["Vial sanguíneo"] = {
1293135,
1293138,
},
["Paquete de crestalboradas de héroe ligado a la tropa"] = {
1293136,
},
["Paquete de crestalboradas de campeón ligado a la tropa"] = {
1293139,
1309602,
},
["Paquete de crestalboradas de veterano ligado a la tropa"] = {
1293143,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["Impregnación de veneno"] = {
1293170,
},
["Alma - Disolución/Aparición"] = {
1293186,
},
["Orbes de fuego vil"] = {
1293187,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Llevando el hacha de Shadra'kor"] = {
1293193,
},
["Llevando el bastón de vigilia del águila"] = {
1293195,
},
["Ataduras del despertar"] = {
1293197,
1298715,
},
["Llevando el brasero de la llama olvidada"] = {
1293200,
},
["Llevando los huesos de la orientación"] = {
1293201,
},
["Llevando la corona de las siete peticiones"] = {
1293202,
},
["Caída lejana"] = {
1293203,
1293205,
},
["Profundidades atrapantes"] = {
1293212,
1293214,
1300470,
1300508,
},
["Desentraña el resguardo mágico"] = {
1293215,
1293364,
1293367,
},
["Orbes de Ula'tek"] = {
1293216,
},
["Vórtice de abducción"] = {
1293217,
1293219,
1293220,
1293226,
1293328,
},
["Combinando ingredientes"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Tromba devoradora"] = {
1293243,
},
["Oleada de angustia"] = {
1293245,
1293250,
1293252,
1293253,
1293255,
1293269,
1293270,
1293271,
1293273,
1293275,
1293276,
1293281,
1293289,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["Efluvio regenerativo"] = {
1293274,
1293280,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Murk'atath"] = {
1293301,
},
["Nudo de serpientes retorcidas"] = {
1293304,
},
["Petrocolmillo enrollado"] = {
1293311,
1295491,
},
["Veneno potenciador"] = {
1293316,
},
["Estandarte de guerra amani andrajoso"] = {
1293326,
1295725,
1295770,
},
["Nieveloz"] = {
1293335,
},
["Experimento vil"] = {
1293338,
1293339,
1293391,
1299685,
},
["Represalia sin descanso"] = {
1293343,
},
["Contagio residual"] = {
1293344,
},
["Perforavacío"] = {
1293348,
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Automuerte instantánea - Veneno"] = {
1293365,
},
["Vigor de veneno"] = {
1293366,
},
["[DNT] Wave of Anguish - Aura"] = {
1293372,
},
["[DNT] Scale"] = {
1293376,
},
["[DNT] Voided Venom"] = {
1293377,
1293900,
},
["En la casa"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Torrente de veneno"] = {
1293408,
1307170,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Ritual de evolución"] = {
1293420,
},
["[DNT] Evolution Ritual"] = {
1293428,
1316719,
1316721,
},
["¡Dirige el barco!"] = {
1293430,
},
["Invocar a Tokka"] = {
1293431,
},
["Paso imposible"] = {
1293434,
1293452,
1319700,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["Bola de fuego contaminada"] = {
1293437,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Xal'iebre"] = {
1293456,
},
["Atraco del ejecutor"] = {
1293457,
},
["Abrir bóveda"] = {
1293463,
},
["Puntapié de repulsión"] = {
1293466,
1293469,
},
["Regalo del más allá"] = {
1293468,
},
["Compañía de Thaze'ala"] = {
1293470,
1300158,
},
["Invocar a Thaze'ala"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["Infusión de esencia de hal'hadar"] = {
1293498,
},
["Ka'bubb"] = {
1293499,
1293503,
1293504,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["Ventaja arcana"] = {
1293508,
},
["Toque de energía vil"] = {
1293510,
1293546,
},
["Fractura mística"] = {
1293511,
},
["Expreso de Forjaz"] = {
1293516,
},
["Tromba caótica"] = {
1293519,
1293520,
1293528,
1293529,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Procesión"] = {
1293533,
},
["Guarda del hablallamas"] = {
1293534,
},
["Patada de craneobalón"] = {
1293541,
1295252,
1295257,
1297411,
1297412,
1297415,
1297424,
},
["[DNT] Well Visual"] = {
1293547,
},
["Flagelo entrópico"] = {
1293550,
1293551,
},
["Oscuridad rebosante"] = {
1293564,
},
["[DNT] Spawn Event"] = {
1293570,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Habilitador de Marca de muerte"] = {
1293579,
},
["[DNT] AreaTrigger Hit"] = {
1293580,
},
["[DNT] Grub Hit"] = {
1293581,
},
["[DNT] Worm Hit"] = {
1293585,
},
["Llevar canoa reforzada de Colatinta"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Resaltar Lanzamiento aniquilador"] = {
1293603,
},
["Resaltar Lanzamiento destrozador"] = {
1293610,
},
["Expulsar oscuridad"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["Lleno de vida"] = {
1293623,
},
["[DNT] Murloc Wave Normal"] = {
1293626,
},
["[DNT] Murloc Wave World"] = {
1293678,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Agarrar mecha"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["Frentes falsos"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Inmunidad rotativa"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Soplo de vida"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
},
["Escucha otra historia"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
},
["Cuna venenosa"] = {
1293746,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["[DNT] Test Sound Massive - Scifi Rattle - Large"] = {
1293750,
},
["[DNT] Test Sound Massive - Scifi Rattle - Medium"] = {
1293751,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Bindsight"] = {
1293753,
},
["[DNT] Lifeline Rez"] = {
1293756,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Tall"] = {
1293757,
},
["Dezi Throw Scrolls 01 - Periodic Trigger [DNT]"] = {
1293770,
},
["Dezi Throw Scrolls 02 - Missile [DNT]"] = {
1293773,
},
["[DNT] Test Sound Massive - Medium Wood"] = {
1293774,
},
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Reparar esquife"] = {
1293797,
},
["Toxina del Vacío"] = {
1293824,
1294983,
1295046,
},
["Golpe de la serpiente"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["Huevo acunado en veneno"] = {
1293835,
},
["[DNT] Death World"] = {
1293837,
},
["Protegido por la vida"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Viajero indeseado"] = {
1293854,
},
["Ira languideciente"] = {
1293863,
},
["Canoa desvencijada"] = {
1293869,
1294083,
},
["Lanzar larva"] = {
1293873,
},
["Charco de potenciación"] = {
1293879,
},
["[DNT] Empowerment Area Trigger"] = {
1293884,
},
["[DNT] Exited Vehicle"] = {
1293890,
},
["[DNT] Aggro Pulse"] = {
1293892,
},
["12.1 Delves - Fungarians03 - V04 - T3: Target Aura"] = {
1293893,
},
["Lanza resguardo de rompedor de hechizos"] = {
1293894,
},
["Dificultad"] = {
1293896,
},
["Notificación de elección de jugador"] = {
1293897,
},
["Nivel de mundo: heroico"] = {
1293898,
1295714,
},
["Nivel de mundo: mítico"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Gemelo natoveneno"] = {
1293910,
1293911,
1293925,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
1294113,
},
["[DNT] Emerge Aura"] = {
1293913,
},
["[DNT] Ping Players"] = {
1293914,
},
["12.1 Delves - Fungarians03 - V04 - T3 Taxi: Anim Replace"] = {
1293916,
},
["Crear emético de Dezi"] = {
1293933,
1293936,
},
["Agua de limpieza de Shaja"] = {
1293937,
},
["Purgar veneno"] = {
1293939,
1308203,
},
["Recompensa de acertijo"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Agregar veneno a la izquierda"] = {
1293951,
},
["Agregar veneno en el medio"] = {
1293952,
},
["Agregar veneno a la derecha"] = {
1293953,
},
["Ola de choque exterminadora"] = {
1293960,
},
["Convocación del Vacío"] = {
1293961,
1293963,
1293964,
},
["Cascada marchita"] = {
1293974,
1293975,
1293976,
1293977,
},
["Toxina experimental"] = {
1293983,
1293985,
1294197,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["Furia de Ula'tek"] = {
1293992,
},
["[DNT] Waves of Anguish - Delay"] = {
1293993,
},
["[DNT] Waves of Anguish - Periodic"] = {
1293994,
},
["[DNT] Empowerment Tether - Delay"] = {
1293995,
},
["[DNT] Empowerment Tether - Periodic"] = {
1293996,
},
["[DNT] Creeping Rot - Delay"] = {
1293997,
},
["[DNT] Creeping Rot - Periodic"] = {
1293998,
},
["Ira voraz"] = {
1294002,
},
["Muertes en rituales"] = {
1294015,
},
["Tauren Male Mask - Kid Visual"] = {
1294016,
},
["[DNT] Ping Players - Aura"] = {
1294024,
},
["[DNT] Entry - Player Choice, Abundant Run x1 Cover"] = {
1294027,
},
["[DNT] Remove Powers and Inventory"] = {
1294038,
},
["[DNT] Item Create"] = {
1294042,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Explosión de procesadores fúngicos"] = {
1294049,
},
["Oleadas en lamento"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Paso espiritual"] = {
1294059,
1294101,
1294123,
},
["Caja de botín de sha"] = {
1294060,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["Arrebato espiritual"] = {
1294062,
},
["[DNT] Brazier Aura"] = {
1294069,
1294158,
},
["Ghostly Circle Area Trigger Visual [DNT]"] = {
1294079,
},
["[DNT] Waves of Anguish - Random Locator"] = {
1294085,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Up Top"] = {
1294090,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Top - Bomb"] = {
1294091,
},
["Resguardo de veneno"] = {
1294093,
1294117,
1294160,
1295264,
},
["[DNT] Sound - Test - RTPC - Player Altitude - Activate Sound Kit"] = {
1294096,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Bomb"] = {
1294097,
},
["[DNT] Creeping Rot - Random Locator"] = {
1294098,
},
["Guardian: Baraat The Longshot (DNT)"] = {
1294100,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Bomb - Fire Impact"] = {
1294102,
},
["Baraat, el Tirolargo"] = {
1294103,
},
["Vástago de El Nexo"] = {
1294114,
},
["Quelípedo cantaespín"] = {
1294115,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["Protocría esmeralda"] = {
1294125,
},
["Ardilla infectada"] = {
1294126,
},
["Conejo"] = {
1294130,
},
["Buccino rapana"] = {
1294131,
},
["Rata peloescarcha"] = {
1294132,
},
["Remolino diminuto"] = {
1294133,
},
["Ojo arcano"] = {
1294137,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["Cangrejo emperador"] = {
1294141,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Cachorro de Kun-Lai"] = {
1294162,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Elíxir de sobriedad"] = {
1294170,
},
["Alquimia olvidada"] = {
1294172,
},
["Eliminar telarañas"] = {
1294176,
},
["Salva de inmolación"] = {
1294179,
1294201,
1294202,
1294291,
1294345,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Salva de inmolación abrasadora"] = {
1294205,
},
["Chispa de mareas"] = {
1294209,
1305974,
},
["Serpientes voladoras"] = {
1294214,
1294215,
},
["Exorcizar corrupción"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sangre de Sszorak"] = {
1294235,
},
["Ira de Sszorak"] = {
1294237,
},
["Mezcla de Vashnik"] = {
1294244,
1294250,
1294251,
},
["Propulsión de alaespíritu"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Orden mortal"] = {
1294261,
1294264,
},
["[DNT] Nascent Event Cleanup"] = {
1294262,
},
["[DNT] Crypt Exit"] = {
1294267,
},
["[DNT] Brazier Aura 50 Count"] = {
1294278,
},
["Alcance sombrío"] = {
1294279,
1294282,
},
["Talismán de guía de almas"] = {
1294286,
1294287,
},
["Canalización de sanación estética"] = {
1294294,
},
["Bilis sanguínea"] = {
1294296,
1294298,
1294304,
1294306,
1294318,
1294320,
1295951,
},
["Colocando la reliquia"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["Mota de omnindagación"] = {
1294322,
},
["Injerto medular quiral"] = {
1294323,
1316938,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Óculo del buscador de pulsos"] = {
1294326,
1296971,
},
["Silbato de hueso de ofidio"] = {
1294327,
1296883,
1296888,
1296890,
1306743,
1306744,
},
["Veneno desgarraespíritus"] = {
1294328,
1297051,
1297099,
1297103,
1297145,
},
["Efigie de fiel de Ula'Tek"] = {
1294329,
},
["Transfusión toxífera"] = {
1294333,
1296737,
1296742,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Bilis ennegrecida"] = {
1294346,
1294355,
1294359,
1294553,
1294555,
1295949,
},
["Recoger santuario de Akil'zon, loa de la victoria"] = {
1294349,
},
["Recoger plinto decorativo amani"] = {
1294364,
},
["Recoger marcador de camino amani"] = {
1294367,
},
["Recoger alfombra de trol de bosque tejida"] = {
1294369,
},
["Recoger tablilla de romance tórrido"] = {
1294371,
},
["Recoger puntal de construcción amani"] = {
1294373,
},
["Recoger cerca de trol de bosque"] = {
1294375,
},
["Recoger poste de cerca de trol de bosque"] = {
1294378,
},
["Recoger ponchera de médico brujo"] = {
1294388,
},
["Recoger santuario de Nalorakk, loa de la guerra"] = {
1294396,
},
["Recoger santuario de Jan'alai, loa del fuego"] = {
1294400,
},
["Recoger santuario de Halazzi, loa de la caza"] = {
1294403,
},
["Visualización de puntaje"] = {
1294424,
},
["Salpicón séptico"] = {
1294432,
1305637,
1305641,
1306129,
1306232,
1306235,
},
["Destruye la plataforma central"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["¡Ataca el portavelas!"] = {
1294435,
1294436,
},
["[DNT] Sound - Test - RTPC - Test Dungeon Aura - Activate Aura on Player (No Visual)"] = {
1294437,
},
["[DNT] Sound - Test - RTPC - Player Has Test Dungeon Aura - Activate Sound Kit"] = {
1294438,
},
["12.1 Delves - All - Ula'tek Poison Pool - Spawn Spell: Small, Tall"] = {
1294439,
},
["Tormenta de esporas"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Orden epidémica"] = {
1294478,
1294480,
1300330,
},
["Rastreador de corrupción contenida"] = {
1294479,
},
["[DNT] Vehicle Spawn Spell"] = {
1294484,
1294485,
},
["[DNT] Showdowns - Val - Start Conversation with Umbrawarden"] = {
1294486,
1299159,
1299160,
},
["[DNT] Lost Teleport"] = {
1294492,
1294505,
1294506,
1294507,
1294512,
1294526,
1294528,
1294554,
1299630,
},
["[DNT] Knockdown Blocker"] = {
1294495,
},
["Hierbas medicinales"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Impulso ardiente"] = {
1294539,
1294540,
1294542,
1294547,
},
["Revivir espíritu"] = {
1294556,
1294558,
1294559,
1294560,
},
["Siseo perforador"] = {
1294557,
},
["Creación del pergamino curativo"] = {
1294564,
},
["Disparos paralizantes"] = {
1294567,
1294568,
1294569,
1294570,
1307269,
},
["Embate doble"] = {
1294571,
1294572,
1302194,
},
["[DNT] Wick Pickup Highlight"] = {
1294576,
},
["[DNT] Carrying pot pile visual"] = {
1294577,
},
["[DNT] Dragging wick pile"] = {
1294578,
},
["[DNT] wick pile summon"] = {
1294579,
},
["[DNT] wick pile charge"] = {
1294580,
1312425,
},
["[DNT] wick pile rope channel"] = {
1294581,
},
["[DNT] Endeavor - summon wax slime"] = {
1294583,
},
["[DNT] Repel waxball"] = {
1294584,
},
["[DNT] Endeavor - summon wax ball"] = {
1294589,
},
["[DNT] waxphere anim"] = {
1294590,
},
["[DNT] Wax sphere scale stacks"] = {
1294593,
},
["[DNT] Wax sphere moving periodic"] = {
1294594,
},
["[DNT] wax sphere remove stacks"] = {
1294595,
},
["[DNT] Wax ball expire"] = {
1294596,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Vertical"] = {
1294597,
},
["[DNT] Ping Wax Sculptor: Arator [cost: 5]"] = {
1294600,
},
["[DNT] Ping Wax Sculptor: Weird Chicken [cost: 1]"] = {
1294603,
},
["[DNT] Ping Wax Sculptor: Cappy [cost: 3]"] = {
1294606,
},
["[DNT] Ping Wax Sculptor Special: Surprise [cost: 3]"] = {
1294608,
},
["Cavitación de la realidad"] = {
1294612,
},
["Ula'entrañas"] = {
1294614,
},
["Monstruosidad atroz"] = {
1294616,
},
["Ruina abrumadora"] = {
1294618,
1294621,
1294623,
},
["[DNT] Grant Corruption Reward"] = {
1294619,
1301830,
1301831,
1301832,
},
["12.1 Delves - Mixed01 - V04 - Skitterfly: Spell Visual"] = {
1294632,
},
["Oleada ponzoñosa"] = {
1294637,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Tallador estelar del vaciomante"] = {
1294648,
},
["[DNT] Capture Point Stacks"] = {
1294657,
1300081,
},
["[DNT] 12.1 Sound - RTPC - Activate Aura on Player (No Visual)"] = {
1294658,
},
["[DNT] Remove Capture Point Stacks"] = {
1294659,
1300080,
},
["[DNT] Capture Point Stacks - Cover"] = {
1294662,
1300071,
},
["Mecarmazón forjabisal"] = {
1294663,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Víbora escamacorrupta"] = {
1294685,
1294686,
1294687,
1305907,
1306349,
1313154,
},
["Recoger habitación de la sala de exhibición de Lunargenta"] = {
1294698,
},
["Recoger habitación de la sala de estudio pequeño de Lunargenta"] = {
1294699,
},
["Recoger habitación de la armería de Lunargenta"] = {
1294700,
},
["Recoger habitación de la sala de estudio amplio de Lunargenta"] = {
1294701,
},
["Recoger habitación del gran salón de Ventormenta"] = {
1294702,
},
["Recoger habitación de la sala de exhibición de Ventormenta"] = {
1294704,
},
["Recoger habitación de la armería de Ventormenta"] = {
1294705,
},
["Recoger habitación de la sala de reuniones de Bel'ameth"] = {
1294706,
},
["Recoger habitación de la sala del teatro de Bel'ameth"] = {
1294707,
},
["Recoger habitación de la sala del templo de Bel'ameth"] = {
1294708,
},
["Recoger habitación acogedora de Bel'ameth"] = {
1294709,
},
["Recoger habitación de la sala del consejo de Orgrimmar"] = {
1294712,
},
["Recoger habitación del teatro de Orgrimmar"] = {
1294713,
},
["Recoger habitación de la sala del foso de piedra de Orgrimmar"] = {
1294715,
},
["Recoger habitación de la sala de exhibición de Orgrimmar"] = {
1294717,
},
["Peste cadavérica"] = {
1294729,
1296439,
1296453,
1307939,
},
["Armada"] = {
1294731,
1294843,
},
["Activada"] = {
1294732,
},
["Hal'hadar atrapado"] = {
1294733,
},
["Criatura atrapada"] = {
1294734,
},
["Jugador atrapado"] = {
1294735,
},
["Desactivada"] = {
1294737,
},
["Desplegable"] = {
1294741,
},
["Viento implacable del rey"] = {
1294744,
1294745,
1295275,
},
["Maldición de la herida"] = {
1294746,
1294747,
1294941,
},
["[DNT] Ping Wax Sculptor: Junk Pile [cost: 1]"] = {
1294748,
},
["[DNT] Capture Point Aura"] = {
1294749,
1300053,
},
["Credit Aura (DNT)"] = {
1294753,
},
["[DNT] Capture Point Done"] = {
1294755,
1300084,
},
["Imbuido de veneno"] = {
1294756,
},
["Frenesí venenoso"] = {
1294762,
1294764,
},
["Águila ratonera de Tierras Inhóspitas"] = {
1294767,
},
["Generic: Interact"] = {
1294772,
},
["Enjambre estruendoso"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Petrificación cristalina"] = {
1294784,
1294805,
1294807,
1294821,
},
["[DNT] Spawn Visual"] = {
1294787,
},
["[DNT] Kill Credit - North"] = {
1294790,
},
["[DNT] Kill Credit - East"] = {
1294791,
},
["[DNT] Kill Credit - South"] = {
1294792,
},
["[DNT] Kill Credit - West"] = {
1294793,
},
["Esporas concentradas"] = {
1294801,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Purgando veneno"] = {
1294829,
1296183,
1296329,
1296336,
},
["Detonación profanada"] = {
1294836,
},
["Burbuja de trampa de estasis"] = {
1294842,
},
["Colmillos corrosivos"] = {
1294845,
},
["Ecos angustiados"] = {
1294846,
},
["Invocar mutagenitor amenazante"] = {
1294847,
},
["Cascabeleo"] = {
1294849,
1294859,
1294876,
1294920,
},
["Zarpa glacial"] = {
1294850,
1294851,
1294852,
},
["Conjurar mutagenitor amenazante"] = {
1294853,
},
["Provocación humillante"] = {
1294855,
1295117,
},
["Ola de choque galáctica"] = {
1294858,
1294951,
},
["Grito reverberante"] = {
1294861,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Mareas interminables"] = {
1294867,
1294869,
1295086,
},
["Tierra cicatrizvil"] = {
1294868,
1294870,
},
["Tortuga de guerra"] = {
1294871,
1295008,
1295011,
1299027,
1299036,
1299051,
1299058,
1299060,
1299105,
1299106,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Creación del pergamino curativo, toma dos"] = {
1294885,
},
["Despertar crepuscular"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Temple Collapse Cosmetic"] = {
1294899,
1294906,
1294919,
},
["Erradicador de infestación de Ruma"] = {
1294901,
1295253,
},
["Angustia arcana"] = {
1294902,
},
["Lanzacaparazones en llamas"] = {
1294904,
1294908,
1295182,
},
["Destreza incomparable"] = {
1294905,
},
["Comida recolectada abundante"] = {
1294926,
1297381,
},
["Llama reptante"] = {
1294933,
1295395,
1295700,
},
["Réplica incomparable"] = {
1294935,
},
["Herida profundizada"] = {
1294936,
},
["[DNT] First Recording"] = {
1294947,
},
["[DNT] Second Recording"] = {
1294948,
},
["[DNT] Third Recording"] = {
1294949,
},
["[DNT] Ping Target"] = {
1294956,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Aniquilación quelónica"] = {
1294962,
1294974,
},
["Extinción de alma"] = {
1294963,
1294981,
1295045,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Tomar baño"] = {
1294985,
},
["Armamentos recuperados"] = {
1294991,
},
["[DNT]RP Fel Channel"] = {
1294998,
},
["[DNT]  The Coiled Isle to Sanctum"] = {
1294999,
},
["[DNT] Sanctum to The Coiled Isle"] = {
1295001,
},
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Explosión de batería arcana visual"] = {
1295018,
},
["Andanada de latigazos del Vacío"] = {
1295019,
},
["Carga onerosa"] = {
1295024,
},
["Condena"] = {
1295029,
},
["Azta'rec"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["Giro virulento"] = {
1295055,
1295072,
1295073,
1295076,
},
["Ritual anclado"] = {
1295056,
},
["Perspicacia del oleaje"] = {
1295057,
},
["Piedra marina de clamaolas"] = {
1295058,
},
["Cristal agitado"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Toxicidad creciente"] = {
1295077,
},
["Infección explosiva"] = {
1295082,
1295166,
1295173,
1295174,
1298815,
1299949,
},
["Infección drenadora"] = {
1295083,
1295214,
1295224,
1295231,
1295244,
1295380,
1295382,
1295584,
1298816,
1299941,
},
["Vuelo fúngico"] = {
1295087,
},
["[DNT] Void Channeling / Precast"] = {
1295088,
},
["[DNT] Bunny Aura"] = {
1295089,
},
["[DNT] Void Ground Indicator"] = {
1295098,
},
["Escupitajo concentrado"] = {
1295099,
1295107,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Descarga coagulada"] = {
1295113,
1295115,
},
["Antecámara Sur"] = {
1295118,
},
["Recuento"] = {
1295127,
},
["Restauración de esencia"] = {
1295134,
1295164,
},
["Escudo de masa"] = {
1295136,
},
["Recoger Prestigioso orbe de Azeroth"] = {
1295137,
},
["Recoger Orgullo de la Horda enmarcado"] = {
1295142,
},
["Recoger Orgullo de la Alianza enmarcado"] = {
1295145,
},
["Brillo lustroso"] = {
1295147,
},
["Exploración olvidada"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Corte de zarpa"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["Espíritus controladores"] = {
1295177,
1295178,
1295180,
},
["Vial vil de veneno volátil"] = {
1295179,
},
["[DNT] Boss Clickie"] = {
1295189,
1320757,
1320763,
1322056,
1325863,
},
["<DNT> Rock"] = {
1295199,
},
["Roca en colapso"] = {
1295202,
1295203,
1298313,
1298315,
},
["Armadura de tela"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["Explosión cáustica"] = {
1295209,
},
["Recoger reposera costera"] = {
1295210,
},
["[DNT] Moth Hunt Tracking Quest Display Counter"] = {
1295212,
},
["Create Alluring Nostrum (DNT)"] = {
1295215,
1295217,
},
["Create Liquid Luster (DNT)"] = {
1295216,
1295218,
},
["Colmillo de malicia umbría"] = {
1295219,
},
["Armadura de cuero"] = {
1295220,
},
["Armadura de malla"] = {
1295221,
},
["Armadura de placas"] = {
1295222,
},
["Venda etérea"] = {
1295239,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Vapor inyectado con escarcha"] = {
1295248,
1295333,
1295564,
},
["[DNT] Teleport to Baine Scenario"] = {
1295249,
},
["Stirred Warrior (DNT)"] = {
1295251,
},
["At Advert (DNT)"] = {
1295254,
},
["Vapor del Hambriento del Vacío"] = {
1295256,
1295336,
},
["Vapor de esporas fúngicas"] = {
1295262,
1295335,
},
["Receptáculo del despertar"] = {
1295263,
1297630,
1297631,
1297632,
1306060,
1313131,
},
["Neutralización de veneno"] = {
1295265,
},
["Vapor rompeataduras"] = {
1295266,
1295332,
1295536,
1295552,
},
["Recoger árbol frondoso tiki costero"] = {
1295280,
},
["Recoger fuente en cascada costera"] = {
1295282,
},
["Recoger portilla de las profundidades costera"] = {
1295284,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Cuerda de escape"] = {
1295292,
1295294,
1310528,
1310529,
},
["Proyector de barrera de maná"] = {
1295295,
1295337,
},
["Amplificador de ola de choque"] = {
1295296,
1295338,
},
["Pluma de alaespíritu"] = {
1295297,
},
["Craneobalón"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["Balón en falta"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["Caparazón protector de contramaestre"] = {
1295323,
1295328,
},
["[DNT] Spore Vehicle - Summon"] = {
1295334,
},
["[DNT] Spore Vehicle Creature Aura"] = {
1295339,
1295378,
1295379,
},
["[DNT] Shrink Aura"] = {
1295340,
},
["[DNT] Spore Knockback"] = {
1295352,
1295355,
},
["Exprimespora"] = {
1295372,
},
["Chirrido pestilente"] = {
1295388,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Cornada séptica"] = {
1295396,
},
["Frenesí territorial"] = {
1295399,
},
["¡Agarre supremo!"] = {
1295402,
},
["Instinto anormal"] = {
1295403,
},
["Mortipez moteado"] = {
1295404,
1295412,
},
["Tlhapi tóxico"] = {
1295405,
1295413,
},
["Cabeza de serpiente de Ula'tek"] = {
1295406,
1295414,
},
["Pez fangoso sulfúrico"] = {
1295407,
1295415,
},
["Devoraestrellas enrollado"] = {
1295408,
1295416,
},
["Dardero sucio"] = {
1295409,
1295417,
},
["Pez globo contaminado"] = {
1295410,
1295418,
},
["Enjambrista de plaga"] = {
1295411,
1295419,
},
["La Isla Serpenteante"] = {
1295420,
},
["Pesca venenosa"] = {
1295421,
1306775,
},
["Pesca de templo"] = {
1295422,
1306779,
},
["Enjambre de atiborradores torrencial"] = {
1295423,
},
["Estrella de mar dorada"] = {
1295424,
1295425,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Gastar pez"] = {
1295442,
},
["Transmisión Mk XII"] = {
1295443,
},
["Sangre vil resiliente"] = {
1295444,
1295445,
},
["Veneno de kláxido"] = {
1295446,
},
["Aguijón de kláxido escarchado"] = {
1295447,
},
["Presencia malévola"] = {
1295449,
1295450,
},
["Aplastamiento infernal"] = {
1295452,
1295453,
1295454,
1295455,
},
["Transporte de Solsticio de Verano"] = {
1295458,
1296289,
},
["Levantamiento galáctico"] = {
1295460,
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Residuo galáctico"] = {
1295465,
},
["Teletransporte a Los Baldíos"] = {
1295466,
1297706,
},
["Acelerante del Vacío"] = {
1295475,
1295476,
1295477,
},
["[DNT] Fungus Spawn Aura - Anim"] = {
1295478,
},
["[DNT] Fungus Bloom Aura"] = {
1295479,
},
["[DNT] Wick Shutdown Ping"] = {
1295480,
},
["[DNT] Fungus Spawn Aura - Fungus"] = {
1295485,
},
["[DNT]Dark Prayer Fixate Cancel"] = {
1295486,
},
["Jaula del Vacío"] = {
1295496,
1303942,
},
["Revestimiento de fango"] = {
1295513,
},
["Recoge parrilla de carbón costera"] = {
1295514,
},
["Recoger puesto de mercado tiki costero"] = {
1295516,
},
["Recoger silla acolchada costera"] = {
1295518,
},
["Recoger farol colgante costero"] = {
1295520,
},
["Recoger sombrilla de paja costera"] = {
1295522,
},
["Recoger tabla de surf pintada costera"] = {
1295524,
},
["Recoger tótem tiki múrloc costero"] = {
1295526,
},
["Calidez"] = {
1295528,
},
["Cornucopia amani"] = {
1295534,
1296432,
},
["Mordedura envenenada"] = {
1295535,
},
["Chupasangre"] = {
1295537,
1295546,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Rencor sanguino de Vashnik"] = {
1295553,
},
["Escudo de corazón de prueba"] = {
1295557,
},
["Set Safe Loc"] = {
1295562,
1303210,
},
["Cavar raíz marchita"] = {
1295573,
},
["Vapor del hambriento del Vacío"] = {
1295575,
},
["Enfoque de Ula'tek"] = {
1295582,
},
["Eco angustiado"] = {
1295585,
1295586,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Propulsión a chorro"] = {
1295593,
1295594,
},
["Trinchante de Vacío"] = {
1295599,
},
["Golpe obstaculizador"] = {
1295601,
},
["Bombardeo nebuloso"] = {
1295602,
1295642,
1295645,
1295646,
1295648,
1295652,
},
["Aferrarse"] = {
1295604,
1295605,
1295607,
},
["Golpe serpenteante"] = {
1295610,
1295619,
1295635,
},
["Exploración del laberinto activa"] = {
1295616,
},
["Ferocidad de Sszorak"] = {
1295617,
1307356,
},
["Caída del ocaso"] = {
1295618,
1295624,
1295627,
},
["Cámaras del laberinto completadas"] = {
1295620,
},
["Perla de júbilo"] = {
1295623,
},
["Calidez 2"] = {
1295625,
},
["Paso distorsionado"] = {
1295631,
1295634,
1295637,
},
["Ídolo del nexo aullante"] = {
1295643,
},
["Hundidor aqir"] = {
1295644,
},
["Marca venenosa"] = {
1295647,
},
["Vendaval fortalecedor"] = {
1295649,
},
["Máscara antifúngica"] = {
1295660,
1295686,
},
["Encantamiento calmante"] = {
1295662,
},
["Alatracador aqir"] = {
1295663,
},
["Ahogar"] = {
1295664,
1295665,
1295666,
1295667,
1295668,
},
["Veneno agónico"] = {
1295676,
1295679,
1295690,
1299185,
},
["Flecha de agarre"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Portal de Azta'rec"] = {
1295693,
},
["Cabezazo agresivo"] = {
1295699,
},
["Entrada grandiosa de Azta'rec"] = {
1295708,
},
["Adquirir información"] = {
1295709,
1301248,
},
["Hackeando la consola"] = {
1295712,
},
["Drenaje de 5 minutos"] = {
1295726,
},
["Ningún cobarde"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Golpe entrópico"] = {
1295748,
},
["Recorrido"] = {
1295750,
1295751,
},
["[DNT] Screen Effect - Void"] = {
1295755,
},
["[DNT] Screen Effect - War"] = {
1295757,
},
["[DNT] Screen Effect - Old Gods"] = {
1295759,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["Azote abismal"] = {
1295773,
1295781,
1295785,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["Antídoto preternatural"] = {
1295775,
1305846,
1305921,
},
["Congregación de los loa"] = {
1295776,
1296433,
},
["Festín del conocimiento"] = {
1295777,
1296434,
},
["Chuletas al veneno"] = {
1295783,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Engendrar horrores"] = {
1295788,
1295789,
},
["Ola de peste"] = {
1295796,
1295798,
1306875,
1312427,
},
["Bendición de uróboros"] = {
1295803,
},
["Impacto de lanza venenosa"] = {
1295804,
},
["Llamas chorreantes"] = {
1295806,
},
["Tecnología trasladada"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Fin pírrico"] = {
1295814,
},
["Vistazo a la pesadilla"] = {
1295822,
},
["Facción de tormentas"] = {
1295827,
},
["Esfera de experimentación"] = {
1295828,
},
["Vid elástica estirada"] = {
1295830,
},
["Glándula de fluido infinito de Vexhul"] = {
1295832,
1295833,
1306785,
},
["[DNT] Desaturation"] = {
1295839,
1297634,
1303914,
1309620,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Gas somnífero"] = {
1295851,
1295877,
},
["Soltar vid elástica"] = {
1295853,
},
["Fragmentos desgarradores"] = {
1295854,
1295858,
1310616,
},
["Somnolencia de esporas"] = {
1295855,
},
["Recoger glorieta tiki costera"] = {
1295867,
},
["Agarrando vid elástica"] = {
1295871,
},
["Recoger fogón costero"] = {
1295878,
},
["Ídolo condenatorio de señor aojador"] = {
1295884,
},
["Condena del señor aojador"] = {
1295885,
1307470,
},
["Salva de pirofrío"] = {
1295886,
1295891,
1295893,
1295895,
1295935,
1295945,
1295948,
1295985,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Misiva hechicera del magíster"] = {
1295896,
1303933,
1309638,
},
["Ritual versátil"] = {
1295898,
},
["Ritual crítico"] = {
1295899,
},
["Ritual apresurado"] = {
1295900,
},
["Ritual maestro"] = {
1295901,
},
["Mapa de estrellas proyectado"] = {
1295915,
1300236,
1303893,
},
["Multiresguardo de Tokka"] = {
1295922,
1305857,
},
["Descarga prismática"] = {
1295923,
1295924,
1295939,
1295944,
1295946,
},
["Destello de Lindormi"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["Elemental de ponzoña"] = {
1295938,
},
["¡Descarga prismática!"] = {
1295942,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Nube de toxinas"] = {
1295955,
1295995,
1309108,
1314563,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Águila espectral presta"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Muere por mí"] = {
1295991,
1298270,
},
["Teletransportar a Tormenta del Vacío"] = {
1295992,
1295993,
},
["Orden tóxica"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Orden para la bestia"] = {
1296000,
},
["Misil de esporas"] = {
1296007,
1296008,
},
["Capibarrera"] = {
1296032,
},
["Reproducir Legends of Azeroth"] = {
1296033,
1296060,
},
["Maldición de los aqir"] = {
1296034,
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Apagar rocola"] = {
1296044,
1296074,
},
["Conducción imbuida"] = {
1296045,
1296052,
},
["Conducción de luz"] = {
1296068,
},
["Armando detonador a distancia"] = {
1296075,
},
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Reproducir The Burning Legion"] = {
1296080,
1296081,
},
["Traslado telemétrico"] = {
1296082,
},
["Protocolo de salva"] = {
1296085,
1296086,
1296088,
},
["Núcleo del Vacío descompuesto"] = {
1296087,
},
["Reproducir Wrath of the Lich King"] = {
1296090,
1296091,
},
["Reproducir The Shattering"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Reproducir Heart of Pandaria"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Reproducir A Siege of Worlds"] = {
1296103,
1296104,
1296112,
},
["[DNT] Jump Back 4 yd From StringID"] = {
1296106,
},
["[DNT] Jump Back 4 yd To StringID"] = {
1296108,
},
["Reproducir Angelic"] = {
1296122,
1296123,
},
["Reproducir Ghost"] = {
1296125,
1296126,
},
["Plantando detonador a distancia"] = {
1296127,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Summon"] = {
1296131,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Periodic"] = {
1296132,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Summon"] = {
1296136,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Periodic"] = {
1296137,
},
["Ping Underequipped Soldiers [DNT]"] = {
1296139,
},
["Obligar a equipar lanza amani"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Ilusión: Espiral venenosa"] = {
1296158,
},
["Activar los detonadores"] = {
1296194,
1297375,
},
["Heridas tóxicas"] = {
1296203,
},
["Transformación elegida"] = {
1296204,
},
["Orgullo del soldado"] = {
1296209,
},
["Fiebre necrótica"] = {
1296213,
1296229,
1296230,
1296385,
1296387,
1296392,
1296436,
},
["Essscarbar"] = {
1296216,
1298220,
1298221,
1298223,
1298226,
1307801,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["Rugido fétido"] = {
1296219,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Intensificación incansable"] = {
1296227,
1296228,
},
["Resguardo de visión umbría"] = {
1296231,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Transferencia de datos"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Sorpresa explosiva"] = {
1296235,
1296245,
1296249,
1297625,
},
["Atajos de teclado"] = {
1296236,
},
["Evasión y oportunidad"] = {
1296237,
},
["Identificar consumibles"] = {
1296239,
},
["Salud, barrera y sanación"] = {
1296240,
},
["Energía y enfoque"] = {
1296241,
},
["Refuerzos enemigos"] = {
1296242,
},
["Defensas y evasión de daño"] = {
1296246,
},
["Pala aplastante"] = {
1296251,
1296252,
},
["Invocar huevos"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Teletransporte a los Reinos del Este"] = {
1296288,
1297353,
},
["Invocar protocolo antifiltraciones hal'hadar"] = {
1296292,
},
["(DNT) Showdowns"] = {
1296293,
},
["Protocolo antifiltraciones hal'hadar"] = {
1296294,
1296750,
1296755,
},
["Vapuleo mefítico"] = {
1296301,
1302723,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Right"] = {
1296302,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Long Ramp, Periodic"] = {
1296303,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Left"] = {
1296304,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Left: Periodic"] = {
1296305,
},
["Garras cáusticas"] = {
1296310,
1297062,
1305891,
1305998,
},
["Libro de cuentos vinculasombras"] = {
1296315,
},
["Cuchilla segadora"] = {
1296318,
1296366,
1296388,
},
["Pilar de sanación"] = {
1296319,
1297058,
},
["Veneno despellejador"] = {
1296335,
1296342,
1296343,
},
["Brote infestado"] = {
1296352,
1296355,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Right"] = {
1296357,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Periodic"] = {
1296358,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Left"] = {
1296360,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Summon"] = {
1296367,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Periodic"] = {
1296368,
},
["Prepárate para evacuar"] = {
1296369,
1296384,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Summon"] = {
1296370,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Periodic"] = {
1296371,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Summon"] = {
1296382,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Periodic"] = {
1296383,
},
["Cáscara eruptiva"] = {
1296391,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["Aluvión ígneo"] = {
1296400,
1296401,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Baba despellejadora"] = {
1296413,
1296415,
1296440,
1299149,
},
["Plato de pez globo"] = {
1296418,
},
["Brochetas agridulces"] = {
1296419,
},
["Alma desenredada"] = {
1296420,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Salpicadura venenosa artificial"] = {
1296429,
},
["Destrucción de Kith'ix"] = {
1296435,
1296437,
1296438,
},
["Montón maléfico"] = {
1296441,
1296444,
},
["[DNT] Observation"] = {
1296442,
},
["Casi cerdo"] = {
1296449,
},
["Proteína de plantas"] = {
1296450,
},
["Hongo misterioso"] = {
1296454,
1296457,
1296517,
},
["Fijación sin descanso"] = {
1296458,
1296459,
},
["Angustia de Astalor"] = {
1296460,
1296463,
1296470,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Coágulo de veneno neutralizado"] = {
1296471,
1296472,
},
["Marca de Astalor"] = {
1296474,
},
["Presteza misteriosa"] = {
1296480,
},
["Precisión misteriosa"] = {
1296485,
},
["Toxina misteriosa"] = {
1296486,
},
["Sopor misterioso"] = {
1296487,
},
["Cáscara resucitada"] = {
1296490,
},
["Potenciación de robo de alma"] = {
1296492,
1296552,
1296570,
1296587,
},
["Banco de trabajo de maestro de forja amani"] = {
1296495,
},
["Lanza decorativa de maestro de forja amani"] = {
1296496,
},
["Estante de maestro de forja amani"] = {
1296497,
},
["Máscara de maleficio aguda"] = {
1296498,
},
["Máscara tiki furiosa"] = {
1296499,
},
["Pez de pozo del Vacío encantado"] = {
1296500,
},
["Disparo de anzuelo enrollado amani"] = {
1296501,
},
["Barco dentro de una botella Valiente"] = {
1296502,
},
["Farol de campo de eterlumo"] = {
1296503,
},
["Abalorio de felino feroz"] = {
1296504,
},
["Mural \"Mirada maldita de Ula'tek\""] = {
1296505,
},
["Tablilla amani cincelada"] = {
1296506,
},
["Toldo de piel de serpiente plano"] = {
1296509,
},
["Exhibidor de piel de serpiente estirada"] = {
1296510,
},
["Ballena embalsamada"] = {
1296511,
},
["Saco de dormir de la Daga Crepuscular"] = {
1296512,
},
["Saco con bandolera tortollano"] = {
1296514,
},
["Sudario veloluz"] = {
1296516,
},
["Resguardo estruendoso"] = {
1296518,
1296519,
},
["Magullar helado"] = {
1296520,
},
["Distrito de viviendas"] = {
1296528,
1319119,
1319120,
},
["Portal del nexo"] = {
1296530,
},
["Recoger Melotrón 6000"] = {
1296531,
},
["Aguas tormentosas"] = {
1296538,
1296540,
},
["Rayo reparador"] = {
1296543,
},
["Egg Clones Despawn"] = {
1296547,
},
["Desligar alma"] = {
1296563,
},
["Warlock Affliction 12.1 Class Set 2pc"] = {
1296568,
},
["Warlock Affliction 12.1 Class Set 4pc"] = {
1296569,
},
["Warlock Destruction 12.1 Class Set 2pc"] = {
1296571,
},
["Warlock Destruction 12.1 Class Set 4pc"] = {
1296572,
},
["Warlock Demonology 12.1 Class Set 2pc"] = {
1296573,
},
["Warlock Demonology 12.1 Class Set 4pc"] = {
1296574,
},
["Priest Holy 12.1 Class Set 2pc"] = {
1296575,
},
["Priest Holy 12.1 Class Set 4pc"] = {
1296576,
},
["Priest Discipline 12.1 Class Set 2pc"] = {
1296577,
},
["Priest Discipline 12.1 Class Set 4pc"] = {
1296578,
},
["Priest Shadow 12.1 Class Set 2pc"] = {
1296579,
},
["Priest Shadow 12.1 Class Set 4pc"] = {
1296580,
},
["Mage Arcane 12.1 Class Set 2pc"] = {
1296581,
},
["Mage Arcane 12.1 Class Set 4pc"] = {
1296582,
},
["Mage Fire 12.1 Class Set 2pc"] = {
1296583,
},
["Mage Fire 12.1 Class Set 4pc"] = {
1296584,
},
["Mage Frost 12.1 Class Set 2pc"] = {
1296585,
},
["Mage Frost 12.1 Class Set 4pc"] = {
1296586,
},
["Rogue Outlaw 12.1 Class Set 2pc"] = {
1296588,
},
["Rogue Outlaw 12.1 Class Set 4pc"] = {
1296589,
},
["Rogue Assassination 12.1 Class Set 2pc"] = {
1296590,
},
["Rogue Assassination 12.1 Class Set 4pc"] = {
1296591,
},
["Rogue Subtlety 12.1 Class Set 2pc"] = {
1296592,
},
["Rogue Subtlety 12.1 Class Set 4pc"] = {
1296593,
},
["Ola de silencio"] = {
1296594,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["Druid Balance 12.1 Class Set 2pc"] = {
1296603,
},
["Druid Balance 12.1 Class Set 4pc"] = {
1296604,
},
["Druid Feral 12.1 Class Set 2pc"] = {
1296605,
},
["Druid Feral 12.1 Class Set 4pc"] = {
1296606,
},
["Druid Guardian 12.1 Class Set 2pc"] = {
1296607,
},
["Druid Guardian 12.1 Class Set 4pc"] = {
1296608,
},
["Druid Restoration 12.1 Class Set 2pc"] = {
1296609,
},
["Druid Restoration 12.1 Class Set 4pc"] = {
1296610,
},
["Demon Hunter Havoc 12.1 Class Set 2pc"] = {
1296611,
},
["Demon Hunter Havoc 12.1 Class Set 4pc"] = {
1296612,
},
["Demon Hunter Vengeance 12.1 Class Set 2pc"] = {
1296613,
},
["Demon Hunter Vengeance 12.1 Class Set 4pc"] = {
1296614,
},
["Demon Hunter Devourer 12.1 Class Set 2pc"] = {
1296615,
},
["Demon Hunter Devourer 12.1 Class Set 4pc"] = {
1296616,
},
["Monk Brewmaster 12.1 Class Set 2pc"] = {
1296617,
},
["Monk Brewmaster 12.1 Class Set 4pc"] = {
1296618,
},
["Monk Mistweaver 12.1 Class Set 2pc"] = {
1296619,
},
["Monk Mistweaver 12.1 Class Set 4pc"] = {
1296620,
},
["Monk Windwalker 12.1 Class Set 2pc"] = {
1296621,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Ritmo inquebrantable"] = {
1296624,
1297033,
},
["Shaman Elemental 12.1 Class Set 2pc"] = {
1296625,
},
["Shaman Elemental 12.1 Class Set 4pc"] = {
1296626,
},
["Shaman Enhancement 12.1 Class Set 2pc"] = {
1296627,
},
["Shaman Enhancement 12.1 Class Set 4pc"] = {
1296628,
},
["Shaman Restoration 12.1 Class Set 2pc"] = {
1296629,
},
["Shaman Restoration 12.1 Class Set 4pc"] = {
1296630,
},
["Hunter Beast Mastery 12.1 Class Set 2pc"] = {
1296631,
},
["Hunter Beast Mastery 12.1 Class Set 4pc"] = {
1296632,
},
["Hunter Marksmanship 12.1 Class Set 2pc"] = {
1296633,
},
["Hunter Marksmanship 12.1 Class Set 4pc"] = {
1296634,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296635,
1296636,
},
["Evoker Augmentation 12.1 Class Set 2pc"] = {
1296637,
},
["Evoker Augmentation 12.1 Class Set 4pc"] = {
1296638,
},
["Evoker Devastation 12.1 Class Set 2pc"] = {
1296639,
},
["Evoker Devastation 12.1 Class Set 4pc"] = {
1296640,
},
["Evoker Preservation 12.1 Class Set 2pc"] = {
1296641,
},
["Evoker Preservation 12.1 Class Set 4pc"] = {
1296642,
},
["Warrior Arms 12.1 Class Set 2pc"] = {
1296643,
},
["Warrior Arms 12.1 Class Set 4pc"] = {
1296644,
},
["Warrior Fury 12.1 Class Set 2pc"] = {
1296645,
},
["Warrior Fury 12.1 Class Set 4pc"] = {
1296646,
},
["Warrior Protection 12.1 Class Set 2pc"] = {
1296647,
},
["Warrior Protection 12.1 Class Set 4pc"] = {
1296648,
},
["Death Knight Blood 12.1 Class Set 2pc"] = {
1296650,
},
["Death Knight Blood 12.1 Class Set 4pc"] = {
1296651,
},
["Death Knight Frost 12.1 Class Set 2pc"] = {
1296652,
},
["Death Knight Frost 12.1 Class Set 4pc"] = {
1296653,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1296654,
1297063,
1297087,
},
["Death Knight Unholy 12.1 Class Set 4pc"] = {
1296655,
},
["Paladin Holy 12.1 Class Set 2pc"] = {
1296656,
},
["Paladin Holy 12.1 Class Set 4pc"] = {
1296657,
},
["Paladin Protection 12.1 Class Set 2pc"] = {
1296658,
},
["Paladin Protection 12.1 Class Set 4pc"] = {
1296659,
},
["Paladin Retribution 12.1 Class Set 2pc"] = {
1296660,
},
["Paladin Retribution 12.1 Class Set 4pc"] = {
1296661,
},
["[DNT] Add Gold"] = {
1296668,
1296685,
1296703,
1296707,
1296711,
1296712,
1296725,
},
["Jabalí floraluz despiadado"] = {
1296670,
1296672,
},
["Baluarte de capitán"] = {
1296671,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["Invocar succionador arcano"] = {
1296679,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Periodic + Spell Visual"] = {
1296681,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Missile"] = {
1296684,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Summon"] = {
1296686,
},
["[DNT] Stage 01 Summoner - 2a. Summon Melee"] = {
1296690,
},
["[DNT] Stage 01 Summoner - 2b. Summon Ranged"] = {
1296691,
},
["[DNT] Crowd"] = {
1296698,
},
["[DNT] Coin Visual"] = {
1296709,
},
["Fe en Ula'tek"] = {
1296714,
},
["Jinete de mechabruja otoñal"] = {
1296724,
},
["Trampas de sangre"] = {
1296727,
},
["Caminamuerte cerúleo"] = {
1296731,
},
["Mutilador de luximadera afilado"] = {
1296732,
},
["Traje de meca amatista"] = {
1296734,
},
["Luximadera abrasadora"] = {
1296735,
},
["Negar poder"] = {
1296743,
1296745,
},
["¡Cuenta regresiva!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["Tanque triturador apuesta segura"] = {
1296756,
},
["[DNT] Max Player Level"] = {
1296757,
},
["Tanque triturador renta garantizada"] = {
1296758,
},
["Tanque triturador buen rendimiento"] = {
1296759,
},
["Tanque triturador especulador"] = {
1296760,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Found, Missile"] = {
1296862,
},
["12.1 Delves - Fungarians03 - V04 - Atlar: Targeting, Player"] = {
1296863,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Area Trigger, Periodic > Targeting > Missile"] = {
1296864,
},
["[DNT] Collectible Get Missile"] = {
1296865,
},
["Canalizador de luximadera pulido"] = {
1296874,
},
["Explosión de luz abrasadora"] = {
1296876,
1296979,
},
["Protoveneno cambiante"] = {
1296878,
1296880,
1296882,
1297011,
},
["Acelerón de colmillos"] = {
1296884,
},
["Sombras etéreas"] = {
1296889,
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["Golpes de tormenta"] = {
1296912,
},
["Tajo flamígero"] = {
1296921,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Poder acumulativo"] = {
1296930,
},
["Furia de los muertos"] = {
1296934,
},
["Controlador meteorológico de Canto Tormenta"] = {
1296939,
},
["Nublado"] = {
1296941,
},
["Flecha radiante"] = {
1296960,
1300187,
},
["Erupción de protoveneno"] = {
1296962,
1297052,
},
["Ruptura umbría"] = {
1296963,
},
["Fisura del Vacío"] = {
1296966,
1296967,
},
["Ojo"] = {
1296968,
},
["Orden de Mor'zahi"] = {
1296975,
1297022,
1297024,
},
["Dilatación"] = {
1296976,
},
["Protoveneno"] = {
1296977,
1296978,
1299021,
1299030,
},
["[DNT]Cloud cosmetic"] = {
1296983,
},
["[DNT]Cloud lightning"] = {
1296984,
1296993,
1297007,
},
["Jinete de mechabruja musgosa"] = {
1296985,
},
["Jinete de mechabruja de luz lunar"] = {
1296986,
},
["Jinete de mechabruja escarlata"] = {
1296987,
},
["Jinete de mechabruja ruborizada"] = {
1296988,
},
["Jinete de mechabruja carmín"] = {
1296989,
},
["Égida distorsionada"] = {
1296997,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Golpe retorcido"] = {
1297016,
},
["¡Poco equipado!"] = {
1297020,
},
["Erupción de veneno purgado"] = {
1297021,
},
["Aplicando traslocador"] = {
1297023,
},
["¡Hambriento!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Faro de mano veloluz"] = {
1297041,
},
["Encender antorcha de las sombras"] = {
1297043,
},
["Encender antorcha sombría"] = {
1297044,
},
["Vapor sanador"] = {
1297050,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Disipar Nova de traslación"] = {
1297059,
},
["Recoger aplique de enrollaalmas"] = {
1297066,
},
["Recoger caldero de Ula'tek"] = {
1297069,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Resguardo mejorado"] = {
1297073,
},
["Agarre marchitante"] = {
1297091,
},
["Retorcezno corrosivo"] = {
1297094,
},
["Venolmillo volátil"] = {
1297098,
},
["Azote de gravedad"] = {
1297108,
1297112,
1297116,
1297117,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Almas amani"] = {
1297114,
1297119,
},
["[DNT] Toxic Snare Heartbeat"] = {
1297146,
},
["[DNT] Pack Ambush Heartbeat"] = {
1297148,
},
["[DNT] Corpse Snake Summon"] = {
1297150,
},
["[DNT] Collectible Get RW 001"] = {
1297151,
},
["[DNT] Collectible Get RW 002"] = {
1297152,
},
["[DNT] Collectible Get RW 003"] = {
1297153,
},
["[DNT] Collectible Get RW 004"] = {
1297154,
},
["[DNT] Collectible Get RW 005"] = {
1297155,
},
["[DNT] Collectible Get RW 006"] = {
1297156,
},
["[DNT] Collectible Get RW 007"] = {
1297157,
},
["[DNT] Collectible Get RW 008"] = {
1297158,
},
["[DNT] Collectible Get RW 009"] = {
1297159,
},
["[DNT] Collectible Get RW 010"] = {
1297160,
},
["[DNT] Collectible Get RW 011"] = {
1297161,
},
["[DNT] Collectible Get RW 012"] = {
1297162,
},
["[DNT] Collectible Get RW 013"] = {
1297163,
},
["[DNT] Collectible Get RW 014"] = {
1297164,
},
["[DNT] Collectible Get RW 015"] = {
1297165,
},
["[DNT] Collectible Get RW 016"] = {
1297166,
},
["[DNT] Collectible Get RW 017"] = {
1297167,
},
["[DNT] Collectible Get RW 018"] = {
1297168,
},
["[DNT] Collectible Get RW 019"] = {
1297169,
},
["[DNT] Collectible Get RW 020"] = {
1297170,
},
["[DNT] Collectible Get RW 021"] = {
1297171,
},
["[DNT] Collectible Get RW 022"] = {
1297172,
},
["[DNT] Collectible Get RW 023"] = {
1297173,
},
["[DNT] Collectible Get RW 024"] = {
1297174,
},
["[DNT] Collectible Get RW 025"] = {
1297175,
},
["[DNT] Collectible Get RW 026"] = {
1297176,
},
["[DNT] Collectible Get RW 027"] = {
1297177,
},
["[DNT] Collectible Get RW 028"] = {
1297178,
},
["[DNT] Collectible Get RW 029"] = {
1297179,
},
["[DNT] Collectible Get RW 030"] = {
1297180,
},
["[DNT] Collectible Get RW 031"] = {
1297181,
},
["[DNT] Collectible Get RW 032"] = {
1297182,
},
["[DNT] Collectible Get RW 033"] = {
1297183,
},
["[DNT] Collectible Get RW 034"] = {
1297184,
},
["[DNT] Collectible Get RW 035"] = {
1297185,
},
["[DNT] Collectible Get RW 036"] = {
1297186,
},
["[DNT] Collectible Get RW 037"] = {
1297187,
},
["[DNT] Collectible Get RW 038"] = {
1297188,
},
["[DNT] Collectible Get RW 039"] = {
1297190,
},
["[DNT] Collectible Get RW 040"] = {
1297191,
},
["[DNT] Collectible Get RW 041"] = {
1297192,
},
["[DNT] Collectible Get RW 042"] = {
1297193,
},
["[DNT] Collectible Get RW 043"] = {
1297194,
},
["[DNT] Collectible Get RW 044"] = {
1297195,
},
["[DNT] Collectible Get RW 045"] = {
1297196,
},
["[DNT] Collectible Get RW 046"] = {
1297197,
},
["[DNT] Collectible Get RW 047"] = {
1297198,
},
["[DNT] Collectible Get RW 048"] = {
1297199,
},
["[DNT] Collectible Get RW 049"] = {
1297200,
},
["[DNT] Collectible Get RW 050"] = {
1297201,
},
["[DNT] Collectible Get RW 051"] = {
1297202,
},
["[DNT] Collectible Get RW 052"] = {
1297203,
},
["[DNT] Collectible Get RW 053"] = {
1297204,
},
["[DNT] Collectible Get RW 054"] = {
1297205,
},
["[DNT] Collectible Get RW 055"] = {
1297206,
},
["[DNT] Collectible Get RW 056"] = {
1297207,
},
["[DNT] Collectible Get RW 057"] = {
1297208,
},
["[DNT] Collectible Get RW 058"] = {
1297209,
},
["[DNT] Collectible Get RW 059"] = {
1297210,
},
["[DNT] Collectible Get RW 060"] = {
1297211,
},
["Cate Test Damage"] = {
1297214,
},
["Erupción de veneno purgada"] = {
1297215,
},
["Serpiente venenosa (púrpura)"] = {
1297216,
},
["Venolmillo cáustico"] = {
1297217,
},
["Venolmillo carmesí"] = {
1297220,
},
["Serpiente venenosa (blanca)"] = {
1297223,
},
["Venolmillo aurífero"] = {
1297224,
},
["Tambor de guerra"] = {
1297225,
},
["Cate Test Aura"] = {
1297229,
},
["[DNT] Collectible Get FP 001"] = {
1297230,
},
["[DNT] Collectible Get FP 002"] = {
1297231,
},
["[DNT] Collectible Get FP 003"] = {
1297232,
},
["[DNT] Collectible Get FP 004"] = {
1297233,
},
["[DNT] Collectible Get FP 005"] = {
1297234,
},
["[DNT] Collectible Get FP 006"] = {
1297235,
},
["[DNT] Collectible Get FP 007"] = {
1297236,
},
["[DNT] Collectible Get FP 008"] = {
1297237,
},
["[DNT] Collectible Get FP 009"] = {
1297238,
},
["[DNT] Collectible Get FP 010"] = {
1297239,
},
["[DNT] Collectible Get FP 011"] = {
1297240,
},
["[DNT] Collectible Get FP 012"] = {
1297241,
},
["[DNT] Collectible Get FP 013"] = {
1297242,
},
["[DNT] Collectible Get FP 014"] = {
1297243,
},
["[DNT] Collectible Get FP 015"] = {
1297244,
},
["[DNT] Collectible Get FP 016"] = {
1297245,
},
["[DNT] Collectible Get FP 017"] = {
1297246,
},
["[DNT] Collectible Get FP 018"] = {
1297247,
},
["[DNT] Collectible Get FP 019"] = {
1297248,
},
["[DNT] Collectible Get FP 020"] = {
1297249,
},
["[DNT] Collectible Get FP 021"] = {
1297250,
},
["[DNT] Collectible Get FP 022"] = {
1297251,
},
["[DNT] Collectible Get FP 023"] = {
1297252,
},
["[DNT] Collectible Get FP 024"] = {
1297253,
},
["[DNT] Collectible Get FP 025"] = {
1297254,
},
["[DNT] Collectible Get FP 026"] = {
1297255,
},
["[DNT] Collectible Get FP 027"] = {
1297256,
},
["[DNT] Collectible Get FP 028"] = {
1297257,
},
["[DNT] Collectible Get FP 029"] = {
1297258,
},
["[DNT] Collectible Get FP 030"] = {
1297259,
},
["[DNT] Collectible Get FP 031"] = {
1297260,
},
["[DNT] Collectible Get FP 032"] = {
1297261,
},
["[DNT] Collectible Get FP 033"] = {
1297262,
},
["[DNT] Collectible Get FP 034"] = {
1297263,
},
["[DNT] Collectible Get FP 035"] = {
1297264,
},
["[DNT] Collectible Get FP 036"] = {
1297265,
},
["[DNT] Collectible Get FP 037"] = {
1297266,
},
["[DNT] Collectible Get FP 038"] = {
1297267,
},
["[DNT] Collectible Get FP 039"] = {
1297269,
},
["[DNT] Collectible Get FP 040"] = {
1297270,
},
["[DNT] Collectible Get FP 041"] = {
1297271,
},
["[DNT] Collectible Get FP 042"] = {
1297272,
},
["[DNT] Collectible Get FP 043"] = {
1297273,
},
["[DNT] Collectible Get FP 044"] = {
1297274,
},
["[DNT] Collectible Get FP 045"] = {
1297275,
},
["[DNT] Collectible Get FP 046"] = {
1297276,
},
["[DNT] Collectible Get FP 047"] = {
1297277,
},
["[DNT] Collectible Get FP 048"] = {
1297278,
},
["[DNT] Collectible Get FP 049"] = {
1297279,
},
["[DNT] Collectible Get FP 050"] = {
1297280,
},
["[DNT] Collectible Get FP 051"] = {
1297281,
},
["[DNT] Collectible Get FP 052"] = {
1297282,
},
["[DNT] Collectible Get FP 053"] = {
1297283,
},
["[DNT] Collectible Get FP 054"] = {
1297284,
},
["[DNT] Collectible Get FP 055"] = {
1297285,
},
["[DNT] Collectible Get FP 056"] = {
1297286,
},
["[DNT] Collectible Get FP 057"] = {
1297287,
},
["[DNT] Collectible Get FP 058"] = {
1297288,
},
["[DNT] Collectible Get FP 059"] = {
1297289,
},
["[DNT] Collectible Get FP 060"] = {
1297290,
},
["[DNT] Corpse Snake Heartbeat"] = {
1297304,
},
["Vínculo eterno"] = {
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Presa: Tormentos"] = {
1297318,
1311952,
},
["Veneno de Ula'tek"] = {
1297336,
},
["Ráfaga mística"] = {
1297344,
1297345,
1297346,
},
["[DNT] Kill Credit - Outpost"] = {
1297348,
},
["[DNT] Kill Credit - Fungal Processing"] = {
1297349,
},
["[DNT] Kill Credit - Fungal Forest"] = {
1297350,
},
["[DNT] Kill Credit - Transit Hub"] = {
1297351,
},
["Barrido de alma"] = {
1297373,
},
["Grilletes de alma"] = {
1297379,
1307800,
1307803,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Ojo versátil"] = {
1297386,
},
["Ojo crítico"] = {
1297387,
},
["Ojo apresurado"] = {
1297388,
},
["Ojo maestro"] = {
1297389,
},
["Redireccionando energía arcana"] = {
1297390,
},
["Trituraalmas apófico"] = {
1297404,
},
["Benigno del cielo primitivo"] = {
1297405,
},
["Atracador malefillama"] = {
1297407,
},
["Furia de cazapresa"] = {
1297408,
},
["[DNT] Midsummer Fire"] = {
1297409,
},
["Al matadero"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Gélidus Máximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Seguir ruta de vuelo - Punto del Fundador"] = {
1297419,
},
["Seguir ruta de vuelo - Costas del Ventajo"] = {
1297420,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon OnSpawn"] = {
1297423,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon Worshippers"] = {
1297425,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Summon"] = {
1297426,
},
["Atiborrador torturado"] = {
1297427,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Reflejo arcano"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Regresar a Reposo"] = {
1297446,
},
["Cosmetic - Reading Book (DNT)"] = {
1297447,
},
["Take Flight Path (DNT)"] = {
1297450,
},
["In Razorwind (DNT)"] = {
1297453,
},
["[DNT] Tortollan Collectible Visual - RW 001"] = {
1297456,
},
["[DNT] Tortollan Collectible Visual - RW 002"] = {
1297457,
},
["[DNT] Tortollan Collectible Visual - RW 003"] = {
1297458,
},
["[DNT] Tortollan Collectible Visual - RW 004"] = {
1297459,
},
["[DNT] Tortollan Collectible Visual - RW 005"] = {
1297460,
},
["[DNT] Tortollan Collectible Visual - RW 006"] = {
1297461,
},
["[DNT] Tortollan Collectible Visual - RW 007"] = {
1297462,
},
["[DNT] Tortollan Collectible Visual - RW 008"] = {
1297463,
},
["[DNT] Tortollan Collectible Visual - RW 009"] = {
1297464,
},
["[DNT] Tortollan Collectible Visual - RW 010"] = {
1297465,
},
["[DNT] Tortollan Collectible Visual - RW 011"] = {
1297466,
},
["[DNT] Tortollan Collectible Visual - RW 012"] = {
1297467,
},
["[DNT] Tortollan Collectible Visual - RW 013"] = {
1297468,
},
["[DNT] Tortollan Collectible Visual - RW 014"] = {
1297469,
},
["[DNT] Tortollan Collectible Visual - RW 015"] = {
1297470,
},
["[DNT] Tortollan Collectible Visual - RW 016"] = {
1297471,
},
["[DNT] Tortollan Collectible Visual - RW 017"] = {
1297472,
},
["[DNT] Tortollan Collectible Visual - RW 018"] = {
1297473,
},
["[DNT] Tortollan Collectible Visual - RW 019"] = {
1297474,
},
["[DNT] Tortollan Collectible Visual - RW 020"] = {
1297475,
},
["[DNT] Tortollan Collectible Visual - RW 021"] = {
1297476,
},
["[DNT] Tortollan Collectible Visual - RW 022"] = {
1297477,
},
["[DNT] Tortollan Collectible Visual - RW 023"] = {
1297478,
},
["[DNT] Tortollan Collectible Visual - RW 024"] = {
1297479,
},
["[DNT] Tortollan Collectible Visual - RW 025"] = {
1297480,
},
["[DNT] Tortollan Collectible Visual - RW 026"] = {
1297481,
},
["[DNT] Tortollan Collectible Visual - RW 027"] = {
1297482,
},
["[DNT] Tortollan Collectible Visual - RW 028"] = {
1297483,
},
["[DNT] Tortollan Collectible Visual - RW 029"] = {
1297484,
},
["[DNT] Tortollan Collectible Visual - RW 030"] = {
1297485,
},
["[DNT] Tortollan Collectible Visual - RW 031"] = {
1297486,
},
["[DNT] Tortollan Collectible Visual - RW 032"] = {
1297487,
},
["[DNT] Tortollan Collectible Visual - RW 033"] = {
1297488,
},
["[DNT] Tortollan Collectible Visual - RW 034"] = {
1297489,
},
["[DNT] Tortollan Collectible Visual - RW 035"] = {
1297490,
},
["[DNT] Tortollan Collectible Visual - RW 036"] = {
1297491,
},
["[DNT] Tortollan Collectible Visual - RW 037"] = {
1297492,
},
["[DNT] Tortollan Collectible Visual - RW 038"] = {
1297493,
},
["[DNT] Tortollan Collectible Visual - RW 039"] = {
1297494,
},
["[DNT] Tortollan Collectible Visual - RW 040"] = {
1297495,
},
["[DNT] Tortollan Collectible Visual - RW 041"] = {
1297496,
},
["[DNT] Tortollan Collectible Visual - RW 042"] = {
1297497,
},
["[DNT] Tortollan Collectible Visual - RW 043"] = {
1297498,
},
["[DNT] Tortollan Collectible Visual - RW 044"] = {
1297499,
},
["[DNT] Tortollan Collectible Visual - RW 045"] = {
1297500,
},
["[DNT] Tortollan Collectible Visual - RW 046"] = {
1297501,
},
["[DNT] Tortollan Collectible Visual - RW 047"] = {
1297502,
},
["[DNT] Tortollan Collectible Visual - RW 048"] = {
1297503,
},
["[DNT] Tortollan Collectible Visual - RW 049"] = {
1297504,
},
["[DNT] Tortollan Collectible Visual - RW 050"] = {
1297505,
},
["[DNT] Tortollan Collectible Visual - RW 051"] = {
1297506,
},
["[DNT] Tortollan Collectible Visual - RW 052"] = {
1297507,
},
["[DNT] Tortollan Collectible Visual - RW 053"] = {
1297508,
},
["[DNT] Tortollan Collectible Visual - RW 054"] = {
1297509,
},
["[DNT] Tortollan Collectible Visual - RW 055"] = {
1297510,
},
["[DNT] Tortollan Collectible Visual - RW 056"] = {
1297511,
},
["[DNT] Tortollan Collectible Visual - RW 057"] = {
1297512,
},
["[DNT] Tortollan Collectible Visual - RW 058"] = {
1297513,
},
["[DNT] Tortollan Collectible Visual - RW 059"] = {
1297514,
},
["[DNT] Tortollan Collectible Visual - RW 060"] = {
1297515,
},
["[DNT] Necro Beam"] = {
1297516,
},
["Protección estelar"] = {
1297521,
},
["R0CKY"] = {
1297523,
1297585,
},
["[DNT] Tortollan Collectible Visual - FP 001"] = {
1297525,
},
["[DNT] Tortollan Collectible Visual - FP 002"] = {
1297526,
},
["[DNT] Tortollan Collectible Visual - FP 003"] = {
1297527,
},
["[DNT] Tortollan Collectible Visual - FP 004"] = {
1297528,
},
["[DNT] Tortollan Collectible Visual - FP 005"] = {
1297529,
},
["[DNT] Tortollan Collectible Visual - FP 006"] = {
1297530,
},
["[DNT] Tortollan Collectible Visual - FP 007"] = {
1297531,
},
["[DNT] Tortollan Collectible Visual - FP 008"] = {
1297532,
},
["[DNT] Tortollan Collectible Visual - FP 009"] = {
1297533,
},
["[DNT] Tortollan Collectible Visual - FP 010"] = {
1297534,
},
["[DNT] Tortollan Collectible Visual - FP 011"] = {
1297535,
},
["[DNT] Tortollan Collectible Visual - FP 012"] = {
1297536,
},
["[DNT] Tortollan Collectible Visual - FP 013"] = {
1297537,
},
["[DNT] Tortollan Collectible Visual - FP 014"] = {
1297538,
},
["[DNT] Tortollan Collectible Visual - FP 015"] = {
1297539,
},
["[DNT] Tortollan Collectible Visual - FP 016"] = {
1297540,
},
["[DNT] Tortollan Collectible Visual - FP 017"] = {
1297541,
},
["[DNT] Tortollan Collectible Visual - FP 018"] = {
1297542,
},
["[DNT] Tortollan Collectible Visual - FP 019"] = {
1297543,
},
["[DNT] Tortollan Collectible Visual - FP 020"] = {
1297544,
},
["[DNT] Tortollan Collectible Visual - FP 021"] = {
1297545,
},
["[DNT] Tortollan Collectible Visual - FP 022"] = {
1297546,
},
["[DNT] Tortollan Collectible Visual - FP 023"] = {
1297547,
},
["[DNT] Tortollan Collectible Visual - FP 024"] = {
1297548,
},
["[DNT] Tortollan Collectible Visual - FP 025"] = {
1297549,
},
["[DNT] Tortollan Collectible Visual - FP 026"] = {
1297550,
},
["[DNT] Tortollan Collectible Visual - FP 027"] = {
1297551,
},
["[DNT] Tortollan Collectible Visual - FP 028"] = {
1297552,
},
["[DNT] Tortollan Collectible Visual - FP 029"] = {
1297553,
},
["[DNT] Tortollan Collectible Visual - FP 030"] = {
1297554,
},
["[DNT] Tortollan Collectible Visual - FP 031"] = {
1297555,
},
["[DNT] Tortollan Collectible Visual - FP 032"] = {
1297556,
},
["[DNT] Tortollan Collectible Visual - FP 033"] = {
1297557,
},
["[DNT] Tortollan Collectible Visual - FP 034"] = {
1297558,
},
["[DNT] Tortollan Collectible Visual - FP 035"] = {
1297559,
},
["[DNT] Tortollan Collectible Visual - FP 036"] = {
1297560,
},
["[DNT] Tortollan Collectible Visual - FP 037"] = {
1297561,
},
["[DNT] Tortollan Collectible Visual - FP 038"] = {
1297562,
},
["[DNT] Tortollan Collectible Visual - FP 039"] = {
1297563,
},
["[DNT] Tortollan Collectible Visual - FP 040"] = {
1297564,
},
["[DNT] Tortollan Collectible Visual - FP 041"] = {
1297565,
},
["[DNT] Tortollan Collectible Visual - FP 042"] = {
1297566,
},
["[DNT] Tortollan Collectible Visual - FP 043"] = {
1297567,
},
["[DNT] Tortollan Collectible Visual - FP 044"] = {
1297568,
},
["[DNT] Tortollan Collectible Visual - FP 045"] = {
1297569,
},
["[DNT] Tortollan Collectible Visual - FP 046"] = {
1297570,
},
["[DNT] Tortollan Collectible Visual - FP 047"] = {
1297571,
},
["[DNT] Tortollan Collectible Visual - FP 048"] = {
1297572,
},
["[DNT] Tortollan Collectible Visual - FP 049"] = {
1297573,
},
["[DNT] Tortollan Collectible Visual - FP 050"] = {
1297574,
},
["[DNT] Tortollan Collectible Visual - FP 051"] = {
1297575,
},
["[DNT] Tortollan Collectible Visual - FP 052"] = {
1297576,
},
["[DNT] Tortollan Collectible Visual - FP 053"] = {
1297577,
},
["[DNT] Tortollan Collectible Visual - FP 054"] = {
1297578,
},
["[DNT] Tortollan Collectible Visual - FP 055"] = {
1297579,
},
["[DNT] Tortollan Collectible Visual - FP 056"] = {
1297580,
},
["[DNT] Tortollan Collectible Visual - FP 057"] = {
1297581,
},
["[DNT] Tortollan Collectible Visual - FP 058"] = {
1297582,
},
["[DNT] Tortollan Collectible Visual - FP 059"] = {
1297583,
},
["[DNT] Tortollan Collectible Visual - FP 060"] = {
1297584,
},
["[DNT] Cosmetic Poison Aura"] = {
1297590,
1309629,
},
["Infundir con Vacío"] = {
1297591,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Santuario de abundancia"] = {
1297609,
1297610,
},
["Deceso demorado"] = {
1297618,
},
["Cuchilla venenosa"] = {
1297620,
},
["Paliza venenosa"] = {
1297622,
1298894,
},
["Gema de alma ennegrecida"] = {
1297635,
},
["P0LV0R13NTO"] = {
1297638,
1297641,
1297642,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Formado en escaleras"] = {
1297643,
},
["Defensa unida"] = {
1297644,
1297645,
1297646,
1300175,
},
["G-00"] = {
1297647,
},
["Parche de escarcha"] = {
1297648,
},
["Esparcir llamas"] = {
1297650,
1314061,
},
["Rito de los hash'ey"] = {
1297651,
1297652,
1297654,
},
["Rito de Jan'alai"] = {
1297655,
},
["Dummy Visual Spell"] = {
1297658,
},
["[DNT] Brain Channel - Channel Directed Anim - 2 sec"] = {
1297661,
},
["[DNT] Splashy Splashy"] = {
1297662,
},
["Rito de Halazzi"] = {
1297663,
},
["Rito de Akil'zon"] = {
1297664,
},
["Rito de Nalorakk"] = {
1297665,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Poder castigador"] = {
1297676,
},
["Peridoto amani opalescente"] = {
1297679,
},
["Lapislázuli amani penetrante"] = {
1297680,
},
["Granate amani furioso"] = {
1297681,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["Brisa sanadora"] = {
1297696,
},
["Suministros podridos"] = {
1297698,
1297699,
},
["Guarda prisma de cazapresa"] = {
1297702,
},
["Rompegrietas de cazapresa"] = {
1297704,
},
["Virulencia"] = {
1297707,
1299899,
1300089,
1312189,
},
["Incrustajoyas miasmático"] = {
1297709,
1309820,
},
["[DNT] Entry - Player Choice, Abundant Run x2 Cover"] = {
1297717,
},
["[DNT] Entry - Player Choice, Abundant Run x4 Cover"] = {
1297718,
},
["[DNT] Entry - Player Choice, Abundant Run x8 Cover"] = {
1297719,
},
["¡Al agua!"] = {
1297722,
},
["Escondite de sombras"] = {
1297724,
1298968,
},
["Destino magnificado"] = {
1297728,
},
["[DNT] Vibes Control"] = {
1297736,
},
["Imágenes arcanas"] = {
1297741,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Corazón voraz de Ula'tek"] = {
1297760,
1297761,
},
["Rabia bestial"] = {
1297763,
},
["Tótem de Ola de sanación"] = {
1297764,
},
["Teletransporte a Tormenta del Vacío"] = {
1297765,
1297766,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abundancia - Misil"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Despertar guardián de alma"] = {
1297772,
},
["Ruptura repentina"] = {
1297779,
1297780,
1297781,
},
["¡ABUNDANCIA GLORIOSA!"] = {
1297788,
1299207,
},
["Resonancia de los enrollaalmas"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Embate vigoroso"] = {
1297797,
1297861,
1310033,
1318176,
},
["[DNT] Tortollan Umbrella"] = {
1297798,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile"] = {
1297799,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override unlock quest"] = {
1297801,
},
["Conocimiento sobre ganchos"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Caldero de Hiel de corazón viviente"] = {
1297808,
},
["Forma extraña de Dundun"] = {
1297815,
1297821,
},
["Inmunidad de protector de mascotas"] = {
1297826,
1297827,
1297830,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, C"] = {
1297834,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, B"] = {
1297835,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, A"] = {
1297838,
},
["Destrucción de huevo"] = {
1297850,
},
["Lanzamiento de gancho veloluz"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Desplegar planeador de esporas"] = {
1297857,
},
["Cancelar despliegue de planeador de esporas"] = {
1297858,
},
["Confundido por el Vacío"] = {
1297862,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Summon at Point"] = {
1297865,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Periodic > Summon at Point"] = {
1297866,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Missile"] = {
1297874,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Approach Ping"] = {
1297879,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Area Trigger"] = {
1297882,
},
["Superabundante"] = {
1297887,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 04 - Reward Rank 4 - Decor"] = {
1297894,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 06 - Reward Rank 6 - Decor"] = {
1297895,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 08 - Reward Rank 8 - Decor"] = {
1297896,
},
["Fuente de ira venenosa"] = {
1297908,
1297911,
},
["Sangrado mortal"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Apetitosa"] = {
1297936,
},
["[DNT] Beach ball charge"] = {
1297957,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Summon"] = {
1297961,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Missile"] = {
1297962,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Periodic > Missile > Summon"] = {
1297963,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Area Trigger"] = {
1297964,
},
["[DNT] Step 01 Completed Results"] = {
1297973,
},
["[DNT] Remove Immunity"] = {
1297975,
1297976,
1297979,
1297980,
1297981,
1298071,
1298072,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Summon"] = {
1297982,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Missile"] = {
1297983,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Periodic > Missile > Summon"] = {
1297984,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Area Trigger"] = {
1297985,
},
["Cover Spell [DNT]"] = {
1297991,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Summon"] = {
1297995,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Missile"] = {
1297996,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Periodic > Missile > Summon"] = {
1297997,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Area Trigger"] = {
1297998,
},
["Toxina de sapo explosiva"] = {
1298001,
1305904,
1305906,
1306740,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Summon"] = {
1298003,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Missile"] = {
1298004,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Periodic > Missile > Summon"] = {
1298005,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Area Trigger"] = {
1298006,
},
["Veneno coraescarcha"] = {
1298011,
1298137,
1305912,
1305914,
},
["Recoger piña ardiente de Zul'Aman"] = {
1298012,
},
["Recoger brote de palmera de pantano de Zul'Aman"] = {
1298014,
},
["Recoger pangorraíz reptadora de Zul'Aman"] = {
1298016,
},
["Zatha'tek, Aliento de corrupción"] = {
1298023,
},
["Recoger nidada nutrida de huevos de linaje"] = {
1298034,
},
["Recoger grupo de huevos de linaje nutridos"] = {
1298036,
},
["Recoger huevos de linaje nutridos"] = {
1298038,
},
["Recoger nidada inerte de huevos de linaje"] = {
1298040,
},
["Recoger huevo de linaje inerte"] = {
1298042,
},
["Recoger grupo de huevos de linaje inertes"] = {
1298048,
},
["Toxina de esporas fantasmal"] = {
1298052,
1298149,
1305920,
1305924,
},
["Invocar Abism-O-bot 8002"] = {
1298053,
1298054,
},
["12.1 Delves - DevouringHost01 - V04 - Boss: Area Trigger"] = {
1298058,
},
["[DNT]Drum Left Playing"] = {
1298065,
},
["[DNT]Drum Right Playing"] = {
1298066,
},
["Conversation launch [DNT]"] = {
1298075,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Acquired"] = {
1298078,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Targeting Aura"] = {
1298084,
},
["Jan'thrazet, el Colmillo Espiritual"] = {
1298085,
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Llevar madera de barricada amani"] = {
1298088,
},
["Prueba: Destrucción de la plataforma principal"] = {
1298096,
},
["Buscadores pútridos"] = {
1298097,
1298102,
1298104,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Tripulante del contramaestre Nema"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["10 por ciento de salud"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Sobrestantes de élite"] = {
1298148,
},
["Presencia de élite - Legión Estrella Negra"] = {
1298150,
},
["Presencia de élite - Jinetes de distorsión"] = {
1298151,
},
["Marea arrasadora"] = {
1298152,
1298154,
1298157,
},
["[DNT] Quest Complete: WQ"] = {
1298164,
},
["[DNT] Quest Complete: Rare"] = {
1298165,
},
["[DNT] Quest Complete: Event"] = {
1298166,
},
["[DNT] Quest Complete: World Boss"] = {
1298168,
},
["[DNT] Quest Complete: Overseer/Affix"] = {
1298172,
},
["[DNT] Quest Complete: Elite Rival"] = {
1298176,
},
["Flauta de heraldo vinculaescama"] = {
1298210,
},
["[DNT] Quest Complete: WQ - Grand Theft Kaiju"] = {
1298213,
},
["[DNT] Quest Complete: WQ - Citadel WQs - Apply Ice Cube Aura"] = {
1298214,
},
["[DNT] Quest Complete: WQ - Complete + Update Auras/Phases/Interactions"] = {
1298216,
},
["Reacción escamosa"] = {
1298228,
1313303,
},
["Misiones de mundo de Val"] = {
1298232,
},
["Misiones de mundo de Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Presencia"] = {
1298244,
},
["Orden glacial"] = {
1298248,
},
["Orden perforadora"] = {
1298249,
},
["Espiral de escarcha"] = {
1298250,
1298251,
},
["Tromba de cristales"] = {
1298266,
1298267,
1298268,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Targeting KEN"] = {
1298272,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile KEN"] = {
1298274,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Target Acquired"] = {
1298292,
},
["Mutilación contagiada"] = {
1298293,
1307279,
1307285,
1307292,
1307295,
1307335,
1307403,
1310746,
1310747,
1310748,
1312821,
1312822,
},
["12.1 Delves - Fungarians03 - V04 - Burrow A: Cleanse"] = {
1298298,
},
["Salto abrasador"] = {
1298300,
1298301,
1298302,
},
["[DNT] In Ragewater Springs"] = {
1298328,
},
["Barrera de veneno"] = {
1298372,
},
["Profanación del Altar Serpenteante"] = {
1298381,
1298391,
1298393,
1298397,
1298399,
1298449,
1298452,
1298453,
1298594,
1298686,
1298690,
1298693,
1298701,
1298767,
1300893,
},
["Leer tablilla amani"] = {
1298382,
1303897,
},
["Toxina corrompida"] = {
1298395,
1298795,
},
["Baluarte del protector"] = {
1298401,
1298402,
1298403,
},
["Pattern Test (DNT)"] = {
1298408,
1313306,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Summon, Underground A"] = {
1298429,
},
["Corrosive Victory [DNT]"] = {
1298430,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Spawn Spell, Underground A"] = {
1298431,
},
["Victoria corrosiva"] = {
1298432,
1298433,
},
["Roc pintado del Festival del Sol"] = {
1298439,
},
["Conjunto: Tótems de llamas del Festival del Sol"] = {
1298441,
},
["Erupción de mojo"] = {
1298444,
1298577,
1298635,
1298637,
1300479,
1300480,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Rebote 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Bote chocón"] = {
1298526,
},
["Recoger simulación del Omnium Caminante del Sol"] = {
1298527,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["Botines raros"] = {
1298538,
1298540,
1298542,
},
["Objetos saqueados"] = {
1298543,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Cólera de Nalorakk"] = {
1298547,
1298548,
1298549,
},
["Generic Darker Screen (50%, Until Cancelled)"] = {
1298552,
},
["Generic Darker Screen (75%, Until Cancelled)"] = {
1298553,
},
["[DNT] Wave Tracker"] = {
1298560,
},
["AI Brain - Ula'tek - NPCs Interact - Ad on Aura: Hand Thrust and Trance"] = {
1298562,
},
["AI Brain - Ula'tek - Frilled Spitter: Anim Replace"] = {
1298563,
},
["AI Brain - Ula'tek - NPCs Interact - Advertiser: Spell Visual"] = {
1298567,
},
["[DNT] Naga Boss Marker"] = {
1298572,
1298946,
1316767,
},
["[DNT] Void Boss Marker"] = {
1298573,
1298947,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf"] = {
1298581,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf, Small"] = {
1298584,
},
["[DNT] Boss Marker Visual"] = {
1298589,
1298620,
},
["Ventisca tóxica"] = {
1298590,
1298592,
1298595,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Aliento bifurcado"] = {
1298603,
1298609,
1298610,
1302038,
},
["Hora de un respiro"] = {
1298617,
},
["AI Brain - Ula'tek - Responding Snakes"] = {
1298628,
},
["AI Brain - Ula'tek - Initiator: Hypnotize Snakes"] = {
1298629,
},
["[DNT] Pick Up Item"] = {
1298631,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor: Spell Visual"] = {
1298641,
},
["Orden de los hash'ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teletransporte a Naigtal"] = {
1298653,
1298655,
},
["Teletransporte a Val"] = {
1298657,
1298658,
},
["Emético de Dezi"] = {
1298659,
},
["Tromba de hachas"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Golpe de hidra"] = {
1298675,
1298677,
1298683,
},
["Daño residual"] = {
1298696,
1298697,
1298698,
1305993,
1306152,
},
["[DNT] Uninteractible"] = {
1298720,
},
["[DNT] Tortollan Kid Dive"] = {
1298721,
},
["[DNT] Defender Shenanigans - 01"] = {
1298739,
},
["[DNT] Defender Cover - 01"] = {
1298740,
},
["[DNT] Enemy"] = {
1298742,
},
["[DNT] Defender Shenanigans - 02"] = {
1298743,
},
["[DNT] Defender Shenanigans - 03"] = {
1298744,
},
["[DNT] Defender Shenanigans - 04"] = {
1298745,
},
["[DNT] Defender Cover - 02"] = {
1298746,
},
["[DNT] Defender Cover - 03"] = {
1298747,
},
["[DNT] Defender Cover - 04"] = {
1298748,
},
["[DNT] Tortollan Kid anim replacement"] = {
1298752,
},
["Congelamiento gástrico"] = {
1298763,
1298764,
},
["Liberación sombría"] = {
1298779,
},
["[DNT] Dive splash"] = {
1298787,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
