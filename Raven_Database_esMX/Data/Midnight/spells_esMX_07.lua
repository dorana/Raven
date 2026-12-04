local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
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
["Invocar lobo alfa guardián"] = {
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
227040,
272530,
1249286,
1326953,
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
213710,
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
["Acoplamiento de genes"] = {
143372,
143373,
},
["Agarre apretado"] = {
143375,
206970,
374776,
},
["Fragmento de vidrio"] = {
143380,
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
["Estandarte Lobo Gélido fantasma"] = {
143419,
},
["Tormenta de hierro"] = {
143420,
143421,
145565,
145566,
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
["Preparándose para salir"] = {
143449,
},
["Heridas ensangrentadas"] = {
143451,
},
["Ensangrentado"] = {
143452,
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
1250394,
1270274,
1270351,
1315446,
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
270197,
289575,
298017,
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
},
["Huesos de uñagrieta antiguos: inspeccionar"] = {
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
["Arenas desecantes"] = {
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
["Desecación"] = {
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
["Tomar estandarte Lobo Gélido"] = {
143584,
},
["Test Banner"] = {
143585,
205651,
},
["Reverse Death"] = {
143588,
157099,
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
["Rajadura venenosa"] = {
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
["Lanzar Antorcha de llama salvaje"] = {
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
["Vragor Exposition"] = {
143669,
},
["Skel'tik the Baleful Quest Credit"] = {
143670,
},
["Kul Bloodseeker Quest Credit"] = {
143676,
},
["Tomar la lanza de Ga'nar"] = {
143677,
},
["Sangre del Gusano"] = {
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
},
["Summon Kor'scrage Stalker"] = {
143756,
},
["Golpes agresivos"] = {
143762,
},
["Proyección sónica"] = {
143765,
143768,
143778,
},
["Ritual de Ciclón"] = {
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
["Cañón lanzador"] = {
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
289387,
440470,
441298,
441433,
},
["Marca de angustia"] = {
143808,
143812,
143822,
143840,
143842,
144365,
},
["Logro de fortificación"] = {
143809,
},
["Cho'gall Spawn Visual"] = {
143810,
},
["Darkness Cosmetic"] = {
143811,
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
236279,
236282,
334769,
334934,
458006,
458008,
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
["Savia de Pera gélida"] = {
143889,
},
["New Experimental Stats Driver"] = {
143893,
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
["Breach"] = {
143901,
},
["Botar fardo"] = {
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
["Multistrike"] = {
143911,
143912,
},
["Readiness"] = {
143914,
},
["Scorpar Young Aura"] = {
143915,
},
["Erradicar"] = {
143916,
184590,
184592,
196412,
196414,
224943,
244969,
246408,
246593,
249114,
269456,
269484,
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
["Speed"] = {
143922,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Avoidance"] = {
143927,
},
["Sturdiness"] = {
143928,
},
["Llamar Ciclón"] = {
143930,
},
["Cleave"] = {
143931,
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
},
["Invocar torreta magnética desactivada"] = {
143936,
},
["Summon Activated Magnet Turret"] = {
143938,
},
["Ambush Tracking"] = {
143943,
},
["Desgracia, pena y tristeza"] = {
143946,
143948,
143949,
143955,
},
["Glider Test"] = {
143951,
},
["Descarga de corrupción"] = {
143958,
144018,
144020,
277250,
364649,
404904,
404905,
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
["Desafío de mascota de duelo"] = {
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
231732,
281704,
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
["Estandarte del Señor del Trueno"] = {
144092,
},
["Resonancia sónica"] = {
144094,
},
["Calculado"] = {
144095,
},
["Festín de carne de gronn"] = {
144099,
},
["Caldera de fuego"] = {
144100,
},
["Usar caldera"] = {
144101,
},
["¡Entrar de un salto!"] = {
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
["Disminuir la manada"] = {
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
["Fade To Black"] = {
144149,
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
["Fingir muerte Grotan"] = {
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
321100,
},
["Dust Puff While Moving Effect"] = {
144179,
321101,
},
["Cola ígnea"] = {
144181,
144182,
},
["Fingir muerte permanente (sin animación, aturde, imposible de rastrear)"] = {
144184,
1215236,
1217923,
},
["Leche de Madre de Hielo"] = {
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
151140,
151141,
151142,
151143,
},
["Bichos Gorgrond"] = {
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
360070,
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
["Falla de desubicación"] = {
144434,
144469,
144589,
144594,
144666,
144667,
},
["Golpe de la Garra"] = {
144435,
166714,
176255,
219396,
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
217389,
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
["Barrido con garra"] = {
144445,
166774,
176256,
177130,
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
["Vuelo de Arak"] = {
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
["Teleport To East  Door"] = {
144518,
},
["Mordedura entorpecedora"] = {
144519,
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
467639,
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
["Teleport To North Door"] = {
144577,
},
["Teleport To West Door"] = {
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
["Montar el viento"] = {
144591,
},
["Superman Wisp State"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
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
239439,
251921,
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
175483,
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
403545,
408821,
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
["Chispa temporal"] = {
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
["Desubicación temporal"] = {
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
306677,
306699,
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
177438,
177472,
280095,
},
["Lanza de Trueno"] = {
144805,
144807,
144811,
144812,
144987,
144988,
},
["Invocar petalovil"] = {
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
["Teleport To South Door"] = {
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
["Boleadoras"] = {
144932,
144935,
158722,
167097,
167098,
215286,
215287,
253493,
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
250245,
353234,
353237,
353279,
353280,
356972,
1238266,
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
["Aliento de calor ardiente"] = {
144963,
},
["Flujo de los elementos"] = {
144964,
},
["Burning Heat Breath Effect"] = {
144965,
},
["Item - Shaman T16 Enhancement 4P Bonus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["Efecto de aliento de Escarcha cortante"] = {
144968,
},
["Invocar a guardián"] = {
144973,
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
["Aliento de Escarcha cortante"] = {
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
["Deshacer el hado"] = {
145009,
145010,
145014,
145015,
},
["Trofeo de ogro"] = {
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
["Rewind Fate Visual"] = {
145031,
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
["Montura encadenada"] = {
145040,
151038,
},
["Montar en quimera"] = {
145041,
145042,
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
["Vigilante de portales Hasabel"] = {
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
["Hoja de navaja"] = {
145137,
275782,
1304559,
1304560,
1304561,
1304840,
1323029,
1323030,
1323031,
1323032,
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
204986,
302706,
302707,
302708,
302710,
302711,
302712,
},
["Draka Exposition 1"] = {
145150,
},
["Garrasangre"] = {
145152,
208451,
208465,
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
["Lavalisk State"] = {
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
["Golpe de ogro"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Priest T16 Shadow 4P Bonus"] = {
145179,
},
["Lanza matagigantes"] = {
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
1287324,
1287815,
},
["Ceature XForm"] = {
145265,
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
["Martillo fundido"] = {
145277,
145287,
},
["Campo temporal: Celeridad"] = {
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
["Destrozar prisión de Pirofrío"] = {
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
223915,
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
["Favor de Exurotus"] = {
145342,
146091,
},
["Habla con Rota Pielsegura"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["Lazo magnético"] = {
145351,
145358,
},
["Bola de nieve portátil"] = {
145359,
},
["Fingir muerte permanente (aturde, imposible de rastrear, imposible de interactuar, inmune)"] = {
145362,
},
["Fingir muerte permanente (aturde, imposible de rastrear, inmune)"] = {
145363,
165097,
169093,
300332,
381913,
431790,
441883,
441884,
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
["Carga Arcana"] = {
145433,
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
["Draka y Drek'Thar están cerca."] = {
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
["Furia de Pirofrío - Limpieza"] = {
145505,
172696,
},
["Llevando el tótem de Drek'thar"] = {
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
["Roca antigua"] = {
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
["Infusión de mota de fuego"] = {
145582,
},
["Nudillos ardientes"] = {
145583,
},
["Muerte Goren flameante"] = {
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
["La profecía de Terrallende"] = {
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
["Barrido de lava"] = {
145642,
155961,
165152,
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
["Tótem Elemental de tierra de Draka"] = {
145678,
},
["10% salud"] = {
145683,
},
["Prophetic Nova"] = {
145686,
},
["Eructo de magma"] = {
145693,
145695,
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
["Glifo de ángeles"] = {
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
["Invocar limpiahuesos entrenado"] = {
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
["Golpe de vanguardia"] = {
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
["Barrera de tierra"] = {
145778,
158708,
171647,
},
["Tropiezo de cadena"] = {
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
["Estado de Falla del Vacío"] = {
145856,
},
["Cordana Cancionvil"] = {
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
361992,
},
["Invocar criatura del vacío"] = {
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
["Ira del Machacacráneos"] = {
145937,
166898,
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
1219684,
1219685,
1219690,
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
["Carga en salto de 5 m frente al objetivo"] = {
145970,
},
["Carga en salto de 5 m frente al objetivo/lejos del objetivo"] = {
145972,
309863,
321003,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 1 - 10p Spawn"] = {
145973,
},
["Door Channel"] = {
145979,
},
["Carga en salto de 5 m lejos del objetivo"] = {
145980,
321002,
},
["Fuerza de la piedra"] = {
145998,
},
["Deteriorar"] = {
145999,
173261,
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
["Bola de Fuego de Fatalidad"] = {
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
["Artesanía de forjador"] = {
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
["Las tierras de la buena caza de Hemet: Paquete Anim de Silla y Base de Hemet"] = {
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
259869,
322818,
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
["Las tierras de la buena caza de Hemet: Hemet dispara un Lanzagranadas"] = {
146151,
},
["Cristal de brote"] = {
146156,
146212,
},
["Vilmaldito"] = {
146161,
146164,
147629,
},
["Tempestad umbría"] = {
146163,
146167,
146170,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["Desatar la furia"] = {
146168,
},
["Desgarrado"] = {
146179,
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
["Conejillo venenoso"] = {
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
252884,
254624,
254625,
254626,
254780,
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
240412,
242856,
252891,
254641,
254642,
254645,
254775,
289093,
289094,
289095,
289145,
289146,
289147,
295729,
295823,
296159,
296313,
302790,
310973,
400668,
421761,
424326,
454408,
469461,
1270715,
},
["Crear guantes"] = {
146239,
146263,
146271,
146279,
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
["Polen venenoso"] = {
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
["Piedras de velo: piedra de velo destruida - Norte"] = {
146297,
},
["Take Him to the Earthcaller: Flint Oremantle's Flavor Effect"] = {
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
["Polen de parálisis"] = {
146335,
},
["Polen hipnotizador"] = {
146340,
},
["Mina reptadora sobrecalentada"] = {
146342,
},
["Maniobras defensivas"] = {
146344,
},
["Recoger grano"] = {
146349,
},
["Polen alucinógeno"] = {
146350,
146353,
},
["Arma del vacío"] = {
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
["Interrogatorio demoníaco"] = {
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
["Explosión del vacío"] = {
146408,
146715,
150543,
186127,
198271,
199727,
199742,
223147,
246170,
411237,
411238,
},
["Elekk aplastante"] = {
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
["Vial de Agua de la Luna"] = {
146419,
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
["Únete a la cola"] = {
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
["Ascensión oscura"] = {
146480,
280800,
313264,
314312,
391109,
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
236572,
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
282842,
284620,
286753,
304348,
306982,
307403,
307421,
309774,
310224,
318194,
318459,
318460,
318461,
318462,
318463,
319260,
328789,
340805,
340807,
365743,
387508,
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
245363,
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
153324,
},
["Ascendencia oscura"] = {
146543,
},
["Cadena de Thrall 01"] = {
146544,
},
["Cadena de Thrall 02"] = {
146545,
},
["Fase lunar: Oscura"] = {
146546,
},
["Fase lunar: Luminosa"] = {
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
["Hoja de brote"] = {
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
377006,
1228429,
},
["Cocinar"] = {
146571,
146576,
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
["Vaciosfera"] = {
146591,
154081,
},
["Guja del vacío"] = {
146593,
},
["Sombras sinuosas"] = {
146598,
403528,
403781,
403833,
403846,
407699,
},
["Espada del vacío"] = {
146601,
},
["Corte del vacío"] = {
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
["Dagas del vacío"] = {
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
["Pincho del vacío"] = {
146626,
146627,
147113,
},
["Invocar ánima del vacío"] = {
146630,
212870,
},
["Potenciar ánima del vacío"] = {
146632,
},
["Danza de las sombras"] = {
146636,
338865,
338871,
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
["Tótem de magma"] = {
146666,
1246820,
},
["Tótem del vacío"] = {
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
["Latigazo del vacío"] = {
146676,
147110,
160698,
201680,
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
["Colisión del vacío"] = {
146713,
146714,
153296,
153297,
},
["Tiro de hacha de Lokra"] = {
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
["Aura de Lobo del vacío"] = {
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
["Invocar terror de las sombras"] = {
146796,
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
["Permanent Feign Death -Wolf Carry- JP3"] = {
146811,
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
["Lobo maldito: de regreso de la muerte o del combate"] = {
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
186191,
210013,
465213,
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
["Cosmetic - Shrink 99% - Until Cancelled - Always Allow - DND"] = {
146870,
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
181018,
181045,
181046,
181048,
182569,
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
241342,
245625,
246182,
246183,
246951,
246959,
246960,
247934,
250086,
259468,
259469,
259470,
259472,
288500,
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
473382,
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
["Cresta Pirofrío - Cuartel siniescarcha - Ogro herido - JP3"] = {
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
["Forjando la trampa para el alma de Gul'dan"] = {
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
258228,
259315,
262846,
275070,
298283,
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
["Choque del vacío"] = {
147089,
165702,
},
["Magma Totem Passive"] = {
147091,
},
["Descarga de Arcilla viviente"] = {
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
},
["Centrifuge NYI"] = {
147098,
147099,
},
["Corte de tierra"] = {
147103,
174769,
184027,
},
["Rayo de piedra"] = {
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
339126,
},
["La oscuridad se acerca"] = {
147108,
425825,
449667,
451026,
451032,
453859,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["Romper botella"] = {
147111,
147114,
},
["Destrozar Escudo de piedra"] = {
147112,
},
["En retos"] = {
147117,
},
["Ansia de sangre primigenia"] = {
147118,
173526,
174561,
},
["Rostro"] = {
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
["Launch Quest Free the Frostwolves (JP3)"] = {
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
147151,
},
["Residuo purificado inferior"] = {
147155,
},
["Hambriento como el lobo"] = {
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
455102,
455133,
455155,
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
443625,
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
306987,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["Bocado"] = {
147400,
1229382,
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
["Gloria de Naaru"] = {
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
["Eye Need That: Ogzor's Soul Ribbons"] = {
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
["Stop the Flow: Summoning Circle Explosion"] = {
147460,
},
["Desecration of the Dead: Summon Fel Wolf Visual"] = {
147461,
},
["Stop the Flow: Summoning Circle Soul Ribbons Effect"] = {
147462,
},
["Aggro Radius Marker"] = {
147466,
},
["Piedras de velo: piedra de velo destruida - Sur"] = {
147474,
},
["Rocío de mañana eterna"] = {
147476,
147482,
},
["Rajadura matagigantes"] = {
147477,
},
["Destruyendo"] = {
147478,
167955,
167956,
176407,
180381,
180382,
181151,
189251,
190350,
192511,
194107,
194308,
195216,
195481,
198739,
198740,
198741,
209778,
209779,
217794,
217795,
219041,
219058,
219970,
220087,
221586,
228208,
229717,
229864,
229880,
230493,
231204,
231458,
232668,
232677,
232678,
232680,
232682,
232683,
233643,
233644,
233965,
234038,
234076,
234077,
234078,
234528,
235714,
235817,
236562,
236719,
237142,
237548,
239431,
240091,
240774,
246188,
246276,
247868,
247869,
247873,
248308,
248311,
248314,
248478,
248483,
250484,
250491,
251290,
252470,
252662,
253071,
253090,
258780,
259064,
260602,
263347,
264369,
266506,
268505,
272460,
272632,
272633,
274044,
274326,
274349,
275044,
277912,
278167,
278226,
282184,
282365,
282565,
282719,
284905,
287689,
294724,
295296,
297265,
298865,
298867,
300057,
301671,
306394,
307631,
308099,
308651,
309013,
311262,
312039,
312040,
312044,
313200,
313201,
313203,
314067,
315618,
316625,
319397,
320647,
321523,
322210,
322750,
323779,
325833,
326556,
326930,
326938,
328201,
330544,
330598,
330600,
330602,
332275,
332576,
332594,
333141,
333146,
333148,
334309,
334661,
335237,
335404,
335480,
336155,
341398,
341697,
341787,
344159,
345351,
346374,
347129,
350392,
353974,
354733,
360200,
360216,
364084,
364189,
366204,
367661,
369260,
375268,
375297,
375302,
375337,
376008,
376066,
376980,
377611,
398740,
398742,
400139,
401171,
407379,
407486,
408589,
412224,
412268,
412438,
412559,
414650,
417539,
417611,
418298,
419544,
426472,
428224,
428452,
433835,
434520,
438327,
438472,
442385,
443795,
444481,
444482,
452511,
453284,
458912,
459345,
461229,
463207,
1219026,
1221139,
1223358,
1223360,
1226819,
1226820,
1233177,
1233920,
1237359,
1242167,
1242170,
1244179,
1246720,
1247988,
1250939,
1252430,
1253092,
1254741,
1258815,
1261372,
1262699,
1265897,
1271947,
1272315,
1279786,
1285962,
1286543,
1286601,
1286618,
1289573,
1291665,
1292548,
1294650,
1295766,
1295791,
1296740,
1297019,
1302053,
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
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["Confalón de batalla Lobo Gélido"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["Volteo"] = {
147518,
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
["Invocar al vindicador Erryl"] = {
147548,
},
["Atadura de la tierra"] = {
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
["Correr apesta"] = {
147614,
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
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
["¡Garr!"] = {
147628,
},
["Trofeo del Asesino de gigantes"] = {
147630,
147750,
147751,
147753,
},
["Escafandra maldita"] = {
147636,
},
["Brebaje de Ira del ogro"] = {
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
["Cristal de arconita activado"] = {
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
["All is Revealed: Play Scene"] = {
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
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Left Hand)"] = {
147693,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Right Hand)"] = {
147695,
},
["Activador de área - Teletransportación"] = {
147700,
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
["Aplastamientos"] = {
147727,
},
["Cabeza cercenada de escama carmesí"] = {
147728,
},
["Test Beam 2"] = {
147729,
},
["Ball"] = {
147730,
},
["Estigma de Escarcha"] = {
147732,
},
["Explosión de Energía maliciosa"] = {
147733,
},
["All is Revealed: Client-Side Scene Complete 01"] = {
147734,
},
["Piedra de la memoria"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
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
["Glifo de Espìritus de raptores"] = {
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
321865,
324649,
325341,
327895,
327912,
334267,
335664,
337259,
337529,
339419,
341317,
341330,
341392,
343768,
344627,
344632,
346385,
346386,
346395,
349172,
349180,
349190,
349332,
351059,
351391,
351760,
353449,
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
383893,
383894,
384448,
390961,
392577,
398709,
400982,
401363,
401475,
472247,
1221144,
1223730,
1224803,
1224806,
1224807,
1230146,
1230147,
1230150,
1230154,
1233198,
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
1250409,
1250416,
1281880,
1281881,
1281882,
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
219538,
1258597,
1273074,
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
307819,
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
["Sosteniendo una rata."] = {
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
["Cangrejo Pinzaespina"] = {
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
["Desnutrido"] = {
148072,
},
["Himnos inspirados"] = {
148074,
},
["Tumba maldita"] = {
148078,
},
["Espìritu de raptor"] = {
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
["Con el hachazo"] = {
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
158141,
158146,
175438,
222452,
357920,
},
["Skybox"] = {
148137,
310302,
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
},
["Extracción de lava"] = {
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
["Deflagración de lava"] = {
148205,
152832,
406161,
407636,
408855,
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
165915,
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
259049,
261779,
280146,
280213,
286786,
296745,
1259129,
},
["Consumir comida asquerosa de ogros"] = {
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
["Azotando"] = {
148313,
148315,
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
["Lokra's Chains Base"] = {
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
["Castigar esclavo"] = {
148349,
},
["Fuego de draco"] = {
148351,
148352,
148560,
},
["Sangriento"] = {
148354,
150103,
167741,
167746,
},
["Mancha de sangre"] = {
148356,
1244532,
},
["Orco que lleva una piedra"] = {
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
["Lanzar Defensa de Karabor"] = {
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
["Invocar aulladores del vacío"] = {
148442,
154001,
},
["Arma de arcilla viviente"] = {
148443,
148444,
},
["Acarrear roca"] = {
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
["Abrazo de obsidiana"] = {
148461,
},
["Alma enfurecida"] = {
148463,
},
["Invocar elemental de escoria"] = {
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
198928,
198929,
422142,
1254024,
1254054,
1254865,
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
["Invocar lobo del vacío"] = {
148602,
159125,
159138,
178707,
},
["Aura de martillo"] = {
148603,
},
["Salimos a buscar venganza"] = {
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
["Entrega el informe de Thurg"] = {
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
["\"Let the Hunt Begin\" - Pre-quest Flavor Spawns"] = {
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
["Lanzar martillos lejos"] = {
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
["Foso de fuego"] = {
148718,
},
["Obteniendo su atención: Cadena del celador de Cordana Cancionvil"] = {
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
["All is Revealed: Client-Side Scene Complete 02"] = {
148735,
},
["Have a Heart: Chain to Fernus - Left Hand"] = {
148737,
},
["Have a Heart: Chain to Fernus - Right Hand"] = {
148738,
},
["Crear collarín"] = {
148740,
},
["Ventaja numérica"] = {
148741,
148750,
148795,
1241705,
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
["Ayudando a Kuruna"] = {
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
["Cadenas profanas"] = {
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
["Item Dispaly Bug"] = {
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
["The Fel Crystals: Magical Barrier Visual"] = {
148851,
},
["Evento Ner'zhul 1"] = {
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
1315433,
},
["Tormenta punzante"] = {
148888,
148889,
148890,
148891,
},
["Utilizar"] = {
148892,
},
["Chispas"] = {
148893,
219574,
223131,
284432,
322812,
384738,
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
["Descarga de roca"] = {
148900,
148902,
148929,
149061,
},
["Montar descarga de roca"] = {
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
["The Fel Crystals: Southern Fel Crystal"] = {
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
["The Fel Crystals: Central Fel Crystal"] = {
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
["Inmunidad al peligro"] = {
148975,
},
["Coraje"] = {
148980,
148982,
148983,
154493,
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
["Trampa de Raíces enredadoras"] = {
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
["Safe Passage: Summon Cordana Felsong in the Frostwind Dunes"] = {
149005,
},
["Beber brebaje relámpago"] = {
149006,
},
["Liberar criatura"] = {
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
["Beber cerveza ámbar"] = {
149012,
},
["Danger Detector Jump"] = {
149013,
},
["Medium Leap (Front)"] = {
149015,
},
["Carrerilla peligrosa"] = {
149018,
149496,
},
["Invocar alimaña camarada"] = {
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
["The Fel Crystals: Northern Fel Crystal"] = {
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
["Invocando el Corazón de Fernus"] = {
149036,
149073,
},
["Té de burbujas"] = {
149037,
},
["The Fel Crystals: Magical Barrier Explodes"] = {
149046,
},
["Launch Quest Collect Moonstones (JP3)"] = {
149048,
},
["General - Camera Shake: Large Explosion - Only Seen By Caster"] = {
149052,
},
["Marker 1"] = {
149057,
},
["Falla de Descarga de roca"] = {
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
["Atrapar una sombra: campo repulsor de Gul'dan"] = {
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
342106,
342107,
342113,
342116,
350689,
352672,
356277,
357689,
370560,
371888,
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
1286973,
1288807,
1291907,
1294529,
1303236,
},
["Habla con Ligra"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Invocar dragón catapulta"] = {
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
["Atrapar una sombra: de arrastre de pie del repulsor de Gul'dan"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["Explosión de tiempo"] = {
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
},
["To Catch a Shadow: Quest Complete - Play Scene"] = {
149124,
},
["To Catch a Shadow: Razuun Growth Effect"] = {
149126,
},
["Stopping Kil'jaeden: Bone Missile"] = {
149128,
},
["Cosmetic - Demonic Circle"] = {
149133,
},
["Guardián Yrel"] = {
149134,
163757,
177725,
},
["To Catch a Shadow: Razuun Growth Controller"] = {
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
["¡No te olvides de nada!"] = {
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
["Deflagraciones e incineración"] = {
149171,
},
["Recogiendo calavera"] = {
149173,
},
["Azote incapacitante"] = {
149174,
},
["Invocar hechizo"] = {
149177,
},
["Conmocionar"] = {
149179,
},
["Gran bota metálica"] = {
149181,
},
["Ignorado por sanaciones inteligentes"] = {
149182,
},
["Machacador de cabezas"] = {
149183,
},
["Cascabel de calavera"] = {
149184,
},
["Contusión"] = {
149185,
325182,
},
["Golpe rompehuesos"] = {
149186,
197974,
200261,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["Extraer"] = {
149194,
170978,
186693,
186694,
},
["Escudo recio"] = {
149197,
149198,
149201,
149225,
},
["Catapultar Fingir muerte"] = {
149200,
},
["Trigger to Explosion Bunnies"] = {
149205,
},
["Start Multiplayer Quest"] = {
149208,
},
["[UNUSED]Talk with Cordana"] = {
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
["Deflagración: Cañón"] = {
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
["Carga oscura"] = {
149236,
149237,
149238,
149239,
149240,
160476,
160481,
160498,
},
["Invocar lobo de Ga'nar"] = {
149244,
},
["Polimorfia: ardilla"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Enredaderas de vainitas"] = {
149253,
},
["Track Humanoids"] = {
149256,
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
["Tomar hacha"] = {
149288,
391105,
},
["Invocar Teniente Lobo Gélido"] = {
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
["Activar barriles cercanos"] = {
149331,
},
["Chal de corazón de llamas"] = {
149333,
},
["Corazón de llamas"] = {
149335,
149339,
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
150039,
150042,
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
1259469,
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
["Visión de Naaru"] = {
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
["¡Arde!"] = {
149378,
223299,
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
["Flor de Foreling"] = {
149399,
149400,
149405,
151035,
},
["Polen de vainita"] = {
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
["Nube de escarcha"] = {
149453,
149454,
},
["Cielos oscuros"] = {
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
195265,
},
["Invocar insolente"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["Criatura comiendo"] = {
149471,
211459,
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
["Gran coscorrón"] = {
149499,
149500,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Send Event: Thrall Speak"] = {
149510,
},
["Pólvora de Roca Negra"] = {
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
["La gruta del gronn"] = {
149540,
},
["Launch General Problems Quests"] = {
149542,
},
["Heal"] = {
149548,
235092,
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
["Shield"] = {
149552,
},
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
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
["A la fortaleza"] = {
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
["End Timer"] = {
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
["Agarrar Lobo Gélido"] = {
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
["Gruñido aterrorizante"] = {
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
426628,
426632,
},
["Liberar Aklana"] = {
149644,
},
["Golpe de roca rodante"] = {
149645,
149649,
150876,
},
["Dodg'em Area Trigger"] = {
149646,
},
["Invocación de forzudo"] = {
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
["Trial Failed"] = {
149660,
},
["Golpetazo"] = {
149663,
149673,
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
["En carrera"] = {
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
["1 carga"] = {
149675,
},
["Urgencia de Naaru"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["Poderío de Naaru"] = {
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
153591,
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
["Benevolencia de Naaru"] = {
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
["Frostwolf Movement Ping"] = {
149712,
149715,
},
["Kill Credit: The King and the Council"] = {
149718,
151345,
},
["Machaque de Roca Negra"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["Ola de choque de Roca Negra"] = {
149726,
149728,
149730,
149731,
},
["Communing with the Spirits - Complete"] = {
149733,
},
["Sentarse y comer"] = {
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
["Invocar pelaje espectral"] = {
149740,
150162,
151535,
},
["Montar pelaje espectral"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["Colocar cartera explosiva"] = {
149743,
151591,
},
["Azote de Roca Negra"] = {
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
245672,
},
["Invocar a Shelly Hamby 001"] = {
149756,
},
["Brillo de carámbano"] = {
149757,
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
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Barra del vacío"] = {
149780,
},
["Llenar el vacío"] = {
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
["Murquijote"] = {
149792,
},
["Hongo extraño"] = {
149793,
150094,
150119,
150654,
150656,
150657,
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
["Teletransportando a Karabor"] = {
149800,
},
["Hipogrifo esmeralda"] = {
149801,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["Escombros de Roca Negra"] = {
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
["Cancelar Barra del vacío"] = {
149807,
},
["Goblin del tesoro"] = {
149810,
},
["Muerte de Lavalisco"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Reviviendo"] = {
149819,
203168,
229086,
250084,
280574,
302508,
307183,
307214,
310682,
376369,
376869,
386269,
1250009,
1250193,
},
["Canalización de la Tierra"] = {
149820,
},
["Jog"] = {
149821,
},
["Invocar a Drek'thar"] = {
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
["Ambush Trigger"] = {
149840,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Sin aire"] = {
149854,
166227,
},
["Alas de agua"] = {
149855,
},
["Mordedura voraz"] = {
149856,
199185,
211877,
271782,
368514,
},
["Water Wings (Under Water)"] = {
149857,
},
["Explosivos de Roca Negra"] = {
149858,
},
["Impacto paralizador"] = {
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
["Espada de Kroga"] = {
149882,
},
["Tempestad hedionda"] = {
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
["Fauce de la muerte"] = {
149893,
149894,
151182,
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
["Send Event Spooky path sit down (Jp3)"] = {
149912,
},
["Filete de carne"] = {
149913,
},
["Canción destructora"] = {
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
["Peste turbia"] = {
149933,
149934,
151923,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Daño absorbido - Potenciación de velocidad"] = {
149940,
},
["Machaque severo"] = {
149941,
},
["Corazón de piedra"] = {
149942,
199227,
199230,
199233,
225947,
},
["Golpe de Verdugo"] = {
149943,
152550,
152592,
},
["Aliento de locura"] = {
149944,
},
["Arma de veneno"] = {
149947,
},
["Veneno de cueva"] = {
149949,
},
["Oscuridad devoradora"] = {
149955,
},
["Destrozar tierra NE"] = {
149959,
},
["Martillo del árbitro"] = {
149962,
154218,
},
["Invocar superviviente draenei"] = {
149966,
},
["Destrozar tierra NW"] = {
149968,
},
["Destrozar tierra SE"] = {
149969,
},
["Destrozar tierra SW"] = {
149970,
},
["Dummy 5.0 Talent B"] = {
149971,
},
["Dummy 5.0 Talent C"] = {
149972,
},
["Potenciador - Activador de área - Arco de inicio - DMF Multijugador"] = {
149973,
},
["Marcador - Iniciar carrera - DMF Multijugador"] = {
149974,
},
["Provocar esqueletos"] = {
149981,
1297413,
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
["Kill Credit: A Second Hand"] = {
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
153317,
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
["Invocación de Agua restauradora"] = {
150024,
},
["Ráfaga de agua"] = {
150025,
150027,
156663,
156674,
156680,
156682,
158068,
158072,
158073,
158074,
421383,
},
["Toga registradora"] = {
150026,
},
["Transportado en el tiempo"] = {
150028,
456666,
459064,
459069,
459073,
},
["Liberar al lobo cautivo"] = {
150029,
},
["Revisando bolsillos"] = {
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
["Fuera Tapabarros"] = {
150033,
},
["Cenizas asfixiantes"] = {
150034,
},
["Absorción sanadora"] = {
150035,
},
["Impacto de magma"] = {
150038,
150045,
152170,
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
["Rabieta volcánica"] = {
150048,
150049,
150055,
},
["Volcanic Tantrum NE"] = {
150050,
},
["Volcanic Tantrum NW"] = {
150051,
},
["Volcanic Tantrum SE"] = {
150052,
},
["Volcanic Tantrum SW"] = {
150053,
},
["Invocar guardián de tierra"] = {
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
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["Lanzar Llama"] = {
150078,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Mordedura infecciosa"] = {
150082,
1282892,
1300263,
},
["Favor de Veterano"] = {
150083,
},
["Empleando la furia"] = {
150086,
},
["Beam Bunny, Mineral Node"] = {
150087,
},
["Make Powerup Near Mineral Nodes, High Jump"] = {
150088,
},
["Fingir muerte permanente (Anim ahogado + Aturdir) (Sin movimiento)"] = {
150090,
},
["Fingir muerte permanente (Anim dormido + Aturdir) (Sin movimiento)"] = {
150092,
257852,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Safe Fall"] = {
150098,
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
["Póstula explosiva"] = {
150118,
},
["Jabaguerrero"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Recrear hacha"] = {
150135,
},
["Telaraña de corretela"] = {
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
["Forjar vinculación"] = {
150157,
},
["Invocar Gor'thogg"] = {
150158,
},
["Golpe de azote de escudo"] = {
150159,
},
["Invocar jinete Lobo Gélido"] = {
150163,
150164,
150165,
},
["Goren emerge"] = {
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
["Invocar furia de nieve"] = {
150170,
153577,
},
["Montar furia de nieve"] = {
150173,
},
["Montar lobos"] = {
150175,
},
["Montar Colmillo de Hielo"] = {
150177,
},
["Drek'Thar, ¡Sáname!"] = {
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
["Desquiciado"] = {
150187,
160522,
221364,
1287717,
1292702,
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
156872,
156898,
157407,
157434,
157531,
255520,
255964,
266503,
269923,
272579,
272922,
273311,
275474,
280558,
280603,
281453,
285941,
293061,
296353,
298547,
299798,
300040,
318283,
319907,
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
352333,
352910,
353042,
354110,
355163,
355800,
373841,
373844,
382300,
},
["Tótem de Fuego cristalizado"] = {
150194,
150214,
150221,
153525,
153526,
},
["Golpe explosivo"] = {
150200,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["Maldición purificadora"] = {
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
["Camera Shake - Huge"] = {
150209,
},
["Infinito poderoso"] = {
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
},
["Fuerza antinatural"] = {
150220,
},
["Summon Borisari 001"] = {
150224,
},
["Ocultar arma"] = {
150225,
},
["Hijo de la furia"] = {
150226,
150305,
},
["Peste bubónica"] = {
150229,
150230,
},
["Descarga de Fuego cristalizado"] = {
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
},
["Cosmetic Shadowform"] = {
150248,
},
["Desaparecer vómito"] = {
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
["Agarre de Señor del Trueno"] = {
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
["Colocando Cristal resonador"] = {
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
["Apoyo de fuego: Cielos oscuros"] = {
150273,
160743,
160929,
},
["Wind Turbine"] = {
150275,
},
["Disparo llameante"] = {
150278,
150279,
151630,
176796,
472750,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Tractor Beam Pull"] = {
150285,
},
["Tromba de Naturaleza"] = {
150286,
},
["Tractor Beam Root"] = {
150287,
},
["Línea de enredadera"] = {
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
["Sello de Karabor"] = {
150317,
},
["Crear Sello de Karabor"] = {
150318,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["Tótem de Fragmento solar"] = {
150326,
150329,
153528,
153530,
},
["Carrerilla obstaculizadora"] = {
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
["Invocar a Firelish"] = {
150346,
},
["Velocidad terrestre total"] = {
150347,
153705,
},
["Aparecer señor de la guerra"] = {
150348,
},
["Erryl Run Back A"] = {
150349,
},
["Erryl Run Back B"] = {
150350,
},
["Haz de Fragmento solar"] = {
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
["¡Qué rápido!"] = {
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
["Disparo poderoso"] = {
150378,
150379,
150381,
264574,
273907,
},
["Mancha hedionda"] = {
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
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["Contaminado"] = {
150397,
179711,
189030,
189031,
189032,
291579,
296544,
311260,
312497,
312499,
312500,
412074,
412075,
},
["Cosmetic Summon Splinterbone Skeleton"] = {
150398,
150412,
150413,
150802,
150803,
150804,
150805,
156375,
},
["Charco de magma"] = {
150399,
150400,
150401,
155057,
164173,
164177,
164189,
215679,
283957,
306824,
374545,
374554,
391476,
403383,
403384,
411701,
411707,
427898,
427900,
449536,
462984,
462985,
},
["Blackrock Flamethrower Periodic"] = {
150402,
},
["Lado del lanzallamas"] = {
150403,
},
["Resolución exasperante"] = {
150404,
},
["Huida a la libertad"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Choque de Pirofrío"] = {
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
["Rayo ilusorio"] = {
150421,
160375,
},
["Rechaza 15 Spineling (a sí mismo)"] = {
150422,
},
["Tiempo límite: 99"] = {
150423,
},
["Suministros en llamas"] = {
150426,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["Blink"] = {
150429,
240081,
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
["Giro de navaja"] = {
150438,
150442,
},
["Salva caótica"] = {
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
["Fijación de lanzallamas"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Daño a sí mismo 100%"] = {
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
["Vómito cadavérico"] = {
150451,
150453,
},
["Plantar explosivo"] = {
150459,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["Liberar helicóptero"] = {
150467,
},
["Powerup Hover"] = {
150468,
},
["Inundación de lava"] = {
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
["Salto de reptador"] = {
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
252569,
1312091,
},
["Aguas revueltas"] = {
150507,
150509,
152500,
302157,
},
["[DND] Maxima Jets"] = {
150512,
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
["Caída del Cohete vil"] = {
150515,
150523,
},
["Despegue del Cohete vil"] = {
150516,
},
["Invocar helicóptero explosivo"] = {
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
["[DND] Maxima Armor"] = {
150535,
},
["Tailthrasher Basin: Summoned Rangari D'kaan's Guardian Aura"] = {
150538,
},
["Investigando cadáveres de ogro"] = {
150539,
},
["Remoldear"] = {
150540,
428269,
},
["Invocar montura favorita aleatoria"] = {
150544,
},
["Random Powerup"] = {
150545,
},
["Piedra amarrada"] = {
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
["Invocar abisario acechador"] = {
150553,
},
["Pulso reconstituyente"] = {
150554,
152745,
},
["Power Lobber Missile - Dash"] = {
150555,
},
["Taylor Text Trigger"] = {
150557,
},
["Explosión máxima"] = {
150558,
},
["Cuerda de Lobo Gélido"] = {
150560,
},
["Frostwolf Rope Aura"] = {
150561,
},
["Trampa - Saltar hacia atrás"] = {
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
["Aprender"] = {
150605,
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
["Fuego de arco"] = {
150607,
150609,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["Mirada al vacío"] = {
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
["Flora pegada"] = {
150640,
},
["Telaraña de enredadera"] = {
150641,
150711,
150712,
},
["Reputación de Teron'gor con la Alianza"] = {
150647,
},
["Rasgadura femoral"] = {
150648,
},
["Reputación de Teron'gor con la Horda"] = {
150649,
},
["Crear cámara selfie Mk I"] = {
150653,
},
["Ráfaga de enredadera"] = {
150655,
150658,
151849,
},
["Llamando al dios oscuro"] = {
150662,
},
["Suelo redimido"] = {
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
["Seleccionar asiento gargantuesco"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["Revisando entre los dedos"] = {
150675,
},
["Núcleo de magma"] = {
150678,
155723,
159609,
205007,
378172,
378281,
378282,
378301,
378311,
},
["Cronoviaje"] = {
150683,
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
["Luck"] = {
150689,
},
["Invocar alucinación"] = {
150692,
},
["Lava transportada en el tiempo"] = {
150698,
150699,
},
["Rodar piedra"] = {
150701,
150758,
150760,
},
["Cometa de escarcha"] = {
150703,
150704,
},
["Arco de sombra"] = {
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
["Canalizar llamas"] = {
150732,
164615,
164616,
},
["Llamas desatadas"] = {
150734,
151575,
},
["Cristal de descarga venenosa"] = {
150735,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["Cristal de tempestad de marea"] = {
150744,
},
["Blue Coloration"] = {
150747,
},
["Enredaderas de Kraul"] = {
150748,
151510,
151783,
154047,
},
["Fragmento de vacío"] = {
150749,
150750,
151059,
151075,
151077,
151136,
250187,
},
["Azote salvaje"] = {
150753,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["Invocar escoria inestable"] = {
150755,
},
["Escoria esclava"] = {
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
["Escudo de luz"] = {
150762,
192018,
192022,
192035,
228162,
228270,
228272,
249711,
441127,
441132,
},
["Drenaje ritual"] = {
150765,
154183,
},
["Bofetada al suelo"] = {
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
["Elementos tejidos"] = {
150774,
},
["Levanta a los mineros"] = {
150775,
150779,
150780,
150801,
},
["Portal del vacío"] = {
150781,
170485,
171920,
},
["Void Portal 2"] = {
150782,
},
["Adam's - Test Channel"] = {
150788,
},
["Espíritu de furia de fuego"] = {
150789,
150806,
},
["Trampa de cuerda"] = {
150792,
150809,
151818,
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
["Shrink Cast"] = {
150814,
},
["Powerup Visual - Shrink"] = {
150815,
},
["La sublevación de los mineros"] = {
150816,
},
["Invocar can de guerra"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["Prisión de vacío"] = {
150820,
150829,
150888,
161835,
162093,
181098,
},
["Despawn"] = {
150822,
183702,
272919,
284807,
286159,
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
["Regeneración de la mitad del poder"] = {
150845,
},
["Fijar arma de runas"] = {
150846,
},
["Golpe sombrío"] = {
150848,
},
["Salva de flechas venenosas"] = {
150849,
},
["Subir escala de cuerda"] = {
150851,
234602,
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
["Madriguero"] = {
150861,
},
["Dodg'em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Cavando"] = {
150864,
163682,
246726,
246857,
254080,
259523,
259724,
266072,
296434,
363325,
369997,
369998,
370464,
374632,
376778,
390753,
433043,
434489,
455805,
1216541,
1240554,
1244389,
1247037,
1261280,
1273297,
},
["Coiled Rope Usable"] = {
150866,
},
["Comer hongo"] = {
150867,
},
["Summon Scene"] = {
150870,
160226,
},
["Espacio aéreo"] = {
150871,
150872,
},
["Mantener"] = {
150877,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Lanzar rocas"] = {
150885,
336945,
336946,
336947,
383057,
456778,
},
["Trigger Devour Ogre"] = {
150890,
},
["Devorar ogro"] = {
150891,
},
["Efecto devorado"] = {
150892,
151330,
},
["Recoger sirviente siniescarcha"] = {
150895,
},
["Mesa de mapa de la Alianza"] = {
150900,
},
["Cola para islas (dificultad normal)"] = {
150901,
268366,
},
["Mata a los sectarios"] = {
150902,
},
["Garrosh"] = {
150903,
},
["Haz de vacío"] = {
150905,
153259,
156920,
169905,
},
["Marker Passed Counter"] = {
150906,
},
["Hacer pedazos"] = {
150911,
150920,
150923,
1239414,
},
["Sacrificio oscuro"] = {
150913,
195069,
},
["Pulverizador de rabia de jabalí"] = {
150916,
150953,
},
["Lanzamiento de roca"] = {
150918,
163077,
186148,
191509,
191530,
226232,
252130,
257656,
257657,
257658,
269124,
269652,
275778,
275829,
341463,
358228,
358229,
358230,
388182,
388183,
388843,
420497,
420499,
420648,
426613,
428893,
440452,
450338,
450452,
470050,
470054,
1270550,
1270551,
1270552,
1270848,
1292233,
1305947,
1305948,
1305949,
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
["Vacío tocado"] = {
150930,
159078,
166166,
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
["Digiriendo"] = {
150989,
312814,
},
["Grito de batalla jabaespín"] = {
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
},
["Grieta del Vacío"] = {
151004,
151005,
151013,
244621,
244667,
245086,
245592,
251478,
254620,
305142,
310832,
317588,
430696,
430828,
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
},
["área de alimentación"] = {
151007,
},
["Giro cortante"] = {
151008,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Golpe de escudo"] = {
151010,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["Azote masivo"] = {
151012,
151014,
151015,
168083,
183791,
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
["Gronn de hierro"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Bolso de botón"] = {
151037,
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
["Mod Scale 70-130%"] = {
151051,
},
["Random Loot - Base Visual"] = {
151055,
},
["Fuerza ritual"] = {
151056,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Ráfaga de lava (mano izquierda)"] = {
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
["Fusión de vacío"] = {
151081,
},
["Collar de Amor prohibido"] = {
151084,
},
["Talismanes de vinculación"] = {
151085,
},
["Pulso del vacío"] = {
151086,
151254,
152964,
},
["Invocar charco vil"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["Invocar Aberración cristalina"] = {
151090,
},
["Invocar Fragmento cristalino"] = {
151091,
},
["Fragmento cristalino"] = {
151093,
},
["Agarre aplastador"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
},
["Aura de Guarda del miedo"] = {
151099,
},
["Sube por la cadena"] = {
151102,
},
["Espantado"] = {
151104,
169790,
},
["Aberración cristalina"] = {
151105,
},
["Montar elekk"] = {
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
["Fragmento de tierra"] = {
151125,
151135,
151139,
377619,
390982,
397334,
412373,
412377,
412379,
},
["Rompe la barricada"] = {
151126,
151147,
151148,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["Aplastamiento de elevador"] = {
151130,
},
["Canal de llamas"] = {
151131,
1293448,
1296446,
},
["Listo para el combate"] = {
151132,
272184,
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
["Disparo rompeparedes"] = {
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
["La oscuridad llama"] = {
151157,
151159,
151161,
151172,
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
["Invocar imagen del Maestro mayor Vorpil"] = {
151168,
151296,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["Despojar"] = {
151171,
171161,
175673,
181399,
203719,
362269,
362657,
363759,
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
["Llamas aterrorizantes"] = {
151173,
151578,
},
["Vomitar Piedra de entraña"] = {
151180,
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
["Área de alimentación"] = {
151190,
},
["Colocar Tótem ciclónico"] = {
151192,
},
["Estampida de ogros"] = {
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
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["Jugos gástricos"] = {
151215,
321208,
322156,
1302319,
},
["Enlace roto"] = {
151218,
},
["Perforar alma"] = {
151220,
184021,
338609,
348024,
350475,
},
["Espíritu jabaespín"] = {
151223,
151225,
151233,
},
["Camera Shake"] = {
151230,
151232,
151239,
151240,
252041,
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
["Invocar a Tiraesfuma"] = {
151238,
},
["Muerte de Gorr'thogh"] = {
151243,
},
["Gotas de vacío"] = {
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
["Acarreando bracero siniescarcha"] = {
151262,
},
["Bilis tóxica"] = {
151267,
151268,
151269,
272167,
466808,
},
["Recoger máscara"] = {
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
["Estallar suministros"] = {
151287,
},
["Amputación"] = {
151290,
153386,
},
["Invocar a Lorgosh (Ahora Durotan)"] = {
151291,
151292,
},
["Recoger cartera explosiva"] = {
151295,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Quitar gancho"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["Baba fundida"] = {
151300,
151301,
377512,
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
["Carteras explosivas: controlador de cartera de Thaelin"] = {
151302,
},
["Rasgando el vacío"] = {
151303,
151304,
151305,
151306,
},
["Mensaje truculento"] = {
151308,
},
["Valor de Lobo Gélido"] = {
151310,
},
["Hacha espiritual"] = {
151312,
151323,
},
["Fauce terrible"] = {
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
["Debilitar magia"] = {
151329,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["Despellejamiembros ha enloquecido... más"] = {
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
["Comprobando el pulso"] = {
151343,
196421,
244630,
287942,
},
["Powerup Visual - Fork"] = {
151348,
},
["Powerup Visual - Fork - Beams"] = {
151351,
},
["Void Fragment"] = {
151352,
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
["Vórtice: Lord Magmathar en la muerte"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["Camuflaje de Tótem"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["Saltar a Mejora (consigue el objetivo) - Trinche, largo, el más ancho"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["Salto de cara"] = {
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
["Thaelin Yunqueoscuro"] = {
151430,
},
["Kill Credit - Campamento 001"] = {
151433,
},
["Llamas de abanico"] = {
151451,
151452,
151455,
151457,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["Telaraña ardiente"] = {
151461,
},
["Telaraña trepadora"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Rompiendo"] = {
151482,
173533,
187068,
210028,
210989,
284290,
311972,
312001,
312003,
317649,
366402,
417201,
1266675,
1266676,
},
["Murciélago quieto"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["Invocar saltador redmortal corrupto"] = {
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
["Invocar discípulo cazatormentas"] = {
151515,
},
["Huevo vacío"] = {
151516,
456505,
},
["Invocar saltador redmortal"] = {
151518,
},
["Parche de fuego salvaje"] = {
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
["Repulsión de barrera"] = {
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
["Tempestad de marea"] = {
151560,
151562,
151564,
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
1310680,
1310683,
1315829,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["Destruir barrera"] = {
151572,
398186,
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
["Campo de supresión"] = {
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
["Invocar refugiado de Telmor"] = {
151585,
},
["Conversation Trigger to Maladaar"] = {
151586,
151587,
},
["What the Draenei Found: Effects"] = {
151589,
},
["Convertir criatura en monstruo/hostil"] = {
151590,
},
["Before We Can Leave: Explosive Timer"] = {
151592,
},
["Endeble"] = {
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
["Ningún daño de PNJ por debajo de 45-90%"] = {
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
351625,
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
["Invocar despojador cazatormentas"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["Apoyo de fuego: el cielo más oscuro"] = {
151659,
},
["El cielo más oscuro"] = {
151661,
151694,
},
["Extremidades torcidas"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["3 carteras"] = {
151674,
},
["2 carteras"] = {
151677,
},
["1 cartera"] = {
151678,
},
["Armadura abollada"] = {
151685,
},
["Invocar Lobo Gélido"] = {
151688,
153703,
153830,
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
["Fuego de máquinas de guerra"] = {
151721,
},
["Activador de área de conversación"] = {
151723,
174817,
},
["Invocar Tenientes Lobo Gélido"] = {
151728,
},
["Fuego de atraque"] = {
151730,
},
["Deflagración de gas"] = {
151735,
},
["Jagahari se une al grupo"] = {
151736,
},
["Recolectando gas"] = {
151738,
},
["Invocar enfoque de hechizo"] = {
151739,
},
["Rango de cadena"] = {
151740,
},
["Invocar transporte Lobo Gélido"] = {
151741,
151743,
154276,
154277,
162072,
},
["Cadenas aglutinantes"] = {
151749,
},
["Aparejos"] = {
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
["Lanzamiento de roca de ogro"] = {
151768,
151770,
},
["Roca Negra cargada"] = {
151769,
},
["Invocar Roca Negra cargada"] = {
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
["Sala de purificación"] = {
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
["Bendición de Aku'mai"] = {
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
["Cadena atrayente"] = {
151806,
},
["Incinerando cadáver"] = {
151807,
},
["Machaque de salto"] = {
151809,
151811,
175450,
175451,
183700,
},
["Bomba congelada"] = {
151810,
152190,
152267,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["Lluvia lacerante"] = {
151813,
151814,
151815,
152884,
424969,
424972,
425001,
},
["Salto de arrastre"] = {
151817,
},
["Saltar luego a Caída con retraso"] = {
151819,
},
["Remove Aura"] = {
151821,
154357,
156202,
},
["Invocar espíritus draenei"] = {
151823,
151825,
},
["Martillo de llamas"] = {
151827,
151830,
151846,
151873,
151882,
},
["Almas ligadas"] = {
151831,
284291,
},
["Martillo de llama"] = {
151832,
151833,
151834,
151850,
},
["Explosión de Kraul"] = {
151838,
},
["Boss Emote: Total Time"] = {
151841,
},
["Portal del Vacío"] = {
151842,
159571,
159781,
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
1293389,
1293390,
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
["Golpe de empuje"] = {
151856,
},
["Catapultas y uñagrieta"] = {
151857,
},
["Enlace ardiente"] = {
151859,
151867,
154961,
162308,
},
["Hilo de pescar"] = {
151865,
166855,
175303,
},
["Línea de fuego: soy nuevo"] = {
151866,
},
["Visual geomante"] = {
151868,
},
["Stalker"] = {
151869,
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
["Clone"] = {
151884,
381916,
},
["Morph Powerup: Generic"] = {
151885,
},
["Teletransporte a: Minas de escoria machacasangre"] = {
151895,
169762,
},
["Mostrar dominancia"] = {
151896,
},
["Expulsar esbirros"] = {
151901,
},
["Ver bocadillos de chat de los marginados"] = {
151902,
},
["Pozo de ascuas llameantes"] = {
151907,
},
["Rizo de llamas"] = {
151911,
151922,
151981,
151982,
151983,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Detonate"] = {
151913,
},
["Detonate Visual"] = {
151919,
},
["Montar Lobo Gélido"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["Escoria en llamas"] = {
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
202266,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["Comida preparada"] = {
151931,
},
["Enfoque en el jugador"] = {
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
["Acarreando carne"] = {
151936,
1253620,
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
["Arrastre de ogro"] = {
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
["Subiendo a once"] = {
151973,
151974,
151975,
151976,
},
["Espinas de escoria"] = {
151992,
},
["Veneno chancro"] = {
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
["Efecto de fango"] = {
152017,
},
["Suministros machacasangre"] = {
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
["La purga de Velo Shadar: Completada"] = {
152055,
},
["Acarrear orcos"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["Orbes de las Sombras (Hechizo de aparición)"] = {
152064,
170643,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["Bolo chocante"] = {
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
["Mirada congelante"] = {
152094,
152095,
152096,
},
["Invocar cachorro Razahelada"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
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
["Bombardeo de fuego"] = {
152113,
},
["Claridad de voluntad"] = {
152118,
},
["Marcador de brillo"] = {
152125,
},
["Chillido"] = {
152132,
185702,
370225,
397216,
397726,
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
["Carga venenosa"] = {
152152,
256522,
298543,
298544,
298545,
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
["Ritual de las sombras"] = {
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
["Usar cristales"] = {
152172,
153162,
},
["Puñetazo de dragón giratorio"] = {
152175,
158221,
196742,
451767,
},
["Patada de fogón"] = {
152177,
},
["Fuego candente"] = {
152178,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Muerte emergente y En llamas"] = {
152186,
167968,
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
["Rooter se une al grupo"] = {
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
["Desechos de múrloc"] = {
152214,
152215,
152303,
},
["Floritura ígnea"] = {
152216,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["Euforia"] = {
152222,
331937,
338838,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["Pústula explosiva"] = {
152229,
},
["Cosecha de cristales"] = {
152230,
152345,
152346,
},
["Hidratación sanadora"] = {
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
273890,
273933,
336135,
336136,
336145,
336146,
},
["Estallido de metralla"] = {
152247,
152248,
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
["Aporreo perforador"] = {
152266,
},
["Preparar"] = {
152271,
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
["Control de la ira"] = {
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
["Golpe de enredadera"] = {
152282,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["Derribar"] = {
152289,
152322,
152323,
171028,
171032,
186751,
186761,
186807,
186808,
217621,
225732,
1250646,
1251703,
1253859,
1253860,
1253862,
1258571,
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
["Sombras púrpura"] = {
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
["Carga de derrumbe"] = {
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
["Out of Bounds (6.0 BlizzCon Horde Leash)"] = {
152344,
},
["Vuelo del Fénix"] = {
152348,
},
["Fuego mediano"] = {
152352,
159946,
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
["Tromba de erradicación"] = {
152368,
152371,
152372,
152409,
},
["Carga de erradicación"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["Out of Bounds (6.0 BlizzCon Alliance Leash)"] = {
152381,
},
["Armadura de erradicación"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["Ira irreprimible"] = {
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
["Imagen de rafting (hielo)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Llenar barra de progreso"] = {
152435,
152465,
},
["Invocar a la Horda de Hierro"] = {
152436,
152450,
152454,
152459,
154642,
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
["Cráter de martillo"] = {
152446,
152449,
152458,
152472,
},
["Visión oscurecida"] = {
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
231542,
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
["Máquina de afinar"] = {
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
["Vomitar aceite"] = {
152490,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Cartera bomba"] = {
152496,
152497,
152507,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Powerup - Area Trigger - Checkpoint - OnSpawn"] = {
152504,
},
["Cannot Mine Aura"] = {
152505,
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
223766,
223815,
223868,
235317,
312622,
},
["Polvo negro"] = {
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
["Prender fósforo"] = {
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
["Summon Skreek on Red (Y'kish Owl)"] = {
152551,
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
["Preocupaciones de los refugiados"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["Registrar defensor de Karabor"] = {
152572,
},
["Kill Command: Gore"] = {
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
["Apretujar"] = {
152584,
208116,
208118,
208119,
208123,
258890,
258891,
258892,
258893,
259242,
259243,
},
["Tiempo"] = {
152585,
},
["Apretujar arañita carboncillo"] = {
152586,
},
["Pisa a fondo"] = {
152597,
152720,
296817,
298626,
298651,
299057,
299060,
299164,
299261,
},
["Kill Command: Trample"] = {
152602,
},
["Aliento de magma"] = {
152613,
152614,
152615,
393783,
393784,
},
["Show Race History"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Kill Command: Swoop"] = {
152640,
},
["Aviso del mozo de labranza"] = {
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
["Autodestrucción: Thaelin agazapado - QZ-S 1 Visión de aura Rq'd"] = {
152655,
},
["Escudo de cañón"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["Explosión de escudo"] = {
152660,
152716,
204208,
312872,
},
["Armas de la Horda de Hierro"] = {
152666,
152675,
},
["Invocar uñagrieta"] = {
152667,
},
["Barrido de colmillos"] = {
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
["Patada revientaescudos"] = {
152677,
},
["Machacar poste de cerca"] = {
152678,
},
["Machaque invertido"] = {
152679,
},
["Cadena gronn"] = {
152680,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Runa de la Sombra 1"] = {
152684,
170037,
},
["Runa de la Sombra"] = {
152688,
152690,
152696,
164698,
164699,
164700,
170039,
170041,
170042,
227438,
},
["Runa de la Sombra 2"] = {
152691,
170036,
},
["Saltar a salvo"] = {
152692,
},
["Runa de la Sombra 3"] = {
152695,
170038,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Estado de destierro morado oscuro"] = {
152704,
},
["Explosión de madera (Pequeña)"] = {
152705,
161458,
},
["Liberar al gronn"] = {
152706,
},
["Ataque enemigo"] = {
152714,
268428,
},
["Sabotaje al equipamiento gronn"] = {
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
["Saltar a Mejora"] = {
152725,
},
["Invocar lubricante férreo"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Montar vehículo (pacificar)"] = {
152731,
},
["Magnavacío"] = {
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
["Pulso gélido"] = {
152746,
153173,
194909,
195750,
216697,
460623,
},
["Carga de hierro"] = {
152747,
152754,
152766,
152798,
152912,
153011,
},
["Montura vinculada"] = {
152751,
152936,
152957,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["Peón acorazado"] = {
152758,
},
["Agonía mortal"] = {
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
["[UNUSED]Fog of War Machines: Quest Complete/Abandon"] = {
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
["Forma fantasmal de Sah'rhee"] = {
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
1224416,
1228451,
1228468,
1228470,
1228471,
},
["Ogro, ogro, qué bien arde"] = {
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
307890,
},
["Aspecto del guardián"] = {
152782,
},
["Invocar talbuk"] = {
152783,
},
["Escala gronn"] = {
152784,
},
["Invocar jinete gronn"] = {
152788,
},
["Mod Scale 65-80%"] = {
152790,
},
["Secuestrar gronn"] = {
152793,
},
["Abrumador"] = {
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
180497,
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
197519,
197770,
205193,
205194,
205195,
225483,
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
262352,
262353,
262354,
262355,
262356,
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
272141,
272328,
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
281552,
281618,
281619,
281623,
281624,
281717,
282693,
282696,
283639,
283788,
283841,
284746,
284982,
286677,
287529,
297926,
298560,
301732,
301733,
302541,
305568,
306450,
319270,
320292,
326117,
326119,
326687,
326688,
331739,
332286,
333592,
333665,
335405,
341376,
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
198981,
203723,
262078,
281335,
364257,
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
155805,
156811,
156815,
156874,
},
["Vórtice de vacío"] = {
152800,
152801,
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
["Huesos traqueteantes"] = {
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
284366,
},
["Secuestrar gronn de hierro"] = {
152823,
},
["Redada"] = {
152825,
207413,
},
["Mod Scale 20-30%"] = {
152827,
},
["Olvidadiza"] = {
152828,
},
["Invocar Tótem de sanación corrupta"] = {
152830,
},
["Aura del Tótem de sanación corrupta"] = {
152833,
},
["Sanar Tótem de sanación corrupta"] = {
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
["Sombra de cuervo"] = {
152862,
},
["Deflagración de magma suprema"] = {
152864,
178676,
},
["Danger Detector"] = {
152874,
},
["Zona peligrosa"] = {
152875,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["Redada de talbuk"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["Planeador autoenvolvente"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["Sigilo Saberon"] = {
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
["Enviar evento de aparición de Sah'rhee"] = {
152900,
},
["Self-wrapping Glider Initial"] = {
152901,
},
["Invocar trituradora de hierro desmantelada"] = {
152903,
152904,
161488,
161489,
},
["Confeccionar abalorio del aire"] = {
152906,
},
["Publicar actualización de turno"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["Disipar en masa todo"] = {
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
["Atrapa-potenciadores"] = {
152943,
315643,
316043,
},
["Golpe santificado"] = {
152954,
163559,
163583,
165064,
165065,
169705,
},
["Ataque de cuervo grancicatriz"] = {
152956,
},
["Solución de Gazlowe"] = {
152958,
},
["Puedes invocar la solución de Gazlowe"] = {
152959,
177843,
},
["Distorsión de alma"] = {
152960,
236658,
},
["Escombros desprendidos"] = {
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
["Deflagración de impacto de viento"] = {
152969,
},
["Cepo"] = {
152970,
},
["Aluvión de mordeduras"] = {
152971,
152972,
},
["Existencia heterodoxa"] = {
152976,
},
["Misión de carcelero: Aceptar"] = {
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
["Deflagración de impacto de viento + Pluma vertical"] = {
152986,
},
["Tormenta del Destructor"] = {
152987,
161121,
167819,
167935,
177380,
},
["Los últimos ritos"] = {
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
},
["Holy Fill Precast"] = {
152993,
},
["Invocar defensor (masculino)"] = {
152994,
152996,
},
["Invocar defensora (femenino)"] = {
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
["Recobra tu alma"] = {
153007,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["Lluvia de polvo"] = {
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
["Ensamblaje de defensa Auchindoun"] = {
153030,
},
["Thurible State"] = {
153031,
},
["Alma devuelta"] = {
153033,
},
["Lluvia de polvo con rocas"] = {
153036,
},
["Objetivo: poder de Fuego máximo"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["Quemar y saquear"] = {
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
["Rompe rocas."] = {
153062,
},
["Eres digno"] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["Energía a vapor"] = {
153066,
},
["Devastación de vacío"] = {
153067,
153068,
153070,
153072,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["Invocar trituradora de hierro funcional"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Ingresar turíbulo"] = {
153076,
},
["Arbustos susurrantes"] = {
153077,
153102,
153103,
},
["Pincho mortal"] = {
153079,
153089,
162696,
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
["Susurros de la estrella de la oscuridad"] = {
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
["Inmersión en sombras púrpura"] = {
153136,
},
["Cuatro Vientos"] = {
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
["Invocar caja de misión clicable"] = {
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
["Lo que encontraron los draenei: aceptar"] = {
153159,
},
["Corriente de vapor"] = {
153160,
222091,
222092,
1294228,
1294231,
1294232,
},
["Garras destripadoras"] = {
153161,
153163,
336810,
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
1301619,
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
["Cosmetic - Worgen Female Carrying Frostwind Rock A01"] = {
153187,
},
["Cosmetic - Orc Female Carrying Frostwind Rock A01"] = {
153188,
},
["Invocar arakkoa bajonato"] = {
153190,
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
["Vigía Supremo"] = {
153195,
154368,
},
["Extraer nodo"] = {
153196,
153198,
},
["Supervisar"] = {
153197,
171420,
1261696,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["Zona Arcana"] = {
153199,
157852,
},
["Caída de la daga"] = {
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
["Abandon Your Vehicle"] = {
153217,
},
["Invocar Polvo de sigilo"] = {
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
["Mordedura profunda"] = {
153226,
153769,
153770,
167945,
},
["Defiiled Burial Site"] = {
153238,
},
["Free Yrel: Tracking Her Down - PC Area Trigger"] = {
153241,
},
["Centipede Invisible Transfrom (JP3)"] = {
153250,
},
["Búsqueda y rescate: Hechizo de interacción"] = {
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
["Cristal afilado"] = {
153260,
},
["Bendición de Muura"] = {
153261,
},
["Cristal pulido"] = {
153262,
},
["Enviar activador general"] = {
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
["Zona de impacto"] = {
153267,
153273,
},
["Exhumar las criptas"] = {
153268,
153275,
153276,
},
["Destruir objetivo"] = {
153274,
175001,
383138,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Ruta de luz"] = {
153278,
},
["Extraer roca de hierro negro"] = {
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
155889,
156788,
157918,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["Astucia de Illona"] = {
153284,
},
["Conceder energía a vapor"] = {
153290,
},
["Invocar imagen ominosa"] = {
153291,
153321,
},
["Reposición del vacío"] = {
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
["Fosa de los sacrificios"] = {
153316,
153318,
153333,
153334,
153353,
153382,
153384,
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
167892,
},
["Barrera de cristal"] = {
153326,
},
["Lanzar antorcha altamente explosiva"] = {
153327,
},
["Paliza de cayada"] = {
153331,
},
["Protegido del vacío"] = {
153332,
},
["Rodado de muerte"] = {
153336,
153340,
},
["Estado de flujo de inmundicia púrpura"] = {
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
["Invocar retama"] = {
153355,
233158,
236458,
},
["Marcar retama"] = {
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
["Gong del ring"] = {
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
["Energía carmesí extraña"] = {
153383,
153388,
},
["Componentes para carreras"] = {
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
["Saltar a Peligro"] = {
153397,
},
["Transition"] = {
153399,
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
["Temporizador de la bomba"] = {
153409,
1299973,
},
["Test Shadow Bolt Volley"] = {
153410,
},
["Resguardo contra las Sombras"] = {
153415,
177763,
},
["Limpiar energía a vapor"] = {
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
["Brillo de huevos guardianes"] = {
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
["Vasija de almas"] = {
153477,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["Calabozo completo"] = {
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
["Reclamando alma"] = {
153486,
154921,
154925,
},
["Reclamar alma"] = {
153487,
362091,
},
["Atracacielos férreo"] = {
153489,
},
["Mochila lanzalava"] = {
153490,
},
["Llave esqueleto de esclavista"] = {
153491,
},
["La venganza es mía"] = {
153492,
},
["Mirror Image"] = {
153493,
},
["Colisión malévola"] = {
153499,
},
["Charco vil"] = {
153500,
153616,
180863,
183141,
183142,
184067,
184235,
184242,
184246,
184626,
184991,
185011,
186290,
189106,
230348,
233294,
233596,
233597,
234330,
236969,
236971,
244415,
252170,
},
["Remove Reagents"] = {
153502,
},
["Invocar agrobots"] = {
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
["Confeccionar abalorio del sol"] = {
153521,
},
["Abalorio artesanal del ciclón"] = {
153522,
},
["Salivaplagas"] = {
153524,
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
["Mejora visual - Parada en boxes - Cohetero, montura básica"] = {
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
["Paso irradiante"] = {
153592,
},
["Tormenta de cometas"] = {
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
["Machaque estruendoso"] = {
153599,
183960,
},
["Objetivo de D'kaan"] = {
153601,
},
["Invocar jinete de hierro"] = {
153603,
},
["Purge of Grommar: Black Powder Keg - Explosion - Scalable 6.0"] = {
153615,
},
["Wind Ramp A"] = {
153622,
},
["Cadenas del vacío"] = {
153624,
153980,
},
["Madeja de acero"] = {
153642,
166996,
169414,
},
["Curar veneno de avispa invernal"] = {
153669,
154882,
154884,
154887,
},
["Tormenta de piedras"] = {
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
["Sacude la Tierra"] = {
153673,
},
["Cohetero"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["Suicidio silencioso (Arcano)"] = {
153678,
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
["Conflicto de gronn Truenotoño"] = {
153700,
},
["Crear mena de hierro draénico"] = {
153702,
},
["Boulder Cosmetic"] = {
153704,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["Gronn Truenotoño liberado"] = {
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
335282,
378125,
386628,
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
["Sereno"] = {
153716,
},
["Zancudo corredor"] = {
153722,
179283,
179750,
},
["Chispa vil"] = {
153725,
153726,
195745,
},
["Creación periódica de chispa vil"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["Maestro del dolor"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
400832,
},
["Golpe con lanza"] = {
153737,
},
["Sollozo del mozo de labranza"] = {
153738,
154520,
},
["Refugiado en fuga"] = {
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
266929,
292439,
302808,
446897,
},
["Latigazo fulminante"] = {
153748,
153750,
},
["Racer, Basic"] = {
153756,
},
["Aviso de ataque"] = {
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
["Crisol de Roca Negra"] = {
153771,
154111,
},
["Cargando sacudida"] = {
153774,
},
["Intromisión demoníaca"] = {
153775,
153777,
164127,
164128,
},
["Bombas de Mokrik"] = {
153776,
},
["Estandarte de convocación"] = {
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
["Invocar Centella solar"] = {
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
165335,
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
["Crear pasto vil"] = {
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
["Crear jazmín Crepuscular"] = {
153883,
},
["Crear colátigo"] = {
153884,
},
["Crear acérita salvaje"] = {
153885,
},
["Navío de almas"] = {
153888,
154187,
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
["Rajadura desgarradora"] = {
153897,
167815,
272273,
341827,
341833,
412505,
},
["Invocar a Susanna"] = {
153900,
153951,
},
["Moler orquídeas de flor de vida"] = {
153901,
},
["Orquídea de flor de vida"] = {
153902,
},
["Derviche"] = {
153905,
153907,
261476,
261477,
261478,
261480,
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
["Teleport to 7"] = {
153922,
},
["Deflagración blasonada"] = {
153924,
},
["Entregando arma draenei"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["Añadir corazón de monstruo de río"] = {
153928,
},
["Corazón añadido"] = {
153930,
},
["Disparo de salpicadura"] = {
153931,
},
["Añadir veneno de Esporiélago"] = {
153932,
},
["Veneno añadido"] = {
153933,
},
["Añadir fronda de venenovid"] = {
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
305316,
305320,
307266,
307305,
308216,
312394,
314681,
322675,
341361,
341453,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Free Our Brothers and Sisters: Cosmetic Slap"] = {
153952,
},
["Invocar vainita"] = {
153953,
153975,
},
["Tirar"] = {
153954,
153955,
156789,
165845,
193997,
193998,
394034,
430193,
430197,
1253998,
1287372,
1287373,
1287377,
1287378,
1287389,
1287390,
1287549,
1287550,
1289550,
1289552,
1289562,
1289563,
1309239,
1309240,
},
["Dar arma"] = {
153956,
267503,
267577,
267594,
326069,
329920,
},
["Fronda elegida"] = {
153957,
},
["Polinizando"] = {
153958,
153965,
153968,
327334,
367181,
},
["Veneno elegido"] = {
153959,
},
["Hierbas elegidas"] = {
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
["Añadir hierbas de luz lunar"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["Hierbas añadidas"] = {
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
["Caparazón incendiario"] = {
153981,
},
["Zancaalta mecánica"] = {
153982,
},
["Espíritus rasgados"] = {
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
199289,
201232,
206527,
208624,
208948,
208949,
208950,
216522,
224248,
224334,
224345,
224351,
226545,
262221,
345012,
345016,
345017,
345018,
345101,
415411,
},
["Machacador de huesos"] = {
153998,
167107,
259532,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Give Item - Iron Horde Weapons"] = {
154007,
},
["Rabia animal de Roca Negra"] = {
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
["Golpe cortante sangriento"] = {
154023,
},
["Está siendo estrangulado."] = {
154026,
},
["Defensor"] = {
154027,
154051,
402500,
402678,
},
["Árbitro"] = {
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
["Dive Bomb Explosion"] = {
154035,
},
["Smart Heal Change"] = {
154036,
},
["Teleport to 12"] = {
154037,
},
["Vapuleo frenético"] = {
154039,
154041,
},
["Llamar a Thaelin Yunqueoscuro"] = {
154040,
154042,
},
["Terreno llameante"] = {
154043,
236842,
},
["Canal de las Sombras"] = {
154045,
155680,
161748,
163286,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["Llamar a monstruos agregados"] = {
154049,
156791,
},
["Mágico"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["Con Escudo"] = {
154055,
168264,
169075,
365639,
},
["Lógica del teletransporte"] = {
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
["Montar base de cañón Hierro bruno"] = {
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
167131,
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
["The Eldest - Reset"] = {
154089,
},
["Disparo de escopeta"] = {
154090,
285204,
290083,
},
["Save Wolf Home: Go To Wor'gol Step Complete 01"] = {
154092,
},
["Save Wolf Home: Go To Wor'gol Step Complete 02"] = {
154093,
},
["Trampa de Pale"] = {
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
["Crisoles de Roca Negra y sus usos"] = {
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
["Invocar elemental de Roca Negra"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["Machaque llameante"] = {
154110,
154113,
154115,
154132,
},
["Invocar a Pale"] = {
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
["Teleport"] = {
154129,
280783,
282064,
283586,
284790,
286091,
286092,
286731,
299694,
305712,
311745,
313468,
344236,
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
["Rayo de luz"] = {
154150,
179147,
179171,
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
156122,
156810,
156814,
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
228441,
228499,
228530,
228574,
251300,
262079,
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
["Crear un lingote de acero draénico"] = {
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
["Kaliri adulto"] = {
154180,
},
["Potenciar Pájaro de guerra"] = {
154181,
154182,
},
["TEST"] = {
154184,
165726,
328566,
329994,
1221437,
1271428,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["Centinela de alerta de llamamiento a las armas."] = {
154190,
},
["Colisión de la oscuridad"] = {
154191,
154192,
},
["Spotlight Visual"] = {
154198,
},
["Quitar Invocaciones a estandarte"] = {
154199,
},
["Choque de marea"] = {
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
["Invocar Pezuña Trueno"] = {
154204,
},
["Invocar a Roka"] = {
154205,
},
["Centinela - Muerte"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["Centinela inactivo"] = {
154213,
},
["Alerta de llamamiento a las armas."] = {
154215,
},
["Nova de sanación solar"] = {
154216,
},
["Devolver a Roka"] = {
154220,
},
["Vilexplosión"] = {
154221,
167092,
178837,
},
["Salpicadura de látigo"] = {
154224,
167439,
188281,
},
["Se acabó la supervisión"] = {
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
["Piedra de chamán: bendición del lobo"] = {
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
["Piedra de chamán: espíritu del lobo"] = {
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
187701,
317727,
},
["Montar raíces"] = {
154278,
},
["Ritual de Ner'zhul"] = {
154281,
154966,
154979,
154985,
154995,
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
["Conducto desestabilizador"] = {
154296,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["Cadenas totalmente genéricas"] = {
154298,
},
["Suicidio, siempre"] = {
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
["Aparición encadenada"] = {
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
["Resuellos estancados"] = {
154311,
},
["Fauce jadeante"] = {
154312,
},
["Calavera azotadora"] = {
154313,
},
["Buche tumultuoso"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Regenerando"] = {
154317,
154398,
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
["Los últimos pasos: Cancelar escena"] = {
154339,
},
["Debug - Garrison - Create Object, Infirmary, IV with Docking Station"] = {
154340,
},
["General Trigger 20 (Target Self and Summons)"] = {
154341,
199421,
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
["Sanar pasajeros al 100%"] = {
154358,
},
["Administrando poción"] = {
154361,
},
["Resuello estancado"] = {
154377,
154379,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["Invocar a Hemma"] = {
154380,
},
["Montar pezuña de roca"] = {
154385,
154389,
},
["Inspeccionando"] = {
154390,
220521,
261760,
272150,
305145,
312265,
324122,
324123,
324515,
324604,
324762,
330057,
330059,
330774,
331913,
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
472790,
1213851,
1226498,
1268691,
1286960,
1290260,
1290360,
1293906,
},
["Tromba del vacío"] = {
154392,
154399,
154400,
},
["Explosión solar"] = {
154396,
165473,
275344,
312987,
312988,
312990,
419675,
1256730,
},
["Invocar a Hemma y Kadus"] = {
154401,
154402,
},
["Aturdido."] = {
154403,
164106,
167327,
178556,
206361,
},
["Give Item - Ritual Remains"] = {
154407,
},
["Calor húmedo"] = {
154409,
},
["Tiro de lanza de lobo de hierro"] = {
154412,
},
["Atravesado por una lanza"] = {
154413,
247394,
353868,
404847,
},
["Hojas de acero"] = {
154417,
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
["Pincho de magnetita"] = {
154428,
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["Reprensión de Naaru"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Invocar a Scarwing"] = {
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
["Sobrecarga de glándulas"] = {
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
["Montar madre jabalí"] = {
154465,
},
["Saltar de madre jabalí"] = {
154466,
},
["Fingir muerte permanente (moscas)"] = {
154470,
},
["Aprender especialización de fortaleza: Portal de regreso"] = {
154471,
},
["Luz del cristal"] = {
154472,
154492,
},
["Entregando arma"] = {
154475,
154485,
},
["Invocar a Zanky Puñoinfecto"] = {
154476,
},
["Aparecer cría"] = {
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
["Cuernos punzantes"] = {
154489,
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
296956,
296961,
308427,
335542,
1250543,
1250544,
1250545,
1250969,
1250980,
1251600,
},
["Bazofia tóxica"] = {
154508,
},
["Invocación de Pozo de almas"] = {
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
["Doblegar voluntad"] = {
154527,
},
["Esporas parasitantes"] = {
154536,
154541,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["Trabajar, trabajar"] = {
154542,
},
["Chillidos de terror"] = {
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
["Disparo de clusterpulta"] = {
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
["Rompedor Guardia"] = {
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
163793,
163794,
163796,
163813,
163815,
},
["Soul Reaper Visual"] = {
154572,
},
["Invocar a Thrall, Drek'thar y Orejas sabias"] = {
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
["Cancelar invocación de Thrall, Drek'thar y Orejas sabias"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["Portal Kilrogg"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["De ricos a pobres"] = {
154599,
},
["Summon Vehicle"] = {
154609,
283563,
},
["Summon Illona Vehicle"] = {
154610,
},
["Biosporas"] = {
154611,
},
["Secretos del champiñón"] = {
154614,
},
["Trizando"] = {
154617,
},
["Drek'thar invoca bloqueo de Aura"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["Lleno de esporas"] = {
154621,
},
["Ping Leafreader"] = {
154622,
},
["Alivio del vacío"] = {
154623,
165031,
175809,
},
["Lanzar partes de máquinas"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["Comer espora"] = {
154629,
},
["Lleno de espora"] = {
154630,
},
["Golpe masivo"] = {
154632,
157005,
173582,
326316,
},
["Play Scene: Ga'nar Arrives at Beach"] = {
154634,
},
["Invocar a Orejas sabias"] = {
154637,
154638,
156207,
},
["Escena de fundición"] = {
154640,
},
["Invocar refuerzos de hierro"] = {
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
["SmeltCraft - Ping"] = {
154654,
},
["Activar torreta"] = {
154659,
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
["Colocar mina terrestre"] = {
154664,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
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
["Weezy"] = {
154685,
},
["Gesta de Cumbre de Roca Negra"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Ruedita chocona"] = {
154694,
},
["Topadorita chocona"] = {
154696,
},
["Cañoncito chocón"] = {
154697,
},
["Morterito chocón"] = {
154698,
},
["Lanzallamitas chocón"] = {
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
237764,
265138,
265491,
267489,
269295,
278786,
291154,
291557,
350079,
396653,
441767,
453441,
472815,
},
["Géiser de alma"] = {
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
["Mazotérreo"] = {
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
["Ghost Visual"] = {
154755,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["Espíritu de los Lobos Gélidos"] = {
154760,
},
["Sistema inmunitario débil"] = {
154761,
},
["Invocar almas ancestrales"] = {
154763,
},
["Invocar esporas"] = {
154765,
},
["Destruyendo el cañón"] = {
154776,
154777,
154778,
154783,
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
["Invocar un Ligaespíritus"] = {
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
["Ligaespíritus"] = {
154789,
},
["Ola de almas"] = {
154790,
154794,
},
["Encanto de Jagahari"] = {
154791,
154792,
},
["Espíritu vinculado"] = {
154793,
154809,
307786,
},
["Animación sigilosa"] = {
154795,
},
["Toque de Elune: Día"] = {
154796,
},
["Toque de Elune: Noche"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["Sal de roca"] = {
154807,
},
["Montar vid"] = {
154812,
},
["Invocar loto de escarcha"] = {
154816,
},
["Aplicador de estado"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Bomba espora"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
231468,
},
["Vid sanadora"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["Lanzar talismán"] = {
154833,
},
["Alma dividida"] = {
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
["Oleada de espíritu"] = {
154836,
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
["Estasis del vacío"] = {
154840,
160633,
174223,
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
["Premio: un volen asustado"] = {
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
["Administrando antídoto"] = {
154883,
154888,
1256543,
1256557,
},
["Recalibrando el mecanismo de fijación"] = {
154886,
},
["Salto con impacto"] = {
154889,
},
["Machaque con salto"] = {
154891,
203945,
203946,
203947,
1245157,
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
["Cacofonía de trueno"] = {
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
["Invocar a Experto Kil'jaeden"] = {
154908,
},
["Invocar experto Velen"] = {
154909,
},
["Invocar experto en naaru"] = {
154910,
},
["Invocar experto en colisiones"] = {
154911,
},
["Invocar experto en Argus"] = {
154912,
},
["Furia de Ga'nar"] = {
154913,
},
["Crear prisma de defensa"] = {
154917,
154918,
},
["Invocar Portal Oscuro miniatura"] = {
154919,
},
["Aura del alma"] = {
154920,
},
["Pacto de vida"] = {
154923,
154924,
159308,
159309,
159317,
159320,
159353,
},
["Invocar un familiar con Pacto de vida"] = {
154926,
},
["Pacto de vida: Sacrificio"] = {
154927,
159310,
},
["Tempestad oscura"] = {
154928,
154929,
154930,
154931,
},
["Play Scene"] = {
154933,
155901,
158199,
158286,
158380,
283670,
289340,
289341,
289342,
289343,
289345,
289346,
326252,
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
["Impacto de Explosión de Viento + Columna vertical"] = {
154943,
},
["Run In"] = {
154944,
},
["Apply Area Trigger"] = {
154945,
208879,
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
["Invocar cristal de almas"] = {
154958,
},
["Tornado de almas"] = {
154967,
154971,
154973,
154976,
},
["Soul Recovery"] = {
154972,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Aliento Infernal"] = {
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
184478,
184479,
184558,
184632,
184635,
347404,
356310,
356314,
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
["Invocar Redención"] = {
155002,
250859,
},
["Torrente de sombras"] = {
155014,
155015,
155016,
155018,
183378,
207673,
217169,
217176,
233306,
277060,
277061,
},
["Skull Eater Cosmetic"] = {
155021,
},
["Cadenas para esclavizar"] = {
155024,
},
["Colmillos abrasadores"] = {
155028,
411730,
},
["Carne quemada"] = {
155030,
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
["Abriendo cofre"] = {
155038,
168128,
170675,
356265,
411436,
},
["Poder de fortificación"] = {
155040,
158012,
},
["Cuerno de guerra del Maestro de arena"] = {
155042,
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Invocar cachorro de Lobo Gélido"] = {
155045,
},
["Hechizo interactuar"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["Carga del gladiador"] = {
155054,
},
["Desgarrar y romper"] = {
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
},
["Garra destripadora"] = {
155065,
},
["Derribado"] = {
155068,
172631,
227567,
282514,
296829,
297911,
378118,
412473,
451306,
471265,
471269,
1293353,
},
["Aliento calcinante"] = {
155074,
155745,
},
["Dueño de la fortaleza"] = {
155075,
},
["Grieta terrestre vil"] = {
155076,
228656,
228657,
},
["Golpes abrumadores"] = {
155077,
155078,
},
["Nodo de mina"] = {
155079,
},
["Cortada inferno"] = {
155080,
158953,
},
["Invocar araña de hielo"] = {
155082,
},
["Quitando collar de esclavo"] = {
155083,
},
["Cosmetic - Sit (Anim Kit)"] = {
155085,
},
["Deflagración en campamento draenei (misión de bandera)"] = {
155086,
},
["Play Client-Side Scene: Draenei Camp Explosion (Beach)"] = {
155087,
},
["Almeja gigante de Draenor"] = {
155089,
},
["Invocar a madre de Colafría"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["Espada de neófito"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Recolección"] = {
155095,
160470,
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
254800,
261857,
263723,
277093,
277303,
277304,
369822,
369896,
370440,
370443,
461181,
469037,
1223541,
1230794,
1251312,
1275755,
1283568,
},
["Exclamación amarilla"] = {
155096,
155098,
196230,
196231,
},
["Ira de Gronn"] = {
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
203333,
207930,
212117,
222387,
222693,
253096,
254991,
257256,
260624,
276750,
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
323953,
323993,
324053,
324056,
324060,
327913,
327914,
330821,
332317,
338710,
340096,
342127,
345965,
348919,
352607,
354178,
360445,
362196,
369914,
370488,
372301,
374888,
374951,
375292,
376242,
385177,
386807,
388558,
388574,
400409,
430638,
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
1225692,
1234215,
1235167,
1254397,
1257538,
1259357,
1272843,
1280243,
1287193,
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
["Salvando a un volen"] = {
155122,
},
["Volen asustado rescatado o asesinado"] = {
155124,
},
["Climbing Rope Aura"] = {
155125,
},
["Cuerda de escalar"] = {
155126,
},
["Cadenas de cautiverio"] = {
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
["Imagen de rafting (flotador poni)"] = {
155144,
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
["Desbloquear caja de cría"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Actualizar fases/Eliminar perjuicio del mundo de los espíritus"] = {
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
304179,
1231675,
},
["Cauterizar heridas"] = {
155186,
},
["Aparato de supresión"] = {
155203,
},
["Liberar protodragón"] = {
155205,
},
["Machaque intimidante"] = {
155206,
},
["Quitar invisibilidad"] = {
155210,
},
["Invocar amalgamación oscura"] = {
155212,
},
["Suicidio (sin registro, Estallido de madera)"] = {
155214,
},
["Destruir suministros de minería"] = {
155218,
},
["Semillas de disonancia"] = {
155219,
155220,
},
["Invocar Amalgamación oscura"] = {
155227,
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
["Inerte"] = {
155233,
160641,
180159,
255700,
276725,
305362,
314838,
319129,
319522,
398267,
401329,
404657,
428042,
442224,
446123,
468790,
1235986,
1246379,
1246822,
},
["Tempestad de almas"] = {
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
["Espíritus favorables"] = {
155271,
},
["Hacha vengativa"] = {
155279,
155292,
},
["Tromba de bola de cañón"] = {
155280,
155281,
155282,
155283,
155284,
155295,
155296,
},
["Corazón del Horno"] = {
155288,
},
["Puñetazo al suelo"] = {
155294,
},
["Cuerpo ardiente"] = {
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
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["Colocar carga explosiva"] = {
155308,
},
["Invocar a Kaz"] = {
155309,
},
["Piedra de chamán: tocado por fuego"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["Tocado por fuego"] = {
155317,
},
["Eructo de fuego"] = {
155319,
155322,
},
["Imparables"] = {
155320,
155321,
155823,
173538,
},
["Embate petrificador"] = {
155323,
155326,
155798,
},
["Rubble Open Visual"] = {
155324,
},
["Recipiente de alma"] = {
155327,
177549,
177550,
},
["Eructo de Fuego"] = {
155328,
},
["Piedra de chamán: tocado por hielo"] = {
155333,
155334,
},
["Tocado por hielo"] = {
155335,
},
["Entereza de ogro"] = {
155337,
},
["Explosión de carga explosiva"] = {
155338,
},
["Vendaval de furia sacudidor"] = {
155339,
},
["Piedra de chamán: vendaval de furia sacudidor"] = {
155343,
155344,
},
["Piedra de chamán: entereza de ogro"] = {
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
["Vendaval de furia sacudidor descubierto"] = {
155352,
},
["Entereza de ogro descubierta"] = {
155353,
},
["Tocado por fuego descubierto"] = {
155354,
},
["Tocado por hielo descubierto"] = {
155355,
},
["Cadena de llamas"] = {
155356,
},
["Guardapolvo derrumbamiento en mina draenei"] = {
155359,
},
["Lanzar fertilizante"] = {
155372,
},
["Fuelle"] = {
155373,
},
["Talador 6.x: JLR - Misión secundaria- Mina Jorune - Secuencia de introducción misión de bandera"] = {
155374,
},
["Marca de los cazadores de D'kaan"] = {
155386,
},
["Frasco Draenor de agilidad"] = {
155396,
},
["Embate de soporte de barril"] = {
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
["Enfrentarse a un no tanque aleatorio"] = {
155423,
155603,
},
["General Trigger 77"] = {
155425,
155431,
155434,
275118,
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
["Barco de hierro"] = {
155439,
},
["Cápsula aproximándose"] = {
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
["Colmillo Elekk acorazado"] = {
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
["Astucia del lobo"] = {
155458,
155565,
},
["Espíritu del Rylak"] = {
155459,
},
["Furia del Elekk"] = {
155460,
163247,
},
["Corazón del Uñagrieta"] = {
155462,
},
["Execrador"] = {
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
["Sierra bumerán VIEJO"] = {
155478,
155479,
155483,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["Montar Rodador de muerte"] = {
155482,
},
["Ardilla hervida al vacío"] = {
155485,
},
["Hoja de sierra al Cielo"] = {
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
["Magullahuesos"] = {
155513,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["Rompeloma"] = {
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
["Sacudida del mundo"] = {
155540,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Emanaciones oscuras"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["Armadura mejorada de Ketya"] = {
155551,
},
["Prevención de spam"] = {
155552,
},
["Deshabilitar trituradora de hierro"] = {
155553,
},
["Clickable Box"] = {
155554,
},
["Fase de pelea con Orgrim"] = {
155559,
},
["Cadenas de Orgrim"] = {
155560,
},
["Aura de fracaso"] = {
155562,
167451,
217247,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Invocar lobo de ceniza"] = {
155570,
},
["Salir de la lava"] = {
155571,
},
["Ataque Yrel"] = {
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
["Esclavo del vacío"] = {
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
["Buscar ascuas"] = {
155610,
155611,
},
["Fire Trap - Effect"] = {
155626,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Llamas a mí"] = {
155634,
155635,
},
["Espíritu de ira"] = {
155636,
},
["Machacar barrera"] = {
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
178400,
206142,
240390,
241284,
243577,
250461,
250462,
250587,
251331,
358285,
},
["Durotan Enters Stonemaul"] = {
155640,
},
["Vuelo de elekk"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["Golpe de pecho"] = {
155649,
155695,
155842,
155844,
155845,
},
["Armando"] = {
155652,
167920,
169448,
169449,
291162,
291555,
348276,
348524,
441766,
1294841,
},
["Animador de ira"] = {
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
230419,
230420,
230421,
230422,
},
["Reemplazar muerte con ahogar"] = {
155677,
},
["Rugido derrumbador"] = {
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
["Activador de área de Estrella de hierro"] = {
155693,
},
["Lanzar gesta final de Talador de la Horda de Hierro."] = {
155696,
},
["Encadenar a Orgrim"] = {
155698,
},
["Sembrar la tierra"] = {
155699,
},
["Target Vehicle"] = {
155702,
},
["Hoja saltarina"] = {
155705,
155711,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["Desembarcar tren"] = {
155719,
156164,
163827,
},
["Ciclón Hierro bruno"] = {
155720,
155721,
155728,
166149,
},
["Capturar a Orgrim"] = {
155724,
},
["Deflagración Tuurem (misión bandera)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["Salto de núcleo de magma"] = {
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
["Cristal de ápices cargado"] = {
155744,
},
["Prole aterradora"] = {
155748,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancela invocar trituradora de hierro funcional"] = {
155750,
166076,
},
["Magma primitivo"] = {
155754,
},
["Carga de ápices"] = {
155755,
},
["Conversación entre Khadgar y Durotan."] = {
155761,
},
["Ráfaga de lava ancestral"] = {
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
["Crear un aparato de supresión"] = {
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
["Automiedo a la fauna"] = {
155778,
},
["Fauce oscura"] = {
155779,
155781,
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
["Carrerilla de espada"] = {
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
["Comenzar análisis de datos"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["Ver tortura"] = {
155813,
},
["Reclutamiento de hierro"] = {
155817,
},
["Quemato ardiente"] = {
155818,
159182,
161813,
161823,
456782,
},
["Impulso de hambre"] = {
155819,
165127,
},
["Fragmentos de escoria"] = {
155821,
},
["Muñeco consume hechizo de Roca Negra"] = {
155822,
},
["Visiones del vacío"] = {
155825,
155828,
155829,
155831,
},
["Invocar a Romuul"] = {
155833,
428007,
428008,
431236,
},
["Pelaje erizado"] = {
155835,
204031,
213299,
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
["Invocar un Terror de las Sombras"] = {
155850,
},
["Invocar a Kyresh"] = {
155851,
},
["Gorra de buceo de piel de rana"] = {
155853,
},
["Aumenta nivel de calor"] = {
155855,
},
["Crear mena de roca negra"] = {
155856,
155857,
155859,
},
["Consumir mena de roca negra"] = {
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
["Giro devastador"] = {
155865,
206851,
219114,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Invocar Bastón de Velen"] = {
155871,
},
["Meeting Request: Summon Cosmetic Slavemaster Ok'mok"] = {
155874,
},
["Despojar centellas"] = {
155876,
265052,
265054,
},
["Lirio de las Sombras"] = {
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
["Velen está recargando"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
352930,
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
["Invocar el bastón de Velen"] = {
155896,
155904,
155914,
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
["Explosión de escoria inestable"] = {
155910,
155923,
},
["Arcano potenciado"] = {
155911,
177603,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["Mina de tropiezo de la Horda de Hierro"] = {
155918,
155919,
},
["Avivar la llama"] = {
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
308026,
308030,
432440,
432442,
432450,
433362,
444016,
444017,
444609,
444610,
444611,
444612,
445740,
460838,
460871,
460872,
},
["Tren"] = {
155926,
156632,
156635,
156650,
156651,
},
["Cadenas tajantes"] = {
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
["Cinemática final"] = {
155940,
176892,
177097,
177100,
177106,
177107,
322692,
322693,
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
["Estado sagrado de Velen"] = {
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
["El Frente de Hierro: Explosión de Tonel de pólvora"] = {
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
["Cajón abierto"] = {
155986,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["Machaque destrozador"] = {
155992,
158053,
159142,
165944,
168766,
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
["Guarda de la estrella de la oscuridad"] = {
155993,
},
["Placas abrasadoras"] = {
155994,
161570,
162538,
162545,
},
["Empujes pisoteadores"] = {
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
["Cadelanza de brazo"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["Mirada destructora"] = {
156015,
156017,
},
["Ruptering Gaze Cosmetic"] = {
156019,
158242,
},
["Crear cuartel: alianza del Valle Sombraluna"] = {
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
["La llamada de las sombras"] = {
156041,
156048,
207816,
},
["Potenciar nave de guerra"] = {
156042,
156043,
156045,
167849,
167850,
167851,
167852,
167853,
},
["Escoria"] = {
156047,
156420,
156548,
157018,
157322,
351589,
351591,
351603,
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
["Filamento de megavatios"] = {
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
["Canal arcano"] = {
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
["Frasco Draenor de celeridad"] = {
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
["Frasco Draenor de armadura"] = {
156074,
156567,
162289,
},
["La solución inmediata de Thaelin"] = {
156075,
},
["Puedes invocar la solución inmediata de Thaelin"] = {
156076,
177844,
},
["Frasco de aguante draénico"] = {
156077,
156568,
},
["Frasco Draenor de celeridad superior"] = {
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
["Frasco Draenor de espíritu superior"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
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
255613,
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
322558,
336831,
1239280,
1239686,
},
["Frasco de aguante draénico superior"] = {
156084,
156576,
},
["Ritual del Ango'rosh"] = {
156087,
},
["Invocar grimorio de atadura"] = {
156092,
},
["Invisible Channel Beam"] = {
156095,
269162,
},
["Ráfaga de bomba de alquitrán"] = {
156101,
157004,
},
["Invocar libro de hechizos de Ango'rosh"] = {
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
["Vaina de espora gaseosa"] = {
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
["Aura de amarre"] = {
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
["Cosmetic - Blue Beam"] = {
156124,
},
["Gancho para carne"] = {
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
["Mano pesada"] = {
156135,
156138,
179003,
179004,
416192,
1235088,
},
["La Cuchilla"] = {
156143,
156147,
},
["Sumergido + 30% crecimiento"] = {
156145,
},
["Parra salvaje"] = {
156148,
156149,
},
["Pensamientos fluidos"] = {
156150,
},
["El Ablandador"] = {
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
["Rajadura prominente"] = {
156160,
156171,
156197,
156257,
},
["Reacción de fuerza"] = {
156161,
177138,
268484,
273393,
},
["Conversación entre Khadgar y Maraad"] = {
156166,
},
["Quemar cuerpos"] = {
156167,
156168,
160852,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["Agarre de cadena"] = {
156173,
156174,
156175,
170574,
180880,
320678,
},
["Roca negra vomitada"] = {
156177,
156179,
156186,
156203,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["Invocar controlador de restos"] = {
156188,
},
["Encontrar bestia"] = {
156190,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["Bestia de embestida"] = {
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
["Invocar a Colmillo blanco"] = {
156205,
},
["Invocar a Acechador nocturno"] = {
156206,
},
["Sombra persistente"] = {
156210,
156218,
382524,
385960,
386081,
409299,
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
["Tanque bum"] = {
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
["Actualizar fases y auras de zona"] = {
156263,
399009,
},
["Barril explosivo kabum"] = {
156265,
},
["Conseguí un barril"] = {
156267,
156271,
156272,
156273,
156275,
156276,
},
["Visual mena"] = {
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
["Regañando"] = {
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
["Explosión de metralla"] = {
156303,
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
["Machaque fuerte"] = {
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
["Alas de demonio"] = {
156326,
},
["Mod Scale 10-30%"] = {
156328,
},
["Ubicar explosivo"] = {
156329,
},
["Skall Trigger"] = {
156331,
},
["Vehículo para conducir"] = {
156336,
},
["¿Mami?"] = {
156339,
156342,
},
["Muñeco de polluelo confundido"] = {
156343,
},
["Escafandra Grommar"] = {
156344,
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
["Colocar explosivo"] = {
156360,
156361,
156362,
156364,
305538,
305558,
},
["Depósito Riel siniestro"] = {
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
178494,
178745,
178746,
178747,
178799,
178800,
179033,
},
["Cosmetic"] = {
156365,
159522,
179296,
179300,
276983,
279498,
279592,
279594,
279601,
279602,
280597,
280925,
280998,
281040,
281348,
281401,
281421,
281434,
313317,
313328,
396723,
397075,
397492,
398071,
398072,
398073,
398236,
398251,
429361,
472404,
472405,
472411,
472412,
472413,
472414,
472415,
472418,
472419,
472420,
1215152,
1215638,
1215788,
1215851,
1216115,
1216128,
1216888,
1216889,
1223181,
1223185,
1249175,
},
["Giro de sangre"] = {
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
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["Ejercicio: forzar lanzamiento"] = {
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
["Atontador de nervios"] = {
156385,
156387,
156389,
},
["Reproducir escena de Yuuri"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["Revés de hierro"] = {
156398,
},
["Explosión de la sala de suministros"] = {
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
["Mina de proximidad colocada"] = {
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
249535,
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
["Invocar acechador venenoso ardoroscuro"] = {
156435,
156443,
156911,
},
["Poción de maná draénica"] = {
156436,
156582,
},
["Tónico sanador"] = {
156438,
172540,
},
["Demolición aleatoria"] = {
156440,
},
["Demolición jugador"] = {
156441,
},
["Demolición caída"] = {
156442,
},
["Explosión de microondas"] = {
156444,
},
["Poción de rejuvenecimiento draénica"] = {
156445,
156584,
},
["Telaraña de veneno ardoroscuro"] = {
156447,
},
["Hipermisil de perforación"] = {
156450,
},
["Cuerdas mascahuesos"] = {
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
["Visiones intoxicantes"] = {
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
["Prisión sanguina"] = {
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
["Choque inicial"] = {
156473,
156474,
},
["Pila de escombros"] = {
156480,
},
["Personalidad magnética"] = {
156482,
156483,
156484,
},
["Erupción magnética"] = {
156485,
},
["Bomba de asedio retardada"] = {
156489,
158084,
159480,
159481,
159482,
160050,
162286,
174816,
},
["Invocar lanza mascahuesos"] = {
156490,
},
["Crear activadores de reinicio de área"] = {
156492,
},
["Lanza mascahuesos"] = {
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
["Desaparición de ilusiones"] = {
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
["Enviar activador general 7"] = {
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
["Disabled"] = {
156538,
},
["Estrella de la oscuridad"] = {
156539,
156551,
178607,
178609,
184540,
369774,
397631,
397632,
397633,
397634,
397635,
397636,
1225405,
1225452,
1225453,
1225473,
1226659,
1226660,
1248134,
1248137,
},
["Montar gargantúa pálido"] = {
156540,
},
["Eyectarse de gargantúa pálido"] = {
156541,
},
["Súplex incapacitante"] = {
156542,
156543,
156546,
156547,
156609,
156611,
156612,
156613,
},
["Estrella oscura"] = {
156545,
},
["Tren en movimiento"] = {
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
["Aceite creciente"] = {
156585,
},
["Caldera del alquimista"] = {
156586,
160434,
161535,
167622,
},
["Catalizador alquímico"] = {
156587,
168042,
},
["Catalizador alquímico - Epilobio"] = {
156588,
},
["Catalizador alquímico - Atrapamoscas"] = {
156589,
},
["Catalizador alquímico - Borraja"] = {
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
156897,
157433,
254798,
271315,
284239,
284240,
310971,
392404,
414940,
},
["Alquimista Draenor"] = {
156608,
},
["Un tratado sobre la alquimia de Draenor"] = {
156614,
},
["Invocar un hostil"] = {
156615,
},
["Estrujar arañuelo"] = {
156622,
209828,
},
["Aura de arañuelo redmortal"] = {
156623,
},
["Suero de mutación"] = {
156624,
},
["Bola y cadena"] = {
156638,
167049,
},
["Artillería incendiaria"] = {
156642,
156765,
},
["Horrorizado."] = {
156645,
209349,
},
["Vista del objetivo en Fuego rápido"] = {
156649,
},
["Recuerdo del veterano de Lobo Gélido"] = {
156654,
},
["Mordedura de veneno ardoroscuro"] = {
156658,
},
["Antitoxina de araña"] = {
156664,
},
["Disparo de hierro"] = {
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
["Blindaje Hierro bruno"] = {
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
["Disparo a la cabeza, deflagración sangrienta"] = {
156679,
},
["Dispositivo incendiario"] = {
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
["Cosmético de Helga"] = {
156690,
},
["Cosmético de hojas de Helga"] = {
156691,
},
["Force Player to Summon Helga"] = {
156693,
},
["Invocar a Horda de Hierro"] = {
156695,
164467,
164472,
},
["Munición explosiva"] = {
156698,
156728,
156730,
156731,
190240,
190242,
190243,
190249,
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
["Dar objeto: cría rylak"] = {
156714,
},
["Cría rylak"] = {
156715,
},
["Orbe fijado"] = {
156716,
156721,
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
["Invocar armamentos encantados"] = {
156724,
161409,
163644,
},
["Invocar armamento encantados"] = {
156725,
},
["Acechador de lanza resonadora"] = {
156732,
},
["Cadena: cría rylak"] = {
156735,
},
["\"Mole Machine, Go Home!\""] = {
156736,
},
["Out of Bounds -> Frostfire Ridge (Horde)"] = {
156737,
},
["Out of Bounds -> Shadowmoon Valley (Alliance)"] = {
156740,
},
["Corriente de tierra"] = {
156741,
246262,
},
["Plumas abrasadoras"] = {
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
["Buzón gomoso"] = {
156756,
},
["Explosión del laboratorio"] = {
156760,
},
["Invocar a novato de la Horda de Hierro"] = {
156761,
},
["Defensa láser"] = {
156771,
156786,
176565,
},
["Teletransportarse a Cresta Pirofrío"] = {
156773,
},
["Teletransporte al Portal Oscuro, Las Tierras Devastadas"] = {
156774,
347354,
},
["Latigazo del vacío desgarrador"] = {
156776,
},
["Ojos morados llameantes"] = {
156777,
156778,
173421,
},
["Silenciador neural"] = {
156779,
},
["Recuperar Fragmentos de almas"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["Jefe viñeta de vainitas"] = {
156783,
},
["Cuartel - Humano - Llevando leña"] = {
156784,
},
["Ocultado"] = {
156785,
160131,
},
["Visual del sumo sacerdote de almas Durem"] = {
156787,
},
["Cosmético drenar alma"] = {
156792,
175502,
},
["Vórtice de chakrams"] = {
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
["Rebosar"] = {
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
},
["En el radio de alcance"] = {
156805,
197985,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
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
},
["Aura de escala Draenor"] = {
156832,
},
["Espinas de Roca Negra"] = {
156834,
},
["Haz de corrupción"] = {
156835,
159437,
229665,
362506,
362507,
},
["Visual de desencantar: indefinido"] = {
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
["Cuartel - Humano - Llevando piedra"] = {
156850,
},
["Visual de Círculo demoníaco"] = {
156860,
},
["Cosmético de Drenar alma"] = {
156862,
},
["Transformación de aflicción"] = {
156863,
},
["Transformación de destrucción"] = {
156866,
},
["Invocar a ciudadano gritón de Telmor"] = {
156869,
},
["Aplicar aura"] = {
156870,
156871,
156976,
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["Invocar a Restalaan y guardias"] = {
156875,
},
["Efecto de guion"] = {
156876,
},
["Tromba de Roca Negra"] = {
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
["Ensamblaje de defensa de Auchindoun"] = {
156885,
156887,
156890,
156893,
},
["Atosigar al tanque"] = {
156889,
},
["Aural Conjuration"] = {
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
["Salida: final de actor invocar traje"] = {
156905,
},
["Crear mascota de Murmullo"] = {
156906,
},
["Invocar a guardia 1"] = {
156907,
165615,
},
["Invocar a guardia 2"] = {
156908,
165616,
},
["Señal de la Fe"] = {
156910,
},
["Salida: final de actor invocar a Thaelin"] = {
156912,
},
["Cuartel - Humano hombre - Llevando lingotes"] = {
156915,
},
["Debug - Garrison - Push Need - 1-Shot, Mining - Store ingots - Self"] = {
156916,
},
["Regulador de presión"] = {
156918,
},
["Transformación de demonología"] = {
156919,
},
["Semilla de malevolencia"] = {
156921,
156924,
166451,
},
["Égida de alma"] = {
156922,
},
["Erupción de escoria"] = {
156928,
156930,
157029,
389059,
395656,
},
["Suplex incapacitante"] = {
156938,
156971,
},
["Temporizador de entrada de Helga"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["Erupción gigante de escoria"] = {
156948,
157032,
},
["Helga monta a gargantúa"] = {
156949,
156950,
},
["Cuartel - Leñador - Soltar madera"] = {
156951,
},
["Helga mata a gargantúa de forma instantánea"] = {
156952,
},
["Cuartel - Crear pila de madera"] = {
156953,
},
["Mina de replicación"] = {
156957,
},
["Mina de fortificación"] = {
156958,
},
["Mina de desplazamiento"] = {
156959,
},
["Mina base"] = {
156961,
},
["Toque de caos"] = {
156967,
156968,
169028,
174754,
},
["Replication Visual"] = {
156977,
},
["Enviar activador general 333"] = {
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
["Fortification Visual"] = {
156982,
},
["Displacement Visual"] = {
156983,
},
["Deflagración ultradestructora"] = {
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
356221,
},
["Invocar a Tripasangre"] = {
156993,
},
["Restaurar parrilla"] = {
156995,
},
["Pegar bombas de escoria"] = {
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
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["Disparo perforapellejos"] = {
157013,
},
["modelo"] = {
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
["Tallo roto de hierbaescarcha"] = {
157022,
},
["Tallo roto de epilobio"] = {
157023,
},
["Icor de atrapamoscas de Gorgrond"] = {
157024,
},
["Pétalo de borraja"] = {
157025,
},
["Pétalo de florflechada de Nagrand"] = {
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
["Salida: los cohetes del grupo."] = {
157033,
},
["Temple de naaru"] = {
157035,
},
["Presteza de Naaru"] = {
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
["Seforio de Roca Negra"] = {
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
["Golpes del vacío"] = {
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
["Fase de transición de teletransporte"] = {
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
["Iniciar La Caída de Shan Bu, escenario final"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Teletransporte al agujero negro"] = {
157157,
157186,
157187,
157189,
157190,
157192,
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
},
["Taladro de motor, muerte A"] = {
157162,
},
["Taladro de motor, muerte B"] = {
157164,
},
["Cortar tendón"] = {
157165,
157167,
375430,
},
["Res. de clase específica"] = {
157175,
},
["Agarre del vacío"] = {
157176,
157204,
},
["Estasis de Sombras"] = {
157177,
157179,
157188,
157196,
},
["Cuartel - Granja - Teme a los canallas"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["Lamento por una leyenda caída"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["Invocar a limpiahuesos"] = {
157213,
},
["Naturaleza competitiva"] = {
157224,
157658,
},
["Frenesí de buhíco"] = {
157228,
231042,
},
["Caparazón del vacío"] = {
157234,
160312,
165880,
},
["Invocar a forestal Arepheon"] = {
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
["Lamento de los Inquietos"] = {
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
["Furia de los Olvidados"] = {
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
},
["Entusiasta"] = {
157259,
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
["Vigilant Submerge State"] = {
157266,
},
["Despertar piedra única"] = {
157278,
158025,
},
["Comer a la presa"] = {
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
["Romper los sellos: abandonar"] = {
157329,
},
["Alma profanada"] = {
157330,
},
["Golpe vital"] = {
157344,
194588,
},
["Estado del vacío"] = {
157350,
157510,
160041,
},
["Picadura paralizadora"] = {
157356,
295158,
362976,
},
["Nova de fuerza: Replicación"] = {
157357,
164240,
164254,
178416,
},
["Explosión de terror"] = {
157360,
},
["Controles de velocidad de rodar"] = {
157361,
},
["Rastro ardiente"] = {
157364,
157420,
167270,
170114,
170118,
170772,
170778,
170779,
170780,
176343,
176344,
176347,
181772,
},
["Cólera del vacío"] = {
157368,
},
["Kuu'rat"] = {
157385,
},
["Señal del Explorador"] = {
157386,
158374,
},
["Señal del cazador"] = {
157387,
158375,
},
["Señal del destripador"] = {
157388,
158377,
},
["Señal del líder de guerra"] = {
157390,
158378,
},
["Trepador de sombras"] = {
157405,
},
["Vacío chisporroteante"] = {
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
["Cabeza de venosombra"] = {
157418,
},
["Ping Back"] = {
157423,
},
["Apretujón del reptador de magma"] = {
157429,
},
["Pisotear al reptador de magma"] = {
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
["Erupción de fuego"] = {
157467,
376783,
394652,
413005,
413060,
454837,
},
["Descargas Arcanas"] = {
157505,
157506,
157507,
157508,
169614,
169615,
},
["Tierra de las Sombras Machacasangre"] = {
157509,
157511,
},
["Fragmento de Roca Negra"] = {
157516,
},
["Pepita de hierro genuino"] = {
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
["Tótem de Escudo del vacío"] = {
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
["Señal del adivino"] = {
157543,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["Haz de escáner"] = {
157545,
232159,
286700,
310985,
311299,
},
["Invocar conejillo avizor"] = {
157546,
232157,
232166,
232167,
232168,
232172,
232191,
232409,
232416,
232423,
232446,
232447,
232465,
291921,
},
["Dominar la Tierra"] = {
157548,
157551,
197169,
197223,
},
["Summon Gazlowe Actor"] = {
157550,
},
["Calor de la Tierra"] = {
157552,
},
["Volviendo a la tierra"] = {
157554,
157555,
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
["Test Versatility Buff"] = {
157580,
167104,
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
["Embrague del taladro A: abrir"] = {
157600,
},
["Embrague del taladro B: cerrar"] = {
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
["Invocar a Tuulani y a Mehlar"] = {
157626,
},
["Rayos del vacío"] = {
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
["Desgarre de realidad"] = {
157649,
157650,
157655,
},
["En busca de...: Esclavos - rumores"] = {
157690,
},
["Información del esclavo"] = {
157691,
157692,
157693,
157694,
157706,
},
["Activador general 99"] = {
157710,
234662,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["Sombrero de fruta hipnotizante"] = {
157737,
},
["Armamento"] = {
157739,
173331,
257068,
262327,
263052,
263053,
},
["Invocar a Tuulani y a Namuun"] = {
157746,
},
["Martillo del Árbitro"] = {
157796,
157797,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Activar Runa de desplazamiento"] = {
157819,
},
["Replication Power Up Visual"] = {
157820,
},
["Invocar mordisco"] = {
157827,
},
["Mosca Tortigre"] = {
157829,
},
["Buscado: Machacatripas el Destructor"] = {
157833,
157835,
},
["Buscado: recompensa de Grondo"] = {
157834,
157836,
},
["Shoulder Charge Visual"] = {
157844,
157845,
},
["Llamar a explorador de acechador Gronn"] = {
157847,
},
["Llamar a explorador abrecaminos"] = {
157848,
},
["Void State (50% Alpha)"] = {
157849,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["Formación de bombardeo: alfa"] = {
157854,
157856,
},
["Desata el vacío"] = {
157855,
171901,
428532,
428538,
},
["Alivio de Ango'rosh"] = {
157864,
157865,
},
["Invocar astilla del vacío"] = {
157866,
157868,
},
["Owynn levantarse"] = {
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
162563,
178509,
},
["Volar - !INTERNAL!"] = {
157875,
},
["Renombrar a Guardia apocalíptico"] = {
157877,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
157881,
163469,
172458,
209198,
250328,
250332,
},
["Adam Test Missile"] = {
157883,
},
["Beber jarra de la Horda de Hierro"] = {
157885,
},
["Formación de bombardeo: omega"] = {
157886,
},
["Cadena vil para cuello"] = {
157887,
},
["Invocar ataque de rata"] = {
157888,
},
["Modo Bajo Nieve"] = {
157889,
},
["Cadena vil para mano derecha"] = {
157890,
},
["Cadena vil para mano izquierda"] = {
157891,
},
["Cadena vil para pie derecho"] = {
157892,
},
["Cadena vil para pie izquierdo"] = {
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
["Seguidor: cazadora de las Sombras Rala"] = {
157914,
},
["Exorcizando"] = {
157915,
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
["Cebo para rata"] = {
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
},
["Buscacorazones empapado en sangre"] = {
157950,
158008,
158009,
158010,
},
["Disposición agresiva"] = {
157951,
},
["Ogron se fue"] = {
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
["Poder de replicación"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["De pie y come carne"] = {
157989,
},
["De pie y come hueso"] = {
157990,
},
["Goren excava"] = {
157991,
},
["Goren come roca"] = {
157992,
},
["Impacto de terremoto con sonido (solo jugadores)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["Triturador de almas"] = {
157999,
163157,
176585,
176601,
176602,
},
["Haz de muerte del triturador de almas"] = {
158000,
},
["Invocar a Rylak infante"] = {
158003,
},
["Madriguera en la nieve de ciempiés"] = {
158004,
159282,
},
["Planta mina de hierro negro"] = {
158005,
},
["Mina de hierro negro"] = {
158007,
},
["Poder de desplazamiento"] = {
158013,
},
["Embestida galopante"] = {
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
["Marcado para morir despejado"] = {
158021,
},
["Rugido debilitante"] = {
158026,
158057,
357233,
1271101,
},
["Cebo para vagador agnato"] = {
158031,
},
["Tomando la temperatura"] = {
158033,
},
["Cebo para durmiente gordo"] = {
158034,
},
["Cebo para esturión ciego de lago"] = {
158035,
},
["Cebo para amonita de fuego"] = {
158036,
},
["Cebo para escorpión marino"] = {
158037,
},
["Cebo para anguila tragona abisal"] = {
158038,
},
["Cebo para pez cola de látigo de aguas negras"] = {
158039,
},
["Cosmético pétreo"] = {
158041,
167302,
167537,
168337,
},
["Recoger corazón colosal"] = {
158042,
},
["Orcos arrastrados al suelo."] = {
158043,
},
["Levantar"] = {
158045,
158046,
181353,
235628,
280646,
287718,
1292043,
1311785,
},
["Disipar todo"] = {
158047,
160208,
},
["Cuartel - Bromea con el objetivo"] = {
158048,
},
["Ofrenda del talbuk"] = {
158050,
158056,
158058,
158059,
},
["La Puerta de las Sombras"] = {
158051,
},
["Machaque destrozador masivo"] = {
158054,
176447,
},
["Teletransportador de Auchindoun"] = {
158055,
164001,
172653,
172654,
172706,
},
["Sacrificio voluntario"] = {
158060,
260626,
1250957,
},
["Aguas benditas de pureza"] = {
158061,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["Invocar a guardián Gazlowe"] = {
158064,
},
["Maintain Summon: Gazlowe Guardian"] = {
158065,
},
["Invocar a transporte Rylak"] = {
158077,
},
["Sangre cristalizada"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["Fortalecido para la batalla"] = {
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
["Chakram torbellino"] = {
158086,
158088,
},
["Fase cadáver"] = {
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
["Rajadura torbellino"] = {
158101,
},
["Nube electrificada"] = {
158103,
158115,
158116,
},
["Cadenas rompevileza"] = {
158109,
158121,
158122,
158123,
159000,
},
["Eyectar cohete"] = {
158113,
},
["Chakram de atadura"] = {
158114,
158117,
158118,
},
["Invocación"] = {
158124,
168459,
182597,
184938,
196594,
196971,
197123,
205773,
221219,
221220,
230911,
234316,
237713,
241219,
241227,
244332,
248791,
252833,
256001,
256017,
256018,
256061,
256062,
256098,
258791,
260414,
260623,
260625,
260627,
260628,
262014,
263942,
263963,
264234,
264235,
264236,
264361,
265275,
265345,
271964,
271977,
272008,
278392,
281593,
281595,
292063,
292074,
293282,
294315,
294316,
294317,
307730,
308854,
308855,
312885,
312886,
312887,
313112,
317656,
317666,
324071,
324096,
324098,
325985,
327656,
331552,
331557,
331561,
332160,
336103,
336707,
336708,
337958,
339682,
341652,
341656,
341659,
343489,
350106,
350618,
354097,
354099,
356898,
371417,
414337,
421428,
421491,
421575,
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
1224126,
1246491,
1247560,
1247562,
1247563,
1252782,
1265556,
1266479,
1280447,
1287720,
1289625,
1289627,
1289628,
1289953,
},
["Runa del géiser pétreo"] = {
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
["Pulverizado"] = {
158140,
174452,
174825,
1257094,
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
["Cadena: Rylak infante"] = {
158145,
},
["Llave de control de motores de la Horda de Hierro"] = {
158147,
},
["Abanico de chakram"] = {
158149,
},
["Flagelo sangriento"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["Intimidar"] = {
158158,
158189,
161595,
198557,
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
["Gazlowe lanza combustible a Thaelin"] = {
158164,
},
["Tímpanos perforados"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Montar rompebestias"] = {
158184,
},
["Soltar suministros"] = {
158191,
387873,
},
["Irradiante"] = {
158192,
},
["Colocando tótem"] = {
158194,
254328,
410781,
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
["Ritual completo"] = {
158202,
173002,
213417,
235035,
298723,
332827,
},
["Disposición vengativa"] = {
158203,
},
["Suministros Lobo Gélido"] = {
158211,
},
["Vinculador de llamas polimorfo"] = {
158214,
},
["Llamada de la montaña"] = {
158215,
158217,
},
["Enviar evento a Drek'Thar"] = {
158222,
},
["De lobos y guerreros"] = {
158228,
},
["De lobos y guerreros: Limpieza"] = {
158229,
},
["Bombas dispersivas"] = {
158240,
158243,
158266,
},
["Lanzar bomba dispersiva"] = {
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
["Cuartel - Guardia - Mantener posición preparada"] = {
158248,
},
["Escena: gallina cohete transporta engrane"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["Comprobar equipo"] = {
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
["Reproducir escena: fin"] = {
158257,
},
["Equipar armadura"] = {
158258,
},
["Pequeabominación"] = {
158261,
},
["Cobarde"] = {
158263,
194958,
253714,
253723,
253873,
259911,
263115,
},
["Preparado"] = {
158264,
203551,
203650,
367965,
367966,
368074,
},
["Aliento de lunaplena"] = {
158267,
158268,
},
["Hechizo para montar"] = {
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
["Bomba dispersiva"] = {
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
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Consumir Elemental"] = {
158276,
158288,
},
["Purificar el alma"] = {
158278,
},
["Ambient Camera Shakes"] = {
158279,
},
["Teatro JR - Utilería - Casa"] = {
158281,
},
["Alma purificada"] = {
158282,
158520,
258121,
},
["Escena: gallina cohete transporta núcleo de llamas carbongélido"] = {
158283,
},
["Teatro JR - Utilería - Árbol"] = {
158284,
},
["Escena: gallina cohete transporta gas condensado de géiser"] = {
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
["Invertir lanzamiento montar rompebestias"] = {
158303,
},
["Ira protectora"] = {
158304,
214464,
242303,
},
["Teatro JR - Humo de chimenea"] = {
158306,
},
["Marcar a elekk cercano"] = {
158308,
},
["Teatro JR - Utilería - Arbusto"] = {
158310,
},
["Fijación suicida"] = {
158311,
158422,
158427,
158451,
},
["Teatro JR - Utilería - Balcón"] = {
158312,
},
["Teatro JR - Hacer utilería gesto de conductor - Hablar"] = {
158313,
},
["Teatro JR - Hacer utilería gesto de conductor - Exclamar"] = {
158314,
},
["Caza oscura"] = {
158315,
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
["Caza oscura: ejecución"] = {
158321,
},
["Expiación gélida"] = {
158324,
},
["Invocar a Owynn Graddock"] = {
158325,
158925,
},
["Engendros agresores"] = {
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
["Madera conseguida"] = {
158329,
},
["Granada desorientadora"] = {
158330,
158470,
158471,
},
["Estallido"] = {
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
468814,
},
["Molestar"] = {
158338,
163408,
178442,
274514,
274515,
1245372,
},
["Balas de salpicadura"] = {
158339,
},
["Alma enloquecida"] = {
158344,
},
["Escudos inutilizados"] = {
158345,
},
["Invocar evento de oleada 001"] = {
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
["Invocar evento de oleada: jefe jinete Rylak"] = {
158354,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Soltar cuerno"] = {
158361,
},
["Equipar lanzalava"] = {
158363,
},
["Invocar espectro"] = {
158368,
198276,
198278,
198279,
318246,
318247,
330789,
330790,
1245796,
1270080,
1285972,
1285973,
},
["Nube de gas"] = {
158369,
238443,
238445,
241804,
},
["Cuerno de caza de Señor del Trueno"] = {
158370,
},
["Disipación temporal"] = {
158379,
},
["Desaparición de batería pulsante"] = {
158383,
158384,
},
["Atadura de hierro"] = {
158388,
158393,
},
["Invocar Atadura de hierro"] = {
158389,
158391,
},
["Muerte instantánea con Atadura de hierro"] = {
158390,
},
["Visual de Atadura de hierro"] = {
158394,
158399,
158400,
},
["Teletransporte a Puerta de las Sombras"] = {
158396,
},
["Cuartel - Guardia - Mantener posición preparada - Arco"] = {
158401,
},
["Puerta de las Sombras cerrada"] = {
158403,
},
["Lanzas Negras"] = {
158404,
},
["Teletransporte de escena de cliente"] = {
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
["Distorsión temporal 2"] = {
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
["El último del rebaño"] = {
158456,
},
["Desesperación abrumadora"] = {
158458,
158460,
343916,
},
["Cosmético de horror del vacío"] = {
158462,
},
["Invoca a Rylak de Señor del Trueno"] = {
158463,
},
["Invocar oleada Rylak 002"] = {
158466,
},
["Invocar oleada Rylak 003"] = {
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
["Rastreando aura"] = {
158475,
159130,
161421,
213409,
299179,
300096,
311285,
414784,
},
["Eliminar aura de Rastrear"] = {
158479,
161424,
},
["Tormenta de viento localizada"] = {
158480,
158481,
158492,
174770,
},
["Evento Orlana completo"] = {
158482,
181993,
},
["Forzar celebración"] = {
158483,
},
["Patata caliente de goblin"] = {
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
["¡Celebrando!"] = {
158487,
},
["Patata caliente de goblin falla"] = {
158489,
158510,
},
["Competencia goblin de físicoculturismo"] = {
158490,
},
["Goblin físicoculturista"] = {
158491,
},
["Machaque prominente"] = {
158493,
158499,
158813,
},
["Embate con brinco"] = {
158502,
158811,
158812,
},
["Emboscador de libélulas"] = {
158511,
},
["Reproducir escena en el lado del cliente: vuelo a Wor'gol"] = {
158513,
},
["Desvanecimiento de espíritu"] = {
158514,
1284151,
},
["Pelota de playa de cuero"] = {
158515,
},
["Ritual de Sombras"] = {
158516,
158517,
158518,
158522,
158524,
164683,
},
["Tajo doble"] = {
158521,
164218,
167198,
},
["Corte vertical al árbol"] = {
158523,
},
["Sorpresa de oso polar"] = {
158525,
158526,
158527,
158529,
158604,
},
["Paliza tóxica"] = {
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
["Los tótems que nos unen: rumor"] = {
158536,
},
["Los tótems que nos unen: aceptar"] = {
158538,
},
["Controlador de mentes (Visual)"] = {
158539,
},
["Dentellada polar"] = {
158541,
},
["Fortaleza - Ataque- Barra de liderazgo (refuerzos) - Horda"] = {
158543,
},
["Marcar draenei"] = {
158544,
},
["Ola de choque devastadora"] = {
158547,
},
["Manos ardientes"] = {
158548,
184703,
221502,
221504,
256705,
260573,
260575,
},
["Encerrado en sombras"] = {
158550,
},
["Escena: gallina cohete de paseo"] = {
158554,
},
["Pelota de playa de cuero versión 2"] = {
158555,
},
["Pelota de playa de cuero versión 3"] = {
158562,
},
["Cuartel Prueba de Leñador - Llevando leña"] = {
158568,
},
["Cosmético: succión Arcana"] = {
158569,
},
["Cuartel - Ataque - Enemigos muertos - Quitar barra de poder"] = {
158577,
},
["Controlador de mentes"] = {
158581,
},
["Vincular Elemental de magma"] = {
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
["Descarga de relámpagos Arcanos"] = {
158592,
},
["Aura temporizadora de Estallido dominante"] = {
158598,
},
["Desplegar torreta"] = {
158599,
159585,
},
["Estallido dominante"] = {
158601,
158602,
},
["Marca del caos"] = {
158605,
158609,
164161,
},
["Chispazo eléctrico"] = {
158606,
171176,
},
["Prueba - Punzada de Larry"] = {
158613,
},
["Agarre con cadena"] = {
158615,
158616,
158618,
},
["Grillete"] = {
158619,
374638,
374655,
388523,
389080,
},
["Fin de intermedio"] = {
158622,
227603,
},
["Cosmético de invocación de horror del vacío"] = {
158627,
},
["Prueba de cuartel - Golpe (anim. de Perforar)"] = {
158629,
},
["¡Madera! [DNT]"] = {
158630,
},
["Revelaciones: volver a reproducir escena"] = {
158633,
},
["Orbes de Caos"] = {
158639,
160447,
178415,
},
["Visual muerte torreta dominador"] = {
158640,
},
["Con escudo"] = {
158641,
369019,
412132,
412133,
412134,
412146,
412147,
412148,
412149,
434394,
},
["Sol amarillo"] = {
158642,
},
["Escena: máquina topo partiendo"] = {
158645,
},
["Montar cadena de carga"] = {
158646,
},
["Disipación Arcana"] = {
158647,
},
["Orbe de Caos"] = {
158648,
},
["Liberar las llamas"] = {
158653,
},
["Elemental atado"] = {
158654,
},
["Hinchazón ácida"] = {
158655,
},
["No estoy lista"] = {
158656,
},
["Arma lanzada"] = {
158661,
},
["Debug - Cuartel - Prueba empujar anuncio"] = {
158663,
},
["Lanza del Líder de guerra"] = {
158667,
},
["Cosmético de esclavo del vacío"] = {
158668,
},
["Invocar Rata guardián"] = {
158670,
},
["Estrella marina parasitaria"] = {
158671,
},
["Invocar Rata guardián 02"] = {
158674,
},
["Varios hechizos - guardianes rata"] = {
158675,
},
["Preludio"] = {
158676,
},
["Garrison - Attack - Stage 2 - Enemies Killed (Send Event)"] = {
158677,
},
["Añadir enemigo muerto"] = {
158678,
},
["Recomenzar"] = {
158679,
237747,
},
["Debug - Cuartel - Evento de ataque - Barra de hechizos"] = {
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
["Varios hechizos - guardianes lobo"] = {
158688,
},
["Feromonas de pez"] = {
158693,
},
["Golpe de Sombra"] = {
158694,
},
["Estallido de ametralladora"] = {
158695,
158696,
},
["Entidad colapsadora"] = {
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
["Olor a sangre"] = {
158712,
158713,
188504,
374030,
},
["Cadenas de las Sombras"] = {
158714,
158721,
},
["Invocar espíritu 001"] = {
158715,
},
["Encantador de Draenor"] = {
158717,
},
["Invocar figuritas de Sombras"] = {
158719,
158854,
},
["Lanzar antorcha (granada)"] = {
158720,
},
["Fin de fase de nave"] = {
158724,
},
["En una barca"] = {
158726,
},
["Invocar estatuilla de Sombras"] = {
158728,
158853,
},
["Destrucción de acorazado"] = {
158730,
178845,
178853,
},
["Aura Corrupción de sangre"] = {
158731,
},
["Se acerca un disturbio temporal"] = {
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
["Peletero de Draenor"] = {
158753,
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
["Iniciar Tesoro congelado"] = {
158767,
},
["Velen cancela Atracción mortal"] = {
158787,
},
["Seguidor: imagen del archimago Vargoth"] = {
158791,
},
["Ofrenda de Gul'dan"] = {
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
["Descarga espectral"] = {
158809,
177287,
},
["Lobo de trineo: cuerda hacia el lado izquierdo"] = {
158814,
},
["Lobo de trineo: cuerda hacia el lado derecho"] = {
158815,
},
["Invocar espíritu 000"] = {
158817,
},
["Invocar a Qiana"] = {
158818,
},
["Visual de muerte de Furia de hielo"] = {
158820,
},
["Visual de quiebre de Bloque de hielo"] = {
158822,
},
["Piedra de hogar radiante"] = {
158825,
171258,
171259,
171324,
171325,
171326,
},
["Visual de comienzo de Bloque de hielo"] = {
158826,
},
["Marcar a Ner'zhul"] = {
158829,
},
["La oscuridad interior"] = {
158830,
158844,
158845,
158846,
},
["Mago marca a Velen"] = {
158832,
},
["Mago marca a Ner'zhul"] = {
158833,
},
["Invocar objetivo de magos en duelo"] = {
158835,
},
["Preparar el escenario final de Pirofrío"] = {
158837,
},
["Cadenas sagradas"] = {
158838,
422244,
},
["Temporal"] = {
158839,
161112,
1229074,
},
["Haz de Ner'zhul"] = {
158840,
},
["Haz de Velen"] = {
158841,
},
["Efecto visual de Piedra de chamán"] = {
158842,
},
["Evento de cuartel"] = {
158843,
},
["Visión aura modificador - Zona de misión - Específica 2"] = {
158847,
159198,
211295,
},
["Visual Owynn/Pausar aura"] = {
158858,
},
["Dirigir al frente"] = {
158869,
158870,
},
["Visual de cinturón multiusos masculino"] = {
158875,
},
["Soplo de golpe crítico"] = {
158877,
158880,
158892,
158907,
},
["Soplo de celeridad"] = {
158878,
158893,
158895,
158908,
},
["Soplo de maestría"] = {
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
["Regalo de golpe crítico"] = {
158884,
158887,
158899,
158914,
},
["Regalo de celeridad"] = {
158885,
158900,
158902,
158915,
},
["Regalo de maestría"] = {
158886,
158901,
158916,
158917,
},
["Destruir parrilla"] = {
158888,
},
["Regalo de versatilidad"] = {
158889,
158903,
158918,
},
["Invocar a Nisha"] = {
158921,
258266,
309503,
},
["Forzar a creador de demonios a montar Haratha"] = {
158922,
},
["Invocar a Manduil"] = {
158930,
},
["Invocar a Elandra"] = {
158932,
},
["Invocar a Cristal"] = {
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
["Veneno golpe de muerte"] = {
158939,
158940,
176072,
},
["Visual de Orlana lanzando"] = {
158941,
},
["Visual de tótem de Borgal activo"] = {
158944,
},
["Premio de logro"] = {
158945,
},
["¡Ningún beneficio para ti!"] = {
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
["Desafío de alcohol del Monstruoso"] = {
158948,
},
["Cuartel - Evento - Ataque - Antorcha - Incendio de construcción"] = {
158949,
},
["Rasgadura abisal"] = {
158952,
158978,
},
["Jadeo de los ancestros"] = {
158956,
159053,
},
["Cola para Aldea Verdemar"] = {
158957,
},
["Cola para Unga Ingoo"] = {
158958,
},
["Cola para Cripta de los Reyes Olvidados"] = {
158959,
},
["Cola para Arena de la Aniquilación"] = {
158960,
},
["Cola para Cervezas y Truenos"] = {
158961,
},
["Cola para Asalto a Zan'vess"] = {
158962,
442479,
442480,
},
["Cola para el Festival de la Cerveza Lunar"] = {
158963,
},
["Cola para la Caída de Theramore"] = {
158964,
442469,
442471,
},
["Cola para Una Daga en la Oscuridad"] = {
158965,
442470,
442472,
},
["Cola para Batalla en Alta Mar"] = {
158966,
442475,
442476,
},
["Cola para Desembarco del León"] = {
158967,
},
["Cola para Punto de Dominio"] = {
158968,
},
["Cola para Templanza"] = {
158969,
442473,
442474,
},
["Cola para Sangre en la Nieve"] = {
158970,
},
["Cola para Corazón Oscuro de Pandaria"] = {
158971,
},
["Cola para Los Secretos de Sima Ígnea"] = {
158972,
},
["Invocar Triturador de hierro no tripulado 001"] = {
158975,
},
["Rondar al mago ogro con bastón"] = {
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
["Invocar a Borgal Puño Fatal"] = {
158980,
},
["Capturar a Gul'dan: portal a Throm'var"] = {
158981,
},
["Mordedura corrosiva"] = {
158982,
205113,
205114,
432549,
},
["Portal Oscuro: toparse"] = {
158983,
},
["Portal Oscuro: atravesar"] = {
158984,
},
["Portal Oscuro: alejarse"] = {
158985,
},
["[DND] Visual de Señora de la guerra Zaela ojo aterrador"] = {
158990,
},
["Capturar a Gul'dan: misión completada - reproducir escena"] = {
158991,
},
["Rechazar pilar de fuego"] = {
158994,
},
["Visual Domo de Gul'dan"] = {
158995,
164512,
},
["Invocar Triturador de hierro no tripulado 002"] = {
158996,
},
["Carga con giro"] = {
158997,
158998,
167508,
167510,
328859,
328860,
},
["Crédito de matanza 002"] = {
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
["Apuntando"] = {
159016,
295281,
413593,
465567,
1216299,
},
["Debug - Cuartel - Empujar necesidad - 1 disparo, buscar agua"] = {
159020,
},
["Escudo de negación"] = {
159026,
},
["Rajadura de cólera"] = {
159035,
},
["Lanzar varios hechizos"] = {
159038,
159039,
},
["Bwu'ja en pie"] = {
159042,
},
["Cola para Heroico: Batalla en Alta Mar"] = {
159047,
442477,
442478,
},
["Cola para Heroico: Corazón Oscuro de Pandaria"] = {
159048,
},
["Cola para Heroico: Los Secretos de Sima Ígnea"] = {
159049,
},
["Cola para Heroico: Sangre en la Nieve"] = {
159050,
},
["Cola para Heroico: Cervezas y Truenos"] = {
159051,
},
["Cola para Heroico: Cripta de los Reyes Olvidados"] = {
159052,
},
["Cinturón multiusos"] = {
159057,
},
["Imagen de cinturón multiusos femenino"] = {
159058,
},
["Cuartel - Evento - Evento aleatorio, fase 2"] = {
159059,
},
["Bwu'ja"] = {
159060,
},
["Vid enredadora"] = {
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
["Invocar a cazadora de las sombras Bwu'ja (En busca de la verdad)"] = {
159067,
},
["Desechos de pellejo de animal crudo"] = {
159069,
},
["Activador de Kargath"] = {
159070,
159073,
},
["Fortaleza - Evento - Despejar estados de mundo de evento aleatorios"] = {
159071,
},
["Cosmético de crecimiento corrupto"] = {
159072,
},
["Campo de arañas"] = {
159076,
159181,
},
["Cuartel - Evento - Ataque - Colocar bomba"] = {
159077,
},
["Selector de disparo"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["Ladrido de hierro"] = {
159089,
195041,
},
["Cargas incendiarias."] = {
159090,
},
["Disparos de mortero"] = {
159092,
},
["Cargas de napalm"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
165942,
167079,
180047,
303973,
425743,
427101,
468738,
},
["Escudo terráneo"] = {
159096,
294282,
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
["Resonación sónica"] = {
159114,
},
["Lomoácido"] = {
159118,
},
["Pozas de lomoácido"] = {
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
["Giro de la sombra"] = {
159145,
},
["Void Idle Cosmetic 01"] = {
159146,
},
["Mochila cohete"] = {
159147,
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
["Caza"] = {
159153,
1245050,
1245054,
1252457,
1253219,
},
["Deflagración sangrienta (Sin color en vértice)"] = {
159155,
},
["Ciclón Arcano"] = {
159157,
159162,
159163,
167003,
167004,
167005,
},
["Fase de transición Caída segura"] = {
159160,
161359,
},
["Rylak sangriento"] = {
159161,
},
["Maestría: Tenacidad primigenia"] = {
159164,
},
["Desarmar explosivos"] = {
159168,
159174,
},
["Musgo trepador"] = {
159169,
163347,
163590,
164125,
164637,
165494,
165495,
173229,
173272,
173274,
},
["¡A cenar!"] = {
159170,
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
["Fortaleza - Evento - Ataque - Ícono de bajo ataque"] = {
159189,
},
["Remendejo"] = {
159190,
},
["Invocar Rexxar Invocación 001"] = {
159191,
},
["Khadgar se transforma"] = {
159196,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Agarre de alma"] = {
159201,
258113,
258119,
319298,
1290604,
1290609,
1290610,
1293213,
1295090,
1295091,
1295093,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["Camorra del monstruo"] = {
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
["Gesto Lanzar bombas de escoria"] = {
159223,
},
["Remover Escudo de negación"] = {
159229,
},
["Osa Mayor"] = {
159233,
},
["Marca del Señor del Trueno"] = {
159234,
159235,
159243,
},
["Marca de la Mano Destrozada"] = {
159236,
159239,
},
["Portal del Giro de la sombra"] = {
159237,
},
["Sangrado destrozado"] = {
159238,
},
["Estilo del defensor"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Engendro de reflejo exacto"] = {
159246,
159247,
160386,
260826,
},
["Champiñón rejuvenecedor"] = {
159253,
177820,
},
["Púa de Ganahma"] = {
159254,
166322,
},
["Runa de los rompevileza"] = {
159255,
159279,
},
["Cuerno de Kairozdormu"] = {
159256,
159281,
},
["Portal Oscuro: libertad de Gul'dan"] = {
159260,
},
["Marcar a Kargath"] = {
159261,
170228,
},
["Giro de hoja de hielo"] = {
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
["Invocar familiar"] = {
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
["Corrupción frío profundo"] = {
159276,
},
["Invocar Rexxar Invocación 002"] = {
159277,
},
["Speak with Ariok Credit"] = {
159278,
},
["Champiñón viviente"] = {
159280,
160022,
},
["Anticongelante"] = {
159284,
159346,
159349,
},
["Deshielo"] = {
159285,
159347,
159348,
},
["Trabazón terráneo"] = {
159287,
160398,
160402,
236023,
354900,
354901,
354907,
409724,
410836,
},
["Esporas vivientes"] = {
159291,
159463,
324824,
},
["Esporas rejuvenecedoras."] = {
159292,
159426,
},
["Restos pequeños"] = {
159296,
},
["Champiñómetro"] = {
159299,
},
["Llena el champiñómetro"] = {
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
["Invocar gran rylak final"] = {
159312,
},
["Selector de separación"] = {
159321,
},
["Explosión escalofriante"] = {
159322,
337049,
337053,
371976,
},
["Crédito de Qiana/Olin"] = {
159324,
},
["Marchito"] = {
159327,
160399,
163113,
163122,
163124,
},
["Cancelación incendiaria"] = {
159331,
},
["Rexxar lanza un goblin"] = {
159351,
},
["Hacha trovaescarcha ligada al hielo"] = {
159354,
},
["Llamado de munición inestable"] = {
159355,
},
["Forjar llamas"] = {
159364,
159368,
338157,
},
["Dialog Trigger"] = {
159369,
},
["Muerte de Urukag"] = {
159371,
},
["Combate prolongado"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["Mecánica de combate avanzada"] = {
159388,
},
["Mecánicas de control"] = {
159389,
166313,
},
["Tiempos de reutilización"] = {
159390,
166314,
},
["Desenvuelve"] = {
159397,
159398,
159399,
159400,
171165,
},
["Carga de súplex incapacitante"] = {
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
["Rompecombos: Deflagración de chi"] = {
159407,
},
["Brebaje vapuleador"] = {
159410,
159412,
159413,
159414,
},
["Canasta de fruta"] = {
159411,
},
["Canasta draenei"] = {
159420,
},
["Sudario de Gul'dan"] = {
159435,
164322,
},
["Invocar chamán sangrante"] = {
159440,
},
["Atacando el altar"] = {
159446,
},
["Revisar ritualista sangriento"] = {
159447,
},
["Arrastrar cadáver"] = {
159451,
},
["Saco de hierbas de Draenor (TEMP)"] = {
159466,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Tiempos de habilidad"] = {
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
["Fingir muerte permanente (NO aturde, imposible de rastrear, inmune)"] = {
159474,
188885,
193048,
193842,
294598,
413028,
1272763,
},
["Pieza de corazón corrupto"] = {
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
["Crédito del puente"] = {
159491,
},
["Mano Destrozada: Correr a la cueva"] = {
159506,
},
["Sombraluna: Correr a la cantera"] = {
159507,
},
["Roca Negra: Correr al tanque"] = {
159508,
},
["Grommash: Correr al bote"] = {
159509,
},
["Movimiento rodante"] = {
159511,
},
["Relámpago del vacío"] = {
159514,
159695,
159696,
159698,
160717,
},
["Asalto acelerado"] = {
159515,
},
["¡Piroexplosión!"] = {
159517,
},
["Cadena - Rylak sedado"] = {
159530,
},
["Horror de otro mundo"] = {
159532,
},
["Invocar lobo fantasmal"] = {
159533,
310855,
310868,
},
["Regalo de Yu'lon"] = {
159534,
232879,
},
["Monta el viento"] = {
159535,
201372,
201376,
201381,
201394,
201435,
201447,
390586,
390783,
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
["Llamado de cuerno de Rexxar"] = {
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
["Llamado de Rexxar"] = {
159574,
},
["Invocar a Haratha"] = {
159577,
},
["Retirar Haratha"] = {
159578,
},
["Zanahoria loca"] = {
159581,
},
["Costo de recurso"] = {
159591,
},
["Invocar lobo hambriento 001"] = {
159600,
},
["Corral de Nagrand"] = {
159604,
},
["Corral de Nagrand - Remover"] = {
159605,
},
["Jugo de sapo"] = {
159619,
161544,
},
["Seguidor: Mulverick"] = {
159622,
},
["Hambre insaciable"] = {
159631,
159632,
159700,
183942,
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
412695,
412697,
412699,
412762,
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
["Manada cazadora"] = {
159639,
159641,
286001,
286007,
},
["Criatura invisible"] = {
159645,
},
["Volver a la paz"] = {
159654,
159737,
},
["Cajón de comida de Brotoculus"] = {
159664,
},
["Escena de prisionero armado"] = {
159668,
161978,
},
["Marca de Grito de guerra"] = {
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
["Marca de Roca Negra"] = {
159674,
159679,
159685,
},
["Crédito de prisionero armado"] = {
159699,
},
["Selector de objetivo del Pilar de fuego"] = {
159705,
159712,
},
["Pilar de fuego activado"] = {
159706,
},
["Pilar de fuego asesinado"] = {
159717,
},
["¡Los cachorros están libres!"] = {
159718,
161651,
},
["Escamas de piedra"] = {
159733,
},
["Retirar lobo fantasmal"] = {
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
["Descarga de fragmentos"] = {
159769,
159775,
159921,
},
["Embate de hostigador"] = {
159770,
},
["Fase de aura de Bazwix"] = {
159771,
},
["Aura de Torrente del Vacío"] = {
159774,
},
["Velocidad de hostigador"] = {
159780,
},
["Furia del hierro"] = {
159782,
},
["Escudo de león"] = {
159783,
},
["Invocar montura de ánima de Rexxar 001"] = {
159785,
},
["Piel de magma"] = {
159786,
159788,
160124,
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
["Marcha férrea"] = {
159847,
159857,
},
["Ayuda de Lobo Gélido"] = {
159890,
159891,
159994,
},
["Camino del Machacasangre"] = {
159895,
},
["Camino de la Proa de hierro"] = {
159896,
},
["Camino del Vigilante"] = {
159897,
},
["Camino de los Cielos"] = {
159898,
},
["Camino de la Media Luna"] = {
159899,
},
["Camino del Riel oscuro"] = {
159900,
},
["Camino del Verdeante"] = {
159901,
},
["Camino de la Montaña ardiente"] = {
159902,
},
["Aluvión congelado"] = {
159904,
},
["Campaña del Señor de la Guerra"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Golpe de la Marcha de Hierro"] = {
159922,
},
["Tiempos de habilidad fijados"] = {
159933,
},
["Mordisco letal"] = {
159936,
362413,
},
["Fauceácida"] = {
159939,
},
["Aceptar la misión \"Reduciendo la marea oscura\""] = {
159941,
},
["Ring of Fire Scene"] = {
159942,
},
["Guía de Asha"] = {
159943,
},
["Defensa de la Marcha de Hierro"] = {
159944,
},
["Lanzamiento de cadena"] = {
159947,
159948,
159995,
160061,
160062,
},
["Disparo de la Marcha de Hierro"] = {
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
["Mapa de tesoro: Cresta Pirofrío"] = {
159960,
},
["Estandartes de batalla Marcha de Hierro"] = {
159962,
},
["Destino de la Marcha de Hierro"] = {
159963,
},
["Fuego con humo"] = {
159965,
460537,
},
["Bomba de la Marcha de Hierro"] = {
159967,
},
["Bomba de Fuego vil"] = {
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
["Selección de Armería/Torre de mago"] = {
159975,
160028,
176503,
176587,
},
["Calabaza premiada"] = {
159978,
},
["Calabaza tocada por el vacío"] = {
159979,
},
["Puesto de avanzada de la armería"] = {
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
["Puesto de avanzada de la Torre del Mago"] = {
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
["Haz de relámpago - El gran rylak"] = {
159991,
},
["Crédito del Anillo de fuego"] = {
159993,
},
["Esporas infectantes"] = {
159996,
163242,
},
["Sanar banda base de Ed Piper"] = {
159998,
},
["Antorcha de la Marcha de Hierro"] = {
160000,
160001,
},
["Invocar taxi final de ánima"] = {
160005,
},
["Arma en llamas"] = {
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
["Mordedura truculenta"] = {
160018,
234669,
242114,
},
["Invocar Champiñón rejuvenecedor"] = {
160021,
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
["Agilidad primitiva"] = {
160044,
},
["Armadura pétrea"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["Olisqueando adversarios"] = {
160056,
},
["Mordedura de lobo"] = {
160059,
},
["Picadura letal"] = {
160060,
},
["Caparazón sólido"] = {
160063,
},
["Disparo de espora"] = {
160064,
160180,
160254,
173241,
173244,
178696,
178697,
178698,
},
["Plantar mina terrestre"] = {
160068,
},
["Mina terrestre de la Marcha de Hierro"] = {
160071,
},
["Lanza trituradora"] = {
160079,
},
["Detectando vida"] = {
160081,
},
["Rayo del Vacío"] = {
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
1242157,
1249001,
1249003,
},
["Seguidor: Acechagronns Rokas"] = {
160086,
},
["Fragmento de salva"] = {
160087,
160088,
160228,
},
["Flores elegidas"] = {
160091,
},
["Tajo desgarrador"] = {
160092,
166185,
272106,
369408,
388377,
390194,
396641,
418624,
1233587,
1290138,
},
["Flores misteriosas"] = {
160093,
},
["Rastreador de hombre sigiloso"] = {
160094,
},
["Lanzar bola de cañón"] = {
160095,
},
["Seguidor: Lokra"] = {
160096,
},
["Golpe apaleador"] = {
160102,
258155,
},
["Estatua de ogro"] = {
160105,
},
["Elekk de combate"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["Caparazón de madre de linaje"] = {
160110,
},
["Toque llameante"] = {
160111,
160112,
160354,
},
["Giro voraz"] = {
160113,
160114,
160116,
160125,
160126,
},
["Crédito de Ve por la colina"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["Gradas de la arena"] = {
160118,
},
["Aliento desolador"] = {
160119,
},
["Forjar bengala"] = {
160120,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["Tripacarnosa necesita huesos: arroja huesos a la olla para cocinar"] = {
160122,
},
["Test crecimiento"] = {
160123,
},
["Stamping Presses Animation Trigger"] = {
160127,
},
["¡Madera! (JP3)"] = {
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
["Grímpola de la Marcha de Hierro"] = {
160145,
},
["Shredder Visual"] = {
160146,
},
["Invocar trituradora"] = {
160148,
165933,
165945,
178184,
},
["Distorsión electrostática"] = {
160151,
160152,
173000,
173015,
},
["Cohetes locos"] = {
160153,
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Montar vehículo - Rango infinito"] = {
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
},
["Llamar enjambre"] = {
160172,
160173,
},
["Puerta explosiva"] = {
160174,
},
["Attract Ooze"] = {
160176,
},
["Invoca equipo de morteros enano"] = {
160178,
},
["Misil"] = {
160183,
166803,
167244,
247577,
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
["Deflagración secundaria"] = {
160185,
},
["Invoca mortero enano"] = {
160186,
},
["Armadura de poder"] = {
160188,
},
["Anulación manual"] = {
160189,
},
["Tanque Telaari"] = {
160192,
},
["Portal Ley"] = {
160196,
171600,
171602,
},
["Minas después"] = {
160202,
160270,
},
["Colócate en todas las fases"] = {
160207,
1234135,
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
["Invocar oteador rangari"] = {
160217,
160220,
},
["Tajo venenoso"] = {
160219,
432142,
1303443,
1308546,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Bloody Strikes Trigger"] = {
160223,
},
["Deflagración de artefacto"] = {
160224,
},
["Carrera Ley"] = {
160230,
160234,
},
["Tiempo de reutilización del demoledor Wor'var"] = {
160232,
},
["Tiempo de reutilización del tanque Telaari"] = {
160238,
},
["Máquina de asedio Telaari"] = {
160240,
},
["Demoledor Wor'var"] = {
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
272895,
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
219033,
219034,
219035,
219037,
256144,
292344,
339578,
465237,
465240,
1236822,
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
["Capa de mercurio"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["Ola de choque congelada"] = {
160290,
},
["Capa de hierro escarchado"] = {
160291,
},
["Rastro ácido"] = {
160293,
160294,
160295,
174938,
174958,
},
["Hojas gélidas"] = {
160296,
},
["Llamar al golpe de artillería"] = {
160297,
160300,
162333,
},
["Cosmetic Shaz'gul Void Portal"] = {
160301,
160302,
},
["Invocar Portal del Vacío de Shaz'gul - Atracador"] = {
160304,
},
["Invocar Portal del Vacío de Shaz'gul - Hacha del Vacío"] = {
160307,
},
["Invocar Portal del Vacío de Shaz'gul - Ritualista"] = {
160308,
},
["Un tratado sobre minería en Draenor"] = {
160315,
},
["Un compendio de las hierbas de Draenor"] = {
160319,
},
["Una guía para desollar en Draenor"] = {
160321,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["Garras envenenadas"] = {
160323,
160325,
260018,
465882,
},
["Replicar"] = {
160324,
160341,
178406,
178407,
},
["Guía de pesca para Draenor"] = {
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
["Cosechando"] = {
160333,
213393,
246731,
252179,
252180,
298985,
334828,
334855,
334857,
},
["Golpe de salto"] = {
160334,
160335,
},
["Vórtice Arcano"] = {
160338,
163321,
172638,
172639,
221284,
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
1303448,
1303450,
1316768,
},
["Esquivaste un tren en movimiento"] = {
160350,
},
["Summon Rune Visual"] = {
160351,
},
["Amanita ardiente"] = {
160355,
},
["Prisionero Tanaan: encadenar al lado izquierdo"] = {
160356,
},
["Prisionero Tanaan: encadenar al lado derecho"] = {
160357,
},
["Introducción a la cocina de Draenor"] = {
160360,
},
["Lactarius Elevador"] = {
160361,
160362,
},
["Mordedura al rostro"] = {
160364,
},
["Derrumbe petrificado"] = {
160365,
},
["Invocar mago de guerra"] = {
160366,
},
["Pulso impactante"] = {
160367,
178418,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["Robo de vitalidad"] = {
160372,
},
["Susurros irritantes"] = {
160378,
222046,
222050,
222052,
},
["Nuke invisible"] = {
160380,
165472,
},
["Escarcha Cinérea"] = {
160383,
},
["Viento podrido"] = {
160384,
},
["Nuda Sagaz"] = {
160385,
},
["Escudo de venganza"] = {
160387,
184662,
184689,
1261562,
},
["Prisionero Tanaan: encadenar al lado derecho, Muerte"] = {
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
["Cosmetic - Ancient On Fire"] = {
160397,
},
["Cosmetic - Ancient Defeated"] = {
160401,
},
["Pico de hacha mecánico"] = {
160403,
162209,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
160405,
},
["Retroalimentación elemental"] = {
160408,
160409,
160410,
},
["Ola de choque sísmica"] = {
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
["Invocar a Baros Alexston"] = {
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
["Machaque mental"] = {
160423,
},
["Mente lúcida"] = {
160424,
160678,
},
["Estallido desvaneciente"] = {
160428,
336257,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["Calmando"] = {
160430,
248951,
262239,
268299,
280299,
281874,
291331,
333338,
360517,
369724,
401104,
410979,
439542,
446143,
467140,
470325,
470327,
470331,
470332,
1233868,
},
["Reflejos ardientes"] = {
160433,
},
["Embate cinélido"] = {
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
["Arma invisible"] = {
160440,
},
["Test - Give Sword"] = {
160441,
},
["Embate de viento putrefacto"] = {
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
["Vientos de la nada"] = {
160452,
},
["Embate corrosivo"] = {
160457,
},
["Embate marchitante"] = {
160462,
},
["Lleno y con sueño"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["Seguidor 001"] = {
160471,
},
["Flagelo ardiente"] = {
160473,
233228,
},
["Vehículo Nagrand: Botín de cadáveres"] = {
160482,
},
["Vehículo Nagrand: Abrir objetos"] = {
160483,
},
["Porrazo abrasador"] = {
160484,
160485,
160487,
},
["Missile Swarm Test"] = {
160486,
},
["Muerte Colmiterror"] = {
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
["Oscuridad invasora"] = {
160510,
436704,
},
["Hechizo"] = {
160511,
209580,
311916,
},
["TEST - Lava Bomb"] = {
160512,
},
["Gloriosos gudis glaseados con gloria"] = {
160514,
},
["Salto de sombra"] = {
160516,
160517,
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
["Furia intrépida"] = {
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
["Forcecast Summon Savage Shark"] = {
160579,
},
["Abrazo de la esperanza"] = {
160580,
160583,
},
["Esquivado estampador"] = {
160582,
},
["Juicio de esperanza"] = {
160584,
},
["TEST - Fire Vortex"] = {
160585,
},
["TEST - Fire Vortex Impact"] = {
160586,
},
["Generic Bunny - PRK"] = {
160589,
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
["Mano Destrozada: Correr a la colina"] = {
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
["Canal de sacerdote de la Garra"] = {
160605,
},
["Hechizo muñeco - Aceptar clavar la bandera"] = {
160611,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Forma de sombra del sacerdote de la Garra"] = {
160636,
},
["Llamas inestables"] = {
160639,
279899,
279900,
279902,
401394,
},
["Dis mula una jaula"] = {
160640,
174083,
},
["TEST - Fire Jet Pop"] = {
160643,
},
["Dis mula un árbol"] = {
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
["Dis mula dos cabezas"] = {
160653,
},
["Arma de asedio Auchenai"] = {
160655,
},
["Invocar leñadores de la Horda"] = {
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
["Rugido sacudemuros"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
},
["Crédito de pelea empezada"] = {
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
["Ola del Vacío profano"] = {
160673,
},
["Vacío profano"] = {
160675,
},
["Canalización del Vacío"] = {
160677,
167217,
207512,
207866,
207873,
236616,
241896,
244806,
245344,
274285,
276941,
287009,
299214,
305531,
310255,
313454,
417495,
447099,
448586,
1226122,
},
["Botas humeantes"] = {
160688,
},
["Revientacráneos"] = {
160690,
211810,
300296,
369790,
369791,
369792,
1280158,
},
["Cajón de brillo"] = {
160691,
},
["Devorar elementos"] = {
160694,
177951,
259999,
},
["Laser Aeluun"] = {
160699,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["Caparazones de mortero de Roca Negra"] = {
160702,
},
["Granadas Roca Negra"] = {
160703,
160997,
},
["Proyectil buscador"] = {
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
["Carga rúnica"] = {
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
192548,
208230,
216421,
216423,
219711,
255239,
263235,
263236,
263295,
263803,
280426,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308610,
1308698,
},
["Alcohol excepcional"] = {
160748,
},
["El poderío de los Grito de Guerra: Derribo en el lado del cliente."] = {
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
["The Might of the Warsong: Quest Accept - Play Scene"] = {
160770,
},
["Crédito Ankova"] = {
160774,
},
["Gazlowe Kill Credit"] = {
160775,
},
["Cielos oscuros seleccionados"] = {
160785,
},
["Cuaderno de bitácora."] = {
160787,
},
["Encargado de la moneda de Ashran"] = {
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
["Iniciar pelea de gladiador"] = {
160805,
160806,
160807,
160808,
160809,
},
["Entrenando"] = {
160810,
},
["Apertura Sombraluna"] = {
160811,
},
["Lanzar antorcha (Artillería)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Corrosión rápida"] = {
160818,
},
["Objeto - Ataques Proc Golpe crítico"] = {
160819,
165838,
},
["Olin combate Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["Llama a Dentosangre"] = {
160822,
},
["Llamar a Limpiahuesos"] = {
160824,
},
["Sanar jugador"] = {
160825,
},
["Invocar a elekk de Karabor (camina hacia la fortaleza)"] = {
160834,
},
["Forzar a Creador de demonios a montar Elekk"] = {
160837,
},
["Summon Currency Area Trigger"] = {
160842,
},
["Crédito runa cerrada"] = {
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
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Fortaleza - Ataque - Limpieza de ataque"] = {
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
["Invocar intendente objetivo"] = {
160891,
},
["Invocar Nazgrel"] = {
160892,
},
["Arroja cadena derriba PNJ"] = {
160904,
},
["Energía de K'ara"] = {
160909,
},
["Depositar madera"] = {
160910,
160926,
},
["Palabra divina: Barrera"] = {
160912,
160993,
},
["Girocóptero de Thaelin"] = {
160913,
160975,
},
["Festín marino"] = {
160914,
173979,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 01"] = {
160919,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 01"] = {
160920,
},
["Una decisión que tomar: Decisión - Establos/Taller - Alianza"] = {
160921,
},
["Entrega de monedas de la Alianza Ashran"] = {
160922,
},
["Operación: Fiesta sorpresa: Mini-Deflagración de girocóptero"] = {
160923,
},
["Play Scene: End Camera"] = {
160931,
},
["Cancelar clima (tempestad, tormenta de nieve)"] = {
160934,
},
["Energía de K'aara"] = {
160936,
},
["Despawn All Summons (Garrison Intro Only)"] = {
160938,
},
["Muerte de jugador dramática"] = {
160939,
},
["Operación: Fiesta sorpresa: Girocóptero de Thaelin se estrella"] = {
160940,
},
["Seguidor: Dagg"] = {
160946,
},
["Seguidor: Qiana Umbraluna"] = {
160947,
},
["El Alto horno"] = {
160950,
},
["Seguidor: Olin Pellejocre"] = {
160951,
},
["Escudo de Yrel"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Suculento filete de elekk"] = {
160958,
},
["Jamón de Roca Negra"] = {
160962,
},
["Morteros Roca Negra"] = {
160965,
},
["Talbuk salteado"] = {
160966,
},
["Bestia del río estofada"] = {
160968,
},
["Crepas de rylak"] = {
160969,
},
["Rastreador de la salud del jugador - MRN"] = {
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
["Ladrón de huevo"] = {
160977,
161770,
},
["Tragona a la parrilla"] = {
160978,
},
["Estofado de esturión"] = {
160979,
},
["Pasteles de durmiente gordo"] = {
160981,
},
["Calamares picantes"] = {
160982,
},
["Sopa de pez vagador"] = {
160983,
},
["Platillo de mar y tierra de Talador"] = {
160984,
},
["Barbacoa de Roca Negra"] = {
160986,
},
["Estofado gélido"] = {
160987,
},
["Sorpresa de durmiente"] = {
160989,
},
["Centinelas Arcanos"] = {
160990,
},
["¡Desafío!"] = {
160991,
192120,
192121,
},
["Contendiente de arena"] = {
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
},
["Crepas de calamares"] = {
160999,
},
["Sopa de pescado de Gorgrond"] = {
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
["Ilusión de la Alianza"] = {
161008,
},
["Monta torreta"] = {
161012,
165324,
},
["Ilusión de la Horda"] = {
161013,
},
["Mo'mor Might Know: Rappelling Rope - Down"] = {
161016,
},
["Mo'mor quizás sepa: haz de cuerda de rappel"] = {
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
["Atado por la sangre"] = {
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
["Crédito de Maladaar/Liadrin"] = {
161066,
},
["Los Otros: Invocar a cuidadora Felaani"] = {
161067,
},
["Los Otros: Invocar a Isel"] = {
161068,
},
["Acechador de puerta explosiva"] = {
161070,
},
["Play Scene: End Orcs"] = {
161071,
},
["Animus frenética"] = {
161072,
193804,
},
["Aura de invocación de la Alianza"] = {
161074,
},
["Maladaar Summon Aura"] = {
161075,
},
["[INTERNO] - Destruir cajón de suministros"] = {
161076,
},
["Crédito Escolta de cueva"] = {
161078,
},
["Swirling Vortex Restriction Aura"] = {
161079,
},
["Operación: Cabeza de Flecha Justa - Flecha Rangari, invocar controlador"] = {
161081,
},
["Operation: Just Arrowhead - Summon Rangari Arrow Bunny"] = {
161082,
},
["Operación: Cabeza de Flecha Justa - Flecha Rangari disparo mortal 01"] = {
161083,
},
["Operación: Cabeza de Flecha Justa - Flecha Rangari disparo mortal 02"] = {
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
["Agresión incontrolable"] = {
161092,
},
["Sujetando un cubo"] = {
161095,
},
["Fisura arcana"] = {
161096,
388537,
388545,
388546,
388547,
388651,
388653,
454314,
},
["Llamar Al Más Allá"] = {
161097,
161098,
},
["Manifestación inestable"] = {
161099,
},
["Sifón Arcano"] = {
161101,
},
["Crédito de escolta de Yrel"] = {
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
["Colmillo perforante"] = {
161117,
},
["Limpiar gradas de arena"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["Miedo de señalamiento vil"] = {
161122,
161124,
161134,
161137,
161139,
161416,
161429,
},
["Misión - Puerto de Puño de Hierro - Peón portando cajón de suministros"] = {
161125,
},
["Misión - Puerto de Puño de Hierro - Peón suelta cajón de suministros"] = {
161126,
},
["Los Otros: Invocar a Hansel Manospesadas"] = {
161127,
},
["Pez sable curvado pequeño"] = {
161131,
},
["Elixir de claridad"] = {
161135,
},
["Destruir elixir de divinidad"] = {
161136,
},
["Maladaar e Yrel se alejan"] = {
161140,
161183,
},
["Play Scene: Epilogue"] = {
161144,
},
["Mantiene variación 1 (Paquete Anim de prioridad media)"] = {
161149,
},
["Puertas Hanz y Franz, Abrir y bucle abierto"] = {
161155,
},
["Cerdi Topetazo"] = {
161158,
},
["Munición Roca Negra"] = {
161159,
167709,
167716,
167721,
462036,
},
["Cargar descubridor"] = {
161160,
},
["Invocar a Olin"] = {
161166,
},
["Invocar a Liadrin"] = {
161167,
},
["Aura de invocación de la Horda"] = {
161168,
},
["Liadrin Summon Aura"] = {
161169,
},
["Shields Down!: Arkonite Shield - Play Scene"] = {
161171,
},
["¡Escudos abajo!: Aceptar misión 01"] = {
161185,
},
["¡Escudos abajo!: Aceptar misión 02"] = {
161186,
},
["¡Escudos abajo!: Aceptar misión 03"] = {
161190,
},
["Carga de céfiro"] = {
161191,
161193,
161357,
161428,
161439,
},
["Invocar a Timothy Leens (Completar: Amenaza en la mina)"] = {
161194,
},
["Missile Test"] = {
161195,
},
["Hora de alimentar"] = {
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
["Prisioneros Saberon - Hechizo de interacción"] = {
161201,
},
["Aluvión triturador"] = {
161206,
},
["Suero de Sangrevil"] = {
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
189860,
218596,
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
["Encantamiento de fortaleza"] = {
161211,
},
["Invocar minero 001"] = {
161213,
},
["Invocar minero 002"] = {
161214,
},
["Invocar minero 003"] = {
161215,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Palabra divina: Efecto de barrera"] = {
161217,
},
["Deflagración de carne magullada 01"] = {
161219,
},
["Deflagración de carne magullada 02"] = {
161221,
},
["Pez sable curvado"] = {
161225,
},
["Pez sable curvado enorme"] = {
161226,
},
["Deflagración de carne magullada 03"] = {
161227,
},
["Invocar a Hedontrón"] = {
161228,
161285,
},
["Vagador sin quijada pequeño"] = {
161230,
},
["Esturión ciego de lago pequeño"] = {
161231,
},
["Durmiente gordo pequeño"] = {
161232,
},
["Amonita de fuego pequeña"] = {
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
["Escorpión marino pequeño"] = {
161237,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["Anguila tragona abisal pequeña"] = {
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
["Área 5"] = {
161248,
},
["Área 6"] = {
161249,
},
["Marca de anulación"] = {
161252,
172886,
},
["Asalto primigenio"] = {
161256,
171422,
},
["Pez colátigo de Aguasnegras pequeño"] = {
161261,
},
["Acechador Aliento de llamas"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["Pez colátigo de Aguasnegras"] = {
161266,
},
["Anguila tragona abisal"] = {
161267,
},
["Escorpión marino"] = {
161269,
},
["Amonita de fuego"] = {
161270,
},
["Esturión ciego de lago"] = {
161272,
},
["Durmiente gordo"] = {
161273,
},
["Vagador sin quijada"] = {
161274,
},
["Pez colátigo de Aguasnegras enorme"] = {
161275,
},
["Anguila tragona abisal enorme"] = {
161276,
},
["Escorpión marino enorme"] = {
161277,
},
["Amonita de fuego enorme"] = {
161279,
},
["Invocar a Bazwix"] = {
161280,
161432,
},
["Esturión ciego de lago enorme"] = {
161281,
},
["Durmiente gordo enorme"] = {
161283,
},
["Vagador sin quijada enorme"] = {
161284,
},
["Cayendo del Riel siniestro"] = {
161289,
178486,
},
["Llama de Alatemible"] = {
161291,
},
["Determinación de Falla"] = {
161292,
},
["Ira de Machacahierro"] = {
161293,
},
["Presteza de Colmillo Cruel"] = {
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
["Flema mucosa"] = {
161315,
161316,
161317,
161319,
161321,
161322,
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
["Ciclón arcano"] = {
161335,
162343,
},
["Flema fértil"] = {
161336,
161342,
161344,
},
["Ir al segundo piso."] = {
161347,
},
["Ir al tercer piso."] = {
161348,
},
["Pulverizador de Naturaleza"] = {
161349,
161350,
},
["Jaula de Morketh abierta"] = {
161352,
},
["[TEMP]"] = {
161360,
},
["Seguidor: Lantresor del Filo"] = {
161361,
},
["Fortaleza - Ataque - Barra de liderazgo (refuerzos) - Alianza"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["Mordido"] = {
161379,
},
["Bonificación de armadura"] = {
161393,
},
["Bonificación de armadura %"] = {
161394,
},
["Genérico - Engendro Alfa (50%)"] = {
161396,
},
["Arma de fuego S.N.U.R.F."] = {
161398,
},
["Intercambio"] = {
161399,
},
["Crear plano de la fortaleza - Alquimia, Nivel 1"] = {
161400,
},
["Plano de la fortaleza - Herrería, Nivel 1"] = {
161401,
},
["Plano de la fortaleza - Joyería, Nivel 1"] = {
161402,
},
["Plano de la fortaleza - Inscripción, Nivel 1"] = {
161403,
},
["Plano de la fortaleza - Sastrería, Nivel 1"] = {
161404,
},
["Plano de la fortaleza - Encantamiento, Nivel 1"] = {
161405,
},
["Plano de la fortaleza - Peletería, Nivel 1"] = {
161407,
},
["Crear Plano de la fortaleza - Obras de ingeniería, Nivel 1"] = {
161408,
},
["Descubrimiento del área Arnokk"] = {
161410,
},
["Expulsar magia: Escarcha"] = {
161411,
172747,
172813,
177709,
},
["Fortaleza - Choza de pesca - Crear envío de pez"] = {
161412,
},
["Joyatrón 5000"] = {
161414,
162218,
},
["Que comience la pelea"] = {
161415,
161426,
},
["Inmunidad ogra"] = {
161417,
},
["Enseñar nodo taxi: Wor'gol"] = {
161419,
},
["Invocar a Morketh"] = {
161420,
162188,
162189,
162192,
162331,
},
["En la Fosa"] = {
161423,
178129,
},
["Tubérculo de estrellacoria"] = {
161427,
161495,
},
["No Mirror Image Test"] = {
161434,
},
["Crear Borraja prístina"] = {
161435,
},
["Beneficio periódico Flema de veneno"] = {
161436,
},
["Misión: Patrulla Pirofrío"] = {
161438,
},
["Ilusión de Sombraluna"] = {
161440,
},
["Hechizo de esbirro proc"] = {
161441,
163410,
},
["Cancelar hechizo de esbirro proc"] = {
161442,
163411,
},
["Flema reflejante"] = {
161443,
161444,
161451,
161453,
161462,
},
["Baba marchitadora"] = {
161445,
},
["Test for Jon"] = {
161454,
},
["<Plantilla de Recetas>"] = {
161455,
},
["Esbirro IA eliminar objetivo"] = {
161456,
},
["Babosa reflejante"] = {
161465,
161466,
161467,
161468,
161470,
},
["Moco reflejante"] = {
161471,
161472,
161473,
161475,
161476,
161478,
},
["Recompensa a ciegas"] = {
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
["Inestabilidad reflejante"] = {
161480,
161481,
161482,
161483,
161485,
},
["Defensor ferviente"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["Semilla reflejante"] = {
161503,
161504,
161505,
161507,
},
["Aliento chorreante"] = {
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
["Eje"] = {
161514,
161516,
},
["Aliento separador"] = {
161517,
161519,
161520,
},
["Aliento rastreador"] = {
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
278470,
},
["Dejar torreta"] = {
161529,
},
["Espora volátil"] = {
161532,
},
["Teletransporte limpiar fosa de tigre"] = {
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
["Invocar a Nadur"] = {
161546,
},
["Elixir boca de dragón"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["Pluma punteada"] = {
161556,
},
["Energía difusa"] = {
161558,
161588,
161589,
},
["Marcar peón"] = {
161566,
251480,
267591,
267650,
267674,
},
["Aliento cargado"] = {
161569,
161572,
162239,
162254,
},
["Marcar campesino"] = {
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
["Atracador del vacío"] = {
161590,
},
["Espora engendro"] = {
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
["Tazón de sangre"] = {
161606,
},
["Fisura: Chispas"] = {
161607,
},
["Hechizo de flor"] = {
161609,
165960,
165966,
165973,
165976,
},
["Efecto de hechizo de torre"] = {
161614,
161638,
},
["Altercado en el altar: Invocar Aura"] = {
161625,
},
["Seguidor Saberon - Hechizo de interacción"] = {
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
["Fragmento de engendro"] = {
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
["Polluelo real"] = {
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
303888,
},
["The Chase Continues: Summon Aura (H)"] = {
161666,
},
["The Chase Continues: Summon Aura (A)"] = {
161667,
},
["¡Bajar escudos!: Deflagración de cristal arconita"] = {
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
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 01"] = {
161681,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 01"] = {
161682,
},
["Una decisión que tomar: Decisión - Establos/Taller - Horda"] = {
161683,
},
["Desaparecer a Hataaru"] = {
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
["Marcar tigre"] = {
161687,
161688,
},
["Lamento desolador"] = {
161689,
},
["Habilidad de fortaleza"] = {
161691,
},
["Habilidad de fortaleza de emergencia"] = {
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
["Foso Sangrante: Khadgar se va"] = {
161695,
},
["Moltenrock Cosmetic Statue"] = {
161696,
161698,
},
["Hermanos empedrados"] = {
161697,
},
["Invocar al guardián del Kirin Tor"] = {
161704,
161751,
},
["Efectos de encendido de la torre eléctrica principal"] = {
161706,
},
["Desencantar ayudante (NO MOSTRAR)"] = {
161710,
},
["Aperitivo"] = {
161711,
334640,
},
["¡Huye!"] = {
161714,
169789,
301902,
347678,
395158,
1235121,
1269164,
},
["Ojo del tigre"] = {
161716,
196607,
196608,
282716,
284678,
},
["Efectos de encendido de la torre eléctrica secundaria"] = {
161720,
},
["Efectos de encendido de la torre eléctrica terciaria"] = {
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
229136,
232642,
233343,
245804,
250590,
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
1227727,
1227890,
1227899,
1229522,
1230344,
1230367,
1230597,
1230598,
1230806,
1230808,
1231036,
1233319,
1233363,
1233373,
1233921,
1233934,
1233971,
1233975,
1234803,
1235241,
1235242,
1237150,
1239568,
1239573,
1239576,
1239580,
1239596,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1241418,
1245598,
1247033,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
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
1300340,
1301301,
1301630,
1301632,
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
["Armonía de esencia"] = {
161724,
375722,
},
["Invocar torre eléctrica principal"] = {
161725,
},
["Invocar torre eléctrica secundaria"] = {
161726,
},
["Invocar torre eléctrica terciaria"] = {
161728,
},
["Despojable"] = {
161733,
},
["Manada de jabalíes"] = {
161734,
},
["Invocar vehículo Atracacielo pinchoférreo"] = {
161738,
},
["Otorga misión de alquimia"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Invocar a Luminrath"] = {
161741,
162384,
},
["Detener letrero de piquete"] = {
161764,
},
["Hacha de hierro"] = {
161765,
},
["6FX Fogata"] = {
161766,
},
["Orbe guardián"] = {
161767,
161768,
215900,
215901,
},
["Foso Sangrante: Kilrogg se muestra"] = {
161771,
},
["Aliento incinerador"] = {
161772,
161882,
161883,
161884,
},
["Gas putrefacto"] = {
161774,
},
["Extractor de gas goren"] = {
161775,
},
["Invocar al conjurador Luminrath"] = {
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
["Prelanzamiento del Vacío Omni"] = {
161783,
},
["Envolverse en llamas"] = {
161784,
},
["Punto de anclaje manual"] = {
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
283299,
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
["Invocar Luna pálida Mirador de estrella"] = {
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
},
["Trueno chisporroteante"] = {
161814,
161815,
161817,
161819,
197324,
197326,
203201,
409834,
},
["Invocar goblin excavador"] = {
161829,
161830,
161831,
161832,
},
["Telaraña de hilo frío"] = {
161844,
161852,
},
["Informe de inventario de Destrozallaves"] = {
161864,
},
["Informe de inventario de Skaggit"] = {
161866,
},
["Invocación de Diablillo maldito"] = {
161872,
},
["Trueno torrencial"] = {
161873,
161874,
161875,
161876,
},
["Estruendo de trueno"] = {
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
["Convalidar"] = {
161888,
161941,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["Campo disruptor"] = {
161889,
161934,
162325,
162779,
254771,
},
["Tierra escarchada"] = {
161894,
178583,
},
["Eructo de Escarcha"] = {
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
["Runa Rompevileza"] = {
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
["Genérico - Cara aleatoria StringID (100 m)"] = {
161917,
},
["Tierra ardiente"] = {
161918,
163422,
215856,
215860,
215872,
215876,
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
["Not Without My Honor: Horde - Open Fake Chest Kill Credit"] = {
161928,
},
["Dentellada perforadora"] = {
161932,
161933,
161937,
161939,
170487,
170489,
171231,
},
["Invocar a la abjuradora Belmara"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["Disciplina bajo fuego"] = {
161945,
},
["La Vieja Bruja: Invocación de Reshad Actor Outro"] = {
161951,
},
["Arrivo del Terror de las Sombras"] = {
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
["La Vieja Bruja: Invocación de Percy Actor Outro"] = {
161966,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Quitar todos los cambios de forma, transformaciones y reflejos exactos"] = {
161969,
},
["Mordedura penetrante"] = {
161970,
161971,
1290565,
},
["Mordedura vapuleante"] = {
161973,
161975,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["Mordedura devoradora"] = {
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
["Ira férrea"] = {
161985,
},
["Atracador de hierro"] = {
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
["Hataaru Tracking Aura"] = {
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
["Alma-imbuido"] = {
162028,
},
["Lunarblossom Visual"] = {
162029,
},
["Desaparecer todas las torres"] = {
162053,
},
["Invocar a Zukaza"] = {
162054,
},
["Juicio del carcelero"] = {
162056,
},
["Cepo congelante"] = {
162059,
162062,
162065,
162066,
162080,
},
["Coleta"] = {
162073,
},
["Espiral llameante"] = {
162078,
175371,
},
["Colmillos gélidos"] = {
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
["Fingir muerte permanente (Quemado)"] = {
162084,
166794,
301208,
301421,
301422,
302713,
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
["Reúnete conmigo en la caverna: invocar a Lantresor del Filo"] = {
162115,
},
["Guía: Separación"] = {
162116,
},
["Llegado a Gormaul"] = {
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
["Piso desplomado"] = {
162125,
},
["Scene: Recovercopter Carry Crate"] = {
162126,
},
["Gesta de entrada en calor del destino de Karabor"] = {
162129,
},
["Seleccionar maestro"] = {
162134,
171738,
183257,
},
["Jabagélido mecánico casi vivo"] = {
162135,
162210,
},
["Autodesaparición e Invocación"] = {
162159,
},
["Fase 2: Saltar"] = {
162161,
},
["Terreno alto"] = {
162162,
},
["Trigger Borka to Charge"] = {
162164,
},
["Flor de cohete"] = {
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
["Enraizar entre cambios de posición"] = {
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
["Expulsar magia: Sombra"] = {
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
["Grito de lucha"] = {
162190,
},
["Gafas mecanizadas cibergenéticas"] = {
162195,
},
["Gafas mecanizadas para visión nocturna"] = {
162196,
},
["Gafas mecanizadas de plasma"] = {
162197,
},
["Gafas mecanizadas rajaguardia"] = {
162198,
},
["Trituradora de Hierrotriturado"] = {
162199,
},
["Equipo de parapente goblin"] = {
162204,
},
["Despojador a distancia de Findle"] = {
162205,
},
["Hombre sigiloso 54"] = {
162207,
},
["Navaja gnómica suprema"] = {
162208,
169140,
},
["Centrifugador agujero de gusano"] = {
162216,
},
["Cañón de trueque"] = {
162217,
},
["Flagelo prominente"] = {
162227,
},
["Armadura abrasadora"] = {
162231,
177704,
177705,
306015,
334456,
},
["Invocar guardián sapo"] = {
162241,
},
["Mordedura de demonio"] = {
162243,
190226,
344859,
472554,
},
["Armadura quemada"] = {
162249,
},
["Pergamino"] = {
162250,
174779,
275480,
275628,
},
["Artefacto Gran Magullador"] = {
162253,
162255,
162266,
},
["Scene: Morketh Runs Off"] = {
162260,
},
["Retira ranas fangosas"] = {
162262,
},
["Quest - Mage Portal Explosion Part 1"] = {
162267,
},
["Destruyendo el portal"] = {
162268,
164131,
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
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["Muestra \"piedad\""] = {
162273,
170792,
},
["La Montaña Viviente"] = {
162287,
},
["Armamento potenciado"] = {
162293,
162336,
162337,
},
["Cortar hasta los huesos"] = {
162295,
222789,
1270709,
1270840,
},
["Piedra viviente"] = {
162302,
162303,
162305,
162307,
},
["Transmorfado"] = {
162313,
290218,
290886,
290908,
290911,
290918,
290921,
290924,
290927,
290930,
290933,
290936,
290939,
290942,
290945,
290948,
290951,
290954,
290958,
290961,
290964,
290967,
290970,
290976,
290979,
290982,
290985,
290988,
290991,
290994,
290997,
291000,
291003,
291006,
291009,
291012,
291015,
291018,
291021,
291024,
291027,
291030,
291033,
291036,
291039,
291042,
291045,
291048,
291051,
291054,
291057,
291631,
291632,
291633,
291634,
291635,
291636,
291637,
291638,
291639,
291640,
291642,
291643,
291644,
291645,
291646,
291647,
291648,
291649,
291650,
291651,
291652,
291653,
291654,
291655,
291656,
291657,
291658,
291659,
291661,
291662,
291663,
291664,
291665,
291666,
291667,
291668,
291669,
291670,
291671,
291672,
291673,
291674,
291675,
291676,
291677,
291678,
291679,
1237987,
1237988,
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
["Rugido poderoso"] = {
162321,
170625,
171022,
235748,
270628,
273074,
377347,
392435,
416868,
416870,
},
["Fingir muerte permanente (imposible de rastrear, imposible de interactuar, inmune)"] = {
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
["Convertir a recursos de la fortaleza"] = {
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
["Volver a tierra"] = {
162373,
162374,
},
["Misiónbandera"] = {
162389,
},
["Runa de Tierra aplastante"] = {
162392,
},
["Consumir grupo de Astrapi"] = {
162401,
},
["Perla brillante"] = {
162402,
},
["Tintura transmórfica"] = {
162403,
},
["Tromba de misiles X21-01A"] = {
162407,
162422,
162423,
},
["Aliviado"] = {
162410,
},
["Salpicadura abrasadora"] = {
162421,
},
["HECHIZO DE PRUEBA"] = {
162425,
392261,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["En El Vacío Abisal"] = {
162427,
170305,
172082,
172330,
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
["Te voy a ayuda' a matarlos: Kajassa invoca controlador"] = {
162441,
},
["Cosmetic - Sit and Drink Breakable Effect"] = {
162442,
265885,
280986,
1249255,
},
["Cosmetic - SitGround and Drink Breakable"] = {
162443,
},
["Te voy a ayuda' a matarlos: Invocar a Cazador de las Sombras Kajassa"] = {
162444,
},
["Genérico - 1H Muerte instantánea por combate cuerpo a cuerpo"] = {
162445,
},
["Cazador de las Sombras Kajassa: maleficio de muerte instantánea"] = {
162446,
},
["Cazador de las Sombras Kajassa: relámpago de muerte instantánea"] = {
162447,
},
["Invocar grupo de Astrapi"] = {
162449,
},
["Mod Scale -70%"] = {
162457,
},
["Lanzar (ambiente de fortaleza)"] = {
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
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["Agitación tectónica"] = {
162475,
162510,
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
["Unir esquema del Rompeciudad"] = {
162483,
162484,
162485,
162486,
},
["Fijando objetivos"] = {
162489,
162491,
162507,
},
["Eliminador de objetivos VX18-B"] = {
162494,
162500,
162509,
162513,
},
["Fetiche samedi"] = {
162495,
},
["De cacería"] = {
162497,
338069,
346174,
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
["Recoger un gusalarva"] = {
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
["Huevo eclosionado de Ikky"] = {
162521,
},
["Baluarte de hierro"] = {
162523,
162547,
},
["Fortaleza: choza de pesca"] = {
162524,
},
["Aprender especialización de fortaleza: Envío de pescados"] = {
162527,
},
["Viento de jade refrescante"] = {
162530,
196725,
457397,
},
["Municiones exóticas"] = {
162534,
},
["Gesta de entrada en calor de la batalla por Shattrath"] = {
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
["Roca Negra: Puño Negro aparece"] = {
162540,
},
["Impacto de provocación periódica (Cabeza - Naranja - Sin sonido)"] = {
162542,
162544,
},
["MODELO - Transformar género específico"] = {
162549,
},
["Transformar trol"] = {
162551,
},
["Noche eterna"] = {
162552,
440689,
442275,
442276,
442277,
442278,
442584,
464923,
1286918,
1310752,
1312339,
1313534,
},
["Transformar Agrea"] = {
162553,
},
["Poder geoda"] = {
162560,
169281,
172062,
},
["Gran Elixir de Sombras"] = {
162565,
},
["Rastreador mortal del geoda Trillium"] = {
162566,
},
["Invocar al mago del Kirin Tor"] = {
162567,
162643,
162646,
},
["Pergamino de teletransportación en masa"] = {
162568,
164202,
164203,
},
["Fuerza del Rompedor"] = {
162569,
},
["Humo de misil"] = {
162572,
},
["Entregar esquemas"] = {
162573,
},
["Asistir enanos"] = {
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
["Modelo de objetivo AICast"] = {
162587,
170119,
},
["Bálsamo de emanaciones tóxicas"] = {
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
["Aparición del muro temporal de la furia de la tierra"] = {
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
["Presiona el detonador"] = {
162626,
},
["Sombra de vértice negra (permitido cuando muerto)"] = {
162629,
},
["Consumir presa"] = {
162636,
},
["Invocar a Gar'rok"] = {
162645,
},
["¡En guardia!: Brillo del cristal de Telaari"] = {
162648,
},
["Invocar a Agrea"] = {
162650,
},
["Summon Agrea Aura"] = {
162654,
},
["Restablecer la moneda de Ashran"] = {
162656,
},
["Fragmento de la montaña"] = {
162658,
},
["Licuefacción"] = {
162661,
164459,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["Mota de la montaña"] = {
162674,
176974,
},
["Barril de pólvora con agujeros"] = {
162676,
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
229485,
229594,
229609,
297933,
},
["Cancelar visión"] = {
162681,
162755,
162756,
},
["Blackrock: Dam Staff Scene"] = {
162685,
},
["Colisión estampadora"] = {
162691,
162731,
},
["Falla"] = {
162694,
374335,
374790,
374792,
},
["Cuerda de Garrasangre"] = {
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
["Llevando cajón"] = {
162706,
167539,
171187,
171198,
171205,
172990,
173166,
188220,
189451,
261780,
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
["Debug - Garrison - Push Need - Put Peon to Work"] = {
162707,
},
["Garrison - Farm - Fear Peons"] = {
162708,
},
["¡En guardia!: Sabor del brillo del cristal de Telaari"] = {
162709,
},
["Debug - Garrison - Push Need - Put Peon to Work, Self"] = {
162712,
},
["Canalizar cuerda (objetivo actual)"] = {
162713,
},
["Debug - Garrison - Impose Need, Put Peon to Work (Skaggit)"] = {
162714,
},
["Sleet Cosmetic"] = {
162715,
},
["Invocar Raindash"] = {
162716,
},
["Cuervos aterradores capturados con arpón"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["Liberando a Olin"] = {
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
["Saberon asesina al cuervo aterrador"] = {
162732,
},
["Llamada del Señor de las brujas"] = {
162735,
162736,
162737,
},
["Finalizando"] = {
162743,
163215,
164610,
166877,
172040,
172043,
172056,
172083,
172104,
172105,
172414,
192963,
},
["Cañones de llamas"] = {
162745,
162774,
},
["Not Without My Honor: Alliance - Open Fake Chest Kill Credit"] = {
162766,
},
["Salto mortal seccionador"] = {
162769,
},
["Arakkoa sosteniendo un pergamino"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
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
["Training Battle-Stone of Testing"] = {
162784,
},
["Invocar a Belmara"] = {
162791,
},
["test!!!"] = {
162795,
281461,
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
["Sabor de engendro del Orbe de pesadilla"] = {
162888,
},
["Baraja de la Luna"] = {
162889,
},
["Baraja de Guerra"] = {
162890,
},
["Baraja de Visiones"] = {
162891,
},
["Ofrenda de la tierra"] = {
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
["Visiones del futuro"] = {
162913,
},
["Reloj de arena alado"] = {
162914,
},
["El espíritu de los Señores de la Guerra"] = {
162915,
},
["Cráneo de guerra"] = {
162916,
},
["Fuerza de acero"] = {
162917,
},
["Distintivo de caballero"] = {
162918,
},
["Pesadilla de fuego"] = {
162919,
193400,
221067,
},
["Faltriquera del Cuco"] = {
162920,
},
["Ka-caw"] = {
162922,
162924,
162970,
},
["Pesadilla confusa"] = {
162923,
},
["Sujetando escritorio"] = {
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
["Tifón de pluma"] = {
162946,
162947,
},
["Espinas lacerantes"] = {
162949,
162951,
165115,
169585,
},
["Cola para los Guardianes de Mogu'shan"] = {
162952,
},
["Cola para la Cámara de los misterios"] = {
162953,
},
["Cola para el Enfoque aterrador"] = {
162954,
},
["Cola para la Pesadilla de Shek'zeer"] = {
162955,
},
["Cola para la Veranda de la Primavera Eterna"] = {
162956,
},
["Cola para la Última carga de los Zandalari"] = {
162957,
},
["Cola para el Abismo de la Desidia"] = {
162958,
},
["Cola para las Cámaras de Modelado de Carne"] = {
162959,
},
["Cola para el Pináculo de las Tormentas"] = {
162960,
},
["Cola para el Valle de la Pena Eterna"] = {
162961,
},
["Cola para las Puertas de la Venganza"] = {
162962,
},
["Cola para el Búnker"] = {
162963,
},
["Cola para el Camino a la perdición"] = {
162964,
},
["Cancel Scene Test"] = {
162965,
},
["Garrison - Goblin Explosives - Dustcloud"] = {
162966,
},
["Garrison - Goblin Explosive Charge - Detonate - Damage"] = {
162967,
},
["Flechettes terráneos"] = {
162968,
},
["Espora de sueño"] = {
162969,
},
["Rompedor de asedio ardiente"] = {
162971,
},
["Amarradero de tormento"] = {
162979,
163022,
},
["Sisear"] = {
162981,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Bestia de batalla - Piedra de entrenamiento"] = {
162984,
},
["Muñeco - Trampa floreciente"] = {
162987,
},
["Roca Negra: Explosión de la construcción de apoyo"] = {
162988,
},
["Rompedor de asedio reforzado"] = {
162989,
},
["Salpicadura adormilada"] = {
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
["Mano Destrozada: Deflagración de puente"] = {
163023,
},
["Atracador sonriente"] = {
163025,
},
["Esencia de vida en fuga"] = {
163026,
163027,
},
["Canalización del Rompevileza"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["Cola para el Asedio del Reposo del Dragón"] = {
163031,
},
["Cola para Caída de Alamuerte"] = {
163032,
},
["Invocar furia de nieve (engendrada)"] = {
163033,
},
["Mano Destrozada: Rompevileza FX"] = {
163034,
},
["Golpe de escabudilla"] = {
163035,
},
["Bajar de un salto"] = {
163036,
190857,
190862,
199132,
218382,
320569,
431092,
},
["Efecto de burbuja (hasta cancelar)"] = {
163038,
},
["Flame Vent Cosmetics"] = {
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
["Seguidora: Magister Serena"] = {
163044,
},
["Bombapálida"] = {
163047,
163051,
},
["Flagelar"] = {
163048,
},
["Invocar a Hijo de Sethe"] = {
163049,
},
["Aparición de Armamento encantado"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["Rugido con adrenalina"] = {
163054,
169775,
},
["Fogata púrpura"] = {
163055,
163056,
},
["Destruyendo el cañón (fuego)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["Cultista petrificado"] = {
163068,
163072,
170444,
},
["Destruyendo el cañón (aire)"] = {
163069,
},
["Estatua elegantemente detallada"] = {
163070,
},
["Destruyendo el cañón (tierra)"] = {
163071,
},
["Alma de demonio"] = {
163073,
208195,
347765,
1238675,
1238676,
},
["Infección debilitante"] = {
163074,
278190,
},
["Veteranía"] = {
163076,
},
["Imbuir arma"] = {
163089,
163093,
327332,
327403,
327404,
},
["Fingir muerte permanente (imposible de rastrear) (no aturde)"] = {
163090,
167084,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Amber Gas State"] = {
163094,
},
["Imbuido"] = {
163095,
214336,
},
["Armamento encantado - Periódico"] = {
163096,
},
["Invocar armamento"] = {
163097,
174215,
},
["Pedir prestadas armas"] = {
163104,
163117,
163118,
163131,
},
["Marca Chamán basura"] = {
163105,
},
["Don't Imbue Aura"] = {
163106,
},
["La cura de Fiona"] = {
163107,
},
["Sulfúrico"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Fragmento de tierra Nova"] = {
163116,
},
["Responsabilizado"] = {
163121,
163125,
},
["Guitarra de huesos"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Enardecido"] = {
163130,
},
["Invocar - Herborista paralizado"] = {
163132,
},
["Invocar vehículo bestia de batalla de la Horda de Hierro"] = {
163139,
163158,
},
["Invocar Hongo mental"] = {
163141,
},
["Invocar Comecarnes fúngico"] = {
163142,
},
["Runa de Oscuridad"] = {
163145,
},
["Espora de neblina"] = {
163147,
},
["Gran Hablacuervos"] = {
163148,
},
["Consigue una garra"] = {
163150,
},
["Armamento encantado"] = {
163152,
163153,
173467,
173472,
},
["Tigre seleccionador objetivo"] = {
163154,
163156,
},
["Desaparecer armas activadas"] = {
163159,
},
["Dragontina ennegrecida"] = {
163164,
163216,
},
["Moledura de Almas"] = {
163165,
163238,
163239,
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
["Augurios siniestros: misión genérica de zona específica 23, Invisibilidad"] = {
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
["Establecer botín"] = {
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
["Cuero impregnado de cristales"] = {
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
["Pellejo vil"] = {
163195,
163229,
194167,
194168,
194169,
},
["Da Hamma de Bult"] = {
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
["Toma nota"] = {
163207,
164999,
},
["Throw (Garrison Ambient), Axe Sticks"] = {
163213,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["Prisma reflector"] = {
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
["Invocar Moledor de Almas"] = {
163234,
},
["Moledura de almas"] = {
163235,
},
["Desaparición al llegar"] = {
163237,
},
["Okk machaca"] = {
163243,
163244,
},
["Roca Negra: armando prisioneros (H)"] = {
163246,
},
["Captura de calaveras"] = {
163251,
},
["Fuera de la cueva"] = {
163255,
},
["Coldtusk Knockback Aura"] = {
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
["Roca Negra: de Khadgar al Dique"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Void Wraith Aura"] = {
163266,
},
["Reflejo prismático"] = {
163267,
},
["Campamento de Hablacuervos"] = {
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
["reuse"] = {
163283,
166547,
170053,
174856,
451225,
},
["Garrison - Target Axe - Lootable"] = {
163285,
},
["Naipe de la Luna Negra de Draenor"] = {
163294,
},
["Modelo de pegar hechizo"] = {
163298,
},
["Armas de acarreo"] = {
163300,
216352,
},
["Rugido de la multitud"] = {
163302,
213697,
213698,
214996,
214998,
336651,
},
["Asalto delirante"] = {
163312,
163318,
163323,
},
["Roca Negra: explosión del Dique"] = {
163319,
},
["Yunque de trabajo"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["Piroaliento"] = {
163332,
163333,
170457,
170458,
},
["Tiro visceral"] = {
163334,
167115,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["Portal Oscuro: Tren de Almas"] = {
163341,
},
["Deaggro > 100 m"] = {
163343,
163344,
},
["Aparición de Vorka"] = {
163348,
},
["Pirorrelámpago"] = {
163349,
},
["Introducción de Estación Rangari"] = {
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
["Escuadrón de bombas"] = {
163362,
},
["Muele almas"] = {
163363,
163364,
},
["Favorito de la multitud"] = {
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
["Volatilidad arcana"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Bofetada trapera"] = {
163375,
},
["Desfibrilador 9000-XL fallando"] = {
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
["Transición de Iktis hacia la cabina"] = {
163383,
},
["Salto de emboscada"] = {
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
["Esbirro de la multitud muerto"] = {
163392,
},
["Corredor robusto"] = {
163393,
},
["Invocar - Tropa paralizada 001"] = {
163394,
},
["Mochila de trabajador terráneo"] = {
163398,
},
["Invocar - Tropa paralizada 002"] = {
163401,
},
["Invocar - Tropa paralizada 003"] = {
163403,
},
["Eructar hielo"] = {
163404,
163407,
},
["Sinuosos"] = {
163405,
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
["Enterrar enredadora de Gorgrond"] = {
163412,
},
["Hachazo y corte"] = {
163414,
163581,
164588,
164593,
164595,
},
["CK Test Transform"] = {
163418,
},
["Reúnete con nosotros en el puesto de avanzada Lluvia de Estrellas: abandonar misión"] = {
163419,
},
["Evento de Lítico"] = {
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
["Operación de minería draenei"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["Viento ancestral"] = {
163437,
},
["Ancestral Wind Aura"] = {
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
["Lente de enfoque prismático"] = {
163441,
170732,
},
["Invocar a Rangari D'kaan"] = {
163442,
},
["Invocar a Rangari Kaalya"] = {
163443,
},
["Aparición de Krikka"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["Cosecha de Roca Negra volátil"] = {
163453,
},
["Llevando Roca Negra volátil"] = {
163454,
},
["Lanzar mena de Roca Negra"] = {
163455,
},
["Chequea periódicamente el Creador de Demonios para Sigilo."] = {
163460,
},
["Otorga Viento ancestral"] = {
163462,
},
["Trigger Miall"] = {
163467,
},
["Miall en pie"] = {
163470,
},
["Poder dominante"] = {
163472,
173151,
},
["Teletransporta a Cho'gall"] = {
163474,
},
["Aparición de Miall"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Muestra los puntos de la aparición de Pale"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
1216829,
},
["Crédito - Corazón fúngico muerto"] = {
163481,
},
["Ánima en pie"] = {
163482,
},
["Impacto de operación de minería draenei"] = {
163484,
},
["Caldera del alquimista: Orquídea"] = {
163486,
167619,
},
["Caldera del alquimista: Loto"] = {
163487,
167618,
},
["Caldera del alquimista: Hierbaescarcha"] = {
163488,
},
["Caldera del alquimista: Epilobio"] = {
163489,
167623,
},
["Caldera del alquimista: Atrapamoscas"] = {
163490,
167617,
},
["Caldera del alquimista: Florestrella"] = {
163491,
167621,
},
["Caldera del alquimista: Florflechada"] = {
163493,
167620,
},
["Explosivos de hierro"] = {
163494,
},
["Bomba explosiva"] = {
163500,
189277,
212075,
212122,
215759,
},
["Lanza bomba explosiva"] = {
163501,
189278,
},
["Runa de Angustia"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Abrir: Angustia"] = {
163513,
},
["Abrir: Sombras"] = {
163514,
},
["Abrir: Oscuridad"] = {
163515,
},
["Abandonar poder"] = {
163517,
284598,
},
["Scene: Miall Scale Wall"] = {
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
["Bomba fétida de penumbra"] = {
163522,
163523,
},
["Progreso de bastión de Hierro A"] = {
163524,
},
["Progreso de bastión de Hierro B"] = {
163525,
},
["Progreso de bastión de Hierro C"] = {
163526,
},
["Progreso de bastión de Hierro D"] = {
163527,
},
["Progreso de bastión de Hierro E"] = {
163528,
},
["Progreso de bastión de Hierro F"] = {
163529,
},
["Progreso de bastión de Hierro G"] = {
163530,
},
["Hechizo interactuar (cura)"] = {
163531,
},
["Void Aura"] = {
163535,
174857,
},
["Guanteletes de placas de Roca Negra"] = {
163536,
163537,
},
["Invocar Ragari"] = {
163542,
},
["Logro de mena completo"] = {
163543,
163556,
},
["Aura arcana"] = {
163546,
298615,
1250712,
1264016,
},
["Crédito de Círculo ritual A"] = {
163551,
},
["Invocar a Grulkor a la Final"] = {
163552,
},
["Draenei que lleva una tabla"] = {
163553,
},
["Preparar a un jugador para el combate"] = {
163555,
},
["Ejecutar mano izquierda"] = {
163558,
},
["Invocar  Rangari 002"] = {
163561,
},
["Invocar  Rangari 004"] = {
163566,
},
["Invocar  Rangari 003"] = {
163567,
},
["Completar el logro"] = {
163569,
},
["Inmunidad astral"] = {
163572,
},
["Seguidor: Morketh Aullidofiloso"] = {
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
["Empezar la pelea Genesaurio"] = {
163579,
},
["Barra de poder alternativa"] = {
163584,
163585,
403875,
},
["Fuerza al jugador a invocar monstruos"] = {
163588,
},
["Golpe salvaje"] = {
163589,
166783,
256607,
276707,
277593,
344980,
375929,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["El orgullo de Lok-rath: invocar a Uruk Acuchillaenemigos"] = {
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
["Salir del combate"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
},
["Anciano descansando"] = {
163605,
},
["Pisar círculo ritual"] = {
163609,
},
["Despellejado"] = {
163614,
},
["Giro sangriento"] = {
163616,
},
["Iron Bastion Scene"] = {
163618,
},
["Invocar a Magic"] = {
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
["Seguidor: Miall"] = {
163629,
},
["Acechador de Tormenta de Fuego resonadora"] = {
163631,
},
["Tormenta de Fuego V2 - Seleccionando"] = {
163632,
},
["Monzón de magma"] = {
163633,
},
["Tormenta de Fuego V2 - Lleva al acechador al fuego"] = {
163634,
},
["Tormenta de Fuego V2 - Misil"] = {
163636,
},
["Llamar a golpe de artillería"] = {
163637,
},
["Trigger Artillery Strike"] = {
163638,
},
["Herrería de cristal draenei"] = {
163643,
},
["Sentarse y trabajar"] = {
163645,
},
["Invocar a Hombre Cro"] = {
163647,
163652,
},
["Crédito de Círculo ritual B"] = {
163648,
},
["Crédito de Círculo ritual C"] = {
163649,
},
["Scene: Sethekk Ritual Circle B"] = {
163656,
},
["Scene: Sethekk Ritual Circle C"] = {
163658,
},
["Actualizar interacciones (área de 150 m)"] = {
163659,
166555,
},
["Cancel Combat Check Aura"] = {
163660,
},
["Noche de Cho'gall"] = {
163661,
},
["Calor pulsante"] = {
163666,
429740,
429742,
},
["Lanzallamas \"Regen\""] = {
163667,
},
["Cancelar carga de mena"] = {
163673,
},
["Cosmetic Grow"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Cortando madera"] = {
163681,
1239682,
},
["Ven conmigo si quieres vivir"] = {
163684,
},
["Encantado por una llama"] = {
163687,
163692,
163694,
},
["Silencia las máquinas de guerra: fuego de máquina de guerra"] = {
163688,
},
["Esfera sanguina"] = {
163689,
166591,
},
["Viñeta de recompensa XP"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Prisionero Tanaan: Cadena al cuello"] = {
163701,
},
["Restauración abrupta"] = {
163705,
},
["Polvo brillante"] = {
163706,
163707,
},
["Encantado por una fogata"] = {
163708,
},
["Llevar heno"] = {
163709,
218099,
},
["Disparo brillante"] = {
163710,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Invocar Rangari (explorando la flor)"] = {
163718,
},
["Tocar el harpa"] = {
163720,
},
["Objeto - 2H Arma proc de daño instantáneo"] = {
163721,
},
["Objeto - 2H Arma proc de daño instantáneo AoE"] = {
163722,
},
["Objeto - Abalorio Proc que invocar al guardián"] = {
163727,
},
["Invocar emboscador goren"] = {
163729,
163730,
164893,
},
["Selección de Aserradero/ Arena de entrenamiento"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["Puesto de avanzada del Arena de entrenamiento"] = {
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
["Puesto de avanzada del Aserradero"] = {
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
["Aprender especialización de fortaleza: Pescando cebo"] = {
163738,
},
["Aprender especialización de fortaleza: Morador de cuevas"] = {
163739,
},
["Palmada de ceniza"] = {
163745,
},
["Estado de lanza misil paria"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Destruir el muñeco"] = {
163749,
},
["Bramido de hierro"] = {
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
["Guardián de helada blanca"] = {
163764,
163766,
},
["Collar de diente de ogro"] = {
163767,
},
["Lanzar pez"] = {
163769,
},
["Roca Negra: de la cueva a la cresta"] = {
163770,
},
["Sombraluna: descubrir a Ner'zhul"] = {
163772,
},
["Maza sangrienta"] = {
163773,
},
["Cosmetic - Attack Unarmed w/Large Metal Sound (seen only by caster)"] = {
163774,
},
["Cosmetic - Arakkoa Outcast Read Scroll"] = {
163775,
},
["Lanzamiento invertido de Lanzar duelo de mascota PNJ"] = {
163778,
},
["Goren emerge de un muro vertical"] = {
163779,
},
["Dique Roca Negra: fuerza la fase"] = {
163783,
},
["Champiñones detonantes"] = {
163784,
},
["Muñeco rastreador de sanación de tripulante herido"] = {
163787,
},
["Muñeco rastreador de tripulante herido"] = {
163788,
},
["Goren trepa un muro"] = {
163789,
},
["Vendaje"] = {
163792,
192960,
249236,
255316,
258650,
258651,
267467,
269034,
274450,
280642,
284984,
292072,
297415,
303713,
305584,
308000,
312580,
318032,
373544,
385014,
387050,
387632,
389988,
390798,
401534,
411120,
429896,
429975,
436889,
472753,
1220960,
1224464,
1225978,
1228234,
1233967,
1237363,
1241221,
1265337,
1277859,
1288446,
},
["Silencia las máquinas de guerra: Invoca a la máquina de guerra de la Horda de Hierro - Alianza"] = {
163795,
},
["Elusión especial"] = {
163797,
},
["Portal Oscuro: ejército amenazante"] = {
163799,
},
["Dispersión de alma"] = {
163800,
163801,
169694,
188495,
188500,
},
["La llegada de la estrella de la oscuridad"] = {
163805,
},
["Portal Oscuro: Khadgar detona las bombas"] = {
163806,
},
["Portal Oscuro: descubrir a Gul'dan"] = {
163807,
},
["Desviar poder"] = {
163812,
163814,
},
["Destruir el tótem"] = {
163819,
191525,
192481,
},
["Soy una carretilla draenei"] = {
163821,
},
["Invocar armamento encantado"] = {
163822,
174217,
},
["Madriguera en la roca de ciempiés"] = {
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
243303,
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
},
["Uber Mana Regen"] = {
163874,
},
["Talbuk Bridle [INTERNAL ONLY]"] = {
163875,
},
["Muerte tentacular"] = {
163877,
},
["C5"] = {
163879,
},
["Sed de sangre de Caragolpeada"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["Invocar Gladiador"] = {
163881,
163899,
},
["Cosmetic - Mushroom Infection"] = {
163889,
163892,
163894,
},
["Lanzar Un trato con la oscuridad"] = {
163890,
},
["Techo que se desmorona"] = {
163891,
},
["Haz laboral"] = {
163893,
},
["Tanque intercalado"] = {
163895,
},
["Haz laboral (madera)"] = {
163896,
},
["Necesitamos un puesto de avanzada - Abandonar"] = {
163901,
163904,
163905,
},
["Rocas machacadoras"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["Haz destellante"] = {
163909,
163910,
163911,
168484,
168486,
},
["Glimmer Beam Visual"] = {
163914,
},
["Capturar cría de goren"] = {
163917,
},
["Marcar AE"] = {
163919,
},
["Narrador de introducción"] = {
163922,
198289,
},
["Plantar bomba de maná"] = {
163928,
245010,
},
["¡No me apuntes!"] = {
163932,
},
["Knockback Inclusion Aura"] = {
163934,
},
["Deséame suerte"] = {
163935,
},
["Rechazar fijando objetivo"] = {
163937,
},
["Rechazar rocas machacadoras"] = {
163938,
},
["Tierra en llamas"] = {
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
["El portador ha llegado: invocar a Thaelin Yunqueoscuro"] = {
163942,
},
["Desfunginación: hongo en llamas"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["Lanzallamas QR58"] = {
163949,
},
["Llevando cesta de paria"] = {
163951,
},
["Llamas cauterizadoras"] = {
163955,
163959,
163960,
},
["Teletransporte de rocas machacadoras"] = {
163956,
},
["Rayo de esporas"] = {
163957,
440181,
1258893,
},
["Puede usar Embate"] = {
163961,
},
["Cancela 163961 a Bruto"] = {
163962,
},
["Carrier Has Arrived: Mod Aura Vision - Quest-Specific 1"] = {
163963,
},
["Temporizador de vapor de pilar de fuego"] = {
163967,
},
["Estrella de hierro Mk. III"] = {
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
["Cólera Arcana: Replicación"] = {
163990,
},
["Bilis concentrada"] = {
163991,
163993,
163994,
163995,
1303484,
},
["Bilis explosiva"] = {
163996,
163998,
163999,
164000,
},
["Marcado: Desplazamiento"] = {
164004,
},
["Marcado: Fortificación"] = {
164005,
},
["Marcado: Replicación"] = {
164006,
},
["Dentro de alcance: Desplazamiento"] = {
164007,
},
["Dentro de alcance: Replicación"] = {
164008,
},
["Transcender"] = {
164009,
},
["Invocar Prevención contra emboscador goren"] = {
164011,
},
["Invocar a Gronn/Rexxar"] = {
164016,
164056,
164085,
},
["Estandarte Grito de Guerra"] = {
164024,
},
["Roca Negra: portal de agua de Khadgar"] = {
164031,
},
["Tu base, tu elección - Abandonar"] = {
164032,
164033,
164034,
},
["Teletransporte de Galería de tiro"] = {
164041,
},
["Taste of Iron Game Aura"] = {
164042,
},
["Cancel Game Aura"] = {
164043,
},
["Encuentro de los Montaguerra Nagrand: nube de polvo terroso, pequeña estela"] = {
164045,
},
["Sombra de Sketts: completado"] = {
164046,
},
["Pesadilla de Buhonero"] = {
164048,
},
["Invocar Mecatrituradora 5000"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Neblina de espora roja"] = {
164057,
},
["Escombros 2"] = {
164060,
},
["Activar Estrella de hierro"] = {
164062,
168500,
},
["Dentro de alcance: Fortificación"] = {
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
["Resonancia destructiva: Replicación"] = {
164077,
164096,
},
["Patada hidráulica"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Llevando un crisol"] = {
164083,
},
["Llenar medidor de aceite"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Cancelar invocaciones"] = {
164098,
352272,
363900,
365363,
365364,
365589,
387696,
1215860,
1225124,
1226346,
1269362,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Sujetando lanza"] = {
164104,
164121,
},
["Crear plano de la fortaleza: Alquimia, nivel 1"] = {
164105,
},
["La manera de Bocaguerra"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["Arma de humo"] = {
164122,
},
["Anims: Rondar -> En pie"] = {
164126,
},
["Goren come cristal"] = {
164129,
},
["Invocar Espíritu de Auchindoun"] = {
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
164135,
164136,
},
["Venganza de Vaandam"] = {
164134,
},
["Llevando armas"] = {
164137,
},
["Kill Credit Anima"] = {
164138,
},
["Misión de interacción con un objeto"] = {
164141,
},
["Escombros de trituradora"] = {
164142,
},
["Presteza de Sasha"] = {
164143,
164144,
164145,
},
["Tiro mortal de Kash'drakor"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Aparición de escombros de trituradora"] = {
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
["Aceptar la misión"] = {
164164,
164165,
164289,
164292,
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
},
["Esclavitud"] = {
164166,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Misil de escombros de trituradora"] = {
164172,
164184,
164185,
},
["Maestro de esclavos Broon por fases"] = {
164174,
},
["BFC9000"] = {
164175,
},
["Marca del caos: Desplazamiento"] = {
164176,
},
["Marca del caos: Fortificación"] = {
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
["Marca del caos: Replicación"] = {
164191,
},
["50,000 voltios"] = {
164192,
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["Etiqueta de cohete destrozador G-14"] = {
164196,
},
["Cohete destrozador G-14"] = {
164197,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["Vuelo desde la fortaleza hasta Talador"] = {
164201,
164244,
},
["Justicia para Thrall: reproducir cinemática en la gesta con teletransporte"] = {
164204,
177101,
},
["Justicia para Thrall: reproducir cinemática en Aullavísceras sin teletransporte"] = {
164205,
177082,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Justicia para Thrall: fin de la cinemática 02 - teletransporte hacia las Piedras de la Profecía"] = {
164208,
},
["Cobertura"] = {
164209,
164210,
164211,
},
["Prole Terogarra"] = {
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
["Y'lusión de Y'kish"] = {
164223,
164229,
164230,
},
["Sudario ilusorio"] = {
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
["Crédito de logro"] = {
164239,
164711,
164737,
176322,
176326,
176328,
178379,
187045,
188429,
207766,
232699,
232700,
261953,
261968,
314181,
366295,
1223307,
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
["Give Item - Shelly's Report"] = {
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
["Patada con pie enorme"] = {
164251,
453906,
},
["Demonio derribado"] = {
164256,
164267,
},
["Tiro penetrante"] = {
164264,
164271,
164279,
199210,
289850,
},
["Contrata a Ka'la de los Lobo Gélido"] = {
164268,
},
["Llevando la lucha a Nagrand: vuela desde la fortaleza de la Alianza hasta Nagrand"] = {
164269,
},
["Pisotón de túnel"] = {
164270,
},
["Empujado a lo vil"] = {
164274,
},
["Corteza quebradiza"] = {
164275,
177091,
},
["Invocar cristal defectuoso"] = {
164277,
},
["Tromba de flechas punzantes"] = {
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
411449,
},
["Misión: matar a los corruptos"] = {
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
["Invocar Rompevileza A"] = {
164286,
},
["Invocar Rompevileza B"] = {
164287,
},
["Invocar Rompevileza C"] = {
164288,
},
["Invocar Aberración Arcana desplazada"] = {
164299,
},
["Invocar Aberración Arcana reforzada"] = {
164301,
},
["Invocar una Aberración Arcana replicando"] = {
164303,
},
["Alma de Rompevileza FX"] = {
164308,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
178838,
},
["Fijando objetivo de Patada de repulsión"] = {
164312,
},
["Contratar a Daleera Dienteluna"] = {
164316,
},
["Llevando la lucha a Nagrand: vuela desde la fortaleza de la Horda hasta Nagrand"] = {
164317,
},
["Crea un disfraz Sargerei"] = {
164321,
},
["Comunión con Drek'Thar"] = {
164326,
},
["Maldición de Sethe"] = {
164329,
},
["Disfraz goren"] = {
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
["Inmunidad Rompevileza"] = {
164344,
},
["Entregar objeto: pelambres perfectos"] = {
164345,
},
["Odio inmortal: hechizo de finalización"] = {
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
["Aliento mustio"] = {
164357,
},
["Órdenes imperiales"] = {
164358,
},
["Recolectando pelambre de lobo"] = {
164365,
},
["Llamada del Vacío completada"] = {
164372,
},
["Haz de Rompevileza"] = {
164376,
164510,
164511,
},
["Escombros 1"] = {
164377,
},
["Llevar cristal"] = {
164379,
179875,
250309,
408554,
408568,
},
["Canalizar en un cristal"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["Colocando bomba de Fuego"] = {
164385,
},
["Globule Cosmetics"] = {
164391,
},
["Cancelar canalización"] = {
164393,
},
["Carro de equipaje de la fortaleza"] = {
164395,
},
["Carro de cuerda izquierda de la fortaleza"] = {
164400,
},
["Invocar Espíritu defensor"] = {
164401,
164402,
164404,
164405,
},
["Tromba de flechas Aullaguerra"] = {
164403,
},
["Ignición Aullaguerra"] = {
164406,
},
["Locura de Despellejamiembros"] = {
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
["Carro de cuerda derecha de la fortaleza"] = {
164422,
},
["Pera voladora"] = {
164423,
},
["Fogata de Despellejamiembros"] = {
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
["Dando patadas"] = {
164440,
170014,
170015,
170029,
170030,
170059,
170062,
189468,
190709,
193853,
209989,
268812,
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
["Palabra de las sombras: locura"] = {
164452,
335467,
471800,
},
["Quitarse el disfraz goren"] = {
164453,
165121,
},
["Crédito de área de Wor'gol"] = {
164454,
},
["Sujetar espada"] = {
164455,
},
["Veneno vil"] = {
164462,
173965,
173968,
186542,
188189,
205096,
},
["Invocación - Qiana Umbraluna - Lucha pálida"] = {
164473,
},
["Afilar garras"] = {
164474,
},
["Cambio a forma felina"] = {
164476,
},
["Invocar vuelo de ánima al puesto de avanzada"] = {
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
["Hora de la siesta"] = {
164495,
},
["Fase de desaparición personal de forma instantánea"] = {
164496,
165853,
165854,
165910,
172128,
173046,
177800,
269345,
280048,
},
["Fortaleza: mina"] = {
164500,
},
["Fortaleza - Ataque - Nivel 3 - Salida - Unidades de limpieza"] = {
164503,
},
["Arrodillase y sanar"] = {
164505,
174609,
},
["Invocar babosa de brea"] = {
164509,
164528,
164529,
164534,
},
["Invocar PNJ - Teniente A"] = {
164514,
164516,
},
["Invocar PNJ - Teniente B"] = {
164515,
164517,
179716,
},
["Invocar PNJ - Durotan"] = {
164518,
164519,
},
["Invocar PNJ - Orgrim"] = {
164520,
164521,
},
["Invocar PNJ - Todos + Crédito"] = {
164522,
},
["Invocar PNJ - Barco"] = {
164523,
164524,
},
["Test Shot"] = {
164525,
},
["Fortaleza - Goren regresa"] = {
164526,
},
["Portal Oscuro: Agujas de poder N"] = {
164530,
},
["Cuchilla cantante"] = {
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
243571,
253292,
253293,
258729,
258769,
262222,
262258,
320643,
344256,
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
426531,
426533,
426538,
428686,
429067,
429083,
429496,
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
["Ráfaga acuosa"] = {
164538,
164990,
177713,
181357,
231729,
231754,
240725,
},
["Toque vil"] = {
164540,
181321,
236622,
},
["Colapsar portal"] = {
164541,
},
["Invocar Prototipo de trituradora de hierro"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["Más peones vagos: invocar peón motivado"] = {
164552,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Aura montada"] = {
164557,
},
["Aura desmontada"] = {
164558,
},
["[DNT] Cosmetic - Heart & Shy State"] = {
164559,
},
["Kill Credit - Baros Runs to Barracks"] = {
164560,
},
["Desintegración electromagnética"] = {
164563,
164594,
164596,
},
["Hechizo de obtención de moneda POI de la Legión"] = {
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
["Invoca a Triturador Ango'rosh"] = {
164591,
},
["Invocar a Hansel Manospesadas"] = {
164599,
164654,
},
["Garras afiladas"] = {
164600,
173230,
202110,
204056,
204061,
204155,
210637,
234761,
268517,
268525,
279943,
303080,
394465,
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
["Maestro alquimista de Draenor"] = {
164606,
},
["Arma de poni"] = {
164607,
},
["Seguidor: Robo-placer 8000"] = {
164608,
},
["Foso Sangrante: Resistencia"] = {
164609,
},
["Foso Sangrante: Estela de llamas"] = {
164611,
},
["Seguidora: Vivianne"] = {
164614,
},
["Llamas explosivas"] = {
164617,
164618,
167701,
180777,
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
["Flagelos furiosos"] = {
164624,
164627,
164629,
197047,
203197,
203199,
225593,
225682,
225810,
329121,
329136,
},
["Beneficio a distancia"] = {
164626,
},
["Invocar a Qiana Umbraluna 001 (Misión de seguidor)"] = {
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
["Trigger Kimzee"] = {
164647,
},
["Invocar a Luuka (Misión de seguidor)"] = {
164649,
},
["Invocar demonio"] = {
164650,
180284,
202949,
209986,
210077,
214259,
214267,
224482,
242645,
242646,
243354,
463942,
465780,
465781,
},
["Presencia de Iyu"] = {
164651,
},
["Canalizar en forma de munición de asedio"] = {
164652,
},
["Iyu - Abandonar"] = {
164653,
},
["Choque infernal"] = {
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
["El honor de un Maestro del acero: invocar a Lantresor del Filo - Alianza"] = {
164664,
},
["El honor de un Maestro del acero: invocar a Lantresor del Filo - Horda"] = {
164666,
},
["Crédito de recompensa de Aguja del Filo"] = {
164668,
},
["Campo de camuflaje"] = {
164675,
},
["Evento de Thaelin"] = {
164677,
},
["Dark Portal: Dwarves Event"] = {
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
["Enredaderas nocivas"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Cancelar Corteza quebradiza"] = {
164718,
},
["Cancelar Corteza petrificada"] = {
164719,
},
["Tripulante herido"] = {
164720,
},
["+3 en minería y desuello"] = {
164722,
},
["Flagelos devastadores"] = {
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
},
["Bilis residual"] = {
164744,
164745,
},
["Devorar carroña"] = {
164746,
},
["Abandonar Vacío Abisal"] = {
164747,
},
["Debug - Fortaleza - PNJ descansa - Quitar Romper Aura"] = {
164748,
},
["Vomito de entrañas"] = {
164750,
},
["Teletransporte a Fortificación"] = {
164751,
},
["unused"] = {
164752,
},
["Rayo vil"] = {
164755,
164756,
164757,
1213778,
1289330,
1289334,
},
["Impacto feroz"] = {
164760,
164762,
164763,
168379,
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
["Tromba piroclástica"] = {
164777,
164779,
164780,
},
["Rayo feroz"] = {
164793,
164794,
164795,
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
["Azotador Gorgrond"] = {
164806,
},
["Teletransporte a Replicación"] = {
164810,
},
["Torreta Roca Negra"] = {
164813,
167682,
},
["Disparar ballesta al objetivo"] = {
164816,
164825,
168476,
168480,
168542,
168543,
172648,
269119,
325571,
346414,
350952,
361912,
458730,
},
["Invocar Quimera"] = {
164824,
},
["Arco de fuego al objetivo"] = {
164826,
},
["Disparar ballesta al suelo"] = {
164827,
},
["Invocar orco saborizante"] = {
164829,
},
["Taxi: Fortaleza Pirofrío al despertar del Anacoreta, Valle Sombraluna."] = {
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
["Aullido de flebotomía"] = {
164835,
},
["Ataque salvaje"] = {
164837,
447429,
447439,
447443,
},
["Luz cegadora potenciada"] = {
164838,
},
["Boleadora con púas"] = {
164839,
171134,
},
["Hoz del honrado"] = {
164840,
},
["Escudo de Ereduun"] = {
164853,
},
["Salto ógrico"] = {
164854,
},
["Superviviente"] = {
164856,
164857,
169612,
194347,
194348,
391011,
},
["Zamaya fase final"] = {
164859,
164861,
},
["Entrega de monedas de la Alianza 25X"] = {
164864,
166484,
167122,
167125,
},
["Escena: La Madre Veta"] = {
164865,
},
["Aterrizaje ógrico"] = {
164868,
165096,
},
["Altar del Foso Sangrante FX"] = {
164869,
},
["Canal de Mole del Foso Sangrante FX"] = {
164871,
},
["Invocar a Guardia Garfa Terokk"] = {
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
["Polen de pétalomiedo"] = {
164885,
164886,
},
["Holy Channeling Test"] = {
164890,
},
["Invocar a atacante cuerpo a cuerpo"] = {
164891,
},
["Invocar a atacante taumaturgo"] = {
164892,
},
["Invocar tótem de Viento acelerado"] = {
164896,
},
["Invocar a cazador de las Sombras Ukambe"] = {
164898,
165056,
},
["Viento acelerado"] = {
164899,
164903,
},
["Invocar Jasper Vil"] = {
164900,
165060,
},
["Rajar Lava"] = {
164901,
164956,
},
["Mantener Arma de asta"] = {
164902,
},
["Transformar: Desterrado esclavizado"] = {
164905,
165033,
},
["Carga de pira"] = {
164906,
164908,
164909,
},
["Tajo del Vacío"] = {
164907,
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
273123,
273125,
1229329,
1229330,
},
["Foso de fango"] = {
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
["Rayo terráneo"] = {
164951,
164952,
164953,
},
["Escombros 3 (Impacto)"] = {
164954,
},
["Montar sobre vehículo/Mantener invocación"] = {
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
191814,
203654,
205790,
223033,
223050,
223051,
223196,
223244,
223261,
223300,
223393,
},
["Un llamamiento a las armas"] = {
164978,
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
["Puesto de venta"] = {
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
["Domo de Llantoscuro FX Haz"] = {
164986,
},
["Anillo de espinas"] = {
164987,
},
["Cosmetic Swirl State"] = {
164988,
},
["Un rápido vuelo hasta allí"] = {
164995,
},
["Himno de Fuego"] = {
164998,
165204,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["Infundir efigie"] = {
165007,
},
["Manifiesto del rocío"] = {
165011,
},
["Seguidor: Ang'kra, la alquimista"] = {
165012,
},
["Conjurar líquido viviente"] = {
165014,
165015,
},
["Detener Araña cadáver"] = {
165016,
},
["Cancelar Montar sobre vehículo"] = {
165018,
},
["Glifo de la tormenta"] = {
165020,
},
["Invocar Cañón corto"] = {
165022,
},
["Invocar Efigie de ilusión"] = {
165025,
165107,
},
["Coloca Efigies de ilusión"] = {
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
["Estornudo gélido"] = {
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
["Kilrogg revela fase Aura"] = {
165052,
},
["Cancel Phase Aura"] = {
165053,
},
["Succión oscura"] = {
165059,
},
["Foso Sangrante: Armada escurridiza"] = {
165061,
},
["Sabe a pollo: Misión completada"] = {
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
["Revierte lanzamiento de invocar a Camo desterrado"] = {
165070,
},
["Invocar a Camo desterrado"] = {
165071,
},
["Empujar armada"] = {
165072,
},
["Persuadir al Trotacampos joven"] = {
165073,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 01"] = {
165074,
},
["New Babies: Quest Completion - Summon Oli"] = {
165075,
},
["Fortaleza: Herbario"] = {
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
["Fragmentos candelizos"] = {
165085,
165086,
},
["Iyu ha llegado"] = {
165087,
},
["Santuario congelado"] = {
165090,
},
["Mod Scale -20%"] = {
165091,
},
["Santificado"] = {
165092,
},
["Jadeo virulento"] = {
165093,
},
["Decimatus transformado"] = {
165095,
},
["Oscuridad infinita."] = {
165102,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["Cadena para pie derecho de gronn"] = {
165105,
},
["Cadena para pie izquierdo de gronn"] = {
165106,
},
["Cadena para brazo izquierdo de gronn"] = {
165108,
176002,
},
["Cadena hacia el brazo derecho del gronn"] = {
165109,
176003,
},
["SMV - Garrison - Alliance - Bind"] = {
165111,
},
["Muñeco de Espíritu deambulante"] = {
165112,
},
["Shadowy Ghost Visual"] = {
165114,
173216,
295709,
312531,
312534,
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
["Estirando zarcillos"] = {
165124,
165125,
165130,
165147,
},
["Dejar de llevar un cristal"] = {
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
["Paquete Aura Talbuk [INTERNAL ONLY]"] = {
165141,
},
["Play Client-Side Scene: Rexxar's Arrival"] = {
165149,
},
["Lanzar pez al dragón"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["Teletransporte al Trono de los elementos"] = {
165158,
},
["Garrison - Has Mug"] = {
165159,
},
["Bebés nuevos: Misión completa Digrem derribado"] = {
165160,
},
["Detener pez"] = {
165163,
},
["Invocar portal y forzar lanzamiento de invocar a Drek'Thar"] = {
165165,
},
["Overgrown Outpost - Ignore Movement Force"] = {
165167,
},
["Armonía espectral"] = {
165170,
},
["Neblina espectral"] = {
165171,
165235,
165801,
165869,
},
["Canto de victoria de la Alianza"] = {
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
["Desgarrados"] = {
165180,
},
["Recolección de mena"] = {
165184,
},
["Encanto Garrasangre"] = {
165185,
},
["Mena prístina"] = {
165186,
},
["Poder aumentado del cristal de Hataaru"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["La maldición de Kor'lok"] = {
165192,
},
["Zarcillo enredador"] = {
165198,
},
["Crece un Atrapamoscas Viñaspinas"] = {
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
["Misil cristalino de Hataaru"] = {
165205,
},
["Dentellada de pez"] = {
165207,
},
["Garras enfermas"] = {
165208,
316226,
1256584,
1256586,
},
["Cristal de impacto de Hataaru"] = {
165212,
},
["Crecimiento enfurecido"] = {
165213,
169486,
},
["Invocar arquitecto"] = {
165214,
},
["Fuerza al actual objetivo a cabalgarme"] = {
165217,
306535,
328327,
},
["Visión de vínculo"] = {
165218,
},
["Rompe piedras"] = {
165220,
165224,
165250,
},
["Infusión ardiente"] = {
165223,
},
["Vapores de Atrapamoscas"] = {
165226,
165227,
},
["Lanza acechagronns"] = {
165228,
},
["Seguidor: Ang'kra, la alquimista - ALIANZA"] = {
165229,
},
["Invocar tabernero"] = {
165240,
300542,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["Un hongo está entre nosotros"] = {
165244,
165245,
},
["Precast / Cast Test Missile"] = {
165251,
},
["Cargar cubo"] = {
165253,
},
["Cargar cubo (Lleno)"] = {
165254,
},
["Invocar Hidra argiana mareada"] = {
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
["Invocar torreta de ápices"] = {
165279,
},
["Summon - Delas Moonfang (Portal)"] = {
165280,
},
["Summon - Woodpile"] = {
165281,
165285,
},
["Garrison - Dwarf Male - Carrying Lumber"] = {
165284,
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
["Las tierras de la buena caza de Hemet: Hemet dispara rifle"] = {
165292,
},
["Las tierras de la buena caza de Hemet: Hemet arroja dinamita"] = {
165293,
},
["Dummy Aura - See Khadgar (Opening Portal)"] = {
165294,
},
["Cancel Dummy Aura - Dummy Aura - See Khadgar (Opening Portal)"] = {
165295,
},
["Rejillas ardientes"] = {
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
322432,
332912,
},
["Investigación: Tinta de medianoche"] = {
165304,
},
["Comunión con Nobundo"] = {
165306,
},
["Las tierras de la buena caza de Hemet: Hemet arroja botella"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
165877,
171058,
},
["Atacar con tierra"] = {
165318,
165322,
},
["Polillita reluciente"] = {
165319,
},
["Tempestad tormentosa"] = {
165329,
165330,
},
["Objeto - Bonificación de Guerrero T19 DPS 2P"] = {
165336,
165345,
212149,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["Maestría con escudo"] = {
165340,
},
["Sueño de dragón"] = {
165347,
385656,
},
["Barril de brebaje de Hemet"] = {
165348,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["Conductor desenfrenado"] = {
165350,
},
["Item - Warrior T17 Protection 4P Bonus"] = {
165351,
},
["Objeto - Monje T17 Maestro cervecero 4P Bonificación"] = {
165352,
},
["Objeto - Monje T17 Maestro cervecero 2P Bonificación"] = {
165353,
},
["Reflejos prestos"] = {
165356,
},
["Giro lacerante"] = {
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
["Activando torreta"] = {
165401,
},
["Objeto - Monje T17 Viajero del viento 4P Bonificación"] = {
165402,
},
["Objeto - Monje T17 Viajero del viento 2P Bonificación"] = {
165403,
},
["Item - Monk T17 Mistweaver 2P Bonus"] = {
165404,
},
["Lanzar hojas de sierra"] = {
165405,
},
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["Anomalía Arcana"] = {
165412,
165413,
165414,
1225330,
1225332,
1225561,
1225563,
1225586,
},
["Soplo helado"] = {
165416,
},
["Buscar animal"] = {
165417,
},
["Aura de esqueleto del vacío"] = {
165419,
},
["EspecialDesarmado con Tierra"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["Engendro sombrío"] = {
165428,
284743,
284745,
296844,
297007,
},
["Summon - Brigheye's Talbuk"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["Objeto - Druida T17 Feral 4P Bonificación"] = {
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
385724,
385726,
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
["Objeto - Brujo T17 Destrucción 4P Bonificación"] = {
165452,
},
["Objeto - Brujo T17 Destrucción 2P Bonificación"] = {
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
["Investigación: Tinta fangonegro"] = {
165466,
},
["Investigación: Tinta onírica"] = {
165467,
},
["Objeto - Mago T17 Escarcha 4P Bonificación"] = {
165469,
},
["Objeto - Mago T17 Escarcha 2P Bonificación"] = {
165470,
},
["Item - Mage T17 Arcane 2P Bonus"] = {
165475,
},
["Item - Mage T17 Arcane 4P Bonus"] = {
165476,
},
["Objeto - Pícaro T17 Combate 4P Bonificación"] = {
165478,
},
["Objeto - Pícaro T17 Combate 2P Bonificación"] = {
165480,
},
["Objeto - Pícaro T17 Sutileza 2P Bonificación"] = {
165482,
},
["Drama máximo"] = {
165483,
},
["Teletransportarse a Karabor"] = {
165484,
},
["Polvo para dormir"] = {
165488,
},
["Sleep Powder Visual"] = {
165489,
},
["Gesta de entrada en calor de la defensa de Karabor"] = {
165490,
},
["A toda marcha"] = {
165491,
177292,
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
["Invocar cortador"] = {
165496,
165709,
165725,
},
["Esfera de Sol"] = {
165497,
165498,
},
["El poderío de la Alianza: iniciar gesta final de Nagrand 6.0"] = {
165499,
},
["El poderío de la Alianza: gesta en rotación"] = {
165500,
},
["Eructo de Relámpago"] = {
165502,
165503,
},
["Rejuvenecimiento Mycena"] = {
165504,
},
["Furia de zarpa"] = {
165506,
165507,
178703,
268739,
268741,
268744,
456255,
},
["Cuchillos ligeros"] = {
165509,
},
["Riecráneos"] = {
165512,
},
["Objeto - Pícaro T17 Sutileza 4P Bonificación"] = {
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
["El poder de la Horda: Gesta en rotación"] = {
165522,
},
["Item - Hunter T17 Marksmanship 4P Bonus"] = {
165525,
},
["El poder de la Horda: Iniciar gesta final de Nagrand 6.0"] = {
165529,
},
["Versatilidad"] = {
165534,
165543,
165833,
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
["Patada de pezuña"] = {
165548,
374137,
},
["Escapar de la arena"] = {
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
["Remontar temporizador"] = {
165563,
},
["Investigación: Tinta de resplandor lunar"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["Patada de salto"] = {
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
["Remontar Chuleta de cerdo"] = {
165572,
},
["Objeto - Caballero de la Muerte T17 Profano 4P Bonificación"] = {
165574,
},
["Objeto - Caballero de la Muerte T17 Profano 2P Bonificación"] = {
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
["Trigger Biting Flurry"] = {
165592,
},
["Invocar pesadilla"] = {
165593,
168891,
200687,
322283,
322284,
322285,
344437,
344441,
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
["Reflejo exacto de la Efigie de ilusión"] = {
165596,
},
["Activador de área de Efigie de ilusión"] = {
165597,
},
["Trigger Iron Charge"] = {
165598,
},
["Beneficio de velocidad de persecución"] = {
165599,
},
["Talentos del nivel 1 desbloqueados"] = {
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
["Vínculos del vacío"] = {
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
["Invocar a guardia 3"] = {
165617,
},
["Invocar aberración fúngica"] = {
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
["Ingresan Maladaar y Qiana"] = {
165632,
},
["Ingresan Liadrin y Olin"] = {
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
["Matar a Chuleta de cerdo"] = {
165643,
},
["Plantar campo de minas"] = {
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
["Summon - Explosion"] = {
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
},
["Montando a Chuleta de cerdo"] = {
165665,
},
["Égida Arcana"] = {
165667,
214089,
},
["Almas aglomeradas"] = {
165668,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["Ráfaga de llama vil"] = {
165671,
221388,
221389,
},
["Ácido de llama vil"] = {
165673,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Besollama"] = {
165679,
},
["Latigazo del Vacío"] = {
165685,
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
["Terreno inestable"] = {
165686,
211750,
256801,
298650,
344503,
403207,
403212,
403214,
},
["Tótem de la Monstruosidad del Vacío"] = {
165689,
},
["Invocar a un tripulante herido"] = {
165690,
},
["Objeto - Monje Maestro cervecero WoD JcJ 2P Bonificación"] = {
165691,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["Monstruosidad del Vacío"] = {
165694,
},
["Mantener la invocación del tótem del Vacío"] = {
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
["Silencia las máquinas de guerra: Invoca a la máquina de guerra de la Horda de Hierro - Horda"] = {
165724,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["Aprender especialización de fortaleza: Guardias de la mina"] = {
165728,
},
["Seguidor: Kaz la Aulladora"] = {
165729,
},
["Forjar Tempestad"] = {
165756,
165759,
166649,
166768,
},
["Resucitar cadáver"] = {
165765,
},
["Telaraña envenenada"] = {
165776,
165777,
217382,
},
["Ráfaga de arañuelos"] = {
165780,
},
["Runa de voracidad infinita"] = {
165787,
165794,
},
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["Comunión con el Vacío"] = {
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
["Ritual de carbonización"] = {
165795,
},
["A la batalla"] = {
165796,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["Talbuk Telaari"] = {
165803,
},
["Vara de fuego de Maestro de guerra"] = {
165804,
},
["Invocar a Caragolpeada"] = {
165805,
172365,
172380,
},
["Tormenta del vacío"] = {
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
426806,
426819,
427353,
427354,
},
["Mejorar armar"] = {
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
185299,
189991,
244850,
244852,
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
["Escena: Llama prendida"] = {
165816,
},
["Ping Maraad - Starting Exarch Quests"] = {
165827,
},
["Carga de salto del creador de demonios + Súbete"] = {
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
["Enredaderas penetrantes"] = {
165839,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Venganza de la tierra"] = {
165843,
},
["Distinción del Gladiador"] = {
165844,
},
["Noche envolvente"] = {
165846,
165876,
},
["Jadear"] = {
165851,
169714,
217745,
},
["Hechizo de Atadura de viento"] = {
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
["Arrasado"] = {
165865,
165868,
},
["Romper puente"] = {
165867,
},
["Aspirador de vacío"] = {
165871,
},
["Elige a un compañero para invocar"] = {
165872,
},
["Salva de Descarga del Vacío"] = {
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
463104,
1239448,
1239451,
1240722,
1240735,
},
["Abandonar \"Llama prendida\""] = {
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
["Aura de brilloseta"] = {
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
["Firmeza de Gran Magullador"] = {
165898,
},
["Vida primigenia"] = {
165899,
},
["Refugio de Elune"] = {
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
["Embate rompetierra"] = {
165908,
},
["Llevando contenedor"] = {
165913,
},
["Aura de Shinri"] = {
165916,
},
["Magnificar... mejora"] = {
165918,
},
["Vi a Solis"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Esporplosión"] = {
165929,
173737,
427710,
441502,
441504,
445910,
1217589,
1280006,
},
["Aprender especialización de fortaleza: Carros de minería"] = {
165930,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["Cohete goblin"] = {
165932,
},
["Embate apabullatierra"] = {
165934,
165935,
166174,
166175,
},
["Aterrizaje del cohete goblin"] = {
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
312650,
322999,
324713,
326089,
330426,
330427,
330432,
339485,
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
238122,
287610,
},
["Cancelar raíces profundas"] = {
165953,
},
["Activando el cohete goblin"] = {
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
["Gato volador mágico"] = {
165974,
},
["Portal para iniciar la ordenanza de Morgak"] = {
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
["Montar máquina voladora"] = {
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
["Cancel Trail of Flame Visual"] = {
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
["Objeto - Cazador WoD JcJ 2P Bonificación"] = {
166005,
},
["Visión de túnel"] = {
166007,
},
["Portal de la Ordenanza de Morgak al final"] = {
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
["Abonado"] = {
166019,
},
["Objeto - Caballero de la Muerte WoD JcJ 2P Bonificación"] = {
166020,
},
["Golpe mórbido"] = {
166021,
},
["Flaming Boomspark (Cosmetic)"] = {
166023,
},
["Entrega de monedas de la Horda 10X"] = {
166025,
},
["Burninator Explodes (Cosmetic)"] = {
166026,
},
["Brillo Vacío"] = {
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
["¡Machaca!"] = {
166031,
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
["Mapa del tesoro: Pináculos de Arak"] = {
166049,
170684,
},
["Mapa del tesoro: Nagrand"] = {
166050,
170685,
},
["Mapa del tesoro: Jungla Tanaan"] = {
166051,
},
["Montar sobre vehículo (juguete de la fortaleza)"] = {
166052,
},
["Saltar desde avión"] = {
166053,
},
["Seguidor: Crindorada el Desollador"] = {
166054,
},
["Llenador de musgo"] = {
166055,
},
["Objeto - Caballero de la Muerte WoD JcJ Escarcha 4P Bonificación"] = {
166056,
},
["Despegue asistido de cohete"] = {
166058,
},
["Invoca a Maraad (Pelea con el jefe de Las Tierras Devastadas)"] = {
166059,
},
["Objeto - Caballero de la Muerte WoD JcJ Profano 4P Bonificación"] = {
166061,
},
["Sayón"] = {
166062,
},
["Objeto - Chamán WoD JcJ Restauración 4P Bonificación"] = {
166063,
},
["Montar sobre vehículo de Perno"] = {
166064,
},
["Brocha"] = {
166067,
294174,
},
["Kimzee's Flying Machine - Rivett"] = {
166068,
},
["Peluche de elekk"] = {
166071,
168849,
},
["Invoca Equipo de huida"] = {
166072,
},
["Invoca Equipo de huida (Hechizo inverso)"] = {
166073,
},
["Plantando baliza"] = {
166074,
1259434,
},
["Activando parapente"] = {
166083,
166091,
},
["Giro abrasador"] = {
166085,
396856,
},
["Venganza de tormenta"] = {
166087,
166093,
166114,
},
["Teletransporte fuera del Trono"] = {
166090,
},
["Fortaleza - Construcción - Mejora - Vehículo - Aparecer"] = {
166094,
},
["Cosmetic - Electric Explosion"] = {
166095,
166446,
282582,
},
["Item - Shaman WoD PvP Elemental 4P Bonus"] = {
166096,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison)"] = {
166097,
},
["Activador general 3"] = {
166098,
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
["Objeto - Chamán WoD JcJ Mejora 2P Bonificación"] = {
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
["Invoca: veneno"] = {
166108,
},
["Usar el catalejo"] = {
166109,
263113,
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
["Potenciar Poza emergente"] = {
166125,
},
["Seguidor: Roona"] = {
166126,
},
["Seguidor: Shelly Hamby"] = {
166127,
},
["Sosteniendo pelota"] = {
166129,
},
["Seguidor: Aprendiz de artificiero Andren"] = {
166130,
},
["Atropellar"] = {
166131,
166132,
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
["Dentoperla antiguo"] = {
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
["Seguidor: Rulkan"] = {
166141,
},
["Hechizo interactuar (Liberando)"] = {
166144,
},
["Char el Ardiente"] = {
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
["Invoca a Khaano 1"] = {
166151,
},
["Mutar potenciador: Salto (fortaleza)"] = {
166152,
},
["Mutar potenciador: Carrerilla (fortaleza)"] = {
166154,
},
["Mutar potenciador: Sanar (fortaleza)"] = {
166155,
},
["Aura de 1 segundo"] = {
166158,
},
["Summon Relic Bunny"] = {
166160,
166251,
},
["Aturdir + KB Inmune"] = {
166164,
},
["Seguidora: Abatha, la alquimista"] = {
166167,
},
["Resaca de conducto de energía"] = {
166169,
},
["Equilibrio"] = {
166176,
169482,
200576,
223256,
226745,
226773,
264351,
264352,
264353,
286027,
296665,
364489,
1294856,
1294860,
1294862,
1294864,
1294889,
},
["Bloqueo con escudo"] = {
166177,
},
["Venganza de Luz"] = {
166184,
},
["Ritual de vinculación: Reproducir escena - En el Infrapálido"] = {
166190,
},
["Ilusión de Reshad"] = {
166203,
},
["Rocas ogron"] = {
166206,
166208,
166209,
},
["Destrozar ilusión"] = {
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
["Feliz tiempo de fase de arena temprana"] = {
166216,
},
["Perturbar a los Machacasangre"] = {
166220,
166222,
},
["Armas mejoradas"] = {
166221,
195777,
},
["Canalización botani"] = {
166228,
},
["Sol botani"] = {
166229,
166231,
},
["Controlador de actor invocado"] = {
166235,
166236,
166237,
},
["Tromba del Vacío"] = {
166238,
278065,
278066,
278068,
278101,
304790,
304791,
439754,
443636,
443637,
443638,
443639,
451255,
451257,
457484,
457495,
1214742,
1214743,
1214744,
1214745,
1216699,
1216702,
1216705,
1216706,
1228133,
1228597,
1228864,
1238047,
1238050,
1242836,
1242837,
1242838,
1247080,
1260000,
},
["Zipline Stalker Visuals"] = {
166239,
},
["Área Tierrasombría"] = {
166240,
},
["Fase personal"] = {
166243,
166254,
166256,
348194,
},
["Llevar reliquia"] = {
166244,
},
["Eliminar fase personal"] = {
166245,
309517,
},
["Entrega de monedas 01 de la Alianza 5X"] = {
166246,
},
["Entrega de monedas de la Alianza 100X"] = {
166247,
166485,
167123,
167126,
177613,
},
["Abandonar a Roona"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["Portal del Moledor de Almas"] = {
166250,
},
["Ligando espíritus"] = {
166253,
},
["Evento de ola eliminado"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
},
["Fuerza Arcana"] = {
166289,
175848,
227045,
227046,
},
["Mordedura rabiosa"] = {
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
["Invoca a partidario Garfanegra"] = {
166297,
},
["Cancela todas las auras de objetivo"] = {
166299,
},
["Ala resplandeciente"] = {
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
["Invocación de Aliento Ecto"] = {
166307,
},
["Chorro de ectoplasma"] = {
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
["Mutar potenciador: Bifurcar (fortaleza)"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["Crédito de Bajo el Portal"] = {
166319,
},
["Misil Triturador de almas"] = {
166320,
166321,
},
["Aprender especialización de fortaleza: triturador de rocas"] = {
166323,
},
["Estado Triturador de almas"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["Olas de engendros"] = {
166333,
},
["Crédito Gul'dan libre"] = {
166334,
},
["Trigger Cho'gall"] = {
166337,
},
["Zona de truenos"] = {
166340,
166341,
166346,
},
["Iniciar crédito de bombas de maná"] = {
166343,
},
["Mordedura Flebotómica"] = {
166347,
166348,
},
["Fortaleza - Ataque - Haz que el sargento ignore el combate"] = {
166349,
},
["Explorando hacia adelante"] = {
166350,
},
["Garrison - Attack - Force Cast Make Sergeant Ignore Combat"] = {
166351,
},
["Robaalmas"] = {
166353,
214934,
},
["Grifo de poder"] = {
166355,
},
["Bastón de hechizos de fuego cristalizado"] = {
166356,
},
["Sangre de ogro"] = {
166357,
},
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Bastón de guerra con hoja grabada"] = {
166359,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["Enterramiento visual goren"] = {
166362,
},
["Escrito de las Sombras"] = {
166363,
},
["Invoca a Khaano en Corazón Exánime"] = {
166365,
173161,
175849,
},
["Cristal de arma"] = {
166366,
},
["Cristal de arma superior"] = {
166367,
},
["Suministros Riel Siniestro"] = {
166368,
166370,
},
["Invoca a Khaano a la Final"] = {
166383,
171553,
},
["Transición de fase Salvamascotas"] = {
166384,
},
["Saquear la colmena de abejas"] = {
166386,
},
["Logro de replicación"] = {
166391,
},
["Crédito Cho'gall libre"] = {
166392,
},
["Crédito Teron'gor libre"] = {
166393,
},
["Sepultando a los muertos"] = {
166394,
},
["Evento de ola: invocar a Reshad"] = {
166395,
},
["Bombardeo Arcano"] = {
166397,
166398,
166399,
166404,
200248,
216349,
216350,
216351,
219536,
},
["Llamaradas explosivas"] = {
166400,
},
["Portal Oscuro: agujas de poder S"] = {
166402,
},
["Radiancia ardiente"] = {
166403,
166405,
1277557,
},
["Objeto de fuerza: La saga de Terokk"] = {
166406,
},
["Portal Oscuro: Libertad de Cho'gall"] = {
166407,
},
["Portal Oscuro: Libertad de Teron'gor"] = {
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
["Potenciar reforzado"] = {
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
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["Runa de fortificación activa"] = {
166429,
},
["Cristal grabado"] = {
166430,
},
["Anuncio (Horda)"] = {
166431,
},
["Cristal volátil"] = {
166432,
},
["Depurar - Fortaleza - Empujar necesidad, Necesidad de Fras"] = {
166433,
},
["Lanza tortuosa"] = {
166436,
166440,
},
["Cancel No NPC Damage Below 45-90%"] = {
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
["Flecha inmovilizadora"] = {
166449,
},
["Summon Taxi Raven Mother - Master"] = {
166450,
},
["Visual Almas de Gul'dan"] = {
166453,
},
["Invoca vuelo de Dragón feérico al puesto de avanzada"] = {
166454,
},
["El secreto de Syth: invoca a Reshad"] = {
166455,
},
["Tormenta de dudas"] = {
166456,
166458,
},
["Rastros de arma - Guerrero - Furia"] = {
166457,
},
["Configurando"] = {
166459,
166470,
},
["Flor de malevolencia"] = {
166461,
166462,
},
["Pulverizador corrupto"] = {
166463,
},
["Evolución parasitaria: fuego"] = {
166467,
},
["Evolución parasitaria: escarcha"] = {
166468,
},
["Evolución parasitaria: arcano"] = {
166469,
},
["Vuelve al Campamento de Hablacuervos"] = {
166471,
},
["Invoca animación odiosa"] = {
166472,
},
["Crisálida de pensamiento"] = {
166474,
},
["Afinidad de fuego"] = {
166475,
},
["Afinidad de escarcha"] = {
166476,
},
["Afinidad arcana"] = {
166477,
429540,
},
["Tormento liberado"] = {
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
["Runa de nulificación potenciada"] = {
166482,
},
["Entrega de monedas 02 de la Alianza 5X"] = {
166483,
},
["Cazadores de eco: invoca a Reshad"] = {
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
["Emitiendo desafío"] = {
166508,
},
["¡A la cantera!"] = {
166511,
169259,
},
["¡Al estadio!"] = {
166512,
169258,
},
["Entregar ofrenda de paz"] = {
166515,
},
["Una reunión de sombras: invoca a Reshad"] = {
166521,
},
["Parras devastadoras"] = {
166522,
170025,
361589,
},
["Una reunión de sombras: invoca a Percy"] = {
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
["Cucarachas tostadas crujientes"] = {
166532,
166684,
},
["Pinchos de rata"] = {
166536,
},
["Carro (Alianza)"] = {
166537,
},
["Carro (Horda)"] = {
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
["Chuletas de jabalí carbonizadas"] = {
166540,
166687,
},
["Fortaleza - Empujar anuncio - Narrativa - Reunión de guardias"] = {
166541,
},
["Cañón de metralla"] = {
166543,
166545,
166595,
},
["Vista lejana"] = {
166546,
166846,
166847,
166848,
},
["Una reunión de sombras: invoca a Iskar"] = {
166548,
},
["Abandonar \"Batalla de los Pináculos\""] = {
166549,
},
["Voltear carta"] = {
166550,
},
["Una reunión de sombras: invoca a Raastok"] = {
166552,
},
["Una reunión de sombras: invoca a Kura"] = {
166553,
},
["Aro de canibalismo"] = {
166556,
},
["¡Apuntando!"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins con hombros devotos"] = {
166563,
},
["Explosión de escoria"] = {
166565,
166570,
166571,
167370,
203607,
203608,
},
["Invoca a jefe Enavra"] = {
166575,
},
["Cosmético de invocación de Enavra"] = {
166576,
},
["Invoca acólito Hablacuervos"] = {
166577,
168216,
168249,
},
["Llevando la mena potenciada"] = {
166579,
},
["Montar el vehículo del invocador"] = {
166581,
168344,
},
["Calma mortal"] = {
166587,
262228,
314522,
},
["Kit de pulido de la armadura del vindicador"] = {
166592,
},
["Anuncio (Alianza)"] = {
166596,
},
["Cosmetic - Ogre Earth Channel (Omni w/World effects)"] = {
166597,
},
["Fuerza al jugador a invocar a Ka'alu"] = {
166602,
},
["Vientos tempestuosos"] = {
166603,
262647,
262652,
1288864,
1288869,
1288873,
1288874,
1288885,
1289754,
1289755,
1289756,
1289758,
1289761,
1310720,
1311805,
1311808,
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
265311,
},
["Mascota activa"] = {
166615,
},
["Rocío vil"] = {
166620,
},
["Canalización de magma"] = {
166622,
166816,
},
["Soldado aficionado"] = {
166626,
},
["Bilis venenosa"] = {
166629,
},
["Cazadores de eco: invoca a Percy"] = {
166630,
},
["Escudo de impacto ablativo"] = {
166634,
},
["Objeto - Druida T17 Feral 4P Conductor Proc extra"] = {
166639,
},
["El destino de Sombraluna"] = {
166644,
},
["Fortaleza - Ataque - Lugareño aterrorizado1 - Objetivo actual"] = {
166645,
},
["Evento de ola: invocar a Percy"] = {
166647,
},
["Alijo de Machacasangre"] = {
166648,
},
["Baluarte demoníaco"] = {
166650,
},
["Fortaleza - PNJ aterrorizado"] = {
166651,
},
["Destruyendo cristal"] = {
166653,
167628,
},
["Fortaleza - PNJ aterrorizado, Poste"] = {
166654,
},
["Rocas voladoras"] = {
166656,
166667,
},
["El secreto de Syth: invoca a Percy"] = {
166657,
},
["Parras pegajosas"] = {
166658,
166659,
166662,
},
["Depurar - Fortaleza - Empujar necesidad - Granjero aterrorizado, siguiendo"] = {
166663,
},
["Cosmetic - Daze (Permanent - Head Swirl Only)"] = {
166665,
},
["Dar objeto - Espada de Strumner"] = {
166666,
},
["Carta de augurios"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["Transformación de Socrethar"] = {
166672,
},
["1H Golpe cuerpo a cuerpo"] = {
166674,
},
["Objeto - Druida T17 Balance 4P Bonificación"] = {
166677,
},
["Error si no es líder"] = {
166678,
},
["Fortaleza - Empujar Anuncio - Lugareño aterrorizado, seguir"] = {
166681,
},
["Puente en llamas"] = {
166683,
166685,
166721,
166730,
},
["Pinchos de rata escabechados"] = {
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
305600,
},
["Gatillo de ruido del ascensor"] = {
166694,
},
["Página de diario andrajoso"] = {
166697,
},
["Depurar - Fortaleza - Lugareño aterrorizado2"] = {
166699,
},
["\"Construye tu cuartel\" - Repuesto"] = {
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
["Arrojar mena"] = {
166711,
174877,
},
["Depurar - Fortaleza - Lugareño aterrorizado1 Lugareño aleatorio"] = {
166713,
},
["Invocar Panza de rana"] = {
166717,
166718,
},
["Organismo vivo"] = {
166719,
},
["Magma en llamas"] = {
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
["Lluvia congelada"] = {
166723,
166726,
166913,
},
["Fortaleza - Añadir icono de viñeta - Lugareño aterrorizado"] = {
166724,
},
["Marcar Burrian Partecarbón"] = {
166741,
166747,
166763,
},
["Cosmetic Ogre Hammer"] = {
166742,
},
["Ocultar pollitos"] = {
166745,
},
["Invoca - Marino de la Horda 001"] = {
166746,
},
["Mutar potenciador: escudo (fortaleza)"] = {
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
["Rajadura sangrienta"] = {
166767,
273316,
348385,
},
["Depurar - Fortaleza - Lugareño aterrorizado3 (Siguiendo jugador)"] = {
166775,
},
["Palabras legítimas"] = {
166780,
},
["Corredor de carreras de la Alianza"] = {
166784,
},
["Garfarañazo"] = {
166786,
},
["Viento céfiro"] = {
166789,
166811,
176265,
176266,
177139,
177142,
},
["Invocación a Garfarañazo"] = {
166790,
},
["Fase Hermana de secretos"] = {
166791,
},
["Garfarañazo llama bebés"] = {
166792,
166793,
166807,
},
["Torrente abisal"] = {
166797,
166799,
},
["Reúne viento viviente"] = {
166798,
},
["Espectrogrificador 12000"] = {
166806,
},
["Amor de bebé"] = {
166808,
},
["Invoca al maestro del acero anciano"] = {
166809,
},
["Doble de Bomba va"] = {
166810,
},
["Llamas de las Sombras"] = {
166813,
},
["Vestigios de vileza"] = {
166814,
},
["Corredor de carreras de la Horda"] = {
166819,
},
["Teletransportador de arena: atrás"] = {
166823,
},
["Teletransportador de arena: adelante"] = {
166824,
},
["Línea de meta (Alianza)"] = {
166825,
},
["Resolución llameante"] = {
166831,
},
["Rastreo vil"] = {
166832,
},
["Cancelar Rastreo vil"] = {
166834,
},
["Invoca a Thrall (Pelea con el jefe de Las Tierras Devastadas)"] = {
166843,
},
["Línea de meta (Horda)"] = {
166851,
},
["Llevando cajón (Enano hombre)"] = {
166852,
},
["Pelando"] = {
166853,
166857,
166858,
315240,
},
["Teletransportador de arena: adentro"] = {
166854,
},
["Tomando la caña de pescar"] = {
166856,
167103,
},
["Sonido de la multitud para la muerte de Vul'gor"] = {
166860,
},
["Sonido de la multitud para la muerte de Kargath"] = {
166861,
},
["Demonio interno"] = {
166862,
181606,
181608,
225198,
242951,
253765,
272176,
272178,
272182,
337313,
389693,
390137,
390139,
390145,
},
["Invoca a Nobundo en el Trono"] = {
166863,
},
["Problemas de abandono"] = {
166867,
},
["Piromaníaco"] = {
166868,
},
["Vindicador Nobundo te sigue."] = {
166870,
},
["Inestabilidad arcana"] = {
166872,
390661,
},
["Rayo psicológico"] = {
166873,
166874,
166887,
166889,
167284,
167285,
167286,
},
["Cancelar auras de seguidores"] = {
166876,
},
["Renovar de Pozo de Luz"] = {
166879,
},
["Fingir muerte permanente (con láser)"] = {
166880,
166883,
166884,
},
["Objetivo - Pícaro T17 Asesinato 4P Bonificación"] = {
166886,
},
["Fase Terokk Ch. I"] = {
166888,
},
["Invoca a Drek'thar en el Trono"] = {
166890,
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
["Tiro ralentizador"] = {
166906,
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
["Invoca a Ka'alu, la Madre cuervo"] = {
166924,
},
["Cosmetic Feign Death"] = {
166925,
246019,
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
["Canto de batalla"] = {
166932,
},
["Reunión de la Luz"] = {
166933,
166939,
168035,
},
["Vientos vigorizantes"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["Hurgando..."] = {
166966,
},
["Cerca de Terraza del Alba"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["Trigger Multi Spells - Darktide Roost - Accept Quest - Q34450 (Rylak Rescue)"] = {
166974,
},
["Vendaval furibundo"] = {
166976,
1299561,
1299626,
1299628,
1299646,
1303627,
},
["Espada exarca"] = {
166978,
},
["Céfiro cortante"] = {
166981,
266029,
},
["Invoca a Ánima (monta a lo alto del Nido Marea oscura)"] = {
166983,
},
["Tornado aullador"] = {
166984,
166986,
},
["Invoca al Añoñador"] = {
166987,
},
["Selector de Nuke"] = {
166989,
},
["Surco"] = {
166997,
167006,
167007,
},
["Presencia acechadora"] = {
167009,
167010,
},
["Comando de relámpago"] = {
167014,
},
["Llave de grillete"] = {
167020,
},
["Estandarte macabro"] = {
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
["Cisterna de escoria"] = {
167034,
167035,
167036,
167038,
167041,
},
["Sorcerer King Spawn"] = {
167047,
},
["Teletransporte del rey a la arena"] = {
167048,
},
["Conversación de introducción a la arena"] = {
167052,
},
["Conversación Vul'gor derrotado"] = {
167059,
},
["Salto bajo"] = {
167063,
167064,
167066,
167067,
},
["Carga doble"] = {
167065,
},
["Machaque ancestral"] = {
167068,
},
["Aliento retorcido"] = {
167071,
167072,
},
["Cho'gall escapa de la explosión"] = {
167073,
},
["Conversación de Cho'gall escapó"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["Cancela Aura Piedra del vacío"] = {
167083,
},
["Vientos corruptos"] = {
167085,
167086,
167087,
237247,
},
["Cazadora de las Sombras Kajassa: 1H Muerte instantánea por combate cuerpo a cuerpo"] = {
167099,
},
["Cazadora de las Sombras Kajassa: 2H Muerte instantánea por combate cuerpo a cuerpo"] = {
167101,
},
["Quemar cadáver de anciano"] = {
167108,
169216,
170769,
},
["Picadura terminal"] = {
167109,
175675,
},
["Sarpullido colosal"] = {
167110,
167111,
},
["Taxi: Fortaleza Sombraluna a Nidal Marea Oscura, Valle Sombraluna"] = {
167114,
},
["Invocar a Trixxy Soplosoldado"] = {
167116,
167154,
167160,
},
["Invocar a Dilbert Tiramanitas"] = {
167117,
167173,
167174,
167175,
},
["Entrega de monedas 03 de la Alianza 5X"] = {
167121,
},
["Entrega de monedas 04 de la Alianza 5X"] = {
167124,
},
["Brillo Vacío pequeño"] = {
167127,
},
["El Rey Garra: Comenzar"] = {
167128,
},
["Frenesí zumbante"] = {
167130,
},
["Trinchando Carne"] = {
167133,
},
["¡Protejan a la reina!"] = {
167136,
167137,
},
["El Rey Garra"] = {
167138,
},
["El Rey Garra: Invocar vehículo"] = {
167140,
},
["¡Apuñalado por la espalda!"] = {
167142,
},
["Ver aparato láser"] = {
167144,
},
["Taxi: Fortaleza Pirofrío a Nidal Marea Oscura, Valle Sombraluna"] = {
167149,
},
["Invocar a Azuka"] = {
167157,
},
["El Rey Garra: Salir del Teletransporte"] = {
167162,
},
["Invocar escena en el cliente del juego: Cuervos"] = {
167163,
},
["Placaje sísmico"] = {
167164,
},
["Astucia de Rylak"] = {
167165,
},
["Summon Conversation Bunny"] = {
167166,
},
["Crédito de punto de control"] = {
167168,
168792,
},
["Teletransporte a Primasol"] = {
167169,
},
["Invocar brutalizador Primasol"] = {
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
["Activar a Khadgar 01"] = {
167183,
},
["Activar a Khadgar 02"] = {
167184,
},
["Explosión de bomba dispersiva"] = {
167185,
},
["Azote arcano"] = {
167186,
387067,
422813,
},
["Wor'var: Motivar peón"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["¡De vuelta a la base!"] = {
167193,
169295,
},
["Canalizar Tormenta"] = {
167196,
},
["Cultivar vides"] = {
167197,
},
["Herida arcana"] = {
167200,
225857,
},
["Enfoque de los Elementos"] = {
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
["Teletransportarse fuera: Horda"] = {
167220,
},
["Teletransportarse fuera: Alianza"] = {
167221,
},
["Seguidor: Luchador de foso Vaandaam"] = {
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
["Cadena - Base a Cuello"] = {
167235,
},
["Activador de túnel"] = {
167236,
},
["Aura de prueba - Ver a Shelly Hamby (Completar misión - Juego de espinas)"] = {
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
["Apuñalado con lanzas"] = {
167248,
},
["Anzuelos de acero"] = {
167252,
167255,
},
["Cenizas de A'kumbo"] = {
167253,
},
["Test Axis State"] = {
167256,
},
["Fortaleza - Ataque - Lugareño aterrorizado en Tow"] = {
167258,
},
["Petroglífico Lobo Gélido Obsidiano"] = {
167262,
},
["Invocar a Flint Sombramás"] = {
167263,
},
["Crédito por muerte: viste la reunión del Señor de la guerra"] = {
167265,
},
["Flor generosa de Ba'ruun"] = {
167268,
},
["Golpeador"] = {
167269,
168988,
},
["Golpes fuertes"] = {
167272,
168989,
366823,
},
["Susurros de Rai'vosh"] = {
167273,
},
["Invocar a Petal sangriento"] = {
167274,
},
["Espíritu de Shinri"] = {
167275,
174004,
},
["Talbuk guardián"] = {
167276,
},
["Enfrentándose a la depuración"] = {
167278,
},
["Ataque temerario"] = {
167287,
},
["Teletransportar de regreso"] = {
167288,
},
["Invocar jaula de Y'kish"] = {
167289,
},
["Abandonar teletransporte"] = {
167292,
208630,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["Lanzar hacia adelante"] = {
167299,
},
["Quitando cristales"] = {
167301,
},
["Activador general 70 a sí mismo y a las invocaciones"] = {
167303,
},
["Montar a la Madre de linaje devastadora"] = {
167307,
},
["Mina de proximidad explota"] = {
167308,
},
["Crédito por muerte: Magnaron colosal"] = {
167310,
},
["Soul Well Cosmetics"] = {
167312,
},
["Crédito por muerte: Fundición de Roca Negra"] = {
167313,
},
["Mata al centésimo: Invocar combatiente"] = {
167314,
},
["Base de la Horda defendida"] = {
167315,
167425,
},
["Caída de Terokk: Comenzar"] = {
167316,
},
["Avatar de Terokk: comenzar"] = {
167317,
},
["Machacado"] = {
167318,
173037,
213050,
254875,
285671,
289858,
294645,
294928,
300895,
342396,
428887,
1241844,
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
["Langostrokmancia"] = {
167326,
},
["Vuelo del puesto de avanzada hacia Desafío de la Sombra"] = {
167328,
167360,
},
["Mordedura de denteviento"] = {
167329,
167334,
},
["Carga camorrista"] = {
167331,
},
["Chain Lightning test"] = {
167332,
},
["Caída de Terokk"] = {
167333,
},
["Caída de Terokk: Invocar vehículo"] = {
167335,
},
["Zomstrok"] = {
167336,
},
["Crédito por muerte: Puertas de Tanaan"] = {
167337,
},
["Invocar a Marblanco"] = {
167338,
},
["Invocar a Bandolero"] = {
167339,
167340,
},
["Debilitando a Gas"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["Aura de bondad de Juan"] = {
167349,
},
["Urzael en llamas"] = {
167356,
},
["Gorgrond - Mill Treasure Barrier - B1 - Force Cast on Vehicle"] = {
167359,
},
["Estrella de hierro pequeña"] = {
167362,
},
["Invocar moco fundido"] = {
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
["Súper golpe"] = {
167385,
},
["Summon Spawn of Magmire"] = {
167386,
167387,
167388,
},
["Rebrote otoñal"] = {
167389,
},
["Rebrote del bosque"] = {
167390,
},
["Summon Spawn of Spawn of Magmire"] = {
167391,
167393,
167396,
},
["Rebrote de alga"] = {
167392,
},
["Rebrote de Sombranoche"] = {
167394,
},
["Rebrote pícaro"] = {
167395,
},
["Rebrote de sol"] = {
167397,
},
["Haz como un árbol"] = {
167399,
},
["Patada frontal"] = {
167404,
},
["Caída de Terokk: transformarse a Maldecido"] = {
167408,
},
["Beneficio de versatilidad"] = {
167409,
},
["Reloj de Khadgar"] = {
167410,
167421,
167459,
167461,
},
["Tiempo bloqueado"] = {
167413,
419132,
},
["Caldera de poder"] = {
167414,
},
["Gorgrond - Barrera de tesoro de molino - Abrir Método y Validar"] = {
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
["Rugido tembloroso"] = {
167427,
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
228142,
290725,
397747,
},
["Fail - Krika Says Random Failure Text"] = {
167450,
},
["Crédito de incienso"] = {
167452,
},
["Caída de Terokk: desmayo"] = {
167454,
},
["Estallido de las Sombras"] = {
167458,
176236,
},
["Cosmetic - Void Explosion Self"] = {
167460,
},
["Interacción de cristal del Vacío"] = {
167462,
},
["Activar a Rokhan"] = {
167464,
},
["Cañón destructor"] = {
167466,
167467,
167468,
167471,
282153,
282182,
283004,
287851,
287890,
288166,
289928,
290502,
290704,
},
["Dirigir la Tierra"] = {
167470,
199207,
},
["Atascado con lanza"] = {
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
["Scroll Credit"] = {
167482,
},
["Lanzar Plumas sacras"] = {
167488,
167489,
},
["Plumas sacras"] = {
167490,
},
["Crédito de las plumas"] = {
167491,
},
["Añadir agua bendita"] = {
167493,
},
["Agua bendita añadida"] = {
167494,
},
["Crédito de agua bendita"] = {
167495,
},
["Agua bendita"] = {
167496,
},
["Crédito por hablar con Boca Siniestra"] = {
167500,
176304,
},
["Play Client-Side Scene: Mangled Gronn"] = {
167506,
},
["Invoca a Krikka"] = {
167507,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["Force Cast Summon Krikka"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["De hierro"] = {
167513,
167515,
167524,
},
["Facultades completamente desbloqueadas"] = {
167517,
167518,
168021,
},
["Trampa para rylaks"] = {
167520,
},
["Invocar a Mano Destrozada"] = {
167521,
},
["La orden del Rey Garra"] = {
167522,
},
["Ojos"] = {
167536,
},
["Impacto de Orbe de sangre"] = {
167540,
},
["Hender"] = {
167544,
198496,
268091,
350732,
400417,
1235552,
1235554,
1235555,
},
["Desenganchar"] = {
167545,
},
["Force Cast - Summon Greblin Fastfizzle (Quest Giver)"] = {
167546,
},
["Caída de Terokk: Invocar a Lítico"] = {
167548,
},
["Teletransportar altar"] = {
167550,
},
["Canalizar orbe de Foso Sangrante"] = {
167551,
},
["Altar del Foso Sangrante FX (Vert)"] = {
167552,
},
["Hueso hallado"] = {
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
["Picotero el Majestuoso"] = {
167568,
},
["Elekk herido"] = {
167570,
},
["Foco de aluvión congelado"] = {
167572,
},
["Abrir a la fuerza"] = {
167573,
},
["Caída de Terokk: invocar guardia de la Garra"] = {
167574,
},
["Activador general 1 a Rexxar"] = {
167575,
},
["Invoca a Drek'thar en el Bosque de espíritus"] = {
167578,
},
["Invoca a Nobundo en el Bosque de espíritus"] = {
167579,
},
["Invoca a Ka'alu"] = {
167580,
168579,
174120,
},
["Force Cast Summon Ka'alu"] = {
167581,
},
["Aullido primigenio"] = {
167583,
},
["Estallido por sobrecalentamiento"] = {
167589,
},
["Amputación de Puño de hojas"] = {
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
["Viaje personalizado en Mecatrituradora"] = {
167608,
},
["Firefly Scene"] = {
167611,
},
["Fortaleza - Empujar necesidad - Salida de leñador"] = {
167612,
},
["Pico filoso"] = {
167614,
},
["Golpe Resonante"] = {
167616,
},
["Luchar a muerte"] = {
167624,
167751,
167776,
},
["Pluma sangrienta"] = {
167625,
167626,
167627,
},
["Aura de prueba - Ver a Greblin Silbaveloz (Precipicio roto)"] = {
167635,
},
["Cancel Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167636,
},
["Salir del Riel siniestro"] = {
167638,
167639,
167644,
167645,
},
["Estallido de púas"] = {
167642,
},
["Seguidor: Blook"] = {
167643,
},
["Soltar púas"] = {
167647,
167648,
167649,
167650,
},
["Activar todas las pilas de ceniza"] = {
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
["Dormir sentado"] = {
167659,
279653,
},
["El Riel siniestro"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["Rompiendo la marea oscura"] = {
167673,
},
["Aliento solar"] = {
167679,
167687,
1242138,
},
["Deflagración de roca"] = {
167681,
472370,
},
["Item - Priest T17 Holy 4P Bonus"] = {
167684,
},
["Fortaleza - Construcción - Sin movimiento"] = {
167685,
},
["Evento de Hansel"] = {
167689,
},
["Darktide Kill Credit"] = {
167692,
167750,
167964,
170521,
170614,
170870,
171115,
},
["Item - Priest T17 Discipline 4P Bonus"] = {
167694,
},
["Pensamientos claros"] = {
167695,
},
["Item - Paladin T17 Holy 4P Bonus"] = {
167697,
},
["Bandera de evento de Hansel"] = {
167698,
},
["Item - Shaman T17 Restoration 4P Bonus"] = {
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
["Item - Druid T17 Restoration 4P Bonus"] = {
167714,
},
["Sabiduría de la Naturaleza"] = {
167715,
177794,
},
["Guía de Chi-Ji"] = {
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
["Niño espantoso"] = {
167731,
},
["Trampa armada"] = {
167733,
},
["¡Herido!"] = {
167734,
172200,
1297031,
},
["Entrega de monedas 04 de la Horda 5X"] = {
167735,
},
["Entrega de monedas 04 de la Horda 25X"] = {
167736,
},
["Entrega de monedas 04 de la Horda 100X"] = {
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
["Un posible aliado: arrebatador de escenas"] = {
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
["Golpe decapitante"] = {
167753,
},
["Arrastrar roca grande"] = {
167754,
},
["Buscador de cornadas"] = {
167755,
167759,
167762,
167765,
167767,
},
["Fortaleza - Portador de confalón - Horda"] = {
167758,
},
["Marcar a jefe para lanzar"] = {
167760,
},
["Cosmetic Gore Howl"] = {
167761,
},
["Extraer viento"] = {
167763,
},
["Ping Gore Seeker Stalker"] = {
167766,
},
["Reproduce introducción de Khadgar"] = {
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
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Fortaleza - Portador de confalón - Horda (en persona)"] = {
167779,
},
["Gafas de sol de ogro"] = {
167780,
},
["Tajo de vendaval"] = {
167781,
268403,
268419,
},
["Visual de marcado"] = {
167790,
},
["Cuchilla de huracán"] = {
167791,
},
["Entrega de monedas 03 de la Horda 5X"] = {
167793,
},
["Entrega de monedas 03 de la Horda 25X"] = {
167794,
},
["Entrega de monedas 03 de la Horda 100X"] = {
167795,
},
["Entrega de monedas 02 de la Horda 5X"] = {
167796,
},
["Entrega de monedas 02 de la Horda 25X"] = {
167797,
},
["Entrega de monedas 02 de la Horda 100X"] = {
167798,
},
["Entrega de monedas 01 de la Horda 5X"] = {
167799,
},
["Entrega de monedas 01 de la Horda 25X"] = {
167800,
},
["Entrega de monedas 01 de la Horda 100X"] = {
167801,
},
["Invoca marrano picovaja"] = {
167802,
},
["Visual de Jennica"] = {
167804,
},
["Invoca a Velonara"] = {
167805,
},
["Matanza piadosa"] = {
167806,
171961,
},
["Marcar a jefe para carga de salto"] = {
167813,
},
["Azuka Filofurioso"] = {
167816,
},
["Invocar a Hulda"] = {
167818,
},
["Funda de arma de ogro"] = {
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
["Destruir cristal de almas"] = {
167832,
},
["Gafas de hipnosis"] = {
167833,
},
["Portal a Gorgrond"] = {
167835,
373516,
},
["Permite la misión del seguidor de Tormmok"] = {
167837,
},
["Hipnotizar alimaña"] = {
167839,
},
["Seguidor: Tormmok el Alto Centurión"] = {
167843,
},
["Taxi: Fortaleza Sombraluna a Precipicio roto, Nagrand"] = {
167848,
},
["Marco de unidad"] = {
167854,
177684,
244310,
252157,
262260,
},
["Fortaleza - Portador de confalón - Ubicación de Aura"] = {
167858,
},
["Portal a Talador"] = {
167859,
},
["Portal a Nagrand"] = {
167861,
1223329,
},
["Tog el Desgarratierra"] = {
167863,
},
["Fortaleza - Establece combate Ignmás"] = {
167864,
},
["Murmullo de Murmur"] = {
167865,
},
["Saqueo y botín"] = {
167874,
167875,
167876,
},
["Cadena de arrastre"] = {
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
["Roca Negra: armando prisioneros (A)"] = {
167887,
},
["Animación pequeña de Khadgar"] = {
167890,
},
["Animación grande de Khadgar"] = {
167891,
},
["Leñar"] = {
167895,
167896,
167897,
168641,
},
["Buscar madera para fortaleza"] = {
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
["Caída de Terokk: Desmayo prolongado"] = {
167901,
},
["Retardador de llama vil"] = {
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
["Invocar combatiente bruto"] = {
167918,
167939,
},
["Marcar a invocador de combatiente"] = {
167919,
},
["Matar a combatiente invocado"] = {
167921,
273037,
365893,
},
["Poder"] = {
167922,
183130,
204277,
282002,
282003,
283845,
283846,
289670,
289671,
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
345366,
346418,
347725,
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
["Reúnete conmigo en la caverna: aceptar misión"] = {
167925,
},
["Invocar combatiente de caballería"] = {
167930,
167938,
},
["Un portador digno: Fase Aura"] = {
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
["Iniciar embarque"] = {
167940,
},
["Un portador digno: teletransporte"] = {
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
["Investigación: Tinta de vinculaguerra"] = {
167948,
167950,
},
["Muerte de Alma atormentada"] = {
167951,
199383,
},
["Visual de hacha de peón"] = {
167957,
},
["Mata al centésimo: Teletransporte al centro"] = {
167960,
},
["Invocar a leñador peón de la Horda"] = {
167961,
168043,
168200,
170206,
170501,
},
["Invocar selector de facción de leñador"] = {
167962,
167970,
168202,
170162,
170499,
},
["Early Cave-In Phase Time"] = {
167963,
},
["Terreno de zarza"] = {
167966,
167967,
167977,
177497,
},
["Estrella de oro"] = {
167971,
289409,
},
["Escalada de leñador"] = {
167972,
167974,
},
["Área de emboscada"] = {
167973,
},
["Parte de arriba del tanque"] = {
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
["Brebaje delicioso"] = {
167982,
306525,
},
["Detén al Arakkoa"] = {
167990,
},
["Post Wave Event Conversation"] = {
167991,
},
["Llamar al vindicador Mo'mor"] = {
167995,
},
["Avatar de Terokk: invocar vehículo"] = {
167996,
},
["Llamar a cazadora de las Sombras Kajassa"] = {
167997,
},
["Lanzallamas de fortaleza de engranajes"] = {
168000,
},
["Entrega"] = {
168001,
168107,
221834,
311516,
311517,
322138,
399291,
412811,
441163,
441164,
441165,
441166,
},
["Aterrizado"] = {
168007,
168106,
},
["Poderío de los Grito de Guerra"] = {
168008,
168620,
},
["Parche de flecha"] = {
168012,
},
["Invoca a Ka'alu, la Madre Cuervo"] = {
168014,
168470,
177344,
},
["Summon Windswept Raven Mother - Master"] = {
168022,
},
["Pinchwhistle Gearworks Flamethrower - Master (ELP)"] = {
168024,
},
["Mochila de leñazote"] = {
168026,
170069,
},
["Sierra de mano de leñazote"] = {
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
["Piel zarza"] = {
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
263632,
408911,
411817,
413411,
413542,
450155,
455799,
457514,
457517,
457518,
457695,
457705,
457709,
457716,
457738,
457739,
457744,
457745,
457746,
457747,
457748,
457749,
457750,
457751,
457752,
457753,
457802,
459344,
464613,
1277032,
1277034,
},
["Battle of the Spires - Spawn Boss"] = {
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
["Llama a los héroes"] = {
168065,
},
["Cosmetic - HoldRifle and Shoot A"] = {
168068,
},
["Cosmetic - Shoot A"] = {
168069,
},
["Llama a los elementos"] = {
168070,
},
["Heal Cosmetic"] = {
168074,
168075,
168076,
},
["Battle of the Spires - Summon Champion"] = {
168077,
},
["Revitalización"] = {
168082,
212040,
358954,
368910,
397363,
1259739,
1259743,
1259774,
},
["Grito de ruptura"] = {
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
["Pared arcana"] = {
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
["Activador de área Quemador de espora"] = {
168100,
},
["Aullido perturbador"] = {
168104,
178522,
196543,
255899,
357943,
},
["Mareas rápidas"] = {
168105,
},
["Talentos del nivel 2 desbloqueados"] = {
168109,
},
["Talentos del nivel 3 desbloqueados"] = {
168110,
},
["Talentos del nivel 4 desbloqueados"] = {
168111,
},
["Talentos del nivel 5 desbloqueados"] = {
168113,
},
["Talentos del nivel 6 desbloqueados"] = {
168114,
},
["Crear guante"] = {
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
},
["Funda tu fortaleza"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["El delicado ensamblaje de Didi"] = {
168121,
169078,
},
["Tomar llaves"] = {
168122,
233981,
},
["¡Cargar!"] = {
168125,
169784,
183682,
},
["Lanzador de napalm"] = {
168127,
},
["Bastón de forjador de cristales"] = {
168130,
},
["Avatar de Terokk"] = {
168131,
174708,
},
["Establecer fase"] = {
168136,
},
["Avatar de Terokk: desaparecer fase AICast"] = {
168140,
178794,
},
["Establecer nivel"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168245,
168389,
},
["Escena de curiana"] = {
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
["Transportando calabacín"] = {
168166,
172879,
246680,
},
["Machaque gronn"] = {
168167,
168227,
},
["Despawn Self"] = {
168169,
168649,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["Cara"] = {
168171,
168173,
367466,
},
["Reciclar"] = {
168178,
168179,
168180,
174798,
176598,
200193,
200355,
205775,
209157,
220971,
220972,
220973,
},
["Arena Credit"] = {
168182,
},
["Trigger Charge"] = {
168185,
},
["Cargar saco"] = {
168189,
172964,
},
["Dionor resucitado"] = {
168190,
},
["Visual de tumba"] = {
168193,
},
["Canalización del nigromante"] = {
168194,
},
["Carrying Squash 2"] = {
168195,
},
["Misil de canalización del nigromante"] = {
168196,
},
["Cohete guiado X-57 \"En el blanco\""] = {
168207,
378089,
},
["Taxi: Fortaleza Pirofrío a Precipicio roto, Nagrand"] = {
168209,
},
["Invocar salto de objetivo"] = {
168211,
},
["Colisión de Estrella de hierro"] = {
168217,
168218,
179530,
179531,
},
["Rayo descombobulador preservado"] = {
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
["Amarre de hierro"] = {
168251,
168252,
},
["¡Despegue!"] = {
168253,
184194,
246719,
291613,
},
["Jalando"] = {
168254,
168256,
254149,
254166,
324361,
324363,
},
["Visual de levantamiento de ogro"] = {
168260,
},
["Marcar Filo de truenos"] = {
168262,
},
["Marca de Filo de truenos periódica"] = {
168263,
},
["Garrison - Attack - Victory - Horde - Medium"] = {
168265,
},
["Garrison - Attack - Victory - Horde - Low"] = {
168266,
},
["Activar al Celador olvidado"] = {
168267,
},
["Cosmetic Channeling"] = {
168271,
},
["Ensamblaje olvidado"] = {
168272,
168276,
},
["Summoned Dionor Perma FX"] = {
168277,
},
["Sonido armonioso de Kargath"] = {
168278,
},
["Activa Energizador olvidado"] = {
168281,
},
["Marcar acólito"] = {
168282,
},
["Unidad de carga flotante"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["Avatar de Terokk: muerte de Kargath"] = {
168287,
170424,
170439,
},
["Hechizo de modelo de arqueología"] = {
168289,
},
["Hacha Lobo Gélido con colmillos marcados"] = {
168290,
},
["Talla adornada de linaje Lobo Gélido"] = {
168291,
},
["Zuecos de Nieve de piel de lobo"] = {
168292,
},
["Tambores Anunciaguerras"] = {
168293,
},
["Churinga gritadora"] = {
168294,
},
["Pica ceremonial Grito de Guerra"] = {
168295,
},
["Martillo de Trabajador de metal"] = {
168296,
},
["Fuelle elemental"] = {
168297,
184919,
},
["Navaja de Roca Negra"] = {
168298,
},
["Hacha cortante pesada"] = {
168299,
},
["Daga enganchada"] = {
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
["Frasco de grasa luminosa"] = {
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
["Pictograma tallado"] = {
168312,
},
["Escudo de Gladiador."] = {
168313,
},
["Mortero y majadero"] = {
168314,
},
["Ojo de Har'gunn, el Ciego"] = {
168315,
},
["Dentaduras de piedra"] = {
168316,
},
["Arnés de montar para rylak"] = {
168317,
},
["Estela de decreto imperial"] = {
168318,
},
["Anillo de dedo del pie de rey hechicero"] = {
168319,
},
["Mazo de guerra del Jefe de los Mazo de Guerra"] = {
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
["Máscara de Sacerdote de la Garra"] = {
168326,
},
["Atrapasueños marginado"] = {
168327,
},
["Cristal de ápices"] = {
168328,
},
["Jeroglífico Apexis"] = {
168329,
},
["Pergamino Apexis"] = {
168330,
},
["Partepicos de Terokk"] = {
168331,
},
["Abalorio artesanal"] = {
168339,
},
["Lobo fantasmal de Aggra"] = {
168340,
},
["Sistema de entrega personal de \"Aterracielos\""] = {
168342,
168343,
},
["Asar malvavisco"] = {
168346,
260079,
1294726,
},
["Leñador sin memoria"] = {
168353,
},
["Lanzamiento de cápsula"] = {
168354,
},
["Atrapado en la red"] = {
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
["Drop Fish"] = {
168359,
},
["Impacto de cápsula"] = {
168360,
180855,
181326,
181363,
187996,
},
["Micro-mochila cohete GG-117"] = {
168362,
},
["Pez pescado"] = {
168364,
373490,
1239108,
},
["Invocar a Abedulus"] = {
168365,
177446,
},
["Frenesí de bomba"] = {
168367,
},
["Llegada al Observatorio de Bestias"] = {
168368,
},
["Garras en la noche"] = {
168369,
168371,
168372,
},
["Colmillos del depredador"] = {
168392,
},
["Tormenta localizada"] = {
168393,
182333,
182334,
392400,
392917,
392918,
392919,
392920,
392921,
392922,
427404,
427439,
427455,
},
["Avatar de Terokk: transformación en efigie"] = {
168397,
},
["Fijando objetivo de Fuego rápido"] = {
168398,
},
["Salto rabioso"] = {
168399,
168400,
168964,
168965,
168970,
},
["Aura de zona pasiva"] = {
168405,
},
["Robogallo"] = {
168407,
168496,
168508,
},
["Establos de la Horda: cambiar a Taller 03"] = {
168411,
},
["Soldado"] = {
168413,
243229,
},
["Capataz"] = {
168415,
168432,
471902,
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
["Field Marshal"] = {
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
["General"] = {
168440,
168441,
},
["Señor de la Guerra"] = {
168442,
},
["Gran Señor de la Guerra"] = {
168443,
},
["Taller de la Horda: cambiar a Establos 03"] = {
168445,
},
["Carnada de aguijón muelehielo"] = {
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
["Summon Iron Horde Capsule Collision"] = {
168461,
168462,
},
["Summon Iron Horde Skirmisher"] = {
168463,
168464,
},
["Atrapar pez"] = {
168465,
},
["Frenesí ancestral"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["Un hogar lejos de casa"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["¡Obtén la Luz!"] = {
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
["Garrison Building Skip Construction Test"] = {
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
["Reemplazar cebo de pesca"] = {
168510,
169212,
},
["Finalizar taxi"] = {
168512,
},
["Impacto arcano"] = {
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
["Torreta centinela de prueba"] = {
168519,
},
["Entereza del Creador"] = {
168520,
},
["Crea madera +05"] = {
168523,
},
["Crea madera +10"] = {
168524,
},
["Crea madera +20"] = {
168525,
},
["Forzar deflagración"] = {
168528,
},
["Quest - Mage Portal Explosion Part 2"] = {
168529,
},
["Summon Ka'alu the Raven Mother - Reshad"] = {
168530,
168567,
},
["Expeler almas"] = {
168532,
168533,
},
["Maestría: Sobrecarga elemental"] = {
168534,
},
["Guante de poder megagolpe"] = {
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
["Guanteletes de poder neumático"] = {
168555,
168653,
},
["Send Event - On Ebon Wings Complete"] = {
168558,
},
["Venganza Gor'vosh."] = {
168559,
},
["¡Te protegeremos! Horda"] = {
168560,
},
["Vulnerabilidad de Venganza de Gor'vosh"] = {
168561,
},
["Venganza Machacacenizas"] = {
168564,
},
["Vulnerabilidad de Venganza Machacacenizas"] = {
168565,
},
["Sudario de llamas"] = {
168566,
},
["Atadura vil"] = {
168569,
},
["Come ogro"] = {
168570,
},
["Flagquest 36294"] = {
168572,
},
["Flagquest 36295"] = {
168574,
},
["Invocar a Despellejamiembros"] = {
168576,
},
["Encadenamiento vil"] = {
168577,
},
["Invocar al jinete de cuervos 1"] = {
168580,
},
["Summon Ravenspeaker Ka'alu - Master"] = {
168581,
},
["Invocar al jinete de cuervos 2"] = {
168582,
},
["Invocar al jinete de cuervos 3"] = {
168583,
},
["Invocar a Reshad"] = {
168584,
168918,
181338,
},
["Empezar conversación: Espina contra Asesino Filo Ardiente 001"] = {
168585,
},
["Fuerza de los Grito de Guerra"] = {
168586,
168587,
},
["Espada de los lamentos"] = {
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
["Venganza destructora"] = {
168595,
},
["Venganza creadora"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["+10 de madera"] = {
168600,
},
["Vulnerabilidad a la venganza creadora"] = {
168601,
},
["Vulnerabilidad a la venganza destructora"] = {
168602,
},
["Administrando"] = {
168609,
168610,
311013,
388502,
388504,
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
["Corte de alma"] = {
168629,
},
["Azufre"] = {
168630,
168633,
168637,
168638,
},
["Círculo de los Retos: Varamhu - Aura cosmética"] = {
168631,
},
["Tótem de aire activado"] = {
168632,
},
["Desactivar tótems"] = {
168635,
},
["Haz de cielo, Relámpago"] = {
168640,
},
["Vertex Color Bright Red (Less Awful)"] = {
168642,
},
["Contrata a Ulna Trilladora"] = {
168643,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["Contrata Bruma Piedrapresta"] = {
168645,
176946,
},
["Ofidiss"] = {
168646,
},
["Crea madera"] = {
168647,
168942,
168954,
},
["Reagrupar horda"] = {
168651,
},
["Crédito de pedido de leña"] = {
168652,
},
["Tira llamas"] = {
168654,
168656,
},
["Vara de burbujas"] = {
168657,
},
["Cosmetic - Ghost"] = {
168665,
},
["Cría trotacampos"] = {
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
["Crear abalorio"] = {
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
["Crear cuello"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
},
["Crear piernas"] = {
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
},
["Crear bota"] = {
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
294416,
},
["Crear cofre"] = {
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
326782,
326785,
},
["Escupida de tela"] = {
168689,
168690,
434578,
},
["Barricada de aniquilación Garrosh"] = {
168692,
168693,
},
["Rooby galleta"] = {
168697,
},
["Invocar a Rooby"] = {
168698,
168767,
},
["Broma de los Muelles de Hierro 01"] = {
168765,
},
["Broma de los Muelles de Hierro 02"] = {
168768,
},
["Broma de los Muelles de Hierro 03"] = {
168769,
},
["Fuerza destructiva"] = {
168770,
175061,
},
["Aturdir jugadores"] = {
168771,
},
["Tótem de tierra activado"] = {
168773,
},
["Haz de fuego, Naturaleza"] = {
168775,
},
["Haz de fuego, Agua"] = {
168777,
},
["Broma de los Muelles de Hierro 04"] = {
168778,
},
["Haz de cielo, Fuego"] = {
168779,
},
["Tótem de agua activado"] = {
168780,
},
["Tótem de fuego activado"] = {
168781,
},
["Hacer ping en los jugadores"] = {
168782,
},
["Broma de los Muelles de Hierro 05"] = {
168784,
},
["Broma de los Muelles de Hierro 06"] = {
168785,
},
["Jefe final"] = {
168786,
168788,
},
["Broma de los Muelles de Hierro 07"] = {
168787,
},
["Activar conversación"] = {
168789,
294854,
296217,
296299,
307962,
307967,
307969,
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
["Libro de Forma de vuelo"] = {
168796,
},
["Pergamino del Toque de fatalidad"] = {
168797,
},
["Vademécum de carterista"] = {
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
["El tratado del carcelero"] = {
168802,
},
["El códice de la ascensión"] = {
168803,
},
["Vines Cosmetic Channel"] = {
168807,
},
["Vete a casa Roody"] = {
168813,
},
["Trato de Rooby"] = {
168815,
},
["Seguidor: Kimzee Silbapellizco"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["Toxinas del atrapamoscas"] = {
168827,
168829,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Coraje embriagante"] = {
168832,
},
["[DND]Amontonada la cubierta"] = {
168834,
177839,
178541,
178542,
183895,
},
["Tela tejemaleficios"] = {
168835,
169669,
},
["Bordados tejemaleficios"] = {
168836,
168864,
},
["Manto tejemaleficios"] = {
168837,
},
["Capucha tejemaleficios"] = {
168838,
},
["Leotardos tejemaleficios"] = {
168839,
},
["Guantes tejemaleficios"] = {
168840,
},
["Toga tejemaleficios"] = {
168841,
},
["Brazales tejemaleficios"] = {
168842,
},
["Zapatillas tejemaleficios"] = {
168843,
},
["Cinturón tejemaleficios"] = {
168844,
},
["Capa tejemaleficios potente"] = {
168845,
},
["Capa tejemaleficios liviana"] = {
168846,
},
["Capa tejemaleficios brillante"] = {
168847,
},
["Bolsa tejemaleficios"] = {
168848,
},
["Alfombra reptadora"] = {
168850,
169952,
},
["Alfombra voladora en miniatura"] = {
168851,
},
["Capucha lujosa"] = {
168852,
},
["Toga lujosa"] = {
168853,
},
["Leotardos lujosos"] = {
168854,
},
["Esencia tejemaleficios"] = {
168855,
},
["Esencia tejemaleficios superior"] = {
168856,
},
["Amontonando la cubierta"] = {
168857,
168899,
},
["Bancal del Alba"] = {
168858,
},
["Terraza Impulso del viento"] = {
168859,
},
["Restar 5 monedas"] = {
168860,
},
["Dummy Aura - Garrison Attack 001"] = {
168862,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 001"] = {
168863,
},
["Cebo de zarpa Cascaluna"] = {
168868,
},
["Quitar clon"] = {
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
["Cancel Dummy Aura - Dummy Aura - ON Garrison attack fires"] = {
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
["Retumbar tierra"] = {
168897,
},
["Canal de ritual de Krikka"] = {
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
["Efecto de portal: Lanza de guerra"] = {
168904,
176241,
},
["Esporas de Fuego"] = {
168905,
},
["Esporas de Escarcha"] = {
168906,
},
["Force Cast Summon Reshad"] = {
168919,
},
["Invocar a Percy"] = {
168920,
},
["Force Cast Summon Percy"] = {
168921,
},
["Invocar guardias Garra"] = {
168924,
},
["Forzar lanzamiento de invocación de guardias de la Garra"] = {
168925,
},
["Patada táctica"] = {
168930,
169413,
401065,
401067,
401069,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
